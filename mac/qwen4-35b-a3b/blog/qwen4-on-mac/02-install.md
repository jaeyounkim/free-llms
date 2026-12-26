# Part 2: Install

For new users ready to set up: checking the Mac, installing the tools, getting this guide and installing Splash, step by step with links to the exact commands.

- **Checked:** 12/17/26.

## What happens in this part

You will run six short steps from the setup guide, 01 Steps 0 to 5. The commands live in [01. Step-by-step Mac setup](../../docs/01-setup-step-by-step.md); this part tells you what each one is for and what to look for. Parts 2 and 3 together take about 15 minutes of hands-on work, plus the first download in Part 3.

Have ready: your Mac login password (Homebrew asks for it). The scripts, configs and docs this part refers to are in this guide's [`mac/qwen4-35b-a3b/`](../../README.md) folder; you get it in the "Get this guide" section below. No account is needed.

## Check your Mac (01 Step 0)

Apple menu > About This Mac shows the chip, memory and macOS version. If you prefer Terminal, 01 gives four one-line checks for the chip, memory, macOS version and free disk.

What you need, in short: an M3 or newer chip, macOS 26.4 or newer, 24GB of memory at minimum (32GB or more recommended), and about 70GB free on every tier. The full list: [01, Step 0](../../docs/01-setup-step-by-step.md#step-0-check-your-mac). An M1 or M2, or an older macOS, goes to [Part 6](06-troubleshooting-and-alternatives.md).

## Open Terminal (01 Step 1)

Press Cmd+Space, type `Terminal` and press Return. You will keep two tabs open from here on: one runs the server, the other runs everything else. Cmd+T opens the second tab ([01, Step 1](../../docs/01-setup-step-by-step.md#step-1-open-terminal)).

## Install Homebrew (01 Step 2)

Homebrew is the package manager that installs everything else. If `brew --version` already prints a version, skip ahead.

Otherwise paste the installer line from [01, Step 2](../../docs/01-setup-step-by-step.md#step-2-install-homebrew). It may also install Apple's Command Line Tools, which include `git`. When it finishes, it prints "Next steps": run the lines it prints, then check that `brew --version` works.

## Get this guide (01 Step 3)

Download `scripts/`, `configs/hermes-config.yaml` and `docs/` into a folder named `qwen4-35b-a3b`, and `cd` into it ([01, Step 3](../../docs/01-setup-step-by-step.md#step-3-get-these-scripts)).

Every later command runs from `qwen4-35b-a3b`. In a new Terminal tab, `cd` there first.

## Run the preflight check (01 Step 4)

`scripts/preflight.sh` only reads your Mac; it changes nothing. It prints your chip, memory, macOS version, free disk, your tier and the exact start command for it, and ends with a status line ([01, Step 4](../../docs/01-setup-step-by-step.md#step-4-run-the-preflight-check)):

- `Status: ok`: continue.
- `Status: low_disk`: free some space and run it again. It checks for about 70GB on every tier.
- `Status: splash_unsupported`: your Mac cannot run Splash; use [Part 6](06-troubleshooting-and-alternatives.md).

## Install Splash (01 Step 5)

Splash installs from its Homebrew tap with `brew install incoai/tap/splash`. Check with `splash --version`: it should print 1.8.2 or newer. Already installed? `brew update && brew upgrade splash` ([01, Step 5](../../docs/01-setup-step-by-step.md#step-5-install-splash-182)).

Why at least 1.8.2: 1.8.1 slowed decode past 200k tokens, and a 12/15 retest on 1.8.2 found it fixed. The reasons in full, and the one flag to never add, are in [01, Why 1.8.2](../../docs/01-setup-step-by-step.md#why-182); the live issue status is in [04, Known issues and status](../../docs/04-troubleshooting.md#known-issues-and-status). The source video ran 1.7.7; if you want that setup, see [04, Going back to 1.7.7](../../docs/04-troubleshooting.md#going-back-to-177).

## If something went wrong

- `brew: command not found`: run Homebrew's "Next steps" lines, then open a new Terminal tab.
- Preflight is not `ok`: follow its status line above.
- `splash --version` is older than 1.8.2: `brew update && brew upgrade splash`.

When `brew --version` and `splash --version` both work and preflight says `ok`, you are ready to start the server.

---

- **Previous:** [Part 1: Why local, and which Mac you have](01-why-local-and-which-mac.md)
- **Next:** [Part 3: First run](03-first-run.md)
