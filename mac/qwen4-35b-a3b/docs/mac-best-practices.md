# Running local LLMs on a Mac: current best practices

For anyone running a local LLM on an Apple Silicon Mac: the settings that apply to every model (engine versions, memory, storage, Claude Code, privacy, measuring). Model-specific settings live in each model's guide, for example [Qwen4-35B-A3B](../README.md).

- **Checked:** 12/17/26. Each item links to a source that is current on that date.

## Engine versions

Latest releases on 12/17. Each model guide links here instead of repeating them.

| Engine | Latest release |
|---|---|
| [Splash](https://github.com/incoai/splash/releases) | 1.8.2 (12/14). Needs an M3 or newer chip and macOS 26.4 or newer |
| [Ollama](https://github.com/ollama/ollama/releases) | v0.40.24 (12/17) |
| [oMLX](https://github.com/jundot/omlx/releases) | 0.8.6rc2 (12/13), a release candidate; the latest stable is 0.8.5 (12/3) |
| [mlx-lm](https://github.com/ml-explore/mlx-lm/releases) | 0.32.2 (10/15), no newer release |
| [llama.cpp](https://github.com/ggml-org/llama.cpp/releases) | v1.2.0 (12/16); v1.0.0 shipped 11/13; rolling builds are tagged bNNNNN (prereleases; b13432 on 12/17, newer ones daily) |
| [LM Studio](https://lmstudio.ai/changelog/lmstudio) | 0.4.31 (12/9) |
| [Bionic](https://lmstudio.ai/bionic) | 1.2.6 (12/9). LM Studio's separate agent app for open models, not a rename of LM Studio; it bundles llama.cpp, Splash and oMLX engine packs ([changelog](https://lmstudio.ai/changelog)) |

- Update before you benchmark or report a bug: `brew update && brew upgrade` for Homebrew installs.

## Memory and wired limit

- **Splash:** it plans its memory at start and streams what does not fit from the SSD ([server docs](https://github.com/incoai/splash/blob/main/docs/server.md#memory-and-context)).
  - `--max-memory` sets the ceiling on Metal allocations (not total process memory), up to the GPU's recommended working set less a margin.
  - Without it, the automatic budget takes at most nine tenths of the Mac's memory.
  - The GPU wired limit below does apply: on a Mac whose `iogpu.wired_limit_mb` was raised, Splash's recommendation follows the raised limit. The automatic budget still leaves a tenth of memory unwired; only an explicit `--max-memory` goes past that, up to the recommendation.
- **llama.cpp and MLX:** macOS limits how much memory the GPU may keep wired. For a model close to your RAM size, raise it ([mlx-lm README](https://github.com/ml-explore/mlx-lm)):
  - `sudo sysctl iogpu.wired_limit_mb=<MB>`: larger than the model in MB, smaller than the Mac's memory.
  - Example on a 128GB Mac: `sudo sysctl iogpu.wired_limit_mb=114688` (112GB), this repo's example.
  - Leaving 8 to 16GB for macOS and your apps is this repo's estimate; no published source gives a number.
- **Ollama:** on Apple Silicon it runs models on MLX by default for architectures its MLX runtime supports (since [v0.40.0](https://github.com/ollama/ollama/releases/tag/v0.40.0)); other models use its llama.cpp runtime.

## Model storage on an external disk

- Hugging Face downloads (Splash, mlx-lm, `hf download`) go to `HF_HUB_CACHE`, default `$HF_HOME/hub`.
  - `HF_HOME` defaults to `~/.cache/huggingface` and also holds your token ([environment variables](https://huggingface.co/docs/huggingface_hub/package_reference/environment_variables)).
- To keep only the models on an external disk: `export HF_HUB_CACHE=/Volumes/<disk>/huggingface/hub`.
  - Replace `<disk>` with a name from `ls /Volumes`.
- To move an existing cache, move the whole `hub` folder, not single files: cached snapshots are symlinks into its `blobs` folder ([manage cache](https://huggingface.co/docs/huggingface_hub/guides/manage-cache)).

## Claude Code with a local server

Claude Code talks the Anthropic Messages API. These servers provide it:

| Server | How |
|---|---|
| Splash | `splash claude`, no setup; Claude Code must already be installed ([agent launchers](https://github.com/incoai/splash/blob/main/docs/server.md#agent-launchers)) |
| llama.cpp | `llama-server` serves an Anthropic-style `/v1/messages` endpoint; its README makes no strong compatibility claim, and tool use needs `--jinja` (on by default) ([server README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)). Claude Code reads its endpoint from `ANTHROPIC_BASE_URL` ([Claude Code LLM gateway docs](https://code.claude.com/docs/en/llm-gateway)), so `ANTHROPIC_BASE_URL=http://127.0.0.1:<port> claude` should work; this repo has not tested it |
| LM Studio | `ANTHROPIC_BASE_URL=http://localhost:1234 ANTHROPIC_AUTH_TOKEN=lmstudio claude` ([docs](https://lmstudio.ai/docs/developer/anthropic-compat)) |
| Ollama | `ANTHROPIC_BASE_URL=http://localhost:11434 ANTHROPIC_AUTH_TOKEN=ollama claude`; the token is required but ignored ([docs](https://docs.ollama.com/api/anthropic-compatibility)) |

- llama-server's default port is now 9931, not 8080; pass `--port` if a guide expects another one ([server README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)).
  - The Qwen4 guide starts it with `--port 8080`, so there it would be `ANTHROPIC_BASE_URL=http://127.0.0.1:8080 claude` ([llama.cpp commands](03-alternatives.md#llamacpp); [Claude Code LLM gateway docs](https://code.claude.com/docs/en/llm-gateway)); this repo has not tested it.
- Ollama does not support prompt caching (`cache_control`), `tool_choice` or token counting on this API, so long agent sessions reprocess more of the prompt ([docs](https://docs.ollama.com/api/anthropic-compatibility)).

## Privacy and auth

| Server | Default |
|---|---|
| Splash | 127.0.0.1:8000. No key unless you set `--api-key` or `SPLASH_API_KEY` ([server docs](https://github.com/incoai/splash/blob/main/docs/server.md#network-and-authentication)) |
| llama-server | 127.0.0.1. Key with `--api-key`, `--api-key-file` or `LLAMA_API_KEY` ([server README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)) |
| Ollama | 127.0.0.1:11434 ([FAQ](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)). No built-in key; `OLLAMA_HOST` changes the address |
| LM Studio | Localhost only unless "Serve on Local Network" is on ([docs](https://lmstudio.ai/docs/developer/core/server/serve-on-network)). "Require Authentication" adds API tokens ([docs](https://lmstudio.ai/docs/developer/core/authentication)) |
| mlx_lm.server | 127.0.0.1:8080, no API-key option; its docs call it not recommended for production ([SERVER.md](https://github.com/ml-explore/mlx-lm/blob/main/mlx_lm/SERVER.md)) |

- Leave the defaults on 127.0.0.1.
  - To reach the server from another machine, use an SSH tunnel (`ssh -L 8000:127.0.0.1:8000 <mac>`) instead of binding to the network.
- If you must bind to the network, use a server with a key option (Splash, llama-server, LM Studio) and set a key first.
  - Keep Ollama and mlx_lm.server on 127.0.0.1.

## Measuring speed

- Compare decode (tokens per second while writing) and prefill (while reading the input) separately; long inputs are often limited by prefill.
- **llama.cpp:** `llama-bench -m <model.gguf> -p 512 -n 128` (the defaults: 512 prompt tokens, 128 generated). Add `-d <tokens>` to test at a longer context depth ([llama-bench](https://github.com/ggml-org/llama.cpp/tree/master/tools/llama-bench)).
- **mlx-lm:** `mlx_lm.benchmark --model <repo> --prompt-tokens 4096 --generation-tokens 512 --num-trials 3` ([benchmark.py](https://github.com/ml-explore/mlx-lm/blob/main/mlx_lm/benchmark.py)).
- **Splash, and comparable runs for this repo:** see [Run it yourself](../benchmarks/README.md#5-run-it-yourself) in the Qwen4 benchmarks.

## mlx-lm server

From [SERVER.md](https://github.com/ml-explore/mlx-lm/blob/main/mlx_lm/SERVER.md) and the [mlx-lm README](https://github.com/ml-explore/mlx-lm):

- `mlx_lm.server --model <repo>` serves an OpenAI-like API on 127.0.0.1:8080.
- `--prompt-cache-size` (default 10) and `--prompt-cache-bytes` keep earlier prompts cached, which helps agents that resend a long history.
- `--kv-bits`, `--kv-group-size` and `--quantized-kv-start` quantize the KV cache to fit longer context.

## Thunderbolt 5

Several Macs can share one model ([MLX distributed docs](https://ml-explore.github.io/mlx/build/html/usage/distributed.html)):

- macOS 26.2 added RDMA over Thunderbolt 5, which MLX's distributed backend (JACCL) uses to split a model across Macs.
- Every Mac needs Thunderbolt 5 ports.
- Enable it once per Mac in macOS Recovery: open Terminal, run `rdma_ctl enable`, reboot.
  - It cannot be done remotely, even with sudo.
  - Check with `ibv_devices`.

---

- **Previous:** none, this is the first page in this folder.
- **Next:** [Qwen4-35B-A3B on a Mac (24GB to 128GB)](../README.md)
