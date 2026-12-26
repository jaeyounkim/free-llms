# 更新日志

本站面向读者的内容更新，按日期从新到旧排列。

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
