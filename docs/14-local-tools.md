[🏠 Home](../README.md) · [◀ Run models on a Mac (Apple silicon)](13-local-mac.md) · [Qwen4-35B-A3B on AMD and NVIDIA mini workstations ▶](15-qwen4-on-pcs.md)

# 🧰 Use your local model from your tools

Run a model locally with Ollama, LM Studio, llama.cpp, or vLLM, then point your coding tools (OpenCode, Continue, Aider, Claude Code) or a chat UI (Open WebUI) at it. Each engine listens on its own local port and speaks an OpenAI-style API, so most tools only need a base URL and a placeholder API key (or the real key, if you turned authentication on).

> 🧭 Part of [run models on your own computer](10-run-locally.md). Same section: [NVIDIA](11-local-nvidia.md) · [AMD](12-local-amd.md) · [Mac](13-local-mac.md) · [connect your tools](14-local-tools.md) · [Qwen4 speed: AMD vs NVIDIA minis](15-qwen4-on-pcs.md)

Works on Windows, Linux, and Mac. Current as of 1/2/27.

> 📑 **On this page:** [1. The local server each engine exposes](#1-the-local-server-each-engine-exposes) · [2. Pointing tools at your local server](#2-pointing-tools-at-your-local-server) · [3. Tool calling needs](#3-tool-calling-needs) · [4. Safety: keep servers on localhost](#4-safety-keep-servers-on-localhost) · [5. Preserving open weights](#5-preserving-open-weights)

## 1. The local server each engine exposes

| Engine | Default address |
|---|---|
| Ollama | `http://127.0.0.1:11434` |
| LM Studio | `http://127.0.0.1:1234` |
| llama.cpp `llama-server` | `http://127.0.0.1:9931` |
| vLLM | `http://localhost:8000` (listens on all interfaces, see section 4) |

### Ollama
- Native API: `POST /api/generate`, `POST /api/chat`.
  [Ollama API docs](https://raw.githubusercontent.com/ollama/ollama/main/docs/api.md)
- OpenAI-compatible: `/v1/chat/completions`, `/v1/responses`, served at
  `http://localhost:11434/v1/`. The client needs an API key value, but
  Ollama ignores it.
  [Ollama OpenAI compatibility docs](https://raw.githubusercontent.com/ollama/ollama/main/docs/api/openai-compatibility.mdx)
- Anthropic-compatible: `POST /v1/messages` at the server root (no `/v1`
  prefix needed in the base URL), documented by Ollama specifically for
  pointing Claude Code at a local model.
  [Ollama Anthropic compatibility docs](https://raw.githubusercontent.com/ollama/ollama/main/docs/api/anthropic-compatibility.mdx)

### LM Studio
- `lms server start` starts the local server. By default it is available
  at `http://localhost:1234`.
  [LM Studio REST API quickstart](https://lmstudio.ai/docs/developer/rest/quickstart)
- Without `--port`, `lms server start` reuses the last used port.
  [LM Studio `lms server start` docs](https://lmstudio.ai/docs/cli/serve/server-start)
- OpenAI-compatible endpoints at `http://localhost:1234/v1`.
  [LM Studio OpenAI compatibility docs](https://lmstudio.ai/docs/developer/openai-compat)
- There is also a newer native REST API under `/api/v1/chat` (`lms server
  start --port 1234`).
  [LM Studio developer quick start](https://lmstudio.ai/docs/developer)
- Will a model fit your computer? Model Search has a hardware fit filter, in
  the left sidebar since 0.4.29 (11/25/26).
  [LM Studio 0.4.29 release notes](https://lmstudio.ai/changelog/lmstudio/lmstudio-v0.4.29)

**Use a stronger computer from your laptop (LM Link)**
- Free for up to 5 devices. LM Link is in preview, and access is rolling out in batches. It is free during the preview, and free and paid plans are planned after it.
  [LM Link page](https://lmstudio.ai/link), [LM Studio pricing](https://lmstudio.ai/pricing)
- 🔒 Local: your models run on your own linked devices. Chats travel between them with end-to-end encryption (Tailscale). You must log in to link devices.
  [LM Link FAQ](https://lmstudio.ai/docs/lmlink/basics/faq), [LM Link setup](https://lmstudio.ai/docs/lmlink/basics)
- Your tools keep using `localhost:1234`, even when the model runs on the other computer. Your devices are not exposed to the public internet.
  [LM Link FAQ](https://lmstudio.ai/docs/lmlink/basics/faq)
- With the app (Windows, macOS on Apple Silicon, Linux; not Intel Macs): install LM Studio on both computers, click **LM Link** in the sidebar, and follow the steps.
  [Add a device](https://lmstudio.ai/docs/lmlink/basics/add-device), [system requirements](https://lmstudio.ai/docs/app/system-requirements)
- On a computer with no screen, install `llmster` (LM Studio without the window):
  - macOS and Linux: `curl -fsSL https://lmstudio.ai/install.sh | bash`
  - Windows (PowerShell): `irm https://lmstudio.ai/install.ps1 | iex`
  - Then run `lms login`, followed by `lms link enable`.

  [llmster docs](https://lmstudio.ai/docs/developer/core/headless), [Add a device](https://lmstudio.ai/docs/lmlink/basics/add-device)
- On iPhone or iPad, use LM Studio's Locally app.
  [LM Link docs](https://lmstudio.ai/docs/lmlink)

### llama.cpp `llama-server`
- OpenAI-compatible: `/v1/chat/completions`, `/v1/completions`,
  `/v1/embeddings`.
- Anthropic-compatible: `POST /v1/messages` and
  `/v1/messages/count_tokens`. The README makes "no strong claims of
  compatibility with the Anthropic API spec," but says it "suffices to
  support many apps." Tool use on this endpoint requires `--jinja`.
  [llama.cpp server README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md)
- Default port is `9931` (`--port`, env `LLAMA_ARG_PORT`).
  - Changed from 8080 on 10/9/26 in
    [ggml-org/llama.cpp#30159](https://github.com/ggml-org/llama.cpp/pull/30159);
    builds older than that still listen on 8080.
  - The official Docker image sets `LLAMA_ARG_PORT=8080`, so containers
    listen on 8080 unless you override it.
  [llama.cpp server README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md),
  [llama.cpp `common/common.h`](https://github.com/ggml-org/llama.cpp/blob/master/common/common.h),
  [llama.cpp server Dockerfile](https://github.com/ggml-org/llama.cpp/blob/master/.devops/cpu.Dockerfile)
- Several models on one port: `llama serve` (part of the `llama` program)
  with a model starts a background router if none is running. `llama-server`
  does not use it.
  - On Windows, start it from a local console, not over SSH: Windows OpenSSH
    stops it when the session ends.
  - Put the model name, or the short name you set with `--alias`, in each request.
  - Ctrl+C unloads that terminal's model, but the router keeps running and
    holds the port. Stop it with `llama service stop`.
  - With `--host 0.0.0.0`, remote clients can also list and load other cached models.
  [llama.cpp server README, service mode](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md)

### vLLM
- `vllm serve <model>` starts an OpenAI-compatible server; the docs' own
  example client uses `base_url="http://localhost:8000/v1"`.
  [vLLM OpenAI-compatible server docs](https://raw.githubusercontent.com/vllm-project/vllm/main/docs/serving/online_serving/openai_compatible_server.md)
- Change the port with `vllm serve <model> --port <port>`.
  [vLLM CLI reference](https://raw.githubusercontent.com/vllm-project/vllm/main/docs/cli/README.md)

### Magnitude
- A free, open-source (Apache 2.0) alternative engine for running a model
  larger than your GPU memory alone would allow: it spreads a GGUF model
  across GPU, RAM, and SSD, and exposes an OpenAI-compatible API for
  anything that does not already have a one-click integration (OpenCode,
  Codex, Claude Code, Cline, and others get one-click setup instead).
  Works on Apple Silicon, NVIDIA, AMD, Intel, or CPU-only.
  [Magnitude README](https://github.com/magnitudedev/magnitude).
- Install the CLI (for a headless server) with:
  - macOS and Linux: `curl -fsSL https://magnitude.dev/install.sh | sh`.
  - Windows (PowerShell): `irm https://magnitude.dev/install.ps1 | iex`.
  - Or download the desktop app for your OS from
    [magnitude.dev/download](https://magnitude.dev/download).
- Covered in [Jaevis Buildlog's 12/12/26 short](https://www.youtube.com/watch?v=aMlWMxNzuH8) (Jaevis Buildlog, 12/12/26).

## 2. Pointing tools at your local server

```mermaid
flowchart LR
    OC["OpenCode"] --> OAI["OpenAI-style API<br/>(base URL + placeholder key)"]
    CN["Continue"] --> OAI
    AI["Aider"] --> OAI
    ZD["Zed editor"] -->|"own block per engine"| OAI
    OW["Open WebUI"] --> OAI
    CC["Claude Code"] --> ANT["Anthropic-compatible<br/>/v1/messages"]
    OAI --> OL["Ollama<br/>port 11434"]
    OAI --> LM["LM Studio<br/>port 1234"]
    OAI --> LC["llama.cpp llama-server<br/>port 9931"]
    OAI --> VL["vLLM<br/>port 8000"]
    ANT --> OL
    ANT --> LM
    ANT --> LC
```

### Fastest way with Ollama: `ollama launch`
Run one line in your project folder. If Claude Code or OpenCode is missing, Ollama offers to install it (on Windows, OpenCode needs Node.js first). No environment variables or config files to write.

```shell
ollama launch claude      # Claude Code
ollama launch opencode    # OpenCode
```
- Same commands on Windows, macOS, and Linux. Plain `ollama launch` shows a menu of supported tools.
- Pick a local model for private work. Names ending in `:cloud` or `-cloud` (such as `gpt-oss:120b-cloud`) run on Ollama's servers, not your computer ([Ollama cloud models](https://ollama.com/blog/cloud-models)).
- Set the context length to 64,000 tokens or more for coding tools. Ollama's default under 24 GiB of VRAM is only 4k.
  - Ollama app: move the context length slider in Settings.
  - macOS and Linux: `OLLAMA_CONTEXT_LENGTH=64000 ollama serve`
  - Windows (PowerShell): `$env:OLLAMA_CONTEXT_LENGTH=64000; ollama serve`
  - Quit any running Ollama before `ollama serve` (see the Aider steps below).
  - `ollama ps` shows the context in use. More context needs more memory.
- To install the tools yourself, per OS: [Claude Code](https://raw.githubusercontent.com/ollama/ollama/main/docs/integrations/claude-code.mdx), [OpenCode](https://raw.githubusercontent.com/ollama/ollama/main/docs/integrations/opencode.mdx).

[Ollama quickstart](https://raw.githubusercontent.com/ollama/ollama/main/docs/quickstart.mdx),
[Ollama launch announcement](https://ollama.com/blog/launch),
[Ollama `opencode.go`](https://github.com/ollama/ollama/blob/main/cmd/launch/opencode.go),
[Ollama CLI docs](https://raw.githubusercontent.com/ollama/ollama/main/docs/cli.mdx),
[Ollama context length docs](https://raw.githubusercontent.com/ollama/ollama/main/docs/context-length.mdx)

### Generic OpenAI SDK snippet
Works against Ollama, LM Studio, llama.cpp, and vLLM: swap the port.

```python
from openai import OpenAI

client = OpenAI(
    base_url="http://localhost:11434/v1",  # or :1234, :9931, :8000
    api_key="not-needed",  # placeholder; use the real key if you enabled one
)
```
[LM Studio OpenAI compatibility docs](https://lmstudio.ai/docs/developer/openai-compat),
[Ollama OpenAI compatibility docs](https://raw.githubusercontent.com/ollama/ollama/main/docs/api/openai-compatibility.mdx)

### OpenCode
`opencode.jsonc` / `opencode.json`:
- Ollama: OpenCode probes `http://127.0.0.1:11434` and adds its completion
  models without any config. For a remote or proxied Ollama, set
  `settings.baseURL` and include `/v1`.
- LM Studio and vLLM also have built-in local discovery, at
  `http://127.0.0.1:1234/v1` and `http://127.0.0.1:8000/v1`.

```jsonc
{
  "$schema": "https://opencode.ai/config.json",
  "providers": {
    "lmstudio": { "settings": { "baseURL": "http://gpu-host:1234/v1" } },
    "vllm": { "settings": { "baseURL": "http://gpu-host:8000/v1" } }
  }
}
```
For llama.cpp or any other OpenAI-compatible runtime, OpenCode's docs point
to its generic custom-provider recipe with models listed explicitly.
[OpenCode providers docs](https://opencode.ai/docs/providers/)

### Continue (VS Code / JetBrains)
`config.yaml`:

```yaml
name: My Config
version: 0.0.1
schema: v1
models:
  - name: <MODEL_NAME>
    provider: ollama
    model: <MODEL_ID>
    apiBase: http://<my endpoint>:11434 # if running a remote instance of Ollama
```

If a local model errors with "Model requires more system memory," reduce
`contextLength` under `defaultCompletionOptions`:

```yaml
models:
  - name: Deepseek R1
    provider: ollama
    model: deepseek-r1:latest
    defaultCompletionOptions:
      contextLength: 2048
```
[Continue Ollama provider docs](https://docs.continue.dev/customize/model-providers/top-level/ollama)

### Aider
- In the terminal where you will run Aider, set the server address first. It lasts until you close that terminal.
  - macOS and Linux: `export OLLAMA_API_BASE=http://127.0.0.1:11434`
  - Windows (PowerShell): `$env:OLLAMA_API_BASE="http://127.0.0.1:11434"`
- Pull and serve the model, then run Aider against it.
  - With 24 GiB of VRAM or more, Ollama's default context is already larger, so leave `OLLAMA_CONTEXT_LENGTH` out. If Ollama is running, skip the first line below; if not, run plain `ollama serve` instead.
  - With under 24 GiB, raise the context as shown below, and quit any running Ollama first. A running one keeps the old setting and holds port 11434, so `ollama serve` fails.
    - Windows: quit it from the taskbar icon.
    - macOS: quit the menu bar app, press Ctrl+C in the `ollama serve` tab, or run `brew services stop ollama` for a Homebrew service.
    - Linux: `sudo systemctl stop ollama`.
  - On macOS, run `setopt interactivecomments` in each Terminal tab first, so zsh accepts the `#` comments when you paste.
```shell
OLLAMA_CONTEXT_LENGTH=8192 ollama serve   # leave running
ollama pull qwen3:8b                      # in a second terminal; use any Ollama model
aider --model ollama_chat/qwen3:8b        # in the second terminal
```
Windows PowerShell, same idea:
```powershell
$env:OLLAMA_CONTEXT_LENGTH=8192; ollama serve   # leave running
ollama pull qwen3:8b                            # in a second terminal
aider --model ollama_chat/qwen3:8b              # in the second terminal
```
`ollama_chat/` is recommended over `ollama/`.
- Aider's docs call Ollama's default context window "very small" (they
  still say 2k; Ollama's own FAQ now says 4096 tokens). By default Aider
  sizes the window to fit each request plus 8k tokens for the reply, or you can pin a fixed size per model in
  `.aider.model.settings.yml`:
```yaml
- name: ollama/qwen2.5-coder:32b-instruct-fp16
  extra_params:
    num_ctx: 65536
```
- If the local server needs a key:
  - macOS and Linux: `export OLLAMA_API_KEY=<api-key>`
  - Windows: `setx OLLAMA_API_KEY <api-key>`, then open a new terminal.

[Aider Ollama docs](https://aider.chat/docs/llms/ollama.html)

### Zed editor
Zed has native, separate config blocks per engine for its Agent, Inline
Assistant, and other model-backed features: llama.cpp, LM Studio, Ollama,
and a generic "local OpenAI-compatible server" option.
- Ollama: Zed auto-discovers pulled models from a running `ollama serve`.
  To list models yourself instead, set `auto_discover` to `false` in
  `settings.json` and add them under `available_models`:
```jsonc
{
  "language_models": {
    "ollama": {
      "api_url": "http://localhost:11434",
      "auto_discover": false
    }
  }
}
```
  Zed sends a 4096-token context to Ollama by default. Raise it for all
  models with `context_window`, or per model with `max_tokens` under
  `available_models`. Set an API key via the provider UI or `OLLAMA_API_KEY`.
- LM Studio: start `lms server start`, then select the model in Zed's
  dropdown; set `LMSTUDIO_API_KEY` if the server requires one.
- llama.cpp: Zed uses the context length the server reports; override
  it for all models with `context_window`:
```jsonc
{
  "language_models": {
    "llama.cpp": { "context_window": 8192 }
  }
}
```
  Set a key via the provider UI or `LLAMACPP_API_KEY`.
[Zed "Use a Local Model" docs](https://zed.dev/docs/ai/use-a-local-model)

### Open WebUI (chat UI)
Default Docker command maps the UI to port 3000 on the host (container
listens on 8080 internally, or `PORT` if you set it):
```shell
docker run -d -p 3000:8080 \
  --add-host=host.docker.internal:host-gateway \
  -v open-webui:/app/backend/data \
  -e WEBUI_SECRET_KEY=your-secret-key \
  --name open-webui --restart always \
  ghcr.io/open-webui/open-webui:main
```
`--add-host=host.docker.internal:host-gateway` lets the container reach an
Ollama (or any other) server running on the host machine.
On Linux the host server must also listen beyond `127.0.0.1` (section 4), for
example `OLLAMA_HOST=0.0.0.0:11434` behind a firewall; Docker Desktop on
Windows and macOS works with the default.
Windows: Docker Desktop runs the same command from PowerShell or `cmd`; the
`\` line continuation above is Bash-only, so either paste it as one line or
swap each `\` for a backtick in PowerShell (`` ` ``) or a caret in `cmd` (`^`).
On any OS, replace `your-secret-key` with a long random value before you run
the command, and keep it. Then open `http://localhost:3000`. The first account
you create is the administrator.
[Open WebUI quick start docs](https://docs.openwebui.com/getting-started/quick-start/)

**No Docker? Use Open WebUI Desktop**
- A free installer app for Windows 10+, macOS 12+ (Apple silicon or Intel), and Linux (.deb or AppImage). Needs 5 GB+ of disk.
- 🔒 The app does not collect usage data. If you connect an outside AI provider, that provider's privacy policy applies.

[Open WebUI Desktop README and downloads](https://github.com/open-webui/desktop)

**Connect LM Studio, llama.cpp, or vLLM to Open WebUI**
1. As an administrator, open **Settings > Connections** and click **+**.
2. Choose **OpenAI-Compatible (Chat Completions)**.
3. Enter the URL: LM Studio `http://localhost:1234/v1`, llama.cpp `http://localhost:9931/v1`, vLLM `http://localhost:8000/v1`. Leave the API key blank unless you set one.
4. Click **Save**.

If Open WebUI runs in Docker, replace `localhost` with `host.docker.internal`.
[Open WebUI OpenAI-compatible guide](https://docs.openwebui.com/getting-started/quick-start/connect-a-provider/starting-with-openai-compatible/),
[llama.cpp default port](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md)

### Claude Code via `ANTHROPIC_BASE_URL`
Ollama documents this pairing directly: set these environment variables,
then start Claude Code with a model you have pulled, for example
`claude --model gpt-oss:20b`.
```shell
export ANTHROPIC_AUTH_TOKEN=ollama   # required but ignored
export ANTHROPIC_API_KEY=""
export ANTHROPIC_BASE_URL=http://localhost:11434
```
Windows PowerShell:
```powershell
$env:ANTHROPIC_AUTH_TOKEN="ollama"   # required but ignored
$env:ANTHROPIC_API_KEY=""
$env:ANTHROPIC_BASE_URL="http://localhost:11434"
```
[Ollama Anthropic compatibility docs](https://raw.githubusercontent.com/ollama/ollama/main/docs/api/anthropic-compatibility.mdx),
[Ollama Claude Code guide](https://raw.githubusercontent.com/ollama/ollama/main/docs/integrations/claude-code.mdx)

On Claude Code's side, `ANTHROPIC_BASE_URL` is the documented variable for
pointing the CLI at any gateway or custom endpoint instead of Anthropic's
own servers; it can be set in your shell or in a `.claude/settings.json`
`env` block. Set a credential too (such as `ANTHROPIC_AUTH_TOKEN` above):
with only `ANTHROPIC_BASE_URL` set, a saved claude.ai login stays the
active credential.
[Claude Code LLM gateway docs](https://code.claude.com/docs/en/llm-gateway)

**With LM Studio instead of Ollama**
1. Start the server: `lms server start --port 1234`.
2. Set the variables, then run Claude Code with your model's name.

macOS and Linux:
```shell
export ANTHROPIC_BASE_URL=http://localhost:1234
export ANTHROPIC_AUTH_TOKEN=lmstudio
export CLAUDE_CODE_ATTRIBUTION_HEADER=0
claude --model openai/gpt-oss-20b
```
Windows PowerShell:
```powershell
$env:ANTHROPIC_BASE_URL="http://localhost:1234"
$env:ANTHROPIC_AUTH_TOKEN="lmstudio"
$env:CLAUDE_CODE_ATTRIBUTION_HEADER="0"
claude --model openai/gpt-oss-20b
```
- Use a model with more than about 25k tokens of context.
- If you turned on **Require Authentication**, use your LM Studio API token as `ANTHROPIC_AUTH_TOKEN`.

[LM Studio Claude Code guide](https://lmstudio.ai/docs/integrations/claude-code),
[Claude Code PowerShell syntax](https://code.claude.com/docs/en/llm-gateway-connect)

llama.cpp's README makes "no strong claims of compatibility" for its
`/v1/messages` endpoint, so test your specific workflow before relying on
it for Claude Code.
[llama.cpp server README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md)

## 3. Tool calling needs

- **Chat templates.** llama.cpp's jinja template engine is enabled by
  default (`--jinja`/`--no-jinja` to toggle); the Anthropic-style
  `/v1/messages` endpoint's `tools` field explicitly "requires `--jinja`."
  [llama.cpp server README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md)
- **Context length.**
  - llama.cpp's `-c, --ctx-size` defaults to 0, meaning it loads whatever
    context size the model file specifies; set a smaller value
    if you run out of memory.
    [llama.cpp server README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md)
  - Ollama's default context window depends on VRAM: 4K under 24 GiB, 32K from
    24 GiB up to 48 GiB, 256K at 48 GiB or more. Under 24 GiB, raise it with
    `OLLAMA_CONTEXT_LENGTH=8192` (or higher) when starting `ollama serve`;
    Aider also sizes the window per request on its own.
    [Ollama FAQ](https://raw.githubusercontent.com/ollama/ollama/main/docs/faq.mdx),
    [Aider Ollama docs](https://aider.chat/docs/llms/ollama.html)
  - Continue lets you set `contextLength` per model under
    `defaultCompletionOptions` if a local model runs out of memory with
    its default window.
    [Continue Ollama provider docs](https://docs.continue.dev/customize/model-providers/top-level/ollama)
- **vLLM in OpenCode.** OpenCode cannot infer tool support from vLLM's
  model list, so discovered vLLM models start with tools disabled.
  [OpenCode providers docs](https://opencode.ai/docs/providers/)

## 4. Safety: keep servers on localhost

- **Ollama.** Binds `127.0.0.1` port 11434 by default. Change it with
  `OLLAMA_HOST` (the FAQ's example for opening it up is
  `OLLAMA_HOST=0.0.0.0:11434`).
  [Ollama FAQ](https://raw.githubusercontent.com/ollama/ollama/main/docs/faq.mdx)
- **LM Studio.** Server binds to `127.0.0.1` unless you enable "Serve on
  Local Network." Any other bind "exposes the server beyond localhost,"
  and LM Studio's docs recommend turning on authentication first. CLI:
  `lms server start --bind 0.0.0.0`. Toggle authentication and the port
  under Server Settings (`Require Authentication`, `Server Port`).
  [LM Studio serve-on-network docs](https://lmstudio.ai/docs/developer/core/server/serve-on-network),
  [LM Studio server settings docs](https://lmstudio.ai/docs/developer/core/server/settings)
- **llama.cpp.** `--host` defaults to `127.0.0.1`; set `--host 0.0.0.0`
  only if you intend to expose it on the network.
  - The official Docker image sets `LLAMA_ARG_HOST=0.0.0.0`.
  - Add an API key with `--api-key KEY` (env `LLAMA_API_KEY`) or
    `--api-key-file FNAME` (env `LLAMA_ARG_API_KEY_FILE`).
  - The server reads the key from `Authorization: Bearer`, falling back
    to `X-Api-Key`.
  [llama.cpp server README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md),
  [llama.cpp `tools/server/server-http.cpp`](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/server-http.cpp)
- **vLLM.** `--host` has no default, so `vllm serve` listens on all
  interfaces (`0.0.0.0`); pass `--host 127.0.0.1` to keep it local.
  [vLLM `entrypoints/common/cli_args.py`](https://github.com/vllm-project/vllm/blob/main/vllm/entrypoints/common/cli_args.py),
  [vLLM `entrypoints/launchers/launcher.py`](https://github.com/vllm-project/vllm/blob/main/vllm/entrypoints/launchers/launcher.py)
- **vLLM API key.** `--api-key` (or `VLLM_API_KEY`) only protects endpoints under
  `/v1`, `/v2`, `/inference`, and `/cohere`; other endpoints on the same
  server, notably `/invocations`, are not authenticated. vLLM's docs say
  not to rely on `--api-key` alone and instead deploy behind a reverse
  proxy or on an isolated network with firewall rules.
  [vLLM OpenAI-compatible server docs](https://raw.githubusercontent.com/vllm-project/vllm/main/docs/serving/online_serving/openai_compatible_server.md),
  [vLLM security docs](https://raw.githubusercontent.com/vllm-project/vllm/main/docs/usage/security.md)

### Web pages calling your server (CORS)
CORS decides which websites your browser lets call a server. If a browser app cannot connect, you may need to change it.
- **Ollama.** Allows `127.0.0.1` and `0.0.0.0` origins by default. Add others with `OLLAMA_ORIGINS`, set the same way as the variable in the next section.
  [Ollama FAQ](https://raw.githubusercontent.com/ollama/ollama/main/docs/faq.mdx)
- **LM Studio.** Off by default. `lms server start --cors` turns it on; LM Studio recommends authentication with it.
  [LM Studio `lms server start` docs](https://lmstudio.ai/docs/cli/serve/server-start)
- **llama.cpp.** Allows every origin (`*`) by default. To limit it to the built-in UI, start with `--cors-origins localhost`.
  [llama.cpp server README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md)
- **vLLM.** Since v0.32.0 (10/18/26), no other origin is allowed by default. List yours with `--allowed-origins`, written as a JSON list.
  v0.32.0 also fixed three security advisories, so update if you are on an older build.
  [vLLM v0.32.0 release notes](https://github.com/vllm-project/vllm/releases/tag/v0.32.0),
  [vLLM `cli_args.py`](https://github.com/vllm-project/vllm/blob/main/vllm/entrypoints/common/cli_args.py)

### Ollama keeps long chats on disk
- Ollama's MLX runtime now saves inactive conversations to disk and resumes them without reprocessing.
- Unused ones expire after 24 hours and can use up to 10% of the filesystem.
- To turn disk caching off, set `OLLAMA_KV_CACHE_DISK_SIZE=0` before starting Ollama.
  - Windows: quit Ollama from the taskbar, search Settings for "environment variables", choose "Edit environment variables for your account", add the variable, then start Ollama again.
  - macOS app: `launchctl setenv OLLAMA_KV_CACHE_DISK_SIZE 0`, then restart Ollama.
  - Linux (systemd): run `sudo systemctl edit ollama.service`, add `Environment="OLLAMA_KV_CACHE_DISK_SIZE=0"` under `[Service]`, then `sudo systemctl daemon-reload` and `sudo systemctl restart ollama`.
- Using Claude Code on the MLX runner? v0.40.26 keeps the prompt cache when the client edits a reply before resending it, so responses are faster. Update if you are on an older build.
[Ollama releases](https://github.com/ollama/ollama/releases),
[Ollama FAQ](https://raw.githubusercontent.com/ollama/ollama/main/docs/faq.mdx)

## 5. Preserving open weights

- **OpenFace** ([openface.co](https://openface.co/)) is a nonprofit,
  MIT-licensed BitTorrent v2 archive that permanently mirrors open AI
  model weights and datasets with no central server, so copies survive
  even if the original hosting site shuts down. As of 12/12/26 it listed
  500+ verified archives totaling 47TB+, and flags single-copy "Endangered
  Tier-0" datasets (for example a 106GB fineweb-2 shard) for volunteers to
  help seed. Its GitHub repository
  ([openface-ai/openface](https://github.com/openface-ai/openface)) had
  523 stars and 65 forks as of 12/20/26.
  Covered in [Jaevis Buildlog's 12/12/26 video](https://www.youtube.com/watch?v=-uNdZvoH6YA)
  (Jaevis Buildlog, 12/12/26).
- Works the same way on Windows, macOS, and Linux: install any BitTorrent
  v2 client (or OpenFace's own client) and pull a verified archive's
  torrent; seeding back is optional but keeps rarer archives alive.

## 📚 Sources

Every public page this section cites, opened and checked:

1. <https://raw.githubusercontent.com/ollama/ollama/main/docs/api.md>
2. <https://raw.githubusercontent.com/ollama/ollama/main/docs/api/openai-compatibility.mdx>
3. <https://raw.githubusercontent.com/ollama/ollama/main/docs/api/anthropic-compatibility.mdx>
4. <https://lmstudio.ai/docs/developer/rest/quickstart>
5. <https://lmstudio.ai/docs/cli/serve/server-start>
6. <https://lmstudio.ai/docs/developer/openai-compat>
7. <https://lmstudio.ai/docs/developer>
8. <https://lmstudio.ai/changelog/lmstudio/lmstudio-v0.4.29>
9. <https://lmstudio.ai/link>
10. <https://lmstudio.ai/pricing>
11. <https://lmstudio.ai/docs/lmlink/basics/faq>
12. <https://lmstudio.ai/docs/lmlink/basics>
13. <https://lmstudio.ai/docs/lmlink/basics/add-device>
14. <https://lmstudio.ai/docs/app/system-requirements>
15. <https://lmstudio.ai/docs/developer/core/headless>
16. <https://lmstudio.ai/docs/lmlink>
17. <https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md>
18. <https://github.com/ggml-org/llama.cpp/pull/30159>
19. <https://github.com/ggml-org/llama.cpp/blob/master/common/common.h>
20. <https://github.com/ggml-org/llama.cpp/blob/master/.devops/cpu.Dockerfile>
21. <https://raw.githubusercontent.com/vllm-project/vllm/main/docs/serving/online_serving/openai_compatible_server.md>
22. <https://raw.githubusercontent.com/vllm-project/vllm/main/docs/cli/README.md>
23. <https://github.com/magnitudedev/magnitude>
24. <https://magnitude.dev/download>
25. <https://www.youtube.com/watch?v=aMlWMxNzuH8>
26. <https://ollama.com/blog/cloud-models>
27. <https://raw.githubusercontent.com/ollama/ollama/main/docs/integrations/claude-code.mdx>
28. <https://raw.githubusercontent.com/ollama/ollama/main/docs/integrations/opencode.mdx>
29. <https://raw.githubusercontent.com/ollama/ollama/main/docs/quickstart.mdx>
30. <https://ollama.com/blog/launch>
31. <https://github.com/ollama/ollama/blob/main/cmd/launch/opencode.go>
32. <https://raw.githubusercontent.com/ollama/ollama/main/docs/cli.mdx>
33. <https://raw.githubusercontent.com/ollama/ollama/main/docs/context-length.mdx>
34. <https://opencode.ai/docs/providers/>
35. <https://docs.continue.dev/customize/model-providers/top-level/ollama>
36. <https://aider.chat/docs/llms/ollama.html>
37. <https://zed.dev/docs/ai/use-a-local-model>
38. <https://docs.openwebui.com/getting-started/quick-start/>
39. <https://github.com/open-webui/desktop>
40. <https://docs.openwebui.com/getting-started/quick-start/connect-a-provider/starting-with-openai-compatible/>
41. <https://code.claude.com/docs/en/llm-gateway>
42. <https://lmstudio.ai/docs/integrations/claude-code>
43. <https://code.claude.com/docs/en/llm-gateway-connect>
44. <https://raw.githubusercontent.com/ollama/ollama/main/docs/faq.mdx>
45. <https://lmstudio.ai/docs/developer/core/server/serve-on-network>
46. <https://lmstudio.ai/docs/developer/core/server/settings>
47. <https://github.com/ggml-org/llama.cpp/blob/master/tools/server/server-http.cpp>
48. <https://github.com/vllm-project/vllm/blob/main/vllm/entrypoints/common/cli_args.py>
49. <https://github.com/vllm-project/vllm/blob/main/vllm/entrypoints/launchers/launcher.py>
50. <https://raw.githubusercontent.com/vllm-project/vllm/main/docs/usage/security.md>
51. <https://github.com/vllm-project/vllm/releases/tag/v0.32.0>
52. <https://github.com/ollama/ollama/releases>
53. <https://openface.co/>
54. <https://github.com/openface-ai/openface>
55. <https://www.youtube.com/watch?v=-uNdZvoH6YA>

---

[🏠 Home](../README.md) · [◀ Run models on a Mac (Apple silicon)](13-local-mac.md) · [Qwen4-35B-A3B on AMD and NVIDIA mini workstations ▶](15-qwen4-on-pcs.md)

<sub>Last updated 1/2/27. Public sources only.</sub>
