[🏠 홈](../README.md) · [◀ 무료 채팅 앱](03-chat-apps.md) · [OpenCode 무료 모델 ▶](05-opencode.md)

# 🧑‍💻 무료 코딩 에이전트(coding agent)와 IDE

오늘 무료로 쓸 수 있는 코딩 어시스턴트: 터미널 에이전트, IDE 확장, 완전한 AI 에디터입니다. 각 항목은 얼마나 무료인지, 개인정보 보호 표시, 출처인 공식 페이지를 보여줍니다.

![한눈에 보는 무료 코딩 도구: 도구별 개인정보 보호와 무료 사용량](../images/coding_tools.png)

> 📑 **이 페이지에서:** [🏁 빠른 선택](#-빠른-선택) · [⚙️ 주요 도구 설치하기](#%EF%B8%8F-주요-도구-설치하기) · [📋 모든 무료 코딩 도구](#-모든-무료-코딩-도구)

## 🏁 빠른 선택

- 🖥️ **가입 없는 터미널 에이전트**
  - **[OpenCode](05-opencode.md)**: 한정된 기간 동안 무료 모델
- 🧩 **VS Code 안에서 무료 도움**
  - **[GitHub Copilot Free](https://docs.github.com/en/copilot/get-started/plans)** 🟡: 월 2,000회 완성(completion)
- 🧠 **JetBrains IDE 안에서 무료 도움**
  - **[Junie Lite](https://junie.jetbrains.com/)** ✅: 무료 티어. [문서](https://junie.jetbrains.com/docs/junie-lite.html)에는 만료되지 않는다고 되어 있습니다. [홈페이지](https://junie.jetbrains.com/)에는 1/2/27에도 종료일 12/31/26이 표시되어 있었습니다. 비상업용 IDE 라이선스라면 먼저 [데이터 공유를 꺼야](17-privacy-settings.md) 합니다.
- 🚀 **에이전트 IDE에서 쓰는 가장 강력한 무료 모델**
  - **[Google Antigravity](https://antigravity.google/pricing)** 🟡: 개인(Individual) 플랜 $0, 에이전트 할당량 매주 초기화

## ⚙️ 주요 도구 설치하기

- <img src="../images/logos/google.png" width="20" height="20" alt=""> **[Google Antigravity](https://antigravity.google/docs)**
  1. [antigravity.google](https://antigravity.google/download)에서 macOS, Windows, Linux용을 내려받으세요.
     - CLI만(macOS와 Linux): `curl -fsSL https://antigravity.google/cli/install.sh | bash`. Windows(PowerShell): `irm https://antigravity.google/cli/install.ps1 | iex`
  2. 개인 Google 계정으로 로그인하세요.
- <img src="../images/logos/github.png" width="20" height="20" alt=""> **[VS Code의 GitHub Copilot Free](https://code.visualstudio.com/docs/setup/copilot)**
  1. VS Code에서 제목 표시줄의 **Sign In**을 선택하거나, 상태 표시줄의 Copilot 아이콘을 누르세요.
  2. GitHub로 로그인하세요.
     - 유료 플랜이 없으면 자동으로 Copilot Free가 적용됩니다.
- <img src="../images/logos/jetbrains.png" width="20" height="20" alt=""> **[Junie CLI](https://junie.jetbrains.com/docs/junie-cli.html)** ✅
  1. 설치하세요.
     - macOS와 Linux: `curl -fsSL https://junie.jetbrains.com/install.sh | bash`
     - Windows: `powershell -NoProfile -Command "iex (irm 'https://junie.jetbrains.com/install.ps1')"`
  2. 프로젝트 폴더에서 `junie`를 실행하고 **Continue with JetBrains account**(JetBrains 계정으로 계속)를 선택하세요.
  3. `/model`을 입력하고 무료 모델인 [Junie Lite를 고르세요](https://junie.jetbrains.com/blog/junie-lite/).
     - JetBrains IDE에서는 대신 [Air](https://junie.jetbrains.com/)를 사용하세요. 기존 Junie 플러그인은 2026.3 버전에서 꺼져 있고, JetBrains는 12/3/26에 2026.2에서도 작동이 중단되도록 설정했습니다.
  4. 선택 사항: [Junie Local](https://junie.jetbrains.com/docs/junie-local.html) 🔒은 모델을 내 컴퓨터에서 실행하며, [무료](https://blog.jetbrains.com/junie/2026/10/junie-local-rtx-spark/)입니다.
     - 약 21 GB의 디스크 공간과 함께 macOS 26+(M4 이상, RAM 48 GB) 또는 Windows 11(NVIDIA RTX, Ampere 이상, VRAM 12 GB, 드라이버 581+, Visual C++ 런타임)이 필요합니다. Linux 지원은 안내되어 있지 않습니다.
     - Junie CLI가 이미 있다면: `/local`을 입력하고 모델을 고르세요.
     - macOS에 새로 설치: `curl -fsSL https://junie.jetbrains.com/install.sh | bash -s -- --local-model`
     - Windows(PowerShell)에 새로 설치: `powershell -NoProfile -Command "[Environment]::SetEnvironmentVariable('JUNIE_LOCAL_MODEL', '1', 'Process'); iex (irm 'https://junie.jetbrains.com/install.ps1')"`
- **[Amazon Kiro](https://kiro.dev/docs/getting-started/installation/)**
  1. [kiro.dev](https://kiro.dev/)에서 Kiro를 내려받아 설치하세요.
  2. Google, GitHub, AWS Builder ID 중 하나로 로그인하세요.
     - Free 플랜은 월 50 크레딧(credits)을 줍니다.
     - Amazon Q Developer를 찾으시나요? [신규 무료 가입은 5/15/26에 종료되었습니다](https://aws.amazon.com/blogs/devops/amazon-q-developer-end-of-support-announcement/). AWS는 Kiro를 안내합니다.
- **[Kilo Code](https://kilo.ai/docs/getting-started/using-kilo-for-free)**
  1. VS Code 확장에서 "Kilo Code"를 검색해 **Install Pre-Release Version**을 선택하세요.
     - CLI: `npm install -g @kilocode/cli`
  2. **Auto Free**를 고르거나, 모델 목록에서 "free"를 검색하세요.
     - ❌ Auto Free는 프롬프트를 기록하는 제공업체로 연결될 수 있습니다.
- **[Mistral Vibe CLI](https://docs.mistral.ai/vibe/code/cli/install-setup)** 🟡
  1. 설치하세요.
     - macOS와 Linux: `curl -LsSf https://mistral.ai/vibe/install.sh | bash`
     - Windows(PowerShell, 주 지원 플랫폼은 macOS와 Linux): `powershell -ExecutionPolicy ByPass -c "irm https://astral.sh/uv/install.ps1 | iex"`를 실행한 다음 `uv tool install --python 3.14 mistral-vibe`
  2. 프로젝트 폴더에서 `vibe`를 실행하고 로그인하세요.
     - 🟡 개인정보 설정에서 [학습에서 옵트아웃](https://help.mistral.ai/en/articles/455207-can-i-opt-out-of-my-input-or-output-data-being-used-for-training)하세요.
- **[Qoder CLI](https://docs.qoder.com/cli/installation)** ❔
  1. 설치하세요.
     - macOS와 Linux: `curl -fsSL https://qoder.com/install | bash`
     - Windows(PowerShell): `irm https://qoder.com/install.ps1 | iex`. Arm 기반 Windows는 현재 지원하지 않습니다.
  2. 프로젝트 폴더에서 `qoder`를 실행하고 로그인 안내를 따르세요.

## 📋 모든 무료 코딩 도구

- **순서:** 개인정보 보호 수준이 높은 순.
- **표시:** ✅ 학습 안 함, 🟡 옵트아웃(opt-out, 끌 수 있음), ❌ 학습에 사용, ❔ 명시 안 됨, 🔒 로컬
  - ➖ 도구 자체는 아무것도 보내지 않음: 내가 선택한 제공업체가 결정함([자세히](16-privacy.md))

**이 목록 (16개):**

- ✅❌ [OpenCode Console](#-opencode-console-): OpenCode 제공, 모델마다 다름
- ✅ [Junie](#-junie-): JetBrains 제공
- ✅ [JetBrains AI (AI Assistant), AI Free 티어](#-jetbrains-ai-ai-assistant-ai-free-티어-): JetBrains 제공
- 🟡 [GitHub Copilot Free](#-github-copilot-free-): GitHub 제공
- 🟡 [Google Antigravity](#-google-antigravity-): Google 제공
- 🟡 [Kiro](#-kiro-): Amazon Kiro 제공
- 🟡 [Grok Build](#-grok-build-): SpaceX SI(xAI) 제공
- 🟡 [Codex](#-codex-): OpenAI 제공
- 🟡 [Mistral Vibe](#-mistral-vibe-): Mistral AI 제공
- ➖ [Aider CLI](#-aider-cli-): Aider 제공
- ❔ [Junie Local](#-junie-local-): JetBrains 제공
- ❔ [Qoder](#qoder-): Qoder 제공
- ❌ [Kilo Code (VS Code/JetBrains/CLI), Kilo Gateway 경유 'Auto Free'](#-kilo-code-vs-codejetbrainscli-kilo-gateway-경유-auto-free-): Kilo Code 제공
- ❌ [Windsurf / Devin](#-windsurf--devin-): Windsurf(Cognition) 제공
- ❌ [Freebuff](#freebuff-): Freebuff 제공
- ❌ [Freepi CLI](#freepi-cli-): Freepi 제공

### <img src="../images/logos/opencode.png" width="20" height="20" alt=""> [OpenCode Console](https://opencode.ai/console) ✅❌

<sub>제공: [OpenCode](https://opencode.ai/)</sub>

- 🎁 **무료:** OpenCode에서 한정된 기간 동안 무료입니다(공개된 요청 한도 없음)
  - 모델마다 한도가 다름: [무료 조건](https://opencode.ai/docs/console/models/) 참고
- 🛡️ **개인정보 보호:** 모델마다 다름
  - ✅ 정책상 무료 티어(free tier) 데이터는 학습에 쓰이지 않음: DeepSeek V4.1 Flash 1214 Free, MiMo-V2.6-Flash Free, Hy4.1 flash Free, Muse Ember 1.1 Free, Jev 1.13 Free
  - ❌ 무료 티어 데이터가 학습에 쓰일 수 있음: Big Pickle, Crux-Alpha Free, Tidepool Alpha Free, Iceman Free, Flint 1.1 Free, Nemotron 3.5 Lightning Free, Nemotron 3.5 Super VL Free
- 🤖 **모델(12개):** [Big Pickle](https://opencode.ai/docs/console/models/), Crux-Alpha Free, [DeepSeek V4.1 Flash 1214 Free](https://opencode.ai/docs/console/models/), [MiMo-V2.6-Flash Free](https://opencode.ai/docs/console/models/), [Hy4.1 flash Free](https://opencode.ai/docs/console/models/), [Tidepool Alpha Free](https://opencode.ai/docs/console/models/), [Iceman Free](https://opencode.ai/docs/console/models/), [Flint 1.1 Free](https://opencode.ai/docs/console/models/) 외 4개
- 🧾 **필요한 것:**
  - OpenCode 계정으로 OpenCode에 로그인(`/connect`에서 OpenCode 선택), 결제 카드 불필요
  - 로그아웃 상태에서는 OpenCode 제공업체와 그 무료 모델이 나타나지 않음
- 📎 **출처:** [무료 조건](https://opencode.ai/docs/console/models/)

### <img src="../images/logos/jetbrains.png" width="20" height="20" alt=""> [Junie](https://junie.jetbrains.com/) ✅

<sub>제공: [JetBrains](https://www.jetbrains.com/) · Air, Junie CLI, GitHub/GitLab을 통해 JetBrains IDE에서 쓰는 코딩 에이전트</sub>

- 🎁 **무료:** Junie Lite는 모든 JetBrains 계정에서 쓸 수 있는 무료 모델 티어이며, 카드가 필요 없습니다.
  - JetBrains 페이지마다 종료일이 다릅니다. [문서](https://junie.jetbrains.com/docs/junie-lite.html)는 체험판이 아니며 만료되지 않는다고 하지만, 1/1/27에도 [홈페이지](https://junie.jetbrains.com/)는 이 혜택이 이미 지난 날짜인 12/31/26까지 유효하다고 안내했습니다.
  - 모델은 예고 없이 바뀔 수 있습니다.
  - 다른 모델은 내 키나 유료 AI 크레딧이 필요합니다.
- 🛡️ **개인정보 보호:** ✅ 정책상 무료 티어 데이터는 학습에 쓰이지 않음
- 🤖 **모델:** Junie Lite(현재 GPT-6 Luna)
- 🧾 **필요한 것:** 계정(JetBrains 계정), 카드 불필요
- 📎 **출처:** [무료 조건](https://junie.jetbrains.com/) · [개인정보 처리방침](https://www.jetbrains.com/legal/docs/terms/product_data_collection_faq/)

### <img src="../images/logos/jetbrains.png" width="20" height="20" alt=""> [JetBrains AI (AI Assistant), AI Free 티어](https://www.jetbrains.com/help/ai-assistant/licensing-and-subscriptions.html) ✅

<sub>제공: [JetBrains](https://www.jetbrains.com/)</sub>

- 🎁 **무료:** AI Free 라이선스 티어: 무료, 클라우드 모델을 쓰는 AI 기능에 30일마다 AI 크레딧 3개(AI 크레딧 1개 = $1 USD).
  - IDE 2025.1 이상 필요. Android Studio, IntelliJ IDEA/PyCharm Community, License Server 경유, 또는 서비스 불가 지역에서는 제공되지 않음.
- 🛡️ **개인정보 보호:** ✅ 정책상 무료 티어 데이터는 학습에 쓰이지 않음
- 🤖 **모델:** [JetBrains AI 클라우드 모델(AI Free용 모델명은 밝히지 않음)](https://www.jetbrains.com/help/ai-assistant/licensing-and-subscriptions.html)
- 🧾 **필요한 것:** 계정(JetBrains 계정)과 지원되는 JetBrains IDE 2025.1 이상
- 📎 **출처:** [무료 조건](https://www.jetbrains.com/help/ai-assistant/licensing-and-subscriptions.html) · [개인정보 처리방침](https://www.jetbrains.com/legal/docs/terms/product_data_collection_faq/)

### <img src="../images/logos/github.png" width="20" height="20" alt=""> [GitHub Copilot Free](https://docs.github.com/en/copilot/get-started/plans) 🟡

<sub>제공: [GitHub](https://github.com/)</sub>

- 🎁 **무료:** 월 2,000회 인라인 코드 완성에, Chat과 에이전트용 GitHub AI 크레딧 일정량이 더해집니다. 자동 모델 선택만 가능하며, Free에서는 수동 모델 선택기가 없습니다.
- 🛡️ **개인정보 보호:** 🟡 옵트아웃하지 않으면 학습에 쓰임
  - 데이터 보관: 보관 기간 명시 안 됨. 데이터는 GitHub/Microsoft 계열사와 공유될 수 있으나 제3자 AI 제공업체와는 공유되지 않음
- 🤖 **모델:** [자동 모델 선택 풀(GitHub은 Free 이용자가 모델을 고르게 하지 않음)](https://docs.github.com/en/copilot/get-started/plans)
- 🧾 **필요한 것:** 계정(GitHub 계정, 조직이나 엔터프라이즈를 통한 Copilot 접근이 없는 개인만 해당)
- 📎 **출처:** [무료 조건](https://docs.github.com/en/copilot/get-started/plans) · [개인정보 처리방침](https://github.blog/news-insights/company-news/updates-to-github-copilot-interaction-data-usage-policy/)

### <img src="../images/logos/google.png" width="20" height="20" alt=""> [Google Antigravity](https://antigravity.google/) 🟡

<sub>제공: [Google](https://www.google.com/) · IDE/CLI</sub>

- 🎁 **무료:** 무료([월 $0](https://antigravity.google/pricing), 개인 Google 계정): 매주 초기화되는 에이전트 할당량(수치는 공개 안 됨), Gemini Helium과 Gemini Hydrogen 모델, 독립 실행형 Antigravity IDE의 무제한 Tab 완성, Antigravity 앱, Mobile, CLI, IDE 확장, Python SDK, 병렬 백그라운드 에이전트, Remote Agents, 예약 작업.
  - 한도는 주로 가용 용량에 따라 달라짐.
- 🛡️ **개인정보 보호:** 🟡 옵트아웃하지 않으면 학습에 쓰임
  - 데이터 보관: 삭제를 요청할 때까지 보관됨. 일부 제3자 모델(예: Anthropic Fable 5, 5.1)은 제공업체의 30일 안전 보관 정책이 별도로 적용됨
- 🤖 **모델:** Gemini Helium과 Gemini Hydrogen(Free), 유료 티어는 Gemini Neon/Carbon
- 🧾 **필요한 것:** 계정(개인 Google 계정)
- 📎 **출처:** [무료 조건](https://antigravity.google/docs/plans) · [개인정보 처리방침](https://antigravity.google/terms)

### <img src="../images/logos/aws.png" width="20" height="20" alt=""> [Kiro](https://kiro.dev/) 🟡

<sub>제공: [Amazon Kiro](https://kiro.dev/)</sub>

- 🎁 **무료:** Kiro Free: 월 $0, 월 50 크레딧, 오픈 웨이트(open weights) 모델, Claude Sonnet 4.5와 Claude Haiku 4.5 이용(한도 있음). Kiro Enterprise나 AWS GovCloud(US) 리전에서는 이용 불가.
- 🛡️ **개인정보 보호:** 🟡 옵트아웃하지 않으면 학습에 쓰임
  - 데이터 보관: Free Tier 입력은 옵트아웃을 했더라도 오남용 탐지를 위해 최대 60일 보관될 수 있음.
- 🤖 **모델:** 오픈 웨이트 모델, Claude Sonnet 4.5와 Claude Haiku 4.5
- 🧾 **필요한 것:** 계정
- 📎 **출처:** [무료 조건](https://kiro.dev/pricing/) · [개인정보 처리방침](https://kiro.dev/docs/privacy-and-security/data-protection/)

### <img src="../images/logos/xai.png" width="20" height="20" alt=""> [Grok Build](https://cursor.com) 🟡

<sub>제공: [SpaceX SI(xAI)](https://spacexsi.com) · 이전 이름 Cursor</sub>

- 🎁 **무료:** Free 플랜: 월 $0, 제한된 AI 사용량, 제한된 Chat 요청, 제한된 Grok Build 에이전트 요청.
- 🛡️ **개인정보 보호:** 🟡 옵트아웃하지 않으면 학습에 쓰임
  - 데이터 보관: 비식별화되거나 가명 처리되어 계정과 분리되지 않는 한, 삭제된 대화와 Private Chat은 30일 안에 제거됨. 단 안전, 보안, 법적 사유로는 보관될 수 있음.
- 🤖 **모델:** [Grok(무료 티어의 정확한 모델 버전은 명시 안 됨)](https://docs.grok.com/build/agents-window/models-and-pricing)
- 🧾 **필요한 것:** 계정, Free에서 카드 필요 여부는 명시 안 됨
- 📎 **출처:** [무료 조건](https://grok.com/pricing) · [개인정보 처리방침](https://spacexsi.com/legal/faq)

### <img src="../images/logos/openai.png" width="20" height="20" alt=""> [Codex](https://openai.com/codex) 🟡

<sub>제공: [OpenAI](https://openai.com)</sub>

- 🎁 **무료:** ChatGPT Free(월 $0)에는 제한된 Codex가 포함됩니다: Codex 데스크톱 앱에서 Standard 속도의 GPT-6 Luna, 순차 배포 대상.
  - 웹, CLI, IDE 확장, iOS 이용은 Plus(월 $20)부터 시작합니다.
- 🛡️ **개인정보 보호:** 🟡 옵트아웃하지 않으면 학습에 쓰임
- 🤖 **모델:** [GPT-6 Luna](https://learn.chatgpt.com/docs/pricing)
- 🧾 **필요한 것:** 계정(무료 ChatGPT 계정), Codex 데스크톱 앱
- 📎 **출처:** [무료 조건](https://learn.chatgpt.com/docs/pricing) · [개인정보 처리방침](https://openai.com/policies/how-your-data-is-used-to-improve-model-performance/)

### <img src="../images/logos/mistral.png" width="20" height="20" alt=""> [Mistral Vibe](https://docs.mistral.ai/vibe/code/cli) 🟡

<sub>제공: [Mistral AI](https://mistral.ai/)</sub>

- 🎁 **무료:** [Free 모드](https://docs.mistral.ai/admin/billing-usage/subscriptions)(새 계정의 기본값): 제한된 코딩 세션과 제한된 메시지, 월별 Vibe 포함 사용량만 제공, 수치는 공개 안 됨.
  - [CLI](https://docs.mistral.ai/vibe/code/cli/install-setup)는 로컬 모델(local model)이나 OpenAI 호환 제공업체의 API 키도 쓸 수 있습니다.
- 🛡️ **개인정보 보호:** 🟡 옵트아웃하지 않으면 학습에 쓰임
- 🤖 **모델:** Mistral이 호스팅하는 모델(Free 플랜의 모델명은 밝히지 않음)
- 🧾 **필요한 것:** Mistral 호스팅 모델에는 Mistral 계정, 카드 필요 여부는 명시 안 됨
- 📎 **출처:** [무료 조건](https://mistral.ai/pricing) · [개인정보 처리방침](https://help.mistral.ai/en/articles/455207-can-i-opt-out-of-my-input-or-output-data-being-used-for-training)

### <img src="../images/logos/aider.png" width="20" height="20" alt=""> [Aider CLI](https://aider.chat) ➖

<sub>제공: [Aider](https://aider.chat)</sub>

- 🎁 **무료:** Aider는 OpenRouter의 무료 모델을 문서화합니다("OpenRouter offers free access to many models, with limitations on daily usage"(OpenRouter는 많은 모델에 무료 접근을 제공하며, 일일 사용량에 제한이 있음)); 같은 페이지는 여전히 Google의 Gemini 2.5 Pro Exp를 Free models 아래에 aider와 아주 잘 맞는 모델로 올려두고 있습니다.
- 🛡️ **개인정보 보호:** ➖ 해당 없음
  - 데이터 보관: 내가 설정한 제공업체가 정함
- 🤖 **모델:** [OpenRouter 무료 모델(다양함)](https://aider.chat/docs/llms.html)
- 🧾 **필요한 것:** API 키(선택한 제공업체의 무료 API 키)
- 📎 **출처:** [무료 조건](https://aider.chat/docs/llms.html)

### <img src="../images/logos/jetbrains.png" width="20" height="20" alt=""> Junie Local ❔

<sub>제공: [JetBrains](https://www.jetbrains.com/) · 내 컴퓨터의 모델을 쓰는 Junie CLI</sub>

- 🎁 **무료:** 무료: 가입, 구독, 크레딧, 카드가 필요 없고 할당량도 없습니다.
  - Apple Silicon M4 이상에 RAM 48 GB 이상인 macOS 26 이상, 또는 VRAM 12 GB 이상의 NVIDIA RTX GPU(Ampere 이상)를 갖춘 Windows 11이 필요합니다. 여유 디스크 공간은 약 21 GB입니다([요구 사항](https://junie.jetbrains.com/docs/junie-local.html)).
  - Linux 지원은 안내되어 있지 않습니다.
- 🛡️ **개인정보 보호:** ❔ 공개된 정책에 명시 안 됨
  - 데이터 보관: 해당 없음(로컬)
- 🤖 **모델:** Qwen3.6-27B, Qwen3.8-3.6-27B-blend
- 🧾 **필요한 것:** 지원되는 Mac 또는 Windows PC, Junie CLI, 계정과 카드 불필요
- 📎 **출처:** [무료 조건](https://blog.jetbrains.com/junie/2026/10/junie-local-rtx-spark/)

### Qoder ❔

<sub>제공: Qoder</sub>

- 🎁 **무료:** [무료 플랜](https://docs.qoder.com/account/pricing): 제한된 메시지 수의 기본 모델, 제한된 코드 완성과 next edits(다음 편집 제안), 내 API 키 사용.
  - 일일 및 월간 한도 적용(수치는 공개 안 됨).
  - 자격을 갖춘 신규 사용자는 크레딧 300개가 포함된 2주 Pro 체험판을 한 번 받음. [데스크톱 앱](https://qoder.com/download)은 Windows 10+, macOS 12+, Linux용. [CLI](https://docs.qoder.com/cli/installation): macOS와 Linux는 `curl -fsSL https://qoder.com/install / bash`
  - Windows(PowerShell, Arm PC는 지원 안 함)는 `irm https://qoder.com/install.ps1 / iex`.
- 🛡️ **개인정보 보호:** ❔ 공개된 정책에 명시 안 됨
  - 데이터 보관: 연구 개발에 쓰이는 콘텐츠는 비식별화하여 최대 5년
- 🤖 **모델:** 기본 모델(모델명은 밝히지 않음)
- 🧾 **필요한 것:** Qoder 계정, 카드 필요 여부는 명시 안 됨
- 📎 **출처:** [무료 조건](https://docs.qoder.com/account/pricing) · [개인정보 처리방침](https://qoder.com/privacy-policy)

### <img src="../images/logos/kilo-code.png" width="20" height="20" alt=""> [Kilo Code (VS Code/JetBrains/CLI), Kilo Gateway 경유 'Auto Free'](https://kilo.ai/docs/getting-started/using-kilo-for-free) ❌

<sub>제공: [Kilo Code](https://kilo.ai/)</sub>

- 🎁 **무료:** 월 $0, 호스팅 크레딧 불필요. 'Auto Free'는 가능한 경우 Kilo Gateway를 통해 요청을 무료 모델로 보내며, BYOK와 로컬(Ollama) 옵션도 함께 제공됩니다.
- 🛡️ **개인정보 보호:** ❌ 무료 티어 데이터가 학습에 쓰일 수 있음
- 🤖 **모델:** [Auto Free(Kilo Gateway의 무료 모델 풀에서 선택, 모델은 수시로 바뀜)](https://kilo.ai/pricing)
- 🧾 **필요한 것:** 없음(익명 사용 가능, IP당 시간당 200회), 무료 kilo.ai 계정을 만들면 이 한도가 사라짐
- 📎 **출처:** [무료 조건](https://kilo.ai/pricing) · [개인정보 처리방침 1](https://kilo.ai/docs/code-with-ai/agents/auto-model) · [개인정보 처리방침 2](https://kilo.ai/docs/gateway/models-and-providers)

### <img src="../images/logos/windsurf.png" width="20" height="20" alt=""> [Windsurf / Devin](https://devin.ai/desktop) ❌

<sub>제공: [Windsurf(Cognition)](https://cognition.ai)</sub>

- 🎁 **무료:** Free 플랜: $0, 에이전트와 코딩할 수 있는 적은 할당량, 제한된 모델 이용, 무제한 인라인 편집, 무제한 Tab 완성, Slow 속도의 Free SWE 모델.
  - 기간 한정 혜택(1/3/27까지 신청): [Free with ChatGPT](https://docs.devin.ai/admin/billing/chatgpt)는 30일 동안 쓰는 $200의 Devin Cloud 크레딧과 Devin Bots를 주며, 카드가 필요 없습니다. 유료 ChatGPT 플랜(Go, Plus, Pro, Business)과 연결된 GitHub 계정이 필요합니다.
- 🛡️ **개인정보 보호:** ❌ 무료 티어 데이터가 학습에 쓰일 수 있음
  - 데이터 보관: Devin을 거쳐 처리된 데이터는 고객 관계가 지속되는 동안 보관됨.
- 🤖 **모델:** [Free SWE 모델(Free에서는 Slow), 그 외에는 제한된 모델 이용](https://devin.ai/pricing)
- 🧾 **필요한 것:** 계정, 카드 필요 여부는 명시 안 됨
- 📎 **출처:** [무료 조건](https://devin.ai/pricing) · [개인정보 처리방침](https://docs.devin.ai/admin/security)

### Freebuff ❌

<sub>제공: Freebuff</sub>

- 🎁 **무료:** 광고로 운영되는 Free 플랜: 매일 30시간 분량의 사용량이 다시 채워집니다. DeepSeek V4.1 Flash는 하루 15시간, Fast 버전은 하루 10시간 쓸 수 있고, 세션마다 메시지는 무제한입니다.
  - Freebuff는 스스로 무제한이라고도 하지만, 위 수치는 플랜 페이지에 나온 전체 이용 권한 계정 기준입니다.
  - 아무 터미널에서나: `npm install -g freebuff`를 실행한 뒤, 프로젝트 폴더에서 `freebuff`를 실행하세요. Windows에서는 [Node.js와 Git for Windows를 먼저 설치하세요](https://github.com/CodebuffAI/freebuff/blob/main/WINDOWS.md).
  - [데스크톱 앱](https://github.com/CodebuffAI/freebuff)은 Windows, macOS, Linux용입니다.
- 🛡️ **개인정보 보호:** ❌ 무료 티어 데이터가 학습에 쓰일 수 있음
  - 데이터 보관: AI 학습용으로 수집된 데이터는 보관될 수 있고, 삭제하지 못할 수도 있음
- 🤖 **모델:** DeepSeek V4.1 Flash(모델 선택기에는 다른 무료 모델도 있음)
- 🧾 **필요한 것:** Freebuff 계정. 구독, 신용카드, API 키 불필요
- 📎 **출처:** [무료 조건](https://freebuff.com/plans) · [개인정보 처리방침](https://freebuff.com/privacy-policy)

### Freepi CLI ❌

<sub>제공: Freepi</sub>

- 🎁 **무료:** 로그인한 CLI 및 데스크톱 사용자는 [한정된 기간 동안](https://freepi.ai/docs/models-and-limits) Particle-1을 무제한 무료로 씁니다(종료일 공개 안 됨). 비용은 터미널 광고로 충당합니다.
  - DeepSeek V4.1 Flash와 GLM 5.3 Flash도 무료지만, [일일 허용량을 사용하며](https://freepi.ai/docs/models-and-limits)(사용량 공개 안 됨) 혼잡할 수 있습니다.
  - `/usage`를 실행하면 남은 양을 볼 수 있고, `/model`로 모델을 바꿉니다.
  - CLI는 Node.js 22.15 이상이 있으면 [Windows, macOS, Linux에서 실행됩니다](https://freepi.ai/pricing): `npx -y free-pi-cli@latest`.
- 🛡️ **개인정보 보호:** ❌ 무료 티어 데이터가 학습에 쓰일 수 있음
  - 데이터 보관: 세션 기록(trace)은 무기한 보관될 수 있음
- 🤖 **모델:** Particle-1, DeepSeek V4.1 Flash, GLM 5.3 Flash
- 🧾 **필요한 것:** GitHub, Google 또는 이메일 계정, 카드 불필요
- 📎 **출처:** [무료 조건](https://freepi.ai/cli) · [개인정보 처리방침](https://freepi.ai/privacy)

## 📚 출처

이 섹션에서 인용한 모든 공개 페이지이며, 직접 열어서 확인했습니다.

1. <https://docs.github.com/en/copilot/get-started/plans>
2. <https://junie.jetbrains.com/>
3. <https://junie.jetbrains.com/docs/junie-lite.html>
4. <https://antigravity.google/pricing>
5. <https://antigravity.google/docs>
6. <https://antigravity.google/download>
7. <https://code.visualstudio.com/docs/setup/copilot>
8. <https://junie.jetbrains.com/docs/junie-cli.html>
9. <https://junie.jetbrains.com/blog/junie-lite/>
10. <https://junie.jetbrains.com/docs/junie-local.html>
11. <https://blog.jetbrains.com/junie/2026/10/junie-local-rtx-spark/>
12. <https://kiro.dev/docs/getting-started/installation/>
13. <https://kiro.dev/>
14. <https://aws.amazon.com/blogs/devops/amazon-q-developer-end-of-support-announcement/>
15. <https://kilo.ai/docs/getting-started/using-kilo-for-free>
16. <https://docs.mistral.ai/vibe/code/cli/install-setup>
17. <https://help.mistral.ai/en/articles/455207-can-i-opt-out-of-my-input-or-output-data-being-used-for-training>
18. <https://docs.qoder.com/cli/installation>
19. <https://opencode.ai/console>
20. <https://opencode.ai/>
21. <https://opencode.ai/docs/console/models/>
22. <https://www.jetbrains.com/>
23. <https://www.jetbrains.com/legal/docs/terms/product_data_collection_faq/>
24. <https://www.jetbrains.com/help/ai-assistant/licensing-and-subscriptions.html>
25. <https://github.com/>
26. <https://github.blog/news-insights/company-news/updates-to-github-copilot-interaction-data-usage-policy/>
27. <https://antigravity.google/>
28. <https://www.google.com/>
29. <https://antigravity.google/docs/plans>
30. <https://antigravity.google/terms>
31. <https://kiro.dev/pricing/>
32. <https://kiro.dev/docs/privacy-and-security/data-protection/>
33. <https://cursor.com>
34. <https://spacexsi.com>
35. <https://docs.grok.com/build/agents-window/models-and-pricing>
36. <https://grok.com/pricing>
37. <https://spacexsi.com/legal/faq>
38. <https://openai.com/codex>
39. <https://openai.com>
40. <https://learn.chatgpt.com/docs/pricing>
41. <https://openai.com/policies/how-your-data-is-used-to-improve-model-performance/>
42. <https://docs.mistral.ai/vibe/code/cli>
43. <https://mistral.ai/>
44. <https://docs.mistral.ai/admin/billing-usage/subscriptions>
45. <https://mistral.ai/pricing>
46. <https://aider.chat>
47. <https://aider.chat/docs/llms.html>
48. <https://docs.qoder.com/account/pricing>
49. <https://qoder.com/download>
50. <https://qoder.com/privacy-policy>
51. <https://kilo.ai/>
52. <https://kilo.ai/pricing>
53. <https://kilo.ai/docs/code-with-ai/agents/auto-model>
54. <https://kilo.ai/docs/gateway/models-and-providers>
55. <https://devin.ai/desktop>
56. <https://cognition.ai>
57. <https://docs.devin.ai/admin/billing/chatgpt>
58. <https://devin.ai/pricing>
59. <https://docs.devin.ai/admin/security>
60. <https://github.com/CodebuffAI/freebuff/blob/main/WINDOWS.md>
61. <https://github.com/CodebuffAI/freebuff>
62. <https://freebuff.com/plans>
63. <https://freebuff.com/privacy-policy>
64. <https://freepi.ai/docs/models-and-limits>
65. <https://freepi.ai/pricing>
66. <https://freepi.ai/cli>
67. <https://freepi.ai/privacy>

---

[🏠 홈](../README.md) · [◀ 무료 채팅 앱](03-chat-apps.md) · [OpenCode 무료 모델 ▶](05-opencode.md)

<sub>최종 업데이트 1/2/27. 공개 출처만 사용합니다.</sub>
