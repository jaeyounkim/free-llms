# Part 0: 시리즈 개요

새로 시작할지 고민하는 분들을 위해: 이 시리즈가 무엇을 만드는지, 무엇이 필요한지, 그리고 어떻게 성공을 확인하는지 설명합니다.

- **확인:** 12/17.

## 이 시리즈가 어디로 데려가는지

Mac 한 대로 시작해서 그 위에서 Qwen4-35B-A3B를 실행하는 것으로 끝납니다: 로컬 서버, 브라우저의 채팅 페이지, 그리고 원한다면 클라우드 서비스 대신 그 서버와 대화하는 코딩 에이전트까지. 모델은 내 Mac에서 실행되며 `http://127.0.0.1:8000`에서 응답합니다 ([모델 README, 이 가이드로 얻는 것](../../README.md#이-가이드로-얻는-것)).

[Part 3](03-first-run.md)가 끝날 때쯤이면 로컬 API를 통해 모델을 테스트해 본 상태가 됩니다. Part 4부터 6까지는 도구를 연결하고, 설정을 일상적인 습관으로 바꾸고, 문제가 생겼을 때 할 일을 다룹니다.

## 필요한 것

- **최근 Mac.** 이 시리즈가 사용하는 엔진인 Splash는 M3 이상 칩과 macOS 26.4 이상이 필요합니다.
- **메모리.** 최소 24GB, 32GB 이상 권장.
  - 더 작은 Mac도 방법이 있습니다: [03. 대체 엔진](../../docs/03-alternatives.md)에 24GB용 llama.cpp `UD-IQ4_XS` 파일([다운로드](../../docs/03-alternatives.md#다운로드))과 16GB용 LiteRT-LM 빌드([LiteRT-LM](../../docs/03-alternatives.md#litert-lm))가 나와 있습니다.
- **디스크.** 모든 티어에서 첫 다운로드와 Splash의 SSD 캐시를 위해 약 70GB의 여유 공간이 필요합니다 (이 가이드의 추정치).
- **접근 권한.** 이 시리즈가 참조하는 모든 것(스크립트, 설정, 문서)은 이 가이드의 `mac/qwen4-35b-a3b/` 폴더에 있으며, 공개되어 있어 누구나 자유롭게 쓸 수 있습니다.
- **터미널 사용 경험.** 명령어를 붙여넣고 Homebrew로 소프트웨어를 설치하게 됩니다.

정확한 확인 방법: [01, 0단계: Mac 확인하기](../../docs/01-setup-step-by-step.md#0단계-mac-확인하기). M1 또는 M2 Mac이거나 macOS가 26.4보다 낮다면 곧바로 [Part 6](06-troubleshooting-and-alternatives.md)으로 가세요.

## 각 Part의 내용

- [Part 1](01-why-local-and-which-mac.md): 이 모델이 왜 Mac에 맞는지, 그리고 어떤 경로가 내 Mac에 맞는지.
- [Part 2](02-install.md): 점검을 마친 Mac과 설치된 Splash.
- [Part 3](03-first-run.md): 실행 중인 서버와 통과한 스모크 테스트.
- [Part 4](04-coding-agents-and-apps.md): 연결된 코딩 에이전트, 다른 앱, 또는 내 Python 코드.
- [Part 5](05-tuning-and-daily-use.md): 일상적인 시작과 중지, 알아둘 만한 설정, 그리고 속도 측정.
- [Part 6](06-troubleshooting-and-alternatives.md): 해결책, 다른 엔진, 그리고 제거.

## 걸리는 시간

Part 2와 3는 약 15분의 직접 작업 시간과, 약 37GB의 다운로드가 필요합니다 ([01, 시작하기 전에](../../docs/01-setup-step-by-step.md#시작하기-전에)). 다운로드 시간은 인터넷 연결 속도에 따라 다릅니다.

## 성공했는지 확인하는 방법

Part 3가 끝날 때:

- 서버 탭에 `Ready`가 출력됩니다.
- 스모크 테스트가 `PASS`로 끝납니다.
- `http://127.0.0.1:8000`을 열면 Splash의 채팅 페이지가 나타납니다.

중간에 뭔가 실패하면, [Part 6](06-troubleshooting-and-alternatives.md)에 짧은 버전이, [04. 문제 해결](../../docs/04-troubleshooting.md)에 모든 해결책이 있습니다.

---

- **이전:** [블로그 목차](../README.md)
- **다음:** [Part 1: 로컬이 좋은 이유와 내 Mac 확인하기](01-why-local-and-which-mac.md)
