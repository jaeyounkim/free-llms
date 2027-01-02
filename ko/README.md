# 🆓 Free LLM Models

🌐 [English](../README.md) · **한국어** · [简体中文](../zh/README.md)
















**지금 무료로 AI 모델을 쓰는 모든 방법: 클라우드에서 무료 플랜으로 쓰거나, 내 컴퓨터에서 오픈 웨이트(open-weight) 모델로 직접 실행합니다. 얼마나 받을 수 있는지, 얼마나 좋은지, 내 데이터가 안전하게 보호되는지 정리했습니다.**

<p>
<img src="images/logos/opencode.png" width="36" height="36" alt="OpenCode">
<img src="images/logos/github.png" width="36" height="36" alt="GitHub Copilot">
<img src="images/logos/google.png" width="36" height="36" alt="Google">
<img src="images/logos/openrouter.png" width="36" height="36" alt="OpenRouter">
<img src="images/logos/groq.png" width="36" height="36" alt="Groq">
<img src="images/logos/cloudflare.png" width="36" height="36" alt="Cloudflare">
<img src="images/logos/ollama.png" width="36" height="36" alt="Ollama">
</p>

공개된 출처만 사용합니다: 모든 카드는 출처가 된 공식 페이지로 연결됩니다. 자주 바뀌는 섹션은 매일, 나머지는 일주일에 한 번 다시 확인합니다. **최종 업데이트 1/2/27 1:36 AM PT.** 무엇이 바뀌었는지 보기: [CHANGELOG](CHANGELOG.md).

## 🧭 무료 모델을 쓰는 두 가지 방법

```mermaid
flowchart TD
  A{"데이터가 내 컴퓨터<br/>밖으로 나가도 되나요?"} -->|"예"| B{"무엇이 필요한가요?"}
  A -->|"아니요, 기밀입니다"| L{"어떤 컴퓨터인가요?"}
  B -->|채팅| D["💬 Duck.ai ✅<br/>Gemini 앱 🟡"]
  B -->|코딩| C["🧑‍💻 OpenCode, Copilot Free,<br/>Junie Lite, Antigravity"]
  B -->|"스크립트용 API"| E["🔌 Groq ✅<br/>Google AI Studio ❌<br/>OpenRouter (표시는 모델마다 다름)"]
  L -->|"NVIDIA GPU"| N["🟩 NVIDIA 가이드"]
  L -->|"AMD GPU 또는 Ryzen AI"| M["🟥 AMD 가이드"]
  L -->|"Mac"| P["🍎 Mac 가이드"]
```

- ☁️ **클라우드:** 설치할 건 없지만, 내 프롬프트가 제공업체로 전달됩니다. 먼저 개인정보 보호 표시를 확인하세요.
- 💻 **내 컴퓨터:** 완전히 비공개(🔒)이고 사용량 제한도 없지만, 충분한 메모리가 필요합니다.

## 👉 이런 걸 하고 싶어요...

- 🚀 **5분 안에 뭔가 해보고 싶어요**
  - [빠른 시작](docs/01-quick-start.md): 5가지 경로, 각 2~4단계
