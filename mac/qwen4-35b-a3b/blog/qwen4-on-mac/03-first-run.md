# Part 3: First run

For new users starting the model for the first time: what the start script does, what the first download is, and how to confirm the server works.

- **Checked:** 12/17/26.

## Before you start

You need Part 2 finished (Splash 1.8.2 or newer, preflight `ok`), two Terminal tabs in `qwen4-35b-a3b`, and about 70GB free. Plan some time for the first download: about 37GB, at whatever speed your connection gives.

## Start the server (01 Step 6)

In Terminal tab 1, run `scripts/splash_start.sh` ([01, Step 6](../../docs/01-setup-step-by-step.md#step-6-start-the-server)).

The script reads your Mac's memory, picks your tier and starts Splash with that tier's `--max-memory` and `--max-context`. You do not pass anything; the values per tier are in [02, Pick your tier](../../docs/02-tiers-32-48-64-128.md#pick-your-tier).

On the first start, Splash downloads the model, its per-layer embedding table, the vision projector and the draft model into the Hugging Face cache, `~/.cache/huggingface/hub`. Later starts reuse it. Short on internal disk? You can point the cache at an external disk before the first start: [Mac best practices, Model storage on an external disk](../../docs/mac-best-practices.md#model-storage-on-an-external-disk).

Wait for `Ready`. Then leave this tab alone: closing it or pressing Ctrl+C stops the server.

## What the script set for you

You do not need to change anything today, but it helps to know what is behind the defaults. The full list, each with its reason, is [01, Flags the start script sets](../../docs/01-setup-step-by-step.md#flags-the-start-script-sets). The short story:

- **The model file** is Unsloth's 4-bit `UD-Q4_K_M`. On Unsloth's accuracy test it scores close to the full-precision model (official, [06, Quant accuracy](../../docs/06-references.md#quant-accuracy-812)).
- **The memory cap** keeps the model inside a budget and streams the rest from the SSD. In the source video, a 64GB Mac without a cap swapped on a very long input; with the cap it did not ([06, The presenter's launch script](../../docs/06-references.md#the-presenters-launch-script-1128)).
- **Reasoning effort** defaults to `low` for most clients; [Part 5](05-tuning-and-daily-use.md) covers when to change it.
- **The model stays loaded** while the server runs, and sampling follows Qwen's thinking-mode settings.
- **4-bit, not 2-bit.** On a long coding-agent task in the source video, the 2-bit score collapsed while short benchmarks hid it ([06, Quant accuracy](../../docs/06-references.md#quant-accuracy-812)).

Other apps open, or a different port? The script reads a few environment overrides, such as `MAX_MEMORY` and `PORT`, and passes extra flags through to Splash ([01, Step 6](../../docs/01-setup-step-by-step.md#step-6-start-the-server)).

## Test it (01 Step 7)

In Terminal tab 2, run `WAIT=3600 scripts/smoke_test.sh` ([01, Step 7](../../docs/01-setup-step-by-step.md#step-7-smoke-test)). `WAIT=3600` lets it wait up to an hour, in case the first download is still running. It asks the model for a short reply and prints `PASS` on its last line.

Then open `http://127.0.0.1:8000` in your browser: that is Splash's built-in chat page.

While the model answers, open Activity Monitor > Memory. Memory Pressure should stay green. If it turns yellow or red, stop the server and restart it with a lower cap ([04, Memory pressure](../../docs/04-troubleshooting.md#memory-pressure)).

## If something went wrong

- **No `Ready` yet:** the first download is probably still running. Leave tab 1 alone.
- **Smoke test times out:** check that tab 1 is still running, then run the test again with `WAIT=3600`.
- **Disk fills up:** free space or move the cache ([04, Disk full](../../docs/04-troubleshooting.md#disk-full)).
- **Anything else:** read the error in tab 1 and continue with [Part 6](06-troubleshooting-and-alternatives.md).

When the test prints `PASS`, your Mac is serving Qwen4 at `127.0.0.1:8000`. Part 4 connects something useful to it.

---

- **Previous:** [Part 2: Install](02-install.md)
- **Next:** [Part 4: Coding agents and apps](04-coding-agents-and-apps.md)
