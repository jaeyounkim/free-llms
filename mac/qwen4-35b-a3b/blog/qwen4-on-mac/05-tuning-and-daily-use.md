# Part 5: Tuning and daily use

For new users with a working setup: the daily routine, the few settings worth changing and when, and how to measure your own speed.

- **Checked:** 12/17/26.

## A normal day (01 Step 9)

Start the server in tab 1 with `scripts/splash_start.sh` from the model folder, and stop it with Ctrl+C. Once the model is downloaded, `scripts/splash_start.sh --offline` starts the installed model without asking Hugging Face, which helps on a plane or a slow connection. If you are the only user and do not need the chat page, the source video's single-user setup serves one request at a time with no web page. All of it: [01, Step 9: Day to day](../../docs/01-setup-step-by-step.md#step-9-day-to-day).

A few things people ask about:

- **Battery.** Low Power Mode still runs well. One community test on a 64GB M5 Pro measured 58.9 tok/s at about 5 W (community, [01, Step 9](../../docs/01-setup-step-by-step.md#step-9-day-to-day)). One machine, one workload.
- **Sleep.** Splash keeps the Mac awake only while a request runs. To stop idle sleep between requests, start it under `caffeinate -i`. Closing the lid still sleeps the Mac.
- **Updates.** `brew update && brew upgrade splash` updates Splash; check [04, Known issues and status](../../docs/04-troubleshooting.md#known-issues-and-status) first. An online start also fetches only the model files that changed upstream.

## Reasoning effort: the one setting worth knowing

The start script sets effort `low` for OpenAI-style clients such as Codex CLI, OpenCode, Hermes, pi and your own code. Claude Code is different: it sends its own thinking setting with each request.

- **An agent keeps failing or retrying:** restart with `EFFORT=high`. Qwen's model card warns that lower effort does not always save time in multi-turn agent work.
- **An agent loops:** stay at `low`.

The reasons, the accepted values and one open report to watch at `high`: [01, Reasoning effort](../../docs/01-setup-step-by-step.md#reasoning-effort).

## When other apps need memory

A browser, an IDE or Docker share the same memory as the model. If Activity Monitor shows yellow or red Memory Pressure, stop Splash and start it again with a lower `MAX_MEMORY`, 2 to 4G below your tier's default ([04, Memory pressure](../../docs/04-troubleshooting.md#memory-pressure)). Your tier's default is in [02, Pick your tier](../../docs/02-tiers-32-48-64-128.md#pick-your-tier).

## Optional flags

Splash has a handful of flags you can add after the start script: how many requests to serve at once, repeatable answers for testing, keeping the per-layer embedding table fully in memory, and how much SSD space the cache may use. Each is described, with its default and the rule for the SSD cache, in [01, Optional flags](../../docs/01-setup-step-by-step.md#optional-flags).

One flag to never add: `--kv-format nvfp4`. With Qwen4 it causes loops in long agent sessions, and the issue is still open ([01, Why 1.8.2](../../docs/01-setup-step-by-step.md#why-182)).

## Where the model files live

Downloads sit in the Hugging Face cache in your home folder. To keep them on an external disk, see [Mac best practices, Model storage on an external disk](../../docs/mac-best-practices.md#model-storage-on-an-external-disk). If you move an existing cache, move the whole `hub` folder, not single files.

## Measure your own speed (01 Step 10)

Numbers from other people's Macs are a hint, not a promise. The repo's `scripts/run_bench.sh` runs Splash's own benchmark client against your server, after waiting for the Mac to go idle (it refuses battery power), and saves the settings next to the result ([01, Step 10](../../docs/01-setup-step-by-step.md#step-10-benchmark-optional)).

For a fair comparison, keep the Mac, the model file and the workload the same, restart the server between runs, and compare decode and prefill separately. How to run it, and this repo's own results to compare with: [benchmarks, Run it yourself](../../benchmarks/README.md#5-run-it-yourself).

## If something went wrong

- **A client cannot reconnect:** check that the server printed `Ready` and that the client still uses port 8000.
- **Memory Pressure is yellow or red:** lower `MAX_MEMORY` by 2 to 4G.
- **A long context fills the disk:** limit the SSD cache or free space ([04, Disk full](../../docs/04-troubleshooting.md#disk-full)).
- **The benchmark will not start on battery:** plug the Mac in; the script refuses battery power ([benchmarks, Run it yourself](../../benchmarks/README.md#5-run-it-yourself)).

Change one thing at a time, only when a symptom asks for it, and keep the server on localhost. Part 6 is the place to go when a symptom does not go away.

---

- **Previous:** [Part 4: Coding agents and apps](04-coding-agents-and-apps.md)
- **Next:** [Part 6: Troubleshooting and alternatives](06-troubleshooting-and-alternatives.md)
