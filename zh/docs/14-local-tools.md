[🏠 首页](../README.md) · [◀ 在 Mac（Apple 芯片）上运行模型](13-local-mac.md) · [Qwen4-35B-A3B 在 AMD 和 NVIDIA 迷你工作站上的表现 ▶](15-qwen4-on-pcs.md)

# 🧰 在你的工具里使用本地模型

用 Ollama、LM Studio、llama.cpp 或 vLLM 在本地运行模型，然后把你的编程工具（OpenCode、Continue、Aider、Claude Code）或聊天应用（Open WebUI）指向它。每个引擎都在自己的本地端口上监听，并提供 OpenAI 风格的 API，所以大多数工具只需要一个基础 URL（base URL）和一个占位用的 API 密钥（如果你开启了身份验证，就用真实密钥）。

> 🧭 属于[在自己的电脑上运行模型](10-run-locally.md)系列。同一系列：[NVIDIA](11-local-nvidia.md) · [AMD](12-local-amd.md) · [Mac](13-local-mac.md) · [连接你的工具](14-local-tools.md) · [Qwen4 速度：AMD 对比 NVIDIA 迷你机](15-qwen4-on-pcs.md)

支持 Windows、Linux 和 Mac。内容核对至 1/2/27。

> 📑 **本页内容：** [1. 各引擎暴露的本地服务器](#1-各引擎暴露的本地服务器) · [2. 把工具指向你的本地服务器](#2-把工具指向你的本地服务器) · [3. 工具调用（tool calling）的要求](#3-工具调用tool-calling的要求) · [4. 安全性：服务器只监听本地](#4-安全性服务器只监听本地) · [5. 保存开放权重](#5-保存开放权重)

## 1. 各引擎暴露的本地服务器

| 引擎 | 默认地址 |
|---|---|
| Ollama | `http://127.0.0.1:11434` |
| LM Studio | `http://127.0.0.1:1234` |
| llama.cpp `llama-server` | `http://127.0.0.1:9931` |
| vLLM | `http://localhost:8000`（监听所有网络接口，见第 4 节） |

### Ollama
- 原生 API：`POST /api/generate`、`POST /api/chat`。
  [Ollama API 文档](https://raw.githubusercontent.com/ollama/ollama/main/docs/api.md)
- OpenAI 兼容：`/v1/chat/completions`、`/v1/responses`，服务地址为
  `http://localhost:11434/v1/`。客户端需要填一个 API 密钥的值，但
  Ollama 会忽略它。
  [Ollama OpenAI 兼容性文档](https://raw.githubusercontent.com/ollama/ollama/main/docs/api/openai-compatibility.mdx)
- Anthropic 兼容：`POST /v1/messages`，在服务器根路径下（基础 URL 里不需要加
  `/v1` 前缀），这是 Ollama 专门为把 Claude Code 指向本地模型而写的文档。
  [Ollama Anthropic 兼容性文档](https://raw.githubusercontent.com/ollama/ollama/main/docs/api/anthropic-compatibility.mdx)

### LM Studio
- `lms server start` 启动本地服务器，默认地址为
  `http://localhost:1234`。
  [LM Studio REST API 快速入门](https://lmstudio.ai/docs/developer/rest/quickstart)
- 不加 `--port` 时，`lms server start` 会复用上次使用的端口。
  [LM Studio `lms server start` 文档](https://lmstudio.ai/docs/cli/serve/server-start)
- OpenAI 兼容端点位于 `http://localhost:1234/v1`。
  [LM Studio OpenAI 兼容性文档](https://lmstudio.ai/docs/developer/openai-compat)
- 还有一个较新的原生 REST API，位于 `/api/v1/chat`（`lms server
  start --port 1234`）。
  [LM Studio 开发者快速入门](https://lmstudio.ai/docs/developer)
- 模型能装进你的电脑吗？Model Search（模型搜索）带有硬件适配筛选器，从 0.4.29
  版（11/25/26）起位于左侧边栏。
  [LM Studio 0.4.29 版本说明](https://lmstudio.ai/changelog/lmstudio/lmstudio-v0.4.29)

**在笔记本电脑上使用性能更强的电脑（LM Link）**
- 最多 5 台设备免费。LM Link 目前是预览版，使用权限分批开放。预览期间免费，之后计划推出免费和付费两种方案。
  [LM Link 页面](https://lmstudio.ai/link)，[LM Studio 定价](https://lmstudio.ai/pricing)
- 🔒 本地：模型运行在你自己已关联的设备上。聊天内容在设备之间传输时采用端到端加密（Tailscale）。关联设备必须先登录。
  [LM Link 常见问题](https://lmstudio.ai/docs/lmlink/basics/faq)，[LM Link 设置指南](https://lmstudio.ai/docs/lmlink/basics)
- 即使模型运行在另一台电脑上，你的工具仍然使用 `localhost:1234`。你的设备不会暴露到公共互联网。
  [LM Link 常见问题](https://lmstudio.ai/docs/lmlink/basics/faq)
- 使用桌面应用（Windows、Apple 芯片上的 macOS、Linux；不支持 Intel Mac）：在两台电脑上都安装 LM Studio，点击侧边栏中的 **LM Link**，然后按步骤操作。
  [Add a device](https://lmstudio.ai/docs/lmlink/basics/add-device)，[系统要求](https://lmstudio.ai/docs/app/system-requirements)
- 在没有屏幕的电脑上，安装 `llmster`（不带窗口界面的 LM Studio）：
  - macOS 和 Linux：`curl -fsSL https://lmstudio.ai/install.sh | bash`
  - Windows（PowerShell）：`irm https://lmstudio.ai/install.ps1 | iex`
  - 然后先运行 `lms login`，再运行 `lms link enable`。

  [llmster 文档](https://lmstudio.ai/docs/developer/core/headless)，[Add a device](https://lmstudio.ai/docs/lmlink/basics/add-device)
- 在 iPhone 或 iPad 上，使用 LM Studio 的 Locally 应用。
  [LM Link 文档](https://lmstudio.ai/docs/lmlink)

### llama.cpp `llama-server`
- OpenAI 兼容：`/v1/chat/completions`、`/v1/completions`、
  `/v1/embeddings`。
- Anthropic 兼容：`POST /v1/messages` 和
  `/v1/messages/count_tokens`。README 并没有"对 Anthropic API 规范做出强力的兼容性声明（no strong claims of
  compatibility with the Anthropic API spec）"，但表示它"足以支持很多应用（suffices to
  support many apps）"。在这个端点上使用工具调用（tool use）需要 `--jinja`。
  [llama.cpp 服务器 README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md)
- 默认端口是 `9931`（`--port`，环境变量 `LLAMA_ARG_PORT`）。
  - 于 10/9/26 在
    [ggml-org/llama.cpp#30159](https://github.com/ggml-org/llama.cpp/pull/30159)
    中从 8080 改过来；更早的构建版本仍然监听 8080。
  - 官方 Docker 镜像设置了 `LLAMA_ARG_PORT=8080`，所以容器除非你覆盖它，否则
    会监听 8080。
  [llama.cpp 服务器 README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md)，
  [llama.cpp `common/common.h`](https://github.com/ggml-org/llama.cpp/blob/master/common/common.h)，
  [llama.cpp 服务器 Dockerfile](https://github.com/ggml-org/llama.cpp/blob/master/.devops/cpu.Dockerfile)
- 一个端口提供多个模型：如果还没有路由进程在运行，带模型参数的 `llama serve`
  （`llama` 程序的一部分）会启动一个后台路由进程（router）。`llama-server`
  不使用它。
  - 在 Windows 上，请从本地控制台启动，不要通过 SSH：会话结束时，Windows
    OpenSSH 会把它停掉。
  - 每个请求里都要写上模型名称，或你用 `--alias` 设置的简称。
  - Ctrl+C 会卸载该终端的模型，但路由进程仍在运行并占用端口。用
    `llama service stop` 停止它。
  - 使用 `--host 0.0.0.0` 时，远程客户端还可以列出并加载其他已缓存的模型。
  [llama.cpp 服务器 README，服务模式](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md)

### vLLM
- `vllm serve <model>` 启动一个 OpenAI 兼容服务器；文档自己的示例客户端
  使用 `base_url="http://localhost:8000/v1"`。
  [vLLM OpenAI 兼容服务器文档](https://raw.githubusercontent.com/vllm-project/vllm/main/docs/serving/online_serving/openai_compatible_server.md)
- 用 `vllm serve <model> --port <port>` 更改端口。
  [vLLM CLI 参考](https://raw.githubusercontent.com/vllm-project/vllm/main/docs/cli/README.md)

### Magnitude
- 一个免费、开源（Apache 2.0）的替代引擎，用来运行超出你 GPU 显存容量的
  模型：它把一个 GGUF 模型分摊到 GPU、RAM 和 SSD 上，并为还没有一键
  集成的工具提供一个 OpenAI 兼容的 API（OpenCode、Codex、Claude Code、
  Cline 等则有一键配置）。支持 Apple 芯片、NVIDIA、AMD、Intel，也可以
  纯 CPU 运行。
  [Magnitude README](https://github.com/magnitudedev/magnitude)。
- 安装 CLI（用于无图形界面的服务器）：
  - macOS 和 Linux：`curl -fsSL https://magnitude.dev/install.sh | sh`。
  - Windows（PowerShell）：`irm https://magnitude.dev/install.ps1 | iex`。
  - 或者从 [magnitude.dev/download](https://magnitude.dev/download)
    下载对应系统的桌面应用。
- 内容见 [Jaevis Buildlog 12/12/26 的短片](https://www.youtube.com/watch?v=aMlWMxNzuH8)（Jaevis Buildlog，12/12/26）。

## 2. 把工具指向你的本地服务器

```mermaid
flowchart LR
    OC["OpenCode"] --> OAI["OpenAI 风格 API<br/>（基础 URL + 占位密钥）"]
    CN["Continue"] --> OAI
    AI["Aider"] --> OAI
    ZD["Zed 编辑器"] -->|"每个引擎单独配置"| OAI
    OW["Open WebUI"] --> OAI
    CC["Claude Code"] --> ANT["Anthropic 兼容<br/>/v1/messages"]
    OAI --> OL["Ollama<br/>port 11434"]
    OAI --> LM["LM Studio<br/>port 1234"]
    OAI --> LC["llama.cpp llama-server<br/>port 9931"]
    OAI --> VL["vLLM<br/>port 8000"]
    ANT --> OL
    ANT --> LM
    ANT --> LC
```

### 用 Ollama 最快上手：`ollama launch`
在你的项目文件夹里运行一行命令即可。如果还没装 Claude Code 或 OpenCode，Ollama 会提出帮你安装（在 Windows 上，OpenCode 需要先装 Node.js）。不用设置环境变量，也不用写配置文件。

```shell
ollama launch claude      # Claude Code
ollama launch opencode    # OpenCode
```
- Windows、macOS 和 Linux 上的命令相同。直接运行 `ollama launch` 会显示受支持工具的菜单。
- 处理私密内容时，请选本地模型。名称以 `:cloud` 或 `-cloud` 结尾的模型（例如 `gpt-oss:120b-cloud`）运行在 Ollama 的服务器上，而不是你的电脑上（[Ollama 云端模型](https://ollama.com/blog/cloud-models)）。
- 用编程工具时，把上下文长度设为 64,000 token 或更高。显存低于 24 GiB 时，Ollama 的默认值只有 4k。
  - Ollama 应用：在 Settings（设置）里拖动上下文长度滑块。
  - macOS 和 Linux：`OLLAMA_CONTEXT_LENGTH=64000 ollama serve`
  - Windows（PowerShell）：`$env:OLLAMA_CONTEXT_LENGTH=64000; ollama serve`
  - 运行 `ollama serve` 之前，先退出正在运行的 Ollama（见下面 Aider 的步骤）。
  - `ollama ps` 会显示当前使用的上下文。上下文越大，需要的内存越多。
- 想自己安装这些工具，可查看各系统的步骤：[Claude Code](https://raw.githubusercontent.com/ollama/ollama/main/docs/integrations/claude-code.mdx)、[OpenCode](https://raw.githubusercontent.com/ollama/ollama/main/docs/integrations/opencode.mdx)。

[Ollama 快速开始](https://raw.githubusercontent.com/ollama/ollama/main/docs/quickstart.mdx)，
[Ollama launch 发布公告](https://ollama.com/blog/launch)，
[Ollama `opencode.go`](https://github.com/ollama/ollama/blob/main/cmd/launch/opencode.go)，
[Ollama CLI 文档](https://raw.githubusercontent.com/ollama/ollama/main/docs/cli.mdx)，
[Ollama 上下文长度文档](https://raw.githubusercontent.com/ollama/ollama/main/docs/context-length.mdx)

### 通用 OpenAI SDK 代码片段
对 Ollama、LM Studio、llama.cpp 和 vLLM 都适用：只需换个端口。

```python
from openai import OpenAI

client = OpenAI(
    base_url="http://localhost:11434/v1",  # or :1234, :9931, :8000
    api_key="not-needed",  # placeholder; use the real key if you enabled one
)
```
[LM Studio OpenAI 兼容性文档](https://lmstudio.ai/docs/developer/openai-compat)，
[Ollama OpenAI 兼容性文档](https://raw.githubusercontent.com/ollama/ollama/main/docs/api/openai-compatibility.mdx)

### OpenCode
`opencode.jsonc` / `opencode.json`：
- Ollama：OpenCode 会探测 `http://127.0.0.1:11434`，并自动加入其补全
  模型，无需任何配置。对于远程或经过代理的 Ollama，需设置
  `settings.baseURL`，并带上 `/v1`。
- LM Studio 和 vLLM 也内置了本地发现机制，地址分别是
  `http://127.0.0.1:1234/v1` 和 `http://127.0.0.1:8000/v1`。

```jsonc
{
  "$schema": "https://opencode.ai/config.json",
  "providers": {
    "lmstudio": { "settings": { "baseURL": "http://gpu-host:1234/v1" } },
    "vllm": { "settings": { "baseURL": "http://gpu-host:8000/v1" } }
  }
}
```
对于 llama.cpp 或其他任何 OpenAI 兼容的运行时，OpenCode 的文档指向其通用
自定义提供商（custom-provider）方案，需要显式列出模型。
[OpenCode 提供商文档](https://opencode.ai/docs/providers/)

### Continue（VS Code / JetBrains）
`config.yaml`：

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

如果本地模型报错 "Model requires more system memory"（模型需要更多系统内存），
在 `defaultCompletionOptions` 下调低 `contextLength`：

```yaml
models:
  - name: Deepseek R1
    provider: ollama
    model: deepseek-r1:latest
    defaultCompletionOptions:
      contextLength: 2048
```
[Continue Ollama 提供商文档](https://docs.continue.dev/customize/model-providers/top-level/ollama)

### Aider
- 先在要运行 Aider 的终端里设置服务器地址。该设置在关闭这个终端之前一直有效。
  - macOS 和 Linux：`export OLLAMA_API_BASE=http://127.0.0.1:11434`
  - Windows（PowerShell）：`$env:OLLAMA_API_BASE="http://127.0.0.1:11434"`
- 先拉取并启动模型服务，然后运行 Aider。
  - 显存（VRAM）在 24 GiB 及以上时，Ollama 的默认上下文已经更大，因此不要设置 `OLLAMA_CONTEXT_LENGTH`。如果 Ollama 正在运行，跳过下面的第一行；如果没有运行，把第一行换成单独的 `ollama serve`。
  - 显存低于 24 GiB 时，按下面的命令调高上下文，并先退出正在运行的 Ollama。正在运行的 Ollama 会沿用旧设置并占用 11434 端口，`ollama serve` 就会启动失败。
    - Windows：从任务栏图标退出。
    - macOS：退出菜单栏应用，或在 `ollama serve` 标签页里按 Ctrl+C；如果是 Homebrew 服务，运行 `brew services stop ollama`。
    - Linux：`sudo systemctl stop ollama`。
  - 在 macOS 上，请先在每个终端标签页里运行 `setopt interactivecomments`，这样 zsh 才能接受粘贴内容里的 `#` 注释。
```shell
OLLAMA_CONTEXT_LENGTH=8192 ollama serve   # leave running
ollama pull qwen3:8b                      # in a second terminal; use any Ollama model
aider --model ollama_chat/qwen3:8b        # in the second terminal
```
Windows PowerShell：
```powershell
$env:OLLAMA_CONTEXT_LENGTH=8192; ollama serve   # leave running
ollama pull qwen3:8b                            # in a second terminal
aider --model ollama_chat/qwen3:8b              # in the second terminal
```
推荐使用 `ollama_chat/` 而非 `ollama/`。
- Aider 的文档称 Ollama 的默认上下文窗口（context window）"非常小（very small）"
  （文档仍写着 2k；而 Ollama 自己的 FAQ 现在写的是 4096 token）。默认情况下
  Aider 会按每次请求加上回复所需的 8k token 来调整窗口大小，你也可以在
  `.aider.model.settings.yml` 中为单个模型固定一个大小：
```yaml
- name: ollama/qwen2.5-coder:32b-instruct-fp16
  extra_params:
    num_ctx: 65536
```
- 如果本地服务器需要密钥：
  - macOS 和 Linux：`export OLLAMA_API_KEY=<api-key>`
  - Windows：`setx OLLAMA_API_KEY <api-key>`，然后打开一个新终端。

[Aider Ollama 文档](https://aider.chat/docs/llms/ollama.html)

### Zed 编辑器
Zed 为它的 Agent（智能体）、Inline Assistant（内联助手）等依赖模型的功能，
给每个引擎都提供了独立、原生的配置块：llama.cpp、LM Studio、Ollama，
以及一个通用的"本地 OpenAI 兼容服务器"选项。
- Ollama：Zed 会自动发现正在运行的 `ollama serve` 中已拉取的模型。
  如果想自己手动列出模型，就在 `settings.json` 中把 `auto_discover`
  设为 `false`，然后在 `available_models` 下添加它们：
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
  Zed 默认给 Ollama 发送 4096 个 token 的上下文。可以用 `context_window`
  为所有模型统一调高，或在 `available_models` 下用 `max_tokens`
  为单个模型设置。通过提供商界面或 `OLLAMA_API_KEY` 设置 API 密钥。
- LM Studio：启动 `lms server start`，然后在 Zed 的下拉菜单中选择模型；
  如果服务器需要密钥，设置 `LMSTUDIO_API_KEY`。
- llama.cpp：Zed 使用服务器上报的上下文长度；可以用 `context_window`
  为所有模型统一覆盖：
```jsonc
{
  "language_models": {
    "llama.cpp": { "context_window": 8192 }
  }
}
```
  通过提供商界面或 `LLAMACPP_API_KEY` 设置密钥。
[Zed "Use a Local Model" 文档](https://zed.dev/docs/ai/use-a-local-model)

### Open WebUI（聊天应用）
默认的 Docker 命令把 UI 映射到主机的 3000 端口（容器内部监听 8080，
或你设置的 `PORT`）：
```shell
docker run -d -p 3000:8080 \
  --add-host=host.docker.internal:host-gateway \
  -v open-webui:/app/backend/data \
  -e WEBUI_SECRET_KEY=your-secret-key \
  --name open-webui --restart always \
  ghcr.io/open-webui/open-webui:main
```
`--add-host=host.docker.internal:host-gateway` 让容器能够访问运行在主机上的
Ollama（或其他）服务器。
在 Linux 上，主机服务器还必须监听 `127.0.0.1` 以外的地址（见第 4 节），
例如在防火墙后设置 `OLLAMA_HOST=0.0.0.0:11434`；Windows 和 macOS 上的
Docker Desktop 用默认设置就能工作。
Windows：Docker Desktop 下也可以在 PowerShell 或 `cmd` 中运行同样的命令。上面的
`\` 续行符只适用于 Bash，请整行粘贴，或在 PowerShell 中换成反引号（`` ` ``）、在
`cmd` 中换成 `^`。
无论用哪个系统，运行命令前都要把 `your-secret-key` 换成一个很长的随机值，并保存好。
然后打开 `http://localhost:3000`。你创建的第一个账号就是管理员。
[Open WebUI 快速入门文档](https://docs.openwebui.com/getting-started/quick-start/)

**没有 Docker？用 Open WebUI Desktop**
- 一个免费的安装版应用，支持 Windows 10+、macOS 12+（Apple 芯片或 Intel）和 Linux（.deb 或 AppImage）。需要 5 GB+ 磁盘空间。
- 🔒 该应用不收集使用数据。如果你连接了外部 AI 提供商，则适用该提供商的隐私政策。

[Open WebUI Desktop README 和下载](https://github.com/open-webui/desktop)

**把 LM Studio、llama.cpp 或 vLLM 连接到 Open WebUI**
1. 以管理员身份打开 **Settings > Connections**（设置 > 连接），点击 **+**。
2. 选择 **OpenAI-Compatible (Chat Completions)**（OpenAI 兼容）。
3. 输入 URL：LM Studio `http://localhost:1234/v1`，llama.cpp `http://localhost:9931/v1`，vLLM `http://localhost:8000/v1`。API 密钥留空即可，除非你设置过密钥。
4. 点击 **Save**（保存）。

如果 Open WebUI 运行在 Docker 中，请把 `localhost` 换成 `host.docker.internal`。
[Open WebUI OpenAI 兼容连接指南](https://docs.openwebui.com/getting-started/quick-start/connect-a-provider/starting-with-openai-compatible/)，
[llama.cpp 默认端口](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md)

### 通过 `ANTHROPIC_BASE_URL` 使用 Claude Code
Ollama 直接记录了这种搭配方式：设置以下环境变量，然后用你已经拉取的模型
启动 Claude Code，例如 `claude --model gpt-oss:20b`。
```shell
export ANTHROPIC_AUTH_TOKEN=ollama   # required but ignored
export ANTHROPIC_API_KEY=""
export ANTHROPIC_BASE_URL=http://localhost:11434
```
Windows PowerShell：
```powershell
$env:ANTHROPIC_AUTH_TOKEN="ollama"   # required but ignored
$env:ANTHROPIC_API_KEY=""
$env:ANTHROPIC_BASE_URL="http://localhost:11434"
```
[Ollama Anthropic 兼容性文档](https://raw.githubusercontent.com/ollama/ollama/main/docs/api/anthropic-compatibility.mdx)，
[Ollama Claude Code 指南](https://raw.githubusercontent.com/ollama/ollama/main/docs/integrations/claude-code.mdx)

在 Claude Code 这边，`ANTHROPIC_BASE_URL` 是官方记录的变量，用来把 CLI
指向任意网关（gateway）或自定义端点，而不是 Anthropic 自己的服务器；可以
在你的 shell 中或在 `.claude/settings.json` 的 `env` 块中设置。也要设置一个
凭证（比如上面的 `ANTHROPIC_AUTH_TOKEN`）：如果只设置了 `ANTHROPIC_BASE_URL`，
已保存的 claude.ai 登录信息仍会被用作生效凭证。
[Claude Code LLM 网关文档](https://code.claude.com/docs/en/llm-gateway)

**用 LM Studio 代替 Ollama**
1. 启动服务器：`lms server start --port 1234`。
2. 设置变量，然后用你的模型名称运行 Claude Code。

macOS 和 Linux：
```shell
export ANTHROPIC_BASE_URL=http://localhost:1234
export ANTHROPIC_AUTH_TOKEN=lmstudio
export CLAUDE_CODE_ATTRIBUTION_HEADER=0
claude --model openai/gpt-oss-20b
```
Windows PowerShell：
```powershell
$env:ANTHROPIC_BASE_URL="http://localhost:1234"
$env:ANTHROPIC_AUTH_TOKEN="lmstudio"
$env:CLAUDE_CODE_ATTRIBUTION_HEADER="0"
claude --model openai/gpt-oss-20b
```
- 请使用上下文超过约 25k token 的模型。
- 如果你开启了 **Require Authentication**（要求身份验证），把你的 LM Studio API token 用作 `ANTHROPIC_AUTH_TOKEN`。

[LM Studio Claude Code 指南](https://lmstudio.ai/docs/integrations/claude-code)，
[Claude Code PowerShell 语法](https://code.claude.com/docs/en/llm-gateway-connect)

llama.cpp 的 README 对其 `/v1/messages` 端点"没有做出强力的兼容性声明
（no strong claims of compatibility）"，所以在把它用于 Claude Code 之前，
先测试你的具体工作流程。
[llama.cpp 服务器 README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md)

## 3. 工具调用（tool calling）的要求

- **聊天模板（chat templates）。** llama.cpp 的 jinja 模板引擎默认开启
  （用 `--jinja`/`--no-jinja` 切换）；Anthropic 风格的
  `/v1/messages` 端点的 `tools` 字段明确"需要 `--jinja`（requires `--jinja`）"。
  [llama.cpp 服务器 README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md)
- **上下文长度。**
  - llama.cpp 的 `-c, --ctx-size` 默认是 0，意味着它会加载模型文件自带的
    上下文大小；如果内存不够，就把它设置为一个更小的值。
    [llama.cpp 服务器 README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md)
  - Ollama 的默认上下文窗口取决于显存（VRAM）：低于 24 GiB 为 4K，24 GiB 及以上但
    不足 48 GiB 为 32K，48 GiB 及以上为 256K。显存低于 24 GiB 时，启动
    `ollama serve` 时用 `OLLAMA_CONTEXT_LENGTH=8192`（或更高）来调高它；
    Aider 也会自己按每次请求调整窗口大小。
    [Ollama FAQ](https://raw.githubusercontent.com/ollama/ollama/main/docs/faq.mdx)，
    [Aider Ollama 文档](https://aider.chat/docs/llms/ollama.html)
  - 如果本地模型因默认窗口大小而内存不足，Continue 允许你在
    `defaultCompletionOptions` 下为每个模型单独设置 `contextLength`。
    [Continue Ollama 提供商文档](https://docs.continue.dev/customize/model-providers/top-level/ollama)
- **OpenCode 中的 vLLM。** OpenCode 无法从 vLLM 的模型列表中推断出
  工具支持情况，所以被发现的 vLLM 模型默认会禁用工具调用。
  [OpenCode 提供商文档](https://opencode.ai/docs/providers/)

## 4. 安全性：服务器只监听本地

- **Ollama。** 默认绑定 `127.0.0.1` 的 11434 端口。可以用
  `OLLAMA_HOST` 更改（FAQ 中对外开放的示例是
  `OLLAMA_HOST=0.0.0.0:11434`）。
  [Ollama FAQ](https://raw.githubusercontent.com/ollama/ollama/main/docs/faq.mdx)
- **LM Studio。** 服务器默认绑定 `127.0.0.1`，除非你开启了 "Serve on
  Local Network"（在本地网络中提供服务）。任何其他绑定方式都会
  "把服务器暴露到本地之外（exposes the server beyond localhost）"，LM Studio
  的文档建议先开启身份验证。CLI 方式：
  `lms server start --bind 0.0.0.0`。在 Server Settings（服务器设置）下
  切换身份验证和端口（`Require Authentication`、`Server Port`）。
  [LM Studio 本地网络提供服务文档](https://lmstudio.ai/docs/developer/core/server/serve-on-network)，
  [LM Studio 服务器设置文档](https://lmstudio.ai/docs/developer/core/server/settings)
- **llama.cpp。** `--host` 默认是 `127.0.0.1`；只有打算在网络上暴露它时
  才设置 `--host 0.0.0.0`。
  - 官方 Docker 镜像设置了 `LLAMA_ARG_HOST=0.0.0.0`。
  - 用 `--api-key KEY`（环境变量 `LLAMA_API_KEY`）或
    `--api-key-file FNAME`（环境变量 `LLAMA_ARG_API_KEY_FILE`）添加 API 密钥。
  - 服务器会从 `Authorization: Bearer` 中读取密钥，读取不到时回退到
    `X-Api-Key`。
  [llama.cpp 服务器 README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md)，
  [llama.cpp `tools/server/server-http.cpp`](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/server-http.cpp)
- **vLLM。** `--host` 没有默认值，所以 `vllm serve` 会监听所有网络接口
  （`0.0.0.0`）；传入 `--host 127.0.0.1` 可以让它只监听本地。
  [vLLM `entrypoints/common/cli_args.py`](https://github.com/vllm-project/vllm/blob/main/vllm/entrypoints/common/cli_args.py)，
  [vLLM `entrypoints/launchers/launcher.py`](https://github.com/vllm-project/vllm/blob/main/vllm/entrypoints/launchers/launcher.py)
- **vLLM 的 API 密钥。** `--api-key`（或 `VLLM_API_KEY`）只保护
  `/v1`、`/v2`、`/inference` 和 `/cohere` 下的端点；同一服务器上的
  其他端点，尤其是 `/invocations`，并没有身份验证。vLLM 的文档建议
  不要只依赖 `--api-key`，而应部署在反向代理（reverse
  proxy）之后，或放在带防火墙规则的隔离网络中。
  [vLLM OpenAI 兼容服务器文档](https://raw.githubusercontent.com/vllm-project/vllm/main/docs/serving/online_serving/openai_compatible_server.md)，
  [vLLM 安全文档](https://raw.githubusercontent.com/vllm-project/vllm/main/docs/usage/security.md)

### 网页调用你的服务器（CORS）
CORS 决定浏览器允许哪些网站调用服务器。如果某个浏览器应用连不上，你可能需要修改它。
- **Ollama。** 默认允许来自 `127.0.0.1` 和 `0.0.0.0` 的来源（origin）。用 `OLLAMA_ORIGINS` 添加其他来源，设置方法与下一节中的变量相同。
  [Ollama FAQ](https://raw.githubusercontent.com/ollama/ollama/main/docs/faq.mdx)
- **LM Studio。** 默认关闭。`lms server start --cors` 可以开启；LM Studio 建议同时启用身份验证。
  [LM Studio `lms server start` 文档](https://lmstudio.ai/docs/cli/serve/server-start)
- **llama.cpp。** 默认允许所有来源（`*`）。如果只想让内置 UI 访问，启动时加上 `--cors-origins localhost`。
  [llama.cpp 服务器 README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md)
- **vLLM。** 从 v0.32.0（10/18/26）起，默认不允许任何其他来源。用 `--allowed-origins` 列出你的来源，写成 JSON 列表。
  v0.32.0 还修复了三项安全公告（security advisories）涉及的问题，如果你用的是旧版本，请更新。
  [vLLM v0.32.0 版本说明](https://github.com/vllm-project/vllm/releases/tag/v0.32.0)，
  [vLLM `cli_args.py`](https://github.com/vllm-project/vllm/blob/main/vllm/entrypoints/common/cli_args.py)

### Ollama 会把长对话保存在磁盘上
- Ollama 的 MLX 运行时现在会把不活跃的对话保存到磁盘，恢复时无需重新处理。
- 闲置的缓存在 24 小时后过期，最多可占用文件系统的 10%。
- 要关闭磁盘缓存，请在启动 Ollama 前设置 `OLLAMA_KV_CACHE_DISK_SIZE=0`。
  - Windows：从任务栏退出 Ollama，在 Settings（设置）中搜索 "environment variables"（环境变量），选择 "Edit environment variables for your account"（编辑账户的环境变量），添加该变量，然后重新启动 Ollama。
  - macOS 应用：`launchctl setenv OLLAMA_KV_CACHE_DISK_SIZE 0`，然后重启 Ollama。
  - Linux（systemd）：运行 `sudo systemctl edit ollama.service`，在 `[Service]` 下添加 `Environment="OLLAMA_KV_CACHE_DISK_SIZE=0"`，然后运行 `sudo systemctl daemon-reload` 和 `sudo systemctl restart ollama`。
- 在 MLX runner 上使用 Claude Code？当客户端在重新发送前修改了某条回复时，v0.40.26 会保留提示词缓存，因此响应更快。如果你用的是旧版本，请更新。
[Ollama 版本发布页](https://github.com/ollama/ollama/releases)，
[Ollama FAQ](https://raw.githubusercontent.com/ollama/ollama/main/docs/faq.mdx)

## 5. 保存开放权重

- **OpenFace**（[openface.co](https://openface.co/)）是一个非营利、
  MIT 许可的 BitTorrent v2 存档项目，永久镜像开放 AI 模型权重和数据集，
  没有中心服务器，所以即便原始托管站点下线，副本依然存在。截至
  12/12/26，它列出了 500 多个经过验证的存档，总计超过 47TB，并会标记
  只有单份副本的"濒危 0 级（Endangered Tier-0）"数据集（例如一个 106GB 的
  fineweb-2 分片），让志愿者帮忙做种。其 GitHub 代码仓库
  （[openface-ai/openface](https://github.com/openface-ai/openface)）
  截至 12/20/26 已有 523 个 star 和 65 个 fork。
  内容见 [Jaevis Buildlog 12/12/26 的视频](https://www.youtube.com/watch?v=-uNdZvoH6YA)
  （Jaevis Buildlog，12/12/26）。
- 在 Windows、macOS 和 Linux 上用法相同：安装任意 BitTorrent v2 客户端
  （或 OpenFace 自己的客户端），下载某个经过验证的存档对应的种子；
  回传做种是可选的，但能让较稀有的存档保持存活。

## 📚 来源

本节引用的每个公开页面，均已打开核对：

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

[🏠 首页](../README.md) · [◀ 在 Mac（Apple 芯片）上运行模型](13-local-mac.md) · [Qwen4-35B-A3B 在 AMD 和 NVIDIA 迷你工作站上的表现 ▶](15-qwen4-on-pcs.md)

<sub>最后更新 1/2/27。仅使用公开来源。</sub>
