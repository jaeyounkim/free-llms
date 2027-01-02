# 更新日志

本站面向读者的内容更新，按日期从新到旧排列。

## 1/2/27

### 新增
- [💬 免费聊天应用](docs/03-chat-apps.md)：新增 Muse，Meta 的个人智能体应用（大多数需求可免费使用，年满 18 岁，在美国、欧盟、英国、加拿大、印度和其他一些国家可用；用你的数据训练，除非你在 Muse 设置中关闭）
- [💬 免费聊天应用](docs/03-chat-apps.md)：ChatGPT Free：新增 Live 1.2 语音聊天（免费方案仅支持音频）
- [💬 免费聊天应用](docs/03-chat-apps.md)：ChatGPT Free：新增定时任务（最多 3 个处于启用状态，每个每天最多运行一次）
- [💬 免费聊天应用](docs/03-chat-apps.md)：Gemini 应用：新增 Android 和 iOS 上 Gemini Live 中的免费后台任务（年满 18 岁；在 EEA、英国、瑞士和尼日利亚不可用）
- [OpenCode 免费模型](docs/05-opencode.md)：新增 OpenCode 出现 "Free usage limit reached"（免费用量已达上限）提示时的帮助：免费消息有每日上限（数字未公布），并且免费模型需要 OpenCode v2
- [OpenCode 免费模型](docs/05-opencode.md)：新增从 OpenCode v1 升级到 v2 的方法：检查你的版本，手动下载 v2 桌面应用，先卸载 v1 的 npm 软件包，在 Windows 上不要使用 Chocolatey 或 Scoop
- [OpenCode 免费模型](docs/05-opencode.md)：新增说明，OpenCode 的 `curl` 安装命令在 Windows 上要在 Git Bash 中运行，另有适用于 macOS、Windows 和 Linux 的桌面应用
- [🧑‍💻 免费编程智能体和 IDE](docs/04-coding-tools.md)：新增在 macOS、Linux 和 Windows 上安装 Qoder CLI 的步骤（目前不支持 Arm 版 Windows）
- [🧰 在你的工具里使用本地模型](docs/14-local-tools.md)：新增如何搭配 LM Studio 使用 Claude Code，附 macOS、Linux 和 Windows PowerShell 的命令
- [🧰 在你的工具里使用本地模型](docs/14-local-tools.md)：在 macOS 和 Linux 命令旁，新增在 Windows 上为 Aider 设置 Ollama API 密钥的命令
- [🧰 在你的工具里使用本地模型](docs/14-local-tools.md)：新增 Open WebUI Desktop，一款适用于 Windows、macOS 和 Linux 的免费安装版应用，不需要 Docker
- [🧰 在你的工具里使用本地模型](docs/14-local-tools.md)：新增将 LM Studio、llama.cpp 或 vLLM 连接到 Open WebUI 的步骤
- [🏆 免费模型到底有多强？](docs/18-rankings.md)：在排名数据中新增 Xing4.1-Flash（Artificial Analysis 智能指数 33）
- [🚫 查过了，不是免费的](docs/19-not-free.md)：将 Amp 加入非免费列表：Amp Free（每天 $10 的免费用量）自 2/10/26 起停止接受新注册，$0 的 Hobby 方案需要你自己的订阅、API 密钥或付费购买的 Amp 额度
- [🚫 查过了，不是免费的](docs/19-not-free.md)：将 Replit Starter 方案加入非免费列表：自 2026 年 11 月起不再向新的构建者开放；符合条件的新用户可以通过 3 天免费试用体验 Replit Core
- [🚫 查过了，不是免费的](docs/19-not-free.md)：新增 Together AI 的账单页面，作为其首次购买额度最低 $15 这一信息的来源

### 变更
- [💬 免费聊天应用](docs/03-chat-apps.md)：ChatGPT Free：注明 OpenAI 自家页面对免费模型的说法不一致（GPT-6 Luna 或 GPT-5.6 Luna）
- [💬 免费聊天应用](docs/03-chat-apps.md)：ChatGPT Free：注明对 Intel Mac 上桌面应用的官方支持将于 1/15/27 结束（已安装的版本不会被停用）
- [OpenCode 免费模型](docs/05-opencode.md)：替换了 OpenCode "未说明"的隐私备注：不在 OpenCode 例外列表中的模型，适用其零保留、不训练的默认政策
- [🧑‍💻 免费编程智能体和 IDE](docs/04-coding-tools.md)：更新了快速推荐中 Junie Lite 结束日期的说明：1/2/27 时 JetBrains 的主页仍在显示 12/31/26，而其文档称免费套餐不会过期
- [🔧 隐私设置：关闭训练](docs/17-privacy-settings.md)：Claude Free：明确了因违反 Usage Policy（使用政策）而被标记的聊天保留多久（输入和输出最长 2 年，安全分类分数最长 7 年）
- [🔧 隐私设置：关闭训练](docs/17-privacy-settings.md)：OpenCode Zen：注明 DeepSeek V4.1 Flash 1214 Free 和 Hy4.1 flash Free 被列为零保留、不训练
- [🔧 隐私设置：关闭训练](docs/17-privacy-settings.md)：ChatGPT Free：更新了 iOS 和 Android 上的关闭步骤：如果看到 Home（首页）标签页，就从那里开始

## 1/1/27

### 新增
- [🆓 免费 LLM 模型](README.md)：新增一个链接，指向关闭 Junie Lite 数据共享的步骤。使用非商业版 JetBrains IDE 许可证时，数据共享默认开启
- [🧑‍💻 免费编程智能体和 IDE](docs/04-coding-tools.md)：新增 JetBrains 的 Junie Local（免费，在你自己的电脑上运行 Qwen3.6-27B 或 Qwen3.8-3.6-27B-blend；需要 M4 或更新芯片、48 GB RAM、macOS 26 或更高版本，或者配有 12 GB VRAM 的 NVIDIA RTX GPU 的 Windows 11），附 macOS 和 Windows 的安装步骤；未列出对 Linux 的支持
- [🧑‍💻 免费编程智能体和 IDE](docs/04-coding-tools.md)：在 OpenCode 上新增 Crux-Alpha Free（限时免费，不需要账号；你的数据可能用于训练；在美国不可用）
- [🧑‍💻 免费编程智能体和 IDE](docs/04-coding-tools.md)：在隐私标记列表中新增 🔒 本地标记
- [🧰 在你的工具里使用本地模型](docs/14-local-tools.md)：在本地工具指南中新增 LM Studio 的 LM Link：在笔记本电脑、iPhone 或 iPad 上使用另一台性能更强的电脑上的模型。预览期间最多 5 台设备免费（访问权限分批开放，需要登录），附 Windows、macOS 和 Linux 的设置步骤。
- [🔧 隐私设置：关闭训练](docs/17-privacy-settings.md)：在"不希望数据被保留或使用时应避开的 OpenCode 模型"中新增 Crux-Alpha Free（仅供试用，在美国不可用）
- [🆓 免费 LLM 模型](README.md)：新增 Kimi K3.2 Flash 的链接，指向 Kimi 的每周产品更新
- [💳 在 Claude Code、Codex 和 Copilot 中使用免费模型](docs/09-with-paid-tools.md)：新增说明，Anthropic 不支持通过任何网关（例如 OpenRouter）在 Claude Code 中使用非 Claude 模型
- [💳 在 Claude Code、Codex 和 Copilot 中使用免费模型](docs/09-with-paid-tools.md)：新增提醒，VS Code 将在 2027 年 2 月移除旧的 Local 智能体框架（agent harness），并且在 Copilot 框架中使用你自己的模型仍属实验性功能，可能会改变或被移除
- [💳 在 Claude Code、Codex 和 Copilot 中使用免费模型](docs/09-with-paid-tools.md)：新增说明，OpenCode 的免费聊天模型只能在 OpenCode 内使用，不能从 Claude Code、Codex 或其他应用调用
- [🚫 查过了，不是免费的](docs/19-not-free.md)：将 Ollama 云端模型加入非免费列表（按 token 计费，未列出免费云端额度；Pro 每月 $20，含 $60 使用额度；在自己的电脑上运行模型不需要订阅）

### 变更
- [🆓 免费 LLM 模型](README.md)：调整了推荐 Junie Lite 的场景：现在列在 JetBrains IDE 和终端下，不再列在 VS Code 下
- [🆓 免费 LLM 模型](README.md)：更新了 Junie Lite 结束日期的说明：1/1/27 时其主页仍写着优惠有效期至 12/31/26，而其文档称免费套餐不会过期
- [🧑‍💻 免费编程智能体和 IDE](docs/04-coding-tools.md)：更新 OpenCode 隐私说明：其 12 个免费模型中有 8 个不适用零保留、不训练的默认政策（原为 11 个中的 7 个）
- [🧑‍💻 免费编程智能体和 IDE](docs/04-coding-tools.md)：更新了 Junie Lite 结束日期的说明：到 1/1/27，12/31/26 这个日期已经过去，JetBrains 的主页仍在显示它，而其文档称免费套餐不会过期
- [🧑‍💻 免费编程智能体和 IDE](docs/04-coding-tools.md)：更新 Jules：它 12/31/26 的停运日期已过，免费优惠已经结束
- [🔧 隐私设置：关闭训练](docs/17-privacy-settings.md)：明确了 Gemini 应用的情况：关闭 History（历史记录）且不发送反馈时，Google 不会用你以后的聊天进行训练；临时聊天也不会用于训练
- [🔧 隐私设置：关闭训练](docs/17-privacy-settings.md)：明确了 Vercel AI Gateway 按单个请求设置的不训练选项：任何方案都可使用，不额外收费；不适用于使用你自己的提供商密钥的请求；如果没有符合要求的提供商，请求会失败
- [🔧 隐私设置：关闭训练](docs/17-privacy-settings.md)：明确了 Vercel 的全团队限制和零数据保留需要付费方案、购买的额度（免费额度不算）或有效的 Token Pass
- [🆓 免费 LLM 模型](README.md)：将 Claude Sonnet 和 Claude Haiku 的链接更新为 Anthropic 当前的定价页面地址
- [🆓 免费 LLM 模型](README.md)：将 Kimi API Platform 的链接更新为当前地址
- [🚫 查过了，不是免费的](docs/19-not-free.md)：更新 Google Jules：它此前公布的 12/31/26 停运日期已过，免费优惠已经结束
- [🚫 查过了，不是免费的](docs/19-not-free.md)：明确了 Fireworks AI 免费微调（fine-tuning）优惠的结束日期为 1/7/27

## 12/31/26

