# 04. Troubleshooting

For anyone whose Qwen4 setup misbehaves: find your symptom; each fix links the step it changes. This page also owns the status of known issues and version pins.

- **Checked:** 12/17/26.

## Known issues and status

Status as of 12/17. The history behind each issue is in [06, Splash versions](06-references.md#splash-versions-648).

- **Recommended Splash: 1.8.2 (12/14) or newer**, with the default INT8 KV cache. Why: [01, Why 1.8.2](01-setup-step-by-step.md#why-182).
- [incoai/splash#1127](https://github.com/incoai/splash/issues/1127): with `--kv-format nvfp4`, agent turns loop at 150k to 426k context. **Open**, no comments.
  - Fix: do not use `--kv-format nvfp4`. The start script keeps the INT8 default.
- [incoai/splash#1225](https://github.com/incoai/splash/issues/1225): decode halves past 200k tokens on 1.8.1. **Open.**
  - A different user (CarloArpini) retested on 1.8.2 on 12/15 (M3 Ultra) and wrote "from our side this looks fully fixed by 1.8.2."
- [incoai/splash#1300](https://github.com/incoai/splash/issues/1300) (watch item): **open report** from 12/17, not yet confirmed by a maintainer.
  - Reported: in long, tool-heavy agent chats, Qwen4 writes planning text ("I need to investigate this further. Let me check the details.") into its answers. Seen on Splash 1.7.8 to 1.8.2 with INT8 KV and effort `high`.
  - The reporter ties it to the switch to Qwen4, not to a Splash version.
- [QwenLM/Qwen4#16](https://github.com/QwenLM/Qwen4/issues/16): the model sometimes does not end its turn after a tool call. **Open** (since 12/4).
- [ggml-org/llama.cpp#34529](https://github.com/ggml-org/llama.cpp/issues/34529): tools with several parameters get empty arguments. **Open, disputed**: a maintainer could not reproduce it on the official Qwen4 checkpoint.
  - Full detail: [Known issues by engine, llama.cpp](#llamacpp-metal).
- [incoai/splash#1264](https://github.com/incoai/splash/issues/1264): `oQ4h-mtp` much slower than `oQ4e-mtp` on an M3 Max. Details: [03, oMLX](03-alternatives.md#omlx).

## Known issues by engine (Ollama, LM Studio, mlx-lm, llama.cpp)

Issues specific to engines other than Splash, confirmed on public pages as of 12/17. Install commands for each engine: [03, Alternative engines](03-alternatives.md).

### Ollama

- Needs **Ollama 0.40.21** (12/4) or newer for `qwen4:35b-a3b` to exist at all ([release](https://github.com/ollama/ollama/releases/tag/v0.40.21), [model tags](https://ollama.com/library/qwen4/tags)).
- If generation stops normally but the model never emits the closing `</think>` tag, Ollama returns the whole answer as `thinking` with empty `content`. **Open**, 0.40.21 ([ollama/ollama#20230](https://github.com/ollama/ollama/issues/20230)).
- If the model's own reasoning text mentions the literal string `</think>`, Ollama splits there and leaks a stray `</think>` into the visible answer. **Open**, 0.40.22 ([ollama/ollama#20440](https://github.com/ollama/ollama/issues/20440)).
- The MLX runner crashed past about 2k tokens of context (a Metal compiler abort, seen as HTTP 500 or a truncated stream). **Fixed** after 0.40.21: update to the latest release ([ollama/ollama#20173](https://github.com/ollama/ollama/issues/20173)).
- Running several requests at once on the MLX runner (`OLLAMA_NUM_PARALLEL` above 1) can mix up two conversations' context. **Open**, 0.40.21, MLX runner only. Workaround: `OLLAMA_NUM_PARALLEL=1`, or pull the GGUF tag instead of the `-nvfp4` one ([ollama/ollama#20402](https://github.com/ollama/ollama/issues/20402)).
- Wide (landscape) images sometimes get a confidently wrong, unrelated answer; square or portrait crops of the same image read correctly. **Open, disputed**: a maintainer could not reproduce it ([ollama/ollama#20206](https://github.com/ollama/ollama/issues/20206)).

### LM Studio and mlx-engine

- Needs **LM Studio 0.4.31** (12/9) or newer, plus `lms runtime update --all`, for Qwen4 tool use on MLX ([changelog](https://lmstudio.ai/changelog/lmstudio)).
- On 0.4.30 and earlier, the MLX engine returned the raw tool-call text (`<tool_call><function=...>`) instead of calling the tool; GGUF was not affected. **Fixed in 0.4.31** ([lmstudio-ai/lmstudio-bug-tracker#2738](https://github.com/lmstudio-ai/lmstudio-bug-tracker/issues/2738)).
- A sustained parallel agent session (an hour or more) can crash the MLX engine with a Metal buffer-limit error and unload the model; later requests then get HTTP 400. **Open**, 0.4.31, MLX engine build `app-mlx-generate-mac14-arm64@46`, seen with 8-bit MTP and `--parallel 4` ([lmstudio-ai/lmstudio-bug-tracker#2759](https://github.com/lmstudio-ai/lmstudio-bug-tracker/issues/2759)).
  - Workaround: restart the server periodically, or lower `--parallel`.
- On a memory-constrained Mac (22GB or less), raise the GPU wired-memory ceiling before loading: [Mac best practices, Memory and wired limit](mac-best-practices.md#memory-and-wired-limit).
- Plain 4-bit MLX ([mlx-community/Qwen4-35B-A3B-4bit](https://huggingface.co/mlx-community/Qwen4-35B-A3B-4bit)) loops on most prompts under oMLX. Workaround: use a mixed-precision build (`oQ4e`/`oQ6e`) instead of the plain 4-bit pack ([discussion #2](https://huggingface.co/mlx-community/Qwen4-35B-A3B-4bit/discussions/2)).
- Video input is not supported by any current MLX build; image input works only through mlx-vlm-based builds ([lmstudio-ai/mlx-engine](https://github.com/lmstudio-ai/mlx-engine)).

### mlx-lm

- Mainline mlx-lm (the PyPI release) does not support Qwen4 yet: loading raises `ValueError: Model type qwen4_moe not supported`. The patches are two open, unmerged PRs, [ml-explore/mlx-lm#2140](https://github.com/ml-explore/mlx-lm/pull/2140) (text) and [#2141](https://github.com/ml-explore/mlx-lm/pull/2141) (image).
  - To use them directly: `pip install -U git+https://github.com/ml-explore/mlx-lm.git@refs/pull/2141/head`, inside a virtual environment. This guide's own MLX route avoids this by using Unsloth's patch instead ([03, MLX](03-alternatives.md#mlx)).
- The PR-branch vision conversion drops the MTP head and does not support video input ([mlx-community/Qwen4-35B-A3B-4bit model card](https://huggingface.co/mlx-community/Qwen4-35B-A3B-4bit)).
- `mlx_lm.server` without `--max-kv-size` could wire most of a Mac's memory and panic the kernel once an agent session's context grew past about 58k tokens. **Fixed in mlx-lm 0.31.0** ([ml-explore/mlx-lm#883](https://github.com/ml-explore/mlx-lm/issues/883)).
  - 0.31.0 added `--max-kv-size` and cache-size limits; pass `--max-kv-size` on long agent sessions.
- A missing readout scale in the architecture's `gated_delta_update` produced incoherent output (about 11x too large) before a fix. **Fixed on `main`** ([ml-explore/mlx-lm#1798](https://github.com/ml-explore/mlx-lm/issues/1798)); keep your mlx-lm checkout current.
- Per-module quantization overrides can be silently dropped when a model's `sanitize()` step renames weights, which matters for Qwen4's mixed-precision scheme (router and vision stay bf16). **Open** ([ml-explore/mlx-lm#1924](https://github.com/ml-explore/mlx-lm/issues/1924)).
- The unified-memory wired-limit workaround applies here too: [Mac best practices, Memory and wired limit](mac-best-practices.md#memory-and-wired-limit).

### llama.cpp (Metal)

- Needs a build from **12/3 or newer** (first native support, [build b12969](https://github.com/ggml-org/llama.cpp/releases/tag/b12969)), or you will see `unknown pre-tokenizer 'qwen4'`.
- Tools with two or more parameters can get empty arguments back. **Open, disputed** ([ggml-org/llama.cpp#34529](https://github.com/ggml-org/llama.cpp/issues/34529)).
  - Maintainer aldehir could not reproduce it on the official Qwen4 checkpoint and suspects it is specific to a third-party conversion, not stock weights.
- Vision needs a separate projector file (`mmproj-BF16.gguf`) via `llama-mtmd-cli --mmproj ... --image ...`; Unsloth's default conversion is text-only unless you fetch it ([Unsloth guide](https://unsloth.ai/docs/models/qwen4)).
- Output drifts more than Qwen3.6 at the same quant level in one backend comparison; reported as Vulkan vs CPU, not yet confirmed Metal-specific. **Open** ([ggml-org/llama.cpp#34491](https://github.com/ggml-org/llama.cpp/issues/34491)).
- Community view on quant quality: dynamic quants (Unsloth) hold up at IQ2 to IQ3 on easy tasks but degrade on long or hard tasks, and that degradation is backend-sensitive ([discussion #65](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF/discussions/65)). This guide's own quant-accuracy table: [06, Quant accuracy](06-references.md#quant-accuracy-812).
- The GPU wired-memory ceiling applies here too: [Mac best practices, Memory and wired limit](mac-best-practices.md#memory-and-wired-limit).

## Chinese characters in answers

- Symptom: Korean (or other non-English) answers contain Chinese characters.
- Cause: the tokenizer has about 8x more Chinese-character tokens than Korean (Hangul) ones, so sampling drifts toward Chinese characters. Evidence: [06, Chinese characters in Korean answers](06-references.md#chinese-characters-in-korean-answers-1010).
- Fixes, lightest first:
  1. Keep `presence_penalty` at 0 in thinking mode. The start script does not set it, and the [Qwen model card](https://huggingface.co/Qwen/Qwen4-35B-A3B) warns that a high value can cause language mixing.
  2. Add a system message: "Answer only in Korean."
  3. Apply [LPFchan/Qwen4-35B-A3B-Multilingual-Fix-LoRA](https://huggingface.co/LPFchan/Qwen4-35B-A3B-Multilingual-Fix-LoRA) (17.7MiB). In the source video, Chinese characters appeared in 7 of 11 Korean answers before and 0 after; decode fell from 149 to 144 tok/s and the agent score from 7.22 to 6.41.
  4. Korean-only community variant: [jaymunsh/qwen4-35b-a3b-ko-langfix](https://github.com/jaymunsh/qwen4-35b-a3b-ko-langfix) (an MLX 4-bit merge, not tested by this repo).
- Skip the fix if you work mostly in English.

## Memory pressure

- Symptom: swapping or very slow answers; Activity Monitor shows yellow or red memory pressure; one answer takes minutes.
- Fix: lower the memory cap by 2 to 4G and restart, e.g. `MAX_MEMORY=30G scripts/splash_start.sh` on a 64GB Mac (default 34G). Your tier's default: [02, Pick your tier](02-tiers-32-48-64-128.md#pick-your-tier); the setting itself: [01, Step 6](01-setup-step-by-step.md#step-6-start-the-server).
  - In the source video, a 64GB Mac with no cap was slow on a 759k-token input: the slide gives 262 s for one answer, the narration says 26 s ([06, Source video](06-references.md#source-video)).
- Close the browser tabs and apps you do not need; they share the same memory.
- Check swap: `sysctl vm.swapusage`.
- Running llama.cpp, MLX or mlx-lm directly instead of Splash: raise the GPU wired-memory ceiling instead, per engine: [Known issues by engine](#known-issues-by-engine-ollama-lm-studio-mlx-lm-llamacpp) and [Mac best practices, Memory and wired limit](mac-best-practices.md#memory-and-wired-limit).

## Disk full

- Splash needs about 37GB of model files plus up to 32GiB of KV cache on the SSD.
- Check: `df -h ~`. Keep about 70GB free on every tier (estimate, this guide: the 37GB download plus up to 32GiB of SSD KV cache). The preflight script checks this.
- Shrink the SSD KV cache: `scripts/splash_start.sh --max-cache-disk 16G` (or `0` to turn it off). The rule for choosing it: [01, Optional flags](01-setup-step-by-step.md#optional-flags).

## Loops

- Symptom: loops or repeated reasoning in long agent sessions.
- Keep the reasoning effort at `low`, the start script's default (`EFFORT=low`). It applies to OpenAI Chat and Responses clients; Claude Code sets its own thinking per request.
  - If you raised it to `high` and the agent now loops, go back to `low`. If it fails or retries more at `low`, use `high`. Effort guidance: [01, Reasoning effort](01-setup-step-by-step.md#reasoning-effort).
- Make sure you are **not** using `--kv-format nvfp4` ([#1127](#known-issues-and-status)).
- Summarize earlier in the agent (Hermes `compression.threshold`).
- Loops are reported across quants, not just small ones:
  - [Discussion #32](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF/discussions/32) reports them with UD-Q4_K_XL, with UD-IQ4_XS at 450k context, and with Q5 and Q6 quants.
  - Unsloth's own guide says small quants are more prone to looping ([unsloth.ai/docs/models/qwen4](https://unsloth.ai/docs/models/qwen4)).
- Planning text such as "Let me check the details." leaking into answers is a separate open report: [#1300](#known-issues-and-status).
- Looping under a plain 4-bit MLX build (not Splash): [Known issues by engine, LM Studio and mlx-engine](#lm-studio-and-mlx-engine).

## Slow at 200k

- Symptom: decode slows down past 200k tokens.
- Cause: [incoai/splash#1225](https://github.com/incoai/splash/issues/1225) on 1.8.1; a 12/15 retest on 1.8.2 found it fixed ([status](#known-issues-and-status)).
- Fix: upgrade with `brew update && brew upgrade splash`.
- On smaller Macs, Splash's [server docs](https://github.com/incoai/splash/blob/main/docs/server.md) describe KV spilling to the SSD under memory pressure, which also slows decode at long context.

## Tool calls fail

- The model does not end its turn after a tool call: [QwenLM/Qwen4#16](https://github.com/QwenLM/Qwen4/issues/16), open.
- llama.cpp gives empty arguments to tools with several parameters, open and disputed: [Known issues by engine, llama.cpp](#llamacpp-metal).
- LM Studio on a Mac: 0.4.31 fixed Qwen4 tool use with MLX ([03, LM Studio](03-alternatives.md#lm-studio)).
- Full per-engine list, including Ollama: [Known issues by engine](#known-issues-by-engine-ollama-lm-studio-mlx-lm-llamacpp).

## Server will not start

- `splash: command not found`: run `brew install incoai/tap/splash`, then open a new terminal.
- Needs an M3 or newer chip and macOS 26.4 or newer (`sw_vers -productVersion`). On M1 or M2, use llama.cpp ([03, llama.cpp](03-alternatives.md#llamacpp)).
- Port in use: start on another port with `PORT=8001 scripts/splash_start.sh` (the default is 8000).

## Model stays loaded

- Symptom: the model unloads after a while.
- The start script already passes `--idle-release off`, so the model stays loaded.
- If you run `splash serve` yourself, Splash releases memory after 10 idle minutes by default ([server docs](https://github.com/incoai/splash/blob/main/docs/server.md)). Add `--idle-release off` to keep it loaded.

## Going back to 1.7.7

- The source video used Splash 1.7.7. To run it:
  - Download `Splash-1.7.7.dmg` (app) or the `splash-1.7.7-arm64-macos26.tar.gz` CLI tarball from the [1.7.7 release](https://github.com/incoai/splash/releases/tag/1.7.7) (12/5) and check it against `SHA256SUMS`.
  - For the CLI tarball: copy the extracted `splash` binary to `/opt/homebrew/bin/splash`, replacing the Homebrew-installed one, so `scripts/splash_start.sh` runs it. Check with `splash --version`.
  - If 1.7.7 came from Homebrew, stop upgrades with `brew pin splash`.
- Sparkle (the app's updater) asks on its second launch whether to check for updates automatically; answer no. No separate settings toggle for this is documented ([Splash docs/package.md](https://github.com/incoai/splash/blob/main/docs/package.md)).

---

- **Previous:** [03. Alternative engines](03-alternatives.md)
- **Next:** [05. Which Mac](05-hardware.md)
