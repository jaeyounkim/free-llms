[🏠 首页](../README.md) · [◀ OpenCode 免费模型](05-opencode.md) · [私有免费模型：免费且不训练你的数据 ▶](07-private-models.md)

# 🔌 免费模型 API

从你自己的脚本或应用里免费调用模型。下面这五家提供商都支持 OpenAI 格式的聊天接口，所以大多数要求填"基础 URL"和"API 密钥"的工具都能配合它们使用。

![免费模型 API 套餐一览：每个提供商的隐私和免费额度](../images/api_providers.png)

```mermaid
flowchart LR
  K["1. 在提供商网站<br/>获取免费密钥"] --> E["2. export API_KEY=..."] --> C["3. 把你的工具指向<br/>这个基础 URL"] --> R(["在免费额度内<br/>获得响应"])
```

> 📑 **本页内容：** [⚙️ 基础 URL](#%EF%B8%8F-基础-url) · [🔐 想要一个不训练你的数据的模型？](#-想要一个不训练你的数据的模型) · [📋 每一个免费 API](#-每一个免费-api)

## ⚙️ 基础 URL

把基础 URL 复制到你的工具里，再加上密钥。

- <img src="../images/logos/groq.png" width="20" height="20" alt=""> **[Groq](https://console.groq.com/docs/quickstart)** ✅ 不用于训练
  - 🌐 基础 URL：`https://api.groq.com/openai/v1`
  - 🔑 密钥：来自 Groq 控制台，见[快速开始](https://console.groq.com/docs/quickstart)
- <img src="../images/logos/openrouter.png" width="20" height="20" alt=""> **[OpenRouter](https://openrouter.ai/docs/api_reference/authentication)**：隐私取决于具体模型
  - 🌐 基础 URL：`https://openrouter.ai/api/v1`
  - 🔑 密钥：见 [API 密钥](https://openrouter.ai/docs/api_reference/authentication)
  - 🆓 使用以 `:free` 结尾的模型 id
  - 🎁 免费模型额度：每分钟 20 次请求，每天 50 次请求；购买累计 $10 以上的额度后，上升到每天 1,000 次请求，见 [API 限额](https://openrouter.ai/docs/api_reference/limits)
- <img src="../images/logos/google.png" width="20" height="20" alt=""> **[Google AI Studio](https://aistudio.google.com/docs/api-key)** ❌ 免费套餐数据可能被用于训练
  - 🌐 基础 URL：`https://generativelanguage.googleapis.com/v1beta/openai/`
  - 🔑 密钥：`aistudio.google.com/apikey`（登录后获取），见 [API 密钥](https://aistudio.google.com/docs/api-key)
  - 📊 限额按项目计算，不按密钥计算；每日限额在太平洋时间午夜重置。在 `aistudio.google.com/rate-limit`（登录后查看）可以看到你自己的限额，说明见[速率限制](https://ai.google.dev/gemini-api/docs/rate-limits)
- <img src="../images/logos/cloudflare.png" width="20" height="20" alt=""> **[Cloudflare Workers AI](https://developers.cloudflare.com/workers-ai/get-started/rest-api/)** ✅ 不用于训练
  - 🌐 基础 URL：`https://api.cloudflare.com/client/v4/accounts/<ACCOUNT_ID>/ai/v1`
  - 🔑 令牌：在控制台的 Workers AI 里，点 **Use REST API**（[REST API](https://developers.cloudflare.com/workers-ai/get-started/rest-api/)）
  - 🎁 免费额度：每天 10,000 个 Neurons，免费，00:00 UTC 重置，见[定价](https://developers.cloudflare.com/workers-ai/platform/pricing/)
- <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> **[NVIDIA API Catalog](https://build.nvidia.com/models)** ❌ 免费试用的数据可能被用于训练（[Trial Terms, section 3.3](https://assets.ngc.nvidia.com/products/api-catalog/legal/NVIDIA%20API%20Trial%20Terms%20of%20Service.pdf)）
  - 🌐 基础 URL：`https://integrate.api.nvidia.com/v1`
  - 🔑 密钥：在模型页面点 **Generate API Key**（生成 API 密钥），例如 [minimax-m3.1-flash](https://build.nvidia.com/minimaxai/minimax-m3.1-flash)
  - 🆓 选一个标有 **Free Endpoint**（免费端点）的模型，使用其示例代码里的模型 id，例如 `minimaxai/minimax-m3.1-flash`。速率限制：大多数模型最多每分钟 40 次请求，你自己的限额显示在控制台里，见 [NVIDIA 的 FAQ](https://build.nvidia.com/api/runtime/content/help-center-faq.yaml)

适用于 Bash（macOS、Linux，或 Windows 上的 WSL / Git Bash）的示例，改编自 [Groq 的快速开始](https://console.groq.com/docs/quickstart)。先运行 `export GROQ_API_KEY="your-key"`：

```bash
curl -X POST "https://api.groq.com/openai/v1/chat/completions" \
  -H "Authorization: Bearer $GROQ_API_KEY" -H "Content-Type: application/json" \
  -d '{"model": "openai/gpt-oss-120b", "messages": [{"role": "user", "content": "Hello"}]}'
```

同一个调用的 Windows PowerShell 版本。它用到了 Microsoft 的 [`$Env:` 变量语法](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_environment_variables)和 [`Invoke-RestMethod`](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.utility/invoke-restmethod)：

```powershell
$Env:GROQ_API_KEY = "your-key"
$body = @{ model = "openai/gpt-oss-120b"; messages = @(@{ role = "user"; content = "Hello" }) } | ConvertTo-Json -Depth 3
(Invoke-RestMethod -Method Post -Uri "https://api.groq.com/openai/v1/chat/completions" `
  -Headers @{ Authorization = "Bearer $Env:GROQ_API_KEY" } `
  -ContentType "application/json" -Body $body).choices[0].message.content
```

出现 `429 Too Many Requests` 错误，说明你触到了限额。按 `retry-after` 响应头里的秒数等待，然后重试（[Groq 的速率限制](https://console.groq.com/docs/rate-limits)）。

## 🔐 想要一个不训练你的数据的模型？

- 每一个 ✅ 云端模型，按提供商分组，精确列出免费额度：[🔐 私有免费模型](07-private-models.md)
- 任何数据都不能离开你的电脑：[🔒 在自己的电脑上运行模型](10-run-locally.md)

## 📋 每一个免费 API

- **顺序：** 最私密的排在前面。
- **一次性额度** 会特别标注，并排在最后：用完即止，不像免费套餐那样持续。
- **此外还有免费的：** OpenRouter 和 Cloudflare Workers AI，详见[路由平台页面](08-routers.md)。

**本列表共 9 个：**

- ✅ [GroqCloud API](#-groqcloud-api-)：由 Groq 提供
- ✅ [Z.ai API platform](#-zai-api-platform-)：由 Z.ai 提供
- ❌ [Gemini Developer API](#-gemini-developer-api-)：由 Google AI Studio 提供
- ❌ [Cohere API](#-cohere-api-)：由 Cohere 提供
- ❌ [NVIDIA API Catalog / NIM inference endpoints](#-nvidia-api-catalog--nim-inference-endpoints-)：由 NVIDIA 提供
- ✅ [Cerebras Inference](#-cerebras-inference-)：由 Cerebras 提供（一次性额度）
- ✅ [Scaleway Generative APIs](#-scaleway-generative-apis-)：由 Scaleway 提供（一次性额度）
- ✅ [Alibaba Cloud Model Studio](#-alibaba-cloud-model-studio-)：由 Alibaba Cloud 提供（一次性额度）
- ❔ [SiliconFlow API](#-siliconflow-api-)：由 SiliconFlow 提供（一次性额度）

### <img src="../images/logos/groq.png" width="20" height="20" alt=""> [GroqCloud API](https://console.groq.com/docs/overview) ✅

<sub>由 [Groq](https://groq.com/) 提供</sub>

- 🎁 **免费：** 10 RPM, 100 RPD, 8K TPM, 200K TPD
- 🛡️ **隐私：** ✅ 政策说明免费套餐数据不用于训练
  - 数据保留：默认不保留推理的输入/输出。
- 🤖 **模型（3 个）：** [openai/gpt-oss-120b](https://console.groq.com/docs/rate-limits), [openai/gpt-oss-20b](https://console.groq.com/docs/rate-limits), [qwen/qwen3.8-27b](https://console.groq.com/docs/rate-limits)
- 🧾 **需要：** 账号 / API 密钥
- 📎 **来源：** [免费条款](https://console.groq.com/docs/rate-limits) · [隐私政策](https://console.groq.com/docs/legal/services-agreement)

### <img src="../images/logos/zai.png" width="20" height="20" alt=""> [Z.ai API platform](https://z.ai/model-api) ✅

<sub>由 [Z.ai](https://z.ai/model-api) 提供</sub>

- 🎁 **免费：** 取决于具体模型
  - **[GLM-4.7-Flash](https://huggingface.co/zai-org/GLM-4.7-Flash)**：在实时定价页面上，输入、缓存输入、缓存输入存储和输出（每 1M token）均标为免费
  - **[GLM-4.5-Flash](https://docs.z.ai/guides/overview/pricing)**：在实时定价页面上，输入、缓存输入、缓存输入存储和输出（每 1M token）均标为免费
  - **[GLM-4.6V-Flash](https://huggingface.co/zai-org/GLM-4.6V-Flash)**：视觉模型；在 Z.ai 定价页面上，输入、缓存输入、缓存输入存储和输出（每 1M token）均标为免费
- 🛡️ **隐私：** ✅ 政策说明免费套餐数据不用于训练
  - 数据保留：为提供 API 服务临时存储，在达到最短必要期限后删除，法律另有要求除外
- 🤖 **模型（3 个）：** [GLM-4.7-Flash](https://huggingface.co/zai-org/GLM-4.7-Flash), [GLM-4.5-Flash](https://docs.z.ai/guides/overview/pricing), [GLM-4.6V-Flash](https://huggingface.co/zai-org/GLM-4.6V-Flash)
- 🧾 **需要：** 账号 / API 密钥
- 📎 **来源：** [免费条款](https://docs.z.ai/guides/overview/pricing) · [隐私政策](https://docs.z.ai/legal-agreement/privacy-policy)

### <img src="../images/logos/google.png" width="20" height="20" alt=""> [Gemini Developer API](https://ai.google.dev/gemini-api/docs) ❌

<sub>由 [Google AI Studio](https://aistudio.google.com/) 提供</sub>

- 🎁 **免费：** 免费套餐下输入和输出 token 均免费（12/18/26 发布，1,048,576 token 上下文）
  - 各模型限额不同：见[免费条款 1](https://ai.google.dev/gemini-api/docs/models/gemini-helium) · [免费条款 2](https://ai.google.dev/gemini-api/docs/changelog)
- 🛡️ **隐私：** ❌ 免费套餐数据可能被用于训练
  - 数据保留：对提示词/输出未明确说明。
- 🤖 **模型（11 个）：** Gemini Helium, [Gemini 3.8 Flash](https://ai.google.dev/gemini-api/docs/pricing), [Gemini 3.6 Flash](https://ai.google.dev/gemini-api/docs/pricing), [Gemini 3.5 Flash-Lite](https://ai.google.dev/gemini-api/docs/pricing), [Gemini 3.1 Flash-Lite](https://ai.google.dev/gemini-api/docs/pricing), [Gemini 3 Flash Preview](https://ai.google.dev/gemini-api/docs/pricing), [Gemini 2.5 Flash-Lite](https://ai.google.dev/gemini-api/docs/pricing), [Gemini Decision 2](https://ai.google.dev/gemini-api/docs/rate-limits) 以及另外 3 个
- 🧾 **需要：**
  - Google 账号 / API 密钥（需要有效的 Google Cloud 项目；部分项目需要验证）
  - 仅限可用地区
  - 面向欧洲经济区、瑞士或英国用户提供服务的应用必须使用付费服务
- 📎 **来源：** [免费条款 1](https://ai.google.dev/gemini-api/docs/models/gemini-helium) · [免费条款 2](https://ai.google.dev/gemini-api/docs/changelog) · [更多条款](https://ai.google.dev/gemini-api/docs/pricing) · [隐私政策](https://ai.google.dev/gemini-api/terms)

### <img src="../images/logos/cohere.png" width="20" height="20" alt=""> [Cohere API](https://docs.cohere.com/docs/rate-limits) ❌

<sub>由 [Cohere](https://cohere.com/) 提供 · 试用密钥</sub>

- 🎁 **免费：** 取决于具体模型
  - **[Command A+](https://docs.cohere.com/docs/rate-limits)**：每分钟 20 次请求，试用密钥每月限 1,000 次 API 调用
  - **[Command A Reasoning](https://docs.cohere.com/docs/rate-limits)**：每分钟 20 次请求，每月 1,000 次调用
  - **[Command A Vision](https://docs.cohere.com/docs/rate-limits)**：每分钟 20 次请求，每月 1,000 次调用
  - **[Command A](https://docs.cohere.com/docs/rate-limits)**：每分钟 20 次请求，每月 1,000 次调用
  - **[Command R+](https://docs.cohere.com/docs/rate-limits)**：每分钟 20 次请求，每月 1,000 次调用
  - **[Command R](https://docs.cohere.com/docs/rate-limits)**：每分钟 20 次请求，每月 1,000 次调用
  - **[Command R7B](https://docs.cohere.com/docs/rate-limits)**：每分钟 20 次请求，每月 1,000 次调用
  - **[North Mini Code](https://docs.cohere.com/docs/rate-limits)**：每分钟 20 次请求，每月 1,000 次调用
- 🛡️ **隐私：** ❌ 免费套餐数据可能被用于训练
  - 数据保留：试用密钥未说明
- 🤖 **模型（8 个）：** [Command A+](https://docs.cohere.com/docs/rate-limits), [Command A Reasoning](https://docs.cohere.com/docs/rate-limits), [Command A Vision](https://docs.cohere.com/docs/rate-limits), [Command A](https://docs.cohere.com/docs/rate-limits), [Command R+](https://docs.cohere.com/docs/rate-limits), [Command R](https://docs.cohere.com/docs/rate-limits), [Command R7B](https://docs.cohere.com/docs/rate-limits), [North Mini Code](https://docs.cohere.com/docs/rate-limits)
- 🧾 **需要：** Cohere 账号 / 试用 API 密钥（自动创建）；试用密钥不得用于生产或商业用途
- 📎 **来源：** [免费条款](https://docs.cohere.com/docs/rate-limits) · [隐私政策](https://cohere.com/privacy)

### <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> [NVIDIA API Catalog / NIM inference endpoints](https://build.nvidia.com/) ❌

<sub>由 [NVIDIA](https://www.nvidia.com/) 提供</sub>

- 🎁 **免费：** 取决于具体模型
  - **[nemotron-3.5-super-vl-120b-a12b](https://build.nvidia.com/)**：build.nvidia.com 首页"Use Inference Endpoints - Free inference with leading models"（使用推理端点：用领先模型免费推理）栏目中列出
  - **Nemotron 3.5 Decision 8B**：用于分类、路由和打分的免费端点，速率限制未公布。
  - **[nemotron-3.5-lightning-30b-a3b](https://build.nvidia.com/)**：其模型页面提供免费端点（1M token 上下文），具体速率限制未公布（需要基于账号的 API 密钥）。
  - **[kimi-k3.1-pro](https://build.nvidia.com/)**：build.nvidia.com 首页"Use Inference Endpoints - Free inference with leading models"栏目中列出
  - **[nemotron-3-ultra-550b-a55b](https://build.nvidia.com/)**：build.nvidia.com 首页"Use Inference Endpoints - Free inference with leading models"栏目中列出
- 🛡️ **隐私：** ❌ 免费套餐数据可能被用于训练
  - 数据保留：未说明；输入和输出会被记录以改进 NVIDIA 产品（包括 AI 模型）；使用情况会被记录，用于安全和防滥用监控
- 🤖 **模型（5 个）：** [nemotron-3.5-super-vl-120b-a12b](https://build.nvidia.com/), Nemotron 3.5 Decision 8B, [nemotron-3.5-lightning-30b-a3b](https://build.nvidia.com/), [kimi-k3.1-pro](https://build.nvidia.com/), [nemotron-3-ultra-550b-a55b](https://build.nvidia.com/)
- 🧾 **需要：** 账号 / API 密钥
- 📎 **来源：** [免费条款](https://build.nvidia.com/) · [更多条款](https://build.nvidia.com/nvidia/nemotron-3.5-decision-8b) · [隐私政策](https://www.nvidia.com/en-us/about-nvidia/privacy-policy/)

### <img src="../images/logos/cerebras.png" width="20" height="20" alt=""> [Cerebras Inference](https://www.cerebras.ai/inference) ✅

<sub>由 [Cerebras](https://www.cerebras.ai) 提供（一次性额度）· 免费试用套餐</sub>

- 🎁 **免费：** 取决于具体模型
  - **[GPT OSS 120B](https://www.cerebras.ai/pricing)**：一次性 $5 额度（需要已验证付款方式，激活后 30 天过期），限额为 5 RPM、30K 未缓存 TPM（总计 90K）、每小时 1M token、每天 1M。
  - **[Qwen 3.8 27B](https://www.cerebras.ai/pricing)**：同样的一次性 $5 额度（需要已验证付款方式，激活后 30 天过期），限额为 300 RPM、150K 未缓存 TPM（总计 750K，临时上调），没有每小时或每天的 token 上限。
  - **[Inkling 2 Small (Preview)](https://inference-docs.cerebras.ai/support/rate-limits)**：可供评估至 1/13/27，使用一次性 $5 额度（需要已验证付款方式，激活后 30 天过期），限额为 15 RPM、30K 未缓存 TPM（总计 150K）、每小时 1M token、每天 1M。
- 🛡️ **隐私：** ✅ 政策说明免费套餐数据不用于训练
  - 数据保留：Cerebras 不保留与其推理服务相关的输入和输出
- 🤖 **模型（3 个）：** [GPT OSS 120B](https://www.cerebras.ai/pricing), [Qwen 3.8 27B](https://www.cerebras.ai/pricing), [Inkling 2 Small (Preview)](https://inference-docs.cerebras.ai/support/rate-limits)
- 🧾 **需要：** 账号 / API 密钥 / 银行卡（用于领取 $5 额度）
- 📎 **来源：** [免费条款 1](https://www.cerebras.ai/pricing) · [免费条款 2](https://inference-docs.cerebras.ai/support/rate-limits) · [隐私政策](https://www.cerebras.ai/privacy-policy)

### <img src="../images/logos/scaleway.png" width="20" height="20" alt=""> Scaleway Generative APIs ✅

<sub>由 [Scaleway](https://www.scaleway.com/) 提供（一次性额度）· 无服务器</sub>

- 🎁 **免费：** 取决于具体模型
  - **[GLM-5.3](https://huggingface.co/zai-org/GLM-5.3)**：属于 Scaleway 免费套餐：每个新客户总共获得 1,000,000 个免费 token（之后按百万 token 费率计费）
  - **[DeepSeek V4.1 Flash 1017](https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash-1017)**：由 1,000,000 个免费 token 的新客户额度覆盖
- 🛡️ **隐私：** ✅ 政策说明免费套餐数据不用于训练
  - 数据保留：除 "we do not collect/read/reuse/analyse"（我们不收集/读取/重用/分析）输入/输出之外，未进一步说明
- 🤖 **模型（2 个）：** [GLM-5.3](https://huggingface.co/zai-org/GLM-5.3), [DeepSeek V4.1 Flash 1017](https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash-1017)
- 🧾 **需要：** 账号 / API 密钥；需绑定付款方式
- 📎 **来源：** [免费条款 1](https://www.scaleway.com/en/docs/generative-apis/faq/) · [免费条款 2](https://www.scaleway.com/en/pricing/model-as-a-service/) · [免费条款 3](https://www.scaleway.com/en/docs/organizations-and-projects/organization/organization-quotas/) · [隐私政策](https://www.scaleway.com/en/docs/generative-apis/security/data-privacy/)

### <img src="../images/logos/alibaba-cloud.png" width="20" height="20" alt=""> [Alibaba Cloud Model Studio](https://www.alibabacloud.com/help/en/model-studio/what-is-model-studio) ✅

<sub>由 [Alibaba Cloud](https://www.alibabacloud.com/) 提供（一次性额度）· 新加坡区域</sub>

- 🎁 **免费：** 新开通的 Model Studio 账号（仅限新加坡区域）会自动获得免费额度（通常每个模型约 1,000,000 个 token），从激活/模型发布/审批之日起 90 天内有效，仅覆盖实时推理（不含批处理、微调、部署）
  - 大多数旧模型（例如 qwen-max、qwen-plus 和 qwen3-max）已取消免费额度；只有最近发布的模型仍保留
- 🛡️ **隐私：** ✅ 政策说明免费套餐数据不用于训练
  - 数据保留：推理提示词和响应默认最多保留 30 天（法律要求或安全需要时可更长）。
- 🤖 **模型：** 不固定（新发布的 Qwen 和 GLM 模型）
- 🧾 **需要：**
  - 已完善账号信息的 Alibaba Cloud 账号
  - 在新加坡区域开通 Model Studio（免费额度仅限新加坡区域）
- 📎 **来源：** [免费条款](https://www.alibabacloud.com/help/en/model-studio/new-free-quota) · [隐私政策](https://www.alibabacloud.com/help/en/model-studio/privacy-notice)

### <img src="../images/logos/siliconflow.png" width="20" height="20" alt=""> [SiliconFlow API](https://docs.siliconflow.com/en/userguide/introduction) ❔

<sub>由 [SiliconFlow](https://www.siliconflow.com/) 提供（一次性额度）</sub>

- 🎁 **免费：** 定价 FAQ：无最低消费，按使用量付费，起步可获得 $1 免费额度
  - 没有公开页面指明任何具体的免费模型
- 🛡️ **隐私：** ❔ 公开政策未说明
  - 数据保留：除非法律要求或特定服务规则另有规定，没有义务存储交互数据（通过服务产生的业务/客户数据）
- 🤖 **模型：** [任意模型（额度不绑定具体模型）](https://www.siliconflow.com/pricing)
- 🧾 **需要：** 账号 / API 密钥
- 📎 **来源：** [免费条款](https://www.siliconflow.com/pricing) · [隐私政策](https://docs.siliconflow.com/en/legals/privacy-policy)

## 📚 来源

本节引用的每个公开页面，均已打开并核对：

1. <https://console.groq.com/docs/quickstart>
2. <https://openrouter.ai/docs/api_reference/authentication>
3. <https://openrouter.ai/docs/api_reference/limits>
4. <https://aistudio.google.com/docs/api-key>
5. <https://ai.google.dev/gemini-api/docs/rate-limits>
6. <https://developers.cloudflare.com/workers-ai/get-started/rest-api/>
7. <https://developers.cloudflare.com/workers-ai/platform/pricing/>
8. <https://build.nvidia.com/models>
9. <https://assets.ngc.nvidia.com/products/api-catalog/legal/NVIDIA%20API%20Trial%20Terms%20of%20Service.pdf>
10. <https://build.nvidia.com/minimaxai/minimax-m3.1-flash>
11. <https://build.nvidia.com/api/runtime/content/help-center-faq.yaml>
12. <https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_environment_variables>
13. <https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.utility/invoke-restmethod>
14. <https://console.groq.com/docs/rate-limits>
15. <https://console.groq.com/docs/overview>
16. <https://groq.com/>
17. <https://console.groq.com/docs/legal/services-agreement>
18. <https://z.ai/model-api>
19. <https://huggingface.co/zai-org/GLM-4.7-Flash>
20. <https://docs.z.ai/guides/overview/pricing>
21. <https://huggingface.co/zai-org/GLM-4.6V-Flash>
22. <https://docs.z.ai/legal-agreement/privacy-policy>
23. <https://ai.google.dev/gemini-api/docs>
24. <https://aistudio.google.com/>
25. <https://ai.google.dev/gemini-api/docs/models/gemini-helium>
26. <https://ai.google.dev/gemini-api/docs/changelog>
27. <https://ai.google.dev/gemini-api/docs/pricing>
28. <https://ai.google.dev/gemini-api/terms>
29. <https://docs.cohere.com/docs/rate-limits>
30. <https://cohere.com/>
31. <https://cohere.com/privacy>
32. <https://build.nvidia.com/>
33. <https://www.nvidia.com/>
34. <https://build.nvidia.com/nvidia/nemotron-3.5-decision-8b>
35. <https://www.nvidia.com/en-us/about-nvidia/privacy-policy/>
36. <https://www.cerebras.ai/inference>
37. <https://www.cerebras.ai>
38. <https://www.cerebras.ai/pricing>
39. <https://inference-docs.cerebras.ai/support/rate-limits>
40. <https://www.cerebras.ai/privacy-policy>
41. <https://www.scaleway.com/>
42. <https://huggingface.co/zai-org/GLM-5.3>
43. <https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash-1017>
44. <https://www.scaleway.com/en/docs/generative-apis/faq/>
45. <https://www.scaleway.com/en/pricing/model-as-a-service/>
46. <https://www.scaleway.com/en/docs/organizations-and-projects/organization/organization-quotas/>
47. <https://www.scaleway.com/en/docs/generative-apis/security/data-privacy/>
48. <https://www.alibabacloud.com/help/en/model-studio/what-is-model-studio>
49. <https://www.alibabacloud.com/>
50. <https://www.alibabacloud.com/help/en/model-studio/new-free-quota>
51. <https://www.alibabacloud.com/help/en/model-studio/privacy-notice>
52. <https://docs.siliconflow.com/en/userguide/introduction>
53. <https://www.siliconflow.com/>
54. <https://www.siliconflow.com/pricing>
55. <https://docs.siliconflow.com/en/legals/privacy-policy>

---

[🏠 首页](../README.md) · [◀ OpenCode 免费模型](05-opencode.md) · [私有免费模型：免费且不训练你的数据 ▶](07-private-models.md)

<sub>最后更新 1/2/27。仅限公开来源。</sub>