### 新增
- [🛡️ 隐私：能放心把我的数据交给它吗？](docs/16-privacy.md)：在 OpenCode Zen 的隐私详情中新增 Crux-Alpha Free：仅供试用，不要输入个人或机密数据，提示词可能被保留并用于改进模型，托管在美国和欧盟以外，在美国不可用
- [🔐 私有免费模型：免费且不训练你的数据](docs/07-private-models.md)：新增 OVHcloud AI Endpoints，它表示从不用你的数据训练：在它的 playground（在线试用页面）中不用 API 密钥时，每个模型每分钟 2 次请求；使用密钥时每分钟 400 次（密钥需要账号中已添加付款方式）
- [🔐 私有免费模型：免费且不训练你的数据](docs/07-private-models.md)：在 OVHcloud 上新增 Olala-v1.0-mini-7A1B（免费，支持聊天和工具调用，32K 上下文）
- [🔐 私有免费模型：免费且不训练你的数据](docs/07-private-models.md)：在 OVHcloud 上新增 Olala-v1.0-summarise（免费，用于摘要，62K 上下文）
- [🔐 私有免费模型：免费且不训练你的数据](docs/07-private-models.md)：在 OVHcloud 上新增 Olala-v1.0-translate（免费，用于翻译，8K 上下文）
- [OpenCode 免费模型](docs/05-opencode.md)：在 OpenCode 免费模型中新增 Crux-Alpha Free（限时免费，未公布限额，1,048,576 token 上下文）。它可能保留你的数据并用于训练，托管在美国和欧盟以外，在美国不可用
- [OpenCode 免费模型](docs/05-opencode.md)：新增 OpenCode 上 Big Pickle、DeepSeek V4.1 Flash 1214 Free 和 MiMo-V2.6-Flash Free 的上下文窗口（context window）：200,000 个 token，最多输出 32,000 个 token（MiMo 此前显示的是 Xiaomi 的通用数字 1M）
- [OpenCode 免费模型](docs/05-opencode.md)：新增以下模型的上下文窗口：Tidepool Alpha Free（1,048,576 token）、Iceman Free（262,144）、Flint 1.1 Free（262,144）、Muse Ember 1.1 Free（1,048,576）和 Jev 1.13 Free（64,000）
- [OpenCode 免费模型](docs/05-opencode.md)：新增说明 Flint 1.1 Free（带工具调用的编程）和 Muse Ember 1.1 Free（智能体工作）各自适合做什么
- [🔌 免费模型 API](docs/06-free-apis.md)：新增 Google AI Studio 的实时语音和视频模型 Gemini Live Duplex 1（免费套餐：同时 1 个会话，每分钟 5 次请求，每分钟 65,000 个 token，每天 5 次请求；免费使用的数据可能用于训练 Google 的模型）
- [🔌 免费模型 API](docs/06-free-apis.md)：新增 Cohere 的翻译模型 North Small Translate（免费试用密钥：每月 1,000 次调用，不可用于生产或商业用途；输入和输出可能被用于改进 Cohere 的模型）
- [🚀 快速开始：5 分钟内用上免费模型](docs/01-quick-start.md)：新增说明，工作单位或团队的政策可能会屏蔽 OpenCode 的未登录免费套餐
- [📖 术语表：这些页面里的词，用大白话讲清楚](docs/02-glossary.md)：新增术语"MoE（混合专家，mixture of experts）"：由许多专门部分组成的模型，每个 token 只运行其中一部分
- [📖 术语表：这些页面里的词，用大白话讲清楚](docs/02-glossary.md)：新增术语"零数据保留（Zero data retention，ZDR）"：提供商在回复后不存储你的提示词和回答，法律要求和滥用情况除外
- [📖 术语表：这些页面里的词，用大白话讲清楚](docs/02-glossary.md)：在"可关闭（默认训练）"中补充说明：即使关闭了 History（历史记录），Gemini Apps 仍会将新聊天保存约 2 个月
- [💳 在 Claude Code、Codex 和 Copilot 中使用免费模型](docs/09-with-paid-tools.md)：新增给 Intel Mac 用户的提示：OpenAI 将于 1/15/27 停止在这类 Mac 上对 Codex CLI、其 IDE 扩展和 ChatGPT 桌面应用的官方支持。已安装的版本不会被停用
- [💳 在 Claude Code、Codex 和 Copilot 中使用免费模型](docs/09-with-paid-tools.md)：新增说明，GitHub 为在 Copilot 中本地运行 MAI Code 1.1 Flash 和 Flint NVFP4 提供的 llama.cpp 下载步骤，针对的是 Windows Arm64 CUDA 版本

### 变更
- [🛡️ 隐私：能放心把我的数据交给它吗？](docs/16-privacy.md)：将 OpenCode Zen 中不适用零保留、不训练默认政策的免费模型数量从 11 个中的 7 个改为 12 个中的 8 个
- [OpenCode 免费模型](docs/05-opencode.md)：注明 OpenCode 的模型数据库将 Tidepool Alpha Free 标记为已弃用（deprecated），实时模型列表中仍然没有它
- [OpenCode 免费模型](docs/05-opencode.md)：注明 Nemotron 3.5 Super VL Free 目前在 OpenCode 上只支持文本，因为图片输入暂时停用
- [OpenCode 免费模型](docs/05-opencode.md)：将 Windows 上安装 OpenCode 的步骤改为在 PowerShell 中使用 WinGet，npm 作为备选
- [OpenCode 免费模型](docs/05-opencode.md)：修改了 OpenCode 的托管说明：模型托管在美国和欧盟，但有例外，不再是全部
- [🔌 免费模型 API](docs/06-free-apis.md)：更新 SambaNova：仍然不免费，其文档现在称每个账号都需要绑定付款方式并购买额度；原先不需要卡的免费套餐已不再列出
- [🚀 快速开始：5 分钟内用上免费模型](docs/01-quick-start.md)：更正了 OpenCode 快速开始：免费模型不需要账号，因此去掉了登录步骤
- [🚀 快速开始：5 分钟内用上免费模型](docs/01-quick-start.md)：将 Windows 上安装 OpenCode 的步骤改为在 PowerShell 中使用 WinGet 或 npm，并注明 `curl` 命令在 PowerShell 中无法使用，WinGet 的版本可能落后于最新版
- [🚫 查过了，不是免费的](docs/19-not-free.md)：修改了 Jules 停运说明：请在 12/31/26 前导出需要保留的内容，来源页面有导出步骤

## 12/30/26

### 新增
- [🚀 快速开始：5 分钟内用上免费模型](docs/01-quick-start.md)：补充了 Junie Lite 当前使用的模型（GPT-6 Luna，可能会变），并注明 JetBrains 没有公布额度数字
- [🚀 快速开始：5 分钟内用上免费模型](docs/01-quick-start.md)：新增在 Windows（PowerShell）、macOS 和 Linux 上用 Python 调用 Gemini API 免费套餐的步骤，Windows 用户因此不需要 WSL
- [💳 在 Claude Code、Codex 和 Copilot 中使用免费模型](docs/09-with-paid-tools.md)：新增如何在 GitHub Copilot 中在本地运行 MAI Code 1.1 Flash 和 Flint NVFP4（公开预览，仅限配 NVIDIA GPU 的 Windows，不消耗 GitHub AI Credits），并附内存和磁盘需求（MAI 需要 96 GB RAM 和 60 GB 磁盘空间，Flint 需要 48 GB RAM 和 23 GB 磁盘空间）、llama.cpp 版本、Copilot CLI 步骤、离线模式，以及 MAI 的 256K 上下文窗口（context window）
- [🔒 在自己的电脑上运行模型](docs/10-run-locally.md)：新增退出 Ollama 聊天的方法：输入 `/bye`
- [🔒 在自己的电脑上运行模型](docs/10-run-locally.md)：新增如何关闭 Ollama 的云功能，让它只在本地运行，附 macOS、Linux 和 Windows 的步骤
- [OpenCode 免费模型](docs/05-opencode.md)：新增说明，未登录时，工作单位或团队的政策可能会屏蔽 OpenCode 的免费模型
- [🧑‍💻 免费编程智能体和 IDE](docs/04-coding-tools.md)：新增在 macOS、Linux 和 Windows 上安装 Junie CLI 的步骤，包括如何选择免费的 Junie Lite 模型
- [🧑‍💻 免费编程智能体和 IDE](docs/04-coding-tools.md)：新增说明，在 JetBrains IDE 中请使用 Air，因为旧的 Junie 插件在 2026.3 版中已停用，并定于 12/3/26 在 2026.2 版中停用
- [🔌 免费模型 API](docs/06-free-apis.md)：在免费 API 页面新增 NVIDIA API Catalog 的设置步骤：基础 URL（base URL）、如何获取密钥，以及免费限额（大多数模型每分钟最多 40 次请求）。NVIDIA 可能会用免费试用的输入和输出来改进它的 AI 模型

### 变更
- [🚀 快速开始：5 分钟内用上免费模型](docs/01-quick-start.md)：修改了 Junie Lite 结束日期的说明：JetBrains 的文档称它是长期有效的免费套餐，但其主页和发布文章仍写着优惠有效期至 12/31/26，所以请从 1/1/27 起再核对一次
- [OpenCode 免费模型](docs/05-opencode.md)：更正了 OpenCode 的入门步骤：免费聊天模型不需要账号（页面原先写的是需要免费登录）
- [🧑‍💻 免费编程智能体和 IDE](docs/04-coding-tools.md)：Freepi CLI：现在只有 Particle-1 是无限量免费（限时）。DeepSeek V4.1 Flash 和 GLM 5.3 Flash 仍然免费，但会占用你的每日额度，而且可能繁忙

## 12/29/26

