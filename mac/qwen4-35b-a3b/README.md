# Qwen4-35B-A3B on a Mac (24GB to 128GB)

For anyone who wants to run Qwen4-35B-A3B locally on an Apple Silicon Mac: what it is, which engine, how to start, and where each detail lives.

- **Checked:** 12/17/26.
- Part of the [Apple Silicon Mac guide](../../docs/13-local-mac.md) on this site; this folder is the detail reference and raw benchmark data behind that page. This is an informal community guide: every speed is labeled official, community, this guide or estimate.

## What you get

- **Model:** [Qwen4-35B-A3B](https://huggingface.co/Qwen/Qwen4-35B-A3B) (official model card).
  - Apache 2.0, released 12/4 ([QwenLM/Qwen4](https://github.com/QwenLM/Qwen4)).
  - Mixture of Experts: 35B total parameters, about 3B active per token, so it decodes fast.
  - Native 1M-token context, vision input, thinking and non-thinking modes.
- **Engine:** [Splash](https://github.com/incoai/splash).
  - It streams what does not fit in memory from the SSD, which is why a 24GB or 32GB Mac can run it.
- **API:** an OpenAI-compatible server at `http://127.0.0.1:8000/v1`, plus a chat page at http://127.0.0.1:8000.

## Which engine

- **Recommended: Splash** on an M3 or newer Mac with macOS 26.4 or newer.
  - It was also the fastest in a community source video's same-Mac test against oMLX (community, Splash 1.7.7): [06, Engine benchmark](docs/06-references.md#engine-benchmark-500).
- **M1/M2 Mac, or macOS older than 26.4:** Splash does not run. Use llama.cpp ([03, llama.cpp](docs/03-alternatives.md#llamacpp)), or Ollama if the model fits in your memory ([03, Ollama](docs/03-alternatives.md#ollama)): Ollama was faster in this repo's own run ([Mac guide](../../docs/13-local-mac.md#our-own-run-qwen4-35b-a3b-on-an-m5-pro-121826)).
- Why this pick and other engines' speeds: [01, Before you start](docs/01-setup-step-by-step.md#before-you-start) and [03. Alternative engines](docs/03-alternatives.md).

## Quick start

New to Terminal or Homebrew? Follow the copy-and-paste guide instead: [01. Step-by-step Mac setup](docs/01-setup-step-by-step.md). Get this folder first ([01 Step 3](docs/01-setup-step-by-step.md#step-3-get-these-scripts)); all commands below run from it (`mac/qwen4-35b-a3b/`).

1. Check your Mac: `scripts/preflight.sh` ([01 Step 4](docs/01-setup-step-by-step.md#step-4-run-the-preflight-check)).
   - Needs 24GB of memory at minimum, 32GB or more recommended.
   - Needs about 70GB of free SSD on every tier (this guide's estimate).
2. Install Splash: `brew install incoai/tap/splash`, version 1.8.2 or newer ([01 Step 5](docs/01-setup-step-by-step.md#step-5-install-splash-182)).
3. Start: `scripts/splash_start.sh` ([01 Step 6](docs/01-setup-step-by-step.md#step-6-start-the-server)).
   - It picks the settings for your memory size.
   - The first run downloads about 37GB (estimate, from the file sizes).
4. Test: `WAIT=3600 scripts/smoke_test.sh` prints `PASS` ([01 Step 7](docs/01-setup-step-by-step.md#step-7-smoke-test)).
5. Use it ([01 Step 8](docs/01-setup-step-by-step.md#step-8-connect-agents-and-apps)).
   - Chat page: http://127.0.0.1:8000.
   - Coding agents: `splash claude`, `splash codex` or `splash opencode`.

Let your AI agent do it instead: tell it **"Follow mac/qwen4-35b-a3b/AGENT_SETUP.md in this guide."** ([AGENT_SETUP.md](AGENT_SETUP.md)).

## Known issues

- Splash-specific issues and recommended version: [04, Known issues and status](docs/04-troubleshooting.md#known-issues-and-status).
- Issues in other engines (Ollama, LM Studio/mlx-engine, mlx-lm, llama.cpp): thinking-mode parsing, tool calls, crashes, memory, vision and quantization gaps, minimum versions: [04, Known issues by engine](docs/04-troubleshooting.md#known-issues-by-engine-ollama-lm-studio-mlx-lm-llamacpp).

## Pick your settings

The start script uses these values. The full table, speeds and caveats per tier: [02, Pick your tier](docs/02-tiers-32-48-64-128.md#pick-your-tier).

| Mac memory | Start with |
|---|---|
| 24GB | `--max-memory 16G --max-context 128K` (this guide's choice; slow, streams from the SSD) |
| 32GB | `--max-memory 24G --max-context 200K` (cap from a community source video, about 60 to 75 tok/s, the source video's estimate) |
| 48GB | `--max-memory 34G --max-context 512K` (this guide's choice) |
| 64GB | `--max-memory 34G --max-context 1M` (a community source video's setup) |
| 128GB | `--max-memory 64G --max-context 1M` (this guide's choice), or llama.cpp UD-Q6_K / UD-Q8_K_XL ([03](docs/03-alternatives.md#llamacpp)) |

## Docs in reading order

1. [01. Step-by-step Mac setup](docs/01-setup-step-by-step.md): copy-and-paste setup from a fresh Mac, every start-script flag and why, agents, uninstall.
2. [02. Settings by Mac memory size (24 to 128GB)](docs/02-tiers-32-48-64-128.md): the tier table and per-tier caveats.
3. [03. Alternative engines](docs/03-alternatives.md): llama.cpp, MLX, Ollama, LM Studio, oMLX, LiteRT-LM.
4. [04. Troubleshooting](docs/04-troubleshooting.md): known Splash issues, Chinese characters in answers, memory pressure, loops, tool calls.
5. [05. Which Mac](docs/05-hardware.md): public speed numbers per Mac chip and memory size, in charts.
6. [Benchmarks](benchmarks/README.md): this guide's measurements, and how to measure your own machine.
7. [06. References](docs/06-references.md): the source video's data and every source link.
8. A longer narrative walkthrough (install, first run, coding agents, tuning, troubleshooting): [blog/qwen4-on-mac/](blog/qwen4-on-mac/).

## Layout

- `scripts/preflight.sh`: read-only Mac check; prints your tier and settings (`--json` for agents).
- `scripts/splash_start.sh`: starts Splash with your tier's settings.
- `scripts/smoke_test.sh`: checks that the API answers.
- `scripts/run_bench.sh`: measures speed with Splash's benchmark client ([benchmarks](benchmarks/README.md#5-run-it-yourself)).
- `configs/hermes-config.yaml`: Hermes agent settings for long context.

## Notes

- **Source video:** [32GB 맥 미니에 Qwen4 올리는 법 | 메모리가 모자라면 SSD를 씁니다](https://www.youtube.com/watch?v=JKGuj0O2bT8) ("How to run Qwen4 on a 32GB Mac mini: use the SSD when memory runs out"), Drive Tech Odyssey, 12/15. Its data: [06, Source video](docs/06-references.md#source-video).
- **Security:** Splash listens on 127.0.0.1 only. API-key authentication is off by default but available with `--api-key` or `SPLASH_API_KEY` ([Splash server docs](https://github.com/incoai/splash/blob/main/docs/server.md#network-and-authentication)). Do not expose the port to a network: [Privacy and auth](docs/mac-best-practices.md#privacy-and-auth).

---

- **Previous:** [Running local LLMs on a Mac: current best practices](docs/mac-best-practices.md)
- **Next:** [01. Step-by-step Mac setup](docs/01-setup-step-by-step.md)
