[🏠 홈](../README.md) · [◀ Mac(Apple 실리콘)에서 모델 실행하기](13-local-mac.md) · [AMD와 NVIDIA 미니 워크스테이션에서 Qwen4-35B-A3B 실행하기 ▶](15-qwen4-on-pcs.md)

# 🧰 내 도구에서 로컬 모델(local model) 사용하기

Ollama, LM Studio, llama.cpp, vLLM 중 하나로 모델을 내 컴퓨터에서 실행(run locally)한 다음, 코딩 도구(OpenCode, Continue, Aider, Claude Code)나 채팅 앱(Open WebUI)이 그 모델을 바라보게(point) 설정하세요. 각 엔진은 자체 로컬 포트에서 대기하며 OpenAI 스타일 API를 사용하므로, 대부분의 도구는 기본 URL(base URL)과 자리표시용 API 키(API key)만 있으면 됩니다(인증을 켰다면 실제 키가 필요합니다).

> 🧭 [내 컴퓨터에서 모델 실행하기](10-run-locally.md)의 일부입니다. 같은 섹션: [NVIDIA](11-local-nvidia.md) · [AMD](12-local-amd.md) · [Mac](13-local-mac.md) · [내 도구 연결하기](14-local-tools.md) · [Qwen4 속도: AMD 대 NVIDIA 미니](15-qwen4-on-pcs.md)

Windows, Linux, Mac에서 모두 동작합니다. 1/2/27 기준입니다.

