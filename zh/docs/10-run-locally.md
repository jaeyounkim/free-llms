[🏠 首页](../README.md) · [◀ 在 Claude Code、Codex 和 Copilot 中使用免费模型](09-with-paid-tools.md) · [在 NVIDIA GPU 上运行模型（Windows、Linux、DGX Spark）▶](11-local-nvidia.md)

# 🔒 在自己的电脑上运行模型

唯一完全私密的方案：下载一个[开放权重（open-weight）](02-glossary.md#开放权重open-weights)模型，自己运行。数据不会发往任何地方，除了你自己的硬件之外没有使用限制。

![按厂商和参数规模划分的可在本地运行的开放权重模型](../images/local_models.png)

```mermaid
flowchart LR
  D["下载一次<br/>（Ollama 或 LM Studio）"] --> M["模型在<br/>你的电脑上运行"] --> Y(["回答只留在<br/>你的电脑上 🔒"])
```

> 📑 **本页内容：** [▶️ 2 步开始](#%EF%B8%8F-2-步开始) · [🖥️ 按你的电脑逐步操作](#%EF%B8%8F-按你的电脑逐步操作) · [📋 值得一试的开放权重模型](#-值得一试的开放权重模型)

## ▶️ 2 步开始

- <img src="../images/logos/ollama.png" width="20" height="20" alt=""> **Ollama**（[README](https://github.com/ollama/ollama)）
  1. 安装。
     - macOS：从 [ollama.com/download](https://ollama.com/download) 安装并打开应用。也可以运行 `brew install ollama`，再运行 `ollama serve` 并让它保持运行，然后在第二个终端标签页里做第 2 步。
     - Linux：`curl -fsSL https://ollama.com/install.sh | sh`。
     - Windows（PowerShell）：`irm https://ollama.com/install.ps1 | iex`。
  2. 运行模型：`ollama run gpt-oss:20b`、`ollama run gemma4` 或 `ollama run qwen3.8`。
     - 在每个模型的[库页面](https://ollama.com/library)上，选择适合自己内存大小的版本。
     - 要退出聊天，输入 `/bye`（[快速开始](https://docs.ollama.com/quickstart)）。
  - 想让 Ollama 只在本地运行？关闭它的云端功能，然后重启 Ollama。关闭后将无法使用云端模型和网页搜索（[Ollama FAQ](https://docs.ollama.com/faq)）。
    - macOS 应用：运行 `launchctl setenv OLLAMA_NO_CLOUD 1`。
    - Linux 服务：运行 `systemctl edit ollama.service`，在 `[Service]` 下添加 `Environment="OLLAMA_NO_CLOUD=1"`，然后运行 `systemctl daemon-reload` 和 `systemctl restart ollama`。
    - Windows：从任务栏退出 Ollama，在 Settings（设置，Windows 11）或 Control Panel（控制面板，Windows 10）中搜索 "environment variables"（环境变量），为你的账户添加 `OLLAMA_NO_CLOUD`，值为 `1`，然后重新启动 Ollama。

- <img src="../images/logos/lm-studio.png" width="20" height="20" alt=""> **LM Studio**（[文档](https://lmstudio.ai/docs/app/basics/download-model)）
  1. 从 [lmstudio.ai](https://lmstudio.ai/download) 下载 LM Studio。
  2. 打开 **Discover**（macOS 上按 ⌘ + 2，Windows 和 Linux 上按 Ctrl + 2，见[文档](https://lmstudio.ai/docs/app/basics/download-model)），搜索 Gemma 或 Qwen 这类模型，选择一个 4 位（4-bit）或更高位数的版本下载并加载。
     - "4-bit" 表示模型文件经过量化（quantization）压缩，体积更小，但质量会有一些损失。
  - 可选：$0 的 Free 方案还包含 Bionic，这是一个[独立的智能体应用](https://lmstudio.ai/docs/bionic)，可以运行本地模型（llama.cpp 和 MLX），并带有有限的网页搜索功能（见 [LM Studio 定价](https://lmstudio.ai/pricing)）。
    - 在 Hugging Face 的智能体测试（agentic harness evaluation）中，Bionic 性能并列第 1（总排名第 2），在六个并列第一的产品中平均每次试验成本最低（[LM Studio 博客，12/18/26](https://lmstudio.ai/blog/bionic-harness-leaderboard)）。
    - [Bionic for iOS](https://lmstudio.ai/blog/bionic-ios)（12/22/26）是一款可免费下载的 iPhone 和 iPad 应用（[App Store](https://apps.apple.com/us/app/bionic-by-lm-studio/id6819310922)），可与电脑上的 Bionic 配对运行远程智能体。

- **需要多大的机器？**
  - gpt-oss-20b 在 16 GB 内存以内即可运行。
  - gpt-oss-120b 可在单张 80 GB 显卡上运行（[Ollama 上的 gpt-oss](https://ollama.com/library/gpt-oss)）。

- **什么是"决策模型"（decision model）？** 下面有些模型不能聊天。你给它一段文字和一个是非题或选择题，它会返回每个答案的概率（[Ollama 上的示例](https://ollama.com/library/pplx-decider-flash)）。

## 🖥️ 按你的电脑逐步操作

| 你的电脑 | 指南 |
|---|---|
| 带 NVIDIA GPU 的 Windows 或 Linux PC，或 DGX Spark | [NVIDIA 指南](11-local-nvidia.md)：驱动、安装、GPU 设置 |
| Radeon GPU、Ryzen AI Max+ 或 Ryzen AI 笔记本电脑 | [AMD 指南](12-local-amd.md)：驱动或 ROCm、安装、内存设置 |
| 搭载 Apple 芯片的 Mac（M1 或更新） | [Mac 指南](13-local-mac.md)：安装、内存限制、引擎 |

- 模型运行起来之后：[把你的工具连接上去](14-local-tools.md)（OpenCode、VS Code、聊天界面）。
- 深入了解一个模型：[Qwen4-35B-A3B 在 AMD 和 NVIDIA 迷你工作站上的表现](15-qwen4-on-pcs.md)，两款 128GB 迷你主机的速度对比。

## 📋 值得一试的开放权重模型

**本清单（共 68 项）：**

- 🔒 [Qwen4-35B-A3B](#qwen4-35b-a3b)：由 Qwen（阿里巴巴）提供
- 🔒 [Qwen3.8-2.4T-A95B](#qwen38-24t-a95b)：由 Qwen（阿里巴巴）提供
- 🔒 [Qwen3.8-27B](#qwen38-27b)：由 Qwen（阿里巴巴）提供
- 🔒 [Gemma 4 12B-it](#-gemma-4-12b-it)：由 Google（Gemma）提供
- 🔒 [Gemma 4 31B-it](#-gemma-4-31b-it)：由 Google（Gemma）提供
- 🔒 [Gemma 4 26B-A4B-it](#-gemma-4-26b-a4b-it)：由 Google（Gemma）提供
- 🔒 [Llama 4 Maverick 17B-128E-Instruct](#-llama-4-maverick-17b-128e-instruct)：由 Meta（Llama）提供
- 🔒 [Llama 4 Scout 17B-16E-Instruct](#-llama-4-scout-17b-16e-instruct)：由 Meta（Llama）提供
- 🔒 [Mistral Large 4 1T-A52B](#-mistral-large-4-1t-a52b)：由 Mistral AI 提供
- 🔒 [Mistral Medium 3.5 128B](#-mistral-medium-35-128b)：由 Mistral AI 提供
- 🔒 [Mistral Small 4 119B-2603](#-mistral-small-4-119b-2603)：由 Mistral AI 提供
- 🔒 [DeepSeek-V4.1-Flash-1214](#-deepseek-v41-flash-1214)：由 DeepSeek 提供
- 🔒 [DeepSeek-V4-Pro-0813](#-deepseek-v4-pro-0813)：由 DeepSeek 提供
- 🔒 [GLM-5.4](#-glm-54)：由 Z.ai（GLM）提供
- 🔒 [GLM-5.3](#-glm-53)：由 Z.ai（GLM）提供
- 🔒 [GLM-5.3-Flash](#-glm-53-flash)：由 Z.ai（GLM）提供
- 🔒 [gpt-oss-120b](#-gpt-oss-120b)：由 OpenAI（gpt-oss）提供
- 🔒 [gpt-oss-20b](#-gpt-oss-20b)：由 OpenAI（gpt-oss）提供
- 🔒 [Nemotron 3.5 Bolt E2B](#-nemotron-35-bolt-e2b)：由 NVIDIA（Nemotron）提供
- 🔒 [Nemotron 3.5 Bolt 74B-A9B](#-nemotron-35-bolt-74b-a9b)：由 NVIDIA（Nemotron）提供
- 🔒 [Nemotron 3.5 Bolt E4B](#-nemotron-35-bolt-e4b)：由 NVIDIA（Nemotron）提供
- 🔒 [Aion 1.0 Instruct 2.3B](#-aion-10-instruct-23b)：由 Microsoft（Phi/Aion）提供
- 🔒 [Phi-4-mini-instruct](#-phi-4-mini-instruct)：由 Microsoft（Phi/Aion）提供
- 🔒 [Kimi K3.1 Pro](#-kimi-k31-pro)：由 Moonshot AI 提供
- 🔒 [MiniMax M3.1 Flash](#minimax-m31-flash)：由 MiniMax AI 提供
- 🔒 [MiMo V2.6 Pro MOPD](#mimo-v26-pro-mopd)：由 Xiaomi（MiMo）提供
- 🔒 [MiMo V2.6 Flash MOPD](#mimo-v26-flash-mopd)：由 Xiaomi（MiMo）提供
- 🔒 [LFM3-1.7B](#lfm3-17b)：由 Liquid AI 提供
- 🔒 [LFM2.5-24B-A2B](#lfm25-24b-a2b)：由 Liquid AI 提供
- 🔒 [Granite 4.2 30B](#granite-42-30b)：由 IBM（Granite）提供
- 🔒 [Granite 4.2 8B](#granite-42-8b)：由 IBM（Granite）提供
- 🔒 [Granite 4.2 3B](#granite-42-3b)：由 IBM（Granite）提供
- 🔒 [Olmo 3.1 32B Instruct](#olmo-31-32b-instruct)：由 Allen Institute for AI（OLMo）提供
- 🔒 [Olmo 3-7B Instruct](#olmo-3-7b-instruct)：由 Allen Institute for AI（OLMo）提供
- 🔒 [Olmo 3.1 32B Think](#olmo-31-32b-think)：由 Allen Institute for AI（OLMo）提供
- 🔒 [Nemotron 3 Ultra 550B-A55B](#-nemotron-3-ultra-550b-a55b)：由 NVIDIA（Nemotron）提供
- 🔒 [Amazon Ergo](#-amazon-ergo)：由 Amazon（FMR）提供
- 🔒 [Hy4](#hy4)：由 Tencent（Hy）提供
- 🔒 [Inkling 2 Mini](#inkling-2-mini)：由 Thinking Machines Lab 提供
- 🔒 [Molmo3-8B](#molmo3-8b)：由 Allen Institute for AI（Ai2）提供
- 🔒 [Clover 2](#clover-2)：由 Kitani AI 提供
- 🔒 [SenseNova-Loop-9B](#sensenova-loop-9b)：由 SenseNova（SenseTime）提供
- 🔒 [Ternary Bonsai 2.5 27B](#ternary-bonsai-25-27b)：由 PrismML 提供
- 🔒 [Unlimited SVG](#unlimited-svg)：由 Baidu 提供
- 🔒 [Mistral 5 Nano](#-mistral-5-nano)：由 Mistral AI 提供
- 🔒 [Mistral 5 Flash](#-mistral-5-flash)：由 Mistral AI 提供
- 🔒 [Muse Glimmer 1.5](#-muse-glimmer-15)：由 Meta（Muse）提供
- 🔒 [MolmoWeb2](#molmoweb2)：由 Allen Institute for AI（Ai2）提供
- 🔒 [Nemotron 3.5 Decision](#-nemotron-35-decision)：由 NVIDIA（Nemotron）提供
- 🔒 [Clef 2](#-clef-2)：由 Cloudflare（Clef）提供
- 🔒 [d3.1-nano](#d31-nano)：由 Semantic Router Labs 提供
- 🔒 [Laguna XS 2.1](#laguna-xs-21)：由 Poolside 提供
- 🔒 [Nemotron-Labs Cascade-3-30B-A3B](#-nemotron-labs-cascade-3-30b-a3b)：由 NVIDIA（Nemotron）提供
- 🔒 [Loyal 6GB](#loyal-6gb)：由 Loyal AI 提供
- 🔒 [Flint 1.1](#flint-11)：由 Recursive 提供
- 🔒 [Ripple-65B Preview](#ripple-65b-preview)：由 Ricursive Intelligence 提供
- 🔒 [Inkling 2 Small](#inkling-2-small)：由 Thinking Machines Lab 提供
- 🔒 [MedGemma 2](#-medgemma-2)：由 Google（Gemma）提供
- 🔒 [pplx-decider](#-pplx-decider)：由 Perplexity 提供
- 🔒 [pplx-decider-flash](#-pplx-decider-flash)：由 Perplexity 提供
- 🔒 [AutoTrust Jev](#autotrust-jev)：由 AutoTrust 提供
- 🔒 [Hy4.1 flash](#hy41-flash)：由 Tencent（Hy）提供
- 🔒 [Agent-Venus-35BA3B](#agent-venus-35ba3b)：由 Ant Group（inclusionAI）提供
- 🔒 [Agent-Venus-125BA6B](#agent-venus-125ba6b)：由 Ant Group（inclusionAI）提供
- 🔒 [INTELLECT-4](#intellect-4)：由 Prime Intellect 提供
- 🔒 [Beam 1.0](#beam-10)：由 Reflection 提供
- 🔒 [Nemotron-Labs Dory2.0-4B](#-nemotron-labs-dory20-4b)：由 NVIDIA（Nemotron）提供
- 🔒 [Neutrino-2](#neutrino-2)：由 Fermion Research 提供

### [Qwen4-35B-A3B](https://huggingface.co/Qwen/Qwen4-35B-A3B)

<sub>由 [Qwen（阿里巴巴）](https://qwen.ai/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0；允许商用，无限制
- 💻 **硬件需求：**
  - 规模：总计 35B，激活 3B（MoE，混合专家）；另有 20B n-gram 嵌入和 2B MTP
  - 原生上下文 1,048,576 token
  - 据官方模型卡片：DeepSWE 得分 61.8（此前为 58.7），HealthBench 得分 47.4（此前为 34.8），在 12 个官方对比图表中有 6 个排名第 1，详见 [Jaevis Buildlog 12/4/26 的视频](https://www.youtube.com/watch?v=nHqY_HgkicU)（Jaevis Buildlog，12/4/26）
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/Qwen/Qwen4-35B-A3B)

### [Qwen3.8-2.4T-A95B](https://huggingface.co/Qwen/Qwen3.8-2.4T-A95B)

<sub>由 [Qwen（阿里巴巴）](https://qwen.ai/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Qwen3.8-Max License（定制条款，MIT 风格）；允许商用，但 12 个月内营收超过 US$50M 的"模型即服务"（Model-as-a-Service）或 AI 编程/办公助手业务需向 Qwen 另行取得授权，月活跃用户超过 100M 或月营收超过 US$20M 的产品必须展示模型名称
- 💻 **硬件需求：**
  - 规模：总计 2.4T，激活 95B（MoE）
  - 原生上下文 262,144 token，可扩展至 1,010,000
  - 显存（VRAM）远超消费级硬件
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/Qwen/Qwen3.8-2.4T-A95B)

### [Qwen3.8-27B](https://huggingface.co/Qwen/Qwen3.8-27B)

<sub>由 [Qwen（阿里巴巴）](https://qwen.ai/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0；允许商用，无限制
- 💻 **硬件需求：** 规模：总计 27B（稠密模型，dense）；原生上下文 262,144 token，可扩展至 1,000,000
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/Qwen/Qwen3.8-27B)

### <img src="../images/logos/google.png" width="20" height="20" alt=""> [Gemma 4 12B-it](https://huggingface.co/google/gemma-4-12B-it)

<sub>由 [Google（Gemma）](https://deepmind.google/models/gemma/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0（Google 的 Gemma 4 许可证页面即 Apache License 2.0）；允许商用，无限制
- 💻 **硬件需求：** 规模：总计 11.95B（稠密模型）；上下文 256K token
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/google/gemma-4-12B-it)

### <img src="../images/logos/google.png" width="20" height="20" alt=""> [Gemma 4 31B-it](https://huggingface.co/google/gemma-4-31B-it)

<sub>由 [Google（Gemma）](https://deepmind.google/models/gemma/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0（Google 的 Gemma 4 许可证页面即 Apache License 2.0）；允许商用，无限制
- 💻 **硬件需求：** 规模：总计 30.7B（稠密模型）；上下文 256K token
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/google/gemma-4-31B-it)

### <img src="../images/logos/google.png" width="20" height="20" alt=""> [Gemma 4 26B-A4B-it](https://huggingface.co/google/gemma-4-26B-A4B-it)

<sub>由 [Google（Gemma）](https://deepmind.google/models/gemma/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0（Google 的 Gemma 4 许可证页面即 Apache License 2.0）；允许商用，无限制
- 💻 **硬件需求：** 规模：总计 25.2B，激活 3.8B（MoE）；上下文 256K token
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/google/gemma-4-26B-A4B-it)

### <img src="../images/logos/meta.png" width="20" height="20" alt=""> [Llama 4 Maverick 17B-128E-Instruct](https://huggingface.co/meta-llama/Llama-4-Maverick-17B-128E-Instruct)

<sub>由 [Meta（Llama）](https://dev.meta.ai/llama/models/llama-4) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载（受限访问，需先同意条款）并在本地运行；许可证 Llama 4 Community License；允许商用，但月活跃用户超过 700M 的公司需向 Meta 另行取得授权
- 💻 **硬件需求：** 规模：总计 400B，激活 17B（MoE，128 个专家）；上下文 1M token
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/meta-llama/Llama-4-Maverick-17B-128E-Instruct)

### <img src="../images/logos/meta.png" width="20" height="20" alt=""> [Llama 4 Scout 17B-16E-Instruct](https://huggingface.co/meta-llama/Llama-4-Scout-17B-16E-Instruct)

<sub>由 [Meta（Llama）](https://dev.meta.ai/llama/models/llama-4) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载（受限访问，需先同意条款）并在本地运行；许可证 Llama 4 Community License；允许商用，但月活跃用户超过 700M 的公司需向 Meta 另行取得授权
- 💻 **硬件需求：** 规模：总计 109B，激活 17B（MoE，16 个专家）；上下文 10M token
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/meta-llama/Llama-4-Scout-17B-16E-Instruct)

### <img src="../images/logos/mistral.png" width="20" height="20" alt=""> [Mistral Large 4 1T-A52B](https://huggingface.co/mistralai/Mistral-Large-4-1T-A52B)

<sub>由 [Mistral AI](https://mistral.ai/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Mistral Ecosystem Open-Weight License（MIT 改版）；允许商用，但经营"模型即服务"业务的公司需向 Mistral 另行取得商业许可
- 💻 **硬件需求：** 规模：约 1T 总计，含嵌入约 52B 激活（不含嵌入 49B），MoE；上下文 1M token
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/mistralai/Mistral-Large-4-1T-A52B)

### <img src="../images/logos/mistral.png" width="20" height="20" alt=""> [Mistral Medium 3.5 128B](https://huggingface.co/mistralai/Mistral-Medium-3.5-128B)

<sub>由 [Mistral AI](https://mistral.ai/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Modified MIT（Mistral）；仅当公司全球月营收不超过 $20M 时允许商用，否则需向 Mistral 取得商业许可
- 💻 **硬件需求：** 规模：总计 128B（稠密模型）；按卡片说明上下文 256k
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/mistralai/Mistral-Medium-3.5-128B)

### <img src="../images/logos/mistral.png" width="20" height="20" alt=""> [Mistral Small 4 119B-2603](https://huggingface.co/mistralai/Mistral-Small-4-119B-2603)

<sub>由 [Mistral AI](https://mistral.ai/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0；允许商用，无限制
- 💻 **硬件需求：** 规模：总计 119B，激活 6.5B（MoE，128 个专家，每个 token 激活 4 个）；上下文 256k
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/mistralai/Mistral-Small-4-119B-2603)

### <img src="../images/logos/deepseek.png" width="20" height="20" alt=""> [DeepSeek-V4.1-Flash-1214](https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash-1214)

<sub>由 [DeepSeek](https://www.deepseek.com/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 MIT；允许商用，无限制
- 💻 **硬件需求：**
  - 规模：卡片未说明（Hugging Face 文件元数据显示约 763B 参数）
  - MoE，权重为 FP8/INT8
  - 按 config.json 上下文 1,048,576 token
  - 12/14/26 的检查点更新（"1214"，架构和规模与上一版本相同）新增了并行工具调用，并在同样价格下提升了基准分数：Terminal-Bench 4.1 从 39.2 提升到 61.1，OSWorld V2.1 从 74.9 提升到 83.3（82 项离线任务），THU-ResearchMath 从 42.7 提升到 65.7，SWE-sweep 从 4.9 提升到 13.1，据 [DeepSeek 12/14/26 的发布说明](https://api-docs.deepseek.com/news/news261214/)，详见 [Jaevis Buildlog 12/15/26 的视频](https://www.youtube.com/watch?v=JBfgGwIc8ME)（Jaevis Buildlog，12/15/26）
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash-1214)

### <img src="../images/logos/deepseek.png" width="20" height="20" alt=""> [DeepSeek-V4-Pro-0813](https://huggingface.co/deepseek-ai/DeepSeek-V4-Pro-0813)

<sub>由 [DeepSeek](https://www.deepseek.com/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 MIT；允许商用，无限制
- 💻 **硬件需求：**
  - 规模：卡片未说明（Hugging Face 文件元数据显示约 1.65T 参数）
  - MoE，权重为 FP8/INT8
  - 按 config.json 上下文 1,048,576 token
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/deepseek-ai/DeepSeek-V4-Pro-0813)

### <img src="../images/logos/zai.png" width="20" height="20" alt=""> [GLM-5.4](https://huggingface.co/zai-org/GLM-5.4)

<sub>由 [Z.ai（GLM）](https://z.ai) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 GLM-5.4 License（定制条款，MIT 风格）；允许商用，但 12 个月内营收超过 $1B 的"模型即服务"运营商必须通过 Z.AI 的安全审查
- 💻 **硬件需求：**
  - 规模：约 754B 参数（Hugging Face 元数据），Loop Transformer
  - 本仓库为 MXFP8 权重，BF16 权重在 zai-org/GLM-5.4-BF16
  - 按 [config.json](https://huggingface.co/zai-org/GLM-5.4/raw/main/config.json) 上下文 1,048,576 token
  - 远超消费级硬件能力
  - 许可证条款：[GLM-5.4 License text](https://huggingface.co/zai-org/GLM-5.4/raw/main/LICENSE)
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/zai-org/GLM-5.4)

### <img src="../images/logos/zai.png" width="20" height="20" alt=""> [GLM-5.3](https://huggingface.co/zai-org/GLM-5.3)

<sub>由 [Z.ai（GLM）](https://z.ai) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 GLM-5.3 License（定制条款，MIT 风格）；允许商用，但 12 个月内营收超过 $10B 的"模型即服务"运营商必须通过 Z.AI 的安全审查
- 💻 **硬件需求：**
  - 规模：卡片未说明（Hugging Face 元数据约 753B 参数，MoE）
  - 本仓库为 FP8 权重，完整 BF16 权重在 zai-org/GLM-5.3-BF16
  - 按 config.json 上下文 1,048,576 token
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/zai-org/GLM-5.3)

### <img src="../images/logos/zai.png" width="20" height="20" alt=""> [GLM-5.3-Flash](https://huggingface.co/zai-org/GLM-5.3-Flash)

<sub>由 [Z.ai（GLM）](https://z.ai) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 MIT；允许商用，无限制
- 💻 **硬件需求：**
  - 规模：总计 320B，激活 18B（MoE，原生多模态）
  - 本仓库为 FP8 权重，BF16 权重在 zai-org/GLM-5.3-Flash-BF16
  - 按 config.json 上下文 1,048,576 token
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/zai-org/GLM-5.3-Flash)

### <img src="../images/logos/openai.png" width="20" height="20" alt=""> [gpt-oss-120b](https://huggingface.co/openai/gpt-oss-120b)

<sub>由 [OpenAI（gpt-oss）](https://openai.com/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0；允许商用，无限制
- 💻 **硬件需求：**
  - 规模：总计 117B，激活 5.1B（MoE，按 OpenAI 公布的规格）
  - 上下文 128k（按 config.json 为 131,072 token；卡片未说明）
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/openai/gpt-oss-120b)

### <img src="../images/logos/openai.png" width="20" height="20" alt=""> [gpt-oss-20b](https://huggingface.co/openai/gpt-oss-20b)

<sub>由 [OpenAI（gpt-oss）](https://openai.com/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0；允许商用，无限制
- 💻 **硬件需求：**
  - 规模：总计 21B，激活 3.6B（MoE，按 OpenAI 公布的规格）
  - 上下文 128k（按 config.json 为 131,072 token；卡片未说明）
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/openai/gpt-oss-20b)

### <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> [Nemotron 3.5 Bolt E2B](https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-E2B-BF16)

<sub>由 [NVIDIA（Nemotron）](https://www.nvidia.com/en-us/ai-data-science/foundation-models/nemotron/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 OpenMDW 1.1；允许商用（卡片说明：可用于商业或非商业用途）
- 💻 **硬件需求：** 规模：总计 5B（有效 2B），基于 Google gemma-4-E2B-it 微调；上下文最多输入 64K、输出 64K token
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-E2B-BF16)

### <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> [Nemotron 3.5 Bolt 74B-A9B](https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-74B-A9B-BF16)

<sub>由 [NVIDIA（Nemotron）](https://www.nvidia.com/en-us/ai-data-science/foundation-models/nemotron/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 OpenMDW 1.1；允许商用（卡片说明：可用于商业或非商业用途）
- 💻 **硬件需求：** 规模：总计 74B，激活 9B（MoE，衍生自 Nemotron-3.5-Super-VL-120B-A12B）；上下文最多 256K token
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-74B-A9B-BF16)

### <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> [Nemotron 3.5 Bolt E4B](https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-E4B-BF16)

<sub>由 [NVIDIA（Nemotron）](https://www.nvidia.com/en-us/ai-data-science/foundation-models/nemotron/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 OpenMDW 1.1；允许商用（卡片说明：可用于商业或非商业用途）
- 💻 **硬件需求：** 规模：总计 8B（有效 4B），基于 Google gemma-4-E4B-it 微调；上下文最多输入 64K、输出 64K token
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-E4B-BF16)

### <img src="../images/logos/microsoft.png" width="20" height="20" alt=""> [Aion 1.0 Instruct 2.3B](https://huggingface.co/microsoft/Aion-1.0-Instruct-2.3B)

<sub>由 [Microsoft（Phi/Aion）](https://www.microsoft.com/en-us/ai) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 MIT；允许商用，无限制
- 💻 **硬件需求：** 规模：总计 2.3B（稠密模型）；按卡片说明上下文 32k
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/microsoft/Aion-1.0-Instruct-2.3B)

### <img src="../images/logos/microsoft.png" width="20" height="20" alt=""> [Phi-4-mini-instruct](https://huggingface.co/microsoft/Phi-4-mini-instruct)

<sub>由 [Microsoft（Phi/Aion）](https://www.microsoft.com/en-us/ai) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 MIT；允许商用，无限制
- 💻 **硬件需求：** 规模：总计 3.8B（稠密模型）；上下文 128K token
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/microsoft/Phi-4-mini-instruct)

### <img src="../images/logos/moonshot.png" width="20" height="20" alt=""> [Kimi K3.1 Pro](https://huggingface.co/moonshotai/Kimi-K3.1-Pro)

<sub>由 [Moonshot AI](https://www.moonshot.ai/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Kimi K3.1-Pro License（定制条款，MIT 风格）；允许商用，但 12 个月内营收超过 $20M 的"模型即服务"运营商需与 Moonshot 另行签约，月活跃用户超过 100M 或月营收超过 $20M 的产品必须展示 "Kimi K3.1-Pro"
- 💻 **硬件需求：**
  - 规模：总计 2.8T，激活 104B（MoE）
  - 上下文 1,048,576 token
  - 权重为 MXFP4，激活为 MXFP8（量化感知训练，quantization-aware training）
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/moonshotai/Kimi-K3.1-Pro)

### [MiniMax M3.1 Flash](https://huggingface.co/MiniMaxAI/MiniMax-M3.1-Flash)

<sub>由 [MiniMax AI](https://www.minimax.io/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 MiniMax Community License；如果展示 "Built with MiniMax M3.1-Flash" 并向 MiniMax 发送一次性通知即允许商用；年营收超过 $20M 的产品需事先获得 MiniMax 书面授权
- 💻 **硬件需求：** 规模：约 428B 总计，激活 23B（MoE，原生多模态）；上下文最多 1,000,000 token
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/MiniMaxAI/MiniMax-M3.1-Flash)

### [MiMo V2.6 Pro MOPD](https://huggingface.co/XiaomiMiMo/MiMo-V2.6-Pro-MOPD)

<sub>由 [Xiaomi（MiMo）](https://mimo.xiaomi.com/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 MIT；允许商用，无限制
- 💻 **硬件需求：** 规模：总计 1.02T，激活 42B（MoE）；上下文 1M token
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/XiaomiMiMo/MiMo-V2.6-Pro-MOPD)

### [MiMo V2.6 Flash MOPD](https://huggingface.co/XiaomiMiMo/MiMo-V2.6-Flash-MOPD)

<sub>由 [Xiaomi（MiMo）](https://mimo.xiaomi.com/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 MIT；允许商用，无限制
- 💻 **硬件需求：** 规模：总计 309B，激活 15B（MoE）；上下文 1M token
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/XiaomiMiMo/MiMo-V2.6-Flash-MOPD)

### [LFM3-1.7B](https://huggingface.co/LiquidAI/LFM3-1.7B)

<sub>由 [Liquid AI](https://www.liquid.ai) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 LFM Open License v1.0；仅年营收低于 US$10M 的实体允许商用（更大的公司需另行取得许可）；非商业和研究用途免费
- 💻 **硬件需求：** 规模：总计 1.7B（稠密模型，面向边缘设备优化）；上下文 256K token（262,144）
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/LiquidAI/LFM3-1.7B)

### [LFM2.5-24B-A2B](https://huggingface.co/LiquidAI/LFM2.5-24B-A2B)

<sub>由 [Liquid AI](https://www.liquid.ai) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 LFM Open License v1.0；仅年营收低于 US$10M 的实体允许商用（更大的公司需另行取得许可）；非商业和研究用途免费
- 💻 **硬件需求：** 规模：总计 24.0B，激活 2.45B（MoE，端侧推理模型）；上下文 131,072 token
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/LiquidAI/LFM2.5-24B-A2B)

### [Granite 4.2 30B](https://huggingface.co/ibm-granite/granite-4.2-30b)

<sub>由 [IBM（Granite）](https://www.ibm.com/granite) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0；允许商用，无限制
- 💻 **硬件需求：** 规模：总计 30B（推理/思考/工具调用模型）；原生上下文 128K，长上下文可扩展至 512K
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/ibm-granite/granite-4.2-30b)

### [Granite 4.2 8B](https://huggingface.co/ibm-granite/granite-4.2-8b)

<sub>由 [IBM（Granite）](https://www.ibm.com/granite) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0；允许商用，无限制
- 💻 **硬件需求：** 规模：总计 8B（推理/思考/工具调用模型）；原生上下文 128K，长上下文可扩展至 512K
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/ibm-granite/granite-4.2-8b)

### [Granite 4.2 3B](https://huggingface.co/ibm-granite/granite-4.2-3b)

<sub>由 [IBM（Granite）](https://www.ibm.com/granite) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0；允许商用，无限制
- 💻 **硬件需求：** 规模：总计 3B（推理/思考/工具调用模型）；原生上下文 128K，长上下文可扩展至 512K
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/ibm-granite/granite-4.2-3b)

### [Olmo 3.1 32B Instruct](https://huggingface.co/allenai/Olmo-3.1-32B-Instruct)

<sub>由 [Allen Institute for AI（OLMo）](https://allenai.org) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0；允许商用，无限制
- 💻 **硬件需求：** 规模：总计 32B（稠密模型）；按 config.json 上下文 65,536 token（卡片未说明）
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/allenai/Olmo-3.1-32B-Instruct)

### [Olmo 3-7B Instruct](https://huggingface.co/allenai/Olmo-3-7B-Instruct)

<sub>由 [Allen Institute for AI（OLMo）](https://allenai.org) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0；允许商用，无限制
- 💻 **硬件需求：** 规模：总计 7B（稠密模型）；按 config.json 上下文 65,536 token（卡片未说明）
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/allenai/Olmo-3-7B-Instruct)

### [Olmo 3.1 32B Think](https://huggingface.co/allenai/Olmo-3.1-32B-Think)

<sub>由 [Allen Institute for AI（OLMo）](https://allenai.org) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0；允许商用，无限制
- 💻 **硬件需求：** 规模：总计 32B（稠密模型，推理调优）；按 config.json 上下文 65,536 token（卡片未说明）
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/allenai/Olmo-3.1-32B-Think)

### <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> [Nemotron 3 Ultra 550B-A55B](https://huggingface.co/nvidia/NVIDIA-Nemotron-3-Ultra-550B-A55B-BF16)

<sub>由 [NVIDIA（Nemotron）](https://www.nvidia.com/en-us/ai-data-science/foundation-models/nemotron/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 OpenMDW 1.1；允许商用（卡片说明：可用于商业和非商业用途）
- 💻 **硬件需求：** 规模：总计 550B，激活 55B（混合 Mamba-2/LatentMoE 架构）；上下文最多 1M token；显存（VRAM）远超消费级硬件
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/nvidia/NVIDIA-Nemotron-3-Ultra-550B-A55B-BF16)

### <img src="../images/logos/aws.png" width="20" height="20" alt=""> [Amazon Ergo](https://huggingface.co/Amazon-FMR/Ergo)

<sub>由 [Amazon（FMR）](https://huggingface.co/Amazon-FMR) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Amazon Ergo Open-Weights License（定制条款）；允许商用，但任何 12 个月内合计总营收超过 US$20,000,000 的"模型即服务"业务（向第三方提供该模型的 API 或托管访问）需与 Amazon 另行签订书面协议
- 💻 **硬件需求：**
  - 规模：总计 1.1T，激活 55B（MoE，256 个路由专家加 1 个共享专家，每个 token 激活 8 个）
  - 上下文 1,048,576 token（1M）
  - 最大输出 131,072 token
  - 最小下载版本（MXFP4）为 626 GB
  - 据[发布博客](https://www.aboutamazon.com/amazon-ergo)：DeepSWE 得分 74.2（总体排名第 2，在美国开放权重模型中排名第 1），生成速度超过 400 token/秒（turbo 模式下可达 2,200 token/秒），Amazon Bedrock 定价为每百万输入/输出 token $1/$3，详见 [Jaevis Buildlog 12/2/26 的视频](https://www.youtube.com/watch?v=J8_B2VlRABk)（Jaevis Buildlog，12/2/26）
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/Amazon-FMR/Ergo)

### [Hy4](https://huggingface.co/tencent/Hy4)

<sub>由 [Tencent（Hy）](https://huggingface.co/tencent/Hy4) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Tencent Hy License v1.0（定制条款，基于 Apache 2.0 派生）；如果你运营"模型即服务"（Model-as-a-Service, MaaS）业务，在任何连续 12 个月内合计全球总营收超过 US$50 million，或面向任何自然月内月活用户超过 100 million 的产品或服务，需与 Tencent 另行签订书面许可；仅限内部使用可豁免
- 💻 **硬件需求：**
  - 规模：总计 770B（不含视觉/推测部分），文本激活 49B + 视觉激活 1.23B（MoE）
  - 上下文 1,048,576 token（1M）
  - 显存（VRAM）远超消费级硬件
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/tencent/Hy4)

### [Inkling 2 Mini](https://huggingface.co/thinkingmachines/Inkling-2-Mini)

<sub>由 [Thinking Machines Lab](https://huggingface.co/thinkingmachines) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0 加一份 Model Acceptable Use Policy（模型可接受使用政策）
- 💻 **硬件需求：**
  - 规模：总计 26.4B，激活 3.4B（MoE，循环层共 3 次前向传递，每个 token 有效激活参数约 5.4B，原生多模态，支持文本和图像输入、文本输出）
  - 上下文最高 1,000,000 token
  - 在 Thinking Machines 自己的基准测试中，DeepSWE 得分 48.2%，Val-SI 得分 46.5，据 [thinkingmachines.ai](https://thinkingmachines.ai/news/inkling-2-mini/)，详见 [Jaevis Buildlog 11/22/26 的视频](https://www.youtube.com/watch?v=FL0p-jwyfaM)（Jaevis Buildlog，11/22/26）
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/thinkingmachines/Inkling-2-Mini)

### [Molmo3-8B](https://huggingface.co/allenai/Molmo3-8B)

<sub>由 [Allen Institute for AI（Ai2）](https://allenai.org) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0；用途为研究和教育用途，需遵守 Ai2 的 Responsible Use Guidelines（负责任使用准则），模型卡片指出部分训练数据仅限非商业研究使用，商业部署前请先查证相关来源
- 💻 **硬件需求：**
  - 规模：8B（视觉语言模型，基于 Qwen3-8B 微调）
  - 在 Molmo2 的图像/视频/多图能力基础上，新增 2D/3D 定位、指向、分割、深度和空间推理能力
  - 推荐 GPU：至少 24 GB（较小的 4B 版本 Molmo3-4B 需要至少 16 GB）
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/allenai/Molmo3-8B)

### [Clover 2](https://huggingface.co/kitaniai/clover-2)

<sub>由 [Kitani AI](https://huggingface.co/kitaniai) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证为自定义的 "Kitani-Clover" 许可证（不是 Apache 或 MIT），商用前请先查看许可证文件；基于约 27.8B 参数的 Qwen3.8-27B 基础模型构建，附带 7 个训练好的 LoRA 专家适配器（角色扮演、助手、安全、数学、长文本、摘要、知识），保持未合并状态，由一个学习到的路由器在推理时为每个 token 挑选专家，若无适用专家则退回基础模型的行为
- 💻 **硬件需求：**
  - 规模：约 27.8B 稠密基础模型加 7 个 LoRA 专家
  - 截至撰写时尚无 GGUF 版本，仅通过 vLLM 提供服务（Linux）
  - 据官方模型卡片（厂商自己的测试结果）：数学推理（MATH-500 风格）24.0%，基础模型为 8.0%（提升 16.0 个百分点），GSM-Hard 54.0%，基础模型为 36.0%（提升 18.0 个百分点），LongBench-v2 53.3%，基础模型为 46.7%（提升 6.6 个百分点），AI 写作套话（AI-writing clichés）每 1k 词 1.53 处，基础模型为 2.35 处（越低越好），同时还声称在 GSM8K 上也有提升
  - 另见 [Jaevis Buildlog 11/18/26 的视频](https://www.youtube.com/watch?v=uKpI58dOCKQ)（Jaevis Buildlog，11/18/26），该视频引用了一篇 Reddit 帖子
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/kitaniai/clover-2)

### [SenseNova-Loop-9B](https://huggingface.co/sensenova/SenseNova-Loop-9B)

<sub>由 [SenseNova（SenseTime）](https://www.sensetime.com/en/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0，据官方模型卡片
- 💻 **硬件需求：**
  - 规模：总计约 9B
  - 一种循环 Transformer，每次前向传递会将中间解码层运行两次（32 个不同层产生 56 次层执行），以在智能体基准测试中与更大的 Qwen3.8-27B 竞争
  - 以 4 位量化运行时约 4.9GB，可在普通笔记本电脑上运行，也有社区转换的 Mac 兼容版本（GGUF/MLX）
  - 据官方模型卡片，GAIA 分数从 37.86（Preview 版本）升至 69.90，AutomationBench 从 14.33 升至 36.67，Terminal-Bench 2.1 从 40.45 升至 59.55
  - 另有一篇 Reddit 帖子，见 [Jaevis Buildlog 11/20/26 的视频](https://www.youtube.com/watch?v=LRK21JUENKI)（Jaevis Buildlog，11/20/26），单独提到智能体基准分数相比 Preview 版本大约翻倍，与这一官方 GAIA 跃升相符
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/sensenova/SenseNova-Loop-9B)

### [Ternary Bonsai 2.5 27B](https://huggingface.co/prism-ml/Ternary-Bonsai-2.5-27B-GGUF)

<sub>由 [PrismML](https://huggingface.co/prism-ml) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0，据官方模型卡片
- 💻 **硬件需求：**
  - 规模：Qwen3.8-27B 的三值量化（-1、0、+1）版本，将 53.8GB 的 FP16 模型压缩到 5.93GB（1.76 位/权重）
  - 通过 llama.cpp（NVIDIA/Intel GPU、CPU）或 MLX（Mac、iPhone、iPad）运行
  - 据 [PrismML 的公告](https://prismml.com/news/bonsai-2-5-27b)，详见 [Jaevis Buildlog 11/27/26 的视频](https://www.youtube.com/watch?v=xLAteJlnC70)（Jaevis Buildlog，11/27/26）：将 SWE-bench Verified 分数从 60.8（上一代 Bonsai 2 27B，而非 Qwen3.8 基础模型）提升到 75.6
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/prism-ml/Ternary-Bonsai-2.5-27B-GGUF)

### [Unlimited SVG](https://huggingface.co/baidu/Unlimited-SVG)

<sub>由 [Baidu](https://huggingface.co/baidu) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 MIT，据官方模型卡片。
  - 注意：这是一个图片转矢量图形的工具，不是聊天或编程模型
- 💻 **硬件需求：**
  - 规模：0.5B 激活参数
  - 将照片转换为可编辑的 SVG 矢量图形，将一张 2048px 的图片压缩为约 1,000 到 1,024 个视觉 token
  - 也提供免费的 Hugging Face Space 演示，地址为 https://huggingface.co/spaces/baidu/Unlimited-SVG, 该服务运行在 Hugging Face 的托管服务器上，并非本地运行，因此下面的隐私说明仅适用于在自己电脑上运行该模型的情况
  - 详见 [Jaevis Buildlog 12/3/26 的视频](https://www.youtube.com/watch?v=tSVPksV-oSk)（Jaevis Buildlog，12/3/26）
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/baidu/Unlimited-SVG)

### <img src="../images/logos/mistral.png" width="20" height="20" alt=""> [Mistral 5 Nano](https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview)

<sub>由 [Mistral AI](https://mistral.ai/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行（预览版）；许可证 Mistral 5 Ecosystem Open-Weight License（MIT 改版），据官方模型卡片；允许商用，但经营"模型即服务"业务的公司或年营收超过 $1B 的机构需与 Mistral 另行签订协议
- 💻 **硬件需求：**
  - 规模：总计 95.2B，激活 6.7B（MoE），属于 NemoChonk 系列，可在单张数据中心级 GPU（1x H100 或 1x H200）上运行
  - AA-Briefcase v1.1 得分 54.6%
  - 据 [Mistral AI 12/17/26 的公告](https://mistral.ai/news/mistral-5/)，详见 [Jaevis Buildlog 12/18/26 的视频](https://www.youtube.com/watch?v=Upkvd5a09SY)（Jaevis Buildlog，12/18/26）
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview)

### <img src="../images/logos/mistral.png" width="20" height="20" alt=""> [Mistral 5 Flash](https://mistral.ai/news/mistral-5/)

<sub>由 [Mistral AI](https://mistral.ai/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行（预览版）；许可证 Mistral Ecosystem Open-Weight License（MIT 改版），据官方公告；允许商用，但经营"模型即服务"业务的公司需向 Mistral 另行取得商业许可
- 💻 **硬件需求：**
  - 规模：总计 422B，激活 24B（MoE）
  - 上下文 1M token
  - AA-Briefcase v1.1 得分 58.8%，CyberSecEval 4 有害请求拒绝率 82.3%（在 Mistral 对比的模型中最佳）
  - 据 [Mistral AI 12/18/26 的模型卡片](https://mistral.ai/news/mistral-5/)，详见 [Jaevis Buildlog 12/18/26 的视频](https://www.youtube.com/watch?v=Upkvd5a09SY)（Jaevis Buildlog，12/18/26）
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://mistral.ai/news/mistral-5/)

### <img src="../images/logos/meta.png" width="20" height="20" alt=""> [Muse Glimmer 1.5](https://research.meta.ai/blog/muse-glimmer-1-5)

<sub>由 [Meta（Muse）](https://research.meta.ai/blog/muse-glimmer-1-5) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0；允许商用，无限制
- 💻 **硬件需求：**
  - 规模：总计 30B（稠密模型，多模态）
  - 可在搭载单张消费级 GPU 的 Mac 或 PC 上运行
  - 提供全精度版本，外加两个量化版本和 DFlash-2 草稿模型（drafter）
  - 支持的运行环境包括 llama.cpp 和 ExecuTorch
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://research.meta.ai/blog/muse-glimmer-1-5)

### [MolmoWeb2](https://ollama.com/library/molmoweb2)

<sub>由 [Allen Institute for AI（Ai2）](https://allenai.org) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0；允许商用，无限制
- 💻 **硬件需求：**
  - 规模：开放权重浏览器智能体，提供 2B、4B、9B 和 27B 四种规格
  - 256K 上下文窗口，支持文本和图像输入
  - 通过 Ai2 的 Chrome 扩展程序，靠读取网页截图来完成网站上的任务
  - 安装：`ollama pull molmoweb2:9b`（需要 Ollama 0.40.24 及以上版本、Python 3.10 及以上版本、Google Chrome 和 Git）
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://ollama.com/library/molmoweb2)

### <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> [Nemotron 3.5 Decision](https://ollama.com/library/nemotron-3.5-decision)

<sub>由 [NVIDIA（Nemotron）](https://www.nvidia.com/en-us/ai-data-science/foundation-models/nemotron/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 OpenMDW License Agreement，版本 1.1
- 💻 **硬件需求：**
  - 规模：8B
  - 一个决策模型，不是聊天模型：它会给你提供的文本选项打分，返回是/否的概率和分数，不生成文本
  - 下载体积 7.2GB 到 8.9GB
  - 安装：`ollama run nemotron-3.5-decision "Our checkout is down." --ask "Is this urgent?"`
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://ollama.com/library/nemotron-3.5-decision)

### <img src="../images/logos/cloudflare.png" width="20" height="20" alt=""> [Clef 2](https://ollama.com/library/clef-2)

<sub>由 [Cloudflare（Clef）](https://ollama.com/library/clef-2) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0
- 💻 **硬件需求：**
  - 规模：基于 Qwen4-35B-A3B 构建的多模态决策模型
  - 可读取文本、JSON 和图像，为你允许的答案返回概率
  - 默认标签下载体积为 35GB
  - 可在搭载 Apple 芯片的 Mac 上运行，也可在 Windows 和 Linux 上通过 Ollama 0.40.24 及以上版本运行（[发布说明](https://github.com/ollama/ollama/releases/tag/v0.40.24)；Ollama 模型页面仍写着仅支持 Mac）
  - 安装：`ollama run clef-2 "Invoice from Acme: total 1,250 USD, status overdue." --ask "Is the total above 1000 USD?"`
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://github.com/ollama/ollama/releases)

### [d3.1-nano](https://ollama.com/library/d3.1-nano)

<sub>由 [Semantic Router Labs](https://ollama.com/library/d3.1-nano) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0
- 💻 **硬件需求：**
  - 规模：2.2B 的决策模型，能针对文本和图像回答选择题、是非题和评分题
  - 下载体积 2.6GB
  - 安装：`ollama run d3.1-nano '<your text>' --ask '<question>' --choice <label>='<option>'`
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://ollama.com/library/d3.1-nano)

### [Laguna XS 2.1](https://ollama.com/library/laguna-xs-2.1)

<sub>由 [Poolside](https://poolside.ai/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 OpenMDW-1.1；允许商业和非商业用途
- 💻 **硬件需求：**
  - 规模：总计 33B，激活 3B（MoE），面向编程智能体和长程任务
  - 上下文 256K token
  - 可在 36 GB 内存的 Mac 上运行
  - 另有 FP8、NVFP4 和 INT4 量化版本
  - 安装：`ollama pull laguna-xs-2.1`
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://ollama.com/library/laguna-xs-2.1)

### <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> [Nemotron-Labs Cascade-3-30B-A3B](https://huggingface.co/nvidia/Nemotron-Labs-Cascade-3-30B-A3B)

<sub>由 [NVIDIA（Nemotron）](https://www.nvidia.com/en-us/ai-data-science/foundation-models/nemotron/)提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 OpenMDW-1.1，允许不受限制地使用
- 💻 **硬件需求：**
  - 规模：总计 31.6B，激活约 3B（MoE，128 个路由专家，每个 token 选取 6 个，基于 NVIDIA-Nemotron-3-Nano-30B-A3B-Base-BF16 后训练而来）
  - 上下文 1,048,576 token
  - 若用于 llama.cpp、Ollama 或 LM Studio，请使用模型页面链接的量化版本之一
  - 许可证条款：[OpenMDW 1.1 文本](https://openmdw.ai/license/1-1/)
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/nvidia/Nemotron-Labs-Cascade-3-30B-A3B)

### [Loyal 6GB](https://huggingface.co/LoyalAI/loyal-6gb)

<sub>由 [Loyal AI](https://huggingface.co/LoyalAI) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0（基于同样采用 Apache 2.0 许可的 Qwen3.8-27B 构建）；允许商用
- 💻 **硬件需求：**
  - 规模：26.90B 参数，经三值量化（TQ1_0 解码器权重、Q3_K 输出头、Q2_K 嵌入层）压缩为单个 6.16 GB 的 GGUF 文件
  - 上下文 262,144 token（6.16 GB 仅为权重本身，上下文缓存还需额外内存）
  - 支持思考（thinking）和工具调用
  - 首个检查点，仍在训练中
  - 需要针对其旋转基三值权重（rotated-basis ternary weights）打过补丁的 llama.cpp 构建版本（相应提交和补丁见该模型的代码仓库）
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/LoyalAI/loyal-6gb)

### [Flint 1.1](https://ollama.com/library/flint-1.1)

<sub>由 [Recursive](https://huggingface.co/RecursiveSI) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0；允许商用
- 💻 **硬件需求：**
  - 规模：总计 39.8B，激活约 2.5B（MoE），面向编程智能体
  - 上下文 256K token（262,144）
  - 默认标签下载体积为 24GB
  - 安装：`ollama run flint-1.1`
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://ollama.com/library/flint-1.1)

### [Ripple-65B Preview](https://ollama.com/library/ripple-preview)

<sub>由 [Ricursive Intelligence](https://ollama.com/library/ripple-preview) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0；允许商用
- 💻 **硬件需求：**
  - 规模：总计 65B（稠密模型），面向智能体编程
  - 上下文最高 1M token
  - 默认标签下载体积为 39GB 到 46GB
  - 安装：`ollama run ripple-preview`
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://ollama.com/library/ripple-preview)

### [Inkling 2 Small](https://huggingface.co/thinkingmachines/Inkling-2-Small)

<sub>由 [Thinking Machines Lab](https://huggingface.co/thinkingmachines) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0（模型卡片还链接了一份 Acceptable Use（可接受使用）政策）
- 💻 **硬件需求：**
  - 规模：总计 594B，激活 17B（MoE，支持文本和图像输入）
  - 上下文最高 1M token
  - 在 [Ollama](https://ollama.com/library/inkling-2-small) 上下载体积为 394GB 到 397GB，远超消费级硬件能力
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/thinkingmachines/Inkling-2-Small)

### <img src="../images/logos/google.png" width="20" height="20" alt=""> MedGemma 2

<sub>由 [Google（Gemma）](https://deepmind.google/models/gemma/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Health AI Developer Foundations 使用条款（定制条款），附带使用限制；如果复制或分发该模型，在适用情况下必须申请卫生监管部门的授权（[条款](https://developers.google.com/health-ai-developer-foundations/terms)）
- 💻 **硬件需求：**
  - 规模：4B（E4B）和 26B（MoE，激活约 4B）两种医疗健康 AI 模型，支持文本和图像输入
  - 默认的 4B 版本下载体积 6.6GB 到 7.5GB，26b 版本 18GB 到 19GB
  - 上下文 128K（26B 架构最高支持 256K）
  - 输出结果不可直接用于诊断或治疗决策，必须另行独立核实
  - 安装：`ollama run medgemma2`
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://ollama.com/library/medgemma2)

### <img src="../images/logos/perplexity.png" width="20" height="20" alt=""> pplx-decider

<sub>由 Perplexity 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0
- 💻 **硬件需求：**
  - 规模：27B 决策模型（从你给出的选项中挑选，不能聊天），基于 Qwen3.8-27B 微调
  - 支持文本、JSON 和图像
  - 下载体积 17GB
  - 上下文 256K token
  - 安装：`ollama run pplx-decider "I was charged twice, please send my money back." --ask "Is a refund being requested?"`
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://ollama.com/library/pplx-decider)

### <img src="../images/logos/perplexity.png" width="20" height="20" alt=""> pplx-decider-flash

<sub>由 Perplexity 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0
- 💻 **硬件需求：**
  - 规模：4B 决策模型（从你给出的选项中挑选，不能聊天），基于 Qwen3.5-4B 构建
  - 支持文本、JSON 和图像
  - 下载体积 5.6GB
  - 上下文 256K token
  - 安装：`ollama run pplx-decider-flash "I was charged twice, please send my money back." --ask "Is a refund being requested?"`
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://ollama.com/library/pplx-decider-flash)

### AutoTrust Jev

<sub>由 AutoTrust 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0
- 💻 **硬件需求：**
  - 规模：9B、27B-VL 和 35B 决策模型（针对你提出的问题返回选项、是/否概率和评分）
  - 下载体积 11GB（默认的 9b，仅文本）或 26GB（35b，文本和图像）
  - 上下文 256K token
  - 安装：`ollama run autotrust-jev "My card was charged twice." --ask "Is a refund needed?"`
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://ollama.com/library/autotrust-jev)

### Hy4.1 flash

<sub>由 [Tencent（Hy）](https://huggingface.co/tencent/Hy4) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Tencent Hy License v1.0（定制条款，基于 Apache 2.0 派生）；"模型即服务"（Model-as-a-Service）业务如果在任何 12 个月内营收超过 US$50 million，或用于月活跃用户超过 100 million 的产品，需另行取得书面许可；仅限内部使用可豁免（[许可证](https://huggingface.co/tencent/Hy4.1-flash/raw/main/LICENSE)）
- 💻 **硬件需求：**
  - 规模：总计 220B（含 64B 的 Engram 记忆参数），激活 12B（MoE）
  - 支持文本和图像输入
  - 上下文 1,048,576 token
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/tencent/Hy4.1-flash)

### Agent-Venus-35BA3B

<sub>由 Ant Group（inclusionAI）提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0
- 💻 **硬件需求：**
  - 规模：总计 35B，激活 3B（MoE），用于操作工具、文件和浏览器的智能体模型，基于 Qwen4-35B-A3B
  - 模型卡片的示例用 vLLM 在单张 GPU 上提供服务，上下文窗口（context window）为 256K
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/inclusionAI/Agent-Venus-35BA3B)

### Agent-Venus-125BA6B

<sub>由 Ant Group（inclusionAI）提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Qwen Community License 1.0；"模型即服务"或 AI 办公助手业务如需商用，要向 Qwen 另行取得授权（内部使用可豁免）；月活跃用户超过 100M 或月营收超过 US$20M 的产品必须展示模型名称（[许可证](https://huggingface.co/inclusionAI/Agent-Venus-125BA6B/raw/main/LICENSE)）
- 💻 **硬件需求：**
  - 规模：总计 125B，激活 6B（MoE），基于 Qwen3.8-Flash-Next 的智能体模型
  - 模型卡片的示例用 vLLM 在四张 GPU 上提供服务，上下文窗口为 256K
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/inclusionAI/Agent-Venus-125BA6B)

### INTELLECT-4

<sub>由 [Prime Intellect](https://www.primeintellect.ai/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 MIT
- 💻 **硬件需求：**
  - 规模：总计 284B，激活 13B（MoE），面向长时间的智能体任务，基于 DeepSeek-V4-Flash 后训练而来
  - 上下文 1M token（[发布公告](https://www.primeintellect.ai/blog/intellect-4)）
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/PrimeIntellect/INTELLECT-4)

### Beam 1.0

<sub>由 Reflection 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0
- 💻 **硬件需求：**
  - 规模：总计 501B，激活 23B（MoE），仅支持文本，用于编程和智能体工具调用
  - 上下文 1M token
  - 远超消费级硬件能力
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/reflection/Beam-1.0-501B-A23B)

### <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> Nemotron-Labs Dory2.0-4B

<sub>由 [NVIDIA（Nemotron）](https://www.nvidia.com/en-us/ai-data-science/foundation-models/nemotron/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 OpenMDW 1.1
- 💻 **硬件需求：**
  - 规模：总计 4B，用于通用推理的小型循环模型
  - 上下文最多 256K token
  - 语言为英语
  - 提供 BF16、NVFP4 和 GGUF 格式
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/nvidia/NVIDIA-Nemotron-Labs-Dory2.0-4B-BF16)

### Neutrino-2

<sub>由 Fermion Research 提供</sub>

- 🎁 **免费：** 开放权重
  - 研究、教育和个人使用免费；营收低于 US$1M 且融资低于 US$1M 的组织注册一次后即可免费使用；更大的组织需要商业许可证（Fermion Community License 1.1）
- 💻 **硬件需求：**
  - 规模：26.4B 推理模型，压缩到 4.80 GB，基于 Inkling 2 Mini 构建
  - 据开发方称，在无风扇的 16 GB MacBook Air（M5）上速度超过 100 tok/s
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/FermionResearch/Neutrino-2)

## 📚 来源

本节引用的每个公开页面，均已打开并核对：

1. <https://github.com/ollama/ollama>
2. <https://ollama.com/download>
3. <https://ollama.com/library>
4. <https://docs.ollama.com/quickstart>
5. <https://docs.ollama.com/faq>
6. <https://lmstudio.ai/docs/app/basics/download-model>
7. <https://lmstudio.ai/download>
8. <https://lmstudio.ai/docs/bionic>
9. <https://lmstudio.ai/pricing>
10. <https://lmstudio.ai/blog/bionic-harness-leaderboard>
11. <https://lmstudio.ai/blog/bionic-ios>
12. <https://apps.apple.com/us/app/bionic-by-lm-studio/id6819310922>
13. <https://ollama.com/library/gpt-oss>
14. <https://ollama.com/library/pplx-decider-flash>
15. <https://huggingface.co/Qwen/Qwen4-35B-A3B>
16. <https://qwen.ai/>
17. <https://www.youtube.com/watch?v=nHqY_HgkicU>
18. <https://huggingface.co/Qwen/Qwen3.8-2.4T-A95B>
19. <https://huggingface.co/Qwen/Qwen3.8-27B>
20. <https://huggingface.co/google/gemma-4-12B-it>
21. <https://deepmind.google/models/gemma/>
22. <https://huggingface.co/google/gemma-4-31B-it>
23. <https://huggingface.co/google/gemma-4-26B-A4B-it>
24. <https://huggingface.co/meta-llama/Llama-4-Maverick-17B-128E-Instruct>
25. <https://dev.meta.ai/llama/models/llama-4>
26. <https://huggingface.co/meta-llama/Llama-4-Scout-17B-16E-Instruct>
27. <https://huggingface.co/mistralai/Mistral-Large-4-1T-A52B>
28. <https://mistral.ai/>
29. <https://huggingface.co/mistralai/Mistral-Medium-3.5-128B>
30. <https://huggingface.co/mistralai/Mistral-Small-4-119B-2603>
31. <https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash-1214>
32. <https://www.deepseek.com/>
33. <https://api-docs.deepseek.com/news/news261214/>
34. <https://www.youtube.com/watch?v=JBfgGwIc8ME>
35. <https://huggingface.co/deepseek-ai/DeepSeek-V4-Pro-0813>
36. <https://huggingface.co/zai-org/GLM-5.4>
37. <https://z.ai>
38. <https://huggingface.co/zai-org/GLM-5.4/raw/main/config.json>
39. <https://huggingface.co/zai-org/GLM-5.4/raw/main/LICENSE>
40. <https://huggingface.co/zai-org/GLM-5.3>
41. <https://huggingface.co/zai-org/GLM-5.3-Flash>
42. <https://huggingface.co/openai/gpt-oss-120b>
43. <https://openai.com/>
44. <https://huggingface.co/openai/gpt-oss-20b>
45. <https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-E2B-BF16>
46. <https://www.nvidia.com/en-us/ai-data-science/foundation-models/nemotron/>
47. <https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-74B-A9B-BF16>
48. <https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-E4B-BF16>
49. <https://huggingface.co/microsoft/Aion-1.0-Instruct-2.3B>
50. <https://www.microsoft.com/en-us/ai>
51. <https://huggingface.co/microsoft/Phi-4-mini-instruct>
52. <https://huggingface.co/moonshotai/Kimi-K3.1-Pro>
53. <https://www.moonshot.ai/>
54. <https://huggingface.co/MiniMaxAI/MiniMax-M3.1-Flash>
55. <https://www.minimax.io/>
56. <https://huggingface.co/XiaomiMiMo/MiMo-V2.6-Pro-MOPD>
57. <https://mimo.xiaomi.com/>
58. <https://huggingface.co/XiaomiMiMo/MiMo-V2.6-Flash-MOPD>
59. <https://huggingface.co/LiquidAI/LFM3-1.7B>
60. <https://www.liquid.ai>
61. <https://huggingface.co/LiquidAI/LFM2.5-24B-A2B>
62. <https://huggingface.co/ibm-granite/granite-4.2-30b>
63. <https://www.ibm.com/granite>
64. <https://huggingface.co/ibm-granite/granite-4.2-8b>
65. <https://huggingface.co/ibm-granite/granite-4.2-3b>
66. <https://huggingface.co/allenai/Olmo-3.1-32B-Instruct>
67. <https://allenai.org>
68. <https://huggingface.co/allenai/Olmo-3-7B-Instruct>
69. <https://huggingface.co/allenai/Olmo-3.1-32B-Think>
70. <https://huggingface.co/nvidia/NVIDIA-Nemotron-3-Ultra-550B-A55B-BF16>
71. <https://huggingface.co/Amazon-FMR/Ergo>
72. <https://huggingface.co/Amazon-FMR>
73. <https://www.aboutamazon.com/amazon-ergo>
74. <https://www.youtube.com/watch?v=J8_B2VlRABk>
75. <https://huggingface.co/tencent/Hy4>
76. <https://huggingface.co/thinkingmachines/Inkling-2-Mini>
77. <https://huggingface.co/thinkingmachines>
78. <https://thinkingmachines.ai/news/inkling-2-mini/>
79. <https://www.youtube.com/watch?v=FL0p-jwyfaM>
80. <https://huggingface.co/allenai/Molmo3-8B>
81. <https://huggingface.co/kitaniai/clover-2>
82. <https://huggingface.co/kitaniai>
83. <https://www.youtube.com/watch?v=uKpI58dOCKQ>
84. <https://huggingface.co/sensenova/SenseNova-Loop-9B>
85. <https://www.sensetime.com/en/>
86. <https://www.youtube.com/watch?v=LRK21JUENKI>
87. <https://huggingface.co/prism-ml/Ternary-Bonsai-2.5-27B-GGUF>
88. <https://huggingface.co/prism-ml>
89. <https://prismml.com/news/bonsai-2-5-27b>
90. <https://www.youtube.com/watch?v=xLAteJlnC70>
91. <https://huggingface.co/baidu/Unlimited-SVG>
92. <https://huggingface.co/baidu>
93. <https://www.youtube.com/watch?v=tSVPksV-oSk>
94. <https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview>
95. <https://mistral.ai/news/mistral-5/>
96. <https://www.youtube.com/watch?v=Upkvd5a09SY>
97. <https://research.meta.ai/blog/muse-glimmer-1-5>
98. <https://ollama.com/library/molmoweb2>
99. <https://ollama.com/library/nemotron-3.5-decision>
100. <https://ollama.com/library/clef-2>
101. <https://github.com/ollama/ollama/releases/tag/v0.40.24>
102. <https://github.com/ollama/ollama/releases>
103. <https://ollama.com/library/d3.1-nano>
104. <https://ollama.com/library/laguna-xs-2.1>
105. <https://poolside.ai/>
106. <https://huggingface.co/nvidia/Nemotron-Labs-Cascade-3-30B-A3B>
107. <https://openmdw.ai/license/1-1/>
108. <https://huggingface.co/LoyalAI/loyal-6gb>
109. <https://huggingface.co/LoyalAI>
110. <https://ollama.com/library/flint-1.1>
111. <https://huggingface.co/RecursiveSI>
112. <https://ollama.com/library/ripple-preview>
113. <https://huggingface.co/thinkingmachines/Inkling-2-Small>
114. <https://ollama.com/library/inkling-2-small>
115. <https://developers.google.com/health-ai-developer-foundations/terms>
116. <https://ollama.com/library/medgemma2>
117. <https://ollama.com/library/pplx-decider>
118. <https://ollama.com/library/autotrust-jev>
119. <https://huggingface.co/tencent/Hy4.1-flash/raw/main/LICENSE>
120. <https://huggingface.co/tencent/Hy4.1-flash>
121. <https://huggingface.co/inclusionAI/Agent-Venus-35BA3B>
122. <https://huggingface.co/inclusionAI/Agent-Venus-125BA6B/raw/main/LICENSE>
123. <https://huggingface.co/inclusionAI/Agent-Venus-125BA6B>
124. <https://www.primeintellect.ai/>
125. <https://www.primeintellect.ai/blog/intellect-4>
126. <https://huggingface.co/PrimeIntellect/INTELLECT-4>
127. <https://huggingface.co/reflection/Beam-1.0-501B-A23B>
128. <https://huggingface.co/nvidia/NVIDIA-Nemotron-Labs-Dory2.0-4B-BF16>
129. <https://huggingface.co/FermionResearch/Neutrino-2>

---

[🏠 首页](../README.md) · [◀ 在 Claude Code、Codex 和 Copilot 中使用免费模型](09-with-paid-tools.md) · [在 NVIDIA GPU 上运行模型（Windows、Linux、DGX Spark）▶](11-local-nvidia.md)

<sub>最后更新 1/2/27。仅限公开来源。</sub>