### 新增
- [🟥 在 AMD（Radeon、Ryzen AI）上运行模型](docs/12-local-amd.md)：新增 AMD 电脑在 Windows 上的快捷安装方式：Adrenalin 的 "AI Bundle" 选项一键安装 Ollama、LM Studio、ComfyUI 和 PyTorch（需要 Radeon RX 7700 系列或更新的显卡，或者 Ryzen AI 300、AI 400 或 AI Max）
- [🟥 在 AMD（Radeon、Ryzen AI）上运行模型](docs/12-local-amd.md)：新增 Qwen4 35B A3B，可以在 32 GB 的 Radeon AI PRO R9700 或 Ryzen AI Max+ 上试用，并附上 AMD 公布的 Windows 和 Ubuntu 早期速度数据
- [🟥 在 AMD（Radeon、Ryzen AI）上运行模型](docs/12-local-amd.md)：新增 Linux 上的 LM Studio：提供 x64 和 ARM64 的 AppImage，需要 Ubuntu 20.04 或更新版本，高于 22 的版本还没有经过充分测试
- [📖 术语表：这些页面里的词，用大白话讲清楚](docs/02-glossary.md)：Token：新增英文的大致长度换算（100 个 token 大约是 75 个单词）
- [📖 术语表：这些页面里的词，用大白话讲清楚](docs/02-glossary.md)：速率限制：新增说明，在 Groq 上哪个限制先达到，就在哪个限制处停止；超出后会返回错误 429 Too Many Requests
- [🧑‍💻 免费编程智能体和 IDE](docs/04-coding-tools.md)：在 Freepi CLI 一行新增 Particle-1 和 GLM 5.3 Flash：两者都免费，在 Freepi 将它们标为 Free Unlimited 期间不占用每日额度
- [🧑‍💻 免费编程智能体和 IDE](docs/04-coding-tools.md)：新增 Qoder，一款带 Free 方案的编程应用和 CLI：可使用基础模型，有每天和每月限制（具体数字未公布），符合条件的新用户还可获得一次性的 2 周 Pro 试用，含 300 额度
- [🍎 在 Mac（Apple 芯片）上运行模型](docs/13-local-mac.md)：为使用 Splash 1.9.3 的 Mac 新增 Mistral 5 Nano（预览版）：支持文本和图片输入，并附运行命令、内存占用，以及针对大公司和托管服务企业的许可证限制
- [🍎 在 Mac（Apple 芯片）上运行模型](docs/13-local-mac.md)：为 32GB 或以上内存的 Mac 新增 Ollama 中的 Muse Glimmer 1.5（下载 19GB，Apache 2.0 许可证）
- [🍎 在 Mac（Apple 芯片）上运行模型](docs/13-local-mac.md)：新增把 Ollama 作为 Mac 应用安装（而不是用 Homebrew）的步骤
- [🍎 在 Mac（Apple 芯片）上运行模型](docs/13-local-mac.md)：新增安装 oMLX 菜单栏应用的 Homebrew 命令：`brew install --cask omlx`
- [🏆 免费模型到底有多强？](docs/18-rankings.md)：在排名数据中新增 Beam 1.0（Artificial Analysis 智能指数 15）

### 变更
- [📖 术语表：这些页面里的词，用大白话讲清楚](docs/02-glossary.md)：API 密钥：把保存密钥的命令分为 macOS/Linux 和 Windows PowerShell 两个版本，并注明 PowerShell 版本只在当前窗口有效
- [📖 术语表：这些页面里的词，用大白话讲清楚](docs/02-glossary.md)：可关闭（默认训练）：说明了在 Gemini Apps 中关闭 History（历史记录）能做到什么（以后的聊天不会用于训练，除非你发送反馈），做不到什么（已经由人工审核过的聊天最长保留 3 年）
- [🔌 免费模型 API](docs/06-free-apis.md)：更新 NVIDIA Nemotron 3.5 Lightning 30B：在它自己的模型页面上提供免费接口，上下文为 1M token
- [🔌 免费模型 API](docs/06-free-apis.md)：把 Cerebras 上 GPT OSS 120B 和 Qwen 3.8 27B 的免费试用限制移到说明开头（限制不变）
- [🔌 免费模型 API](docs/06-free-apis.md)：把 Cerebras 上 Inkling 2 Small 的结束日期 1/13/27 和免费试用限制移到说明开头（数值不变）
- [🔌 免费模型 API](docs/06-free-apis.md)：改写 NVIDIA Nemotron 3.5 Decision 8B 的说明文字（免费内容没有变化）
- [🍎 在 Mac（Apple 芯片）上运行模型](docs/13-local-mac.md)：把 Splash 版本从 1.9.2 更新为 1.9.3（12/28/26）
- [🍎 在 Mac（Apple 芯片）上运行模型](docs/13-local-mac.md)：把 oMLX 的 Homebrew 升级命令改为 `brew update && brew upgrade jundot/omlx/omlx`

## 12/27/26

### 新增
- [OpenCode 免费模型](docs/05-opencode.md)：新增说明，Tidepool Alpha Free 仍在 OpenCode 的模型页面上，但实时模型列表里已经没有它（12/27/26 核对）。如果 `/models` 不显示它，请换一个模型
- [OpenCode 免费模型](docs/05-opencode.md)：新增不用 Node.js 在 Windows 上安装 OpenCode 的方法：直接下载 x64 或 ARM64 程序
- [🧑‍💻 免费编程智能体和 IDE](docs/04-coding-tools.md)：新增 Freebuff，一款靠广告支撑费用的编程智能体（免费，不需要卡：30 小时使用时长每天补满，相当于每天用 DeepSeek V4.1 Flash 15 小时，或用其 Fast 版本 10 小时；部分模型和功能会收集提示词和代码用于 AI 训练）
- [🧑‍💻 免费编程智能体和 IDE](docs/04-coding-tools.md)：新增 Freepi CLI，一款靠广告支撑费用的终端编程智能体（限时无限量免费使用 DeepSeek V4.1 Flash，不需要卡，需要登录；默认用你的会话训练模型，且无法自行关闭）
- [🔌 免费模型 API](docs/06-free-apis.md)：在 Gemini API 免费套餐中新增 Gemini Helium（输入和输出 token 免费，1,048,576 token 上下文；请求限制未公布；免费套餐的数据可能用于训练）
- [🔌 免费模型 API](docs/06-free-apis.md)：在 Gemini API 免费套餐中新增实时语音和视频模型 Gemini Live 1（每分钟 5 次请求，每分钟 65,000 个 token，每天 20 次请求，同时 5 个会话；免费套餐的数据可能用于训练）
- [🔌 免费模型 API](docs/06-free-apis.md)：新增 NVIDIA 免费接口上的 Nemotron 3.5 Decision 8B，用于分类、路由和打分（速率限制未公布；试用数据可能用于训练）
- [🔌 免费模型 API](docs/06-free-apis.md)：新增 Gemini API 限额规则的说明：限额按项目计算，不按密钥计算；每日限额在太平洋时间午夜重置
- [🔐 私有免费模型：免费且不训练你的数据](docs/07-private-models.md)：新增提醒，同一个模型在不同提供商处的隐私条款可能不同：Flint 1.1 在 OpenRouter 上不用于训练，但 OpenCode 的免费版 Flint 1.1 可能会用你的数据改进模型，两者都可能把提示词保留最多 30 天
- [🔀 通过路由平台使用免费模型](docs/08-routers.md)：在 OpenRouter 新增 LangChain raven-1（免费，每天 50 次请求；一个为 AI 智能体运行过程打分的决策模型，不是聊天模型；提示词最多 16,000 token）
- [🔀 通过路由平台使用免费模型](docs/08-routers.md)：在 OpenRouter 新增 Perplexity Decider V1.3（免费，每天 50 次请求；面向文本和图片的决策模型，不是聊天模型）
- [🔀 通过路由平台使用免费模型](docs/08-routers.md)：在 OpenRouter 新增 Perplexity Decider Flash V1.3（免费，每天 50 次请求；Decider V1.3 的小型版本，不是聊天模型）
- [🔀 通过路由平台使用免费模型](docs/08-routers.md)：在 OpenRouter 新增 Respan Span-01 Lite（免费，每天 50 次请求；为对话中的行为打分，不是聊天模型）
- [🔀 通过路由平台使用免费模型](docs/08-routers.md)：在 OpenRouter 新增 Ant Digital LingDT Decision Fast 1.0（免费，每天 50 次请求；决策模型，不是聊天模型）
- [🔒 在自己的电脑上运行模型](docs/10-run-locally.md)：新增 MedGemma 2（Google，4B 和 26B 健康 AI 模型，可在本地免费运行，适用 Google 专门的健康 AI 条款）
- [🔒 在自己的电脑上运行模型](docs/10-run-locally.md)：新增 pplx-decider（Perplexity，27B 决策模型，下载 17GB，Apache 2.0）
- [🔒 在自己的电脑上运行模型](docs/10-run-locally.md)：新增 pplx-decider-flash（Perplexity，4B 决策模型，下载 5.6GB，Apache 2.0）
- [🔒 在自己的电脑上运行模型](docs/10-run-locally.md)：新增 AutoTrust Jev（9B、27B-VL 和 35B 决策模型，Apache 2.0）
- [🔒 在自己的电脑上运行模型](docs/10-run-locally.md)：新增 Hy4.1 flash（Tencent，总参数 220B，激活参数 12B，支持文本和图片输入，1M token 上下文，自定义许可证，对大型模型托管企业有限制）
- [🔒 在自己的电脑上运行模型](docs/10-run-locally.md)：新增 Agent-Venus-35BA3B（Ant Group，总参数 35B，激活参数 3B，智能体模型，Apache 2.0）
- [🔒 在自己的电脑上运行模型](docs/10-run-locally.md)：新增 Agent-Venus-125BA6B（Ant Group，总参数 125B，激活参数 6B，智能体模型，Qwen Community License 1.0）
- [🔒 在自己的电脑上运行模型](docs/10-run-locally.md)：新增 INTELLECT-4（Prime Intellect，总参数 284B，激活参数 13B，1M token 上下文，MIT 许可证）
- [🔒 在自己的电脑上运行模型](docs/10-run-locally.md)：新增 Beam 1.0（Reflection，总参数 501B，激活参数 23B，1M token 上下文，Apache 2.0）
- [🔒 在自己的电脑上运行模型](docs/10-run-locally.md)：新增 Nemotron-Labs Dory2.0-4B（NVIDIA，4B，最多 256K token 上下文，OpenMDW 1.1 许可证）
- [🔒 在自己的电脑上运行模型](docs/10-run-locally.md)：新增 Neutrino-2（Fermion Research，26.4B 压缩到 4.80 GB，研究、教育和个人使用免费）
- [🔒 在自己的电脑上运行模型](docs/10-run-locally.md)：在本地运行页面新增一段简短说明，解释什么是"决策模型"
- [🍎 在 Mac（Apple 芯片）上运行模型](docs/13-local-mac.md)：新增表格，列出各 Mac 引擎支持的最低 macOS 版本：Ollama 应用和 LM Studio 需要 macOS 14，用 pip 安装的 MLX 和 oMLX 需要 macOS 15，Splash 需要 macOS 26.4 以及 M3 或更新的芯片
- [🍎 在 Mac（Apple 芯片）上运行模型](docs/13-local-mac.md)：新增说明，Homebrew 的 Ollama 预编译版本从 macOS 15 起提供，所以 macOS 14 用户应安装 Ollama 应用
- [🍎 在 Mac（Apple 芯片）上运行模型](docs/13-local-mac.md)：新增 Ollama 中 `qwen3.8` 的下载大小（18 到 19GB，16GB 的 Mac 装不下），以及适合 16GB 机器的替代选择 `qwen3.5:9b`（6.6 到 7.6GB）
- [🍎 在 Mac（Apple 芯片）上运行模型](docs/13-local-mac.md)：新增说明，MLX 0.33.0（12/17/26）不再提供适用于 macOS 14 和 Python 3.10 的预编译版本
- [🧰 在你的工具里使用本地模型](docs/14-local-tools.md)：新增 LM Studio 硬件适配筛选器的位置：Model Search（模型搜索）的左侧边栏，从 0.4.29 版（11/25/26）起提供
- [🧰 在你的工具里使用本地模型](docs/14-local-tools.md)：新增如何用 `llama serve` 在一个端口上运行多个 llama.cpp 模型、如何停止它，以及一条关于 SSH 的 Windows 说明
- [🧰 在你的工具里使用本地模型](docs/14-local-tools.md)：新增安装 Open WebUI 后的下一步：设置你自己的密钥（secret key），打开 `http://localhost:3000`，创建第一个（管理员）账号
- [📊 Qwen4-35B-A3B 在 AMD 和 NVIDIA 迷你工作站上的表现](docs/15-qwen4-on-pcs.md)：新增在 AMD Ryzen AI Max+ 395 上运行 Qwen4-35B-A3B 的 Windows（PowerShell）安装和服务器命令，并说明 macOS 不适用于这款芯片
- [📊 Qwen4-35B-A3B 在 AMD 和 NVIDIA 迷你工作站上的表现](docs/15-qwen4-on-pcs.md)：新增 NVIDIA GB10 上一个已知的 llama.cpp 问题：开启 MTP 时，如果一个很短的回复之后紧跟一个很长的请求，服务器可能中止（报告的案例是 Qwen3.8-Flash-Next，它使用相同的引擎代码）；关闭 MTP 即可避免
- [🔧 隐私设置：关闭训练](docs/17-privacy-settings.md)：在 Kiro（Free Tier）的隐私步骤中新增 Kiro CLI 的关闭命令：一条用于停止将你的内容用于改进服务，另一条可选，用于关闭遥测（Windows、macOS 和 Linux）
- [🆓 免费 LLM 模型](README.md)：新增两个 OpenRouter 免费模型的链接：INTELLECT-4（Prime Intellect）和 Particle-1（Particle AI）
- [🆓 免费 LLM 模型](README.md)：新增 OpenCode 上 Hy4.1 flash Free 的链接
- [🆓 免费 LLM 模型](README.md)：新增聊天应用模型的链接：Gemini Helium、Neon 和 Carbon、Claude Sonnet 5.6、GPT-6.1 Terra 和 GPT-6.2 Sol
- [🆓 免费 LLM 模型](README.md)：新增 Qwen4-Max 和 GLM-5.4 的链接
- [🆓 免费 LLM 模型](README.md)：新增开放权重模型的链接：Amazon Ergo、Hy4、Inkling 2 Mini、Inkling 2 Small、Molmo3-8B、MolmoWeb2、Clover 2、SenseNova-Loop-9B、Ternary Bonsai 2.5 27B、Unlimited SVG、Mistral 5 Nano、Mistral 5 Flash、Muse Glimmer 1.5、Nemotron 3.5 Decision、Nemotron-Labs Cascade-3-30B-A3B、Clef 2、d3.1-nano、Laguna XS 2.1、Loyal 6GB、Flint 1.1 和 Ripple-65B Preview
- [🆓 免费 LLM 模型](README.md)：新增 Mistral Vibe 编程工具的链接
- [🆓 免费 LLM 模型](README.md)：新增 Modu AI 的链接，这是来自 SKT、Kakao 和 KT 三个联合体的韩国服务（A.ll, 톡톡박사, 이음큐브）
- [🆓 免费 LLM 模型](README.md)：新增以下模型厂商的链接：Amazon（FMR）、Tencent（Hy）、Thinking Machines Lab、Ai2、Kitani AI、SenseNova（SenseTime）、PrismML、Baidu、Meta（Muse）、Cloudflare（Clef）、Semantic Router Labs、Poolside、Loyal AI、Recursive、Ricursive Intelligence、Prime Intellect 和 Particle AI
- [🏆 免费模型到底有多强？](docs/18-rankings.md)：在排名数据中新增 Ling 3.3 Flash（Artificial Analysis 智能指数 41）
- [🏆 免费模型到底有多强？](docs/18-rankings.md)：在排名数据中新增 GLM-5.4（Artificial Analysis 智能指数 37，Max 设置下）
- [🏆 免费模型到底有多强？](docs/18-rankings.md)：在排名数据中新增 Amazon Ergo（Artificial Analysis 智能指数 35）
- [🏆 免费模型到底有多强？](docs/18-rankings.md)：在排名数据中新增 Mistral 5 Nano（Artificial Analysis 智能指数 34，Max 设置下）
- [🏆 免费模型到底有多强？](docs/18-rankings.md)：在排名数据中新增 Hy4（Artificial Analysis 智能指数 32）
- [🏆 免费模型到底有多强？](docs/18-rankings.md)：在排名数据中新增 Inkling 2 Small（Artificial Analysis 智能指数 28）