> 📑 **이 페이지에서:** [1. 각 엔진이 제공하는 로컬 서버](#1-각-엔진이-제공하는-로컬-서버) · [2. 도구를 로컬 서버에 연결하기](#2-도구를-로컬-서버에-연결하기) · [3. 도구 호출(tool calling)에 필요한 것](#3-도구-호출tool-calling에-필요한-것) · [4. 안전: 서버를 localhost에 유지하기](#4-안전-서버를-localhost에-유지하기) · [5. 오픈 웨이트(open weights) 보존하기](#5-오픈-웨이트open-weights-보존하기)

## 1. 각 엔진이 제공하는 로컬 서버

| 엔진 | 기본 주소 |
|---|---|
| Ollama | `http://127.0.0.1:11434` |
| LM Studio | `http://127.0.0.1:1234` |
| llama.cpp `llama-server` | `http://127.0.0.1:9931` |
| vLLM | `http://localhost:8000` (모든 인터페이스에서 대기, 4절 참고) |

### Ollama
- 네이티브 API: `POST /api/generate`, `POST /api/chat`.
  [Ollama API 문서](https://raw.githubusercontent.com/ollama/ollama/main/docs/api.md)
- OpenAI 호환: `/v1/chat/completions`, `/v1/responses`를
  `http://localhost:11434/v1/`에서 제공합니다. 클라이언트에는 API 키 값이
  필요하지만, Ollama는 이를 무시합니다.
  [Ollama OpenAI 호환 문서](https://raw.githubusercontent.com/ollama/ollama/main/docs/api/openai-compatibility.mdx)
- Anthropic 호환: 서버 루트에서 `POST /v1/messages`를 제공합니다(기본
  URL에 `/v1` 접두사 불필요). Ollama가 Claude Code를 로컬 모델에 연결하는
  용도로 공식 문서화한 방식입니다.
  [Ollama Anthropic 호환 문서](https://raw.githubusercontent.com/ollama/ollama/main/docs/api/anthropic-compatibility.mdx)

### LM Studio
- `lms server start`로 로컬 서버를 시작합니다. 기본적으로
  `http://localhost:1234`에서 사용할 수 있습니다.
  [LM Studio REST API 빠른 시작](https://lmstudio.ai/docs/developer/rest/quickstart)
- `--port` 없이 실행하면 `lms server start`는 마지막에 사용한 포트를 재사용합니다.
  [LM Studio `lms server start` 문서](https://lmstudio.ai/docs/cli/serve/server-start)
- OpenAI 호환 엔드포인트는 `http://localhost:1234/v1`입니다.
  [LM Studio OpenAI 호환 문서](https://lmstudio.ai/docs/developer/openai-compat)
- `/api/v1/chat` 아래에 더 새로운 네이티브 REST API도 있습니다(`lms server
  start --port 1234`).
  [LM Studio 개발자 빠른 시작](https://lmstudio.ai/docs/developer)
- 모델이 내 컴퓨터에서 돌아갈까요? Model Search(모델 검색)에는 하드웨어 적합성
  필터가 있으며, 0.4.29(11/25/26)부터 왼쪽 사이드바에 있습니다.
  [LM Studio 0.4.29 release notes](https://lmstudio.ai/changelog/lmstudio/lmstudio-v0.4.29)

**노트북에서 더 강력한 컴퓨터 사용하기 (LM Link)**
- 기기 5대까지 무료입니다. LM Link는 프리뷰 단계이며, 접속 권한은 순차적으로 배포됩니다. 프리뷰 기간에는 무료이고, 이후에는 무료 플랜과 유료 플랜이 나올 예정입니다.
  [LM Link 페이지](https://lmstudio.ai/link), [LM Studio 요금](https://lmstudio.ai/pricing)
- 🔒 로컬: 모델은 직접 연결한 내 기기에서 실행됩니다. 대화는 종단 간 암호화(Tailscale)로 기기 사이를 오갑니다. 기기를 연결하려면 로그인해야 합니다.
  [LM Link FAQ](https://lmstudio.ai/docs/lmlink/basics/faq), [LM Link 설정](https://lmstudio.ai/docs/lmlink/basics)
- 모델이 다른 컴퓨터에서 돌아가도 도구는 계속 `localhost:1234`를 사용합니다. 내 기기는 공개 인터넷에 노출되지 않습니다.
  [LM Link FAQ](https://lmstudio.ai/docs/lmlink/basics/faq)
- 앱을 쓰는 경우(Windows, Apple Silicon의 macOS, Linux. Intel Mac은 제외): 두 컴퓨터에 LM Studio를 설치하고, 사이드바에서 **LM Link**를 클릭한 뒤 안내를 따르세요.
  [기기 추가](https://lmstudio.ai/docs/lmlink/basics/add-device), [시스템 요구 사항](https://lmstudio.ai/docs/app/system-requirements)
- 화면이 없는 컴퓨터에는 `llmster`(창 없는 LM Studio)를 설치하세요.
  - macOS와 Linux: `curl -fsSL https://lmstudio.ai/install.sh | bash`
  - Windows(PowerShell): `irm https://lmstudio.ai/install.ps1 | iex`
  - 그런 다음 `lms login`을 실행하고, 이어서 `lms link enable`을 실행하세요.

  [llmster 문서](https://lmstudio.ai/docs/developer/core/headless), [기기 추가](https://lmstudio.ai/docs/lmlink/basics/add-device)
- iPhone이나 iPad에서는 LM Studio의 Locally 앱을 사용하세요.
  [LM Link 문서](https://lmstudio.ai/docs/lmlink)

### llama.cpp `llama-server`
- OpenAI 호환: `/v1/chat/completions`, `/v1/completions`,
  `/v1/embeddings`.
- Anthropic 호환: `POST /v1/messages`와 `/v1/messages/count_tokens`. README는
  Anthropic API 스펙과의 호환성을 "강하게 주장하지는 않는다"면서도 "많은 앱을
  지원하기에는 충분하다"고 설명합니다. 이 엔드포인트에서 도구 사용(tool use)을
  하려면 `--jinja`가 필요합니다.
  [llama.cpp 서버 README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md)
- 기본 포트는 `9931`입니다(`--port`, 환경 변수 `LLAMA_ARG_PORT`).
  - [ggml-org/llama.cpp#30159](https://github.com/ggml-org/llama.cpp/pull/30159)에서
    10/9/26에 8080에서 변경되었습니다. 그보다 오래된 빌드는 여전히 8080에서
    대기합니다.
  - 공식 Docker 이미지는 `LLAMA_ARG_PORT=8080`으로 설정되어 있어, 재정의하지
    않으면 컨테이너가 8080에서 대기합니다.
  [llama.cpp 서버 README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md),
  [llama.cpp `common/common.h`](https://github.com/ggml-org/llama.cpp/blob/master/common/common.h),
  [llama.cpp 서버 Dockerfile](https://github.com/ggml-org/llama.cpp/blob/master/.devops/cpu.Dockerfile)
- 한 포트에서 여러 모델 쓰기: 모델을 지정해 `llama serve`(`llama` 프로그램의
  일부)를 실행하면, 실행 중인 라우터(router)가 없을 때 백그라운드 라우터를
  시작합니다. `llama-server`는 이 라우터를 사용하지 않습니다.
  - Windows에서는 SSH가 아니라 로컬 콘솔에서 시작하세요. Windows OpenSSH는
    세션이 끝나면 라우터를 중지합니다.
  - 요청마다 모델 이름이나 `--alias`로 정한 짧은 이름을 넣으세요.
  - Ctrl+C를 누르면 그 터미널의 모델은 언로드되지만, 라우터는 계속 실행되며
    포트를 점유합니다. `llama service stop`으로 중지하세요.
  - `--host 0.0.0.0`을 쓰면 원격 클라이언트가 캐시에 있는 다른 모델도 조회하고
    불러올 수 있습니다.
  [llama.cpp server README, service mode](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md)

### vLLM
- `vllm serve <model>`로 OpenAI 호환 서버를 시작합니다. 문서 예제 클라이언트도
  `base_url="http://localhost:8000/v1"`을 사용합니다.
  [vLLM OpenAI 호환 서버 문서](https://raw.githubusercontent.com/vllm-project/vllm/main/docs/serving/online_serving/openai_compatible_server.md)
- `vllm serve <model> --port <port>`로 포트를 변경합니다.
  [vLLM CLI 레퍼런스](https://raw.githubusercontent.com/vllm-project/vllm/main/docs/cli/README.md)

### Magnitude
- GPU 메모리만으로는 부족한 크기의 모델을 실행할 수 있게 해 주는 무료
  오픈소스(Apache 2.0) 대체 엔진입니다. GGUF 모델을 GPU, RAM, SSD에 걸쳐
  분산시키고, 원클릭 연동이 없는 도구를 위해 OpenAI 호환 API를 제공합니다
  (OpenCode, Codex, Claude Code, Cline 등은 대신 원클릭 설정을 지원합니다).
  Apple Silicon, NVIDIA, AMD, Intel, CPU 전용 환경 모두에서 동작합니다.
  [Magnitude README](https://github.com/magnitudedev/magnitude).
- 헤드리스 서버용 CLI 설치:
  - macOS와 Linux: `curl -fsSL https://magnitude.dev/install.sh | sh`.
  - Windows(PowerShell): `irm https://magnitude.dev/install.ps1 | iex`.
  - 또는 [magnitude.dev/download](https://magnitude.dev/download)에서
    자신의 OS용 데스크톱 앱을 내려받으세요.
- [Jaevis Buildlog의 12/12/26 쇼츠](https://www.youtube.com/watch?v=aMlWMxNzuH8)에서
  다뤘습니다(Jaevis Buildlog, 12/12/26).

## 2. 도구를 로컬 서버에 연결하기

```mermaid
flowchart LR
    OC["OpenCode"] --> OAI["OpenAI 방식 API<br/>(base URL + 아무 키나)"]
    CN["Continue"] --> OAI
    AI["Aider"] --> OAI
    ZD["Zed 에디터"] -->|"엔진별 별도 블록"| OAI
    OW["Open WebUI"] --> OAI
    CC["Claude Code"] --> ANT["Anthropic 호환<br/>/v1/messages"]
    OAI --> OL["Ollama<br/>포트 11434"]
    OAI --> LM["LM Studio<br/>포트 1234"]
    OAI --> LC["llama.cpp llama-server<br/>포트 9931"]
    OAI --> VL["vLLM<br/>포트 8000"]
    ANT --> OL
    ANT --> LM
    ANT --> LC
```

### Ollama로 가장 빨리 시작하기: `ollama launch`
프로젝트 폴더에서 한 줄만 실행하세요. Claude Code나 OpenCode가 없으면 Ollama가 설치를 제안합니다(Windows에서 OpenCode는 Node.js가 먼저 필요합니다). 환경 변수나 설정 파일을 작성할 필요가 없습니다.

```shell
ollama launch claude      # Claude Code
ollama launch opencode    # OpenCode
```
- Windows, macOS, Linux에서 명령이 같습니다. `ollama launch`만 실행하면 지원 도구 메뉴가 나옵니다.
- 비공개 작업에는 로컬 모델을 고르세요. 이름이 `:cloud`나 `-cloud`로 끝나는 모델(예: `gpt-oss:120b-cloud`)은 내 컴퓨터가 아니라 Ollama 서버에서 실행됩니다([Ollama cloud models](https://ollama.com/blog/cloud-models)).
- 코딩 도구에는 컨텍스트 길이를 64,000 토큰 이상으로 설정하세요. VRAM이 24 GiB 미만이면 Ollama 기본값은 4k뿐입니다.
  - Ollama 앱: Settings(설정)에서 컨텍스트 길이 슬라이더를 옮기세요.
  - macOS와 Linux: `OLLAMA_CONTEXT_LENGTH=64000 ollama serve`
  - Windows(PowerShell): `$env:OLLAMA_CONTEXT_LENGTH=64000; ollama serve`
  - `ollama serve`를 실행하기 전에 실행 중인 Ollama를 종료하세요(아래 Aider 단계 참고).
  - `ollama ps`는 사용 중인 컨텍스트를 보여 줍니다. 컨텍스트가 클수록 메모리가 더 필요합니다.
- 도구를 OS별로 직접 설치하려면: [Claude Code](https://raw.githubusercontent.com/ollama/ollama/main/docs/integrations/claude-code.mdx), [OpenCode](https://raw.githubusercontent.com/ollama/ollama/main/docs/integrations/opencode.mdx).

[Ollama 빠른 시작](https://raw.githubusercontent.com/ollama/ollama/main/docs/quickstart.mdx),
[Ollama launch 발표](https://ollama.com/blog/launch),
[Ollama `opencode.go`](https://github.com/ollama/ollama/blob/main/cmd/launch/opencode.go),
[Ollama CLI 문서](https://raw.githubusercontent.com/ollama/ollama/main/docs/cli.mdx),
[Ollama 컨텍스트 길이 문서](https://raw.githubusercontent.com/ollama/ollama/main/docs/context-length.mdx)

### 범용 OpenAI SDK 스니펫
Ollama, LM Studio, llama.cpp, vLLM 모두에서 동작합니다. 포트만 바꾸면 됩니다.

```python
from openai import OpenAI

client = OpenAI(
    base_url="http://localhost:11434/v1",  # or :1234, :9931, :8000
    api_key="not-needed",  # placeholder; use the real key if you enabled one
)
```
[LM Studio OpenAI 호환 문서](https://lmstudio.ai/docs/developer/openai-compat),
[Ollama OpenAI 호환 문서](https://raw.githubusercontent.com/ollama/ollama/main/docs/api/openai-compatibility.mdx)

### OpenCode
`opencode.jsonc` / `opencode.json`:
- Ollama: OpenCode가 `http://127.0.0.1:11434`를 자동으로 탐지해 별도 설정 없이
  완성(completion) 모델을 추가합니다. 원격이나 프록시를 거치는 Ollama라면
  `settings.baseURL`을 설정하고 `/v1`을 포함하세요.
- LM Studio와 vLLM도 `http://127.0.0.1:1234/v1`과
  `http://127.0.0.1:8000/v1`에서 내장 로컬 탐지를 지원합니다.

```jsonc
{
  "$schema": "https://opencode.ai/config.json",
  "providers": {
    "lmstudio": { "settings": { "baseURL": "http://gpu-host:1234/v1" } },
    "vllm": { "settings": { "baseURL": "http://gpu-host:8000/v1" } }
  }
}
```
llama.cpp나 그 외 OpenAI 호환 런타임의 경우, OpenCode 문서는 모델을 명시적으로
나열하는 범용 커스텀 제공업체(custom provider) 레시피를 안내합니다.
[OpenCode providers 문서](https://opencode.ai/docs/providers/)

### Continue (VS Code / JetBrains)
`config.yaml`:

```yaml
name: My Config
version: 0.0.1
schema: v1
models:
  - name: <MODEL_NAME>
    provider: ollama
    model: <MODEL_ID>
    apiBase: http://<my endpoint>:11434 # if running a remote instance of Ollama
```

로컬 모델에서 "Model requires more system memory" 오류가 나면
`defaultCompletionOptions` 아래 `contextLength`를 줄이세요.

```yaml
models:
  - name: Deepseek R1
    provider: ollama
    model: deepseek-r1:latest
    defaultCompletionOptions:
      contextLength: 2048
```
[Continue Ollama 제공업체 문서](https://docs.continue.dev/customize/model-providers/top-level/ollama)

### Aider
- Aider를 실행할 터미널에서 서버 주소를 먼저 설정하세요. 이 설정은 터미널을 닫을 때까지 유지됩니다.
  - macOS, Linux: `export OLLAMA_API_BASE=http://127.0.0.1:11434`
  - Windows(PowerShell): `$env:OLLAMA_API_BASE="http://127.0.0.1:11434"`
- 모델을 내려받아(pull) 서빙한 다음 Aider를 실행하세요.
  - VRAM이 24 GiB 이상이면 Ollama의 기본 컨텍스트 창(context window)이 이미 더 크므로 `OLLAMA_CONTEXT_LENGTH`는 빼세요. Ollama가 실행 중이라면 아래 첫 줄을 건너뛰고, 실행 중이 아니라면 첫 줄 대신 `ollama serve`만 실행하세요.
  - 24 GiB 미만이면 아래처럼 컨텍스트를 늘리고, 실행 중인 Ollama를 먼저 종료하세요. 실행 중인 Ollama는 이전 설정을 그대로 쓰고 11434 포트를 차지하므로 `ollama serve`가 실패합니다.
    - Windows: 작업 표시줄 아이콘에서 종료하세요.
    - macOS: 메뉴 바 앱을 종료하거나, `ollama serve` 탭에서 Ctrl+C를 누르거나, Homebrew 서비스라면 `brew services stop ollama`를 실행하세요.
    - Linux: `sudo systemctl stop ollama`.
  - macOS에서는 터미널 탭마다 먼저 `setopt interactivecomments`를 실행하세요. 그래야 붙여 넣은 `#` 주석을 zsh가 받아들입니다.
```shell
OLLAMA_CONTEXT_LENGTH=8192 ollama serve   # leave running
ollama pull qwen3:8b                      # in a second terminal; use any Ollama model
aider --model ollama_chat/qwen3:8b        # in the second terminal
```
Windows PowerShell에서는 다음과 같습니다.
```powershell
$env:OLLAMA_CONTEXT_LENGTH=8192; ollama serve   # leave running
ollama pull qwen3:8b                            # in a second terminal
aider --model ollama_chat/qwen3:8b              # in the second terminal
```
`ollama/`보다 `ollama_chat/`이 권장됩니다.
- Aider 문서는 Ollama의 기본 컨텍스트 창을 "매우 작다("very small")"고 표현합니다
  (여전히 2k라고 적혀 있지만, Ollama 자체 FAQ는 이제 4096 토큰이라고 합니다). Aider는
  기본적으로 각 요청에 맞춰 창 크기를 조정하고 답변용으로 8k 토큰을 더 잡아 두지만,
  `.aider.model.settings.yml`에서 모델별 고정 크기를 지정할 수도 있습니다.
```yaml
- name: ollama/qwen2.5-coder:32b-instruct-fp16
  extra_params:
    num_ctx: 65536
```
- 로컬 서버에 키가 필요한 경우:
  - macOS와 Linux: `export OLLAMA_API_KEY=<api-key>`
  - Windows: `setx OLLAMA_API_KEY <api-key>`를 실행한 다음 새 터미널을 여세요.

[Aider Ollama 문서](https://aider.chat/docs/llms/ollama.html)

### Zed 에디터
Zed에는 Agent, Inline Assistant(인라인 어시스턴트) 등 모델을 쓰는 기능을 위한
설정 블록이 엔진별로 따로 있습니다. llama.cpp, LM Studio, Ollama, 그리고 범용
"로컬 OpenAI 호환 서버(local OpenAI-compatible server)" 옵션입니다.
- Ollama: Zed는 실행 중인 `ollama serve`에서 내려받은(pull) 모델을
  자동으로 탐지합니다. 직접 모델을 나열하고 싶다면 `settings.json`에서
  `auto_discover`를 `false`로 설정하고 `available_models` 아래에 추가하세요.
```jsonc
{
  "language_models": {
    "ollama": {
      "api_url": "http://localhost:11434",
      "auto_discover": false
    }
  }
}
```
  Zed는 기본적으로 Ollama에 4096 토큰 컨텍스트를 보냅니다. 모든 모델은
  `context_window`로, 모델별로는 `available_models` 아래 `max_tokens`로 늘릴 수
  있습니다. API 키는 제공업체 UI나 `OLLAMA_API_KEY`로 설정하세요.
- LM Studio: `lms server start`로 시작한 다음 Zed의 드롭다운에서 모델을
  선택하세요. 서버에 키가 필요하면 `LMSTUDIO_API_KEY`를 설정합니다.
- llama.cpp: Zed는 서버가 보고하는 컨텍스트 길이를 사용합니다. 모든 모델에
  다른 값을 쓰려면 `context_window`로 재정의하세요.
```jsonc
{
  "language_models": {
    "llama.cpp": { "context_window": 8192 }
  }
}
```
  키는 제공업체 UI나 `LLAMACPP_API_KEY`로 설정하세요.
[Zed "Use a Local Model" 문서](https://zed.dev/docs/ai/use-a-local-model)

### Open WebUI (채팅 앱)
기본 Docker 명령은 UI를 호스트의 3000번 포트로 매핑합니다(컨테이너 내부는
8080번에서 대기하며, `PORT`를 설정하면 그 값을 사용합니다).
```shell
docker run -d -p 3000:8080 \
  --add-host=host.docker.internal:host-gateway \
  -v open-webui:/app/backend/data \
  -e WEBUI_SECRET_KEY=your-secret-key \
  --name open-webui --restart always \
  ghcr.io/open-webui/open-webui:main
```
`--add-host=host.docker.internal:host-gateway`는 컨테이너가 호스트 머신에서
실행 중인 Ollama(또는 다른) 서버에 접근하게 해 줍니다.
Linux에서는 호스트 서버도 `127.0.0.1` 너머까지 수신 대기해야 하며(4번 섹션 참고),
예를 들어 방화벽 뒤에서 `OLLAMA_HOST=0.0.0.0:11434`처럼 설정합니다. Windows와
macOS의 Docker Desktop은 기본값으로도 동작합니다.
Windows: Docker Desktop에서도 PowerShell이나 `cmd`로 같은 명령을 실행할 수
있습니다. 위의 `\` 줄바꿈은 Bash 전용이므로, 한 줄로 붙여 넣거나 PowerShell에서는
`` ` ``로, `cmd`에서는 `^`로 바꾸세요.
어떤 OS든 명령을 실행하기 전에 `your-secret-key`를 긴 무작위 값으로 바꾸고,
그 값을 보관해 두세요. 그런 다음 `http://localhost:3000`을 여세요. 처음 만드는
계정이 관리자가 됩니다.
[Open WebUI 빠른 시작 문서](https://docs.openwebui.com/getting-started/quick-start/)

**Docker가 없나요? Open WebUI Desktop을 쓰세요**
- Windows 10+, macOS 12+(Apple 실리콘 또는 Intel), Linux(.deb 또는 AppImage)용 무료 설치형 앱입니다. 디스크 공간이 5 GB+ 필요합니다.
- 🔒 이 앱은 사용 데이터를 수집하지 않습니다. 외부 AI 제공업체를 연결하면 해당 제공업체의 개인정보 처리방침이 적용됩니다.

[Open WebUI Desktop README와 다운로드](https://github.com/open-webui/desktop)

**LM Studio, llama.cpp, vLLM을 Open WebUI에 연결하기**
1. 관리자 계정으로 **Settings > Connections**(설정 > 연결)를 열고 **+를** 클릭하세요.
2. **OpenAI-Compatible (Chat Completions)**(OpenAI 호환)를 선택하세요.
3. URL을 입력하세요: LM Studio `http://localhost:1234/v1`, llama.cpp `http://localhost:9931/v1`, vLLM `http://localhost:8000/v1`. API 키를 설정하지 않았다면 비워 두세요.
4. **Save**(저장)를 클릭하세요.

Open WebUI를 Docker에서 실행 중이라면 `localhost`를 `host.docker.internal`로 바꾸세요.
[Open WebUI OpenAI 호환 연결 가이드](https://docs.openwebui.com/getting-started/quick-start/connect-a-provider/starting-with-openai-compatible/),
[llama.cpp 기본 포트](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md)

### Claude Code를 `ANTHROPIC_BASE_URL`로 연결하기
Ollama는 이 조합을 공식 문서로 안내합니다. 아래 환경 변수를 설정한 뒤
내려받은 모델로 Claude Code를 시작하세요. 예:
`claude --model gpt-oss:20b`.
```shell
export ANTHROPIC_AUTH_TOKEN=ollama   # required but ignored
export ANTHROPIC_API_KEY=""
export ANTHROPIC_BASE_URL=http://localhost:11434
```
Windows PowerShell:
```powershell
$env:ANTHROPIC_AUTH_TOKEN="ollama"   # required but ignored
$env:ANTHROPIC_API_KEY=""
$env:ANTHROPIC_BASE_URL="http://localhost:11434"
```
[Ollama Anthropic 호환 문서](https://raw.githubusercontent.com/ollama/ollama/main/docs/api/anthropic-compatibility.mdx),
[Ollama Claude Code 가이드](https://raw.githubusercontent.com/ollama/ollama/main/docs/integrations/claude-code.mdx)

Claude Code 쪽에서 `ANTHROPIC_BASE_URL`은 CLI를 Anthropic 자체 서버 대신 어떤
게이트웨이(gateway)나 커스텀 엔드포인트로 연결할 때 사용하도록 공식 문서화된
변수입니다. 셸에서 설정하거나 `.claude/settings.json`의 `env` 블록에 넣을 수
있습니다. 위의 `ANTHROPIC_AUTH_TOKEN` 같은 자격 증명도 함께 설정하세요.
`ANTHROPIC_BASE_URL`만 설정한 경우 저장된 claude.ai 로그인이 계속 활성
자격 증명으로 남습니다.
[Claude Code LLM 게이트웨이 문서](https://code.claude.com/docs/en/llm-gateway)

**Ollama 대신 LM Studio 쓰기**
1. 서버를 시작하세요: `lms server start --port 1234`.
2. 환경 변수를 설정한 다음, 사용할 모델 이름을 지정해 Claude Code를 실행하세요.

macOS와 Linux:
```shell
export ANTHROPIC_BASE_URL=http://localhost:1234
export ANTHROPIC_AUTH_TOKEN=lmstudio
export CLAUDE_CODE_ATTRIBUTION_HEADER=0
claude --model openai/gpt-oss-20b
```
Windows PowerShell:
```powershell
$env:ANTHROPIC_BASE_URL="http://localhost:1234"
$env:ANTHROPIC_AUTH_TOKEN="lmstudio"
$env:CLAUDE_CODE_ATTRIBUTION_HEADER="0"
claude --model openai/gpt-oss-20b
```
- 컨텍스트가 약 25k 토큰보다 큰 모델을 사용하세요.
- **Require Authentication**(인증 요구)을 켰다면, LM Studio API 토큰을 `ANTHROPIC_AUTH_TOKEN`으로 사용하세요.

[LM Studio Claude Code 가이드](https://lmstudio.ai/docs/integrations/claude-code),
[Claude Code PowerShell 문법](https://code.claude.com/docs/en/llm-gateway-connect)

llama.cpp README는 자체 `/v1/messages` 엔드포인트에 대해 "강한 호환성 주장은
하지 않는다"고 밝히고 있으니, Claude Code에 의존하기 전에 자신의 사용 흐름으로
직접 테스트해 보세요.
[llama.cpp 서버 README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md)

## 3. 도구 호출(tool calling)에 필요한 것

- **채팅 템플릿(chat templates).** llama.cpp의 jinja 템플릿 엔진은 기본으로 켜져
  있습니다(`--jinja`/`--no-jinja`로 전환). README는 Anthropic 스타일
  `/v1/messages` 엔드포인트의 `tools` 필드에 "`--jinja`가 필요하다"고 밝힙니다.
  [llama.cpp 서버 README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md)
- **컨텍스트 길이(context length).**
  - llama.cpp의 `-c, --ctx-size`는 기본값이 0이며, 이는 모델 파일이 지정한
    컨텍스트 크기를 그대로 불러온다는 뜻입니다. 메모리가 부족하면 더 작은
    값을 설정하세요.
    [llama.cpp 서버 README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md)
  - Ollama의 기본 컨텍스트 창은 VRAM에 따라 달라집니다: 24 GiB 미만은 4K,
    24 GiB 이상 48 GiB 미만은 32K, 48 GiB 이상은 256K입니다. 24 GiB 미만이라면
    `ollama serve`를 시작할 때 `OLLAMA_CONTEXT_LENGTH=8192`(또는 그 이상)로
    올리세요. Aider는 요청마다 창 크기를 자체적으로 조정하기도 합니다.
    [Ollama FAQ](https://raw.githubusercontent.com/ollama/ollama/main/docs/faq.mdx),
    [Aider Ollama 문서](https://aider.chat/docs/llms/ollama.html)
  - 로컬 모델이 기본 창 크기에서 메모리 부족을 겪으면, Continue에서는
    `defaultCompletionOptions` 아래 모델별 `contextLength`를 설정할 수
    있습니다.
    [Continue Ollama 제공업체 문서](https://docs.continue.dev/customize/model-providers/top-level/ollama)
- **OpenCode에서의 vLLM.** OpenCode는 vLLM의 모델 목록만으로 도구 지원 여부를
  추론할 수 없어서, 자동 탐지된 vLLM 모델은 도구 기능이 꺼진 채로 시작됩니다.
  [OpenCode providers 문서](https://opencode.ai/docs/providers/)

## 4. 안전: 서버를 localhost에 유지하기

- **Ollama.** 기본적으로 `127.0.0.1`의 11434 포트에 바인딩됩니다.
  `OLLAMA_HOST`로 바꿀 수 있습니다(FAQ에 나오는 외부 개방 예시는
  `OLLAMA_HOST=0.0.0.0:11434`).
  [Ollama FAQ](https://raw.githubusercontent.com/ollama/ollama/main/docs/faq.mdx)
- **LM Studio.** "Serve on Local Network"(로컬 네트워크에서 제공)를 켜지 않으면
  서버는 `127.0.0.1`에 바인딩됩니다. 다른 주소에 바인딩하면 "서버가 localhost
  바깥에 노출"되므로, LM Studio 문서는 먼저 인증을 켜라고 권장합니다. CLI:
  `lms server start --bind 0.0.0.0`. 인증과 포트는 Server Settings(서버 설정)의
  `Require Authentication`(인증 요구)과 `Server Port`(서버 포트)에서 바꿉니다.
  [LM Studio serve-on-network 문서](https://lmstudio.ai/docs/developer/core/server/serve-on-network),
  [LM Studio 서버 설정 문서](https://lmstudio.ai/docs/developer/core/server/settings)
- **llama.cpp.** `--host`는 기본값이 `127.0.0.1`입니다. 네트워크에 노출할 의도가
  있을 때만 `--host 0.0.0.0`을 설정하세요.
  - 공식 Docker 이미지는 `LLAMA_ARG_HOST=0.0.0.0`으로 설정되어 있습니다.
  - API 키는 `--api-key KEY`(환경 변수 `LLAMA_API_KEY`) 또는
    `--api-key-file FNAME`(환경 변수 `LLAMA_ARG_API_KEY_FILE`)으로 추가합니다.
  - 서버는 `Authorization: Bearer`에서 키를 읽고, 없으면 `X-Api-Key`로
    대체합니다.
  [llama.cpp 서버 README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md),
  [llama.cpp `tools/server/server-http.cpp`](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/server-http.cpp)
- **vLLM.** `--host`에 기본값이 없어서 `vllm serve`는 모든 인터페이스(`0.0.0.0`)에서
  대기합니다. 로컬에서만 쓰려면 `--host 127.0.0.1`을 붙이세요.
  [vLLM `entrypoints/common/cli_args.py`](https://github.com/vllm-project/vllm/blob/main/vllm/entrypoints/common/cli_args.py),
  [vLLM `entrypoints/launchers/launcher.py`](https://github.com/vllm-project/vllm/blob/main/vllm/entrypoints/launchers/launcher.py)
- **vLLM API 키.** `--api-key`(또는 `VLLM_API_KEY`)는 `/v1`, `/v2`,
  `/inference`, `/cohere` 아래 엔드포인트만 보호합니다. 같은 서버의 다른
  엔드포인트, 특히 `/invocations`는 인증되지 않습니다. vLLM 문서는
  `--api-key`만 믿지 말고 리버스 프록시(reverse proxy) 뒤에 배치하거나
  방화벽 규칙이 있는 격리된 네트워크에 배포하라고 권장합니다.
  [vLLM OpenAI 호환 서버 문서](https://raw.githubusercontent.com/vllm-project/vllm/main/docs/serving/online_serving/openai_compatible_server.md),
  [vLLM 보안 문서](https://raw.githubusercontent.com/vllm-project/vllm/main/docs/usage/security.md)

### 서버를 호출하는 웹 페이지(CORS)
CORS는 브라우저가 어떤 웹사이트의 서버 호출을 허용할지 정합니다. 브라우저 앱이 연결되지 않으면 이 설정을 바꿔야 할 수 있습니다.
- **Ollama.** 기본적으로 `127.0.0.1`과 `0.0.0.0` 출처(origin)를 허용합니다. 다른 출처는 `OLLAMA_ORIGINS`로 추가하며, 다음 섹션의 변수와 같은 방법으로 설정합니다.
  [Ollama FAQ](https://raw.githubusercontent.com/ollama/ollama/main/docs/faq.mdx)
- **LM Studio.** 기본적으로 꺼져 있습니다. `lms server start --cors`로 켜며, LM Studio는 이때 인증도 함께 켜라고 권장합니다.
  [LM Studio `lms server start` 문서](https://lmstudio.ai/docs/cli/serve/server-start)
- **llama.cpp.** 기본적으로 모든 출처(`*`)를 허용합니다. 내장 UI로만 제한하려면 `--cors-origins localhost`로 시작하세요.
  [llama.cpp 서버 README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md)
- **vLLM.** v0.32.0(10/18/26)부터는 기본적으로 다른 출처를 허용하지 않습니다. 허용할 출처를 `--allowed-origins`에 JSON 목록으로 지정하세요.
  v0.32.0은 보안 권고(security advisory) 3건도 수정했으니, 이전 빌드를 쓰고 있다면 업데이트하세요.
  [vLLM v0.32.0 릴리스 노트](https://github.com/vllm-project/vllm/releases/tag/v0.32.0),
  [vLLM `cli_args.py`](https://github.com/vllm-project/vllm/blob/main/vllm/entrypoints/common/cli_args.py)

### Ollama는 긴 대화를 디스크에 보관합니다
- Ollama의 MLX 런타임은 이제 비활성 대화를 디스크에 저장하고, 다시 처리하지 않고 이어 갑니다.
- 사용하지 않는 대화는 24시간 후 만료되며, 파일 시스템의 최대 10%까지 사용할 수 있습니다.
- 디스크 캐시를 끄려면 Ollama를 시작하기 전에 `OLLAMA_KV_CACHE_DISK_SIZE=0`을 설정하세요.
  - Windows: 작업 표시줄에서 Ollama를 종료하고, 설정(Settings)에서 "environment variables"(환경 변수)를 검색해 "Edit environment variables for your account"(내 계정의 환경 변수 편집)를 선택한 뒤 변수를 추가하고 Ollama를 다시 시작하세요.
  - macOS 앱: `launchctl setenv OLLAMA_KV_CACHE_DISK_SIZE 0`을 실행한 다음 Ollama를 다시 시작하세요.
  - Linux(systemd): `sudo systemctl edit ollama.service`를 실행해 `[Service]` 아래에 `Environment="OLLAMA_KV_CACHE_DISK_SIZE=0"`을 추가한 다음, `sudo systemctl daemon-reload`와 `sudo systemctl restart ollama`를 실행하세요.
- MLX 러너(runner)에서 Claude Code를 쓰나요? v0.40.26은 클라이언트가 답변을 수정해 다시 보내도 프롬프트 캐시를 유지하므로 응답이 더 빠릅니다. 이전 빌드를 쓰고 있다면 업데이트하세요.
[Ollama 릴리스](https://github.com/ollama/ollama/releases),
[Ollama FAQ](https://raw.githubusercontent.com/ollama/ollama/main/docs/faq.mdx)

## 5. 오픈 웨이트(open weights) 보존하기

- **OpenFace** ([openface.co](https://openface.co/))는 중앙 서버 없이
  오픈 AI 모델 가중치와 데이터셋을 영구 보존하는 비영리, MIT 라이선스
  BitTorrent v2 아카이브입니다. 원본 호스팅 사이트가 문을 닫아도 사본이
  남습니다. 12/12/26 기준 500개 이상의 검증된 아카이브, 총 47TB 이상을
  등록했으며, 사본이 하나뿐인 "Endangered Tier-0"(소멸 위기 0단계) 데이터셋
  (예: 106GB짜리 fineweb-2 샤드)을 표시해 자원봉사자의 시딩을 요청합니다.
  GitHub 저장소([openface-ai/openface](https://github.com/openface-ai/openface))는
  12/20/26 기준 star 523개, fork 65개였습니다.
  [Jaevis Buildlog의 12/12/26 영상](https://www.youtube.com/watch?v=-uNdZvoH6YA)에서
  다뤘습니다(Jaevis Buildlog, 12/12/26).
- Windows, macOS, Linux에서 동일하게 동작합니다. BitTorrent v2 클라이언트
  (또는 OpenFace 자체 클라이언트)를 설치하고 검증된 아카이브의 torrent를
  내려받으세요. 다시 시딩하는 것은 선택 사항이지만, 희귀한 아카이브를
  살아 있게 유지해 줍니다.

## 📚 출처

이 섹션이 인용하는 모든 공개 페이지를 직접 열어 확인했습니다.

1. <https://raw.githubusercontent.com/ollama/ollama/main/docs/api.md>
2. <https://raw.githubusercontent.com/ollama/ollama/main/docs/api/openai-compatibility.mdx>
3. <https://raw.githubusercontent.com/ollama/ollama/main/docs/api/anthropic-compatibility.mdx>
4. <https://lmstudio.ai/docs/developer/rest/quickstart>
5. <https://lmstudio.ai/docs/cli/serve/server-start>
6. <https://lmstudio.ai/docs/developer/openai-compat>
7. <https://lmstudio.ai/docs/developer>
8. <https://lmstudio.ai/changelog/lmstudio/lmstudio-v0.4.29>
9. <https://lmstudio.ai/link>
10. <https://lmstudio.ai/pricing>
11. <https://lmstudio.ai/docs/lmlink/basics/faq>
12. <https://lmstudio.ai/docs/lmlink/basics>
13. <https://lmstudio.ai/docs/lmlink/basics/add-device>
14. <https://lmstudio.ai/docs/app/system-requirements>
15. <https://lmstudio.ai/docs/developer/core/headless>
16. <https://lmstudio.ai/docs/lmlink>
17. <https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md>
18. <https://github.com/ggml-org/llama.cpp/pull/30159>
19. <https://github.com/ggml-org/llama.cpp/blob/master/common/common.h>
20. <https://github.com/ggml-org/llama.cpp/blob/master/.devops/cpu.Dockerfile>
21. <https://raw.githubusercontent.com/vllm-project/vllm/main/docs/serving/online_serving/openai_compatible_server.md>
22. <https://raw.githubusercontent.com/vllm-project/vllm/main/docs/cli/README.md>
23. <https://github.com/magnitudedev/magnitude>
24. <https://magnitude.dev/download>
25. <https://www.youtube.com/watch?v=aMlWMxNzuH8>
26. <https://ollama.com/blog/cloud-models>
27. <https://raw.githubusercontent.com/ollama/ollama/main/docs/integrations/claude-code.mdx>
28. <https://raw.githubusercontent.com/ollama/ollama/main/docs/integrations/opencode.mdx>
29. <https://raw.githubusercontent.com/ollama/ollama/main/docs/quickstart.mdx>
30. <https://ollama.com/blog/launch>
31. <https://github.com/ollama/ollama/blob/main/cmd/launch/opencode.go>
32. <https://raw.githubusercontent.com/ollama/ollama/main/docs/cli.mdx>
33. <https://raw.githubusercontent.com/ollama/ollama/main/docs/context-length.mdx>
34. <https://opencode.ai/docs/providers/>
35. <https://docs.continue.dev/customize/model-providers/top-level/ollama>
36. <https://aider.chat/docs/llms/ollama.html>
37. <https://zed.dev/docs/ai/use-a-local-model>
38. <https://docs.openwebui.com/getting-started/quick-start/>
39. <https://github.com/open-webui/desktop>
40. <https://docs.openwebui.com/getting-started/quick-start/connect-a-provider/starting-with-openai-compatible/>
41. <https://code.claude.com/docs/en/llm-gateway>
42. <https://lmstudio.ai/docs/integrations/claude-code>
43. <https://code.claude.com/docs/en/llm-gateway-connect>
44. <https://raw.githubusercontent.com/ollama/ollama/main/docs/faq.mdx>
45. <https://lmstudio.ai/docs/developer/core/server/serve-on-network>
46. <https://lmstudio.ai/docs/developer/core/server/settings>
47. <https://github.com/ggml-org/llama.cpp/blob/master/tools/server/server-http.cpp>
48. <https://github.com/vllm-project/vllm/blob/main/vllm/entrypoints/common/cli_args.py>
49. <https://github.com/vllm-project/vllm/blob/main/vllm/entrypoints/launchers/launcher.py>
50. <https://raw.githubusercontent.com/vllm-project/vllm/main/docs/usage/security.md>
51. <https://github.com/vllm-project/vllm/releases/tag/v0.32.0>
52. <https://github.com/ollama/ollama/releases>
53. <https://openface.co/>
54. <https://github.com/openface-ai/openface>
55. <https://www.youtube.com/watch?v=-uNdZvoH6YA>

---

[🏠 홈](../README.md) · [◀ Mac(Apple 실리콘)에서 모델 실행하기](13-local-mac.md) · [AMD와 NVIDIA 미니 워크스테이션에서 Qwen4-35B-A3B 실행하기 ▶](15-qwen4-on-pcs.md)

<sub>최종 업데이트 1/2/27. 공개 출처만 사용합니다.</sub>
