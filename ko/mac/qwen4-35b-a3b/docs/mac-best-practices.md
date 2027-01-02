# Mac에서 로컬 LLM 실행하기: 현재 권장 사항

Apple Silicon Mac에서 로컬 LLM을 실행하는 분들을 위해, 모든 모델에 공통으로 적용되는 설정(엔진 버전, 메모리, 저장소, Claude Code, 프라이버시, 측정)을 다룹니다. 모델별 설정은 각 모델의 가이드에 있습니다. 예: [Qwen4-35B-A3B](../README.md).

- **확인:** 12/17. 각 항목은 해당 날짜 기준으로 최신인 출처를 링크합니다.

## 엔진 버전

12/17 기준 최신 릴리스입니다. 각 모델 가이드는 이를 반복하는 대신 여기로 링크합니다.

| 엔진 | 최신 릴리스 |
|---|---|
| [Splash](https://github.com/incoai/splash/releases) | 1.8.2 (12/14). M3 이상 칩과 macOS 26.4 이상 필요 |
| [Ollama](https://github.com/ollama/ollama/releases) | v0.40.24 (12/17) |
| [oMLX](https://github.com/jundot/omlx/releases) | 0.8.6rc2 (12/13), 릴리스 후보; 최신 안정 버전은 0.8.5 (12/3) |
| [mlx-lm](https://github.com/ml-explore/mlx-lm/releases) | 0.32.2 (10/15), 이후 새 릴리스 없음 |
| [llama.cpp](https://github.com/ggml-org/llama.cpp/releases) | v1.2.0 (12/16); v1.0.0은 11/13 출시; 롤링 빌드는 bNNNNN 형식으로 태그됨 (프리릴리스; 12/17 기준 b13432, 이후 매일 새 빌드) |
| [LM Studio](https://lmstudio.ai/changelog/lmstudio) | 0.4.31 (12/9) |
| [Bionic](https://lmstudio.ai/bionic) | 1.2.6 (12/9). 오픈 모델용 LM Studio의 별도 에이전트 앱이며, LM Studio의 이름 변경이 아닙니다; llama.cpp, Splash, oMLX 엔진 팩을 함께 번들링합니다 ([변경 이력](https://lmstudio.ai/changelog)) |

- 벤치마크를 돌리거나 버그를 보고하기 전에 업데이트하세요: Homebrew로 설치했다면 `brew update && brew upgrade`.

## 메모리와 wired 한도

- **Splash:** 시작 시 메모리를 계획하고, 맞지 않는 부분은 SSD에서 스트리밍합니다 ([서버 문서](https://github.com/incoai/splash/blob/main/docs/server.md#memory-and-context)).
  - `--max-memory`는 Metal 할당량의 상한을 설정합니다(전체 프로세스 메모리가 아님). 상한은 GPU의 권장 작업 집합(working set)에서 여유분을 뺀 값까지입니다.
  - 설정하지 않으면 자동 예산은 Mac 메모리의 최대 10분의 9를 사용합니다.
  - 아래의 GPU wired 한도는 여전히 적용됩니다: `iogpu.wired_limit_mb`를 올린 Mac에서는 Splash의 권장값도 그 올라간 한도를 따릅니다. 자동 예산은 여전히 메모리의 10분의 1을 wired하지 않은 채로 남기며, 그 이상으로 가려면 명시적인 `--max-memory`가 필요하고, 그마저도 권장값까지만 가능합니다.
- **llama.cpp와 MLX:** macOS는 GPU가 고정(wired)할 수 있는 메모리 양을 제한합니다. 모델이 RAM 용량에 가까울 때는 이를 높이세요 ([mlx-lm README](https://github.com/ml-explore/mlx-lm)):
  - `sudo sysctl iogpu.wired_limit_mb=<MB>`: 모델 크기(MB)보다는 크게, Mac의 메모리보다는 작게.
  - 128GB Mac에서의 예시: `sudo sysctl iogpu.wired_limit_mb=114688` (112GB), 이 가이드가 쓰는 예시입니다.
  - macOS와 앱을 위해 8~16GB를 남겨두는 것은 이 저장소의 추정치이며, 수치를 제시하는 공개된 출처는 없습니다.
- **Ollama:** Apple Silicon에서는 자체 MLX 런타임이 지원하는 아키텍처라면 기본적으로 MLX로 모델을 실행합니다([v0.40.0](https://github.com/ollama/ollama/releases/tag/v0.40.0) 이후); 그 외 모델은 자체 llama.cpp 런타임을 사용합니다.

## 외장 디스크에 모델 파일 저장하기

- Hugging Face 다운로드(Splash, mlx-lm, `hf download`)는 `HF_HUB_CACHE`로 가며, 기본값은 `$HF_HOME/hub`입니다.
  - `HF_HOME`의 기본값은 `~/.cache/huggingface`이며 여기에 토큰도 저장됩니다 ([환경 변수](https://huggingface.co/docs/huggingface_hub/package_reference/environment_variables)).
- 모델만 외장 디스크에 두려면: `export HF_HUB_CACHE=/Volumes/<disk>/huggingface/hub`.
  - `<disk>`는 `ls /Volumes`에 나오는 이름으로 바꾸세요.
- 기존 캐시를 옮길 때는 개별 파일이 아니라 `hub` 폴더 전체를 옮기세요: 캐시된 스냅샷은 `blobs` 폴더로 연결된 심볼릭 링크입니다 ([캐시 관리](https://huggingface.co/docs/huggingface_hub/guides/manage-cache)).

## Claude Code를 로컬 서버에 연결하기

Claude Code는 Anthropic Messages API를 사용합니다. 다음 서버들이 이를 제공합니다.

| 서버 | 방법 |
|---|---|
| Splash | `splash claude`, 별도 설정 불필요; Claude Code가 이미 설치되어 있어야 합니다 ([에이전트 런처](https://github.com/incoai/splash/blob/main/docs/server.md#agent-launchers)) |
| llama.cpp | `llama-server`는 Anthropic 스타일의 `/v1/messages` 엔드포인트를 제공합니다; README는 호환성을 강하게 보장하지 않으며, 도구 사용에는 `--jinja`가 필요합니다 (기본으로 켜져 있음) ([서버 README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)). Claude Code는 `ANTHROPIC_BASE_URL`에서 엔드포인트를 읽으므로 ([Claude Code LLM 게이트웨이 문서](https://code.claude.com/docs/en/llm-gateway)), `ANTHROPIC_BASE_URL=http://127.0.0.1:<port> claude`가 동작할 것으로 보이지만, 이 가이드에서는 테스트하지 않았습니다 |
| LM Studio | `ANTHROPIC_BASE_URL=http://localhost:1234 ANTHROPIC_AUTH_TOKEN=lmstudio claude` ([문서](https://lmstudio.ai/docs/developer/anthropic-compat)) |
| Ollama | `ANTHROPIC_BASE_URL=http://localhost:11434 ANTHROPIC_AUTH_TOKEN=ollama claude`; 토큰은 필수지만 무시됩니다 ([문서](https://docs.ollama.com/api/anthropic-compatibility)) |

- llama-server의 기본 포트는 이제 8080이 아니라 9931입니다; 가이드가 다른 포트를 기대한다면 `--port`를 전달하세요 ([서버 README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)).
  - Qwen4 가이드는 `--port 8080`으로 시작하므로, 거기서는 `ANTHROPIC_BASE_URL=http://127.0.0.1:8080 claude`가 될 것입니다 ([llama.cpp 명령어](03-alternatives.md#llamacpp); [Claude Code LLM 게이트웨이 문서](https://code.claude.com/docs/en/llm-gateway)); 이 가이드에서는 테스트하지 않았습니다.
- Ollama는 이 API에서 프롬프트 캐싱(`cache_control`), `tool_choice`, 토큰 카운팅을 지원하지 않으므로, 긴 에이전트 세션에서는 프롬프트를 더 많이 재처리하게 됩니다 ([문서](https://docs.ollama.com/api/anthropic-compatibility)).

## 프라이버시와 인증

| 서버 | 기본값 |
|---|---|
| Splash | 127.0.0.1:8000. `--api-key` 또는 `SPLASH_API_KEY`를 설정하지 않으면 키가 없습니다 ([서버 문서](https://github.com/incoai/splash/blob/main/docs/server.md#network-and-authentication)) |
| llama-server | 127.0.0.1. `--api-key`, `--api-key-file`, `LLAMA_API_KEY`로 키 설정 ([서버 README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)) |
| Ollama | 127.0.0.1:11434 ([FAQ](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)). 내장 키는 없음; `OLLAMA_HOST`로 주소 변경 |
| LM Studio | "Serve on Local Network"를 켜지 않는 한 로컬호스트 전용 ([문서](https://lmstudio.ai/docs/developer/core/server/serve-on-network)). "Require Authentication"으로 API 토큰 추가 ([문서](https://lmstudio.ai/docs/developer/core/authentication)) |
| mlx_lm.server | 127.0.0.1:8080, API 키 옵션 없음; 자체 문서에서도 프로덕션용으로 권장하지 않는다고 명시 ([SERVER.md](https://github.com/ml-explore/mlx-lm/blob/main/mlx_lm/SERVER.md)) |

- 기본값인 127.0.0.1을 그대로 유지하세요.
  - 다른 기기에서 서버에 접근하려면, 네트워크에 바인딩하는 대신 SSH 터널(`ssh -L 8000:127.0.0.1:8000 <mac>`)을 쓰세요.
- 네트워크에 바인딩해야만 한다면, 키 설정 옵션이 있는 서버(Splash, llama-server, LM Studio)를 사용하고 먼저 키를 설정하세요.
  - Ollama와 mlx_lm.server는 127.0.0.1에 유지하세요.

## 속도 측정하기

- 디코드(답변을 쓰는 동안의 초당 토큰 수)와 프리필(입력을 읽는 동안)을 따로 비교하세요; 긴 입력은 프리필에 의해 제한되는 경우가 많습니다.
- **llama.cpp:** `llama-bench -m <model.gguf> -p 512 -n 128` (기본값: 프롬프트 512토큰, 생성 128토큰). 더 긴 컨텍스트 깊이에서 테스트하려면 `-d <tokens>`를 추가하세요 ([llama-bench](https://github.com/ggml-org/llama.cpp/tree/master/tools/llama-bench)).
- **mlx-lm:** `mlx_lm.benchmark --model <repo> --prompt-tokens 4096 --generation-tokens 512 --num-trials 3` ([benchmark.py](https://github.com/ml-explore/mlx-lm/blob/main/mlx_lm/benchmark.py)).
- **Splash, 그리고 이 가이드의 비교 가능한 측정:** Qwen4 벤치마크의 [본인 환경에서 실행하기](../benchmarks/README.md#5-본인-환경에서-실행하기)를 참고하세요.

## mlx-lm 서버

[SERVER.md](https://github.com/ml-explore/mlx-lm/blob/main/mlx_lm/SERVER.md)와 [mlx-lm README](https://github.com/ml-explore/mlx-lm) 기준:

- `mlx_lm.server --model <repo>`는 127.0.0.1:8080에서 OpenAI와 유사한 API를 제공합니다.
- `--prompt-cache-size`(기본값 10)와 `--prompt-cache-bytes`는 이전 프롬프트를 캐시에 유지하여, 긴 히스토리를 다시 보내는 에이전트에 도움이 됩니다.
- `--kv-bits`, `--kv-group-size`, `--quantized-kv-start`는 KV 캐시를 양자화해 더 긴 컨텍스트를 담을 수 있게 합니다.

## Thunderbolt 5

여러 대의 Mac이 하나의 모델을 함께 실행할 수 있습니다 ([MLX 분산 문서](https://ml-explore.github.io/mlx/build/html/usage/distributed.html)):

- macOS 26.2에서 Thunderbolt 5를 통한 RDMA가 추가되었고, MLX의 분산 백엔드(JACCL)가 이를 사용해 모델을 여러 Mac으로 나눕니다.
- 모든 Mac에 Thunderbolt 5 포트가 필요합니다.
- Mac마다 macOS 복구 모드에서 한 번씩 활성화해야 합니다: 터미널을 열고 `rdma_ctl enable`을 실행한 뒤 재부팅하세요.
  - sudo를 쓰더라도 원격으로는 할 수 없습니다.
  - `ibv_devices`로 확인하세요.

---

- **이전:** 없음, 이 폴더의 첫 페이지입니다.
- **다음:** [Mac에서 Qwen4-35B-A3B 실행하기 (24GB~128GB)](../README.md)
