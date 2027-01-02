# Part 1: Why local, and which Mac you have

For new users before installing anything: why a 35B model runs on a Mac at all, what your Mac's memory and chip mean for it, and which route to take.

- **Checked:** 12/17/26.

## Why this model fits on a Mac

Qwen4-35B-A3B is a Mixture of Experts model: 35B parameters in total, but only about 3B are used for each token. That is why it decodes fast. It also brings a native 1M-token context, vision input, and thinking and non-thinking modes ([model README, What you get](../../README.md#what-you-get)).

The engine does the rest. Splash keeps what fits in memory and streams the remainder (routed experts, the per-layer embedding table, old KV cache) from the SSD. One setting, `--max-memory`, fits the same model to a 24GB or a 128GB Mac; smaller budgets trade speed for fitting at all ([01, Before you start](../../docs/01-setup-step-by-step.md#before-you-start)).

## Memory, bandwidth, quantization, disk

Four ideas explain almost everything in later parts:

- **Memory decides what fits.** The GPU runs the model from the same RAM that macOS and your apps use.
- **Memory bandwidth decides speed.** A Pro or Max chip matters as much as RAM size ([05, Memory bandwidth](../../docs/05-hardware.md#2-memory-bandwidth)).
- **Quantization trades quality for size.** This series uses Unsloth's 4-bit `UD-Q4_K_M` file, the one Splash plans for.
- **Disk holds the download and the cache.** The first start downloads about 37GB, and Splash can also keep cache on the SSD.

## Find your tier

Your memory size picks a tier, and the tier sets `--max-memory` and `--max-context`. You do not need to choose by hand: the preflight script in [Part 2](02-install.md) reports your tier, and the start script in [Part 3](03-first-run.md) applies it.

- The table, the expected speed and the caveats for each size from 24GB to 128GB: [02, Pick your tier](../../docs/02-tiers-32-48-64-128.md#pick-your-tier).
- Between two sizes? The scripts pick the highest tier not above your Mac's memory.

Memory size is not a speed prediction. Two examples from the docs show why:

- **32GB:** the source video's presenter computed 60 to 75 tok/s for a 32GB M6 Mac mini on a 24GB budget. It is an estimate from bandwidth, not a measurement ([06, 32GB Mac mini](../../docs/06-references.md#32gb-mac-mini-1715)).
- **48GB:** a community report measured about 150 tok/s for one coding answer on an M5 Pro 48GB ([02, 48GB](../../docs/02-tiers-32-48-64-128.md#48gb)). One workload, one machine.

## Shopping, or comparing machines

The fastest public number for this model is a Mac Studio with M5 Ultra: 378 tok/s on Splash 1.8.1 (community), and 162 tok/s on the same Mac with llama.cpp b13044 and MTP (community). The charts and the pick table: [05, Pick in one look](../../docs/05-hardware.md#pick-in-one-look) and [05, Decode speed](../../docs/05-hardware.md#1-decode-speed).

## Why Splash

Splash ships a ready-made plan for this model, an OpenAI- and Anthropic-compatible API, a chat page, and one-command launchers for the coding agents in [Part 4](04-coding-agents-and-apps.md) ([01, Before you start](../../docs/01-setup-step-by-step.md#before-you-start)).

It also won every workload in the source video's same-Mac test against oMLX (community; Splash 1.7.7 against oMLX 0.8.5, both since updated). The numbers: [06, Engine benchmark](../../docs/06-references.md#engine-benchmark-500). Reports from other Macs and settings are useful, but they do not compare one to one with that test.

## Pick your route

- **M3 or newer, macOS 26.4 or newer, 24GB or more:** continue to [Part 2](02-install.md) with Splash.
- **M1 or M2, or macOS older than 26.4:** Splash does not run. Use llama.cpp, introduced in [Part 6](06-troubleshooting-and-alternatives.md).
- **Under 24GB:** below Splash's recommendation. [03, When to leave Splash](../../docs/03-alternatives.md#when-to-leave-splash) points 16GB Macs to LiteRT-LM. Whatever you run, the docs advise against 2-bit files for agent work ([01, Flags the start script sets](../../docs/01-setup-step-by-step.md#flags-the-start-script-sets)).

You are ready for Part 2 when you can name your chip, your memory tier, and your route. Not sure of the chip or macOS version? Part 2 starts by checking them.

---

- **Previous:** [Part 0: Series overview](00-series-overview.md)
- **Next:** [Part 2: Install](02-install.md)
