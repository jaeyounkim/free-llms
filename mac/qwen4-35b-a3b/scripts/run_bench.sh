#!/usr/bin/env bash
# Benchmark the local Splash server with Splash's speed.py and record the run's context.
# Usage: scripts/run_bench.sh <label> [speed.py args...]   (from mac/qwen4-35b-a3b/)
#   e.g. scripts/run_bench.sh my-mac-standard --concurrency 1,4
#   Guide and results: benchmarks/README.md
# Writes, in $OUT_DIR (default benchmarks/results), only after a run completes:
#   <label>.json       speed.py's own output (every request)
#   <label>.log        speed.py's printed table
#   <label>.meta.json  Mac, power, memory, server flags, idle gate result, DFlash2 draft acceptance,
#                      and the engine's own decode figures (tokens per cycle, ms per decode batch)
# Idle gate: refuses battery power (ALLOW_BATTERY=1 to allow), then waits up to IDLE_WAIT seconds
#   (default 300) for thermal state nominal and five consecutive 1 s GPU utilization samples under
#   15%. If the Mac does not settle, it measures anyway and records idle_gate "timeout".
# Engine figures cover the whole speed.py run, its warm-up requests included.
# Splash only, on this Mac (127.0.0.1 or localhost, no API key): the meta file describes this Mac.
# For other engines, run speed.py directly. Start each run on a fresh server (stop it, start it
# again), run one benchmark at a time, and send the server nothing else meanwhile.
# Env: PORT (default 8000), IDLE_WAIT, ALLOW_BATTERY, OVERWRITE=1 to replace a label's results,
#   SPEED_PY (default ~/splash-src/dev/benchmarks/speed.py; get it with
#   `git clone --depth 1 https://github.com/incoai/splash ~/splash-src`), OUT_DIR.
# Read-only toward the system; it only sends benchmark requests to the server.
set -euo pipefail

usage="usage: scripts/run_bench.sh <label> [speed.py args...]"
label="${1:?$usage}"; shift
if [[ ! "$label" =~ ^[A-Za-z0-9][A-Za-z0-9._-]*$ ]]; then
  echo "ERROR: label must be letters, digits, '.', '_' or '-' (got '$label')." >&2; exit 1
fi
for arg in "$@"; do
  case "$arg" in
    --out|--out=*|--report|--report=*|--engine|--engine=*)
      echo "ERROR: $arg is set by this script; pass only measurement options." >&2; exit 1 ;;
  esac
done
port="${PORT:-8000}"
base="http://127.0.0.1:$port"
speed_py="${SPEED_PY:-$HOME/splash-src/dev/benchmarks/speed.py}"
out_dir="${OUT_DIR:-$(cd "$(dirname "$0")/.." && pwd)/benchmarks/results}"
for ext in json log meta.json; do
  if [[ -e "$out_dir/$label.$ext" && "${OVERWRITE:-0}" != 1 ]]; then
    echo "ERROR: $out_dir/$label.$ext exists; pick another label or set OVERWRITE=1." >&2; exit 1
  fi
done
[[ -f "$speed_py" ]] || { echo "ERROR: $speed_py not found (see the header for how to get it)." >&2; exit 1; }
curl -sf --max-time 10 "$base/v1/models" >/dev/null || { echo "ERROR: no server at $base." >&2; exit 1; }
curl -sf --max-time 10 "$base/status" >/dev/null || { echo "ERROR: $base/status does not answer; is it Splash?" >&2; exit 1; }

tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT

# Idle gate (the method of incoai/splash#1142).
if [[ "$(pmset -g batt | head -1)" == *"Battery Power"* && "${ALLOW_BATTERY:-0}" != 1 ]]; then
  echo "ERROR: on battery power; plug in (or ALLOW_BATTERY=1 to measure on battery)." >&2; exit 1
fi
gpu_util() { ioreg -r -c IOAccelerator -d 1 | grep -o '"Device Utilization %"=[0-9]*' | head -1 | cut -d= -f2 || true; }
thermal() { curl -sf --max-time 5 "$base/status" | python3 -I -c 'import json,sys; print(json.load(sys.stdin).get("thermal_state"))' 2>/dev/null || true; }
idle_gate="timeout"; quiet=0; u="unknown"; deadline=$(( $(date +%s) + ${IDLE_WAIT:-300} ))
while (( $(date +%s) < deadline )); do
  u=$(gpu_util); u=${u:-unknown}
  if [[ "$u" =~ ^[0-9]+$ ]] && (( u < 15 )) && [[ "$(thermal)" == nominal ]]; then quiet=$((quiet + 1)); else quiet=0; fi
  (( quiet >= 5 )) && { idle_gate="passed"; break; }
  sleep 1
