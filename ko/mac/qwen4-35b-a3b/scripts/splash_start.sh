#!/usr/bin/env bash
# Start a Splash server for Qwen4-35B-A3B with the settings for your memory tier.
# Usage: scripts/splash_start.sh [24|32|48|64|128] [extra splash serve flags...]
#   No tier given: detected from RAM (same table as scripts/preflight.sh).
# Env overrides: PORT (default 8000), MAX_MEMORY, MAX_CONTEXT, EFFORT (default low).
# First run downloads about 37GB; later runs can add --offline.
# Tier table: keep in sync with scripts/preflight.sh and docs/02-tiers-32-48-64-128.md.
set -euo pipefail

if ! command -v splash >/dev/null 2>&1; then
  echo "ERROR: splash not found. Install with: brew install incoai/tap/splash" >&2
  exit 1
fi

tier="${1:-}"
if [[ "$tier" =~ ^(24|32|48|64|128)$ ]]; then
  shift
elif [[ -n "$tier" && "$tier" != -* ]]; then
  echo "ERROR: first argument must be a tier (24, 32, 48, 64, 128) or a splash flag (got $tier)" >&2
  exit 1
else
  ram_gb=$(( $(sysctl -n hw.memsize) / 1024 / 1024 / 1024 ))
  if   (( ram_gb >= 128 )); then tier=128
  elif (( ram_gb >= 64  )); then tier=64
  elif (( ram_gb >= 48  )); then tier=48
  elif (( ram_gb >= 32  )); then tier=32
  elif (( ram_gb >= 24  )); then tier=24
  else
    echo "ERROR: ${ram_gb}GB RAM is below the 24GB minimum for Qwen4-35B-A3B on Splash." >&2
    exit 1
  fi
fi

case "$tier" in
  128) mem=64G; ctx=1M ;;
  64)  mem=34G; ctx=1M ;;
  48)  mem=34G; ctx=512K ;;
  32)  mem=24G; ctx=200K ;;
  24)  mem=16G; ctx=128K ;;
esac

mem="${MAX_MEMORY:-$mem}"
ctx="${MAX_CONTEXT:-$ctx}"
port="${PORT:-8000}"
effort="${EFFORT:-low}"

echo "Tier ${tier}GB: --max-memory ${mem} --max-context ${ctx} --port ${port} (reasoning effort ${effort})"
# Default KV format (INT8) on purpose: --kv-format nvfp4 loops in long agent sessions (incoai/splash#1127).
exec splash serve \
  --model unsloth/Qwen4-35B-A3B-GGUF:UD-Q4_K_M \
  --port "$port" \
  --max-context "$ctx" \
  --max-memory "$mem" \
  --default-reasoning-effort "$effort" \
  --idle-release off \
  --sampling-default temperature=1.0 \
  --sampling-default top_p=0.95 \
  --sampling-default top_k=20 \
  "$@"
