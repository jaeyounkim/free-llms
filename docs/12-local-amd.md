[🏠 Home](../README.md) · [◀ Run models on an NVIDIA GPU (Windows, Linux, DGX Spark)](11-local-nvidia.md) · [Run models on a Mac (Apple silicon) ▶](13-local-mac.md)

# 🟥 Run models on AMD (Radeon, Ryzen AI)

Covers Radeon desktop GPUs, Ryzen AI Max+ (Strix Halo) mini PCs and laptops with unified memory, and Ryzen AI 300 laptops. Windows 11 and Linux (Ubuntu 24.04). Current as of 12/29/26.

> 🧭 Part of [run models on your own computer](10-run-locally.md). Same section: [NVIDIA](11-local-nvidia.md) · [AMD](12-local-amd.md) · [Mac](13-local-mac.md) · [connect your tools](14-local-tools.md) · [Qwen4 speed: AMD vs NVIDIA minis](15-qwen4-on-pcs.md)

- macOS: the AMD driver and ROCm steps on this page are for Windows and Linux only. On a Mac, use the [Mac page](13-local-mac.md).
- License note: the engines named here (llama.cpp, Ollama, Lemonade Server, vLLM, ROCm) are open source.
  - Exceptions: the LM Studio desktop app is free to download but ships under its own [app terms](https://lmstudio.ai/app-terms), and the Adrenalin graphics driver is vendor software.

> 📑 **On this page:** [1. Identify your hardware and memory](#1-identify-your-hardware-and-memory) · [2. Windows 11 setup](#2-windows-11-setup) · [3. Linux (Ubuntu 24.04): install ROCm](#3-linux-ubuntu-2404-install-rocm) · [4. Engines on Linux](#4-engines-on-linux) · [5. Ryzen AI Max+ (Strix Halo, gfx1151) specifics](#5-ryzen-ai-max-strix-halo-gfx1151-specifics) · [6. Settings that matter and troubleshooting](#6-settings-that-matter-and-troubleshooting) · [7. Which hardware should I buy?](#7-which-hardware-should-i-buy)

## 1. Identify your hardware and memory

![Bar chart comparing GPU and APU memory (RX 7900 XTX, RX 9070, Ryzen AI Max+ 395) against rough model sizes that fit at 4-bit quantization](../images/p12_amd_memory.png)

Step 1: find out what GPU you have and how much memory it can use.

- Radeon discrete GPU (RX 7000 / RX 9000 series): VRAM is fixed, soldered on the card.
  - RX 7900 XTX: 24 GB GDDR6, up to 960 GB/s bandwidth. [AMD product page](https://www.amd.com/en/products/graphics/desktops/radeon/7000-series/amd-radeon-rx-7900xtx.html)
  - RX 9070: 16 GB GDDR6, up to 640 GB/s bandwidth, 256-bit interface. [AMD product page](https://www.amd.com/en/products/graphics/desktops/radeon/9000-series/amd-radeon-rx-9070.html)
- Ryzen AI Max+ 395 ("Strix Halo"): no separate VRAM chip. It shares system LPDDR5x memory with the CPU.
  - Official spec: 256-bit LPDDR5x, up to 128 GB max memory, LPDDR5x-8000, integrated Radeon 8060S (40 graphics cores). [AMD product page](https://www.amd.com/en/products/processors/laptop/ryzen/ai-300-series/amd-ryzen-ai-max-plus-395.html)
  - How much of that memory the GPU can use depends on a firmware/driver setting (Windows: section 2, step 5) or a Linux kernel limit (section 5).
- Ryzen AI 300 series laptops (non-Max+, e.g. Ryzen AI 9 HX 375): smaller integrated Radeon graphics (Radeon 890M/880M/860M/840M), same shared-memory model.

Step 2: check what your system reports right now (Linux).

- VRAM and memory use, with the vendor's `amd-smi` tool:
  ```
  amd-smi static --vram
  amd-smi monitor --vram-usage
  amd-smi process
  ```
  - `amd-smi process` lists each GPU process with its GTT (shared memory) and VRAM use. [ROCm amd-smi docs](https://rocm.docs.amd.com/projects/amdsmi/en/latest/how-to/amdsmi-cli-tool.html)
- Confirm ROCm sees the device at all: `rocminfo` (see section 3).
- On Strix Halo, the ROCm RDNA3.5 optimization page explains the memory split:
  - There is no separate VRAM pool; memory is mapped through GART/GTT.
  - GTT is the pool that apps such as PyTorch and other AI/compute workloads use.
  - By default the GTT limit is about 50 percent of total system RAM. [ROCm RDNA3.5 system optimization](https://rocm.docs.amd.com/en/latest/reference/system-optimization/rdna3-5.html)

Step 3: rough sizing guide.

- Quantization reduces the precision of model weights, which shrinks the model; llama.cpp's quantize docs note it may cost some accuracy, measured by perplexity or KL divergence. [llama.cpp quantize README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/quantize/README.md)
- Rule-of-thumb arithmetic (not an official table):
  - 8-bit weights: about 1 byte per parameter; 4-bit: about half a byte, plus extra for context (KV cache).
  - A 7-8B model at 4-bit needs roughly 5-6 GB free, so an 8 GB+ card is comfortable.
  - A 70B model at 4-bit needs roughly 40 GB+, so it needs multiple GPUs or a large unified-memory machine such as a 128 GB Strix Halo box.
- Ollama picks a default context length from available VRAM, and a longer context needs more memory on top of the weights: [Ollama context length docs](https://docs.ollama.com/context-length)
  - Below 24 GiB VRAM: 4k context.
  - 24-48 GiB: 32k context.
  - 48 GiB or more: 256k context.

![Bar chart of Ollama's default context length (4k, 32k, 256k) by available VRAM tier](../images/p12_amd_context.png)

## 2. Windows 11 setup

### Step 1: install the AMD graphics driver

1. Download AMD Software: Adrenalin Edition for your GPU from the AMD drivers and support page. [AMD drivers and support](https://www.amd.com/en/support/download/drivers.html)
2. Run the downloaded file, click Yes to unpack, let the installer check compatibility, then choose Accept & Express Install (or Custom Install). [AMD install instructions (updated 2/9/26)](https://www.amd.com/en/resources/support-articles/faqs/RSX2-INSTALL.html)
   - Supported on Windows 11 version 21H2 and later, and Windows 10 64-bit version 1809 and later.
3. Reboot when prompted.

Shortcut (Windows; AMD's page gives no Linux or macOS version): AMD's Adrenalin "AI Bundle" option installs Ollama, LM Studio, ComfyUI and PyTorch in one click. [AMD AI Bundle blog (updated 9/11/26)](https://www.amd.com/en/blogs/2026/amd-software-adrenalin-edition-ai-bundle-ai-made-si.html)
- Needs a Radeon RX 7700 series card or newer, or a Ryzen AI 300, AI 400 or AI Max processor.
- Open AMD Software: Adrenalin Edition and select "AI Bundle" during install or update. If you use it, you can skip the LM Studio and Ollama installs below.

### Step 2: LM Studio

1. Download LM Studio from lmstudio.ai and install it normally. Latest release as of 12/29/26: 0.4.32 (12/19/26). [LM Studio changelog](https://lmstudio.ai/changelog/lmstudio), [0.4.32 notes](https://lmstudio.ai/changelog/lmstudio/lmstudio-v0.4.32)
2. Windows requirements: [LM Studio system requirements](https://lmstudio.ai/docs/app/system-requirements)
   - x64 CPU with AVX2 (required), or ARM (Snapdragon X Elite).
   - 16 GB+ RAM recommended; at least 4 GB dedicated VRAM recommended.
3. Engines ("runtimes"): LM Studio ships its llama.cpp engine in Vulkan and ROCm variants.
   - Vulkan llama.cpp engine: named in the 0.3.32 notes (11/19/25). [LM Studio 0.3.32](https://lmstudio.ai/blog/lmstudio-v0.3.32)
   - ROCm runtime: 0.4.27 (10/29/26) added Radeon 8065S detection for ROCm runtime compatibility. [LM Studio changelog](https://lmstudio.ai/changelog/lmstudio)
   - Since 0.4.29 (11/25/26) you can override the engine and version per model in Load settings.
   - Manage runtimes in the app with Ctrl+Shift+R, or from the CLI with `lms runtime ls`, `lms runtime get`, `lms runtime select`, `lms runtime remove`, `lms runtime update`. [LM Studio runtime CLI docs](https://lmstudio.ai/docs/cli/runtime/runtime)
4. When you load a model, set GPU offload to put layers on the GPU.
5. A model to try on big-memory hardware: Qwen4 35B A3B. AMD says a quantized version runs on one 32 GB Radeon AI PRO R9700 or a Ryzen AI Max+, using LM Studio's llama.cpp runtime. [AMD Qwen4 blog (12/4/26)](https://www.amd.com/en/blogs/2026/run-qwen4-35b-a3b-on-amd-ryzen-ai-max-agentic-and-pcs-radeon-gpus.html)
   - AMD's early tests: up to 79 tok/s on a Ryzen AI Max processor on Windows. On Ubuntu (per AMD's footnotes): 92 tok/s on Ryzen AI Max+ PRO 395, 191 tok/s on the R9700. These used a different engine (hrx-loom 0.3.0), so do not expect the same speed in LM Studio. More on the [Qwen4 speed page](15-qwen4-on-pcs.md).

### Step 3: Ollama on Windows

1. Install: run `irm https://ollama.com/install.ps1 | iex` in PowerShell, or download OllamaSetup.exe from ollama.com. [Ollama README](https://raw.githubusercontent.com/ollama/ollama/main/README.md)
   - Latest stable as of 12/29/26: v0.40.26 (12/24/26). [Ollama releases](https://github.com/ollama/ollama/releases)
2. On Windows, Ollama requires an AMD ROCm v7 / HIP7-capable driver stack, and its Windows ROCm list is shorter than its Linux list: [Ollama GPU docs](https://docs.ollama.com/gpu)
   - Radeon RX: 7900 XTX, 7900 XT, 7900 GRE, 7800 XT, 7700 XT, 7600 XT, 7600.
   - Radeon PRO: W7900, W7800, W7700, W7600, W7500.
   - RX 9000 series and Ryzen AI Max+ 395 appear only in the Linux ROCm table.
3. The same doc says additional GPU support on Windows and Linux comes through Vulkan, enabled by default, and most Windows GPU drivers include Vulkan. This is the route for Radeon GPUs missing from the Windows ROCm list.

### Step 4: Lemonade Server (open source)

1. Lemonade is a local AI server for chat, coding, speech and image models on your own GPU and NPU. [Lemonade GitHub README](https://github.com/lemonade-sdk/lemonade)
2. Latest stable release as of 12/29/26: v2026.52.0 (12/23/26); `candidate-*` tags are prereleases. [Lemonade releases](https://github.com/lemonade-sdk/lemonade/releases)
3. Install on Windows with the [Lemonade MSI installer](https://github.com/lemonade-sdk/lemonade/releases/latest/download/lemonade.msi). Linux, macOS, Docker and source installs are also documented.
4. Backends for llama.cpp models (Windows and Linux):
   - `vulkan`: x86_64 CPU, AMD integrated GPU, AMD discrete GPU.
   - `rocm`: AMD GPUs supported by ROCm.
   - `npu`: XDNA2 NPU, for supported models.
5. It serves an OpenAI-compatible API at `http://localhost:13305/v1`, so any OpenAI client library can point at it; Anthropic- and Ollama-compatible APIs are also offered.
6. Linux only (the [Lemonade README](https://github.com/lemonade-sdk/lemonade) lists its vLLM backend for Linux, not Windows or macOS): if you upgrade with vLLM on ROCm installed, since v2026.52.0 the default is the stable channel, and the next vLLM install or model load downloads it (about 10 GB). To keep your old bundle, run `lemonade config set rocm_channel=nightly`. [Lemonade v2026.52.0 notes](https://github.com/lemonade-sdk/lemonade/releases/tag/v2026.52.0)

### Step 5: Ryzen AI Max+ on Windows: Variable Graphics Memory

- Source: [AMD VGM / VRAM / AI model sizes FAQ, 7/29/25](https://www.amd.com/en/blogs/2025/faqs-amd-variable-graphics-memory-vram-ai-model-sizes-quantization-mcp-more.html) (older page, kept for the setting itself).
- Variable Graphics Memory (VGM) is a BIOS-level feature of Ryzen AI 300 series and later that turns part of system RAM into dedicated graphics memory.
- To set it: right-click the desktop, open AMD Software: Adrenalin Edition, then Performance > Tuning, and pick Variable Graphics Memory from the drop-down. A restart is required.
- Example from the same page:
  - A 128 GB system defaults to 512 MB dedicated graphics memory.
  - With VGM at 96 GB, the iGPU can address up to 112 GB of graphics memory in total.
- The page's recommended settings: Default for casual users, Medium for gamers, High for power users, Custom (75%) for AI enthusiasts.
- VGM memory is no longer available to the CPU as system RAM.

## 3. Linux (Ubuntu 24.04): install ROCm

Current ROCm version as of 12/29/26 is 10.2.0, released 11/18/26. [ROCm release history](https://rocm.docs.amd.com/en/latest/release/versions.html)

Before you start (discrete Radeon GPUs): enable "Above 4G Decoding" in BIOS, as the install guide warns. If ROCm 7.2.4 or older is installed, uninstall it first. [ROCm install guide](https://rocm.docs.amd.com/en/latest/install/rocm.html)

Option A, quick start: the guided interactive installer.
```
curl -fsSLO https://stable.repo.amd.com/rocm/core/linux-installers/rocm-installer-10.2.0-6.run && bash rocm-installer-10.2.0-6.run
```

Option B, amdgpu-install (Radeon and Ryzen only). Step 1: register the package repo.
```
sudo apt update
wget https://repo.radeon.com/amdgpu-install/31.70.1/ubuntu/noble/amdgpu-install_31.70.1.317001-1_all.deb
sudo apt install ./amdgpu-install_31.70.1.317001-1_all.deb
```
- The commands above are for Ubuntu 24.04 (`noble`). On Ubuntu 26.04 (`resolute`), use this package instead: [ROCm install guide](https://rocm.docs.amd.com/en/latest/install/rocm.html)
  ```
  sudo apt update
  wget https://repo.radeon.com/amdgpu-install/31.70.1/ubuntu/resolute/amdgpu-install_31.70.1.317001-1_all.deb
  sudo apt install ./amdgpu-install_31.70.1.317001-1_all.deb
  ```

Step 2: install ROCm.
- Radeon discrete GPU (installs ROCm, graphics and the amdgpu driver packages):
  ```
  sudo amdgpu-install --usecase=rocm,graphics --gfxversion=auto
  ```
- Ryzen APU, including Strix Halo (these use the inbox kernel driver included with Ubuntu, so skip the AMD GPU driver):
  ```
  sudo amdgpu-install --usecase=rocm --gfxversion=auto --no-dkms
  ```
- Reboot after installing.

Step 3 (Ryzen APUs only): kernel.
- The install guide says Ryzen APUs (gfx1150, gfx1151, gfx1152, gfx1153, gfx1103) need the OEM kernel 6.14 or newer on Ubuntu 24.04:
  ```
  sudo apt update && sudo apt install linux-oem-24.04d
  ```
  Reboot after installing it.
- The compatibility matrix lists Ubuntu 24.04.5 with the HWE 7.0 kernel for both Radeon GPUs and Ryzen APUs; check yours with `uname -r`.

Step 4: let your user access the GPU without root.
```
sudo usermod -a -G render,video $LOGNAME
```
Reboot to apply. [ROCm install guide](https://rocm.docs.amd.com/en/latest/install/rocm.html)

Step 5: verify the install.
```
rocminfo
amd-smi version
```
- `rocminfo` lists the AMD GPUs ROCm detects.
- `amd-smi version` confirms the AMD SMI tool is installed. [ROCm install guide](https://rocm.docs.amd.com/en/latest/install/rocm.html)

### Supported gfx targets

Per the official ROCm compatibility matrix as of 12/17/26 (examples, not the full list): [ROCm compatibility matrix](https://rocm.docs.amd.com/en/latest/compatibility/compatibility-matrix.html)

| Hardware | gfx target |
|---|---|
| RX 7900 XTX / XT / GRE, PRO W7900/W7800 (RDNA3) | gfx1100 |
| RX 7800 XT / 7700 XT / 7700, PRO W7700 | gfx1101 |
| RX 7600 | gfx1102 |
| RX 9070 / 9070 XT / 9070 GRE, AI PRO R9700 (RDNA4) | gfx1201 |
| RX 9060 XT / 9060 / 9050 (RDNA4) | gfx1200 |
| Ryzen AI Max+ 395 / PRO 395, Ryzen AI Max 390/385, Max PRO 385/380 (Strix Halo, RDNA 3.5) | gfx1151 |
| Ryzen AI 9 HX 370/375, Ryzen AI 9 365 (Radeon 890M/880M) | gfx1150 |
| Instinct MI300X/MI300A/MI325X | gfx942 |

Supported Ubuntu versions in the matrix:
- Radeon GPUs: 26.04.1, 24.04.5 (HWE 7.0 kernel), 22.04.5 (HWE 6.8 kernel).
- Ryzen APUs: 26.04.1, 24.04.5 (HWE 7.0 kernel), with the inbox kernel driver.

### HSA_OVERRIDE_GFX_VERSION

- Not listed on the ROCm environment variables reference as of 12/17/26. [ROCm environment variables reference](https://rocm.docs.amd.com/en/latest/reference/environment-variables/index.html)
- Downstream projects document it as a workaround for GPUs ROCm does not officially support, by pointing ROCm at a similar supported target:
  - llama.cpp build docs: "If your GPU is not officially supported you can use the environment variable `HSA_OVERRIDE_GFX_VERSION` set to a similar GPU, for example 10.3.0 on RDNA2 ... or 11.0.0 on RDNA3." They also note it is not supported on Windows. [llama.cpp build docs](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/docs/build.md)
  - Ollama's GPU docs (Linux): e.g. `HSA_OVERRIDE_GFX_VERSION="10.3.0"`; for multiple GPUs with different gfx versions, `HSA_OVERRIDE_GFX_VERSION_0=10.3.0` and `HSA_OVERRIDE_GFX_VERSION_1=11.0.0`. [Ollama GPU docs](https://docs.ollama.com/gpu)
- Use it only if your exact card is missing from the matrix; supported cards do not need it.

## 4. Engines on Linux

```mermaid
flowchart TD
    A["Your GPU in the ROCm compatibility matrix? (section 3)"] -->|"Yes"| B["Use ROCm: Ollama, llama.cpp HIP build, or vLLM ROCm"]
    A -->|"No"| C["Use Vulkan instead: llama.cpp Vulkan build, or Ollama with Vulkan enabled by default"]
    B -->|"Slow or unstable"| C
    C -->|"Card close to a supported one"| D["Try HSA_OVERRIDE_GFX_VERSION (section 3), not supported on Windows"]
```

### Ollama (ROCm)

1. Install:
   ```
   curl -fsSL https://ollama.com/install.sh | sh
   ```
   [Ollama README](https://raw.githubusercontent.com/ollama/ollama/main/README.md)
2. Ollama's docs say it requires the AMD ROCm v7 driver on Linux, installed or upgraded with the `amdgpu-install` utility (section 3). [Ollama GPU docs](https://docs.ollama.com/gpu)
3. The Linux ROCm list is longer than the Windows one:
   - Radeon RX 9000 series (9070 XT through 9060), RX 7000 series, several RX 6000 cards.
   - Radeon AI PRO R9700 and R9600D.
   - Ryzen AI Max+ 395, Max 390, Max 385, and Ryzen AI 9 HX 475/470/375/370, AI 9 465/365.
   - Instinct MI100 through MI350X.
4. Other AMD GPUs can use the Vulkan backend, enabled by default; on Linux you may need to install Vulkan driver packages first. Set `OLLAMA_VULKAN=0` to turn Vulkan GPUs off if they cause problems.

### LM Studio on Linux

- LM Studio for Linux comes as an AppImage (x64 and ARM64). Download it from lmstudio.ai.
- It needs Ubuntu 20.04 or newer. LM Studio says versions newer than 22 are not well tested, which includes the 24.04 used on this page. [LM Studio system requirements](https://lmstudio.ai/docs/app/system-requirements)

### llama.cpp: easiest install (no building)

- Windows (PowerShell): `winget install llama.cpp`
- Linux with Homebrew: `brew install llama.cpp`
- Source for both: [llama.cpp install docs](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/docs/install.md). These docs do not say which AMD backend each package uses. For a specific ROCm or Vulkan build, use the prebuilt binaries or build steps below.
- Then download a model and start the server (same command on Windows and Linux). This example is a large download ([18.2 GB for the 4-bit file](https://huggingface.co/ggml-org/GLM-4.7-Flash-GGUF/tree/main)):
  ```
  llama-server -hf ggml-org/GLM-4.7-Flash-GGUF
  ```
  [llama.cpp server docs](https://github.com/ggml-org/llama.cpp/tree/master/tools/server)

### llama.cpp: get the source

```
sudo apt-get install -y git cmake build-essential
git clone https://github.com/ggml-org/llama.cpp
cd llama.cpp
```

### llama.cpp (HIP / ROCm build)

```
HIPCXX="$(hipconfig -l)/clang" HIP_PATH="$(hipconfig -R)" \
  cmake -S . -B build -DGGML_HIP=ON -DGPU_TARGETS=gfx1100 -DCMAKE_BUILD_TYPE=Release \
  && cmake --build build --config Release -- -j 16
```
- `GPU_TARGETS` is optional; without it, the build covers all GPUs in the current system.
- Replace `gfx1100` with your card's target from the table in section 3 (e.g. `gfx1151` for Strix Halo). [llama.cpp build docs](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/docs/build.md)

### llama.cpp (Vulkan build)

```
sudo apt-get install libvulkan-dev glslc spirv-headers python3
cmake -B build -DGGML_VULKAN=ON -DCMAKE_BUILD_TYPE=Release
cmake --build build
```
Test it:
```
./build/bin/llama-cli -m "PATH_TO_MODEL" -p "Hi you how are you" -ngl 99
```
- `-ngl 99` should offload all layers to the GPU for most models.
- The Vulkan build compiles Shaderc from source, so it needs CMake 3.22.1 or newer and Python 3. [llama.cpp build docs](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/docs/build.md)

### Prebuilt llama.cpp binaries

- Latest stable release as of 12/29/26: v1.2.0 (12/16/26). Its release notes point to nightly build b13368 for binaries. [llama.cpp latest release](https://github.com/ggml-org/llama.cpp/releases/latest), [all releases](https://github.com/ggml-org/llama.cpp/releases)
- The `bNNNNN` tags (b13435 on 12/17/26) are rolling prereleases, built many times a day.
- Each build ships AMD binaries for Linux and Windows, for example b13368:
  - `llama-b13368-bin-ubuntu-rocm-10.0-x64.tar.gz`
  - `llama-b13368-bin-ubuntu-vulkan-x64.tar.gz`
  - `llama-b13368-bin-win-rocm-10.0-x64.zip`
  - `llama-b13368-bin-win-vulkan-x64.zip`

### llama-server flags

Key flags for `llama-server`: [llama.cpp server docs](https://github.com/ggml-org/llama.cpp/tree/master/tools/server)

| Flag | What it does |
|---|---|
| `-ngl`, `--gpu-layers` | max layers to store in VRAM: a number, `auto`, or `all` (default `auto`) |
| `-c`, `--ctx-size` | prompt context size (default 0 = taken from the model) |
| `-fa`, `--flash-attn [on\|off\|auto]` | Flash Attention use, default `auto` |
| `--jinja` / `--no-jinja` | jinja chat template engine, enabled by default |
| `-hf`, `--hf-repo <user>/<model>[:quant]` | download and run from a Hugging Face repo, e.g. `-hf ggml-org/GLM-4.7-Flash-GGUF:Q4_K_M` |

### Lemonade Server on Ubuntu 24.04

```
sudo add-apt-repository ppa:lemonade-team/stable
sudo apt install lemonade-server
```
- A snap is also offered: `sudo snap install lemonade-server`.
- The web UI is then at `http://localhost:13305`. [Lemonade Ubuntu install](https://github.com/lemonade-sdk/lemonade/blob/main/docs/guide/install/ubuntu.md)

### vLLM on ROCm

1. Supported GPUs, quoted from the docs: "MI200s (gfx90a), MI300 (gfx942), MI350 (gfx950), Radeon RX 7900 series (gfx1100/1101), Radeon RX 9000 series (gfx1200/1201), Ryzen AI MAX / AI 300 Series (gfx1151/1150)". [vLLM ROCm install docs](https://docs.vllm.ai/en/latest/getting_started/installation/gpu/?device=rocm)
   - ROCm 6.3 or above; MI350 needs ROCm 7.0+; Ryzen AI MAX / AI 300 needs ROCm 7.0.2+.
2. Official Docker image: `vllm/vllm-openai-rocm` on Docker Hub.
   - `:latest` is the stable release built on ROCm 10.1; `:nightly` is the preview build.
   - `latest-rocm72` / `nightly-rocm72` are earlier ROCm 7.2 builds, no longer updated.
   - The older `rocm/vllm` and `rocm/vllm-dev` images are deprecated in favor of this one.
   - Pulling the ROCm 10.1 images needs Docker 23 or newer.
3. Example run:
   ```
   docker run --rm \
     --group-add=video \
     --cap-add=SYS_PTRACE \
     --security-opt seccomp=unconfined \
     --device /dev/kfd \
     --device /dev/dri \
     -v ~/.cache/huggingface:/root/.cache/huggingface \
     --env "HF_TOKEN=$HF_TOKEN" \
     -p 8000:8000 \
     --ipc=host \
     vllm/vllm-openai-rocm:latest \
     --model Qwen/Qwen3-0.6B
   ```
   [vLLM ROCm install docs](https://docs.vllm.ai/en/latest/getting_started/installation/gpu/?device=rocm)

## 5. Ryzen AI Max+ (Strix Halo, gfx1151) specifics

Goal: let the GPU use most of a 128 GB unified-memory system for a large local model. Source for steps 1 and 2: [ROCm RDNA3.5 system optimization](https://rocm.docs.amd.com/en/latest/reference/system-optimization/rdna3-5.html)

```mermaid
flowchart TD
    A["Step 1: BIOS, keep the fixed VRAM reservation small (example: 0.5 GB)"] --> B["Step 2: raise the Linux TTM/GTT limit with amd-ttm --set"]
    B --> C["Step 3: build llama.cpp with -DGPU_TARGETS=gfx1151, or use the Vulkan build"]
    C --> D["Step 4: Ollama auto-detects gfx1151; apply step 2 alongside it too"]
```

Step 1: BIOS/UEFI, keep the fixed VRAM reservation small.
- The ROCm docs recommend a small dedicated VRAM reservation in BIOS (example: 0.5 GB) and a larger shared (TTM/GTT) limit instead (step 2).
- Firmware menus use different names for this setting: VRAM, Carve-out, GART, Dedicated GPU memory, or Firmware-reserved GPU memory.
- Reason given: memory is physically shared, so a firmware reservation gives little benefit for most workloads while permanently reducing system memory.

Step 2: Linux, raise the shared GPU memory (TTM page) limit.
- The limit is the kernel TTM page limit at `/sys/module/ttm/parameters/pages_limit`, in pages, not GB.
- The vendor helper `amd-ttm` sets it in GB:
  ```
  sudo apt install pipx
  pipx ensurepath      # then open a new terminal
  pipx install amd-debug-tools
  amd-ttm              # show the current limit
  amd-ttm --set 100    # e.g. 100 GB
  ```
  - It writes `/etc/modprobe.d/ttm.conf`; reboot for the change to take effect. `amd-ttm --clear` removes it.
- The older `amdgpu.gttsize` module parameter is marked "deprecated and will be removed in the future" in the Linux kernel docs; use the TTM limit instead. [Linux kernel amdgpu module parameters](https://docs.kernel.org/gpu/amdgpu/module-parameters.html)

Step 3: llama.cpp on Strix Halo.
- Build the HIP backend with `-DGPU_TARGETS=gfx1151` (section 4), or use the Vulkan build.
- llama.cpp's HIP docs: on Linux, `GGML_CUDA_ENABLE_UNIFIED_MEMORY=1` lets the CPU and integrated GPU share main memory; it hurts performance on discrete GPUs but enables working with integrated GPUs. [llama.cpp build docs](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/docs/build.md)

Step 4: Ollama on Strix Halo.
- Ollama's Linux ROCm table lists Ryzen AI Max+ 395, Max 390 and Max 385, and its LLVM-target table maps Ryzen AI Max+ 395 to gfx1151. [Ollama GPU docs](https://docs.ollama.com/gpu)
- The doc has no Strix Halo memory tuning (no GTT/TTM sizing), so apply step 2 alongside Ollama.

## 6. Settings that matter and troubleshooting

- Is Ollama really using the GPU? Run `ollama ps` (Windows and Linux) and read the PROCESSOR column. CPU in that column means part or all of the model is in system memory. [Ollama FAQ](https://docs.ollama.com/faq)
- Set Ollama's context length (context = how much text the model can read at once; Ollama suggests at least 64000 tokens for agents and coding tools):
  - App: move the context length slider in the Ollama settings. [Ollama context length docs](https://docs.ollama.com/context-length)
  - Windows: quit Ollama from the taskbar, search Settings for "environment variables", open "Edit environment variables for your account", add `OLLAMA_CONTEXT_LENGTH` = `64000`, then start Ollama again. [Ollama FAQ](https://docs.ollama.com/faq)
  - Linux (systemd service): run `sudo systemctl edit ollama.service`, add the two lines below, save, then run `sudo systemctl daemon-reload` and `sudo systemctl restart ollama`. [Ollama FAQ](https://docs.ollama.com/faq)
    ```
    [Service]
    Environment="OLLAMA_CONTEXT_LENGTH=64000"
    ```
  - A longer context uses more memory. Lower it if the model spills to CPU.

- Falls back to CPU / "no GPU detected":
  - Check your card is in the compatibility matrix (section 3) or the engine's own list (Ollama's Windows list is shorter than its Linux list, sections 2 and 4).
  - Confirm your user is in the `render` and `video` groups (section 3, step 4) and that you rebooted afterwards.
  - Confirm ROCm sees the device: `rocminfo` should list your GPU.
- Out of memory (OOM) during load or generation:
  - Lower `-ngl` (fewer layers on GPU) or reduce context size with `-c`.
  - Use a smaller quantization (e.g. Q8 to Q4), per the sizing notes in section 1.
  - On Strix Halo, raise the TTM/GTT limit (section 5, step 2) if the model should fit in unified memory but the GPU-visible pool is too small.
- "Unsupported GPU" errors from ROCm-based tools:
  - If the card is missing from the matrix but close to a supported one, consider `HSA_OVERRIDE_GFX_VERSION` (section 3). It is a downstream workaround, not in the ROCm environment variable reference, and llama.cpp's docs say it is not supported on Windows.
  - Otherwise use a Vulkan backend: llama.cpp has a Vulkan build, and Ollama documents Vulkan as its additional AMD GPU path.
- Vulkan vs ROCm:
  - None of the docs opened for this guide state that one backend is always faster.
  - llama.cpp, LM Studio, Ollama and Lemonade Server all offer both, so if one is slow or unstable on your card, try the other.

## 7. Which hardware should I buy?

Checked 12/18/26. Prices move weekly (a 2026 memory shortage pushed most 128 GB systems up 50 to 100%), so re-check every price before you buy.

- **AMD Ryzen AI Max+ 395 ("Strix Halo") mini PCs**
  - 16 Zen 5 cores, Radeon 8060S iGPU (40 CUs), 50 TOPS NPU, up to 128 GB LPDDR5X-8000, 256 GB/s spec (about 215 GB/s measured) ([DataHardware, AMD AI Max 395 explained](https://datahardware.ai/blog/amd-ai-max-395-explained)).
  - 128 GB boxes (late 2026, launched at $1,499 to $1,999): [Framework Desktop](https://frame.work/desktop) $3,449, [GMKtec EVO-X2](https://www.gmktec.com/) $3,499.99, Minisforum MS-S1 Max $3,799, HP Z2 Mini G1a (business, ECC) also sold ([compute-market, Strix Halo mini PC local AI 2026](https://www.compute-market.com/blog/strix-halo-mini-pc-local-ai-2026)).
  - Successor: Ryzen AI Max+ PRO 495 ("Gorgon Halo") raises memory to 192 GB, mostly a capacity upgrade.
  - Performance: gpt-oss-120b about 31 to 34 tok/s, Qwen3-30B-A3B 72 to 75 tok/s, dense 70B about 5 tok/s ([compute-market](https://www.compute-market.com/blog/strix-halo-mini-pc-local-ai-2026)).
  - Buy it if you want an x86 Linux/Windows box with 128 GB unified memory and do not need CUDA. A 128 GB Mac Studio M5 Max costs about $1,600 more but has 2.4x the bandwidth (see [Mac](13-local-mac.md)).
- **AMD Ryzen AI Halo (AMD's own mini PC)**
  - Ryzen AI Max+ 395 model: 128 GB LPDDR5x, 256 GB/s, Radeon 8060S (40 CUs), 2 TB SSD, Windows 11 or Linux. [AMD spec page](https://www.amd.com/en/products/processors/desktops/ryzen/ryzen-ai-halo/ryzen-ai-max-plus-395.html)
  - Ryzen AI Max+ PRO 495 model: up to 192 GB unified memory, up to 160 GB as graphics memory, introduced 10/12/26. [AMD blog](https://www.amd.com/en/blogs/2026/meet-the-next-amd-ryzen-ai-halo.html)
  - AMD says the product is available for purchase and use in the United States. Price: not published on the AMD pages checked 12/26/26. [AMD product page](https://www.amd.com/en/products/processors/desktops/ryzen/ryzen-ai-halo.html)
- **AMD Strix Halo laptops (Windows or Linux, up to 128 to 192 GB)**
  - **HP ZBook Ultra G1a 14"** (Ryzen AI Max+ PRO 395, up to 128 GB, up to 96 GB to the GPU in BIOS (112 GB total GPU-addressable)): Phoronix's 12/3/26 Linux re-test calls it "aged incredibly well", webcam now works out of the box ([Phoronix](https://www.phoronix.com/review/hp-zbook-ultra-g1a-2026); [Wccftech review](https://wccftech.com/review/hp-zbook-ultra-g1a-ryzen-ai-max-395-laptop-review-top-strix-halo-vs-top-panther-lake/)). Price swings wildly: flagship listed at $18,706, Cyber Week $5,898.
  - **HP ZBook Ultra G3a 16"** (Ryzen AI Max+ PRO 495, up to 192 GB, 100 W sustained, up to 160 GB to the GPU): HP's launch estimates were $5,999 (128 GB) and $7,449 (192 GB/512 GB); HP has since sold a 192 GB/1 TB unit, list price $14,931, for $6,379 ([TechRadar deal](https://www.techradar.com/pro/i-have-just-spotted-the-first-gorgon-halo-laptop-deal-and-hps-zbook-ultra-g3a-with-192gb-of-memory-is-under-half-price-at-usd6-379); [TechRadar launch](https://www.techradar.com/pro/hp-debuts-usd7-449-ryzen-ai-max-pro-495-laptop-zbook-ultra-g3a-has-192gb-ram-512gb-ssd-and-can-handle-up-to-300b-parameters)). Only previews so far, no full reviews; a 14" G3a was announced 12/9/26 for HP.com in February 2027 ([Ubergizmo](https://www.ubergizmo.com/2026/12/hp-ai-workstations-zbook-ultra-g3a-14-z2-mini-g3a/)). Battery: 96 Wh, not independently tested yet; HP claims up to 16.5 hours.
  - **ASUS ROG Flow Z13** (13.4" tablet, up to 128 GB): about $2,700 to $3,300 for 128 GB, up to 96 GB to the GPU on Windows ([ASUS ROG guide](https://rog.asus.com/articles/guides/how-to-adjust-the-rog-flow-z13s-vram-allocation/)). Battery: 12 h 44 min in a video-playback test ([Notebookcheck](https://www.notebookcheck.net/Asus-ROG-Flow-Z13-GZ302EA-Convertible-Review-AMD-s-Strix-Halo-GPU-is-neck-and-neck-with-the-RTX-4070-Laptop.963266.0.html)), 10 h 14 min web browsing ([Laptop Mag](https://www.laptopmag.com/laptops/gaming-laptops-pcs/asus-rog-flow-z13-2025-review)).
  - Performance (Ryzen AI Max+ 395): gpt-oss-120b about 30 to 40 tok/s, Qwen3-30B-A3B about 72 to 75 tok/s, dense 70B about 5 to 7 tok/s ([Framework community](https://community.frame.work/t/amd-strix-halo-ryzen-ai-max-395-gpu-llm-performance-tests/72521), [HotHardware](https://hothardware.com/reviews/hp-zbook-ultra-g1a-128gb-review)). llama.cpp with Vulkan is the easy default (LM Studio uses it); neither backend is always faster, so test both on your prompts.
  - Pros: x86, Linux-friendly, largest laptop memory (192 GB on the G3a). Cons: about 40% of a MacBook Pro M5 Max's bandwidth, louder under sustained load.
- **Business/Ubuntu laptops**: a day-to-day AMD business laptop is picked for noise, portability and Ubuntu support, not for running big local models, so local LLMs belong on a workstation or one of the mini PCs/laptops above, not on these. Current-generation chips in these picks, all TSMC 4 nm with Zen 5/Zen 5c cores, RDNA 3.5 graphics and AMD PRO security ([AMD Ryzen AI PRO 400 series](https://www.amd.com/en/products/processors/laptop/ryzen-pro/ai-400-series/amd-ryzen-ai-9-hx-pro-470.html)): Ryzen AI 9 HX PRO 470 (12/24 cores, Radeon 890M 16 CUs, 55 TOPS NPU), Ryzen AI 7 PRO 450 (8/16 cores, Radeon 860M 8 CUs, 50 TOPS), Ryzen AI 5 PRO 440 (6/12 cores, Radeon 840M 4 CUs, 50 TOPS), and Ryzen AI Max+ PRO 395 (16/32 full Zen 5 cores, Radeon 8060S 40 CUs, 50 TOPS, up to 128 GB LPDDR5X-8000).
  - [Lenovo ThinkPad T14s Gen 7 AMD](https://www.lenovo.com/us/en/p/laptops/thinkpad/thinkpadt/thinkpad-t14s-gen-7-14-inch-amd/len101t0171): lightest ThinkPad in its class (1.19 kg), quietest measured, about 17.5 h Wi-Fi battery in Notebookcheck's test. Single fan, often off in light work: 28 dB(A) best-efficiency, 36 dB(A) Balanced, 41.6 dB(A) full load; up to 64 GB soldered memory ([Notebookcheck review](https://www.notebookcheck.net/Excellent-business-laptop-with-64-GB-RAM-Lenovo-ThinkPad-T14s-Gen-7-AMD-Review.1328170.0.html)). Starts at $1,544.40 ([Lenovo](https://www.lenovo.com/us/en/p/laptops/thinkpad/thinkpadt/thinkpad-t14s-gen-7-14-inch-amd/len101t0171)).
  - [HP ZBook Ultra G1a 14"](https://www.hp.com/): 16 full Zen 5 cores and a 40-CU GPU at 1.57 to 1.60 kg, Ubuntu certified; about 10.5 h Wi-Fi battery, loud under sustained load. Successor ZBook Ultra G3a 14" reaches HP.com in February 2027.
  - [Lenovo ThinkPad P14s Gen 7 AMD](https://www.lenovo.com/) with Ryzen AI 9 HX PRO 470: two fans, 75 Wh battery, Ubuntu and RHEL listed by Lenovo. Memory is SO-DIMM DDR5-5600, upgradeable (Lenovo's datasheet lists up to 48 GB), unlike the soldered memory on the other picks here ([Lenovo datasheet](https://www.lenovo.com/content/dam/lenovo/pcsd/global/en/products/workstations/product-collateral/mobile/p14s-gen-7-amd/ThinkPad_P14s_Gen_7_AMD%20Datasheet_Final.pdf)).
  - [HP EliteBook X G2a](https://www.hp.com/): lightest at about 1.11 kg with up to a Ryzen AI 9 HX PRO 470, up to 64 GB soldered LPDDR5X-8533; louder under load, no Ubuntu certification found yet ([HP](https://support.hp.com/us-en/document/ish_14285392-14285430-16)).
  - Current generation only: AMD Ryzen AI PRO 400 ("Gorgon Point") and Ryzen AI Max PRO; previous-generation models are left out of this pick list.

## 📚 Sources

Every public page this section cites, opened and checked:

1. <https://lmstudio.ai/app-terms>
2. <https://www.amd.com/en/products/graphics/desktops/radeon/7000-series/amd-radeon-rx-7900xtx.html>
3. <https://www.amd.com/en/products/graphics/desktops/radeon/9000-series/amd-radeon-rx-9070.html>
4. <https://www.amd.com/en/products/processors/laptop/ryzen/ai-300-series/amd-ryzen-ai-max-plus-395.html>
5. <https://rocm.docs.amd.com/projects/amdsmi/en/latest/how-to/amdsmi-cli-tool.html>
6. <https://rocm.docs.amd.com/en/latest/reference/system-optimization/rdna3-5.html>
7. <https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/quantize/README.md>
8. <https://docs.ollama.com/context-length>
9. <https://www.amd.com/en/support/download/drivers.html>
10. <https://www.amd.com/en/resources/support-articles/faqs/RSX2-INSTALL.html>
11. <https://www.amd.com/en/blogs/2026/amd-software-adrenalin-edition-ai-bundle-ai-made-si.html>
12. <https://lmstudio.ai/changelog/lmstudio>
13. <https://lmstudio.ai/changelog/lmstudio/lmstudio-v0.4.32>
14. <https://lmstudio.ai/docs/app/system-requirements>
15. <https://lmstudio.ai/blog/lmstudio-v0.3.32>
16. <https://lmstudio.ai/docs/cli/runtime/runtime>
17. <https://www.amd.com/en/blogs/2026/run-qwen4-35b-a3b-on-amd-ryzen-ai-max-agentic-and-pcs-radeon-gpus.html>
18. <https://raw.githubusercontent.com/ollama/ollama/main/README.md>
19. <https://github.com/ollama/ollama/releases>
20. <https://docs.ollama.com/gpu>
21. <https://github.com/lemonade-sdk/lemonade>
22. <https://github.com/lemonade-sdk/lemonade/releases>
23. <https://github.com/lemonade-sdk/lemonade/releases/latest/download/lemonade.msi>
24. <https://github.com/lemonade-sdk/lemonade/releases/tag/v2026.52.0>
25. <https://www.amd.com/en/blogs/2025/faqs-amd-variable-graphics-memory-vram-ai-model-sizes-quantization-mcp-more.html>
26. <https://rocm.docs.amd.com/en/latest/release/versions.html>
27. <https://rocm.docs.amd.com/en/latest/install/rocm.html>
28. <https://rocm.docs.amd.com/en/latest/compatibility/compatibility-matrix.html>
29. <https://rocm.docs.amd.com/en/latest/reference/environment-variables/index.html>
30. <https://raw.githubusercontent.com/ggml-org/llama.cpp/master/docs/build.md>
31. <https://raw.githubusercontent.com/ggml-org/llama.cpp/master/docs/install.md>
32. <https://huggingface.co/ggml-org/GLM-4.7-Flash-GGUF/tree/main>
33. <https://github.com/ggml-org/llama.cpp/tree/master/tools/server>
34. <https://github.com/ggml-org/llama.cpp/releases/latest>
35. <https://github.com/ggml-org/llama.cpp/releases>
36. <https://github.com/lemonade-sdk/lemonade/blob/main/docs/guide/install/ubuntu.md>
37. <https://docs.vllm.ai/en/latest/getting_started/installation/gpu/?device=rocm>
38. <https://docs.kernel.org/gpu/amdgpu/module-parameters.html>
39. <https://docs.ollama.com/faq>
40. <https://datahardware.ai/blog/amd-ai-max-395-explained>
41. <https://frame.work/desktop>
42. <https://www.gmktec.com/>
43. <https://www.compute-market.com/blog/strix-halo-mini-pc-local-ai-2026>
44. <https://www.amd.com/en/products/processors/desktops/ryzen/ryzen-ai-halo/ryzen-ai-max-plus-395.html>
45. <https://www.amd.com/en/blogs/2026/meet-the-next-amd-ryzen-ai-halo.html>
46. <https://www.amd.com/en/products/processors/desktops/ryzen/ryzen-ai-halo.html>
47. <https://www.phoronix.com/review/hp-zbook-ultra-g1a-2026>
48. <https://wccftech.com/review/hp-zbook-ultra-g1a-ryzen-ai-max-395-laptop-review-top-strix-halo-vs-top-panther-lake/>
49. <https://www.techradar.com/pro/i-have-just-spotted-the-first-gorgon-halo-laptop-deal-and-hps-zbook-ultra-g3a-with-192gb-of-memory-is-under-half-price-at-usd6-379>
50. <https://www.techradar.com/pro/hp-debuts-usd7-449-ryzen-ai-max-pro-495-laptop-zbook-ultra-g3a-has-192gb-ram-512gb-ssd-and-can-handle-up-to-300b-parameters>
51. <https://www.ubergizmo.com/2026/12/hp-ai-workstations-zbook-ultra-g3a-14-z2-mini-g3a/>
52. <https://rog.asus.com/articles/guides/how-to-adjust-the-rog-flow-z13s-vram-allocation/>
53. <https://www.notebookcheck.net/Asus-ROG-Flow-Z13-GZ302EA-Convertible-Review-AMD-s-Strix-Halo-GPU-is-neck-and-neck-with-the-RTX-4070-Laptop.963266.0.html>
54. <https://www.laptopmag.com/laptops/gaming-laptops-pcs/asus-rog-flow-z13-2025-review>
55. <https://community.frame.work/t/amd-strix-halo-ryzen-ai-max-395-gpu-llm-performance-tests/72521>
56. <https://hothardware.com/reviews/hp-zbook-ultra-g1a-128gb-review>
57. <https://www.amd.com/en/products/processors/laptop/ryzen-pro/ai-400-series/amd-ryzen-ai-9-hx-pro-470.html>
58. <https://www.lenovo.com/us/en/p/laptops/thinkpad/thinkpadt/thinkpad-t14s-gen-7-14-inch-amd/len101t0171>
59. <https://www.notebookcheck.net/Excellent-business-laptop-with-64-GB-RAM-Lenovo-ThinkPad-T14s-Gen-7-AMD-Review.1328170.0.html>
60. <https://www.hp.com/>
61. <https://www.lenovo.com/>
62. <https://www.lenovo.com/content/dam/lenovo/pcsd/global/en/products/workstations/product-collateral/mobile/p14s-gen-7-amd/ThinkPad_P14s_Gen_7_AMD%20Datasheet_Final.pdf>
63. <https://support.hp.com/us-en/document/ish_14285392-14285430-16>

---

[🏠 Home](../README.md) · [◀ Run models on an NVIDIA GPU (Windows, Linux, DGX Spark)](11-local-nvidia.md) · [Run models on a Mac (Apple silicon) ▶](13-local-mac.md)

<sub>Last updated 1/2/27. Public sources only.</sub>