done
echo "== idle gate: $idle_gate (GPU ${u}%, thermal $(thermal))"
echo "$idle_gate" > "$tmp/idle_gate.txt"

# snapshot <name>: server status and metrics plus the Mac's state, as files in $tmp.
# A failed read leaves an empty file; the figures that need it are then recorded as unavailable.
snapshot() {
  curl -sf --max-time 10 "$base/status" -o "$tmp/$1.status.json" || : > "$tmp/$1.status.json"
  curl -sf --max-time 10 "$base/metrics" -o "$tmp/$1.metrics.txt" || : > "$tmp/$1.metrics.txt"
  {
    echo "power=$(pmset -g batt | head -1 | sed "s/.*'\(.*\)'.*/\1/")"
    echo "lowpowermode=$(pmset -g | awk '/lowpowermode|powermode/ {print $2; exit}')"
    echo "swap_used=$(sysctl -n vm.swapusage | awk '{print $6}')"
    echo "free_pct=$(memory_pressure 2>/dev/null | awk -F': ' '/free percentage/ {print $2}')"
    # Summed resident memory of every other process, system ones included, in MB. Shared pages
    # count more than once, so read it as a rough load indicator, not as the apps' memory.
    echo "other_processes_rss_mb=$(ps -axo rss=,comm= | awk '!/splash/ {s+=$1} END {printf "%d", s/1024}')"
  } > "$tmp/$1.mac.txt"
}

snapshot before
echo "== speed.py $* -> $out_dir/$label.json"
python3 -I "$speed_py" --engine splash "$base/v1" --out "$tmp/result.json" "$@" 2>&1 | tee "$tmp/result.log"
snapshot after

python3 -I - "$tmp" "$label" "$port" "$@" <<'PY'
import json, os, platform, re, subprocess, sys, time
tmp, label, port = sys.argv[1:4]
args = sys.argv[4:]

def load_json(path):
    try:
        return json.load(open(path))
    except (OSError, ValueError):
        return None

def metrics(name):
    vals = {}
    for line in open(f"{tmp}/{name}.metrics.txt"):
        m = re.match(r"^(splash_[a-z_]+)(?:\{[^}]*\})? ([0-9.eE+-]+|NaN|[+-]Inf)(?: \d+)?$", line.strip())
        if m:
            vals.setdefault(m.group(1), float(m.group(2)))
    return vals

def mac(name):
    return dict(l.rstrip("\n").split("=", 1) for l in open(f"{tmp}/{name}.mac.txt") if "=" in l)

def status(name):
    s = load_json(f"{tmp}/{name}.status.json")
    if s is None:
        return None
    plan = s.get("memory_plan", {})
    return {
        "memory_pressure": s.get("memory_pressure"),
        "thermal_state": s.get("thermal_state"),
        "model": plan.get("model", {}).get("model_name"),
        "kv_format": plan.get("model", {}).get("kv_format"),
        "max_context_tokens": s.get("maximum_context_tokens"),
        "memory_limit_bytes": plan.get("budget", {}).get("configured_memory_limit_bytes"),
    }

def engine(name):
    # The engine's own decode counters, which do not move with the reply text the way tok/s does.
    s = load_json(f"{tmp}/{name}.status.json")
    if s is None:
        return None
    m, sched, transport = s.get("metrics", {}), s.get("scheduler", {}), s.get("transport", {})
    keys = ("decode_output_tokens", "accepted_draft_tokens", "decode_cycle_ms")
    if any(k not in m for k in keys) or "decode_batches" not in sched:
        return None
    return {
        "output": m["decode_output_tokens"],
        "accepted": m["accepted_draft_tokens"],
        "cycle_ms": m["decode_cycle_ms"],
        "batches": sched["decode_batches"],
        "b1": sched.get("decode_batches_by_width", {}).get("b1", 0),
        "restarts": transport.get("restarts"),
        "stale": bool(transport.get("status_stale")),
    }