### 变更
- [🧑‍💻 免费编程智能体和 IDE](docs/04-coding-tools.md)：更新 Junie Lite：目前运行在 GPT-6 Luna 上，JetBrains 各页面对结束日期的说法不一致（文档说不会过期，主页说优惠有效期至 12/31/26）
- [🔌 免费模型 API](docs/06-free-apis.md)：注明 Gemini Helium 接替 Gemini 4 Hydrogen，后者尚未公布下线日期
- [🔐 私有免费模型：免费且不训练你的数据](docs/07-private-models.md)：注明免费的 Junie Lite 优惠仍在 12/31/26 结束，截至 12/27/26 没有显示更晚的日期
- [📊 Qwen4-35B-A3B 在 AMD 和 NVIDIA 迷你工作站上的表现](docs/15-qwen4-on-pcs.md)：将列出的最新 llama.cpp 构建版本从 b13721 改为 b13729（12/27/26）
- [🚫 查过了，不是免费的](docs/19-not-free.md)：明确了 DeepSeek API 的高峰时段：不包括中国法定节假日，节假日全天按非高峰计费（半价）
- [🚫 查过了，不是免费的](docs/19-not-free.md)：将 Kimi API Platform 的来源链接更新为当前的定价页面以及充值与速率限制页面
## 12/26/26

