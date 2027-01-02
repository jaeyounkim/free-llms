[🏠 Home](../README.md) · [Glossary: the words on these pages, in plain English ▶](02-glossary.md)

# 🚀 Quick start: use a free model in 5 minutes

Pick the path that matches what you want to do. Each one takes 2 to 4 steps, with commands copied from the official docs.

```mermaid
flowchart LR
  S(["What do you want?"]) --> A["💬 Chat in a browser<br/>Path 1"]
  S --> B["🧑‍💻 Code in the terminal<br/>Path 2"]
  S --> C["🧩 Code in VS Code<br/>Path 3"]
  S --> D["🔌 Call an API from a script<br/>Path 4"]
  S --> E["🔒 Keep everything on my machine<br/>Path 5"]
```

Marks: 🔒 fully local, ✅ no training on your data, 🟡 trains unless you [opt out](02-glossary.md#opt-out), ❌ trains, no opt-out. [What the marks mean](16-privacy.md).

![The privacy marks used throughout this guide](../images/privacy_marks.png)

> 📑 **On this page:** [1. Chat in a browser, no install](#1-chat-in-a-browser-no-install) · [2. Code in the terminal with OpenCode](#2-code-in-the-terminal-with-opencode) · [3. Code in VS Code for free](#3-code-in-vs-code-for-free) · [4. Call a free API from a script](#4-call-a-free-api-from-a-script) · [5. Run a model fully privately on your own machine](#5-run-a-model-fully-privately-on-your-own-machine) · [Troubleshooting (from official docs only)](#troubleshooting-from-official-docs-only)

## 1. Chat in a browser, no install

**Which one should I pick?** Anyone who wants to paste a question into a browser right now, with no account and no training on your chats.

- <img src="../images/logos/duckduckgo.png" width="20" height="20" alt=""> **[Duck.ai](https://duck.ai)** (duck.ai): ✅ no training, no account needed
  1. Go to [duck.ai](https://duck.ai) and start typing.
     - No sign-up, no login.
  2. Pick a model from the model switcher.
     - Options: GPT-6 Luna, GPT-5.4 mini, Claude Haiku 5.5, Mistral Small 4, gpt-oss-120b, or Gemma 4 31B.
  3. Free use has a daily limit ([DuckDuckGo's usage limits page](https://duckduckgo.com/duckduckgo-help-pages/duckai/usage-limits) gives no number).
     - To clear chats even locally, use the in-app Fire Button (Duck.ai's own, not the browser's main one).
  - **Privacy:** already off by default. [DuckDuckGo's privacy help page](https://duckduckgo.com/duckduckgo-help-pages/duckai/ai-chat-privacy) states "By default, Duck.ai does not record or store any of your chats," and model providers agree to "Never use your Duck.ai conversations to train their models," so there is no toggle to flip.

- <img src="../images/logos/google.png" width="20" height="20" alt=""> **[Gemini app](https://gemini.google.com)** (gemini.google.com): 🟡 trains unless you opt out, needs a Google account
  1. Go to [gemini.google.com](https://gemini.google.com) and sign in with a Google account.
  2. Use Auto mode.
     - Free has no manual model picker: Auto picks Gemini Helium or a fast, lightweight model for each prompt ([Google's model help page](https://support.google.com/gemini/answer/18648722)).
  3. To [opt out](02-glossary.md#opt-out) of training: Settings > Gemini History > turn History Off (or "Turn off and delete history").
     - Even with History off, Google still keeps chats about 2 months, and human-reviewed chats up to 3 years.

## 2. Code in the terminal with OpenCode

**Which one should I pick?** Developers who want a coding agent in the terminal with no account, as long as they stick to the free-marked models.

1. Install.
   - macOS and Linux: `curl -fsSL https://opencode.ai/v2/install | bash`
   - Windows (PowerShell): `winget install --id Anomaly.OpenCode --exact`, or `npm install -g @opencode/cli` (needs Node.js). The [OpenCode docs](https://opencode.ai/docs/) say the `curl` command does not work in PowerShell, and WinGet can lag behind the latest version.
   - macOS and Linux alternatives: `brew install anomalyco/tap/opencode-v2` or `npm install -g @opencode/cli`.
2. Run `opencode` in your project folder.
   - [No account is needed](https://opencode.ai/) for the free models.
   - At work or in a team? A [policy can block](https://opencode.ai/docs/policies/) this signed-out free tier.
3. Type `/models` and pick a model marked "Free" (most end in the word Free).
   - Prefer a ✅ model: the [OpenCode page](05-opencode.md) shows how much each free model gives you and whether it keeps your data.

## 3. Code in VS Code for free

**Which one should I pick?** Anyone who already lives in VS Code and wants Copilot's free tier, or a free, card-free coding agent for JetBrains IDEs.

- <img src="../images/logos/github.png" width="20" height="20" alt=""> **[GitHub Copilot Free](https://docs.github.com/en/copilot/get-started/plans)**
  1. In VS Code, select **Sign In** in the title bar.
     - Or the Copilot icon in the Status Bar, or Accounts menu > "Sign in to use GitHub Copilot".
  2. Sign in with a GitHub account.
     - Without a paid Copilot plan, you are automatically enrolled in Copilot Free.
  3. GitHub's own docs: Copilot Free is "Limited to 2000 completions per month," plus a monthly allowance of AI credits for chat.
  - **Privacy** (🟡, opt-out available): since 4/24/26 Copilot Free interactions may train GitHub's AI models unless you [opt out](02-glossary.md#opt-out).
    - To opt out: click your profile picture (top-right) > Copilot settings > find "Allow GitHub to use my data for AI model training" > set to Disabled.

- <img src="../images/logos/jetbrains.png" width="20" height="20" alt=""> **JetBrains Junie Lite** (works across JetBrains IDEs)
  1. Install the CLI.
     - macOS and Linux: `curl -fsSL https://junie.jetbrains.com/install.sh | bash`
     - Windows (PowerShell): `powershell -NoProfile -Command "iex (irm 'https://junie.jetbrains.com/install.ps1')"`
     - Or open Air in your JetBrains IDE, where Junie is already selected.
  2. If you installed the CLI, run `junie` in your project folder. If you chose Air, stay in the IDE. Either way, sign in with your JetBrains account and pick **Junie Lite**. No card needed.
     - JetBrains' pages disagree on an end date. The [Junie Lite docs](https://junie.jetbrains.com/docs/junie-lite.html) say it "is a standing free tier, not a trial". The [home page](https://junie.jetbrains.com/) and [launch post](https://junie.jetbrains.com/blog/junie-lite/) still say the offer is valid until 12/31/26. From 1/1/27, check those pages before you rely on it.
     - The docs name GPT-6 Luna as the current model, and say it may change. No quota number is published. Other models need your own key or paid credits.
  3. Give it a task; it reads the code, writes a plan, makes the change and runs tests.
  - **Privacy:** ✅ no training by default, but on a non-commercial IDE license data sharing is on until you [switch it off](17-privacy-settings.md).

## 4. Call a free API from a script

**Which one should I pick?** Developers writing their own script or app who want an OpenAI-compatible [`base_url`](02-glossary.md#base-url) + [API key](02-glossary.md#api-key), either many free models in one place (OpenRouter) or Google's Gemini free tier (AI Studio, which trains on your data).

- <img src="../images/logos/openrouter.png" width="20" height="20" alt=""> **[OpenRouter](https://openrouter.ai/)** (a `:free` model, mark varies by model, pick a ✅ one if you care about training)
  1. Sign in and create a key at `openrouter.ai/keys`.
     - Save it in your terminal: `export OPENROUTER_API_KEY="your-key"`
     - The command below is for Bash. On Windows, use WSL or Git Bash.
  2. Send it as a Bearer token, per OpenRouter's own auth docs ("Send one credential per request in the Authorization header as `Bearer <credential>`").
```bash
curl https://openrouter.ai/api/v1/chat/completions \
  -H "Authorization: Bearer $OPENROUTER_API_KEY" -H "Content-Type: application/json" \
  -d '{"model": "google/gemma-4-31b-it:free", "messages": [{"role": "user", "content": "Hello"}]}'
```
  3. Default: data collection is set to "allow," so free models can route through providers that may train.
     - Turn it off at openrouter.ai/settings/privacy, or add `"provider": {"data_collection": "deny"}` to a single request.

- <img src="../images/logos/google.png" width="20" height="20" alt=""> **[Google AI Studio](https://aistudio.google.com/)** (Gemini API free tier, [how to get an API key](https://aistudio.google.com/docs/api-key)): ❌ trains, no opt-out
  1. Sign in and create a key at `aistudio.google.com/apikey` ([how](https://aistudio.google.com/docs/api-key)).
     - Save it in your terminal: `export GEMINI_API_KEY="your-key"`
     - The command below is for Bash. On Windows, use WSL or Git Bash.
  2. Google's own [OpenAI-compatibility docs](https://ai.google.dev/gemini-api/docs/openai) give this call. `gemini-helium` is listed as free of charge on the [free tier](https://ai.google.dev/gemini-api/docs/pricing):
```bash
curl "https://generativelanguage.googleapis.com/v1beta/openai/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $GEMINI_API_KEY" \
  -d '{"model": "gemini-helium", "messages": [{"role": "user", "content": "Explain to me how AI works"}]}'
```
  3. There is no opt-out switch for the free tier; treat anything you send as usable for training.
  4. **Prefer Python, or on Windows without WSL?** These steps cover Windows, macOS and Linux.
     - Make a [virtual environment](https://packaging.python.org/en/latest/guides/installing-using-pip-and-virtual-environments/) (a private folder for this project's packages).
     - macOS and Linux: `python3 -m venv .venv`, then `source .venv/bin/activate`
     - Windows (PowerShell): `py -m venv .venv`, then `.venv\Scripts\Activate.ps1`. If PowerShell blocks that script, see the execution policy note in [Python's venv docs](https://docs.python.org/3/library/venv.html).
     - Install the [OpenAI library](https://github.com/openai/openai-python): `pip install openai`
     - Save Google's [example](https://ai.google.dev/gemini-api/docs/openai) below as `hello.py`. Put your key in place of `GEMINI_API_KEY`, and do not share that file. Run `python hello.py`.
```python
from openai import OpenAI

client = OpenAI(
    api_key="GEMINI_API_KEY",
    base_url="https://generativelanguage.googleapis.com/v1beta/openai/"
)

response = client.chat.completions.create(
    model="gemini-helium",
    messages=[
        {"role": "system", "content": "You are a helpful assistant."},
        {"role": "user", "content": "Explain to me how AI works"}
    ]
)

print(response.choices[0].message)
```

## 5. Run a model fully privately on your own machine

**Which one should I pick?** Anyone with confidential data, or anyone who just wants a model with no account, no internet dependency and no [rate limit](02-glossary.md#rate-limit), at the cost of needing a decent machine.

- <img src="../images/logos/ollama.png" width="20" height="20" alt=""> **Ollama** 🔒
  1. Install.
     - macOS: install and open the app from [ollama.com/download](https://ollama.com/download). Or run `brew install ollama`, then `ollama serve`, leave it running and use a second Terminal tab for step 2. [Ollama's download page](https://ollama.com/download/mac) also offers `curl -fsSL https://ollama.com/install.sh | sh` for macOS.
     - Linux: `curl -fsSL https://ollama.com/install.sh | sh`.
     - Windows (PowerShell): `irm https://ollama.com/install.ps1 | iex`.
  2. Run a small model: `ollama run gpt-oss:20b`.
  3. RAM guidance, straight from Ollama's gpt-oss model page:
     - The 20B model needs "as little as 16GB memory."
     - The larger 120B model needs a single 80GB GPU.
     - Check the memory you have before picking a size.

- <img src="../images/logos/lm-studio.png" width="20" height="20" alt=""> **[LM Studio](https://lmstudio.ai/download)** 🔒
  1. Download LM Studio from [lmstudio.ai/download](https://lmstudio.ai/download).
  2. Open the Discover tab (⌘+2 on Mac, Ctrl+2 on Windows/Linux, per LM Studio's own docs), search for a small model such as Gemma or Qwen.
  3. Choose a 4-bit [quantized](02-glossary.md#quantization) download ("Choose a 4-bit option or higher if your machine is capable enough for running it") and load it.
     - LM Studio's docs do not publish a specific RAM number for this step; use Ollama's 16GB gpt-oss-20b figure above as a rough reference point for a similarly sized model.

## Troubleshooting (from official docs only)

- **Duck.ai: blocked immediately after starting a chat**
  - DuckDuckGo's help page: this can happen "due to the way we anonymously enforce usage limits," especially on a VPN or cellular network.
  - Try switching VPN location or switching from cellular to WiFi. Free use has a daily limit.
- **OpenRouter: 429 / rate limited**
  - OpenRouter's rate-limits docs show a per-account limit on free models: 20 requests a minute, 50 requests a day.
  - This rises to 1,000 requests a day once you have bought $10 of credits.
- **Groq: rate limit error**
  - Groq's rate-limits docs: each free model is capped per organization, for example gpt-oss-120b at 10 requests/minute and 100 requests/day.
  - Wait for the per-minute or per-day reset.
- **GitHub Copilot Free: "completions limit reached"**
  - GitHub's own plans page: Copilot Free is "Limited to 2000 completions per month."
  - It resets the next month or requires upgrading.
- **OpenCode / OpenRouter: a free model disappeared**
  - OpenCode's Console models docs say each free model is free "for a limited time."
  - Re-run `/models` (OpenCode) or re-check the models list (OpenRouter) for a current free name.

## 📚 Sources

Every public page this section cites, opened and checked:

1. <https://duck.ai>
2. <https://duckduckgo.com/duckduckgo-help-pages/duckai/usage-limits>
3. <https://duckduckgo.com/duckduckgo-help-pages/duckai/ai-chat-privacy>
4. <https://gemini.google.com>
5. <https://support.google.com/gemini/answer/18648722>
6. <https://opencode.ai/docs/>
7. <https://opencode.ai/>
8. <https://opencode.ai/docs/policies/>
9. <https://docs.github.com/en/copilot/get-started/plans>
10. <https://junie.jetbrains.com/docs/junie-lite.html>
11. <https://junie.jetbrains.com/>
12. <https://junie.jetbrains.com/blog/junie-lite/>
13. <https://openrouter.ai/>
14. <https://aistudio.google.com/>
15. <https://aistudio.google.com/docs/api-key>
16. <https://ai.google.dev/gemini-api/docs/openai>
17. <https://ai.google.dev/gemini-api/docs/pricing>
18. <https://packaging.python.org/en/latest/guides/installing-using-pip-and-virtual-environments/>
19. <https://docs.python.org/3/library/venv.html>
20. <https://github.com/openai/openai-python>
21. <https://ollama.com/download>
22. <https://ollama.com/download/mac>
23. <https://lmstudio.ai/download>

---

[🏠 Home](../README.md) · [Glossary: the words on these pages, in plain English ▶](02-glossary.md)

<sub>Last updated 1/2/27. Public sources only.</sub>
