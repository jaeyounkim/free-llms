[🏠 Home](../README.md) · [◀ Qwen4-35B-A3B on AMD and NVIDIA mini workstations](15-qwen4-on-pcs.md) · [Privacy settings: switch training off ▶](17-privacy-settings.md)

# 🛡️ Privacy: can I trust it with my data?

Every offering in this list carries one mark, taken from the provider's own public policy for the **free** tier. Free and paid tiers often differ.

![The privacy marks and how many offerings carry each](../images/privacy_marks.png)

> 📑 **On this page:** [🏷️ The marks](#%EF%B8%8F-the-marks) · [🧭 Where your prompt goes](#-where-your-prompt-goes) · [⚠️ What the marks cannot promise](#%EF%B8%8F-what-the-marks-cannot-promise) · [⏳ How long do they keep it?](#-how-long-do-they-keep-it) · [📜 Every provider's free-tier policy](#-every-providers-free-tier-policy) · [👉 Next](#-next)

## 🏷️ The marks

- 🔒 **Runs on your own machine**
  - Nothing is sent anywhere
- ✅ **No training**
  - The policy says free-tier prompts and outputs are not used for training
- 🟡 **Opt-out**
  - Used for training unless you switch it off: [how to switch it off](17-privacy-settings.md)
- ❌ **Trains**
  - Free-tier data can be used for training, with no general opt-out
- ❔ **Not stated**
  - The policy does not say: treat it as "may be used"
- ➖ **Not applicable**
  - The tool sends nothing itself; the provider you choose decides

![Does the free tier train on your data? Counts by type of offering](../images/privacy_by_type.png)

## 🧭 Where your prompt goes

![Where your prompt goes: local, cloud with no training, cloud that can train](../images/where_prompt_goes.png)

```mermaid
flowchart LR
  Y(["Your prompt"]) --> L{"Runs on your<br/>machine?"}
  L -->|Yes| S["🔒 Stays with you"]
  L -->|No| C["Sent to the provider's servers"]
  C --> T{"Free-tier policy"}
  T --> A["✅ Not used for training<br/>(may still be kept for abuse checks)"]
  T --> B["🟡 Used unless you opt out"]
  T --> X["❌ Can be used for training"]
```

## ⚠️ What the marks cannot promise

- **Only local models are private by design.**
  - Even a ✅ cloud service still receives your prompt.
- **A policy is not a contract.**
  - Free tiers rarely come with a data processing agreement, and policies change.
  - Most keep data for a while for abuse checks.
- **Routers stack two policies:**
  - the router's own, and
  - the upstream provider's that runs the model.
- **Work data:** follow your employer's rules first.
  - For confidential material, use a [local model](10-run-locally.md) or a paid plan with a signed zero-retention agreement.

## ⏳ How long do they keep it?

"No training" and "not stored" are different things. Some examples:

- **GroqCloud:** not kept by default; logs up to 30 days for errors or suspected abuse, which you can switch off in Data Controls ([Groq](https://console.groq.com/docs/your-data)).
- **Alibaba Cloud Model Studio:** prompts and replies up to 30 days by default, longer if law or security requires ([Alibaba Cloud](https://www.alibabacloud.com/help/en/model-studio/data-retention-policy)).
- **Mistral Vibe:** chats stay until you delete the conversation or your account ([Mistral privacy policy](https://legal.mistral.ai/terms/privacy-policy/)).
- **Kiro Free Tier:** inputs may be kept up to 60 days for abuse detection, apart from your service-improvement opt-out ([Kiro](https://kiro.dev/docs/privacy-and-security/data-protection/)).

## 📜 Every provider's free-tier policy

- **Order:** most private first. A provider with different marks per model appears once per mark.

- ✅ <img src="../images/logos/alibaba-cloud.png" width="20" height="20" alt=""> **[Alibaba Cloud](https://www.alibabacloud.com/)** [Alibaba Cloud Model Studio (Singapore region)](https://www.alibabacloud.com/help/en/model-studio/what-is-model-studio): Policy says free-tier data is not used for training ([policy](https://www.alibabacloud.com/help/en/model-studio/privacy-notice))
- ✅ <img src="../images/logos/cerebras.png" width="20" height="20" alt=""> **[Cerebras](https://www.cerebras.ai)** [Cerebras Inference (Free Trial tier)](https://www.cerebras.ai/inference): Policy says free-tier data is not used for training ([policy](https://www.cerebras.ai/privacy-policy))
- ✅ <img src="../images/logos/cloudflare.png" width="20" height="20" alt=""> **[Cloudflare](https://www.cloudflare.com/)** [Workers AI (10,000 free Neurons a day, shared across the catalog)](https://developers.cloudflare.com/workers-ai/platform/pricing/): Policy says free-tier data is not used for training ([policy](https://developers.cloudflare.com/workers-ai/platform/data-usage/))
- ✅ <img src="../images/logos/duckduckgo.png" width="20" height="20" alt=""> **[DuckDuckGo](https://duckduckgo.com/)** [Duck.ai (duck.ai)](https://duck.ai/): Policy says free-tier data is not used for training ([policy](https://duckduckgo.com/duckduckgo-help-pages/duckai/ai-chat-privacy))
- ✅ <img src="../images/logos/groq.png" width="20" height="20" alt=""> **[Groq](https://groq.com/)** [GroqCloud API](https://console.groq.com/docs/overview): Policy says free-tier data is not used for training ([policy](https://console.groq.com/docs/legal/services-agreement))
- ✅ <img src="../images/logos/jetbrains.png" width="20" height="20" alt=""> **[JetBrains](https://www.jetbrains.com/)** [JetBrains AI (AI Assistant), AI Free tier](https://www.jetbrains.com/help/ai-assistant/licensing-and-subscriptions.html): Policy says free-tier data is not used for training ([policy](https://www.jetbrains.com/legal/docs/terms/product_data_collection_faq/))
  - by default; the non-commercial IDE license turns on detailed data sharing by default, which can train JetBrains models such as Mellum, until you [switch it off](17-privacy-settings.md)
- ✅ <img src="../images/logos/jetbrains.png" width="20" height="20" alt=""> **[JetBrains](https://www.jetbrains.com/)** [Junie (coding agent in JetBrains IDEs via Air, Junie CLI, GitHub/GitLab)](https://junie.jetbrains.com/): Policy says free-tier data is not used for training ([policy](https://www.jetbrains.com/legal/docs/terms/product_data_collection_faq/))
  - by default; the non-commercial IDE license turns on detailed data sharing by default, which can train JetBrains models such as Mellum, until you [switch it off](17-privacy-settings.md)
- ✅ <img src="../images/logos/microsoft.png" width="20" height="20" alt=""> **[Microsoft](https://www.microsoft.com/)** [Microsoft Copilot (free, standalone app)](https://copilot.com/): Policy says free-tier data is not used for training ([policy](https://support.microsoft.com/en-us/privacy/microsoft-copilot/activity-history))
  - updated Copilot app since 8/18/26: prompts, responses and files not used to train foundation models
- ✅ <img src="../images/logos/opencode.png" width="20" height="20" alt=""> **[OpenCode](https://opencode.ai/)** [OpenCode Console](https://opencode.ai/console): Policy says free-tier data is not used for training ([policy](https://opencode.ai/docs/console/models/))
  - Models: DeepSeek V4.1 Flash 1214 Free, MiMo-V2.6-Flash Free, Hy4.1 flash Free, Muse Ember 1.1 Free, Jev 1.13 Free
- ✅ <img src="../images/logos/openrouter.png" width="20" height="20" alt=""> **[OpenRouter](https://openrouter.ai/)** [OpenRouter free models (:free suffix)](https://openrouter.ai/models?max_price=0): Policy says free-tier data is not used for training ([policy 1](https://openrouter.ai/docs/features/privacy-and-logging) · [policy 2](https://openrouter.ai/api/frontend/v1/stats/endpoint?permaslug=langchain/raven-1-20261208&variant=free) · [policy 3](https://openrouter.ai/api/frontend/v1/stats/endpoint?permaslug=perplexity/pplx-decider-v1.3-20261112&variant=free) · [policy 4](https://openrouter.ai/api/frontend/v1/stats/endpoint?permaslug=perplexity/pplx-decider-flash-v1.3-20261112&variant=free) · [policy 5](https://openrouter.ai/api/frontend/v1/stats/endpoint?permaslug=respan/span-01-lite-20260925&variant=free) · [policy 6](https://openrouter.ai/api/frontend/v1/stats/endpoint?permaslug=antdigital/lingdt-decision-fast-1.0-20261126&variant=free))
  - Models: Recursive: Flint Latest (free), Recursive: Flint 1.1 (free), ScaleDown: Toolcall (free), Z.ai: GLM Latest (free), Z.ai: GLM 5.3 (free), Google: Gemma 4 26B A4B (free), Google: Gemma 4 31B (free), LangChain: raven-1 (free), Perplexity: Decider V1.3 (free), Perplexity: Decider Flash V1.3 (free), Respan: Span-01 Lite (free), Ant Digital: LingDT Decision Fast 1.0 (free)
- ✅ <img src="../images/logos/scaleway.png" width="20" height="20" alt=""> **[Scaleway](https://www.scaleway.com/)** Scaleway Generative APIs (serverless): Policy says free-tier data is not used for training ([policy](https://www.scaleway.com/en/docs/generative-apis/security/data-privacy/))
- ✅ <img src="../images/logos/zai.png" width="20" height="20" alt=""> **[Z.ai](https://z.ai/model-api)** [Z.ai API platform](https://z.ai/model-api): Policy says free-tier data is not used for training ([policy](https://docs.z.ai/legal-agreement/privacy-policy))
  - API content not used for training except abuse prevention, safety, or feedback you submit
- 🟡 <img src="../images/logos/aws.png" width="20" height="20" alt=""> **[Amazon Kiro](https://kiro.dev/)** [Kiro](https://kiro.dev/): Used for training unless you opt out ([policy](https://kiro.dev/docs/privacy-and-security/data-protection/))
- 🟡 <img src="../images/logos/anthropic.png" width="20" height="20" alt=""> **[Anthropic](https://www.anthropic.com/)** [Claude Free](https://claude.com/pricing): Used for training unless you opt out ([policy](https://privacy.claude.com/en/articles/10023548-how-long-do-you-store-my-data))
- 🟡 <img src="../images/logos/deepseek.png" width="20" height="20" alt=""> **[DeepSeek](https://www.deepseek.com/)** DeepSeek Chat (chat.deepseek.com): Used for training unless you opt out ([policy](https://cdn.deepseek.com/policies/en-US/deepseek-privacy-policy.html))
  - turn off "Improve the model for everyone" in DeepSeek settings, or, depending on where you live, email privacy@deepseek.com to use your right to opt out of training
- 🟡 <img src="../images/logos/github.png" width="20" height="20" alt=""> **[GitHub](https://github.com/)** [GitHub Copilot Free](https://docs.github.com/en/copilot/get-started/plans): Used for training unless you opt out ([policy](https://github.blog/news-insights/company-news/updates-to-github-copilot-interaction-data-usage-policy/))
  - opt-out available
- 🟡 <img src="../images/logos/google.png" width="20" height="20" alt=""> **[Google](https://www.google.com/)** [Gemini app Free](https://gemini.google.com/): Used for training unless you opt out ([policy](https://support.google.com/gemini/answer/13594961))
  - Gemini History setting controls training on chat content; temporary chats not used for training; human-reviewed chats kept up to 3 years
- 🟡 <img src="../images/logos/google.png" width="20" height="20" alt=""> **[Google](https://www.google.com/)** [Google Antigravity (IDE/CLI)](https://antigravity.google/): Used for training unless you opt out ([policy](https://antigravity.google/terms))
  - Interactions are used to improve Google products and ML unless you change the setting
- 🟡 <img src="../images/logos/meta.png" width="20" height="20" alt=""> **[Meta](https://ai.meta.com/)** Muse (Meta's personal agent app): Used for training unless you opt out ([policy](https://muse.ai/blog/security-and-safety-for-ai-agents-our-approach-with-muse))
- 🟡 <img src="../images/logos/mistral.png" width="20" height="20" alt=""> **[Mistral AI](https://mistral.ai/)** [Mistral Vibe](https://docs.mistral.ai/vibe/code/cli): Used for training unless you opt out ([policy](https://help.mistral.ai/en/articles/455207-can-i-opt-out-of-my-input-or-output-data-being-used-for-training))
  - used for training by default
- 🟡 <img src="../images/logos/mistral.png" width="20" height="20" alt=""> **[Mistral AI](https://mistral.ai/)** [Mistral Vibe (Free plan; chat at chat.mistral.ai)](https://mistral.ai/pricing/): Used for training unless you opt out ([policy](https://help.mistral.ai/en/articles/455207-can-i-opt-out-of-my-input-or-output-data-being-used-for-training))
- 🟡 <img src="../images/logos/moonshot.png" width="20" height="20" alt=""> **[Moonshot AI](https://www.moonshot.ai/)** [Kimi (kimi.com chat)](https://www.kimi.com/): Used for training unless you opt out ([policy](https://www.kimi.com/en/help/others/data-usage))
  - via support request, not a self-serve toggle
- 🟡 <img src="../images/logos/openai.png" width="20" height="20" alt=""> **[OpenAI](https://openai.com)** [ChatGPT Free](https://openai.com/chatgpt/pricing): Used for training unless you opt out ([policy](https://help.openai.com/en/articles/7730893-data-controls-faq))
- 🟡 <img src="../images/logos/openai.png" width="20" height="20" alt=""> **[OpenAI](https://openai.com)** [Codex](https://openai.com/codex): Used for training unless you opt out ([policy](https://openai.com/policies/how-your-data-is-used-to-improve-model-performance/))
- 🟡 <img src="../images/logos/openrouter.png" width="20" height="20" alt=""> **[OpenRouter](https://openrouter.ai/)** [OpenRouter free models (:free suffix)](https://openrouter.ai/models?max_price=0): Used for training unless you opt out ([policy](https://openrouter.ai/docs/guides/privacy/provider-logging))
  - Models: Free Models Router
  - some candidate free endpoints, e.g. NVIDIA and Liquid, log or train on prompts; OpenRouter's free-model training opt-out excludes providers that train
- 🟡 <img src="../images/logos/perplexity.png" width="20" height="20" alt=""> **Perplexity** Perplexity Free (Standard): Used for training unless you opt out ([policy](https://www.perplexity.ai/help-center/en/articles/11564572-data-collection-at-perplexity))
- 🟡 **[SKT / Kakao / KT consortia (South Korea)](https://ai4all.go.kr/page/service)** [Modu AI (모두의 AI): A.ll, 톡톡박사, 이음큐브](https://ai4all.go.kr/page/service): Used for training unless you opt out ([policy](https://www.womennews.co.kr/news/articleView.html?idxno=285807))
  - refuse the training consent at 톡톡박사 or 이음큐브 sign-up, or switch it off later in the settings of any of the three
- 🟡 <img src="../images/logos/xai.png" width="20" height="20" alt=""> **[SpaceX SI (xAI)](https://spacexsi.com)** [Grok Build (formerly Cursor)](https://cursor.com): Used for training unless you opt out ([policy](https://spacexsi.com/legal/faq))
- 🟡 <img src="../images/logos/xai.png" width="20" height="20" alt=""> **[SpaceX SI (xAI)](https://spacexsi.com)** [Grok Free](https://grok.com/): Used for training unless you opt out ([policy](https://spacexsi.com/legal/faq))
  - not available for unauthenticated use outside EU/UK
- 🟡 <img src="../images/logos/vercel.png" width="20" height="20" alt=""> **[Vercel](https://vercel.com/)** [AI Gateway free tier ($5/month credit, zero-priced models)](https://vercel.com/docs/ai-gateway/pricing): Used for training unless you opt out ([policy](https://vercel.com/docs/ai-gateway/security-and-compliance/disallow-prompt-training))
  - Models: Arrow 2.5, Flint v1.1, Toolcall, Glyph Cluster, SubQ Snap 1.3, raven-1
- 🟡 <img src="../images/logos/vercel.png" width="20" height="20" alt=""> **[Vercel](https://vercel.com/)** [AI Gateway Free Tier (paid-catalog models, $5/month credit)](https://vercel.com/docs/ai-gateway/pricing): Used for training unless you opt out ([policy](https://vercel.com/docs/ai-gateway/security-and-compliance/disallow-prompt-training))
- 🟡 <img src="../images/logos/zai.png" width="20" height="20" alt=""> **[Z.ai](https://z.ai/model-api)** [Z.ai Chat (chat.z.ai)](https://chat.z.ai/): Used for training unless you opt out ([policy](https://docs.z.ai/legal-agreement/privacy-policy))
- ➖ <img src="../images/logos/aider.png" width="20" height="20" alt=""> **[Aider](https://aider.chat)** [Aider CLI](https://aider.chat): Not applicable ([policy](https://aider.chat/docs/llms.html))
  - Aider sends prompts only to the provider you configure, whose policy applies
- ❔ <img src="../images/logos/jetbrains.png" width="20" height="20" alt=""> **[JetBrains](https://www.jetbrains.com/)** Junie Local (Junie CLI with a model on your own machine): Not stated in the public policy ([policy](https://blog.jetbrains.com/junie/2026/10/junie-local-rtx-spark/))
  - the model runs on your own machine
- ❔ **Qoder** Qoder: Not stated in the public policy ([policy](https://qoder.com/privacy-policy))
  - content may be used to develop and improve the service
- ❔ <img src="../images/logos/siliconflow.png" width="20" height="20" alt=""> **[SiliconFlow](https://www.siliconflow.com/)** [SiliconFlow API](https://docs.siliconflow.com/en/userguide/introduction): Not stated in the public policy ([policy](https://docs.siliconflow.com/en/legals/privacy-policy))
  - the public international privacy policy says SiliconFlow has no obligation to store Interaction Data but makes no training statement
- ❌ <img src="../images/logos/qwen.png" width="20" height="20" alt=""> **[Alibaba Qwen](https://qwen.ai/)** [Qwen Chat (chat.qwen.ai)](https://chat.qwen.ai/): Free-tier data can be used for training ([policy](https://qwen.ai/privacypolicy))
  - de-identified content and feedback only; no opt-out control stated in the policy beyond withdrawing consent
- ❌ <img src="../images/logos/cohere.png" width="20" height="20" alt=""> **[Cohere](https://cohere.com/)** [Cohere API (Trial key)](https://docs.cohere.com/docs/rate-limits): Free-tier data can be used for training ([policy](https://cohere.com/privacy))
- ❌ **Freebuff** Freebuff: Free-tier data can be used for training ([policy](https://freebuff.com/privacy-policy))
  - some models and features; check the data-use notice in the model picker
- ❌ **Freepi** Freepi CLI: Free-tier data can be used for training ([policy](https://freepi.ai/privacy))
  - no self-service opt-out on the free service
- ❌ <img src="../images/logos/google.png" width="20" height="20" alt=""> **[Google AI Studio](https://aistudio.google.com/)** [Gemini Developer API](https://ai.google.dev/gemini-api/docs): Free-tier data can be used for training ([policy](https://ai.google.dev/gemini-api/terms))
- ❌ <img src="../images/logos/kilo-code.png" width="20" height="20" alt=""> **[Kilo Code](https://kilo.ai/)** [Kilo Code (VS Code/JetBrains/CLI) via Kilo Gateway, 'Auto Free'](https://kilo.ai/docs/getting-started/using-kilo-for-free): Free-tier data can be used for training ([policy 1](https://kilo.ai/docs/code-with-ai/agents/auto-model) · [policy 2](https://kilo.ai/docs/gateway/models-and-providers))
  - Auto Free may route to providers that log prompts and outputs and use them to improve their services
- ❌ <img src="../images/logos/meta.png" width="20" height="20" alt=""> **[Meta](https://ai.meta.com/)** [Meta AI (meta.ai / Messenger / Instagram / WhatsApp)](https://ai.meta.com/meta-ai/): Free-tier data can be used for training ([policy](https://www.meta.com/help/artificial-intelligence/943942350800511/))
  - Meta uses your interactions with AIs to improve AI at Meta
- ❌ <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> **[NVIDIA](https://www.nvidia.com/)** [NVIDIA API Catalog / NIM inference endpoints](https://build.nvidia.com/): Free-tier data can be used for training ([policy 1](https://www.nvidia.com/en-us/about-nvidia/privacy-policy/) · [policy 2](https://assets.ngc.nvidia.com/products/api-catalog/legal/NVIDIA%20API%20Trial%20Terms%20of%20Service.pdf))
  - trial inputs and outputs recorded to improve NVIDIA products, including AI models
  - trial inputs and outputs collected to improve NVIDIA products, including AI models
- ❌ <img src="../images/logos/opencode.png" width="20" height="20" alt=""> **[OpenCode](https://opencode.ai/)** [OpenCode Console](https://opencode.ai/console): Free-tier data can be used for training ([policy](https://opencode.ai/docs/console/models/))
  - Models: Big Pickle, Crux-Alpha Free, Tidepool Alpha Free, Iceman Free, Flint 1.1 Free, Nemotron 3.5 Lightning Free, Nemotron 3.5 Super VL Free
  - Tidepool Alpha, Iceman, Flint 1.1 and the NVIDIA Nemotron free endpoints
- ❌ <img src="../images/logos/openrouter.png" width="20" height="20" alt=""> **[OpenRouter](https://openrouter.ai/)** [OpenRouter free models (:free suffix)](https://openrouter.ai/models?max_price=0): Free-tier data can be used for training ([policy 1](https://openrouter.ai/docs/features/privacy-and-logging) · [policy 2](https://openrouter.ai/api/frontend/v1/stats/endpoint?permaslug=prime-intellect/intellect-4-20261218&variant=free) · [policy 3](https://openrouter.ai/api/frontend/v1/stats/endpoint?permaslug=particle-ai/particle-1-20261027&variant=free))
  - Models: LiquidAI: LFM3-1.7B (free), NVIDIA: Nemotron 3.5 Super VL (free), NVIDIA: Nemotron 3.5 Lightning (free), NVIDIA: Nemotron 3 Ultra (free), NVIDIA: Nemotron 3 Nano Omni (free), Prime Intellect: INTELLECT-4 (free), Particle AI: Particle-1 (free)
- ❌ <img src="../images/logos/poe.png" width="20" height="20" alt=""> **[Poe](https://poe.com/explore)** [Poe.com (free tier)](https://poe.com/explore): Free-tier data can be used for training ([policy](https://poe.com/pages/privacy-center))
  - third-party developer bots with a half-shaded shield may be used for training; official bots with a fully shaded shield are not
- ❌ **[Requesty](https://www.requesty.ai/)** [Requesty free plan](https://www.requesty.ai/pricing): Free-tier data can be used for training ([policy](https://www.requesty.ai/privacy))
- ❌ <img src="../images/logos/vercel.png" width="20" height="20" alt=""> **[Vercel](https://vercel.com/)** [AI Gateway free tier ($5/month credit, zero-priced models)](https://vercel.com/docs/ai-gateway/pricing): Free-tier data can be used for training ([policy](https://vercel.com/docs/ai-gateway/security-and-compliance/disallow-prompt-training))
  - Models: Nemotron 3.5 Lightning Free, Beam 1.0 Contributor
  - catalog: the provider may retain prompts and responses for model improvement; no provider marked No Training
  - contributor terms: Reflection may use prompts and outputs to improve its models
- ❌ <img src="../images/logos/windsurf.png" width="20" height="20" alt=""> **[Windsurf (Cognition)](https://cognition.ai)** [Windsurf / Devin](https://devin.ai/desktop): Free-tier data can be used for training ([policy](https://docs.devin.ai/admin/security))
  - opt-out only on paid plans

## 👉 Next

- 🔧 Switch training off where you can: [Privacy settings](17-privacy-settings.md)
- 🔐 Pick a model that does not train: [Private free models](07-private-models.md)

## 📚 Sources

Every public page this section cites, opened and checked:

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

[🏠 Home](../README.md) · [◀ Qwen4-35B-A3B on AMD and NVIDIA mini workstations](15-qwen4-on-pcs.md) · [Privacy settings: switch training off ▶](17-privacy-settings.md)

<sub>Last updated 1/2/27. Public sources only.</sub>