### 新增
- [OpenCode 免费模型](docs/05-opencode.md)：OpenCode 列表中的 Hy4 flash Free 改名为 Hy4.1 flash Free（仍限时免费，不用你的数据训练），并补充了它的上下文窗口：最多 1M token
- [OpenCode 免费模型](docs/05-opencode.md)：新增说明，OpenCode 的免费聊天模型只能在 OpenCode 内使用，不能从其他应用调用
- [🧑‍💻 免费编程智能体和 IDE](docs/04-coding-tools.md)：新增 Mistral Vibe，一款提供免费方案的编程智能体（编程会话有限，未公布具体数字；除非你关闭，否则用你的数据训练），附 macOS、Linux 和 Windows 的安装步骤
- [🧑‍💻 免费编程智能体和 IDE](docs/04-coding-tools.md)：将 Amazon Q Developer 归为非免费：新的免费注册已于 5/15/26 关闭，AWS 引导用户改用 Kiro
- [🧑‍💻 免费编程智能体和 IDE](docs/04-coding-tools.md)：将 Google Antigravity 的免费模型更新为 Gemini Helium 和 Gemini Hydrogen，并在免费方案包含的内容中新增 Remote Agents（远程智能体）和并行后台智能体
- [🧑‍💻 免费编程智能体和 IDE](docs/04-coding-tools.md)：新增 Devin 限时优惠：付费 ChatGPT 方案用户可获得 $200 云额度，有效期 30 天，不需要卡（需在 1/3/27 前领取）
- [🔌 免费模型 API](docs/06-free-apis.md)：为 Groq API 调用示例新增 Windows PowerShell 版本
- [🔌 免费模型 API](docs/06-free-apis.md)：新增遇到速率限制（429 错误）时的处理办法：按 `retry-after` 响应头给出的秒数等待，然后重试
- [🔐 私有免费模型：免费且不训练你的数据](docs/07-private-models.md)：新增说明，OpenCode 的免费聊天模型只能在 OpenCode 中使用；其他编程智能体需要它的付费模型或 Go
- [🔐 私有免费模型：免费且不训练你的数据](docs/07-private-models.md)：新增说明，部分 OpenCode 免费模型可能会用你的数据改进模型，选用前请先查看隐私条款
- [💬 免费聊天应用](docs/03-chat-apps.md)：新增 Modu AI（모두의 AI），韩国政府支持的 AI：三项服务（A.ll, 톡톡박사, 이음큐브）自 12/15/26 起向韩国公众免费开放；聊天内容可能用于训练，但你可以拒绝或关闭
- [💬 免费聊天应用](docs/03-chat-apps.md)：在聊天应用页面为 Modu AI 新增"在韩国"快速推荐
- [💬 免费聊天应用](docs/03-chat-apps.md)：在 Gemini 应用免费方案中新增 Gemini agent（智能体）：自 12/14/26 起向美国、加拿大、澳大利亚和韩国的 18 岁以上个人账号逐步免费推出
- [💬 免费聊天应用](docs/03-chat-apps.md)：在免费方案中新增 Gemini Mac 应用的电脑操作（computer use）功能：自 12/15/26 起以英语向美国、印度、日本和韩国的 18 岁以上个人账号逐步免费推出
- [🔀 通过路由平台使用免费模型](docs/08-routers.md)：在 Vercel AI Gateway 新增 raven-1（不收使用费）：LangChain 的 AI 智能体评估模型，可回答关于智能体运行过程的是非题、选择题和评分题
- [🔀 通过路由平台使用免费模型](docs/08-routers.md)：在 Cloudflare Workers AI 条目中补充了什么是 Neuron、每天 10,000 个免费 Neuron 在 00:00 UTC 重置，以及超出限额的请求会失败（Workers Paid 用户除外）
- [🚀 快速开始：5 分钟内用上免费模型](docs/01-quick-start.md)：新增 Duck.ai 使用限制页面的链接，该页面确认免费使用有每日上限，但没有给出数字
- [🚀 快速开始：5 分钟内用上免费模型](docs/01-quick-start.md)：在 Windows 上新增独立版 OpenCode 下载这一选项，并将 Homebrew 和 npm 方式标注为适用于 macOS 和 Linux
- [🚀 快速开始：5 分钟内用上免费模型](docs/01-quick-start.md)：新增 JetBrains 文章链接，其中写明了 Junie Lite 的结束日期（12/31/26）
- [🚀 快速开始：5 分钟内用上免费模型](docs/01-quick-start.md)：新增 Ollama 的 macOS 一行安装命令
- [🔒 在自己的电脑上运行模型](docs/10-run-locally.md)：新增 Z.ai 的 GLM-5.4（约 754B 参数，1,048,576 token 上下文，远超消费级硬件的能力；可免费下载，允许商用，年营收超过 $1B 的模型托管公司需接受安全审查）
- [🔒 在自己的电脑上运行模型](docs/10-run-locally.md)：新增 Recursive 的 Flint 1.1（编程智能体模型，总参数 39.8B，激活参数约 2.5B，256K 上下文，下载 24GB，Apache 2.0）
- [🔒 在自己的电脑上运行模型](docs/10-run-locally.md)：新增 Ricursive Intelligence 的 Ripple-65B Preview（智能体编程模型，最多 1M token 上下文，下载 39GB 到 46GB，Apache 2.0）
- [🔒 在自己的电脑上运行模型](docs/10-run-locally.md)：新增 Thinking Machines Lab 的 Inkling 2 Small（支持文本和图片输入，总参数 594B，激活参数 17B，最多 1M token 上下文，下载 394GB 到 397GB，Apache 2.0）
- [🔒 在自己的电脑上运行模型](docs/10-run-locally.md)：新增 Clef 2 在 Windows 和 Linux 上的版本说明链接，并注明其 Ollama 模型页面仍写着仅支持 Mac
- [🔒 在自己的电脑上运行模型](docs/10-run-locally.md)：新增 LM Studio Discover 在 macOS、Windows 和 Linux 上的快捷键，将下载建议从 4-bit 改为 4-bit 或更高，并解释了 4-bit 的含义
- [🟩 在 NVIDIA GPU 上运行模型（Windows、Linux、DGX Spark）](docs/11-local-nvidia.md)：将当前 vLLM 版本从 v0.35.0 更新为 v0.36.0（12/25/26），该版本新增 Qwen4 MoE 支持和 DGX Spark 预设
- [🟩 在 NVIDIA GPU 上运行模型（Windows、Linux、DGX Spark）](docs/11-local-nvidia.md)：新增 llama.cpp 的 Linux 一行安装命令
- [🟩 在 NVIDIA GPU 上运行模型（Windows、Linux、DGX Spark）](docs/11-local-nvidia.md)：补充说明 LM Studio 也能在 ARM 上运行：Snapdragon X Elite 上的 Windows，以及 ARM64 上的 Linux
- [🟩 在 NVIDIA GPU 上运行模型（Windows、Linux、DGX Spark）](docs/11-local-nvidia.md)：新增 tandem.cpp v0.7.3 的 Windows 预编译下载（Linux 仍需从源码编译）
- [🟩 在 NVIDIA GPU 上运行模型（Windows、Linux、DGX Spark）](docs/11-local-nvidia.md)：新增最新的 Basalt 版本 v0.11.0：单卡上 Mistral 5 Nano 的生成速度提升约 40%，双卡可以拆分 Mistral 5 Nano 和 Qwen4 的每一层
- [🟩 在 NVIDIA GPU 上运行模型（Windows、Linux、DGX Spark）](docs/11-local-nvidia.md)：补充说明 NVIDIA Sync 应用现在最多可将八台 DGX Spark 组成集群（产品页面仍写四台）
- [🟩 在 NVIDIA GPU 上运行模型（Windows、Linux、DGX Spark）](docs/11-local-nvidia.md)：新增在本地模型上运行 Claude Code、Codex 或 OpenCode 的 DGX Spark playbook（操作指南），并更正了 LM Studio playbook 的链接
- [🟩 在 NVIDIA GPU 上运行模型（Windows、Linux、DGX Spark）](docs/11-local-nvidia.md)：在选购小节新增 NVIDIA RTX Spark 紧凑型桌面机（最高 128 GB 统一内存）：ASUS、Dell 和 MSI 已开售，Acer、GIGABYTE、HP 和 Microsoft 随后推出
- [🟩 在 NVIDIA GPU 上运行模型（Windows、Linux、DGX Spark）](docs/11-local-nvidia.md)：为 Mac 用户新增指向 Mac 页面的提示
- [🟥 在 AMD（Radeon、Ryzen AI）上运行模型](docs/12-local-amd.md)：新增 Linux 上 Lemonade 的升级说明：ROCm 上的 vLLM 现在默认使用稳定通道（下载约 10 GB），并给出保留旧捆绑包的命令
- [🟥 在 AMD（Radeon、Ryzen AI）上运行模型](docs/12-local-amd.md)：新增 Ubuntu 26.04 的 ROCm 安装器软件包命令
- [🟥 在 AMD（Radeon、Ryzen AI）上运行模型](docs/12-local-amd.md)：新增最简单的 llama.cpp 安装方式：Windows 用 winget，Linux 用 Homebrew，另附一条下载模型并启动服务器的命令
- [🟥 在 AMD（Radeon、Ryzen AI）上运行模型](docs/12-local-amd.md)：新增如何确认 Ollama 确实在使用 GPU，以及如何在应用中、Windows 和 Linux 上设置其上下文长度
- [🟥 在 AMD（Radeon、Ryzen AI）上运行模型](docs/12-local-amd.md)：新增 AMD 自家的迷你主机 Ryzen AI Halo：一款配 128 GB 的 Ryzen AI Max+ 395 机型，一款最高 192 GB 的 Ryzen AI Max+ PRO 495 机型
- [🟥 在 AMD（Radeon、Ryzen AI）上运行模型](docs/12-local-amd.md)：新增说明，AMD 驱动和 ROCm 步骤仅适用于 Windows 和 Linux，并附 Mac 页面链接
- [🍎 在 Mac（Apple 芯片）上运行模型](docs/13-local-mac.md)：新增 Ollama v0.40.26 的新内容：MLX 运行器上的 Claude Code 响应更快，并修复了 macOS 安装脚本
- [🍎 在 Mac（Apple 芯片）上运行模型](docs/13-local-mac.md)：将 Splash 快速开始使用的模型改为 `unsloth/Qwen3.8-27B-GGUF:UD-Q4_K_M`，并新增桌面应用、浏览器访问地址，以及 16GB 和 24GB Mac 推荐模型的链接
- [🍎 在 Mac（Apple 芯片）上运行模型](docs/13-local-mac.md)：新增 oMLX 的 Homebrew 升级命令和无需终端的 `.dmg` 安装方式
- [🍎 在 Mac（Apple 芯片）上运行模型](docs/13-local-mac.md)：补充说明 mlx-lm 处理大模型需要 macOS 15 或更高版本
- [🍎 在 Mac（Apple 芯片）上运行模型](docs/13-local-mac.md)：新增 Hugging Face 的 Local LLM Leaderboard（本地 LLM 排行榜），用于比较 Qwen4-35B-A3B 各量化版本在智能体编程任务上的表现
- [🧰 在你的工具里使用本地模型](docs/14-local-tools.md)：新增 `ollama launch`，一行命令即可在 Windows、macOS 和 Linux 上用 Ollama 模型启动 Claude Code 或 OpenCode，并说明如何设置编程工具所需的 64,000 token 上下文
- [🧰 在你的工具里使用本地模型](docs/14-local-tools.md)：新增隐私提醒：以 `:cloud` 或 `-cloud` 结尾的 Ollama 模型运行在 Ollama 的服务器上，不在你的电脑上
- [🧰 在你的工具里使用本地模型](docs/14-local-tools.md)：在 Ollama 的 Claude Code 设置中新增一行空的 `ANTHROPIC_API_KEY`，适用于 Bash 和 PowerShell
- [🧰 在你的工具里使用本地模型](docs/14-local-tools.md)：新增一节，介绍如何让网页调用你的本地服务器（CORS），并列出 Ollama、LM Studio、llama.cpp 和 vLLM 的默认设置；vLLM 自 v0.32.0 起默认屏蔽其他来源，该版本还修复了三个安全公告中的问题
- [🧰 在你的工具里使用本地模型](docs/14-local-tools.md)：新增一节，说明 Ollama 的 MLX 运行时会把不活跃的聊天保存到磁盘（保留 24 小时，最多占文件系统的 10%），并给出在 Windows、macOS 和 Linux 上关闭它的步骤
- [🧰 在你的工具里使用本地模型](docs/14-local-tools.md)：新增说明，Ollama v0.40.26 让 MLX 运行器上的 Claude Code 响应更快
- [📊 Qwen4-35B-A3B 在 AMD 和 NVIDIA 迷你工作站上的表现](docs/15-qwen4-on-pcs.md)：在 Qwen4-35B-A3B 的 NVIDIA 服务器命令中新增 `-np 1`（一次处理一个请求），因为 MTP 可能导致服务器在 NVIDIA 显卡上崩溃；这对部分用户有效，但并非所有人
- [📊 Qwen4-35B-A3B 在 AMD 和 NVIDIA 迷你工作站上的表现](docs/15-qwen4-on-pcs.md)：为 Qwen4-35B-A3B 新增"已知 llama.cpp 问题"一节：主要在开启 MTP 时发生的 CUDA 崩溃、GB10 上某个 3-bit 量化版本对图片给出错误回答、回答随提示词批处理方式而变化，以及不同构建版本和后端之间的较大差异
- [📊 Qwen4-35B-A3B 在 AMD 和 NVIDIA 迷你工作站上的表现](docs/15-qwen4-on-pcs.md)：新增一项设置，让一位 Strix Halo 用户在使用 Vulkan 和 MTP 时得到了正确回答（`GGML_VK_DISABLE_COOPMAT=1`），附 Linux 和 Windows 命令
- [📊 Qwen4-35B-A3B 在 AMD 和 NVIDIA 迷你工作站上的表现](docs/15-qwen4-on-pcs.md)：新增一个链接，指向一份尚未解决的问题报告，内容与我们在 AMD Ryzen AI Max+ 395 上看到的 flash attention 警告相同
- [🛡️ 隐私：能放心把我的数据交给它吗？](docs/16-privacy.md)：在 OpenCode Zen 的数据保留详情中新增 Muse Ember 1.1 Free（保留 30 天，不用于训练）
- [🔧 隐私设置：关闭训练](docs/17-privacy-settings.md)：Gemini 应用 Free：新增如何在保留 History（历史记录）的同时停止用你的聊天训练（网页版、Android 和 iPhone），并注明年满 18 岁的用户默认开启此训练
- [🔧 隐私设置：关闭训练](docs/17-privacy-settings.md)：Amazon Q Developer Free tier：注明新的免费账号已于 5/15/26 停止注册，IDE 插件支持将于 4/30/27 结束
- [🔧 隐私设置：关闭训练](docs/17-privacy-settings.md)：Claude Free：新增在手机上关闭训练的步骤
- [🏆 免费模型到底有多强？](docs/18-rankings.md)：新增 Mistral 5 Flash 的 Artificial Analysis 分数（37）
- [🏆 免费模型到底有多强？](docs/18-rankings.md)：新增 Muse Glimmer 1.5 的 Artificial Analysis 分数（31）
- [🏆 免费模型到底有多强？](docs/18-rankings.md)：新增 Inkling 2 Mini 的 Artificial Analysis 分数（19）
- [💳 在 Claude Code、Codex 和 Copilot 中使用免费模型](docs/09-with-paid-tools.md)：为 Claude Code 新增一条 Ollama 一键命令，并建议本地模型使用 64k token 或更大的上下文窗口
- [💳 在 Claude Code、Codex 和 Copilot 中使用免费模型](docs/09-with-paid-tools.md)：在手动配置 Claude Code 和 Ollama 时新增将 API 密钥留空的步骤，以及如何用 `/status` 检查连接
- [💳 在 Claude Code、Codex 和 Copilot 中使用免费模型](docs/09-with-paid-tools.md)：修改了使用本地模型后返回 Claude 方案的方法：关闭终端，重新打开一个
- [💳 在 Claude Code、Codex 和 Copilot 中使用免费模型](docs/09-with-paid-tools.md)：新增 Claude Code 和 OpenRouter 配置的完整 Windows（PowerShell）版本，以及 Fable 模型的一项设置
- [💳 在 Claude Code、Codex 和 Copilot 中使用免费模型](docs/09-with-paid-tools.md)：新增在 Claude Code 中使用 OpenRouter 前何时需要运行 `/logout`，以及如何用 `/login` 重新登录
- [💳 在 Claude Code、Codex 和 Copilot 中使用免费模型](docs/09-with-paid-tools.md)：为 OpenRouter 上的 GLM 5.3 (free) 新增隐私标记：✅ 不用于训练
- [💳 在 Claude Code、Codex 和 Copilot 中使用免费模型](docs/09-with-paid-tools.md)：新增两种用 Ollama 运行 Codex 的方法，并建议使用至少 64k token 的上下文窗口
- [💳 在 Claude Code、Codex 和 Copilot 中使用免费模型](docs/09-with-paid-tools.md)：新增在 macOS、Linux 和 Windows 上为 Codex 设置 Groq 密钥的步骤，以及 Windows 上 Codex 设置文件夹的位置
- [💳 在 Claude Code、Codex 和 Copilot 中使用免费模型](docs/09-with-paid-tools.md)：补充了 gpt-oss-120b 在 Groq 上的其余免费限额：每分钟 10 次请求、每天 200,000 个 token，另有原来的每天 100 次请求和每分钟 8,000 个 token
- [💳 在 Claude Code、Codex 和 Copilot 中使用免费模型](docs/09-with-paid-tools.md)：为 Groq 新增隐私标记：✅ 不用于训练，不过为了修复错误或检查滥用，提示词可能被记录最多 30 天
- [💳 在 Claude Code、Codex 和 Copilot 中使用免费模型](docs/09-with-paid-tools.md)：新增提醒，Groq 尚不支持 Codex 可能用到的某些功能
- [💳 在 Claude Code、Codex 和 Copilot 中使用免费模型](docs/09-with-paid-tools.md)：补充说明，VS Code 无需 Copilot 方案或登录 GitHub 即可用你自己的模型聊天，但行内代码建议仍然需要它们
- [💳 在 Claude Code、Codex 和 Copilot 中使用免费模型](docs/09-with-paid-tools.md)：新增 VS Code 的一项实验性设置，用于在 Copilot 智能体框架（agent harness）中使用你自己的模型
- [💳 在 Claude Code、Codex 和 Copilot 中使用免费模型](docs/09-with-paid-tools.md)：补充说明，在 GitHub Copilot CLI 中使用的模型必须支持工具调用和流式输出
- [💳 在 Claude Code、Codex 和 Copilot 中使用免费模型](docs/09-with-paid-tools.md)：为 OpenCode 的免费模型新增隐私提醒：❌ 其中一些（包括 Big Pickle）可能用你的数据训练
- [💳 在 Claude Code、Codex 和 Copilot 中使用免费模型](docs/09-with-paid-tools.md)：新增在 VS Code 中设置 Kilo Code 小模型的位置，提醒不设置的话后台任务可能消耗额度，并注明 Windows 上命令行设置文件夹可能不同
- [🆓 免费 LLM 模型](README.md)：新增说明，JetBrains 对 Junie Lite 何时结束给出了两种不同说法：产品页面说优惠有效期至 12/31/26，文档说免费套餐不会过期
- [🆓 免费 LLM 模型](README.md)：在首页流程图的 API 选项中新增隐私标记：Google AI Studio ❌（用于训练），OpenRouter（标记因模型而异）
- [🆓 免费 LLM 模型](README.md)：在首页新增"为我的脚本获取免费 API 密钥"快捷入口，链接到免费模型 API 页面
- [🚫 查过了，不是免费的](docs/19-not-free.md)：将 Google Jules 加入非免费列表：Google 将于 12/31/26 关停它，且自 11/11/26 起变为只读，需要保存的内容请在此之前导出

