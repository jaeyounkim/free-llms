[🏠 Home](../README.md) · [◀ Free chat apps](03-chat-apps.md) · [OpenCode free models ▶](05-opencode.md)

# 🧑‍💻 Free coding agents and IDEs

Coding assistants you can use for free today: terminal agents, IDE extensions and full AI editors. Each row shows how much is free, the privacy mark, and the official page it comes from.

![Free coding tools at a glance: privacy and free amount per tool](../images/coding_tools.png)

> 📑 **On this page:** [🏁 Quick picks](#-quick-picks) · [⚙️ Install the main ones](#%EF%B8%8F-install-the-main-ones) · [📋 Every free coding tool](#-every-free-coding-tool)

## 🏁 Quick picks

- 🖥️ **A terminal agent, no sign-up**
  - **[OpenCode](05-opencode.md)**: free models for a limited time
- 🧩 **Free help inside VS Code**
  - **[GitHub Copilot Free](https://docs.github.com/en/copilot/get-started/plans)** 🟡: 2,000 completions a month
- 🧠 **Free help inside JetBrains IDEs**
  - **[Junie Lite](https://junie.jetbrains.com/)** ✅: free tier. Its [docs](https://junie.jetbrains.com/docs/junie-lite.html) say it does not expire. Its [home page](https://junie.jetbrains.com/) still showed an end date of 12/31/26 on 1/2/27. On a non-commercial IDE license, [switch off data sharing](17-privacy-settings.md) first.
- 🚀 **The strongest free model in an agent IDE**
  - **[Google Antigravity](https://antigravity.google/pricing)** 🟡: $0 Individual plan, agent quota refreshed weekly

## ⚙️ Install the main ones

- <img src="../images/logos/google.png" width="20" height="20" alt=""> **[Google Antigravity](https://antigravity.google/docs)**
  1. Download it for macOS, Windows or Linux from [antigravity.google](https://antigravity.google/download).
     - CLI only (macOS and Linux): `curl -fsSL https://antigravity.google/cli/install.sh | bash`. Windows (PowerShell): `irm https://antigravity.google/cli/install.ps1 | iex`
  2. Sign in with a personal Google account.
- <img src="../images/logos/github.png" width="20" height="20" alt=""> **[GitHub Copilot Free in VS Code](https://code.visualstudio.com/docs/setup/copilot)**
  1. In VS Code, select **Sign In** in the title bar, or the Copilot icon in the Status Bar.
  2. Sign in with GitHub.
     - Without a paid plan, you get Copilot Free automatically.
- <img src="../images/logos/jetbrains.png" width="20" height="20" alt=""> **[Junie CLI](https://junie.jetbrains.com/docs/junie-cli.html)** ✅
  1. Install it.
     - macOS and Linux: `curl -fsSL https://junie.jetbrains.com/install.sh | bash`
     - Windows: `powershell -NoProfile -Command "iex (irm 'https://junie.jetbrains.com/install.ps1')"`
  2. Run `junie` in your project folder and choose **Continue with JetBrains account**.
  3. Type `/model` and [pick Junie Lite](https://junie.jetbrains.com/blog/junie-lite/), the free model.
     - In a JetBrains IDE, use [Air](https://junie.jetbrains.com/) instead: the old Junie plugin is off in version 2026.3, and JetBrains set it to stop working in 2026.2 on 12/3/26.
  4. Optional: [Junie Local](https://junie.jetbrains.com/docs/junie-local.html) 🔒 runs the model on your own machine, [free](https://blog.jetbrains.com/junie/2026/10/junie-local-rtx-spark/).
     - Needs about 21 GB disk, plus macOS 26+ (M4 or newer, 48 GB RAM) or Windows 11 (NVIDIA RTX, Ampere or newer, 12 GB VRAM, driver 581+, Visual C++ runtime). No Linux support is listed.
     - Already have Junie CLI: type `/local` and pick a model.
     - New install on macOS: `curl -fsSL https://junie.jetbrains.com/install.sh | bash -s -- --local-model`
     - New install on Windows (PowerShell): `powershell -NoProfile -Command "[Environment]::SetEnvironmentVariable('JUNIE_LOCAL_MODEL', '1', 'Process'); iex (irm 'https://junie.jetbrains.com/install.ps1')"`
- **[Amazon Kiro](https://kiro.dev/docs/getting-started/installation/)**
  1. Download Kiro from [kiro.dev](https://kiro.dev/) and install it.
  2. Sign in with Google, GitHub or an AWS Builder ID.
     - The Free plan gives 50 credits a month.
     - Looking for Amazon Q Developer? [New free sign-ups closed 5/15/26](https://aws.amazon.com/blogs/devops/amazon-q-developer-end-of-support-announcement/). AWS points users to Kiro.
- **[Kilo Code](https://kilo.ai/docs/getting-started/using-kilo-for-free)**
  1. In VS Code Extensions, search "Kilo Code" and choose **Install Pre-Release Version**.
     - CLI: `npm install -g @kilocode/cli`
  2. Pick **Auto Free**, or search the model list for "free".
     - ❌ Auto Free may route to providers that log prompts.
- **[Mistral Vibe CLI](https://docs.mistral.ai/vibe/code/cli/install-setup)** 🟡
  1. Install it.
     - macOS and Linux: `curl -LsSf https://mistral.ai/vibe/install.sh | bash`
     - Windows (PowerShell; macOS and Linux are the primary supported platforms): `powershell -ExecutionPolicy ByPass -c "irm https://astral.sh/uv/install.ps1 | iex"`, then `uv tool install --python 3.14 mistral-vibe`
  2. Run `vibe` in your project folder and sign in.
     - 🟡 [Opt out of training](https://help.mistral.ai/en/articles/455207-can-i-opt-out-of-my-input-or-output-data-being-used-for-training) in your privacy settings.
- **[Qoder CLI](https://docs.qoder.com/cli/installation)** ❔
  1. Install it.
     - macOS and Linux: `curl -fsSL https://qoder.com/install | bash`
     - Windows (PowerShell): `irm https://qoder.com/install.ps1 | iex`. Windows on Arm is not currently supported.
  2. Run `qoder` in your project folder and follow the sign-in steps.

## 📋 Every free coding tool

- **Order:** most private first.
- **Marks:** ✅ no training, 🟡 opt-out, ❌ trains, ❔ not stated, 🔒 local
  - ➖ the tool sends nothing itself: your chosen provider decides ([details](16-privacy.md))

**On this list (16):**

- ✅❌ [OpenCode Console](#-opencode-console-): by OpenCode, varies by model
- ✅ [Junie](#-junie-): by JetBrains
- ✅ [JetBrains AI (AI Assistant), AI Free tier](#-jetbrains-ai-ai-assistant-ai-free-tier-): by JetBrains
- 🟡 [GitHub Copilot Free](#-github-copilot-free-): by GitHub
- 🟡 [Google Antigravity](#-google-antigravity-): by Google
- 🟡 [Kiro](#-kiro-): by Amazon Kiro
- 🟡 [Grok Build](#-grok-build-): by SpaceX SI (xAI)
- 🟡 [Codex](#-codex-): by OpenAI
- 🟡 [Mistral Vibe](#-mistral-vibe-): by Mistral AI
- ➖ [Aider CLI](#-aider-cli-): by Aider
- ❔ [Junie Local](#-junie-local-): by JetBrains
- ❔ [Qoder](#qoder-): by Qoder
- ❌ [Kilo Code (VS Code/JetBrains/CLI) via Kilo Gateway, 'Auto Free'](#-kilo-code-vs-codejetbrainscli-via-kilo-gateway-auto-free-): by Kilo Code
- ❌ [Windsurf / Devin](#-windsurf--devin-): by Windsurf (Cognition)
- ❌ [Freebuff](#freebuff-): by Freebuff
- ❌ [Freepi CLI](#freepi-cli-): by Freepi

### <img src="../images/logos/opencode.png" width="20" height="20" alt=""> [OpenCode Console](https://opencode.ai/console) ✅❌

<sub>by [OpenCode](https://opencode.ai/)</sub>

- 🎁 **Free:** Free on OpenCode for a limited time (no request cap published)
  - Limits differ by model: see [the free terms](https://opencode.ai/docs/console/models/)
- 🛡️ **Privacy:** varies by model
  - ✅ Policy says free-tier data is not used for training: DeepSeek V4.1 Flash 1214 Free, MiMo-V2.6-Flash Free, Hy4.1 flash Free, Muse Ember 1.1 Free, Jev 1.13 Free
  - ❌ Free-tier data can be used for training: Big Pickle, Crux-Alpha Free, Tidepool Alpha Free, Iceman Free, Flint 1.1 Free, Nemotron 3.5 Lightning Free, Nemotron 3.5 Super VL Free
- 🤖 **Models (12):** [Big Pickle](https://opencode.ai/docs/console/models/), Crux-Alpha Free, [DeepSeek V4.1 Flash 1214 Free](https://opencode.ai/docs/console/models/), [MiMo-V2.6-Flash Free](https://opencode.ai/docs/console/models/), [Hy4.1 flash Free](https://opencode.ai/docs/console/models/), [Tidepool Alpha Free](https://opencode.ai/docs/console/models/), [Iceman Free](https://opencode.ai/docs/console/models/), [Flint 1.1 Free](https://opencode.ai/docs/console/models/) and 4 more
- 🧾 **Needs:**
  - sign in to OpenCode (`/connect`, choose OpenCode) with an OpenCode account, no payment card needed
  - signed out, the OpenCode provider and its free models do not appear
- 📎 **Sources:** [Free terms](https://opencode.ai/docs/console/models/)

### <img src="../images/logos/jetbrains.png" width="20" height="20" alt=""> [Junie](https://junie.jetbrains.com/) ✅

<sub>by [JetBrains](https://www.jetbrains.com/) · coding agent in JetBrains IDEs via Air, Junie CLI, GitHub/GitLab</sub>

- 🎁 **Free:** Junie Lite is a free model tier on every JetBrains account, no card needed.
  - JetBrains' pages disagree on an end date: the [docs](https://junie.jetbrains.com/docs/junie-lite.html) say it is not a trial and does not expire, but on 1/1/27 the [home page](https://junie.jetbrains.com/) still said the offer is valid until 12/31/26, a date that has passed.
  - The model may change without notice.
  - Other models need your own key or paid AI credits.
- 🛡️ **Privacy:** ✅ Policy says free-tier data is not used for training
- 🤖 **Models:** Junie Lite (currently GPT-6 Luna)
- 🧾 **Needs:** account (JetBrains account); no card
- 📎 **Sources:** [Free terms](https://junie.jetbrains.com/) · [Privacy policy](https://www.jetbrains.com/legal/docs/terms/product_data_collection_faq/)

### <img src="../images/logos/jetbrains.png" width="20" height="20" alt=""> [JetBrains AI (AI Assistant), AI Free tier](https://www.jetbrains.com/help/ai-assistant/licensing-and-subscriptions.html) ✅

<sub>by [JetBrains](https://www.jetbrains.com/)</sub>

- 🎁 **Free:** AI Free license tier: free, 3 AI credits per 30 days (1 AI credit = $1 USD) for AI features that use cloud models.
  - Needs IDE 2025.1 or later; not in Android Studio, IntelliJ IDEA/PyCharm Community, via License Server, or outside serviceable territories.
- 🛡️ **Privacy:** ✅ Policy says free-tier data is not used for training
- 🤖 **Models:** [JetBrains AI cloud models (not named for AI Free)](https://www.jetbrains.com/help/ai-assistant/licensing-and-subscriptions.html)
- 🧾 **Needs:** account (JetBrains account) and a supported JetBrains IDE 2025.1 or later
- 📎 **Sources:** [Free terms](https://www.jetbrains.com/help/ai-assistant/licensing-and-subscriptions.html) · [Privacy policy](https://www.jetbrains.com/legal/docs/terms/product_data_collection_faq/)

### <img src="../images/logos/github.png" width="20" height="20" alt=""> [GitHub Copilot Free](https://docs.github.com/en/copilot/get-started/plans) 🟡

<sub>by [GitHub](https://github.com/)</sub>

- 🎁 **Free:** 2,000 inline code completions per month plus an allowance of GitHub AI Credits for Chat and agents, via auto model selection only; no manual model picker on Free.
- 🛡️ **Privacy:** 🟡 Used for training unless you opt out
  - Keeps your data: not stated as a duration; data may be shared with GitHub/Microsoft affiliates, not with third-party AI providers
- 🤖 **Models:** [Auto model selection pool (GitHub does not let Free users pick a model)](https://docs.github.com/en/copilot/get-started/plans)
- 🧾 **Needs:** account (GitHub account; only for individuals without Copilot access through an organization or enterprise)
- 📎 **Sources:** [Free terms](https://docs.github.com/en/copilot/get-started/plans) · [Privacy policy](https://github.blog/news-insights/company-news/updates-to-github-copilot-interaction-data-usage-policy/)

### <img src="../images/logos/google.png" width="20" height="20" alt=""> [Google Antigravity](https://antigravity.google/) 🟡

<sub>by [Google](https://www.google.com/) · IDE/CLI</sub>

- 🎁 **Free:** Free ([$0/month](https://antigravity.google/pricing), personal Google account): agent quota refreshed weekly (no number published), Gemini Helium and Gemini Hydrogen models, unlimited Tab completions in the standalone Antigravity IDE, Antigravity app, Mobile, CLI, IDE extensions and Python SDK, parallel background agents, Remote Agents and scheduled tasks.
  - Limits depend mainly on available capacity.
- 🛡️ **Privacy:** 🟡 Used for training unless you opt out
  - Keeps your data: kept until you request deletion; some third-party models (e.g. Anthropic Fable 5 and 5.1) carry a 30-day provider safety retention
- 🤖 **Models:** Gemini Helium and Gemini Hydrogen (Free); Gemini Neon/Carbon on paid tiers
- 🧾 **Needs:** account (personal Google account)
- 📎 **Sources:** [Free terms](https://antigravity.google/docs/plans) · [Privacy policy](https://antigravity.google/terms)

### <img src="../images/logos/aws.png" width="20" height="20" alt=""> [Kiro](https://kiro.dev/) 🟡

<sub>by [Amazon Kiro](https://kiro.dev/)</sub>

- 🎁 **Free:** Kiro Free: $0/month, 50 credits per month, access to open-weight models, Claude Sonnet 4.5 and Claude Haiku 4.5, with limits; not available in Kiro Enterprise or AWS GovCloud (US) regions.
- 🛡️ **Privacy:** 🟡 Used for training unless you opt out
  - Keeps your data: Free Tier inputs may be stored up to 60 days for abuse detection, even after opting out.
- 🤖 **Models:** Open-weight models, Claude Sonnet 4.5 and Claude Haiku 4.5
- 🧾 **Needs:** account
- 📎 **Sources:** [Free terms](https://kiro.dev/pricing/) · [Privacy policy](https://kiro.dev/docs/privacy-and-security/data-protection/)

### <img src="../images/logos/xai.png" width="20" height="20" alt=""> [Grok Build](https://cursor.com) 🟡

<sub>by [SpaceX SI (xAI)](https://spacexsi.com) · formerly Cursor</sub>

- 🎁 **Free:** Free plan: $0/month, limited AI usage, limited Chat requests, limited Grok Build agent requests.
- 🛡️ **Privacy:** 🟡 Used for training unless you opt out
  - Keeps your data: Deleted conversations and Private Chat removed within 30 days unless de-identified or pseudonymized and disassociated from the account, or retained for safety, security or legal reasons.
- 🤖 **Models:** [Grok (exact free-tier model version not stated)](https://docs.grok.com/build/agents-window/models-and-pricing)
- 🧾 **Needs:** account; no card stated for Free
- 📎 **Sources:** [Free terms](https://grok.com/pricing) · [Privacy policy](https://spacexsi.com/legal/faq)

### <img src="../images/logos/openai.png" width="20" height="20" alt=""> [Codex](https://openai.com/codex) 🟡

<sub>by [OpenAI](https://openai.com)</sub>

- 🎁 **Free:** ChatGPT Free ($0/month) includes limited Codex: GPT-6 Luna at Standard speed in the Codex desktop app, subject to rollout.
  - Web, CLI, IDE extension and iOS access start at Plus ($20/month).
- 🛡️ **Privacy:** 🟡 Used for training unless you opt out
- 🤖 **Models:** [GPT-6 Luna](https://learn.chatgpt.com/docs/pricing)
- 🧾 **Needs:** account (free ChatGPT account); Codex desktop app
- 📎 **Sources:** [Free terms](https://learn.chatgpt.com/docs/pricing) · [Privacy policy](https://openai.com/policies/how-your-data-is-used-to-improve-model-performance/)

### <img src="../images/logos/mistral.png" width="20" height="20" alt=""> [Mistral Vibe](https://docs.mistral.ai/vibe/code/cli) 🟡

<sub>by [Mistral AI](https://mistral.ai/)</sub>

- 🎁 **Free:** [Free mode](https://docs.mistral.ai/admin/billing-usage/subscriptions) (default for new accounts): limited coding sessions and limited messages, included monthly Vibe usage only, no number published.
  - The [CLI](https://docs.mistral.ai/vibe/code/cli/install-setup) can also use local models or an API key from any OpenAI-compatible provider.
- 🛡️ **Privacy:** 🟡 Used for training unless you opt out
- 🤖 **Models:** Mistral-hosted models (not named for the Free plan)
- 🧾 **Needs:** Mistral account for Mistral-hosted models; card requirement not stated
- 📎 **Sources:** [Free terms](https://mistral.ai/pricing) · [Privacy policy](https://help.mistral.ai/en/articles/455207-can-i-opt-out-of-my-input-or-output-data-being-used-for-training)

### <img src="../images/logos/aider.png" width="20" height="20" alt=""> [Aider CLI](https://aider.chat) ➖

<sub>by [Aider](https://aider.chat)</sub>

- 🎁 **Free:** Aider documents OpenRouter's free models ("OpenRouter offers free access to many models, with limitations on daily usage"); the same page still lists Google's Gemini 2.5 Pro Exp under Free models as working very well with aider.
- 🛡️ **Privacy:** ➖ Not applicable
  - Keeps your data: set by the provider you configure
- 🤖 **Models:** [OpenRouter free models (various)](https://aider.chat/docs/llms.html)
- 🧾 **Needs:** API key (free API key with the chosen provider)
- 📎 **Sources:** [Free terms](https://aider.chat/docs/llms.html)

### <img src="../images/logos/jetbrains.png" width="20" height="20" alt=""> Junie Local ❔

<sub>by [JetBrains](https://www.jetbrains.com/) · Junie CLI with a model on your own machine</sub>

- 🎁 **Free:** Free: no registration, subscription, credits or card, and no quotas.
  - Needs macOS 26 or higher on Apple Silicon M4 or newer with 48 GB RAM or more, or Windows 11 with an NVIDIA RTX GPU (Ampere or newer) with 12 GB VRAM or more; about 21 GB free disk ([requirements](https://junie.jetbrains.com/docs/junie-local.html)).
  - No Linux support is listed.
- 🛡️ **Privacy:** ❔ Not stated in the public policy
  - Keeps your data: not applicable (local)
- 🤖 **Models:** Qwen3.6-27B, Qwen3.8-3.6-27B-blend
- 🧾 **Needs:** supported Mac or Windows PC; Junie CLI; no account or card
- 📎 **Sources:** [Free terms](https://blog.jetbrains.com/junie/2026/10/junie-local-rtx-spark/)

### Qoder ❔

<sub>by Qoder</sub>

- 🎁 **Free:** [Free plan](https://docs.qoder.com/account/pricing): basic models for a limited number of messages, limited completions and next edits, and your own API key.
  - Daily and monthly limits apply (numbers not published).
  - Eligible new users get a one-time 2-week Pro trial with 300 credits. [Desktop app](https://qoder.com/download) for Windows 10+, macOS 12+ and Linux. [CLI](https://docs.qoder.com/cli/installation): macOS and Linux `curl -fsSL https://qoder.com/install / bash`
  - Windows (PowerShell, Arm PCs not supported) `irm https://qoder.com/install.ps1 / iex`.
- 🛡️ **Privacy:** ❔ Not stated in the public policy
  - Keeps your data: content used for research and development: up to five years, de-identified
- 🤖 **Models:** Basic models (not named)
- 🧾 **Needs:** Qoder account; card requirement not stated
- 📎 **Sources:** [Free terms](https://docs.qoder.com/account/pricing) · [Privacy policy](https://qoder.com/privacy-policy)

### <img src="../images/logos/kilo-code.png" width="20" height="20" alt=""> [Kilo Code (VS Code/JetBrains/CLI) via Kilo Gateway, 'Auto Free'](https://kilo.ai/docs/getting-started/using-kilo-for-free) ❌

<sub>by [Kilo Code](https://kilo.ai/)</sub>

- 🎁 **Free:** $0/mo, no hosted credit required; 'Auto Free' routes requests to free models through Kilo Gateway where available, alongside BYOK and local (Ollama) options.
- 🛡️ **Privacy:** ❌ Free-tier data can be used for training
- 🤖 **Models:** [Auto Free (picks from Kilo Gateway's free-model pool; rotates)](https://kilo.ai/pricing)
- 🧾 **Needs:** none (anonymous use allowed, 200 requests an hour per IP); a free kilo.ai account lifts that cap
- 📎 **Sources:** [Free terms](https://kilo.ai/pricing) · [Privacy policy 1](https://kilo.ai/docs/code-with-ai/agents/auto-model) · [Privacy policy 2](https://kilo.ai/docs/gateway/models-and-providers)

### <img src="../images/logos/windsurf.png" width="20" height="20" alt=""> [Windsurf / Devin](https://devin.ai/desktop) ❌

<sub>by [Windsurf (Cognition)](https://cognition.ai)</sub>

- 🎁 **Free:** Free plan: $0, light quota to code with agents, limited model availability, unlimited inline edits, unlimited Tab completions, and the Free SWE model at Slow speed.
  - Limited-time offer, claim by 1/3/27: [Free with ChatGPT](https://docs.devin.ai/admin/billing/chatgpt) gives $200 of Devin Cloud credit for 30 days plus Devin Bots, no card; it needs a paid ChatGPT plan (Go, Plus, Pro or Business) and a connected GitHub account.
- 🛡️ **Privacy:** ❌ Free-tier data can be used for training
  - Keeps your data: data processed through Devin is kept for the duration of the customer relationship.
- 🤖 **Models:** [Free SWE model (Slow on Free); limited model availability otherwise](https://devin.ai/pricing)
- 🧾 **Needs:** account; no card stated
- 📎 **Sources:** [Free terms](https://devin.ai/pricing) · [Privacy policy](https://docs.devin.ai/admin/security)

### Freebuff ❌

<sub>by Freebuff</sub>

- 🎁 **Free:** Free plan paid for by ads: 30 hours of use refilled daily, which gives 15 hours a day on DeepSeek V4.1 Flash or 10 on its Fast version, with unlimited messages in each session.
  - Freebuff also calls itself unlimited, but these are the figures on its plans page, for accounts with full access.
  - Any terminal: `npm install -g freebuff`, then run `freebuff` in your project folder; on Windows, [install Node.js and Git for Windows first](https://github.com/CodebuffAI/freebuff/blob/main/WINDOWS.md).
  - The [desktop app](https://github.com/CodebuffAI/freebuff) is for Windows, macOS and Linux.
- 🛡️ **Privacy:** ❌ Free-tier data can be used for training
  - Keeps your data: data collected for AI training may be kept and may not be removable
- 🤖 **Models:** DeepSeek V4.1 Flash (the picker lists more free models)
- 🧾 **Needs:** Freebuff account; no subscription, credit card or API key
- 📎 **Sources:** [Free terms](https://freebuff.com/plans) · [Privacy policy](https://freebuff.com/privacy-policy)

### Freepi CLI ❌

<sub>by Freepi</sub>

- 🎁 **Free:** Unlimited free Particle-1 for signed-in CLI and desktop users, [for a limited time](https://freepi.ai/docs/models-and-limits) (no end date published), paid for by terminal ads.
  - DeepSeek V4.1 Flash and GLM 5.3 Flash are free too, but they [use your daily allowance](https://freepi.ai/docs/models-and-limits) (amount not published) and may be busy.
  - Run `/usage` to see what is left and `/model` to switch.
  - The CLI [runs on Windows, macOS and Linux](https://freepi.ai/pricing) with Node.js 22.15 or newer: `npx -y free-pi-cli@latest`.
- 🛡️ **Privacy:** ❌ Free-tier data can be used for training
  - Keeps your data: session traces may be kept indefinitely
- 🤖 **Models:** Particle-1, DeepSeek V4.1 Flash, GLM 5.3 Flash
- 🧾 **Needs:** GitHub, Google or email account; no card
- 📎 **Sources:** [Free terms](https://freepi.ai/cli) · [Privacy policy](https://freepi.ai/privacy)

## 📚 Sources

Every public page this section cites, opened and checked:

1. <https://docs.github.com/en/copilot/get-started/plans>
2. <https://junie.jetbrains.com/>
3. <https://junie.jetbrains.com/docs/junie-lite.html>
4. <https://antigravity.google/pricing>
5. <https://antigravity.google/docs>
6. <https://antigravity.google/download>
7. <https://code.visualstudio.com/docs/setup/copilot>
8. <https://junie.jetbrains.com/docs/junie-cli.html>
9. <https://junie.jetbrains.com/blog/junie-lite/>
10. <https://junie.jetbrains.com/docs/junie-local.html>
11. <https://blog.jetbrains.com/junie/2026/10/junie-local-rtx-spark/>
12. <https://kiro.dev/docs/getting-started/installation/>
13. <https://kiro.dev/>
14. <https://aws.amazon.com/blogs/devops/amazon-q-developer-end-of-support-announcement/>
15. <https://kilo.ai/docs/getting-started/using-kilo-for-free>
16. <https://docs.mistral.ai/vibe/code/cli/install-setup>
17. <https://help.mistral.ai/en/articles/455207-can-i-opt-out-of-my-input-or-output-data-being-used-for-training>
18. <https://docs.qoder.com/cli/installation>
19. <https://opencode.ai/console>
20. <https://opencode.ai/>
21. <https://opencode.ai/docs/console/models/>
22. <https://www.jetbrains.com/>
23. <https://www.jetbrains.com/legal/docs/terms/product_data_collection_faq/>
24. <https://www.jetbrains.com/help/ai-assistant/licensing-and-subscriptions.html>
25. <https://github.com/>
26. <https://github.blog/news-insights/company-news/updates-to-github-copilot-interaction-data-usage-policy/>
27. <https://antigravity.google/>
28. <https://www.google.com/>
29. <https://antigravity.google/docs/plans>
30. <https://antigravity.google/terms>
31. <https://kiro.dev/pricing/>
32. <https://kiro.dev/docs/privacy-and-security/data-protection/>
33. <https://cursor.com>
34. <https://spacexsi.com>
35. <https://docs.grok.com/build/agents-window/models-and-pricing>
36. <https://grok.com/pricing>
37. <https://spacexsi.com/legal/faq>
38. <https://openai.com/codex>
39. <https://openai.com>
40. <https://learn.chatgpt.com/docs/pricing>
41. <https://openai.com/policies/how-your-data-is-used-to-improve-model-performance/>
42. <https://docs.mistral.ai/vibe/code/cli>
43. <https://mistral.ai/>
44. <https://docs.mistral.ai/admin/billing-usage/subscriptions>
45. <https://mistral.ai/pricing>
46. <https://aider.chat>
47. <https://aider.chat/docs/llms.html>
48. <https://docs.qoder.com/account/pricing>
49. <https://qoder.com/download>
50. <https://qoder.com/privacy-policy>
51. <https://kilo.ai/>
52. <https://kilo.ai/pricing>
53. <https://kilo.ai/docs/code-with-ai/agents/auto-model>
54. <https://kilo.ai/docs/gateway/models-and-providers>
55. <https://devin.ai/desktop>
56. <https://cognition.ai>
57. <https://docs.devin.ai/admin/billing/chatgpt>
58. <https://devin.ai/pricing>
59. <https://docs.devin.ai/admin/security>
60. <https://github.com/CodebuffAI/freebuff/blob/main/WINDOWS.md>
61. <https://github.com/CodebuffAI/freebuff>
62. <https://freebuff.com/plans>
63. <https://freebuff.com/privacy-policy>
64. <https://freepi.ai/docs/models-and-limits>
65. <https://freepi.ai/pricing>
66. <https://freepi.ai/cli>
67. <https://freepi.ai/privacy>

---

[🏠 Home](../README.md) · [◀ Free chat apps](03-chat-apps.md) · [OpenCode free models ▶](05-opencode.md)

<sub>Last updated 1/2/27. Public sources only.</sub>
