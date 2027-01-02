#!/usr/bin/env bash
# Preflight for running Qwen4-35B-A3B locally on an Apple Silicon Mac.
# Prints chip, RAM, free SSD space, the matching tier (24/32/48/64/128) and the
# recommended --max-memory value. Read-only: changes nothing on the system.
# Usage: scripts/preflight.sh [--json]
# Exit codes: 0 ready for Splash; 1 cannot run (not Apple Silicon, under 24GB RAM);
#   2 low disk space; 3 Splash unsupported (M1/M2 or macOS < 26.4: use llama.cpp, docs/03).
# Splash unsupported (3) wins over low disk (2); the disk warning still prints.
set -euo pipefail

if [[ "$(uname -s)" != "Darwin" || "$(uname -m)" != "arm64" ]]; then
  echo "ERROR: needs macOS on Apple Silicon (arm64). Found $(uname -s)/$(uname -m)." >&2
  exit 1
fi

chip=$(sysctl -n machdep.cpu.brand_string)
ram_gb=$(( $(sysctl -n hw.memsize) / 1024 / 1024 / 1024 ))
macos=$(sw_vers -productVersion)
macos_major=${macos%%.*}; macos_rest=${macos#*.}; macos_minor=${macos_rest%%.*}
[[ "$macos_rest" == "$macos" ]] && macos_minor=0
# Free space on the volume that holds $HOME (model files, SSD KV cache, swap).
free_gb=$(df -g "$HOME" | awk 'NR==2 {print $4}')
wired_limit=$(sysctl -n iogpu.wired_limit_mb 2>/dev/null || echo 0)
[[ "$wired_limit" =~ ^[0-9]+$ ]] || wired_limit=0

quant=UD-Q4_K_M
# Tier table: keep in sync with scripts/splash_start.sh and docs/02-tiers-32-48-64-128.md.
if   (( ram_gb >= 128 )); then tier=128; max_mem=64G; ctx=1M
elif (( ram_gb >= 64  )); then tier=64;  max_mem=34G; ctx=1M
elif (( ram_gb >= 48  )); then tier=48;  max_mem=34G; ctx=512K
elif (( ram_gb >= 32  )); then tier=32;  max_mem=24G; ctx=200K
elif (( ram_gb >= 24  )); then tier=24;  max_mem=16G; ctx=128K
else
  echo "ERROR: ${ram_gb}GB RAM is below the 24GB minimum this guide supports." >&2
  echo "       1 to 2 bit llama.cpp quants fit in less (docs/03-alternatives.md) but are not recommended for agents." >&2
  exit 1
fi

# Splash needs macOS 26.4+ and an M3 or newer chip (any non-M chip is rejected).
splash_ok=true
if (( macos_major < 26 || (macos_major == 26 && macos_minor < 4) )); then splash_ok=false; fi
if [[ "$chip" =~ Apple\ M([0-9]+) ]]; then
  (( BASH_REMATCH[1] >= 3 )) || splash_ok=false
else
  splash_ok=false
fi

need_free=70
status=ok; code=0
if [[ "$splash_ok" != true ]]; then status=splash_unsupported; code=3
elif (( free_gb < need_free )); then status=low_disk; code=2
fi

json_str() { local s=${1//\\/\\\\}; s=${s//\"/\\\"}; printf '"%s"' "$s"; }

if [[ "${1:-}" == "--json" ]]; then
  printf '{"chip":%s,"ram_gb":%d,"macos":%s,"free_disk_gb":%d,"iogpu_wired_limit_mb":%d,"tier":%d,"max_memory":"%s","quant":"%s","max_context":"%s","need_free_disk_gb":%d,"splash_supported":%s,"status":"%s"}\n' \
    "$(json_str "$chip")" "$ram_gb" "$(json_str "$macos")" "$free_gb" "$wired_limit" "$tier" "$max_mem" "$quant" "$ctx" "$need_free" "$splash_ok" "$status"
else
  echo "Chip:            $chip"
  echo "RAM:             ${ram_gb}GB"
  echo "macOS:           $macos"
  echo "Free disk:       ${free_gb}GB (need about ${need_free}GB: model + PLE table + SSD KV cache)"
  echo "GPU wired limit: ${wired_limit} MB (0 = macOS default)"
  echo "Tier:            ${tier}GB"
  echo "Splash supported: ${splash_ok} (needs M3+ and macOS 26.4+; else see docs/03-alternatives.md)"
  echo "Recommended:     quant=${quant}  --max-memory ${max_mem}  --max-context ${ctx}"
  echo "Launch:          scripts/splash_start.sh ${tier}"
  echo "Status:          ${status}"
  if (( free_gb < need_free )); then echo "WARNING: free at least ${need_free}GB before downloading (llama.cpp needs less, see docs/03)." >&2; fi
fi
exit "$code"
