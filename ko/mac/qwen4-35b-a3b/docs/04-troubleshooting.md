# 04. 문제 해결

Qwen4 설정이 오작동하는 모든 사람을 위해: 증상을 찾으세요. 각 해결책은 그것이 바꾸는 단계를 링크합니다. 이 페이지는 알려진 이슈의 상태와 버전 고정도 함께 관리합니다.

- **Checked:** 12/17.

## 알려진 이슈와 상태

12/17 기준 상태입니다. 각 이슈의 경위는 [06, Splash 버전](06-references.md#splash-버전-648)에 있습니다.

- **권장 Splash: 1.8.2 (12/14) 이상**, 기본 INT8 KV 캐시 사용. 이유: [01, 왜 1.8.2인가](01-setup-step-by-step.md#182를-쓰는-이유).
- [incoai/splash#1127](https://github.com/incoai/splash/issues/1127): `--kv-format nvfp4`를 쓰면 150k~426k 컨텍스트에서 에이전트 턴이 루프에 빠집니다. **열림**, 댓글 없음.
  - 해결: `--kv-format nvfp4`를 사용하지 마세요. 시작 스크립트는 INT8 기본값을 유지합니다.
- [incoai/splash#1225](https://github.com/incoai/splash/issues/1225): 1.8.1에서 200k 토큰을 넘으면 디코드가 절반으로 줄어듭니다. **열림.**
  - 다른 이용자(CarloArpini)가 12/15에 1.8.2(M3 Ultra)로 재테스트하고 "저희 쪽에서는 1.8.2로 완전히 고쳐진 것 같다"고 썼습니다.
- [incoai/splash#1300](https://github.com/incoai/splash/issues/1300) (지켜볼 항목): 12/17에 올라온 **열린 보고**이며, 아직 메인테이너가 확인하지 않았습니다.
  - 보고 내용: 길고 도구 호출이 많은 에이전트 대화에서 Qwen4가 계획 텍스트("I need to investigate this further. Let me check the details.")를 답변에 써 넣습니다. INT8 KV와 추론 강도(effort) `high`를 쓴 Splash 1.7.8~1.8.2에서 관찰되었습니다.
  - 제보자는 이를 Splash 버전이 아니라 Qwen4로의 전환과 연결 짓고 있습니다.
- [QwenLM/Qwen4#16](https://github.com/QwenLM/Qwen4/issues/16): 모델이 도구 호출 후 가끔 턴을 종료하지 않습니다. **열림** (12/4부터).
- [ggml-org/llama.cpp#34529](https://github.com/ggml-org/llama.cpp/issues/34529): 매개변수가 여러 개인 도구가 빈 인자를 받습니다. **열림, 이견 있음**: 메인테이너가 공식 Qwen4 체크포인트에서 재현하지 못했습니다.
  - 자세한 내용: [엔진별 알려진 이슈, llama.cpp](#llamacpp-metal).
- [incoai/splash#1264](https://github.com/incoai/splash/issues/1264): M3 Max에서 `oQ4h-mtp`가 `oQ4e-mtp`보다 훨씬 느립니다. 자세한 내용: [03, oMLX](03-alternatives.md#omlx).

## 엔진별 알려진 이슈 (Ollama, LM Studio, mlx-lm, llama.cpp)

Splash 이외 엔진에 특정된 이슈이며, 12/17 기준 공개 페이지에서 확인했습니다. 엔진별 설치 명령어: [03, 대체 엔진](03-alternatives.md).

### Ollama

- `qwen4:35b-a3b`가 존재하려면 **Ollama 0.40.21**(12/4) 이상이 필요합니다 ([릴리스](https://github.com/ollama/ollama/releases/tag/v0.40.21), [모델 태그](https://ollama.com/library/qwen4/tags)).
- 생성이 정상 종료되었지만 모델이 닫는 `</think>` 태그를 내보내지 않으면, Ollama는 전체 답변을 `thinking`으로 반환하고 `content`는 비워둡니다. **열림**, 0.40.21 ([ollama/ollama#20230](https://github.com/ollama/ollama/issues/20230)).
- 모델의 추론 텍스트 자체에 `</think>` 문자열이 그대로 들어있으면, Ollama가 그 지점에서 분리하면서 눈에 보이는 답변에 `</think>`가 섞여 들어갑니다. **열림**, 0.40.22 ([ollama/ollama#20440](https://github.com/ollama/ollama/issues/20440)).
- MLX 러너는 약 2k 토큰이 넘는 컨텍스트에서 충돌했습니다(Metal 컴파일러 중단, HTTP 500 또는 스트림 잘림으로 나타남). 0.40.21 이후 **해결됨**: 최신 릴리스로 업데이트하세요 ([ollama/ollama#20173](https://github.com/ollama/ollama/issues/20173)).
- MLX 러너에서 `OLLAMA_NUM_PARALLEL`을 1보다 크게 설정해 여러 요청을 동시에 처리하면 두 대화의 컨텍스트가 섞일 수 있습니다. **열림**, 0.40.21, MLX 러너에서만. 해결: `OLLAMA_NUM_PARALLEL=1`로 설정하거나 `-nvfp4` 태그 대신 GGUF 태그를 받으세요 ([ollama/ollama#20402](https://github.com/ollama/ollama/issues/20402)).
- 가로로 넓은(landscape) 이미지는 가끔 확신에 찬 엉뚱한 답을 받습니다. 같은 이미지를 정사각형이나 세로로 자르면 제대로 읽힙니다. **열림, 이견 있음**: 메인테이너가 재현하지 못했습니다 ([ollama/ollama#20206](https://github.com/ollama/ollama/issues/20206)).

### LM Studio와 mlx-engine

- MLX에서 Qwen4 툴 사용을 하려면 **LM Studio 0.4.31**(12/9) 이상과 `lms runtime update --all`이 필요합니다 ([변경 로그](https://lmstudio.ai/changelog/lmstudio)).
- 0.4.30 이하에서는 MLX 엔진이 도구를 호출하는 대신 원문 그대로의 도구 호출 텍스트(`<tool_call><function=...>`)를 반환했습니다. GGUF는 영향을 받지 않았습니다. **0.4.31에서 해결됨** ([lmstudio-ai/lmstudio-bug-tracker#2738](https://github.com/lmstudio-ai/lmstudio-bug-tracker/issues/2738)).
- 한 시간 이상 지속되는 병렬 에이전트 세션은 Metal 버퍼 한도 오류로 MLX 엔진을 충돌시키고 모델을 언로드할 수 있습니다. 이후 요청은 HTTP 400을 받습니다. **열림**, 0.4.31, MLX 엔진 빌드 `app-mlx-generate-mac14-arm64@46`, 8비트 MTP와 `--parallel 4`에서 관찰됨 ([lmstudio-ai/lmstudio-bug-tracker#2759](https://github.com/lmstudio-ai/lmstudio-bug-tracker/issues/2759)).
  - 해결: 서버를 주기적으로 재시작하거나 `--parallel` 값을 낮추세요.
- 메모리가 빠듯한 Mac(22GB 이하)에서는 로드 전에 GPU wired 메모리 한도를 올리세요: [Mac 모범 사례, 메모리와 wired 한도](mac-best-practices.md#메모리와-wired-한도).
- 일반 4비트 MLX 빌드([mlx-community/Qwen4-35B-A3B-4bit](https://huggingface.co/mlx-community/Qwen4-35B-A3B-4bit))는 oMLX에서 대부분의 프롬프트에서 루프에 빠집니다. 해결: 일반 4비트 패키지 대신 혼합 정밀도 빌드(`oQ4e`/`oQ6e`)를 사용하세요 ([토론 #2](https://huggingface.co/mlx-community/Qwen4-35B-A3B-4bit/discussions/2)).
- 어떤 현재 MLX 빌드도 비디오 입력을 지원하지 않습니다. 이미지 입력은 mlx-vlm 기반 빌드에서만 동작합니다 ([lmstudio-ai/mlx-engine](https://github.com/lmstudio-ai/mlx-engine)).

### mlx-lm

- 메인라인 mlx-lm(PyPI 배포판)은 아직 Qwen4를 지원하지 않습니다. 로드하면 `ValueError: Model type qwen4_moe not supported`가 발생합니다. 패치는 아직 병합되지 않은 두 개의 열린 PR, [ml-explore/mlx-lm#2140](https://github.com/ml-explore/mlx-lm/pull/2140)(텍스트)과 [#2141](https://github.com/ml-explore/mlx-lm/pull/2141)(이미지)입니다.
  - 직접 사용하려면: `pip install -U git+https://github.com/ml-explore/mlx-lm.git@refs/pull/2141/head`(가상 환경 안에서). 이 가이드의 MLX 경로는 대신 Unsloth의 패치를 사용해 이 문제를 피합니다 ([03, MLX](03-alternatives.md#mlx)).
- 이 PR 브랜치의 비전 변환은 MTP 헤드를 제외하며 비디오 입력을 지원하지 않습니다 ([mlx-community/Qwen4-35B-A3B-4bit 모델 카드](https://huggingface.co/mlx-community/Qwen4-35B-A3B-4bit)).
- `--max-kv-size` 없이 `mlx_lm.server`를 실행하면 Mac 메모리 대부분을 wired로 잡아, 에이전트 세션 컨텍스트가 약 58k 토큰을 넘으면 커널 패닉이 발생할 수 있었습니다. **mlx-lm 0.31.0에서 해결됨** ([ml-explore/mlx-lm#883](https://github.com/ml-explore/mlx-lm/issues/883)).
  - 0.31.0에서 `--max-kv-size`와 캐시 크기 제한이 추가되었습니다. 긴 에이전트 세션에서는 `--max-kv-size`를 지정하세요.
- 아키텍처의 `gated_delta_update`에 readout scale이 빠져 있어 수정 전에는 출력이 일관성 없이(약 11배 너무 크게) 나왔습니다. **`main`에서 해결됨** ([ml-explore/mlx-lm#1798](https://github.com/ml-explore/mlx-lm/issues/1798)); mlx-lm 체크아웃을 최신으로 유지하세요.
- 모델의 `sanitize()` 단계가 가중치 이름을 바꾸면 모듈별 양자화 오버라이드가 조용히 무시될 수 있으며, 이는 라우터와 비전을 bf16으로 유지하는 Qwen4의 혼합 정밀도 방식에 영향을 줍니다. **열림** ([ml-explore/mlx-lm#1924](https://github.com/ml-explore/mlx-lm/issues/1924)).
- 유니파이드 메모리 wired 한도 해결책은 여기도 적용됩니다: [Mac 모범 사례, 메모리와 wired 한도](mac-best-practices.md#메모리와-wired-한도).

### llama.cpp (Metal)

- **12/3 이후 빌드**([빌드 b12969](https://github.com/ggml-org/llama.cpp/releases/tag/b12969), 네이티브 지원 최초 버전)가 필요합니다. 그렇지 않으면 `unknown pre-tokenizer 'qwen4'` 오류가 납니다.
- 매개변수가 2개 이상인 도구는 빈 인자를 받을 수 있습니다. **열림, 이견 있음** ([ggml-org/llama.cpp#34529](https://github.com/ggml-org/llama.cpp/issues/34529)).
  - 메인테이너 aldehir는 공식 Qwen4 체크포인트에서 재현하지 못했고, 정식 가중치가 아니라 서드파티 변환본에 국한된 문제로 보고 있습니다.
- 비전을 쓰려면 별도의 프로젝터 파일(`mmproj-BF16.gguf`)이 필요하며 `llama-mtmd-cli --mmproj ... --image ...`로 사용합니다. Unsloth의 기본 변환본은 이 파일을 따로 받지 않으면 텍스트 전용입니다 ([Unsloth 가이드](https://unsloth.ai/docs/models/qwen4)).
- 한 백엔드 비교에서 동일 양자화 수준의 Qwen3.6보다 출력이 더 많이 흔들렸습니다. Vulkan 대 CPU 비교로 보고되었고, Metal에 특정된 것인지는 아직 확인되지 않았습니다. **열림** ([ggml-org/llama.cpp#34491](https://github.com/ggml-org/llama.cpp/issues/34491)).
- 양자화 품질에 대한 커뮤니티 의견: 동적 양자화(Unsloth)는 쉬운 작업에서는 IQ2~IQ3까지 버티지만, 길거나 어려운 작업에서는 성능이 떨어지며 이 저하는 백엔드에 따라 다릅니다 ([토론 #65](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF/discussions/65)). 이 가이드 자체의 양자화 정확도 표: [06, 양자화 정확도](06-references.md#양자화-정확도-812).
- GPU wired 메모리 한도는 여기도 적용됩니다: [Mac 모범 사례, 메모리와 wired 한도](mac-best-practices.md#메모리와-wired-한도).

## 답변에 한자가 섞여 나오는 경우

- 증상: 한국어(또는 다른 비영어) 답변에 한자가 섞여 나옵니다.
- 원인: 토크나이저에 한글 토큰보다 한자 토큰이 약 8배 더 많아서, 샘플링이 한자 쪽으로 쏠립니다. 근거: [06, 한국어 답변 속 한자](06-references.md#한국어-답변-속-한자-1010).
- 해결 방법(가벼운 것부터):
  1. 사고(thinking) 모드에서 `presence_penalty`를 0으로 유지하세요. 시작 스크립트는 이 값을 설정하지 않으며, [Qwen 모델 카드](https://huggingface.co/Qwen/Qwen4-35B-A3B)는 값이 높으면 언어가 섞일 수 있다고 경고합니다.
  2. 시스템 메시지를 추가하세요: "Answer only in Korean."
  3. [LPFchan/Qwen4-35B-A3B-Multilingual-Fix-LoRA](https://huggingface.co/LPFchan/Qwen4-35B-A3B-Multilingual-Fix-LoRA) (17.7MiB)를 적용하세요. 소스 영상에서 한자가 섞인 한국어 답변은 적용 전 11개 중 7개, 적용 후 0개였고, 디코드는 149에서 144 tok/s로, 에이전트 점수는 7.22에서 6.41로 떨어졌습니다.
  4. 한국어 전용 커뮤니티 변형: [jaymunsh/qwen4-35b-a3b-ko-langfix](https://github.com/jaymunsh/qwen4-35b-a3b-ko-langfix) (MLX 4비트 병합, 이 저장소에서 테스트하지 않음).
- 주로 영어로 작업한다면 이 수정은 건너뛰세요.

## 메모리 압박

- 증상: 스와핑 또는 매우 느린 응답. Activity Monitor가 노란색 또는 빨간색 메모리 압박을 표시하고, 응답 하나에 몇 분씩 걸립니다.
- 해결: 메모리 상한을 2~4G 낮추고 재시작하세요. 예를 들어 64GB Mac에서 `MAX_MEMORY=30G scripts/splash_start.sh` (기본값 34G). 티어별 기본값: [02, 티어 선택](02-tiers-32-48-64-128.md#티어-선택); 설정 자체: [01, 6단계](01-setup-step-by-step.md#6단계-서버-시작하기).
  - 소스 영상에서는 상한 없는 64GB Mac이 759k 토큰 입력에서 느렸습니다. 슬라이드는 답변 하나에 262초, 내레이션은 26초라고 합니다 ([06, 소스 영상](06-references.md#소스-영상)).
- 필요 없는 브라우저 탭과 앱을 닫으세요. 같은 메모리를 공유합니다.
- 스왑 확인: `sysctl vm.swapusage`.
- Splash 대신 llama.cpp, MLX, mlx-lm을 직접 실행한다면 GPU wired 메모리 한도를 엔진별로 올리세요: [엔진별 알려진 이슈](#엔진별-알려진-이슈-ollama-lm-studio-mlx-lm-llamacpp)와 [Mac 모범 사례, 메모리와 wired 한도](mac-best-practices.md#메모리와-wired-한도).

## 디스크 용량 부족

- Splash는 모델 파일로 약 37GB, 여기에 SSD에 최대 32GiB의 KV 캐시가 추가로 필요합니다.
- 확인: `df -h ~`. 모든 티어에서 약 70GB의 여유 공간을 유지하세요 (이 가이드의 추정치: 37GB 다운로드에 SSD KV 캐시 최대 32GiB를 더한 값). preflight 스크립트가 이를 확인합니다.
- SSD KV 캐시 줄이기: `scripts/splash_start.sh --max-cache-disk 16G` (또는 끄려면 `0`). 값을 고르는 규칙: [01, 선택적 플래그](01-setup-step-by-step.md#선택적-플래그).

## 루프

- 증상: 긴 에이전트 세션에서 루프 또는 반복되는 추론.
- 추론 강도(reasoning effort)를 시작 스크립트의 기본값인 `low` (`EFFORT=low`)로 유지하세요. 이는 OpenAI Chat과 Responses 클라이언트에 적용되며, Claude Code는 요청마다 자체 thinking을 설정합니다.
  - `high`로 올렸는데 에이전트가 이제 루프에 빠진다면 `low`로 되돌리세요. `low`에서 실패하거나 재시도가 더 많다면 `high`를 쓰세요. 추론 강도 안내: [01, 추론 강도](01-setup-step-by-step.md#추론-강도-reasoning-effort).
- `--kv-format nvfp4`를 사용하고 있지 **않은지** 확인하세요 ([#1127](#알려진-이슈와-상태)).
- 에이전트에서 더 일찍 요약하세요 (Hermes의 `compression.threshold`).
- 루프는 작은 양자화뿐 아니라 여러 양자화에서 보고됩니다.
  - [Discussion #32](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF/discussions/32)는 UD-Q4_K_XL, 450k 컨텍스트의 UD-IQ4_XS, 그리고 Q5와 Q6 양자화에서도 루프를 보고합니다.
  - Unsloth의 자체 가이드는 작은 양자화일수록 루프에 더 취약하다고 설명합니다 ([unsloth.ai/docs/models/qwen4](https://unsloth.ai/docs/models/qwen4)).
- "Let me check the details." 같은 계획 텍스트가 답변에 새는 것은 별도의 열린 보고입니다: [#1300](#알려진-이슈와-상태).
- 일반 4비트 MLX 빌드(Splash 아님)에서의 루프: [엔진별 알려진 이슈, LM Studio와 mlx-engine](#lm-studio와-mlx-engine).

## 200k에서 느려짐

- 증상: 200k 토큰을 넘으면 디코드가 느려집니다.
- 원인: 1.8.1의 [incoai/splash#1225](https://github.com/incoai/splash/issues/1225); 12/15에 1.8.2로 재테스트한 결과 고쳐졌음을 확인했습니다 ([상태](#알려진-이슈와-상태)).
- 해결: `brew update && brew upgrade splash`로 업그레이드하세요.
- 사양이 낮은 Mac에서는, Splash의 [서버 문서](https://github.com/incoai/splash/blob/main/docs/server.md)에 설명된 대로 메모리 압박 시 KV가 SSD로 spill되며, 이 역시 긴 컨텍스트에서 디코드를 느리게 만듭니다.

## 도구 호출 실패

- 모델이 도구 호출 후 턴을 종료하지 않습니다: [QwenLM/Qwen4#16](https://github.com/QwenLM/Qwen4/issues/16), 열림.
- llama.cpp가 매개변수가 여러 개인 도구에 빈 인자를 넘깁니다. 열림, 이견 있음: [엔진별 알려진 이슈, llama.cpp](#llamacpp-metal).
- Mac의 LM Studio: 0.4.31이 MLX에서 Qwen4 도구 사용 문제를 고쳤습니다 ([03, LM Studio](03-alternatives.md#lm-studio)).
- Ollama를 포함한 엔진별 전체 목록: [엔진별 알려진 이슈](#엔진별-알려진-이슈-ollama-lm-studio-mlx-lm-llamacpp).

## 서버가 시작되지 않음

- `splash: command not found`: `brew install incoai/tap/splash`를 실행한 뒤 새 터미널을 여세요.
- M3 이상 칩과 macOS 26.4 이상이 필요합니다 (`sw_vers -productVersion`). M1이나 M2에서는 llama.cpp를 사용하세요 ([03, llama.cpp](03-alternatives.md#llamacpp)).
- 포트가 이미 사용 중: `PORT=8001 scripts/splash_start.sh`로 다른 포트에서 시작하세요 (기본값은 8000입니다).

## 모델이 계속 로드된 상태로 유지되지 않음

- 증상: 모델이 한참 후 언로드됩니다.
- 시작 스크립트는 이미 `--idle-release off`를 전달하므로 모델이 계속 로드된 상태로 유지됩니다.
- `splash serve`를 직접 실행한다면, Splash는 기본적으로 유휴 10분 후 메모리를 해제합니다 ([서버 문서](https://github.com/incoai/splash/blob/main/docs/server.md)). 계속 로드하려면 `--idle-release off`를 추가하세요.

## 1.7.7로 돌아가기

- 소스 영상은 Splash 1.7.7을 사용했습니다. 실행하려면:
  - [1.7.7 릴리스](https://github.com/incoai/splash/releases/tag/1.7.7) (12/5)에서 `Splash-1.7.7.dmg` (앱) 또는 `splash-1.7.7-arm64-macos26.tar.gz` CLI tarball을 다운로드하고 `SHA256SUMS`로 검증하세요.
  - CLI tarball의 경우: 압축을 푼 `splash` 바이너리를 `/opt/homebrew/bin/splash`로 복사해 Homebrew로 설치된 것을 대체하세요. 그래야 `scripts/splash_start.sh`가 이 바이너리를 실행합니다. `splash --version`으로 확인하세요.
  - 1.7.7을 Homebrew로 설치했다면, `brew pin splash`로 업그레이드를 막으세요.
- Sparkle(앱의 업데이터)은 두 번째 실행 시 자동으로 업데이트를 확인할지 물어봅니다. 아니요라고 답하세요. 이를 위한 별도의 설정 토글은 문서화되어 있지 않습니다 ([Splash docs/package.md](https://github.com/incoai/splash/blob/main/docs/package.md)).

---

- **이전:** [03. 대체 엔진](03-alternatives.md)
- **다음:** [05. 어떤 Mac을 고를까](05-hardware.md)
