# 03. 대체 엔진

Splash를 실행할 수 없거나 다른 엔진을 선호하는 독자를 위해: llama.cpp, MLX, Ollama, LM Studio, oMLX, LiteRT-LM의 명령어, 설정, 측정된 속도.

- **Checked:** 12/17.

## Splash를 떠나야 할 때

- **M1 또는 M2 칩, 또는 macOS 26.4 이전 버전:** Splash는 M3 이상 칩과 macOS 26.4 이상이 필요합니다 ([Splash README](https://github.com/incoai/splash)). 모든 Apple Silicon Mac에서 동작하는 [llama.cpp](#llamacpp)를 쓰거나, macOS 15 이상이면 [oMLX](#omlx)를 쓰세요.
- **16GB Mac:** Splash의 24GB 권장 사양 ([02, 티어 선택](02-tiers-32-48-64-128.md#티어-선택)) 미만입니다. [LiteRT-LM](#litert-lm)을 시도하세요.
- **이미 다른 도구를 쓰고 있다면:** 아래 각 절에 모델 이름, 설정, 공개된 속도 수치가 있습니다. 현재 엔진 버전은 [Mac 모범 사례, 엔진 버전](mac-best-practices.md#엔진-버전)에 있습니다.

## 속도 한눈에 보기

서로 다른 Mac, 엔진 버전, 설정에서 나온 디코드 속도이므로 일대일로 비교할 수 없습니다. Splash 자체 수치는 [06, 엔진 벤치마크](06-references.md#엔진-벤치마크-500)와 [05, 한눈에 고르기](05-hardware.md#한눈에-고르기)를 참고하세요.

| 엔진 | 디코드 속도 (라벨, 출처) |
|---|---|
| llama.cpp | 91.2 tok/s, MTP 사용 시 118.5 (코드 프롬프트), M5 Max 128GB (공식, [Unsloth](https://unsloth.ai/docs/models/qwen4)) |
| MLX (mlx-lm) | 69~75 tok/s, M5 Max 128GB (공식, [Unsloth](https://unsloth.ai/docs/models/qwen4)) |
| Ollama 0.40.21 | 약 90 tok/s, M5 Max 64GB (커뮤니티, [eppser/qwen4-mac-bench](https://github.com/eppser/qwen4-mac-bench)) |
| LM Studio | 98.5 tok/s, M5 Max, RAM 명시 안 됨 (커뮤니티, [ai-on-mac.com](https://ai-on-mac.com/articles/qwen4-35b-a3b-mac-en/)) |
| oMLX 0.8.5 | 127~178 tok/s, 40코어 M5 Max, RAM 명시 안 됨 (커뮤니티, [llmcheck.net](https://llmcheck.net/blog/qwen4-35b-a3b-mac-ollama-omlx-lm-studio/)) |
| LiteRT-LM | 43.7 tok/s(16GB M6 Mac mini)에서 60.3 tok/s(M5 Max, 메모리 제한 없음)까지 (커뮤니티, [LiteRT-LM](#litert-lm)) |

## llama.cpp

모든 Apple Silicon Mac과 macOS 버전에서 동작합니다. 별도 표기가 없으면 출처는 [Unsloth Qwen4 가이드](https://unsloth.ai/docs/models/qwen4#run-qwen4-in-llama-cpp)입니다.

### 설치

- Metal로 llama.cpp를 빌드하거나 ([빌드 문서](https://github.com/ggml-org/llama.cpp/blob/master/docs/build.md)), `brew install llama.cpp` ([Homebrew formula](https://formulae.brew.sh/formula/llama.cpp))를 사용하세요.
- Qwen4 지원이 포함된 빌드를 사용하세요: [PR #33626](https://github.com/ggml-org/llama.cpp/pull/33626) (12/3 병합) 또는 그 이후.

### 다운로드

- 사용하는 Mac에 맞는 양자화를 고르세요.
  - 24GB에는 `UD-IQ4_XS`, 32GB 이상에는 `UD-Q4_K_XL` (Unsloth).
  - 128GB에는 `UD-Q6_K` 또는 `UD-Q8_K_XL` (Unsloth가 아니라 이 가이드의 추천).
- 아래 명령은 `UD-Q4_K_XL`을 사용합니다. 24GB Mac이라면 (폴더명과 파일명 모두) `UD-IQ4_XS`로 바꾸세요.

```bash
brew install python
"$(brew --prefix)/bin/python3" -m venv ~/hf-venv
~/hf-venv/bin/pip install -U huggingface_hub
~/hf-venv/bin/hf download unsloth/Qwen4-35B-A3B-GGUF \
  --include "UD-Q4_K_XL/*" --include "mmproj-BF16.gguf" \
  --local-dir unsloth/Qwen4-35B-A3B-GGUF
```

### 서버 실행

```bash
llama-server \
  --model unsloth/Qwen4-35B-A3B-GGUF/UD-Q4_K_XL/Qwen4-35B-A3B-UD-Q4_K_XL-00001-of-00002.gguf \
  --mmproj unsloth/Qwen4-35B-A3B-GGUF/mmproj-BF16.gguf \
  --load-mode mmap --lazy-mode on \
  -ot per_layer_token_embd=CPU \
  --temp 1.0 --top-p 0.95 --top-k 20 --min-p 0.0 \
  --spec-type draft-mtp --spec-draft-n-max 2 \
  --ctx-size 65536 \
  --jinja --port 8080
```

- 각 플래그의 역할:
  - `-ot per_layer_token_embd=CPU`는 Unsloth가 Engram 테이블이라고 부르는 레이어별 임베딩(PLE) 테이블을 GPU 메모리 밖에 둡니다.
  - `--spec-type draft-mtp --spec-draft-n-max 2`는 내장 MTP 헤드를 켭니다. 모든 Unsloth GGUF에 포함되어 있습니다.
  - `--jinja`는 도구 호출에 필요한 모델 자체의 채팅 템플릿을 사용합니다. 현재 llama-server는 이를 기본으로 켜두므로 ([server README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)) 이 플래그는 있어도 무해합니다.
  - `--port 8080`은 의도적으로 지정한 것입니다. llama-server 자체의 기본 포트는 9931입니다 ([server README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)).
- MTP 속도:
  - Unsloth, M5 Max 128GB (공식): MTP 미사용 시 91.2 tok/s, n-max 1(코드 프롬프트) 사용 시 118.5, n-max 3에서 118.8.
- Claude Code는 llama-server와 직접 통신할 수 있습니다: [Mac 모범 사례, Claude Code를 로컬 서버에 연결하기](mac-best-practices.md#claude-code를-로컬-서버에-연결하기)를 참고하세요.
- 1비트와 2비트 양자화(UD-IQ1_S, UD-IQ1_M, UD-IQ2_XXS)의 경우 Unsloth는 `--min-p 0.01 --presence-penalty 1.5`를 제안합니다.

### 컨텍스트 크기 (`--ctx-size`)

- 시작값 (이 가이드의 추정치이며 공개된 수치가 아닙니다).
  - 24GB와 32GB Mac에서는 `--ctx-size 65536`.
  - 48GB 이상에서는 `--ctx-size 131072`.
- Activity Monitor의 메모리 압박이 녹색을 유지하는 동안만 값을 올리세요.
- 에이전트의 컨텍스트 길이도 같은 값으로 설정하세요.

### 메모리

- 더 작거나 더 높은 정밀도의 PLE(Engram) 테이블 크기: BF16 40.96GB, Q8_0 21.76GB, Q5_1 15.36GB, IQ4_NL 11.52GB ([Unsloth](https://unsloth.ai/docs/models/qwen4#switching-the-engram-in-unsloth)).
- Unsloth 메모리 가이드 (RAM과 VRAM 합산, 또는 통합 메모리).

| 양자화 | 필요 메모리 |
|---|---|
| 1비트 | 10~11GB |
| 2비트 | 12~16GB |
| 3비트 | 17~19GB |
| 4비트 | 21~25GB |
| 5비트 | 26~28GB |
| 6비트 | 29~31GB |
| 8비트 | 40.5GB (PLE 테이블은 SSD에) |

- 위 수치는 PLE 테이블을 SSD에 남겨둔 Unsloth GGUF 크기입니다. 전체 다운로드는 더 큽니다 (UD-Q6_K 50.9GB, UD-Q8_K_XL 62.3GB) ([Unsloth](https://unsloth.ai/docs/models/qwen4)).
- 64GB와 128GB Mac에서는 llama.cpp와 MLX의 GPU wired-memory 한도를 높일 수 있습니다: [Mac 모범 사례, 메모리와 wired 한도](mac-best-practices.md#메모리와-wired-한도)를 참고하세요.

## MLX

Unsloth의 MLX 빌드를 사용하는 Apple의 mlx-lm. 출처: [Unsloth Qwen4 가이드, MLX 섹션](https://unsloth.ai/docs/models/qwen4#mlx-run-on-mac).

- Unsloth의 혼합 정밀도 빌드를 사용하세요: [unsloth/Qwen4-35B-A3B-MLX-4bit](https://huggingface.co/unsloth/Qwen4-35B-A3B-MLX-4bit) (34.0GB).
- 로드 전에 Unsloth의 패치가 필요합니다.
  - `from mlx_qwen4_moe import patch_qwen4_moe; patch_qwen4_moe()`.
  - [모델 카드](https://huggingface.co/unsloth/Qwen4-35B-A3B-MLX-4bit)에 따르면, Unsloth 저장소의 `studio/backend/core/inference/`에 있는 `mlx_qwen4_moe.py`를 스크립트 옆에 두어야 합니다.
- 속도, Unsloth, M5 Max 128GB (공식).
  - 512토큰 프롬프트: 디코드 75 tok/s, 프리필 2,711 tok/s, 최대 메모리 35.0GB.
  - 4,096토큰 프롬프트: 디코드 69 tok/s, 프리필 3,977 tok/s, 최대 메모리 36.2GB.
- 직접 평범한 `mlx_lm.convert -q`로 4비트를 만들지 **마세요**: KL divergence가 0.3356으로 Unsloth 빌드의 0.0432보다 훨씬 높아 품질이 훨씬 나쁩니다 ([모델 카드](https://huggingface.co/unsloth/Qwen4-35B-A3B-MLX-4bit)).
- 가장 적합한 환경: 여유 있게 동작하는 64GB와 128GB Mac. 모델 카드에 따르면 Unsloth Desktop이 PLE 테이블을 SSD로 오프로드할 수 있어 4비트 빌드가 24GB에서도 동작합니다.
- 메인라인 mlx-lm(PyPI 배포판)은 아직 자체적으로 Qwen4를 지원하지 않습니다. 위의 Unsloth 패치가 이 가이드의 해결책입니다. 이슈 상세: [04, mlx-lm](04-troubleshooting.md#mlx-lm).

## Ollama

- Qwen4 지원은 Ollama [v0.40.21](https://github.com/ollama/ollama/releases/tag/v0.40.21)에서 추가되었습니다 (공식 릴리스 노트).
- 실행: `ollama run qwen4:35b-a3b`. 37GB 다운로드이므로 ([ollama.com/library/qwen4/tags](https://ollama.com/library/qwen4/tags)), 48GB 이상 Mac을 사용하세요(이 가이드의 추정치).
- 속도: M5 Max 64GB에서 약 90 tok/s, Ollama 0.40.21로 측정 (커뮤니티, [eppser/qwen4-mac-bench](https://github.com/eppser/qwen4-mac-bench)).
  - 0.40.21보다 새 버전: [v0.40.23](https://github.com/ollama/ollama/releases/tag/v0.40.23) (12/14)은 "Apple silicon에서 더 빠른 Qwen4"를 추가했으므로 (공식 릴리스 노트), 0.40.21 수치는 이제 낮을 수 있습니다. 이 저장소는 M5 Pro 64GB의 Ollama 0.40.23에서 150 tok/s를 측정했습니다([자체 측정, 12/18/26](../../../docs/13-local-mac.md#저희-자체-테스트-m5-pro에서-qwen4-35b-a3b-121826)). 측정 전에 업데이트하세요. v0.40.24(12/17/26)는 드래프트 모델과 함께 Qwen4를 불러올 때 나던 충돌을 고쳤습니다([릴리스 노트](https://github.com/ollama/ollama/releases/tag/v0.40.24)).
- 주의: 한 이용자는 Ollama의 기본값이 24GB Mac을 멈추게 했다고 보고했습니다 (커뮤니티, [dev.to](https://dev.to/vladimir_beskorovainyi/run-qwen-4-locally-ollama-defaults-froze-my-24-gb-mac-llamacpp-ran-it-at-5-tokens-a-second-2gk4)).

## LM Studio

- LM Studio는 OpenAI 호환 서버를 갖춘 데스크톱 앱입니다. Bionic은 별도 앱으로, LM Studio의 오픈 모델용 에이전트입니다 ([lmstudio.ai/bionic](https://lmstudio.ai/bionic)).
- 모델: `qwen/qwen4-35b-a3b`, 최소 22GB ([llmcheck.net](https://llmcheck.net/blog/qwen4-35b-a3b-mac-ollama-omlx-lm-studio/)).
- LM Studio 0.4.31 (12/9) 이상을 사용하세요 ([changelog](https://lmstudio.ai/changelog/lmstudio)).
  - Qwen4 35B-A3B의 기본 GPU 오프로드를 개선했습니다.
  - Mac에서 MLX를 이용한 Qwen4 도구 사용 문제를 고쳤습니다.
- 속도: M5 Max에서 98.5 tok/s, RAM 명시 안 됨 (커뮤니티, [ai-on-mac.com](https://ai-on-mac.com/articles/qwen4-35b-a3b-mac-en/), 12/5).
- Bionic은 Splash 위에서 Qwen4를 실행할 수 있습니다. Bionic 1.2.6 이상을 사용하세요.
  - 1.2.5 (12/5)는 macOS에서 Splash용 Qwen4-35B-A3B GGUF와 MLX 모델 선택을 추가했고, Qwen4 35B-A3B GGUF 모델의 "Keep model in memory"를 기본으로 껐습니다 ([changelog](https://lmstudio.ai/changelog/bionic-v1.2.5)).
  - 1.2.6 (12/9)은 일부 Qwen4 GGUF 모델이 macOS의 Splash에서 로드되지 않던 문제를 고치고 Qwen4 메모리 검사를 더 정확하게 했습니다 ([changelog](https://lmstudio.ai/changelog/bionic-v1.2.6)).
- Claude Code를 LM Studio에 연결하기: [Mac 모범 사례, Claude Code를 로컬 서버에 연결하기](mac-best-practices.md#claude-code를-로컬-서버에-연결하기).

## oMLX

- macOS 15 이상이 필요합니다 ([oMLX README](https://github.com/jundot/omlx)).
- 속도: 40코어 M5 Max에서 127~178 tok/s, RAM 명시 안 됨, oMLX 0.8.5로 측정 (커뮤니티, [llmcheck.net](https://llmcheck.net/blog/qwen4-35b-a3b-mac-ollama-omlx-lm-studio/)이 수집한 다섯 세션). 더 새로운 oMLX 빌드도 있지만 ([releases](https://github.com/jundot/omlx/releases)) 이 테스트에는 포함되지 않았습니다.
- PLE 테이블을 SSD로 오프로드할 수 있으며, 그러면 상주 가중치는 약 22GB입니다 ([llmcheck.net](https://llmcheck.net/blog/qwen4-35b-a3b-mac-ollama-omlx-lm-studio/)).
- 한 Mac에서의 Splash 대 oMLX: 소스 영상은 oMLX 0.8.5를 Splash 1.7.7과 비교 측정했습니다 ([06, 엔진 벤치마크](06-references.md#엔진-벤치마크-500)).
- 추가 커뮤니티 수치(YouTube):
  - 2023년형 M2 Ultra 64GB, oMLX 0.8.5, MTP를 사용한 `oQ4e-mtp` 양자화: 4K 컨텍스트에서 최대 122.73 tok/s ([GeekLab AI](https://www.youtube.com/watch?v=3Vi6NfyW3bo), 12/5).
  - 전문가를 SSD로 오프로드한 약 400건의 커뮤니티 oMLX 실행: 48GB M5 Pro는 약 86 tok/s, 24GB는 약 22 ([The 10x Stack](https://www.youtube.com/watch?v=XR2gV-EE9HQ), 12/16).
- M3에서 oQh와 oQe 빌드 비교:
  - 128GB M3 Max, Splash 1.8.2, 동일한 DFlash2 draft: `oQ4h-mtp`는 디코드 101.5 tok/s, `oQ4e-mtp`는 154.7 (커뮤니티 보고 [incoai/splash#1264](https://github.com/incoai/splash/issues/1264), 12/16, 열림, 아직 메인테이너 답변 없음).
  - M3 Max만 측정되었습니다. M3 Mac에서는 oQh 빌드를 고르기 전에 둘을 비교해 보세요.

## LiteRT-LM

- Hugging Face의 한 커뮤니티 글 (12/15, `litert-community` 조직)이 [litert-community/Qwen4-35B-A3B](https://huggingface.co/litert-community/Qwen4-35B-A3B)에 단일 파일 LiteRT-LM 빌드를 공개했습니다. 16GB와 24GB Mac용입니다 ([글](https://huggingface.co/blog/litert-community/qwen4-16gb-24gb-litertlm)).
  - 24GB Mac용 Q3 "Balanced" (약 3.4비트).
  - 16GB Mac용 Q2 "Compact" (약 2.4비트).
  - 둘 다 전체 컨텍스트를 지원합니다.
- 16GB Mac에서 설치하고 실행하기 (24GB Mac에서는 `qwen4-35b-a3b-q3.litertlm` 사용). 패키지는 nightly 빌드입니다.

```bash
brew install uv
uv tool install --upgrade litert-lm-nightly
export PATH="$(uv tool dir --bin):$PATH"
litert-lm run --from-huggingface-repo=litert-community/Qwen4-35B-A3B \
  qwen4-35b-a3b-q2.litertlm --backend=gpu --vision-backend=gpu
```

- 글 작성자들이 측정한 속도 (커뮤니티; 프리필 / 디코드 tok/s).

| 구성 | 속도 |
|---|---|
| M5 Max에서의 Q3 | 4K에서 3,435 / 60.3 (메모리 제한 없음); 256K에서 2,111 / 54.4 (24GB 메모리 제한) |
| 16GB M6 Mac mini에서의 Q2 | 4K에서 1,271 / 49.9; 128K에서 875 / 43.7 |

- 품질 (작성자 수치): Q3는 HumanEval에서 92.1%를 기록해, GPU 메모리를 16% 덜 쓰면서도 Q4 빌드의 88.4%보다 높았습니다.

---

- **이전:** [02. Mac 메모리 용량별 설정 (24GB~128GB)](02-tiers-32-48-64-128.md)
- **다음:** [04. 문제 해결](04-troubleshooting.md)