- 💬 **비공개로 채팅하고 싶어요**
  - **[Duck.ai](https://duckduckgo.com/duckduckgo-help-pages/duckai/ai-chat-privacy)** ✅: [채팅 앱](docs/03-chat-apps.md) 참고
- 🧑‍💻 **무료로 코딩하고 싶어요**
  - 터미널에서: [OpenCode](docs/05-opencode.md), 그리고 어떤 모델이 내 데이터를 보관하는지
  - VS Code나 JetBrains에서: **[Copilot Free](https://docs.github.com/en/copilot/get-started/plans)** 🟡: [코딩 도구](docs/04-coding-tools.md) 참고
  - JetBrains IDE나 터미널에서: **[Junie Lite](https://junie.jetbrains.com/)** ✅: 비상업용 IDE 라이선스에서는 [데이터 공유가 기본으로 켜져 있으며](https://www.jetbrains.com/legal/docs/terms/product_data_collection/), [직접 끄기](docs/17-privacy-settings.md) 전까지 유지됩니다
    - 종료일 불분명: 1/1/27에도 [홈페이지](https://junie.jetbrains.com/)에는 이 혜택이 12/31/26까지 유효하다고 나와 있었습니다. [문서](https://junie.jetbrains.com/docs/junie-lite.html)에는 무료 티어가 만료되지 않는다고 되어 있습니다. 믿고 쓰기 전에 지금도 쓸 수 있는지 확인하세요.
- 🔌 **내 데이터로 학습하지 않는 API를 호출하고 싶어요**
  - **[Groq](https://console.groq.com/docs/quickstart)** ✅ 외: [비공개 무료 모델](docs/07-private-models.md) 참고
- 🧪 **내 스크립트에 쓸 무료 API 키를 받고 싶어요**
  - [무료 모델 API](docs/06-free-apis.md): 표시를 먼저 확인하세요. 일부(예: Google AI Studio ❌)는 내 데이터를 학습에 사용할 수 있습니다
- 🔒 **모든 걸 내 컴퓨터에만 두고 싶어요**
  - [내 컴퓨터에서 실행](docs/10-run-locally.md)부터 시작하세요: 어떤 컴퓨터, 어떤 앱, 어떤 모델
  - 내 하드웨어에 맞는 단계별 안내: [NVIDIA](docs/11-local-nvidia.md), [AMD](docs/12-local-amd.md), [Mac](docs/13-local-mac.md)
  - 그다음 [내 도구 연결하기](docs/14-local-tools.md) (OpenCode, VS Code, 채팅 UI)로 로컬 모델과 연결하세요
- 📖 **"토큰(token)"이나 "요청 한도(rate limit)" 같은 용어를 이해하고 싶어요**
  - [용어집](docs/02-glossary.md)

## 🛡️ 개인정보 보호 표시

![개인정보 보호 표시와 각 표시를 가진 서비스 수](images/privacy_marks.png)

- 🔒 **내 컴퓨터에서 실행:** 아무것도 전송되지 않습니다
- ✅ **학습 안 함:** 무료 티어 데이터를 학습에 사용하지 않는다고 정책에 명시되어 있습니다
- 🟡 **옵트아웃(끌 수 있음):** 직접 끄지 않으면 학습에 사용됩니다 ([끄는 방법](docs/17-privacy-settings.md))
- ❌ **학습에 사용:** 무료 티어 데이터가 학습에 사용될 수 있습니다
- ❔ **명시 안 됨:** "사용될 수 있다"고 간주하세요
- 더 알아보기: [표시가 의미하는 것](docs/16-privacy.md)

![가장 강력한 무료 모델. 색은 각 모델을 무료로 쓰면서 개인정보를 가장 잘 지키는 방법을 나타냅니다](images/top_free_models.png)

## 📚 목차

5개 부분, 20개의 짧은 페이지로 구성했습니다: 시작하기, 클라우드, 내 컴퓨터, 개인정보 보호, 비교와 확인.

### 🚀 시작하기

- **[🚀 빠른 시작: 5분 안에 무료 모델 사용하기](docs/01-quick-start.md)**
  - 하고 싶은 일에 맞는 경로를 고르세요
- **[📖 용어집: 이 페이지들에 나오는 단어를 쉬운 말로](docs/02-glossary.md)**
  - AI 도구가 처음이신가요? 각 용어마다 한 줄 설명, 무료 모델에서 왜 중요한지, 출처가 된 공식 페이지를 담았습니다

### ☁️ 클라우드의 무료 AI

- **[💬 무료 채팅 앱](docs/03-chat-apps.md)**
  - 브라우저나 폰 앱에서 무료 플랜으로 채팅하세요
- **[🧑‍💻 무료 코딩 에이전트와 IDE](docs/04-coding-tools.md)**
  - 지금 무료로 쓸 수 있는 코딩 어시스턴트: 터미널 에이전트, IDE 확장, 완전한 AI 에디터
- **[<img src="images/logos/opencode.png" width="28" height="28" alt=""> OpenCode 무료 모델](docs/05-opencode.md)**
  - OpenCode는 터미널용 코딩 에이전트입니다
- **[🔌 무료 모델 API](docs/06-free-apis.md)**
  - 내 스크립트나 앱에서 모델을 무료로 호출하세요
- **[🔐 비공개 무료 모델: 무료이고 내 데이터로 학습하지 않음](docs/07-private-models.md)**
  - 프롬프트와 출력을 학습에 사용하지 않는다고 제공업체 정책에 명시된 모든 무료 클라우드 모델을, 제공업체별로 묶고 정확히 얼마나 무료인지와 함께 정리했습니다 (✅)
- **[🔀 라우터로 쓰는 무료 모델](docs/08-routers.md)**
  - 라우터 하나로 여러 제공업체의 여러 모델을 키 하나로 쓸 수 있습니다
- **[💳 Claude Code, Codex, Copilot과 함께 무료 모델 쓰기](docs/09-with-paid-tools.md)**
  - 이미 Claude, ChatGPT, Copilot 유료 요금제를 쓰고 계신가요? 어려운 추론 작업은 유료 모델에 맡기고, 일상적인 작업이나 기밀 작업은 무료 모델로 보낼 수 있습니다

### 💻 내 컴퓨터에서 모델 실행하기

- **[🔒 내 컴퓨터에서 모델 실행하기](docs/10-run-locally.md)**
  - 완전히 비공개인 유일한 방법: 오픈 웨이트 모델을 내려받아 직접 실행합니다
- **[🟩 NVIDIA GPU에서 모델 실행하기 (Windows, Linux, DGX Spark)](docs/11-local-nvidia.md)**
  - 내 NVIDIA GPU에서 무료 오픈 웨이트 LLM을 Windows 11이나 Linux(Ubuntu 24.04)에서 Ollama, LM Studio, llama.cpp, vLLM으로 실행하는 방법과, NVIDIA DGX Spark(GB10)까지 다룹니다
- **[🟥 AMD(Radeon, Ryzen AI)에서 모델 실행하기](docs/12-local-amd.md)**
  - Radeon 데스크톱 GPU, 통합 메모리를 쓰는 Ryzen AI Max+(Strix Halo) 미니 PC와 노트북, Ryzen AI 300 노트북을 다룹니다
- **[🍎 Mac(Apple 실리콘)에서 모델 실행하기](docs/13-local-mac.md)**
  - 클라우드 계정도, 토큰당 요금도 없이 내 Mac에서 오픈 웨이트 언어 모델을 실행하는 초보자용 가이드입니다
- **[🧰 내 도구에서 로컬 모델 사용하기](docs/14-local-tools.md)**
  - Ollama, LM Studio, llama.cpp, vLLM으로 모델을 내 컴퓨터에서 실행한 다음, 코딩 도구(OpenCode, Continue, Aider, Claude Code)나 채팅 UI(Open WebUI)가 그 모델을 보도록 연결하세요
- **[📊 AMD와 NVIDIA 미니 워크스테이션에서 Qwen4-35B-A3B 실행하기](docs/15-qwen4-on-pcs.md)**
  - 128GB 미니 워크스테이션 두 종류, NVIDIA GB10 박스(DGX Spark, RTX Spark, ASUS Ascent GX10 같은 파트너 제품)와 AMD Ryzen AI Max+ 395 미니 PC에서 Qwen4-35B-A3B 모델을 실행한 결과를 공개된 수치와 직접 측정한 수치와 함께 정리했습니다

### 🔒 내 데이터를 안전하게 지키기

- **[🛡️ 개인정보 보호: 내 데이터를 믿고 맡길 수 있을까요?](docs/16-privacy.md)**
  - 이 목록의 모든 항목은 제공업체가 공개한 무료 티어 정책을 바탕으로 표시 하나를 달고 있습니다
- **[🔧 개인정보 보호 설정: 학습 끄는 법](docs/17-privacy-settings.md)**
  - 무료 서비스가 내 대화를 학습에 쓰지 못하게 막는 단계별 메뉴, 그리고 이미 학습하지 않는 서비스를 위한 추가 설정

### 🏆 비교하고 확인하기

- **[🏆 무료 모델은 얼마나 좋을까?](docs/18-rankings.md)**
  - 무료 모델 중 점수가 공개된 모델의 리더보드 점수
- **[🚫 확인 결과 무료가 아님](docs/19-not-free.md)**
  - 사람들이 흔히 무료라고 기대하지만 1/2/27 기준 확인 결과 무료가 아닌 서비스들
- **[🧪 이 목록은 어떻게 만들어지나요](docs/20-how-we-check.md)**
  - 모든 사실은 로그인이나 결제 없이 누구나 읽을 수 있는 공개 페이지에서 가져왔습니다
