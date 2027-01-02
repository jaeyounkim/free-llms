# 06. 참고 자료

근거를 원하는 독자를 위해: 소스 영상의 데이터와 타임스탬프, 그리고 이 가이드의 모든 출처입니다. 설정하는 데는 이 페이지가 필요하지 않습니다.

- **Checked:** 12/17.

- 여기 있는 모든 수치는 출처를 표기했습니다: 소스 영상, 이름이 밝혀진 커뮤니티 보고, 또는 공식 페이지.
- 커뮤니티 보고는 비공식이며 이 저장소가 재현한 것이 아닙니다. 이 저장소 자체의 실행은 [벤치마크](../benchmarks/README.md)에 있습니다.
- 설정 단계는 [01. 단계별 설정](01-setup-step-by-step.md)에, 현재 이슈 상태는 [04, 알려진 이슈와 상태](04-troubleshooting.md#알려진-이슈와-상태)에 있습니다.

## 소스 영상

- [32GB 맥 미니에 Qwen4 올리는 법 | 메모리가 모자라면 SSD를 씁니다](https://www.youtube.com/watch?v=JKGuj0O2bT8) ("How to run Qwen4 on a 32GB Mac mini: use the SSD when memory runs out").
  - Drive Tech Odyssey, 12/15, 44분, 한국어.
  - 발표자의 Mac: MacBook Pro, M5 Max, 64GB.
- 아이디어: MiniMax가 [MFlashKV](https://github.com/MiniMax-AI/MFlashKV) ([블로그](https://www.minimax.io/blog/mflashkv-open), 12/7)를 오픈소스로 공개했습니다. KV 캐시를 SSD에 두었다가 필요할 때 다시 스트리밍하는 방식입니다. Splash는 Mac에서 같은 일을 하므로, 4비트 Qwen4를 돌리는 데 더 이상 64GB Mac이 필요하지 않습니다.
- 아래 수치는 발표자가 말하거나 보여준 것이며 (슬라이드에만 있는 경우 "화면 표시"로 표기), 타임스탬프와 함께 적었습니다.

### Splash가 SSD를 사용하는 방식 (3:56)

- Splash는 지원 모델마다 전용 엔진을 빌드합니다: 모델별 GPU 커널과 모델별 메모리 플랜이 있어 수동 튜닝이 거의 필요 없습니다.
- Qwen4의 경우 긴 요청의 KV 캐시를 SSD에 유지하며, 메모리에는 인덱스와 현재 읽고 있는 블록만 둡니다. 켜고 끄는 스위치는 없으며, 서버가 요청마다 메모리 여유를 확인합니다.
- **이 가이드에서 쓰는 용어:** 레이어별 임베딩 테이블(PLE). 모델 카드는 이를 n-gram 임베딩이라 부르고, Unsloth는 Engram 테이블이라 부르며, 로그에는 `per_layer_token_embd`라는 이름이 나옵니다. SSD에 남겨둘 수 있습니다.
- 발표자의 Mac에서의 시작 로그 (`--max-memory 34G`, 화면 표시).
  - `SSD cache: up to 16.5 GiB of temporary files in /var/folders/...`
  - `Table per_layer_token_embd.weight streams from its file: 10986 MiB stay on the ...` (PLE 테이블이 SSD에 남아 있음)
  - `Routed experts load with their layers: memory holds their 19233 MiB`

### 엔진 벤치마크 (5:00)

동일 사양 M5 Max 64GB, oMLX 0.8.5 대 Splash 1.7.7 (날짜 12/6, 버전은 화면 표시).

| 작업 | Splash 대 oMLX |
|---|---|
| 채팅 디코드 (화면 표시) | 166~175 대 149~157 tok/s |
| 코드 작성 디코드 | 270~278 대 160~180 tok/s |
| 34.5k 토큰 입력 후 응답 | 238~286 대 92~134 tok/s |
| 에이전트 작업 4건, 총 경과 시간 | 14.2 대 23.2분 |

두 엔진 모두 이후 더 새로운 릴리스가 나왔습니다 (버전: [mac-best-practices, 엔진 버전](mac-best-practices.md#엔진-버전)).

### Splash 버전 (6:48)

- 1.8.0 (12/8): 4비트 KV (`--kv-format nvfp4`, 같은 메모리에 71% 더 많은 KV)와 16.5% 더 빠른 에이전트 디코드 ([릴리스 노트](https://github.com/incoai/splash/releases/tag/1.8.0)).
- 슬라이드의 동일 사양 테스트: 에이전트 작업 4건이 1.8.0에서는 13.1분, 1.7.7에서는 10.5분 걸렸습니다(위의 14.2분과는 다른 실행이므로 서로 비교하지 마세요). Splash 1.8.x와 oMLX를 직접 비교한 측정은 아직 없습니다. 이 저장소는 12/18/26에 Splash 1.8.2를 Ollama, llama.cpp와 비교했습니다([자체 측정](../../../docs/13-local-mac.md#저희-자체-테스트-m5-pro에서-qwen4-35b-a3b-121826)).
- [#1127](https://github.com/incoai/splash/issues/1127): NVFP4 KV를 쓰면 에이전트 턴이 150k~426k 컨텍스트에서 루프에 빠집니다. `--kv-format int8`로 멈췄습니다.
- [#1225](https://github.com/incoai/splash/issues/1225): 1.8.1에서 200k 토큰을 넘으면 디코드 속도가 절반이 됩니다.
- 영상 이후: 1.8.2 (12/14) 릴리스 노트는 호스트가 디코드 배치를 준비하는 데 걸리는 시간의 중앙값이 약 90% 줄었다고 밝혔습니다. 다른 이용자(CarloArpini)가 12/15에 1.8.2로 재테스트하고 "저희 쪽에서는 1.8.2로 완전히 고쳐진 것 같다"고 썼습니다.
- 오늘 무엇을 실행해야 하는지: [04, 알려진 이슈와 상태](04-troubleshooting.md#알려진-이슈와-상태).

### 양자화 정확도 (8:12)

Unsloth의 테스트, 수학/코드/지식 질문 300개 x 4회 실행 ([Unsloth Qwen4 가이드](https://unsloth.ai/docs/models/qwen4)).

| 양자화 (다운로드 크기) | 정확도 |
|---|---|
| BF16 원본 | 95.3% |
| UD-Q8_K_XL (62.3GB) | 94.8% |
| UD-Q6_K (50.9GB) | 95.3% |
| UD-Q5_K_M (42.4GB) | 95.2% |
| UD-Q4_K_XL | 95.0% |
| UD-Q4_K_M (35.2GB), 이 가이드에서 사용 | 94.4% |
| UD-IQ2_XS | -1.6점 |
| UD-IQ2_XXS | -1.8점 |
| UD-IQ1_S | 89.6% |

- 다운로드 크기에는 PLE 테이블이 포함됩니다: UD-Q4_K_M은 11.5GB(IQ4_NL), UD-Q6_K와 UD-Q8_K_XL은 21.8GB(Q8_0). UD-Q4_K_M의 메인 가중치는 23.7GB입니다.
- 에이전트 작업에서의 2비트: 40분짜리 코딩 에이전트 작업 점수는 BF16 43.1, UD-Q4_K_XL 33.7 (이 가이드에서 쓰는 UD-Q4_K_M이 아님), UD-IQ2_M 6.6 (화면 표시; 내레이션은 43, 34, 6이라고 말합니다).
- 평범한 MLX 4비트 변환은 Unsloth의 4비트보다 분명히 낮은 점수를 받습니다 (Unsloth 가이드: 표준 `mlx_lm.convert` 4비트 top-1 79.44% 대 92.80%).

### 한국어 답변 속 한자 (10:10)

- 토크나이저: 한자 토큰 55,328개 대 한글 토큰 6,807개 ([토크나이저 파일](https://huggingface.co/Qwen/Qwen4-35B-A3B/tree/main/tokenizer-compat)). 6,807은 한글 음절과 자모를 합친 숫자이며, 음절만 세면 6,793입니다.
- Multilingual-Fix LoRA ([LPFchan/Qwen4-35B-A3B-Multilingual-Fix-LoRA](https://huggingface.co/LPFchan/Qwen4-35B-A3B-Multilingual-Fix-LoRA), rank 37, Global v3.2): 출력 레이어만 건드려, 감지된 언어 외의 문자 체계에서 온 토큰의 가중치를 낮춥니다. 발표자는 한국어 부분만 GGUF에 포함시켰습니다.
- 한국어 질문 11개: 한자가 섞인 답변이 7개에서 0개로 줄었고, 디코드는 149에서 144 tok/s로, 에이전트 점수는 7.22에서 6.41로 떨어졌습니다.
- 적용할 해결책: [04, 답변에 한자가 섞여 나오는 경우](04-troubleshooting.md#답변에-한자가-섞여-나오는-경우).

### 발표자의 실행 스크립트 (11:28)

화면 표시.

```bash
exec /opt/homebrew/bin/splash serve \
  --model unsloth/Qwen4-35B-A3B-GGUF:UD-Q4_K_M \
  --model-dir "$F/model/Qwen4-35B-A3B-UD-Q4_K_M-00001-of-00002.gguf" \
  --draft-model "$F/draft" \
  --mmproj "$F/model/mmproj-BF16.gguf" \
  --offline \
  --port 1234 \
  --max-context 1M \
  --max-memory 34G \
  --default-reasoning-effort low \
  --max-concurrent-requests 1 \
  --no-webui \
  --idle-release off \
  --sampling-default temperature=1.0 \
  --sampling-default top_p=0.95 \
  --sampling-default top_k=20
```

- `--model-dir`, `--draft-model`, `--mmproj`는 한국어 수정이 반영된 로컬 사본을 가리킵니다. `scripts/splash_start.sh`는 대신 공식 파일을 사용합니다. 이 가이드의 플래그: [01. 단계별 설정](01-setup-step-by-step.md).
- 메모리 상한 없음: 759k 토큰 입력이 39.3GiB에 도달했습니다 (화면 표시). 슬라이드는 응답 하나에 262초가 걸렸다고 하지만, 내레이션은 26초라고 말합니다.

### DFlash2 추측 디코딩 (13:15)

- 0.4B 미만 파라미터의 드래프트 모델이 다음 7개 토큰을 추측하고, 메인 모델이 한 번에 검증합니다.
- 제작자들은 출력이 메인 모델 단독과 일치한다고 말하지만, 발표자는 차이를 발견했고 Splash 개발자들도 관련 보고를 인정했습니다.
- 발표자의 이전 테스트(내레이션 기준 8월, 이전 Qwen 모델 기준): 디코드 속도가 약 두 배였지만 에이전트 작업 시간에는 이득이 없었고, 도구 호출 정확도는 27/30에서 25/30으로 떨어졌습니다 (MTP: 30/30).
- 한국어에서는 속도 향상이 영어의 약 절반이었습니다.

### Hermes 설정 (16:15)

- `context_length: 1000000`, `compression.threshold`를 0.35에서 0.8로 올림 (800k에서 요약).
- 약 850k를 넘는 프리필(이 Mac의 메모리 내 KV 한도)은 생성 속도를 크게 떨어뜨리므로(16:39) 800k에서 요약합니다. [28:43](https://www.youtube.com/watch?v=JKGuj0O2bT8&t=1723s)의 KV 테스트도 같은 850k 지점을 보여줍니다. 24GB 예산에서는 메모리 내 KV 한도가 약 245k 토큰입니다.

### 32GB Mac mini (17:15)

- 증명 실행: `--max-memory 28G`로 제한한 64GB MacBook이 약 1백만 토큰(화면 표시로는 990k) 입력을 처리했습니다.
- 24GB 예산에서 들어가는 것, 시작 로그: `window 1048576, resident 245745 ... SSD room for active KV 32.0 GiB`; 라우팅된 전문가 15.0GiB (`7887 slots for 10240 experts`, 전문가의 77%), KV 2.5GiB, 블록 및 테이블 캐시 0.7GiB, 항상 사용되는 가중치와 비전 및 드래프트 합쳐 약 6GiB.
- M5 Max에서 33k 토큰 기준 비용: 모든 가중치가 메모리에 있을 때 176~207 tok/s, 24GB 예산에서는 96~108 tok/s.
- 32GB M6 Mac mini의 추정치 (발표자가 M6의 대역폭으로부터 계산, 측정 아님).

| 구성 | 추정치 |
|---|---|
| 24GB 예산, Qwen4만 실행 | 60~75 tok/s |
| 22GB 예산, 브라우저와 앱 실행 중 | 50~65 tok/s |
| 990k 토큰 컨텍스트, 24GB 예산 | 33~43 tok/s |
| 33k 토큰 프리필 (화면 표시) | 16~18초 |
| 990k 토큰 프리필 | 14~16분 |

- 24GB M5에서 Splash로 돌린 더 작은 양자화 (영상 슬라이드의 커뮤니티 보고, 발표자가 측정하지 않음; % = 메모리에 있는 메인 가중치 비율): IQ2_M (74%) 69 tok/s, Q3_K_XL (52%) 52 tok/s, Q4_K_XL (41%) 42 tok/s.
- 메모리 용량별 설정: [02, 티어 선택](02-tiers-32-48-64-128.md#티어-선택).

### 영상의 나머지 부분 (21:43~43:59)

이론과 업계 맥락, 설정 단계 없음: sparse attention, SSD에 있는 Qwen4의 세 가중치 그룹, MiniMax의 구현 방식, 메모리 가격, 자율주행.

## 출처

### 주요 출처

- 소스 영상: 위의 [소스 영상](#소스-영상) 참고.
- 모델 카드: [Qwen/Qwen4-35B-A3B](https://huggingface.co/Qwen/Qwen4-35B-A3B).
- GGUF 파일: [unsloth/Qwen4-35B-A3B-GGUF](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF).
- Unsloth 가이드: [unsloth.ai/docs/models/qwen4](https://unsloth.ai/docs/models/qwen4).
- MLX 빌드: [unsloth/Qwen4-35B-A3B-MLX-4bit](https://huggingface.co/unsloth/Qwen4-35B-A3B-MLX-4bit).
- Splash 엔진: [incoai/splash](https://github.com/incoai/splash), [releases](https://github.com/incoai/splash/releases), [Homebrew tap](https://github.com/incoai/homebrew-tap), [서버 문서](https://github.com/incoai/splash/blob/main/docs/server.md), [API 문서](https://github.com/incoai/splash/blob/main/docs/api.md), [패키지 문서](https://github.com/incoai/splash/blob/main/docs/package.md), [성능](https://github.com/incoai/splash/blob/main/docs/performance.md) (12/12), [PR #951](https://github.com/incoai/splash/pull/951) (spill된 KV 속도 개선, 1.7.6).
- Unsloth MTP 노트: [MTP/README.md](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF/blob/main/MTP/README.md) (12/9).
- DFlash2 드래프트: [incoai/Qwen4-35B-A3B-DFlash2](https://huggingface.co/incoai/Qwen4-35B-A3B-DFlash2); 예전 설치에서는 [RadixArk/Qwen4-35B-A3B-Dflash2](https://huggingface.co/RadixArk/Qwen4-35B-A3B-Dflash2)를 썼습니다.
- llama.cpp: [releases](https://github.com/ggml-org/llama.cpp/releases) (롤링 `bNNNNN` 빌드 태그와 `v1.x.y` 릴리스가 둘 다 존재), [tools/server/README.md](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md). GPU wired limit: [mlx-lm README](https://github.com/ml-explore/mlx-lm).
- Apple 기술 사양: [M4 Pro, 273GB/s](https://support.apple.com/en-us/121553), [M5 Pro/Max, 307GB/s Pro](https://support.apple.com/en-us/126318).
- Ollama: [v0.40.21 릴리스 노트](https://github.com/ollama/ollama/releases/tag/v0.40.21) (Qwen4 추가), [v0.40.23](https://github.com/ollama/ollama/releases/tag/v0.40.23) (12/14, Apple silicon에서 더 빠른 Qwen4), [qwen4 태그, 37GB](https://ollama.com/library/qwen4/tags), [eppser/qwen4-mac-bench](https://github.com/eppser/qwen4-mac-bench).
- oMLX: [releases](https://github.com/jundot/omlx/releases) (v0.8.6rc2, 12/13).
- Splash 이슈: [#1127](https://github.com/incoai/splash/issues/1127), [#1225](https://github.com/incoai/splash/issues/1225), [#1264](https://github.com/incoai/splash/issues/1264) (M3 Max에서 oQh 대 oQe, 12/16), [#1142](https://github.com/incoai/splash/issues/1142) (M5 Pro 48GB 벤치마크, 12/9).
- Inco 블로그: [Splash](https://inco.ai/blog/splash/), [DFlash2](https://inco.ai/blog/dflash2/).
- LM Studio: [changelog](https://lmstudio.ai/changelog/lmstudio) (0.4.31, 12/9). Bionic, 오픈 모델을 위한 LM Studio의 별도 에이전트 앱: [1.2.5](https://lmstudio.ai/changelog/bionic-v1.2.5)와 [1.2.6](https://lmstudio.ai/changelog/bionic-v1.2.6) changelog (macOS에서 Splash로 Qwen4).
- 한국어 수정 LoRA: [LPFchan/Qwen4-35B-A3B-Multilingual-Fix-LoRA](https://huggingface.co/LPFchan/Qwen4-35B-A3B-Multilingual-Fix-LoRA).
- MiniMax MFlashKV: [MiniMax-AI/MFlashKV](https://github.com/MiniMax-AI/MFlashKV), [블로그](https://www.minimax.io/blog/mflashkv-open).

### 이슈와 토론

- [QwenLM/Qwen4#16](https://github.com/QwenLM/Qwen4/issues/16): 모델이 도구 호출 후 턴을 종료하지 않음.
- [ggml-org/llama.cpp#34529](https://github.com/ggml-org/llama.cpp/issues/34529): 다중 매개변수 도구에 빈 인자 (열림; 메인테이너가 공식 체크포인트에서 재현하지 못함, 12/13).
- [unsloth GGUF discussion #32](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF/discussions/32): 루프.
- [mlx-community 4-bit discussion #1](https://huggingface.co/mlx-community/Qwen4-35B-A3B-4bit/discussions/1): 64GB Mac에서 MLX로 돌리는 Qwen4-35B-A3B (메모리 매핑된 PLE 테이블, Q8 KV, DFlash2).
- [unsloth GGUF discussion #30](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF/discussions/30): 24GB M5에서 일상적으로 쓰는 `UD-IQ2_M` (12/5).
- [jaymunsh/qwen4-35b-a3b-ko-langfix](https://github.com/jaymunsh/qwen4-35b-a3b-ko-langfix): 한국어 전용 변형.

### 커뮤니티 아티클 (속도 수치는 "커뮤니티"로 표기)

- [llmcheck.net: Mac에서의 Qwen4 35B-A3B, Ollama 대 oMLX 대 LM Studio](https://llmcheck.net/blog/qwen4-35b-a3b-mac-ollama-omlx-lm-studio/)
- [smartscope.blog: 32GB Mac에서의 Qwen4 35B-A3B](https://smartscope.blog/en/blog/qwen4-35b-a3b-runs-locally-32gb-mac-benchmarks-2026/)
- [anthonyguimard.fr: 16GB Mac mini에서의 Qwen4](https://anthonyguimard.fr/en/blog/qwen4-mac-mini-16-go/)
- [Hugging Face 커뮤니티 아티클: 16GB와 24GB 노트북에서의 Qwen4-35B-A3B (LiteRT-LM)](https://huggingface.co/blog/litert-community/qwen4-16gb-24gb-litertlm) (12/15)
- [astropad.com: Mac mini에 Qwen 4 설정하기](https://astropad.com/blog/how-to-setup-qwen-4-on-your-mac-mini/)
- [omidsaffari.com: Qwen4 35B-A3B 로컬 실행](https://omidsaffari.com/blog/run-qwen4-35b-a3b-locally)
- [digitalapplied.com: Qwen4 35B-A3B를 위한 로컬 하드웨어](https://www.digitalapplied.com/blog/qwen4-35b-a3b-open-weights-local-hardware)
- [dev.to: Ollama 기본값이 24GB Mac을 멈추게 함](https://dev.to/vladimir_beskorovainyi/run-qwen-4-locally-ollama-defaults-froze-my-24-gb-mac-llamacpp-ran-it-at-5-tokens-a-second-2gk4)
- [dev.to: M4 Max 64GB에서의 Qwen4-35B-A3B, 65~72 tok/s](https://dev.to/aiexplore369zoho/qwen4-35b-a3b-on-a-mac-a-35-gb-local-llm-that-keeps-24-gb-in-ram-and-runs-at-65-to-72-tokens-a-40j6)
- [ai-on-mac.com: Mac에서의 Qwen4-35B-A3B](https://ai-on-mac.com/articles/qwen4-35b-a3b-mac-en/)
- [mindstudio.ai: DFlash2 추측 디코딩](https://www.mindstudio.ai/blog/qwen4-35b-dflash2-speculative-decoding)
- [oMLX Splash 노트](https://github.com/jundot/omlx/blob/main/docs/Splash.md)
- [wccftech: 저전력 모드의 M5 Pro, 약 5W에서 58.9 tok/s](https://wccftech.com/apple-silicon-low-power-mode-m5-pro-draws-5w-qwen4-35b-a3b-60-toks/) (12/9)
- [libre-software.net: Mac Studio M5 Ultra에서의 Qwen4-35B-A3B, Splash 378 tok/s, llama.cpp 162 tok/s](https://libre-software.net/ai/qwen4-35b-a3b-mac-studio-m5-ultra/) (12/17 갱신)

### 기타 영상 (12/17 확인; 수치는 커뮤니티 데이터이며 이 저장소가 재현하지 않음)

| 영상 | 보여주는 내용 |
|---|---|
| [Mind The Prompt: 24GB Mac mini에서 51 tok/s](https://www.youtube.com/watch?v=W0iki1ipepQ) (12/7) | 24GB M5 Pro Mac mini, llama.cpp: 튜닝 없이 42~51 tok/s. llama.cpp 빌드 b13005 (12/5) 이상에서 `UD-IQ4_XS`를 권장. 64GB M1 Max의 LM Studio에서는 41개 레이어 중 30개를 GPU에 올렸을 때 26 tok/s, 모든 레이어를 올리면 45~50 |
| [GoVenture: 16GB Mac에서 테스트](https://www.youtube.com/watch?v=DlulMSbSIwk) (12/6) | 16GB M1 Pro, llama.cpp, `UD-IQ2_XXS`, PLE 테이블 SSD: llama-bench 프리필 181 tok/s, 디코드 19.4 tok/s; 실제 채팅은 8~19 tok/s |
| [The 10x Stack: 16GB Mac mini에서](https://www.youtube.com/watch?v=SPcXALaeOx0) (12/6) | 16GB M4 Mac mini, `UD-IQ2_XXS`: 빈 채팅에서 32 tok/s. 속도는 모델의 어느 부분이 SSD를 기다리는지에 달려 있음 |
| [The 10x Stack: 32GB Mac mini를 사야 할까?](https://www.youtube.com/watch?v=XR2gV-EE9HQ) (12/16) | 약 400건의 커뮤니티 oMLX 실행: 48GB M5 Pro 약 86 tok/s, 24GB M5 Pro는 전문가를 SSD로 오프로드한 상태에서 약 22 |
| [WitWireAI: 모델이 내 MacBook에서 만든 7가지](https://www.youtube.com/watch?v=lu31HMSLjuA) (12/5) | M4 Max 128GB, llama.cpp, Q4_K_M: 네 개 에이전트 합산 127 tok/s; 341,216 토큰 입력을 8분 12초에 읽음 (걸린 시간 기준 약 694 tok/s, 영상 설명에는 713) |
| [LLM Research Studio: MLX 161 tok/s, 하지만 GGUF가 더 빨리 읽음](https://www.youtube.com/watch?v=XMam-Kfm7oE) (12/6) | M5 Pro 64GB, Splash 1.7.7, 둘 다 DFlash2 사용: MLX 4비트 디코드 161 대 `UD-Q4_K_M` 141 tok/s; 42K 토큰 입력은 MLX에서 18.6초, GGUF에서 17.4초 |
| [ふじもったチャンネル: M6 Mac mini에서 63.4 tok/s](https://www.youtube.com/watch?v=65FhiYGvZjE) (12/6, 일본어) | M6 Mac mini, `UD-IQ4_XS`: Splash 63.4 tok/s 대 llama.cpp 약 40 |
| [GeekLab AI: PLE로 12GB 절약, M2 Ultra에서 122 tok/s](https://www.youtube.com/watch?v=3Vi6NfyW3bo) (12/5) | 2023년형 M2 Ultra 64GB, oMLX 0.8.5, `oQ4e-mtp`, MTP 사용: 4K 컨텍스트에서 최대 122.73 tok/s; 1,293 tok/s 프리필은 동시 요청 네 건의 합계 |
| [Execute Automation: oQh로 150+ TPS](https://www.youtube.com/watch?v=dgDn8PBwS1Q) (12/15) | M6 Mac mini, Splash, [Jundot/Qwen4-35B-A3B-oQ3h-mtp](https://huggingface.co/Jundot/Qwen4-35B-A3B-oQ3h-mtp) |
| [Vivek Shetye: Qwen4가 로컬 AI를 빠르게 만들었다](https://www.youtube.com/watch?v=KWHGsHnEoj8) (12/15) | MacBook Pro M5 Max 48GB, oMLX 0.8.6 RC1 이상, 엔진은 Splash, DFlash2 드래프트, MLX 4비트: 짧은 "hello" 프롬프트 하나에서 디코드 120 tok/s (영상 설명은 122 tok/s라고 보고) |
| [Asian Dad Energy: 16GB Mac mini](https://www.youtube.com/watch?v=aK1Mi2gYZYc) (12/15) | 16GB Mac mini (칩 미표기), llama.cpp를 14GB로 제한, Unsloth의 2비트 빌드, 최대 약 100K 컨텍스트 |

- 확인 후 제외한 것: 수치가 Qwen4가 아니라 Qwen3 4B의 것이었던 영상 하나, 설명과 내레이션의 속도가 서로 달랐던 영상 하나, 설명이나 자막으로 속도 수치를 확인할 수 없었던 영상 하나.
- 모델 크기: 모델 카드는 활성 3B를 포함한 35B 파라미터에 20B의 n-gram 임베딩과 2B의 MTP를 더한다고 적고 있어, 이를 "57B"라고 부르는 영상들은 이 값들을 모두 합친 것입니다.

---

- **이전:** [벤치마크: Qwen4-35B-A3B](../benchmarks/README.md)
- **다음:** 모델 README로 돌아가기: [Mac에서 Qwen4-35B-A3B 실행하기 (24GB~128GB)](../README.md)
