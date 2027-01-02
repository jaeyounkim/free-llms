# 03. Alternative engines

For readers who cannot run Splash, or who prefer another engine: commands, settings and measured speeds for llama.cpp, MLX, Ollama, LM Studio, oMLX and LiteRT-LM.

- **Checked:** 12/17/26.

## When to leave Splash

- **M1 or M2 chip, or macOS older than 26.4:** Splash needs an M3 or newer chip and macOS 26.4 or newer ([Splash README](https://github.com/incoai/splash)). Use [llama.cpp](#llamacpp), which runs on any Apple Silicon Mac, or [oMLX](#omlx) on macOS 15 or newer.
- **16GB Mac:** below Splash's 24GB recommendation ([02, Pick your tier](02-tiers-32-48-64-128.md#pick-your-tier)). Try [LiteRT-LM](#litert-lm).
- **You already use another tool:** each section below gives the model name, the settings and the public speed numbers. Current engine versions live in [Mac best practices, Engine versions](mac-best-practices.md#engine-versions).

## Speeds at a glance

Decode speeds from different Macs, engine versions and settings, so they do not compare one to one. Splash's own numbers: [06, Engine benchmark](06-references.md#engine-benchmark-500) and [05, Pick in one look](05-hardware.md#pick-in-one-look).

| Engine | Decode speed (label, source) |
|---|---|
| llama.cpp | 91.2 tok/s, 118.5 with MTP (code prompts), M5 Max 128GB (official, [Unsloth](https://unsloth.ai/docs/models/qwen4)) |
| MLX (mlx-lm) | 69 to 75 tok/s, M5 Max 128GB (official, [Unsloth](https://unsloth.ai/docs/models/qwen4)) |
| Ollama 0.40.21 | about 90 tok/s, M5 Max 64GB (community, [eppser/qwen4-mac-bench](https://github.com/eppser/qwen4-mac-bench)) |
| LM Studio | 98.5 tok/s, M5 Max, RAM not stated (community, [ai-on-mac.com](https://ai-on-mac.com/articles/qwen4-35b-a3b-mac-en/)) |
| oMLX 0.8.5 | 127 to 178 tok/s, 40-core M5 Max, RAM not stated (community, [llmcheck.net](https://llmcheck.net/blog/qwen4-35b-a3b-mac-ollama-omlx-lm-studio/)) |
| LiteRT-LM | 43.7 tok/s (16GB M6 Mac mini) to 60.3 tok/s (M5 Max, no memory cap) (community, [LiteRT-LM](#litert-lm)) |

## llama.cpp

Runs on any Apple Silicon Mac and macOS version. Source: [Unsloth Qwen4 guide](https://unsloth.ai/docs/models/qwen4#run-qwen4-in-llama-cpp), unless a line says otherwise.

### Install

- Build llama.cpp with Metal ([build docs](https://github.com/ggml-org/llama.cpp/blob/master/docs/build.md)), or `brew install llama.cpp` ([Homebrew formula](https://formulae.brew.sh/formula/llama.cpp)).
- Use a build with Qwen4 support: [PR #33626](https://github.com/ggml-org/llama.cpp/pull/33626) (merged 12/3) or newer.

### Download

- Pick the quant for your Mac:
  - `UD-IQ4_XS` for 24GB, `UD-Q4_K_XL` for 32GB and up (Unsloth).
  - `UD-Q6_K` or `UD-Q8_K_XL` for 128GB (this guide's pick, not from Unsloth).
- The commands below use `UD-Q4_K_XL`. On a 24GB Mac, swap in `UD-IQ4_XS` (both the folder name and the filename).

```bash
brew install python
"$(brew --prefix)/bin/python3" -m venv ~/hf-venv
~/hf-venv/bin/pip install -U huggingface_hub
~/hf-venv/bin/hf download unsloth/Qwen4-35B-A3B-GGUF \
  --include "UD-Q4_K_XL/*" --include "mmproj-BF16.gguf" \
  --local-dir unsloth/Qwen4-35B-A3B-GGUF
```

### Run the server

```bash
llama-server \
  --model unsloth/Qwen4-35B-A3B-GGUF/UD-Q4_K_XL/Qwen4-35B-A3B-UD-Q4_K_XL-00001-of-00002.gguf \
  --mmproj unsloth/Qwen4-35B-A3B-GGUF/mmproj-BF16.gguf \
  --load-mode mmap --lazy-mode on \
  -ot per_layer_token_embd=CPU \
  --temp 1.0 --top-p 0.95 --top-k 20 --min-p 0.0 \
  --spec-type draft-mtp --spec-draft-n-max 2 \
  --ctx-size 65536 \
  --jinja --port 8080
```

- What the flags do:
  - `-ot per_layer_token_embd=CPU` keeps the per-layer embedding (PLE) table, which Unsloth calls the Engram table, out of GPU memory.
  - `--spec-type draft-mtp --spec-draft-n-max 2` turns on the built-in MTP head, which every Unsloth GGUF includes.
  - `--jinja` uses the model's chat template, which tool calls need. Current llama-server enables it by default ([server README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)), so the flag is harmless.
  - `--port 8080` is set on purpose: llama-server's own default port is 9931 ([server README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)).
- MTP speed:
  - Unsloth, M5 Max 128GB (official): 91.2 tok/s without MTP, 118.5 with n-max 1 (code prompts), 118.8 with n-max 3.
- Claude Code can talk to llama-server directly: see [Mac best practices, Claude Code with a local server](mac-best-practices.md#claude-code-with-a-local-server).
- For 1-bit and 2-bit quants (UD-IQ1_S, UD-IQ1_M, UD-IQ2_XXS), Unsloth suggests `--min-p 0.01 --presence-penalty 1.5`.

### Context size (`--ctx-size`)

- Starting point (estimate, this guide; not a published number):
  - `--ctx-size 65536` on 24GB and 32GB Macs.
  - `--ctx-size 131072` on 48GB and up.
- Raise it only while Activity Monitor's memory pressure stays green.
- Set your agent's context length to the same value.

### Memory

- PLE (Engram) table sizes, if you want a smaller or higher-precision one: BF16 40.96GB, Q8_0 21.76GB, Q5_1 15.36GB, IQ4_NL 11.52GB ([Unsloth](https://unsloth.ai/docs/models/qwen4#switching-the-engram-in-unsloth)).
- Unsloth memory guide (RAM plus VRAM, or unified memory):

| Quant | Memory needed |
|---|---|
| 1-bit | 10 to 11GB |
| 2-bit | 12 to 16GB |
| 3-bit | 17 to 19GB |
| 4-bit | 21 to 25GB |
| 5-bit | 26 to 28GB |
| 6-bit | 29 to 31GB |
| 8-bit | 40.5GB (PLE table on SSD) |

- These are Unsloth GGUF sizes with the PLE table left on the SSD; full downloads are larger (UD-Q6_K 50.9GB, UD-Q8_K_XL 62.3GB) ([Unsloth](https://unsloth.ai/docs/models/qwen4)).
- On 64GB and 128GB Macs you can raise the GPU wired-memory limit for llama.cpp and MLX: see [Mac best practices, Memory and wired limit](mac-best-practices.md#memory-and-wired-limit).

## MLX

Apple's mlx-lm with Unsloth's MLX build. Source: [Unsloth Qwen4 guide, MLX section](https://unsloth.ai/docs/models/qwen4#mlx-run-on-mac).

- Use Unsloth's mixed-precision build: [unsloth/Qwen4-35B-A3B-MLX-4bit](https://huggingface.co/unsloth/Qwen4-35B-A3B-MLX-4bit) (34.0GB).
- It needs Unsloth's patch before loading:
  - `from mlx_qwen4_moe import patch_qwen4_moe; patch_qwen4_moe()`.
  - Per the [model card](https://huggingface.co/unsloth/Qwen4-35B-A3B-MLX-4bit), put Unsloth's `mlx_qwen4_moe.py` (from `studio/backend/core/inference/` in the Unsloth repo) next to your script.
- Speed, Unsloth, M5 Max 128GB (official):
  - 512-token prompt: 75 tok/s decode, 2,711 tok/s prefill, 35.0GB peak memory.
  - 4,096-token prompt: 69 tok/s decode, 3,977 tok/s prefill, 36.2GB peak memory.
- Do **not** make your own plain `mlx_lm.convert -q` 4-bit: KL divergence 0.3356 vs 0.0432 for Unsloth's build, so much worse quality ([model card](https://huggingface.co/unsloth/Qwen4-35B-A3B-MLX-4bit)).
- Best fit: 64GB and 128GB Macs, for comfortable headroom. The model card says Unsloth Desktop can offload the PLE table to SSD, so the 4-bit build also runs on 24GB.
- Mainline mlx-lm (the PyPI release) does not support Qwen4 on its own yet; Unsloth's patch above is this guide's workaround. Issue detail: [04, mlx-lm](04-troubleshooting.md#mlx-lm).

## Ollama

- Qwen4 support arrived in Ollama [v0.40.21](https://github.com/ollama/ollama/releases/tag/v0.40.21) (official release notes).
- Run: `ollama run qwen4:35b-a3b`. It is a 37GB download ([ollama.com/library/qwen4/tags](https://ollama.com/library/qwen4/tags)), so use a 48GB or larger Mac (this guide's estimate).
- Speed: about 90 tok/s on an M5 Max 64GB, measured on Ollama 0.40.21 (community, [eppser/qwen4-mac-bench](https://github.com/eppser/qwen4-mac-bench)).
  - Newer: [v0.40.23](https://github.com/ollama/ollama/releases/tag/v0.40.23) (12/14) adds "Faster Qwen4 ... on Apple silicon" (official release notes), so the 0.40.21 number may now be low. This repo measured 150 tok/s on Ollama 0.40.23 on an M5 Pro 64GB ([own run, 12/18/26](../../../docs/13-local-mac.md#our-own-run-qwen4-35b-a3b-on-an-m5-pro-121826)). Update before measuring; v0.40.24 (12/17/26) fixes a crash loading Qwen4 with a draft model ([release notes](https://github.com/ollama/ollama/releases/tag/v0.40.24)).
- Watch out: one user reported that Ollama's defaults froze a 24GB Mac (community, [dev.to](https://dev.to/vladimir_beskorovainyi/run-qwen-4-locally-ollama-defaults-froze-my-24-gb-mac-llamacpp-ran-it-at-5-tokens-a-second-2gk4)).

## LM Studio

- LM Studio is a desktop app with an OpenAI-compatible server. Bionic is a separate app, LM Studio's agent for open models ([lmstudio.ai/bionic](https://lmstudio.ai/bionic)).
- Model: `qwen/qwen4-35b-a3b`, 22GB minimum ([llmcheck.net](https://llmcheck.net/blog/qwen4-35b-a3b-mac-ollama-omlx-lm-studio/)).
- Use LM Studio 0.4.31 (12/9) or newer ([changelog](https://lmstudio.ai/changelog/lmstudio)):
  - Improved default GPU offload for Qwen4 35B-A3B.
  - On Mac, fixed Qwen4 tool use with MLX.
- Speed: 98.5 tok/s on an M5 Max, RAM not stated (community, [ai-on-mac.com](https://ai-on-mac.com/articles/qwen4-35b-a3b-mac-en/), 12/5).
- Bionic can run Qwen4 on Splash. Use Bionic 1.2.6 or newer:
  - 1.2.5 (12/5) added Qwen4-35B-A3B GGUF and MLX model selection for Splash on macOS, and turned "Keep model in memory" off by default for Qwen4 35B-A3B GGUF models ([changelog](https://lmstudio.ai/changelog/bionic-v1.2.5)).
  - 1.2.6 (12/9) fixed some Qwen4 GGUF models failing to load with Splash on macOS and made its Qwen4 memory checks more accurate ([changelog](https://lmstudio.ai/changelog/bionic-v1.2.6)).
- Connect Claude Code to LM Studio: [Mac best practices, Claude Code with a local server](mac-best-practices.md#claude-code-with-a-local-server).

## oMLX

- Needs macOS 15 or newer ([oMLX README](https://github.com/jundot/omlx)).
- Speed: 127 to 178 tok/s on a 40-core M5 Max, RAM not stated, measured on oMLX 0.8.5 (community, five sessions collected by [llmcheck.net](https://llmcheck.net/blog/qwen4-35b-a3b-mac-ollama-omlx-lm-studio/)). Newer oMLX builds exist ([releases](https://github.com/jundot/omlx/releases)); they were not part of this test.
- Can offload the PLE table to SSD; resident weights are then about 22GB ([llmcheck.net](https://llmcheck.net/blog/qwen4-35b-a3b-mac-ollama-omlx-lm-studio/)).
- Splash vs oMLX on one Mac: the source video measured oMLX 0.8.5 against Splash 1.7.7 ([06, Engine benchmark](06-references.md#engine-benchmark-500)).
- More community numbers (YouTube):
  - 2023 M2 Ultra 64GB, oMLX 0.8.5, `oQ4e-mtp` quant with MTP: peak 122.73 tok/s at 4K context ([GeekLab AI](https://www.youtube.com/watch?v=3Vi6NfyW3bo), 12/5).
  - About 400 community oMLX runs, experts offloaded to SSD: a 48GB M5 Pro at about 86 tok/s, a 24GB one at about 22 ([The 10x Stack](https://www.youtube.com/watch?v=XR2gV-EE9HQ), 12/16).
- oQh vs oQe builds on an M3:
  - 128GB M3 Max, Splash 1.8.2, same DFlash2 draft: `oQ4h-mtp` decoded at 101.5 tok/s vs 154.7 for `oQ4e-mtp` (community report [incoai/splash#1264](https://github.com/incoai/splash/issues/1264), 12/16, open, no maintainer reply yet).
  - Only an M3 Max was measured. On an M3 Mac, compare both before picking an oQh build.

## LiteRT-LM

- A community article on Hugging Face (12/15, `litert-community` org) publishes single-file LiteRT-LM builds in [litert-community/Qwen4-35B-A3B](https://huggingface.co/litert-community/Qwen4-35B-A3B), for 16GB and 24GB Macs ([article](https://huggingface.co/blog/litert-community/qwen4-16gb-24gb-litertlm)):
  - Q3 "Balanced" (about 3.4-bit) for 24GB Macs.
  - Q2 "Compact" (about 2.4-bit) for 16GB Macs.
  - Both with full context.
- Install and run on a 16GB Mac (on a 24GB Mac, use `qwen4-35b-a3b-q3.litertlm`). The package is a nightly build:

```bash
brew install uv
uv tool install --upgrade litert-lm-nightly
export PATH="$(uv tool dir --bin):$PATH"
litert-lm run --from-huggingface-repo=litert-community/Qwen4-35B-A3B \
  qwen4-35b-a3b-q2.litertlm --backend=gpu --vision-backend=gpu
```

- Speeds measured by the article's authors (community; prefill / decode tok/s):

| Setup | Speed |
|---|---|
| Q3 on an M5 Max | 3,435 / 60.3 at 4K (no memory cap); 2,111 / 54.4 at 256K (24GB memory cap) |
| Q2 on a 16GB M6 Mac mini | 1,271 / 49.9 at 4K; 875 / 43.7 at 128K |

- Quality (authors' numbers): Q3 scored 92.1% on HumanEval vs 88.4% for their Q4 build, with 16% less GPU memory.

---

- **Previous:** [02. Settings by Mac memory size](02-tiers-32-48-64-128.md)
- **Next:** [04. Troubleshooting](04-troubleshooting.md)
