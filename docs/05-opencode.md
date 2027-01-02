[🏠 Home](../README.md) · [◀ Free coding agents and IDEs](04-coding-tools.md) · [Free model APIs ▶](06-free-apis.md)

# <img src="../images/logos/opencode.png" width="28" height="28" alt=""> OpenCode free models

[OpenCode](https://opencode.ai/docs/) is a coding agent for the terminal. It offers a rotating set of models for free, for a limited time. This page answers two questions per model: **how much can I use it**, and **does it keep or train on my code**.

![OpenCode free models: how much is free and what happens to your data](../images/opencode_models.png)

> 📑 **On this page:** [⏱️ How much is free](#%EF%B8%8F-how-much-is-free) · [🔐 Which ones protect your data](#-which-ones-protect-your-data) · [📋 Every free model](#-every-free-model) · [▶️ Start in 3 steps](#%EF%B8%8F-start-in-3-steps)

## ⏱️ How much is free

- **No numbers are published.**
  - [OpenCode's model list](https://opencode.ai/docs/console/models/) states no requests-per-day or tokens-per-day limit for its free models.
  - Each one is free "for a limited time" and can be removed or become paid without a fixed date.
- **Free chat models work only inside OpenCode.**
  - [OpenCode says](https://opencode.ai/docs/console/models/) to use paid models or OpenCode Go from other apps.
- **Practical tip:** if a free model stops answering or disappears,
  - type `/models`, and
  - pick another one marked Free.
- **Seeing "Free usage limit reached"?** From [OpenCode's free tier help thread](https://github.com/anomalyco/opencode/issues/59387):
  - There is a daily limit on free messages. The number is not published.
  - Update to OpenCode v2: versions 0.x and 1.x no longer support free models. Check with `opencode --version` (desktop app: Settings → About).
  - The v1 desktop app's updater stays on 1.x, so download v2 by hand from the [install page](https://opencode.ai/docs/).
  - Installed v1 with npm? Remove it first: `npm uninstall -g opencode-ai`.
  - On Windows, Chocolatey and Scoop do not support v2.

## 🔐 Which ones protect your data

```mermaid
flowchart LR
  P(["Your prompt and code"]) --> O["OpenCode Console<br/>mostly hosted in the US and EU"]
  O --> G["✅ Default policy<br/>zero retention, no training"]
  O --> X["❌ Listed exceptions<br/>data may be kept and used<br/>to improve the model"]
```

- ✅ **Safe to use with your own code**
  - The model's provider does not train on your data, and most keep nothing.
  - Exception: Muse Ember 1.1 Free [keeps data for 30 days](https://opencode.ai/docs/console/models/).
  - SubQ Savant 1.4 Free is [no longer on OpenCode's list](https://opencode.ai/docs/console/models/) (checked 12/26/26).
- ❌ **Avoid for anything private**
  - Models OpenCode lists as exceptions.
  - During their free period, your prompts may be kept and used to improve the model.
  - Crux-Alpha Free is also [hosted outside the US and EU and not available in the US](https://opencode.ai/docs/console/models/).
- ℹ️ **Model not in the exceptions list?**
  - [OpenCode's default policy](https://opencode.ai/docs/console/models/) applies: zero retention, no training.

## 📋 Every free model

**On this list (13):**

- ✅ [DeepSeek V4.1 Flash 1214 Free](#deepseek-v41-flash-1214-free-): by DeepSeek
- ✅ [MiMo-V2.6-Flash Free](#mimo-v26-flash-free-): by Xiaomi
- ✅ [Hy4.1 flash Free](#hy41-flash-free-): by Tencent (not named on OpenCode's page)
- ✅ [SubQ Savant 1.4 Free](#subq-savant-14-free-): by Subquadratic (not named on OpenCode's page)
- ✅ [Muse Ember 1.1 Free](#muse-ember-11-free-): by Meta (not named on OpenCode's page)
- ✅ [Jev 1.13 Free](#jev-113-free-): by TypeSafe AI
- ❌ [Crux-Alpha Free](#crux-alpha-free-): by Not disclosed (OpenCode calls it a "stealth model")
- ❌ [Big Pickle](#big-pickle-): by Not disclosed (OpenCode calls it a "stealth model"; no maker page found)
- ❌ [Tidepool Alpha Free](#tidepool-alpha-free-): by Not disclosed (OpenCode calls it a "stealth model")
- ❌ [Iceman Free](#iceman-free-): by Not disclosed (OpenCode calls it a "stealth model")
- ❌ [Flint 1.1 Free](#flint-11-free-): by Recursive (not named on OpenCode's page)
- ❌ [Nemotron 3.5 Lightning Free](#nemotron-35-lightning-free-): by NVIDIA
- ❌ [Nemotron 3.5 Super VL Free](#nemotron-35-super-vl-free-): by NVIDIA

### [DeepSeek V4.1 Flash 1214 Free](https://opencode.ai/docs/console/models/) ✅

<sub>by [DeepSeek](https://www.deepseek.com/)</sub>

- 🎁 **Free:** Free on OpenCode for a limited time. No numeric request/token cap published by OpenCode.
  - 👍 Good for: Coding and long-horizon agent / computer-use tasks (parallel tool calls, faster task completion), per DeepSeek's own release notes
  - 📏 Context: 200,000 tokens (max output 32,000) on the free endpoint, per OpenCode's model database
  - ⏳ Free until: Limited time, no end date published
  - 🌍 Regions: None stated
- 🛡️ **Privacy:** ✅ Policy says free-tier data is not used for training
  - Keeps your data: Zero retention (provider policy)
- 📎 **Sources:** [Model list 1](https://opencode.ai/docs/console/models/) · [Model list 2](https://api-docs.deepseek.com/news/news261214/) · [Model list 3](https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/deepseek-v4.1-flash-free.toml) · [Privacy source](https://opencode.ai/docs/console/models/)

### [MiMo-V2.6-Flash Free](https://opencode.ai/docs/console/models/) ✅

<sub>by Xiaomi</sub>

- 🎁 **Free:** Available on OpenCode for a limited time while the team collects feedback. No numeric OpenCode-specific cap published.
  - 👍 Good for: Full-modality, high-intelligence, low-cost reasoning model, described by Xiaomi as the best balance for high-frequency calls and large-scale tasks in professional workflows
  - 📏 Context: 200,000 tokens (max output 32,000) on the free endpoint, per OpenCode's model database
  - ⏳ Free until: Limited time, no end date published
  - 🌍 Regions: None stated
- 🛡️ **Privacy:** ✅ Policy says free-tier data is not used for training
  - Keeps your data: Zero retention (default Console policy; not listed among the privacy exceptions)
- 📎 **Sources:** [Model list 1](https://opencode.ai/docs/console/models/) · [Model list 2](https://mimo.mi.com/models/en-US/mimo-v2.6-flash) · [Model list 3](https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/mimo-v2.6-flash-free.toml) · [Privacy source](https://opencode.ai/docs/console/models/)

### [Hy4.1 flash Free](https://opencode.ai/docs/console/models/) ✅

<sub>by [Tencent](https://huggingface.co/tencent/Hy4) (not named on OpenCode's page)</sub>

- 🎁 **Free:** Free on OpenCode for a limited time. No numeric cap published.
  - 📏 Context: Up to 1M tokens, per OpenCode's public model list and Tencent's own model card for Hy4.1 flash
  - ⏳ Free until: Limited time, no end date published
  - 🌍 Regions: None stated
- 🛡️ **Privacy:** ✅ Policy says free-tier data is not used for training
  - Keeps your data: Zero retention (provider policy)
- 📎 **Sources:** [Model list 1](https://opencode.ai/docs/console/models/) · [Model list 2](https://opencode.ai/inference/v1/models) · [Model list 3](https://huggingface.co/tencent/Hy4.1-flash) · [Privacy source](https://opencode.ai/docs/console/models/)

### [SubQ Savant 1.4 Free](https://opencode.ai/docs/console/models/) ✅

<sub>by [Subquadratic](https://vercel.com/ai-gateway/models/subquadratic/subq-savant-1.4) (not named on OpenCode's page)</sub>

- 🎁 **Free:** Not free: the free offer ended. OpenCode's model page no longer lists SubQ Savant 1.4 Free (checked 12/26/26).
  - ⏳ Free until: Ended: no longer on OpenCode's list (checked 12/26/26)
  - 🌍 Regions: None stated
- 🛡️ **Privacy:** ✅ Policy says free-tier data is not used for training
  - Keeps your data: While it was offered: not used for training, but requests were retained and could be reviewed to detect misuse (retention length not stated)
- 📎 **Sources:** [Model list 1](https://opencode.ai/docs/console/models/) · [Model list 2](https://github.com/anomalyco/opencode/pull/75344) · [Privacy source](https://opencode.ai/docs/console/models/)

### [Muse Ember 1.1 Free](https://opencode.ai/docs/console/models/) ✅

<sub>by [Meta](https://vercel.com/ai-gateway/models/meta/muse-ember-1.1) (not named on OpenCode's page)</sub>

- 🎁 **Free:** Free on OpenCode for a limited time. Only available in certain regions. No numeric cap published.
  - 👍 Good for: Agent work, per OpenCode's model database
  - 📏 Context: 1,048,576 tokens (max output 270,000 on the free endpoint), per OpenCode's model database
  - ⏳ Free until: Limited time, no end date published
  - 🌍 Regions: Only available in certain regions (regions not named)
- 🛡️ **Privacy:** ✅ Policy says free-tier data is not used for training
  - Keeps your data: 30 days
- 📎 **Sources:** [Model list 1](https://opencode.ai/docs/console/models/) · [Model list 2](https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/muse-ember-1.1-free.toml) · [Model list 3](https://raw.githubusercontent.com/anomalyco/models.dev/dev/models/meta/muse-ember-1.1.toml) · [Privacy source](https://opencode.ai/docs/console/models/)

### [Jev 1.13 Free](https://opencode.ai/docs/console/models/) ✅

<sub>by TypeSafe AI</sub>

- 🎁 **Free:** Available on OpenCode for a limited time. No numeric cap published. A paid Jev 1.13 is also listed at $0.042 per 1M input tokens, with output listed as Free.
  - 👍 Good for: Fast, structured decisions, not text generation: it answers typed yes/no, multiple-choice and score questions about a state. Called on the System One endpoint with a Console API key, per OpenCode's docs
  - 📏 Context: 64,000 tokens (state plus all questions in one request), per OpenCode's model database
  - ⏳ Free until: Limited time, no end date published
  - 🌍 Regions: None stated
- 🛡️ **Privacy:** ✅ Policy says free-tier data is not used for training
  - Keeps your data: Zero retention (default Console policy; not listed among the privacy exceptions)
- 📎 **Sources:** [Model list 1](https://opencode.ai/docs/console/models/) · [Model list 2](https://raw.githubusercontent.com/anomalyco/models.dev/dev/models/typesafe/jev-1.13.0.toml) · [Privacy source](https://opencode.ai/docs/console/models/)

### Crux-Alpha Free ❌

<sub>by Not disclosed (OpenCode calls it a "stealth model")</sub>

- 🎁 **Free:** Free on OpenCode for a limited time. No numeric cap published. Trial use only: do not submit personal or confidential data. Not available in the US.
  - 👍 Good for: Not stated (a reasoning model that accepts text and images)
  - 📏 Context: 1,048,576 tokens (max output 131,072), per OpenCode's model database
  - ⏳ Free until: Limited time, no end date published
  - 🌍 Regions: Not available in the US. Hosted outside the US and EU
- 🛡️ **Privacy:** ❌ Free-tier data can be used for training
  - Keeps your data: During its free period, collected data may be retained and used to improve the model (duration not stated)
- 📎 **Sources:** [Model list 1](https://opencode.ai/docs/console/models/) · [Model list 2](https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/crux-alpha-free.toml) · [Privacy source](https://opencode.ai/docs/console/models/)

### [Big Pickle](https://opencode.ai/docs/console/models/) ❌

<sub>by Not disclosed (OpenCode calls it a "stealth model"; no maker page found)</sub>

- 🎁 **Free:** Free on OpenCode for a limited time. No numeric request/token cap published.
  - 📏 Context: 200,000 tokens (max output 32,000), per OpenCode's model database
  - ⏳ Free until: Limited time, no end date published
  - 🌍 Regions: None stated
- 🛡️ **Privacy:** ❌ Free-tier data can be used for training
  - Keeps your data: Data collected during the free period may be used to improve the model (duration not stated)
- 📎 **Sources:** [Model list 1](https://opencode.ai/docs/console/models/) · [Model list 2](https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/big-pickle.toml) · [Privacy source](https://opencode.ai/docs/console/models/)

### [Tidepool Alpha Free](https://opencode.ai/docs/console/models/) ❌

<sub>by Not disclosed (OpenCode calls it a "stealth model")</sub>

- 🎁 **Free:** Free on OpenCode for a limited time. No numeric cap published. Still on OpenCode's model page but missing from its live model list (checked 1/2/27), and OpenCode's model database marks it deprecated: if /models does not show it, pick another.
  - 📏 Context: 1,048,576 tokens (max output 131,072), per OpenCode's model database
  - ⏳ Free until: Limited time, no end date published
  - 🌍 Regions: None stated
- 🛡️ **Privacy:** ❌ Free-tier data can be used for training
  - Keeps your data: During its free period, collected data is retained and used to improve the model (duration not stated)
- 📎 **Sources:** [Model list 1](https://opencode.ai/docs/console/models/) · [Model list 2](https://opencode.ai/inference/v1/models) · [Model list 3](https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/tidepool-alpha-free.toml) · [Privacy source](https://opencode.ai/docs/console/models/)

### [Iceman Free](https://opencode.ai/docs/console/models/) ❌

<sub>by Not disclosed (OpenCode calls it a "stealth model")</sub>

- 🎁 **Free:** Free on OpenCode for a limited time. No numeric cap published.
  - 📏 Context: 262,144 tokens (max output 131,072), per OpenCode's model database
  - ⏳ Free until: Limited time, no end date published
  - 🌍 Regions: None stated
- 🛡️ **Privacy:** ❌ Free-tier data can be used for training
  - Keeps your data: During its free period, collected data is retained and used to improve the model (duration not stated)
- 📎 **Sources:** [Model list 1](https://opencode.ai/docs/console/models/) · [Model list 2](https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/iceman-free.toml) · [Privacy source](https://opencode.ai/docs/console/models/)

### [Flint 1.1 Free](https://opencode.ai/docs/console/models/) ❌

<sub>by [Recursive](https://openrouter.ai/recursive/flint-v1.1:free) (not named on OpenCode's page)</sub>

- 🎁 **Free:** Free on OpenCode for a limited time. No numeric cap published.
  - 👍 Good for: Coding with tool calling, per OpenCode's model database
  - 📏 Context: 262,144 tokens, per OpenCode's model database
  - ⏳ Free until: Limited time, no end date published
  - 🌍 Regions: None stated
- 🛡️ **Privacy:** ❌ Free-tier data can be used for training
  - Keeps your data: 30 days; during the free period, collected data may be used to improve the model
- 📎 **Sources:** [Model list 1](https://opencode.ai/docs/console/models/) · [Model list 2](https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/flint-v1.1-free.toml) · [Privacy source](https://opencode.ai/docs/console/models/)

### [Nemotron 3.5 Lightning Free](https://opencode.ai/docs/console/models/) ❌

<sub>by [NVIDIA](https://www.nvidia.com/)</sub>

- 🎁 **Free:** Available on OpenCode for a limited time (NVIDIA free endpoint, trial use only). No numeric OpenCode-specific cap published.
  - 👍 Good for: Long-running autonomous agents, sub-agent workhorse deployments, and agentic workflows (also supports coding languages), per NVIDIA's own model card
  - 📏 Context: Up to 1M tokens, per NVIDIA's own model card for nemotron-3.5-lightning-30b-a3b
  - ⏳ Free until: Limited time, no end date published
  - 🌍 Regions: None stated
- 🛡️ **Privacy:** ❌ Free-tier data can be used for training
  - Keeps your data: Trial use only, do not submit personal or confidential data; usage is logged for security and to improve NVIDIA products; logged session data for improvement purposes is not linked to your identity or a persistent identifier
- 📎 **Sources:** [Model list 1](https://opencode.ai/docs/console/models/) · [Model list 2](https://build.nvidia.com/nvidia/nemotron-3.5-lightning-30b-a3b/modelcard) · [Privacy source](https://opencode.ai/docs/console/models/)

### [Nemotron 3.5 Super VL Free](https://opencode.ai/docs/console/models/) ❌

<sub>by [NVIDIA](https://www.nvidia.com/)</sub>

- 🎁 **Free:** Available on OpenCode for a limited time (NVIDIA free endpoint, trial use only). No numeric OpenCode-specific cap published.
  - 👍 Good for: Text agents. On OpenCode it is text only for now: image input is temporarily disabled because it has returned errors since 12/18/26, per OpenCode's model database (NVIDIA's model card describes a vision-language model)
  - 📏 Context: Up to 1M tokens, per NVIDIA's own model card for nemotron-3.5-super-vl-120b-a12b
  - ⏳ Free until: Limited time, no end date published
  - 🌍 Regions: None stated
- 🛡️ **Privacy:** ❌ Free-tier data can be used for training
  - Keeps your data: Trial use only, do not submit personal or confidential data; usage is logged for security and to improve NVIDIA products; logged session data for improvement purposes is not linked to your identity or a persistent identifier
- 📎 **Sources:** [Model list 1](https://opencode.ai/docs/console/models/) · [Model list 2](https://build.nvidia.com/nvidia/nemotron-3.5-super-vl-120b-a12b/modelcard) · [Model list 3](https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/nemotron-3.5-super-vl-free.toml) · [Privacy source](https://opencode.ai/docs/console/models/)

## ▶️ Start in 3 steps

1. **Install**
   - macOS and Linux: `curl -fsSL https://opencode.ai/v2/install | bash`
   - Windows (PowerShell): `winget install --id Anomaly.OpenCode --exact` ([install page](https://opencode.ai/docs/))
     - WinGet can lag behind the latest version. With Node.js you can use `npm install -g @opencode/cli` instead.
     - The `curl` command above does not work in PowerShell or Command Prompt, but it does run in Git Bash.
   - Prefer a window to a terminal? The [install page](https://opencode.ai/docs/) has a desktop app for macOS, Windows and Linux.
   - Other ways: the [OpenCode README](https://github.com/anomalyco/opencode)
2. **Run** `opencode` in your project folder.
   - [No account is needed](https://opencode.ai/) for the free chat models.
   - At work or in a team? A [policy can block](https://opencode.ai/docs/policies/) this signed-out free tier.
3. **Pick a model:** type `/models` and choose a ✅ model marked Free ([model list](https://opencode.ai/docs/console/models/)).

- 💳 **Already pay for Copilot or another provider?**
  - Connect it in the same `/models` list: see [Use with paid tools](09-with-paid-tools.md).

## 📚 Sources

Every public page this section cites, opened and checked:

1. <https://opencode.ai/docs/>
2. <https://opencode.ai/docs/console/models/>
3. <https://github.com/anomalyco/opencode/issues/59387>
4. <https://www.deepseek.com/>
5. <https://api-docs.deepseek.com/news/news261214/>
6. <https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/deepseek-v4.1-flash-free.toml>
7. <https://mimo.mi.com/models/en-US/mimo-v2.6-flash>
8. <https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/mimo-v2.6-flash-free.toml>
9. <https://huggingface.co/tencent/Hy4>
10. <https://opencode.ai/inference/v1/models>
11. <https://huggingface.co/tencent/Hy4.1-flash>
12. <https://vercel.com/ai-gateway/models/subquadratic/subq-savant-1.4>
13. <https://github.com/anomalyco/opencode/pull/75344>
14. <https://vercel.com/ai-gateway/models/meta/muse-ember-1.1>
15. <https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/muse-ember-1.1-free.toml>
16. <https://raw.githubusercontent.com/anomalyco/models.dev/dev/models/meta/muse-ember-1.1.toml>
17. <https://raw.githubusercontent.com/anomalyco/models.dev/dev/models/typesafe/jev-1.13.0.toml>
18. <https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/crux-alpha-free.toml>
19. <https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/big-pickle.toml>
20. <https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/tidepool-alpha-free.toml>
21. <https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/iceman-free.toml>
22. <https://openrouter.ai/recursive/flint-v1.1:free>
23. <https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/flint-v1.1-free.toml>
24. <https://www.nvidia.com/>
25. <https://build.nvidia.com/nvidia/nemotron-3.5-lightning-30b-a3b/modelcard>
26. <https://build.nvidia.com/nvidia/nemotron-3.5-super-vl-120b-a12b/modelcard>
27. <https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/nemotron-3.5-super-vl-free.toml>
28. <https://github.com/anomalyco/opencode>
29. <https://opencode.ai/>
30. <https://opencode.ai/docs/policies/>

---

[🏠 Home](../README.md) · [◀ Free coding agents and IDEs](04-coding-tools.md) · [Free model APIs ▶](06-free-apis.md)

<sub>Last updated 1/2/27. Public sources only.</sub>
