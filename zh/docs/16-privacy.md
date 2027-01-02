[🏠 首页](../README.md) · [◀ Qwen4-35B-A3B 在 AMD 和 NVIDIA 迷你工作站上的表现](15-qwen4-on-pcs.md) · [隐私设置：关闭训练 ▶](17-privacy-settings.md)

# 🛡️ 隐私：能放心把我的数据交给它吗？

本列表中的每一项服务都标有一个标记，依据提供商自己公开的**免费**套餐政策。免费套餐和付费套餐的政策常常不同。

![隐私标记及各标记对应的服务数量](../images/privacy_marks.png)

> 📑 **本页内容：** [🏷️ 标记说明](#%EF%B8%8F-标记说明) · [🧭 你的提示词会去哪里](#-你的提示词会去哪里) · [⚠️ 标记不能保证什么](#%EF%B8%8F-标记不能保证什么) · [⏳ 他们会保留多久？](#-他们会保留多久) · [📜 每个提供商的免费套餐政策](#-每个提供商的免费套餐政策) · [👉 下一步](#-下一步)

## 🏷️ 标记说明

- 🔒 **在你自己的电脑上运行**
  - 什么都不会发送出去
- ✅ **不用于训练**
  - 政策说明免费套餐的提示词和输出不会用于训练
- 🟡 **可关闭（默认训练）**
  - 默认会用于训练，除非你自己关闭：[如何关闭](17-privacy-settings.md)
- ❌ **用于训练**
  - 免费套餐的数据可用于训练，且没有通用的关闭选项
- ❔ **未说明**
  - 政策没有说明：请当作"可能会被使用"处理
- ➖ **不适用**
  - 该工具本身不发送任何数据，由你选择的提供商决定

![免费套餐是否会用你的数据训练？按服务类型统计](../images/privacy_by_type.png)

## 🧭 你的提示词会去哪里

![你的提示词会去哪里：本地、不训练的云端、可能训练的云端](../images/where_prompt_goes.png)

```mermaid
flowchart LR
  Y(["你的提示词"]) --> L{"是否在你自己的<br/>电脑上运行？"}
  L -->|是| S["🔒 留在你本地"]
  L -->|否| C["发送到提供商的服务器"]
  C --> T{"免费套餐政策"}
  T --> A["✅ 不用于训练<br/>（可能仍会保留用于防滥用检查）"]
  T --> B["🟡 除非关闭，否则会被使用"]
  T --> X["❌ 可能被用于训练"]
```

## ⚠️ 标记不能保证什么

- **只有本地模型在设计上就是私密的。**
  - 即使标记为 ✅ 的云服务，仍然会收到你的提示词。
- **政策不是合同。**
  - 免费套餐很少附带数据处理协议（data processing agreement），而且政策会变化。
  - 大多数会为了防滥用检查而保留数据一段时间。
- **路由平台会叠加两份政策：**
  - 路由平台自己的政策，以及
  - 运行该模型的上游提供商的政策。
- **工作数据**：首先遵守你所在单位的规定。
  - 涉及机密材料时，请使用[本地模型](10-run-locally.md)，或选择签订了零保留协议（zero-retention agreement）的付费方案。

## ⏳ 他们会保留多久？

"不用于训练"和"不存储"是两回事。举几个例子：

- **GroqCloud：** 默认不保留；出现错误或疑似滥用时，日志最多保留 30 天，你可以在 Data Controls（数据控制）中关闭（[Groq](https://console.groq.com/docs/your-data)）。
- **Alibaba Cloud Model Studio：** 提示词和回复默认最多保留 30 天，法律或安全要求时会更久（[Alibaba Cloud](https://www.alibabacloud.com/help/en/model-studio/data-retention-policy)）。
- **Mistral Vibe：** 聊天记录会一直保留，直到你删除对话或账户（[Mistral 隐私政策](https://legal.mistral.ai/terms/privacy-policy/)）。
- **Kiro Free Tier：** 为检测滥用，输入内容最多可能保留 60 天，这与你是否退出服务改进无关（[Kiro](https://kiro.dev/docs/privacy-and-security/data-protection/)）。

## 📜 每个提供商的免费套餐政策

- **排序**：最私密的排在最前。如果同一提供商的不同模型标记不同，每种标记各列一次。

- ✅ <img src="../images/logos/alibaba-cloud.png" width="20" height="20" alt=""> **[Alibaba Cloud](https://www.alibabacloud.com/)** [Alibaba Cloud Model Studio（新加坡区域）](https://www.alibabacloud.com/help/en/model-studio/what-is-model-studio)：政策说明免费套餐数据不用于训练（[政策](https://www.alibabacloud.com/help/en/model-studio/privacy-notice)）
- ✅ <img src="../images/logos/cerebras.png" width="20" height="20" alt=""> **[Cerebras](https://www.cerebras.ai)** [Cerebras Inference（Free Trial 套餐）](https://www.cerebras.ai/inference)：政策说明免费套餐数据不用于训练（[政策](https://www.cerebras.ai/privacy-policy)）
- ✅ <img src="../images/logos/cloudflare.png" width="20" height="20" alt=""> **[Cloudflare](https://www.cloudflare.com/)** [Workers AI（每天 10,000 个免费 Neurons，整个目录共用）](https://developers.cloudflare.com/workers-ai/platform/pricing/)：政策说明免费套餐数据不用于训练（[政策](https://developers.cloudflare.com/workers-ai/platform/data-usage/)）
- ✅ <img src="../images/logos/duckduckgo.png" width="20" height="20" alt=""> **[DuckDuckGo](https://duckduckgo.com/)** [Duck.ai（duck.ai）](https://duck.ai/)：政策说明免费套餐数据不用于训练（[政策](https://duckduckgo.com/duckduckgo-help-pages/duckai/ai-chat-privacy)）
- ✅ <img src="../images/logos/groq.png" width="20" height="20" alt=""> **[Groq](https://groq.com/)** [GroqCloud API](https://console.groq.com/docs/overview)：政策说明免费套餐数据不用于训练（[政策](https://console.groq.com/docs/legal/services-agreement)）
- ✅ <img src="../images/logos/jetbrains.png" width="20" height="20" alt=""> **[JetBrains](https://www.jetbrains.com/)** [JetBrains AI（AI Assistant），AI Free 套餐](https://www.jetbrains.com/help/ai-assistant/licensing-and-subscriptions.html)：政策说明免费套餐数据不用于训练（[政策](https://www.jetbrains.com/legal/docs/terms/product_data_collection_faq/)）
  - 默认如此；但非商业 IDE 许可证默认开启详细数据共享，可用于训练 JetBrains 的模型（例如 Mellum），直到你[自行关闭](17-privacy-settings.md)
- ✅ <img src="../images/logos/jetbrains.png" width="20" height="20" alt=""> **[JetBrains](https://www.jetbrains.com/)** [Junie（JetBrains IDE 中的编程智能体，经由 Air、Junie CLI、GitHub/GitLab）](https://junie.jetbrains.com/)：政策说明免费套餐数据不用于训练（[政策](https://www.jetbrains.com/legal/docs/terms/product_data_collection_faq/)）
  - 默认如此；但非商业 IDE 许可证默认开启详细数据共享，可用于训练 JetBrains 的模型（例如 Mellum），直到你[自行关闭](17-privacy-settings.md)
- ✅ <img src="../images/logos/microsoft.png" width="20" height="20" alt=""> **[Microsoft](https://www.microsoft.com/)** [Microsoft Copilot（免费独立应用）](https://copilot.com/)：政策说明免费套餐数据不用于训练（[政策](https://support.microsoft.com/en-us/privacy/microsoft-copilot/activity-history)）
  - 自 8/18/26 起更新的 Copilot 应用：提示词、回复和文件不用于训练基础模型
- ✅ <img src="../images/logos/opencode.png" width="20" height="20" alt=""> **[OpenCode](https://opencode.ai/)** [OpenCode Console](https://opencode.ai/console)：政策说明免费套餐数据不用于训练（[政策](https://opencode.ai/docs/console/models/)）
  - 模型：DeepSeek V4.1 Flash 1214 Free、MiMo-V2.6-Flash Free、Hy4.1 flash Free、Muse Ember 1.1 Free、Jev 1.13 Free
- ✅ <img src="../images/logos/openrouter.png" width="20" height="20" alt=""> **[OpenRouter](https://openrouter.ai/)** [OpenRouter 免费模型（:free 后缀）](https://openrouter.ai/models?max_price=0)：政策说明免费套餐数据不用于训练（[政策 1](https://openrouter.ai/docs/features/privacy-and-logging) · [政策 2](https://openrouter.ai/api/frontend/v1/stats/endpoint?permaslug=langchain/raven-1-20261208&variant=free) · [政策 3](https://openrouter.ai/api/frontend/v1/stats/endpoint?permaslug=perplexity/pplx-decider-v1.3-20261112&variant=free) · [政策 4](https://openrouter.ai/api/frontend/v1/stats/endpoint?permaslug=perplexity/pplx-decider-flash-v1.3-20261112&variant=free) · [政策 5](https://openrouter.ai/api/frontend/v1/stats/endpoint?permaslug=respan/span-01-lite-20260925&variant=free) · [政策 6](https://openrouter.ai/api/frontend/v1/stats/endpoint?permaslug=antdigital/lingdt-decision-fast-1.0-20261126&variant=free)）
  - 模型：Recursive: Flint Latest（free）、Recursive: Flint 1.1（free）、ScaleDown: Toolcall（free）、Z.ai: GLM Latest（free）、Z.ai: GLM 5.3（free）、Google: Gemma 4 26B A4B（free）、Google: Gemma 4 31B（free）、LangChain: raven-1（free）、Perplexity: Decider V1.3（free）、Perplexity: Decider Flash V1.3（free）、Respan: Span-01 Lite（free）、Ant Digital: LingDT Decision Fast 1.0（free）
- ✅ <img src="../images/logos/scaleway.png" width="20" height="20" alt=""> **[Scaleway](https://www.scaleway.com/)** Scaleway Generative APIs（无服务器）：政策说明免费套餐数据不用于训练（[政策](https://www.scaleway.com/en/docs/generative-apis/security/data-privacy/)）
- ✅ <img src="../images/logos/zai.png" width="20" height="20" alt=""> **[Z.ai](https://z.ai/model-api)** [Z.ai API platform](https://z.ai/model-api)：政策说明免费套餐数据不用于训练（[政策](https://docs.z.ai/legal-agreement/privacy-policy)）
  - API 内容不用于训练，除非用于防滥用、安全或你主动提交的反馈
- 🟡 <img src="../images/logos/aws.png" width="20" height="20" alt=""> **[Amazon Kiro](https://kiro.dev/)** [Kiro](https://kiro.dev/)：默认用于训练，除非你自行关闭（[政策](https://kiro.dev/docs/privacy-and-security/data-protection/)）
- 🟡 <img src="../images/logos/anthropic.png" width="20" height="20" alt=""> **[Anthropic](https://www.anthropic.com/)** [Claude Free](https://claude.com/pricing)：默认用于训练，除非你自行关闭（[政策](https://privacy.claude.com/en/articles/10023548-how-long-do-you-store-my-data)）
- 🟡 <img src="../images/logos/deepseek.png" width="20" height="20" alt=""> **[DeepSeek](https://www.deepseek.com/)** DeepSeek Chat（chat.deepseek.com）：默认用于训练，除非你自行关闭（[政策](https://cdn.deepseek.com/policies/en-US/deepseek-privacy-policy.html)）
  - 在 DeepSeek 设置中关闭"Improve the model for everyone"（为大家改进模型），或者，根据所在地区，发邮件至 privacy@deepseek.com 行使你退出训练的权利
- 🟡 <img src="../images/logos/github.png" width="20" height="20" alt=""> **[GitHub](https://github.com/)** [GitHub Copilot Free](https://docs.github.com/en/copilot/get-started/plans)：默认用于训练，除非你自行关闭（[政策](https://github.blog/news-insights/company-news/updates-to-github-copilot-interaction-data-usage-policy/)）
  - 提供关闭选项
- 🟡 <img src="../images/logos/google.png" width="20" height="20" alt=""> **[Google](https://www.google.com/)** [Gemini app Free](https://gemini.google.com/)：默认用于训练，除非你自行关闭（[政策](https://support.google.com/gemini/answer/13594961)）
  - Gemini History 设置控制聊天内容是否用于训练；临时聊天不用于训练；经人工审核的聊天最多保留 3 年
- 🟡 <img src="../images/logos/google.png" width="20" height="20" alt=""> **[Google](https://www.google.com/)** [Google Antigravity（IDE/CLI）](https://antigravity.google/)：默认用于训练，除非你自行关闭（[政策](https://antigravity.google/terms)）
  - 除非你更改设置，否则交互内容会用于改进 Google 产品和机器学习模型
- 🟡 <img src="../images/logos/meta.png" width="20" height="20" alt=""> **[Meta](https://ai.meta.com/)** Muse（Meta 的个人智能体应用）：默认用于训练，除非你自行关闭（[政策](https://muse.ai/blog/security-and-safety-for-ai-agents-our-approach-with-muse)）
- 🟡 <img src="../images/logos/mistral.png" width="20" height="20" alt=""> **[Mistral AI](https://mistral.ai/)** [Mistral Vibe](https://docs.mistral.ai/vibe/code/cli)：默认用于训练，除非你自行关闭（[政策](https://help.mistral.ai/en/articles/455207-can-i-opt-out-of-my-input-or-output-data-being-used-for-training)）
  - 默认用于训练
- 🟡 <img src="../images/logos/mistral.png" width="20" height="20" alt=""> **[Mistral AI](https://mistral.ai/)** [Mistral Vibe（Free 套餐；聊天入口 chat.mistral.ai）](https://mistral.ai/pricing/)：默认用于训练，除非你自行关闭（[政策](https://help.mistral.ai/en/articles/455207-can-i-opt-out-of-my-input-or-output-data-being-used-for-training)）
- 🟡 <img src="../images/logos/moonshot.png" width="20" height="20" alt=""> **[Moonshot AI](https://www.moonshot.ai/)** [Kimi（kimi.com 聊天）](https://www.kimi.com/)：默认用于训练，除非你自行关闭（[政策](https://www.kimi.com/en/help/others/data-usage)）
  - 需通过工单申请，而非自助式开关
- 🟡 <img src="../images/logos/openai.png" width="20" height="20" alt=""> **[OpenAI](https://openai.com)** [ChatGPT Free](https://openai.com/chatgpt/pricing)：默认用于训练，除非你自行关闭（[政策](https://help.openai.com/en/articles/7730893-data-controls-faq)）
- 🟡 <img src="../images/logos/openai.png" width="20" height="20" alt=""> **[OpenAI](https://openai.com)** [Codex](https://openai.com/codex)：默认用于训练，除非你自行关闭（[政策](https://openai.com/policies/how-your-data-is-used-to-improve-model-performance/)）
- 🟡 <img src="../images/logos/openrouter.png" width="20" height="20" alt=""> **[OpenRouter](https://openrouter.ai/)** [OpenRouter 免费模型（:free 后缀）](https://openrouter.ai/models?max_price=0)：默认用于训练，除非你自行关闭（[政策](https://openrouter.ai/docs/guides/privacy/provider-logging)）
  - 模型：Free Models Router
  - 部分候选免费端点（例如 NVIDIA 和 Liquid）会记录提示词或将其用于训练；在 OpenRouter 关闭免费模型的训练选项后，会排除用数据训练的提供商
- 🟡 <img src="../images/logos/perplexity.png" width="20" height="20" alt=""> **Perplexity** Perplexity Free（Standard）：默认用于训练，除非你自行关闭（[政策](https://www.perplexity.ai/help-center/en/articles/11564572-data-collection-at-perplexity)）
- 🟡 **[SKT / Kakao / KT consortia (South Korea)](https://ai4all.go.kr/page/service)** [Modu AI (모두의 AI): A.ll, 톡톡박사, 이음큐브](https://ai4all.go.kr/page/service)：默认用于训练，除非你自行关闭（[政策](https://www.womennews.co.kr/news/articleView.html?idxno=285807)）
  - 注册 톡톡박사 或 이음큐브 时可拒绝训练授权，也可以之后在三者任一应用的设置中关闭
- 🟡 <img src="../images/logos/xai.png" width="20" height="20" alt=""> **[SpaceX SI (xAI)](https://spacexsi.com)** [Grok Build（前身为 Cursor）](https://cursor.com)：默认用于训练，除非你自行关闭（[政策](https://spacexsi.com/legal/faq)）
- 🟡 <img src="../images/logos/xai.png" width="20" height="20" alt=""> **[SpaceX SI (xAI)](https://spacexsi.com)** [Grok Free](https://grok.com/)：默认用于训练，除非你自行关闭（[政策](https://spacexsi.com/legal/faq)）
  - 在欧盟/英国以外地区，未登录使用时无法关闭训练
- 🟡 <img src="../images/logos/vercel.png" width="20" height="20" alt=""> **[Vercel](https://vercel.com/)** [AI Gateway 免费套餐（每月 $5 额度，零定价模型）](https://vercel.com/docs/ai-gateway/pricing)：默认用于训练，除非你自行关闭（[政策](https://vercel.com/docs/ai-gateway/security-and-compliance/disallow-prompt-training)）
  - 模型：Arrow 2.5、Flint v1.1、Toolcall、Glyph Cluster、SubQ Snap 1.3、raven-1
- 🟡 <img src="../images/logos/vercel.png" width="20" height="20" alt=""> **[Vercel](https://vercel.com/)** [AI Gateway Free Tier（付费目录模型，每月 $5 额度）](https://vercel.com/docs/ai-gateway/pricing)：默认用于训练，除非你自行关闭（[政策](https://vercel.com/docs/ai-gateway/security-and-compliance/disallow-prompt-training)）
- 🟡 <img src="../images/logos/zai.png" width="20" height="20" alt=""> **[Z.ai](https://z.ai/model-api)** [Z.ai Chat（chat.z.ai）](https://chat.z.ai/)：默认用于训练，除非你自行关闭（[政策](https://docs.z.ai/legal-agreement/privacy-policy)）
- ➖ <img src="../images/logos/aider.png" width="20" height="20" alt=""> **[Aider](https://aider.chat)** [Aider CLI](https://aider.chat)：不适用（[政策](https://aider.chat/docs/llms.html)）
  - Aider 只会把提示词发送给你配置的提供商，适用该提供商自己的政策
- ❔ <img src="../images/logos/jetbrains.png" width="20" height="20" alt=""> **[JetBrains](https://www.jetbrains.com/)** Junie Local（Junie CLI，搭配你自己电脑上的模型）：公开政策未说明（[政策](https://blog.jetbrains.com/junie/2026/10/junie-local-rtx-spark/)）
  - 模型在你自己的电脑上运行
- ❔ **Qoder** Qoder：公开政策未说明（[政策](https://qoder.com/privacy-policy)）
  - 内容可能会被用于开发和改进该服务
- ❔ <img src="../images/logos/siliconflow.png" width="20" height="20" alt=""> **[SiliconFlow](https://www.siliconflow.com/)** [SiliconFlow API](https://docs.siliconflow.com/en/userguide/introduction)：公开政策未说明（[政策](https://docs.siliconflow.com/en/legals/privacy-policy)）
  - 公开的国际隐私政策说明 SiliconFlow 没有义务存储 Interaction Data，但没有就训练作出说明
- ❌ <img src="../images/logos/qwen.png" width="20" height="20" alt=""> **[Alibaba Qwen](https://qwen.ai/)** [Qwen Chat（chat.qwen.ai）](https://chat.qwen.ai/)：免费套餐数据可用于训练（[政策](https://qwen.ai/privacypolicy)）
  - 仅限去标识化内容和反馈；政策中除撤回同意外未说明其他关闭方式
- ❌ <img src="../images/logos/cohere.png" width="20" height="20" alt=""> **[Cohere](https://cohere.com/)** [Cohere API（Trial key）](https://docs.cohere.com/docs/rate-limits)：免费套餐数据可用于训练（[政策](https://cohere.com/privacy)）
- ❌ **Freebuff** Freebuff：免费套餐数据可用于训练（[政策](https://freebuff.com/privacy-policy)）
  - 适用于部分模型和功能；请查看模型选择器中的数据使用提示
- ❌ **Freepi** Freepi CLI：免费套餐数据可用于训练（[政策](https://freepi.ai/privacy)）
  - 免费服务不提供自助关闭选项
- ❌ <img src="../images/logos/google.png" width="20" height="20" alt=""> **[Google AI Studio](https://aistudio.google.com/)** [Gemini Developer API](https://ai.google.dev/gemini-api/docs)：免费套餐数据可用于训练（[政策](https://ai.google.dev/gemini-api/terms)）
- ❌ <img src="../images/logos/kilo-code.png" width="20" height="20" alt=""> **[Kilo Code](https://kilo.ai/)** [Kilo Code（VS Code/JetBrains/CLI），经由 Kilo Gateway，'Auto Free'](https://kilo.ai/docs/getting-started/using-kilo-for-free)：免费套餐数据可用于训练（[政策 1](https://kilo.ai/docs/code-with-ai/agents/auto-model) · [政策 2](https://kilo.ai/docs/gateway/models-and-providers)）
  - Auto Free 可能会路由到会记录提示词和输出、并用于改进自身服务的提供商
- ❌ <img src="../images/logos/meta.png" width="20" height="20" alt=""> **[Meta](https://ai.meta.com/)** [Meta AI（meta.ai / Messenger / Instagram / WhatsApp）](https://ai.meta.com/meta-ai/)：免费套餐数据可用于训练（[政策](https://www.meta.com/help/artificial-intelligence/943942350800511/)）
  - Meta 会使用你与 AI 的交互来改进 Meta 的 AI
- ❌ <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> **[NVIDIA](https://www.nvidia.com/)** [NVIDIA API Catalog / NIM inference endpoints](https://build.nvidia.com/)：免费套餐数据可用于训练（[政策 1](https://www.nvidia.com/en-us/about-nvidia/privacy-policy/) · [政策 2](https://assets.ngc.nvidia.com/products/api-catalog/legal/NVIDIA%20API%20Trial%20Terms%20of%20Service.pdf)）
  - 试用的输入和输出会被记录，用于改进 NVIDIA 的产品，包括 AI 模型
  - 试用的输入和输出会被收集，用于改进 NVIDIA 的产品，包括 AI 模型
- ❌ <img src="../images/logos/opencode.png" width="20" height="20" alt=""> **[OpenCode](https://opencode.ai/)** [OpenCode Console](https://opencode.ai/console)：免费套餐数据可用于训练（[政策](https://opencode.ai/docs/console/models/)）
  - 模型：Big Pickle、Crux-Alpha Free、Tidepool Alpha Free、Iceman Free、Flint 1.1 Free、Nemotron 3.5 Lightning Free、Nemotron 3.5 Super VL Free
  - Tidepool Alpha、Iceman、Flint 1.1 和 NVIDIA Nemotron 的免费端点
- ❌ <img src="../images/logos/openrouter.png" width="20" height="20" alt=""> **[OpenRouter](https://openrouter.ai/)** [OpenRouter 免费模型（:free 后缀）](https://openrouter.ai/models?max_price=0)：免费套餐数据可用于训练（[政策 1](https://openrouter.ai/docs/features/privacy-and-logging) · [政策 2](https://openrouter.ai/api/frontend/v1/stats/endpoint?permaslug=prime-intellect/intellect-4-20261218&variant=free) · [政策 3](https://openrouter.ai/api/frontend/v1/stats/endpoint?permaslug=particle-ai/particle-1-20261027&variant=free)）
  - 模型：LiquidAI: LFM3-1.7B（free）、NVIDIA: Nemotron 3.5 Super VL（free）、NVIDIA: Nemotron 3.5 Lightning（free）、NVIDIA: Nemotron 3 Ultra（free）、NVIDIA: Nemotron 3 Nano Omni（free）、Prime Intellect: INTELLECT-4（free）、Particle AI: Particle-1（free）
- ❌ <img src="../images/logos/poe.png" width="20" height="20" alt=""> **[Poe](https://poe.com/explore)** [Poe.com（免费套餐）](https://poe.com/explore)：免费套餐数据可用于训练（[政策](https://poe.com/pages/privacy-center)）
  - 带半阴影盾牌图标的第三方开发者机器人可能会用于训练；带全阴影盾牌图标的官方机器人则不会
- ❌ **[Requesty](https://www.requesty.ai/)** [Requesty free plan](https://www.requesty.ai/pricing)：免费套餐数据可用于训练（[政策](https://www.requesty.ai/privacy)）
- ❌ <img src="../images/logos/vercel.png" width="20" height="20" alt=""> **[Vercel](https://vercel.com/)** [AI Gateway 免费套餐（每月 $5 额度，零定价模型）](https://vercel.com/docs/ai-gateway/pricing)：免费套餐数据可用于训练（[政策](https://vercel.com/docs/ai-gateway/security-and-compliance/disallow-prompt-training)）
  - 模型：Nemotron 3.5 Lightning Free、Beam 1.0 Contributor
  - 目录说明：提供商可能保留提示词和回复用于改进模型；没有任何提供商被标记为 No Training
  - 贡献者条款：Reflection 可能使用提示词和输出改进其模型
- ❌ <img src="../images/logos/windsurf.png" width="20" height="20" alt=""> **[Windsurf (Cognition)](https://cognition.ai)** [Windsurf / Devin](https://devin.ai/desktop)：免费套餐数据可用于训练（[政策](https://docs.devin.ai/admin/security)）
  - 仅付费方案提供关闭选项

## 👉 下一步

- 🔧 在能关闭的地方关闭训练：[隐私设置](17-privacy-settings.md)
- 🔐 选择一个不训练的模型：[私有免费模型](07-private-models.md)

## 📚 来源

本节引用的每个公开页面，均已逐一打开并核对：

1. <https://console.groq.com/docs/your-data>
2. <https://www.alibabacloud.com/help/en/model-studio/data-retention-policy>
3. <https://legal.mistral.ai/terms/privacy-policy/>
4. <https://kiro.dev/docs/privacy-and-security/data-protection/>
5. <https://www.alibabacloud.com/>
6. <https://www.alibabacloud.com/help/en/model-studio/what-is-model-studio>
7. <https://www.alibabacloud.com/help/en/model-studio/privacy-notice>
8. <https://www.cerebras.ai>
9. <https://www.cerebras.ai/inference>
10. <https://www.cerebras.ai/privacy-policy>
11. <https://www.cloudflare.com/>
12. <https://developers.cloudflare.com/workers-ai/platform/pricing/>
13. <https://developers.cloudflare.com/workers-ai/platform/data-usage/>
14. <https://duckduckgo.com/>
15. <https://duck.ai/>
16. <https://duckduckgo.com/duckduckgo-help-pages/duckai/ai-chat-privacy>
17. <https://groq.com/>
18. <https://console.groq.com/docs/overview>
19. <https://console.groq.com/docs/legal/services-agreement>
20. <https://www.jetbrains.com/>
21. <https://www.jetbrains.com/help/ai-assistant/licensing-and-subscriptions.html>
22. <https://www.jetbrains.com/legal/docs/terms/product_data_collection_faq/>
23. <https://junie.jetbrains.com/>
24. <https://www.microsoft.com/>
25. <https://copilot.com/>
26. <https://support.microsoft.com/en-us/privacy/microsoft-copilot/activity-history>
27. <https://opencode.ai/>
28. <https://opencode.ai/console>
29. <https://opencode.ai/docs/console/models/>
30. <https://openrouter.ai/>
31. <https://openrouter.ai/models?max_price=0>
32. <https://openrouter.ai/docs/features/privacy-and-logging>
33. <https://openrouter.ai/api/frontend/v1/stats/endpoint?permaslug=langchain/raven-1-20261208&variant=free>
34. <https://openrouter.ai/api/frontend/v1/stats/endpoint?permaslug=perplexity/pplx-decider-v1.3-20261112&variant=free>
35. <https://openrouter.ai/api/frontend/v1/stats/endpoint?permaslug=perplexity/pplx-decider-flash-v1.3-20261112&variant=free>
36. <https://openrouter.ai/api/frontend/v1/stats/endpoint?permaslug=respan/span-01-lite-20260925&variant=free>
37. <https://openrouter.ai/api/frontend/v1/stats/endpoint?permaslug=antdigital/lingdt-decision-fast-1.0-20261126&variant=free>
38. <https://www.scaleway.com/>
39. <https://www.scaleway.com/en/docs/generative-apis/security/data-privacy/>
40. <https://z.ai/model-api>
41. <https://docs.z.ai/legal-agreement/privacy-policy>
42. <https://kiro.dev/>
43. <https://www.anthropic.com/>
44. <https://claude.com/pricing>
45. <https://privacy.claude.com/en/articles/10023548-how-long-do-you-store-my-data>
46. <https://www.deepseek.com/>
47. <https://cdn.deepseek.com/policies/en-US/deepseek-privacy-policy.html>
48. <https://github.com/>
49. <https://docs.github.com/en/copilot/get-started/plans>
50. <https://github.blog/news-insights/company-news/updates-to-github-copilot-interaction-data-usage-policy/>
51. <https://www.google.com/>
52. <https://gemini.google.com/>
53. <https://support.google.com/gemini/answer/13594961>
54. <https://antigravity.google/>
55. <https://antigravity.google/terms>
56. <https://ai.meta.com/>
57. <https://muse.ai/blog/security-and-safety-for-ai-agents-our-approach-with-muse>
58. <https://mistral.ai/>
59. <https://docs.mistral.ai/vibe/code/cli>
60. <https://help.mistral.ai/en/articles/455207-can-i-opt-out-of-my-input-or-output-data-being-used-for-training>
61. <https://mistral.ai/pricing/>
62. <https://www.moonshot.ai/>
63. <https://www.kimi.com/>
64. <https://www.kimi.com/en/help/others/data-usage>
65. <https://openai.com>
66. <https://openai.com/chatgpt/pricing>
67. <https://help.openai.com/en/articles/7730893-data-controls-faq>
68. <https://openai.com/codex>
69. <https://openai.com/policies/how-your-data-is-used-to-improve-model-performance/>
70. <https://openrouter.ai/docs/guides/privacy/provider-logging>
71. <https://www.perplexity.ai/help-center/en/articles/11564572-data-collection-at-perplexity>
72. <https://ai4all.go.kr/page/service>
73. <https://www.womennews.co.kr/news/articleView.html?idxno=285807>
74. <https://spacexsi.com>
75. <https://cursor.com>
76. <https://spacexsi.com/legal/faq>
77. <https://grok.com/>
78. <https://vercel.com/>
79. <https://vercel.com/docs/ai-gateway/pricing>
80. <https://vercel.com/docs/ai-gateway/security-and-compliance/disallow-prompt-training>
81. <https://chat.z.ai/>
82. <https://aider.chat>
83. <https://aider.chat/docs/llms.html>
84. <https://blog.jetbrains.com/junie/2026/10/junie-local-rtx-spark/>
85. <https://qoder.com/privacy-policy>
86. <https://www.siliconflow.com/>
87. <https://docs.siliconflow.com/en/userguide/introduction>
88. <https://docs.siliconflow.com/en/legals/privacy-policy>
89. <https://qwen.ai/>
90. <https://chat.qwen.ai/>
91. <https://qwen.ai/privacypolicy>
92. <https://cohere.com/>
93. <https://docs.cohere.com/docs/rate-limits>
94. <https://cohere.com/privacy>
95. <https://freebuff.com/privacy-policy>
96. <https://freepi.ai/privacy>
97. <https://aistudio.google.com/>
98. <https://ai.google.dev/gemini-api/docs>
99. <https://ai.google.dev/gemini-api/terms>
100. <https://kilo.ai/>
101. <https://kilo.ai/docs/getting-started/using-kilo-for-free>
102. <https://kilo.ai/docs/code-with-ai/agents/auto-model>
103. <https://kilo.ai/docs/gateway/models-and-providers>
104. <https://ai.meta.com/meta-ai/>
105. <https://www.meta.com/help/artificial-intelligence/943942350800511/>
106. <https://www.nvidia.com/>
107. <https://build.nvidia.com/>
108. <https://www.nvidia.com/en-us/about-nvidia/privacy-policy/>
109. <https://assets.ngc.nvidia.com/products/api-catalog/legal/NVIDIA%20API%20Trial%20Terms%20of%20Service.pdf>
110. <https://openrouter.ai/api/frontend/v1/stats/endpoint?permaslug=prime-intellect/intellect-4-20261218&variant=free>
111. <https://openrouter.ai/api/frontend/v1/stats/endpoint?permaslug=particle-ai/particle-1-20261027&variant=free>
112. <https://poe.com/explore>
113. <https://poe.com/pages/privacy-center>
114. <https://www.requesty.ai/>
115. <https://www.requesty.ai/pricing>
116. <https://www.requesty.ai/privacy>
117. <https://cognition.ai>
118. <https://devin.ai/desktop>
119. <https://docs.devin.ai/admin/security>

---

[🏠 首页](../README.md) · [◀ Qwen4-35B-A3B 在 AMD 和 NVIDIA 迷你工作站上的表现](15-qwen4-on-pcs.md) · [隐私设置：关闭训练 ▶](17-privacy-settings.md)

<sub>最后更新 1/2/27。仅引用公开来源。</sub>
