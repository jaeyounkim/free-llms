[🏠 首页](../README.md) · [◀ 通过路由平台使用免费模型](08-routers.md) · [在自己的电脑上运行模型 ▶](10-run-locally.md)

# 💳 在 Claude Code、Codex 和 Copilot 中使用免费模型

已经在付费用 Claude、ChatGPT 或 Copilot？你可以把付费模型留给高难度推理，把常规或机密工作交给免费模型。一个常见的分工：

- **付费模型：** 规划、审查、难度较高的 bug。
- **免费云端模型：** 批量或常规编辑、摘要、初稿。
- **本地[开放权重（open weights）](02-glossary.md#开放权重open-weights)模型（🔒）：** 任何机密内容。

```mermaid
flowchart LR
  W(["你的工作"]) --> H["高难度推理、审查<br/>💳 付费模型"]
  W --> R["常规编辑、初稿<br/>🆓 免费云端模型"]
  W --> C["机密内容<br/>🔒 本地模型"]
```

## 🔧 为你已经付费的工具添加免费模型

- <img src="../images/logos/anthropic.png" width="20" height="20" alt=""> **Claude Code + 本地模型**（🔒，免费）
  - 快捷方式：`ollama launch claude --model gpt-oss:20b` 会替你设置好连接（[Ollama Claude Code 文档](https://docs.ollama.com/integrations/claude-code)）。
  - Ollama 建议本地模型使用 64k token 或更大的上下文窗口（[同一页面](https://docs.ollama.com/integrations/claude-code)）。
  - 手动设置：Ollama 0.14+ 支持 Anthropic API（[Ollama 指南](https://ollama.com/blog/claude)）：
    - macOS 和 Linux：`export ANTHROPIC_AUTH_TOKEN=ollama`，然后 `export ANTHROPIC_BASE_URL=http://localhost:11434`，然后 `export ANTHROPIC_API_KEY=""`
    - Windows（PowerShell）：`$env:ANTHROPIC_AUTH_TOKEN="ollama"`，然后 `$env:ANTHROPIC_BASE_URL="http://localhost:11434"`，然后 `$env:ANTHROPIC_API_KEY=""`
    - 启动 Ollama。如果 GPU 显存不足 24 GiB，启动时要调大上下文窗口（`OLLAMA_CONTEXT_LENGTH`，[做法](14-local-tools.md#aider)）：此时默认只有 4k token，对编程智能体来说太小。
    - 在设置了这些变量的终端里运行 `ollama pull gpt-oss:20b`，然后运行 `claude --model gpt-oss:20b`
  - 要恢复你的 Claude 订阅计划，关闭该终端，再打开一个新的。
  - 在 Claude Code 中，`/status` 会显示当前使用的地址和令牌变量（[输出示例](https://openrouter.ai/docs/cookbook/coding-agents/claude-code-integration)）。
  - 只支持 Anthropic API 的一部分（[清单](https://docs.ollama.com/api/anthropic-compatibility)）。

- <img src="../images/logos/anthropic.png" width="20" height="20" alt=""> **Claude Code，按任务区分**
  - 每个子智能体（subagent）可以在其文件的 front matter 中指定自己的模型，例如 `model: haiku`（[子智能体](https://code.claude.com/docs/en/sub-agents)）。
  - 如果通过 `ANTHROPIC_BASE_URL`（[环境变量](https://code.claude.com/docs/en/env-vars)）设置了网关，子智能体就可以指定该网关提供的模型。
    - 整个会话（包括主模型）都会走这个网关。

- <img src="../images/logos/anthropic.png" width="20" height="20" alt=""> **Claude Code + OpenRouter**
  - 先在 `openrouter.ai/keys` 创建密钥（[密钥说明](https://openrouter.ai/docs/api_reference/authentication)）并保存：
    - macOS 和 Linux：`export OPENROUTER_API_KEY="your-key"`
    - Windows（PowerShell）：`$env:OPENROUTER_API_KEY="your-key"`
  - 然后设置下面这些变量。macOS 和 Linux（Bash 或 Zsh）：
    ```
    export ANTHROPIC_BASE_URL="https://openrouter.ai/api"
    export ANTHROPIC_AUTH_TOKEN="$OPENROUTER_API_KEY"
    export ANTHROPIC_API_KEY=""
    export ANTHROPIC_DEFAULT_FABLE_MODEL="z-ai/glm-5.3:free"
    export ANTHROPIC_DEFAULT_OPUS_MODEL="z-ai/glm-5.3:free"
    export ANTHROPIC_DEFAULT_SONNET_MODEL="z-ai/glm-5.3:free"
    export ANTHROPIC_DEFAULT_HAIKU_MODEL="z-ai/glm-5.3:free"
    ```
  - Windows（PowerShell）：
    ```
    $env:ANTHROPIC_BASE_URL="https://openrouter.ai/api"
    $env:ANTHROPIC_AUTH_TOKEN=$env:OPENROUTER_API_KEY
    $env:ANTHROPIC_API_KEY=""
    $env:ANTHROPIC_DEFAULT_FABLE_MODEL="z-ai/glm-5.3:free"
    $env:ANTHROPIC_DEFAULT_OPUS_MODEL="z-ai/glm-5.3:free"
    $env:ANTHROPIC_DEFAULT_SONNET_MODEL="z-ai/glm-5.3:free"
    $env:ANTHROPIC_DEFAULT_HAIKU_MODEL="z-ai/glm-5.3:free"
    ```
  - 已经用 Claude 账号登录了 Claude Code？运行一次 `/logout`，退出，再重新启动 `claude`（[OpenRouter 指南](https://openrouter.ai/docs/cookbook/coding-agents/claude-code-integration)）。
  - 要回到你的订阅计划，打开一个新终端，启动 `claude`，再用 `/login` 重新登录（[Claude Code 登录说明](https://code.claude.com/docs/en/authentication)）。
  - `ANTHROPIC_DEFAULT_...` 这几行很重要：不写的话，Claude Code 会请求付费的 Claude 模型，OpenRouter 就会向你计费（[OpenRouter 指南](https://openrouter.ai/docs/cookbook/coding-agents/claude-code-integration)）。
  - ✅ GLM 5.3 (free)：不用于训练（[它的托管方 Decart](https://openrouter.ai/provider/decart)、[详情](07-private-models.md)）。
  - 所有免费模型共用[同一个账号限额](https://openrouter.ai/docs/api_reference/limits)：每分钟 20 次请求、每天 50 次，购买至少 $10 额度后为每天 1,000 次。编程智能体很快就会用完。
  - OpenRouter 提示：Claude Code 是为 Anthropic 模型优化的，用在其他模型上可能无法正常工作。
  - Anthropic 也不支持通过任何网关（即 OpenRouter 这类位于中间的服务器）把 Claude Code 接到非 Claude 模型上（[Claude Code 网关文档](https://code.claude.com/docs/en/llm-gateway)）。如果出了问题，请切换回你的订阅计划。

- <img src="../images/logos/openai.png" width="20" height="20" alt=""> **Codex CLI + 本地模型**（🔒，免费）
  - `codex --oss --local-provider ollama`（或 `lmstudio`）运行一个你已拉取到本地的模型（[Codex 配置](https://learn.chatgpt.com/docs/config-file/config-advanced)）。
  - 用 Ollama 时，也可以运行 `ollama launch codex`，或用 `codex --oss -m gpt-oss:20b` 指定模型（[Ollama Codex 文档](https://docs.ollama.com/integrations/codex)）。
  - 使用至少 64k token 的上下文窗口（[同一页面](https://docs.ollama.com/integrations/codex)）。
  - **用的是 Intel Mac？** OpenAI 将于 1/15/27 停止在 Intel Mac 上对 Codex CLI、其 IDE 扩展和 ChatGPT 桌面应用的官方支持。已安装的版本不会被停用（[OpenAI 发布说明](https://help.openai.com/en/articles/6825453-chatgpt-release-notes)）。这也适用于下面的免费 API 配置。

- <img src="../images/logos/openai.png" width="20" height="20" alt=""> **Codex CLI + 免费 API**
  - 先设置你的 Groq 密钥：
    - macOS 和 Linux：`export GROQ_API_KEY="your-key"`
    - Windows（PowerShell）：`$env:GROQ_API_KEY="your-key"`
  - 在 `~/.codex/config.toml` 中添加一个提供商（[Codex 配置](https://learn.chatgpt.com/docs/config-file/config-advanced)）。在 Windows 上，`~` 是你的用户文件夹，例如 `C:\Users\you`（[Windows 上的 Codex](https://learn.chatgpt.com/docs/windows/windows-sandbox)）。
    ```
    [model_providers.groq]
    name = "Groq"
    base_url = "https://api.groq.com/openai/v1"
    env_key = "GROQ_API_KEY"
    ```
  - 把下面两行写入 `~/.codex/groq.config.toml`，然后运行 `codex --profile groq`：
    ```
    model_provider = "groq"
    model = "openai/gpt-oss-120b"
    ```
  - 该模型的免费限额（按组织计算）：每分钟 10 次请求、每天 100 次请求、每分钟 8,000 token、每天 200,000 token（[Groq 限额](https://console.groq.com/docs/rate-limits)）。编程智能体很快就会触及上限。
  - ✅ Groq 不用你的提示词做训练（[Groq 服务协议](https://console.groq.com/docs/legal/services-agreement)）。默认情况下它不保留提示词，但为了修复错误或检查滥用，可能会记录并保存最多 30 天（[Groq 数据政策](https://console.groq.com/docs/your-data)）。
  - 可能遇到的问题：Groq 尚不支持部分 Responses API 功能，例如 `store`、`include` 和 `prompt_cache_key`（[Groq Responses API](https://console.groq.com/docs/responses-api)）。如果 Codex 返回错误，请改用本地模型。

- <img src="../images/logos/github.png" width="20" height="20" alt=""> **GitHub Copilot**（VS Code）
  - 不需要 Copilot 方案，也不用登录 GitHub，就可以和自己的模型聊天。行内代码建议仍然需要这两者（[VS Code 文档](https://code.visualstudio.com/docs/agent-customization/model-providers)）。
  - 自带密钥（bring your own key）：命令面板 > **Chat: Manage Language Models**（管理语言模型）> **Add Models**（添加模型），然后选一个提供商或 **Custom Endpoint**（自定义端点，例如 OpenRouter 的）。
  - 在用 Copilot agent harness（VS Code 中负责运行智能体的部分）？请打开实验性设置 `chat.agentHost.byokModels.enabled`（[同一页面](https://code.visualstudio.com/docs/agent-customization/model-providers)）。
  - 还在用较旧的 Local agent harness？VS Code 将在 2027 年 2 月移除它。请换用 Copilot harness，并打开上述设置。那里的 BYOK（自带密钥）功能是实验性的，可能会改动或移除（[同一页面](https://code.visualstudio.com/docs/agent-customization/model-providers)）。
  - 要用本地模型，安装 Ollama 扩展（**Install Model Providers**，安装模型提供商）。
    - 内置的 Ollama 提供商已弃用（[VS Code 文档](https://code.visualstudio.com/docs/agent-customization/model-providers)）。
  - **GitHub Copilot CLI** 会自动发现你电脑上 Ollama 正在提供的任何模型，并列在模型选择器里，无需配置文件（[Copilot CLI 文档](https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/add-llm-models)）。BYOK（自带密钥）不需要 Copilot 订阅即可使用（[BYOK 文档](https://docs.github.com/en/copilot/concepts/models/bring-your-own-key)），但需要身份验证的提供商仍然需要自己的 API 密钥。
    - 模型必须支持工具调用（tool calling，即能运行工具）和流式输出（streaming）（[Copilot CLI 文档](https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/add-llm-models)）。
  - 要接入免费 API 提供商（而不只是本地 Ollama），把它加到 `~/.copilot/providers.json`（[Copilot CLI 文档](https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/add-llm-models)）：
    - `{"providers":[{"name":"my-provider","type":"openai","baseUrl":"https://api.groq.com/openai/v1","apiKey":"YOUR-API-KEY"}],"models":[{"id":"openai/gpt-oss-120b","provider":"my-provider"}]}`（Groq 示例：[基础 URL](https://console.groq.com/docs/openai)、[模型 ID](https://console.groq.com/docs/models)）
    - 这个文件要保密，不要提交到仓库：它会把密钥以明文存储在磁盘上。
    - 然后运行 `copilot --model my-provider/openai/gpt-oss-120b`，或用 `/model` 切换。
    - ✅ Groq 的限额和隐私标记与上面 Codex 步骤中的相同（[Groq 限额](https://console.groq.com/docs/rate-limits)）。
  - 🔒 **仅限 Windows：MAI Code 1.1 Flash 和 Flint NVFP4** 在你自己的电脑上运行，不消耗 GitHub AI Credits（公开预览版，[Copilot CLI 文档](https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/add-llm-models)）。
    - 最低可用（未占用）内存和磁盘空间：MAI Code 1.1 Flash 需要 96 GB 合计内存和 60 GB 磁盘。Flint NVFP4 需要 48 GB 合计内存和 23 GB 磁盘。
    - 需要 NVIDIA GPU。不支持 AMD GPU。macOS 和 Linux 上不提供这种安装方式，请使用上面的 Ollama。
    - Copilot 应用的文档还要求 llama.cpp（运行模型的程序）v0.7.0 或更高版本，并把 `LLAMACPP_SERVER_PATH` 设为它的路径。MAI 需要 build b11669 或更高版本，Flint 需要 b11803 或更高版本（[设置步骤](https://docs.github.com/en/copilot/how-tos/github-copilot-app/add-llm-models)）。该页面上的下载步骤适用于 Windows Arm64 CUDA 版本。
    - 在命令行中：用 `copilot --experimental` 启动，输入 `/model`，然后在 "Local and self-hosted"（本地和自托管）下选择模型。
    - 要阻止命令行工具连接 GitHub 的服务器（离线模式），请在启动前设置（PowerShell）：`$env:COPILOT_OFFLINE="true"`
    - MAI Code 1.1 Flash 在你电脑上的上下文窗口：256K token（[Microsoft AI](https://microsoft.ai/news/mai-code-1-1-flash-br-better-faster-at-a-quarter-of-the-cost/)）。

- <img src="../images/logos/opencode.png" width="20" height="20" alt=""> **OpenCode 搭配你的订阅**
  - 接入 GitHub Copilot 或其他你已付费的提供商，同时在同一个 `/models` 列表里保留 OpenCode 的免费模型（标记为 Free；Big Pickle 也是免费的）。
  - 在 `opencode.json` 的 `agents` 下（或在该智能体的 Markdown front matter 中）为每个智能体设置一个模型，让付费模型负责审查、免费模型负责常规工作。
  - OpenCode 的免费对话模型只能在 OpenCode 内使用，不能从 Claude Code、Codex 或其他应用调用（[OpenCode 模型](https://opencode.ai/docs/console/models/)）。
  - ❌ OpenCode 的一些免费模型（包括 Big Pickle）可能用你的数据做训练。发送工作内容前，先查看 [OpenCode 清单](05-opencode.md)。
  - （[智能体](https://opencode.ai/docs/agents/)、[Copilot](https://opencode.ai/docs/providers/)、[免费模型](https://opencode.ai/docs/console/models/)）

- <img src="../images/logos/kilo-code.png" width="20" height="20" alt=""> **[Kilo Code](https://kilo.ai/)**
  - 付费模型、自带密钥模型和免费模型共用同一个选择器。
  - 在模型选择器中选 **Auto Free**（`kilo-auto/free`），即可零配置路由到当前可用的最佳免费模型（[免费使用 Kilo](https://kilo.ai/docs/getting-started/using-kilo-for-free)）。
    - ❌ Auto Free 可能会把请求路由到会记录提示词和输出内容并用于改进自身服务的提供商（包括 NVIDIA 的免费端点）：不要提交机密数据。
  - 为后台工作设置一个免费模型，否则它可能会消耗额度（[免费使用 Kilo](https://kilo.ai/docs/getting-started/using-kilo-for-free)）：
    - VS Code：**Settings**（设置）> **Models**（模型）> small model（小模型）。
    - 命令行：`~/.config/kilo/config.json` 中的 `"small_model"`。Windows 上的文件夹可能不同（[Kilo CLI 文档](https://kilo.ai/docs/code-with-ai/platforms/cli)）。

添加免费模型前，检查它的隐私标记：把工作路由给一个 ❌ 模型，意味着把这些内容发给了一个可能会用它训练的提供商。

## 📚 来源

本节引用的每个公开页面，均已打开并核对：

1. <https://docs.ollama.com/integrations/claude-code>
2. <https://ollama.com/blog/claude>
3. <https://openrouter.ai/docs/cookbook/coding-agents/claude-code-integration>
4. <https://docs.ollama.com/api/anthropic-compatibility>
5. <https://code.claude.com/docs/en/sub-agents>
6. <https://code.claude.com/docs/en/env-vars>
7. <https://openrouter.ai/docs/api_reference/authentication>
8. <https://code.claude.com/docs/en/authentication>
9. <https://openrouter.ai/provider/decart>
10. <https://openrouter.ai/docs/api_reference/limits>
11. <https://code.claude.com/docs/en/llm-gateway>
12. <https://learn.chatgpt.com/docs/config-file/config-advanced>
13. <https://docs.ollama.com/integrations/codex>
14. <https://help.openai.com/en/articles/6825453-chatgpt-release-notes>
15. <https://learn.chatgpt.com/docs/windows/windows-sandbox>
16. <https://console.groq.com/docs/rate-limits>
17. <https://console.groq.com/docs/legal/services-agreement>
18. <https://console.groq.com/docs/your-data>
19. <https://console.groq.com/docs/responses-api>
20. <https://code.visualstudio.com/docs/agent-customization/model-providers>
21. <https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/add-llm-models>
22. <https://docs.github.com/en/copilot/concepts/models/bring-your-own-key>
23. <https://console.groq.com/docs/openai>
24. <https://console.groq.com/docs/models>
25. <https://docs.github.com/en/copilot/how-tos/github-copilot-app/add-llm-models>
26. <https://microsoft.ai/news/mai-code-1-1-flash-br-better-faster-at-a-quarter-of-the-cost/>
27. <https://opencode.ai/docs/console/models/>
28. <https://opencode.ai/docs/agents/>
29. <https://opencode.ai/docs/providers/>
30. <https://kilo.ai/>
31. <https://kilo.ai/docs/getting-started/using-kilo-for-free>
32. <https://kilo.ai/docs/code-with-ai/platforms/cli>

---

[🏠 首页](../README.md) · [◀ 通过路由平台使用免费模型](08-routers.md) · [在自己的电脑上运行模型 ▶](10-run-locally.md)

<sub>最后更新 1/2/27。仅限公开来源。</sub>
