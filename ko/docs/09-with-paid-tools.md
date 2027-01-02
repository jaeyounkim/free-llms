[🏠 홈](../README.md) · [◀ 라우터로 쓰는 무료 모델](08-routers.md) · [내 컴퓨터에서 모델 실행하기 ▶](10-run-locally.md)

# 💳 Claude Code, Codex, Copilot과 함께 무료 모델 쓰기

이미 Claude, ChatGPT, Copilot 유료 요금제를 쓰고 계신가요? 어려운 추론 작업은 유료 모델에 맡기고, 일상적인 작업이나 기밀 작업은 무료 모델로 보낼 수 있습니다. 흔한 조합은 이렇습니다.

- **유료 모델:** 계획 수립, 리뷰, 어려운 버그.
- **무료 클라우드 모델:** 대량 작업이나 일상적인 수정, 요약, 초안.
- **로컬 [오픈 웨이트](02-glossary.md#오픈-웨이트open-weights) 모델 (🔒):** 기밀 사항 전부.

```mermaid
flowchart LR
  W(["내 작업"]) --> H["어려운 추론, 리뷰<br/>💳 유료 모델"]
  W --> R["일상적인 수정, 초안<br/>🆓 무료 클라우드 모델"]
  W --> C["기밀 작업<br/>🔒 로컬 모델"]
```

## 🔧 이미 쓰고 있는 유료 도구에 무료 모델 추가하기

- <img src="../images/logos/anthropic.png" width="20" height="20" alt=""> **Claude Code + 로컬 모델** (🔒, 무료)
  - 간편 설정: `ollama launch claude --model gpt-oss:20b`를 실행하면 연결을 알아서 설정해 줍니다 ([Ollama Claude Code 문서](https://docs.ollama.com/integrations/claude-code)).
  - Ollama는 로컬 모델에 64k 토큰 이상의 컨텍스트 창(context window)을 권장합니다 ([같은 페이지](https://docs.ollama.com/integrations/claude-code)).
  - 수동 설정: Ollama 0.14+ 버전은 Anthropic API를 지원합니다 ([Ollama 가이드](https://ollama.com/blog/claude)):
    - macOS, Linux: `export ANTHROPIC_AUTH_TOKEN=ollama`, 그다음 `export ANTHROPIC_BASE_URL=http://localhost:11434`, 그다음 `export ANTHROPIC_API_KEY=""`
    - Windows(PowerShell): `$env:ANTHROPIC_AUTH_TOKEN="ollama"`, 그다음 `$env:ANTHROPIC_BASE_URL="http://localhost:11434"`, 그다음 `$env:ANTHROPIC_API_KEY=""`
    - Ollama를 시작하세요. VRAM이 24 GiB 미만인 GPU에서는 컨텍스트 창을 늘려서 시작하세요(`OLLAMA_CONTEXT_LENGTH`, [방법](14-local-tools.md#aider)). 이 경우 기본값이 4k 토큰이라 코딩 에이전트에는 너무 작습니다.
    - 변수를 설정한 터미널에서 `ollama pull gpt-oss:20b`, 그다음 `claude --model gpt-oss:20b`를 실행하세요.
  - 원래 Claude 플랜으로 돌아가려면 그 터미널을 닫고 새 터미널을 여세요.
  - Claude Code에서 `/status`를 입력하면 어떤 주소와 토큰 변수가 사용 중인지 볼 수 있습니다 ([출력 예시](https://openrouter.ai/docs/cookbook/coding-agents/claude-code-integration)).
  - Anthropic API의 일부만 지원됩니다 ([목록](https://docs.ollama.com/api/anthropic-compatibility)).

- <img src="../images/logos/anthropic.png" width="20" height="20" alt=""> **Claude Code, 작업별로**
  - 각 서브에이전트는 파일의 프런트매터에서 자기 모델을 지정할 수 있습니다. 예: `model: haiku` ([서브에이전트](https://code.claude.com/docs/en/sub-agents)).
  - `ANTHROPIC_BASE_URL`로 게이트웨이를 설정하면 ([환경 변수](https://code.claude.com/docs/en/env-vars)), 서브에이전트가 그 게이트웨이가 제공하는 모델을 지정할 수 있습니다.
    - 그러면 메인 모델을 포함한 세션 전체가 그 게이트웨이를 거칩니다.

- <img src="../images/logos/anthropic.png" width="20" height="20" alt=""> **Claude Code + OpenRouter**
  - `openrouter.ai/keys`에서 키를 만들어([키 사용법](https://openrouter.ai/docs/api_reference/authentication)) 먼저 저장하세요.
    - macOS와 Linux: `export OPENROUTER_API_KEY="your-key"`
    - Windows (PowerShell): `$env:OPENROUTER_API_KEY="your-key"`
  - 그다음 아래 값을 설정하세요. macOS와 Linux(Bash 또는 Zsh):
    ```
    export ANTHROPIC_BASE_URL="https://openrouter.ai/api"
    export ANTHROPIC_AUTH_TOKEN="$OPENROUTER_API_KEY"
    export ANTHROPIC_API_KEY=""
    export ANTHROPIC_DEFAULT_FABLE_MODEL="z-ai/glm-5.3:free"
    export ANTHROPIC_DEFAULT_OPUS_MODEL="z-ai/glm-5.3:free"
    export ANTHROPIC_DEFAULT_SONNET_MODEL="z-ai/glm-5.3:free"
    export ANTHROPIC_DEFAULT_HAIKU_MODEL="z-ai/glm-5.3:free"
    ```
  - Windows(PowerShell):
    ```
    $env:ANTHROPIC_BASE_URL="https://openrouter.ai/api"
    $env:ANTHROPIC_AUTH_TOKEN=$env:OPENROUTER_API_KEY
    $env:ANTHROPIC_API_KEY=""
    $env:ANTHROPIC_DEFAULT_FABLE_MODEL="z-ai/glm-5.3:free"
    $env:ANTHROPIC_DEFAULT_OPUS_MODEL="z-ai/glm-5.3:free"
    $env:ANTHROPIC_DEFAULT_SONNET_MODEL="z-ai/glm-5.3:free"
    $env:ANTHROPIC_DEFAULT_HAIKU_MODEL="z-ai/glm-5.3:free"
    ```
  - 이미 Claude 계정으로 Claude Code에 로그인했나요? `/logout`을 한 번 실행하고 종료한 뒤 `claude`를 다시 시작하세요 ([OpenRouter 가이드](https://openrouter.ai/docs/cookbook/coding-agents/claude-code-integration)).
  - 원래 플랜으로 돌아가려면 새 터미널을 열고 `claude`를 시작한 뒤 `/login`으로 다시 로그인하세요 ([Claude Code 로그인](https://code.claude.com/docs/en/authentication)).
  - `ANTHROPIC_DEFAULT_...` 줄은 꼭 필요합니다. 이 줄이 없으면 Claude Code가 유료 Claude 모델을 요청하고 OpenRouter가 요금을 청구합니다 ([OpenRouter 가이드](https://openrouter.ai/docs/cookbook/coding-agents/claude-code-integration)).
  - ✅ GLM 5.3 (free): 학습 안 함 ([호스팅 업체 Decart](https://openrouter.ai/provider/decart), [자세히](07-private-models.md)).
  - 모든 무료 모델이 [계정당 하나의 한도](https://openrouter.ai/docs/api_reference/limits)를 함께 씁니다. 분당 20회, 하루 50회이며, 크레딧을 $10 이상 구매하면 하루 1,000회입니다. 에이전트는 이 한도를 금방 다 씁니다.
  - OpenRouter는 Claude Code가 Anthropic 모델에 맞춰 최적화되어 있어 다른 모델에서는 제대로 작동하지 않을 수 있다고 안내합니다.
  - Anthropic도 OpenRouter 같은 게이트웨이(중간에 있는 서버)를 거쳐 Claude Code를 Claude가 아닌 모델로 보내는 것은 지원하지 않습니다 ([Claude Code 게이트웨이 문서](https://code.claude.com/docs/en/llm-gateway)). 문제가 생기면 원래 플랜으로 돌아가세요.

- <img src="../images/logos/openai.png" width="20" height="20" alt=""> **Codex CLI + 로컬 모델** (🔒, 무료)
  - `codex --oss --local-provider ollama` (또는 `lmstudio`)로 내가 내려받은 로컬 모델을 실행합니다 ([Codex 설정](https://learn.chatgpt.com/docs/config-file/config-advanced)).
  - Ollama를 쓴다면 `ollama launch codex`를 실행하거나, `codex --oss -m gpt-oss:20b`로 모델을 고를 수도 있습니다 ([Ollama Codex 문서](https://docs.ollama.com/integrations/codex)).
  - 컨텍스트 창은 최소 64k 토큰으로 설정하세요 ([같은 페이지](https://docs.ollama.com/integrations/codex)).
  - **Intel Mac을 쓰시나요?** OpenAI는 1/15/27에 Intel Mac에서 Codex CLI, IDE 확장, ChatGPT 데스크톱 앱의 공식 지원을 종료합니다. 이미 설치한 것은 비활성화되지 않습니다 ([OpenAI 릴리스 노트](https://help.openai.com/en/articles/6825453-chatgpt-release-notes)). 아래의 무료 API 설정에도 해당합니다.

- <img src="../images/logos/openai.png" width="20" height="20" alt=""> **Codex CLI + 무료 API**
  - 먼저 Groq 키를 설정합니다:
    - macOS와 Linux: `export GROQ_API_KEY="your-key"`
    - Windows(PowerShell): `$env:GROQ_API_KEY="your-key"`
  - `~/.codex/config.toml`에 제공업체를 추가합니다 ([Codex 설정](https://learn.chatgpt.com/docs/config-file/config-advanced)). Windows에서 `~`는 `C:\Users\you` 같은 내 사용자 폴더입니다 ([Windows의 Codex](https://learn.chatgpt.com/docs/windows/windows-sandbox)).
    ```
    [model_providers.groq]
    name = "Groq"
    base_url = "https://api.groq.com/openai/v1"
    env_key = "GROQ_API_KEY"
    ```
  - 다음 두 줄을 `~/.codex/groq.config.toml`에 넣고 `codex --profile groq`를 실행합니다:
    ```
    model_provider = "groq"
    model = "openai/gpt-oss-120b"
    ```
  - 이 모델의 조직당 무료 한도: 분당 10회 요청, 하루 100회 요청, 분당 8,000토큰, 하루 200,000토큰 ([Groq 한도](https://console.groq.com/docs/rate-limits)). 코딩 에이전트는 금방 한도에 닿습니다.
  - ✅ Groq는 내 프롬프트를 학습에 사용하지 않습니다 ([Groq 서비스 계약](https://console.groq.com/docs/legal/services-agreement)). 기본적으로 보관하지 않지만, 오류 수정이나 악용 확인을 위해 최대 30일 동안 기록할 수 있습니다 ([Groq 데이터 정책](https://console.groq.com/docs/your-data)).
  - 걸릴 수 있는 문제: Groq는 `store`, `include`, `prompt_cache_key` 같은 일부 Responses API 기능을 아직 지원하지 않습니다 ([Groq Responses API](https://console.groq.com/docs/responses-api)). Codex가 오류를 내면 로컬 모델을 대신 쓰세요.

- <img src="../images/logos/github.png" width="20" height="20" alt=""> **GitHub Copilot** (VS Code)
  - Copilot 요금제나 GitHub 로그인 없이도 내 모델과 채팅할 수 있습니다. 인라인 코드 제안에는 여전히 필요합니다 ([VS Code 문서](https://code.visualstudio.com/docs/agent-customization/model-providers)).
  - 내 키 가져오기: 명령 팔레트 > **Chat: Manage Language Models** > **Add Models**를 선택한 뒤 제공업체나 **Custom Endpoint**(예: OpenRouter의 엔드포인트)를 고릅니다.
  - Copilot 에이전트 하네스(VS Code에서 에이전트를 실행하는 부분)를 쓰나요? 실험적 설정인 `chat.agentHost.byokModels.enabled`를 켜세요 ([같은 페이지](https://code.visualstudio.com/docs/agent-customization/model-providers)).
  - 아직 예전의 Local 에이전트 하네스를 쓰나요? VS Code는 2027년 2월에 이를 제거합니다. Copilot 하네스로 옮기고 위 설정을 켜세요. 여기서의 BYOK는 실험 단계라 바뀌거나 없어질 수 있습니다 ([같은 페이지](https://code.visualstudio.com/docs/agent-customization/model-providers)).
  - 로컬 모델을 쓰려면 Ollama 확장을 설치하세요 (**Install Model Providers**).
    - 내장 Ollama 제공업체는 사용 중단 예정(deprecated) 상태입니다 ([VS Code 문서](https://code.visualstudio.com/docs/agent-customization/model-providers)).
  - **GitHub Copilot CLI**는 내 컴퓨터에서 Ollama가 제공하는 모델을 자동으로 찾아 모델 선택기에 표시합니다. 별도 설정 파일이 필요 없습니다 ([Copilot CLI 문서](https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/add-llm-models)). BYOK(bring your own key, 직접 키 가져오기)는 Copilot 구독 없이도 작동하지만 ([BYOK 문서](https://docs.github.com/en/copilot/concepts/models/bring-your-own-key)), 인증이 필요한 제공업체는 여전히 자체 API 키가 있어야 합니다.
    - 모델은 도구 호출(tool calling, 도구를 실행하는 기능)과 스트리밍을 지원해야 합니다 ([Copilot CLI 문서](https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/add-llm-models)).
  - (로컬 Ollama뿐 아니라) 무료 API 제공업체를 쓰려면 `~/.copilot/providers.json`에 추가하세요 ([Copilot CLI 문서](https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/add-llm-models)):
    - `{"providers":[{"name":"my-provider","type":"openai","baseUrl":"https://api.groq.com/openai/v1","apiKey":"YOUR-API-KEY"}],"models":[{"id":"openai/gpt-oss-120b","provider":"my-provider"}]}` (Groq 예시: [기본 URL](https://console.groq.com/docs/openai), [모델 ID](https://console.groq.com/docs/models))
    - 이 파일은 키를 디스크에 평문으로 저장하니 비공개로 유지하고 절대 커밋하지 마세요.
    - 그다음 `copilot --model my-provider/openai/gpt-oss-120b`를 실행하거나 `/model`로 전환하세요.
    - ✅ Groq 한도와 개인정보 보호 표시는 위 Codex 단계와 같습니다 ([Groq 한도](https://console.groq.com/docs/rate-limits)).
  - 🔒 **Windows 전용: MAI Code 1.1 Flash와 Flint NVFP4**는 내 PC에서 실행되며 GitHub AI Credits를 쓰지 않습니다 (공개 미리 보기, [Copilot CLI 문서](https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/add-llm-models)).
    - 최소 여유(사용 중이 아닌) 메모리와 디스크: MAI Code 1.1 Flash는 합산 RAM 96 GB와 디스크 60 GB가 필요합니다. Flint NVFP4는 합산 RAM 48 GB와 디스크 23 GB가 필요합니다.
    - NVIDIA GPU가 필요합니다. AMD GPU는 지원하지 않습니다. macOS와 Linux에서는 이 설치 방식이 제공되지 않으니 위의 Ollama를 사용하세요.
    - Copilot 앱 문서에 따르면 llama.cpp(모델을 실행하는 프로그램) v0.7.0 이상도 필요하며, `LLAMACPP_SERVER_PATH`를 그 경로로 설정해야 합니다. MAI는 b11669 이상, Flint는 b11803 이상의 빌드가 필요합니다 ([설정 방법](https://docs.github.com/en/copilot/how-tos/github-copilot-app/add-llm-models)). 해당 페이지의 다운로드 절차는 Windows Arm64 CUDA 빌드용입니다.
    - CLI에서: `copilot --experimental`로 시작하고 `/model`을 입력한 뒤 "Local and self-hosted"(로컬 및 자체 호스팅) 아래에서 모델을 고르세요.
    - CLI가 GitHub 서버에 접속하지 않게 하려면(오프라인 모드), 시작하기 전에 다음을 설정하세요(PowerShell): `$env:COPILOT_OFFLINE="true"`
    - 내 PC에서 MAI Code 1.1 Flash의 컨텍스트 창: 256K 토큰 ([Microsoft AI](https://microsoft.ai/news/mai-code-1-1-flash-br-better-faster-at-a-quarter-of-the-cost/)).

- <img src="../images/logos/opencode.png" width="20" height="20" alt=""> **내가 구독 중인 서비스와 함께 쓰는 OpenCode**
  - GitHub Copilot이나 내가 비용을 내는 다른 제공업체를 연결하고, OpenCode의 무료 모델(Free로 표시, Big Pickle도 무료)도 같은 `/models` 목록에 남겨 두세요.
  - `opencode.json`의 `agents` 아래(또는 에이전트의 마크다운 프런트매터)에서 에이전트별로 모델을 지정해, 유료 모델은 리뷰를 하고 무료 모델은 일상 작업을 하게 할 수 있습니다.
  - OpenCode의 무료 채팅 모델은 OpenCode 안에서만 작동합니다. Claude Code, Codex 등 다른 앱에서는 쓸 수 없습니다 ([OpenCode 모델](https://opencode.ai/docs/console/models/)).
  - ❌ Big Pickle을 포함한 일부 OpenCode 무료 모델은 내 데이터를 학습에 사용할 수 있습니다. 작업을 보내기 전에 [OpenCode 목록](05-opencode.md)을 확인하세요.
  - ([에이전트](https://opencode.ai/docs/agents/), [Copilot](https://opencode.ai/docs/providers/), [무료 모델](https://opencode.ai/docs/console/models/))

- <img src="../images/logos/kilo-code.png" width="20" height="20" alt=""> **[Kilo Code](https://kilo.ai/)**
  - 유료 또는 직접 키를 가져온 모델과 무료 모델이 하나의 선택 목록을 공유합니다.
  - 모델 선택기에서 **Auto Free**(`kilo-auto/free`)를 고르면 설정 없이 사용 가능한 최적의 무료 모델로 자동 라우팅됩니다 ([Kilo 무료로 쓰기](https://kilo.ai/docs/getting-started/using-kilo-for-free)).
    - ❌ Auto Free는 프롬프트와 출력을 기록해 서비스 개선에 사용하는 제공업체(NVIDIA의 무료 엔드포인트 포함)로 라우팅될 수 있습니다. 기밀 데이터는 보내지 마세요.
  - 백그라운드 작업용 무료 모델을 지정하세요. 지정하지 않으면 크레딧이 쓰일 수 있습니다 ([Kilo 무료로 쓰기](https://kilo.ai/docs/getting-started/using-kilo-for-free)):
    - VS Code: **Settings**(설정) > **Models**(모델) > small model(소형 모델).
    - 명령줄: `~/.config/kilo/config.json`의 `"small_model"`. Windows에서는 폴더가 다를 수 있습니다 ([Kilo CLI 문서](https://kilo.ai/docs/code-with-ai/platforms/cli)).

추가하는 무료 모델의 개인정보 보호 표시를 확인하세요. ❌ 모델로 작업을 보내면 그 작업이 학습에 사용할 수도 있는 제공업체로 전달됩니다.

## 📚 출처

이 섹션에서 인용한 모든 공개 페이지이며, 직접 열어서 확인했습니다.

1. <https://docs.ollama.com/integrations/claude-code>
2. <https://ollama.com/blog/claude>
3. <https://openrouter.ai/docs/cookbook/coding-agents/claude-code-integration>
4. <https://docs.ollama.com/api/anthropic-compatibility>
5. <https://code.claude.com/docs/en/sub-agents>
6. <https://code.claude.com/docs/en/env-vars>
7. <https://openrouter.ai/docs/api_reference/authentication>
8. <https://code.claude.com/docs/en/authentication>
9. <https://openrouter.ai/provider/decart>
10. <https://openrouter.ai/docs/api_reference/limits>
11. <https://code.claude.com/docs/en/llm-gateway>
12. <https://learn.chatgpt.com/docs/config-file/config-advanced>
13. <https://docs.ollama.com/integrations/codex>
14. <https://help.openai.com/en/articles/6825453-chatgpt-release-notes>
15. <https://learn.chatgpt.com/docs/windows/windows-sandbox>
16. <https://console.groq.com/docs/rate-limits>
17. <https://console.groq.com/docs/legal/services-agreement>
18. <https://console.groq.com/docs/your-data>
19. <https://console.groq.com/docs/responses-api>
20. <https://code.visualstudio.com/docs/agent-customization/model-providers>
21. <https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/add-llm-models>
22. <https://docs.github.com/en/copilot/concepts/models/bring-your-own-key>
23. <https://console.groq.com/docs/openai>
24. <https://console.groq.com/docs/models>
25. <https://docs.github.com/en/copilot/how-tos/github-copilot-app/add-llm-models>
26. <https://microsoft.ai/news/mai-code-1-1-flash-br-better-faster-at-a-quarter-of-the-cost/>
27. <https://opencode.ai/docs/console/models/>
28. <https://opencode.ai/docs/agents/>
29. <https://opencode.ai/docs/providers/>
30. <https://kilo.ai/>
31. <https://kilo.ai/docs/getting-started/using-kilo-for-free>
32. <https://kilo.ai/docs/code-with-ai/platforms/cli>

---

[🏠 홈](../README.md) · [◀ 라우터로 쓰는 무료 모델](08-routers.md) · [내 컴퓨터에서 모델 실행하기 ▶](10-run-locally.md)

<sub>최종 업데이트 1/2/27. 공개 출처만 사용합니다.</sub>