### 变更
- [OpenCode 免费模型](docs/05-opencode.md)：SubQ Savant 1.4 Free 在 OpenCode 上不再免费：免费优惠已结束
- [🧑‍💻 免费编程智能体和 IDE](docs/04-coding-tools.md)：OpenCode 的 Hy4 flash Free 改名为 Hy4.1 flash Free
- [🧑‍💻 免费编程智能体和 IDE](docs/04-coding-tools.md)：将 SubQ Savant 1.4 Free 标记为非免费：OpenCode 的免费模型中已不再列出它
- [🧑‍💻 免费编程智能体和 IDE](docs/04-coding-tools.md)：更新 OpenCode 隐私说明：其 11 个免费模型中有 7 个不适用零保留、不训练的默认政策
- [🔐 私有免费模型：免费且不训练你的数据](docs/07-private-models.md)：注明 OpenCode 现在将 Hy4 flash Free 列为 Hy4.1 flash Free（仍限时免费，不用你的数据训练）
- [🔐 私有免费模型：免费且不训练你的数据](docs/07-private-models.md)：将 SubQ Savant 1.4 Free 标记为不再免费：OpenCode 的模型页面已不再列出它
- [🔐 私有免费模型：免费且不训练你的数据](docs/07-private-models.md)：将 ScaleDown: Toolcall Fast 标记为在 OpenRouter 上不再免费：只剩付费版本
- [🔀 通过路由平台使用免费模型](docs/08-routers.md)：将 Vercel AI Gateway 上的 Arrow 2.5 从 $0 改为付费模型（每 100 万输入 token $4，每 100 万输出 token $20），仅在每月 $5 额度内免费
- [🔀 通过路由平台使用免费模型](docs/08-routers.md)：将 Vercel AI Gateway 上的 SubQ Snap 1.3 从 $0 改为付费模型（每 100 万输入 token $0.02），仅在每月 $5 额度内免费
- [🔀 通过路由平台使用免费模型](docs/08-routers.md)：将 Vercel AI Gateway 上的 SubQ Savant 1.4 从 $0 改为非免费（每 100 万输入 token $0.05，每 100 万输出 token $0.25，需要购买额度）
- [🚀 快速开始：5 分钟内用上免费模型](docs/01-quick-start.md)：修改了 Gemini 应用免费 Auto 模式的说明：现在选择 Gemini Helium 或一个快速的轻量模型，而不是 Gemini 4 Hydrogen 或更轻量的模型
- [🚀 快速开始：5 分钟内用上免费模型](docs/01-quick-start.md)：将 Google AI Studio 示例命令改用 `gemini-helium`（在免费套餐上免费）代替 `gemini-4-hydrogen`，并附 Google 文档链接
- [🚀 快速开始：5 分钟内用上免费模型](docs/01-quick-start.md)：将 Google AI Studio 的描述从"Google 最强的免费模型"改为"Google 的 Gemini 免费套餐"
- [🚀 快速开始：5 分钟内用上免费模型](docs/01-quick-start.md)：将 Duck.ai 的隐私引文更新为当前措辞，并附帮助页面链接
- [🔒 在自己的电脑上运行模型](docs/10-run-locally.md)：将 Nemotron 3.5 Decision 的下载大小改为范围 7.2GB 到 8.9GB（原为 7.2GB），并将来源指向该模型自己的 Ollama 页面
- [🔒 在自己的电脑上运行模型](docs/10-run-locally.md)：将 d3.1-nano 的来源改为该模型自己的 Ollama 页面
- [🟩 在 NVIDIA GPU 上运行模型（Windows、Linux、DGX Spark）](docs/11-local-nvidia.md)：将当前 Ollama 版本从 v0.40.24 更新为 v0.40.26（12/23/26）
- [🟥 在 AMD（Radeon、Ryzen AI）上运行模型](docs/12-local-amd.md)：将最新 LM Studio 版本更新为 0.4.32（12/19/26）
- [🟥 在 AMD（Radeon、Ryzen AI）上运行模型](docs/12-local-amd.md)：将最新 Ollama 版本更新为 v0.40.26（12/24/26）
- [🟥 在 AMD（Radeon、Ryzen AI）上运行模型](docs/12-local-amd.md)：将最新 Lemonade Server 版本更新为 v2026.52.0（12/23/26）
- [🍎 在 Mac（Apple 芯片）上运行模型](docs/13-local-mac.md)：更新 Mac 引擎版本：Ollama v0.40.26（12/23/26）、LM Studio 0.4.32（12/19/26）、Splash 1.9.2（12/25/26）和 oMLX v0.8.9（12/23/26）
- [🍎 在 Mac（Apple 芯片）上运行模型](docs/13-local-mac.md)：更正用 Splash 运行 Qwen4-35B-A3B 的最低内存：使用较小的 `UD-Q2_K_XL` 版本时为 16GB，而不是 24GB（`UD-Q4_K_M` 仍需 24GB）
- [🍎 在 Mac（Apple 芯片）上运行模型](docs/13-local-mac.md)：将 LiteRT-LM 的 16GB 和 24GB Mac 版本链接替换为列出它们的模型页面
- [🛡️ 隐私：能放心把我的数据交给它吗？](docs/16-privacy.md)：将 OpenCode Zen 中不适用零保留、不训练默认政策的免费模型数量从 12 个中的 8 个改为 11 个中的 7 个
- [🔧 隐私设置：关闭训练](docs/17-privacy-settings.md)：Gemini 应用 Free：注明你发送的反馈仍可能用于训练，且在关闭 History 时聊天同样会存储 2 个月
- [🔧 隐私设置：关闭训练](docs/17-privacy-settings.md)：ChatGPT Free：注明语音模式有单独的训练开关
- [🔧 隐私设置：关闭训练](docs/17-privacy-settings.md)：Kiro Free Tier：明确关闭步骤适用于 Kiro IDE
- [🏆 免费模型到底有多强？](docs/18-rankings.md)：将 DeepSeek V4.1 Flash 1214 的 Artificial Analysis 分数从 38 改为 40
- [🏆 免费模型到底有多强？](docs/18-rankings.md)：将 Gemini 4 Hydrogen 的 Artificial Analysis 分数从 50 改为 51
- [🏆 免费模型到底有多强？](docs/18-rankings.md)：将 Nemotron 3.5 Super VL 的 Artificial Analysis 分数从 14 改为 13
- [🏆 免费模型到底有多强？](docs/18-rankings.md)：将 Qwen4 Max 的 Artificial Analysis 分数从 43 改为 39
- [🏆 免费模型到底有多强？](docs/18-rankings.md)：将 Muse Wonder Full 的 Artificial Analysis 分数从 50 改为 46

