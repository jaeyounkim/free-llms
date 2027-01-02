[🏠 首页](../README.md) · [◀ 快速开始：5 分钟内用上免费模型](01-quick-start.md) · [免费聊天应用 ▶](03-chat-apps.md)

# 📖 术语表：这些页面里的词，用大白话讲清楚

初次接触 AI 工具？每个术语都配有一句话解释、它对免费模型为什么重要，以及它来自哪个官方页面。

> 📑 **本页内容：** [🗺️ 术语之间的关系](#%EF%B8%8F-术语之间的关系) · [🔑 在代码中使用模型](#-在代码中使用模型) · [📏 你能获得多少](#-你能获得多少) · [🔒 自己运行模型](#-自己运行模型) · [🛡️ 隐私](#%EF%B8%8F-隐私)

## 🗺️ 术语之间的关系

```mermaid
flowchart TD
    subgraph S1["在代码中使用模型"]
        AK["API 密钥"] -->|"用于认证请求，发往"| BU["基础 URL"]
    end
    subgraph S2["你能获得多少"]
        RL["速率限制"] -->|"统计"| TK["Token"]
        CW["上下文窗口"] -->|"由...组成"| TK
    end
    subgraph S3["自己运行模型"]
        OW["开放权重"] -->|"可以通过以下方式缩小体积"| QZ["量化"]
        OW -->|"以如下文件格式在本地运行"| GG["GGUF"]
        MOE["MoE"]
    end
    subgraph S4["隐私"]
        RT["路由平台"] -->|"一个服务、一个密钥对应多个模型"| AK
        OO["可关闭"]
        ZDR["零数据保留"]
    end
```

## 🔑 在代码中使用模型

### API 密钥

- **是什么：** 一串需要保密的密码，让你的脚本能够使用提供商的模型。
- **为什么重要：** 大多数免费套餐在你注册后会给你一个免费密钥。
  - 不要把它写进代码里：把它存成环境变量，这是 [Groq 快速入门](https://console.groq.com/docs/quickstart) 推荐的做法。
  - macOS 和 Linux：`export GROQ_API_KEY=your-key`
  - Windows PowerShell：`$env:GROQ_API_KEY="your-key"`。这样设置只在当前窗口中有效（[Microsoft 文档](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_environment_variables)）。
- **用在哪里：** [🔌 免费模型 API](06-free-apis.md)

### 基础 URL

- **是什么：** 你的工具发送请求的网址。
- **为什么重要：** 很多工具可以配合任何采用 OpenAI 格式的提供商使用，你只需要替换基础 URL 和密钥。
  - 来自 [OpenRouter 快速入门](https://openrouter.ai/docs/quickstart) 的示例：`base_url="https://openrouter.ai/api/v1"`
- **用在哪里：** [⚙️ 基础 URL](06-free-apis.md#%EF%B8%8F-基础-url)

## 📏 你能获得多少

### Token

- **是什么：** 模型读取和写入文本的最小单位。
  - 一个 token 可以是一个字符、单词的一部分、一个完整单词或标点符号（[OpenAI 帮助中心](https://help.openai.com/en/articles/4936856-understanding-and-counting-tokens)）。
  - token 数量和单词数量不是一回事。
  - 英文的粗略换算：100 个 token 约等于 75 个单词（[同一页面](https://help.openai.com/en/articles/4936856-understanding-and-counting-tokens)）。
- **为什么重要：** 许多免费额度按每分钟或每天的 token 数计算。

### 上下文窗口（context window）

- **是什么：** 模型回答时能看到的全部文本，包括回答本身。
  - [Anthropic 的文档](https://platform.claude.com/docs/en/build-with-claude/context-windows) 把它称为模型的 "working memory"（工作记忆）。
- **为什么重要：** 窗口越大，一次请求能放下的代码或长文档就越多。

### 速率限制（rate limit）

- **是什么：** 在一段时间内，你能调用 API 的次数上限。
- **常见单位**，如 [Groq 的列表](https://console.groq.com/docs/rate-limits) 所示：
  - RPM：每分钟请求数
  - RPD：每天请求数
  - TPM：每分钟 token 数
  - TPD：每天 token 数
- **为什么重要：** 大多数免费套餐就是用这些单位说明"免费额度有多少"。
  - 在 Groq 上，哪个限制先达到，就在哪里停下。超出后会返回错误 `429 Too Many Requests`（[Groq 文档](https://console.groq.com/docs/rate-limits)）：等一会儿，再重试。
  - 查看具体限制：✅ 模型见 [🔐 私有免费模型](07-private-models.md)，每个 API 见 [🔌 免费模型 API](06-free-apis.md)

## 🔒 自己运行模型

### 开放权重（open weights）

- **是什么：** 任何人都可以下载并在自己的电脑上运行其文件的模型。
  - 许多模型发布在 [Hugging Face 模型库](https://huggingface.co/docs/hub/en/models-the-hub)，这是一个托管、查找和分享模型的平台。
- **为什么重要：** 自己运行意味着没有任何内容被发送到别处（🔒）。
- **用在哪里：** [🔒 在自己的电脑上运行模型](10-run-locally.md)

### 量化（quantization）

- **是什么：** 用更少的比特存储模型的数值，从而减少所需内存。
- **示例**，来自 [Hugging Face 文档](https://huggingface.co/docs/transformers/main/en/quantization/overview)：一个 8B 模型大约需要
  - 16 位（bf16）精度下 16GB 权重，
  - 8 位精度下 8GB，
  - 4 位精度下 4 到 5GB。
- **代价：** 比特越少，精度会有所损失。

### GGUF

- **是什么：** 一种加载和保存都很快的模型文件格式，专为高效运行模型而设计（[Hugging Face 文档](https://huggingface.co/docs/hub/en/gguf)）。
- **为什么重要：** 这是 llama.cpp、Ollama 和 LM Studio 等常用本地运行工具所采用的格式。

### MoE（混合专家，mixture of experts）

- **是什么：** 一种由许多专门部分（"专家"）组成的模型。处理每个 token 时，只有其中一部分在运行（[NVIDIA glossary](https://www.nvidia.com/en-us/glossary/mixture-of-experts/)）。
- **为什么重要：** 在本地运行的相关页面上，你会在模型名称旁看到 "MoE"。它让模型可以做得非常大，又不必为每个 token 完成全部计算（[同一页面](https://www.nvidia.com/en-us/glossary/mixture-of-experts/)）。

## 🛡️ 隐私

### 路由平台（router）

- **是什么：** 一个服务、一个密钥，就能连接来自多个提供商的多个模型。
  - 示例：[OpenRouter](https://openrouter.ai/docs/quickstart)，一个 "unified API for hundreds of AI models"（统一调用数百个 AI 模型的 API）。
- **为什么重要：** 会同时适用两份隐私政策：路由平台的和提供商的。
- **用在哪里：** [🔀 通过路由平台使用免费模型](08-routers.md)

### 可关闭（opt-out）

- **是什么：** 一个你可以关闭的设置，关闭后你的对话就不会被用于训练。
  - 示例：Gemini 应用中的 History（历史记录）设置。关闭后，以后的对话不会用于训练，除非你发送反馈（[Gemini 应用隐私中心](https://support.google.com/gemini/answer/13594961)）。
  - 即使关闭了 History，新对话仍会保存大约 2 个月（[同一页面](https://support.google.com/gemini/answer/13594961)）。
  - 关闭它不会抹掉过去的内容：已经过人工审核的对话最长会保留 3 年（[同一页面](https://support.google.com/gemini/answer/13594961)）。
- **为什么重要：** 🟡 在你关闭之前，服务会一直用你的数据进行训练。
- **方法：** [🔧 隐私设置](17-privacy-settings.md)

### 零数据保留（Zero data retention，ZDR）

- **是什么：** 一种约定：提供商在返回回答后，不会存储你的提示词和回答。
  - Anthropic 的说法：ZDR 使这些内容 "from being stored at rest after the API response is returned, except where needed to comply with law or combat misuse"（在 API 响应返回后不会被静态存储，除非为遵守法律或打击滥用所必需）（[Claude API 文档](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention)）。
- **为什么重要：** 它和选择不让数据用于训练不是一回事。你也不应默认免费套餐带有它。
  - 使用 Claude API 时，需要向 Anthropic 的销售团队申请（[同一页面](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention)）。

## 📚 来源

本节引用的每个公开页面，均已打开并核对：

1. <https://console.groq.com/docs/quickstart>
2. <https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_environment_variables>
3. <https://openrouter.ai/docs/quickstart>
4. <https://help.openai.com/en/articles/4936856-understanding-and-counting-tokens>
5. <https://platform.claude.com/docs/en/build-with-claude/context-windows>
6. <https://console.groq.com/docs/rate-limits>
7. <https://huggingface.co/docs/hub/en/models-the-hub>
8. <https://huggingface.co/docs/transformers/main/en/quantization/overview>
9. <https://huggingface.co/docs/hub/en/gguf>
10. <https://www.nvidia.com/en-us/glossary/mixture-of-experts/>
11. <https://support.google.com/gemini/answer/13594961>
12. <https://platform.claude.com/docs/en/manage-claude/api-and-data-retention>

---

[🏠 首页](../README.md) · [◀ 快速开始：5 分钟内用上免费模型](01-quick-start.md) · [免费聊天应用 ▶](03-chat-apps.md)

<sub>最后更新 1/2/27。仅限公开来源。</sub>
