[🏠 首页](../README.md) · [◀ 免费聊天应用](03-chat-apps.md) · [OpenCode 免费模型 ▶](05-opencode.md)

# 🧑‍💻 免费编程智能体和 IDE

今天就能免费使用的编程助手：终端智能体、IDE 扩展和完整的 AI 编辑器。每一行都标明免费额度、隐私标记，以及它的官方出处页面。

![Free coding tools at a glance: privacy and free amount per tool](../images/coding_tools.png)

> 📑 **本页内容：** [🏁 快速选择](#-快速选择) · [⚙️ 安装主要工具](#%EF%B8%8F-安装主要工具) · [📋 全部免费编程工具](#-全部免费编程工具)

## 🏁 快速选择

- 🖥️ **一个无需注册的终端智能体**
  - **[OpenCode](05-opencode.md)**：限时免费模型
- 🧩 **VS Code 内的免费帮助**
  - **[GitHub Copilot Free](https://docs.github.com/en/copilot/get-started/plans)** 🟡：每月 2,000 次补全
- 🧠 **JetBrains IDE 内的免费帮助**
  - **[Junie Lite](https://junie.jetbrains.com/)** ✅：免费套餐。它的[文档](https://junie.jetbrains.com/docs/junie-lite.html)说不会过期。它的[主页](https://junie.jetbrains.com/)在 1/2/27 仍显示结束日期为 12/31/26。非商业 IDE 许可证下，请先[关闭数据共享](17-privacy-settings.md)
- 🚀 **智能体 IDE 中最强的免费模型**
  - **[Google Antigravity](https://antigravity.google/pricing)** 🟡：$0 个人版，智能体配额每周刷新

## ⚙️ 安装主要工具

- <img src="../images/logos/google.png" width="20" height="20" alt=""> **[Google Antigravity](https://antigravity.google/docs)**
  1. 从 [antigravity.google](https://antigravity.google/download) 下载 macOS、Windows 或 Linux 版本。
     - 仅 CLI（macOS 和 Linux）：`curl -fsSL https://antigravity.google/cli/install.sh | bash`。Windows（PowerShell）：`irm https://antigravity.google/cli/install.ps1 | iex`
  2. 使用个人 Google 账号登录。
- <img src="../images/logos/github.png" width="20" height="20" alt=""> **[GitHub Copilot Free in VS Code](https://code.visualstudio.com/docs/setup/copilot)**
  1. 在 VS Code 中，点击标题栏的 **Sign In**，或点击状态栏中的 Copilot 图标。
  2. 使用 GitHub 登录。
     - 没有付费计划也会自动获得 Copilot Free。
- <img src="../images/logos/jetbrains.png" width="20" height="20" alt=""> **[Junie CLI](https://junie.jetbrains.com/docs/junie-cli.html)** ✅
  1. 安装。
     - macOS 和 Linux：`curl -fsSL https://junie.jetbrains.com/install.sh | bash`
     - Windows：`powershell -NoProfile -Command "iex (irm 'https://junie.jetbrains.com/install.ps1')"`
  2. 在项目文件夹中运行 `junie`，选择 **Continue with JetBrains account**（使用 JetBrains 账号继续）。
  3. 输入 `/model`，[选择 Junie Lite](https://junie.jetbrains.com/blog/junie-lite/) 这个免费模型。
     - 在 JetBrains IDE 中，请改用 [Air](https://junie.jetbrains.com/)：旧版 Junie 插件在 2026.3 版本中已停用，JetBrains 也已于 12/3/26 将它设为在 2026.2 版本中停止工作。
  4. 可选：[Junie Local](https://junie.jetbrains.com/docs/junie-local.html) 🔒 在你自己的电脑上运行模型，[免费](https://blog.jetbrains.com/junie/2026/10/junie-local-rtx-spark/)。
     - 需要约 21 GB 磁盘空间，外加 macOS 26+（M4 或更新芯片，48 GB RAM）或 Windows 11（NVIDIA RTX，Ampere 或更新架构，12 GB VRAM，驱动 581+，Visual C++ 运行库）。未列出 Linux 支持。
     - 已经装了 Junie CLI：输入 `/local`，然后选择模型。
     - 在 macOS 上全新安装：`curl -fsSL https://junie.jetbrains.com/install.sh | bash -s -- --local-model`
     - 在 Windows（PowerShell）上全新安装：`powershell -NoProfile -Command "[Environment]::SetEnvironmentVariable('JUNIE_LOCAL_MODEL', '1', 'Process'); iex (irm 'https://junie.jetbrains.com/install.ps1')"`
- **[Amazon Kiro](https://kiro.dev/docs/getting-started/installation/)**
  1. 从 [kiro.dev](https://kiro.dev/) 下载并安装 Kiro。
  2. 使用 Google、GitHub 或 AWS Builder ID 登录。
     - 免费方案每月提供 50 个额度。
     - 在找 Amazon Q Developer？[新的免费注册已于 5/15/26 关闭](https://aws.amazon.com/blogs/devops/amazon-q-developer-end-of-support-announcement/)。AWS 建议用户改用 Kiro。
- **[Kilo Code](https://kilo.ai/docs/getting-started/using-kilo-for-free)**
  1. 在 VS Code 扩展中搜索 "Kilo Code"，选择 **Install Pre-Release Version**。
     - CLI：`npm install -g @kilocode/cli`
  2. 选择 **Auto Free**，或在模型列表中搜索 "free"。
     - ❌ Auto Free 可能会路由到会记录提示词的提供商。
- **[Mistral Vibe CLI](https://docs.mistral.ai/vibe/code/cli/install-setup)** 🟡
  1. 安装。
     - macOS 和 Linux：`curl -LsSf https://mistral.ai/vibe/install.sh | bash`
     - Windows（PowerShell；主要支持的平台是 macOS 和 Linux）：`powershell -ExecutionPolicy ByPass -c "irm https://astral.sh/uv/install.ps1 | iex"`，然后运行 `uv tool install --python 3.14 mistral-vibe`
  2. 在项目文件夹中运行 `vibe` 并登录。
     - 🟡 在隐私设置中[关闭训练](https://help.mistral.ai/en/articles/455207-can-i-opt-out-of-my-input-or-output-data-being-used-for-training)。
- **[Qoder CLI](https://docs.qoder.com/cli/installation)** ❔
  1. 安装。
     - macOS 和 Linux：`curl -fsSL https://qoder.com/install | bash`
     - Windows（PowerShell）：`irm https://qoder.com/install.ps1 | iex`。目前不支持 Arm 版 Windows。
  2. 在项目文件夹中运行 `qoder`，按提示完成登录。

## 📋 全部免费编程工具

- **顺序：** 隐私保护程度从高到低。
- **标记：** ✅ 不训练，🟡 可关闭（默认训练），❌ 训练，❔ 未说明，🔒 本地
  - ➖ 工具本身不发送任何内容：由你选择的提供商决定（[详情](16-privacy.md)）

**本列表共 16 个：**

- ✅❌ [OpenCode Console](#-opencode-console-)：由 OpenCode 提供，因模型而异
- ✅ [Junie](#-junie-)：由 JetBrains 提供
- ✅ [JetBrains AI（AI Assistant），AI 免费套餐](#-jetbrains-aiai-assistantai-免费套餐-)：由 JetBrains 提供
- 🟡 [GitHub Copilot Free](#-github-copilot-free-)：由 GitHub 提供
- 🟡 [Google Antigravity](#-google-antigravity-)：由 Google 提供
- 🟡 [Kiro](#-kiro-)：由 Amazon Kiro 提供
- 🟡 [Grok Build](#-grok-build-)：由 SpaceX SI（xAI）提供
- 🟡 [Codex](#-codex-)：由 OpenAI 提供
- 🟡 [Mistral Vibe](#-mistral-vibe-)：由 Mistral AI 提供
- ➖ [Aider CLI](#-aider-cli-)：由 Aider 提供
- ❔ [Junie Local](#-junie-local-)：由 JetBrains 提供
- ❔ [Qoder](#qoder-)：由 Qoder 提供
- ❌ [Kilo Code（VS Code/JetBrains/CLI），通过 Kilo Gateway 的"Auto Free"](#-kilo-codevs-codejetbrainscli通过-kilo-gateway-的auto-free-)：由 Kilo Code 提供
- ❌ [Windsurf / Devin](#-windsurf--devin-)：由 Windsurf（Cognition）提供
- ❌ [Freebuff](#freebuff-)：由 Freebuff 提供
- ❌ [Freepi CLI](#freepi-cli-)：由 Freepi 提供

### <img src="../images/logos/opencode.png" width="20" height="20" alt=""> [OpenCode Console](https://opencode.ai/console) ✅❌

<sub>由 [OpenCode](https://opencode.ai/) 提供</sub>

- 🎁 **免费：** 在 OpenCode 上限时免费（未公布请求上限）
  - 不同模型限制不同：参见[免费条款](https://opencode.ai/docs/console/models/)
- 🛡️ **隐私：** 因模型而异
  - ✅ 政策说明免费套餐数据不用于训练：DeepSeek V4.1 Flash 1214 Free、MiMo-V2.6-Flash Free、Hy4.1 flash Free、Muse Ember 1.1 Free、Jev 1.13 Free
  - ❌ 免费套餐数据可能被用于训练：Big Pickle、Crux-Alpha Free、Tidepool Alpha Free、Iceman Free、Flint 1.1 Free、Nemotron 3.5 Lightning Free、Nemotron 3.5 Super VL Free
- 🤖 **模型（12 个）：** [Big Pickle](https://opencode.ai/docs/console/models/)、Crux-Alpha Free、[DeepSeek V4.1 Flash 1214 Free](https://opencode.ai/docs/console/models/)、[MiMo-V2.6-Flash Free](https://opencode.ai/docs/console/models/)、[Hy4.1 flash Free](https://opencode.ai/docs/console/models/)、[Tidepool Alpha Free](https://opencode.ai/docs/console/models/)、[Iceman Free](https://opencode.ai/docs/console/models/)、[Flint 1.1 Free](https://opencode.ai/docs/console/models/) 以及另外 4 个
- 🧾 **需要：**
  - 使用 OpenCode 账号登录 OpenCode（`/connect`，选择 OpenCode），无需绑卡
  - 未登录时，OpenCode 提供商及其免费模型不会出现
- 📎 **来源：** [免费条款](https://opencode.ai/docs/console/models/)

### <img src="../images/logos/jetbrains.png" width="20" height="20" alt=""> [Junie](https://junie.jetbrains.com/) ✅

<sub>由 [JetBrains](https://www.jetbrains.com/) 提供 · 通过 Air、Junie CLI、GitHub/GitLab 接入 JetBrains IDE 的编程智能体</sub>

- 🎁 **免费：** 每个 JetBrains 账号都有 Junie Lite 免费模型套餐，无需信用卡。
  - JetBrains 各页面对结束日期说法不一：[文档](https://junie.jetbrains.com/docs/junie-lite.html)说它不是试用，不会过期；但在 1/1/27，[主页](https://junie.jetbrains.com/)仍说该优惠有效期至 12/31/26，而这个日期已经过了。
  - 模型可能不经通知就更换。
  - 其他模型需要你自己的密钥或付费 AI 额度。
- 🛡️ **隐私：** ✅ 政策说明免费套餐数据不用于训练
- 🤖 **模型：** Junie Lite（目前为 GPT-6 Luna）
- 🧾 **需要：** 账号（JetBrains 账号）；无需信用卡
- 📎 **来源：** [免费条款](https://junie.jetbrains.com/) · [隐私政策](https://www.jetbrains.com/legal/docs/terms/product_data_collection_faq/)

### <img src="../images/logos/jetbrains.png" width="20" height="20" alt=""> [JetBrains AI（AI Assistant），AI 免费套餐](https://www.jetbrains.com/help/ai-assistant/licensing-and-subscriptions.html) ✅

<sub>由 [JetBrains](https://www.jetbrains.com/) 提供</sub>

- 🎁 **免费：** AI Free 许可层：免费，每 30 天 3 个 AI 额度（1 个 AI 额度 = $1 USD），用于使用云端模型的 AI 功能。
  - 需要 IDE 2025.1 或更高版本；不支持 Android Studio 和 IntelliJ IDEA/PyCharm Community，也不适用于通过 License Server 授权或在服务覆盖地区以外使用。
- 🛡️ **隐私：** ✅ 政策说明免费套餐数据不用于训练
- 🤖 **模型：** [JetBrains AI 云端模型（AI Free 未指明具体名称）](https://www.jetbrains.com/help/ai-assistant/licensing-and-subscriptions.html)
- 🧾 **需要：** 账号（JetBrains 账号）以及支持的 JetBrains IDE 2025.1 或更高版本
- 📎 **来源：** [免费条款](https://www.jetbrains.com/help/ai-assistant/licensing-and-subscriptions.html) · [隐私政策](https://www.jetbrains.com/legal/docs/terms/product_data_collection_faq/)

### <img src="../images/logos/github.png" width="20" height="20" alt=""> [GitHub Copilot Free](https://docs.github.com/en/copilot/get-started/plans) 🟡

<sub>由 [GitHub](https://github.com/) 提供</sub>

- 🎁 **免费：** 每月 2,000 次行内代码补全，外加一定额度的 GitHub AI Credits 用于 Chat 和智能体，仅限自动选择模型；Free 没有手动选模型的选项。
- 🛡️ **隐私：** 🟡 除非你关闭，否则用于训练
  - 数据保留：未说明具体时长；数据可能与 GitHub/Microsoft 关联公司共享，不与第三方 AI 提供商共享
- 🤖 **模型：** [自动模型选择池（GitHub 不允许 Free 用户自选模型）](https://docs.github.com/en/copilot/get-started/plans)
- 🧾 **需要：** 账号（GitHub 账号；仅限未通过组织或企业获得 Copilot 权限的个人）
- 📎 **来源：** [免费条款](https://docs.github.com/en/copilot/get-started/plans) · [隐私政策](https://github.blog/news-insights/company-news/updates-to-github-copilot-interaction-data-usage-policy/)

### <img src="../images/logos/google.png" width="20" height="20" alt=""> [Google Antigravity](https://antigravity.google/) 🟡

<sub>由 [Google](https://www.google.com/) 提供 · IDE/CLI</sub>

- 🎁 **免费：** 免费（[$0/month](https://antigravity.google/pricing)，即每月 $0，个人 Google 账号）：每周刷新的智能体配额（未公布具体数字）、Gemini Helium 和 Gemini Hydrogen 模型，在独立版 Antigravity IDE、Antigravity 应用、Mobile、CLI、IDE 扩展和 Python SDK 中可无限使用 Tab 补全，还有并行后台智能体、Remote Agents 和定时任务。
  - 限额主要取决于可用算力。
- 🛡️ **隐私：** 🟡 除非你关闭，否则用于训练
  - 数据保留：保留至你申请删除为止；部分第三方模型（例如 Anthropic Fable 5 和 5.1）带有 30 天的提供商安全保留期
- 🤖 **模型：** Gemini Helium 和 Gemini Hydrogen（免费版）；付费套餐可用 Gemini Neon/Carbon
- 🧾 **需要：** 账号（个人 Google 账号）
- 📎 **来源：** [免费条款](https://antigravity.google/docs/plans) · [隐私政策](https://antigravity.google/terms)

### <img src="../images/logos/aws.png" width="20" height="20" alt=""> [Kiro](https://kiro.dev/) 🟡

<sub>由 [Amazon Kiro](https://kiro.dev/) 提供</sub>

- 🎁 **免费：** Kiro Free：每月 $0，每月 50 个额度，可使用开放权重（open weights）模型、Claude Sonnet 4.5 和 Claude Haiku 4.5，有限额；在 Kiro Enterprise 或 AWS GovCloud（US）地区不可用。
- 🛡️ **隐私：** 🟡 除非你关闭，否则用于训练
  - 数据保留：免费套餐输入内容即使在你关闭训练后，也可能为检测滥用保留最多 60 天。
- 🤖 **模型：** 开放权重模型、Claude Sonnet 4.5 和 Claude Haiku 4.5
- 🧾 **需要：** 账号
- 📎 **来源：** [免费条款](https://kiro.dev/pricing/) · [隐私政策](https://kiro.dev/docs/privacy-and-security/data-protection/)

### <img src="../images/logos/xai.png" width="20" height="20" alt=""> [Grok Build](https://cursor.com) 🟡

<sub>由 [SpaceX SI（xAI）](https://spacexsi.com) 提供 · 原名 Cursor</sub>

- 🎁 **免费：** 免费方案：每月 $0，AI 使用量有限，Chat 请求有限，Grok Build 智能体请求有限。
- 🛡️ **隐私：** 🟡 除非你关闭，否则用于训练
  - 数据保留：已删除的对话和 Private Chat（私密聊天）会在 30 天内移除，除非已去标识化或假名化并与账号脱钩，或因安全、保障或法律原因被保留。
- 🤖 **模型：** [Grok（未说明免费套餐具体模型版本）](https://docs.grok.com/build/agents-window/models-and-pricing)
- 🧾 **需要：** 账号；Free 未说明是否需要信用卡
- 📎 **来源：** [免费条款](https://grok.com/pricing) · [隐私政策](https://spacexsi.com/legal/faq)

### <img src="../images/logos/openai.png" width="20" height="20" alt=""> [Codex](https://openai.com/codex) 🟡

<sub>由 [OpenAI](https://openai.com) 提供</sub>

- 🎁 **免费：** ChatGPT Free（每月 $0）包含有限的 Codex：在 Codex 桌面应用中以标准速度使用 GPT-6 Luna，视逐步推出情况而定。
  - Web、CLI、IDE 扩展和 iOS 访问需要 Plus（每月 $20）起。
- 🛡️ **隐私：** 🟡 除非你关闭，否则用于训练
- 🤖 **模型：** [GPT-6 Luna](https://learn.chatgpt.com/docs/pricing)
- 🧾 **需要：** 账号（免费 ChatGPT 账号）；Codex 桌面应用
- 📎 **来源：** [免费条款](https://learn.chatgpt.com/docs/pricing) · [隐私政策](https://openai.com/policies/how-your-data-is-used-to-improve-model-performance/)

### <img src="../images/logos/mistral.png" width="20" height="20" alt=""> [Mistral Vibe](https://docs.mistral.ai/vibe/code/cli) 🟡

<sub>由 [Mistral AI](https://mistral.ai/) 提供</sub>

- 🎁 **免费：** [Free mode](https://docs.mistral.ai/admin/billing-usage/subscriptions)（免费模式，新账号默认）：编程会话和消息数量有限，只含每月附带的 Vibe 用量，未公布具体数字。
  - [CLI](https://docs.mistral.ai/vibe/code/cli/install-setup) 也可以使用本地模型，或任何兼容 OpenAI 的提供商的 API 密钥。
- 🛡️ **隐私：** 🟡 除非你关闭，否则用于训练
- 🤖 **模型：** Mistral 托管的模型（未说明免费方案可用哪些）
- 🧾 **需要：** 使用 Mistral 托管的模型需要 Mistral 账号；未说明是否需要信用卡
- 📎 **来源：** [免费条款](https://mistral.ai/pricing) · [隐私政策](https://help.mistral.ai/en/articles/455207-can-i-opt-out-of-my-input-or-output-data-being-used-for-training)

### <img src="../images/logos/aider.png" width="20" height="20" alt=""> [Aider CLI](https://aider.chat) ➖

<sub>由 [Aider](https://aider.chat) 提供</sub>

- 🎁 **免费：** Aider 文档记录了 OpenRouter 的免费模型（"OpenRouter offers free access to many models, with limitations on daily usage"，即 OpenRouter 免费提供许多模型，但每日用量有限）；同一页面仍将 Google 的 Gemini 2.5 Pro Exp 列在 Free models（免费模型）之下，并说明它和 aider 配合效果很好。
- 🛡️ **隐私：** ➖ 不适用
  - 数据保留：由你配置的提供商决定
- 🤖 **模型：** [OpenRouter 免费模型（多种）](https://aider.chat/docs/llms.html)
- 🧾 **需要：** API 密钥（所选提供商的免费 API 密钥）
- 📎 **来源：** [免费条款](https://aider.chat/docs/llms.html)

### <img src="../images/logos/jetbrains.png" width="20" height="20" alt=""> Junie Local ❔

<sub>由 [JetBrains](https://www.jetbrains.com/) 提供 · Junie CLI 搭配在你自己电脑上运行的模型</sub>

- 🎁 **免费：** 免费：无需注册、订阅、额度或信用卡，也没有配额限制。
  - 需要以下环境之一：macOS 26 或更高版本（Apple Silicon M4 或更新芯片，48 GB 或以上 RAM），或 Windows 11（NVIDIA RTX GPU，Ampere 或更新架构，12 GB 或以上 VRAM）；另需约 21 GB 可用磁盘空间（[系统要求](https://junie.jetbrains.com/docs/junie-local.html)）。
  - 未列出 Linux 支持。
- 🛡️ **隐私：** ❔ 公开政策未说明
  - 数据保留：不适用（本地）
- 🤖 **模型：** Qwen3.6-27B、Qwen3.8-3.6-27B-blend
- 🧾 **需要：** 受支持的 Mac 或 Windows 电脑；Junie CLI；无需账号或信用卡
- 📎 **来源：** [免费条款](https://blog.jetbrains.com/junie/2026/10/junie-local-rtx-spark/)

### Qoder ❔

<sub>由 Qoder 提供</sub>

- 🎁 **免费：** [免费方案](https://docs.qoder.com/account/pricing)：基础模型，消息数量有限，代码补全和下一步编辑（next edits）次数有限，也可以使用你自己的 API 密钥。
  - 有每日和每月限额（具体数字未公布）。
  - 符合条件的新用户可获得一次性的 2 周 Pro 试用，含 300 个额度。[桌面应用](https://qoder.com/download)支持 Windows 10+、macOS 12+ 和 Linux。[CLI](https://docs.qoder.com/cli/installation)：macOS 和 Linux `curl -fsSL https://qoder.com/install / bash`
  - Windows（PowerShell，不支持 Arm 电脑）`irm https://qoder.com/install.ps1 / iex`。
- 🛡️ **隐私：** ❔ 公开政策未说明
  - 数据保留：用于研发的内容：最长保留五年，经去标识化处理
- 🤖 **模型：** 基础模型（未指明具体名称）
- 🧾 **需要：** Qoder 账号；未说明是否需要信用卡
- 📎 **来源：** [免费条款](https://docs.qoder.com/account/pricing) · [隐私政策](https://qoder.com/privacy-policy)

### <img src="../images/logos/kilo-code.png" width="20" height="20" alt=""> [Kilo Code（VS Code/JetBrains/CLI），通过 Kilo Gateway 的"Auto Free"](https://kilo.ai/docs/getting-started/using-kilo-for-free) ❌

<sub>由 [Kilo Code](https://kilo.ai/) 提供</sub>

- 🎁 **免费：** 每月 $0，无需托管额度；"Auto Free" 会在有免费模型可用时，通过 Kilo Gateway 路由到免费模型，同时也支持 BYOK 和本地（Ollama）选项。
- 🛡️ **隐私：** ❌ 免费套餐数据可能被用于训练
- 🤖 **模型：** [Auto Free（从 Kilo Gateway 的免费模型池中挑选；轮换）](https://kilo.ai/pricing)
- 🧾 **需要：** 无（允许匿名使用，每个 IP 每小时 200 次请求）；免费的 kilo.ai 账号可取消该上限
- 📎 **来源：** [免费条款](https://kilo.ai/pricing) · [隐私政策 1](https://kilo.ai/docs/code-with-ai/agents/auto-model) · [隐私政策 2](https://kilo.ai/docs/gateway/models-and-providers)

### <img src="../images/logos/windsurf.png" width="20" height="20" alt=""> [Windsurf / Devin](https://devin.ai/desktop) ❌

<sub>由 [Windsurf（Cognition）](https://cognition.ai) 提供</sub>

- 🎁 **免费：** 免费方案：$0，配合智能体编程的小额配额，模型可用范围有限，无限行内编辑，无限 Tab 补全，以及慢速的 Free SWE 模型。
  - 限时优惠，须在 1/3/27 前领取：[Free with ChatGPT](https://docs.devin.ai/admin/billing/chatgpt) 赠送 $200 的 Devin Cloud 额度（有效 30 天）和 Devin Bots，无需绑卡；需要付费 ChatGPT 套餐（Go、Plus、Pro 或 Business）并连接 GitHub 账号。
- 🛡️ **隐私：** ❌ 免费套餐数据可能被用于训练
  - 数据保留：通过 Devin 处理的数据会在客户关系存续期间保留。
- 🤖 **模型：** [Free SWE 模型（Free 上为慢速）；其他情况下模型可用范围有限](https://devin.ai/pricing)
- 🧾 **需要：** 账号；未说明是否需要信用卡
- 📎 **来源：** [免费条款](https://devin.ai/pricing) · [隐私政策](https://docs.devin.ai/admin/security)

### Freebuff ❌

<sub>由 Freebuff 提供</sub>

- 🎁 **免费：** 靠广告支撑的免费方案：每天补充 30 小时使用时长，相当于每天可用 DeepSeek V4.1 Flash 15 小时，或它的 Fast 版本 10 小时，每个会话中消息数不限。
  - Freebuff 也自称无限使用，但以上是其方案页面给出的数字，适用于拥有完整访问权限的账号。
  - 任意终端：`npm install -g freebuff`，然后在项目文件夹中运行 `freebuff`；Windows 上请[先安装 Node.js 和 Git for Windows](https://github.com/CodebuffAI/freebuff/blob/main/WINDOWS.md)。
  - [桌面应用](https://github.com/CodebuffAI/freebuff)支持 Windows、macOS 和 Linux。
- 🛡️ **隐私：** ❌ 免费套餐数据可能被用于训练
  - 数据保留：为 AI 训练收集的数据可能会被保留，并且可能无法删除
- 🤖 **模型：** DeepSeek V4.1 Flash（模型选择器中还列有更多免费模型）
- 🧾 **需要：** Freebuff 账号；无需订阅、信用卡或 API 密钥
- 📎 **来源：** [免费条款](https://freebuff.com/plans) · [隐私政策](https://freebuff.com/privacy-policy)

### Freepi CLI ❌

<sub>由 Freepi 提供</sub>

- 🎁 **免费：** 登录的 CLI 和桌面版用户可[限时](https://freepi.ai/docs/models-and-limits)无限免费使用 Particle-1（未公布结束日期），费用由终端广告支撑。
  - DeepSeek V4.1 Flash 和 GLM 5.3 Flash 也免费，但会[占用你的每日配额](https://freepi.ai/docs/models-and-limits)（额度未公布），并且可能繁忙。
  - 运行 `/usage` 查看剩余额度，运行 `/model` 切换模型。
  - 这个 CLI [可在 Windows、macOS 和 Linux 上运行](https://freepi.ai/pricing)，需要 Node.js 22.15 或更高版本：`npx -y free-pi-cli@latest`。
- 🛡️ **隐私：** ❌ 免费套餐数据可能被用于训练
  - 数据保留：会话记录可能被无限期保留
- 🤖 **模型：** Particle-1、DeepSeek V4.1 Flash、GLM 5.3 Flash
- 🧾 **需要：** GitHub、Google 或邮箱账号；无需信用卡
- 📎 **来源：** [免费条款](https://freepi.ai/cli) · [隐私政策](https://freepi.ai/privacy)

## 📚 来源

本节引用的每个公开页面，均已打开并核对：

1. <https://docs.github.com/en/copilot/get-started/plans>
2. <https://junie.jetbrains.com/>
3. <https://junie.jetbrains.com/docs/junie-lite.html>
4. <https://antigravity.google/pricing>
5. <https://antigravity.google/docs>
6. <https://antigravity.google/download>
7. <https://code.visualstudio.com/docs/setup/copilot>
8. <https://junie.jetbrains.com/docs/junie-cli.html>
9. <https://junie.jetbrains.com/blog/junie-lite/>
10. <https://junie.jetbrains.com/docs/junie-local.html>
11. <https://blog.jetbrains.com/junie/2026/10/junie-local-rtx-spark/>
12. <https://kiro.dev/docs/getting-started/installation/>
13. <https://kiro.dev/>
14. <https://aws.amazon.com/blogs/devops/amazon-q-developer-end-of-support-announcement/>
15. <https://kilo.ai/docs/getting-started/using-kilo-for-free>
16. <https://docs.mistral.ai/vibe/code/cli/install-setup>
17. <https://help.mistral.ai/en/articles/455207-can-i-opt-out-of-my-input-or-output-data-being-used-for-training>
18. <https://docs.qoder.com/cli/installation>
19. <https://opencode.ai/console>
20. <https://opencode.ai/>
21. <https://opencode.ai/docs/console/models/>
22. <https://www.jetbrains.com/>
23. <https://www.jetbrains.com/legal/docs/terms/product_data_collection_faq/>
24. <https://www.jetbrains.com/help/ai-assistant/licensing-and-subscriptions.html>
25. <https://github.com/>
26. <https://github.blog/news-insights/company-news/updates-to-github-copilot-interaction-data-usage-policy/>
27. <https://antigravity.google/>
28. <https://www.google.com/>
29. <https://antigravity.google/docs/plans>
30. <https://antigravity.google/terms>
31. <https://kiro.dev/pricing/>
32. <https://kiro.dev/docs/privacy-and-security/data-protection/>
33. <https://cursor.com>
34. <https://spacexsi.com>
35. <https://docs.grok.com/build/agents-window/models-and-pricing>
36. <https://grok.com/pricing>
37. <https://spacexsi.com/legal/faq>
38. <https://openai.com/codex>
39. <https://openai.com>
40. <https://learn.chatgpt.com/docs/pricing>
41. <https://openai.com/policies/how-your-data-is-used-to-improve-model-performance/>
42. <https://docs.mistral.ai/vibe/code/cli>
43. <https://mistral.ai/>
44. <https://docs.mistral.ai/admin/billing-usage/subscriptions>
45. <https://mistral.ai/pricing>
46. <https://aider.chat>
47. <https://aider.chat/docs/llms.html>
48. <https://docs.qoder.com/account/pricing>
49. <https://qoder.com/download>
50. <https://qoder.com/privacy-policy>
51. <https://kilo.ai/>
52. <https://kilo.ai/pricing>
53. <https://kilo.ai/docs/code-with-ai/agents/auto-model>
54. <https://kilo.ai/docs/gateway/models-and-providers>
55. <https://devin.ai/desktop>
56. <https://cognition.ai>
57. <https://docs.devin.ai/admin/billing/chatgpt>
58. <https://devin.ai/pricing>
59. <https://docs.devin.ai/admin/security>
60. <https://github.com/CodebuffAI/freebuff/blob/main/WINDOWS.md>
61. <https://github.com/CodebuffAI/freebuff>
62. <https://freebuff.com/plans>
63. <https://freebuff.com/privacy-policy>
64. <https://freepi.ai/docs/models-and-limits>
65. <https://freepi.ai/pricing>
66. <https://freepi.ai/cli>
67. <https://freepi.ai/privacy>

---

[🏠 首页](../README.md) · [◀ 免费聊天应用](03-chat-apps.md) · [OpenCode 免费模型 ▶](05-opencode.md)

<sub>最后更新 1/2/27。仅限公开来源。</sub>
