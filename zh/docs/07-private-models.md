[🏠 首页](../README.md) · [◀ 免费模型 API](06-free-apis.md) · [通过路由平台使用免费模型 ▶](08-routers.md)

# 🔐 私有免费模型：免费且不训练你的数据

清单中每一个云端免费模型，其提供商的政策都说明你的提示词和输出**不用于训练**（✅），按提供商分组，并列出具体的免费额度。

![各提供商提供多少个免费且不训练（✅）的模型](../images/private_models.png)

> 📑 **本页内容：** [🧭 如何读懂一张卡片](#-如何读懂一张卡片) · [⚠️ 在依赖 ✅ 之前](#%EF%B8%8F-在依赖--之前) · [📋 每个不训练模型](#-每个不训练模型) · [🔑 免注册试用：OVHcloud AI Endpoints](#-免注册试用ovhcloud-ai-endpoints)

## 🧭 如何读懂一张卡片

- 🎁 **免费额度：** 按提供商给出的说法，每分钟或每天的请求数和 token 数
  - "未公布"表示提供商没有给出具体数字
- 🔄 **重置：** 免费额度何时重新计满
- 📏 **上下文：** 一次请求能装下多少文本
- 📎 **来源：** 这些数字出自提供商的哪个页面

## ⚠️ 在依赖 ✅ 之前

- **✅ 不等于"私密"：** 提供商仍然会收到你的提示词，而且有些会保留一段时间，比如用于滥用检测。
- **机密工作：** 请改用[本地模型](10-run-locally.md)。
- **每个标记的含义：** [🛡️ 隐私](16-privacy.md)。
- **OpenCode 的免费聊天模型只能在 OpenCode 中使用：** 其他编程智能体需要用它的付费模型或 Go（[OpenCode 文档](https://opencode.ai/docs/console/models/)）。
- **不是每个免费的 OpenCode 模型都是 ✅：** 有些在免费期间可能用你的数据改进模型。选用前请先查看[同一页面](https://opencode.ai/docs/console/models/)的 Privacy（隐私）部分。
- **同一模型，条款不同：** 一个标记只针对某一家提供商的某个模型，并非处处适用。下面的 Flint 1.1 在 OpenRouter 上是 ✅（[OpenRouter](https://openrouter.ai/provider/recursive)），但 OpenCode 的免费 Flint 1.1 可能用你的数据改进模型（[OpenCode 文档](https://opencode.ai/docs/console/models/)）。两者都可能把你的提示词保留最多 30 天。

## 📋 每个不训练模型

- **排序：** ✅ 模型数量最多的提供商排在最前；一次性额度排在最后。

**本清单（共 11 家提供商，12 项服务）：**

- ✅ [OpenRouter](#-openrouter)：12 个模型
- ✅ [DuckDuckGo](#-duckduckgo)：6 个模型
- ✅ [OpenCode](#-opencode)：5 个模型
- ✅ [Groq](#-groq)：3 个模型
- ✅ [Z.ai](#-zai)：3 个模型
- ✅ [Cloudflare](#-cloudflare)：2 个模型
- ✅ [JetBrains](#-jetbrains--jetbrains-aiai-assistantai-free-套餐)：1 个模型
- ✅ [JetBrains](#-jetbrains--juniejetbrains-ide-中的编程智能体经由-airjunie-cligithubgitlab)：1 个模型
- ✅ [Microsoft](#-microsoft)：1 个模型
- ✅ [Cerebras](#-cerebras)：3 个模型（一次性额度）
- ✅ [Scaleway](#-scaleway)：2 个模型（一次性额度）
- ✅ [Alibaba Cloud](#-alibaba-cloud)：1 个模型（一次性额度）

### <img src="../images/logos/openrouter.png" width="20" height="20" alt=""> [OpenRouter](https://openrouter.ai/)

<sub>[OpenRouter 免费模型（:free 后缀）](https://openrouter.ai/models?max_price=0) · 12 个不训练模型</sub>

- **[Recursive: Flint Latest (free)](https://openrouter.ai/~recursive/flint-latest:free)**
  - 🎁 每个账号一个共享额度，所有免费模型共用：每分钟 20 次请求，每天 50 次请求（购买至少 10 个额度后提升到每天 1,000 次）。最大输出 235,929 token。
  - 🛡️ 不用于训练（Recursive Flint 的别名；OpenRouter 提供商列表：Recursive 不训练）
  - 🔄 重置：每天的计数在 UTC 00:00 重置；同时还受每分钟限制约束
  - 📏 上下文：262,144 token
  - 📎 [来源 1](https://openrouter.ai/api/v1/models) · [来源 2](https://openrouter.ai/docs/api_reference/limits)
- **[Recursive: Flint 1.1 (free)](https://openrouter.ai/recursive/flint-v1.1:free)**
  - 🎁 每个账号一个共享额度，所有免费模型共用：每分钟 20 次请求，每天 50 次请求（购买至少 10 个额度后提升到每天 1,000 次）。最大输出 235,929 token。
  - 🛡️ 不用于训练（OpenRouter 提供商列表：Recursive 不训练）
  - 🔄 重置：每天的计数在 UTC 00:00 重置；同时还受每分钟限制约束
  - 📏 上下文：262,144 token
  - 📎 [来源 1](https://openrouter.ai/api/v1/models) · [来源 2](https://openrouter.ai/docs/api_reference/limits)
- **[ScaleDown: Toolcall (free)](https://openrouter.ai/scaledown/toolcall:free)**
  - 🎁 每个账号一个共享额度，所有免费模型共用：每分钟 20 次请求，每天 50 次请求（购买至少 10 个额度后提升到每天 1,000 次）。最大输出 900,000 token。
  - 🛡️ 不用于训练（OpenRouter 提供商列表：ScaleDown 不训练）
  - 🔄 重置：每天的计数在 UTC 00:00 重置；同时还受每分钟限制约束
  - 📏 上下文：1,000,000 token
  - 📎 [来源 1](https://openrouter.ai/api/v1/models) · [来源 2](https://openrouter.ai/docs/api_reference/limits)
- **[Z.ai: GLM Latest (free)](https://openrouter.ai/~z-ai/glm-latest:free)**
  - 🎁 每个账号一个共享额度，所有免费模型共用：每分钟 20 次请求，每天 50 次请求（购买至少 10 个额度后提升到每天 1,000 次）。最大输出 943,718 token。
  - 🛡️ 不用于训练（别名；其当前的 GLM 5.3 免费端点由 Decart 提供服务，OpenRouter 将其列为不训练）
  - 🔄 重置：每天的计数在 UTC 00:00 重置；同时还受每分钟限制约束
  - 📏 上下文：1,048,576 token
  - 📎 [来源 1](https://openrouter.ai/api/v1/models) · [来源 2](https://openrouter.ai/docs/api_reference/limits)
- **[Z.ai: GLM 5.3 (free)](https://openrouter.ai/z-ai/glm-5.3:free)**
  - 🎁 每个账号一个共享额度，所有免费模型共用：每分钟 20 次请求，每天 50 次请求（购买至少 10 个额度后提升到每天 1,000 次）。最大输出 943,718 token。
  - 🛡️ 不用于训练（唯一提供方是 Decart；OpenRouter 提供商列表：不训练）
  - 🔄 重置：每天的计数在 UTC 00:00 重置；同时还受每分钟限制约束
  - 📏 上下文：1,048,576 token
  - 📎 [来源 1](https://openrouter.ai/api/v1/models) · [来源 2](https://openrouter.ai/docs/api_reference/limits)
- **[Google: Gemma 4 26B A4B (free)](https://openrouter.ai/google/gemma-4-26b-a4b-it:free)**
  - 🎁 每个账号一个共享额度，所有免费模型共用：每分钟 20 次请求，每天 50 次请求（购买至少 10 个额度后提升到每天 1,000 次）。最大输出 32,768 token。
  - 🛡️ 不用于训练（OpenRouter 提供商列表：Google AI Studio 不训练）
  - 🔄 重置：每天的计数在 UTC 00:00 重置；同时还受每分钟限制约束
  - 📏 上下文：262,144 token
  - 📎 [来源 1](https://openrouter.ai/api/v1/models) · [来源 2](https://openrouter.ai/docs/api_reference/limits)
- **[Google: Gemma 4 31B (free)](https://openrouter.ai/google/gemma-4-31b-it:free)**
  - 🎁 每个账号一个共享额度，所有免费模型共用：每分钟 20 次请求，每天 50 次请求（购买至少 10 个额度后提升到每天 1,000 次）。最大输出 32,768 token。
  - 🛡️ 不用于训练（OpenRouter 提供商列表：Google AI Studio 不训练）
  - 🔄 重置：每天的计数在 UTC 00:00 重置；同时还受每分钟限制约束
  - 📏 上下文：262,144 token
  - 📎 [来源 1](https://openrouter.ai/api/v1/models) · [来源 2](https://openrouter.ai/docs/api_reference/limits)
- **LangChain: raven-1 (free)**
  - 🎁 免费（不按 token 收费），但它不是聊天模型：你向 POST /api/v1/decisions 发送一个状态（state）和带类型的问题（typed questions），返回带类型的答案。
  - 🛡️ 不用于训练（OpenRouter 上该免费版本的端点记录：training: false）
  - 📎 [来源 1](https://openrouter.ai/langchain/raven-1:free) · [来源 2](https://openrouter.ai/api/v1/models/langchain/raven-1-20261208/endpoints) · [来源 3](https://openrouter.ai/docs/guides/features/decisions) · [来源 4](https://openrouter.ai/docs/api_reference/limits)
- **[Perplexity: Decider V1.3 (free)](https://openrouter.ai/perplexity/pplx-decider-v1.3:free)**
  - 🎁 免费（不按 token 收费），但它不是聊天模型：你向 POST /api/v1/decisions 发送一个状态（state）和带类型的问题（typed questions），返回带类型的答案。
  - 🛡️ 不用于训练（OpenRouter 上该免费版本的端点记录：training: false）
  - 📎 [来源 1](https://openrouter.ai/perplexity/pplx-decider-v1.3:free) · [来源 2](https://openrouter.ai/docs/guides/features/decisions) · [来源 3](https://openrouter.ai/docs/api_reference/limits)
- **Perplexity: Decider Flash V1.3 (free)**
  - 🎁 免费（不按 token 收费），但它不是聊天模型：你向 POST /api/v1/decisions 发送一个状态（state）和带类型的问题（typed questions），返回带类型的答案。
  - 🛡️ 不用于训练（OpenRouter 上该免费版本的端点记录：training: false）
  - 📎 [来源 1](https://openrouter.ai/api/v1/models?output_modalities=decisions) · [来源 2](https://openrouter.ai/collections/free-models) · [来源 3](https://openrouter.ai/docs/api_reference/limits)
- **Respan: Span-01 Lite (free)**
  - 🎁 免费（不按 token 收费），但它不是聊天模型：你向 POST /api/v1/decisions 发送一段对话片段（conversation span）和关于行为的问题，返回概率。
  - 🛡️ 不用于训练（OpenRouter 上该免费版本的端点记录：training: false）
  - 📎 [来源 1](https://openrouter.ai/respan/span-01-lite:free) · [来源 2](https://openrouter.ai/api/v1/models?output_modalities=decisions) · [来源 3](https://openrouter.ai/docs/api_reference/limits)
- **Ant Digital: LingDT Decision Fast 1.0 (free)**
  - 🎁 免费（不按 token 收费），但它不是聊天模型：你向 POST /api/v1/decisions 发送一个状态（state）和带类型的问题（typed questions），返回带类型的答案。
  - 🛡️ 不用于训练（OpenRouter 上该免费版本的端点记录：training: false）
  - 📎 [来源 1](https://openrouter.ai/antdigital/lingdt-decision-fast-1.0:free) · [来源 2](https://openrouter.ai/api/v1/models?output_modalities=decisions) · [来源 3](https://openrouter.ai/docs/api_reference/limits)

### <img src="../images/logos/duckduckgo.png" width="20" height="20" alt=""> [DuckDuckGo](https://duckduckgo.com/)

<sub>[Duck.ai（duck.ai）](https://duck.ai/) · 6 个不训练模型</sub>

- 🎁 **共享免费额度：** 免费使用，整个 Duck.ai 共用一个每日用量上限（未说明有逐模型的限制），具体消息数未公布。Plus 订阅用户额度更高，Pro 用户是 Plus 额度的 2 倍。
  - 🔄 重置：每天；页面说明订阅用户的每日额度在 UTC 午夜重置（订阅用户的每周额度在 UTC 周日午夜重置）
  - 📎 [来源](https://duckduckgo.com/duckduckgo-help-pages/duckai/usage-limits)
- **[GPT-6 Luna](https://duckduckgo.com/duckduckgo-help-pages/duckai/chat-models)**
- **[GPT-5.4 mini](https://duckduckgo.com/duckduckgo-help-pages/duckai/chat-models)**
- **[Claude Haiku 5.5](https://duckduckgo.com/duckduckgo-help-pages/duckai/chat-models)**
- **[Mistral Small 4](https://duckduckgo.com/duckduckgo-help-pages/duckai/chat-models)**
- **[gpt-oss-120b](https://duckduckgo.com/duckduckgo-help-pages/duckai/chat-models)**
- **[Gemma 4 31B](https://duckduckgo.com/duckduckgo-help-pages/duckai/chat-models)**

### <img src="../images/logos/opencode.png" width="20" height="20" alt=""> [OpenCode](https://opencode.ai/)

<sub>[OpenCode Console](https://opencode.ai/console) · 5 个不训练模型</sub>

- **[DeepSeek V4.1 Flash 1214 Free](https://opencode.ai/docs/console/models/)**
  - 🎁 在 OpenCode 中限时免费。未公布请求或 token 限制。
  - 📎 [来源](https://opencode.ai/docs/console/models/)
- **[MiMo-V2.6-Flash Free](https://opencode.ai/docs/console/models/)**
  - 🎁 在 OpenCode 中限时免费，团队正在收集反馈。未公布请求或 token 限制。
  - 🛡️ 不用于训练（未被列为零保留、不训练默认规则的例外）
  - 📎 [来源](https://opencode.ai/docs/console/models/)
- **[Hy4.1 flash Free](https://opencode.ai/docs/console/models/)**
  - 🎁 在 OpenCode 上限时免费。
  - 📎 [来源](https://opencode.ai/docs/console/models/)
- **[Muse Ember 1.1 Free](https://opencode.ai/docs/console/models/)**
  - 🎁 在 OpenCode 中限时免费，仅限部分地区。未公布请求或 token 限制。
  - 🛡️ 不用于训练（列为不用于训练）
  - 📎 [来源](https://opencode.ai/docs/console/models/)
- **[Jev 1.13 Free](https://opencode.ai/docs/console/models/)**
  - 🎁 在 OpenCode 中限时免费。Jev 是一个决策模型：它用数值和概率回答带类型的问题（typed questions），而不是输出聊天文本。未公布请求或 token 限制。
  - 🛡️ 不用于训练（未被列为例外，因此适用不训练的默认规则）
  - 📎 [来源](https://opencode.ai/docs/console/models/)

### <img src="../images/logos/groq.png" width="20" height="20" alt=""> [Groq](https://groq.com/)

<sub>[GroqCloud API](https://console.groq.com/docs/overview) · 3 个不训练模型</sub>

- 🎁 **免费额度（每个模型）：** 每分钟 10 次请求，每天 100 次请求，每分钟 8,000 token，每天 200,000 token。限制按组织计算，缓存的 token 不计入。
- **[openai/gpt-oss-120b](https://console.groq.com/docs/rate-limits)**
  - 🔄 重置：按分钟和按天（重置方式未公布）
  - 📏 上下文：131,072 token（最大输出 65,536）
  - 📎 [来源 1](https://console.groq.com/docs/rate-limits) · [来源 2](https://console.groq.com/docs/models)
- **[openai/gpt-oss-20b](https://console.groq.com/docs/rate-limits)**
  - 🔄 重置：按分钟和按天（重置方式未公布）
  - 📏 上下文：131,072 token（最大输出 65,536）
  - 📎 [来源 1](https://console.groq.com/docs/rate-limits) · [来源 2](https://console.groq.com/docs/models)
- **[qwen/qwen3.8-27b](https://console.groq.com/docs/rate-limits)**
  - 🔄 重置：按分钟和按天（重置方式未公布）
  - 📏 上下文：131,072 token（最大输出 16,384）
  - 📎 [来源 1](https://console.groq.com/docs/rate-limits) · [来源 2](https://console.groq.com/docs/models)

### <img src="../images/logos/zai.png" width="20" height="20" alt=""> [Z.ai](https://z.ai/model-api)

<sub>[Z.ai API 平台](https://z.ai/model-api) · 3 个不训练模型</sub>

- 🛡️ **隐私：** ✅ 不用于训练（API 内容不用于训练，除滥用防范、安全或你主动提交的反馈外）
- 🎁 **免费额度（每个模型）：** 免费：输入和输出 token 均为 0 美元（是一个长期价格，不是一次性额度）。速率限制只在登录后的控制台显示，未公布。
- **[GLM-4.7-Flash](https://huggingface.co/zai-org/GLM-4.7-Flash)**
  - 🔄 重置：不适用（长期免费价格）
  - 📏 上下文：200K token（最大输出 128K）
  - 📎 [来源 1](https://docs.z.ai/guides/overview/pricing) · [来源 2](https://docs.z.ai/guides/llm/glm-4.7)
- **[GLM-4.5-Flash](https://docs.z.ai/guides/overview/pricing)**
  - 🔄 重置：不适用（长期免费价格）
  - 📏 上下文：128K token（Z.ai 的 GLM-4.5 页面对 GLM-4.5 系列给出的数字）
  - 📎 [来源 1](https://docs.z.ai/guides/overview/pricing) · [来源 2](https://docs.z.ai/guides/llm/glm-4.5)
- **[GLM-4.6V-Flash](https://huggingface.co/zai-org/GLM-4.6V-Flash)**
  - 🔄 重置：不适用（长期免费价格）
  - 📏 上下文：128K token
  - 📎 [来源 1](https://docs.z.ai/guides/overview/pricing) · [来源 2](https://docs.z.ai/guides/vlm/glm-4.6v)

### <img src="../images/logos/cloudflare.png" width="20" height="20" alt=""> [Cloudflare](https://www.cloudflare.com/)

<sub>[Workers AI（每天 10,000 个免费 Neuron，全目录共享）](https://developers.cloudflare.com/workers-ai/platform/pricing/) · 2 个不训练模型</sub>

- 🎁 **共享免费额度：** 每天 10,000 个免费 Neuron，由所有 Workers AI 模型共享
  - 🔄 重置：每天 UTC 00:00
- **[GPT-OSS 120B](https://developers.cloudflare.com/workers-ai/platform/pricing/)**
  - 🎁 约每天 314,288 输入 token 或 146,666 输出 token，由每百万 token 31,818/68,182 个 Neuron 换算得出。每分钟 300 次请求。
  - 📏 上下文：128,000 token
  - 📎 [来源 1](https://developers.cloudflare.com/workers-ai/platform/pricing/) · [来源 2](https://developers.cloudflare.com/workers-ai/platform/limits/) · [来源 3](https://developers.cloudflare.com/workers-ai/models/gpt-oss-120b/)
- **[Llama 3.1 8B Instruct FP8 Fast](https://developers.cloudflare.com/workers-ai/platform/pricing/)**
  - 🎁 约每天 2,427,774 输入 token 或 286,796 输出 token，由每百万 token 4,119/34,868 个 Neuron 换算得出。每分钟 300 次请求。
  - 📏 上下文：-fast 版本未公布（同系列的 llama-3.1-8b-instruct-fp8 页面给出 32,000 token）
  - 📎 [来源 1](https://developers.cloudflare.com/workers-ai/platform/pricing/) · [来源 2](https://developers.cloudflare.com/workers-ai/platform/limits/) · [来源 3](https://developers.cloudflare.com/workers-ai/models/llama-3.1-8b-instruct-fp8/)

### <img src="../images/logos/jetbrains.png" width="20" height="20" alt=""> [JetBrains](https://www.jetbrains.com/) · [JetBrains AI（AI Assistant）AI Free 套餐](https://www.jetbrains.com/help/ai-assistant/licensing-and-subscriptions.html)

<sub>[JetBrains AI（AI Assistant）AI Free 套餐](https://www.jetbrains.com/help/ai-assistant/licensing-and-subscriptions.html) · 1 个不训练模型</sub>

- 🛡️ **隐私：** ✅ 默认不用于训练（非商业版 IDE 许可默认开启详细数据共享，这些数据可用于训练 JetBrains 的模型，例如 Mellum，直到你[将其关闭](17-privacy-settings.md)）
- **[JetBrains AI 云端模型（AI Free 未指明具体模型）](https://www.jetbrains.com/help/ai-assistant/licensing-and-subscriptions.html)**
  - 🎁 每 30 天 3 个 AI 额度（1 额度 = 1 美元）。一个额度能买到多少请求或 token 未公布。
  - 🔄 重置：每 30 天
  - 📎 [来源](https://www.jetbrains.com/help/ai-assistant/licensing-and-subscriptions.html)

### <img src="../images/logos/jetbrains.png" width="20" height="20" alt=""> [JetBrains](https://www.jetbrains.com/) · [Junie（JetBrains IDE 中的编程智能体，经由 Air、Junie CLI、GitHub/GitLab）](https://junie.jetbrains.com/)

<sub>[Junie（JetBrains IDE 中的编程智能体，经由 Air、Junie CLI、GitHub/GitLab）](https://junie.jetbrains.com/) · 1 个不训练模型</sub>

- 🛡️ **隐私：** ✅ 默认不用于训练（非商业版 IDE 许可默认开启详细数据共享，这些数据可用于训练 JetBrains 的模型，例如 Mellum，直到你[将其关闭](17-privacy-settings.md)）
- **Junie Lite（当前为 GPT-6 Luna）**
  - 🎁 Junie Lite 是一个免费模型套餐，任何 JetBrains 账号都可使用，无需绑卡。
  - 📎 [来源](https://junie.jetbrains.com/)

### <img src="../images/logos/microsoft.png" width="20" height="20" alt=""> [Microsoft](https://www.microsoft.com/)

<sub>[Microsoft Copilot（免费独立应用）](https://copilot.com/) · 1 个不训练模型</sub>

- 🛡️ **隐私：** ✅ 不用于训练（自 8/18/26 起更新的 Copilot 应用：提示词、回复和文件不用于训练基础模型）
- **[由 Microsoft 选定的模型（未具名）](https://www.microsoft.com/en-us/copilot/pricing/individuals)**
  - 🎁 有限的免费版本，受可用算力和限制约束。达到上限后可升级或稍后再试。未公布消息数或 token 数。
  - 📎 [来源](https://www.microsoft.com/en-us/copilot/pricing/individuals)

### <img src="../images/logos/cerebras.png" width="20" height="20" alt=""> [Cerebras](https://www.cerebras.ai)

<sub>[Cerebras Inference（免费试用套餐）](https://www.cerebras.ai/inference)（一次性额度） · 3 个不训练模型</sub>

- **[GPT OSS 120B](https://www.cerebras.ai/pricing)**
  - 🎁 一次性 5 美元额度（需绑卡，激活后 30 天过期）。每分钟 5 次请求，每天 1,000,000 token。按每百万 token 0.35/0.75 美元换算，5 美元约可买 14,285,714 输入 token 或 6,666,667 输出 token。
  - 🔄 重置：额度在激活后 30 天过期；速率限制持续补充
  - 📏 上下文：免费试用 65K token（付费 131K）
  - 📎 [来源 1](https://inference-docs.cerebras.ai/support/rate-limits) · [来源 2](https://www.cerebras.ai/pricing) · [来源 3](https://inference-docs.cerebras.ai/models/overview)
- **[Qwen 3.8 27B](https://www.cerebras.ai/pricing)**
  - 🎁 一次性 5 美元额度（需绑卡，激活后 30 天过期）。每分钟 300 次请求，没有每小时或每天的 token 上限。按每百万 token 0.99/1.49 美元换算，5 美元约可买 5,050,505 输入 token 或 3,355,705 输出 token。
  - 🔄 重置：额度在激活后 30 天过期；速率限制持续补充
  - 📏 上下文：免费试用 64K token（付费 128K）
  - 📎 [来源 1](https://inference-docs.cerebras.ai/support/rate-limits) · [来源 2](https://www.cerebras.ai/pricing) · [来源 3](https://inference-docs.cerebras.ai/models/overview)
- **[Inkling 2 Small（Preview）](https://inference-docs.cerebras.ai/support/rate-limits)**
  - 🎁 一次性 5 美元额度（需绑卡，激活后 30 天过期）。每分钟 15 次请求，每天 1,000,000 token。按每百万 token 0.19/1.50 美元换算，5 美元约可买 26,315,789 输入 token 或 3,333,333 输出 token。
  - 🔄 重置：额度在激活后 30 天过期；速率限制持续补充。在 Cerebras 上的 Preview 状态持续到 1/13/27
  - 📏 上下文：免费试用 64K token（付费 262K）
  - 📎 [来源 1](https://inference-docs.cerebras.ai/support/rate-limits) · [来源 2](https://www.cerebras.ai/pricing) · [来源 3](https://inference-docs.cerebras.ai/models/overview)

### <img src="../images/logos/scaleway.png" width="20" height="20" alt=""> [Scaleway](https://www.scaleway.com/)

<sub>Scaleway Generative APIs（无服务器）（一次性额度） · 2 个不训练模型</sub>

- 🎁 **共享免费额度：** 前 1,000,000 个 token 一次性免费，由所有模型共享。需要绑定支付方式。
  - 🔄 重置：一次性；未公布过期日期
  - 📎 [来源 1](https://www.scaleway.com/en/docs/generative-apis/faq/) · [来源 2](https://www.scaleway.com/en/pricing/model-as-a-service/) · [来源 3](https://www.scaleway.com/en/docs/generative-apis/reference-content/supported-models/) · [来源 4](https://www.scaleway.com/en/docs/organizations-and-projects/organization/organization-quotas/)
- **[GLM-5.3](https://huggingface.co/zai-org/GLM-5.3)**
  - 🎁 该模型的每分钟限制未公布。
  - 📏 上下文：预览期 256K token（最大输出 24K）
- **[DeepSeek V4.1 Flash 1017](https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash-1017)**
  - 🎁 该模型的每分钟限制未公布。
  - 📏 上下文：预览期 256K token（最大输出 32K）

### <img src="../images/logos/alibaba-cloud.png" width="20" height="20" alt=""> [Alibaba Cloud](https://www.alibabacloud.com/)

<sub>[阿里云百炼 Model Studio（新加坡区域）](https://www.alibabacloud.com/help/en/model-studio/what-is-model-studio)（一次性额度） · 1 个不训练模型</sub>

- **各不相同（新发布的 Qwen 和 GLM 模型）**
  - 🎁 新加坡区域的新账号每个模型可获得 1,000,000 个免费 token，有效期 90 天，模型之间不共享。包括 qwen4-max、qwen3.8-max、qwen3.8-flash、qwen3.6-flash、qwen3.5-flash、qwen-flash、qwen-mt-plus/flash/lite 和 glm-5.3。
  - 🔄 重置：每个模型一次性；自账号激活、模型发布或配额审批三者中最晚的日期起算 90 天内有效；未用完的配额会过期
  - 📏 上下文：因模型而异（没有统一数字）
  - 📎 [来源 1](https://www.alibabacloud.com/help/en/model-studio/new-free-quota) · [来源 2](https://www.alibabacloud.com/help/en/model-studio/model-pricing) · [来源 3](https://www.alibabacloud.com/help/en/model-studio/rate-limit)

## 🔑 免注册试用：OVHcloud AI Endpoints

- ✅ **不用于训练：** "Your data is never used to train our models"（你的数据绝不会用于训练我们的模型）（[OVHcloud](https://www.ovhcloud.com/en/public-cloud/ai-endpoints/)）。
- 🎁 **不用 API 密钥：** 每个 IP、每个模型每分钟 2 次请求（[限制说明](https://docs.ovhcloud.com/en/guides/public-cloud/ai-machine-learning/ai-endpoints-capabilities)），在 OVHcloud 的在线试用页面（playground）中使用（[OVHcloud](https://www.ovhcloud.com/en/public-cloud/free-ai-api/)）。
- 💳 **使用密钥：** 每个项目、每个模型每分钟 400 次请求。申请密钥需要账号中已绑定支付方式（[入门指南](https://docs.ovhcloud.com/en/guides/public-cloud/ai-machine-learning/ai-endpoints-getting-started)）。
- 🆓 **标为 Free（免费）的模型**（[模型目录](https://www.ovhcloud.com/en/public-cloud/ai-endpoints/catalog/)）：
  - `Olala-v1.0-mini-7A1B`：聊天和工具调用，上下文 32K
  - `Olala-v1.0-summarise`：摘要，上下文 62K
  - `Olala-v1.0-translate`：翻译，上下文 8K
- 🔌 **API 地址**（OpenAI 风格，Windows、macOS 和 Linux 上相同）：`https://oai.endpoints.kepler.ai.cloud.ovh.net/v1`（[模型页面](https://www.ovhcloud.com/en/public-cloud/ai-endpoints/catalog/olala-v1-0-mini-7a1b/)）。OVHcloud 的文档说明，API 调用需要密钥（[文档](https://docs.ovhcloud.com/en/guides/public-cloud/ai-machine-learning/ai-endpoints-capabilities)）。

## 📚 来源

本节引用的每个公开页面，均已打开并核对：

1. <https://opencode.ai/docs/console/models/>
2. <https://openrouter.ai/provider/recursive>
3. <https://openrouter.ai/>
4. <https://openrouter.ai/models?max_price=0>
5. <https://openrouter.ai/~recursive/flint-latest:free>
6. <https://openrouter.ai/api/v1/models>
7. <https://openrouter.ai/docs/api_reference/limits>
8. <https://openrouter.ai/recursive/flint-v1.1:free>
9. <https://openrouter.ai/scaledown/toolcall:free>
10. <https://openrouter.ai/~z-ai/glm-latest:free>
11. <https://openrouter.ai/z-ai/glm-5.3:free>
12. <https://openrouter.ai/google/gemma-4-26b-a4b-it:free>
13. <https://openrouter.ai/google/gemma-4-31b-it:free>
14. <https://openrouter.ai/langchain/raven-1:free>
15. <https://openrouter.ai/api/v1/models/langchain/raven-1-20261208/endpoints>
16. <https://openrouter.ai/docs/guides/features/decisions>
17. <https://openrouter.ai/perplexity/pplx-decider-v1.3:free>
18. <https://openrouter.ai/api/v1/models?output_modalities=decisions>
19. <https://openrouter.ai/collections/free-models>
20. <https://openrouter.ai/respan/span-01-lite:free>
21. <https://openrouter.ai/antdigital/lingdt-decision-fast-1.0:free>
22. <https://duckduckgo.com/>
23. <https://duck.ai/>
24. <https://duckduckgo.com/duckduckgo-help-pages/duckai/usage-limits>
25. <https://duckduckgo.com/duckduckgo-help-pages/duckai/chat-models>
26. <https://opencode.ai/>
27. <https://opencode.ai/console>
28. <https://groq.com/>
29. <https://console.groq.com/docs/overview>
30. <https://console.groq.com/docs/rate-limits>
31. <https://console.groq.com/docs/models>
32. <https://z.ai/model-api>
33. <https://huggingface.co/zai-org/GLM-4.7-Flash>
34. <https://docs.z.ai/guides/overview/pricing>
35. <https://docs.z.ai/guides/llm/glm-4.7>
36. <https://docs.z.ai/guides/llm/glm-4.5>
37. <https://huggingface.co/zai-org/GLM-4.6V-Flash>
38. <https://docs.z.ai/guides/vlm/glm-4.6v>
39. <https://www.cloudflare.com/>
40. <https://developers.cloudflare.com/workers-ai/platform/pricing/>
41. <https://developers.cloudflare.com/workers-ai/platform/limits/>
42. <https://developers.cloudflare.com/workers-ai/models/gpt-oss-120b/>
43. <https://developers.cloudflare.com/workers-ai/models/llama-3.1-8b-instruct-fp8/>
44. <https://www.jetbrains.com/>
45. <https://www.jetbrains.com/help/ai-assistant/licensing-and-subscriptions.html>
46. <https://junie.jetbrains.com/>
47. <https://www.microsoft.com/>
48. <https://copilot.com/>
49. <https://www.microsoft.com/en-us/copilot/pricing/individuals>
50. <https://www.cerebras.ai>
51. <https://www.cerebras.ai/inference>
52. <https://www.cerebras.ai/pricing>
53. <https://inference-docs.cerebras.ai/support/rate-limits>
54. <https://inference-docs.cerebras.ai/models/overview>
55. <https://www.scaleway.com/>
56. <https://www.scaleway.com/en/docs/generative-apis/faq/>
57. <https://www.scaleway.com/en/pricing/model-as-a-service/>
58. <https://www.scaleway.com/en/docs/generative-apis/reference-content/supported-models/>
59. <https://www.scaleway.com/en/docs/organizations-and-projects/organization/organization-quotas/>
60. <https://huggingface.co/zai-org/GLM-5.3>
61. <https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash-1017>
62. <https://www.alibabacloud.com/>
63. <https://www.alibabacloud.com/help/en/model-studio/what-is-model-studio>
64. <https://www.alibabacloud.com/help/en/model-studio/new-free-quota>
65. <https://www.alibabacloud.com/help/en/model-studio/model-pricing>
66. <https://www.alibabacloud.com/help/en/model-studio/rate-limit>
67. <https://www.ovhcloud.com/en/public-cloud/ai-endpoints/>
68. <https://docs.ovhcloud.com/en/guides/public-cloud/ai-machine-learning/ai-endpoints-capabilities>
69. <https://www.ovhcloud.com/en/public-cloud/free-ai-api/>
70. <https://docs.ovhcloud.com/en/guides/public-cloud/ai-machine-learning/ai-endpoints-getting-started>
71. <https://www.ovhcloud.com/en/public-cloud/ai-endpoints/catalog/>
72. <https://www.ovhcloud.com/en/public-cloud/ai-endpoints/catalog/olala-v1-0-mini-7a1b/>

---

[🏠 首页](../README.md) · [◀ 免费模型 API](06-free-apis.md) · [通过路由平台使用免费模型 ▶](08-routers.md)

<sub>最后更新 1/2/27。仅限公开来源。</sub>
