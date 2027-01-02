# Changelog

Reader-facing content changes to this site, newest day first.

## 1/2/27

### Added
- [💬 Free chat apps](docs/03-chat-apps.md): Added Muse, Meta's personal agent app (free for most needs, ages 18+, in the US, EU, UK, Canada, India and some other countries; trains on your data unless you opt out in Muse settings)
- [💬 Free chat apps](docs/03-chat-apps.md): ChatGPT Free: added Live 1.2 voice chats (audio only on the free plan)
- [💬 Free chat apps](docs/03-chat-apps.md): ChatGPT Free: added scheduled tasks (up to 3 active, each running at most once a day)
- [💬 Free chat apps](docs/03-chat-apps.md): Gemini app: added free background tasks in Gemini Live on Android and iOS (ages 18+; not in the EEA, UK, Switzerland or Nigeria)
- [OpenCode free models](docs/05-opencode.md): Added help for OpenCode's "Free usage limit reached" message: there is a daily limit on free messages (the number is not published), and free models need OpenCode v2
- [OpenCode free models](docs/05-opencode.md): Added how to move from OpenCode v1 to v2: check your version, download the v2 desktop app by hand, remove the v1 npm package first, and do not use Chocolatey or Scoop on Windows
- [OpenCode free models](docs/05-opencode.md): Added that the OpenCode `curl` install command runs in Git Bash on Windows, and that there is a desktop app for macOS, Windows and Linux
- [🧑‍💻 Free coding agents and IDEs](docs/04-coding-tools.md): Added install steps for Qoder CLI on macOS, Linux and Windows (Windows on Arm is not currently supported)
- [🧰 Use your local model from your tools](docs/14-local-tools.md): Added how to use Claude Code with LM Studio, with commands for macOS, Linux, and Windows PowerShell
- [🧰 Use your local model from your tools](docs/14-local-tools.md): Added the Windows command for setting an Ollama API key for Aider, next to the macOS and Linux one
- [🧰 Use your local model from your tools](docs/14-local-tools.md): Added Open WebUI Desktop, a free installer app for Windows, macOS, and Linux that does not need Docker
- [🧰 Use your local model from your tools](docs/14-local-tools.md): Added steps to connect LM Studio, llama.cpp, or vLLM to Open WebUI
- [🏆 How good are the free models?](docs/18-rankings.md): Added Xing4.1-Flash to the rankings data (Artificial Analysis Intelligence Index score 33)
- [🚫 Checked and not free](docs/19-not-free.md): Added Amp to the not-free list: Amp Free ($10 of free usage a day) has been closed to new sign-ups since 2/10/26, and the $0 Hobby plan needs your own subscription, API keys or paid Amp credits
- [🚫 Checked and not free](docs/19-not-free.md): Added the Replit Starter plan to the not-free list: closed to new builders since November 2026; eligible new users can try Replit Core with a 3-day free trial
- [🚫 Checked and not free](docs/19-not-free.md): Added Together AI's billing page as the source for its $15 minimum first credit purchase

### Changed
- [💬 Free chat apps](docs/03-chat-apps.md): ChatGPT Free: noted that OpenAI's own pages disagree on the free model (GPT-6 Luna or GPT-5.6 Luna)
- [💬 Free chat apps](docs/03-chat-apps.md): ChatGPT Free: noted that official support for the desktop app on Intel Macs ends 1/15/27 (existing installs are not disabled)
- [OpenCode free models](docs/05-opencode.md): Replaced the OpenCode "Not stated" privacy note: a model that is not in OpenCode's exceptions list follows its default policy of zero retention and no training
- [🧑‍💻 Free coding agents and IDEs](docs/04-coding-tools.md): Updated the Junie Lite end date note in Quick picks: JetBrains' home page still showed 12/31/26 on 1/2/27, while its docs say the free tier does not expire
- [🔧 Privacy settings: switch training off](docs/17-privacy-settings.md): Claude Free: clarified how long chats flagged as breaking the Usage Policy are kept (inputs and outputs up to 2 years, safety classification scores up to 7 years)
- [🔧 Privacy settings: switch training off](docs/17-privacy-settings.md): OpenCode Zen: noted that DeepSeek V4.1 Flash 1214 Free and Hy4.1 flash Free are listed as zero retention and no training
- [🔧 Privacy settings: switch training off](docs/17-privacy-settings.md): ChatGPT Free: updated the iOS and Android opt-out steps to start from the Home tab if you see one

## 1/1/27

### Added
- [🆓 Free LLM Models](README.md): Added a link to the steps for switching off Junie Lite data sharing, which is on by default with a non-commercial JetBrains IDE license
- [🧑‍💻 Free coding agents and IDEs](docs/04-coding-tools.md): Added Junie Local from JetBrains (free, runs Qwen3.6-27B or Qwen3.8-3.6-27B-blend on your own machine; needs macOS 26 or higher on M4 or newer with 48 GB RAM, or Windows 11 with an NVIDIA RTX GPU with 12 GB VRAM), with install steps for macOS and Windows; no Linux support is listed
- [🧑‍💻 Free coding agents and IDEs](docs/04-coding-tools.md): Added Crux-Alpha Free on OpenCode (free for a limited time, no account needed; your data may be used for training; not available in the US)
- [🧑‍💻 Free coding agents and IDEs](docs/04-coding-tools.md): Added the 🔒 local mark to the privacy marks list
- [🧰 Use your local model from your tools](docs/14-local-tools.md): Added LM Studio's LM Link to the local tools guide: use models on a stronger computer from your laptop, iPhone or iPad. Free for up to 5 devices during the preview (access is rolling out in batches, login required), with setup steps for Windows, macOS and Linux.
- [🔧 Privacy settings: switch training off](docs/17-privacy-settings.md): Added Crux-Alpha Free to the OpenCode models to avoid if you do not want your data kept or used (trial use only, not available in the US)
- [🆓 Free LLM Models](README.md): Added a link for Kimi K3.2 Flash, pointing to Kimi's weekly product update
- [💳 Use free models with Claude Code, Codex and Copilot](docs/09-with-paid-tools.md): Added a note that Anthropic does not support using Claude Code with non-Claude models through any gateway, such as OpenRouter
- [💳 Use free models with Claude Code, Codex and Copilot](docs/09-with-paid-tools.md): Added a warning that VS Code will remove the older Local agent harness in February 2027, and that using your own models in the Copilot harness is experimental and may change or be removed
- [💳 Use free models with Claude Code, Codex and Copilot](docs/09-with-paid-tools.md): Added a note that free OpenCode chat models work only inside OpenCode, not from Claude Code, Codex or other apps
- [🚫 Checked and not free](docs/19-not-free.md): Added Ollama cloud models to the not-free list (billed per token, no free cloud allowance listed; Pro is $20 a month with $60 of usage credits; running models on your own computer needs no subscription)

### Changed
- [🆓 Free LLM Models](README.md): Changed where Junie Lite is suggested: it is now listed for JetBrains IDEs and the terminal, no longer for VS Code
- [🆓 Free LLM Models](README.md): Updated the Junie Lite end date note: on 1/1/27 its home page still said the offer is valid until 12/31/26, while its docs say the free tier does not expire
- [🧑‍💻 Free coding agents and IDEs](docs/04-coding-tools.md): Updated the OpenCode privacy note: 8 of its 12 free models are exceptions to the no-training, zero-retention default (was 7 of 11)
- [🧑‍💻 Free coding agents and IDEs](docs/04-coding-tools.md): Updated the Junie Lite end date note: JetBrains' home page still showed 12/31/26 on 1/1/27, after that date had passed, while its docs say the free tier does not expire
- [🧑‍💻 Free coding agents and IDEs](docs/04-coding-tools.md): Updated Jules: its 12/31/26 wind-down date has passed, so the free offer has ended
- [🔧 Privacy settings: switch training off](docs/17-privacy-settings.md): Clarified for the Gemini app that with History off and no feedback sent, Google does not use your future chats for training, and that temporary chats are not used for training
- [🔧 Privacy settings: switch training off](docs/17-privacy-settings.md): Clarified that Vercel AI Gateway's per-request no-training setting works on any plan at no extra charge, does not cover requests that use your own provider key, and makes the request fail if no compliant provider exists
- [🔧 Privacy settings: switch training off](docs/17-privacy-settings.md): Clarified that Vercel's team-wide restrictions and zero data retention need a paid plan, purchased credits (free credits do not count) or an active Token Pass
- [🆓 Free LLM Models](README.md): Updated the Claude Sonnet and Claude Haiku link to Anthropic's current pricing page address
- [🆓 Free LLM Models](README.md): Updated the Kimi API Platform link to its current address
- [🚫 Checked and not free](docs/19-not-free.md): Updated Google Jules: its announced 12/31/26 wind-down date has passed, so the free offer has ended
- [🚫 Checked and not free](docs/19-not-free.md): Clarified the end date of the Fireworks AI free fine-tuning offer as 1/7/27

## 12/31/26

