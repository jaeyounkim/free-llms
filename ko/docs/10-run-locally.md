[🏠 홈](../README.md) · [◀ Claude Code, Codex, Copilot과 함께 무료 모델 쓰기](09-with-paid-tools.md) · [NVIDIA GPU에서 모델 실행하기 (Windows, Linux, DGX Spark) ▶](11-local-nvidia.md)

# 🔒 내 컴퓨터에서 모델 실행하기

완전히 비공개인 유일한 방법입니다. [오픈 웨이트(open-weight)](02-glossary.md#오픈-웨이트open-weights) 모델을 내려받아 직접 실행하는 것입니다. 아무것도 어디로도 전송되지 않고, 내 하드웨어 한계 말고는 사용량 제한도 없습니다.

![내려받아 로컬에서 실행할 수 있는 오픈 웨이트 모델, 제작사와 파라미터 크기별 정리](../images/local_models.png)

```mermaid
flowchart LR
  D["한 번만 내려받기<br/>(Ollama 또는 LM Studio)"] --> M["모델이 내 컴퓨터에서<br/>실행됨"] --> Y(["답변은 내 컴퓨터에만<br/>남음 🔒"])
```

> 📑 **이 페이지에서:** [▶️ 2단계로 시작하기](#%EF%B8%8F-2단계로-시작하기) · [🖥️ 내 컴퓨터별 단계별 안내](#%EF%B8%8F-내-컴퓨터별-단계별-안내) · [📋 실행해 볼 만한 오픈 웨이트 모델](#-실행해-볼-만한-오픈-웨이트-모델)

## ▶️ 2단계로 시작하기

- <img src="../images/logos/ollama.png" width="20" height="20" alt=""> **Ollama** ([README](https://github.com/ollama/ollama))
  1. 설치합니다.
     - macOS: [ollama.com/download](https://ollama.com/download)에서 앱을 설치해 여세요. 또는 `brew install ollama`를 실행한 뒤 `ollama serve`를 실행해 그대로 두고, 2단계는 두 번째 터미널 탭에서 진행하세요.
     - Linux: `curl -fsSL https://ollama.com/install.sh | sh`.
     - Windows(PowerShell): `irm https://ollama.com/install.ps1 | iex`.
  2. 모델을 실행합니다: `ollama run gpt-oss:20b`, `ollama run gemma4`, 또는 `ollama run qwen3.8`.
     - 각 모델의 [라이브러리 페이지](https://ollama.com/library)에서 내 메모리에 맞는 크기를 고릅니다.
     - 채팅을 끝내려면 `/bye`를 입력합니다([빠른 시작](https://docs.ollama.com/quickstart)).
  - Ollama를 내 컴퓨터 안에서만 쓰고 싶으신가요? 클라우드 기능을 끈 뒤 Ollama를 다시 시작하세요. 대신 클라우드 모델과 웹 검색은 쓸 수 없습니다([Ollama FAQ](https://docs.ollama.com/faq)).
    - macOS 앱: `launchctl setenv OLLAMA_NO_CLOUD 1`을 실행합니다.
    - Linux 서비스: `systemctl edit ollama.service`를 실행하고, `[Service]` 아래에 `Environment="OLLAMA_NO_CLOUD=1"`을 추가한 뒤, `systemctl daemon-reload`와 `systemctl restart ollama`를 실행합니다.
    - Windows: 작업 표시줄에서 Ollama를 종료하고, 설정(Windows 11) 또는 제어판(Windows 10)에서 "environment variables"(환경 변수)를 검색해, 내 계정에 `OLLAMA_NO_CLOUD`를 값 `1`로 추가한 다음, Ollama를 다시 시작합니다.

- <img src="../images/logos/lm-studio.png" width="20" height="20" alt=""> **LM Studio** ([문서](https://lmstudio.ai/docs/app/basics/download-model))
  1. [lmstudio.ai](https://lmstudio.ai/download)에서 LM Studio를 내려받습니다.
  2. **Discover**를 열고(macOS는 ⌘ + 2, Windows와 Linux는 Ctrl + 2, [문서](https://lmstudio.ai/docs/app/basics/download-model)), Gemma나 Qwen 같은 모델을 검색한 뒤, 4비트 이상 버전을 내려받아 불러옵니다.
     - "4비트"는 모델 파일을 더 작게 압축했다는 뜻이며, 품질은 다소 떨어집니다.
  - 선택 사항: $0 Free 플랜에는 Bionic이라는 [별도 에이전트 앱](https://lmstudio.ai/docs/bionic)도 포함되어 있어, 로컬 모델(llama.cpp와 MLX)을 실행하고 제한적인 웹 검색도 할 수 있습니다([LM Studio 가격 정책](https://lmstudio.ai/pricing)).
    - Bionic은 Hugging Face의 에이전틱 하니스(agentic harness) 평가에서 성능 공동 1위(전체 2위)를 차지했고, 공동 1위 여섯 개 중 시도당 평균 비용이 가장 낮았습니다([LM Studio 블로그, 12/18/26](https://lmstudio.ai/blog/bionic-harness-leaderboard)).
    - [iOS용 Bionic](https://lmstudio.ai/blog/bionic-ios)(12/22/26)은 아이폰과 아이패드용 무료 다운로드([App Store](https://apps.apple.com/us/app/bionic-by-lm-studio/id6819310922))로, 내 컴퓨터의 Bionic과 짝을 이뤄 원격 에이전트를 실행합니다.

- **어느 정도 사양이 필요할까요?**
  - gpt-oss-20b는 메모리 16GB 안에서 실행됩니다.
  - gpt-oss-120b는 80GB GPU 하나로 실행됩니다([Ollama의 gpt-oss](https://ollama.com/library/gpt-oss)).

- **"결정 모델(decision model)"이란?** 아래 모델 중 일부는 채팅을 하지 않습니다. 텍스트와 함께 예/아니요 또는 객관식 질문을 주면, 답변마다 확률을 알려 줍니다([Ollama의 예시](https://ollama.com/library/pplx-decider-flash)).

## 🖥️ 내 컴퓨터별 단계별 안내

| 내 컴퓨터 | 안내 |
|---|---|
| NVIDIA GPU가 있는 Windows 또는 Linux PC, 또는 DGX Spark | [NVIDIA 안내](11-local-nvidia.md): 드라이버, 설치, GPU 설정 |
| Radeon GPU, Ryzen AI Max+ 또는 Ryzen AI 노트북 | [AMD 안내](12-local-amd.md): 드라이버 또는 ROCm, 설치, 메모리 설정 |
| Apple 실리콘(M1 이상)을 탑재한 Mac | [Mac 안내](13-local-mac.md): 설치, 메모리 제한, 엔진 |

- 모델이 실행된 후: [내 도구를 연결합니다](14-local-tools.md)(OpenCode, VS Code, 채팅 UI 등).
- 모델 하나를 깊이 있게 다룬 글: [AMD와 NVIDIA 미니 워크스테이션에서 Qwen4-35B-A3B 실행하기](15-qwen4-on-pcs.md), 128GB 미니 두 대의 속도 비교.

## 📋 실행해 볼 만한 오픈 웨이트 모델

**이 목록 (68개):**

- 🔒 [Qwen4-35B-A3B](#qwen4-35b-a3b): Qwen(Alibaba)
- 🔒 [Qwen3.8-2.4T-A95B](#qwen38-24t-a95b): Qwen(Alibaba)
- 🔒 [Qwen3.8-27B](#qwen38-27b): Qwen(Alibaba)
- 🔒 [Gemma 4 12B-it](#-gemma-4-12b-it): Google(Gemma)
- 🔒 [Gemma 4 31B-it](#-gemma-4-31b-it): Google(Gemma)
- 🔒 [Gemma 4 26B-A4B-it](#-gemma-4-26b-a4b-it): Google(Gemma)
- 🔒 [Llama 4 Maverick 17B-128E-Instruct](#-llama-4-maverick-17b-128e-instruct): Meta(Llama)
- 🔒 [Llama 4 Scout 17B-16E-Instruct](#-llama-4-scout-17b-16e-instruct): Meta(Llama)
- 🔒 [Mistral Large 4 1T-A52B](#-mistral-large-4-1t-a52b): Mistral AI
- 🔒 [Mistral Medium 3.5 128B](#-mistral-medium-35-128b): Mistral AI
- 🔒 [Mistral Small 4 119B-2603](#-mistral-small-4-119b-2603): Mistral AI
- 🔒 [DeepSeek-V4.1-Flash-1214](#-deepseek-v41-flash-1214): DeepSeek
- 🔒 [DeepSeek-V4-Pro-0813](#-deepseek-v4-pro-0813): DeepSeek
- 🔒 [GLM-5.4](#-glm-54): Z.ai(GLM)
- 🔒 [GLM-5.3](#-glm-53): Z.ai(GLM)
- 🔒 [GLM-5.3-Flash](#-glm-53-flash): Z.ai(GLM)
- 🔒 [gpt-oss-120b](#-gpt-oss-120b): OpenAI(gpt-oss)
- 🔒 [gpt-oss-20b](#-gpt-oss-20b): OpenAI(gpt-oss)
- 🔒 [Nemotron 3.5 Bolt E2B](#-nemotron-35-bolt-e2b): NVIDIA(Nemotron)
- 🔒 [Nemotron 3.5 Bolt 74B-A9B](#-nemotron-35-bolt-74b-a9b): NVIDIA(Nemotron)
- 🔒 [Nemotron 3.5 Bolt E4B](#-nemotron-35-bolt-e4b): NVIDIA(Nemotron)
- 🔒 [Aion 1.0 Instruct 2.3B](#-aion-10-instruct-23b): Microsoft(Phi/Aion)
- 🔒 [Phi-4-mini-instruct](#-phi-4-mini-instruct): Microsoft(Phi/Aion)
- 🔒 [Kimi K3.1 Pro](#-kimi-k31-pro): Moonshot AI
- 🔒 [MiniMax M3.1 Flash](#minimax-m31-flash): MiniMax AI
- 🔒 [MiMo V2.6 Pro MOPD](#mimo-v26-pro-mopd): Xiaomi(MiMo)
- 🔒 [MiMo V2.6 Flash MOPD](#mimo-v26-flash-mopd): Xiaomi(MiMo)
- 🔒 [LFM3-1.7B](#lfm3-17b): Liquid AI
- 🔒 [LFM2.5-24B-A2B](#lfm25-24b-a2b): Liquid AI
- 🔒 [Granite 4.2 30B](#granite-42-30b): IBM(Granite)
- 🔒 [Granite 4.2 8B](#granite-42-8b): IBM(Granite)
- 🔒 [Granite 4.2 3B](#granite-42-3b): IBM(Granite)
- 🔒 [Olmo 3.1 32B Instruct](#olmo-31-32b-instruct): Allen Institute for AI(OLMo)
- 🔒 [Olmo 3-7B Instruct](#olmo-3-7b-instruct): Allen Institute for AI(OLMo)
- 🔒 [Olmo 3.1 32B Think](#olmo-31-32b-think): Allen Institute for AI(OLMo)
- 🔒 [Nemotron 3 Ultra 550B-A55B](#-nemotron-3-ultra-550b-a55b): NVIDIA(Nemotron)
- 🔒 [Amazon Ergo](#-amazon-ergo): Amazon(FMR)
- 🔒 [Hy4](#hy4): Tencent(Hy)
- 🔒 [Inkling 2 Mini](#inkling-2-mini): Thinking Machines Lab
- 🔒 [Molmo3-8B](#molmo3-8b): Allen Institute for AI(Ai2)
- 🔒 [Clover 2](#clover-2): Kitani AI
- 🔒 [SenseNova-Loop-9B](#sensenova-loop-9b): SenseNova(SenseTime)
- 🔒 [Ternary Bonsai 2.5 27B](#ternary-bonsai-25-27b): PrismML
- 🔒 [Unlimited SVG](#unlimited-svg): Baidu
- 🔒 [Mistral 5 Nano](#-mistral-5-nano): Mistral AI
- 🔒 [Mistral 5 Flash](#-mistral-5-flash): Mistral AI
- 🔒 [Muse Glimmer 1.5](#-muse-glimmer-15): Meta(Muse)
- 🔒 [MolmoWeb2](#molmoweb2): Allen Institute for AI(Ai2)
- 🔒 [Nemotron 3.5 Decision](#-nemotron-35-decision): NVIDIA(Nemotron)
- 🔒 [Clef 2](#-clef-2): Cloudflare(Clef)
- 🔒 [d3.1-nano](#d31-nano): Semantic Router Labs
- 🔒 [Laguna XS 2.1](#laguna-xs-21): Poolside
- 🔒 [Nemotron-Labs Cascade-3-30B-A3B](#-nemotron-labs-cascade-3-30b-a3b): NVIDIA(Nemotron)
- 🔒 [Loyal 6GB](#loyal-6gb): Loyal AI
- 🔒 [Flint 1.1](#flint-11): Recursive
- 🔒 [Ripple-65B Preview](#ripple-65b-preview): Ricursive Intelligence
- 🔒 [Inkling 2 Small](#inkling-2-small): Thinking Machines Lab
- 🔒 [MedGemma 2](#-medgemma-2): Google(Gemma)
- 🔒 [pplx-decider](#-pplx-decider): Perplexity
- 🔒 [pplx-decider-flash](#-pplx-decider-flash): Perplexity
- 🔒 [AutoTrust Jev](#autotrust-jev): AutoTrust
- 🔒 [Hy4.1 flash](#hy41-flash): Tencent(Hy)
- 🔒 [Agent-Venus-35BA3B](#agent-venus-35ba3b): Ant Group(inclusionAI)
- 🔒 [Agent-Venus-125BA6B](#agent-venus-125ba6b): Ant Group(inclusionAI)
- 🔒 [INTELLECT-4](#intellect-4): Prime Intellect
- 🔒 [Beam 1.0](#beam-10): Reflection
- 🔒 [Nemotron-Labs Dory2.0-4B](#-nemotron-labs-dory20-4b): NVIDIA(Nemotron)
- 🔒 [Neutrino-2](#neutrino-2): Fermion Research

### [Qwen4-35B-A3B](https://huggingface.co/Qwen/Qwen4-35B-A3B)

<sub>제작사: [Qwen(Alibaba)](https://qwen.ai/)</sub>

- 🎁 **무료:** 오픈 웨이트(open weights)
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0, 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:**
  - 크기: 총 35B, 활성 3B(MoE), 추가로 n-gram 임베딩 20B와 MTP 2B
  - 네이티브 컨텍스트(context) 1,048,576 토큰
  - 공식 모델 카드 기준: DeepSWE 61.8(58.7에서 상승), HealthBench 47.4(34.8에서 상승), 공식 비교 차트 12개 중 6개에서 1위, [Jaevis Buildlog의 12/4/26 영상](https://www.youtube.com/watch?v=nHqY_HgkicU)에서 다룸(Jaevis Buildlog, 12/4/26)
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/Qwen/Qwen4-35B-A3B)

### [Qwen3.8-2.4T-A95B](https://huggingface.co/Qwen/Qwen3.8-2.4T-A95B)

<sub>제작사: [Qwen(Alibaba)](https://qwen.ai/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Qwen3.8-Max License(커스텀, MIT 스타일), 상업적 이용 허용하지만 12개월 매출이 US$50M을 넘는 Model-as-a-Service 또는 AI 코딩/오피스 어시스턴트 사업은 Qwen으로부터 별도 라이선스가 필요하고, 100M MAU 또는 월 매출 US$20M을 넘는 제품은 모델 이름을 표시해야 함
- 💻 **필요 사양:**
  - 크기: 총 2.4T, 활성 95B(MoE)
  - 네이티브 컨텍스트 262,144 토큰, 1,010,000까지 확장 가능
  - 소비자용 하드웨어를 훨씬 뛰어넘는 VRAM 필요
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/Qwen/Qwen3.8-2.4T-A95B)

### [Qwen3.8-27B](https://huggingface.co/Qwen/Qwen3.8-27B)

<sub>제작사: [Qwen(Alibaba)](https://qwen.ai/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0, 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:** 크기: 총 27B(밀집형, dense); 네이티브 컨텍스트 262,144 토큰, 1,000,000까지 확장 가능
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/Qwen/Qwen3.8-27B)

### <img src="../images/logos/google.png" width="20" height="20" alt=""> [Gemma 4 12B-it](https://huggingface.co/google/gemma-4-12B-it)

<sub>제작사: [Google(Gemma)](https://deepmind.google/models/gemma/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0(Google의 Gemma 4 라이선스 페이지가 Apache License 2.0임), 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:** 크기: 총 11.95B(밀집형); 컨텍스트 256K 토큰
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/google/gemma-4-12B-it)

### <img src="../images/logos/google.png" width="20" height="20" alt=""> [Gemma 4 31B-it](https://huggingface.co/google/gemma-4-31B-it)

<sub>제작사: [Google(Gemma)](https://deepmind.google/models/gemma/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0(Google의 Gemma 4 라이선스 페이지가 Apache License 2.0임), 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:** 크기: 총 30.7B(밀집형); 컨텍스트 256K 토큰
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/google/gemma-4-31B-it)

### <img src="../images/logos/google.png" width="20" height="20" alt=""> [Gemma 4 26B-A4B-it](https://huggingface.co/google/gemma-4-26B-A4B-it)

<sub>제작사: [Google(Gemma)](https://deepmind.google/models/gemma/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0(Google의 Gemma 4 라이선스 페이지가 Apache License 2.0임), 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:** 크기: 총 25.2B, 활성 3.8B(MoE); 컨텍스트 256K 토큰
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/google/gemma-4-26B-A4B-it)

### <img src="../images/logos/meta.png" width="20" height="20" alt=""> [Llama 4 Maverick 17B-128E-Instruct](https://huggingface.co/meta-llama/Llama-4-Maverick-17B-128E-Instruct)

<sub>제작사: [Meta(Llama)](https://dev.meta.ai/llama/models/llama-4)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받기(게이트형, 약관 동의 필요)와 로컬 실행 모두 무료, 라이선스는 Llama 4 Community License, 상업적 이용은 허용하지만 월간 활성 이용자(MAU) 700M을 넘는 기업은 Meta로부터 별도 라이선스가 필요
- 💻 **필요 사양:** 크기: 총 400B, 활성 17B(MoE, 전문가 128개); 컨텍스트 1M 토큰
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/meta-llama/Llama-4-Maverick-17B-128E-Instruct)

### <img src="../images/logos/meta.png" width="20" height="20" alt=""> [Llama 4 Scout 17B-16E-Instruct](https://huggingface.co/meta-llama/Llama-4-Scout-17B-16E-Instruct)

<sub>제작사: [Meta(Llama)](https://dev.meta.ai/llama/models/llama-4)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받기(게이트형, 약관 동의 필요)와 로컬 실행 모두 무료, 라이선스는 Llama 4 Community License, 상업적 이용은 허용하지만 월간 활성 이용자(MAU) 700M을 넘는 기업은 Meta로부터 별도 라이선스가 필요
- 💻 **필요 사양:** 크기: 총 109B, 활성 17B(MoE, 전문가 16개); 컨텍스트 10M 토큰
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/meta-llama/Llama-4-Scout-17B-16E-Instruct)

### <img src="../images/logos/mistral.png" width="20" height="20" alt=""> [Mistral Large 4 1T-A52B](https://huggingface.co/mistralai/Mistral-Large-4-1T-A52B)

<sub>제작사: [Mistral AI](https://mistral.ai/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Mistral Ecosystem Open-Weight License(수정된 MIT), 상업적 이용 허용하지만 Model-as-a-Service 사업을 운영하는 기업은 Mistral로부터 별도 상업 라이선스가 필요
- 💻 **필요 사양:** 크기: 총 약 1T, 활성 약 52B(임베딩 포함, 제외 시 49B), MoE; 컨텍스트 1M 토큰
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/mistralai/Mistral-Large-4-1T-A52B)

### <img src="../images/logos/mistral.png" width="20" height="20" alt=""> [Mistral Medium 3.5 128B](https://huggingface.co/mistralai/Mistral-Medium-3.5-128B)

<sub>제작사: [Mistral AI](https://mistral.ai/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Modified MIT(Mistral), 상업적 이용은 전사 월간 글로벌 매출이 $20M 이하인 경우에만 허용하고, 이를 초과하면 Mistral로부터 상업 라이선스가 필요
- 💻 **필요 사양:** 크기: 총 128B(밀집형); 카드 기준 컨텍스트 256k
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/mistralai/Mistral-Medium-3.5-128B)

### <img src="../images/logos/mistral.png" width="20" height="20" alt=""> [Mistral Small 4 119B-2603](https://huggingface.co/mistralai/Mistral-Small-4-119B-2603)

<sub>제작사: [Mistral AI](https://mistral.ai/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0, 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:** 크기: 총 119B, 활성 6.5B(MoE, 전문가 128개 중 토큰당 4개 활성); 컨텍스트 256k
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/mistralai/Mistral-Small-4-119B-2603)

### <img src="../images/logos/deepseek.png" width="20" height="20" alt=""> [DeepSeek-V4.1-Flash-1214](https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash-1214)

<sub>제작사: [DeepSeek](https://www.deepseek.com/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 MIT, 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:**
  - 크기: 카드에 명시 안 됨(HF 파일 메타데이터 기준 약 763B 파라미터)
  - FP8/INT8 가중치를 쓰는 MoE
  - config.json 기준 컨텍스트 1,048,576 토큰
  - 12/14/26 체크포인트 업데이트("1214", 이전 공개와 동일한 아키텍처와 크기)로 병렬 도구 호출이 추가되었고, 동일 가격에 벤치마크 점수가 올라감: Terminal-Bench 4.1 39.2에서 61.1, OSWorld V2.1 74.9에서 83.3(오프라인 작업 82개), THU-ResearchMath 42.7에서 65.7, SWE-sweep 4.9에서 13.1, [DeepSeek의 12/14/26 릴리스 노트](https://api-docs.deepseek.com/news/news261214/) 기준, [Jaevis Buildlog의 12/15/26 영상](https://www.youtube.com/watch?v=JBfgGwIc8ME)에서 다룸(Jaevis Buildlog, 12/15/26)
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash-1214)

### <img src="../images/logos/deepseek.png" width="20" height="20" alt=""> [DeepSeek-V4-Pro-0813](https://huggingface.co/deepseek-ai/DeepSeek-V4-Pro-0813)

<sub>제작사: [DeepSeek](https://www.deepseek.com/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 MIT, 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:**
  - 크기: 카드에 명시 안 됨(HF 파일 메타데이터 기준 약 1.65T 파라미터)
  - FP8/INT8 가중치를 쓰는 MoE
  - config.json 기준 컨텍스트 1,048,576 토큰
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/deepseek-ai/DeepSeek-V4-Pro-0813)

### <img src="../images/logos/zai.png" width="20" height="20" alt=""> [GLM-5.4](https://huggingface.co/zai-org/GLM-5.4)

<sub>제작사: [Z.ai(GLM)](https://z.ai)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 GLM-5.4 License(커스텀, MIT 스타일), 상업적 이용 허용하지만 12개월 매출이 $1B를 넘는 Model-as-a-Service 운영자는 Z.AI의 보안 심사를 통과해야 함
- 💻 **필요 사양:**
  - 크기: 약 754B 파라미터(Hugging Face 메타데이터), Loop Transformer
  - 이 저장소는 MXFP8 가중치 보유, BF16 가중치는 zai-org/GLM-5.4-BF16에 있음
  - [config.json](https://huggingface.co/zai-org/GLM-5.4/raw/main/config.json) 기준 컨텍스트 1,048,576 토큰
  - 소비자용 하드웨어를 훨씬 뛰어넘는 사양
  - 라이선스 조항: [GLM-5.4 License 본문](https://huggingface.co/zai-org/GLM-5.4/raw/main/LICENSE)
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/zai-org/GLM-5.4)

### <img src="../images/logos/zai.png" width="20" height="20" alt=""> [GLM-5.3](https://huggingface.co/zai-org/GLM-5.3)

<sub>제작사: [Z.ai(GLM)](https://z.ai)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 GLM-5.3 License(커스텀, MIT 스타일), 상업적 이용 허용하지만 12개월 매출 $10B를 넘는 Model-as-a-Service 운영자는 Z.AI의 보안 심사를 통과해야 함
- 💻 **필요 사양:**
  - 크기: 카드에 명시 안 됨(HF 메타데이터 약 753B 파라미터, MoE)
  - 이 저장소는 FP8 가중치 보유, 전체 BF16 가중치는 zai-org/GLM-5.3-BF16에 있음
  - config.json 기준 컨텍스트 1,048,576 토큰
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/zai-org/GLM-5.3)

### <img src="../images/logos/zai.png" width="20" height="20" alt=""> [GLM-5.3-Flash](https://huggingface.co/zai-org/GLM-5.3-Flash)

<sub>제작사: [Z.ai(GLM)](https://z.ai)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 MIT, 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:**
  - 크기: 총 320B, 활성 18B(MoE, 네이티브 멀티모달)
  - 이 저장소는 FP8 가중치 보유, BF16 가중치는 zai-org/GLM-5.3-Flash-BF16에 있음
  - config.json 기준 컨텍스트 1,048,576 토큰
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/zai-org/GLM-5.3-Flash)

### <img src="../images/logos/openai.png" width="20" height="20" alt=""> [gpt-oss-120b](https://huggingface.co/openai/gpt-oss-120b)

<sub>제작사: [OpenAI(gpt-oss)](https://openai.com/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0, 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:**
  - 크기: 총 117B, 활성 5.1B(MoE, OpenAI가 공개한 사양 기준)
  - 컨텍스트 128k(config.json 기준 131,072 토큰, 카드에는 명시 안 됨)
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/openai/gpt-oss-120b)

### <img src="../images/logos/openai.png" width="20" height="20" alt=""> [gpt-oss-20b](https://huggingface.co/openai/gpt-oss-20b)

<sub>제작사: [OpenAI(gpt-oss)](https://openai.com/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0, 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:**
  - 크기: 총 21B, 활성 3.6B(MoE, OpenAI가 공개한 사양 기준)
  - 컨텍스트 128k(config.json 기준 131,072 토큰, 카드에는 명시 안 됨)
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/openai/gpt-oss-20b)

### <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> [Nemotron 3.5 Bolt E2B](https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-E2B-BF16)

<sub>제작사: [NVIDIA(Nemotron)](https://www.nvidia.com/en-us/ai-data-science/foundation-models/nemotron/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 OpenMDW 1.1, 상업적 이용 허용(카드: 상업용 또는 비상업용 모두 사용 가능)
- 💻 **필요 사양:** 크기: 총 5B(실질 2B), Google gemma-4-E2B-it에서 파인튜닝; 입력 최대 64K, 출력 최대 64K 토큰
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-E2B-BF16)

### <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> [Nemotron 3.5 Bolt 74B-A9B](https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-74B-A9B-BF16)

<sub>제작사: [NVIDIA(Nemotron)](https://www.nvidia.com/en-us/ai-data-science/foundation-models/nemotron/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 OpenMDW 1.1, 상업적 이용 허용(카드: 상업용 또는 비상업용 모두 사용 가능)
- 💻 **필요 사양:** 크기: 총 74B, 활성 9B(MoE, Nemotron-3.5-Super-VL-120B-A12B에서 파생); 컨텍스트 최대 256K 토큰
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-74B-A9B-BF16)

### <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> [Nemotron 3.5 Bolt E4B](https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-E4B-BF16)

<sub>제작사: [NVIDIA(Nemotron)](https://www.nvidia.com/en-us/ai-data-science/foundation-models/nemotron/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 OpenMDW 1.1, 상업적 이용 허용(카드: 상업용 또는 비상업용 모두 사용 가능)
- 💻 **필요 사양:** 크기: 총 8B(실질 4B), Google gemma-4-E4B-it에서 파인튜닝; 입력 최대 64K, 출력 최대 64K 토큰
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-E4B-BF16)

### <img src="../images/logos/microsoft.png" width="20" height="20" alt=""> [Aion 1.0 Instruct 2.3B](https://huggingface.co/microsoft/Aion-1.0-Instruct-2.3B)

<sub>제작사: [Microsoft(Phi/Aion)](https://www.microsoft.com/en-us/ai)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 MIT, 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:** 크기: 총 2.3B(밀집형); 카드 기준 컨텍스트 32k
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/microsoft/Aion-1.0-Instruct-2.3B)

### <img src="../images/logos/microsoft.png" width="20" height="20" alt=""> [Phi-4-mini-instruct](https://huggingface.co/microsoft/Phi-4-mini-instruct)

<sub>제작사: [Microsoft(Phi/Aion)](https://www.microsoft.com/en-us/ai)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 MIT, 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:** 크기: 총 3.8B(밀집형); 컨텍스트 128K 토큰
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/microsoft/Phi-4-mini-instruct)

### <img src="../images/logos/moonshot.png" width="20" height="20" alt=""> [Kimi K3.1 Pro](https://huggingface.co/moonshotai/Kimi-K3.1-Pro)

<sub>제작사: [Moonshot AI](https://www.moonshot.ai/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Kimi K3.1-Pro License(커스텀, MIT 스타일), 상업적 이용 허용하지만 12개월 매출 $20M을 넘는 Model-as-a-Service 운영자는 Moonshot과 별도 계약이 필요하고, 100M MAU 또는 월 매출 $20M을 넘는 제품은 "Kimi K3.1-Pro"를 표시해야 함
- 💻 **필요 사양:**
  - 크기: 총 2.8T, 활성 104B(MoE)
  - 컨텍스트 1,048,576 토큰
  - 가중치는 MXFP4, 활성화는 MXFP8(양자화 인지 학습, quantization-aware training)
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/moonshotai/Kimi-K3.1-Pro)

### [MiniMax M3.1 Flash](https://huggingface.co/MiniMaxAI/MiniMax-M3.1-Flash)

<sub>제작사: [MiniMax AI](https://www.minimax.io/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 MiniMax Community License, "Built with MiniMax M3.1-Flash"를 표시하고 MiniMax에 1회 통지를 보내면 상업적 이용 허용, 연 매출 $20M을 넘는 제품은 MiniMax의 사전 서면 승인이 필요
- 💻 **필요 사양:** 크기: 총 약 428B, 활성 23B(MoE, 네이티브 멀티모달); 컨텍스트 최대 1,000,000 토큰
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/MiniMaxAI/MiniMax-M3.1-Flash)

### [MiMo V2.6 Pro MOPD](https://huggingface.co/XiaomiMiMo/MiMo-V2.6-Pro-MOPD)

<sub>제작사: [Xiaomi(MiMo)](https://mimo.xiaomi.com/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 MIT, 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:** 크기: 총 1.02T, 활성 42B(MoE); 컨텍스트 1M 토큰
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/XiaomiMiMo/MiMo-V2.6-Pro-MOPD)

### [MiMo V2.6 Flash MOPD](https://huggingface.co/XiaomiMiMo/MiMo-V2.6-Flash-MOPD)

<sub>제작사: [Xiaomi(MiMo)](https://mimo.xiaomi.com/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 MIT, 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:** 크기: 총 309B, 활성 15B(MoE); 컨텍스트 1M 토큰
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/XiaomiMiMo/MiMo-V2.6-Flash-MOPD)

### [LFM3-1.7B](https://huggingface.co/LiquidAI/LFM3-1.7B)

<sub>제작사: [Liquid AI](https://www.liquid.ai)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 LFM Open License v1.0, 연 매출 US$10M 미만 기업만 상업적 이용 허용(그 이상 기업은 별도 라이선스 필요), 비상업적 이용과 연구용은 무료
- 💻 **필요 사양:** 크기: 총 1.7B(밀집형, 엣지 최적화); 컨텍스트 256K 토큰(262,144)
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/LiquidAI/LFM3-1.7B)

### [LFM2.5-24B-A2B](https://huggingface.co/LiquidAI/LFM2.5-24B-A2B)

<sub>제작사: [Liquid AI](https://www.liquid.ai)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 LFM Open License v1.0, 연 매출 US$10M 미만 기업만 상업적 이용 허용(그 이상 기업은 별도 라이선스 필요), 비상업적 이용과 연구용은 무료
- 💻 **필요 사양:** 크기: 총 24.0B, 활성 2.45B(MoE, 온디바이스 추론 모델); 컨텍스트 131,072 토큰
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/LiquidAI/LFM2.5-24B-A2B)

### [Granite 4.2 30B](https://huggingface.co/ibm-granite/granite-4.2-30b)

<sub>제작사: [IBM(Granite)](https://www.ibm.com/granite)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0, 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:** 크기: 총 30B(추론/사고/도구 호출 모델); 네이티브 컨텍스트 128K, 장문 컨텍스트 확장 시 512K
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/ibm-granite/granite-4.2-30b)

### [Granite 4.2 8B](https://huggingface.co/ibm-granite/granite-4.2-8b)

<sub>제작사: [IBM(Granite)](https://www.ibm.com/granite)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0, 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:** 크기: 총 8B(추론/사고/도구 호출 모델); 네이티브 컨텍스트 128K, 장문 컨텍스트 확장 시 512K
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/ibm-granite/granite-4.2-8b)

### [Granite 4.2 3B](https://huggingface.co/ibm-granite/granite-4.2-3b)

<sub>제작사: [IBM(Granite)](https://www.ibm.com/granite)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0, 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:** 크기: 총 3B(추론/사고/도구 호출 모델); 네이티브 컨텍스트 128K, 장문 컨텍스트 확장 시 512K
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/ibm-granite/granite-4.2-3b)

### [Olmo 3.1 32B Instruct](https://huggingface.co/allenai/Olmo-3.1-32B-Instruct)

<sub>제작사: [Allen Institute for AI(OLMo)](https://allenai.org)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0, 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:** 크기: 총 32B(밀집형); config.json 기준 컨텍스트 65,536 토큰(카드에는 명시 안 됨)
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/allenai/Olmo-3.1-32B-Instruct)

### [Olmo 3-7B Instruct](https://huggingface.co/allenai/Olmo-3-7B-Instruct)

<sub>제작사: [Allen Institute for AI(OLMo)](https://allenai.org)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0, 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:** 크기: 총 7B(밀집형); config.json 기준 컨텍스트 65,536 토큰(카드에는 명시 안 됨)
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/allenai/Olmo-3-7B-Instruct)

### [Olmo 3.1 32B Think](https://huggingface.co/allenai/Olmo-3.1-32B-Think)

<sub>제작사: [Allen Institute for AI(OLMo)](https://allenai.org)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0, 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:** 크기: 총 32B(밀집형, 추론 특화 튜닝); config.json 기준 컨텍스트 65,536 토큰(카드에는 명시 안 됨)
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/allenai/Olmo-3.1-32B-Think)

### <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> [Nemotron 3 Ultra 550B-A55B](https://huggingface.co/nvidia/NVIDIA-Nemotron-3-Ultra-550B-A55B-BF16)

<sub>제작사: [NVIDIA(Nemotron)](https://www.nvidia.com/en-us/ai-data-science/foundation-models/nemotron/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 OpenMDW 1.1, 상업적 이용 허용(카드: 상업용과 비상업용 모두 사용 가능)
- 💻 **필요 사양:** 크기: 총 550B, 활성 55B(하이브리드 Mamba-2/LatentMoE); 컨텍스트 최대 1M 토큰; 소비자용 하드웨어를 훨씬 뛰어넘는 VRAM 필요
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/nvidia/NVIDIA-Nemotron-3-Ultra-550B-A55B-BF16)

### <img src="../images/logos/aws.png" width="20" height="20" alt=""> [Amazon Ergo](https://huggingface.co/Amazon-FMR/Ergo)

<sub>제작사: [Amazon(FMR)](https://huggingface.co/Amazon-FMR)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Amazon Ergo Open-Weights License(커스텀), 상업적 이용 허용하지만 12개월 누적 총매출이 US$20,000,000을 넘는 Model-as-a-Service 사업(제3자에게 모델의 API나 호스팅 접근을 제공)은 Amazon과 별도 서면 계약이 필요
- 💻 **필요 사양:**
  - 크기: 총 1.1T, 활성 55B(MoE, 라우팅 전문가 256개 + 공유 1개, 토큰당 8개 활성)
  - 컨텍스트 1,048,576 토큰(1M)
  - 최대 출력 131,072 토큰
  - 가장 작은 다운로드(MXFP4)는 626GB
  - [출시 블로그](https://www.aboutamazon.com/amazon-ergo) 기준: DeepSWE 74.2(전체 2위, 미국산 오픈 웨이트 모델 중 1위), 생성 속도 400 tok/s 이상(터보 모드에서 2,200 tok/s), Amazon Bedrock 가격 입력/출력 백만 토큰당 $1/$3, [Jaevis Buildlog의 12/2/26 영상](https://www.youtube.com/watch?v=J8_B2VlRABk)에서 다룸(Jaevis Buildlog, 12/2/26)
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/Amazon-FMR/Ergo)

### [Hy4](https://huggingface.co/tencent/Hy4)

<sub>제작사: [Tencent(Hy)](https://huggingface.co/tencent/Hy4)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Tencent Hy License v1.0(커스텀, Apache 2.0 파생), Model-as-a-Service(MaaS) 사업을 운영한다면, 사업자의 전 세계 총매출이 연속 12개월 동안 US$50M을 넘거나 제품/서비스의 월간 활성 이용자(MAU)가 어느 한 달이라도 100M을 넘을 때 Tencent의 별도 서면 라이선스가 필요, 내부 용도로만 사용하는 경우는 예외
- 💻 **필요 사양:**
  - 크기: 총 770B(비전/추측 디코딩용 부가 모듈 제외), 텍스트용 49B 활성 + 비전용 1.23B(MoE)
  - 컨텍스트 1,048,576 토큰(1M)
  - 소비자용 하드웨어를 훨씬 뛰어넘는 VRAM 필요
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/tencent/Hy4)

### [Inkling 2 Mini](https://huggingface.co/thinkingmachines/Inkling-2-Mini)

<sub>제작사: [Thinking Machines Lab](https://huggingface.co/thinkingmachines)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0에 Model Acceptable Use Policy 추가
- 💻 **필요 사양:**
  - 크기: 총 26.4B, 활성 3.4B(MoE, 반복 레이어로 3회 패스, 토큰당 실질 활성 파라미터 약 5.4B, 네이티브 멀티모달 텍스트/이미지 입력, 텍스트 출력)
  - 컨텍스트 최대 1,000,000 토큰
  - Thinking Machines 자체 벤치마크 기준 DeepSWE 48.2%, Val-SI 46.5, [thinkingmachines.ai](https://thinkingmachines.ai/news/inkling-2-mini/) 참고, [Jaevis Buildlog의 11/22/26 영상](https://www.youtube.com/watch?v=FL0p-jwyfaM)에서 다룸(Jaevis Buildlog, 11/22/26)
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/thinkingmachines/Inkling-2-Mini)

### [Molmo3-8B](https://huggingface.co/allenai/Molmo3-8B)

<sub>제작사: [Allen Institute for AI(Ai2)](https://allenai.org)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0, 연구 및 교육 목적용으로 Ai2의 Responsible Use Guidelines(책임 있는 사용 가이드라인)에 따라 사용해야 하며, 카드에는 일부 학습 데이터가 비상업적 연구용으로만 제한된다고 표시되어 있으니 상업적 배포 전에 해당 출처를 확인해야 함
- 💻 **필요 사양:**
  - 크기: 8B(비전-언어, Qwen3-8B에서 파인튜닝)
  - Molmo2의 이미지/영상/다중 이미지 능력에 더해 2D/3D 그라운딩, 포인팅, 세그멘테이션, 깊이 및 공간 추론 기능 추가
  - 권장 GPU: 최소 24GB(더 작은 4B 버전인 Molmo3-4B는 최소 16GB 필요)
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/allenai/Molmo3-8B)

### [Clover 2](https://huggingface.co/kitaniai/clover-2)

<sub>제작사: [Kitani AI](https://huggingface.co/kitaniai)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 "Kitani-Clover"라는 커스텀 라이선스(Apache나 MIT 아님)이므로 상업적 이용 전에 라이선스 파일을 확인해야 함; 약 27.8B 파라미터의 Qwen3.8-27B 기반 모델에 학습된 LoRA 전문가 어댑터 7개(롤플레이, 어시스턴트, 보안, 수학, 장문, 요약, 지식)를 병합하지 않은 채로 올려두고, 추론 시 학습된 라우터가 토큰마다 전문가를 고르며 해당하는 전문가가 없으면 기반 모델의 동작으로 대체함
- 💻 **필요 사양:**
  - 크기: 약 27.8B 파라미터의 밀집형 기반 모델에 LoRA 전문가 7개
  - 작성 시점 기준 GGUF 공개 없음, vLLM으로만 서비스 가능(Linux)
  - 공식 모델 카드 기준(제작사 자체 테스트): 수학 추론(MATH-500 방식) 24.0% 대 기반 모델 8.0%(+16.0포인트), GSM-Hard 54.0% 대 기반 모델 36.0%(+18.0포인트), LongBench-v2 53.3% 대 기반 모델 46.7%(+6.6포인트), AI 작문 상투어 1.53 대 기반 모델 2.35개/1,000단어(낮을수록 좋음), GSM8K에서도 개선 주장
  - [Jaevis Buildlog의 11/18/26 영상](https://www.youtube.com/watch?v=uKpI58dOCKQ)에서도 다룸(Jaevis Buildlog, 11/18/26), 영상은 Reddit 게시글을 인용
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/kitaniai/clover-2)

### [SenseNova-Loop-9B](https://huggingface.co/sensenova/SenseNova-Loop-9B)

<sub>제작사: [SenseNova(SenseTime)](https://www.sensetime.com/en/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0, 공식 모델 카드 기준
- 💻 **필요 사양:**
  - 크기: 총 약 9B
  - 중간 디코더 레이어를 순방향 패스마다 2회 실행하는 루프형 트랜스포머(32개의 서로 다른 레이어가 56회 레이어 실행을 만들어냄)로 더 큰 Qwen3.8-27B와 에이전트 벤치마크에서 경쟁
  - 4비트 양자화 시 약 4.9GB로 일반 노트북에서도 실행 가능하며, Mac 호환(GGUF/MLX) 커뮤니티 변환본도 있음
  - 공식 모델 카드 기준 GAIA가 37.86(Preview)에서 69.90으로, AutomationBench가 14.33에서 36.67로, Terminal-Bench 2.1이 40.45에서 59.55로 상승
  - [Jaevis Buildlog의 11/20/26 영상](https://www.youtube.com/watch?v=LRK21JUENKI)에서 다룬 Reddit 게시글은 별도로 Preview 버전 대비 에이전트 벤치마크 점수가 거의 두 배로 올랐다고 설명했으며, 이는 공식 GAIA 상승폭과 일치함(Jaevis Buildlog, 11/20/26)
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/sensenova/SenseNova-Loop-9B)

### [Ternary Bonsai 2.5 27B](https://huggingface.co/prism-ml/Ternary-Bonsai-2.5-27B-GGUF)

<sub>제작사: [PrismML](https://huggingface.co/prism-ml)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0, 공식 모델 카드 기준
- 💻 **필요 사양:**
  - 크기: Qwen3.8-27B를 삼진 양자화(-1, 0, +1)한 버전으로, 53.8GB FP16 모델을 5.93GB(1.76비트/가중치)로 압축
  - llama.cpp(NVIDIA/Intel GPU, CPU) 또는 MLX(Mac, iPhone, iPad)로 실행
  - [PrismML의 발표](https://prismml.com/news/bonsai-2-5-27b) 기준, [Jaevis Buildlog의 11/27/26 영상](https://www.youtube.com/watch?v=xLAteJlnC70)에서 다룸(Jaevis Buildlog, 11/27/26): SWE-bench Verified를 60.8(이전 버전인 Bonsai 2 27B, Qwen3.8 기반 모델이 아님)에서 75.6으로 끌어올림
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/prism-ml/Ternary-Bonsai-2.5-27B-GGUF)

### [Unlimited SVG](https://huggingface.co/baidu/Unlimited-SVG)

<sub>제작사: [Baidu](https://huggingface.co/baidu)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 MIT, 공식 모델 카드 기준.
  - 참고: 채팅이나 코딩 모델이 아니라 이미지를 벡터 그래픽으로 바꾸는 도구임
- 💻 **필요 사양:**
  - 크기: 활성 파라미터 0.5B
  - 사진을 편집 가능한 SVG 벡터 그래픽으로 변환하며, 2048px 이미지를 약 1,000~1,024개의 비전 토큰으로 압축
  - 무료 Hugging Face Space 데모도 https://huggingface.co/spaces/baidu/Unlimited-SVG, 에서 제공하지만 이는 Hugging Face의 호스팅 서버에서 실행되고 로컬 실행이 아니므로 아래 개인정보 보호 항목은 모델을 직접 내 컴퓨터에서 실행할 때만 적용됨
  - [Jaevis Buildlog의 12/3/26 영상](https://www.youtube.com/watch?v=tSVPksV-oSk)에서 다룸(Jaevis Buildlog, 12/3/26)
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/baidu/Unlimited-SVG)

### <img src="../images/logos/mistral.png" width="20" height="20" alt=""> [Mistral 5 Nano](https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview)

<sub>제작사: [Mistral AI](https://mistral.ai/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료(프리뷰 공개), 라이선스는 Mistral 5 Ecosystem Open-Weight License(수정된 MIT), 공식 모델 카드 기준; 상업적 이용 허용하지만 Model-as-a-Service 사업이나 연 매출 10억 달러 이상인 조직은 Mistral과 별도 계약이 필요
- 💻 **필요 사양:**
  - 크기: 총 95.2B, 활성 6.7B(MoE), NemoChonk 계열에 속하며 데이터센터 GPU 한 개(H100 1장 또는 H200 1장)에서 실행
  - AA-Briefcase v1.1 점수 54.6%
  - [Mistral AI의 12/17/26 발표](https://mistral.ai/news/mistral-5/) 기준, [Jaevis Buildlog의 12/18/26 영상](https://www.youtube.com/watch?v=Upkvd5a09SY)에서 다룸(Jaevis Buildlog, 12/18/26)
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview)

### <img src="../images/logos/mistral.png" width="20" height="20" alt=""> [Mistral 5 Flash](https://mistral.ai/news/mistral-5/)

<sub>제작사: [Mistral AI](https://mistral.ai/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료(프리뷰 공개), 라이선스는 Mistral Ecosystem Open-Weight License(수정된 MIT), 공식 발표 기준; 상업적 이용 허용하지만 Model-as-a-Service 사업을 운영하는 기업은 Mistral로부터 별도 상업 라이선스가 필요
- 💻 **필요 사양:**
  - 크기: 총 422B, 활성 24B(MoE)
  - 컨텍스트 1M 토큰
  - AA-Briefcase v1.1 점수 58.8%, CyberSecEval 4 유해 요청 거부율 82.3%(Mistral이 비교한 모델 중 최고)
  - [Mistral AI의 12/18/26 발표](https://mistral.ai/news/mistral-5/) 기준, [Jaevis Buildlog의 12/18/26 영상](https://www.youtube.com/watch?v=Upkvd5a09SY)에서 다룸(Jaevis Buildlog, 12/18/26)
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://mistral.ai/news/mistral-5/)

### <img src="../images/logos/meta.png" width="20" height="20" alt=""> [Muse Glimmer 1.5](https://research.meta.ai/blog/muse-glimmer-1-5)

<sub>제작사: [Meta(Muse)](https://research.meta.ai/blog/muse-glimmer-1-5)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0, 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:**
  - 크기: 총 30B(밀집형, 멀티모달)
  - 소비자용 GPU 한 개가 있는 Mac 또는 PC에서 실행
  - 풀 정밀도 버전과 양자화 버전 2종, DFlash-2 드래프터 포함
  - 지원 런타임에 llama.cpp와 ExecuTorch 포함
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://research.meta.ai/blog/muse-glimmer-1-5)

### [MolmoWeb2](https://ollama.com/library/molmoweb2)

<sub>제작사: [Allen Institute for AI(Ai2)](https://allenai.org)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0, 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:**
  - 크기: 2B, 4B, 9B, 27B 크기로 나온 오픈 웨이트 브라우저 에이전트
  - 컨텍스트 256K 토큰, 텍스트와 이미지 입력
  - Ai2의 Chrome 확장 프로그램을 통해 스크린샷을 읽어 웹사이트에서 작업을 완료함
  - 설치: `ollama pull molmoweb2:9b`(Ollama 0.40.24 이상, Python 3.10 이상, Google Chrome, Git 필요)
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://ollama.com/library/molmoweb2)

### <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> [Nemotron 3.5 Decision](https://ollama.com/library/nemotron-3.5-decision)

<sub>제작사: [NVIDIA(Nemotron)](https://www.nvidia.com/en-us/ai-data-science/foundation-models/nemotron/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 OpenMDW License Agreement, version 1.1
- 💻 **필요 사양:**
  - 크기: 8B
  - 채팅 모델이 아닌 결정 모델(decision model)로, 이용자가 제공한 텍스트 선택지를 채점해 예/아니요 확률과 점수를 반환하며 텍스트는 생성하지 않음
  - 7.2GB에서 8.9GB 다운로드
  - 설치: `ollama run nemotron-3.5-decision "Our checkout is down." --ask "Is this urgent?"`
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://ollama.com/library/nemotron-3.5-decision)

### <img src="../images/logos/cloudflare.png" width="20" height="20" alt=""> [Clef 2](https://ollama.com/library/clef-2)

<sub>제작사: [Cloudflare(Clef)](https://ollama.com/library/clef-2)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0
- 💻 **필요 사양:**
  - 크기: Qwen4-35B-A3B 기반으로 만든 멀티모달 결정 모델
  - 텍스트, JSON, 이미지를 읽고 허용된 답변들의 확률을 반환
  - 기본 태그는 35GB 다운로드
  - Apple 실리콘 Mac에서 실행 가능하며, Windows와 Linux는 Ollama 0.40.24부터 지원([릴리스 노트](https://github.com/ollama/ollama/releases/tag/v0.40.24), Ollama 모델 페이지에는 아직 Mac 전용이라고 되어 있음)
  - 설치: `ollama run clef-2 "Invoice from Acme: total 1,250 USD, status overdue." --ask "Is the total above 1000 USD?"`
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://github.com/ollama/ollama/releases)

### [d3.1-nano](https://ollama.com/library/d3.1-nano)

<sub>제작사: [Semantic Router Labs](https://ollama.com/library/d3.1-nano)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0
- 💻 **필요 사양:**
  - 크기: 텍스트와 이미지에 대한 객관식, 예/아니요, 평점 질문에 답하는 2.2B 결정 모델
  - 2.6GB 다운로드
  - 설치: `ollama run d3.1-nano '<your text>' --ask '<question>' --choice <label>='<option>'`
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://ollama.com/library/d3.1-nano)

### [Laguna XS 2.1](https://ollama.com/library/laguna-xs-2.1)

<sub>제작사: [Poolside](https://poolside.ai/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 OpenMDW-1.1, 상업적/비상업적 사용 모두 허용
- 💻 **필요 사양:**
  - 크기: 에이전틱 코딩 및 장시간 작업용, 총 33B, 활성 3B(MoE)
  - 컨텍스트 256K 토큰
  - 36GB RAM을 갖춘 Mac에서 실행
  - FP8, NVFP4, INT4 양자화 버전도 제공
  - 설치: `ollama pull laguna-xs-2.1`
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://ollama.com/library/laguna-xs-2.1)

### <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> [Nemotron-Labs Cascade-3-30B-A3B](https://huggingface.co/nvidia/Nemotron-Labs-Cascade-3-30B-A3B)

<sub>제작사: [NVIDIA (Nemotron)](https://www.nvidia.com/en-us/ai-data-science/foundation-models/nemotron/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 OpenMDW-1.1로 제한 없는 사용을 허용
- 💻 **필요 사양:**
  - 크기: 총 31.6B, 활성 약 3B(MoE, 라우팅 전문가 128개, 토큰당 6개 선택, NVIDIA-Nemotron-3-Nano-30B-A3B-Base-BF16에서 사후 학습)
  - 컨텍스트 1,048,576 토큰
  - llama.cpp, Ollama, LM Studio에서는 모델 페이지에 연결된 양자화 버전 중 하나를 사용
  - 라이선스 조항: [OpenMDW 1.1 본문](https://openmdw.ai/license/1-1/)
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/nvidia/Nemotron-Labs-Cascade-3-30B-A3B)

### [Loyal 6GB](https://huggingface.co/LoyalAI/loyal-6gb)

<sub>제작사: [Loyal AI](https://huggingface.co/LoyalAI)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0(Qwen3.8-27B 기반, 이 또한 Apache 2.0); 상업적 이용 허용
- 💻 **필요 사양:**
  - 크기: 26.90B 파라미터, 삼진(ternary) 양자화(TQ1_0 디코더 가중치, Q3_K 출력 헤드, Q2_K 임베딩)로 단일 6.16 GB GGUF에 압축
  - 컨텍스트 262,144 토큰(6.16 GB는 가중치만의 용량이며, 컨텍스트 캐시에는 추가 메모리가 필요)
  - 사고(thinking)와 도구 호출 지원
  - 첫 체크포인트로, 아직 학습이 진행 중
  - 회전 기저(rotated-basis) 삼진 가중치를 위해 패치된 llama.cpp 빌드가 필요(커밋과 패치는 모델 저장소에 있음)
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/LoyalAI/loyal-6gb)

### [Flint 1.1](https://ollama.com/library/flint-1.1)

<sub>제작사: [Recursive](https://huggingface.co/RecursiveSI)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0, 상업적 이용 허용
- 💻 **필요 사양:**
  - 크기: 총 39.8B, 활성 약 2.5B(MoE), 코딩 에이전트용
  - 컨텍스트 256K 토큰(262,144)
  - 기본 태그는 24GB 다운로드
  - 설치: `ollama run flint-1.1`
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://ollama.com/library/flint-1.1)

### [Ripple-65B Preview](https://ollama.com/library/ripple-preview)

<sub>제작사: [Ricursive Intelligence](https://ollama.com/library/ripple-preview)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0, 상업적 이용 허용
- 💻 **필요 사양:**
  - 크기: 총 65B(밀집형), 에이전틱 코딩용
  - 컨텍스트 최대 1M 토큰
  - 기본 태그는 39GB에서 46GB 다운로드
  - 설치: `ollama run ripple-preview`
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://ollama.com/library/ripple-preview)

### [Inkling 2 Small](https://huggingface.co/thinkingmachines/Inkling-2-Small)

<sub>제작사: [Thinking Machines Lab](https://huggingface.co/thinkingmachines)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0(모델 카드에 Acceptable Use 정책 링크도 있음)
- 💻 **필요 사양:**
  - 크기: 총 594B, 활성 17B(MoE, 텍스트와 이미지 입력)
  - 컨텍스트 최대 1M 토큰
  - [Ollama](https://ollama.com/library/inkling-2-small)에서 394GB에서 397GB 다운로드, 소비자용 하드웨어를 훨씬 뛰어넘음
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/thinkingmachines/Inkling-2-Small)

### <img src="../images/logos/google.png" width="20" height="20" alt=""> MedGemma 2

<sub>제작사: [Google(Gemma)](https://deepmind.google/models/gemma/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Health AI Developer Foundations 이용 약관(커스텀), 사용 제한 있음, 복제하거나 배포하는 경우 해당될 때는 보건 당국의 규제 승인을 받아야 함([약관](https://developers.google.com/health-ai-developer-foundations/terms))
- 💻 **필요 사양:**
  - 크기: 4B(E4B)와 26B(MoE, 활성 약 4B) 헬스 AI 모델, 텍스트와 이미지 입력
  - 기본 4B는 6.6GB에서 7.5GB, 26b는 18GB에서 19GB 다운로드
  - 컨텍스트 128K(26B 아키텍처는 최대 256K 지원)
  - 출력은 진단이나 치료 결정에 직접 근거로 쓰도록 만든 것이 아니며, 반드시 별도로 검증해야 함
  - 설치: `ollama run medgemma2`
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://ollama.com/library/medgemma2)

### <img src="../images/logos/perplexity.png" width="20" height="20" alt=""> pplx-decider

<sub>제작사: Perplexity</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0
- 💻 **필요 사양:**
  - 크기: 27B 결정 모델(제공한 선택지 중에서 고르며, 채팅은 하지 않음), Qwen3.8-27B에서 파인튜닝
  - 텍스트, JSON, 이미지
  - 17GB 다운로드
  - 컨텍스트 256K 토큰
  - 설치: `ollama run pplx-decider "I was charged twice, please send my money back." --ask "Is a refund being requested?"`
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://ollama.com/library/pplx-decider)

### <img src="../images/logos/perplexity.png" width="20" height="20" alt=""> pplx-decider-flash

<sub>제작사: Perplexity</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0
- 💻 **필요 사양:**
  - 크기: 4B 결정 모델(제공한 선택지 중에서 고르며, 채팅은 하지 않음), Qwen3.5-4B 기반
  - 텍스트, JSON, 이미지
  - 5.6GB 다운로드
  - 컨텍스트 256K 토큰
  - 설치: `ollama run pplx-decider-flash "I was charged twice, please send my money back." --ask "Is a refund being requested?"`
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://ollama.com/library/pplx-decider-flash)

### AutoTrust Jev

<sub>제작사: AutoTrust</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0
- 💻 **필요 사양:**
  - 크기: 9B, 27B-VL, 35B 결정 모델(제공한 질문에 대해 선택, 예/아니요 확률, 평점을 반환)
  - 11GB(기본 9b, 텍스트 전용) 또는 26GB(35b, 텍스트와 이미지) 다운로드
  - 컨텍스트 256K 토큰
  - 설치: `ollama run autotrust-jev "My card was charged twice." --ask "Is a refund needed?"`
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://ollama.com/library/autotrust-jev)

### Hy4.1 flash

<sub>제작사: [Tencent(Hy)](https://huggingface.co/tencent/Hy4)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Tencent Hy License v1.0(커스텀, Apache 2.0 파생), Model-as-a-Service 사업은 매출이 어느 12개월 동안이든 US$50 million을 넘거나, 월간 활성 이용자가 100 million을 넘는 제품인 경우 별도 서면 라이선스가 필요, 내부 사용은 예외([라이선스](https://huggingface.co/tencent/Hy4.1-flash/raw/main/LICENSE))
- 💻 **필요 사양:**
  - 크기: 총 220B(64B Engram 메모리 파라미터 포함), 활성 12B(MoE)
  - 텍스트와 이미지 입력
  - 컨텍스트 1,048,576 토큰
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/tencent/Hy4.1-flash)

### Agent-Venus-35BA3B

<sub>제작사: Ant Group(inclusionAI)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0
- 💻 **필요 사양:**
  - 크기: 총 35B, 활성 3B(MoE), 도구, 파일, 브라우저를 다루는 에이전트 모델, Qwen4-35B-A3B 기반
  - 카드의 예시는 GPU 하나에서 vLLM으로 256K 컨텍스트 창을 사용해 서비스함
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/inclusionAI/Agent-Venus-35BA3B)

### Agent-Venus-125BA6B

<sub>제작사: Ant Group(inclusionAI)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Qwen Community License 1.0, Model-as-a-Service 또는 AI 업무 어시스턴트 사업이 상업적으로 이용하려면 Qwen의 별도 라이선스가 필요(내부 사용은 예외), 월간 활성 이용자 100M 또는 월 매출 US$20M을 넘는 제품은 모델 이름을 표시해야 함([라이선스](https://huggingface.co/inclusionAI/Agent-Venus-125BA6B/raw/main/LICENSE))
- 💻 **필요 사양:**
  - 크기: 총 125B, 활성 6B(MoE), Qwen3.8-Flash-Next 기반 에이전트 모델
  - 카드의 예시는 GPU 네 개에서 vLLM으로 256K 컨텍스트 창을 사용해 서비스함
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/inclusionAI/Agent-Venus-125BA6B)

### INTELLECT-4

<sub>제작사: [Prime Intellect](https://www.primeintellect.ai/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 MIT
- 💻 **필요 사양:**
  - 크기: 총 284B, 활성 13B(MoE), 장시간 에이전트 작업용, DeepSeek-V4-Flash에서 사후 학습
  - 컨텍스트 1M 토큰([발표](https://www.primeintellect.ai/blog/intellect-4))
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/PrimeIntellect/INTELLECT-4)

### Beam 1.0

<sub>제작사: Reflection</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0
- 💻 **필요 사양:**
  - 크기: 총 501B, 활성 23B(MoE), 텍스트 전용, 코딩과 에이전트 도구 사용에 적합
  - 컨텍스트 1M 토큰
  - 소비자용 하드웨어를 훨씬 뛰어넘는 사양
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/reflection/Beam-1.0-501B-A23B)

### <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> Nemotron-Labs Dory2.0-4B

<sub>제작사: [NVIDIA(Nemotron)](https://www.nvidia.com/en-us/ai-data-science/foundation-models/nemotron/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 OpenMDW 1.1
- 💻 **필요 사양:**
  - 크기: 총 4B, 범용 추론용 소형 루프 모델
  - 컨텍스트 최대 256K 토큰
  - 영어
  - BF16, NVFP4, GGUF 형식
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/nvidia/NVIDIA-Nemotron-Labs-Dory2.0-4B-BF16)

### Neutrino-2

<sub>제작사: Fermion Research</sub>

- 🎁 **무료:** 오픈 웨이트
  - 연구, 교육, 개인 용도는 무료, 매출 US$1M 미만이면서 투자금 US$1M 미만인 조직은 한 번 등록하면 무료, 그보다 큰 조직은 상업 라이선스가 필요(Fermion Community License 1.1)
- 💻 **필요 사양:**
  - 크기: 4.80 GB로 압축한 26.4B 추론 모델, Inkling 2 Mini 기반
  - 제작사에 따르면 팬 없는 16 GB MacBook Air (M5)에서 100 tok/s 이상
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/FermionResearch/Neutrino-2)

## 📚 출처

이 섹션에서 인용한 모든 공개 페이지이며, 직접 열어서 확인했습니다.

1. <https://github.com/ollama/ollama>
2. <https://ollama.com/download>
3. <https://ollama.com/library>
4. <https://docs.ollama.com/quickstart>
5. <https://docs.ollama.com/faq>
6. <https://lmstudio.ai/docs/app/basics/download-model>
7. <https://lmstudio.ai/download>
8. <https://lmstudio.ai/docs/bionic>
9. <https://lmstudio.ai/pricing>
10. <https://lmstudio.ai/blog/bionic-harness-leaderboard>
11. <https://lmstudio.ai/blog/bionic-ios>
12. <https://apps.apple.com/us/app/bionic-by-lm-studio/id6819310922>
13. <https://ollama.com/library/gpt-oss>
14. <https://ollama.com/library/pplx-decider-flash>
15. <https://huggingface.co/Qwen/Qwen4-35B-A3B>
16. <https://qwen.ai/>
17. <https://www.youtube.com/watch?v=nHqY_HgkicU>
18. <https://huggingface.co/Qwen/Qwen3.8-2.4T-A95B>
19. <https://huggingface.co/Qwen/Qwen3.8-27B>
20. <https://huggingface.co/google/gemma-4-12B-it>
21. <https://deepmind.google/models/gemma/>
22. <https://huggingface.co/google/gemma-4-31B-it>
23. <https://huggingface.co/google/gemma-4-26B-A4B-it>
24. <https://huggingface.co/meta-llama/Llama-4-Maverick-17B-128E-Instruct>
25. <https://dev.meta.ai/llama/models/llama-4>
26. <https://huggingface.co/meta-llama/Llama-4-Scout-17B-16E-Instruct>
27. <https://huggingface.co/mistralai/Mistral-Large-4-1T-A52B>
28. <https://mistral.ai/>
29. <https://huggingface.co/mistralai/Mistral-Medium-3.5-128B>
30. <https://huggingface.co/mistralai/Mistral-Small-4-119B-2603>
31. <https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash-1214>
32. <https://www.deepseek.com/>
33. <https://api-docs.deepseek.com/news/news261214/>
34. <https://www.youtube.com/watch?v=JBfgGwIc8ME>
35. <https://huggingface.co/deepseek-ai/DeepSeek-V4-Pro-0813>
36. <https://huggingface.co/zai-org/GLM-5.4>
37. <https://z.ai>
38. <https://huggingface.co/zai-org/GLM-5.4/raw/main/config.json>
39. <https://huggingface.co/zai-org/GLM-5.4/raw/main/LICENSE>
40. <https://huggingface.co/zai-org/GLM-5.3>
41. <https://huggingface.co/zai-org/GLM-5.3-Flash>
42. <https://huggingface.co/openai/gpt-oss-120b>
43. <https://openai.com/>
44. <https://huggingface.co/openai/gpt-oss-20b>
45. <https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-E2B-BF16>
46. <https://www.nvidia.com/en-us/ai-data-science/foundation-models/nemotron/>
47. <https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-74B-A9B-BF16>
48. <https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-E4B-BF16>
49. <https://huggingface.co/microsoft/Aion-1.0-Instruct-2.3B>
50. <https://www.microsoft.com/en-us/ai>
51. <https://huggingface.co/microsoft/Phi-4-mini-instruct>
52. <https://huggingface.co/moonshotai/Kimi-K3.1-Pro>
53. <https://www.moonshot.ai/>
54. <https://huggingface.co/MiniMaxAI/MiniMax-M3.1-Flash>
55. <https://www.minimax.io/>
56. <https://huggingface.co/XiaomiMiMo/MiMo-V2.6-Pro-MOPD>
57. <https://mimo.xiaomi.com/>
58. <https://huggingface.co/XiaomiMiMo/MiMo-V2.6-Flash-MOPD>
59. <https://huggingface.co/LiquidAI/LFM3-1.7B>
60. <https://www.liquid.ai>
61. <https://huggingface.co/LiquidAI/LFM2.5-24B-A2B>
62. <https://huggingface.co/ibm-granite/granite-4.2-30b>
63. <https://www.ibm.com/granite>
64. <https://huggingface.co/ibm-granite/granite-4.2-8b>
65. <https://huggingface.co/ibm-granite/granite-4.2-3b>
66. <https://huggingface.co/allenai/Olmo-3.1-32B-Instruct>
67. <https://allenai.org>
68. <https://huggingface.co/allenai/Olmo-3-7B-Instruct>
69. <https://huggingface.co/allenai/Olmo-3.1-32B-Think>
70. <https://huggingface.co/nvidia/NVIDIA-Nemotron-3-Ultra-550B-A55B-BF16>
71. <https://huggingface.co/Amazon-FMR/Ergo>
72. <https://huggingface.co/Amazon-FMR>
73. <https://www.aboutamazon.com/amazon-ergo>
74. <https://www.youtube.com/watch?v=J8_B2VlRABk>
75. <https://huggingface.co/tencent/Hy4>
76. <https://huggingface.co/thinkingmachines/Inkling-2-Mini>
77. <https://huggingface.co/thinkingmachines>
78. <https://thinkingmachines.ai/news/inkling-2-mini/>
79. <https://www.youtube.com/watch?v=FL0p-jwyfaM>
80. <https://huggingface.co/allenai/Molmo3-8B>
81. <https://huggingface.co/kitaniai/clover-2>
82. <https://huggingface.co/kitaniai>
83. <https://www.youtube.com/watch?v=uKpI58dOCKQ>
84. <https://huggingface.co/sensenova/SenseNova-Loop-9B>
85. <https://www.sensetime.com/en/>
86. <https://www.youtube.com/watch?v=LRK21JUENKI>
87. <https://huggingface.co/prism-ml/Ternary-Bonsai-2.5-27B-GGUF>
88. <https://huggingface.co/prism-ml>
89. <https://prismml.com/news/bonsai-2-5-27b>
90. <https://www.youtube.com/watch?v=xLAteJlnC70>
91. <https://huggingface.co/baidu/Unlimited-SVG>
92. <https://huggingface.co/baidu>
93. <https://www.youtube.com/watch?v=tSVPksV-oSk>
94. <https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview>
95. <https://mistral.ai/news/mistral-5/>
96. <https://www.youtube.com/watch?v=Upkvd5a09SY>
97. <https://research.meta.ai/blog/muse-glimmer-1-5>
98. <https://ollama.com/library/molmoweb2>
99. <https://ollama.com/library/nemotron-3.5-decision>
100. <https://ollama.com/library/clef-2>
101. <https://github.com/ollama/ollama/releases/tag/v0.40.24>
102. <https://github.com/ollama/ollama/releases>
103. <https://ollama.com/library/d3.1-nano>
104. <https://ollama.com/library/laguna-xs-2.1>
105. <https://poolside.ai/>
106. <https://huggingface.co/nvidia/Nemotron-Labs-Cascade-3-30B-A3B>
107. <https://openmdw.ai/license/1-1/>
108. <https://huggingface.co/LoyalAI/loyal-6gb>
109. <https://huggingface.co/LoyalAI>
110. <https://ollama.com/library/flint-1.1>
111. <https://huggingface.co/RecursiveSI>
112. <https://ollama.com/library/ripple-preview>
113. <https://huggingface.co/thinkingmachines/Inkling-2-Small>
114. <https://ollama.com/library/inkling-2-small>
115. <https://developers.google.com/health-ai-developer-foundations/terms>
116. <https://ollama.com/library/medgemma2>
117. <https://ollama.com/library/pplx-decider>
118. <https://ollama.com/library/autotrust-jev>
119. <https://huggingface.co/tencent/Hy4.1-flash/raw/main/LICENSE>
120. <https://huggingface.co/tencent/Hy4.1-flash>
121. <https://huggingface.co/inclusionAI/Agent-Venus-35BA3B>
122. <https://huggingface.co/inclusionAI/Agent-Venus-125BA6B/raw/main/LICENSE>
123. <https://huggingface.co/inclusionAI/Agent-Venus-125BA6B>
124. <https://www.primeintellect.ai/>
125. <https://www.primeintellect.ai/blog/intellect-4>
126. <https://huggingface.co/PrimeIntellect/INTELLECT-4>
127. <https://huggingface.co/reflection/Beam-1.0-501B-A23B>
128. <https://huggingface.co/nvidia/NVIDIA-Nemotron-Labs-Dory2.0-4B-BF16>
129. <https://huggingface.co/FermionResearch/Neutrino-2>

---

[🏠 홈](../README.md) · [◀ Claude Code, Codex, Copilot과 함께 무료 모델 쓰기](09-with-paid-tools.md) · [NVIDIA GPU에서 모델 실행하기 (Windows, Linux, DGX Spark) ▶](11-local-nvidia.md)

<sub>최종 업데이트 1/2/27. 공개 출처만 사용합니다.</sub>
