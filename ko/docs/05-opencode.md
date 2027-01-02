[🏠 홈](../README.md) · [◀ 무료 코딩 에이전트와 IDE](04-coding-tools.md) · [무료 모델 API ▶](06-free-apis.md)

# <img src="../images/logos/opencode.png" width="28" height="28" alt=""> OpenCode 무료 모델

[OpenCode](https://opencode.ai/docs/)는 터미널용 코딩 에이전트(coding agent)입니다. 한정된 기간 동안 번갈아 바뀌는 모델 세트를 무료로 제공합니다. 이 페이지는 모델마다 두 가지 질문에 답합니다. **얼마나 쓸 수 있는가**, 그리고 **내 코드를 보관하거나 학습에 쓰는가**.

![OpenCode 무료 모델: 얼마나 무료인지와 내 데이터가 어떻게 되는지](../images/opencode_models.png)

> 📑 **이 페이지에서:** [⏱️ 얼마나 무료인가](#%EF%B8%8F-얼마나-무료인가) · [🔐 어떤 모델이 내 데이터를 보호하는가](#-어떤-모델이-내-데이터를-보호하는가) · [📋 모든 무료 모델](#-모든-무료-모델) · [▶️ 3단계로 시작하기](#%EF%B8%8F-3단계로-시작하기)

## ⏱️ 얼마나 무료인가

- **공개된 숫자가 없습니다.**
  - [OpenCode의 모델 목록](https://opencode.ai/docs/console/models/)에는 무료 모델의 일일 요청(requests per day)이나 일일 토큰(tokens per day) 한도가 나와 있지 않습니다.
  - 각 모델은 "for a limited time"(한정된 기간 동안)만 무료이며, 정해진 날짜 없이 제거되거나 유료로 바뀔 수 있습니다.
- **무료 채팅 모델은 OpenCode 안에서만 작동합니다.**
  - 다른 앱에서는 유료 모델이나 OpenCode Go를 사용하라고 [OpenCode는 안내합니다](https://opencode.ai/docs/console/models/).
- **실용 팁:** 무료 모델이 응답을 멈추거나 사라지면
  - `/models`를 입력하고
  - Free로 표시된 다른 모델을 고르세요.
- **"Free usage limit reached"(무료 사용 한도에 도달함)가 보이나요?** [OpenCode 무료 티어 도움말 스레드](https://github.com/anomalyco/opencode/issues/59387) 내용입니다.
  - 무료 메시지에는 일일 한도가 있습니다. 숫자는 공개 안 됨.
  - OpenCode v2로 업데이트하세요. 0.x와 1.x 버전은 더 이상 무료 모델을 지원하지 않습니다. `opencode --version`으로 확인하세요(데스크톱 앱: Settings → About(설정 → 정보)).
  - v1 데스크톱 앱의 업데이트 기능은 1.x에 머뭅니다. [설치 페이지](https://opencode.ai/docs/)에서 v2를 직접 내려받으세요.
  - npm으로 v1을 설치했나요? 먼저 `npm uninstall -g opencode-ai`로 삭제하세요.
  - Windows에서 Chocolatey와 Scoop은 v2를 지원하지 않습니다.

## 🔐 어떤 모델이 내 데이터를 보호하는가

```mermaid
flowchart LR
  P(["내 프롬프트와 코드"]) --> O["OpenCode Console<br/>주로 미국과 EU에서 호스팅"]
  O --> G["✅ 기본 정책<br/>보관 안 함, 학습 안 함"]
  O --> X["❌ 명시된 예외<br/>데이터가 보관되고<br/>모델 개선에 쓰일 수 있음"]
```

- ✅ **내 코드에 안전하게 사용 가능**
  - 모델 제공업체(provider)는 내 데이터를 학습에 쓰지 않으며, 대부분은 아무것도 보관하지 않습니다.
  - 예외: Muse Ember 1.1 Free는 [데이터를 30일간 보관합니다](https://opencode.ai/docs/console/models/).
  - SubQ Savant 1.4 Free는 [더 이상 OpenCode 목록에 없습니다](https://opencode.ai/docs/console/models/)(12/26/26 확인).
- ❌ **비공개로 지켜야 할 내용에는 쓰지 마세요**
  - OpenCode가 예외로 표시한 모델입니다.
  - 무료 기간 동안 내 프롬프트가 보관되어 모델 개선에 쓰일 수 있습니다.
  - Crux-Alpha Free는 [미국과 EU 밖에서 호스팅되며 미국에서는 사용할 수 없습니다](https://opencode.ai/docs/console/models/).
- ℹ️ **예외 목록에 없는 모델인가요?**
  - [OpenCode의 기본 정책](https://opencode.ai/docs/console/models/)이 적용됩니다: 보관 안 함, 학습 안 함.

## 📋 모든 무료 모델

**이 목록 (13개):**

- ✅ [DeepSeek V4.1 Flash 1214 Free](#deepseek-v41-flash-1214-free-): DeepSeek 제공
- ✅ [MiMo-V2.6-Flash Free](#mimo-v26-flash-free-): Xiaomi 제공
- ✅ [Hy4.1 flash Free](#hy41-flash-free-): Tencent 제공 (OpenCode 페이지에는 이름 없음)
- ✅ [SubQ Savant 1.4 Free](#subq-savant-14-free-): Subquadratic 제공 (OpenCode 페이지에는 이름 없음)
- ✅ [Muse Ember 1.1 Free](#muse-ember-11-free-): Meta 제공 (OpenCode 페이지에는 이름 없음)
- ✅ [Jev 1.13 Free](#jev-113-free-): TypeSafe AI 제공
- ❌ [Crux-Alpha Free](#crux-alpha-free-): 공개 안 됨 (OpenCode는 "stealth model"(스텔스 모델)이라고 부름)
- ❌ [Big Pickle](#big-pickle-): 공개 안 됨 (OpenCode는 "stealth model"(스텔스 모델)이라고 부르며, 제작사 페이지를 찾지 못함)
- ❌ [Tidepool Alpha Free](#tidepool-alpha-free-): 공개 안 됨 (OpenCode는 "stealth model"(스텔스 모델)이라고 부름)
- ❌ [Iceman Free](#iceman-free-): 공개 안 됨 (OpenCode는 "stealth model"(스텔스 모델)이라고 부름)
- ❌ [Flint 1.1 Free](#flint-11-free-): Recursive 제공 (OpenCode 페이지에는 이름 없음)
- ❌ [Nemotron 3.5 Lightning Free](#nemotron-35-lightning-free-): NVIDIA 제공
- ❌ [Nemotron 3.5 Super VL Free](#nemotron-35-super-vl-free-): NVIDIA 제공

### [DeepSeek V4.1 Flash 1214 Free](https://opencode.ai/docs/console/models/) ✅

<sub>제공: [DeepSeek](https://www.deepseek.com/)</sub>

- 🎁 **무료:** OpenCode에서 한정된 기간 동안 무료입니다. OpenCode가 공개한 숫자로 된 요청/토큰 한도는 없습니다.
  - 👍 이런 용도에 좋음: 코딩 및 장시간 에이전트/컴퓨터 사용(computer-use) 작업(병렬 도구 호출, 더 빠른 작업 완료), DeepSeek 자체 릴리스 노트 기준
  - 📏 컨텍스트: 무료 엔드포인트에서 200,000 토큰(최대 출력 32,000), OpenCode 모델 데이터베이스 기준
  - ⏳ 무료 종료 시점: 한정된 기간, 종료일 미공개
  - 🌍 지역: 명시 안 됨
- 🛡️ **개인정보 보호(privacy):** ✅ 정책상 무료 티어(free tier) 데이터는 학습에 쓰이지 않음
  - 데이터 보관: 보관 안 함(제공업체 정책)
- 📎 **출처:** [모델 목록 1](https://opencode.ai/docs/console/models/) · [모델 목록 2](https://api-docs.deepseek.com/news/news261214/) · [모델 목록 3](https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/deepseek-v4.1-flash-free.toml) · [개인정보 보호 출처](https://opencode.ai/docs/console/models/)

### [MiMo-V2.6-Flash Free](https://opencode.ai/docs/console/models/) ✅

<sub>제공: Xiaomi</sub>

- 🎁 **무료:** 팀이 피드백을 모으는 동안 OpenCode에서 한정된 기간 동안 제공됩니다. OpenCode 전용 숫자 한도는 공개되지 않았습니다.
  - 👍 이런 용도에 좋음: 전체 모달리티, 고지능, 저비용 추론 모델로, Xiaomi는 전문 워크플로우에서 고빈도 호출과 대규모 작업에 가장 균형 잡힌 모델이라고 설명
  - 📏 컨텍스트: 무료 엔드포인트에서 200,000 토큰(최대 출력 32,000), OpenCode 모델 데이터베이스 기준
  - ⏳ 무료 종료 시점: 한정된 기간, 종료일 미공개
  - 🌍 지역: 명시 안 됨
- 🛡️ **개인정보 보호:** ✅ 정책상 무료 티어 데이터는 학습에 쓰이지 않음
  - 데이터 보관: 보관 안 함(기본 Console 정책, 개인정보 보호 예외 목록에 없음)
- 📎 **출처:** [모델 목록 1](https://opencode.ai/docs/console/models/) · [모델 목록 2](https://mimo.mi.com/models/en-US/mimo-v2.6-flash) · [모델 목록 3](https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/mimo-v2.6-flash-free.toml) · [개인정보 보호 출처](https://opencode.ai/docs/console/models/)

### [Hy4.1 flash Free](https://opencode.ai/docs/console/models/) ✅

<sub>제공: [Tencent](https://huggingface.co/tencent/Hy4) (OpenCode 페이지에는 이름 없음)</sub>

- 🎁 **무료:** OpenCode에서 한정된 기간 동안 무료입니다. 공개된 숫자 한도는 없습니다.
  - 📏 컨텍스트: OpenCode의 공개 모델 목록과 Tencent 자체 Hy4.1 flash 모델 카드 기준 최대 1M 토큰
  - ⏳ 무료 종료 시점: 한정된 기간, 종료일 미공개
  - 🌍 지역: 명시 안 됨
- 🛡️ **개인정보 보호:** ✅ 정책상 무료 티어 데이터는 학습에 쓰이지 않음
  - 데이터 보관: 보관 안 함(제공업체 정책)
- 📎 **출처:** [모델 목록 1](https://opencode.ai/docs/console/models/) · [모델 목록 2](https://opencode.ai/inference/v1/models) · [모델 목록 3](https://huggingface.co/tencent/Hy4.1-flash) · [개인정보 보호 출처](https://opencode.ai/docs/console/models/)

### [SubQ Savant 1.4 Free](https://opencode.ai/docs/console/models/) ✅

<sub>제공: [Subquadratic](https://vercel.com/ai-gateway/models/subquadratic/subq-savant-1.4) (OpenCode 페이지에는 이름 없음)</sub>

- 🎁 **무료:** 무료 아님: 무료 제공이 종료되었습니다. OpenCode의 모델 페이지에 SubQ Savant 1.4 Free가 더 이상 없습니다(12/26/26 확인).
  - ⏳ 무료 종료 시점: 종료됨: 더 이상 OpenCode 목록에 없음(12/26/26 확인)
  - 🌍 지역: 명시 안 됨
- 🛡️ **개인정보 보호:** ✅ 정책상 무료 티어 데이터는 학습에 쓰이지 않음
  - 데이터 보관: 제공되던 동안: 학습에는 쓰이지 않았지만, 요청이 보관되었고 오남용 탐지를 위해 검토될 수 있었음(보관 기간 명시 안 됨)
- 📎 **출처:** [모델 목록 1](https://opencode.ai/docs/console/models/) · [모델 목록 2](https://github.com/anomalyco/opencode/pull/75344) · [개인정보 보호 출처](https://opencode.ai/docs/console/models/)

### [Muse Ember 1.1 Free](https://opencode.ai/docs/console/models/) ✅

<sub>제공: [Meta](https://vercel.com/ai-gateway/models/meta/muse-ember-1.1) (OpenCode 페이지에는 이름 없음)</sub>

- 🎁 **무료:** OpenCode에서 한정된 기간 동안 무료입니다. 특정 지역에서만 제공됩니다. 공개된 숫자 한도는 없습니다.
  - 👍 이런 용도에 좋음: 에이전트 작업, OpenCode 모델 데이터베이스 기준
  - 📏 컨텍스트: 1,048,576 토큰(무료 엔드포인트에서 최대 출력 270,000), OpenCode 모델 데이터베이스 기준
  - ⏳ 무료 종료 시점: 한정된 기간, 종료일 미공개
  - 🌍 지역: 특정 지역에서만 제공(지역명 미공개)
- 🛡️ **개인정보 보호:** ✅ 정책상 무료 티어 데이터는 학습에 쓰이지 않음
  - 데이터 보관: 30일
- 📎 **출처:** [모델 목록 1](https://opencode.ai/docs/console/models/) · [모델 목록 2](https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/muse-ember-1.1-free.toml) · [모델 목록 3](https://raw.githubusercontent.com/anomalyco/models.dev/dev/models/meta/muse-ember-1.1.toml) · [개인정보 보호 출처](https://opencode.ai/docs/console/models/)

### [Jev 1.13 Free](https://opencode.ai/docs/console/models/) ✅

<sub>제공: TypeSafe AI</sub>

- 🎁 **무료:** OpenCode에서 한정된 기간 동안 제공됩니다. 공개된 숫자 한도는 없습니다. 유료 Jev 1.13도 1M 입력 토큰당 $0.042로 등록되어 있으며, 출력은 Free로 표시됩니다.
  - 👍 이런 용도에 좋음: 텍스트 생성이 아니라 빠르고 구조화된 결정: 어떤 상태에 대해 답의 형식이 정해진 예/아니요, 객관식, 점수 질문에 답함. OpenCode 문서에 따르면 Console API 키로 System One 엔드포인트에서 호출됨
  - 📏 컨텍스트: 64,000 토큰(한 요청 안의 상태와 모든 질문 합산), OpenCode 모델 데이터베이스 기준
  - ⏳ 무료 종료 시점: 한정된 기간, 종료일 미공개
  - 🌍 지역: 명시 안 됨
- 🛡️ **개인정보 보호:** ✅ 정책상 무료 티어 데이터는 학습에 쓰이지 않음
  - 데이터 보관: 보관 안 함(기본 Console 정책, 개인정보 보호 예외 목록에 없음)
- 📎 **출처:** [모델 목록 1](https://opencode.ai/docs/console/models/) · [모델 목록 2](https://raw.githubusercontent.com/anomalyco/models.dev/dev/models/typesafe/jev-1.13.0.toml) · [개인정보 보호 출처](https://opencode.ai/docs/console/models/)

### Crux-Alpha Free ❌

<sub>제공: 공개 안 됨 (OpenCode는 "stealth model"(스텔스 모델)이라고 부름)</sub>

- 🎁 **무료:** OpenCode에서 한정된 기간 동안 무료입니다. 공개된 숫자 한도는 없습니다. 체험용으로만 사용하세요. 개인 정보나 기밀 데이터는 제출하지 마세요. 미국에서는 사용할 수 없습니다.
  - 👍 이런 용도에 좋음: 명시 안 됨(텍스트와 이미지를 입력받는 추론 모델)
  - 📏 컨텍스트: 1,048,576 토큰(최대 출력 131,072), OpenCode 모델 데이터베이스 기준
  - ⏳ 무료 종료 시점: 한정된 기간, 종료일 미공개
  - 🌍 지역: 미국에서는 사용 불가. 미국과 EU 밖에서 호스팅
- 🛡️ **개인정보 보호:** ❌ 무료 티어 데이터가 학습에 쓰일 수 있음
  - 데이터 보관: 무료 기간 동안 수집된 데이터가 보관되어 모델 개선에 쓰일 수 있음(기간 명시 안 됨)
- 📎 **출처:** [모델 목록 1](https://opencode.ai/docs/console/models/) · [모델 목록 2](https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/crux-alpha-free.toml) · [개인정보 보호 출처](https://opencode.ai/docs/console/models/)

### [Big Pickle](https://opencode.ai/docs/console/models/) ❌

<sub>제공: 공개 안 됨 (OpenCode는 "stealth model"(스텔스 모델)이라고 부르며, 제작사 페이지를 찾지 못함)</sub>

- 🎁 **무료:** OpenCode에서 한정된 기간 동안 무료입니다. 공개된 숫자로 된 요청/토큰 한도는 없습니다.
  - 📏 컨텍스트: 200,000 토큰(최대 출력 32,000), OpenCode 모델 데이터베이스 기준
  - ⏳ 무료 종료 시점: 한정된 기간, 종료일 미공개
  - 🌍 지역: 명시 안 됨
- 🛡️ **개인정보 보호:** ❌ 무료 티어 데이터가 학습에 쓰일 수 있음
  - 데이터 보관: 무료 기간 동안 수집된 데이터가 모델 개선에 쓰일 수 있음(기간 명시 안 됨)
- 📎 **출처:** [모델 목록 1](https://opencode.ai/docs/console/models/) · [모델 목록 2](https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/big-pickle.toml) · [개인정보 보호 출처](https://opencode.ai/docs/console/models/)

### [Tidepool Alpha Free](https://opencode.ai/docs/console/models/) ❌

<sub>제공: 공개 안 됨 (OpenCode는 "stealth model"(스텔스 모델)이라고 부름)</sub>

- 🎁 **무료:** OpenCode에서 한정된 기간 동안 무료입니다. 공개된 숫자 한도는 없습니다. OpenCode의 모델 페이지에는 아직 있지만 실시간 모델 목록에는 없으며(1/2/27 확인), OpenCode의 모델 데이터베이스는 지원 중단(deprecated)으로 표시합니다. /models에 보이지 않으면 다른 모델을 고르세요.
  - 📏 컨텍스트: 1,048,576 토큰(최대 출력 131,072), OpenCode 모델 데이터베이스 기준
  - ⏳ 무료 종료 시점: 한정된 기간, 종료일 미공개
  - 🌍 지역: 명시 안 됨
- 🛡️ **개인정보 보호:** ❌ 무료 티어 데이터가 학습에 쓰일 수 있음
  - 데이터 보관: 무료 기간 동안 수집된 데이터가 보관되어 모델 개선에 쓰임(기간 명시 안 됨)
- 📎 **출처:** [모델 목록 1](https://opencode.ai/docs/console/models/) · [모델 목록 2](https://opencode.ai/inference/v1/models) · [모델 목록 3](https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/tidepool-alpha-free.toml) · [개인정보 보호 출처](https://opencode.ai/docs/console/models/)

### [Iceman Free](https://opencode.ai/docs/console/models/) ❌

<sub>제공: 공개 안 됨 (OpenCode는 "stealth model"(스텔스 모델)이라고 부름)</sub>

- 🎁 **무료:** OpenCode에서 한정된 기간 동안 무료입니다. 공개된 숫자 한도는 없습니다.
  - 📏 컨텍스트: 262,144 토큰(최대 출력 131,072), OpenCode 모델 데이터베이스 기준
  - ⏳ 무료 종료 시점: 한정된 기간, 종료일 미공개
  - 🌍 지역: 명시 안 됨
- 🛡️ **개인정보 보호:** ❌ 무료 티어 데이터가 학습에 쓰일 수 있음
  - 데이터 보관: 무료 기간 동안 수집된 데이터가 보관되어 모델 개선에 쓰임(기간 명시 안 됨)
- 📎 **출처:** [모델 목록 1](https://opencode.ai/docs/console/models/) · [모델 목록 2](https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/iceman-free.toml) · [개인정보 보호 출처](https://opencode.ai/docs/console/models/)

### [Flint 1.1 Free](https://opencode.ai/docs/console/models/) ❌

<sub>제공: [Recursive](https://openrouter.ai/recursive/flint-v1.1:free) (OpenCode 페이지에는 이름 없음)</sub>

- 🎁 **무료:** OpenCode에서 한정된 기간 동안 무료입니다. 공개된 숫자 한도는 없습니다.
  - 👍 이런 용도에 좋음: 도구 호출(tool calling)을 사용하는 코딩, OpenCode 모델 데이터베이스 기준
  - 📏 컨텍스트: 262,144 토큰, OpenCode 모델 데이터베이스 기준
  - ⏳ 무료 종료 시점: 한정된 기간, 종료일 미공개
  - 🌍 지역: 명시 안 됨
- 🛡️ **개인정보 보호:** ❌ 무료 티어 데이터가 학습에 쓰일 수 있음
  - 데이터 보관: 30일, 무료 기간 동안 수집된 데이터가 모델 개선에 쓰일 수 있음
- 📎 **출처:** [모델 목록 1](https://opencode.ai/docs/console/models/) · [모델 목록 2](https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/flint-v1.1-free.toml) · [개인정보 보호 출처](https://opencode.ai/docs/console/models/)

### [Nemotron 3.5 Lightning Free](https://opencode.ai/docs/console/models/) ❌

<sub>제공: [NVIDIA](https://www.nvidia.com/)</sub>

- 🎁 **무료:** OpenCode에서 한정된 기간 동안 제공됩니다(NVIDIA 무료 엔드포인트, 체험용). OpenCode 전용 숫자 한도는 공개되지 않았습니다.
  - 👍 이런 용도에 좋음: 장시간 자율 에이전트, 서브 에이전트 작업용 배포, 에이전트형 워크플로우(코딩 언어도 지원), NVIDIA 자체 모델 카드 기준
  - 📏 컨텍스트: 최대 1M 토큰, nemotron-3.5-lightning-30b-a3b에 대한 NVIDIA 자체 모델 카드 기준
  - ⏳ 무료 종료 시점: 한정된 기간, 종료일 미공개
  - 🌍 지역: 명시 안 됨
- 🛡️ **개인정보 보호:** ❌ 무료 티어 데이터가 학습에 쓰일 수 있음
  - 데이터 보관: 체험용으로만 사용, 개인 정보나 기밀 데이터는 제출하지 말 것. 사용 내역은 보안 및 NVIDIA 제품 개선을 위해 기록되며, 개선 목적으로 기록된 세션 데이터는 내 신원이나 지속적 식별자와 연결되지 않음
- 📎 **출처:** [모델 목록 1](https://opencode.ai/docs/console/models/) · [모델 목록 2](https://build.nvidia.com/nvidia/nemotron-3.5-lightning-30b-a3b/modelcard) · [개인정보 보호 출처](https://opencode.ai/docs/console/models/)

### [Nemotron 3.5 Super VL Free](https://opencode.ai/docs/console/models/) ❌

<sub>제공: [NVIDIA](https://www.nvidia.com/)</sub>

- 🎁 **무료:** OpenCode에서 한정된 기간 동안 제공됩니다(NVIDIA 무료 엔드포인트, 체험용). OpenCode 전용 숫자 한도는 공개되지 않았습니다.
  - 👍 이런 용도에 좋음: 텍스트 에이전트. 현재 OpenCode에서는 텍스트 전용: 이미지 입력은 12/18/26부터 오류가 발생해 일시적으로 비활성화됨, OpenCode 모델 데이터베이스 기준(NVIDIA의 모델 카드는 비전-언어 모델로 설명)
  - 📏 컨텍스트: 최대 1M 토큰, nemotron-3.5-super-vl-120b-a12b에 대한 NVIDIA 자체 모델 카드 기준
  - ⏳ 무료 종료 시점: 한정된 기간, 종료일 미공개
  - 🌍 지역: 명시 안 됨
- 🛡️ **개인정보 보호:** ❌ 무료 티어 데이터가 학습에 쓰일 수 있음
  - 데이터 보관: 체험용으로만 사용, 개인 정보나 기밀 데이터는 제출하지 말 것. 사용 내역은 보안 및 NVIDIA 제품 개선을 위해 기록되며, 개선 목적으로 기록된 세션 데이터는 내 신원이나 지속적 식별자와 연결되지 않음
- 📎 **출처:** [모델 목록 1](https://opencode.ai/docs/console/models/) · [모델 목록 2](https://build.nvidia.com/nvidia/nemotron-3.5-super-vl-120b-a12b/modelcard) · [모델 목록 3](https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/nemotron-3.5-super-vl-free.toml) · [개인정보 보호 출처](https://opencode.ai/docs/console/models/)

## ▶️ 3단계로 시작하기

1. **설치**
   - macOS 및 Linux: `curl -fsSL https://opencode.ai/v2/install | bash`
   - Windows (PowerShell): `winget install --id Anomaly.OpenCode --exact` ([설치 페이지](https://opencode.ai/docs/))
     - WinGet은 최신 버전보다 늦을 수 있습니다. Node.js가 있다면 대신 `npm install -g @opencode/cli`를 사용해도 됩니다.
     - 위의 `curl` 명령은 PowerShell이나 Command Prompt(명령 프롬프트)에서는 작동하지 않지만, Git Bash에서는 실행됩니다.
   - 터미널보다 창 화면이 좋나요? [설치 페이지](https://opencode.ai/docs/)에 macOS, Windows, Linux용 데스크톱 앱이 있습니다.
   - 다른 설치 방법: [OpenCode README](https://github.com/anomalyco/opencode)
2. 프로젝트 폴더에서 `opencode`를 **실행**하세요.
   - 무료 채팅 모델은 [계정이 필요 없습니다](https://opencode.ai/).
   - 회사나 팀에서 쓰나요? 로그인 없이 쓰는 이 무료 티어는 [정책으로 차단될 수 있습니다](https://opencode.ai/docs/policies/).
3. **모델 고르기:** `/models`를 입력하고 Free로 표시된 ✅ 모델을 선택하세요([모델 목록](https://opencode.ai/docs/console/models/)).

- 💳 **이미 Copilot이나 다른 제공업체 요금을 내고 있나요?**
  - 같은 `/models` 목록에서 연결하세요. [유료 도구와 함께 쓰기](09-with-paid-tools.md)를 참고하세요.

## 📚 출처

이 섹션에서 인용한 모든 공개 페이지이며, 직접 열어서 확인했습니다.

1. <https://opencode.ai/docs/>
2. <https://opencode.ai/docs/console/models/>
3. <https://github.com/anomalyco/opencode/issues/59387>
4. <https://www.deepseek.com/>
5. <https://api-docs.deepseek.com/news/news261214/>
6. <https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/deepseek-v4.1-flash-free.toml>
7. <https://mimo.mi.com/models/en-US/mimo-v2.6-flash>
8. <https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/mimo-v2.6-flash-free.toml>
9. <https://huggingface.co/tencent/Hy4>
10. <https://opencode.ai/inference/v1/models>
11. <https://huggingface.co/tencent/Hy4.1-flash>
12. <https://vercel.com/ai-gateway/models/subquadratic/subq-savant-1.4>
13. <https://github.com/anomalyco/opencode/pull/75344>
14. <https://vercel.com/ai-gateway/models/meta/muse-ember-1.1>
15. <https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/muse-ember-1.1-free.toml>
16. <https://raw.githubusercontent.com/anomalyco/models.dev/dev/models/meta/muse-ember-1.1.toml>
17. <https://raw.githubusercontent.com/anomalyco/models.dev/dev/models/typesafe/jev-1.13.0.toml>
18. <https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/crux-alpha-free.toml>
19. <https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/big-pickle.toml>
20. <https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/tidepool-alpha-free.toml>
21. <https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/iceman-free.toml>
22. <https://openrouter.ai/recursive/flint-v1.1:free>
23. <https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/flint-v1.1-free.toml>
24. <https://www.nvidia.com/>
25. <https://build.nvidia.com/nvidia/nemotron-3.5-lightning-30b-a3b/modelcard>
26. <https://build.nvidia.com/nvidia/nemotron-3.5-super-vl-120b-a12b/modelcard>
27. <https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/nemotron-3.5-super-vl-free.toml>
28. <https://github.com/anomalyco/opencode>
29. <https://opencode.ai/>
30. <https://opencode.ai/docs/policies/>

---

[🏠 홈](../README.md) · [◀ 무료 코딩 에이전트와 IDE](04-coding-tools.md) · [무료 모델 API ▶](06-free-apis.md)

<sub>최종 업데이트 1/2/27. 공개 출처만 사용합니다.</sub>
