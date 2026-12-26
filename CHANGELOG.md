# Changelog

Reader-facing content changes to this site, newest day first.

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
