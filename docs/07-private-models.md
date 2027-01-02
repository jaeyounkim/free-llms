[🏠 Home](../README.md) · [◀ Free model APIs](06-free-apis.md) · [Free models through routers ▶](08-routers.md)

# 🔐 Private free models: free and no training on your data

Every free cloud model whose provider's policy says your prompts and outputs are **not used for training** (✅), grouped by provider, with exactly how much of it is free.

![How many free no-training (✅) models each provider offers](../images/private_models.png)

> 📑 **On this page:** [🧭 How to read a card](#-how-to-read-a-card) · [⚠️ Before you rely on ✅](#%EF%B8%8F-before-you-rely-on-) · [📋 Every no-training model](#-every-no-training-model) · [🔑 No sign-up to try: OVHcloud AI Endpoints](#-no-sign-up-to-try-ovhcloud-ai-endpoints)

## 🧭 How to read a card

- 🎁 **Free amount:** requests and tokens per minute or per day, as the provider states them
  - "not published" means the provider gives no number
- 🔄 **Resets:** when the free amount refills
- 📏 **Context:** how much text one request can hold
- 📎 **Source:** the provider page the numbers come from

## ⚠️ Before you rely on ✅

- **✅ is not "private":** the provider still receives your prompt, and some keep it for a while, for example for abuse checks.
- **Confidential work:** use a [local model](10-run-locally.md) instead.
- **What each mark means:** [🛡️ Privacy](16-privacy.md).
- **OpenCode free chat models work only in OpenCode:** other coding agents need its paid models or Go ([OpenCode docs](https://opencode.ai/docs/console/models/)).
- **Not every free OpenCode model is ✅:** some may use your data to improve the model while free. Check the Privacy part of the [same page](https://opencode.ai/docs/console/models/) before you pick one.
- **Same model, different terms:** a mark covers a model at one provider, not everywhere. Flint 1.1 is ✅ on OpenRouter below ([OpenRouter](https://openrouter.ai/provider/recursive)), but OpenCode's free Flint 1.1 may use your data to improve the model ([OpenCode docs](https://opencode.ai/docs/console/models/)). Both may keep your prompts for up to 30 days.

## 📋 Every no-training model

- **Order:** providers with the most ✅ models first; one-time credits last.

**On this list (11 providers, 12 offerings):**

- ✅ [OpenRouter](#-openrouter): 12 models
- ✅ [DuckDuckGo](#-duckduckgo): 6 models
- ✅ [OpenCode](#-opencode): 5 models
- ✅ [Groq](#-groq): 3 models
- ✅ [Z.ai](#-zai): 3 models
- ✅ [Cloudflare](#-cloudflare): 2 models
- ✅ [JetBrains](#-jetbrains--jetbrains-ai-ai-assistant-ai-free-tier): 1 model
- ✅ [JetBrains](#-jetbrains--junie-coding-agent-in-jetbrains-ides-via-air-junie-cli-githubgitlab): 1 model
- ✅ [Microsoft](#-microsoft): 1 model
- ✅ [Cerebras](#-cerebras): 3 models (one-time credit)
- ✅ [Scaleway](#-scaleway): 2 models (one-time credit)
- ✅ [Alibaba Cloud](#-alibaba-cloud): 1 model (one-time credit)

### <img src="../images/logos/openrouter.png" width="20" height="20" alt=""> [OpenRouter](https://openrouter.ai/)

<sub>[OpenRouter free models (:free suffix)](https://openrouter.ai/models?max_price=0) · 12 no-training models</sub>

- **[Recursive: Flint Latest (free)](https://openrouter.ai/~recursive/flint-latest:free)**
  - 🎁 One limit per account, shared by all free models: 20 requests a minute and 50 requests a day (1,000 a day once you have bought at least 10 credits). Max output 235,929 tokens.
  - 🛡️ No training (alias of Recursive Flint; OpenRouter provider table: Recursive does not train)
  - 🔄 Resets: daily count resets at 00:00 UTC; per-minute limit also applies
  - 📏 Context: 262,144 tokens
  - 📎 [Source 1](https://openrouter.ai/api/v1/models) · [Source 2](https://openrouter.ai/docs/api_reference/limits)
- **[Recursive: Flint 1.1 (free)](https://openrouter.ai/recursive/flint-v1.1:free)**
  - 🎁 One limit per account, shared by all free models: 20 requests a minute and 50 requests a day (1,000 a day once you have bought at least 10 credits). Max output 235,929 tokens.
  - 🛡️ No training (OpenRouter provider table: Recursive does not train)
  - 🔄 Resets: daily count resets at 00:00 UTC; per-minute limit also applies
  - 📏 Context: 262,144 tokens
  - 📎 [Source 1](https://openrouter.ai/api/v1/models) · [Source 2](https://openrouter.ai/docs/api_reference/limits)
- **[ScaleDown: Toolcall (free)](https://openrouter.ai/scaledown/toolcall:free)**
  - 🎁 One limit per account, shared by all free models: 20 requests a minute and 50 requests a day (1,000 a day once you have bought at least 10 credits). Max output 900,000 tokens.
  - 🛡️ No training (OpenRouter provider table: ScaleDown does not train)
  - 🔄 Resets: daily count resets at 00:00 UTC; per-minute limit also applies
  - 📏 Context: 1,000,000 tokens
  - 📎 [Source 1](https://openrouter.ai/api/v1/models) · [Source 2](https://openrouter.ai/docs/api_reference/limits)
- **[Z.ai: GLM Latest (free)](https://openrouter.ai/~z-ai/glm-latest:free)**
  - 🎁 One limit per account, shared by all free models: 20 requests a minute and 50 requests a day (1,000 a day once you have bought at least 10 credits). Max output 943,718 tokens.
  - 🛡️ No training (alias; its current GLM 5.3 free endpoint is served by Decart, which OpenRouter lists as does not train)
  - 🔄 Resets: daily count resets at 00:00 UTC; per-minute limit also applies
  - 📏 Context: 1,048,576 tokens
  - 📎 [Source 1](https://openrouter.ai/api/v1/models) · [Source 2](https://openrouter.ai/docs/api_reference/limits)
- **[Z.ai: GLM 5.3 (free)](https://openrouter.ai/z-ai/glm-5.3:free)**
  - 🎁 One limit per account, shared by all free models: 20 requests a minute and 50 requests a day (1,000 a day once you have bought at least 10 credits). Max output 943,718 tokens.
  - 🛡️ No training (only provider is Decart; OpenRouter provider table: does not train)
  - 🔄 Resets: daily count resets at 00:00 UTC; per-minute limit also applies
  - 📏 Context: 1,048,576 tokens
  - 📎 [Source 1](https://openrouter.ai/api/v1/models) · [Source 2](https://openrouter.ai/docs/api_reference/limits)
- **[Google: Gemma 4 26B A4B (free)](https://openrouter.ai/google/gemma-4-26b-a4b-it:free)**
  - 🎁 One limit per account, shared by all free models: 20 requests a minute and 50 requests a day (1,000 a day once you have bought at least 10 credits). Max output 32,768 tokens.
  - 🛡️ No training (OpenRouter provider table: Google AI Studio does not train)
  - 🔄 Resets: daily count resets at 00:00 UTC; per-minute limit also applies
  - 📏 Context: 262,144 tokens
  - 📎 [Source 1](https://openrouter.ai/api/v1/models) · [Source 2](https://openrouter.ai/docs/api_reference/limits)
- **[Google: Gemma 4 31B (free)](https://openrouter.ai/google/gemma-4-31b-it:free)**
  - 🎁 One limit per account, shared by all free models: 20 requests a minute and 50 requests a day (1,000 a day once you have bought at least 10 credits). Max output 32,768 tokens.
  - 🛡️ No training (OpenRouter provider table: Google AI Studio does not train)
  - 🔄 Resets: daily count resets at 00:00 UTC; per-minute limit also applies
  - 📏 Context: 262,144 tokens
  - 📎 [Source 1](https://openrouter.ai/api/v1/models) · [Source 2](https://openrouter.ai/docs/api_reference/limits)
- **LangChain: raven-1 (free)**
  - 🎁 Free (no per-token charge), but not a chat model: you send a state and typed questions to POST /api/v1/decisions and get typed answers back.
  - 🛡️ No training (OpenRouter endpoint record for the free variant: training: false)
  - 📎 [Source 1](https://openrouter.ai/langchain/raven-1:free) · [Source 2](https://openrouter.ai/api/v1/models/langchain/raven-1-20261208/endpoints) · [Source 3](https://openrouter.ai/docs/guides/features/decisions) · [Source 4](https://openrouter.ai/docs/api_reference/limits)
- **[Perplexity: Decider V1.3 (free)](https://openrouter.ai/perplexity/pplx-decider-v1.3:free)**
  - 🎁 Free (no per-token charge), but not a chat model: you send a state and typed questions to POST /api/v1/decisions and get typed answers back.
  - 🛡️ No training (OpenRouter endpoint record for the free variant: training: false)
  - 📎 [Source 1](https://openrouter.ai/perplexity/pplx-decider-v1.3:free) · [Source 2](https://openrouter.ai/docs/guides/features/decisions) · [Source 3](https://openrouter.ai/docs/api_reference/limits)
- **Perplexity: Decider Flash V1.3 (free)**
  - 🎁 Free (no per-token charge), but not a chat model: you send a state and typed questions to POST /api/v1/decisions and get typed answers back.
  - 🛡️ No training (OpenRouter endpoint record for the free variant: training: false)
  - 📎 [Source 1](https://openrouter.ai/api/v1/models?output_modalities=decisions) · [Source 2](https://openrouter.ai/collections/free-models) · [Source 3](https://openrouter.ai/docs/api_reference/limits)
- **Respan: Span-01 Lite (free)**
  - 🎁 Free (no per-token charge), but not a chat model: you send a conversation span and behavior questions to POST /api/v1/decisions and get probabilities back.
  - 🛡️ No training (OpenRouter endpoint record for the free variant: training: false)
  - 📎 [Source 1](https://openrouter.ai/respan/span-01-lite:free) · [Source 2](https://openrouter.ai/api/v1/models?output_modalities=decisions) · [Source 3](https://openrouter.ai/docs/api_reference/limits)
- **Ant Digital: LingDT Decision Fast 1.0 (free)**
  - 🎁 Free (no per-token charge), but not a chat model: you send a state and typed questions to POST /api/v1/decisions and get typed answers back.
  - 🛡️ No training (OpenRouter endpoint record for the free variant: training: false)
  - 📎 [Source 1](https://openrouter.ai/antdigital/lingdt-decision-fast-1.0:free) · [Source 2](https://openrouter.ai/api/v1/models?output_modalities=decisions) · [Source 3](https://openrouter.ai/docs/api_reference/limits)

### <img src="../images/logos/duckduckgo.png" width="20" height="20" alt=""> [DuckDuckGo](https://duckduckgo.com/)

<sub>[Duck.ai (duck.ai)](https://duck.ai/) · 6 no-training models</sub>

- 🎁 **Shared free limit:** Free with one daily usage limit across Duck.ai (no per-model limit is stated); the number of messages is not published. Plus subscribers get higher limits, and Pro gets 2x the Plus limits.
  - 🔄 Resets: daily; the page gives midnight UTC for subscriber daily limits (subscriber weekly limits reset Sunday midnight UTC)
  - 📎 [Source](https://duckduckgo.com/duckduckgo-help-pages/duckai/usage-limits)
- **[GPT-6 Luna](https://duckduckgo.com/duckduckgo-help-pages/duckai/chat-models)**
- **[GPT-5.4 mini](https://duckduckgo.com/duckduckgo-help-pages/duckai/chat-models)**
- **[Claude Haiku 5.5](https://duckduckgo.com/duckduckgo-help-pages/duckai/chat-models)**
- **[Mistral Small 4](https://duckduckgo.com/duckduckgo-help-pages/duckai/chat-models)**
- **[gpt-oss-120b](https://duckduckgo.com/duckduckgo-help-pages/duckai/chat-models)**
- **[Gemma 4 31B](https://duckduckgo.com/duckduckgo-help-pages/duckai/chat-models)**

### <img src="../images/logos/opencode.png" width="20" height="20" alt=""> [OpenCode](https://opencode.ai/)

<sub>[OpenCode Console](https://opencode.ai/console) · 5 no-training models</sub>

- **[DeepSeek V4.1 Flash 1214 Free](https://opencode.ai/docs/console/models/)**
  - 🎁 Free in OpenCode for a limited time. No request or token limit is published.
  - 📎 [Source](https://opencode.ai/docs/console/models/)
- **[MiMo-V2.6-Flash Free](https://opencode.ai/docs/console/models/)**
  - 🎁 Free in OpenCode for a limited time while the team collects feedback. No request or token limit is published.
  - 🛡️ No training (not listed among the exceptions to the zero-retention, no-training default)
  - 📎 [Source](https://opencode.ai/docs/console/models/)
- **[Hy4.1 flash Free](https://opencode.ai/docs/console/models/)**
  - 🎁 Free on OpenCode for a limited time.
  - 📎 [Source](https://opencode.ai/docs/console/models/)
- **[Muse Ember 1.1 Free](https://opencode.ai/docs/console/models/)**
  - 🎁 Free in OpenCode for a limited time, only in certain regions. No request or token limit is published.
  - 🛡️ No training (listed as not used for training)
  - 📎 [Source](https://opencode.ai/docs/console/models/)
- **[Jev 1.13 Free](https://opencode.ai/docs/console/models/)**
  - 🎁 Free in OpenCode for a limited time. Jev is a decision model: it answers typed questions with values and probabilities, not chat text. No request or token limit is published.
  - 🛡️ No training (not listed as an exception, so the no-training default applies)
  - 📎 [Source](https://opencode.ai/docs/console/models/)

### <img src="../images/logos/groq.png" width="20" height="20" alt=""> [Groq](https://groq.com/)

<sub>[GroqCloud API](https://console.groq.com/docs/overview) · 3 no-training models</sub>

- 🎁 **Free amount (each model):** 10 requests a minute, 100 requests a day, 8,000 tokens a minute, 200,000 tokens a day. Limits are per organization; cached tokens do not count.
- **[openai/gpt-oss-120b](https://console.groq.com/docs/rate-limits)**
  - 🔄 Resets: per minute and per day (reset method not published)
  - 📏 Context: 131,072 tokens (max output 65,536)
  - 📎 [Source 1](https://console.groq.com/docs/rate-limits) · [Source 2](https://console.groq.com/docs/models)
- **[openai/gpt-oss-20b](https://console.groq.com/docs/rate-limits)**
  - 🔄 Resets: per minute and per day (reset method not published)
  - 📏 Context: 131,072 tokens (max output 65,536)
  - 📎 [Source 1](https://console.groq.com/docs/rate-limits) · [Source 2](https://console.groq.com/docs/models)
- **[qwen/qwen3.8-27b](https://console.groq.com/docs/rate-limits)**
  - 🔄 Resets: per minute and per day (reset method not published)
  - 📏 Context: 131,072 tokens (max output 16,384)
  - 📎 [Source 1](https://console.groq.com/docs/rate-limits) · [Source 2](https://console.groq.com/docs/models)

### <img src="../images/logos/zai.png" width="20" height="20" alt=""> [Z.ai](https://z.ai/model-api)

<sub>[Z.ai API platform](https://z.ai/model-api) · 3 no-training models</sub>

- 🛡️ **Privacy:** ✅ no training (API content not used for training except abuse prevention, safety, or feedback you submit)
- 🎁 **Free amount (each model):** Free: $0 for input and output tokens (a standing price, not a credit). Rate limits are only shown in the signed-in console, not published.
- **[GLM-4.7-Flash](https://huggingface.co/zai-org/GLM-4.7-Flash)**
  - 🔄 Resets: not applicable (standing free price)
  - 📏 Context: 200K tokens (max output 128K)
  - 📎 [Source 1](https://docs.z.ai/guides/overview/pricing) · [Source 2](https://docs.z.ai/guides/llm/glm-4.7)
- **[GLM-4.5-Flash](https://docs.z.ai/guides/overview/pricing)**
  - 🔄 Resets: not applicable (standing free price)
  - 📏 Context: 128K tokens (stated for the GLM-4.5 series on Z.ai's GLM-4.5 page)
  - 📎 [Source 1](https://docs.z.ai/guides/overview/pricing) · [Source 2](https://docs.z.ai/guides/llm/glm-4.5)
- **[GLM-4.6V-Flash](https://huggingface.co/zai-org/GLM-4.6V-Flash)**
  - 🔄 Resets: not applicable (standing free price)
  - 📏 Context: 128K tokens
  - 📎 [Source 1](https://docs.z.ai/guides/overview/pricing) · [Source 2](https://docs.z.ai/guides/vlm/glm-4.6v)

### <img src="../images/logos/cloudflare.png" width="20" height="20" alt=""> [Cloudflare](https://www.cloudflare.com/)

<sub>[Workers AI (10,000 free Neurons a day, shared across the catalog)](https://developers.cloudflare.com/workers-ai/platform/pricing/) · 2 no-training models</sub>

- 🎁 **Shared free limit:** 10,000 free Neurons a day, shared by all Workers AI models
  - 🔄 Resets: daily at 00:00 UTC
- **[GPT-OSS 120B](https://developers.cloudflare.com/workers-ai/platform/pricing/)**
  - 🎁 about 314,288 input or 146,666 output tokens a day, derived from 31,818/68,182 Neurons per M tokens. 300 requests a minute.
  - 📏 Context: 128,000 tokens
  - 📎 [Source 1](https://developers.cloudflare.com/workers-ai/platform/pricing/) · [Source 2](https://developers.cloudflare.com/workers-ai/platform/limits/) · [Source 3](https://developers.cloudflare.com/workers-ai/models/gpt-oss-120b/)
- **[Llama 3.1 8B Instruct FP8 Fast](https://developers.cloudflare.com/workers-ai/platform/pricing/)**
  - 🎁 about 2,427,774 input or 286,796 output tokens a day, derived from 4,119/34,868 Neurons per M tokens. 300 requests a minute.
  - 📏 Context: not published for the -fast variant (the sibling llama-3.1-8b-instruct-fp8 page says 32,000 tokens)
  - 📎 [Source 1](https://developers.cloudflare.com/workers-ai/platform/pricing/) · [Source 2](https://developers.cloudflare.com/workers-ai/platform/limits/) · [Source 3](https://developers.cloudflare.com/workers-ai/models/llama-3.1-8b-instruct-fp8/)

### <img src="../images/logos/jetbrains.png" width="20" height="20" alt=""> [JetBrains](https://www.jetbrains.com/) · [JetBrains AI (AI Assistant), AI Free tier](https://www.jetbrains.com/help/ai-assistant/licensing-and-subscriptions.html)

<sub>[JetBrains AI (AI Assistant), AI Free tier](https://www.jetbrains.com/help/ai-assistant/licensing-and-subscriptions.html) · 1 no-training model</sub>

- 🛡️ **Privacy:** ✅ no training (by default; the non-commercial IDE license turns on detailed data sharing by default, which can train JetBrains models such as Mellum, until you [switch it off](17-privacy-settings.md))
- **[JetBrains AI cloud models (not named for AI Free)](https://www.jetbrains.com/help/ai-assistant/licensing-and-subscriptions.html)**
  - 🎁 3 AI credits every 30 days (1 credit = $1). How many requests or tokens a credit buys is not published.
  - 🔄 Resets: every 30 days
  - 📎 [Source](https://www.jetbrains.com/help/ai-assistant/licensing-and-subscriptions.html)

### <img src="../images/logos/jetbrains.png" width="20" height="20" alt=""> [JetBrains](https://www.jetbrains.com/) · [Junie (coding agent in JetBrains IDEs via Air, Junie CLI, GitHub/GitLab)](https://junie.jetbrains.com/)

<sub>[Junie (coding agent in JetBrains IDEs via Air, Junie CLI, GitHub/GitLab)](https://junie.jetbrains.com/) · 1 no-training model</sub>

- 🛡️ **Privacy:** ✅ no training (by default; the non-commercial IDE license turns on detailed data sharing by default, which can train JetBrains models such as Mellum, until you [switch it off](17-privacy-settings.md))
- **Junie Lite (currently GPT-6 Luna)**
  - 🎁 Junie Lite is a free model tier on every JetBrains account, no card needed.
  - 📎 [Source](https://junie.jetbrains.com/)

### <img src="../images/logos/microsoft.png" width="20" height="20" alt=""> [Microsoft](https://www.microsoft.com/)

<sub>[Microsoft Copilot (free, standalone app)](https://copilot.com/) · 1 no-training model</sub>

- 🛡️ **Privacy:** ✅ no training (updated Copilot app since 8/18/26: prompts, responses and files not used to train foundation models)
- **[Models chosen by Microsoft (not named)](https://www.microsoft.com/en-us/copilot/pricing/individuals)**
  - 🎁 Limited free version, subject to available capacity and limits. When you hit a limit, upgrade or come back later. No message or token numbers are published.
  - 📎 [Source](https://www.microsoft.com/en-us/copilot/pricing/individuals)

### <img src="../images/logos/cerebras.png" width="20" height="20" alt=""> [Cerebras](https://www.cerebras.ai)

<sub>[Cerebras Inference (Free Trial tier)](https://www.cerebras.ai/inference) (one-time credit) · 3 no-training models</sub>

- **[GPT OSS 120B](https://www.cerebras.ai/pricing)**
  - 🎁 One-time $5 credit (card required, expires 30 days after activation). 5 requests a minute, 1,000,000 tokens a day. $5 buys about 14,285,714 input or 6,666,667 output tokens, derived from $0.35/$0.75 per M tokens.
  - 🔄 Resets: credit expires 30 days after activation; rate limits refill continuously
  - 📏 Context: 65K tokens on the free trial (131K on paid)
  - 📎 [Source 1](https://inference-docs.cerebras.ai/support/rate-limits) · [Source 2](https://www.cerebras.ai/pricing) · [Source 3](https://inference-docs.cerebras.ai/models/overview)
- **[Qwen 3.8 27B](https://www.cerebras.ai/pricing)**
  - 🎁 One-time $5 credit (card required, expires 30 days after activation). 300 requests a minute, no hourly or daily token cap. $5 buys about 5,050,505 input or 3,355,705 output tokens, derived from $0.99/$1.49 per M tokens.
  - 🔄 Resets: credit expires 30 days after activation; rate limits refill continuously
  - 📏 Context: 64K tokens on the free trial (128K on paid)
  - 📎 [Source 1](https://inference-docs.cerebras.ai/support/rate-limits) · [Source 2](https://www.cerebras.ai/pricing) · [Source 3](https://inference-docs.cerebras.ai/models/overview)
- **[Inkling 2 Small (Preview)](https://inference-docs.cerebras.ai/support/rate-limits)**
  - 🎁 One-time $5 credit (card required, expires 30 days after activation). 15 requests a minute, 1,000,000 tokens a day. $5 buys about 26,315,789 input or 3,333,333 output tokens, derived from $0.19/$1.50 per M tokens.
  - 🔄 Resets: credit expires 30 days after activation; rate limits refill continuously. Preview on Cerebras until 1/13/27
  - 📏 Context: 64K tokens on the free trial (262K on paid)
  - 📎 [Source 1](https://inference-docs.cerebras.ai/support/rate-limits) · [Source 2](https://www.cerebras.ai/pricing) · [Source 3](https://inference-docs.cerebras.ai/models/overview)

### <img src="../images/logos/scaleway.png" width="20" height="20" alt=""> [Scaleway](https://www.scaleway.com/)

<sub>Scaleway Generative APIs (serverless) (one-time credit) · 2 no-training models</sub>

- 🎁 **Shared free limit:** Your first 1,000,000 tokens are free, one time, shared by all models. Needs a payment method on file.
  - 🔄 Resets: one-time; no expiry date published
  - 📎 [Source 1](https://www.scaleway.com/en/docs/generative-apis/faq/) · [Source 2](https://www.scaleway.com/en/pricing/model-as-a-service/) · [Source 3](https://www.scaleway.com/en/docs/generative-apis/reference-content/supported-models/) · [Source 4](https://www.scaleway.com/en/docs/organizations-and-projects/organization/organization-quotas/)
- **[GLM-5.3](https://huggingface.co/zai-org/GLM-5.3)**
  - 🎁 Per-minute limits for this model are not published.
  - 📏 Context: 256K tokens during preview (max output 24K)
- **[DeepSeek V4.1 Flash 1017](https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash-1017)**
  - 🎁 Per-minute limits for this model are not published.
  - 📏 Context: 256K tokens during preview (max output 32K)

### <img src="../images/logos/alibaba-cloud.png" width="20" height="20" alt=""> [Alibaba Cloud](https://www.alibabacloud.com/)

<sub>[Alibaba Cloud Model Studio (Singapore region)](https://www.alibabacloud.com/help/en/model-studio/what-is-model-studio) (one-time credit) · 1 no-training model</sub>

- **Varies (newly released Qwen and GLM models)**
  - 🎁 New Singapore-region accounts get 1,000,000 free tokens per model for 90 days, not shared between models. Includes qwen4-max, qwen3.8-max, qwen3.8-flash, qwen3.6-flash, qwen3.5-flash, qwen-flash, qwen-mt-plus/flash/lite and glm-5.3.
  - 🔄 Resets: one-time per model; valid 90 days from the latest of account activation, model release or quota approval; unused quota expires
  - 📏 Context: varies by model (no single number)
  - 📎 [Source 1](https://www.alibabacloud.com/help/en/model-studio/new-free-quota) · [Source 2](https://www.alibabacloud.com/help/en/model-studio/model-pricing) · [Source 3](https://www.alibabacloud.com/help/en/model-studio/rate-limit)

## 🔑 No sign-up to try: OVHcloud AI Endpoints

- ✅ **No training:** "Your data is never used to train our models" ([OVHcloud](https://www.ovhcloud.com/en/public-cloud/ai-endpoints/)).
- 🎁 **Without an API key:** 2 requests a minute, per IP and per model ([limits](https://docs.ovhcloud.com/en/guides/public-cloud/ai-machine-learning/ai-endpoints-capabilities)), in OVHcloud's playground ([OVHcloud](https://www.ovhcloud.com/en/public-cloud/free-ai-api/)).
- 💳 **With a key:** 400 requests a minute, per project and per model. The key needs a payment method on file ([getting started](https://docs.ovhcloud.com/en/guides/public-cloud/ai-machine-learning/ai-endpoints-getting-started)).
- 🆓 **Listed as Free** ([catalog](https://www.ovhcloud.com/en/public-cloud/ai-endpoints/catalog/)):
  - `Olala-v1.0-mini-7A1B`: chat and tool calling, 32K context
  - `Olala-v1.0-summarise`: summaries, 62K context
  - `Olala-v1.0-translate`: translation, 8K context
- 🔌 **API address** (OpenAI-style, same on Windows, macOS and Linux): `https://oai.endpoints.kepler.ai.cloud.ovh.net/v1` ([model page](https://www.ovhcloud.com/en/public-cloud/ai-endpoints/catalog/olala-v1-0-mini-7a1b/)). OVHcloud's docs say API calls need a key ([docs](https://docs.ovhcloud.com/en/guides/public-cloud/ai-machine-learning/ai-endpoints-capabilities)).

## 📚 Sources

Every public page this section cites, opened and checked:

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

[🏠 Home](../README.md) · [◀ Free model APIs](06-free-apis.md) · [Free models through routers ▶](08-routers.md)

<sub>Last updated 1/2/27. Public sources only.</sub>
