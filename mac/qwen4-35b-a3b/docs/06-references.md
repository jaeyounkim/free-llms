# 06. References

For readers who want the evidence: the source video's data with timestamps, and every source behind this guide. You do not need this page to set up.

- **Checked:** 12/17/26.

- Every number here is labeled by where it comes from: the source video, a named community report, or an official page.
- Community reports are informal and were not reproduced by this repo; this repo's own runs are in [benchmarks](../benchmarks/README.md).
- Setup steps live in [01. Step-by-step setup](01-setup-step-by-step.md); current issue status in [04, Known issues and status](04-troubleshooting.md#known-issues-and-status).

## Source video

- [32GB 맥 미니에 Qwen4 올리는 법 | 메모리가 모자라면 SSD를 씁니다](https://www.youtube.com/watch?v=JKGuj0O2bT8) ("How to run Qwen4 on a 32GB Mac mini: use the SSD when memory runs out").
  - Drive Tech Odyssey, 12/15, 44 min, Korean.
  - Presenter's Mac: MacBook Pro, M5 Max, 64GB.
- Idea: MiniMax open-sourced [MFlashKV](https://github.com/MiniMax-AI/MFlashKV) ([blog](https://www.minimax.io/blog/mflashkv-open), 12/7), which keeps the KV cache on SSD and streams it back when needed. Splash does the same on a Mac, so a 4-bit Qwen4 no longer needs a 64GB Mac.
- Numbers below are what the presenter said or showed (marked "on screen" when only the slide has them), with timestamps.

### How Splash uses the SSD (3:56)

- Splash builds a dedicated engine per supported model: model-specific GPU kernels and a per-model memory plan, so there is little manual tuning.
- For Qwen4 it keeps the KV cache of long requests on SSD, holding only the index and the blocks being read in memory. There is no on/off switch; the server checks memory headroom on each request.
- **Term used in this guide:** the per-layer embedding table (PLE). The model card calls it the n-gram embedding, Unsloth calls it the Engram table, and logs name it `per_layer_token_embd`. It can stay on the SSD.
- Startup log on the presenter's Mac (`--max-memory 34G`, on screen):
  - `SSD cache: up to 16.5 GiB of temporary files in /var/folders/...`
  - `Table per_layer_token_embd.weight streams from its file: 10986 MiB stay on the ...` (the PLE table stays on SSD)
  - `Routed experts load with their layers: memory holds their 19233 MiB`

### Engine benchmark (5:00)

Same-spec M5 Max 64GB, oMLX 0.8.5 vs Splash 1.7.7 (date 12/6 and versions on screen):

| Workload | Splash vs oMLX |
|---|---|
| Chat decode (on screen) | 166 to 175 vs 149 to 157 tok/s |
| Code-writing decode | 270 to 278 vs 160 to 180 tok/s |
| Answer after a 34.5k-token input | 238 to 286 vs 92 to 134 tok/s |
| 4 agent tasks, wall time | 14.2 vs 23.2 min |

Both engines have newer releases since (versions: [mac-best-practices, Engine versions](mac-best-practices.md#engine-versions)).

### Splash versions (6:48)

- 1.8.0 (12/8): 4-bit KV (`--kv-format nvfp4`, 71% more KV in the same memory) and 16.5% faster agent decode ([release notes](https://github.com/incoai/splash/releases/tag/1.8.0)).
- A same-spec test on the slide: 4 agent tasks took 13.1 min on 1.8.0 and 10.5 min on 1.7.7 (a separate run from the 14.2 min above, so do not compare the two). Splash 1.8.x has not been measured head to head against oMLX; this repo compared Splash 1.8.2 with Ollama and llama.cpp on 12/18/26 ([own run](../../../docs/13-local-mac.md#our-own-run-qwen4-35b-a3b-on-an-m5-pro-121826)).
- [#1127](https://github.com/incoai/splash/issues/1127): with NVFP4 KV, agent turns loop at 150k to 426k context; `--kv-format int8` stopped it.
- [#1225](https://github.com/incoai/splash/issues/1225): decode halves past 200k tokens on 1.8.1.
- After the video: the 1.8.2 (12/14) release notes report the median host time to prepare a decode batch fell about 90%. A different user (CarloArpini) retested on 1.8.2 on 12/15 and wrote "from our side this looks fully fixed by 1.8.2."
- What to run today: [04, Known issues and status](04-troubleshooting.md#known-issues-and-status).

### Quant accuracy (8:12)

Unsloth's test, 300 math, code and knowledge questions x 4 runs ([Unsloth Qwen4 guide](https://unsloth.ai/docs/models/qwen4)):

| Quant (download size) | Accuracy |
|---|---|
| BF16 original | 95.3% |
| UD-Q8_K_XL (62.3GB) | 94.8% |
| UD-Q6_K (50.9GB) | 95.3% |
| UD-Q5_K_M (42.4GB) | 95.2% |
| UD-Q4_K_XL | 95.0% |
| UD-Q4_K_M (35.2GB), used in this guide | 94.4% |
| UD-IQ2_XS | -1.6 points |
| UD-IQ2_XXS | -1.8 points |
| UD-IQ1_S | 89.6% |

- Download size includes the PLE table: 11.5GB (IQ4_NL) for UD-Q4_K_M, 21.8GB (Q8_0) for UD-Q6_K and UD-Q8_K_XL. UD-Q4_K_M main weights are 23.7GB.
- 2-bit in agent work: a 40-minute coding-agent task scored BF16 43.1, UD-Q4_K_XL 33.7 (not the UD-Q4_K_M this guide uses), UD-IQ2_M 6.6 (on screen; the narration says 43, 34 and 6).
- Plain MLX 4-bit conversions score clearly below Unsloth's 4-bit (Unsloth guide: standard `mlx_lm.convert` 4-bit top-1 79.44% vs 92.80%).

### Chinese characters in Korean answers (10:10)

- Tokenizer: 55,328 Chinese-character tokens vs 6,807 Korean ones ([tokenizer files](https://huggingface.co/Qwen/Qwen4-35B-A3B/tree/main/tokenizer-compat)). 6,807 counts Hangul syllables plus jamo; syllables alone are 6,793.
- Multilingual-Fix LoRA ([LPFchan/Qwen4-35B-A3B-Multilingual-Fix-LoRA](https://huggingface.co/LPFchan/Qwen4-35B-A3B-Multilingual-Fix-LoRA), rank 37, Global v3.2): touches only the output layer, down-weighting tokens from scripts other than the detected language. The presenter baked only the Korean part into the GGUF.
- 11 Korean questions: answers with Chinese characters 7 to 0; decode 149 to 144 tok/s; agent score 7.22 to 6.41.
- The fix to apply: [04, Chinese characters in answers](04-troubleshooting.md#chinese-characters-in-answers).

### The presenter's launch script (11:28)

On screen:

```bash
exec /opt/homebrew/bin/splash serve \
  --model unsloth/Qwen4-35B-A3B-GGUF:UD-Q4_K_M \
  --model-dir "$F/model/Qwen4-35B-A3B-UD-Q4_K_M-00001-of-00002.gguf" \
  --draft-model "$F/draft" \
  --mmproj "$F/model/mmproj-BF16.gguf" \
  --offline \
  --port 1234 \
  --max-context 1M \
  --max-memory 34G \
  --default-reasoning-effort low \
  --max-concurrent-requests 1 \
  --no-webui \
  --idle-release off \
  --sampling-default temperature=1.0 \
  --sampling-default top_p=0.95 \
  --sampling-default top_k=20
```

- `--model-dir`, `--draft-model`, `--mmproj` point at local copies with the Korean fix baked in; `scripts/splash_start.sh` uses the stock files instead. This guide's flags: [01. Step-by-step setup](01-setup-step-by-step.md).
- No memory cap: a 759k-token input reached 39.3 GiB (on screen). The slide gives 262 s for one answer; the narration says 26 s.

### DFlash2 speculative decoding (13:15)

- A draft model under 0.4B parameters guesses the next 7 tokens; the main model verifies them in one pass.
- Makers say output matches the main model alone; the presenter saw differences, and Splash developers acknowledged reports.
- The presenter's earlier test (in August, per the narration; an earlier Qwen model): about twice the decode speed, no gain in agent task time, tool-calling accuracy 27/30 to 25/30 (MTP: 30/30).
- In Korean the speedup was about half of the English one.

### Hermes settings (16:15)

- `context_length: 1000000`, `compression.threshold` raised from 0.35 to 0.8 (summarize at 800k).
- Prefill past about 850k (this Mac's in-memory KV limit) slowed generation sharply (16:39), so he summarizes at 800k; the KV test at [28:43](https://www.youtube.com/watch?v=JKGuj0O2bT8&t=1723s) shows the same 850k point. On a 24GB budget the in-memory KV limit is about 245k tokens.

### 32GB Mac mini (17:15)

- Proof run: the 64GB MacBook capped at `--max-memory 28G` handled an input of about 1 million tokens (990k on screen).
- What fits in a 24GB budget, startup log: `window 1048576, resident 245745 ... SSD room for active KV 32.0 GiB`; routed experts 15.0 GiB (`7887 slots for 10240 experts`, 77% of the experts), KV 2.5 GiB, block and table caches 0.7 GiB, always-used weights plus vision and draft about 6 GiB.
- Cost on the M5 Max at 33k tokens: 176 to 207 tok/s with all weights in memory, 96 to 108 tok/s on a 24GB budget.
- Estimate for a 32GB M6 Mac mini (computed by the presenter from the M6's bandwidth, not measured):

| Setup | Estimate |
|---|---|
| 24GB budget, only Qwen4 running | 60 to 75 tok/s |
| 22GB budget, browser and apps open | 50 to 65 tok/s |
| 990k-token context, 24GB budget | 33 to 43 tok/s |
| Prefill 33k tokens (on screen) | 16 to 18 s |
| Prefill 990k tokens | 14 to 16 min |

- Smaller quants on a 24GB M5 with Splash (community reports on the video's slide, not measured by the presenter; % = main weights in memory): IQ2_M (74%) 69 tok/s, Q3_K_XL (52%) 52 tok/s, Q4_K_XL (41%) 42 tok/s.
- Settings per memory size: [02, Pick your tier](02-tiers-32-48-64-128.md#pick-your-tier).

### Rest of the video (21:43 to 43:59)

Theory and industry context, no setup steps: sparse attention, Qwen4's three weight groups on SSD, how MiniMax did it, memory prices, autonomous driving.

## Sources

### Primary

- Source video: see [Source video](#source-video) above.
- Model card: [Qwen/Qwen4-35B-A3B](https://huggingface.co/Qwen/Qwen4-35B-A3B).
- GGUF files: [unsloth/Qwen4-35B-A3B-GGUF](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF).
- Unsloth guide: [unsloth.ai/docs/models/qwen4](https://unsloth.ai/docs/models/qwen4).
- MLX build: [unsloth/Qwen4-35B-A3B-MLX-4bit](https://huggingface.co/unsloth/Qwen4-35B-A3B-MLX-4bit).
- Splash engine: [incoai/splash](https://github.com/incoai/splash), [releases](https://github.com/incoai/splash/releases), [Homebrew tap](https://github.com/incoai/homebrew-tap), [server docs](https://github.com/incoai/splash/blob/main/docs/server.md), [API docs](https://github.com/incoai/splash/blob/main/docs/api.md), [package docs](https://github.com/incoai/splash/blob/main/docs/package.md), [performance](https://github.com/incoai/splash/blob/main/docs/performance.md) (12/12), [PR #951](https://github.com/incoai/splash/pull/951) (spilled-KV speedup, 1.7.6).
- Unsloth MTP notes: [MTP/README.md](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF/blob/main/MTP/README.md) (12/9).
- DFlash2 draft: [incoai/Qwen4-35B-A3B-DFlash2](https://huggingface.co/incoai/Qwen4-35B-A3B-DFlash2); older installs used [RadixArk/Qwen4-35B-A3B-Dflash2](https://huggingface.co/RadixArk/Qwen4-35B-A3B-Dflash2).
- llama.cpp: [releases](https://github.com/ggml-org/llama.cpp/releases) (rolling `bNNNNN` build tags and `v1.x.y` releases both exist), [tools/server/README.md](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md). GPU wired limit: [mlx-lm README](https://github.com/ml-explore/mlx-lm).
- Apple tech specs: [M4 Pro, 273GB/s](https://support.apple.com/en-us/121553), [M5 Pro/Max, 307GB/s Pro](https://support.apple.com/en-us/126318).
- Ollama: [v0.40.21 release notes](https://github.com/ollama/ollama/releases/tag/v0.40.21) (added Qwen4), [v0.40.23](https://github.com/ollama/ollama/releases/tag/v0.40.23) (12/14, faster Qwen4 on Apple silicon), [qwen4 tags, 37GB](https://ollama.com/library/qwen4/tags), [eppser/qwen4-mac-bench](https://github.com/eppser/qwen4-mac-bench).
- oMLX: [releases](https://github.com/jundot/omlx/releases) (v0.8.6rc2, 12/13).
- Splash issues: [#1127](https://github.com/incoai/splash/issues/1127), [#1225](https://github.com/incoai/splash/issues/1225), [#1264](https://github.com/incoai/splash/issues/1264) (oQh vs oQe on an M3 Max, 12/16), [#1142](https://github.com/incoai/splash/issues/1142) (M5 Pro 48GB benchmark, 12/9).
- Inco blog: [Splash](https://inco.ai/blog/splash/), [DFlash2](https://inco.ai/blog/dflash2/).
- LM Studio: [changelog](https://lmstudio.ai/changelog/lmstudio) (0.4.31, 12/9). Bionic, LM Studio's separate agent app for open models: [1.2.5](https://lmstudio.ai/changelog/bionic-v1.2.5) and [1.2.6](https://lmstudio.ai/changelog/bionic-v1.2.6) changelogs (Qwen4 with Splash on macOS).
- Korean fix LoRA: [LPFchan/Qwen4-35B-A3B-Multilingual-Fix-LoRA](https://huggingface.co/LPFchan/Qwen4-35B-A3B-Multilingual-Fix-LoRA).
- MiniMax MFlashKV: [MiniMax-AI/MFlashKV](https://github.com/MiniMax-AI/MFlashKV), [blog](https://www.minimax.io/blog/mflashkv-open).

### Issues and discussions

- [QwenLM/Qwen4#16](https://github.com/QwenLM/Qwen4/issues/16): model does not end its turn after tool calls.
- [ggml-org/llama.cpp#34529](https://github.com/ggml-org/llama.cpp/issues/34529): empty multi-parameter tool arguments (open; a maintainer could not reproduce it on the official checkpoint, 12/13).
- [unsloth GGUF discussion #32](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF/discussions/32): looping.
- [mlx-community 4-bit discussion #1](https://huggingface.co/mlx-community/Qwen4-35B-A3B-4bit/discussions/1): Qwen4-35B-A3B in MLX on a 64GB Mac (memory-mapped PLE table, Q8 KV, DFlash2).
- [unsloth GGUF discussion #30](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF/discussions/30): `UD-IQ2_M` as a daily driver on a 24GB M5 (12/5).
- [jaymunsh/qwen4-35b-a3b-ko-langfix](https://github.com/jaymunsh/qwen4-35b-a3b-ko-langfix): Korean-only variant.

### Community articles (speed numbers labeled "community")

- [llmcheck.net: Qwen4 35B-A3B on Mac, Ollama vs oMLX vs LM Studio](https://llmcheck.net/blog/qwen4-35b-a3b-mac-ollama-omlx-lm-studio/)
- [smartscope.blog: Qwen4 35B-A3B on a 32GB Mac](https://smartscope.blog/en/blog/qwen4-35b-a3b-runs-locally-32gb-mac-benchmarks-2026/)
- [anthonyguimard.fr: Qwen4 on a 16GB Mac mini](https://anthonyguimard.fr/en/blog/qwen4-mac-mini-16-go/)
- [Hugging Face community article: Qwen4-35B-A3B on 16 GB and 24 GB laptops (LiteRT-LM)](https://huggingface.co/blog/litert-community/qwen4-16gb-24gb-litertlm) (12/15)
- [astropad.com: set up Qwen 4 on a Mac mini](https://astropad.com/blog/how-to-setup-qwen-4-on-your-mac-mini/)
- [omidsaffari.com: run Qwen4 35B-A3B locally](https://omidsaffari.com/blog/run-qwen4-35b-a3b-locally)
- [digitalapplied.com: local hardware for Qwen4 35B-A3B](https://www.digitalapplied.com/blog/qwen4-35b-a3b-open-weights-local-hardware)
- [dev.to: Ollama defaults froze a 24GB Mac](https://dev.to/vladimir_beskorovainyi/run-qwen-4-locally-ollama-defaults-froze-my-24-gb-mac-llamacpp-ran-it-at-5-tokens-a-second-2gk4)
- [dev.to: Qwen4-35B-A3B on an M4 Max 64GB, 65 to 72 tok/s](https://dev.to/aiexplore369zoho/qwen4-35b-a3b-on-a-mac-a-35-gb-local-llm-that-keeps-24-gb-in-ram-and-runs-at-65-to-72-tokens-a-40j6)
- [ai-on-mac.com: Qwen4-35B-A3B on Mac](https://ai-on-mac.com/articles/qwen4-35b-a3b-mac-en/)
- [mindstudio.ai: DFlash2 speculative decoding](https://www.mindstudio.ai/blog/qwen4-35b-dflash2-speculative-decoding)
- [oMLX Splash notes](https://github.com/jundot/omlx/blob/main/docs/Splash.md)
- [wccftech: M5 Pro in Low Power Mode, 58.9 tok/s at about 5 W](https://wccftech.com/apple-silicon-low-power-mode-m5-pro-draws-5w-qwen4-35b-a3b-60-toks/) (12/9)
- [libre-software.net: Qwen4-35B-A3B on a Mac Studio M5 Ultra, Splash 378 tok/s, llama.cpp 162 tok/s](https://libre-software.net/ai/qwen4-35b-a3b-mac-studio-m5-ultra/) (updated 12/17)

### Other videos (checked 12/17; numbers are community, not reproduced by this repo)

| Video | What it shows |
|---|---|
| [Mind The Prompt: a 24GB Mac Mini runs it at 51 tok/s](https://www.youtube.com/watch?v=W0iki1ipepQ) (12/7) | 24GB M5 Pro Mac mini, llama.cpp: 42 to 51 tok/s, no tuning. Suggests `UD-IQ4_XS` on llama.cpp build b13005 (12/5) or newer. A 64GB M1 Max in LM Studio got 26 tok/s with 30 of 41 layers on the GPU, 45 to 50 with all layers |
| [GoVenture: tested on a 16GB Mac](https://www.youtube.com/watch?v=DlulMSbSIwk) (12/6) | 16GB M1 Pro, llama.cpp, `UD-IQ2_XXS`, PLE table on SSD: llama-bench 181 tok/s prefill, 19.4 tok/s decode; real chats 8 to 19 tok/s |
| [The 10x Stack: on a 16GB Mac Mini](https://www.youtube.com/watch?v=SPcXALaeOx0) (12/6) | 16GB M4 Mac mini, `UD-IQ2_XXS`: 32 tok/s on an empty chat. Speed depends on which part of the model waits on the SSD |
| [The 10x Stack: buy the 32GB Mac Mini?](https://www.youtube.com/watch?v=XR2gV-EE9HQ) (12/16) | About 400 community oMLX runs: 48GB M5 Pro about 86 tok/s, 24GB M5 Pro about 22 with experts offloaded to SSD |
| [WitWireAI: 7 things it built on my MacBook](https://www.youtube.com/watch?v=lu31HMSLjuA) (12/5) | M4 Max 128GB, llama.cpp, Q4_K_M: four agents at 127 tok/s combined; a 341,216-token input read in 8 min 12 s (about 694 tok/s by elapsed time; the video's description says 713) |
| [LLM Research Studio: MLX 161 tok/s, but GGUF reads faster](https://www.youtube.com/watch?v=XMam-Kfm7oE) (12/6) | M5 Pro 64GB, Splash 1.7.7, both with DFlash2: MLX 4-bit 161 vs `UD-Q4_K_M` 141 tok/s decode; a 42K-token input took 18.6 s on MLX vs 17.4 s on GGUF |
| [ふじもったチャンネル: 63.4 tok/s on an M6 Mac mini](https://www.youtube.com/watch?v=65FhiYGvZjE) (12/6, Japanese) | M6 Mac mini, `UD-IQ4_XS`: Splash 63.4 tok/s vs about 40 on llama.cpp |
| [GeekLab AI: PLE saves 12GB, 122 tok/s on M2 Ultra](https://www.youtube.com/watch?v=3Vi6NfyW3bo) (12/5) | 2023 M2 Ultra 64GB, oMLX 0.8.5, `oQ4e-mtp`, MTP on: 122.73 tok/s peak at 4K context; 1,293 tok/s prefill is the total over four concurrent requests |
| [Execute Automation: 150+ TPS with oQh](https://www.youtube.com/watch?v=dgDn8PBwS1Q) (12/15) | M6 Mac mini, Splash, [Jundot/Qwen4-35B-A3B-oQ3h-mtp](https://huggingface.co/Jundot/Qwen4-35B-A3B-oQ3h-mtp) |
| [Vivek Shetye: Qwen4 made local AI fast](https://www.youtube.com/watch?v=KWHGsHnEoj8) (12/15) | MacBook Pro M5 Max 48GB, oMLX 0.8.6 RC1 or newer with Splash as the engine and the DFlash2 draft, MLX 4-bit: 120 tok/s decode on one short "hello" prompt (the description reports 122 tok/s) |
| [Asian Dad Energy: a 16GB Mac Mini](https://www.youtube.com/watch?v=aK1Mi2gYZYc) (12/15) | 16GB Mac mini (chip not stated), llama.cpp capped at 14GB, Unsloth's 2-bit build, about 100K context at most |

- Left out after checking: a video whose numbers were for Qwen3 4B, not Qwen4; one whose description and narration gave conflicting speeds; and one whose speed numbers could not be confirmed from its description or captions.
- Model size: the model card lists 35B parameters with 3B active, plus a 20B n-gram embedding and 2B MTP, so videos calling it "57B" are adding these up.

---

- **Previous:** [Benchmarks: Qwen4-35B-A3B](../benchmarks/README.md)
- **Next:** back to [Qwen4-35B-A3B on a Mac (24GB to 128GB)](../README.md)
