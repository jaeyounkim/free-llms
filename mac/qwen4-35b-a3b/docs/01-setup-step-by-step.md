# 01. Step-by-step Mac setup (copy and paste)

For anyone going from a fresh Mac to a working Qwen4-35B-A3B server and coding agent: every block is meant to be pasted into Terminal as is.

- **Checked:** 12/17/26.

## Before you start

- **Time:** about 15 minutes of work, plus a download of about 37GB (model, PLE table, vision projector and draft, per Splash's [server docs](https://github.com/incoai/splash/blob/main/docs/server.md)).
- **Shorter version:** [README, Quick start](../README.md#quick-start). This page has every step.
- **Engine:** this page uses [Splash](https://github.com/incoai/splash) 1.8.2 or newer, on an M3 or newer Mac with macOS 26.4 or newer.
  - It ships a ready-made plan for this model (`unsloth/Qwen4-35B-A3B-GGUF:UD-Q4_K_M`), which Splash's docs call the desktop app's recommended model for 24GB Macs and up ([performance.md](https://github.com/incoai/splash/blob/main/docs/performance.md)).
  - It streams what does not fit in memory (routed experts, the 11.5GB per-layer embedding table (PLE), old KV cache) from the SSD, so one setting, `--max-memory`, fits it to a 24GB to 128GB Mac.
  - It serves an OpenAI- and Anthropic-compatible API, a chat page, and one-command launchers for Claude Code, Codex, OpenCode, Hermes and pi ([Splash README](https://github.com/incoai/splash)).
  - Why Splash over the others: the source video's head-to-head ([06, Engine benchmark](06-references.md#engine-benchmark-500)) and [README, Which engine](../README.md#which-engine).
- **M1 or M2 Mac, or macOS older than 26.4:** Splash does not run. Use [03, llama.cpp](03-alternatives.md#llamacpp) instead of steps 5 to 7. Other engines and their speeds: [03, Speeds at a glance](03-alternatives.md#speeds-at-a-glance).
- **Speed on your Mac** depends on memory bandwidth and on how much of the model fits in `--max-memory`.
  - Splash's [performance page](https://github.com/incoai/splash/blob/main/docs/performance.md#smaller-ggufs-on-24-gb-macs) says it decodes more slowly on 24GB Macs than on 36GB and up, since the experts and the 11.5GB PLE table stream from the SSD; Splash has not measured it on a 24GB Mac.
  - Expected speed per memory size: [02. Settings by Mac memory size](02-tiers-32-48-64-128.md). Per chip: [05. Which hardware](05-hardware.md).
  - Measure it yourself: [Step 10](#step-10-benchmark-optional).
- **General Mac setup** (engine versions, memory, storage, privacy): [Mac best practices](mac-best-practices.md).

## Step 0: Check your Mac

Apple menu > About This Mac shows the chip, memory and macOS version. Or paste:

With zsh, the default Mac shell, run `setopt interactivecomments` first in each Terminal tab. Without it, pasted commands that end in a `#` comment fail.

```bash
sysctl -n machdep.cpu.brand_string                      # chip, e.g. Apple M4 Pro
echo "$(( $(sysctl -n hw.memsize) / 1073741824 ))GB RAM"
sw_vers -productVersion                                 # macOS version
df -h ~ | tail -1                                       # free disk (Avail column)
```

| Check | Need |
|---|---|
| Chip | Apple M3 or newer (M1/M2: [03, llama.cpp](03-alternatives.md#llamacpp)) |
| macOS | 26.4 or newer |
| Memory | 24GB minimum, 32GB or more recommended |
| Free disk | about 70GB on every tier (37GB of files plus up to 32 GiB of SSD cache); [Step 4](#step-4-run-the-preflight-check) checks it |

- The 32 GiB is the ceiling of Splash's automatic SSD cache ([`--max-cache-disk`](#optional-flags)).

## Step 1: Open Terminal

- Press Cmd+Space, type `Terminal`, press Return.
- You will use two Terminal tabs: one runs the server, the other runs everything else. Cmd+T opens a new tab.

## Step 2: Install Homebrew

Skip this step if `brew --version` already works.

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

- It asks for your Mac password and may install Apple's Command Line Tools (this includes `git`).
- When it finishes, it prints "Next steps" with lines like these (copy the ones it prints if they differ):

```bash
echo >> ~/.zprofile
echo 'eval "$(/opt/homebrew/bin/brew shellenv zsh)"' >> ~/.zprofile
eval "$(/opt/homebrew/bin/brew shellenv zsh)"
brew --version
```

## Step 3: Get these scripts

Download `scripts/`, `configs/hermes-config.yaml` and this `docs/` folder (links above) into a local directory named `qwen4-35b-a3b`, then:

```bash
cd qwen4-35b-a3b
chmod +x scripts/*.sh
```

Every later command runs from this folder. In a new Terminal tab, run the `cd` line again first.

## Step 4: Run the preflight check

```bash
scripts/preflight.sh
```

Example output on a 32GB Mac:

```text
Chip:            Apple M4
RAM:             32GB
macOS:           26.4
Free disk:       180GB (need about 70GB: model + PLE table + SSD KV cache)
GPU wired limit: 0 MB (0 = macOS default)
Tier:            32GB
Splash supported: true (needs M3+ and macOS 26.4+; else see docs/03-alternatives.md)
Recommended:     quant=UD-Q4_K_M  --max-memory 24G  --max-context 200K
Launch:          scripts/splash_start.sh 32
Status:          ok
```

- `Status: ok`: go on.
- `Status: low_disk` and a `WARNING` about disk: free space first (empty the Trash, move large files), then run it again.
- `Splash supported: false` (`Status: splash_unsupported`): follow [03, llama.cpp](03-alternatives.md#llamacpp) instead of steps 5 to 7.
- What each tier's settings mean: [02, Pick your tier](02-tiers-32-48-64-128.md#pick-your-tier).

## Step 5: Install Splash 1.8.2

```bash
brew install incoai/tap/splash
splash --version                   # should print 1.8.2 or newer
```

Already installed: `brew update && brew upgrade splash`. The current version of every engine: [Mac best practices, Engine versions](mac-best-practices.md#engine-versions).

### Why 1.8.2

Status 12/17; the live status of each issue is in [04, Known issues and status](04-troubleshooting.md#known-issues-and-status).

- **1.8.0 (12/8)** added a 4-bit KV format, `--kv-format nvfp4`, which holds 71% more context in the same memory.
  - With Qwen4 it loops in long agent sessions (150k to 426k tokens): [incoai/splash#1127](https://github.com/incoai/splash/issues/1127).
  - **Never add `--kv-format nvfp4`.** The default, INT8, is fine.
- **1.8.1** halved decode speed past 200k tokens: [incoai/splash#1225](https://github.com/incoai/splash/issues/1225).
- **1.7.8 to 1.8.2:** in long, tool-heavy agent chats at effort `high`, the model can write planning boilerplate ("I need to investigate this further. Let me check the details.") into its answers: [incoai/splash#1300](https://github.com/incoai/splash/issues/1300), opened 12/17. The reporter ties it to the model, not to a Splash version.
- The source video stays on 1.7.7 and blocks updates. To do the same: [04, Going back to 1.7.7](04-troubleshooting.md#going-back-to-177).

## Step 6: Start the server

Run this in Terminal tab 1:

```bash
scripts/splash_start.sh
```

- It detects your memory and starts Splash with your tier's `--max-memory` and `--max-context` ([02, Pick your tier](02-tiers-32-48-64-128.md#pick-your-tier)), plus the [flags below](#flags-the-start-script-sets).
- **First run:** downloads about 37GB into the Hugging Face cache, `~/.cache/huggingface/hub`. Later starts reuse it.
  - To keep the model on an external disk, set `HF_HUB_CACHE` first: [Mac best practices, Model storage on an external disk](mac-best-practices.md#model-storage-on-an-external-disk).
- Wait until it prints `Ready`. **Leave this tab open**: closing it or pressing Ctrl+C stops the server.
- **Other apps open** (browser, IDE, Docker)? Lower the cap by 2G, e.g. on 32GB: `MAX_MEMORY=22G scripts/splash_start.sh`.
- **Overrides:** env vars `MAX_MEMORY`, `MAX_CONTEXT`, `PORT` (default 8000) and `EFFORT` (default `low`), or extra flags after the script, e.g. `scripts/splash_start.sh --offline`.

### Reasoning effort

- The script sets `low` for OpenAI Chat and Responses clients (Codex CLI, OpenCode, Hermes, pi, your own code). Claude Code is not affected: it sends its own thinking setting with each request ([server docs](https://github.com/incoai/splash/blob/main/docs/server.md)).
- **Agents that keep failing or retrying at `low`:** restart with `EFFORT=high scripts/splash_start.sh` (high is the model's own default).
  - Qwen's [model card](https://huggingface.co/Qwen/Qwen4-35B-A3B) warns that in multi-turn agent tasks, lower effort "does not always reduce overall task completion time": it can cause more failures and retries.
  - At `high`, watch for the boilerplate in [#1300](https://github.com/incoai/splash/issues/1300) in long tool-heavy chats.
- **Agents that loop:** stay at `low` ([04, Loops](04-troubleshooting.md#loops)). The source video saw loops at higher effort.
- Qwen4 accepts `off`, `low`, `high` and `xhigh`. Splash maps `minimal` to low, `medium` to high and `max` to xhigh ([server docs](https://github.com/incoai/splash/blob/main/docs/server.md)).

## Flags the start script sets

| Flag | Why |
|---|---|
| `--model unsloth/Qwen4-35B-A3B-GGUF:UD-Q4_K_M` | Unsloth's 4-bit file: 94.4% on Unsloth's accuracy test vs 95.3% for BF16 ([Unsloth](https://unsloth.ai/docs/models/qwen4)) |
| `--max-memory` | The key setting: caps Splash's memory; the rest streams from the SSD |
| `--max-context` | Longest conversation the server accepts; Qwen4 supports 1M natively ([model card](https://huggingface.co/Qwen/Qwen4-35B-A3B)) |
| `--default-reasoning-effort low` | See [Reasoning effort](#reasoning-effort) |
| `--idle-release off` | Keeps the model loaded; Splash's default frees it after 10 idle minutes |
| `--sampling-default` temperature 1.0, top_p 0.95, top_k 20 | Qwen's thinking-mode sampling ([model card](https://huggingface.co/Qwen/Qwen4-35B-A3B)) |
| `--kv-format` (not set) | Stays at the INT8 default; see [Why 1.8.2](#why-182) |

- **Sampling, both modes** (Qwen model card):
  - Thinking (default): temperature 1.0, top_p 0.95, top_k 20, min_p 0, presence_penalty 0.
  - Thinking off: temperature 0.7, top_p 0.8, top_k 20, presence_penalty 1.5. The script's defaults are for thinking mode, so send these per request.
  - The card warns that a high presence_penalty can cause language mixing.
- **Why `--max-memory` matters:** without a cap, the source video's 64GB Mac reached 39.3 GiB at a 759k-token input; at `34G` it had no problem ([06, The presenter's launch script](06-references.md#the-presenters-launch-script-1128)). What fits in each budget: [02](02-tiers-32-48-64-128.md#pick-your-tier).
- **The draft model (DFlash2)** downloads and runs automatically. It guesses several tokens ahead and the main model checks them in one pass, which speeds up decoding. Nothing to set; if tool calls misbehave, see [04, Tool calls fail](04-troubleshooting.md#tool-calls-fail).
- **Stay on 4-bit for agent work.** On a long coding-agent task, the source video's 2-bit score collapsed while short benchmarks hid it ([06, Quant accuracy](06-references.md#quant-accuracy-812)).

## Optional flags

Add them after the script, e.g. `scripts/splash_start.sh --verify-rows all` (Splash 1.8.2 [server docs](https://github.com/incoai/splash/blob/main/docs/server.md)).

| Flag | What it does |
|---|---|
| `--max-concurrent-requests N` | Requests served at once: default 4, range 1 to 8. Use 1 if you are the only user |
| `--verify-rows all` | Makes greedy or seeded requests repeatable when they run alone, with the same cache state and enough memory. The default, `auto`, is faster but not repeatable |
| `--ple-memory off` | Loads the whole 11.5GB PLE table into memory. The default, `auto`, streams it through a row cache; use `off` only with 11.5GB to spare |
| `--max-cache-disk <size>` | SSD space for cache. Default: a quarter of the free space above a floor (10 GiB, or 5% on a volume under 200 GiB), at most 32 GiB. `0` turns it off |

## Step 7: Smoke test

Run this in Terminal tab 2:

```bash
cd ~/qwen4-35b-a3b
WAIT=3600 scripts/smoke_test.sh
```

- It waits for the server (up to an hour, for the first download), asks for a short reply and prints `PASS` on the last line.
- Open http://127.0.0.1:8000 in a browser: Splash's built-in chat page.
- Open Activity Monitor > Memory while it answers. Memory Pressure should stay green.
  - Yellow or red: stop the server and restart with `MAX_MEMORY` 2 to 4G lower ([04, Memory pressure](04-troubleshooting.md#memory-pressure)).

## Step 8: Connect agents and apps

### Coding agents

Install the agent first, then run its `splash` launcher in tab 2 while the server runs in tab 1:

| Agent | Install, then launch |
|---|---|
| Claude Code | `curl -fsSL https://claude.ai/install.sh \| bash`, then `splash claude` |
| Codex CLI | `brew install --cask codex`, then `splash codex` |
| OpenCode | `curl -fsSL https://opencode.ai/install \| bash`, then `splash opencode` |
| Hermes | `curl -fsSL https://hermes-agent.nousresearch.com/install.sh \| bash` ([Hermes agent](https://github.com/NousResearch/hermes-agent)), then `splash hermes` |
| pi | `curl -fsSL https://pi.dev/install.sh \| sh` ([pi](https://github.com/earendil-works/pi), needs Node 22.19+: `brew install node` first), then `splash pi` |

- The launcher points the agent at the local server; nothing else to configure. Arguments pass through, e.g. `splash codex resume --last`.
- `splash claude` starts Claude Code in its default permission mode; add `--permission-mode auto` for auto mode (Claude Code 2.1.278 or newer, per Splash's [server docs](https://github.com/incoai/splash/blob/main/docs/server.md)).
- **Context:** coding agents need about 100K tokens of context ([Splash performance docs](https://github.com/incoai/splash/blob/main/docs/performance.md#smaller-ggufs-on-24-gb-macs): Claude Code's own prompt is about 33K); every tier gives at least 128K.
  - Set the agent's context length to your tier's `--max-context`; the `splash` launchers do this for you.
- **Answer length** ([server docs](https://github.com/incoai/splash/blob/main/docs/server.md)):
  - `splash opencode` and `splash pi` cap each answer at 32K tokens.
  - Hermes 2026.9.7 and later ignore that cap and, like Codex, leave the limit to the server ([Hermes releases](https://github.com/NousResearch/hermes-agent/releases)).
  - Claude Code takes its cap from `CLAUDE_CODE_MAX_OUTPUT_TOKENS`.
- Using Claude Code with llama.cpp or another server instead: [Mac best practices, Claude Code with a local server](mac-best-practices.md#claude-code-with-a-local-server).

### Hermes compression

`splash hermes` writes its profile to `~/.hermes/profiles/splash/config.yaml` and sets the context length for you. Run it once, then add a compression block there so Hermes summarizes before the context fills. On a 24GB to 48GB Mac, change `0.8` to `0.5` before you paste:

```bash
cat >> ~/.hermes/profiles/splash/config.yaml <<'YAML'
compression:
  threshold: 0.8
YAML
```

- **64GB and 128GB:** `0.8` summarizes at 800k, before the in-memory KV limit of about 850k on the source video's 64GB Mac ([06, Hermes settings](06-references.md#hermes-settings-1615)).
- **24GB to 48GB:** `0.5` (estimate, this guide).
- Full manual setup, with the context length for each tier: [configs/hermes-config.yaml](../configs/hermes-config.yaml).

### Any other OpenAI-compatible tool

- Base URL: `http://127.0.0.1:8000/v1`
- API key: any string. Splash needs none unless you set `SPLASH_API_KEY` ([Mac best practices, Privacy and auth](mac-best-practices.md#privacy-and-auth)).
- Model: the id from `curl -s http://127.0.0.1:8000/v1/models`.
- **Keep the start of every request identical** (system prompt, tool list, then the conversation).
  - Splash reuses work from earlier requests only when the beginning matches exactly.
  - Requests that should share that cache also need the same `cache_salt` ([API docs](https://github.com/incoai/splash/blob/main/docs/api.md)).
- **Strict tools:** a tool marked `"strict": true` makes Splash force the arguments to match its JSON schema (fields in schema order, every field required). Use it when tool calls come back malformed.
- **Thinking off:** send `reasoning_effort: "off"` with the thinking-off sampling from [the flag notes](#flags-the-start-script-sets).

### From your own code (Python)

The Python that ships with macOS (3.9) is too old for the current `openai` package, which needs 3.10 or newer ([PyPI](https://pypi.org/project/openai/)), so use Homebrew's:

```bash
brew install python
"$(brew --prefix)/bin/python3" -m venv ~/qwen4-venv
~/qwen4-venv/bin/pip install openai
cat > ~/qwen4_hello.py <<'EOF'
from openai import OpenAI

client = OpenAI(base_url="http://127.0.0.1:8000/v1", api_key="local")
model = client.models.list().data[0].id
reply = client.chat.completions.create(
    model=model,
    messages=[{"role": "user", "content": "Explain MoE models in two sentences."}],
)
print(reply.choices[0].message.content)
EOF
~/qwen4-venv/bin/python ~/qwen4_hello.py
```

- Faster answers without thinking: add `reasoning_effort="off"` to `create(...)`.

### Answers in Korean or other languages

Answers in Korean (or another non-English language) can drift into Chinese characters. Fixes, lightest first: [04, Chinese characters in answers](04-troubleshooting.md#chinese-characters-in-answers).

## Step 9: Day to day

- **Start:** tab 1, `cd ~/qwen4-35b-a3b && scripts/splash_start.sh`.
  - No network, or skip the update check: `scripts/splash_start.sh --offline` (starts the installed model without asking Hugging Face).
- **Stop:** Ctrl+C in tab 1.
- **On battery:** Low Power Mode still runs well. A community test on a 64GB M5 Pro (Splash 1.7.6, `UD-Q4_K_M`) measured 58.9 tok/s at about 5 W average ([wccftech, 12/9](https://wccftech.com/apple-silicon-low-power-mode-m5-pro-draws-5w-qwen4-35b-a3b-60-toks/)).
- **Sleep:** Splash keeps the Mac awake only while requests run.
  - To stop idle sleep between requests too: `caffeinate -i scripts/splash_start.sh`.
  - Closing the lid still sleeps the Mac.
- **Update Splash:** `brew update && brew upgrade splash`. Before changing versions, check [04, Known issues and status](04-troubleshooting.md#known-issues-and-status).
- **Model updates:** an online start checks Hugging Face and downloads only the files that changed in a new model commit; `--offline` skips this.
- **Single-user API server** (the source video's setup): one request at a time, no chat page, no network at start:

```bash
scripts/splash_start.sh --offline --max-concurrent-requests 1 --no-webui
```

## Step 10: Benchmark (optional)

Splash ships a client-side benchmark, `speed.py`, that times any OpenAI-compatible server the same way ([validate.md](https://github.com/incoai/splash/blob/main/docs/validate.md#speed-against-other-engines)). With the server running, from this folder:

```bash
git clone --depth 1 https://github.com/incoai/splash ~/splash-src
scripts/run_bench.sh my-mac --concurrency 1,4
```

- Results go to `benchmarks/results/`.
- How the script gates on an idle Mac, how to run other engines, and this repo's own numbers to compare with: [benchmarks, Run it yourself](../benchmarks/README.md#5-run-it-yourself).

## Step 11: Uninstall

```bash
brew uninstall splash
brew untap incoai/tap               # optional
ls ~/.cache/huggingface/hub          # model and draft folders, models--...
```

Then move these to the Trash in Finder (Cmd+Shift+G opens a path):

- In `~/.cache/huggingface/hub` (or your `HF_HUB_CACHE`):
  - `models--unsloth--Qwen4-35B-A3B-GGUF`.
  - The draft, `models--incoai--Qwen4-35B-A3B-DFlash2`; older installs may also have `models--RadixArk--Qwen4-35B-A3B-Dflash2`.
- `~/Library/Application Support/Splash` (installed-model links, runtime files, thinking key).
- `~/Library/Caches/Splash`, if present.
- Agent settings the launchers wrote: `~/.hermes/profiles/splash`, and the `splash` provider in `~/.pi/agent/models.json`.
- The folder where you saved these scripts, and, if made, `~/qwen4-venv`, `~/qwen4_hello.py`, `~/splash-src`.

Something went wrong at any step: [04. Troubleshooting](04-troubleshooting.md).

---

- **Previous:** [Qwen4-35B-A3B on a Mac (24GB to 128GB)](../README.md)
- **Next:** [02. Settings by Mac memory size (24 to 128GB)](02-tiers-32-48-64-128.md)
