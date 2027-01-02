[🏠 Home](../README.md) · [◀ Use free models with Claude Code, Codex and Copilot](09-with-paid-tools.md) · [Run models on an NVIDIA GPU (Windows, Linux, DGX Spark) ▶](11-local-nvidia.md)

# 🔒 Run a model on your own machine

The only fully private option: you download an [open-weight](02-glossary.md#open-weights) model and run it yourself. Nothing is sent anywhere, and there is no usage limit beyond your own hardware.

![Open-weight models you can run locally, by maker and parameter size](../images/local_models.png)

```mermaid
flowchart LR
  D["Download once<br/>(Ollama or LM Studio)"] --> M["Model runs on<br/>your computer"] --> Y(["Answers stay<br/>on your machine 🔒"])
```

> 📑 **On this page:** [▶️ Start in 2 steps](#%EF%B8%8F-start-in-2-steps) · [🖥️ Step by step for your computer](#%EF%B8%8F-step-by-step-for-your-computer) · [📋 Open-weight models worth running](#-open-weight-models-worth-running)

## ▶️ Start in 2 steps

- <img src="../images/logos/ollama.png" width="20" height="20" alt=""> **Ollama** ([README](https://github.com/ollama/ollama))
  1. Install.
     - macOS: install and open the app from [ollama.com/download](https://ollama.com/download). Or run `brew install ollama`, then `ollama serve`, leave it running and use a second Terminal tab for step 2.
     - Linux: `curl -fsSL https://ollama.com/install.sh | sh`.
     - Windows (PowerShell): `irm https://ollama.com/install.ps1 | iex`.
  2. Run a model: `ollama run gpt-oss:20b`, `ollama run gemma4` or `ollama run qwen3.8`.
     - Pick a size that fits your memory from each model's [library page](https://ollama.com/library).
     - To leave the chat, type `/bye` ([quickstart](https://docs.ollama.com/quickstart)).
  - Want Ollama to stay local? Turn off its cloud features, then restart Ollama. You lose cloud models and web search ([Ollama FAQ](https://docs.ollama.com/faq)).
    - macOS app: run `launchctl setenv OLLAMA_NO_CLOUD 1`.
    - Linux service: run `systemctl edit ollama.service`, add `Environment="OLLAMA_NO_CLOUD=1"` under `[Service]`, then run `systemctl daemon-reload` and `systemctl restart ollama`.
    - Windows: quit Ollama from the taskbar, search Settings (Windows 11) or Control Panel (Windows 10) for "environment variables", add `OLLAMA_NO_CLOUD` with value `1` for your account, then start Ollama again.

- <img src="../images/logos/lm-studio.png" width="20" height="20" alt=""> **LM Studio** ([docs](https://lmstudio.ai/docs/app/basics/download-model))
  1. Download LM Studio from [lmstudio.ai](https://lmstudio.ai/download).
  2. Open **Discover** (⌘ + 2 on macOS, Ctrl + 2 on Windows and Linux, [docs](https://lmstudio.ai/docs/app/basics/download-model)), search for a model such as Gemma or Qwen, pick a 4-bit or higher download, and load it.
     - "4-bit" means the model file is compressed to a smaller size, with some loss of quality.
  - Optional: the $0 Free plan also includes Bionic, a [separate agent app](https://lmstudio.ai/docs/bionic) that can run local models (llama.cpp and MLX), with limited web search ([LM Studio pricing](https://lmstudio.ai/pricing)).
    - Bionic tied for #1 in performance (#2 overall) in Hugging Face's agentic harness evaluation, with the lowest average cost per trial of the six tied for first ([LM Studio blog, 12/18/26](https://lmstudio.ai/blog/bionic-harness-leaderboard)).
    - [Bionic for iOS](https://lmstudio.ai/blog/bionic-ios) (12/22/26) is a free download for iPhone and iPad ([App Store](https://apps.apple.com/us/app/bionic-by-lm-studio/id6819310922)) that pairs with Bionic on your computer to run remote agents.

- **How big a machine?**
  - gpt-oss-20b runs within 16 GB of memory.
  - gpt-oss-120b runs on a single 80 GB GPU ([gpt-oss on Ollama](https://ollama.com/library/gpt-oss)).

- **What is a "decision model"?** Some models below do not chat. You give a text and a yes/no or multiple-choice question, and they return a probability for each answer ([example on Ollama](https://ollama.com/library/pplx-decider-flash)).

## 🖥️ Step by step for your computer

| Your computer | Guide |
|---|---|
| Windows or Linux PC with an NVIDIA GPU, or a DGX Spark | [NVIDIA guide](11-local-nvidia.md): driver, install, GPU settings |
| Radeon GPU, Ryzen AI Max+ or Ryzen AI laptop | [AMD guide](12-local-amd.md): driver or ROCm, install, memory settings |
| Mac with Apple silicon (M1 or newer) | [Mac guide](13-local-mac.md): install, memory limit, engines |

- After the model runs: [connect your tools](14-local-tools.md) (OpenCode, VS Code, chat UIs) to it.
- One model in depth: [Qwen4-35B-A3B on AMD and NVIDIA mini workstations](15-qwen4-on-pcs.md), a speed comparison of the two 128GB minis.

## 📋 Open-weight models worth running

**On this list (68):**

- 🔒 [Qwen4-35B-A3B](#qwen4-35b-a3b): by Qwen (Alibaba)
- 🔒 [Qwen3.8-2.4T-A95B](#qwen38-24t-a95b): by Qwen (Alibaba)
- 🔒 [Qwen3.8-27B](#qwen38-27b): by Qwen (Alibaba)
- 🔒 [Gemma 4 12B-it](#-gemma-4-12b-it): by Google (Gemma)
- 🔒 [Gemma 4 31B-it](#-gemma-4-31b-it): by Google (Gemma)
- 🔒 [Gemma 4 26B-A4B-it](#-gemma-4-26b-a4b-it): by Google (Gemma)
- 🔒 [Llama 4 Maverick 17B-128E-Instruct](#-llama-4-maverick-17b-128e-instruct): by Meta (Llama)
- 🔒 [Llama 4 Scout 17B-16E-Instruct](#-llama-4-scout-17b-16e-instruct): by Meta (Llama)
- 🔒 [Mistral Large 4 1T-A52B](#-mistral-large-4-1t-a52b): by Mistral AI
- 🔒 [Mistral Medium 3.5 128B](#-mistral-medium-35-128b): by Mistral AI
- 🔒 [Mistral Small 4 119B-2603](#-mistral-small-4-119b-2603): by Mistral AI
- 🔒 [DeepSeek-V4.1-Flash-1214](#-deepseek-v41-flash-1214): by DeepSeek
- 🔒 [DeepSeek-V4-Pro-0813](#-deepseek-v4-pro-0813): by DeepSeek
- 🔒 [GLM-5.4](#-glm-54): by Z.ai (GLM)
- 🔒 [GLM-5.3](#-glm-53): by Z.ai (GLM)
- 🔒 [GLM-5.3-Flash](#-glm-53-flash): by Z.ai (GLM)
- 🔒 [gpt-oss-120b](#-gpt-oss-120b): by OpenAI (gpt-oss)
- 🔒 [gpt-oss-20b](#-gpt-oss-20b): by OpenAI (gpt-oss)
- 🔒 [Nemotron 3.5 Bolt E2B](#-nemotron-35-bolt-e2b): by NVIDIA (Nemotron)
- 🔒 [Nemotron 3.5 Bolt 74B-A9B](#-nemotron-35-bolt-74b-a9b): by NVIDIA (Nemotron)
- 🔒 [Nemotron 3.5 Bolt E4B](#-nemotron-35-bolt-e4b): by NVIDIA (Nemotron)
- 🔒 [Aion 1.0 Instruct 2.3B](#-aion-10-instruct-23b): by Microsoft (Phi/Aion)
- 🔒 [Phi-4-mini-instruct](#-phi-4-mini-instruct): by Microsoft (Phi/Aion)
- 🔒 [Kimi K3.1 Pro](#-kimi-k31-pro): by Moonshot AI
- 🔒 [MiniMax M3.1 Flash](#minimax-m31-flash): by MiniMax AI
- 🔒 [MiMo V2.6 Pro MOPD](#mimo-v26-pro-mopd): by Xiaomi (MiMo)
- 🔒 [MiMo V2.6 Flash MOPD](#mimo-v26-flash-mopd): by Xiaomi (MiMo)
- 🔒 [LFM3-1.7B](#lfm3-17b): by Liquid AI
- 🔒 [LFM2.5-24B-A2B](#lfm25-24b-a2b): by Liquid AI
- 🔒 [Granite 4.2 30B](#granite-42-30b): by IBM (Granite)
- 🔒 [Granite 4.2 8B](#granite-42-8b): by IBM (Granite)
- 🔒 [Granite 4.2 3B](#granite-42-3b): by IBM (Granite)
- 🔒 [Olmo 3.1 32B Instruct](#olmo-31-32b-instruct): by Allen Institute for AI (OLMo)
- 🔒 [Olmo 3-7B Instruct](#olmo-3-7b-instruct): by Allen Institute for AI (OLMo)
- 🔒 [Olmo 3.1 32B Think](#olmo-31-32b-think): by Allen Institute for AI (OLMo)
- 🔒 [Nemotron 3 Ultra 550B-A55B](#-nemotron-3-ultra-550b-a55b): by NVIDIA (Nemotron)
- 🔒 [Amazon Ergo](#-amazon-ergo): by Amazon (FMR)
- 🔒 [Hy4](#hy4): by Tencent (Hy)
- 🔒 [Inkling 2 Mini](#inkling-2-mini): by Thinking Machines Lab
- 🔒 [Molmo3-8B](#molmo3-8b): by Allen Institute for AI (Ai2)
- 🔒 [Clover 2](#clover-2): by Kitani AI
- 🔒 [SenseNova-Loop-9B](#sensenova-loop-9b): by SenseNova (SenseTime)
- 🔒 [Ternary Bonsai 2.5 27B](#ternary-bonsai-25-27b): by PrismML
- 🔒 [Unlimited SVG](#unlimited-svg): by Baidu
- 🔒 [Mistral 5 Nano](#-mistral-5-nano): by Mistral AI
- 🔒 [Mistral 5 Flash](#-mistral-5-flash): by Mistral AI
- 🔒 [Muse Glimmer 1.5](#-muse-glimmer-15): by Meta (Muse)
- 🔒 [MolmoWeb2](#molmoweb2): by Allen Institute for AI (Ai2)
- 🔒 [Nemotron 3.5 Decision](#-nemotron-35-decision): by NVIDIA (Nemotron)
- 🔒 [Clef 2](#-clef-2): by Cloudflare (Clef)
- 🔒 [d3.1-nano](#d31-nano): by Semantic Router Labs
- 🔒 [Laguna XS 2.1](#laguna-xs-21): by Poolside
- 🔒 [Nemotron-Labs Cascade-3-30B-A3B](#-nemotron-labs-cascade-3-30b-a3b): by NVIDIA (Nemotron)
- 🔒 [Loyal 6GB](#loyal-6gb): by Loyal AI
- 🔒 [Flint 1.1](#flint-11): by Recursive
- 🔒 [Ripple-65B Preview](#ripple-65b-preview): by Ricursive Intelligence
- 🔒 [Inkling 2 Small](#inkling-2-small): by Thinking Machines Lab
- 🔒 [MedGemma 2](#-medgemma-2): by Google (Gemma)
- 🔒 [pplx-decider](#-pplx-decider): by Perplexity
- 🔒 [pplx-decider-flash](#-pplx-decider-flash): by Perplexity
- 🔒 [AutoTrust Jev](#autotrust-jev): by AutoTrust
- 🔒 [Hy4.1 flash](#hy41-flash): by Tencent (Hy)
- 🔒 [Agent-Venus-35BA3B](#agent-venus-35ba3b): by Ant Group (inclusionAI)
- 🔒 [Agent-Venus-125BA6B](#agent-venus-125ba6b): by Ant Group (inclusionAI)
- 🔒 [INTELLECT-4](#intellect-4): by Prime Intellect
- 🔒 [Beam 1.0](#beam-10): by Reflection
- 🔒 [Nemotron-Labs Dory2.0-4B](#-nemotron-labs-dory20-4b): by NVIDIA (Nemotron)
- 🔒 [Neutrino-2](#neutrino-2): by Fermion Research

### [Qwen4-35B-A3B](https://huggingface.co/Qwen/Qwen4-35B-A3B)

<sub>by [Qwen (Alibaba)](https://qwen.ai/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0; commercial use allowed, no restrictions
- 💻 **Needs:**
  - size: 35B total, 3B active (MoE), plus 20B n-gram embedding and 2B MTP
  - context 1,048,576 tokens natively
  - per the official model card: DeepSWE 61.8 (up from 58.7), HealthBench 47.4 (up from 34.8), ranked #1 on 6 of 12 official comparison charts, covered in [Jaevis Buildlog's 12/4/26 video](https://www.youtube.com/watch?v=nHqY_HgkicU) (Jaevis Buildlog, 12/4/26)
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/Qwen/Qwen4-35B-A3B)

### [Qwen3.8-2.4T-A95B](https://huggingface.co/Qwen/Qwen3.8-2.4T-A95B)

<sub>by [Qwen (Alibaba)](https://qwen.ai/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Qwen3.8-Max License (custom, MIT-style); commercial use allowed, but Model-as-a-Service or AI coding/office assistant businesses with over US$50M revenue in 12 months need a separate license from Qwen, and products over 100M MAU or US$20M monthly revenue must display the model name
- 💻 **Needs:**
  - size: 2.4T total, 95B active (MoE)
  - context 262,144 tokens natively, extensible to 1,010,000
  - VRAM far beyond consumer hardware
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/Qwen/Qwen3.8-2.4T-A95B)

### [Qwen3.8-27B](https://huggingface.co/Qwen/Qwen3.8-27B)

<sub>by [Qwen (Alibaba)](https://qwen.ai/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0; commercial use allowed, no restrictions
- 💻 **Needs:** size: 27B total (dense); context 262,144 tokens natively, extensible to 1,000,000
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/Qwen/Qwen3.8-27B)

### <img src="../images/logos/google.png" width="20" height="20" alt=""> [Gemma 4 12B-it](https://huggingface.co/google/gemma-4-12B-it)

<sub>by [Google (Gemma)](https://deepmind.google/models/gemma/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0 (Google's Gemma 4 license page is the Apache License 2.0); commercial use allowed, no restrictions
- 💻 **Needs:** size: 11.95B total (dense); context 256K tokens
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/google/gemma-4-12B-it)

### <img src="../images/logos/google.png" width="20" height="20" alt=""> [Gemma 4 31B-it](https://huggingface.co/google/gemma-4-31B-it)

<sub>by [Google (Gemma)](https://deepmind.google/models/gemma/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0 (Google's Gemma 4 license page is the Apache License 2.0); commercial use allowed, no restrictions
- 💻 **Needs:** size: 30.7B total (dense); context 256K tokens
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/google/gemma-4-31B-it)

### <img src="../images/logos/google.png" width="20" height="20" alt=""> [Gemma 4 26B-A4B-it](https://huggingface.co/google/gemma-4-26B-A4B-it)

<sub>by [Google (Gemma)](https://deepmind.google/models/gemma/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0 (Google's Gemma 4 license page is the Apache License 2.0); commercial use allowed, no restrictions
- 💻 **Needs:** size: 25.2B total, 3.8B active (MoE); context 256K tokens
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/google/gemma-4-26B-A4B-it)

### <img src="../images/logos/meta.png" width="20" height="20" alt=""> [Llama 4 Maverick 17B-128E-Instruct](https://huggingface.co/meta-llama/Llama-4-Maverick-17B-128E-Instruct)

<sub>by [Meta (Llama)](https://dev.meta.ai/llama/models/llama-4)</sub>

- 🎁 **Free:** open weights
  - Free to download (gated, requires accepting terms) and run locally; license Llama 4 Community License; commercial use allowed except companies with >700M monthly active users need a separate license from Meta
- 💻 **Needs:** size: 400B total, 17B active (MoE, 128 experts); context 1M tokens
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/meta-llama/Llama-4-Maverick-17B-128E-Instruct)

### <img src="../images/logos/meta.png" width="20" height="20" alt=""> [Llama 4 Scout 17B-16E-Instruct](https://huggingface.co/meta-llama/Llama-4-Scout-17B-16E-Instruct)

<sub>by [Meta (Llama)](https://dev.meta.ai/llama/models/llama-4)</sub>

- 🎁 **Free:** open weights
  - Free to download (gated, requires accepting terms) and run locally; license Llama 4 Community License; commercial use allowed except companies with >700M monthly active users need a separate license from Meta
- 💻 **Needs:** size: 109B total, 17B active (MoE, 16 experts); context 10M tokens
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/meta-llama/Llama-4-Scout-17B-16E-Instruct)

### <img src="../images/logos/mistral.png" width="20" height="20" alt=""> [Mistral Large 4 1T-A52B](https://huggingface.co/mistralai/Mistral-Large-4-1T-A52B)

<sub>by [Mistral AI](https://mistral.ai/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Mistral Ecosystem Open-Weight License (modified MIT); commercial use allowed, except companies operating a Model-as-a-Service business need a separate commercial license from Mistral
- 💻 **Needs:** size: ~1T total, ~52B active incl. embeddings (49B excl.), MoE; context 1M tokens
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/mistralai/Mistral-Large-4-1T-A52B)

### <img src="../images/logos/mistral.png" width="20" height="20" alt=""> [Mistral Medium 3.5 128B](https://huggingface.co/mistralai/Mistral-Medium-3.5-128B)

<sub>by [Mistral AI](https://mistral.ai/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Modified MIT (Mistral); commercial use allowed only if your company's global monthly revenue is $20M or less, otherwise a commercial license from Mistral is needed
- 💻 **Needs:** size: 128B total (dense); context 256k per card
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/mistralai/Mistral-Medium-3.5-128B)

### <img src="../images/logos/mistral.png" width="20" height="20" alt=""> [Mistral Small 4 119B-2603](https://huggingface.co/mistralai/Mistral-Small-4-119B-2603)

<sub>by [Mistral AI](https://mistral.ai/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0; commercial use allowed, no restrictions
- 💻 **Needs:** size: 119B total, 6.5B active (MoE, 128 experts, 4 per token); context 256k
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/mistralai/Mistral-Small-4-119B-2603)

### <img src="../images/logos/deepseek.png" width="20" height="20" alt=""> [DeepSeek-V4.1-Flash-1214](https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash-1214)

<sub>by [DeepSeek](https://www.deepseek.com/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license MIT; commercial use allowed, no restrictions
- 💻 **Needs:**
  - size: not stated on card (HF file metadata lists ~763B params)
  - MoE with FP8/INT8 weights
  - context 1,048,576 tokens per config.json
  - a 12/14/26 checkpoint update ("1214", same architecture and size) added parallel tool calls and raised benchmark scores at the same price: Terminal-Bench 4.1 39.2 to 61.1, OSWorld V2.1 74.9 to 83.3 (82 offline tasks), THU-ResearchMath 42.7 to 65.7, SWE-sweep 4.9 to 13.1, per [DeepSeek's 12/14/26 release notes](https://api-docs.deepseek.com/news/news261214/), covered in [Jaevis Buildlog's 12/15/26 video](https://www.youtube.com/watch?v=JBfgGwIc8ME) (Jaevis Buildlog, 12/15/26)
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash-1214)

### <img src="../images/logos/deepseek.png" width="20" height="20" alt=""> [DeepSeek-V4-Pro-0813](https://huggingface.co/deepseek-ai/DeepSeek-V4-Pro-0813)

<sub>by [DeepSeek](https://www.deepseek.com/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license MIT; commercial use allowed, no restrictions
- 💻 **Needs:**
  - size: not stated on card (HF file metadata lists ~1.65T params)
  - MoE with FP8/INT8 weights
  - context 1,048,576 tokens per config.json
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/deepseek-ai/DeepSeek-V4-Pro-0813)

### <img src="../images/logos/zai.png" width="20" height="20" alt=""> [GLM-5.4](https://huggingface.co/zai-org/GLM-5.4)

<sub>by [Z.ai (GLM)](https://z.ai)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license GLM-5.4 License (custom, MIT-style); commercial use allowed, except Model-as-a-Service operators with over $1B revenue in 12 months must pass Z.AI's security review
- 💻 **Needs:**
  - size: ~754B params (Hugging Face metadata), Loop Transformer
  - this repo holds MXFP8 weights, BF16 weights are at zai-org/GLM-5.4-BF16
  - context 1,048,576 tokens per [config.json](https://huggingface.co/zai-org/GLM-5.4/raw/main/config.json)
  - far beyond consumer hardware
  - license terms: [GLM-5.4 License text](https://huggingface.co/zai-org/GLM-5.4/raw/main/LICENSE)
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/zai-org/GLM-5.4)

### <img src="../images/logos/zai.png" width="20" height="20" alt=""> [GLM-5.3](https://huggingface.co/zai-org/GLM-5.3)

<sub>by [Z.ai (GLM)](https://z.ai)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license GLM-5.3 License (custom, MIT-style); commercial use allowed, except Model-as-a-Service operators with over $10B revenue in 12 months must pass Z.AI's security review
- 💻 **Needs:**
  - size: not stated on card (HF metadata ~753B params, MoE)
  - this repo holds FP8 weights, full BF16 weights are at zai-org/GLM-5.3-BF16
  - context 1,048,576 tokens per config.json
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/zai-org/GLM-5.3)

### <img src="../images/logos/zai.png" width="20" height="20" alt=""> [GLM-5.3-Flash](https://huggingface.co/zai-org/GLM-5.3-Flash)

<sub>by [Z.ai (GLM)](https://z.ai)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license MIT; commercial use allowed, no restrictions
- 💻 **Needs:**
  - size: 320B total, 18B active (MoE, natively multimodal)
  - this repo holds FP8 weights, BF16 weights are at zai-org/GLM-5.3-Flash-BF16
  - context 1,048,576 tokens per config.json
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/zai-org/GLM-5.3-Flash)

### <img src="../images/logos/openai.png" width="20" height="20" alt=""> [gpt-oss-120b](https://huggingface.co/openai/gpt-oss-120b)

<sub>by [OpenAI (gpt-oss)](https://openai.com/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0; commercial use allowed, no restrictions
- 💻 **Needs:**
  - size: 117B total, 5.1B active (MoE, per OpenAI's published specs)
  - context 128k (131,072 tokens per config.json; not stated on the card)
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/openai/gpt-oss-120b)

### <img src="../images/logos/openai.png" width="20" height="20" alt=""> [gpt-oss-20b](https://huggingface.co/openai/gpt-oss-20b)

<sub>by [OpenAI (gpt-oss)](https://openai.com/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0; commercial use allowed, no restrictions
- 💻 **Needs:**
  - size: 21B total, 3.6B active (MoE, per OpenAI's published specs)
  - context 128k (131,072 tokens per config.json; not stated on the card)
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/openai/gpt-oss-20b)

### <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> [Nemotron 3.5 Bolt E2B](https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-E2B-BF16)

<sub>by [NVIDIA (Nemotron)](https://www.nvidia.com/en-us/ai-data-science/foundation-models/nemotron/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license OpenMDW 1.1; commercial use allowed (card: ready for commercial or non-commercial use)
- 💻 **Needs:** size: 5B total (2B effective), fine-tuned from Google gemma-4-E2B-it; context up to 64K input and 64K output tokens
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-E2B-BF16)

### <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> [Nemotron 3.5 Bolt 74B-A9B](https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-74B-A9B-BF16)

<sub>by [NVIDIA (Nemotron)](https://www.nvidia.com/en-us/ai-data-science/foundation-models/nemotron/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license OpenMDW 1.1; commercial use allowed (card: ready for commercial or non-commercial use)
- 💻 **Needs:** size: 74B total, 9B active (MoE, derived from Nemotron-3.5-Super-VL-120B-A12B); context up to 256K tokens
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-74B-A9B-BF16)

### <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> [Nemotron 3.5 Bolt E4B](https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-E4B-BF16)

<sub>by [NVIDIA (Nemotron)](https://www.nvidia.com/en-us/ai-data-science/foundation-models/nemotron/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license OpenMDW 1.1; commercial use allowed (card: ready for commercial or non-commercial use)
- 💻 **Needs:** size: 8B total (4B effective), fine-tuned from Google gemma-4-E4B-it; context up to 64K input and 64K output tokens
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-E4B-BF16)

### <img src="../images/logos/microsoft.png" width="20" height="20" alt=""> [Aion 1.0 Instruct 2.3B](https://huggingface.co/microsoft/Aion-1.0-Instruct-2.3B)

<sub>by [Microsoft (Phi/Aion)](https://www.microsoft.com/en-us/ai)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license MIT; commercial use allowed, no restrictions
- 💻 **Needs:** size: 2.3B total (dense); context 32k per card
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/microsoft/Aion-1.0-Instruct-2.3B)

### <img src="../images/logos/microsoft.png" width="20" height="20" alt=""> [Phi-4-mini-instruct](https://huggingface.co/microsoft/Phi-4-mini-instruct)

<sub>by [Microsoft (Phi/Aion)](https://www.microsoft.com/en-us/ai)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license MIT; commercial use allowed, no restrictions
- 💻 **Needs:** size: 3.8B total (dense); context 128K tokens
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/microsoft/Phi-4-mini-instruct)

### <img src="../images/logos/moonshot.png" width="20" height="20" alt=""> [Kimi K3.1 Pro](https://huggingface.co/moonshotai/Kimi-K3.1-Pro)

<sub>by [Moonshot AI](https://www.moonshot.ai/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Kimi K3.1-Pro License (custom, MIT-style); commercial use allowed, but Model-as-a-Service operators with over $20M revenue in 12 months need a separate agreement with Moonshot, and products over 100M MAU or $20M monthly revenue must display "Kimi K3.1-Pro"
- 💻 **Needs:**
  - size: 2.8T total, 104B active (MoE)
  - context 1,048,576 tokens
  - weights MXFP4 with MXFP8 activations (quantization-aware training)
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/moonshotai/Kimi-K3.1-Pro)

### [MiniMax M3.1 Flash](https://huggingface.co/MiniMaxAI/MiniMax-M3.1-Flash)

<sub>by [MiniMax AI](https://www.minimax.io/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license MiniMax Community License; commercial use allowed if you display "Built with MiniMax M3.1-Flash" and send MiniMax a one-time notice; products over $20M yearly revenue need prior written authorization from MiniMax
- 💻 **Needs:** size: ~428B total, 23B active (MoE, native multimodal); context up to 1,000,000 tokens
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/MiniMaxAI/MiniMax-M3.1-Flash)

### [MiMo V2.6 Pro MOPD](https://huggingface.co/XiaomiMiMo/MiMo-V2.6-Pro-MOPD)

<sub>by [Xiaomi (MiMo)](https://mimo.xiaomi.com/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license MIT; commercial use allowed, no restrictions
- 💻 **Needs:** size: 1.02T total, 42B active (MoE); context 1M tokens
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/XiaomiMiMo/MiMo-V2.6-Pro-MOPD)

### [MiMo V2.6 Flash MOPD](https://huggingface.co/XiaomiMiMo/MiMo-V2.6-Flash-MOPD)

<sub>by [Xiaomi (MiMo)](https://mimo.xiaomi.com/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license MIT; commercial use allowed, no restrictions
- 💻 **Needs:** size: 309B total, 15B active (MoE); context 1M tokens
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/XiaomiMiMo/MiMo-V2.6-Flash-MOPD)

### [LFM3-1.7B](https://huggingface.co/LiquidAI/LFM3-1.7B)

<sub>by [Liquid AI](https://www.liquid.ai)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license LFM Open License v1.0; commercial use allowed only for entities under US$10M annual revenue (larger companies need a separate license); non-commercial and research use free
- 💻 **Needs:** size: 1.7B total (dense, edge-optimized); context 256K tokens (262,144)
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/LiquidAI/LFM3-1.7B)

### [LFM2.5-24B-A2B](https://huggingface.co/LiquidAI/LFM2.5-24B-A2B)

<sub>by [Liquid AI](https://www.liquid.ai)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license LFM Open License v1.0; commercial use allowed only for entities under US$10M annual revenue (larger companies need a separate license); non-commercial and research use free
- 💻 **Needs:** size: 24.0B total, 2.45B active (MoE, on-device reasoning model); context 131,072 tokens
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/LiquidAI/LFM2.5-24B-A2B)

### [Granite 4.2 30B](https://huggingface.co/ibm-granite/granite-4.2-30b)

<sub>by [IBM (Granite)](https://www.ibm.com/granite)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0; commercial use allowed, no restrictions
- 💻 **Needs:** size: 30B total (reasoning/thinking/tool-calling model); context 128K natively, long-context extension to 512K
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/ibm-granite/granite-4.2-30b)

### [Granite 4.2 8B](https://huggingface.co/ibm-granite/granite-4.2-8b)

<sub>by [IBM (Granite)](https://www.ibm.com/granite)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0; commercial use allowed, no restrictions
- 💻 **Needs:** size: 8B total (reasoning/thinking/tool-calling model); context 128K natively, long-context extension to 512K
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/ibm-granite/granite-4.2-8b)

### [Granite 4.2 3B](https://huggingface.co/ibm-granite/granite-4.2-3b)

<sub>by [IBM (Granite)](https://www.ibm.com/granite)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0; commercial use allowed, no restrictions
- 💻 **Needs:** size: 3B total (reasoning/thinking/tool-calling model); context 128K natively, long-context extension to 512K
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/ibm-granite/granite-4.2-3b)

### [Olmo 3.1 32B Instruct](https://huggingface.co/allenai/Olmo-3.1-32B-Instruct)

<sub>by [Allen Institute for AI (OLMo)](https://allenai.org)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0; commercial use allowed, no restrictions
- 💻 **Needs:** size: 32B total (dense); context 65,536 tokens per config.json (not stated on card)
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/allenai/Olmo-3.1-32B-Instruct)

### [Olmo 3-7B Instruct](https://huggingface.co/allenai/Olmo-3-7B-Instruct)

<sub>by [Allen Institute for AI (OLMo)](https://allenai.org)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0; commercial use allowed, no restrictions
- 💻 **Needs:** size: 7B total (dense); context 65,536 tokens per config.json (not stated on card)
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/allenai/Olmo-3-7B-Instruct)

### [Olmo 3.1 32B Think](https://huggingface.co/allenai/Olmo-3.1-32B-Think)

<sub>by [Allen Institute for AI (OLMo)](https://allenai.org)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0; commercial use allowed, no restrictions
- 💻 **Needs:** size: 32B total (dense, reasoning-tuned); context 65,536 tokens per config.json (not stated on card)
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/allenai/Olmo-3.1-32B-Think)

### <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> [Nemotron 3 Ultra 550B-A55B](https://huggingface.co/nvidia/NVIDIA-Nemotron-3-Ultra-550B-A55B-BF16)

<sub>by [NVIDIA (Nemotron)](https://www.nvidia.com/en-us/ai-data-science/foundation-models/nemotron/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license OpenMDW 1.1; commercial use allowed (card: ready for commercial and non-commercial use)
- 💻 **Needs:** size: 550B total, 55B active (hybrid Mamba-2/LatentMoE); context up to 1M tokens; VRAM far beyond consumer hardware
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/nvidia/NVIDIA-Nemotron-3-Ultra-550B-A55B-BF16)

### <img src="../images/logos/aws.png" width="20" height="20" alt=""> [Amazon Ergo](https://huggingface.co/Amazon-FMR/Ergo)

<sub>by [Amazon (FMR)](https://huggingface.co/Amazon-FMR)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Amazon Ergo Open-Weights License (custom); commercial use allowed, but a Model-as-a-Service business (providing third parties API/hosted access to the model) whose aggregate gross revenue exceeds US$20,000,000 in any 12-month period needs a separate written agreement with Amazon
- 💻 **Needs:**
  - size: 1.1T total, 55B active (MoE, 256 routed experts + 1 shared, 8 active per token)
  - context 1,048,576 tokens (1M)
  - max output 131,072 tokens
  - smallest download (MXFP4) is 626 GB
  - per the [launch blog](https://www.aboutamazon.com/amazon-ergo): DeepSWE 74.2 (2nd overall, 1st among U.S. open-weight models), generation over 400 tok/s (2,200 tok/s in turbo mode), Amazon Bedrock pricing $1/$3 per million input/output tokens, covered in [Jaevis Buildlog's 12/2/26 video](https://www.youtube.com/watch?v=J8_B2VlRABk) (Jaevis Buildlog, 12/2/26)
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/Amazon-FMR/Ergo)

### [Hy4](https://huggingface.co/tencent/Hy4)

<sub>by [Tencent (Hy)](https://huggingface.co/tencent/Hy4)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Tencent Hy License v1.0 (custom, Apache 2.0 derivative); if you operate a Model-as-a-Service (MaaS) business, a separate written license from Tencent is needed if your aggregate worldwide gross revenue exceeds US$50 million in any consecutive 12-month period, or for a product or service with more than 100 million monthly active users in any calendar month; use solely for internal purposes is exempt
- 💻 **Needs:**
  - size: 770B total (excl. vision/speculative parts), 49B active for text + 1.23B for vision (MoE)
  - context 1,048,576 tokens (1M)
  - VRAM far beyond consumer hardware
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/tencent/Hy4)

### [Inkling 2 Mini](https://huggingface.co/thinkingmachines/Inkling-2-Mini)

<sub>by [Thinking Machines Lab](https://huggingface.co/thinkingmachines)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0 plus a Model Acceptable Use Policy
- 💻 **Needs:**
  - size: 26.4B total, 3.4B active (MoE, looped layers with 3 passes, about 5.4B effective active parameters per token, natively multimodal text and image input, text output)
  - context up to 1,000,000 tokens
  - DeepSWE 48.2% and Val-SI 46.5 on Thinking Machines' own benchmarks, per [thinkingmachines.ai](https://thinkingmachines.ai/news/inkling-2-mini/), covered in [Jaevis Buildlog's 11/22/26 video](https://www.youtube.com/watch?v=FL0p-jwyfaM) (Jaevis Buildlog, 11/22/26)
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/thinkingmachines/Inkling-2-Mini)

### [Molmo3-8B](https://huggingface.co/allenai/Molmo3-8B)

<sub>by [Allen Institute for AI (Ai2)](https://allenai.org)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0; intended for research and educational use under Ai2's Responsible Use Guidelines, and the card flags that some training data is limited to non-commercial research use, so check those sources before any commercial deployment
- 💻 **Needs:**
  - size: 8B (vision-language, fine-tuned from Qwen3-8B)
  - adds 2D/3D grounding, pointing, segmentation, depth and spatial reasoning on top of Molmo2's image/video/multi-image abilities
  - recommended GPU: at least 24 GB (smaller 4B sibling Molmo3-4B needs at least 16 GB)
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/allenai/Molmo3-8B)

### [Clover 2](https://huggingface.co/kitaniai/clover-2)

<sub>by [Kitani AI](https://huggingface.co/kitaniai)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license is a custom "Kitani-Clover" license (not Apache or MIT), so check the license file before any commercial use; built on a ~27.8B-parameter Qwen3.8-27B base with 7 trained LoRA expert adapters (role-play, assistant, security, math, long-form, summarization, knowledge) kept unmerged, with a learned router picking an expert per token at inference time and falling back to the base model's behavior when none applies
- 💻 **Needs:**
  - size: ~27.8B dense base plus 7 LoRA experts
  - no GGUF release at time of writing, serves via vLLM only (Linux)
  - per the official model card (the maker's own tests): math reasoning (MATH-500-style) 24.0% vs 8.0% base (+16.0pp), GSM-Hard 54.0% vs 36.0% base (+18.0pp), LongBench-v2 53.3% vs 46.7% base (+6.6pp), AI-writing clichés 1.53 vs 2.35 tells/1k words base (lower is better), also claiming gains on GSM8K
  - also covered in [Jaevis Buildlog's 11/18/26 video](https://www.youtube.com/watch?v=uKpI58dOCKQ) (Jaevis Buildlog, 11/18/26), which cited a Reddit post
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/kitaniai/clover-2)

### [SenseNova-Loop-9B](https://huggingface.co/sensenova/SenseNova-Loop-9B)

<sub>by [SenseNova (SenseTime)](https://www.sensetime.com/en/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0, per the official model card
- 💻 **Needs:**
  - size: about 9B total
  - a looped transformer that runs its middle decoder layers twice per forward pass (32 distinct layers producing 56 layer-executions) to compete with the larger Qwen3.8-27B on agent benchmarks
  - runs 4-bit quantized at about 4.9GB, fitting a normal laptop, with a Mac-compatible (GGUF/MLX) community conversion also available
  - per the official model card, GAIA rises from 37.86 (Preview) to 69.90, AutomationBench from 14.33 to 36.67, and Terminal-Bench 2.1 from 40.45 to 59.55
  - a Reddit post covered in [Jaevis Buildlog's 11/20/26 video](https://www.youtube.com/watch?v=LRK21JUENKI) (Jaevis Buildlog, 11/20/26) separately described an agent benchmark score roughly doubling over the Preview version, matching that official GAIA jump
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/sensenova/SenseNova-Loop-9B)

### [Ternary Bonsai 2.5 27B](https://huggingface.co/prism-ml/Ternary-Bonsai-2.5-27B-GGUF)

<sub>by [PrismML](https://huggingface.co/prism-ml)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0, per the official model card
- 💻 **Needs:**
  - size: a ternary-quantized (-1, 0, +1) version of Qwen3.8-27B, compressing the 53.8GB FP16 model to 5.93GB (1.76 bits/weight)
  - runs via llama.cpp (NVIDIA/Intel GPUs, CPU) or MLX (Mac, iPhone, iPad)
  - per [PrismML's announcement](https://prismml.com/news/bonsai-2-5-27b), covered in [Jaevis Buildlog's 11/27/26 video](https://www.youtube.com/watch?v=xLAteJlnC70) (Jaevis Buildlog, 11/27/26): raises SWE-bench Verified from 60.8 (the previous Bonsai 2 27B release, not the Qwen3.8 base model) to 75.6
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/prism-ml/Ternary-Bonsai-2.5-27B-GGUF)

### [Unlimited SVG](https://huggingface.co/baidu/Unlimited-SVG)

<sub>by [Baidu](https://huggingface.co/baidu)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license MIT, per the official model card.
  - Note: this is an image-to-vector-graphic tool, not a chat or coding model
- 💻 **Needs:**
  - size: 0.5B active parameters
  - converts a photo into an editable SVG vector graphic, compressing a 2048px image to about 1,000-1,024 vision tokens
  - a free Hugging Face Space demo is also available at https://huggingface.co/spaces/baidu/Unlimited-SVG, which runs on Hugging Face's hosted servers, not locally, so the privacy note below applies only when running the model on your own machine
  - covered in [Jaevis Buildlog's 12/3/26 video](https://www.youtube.com/watch?v=tSVPksV-oSk) (Jaevis Buildlog, 12/3/26)
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/baidu/Unlimited-SVG)

### <img src="../images/logos/mistral.png" width="20" height="20" alt=""> [Mistral 5 Nano](https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview)

<sub>by [Mistral AI](https://mistral.ai/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally (preview release); license Mistral 5 Ecosystem Open-Weight License (modified MIT), per the official model card; commercial use allowed, except that a Model-as-a-Service business or an organization with annual revenue above $1B needs a separate agreement with Mistral
- 💻 **Needs:**
  - size: 95.2B total, 6.7B active (MoE), part of the NemoChonk family, runs on a single data-center GPU (1x H100 or 1x H200)
  - AA-Briefcase v1.1 score 54.6%
  - per [Mistral AI's 12/17/26 announcement](https://mistral.ai/news/mistral-5/), covered in [Jaevis Buildlog's 12/18/26 video](https://www.youtube.com/watch?v=Upkvd5a09SY) (Jaevis Buildlog, 12/18/26)
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview)

### <img src="../images/logos/mistral.png" width="20" height="20" alt=""> [Mistral 5 Flash](https://mistral.ai/news/mistral-5/)

<sub>by [Mistral AI](https://mistral.ai/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally (preview release); license Mistral Ecosystem Open-Weight License (modified MIT), per the official announcement; commercial use allowed, except companies operating a Model-as-a-Service business need a separate commercial license from Mistral
- 💻 **Needs:**
  - size: 422B total, 24B active (MoE)
  - context 1M tokens
  - AA-Briefcase v1.1 score 58.8%, CyberSecEval 4 harmful-request refusal rate 82.3% (best of the models Mistral compared)
  - per [Mistral AI's 12/18/26 announcement](https://mistral.ai/news/mistral-5/), covered in [Jaevis Buildlog's 12/18/26 video](https://www.youtube.com/watch?v=Upkvd5a09SY) (Jaevis Buildlog, 12/18/26)
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://mistral.ai/news/mistral-5/)

### <img src="../images/logos/meta.png" width="20" height="20" alt=""> [Muse Glimmer 1.5](https://research.meta.ai/blog/muse-glimmer-1-5)

<sub>by [Meta (Muse)](https://research.meta.ai/blog/muse-glimmer-1-5)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0; commercial use allowed, no restrictions
- 💻 **Needs:**
  - size: 30B total (dense, multimodal)
  - runs on a Mac or PC with a single consumer GPU
  - full precision plus two quantized variants and DFlash-2 drafters
  - supported runtimes include llama.cpp and ExecuTorch
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://research.meta.ai/blog/muse-glimmer-1-5)

### [MolmoWeb2](https://ollama.com/library/molmoweb2)

<sub>by [Allen Institute for AI (Ai2)](https://allenai.org)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0; commercial use allowed, no restrictions
- 💻 **Needs:**
  - size: open-weight browser agents in 2B, 4B, 9B and 27B sizes
  - 256K context window, text and image input
  - completes tasks on websites by reading screenshots, via Ai2's Chrome extension
  - install: `ollama pull molmoweb2:9b` (needs Ollama 0.40.24+, Python 3.10+, Google Chrome and Git)
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://ollama.com/library/molmoweb2)

### <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> [Nemotron 3.5 Decision](https://ollama.com/library/nemotron-3.5-decision)

<sub>by [NVIDIA (Nemotron)](https://www.nvidia.com/en-us/ai-data-science/foundation-models/nemotron/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license OpenMDW License Agreement, version 1.1
- 💻 **Needs:**
  - size: 8B
  - a decision model, not a chat model: it scores text choices you supply and returns yes/no probabilities and scores, no generated text
  - 7.2GB to 8.9GB download
  - install: `ollama run nemotron-3.5-decision "Our checkout is down." --ask "Is this urgent?"`
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://ollama.com/library/nemotron-3.5-decision)

### <img src="../images/logos/cloudflare.png" width="20" height="20" alt=""> [Clef 2](https://ollama.com/library/clef-2)

<sub>by [Cloudflare (Clef)](https://ollama.com/library/clef-2)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0
- 💻 **Needs:**
  - size: multimodal decision model built on Qwen4-35B-A3B
  - reads text, JSON and images, returns probabilities for the answers you allow
  - default tag is a 35GB download
  - runs on Apple silicon Macs, and on Windows and Linux from Ollama 0.40.24 ([release notes](https://github.com/ollama/ollama/releases/tag/v0.40.24); the Ollama model page still says Mac only)
  - install: `ollama run clef-2 "Invoice from Acme: total 1,250 USD, status overdue." --ask "Is the total above 1000 USD?"`
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://github.com/ollama/ollama/releases)

### [d3.1-nano](https://ollama.com/library/d3.1-nano)

<sub>by [Semantic Router Labs](https://ollama.com/library/d3.1-nano)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0
- 💻 **Needs:**
  - size: 2.2B decision model that answers multiple-choice, yes-or-no and rating questions about text and images
  - 2.6GB download
  - install: `ollama run d3.1-nano '<your text>' --ask '<question>' --choice <label>='<option>'`
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://ollama.com/library/d3.1-nano)

### [Laguna XS 2.1](https://ollama.com/library/laguna-xs-2.1)

<sub>by [Poolside](https://poolside.ai/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license OpenMDW-1.1; commercial and non-commercial use allowed
- 💻 **Needs:**
  - size: 33B total, 3B active (MoE), for agentic coding and long-horizon work
  - context 256K tokens
  - runs on a Mac with 36 GB of RAM
  - FP8, NVFP4 and INT4 quantized variants also available
  - install: `ollama pull laguna-xs-2.1`
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://ollama.com/library/laguna-xs-2.1)

### <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> [Nemotron-Labs Cascade-3-30B-A3B](https://huggingface.co/nvidia/Nemotron-Labs-Cascade-3-30B-A3B)

<sub>by [NVIDIA (Nemotron)](https://www.nvidia.com/en-us/ai-data-science/foundation-models/nemotron/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license OpenMDW-1.1, which permits use without restriction
- 💻 **Needs:**
  - size: 31.6B total, about 3B activated (MoE, 128 routed experts, 6 selected per token, post-trained from NVIDIA-Nemotron-3-Nano-30B-A3B-Base-BF16)
  - context 1,048,576 tokens
  - for llama.cpp, Ollama or LM Studio, use one of the quantized versions linked from the model page
  - license terms: [OpenMDW 1.1 text](https://openmdw.ai/license/1-1/)
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/nvidia/Nemotron-Labs-Cascade-3-30B-A3B)

### [Loyal 6GB](https://huggingface.co/LoyalAI/loyal-6gb)

<sub>by [Loyal AI](https://huggingface.co/LoyalAI)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0 (built on Qwen3.8-27B, also Apache 2.0); commercial use allowed
- 💻 **Needs:**
  - size: 26.90B parameters, ternary-quantized (TQ1_0 decoder weights, Q3_K output head, Q2_K embeddings) into a single 6.16 GB GGUF
  - context 262,144 tokens (the 6.16 GB is the weights alone; the context cache needs memory on top)
  - thinking and tool calls
  - first checkpoint, still being trained
  - needs a patched llama.cpp build for its rotated-basis ternary weights (commit and patch are in the model's repository)
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/LoyalAI/loyal-6gb)

### [Flint 1.1](https://ollama.com/library/flint-1.1)

<sub>by [Recursive](https://huggingface.co/RecursiveSI)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0; commercial use allowed
- 💻 **Needs:**
  - size: 39.8B total, about 2.5B active (MoE), for coding agents
  - context 256K tokens (262,144)
  - 24GB download for the default tag
  - install: `ollama run flint-1.1`
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://ollama.com/library/flint-1.1)

### [Ripple-65B Preview](https://ollama.com/library/ripple-preview)

<sub>by [Ricursive Intelligence](https://ollama.com/library/ripple-preview)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0; commercial use allowed
- 💻 **Needs:**
  - size: 65B total (dense), for agentic coding
  - context up to 1M tokens
  - 39GB to 46GB download for the default tag
  - install: `ollama run ripple-preview`
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://ollama.com/library/ripple-preview)

### [Inkling 2 Small](https://huggingface.co/thinkingmachines/Inkling-2-Small)

<sub>by [Thinking Machines Lab](https://huggingface.co/thinkingmachines)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0 (the model card also links an Acceptable Use policy)
- 💻 **Needs:**
  - size: 594B total, 17B active (MoE, text and image input)
  - context up to 1M tokens
  - 394GB to 397GB download on [Ollama](https://ollama.com/library/inkling-2-small), far beyond consumer hardware
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/thinkingmachines/Inkling-2-Small)

### <img src="../images/logos/google.png" width="20" height="20" alt=""> MedGemma 2

<sub>by [Google (Gemma)](https://deepmind.google/models/gemma/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Health AI Developer Foundations terms of use (custom), with use restrictions; if you copy or distribute it, you must, when applicable, seek health regulatory authorization ([terms](https://developers.google.com/health-ai-developer-foundations/terms))
- 💻 **Needs:**
  - size: 4B (E4B) and 26B (MoE, about 4B active) health AI models, text and image input
  - 6.6GB to 7.5GB download for the default 4B, 18GB to 19GB for 26b
  - context 128K (the 26B architecture supports up to 256K)
  - outputs are not intended to directly inform diagnosis or treatment decisions and must be independently verified
  - install: `ollama run medgemma2`
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://ollama.com/library/medgemma2)

### <img src="../images/logos/perplexity.png" width="20" height="20" alt=""> pplx-decider

<sub>by Perplexity</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0
- 💻 **Needs:**
  - size: 27B decision model (picks from choices you supply, does not chat), fine-tuned from Qwen3.8-27B
  - text, JSON and images
  - 17GB download
  - context 256K tokens
  - install: `ollama run pplx-decider "I was charged twice, please send my money back." --ask "Is a refund being requested?"`
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://ollama.com/library/pplx-decider)

### <img src="../images/logos/perplexity.png" width="20" height="20" alt=""> pplx-decider-flash

<sub>by Perplexity</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0
- 💻 **Needs:**
  - size: 4B decision model (picks from choices you supply, does not chat), built on Qwen3.5-4B
  - text, JSON and images
  - 5.6GB download
  - context 256K tokens
  - install: `ollama run pplx-decider-flash "I was charged twice, please send my money back." --ask "Is a refund being requested?"`
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://ollama.com/library/pplx-decider-flash)

### AutoTrust Jev

<sub>by AutoTrust</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0
- 💻 **Needs:**
  - size: 9B, 27B-VL and 35B decision models (return choices, yes/no probabilities and ratings for the questions you supply)
  - 11GB (default 9b, text only) or 26GB (35b, text and images) download
  - context 256K tokens
  - install: `ollama run autotrust-jev "My card was charged twice." --ask "Is a refund needed?"`
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://ollama.com/library/autotrust-jev)

### Hy4.1 flash

<sub>by [Tencent (Hy)](https://huggingface.co/tencent/Hy4)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Tencent Hy License v1.0 (custom, Apache 2.0 derivative); a Model-as-a-Service business needs a separate written license if its revenue exceeds US$50 million in any 12 months, or for a product with more than 100 million monthly active users; internal use is exempt ([license](https://huggingface.co/tencent/Hy4.1-flash/raw/main/LICENSE))
- 💻 **Needs:**
  - size: 220B total (including 64B Engram memory parameters), 12B active (MoE)
  - text and image input
  - context 1,048,576 tokens
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/tencent/Hy4.1-flash)

### Agent-Venus-35BA3B

<sub>by Ant Group (inclusionAI)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0
- 💻 **Needs:**
  - size: 35B total, 3B active (MoE), agent model for tools, files and browsers, based on Qwen4-35B-A3B
  - the card's example serves it with vLLM on one GPU with a 256K context window
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/inclusionAI/Agent-Venus-35BA3B)

### Agent-Venus-125BA6B

<sub>by Ant Group (inclusionAI)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Qwen Community License 1.0; a Model-as-a-Service or AI work assistant business needs a separate license from Qwen for commercial use (internal use exempt); products over 100M monthly active users or US$20M monthly revenue must display the model name ([license](https://huggingface.co/inclusionAI/Agent-Venus-125BA6B/raw/main/LICENSE))
- 💻 **Needs:**
  - size: 125B total, 6B active (MoE), agent model based on Qwen3.8-Flash-Next
  - the card's example serves it with vLLM on four GPUs with a 256K context window
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/inclusionAI/Agent-Venus-125BA6B)

### INTELLECT-4

<sub>by [Prime Intellect](https://www.primeintellect.ai/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license MIT
- 💻 **Needs:**
  - size: 284B total, 13B active (MoE), for long agentic work, post-trained from DeepSeek-V4-Flash
  - context 1M tokens ([announcement](https://www.primeintellect.ai/blog/intellect-4))
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/PrimeIntellect/INTELLECT-4)

### Beam 1.0

<sub>by Reflection</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0
- 💻 **Needs:**
  - size: 501B total, 23B active (MoE), text only, for coding and agent tool use
  - context 1M tokens
  - far beyond consumer hardware
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/reflection/Beam-1.0-501B-A23B)

### <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> Nemotron-Labs Dory2.0-4B

<sub>by [NVIDIA (Nemotron)](https://www.nvidia.com/en-us/ai-data-science/foundation-models/nemotron/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license OpenMDW 1.1
- 💻 **Needs:**
  - size: 4B total, small looped model for general reasoning
  - context up to 256K tokens
  - English
  - BF16, NVFP4 and GGUF formats
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/nvidia/NVIDIA-Nemotron-Labs-Dory2.0-4B-BF16)

### Neutrino-2

<sub>by Fermion Research</sub>

- 🎁 **Free:** open weights
  - Free for research, education and personal use; organisations under US$1M revenue and under US$1M funding are free after registering once; larger organisations need a commercial license (Fermion Community License 1.1)
- 💻 **Needs:**
  - size: 26.4B reasoning model compressed to 4.80 GB, built on Inkling 2 Mini
  - the maker reports over 100 tok/s on a fanless 16 GB MacBook Air (M5)
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/FermionResearch/Neutrino-2)

## 📚 Sources

Every public page this section cites, opened and checked:

1. <https://github.com/ollama/ollama>
2. <https://ollama.com/download>
3. <https://ollama.com/library>
4. <https://docs.ollama.com/quickstart>
5. <https://docs.ollama.com/faq>
6. <https://lmstudio.ai/docs/app/basics/download-model>
7. <https://lmstudio.ai/download>
8. <https://lmstudio.ai/docs/bionic>
9. <https://lmstudio.ai/pricing>
10. <https://lmstudio.ai/blog/bionic-harness-leaderboard>
11. <https://lmstudio.ai/blog/bionic-ios>
12. <https://apps.apple.com/us/app/bionic-by-lm-studio/id6819310922>
13. <https://ollama.com/library/gpt-oss>
14. <https://ollama.com/library/pplx-decider-flash>
15. <https://huggingface.co/Qwen/Qwen4-35B-A3B>
16. <https://qwen.ai/>
17. <https://www.youtube.com/watch?v=nHqY_HgkicU>
18. <https://huggingface.co/Qwen/Qwen3.8-2.4T-A95B>
19. <https://huggingface.co/Qwen/Qwen3.8-27B>
20. <https://huggingface.co/google/gemma-4-12B-it>
21. <https://deepmind.google/models/gemma/>
22. <https://huggingface.co/google/gemma-4-31B-it>
23. <https://huggingface.co/google/gemma-4-26B-A4B-it>
24. <https://huggingface.co/meta-llama/Llama-4-Maverick-17B-128E-Instruct>
25. <https://dev.meta.ai/llama/models/llama-4>
26. <https://huggingface.co/meta-llama/Llama-4-Scout-17B-16E-Instruct>
27. <https://huggingface.co/mistralai/Mistral-Large-4-1T-A52B>
28. <https://mistral.ai/>
29. <https://huggingface.co/mistralai/Mistral-Medium-3.5-128B>
30. <https://huggingface.co/mistralai/Mistral-Small-4-119B-2603>
31. <https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash-1214>
32. <https://www.deepseek.com/>
33. <https://api-docs.deepseek.com/news/news261214/>
34. <https://www.youtube.com/watch?v=JBfgGwIc8ME>
35. <https://huggingface.co/deepseek-ai/DeepSeek-V4-Pro-0813>
36. <https://huggingface.co/zai-org/GLM-5.4>
37. <https://z.ai>
38. <https://huggingface.co/zai-org/GLM-5.4/raw/main/config.json>
39. <https://huggingface.co/zai-org/GLM-5.4/raw/main/LICENSE>
40. <https://huggingface.co/zai-org/GLM-5.3>
41. <https://huggingface.co/zai-org/GLM-5.3-Flash>
42. <https://huggingface.co/openai/gpt-oss-120b>
43. <https://openai.com/>
44. <https://huggingface.co/openai/gpt-oss-20b>
45. <https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-E2B-BF16>
46. <https://www.nvidia.com/en-us/ai-data-science/foundation-models/nemotron/>
47. <https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-74B-A9B-BF16>
48. <https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-E4B-BF16>
49. <https://huggingface.co/microsoft/Aion-1.0-Instruct-2.3B>
50. <https://www.microsoft.com/en-us/ai>
51. <https://huggingface.co/microsoft/Phi-4-mini-instruct>
52. <https://huggingface.co/moonshotai/Kimi-K3.1-Pro>
53. <https://www.moonshot.ai/>
54. <https://huggingface.co/MiniMaxAI/MiniMax-M3.1-Flash>
55. <https://www.minimax.io/>
56. <https://huggingface.co/XiaomiMiMo/MiMo-V2.6-Pro-MOPD>
57. <https://mimo.xiaomi.com/>
58. <https://huggingface.co/XiaomiMiMo/MiMo-V2.6-Flash-MOPD>
59. <https://huggingface.co/LiquidAI/LFM3-1.7B>
60. <https://www.liquid.ai>
61. <https://huggingface.co/LiquidAI/LFM2.5-24B-A2B>
62. <https://huggingface.co/ibm-granite/granite-4.2-30b>
63. <https://www.ibm.com/granite>
64. <https://huggingface.co/ibm-granite/granite-4.2-8b>
65. <https://huggingface.co/ibm-granite/granite-4.2-3b>
66. <https://huggingface.co/allenai/Olmo-3.1-32B-Instruct>
67. <https://allenai.org>
68. <https://huggingface.co/allenai/Olmo-3-7B-Instruct>
69. <https://huggingface.co/allenai/Olmo-3.1-32B-Think>
70. <https://huggingface.co/nvidia/NVIDIA-Nemotron-3-Ultra-550B-A55B-BF16>
71. <https://huggingface.co/Amazon-FMR/Ergo>
72. <https://huggingface.co/Amazon-FMR>
73. <https://www.aboutamazon.com/amazon-ergo>
74. <https://www.youtube.com/watch?v=J8_B2VlRABk>
75. <https://huggingface.co/tencent/Hy4>
76. <https://huggingface.co/thinkingmachines/Inkling-2-Mini>
77. <https://huggingface.co/thinkingmachines>
78. <https://thinkingmachines.ai/news/inkling-2-mini/>
79. <https://www.youtube.com/watch?v=FL0p-jwyfaM>
80. <https://huggingface.co/allenai/Molmo3-8B>
81. <https://huggingface.co/kitaniai/clover-2>
82. <https://huggingface.co/kitaniai>
83. <https://www.youtube.com/watch?v=uKpI58dOCKQ>
84. <https://huggingface.co/sensenova/SenseNova-Loop-9B>
85. <https://www.sensetime.com/en/>
86. <https://www.youtube.com/watch?v=LRK21JUENKI>
87. <https://huggingface.co/prism-ml/Ternary-Bonsai-2.5-27B-GGUF>
88. <https://huggingface.co/prism-ml>
89. <https://prismml.com/news/bonsai-2-5-27b>
90. <https://www.youtube.com/watch?v=xLAteJlnC70>
91. <https://huggingface.co/baidu/Unlimited-SVG>
92. <https://huggingface.co/baidu>
93. <https://www.youtube.com/watch?v=tSVPksV-oSk>
94. <https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview>
95. <https://mistral.ai/news/mistral-5/>
96. <https://www.youtube.com/watch?v=Upkvd5a09SY>
97. <https://research.meta.ai/blog/muse-glimmer-1-5>
98. <https://ollama.com/library/molmoweb2>
99. <https://ollama.com/library/nemotron-3.5-decision>
100. <https://ollama.com/library/clef-2>
101. <https://github.com/ollama/ollama/releases/tag/v0.40.24>
102. <https://github.com/ollama/ollama/releases>
103. <https://ollama.com/library/d3.1-nano>
104. <https://ollama.com/library/laguna-xs-2.1>
105. <https://poolside.ai/>
106. <https://huggingface.co/nvidia/Nemotron-Labs-Cascade-3-30B-A3B>
107. <https://openmdw.ai/license/1-1/>
108. <https://huggingface.co/LoyalAI/loyal-6gb>
109. <https://huggingface.co/LoyalAI>
110. <https://ollama.com/library/flint-1.1>
111. <https://huggingface.co/RecursiveSI>
112. <https://ollama.com/library/ripple-preview>
113. <https://huggingface.co/thinkingmachines/Inkling-2-Small>
114. <https://ollama.com/library/inkling-2-small>
115. <https://developers.google.com/health-ai-developer-foundations/terms>
116. <https://ollama.com/library/medgemma2>
117. <https://ollama.com/library/pplx-decider>
118. <https://ollama.com/library/autotrust-jev>
119. <https://huggingface.co/tencent/Hy4.1-flash/raw/main/LICENSE>
120. <https://huggingface.co/tencent/Hy4.1-flash>
121. <https://huggingface.co/inclusionAI/Agent-Venus-35BA3B>
122. <https://huggingface.co/inclusionAI/Agent-Venus-125BA6B/raw/main/LICENSE>
123. <https://huggingface.co/inclusionAI/Agent-Venus-125BA6B>
124. <https://www.primeintellect.ai/>
125. <https://www.primeintellect.ai/blog/intellect-4>
126. <https://huggingface.co/PrimeIntellect/INTELLECT-4>
127. <https://huggingface.co/reflection/Beam-1.0-501B-A23B>
128. <https://huggingface.co/nvidia/NVIDIA-Nemotron-Labs-Dory2.0-4B-BF16>
129. <https://huggingface.co/FermionResearch/Neutrino-2>

---

[🏠 Home](../README.md) · [◀ Use free models with Claude Code, Codex and Copilot](09-with-paid-tools.md) · [Run models on an NVIDIA GPU (Windows, Linux, DGX Spark) ▶](11-local-nvidia.md)

<sub>Last updated 1/2/27. Public sources only.</sub>
