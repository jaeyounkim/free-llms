# Part 6: 문제 해결과 대안

뭔가 잘못됐을 때, 또는 Splash를 쓸 수 없을 때를 위한 신규 이용자용 안내: 흔한 증상과 그 해결책의 위치, 더 오래된 Mac을 위한 llama.cpp 경로, 다른 엔진들, 그리고 제거 방법.

- **확인:** 12/17.

## 이 파트 사용법

아래에서 내 증상을 찾으세요. 각 항목에는 짧은 설명과 [04. 문제 해결](../../docs/04-troubleshooting.md)의 해결책 링크가 있으며, 이 문서가 명령어와 모든 알려진 이슈의 최신 상태를 관리합니다 ([04, 알려진 이슈와 상태](../../docs/04-troubleshooting.md#알려진-이슈와-상태)). 한 번에 하나씩 바꾸고, 다른 해결책을 시도하기 전에 티어 기본값으로 되돌아가세요.

## 한국어나 다른 답변에 한자가 섞이는 경우

Qwen4의 토크나이저는 한국어 토큰보다 한자 토큰이 약 여덟 배 더 많아서, 샘플링이 한자 쪽으로 쏠릴 수 있습니다. 가벼운 것부터 시작하는 해결책은 `presence_penalty`를 0으로 유지하고 한 줄짜리 시스템 메시지를 추가하는 것으로 시작해서, 소스 영상이 측정한 LoRA로 끝납니다. 이 LoRA는 속도와 에이전트 점수에서 작은 손해를 보는 대신 한자를 없앴습니다 ([06, 한국어 답변의 한자 혼입](../../docs/06-references.md#한국어-답변-속-한자-1010)). 단계: [04, 답변에 한자가 섞여 나오는 경우](../../docs/04-troubleshooting.md#답변에-한자가-섞여-나오는-경우). 주로 영어로 작업한다면 건너뛰세요.

## 메모리 압박과 매우 느린 답변

Activity Monitor가 노란색이나 빨간색으로 바뀌거나, 답변 하나에 몇 분이 걸린다면 Mac의 메모리가 부족한 것입니다. 필요 없는 것을 닫고, Splash를 더 낮은 `MAX_MEMORY`로 재시작하세요 ([04, 메모리 압박](../../docs/04-troubleshooting.md#메모리-압박)).

## 디스크 용량이 가득 차는 경우

Splash는 약 37GB의 모델 파일과 SSD 상의 KV 캐시 최대 32GiB가 필요합니다. 그래서 preflight 스크립트가 모든 티어에서 약 70GB의 여유 공간을 확인합니다 (이 저장소의 추정치). SSD 캐시를 줄이거나 끌 수 있지만, 작은 Mac에서는 긴 컨텍스트를 희생해야 합니다 ([04, 디스크 용량 부족](../../docs/04-troubleshooting.md#디스크-용량-부족)).

## 긴 에이전트 세션의 루프

먼저 `--kv-format nvfp4`를 추가한 적이 없는지 확인하세요. Qwen4에서는 루프를 일으키고, 해당 이슈는 아직 열려 있습니다. 그다음 effort를 `low`로 유지하고, 에이전트가 더 일찍 요약하게 하세요. 루프는 여러 양자화에 걸쳐 보고되므로, 더 작은 파일로 바꾸는 것은 해결책이 아닙니다 ([04, 루프](../../docs/04-troubleshooting.md#루프)).

## 200k 토큰을 넘어서면 느려지는 경우

Splash 1.8.1은 200k 토큰을 넘어서면 디코드 속도가 절반으로 줄었지만, 12/15에 1.8.2에서 재테스트한 결과 고쳐진 것으로 나타났습니다. 먼저 Splash를 업그레이드하세요 ([04, 200k에서 느려짐](../../docs/04-troubleshooting.md#200k에서-느려짐)).

## 도구 호출이 실패하는 경우

대부분의 보고 뒤에는 두 가지 미해결 이슈가 있습니다. 모델이 도구 호출 뒤 턴을 끝내지 못하는 경우가 있고, llama.cpp가 파라미터가 여러 개인 도구에 빈 인자를 보낼 수 있습니다. Splash를 통해서라면 도구를 `"strict": true`로 표시하면 인자가 스키마를 벗어나지 않게 됩니다 ([04, 도구 호출 실패](../../docs/04-troubleshooting.md#도구-호출-실패)).

## Splash가 시작되지 않거나 모델을 언로드하는 경우

- `splash: command not found`, 지원되지 않는 Mac, 또는 포트 8000이 이미 사용 중: [04, 서버가 시작되지 않음](../../docs/04-troubleshooting.md#서버가-시작되지-않음). 다른 포트를 쓰려면 `PORT=8001`로 시작하고 클라이언트도 그 포트를 가리키게 하세요.
- 모델이 한동안 후 언로드됨: 시작 스크립트는 이미 모델을 로드된 상태로 유지합니다. `splash serve`를 직접 실행한다면 [04, 모델이 계속 로드된 상태로 유지되지 않음](../../docs/04-troubleshooting.md#모델이-계속-로드된-상태로-유지되지-않음)을 참고하세요.
- 소스 영상이 쓴 정확히 그 Splash 1.7.7을 원한다면: [04, 1.7.7로 돌아가기](../../docs/04-troubleshooting.md#177로-돌아가기).

## M1이나 M2, 또는 더 오래된 macOS에서 llama.cpp 쓰기

Splash는 M3 이상 칩과 macOS 26.4 이상이 필요합니다. llama.cpp는 어떤 Apple Silicon Mac에서도 동작하고, 같은 종류의 OpenAI 호환 API를 서빙하며, 모델에 내장된 MTP 헤드로 추가 속도를 내는 Unsloth의 GGUF 파일을 씁니다. 설치, 다운로드, 서버 명령, 각 플래그가 하는 일은 [03, llama.cpp](../../docs/03-alternatives.md#llamacpp)에 있습니다.

사람들이 자주 걸려 넘어지는 두 가지:

- **포트.** 현재 `llama-server`는 기본적으로 포트 9931을 쓰므로, 가이드의 명령어는 `--port 8080`을 명시적으로 설정합니다.
- **24GB Mac**은 `UD-Q4_K_XL` 대신 더 작은 파일인 `UD-IQ4_XS`를 씁니다.

Claude Code는 llama.cpp에 직접 연결할 수 있습니다: [Mac 모범 사례, Claude Code를 로컬 서버에 연결하기](../../docs/mac-best-practices.md#claude-code를-로컬-서버에-연결하기).

## 다른 엔진들

이미 다른 도구를 쓰고 있나요? [03. 대체 엔진](../../docs/03-alternatives.md)이 각각의 모델 이름, 설정, 공개된 속도를 제공합니다.

- **MLX (mlx-lm):** Unsloth의 혼합 정밀도 4비트 빌드를 쓰세요. 직접 만든 평범한 4비트 변환으로 대체하지 마세요 ([03, MLX](../../docs/03-alternatives.md#mlx)).
- **Ollama:** 명령어 하나, 37GB 다운로드이므로 48GB 이상이 필요합니다(추정치) ([03, Ollama](../../docs/03-alternatives.md#ollama)).
- **LM Studio:** 내장 서버가 있는 데스크톱 앱으로, 0.4.31 (12/9) 이상을 쓰세요. Bionic은 LM Studio의 오픈 모델용 에이전트인 별도 앱입니다. Splash에서 Qwen4를 돌리려면 Bionic 1.2.6 이상을 쓰세요 ([03, LM Studio](../../docs/03-alternatives.md#lm-studio)).
- **oMLX:** macOS 15 이상에서 동작하며 레이어별 임베딩 테이블을 SSD로 오프로드할 수 있습니다 ([03, oMLX](../../docs/03-alternatives.md#omlx)).
- **LiteRT-LM:** 16GB와 24GB Mac을 위한 단일 파일 빌드입니다 ([03, LiteRT-LM](../../docs/03-alternatives.md#litert-lm)).

서로 다른 Mac과 설정의 속도를 나란히 보려면: [03, 속도 한눈에 보기](../../docs/03-alternatives.md#속도-한눈에-보기). 모든 엔진의 현재 버전(12/17 기준 Splash 1.8.2, Ollama v0.40.24, oMLX 0.8.6rc2, mlx-lm 0.32.2, llama.cpp v1.2.0): [Mac 모범 사례, 엔진 버전](../../docs/mac-best-practices.md#엔진-버전).

## 제거하기

전부 제거하는 데는 Homebrew 명령어 두 개와 휴지통으로 옮기는 몇 개의 폴더로 충분합니다. Hugging Face 캐시 속 모델과 드래프트, `~/Library`에 있는 Splash 자체 폴더, 런처들이 작성한 에이전트 설정, 그리고 이 가이드 자체입니다. 정확한 목록: [01, 11단계: 제거하기](../../docs/01-setup-step-by-step.md#11단계-제거하기).

## 해결됐는지 확인하는 방법

- Splash가 `Ready`에 도달하고 `scripts/smoke_test.sh`가 `PASS`로 끝납니다.
- 답변이 나오는 동안 Memory Pressure가 초록색을 유지합니다.
- llama.cpp에서는 `http://127.0.0.1:8080/v1/models`가 모델 id를 반환합니다.
- 내 클라이언트가 연결 오류, 루프, 도구 오류 없이 답합니다.

이것으로 시리즈가 끝납니다. 이제부터는 [Qwen4 가이드](../../README.md)가 참고 자료입니다.

---

- **이전:** [Part 5: 튜닝과 일상 사용](05-tuning-and-daily-use.md)
- **다음:** [블로그 목록](../README.md)으로 돌아가기
