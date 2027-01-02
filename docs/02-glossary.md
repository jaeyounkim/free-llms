[🏠 Home](../README.md) · [◀ Quick start: use a free model in 5 minutes](01-quick-start.md) · [Free chat apps ▶](03-chat-apps.md)

# 📖 Glossary: the words on these pages, in plain English

New to AI tools? Each term has a one-line meaning, why it matters for free models, and the official page it comes from.

> 📑 **On this page:** [🗺️ How the terms connect](#%EF%B8%8F-how-the-terms-connect) · [🔑 Using a model from code](#-using-a-model-from-code) · [📏 How much you get](#-how-much-you-get) · [🔒 Running a model yourself](#-running-a-model-yourself) · [🛡️ Privacy](#%EF%B8%8F-privacy)

## 🗺️ How the terms connect

```mermaid
flowchart TD
    subgraph S1["Using a model from code"]
        AK["API key"] -->|"authenticates requests to"| BU["Base URL"]
    end
    subgraph S2["How much you get"]
        RL["Rate limit"] -->|"counts"| TK["Token"]
        CW["Context window"] -->|"is made of"| TK
    end
    subgraph S3["Running a model yourself"]
        OW["Open weights"] -->|"can be shrunk with"| QZ["Quantization"]
        OW -->|"run locally from a file format such as"| GG["GGUF"]
        MOE["MoE"]
    end
    subgraph S4["Privacy"]
        RT["Router"] -->|"one service and one key for many models"| AK
        OO["Opt-out"]
        ZDR["Zero data retention"]
    end
```

## 🔑 Using a model from code

### API key

- **What it is:** a secret password that lets your script use a provider's model.
- **Why it matters:** most free tiers give you a free key once you sign up.
  - Keep it out of your code: store it as an environment variable, as [Groq's quickstart](https://console.groq.com/docs/quickstart) recommends.
  - macOS and Linux: `export GROQ_API_KEY=your-key`
  - Windows PowerShell: `$env:GROQ_API_KEY="your-key"`. This lasts only for the current window ([Microsoft docs](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_environment_variables)).
- **Where it is used:** [🔌 Free model APIs](06-free-apis.md)

### Base URL

- **What it is:** the web address your tool sends requests to.
- **Why it matters:** many tools work with any provider that copies the OpenAI-style format; you only swap the base URL and the key.
  - Example from [OpenRouter's quickstart](https://openrouter.ai/docs/quickstart): `base_url="https://openrouter.ai/api/v1"`
- **Where it is used:** [⚙️ Base URLs](06-free-apis.md#%EF%B8%8F-base-urls)

## 📏 How much you get

### Token

- **What it is:** the small piece of text a model reads and writes.
  - A token can be a character, part of a word, a whole word, or punctuation ([OpenAI Help Center](https://help.openai.com/en/articles/4936856-understanding-and-counting-tokens)).
  - A token count is not the same as a word count.
  - Rough guide for English: 100 tokens are about 75 words ([same page](https://help.openai.com/en/articles/4936856-understanding-and-counting-tokens)).
- **Why it matters:** many free limits count tokens per minute or per day.

### Context window

- **What it is:** all the text a model can look at when it answers, including the answer itself.
  - [Anthropic's docs](https://platform.claude.com/docs/en/build-with-claude/context-windows) call it the model's "working memory".
- **Why it matters:** a bigger window fits more code or longer documents into one request.

### Rate limit

- **What it is:** a cap on how often you can call the API in a given time.
- **The usual units**, as [Groq lists them](https://console.groq.com/docs/rate-limits):
  - RPM: requests per minute
  - RPD: requests per day
  - TPM: tokens per minute
  - TPD: tokens per day
- **Why it matters:** this is how most free tiers say "how much is free".
  - On Groq, you stop at whichever limit you reach first, and going over returns the error `429 Too Many Requests` ([Groq docs](https://console.groq.com/docs/rate-limits)): wait, then try again.
  - See the limits: ✅ models in [🔐 Private free models](07-private-models.md), every API in [🔌 Free model APIs](06-free-apis.md)

## 🔒 Running a model yourself

### Open weights

- **What it is:** a model whose files anyone can download and run on their own machine.
  - Many are shared on the [Hugging Face Model Hub](https://huggingface.co/docs/hub/en/models-the-hub), a place to host, find and share models.
- **Why it matters:** running it yourself means nothing is sent anywhere (🔒).
- **Where it is used:** [🔒 Run a model on your own machine](10-run-locally.md)

### Quantization

- **What it is:** storing a model's numbers with fewer bits so it needs less memory.
- **Example** from the [Hugging Face docs](https://huggingface.co/docs/transformers/main/en/quantization/overview): an 8B model needs about
  - 16GB for its weights at 16 bits (bf16),
  - 8GB at 8 bits, and
  - 4 to 5GB at 4 bits.
- **The trade-off:** fewer bits cost some accuracy.

### GGUF

- **What it is:** a file format for models that loads and saves quickly, made for running them efficiently ([Hugging Face docs](https://huggingface.co/docs/hub/en/gguf)).
- **Why it matters:** it is the format used by llama.cpp, Ollama and LM Studio, popular tools for running models locally.

### MoE (mixture of experts)

- **What it is:** a model built from many specialized parts ("experts"). Only some of them run for each token ([NVIDIA glossary](https://www.nvidia.com/en-us/glossary/mixture-of-experts/)).
- **Why it matters:** you will see "MoE" next to model names on the local pages. It lets a model be very large without doing all of that work on every token ([same page](https://www.nvidia.com/en-us/glossary/mixture-of-experts/)).

## 🛡️ Privacy

### Router

- **What it is:** one service and one key that reach many models from many providers.
  - Example: [OpenRouter](https://openrouter.ai/docs/quickstart), a "unified API for hundreds of AI models".
- **Why it matters:** two privacy policies apply, the router's and the provider's.
- **Where it is used:** [🔀 Free models through routers](08-routers.md)

### Opt-out

- **What it is:** a setting you switch off so your chats are not used for training.
  - Example: the History setting in Gemini Apps. When it is off, future chats are not used for training, unless you send feedback ([Gemini Apps Privacy Hub](https://support.google.com/gemini/answer/13594961)).
  - New chats are still saved for around 2 months, even with History off ([same page](https://support.google.com/gemini/answer/13594961)).
  - Switching it off does not erase the past: chats already reviewed by humans are kept for up to 3 years ([same page](https://support.google.com/gemini/answer/13594961)).
- **Why it matters:** 🟡 services train on your data until you opt out.
- **How:** [🔧 Privacy settings](17-privacy-settings.md)

### Zero data retention (ZDR)

- **What it is:** an arrangement where the provider does not keep your prompts and answers in storage after replying.
  - Anthropic's wording: ZDR stops them "from being stored at rest after the API response is returned, except where needed to comply with law or combat misuse" ([Claude API docs](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention)).
- **Why it matters:** it is not the same as opting out of training, and you should not assume a free tier has it.
  - For the Claude API, you ask Anthropic's sales team for it ([same page](https://platform.claude.com/docs/en/manage-claude/api-and-data-retention)).

## 📚 Sources

Every public page this section cites, opened and checked:

1. <https://console.groq.com/docs/quickstart>
2. <https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_environment_variables>
3. <https://openrouter.ai/docs/quickstart>
4. <https://help.openai.com/en/articles/4936856-understanding-and-counting-tokens>
5. <https://platform.claude.com/docs/en/build-with-claude/context-windows>
6. <https://console.groq.com/docs/rate-limits>
7. <https://huggingface.co/docs/hub/en/models-the-hub>
8. <https://huggingface.co/docs/transformers/main/en/quantization/overview>
9. <https://huggingface.co/docs/hub/en/gguf>
10. <https://www.nvidia.com/en-us/glossary/mixture-of-experts/>
11. <https://support.google.com/gemini/answer/13594961>
12. <https://platform.claude.com/docs/en/manage-claude/api-and-data-retention>

---

[🏠 Home](../README.md) · [◀ Quick start: use a free model in 5 minutes](01-quick-start.md) · [Free chat apps ▶](03-chat-apps.md)

<sub>Last updated 1/2/27. Public sources only.</sub>
