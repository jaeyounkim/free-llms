[🏠 Home](../README.md) · [◀ Run models on AMD (Radeon, Ryzen AI)](12-local-amd.md) · [Use your local model from your tools ▶](14-local-tools.md)

# 🍎 Run models on a Mac (Apple silicon)

A beginner-friendly guide to running open-weight language models on your own Mac, with no cloud account and no per-token bill. Covers checking your hardware, installing an engine, setting memory limits, and keeping the server private.

> 🧭 Part of [run models on your own computer](10-run-locally.md). Same section: [NVIDIA](11-local-nvidia.md) · [AMD](12-local-amd.md) · [Mac](13-local-mac.md) · [connect your tools](14-local-tools.md) · [Qwen4 speed: AMD vs NVIDIA minis](15-qwen4-on-pcs.md)

Versions checked 12/29/26. Versions and prices change fast; re-check the linked source before you rely on a number.

> 📑 **On this page:** [1. Check your chip, memory, and macOS version](#1-check-your-chip-memory-and-macos-version) · [2. Install Homebrew](#2-install-homebrew) · [3. Pick an engine](#3-pick-an-engine) · [4. Settings that apply across engines](#4-settings-that-apply-across-engines) · [5. Serving an OpenAI-compatible endpoint, kept on 127.0.0.1](#5-serving-an-openai-compatible-endpoint-kept-on-127001) · [6. Troubleshooting](#6-troubleshooting) · [7. Thunderbolt 5: one model across several Macs](#7-thunderbolt-5-one-model-across-several-macs) · [8. Qwen4-35B-A3B on a Mac](#8-qwen4-35b-a3b-on-a-mac) · [9. Which Mac should I buy?](#9-which-mac-should-i-buy) · [10. Cost: local Mac electricity vs. a cloud API](#10-cost-local-mac-electricity-vs-a-cloud-api) · [11. Worked example: local models + Codex for content generation](#11-worked-example-local-models--codex-for-content-generation)

## 1. Check your chip, memory, and macOS version

Apple menu > System Settings > General > About shows your chip, memory and macOS version ([Apple Support, View About settings on Mac](https://support.apple.com/guide/mac-help/view-about-settings-mchlea7173f3/mac)).

Or paste these into Terminal ([sysctl](https://ss64.com/mac/sysctl.html) and [sw_vers](https://ss64.com/mac/sw_vers.html) references):

With zsh, the default Mac shell, run `setopt interactivecomments` first in each Terminal tab. Without it, pasted commands that end in a `#` comment fail.

```bash
sysctl -n machdep.cpu.brand_string                      # chip, e.g. Apple M4 Pro
echo "$(( $(sysctl -n hw.memsize) / 1073741824 ))GB RAM"
sw_vers -productVersion                                 # macOS version
df -h ~ | tail -1                                        # free disk (Avail column)
```

### Sizing guide by unified memory (community)

![Unified memory needed by model, tight fit vs. comfortable fit, from the sizing table below](../images/p13_sizing.png)

Apple Silicon Macs use unified memory shared between CPU and GPU, so your total RAM is the practical ceiling on model size: macOS compression and swap can let a marginal model launch, but they are not a replacement for enough memory ([AI on Mac](https://ai-on-mac.com/articles/unified-memory-mac-en/)). A community sizing guide (not an official Apple or engine source) puts the general tiers as ([AI on Mac, How much unified memory](https://ai-on-mac.com/articles/unified-memory-mac-en/), last reviewed 11/3/26):

| Unified memory | What fits (community) |
|---|---|
| 16GB | 7B-8B models at Q4/Q5, short to moderate context |
| 24-32GB | 12B-32B at Q4: the best all-round starting tier |
| 48-64GB | Many 32B workloads; 70B Q4 on 64GB needs model-specific checks |
| 96-128GB+ | 70B at higher precision, 100B-120B Q4, long context |

The same article gives planning estimates (calculated, not measured) for specific models ([same source](https://ai-on-mac.com/articles/unified-memory-mac-en/)):

- "Tight" means 8K context with about 5GB left for macOS and a few apps.
- "Comfortable" means 32K context with an 8GB app reserve and at most 85% memory use.

| Model (Q4 weights) | Tight fit / comfortable fit |
|---|---|
| Qwen 3.5 9B (5.1GB) | 16GB / 24GB |
| Gemma 4 12B (6.8GB) | 16GB / 24GB |
| gpt-oss 20B MoE (11.9GB) | 24GB / 32GB |
| Qwen 3.8 27B (15.4GB) | 24GB / 36GB |
| Gemma 4 31B (17.5GB) | 32GB / 48GB |
| Qwen 3.6 35B-A3B MoE (19.9GB) | 32GB / 48GB |
| Llama 3.1 70B (39.9GB) | 64GB / 96GB |

Rule of thumb (community, from the same source's definitions):

- Budget the quantized file size plus its KV cache for your context length.
- Then leave about 5GB (tight) to 8GB (comfortable) for macOS and your other apps.

## 2. Install Homebrew

Most engines below install through Homebrew. If `brew --version` already works, skip this.

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

- Paste this straight from the [Homebrew homepage](https://brew.sh) into Terminal (Cmd+Space, type `Terminal`, Return).
- It asks for your Mac password and may install Apple's Command Line Tools ([install.sh](https://github.com/Homebrew/install/blob/HEAD/install.sh)).
- When it finishes, it prints "Next steps". Run the lines it shows; in zsh they look like this:

```bash
echo >> ~/.zprofile
echo 'eval "$(/opt/homebrew/bin/brew shellenv zsh)"' >> ~/.zprofile
eval "$(/opt/homebrew/bin/brew shellenv zsh)"
brew --version
```

Keep Homebrew current before you install or troubleshoot anything else:

```bash
brew update && brew upgrade
```

## 3. Pick an engine

Current stable versions as of 12/29/26:

| Engine | Latest version |
|---|---|
| [Ollama](https://github.com/ollama/ollama/releases) | v0.40.26 (12/23/26) |
| [LM Studio](https://lmstudio.ai/changelog/lmstudio) | 0.4.32 (12/19/26) |
| [llama.cpp](https://github.com/ggml-org/llama.cpp/releases) | v1.2.0 (12/16/26); the daily `b*` builds are prereleases |
| [mlx-lm](https://github.com/ml-explore/mlx-lm/releases) | v0.32.2 (10/15/26, no newer release) |
| [Splash](https://github.com/incoai/splash/releases) | 1.9.3 (12/28/26) |
| [oMLX](https://github.com/jundot/omlx/releases) | v0.8.9 (12/23/26) |

**KQuant**, a newer 4-bit MLX quantization method, measures and corrects for quantization error against the original weights instead of quantizing blindly: one model card reports KL-divergence 0.067 versus 0.249 for standard 4-bit (about 3.7x closer to the unquantized model) while shrinking a demonstrated model from 110.62GB to 105.20GB. Several independent MLX quantizers (pipenetwork, TensorFold, airagrp) describe the same technique. [Qwen3.8-Flash-Next-MLX model card](https://huggingface.co/nace-ai/Qwen3.8-Flash-Next-MLX), covered in [Jaevis Buildlog's 11/13/26 short](https://www.youtube.com/watch?v=Pge7v5fjxfw) (Jaevis Buildlog, 11/13/26).

Oldest macOS for these engines (check yours in section 1):

| Engine | Needs |
|---|---|
| Ollama app | macOS 14 or newer ([Ollama macOS docs](https://github.com/ollama/ollama/blob/main/docs/macos.mdx)) |
| LM Studio | Apple silicon and macOS 14.0 or newer; 16GB+ RAM recommended; Intel Macs not supported ([system requirements](https://lmstudio.ai/docs/app/system-requirements)) |
| MLX (under mlx-lm), from pip | Apple silicon, macOS 15.0 or newer, Python 3.11 or newer ([MLX install docs](https://ml-explore.github.io/mlx/build/html/install.html)) |
| Splash | M3 or newer, macOS 26.4 or newer ([README](https://github.com/incoai/splash)) |
| oMLX | Apple silicon, macOS 15.0 or newer ([README](https://github.com/jundot/omlx)) |

Homebrew lists ready-made Apple silicon builds of Ollama for macOS 15 and newer ([formulae.brew.sh](https://formulae.brew.sh/formula/ollama)). On macOS 14, use the Ollama app from [ollama.com/download](https://ollama.com/download) instead of `brew install`.

Not sure which to pick? See [Which engine is fastest?](#which-engine-is-fastest) at the end of this section.

### Ollama

Simplest to start with: one binary, a model library, an OpenAI-compatible server ([OpenAI compatibility docs](https://github.com/ollama/ollama/blob/main/docs/api/openai-compatibility.mdx)).

```bash
brew install ollama
ollama serve
```

Leave that window open, then in a second Terminal window (Cmd+N):

```bash
ollama run qwen3.8
```

- `qwen3.8` is the 27B model, an 18 to 19GB download ([Ollama library](https://ollama.com/library/qwen3.8)). That is too big for a 16GB Mac.
- On 16GB, run `ollama run qwen3.5:9b` instead, a 6.6 to 7.6GB download ([Ollama tags](https://ollama.com/library/qwen3.5/tags)).
- On a 32GB Mac or larger, you can try Meta's Muse Glimmer 1.5 for coding and agents: `ollama run muse-glimmer-1.5`, a 19GB download, Apache 2.0 license ([Ollama library](https://ollama.com/library/muse-glimmer-1.5)).
- Prefer the app to Homebrew? Open `ollama.dmg` from [ollama.com/download](https://ollama.com/download) and drag Ollama into Applications. When it starts, it checks for the `ollama` command. If it is missing, the app asks permission to link it into `/usr/local/bin` ([Ollama macOS docs](https://docs.ollama.com/macos)).

- Since [v0.40.0](https://github.com/ollama/ollama/releases/tag/v0.40.0), on Apple Silicon, model architectures that the MLX runtime supports run on MLX automatically. The release notes title this "Models run on MLX on Apple Silicon by default."
- v0.40.23 (12/14/26) made Qwen4, Qwen3.8 Flash Next, Qwen 3.6 and Qwen 3.5 faster on Apple silicon, per its [release notes](https://github.com/ollama/ollama/releases/tag/v0.40.23).
- v0.40.24 (12/17/26) fixed a crash loading Qwen4 with a draft model on Apple silicon and improved memory tracking on macOS, per its [release notes](https://github.com/ollama/ollama/releases/tag/v0.40.24).
- v0.40.26 (12/23/26) made Claude Code respond faster on the MLX runner and fixed the macOS install script failing to launch Ollama on some systems, per its [release notes](https://github.com/ollama/ollama/releases/tag/v0.40.26).
- Default bind address is `127.0.0.1:11434` ([Ollama FAQ](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)). Change it with the `OLLAMA_HOST` environment variable; leave it alone unless you need LAN access.
- Set the context window with `OLLAMA_CONTEXT_LENGTH`, e.g. `OLLAMA_CONTEXT_LENGTH=8192 ollama serve` ([same FAQ](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)).
- Models are stored in `~/.ollama/models`; set `OLLAMA_MODELS` to use another folder ([same FAQ](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)).

### LM Studio

A desktop app with a model browser and a built-in OpenAI-compatible server ([LM Studio developer docs](https://lmstudio.ai/docs/developer/openai-compat)). LM Studio says it runs "with MLX and llama.cpp under the hood" ([lmstudio.ai](https://lmstudio.ai)).

- Download from [lmstudio.ai](https://lmstudio.ai); install like any Mac app.
- First run: pick a model from the in-app search, choose an MLX or GGUF (llama.cpp) build, and download it.
- The local server binds to localhost by default. Enabling "Serve on Local Network" switches the bind to a non-localhost address; LM Studio's own docs recommend turning on authentication if you do that ([Serve on network docs](https://lmstudio.ai/docs/developer/core/server/serve-on-network)).
- Its separate agent app, LM Studio Bionic (1.1.5 or newer), can also run Splash models. LM Studio states Splash in Bionic needs an M3 or newer Mac, macOS 26.4 or later, and at least 36GB of unified memory (48GB or more recommended) ([LM Studio blog, Splash engine](https://lmstudio.ai/blog/splash-engine)).

### llama.cpp (via Homebrew)

The reference C/C++ engine. Homebrew ships prebuilt Apple Silicon bottles for macOS 15 (Sequoia) and newer ([formulae.brew.sh](https://formulae.brew.sh/formula/llama.cpp)).

```bash
brew install llama.cpp
llama-server --version
```

- Current Homebrew formula version: 1.2.0 ([formulae.brew.sh](https://formulae.brew.sh/formula/llama.cpp)).
- Start a server with a downloaded GGUF file:

```bash
llama-server --model /path/to/model.gguf --jinja
```

- `llama-server`'s default port is now **9931**; older builds defaulted to 8080 ([older server README](https://github.com/ggml-org/llama.cpp/blob/b6000/tools/server/README.md)). The default bind address is `127.0.0.1` ([current server README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)). Pass `--port 8080` if you need to match an older tutorial.
- `--jinja` uses the Jinja chat-template engine, which tool use needs; current builds already enable it by default, so passing it is harmless ([same README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)).
- It implements OpenAI-compatible chat completions, responses, and embeddings routes, plus Anthropic Messages-compatible chat completions, per its own feature list ([server README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)).
- Set an API key with `--api-key`, `--api-key-file`, or the `LLAMA_API_KEY` environment variable ([same README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)).

### mlx-lm

A Python package for running and fine-tuning LLMs on Apple silicon with MLX ([mlx-lm README](https://github.com/ml-explore/mlx-lm)), the array framework from Apple machine learning research ([MLX README](https://github.com/ml-explore/mlx)).

Easiest install, as a Homebrew formula (currently 0.32.2, [formulae.brew.sh](https://formulae.brew.sh/formula/mlx-lm)):

```bash
brew install mlx-lm
```

MLX, the framework under mlx-lm, stopped shipping ready-made builds for macOS 14 and Python 3.10 in version 0.33.0 (12/17/26) ([MLX releases](https://github.com/ml-explore/mlx/releases)).

Or with pip inside a virtual environment. Homebrew's Python is marked externally managed, so a plain `pip install` into it fails ([Homebrew, Language Runtimes and Packages](https://docs.brew.sh/Language-Runtimes-and-Packages)):

```bash
brew install python
python3 -m venv ~/.venvs/mlx
source ~/.venvs/mlx/bin/activate
python -m pip install -U mlx-lm
```

First run and serving:

```bash
mlx_lm.server --model mlx-community/Mistral-7B-Instruct-v0.3-4bit
```

- This starts a text-generation server "on port `8080` of the `localhost`" ([mlx-lm SERVER.md](https://github.com/ml-explore/mlx-lm/blob/main/mlx_lm/SERVER.md)); the model downloads from Hugging Face on first run if not already cached.
- mlx-lm's own docs call this server "not recommended for production as it only implements basic security checks" ([same doc](https://github.com/ml-explore/mlx-lm/blob/main/mlx_lm/SERVER.md)). Keep it on localhost.
- `--kv-bits`, `--kv-group-size`, and `--quantized-kv-start` (default 5000) quantize the KV cache to save memory on long contexts ([same doc](https://github.com/ml-explore/mlx-lm/blob/main/mlx_lm/SERVER.md)).
  - With `--kv-bits` set, the server handles requests one at a time (no batching).
- Current release: v0.32.2 ([mlx-lm releases](https://github.com/ml-explore/mlx-lm/releases)).

### Splash

A newer inference engine for Apple silicon, with automatic memory planning and a built-in chat page ([Splash README](https://github.com/incoai/splash)).

- Needs an Apple M3 or newer chip and macOS 26.4 or newer ([Splash README](https://github.com/incoai/splash)).
- Prefer no Terminal? The README also offers a desktop app: download it, open the disk image and drag Splash into Applications ([Splash README](https://github.com/incoai/splash)).
- 16GB and 24GB Macs: check Splash's recommended models for [16GB](https://github.com/incoai/splash/blob/main/docs/performance.md#smaller-ggufs-on-16-gb-macs) or [24GB](https://github.com/incoai/splash/blob/main/docs/performance.md#smaller-ggufs-on-24-gb-macs) before you pick one. The command below is the README's quick start.

```bash
brew install incoai/tap/splash
splash serve --model unsloth/Qwen3.8-27B-GGUF:UD-Q4_K_M
```

Once it prints `Ready`, leave that window open and open `http://127.0.0.1:8000` in your browser ([Splash README](https://github.com/incoai/splash)).

- Default listener is `127.0.0.1:8000`. No API key is required unless you set one (see section 5) ([Splash server docs](https://github.com/incoai/splash/blob/main/docs/server.md#network-and-authentication)).
- Current version: 1.9.3 ([Splash releases](https://github.com/incoai/splash/releases)).
- 1.9.3 (12/28/26) adds Mistral 5 Nano with text and image input. Splash says it runs even on a 24GB M6 Mac, and it measured a 27.5 GiB peak server memory in a text-only test on a 36GB M5 Max ([1.9.3 release notes](https://github.com/incoai/splash/releases/tag/1.9.3)).
- Mistral 5 Nano is a preview. Its license is a modified MIT license: companies with over $1 billion in yearly revenue, and businesses that offer it as a hosted service, need a separate agreement with Mistral ([model card](https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview)).
- The release notes give this command, which picks a heavily compressed (2-bit) file ([Unsloth file list](https://huggingface.co/unsloth/NemoChonk-Nano-95B-A7B-Preview-GGUF)):

```bash
splash serve --model unsloth/NemoChonk-Nano-95B-A7B-Preview-GGUF:UD-IQ2_XXS
```

### oMLX

An MLX-based server with a menu bar app; needs macOS 15.0 or newer, Python 3.11 to 3.13 and Apple Silicon ([oMLX README](https://github.com/jundot/omlx)).

```bash
brew tap jundot/omlx https://github.com/jundot/omlx
brew install jundot/omlx/omlx          # add --with-custom-kernel if you have the full Xcode app installed
```

- Current release: v0.8.9 (12/23/26). Its release notes headline faster prefill (reading your prompt) when a PC with an NVIDIA GPU or a second Mac helps your Mac ([oMLX 0.8.9](https://github.com/jundot/omlx/releases/tag/v0.8.9)).
- Upgrade the Homebrew server installed above with `brew update && brew upgrade jundot/omlx/omlx`. Use the full name, because `omlx` alone is also the name of the menu bar app's package ([oMLX README](https://github.com/jundot/omlx)).
- Want the app instead? Run `brew install --cask omlx` (later updates are one click inside the app), or, with no Terminal, download the `.dmg` from [oMLX releases](https://github.com/jundot/omlx/releases) and drag it to Applications ([oMLX README](https://github.com/jundot/omlx)).
- A first-hand report found oMLX conversions of a mixture-of-experts model with a per-layer expert count that varies by layer (some layers 240 experts, some 496) initially failed to load, because older oMLX builds assumed a fixed count and crashed on an empty value; patching 5 spots in the loader fixed it (a 74B model loaded in 3s, a 120B model in 11s); the creator reported that a newer oMLX release now supports this architecture natively, without naming the specific version. [Jaevis Buildlog's 10/30/26 video](https://www.youtube.com/watch?v=Mft7RnlzCEc) (Jaevis Buildlog, 10/30/26).

### Saetta

A free, open-source (MIT, 30 stars as of 12/20/26) engine built specifically for coding agents on Apple silicon, speaking the OpenAI and Anthropic APIs. Its own published benchmarks (M5 Max 128GB) show Qwen3.8-Flash-Next prompt reading at 2,207 to 2,407 tok/s and answering at 66 to 85 tok/s depending on the pack, and Qwen4-35B-A3B answering at 145 to 175 tok/s. [Saetta GitHub](https://github.com/antonellof/saetta).

An earlier community report (Reddit, before an independent hands-on comparison) cited Saetta reading prompts at 1,650 to 1,950 tok/s and generating at 63 to 82 tok/s on a single Apple M5 Max 128GB Mac running Qwen3.8-Flash-Next, with 0.2s follow-up-turn latency at 16K context, broadly in the same range as the project's own published numbers above. [Jaevis Buildlog's 11/18/26 short](https://www.youtube.com/watch?v=uKpI58dOCKQ) (Jaevis Buildlog, 11/18/26).

Jaevis Buildlog's own later hands-on test (published 11/20/26) found different, task-dependent numbers, comparing oMLX against Saetta (both running Qwen3.8-Flash-Next) on the same M5 Max 128GB Mac, 45 minutes per engine:
- HumanEval coding benchmark: oMLX solved 159 of 164 versus Saetta's 157 of 164, not a meaningful gap.
- A from-scratch "Excel to editable PowerPoint chart" build: oMLX finished in 11 minutes versus Saetta's 32 minutes (Saetta re-ran its own process nearly twice as often).
- A 224-item hidden grading rubric across 13 Excel files: oMLX scored 221 of 224 versus Saetta's 144 of 224 on the first attempt and 196 of 224 on a second attempt, still about 2x slower.
- With Saetta's full 113GB 4-bit pack, its follow-up-turn latency beat oMLX (0.22s versus 0.5s, matching Saetta's own claim), but its long-prompt read speed was slower (1,600 to 1,900 tok/s versus oMLX's 2,300 to 2,600 tok/s with the Mac cooled down). The creator attributed oMLX's edge to reusing 93% of previously-read prompt tokens, and concluded there was no reason to switch a production engine from oMLX to Saetta.

[Jaevis Buildlog's 11/20/26 video, "Switch local AI to Saetta? My conclusion after 3 tests"](https://www.youtube.com/watch?v=u00q3KfPyP8) (Jaevis Buildlog, 11/20/26).

### Which engine is fastest?

```mermaid
flowchart TD
  A["Mac with M3 or newer chip<br/>and macOS 26.4+?"] -->|"Yes"| B["Use Splash<br/>(fastest in our run and most<br/>published comparisons)"]
  A -->|"No"| C["Use Ollama<br/>(auto MLX on Apple silicon,<br/>second fastest, no tuning)"]
  B -.->|"Exception, one community test:<br/>Qwen3.6-35B on a Mac mini M6"| D["MLX in LM Studio was faster on prose,<br/>Kapitsa was faster overall"]
  C -->|"Want more control,<br/>comfortable with flags"| E["llama.cpp, with the MTP flag<br/>(about 1.7x faster decode)"]
  F["mlx-lm 0.32.2"] -.->|"could not load<br/>this model today"| G["avoid for now"]
```

Short answer, for a Mac with an M3 or newer chip:
- **Splash** was fastest in our run and in most published comparisons that included it, often by a wide margin.
  - Exceptions: in a Mac mini M6 test, MLX in LM Studio beat it on prose with the 35B model, and Kapitsa beat it on that model overall (see below).
  - It needs an M3 or newer chip and macOS 26.4 or newer ([Splash README](https://github.com/incoai/splash)).
- **Ollama** came second in our run, with no tuning: since v0.40.0 it runs supported models on MLX automatically on Apple silicon ([v0.40.0 release notes](https://github.com/ollama/ollama/releases/tag/v0.40.0)).
- **llama.cpp** was the slowest in our run; turning on MTP (multi-token prediction) made one-request decode about 1.7× faster (about 1.3× with four requests at once).
- **mlx-lm** 0.32.2, its newest release, could not load Qwen4 in our run (`Model type qwen4_moe not supported`).

Treat every number as one machine, one model and one day; check the engine's current version before you rely on it.

#### Our own run: Qwen4-35B-A3B on an M5 Pro, 12/18/26

![Engine decode tok/s, four-request total tok/s, and prompt-read time from our own M5 Pro run](../images/p13_engine_speed.png)

Setup (first-party measurement):
- Apple M5 Pro with a 20-core GPU and 64GB, macOS 27.2.1, on AC power, no swap.
- One engine at a time, fresh server each, the same client for all: `speed.py` from the Splash repo ([speed.py](https://github.com/incoai/splash/blob/main/dev/benchmarks/speed.py)).
  - Short case: 16 coding prompts, greedy, thinking off, up to 1024 output tokens.
  - Long case: one prompt of about 33,170 tokens (engines count it slightly differently), then the same prompt again to test prompt caching.
- Splash and llama.cpp used the same GGUF, Unsloth's UD-Q4_K_M ([Unsloth GGUF](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF)).
- Ollama used its own `qwen4:35b-a3b` model ([Ollama library](https://ollama.com/library/qwen4)); its server log shows it running on Ollama's MLX engine ([Ollama server log](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-ollama.server.log)).

Decode speed, one request at a time (tokens per second, higher is better):

| Engine | Decode tok/s |
|---|---|
| Splash 1.8.2 | 217 |
| Ollama 0.40.23 | 150 |
| llama.cpp 1.2.0 with MTP | 85 |
| llama.cpp 1.2.0 | 51 |
| mlx-lm 0.32.2 | could not load the model |

Four requests at once (total tokens per second):

| Engine | Total tok/s |
|---|---|
| Splash | 356 |
| Ollama | 241 |
| llama.cpp with MTP | 134 |
| llama.cpp | 103 |

Reading a prompt of about 33,170 tokens (time to first token, lower is better):

| Engine | First read / same prompt again |
|---|---|
| Splash | 12.5 s / 0.04 s |
| Ollama | 14.9 s / 14.8 s (no reuse seen) |
| llama.cpp with MTP | 35.0 s / 0.05 s |
| llama.cpp | 33.3 s / 0.05 s |

What to keep in mind:
- Splash and Ollama draft several tokens per step by default (speculative decoding); llama.cpp does so only with the MTP flag.
  - Ollama's server log shows it loading a DFlash2 draft model; Splash's log reports up to 8 tokens per step.
- Ollama ran its own model build, not the GGUF file the others used, so its row compares engine plus model format.
- Ollama 0.40.23 was the Homebrew version that day; v0.40.24 was already on GitHub.
- Not run: oMLX (its Homebrew install suggests a custom kernel build that needs the full Xcode app) and LM Studio (a desktop app that runs llama.cpp and MLX engines).
- Raw results: [setup](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-setup.txt), [script](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-engine_bench.sh).
  - mlx-lm failure: [server log](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-mlxlm.server.log), [run details](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-mlxlm.meta.txt).
  - Printed tables: [Splash](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-splash.log), [Ollama](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-ollama.log), [llama.cpp with MTP](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-llamacpp-mtp.log), [llama.cpp](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-llamacpp.log).
  - Every request: [Splash](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-splash.json), [Ollama](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-ollama.json), [llama.cpp with MTP](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-llamacpp-mtp.json), [llama.cpp](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-llamacpp.json).
  - Server logs: [Splash](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-splash.server.log), [Ollama](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-ollama.server.log), [llama.cpp with MTP](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-llamacpp-mtp.server.log), [llama.cpp](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-llamacpp.server.log).

#### A second run: reasoning effort, concurrency, long context

This guide's own measurement, same Mac (M5 Pro, 64GB), a separate 12/16-12/17/26 session from the engine-comparison table above, Splash 1.8.2 only (no other engine). Raw files, scripts and configs: [`mac/qwen4-35b-a3b/benchmarks/`](../mac/qwen4-35b-a3b/benchmarks/).

- **Reasoning effort changes decode speed.** Thinking off: 210 to 218 tok/s. Reasoning `high`: 201 to 203 tok/s one request at a time, rising to 369 tok/s total with four requests at once (versus 349 to 354 with thinking off).
- **Sampling costs a little speed.** Qwen's guide-recommended sampling (temperature 1.0, top_p 0.95, top_k 20) ran about 7% slower than greedy decoding on the same server, short coding prompts.
- **Longer prompts hold up.** A 128K-token prompt took 59.0 s to first token (2,243 tok/s prefill) and decoded at 141 tok/s. A 265K-token prompt took 130.1 s to first token (2,036 tok/s prefill) and decoded at 165 tok/s, with no sign of the slowdown past 200k tokens reported on Splash 1.8.1.
- **A public 48GB M5 Pro result is lower, with the same pattern.** A community report on a 48GB M5 Pro, 16-core GPU, Splash 1.8.0 ([incoai/splash#1142](https://github.com/incoai/splash/issues/1142), 12/9/26), measured 150.6 tok/s one request at a time and 298.8 tok/s with four. This guide's 64GB, 20-core GPU result on 1.8.2 was 201.1 and 369.1 tok/s for the same cases: most of the gap tracked more tokens generated per decode cycle (which depends on the prompts and draft model used), not the extra GPU cores alone.

#### Published comparisons

**Splash's own numbers** ([Splash performance doc](https://github.com/incoai/splash/blob/main/docs/performance.md), vendor-published):
- Qwen3.6-35B-A3B decode: Splash 175 tok/s on an M5 Pro (20-core GPU) and 209 on an M3 Max (40-core GPU), vs llama.cpp 69 and 66.
- Qwen3.8-27B decode: Splash 74 and 92, vs llama.cpp 16 and 17 (27 and 20 with MTP).
- Launch post, M5 Pro 48GB: Splash decoded 210 tok/s on the 35B model vs 126 for oMLX and 75 for Ollama ([Inco AI blog, 9/17/26](https://inco.ai/blog/splash/)).
- Newer releases: up to 246 tok/s decode for Qwen4 on an M5 Pro 64GB ([Splash 1.7.6](https://github.com/incoai/splash/releases/tag/1.7.6)), and 256 tok/s on a 36GB M5 Max ([Splash 1.8.1](https://github.com/incoai/splash/releases/tag/1.8.1)).

**Independent: Splash vs Ollama vs mlx-lm** ([tudalex.com, 10/8/26](https://tudalex.com/blog/splash-vs-ollama-vs-mlx/)):
- M4 Max (40-core GPU) 128GB, Qwen 3.8 27B 4-bit; Splash 1.0.2, Ollama 0.34.3, mlx-lm 0.31.3.
- Writing code: Splash 122 tok/s, Ollama 65, mlx-lm 29.
- Prose: Splash 64, Ollama 53, mlx-lm 29.

**Independent: oMLX vs llama.cpp** ([Halfpenny Mac](https://halfpennymac.com/omlx-vs-llamacpp-qwen38-27b-mac-benchmark)):
- M4 Pro 24GB, Qwen3.8-27B: oMLX generated 15.8 tok/s vs 10.4 for llama.cpp; prompt reading was about equal (96.6 vs 96.1).
- A repeated prompt came back in 4.0 s on oMLX's cache vs 18.4 s cold.

**Independent: Ollama, LM Studio and mlx-lm on a base M4** ([computingforgeeks, updated 12/7/26](https://computingforgeeks.com/ollama-lm-studio-mlx-mac/)):
- An AWS EC2 Mac with an M4 and 24GB, Qwen3.5-9B, generation tok/s:
  - Ollama default (MLX with MTP): about 27.
  - mlx-lm 0.32.2: about 21.
  - LM Studio: about 20 with MLX, about 17 with llama.cpp.
  - Ollama with a GGUF model: about 17.

**First-hand: comparing models (not engines) on the same engine**, an M5 Max 128GB Mac on oMLX, from a Hermes Agent brain tryout comparing Qwen3.8-Flash-Next against Mac-MLX conversions of NVIDIA's Nemotron 3.5 family: with settings matched to Qwen's, decode speed was Qwen 81 to 94 tok/s, Nemotron-3.5-Bolt-74B 65 to 67 tok/s, and Nemotron-3.5-Super-VL-120B 52 to 54 tok/s; time-to-first-token on one paper was 6.3s for Qwen versus 12.0s for the 120B model (Qwen ran with multi-token prediction on, which the Nemotron MLX conversions lacked). [Jaevis Buildlog's 10/30/26 video](https://www.youtube.com/watch?v=Mft7RnlzCEc) (Jaevis Buildlog, 10/30/26).

**Community: Mac mini M6 32GB** ([HDZucht benchmarks](https://github.com/HDZucht/Mac-Mini-M6-LLM-benchmarks), written with an AI assistant):
- Qwen3.6-35B-A3B: MLX in LM Studio 63 to 69 tok/s; Splash 52 to 70 on prose, 136 on code.
- Qwen3.8-27B: GGUF in LM Studio about 11 to 12 tok/s; Splash 15 to 20 on prose.
- A 10/22/26 update adds Kapitsa (Nace AI), which beat Splash on the 35B model: 69 to 84 tok/s on prose and 160 on code.

## 4. Settings that apply across engines

### GPU wired memory limit

macOS caps how much memory the GPU may keep wired. If a model is large relative to your RAM but still fits, raising the cap can often speed it up ([mlx-lm README](https://github.com/ml-explore/mlx-lm)):

```bash
sudo sysctl iogpu.wired_limit_mb=114688
```

- mlx-lm's handling of large models this way needs macOS 15 or higher ([mlx-lm README](https://github.com/ml-explore/mlx-lm)).
- Replace `114688` with a value larger than the model's size in megabytes but smaller than the Mac's total memory ([mlx-lm README](https://github.com/ml-explore/mlx-lm)).
- The example is for a 128GB Mac: 114688MB is 112GB, leaving the rest for macOS and other apps.
- Resets on every reboot, and `sudo sysctl iogpu.wired_limit_mb=0` restores the default (community: [ModelPiper](https://modelpiper.com/blog/iogpu-wired-limit-mb-mac), [Peddals Blog](https://blog.peddals.com/en/fine-tune-vram-size-of-mac-for-llm/)). Re-run the command after restarting.
- Splash plans its own memory budget at startup, at most nine tenths of the Mac's memory ([Splash server docs](https://github.com/incoai/splash/blob/main/docs/server.md#memory-and-context)).
  - A raised wired limit raises the GPU recommendation that budget follows.
  - Only an explicit `--max-memory` goes past the nine-tenths cap.

### Context length vs. memory

Longer context windows need more memory for the KV cache, on top of the model weights themselves. In the section 1 table, the "comfortable" column assumes a 32K context and the "tight" column 8K ([AI on Mac](https://ai-on-mac.com/articles/unified-memory-mac-en/)). If you raise context length, watch Activity Monitor's Memory Pressure (see Troubleshooting) and back off if it turns yellow or red.

### Model storage location and disk space

Hugging Face downloads (used by mlx-lm, Splash, and `hf download`) are cached under `HF_HUB_CACHE`, which defaults to `$HF_HOME/hub`; `HF_HOME` itself defaults to `~/.cache/huggingface` and also holds your access token ([Hugging Face Hub environment variables](https://huggingface.co/docs/huggingface_hub/package_reference/environment_variables)). Ollama keeps its own models in `~/.ollama/models` ([Ollama FAQ](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)).

To keep Hugging Face models on an external disk instead of your internal SSD:

```bash
export HF_HUB_CACHE="/Volumes/MyDisk/huggingface/hub"
```

- Replace `MyDisk` with an entry from `ls /Volumes`.
- `export` lasts only for that Terminal window; add the line to `~/.zprofile` to keep it.
- To move an existing cache, move the whole `hub` folder, not individual files.
  - Files in each `snapshots` folder are symlinks into the model's `blobs` folder ([Hugging Face, manage your cache](https://huggingface.co/docs/huggingface_hub/guides/manage-cache)).
  - Copying only a snapshot folder leaves broken links.

## 5. Serving an OpenAI-compatible endpoint, kept on 127.0.0.1

All the engines above default to the loopback address, meaning only programs on the same Mac can reach them:

| Engine | Default address, and auth |
|---|---|
| Ollama | `127.0.0.1:11434` ([FAQ](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)). No key; `OLLAMA_HOST` changes the bind address |
| llama-server | `127.0.0.1:9931` ([server README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)). No key by default; `--api-key` / `--api-key-file` / `LLAMA_API_KEY` to require one |
| LM Studio | Localhost only, unless "Serve on Local Network" is turned on ([docs](https://lmstudio.ai/docs/developer/core/server/serve-on-network)). Auth off by default; turning it on requires API tokens ([authentication docs](https://lmstudio.ai/docs/developer/core/authentication)) |
| mlx_lm.server | `127.0.0.1:8080`, no API-key option at all ([server.py](https://github.com/ml-explore/mlx-lm/blob/main/mlx_lm/server.py)); its own docs call it "not recommended for production" ([SERVER.md](https://github.com/ml-explore/mlx-lm/blob/main/mlx_lm/SERVER.md)) |
| Splash | `127.0.0.1:8000` ([server docs](https://github.com/incoai/splash/blob/main/docs/server.md#network-and-authentication)). No key unless you set `--api-key` or `SPLASH_API_KEY` |
| oMLX | `127.0.0.1:8000` ([oMLX CLI](https://github.com/jundot/omlx/blob/main/omlx/cli.py)). `--api-key` sets a key; oMLX refuses a non-loopback bind without one ([README](https://github.com/jundot/omlx)) |

Practical advice:

- Leave every server on `127.0.0.1` unless you specifically need another device to reach it.
- Splash and oMLX both default to port 8000, so run only one of them at a time or give one a different `--port`.
- To use the server from another Mac or machine on your network, prefer an SSH tunnel over opening the port ([ssh `-L`](https://man.openbsd.org/ssh)):
  - The Mac running the server needs Remote Login turned on ([Apple Support](https://support.apple.com/guide/mac-help/allow-a-remote-computer-to-access-your-mac-mchlp1066/mac)).

```bash
ssh -L 8000:127.0.0.1:8000 my-mac.local
```

Replace `my-mac.local` with the server Mac's hostname.

Then point the remote client at `http://127.0.0.1:8000` as if the server were local to it.

- If you must bind to the network directly, use an engine with a key option (llama-server, LM Studio, Splash, oMLX) and set a key first. Keep engines without a key option (mlx_lm.server) on localhost only.
- Point any OpenAI-compatible client (Python's `openai` package, various chat UIs) at the engine's base URL.
  - Ollama: `http://localhost:11434/v1/`, any API key string, which Ollama ignores ([OpenAI compatibility docs](https://github.com/ollama/ollama/blob/main/docs/api/openai-compatibility.mdx)).
  - llama-server: `http://localhost:9931/v1` ([server README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)).
  - Any non-empty string works as the API key unless the engine enforces one.

## 6. Troubleshooting

**Memory pressure or swapping:**
- Open Activity Monitor > Memory and watch the Memory Pressure graph ([Apple Support, check if your Mac needs more RAM](https://support.apple.com/guide/activity-monitor/check-if-your-mac-needs-more-ram-actmntr34865/mac)).
  - Apple: green means your Mac is using its RAM efficiently, yellow that it might eventually need more RAM, red that it needs more RAM.
  - While a model is running, yellow or red usually means the model plus its context plus macOS no longer fit in unified memory (general guidance).
- Fixes, in order: close other memory-heavy apps; pick a smaller or more aggressively quantized model; lower the context length; if you raised `iogpu.wired_limit_mb`, lower it back down a few GB.

**Slow generation:**
- Separate "decode" speed (tokens per second while the model writes) from "prefill" speed (while it reads your input). A long input is often limited by prefill, not decode (general guidance).
- Check whether the model is actually on the GPU rather than in system memory: the PROCESSOR column of `ollama ps` shows `100% GPU`, `100% CPU`, or a split ([Ollama FAQ](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)).
- Make sure you're on the current engine version; for example, Ollama v0.40.23 made several Qwen models faster on Apple silicon ([release notes](https://github.com/ollama/ollama/releases/tag/v0.40.23)).

**Server won't start, or port already in use:**
- Check which port the engine actually defaults to (see the table in section 5).
  - Older tutorials assume llama-server's former default of 8080; the current default is 9931 ([server README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)).
  - Splash and oMLX both use 8000.
- Pick a free port and update your client's base URL to match:
  - llama-server, mlx_lm.server, Splash, oMLX: add `--port 8001`.
  - Ollama: `OLLAMA_HOST=127.0.0.1:8001 ollama serve` ([Ollama FAQ](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)).
  - LM Studio: change Server Port in its server settings ([docs](https://lmstudio.ai/docs/developer/core/server/settings)).

**Disk filling up:**
- Model files accumulate in the Hugging Face cache and in `~/.ollama/models` (see section 4).
  - Check sizes with `du -sh ~/.cache/huggingface ~/.ollama/models`.
  - Delete unused models, or move the caches to an external disk with `HF_HUB_CACHE` and `OLLAMA_MODELS`.

**Fans loud or the Mac running hot:**
- Find what is busy first: open Activity Monitor, click CPU, and choose Window > CPU History to see recent activity ([Apple Support, view CPU activity](https://support.apple.com/guide/activity-monitor/view-cpu-activity-actmntr43452/mac)).
  - A model that is generating text keeps the chip busy, so some fan noise while it runs is normal (general guidance).
  - A process you did not start that holds a full core (100%) or more for hours is a separate background problem, not the model; restart or update that app (general guidance).
- A loud sound is not always the fan. If you use a remote desktop, sound from the remote session can play through your Mac's speakers.
  - In Windows App you choose, per remote PC, whether to play sound on this computer, on the remote PC, or never ([Microsoft Learn, redirect audio in Windows App](https://learn.microsoft.com/en-us/windows-app/device-audio-folder-redirection-teams)).

**A model download keeps a VPN or network security client busy:**
- Clients that inspect or tunnel your traffic do work for every byte, so a fast multi-file model download can keep them busy until it ends (general guidance).
- Use fewer download workers with `hf download <repo> --max-workers 2`; the default is 8 ([hf CLI reference](https://huggingface.co/docs/huggingface_hub/package_reference/cli)).
- Let the download finish before you start the model, so the two loads do not stack (general guidance).

**Less background traffic to your other Apple devices:**
- Handoff works between nearby devices that have Bluetooth and Wi-Fi on and share one Apple Account. To turn it off on macOS Ventura 13 or later, open System Settings > General > AirDrop & Continuity (or AirDrop & Handoff) ([Apple Support, Handoff](https://support.apple.com/en-us/102426)).
- If you do not use them on this Mac, sign out of iMessage in Messages > Settings > iMessage ([Apple Support, set up Messages](https://support.apple.com/guide/messages/set-up-messages-ichte16154fb/mac)) and of FaceTime in FaceTime > Settings > General ([Apple Support, FaceTime sign out](https://support.apple.com/guide/facetime/sign-in-to-or-out-of-facetime-on-mac-fctme7243ba3/mac)).
  - After you sign out of FaceTime, you cannot make or receive calls on this Mac until you sign in again.

## 7. Thunderbolt 5: one model across several Macs

Checked 12/18/26.

- macOS 26.2 added RDMA over Thunderbolt 5. [MLX's distributed backend (JACCL)](https://ml-explore.github.io/mlx/build/html/usage/distributed.html) uses it to split one model across several Macs, so a model too large for any single Mac's memory can still run.
- Requirements: every Mac in the group needs a Thunderbolt 5 port, and RDMA must be turned on once per Mac.
  - Enable it in macOS Recovery: open Terminal there and run `rdma_ctl enable`, then reboot. This cannot be done remotely, even with `sudo`, since it runs before the normal OS loads.
  - Confirm it took with `ibv_devices`.
- This is an MLX feature, not a Splash, Ollama or llama.cpp one; use `mlx-lm`'s distributed launch to spread a model across the cluster.

## 8. Qwen4-35B-A3B on a Mac

Checked 12/18/26. Qwen4-35B-A3B is a mixture-of-experts model that runs well on unified memory because each token only activates a fraction of its weights. See also [Qwen4-35B-A3B: AMD vs NVIDIA mini workstations](15-qwen4-on-pcs.md) for the same model on non-Mac hardware.

### Memory tiers

The model is [`unsloth/Qwen4-35B-A3B-GGUF:UD-Q4_K_M`](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF) (about 37GB to download with its n-gram embedding table (also called the PLE table or "engram"), vision projector and draft model), served with [Splash](https://github.com/incoai/splash) 1.8.2 or newer on an M3 chip or newer with macOS 26.4 or newer. Splash's one memory knob, `--max-memory`, is set per tier:

- **16GB** (M3+): Splash's docs suggest the smaller `unsloth/Qwen4-35B-A3B-GGUF:UD-Q2_K_XL` from 16GB, and `UD-Q4_K_M` from 24GB ([Splash model docs](https://github.com/incoai/splash/blob/main/docs/models.md)).
- **24GB** (MacBook Air/Pro, M3+): `--max-memory 16G --max-context 128K`. Slow: most of the model streams from the SSD. A smaller quant runs faster: `UD-IQ4_XS` is [Unsloth's own recommendation](https://unsloth.ai/docs/models/qwen4) for 24GB Macs; `UD-IQ2_M` is a community report of running well on a 24GB M5 ([Unsloth GGUF discussion #30](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF/discussions/30)).
- **32GB**: `--max-memory 24G --max-context 200K`. About 77% of the routed experts and KV fit in that budget.
- **48GB** (M4 Pro/Max): `--max-memory 34G --max-context 512K`. Community reports (Splash 1.8.0, M5 Pro 48GB) put single-request decode around 150 tok/s.
- **64GB** (M4/M5 Max, Mac Studio): `--max-memory 34G --max-context 1M`, with the DFlash2 speculative-decoding draft on automatically.
- **128GB** (M4/M5 Max, Mac Studio): memory stops being the limit; `--max-memory 64G --max-context 1M` is the fast default, or switch to a larger llama.cpp quant (UD-Q6_K/UD-Q8_K_XL) for a small accuracy gain on long agent work.
- Every tier needs roughly 70GB of free disk for the model files plus SSD KV cache overflow.
- Setup scripts, a sample Hermes agent config, raw benchmark results and a longer setup walkthrough for this model: [`mac/qwen4-35b-a3b/`](../mac/qwen4-35b-a3b/) (`scripts/`, `configs/`, `docs/`, `benchmarks/`, `blog/`).

### Setup (high level)

1. Check chip/RAM/macOS/disk (`sysctl -n machdep.cpu.brand_string`, `sw_vers -productVersion`, `df -h ~`); Splash needs an M3 chip or newer and macOS 26.4 or newer, 16GB RAM or more (see the tiers above), and about 70GB free disk for the `UD-Q4_K_M` setup.
2. Install [Homebrew](https://brew.sh) if you don't already have it, then `brew install incoai/tap/splash`.
3. Start the server at your memory tier's settings (above).
4. Smoke-test the OpenAI/Anthropic-compatible endpoint, then connect a coding agent: Splash ships one-command launchers, `splash claude`, `splash codex`, `splash opencode`, `splash hermes` and `splash pi`, each starting the matching tool pre-pointed at the local server ([Splash server docs](https://github.com/incoai/splash/blob/main/docs/server.md#agent-launchers)).
5. On an M1 or M2 Mac, or macOS older than 26.4, Splash will not run; use llama.cpp instead (see Alternatives below). llama-server's own default port changed to 9931 (from 8080); pass `--port` if a guide you're following expects the old one ([llama.cpp server README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)).

### Alternative engines

Decode speed by engine (public numbers, not fully comparable since RAM and settings differ; the source of each is in [Alternative engines](../mac/qwen4-35b-a3b/docs/03-alternatives.md)): llama.cpp about 91 tok/s without a draft and 118.5 tok/s with MTP speculative decoding on an M5 Max 128GB, MLX (`mlx-lm` with Unsloth's patch; the plain 0.32.2 release cannot load this model) about 69 to 75 tok/s on an M5 Max 128GB, Ollama about 90 tok/s on an M5 Max 64GB, LM Studio about 98.5 tok/s, oMLX about 127 to 178 tok/s (40-core M5 Max, RAM not stated). [LiteRT-LM](https://huggingface.co/litert-community/Qwen4-35B-A3B) also has builds sized for 16GB and 24GB Macs.

To compare quantized versions of this model on agent coding tasks, see Hugging Face's [Local LLM Leaderboard](https://huggingface.co/spaces/OpenEvals/local-llm-leaderboard). It reports DeepSWE pass rate, cost and time per task for GGUF quants and for oMLX quants on a Mac Studio ([its README](https://huggingface.co/spaces/OpenEvals/local-llm-leaderboard/blob/main/README.md)).

### Speed versus other models, and 4-bit vs FP8 vs BF16

A full-day, 12-task real-world comparison on a MacBook Pro M5 Max 128GB (oMLX 0.8.5, 4-bit) found median generation speed (5 runs) of Qwen4-35B-A3B 141.9 tok/s, Qwen3.8-Flash-Next (125B) 88.5 tok/s, and Qwen3.8-27B (dense) 26.1 tok/s, a 1.6x speed edge for Qwen4-35B-A3B over Flash Next. As the model behind Hermes Agent, though, Qwen4-35B-A3B took longer than Flash Next on tasks that use many tools ("computer use"), because it made more tool calls and used 2 to 4 times as many output and thinking tokens. On a dashboard task, Qwen4 took 30:55 and 147,000 tokens; Flash Next took 12:53 and 36,000. The creator would not swap Qwen4 in as the main agent model on a 128GB Mac, but finds it useful as a second model for long documents. Qwen4 held 501 documents (527,175 tokens) in its 1M-token context and answered 20 questions in a row in 4:57, including 3:21 to read them. Flash Next searched again for each question and took 7:23. [Jaevis Buildlog's 12/5/26 video](https://www.youtube.com/watch?v=aNTdFHKVA-g) (Jaevis Buildlog, 12/5/26).

A follow-up test on the same Mac (oMLX 0.8.5) compared Qwen4-35B-A3B at 4-bit, FP8 and original BF16 precision as a Hermes Agent brain:

| Precision | Memory | Median decode |
|---|---|---|
| 4-bit | 34GB | 139.2 tok/s |
| FP8 | 59GB | 79.2 tok/s |
| BF16 (original) | 111GB | 63.4 tok/s |

- Both 4-bit and FP8 scored perfect on 4 short tasks, but FP8 took up to about 53% longer on longer real tasks (a dashboard task: 4-bit 30:55 versus FP8 47:13).
- The original BF16 checkpoint completed only 3 of 9 real Hermes Agent tasks on a 128GB Mac before macOS memory protection killed the remaining runs.
- Long-context reliability also favored the lighter quant: only the 4-bit quant read a document to nearly 1M tokens and found all 5 hidden test notes (about 7.5 minutes, peak memory 94GB); FP8 hit a memory ceiling above roughly 893,000 to 900,000 tokens, and BF16 failed above about 200,000 tokens.
- The 4-bit quant could get stuck in reasoning loops on coordinate-selection sub-tasks (in one run, re-verifying about 40 unique coordinates more than 170 times); of four fixes tested (medium reasoning effort, a "don't re-verify" instruction, and presence_penalty 1.5 each fixed only 2 of 4 attempts), capping the thinking/reasoning token budget at 8,192 tokens was the only reliable fix (4 of 4 correct).
- Working recommendation: the 4-bit quant with a capped thinking-token budget for a 128GB Mac; FP8 is worth it only if you need closer-to-original accuracy and a sub-900K-token context ceiling is enough; on a 64GB Mac, 4-bit is the only realistic option since FP8 alone needs about 60GB.

[Jaevis Buildlog's 12/8/26 video, "Qwen4 4-bit vs FP8: which is better for real Hermes Agent use?"](https://www.youtube.com/watch?v=en1JTZaJPFg) (Jaevis Buildlog, 12/8/26).

### Troubleshooting highlights

- **Recommended Splash version: 1.8.2 or newer** (default INT8 KV cache). The `--kv-format nvfp4` option can loop in long agent sessions at 150k to 426k tokens ([incoai/splash#1127](https://github.com/incoai/splash/issues/1127), open); stay on the INT8 default.
- Decode can slow sharply past about 200k tokens of context on some Splash versions; 1.8.2 reportedly fixes this ([incoai/splash#1225](https://github.com/incoai/splash/issues/1225), open, one retester reports it fixed on 1.8.2).
- In long, tool-heavy agent chats the model can leak its own planning text into answers; reported across several Splash versions, not confirmed as Splash-specific ([incoai/splash#1300](https://github.com/incoai/splash/issues/1300), open, unconfirmed by a maintainer).
- The model sometimes does not end its turn after a tool call ([QwenLM/Qwen4#16](https://github.com/QwenLM/Qwen4/issues/16), open), and tool calls with several parameters can get empty arguments on some llama.cpp builds ([ggml-org/llama.cpp#34529](https://github.com/ggml-org/llama.cpp/issues/34529), open and disputed: a maintainer could not reproduce it on the official checkpoint).

### Hardware recommendation

Fastest measured for this model: a Mac Studio with M5 Ultra, 378 tok/s decode on a 96GB unit with Splash 1.8.1 and the DFlash2 draft model, then any Mac with an M5 Max chip, 64GB or more ([libre-software.net, updated 12/17/26](https://libre-software.net/ai/qwen4-35b-a3b-mac-studio-m5-ultra/)). Memory bandwidth is one reason the Max and Ultra chips measure faster: Apple lists 273 GB/s for the M4 Pro, 307 GB/s for the M5 Pro, and about 410 to 610 GB/s for the M4/M5 Max ([Apple M4 Pro specs](https://support.apple.com/en-us/121553), [M5 Pro/Max specs](https://support.apple.com/en-us/126318)). A Mac with an M5 Pro, 48GB or 64GB, gives strong speed without a Max-tier chip. Minimum to run Splash at all: M3 or newer, macOS 26.4 or newer, 16GB with the smaller `UD-Q2_K_XL` quant ([Splash model docs](https://github.com/incoai/splash/blob/main/docs/models.md)), or 24GB for `UD-Q4_K_M` (slow, since the model streams from the SSD); M1 and M2 Macs cannot run Splash at all. On battery, a 16" MacBook Pro with an M5 Pro (64GB) in Low Power Mode was reported decoding at 58.9 tok/s while drawing a mean 5 W, versus 121.7 tok/s at 27.5 W in High Power Mode: about half the speed, but the same fixed workload used roughly 2.7x less total energy, so about 2.7x more such sessions fit on one battery charge ([wccftech, reporting a community Reddit measurement](https://wccftech.com/apple-silicon-low-power-mode-m5-pro-draws-5w-qwen4-35b-a3b-60-toks/)). See also the [AMD vs NVIDIA mini workstation comparison](15-qwen4-on-pcs.md) for the same model on other hardware.

## 9. Which Mac should I buy?

Checked 12/18/26. Prices move weekly, so re-check the current price before you buy.

- **[Mac Studio](https://www.apple.com/mac-studio/) M5 Max or M5 Ultra**, best all-round workstation for chat and big models
  - Refreshed 8/25/26; the M4 Max and M3 Ultra models are superseded, and the Mac Pro was discontinued 3/26/26 ([Apple Newsroom](https://www.apple.com/newsroom/2026/08/apple-introduces-new-mac-studio-with-m5-max-and-m5-ultra/), [9to5Mac](https://9to5mac.com/2026/03/26/apple-discontinues-the-mac-pro/)).
  - M5 Max: 18-core CPU, up to 40-core GPU, up to 128GB unified memory, 460 to 614 GB/s. From $2,499; 128GB needs the 40-core GPU and starts at $5,099. For $400 more than that 128GB configuration, the M5 Ultra with 96GB has 2x the bandwidth.
  - M5 Ultra: 36-core CPU, up to 80-core GPU, up to 512GB, 1.2 TB/s. From $5,499; 512GB/16TB about $29,799. Apple claims up to 4.3x the AI compute of the M3 Ultra ([Apple Newsroom](https://www.apple.com/newsroom/2026/08/apple-introduces-new-mac-studio-with-m5-max-and-m5-ultra/)).
  - Highest memory bandwidth per dollar among unified-memory boxes, so the fastest token generation; no CUDA, so MLX, llama.cpp, Ollama or LM Studio only.
  - Versus the [NVIDIA DGX Spark](11-local-nvidia.md#7-which-hardware-should-i-buy) (128GB, 273 GB/s): the M5 Max's 460-614 GB/s is 1.7x to 2.2x that bandwidth, and the M5 Ultra's 1.2 TB/s is 4.4x it, so both Mac Studio tiers decode faster on dense and large MoE models. The Spark wins on prompt processing (prefill); on the Mac Studio, very long prompts on very large models can take minutes before the first token appears.
  - 128GB runs gpt-oss-120b and roughly 200B-parameter MoE models; 512GB runs DeepSeek-class (about 670B parameter) models at 4-bit. The previous-generation M3 Ultra, 512GB, already ran DeepSeek R1 671B at about 17 to 18 tok/s ([MacRumors](https://www.macrumors.com/2025/03/17/apples-m3-ultra-runs-deepseek-r1-efficiently/)).
- **[MacBook Pro](https://www.apple.com/macbook-pro/) 16" M5 Max**, best laptop for big models with speed and battery life
  - Up to 128GB, 614 GB/s.
  - 14" and 16" both ship; the 16" is the better pick for sustained workloads (bigger cooler, quieter fans). The 14" measured about 18 hours average battery life in one review ([TechRadar](https://www.techradar.com/computing/apples-latest-macbook-pro-surges-ahead-for-battery-life-but-with-one-disappointing-surprise)).
- **Trade-offs versus other platforms**: no CUDA (use MLX/llama.cpp/Ollama/LM Studio instead of the NVIDIA stack), and prompt processing (prefill) on very long documents is slower than on NVIDIA GPUs or the DGX Spark; see [Which hardware should I buy?](11-local-nvidia.md#7-which-hardware-should-i-buy) on the NVIDIA page and [12-local-amd.md](12-local-amd.md#7-which-hardware-should-i-buy) on the AMD page for comparison.

## 10. Cost: local Mac electricity vs. a cloud API

A first-hand day-long test re-ran a daily news cron (article judging on a MacBook M1 Pro 16GB via LM Studio running Qwen3.5-9B; Korean titles/summaries on a MacBook M5 Max 128GB via oMLX running Qwen3.8-Flash-Next) through a cloud model (via a coding-agent subscription, effort medium) for comparison, for one day:
- Cloud: 2,427 calls (1,811 judgments plus 616 summaries), at $0.73 for the day (about $22/month).
- Local: electricity only, measured at about 0.24 kWh for the day (about $0.04/day, about $1.10/month at a residential tier-2 rate), since the hardware is already owned.
- Blind grading (by a third model, not told which answer came from which system) of 136 sampled articles found the cloud model won 50 of 80 disputed judgments (local won 13, both right 8, both wrong 9) and was preferred on 30 of 40 summaries (local preferred on 7, 3 rated similar); the 80 and 40 are the creator's sampled subsets of the 136 articles where the two systems' judgments or summaries disagreed enough to need grading, not two separate samples. The local model's errors included confusing the Philadelphia Semiconductor Index with a non-semiconductor index, mistranslating a Taiwan-dollar stock price, and leaving Chinese words untranslated in a summary.

Treat this as one creator's one day of real traffic on two specific small local models, not a general local-versus-cloud quality verdict: a bigger local model for the article-judging stage (such as Qwen4-35B-A3B or Qwen3.8-Flash-Next, in place of the 9B judge) would likely close some of that quality gap at the cost of more electricity and slower throughput; the summarization stage already used Qwen3.8-Flash-Next. [Jaevis Buildlog's 11/26/26 short](https://www.youtube.com/watch?v=WJqO6TAUshM) (Jaevis Buildlog, 11/26/26).

## 11. Worked example: local models + Codex for content generation

A first-hand build of a 200-level spot-the-difference game on a MacBook M5 Max 128GB combined a local model with a cloud coding agent: the local model Qwen3.8-Flash-Next picked edits for 117 of the 200 levels versus the cloud agent (Codex) for 74 (9 unrecorded); in a direct retest on one image with 5 planted edits, the cloud agent identified all 5 correctly while the local model identified only 2.

- The local vision model Gemma (4, 31B) was used to judge whether a proposed edit was "spot the difference"-appropriate, but passed both near-invisible and too-obvious edits, making it an unreliable judge for this task.
- Image generation used Qwen-Image, which struggled with object-addition edits; recoloring was done in a separate paint program, and erasing objects left blurry smears.
- Estimated cost for the 200-level game: about $0.22/level (about $43 total) using the cloud agent only for edit judgment, versus an estimated $102 if the cloud agent also drew the images (extrapolated from one test level, assuming first-try success); the actual work was covered by spare quota on an existing $100/month subscription, not billed separately.

Game and source: [dadak-spotdiff](https://wonjho-crypton.github.io/dadak-spotdiff/) ([GitHub](https://github.com/wonjho-crypton/dadak-spotdiff)). [Jaevis Buildlog's 11/30/26 video](https://www.youtube.com/watch?v=9a4pMLaoGps) (Jaevis Buildlog, 11/30/26).

---

## 📚 Sources

Every public page this section cites, opened and checked:

1. <https://support.apple.com/guide/mac-help/view-about-settings-mchlea7173f3/mac>
2. <https://ss64.com/mac/sysctl.html>
3. <https://ss64.com/mac/sw_vers.html>
4. <https://ai-on-mac.com/articles/unified-memory-mac-en/>
5. <https://brew.sh>
6. <https://github.com/Homebrew/install/blob/HEAD/install.sh>
7. <https://github.com/ollama/ollama/releases>
8. <https://lmstudio.ai/changelog/lmstudio>
9. <https://github.com/ggml-org/llama.cpp/releases>
10. <https://github.com/ml-explore/mlx-lm/releases>
11. <https://github.com/incoai/splash/releases>
12. <https://github.com/jundot/omlx/releases>
13. <https://huggingface.co/nace-ai/Qwen3.8-Flash-Next-MLX>
14. <https://www.youtube.com/watch?v=Pge7v5fjxfw>
15. <https://github.com/ollama/ollama/blob/main/docs/macos.mdx>
16. <https://lmstudio.ai/docs/app/system-requirements>
17. <https://ml-explore.github.io/mlx/build/html/install.html>
18. <https://github.com/incoai/splash>
19. <https://github.com/jundot/omlx>
20. <https://formulae.brew.sh/formula/ollama>
21. <https://ollama.com/download>
22. <https://github.com/ollama/ollama/blob/main/docs/api/openai-compatibility.mdx>
23. <https://ollama.com/library/qwen3.8>
24. <https://ollama.com/library/qwen3.5/tags>
25. <https://ollama.com/library/muse-glimmer-1.5>
26. <https://docs.ollama.com/macos>
27. <https://github.com/ollama/ollama/releases/tag/v0.40.0>
28. <https://github.com/ollama/ollama/releases/tag/v0.40.23>
29. <https://github.com/ollama/ollama/releases/tag/v0.40.24>
30. <https://github.com/ollama/ollama/releases/tag/v0.40.26>
31. <https://github.com/ollama/ollama/blob/main/docs/faq.mdx>
32. <https://lmstudio.ai/docs/developer/openai-compat>
33. <https://lmstudio.ai>
34. <https://lmstudio.ai/docs/developer/core/server/serve-on-network>
35. <https://lmstudio.ai/blog/splash-engine>
36. <https://formulae.brew.sh/formula/llama.cpp>
37. <https://github.com/ggml-org/llama.cpp/blob/b6000/tools/server/README.md>
38. <https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md>
39. <https://github.com/ml-explore/mlx-lm>
40. <https://github.com/ml-explore/mlx>
41. <https://formulae.brew.sh/formula/mlx-lm>
42. <https://github.com/ml-explore/mlx/releases>
43. <https://docs.brew.sh/Language-Runtimes-and-Packages>
44. <https://github.com/ml-explore/mlx-lm/blob/main/mlx_lm/SERVER.md>
45. <https://github.com/incoai/splash/blob/main/docs/performance.md#smaller-ggufs-on-16-gb-macs>
46. <https://github.com/incoai/splash/blob/main/docs/performance.md#smaller-ggufs-on-24-gb-macs>
47. <https://github.com/incoai/splash/blob/main/docs/server.md#network-and-authentication>
48. <https://github.com/incoai/splash/releases/tag/1.9.3>
49. <https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview>
50. <https://huggingface.co/unsloth/NemoChonk-Nano-95B-A7B-Preview-GGUF>
51. <https://github.com/jundot/omlx/releases/tag/v0.8.9>
52. <https://www.youtube.com/watch?v=Mft7RnlzCEc>
53. <https://github.com/antonellof/saetta>
54. <https://www.youtube.com/watch?v=uKpI58dOCKQ>
55. <https://www.youtube.com/watch?v=u00q3KfPyP8>
56. <https://github.com/incoai/splash/blob/main/dev/benchmarks/speed.py>
57. <https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF>
58. <https://ollama.com/library/qwen4>
59. <https://github.com/incoai/splash/issues/1142>
60. <https://github.com/incoai/splash/blob/main/docs/performance.md>
61. <https://inco.ai/blog/splash/>
62. <https://github.com/incoai/splash/releases/tag/1.7.6>
63. <https://github.com/incoai/splash/releases/tag/1.8.1>
64. <https://tudalex.com/blog/splash-vs-ollama-vs-mlx/>
65. <https://halfpennymac.com/omlx-vs-llamacpp-qwen38-27b-mac-benchmark>
66. <https://computingforgeeks.com/ollama-lm-studio-mlx-mac/>
67. <https://github.com/HDZucht/Mac-Mini-M6-LLM-benchmarks>
68. <https://modelpiper.com/blog/iogpu-wired-limit-mb-mac>
69. <https://blog.peddals.com/en/fine-tune-vram-size-of-mac-for-llm/>
70. <https://github.com/incoai/splash/blob/main/docs/server.md#memory-and-context>
71. <https://huggingface.co/docs/huggingface_hub/package_reference/environment_variables>
72. <https://huggingface.co/docs/huggingface_hub/guides/manage-cache>
73. <https://lmstudio.ai/docs/developer/core/authentication>
74. <https://github.com/ml-explore/mlx-lm/blob/main/mlx_lm/server.py>
75. <https://github.com/jundot/omlx/blob/main/omlx/cli.py>
76. <https://man.openbsd.org/ssh>
77. <https://support.apple.com/guide/mac-help/allow-a-remote-computer-to-access-your-mac-mchlp1066/mac>
78. <https://support.apple.com/guide/activity-monitor/check-if-your-mac-needs-more-ram-actmntr34865/mac>
79. <https://lmstudio.ai/docs/developer/core/server/settings>
80. <https://support.apple.com/guide/activity-monitor/view-cpu-activity-actmntr43452/mac>
81. <https://learn.microsoft.com/en-us/windows-app/device-audio-folder-redirection-teams>
82. <https://huggingface.co/docs/huggingface_hub/package_reference/cli>
83. <https://support.apple.com/en-us/102426>
84. <https://support.apple.com/guide/messages/set-up-messages-ichte16154fb/mac>
85. <https://support.apple.com/guide/facetime/sign-in-to-or-out-of-facetime-on-mac-fctme7243ba3/mac>
86. <https://ml-explore.github.io/mlx/build/html/usage/distributed.html>
87. <https://github.com/incoai/splash/blob/main/docs/models.md>
88. <https://unsloth.ai/docs/models/qwen4>
89. <https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF/discussions/30>
90. <https://github.com/incoai/splash/blob/main/docs/server.md#agent-launchers>
91. <https://huggingface.co/litert-community/Qwen4-35B-A3B>
92. <https://huggingface.co/spaces/OpenEvals/local-llm-leaderboard>
93. <https://huggingface.co/spaces/OpenEvals/local-llm-leaderboard/blob/main/README.md>
94. <https://www.youtube.com/watch?v=aNTdFHKVA-g>
95. <https://www.youtube.com/watch?v=en1JTZaJPFg>
96. <https://github.com/incoai/splash/issues/1127>
97. <https://github.com/incoai/splash/issues/1225>
98. <https://github.com/incoai/splash/issues/1300>
99. <https://github.com/QwenLM/Qwen4/issues/16>
100. <https://github.com/ggml-org/llama.cpp/issues/34529>
101. <https://libre-software.net/ai/qwen4-35b-a3b-mac-studio-m5-ultra/>
102. <https://support.apple.com/en-us/121553>
103. <https://support.apple.com/en-us/126318>
104. <https://wccftech.com/apple-silicon-low-power-mode-m5-pro-draws-5w-qwen4-35b-a3b-60-toks/>
105. <https://www.apple.com/mac-studio/>
106. <https://www.apple.com/newsroom/2026/08/apple-introduces-new-mac-studio-with-m5-max-and-m5-ultra/>
107. <https://9to5mac.com/2026/03/26/apple-discontinues-the-mac-pro/>
108. <https://www.macrumors.com/2025/03/17/apples-m3-ultra-runs-deepseek-r1-efficiently/>
109. <https://www.apple.com/macbook-pro/>
110. <https://www.techradar.com/computing/apples-latest-macbook-pro-surges-ahead-for-battery-life-but-with-one-disappointing-surprise>
111. <https://www.youtube.com/watch?v=WJqO6TAUshM>
112. <https://wonjho-crypton.github.io/dadak-spotdiff/>
113. <https://github.com/wonjho-crypton/dadak-spotdiff>
114. <https://www.youtube.com/watch?v=9a4pMLaoGps>

---

[🏠 Home](../README.md) · [◀ Run models on AMD (Radeon, Ryzen AI)](12-local-amd.md) · [Use your local model from your tools ▶](14-local-tools.md)

<sub>Last updated 1/2/27. Public sources only.</sub>
