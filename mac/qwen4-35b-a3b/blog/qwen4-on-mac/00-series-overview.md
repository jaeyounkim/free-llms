# Part 0: Series overview

For new users deciding whether to start: what this series builds, what you need, and how you will know it worked.

- **Checked:** 12/17/26.

## Where this series takes you

You start with a Mac and end with Qwen4-35B-A3B running on it: a local server, a chat page in your browser, and, if you want one, a coding agent that talks to that server instead of a cloud service. The model runs on your Mac and answers at `http://127.0.0.1:8000` ([model README, What you get](../../README.md#what-you-get)).

By the end of [Part 3](03-first-run.md) you will have tested the model through its local API. Parts 4 to 6 connect your tools, turn the setup into a daily habit, and cover what to do when something breaks.

## What you need

- **A recent Mac.** Splash, the engine this series uses, needs an M3 or newer chip and macOS 26.4 or newer.
- **Memory.** 24GB at minimum, 32GB or more recommended.
  - Smaller Macs are not stuck: [03. Alternative engines](../../docs/03-alternatives.md) lists a llama.cpp `UD-IQ4_XS` file for 24GB ([Download](../../docs/03-alternatives.md#download)) and LiteRT-LM builds for 16GB ([LiteRT-LM](../../docs/03-alternatives.md#litert-lm)).
- **Disk.** About 70GB free on every tier (this repo's estimate), for the first download plus Splash's SSD cache.
- **Access.** Everything referenced in this series (scripts, configs, docs) is in this guide's `mac/qwen4-35b-a3b/` folder, public and free to use.
- **Comfort with Terminal.** You will paste commands and install software with Homebrew.

The exact checks: [01, Step 0: Check your Mac](../../docs/01-setup-step-by-step.md#step-0-check-your-mac). An M1 or M2 Mac, or macOS older than 26.4, goes straight to [Part 6](06-troubleshooting-and-alternatives.md).

## The parts

- [Part 1](01-why-local-and-which-mac.md): why this model fits on a Mac, and which route fits yours.
- [Part 2](02-install.md): a checked Mac and Splash installed.
- [Part 3](03-first-run.md): the server running and a passing smoke test.
- [Part 4](04-coding-agents-and-apps.md): a coding agent, another app or your own Python connected.
- [Part 5](05-tuning-and-daily-use.md): daily start and stop, the settings worth knowing, and measuring your speed.
- [Part 6](06-troubleshooting-and-alternatives.md): fixes, other engines and uninstalling.

## How long it takes

Parts 2 and 3 take about 15 minutes of hands-on work, plus a download of about 37GB ([01, Before you start](../../docs/01-setup-step-by-step.md#before-you-start)). How long the download takes depends on your connection.

## How you will know it worked

At the end of Part 3:

- The server tab prints `Ready`.
- The smoke test ends with `PASS`.
- `http://127.0.0.1:8000` opens Splash's chat page.

If something fails along the way, [Part 6](06-troubleshooting-and-alternatives.md) has the short version and [04. Troubleshooting](../../docs/04-troubleshooting.md) has every fix.

---

- **Previous:** [Blog index](../README.md)
- **Next:** [Part 1: Why local, and which Mac you have](01-why-local-and-which-mac.md)
