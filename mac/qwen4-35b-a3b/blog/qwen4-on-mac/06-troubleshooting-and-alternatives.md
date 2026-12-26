# Part 6: Troubleshooting and alternatives

For new users when something goes wrong, or when Splash is not an option: the common symptoms and where their fixes are, the llama.cpp route for older Macs, other engines, and how to uninstall.

- **Checked:** 12/17/26.

## How to use this part

Find your symptom below. Each one gets a short explanation and a link to the fix in [04. Troubleshooting](../../docs/04-troubleshooting.md), which owns the commands and the live status of every known issue ([04, Known issues and status](../../docs/04-troubleshooting.md#known-issues-and-status)). Change one thing at a time and go back to the tier defaults before trying a different fix.

## Chinese characters in Korean or other answers

Qwen4's tokenizer has about eight times more Chinese-character tokens than Korean ones, so sampling can drift toward Chinese characters. The fixes, lightest first, start with keeping `presence_penalty` at 0 and adding a one-line system message, and end with a LoRA that the source video measured: it removed the Chinese characters at a small cost in speed and agent score ([06, Chinese characters in Korean answers](../../docs/06-references.md#chinese-characters-in-korean-answers-1010)). Steps: [04, Chinese characters in answers](../../docs/04-troubleshooting.md#chinese-characters-in-answers). Working mostly in English? Skip it.

## Memory pressure and very slow answers

If Activity Monitor turns yellow or red, or one answer takes minutes, the Mac is short of memory. Close what you do not need and restart Splash with a lower `MAX_MEMORY` ([04, Memory pressure](../../docs/04-troubleshooting.md#memory-pressure)).

## The disk fills up

Splash needs about 37GB of model files plus up to 32GiB of KV cache on the SSD. That is why the preflight script checks for about 70GB free on every tier (this repo's estimate). You can shrink or turn off the SSD cache, at the cost of long contexts on small Macs ([04, Disk full](../../docs/04-troubleshooting.md#disk-full)).

## Loops in long agent sessions

First make sure you never added `--kv-format nvfp4`; with Qwen4 it causes loops, and that issue is open. Then keep effort at `low`, and let the agent summarize earlier. Loops are reported across quants, so switching to a smaller file is not a fix ([04, Loops](../../docs/04-troubleshooting.md#loops)).

## Slow past 200k tokens

Splash 1.8.1 halved decode speed past 200k tokens; a 12/15 retest on 1.8.2 found it fixed. Upgrade Splash first ([04, Slow at 200k](../../docs/04-troubleshooting.md#slow-at-200k)).

## Tool calls fail

Two open issues are behind most reports: the model sometimes does not end its turn after a tool call, and llama.cpp can send empty arguments to tools with several parameters. Through Splash, marking a tool `"strict": true` keeps its arguments on the schema ([04, Tool calls fail](../../docs/04-troubleshooting.md#tool-calls-fail)).

## Splash will not start, or unloads the model

- `splash: command not found`, an unsupported Mac, or port 8000 already in use: [04, Server will not start](../../docs/04-troubleshooting.md#server-will-not-start). For another port, start with `PORT=8001` and point your client there too.
- The model unloads after a while: the start script already keeps it loaded; if you run `splash serve` yourself, see [04, Model stays loaded](../../docs/04-troubleshooting.md#model-stays-loaded).
- You want the source video's exact Splash 1.7.7: [04, Going back to 1.7.7](../../docs/04-troubleshooting.md#going-back-to-177).

## llama.cpp on an M1 or M2, or an older macOS

Splash needs an M3 or newer chip and macOS 26.4 or newer. llama.cpp runs on any Apple Silicon Mac, serves the same kind of OpenAI-compatible API, and uses Unsloth's GGUF files with the model's built-in MTP head for extra speed. The install, the download, the server command and what each flag does are in [03, llama.cpp](../../docs/03-alternatives.md#llamacpp).

Two things trip people up:

- **The port.** Current `llama-server` defaults to port 9931, so the guide's command sets `--port 8080` explicitly.
- **24GB Macs** use a smaller file, `UD-IQ4_XS`, instead of `UD-Q4_K_XL`.

Claude Code can talk to llama.cpp directly: [Mac best practices, Claude Code with a local server](../../docs/mac-best-practices.md#claude-code-with-a-local-server).

## Other engines

Already use another tool? [03. Alternative engines](../../docs/03-alternatives.md) gives the model name, settings and public speeds for each:

- **MLX (mlx-lm):** Unsloth's mixed-precision 4-bit build; do not make your own plain 4-bit conversion ([03, MLX](../../docs/03-alternatives.md#mlx)).
- **Ollama:** one command, a 37GB download, so 48GB or more (estimate) ([03, Ollama](../../docs/03-alternatives.md#ollama)).
- **LM Studio:** a desktop app with a built-in server; use 0.4.31 (12/9) or newer. Bionic is a separate app, LM Studio's agent for open models; to run Qwen4 on Splash with it, use Bionic 1.2.6 or newer ([03, LM Studio](../../docs/03-alternatives.md#lm-studio)).
- **oMLX:** runs on macOS 15 or newer and can offload the per-layer embedding table to the SSD ([03, oMLX](../../docs/03-alternatives.md#omlx)).
- **LiteRT-LM:** single-file builds for 16GB and 24GB Macs ([03, LiteRT-LM](../../docs/03-alternatives.md#litert-lm)).

Speeds from different Macs and settings side by side: [03, Speeds at a glance](../../docs/03-alternatives.md#speeds-at-a-glance). Current version of every engine (Splash 1.8.2, Ollama v0.40.24, oMLX 0.8.6rc2, mlx-lm 0.32.2, llama.cpp v1.2.0 on 12/17): [Mac best practices, Engine versions](../../docs/mac-best-practices.md#engine-versions).

## Uninstall

Removing everything takes two Homebrew commands and a few folders moved to the Trash: the model and draft in the Hugging Face cache, Splash's own folders in `~/Library`, the agent settings the launchers wrote, and this guide. The exact list: [01, Step 11: Uninstall](../../docs/01-setup-step-by-step.md#step-11-uninstall).

## How you know the fix worked

- Splash reaches `Ready` and `scripts/smoke_test.sh` ends with `PASS`.
- Memory Pressure stays green during an answer.
- On llama.cpp, `http://127.0.0.1:8080/v1/models` returns a model id.
- Your client answers without a connection, loop or tool error.

That is the end of the series. The [Qwen4 guide](../../README.md) is the reference from here on.

---

- **Previous:** [Part 5: Tuning and daily use](05-tuning-and-daily-use.md)
- **Next:** back to the [Blog index](../README.md)
