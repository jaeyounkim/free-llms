#!/usr/bin/env bash
# Smoke test a running local Qwen4 server through its OpenAI-compatible API.
# Usage: scripts/smoke_test.sh [base_url]   (default http://127.0.0.1:${PORT:-8000})
#   WAIT=<seconds> polls /v1/models until the server is ready (default 60;
#   use WAIT=3600 right after the first start, which downloads about 37GB).
# Passes if /v1/models answers and the chat reply contains SMOKE TEST OK (substring check:
# thinking models may add text around it).
# JSON is parsed with python3 when it works, else with macOS plutil (no jq needed).
set -euo pipefail

base="${1:-http://127.0.0.1:${PORT:-8000}}"
base="${base%/}"; base="${base%/v1}"
wait_secs="${WAIT:-60}"
tmp=$(mktemp -d)
trap 'rm -f "$tmp"/*.json; rmdir "$tmp"' EXIT

# json_get <file> <dotted.path>: print one value; array indexes are numbers.
json_get() {
  if python3 -c 'import json' >/dev/null 2>&1; then
    python3 -I -c 'import json,sys
v=json.load(open(sys.argv[1]))
for k in sys.argv[2].split("."):
    v=v[int(k)] if isinstance(v,list) else v[k]
print(v)' "$1" "$2"
  else
    plutil -extract "$2" raw -o - "$1"
  fi
}
json_escape() { local s=${1//\\/\\\\}; s=${s//\"/\\\"}; printf '%s' "$s"; }

echo "== GET ${base}/v1/models (waiting up to ${wait_secs}s)"
deadline=$(( $(date +%s) + wait_secs ))
until curl -sf --max-time 10 "${base}/v1/models" -o "$tmp/models.json"; do
  if (( $(date +%s) >= deadline )); then
    echo "FAIL: no answer from ${base}. Is the server running? (scripts/splash_start.sh)" >&2
    exit 1
  fi
  sleep 5
done
model=$(json_get "$tmp/models.json" data.0.id) || {
  echo "FAIL: /v1/models returned no model id:" >&2; cat "$tmp/models.json" >&2; exit 1
}
echo "Model: ${model}"

echo "== POST ${base}/v1/chat/completions"
printf '{"model":"%s","max_tokens":200,"reasoning_effort":"off","messages":[{"role":"user","content":"Reply with exactly: SMOKE TEST OK"}]}' \
  "$(json_escape "$model")" > "$tmp/req.json"
start=$(date +%s)
curl -sf --max-time 600 "${base}/v1/chat/completions" \
  -H 'Content-Type: application/json' --data-binary "@$tmp/req.json" -o "$tmp/reply.json" || {
  echo "FAIL: chat completion request failed." >&2
  exit 1
}
end=$(date +%s)
content=$(json_get "$tmp/reply.json" choices.0.message.content) || {
  echo "FAIL: reply has no choices[0].message.content:" >&2; cat "$tmp/reply.json" >&2; exit 1
}
echo "Reply: ${content}"
echo "Elapsed: $(( end - start ))s (the first request also loads the model)"
if [[ "$content" == *"SMOKE TEST OK"* ]]; then
  echo "PASS"
else
  echo "FAIL: reply did not contain 'SMOKE TEST OK'." >&2
  exit 1
fi
