[🏠 홈](../README.md) · [◀ OpenCode 무료 모델](05-opencode.md) · [비공개 무료 모델: 무료이고 내 데이터로 학습하지 않음 ▶](07-private-models.md)

# 🔌 무료 모델 API

내 스크립트나 앱에서 모델을 무료로 호출하세요. 아래 다섯 제공업체는 모두 OpenAI 방식 채팅 형식을 지원하므로, "기본 URL(base URL)"과 "API 키"를 입력받는 대부분의 도구에서 바로 쓸 수 있습니다.

![한눈에 보는 무료 모델 API 등급: 제공업체별 개인정보 보호와 무료 사용량](../images/api_providers.png)

```mermaid
flowchart LR
  K["1. 제공업체 사이트에서<br/>무료 키 받기"] --> E["2. export API_KEY=..."] --> C["3. 내 도구를<br/>기본 URL로 설정"] --> R(["무료 한도 내에서<br/>응답받기"])
```

> 📑 **이 페이지에서:** [⚙️ 기본 URL](#%EF%B8%8F-기본-url) · [🔐 내 데이터로 학습하지 않는 곳을 원하시나요?](#-내-데이터로-학습하지-않는-곳을-원하시나요) · [📋 모든 무료 API](#-모든-무료-api)

## ⚙️ 기본 URL

기본 URL을 내 도구에 입력한 뒤 키를 추가하세요.

- <img src="../images/logos/groq.png" width="20" height="20" alt=""> **[Groq](https://console.groq.com/docs/quickstart)** ✅ 학습 안 함
  - 🌐 기본 URL: `https://api.groq.com/openai/v1`
  - 🔑 키: Groq 콘솔에서 발급, [빠른 시작(quickstart)](https://console.groq.com/docs/quickstart) 참고
- <img src="../images/logos/openrouter.png" width="20" height="20" alt=""> **[OpenRouter](https://openrouter.ai/docs/api_reference/authentication)**: 모델마다 개인정보 보호 수준이 다름
  - 🌐 기본 URL: `https://openrouter.ai/api/v1`
  - 🔑 키: [API 키](https://openrouter.ai/docs/api_reference/authentication) 참고
  - 🆓 `:free`로 끝나는 모델 ID 사용
  - 🎁 무료 모델 한도: 분당 20회, 일일 50회; 누적 10달러 이상 크레딧을 구매하면 일일 1,000회로 상향, [API 한도](https://openrouter.ai/docs/api_reference/limits) 참고
- <img src="../images/logos/google.png" width="20" height="20" alt=""> **[Google AI Studio](https://aistudio.google.com/docs/api-key)** ❌ 무료 티어가 학습에 사용될 수 있음
  - 🌐 기본 URL: `https://generativelanguage.googleapis.com/v1beta/openai/`
  - 🔑 키: `aistudio.google.com/apikey`(로그인 필요), [API 키](https://aistudio.google.com/docs/api-key) 참고
  - 📊 한도는 키가 아니라 프로젝트 단위로 적용되며, 일일 한도는 태평양 시간 자정에 초기화됩니다. 내 한도는 `aistudio.google.com/rate-limit`(로그인 필요)에서 확인하고, 자세한 설명은 [요청 한도](https://ai.google.dev/gemini-api/docs/rate-limits)를 참고하세요
- <img src="../images/logos/cloudflare.png" width="20" height="20" alt=""> **[Cloudflare Workers AI](https://developers.cloudflare.com/workers-ai/get-started/rest-api/)** ✅ 학습 안 함
  - 🌐 기본 URL: `https://api.cloudflare.com/client/v4/accounts/<ACCOUNT_ID>/ai/v1`
  - 🔑 토큰: 대시보드의 Workers AI에서 **Use REST API** 선택 ([REST API](https://developers.cloudflare.com/workers-ai/get-started/rest-api/))
  - 🎁 무료: 일일 10,000 Neurons까지 무료, 매일 UTC 00:00에 초기화, [요금 안내](https://developers.cloudflare.com/workers-ai/platform/pricing/) 참고
- <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> **[NVIDIA API Catalog](https://build.nvidia.com/models)** ❌ 무료 체험 데이터가 학습에 쓰일 수 있음 ([Trial Terms, section 3.3](https://assets.ngc.nvidia.com/products/api-catalog/legal/NVIDIA%20API%20Trial%20Terms%20of%20Service.pdf))
  - 🌐 기본 URL: `https://integrate.api.nvidia.com/v1`
  - 🔑 키: 모델 페이지의 **Generate API Key**(API 키 생성)에서 발급, 예: [minimax-m3.1-flash](https://build.nvidia.com/minimaxai/minimax-m3.1-flash)
  - 🆓 **Free Endpoint**(무료 엔드포인트) 표시가 있는 모델을 고르고, 샘플 코드에 있는 모델 ID(예: `minimaxai/minimax-m3.1-flash`)를 사용. 요청 한도: 대부분의 모델은 분당 최대 40회이며, 내 한도는 대시보드에 표시됨, [NVIDIA의 FAQ](https://build.nvidia.com/api/runtime/content/help-center-faq.yaml) 참고

Bash 예시(macOS, Linux, 또는 Windows의 WSL / Git Bash), [Groq의 빠른 시작](https://console.groq.com/docs/quickstart)을 바탕으로 수정함. 먼저 `export GROQ_API_KEY="your-key"`를 실행하세요:

```bash
curl -X POST "https://api.groq.com/openai/v1/chat/completions" \
  -H "Authorization: Bearer $GROQ_API_KEY" -H "Content-Type: application/json" \
  -d '{"model": "openai/gpt-oss-120b", "messages": [{"role": "user", "content": "Hello"}]}'
```

Windows PowerShell에서 같은 호출을 하는 방법입니다. Microsoft의 [`$Env:` 변수 문법](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_environment_variables)과 [`Invoke-RestMethod`](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.utility/invoke-restmethod)를 사용합니다:

```powershell
$Env:GROQ_API_KEY = "your-key"
$body = @{ model = "openai/gpt-oss-120b"; messages = @(@{ role = "user"; content = "Hello" }) } | ConvertTo-Json -Depth 3
(Invoke-RestMethod -Method Post -Uri "https://api.groq.com/openai/v1/chat/completions" `
  -Headers @{ Authorization = "Bearer $Env:GROQ_API_KEY" } `
  -ContentType "application/json" -Body $body).choices[0].message.content
```

`429 Too Many Requests` 오류는 한도에 도달했다는 뜻입니다. `retry-after` 헤더에 적힌 초만큼 기다린 뒤 다시 시도하세요([Groq의 요청 한도](https://console.groq.com/docs/rate-limits)).

## 🔐 내 데이터로 학습하지 않는 곳을 원하시나요?

- 제공업체별로 정리한 모든 ✅ 클라우드 모델과 정확한 무료 사용량: [🔐 비공개 무료 모델](07-private-models.md)
- 아무것도 내 컴퓨터 밖으로 나가지 않게 하려면: [🔒 내 컴퓨터에서 모델 실행하기](10-run-locally.md)

## 📋 모든 무료 API

- **순서:** 개인정보 보호 수준이 높은 순.
- **일회성 크레딧**은 표시되어 있고 목록 마지막에 정리되어 있습니다. 무료 티어와 달리 다 쓰면 끝입니다.
- **추가 무료:** OpenRouter와 Cloudflare Workers AI도 무료이며, [라우터 페이지](08-routers.md)에서 다룹니다.

**이 목록 (9개):**

- ✅ [GroqCloud API](#-groqcloud-api-): Groq 제공
- ✅ [Z.ai API platform](#-zai-api-platform-): Z.ai 제공
- ❌ [Gemini Developer API](#-gemini-developer-api-): Google AI Studio 제공
- ❌ [Cohere API](#-cohere-api-): Cohere 제공
- ❌ [NVIDIA API Catalog / NIM inference endpoints](#-nvidia-api-catalog--nim-inference-endpoints-): NVIDIA 제공
- ✅ [Cerebras Inference](#-cerebras-inference-): Cerebras 제공 (일회성 크레딧)
- ✅ [Scaleway Generative APIs](#-scaleway-generative-apis-): Scaleway 제공 (일회성 크레딧)
- ✅ [Alibaba Cloud Model Studio](#-alibaba-cloud-model-studio-): Alibaba Cloud 제공 (일회성 크레딧)
- ❔ [SiliconFlow API](#-siliconflow-api-): SiliconFlow 제공 (일회성 크레딧)

### <img src="../images/logos/groq.png" width="20" height="20" alt=""> [GroqCloud API](https://console.groq.com/docs/overview) ✅

<sub>제공: [Groq](https://groq.com/)</sub>

- 🎁 **무료:** 분당 10회(RPM), 일일 100회(RPD), 분당 8K 토큰(TPM), 일일 200K 토큰(TPD)
- 🛡️ **개인정보 보호:** ✅ 정책상 무료 티어 데이터는 학습에 쓰이지 않음
  - 데이터 보관: 추론 입력/출력은 기본적으로 보관되지 않음
- 🤖 **모델(3개):** [openai/gpt-oss-120b](https://console.groq.com/docs/rate-limits), [openai/gpt-oss-20b](https://console.groq.com/docs/rate-limits), [qwen/qwen3.8-27b](https://console.groq.com/docs/rate-limits)
- 🧾 **필요한 것:** 계정 / API 키
- 📎 **출처:** [무료 조건](https://console.groq.com/docs/rate-limits) · [개인정보 처리방침](https://console.groq.com/docs/legal/services-agreement)

### <img src="../images/logos/zai.png" width="20" height="20" alt=""> [Z.ai API platform](https://z.ai/model-api) ✅

<sub>제공: [Z.ai](https://z.ai/model-api)</sub>

- 🎁 **무료:** 모델마다 다름
  - **[GLM-4.7-Flash](https://huggingface.co/zai-org/GLM-4.7-Flash)**: 실시간 요금 페이지에서 Input, Cached Input, Cached Input Storage, Output 모두 무료(1M 토큰당)로 표시됨
  - **[GLM-4.5-Flash](https://docs.z.ai/guides/overview/pricing)**: 실시간 요금 페이지에서 Input, Cached Input, Cached Input Storage, Output 모두 무료(1M 토큰당)로 표시됨
  - **[GLM-4.6V-Flash](https://huggingface.co/zai-org/GLM-4.6V-Flash)**: 비전 모델; Z.ai 요금 페이지에서 Input, Cached Input, Cached Input Storage, Output 모두 무료(1M 토큰당)로 표시됨
- 🛡️ **개인정보 보호:** ✅ 정책상 무료 티어 데이터는 학습에 쓰이지 않음
  - 데이터 보관: API 서비스 제공을 위해 일시적으로 저장되며, 법적으로 요구되지 않는 한 필요 최소 기간이 지나면 삭제됨
- 🤖 **모델(3개):** [GLM-4.7-Flash](https://huggingface.co/zai-org/GLM-4.7-Flash), [GLM-4.5-Flash](https://docs.z.ai/guides/overview/pricing), [GLM-4.6V-Flash](https://huggingface.co/zai-org/GLM-4.6V-Flash)
- 🧾 **필요한 것:** 계정 / API 키
- 📎 **출처:** [무료 조건](https://docs.z.ai/guides/overview/pricing) · [개인정보 처리방침](https://docs.z.ai/legal-agreement/privacy-policy)

### <img src="../images/logos/google.png" width="20" height="20" alt=""> [Gemini Developer API](https://ai.google.dev/gemini-api/docs) ❌

<sub>제공: [Google AI Studio](https://aistudio.google.com/)</sub>

- 🎁 **무료:** Free 티어에서 입력/출력 토큰 모두 무료 (12/18/26 출시, 1,048,576 토큰 컨텍스트)
  - 모델마다 한도가 다름: [무료 조건 1](https://ai.google.dev/gemini-api/docs/models/gemini-helium) · [무료 조건 2](https://ai.google.dev/gemini-api/docs/changelog) 참고
- 🛡️ **개인정보 보호:** ❌ 무료 티어 데이터가 학습에 쓰일 수 있음
  - 데이터 보관: 프롬프트/출력에 대해 정확히 명시되지 않음
- 🤖 **모델(11개):** Gemini Helium, [Gemini 3.8 Flash](https://ai.google.dev/gemini-api/docs/pricing), [Gemini 3.6 Flash](https://ai.google.dev/gemini-api/docs/pricing), [Gemini 3.5 Flash-Lite](https://ai.google.dev/gemini-api/docs/pricing), [Gemini 3.1 Flash-Lite](https://ai.google.dev/gemini-api/docs/pricing), [Gemini 3 Flash Preview](https://ai.google.dev/gemini-api/docs/pricing), [Gemini 2.5 Flash-Lite](https://ai.google.dev/gemini-api/docs/pricing), [Gemini Decision 2](https://ai.google.dev/gemini-api/docs/rate-limits) 외 3개
- 🧾 **필요한 것:**
  - Google 계정 / API 키(활성 Google Cloud 프로젝트, 일부 프로젝트는 인증 필요)
  - 지원 지역에서만 가능
  - EEA, 스위스, 영국 이용자 대상 앱은 Paid Services를 사용해야 함
- 📎 **출처:** [무료 조건 1](https://ai.google.dev/gemini-api/docs/models/gemini-helium) · [무료 조건 2](https://ai.google.dev/gemini-api/docs/changelog) · [추가 조건](https://ai.google.dev/gemini-api/docs/pricing) · [개인정보 처리방침](https://ai.google.dev/gemini-api/terms)

### <img src="../images/logos/cohere.png" width="20" height="20" alt=""> [Cohere API](https://docs.cohere.com/docs/rate-limits) ❌

<sub>제공: [Cohere](https://cohere.com/) · Trial 키</sub>

- 🎁 **무료:** 모델마다 다름
  - **[Command A+](https://docs.cohere.com/docs/rate-limits)**: 분당 20회, Trial 키는 월 1,000회 API 호출로 제한
  - **[Command A Reasoning](https://docs.cohere.com/docs/rate-limits)**: 분당 20회, 월 1,000회
  - **[Command A Vision](https://docs.cohere.com/docs/rate-limits)**: 분당 20회, 월 1,000회
  - **[Command A](https://docs.cohere.com/docs/rate-limits)**: 분당 20회, 월 1,000회
  - **[Command R+](https://docs.cohere.com/docs/rate-limits)**: 분당 20회, 월 1,000회
  - **[Command R](https://docs.cohere.com/docs/rate-limits)**: 분당 20회, 월 1,000회
  - **[Command R7B](https://docs.cohere.com/docs/rate-limits)**: 분당 20회, 월 1,000회
  - **[North Mini Code](https://docs.cohere.com/docs/rate-limits)**: 분당 20회, 월 1,000회
- 🛡️ **개인정보 보호:** ❌ 무료 티어 데이터가 학습에 쓰일 수 있음
  - 데이터 보관: Trial 키에 대해서는 명시 안 됨
- 🤖 **모델(8개):** [Command A+](https://docs.cohere.com/docs/rate-limits), [Command A Reasoning](https://docs.cohere.com/docs/rate-limits), [Command A Vision](https://docs.cohere.com/docs/rate-limits), [Command A](https://docs.cohere.com/docs/rate-limits), [Command R+](https://docs.cohere.com/docs/rate-limits), [Command R](https://docs.cohere.com/docs/rate-limits), [Command R7B](https://docs.cohere.com/docs/rate-limits), [North Mini Code](https://docs.cohere.com/docs/rate-limits)
- 🧾 **필요한 것:** Cohere 계정 / Trial API 키(자동 발급); Trial 키는 프로덕션이나 상업적 용도로 사용 불가
- 📎 **출처:** [무료 조건](https://docs.cohere.com/docs/rate-limits) · [개인정보 처리방침](https://cohere.com/privacy)

### <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> [NVIDIA API Catalog / NIM inference endpoints](https://build.nvidia.com/) ❌

<sub>제공: [NVIDIA](https://www.nvidia.com/)</sub>

- 🎁 **무료:** 모델마다 다름
  - **[nemotron-3.5-super-vl-120b-a12b](https://build.nvidia.com/)**: build.nvidia.com 홈페이지의 "Use Inference Endpoints - Free inference with leading models"(추론 엔드포인트 사용, 주요 모델 무료 추론)에 안내됨
  - **Nemotron 3.5 Decision 8B**: 분류, 라우팅, 점수 매기기용 무료 엔드포인트, 요청 한도는 공개 안 됨
  - **[nemotron-3.5-lightning-30b-a3b](https://build.nvidia.com/)**: 모델 페이지에서 무료 엔드포인트 제공(1M 토큰 컨텍스트), 정확한 요청 한도는 공개 안 됨(계정 기반 API 키 필요)
  - **[kimi-k3.1-pro](https://build.nvidia.com/)**: build.nvidia.com 홈페이지의 "Use Inference Endpoints - Free inference with leading models"에 안내됨
  - **[nemotron-3-ultra-550b-a55b](https://build.nvidia.com/)**: build.nvidia.com 홈페이지의 "Use Inference Endpoints - Free inference with leading models"에 안내됨
- 🛡️ **개인정보 보호:** ❌ 무료 티어 데이터가 학습에 쓰일 수 있음
  - 데이터 보관: 명시 안 됨; 입력/출력은 NVIDIA 제품(AI 모델 포함) 개선을 위해 기록되며, 보안 및 악용 모니터링을 위해 사용 내역이 로그로 남음
- 🤖 **모델(5개):** [nemotron-3.5-super-vl-120b-a12b](https://build.nvidia.com/), Nemotron 3.5 Decision 8B, [nemotron-3.5-lightning-30b-a3b](https://build.nvidia.com/), [kimi-k3.1-pro](https://build.nvidia.com/), [nemotron-3-ultra-550b-a55b](https://build.nvidia.com/)
- 🧾 **필요한 것:** 계정 / API 키
- 📎 **출처:** [무료 조건](https://build.nvidia.com/) · [추가 조건](https://build.nvidia.com/nvidia/nemotron-3.5-decision-8b) · [개인정보 처리방침](https://www.nvidia.com/en-us/about-nvidia/privacy-policy/)

### <img src="../images/logos/cerebras.png" width="20" height="20" alt=""> [Cerebras Inference](https://www.cerebras.ai/inference) ✅

<sub>제공: [Cerebras](https://www.cerebras.ai) (일회성 크레딧) · Free Trial 티어</sub>

- 🎁 **무료:** 모델마다 다름
  - **[GPT OSS 120B](https://www.cerebras.ai/pricing)**: 일회성 $5 크레딧(확인된 결제 수단 필요, 활성화 후 30일 만료), 한도는 5 RPM, 캐시되지 않은 토큰 30K TPM(전체 90K), 시간당 1M 토큰, 하루 1M 토큰
  - **[Qwen 3.8 27B](https://www.cerebras.ai/pricing)**: 동일한 일회성 $5 크레딧(확인된 결제 수단 필요, 활성화 후 30일 만료), 한도는 300 RPM, 캐시되지 않은 토큰 150K TPM(전체 750K, 일시 상향), 시간당/일일 토큰 상한 없음
  - **[Inkling 2 Small (Preview)](https://inference-docs.cerebras.ai/support/rate-limits)**: 1/13/27까지 평가용으로 제공, 일회성 $5 크레딧 사용(확인된 결제 수단 필요, 활성화 후 30일 만료), 한도는 15 RPM, 캐시되지 않은 토큰 30K TPM(전체 150K), 시간당 1M 토큰, 하루 1M 토큰
- 🛡️ **개인정보 보호:** ✅ 정책상 무료 티어 데이터는 학습에 쓰이지 않음
  - 데이터 보관: Cerebras는 추론 서비스와 관련된 입력/출력을 보관하지 않음
- 🤖 **모델(3개):** [GPT OSS 120B](https://www.cerebras.ai/pricing), [Qwen 3.8 27B](https://www.cerebras.ai/pricing), [Inkling 2 Small (Preview)](https://inference-docs.cerebras.ai/support/rate-limits)
- 🧾 **필요한 것:** 계정 / API 키 / 카드 (5달러 크레딧 수령용)
- 📎 **출처:** [무료 조건 1](https://www.cerebras.ai/pricing) · [무료 조건 2](https://inference-docs.cerebras.ai/support/rate-limits) · [개인정보 처리방침](https://www.cerebras.ai/privacy-policy)

### <img src="../images/logos/scaleway.png" width="20" height="20" alt=""> Scaleway Generative APIs ✅

<sub>제공: [Scaleway](https://www.scaleway.com/) (일회성 크레딧) · 서버리스</sub>

- 🎁 **무료:** 모델마다 다름
  - **[GLM-5.3](https://huggingface.co/zai-org/GLM-5.3)**: Scaleway 무료 티어의 일부: 신규 고객 전원에게 총 1,000,000개의 무료 토큰 제공(이후 1,000,000 토큰당 요금제로 과금)
  - **[DeepSeek V4.1 Flash 1017](https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash-1017)**: 신규 고객 1,000,000개 무료 토큰 한도에 포함됨
- 🛡️ **개인정보 보호:** ✅ 정책상 무료 티어 데이터는 학습에 쓰이지 않음
  - 데이터 보관: "입력/출력을 수집/열람/재사용/분석하지 않는다"는 내용 외에는 명시 안 됨
- 🤖 **모델(2개):** [GLM-5.3](https://huggingface.co/zai-org/GLM-5.3), [DeepSeek V4.1 Flash 1017](https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash-1017)
- 🧾 **필요한 것:** 계정 / API 키; 등록된 결제 수단
- 📎 **출처:** [무료 조건 1](https://www.scaleway.com/en/docs/generative-apis/faq/) · [무료 조건 2](https://www.scaleway.com/en/pricing/model-as-a-service/) · [무료 조건 3](https://www.scaleway.com/en/docs/organizations-and-projects/organization/organization-quotas/) · [개인정보 처리방침](https://www.scaleway.com/en/docs/generative-apis/security/data-privacy/)

### <img src="../images/logos/alibaba-cloud.png" width="20" height="20" alt=""> [Alibaba Cloud Model Studio](https://www.alibabacloud.com/help/en/model-studio/what-is-model-studio) ✅

<sub>제공: [Alibaba Cloud](https://www.alibabacloud.com/) (일회성 크레딧) · 싱가포르 리전</sub>

- 🎁 **무료:** 신규 Model Studio 계정(싱가포르 리전 한정)은 활성화/모델 출시/승인일로부터 90일간 유효한 무료 사용량(모델당 보통 약 1,000,000 토큰)을 자동으로 받으며, 실시간 추론에만 적용(배치, 파인튜닝, 배포는 제외)
  - 기존 모델 대부분(예: qwen-max, qwen-plus, qwen3-max)에서는 무료 사용량이 제거됨; 최근 출시된 모델에만 남아 있음
- 🛡️ **개인정보 보호:** ✅ 정책상 무료 티어 데이터는 학습에 쓰이지 않음
  - 데이터 보관: 추론 프롬프트와 응답은 기본적으로 최대 30일 보관(법적 요구나 보안 목적으로는 더 길어질 수 있음)
- 🤖 **모델:** 다양함(새로 출시되는 Qwen, GLM 모델)
- 🧾 **필요한 것:**
  - 계정 정보가 완료된 Alibaba Cloud 계정
  - 싱가포르 리전에서 Model Studio 활성화(무료 사용량은 싱가포르 리전 한정)
- 📎 **출처:** [무료 조건](https://www.alibabacloud.com/help/en/model-studio/new-free-quota) · [개인정보 처리방침](https://www.alibabacloud.com/help/en/model-studio/privacy-notice)

### <img src="../images/logos/siliconflow.png" width="20" height="20" alt=""> [SiliconFlow API](https://docs.siliconflow.com/en/userguide/introduction) ❔

<sub>제공: [SiliconFlow](https://www.siliconflow.com/) (일회성 크레딧)</sub>

- 🎁 **무료:** 요금 FAQ: 최소 약정 없음, 사용한 만큼만 결제, 1달러 무료 크레딧으로 시작
  - 특정 무료 모델명을 밝힌 공개 페이지는 없음
- 🛡️ **개인정보 보호:** ❔ 공개 정책에 명시 안 됨
  - 데이터 보관: 법률이나 서비스 규정상 요구되지 않는 한 Interaction Data(서비스를 통해 생성되는 업무/고객 데이터)를 보관할 의무 없음
- 🤖 **모델:** [모든 모델(크레딧은 특정 모델에 묶이지 않음)](https://www.siliconflow.com/pricing)
- 🧾 **필요한 것:** 계정 / API 키
- 📎 **출처:** [무료 조건](https://www.siliconflow.com/pricing) · [개인정보 처리방침](https://docs.siliconflow.com/en/legals/privacy-policy)

## 📚 출처

이 섹션에서 인용한 모든 공개 페이지이며, 직접 열어서 확인했습니다.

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

[🏠 홈](../README.md) · [◀ OpenCode 무료 모델](05-opencode.md) · [비공개 무료 모델: 무료이고 내 데이터로 학습하지 않음 ▶](07-private-models.md)

<sub>최종 업데이트 1/2/27. 공개 출처만 사용합니다.</sub>
