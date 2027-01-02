# AGENT_SETUP: AI 에이전트용 작업 지침서

AI 코딩 에이전트(Claude Code, Codex, Cursor 등)가 자신이 실행 중인 Mac에 Qwen4-35B-A3B를 설치할 때 참고하는 문서입니다. 무엇을 실행하고, 무엇을 점검하고, 언제 멈춰야 하는지 설명합니다.

- **확인:** 12/17.

사람이 "AGENT_SETUP.md를 따라줘"라고 말합니다. 각 단계는 자신이 자동화하는 [01. 단계별 Mac 설정](docs/01-setup-step-by-step.md#0단계-mac-확인하기)의 단계를 명시합니다. 명령어의 이유가 필요하면 해당 단계를 읽으세요.

## 에이전트 규칙

- 단계를 순서대로 실행하세요. 어떤 단계의 점검이 실패하면 멈추고 보고하세요.
- `sudo`를 실행하기 전, 무언가를 삭제하기 전, 그리고 디스크 점검에서 경고가 있었다면 3단계의 대용량 다운로드 전에는 반드시 사람에게 확인하세요.
- 모든 명령은 이 폴더에서 실행합니다. 이 폴더가 아직 이 Mac에 없다면 먼저 받고([01, 3단계](docs/01-setup-step-by-step.md#3단계-이-가이드-받기)), `mac/qwen4-35b-a3b`로 `cd`하세요.
- 전체 실행 동안 하나의 포트만 사용하세요: Splash는 8000, llama.cpp 분기는 8080.
  - 사람이 다른 포트를 원하면 `export PORT=<port>`를 한 번 실행하고, 백그라운드 서버를 포함한 이후 모든 단계를 같은 셸에서 실행하세요.
- API 키 인증은 사람이 요청하지 않는 한 꺼진 상태로 두세요. Splash는 기본적으로 꺼져 있으며, `--api-key` 또는 `SPLASH_API_KEY`로 켤 수 있습니다([Splash 서버 문서](https://github.com/incoai/splash/blob/main/docs/server.md#network-and-authentication)).

## 1단계: 사전 점검(Preflight)

[01, 0단계](docs/01-setup-step-by-step.md#0단계-mac-확인하기)와 [01, 4단계](docs/01-setup-step-by-step.md#4단계-preflight-확인-실행하기)를 자동화합니다.

```bash
scripts/preflight.sh          # add --json for machine-readable output
```

- 종료 코드:
  - `0`: Splash 실행 준비 완료. 계속 진행합니다.
  - `1`: 실행 불가(Apple Silicon이 아니거나 RAM이 24GB 미만). 멈추고 보고하세요.
  - `2`: 디스크 공간 부족. 사람에게 약 70GB까지 공간을 확보하라고 알려준 뒤(모든 tier에 대한 이 가이드의 추정치) 다시 실행하세요.
  - `3`: Splash 미지원(M1/M2 칩 또는 macOS 26.4 미만). 2~4단계 대신 [llama.cpp 분기](#llamacpp-분기-m1m2-또는-macos-264-이전)를 사용하세요.
- `Tier` 값(24, 32, 48, 64, 128 중 하나)을 기록해 두세요. 이후 단계에서 사용합니다.

## 2단계: Splash 설치

[01, 5단계](docs/01-setup-step-by-step.md#5단계-splash-182-설치하기)를 자동화합니다.

```bash
command -v brew || { echo "Install Homebrew first: https://brew.sh"; exit 1; }
brew install incoai/tap/splash   # already installed: brew update && brew upgrade splash
splash --version
```

- `brew`가 없다면 멈추고 사람에게 Homebrew 설치를 요청하세요([01, 2단계](docs/01-setup-step-by-step.md#2단계-homebrew-설치하기)). 비밀번호가 필요합니다.
- 점검: 버전이 **1.8.2 이상**인지 확인하세요.
- 소스 영상에서 고정했던 1.7.7 버전은 사람이 요청한 경우에만 사용합니다([04, 1.7.7 고정 버전 실행하기](docs/04-troubleshooting.md#177로-돌아가기)).

## 3단계: 서버 시작

[01, 6단계](docs/01-setup-step-by-step.md#6단계-서버-시작하기)를 자동화합니다. 최초 실행 시 약 37GB의 모델 파일을 다운로드합니다(파일 크기로 계산한 추정치).

```bash
nohup scripts/splash_start.sh <tier> > ~/splash.log 2>&1 &
echo $! > ~/splash.pid
```

- 이후 단계와 같은 셸에서 실행하세요. 다운로드 중에는 `~/splash.log`를 지켜보세요.
- 사람이 요청하는 경우에만 사용하는 재정의 값: 환경 변수 `MAX_MEMORY`, `MAX_CONTEXT`, `EFFORT`, `PORT`, 예: `MAX_MEMORY=22G scripts/splash_start.sh 32`.
  - `splash serve`의 추가 플래그는 tier 뒤에 붙입니다. 예: `scripts/splash_start.sh 32 --offline`.
- `--kv-format nvfp4`는 추가하지 **마세요**([04, 루프](docs/04-troubleshooting.md#루프)).

## 4단계: 스모크 테스트

[01, 7단계](docs/01-setup-step-by-step.md#7단계-스모크-테스트)를 자동화합니다.

```bash
WAIT=3600 scripts/smoke_test.sh   # polls http://127.0.0.1:${PORT:-8000} for up to an hour
```

- 점검: 마지막 줄이 `PASS`인지 확인하세요.
- 이 스크립트는 API 키를 보내지 않습니다. 사람이 키를 켜 둔 경우 `/v1/models`에서 실패합니다. 이때는 직접 확인하세요:
  - `curl -s -H "Authorization: Bearer $SPLASH_API_KEY" http://127.0.0.1:${PORT:-8000}/v1/models`.
- 채팅 페이지는 `http://127.0.0.1:${PORT:-8000}`에 있다고 사람에게 알려주세요.
- 모델이 응답하는 동안 Activity Monitor의 메모리 압박(Memory Pressure)을 지켜봐 달라고 사람에게 요청하세요.
  - 노란색이나 빨간색이면: 서버를 멈추고 `MAX_MEMORY`를 2~4G 낮춘 뒤 재시작하세요([04, 메모리 압박](docs/04-troubleshooting.md#메모리-압박)).

## 5단계: 코딩 에이전트 연결

[01, 8단계](docs/01-setup-step-by-step.md#8단계-에이전트와-앱-연결하기)를 자동화합니다. 3단계의 서버가 실행 중이어야 합니다.

```bash
splash claude     # Claude Code
splash codex      # Codex CLI
splash opencode   # OpenCode
splash hermes     # Hermes agent
splash pi         # pi
```

- 각 에이전트는 먼저 설치되어 있어야 합니다. 설치 명령은 [01, 코딩 에이전트](docs/01-setup-step-by-step.md#코딩-에이전트)를 참고하세요.
- Hermes: `splash hermes`가 프로필을 작성합니다. [01, Hermes 압축](docs/01-setup-step-by-step.md#hermes-압축)의 압축 블록을 추가하세요. 수동 설정: [configs/hermes-config.yaml](configs/hermes-config.yaml).
- 그 외 OpenAI 호환 도구([01, 그 외 OpenAI 호환 도구](docs/01-setup-step-by-step.md#그-외-openai-호환-도구)).
- 에이전트의 컨텍스트 길이는 해당 tier의 `--max-context` 값으로 맞추세요([02, tier 선택하기](docs/02-tiers-32-48-64-128.md#티어-선택)). `splash` 실행기는 이를 자동으로 처리합니다.

## llama.cpp 분기 (M1/M2 또는 macOS 26.4 이전)

사전 점검이 `3`으로 종료되면 2~4단계 대신 이 과정을 사용하세요. 명령과 설정은 [03, llama.cpp](docs/03-alternatives.md#llamacpp)에 있습니다.

1. `command -v brew`가 성공해야 합니다(실패 시 2단계와 동일하게 멈추세요). 그 후 `brew install llama.cpp`를 실행하고 `llama-server --version`을 확인하세요.
2. 이후 실행에 사용할 셸에서 `export PORT=8080`(또는 사람이 원하는 포트)을 실행하세요.
3. 여유 디스크 공간(preflight가 출력합니다)이 사람의 RAM에 맞는 GGUF 파일을 담을 만큼 되는지 확인하세요. 파일 크기는 [Unsloth 저장소 페이지](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF/tree/main)에 있습니다. preflight가 말하는 70GB는 Splash용 수치입니다.
4. [03, llama.cpp](docs/03-alternatives.md#llamacpp)에 설명된 대로 GGUF를 다운로드하고 `llama-server`를 시작하되, 다음을 변경하세요:
   - `--port 8080` 대신 `--port "$PORT"`.
   - 사람의 RAM에 맞는 [03, 컨텍스트 크기](docs/03-alternatives.md#컨텍스트-크기---ctx-size)의 `--ctx-size`.
   - 3단계와 마찬가지로 로그를 남기며 백그라운드로 실행: `nohup llama-server ... > ~/llama.log 2>&1 &`.
5. 스모크 테스트: `WAIT=3600 scripts/smoke_test.sh`. 점검: 마지막 줄이 `PASS`인지 확인하세요.
6. 5단계의 `splash` 실행기는 사용할 수 없습니다. 베이스 URL `http://127.0.0.1:$PORT/v1`로 에이전트를 연결하고, 에이전트의 컨텍스트 길이를 사용한 `--ctx-size` 값으로 맞추세요.

## 6단계: 사람에게 보고

- 칩, RAM, tier, 사용한 `splash_start.sh` 명령줄(또는 `llama-server` 명령).
- Splash 또는 llama.cpp 버전.
- 스모크 테스트 결과와 소요 시간.
- 경고 사항(디스크, 메모리 압박 등).

## 추가 사항

- 한국어 또는 그 외 비영어 답변: [04, 한자(Chinese characters)](docs/04-troubleshooting.md#답변에-한자가-섞여-나오는-경우).
- tier별로 더 빠르거나 고품질의 설정: [02](docs/02-tiers-32-48-64-128.md).
- 서버 중지: `kill "$(cat ~/splash.pid)"`([01, 9단계](docs/01-setup-step-by-step.md#9단계-일상-사용)).
- 속도 측정: [01, 10단계](docs/01-setup-step-by-step.md#10단계-벤치마크-선택-사항)와 [benchmarks, 본인 환경에서 실행하기](benchmarks/README.md#5-본인-환경에서-실행하기).
- 제거: [01, 11단계](docs/01-setup-step-by-step.md#11단계-제거하기). 무언가를 휴지통으로 옮기기 전에 사람에게 확인하세요.

---

[Mac에서 Qwen4-35B-A3B 실행하기](README.md)로 돌아가기.
