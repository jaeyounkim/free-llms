[🏠 Home](../README.md) · [◀ Use your local model from your tools](14-local-tools.md) · [Privacy: can I trust it with my data? ▶](16-privacy.md)

# 📊 Qwen4-35B-A3B on AMD and NVIDIA mini workstations

Running the Qwen4-35B-A3B model on the two 128GB mini workstations, an NVIDIA GB10 box (DGX Spark, RTX Spark and partner boxes such as the ASUS Ascent GX10) or an AMD Ryzen AI Max+ 395 mini PC, with public numbers and our own measurement. An RTX 5090 desktop card is listed for reference only; Mac numbers, memory tiers and setup steps are on the Mac page's [Qwen4-35B-A3B on a Mac](13-local-mac.md#8-qwen4-35b-a3b-on-a-mac) section.

> 🧭 Part of [run models on your own computer](10-run-locally.md). Same section: [NVIDIA](11-local-nvidia.md) · [AMD](12-local-amd.md) · [Mac](13-local-mac.md) · [connect your tools](14-local-tools.md) · [Qwen4 speed: AMD vs NVIDIA minis](15-qwen4-on-pcs.md)

Checked 12/27/26.

> ⚠️ **Not to be confused with Qwen4-Max.** This page covers the free, open-weight, locally-runnable Qwen4-35B-A3B. "Qwen4-Max" (also "Qwen4 Max") is a separate, closed-weight, paid, hosted Alibaba model with a similar name. Alibaba opened a 2-week preview of Qwen4-Max (11/11/26 to 11/25/26: 1M-token context, up to 393,216 output tokens, text/image/video input, tool calling, OpenAI- and Anthropic-compatible APIs) and released the flagship version on 11/16/26, scored by Artificial Analysis at an intelligence index of 39, at about $3.65/task. The preview model ID is now retired: it auto-routes to the standard `qwen4-max`, billed $1.50/$4.50 per 1M input/output tokens (international deployment), with the preview's limited-time discount no longer applying; Alibaba's current pricing page also lists a 1M-token free quota for the international deployment, valid for 90 days from Model Studio activation, model release, or application approval (whichever is later). Sources: [Alibaba Cloud's Qwen4-Max docs](https://www.alibabacloud.com/help/en/model-studio/qwen4-max), [AI/TLDR's preview summary](https://ai-tldr.dev/releases/qwen-qwen4-max-preview/) (preview dates and limits), [Artificial Analysis](https://artificialanalysis.ai/models/qwen4-max), covered in [Jaevis Buildlog's 11/11/26 video](https://www.youtube.com/watch?v=rqYUsrrBaXM) (Jaevis Buildlog, 11/11/26) and [11/16/26 video](https://www.youtube.com/watch?v=Am8j2RniDCs) (Jaevis Buildlog, 11/16/26).

> 📑 **On this page:** [AMD vs NVIDIA mini workstations: speed compared](#amd-vs-nvidia-mini-workstations-speed-compared) · [What fits (memory)](#what-fits-memory) · [How to run it on NVIDIA (llama.cpp CUDA)](#how-to-run-it-on-nvidia-llamacpp-cuda) · [How to run it on AMD (llama.cpp ROCm or Vulkan)](#how-to-run-it-on-amd-llamacpp-rocm-or-vulkan) · [Known llama.cpp problems](#known-llamacpp-problems) · [Our measurement: Ryzen AI Max+ 395 128GB, llama.cpp ROCm](#our-measurement-ryzen-ai-max-395-128gb-llamacpp-rocm)

## AMD vs NVIDIA mini workstations: speed compared

![Decode speed of Qwen4-35B-A3B on AMD Ryzen AI Max+ 395 and NVIDIA GB10 mini workstations, with an RTX 5090 desktop card for reference, from the tables below](../images/p15_platforms.png)

Short answer:
- Fastest on a mini workstation: AMD's HIP EP stack on a Ryzen AI Max+ 395 with a DFlash2 draft, 109.5 tok/s (101.3 with thinking off).
- With llama.cpp and MTP, GB10 leads in Unsloth's run (84.9 tok/s); GPUwerk's GB10 run (68.0) and our Ryzen run (68.3) are about even.
- Without a draft, GB10 with llama.cpp (62.8) and the Ryzen's HIP EP (63.8) are about even; llama.cpp on the Ryzen gives 37.15 to 42.22 in AMD's runs (40.5 in our run, 44.8 in a community Strix Halo run).
- An RTX 5090 desktop card decodes about 2.6 times as fast as GB10's best llama.cpp run (224.0 vs 84.9, both with MTP in Unsloth's runs) but has only 32GB of memory, against 128GB in both minis.
- Engines, drafts and quants differ between rows; every number keeps its source label (official, Unsloth, community, our measurement).

**llama.cpp decode, one request** (4-bit-class quants)

| Machine, llama.cpp build, quant | Decode tok/s, no draft / with MTP |
|---|---|
| NVIDIA RTX Spark 128GB (GB10), mainline, UD-Q4_K_XL | 62.8 / 84.9 (Unsloth, quant publisher, [Unsloth Qwen4 guide](https://unsloth.ai/docs/models/qwen4)) |
| NVIDIA GB10 (ASUS Ascent GX10), b13171, Q4_K_M | MTP only: 68.0 (community, [GPUwerk](https://gpuwerk.com/docs/benchmarks/), 12/13/26) |
| AMD Ryzen AI Max+ 395 128GB, v1.2.0 ROCm 7.14, UD-Q4_K_M | 40.5 / 68.3 (our measurement, see below) |
| AMD Ryzen AI Max+ 395, Vulkan | 42.22 / 57.04 (official, [AMD](https://www.amd.com/en/developer/resources/technical-articles/2026/day-0-qwen4-35b-a3b-on-amd-ryzen-ai-max.html)) |
| AMD Ryzen AI Max+ 395, ROCm | 37.15 / 48.56 (official, same AMD page) |
| AMD Strix Halo (`gfx1151`), ROCm 7.2.1, UD-IQ4_NL | 44.8 / 62.9; peak 65.2 at 4K with MTP (community, [AkitaOnRails](https://akitaonrails.com/en/2026/12/04/llm-open-source-benchmark-qwen-4-35b-the-new-champion/), 12/4/26) |
| NVIDIA RTX 5090 desktop card, 32GB, mainline, UD-Q4_K_XL | 174.9 / 224.0 (Unsloth, same guide; reference, not a mini workstation) |

- Unsloth's runs: mainline llama.cpp, greedy, thinking off, code prompts; the MTP column is the best of 1 or 3 draft tokens. Its table has no AMD row.
- RTX Spark uses the same GB10 chip as DGX Spark ([NVIDIA blog](https://developer.nvidia.com/blog/code-test-and-deploy-on-one-machine-with-nvidia-rtx-spark/); [DGX Spark page](https://www.nvidia.com/en-us/products/workstations/dgx-spark/)).
- AMD notes its llama.cpp rows were measured on separately configured systems, so treat them as different setups, not a single baseline.
- AkitaOnRails names the chip only as Strix Halo (`gfx1151`, the Ryzen AI Max family); it also reports 47.2 tok/s at 32K and 33 to 35 at 101K with MTP.
- GPUwerk also lists 105.3 tok/s on GB10 with a 2-bit GSQ-RCO IQ2_S quant and MTP; this page compares 4-bit-class quants.
- RTX 5090 memory limit: 32GB of GDDR7 on the card (official, [NVIDIA](https://www.nvidia.com/en-us/geforce/graphics-cards/50-series/rtx-5090/)).
  - 4-bit quants (21 to 25GB, see below) fit, with 7 to 11GB left for context; Qwen4's KV cache is small (30 of 40 layers use linear attention, per AkitaOnRails).
  - 5-bit and 6-bit quants (26 to 31GB) barely fit.
  - The 8-bit quant (41GB) does not fit on the card.

**Fastest engine per mini workstation, one request**

| Machine, engine | Decode tok/s |
|---|---|
| AMD Ryzen AI Max+ 395, HIP EP INT4 (plain / MTP / DFlash2) | 63.8 / 95.9 / 109.5 (official, [AMD](https://www.amd.com/en/developer/resources/technical-articles/2026/day-0-qwen4-35b-a3b-on-amd-ryzen-ai-max.html)) |
| NVIDIA GB10, llama.cpp + MTP, UD-Q4_K_XL | 84.9 (Unsloth, above) |

- AMD's 109.5 was measured with thinking on; with thinking off, as in Unsloth's runs, AMD lists 101.3 (DFlash2).
- The HIP EP uses a DFlash2 draft model; llama.cpp uses the MTP head inside the GGUF.

**Time to first token, prompt of about 32K tokens** (Ryzen AI Max+ 395)
- AMD HIP EP: 14.54 s (official, same AMD page).
- llama.cpp ROCm / Vulkan: 39.34 / 38.34 s (official, same AMD page).
- Our llama.cpp ROCm run: 37.7 to 38.3 s (medians, our measurement, see below).
- This page has no GB10 figure at this prompt length.

Mac speeds, including our M5 Pro run with Splash (217 tok/s decode), are on the [Mac page](13-local-mac.md#8-qwen4-35b-a3b-on-a-mac).

## What fits (memory)

- NVIDIA GB10 (DGX Spark), 64GB (OEM partners only) or 128GB unified memory, 273GB/s bandwidth (official, [NVIDIA](https://www.nvidia.com/en-us/products/workstations/dgx-spark/)).
- AMD Ryzen AI Max+ 395, up to 128GB, about 256GB/s bandwidth
  - Estimate from the official spec: 256-bit LPDDR5x-8000 (official spec, [AMD](https://www.amd.com/en/products/processors/laptop/ryzen/ai-300-series/amd-ryzen-ai-max-plus-395.html); bandwidth figure is an estimate from that spec).
- Decode speed scales roughly with memory bandwidth, so a machine's bandwidth matters as much as its RAM size.
- Memory needed per quant (Unsloth's RAM + VRAM table, with the n-gram embedding table, the "engram", left on the SSD; full downloads are larger):
  - 1-bit: 10 to 11GB
  - 2-bit: 12 to 16GB
  - 3-bit: 17 to 19GB
  - 4-bit: 21 to 25GB
  - 5-bit: 26 to 28GB
  - 6-bit: 29 to 31GB
  - 8-bit: 41GB
  - Source: Unsloth, quant publisher, [Unsloth Qwen4 guide](https://unsloth.ai/docs/models/qwen4).
- Both 128GB minis hold every quant, 8-bit included, with room for long context; a 32GB RTX 5090 does not hold the 8-bit quant.

## How to run it on NVIDIA (llama.cpp CUDA)

- Build llama.cpp with CUDA support, targeting `sm_121` on GB10 hardware (see the caveat below); use a current master build, as Unsloth's guide advises (Qwen4 support landed in [PR #33626](https://github.com/ggml-org/llama.cpp/pull/33626), merged 12/3/26).
- Install [uv](https://docs.astral.sh/uv/getting-started/installation/), then download a quant sized to your memory. This example works in Linux (Bash) and Windows (PowerShell):

```text
uv tool run --from huggingface-hub hf download unsloth/Qwen4-35B-A3B-GGUF --include "UD-Q4_K_XL/*" --include "mmproj-BF16.gguf" --local-dir unsloth/Qwen4-35B-A3B-GGUF
```

- Run the server with the built-in MTP draft head. Linux (Bash):

```bash
llama-server \
  --model unsloth/Qwen4-35B-A3B-GGUF/UD-Q4_K_XL/Qwen4-35B-A3B-UD-Q4_K_XL-00001-of-00002.gguf \
  --mmproj unsloth/Qwen4-35B-A3B-GGUF/mmproj-BF16.gguf \
  --load-mode mmap --lazy-mode on \
  -ot per_layer_token_embd=CPU \
  --temp 1.0 --top-p 0.95 --top-k 20 --min-p 0.0 \
  --spec-type draft-mtp --spec-draft-n-max 2 \
  --jinja -np 1 --port 8080
```

Windows PowerShell, same flags, with backtick line breaks:

```powershell
.\llama-server.exe `
  --model unsloth/Qwen4-35B-A3B-GGUF/UD-Q4_K_XL/Qwen4-35B-A3B-UD-Q4_K_XL-00001-of-00002.gguf `
  --mmproj unsloth/Qwen4-35B-A3B-GGUF/mmproj-BF16.gguf `
  --load-mode mmap --lazy-mode on `
  -ot per_layer_token_embd=CPU `
  --temp 1.0 --top-p 0.95 --top-k 20 --min-p 0.0 `
  --spec-type draft-mtp --spec-draft-n-max 2 `
  --jinja -np 1 --port 8080
```

- `--load-mode mmap --lazy-mode on -ot per_layer_token_embd=CPU` together read the n-gram embedding table (the engram) from the SSD on demand, keeping it out of GPU memory and RAM, as in Unsloth's guide, whose memory table assumes the engram stays on the SSD.
- `--spec-type draft-mtp --spec-draft-n-max 2` turns on the MTP head every Unsloth GGUF includes.
- `--jinja` uses the model's chat template, which tool calls need.
- `-np 1` runs one request at a time. The default is automatic ([server README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)), and MTP can crash the server on NVIDIA cards; one request at a time avoided that for some users, not all (see "Known llama.cpp problems" below).
- MTP speedup reference: Unsloth's [MTP notes](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF/blob/main/MTP/README.md) (Unsloth, quant publisher, MTP update of 12/7/26, measured on an NVIDIA B200):
  - They recommend `--spec-draft-n-max 2` or higher.
  - With 3 draft tokens, 85% of first, 68% of second and 54% of third draft tokens were accepted, for a 1.51x speedup.
- GB10 community result with MTP: 68.0 tok/s, llama.cpp b13171, Q4_K_M (community, [GPUwerk](https://gpuwerk.com/docs/benchmarks/), 12/13/26).

### GB10 build caveat

A llama.cpp CUDA build whose architectures stop at `120a`/`1200` (SASS for `sm_120a`, PTX only up to `compute_90`, no `1210` target and no `compute_120` PTX) silently runs every ggml-cuda kernel as JIT-compiled Hopper (`compute_90`) PTX. Build for `sm_121` (`CMAKE_CUDA_ARCHITECTURES` including `1210`) instead ([ggml-org/llama.cpp#34651](https://github.com/ggml-org/llama.cpp/issues/34651), open as of 12/27/26).

## How to run it on AMD (llama.cpp ROCm or Vulkan)

- macOS does not apply to this chip. The `cmake` HIP steps and the `./build-hip` command below are the Linux ones.
- Windows has a prebuilt option, so you do not need to build. In PowerShell run `winget install llama.cpp` ([install docs](https://github.com/ggml-org/llama.cpp/blob/master/docs/install.md)). Those docs do not say which GPU backend this package uses, so run `llama-server --list-devices` and check that your Radeon is listed ([server README](https://github.com/ggml-org/llama.cpp/tree/master/tools/server)).
- Linux: build llama.cpp for the Ryzen AI Max+ 395 iGPU (`gfx1151`), from inside a llama.cpp source folder with ROCm installed ([ROCm install, source download and build steps](12-local-amd.md)):

```bash
cmake -B build-hip -DGGML_HIP=ON -DGPU_TARGETS=gfx1151 -DCMAKE_BUILD_TYPE=Release
cmake --build build-hip -j
```

- Download a quant the same way as the NVIDIA steps above; the server command below uses `UD-Q4_K_M`, the file we measured (download it with `--include "UD-Q4_K_M/*"`).
- Run the server, fresh per run, one slot:

```bash
./build-hip/bin/llama-server -m unsloth/Qwen4-35B-A3B-GGUF/UD-Q4_K_M/Qwen4-35B-A3B-UD-Q4_K_M-00001-of-00002.gguf -ngl 99 -fa on -c 131072 -np 1 --jinja \
  --temp 1.0 --top-p 0.95 --top-k 20 --port 8080
```

Windows PowerShell, with the `winget` install (one line; our speeds were measured on Linux only):

```powershell
llama-server -m unsloth/Qwen4-35B-A3B-GGUF/UD-Q4_K_M/Qwen4-35B-A3B-UD-Q4_K_M-00001-of-00002.gguf -ngl 99 -fa on -c 131072 -np 1 --jinja --temp 1.0 --top-p 0.95 --top-k 20 --port 8080
```

- Add `--spec-type draft-mtp --spec-draft-n-max 2` for the MTP draft head (ships inside the GGUF).
- A ROCm build can also be swapped for a Vulkan build (`cmake -B build-vk -DGGML_VULKAN=ON -DCMAKE_BUILD_TYPE=Release`, then `cmake --build build-vk -j`); both are covered in AMD's own published numbers above.
- On `gfx1151` our server logs warned that fused flash attention over the K/V rows is not supported and was disabled (see the results below). The same warning is an open report on another setup ([#35043](https://github.com/ggml-org/llama.cpp/issues/35043)).
- Four requests at a time was not measured on our machine: a first attempt with `-np 4 --kv-unified` stalled, with some requests near 1 tok/s for minutes, and was stopped.
- A third-party gfx1151-specific llama.cpp fork (patches on top of upstream llama.cpp, MIT license) reports 42 to 44 tok/s plain decode against 32 to 35 tok/s for pristine llama.cpp on the same box, plus faster prefill at long context (community, [lide4144/qwen4-gfx1151-engine](https://github.com/lide4144/qwen4-gfx1151-engine) README, reference results on ROCm 10.1 / HIP 7.16, checked 12/18/26); treat as one unverified self-reported benchmark, not an upstream llama.cpp number.

## Known llama.cpp problems

Open user reports about Qwen4-35B-A3B and its engine family (`qwen4exp`), checked 12/27/26. The workarounds come from the report threads, not from official docs. Newest build on the [releases page](https://github.com/ggml-org/llama.cpp/releases) at that check: b13729 (dated 12/27/26 on its [release page](https://github.com/ggml-org/llama.cpp/releases/tag/b13729)).

- **NVIDIA CUDA: the server crashes with "illegal memory access"** ([#33673](https://github.com/ggml-org/llama.cpp/issues/33673)).
  - When: mostly with MTP on. The first report hit it at draft depth 2 or more with two active requests; other users there also crashed with one request, and some at draft depth 1. The thread does not name GB10.
  - What helped: `-np 1` (one request at a time) or `--spec-draft-n-max 1` (can be slower) stopped it for the first reporter, but not for everyone.
  - If it still crashes, turn MTP off (leave out both `--spec-` flags). One user still saw 1 crash in 28 requests without MTP.
- **GB10: the server aborts with MTP right after a very short reply** ([#35474](https://github.com/ggml-org/llama.cpp/issues/35474)).
  - When: a request produced 0 or very few tokens, and a long one follows. Reported with Qwen3.8-Flash-Next, a model on the same `qwen4exp` engine code, not with Qwen4-35B-A3B.
  - The reporter saw no crash without MTP, so leave out both `--spec-` flags if you hit it.
- **GB10: wrong answers about images** with the GSQ-RCO `IQ3_S` quant ([#34457](https://github.com/ggml-org/llama.cpp/issues/34457)). The reporter says text-only performance was unaffected.
- **Same prompt, different greedy answer** when the prompt is batched differently, seen on GB10 ([#33751](https://github.com/ggml-org/llama.cpp/issues/33751)).
  - One comment there reports wrong answers on a Radeon 8060S (Strix Halo) under Linux, with Vulkan and MTP, from build b13628 on.
  - That user got correct answers with the environment variable `GGML_VK_DISABLE_COOPMAT=1`.
  - Set it, then start `llama-server` in the same window. Linux (Bash): `export GGML_VK_DISABLE_COOPMAT=1`. Windows PowerShell: `$env:GGML_VK_DISABLE_COOPMAT="1"`. macOS does not apply: AMD lists only Windows and Linux for this chip ([AMD](https://www.amd.com/en/products/processors/laptop/ryzen/ai-300-series/amd-ryzen-ai-max-plus-395.html)).
- **Outputs differ more between builds and backends** than with an earlier Qwen model ([#34491](https://github.com/ggml-org/llama.cpp/issues/34491)). One user there got Chinese or Cyrillic characters in the middle of Polish answers (CUDA).

## Our measurement: Ryzen AI Max+ 395 128GB, llama.cpp ROCm

Measured 12/17/26. Raw files:

- Setup, build and server commands: [ryzen-ai-max-395-128gb-setup.txt](../benchmarks/qwen4-35b-a3b/ryzen-ai-max-395-128gb-setup.txt).
- MTP run:
  - Request log: [ryzen-ai-max-395-128gb-rocm-mtp.json](../benchmarks/qwen4-35b-a3b/ryzen-ai-max-395-128gb-rocm-mtp.json).
  - Printed table: [ryzen-ai-max-395-128gb-rocm-mtp.log](../benchmarks/qwen4-35b-a3b/ryzen-ai-max-395-128gb-rocm-mtp.log).
  - Server log: [ryzen-ai-max-395-128gb-rocm-mtp.server.log](../benchmarks/qwen4-35b-a3b/ryzen-ai-max-395-128gb-rocm-mtp.server.log).
- Plain run:
  - Request log: [ryzen-ai-max-395-128gb-rocm-plain.json](../benchmarks/qwen4-35b-a3b/ryzen-ai-max-395-128gb-rocm-plain.json).
  - Printed table: [ryzen-ai-max-395-128gb-rocm-plain.log](../benchmarks/qwen4-35b-a3b/ryzen-ai-max-395-128gb-rocm-plain.log).
  - Server log: [ryzen-ai-max-395-128gb-rocm-plain.server.log](../benchmarks/qwen4-35b-a3b/ryzen-ai-max-395-128gb-rocm-plain.server.log).
- `llama-bench` table: [ryzen-ai-max-395-128gb-llama-bench.md](../benchmarks/qwen4-35b-a3b/ryzen-ai-max-395-128gb-llama-bench.md).
- Line 1 of each `.log` ("Same Mac, ...") is `speed.py`'s fixed banner, kept verbatim.

### Setup

| Item | Value |
|---|---|
| Machine | AMD Ryzen AI Max+ 395, Radeon 8060S (`gfx1151`), 128GB; 63,214 MiB of VRAM reported at startup (recorded in the setup file) |
| OS | Ubuntu 24.04.5, ROCm 7.14.0 |
| Engine | llama.cpp v1.2.0 (`7b923e6`), HIP build for `gfx1151` |
| Model | `unsloth/Qwen4-35B-A3B-GGUF`, `UD-Q4_K_M`, revision `3260a77d` |
| Server | `llama-server -m Qwen4-35B-A3B-UD-Q4_K_M-00001-of-00002.gguf -ngl 99 -fa on -c 131072 -np 1 --jinja --temp 1.0 --top-p 0.95 --top-k 20`; MTP run adds `--spec-type draft-mtp --spec-draft-n-max 2` |
| Client | Splash's [speed.py](https://github.com/incoai/splash/blob/dc47951c3e2b778f3acae00dfd598eaa1be59c1b/dev/benchmarks/speed.py), revision dc47951, concurrency 1 |
| Prompts | 16 short coding prompts, up to 1,024 tokens out, greedy, thinking off (the client sends temperature 0); a 33K-token prompt, 3 cold requests of 128 tokens out, each followed by the same prompt again |
| Conditions | A shared Linux machine with other users logged in (load average about 4 to 9 before the runs); GPU processes were not logged during the runs |

### Results

In the `speed.py` tables below, decode is the mean ± standard error over requests; time to first token and prefill are medians over requests. The `llama-bench` table is llama.cpp's own summary of 3 repetitions.

**Short coding prompts, one at a time**

| Run | Decode tok/s |
|---|---|
| MTP draft | 68.3 ± 0.7 |
| No draft | 40.5 ± 0.2 |
| Time to first token (run medians) | 292 to 320 ms |

**33K-token prompt**

| Measure | No draft / MTP draft |
|---|---|
| Prefill | 880 / 865 tok/s |
| Time to first token | 37.7 / 38.3 s |
| Decode after it | 33.4 ± 0.7 / 54.7 ± 1.3 tok/s |
| Same prompt again (prefix cache) | 86 / 91 ms to first token; 32.9 / 54.2 tok/s decode |

- One of the 3 cold MTP requests stalled (325 s to first token, 102 tok/s prefill), likely from load on the shared machine; the medians above barely move (38.3 s and 865 tok/s, against 38.2 s and 869 without it), while a mean would be badly skewed.

**llama.cpp's own `llama-bench`** (no draft, 3 repetitions, `-fa 1`)

| Test | tok/s |
|---|---|
| Prefill 512 tokens, empty context | 1,210 ± 63 |
| Decode 128 tokens, empty context | 40.8 ± 1.6 |
| Prefill 512 tokens after 4K | 1,157 ± 25 |
| Decode 128 tokens after 4K | 39.7 ± 0.7 |
| Prefill 512 tokens after 32K | 751 ± 12 |
| Decode 128 tokens after 32K | 33.8 ± 0.8 |

- The MTP draft was accepted 86% of the time (5,038 of 5,851 draft tokens, whole run), giving 1.7 times the plain decode.
- `llama-bench` and `speed.py` agree: about 40 tok/s plain at short context, about 33 to 34 at 32K.
- The server log warns that fused flash attention over the K/V rows is not supported on this device (layer 3, plus layer 40 in the MTP run) and was disabled ("usually due to missing support"). This may hold back long-prompt prefill on this build.
- Compared with AMD's own llama.cpp ROCm row (official):
  - Plain decode: 40.5 here against AMD's 37.15.
  - Time to first token at about 32K: 37.7 to 38.3 s here against AMD's 39.34 s.
  - With MTP: 68.3 here, above AMD's 48.56; draft settings and prompts may differ between the two runs.

### Run it yourself

```bash
git clone --depth 1 https://github.com/incoai/splash /tmp/splash-src   # speed.py
python3 /tmp/splash-src/dev/benchmarks/speed.py --engine my-box http://127.0.0.1:8080/v1 \
  --concurrency 1 --nonce my-box --out my-box.json
```

Windows: use a folder such as `$env:TEMP\splash-src` instead of `/tmp/splash-src`, and run with `python` (not `python3`) if that is how Python is installed. The `\` at the end of the `speed.py` line is a Bash line continuation, not a PowerShell one: either join the two lines into one, or replace the trailing `\` with a backtick (`` ` ``).

Start `llama-server` first (add the MTP flags for a draft run), matching the setup above.

## 📚 Sources

Every public page this section cites, opened and checked:

1. <https://www.alibabacloud.com/help/en/model-studio/qwen4-max>
2. <https://ai-tldr.dev/releases/qwen-qwen4-max-preview/>
3. <https://artificialanalysis.ai/models/qwen4-max>
4. <https://www.youtube.com/watch?v=rqYUsrrBaXM>
5. <https://www.youtube.com/watch?v=Am8j2RniDCs>
6. <https://unsloth.ai/docs/models/qwen4>
7. <https://gpuwerk.com/docs/benchmarks/>
8. <https://www.amd.com/en/developer/resources/technical-articles/2026/day-0-qwen4-35b-a3b-on-amd-ryzen-ai-max.html>
9. <https://akitaonrails.com/en/2026/12/04/llm-open-source-benchmark-qwen-4-35b-the-new-champion/>
10. <https://developer.nvidia.com/blog/code-test-and-deploy-on-one-machine-with-nvidia-rtx-spark/>
11. <https://www.nvidia.com/en-us/products/workstations/dgx-spark/>
12. <https://www.nvidia.com/en-us/geforce/graphics-cards/50-series/rtx-5090/>
13. <https://www.amd.com/en/products/processors/laptop/ryzen/ai-300-series/amd-ryzen-ai-max-plus-395.html>
14. <https://github.com/ggml-org/llama.cpp/pull/33626>
15. <https://docs.astral.sh/uv/getting-started/installation/>
16. <https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md>
17. <https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF/blob/main/MTP/README.md>
18. <https://github.com/ggml-org/llama.cpp/issues/34651>
19. <https://github.com/ggml-org/llama.cpp/blob/master/docs/install.md>
20. <https://github.com/ggml-org/llama.cpp/tree/master/tools/server>
21. <https://github.com/ggml-org/llama.cpp/issues/35043>
22. <https://github.com/lide4144/qwen4-gfx1151-engine>
23. <https://github.com/ggml-org/llama.cpp/releases>
24. <https://github.com/ggml-org/llama.cpp/releases/tag/b13729>
25. <https://github.com/ggml-org/llama.cpp/issues/33673>
26. <https://github.com/ggml-org/llama.cpp/issues/35474>
27. <https://github.com/ggml-org/llama.cpp/issues/34457>
28. <https://github.com/ggml-org/llama.cpp/issues/33751>
29. <https://github.com/ggml-org/llama.cpp/issues/34491>
30. <https://github.com/incoai/splash/blob/dc47951c3e2b778f3acae00dfd598eaa1be59c1b/dev/benchmarks/speed.py>

---

[🏠 Home](../README.md) · [◀ Use your local model from your tools](14-local-tools.md) · [Privacy: can I trust it with my data? ▶](16-privacy.md)

<sub>Last updated 1/2/27. Public sources only.</sub>