def engine_delta():
    b, a = engine("before"), engine("after")
    if b is None or a is None:
        return {"error": "status counters unavailable"}
    if a["restarts"] != b["restarts"] or a["stale"] or b["stale"]:
        return {"error": "the engine restarted or its status was stale during the run"}
    d = {k: a[k] - b[k] for k in ("output", "accepted", "cycle_ms", "batches", "b1")}
    if any(v < 0 for v in d.values()):
        return {"error": "counters went down: the engine restarted during the run"}
    lane_cycles = d["output"] - d["accepted"]  # inferred: one cycle yields 1 + its accepted draft tokens
    return {
        "before": b, "after": a,
        "decode_output_tokens": d["output"],
        "lane_cycles_inferred": lane_cycles,  # as in incoai/splash#1142
        "tokens_per_cycle_inferred": round(d["output"] / lane_cycles, 2) if lane_cycles else None,
        "decode_batches": d["batches"],
        "single_lane_share": round(d["b1"] / d["batches"], 3) if d["batches"] else None,
        # Mean wall time of a decode batch; equals ms per lane-cycle when every batch is one lane.
        "ms_per_decode_batch": round(d["cycle_ms"] / d["batches"], 2) if d["batches"] else None,
    }

def draft():
    b, a = metrics("before"), metrics("after")
    keys = ("splash_drafted_tokens_total", "splash_accepted_draft_tokens_total")
    if any(k not in b or k not in a for k in keys):
        return {"error": "draft counters unavailable"}
    drafted = int(a[keys[0]] - b[keys[0]])
    accepted = int(a[keys[1]] - b[keys[1]])
    return {"drafted_tokens": drafted, "accepted_tokens": accepted,
            "acceptance": round(accepted / drafted, 3) if drafted > 0 else None}

def sh(cmd):
    try:
        return subprocess.run(cmd, capture_output=True, text=True, timeout=10).stdout.strip()
    except OSError:
        return None

def serve_flags():
    # Splash records the serving PID per port; its command line holds the effective flags.
    # Local paths (--binary, --serve-record, the model directory) are dropped, the home folder is
    # shortened to ~, and an API key's value is never recorded.
    record = os.path.expanduser(f"~/Library/Application Support/Splash/runtime/serve-{port}.json")
    rec = load_json(record)
    if not rec or "pid" not in rec:
        return None
    words = (sh(["ps", "-o", "args=", "-p", str(rec["pid"])]) or "").split(" --")[1:]
    keep = []
    for w in words:
        if w.startswith(("binary", "serve-record")):
            continue
        if w.startswith("api-key"):
            w = "api-key=<redacted>"
        keep.append("--" + w.replace(os.path.expanduser("~"), "~"))
    return " ".join(keep) or None

summary = (load_json(f"{tmp}/result.json") or {}).get("summary", [])
meta = {
    "label": label,
    "date": time.strftime("%Y-%m-%d %H:%M %Z"),
    "speed_py_args": args,
    "measured_requests_ok": sum(s.get("ok", 0) for s in summary),
    "measured_requests": sum(s.get("requests", 0) for s in summary),
    "chip": sh(["sysctl", "-n", "machdep.cpu.brand_string"]),
    "hw_model": sh(["sysctl", "-n", "hw.model"]),
    "ram_gb": int(sh(["sysctl", "-n", "hw.memsize"]) or 0) // 2**30,
    "macos": platform.mac_ver()[0],
    "splash_version": sh(["splash", "--version"]),
    "serve_args": serve_flags(),
    "server_before": status("before"),
    "server_after": status("after"),
    "mac_before": mac("before"),
    "mac_after": mac("after"),
    "idle_gate": open(f"{tmp}/idle_gate.txt").read().strip(),
    "draft": draft(),
    "engine": engine_delta(),
}
json.dump(meta, open(f"{tmp}/result.meta.json", "w"), indent=1)
e, after = meta["engine"], meta["server_after"] or {}
print(f"{meta['measured_requests_ok']}/{meta['measured_requests']} measured requests ok, "
      f"idle gate {meta['idle_gate']}, draft acceptance {meta['draft'].get('acceptance')}, "
      f"{e.get('tokens_per_cycle_inferred', e.get('error'))} tok/cycle, {e.get('ms_per_decode_batch')} ms/batch "
      f"({e.get('single_lane_share')} single-lane), thermal {after.get('thermal_state')}, "
      f"pressure {after.get('memory_pressure')}, power {meta['mac_after'].get('power')}")
PY

# Move the three files into place only now, so a failed run never replaces a good one.
mkdir -p "$out_dir"
mv "$tmp/result.json" "$out_dir/$label.json"
sed "s#$tmp/result.json#$out_dir/$label.json#; s#$HOME#~#g" "$tmp/result.log" > "$out_dir/$label.log"
mv "$tmp/result.meta.json" "$out_dir/$label.meta.json"
echo "wrote $out_dir/$label.json, .log and .meta.json"
