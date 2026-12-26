# Part 4: Coding agents and apps

For new users with a running server: how to point a coding agent, another app or your own Python at it, and what to know about each.

- **Checked:** 12/17/26.

## Before you start

Keep the server from Part 3 running in Terminal tab 1 and use tab 2 for everything here. A quick check that the API answers: `curl -s http://127.0.0.1:8000/v1/models` prints JSON with the model's id. Note that id; apps ask for it.

Everything in this part is [01, Step 8: Connect agents and apps](../../docs/01-setup-step-by-step.md#step-8-connect-agents-and-apps), told as a story. The commands are there.

## A coding agent, in one command

This is the part that feels like magic. Splash ships a launcher for each supported agent: Claude Code, Codex CLI, OpenCode, Hermes and pi. You install the agent once, then start it with `splash claude`, `splash codex` and so on. The launcher points the agent at your local server and sets its context length to your tier; there is nothing else to configure. Arguments pass through, so `splash codex resume --last` works.

- Install commands and launcher details: [01, Coding agents](../../docs/01-setup-step-by-step.md#coding-agents).
- **Context:** coding agents need about 100K tokens of context, according to Splash's performance docs, and every tier gives at least 128K ([01, Coding agents](../../docs/01-setup-step-by-step.md#coding-agents)).
- **Claude Code against a server other than Splash**, such as llama.cpp or LM Studio: [Mac best practices, Claude Code with a local server](../../docs/mac-best-practices.md#claude-code-with-a-local-server).

You know it works when the agent opens without a connection error and answers a prompt while tab 1 keeps running.

## Hermes and very long sessions

Long Hermes sessions can fill the context. Adding a compression threshold to its Splash profile makes it summarize before that happens. The source video's presenter summarizes at 0.8 on a 64GB Mac, just before the point where its in-memory cache runs out; smaller Macs use a lower value. The block to add and the value per tier: [01, Hermes compression](../../docs/01-setup-step-by-step.md#hermes-compression).

## Any other OpenAI-compatible app

Most chat apps and editor plugins can talk to an OpenAI-compatible server. Give them the base URL `http://127.0.0.1:8000/v1` and the model id from `/v1/models`. If an app insists on an API key, any string works unless you turned authentication on ([01, Any other OpenAI-compatible tool](../../docs/01-setup-step-by-step.md#any-other-openai-compatible-tool)).

Three habits from the same section save trouble later:

- **Keep the start of every request identical** (system prompt, tool list, then the conversation). Splash reuses earlier work only when the beginning matches.
- **Malformed tool arguments?** Mark the tool `"strict": true` and Splash forces its arguments to match the schema.
- **Thinking off** takes `reasoning_effort: "off"` plus Qwen's thinking-off sampling, sent per request; the server's defaults are for thinking mode ([01, Flags the start script sets](../../docs/01-setup-step-by-step.md#flags-the-start-script-sets)).

## Keep it on your Mac

Splash listens only on `127.0.0.1`, with no API key unless you set one. Leave it that way. To use it from another computer, an SSH tunnel is safer than opening the port to your network. The defaults for every engine and the safe way to share one: [Mac best practices, Privacy and auth](../../docs/mac-best-practices.md#privacy-and-auth).

## From your own Python

macOS ships Python 3.9, which is too old for the current `openai` package, so the guide installs Homebrew's Python in a small virtual environment and runs a short script that asks the model to explain MoE models in two sentences. Copy it from [01, From your own code (Python)](../../docs/01-setup-step-by-step.md#from-your-own-code-python). For faster answers without thinking, add `reasoning_effort="off"` to the request.

## Answers in Korean or other languages

If you work in Korean or another non-English language, answers can drift into Chinese characters. There are fixes, lightest first, in [04, Chinese characters in answers](../../docs/04-troubleshooting.md#chinese-characters-in-answers); [Part 6](06-troubleshooting-and-alternatives.md) explains why it happens.

## If something went wrong

- **`curl` cannot reach `/v1/models`:** go back to Part 3 and check that tab 1 still runs the server.
- **An agent reports a connection error:** start it through its `splash` launcher, not directly.
- **Python says `openai` is missing:** run the `pip install openai` line from 01 again.
- **A long agent session loops or slows down:** [Part 5](05-tuning-and-daily-use.md), then [Part 6](06-troubleshooting-and-alternatives.md).

One server now serves your agent, your apps and your code. Part 5 turns it into a daily routine.

---

- **Previous:** [Part 3: First run](03-first-run.md)
- **Next:** [Part 5: Tuning and daily use](05-tuning-and-daily-use.md)
