[🏠 Home](../README.md) · [◀ Run a model on your own machine](10-run-locally.md) · [Run models on AMD (Radeon, Ryzen AI) ▶](12-local-amd.md)

# 🟩 Run models on an NVIDIA GPU (Windows, Linux, DGX Spark)

This guide covers running free, open-weight LLMs on your own NVIDIA GPU, on Windows 11 or Linux (Ubuntu 24.04), using Ollama, LM Studio, llama.cpp, and vLLM, plus the NVIDIA DGX Spark (GB10).

> 🧭 Part of [run models on your own computer](10-run-locally.md). Same section: [NVIDIA](11-local-nvidia.md) · [AMD](12-local-amd.md) · [Mac](13-local-mac.md) · [connect your tools](14-local-tools.md) · [Qwen4 speed: AMD vs NVIDIA minis](15-qwen4-on-pcs.md)

Last checked: 12/26/26 for engine releases (hardware prices: 12/18/26). Recheck the release pages before relying on an exact version.

On a Mac? These NVIDIA steps are not for macOS; use the [Mac page](13-local-mac.md).

> 📑 **On this page:** [1. Check your GPU and VRAM, and size a model to fit](#1-check-your-gpu-and-vram-and-size-a-model-to-fit) · [2. Install and verify the NVIDIA driver](#2-install-and-verify-the-nvidia-driver) · [3. Engines](#3-engines) · [4. NVIDIA DGX Spark / GB10](#4-nvidia-dgx-spark--gb10) · [5. Settings that matter](#5-settings-that-matter) · [6. Troubleshooting](#6-troubleshooting) · [7. Which hardware should I buy?](#7-which-hardware-should-i-buy)

## 1. Check your GPU and VRAM, and size a model to fit

**Windows**: open Task Manager (Ctrl+Shift+Esc) > Performance tab > GPU. "Dedicated GPU memory" is your VRAM ([Microsoft DirectX blog: GPUs in the Task Manager](https://devblogs.microsoft.com/directx/gpus-in-the-task-manager/)).

**Linux or WSL2**, with the NVIDIA driver installed:
```
nvidia-smi
```
This shows the GPU name, driver version, and total/used VRAM.

### Rule of thumb for sizing

- A model's download size (and roughly its VRAM need) scales with parameter count and quantization. Ollama's library pages list real sizes at Ollama's default quantization:
  - Llama 3.1 ([ollama.com/library/llama3.1](https://ollama.com/library/llama3.1)):
    - 8B: 4.9 GB
    - 70B: 43 GB
    - 405B: 243 GB
  - Qwen3 ([ollama.com/library/qwen3](https://ollama.com/library/qwen3)):
    - 8B: 5.2 GB
    - 14B: 9.3 GB
    - 30B (MoE): 19 GB
    - 32B: 20 GB
    - 235B: 142 GB
  - gpt-oss ([ollama.com/library/gpt-oss](https://ollama.com/library/gpt-oss)):
    - 20B: 14 GB
    - 120B: 65 GB
- On top of the weights, you need headroom for the KV cache (grows with context length) and OS/driver overhead.
  - Ollama's default context length scales with VRAM: 4K under 24 GiB, 32K from 24 GiB up to 48 GiB, 256K at 48 GiB or more ([Ollama context-length docs](https://github.com/ollama/ollama/blob/main/docs/context-length.mdx)).
- Quantization: LM Studio's docs say lower-bit quants (for example Q3_K_S) are smaller at some cost to quality, and recommend a 4-bit option or higher if your machine can run it ([LM Studio: Download an LLM](https://lmstudio.ai/docs/app/basics/download-model)).

### Practical starting points by VRAM (based on the sizes above)

| VRAM | What typically fits |
|---|---|
| 8 GB | 7-8B models at 4-bit (Llama 3.1 8B at 4.9 GB, Qwen3 8B at 5.2 GB) |
| 12 GB | 8-14B models at 4-bit (Qwen3 14B at 9.3 GB), short-to-medium context |
| 16 GB | 14B comfortably, or gpt-oss 20B (14 GB) with modest context |
| 24 GB | Up to ~32B dense (Qwen3 32B at 20 GB) or 30B MoE (19 GB) models |
| 32 GB | 32B dense with longer context, or a 2-bit 70B quant (Llama 3.1 70B q2_K is 26 GB on [Ollama](https://ollama.com/library/llama3.1/tags)) with short context |
| 128 GB (DGX Spark, GB10 unified memory) | Fine-tuning up to 70B and inference up to 200B parameters, per NVIDIA ([DGX Spark product page](https://www.nvidia.com/en-us/products/workstations/dgx-spark/)) |

These are starting points, not guarantees. Leave VRAM margin for the KV cache, confirm with a test run, and lower the quantization or context length if you hit out-of-memory errors.

![Bar chart of each model download size listed above (Llama 3.1, Qwen3, gpt-oss) on a log scale, with dashed lines at the 8, 12, 16, 24, 32 and 128 GB VRAM tiers](../images/p11_vram_fit.png)

## 2. Install and verify the NVIDIA driver

### Windows 11
- Install the NVIDIA app, which delivers GeForce Game Ready and NVIDIA Studio drivers ([NVIDIA app](https://www.nvidia.com/en-us/software/nvidia-app/)), or download a driver from [nvidia.com/drivers](https://www.nvidia.com/drivers/).
- Minimum driver versions:
  - Ollama on Windows: NVIDIA driver 551.61 or newer ([Ollama Windows docs](https://github.com/ollama/ollama/blob/main/docs/windows.mdx)).
  - Anything built for CUDA 13.x (for example llama.cpp's CUDA 13.5 builds): driver 580 or newer ([CUDA Toolkit release notes](https://docs.nvidia.com/cuda/cuda-toolkit-release-notes/index.html)).
- After installing, open PowerShell and run:
```
nvidia-smi
```
Confirm it lists your GPU and a driver version.

### Linux (Ubuntu 24.04)
Ubuntu's docs recommend the `ubuntu-drivers` tool, especially with Secure Boot, because by default it installs only pre-built, signed drivers; drivers from other sources can overwrite them and break Secure Boot ([Ubuntu Server: NVIDIA drivers installation](https://ubuntu.com/server/docs/how-to/graphics/install-nvidia-drivers/)):
```
sudo apt update && sudo apt upgrade
sudo reboot
```
After that reboot, install the driver and reboot again:
```
sudo ubuntu-drivers list
sudo ubuntu-drivers install
sudo reboot
```
- On a server or compute-only box, use `sudo ubuntu-drivers list --gpgpu` and the `-server` driver packages instead (same Ubuntu page).

After the reboot, verify:
```
nvidia-smi
```

### Driver vs. CUDA version
- CUDA 13.x applications run on driver 580 or newer; CUDA 12.x applications need 525 or newer ([CUDA Toolkit release notes](https://docs.nvidia.com/cuda/cuda-toolkit-release-notes/index.html)).
- vLLM v0.36.0 wheels are built for CUDA 13.2 ([vLLM v0.36.0 release](https://github.com/vllm-project/vllm/releases/tag/v0.36.0)), so vLLM needs driver 580 or newer ([CUDA Toolkit release notes](https://docs.nvidia.com/cuda/cuda-toolkit-release-notes/index.html)).

### Does each engine need the CUDA Toolkit?

- **Ollama**: no. You only need the GPU driver; the Windows download includes the NVIDIA GPU libraries, and the CUDA install step in the Linux docs is marked optional ([Ollama Windows docs](https://github.com/ollama/ollama/blob/main/docs/windows.mdx); [Ollama Linux docs](https://github.com/ollama/ollama/blob/main/docs/linux.mdx)).
- **LM Studio**: no. It downloads and manages its own inference runtimes (`lms runtime ls` lists them) ([LM Studio: lms runtime](https://lmstudio.ai/docs/cli/runtime/runtime)).
- **llama.cpp**: only if you build it yourself.
  - The prebuilt CUDA zips have a matching `cudart-llama-*` runtime package ([llama.cpp releases](https://github.com/ggml-org/llama.cpp/releases)).
  - Building with `-DGGML_CUDA=ON` needs the CUDA Toolkit ([llama.cpp build docs](https://github.com/ggml-org/llama.cpp/blob/master/docs/build.md)).
- **vLLM**: no separate toolkit; the wheel ships precompiled CUDA binaries. You still need a driver new enough for CUDA 13.2 (see above).

## 3. Engines

Which engine to pick, based on the setup and control tradeoffs described below:

```mermaid
flowchart TD
  A["Want the easiest setup,<br/>automatic GPU offload?"] -->|"Yes"| B["Ollama<br/>(no CUDA Toolkit needed)"]
  A -->|"No, want a GUI"| C["LM Studio<br/>(downloads and manages<br/>its own runtimes)"]
  A -->|"No, want full control of<br/>build flags and offload"| D["llama.cpp<br/>(prebuilt CUDA zips, or build<br/>yourself with the CUDA Toolkit)"]
  A -->|"Linux, bigger GPU, need an<br/>OpenAI-compatible server"| E["vLLM<br/>(Linux only, compute<br/>capability 7.5 or higher)"]
```

### Ollama

Current stable release as of 12/26/26: v0.40.26, published 12/23/26 ([Ollama releases](https://github.com/ollama/ollama/releases)). Tags ending in `-rc` are prereleases.

**Install**

Windows 11 (PowerShell, from [ollama.com/download/windows](https://ollama.com/download/windows)):
```
irm https://ollama.com/install.ps1 | iex
```
Or run `OllamaSetup.exe`, which installs into your account without Administrator rights ([Ollama Windows docs](https://github.com/ollama/ollama/blob/main/docs/windows.mdx)).

Linux:
```
curl -fsSL https://ollama.com/install.sh | sh
```
([Ollama Linux docs](https://github.com/ollama/ollama/blob/main/docs/linux.mdx))

**First run**
```
ollama run llama3.1
```
This downloads the model (if not already local) and starts a chat prompt.

**Confirm GPU use**

In another terminal, while a model is loaded:
```
ollama ps
```
The `PROCESSOR` column shows the GPU/CPU split, for example `100% GPU`; the `CONTEXT` column shows the allocated context ([Ollama context-length docs](https://github.com/ollama/ollama/blob/main/docs/context-length.mdx)).

**Key environment variables** ([Ollama FAQ](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)):
- `OLLAMA_CONTEXT_LENGTH`: overrides the default context window
  - The default depends on VRAM (see section 1); the FAQ still says 4096, but the newer context-length page has the VRAM-based table.
- `OLLAMA_FLASH_ATTENTION`: Ollama already uses Flash Attention automatically when the backend and device support it
  - `1` forces it on, `0` disables it.
- `OLLAMA_KV_CACHE_TYPE`: quantizes the K/V cache to cut memory when Flash Attention is enabled
  - `f16`: default, highest precision and memory
  - `q8_0`: about 1/2 the memory of `f16`, very small precision loss (recommended if not using `f16`)
  - `q4_0`: about 1/4 the memory, small-to-medium precision loss, more noticeable at long context

How to set them ([Ollama FAQ](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)):
- Windows: quit Ollama from the taskbar, open Settings, search "environment variables", choose "Edit environment variables for your account", add the variables, then start Ollama again.
- Linux (the install script runs Ollama as a systemd service): run `sudo systemctl edit ollama.service` and add, under `[Service]`:
```
[Service]
Environment="OLLAMA_CONTEXT_LENGTH=8192"
Environment="OLLAMA_KV_CACHE_TYPE=q8_0"
```
  then:
```
sudo systemctl daemon-reload
sudo systemctl restart ollama
```

### LM Studio

**Install**: download it from [lmstudio.ai/download](https://lmstudio.ai/download) ([LM Studio system requirements](https://lmstudio.ai/docs/app/system-requirements)).
- Windows: x64 needs a CPU with AVX2; 16 GB+ RAM and 4 GB+ dedicated VRAM recommended.
- Windows also runs on ARM (Snapdragon X Elite); Linux runs on x64 and ARM64.
- Linux: distributed as an AppImage; Ubuntu 20.04 or newer, though LM Studio says versions newer than 22 are "not well tested".

**First run**: open LM Studio, use the Discover tab (Ctrl+2) to search for a model (for example "qwen"), and download a GGUF build. Choose a 4-bit option or higher if your machine can run it ([LM Studio: Download an LLM](https://lmstudio.ai/docs/app/basics/download-model)).

**GPU offload and context from the CLI**:
```
lms load <model_key> --gpu max --context-length 8192
```
- `--gpu` takes `0`-`1` (fraction offloaded), `off`, or `max`; if omitted, LM Studio picks automatically
- `--context-length` sets the context window in tokens
- `--ttl` unloads an idle model after N seconds
([LM Studio CLI: lms load](https://lmstudio.ai/docs/cli/local-models/load))

**Confirm GPU use**:
- `lms load --estimate-only <model_key>` prints the estimated GPU memory before loading ([LM Studio CLI: lms load](https://lmstudio.ai/docs/cli/local-models/load)).
- `lms runtime ls` lists installed runtimes and `lms runtime select` switches the active one ([LM Studio: lms runtime](https://lmstudio.ai/docs/cli/runtime/runtime)).
- Run `nvidia-smi` during a chat to see VRAM use climb.

### llama.cpp

Releases as of 12/26/26 ([llama.cpp releases](https://github.com/ggml-org/llama.cpp/releases)):
- Latest stable: v1.2.0, published 12/16/26. Its release page holds only notes; the binaries are on its matching build tag, [b13368](https://github.com/ggml-org/llama.cpp/releases/tag/b13368).
- `b#####` tags are rolling builds, marked as prereleases, published many times a day.

**Windows: prebuilt binaries**: from the b13368 build (or a newer `b#####` tag), download both into the same folder and extract:
- `llama-b13368-bin-win-cuda-13.5-x64.zip` plus `cudart-llama-bin-win-cuda-13.5-x64.zip` (driver 580+), or
- `llama-b13368-bin-win-cuda-12.4-x64.zip` plus `cudart-llama-bin-win-cuda-12.4-x64.zip` for older drivers.

Other Windows options from llama.cpp's own docs ([README](https://github.com/ggml-org/llama.cpp/blob/master/README.md); [install docs](https://github.com/ggml-org/llama.cpp/blob/master/docs/install.md)):
- `winget install llama.cpp`
- `irm https://llama.app/install.ps1 | iex`; this script enables CUDA only if it finds the CUDA Toolkit installed, otherwise it tells you to install it.

**Linux one-line install** ([llama.cpp README](https://github.com/ggml-org/llama.cpp/blob/master/README.md)). The script looks for CUDA first, then other backends, and falls back to CPU ([script](https://llama.app/install.sh)), so check that your GPU is used:
```
curl -LsSf https://llama.app/install.sh | sh
```

**Linux**: prebuilt `llama-b13368-bin-ubuntu-cuda-12.8-x64.tar.gz` and `-cuda-13.5-x64` builds are on the same release page. To build from source with CUDA, first install build tools and the CUDA Toolkit from NVIDIA's network repo ([CUDA install guide for Linux](https://docs.nvidia.com/cuda/cuda-installation-guide-linux/index.html)):
```
sudo apt install -y git cmake build-essential libssl-dev
wget https://developer.download.nvidia.com/compute/cuda/repos/ubuntu2404/x86_64/cuda-keyring_1.1-1_all.deb
sudo dpkg -i cuda-keyring_1.1-1_all.deb
sudo apt update
sudo apt install -y cuda-toolkit
export PATH=/usr/local/cuda/bin:$PATH
```
Then build ([llama.cpp build docs](https://github.com/ggml-org/llama.cpp/blob/master/docs/build.md)):
```
git clone https://github.com/ggml-org/llama.cpp
cd llama.cpp
cmake -B build -DGGML_CUDA=ON
cmake --build build --config Release -j
```
- By default this builds for the GPU in the machine; add `-DGGML_NATIVE=OFF` for a build covering all CUDA GPUs, or `-DCMAKE_CUDA_ARCHITECTURES="86;89"` style values to pick architectures (same build docs).

**Run the server**. Windows PowerShell, from the folder you extracted:
```
.\llama-server.exe -hf ggml-org/gemma-3-1b-it-GGUF -ngl 99 -c 8192 -fa auto
```
Linux, from the `llama.cpp` source folder:
```
./build/bin/llama-server -hf ggml-org/gemma-3-1b-it-GGUF -ngl 99 -c 8192 -fa auto
```
([llama.cpp server docs](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md))
- `-hf` downloads a GGUF from a Hugging Face repo (default quant Q4_K_M)
- `-ngl` (`--gpu-layers`) sets how many layers go to VRAM: a number, `auto` (default), or `all`
- `-c` sets the context size in tokens (default `0`, which takes the model's own value)
- `-fa` (`--flash-attn`) takes `on`, `off`, or `auto` (default `auto`)
- The Jinja chat-template engine is on by default, so `--jinja` is not needed
- The server listens on `http://127.0.0.1:9931` by default (not 8080); open that URL for the built-in chat app

**Confirm GPU use**: the startup log lists the CUDA device and how many layers were offloaded; `nvidia-smi` during a request shows GPU memory and utilization climb.

### vLLM (Linux, bigger GPUs)

Current release as of 12/26/26: v0.36.0, published 12/25/26 ([vLLM releases](https://github.com/vllm-project/vllm/releases)).
- Its PyPI wheels and default Docker image use CUDA 13.2; it adds Qwen4 MoE support with DGX Spark presets ([v0.36.0 release notes](https://github.com/vllm-project/vllm/releases/tag/v0.36.0)).
- v0.32.0 was the last release with CUDA 12.9 wheels; later releases need a driver that supports CUDA 13 ([vLLM GPU installation docs](https://docs.vllm.ai/en/latest/getting_started/installation/gpu/)).

**Requirements** ([vLLM GPU installation docs](https://docs.vllm.ai/en/latest/getting_started/installation/gpu/)):
- Linux, Python 3.11 to 3.14
- GPU with compute capability 7.5 or higher (for example T4, RTX 20-series and newer, A100, L4, H100, B200)
- No native Windows support; use WSL2

**Install** (same docs and release notes). If you do not have `uv` yet, install it first ([uv installation docs](https://docs.astral.sh/uv/getting-started/installation/)):
```
curl -LsSf https://astral.sh/uv/install.sh | sh
```
Then open a new shell and run:
```
uv venv --python 3.12 --seed --managed-python
source .venv/bin/activate
uv pip install vllm --torch-backend=auto
vllm download-kernels
```
- Or plain pip: `pip install vllm` (the v0.36.0 PyPI wheel targets CUDA 13.2), then `vllm download-kernels`.
- `vllm download-kernels` fetches precompiled FlashInfer kernels; without them vLLM compiles kernels at startup, which can add several minutes, especially on Blackwell.

**Serve a model**:
```
vllm serve Qwen/Qwen2.5-1.5B-Instruct
```
This starts an OpenAI-compatible API server at `http://localhost:8000` ([vLLM quickstart](https://docs.vllm.ai/en/latest/getting_started/quickstart/)).

### Strata

A free, open-source (MIT, 66,748 stars as of 12/20/26) desktop engine and terminal app, built for running large open-weight models (including bigger MoE models) on consumer hardware. Supports Windows, Linux and Mac. ([Strata README](https://github.com/Niko1221/Strata))
- Desktop app: download the installer for your OS from the [latest release](https://github.com/Niko1221/Strata/releases/latest); it auto-selects a build for your graphics card.
- Terminal app:
  - macOS and Linux: `curl -fsSL --connect-timeout 15 --max-time 120 https://github.com/Niko1221/Strata/releases/latest/download/install.sh -o install.sh && sh install.sh`.
  - Windows (PowerShell): `irm -TimeoutSec 120 https://github.com/Niko1221/Strata/releases/latest/download/install.ps1 | iex` (open a new terminal afterward).

Jaevis Buildlog's own hands-on test loaded a 125B-parameter Qwen model (58.4GB quantized) on an RTX 5070 12GB plus 32GB system RAM, after LM Studio had refused to load it at a memory-safety check: direct chat answers repeated themselves and rambled even after retrying settings 9 times, but a 10-item table task (13s) matched the source on all 10 items, and in a from-scratch tower-defense build, Qwen on Strata (with Codex fixing bugs) finished in 49m34s (about 103,000 output tokens) versus Codex alone at 17m58s (about 56,000 output tokens); both passed all 8 waves, but Codex's result was judged the more game-like. [Jaevis Buildlog's 10/11/26 short](https://www.youtube.com/watch?v=IfBKqm0MqEM) (Jaevis Buildlog, 10/11/26) and [10/20/26 benchmark short](https://www.youtube.com/watch?v=XuJc6tp4nu0) (Jaevis Buildlog, 10/20/26).

### tandem.cpp

A free, open-source (MIT, 286 stars as of 12/20/26) fork of llama.cpp that caches the most-used experts of a mixture-of-experts model on the GPU while system RAM and CPU handle the rest, so a model much larger than VRAM (and larger than RAM too) still runs. Release [v0.7.3](https://github.com/ewhacc/tandem.cpp/releases/tag/v0.7.3) (12/18/26) has prebuilt Windows zips; on Linux, build from source. ([tandem.cpp README](https://github.com/ewhacc/tandem.cpp))
- Linux: full feature set, including the fast SSD-overflow read path for models bigger than RAM.
- Windows: builds and runs with MSVC 2022 and CUDA 13 (one laptop tested by the maintainer), but the SSD-overflow path is Linux only so far; on Windows, overflow beyond RAM falls back to the slower OS page cache.
- macOS: not supported.
- Windows download: from the [v0.7.3 release](https://github.com/ewhacc/tandem.cpp/releases/tag/v0.7.3), get `tandem-v0.7.3-win-cuda-13-x64.zip` plus `cudart-tandem-v0.7.3-win-cuda-13-x64.zip`; `cuda-12` versions of both are there for older drivers.
- Also builds for AMD GPUs via ROCm/HIP (`-DGGML_HIP=ON`), tested on one RX 7900 XTX, with less tuning than the CUDA build.
- Get the source first (both systems): `git clone https://github.com/ewhacc/tandem.cpp`, then `cd tandem.cpp`.
- Build (CUDA), Linux: `cmake -B build -DGGML_CUDA=ON -DCMAKE_BUILD_TYPE=Release` then `cmake --build build -j --target llama-server tandem-server`.
- Build (CUDA), Windows: from a Visual Studio 2022 developer command prompt, `cmake -B build -G Ninja -DGGML_CUDA=ON -DCMAKE_BUILD_TYPE=Release` then `cmake --build build -j --target llama-server tandem-server` (the binary lands in `build\bin`).

Per the project's own README benchmark table, on a DeepSeek-V4.1-Flash IQ2_XS pack (139GiB of experts, too large to fit in 64GB of RAM alone) tandem.cpp decoded at 13.3 tok/s on an RTX 5070 Ti 16GB with 64GB system RAM (measured on release v0.5.1, 11/27/26); its v0.7.0 release (12/14/26) was also 8% faster than Strata on Qwen4-35B-A3B once the model fits in RAM, and far faster once it does not (2.4x to 4.3x on one tested card). [tandem.cpp README](https://github.com/ewhacc/tandem.cpp). An earlier community report (Reddit, before this official benchmark was published) cited a similar 1.9x to 2.9x speedup over plain llama.cpp on the same DeepSeek model, on an RTX 5070 Ti and an RTX 5090. [Jaevis Buildlog's 11/16/26 short](https://www.youtube.com/watch?v=Am8j2RniDCs) (Jaevis Buildlog, 11/16/26).

### Basalt (NVIDIA Blackwell only)

A free, open-source (MIT, 8,831 stars as of 12/20/26) local inference engine built specifically for NVIDIA's Blackwell architecture, speaking both the OpenAI and Anthropic APIs. ([Basalt README](https://github.com/jesdga95/basalt), [basaltllm.com](https://basaltllm.com))
- Requires an NVIDIA Blackwell GPU (compute capability 12.0): Linux x86-64 (AVX2) or Windows 10 1903+/Windows 11 x64, or the integrated Blackwell of a DGX Spark or RTX Spark (Arm64). No macOS, and no older NVIDIA generations.
- Needs an R580-branch or newer NVIDIA driver and the CUDA 13 toolkit (or cuBLAS), loaded at run time.
- Building from source needs CMake 3.30+ with Ninja and GCC 13+ on Linux, or Visual Studio 2022+ with its C++ workload on Windows.
- Installing a prebuilt release (both OSes, per the project's own [install guide](https://github.com/jesdga95/basalt/blob/main/docs/install.md)): open the [latest release](https://github.com/jesdga95/basalt/releases/latest), expand Assets, and download the archive named `windows-x64` or `linux-x64` for your system; extract it, install [uv](https://docs.astral.sh/uv/getting-started/installation/), then run `uv sync` in the extracted folder.
  - Download a `.basalt` model pack first, for example `uv tool run --from huggingface-hub hf download jesdga/Qwen4-35B-A3B-Basalt Qwen4-35B-A3B-NVFP4.basalt --local-dir models`, then create `basalt_config.json` next to `pyproject.toml` naming that model (per Basalt's own [install guide](https://github.com/jesdga95/basalt/blob/main/docs/install.md)).
  - Windows (PowerShell): check the install with `.\bin\basalt.exe doctor`, then start serving with `.\bin\basalt.exe serve --config basalt_config.json`.
  - Linux: check the install with `./bin/basalt doctor`, then start serving with `./bin/basalt serve --config basalt_config.json`.

Latest release on 12/26/26: v0.11.0 (12/23/26). It writes about 40% faster on Mistral 5 Nano on one card, and two cards can now split every layer of Mistral 5 Nano and Qwen4 ([v0.11.0 release notes](https://github.com/jesdga95/basalt/releases/tag/v0.11.0)).

Per Basalt's own v0.4.0 release notes (11/14/26), its first dense model, Qwen3.8-27B (an NVFP4 quantization-aware checkpoint), reaches on one RTX 5090 at 400W: prompt reads of 12,735 tok/s at 4K tokens, decode of 90 tok/s plain, 262 tok/s with speculative drafting in conversation, and 776 tok/s on structured output, with 262,144 tokens of context; Basalt's own precision testing measured 92.82% top-1 token match against the unquantized BF16 model (mean KL-divergence 0.0262). [Basalt v0.4.0 release notes](https://github.com/jesdga95/basalt/releases/tag/v0.4.0), [precision doc](https://github.com/jesdga95/basalt/blob/v0.4.0/docs/precision/qwen38-27b.md). Also covered in [Jaevis Buildlog's 11/16/26 short](https://www.youtube.com/watch?v=Am8j2RniDCs) (Jaevis Buildlog, 11/16/26).

### TokenWing

A free, open-source (MIT, 121 stars as of 12/20/26) engine, built on llama.cpp, that streams the routed experts of an MoE model from SSD so models far larger than your memory run at a usable speed; it is the engine inside the [Run My AI](https://runmyai.org) desktop app. ([TokenWing README](https://github.com/runmyai/tokenwing))
- Windows and Linux. macOS on Apple Silicon is "coming soon" per the maintainer, not yet available.
- NVIDIA and AMD GPUs, or CPU-only (16GB RAM runs their bundled models CPU-only); Intel GPU support is on the roadmap.
- Install (Windows and Linux use the same steps): download the zip for your OS and GPU from the [latest release](https://github.com/runmyai/tokenwing/releases/latest), or install the [Run My AI](https://runmyai.org/download.html) app, which sets it up for you; there is no separate command for either OS beyond picking the matching zip.

Jaevis Buildlog's own hands-on tests on an RTX 5070 12GB plus 32GB RAM found task-dependent numbers: Qwen3.8-Flash-Next (listed in-app as 126B parameters, 65K context, 4-bit) generated at 18.7 to 25 tok/s in a first test ([Jaevis Buildlog's 11/23/26 video](https://www.youtube.com/watch?v=QdugXwhl8k8), Jaevis Buildlog, 11/23/26), with SSD read throughput spiking to 2 to 4 GB/s during prompt prefill and VRAM near-full at about 11 of 12GB, then averaged 24.3 tok/s in a second test, against 62.1 tok/s for the smaller Flint 40B model on the same rig ([Jaevis Buildlog's 11/25/26 video](https://www.youtube.com/watch?v=id4LiTyxFCs), Jaevis Buildlog, 11/25/26).

### Optional: WSL2 and Docker on Windows

**WSL2 with CUDA** ([CUDA on WSL user guide](https://docs.nvidia.com/cuda/wsl-user-guide/index.html)):
- Install only the Windows NVIDIA driver; NVIDIA says not to install any Linux display driver inside WSL.
- Then, in PowerShell opened with "Run as administrator" ([Microsoft: Install WSL](https://learn.microsoft.com/en-us/windows/wsl/install)), and restart Windows after the install:
```
wsl.exe --install
wsl.exe --update
```
- If you need the CUDA Toolkit inside WSL, install the `cuda-toolkit` package from NVIDIA's repo for your distro (the older WSL-Ubuntu repo is deprecated and stops at CUDA 13.3).

**Docker with the NVIDIA Container Toolkit** (Ubuntu, also inside WSL2 Ubuntu) ([NVIDIA Container Toolkit install guide](https://docs.nvidia.com/datacenter/cloud-native/container-toolkit/latest/install-guide.html)):
- Install Docker Engine first, following Docker's Ubuntu guide (it lists Ubuntu 24.04 as supported) ([Docker: Install Docker Engine on Ubuntu](https://docs.docker.com/engine/install/ubuntu/)).
- Then add the toolkit and point Docker at it:
```
sudo apt-get update && sudo apt-get install -y --no-install-recommends ca-certificates curl gnupg2
curl -fsSL https://nvidia.github.io/libnvidia-container/gpgkey | sudo gpg --dearmor -o /usr/share/keyrings/nvidia-container-toolkit-keyring.gpg \
  && curl -s -L https://nvidia.github.io/libnvidia-container/stable/deb/nvidia-container-toolkit.list | \
    sed 's#deb https://#deb [signed-by=/usr/share/keyrings/nvidia-container-toolkit-keyring.gpg] https://#g' | \
    sudo tee /etc/apt/sources.list.d/nvidia-container-toolkit.list
sudo apt-get update
sudo apt-get install -y nvidia-container-toolkit
sudo nvidia-ctk runtime configure --runtime=docker
sudo systemctl restart docker
```
- NVIDIA's guide pins an exact version (1.20.3-1 on 12/17/26); the unpinned install above takes the newest.

Run llama.cpp's server container with GPU access, adapted from the [llama.cpp server docs](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md) (replace `/path/to/models` and `model.gguf` with your folder and file):
```
docker run -p 8080:8080 -v /path/to/models:/models --gpus all ghcr.io/ggml-org/llama.cpp:server-cuda -m /models/model.gguf -c 8192 --host 0.0.0.0 --port 8080 --n-gpu-layers 99
```

## 4. NVIDIA DGX Spark / GB10

What it is ([NVIDIA DGX Spark product page](https://www.nvidia.com/en-us/products/workstations/dgx-spark/)):
- Compact desktop AI system built on the GB10 Grace Blackwell Superchip
- Up to a 20-core Grace CPU and up to 1 petaFLOP of FP4 AI performance
- 128 GB of coherent unified memory (a 64 GB configuration is sold only through OEM partners)
- NVIDIA's figures: fine-tune up to 70B parameters, inference up to 200B on one 128 GB unit (up to 100B on 64 GB); up to four units can be linked over ConnectX networking
  - NVIDIA's 12/1/26 blog says the NVIDIA Sync app now clusters up to eight ([NVIDIA blog](https://blogs.nvidia.com/blog/local-ai-openshell-rtx-spark-gtc-dc/)); the product page still says four
- Ships with DGX OS, NVIDIA's Ubuntu-based Linux distribution
- GB10 is compute capability 12.1 and is on Ollama's supported list ([Ollama GPU docs](https://github.com/ollama/ollama/blob/main/docs/gpu.mdx))

NVIDIA publishes step-by-step playbooks at [build.nvidia.com/spark](https://build.nvidia.com/spark), including:
- "Open WebUI and Ollama" ([playbook](https://build.nvidia.com/spark/open-webui))
- "Serve LLMs with vLLM on One Device" ([playbook](https://build.nvidia.com/spark/vllm))
- "Serve LLMs with LM Studio" ([playbook](https://build.nvidia.com/spark/lm-studio))
- "Serve Models with llama.cpp" ([playbook](https://build.nvidia.com/spark/llama-cpp))
- "Set Up CLI Coding Agents with Local Inference": Claude Code, Codex or OpenCode on a local model, with Ollama ([playbook](https://build.nvidia.com/spark/cli-coding-agent))

**llama.cpp on GB10: build it yourself for `sm_121`.** NVIDIA's llama.cpp playbook builds from source for GB10's architecture ([NVIDIA dgx-spark-playbooks: llama.cpp README](https://github.com/NVIDIA/dgx-spark-playbooks/blob/main/nvidia/llama-cpp/README.md)):
```
sudo apt update
sudo apt install -y git clang cmake libcurl4-openssl-dev libssl-dev
git clone https://github.com/ggml-org/llama.cpp ~/llama.cpp
cd ~/llama.cpp
cmake -B build -DGGML_NATIVE=ON -DGGML_CUDA=ON -DGGML_CURL=ON -DGGML_RPC=ON -DCMAKE_CUDA_ARCHITECTURES=121a-real
cmake --build build --config Release --target llama-server -j
```
- The build takes about 5-10 minutes; `llama-server` lands in `build/bin/`.
- If CMake reports "CUDA not found", run `export PATH=/usr/local/cuda/bin:$PATH` and re-run from a clean build directory (same playbook).

**Caveat from an open llama.cpp issue (filed 12/14/26)** ([ggml-org/llama.cpp#34651](https://github.com/ggml-org/llama.cpp/issues/34651)):
- A build whose `CMAKE_CUDA_ARCHITECTURES` stops at `1200`/`120a` (no `1210`) silently JIT-compiles Hopper `compute_90` PTX for every CUDA kernel on each GB10 process start.
- That disables the GB10-specific code paths with no clear error.
- The reporter confirmed it three ways:
  - `llama-server -lv 4` logged compiled archs without `1210`
  - `cuobjdump` showed no `sm_121` code
  - `CUDA_DISABLE_PTX_JIT=1` made the run abort
- On a 35B-A3B Q4_K_M model they saw a 113 s cold warmup and about 29-31 tok/s decode, which they describe as well below expected native `sm_121` speed.
- Takeaway: on GB10, set `CMAKE_CUDA_ARCHITECTURES` to include GB10 (`121a-real` as in the playbook, or `121` per its troubleshooting table), and check the compiled archs with `llama-server -lv 4`.

```mermaid
flowchart TD
  A["Build llama.cpp for GB10<br/>(-DCMAKE_CUDA_ARCHITECTURES=121a-real)"] --> B["Check: llama-server -lv 4"]
  B --> C{"Compiled archs<br/>include 1210?"}
  C -->|"Yes"| D["Native sm_121 path,<br/>normal speed"]
  C -->|"No, stops at 1200/120a"| E["Silently JIT-compiles<br/>compute_90 PTX<br/>(well below expected speed)"]
  E --> F["Rebuild with an arch list<br/>that includes GB10<br/>(121a-real or 121)"]
```

## 5. Settings that matter

- **GPU offload / layers**: how many layers live in VRAM vs. system RAM.
  - llama.cpp: `-ngl` (default `auto`) ([llama.cpp server docs](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md))
  - LM Studio: `--gpu` fraction, `max`, or `off` ([LM Studio CLI](https://lmstudio.ai/docs/cli/local-models/load))
  - Ollama: automatic; check the result in the `ollama ps` `PROCESSOR` column
- **Context length vs. VRAM**: longer context means a bigger KV cache. Ollama's VRAM-based defaults (4K under 24 GiB, 32K from 24 up to 48 GiB, 256K at 48 GiB or more) are a reasonable guide ([Ollama context-length docs](https://github.com/ollama/ollama/blob/main/docs/context-length.mdx)).
- **Flash attention**: reduces memory use as context grows.
  - Ollama: `OLLAMA_FLASH_ATTENTION` (automatic when supported) ([Ollama FAQ](https://github.com/ollama/ollama/blob/main/docs/faq.mdx))
  - llama.cpp: `-fa` (default `auto`)
  - LM Studio: the `flashAttention` load setting ([LM Studio SDK: load config](https://github.com/lmstudio-ai/docs/blob/main/1_python/_7_api-reference/llm-load-model-config.md))
- **KV cache quantization**: trades a little precision for a smaller KV cache, so longer context fits.
  - Ollama: `OLLAMA_KV_CACHE_TYPE` (`f16`/`q8_0`/`q4_0`)
  - llama.cpp: `-ctk`/`--cache-type-k` and `-ctv`/`--cache-type-v` (for example `q8_0`; default `f16`)
- **Multiple GPUs**: llama.cpp's `-sm`/`--split-mode` takes `none` (one GPU), `layer` (default), `row`, or `tensor` (experimental) ([llama.cpp server docs](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)).

## 6. Troubleshooting

- **Model falls back to CPU / shows 0% GPU**:
  - Check that `nvidia-smi` sees the card at all.
  - Ollama: look at the `ollama ps` `PROCESSOR` column.
  - LM Studio: `lms runtime ls` to see the installed runtimes, `lms runtime select` to switch.
  - llama.cpp: check the startup log for a CUDA device, not just CPU; make sure you downloaded a `cuda` build and its `cudart` package.
- **Out of memory**:
  - Use a smaller quant (for example Q8 to Q4).
  - Reduce context (`-c`, `--context-length`, `OLLAMA_CONTEXT_LENGTH`).
  - Reduce GPU offload (`-ngl`, `--gpu 0.5`).
  - Quantize the KV cache (`OLLAMA_KV_CACHE_TYPE=q8_0`, or llama.cpp `-ctk q8_0 -ctv q8_0`).
- **Slow generation on a supported GPU**:
  - Confirm the model is fully offloaded (`-ngl all`, `--gpu max`, `100% GPU` in `ollama ps`).
  - Confirm flash attention is on (`-fa on`, `OLLAMA_FLASH_ATTENTION=1`).
  - vLLM: run `vllm download-kernels` after every install or upgrade.
- **Driver too old**:
  - CUDA 13.x builds (vLLM v0.36.0, llama.cpp `cuda-13.5` zips) need driver 580+; Ollama on Windows needs 551.61+ ([CUDA Toolkit release notes](https://docs.nvidia.com/cuda/cuda-toolkit-release-notes/index.html); [Ollama Windows docs](https://github.com/ollama/ollama/blob/main/docs/windows.mdx)).
  - Check your driver version in `nvidia-smi`; on an older driver use llama.cpp's `cuda-12.4` Windows zip or vLLM 0.32.0 (CUDA 12.9).
- **GB10 / DGX Spark silently slow**: see the `sm_121` caveat in section 4; check compiled archs with `llama-server -lv 4`, or rebuild with `121a-real`.

## 7. Which hardware should I buy?

Checked 12/18/26. Prices move weekly (2026's memory shortage alone pushed most 128 GB systems up 50 to 100%), so re-check every price before you buy.

- **[NVIDIA DGX Spark](https://www.nvidia.com/en-us/products/workstations/dgx-spark/) and its OEM twins (same GB10 chip, 128 GB, 273 GB/s)**
  - NVIDIA Founders Edition 128 GB/4 TB: about $6,950 (was $3,999 at launch).
  - OEM boxes with the same silicon: [Lenovo ThinkStation PGX](https://www.bhphotovideo.com/c/product/1927563-REG/lenovo_30kl0002us_thinkstation_pgx_small_form.html) from about $5,859 (cheapest reported); [ASUS Ascent GX10](https://www.spheron.network/blog/dgx-spark-alternatives-dell-asus-hp-lenovo-gb10-compared-2026/) $5,999 (1 TB); Dell Pro Precision with GB10 about $8,103; HP ZGX Nano G1n $7,699; MSI EdgeXpert $7,999.
  - A 64 GB tier exists too, but only from OEM partners (no NVIDIA-branded 64 GB unit), at about $4,999 ([The Register](https://www.theregister.com/systems/2026/10/02/nvidia-debuts-4999-dgx-spark-with-half-the-ram-and-storage-amid-memory-crunch/5300622)).
  - Fast prefill (up to 1 PFLOP FP4), but decode is bandwidth-limited: [gpt-oss-120b about 50 to 59 tok/s, dense Llama 3.1 70B only about 4.4 to 6 tok/s at 4-bit](https://github.com/ggml-org/llama.cpp/discussions/16578). Versus an AMD Strix Halo mini PC, about 5x faster prefill and 2 to 4x faster batched serving with vLLM ([compute-market](https://www.compute-market.com/blog/strix-halo-mini-pc-local-ai-2026)).
  - Buy it for CUDA development, fine-tuning, or prototyping code that will later run on NVIDIA servers; skip it if you mostly chat with large dense models.
- **[NVIDIA RTX PRO 6000 Blackwell](https://www.nvidia.com/en-us/products/workstations/professional-desktop-gpus/rtx-pro-6000/) workstation build (96 GB)**
  - 1,792 GB/s, 24,064 CUDA cores; launched at $8,565, [street price about $15,000 to $16,399 on 12/13/26](https://www.thundercompute.com/blog/nvidia-rtx-pro-6000-pricing) before the rest of the PC.
  - [gpt-oss-120b about 182 tok/s, Llama 70B about 28 tok/s](https://www.hardware-corner.net/gpu-ranking-local-llm/); runs gpt-oss-120b fully in VRAM. Best single-GPU option if speed and on-desk fine-tuning matter most.
- **NVIDIA RTX 5090 desktop build (32 GB, 1,792 GB/s)**: fastest option for models that fit in 32 GB (up to about 30B dense or 30B-class MoE). Larger models spill to system RAM; [gpt-oss-120b results range from 25 to 112 tok/s](https://www.hardware-corner.net/rtx-5090-llm-benchmarks/) depending on offload settings.
- **NVIDIA laptops (24 GB VRAM ceiling)**
  - [RTX 5090 laptop GPU](https://llmconfigurator.com/en/gpu/rtx-5090-laptop): about 157 tok/s on a 7B Q4 model (about half the desktop card); decode drops 40 to 50% on battery in one review; 70B-class models need heavy offload. Battery life in one gaming-laptop test (Razer Blade 16): almost 8 hours light use, 5.5 hours at full brightness ([Notebookcheck](https://www.notebookcheck.net/Razer-Blade-16-2025-review-Gaming-laptop-now-with-GeForce-RTX-5090-Laptop-and-an-even-slimmer-case.988251.0.html)).
  - [RTX PRO 5000 Blackwell laptop GPU](https://www.notebookcheck.net/Nvidia-RTX-PRO-5000-Blackwell-Generation-Laptop-Benchmarks-and-Specs.996483.0.html) (24 GB ECC, 896 GB/s): in the Lenovo ThinkPad P16 Gen 3, HP ZBook Fury G1i, Dell Pro Max 16 Plus; Dell configs from $4,190. Battery in the ThinkPad P16 Gen 3: about 7 hours in PCMark 10 office testing ([StorageReview](https://www.storagereview.com/review/lenovo-thinkpad-p16-gen-3-review-rtx-pro-5000-power-in-a-true-workstation-laptop)).
  - [NVIDIA N1X "RTX Spark" laptops](https://www.tomshardware.com/laptops/nvidia-rtx-spark-devices-are-now-officially-on-sale-secure-the-surface-laptop-ultra-or-other-rtx-spark-laptops-here-starting-at-usd2-599-where-to-buy-pricing-and-availability-revealed-on-several-models) (GB10-class Arm chip, Windows on Arm): on sale since 10/16/26 from $2,599 (e.g. Surface Laptop Ultra); no independent LLM benchmarks yet. Battery on the Surface Laptop Ultra: about 7 h 23 min video in one review ([TechRadar](https://www.techradar.com/computing/windows-laptops/microsoft-surface-laptop-ultra)) to about 17 hours in a video-loop test (community test, Trusted Reviews); Microsoft claims 12 hours of web use.
- **NVIDIA RTX Spark compact desktops** (up to 128 GB unified memory): systems from ASUS, Dell and MSI are on sale, with Acer, GIGABYTE, HP and Microsoft to follow ([NVIDIA blog, 11/18/26](https://blogs.nvidia.com/blog/rtx-spark-desktop-local-ai-available-now/)).
- **[NVIDIA DGX Station](https://www.tomshardware.com/desktops/nvidias-gb300-powered-dgx-station-desktop-tower-listed-for-nearly-usd100-000-online-enterprise-ai-powerhouse-now-available-to-buy-for-mere-mortals-with-lots-of-cash) (GB300 Grace Blackwell Ultra, 748 GB coherent memory)**: no NVIDIA list price; OEM builds (Supermicro, ASUS, Bizon, HP ZGX Fury G1n, Dell) run about $99,000 to $160,000. For teams, not individuals.
- **Budget guide**: about $6,000 to $7,000 for CUDA-required work gets a DGX Spark or an OEM GB10 box; the RTX PRO 6000 workstation is the fastest single machine that still fits under a desk; agentic coding with long prompts favors DGX Spark's fast prefill, with a cloud model kept for the hardest turns.

## 📚 Sources

Every public page this section cites, opened and checked:

1. <https://devblogs.microsoft.com/directx/gpus-in-the-task-manager/>
2. <https://ollama.com/library/llama3.1>
3. <https://ollama.com/library/qwen3>
4. <https://ollama.com/library/gpt-oss>
5. <https://github.com/ollama/ollama/blob/main/docs/context-length.mdx>
6. <https://lmstudio.ai/docs/app/basics/download-model>
7. <https://ollama.com/library/llama3.1/tags>
8. <https://www.nvidia.com/en-us/products/workstations/dgx-spark/>
9. <https://www.nvidia.com/en-us/software/nvidia-app/>
10. <https://www.nvidia.com/drivers/>
11. <https://github.com/ollama/ollama/blob/main/docs/windows.mdx>
12. <https://docs.nvidia.com/cuda/cuda-toolkit-release-notes/index.html>
13. <https://ubuntu.com/server/docs/how-to/graphics/install-nvidia-drivers/>
14. <https://github.com/vllm-project/vllm/releases/tag/v0.36.0>
15. <https://github.com/ollama/ollama/blob/main/docs/linux.mdx>
16. <https://lmstudio.ai/docs/cli/runtime/runtime>
17. <https://github.com/ggml-org/llama.cpp/releases>
18. <https://github.com/ggml-org/llama.cpp/blob/master/docs/build.md>
19. <https://github.com/ollama/ollama/releases>
20. <https://ollama.com/download/windows>
21. <https://github.com/ollama/ollama/blob/main/docs/faq.mdx>
22. <https://lmstudio.ai/download>
23. <https://lmstudio.ai/docs/app/system-requirements>
24. <https://lmstudio.ai/docs/cli/local-models/load>
25. <https://github.com/ggml-org/llama.cpp/releases/tag/b13368>
26. <https://github.com/ggml-org/llama.cpp/blob/master/README.md>
27. <https://github.com/ggml-org/llama.cpp/blob/master/docs/install.md>
28. <https://llama.app/install.sh>
29. <https://docs.nvidia.com/cuda/cuda-installation-guide-linux/index.html>
30. <https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md>
31. <https://github.com/vllm-project/vllm/releases>
32. <https://docs.vllm.ai/en/latest/getting_started/installation/gpu/>
33. <https://docs.astral.sh/uv/getting-started/installation/>
34. <https://docs.vllm.ai/en/latest/getting_started/quickstart/>
35. <https://github.com/Niko1221/Strata>
36. <https://github.com/Niko1221/Strata/releases/latest>
37. <https://www.youtube.com/watch?v=IfBKqm0MqEM>
38. <https://www.youtube.com/watch?v=XuJc6tp4nu0>
39. <https://github.com/ewhacc/tandem.cpp/releases/tag/v0.7.3>
40. <https://github.com/ewhacc/tandem.cpp>
41. <https://www.youtube.com/watch?v=Am8j2RniDCs>
42. <https://github.com/jesdga95/basalt>
43. <https://basaltllm.com>
44. <https://github.com/jesdga95/basalt/blob/main/docs/install.md>
45. <https://github.com/jesdga95/basalt/releases/latest>
46. <https://github.com/jesdga95/basalt/releases/tag/v0.11.0>
47. <https://github.com/jesdga95/basalt/releases/tag/v0.4.0>
48. <https://github.com/jesdga95/basalt/blob/v0.4.0/docs/precision/qwen38-27b.md>
49. <https://runmyai.org>
50. <https://github.com/runmyai/tokenwing>
51. <https://github.com/runmyai/tokenwing/releases/latest>
52. <https://runmyai.org/download.html>
53. <https://www.youtube.com/watch?v=QdugXwhl8k8>
54. <https://www.youtube.com/watch?v=id4LiTyxFCs>
55. <https://docs.nvidia.com/cuda/wsl-user-guide/index.html>
56. <https://learn.microsoft.com/en-us/windows/wsl/install>
57. <https://docs.nvidia.com/datacenter/cloud-native/container-toolkit/latest/install-guide.html>
58. <https://docs.docker.com/engine/install/ubuntu/>
59. <https://blogs.nvidia.com/blog/local-ai-openshell-rtx-spark-gtc-dc/>
60. <https://github.com/ollama/ollama/blob/main/docs/gpu.mdx>
61. <https://build.nvidia.com/spark>
62. <https://build.nvidia.com/spark/open-webui>
63. <https://build.nvidia.com/spark/vllm>
64. <https://build.nvidia.com/spark/lm-studio>
65. <https://build.nvidia.com/spark/llama-cpp>
66. <https://build.nvidia.com/spark/cli-coding-agent>
67. <https://github.com/NVIDIA/dgx-spark-playbooks/blob/main/nvidia/llama-cpp/README.md>
68. <https://github.com/ggml-org/llama.cpp/issues/34651>
69. <https://github.com/lmstudio-ai/docs/blob/main/1_python/_7_api-reference/llm-load-model-config.md>
70. <https://www.bhphotovideo.com/c/product/1927563-REG/lenovo_30kl0002us_thinkstation_pgx_small_form.html>
71. <https://www.spheron.network/blog/dgx-spark-alternatives-dell-asus-hp-lenovo-gb10-compared-2026/>
72. <https://www.theregister.com/systems/2026/10/02/nvidia-debuts-4999-dgx-spark-with-half-the-ram-and-storage-amid-memory-crunch/5300622>
73. <https://github.com/ggml-org/llama.cpp/discussions/16578>
74. <https://www.compute-market.com/blog/strix-halo-mini-pc-local-ai-2026>
75. <https://www.nvidia.com/en-us/products/workstations/professional-desktop-gpus/rtx-pro-6000/>
76. <https://www.thundercompute.com/blog/nvidia-rtx-pro-6000-pricing>
77. <https://www.hardware-corner.net/gpu-ranking-local-llm/>
78. <https://www.hardware-corner.net/rtx-5090-llm-benchmarks/>
79. <https://llmconfigurator.com/en/gpu/rtx-5090-laptop>
80. <https://www.notebookcheck.net/Razer-Blade-16-2025-review-Gaming-laptop-now-with-GeForce-RTX-5090-Laptop-and-an-even-slimmer-case.988251.0.html>
81. <https://www.notebookcheck.net/Nvidia-RTX-PRO-5000-Blackwell-Generation-Laptop-Benchmarks-and-Specs.996483.0.html>
82. <https://www.storagereview.com/review/lenovo-thinkpad-p16-gen-3-review-rtx-pro-5000-power-in-a-true-workstation-laptop>
83. <https://www.tomshardware.com/laptops/nvidia-rtx-spark-devices-are-now-officially-on-sale-secure-the-surface-laptop-ultra-or-other-rtx-spark-laptops-here-starting-at-usd2-599-where-to-buy-pricing-and-availability-revealed-on-several-models>
84. <https://www.techradar.com/computing/windows-laptops/microsoft-surface-laptop-ultra>
85. <https://blogs.nvidia.com/blog/rtx-spark-desktop-local-ai-available-now/>
86. <https://www.tomshardware.com/desktops/nvidias-gb300-powered-dgx-station-desktop-tower-listed-for-nearly-usd100-000-online-enterprise-ai-powerhouse-now-available-to-buy-for-mere-mortals-with-lots-of-cash>

---

[🏠 Home](../README.md) · [◀ Run a model on your own machine](10-run-locally.md) · [Run models on AMD (Radeon, Ryzen AI) ▶](12-local-amd.md)

<sub>Last updated 12/26/26. Public sources only.</sub>
