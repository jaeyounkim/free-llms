# Part 2: 설치

새로 시작하는 이용자를 위해: Mac을 점검하고, 도구를 설치하고, 이 가이드를 받고, Splash를 설치하는 과정을, 정확한 명령어로 바로 연결되는 링크와 함께 단계별로 안내합니다.

- **확인:** 12/17.

## 이 파트에서 하는 일

설정 가이드 01의 0단계부터 5단계까지, 짧은 단계 여섯 개를 진행합니다. 명령어는 [01. 단계별 Mac 설정](../../docs/01-setup-step-by-step.md)에 있으며, 이 파트는 각 단계가 무엇을 위한 것이고 무엇을 확인해야 하는지 설명합니다. Part 2와 Part 3를 합치면 약 15분의 직접 작업 시간이 걸리며, 여기에 Part 3에서의 첫 다운로드가 더해집니다.

미리 준비할 것: 내 Mac 로그인 비밀번호(Homebrew가 묻습니다). 이 파트가 참조하는 스크립트, 설정, 문서는 이 가이드의 [`mac/qwen4-35b-a3b/`](../../README.md) 폴더에 있으며, 아래 "이 가이드 받기"에서 받습니다. 계정은 필요 없습니다.

## 내 Mac 확인하기 (01 0단계)

Apple 메뉴 > 이 Mac에 관하여에서 칩, 메모리, macOS 버전을 볼 수 있습니다. 터미널을 선호한다면 01에 칩, 메모리, macOS 버전, 여유 디스크를 확인하는 한 줄짜리 명령어 네 개가 있습니다.

필요한 것은 간단히: M3 이상 칩, macOS 26.4 이상, 최소 24GB 메모리(32GB 이상 권장), 모든 티어에서 약 70GB의 여유 공간입니다. 전체 목록은 [01, 0단계](../../docs/01-setup-step-by-step.md#0단계-mac-확인하기)에 있습니다. M1이나 M2, 또는 더 오래된 macOS라면 [Part 6](06-troubleshooting-and-alternatives.md)으로 이동하세요.

## 터미널 열기 (01 1단계)

Cmd+Space를 누르고 `Terminal`을 입력한 뒤 Return을 누릅니다. 지금부터 탭 두 개를 열어 두고 사용합니다. 하나는 서버를 실행하고, 다른 하나는 그 외 모든 작업을 합니다. Cmd+T로 두 번째 탭을 엽니다([01, 1단계](../../docs/01-setup-step-by-step.md#1단계-터미널-열기)).

## Homebrew 설치하기 (01 2단계)

Homebrew는 나머지 모든 것을 설치해 주는 패키지 매니저입니다. `brew --version`이 이미 버전을 출력한다면 이 단계는 건너뛰세요.

그렇지 않다면 [01, 2단계](../../docs/01-setup-step-by-step.md#2단계-homebrew-설치하기)의 설치 명령어를 붙여넣으세요. 이 과정에서 `git`이 포함된 Apple Command Line Tools도 함께 설치될 수 있습니다. 끝나면 "Next steps"가 출력되는데, 거기 적힌 줄들을 실행한 뒤 `brew --version`이 동작하는지 확인하세요.

## 이 가이드 받기 (01 3단계)

`scripts/`, `configs/hermes-config.yaml`, `docs/`를 `qwen4-35b-a3b`라는 이름의 폴더에 내려받고, 그 폴더로 `cd`하세요([01, 3단계](../../docs/01-setup-step-by-step.md#3단계-이-가이드-받기)).

이후의 모든 명령어는 `qwen4-35b-a3b`에서 실행됩니다. 새 터미널 탭에서는 먼저 그 경로로 `cd`하세요.

## preflight 확인 실행하기 (01 4단계)

`scripts/preflight.sh`는 내 Mac을 읽기만 할 뿐 아무것도 바꾸지 않습니다. 칩, 메모리, macOS 버전, 여유 디스크, 내 티어, 그 티어에 맞는 정확한 시작 명령어를 출력하고, 마지막에 상태 줄로 끝납니다([01, 4단계](../../docs/01-setup-step-by-step.md#4단계-preflight-확인-실행하기)):

- `Status: ok`: 계속 진행합니다.
- `Status: low_disk`: 공간을 좀 더 확보하고 다시 실행합니다. 모든 티어에서 약 70GB를 확인합니다.
- `Status: splash_unsupported`: 내 Mac이 Splash를 실행할 수 없으므로 [Part 6](06-troubleshooting-and-alternatives.md)을 이용하세요.

## Splash 설치하기 (01 5단계)

Splash는 `brew install incoai/tap/splash`로 자체 Homebrew tap에서 설치됩니다. `splash --version`으로 확인하면 1.8.2 이상이 출력되어야 합니다. 이미 설치되어 있다면 `brew update && brew upgrade splash`를 실행하세요([01, 5단계](../../docs/01-setup-step-by-step.md#5단계-splash-182-설치하기)).

왜 최소 1.8.2여야 하는가: 1.8.1은 200k 토큰을 넘어가면 디코드가 느려졌는데, 12/15에 1.8.2를 재테스트한 결과 이 문제가 고쳐진 것으로 확인되었습니다. 이유 전체와 절대 추가하면 안 되는 플래그 한 가지는 [01, 1.8.2를 쓰는 이유](../../docs/01-setup-step-by-step.md#182를-쓰는-이유)에 있으며, 최신 이슈 상태는 [04, 알려진 이슈와 상태](../../docs/04-troubleshooting.md#알려진-이슈와-상태)에 있습니다. 소스 영상은 1.7.7을 사용했으니, 그 설정을 원한다면 [04, 1.7.7로 돌아가기](../../docs/04-troubleshooting.md#177로-돌아가기)를 참고하세요.

## 문제가 생겼다면

- `brew: command not found`: Homebrew의 "Next steps" 줄을 실행한 뒤 새 터미널 탭을 엽니다.
- preflight가 `ok`가 아님: 위의 상태 줄을 따라 조치합니다.
- `splash --version`이 1.8.2보다 낮음: `brew update && brew upgrade splash`를 실행합니다.

`brew --version`과 `splash --version`이 모두 동작하고 preflight가 `ok`를 출력하면, 서버를 시작할 준비가 된 것입니다.

---

- **이전:** [Part 1: 로컬이 좋은 이유와 내 Mac 확인하기](01-why-local-and-which-mac.md)
- **다음:** [Part 3: 첫 실행](03-first-run.md)
