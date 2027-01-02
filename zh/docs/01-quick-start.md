[🏠 首页](../README.md) · [术语表：这些页面里的词，用大白话讲清楚 ▶](02-glossary.md)

# 🚀 快速开始：5 分钟内用上免费模型

选择与你想做的事匹配的路径。每条路径只需 2 到 4 步，命令都复制自官方文档。

```mermaid
flowchart LR
  S(["你想做什么？"]) --> A["💬 在浏览器里聊天<br/>路径 1"]
  S --> B["🧑‍💻 在终端里编程<br/>路径 2"]
  S --> C["🧩 在 VS Code 里编程<br/>路径 3"]
  S --> D["🔌 从脚本调用 API<br/>路径 4"]
  S --> E["🔒 一切留在我自己的电脑上<br/>路径 5"]
```

标记：🔒 完全本地，✅ 不用你的数据训练，🟡 除非你[关闭](02-glossary.md#可关闭opt-out)，否则会训练，❌ 会训练，不可关闭。[这些标记的含义](16-privacy.md)。

![本指南中使用的隐私标记](../images/privacy_marks.png)

> 📑 **本页内容：** [1. 在浏览器里聊天，无需安装](#1-在浏览器里聊天无需安装) · [2. 用 OpenCode 在终端编程](#2-用-opencode-在终端编程) · [3. 在 VS Code 里免费编程](#3-在-vs-code-里免费编程) · [4. 从脚本调用免费 API](#4-从脚本调用免费-api) · [5. 在自己的电脑上完全私密地运行模型](#5-在自己的电脑上完全私密地运行模型) · [故障排除（仅来自官方文档）](#故障排除仅来自官方文档)

## 1. 在浏览器里聊天，无需安装

**该选哪个？** 适合任何想现在就在浏览器里提问、不想注册账户、也不希望聊天内容被用来训练的人。

- <img src="../images/logos/duckduckgo.png" width="20" height="20" alt=""> **[Duck.ai](https://duck.ai)**（duck.ai）：✅ 不用于训练，无需账户
  1. 打开 [duck.ai](https://duck.ai) 直接开始输入。
     - 无需注册，无需登录。
  2. 从模型切换器中选一个模型。
     - 可选：GPT-6 Luna、GPT-5.4 mini、Claude Haiku 5.5、Mistral Small 4、gpt-oss-120b 或 Gemma 4 31B。
  3. 免费使用有每天的限额（[DuckDuckGo 的使用限额页面](https://duckduckgo.com/duckduckgo-help-pages/duckai/usage-limits)未给出具体数字）。
     - 要在本地清除聊天记录，使用应用内的 Fire Button（Duck.ai 自己的按钮，不是浏览器的那个）。
  - **隐私：** 默认已经关闭训练。[DuckDuckGo 的隐私帮助页面](https://duckduckgo.com/duckduckgo-help-pages/duckai/ai-chat-privacy)写明 "By default, Duck.ai does not record or store any of your chats"（默认情况下，Duck.ai 不会记录或存储你的任何聊天内容），模型提供商也同意 "Never use your Duck.ai conversations to train their models"（绝不使用你的 Duck.ai 对话来训练它们的模型），因此没有需要手动切换的开关。

- <img src="../images/logos/google.png" width="20" height="20" alt=""> **[Gemini app](https://gemini.google.com)**（gemini.google.com）：🟡 除非关闭，否则会训练，需要 Google 账户
  1. 打开 [gemini.google.com](https://gemini.google.com)，用 Google 账户登录。
  2. 使用 Auto 模式。
     - 免费版没有手动模型选择器：Auto 会为每个提示词选择 Gemini Helium 或一个快速的轻量模型（[Google 的模型帮助页面](https://support.google.com/gemini/answer/18648722)）。
  3. 要[关闭训练](02-glossary.md#可关闭opt-out)：Settings（设置）> Gemini History > 关闭 History（或 "Turn off and delete history"，即关闭并删除历史记录）。
     - 即使关闭了历史记录，Google 仍会保留聊天记录约 2 个月，经人工审核的聊天记录最长保留 3 年。

## 2. 用 OpenCode 在终端编程

**该选哪个？** 适合想在终端里使用编程智能体、又不想注册账户的开发者，只要坚持使用标记为免费的模型即可。

1. 安装。
   - macOS 和 Linux：`curl -fsSL https://opencode.ai/v2/install | bash`
   - Windows（PowerShell）：`winget install --id Anomaly.OpenCode --exact`，或 `npm install -g @opencode/cli`（需要 Node.js）。[OpenCode 文档](https://opencode.ai/docs/)说 `curl` 命令在 PowerShell 里无法使用，而且 WinGet 上的版本可能落后于最新版。
   - macOS 和 Linux 的其他方式：`brew install anomalyco/tap/opencode-v2` 或 `npm install -g @opencode/cli`。
2. 在项目目录里运行 `opencode`。
   - 使用免费模型[无需账户](https://opencode.ai/)。
   - 在公司或团队里使用？某项[策略可能会屏蔽](https://opencode.ai/docs/policies/)这个免登录的免费套餐。
3. 输入 `/models`，选一个标记为 "Free" 的模型（大多数以 Free 结尾）。
   - 优先选 ✅ 模型：[OpenCode 页面](05-opencode.md)列出了每个免费模型给你多少额度，以及是否会保留你的数据。

## 3. 在 VS Code 里免费编程

**该选哪个？** 适合已经在用 VS Code、想用 Copilot 免费套餐，或者想要一个无需绑卡、适用于 JetBrains IDE 的免费编程智能体的人。

- <img src="../images/logos/github.png" width="20" height="20" alt=""> **[GitHub Copilot Free](https://docs.github.com/en/copilot/get-started/plans)**
  1. 在 VS Code 标题栏中选择 **Sign In**（登录）。
     - 或点击状态栏里的 Copilot 图标，或在账户菜单中选 "Sign in to use GitHub Copilot"。
  2. 用 GitHub 账户登录。
     - 没有付费 Copilot 套餐的话，你会自动被加入 Copilot Free。
  3. GitHub 官方文档：Copilot Free "Limited to 2000 completions per month"（每月限 2000 次补全），外加每月用于聊天的 AI 额度。
  - **隐私**（🟡，可关闭）：自 4/24/26 起，除非你[关闭](02-glossary.md#可关闭opt-out)，否则 Copilot Free 的交互内容可能被用于训练 GitHub 的 AI 模型。
    - 关闭方法：点击右上角头像 > Copilot settings > 找到 "Allow GitHub to use my data for AI model training" > 设置为 Disabled。

- <img src="../images/logos/jetbrains.png" width="20" height="20" alt=""> **JetBrains Junie Lite**（适用于所有 JetBrains IDE）
  1. 安装 CLI。
     - macOS 和 Linux：`curl -fsSL https://junie.jetbrains.com/install.sh | bash`
     - Windows（PowerShell）：`powershell -NoProfile -Command "iex (irm 'https://junie.jetbrains.com/install.ps1')"`
     - 或在你的 JetBrains IDE 中打开 Air，Junie 已被默认选中。
  2. 如果安装的是 CLI，在项目文件夹里运行 `junie`；如果选择的是 Air，留在 IDE 里即可。两种方式都要用 JetBrains 账户登录，然后选择 **Junie Lite**。无需绑卡。
     - JetBrains 各页面对结束日期的说法不一致。[Junie Lite 文档](https://junie.jetbrains.com/docs/junie-lite.html)说它 "is a standing free tier, not a trial"（是长期的免费套餐，不是试用）。[主页](https://junie.jetbrains.com/)和[发布文章](https://junie.jetbrains.com/blog/junie-lite/)仍然写着该优惠有效期至 12/31/26。从 1/1/27 起，使用前请先查看这些页面。
     - 文档指出当前模型是 GPT-6 Luna，并说可能会变化。配额数字未公布。其他模型需要你自己的 API 密钥或付费额度。
  3. 给它一个任务，它会读代码、写计划、做改动并运行测试。
  - **隐私：** ✅ 默认不用于训练，但在非商业版 IDE 许可证下，数据共享默认是开启的，除非你[关闭它](17-privacy-settings.md)。

## 4. 从脚本调用免费 API

**该选哪个？** 适合自己写脚本或应用、想要一个兼容 OpenAI 的[`base_url`](02-glossary.md#基础-url) + [API 密钥](02-glossary.md#api-密钥)的开发者，可以选一处汇集多个免费模型（OpenRouter），也可以选 Google 的 Gemini 免费套餐（AI Studio，会训练你的数据）。

- <img src="../images/logos/openrouter.png" width="20" height="20" alt=""> **[OpenRouter](https://openrouter.ai/)**（`:free` 模型，标记因模型而异，在意训练与否就选 ✅ 的那个）
  1. 登录后在 `openrouter.ai/keys` 创建一个密钥。
     - 在终端里保存它：`export OPENROUTER_API_KEY="your-key"`
     - 下面的命令适用于 Bash。在 Windows 上，请使用 WSL 或 Git Bash。
  2. 按 OpenRouter 自己的认证文档，以 Bearer token 形式发送（"Send one credential per request in the Authorization header as `Bearer <credential>`"，即每个请求在 Authorization 请求头中发送一个凭据）。
```bash
curl https://openrouter.ai/api/v1/chat/completions \
  -H "Authorization: Bearer $OPENROUTER_API_KEY" -H "Content-Type: application/json" \
  -d '{"model": "google/gemma-4-31b-it:free", "messages": [{"role": "user", "content": "Hello"}]}'
```
  3. 默认：数据收集设置为 "allow"，因此免费模型可能会路由到可能训练数据的提供商。
     - 可在 openrouter.ai/settings/privacy 关闭，或在单次请求中添加 `"provider": {"data_collection": "deny"}`。

- <img src="../images/logos/google.png" width="20" height="20" alt=""> **[Google AI Studio](https://aistudio.google.com/)**（Gemini API 免费套餐，[如何获取 API 密钥](https://aistudio.google.com/docs/api-key)）：❌ 会训练，不可关闭
  1. 登录后在 `aistudio.google.com/apikey` 创建一个密钥（[方法](https://aistudio.google.com/docs/api-key)）。
     - 在终端里保存它：`export GEMINI_API_KEY="your-key"`
     - 下面的命令适用于 Bash。在 Windows 上，请使用 WSL 或 Git Bash。
  2. Google 官方的 [OpenAI 兼容文档](https://ai.google.dev/gemini-api/docs/openai)给出了这个调用。`gemini-helium` 在[免费套餐](https://ai.google.dev/gemini-api/docs/pricing)中列为免费：
```bash
curl "https://generativelanguage.googleapis.com/v1beta/openai/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $GEMINI_API_KEY" \
  -d '{"model": "gemini-helium", "messages": [{"role": "user", "content": "Explain to me how AI works"}]}'
```
  3. 免费套餐没有关闭开关；把你发送的任何内容都当作可被用于训练来对待。
  4. **更喜欢 Python，或者在 Windows 上没有 WSL？** 以下步骤适用于 Windows、macOS 和 Linux。
     - 创建一个[虚拟环境（virtual environment）](https://packaging.python.org/en/latest/guides/installing-using-pip-and-virtual-environments/)（存放这个项目所用软件包的专属文件夹）。
     - macOS 和 Linux：`python3 -m venv .venv`，然后 `source .venv/bin/activate`
     - Windows（PowerShell）：`py -m venv .venv`，然后 `.venv\Scripts\Activate.ps1`。如果 PowerShell 阻止运行该脚本，请看 [Python 的 venv 文档](https://docs.python.org/3/library/venv.html)中关于执行策略（execution policy）的说明。
     - 安装 [OpenAI 库](https://github.com/openai/openai-python)：`pip install openai`
     - 把下面这段来自 Google 的[示例](https://ai.google.dev/gemini-api/docs/openai)保存为 `hello.py`。把 `GEMINI_API_KEY` 换成你的密钥，并且不要分享这个文件。运行 `python hello.py`。
```python
from openai import OpenAI

client = OpenAI(
    api_key="GEMINI_API_KEY",
    base_url="https://generativelanguage.googleapis.com/v1beta/openai/"
)

response = client.chat.completions.create(
    model="gemini-helium",
    messages=[
        {"role": "system", "content": "You are a helpful assistant."},
        {"role": "user", "content": "Explain to me how AI works"}
    ]
)

print(response.choices[0].message)
```

## 5. 在自己的电脑上完全私密地运行模型

**该选哪个？** 适合有机密数据的人，或者只是想要一个无需账户、不依赖网络、没有[速率限制（rate limit）](02-glossary.md#速率限制rate-limit)的模型的人，代价是需要一台配置不错的机器。

- <img src="../images/logos/ollama.png" width="20" height="20" alt=""> **Ollama** 🔒
  1. 安装。
     - macOS：从 [ollama.com/download](https://ollama.com/download) 安装并打开应用。也可以运行 `brew install ollama`，再运行 `ollama serve` 并让它保持运行，然后在第二个终端标签页里做第 2 步。[Ollama 的下载页面](https://ollama.com/download/mac)还为 macOS 提供了 `curl -fsSL https://ollama.com/install.sh | sh`。
     - Linux：`curl -fsSL https://ollama.com/install.sh | sh`。
     - Windows（PowerShell）：`irm https://ollama.com/install.ps1 | iex`。
  2. 运行一个小模型：`ollama run gpt-oss:20b`。
  3. 内存建议，直接来自 Ollama 的 gpt-oss 模型页面：
     - 20B 模型 "as little as 16GB memory"（最低只需 16GB 内存）。
     - 更大的 120B 模型需要一块 80GB 显存的 GPU。
     - 选尺寸前先确认你有多少内存。

- <img src="../images/logos/lm-studio.png" width="20" height="20" alt=""> **[LM Studio](https://lmstudio.ai/download)** 🔒
  1. 从 [lmstudio.ai/download](https://lmstudio.ai/download) 下载 LM Studio。
  2. 打开 Discover 标签页（Mac 上 ⌘+2，Windows/Linux 上 Ctrl+2，来自 LM Studio 官方文档），搜索一个较小的模型，例如 Gemma 或 Qwen。
  3. 选择一个 4-bit [量化（quantization）](02-glossary.md#量化quantization)版本下载（"Choose a 4-bit option or higher if your machine is capable enough for running it"，即机器够强的话选 4-bit 或更高的选项）并加载它。
     - LM Studio 的文档没有为这一步公布具体的内存数字；可参考上面 Ollama 的 16GB gpt-oss-20b 数字，作为类似尺寸模型的粗略参考。

## 故障排除（仅来自官方文档）

- **Duck.ai：刚开始聊天就被阻止**
  - DuckDuckGo 的帮助页面：这可能是 "due to the way we anonymously enforce usage limits"（由于我们以匿名方式执行使用限制）导致的，在使用 VPN 或蜂窝网络时尤其容易发生。
  - 试试切换 VPN 地区，或从蜂窝网络切换到 WiFi。免费使用有每天的限额。
- **OpenRouter：429 / 触发速率限制**
  - OpenRouter 的速率限制文档显示，免费模型每个账户有限额：每分钟 20 次请求，每天 50 次请求。
  - 一旦购买了 $10 的额度，这个限额会提升到每天 1,000 次请求。
- **Groq：速率限制错误**
  - Groq 的速率限制文档：每个免费模型按组织设限，例如 gpt-oss-120b 为每分钟 10 次请求、每天 100 次请求。
  - 等待按分钟或按天的限额重置。
- **GitHub Copilot Free："completions limit reached"（已达到补全次数上限）**
  - GitHub 官方套餐页面：Copilot Free "Limited to 2000 completions per month"（每月限 2000 次补全）。
  - 下个月会重置，或者需要升级。
- **OpenCode / OpenRouter：某个免费模型消失了**
  - OpenCode 的 Console models 文档说明，每个免费模型都是 "for a limited time"（限时）免费。
  - 重新运行 `/models`（OpenCode）或重新查看模型列表（OpenRouter），获取当前有效的免费模型名称。

## 📚 来源

本节引用的每个公开页面，均已打开并核对：

1. <https://duck.ai>
2. <https://duckduckgo.com/duckduckgo-help-pages/duckai/usage-limits>
3. <https://duckduckgo.com/duckduckgo-help-pages/duckai/ai-chat-privacy>
4. <https://gemini.google.com>
5. <https://support.google.com/gemini/answer/18648722>
6. <https://opencode.ai/docs/>
7. <https://opencode.ai/>
8. <https://opencode.ai/docs/policies/>
9. <https://docs.github.com/en/copilot/get-started/plans>
10. <https://junie.jetbrains.com/docs/junie-lite.html>
11. <https://junie.jetbrains.com/>
12. <https://junie.jetbrains.com/blog/junie-lite/>
13. <https://openrouter.ai/>
14. <https://aistudio.google.com/>
15. <https://aistudio.google.com/docs/api-key>
16. <https://ai.google.dev/gemini-api/docs/openai>
17. <https://ai.google.dev/gemini-api/docs/pricing>
18. <https://packaging.python.org/en/latest/guides/installing-using-pip-and-virtual-environments/>
19. <https://docs.python.org/3/library/venv.html>
20. <https://github.com/openai/openai-python>
21. <https://ollama.com/download>
22. <https://ollama.com/download/mac>
23. <https://lmstudio.ai/download>

---

[🏠 首页](../README.md) · [术语表：这些页面里的词，用大白话讲清楚 ▶](02-glossary.md)

<sub>最后更新 1/2/27。仅限公开来源。</sub>
