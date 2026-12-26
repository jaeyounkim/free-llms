# AGENT_SETUP: runbook for an AI agent

For an AI coding agent (Claude Code, Codex, Cursor and so on) setting up Qwen4-35B-A3B on the Mac it runs on: what to run, what to check, when to stop.

- **Checked:** 12/17/26.

The human says: "Follow AGENT_SETUP.md." Each step names the step of [01. Step-by-step Mac setup](docs/01-setup-step-by-step.md) it automates; read that step when you need the reason behind a command.

## Agent rules

- Run the steps in order. Stop and report if a step's check fails.
- Ask the human before `sudo`, before deleting anything, and before the large download in Step 3 if the disk check warned.
- All commands run from this folder. If it is not on this Mac yet, get it first ([01, Step 3](docs/01-setup-step-by-step.md#step-3-get-these-scripts)), then `cd` into `mac/qwen4-35b-a3b`.
- Use one port for the whole run: 8000 for Splash, 8080 in the llama.cpp branch.
  - If the human wants another, `export PORT=<port>` once and run every later step, including the background server, from that same shell.
- Leave API-key authentication off unless the human asks for it. Splash has it off by default; `--api-key` or `SPLASH_API_KEY` turns it on ([Splash server docs](https://github.com/incoai/splash/blob/main/docs/server.md#network-and-authentication)).

## Step 1: Preflight

Automates [01 Step 0](docs/01-setup-step-by-step.md#step-0-check-your-mac) and [01 Step 4](docs/01-setup-step-by-step.md#step-4-run-the-preflight-check).

```bash
scripts/preflight.sh          # add --json for machine-readable output
```

- Exit codes:
  - `0`: ready for Splash. Continue.
  - `1`: cannot run (not Apple Silicon, or under 24GB RAM). Stop and report.
  - `2`: low disk. Tell the human to free space up to about 70GB (all tiers; this repo's estimate), then re-run.
  - `3`: Splash unsupported (M1/M2 chip or macOS older than 26.4). Use the [llama.cpp branch](#llamacpp-branch-m1m2-or-macos-older-than-264) instead of Steps 2 to 4.
- Note the `Tier` value (24, 32, 48, 64 or 128); later steps use it.

## Step 2: Install Splash

Automates [01 Step 5](docs/01-setup-step-by-step.md#step-5-install-splash-182).

```bash
command -v brew || { echo "Install Homebrew first: https://brew.sh"; exit 1; }
brew install incoai/tap/splash   # already installed: brew update && brew upgrade splash
splash --version
```

- If `brew` is missing: stop and ask the human to install Homebrew ([01 Step 2](docs/01-setup-step-by-step.md#step-2-install-homebrew)); it needs their password.
- Check: version is **1.8.2 or newer**.
- The source video's 1.7.7 pin: only if the human asks ([04, Run the 1.7.7 pin](docs/04-troubleshooting.md#going-back-to-177)).

## Step 3: Start the server

Automates [01 Step 6](docs/01-setup-step-by-step.md#step-6-start-the-server). The first run downloads about 37GB of model files (estimate, from the file sizes).

```bash
nohup scripts/splash_start.sh <tier> > ~/splash.log 2>&1 &
echo $! > ~/splash.pid
```

- Run it from the same shell as the later steps; watch `~/splash.log` during the download.
- Overrides, only if the human asks: env vars `MAX_MEMORY`, `MAX_CONTEXT`, `EFFORT`, `PORT`, e.g. `MAX_MEMORY=22G scripts/splash_start.sh 32`.
  - Extra `splash serve` flags go after the tier, e.g. `scripts/splash_start.sh 32 --offline`.
- Do **not** add `--kv-format nvfp4` ([04, Loops](docs/04-troubleshooting.md#loops)).

## Step 4: Smoke test

Automates [01 Step 7](docs/01-setup-step-by-step.md#step-7-smoke-test).

```bash
WAIT=3600 scripts/smoke_test.sh   # polls http://127.0.0.1:${PORT:-8000} for up to an hour
```

- Check: the last line is `PASS`.
- The script sends no API key. If the human turned the key on, it fails at `/v1/models`; check by hand instead:
  - `curl -s -H "Authorization: Bearer $SPLASH_API_KEY" http://127.0.0.1:${PORT:-8000}/v1/models`.
- Tell the human the chat page is at `http://127.0.0.1:${PORT:-8000}`.
- Ask the human to watch Memory Pressure in Activity Monitor while the model answers.
  - Yellow or red: stop the server, lower `MAX_MEMORY` by 2 to 4G and restart ([04, Memory pressure](docs/04-troubleshooting.md#memory-pressure)).

## Step 5: Connect a coding agent

Automates [01 Step 8](docs/01-setup-step-by-step.md#step-8-connect-agents-and-apps). The server from Step 3 must be running.

```bash
splash claude     # Claude Code
splash codex      # Codex CLI
splash opencode   # OpenCode
splash hermes     # Hermes agent
splash pi         # pi
```

- Each agent must be installed first: install commands in [01, Coding agents](docs/01-setup-step-by-step.md#coding-agents).
- Hermes: `splash hermes` writes its profile; add the compression block from [01, Hermes compression](docs/01-setup-step-by-step.md#hermes-compression). Manual setup: [configs/hermes-config.yaml](configs/hermes-config.yaml).
- Any other OpenAI-compatible tool ([01, Any other OpenAI-compatible tool](docs/01-setup-step-by-step.md#any-other-openai-compatible-tool)).
- Set the agent's context length to the tier's `--max-context` ([02, Pick your tier](docs/02-tiers-32-48-64-128.md#pick-your-tier)); the `splash` launchers do this themselves.

## llama.cpp branch (M1/M2 or macOS older than 26.4)

Use this instead of Steps 2 to 4 when preflight exits with `3`. The commands and settings live in [03, llama.cpp](docs/03-alternatives.md#llamacpp).

1. `command -v brew` must succeed (else stop, as in Step 2). Then `brew install llama.cpp` and check `llama-server --version`.
2. `export PORT=8080` (or the human's port) in the shell you use for the rest of the run.
3. Check that free disk (preflight prints it) covers the GGUF files for the human's RAM; file sizes are on the [Unsloth repo page](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF/tree/main). Preflight's 70GB figure is for Splash.
4. Download the GGUF and start `llama-server` as in [03, llama.cpp](docs/03-alternatives.md#llamacpp), with these changes:
   - `--port "$PORT"` instead of `--port 8080`.
   - `--ctx-size` from [03, Context size](docs/03-alternatives.md#context-size---ctx-size) for the human's RAM.
   - In the background with a log, as in Step 3: `nohup llama-server ... > ~/llama.log 2>&1 &`.
5. Smoke test: `WAIT=3600 scripts/smoke_test.sh`. Check: the last line is `PASS`.
6. Step 5 `splash` launchers are not available: connect agents with base URL `http://127.0.0.1:$PORT/v1`, and set the agent's context length to the `--ctx-size` you used.

## Step 6: Report back to the human

- Chip, RAM, tier and the `splash_start.sh` line used (or the `llama-server` command).
- Splash or llama.cpp version.
- Smoke test result and its elapsed time.
- Any warnings (disk, memory pressure).

## Optional

- Korean or other non-English answers: [04, Chinese characters](docs/04-troubleshooting.md#chinese-characters-in-answers).
- Faster or higher-quality settings per tier: [02](docs/02-tiers-32-48-64-128.md).
- Stop the server: `kill "$(cat ~/splash.pid)"` ([01 Step 9](docs/01-setup-step-by-step.md#step-9-day-to-day)).
- Measure speed: [01 Step 10](docs/01-setup-step-by-step.md#step-10-benchmark-optional) and [benchmarks, Run it yourself](benchmarks/README.md#5-run-it-yourself).
- Uninstall: [01 Step 11](docs/01-setup-step-by-step.md#step-11-uninstall). Ask the human before moving anything to the Trash.

---

Back to [Qwen4-35B-A3B on a Mac](README.md).