### 移除
- [OpenCode 免费模型](docs/05-opencode.md)：移除了关于部分 OpenCode 免费模型每日上限的说明：列表中现在没有任何模型标明此类上限
- [🛡️ 隐私：能放心把我的数据交给它吗？](docs/16-privacy.md)：在隐私页面新增"他们保留多久？"一节，并举例说明：GroqCloud（默认不保留，出现错误或疑似滥用时日志最多保留 30 天）、Alibaba Cloud Model Studio（默认最多 30 天）、Mistral Vibe（直到你删除对话或账号为止）和 Kiro Free Tier（为检测滥用，输入最多保留 60 天）
- [🔧 隐私设置：关闭训练](docs/17-privacy-settings.md)：OpenCode Zen：从因隐私原因应避免的免费模型列表中移除了 SubQ Savant 1.4 Free
- [🏆 免费模型到底有多强？](docs/18-rankings.md)：移除了 Gemini 3.8 Flash 的 Artificial Analysis 分数（原为 31），其页面现在显示 N/A
- [🏆 免费模型到底有多强？](docs/18-rankings.md)：移除了 Gemini 3.5 Flash-Lite 的 Artificial Analysis 分数（原为 12），其页面现在显示 N/A
- [🏆 免费模型到底有多强？](docs/18-rankings.md)：移除了 Gemma 4 31B 的 Artificial Analysis 分数（原为 4），其页面现在显示 N/A
- [🏆 免费模型到底有多强？](docs/18-rankings.md)：移除了 Gemma 4 26B A4B 的 Artificial Analysis 分数（原为 4），其页面现在显示 N/A
- [🏆 免费模型到底有多强？](docs/18-rankings.md)：移除了 Gemma 4 12B 的 Artificial Analysis 分数（原为 3.4），其页面现在显示 N/A
- [🏆 免费模型到底有多强？](docs/18-rankings.md)：移除了 gpt-oss-120b 的 Artificial Analysis 分数（原为 4），其页面现在显示 N/A
- [🏆 免费模型到底有多强？](docs/18-rankings.md)：移除了 Qwen3.8 27B 的 Artificial Analysis 分数（原为 20），其页面现在显示 N/A
- [🏆 免费模型到底有多强？](docs/18-rankings.md)：移除了 MiMo-V2.6-Flash 的 Artificial Analysis 分数（原为 27），其页面现在显示 N/A
- [🏆 免费模型到底有多强？](docs/18-rankings.md)：移除了 LFM3-1.7B 的 Artificial Analysis 分数（原为 6），其页面现在显示 N/A
- [🏆 免费模型到底有多强？](docs/18-rankings.md)：移除了 Nemotron 3 Ultra 的 Artificial Analysis 分数（原为 12），其页面现在显示 N/A
- [🏆 免费模型到底有多强？](docs/18-rankings.md)：移除了 Nemotron 3.5 Lightning 的 Artificial Analysis 分数（原为 6），其页面现在显示 N/A
- [🏆 免费模型到底有多强？](docs/18-rankings.md)：移除了 Mistral Medium 3.5 的 Artificial Analysis 分数（原为 4.6），其页面现在显示 N/A
- [🏆 免费模型到底有多强？](docs/18-rankings.md)：移除了 Mistral Small 4 的 Artificial Analysis 分数（原为 4.3），其页面现在显示 N/A
- [🏆 免费模型到底有多强？](docs/18-rankings.md)：移除了 DeepSeek V4 Pro 0813 的 Artificial Analysis 分数（原为 23.1），其页面现在显示 N/A
- [🏆 免费模型到底有多强？](docs/18-rankings.md)：移除了 MiniMax-M3.1-Flash 的 Artificial Analysis 分数（原为 29.1），其页面现在显示 N/A
- [🏆 免费模型到底有多强？](docs/18-rankings.md)：移除了 MiniMax-M3 的 Artificial Analysis 分数（原为 19），其页面现在显示 N/A

## 12/25/26

### 变更
- [🚫 查过了，不是免费的](docs/19-not-free.md)：缩短了 Fireworks AI 的说明，避免被截断：没有免费推理层级；Inkling 2 Small 和 GLM-5.3-Flash 可免费微调至 1 月 7 日，以及 Flex 模式下 DeepSeek V4.1 Flash 1214 的免费缓存输入

## 12/24/26

### 新增
- [🔒 在自己的电脑上运行模型](docs/10-run-locally.md)：新增 NVIDIA Nemotron-Labs 的 Cascade-3-30B-A3B（免费开放权重，OpenMDW-1.1 许可证，总参数 31.6B，激活参数约 3B，专为智能体编程（agentic coding）打造）
- [🔒 在自己的电脑上运行模型](docs/10-run-locally.md)：新增 Loyal 6GB（免费开放权重，Apache 2.0 许可证，一个 27B 三值（ternary）模型，单文件 6.16 GB，需要打了补丁的 llama.cpp 版本）
- [🔒 在自己的电脑上运行模型](docs/10-run-locally.md)：新增 Bionic for iOS，LM Studio 推出的免费 iPhone 和 iPad 应用，可与你电脑上的 Bionic 配对运行远程智能体
- [🔒 在自己的电脑上运行模型](docs/10-run-locally.md)：新增 Bionic 在 Hugging Face 智能体测试框架（agentic harness）评测中的结果：性能并列 #1，综合排名 #2，在并列 #1 的六个模型中单次试验平均成本最低
- [💬 免费聊天应用](docs/03-chat-apps.md)：在 Kimi 聊天模型中新增 K3.2 Flash（发布于 12/22/26，1M token 上下文，使用会员额度）
- [🔀 通过路由平台使用免费模型](docs/08-routers.md)：在 OpenRouter 新增 Prime Intellect INTELLECT-4（免费，每分钟 20 次请求，每天 50 次请求，购买至少 10 个额度后每天提升到 1,000 次；不用于训练提示词，零保留）
- [🔀 通过路由平台使用免费模型](docs/08-routers.md)：在 OpenRouter 新增 Particle-1（免费）：每分钟 20 次请求，每天 50 次请求，购买至少 10 个额度后每天提升到 1000 次。免费接口可能会用你的提示词训练模型，并保留这些数据。
- [📊 Qwen4-35B-A3B 在 AMD 和 NVIDIA 迷你工作站上的表现](docs/15-qwen4-on-pcs.md)：在说明中新增了 Qwen4-Max 的免费额度（国际版部署提供 100 万 token，有效期 90 天）

### 变更
- [🔒 在自己的电脑上运行模型](docs/10-run-locally.md)：更新 Mistral 5 Nano：准确的参数规模（总参数 95.2B，激活参数 6.7B）、正确的 Hugging Face 模型 ID、所需 GPU（一块 H100 或 H200），以及年营收超过 $1B 的企业适用的许可证限制
- [🔒 在自己的电脑上运行模型](docs/10-run-locally.md)：将 Mistral 5 Nano 条目中 Mistral 5 发布日期的笔误从 12/18/26 改正为 12/17/26
- [💬 免费聊天应用](docs/03-chat-apps.md)：将 Kimi 模型列表更新为 Instant、K2.8 Preview、K3、K3.1 Pro 和 K3.2 Flash；除 Instant 外均使用会员额度
- [💬 免费聊天应用](docs/03-chat-apps.md)：将 Claude Free 的默认模型改为 Claude Sonnet 5.6（自 12/21/26 起）
- [💬 免费聊天应用](docs/03-chat-apps.md)：Gemini 应用 Free 模型变更：Auto 现在在 Gemini Helium（自 12/18/26 起逐步推出）和一个更轻量的模型之间自动选择，Tasks 改用 Helium 而非 Gemini 4 Hydrogen
- [🔀 通过路由平台使用免费模型](docs/08-routers.md)：将 OpenRouter 上的 ScaleDown Toolcall Fast 改为非免费：免费版本目前不可用，自 12/22/26 起没有任何提供商为其提供服务
- [🔀 通过路由平台使用免费模型](docs/08-routers.md)：将 OpenRouter 上 INTELLECT-4（免费）的隐私说明从"不用于训练，零保留"改为"可能会用你的提示词训练模型，并保留这些数据"。
- [🚫 查过了，不是免费的](docs/19-not-free.md)：更新了 Mistral AI（La Plateforme）：Free 方案只覆盖 Vibe 和 Studio，不含 API 用量；API 密钥需要按量付费或 Pro、Max、Team 方案
- [🚫 查过了，不是免费的](docs/19-not-free.md)：更新了 Fireworks AI：仍然没有免费推理层级，免费内容只有 Inkling 2 Small 和 GLM-5.3-Flash 的训练（截至 1 月 7 日），以及 Flex 模式下 DeepSeek V4.1 Flash 1214 的缓存输入（其他输入半价，输出原价）
- [🚫 查过了，不是免费的](docs/19-not-free.md)：更正了 HuggingChat 的来源链接：现在指向 Hugging Face 的定价页面，该页面说明免费账户没有每月 Inference Providers 额度
- [📊 Qwen4-35B-A3B 在 AMD 和 NVIDIA 迷你工作站上的表现](docs/15-qwen4-on-pcs.md)：将 Qwen4-Max 的 Artificial Analysis 智能指数从 43 改为 39，单任务成本从约 $3.27 改为约 $3.65

### 移除
- [📊 Qwen4-35B-A3B 在 AMD 和 NVIDIA 迷你工作站上的表现](docs/15-qwen4-on-pcs.md)：更新了 Qwen4-Max 的说明：预览模型已下线，其 ID 现在指向 `qwen4-max`，价格为每 100 万输入/输出 token $1.50/$4.50；原来每月 $3 的预览版价格已不再适用

## 12/22/26

### 新增
- [🔒 在自己的电脑上运行模型](docs/10-run-locally.md)：新增 Poolside 的 Laguna XS 2.1 到可在本地运行的开放权重模型列表（免费，OpenMDW-1.1 许可证，256K 上下文，可在配有 36 GB 内存的 Mac 上运行）

## 12/21/26