### Added
- [🛡️ Privacy: can I trust it with my data?](docs/16-privacy.md): Added Crux-Alpha Free to the OpenCode Zen privacy details: trial use only, no personal or confidential data, prompts may be kept and used to improve the model, hosted outside the US and EU, not available in the US
- [🔐 Private free models: free and no training on your data](docs/07-private-models.md): Added OVHcloud AI Endpoints, which says it never trains on your data: 2 requests a minute per model without an API key in its playground, or 400 a minute with a key (the key needs a payment method on file)
- [🔐 Private free models: free and no training on your data](docs/07-private-models.md): Added Olala-v1.0-mini-7A1B on OVHcloud (free, chat and tool calling, 32K context)
- [🔐 Private free models: free and no training on your data](docs/07-private-models.md): Added Olala-v1.0-summarise on OVHcloud (free, summaries, 62K context)
- [🔐 Private free models: free and no training on your data](docs/07-private-models.md): Added Olala-v1.0-translate on OVHcloud (free, translation, 8K context)
- [OpenCode free models](docs/05-opencode.md): Added Crux-Alpha Free to the OpenCode free models (free for a limited time, no published limit, 1,048,576-token context). It may keep your data and use it for training, is hosted outside the US and EU, and is not available in the US
- [OpenCode free models](docs/05-opencode.md): Added the context window for Big Pickle, DeepSeek V4.1 Flash 1214 Free and MiMo-V2.6-Flash Free on OpenCode: 200,000 tokens, with up to 32,000 output tokens (MiMo previously showed Xiaomi's general 1M figure)
- [OpenCode free models](docs/05-opencode.md): Added the context window for Tidepool Alpha Free (1,048,576 tokens), Iceman Free (262,144), Flint 1.1 Free (262,144), Muse Ember 1.1 Free (1,048,576) and Jev 1.13 Free (64,000)
- [OpenCode free models](docs/05-opencode.md): Added what Flint 1.1 Free (coding with tool calling) and Muse Ember 1.1 Free (agent work) are good for
- [🔌 Free model APIs](docs/06-free-apis.md): Added Gemini Live Duplex 1, live voice and video from Google AI Studio (free tier: 1 session at a time, 5 requests a minute, 65,000 tokens a minute, 5 requests a day; free use can train Google's models)
- [🔌 Free model APIs](docs/06-free-apis.md): Added North Small Translate, a translation model from Cohere (free trial key: 1,000 calls a month, not for production or commercial use; inputs and outputs can be used to improve Cohere's models)
- [🚀 Quick start: use a free model in 5 minutes](docs/01-quick-start.md): Added a note that a work or team policy can block OpenCode's signed-out free tier
- [📖 Glossary: the words on these pages, in plain English](docs/02-glossary.md): Added the term "MoE (mixture of experts)": a model built from many specialized parts, where only some run for each token
- [📖 Glossary: the words on these pages, in plain English](docs/02-glossary.md): Added the term "Zero data retention (ZDR)": the provider does not store your prompts and answers after replying, with exceptions for law and misuse
- [📖 Glossary: the words on these pages, in plain English](docs/02-glossary.md): Added to "Opt-out": Gemini Apps still saves new chats for around 2 months, even with History off
- [💳 Use free models with Claude Code, Codex and Copilot](docs/09-with-paid-tools.md): Added a notice for Intel Mac users: OpenAI ends official support for Codex CLI, its IDE extension and the ChatGPT desktop app there on 1/15/27. Existing installs are not disabled
- [💳 Use free models with Claude Code, Codex and Copilot](docs/09-with-paid-tools.md): Added a note that GitHub's llama.cpp download steps for running MAI Code 1.1 Flash and Flint NVFP4 locally in Copilot are for the Windows Arm64 CUDA build

### Changed
- [🛡️ Privacy: can I trust it with my data?](docs/16-privacy.md): Changed the number of OpenCode Zen free models that are exceptions to its zero-retention, no-training default from 7 of 11 to 8 of 12
- [OpenCode free models](docs/05-opencode.md): Noted that OpenCode's model database marks Tidepool Alpha Free as deprecated, and that it is still missing from the live model list
- [OpenCode free models](docs/05-opencode.md): Noted that Nemotron 3.5 Super VL Free is text only on OpenCode for now, because image input is temporarily disabled
- [OpenCode free models](docs/05-opencode.md): Changed the OpenCode install step for Windows to WinGet in PowerShell, with npm as the alternative
- [OpenCode free models](docs/05-opencode.md): Changed the OpenCode hosting note: models are hosted in the US and EU with exceptions, no longer all of them
- [🔌 Free model APIs](docs/06-free-apis.md): Updated SambaNova: still not free, and its docs now say every account needs a linked payment method and purchased credits; the old no-card free tier is no longer listed
- [🚀 Quick start: use a free model in 5 minutes](docs/01-quick-start.md): Corrected the OpenCode quick start: the free models need no account, so the sign-in step is gone
- [🚀 Quick start: use a free model in 5 minutes](docs/01-quick-start.md): Changed the OpenCode install steps for Windows to WinGet or npm in PowerShell, with a note that the `curl` command does not work in PowerShell and WinGet can lag behind the latest version
- [🚫 Checked and not free](docs/19-not-free.md): Changed the Jules shutdown note: export anything you need by 12/31/26, and the source page has the export steps

## 12/30/26

### Added
- [🚀 Quick start: use a free model in 5 minutes](docs/01-quick-start.md): Added the current Junie Lite model (GPT-6 Luna, may change) and that JetBrains publishes no quota number
- [🚀 Quick start: use a free model in 5 minutes](docs/01-quick-start.md): Added Python steps for calling the Gemini API free tier on Windows (PowerShell), macOS and Linux, so Windows users do not need WSL
- [💳 Use free models with Claude Code, Codex and Copilot](docs/09-with-paid-tools.md): Added how to run MAI Code 1.1 Flash and Flint NVFP4 locally in GitHub Copilot (public preview, Windows with an NVIDIA GPU only, uses no GitHub AI Credits), with memory and disk needs (96 GB RAM and 60 GB disk for MAI, 48 GB RAM and 23 GB disk for Flint), llama.cpp versions, Copilot CLI steps, offline mode and MAI's 256K context window
- [🔒 Run a model on your own machine](docs/10-run-locally.md): Added how to leave an Ollama chat: type `/bye`
- [🔒 Run a model on your own machine](docs/10-run-locally.md): Added how to turn off Ollama's cloud features so it stays local, with steps for macOS, Linux and Windows
- [OpenCode free models](docs/05-opencode.md): Added a note that a work or team policy can block OpenCode's free models when you are not signed in
- [🧑‍💻 Free coding agents and IDEs](docs/04-coding-tools.md): Added Junie CLI install steps for macOS, Linux and Windows, including how to pick the free Junie Lite model
- [🧑‍💻 Free coding agents and IDEs](docs/04-coding-tools.md): Added a note to use Air in JetBrains IDEs, because the old Junie plugin is off in version 2026.3 and was set to stop working in 2026.2 on 12/3/26
- [🔌 Free model APIs](docs/06-free-apis.md): Added NVIDIA API Catalog setup steps to the free APIs page: base URL, how to get a key, and the free limit (up to 40 requests a minute for most models). NVIDIA can use free trial inputs and outputs to improve its AI models

### Changed
- [🚀 Quick start: use a free model in 5 minutes](docs/01-quick-start.md): Changed the Junie Lite end date note: JetBrains' docs call it a standing free tier, while its home page and launch post still say the offer is valid until 12/31/26, so check again from 1/1/27
- [OpenCode free models](docs/05-opencode.md): Corrected the OpenCode start steps: the free chat models need no account (the page used to say a free sign-in was required)
- [🧑‍💻 Free coding agents and IDEs](docs/04-coding-tools.md): Freepi CLI: only Particle-1 is now unlimited and free (for a limited time). DeepSeek V4.1 Flash and GLM 5.3 Flash are still free, but they use your daily allowance and may be busy

## 12/29/26

### Added
- [🟥 Run models on AMD (Radeon, Ryzen AI)](docs/12-local-amd.md): Added a Windows shortcut for AMD PCs: the Adrenalin "AI Bundle" option installs Ollama, LM Studio, ComfyUI and PyTorch in one click (Radeon RX 7700 series or newer, or Ryzen AI 300, AI 400 or AI Max)
- [🟥 Run models on AMD (Radeon, Ryzen AI)](docs/12-local-amd.md): Added Qwen4 35B A3B as a model to try on a 32 GB Radeon AI PRO R9700 or a Ryzen AI Max+, with AMD's early speed figures for Windows and Ubuntu
- [🟥 Run models on AMD (Radeon, Ryzen AI)](docs/12-local-amd.md): Added LM Studio on Linux: AppImage for x64 and ARM64, needs Ubuntu 20.04 or newer, and versions newer than 22 are not well tested
- [📖 Glossary: the words on these pages, in plain English](docs/02-glossary.md): Token: added a rough size guide for English (100 tokens are about 75 words)
- [📖 Glossary: the words on these pages, in plain English](docs/02-glossary.md): Rate limit: added that on Groq you stop at whichever limit you reach first, and that going over returns the error 429 Too Many Requests
- [🧑‍💻 Free coding agents and IDEs](docs/04-coding-tools.md): Added Particle-1 and GLM 5.3 Flash to the Freepi CLI row: both are free and do not count against the daily allowance while Freepi labels them Free Unlimited
- [🧑‍💻 Free coding agents and IDEs](docs/04-coding-tools.md): Added Qoder, a coding app and CLI with a Free plan: basic models with daily and monthly limits (numbers not published), plus a one-time 2-week Pro trial with 300 credits for eligible new users
- [🍎 Run models on a Mac (Apple silicon)](docs/13-local-mac.md): Added Mistral 5 Nano (preview) for Macs with Splash 1.9.3: text and image input, the command to run it, its memory use, and its license limits for large companies and hosting businesses
- [🍎 Run models on a Mac (Apple silicon)](docs/13-local-mac.md): Added Muse Glimmer 1.5 for Macs with 32GB or more in Ollama (19GB download, Apache 2.0 license)
- [🍎 Run models on a Mac (Apple silicon)](docs/13-local-mac.md): Added steps to install Ollama as a Mac app instead of with Homebrew
- [🍎 Run models on a Mac (Apple silicon)](docs/13-local-mac.md): Added a Homebrew command to install the oMLX menu bar app: `brew install --cask omlx`
- [🏆 How good are the free models?](docs/18-rankings.md): Added Beam 1.0 to the rankings data (Artificial Analysis Intelligence Index score 15)

### Changed
- [📖 Glossary: the words on these pages, in plain English](docs/02-glossary.md): API key: split the command for storing your key into macOS/Linux and Windows PowerShell versions, and noted that the PowerShell one lasts only for the current window
- [📖 Glossary: the words on these pages, in plain English](docs/02-glossary.md): Opt-out: explained what switching off History in Gemini Apps does (future chats are not used for training, unless you send feedback) and does not do (chats already reviewed by humans are kept for up to 3 years)
- [🔌 Free model APIs](docs/06-free-apis.md): Updated NVIDIA Nemotron 3.5 Lightning 30B: free endpoint on its own model page, with a 1M-token context
- [🔌 Free model APIs](docs/06-free-apis.md): Moved the free trial limits to the start of the description for GPT OSS 120B and Qwen 3.8 27B on Cerebras (limits unchanged)
- [🔌 Free model APIs](docs/06-free-apis.md): Moved the 1/13/27 end date and the free trial limits to the start of the description for Inkling 2 Small on Cerebras (values unchanged)
- [🔌 Free model APIs](docs/06-free-apis.md): Reworded the description of NVIDIA Nemotron 3.5 Decision 8B (no change to the free offer)
- [🍎 Run models on a Mac (Apple silicon)](docs/13-local-mac.md): Updated the Splash version from 1.9.2 to 1.9.3 (12/28/26)
- [🍎 Run models on a Mac (Apple silicon)](docs/13-local-mac.md): Changed the oMLX Homebrew upgrade command to `brew update && brew upgrade jundot/omlx/omlx`
## 12/27/26

### Added
- [OpenCode free models](docs/05-opencode.md): Added a note that Tidepool Alpha Free is still on OpenCode's model page but missing from its live model list (checked 12/27/26), so pick another model if `/models` does not show it
- [OpenCode free models](docs/05-opencode.md): Added a Windows install option for OpenCode without Node.js: a direct program download for x64 or ARM64
- [🧑‍💻 Free coding agents and IDEs](docs/04-coding-tools.md): Added Freebuff, a coding agent paid for by ads (free, no card: 30 hours of use refilled daily, which gives 15 hours a day on DeepSeek V4.1 Flash or 10 on its Fast version; some models and features collect prompts and code for AI training)
- [🧑‍💻 Free coding agents and IDEs](docs/04-coding-tools.md): Added Freepi CLI, a terminal coding agent paid for by ads (unlimited free DeepSeek V4.1 Flash for a limited time, no card, sign-in needed; trains on your sessions by default with no self-service opt-out)
- [🔌 Free model APIs](docs/06-free-apis.md): Added Gemini Helium to the Gemini API free tier (free input and output tokens, 1,048,576-token context; request limits not published; free-tier data can be used for training)
- [🔌 Free model APIs](docs/06-free-apis.md): Added Gemini Live 1, a live voice and video model, to the Gemini API free tier (5 requests a minute, 65,000 tokens a minute, 20 requests a day, 5 sessions at once; free-tier data can be used for training)
- [🔌 Free model APIs](docs/06-free-apis.md): Added Nemotron 3.5 Decision 8B on NVIDIA's free endpoint, for classification, routing and scoring (rate limits not published; trial data can be used for training)
- [🔌 Free model APIs](docs/06-free-apis.md): Added how Gemini API limits work: they apply per project, not per key, and daily limits reset at midnight Pacific time
- [🔐 Private free models: free and no training on your data](docs/07-private-models.md): Added a warning that the same model can have different privacy terms at different providers: Flint 1.1 is not used for training on OpenRouter, but OpenCode's free Flint 1.1 may use your data to improve the model, and both may keep prompts for up to 30 days
- [🔀 Free models through routers](docs/08-routers.md): Added LangChain raven-1 on OpenRouter (free, 50 requests a day; a decision model that scores AI agent runs, not a chat model; prompts up to 16,000 tokens)
- [🔀 Free models through routers](docs/08-routers.md): Added Perplexity Decider V1.3 on OpenRouter (free, 50 requests a day; a decision model for text and images, not a chat model)
- [🔀 Free models through routers](docs/08-routers.md): Added Perplexity Decider Flash V1.3 on OpenRouter (free, 50 requests a day; the smaller version of Decider V1.3, not a chat model)
- [🔀 Free models through routers](docs/08-routers.md): Added Respan Span-01 Lite on OpenRouter (free, 50 requests a day; scores behaviors in conversations, not a chat model)
- [🔀 Free models through routers](docs/08-routers.md): Added Ant Digital LingDT Decision Fast 1.0 on OpenRouter (free, 50 requests a day; a decision model, not a chat model)
- [🔒 Run a model on your own machine](docs/10-run-locally.md): Added MedGemma 2 (Google, 4B and 26B health AI models, free to run locally under Google's custom health AI terms)
- [🔒 Run a model on your own machine](docs/10-run-locally.md): Added pplx-decider (Perplexity, 27B decision model, 17GB download, Apache 2.0)
- [🔒 Run a model on your own machine](docs/10-run-locally.md): Added pplx-decider-flash (Perplexity, 4B decision model, 5.6GB download, Apache 2.0)
- [🔒 Run a model on your own machine](docs/10-run-locally.md): Added AutoTrust Jev (9B, 27B-VL and 35B decision models, Apache 2.0)
- [🔒 Run a model on your own machine](docs/10-run-locally.md): Added Hy4.1 flash (Tencent, 220B total with 12B active, text and image input, 1M token context, custom license with limits for large model-hosting businesses)
- [🔒 Run a model on your own machine](docs/10-run-locally.md): Added Agent-Venus-35BA3B (Ant Group, 35B total with 3B active, agent model, Apache 2.0)
- [🔒 Run a model on your own machine](docs/10-run-locally.md): Added Agent-Venus-125BA6B (Ant Group, 125B total with 6B active, agent model, Qwen Community License 1.0)
- [🔒 Run a model on your own machine](docs/10-run-locally.md): Added INTELLECT-4 (Prime Intellect, 284B total with 13B active, 1M token context, MIT license)
- [🔒 Run a model on your own machine](docs/10-run-locally.md): Added Beam 1.0 (Reflection, 501B total with 23B active, 1M token context, Apache 2.0)
- [🔒 Run a model on your own machine](docs/10-run-locally.md): Added Nemotron-Labs Dory2.0-4B (NVIDIA, 4B, up to 256K token context, OpenMDW 1.1 license)
- [🔒 Run a model on your own machine](docs/10-run-locally.md): Added Neutrino-2 (Fermion Research, 26.4B compressed to 4.80 GB, free for research, education and personal use)
- [🔒 Run a model on your own machine](docs/10-run-locally.md): Added a short explanation of what a "decision model" is to the run-locally page
- [🍎 Run models on a Mac (Apple silicon)](docs/13-local-mac.md): Added a table of the oldest macOS for each Mac engine: Ollama app and LM Studio need macOS 14, MLX from pip and oMLX need macOS 15, Splash needs macOS 26.4 and an M3 or newer
- [🍎 Run models on a Mac (Apple silicon)](docs/13-local-mac.md): Added a note that Homebrew's ready-made Ollama builds start at macOS 15, so macOS 14 users should install the Ollama app
- [🍎 Run models on a Mac (Apple silicon)](docs/13-local-mac.md): Added the download size of `qwen3.8` in Ollama (18 to 19GB, too big for a 16GB Mac) and a 16GB alternative, `qwen3.5:9b` (6.6 to 7.6GB)
- [🍎 Run models on a Mac (Apple silicon)](docs/13-local-mac.md): Added a note that MLX 0.33.0 (12/17/26) stopped shipping ready-made builds for macOS 14 and Python 3.10
- [🧰 Use your local model from your tools](docs/14-local-tools.md): Added where to find LM Studio's hardware fit filter: the left sidebar of Model Search, since version 0.4.29 (11/25/26)
- [🧰 Use your local model from your tools](docs/14-local-tools.md): Added how to run several llama.cpp models on one port with `llama serve`, how to stop it, and a Windows note about SSH
- [🧰 Use your local model from your tools](docs/14-local-tools.md): Added the next steps after installing Open WebUI: set your own secret key, open `http://localhost:3000`, and create the first (administrator) account
- [📊 Qwen4-35B-A3B on AMD and NVIDIA mini workstations](docs/15-qwen4-on-pcs.md): Added Windows (PowerShell) install and server commands for running Qwen4-35B-A3B on an AMD Ryzen AI Max+ 395, and a note that macOS does not apply to this chip
- [📊 Qwen4-35B-A3B on AMD and NVIDIA mini workstations](docs/15-qwen4-on-pcs.md): Added a known llama.cpp problem on NVIDIA GB10: with MTP on, the server can abort when a long request follows a very short reply (reported with Qwen3.8-Flash-Next, which uses the same engine code); turning MTP off avoids it
- [🔧 Privacy settings: switch training off](docs/17-privacy-settings.md): Added Kiro CLI opt-out commands to the Kiro (Free Tier) privacy steps: one stops your content being used for service improvement, one optionally turns off telemetry (Windows, macOS and Linux)
- [🆓 Free LLM Models](README.md): Added links for two free OpenRouter models: INTELLECT-4 (Prime Intellect) and Particle-1 (Particle AI)
- [🆓 Free LLM Models](README.md): Added a link for Hy4.1 flash Free on OpenCode
- [🆓 Free LLM Models](README.md): Added links for chat app models: Gemini Helium, Neon and Carbon, Claude Sonnet 5.6, GPT-6.1 Terra and GPT-6.2 Sol
- [🆓 Free LLM Models](README.md): Added links for Qwen4-Max and GLM-5.4
- [🆓 Free LLM Models](README.md): Added links for open-weight models: Amazon Ergo, Hy4, Inkling 2 Mini, Inkling 2 Small, Molmo3-8B, MolmoWeb2, Clover 2, SenseNova-Loop-9B, Ternary Bonsai 2.5 27B, Unlimited SVG, Mistral 5 Nano, Mistral 5 Flash, Muse Glimmer 1.5, Nemotron 3.5 Decision, Nemotron-Labs Cascade-3-30B-A3B, Clef 2, d3.1-nano, Laguna XS 2.1, Loyal 6GB, Flint 1.1 and Ripple-65B Preview
- [🆓 Free LLM Models](README.md): Added a link for the Mistral Vibe coding tool
- [🆓 Free LLM Models](README.md): Added a link for Modu AI, the South Korean service from the SKT, Kakao and KT consortia (A.ll, 톡톡박사, 이음큐브)
- [🆓 Free LLM Models](README.md): Added links for the makers of these models: Amazon (FMR), Tencent (Hy), Thinking Machines Lab, Ai2, Kitani AI, SenseNova (SenseTime), PrismML, Baidu, Meta (Muse), Cloudflare (Clef), Semantic Router Labs, Poolside, Loyal AI, Recursive, Ricursive Intelligence, Prime Intellect and Particle AI
- [🏆 How good are the free models?](docs/18-rankings.md): Added Ling 3.3 Flash to the rankings data (Artificial Analysis Intelligence Index score 41)
- [🏆 How good are the free models?](docs/18-rankings.md): Added GLM-5.4 to the rankings data (Artificial Analysis Intelligence Index score 37, at its Max setting)
- [🏆 How good are the free models?](docs/18-rankings.md): Added Amazon Ergo to the rankings data (Artificial Analysis Intelligence Index score 35)
- [🏆 How good are the free models?](docs/18-rankings.md): Added Mistral 5 Nano to the rankings data (Artificial Analysis Intelligence Index score 34, at its Max setting)
- [🏆 How good are the free models?](docs/18-rankings.md): Added Hy4 to the rankings data (Artificial Analysis Intelligence Index score 32)
- [🏆 How good are the free models?](docs/18-rankings.md): Added Inkling 2 Small to the rankings data (Artificial Analysis Intelligence Index score 28)

### Changed
- [🧑‍💻 Free coding agents and IDEs](docs/04-coding-tools.md): Updated Junie Lite: it currently runs on GPT-6 Luna, and JetBrains' pages disagree on an end date (the docs say it does not expire, the home page says the offer is valid until 12/31/26)
- [🔌 Free model APIs](docs/06-free-apis.md): Noted that Gemini Helium succeeds Gemini 4 Hydrogen, which has no announced shutdown date
- [🔐 Private free models: free and no training on your data](docs/07-private-models.md): Noted that the free Junie Lite offer still ends 12/31/26, with no later date shown as of 12/27/26
- [📊 Qwen4-35B-A3B on AMD and NVIDIA mini workstations](docs/15-qwen4-on-pcs.md): Changed the newest llama.cpp build listed from b13721 to b13729 (12/27/26)
- [🚫 Checked and not free](docs/19-not-free.md): Clarified the DeepSeek API peak hours: they exclude Chinese public holidays, which are off-peak (half price) all day
- [🚫 Checked and not free](docs/19-not-free.md): Updated the Kimi API Platform source links to the current pricing page and the recharge and rate limits page
## 12/26/26

### Added
- [OpenCode free models](docs/05-opencode.md): Renamed Hy4 flash Free to Hy4.1 flash Free in the OpenCode list (still free for a limited time, no training on your data) and added its context window: up to 1M tokens
- [OpenCode free models](docs/05-opencode.md): Added that OpenCode's free chat models work only inside OpenCode, not from other apps
- [🧑‍💻 Free coding agents and IDEs](docs/04-coding-tools.md): Added Mistral Vibe, a coding agent with a free plan (limited coding sessions, no number published; trains on your data unless you opt out), with install steps for macOS, Linux and Windows
- [🧑‍💻 Free coding agents and IDEs](docs/04-coding-tools.md): Moved Amazon Q Developer to not free: new free sign-ups closed 5/15/26, and AWS points users to Kiro
- [🧑‍💻 Free coding agents and IDEs](docs/04-coding-tools.md): Updated Google Antigravity's free models to Gemini Helium and Gemini Hydrogen, and added Remote Agents and parallel background agents to what the free plan includes
- [🧑‍💻 Free coding agents and IDEs](docs/04-coding-tools.md): Added a limited-time Devin offer: $200 of cloud credit for 30 days, no card, for people with a paid ChatGPT plan (claim by 1/3/27)
- [🔌 Free model APIs](docs/06-free-apis.md): Added a Windows PowerShell version of the example Groq API call
- [🔌 Free model APIs](docs/06-free-apis.md): Added what to do when you hit a rate limit (429 error): wait the number of seconds in the `retry-after` header, then retry
- [🔐 Private free models: free and no training on your data](docs/07-private-models.md): Added a note that OpenCode's free chat models work only in OpenCode; other coding agents need its paid models or Go
- [🔐 Private free models: free and no training on your data](docs/07-private-models.md): Added a note that some free OpenCode models may use your data to improve the model, so check the privacy terms before you pick one
- [💬 Free chat apps](docs/03-chat-apps.md): Added Modu AI (모두의 AI), South Korea's government-backed AI: three services (A.ll, 톡톡박사, 이음큐브) free to the Korean public since 12/15/26; chats can be used for training, but you can refuse or switch it off
- [💬 Free chat apps](docs/03-chat-apps.md): Added an "In Korea" quick pick for Modu AI to the chat apps page
- [💬 Free chat apps](docs/03-chat-apps.md): Added the Gemini agent to the Gemini app free plan: rolling out free since 12/14/26 for personal accounts 18+ in the US, Canada, Australia and South Korea
- [💬 Free chat apps](docs/03-chat-apps.md): Added computer use in the Gemini app for Mac to the free plan: rolling out free since 12/15/26, in English, for personal accounts 18+ in the US, India, Japan and Korea
- [🔀 Free models through routers](docs/08-routers.md): Added raven-1 on Vercel AI Gateway (no usage charge): a LangChain model for AI agent evaluation that answers yes/no, multiple-choice and score questions about agent runs
- [🔀 Free models through routers](docs/08-routers.md): Added to the Cloudflare Workers AI entries what a Neuron is, that the 10,000 free Neurons a day reset at 00:00 UTC, and that requests past the limit fail unless you are on Workers Paid
- [🚀 Quick start: use a free model in 5 minutes](docs/01-quick-start.md): Added a link to Duck.ai's usage limits page, which confirms a daily limit on free use but gives no number
- [🚀 Quick start: use a free model in 5 minutes](docs/01-quick-start.md): Added the standalone OpenCode download as an option on Windows, and marked the Homebrew and npm alternatives as macOS and Linux
- [🚀 Quick start: use a free model in 5 minutes](docs/01-quick-start.md): Added a link to the JetBrains post that states the Junie Lite end date (12/31/26)
- [🚀 Quick start: use a free model in 5 minutes](docs/01-quick-start.md): Added Ollama's one-line install command for macOS
- [🔒 Run a model on your own machine](docs/10-run-locally.md): Added GLM-5.4 from Z.ai (about 754B parameters, 1,048,576-token context, far beyond consumer hardware; free to download, commercial use allowed, with a security review for model-hosting companies above $1B revenue)
- [🔒 Run a model on your own machine](docs/10-run-locally.md): Added Flint 1.1 from Recursive (coding-agent model, 39.8B total and about 2.5B active parameters, 256K context, 24GB download, Apache 2.0)
- [🔒 Run a model on your own machine](docs/10-run-locally.md): Added Ripple-65B Preview from Ricursive Intelligence (agentic coding model, up to 1M tokens of context, 39GB to 46GB download, Apache 2.0)
- [🔒 Run a model on your own machine](docs/10-run-locally.md): Added Inkling 2 Small from Thinking Machines Lab (text and image input, 594B total and 17B active parameters, up to 1M tokens of context, 394GB to 397GB download, Apache 2.0)
- [🔒 Run a model on your own machine](docs/10-run-locally.md): Added the release notes link for Clef 2 on Windows and Linux, with a note that its Ollama model page still says Mac only
- [🔒 Run a model on your own machine](docs/10-run-locally.md): Added the LM Studio Discover shortcut for macOS, Windows and Linux, changed the download advice from 4-bit to 4-bit or higher, and explained what 4-bit means
- [🟩 Run models on an NVIDIA GPU (Windows, Linux, DGX Spark)](docs/11-local-nvidia.md): Updated the current vLLM release from v0.35.0 to v0.36.0 (12/25/26), which adds Qwen4 MoE support with DGX Spark presets
- [🟩 Run models on an NVIDIA GPU (Windows, Linux, DGX Spark)](docs/11-local-nvidia.md): Added the one-line Linux install command for llama.cpp
- [🟩 Run models on an NVIDIA GPU (Windows, Linux, DGX Spark)](docs/11-local-nvidia.md): Added that LM Studio also runs on ARM: Windows on Snapdragon X Elite, and Linux on ARM64
- [🟩 Run models on an NVIDIA GPU (Windows, Linux, DGX Spark)](docs/11-local-nvidia.md): Added the prebuilt Windows downloads for tandem.cpp v0.7.3 (Linux still builds from source)
- [🟩 Run models on an NVIDIA GPU (Windows, Linux, DGX Spark)](docs/11-local-nvidia.md): Added the latest Basalt release, v0.11.0: about 40% faster writing on Mistral 5 Nano on one card, and two cards can split every layer of Mistral 5 Nano and Qwen4
- [🟩 Run models on an NVIDIA GPU (Windows, Linux, DGX Spark)](docs/11-local-nvidia.md): Added that the NVIDIA Sync app now clusters up to eight DGX Spark systems (the product page still says four)
- [🟩 Run models on an NVIDIA GPU (Windows, Linux, DGX Spark)](docs/11-local-nvidia.md): Added the DGX Spark playbook for running Claude Code, Codex or OpenCode on a local model, and corrected the link to the LM Studio playbook
- [🟩 Run models on an NVIDIA GPU (Windows, Linux, DGX Spark)](docs/11-local-nvidia.md): Added NVIDIA RTX Spark compact desktops (up to 128 GB unified memory) to the buying section: ASUS, Dell and MSI on sale, Acer, GIGABYTE, HP and Microsoft to follow
- [🟩 Run models on an NVIDIA GPU (Windows, Linux, DGX Spark)](docs/11-local-nvidia.md): Added a pointer to the Mac page for Mac users
- [🟥 Run models on AMD (Radeon, Ryzen AI)](docs/12-local-amd.md): Added a Lemonade upgrade note for Linux: vLLM on ROCm now defaults to the stable channel (about 10 GB download), with the command to keep the old bundle
- [🟥 Run models on AMD (Radeon, Ryzen AI)](docs/12-local-amd.md): Added the ROCm installer package commands for Ubuntu 26.04
- [🟥 Run models on AMD (Radeon, Ryzen AI)](docs/12-local-amd.md): Added the easiest llama.cpp install: winget on Windows, Homebrew on Linux, plus one command to download a model and start the server
- [🟥 Run models on AMD (Radeon, Ryzen AI)](docs/12-local-amd.md): Added how to check that Ollama is really using the GPU, and how to set its context length in the app, on Windows and on Linux
- [🟥 Run models on AMD (Radeon, Ryzen AI)](docs/12-local-amd.md): Added AMD's own mini PC, the Ryzen AI Halo: a 128 GB Ryzen AI Max+ 395 model and an up to 192 GB Ryzen AI Max+ PRO 495 model
- [🟥 Run models on AMD (Radeon, Ryzen AI)](docs/12-local-amd.md): Added a note that the AMD driver and ROCm steps are for Windows and Linux only, with a link to the Mac page
- [🍎 Run models on a Mac (Apple silicon)](docs/13-local-mac.md): Added what is new in Ollama v0.40.26: faster Claude Code responses on the MLX runner and a fix for the macOS install script
- [🍎 Run models on a Mac (Apple silicon)](docs/13-local-mac.md): Changed the Splash quick start model to `unsloth/Qwen3.8-27B-GGUF:UD-Q4_K_M`, and added the desktop app, the browser address and links to recommended models for 16GB and 24GB Macs
- [🍎 Run models on a Mac (Apple silicon)](docs/13-local-mac.md): Added the oMLX Homebrew upgrade command and the no-Terminal `.dmg` install
- [🍎 Run models on a Mac (Apple silicon)](docs/13-local-mac.md): Added that mlx-lm's handling of large models needs macOS 15 or higher
- [🍎 Run models on a Mac (Apple silicon)](docs/13-local-mac.md): Added Hugging Face's Local LLM Leaderboard for comparing quantized versions of Qwen4-35B-A3B on agent coding tasks
- [🧰 Use your local model from your tools](docs/14-local-tools.md): Added `ollama launch`, a one-line way to start Claude Code or OpenCode with an Ollama model on Windows, macOS, and Linux, including how to set the 64,000-token context that coding tools need
- [🧰 Use your local model from your tools](docs/14-local-tools.md): Added a privacy warning that Ollama model names ending in `:cloud` or `-cloud` run on Ollama's servers, not your computer
- [🧰 Use your local model from your tools](docs/14-local-tools.md): Added an empty `ANTHROPIC_API_KEY` line to the Claude Code setup for Ollama, for Bash and PowerShell
- [🧰 Use your local model from your tools](docs/14-local-tools.md): Added a section on letting web pages call your local server (CORS) with the defaults for Ollama, LM Studio, llama.cpp, and vLLM; vLLM has blocked other origins by default since v0.32.0, which also fixed three security advisories
- [🧰 Use your local model from your tools](docs/14-local-tools.md): Added a section on Ollama's MLX runtime saving inactive chats to disk (kept 24 hours, up to 10% of the filesystem), with steps to turn it off on Windows, macOS, and Linux
- [🧰 Use your local model from your tools](docs/14-local-tools.md): Added a note that Ollama v0.40.26 makes Claude Code responses faster on the MLX runner
- [📊 Qwen4-35B-A3B on AMD and NVIDIA mini workstations](docs/15-qwen4-on-pcs.md): Added `-np 1` (one request at a time) to the NVIDIA server commands for Qwen4-35B-A3B, because MTP can crash the server on NVIDIA cards; it helped some users, not all
- [📊 Qwen4-35B-A3B on AMD and NVIDIA mini workstations](docs/15-qwen4-on-pcs.md): Added a "Known llama.cpp problems" section for Qwen4-35B-A3B: a CUDA crash that happens mostly with MTP, wrong answers about images with one 3-bit quant on GB10, answers that change with prompt batching, and larger differences between builds and backends
- [📊 Qwen4-35B-A3B on AMD and NVIDIA mini workstations](docs/15-qwen4-on-pcs.md): Added a setting that gave one Strix Halo user correct answers with Vulkan and MTP (`GGML_VK_DISABLE_COOPMAT=1`), with Linux and Windows commands
- [📊 Qwen4-35B-A3B on AMD and NVIDIA mini workstations](docs/15-qwen4-on-pcs.md): Added a link to an open report of the same flash attention warning we saw on the AMD Ryzen AI Max+ 395
- [🛡️ Privacy: can I trust it with my data?](docs/16-privacy.md): Added Muse Ember 1.1 Free to the OpenCode Zen retention details (kept 30 days, not used for training)
- [🔧 Privacy settings: switch training off](docs/17-privacy-settings.md): Gemini app Free: added how to stop training on your chats while keeping History (web, Android and iPhone), and noted that this training is on by default if you are 18 or over
- [🔧 Privacy settings: switch training off](docs/17-privacy-settings.md): Amazon Q Developer Free tier: noted that new free accounts closed on 5/15/26 and IDE plugin support ends 4/30/27
- [🔧 Privacy settings: switch training off](docs/17-privacy-settings.md): Claude Free: added the mobile steps to turn off training
- [🏆 How good are the free models?](docs/18-rankings.md): Added the Artificial Analysis score for Mistral 5 Flash (37)
- [🏆 How good are the free models?](docs/18-rankings.md): Added the Artificial Analysis score for Muse Glimmer 1.5 (31)
- [🏆 How good are the free models?](docs/18-rankings.md): Added the Artificial Analysis score for Inkling 2 Mini (19)
- [💳 Use free models with Claude Code, Codex and Copilot](docs/09-with-paid-tools.md): Added a one-command Ollama shortcut for Claude Code, and the advice to use a context window of 64k tokens or more with local models
- [💳 Use free models with Claude Code, Codex and Copilot](docs/09-with-paid-tools.md): Added a blank API key step to the manual Claude Code and Ollama setup, and how to check the connection with `/status`
- [💳 Use free models with Claude Code, Codex and Copilot](docs/09-with-paid-tools.md): Changed how to return to your Claude plan after using a local model: close the terminal and open a new one
- [💳 Use free models with Claude Code, Codex and Copilot](docs/09-with-paid-tools.md): Added a full Windows (PowerShell) version of the Claude Code and OpenRouter setup, plus a setting for the Fable model
- [💳 Use free models with Claude Code, Codex and Copilot](docs/09-with-paid-tools.md): Added when to run `/logout` before using OpenRouter in Claude Code, and how to sign back in with `/login`
- [💳 Use free models with Claude Code, Codex and Copilot](docs/09-with-paid-tools.md): Added a privacy mark for GLM 5.3 (free) on OpenRouter: ✅ no training
- [💳 Use free models with Claude Code, Codex and Copilot](docs/09-with-paid-tools.md): Added two more ways to run Codex with Ollama, and the advice to use a context window of at least 64k tokens
- [💳 Use free models with Claude Code, Codex and Copilot](docs/09-with-paid-tools.md): Added steps to set your Groq key for Codex on macOS, Linux and Windows, and where the Codex settings folder is on Windows
- [💳 Use free models with Claude Code, Codex and Copilot](docs/09-with-paid-tools.md): Added the remaining free Groq limits for gpt-oss-120b: 10 requests a minute and 200,000 tokens a day, next to 100 requests a day and 8,000 tokens a minute
- [💳 Use free models with Claude Code, Codex and Copilot](docs/09-with-paid-tools.md): Added a privacy mark for Groq: ✅ no training, though prompts may be logged for up to 30 days to fix errors or check abuse
- [💳 Use free models with Claude Code, Codex and Copilot](docs/09-with-paid-tools.md): Added a warning that Groq does not yet support some features Codex may use
- [💳 Use free models with Claude Code, Codex and Copilot](docs/09-with-paid-tools.md): Added that VS Code can chat with your own models without a Copilot plan or GitHub sign-in, while inline code suggestions still need them
- [💳 Use free models with Claude Code, Codex and Copilot](docs/09-with-paid-tools.md): Added the experimental VS Code setting for using your own models with the Copilot agent harness
- [💳 Use free models with Claude Code, Codex and Copilot](docs/09-with-paid-tools.md): Added that models used in GitHub Copilot CLI must support tool calling and streaming
- [💳 Use free models with Claude Code, Codex and Copilot](docs/09-with-paid-tools.md): Added a privacy warning for OpenCode's free models: ❌ some, Big Pickle included, can train on your data
- [💳 Use free models with Claude Code, Codex and Copilot](docs/09-with-paid-tools.md): Added where to set Kilo Code's small model in VS Code, a warning that background work may spend credits without it, and a note that the command line settings folder may differ on Windows
- [🆓 Free LLM Models](README.md): Added a note that JetBrains gives two different answers on when Junie Lite ends: its product page says the offer is valid until 12/31/26, its docs say the free tier does not expire
- [🆓 Free LLM Models](README.md): Added privacy marks to the API options in the front-page flowchart: Google AI Studio ❌ (trains), OpenRouter (mark varies)
- [🆓 Free LLM Models](README.md): Added a "Get a free API key for my script" shortcut to the front page, linking to the free model APIs page
- [🚫 Checked and not free](docs/19-not-free.md): Added Google Jules to the not-free list: Google is shutting it down on 12/31/26, and it is read-only after 11/11/26, so save anything you need from it before then

### Changed
- [OpenCode free models](docs/05-opencode.md): SubQ Savant 1.4 Free is no longer free on OpenCode: the free offer ended
- [🧑‍💻 Free coding agents and IDEs](docs/04-coding-tools.md): Renamed OpenCode's Hy4 flash Free to Hy4.1 flash Free
- [🧑‍💻 Free coding agents and IDEs](docs/04-coding-tools.md): Marked SubQ Savant 1.4 Free as not free: OpenCode no longer lists it among its free models
- [🧑‍💻 Free coding agents and IDEs](docs/04-coding-tools.md): Updated the OpenCode privacy note: 7 of its 11 free models are exceptions to the zero-retention, no-training default
- [🔐 Private free models: free and no training on your data](docs/07-private-models.md): Noted that OpenCode now lists Hy4 flash Free as Hy4.1 flash Free (still free for a limited time, no training on your data)
- [🔐 Private free models: free and no training on your data](docs/07-private-models.md): Marked SubQ Savant 1.4 Free as no longer free: OpenCode's models page no longer lists it
- [🔐 Private free models: free and no training on your data](docs/07-private-models.md): Marked ScaleDown: Toolcall Fast as no longer free on OpenRouter: only the paid version remains
- [🔀 Free models through routers](docs/08-routers.md): Changed Arrow 2.5 on Vercel AI Gateway from $0 to a paid model ($4 per M input and $20 per M output tokens), free only within the $5 monthly credit
- [🔀 Free models through routers](docs/08-routers.md): Changed SubQ Snap 1.3 on Vercel AI Gateway from $0 to a paid model ($0.02 per M input tokens), free only within the $5 monthly credit
- [🔀 Free models through routers](docs/08-routers.md): Changed SubQ Savant 1.4 on Vercel AI Gateway from $0 to not free ($0.05 per M input and $0.25 per M output tokens, purchased credits needed)
- [🚀 Quick start: use a free model in 5 minutes](docs/01-quick-start.md): Changed the Gemini app's free Auto mode description: it now picks Gemini Helium or a fast, lightweight model, instead of Gemini 4 Hydrogen or a lighter model
- [🚀 Quick start: use a free model in 5 minutes](docs/01-quick-start.md): Changed the Google AI Studio example command to use `gemini-helium` (free of charge on the free tier) instead of `gemini-4-hydrogen`, with links to Google's docs
- [🚀 Quick start: use a free model in 5 minutes](docs/01-quick-start.md): Changed the description of Google AI Studio from "Google's strongest free model" to "Google's Gemini free tier"
- [🚀 Quick start: use a free model in 5 minutes](docs/01-quick-start.md): Updated the Duck.ai privacy quotes to the current wording, with a link to the help page
- [🔒 Run a model on your own machine](docs/10-run-locally.md): Changed the Nemotron 3.5 Decision download size to a range, 7.2GB to 8.9GB (was 7.2GB), and pointed its source to the model's own Ollama page
- [🔒 Run a model on your own machine](docs/10-run-locally.md): Changed the d3.1-nano source to the model's own Ollama page
- [🟩 Run models on an NVIDIA GPU (Windows, Linux, DGX Spark)](docs/11-local-nvidia.md): Updated the current Ollama release from v0.40.24 to v0.40.26 (12/23/26)
- [🟥 Run models on AMD (Radeon, Ryzen AI)](docs/12-local-amd.md): Updated the latest LM Studio release to 0.4.32 (12/19/26)
- [🟥 Run models on AMD (Radeon, Ryzen AI)](docs/12-local-amd.md): Updated the latest Ollama release to v0.40.26 (12/24/26)
- [🟥 Run models on AMD (Radeon, Ryzen AI)](docs/12-local-amd.md): Updated the latest Lemonade Server release to v2026.52.0 (12/23/26)
- [🍎 Run models on a Mac (Apple silicon)](docs/13-local-mac.md): Updated Mac engine versions: Ollama v0.40.26 (12/23/26), LM Studio 0.4.32 (12/19/26), Splash 1.9.2 (12/25/26) and oMLX v0.8.9 (12/23/26)
- [🍎 Run models on a Mac (Apple silicon)](docs/13-local-mac.md): Corrected the minimum memory for running Qwen4-35B-A3B with Splash from 24GB to 16GB with the smaller `UD-Q2_K_XL` version (`UD-Q4_K_M` still needs 24GB)
- [🍎 Run models on a Mac (Apple silicon)](docs/13-local-mac.md): Replaced the link for LiteRT-LM's 16GB and 24GB Mac builds with the model page that lists them
- [🛡️ Privacy: can I trust it with my data?](docs/16-privacy.md): Changed the OpenCode Zen count of free models that are exceptions to its zero-retention, no-training default from 8 of 12 to 7 of 11
- [🔧 Privacy settings: switch training off](docs/17-privacy-settings.md): Gemini app Free: noted that feedback you send can still be used for training, and that the 2-month chat storage applies with History off
- [🔧 Privacy settings: switch training off](docs/17-privacy-settings.md): ChatGPT Free: noted that voice mode has its own separate training control
- [🔧 Privacy settings: switch training off](docs/17-privacy-settings.md): Kiro Free Tier: clarified that the opt-out steps are for the Kiro IDE
- [🏆 How good are the free models?](docs/18-rankings.md): Changed the DeepSeek V4.1 Flash 1214 Artificial Analysis score from 38 to 40
- [🏆 How good are the free models?](docs/18-rankings.md): Changed the Gemini 4 Hydrogen Artificial Analysis score from 50 to 51
- [🏆 How good are the free models?](docs/18-rankings.md): Changed the Nemotron 3.5 Super VL Artificial Analysis score from 14 to 13
- [🏆 How good are the free models?](docs/18-rankings.md): Changed the Qwen4 Max Artificial Analysis score from 43 to 39
- [🏆 How good are the free models?](docs/18-rankings.md): Changed the Muse Wonder Full Artificial Analysis score from 50 to 46

### Removed
- [OpenCode free models](docs/05-opencode.md): Removed the note about daily caps on some OpenCode free models: no model on the list states one now
- [🛡️ Privacy: can I trust it with my data?](docs/16-privacy.md): Added a "How long do they keep it?" section to the privacy page, with examples: GroqCloud (not kept by default, logs up to 30 days for errors or suspected abuse), Alibaba Cloud Model Studio (up to 30 days by default), Mistral Vibe (until you delete the conversation or your account) and Kiro Free Tier (inputs up to 60 days for abuse detection)
- [🔧 Privacy settings: switch training off](docs/17-privacy-settings.md): OpenCode Zen: removed SubQ Savant 1.4 Free from the list of free models to avoid for privacy
- [🏆 How good are the free models?](docs/18-rankings.md): Removed the Gemini 3.8 Flash Artificial Analysis score (was 31), its page now shows N/A
- [🏆 How good are the free models?](docs/18-rankings.md): Removed the Gemini 3.5 Flash-Lite Artificial Analysis score (was 12), its page now shows N/A
- [🏆 How good are the free models?](docs/18-rankings.md): Removed the Gemma 4 31B Artificial Analysis score (was 4), its page now shows N/A
- [🏆 How good are the free models?](docs/18-rankings.md): Removed the Gemma 4 26B A4B Artificial Analysis score (was 4), its page now shows N/A
- [🏆 How good are the free models?](docs/18-rankings.md): Removed the Gemma 4 12B Artificial Analysis score (was 3.4), its page now shows N/A
- [🏆 How good are the free models?](docs/18-rankings.md): Removed the gpt-oss-120b Artificial Analysis score (was 4), its page now shows N/A
- [🏆 How good are the free models?](docs/18-rankings.md): Removed the Qwen3.8 27B Artificial Analysis score (was 20), its page now shows N/A
- [🏆 How good are the free models?](docs/18-rankings.md): Removed the MiMo-V2.6-Flash Artificial Analysis score (was 27), its page now shows N/A
- [🏆 How good are the free models?](docs/18-rankings.md): Removed the LFM3-1.7B Artificial Analysis score (was 6), its page now shows N/A
- [🏆 How good are the free models?](docs/18-rankings.md): Removed the Nemotron 3 Ultra Artificial Analysis score (was 12), its page now shows N/A
- [🏆 How good are the free models?](docs/18-rankings.md): Removed the Nemotron 3.5 Lightning Artificial Analysis score (was 6), its page now shows N/A
- [🏆 How good are the free models?](docs/18-rankings.md): Removed the Mistral Medium 3.5 Artificial Analysis score (was 4.6), its page now shows N/A
- [🏆 How good are the free models?](docs/18-rankings.md): Removed the Mistral Small 4 Artificial Analysis score (was 4.3), its page now shows N/A
- [🏆 How good are the free models?](docs/18-rankings.md): Removed the DeepSeek V4 Pro 0813 Artificial Analysis score (was 23.1), its page now shows N/A
- [🏆 How good are the free models?](docs/18-rankings.md): Removed the MiniMax-M3.1-Flash Artificial Analysis score (was 29.1), its page now shows N/A
- [🏆 How good are the free models?](docs/18-rankings.md): Removed the MiniMax-M3 Artificial Analysis score (was 19), its page now shows N/A

## 12/25/26

### Changed
- [🚫 Checked and not free](docs/19-not-free.md): Shortened the Fireworks AI note so it is no longer cut off: no free inference tier; free fine-tuning of Inkling 2 Small and GLM-5.3-Flash through January 7, and free cached input in Flex mode on DeepSeek V4.1 Flash 1214

## 12/24/26

### Added
- [🔒 Run a model on your own machine](docs/10-run-locally.md): Added NVIDIA Nemotron-Labs Cascade-3-30B-A3B (free open weights, OpenMDW-1.1, 31.6B total and about 3B active parameters, built for agentic coding)
- [🔒 Run a model on your own machine](docs/10-run-locally.md): Added Loyal 6GB (free open weights, Apache 2.0, a 27B ternary model in a single 6.16 GB file, needs a patched llama.cpp build)
- [🔒 Run a model on your own machine](docs/10-run-locally.md): Added Bionic for iOS, LM Studio's free iPhone and iPad app that pairs with Bionic on your computer to run remote agents
- [🔒 Run a model on your own machine](docs/10-run-locally.md): Added Bionic's result in Hugging Face's agentic harness evaluation: tied for #1 in performance, #2 overall, with the lowest average cost per trial of the six tied for first
- [💬 Free chat apps](docs/03-chat-apps.md): Added K3.2 Flash (released 12/22/26, 1M-token context, uses membership credits) to the Kimi chat models
- [🔀 Free models through routers](docs/08-routers.md): Added Prime Intellect INTELLECT-4 on OpenRouter (free, 20 requests a minute and 50 requests a day, or 1,000 a day after buying at least 10 credits; no training on prompts, zero retention)
- [🔀 Free models through routers](docs/08-routers.md): Added Particle-1 (free) on OpenRouter: 20 requests a minute and 50 requests a day, or 1000 a day once you have bought at least 10 credits. The free endpoint may train on your prompts and keeps them.
- [📊 Qwen4-35B-A3B on AMD and NVIDIA mini workstations](docs/15-qwen4-on-pcs.md): Added Qwen4-Max's free quota to the note (1M tokens on the international deployment, valid for 90 days)

### Changed
- [🔒 Run a model on your own machine](docs/10-run-locally.md): Updated Mistral 5 Nano: exact size (95.2B total, 6.7B active), the correct Hugging Face model ID, the GPU it needs (one H100 or H200), and the license limit for organizations with annual revenue above $1B
- [🔒 Run a model on your own machine](docs/10-run-locally.md): Corrected the date of the Mistral 5 announcement on the Mistral 5 Nano entry from 12/18/26 to 12/17/26
- [💬 Free chat apps](docs/03-chat-apps.md): Updated the Kimi model list to Instant, K2.8 Preview, K3, K3.1 Pro and K3.2 Flash; all except Instant use membership credits
- [💬 Free chat apps](docs/03-chat-apps.md): Changed the Claude Free default model to Claude Sonnet 5.6 (since 12/21/26)
- [💬 Free chat apps](docs/03-chat-apps.md): Changed the Gemini app Free models: Auto now picks between Gemini Helium (rolling out since 12/18/26) and a lighter model, and Tasks use Helium instead of Gemini 4 Hydrogen
- [🔀 Free models through routers](docs/08-routers.md): Changed ScaleDown Toolcall Fast on OpenRouter to not free: the free version is not currently available, and no provider has served it since 12/22/26
- [🔀 Free models through routers](docs/08-routers.md): Changed the privacy details for INTELLECT-4 (free) on OpenRouter from "does not train, zero retention" to "may train on your prompts and keeps them".
- [🚫 Checked and not free](docs/19-not-free.md): Updated Mistral AI (La Plateforme): the Free plan covers Vibe and Studio only, with no API usage; API keys need pay-as-you-go or a Pro, Max or Team plan
- [🚫 Checked and not free](docs/19-not-free.md): Updated Fireworks AI: still no free inference tier; the free offers are training of Inkling 2 Small and GLM-5.3-Flash through January 7, and cached input in Flex mode on DeepSeek V4.1 Flash 1214 (other input is half price, output is full price)
- [🚫 Checked and not free](docs/19-not-free.md): Corrected the HuggingChat source link: it now goes to the Hugging Face pricing page that says free accounts get no monthly Inference Providers credits
- [📊 Qwen4-35B-A3B on AMD and NVIDIA mini workstations](docs/15-qwen4-on-pcs.md): Changed Qwen4-Max's Artificial Analysis intelligence index from 43 to 39 and its cost per task from about $3.27 to about $3.65

### Removed
- [📊 Qwen4-35B-A3B on AMD and NVIDIA mini workstations](docs/15-qwen4-on-pcs.md): Updated the Qwen4-Max note: the preview model is retired and its ID now routes to `qwen4-max` at $1.50/$4.50 per 1M input/output tokens; the old $3/month preview price is gone
## 12/22/26

### Added
- [🔒 Run a model on your own machine](docs/10-run-locally.md): Added Laguna XS 2.1 by Poolside to the open-weight models you can run locally (free, OpenMDW-1.1 license, 256K context, runs on a Mac with 36 GB of RAM)

## 12/21/26

### Added
- [🔒 Run a model on your own machine](docs/10-run-locally.md): Added Meta's Muse Glimmer 1.5 (free open weights, Apache 2.0, a 30B dense multimodal model that runs on a Mac or PC with a single consumer GPU)
- [🔒 Run a model on your own machine](docs/10-run-locally.md): Added Ai2's MolmoWeb2 (free open-weight browser agents in 2B, 4B, 9B and 27B sizes, Apache 2.0, runs locally with Ollama and Ai2's Chrome extension)
- [🔒 Run a model on your own machine](docs/10-run-locally.md): Added Nemotron 3.5 Decision (NVIDIA, 8B, free to run locally with Ollama, 7.2GB download): scores the answers you supply instead of writing text
- [🔒 Run a model on your own machine](docs/10-run-locally.md): Added Clef 2 (Cloudflare, Apache 2.0, free to run locally with Ollama, 35GB download): a decision model for text, JSON and images; Windows and Linux need Ollama 0.40.24 or newer
- [🔒 Run a model on your own machine](docs/10-run-locally.md): Added d3.1-nano (Semantic Router Labs, 2.2B, Apache 2.0, free to run locally with Ollama, 2.6GB download): answers multiple-choice, yes-or-no and rating questions about text and images
- [🔒 Run a model on your own machine](docs/10-run-locally.md): Added a note that LM Studio's $0 Free plan includes Bionic, a separate agent app that can run local models, with limited web search

### Changed
Every page was checked again, and the errors found were fixed. The changes to know about:
- [🚀 Quick start: use a free model in 5 minutes](docs/01-quick-start.md), [🧑‍💻 Free coding agents and IDEs](docs/04-coding-tools.md) and [OpenCode free models](docs/05-opencode.md): OpenCode's free models need a free sign-in (no payment card), and two of the six models marked no-training keep your requests: SubQ Savant 1.4 Free, which may review them for misuse, and Muse Ember 1.1 Free (30 days).
- [🔌 Free model APIs](docs/06-free-apis.md) and [🔐 Private free models](docs/07-private-models.md): Cerebras gives a one-time $5 credit that needs a payment method and ends 30 days after activation, and OpenRouter's free limit is shared by all its free models.
- [🔀 Free models through routers](docs/08-routers.md): OpenRouter's free models each show their own training policy, and its daily limit rises to 1,000 requests once you buy 10 credits.
- [💳 Use free models with Claude Code, Codex and Copilot](docs/09-with-paid-tools.md): Claude Code setup now covers Windows PowerShell, sets a free model for every tier so OpenRouter does not bill you, and warns how fast a coding agent uses up the free limits.
- [🔒 Run a model on your own machine](docs/10-run-locally.md): vendor test results are labeled as the maker's own, and macOS has its own Ollama install step.
- [🟩 Run models on an NVIDIA GPU](docs/11-local-nvidia.md), [🟥 Run models on AMD](docs/12-local-amd.md) and [🧰 Use your local model from your tools](docs/14-local-tools.md): missing steps added (getting the source, packages to install, stopping the background Ollama), and HP ZBook prices updated.
- [🍎 Qwen4-35B-A3B on a Mac](mac/qwen4-35b-a3b/README.md): the setup guide, reference pages and blog series now agree with each other on steps, download sizes and speeds, links go to the right section, and the commands can be pasted into the default zsh shell.
- [🏆 How good are the free models?](docs/18-rankings.md): LMArena now goes by the name Arena, so the pages and charts use the new name.
- Charts on the coding tools, free API, router, ranking and privacy pages are redrawn from the corrected data.

## 12/20/26

### Added
- [🟩 Run models on an NVIDIA GPU (Windows, Linux, DGX Spark)](docs/11-local-nvidia.md): four new engines, Strata, tandem.cpp, Basalt (NVIDIA Blackwell only) and TokenWing, each with per-OS install steps and hands-on or official benchmark figures.
- [🍎 Run models on a Mac (Apple silicon)](docs/13-local-mac.md): a KQuant quantization note, an oMLX mixture-of-experts loading-fix note, a new Saetta engine subsection, a model-speed and 4-bit/FP8/BF16 precision comparison for Qwen4-35B-A3B, a "Cost: local Mac electricity vs. a cloud API" section, and a "Worked example: local models + Codex for content generation" section.
- [🏆 How good are the free models?](docs/18-rankings.md): a GenTable side-by-side comparison tool mention.
- [🧰 Use your local model from your tools](docs/14-local-tools.md): a Magnitude benchmark-tracking tool mention and an OpenFace BitTorrent weight-preservation archive mention.
- [📊 Qwen4-35B-A3B on AMD and NVIDIA mini workstations](docs/15-qwen4-on-pcs.md): a Qwen4-Max disambiguation note.
- [🧪 How this list is made](docs/20-how-we-check.md): a hands-on reports note citing the YouTube channel Jaevis Buildlog, used alongside official sources throughout the local-model pages.
- [📋 Open-weight models worth running](docs/10-run-locally.md): 6 new model entries (Clover 2, SenseNova-Loop-9B, Ternary Bonsai 2.5 27B, Unlimited SVG, Mistral 5 Nano, Mistral 5 Flash) and new benchmark notes added to several existing entries (Qwen4-35B-A3B, DeepSeek-V4.1-Flash-1214, Amazon Ergo, Inkling 2 Mini).

### Changed
- How often we re-check: the guide now says it re-checks one section every 3 hours.
- [🍎 Run models on a Mac (Apple silicon)](docs/13-local-mac.md): the M3 Ultra / DeepSeek R1 671B figure now cites a MacRumors article (the old source no longer loads), and the quoted speed is corrected to about 17 to 18 tok/s.
- [Korean](ko/mac/qwen4-35b-a3b/README.md) and [Chinese](zh/mac/qwen4-35b-a3b/README.md) Mac guide pages: page headings in sections 1 through 6 that were still in English are now translated, and every anchor link matches them.
- Korean and Chinese Mac guide pages: link labels that showed English text are now translated.
- [🧰 Use your local model from your tools](docs/14-local-tools.md) and [📊 Qwen4-35B-A3B on AMD and NVIDIA mini workstations](docs/15-qwen4-on-pcs.md): added Windows PowerShell versions of the Ollama, Claude Code and `llama-server` commands, and Windows notes for the Docker and benchmark-script commands.
- [Ryzen AI Max+ 395 benchmark results](benchmarks/qwen4-35b-a3b/ryzen-ai-max-395-128gb-llama-bench.md): the columns in the raw results table now line up correctly.
- [Qwen4-35B-A3B on a Mac (24GB to 128GB)](mac/qwen4-35b-a3b/README.md): the source video's YouTube link and channel name (Drive Tech Odyssey) are back.

## 12/19/26

### Added
- [🍎 Run models on a Mac (Apple silicon)](docs/13-local-mac.md): a new subsection, "A second run: reasoning effort, concurrency, long context", with reasoning-effort decode numbers, sampling overhead, and 128K/265K-token prefill and decode results on an M5 Pro 64GB.
- [🍎 Run models on a Mac (Apple silicon)](docs/13-local-mac.md): a `mac/qwen4-35b-a3b/` reference folder: setup scripts, a Hermes agent config, troubleshooting and hardware-tier docs, a step-by-step blog walkthrough, and this guide's own M5 Pro 64GB benchmark results (labelled as this guide's own measurement, kept apart from publicly sourced figures).
- [🟩 Run models on an NVIDIA GPU (Windows, Linux, DGX Spark)](docs/11-local-nvidia.md): a DGX Spark OEM 64GB tier (about $4,999) and a comparison against AMD Strix Halo.
- [🟥 Run models on AMD (Radeon, Ryzen AI)](docs/12-local-amd.md): noise and memory specs added to the business Ubuntu laptop picks (Lenovo ThinkPad T14s Gen 7 AMD, HP ZBook Ultra G1a, Lenovo ThinkPad P14s, HP EliteBook X G2a), plus price for the T14s; battery-life figures for the ASUS ROG Flow Z13 and HP ZBook Ultra G3a; a chip spec summary for the Ryzen AI PRO 400 series (HX PRO 470/450/440, Max+ PRO 395).
- [🟩 Run models on an NVIDIA GPU (Windows, Linux, DGX Spark)](docs/11-local-nvidia.md): battery-life figures for the Razer Blade 16, ThinkPad P16 Gen 3 and Surface Laptop Ultra/N1X.
- [🍎 Run models on a Mac (Apple silicon)](docs/13-local-mac.md): a Mac Studio vs. DGX Spark bandwidth comparison and prefill-speed note in the hardware-buying section; a MacBook Pro 14" M5 Max battery figure.

## 12/18/26

### Added
- [🍎 Run models on a Mac (Apple silicon)](docs/13-local-mac.md): a Thunderbolt 5 section on running one model across several Macs; a new section on running Qwen4-35B-A3B on a Mac (setup, memory tiers from 32GB to 128GB, engine alternatives, troubleshooting); a "Which Mac should I buy" section (Mac Studio M5 Max and M5 Ultra, MacBook Pro M5 Max).
- [🟩 Run models on an NVIDIA GPU (Windows, Linux, DGX Spark)](docs/11-local-nvidia.md): a "Which hardware should I buy" section (DGX Spark and OEM GB10 boxes, RTX PRO 6000, RTX 5090 desktop builds, DGX Station, RTX 5090 and RTX PRO 5000 laptops, NVIDIA N1X).
- [🟥 Run models on AMD (Radeon, Ryzen AI)](docs/12-local-amd.md): a "Which hardware should I buy" section (AMD Ryzen AI Max+ mini PCs, Strix Halo laptops, business Ubuntu laptop picks).
- Raw Qwen4-35B-A3B benchmark result files for an M5 Pro 64GB Mac (now under `mac/qwen4-35b-a3b/benchmarks/`), kept distinct from the engine-comparison benchmark already on the Mac page (`benchmarks/qwen4-35b-a3b/`).
