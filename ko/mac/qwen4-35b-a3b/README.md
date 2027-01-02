# Mac에서 Qwen4-35B-A3B 실행하기 (24GB~128GB)

Apple Silicon Mac에서 Qwen4-35B-A3B를 로컬로 실행하려는 분을 위해: 이게 무엇인지, 어떤 엔진을 쓸지, 어떻게 시작하는지, 각 세부사항이 어디에 있는지 안내합니다.

- **마지막 확인:** 12/17.
- 이 사이트의 [Apple Silicon Mac 가이드](../../docs/13-local-mac.md)의 일부이며, 이 폴더는 그 페이지의 세부 레퍼런스와 원본 벤치마크 데이터입니다. 이 문서는 비공식 커뮤니티 가이드이며, 모든 속도 수치는 공식, 커뮤니티, 이 가이드, 추정치 중 하나로 표기되어 있습니다.

## 이 가이드로 얻는 것

- **모델:** [Qwen4-35B-A3B](https://huggingface.co/Qwen/Qwen4-35B-A3B) (공식 모델 카드).
  - Apache 2.0, 12/4 공개 ([QwenLM/Qwen4](https://github.com/QwenLM/Qwen4)).
  - Mixture of Experts: 총 파라미터 35B, 토큰당 활성 파라미터 약 3B여서 디코딩이 빠릅니다.
  - 네이티브 1M 토큰 컨텍스트, 비전 입력, thinking 및 non-thinking 모드.
- **엔진:** [Splash](https://github.com/incoai/splash).
  - 메모리에 들어가지 않는 부분을 SSD에서 스트리밍하기 때문에, 24GB나 32GB Mac에서도 구동할 수 있습니다.
- **API:** `http://127.0.0.1:8000/v1`에서 동작하는 OpenAI 호환 서버와, http://127.0.0.1:8000 의 채팅 페이지.

## 어떤 엔진을 사용할까

- **권장: Splash**, M3 이상 Mac, macOS 26.4 이상.
  - 같은 Mac으로 oMLX와 비교한 커뮤니티 소스 영상의 테스트에서도(커뮤니티, Splash 1.7.7) 가장 빨랐습니다: [06, 엔진 벤치마크](docs/06-references.md#엔진-벤치마크-500).
- **M1/M2 Mac, 또는 macOS 26.4 미만:** Splash는 실행되지 않습니다. llama.cpp를 사용하세요([03, llama.cpp](docs/03-alternatives.md#llamacpp)). 모델이 메모리에 들어간다면 Ollama도 됩니다([03, Ollama](docs/03-alternatives.md#ollama)): 이 저장소의 자체 측정에서는 Ollama가 더 빨랐습니다([Mac 가이드](../../docs/13-local-mac.md#저희-자체-테스트-m5-pro에서-qwen4-35b-a3b-121826)).
- 이 선택의 이유와 다른 엔진들의 속도: [01, 시작하기 전에](docs/01-setup-step-by-step.md#시작하기-전에)와 [03. 대체 엔진](docs/03-alternatives.md).

## 빠른 시작

Terminal이나 Homebrew가 처음이신가요? 대신 복사해서 붙여넣는 가이드를 따라 하세요: [01. 단계별 Mac 설정](docs/01-setup-step-by-step.md). 먼저 이 폴더를 받으세요([01, 3단계](docs/01-setup-step-by-step.md#3단계-이-가이드-받기)). 아래 명령어는 모두 이 폴더(`mac/qwen4-35b-a3b/`)에서 실행합니다.

1. Mac을 확인하세요: `scripts/preflight.sh` ([01 4단계](docs/01-setup-step-by-step.md#4단계-preflight-확인-실행하기)).
   - 최소 24GB 메모리가 필요하며, 32GB 이상을 권장합니다.
   - 모든 티어에서 약 70GB의 여유 SSD 공간이 필요합니다 (이 가이드의 추정치).
2. Splash 설치: `brew install incoai/tap/splash`, 1.8.2 버전 이상 ([01 5단계](docs/01-setup-step-by-step.md#5단계-splash-182-설치하기)).
3. 시작: `scripts/splash_start.sh` ([01 6단계](docs/01-setup-step-by-step.md#6단계-서버-시작하기)).
   - 내 Mac의 메모리 용량에 맞는 설정을 자동으로 선택합니다.
   - 최초 실행 시 약 37GB를 다운로드합니다 (파일 크기 기준 추정치).
4. 테스트: `WAIT=3600 scripts/smoke_test.sh`를 실행하면 `PASS`가 출력됩니다 ([01 7단계](docs/01-setup-step-by-step.md#7단계-스모크-테스트)).
5. 사용하기 ([01 8단계](docs/01-setup-step-by-step.md#8단계-에이전트와-앱-연결하기)).
   - 채팅 페이지: http://127.0.0.1:8000.
   - 코딩 에이전트: `splash claude`, `splash codex` 또는 `splash opencode`.

AI 에이전트에게 대신 시키려면 다음과 같이 지시하세요: **"Follow mac/qwen4-35b-a3b/AGENT_SETUP.md in this guide."** ([AGENT_SETUP.md](AGENT_SETUP.md)).

## 알려진 이슈

- Splash 고유 이슈와 권장 버전: [04, 알려진 이슈와 상태](docs/04-troubleshooting.md#알려진-이슈와-상태).
- 다른 엔진(Ollama, LM Studio/mlx-engine, mlx-lm, llama.cpp)의 이슈: thinking 모드 파싱, 도구 호출, 충돌, 메모리, 비전과 양자화 공백, 최소 버전: [04, 엔진별 알려진 이슈](docs/04-troubleshooting.md#엔진별-알려진-이슈-ollama-lm-studio-mlx-lm-llamacpp).

## 설정 고르기

시작 스크립트는 다음 값을 사용합니다. 티어별 전체 표, 속도, 주의사항: [02, 티어 고르기](docs/02-tiers-32-48-64-128.md#티어-선택).

| Mac 메모리 | 시작 설정 |
|---|---|
| 24GB | `--max-memory 16G --max-context 128K` (이 가이드의 선택; 느림, SSD에서 스트리밍) |
| 32GB | `--max-memory 24G --max-context 200K` (상한은 커뮤니티 소스 영상 기준, 약 60~75 tok/s, 소스 영상 추정치) |
| 48GB | `--max-memory 34G --max-context 512K` (이 가이드의 선택) |
| 64GB | `--max-memory 34G --max-context 1M` (커뮤니티 소스 영상의 설정) |
| 128GB | `--max-memory 64G --max-context 1M` (이 가이드의 선택), 또는 llama.cpp UD-Q6_K / UD-Q8_K_XL ([03](docs/03-alternatives.md#llamacpp)) |

## 읽는 순서

1. [01. 단계별 Mac 설정](docs/01-setup-step-by-step.md): 초기 상태의 Mac부터 복사해서 붙여넣는 설정, 시작 스크립트의 모든 플래그와 그 이유, 에이전트, 제거.
2. [02. Mac 메모리 용량별 설정 (24GB~128GB)](docs/02-tiers-32-48-64-128.md): 티어 표와 티어별 주의사항.
3. [03. 대체 엔진](docs/03-alternatives.md): llama.cpp, MLX, Ollama, LM Studio, oMLX, LiteRT-LM.
4. [04. 문제 해결](docs/04-troubleshooting.md): 알려진 Splash 이슈, 답변에 한자가 섞이는 문제, 메모리 압박, 루프, 툴 콜.
5. [05. 어떤 Mac을 고를까](docs/05-hardware.md): Mac 칩과 메모리 용량별 공개 속도 수치를 차트로 정리.
6. [벤치마크](benchmarks/README.md): 이 가이드의 측정값과 직접 측정하는 방법.
7. [06. 참고 자료](docs/06-references.md): 소스 영상의 데이터와 모든 출처 링크.
8. 더 긴 설명형 안내(설치, 첫 실행, 코딩 에이전트, 튜닝, 문제 해결): [blog/qwen4-on-mac/](blog/qwen4-on-mac/).

## 저장소 구조

- `scripts/preflight.sh`: 읽기 전용 Mac 점검; 티어와 설정을 출력합니다 (에이전트용 `--json`).
- `scripts/splash_start.sh`: 해당 티어의 설정으로 Splash를 시작합니다.
- `scripts/smoke_test.sh`: API가 응답하는지 확인합니다.
- `scripts/run_bench.sh`: Splash의 벤치마크 클라이언트로 속도를 측정합니다 ([benchmarks](benchmarks/README.md#5-본인-환경에서-실행하기)).
- `configs/hermes-config.yaml`: 긴 컨텍스트를 위한 Hermes 에이전트 설정.

## 참고사항

- **소스 영상:** [32GB 맥 미니에 Qwen4 올리는 법 | 메모리가 모자라면 SSD를 씁니다](https://www.youtube.com/watch?v=JKGuj0O2bT8), Drive Tech Odyssey, 12/15. 데이터: [06, 소스 영상](docs/06-references.md#소스-영상).
- **보안:** Splash는 127.0.0.1에서만 대기합니다. API 키 인증은 기본적으로 꺼져 있지만 `--api-key` 또는 `SPLASH_API_KEY`로 사용할 수 있습니다 ([Splash 서버 문서](https://github.com/incoai/splash/blob/main/docs/server.md#network-and-authentication)). 포트를 네트워크에 노출하지 마세요: [프라이버시와 인증](docs/mac-best-practices.md#프라이버시와-인증).

---

- **이전:** [Mac에서 로컬 LLM 실행하기: 현재 권장 사항](docs/mac-best-practices.md)
- **다음:** [01. 단계별 Mac 설정](docs/01-setup-step-by-step.md)