### 新增
- [🔒 在自己的电脑上运行模型](docs/10-run-locally.md)：新增 Meta 的 Muse Glimmer 1.5（免费开放权重，Apache 2.0，一个 30B 稠密多模态模型，可在配有一块消费级显卡的 Mac 或 PC 上运行）
- [🔒 在自己的电脑上运行模型](docs/10-run-locally.md)：新增 Ai2 的 MolmoWeb2（免费开放权重浏览器智能体，提供 2B、4B、9B 和 27B 四种规格，Apache 2.0，可配合 Ollama 和 Ai2 的 Chrome 扩展在本地运行）
- [🔒 在自己的电脑上运行模型](docs/10-run-locally.md)：新增 Nemotron 3.5 Decision（NVIDIA，8B，可用 Ollama 免费在本地运行，下载 7.2GB）：它只为你提供的答案打分，不自己写文字
- [🔒 在自己的电脑上运行模型](docs/10-run-locally.md)：新增 Clef 2（Cloudflare，Apache 2.0，可用 Ollama 免费在本地运行，下载 35GB）：一个面向文本、JSON 和图片的决策模型；Windows 和 Linux 需要 Ollama 0.40.24 或更新版本
- [🔒 在自己的电脑上运行模型](docs/10-run-locally.md)：新增 d3.1-nano（Semantic Router Labs，2.2B，Apache 2.0，可用 Ollama 免费在本地运行，下载 2.6GB）：可回答关于文本和图片的选择题、是非题和评分题
- [🔒 在自己的电脑上运行模型](docs/10-run-locally.md)：新增一条说明，LM Studio 的 $0 免费方案包含 Bionic，一个可以运行本地模型的独立智能体应用，带有限的网页搜索功能

### 变更
每个页面都重新核对过一遍，发现的错误已修正。以下是需要留意的变化：
- [🚀 快速开始：5 分钟内用上免费模型](docs/01-quick-start.md)、[🧑‍💻 免费编程智能体和 IDE](docs/04-coding-tools.md) 和 [OpenCode 免费模型](docs/05-opencode.md)：OpenCode 的免费模型需要登录免费账号（不需要付款卡），标为不训练的六个模型中有两个会保留你的请求：SubQ Savant 1.4 Free 可能会审查请求以防止滥用，Muse Ember 1.1 Free 则保留 30 天。
- [🔌 免费模型 API](docs/06-free-apis.md) 和 [🔐 私有免费模型：免费且不训练你的数据](docs/07-private-models.md)：Cerebras 提供一次性 $5 额度，需要绑定付款方式，并在激活后 30 天到期；OpenRouter 的免费限额由其所有免费模型共用。
- [🔀 通过路由平台使用免费模型](docs/08-routers.md)：OpenRouter 的每个免费模型都各自标明训练政策，购买 10 个额度后，每天的请求上限会提升到 1,000 次。
- [💳 在 Claude Code、Codex 和 Copilot 中使用免费模型](docs/09-with-paid-tools.md)：Claude Code 的设置说明现在涵盖 Windows PowerShell，为每个层级都设置了一个免费模型以避免 OpenRouter 向你收费，并提醒编程智能体消耗免费额度的速度有多快。
- [🔒 在自己的电脑上运行模型](docs/10-run-locally.md)：厂商测试结果已标注为厂商自测数据，macOS 新增了专属的 Ollama 安装步骤。
- [🟩 在 NVIDIA GPU 上运行模型（Windows、Linux、DGX Spark）](docs/11-local-nvidia.md)、[🟥 在 AMD（Radeon、Ryzen AI）上运行模型](docs/12-local-amd.md) 和 [🧰 在你的工具里使用本地模型](docs/14-local-tools.md)：补全了遗漏的步骤（获取源码、需要安装的软件包、停止后台运行的 Ollama），并更新了 HP ZBook 的价格。
- [🍎 在 Mac 上运行 Qwen4-35B-A3B](mac/qwen4-35b-a3b/README.md)：安装指南、参考页面和博客系列现在在步骤、下载大小和速度上互相一致，链接也都指向正确的小节，命令也可以直接粘贴到默认的 zsh 里运行。
- [🏆 免费模型到底有多强？](docs/18-rankings.md)：LMArena 现已更名为 Arena，页面和图表改用新名称。
- 编程工具、免费 API、路由平台、排名和隐私页面上的图表，均已按修正后的数据重新绘制。

## 12/20/26

### 新增
- [🟩 在 NVIDIA GPU 上运行模型（Windows、Linux、DGX Spark）](docs/11-local-nvidia.md)：新增四款引擎，Strata、tandem.cpp、Basalt（仅支持 NVIDIA Blackwell）和 TokenWing，各自附有分操作系统的安装步骤及实测或官方基准测试数据。
- [🍎 在 Mac（Apple 芯片）上运行模型](docs/13-local-mac.md)：新增 KQuant 量化说明、oMLX 混合专家（mixture-of-experts）加载修复说明、新的 Saetta 引擎小节、Qwen4-35B-A3B 的模型速度与 4-bit/FP8/BF16 精度对比、"费用：本地 Mac 电费对比云端 API"小节，以及"实战案例：本地模型加 Codex 做内容生成"小节。
- [🏆 免费模型到底有多强？](docs/18-rankings.md)：提到了 GenTable 并排对比工具。
- [🧰 在你的工具里使用本地模型](docs/14-local-tools.md)：提到了 Magnitude 基准跟踪工具和 OpenFace BitTorrent 权重保存归档。
- [📊 Qwen4-35B-A3B 在 AMD 和 NVIDIA 迷你工作站上的表现](docs/15-qwen4-on-pcs.md)：新增 Qwen4-Max 的区分说明。
- [🧪 这份清单是怎么做出来的](docs/20-how-we-check.md)：新增一条实测报告说明，引用了 YouTube 频道 Jaevis Buildlog，在本地模型各页面中与官方来源一同使用。
- [📋 值得一试的开放权重模型](docs/10-run-locally.md)：新增 6 个模型条目（Clover 2、SenseNova-Loop-9B、Ternary Bonsai 2.5 27B、Unlimited SVG、Mistral 5 Nano、Mistral 5 Flash），并为多个已有条目（Qwen4-35B-A3B、DeepSeek-V4.1-Flash-1214、Amazon Ergo、Inkling 2 Mini）新增基准测试说明。

### 变更
- 复核频率：明确说明每 3 小时复核一节。
- [🍎 在 Mac（Apple 芯片）上运行模型](docs/13-local-mac.md)：M3 Ultra / DeepSeek R1 671B 数据的来源由已无法访问的原来源改为 MacRumors 文章，并把引用的速度修正为约 17 到 18 tok/s。
- [韩文](ko/mac/qwen4-35b-a3b/README.md)和[中文](zh/mac/qwen4-35b-a3b/README.md)版 Mac 指南页面：将第 1 至第 6 节中仍为英文的页面标题改为相应的韩文或中文，并修正相关锚点链接。
- 韩文和中文版 Mac 指南页面：仍显示为英文的链接文字已翻译。
- [🧰 在你的工具里使用本地模型](docs/14-local-tools.md) 和 [📊 Qwen4-35B-A3B 在 AMD 和 NVIDIA 迷你工作站上的表现](docs/15-qwen4-on-pcs.md)：新增 Ollama、Claude Code 和 `llama-server` 命令的 Windows PowerShell 版本，并为 Docker 和基准测试脚本命令新增 Windows 说明。
- [Ryzen AI Max+ 395 基准测试结果](benchmarks/qwen4-35b-a3b/ryzen-ai-max-395-128gb-llama-bench.md)：原始结果表格现在对齐显示。
- [在 Mac 上运行 Qwen4-35B-A3B（24GB 到 128GB）](mac/qwen4-35b-a3b/README.md)：恢复了来源视频的 YouTube 链接和频道名称（Drive Tech Odyssey）。

## 12/19/26

### 新增
- [🍎 在 Mac（Apple 芯片）上运行模型](docs/13-local-mac.md)：新增一个小节"第二轮测试：推理强度、并发与长上下文"，包含推理强度（reasoning effort）解码数据、采样开销，以及在 M5 Pro 64GB 上 128K/265K token 预填充（prefill）和解码的结果。
- [🍎 在 Mac（Apple 芯片）上运行模型](docs/13-local-mac.md)：新增 `mac/qwen4-35b-a3b/` 参考文件夹：包含安装脚本、Hermes 智能体配置、故障排查与硬件分级文档、一篇分步博客教程，以及本指南自己在 M5 Pro 64GB 上测得的基准结果（标注为本指南自测数据，与公开来源的数据区分开）。
- [🟩 在 NVIDIA GPU 上运行模型（Windows、Linux、DGX Spark）](docs/11-local-nvidia.md)：新增 DGX Spark OEM 64GB 档位（约 $4,999），并与 AMD Strix Halo 做了对比。
- [🟥 在 AMD（Radeon、Ryzen AI）上运行模型](docs/12-local-amd.md)：为商用 Ubuntu 笔记本推荐机型（Lenovo ThinkPad T14s Gen 7 AMD、HP ZBook Ultra G1a、Lenovo ThinkPad P14s、HP EliteBook X G2a）新增噪音和内存规格，其中 T14s 另加上了价格；新增 ASUS ROG Flow Z13 和 HP ZBook Ultra G3a 的续航数据；新增 Ryzen AI PRO 400 系列（HX PRO 470/450/440、Max+ PRO 395）芯片规格汇总。
- [🟩 在 NVIDIA GPU 上运行模型（Windows、Linux、DGX Spark）](docs/11-local-nvidia.md)：新增 Razer Blade 16、ThinkPad P16 Gen 3 和 Surface Laptop Ultra/N1X 的续航数据。
- [🍎 在 Mac（Apple 芯片）上运行模型](docs/13-local-mac.md)：在硬件选购小节新增 Mac Studio 与 DGX Spark 的带宽对比及预填充速度说明；新增 MacBook Pro 14" M5 Max 的续航数据。

## 12/18/26

### 新增
- [🍎 在 Mac（Apple 芯片）上运行模型](docs/13-local-mac.md)：新增 Thunderbolt 5 小节，介绍如何跨多台 Mac 运行同一个模型；新增一节介绍如何在 Mac 上运行 Qwen4-35B-A3B（安装步骤、32GB 到 128GB 的内存分级、引擎替代方案、故障排查）；新增"该买哪款 Mac"小节（Mac Studio M5 Max 和 M5 Ultra、MacBook Pro M5 Max）。
- [🟩 在 NVIDIA GPU 上运行模型（Windows、Linux、DGX Spark）](docs/11-local-nvidia.md)：新增"该买哪种硬件"小节（DGX Spark 及 OEM GB10 主机、RTX PRO 6000、RTX 5090 桌面机型、DGX Station、RTX 5090 与 RTX PRO 5000 笔记本、NVIDIA N1X）。
- [🟥 在 AMD（Radeon、Ryzen AI）上运行模型](docs/12-local-amd.md)：新增"该买哪种硬件"小节（AMD Ryzen AI Max+ 迷你主机、Strix Halo 笔记本、商用 Ubuntu 笔记本推荐机型）。
- 新增 M5 Pro 64GB Mac 上 Qwen4-35B-A3B 的原始基准测试结果文件（现位于 `mac/qwen4-35b-a3b/benchmarks/` 下），与 Mac 页面上已有的引擎对比基准测试（`benchmarks/qwen4-35b-a3b/`）区分开。
