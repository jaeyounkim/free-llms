# Benchmarks: Qwen4-35B-A3B

For readers who want measured numbers: this repo's own Qwen4-35B-A3B speed runs, how they were taken, and how to run the same test.

- **Checked:** 12/17/26.

- **Source of every number:** measured by this repo (12/16 and 12/17), unless a row links another source.
- **Raw files:** [results/](results/), one set per machine (see each section).
- **Charts and buying advice:** these numbers next to other public results: [05, Which Mac](../docs/05-hardware.md#1-decode-speed).

## Contents

1. [Summary](#1-summary)
2. [Method](#2-method)
3. [Mac: M5 Pro 64GB, Splash 1.8.2](#3-mac-m5-pro-64gb-splash-182)
4. [Compared with public numbers](#4-compared-with-public-numbers)
5. [Run it yourself](#5-run-it-yourself)

## 1. Summary

This repo's own measurement, one request at a time.

| Machine, engine | Decode, short coding prompts |
|---|---|
| M5 Pro 64GB, Splash 1.8.2, DFlash2 draft | 201.1 to 218.1 tok/s |

| Machine, engine | 33K-token prompt: time to first token, prefill |
|---|---|
| M5 Pro 64GB, Splash 1.8.2 | 12.89 to 12.96 s, 2,560 to 2,574 tok/s |

## 2. Method

| Item | This Mac |
|---|---|
| Model | `unsloth/Qwen4-35B-A3B-GGUF`, `UD-Q4_K_M`, revision `3260a77d` |
| Client | Splash's [speed.py](https://github.com/incoai/splash/blob/main/dev/benchmarks/speed.py), revision [dc47951](https://github.com/incoai/splash/blob/dc47951c3e2b778f3acae00dfd598eaa1be59c1b/dev/benchmarks/speed.py), through each engine's OpenAI-compatible API |
| Short case | 16 coding prompts, up to 1,024 tokens out, greedy (temperature 0) |
| Long case | 3 cold requests of a 33K-token prompt (33,167 to 33,172 tokens), 128 tokens out, then the same prompt again (prefix cache) |
| Server | A fresh server for every run |

- **Decode** is mean ± standard error over requests.
- **Time to first token** is the median over requests. **Prefill** is each request's uncached prompt tokens over its time to first token, median over requests.
- Each run tags its prompts with its own nonce, so no run reuses another run's cache.

## 3. Mac: M5 Pro 64GB, Splash 1.8.2

Measured 12/16. Raw files: `results/m5pro-64gb-*`: each run's request log (`.json`), printed table (`.log`) and, for the main runs, a `.meta.json` with the Mac's state and the engine's figures. [m5pro-64gb-setup.txt](results/m5pro-64gb-setup.txt) quotes the install and server log lines behind the setup.

### Setup

| Item | Value |
|---|---|
| Mac | Apple M5 Pro, 20-core GPU, 64GB (`Mac17,8`), macOS 27.2.1 |
| Engine | Splash 1.8.2 (Homebrew), DFlash2 draft on (automatic), KV cache int8 |
| Server | `scripts/splash_start.sh 64 --offline`: `--max-memory 34G --max-context 1M --default-reasoning-effort low --idle-release off` |
| Client | `speed.py` through [scripts/run_bench.sh](../scripts/run_bench.sh) |
| Conditions | AC power, Low Power Mode off, no swap; idle gate passed before every main run (thermal state went from nominal to fair during each); desktop apps open but idle (other processes' summed resident memory about 23GB) |

### Results

Servers A and B are two fresh servers with the same settings; they show the run-to-run spread.

**Short coding prompts, one at a time**

| Run | Decode tok/s |
|---|---|
| Thinking off, server A | 218.1 ± 9.1 |
| Thinking off, server B | 210.4 ± 7.0 |
| Reasoning `high` (replies about 870 tokens) | 202.9 ± 5.9 |
| Reasoning `high`, one lane only | 201.1 ± 6.1 |
| Time to first token (run medians) | 141 to 144 ms |

**Same prompts, four at a time**

| Run | Per request / total tok/s |
|---|---|
| Thinking off, server A | 109.1 ± 5.5 / 349.2 |
| Thinking off, server B | 107.2 ± 3.9 / 353.7 |
| Reasoning `high` | 104.8 ± 4.3 / 369.1 |

**33K-token prompt**

| Measure | Server A / server B |
|---|---|
| Prefill | 2,560 / 2,574 tok/s |
| Time to first token | 12.96 / 12.89 s |
| Decode after it | 182.0 ± 18.4 / 163.1 ± 6.5 tok/s |
| Same prompt again (prefix cache) | 40 ms to first token; 152.8 / 148.4 tok/s decode |

### Engine figures

From Splash's `/status`, before and after each run. Replies differ between runs (each run tags its prompts differently, and Splash's default `--verify-rows auto` does not repeat greedy output), so tok/s moves with the text; the engine's counters move less.

- **Tokens per cycle:** decode output tokens over inferred lane-cycles (output minus accepted draft tokens, as in [incoai/splash#1142](https://github.com/incoai/splash/issues/1142)).
- **Ms per decode batch:** the engine's decode time over its decode batches. It equals ms per lane-cycle only when every batch is one lane.
- Both cover the whole run, warm-up requests included.

| Run | Tokens per cycle (inferred); ms per decode batch |
|---|---|
| Reasoning `high`, one lane only | 5.17; 26.52 ms (all batches one lane) |
| Thinking off, server A / B | 4.99 / 4.88; 30.31 / 29.58 ms (78 / 82% one-lane batches) |
| Reasoning `high`, 1 and 4 lanes | 4.76; 29.88 ms (77% one-lane batches) |

The four main runs' `.meta.json` files come from the first version of `run_bench.sh`: same figures, without the request counts and raw counters the current version adds.

### Extra runs (no fresh server, no idle gate)

Run earlier the same evening on a server that had already served other runs, so read them as indications.

| Run | Result |
|---|---|
| Guide sampling (temperature 1.0, top_p 0.95, top_k 20), short prompts, 32 requests | 194.0 ± 5.1 tok/s: 7% under the 208.3 greedy run on the same server, about two standard errors |
| 128K prompt (2 cold requests, 132,356 and 132,357 tokens, each then repeated) | prefill 2,243 tok/s (median 59.0 s to first token); decode 141.1 ± 6.6 tok/s |
| 256K prompt (1 cold request, 264,914 tokens, then repeated) | prefill 2,036 tok/s (130.1 s to first token); decode 165.1 tok/s over 256 tokens |
| First run of the evening, thinking off | 208.3 ± 5.5 tok/s short; 2,427 tok/s prefill and 148.0 tok/s decode at 33K |

- [incoai/splash#1225](https://github.com/incoai/splash/issues/1225) reports decode halving past 200K tokens on 1.8.1. This one 265K request on 1.8.2 showed no halving; one request is not enough to call it fixed.

## 4. Compared with public numbers

Not this repo's harness: engines, quants, drafts and prompts differ, so compare roughly.

### A 48GB M5 Pro

Community record: [incoai/splash#1142](https://github.com/incoai/splash/issues/1142) (12/9), the 48GB tier's reference in [docs/02](../docs/02-tiers-32-48-64-128.md). An M5 Pro with a 16-core GPU and 48GB, on Splash 1.8.0, default memory settings with `--language-only --no-webui --offline`; its own eight coding prompts, reasoning `high`, greedy, a 1,024-token cap; baseline is the median of four fresh servers.

| Measure | 48GB (#1142) / 64GB (this repo) |
|---|---|
| Coding decode, one lane | 150.6 / 201.1 tok/s |
| Coding, four lanes (total; see note) | 298.8 / 369.1 tok/s |
| Prefill, about 32K | 2,302 / 2,560 to 2,574 tok/s |
| Time to first token, about 32K | 14.2 to 14.4 / 12.9 to 13.0 s |
| Tokens per decode cycle (inferred), one lane | 4.01 / 5.17 |
| Ms per decode cycle, one lane | 26.41 per lane-cycle / 26.52 per decode batch |

- The time per decode cycle is close on both Macs (26.41 against 26.52 ms, counted slightly differently). Most of the 34% one-lane tok/s gap matches the 29% more tokens per cycle, which depends on the prompts (the two use different coding prompts) and on the draft, so do not read the tok/s gap as the hardware gap.
- Client-side prefill at about 32K was 11 to 12% faster on this Mac (20-core against 16-core GPU, and Splash 1.8.2 against 1.8.0).
- Not the same harness: #1142 used Splash's serving clients and eight prompts, and reports four lanes as an aggregate rate per wave; `speed.py` used sixteen prompts and divides the four-lane case's output tokens by that case's wall time.

Other public decode rows: [05, Decode speed](../docs/05-hardware.md#1-decode-speed).

## 5. Run it yourself

### On a Mac with Splash

With zsh, the default Mac shell, run `setopt interactivecomments` first in each Terminal tab. Without it, pasted commands that end in a `#` comment fail.

From `qwen4-35b-a3b/`, with the server running ([01, Step 6](../docs/01-setup-step-by-step.md#step-6-start-the-server)):

```bash
[ -d ~/splash-src ] || git clone --depth 1 https://github.com/incoai/splash ~/splash-src   # speed.py
# In the server's own terminal: Ctrl+C, then scripts/splash_start.sh --offline. Wait for "Ready", then run:
scripts/run_bench.sh my-mac-standard --concurrency 1,4                # thinking off, short prompts and 33K
scripts/run_bench.sh my-mac-reasoning --thinking on --extra-body '{"reasoning_effort":"high"}' --concurrency 1,4 --long-tokens 0
```

- Restart the server between runs (Ctrl+C, start again) so each run starts clean.
- `run_bench.sh` refuses battery power, then waits up to 5 minutes for an idle Mac (thermal state nominal, five consecutive 1 s GPU samples under 15%); if the Mac does not settle, it measures anyway and records the timeout. It then writes the run's JSON, table and `.meta.json` (Mac state, server flags, draft acceptance, engine figures) to `benchmarks/results/`.
- Send no other requests to the server while it runs.

### With llama.cpp on a Mac

`run_bench.sh` measures Splash on a Mac only. For llama.cpp, start `llama-server` with your own flags plus `--port 8080` (add MTP flags for a draft run), then run `speed.py` directly:

```bash
[ -d ~/splash-src ] || git clone --depth 1 https://github.com/incoai/splash ~/splash-src
python3 ~/splash-src/dev/benchmarks/speed.py --engine my-box http://127.0.0.1:8080/v1 --concurrency 1 --nonce my-box --out my-box.json
```

### Add your machine

Put each run's files in `results/` and a section in this page (and its translations) with the same tables.

---

- **Previous:** [05. Which Mac](../docs/05-hardware.md)
- **Next:** [06. References](../docs/06-references.md)
