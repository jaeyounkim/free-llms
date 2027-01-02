[🏠 Home](../README.md) · [◀ Free models through routers](08-routers.md) · [Run a model on your own machine ▶](10-run-locally.md)

# 💳 Use free models with Claude Code, Codex and Copilot

Already paying for Claude, ChatGPT or Copilot? You can keep the paid model for hard reasoning and send routine or confidential work to a free one. A common split:

- **Paid model:** planning, review, hard bugs.
- **Free cloud model:** bulk or routine edits, summaries, first drafts.
- **Local [open-weight](02-glossary.md#open-weights) model (🔒):** anything confidential.

```mermaid
flowchart LR
  W(["Your work"]) --> H["Hard reasoning, review<br/>💳 paid model"]
  W --> R["Routine edits, drafts<br/>🆓 free cloud model"]
  W --> C["Confidential<br/>🔒 local model"]
```

## 🔧 Add a free model to the tool you already pay for

- <img src="../images/logos/anthropic.png" width="20" height="20" alt=""> **Claude Code + local model** (🔒, free)
  - Shortcut: `ollama launch claude --model gpt-oss:20b` sets up the connection for you ([Ollama Claude Code docs](https://docs.ollama.com/integrations/claude-code)).
  - Ollama recommends a context window of 64k tokens or more for local models ([same page](https://docs.ollama.com/integrations/claude-code)).
  - Manual setup: Ollama 0.14+ speaks the Anthropic API ([Ollama guide](https://ollama.com/blog/claude)):
    - macOS and Linux: `export ANTHROPIC_AUTH_TOKEN=ollama`, then `export ANTHROPIC_BASE_URL=http://localhost:11434`, then `export ANTHROPIC_API_KEY=""`
    - Windows (PowerShell): `$env:ANTHROPIC_AUTH_TOKEN="ollama"`, then `$env:ANTHROPIC_BASE_URL="http://localhost:11434"`, then `$env:ANTHROPIC_API_KEY=""`
    - Start Ollama. On a GPU with under 24 GiB, start it with a larger context window (`OLLAMA_CONTEXT_LENGTH`, [how to](14-local-tools.md#aider)): the default there is 4k tokens, too little for a coding agent.
    - In the terminal where you set the variables: `ollama pull gpt-oss:20b`, then `claude --model gpt-oss:20b`
  - To return to your Claude plan, close that terminal and open a new one.
  - In Claude Code, `/status` shows which address and token variable are in use ([example output](https://openrouter.ai/docs/cookbook/coding-agents/claude-code-integration)).
  - Only part of the Anthropic API is supported ([list](https://docs.ollama.com/api/anthropic-compatibility)).

- <img src="../images/logos/anthropic.png" width="20" height="20" alt=""> **Claude Code, per task**
  - Each subagent can pin its own model in its file's front matter, for example `model: haiku` ([subagents](https://code.claude.com/docs/en/sub-agents)).
  - With a gateway set through `ANTHROPIC_BASE_URL` ([env vars](https://code.claude.com/docs/en/env-vars)), a subagent can name a model that gateway serves.
    - The whole session, main model included, then goes through that gateway.

- <img src="../images/logos/anthropic.png" width="20" height="20" alt=""> **Claude Code + OpenRouter**
  - Create a key at `openrouter.ai/keys` ([how keys work](https://openrouter.ai/docs/api_reference/authentication)) and save it first:
    - macOS and Linux: `export OPENROUTER_API_KEY="your-key"`
    - Windows (PowerShell): `$env:OPENROUTER_API_KEY="your-key"`
  - Then set these. macOS and Linux (Bash or Zsh):
    ```
    export ANTHROPIC_BASE_URL="https://openrouter.ai/api"
    export ANTHROPIC_AUTH_TOKEN="$OPENROUTER_API_KEY"
    export ANTHROPIC_API_KEY=""
    export ANTHROPIC_DEFAULT_FABLE_MODEL="z-ai/glm-5.3:free"
    export ANTHROPIC_DEFAULT_OPUS_MODEL="z-ai/glm-5.3:free"
    export ANTHROPIC_DEFAULT_SONNET_MODEL="z-ai/glm-5.3:free"
    export ANTHROPIC_DEFAULT_HAIKU_MODEL="z-ai/glm-5.3:free"
    ```
  - Windows (PowerShell):
    ```
    $env:ANTHROPIC_BASE_URL="https://openrouter.ai/api"
    $env:ANTHROPIC_AUTH_TOKEN=$env:OPENROUTER_API_KEY
    $env:ANTHROPIC_API_KEY=""
    $env:ANTHROPIC_DEFAULT_FABLE_MODEL="z-ai/glm-5.3:free"
    $env:ANTHROPIC_DEFAULT_OPUS_MODEL="z-ai/glm-5.3:free"
    $env:ANTHROPIC_DEFAULT_SONNET_MODEL="z-ai/glm-5.3:free"
    $env:ANTHROPIC_DEFAULT_HAIKU_MODEL="z-ai/glm-5.3:free"
    ```
  - Already signed in to Claude Code with your Claude account? Run `/logout` once, quit, and start `claude` again ([OpenRouter guide](https://openrouter.ai/docs/cookbook/coding-agents/claude-code-integration)).
  - To go back to your plan, open a new terminal, start `claude` and sign in again with `/login` ([Claude Code sign-in](https://code.claude.com/docs/en/authentication)).
  - The `ANTHROPIC_DEFAULT_...` lines matter: without them, Claude Code asks for paid Claude models and OpenRouter bills you ([OpenRouter guide](https://openrouter.ai/docs/cookbook/coding-agents/claude-code-integration)).
  - ✅ GLM 5.3 (free): no training ([its host, Decart](https://openrouter.ai/provider/decart), [details](07-private-models.md)).
  - All free models share [one limit per account](https://openrouter.ai/docs/api_reference/limits): 20 requests a minute and 50 a day, or 1,000 a day after buying at least $10 of credits. An agent uses that up quickly.
  - OpenRouter warns that Claude Code is optimized for Anthropic models and may not work correctly with others.
  - Anthropic also does not support sending Claude Code to non-Claude models through any gateway, meaning a server in between such as OpenRouter ([Claude Code gateway docs](https://code.claude.com/docs/en/llm-gateway)). If something breaks, switch back to your plan.

- <img src="../images/logos/openai.png" width="20" height="20" alt=""> **Codex CLI + local model** (🔒, free)
  - `codex --oss --local-provider ollama` (or `lmstudio`) runs a model you pulled locally ([Codex config](https://learn.chatgpt.com/docs/config-file/config-advanced)).
  - With Ollama, you can also run `ollama launch codex`, or pick a model with `codex --oss -m gpt-oss:20b` ([Ollama Codex docs](https://docs.ollama.com/integrations/codex)).
  - Use a context window of at least 64k tokens ([same page](https://docs.ollama.com/integrations/codex)).
  - **On an Intel Mac?** OpenAI ends official support for Codex CLI, its IDE extension and the ChatGPT desktop app there on 1/15/27. Existing installs are not disabled ([OpenAI release notes](https://help.openai.com/en/articles/6825453-chatgpt-release-notes)). This also covers the free API setup below.

- <img src="../images/logos/openai.png" width="20" height="20" alt=""> **Codex CLI + a free API**
  - Set your Groq key first:
    - macOS and Linux: `export GROQ_API_KEY="your-key"`
    - Windows (PowerShell): `$env:GROQ_API_KEY="your-key"`
  - Add a provider in `~/.codex/config.toml` ([Codex config](https://learn.chatgpt.com/docs/config-file/config-advanced)). On Windows, `~` is your user folder, such as `C:\Users\you` ([Codex on Windows](https://learn.chatgpt.com/docs/windows/windows-sandbox)).
    ```
    [model_providers.groq]
    name = "Groq"
    base_url = "https://api.groq.com/openai/v1"
    env_key = "GROQ_API_KEY"
    ```
  - Put these two lines in `~/.codex/groq.config.toml`, then run `codex --profile groq`:
    ```
    model_provider = "groq"
    model = "openai/gpt-oss-120b"
    ```
  - Free limits for this model, per organization: 10 requests a minute, 100 requests a day, 8,000 tokens a minute, 200,000 tokens a day ([Groq limits](https://console.groq.com/docs/rate-limits)). A coding agent hits them quickly.
  - ✅ Groq does not train on your prompts ([Groq services agreement](https://console.groq.com/docs/legal/services-agreement)). It does not keep them by default, but may log them for up to 30 days to fix errors or check abuse ([Groq data policy](https://console.groq.com/docs/your-data)).
  - Possible snag: Groq does not yet support some Responses API features, such as `store`, `include` and `prompt_cache_key` ([Groq Responses API](https://console.groq.com/docs/responses-api)). If Codex returns an error, use a local model instead.

- <img src="../images/logos/github.png" width="20" height="20" alt=""> **GitHub Copilot** (VS Code)
  - You can chat with your own models without a Copilot plan or GitHub sign-in. Inline code suggestions still need them ([VS Code docs](https://code.visualstudio.com/docs/agent-customization/model-providers)).
  - Bring your own key: Command Palette > **Chat: Manage Language Models** > **Add Models**, then a provider or **Custom Endpoint** (for example OpenRouter's).
  - Using the Copilot agent harness (the part of VS Code that runs the agent)? Turn on the experimental setting `chat.agentHost.byokModels.enabled` ([same page](https://code.visualstudio.com/docs/agent-customization/model-providers)).
  - Still on the older Local agent harness? VS Code will remove it in February 2027. Move to the Copilot harness and turn that setting on. BYOK there is experimental and may change or be removed ([same page](https://code.visualstudio.com/docs/agent-customization/model-providers)).
  - For local models, install the Ollama extension (**Install Model Providers**).
    - The built-in Ollama provider is deprecated ([VS Code docs](https://code.visualstudio.com/docs/agent-customization/model-providers)).
  - **GitHub Copilot CLI** auto-discovers any model Ollama is serving on your machine and lists it in the model picker, no config file needed ([Copilot CLI docs](https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/add-llm-models)). BYOK (bring your own key) works without a Copilot subscription ([BYOK docs](https://docs.github.com/en/copilot/concepts/models/bring-your-own-key)), but a provider that requires authentication still needs its own API key.
    - The model must support tool calling (it can run tools) and streaming ([Copilot CLI docs](https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/add-llm-models)).
  - For a free API provider (not just local Ollama), add it to `~/.copilot/providers.json` ([Copilot CLI docs](https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/add-llm-models)):
    - `{"providers":[{"name":"my-provider","type":"openai","baseUrl":"https://api.groq.com/openai/v1","apiKey":"YOUR-API-KEY"}],"models":[{"id":"openai/gpt-oss-120b","provider":"my-provider"}]}` (Groq example: [base URL](https://console.groq.com/docs/openai), [model ID](https://console.groq.com/docs/models))
    - Keep this file private and never commit it: it stores the key in plain text on disk.
    - Then `copilot --model my-provider/openai/gpt-oss-120b`, or switch with `/model`.
    - ✅ The Groq limits and privacy mark are the same as in the Codex steps above ([Groq limits](https://console.groq.com/docs/rate-limits)).
  - 🔒 **Windows only: MAI Code 1.1 Flash and Flint NVFP4** run on your own PC and use no GitHub AI Credits (public preview, [Copilot CLI docs](https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/add-llm-models)).
    - Minimum available (unused) memory and disk: MAI Code 1.1 Flash needs 96 GB of combined RAM and 60 GB of disk. Flint NVFP4 needs 48 GB of combined RAM and 23 GB of disk.
    - Needs an NVIDIA GPU. AMD GPUs are not supported. On macOS and Linux this install is not offered; use Ollama above.
    - The Copilot app docs also require llama.cpp (the program that runs the model) v0.7.0 or later, with `LLAMACPP_SERVER_PATH` set to its path. MAI needs build b11669 or later, Flint b11803 or later ([setup steps](https://docs.github.com/en/copilot/how-tos/github-copilot-app/add-llm-models)). The download steps on that page are for the Windows Arm64 CUDA build.
    - In the CLI: start with `copilot --experimental`, enter `/model`, and pick the model under "Local and self-hosted".
    - To stop the CLI from contacting GitHub's servers (offline mode), set this before starting it (PowerShell): `$env:COPILOT_OFFLINE="true"`
    - Context window of MAI Code 1.1 Flash on your PC: 256K tokens ([Microsoft AI](https://microsoft.ai/news/mai-code-1-1-flash-br-better-faster-at-a-quarter-of-the-cost/)).

- <img src="../images/logos/opencode.png" width="20" height="20" alt=""> **OpenCode with your subscriptions**
  - Connect GitHub Copilot or other providers you pay for, and keep OpenCode's free models (marked Free; Big Pickle is free too) in the same `/models` list.
  - Set a model per agent under `agents` in `opencode.json` (or in the agent's Markdown front matter), so a paid model reviews and a free one does routine work.
  - Free OpenCode chat models work only inside OpenCode, not from Claude Code, Codex or other apps ([OpenCode models](https://opencode.ai/docs/console/models/)).
  - ❌ Some free OpenCode models, Big Pickle included, can train on your data. Check the [OpenCode list](05-opencode.md) before sending work.
  - ([agents](https://opencode.ai/docs/agents/), [Copilot](https://opencode.ai/docs/providers/), [free models](https://opencode.ai/docs/console/models/))

- <img src="../images/logos/kilo-code.png" width="20" height="20" alt=""> **[Kilo Code](https://kilo.ai/)**
  - Paid or bring-your-own-key models and free models share one picker.
  - Pick **Auto Free** (`kilo-auto/free`) in the model picker for zero-config routing to the best available free model ([using Kilo for free](https://kilo.ai/docs/getting-started/using-kilo-for-free)).
    - ❌ Auto Free may route to providers (including NVIDIA's free endpoints) that log prompts and outputs and use them to improve their services: don't submit confidential data.
  - Set a free model for background work, or it may spend credits ([using Kilo for free](https://kilo.ai/docs/getting-started/using-kilo-for-free)):
    - VS Code: **Settings** > **Models** > small model.
    - Command line: `"small_model"` in `~/.config/kilo/config.json`. On Windows the folder may differ ([Kilo CLI docs](https://kilo.ai/docs/code-with-ai/platforms/cli)).

Check the privacy mark of the free model you add: routing work through a ❌ model sends that work to a provider that may train on it.

## 📚 Sources

Every public page this section cites, opened and checked:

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

[🏠 Home](../README.md) · [◀ Free models through routers](08-routers.md) · [Run a model on your own machine ▶](10-run-locally.md)

<sub>Last updated 1/2/27. Public sources only.</sub>
