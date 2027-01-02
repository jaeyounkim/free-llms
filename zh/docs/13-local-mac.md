[🏠 首页](../README.md) · [◀ 在 AMD（Radeon、Ryzen AI）上运行模型](12-local-amd.md) · [在你的工具里使用本地模型 ▶](14-local-tools.md)

# 🍎 在 Mac（Apple 芯片）上运行模型

面向新手的指南，教你在自己的 Mac 上运行开放权重（open weights）语言模型，不需要云账号，也不按 token 付费。内容包括检查你的硬件、安装推理引擎、设置内存限制，以及让服务器保持私密。

> 🧭 本页属于[在自己的电脑上运行模型](10-run-locally.md)系列。同系列：[NVIDIA](11-local-nvidia.md) · [AMD](12-local-amd.md) · [Mac](13-local-mac.md) · [连接你的工具](14-local-tools.md) · [Qwen4 速度：AMD 对比 NVIDIA 迷你主机](15-qwen4-on-pcs.md)

版本核对于 12/29/26。版本和价格变化很快，使用前请重新核对来源链接里的数字。

> 📑 **本页内容：** [1. 检查你的芯片、内存和 macOS 版本](#1-检查你的芯片内存和-macos-版本) · [2. 安装 Homebrew](#2-安装-homebrew) · [3. 选择一个引擎](#3-选择一个引擎) · [4. 适用于所有引擎的设置](#4-适用于所有引擎的设置) · [5. 提供兼容 OpenAI 的接口，保持绑定在 127.0.0.1](#5-提供兼容-openai-的接口保持绑定在-127001) · [6. 故障排查](#6-故障排查) · [7. Thunderbolt 5：让一个模型跨多台 Mac 运行](#7-thunderbolt-5让一个模型跨多台-mac-运行) · [8. 在 Mac 上跑 Qwen4-35B-A3B](#8-在-mac-上跑-qwen4-35b-a3b) · [9. 该买哪款 Mac？](#9-该买哪款-mac) · [10. 费用：本地 Mac 电费对比云端 API](#10-费用本地-mac-电费对比云端-api) · [11. 实战案例：本地模型加 Codex 做内容生成](#11-实战案例本地模型加-codex-做内容生成)

## 1. 检查你的芯片、内存和 macOS 版本

Apple menu（苹果菜单）> System Settings（系统设置）> General（通用）> About（关于本机），可以看到你的芯片、内存和 macOS 版本（[Apple 支持，查看 Mac 的关于本机设置](https://support.apple.com/guide/mac-help/view-about-settings-mchlea7173f3/mac)）。

或者把下面这些粘贴到终端里（参考 [sysctl](https://ss64.com/mac/sysctl.html) 和 [sw_vers](https://ss64.com/mac/sw_vers.html)）：

Mac 默认的 shell 是 zsh，请先在每个终端标签页里运行 `setopt interactivecomments`。否则粘贴带 `#` 注释的命令会报错。

```bash
sysctl -n machdep.cpu.brand_string                      # chip, e.g. Apple M4 Pro
echo "$(( $(sysctl -n hw.memsize) / 1073741824 ))GB RAM"
sw_vers -productVersion                                 # macOS version
df -h ~ | tail -1                                        # free disk (Avail column)
```

### 按统一内存（unified memory）划分的选型指南（社区）

![按下方选型表给出的、各模型所需的统一内存，紧张够用与舒适够用两种情形](../images/p13_sizing.png)

Apple 芯片 Mac 使用 CPU 和 GPU 共享的统一内存（unified memory），所以你的总内存就是模型大小的实际上限：macOS 的压缩和交换（swap）或许能让一个勉强够用的模型启动，但它们代替不了足够的内存（[AI on Mac](https://ai-on-mac.com/articles/unified-memory-mac-en/)）。一份社区整理的选型指南（并非 Apple 或引擎官方来源）给出了大致档位（[AI on Mac，统一内存需要多少](https://ai-on-mac.com/articles/unified-memory-mac-en/)，最后复核于 11/3/26）：

| 统一内存 | 大致能跑什么（社区） |
|---|---|
| 16GB | Q4/Q5 量化（quantization）的 7B-8B 模型，短到中等上下文 |
| 24-32GB | Q4 量化的 12B-32B：综合体验最好的起步档位 |
| 48-64GB | 许多 32B 负载；64GB 跑 70B Q4 需要针对具体模型核实 |
| 96-128GB+ | 更高精度的 70B、Q4 的 100B-120B、长上下文 |

同一篇文章还给出了针对具体模型的规划估算值（是计算出来的，不是实测）（[同一来源](https://ai-on-mac.com/articles/unified-memory-mac-en/)）：

- "紧张（Tight）"指 8K 上下文，给 macOS 和少量其他应用留约 5GB。
- "舒适（Comfortable）"指 32K 上下文，给应用预留 8GB，且内存占用最高不超过 85%。

| 模型（Q4 权重） | 紧张够用 / 舒适够用 |
|---|---|
| Qwen 3.5 9B（5.1GB） | 16GB / 24GB |
| Gemma 4 12B（6.8GB） | 16GB / 24GB |
| gpt-oss 20B MoE（11.9GB） | 24GB / 32GB |
| Qwen 3.8 27B（15.4GB） | 24GB / 36GB |
| Gemma 4 31B（17.5GB） | 32GB / 48GB |
| Qwen 3.6 35B-A3B MoE（19.9GB） | 32GB / 48GB |
| Llama 3.1 70B（39.9GB） | 64GB / 96GB |

经验法则（社区，依据同一来源的定义）：

- 按量化后的文件大小，加上你所用上下文长度需要的 KV 缓存来预算内存。
- 然后再留出约 5GB（紧张）到 8GB（舒适）给 macOS 和你的其他应用。

## 2. 安装 Homebrew

下面大多数引擎都通过 Homebrew 安装。如果 `brew --version` 已经能用，可以跳过这一步。

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

- 直接从 [Homebrew 官网](https://brew.sh)复制这条命令粘贴到终端（Cmd+Space，输入 `Terminal`，回车）。
- 它会要求输入你的 Mac 密码，并可能安装 Apple 的 Command Line Tools（[install.sh](https://github.com/Homebrew/install/blob/HEAD/install.sh)）。
- 装完后会打印 "Next steps"。按它显示的内容执行；在 zsh 下大致是这样：

```bash
echo >> ~/.zprofile
echo 'eval "$(/opt/homebrew/bin/brew shellenv zsh)"' >> ~/.zprofile
eval "$(/opt/homebrew/bin/brew shellenv zsh)"
brew --version
```

在安装或排查其他问题之前，先让 Homebrew 保持最新：

```bash
brew update && brew upgrade
```

## 3. 选择一个引擎

截至 12/29/26 的当前稳定版本：

| 引擎 | 最新版本 |
|---|---|
| [Ollama](https://github.com/ollama/ollama/releases) | v0.40.26（12/23/26） |
| [LM Studio](https://lmstudio.ai/changelog/lmstudio) | 0.4.32（12/19/26） |
| [llama.cpp](https://github.com/ggml-org/llama.cpp/releases) | v1.2.0（12/16/26）；每日的 `b*` 构建是预发布版 |
| [mlx-lm](https://github.com/ml-explore/mlx-lm/releases) | v0.32.2（10/15/26，之后没有更新版本） |
| [Splash](https://github.com/incoai/splash/releases) | 1.9.3（12/28/26） |
| [oMLX](https://github.com/jundot/omlx/releases) | v0.8.9（12/23/26） |

**KQuant** 是一种更新的 4-bit MLX 量化（quantization）方法，它针对原始权重测量并纠正量化误差，而不是盲目量化：一份模型卡显示其 KL 散度（KL-divergence）为 0.067，而标准 4-bit 是 0.249（与未量化模型的接近程度约为其 3.7 倍），同时把一个示例模型从 110.62GB 压缩到 105.20GB。多个独立的 MLX 量化方（pipenetwork、TensorFold、airagrp）都描述了相同的技术。[Qwen3.8-Flash-Next-MLX 模型卡](https://huggingface.co/nace-ai/Qwen3.8-Flash-Next-MLX)，在 [Jaevis Buildlog 的 11/13/26 短视频](https://www.youtube.com/watch?v=Pge7v5fjxfw)里有介绍（Jaevis Buildlog，11/13/26）。

这些引擎要求的最低 macOS 版本（在第 1 节查看你的版本）：

| 引擎 | 要求 |
|---|---|
| Ollama 应用 | macOS 14 或更新版本（[Ollama macOS 文档](https://github.com/ollama/ollama/blob/main/docs/macos.mdx)） |
| LM Studio | Apple 芯片，macOS 14.0 或更新版本；建议 16GB+ 内存；不支持 Intel Mac（[系统要求](https://lmstudio.ai/docs/app/system-requirements)） |
| MLX（mlx-lm 的底层框架），通过 pip 安装 | Apple 芯片，macOS 15.0 或更新版本，Python 3.11 或更新版本（[MLX 安装文档](https://ml-explore.github.io/mlx/build/html/install.html)） |
| Splash | M3 或更新芯片，macOS 26.4 或更新版本（[README](https://github.com/incoai/splash)） |
| oMLX | Apple 芯片，macOS 15.0 或更新版本（[README](https://github.com/jundot/omlx)） |

Homebrew 为 macOS 15 及更新版本提供现成的 Apple 芯片版 Ollama 构建（[formulae.brew.sh](https://formulae.brew.sh/formula/ollama)）。在 macOS 14 上，请使用从 [ollama.com/download](https://ollama.com/download) 下载的 Ollama 应用，不要用 `brew install`。

不确定该选哪个？见本节末尾的[哪个引擎最快？](#哪个引擎最快)。

### Ollama

上手最简单：一个二进制文件、一个模型库、一个兼容 OpenAI 的服务器（[OpenAI 兼容性文档](https://github.com/ollama/ollama/blob/main/docs/api/openai-compatibility.mdx)）。

```bash
brew install ollama
ollama serve
```

保持这个窗口开着，然后在第二个终端窗口里（Cmd+N）：

```bash
ollama run qwen3.8
```

- `qwen3.8` 是 27B 模型，下载大小 18 到 19GB（[Ollama library](https://ollama.com/library/qwen3.8)）。对 16GB 的 Mac 来说太大了。
- 在 16GB 上，请改为运行 `ollama run qwen3.5:9b`，下载大小 6.6 到 7.6GB（[Ollama tags](https://ollama.com/library/qwen3.5/tags)）。
- 在 32GB 或更大内存的 Mac 上，可以试试 Meta 的 Muse Glimmer 1.5，用于编程和智能体任务：`ollama run muse-glimmer-1.5`，下载大小 19GB，Apache 2.0 许可证（[Ollama library](https://ollama.com/library/muse-glimmer-1.5)）。
- 更想用应用而不是 Homebrew？从 [ollama.com/download](https://ollama.com/download) 下载并打开 `ollama.dmg`，把 Ollama 拖到 Applications（应用程序）文件夹。它启动时会检查是否有 `ollama` 命令。如果没有，应用会请求你授权，把命令链接到 `/usr/local/bin`（[Ollama macOS 文档](https://docs.ollama.com/macos)）。

- 从 [v0.40.0](https://github.com/ollama/ollama/releases/tag/v0.40.0) 起，在 Apple 芯片上，MLX 运行时支持的模型架构会自动用 MLX 运行。发布说明把这个特性称为 "Models run on MLX on Apple Silicon by default（模型默认在 Apple 芯片上用 MLX 运行）"。
- v0.40.23（12/14/26）让 Qwen4、Qwen3.8 Flash Next、Qwen 3.6 和 Qwen 3.5 在 Apple 芯片上跑得更快，详见其[发布说明](https://github.com/ollama/ollama/releases/tag/v0.40.23)。
- v0.40.24（12/17/26）修复了在 Apple 芯片上加载带草稿模型（draft model）的 Qwen4 时的崩溃问题，并改进了 macOS 上的内存跟踪，详见其[发布说明](https://github.com/ollama/ollama/releases/tag/v0.40.24)。
- v0.40.26（12/23/26）让 Claude Code 在 MLX 运行器上响应更快，并修复了 macOS 安装脚本在某些系统上无法启动 Ollama 的问题，详见其[发布说明](https://github.com/ollama/ollama/releases/tag/v0.40.26)。
- 默认绑定地址是 `127.0.0.1:11434`（[Ollama 常见问题](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)）。用 `OLLAMA_HOST` 环境变量可以更改；除非你需要局域网访问，否则不要改动它。
- 用 `OLLAMA_CONTEXT_LENGTH` 设置上下文窗口（context window），例如 `OLLAMA_CONTEXT_LENGTH=8192 ollama serve`（[同一常见问题文档](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)）。
- 模型存放在 `~/.ollama/models`；设置 `OLLAMA_MODELS` 可以换到别的文件夹（[同一常见问题文档](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)）。

### LM Studio

一个带模型浏览器、内置兼容 OpenAI 服务器的桌面应用（[LM Studio 开发者文档](https://lmstudio.ai/docs/developer/openai-compat)）。LM Studio 官方说它"with MLX and llama.cpp under the hood（底层用的是 MLX 和 llama.cpp）"（[lmstudio.ai](https://lmstudio.ai)）。

- 从 [lmstudio.ai](https://lmstudio.ai) 下载，像安装普通 Mac 应用一样安装。
- 首次运行：在应用内搜索里选一个模型，选择 MLX 或 GGUF（llama.cpp）版本构建，然后下载。
- 本地服务器默认只绑定 localhost。打开 "Serve on Local Network（在局域网提供服务）"会把绑定地址改成非 localhost；LM Studio 官方文档建议开启这个选项时同时打开身份验证（[Serve on network 文档](https://lmstudio.ai/docs/developer/core/server/serve-on-network)）。
- 它的独立智能体（agent）应用 LM Studio Bionic（1.1.5 或更新版本）也能运行 Splash 模型。LM Studio 说明，在 Bionic 里运行 Splash 需要 M3 或更新的 Mac、macOS 26.4 或更高版本，以及至少 36GB 统一内存（建议 48GB 以上）（[LM Studio 博客，Splash engine](https://lmstudio.ai/blog/splash-engine)）。

### llama.cpp（通过 Homebrew）

参考性的 C/C++ 引擎。Homebrew 为 macOS 15（Sequoia）及更新版本提供了预编译的 Apple 芯片 bottle 包（[formulae.brew.sh](https://formulae.brew.sh/formula/llama.cpp)）。

```bash
brew install llama.cpp
llama-server --version
```

- 当前 Homebrew 配方（formula）版本：1.2.0（[formulae.brew.sh](https://formulae.brew.sh/formula/llama.cpp)）。
- 用一个已下载的 GGUF 文件启动服务器：

```bash
llama-server --model /path/to/model.gguf --jinja
```

- `llama-server` 现在默认端口是 **9931**；旧版本默认是 8080（[旧版 server README](https://github.com/ggml-org/llama.cpp/blob/b6000/tools/server/README.md)）。默认绑定地址是 `127.0.0.1`（[当前版 server README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)）。如果要对照旧教程，传 `--port 8080`。
- `--jinja` 启用 Jinja 聊天模板引擎，工具调用（tool use）需要它；当前版本已经默认启用，所以加不加这个参数都无妨（[同一 README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)）。
- 按其自身的功能列表，它实现了兼容 OpenAI 的聊天补全（chat completions）、responses 和嵌入（embeddings）接口，外加兼容 Anthropic Messages 格式的聊天补全（[server README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)）。
- 用 `--api-key`、`--api-key-file` 或 `LLAMA_API_KEY` 环境变量设置 API 密钥（API key）（[同一 README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)）。

### mlx-lm

一个用于在 Apple 芯片上运行和微调（fine-tuning）大语言模型的 Python 包，基于 MLX（[mlx-lm README](https://github.com/ml-explore/mlx-lm)），MLX 是 Apple 机器学习研究团队的数组框架（[MLX README](https://github.com/ml-explore/mlx)）。

最简单的安装方式是通过 Homebrew 配方（目前是 0.32.2，[formulae.brew.sh](https://formulae.brew.sh/formula/mlx-lm)）：

```bash
brew install mlx-lm
```

mlx-lm 的底层框架 MLX 从 0.33.0 版本（12/17/26）起，不再为 macOS 14 和 Python 3.10 提供现成的构建版本（[MLX releases](https://github.com/ml-explore/mlx/releases)）。

或者在虚拟环境里用 pip 安装。Homebrew 自带的 Python 被标记为外部管理（externally managed），直接在里面 `pip install` 会失败（[Homebrew，Language Runtimes and Packages](https://docs.brew.sh/Language-Runtimes-and-Packages)）：

```bash
brew install python
python3 -m venv ~/.venvs/mlx
source ~/.venvs/mlx/bin/activate
python -m pip install -U mlx-lm
```

首次运行并提供服务：

```bash
mlx_lm.server --model mlx-community/Mistral-7B-Instruct-v0.3-4bit
```

- 这会在 "`localhost` 的端口 `8080`" 启动一个文本生成服务器（[mlx-lm SERVER.md](https://github.com/ml-explore/mlx-lm/blob/main/mlx_lm/SERVER.md)）；如果模型还没缓存过，首次运行会从 Hugging Face 下载。
- mlx-lm 官方文档把这个服务器称为"not recommended for production as it only implements basic security checks（不建议用于生产环境，因为它只实现了基本的安全检查）"（[同一文档](https://github.com/ml-explore/mlx-lm/blob/main/mlx_lm/SERVER.md)）。请让它保持在 localhost 上运行。
- `--kv-bits`、`--kv-group-size` 和 `--quantized-kv-start`（默认 5000）会对 KV 缓存做量化（quantization），在长上下文时省内存（[同一文档](https://github.com/ml-explore/mlx-lm/blob/main/mlx_lm/SERVER.md)）。
  - 设置了 `--kv-bits` 后，服务器会逐个处理请求（不做批处理）。
- 当前版本：v0.32.2（[mlx-lm 发布页](https://github.com/ml-explore/mlx-lm/releases)）。

### Splash

一个面向 Apple 芯片的新推理引擎，带自动内存规划和内置聊天页面（[Splash README](https://github.com/incoai/splash)）。

- 需要 Apple M3 或更新的芯片，以及 macOS 26.4 或更新版本（[Splash README](https://github.com/incoai/splash)）。
- 不想用终端？README 还提供了桌面应用：下载后打开磁盘映像，把 Splash 拖到 Applications（应用程序）文件夹（[Splash README](https://github.com/incoai/splash)）。
- 16GB 和 24GB 的 Mac：选模型前，先看看 Splash 为 [16GB](https://github.com/incoai/splash/blob/main/docs/performance.md#smaller-ggufs-on-16-gb-macs) 或 [24GB](https://github.com/incoai/splash/blob/main/docs/performance.md#smaller-ggufs-on-24-gb-macs) 推荐的模型。下面的命令是 README 里的快速开始示例。

```bash
brew install incoai/tap/splash
splash serve --model unsloth/Qwen3.8-27B-GGUF:UD-Q4_K_M
```

等它打印出 `Ready` 后，保持该窗口开着，在浏览器里打开 `http://127.0.0.1:8000`（[Splash README](https://github.com/incoai/splash)）。

- 默认监听地址是 `127.0.0.1:8000`。除非你自己设置，否则不需要 API 密钥（见第 5 节）（[Splash 服务器文档](https://github.com/incoai/splash/blob/main/docs/server.md#network-and-authentication)）。
- 当前版本：1.9.3（[Splash 发布页](https://github.com/incoai/splash/releases)）。
- 1.9.3（12/28/26）新增了支持文本和图片输入的 Mistral 5 Nano。Splash 表示它甚至能在 24GB 的 M6 Mac 上运行；在一台 36GB 的 M5 Max 上做纯文本测试时，测得服务器内存峰值为 27.5 GiB（[1.9.3 发布说明](https://github.com/incoai/splash/releases/tag/1.9.3)）。
- Mistral 5 Nano 是预览版。它采用修改版 MIT 许可证：年收入超过 $1 billion（10 亿美元）的公司，以及把它作为托管服务对外提供的企业，需要与 Mistral 另行签订协议（[模型卡片](https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview)）。
- 发布说明给出了下面这条命令，它会选用一个高度压缩（2-bit）的文件（[Unsloth 文件列表](https://huggingface.co/unsloth/NemoChonk-Nano-95B-A7B-Preview-GGUF)）：

```bash
splash serve --model unsloth/NemoChonk-Nano-95B-A7B-Preview-GGUF:UD-IQ2_XXS
```

### oMLX

一个基于 MLX 的服务器，带菜单栏应用；需要 macOS 15.0 或更新版本、Python 3.11 到 3.13，以及 Apple 芯片（[oMLX README](https://github.com/jundot/omlx)）。

```bash
brew tap jundot/omlx https://github.com/jundot/omlx
brew install jundot/omlx/omlx          # add --with-custom-kernel if you have the full Xcode app installed
```

- 当前版本：v0.8.9（12/23/26）。其发布说明的重点是：当一台带 NVIDIA GPU 的 PC 或第二台 Mac 协助你的 Mac 时，预填充（prefill，即读取你的提示）更快（[oMLX 0.8.9](https://github.com/jundot/omlx/releases/tag/v0.8.9)）。
- 上面用 Homebrew 安装的服务器，运行 `brew update && brew upgrade jundot/omlx/omlx` 升级。请使用完整名称，因为单写 `omlx` 同时也是菜单栏应用软件包的名称（[oMLX README](https://github.com/jundot/omlx)）。
- 想改用应用？运行 `brew install --cask omlx`（之后在应用内点一下即可更新）；如果不想用终端，就从 [oMLX 发布页](https://github.com/jundot/omlx/releases)下载 `.dmg` 文件，拖到 Applications（应用程序）文件夹（[oMLX README](https://github.com/jundot/omlx)）。
- 一份第一手报告发现，把一个每层专家数量不固定的混合专家（mixture-of-experts）模型（某些层 240 个专家，某些层 496 个）转换到 oMLX 时，一开始加载失败，因为旧版 oMLX 假设专家数量固定，遇到空值就崩溃；修补加载器里的 5 处之后问题解决（一个 74B 模型 3 秒加载完成，一个 120B 模型 11 秒），据作者反馈，较新的 oMLX 版本现在已原生支持这种架构，但未说明具体版本号。[Jaevis Buildlog 的 10/30/26 视频](https://www.youtube.com/watch?v=Mft7RnlzCEc)（Jaevis Buildlog，10/30/26）。

### Saetta

一个免费、开源（MIT 协议，截至 12/20/26 有 30 颗星）、专为 Apple 芯片上的编程智能体（coding agent）打造的引擎，支持 OpenAI 和 Anthropic 接口。其自身公布的基准测试（M5 Max 128GB）显示，Qwen3.8-Flash-Next 读取提示速度为 2,207 到 2,407 tok/s，回答速度为 66 到 85 tok/s（视所用配置包而定），Qwen4-35B-A3B 回答速度为 145 到 175 tok/s。[Saetta GitHub](https://github.com/antonellof/saetta)。

更早的一份社区报告（Reddit，早于一次独立的实测对比）称 Saetta 在搭载 Qwen3.8-Flash-Next 的单台 Apple M5 Max 128GB Mac 上读取提示速度为 1,650 到 1,950 tok/s，生成速度为 63 到 82 tok/s，在 16K 上下文下后续轮次延迟为 0.2 秒，大致与上面项目自己公布的数字处于同一区间。[Jaevis Buildlog 的 11/18/26 短视频](https://www.youtube.com/watch?v=uKpI58dOCKQ)（Jaevis Buildlog，11/18/26）。

Jaevis Buildlog 自己稍后做的一次实测（发布于 11/20/26）得出了不同的、依任务而定的数字，在同一台 M5 Max 128GB Mac 上对比了 oMLX 和 Saetta（都跑 Qwen3.8-Flash-Next），每个引擎测 45 分钟：
- HumanEval 编程基准测试：oMLX 答对 164 题中的 159 题，Saetta 答对 164 题中的 157 题，差距不明显。
- 一次从零开始的"把 Excel 转换成可编辑 PowerPoint 图表"任务：oMLX 用时 11 分钟，Saetta 用时 32 分钟（Saetta 自己重跑流程的次数几乎是前者的两倍）。
- 跨 13 个 Excel 文件、共 224 项的隐藏评分标准：oMLX 首次尝试得分 224 题中的 221 题，Saetta 首次尝试 224 题中的 144 题，第二次尝试提升到 224 题中的 196 题，仍然慢约 2 倍。
- 用上 Saetta 完整的 113GB 4-bit 配置包后，它的后续轮次延迟反超了 oMLX（0.22 秒对 0.5 秒，与 Saetta 自身宣称的一致），但它读取长提示的速度更慢（1,600 到 1,900 tok/s，而 oMLX 在 Mac 冷却后是 2,300 到 2,600 tok/s）。作者认为 oMLX 的优势来自复用了 93% 此前已读取的提示 token，并得出结论：没有理由把生产环境的引擎从 oMLX 换成 Saetta。

[Jaevis Buildlog 的 11/20/26 视频，《把本地 AI 换成 Saetta？我做了 3 次测试后的结论》](https://www.youtube.com/watch?v=u00q3KfPyP8)（Jaevis Buildlog，11/20/26）。

### 哪个引擎最快？

```mermaid
flowchart TD
  A["Mac 搭载 M3 或更新芯片<br/>且 macOS 26.4+？"] -->|"是"| B["使用 Splash<br/>（在我们的测试和大多数<br/>已发表对比中最快）"]
  A -->|"否"| C["使用 Ollama<br/>（在 Apple 芯片上自动用 MLX，<br/>排第二快，无需调优）"]
  B -.->|"例外情况，一项社区测试：<br/>Qwen3.6-35B 在 Mac mini M6 上"| D["LM Studio 里的 MLX 在散文任务上更快，<br/>Kapitsa 整体表现更快"]
  C -->|"想要更多控制，<br/>且不介意加参数"| E["llama.cpp，打开 MTP 标志<br/>（解码速度约快 1.7 倍）"]
  F["mlx-lm 0.32.2"] -.->|"今天<br/>无法加载这个模型"| G["暂时避免使用"]
```

简短回答，针对搭载 M3 或更新芯片的 Mac：
- **Splash** 在我们自己的测试中最快，在大多数纳入了它的已发表对比中也是最快，常常领先很多。
  - 例外情况：在一项 Mac mini M6 测试中，LM Studio 里的 MLX 在 35B 模型的散文任务上赢了它，而 Kapitsa 在那个模型上整体表现超过了它（见下文）。
  - 它需要 M3 或更新的芯片，以及 macOS 26.4 或更高版本（[Splash README](https://github.com/incoai/splash)）。
- **Ollama** 在我们的测试中排第二，且没有做任何调优：自 v0.40.0 起，它会在 Apple 芯片上自动用 MLX 运行受支持的模型（[v0.40.0 发布说明](https://github.com/ollama/ollama/releases/tag/v0.40.0)）。
- **llama.cpp** 在我们的测试中最慢；打开 MTP（多 token 预测，multi-token prediction）后，单请求解码速度快了约 1.7 倍（同时发四个请求时约快 1.3 倍）。
- **mlx-lm** 0.32.2（其最新版本）在我们的测试中无法加载 Qwen4（`Model type qwen4_moe not supported`）。

把每一个数字都当作只代表一台机器、一个模型、一天的结果；使用前请先确认该引擎的当前版本。

#### 我们自己的测试：Qwen4-35B-A3B，M5 Pro，12/18/26

![我们自己在 M5 Pro 上实测的各引擎解码 tok/s、同时发四个请求的总 tok/s，以及提示读取耗时](../images/p13_engine_speed.png)

测试环境（第一方实测）：
- Apple M5 Pro，20 核 GPU，64GB 内存，macOS 27.2.1，接电源，无交换（swap）。
- 一次只跑一个引擎，每次都用全新的服务器，所有引擎用同一个客户端：Splash 仓库里的 `speed.py`（[speed.py](https://github.com/incoai/splash/blob/main/dev/benchmarks/speed.py)）。
  - 短用例：16 条编程提示，贪心（greedy）解码，关闭思考（thinking），输出最多 1024 token。
  - 长用例：一条约 33,170 token 的提示（不同引擎的计数方式略有差异），然后重复发送同一条提示以测试提示缓存（prompt caching）。
- Splash 和 llama.cpp 用的是同一个 GGUF 文件，Unsloth 的 UD-Q4_K_M（[Unsloth GGUF](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF)）。
- Ollama 用的是它自己的 `qwen4:35b-a3b` 模型（[Ollama library](https://ollama.com/library/qwen4)）；其服务器日志显示它跑在 Ollama 的 MLX 引擎上（[Ollama server log](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-ollama.server.log)）。

单请求解码速度（每秒 token 数，数值越大越好）：

| 引擎 | 解码 tok/s |
|---|---|
| Splash 1.8.2 | 217 |
| Ollama 0.40.23 | 150 |
| llama.cpp 1.2.0（开 MTP） | 85 |
| llama.cpp 1.2.0 | 51 |
| mlx-lm 0.32.2 | 无法加载模型 |

同时发四个请求（总每秒 token 数）：

| 引擎 | 总 tok/s |
|---|---|
| Splash | 356 |
| Ollama | 241 |
| llama.cpp（开 MTP） | 134 |
| llama.cpp | 103 |

读取一条约 33,170 token 的提示（首个 token 耗时，数值越小越好）：

| 引擎 | 首次读取 / 重复同一提示 |
|---|---|
| Splash | 12.5 秒 / 0.04 秒 |
| Ollama | 14.9 秒 / 14.8 秒（未观察到复用） |
| llama.cpp（开 MTP） | 35.0 秒 / 0.05 秒 |
| llama.cpp | 33.3 秒 / 0.05 秒 |

需要注意的地方：
- Splash 和 Ollama 默认每步会起草多个 token（推测解码，speculative decoding）；llama.cpp 只有打开 MTP 标志时才会这样做。
  - Ollama 的服务器日志显示它加载了一个 DFlash2 草稿模型（draft model）；Splash 的日志显示每步最多起草 8 个 token。
- Ollama 跑的是它自己的模型构建版本，而不是其他引擎用的 GGUF 文件，所以这一行比较的是"引擎加模型格式"的组合。
- 当天 Homebrew 版本的 Ollama 是 0.40.23；GitHub 上已经有 v0.40.24。
- 未测试：oMLX（其 Homebrew 安装建议使用需要完整 Xcode 应用的自定义内核构建）和 LM Studio（一个同时运行 llama.cpp 和 MLX 引擎的桌面应用）。
- 原始结果：[setup](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-setup.txt)、[script](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-engine_bench.sh)。
  - mlx-lm 失败详情：[server log](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-mlxlm.server.log)、[run details](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-mlxlm.meta.txt)。
  - 打印出的表格：[Splash](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-splash.log)、[Ollama](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-ollama.log)、[llama.cpp（开 MTP）](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-llamacpp-mtp.log)、[llama.cpp](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-llamacpp.log)。
  - 每一次请求：[Splash](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-splash.json)、[Ollama](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-ollama.json)、[llama.cpp（开 MTP）](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-llamacpp-mtp.json)、[llama.cpp](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-llamacpp.json)。
  - 服务器日志：[Splash](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-splash.server.log)、[Ollama](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-ollama.server.log)、[llama.cpp（开 MTP）](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-llamacpp-mtp.server.log)、[llama.cpp](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-llamacpp.server.log)。

#### 第二次测试：推理强度、并发、长上下文

本指南自己的测量，同一台 Mac（M5 Pro，64GB），与上面引擎对比表不同的另一次测试，时间是 12/16-12/17/26，仅测了 Splash 1.8.2（没有测其他引擎）。原始文件、脚本和配置：[`mac/qwen4-35b-a3b/benchmarks/`](../mac/qwen4-35b-a3b/benchmarks/)。

- **推理强度（reasoning effort）会改变解码速度。** 关闭思考（thinking）：210 到 218 tok/s。推理强度设为 `high`：单请求时 201 到 203 tok/s，同时发四个请求时总速度升到 369 tok/s（关闭思考时是 349 到 354）。
- **采样会牺牲一点速度。** 按 Qwen 官方指南推荐的采样参数（温度 1.0，top_p 0.95，top_k 20）跑，在同一台服务器、短编程提示下，比贪心（greedy）解码慢约 7%。
- **更长的提示也扛得住。** 一条 128K token 的提示首个 token 耗时 59.0 秒（预填充 2,243 tok/s），解码速度 141 tok/s。一条 265K token 的提示首个 token 耗时 130.1 秒（预填充 2,036 tok/s），解码速度 165 tok/s，没有出现 Splash 1.8.1 上报告过的那种超过 200k token 后变慢的情况。
- **一份公开的 48GB M5 Pro 结果更低，但规律相同。** 一份社区报告测的是 48GB M5 Pro、16 核 GPU、Splash 1.8.0（[incoai/splash#1142](https://github.com/incoai/splash/issues/1142)，12/9/26），单请求 150.6 tok/s，同时发四个请求 298.8 tok/s。本指南在 64GB、20 核 GPU、1.8.2 上测得的对应结果是 201.1 和 369.1 tok/s：这个差距大部分来自每个解码周期生成的 token 数更多（这取决于提示内容和所用的草稿模型），而不只是 GPU 核心数的差异。

#### 已发表的对比

**Splash 官方自己的数据**（[Splash performance doc](https://github.com/incoai/splash/blob/main/docs/performance.md)，厂商发布）：
- Qwen3.6-35B-A3B 解码：在 M5 Pro（20 核 GPU）上 Splash 175 tok/s，在 M3 Max（40 核 GPU）上 209 tok/s，而 llama.cpp 分别是 69 和 66。
- Qwen3.8-27B 解码：Splash 74 和 92，llama.cpp 16 和 17（开 MTP 时 27 和 20）。
- 发布博文，M5 Pro 48GB：Splash 在 35B 模型上解码 210 tok/s，oMLX 为 126，Ollama 为 75（[Inco AI 博客，9/17/26](https://inco.ai/blog/splash/)）。
- 更新的版本：在 M5 Pro 64GB 上 Qwen4 解码最高达 246 tok/s（[Splash 1.7.6](https://github.com/incoai/splash/releases/tag/1.7.6)），在 36GB 的 M5 Max 上达到 256 tok/s（[Splash 1.8.1](https://github.com/incoai/splash/releases/tag/1.8.1)）。

**独立测试：Splash 对比 Ollama 对比 mlx-lm**（[tudalex.com，10/8/26](https://tudalex.com/blog/splash-vs-ollama-vs-mlx/)）：
- M4 Max（40 核 GPU）128GB，Qwen 3.8 27B 4-bit；Splash 1.0.2、Ollama 0.34.3、mlx-lm 0.31.3。
- 写代码：Splash 122 tok/s，Ollama 65，mlx-lm 29。
- 散文：Splash 64，Ollama 53，mlx-lm 29。

**独立测试：oMLX 对比 llama.cpp**（[Halfpenny Mac](https://halfpennymac.com/omlx-vs-llamacpp-qwen38-27b-mac-benchmark)）：
- M4 Pro 24GB，Qwen3.8-27B：oMLX 生成速度 15.8 tok/s，llama.cpp 为 10.4；提示读取速度大致相当（96.6 对 96.1）。
- 重复的提示在 oMLX 的缓存下 4.0 秒返回，冷启动则需要 18.4 秒。

**独立测试：Ollama、LM Studio 和 mlx-lm 在基础款 M4 上的表现**（[computingforgeeks，更新于 12/7/26](https://computingforgeeks.com/ollama-lm-studio-mlx-mac/)）：
- 一台搭载 M4 和 24GB 内存的 AWS EC2 Mac，Qwen3.5-9B，生成 tok/s：
  - Ollama 默认（MLX 开 MTP）：约 27。
  - mlx-lm 0.32.2：约 21。
  - LM Studio：MLX 下约 20，llama.cpp 下约 17。
  - Ollama 用 GGUF 模型：约 17。

**第一手实测：在同一个引擎上比较模型（而不是比较引擎）**，同一台 M5 Max 128GB Mac，跑在 oMLX 上，来自一次 Hermes Agent 智能体核心的试用，比较 Qwen3.8-Flash-Next 与 NVIDIA Nemotron 3.5 系列的 Mac-MLX 转换版本：在设置对齐 Qwen 的前提下，解码速度分别为 Qwen 81 到 94 tok/s、Nemotron-3.5-Bolt-74B 65 到 67 tok/s、Nemotron-3.5-Super-VL-120B 52 到 54 tok/s；某篇论文的首个 token 耗时，Qwen 为 6.3 秒，而 120B 模型为 12.0 秒（Qwen 开启了多 token 预测（multi-token prediction），而 Nemotron 的 MLX 转换版本没有这个功能）。[Jaevis Buildlog 的 10/30/26 视频](https://www.youtube.com/watch?v=Mft7RnlzCEc)（Jaevis Buildlog，10/30/26）。

**社区测试：Mac mini M6 32GB**（[HDZucht benchmarks](https://github.com/HDZucht/Mac-Mini-M6-LLM-benchmarks)，借助 AI 助手撰写）：
- Qwen3.6-35B-A3B：LM Studio 里的 MLX 63 到 69 tok/s；Splash 在散文上 52 到 70，在代码上 136。
- Qwen3.8-27B：LM Studio 里的 GGUF 约 11 到 12 tok/s；Splash 在散文上 15 到 20。
- 10/22/26 的更新加入了 Kapitsa（Nace AI），它在 35B 模型上超过了 Splash：散文 69 到 84 tok/s，代码 160。

## 4. 适用于所有引擎的设置

### GPU 常驻内存（wired memory）上限

macOS 限制了 GPU 能常驻占用的内存量。如果一个模型相对你的内存偏大但仍然能装下，提高这个上限往往能让它跑得更快（[mlx-lm README](https://github.com/ml-explore/mlx-lm)）：

```bash
sudo sysctl iogpu.wired_limit_mb=114688
```

- mlx-lm 以这种方式处理大模型，需要 macOS 15 或更高版本（[mlx-lm README](https://github.com/ml-explore/mlx-lm)）。
- 把 `114688` 换成一个比模型大小（MB）大，但比 Mac 总内存小的数值（[mlx-lm README](https://github.com/ml-explore/mlx-lm)）。
- 示例针对的是 128GB 的 Mac：114688MB 即 112GB，把剩下的留给 macOS 和其他应用。
- 每次重启都会重置，用 `sudo sysctl iogpu.wired_limit_mb=0` 可以恢复默认值（社区来源：[ModelPiper](https://modelpiper.com/blog/iogpu-wired-limit-mb-mac)、[Peddals Blog](https://blog.peddals.com/en/fine-tune-vram-size-of-mac-for-llm/)）。重启后要重新执行这条命令。
- Splash 启动时会自行规划内存预算，最多用 Mac 内存的十分之九（[Splash 服务器文档](https://github.com/incoai/splash/blob/main/docs/server.md#memory-and-context)）。
  - 提高常驻内存上限也会提高这个预算所依据的 GPU 建议值。
  - 只有显式设置 `--max-memory` 才能超过十分之九的上限。

### 上下文长度与内存

上下文窗口越长，除了模型权重本身，KV 缓存需要的内存也越多。在第 1 节的表格里，"舒适"一列假设的是 32K 上下文，"紧张"一列是 8K（[AI on Mac](https://ai-on-mac.com/articles/unified-memory-mac-en/)）。如果你调高上下文长度，留意活动监视器（Activity Monitor）里的内存压力（Memory Pressure），如果变黄或变红就调回去（详见故障排查）。

### 模型存放位置和磁盘空间

Hugging Face 的下载内容（mlx-lm、Splash 和 `hf download` 都会用到）缓存在 `HF_HUB_CACHE` 指向的位置，默认是 `$HF_HOME/hub`；`HF_HOME` 本身默认是 `~/.cache/huggingface`，里面也存放你的访问令牌（access token）（[Hugging Face Hub 环境变量文档](https://huggingface.co/docs/huggingface_hub/package_reference/environment_variables)）。Ollama 把自己的模型存在 `~/.ollama/models`（[Ollama 常见问题](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)）。

要把 Hugging Face 模型存到外接硬盘而不是内置 SSD：

```bash
export HF_HUB_CACHE="/Volumes/MyDisk/huggingface/hub"
```

- 把 `MyDisk` 换成 `ls /Volumes` 列出的某一项。
- `export` 只对当前这个终端窗口有效；要持久生效，把这行加到 `~/.zprofile` 里。
- 要迁移已有缓存，请移动整个 `hub` 文件夹，不要只移动部分文件。
  - 每个 `snapshots` 文件夹里的文件都是指向模型 `blobs` 文件夹的符号链接（symlink）（[Hugging Face，管理你的缓存](https://huggingface.co/docs/huggingface_hub/guides/manage-cache)）。
  - 只复制 snapshot 文件夹会留下失效的链接。

## 5. 提供兼容 OpenAI 的接口，保持绑定在 127.0.0.1

上面所有引擎默认都绑定回环地址（loopback address），意味着只有同一台 Mac 上的程序能访问它们：

| 引擎 | 默认地址及身份验证 |
|---|---|
| Ollama | `127.0.0.1:11434`（[常见问题](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)）。不需要密钥；`OLLAMA_HOST` 可更改绑定地址 |
| llama-server | `127.0.0.1:9931`（[server README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)）。默认不需要密钥；用 `--api-key` / `--api-key-file` / `LLAMA_API_KEY` 可要求密钥 |
| LM Studio | 仅限 localhost，除非打开了 "Serve on Local Network"（[文档](https://lmstudio.ai/docs/developer/core/server/serve-on-network)）。默认不开启身份验证；开启后需要 API 令牌（[身份验证文档](https://lmstudio.ai/docs/developer/core/authentication)） |
| mlx_lm.server | `127.0.0.1:8080`，完全没有 API 密钥选项（[server.py](https://github.com/ml-explore/mlx-lm/blob/main/mlx_lm/server.py)）；其官方文档称它"not recommended for production（不建议用于生产环境）"（[SERVER.md](https://github.com/ml-explore/mlx-lm/blob/main/mlx_lm/SERVER.md)） |
| Splash | `127.0.0.1:8000`（[服务器文档](https://github.com/incoai/splash/blob/main/docs/server.md#network-and-authentication)）。除非设置 `--api-key` 或 `SPLASH_API_KEY`，否则不需要密钥 |
| oMLX | `127.0.0.1:8000`（[oMLX CLI](https://github.com/jundot/omlx/blob/main/omlx/cli.py)）。`--api-key` 可设置密钥；oMLX 在没有密钥的情况下会拒绝非回环地址的绑定（[README](https://github.com/jundot/omlx)） |

实用建议：

- 除非你确实需要让另一台设备访问，否则把每个服务器都留在 `127.0.0.1` 上。
- Splash 和 oMLX 默认都用 8000 端口，所以一次只运行其中一个，或者给其中一个指定不同的 `--port`。
- 要从网络里的另一台 Mac 或设备使用这个服务器，优先用 SSH 隧道而不是直接开放端口（[ssh `-L`](https://man.openbsd.org/ssh)）：
  - 运行服务器的那台 Mac 需要打开远程登录（Remote Login）（[Apple 支持](https://support.apple.com/guide/mac-help/allow-a-remote-computer-to-access-your-mac-mchlp1066/mac)）。

```bash
ssh -L 8000:127.0.0.1:8000 my-mac.local
```

把 `my-mac.local` 换成服务器那台 Mac 的主机名。

然后让远程客户端访问 `http://127.0.0.1:8000`，就像服务器在它本地一样。

- 如果必须直接绑定到网络，请选用带密钥选项的引擎（llama-server、LM Studio、Splash、oMLX），并先设置好密钥。没有密钥选项的引擎（mlx_lm.server）只能留在 localhost 上。
- 把任何兼容 OpenAI 的客户端（Python 的 `openai` 包、各种聊天应用（chat app））指向该引擎的基础 URL（base URL）。
  - Ollama：`http://localhost:11434/v1/`，任意 API 密钥字符串即可，Ollama 会忽略它（[OpenAI 兼容性文档](https://github.com/ollama/ollama/blob/main/docs/api/openai-compatibility.mdx)）。
  - llama-server：`http://localhost:9931/v1`（[server README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)）。
  - 只要引擎本身不强制校验，任意非空字符串都能当 API 密钥用。

## 6. 故障排查

**内存压力或交换（swapping）：**
- 打开 Activity Monitor（活动监视器）> Memory（内存），观察内存压力（Memory Pressure）图表（[Apple 支持，检查你的 Mac 是否需要更多内存](https://support.apple.com/guide/activity-monitor/check-if-your-mac-needs-more-ram-actmntr34865/mac)）。
  - Apple 的说法：绿色表示你的 Mac 正在高效使用内存，黄色表示可能最终需要更多内存，红色表示需要更多内存。
  - 模型运行期间，黄色或红色通常意味着模型加上下文再加 macOS 已经超出了统一内存的承载范围（一般性指导）。
- 按顺序尝试这些办法：关闭其他占内存的应用；换一个更小或量化程度更高的模型；降低上下文长度；如果你调高过 `iogpu.wired_limit_mb`，把它调低几 GB。

**生成速度慢：**
- 把"解码（decode）"速度（模型写输出时的每秒 token 数）和"预填充（prefill）"速度（模型读取你输入时的速度）分开看。输入很长时，瓶颈往往在预填充而不是解码（一般性指导）。
- 检查模型是不是真的跑在 GPU 上而不是系统内存里：`ollama ps` 的 PROCESSOR 列会显示 `100% GPU`、`100% CPU`，或者两者的混合比例（[Ollama 常见问题](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)）。
- 确认你用的是当前版本的引擎，例如 Ollama v0.40.23 就让多个 Qwen 模型在 Apple 芯片上跑得更快（[发布说明](https://github.com/ollama/ollama/releases/tag/v0.40.23)）。

**服务器启动不了，或端口已被占用：**
- 查一下该引擎实际默认用的端口（见第 5 节的表格）。
  - 旧教程假定 llama-server 以前的默认端口是 8080；现在的默认端口是 9931（[server README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)）。
  - Splash 和 oMLX 都用 8000。
- 选一个空闲端口，并更新你客户端的基础 URL：
  - llama-server、mlx_lm.server、Splash、oMLX：加上 `--port 8001`。
  - Ollama：`OLLAMA_HOST=127.0.0.1:8001 ollama serve`（[Ollama 常见问题](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)）。
  - LM Studio：在服务器设置里更改 Server Port（服务器端口）（[文档](https://lmstudio.ai/docs/developer/core/server/settings)）。

**磁盘空间被占满：**
- 模型文件会积累在 Hugging Face 缓存和 `~/.ollama/models` 里（见第 4 节）。
  - 用 `du -sh ~/.cache/huggingface ~/.ollama/models` 查看大小。
  - 删除不用的模型，或者用 `HF_HUB_CACHE` 和 `OLLAMA_MODELS` 把缓存移到外接硬盘上。

**风扇噪音大或 Mac 发烫：**
- 先找出到底是什么在占用资源：打开活动监视器（Activity Monitor），点击 CPU，再选择 Window > CPU History（CPU 使用历史）查看最近的活动情况（[Apple 支持，查看 CPU 活动](https://support.apple.com/guide/activity-monitor/view-cpu-activity-actmntr43452/mac)）。
  - 模型在生成文本时会让芯片保持繁忙，所以运行期间有一些风扇噪音是正常的（一般性指导）。
  - 一个你没主动启动、却长时间占满一整个核心（100%）甚至更多的进程，是一个单独的后台问题，和模型无关；重启或更新那个应用即可（一般性指导）。
- 响声不一定来自风扇。如果你在用远程桌面，远程会话的声音也可能通过你 Mac 的扬声器播放出来。
  - 在 Windows App 里，你可以针对每台远程 PC 分别选择声音播放位置：在这台电脑上、在远程 PC 上，还是从不播放（[Microsoft Learn，Windows App 中的音频重定向](https://learn.microsoft.com/en-us/windows-app/device-audio-folder-redirection-teams)）。

**模型下载让 VPN 或网络安全客户端一直很忙：**
- 检查或转发你流量的客户端会对每一个字节都做处理，所以一次很快的多文件模型下载可能会让它们一直忙到下载结束（一般性指导）。
- 用 `hf download <repo> --max-workers 2` 减少下载并发数；默认值是 8（[hf CLI 参考文档](https://huggingface.co/docs/huggingface_hub/package_reference/cli)）。
- 让下载先完成再启动模型，这样两种负载就不会叠加在一起（一般性指导）。

**减少对你其他 Apple 设备的后台流量：**
- 隔空接力（Handoff）在附近开着蓝牙和 Wi-Fi、且共用同一个 Apple 账号的设备之间生效。在 macOS Ventura 13 或更新版本上关闭它：打开 System Settings（系统设置）> General（通用）> AirDrop & Continuity（或 AirDrop & Handoff）（[Apple 支持，隔空接力](https://support.apple.com/en-us/102426)）。
- 如果你不在这台 Mac 上用它们，可以在 Messages（信息）> Settings（设置）> iMessage 退出 iMessage 登录（[Apple 支持，设置"信息"](https://support.apple.com/guide/messages/set-up-messages-ichte16154fb/mac)），并在 FaceTime > Settings（设置）> General（通用）退出 FaceTime 登录（[Apple 支持，FaceTime 退出登录](https://support.apple.com/guide/facetime/sign-in-to-or-out-of-facetime-on-mac-fctme7243ba3/mac)）。
  - 退出 FaceTime 登录后，在重新登录之前，这台 Mac 都无法拨打或接听 FaceTime 通话。

## 7. Thunderbolt 5：让一个模型跨多台 Mac 运行

核对于 12/18/26。

- macOS 26.2 加入了通过 Thunderbolt 5 实现的 RDMA。[MLX 的分布式后端（JACCL）](https://ml-explore.github.io/mlx/build/html/usage/distributed.html)用它把一个模型拆分到多台 Mac 上运行，这样即使模型大到单台 Mac 的内存装不下，也仍然能跑起来。
- 前提条件：组里的每台 Mac 都需要有 Thunderbolt 5 接口，并且每台 Mac 都要先启用一次 RDMA。
  - 在 macOS 恢复模式（Recovery）里启用：在那里打开终端，运行 `rdma_ctl enable`，然后重启。这一步无法远程完成，即使用 `sudo` 也不行，因为它发生在正常系统加载之前。
  - 用 `ibv_devices` 确认启用成功。
- 这是 MLX 的功能，不属于 Splash、Ollama 或 llama.cpp；要把模型分摊到整个集群，需要用 `mlx-lm` 的分布式启动方式。

## 8. 在 Mac 上跑 Qwen4-35B-A3B

核对于 12/18/26。Qwen4-35B-A3B 是一个混合专家（mixture-of-experts）模型，在统一内存上跑得不错，因为每个 token 只会激活其中一部分权重。另见[Qwen4-35B-A3B：AMD 对比 NVIDIA 迷你工作站](15-qwen4-on-pcs.md)，了解同一模型在非 Mac 硬件上的表现。

### 内存档位

这个模型是 [`unsloth/Qwen4-35B-A3B-GGUF:UD-Q4_K_M`](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF)（连同其 n-gram 嵌入表（也叫 PLE 表或 "engram"）、视觉投影器和草稿模型，下载大小约 37GB），用 [Splash](https://github.com/incoai/splash) 1.8.2 或更新版本提供服务，需要 M3 或更新的芯片，以及 macOS 26.4 或更新版本。Splash 唯一的内存旋钮 `--max-memory` 按档位设置：

- **16GB**（M3+）：Splash 文档建议，16GB 起用更小的 `unsloth/Qwen4-35B-A3B-GGUF:UD-Q2_K_XL`，24GB 起用 `UD-Q4_K_M`（[Splash 模型文档](https://github.com/incoai/splash/blob/main/docs/models.md)）。
- **24GB**（MacBook Air/Pro，M3+）：`--max-memory 16G --max-context 128K`。速度慢：模型大部分内容要从 SSD 流式读取。换成更小的量化版本速度会更快：`UD-IQ4_XS` 是 [Unsloth 官方针对 24GB Mac 的推荐版本](https://unsloth.ai/docs/models/qwen4)；`UD-IQ2_M` 则是一份社区报告，称其在 24GB 的 M5 上跑得不错（[Unsloth GGUF discussion #30](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF/discussions/30)）。
- **32GB**：`--max-memory 24G --max-context 200K`。大约 77% 的路由专家（routed experts）和 KV 能装进这个预算。
- **48GB**（M4 Pro/Max）：`--max-memory 34G --max-context 512K`。社区报告（Splash 1.8.0，M5 Pro 48GB）显示单请求解码速度约 150 tok/s。
- **64GB**（M4/M5 Max，Mac Studio）：`--max-memory 34G --max-context 1M`，并自动开启 DFlash2 推测解码（speculative-decoding）草稿模型。
- **128GB**（M4/M5 Max，Mac Studio）：内存不再是瓶颈；`--max-memory 64G --max-context 1M` 是速度最快的默认设置，也可以换成更大的 llama.cpp 量化版本（UD-Q6_K/UD-Q8_K_XL），在长时间智能体工作中换取一点精度提升。
- 每个档位都需要大约 70GB 的空闲磁盘空间，用来存放模型文件以及溢出到 SSD 的 KV 缓存。
- 这个模型的配置脚本、一份 Hermes 智能体配置示例、原始基准测试结果和更详细的配置说明：[`mac/qwen4-35b-a3b/`](../mac/qwen4-35b-a3b/)（`scripts/`、`configs/`、`docs/`、`benchmarks/`、`blog/`）。

### 设置步骤（概览）

1. 检查芯片/内存/macOS/磁盘空间（`sysctl -n machdep.cpu.brand_string`、`sw_vers -productVersion`、`df -h ~`）；Splash 需要 M3 或更新的芯片、macOS 26.4 或更新版本、16GB 或更大内存（见上面的档位），`UD-Q4_K_M` 配置还需要大约 70GB 空闲磁盘。
2. 如果还没安装 [Homebrew](https://brew.sh)，先安装它，然后运行 `brew install incoai/tap/splash`。
3. 按你所在内存档位的设置（见上文）启动服务器。
4. 冒烟测试兼容 OpenAI/Anthropic 的接口，然后接入一个编程智能体：Splash 内置了一键启动命令 `splash claude`、`splash codex`、`splash opencode`、`splash hermes` 和 `splash pi`，每一个都会启动对应的工具并预先指向本地服务器（[Splash 服务器文档](https://github.com/incoai/splash/blob/main/docs/server.md#agent-launchers)）。
5. 在 M1 或 M2 Mac 上，或 macOS 低于 26.4 时，Splash 跑不了；请改用 llama.cpp（见下文"备选引擎"）。`llama-server` 自己的默认端口已改为 9931（原来是 8080）；如果你参照的教程用的是旧端口，请传 `--port`（[llama.cpp server README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)）。

### 备选引擎

各引擎的解码速度（公开数据，由于内存和设置不同，不完全可比；每项数据的来源见 [03. 其他引擎](../mac/qwen4-35b-a3b/docs/03-alternatives.md)）：llama.cpp 在 M5 Max 128GB 上不开草稿约 91 tok/s、开启 MTP 推测解码 118.5 tok/s，MLX（`mlx-lm`，用的是 Unsloth 的补丁版本；官方 0.32.2 发行版加载不了这个模型）在 M5 Max 128GB 上约 69 到 75 tok/s，Ollama 在 M5 Max 64GB 上约 90 tok/s，LM Studio 约 98.5 tok/s，oMLX 约 127 到 178 tok/s（40 核 M5 Max，内存大小未说明）。[LiteRT-LM](https://huggingface.co/litert-community/Qwen4-35B-A3B) 也提供了针对 16GB 和 24GB Mac 的构建版本。

想比较这个模型各量化版本在智能体编程任务上的表现，可以看 Hugging Face 的 [Local LLM Leaderboard](https://huggingface.co/spaces/OpenEvals/local-llm-leaderboard)。它报告 GGUF 量化版本以及 Mac Studio 上 oMLX 量化版本的 DeepSWE 通过率、费用和单任务耗时（[其 README](https://huggingface.co/spaces/OpenEvals/local-llm-leaderboard/blob/main/README.md)）。

### 速度对比其他模型，以及 4-bit 对比 FP8 对比 BF16

一份在 MacBook Pro M5 Max 128GB（oMLX 0.8.5，4-bit）上做的全天、12 项真实任务对比测得（5 次运行的中位数）生成速度：Qwen4-35B-A3B 141.9 tok/s，Qwen3.8-Flash-Next（125B）88.5 tok/s，Qwen3.8-27B（稠密模型）26.1 tok/s，Qwen4-35B-A3B 相对 Flash Next 有 1.6 倍的速度优势。不过，作为 Hermes Agent 背后的模型，Qwen4-35B-A3B 在需要多次使用工具的"计算机使用（computer use）"任务上比 Flash Next 更慢，因为它调用工具更多，用掉的输出和思考 token 是后者的 2 到 4 倍。在一个仪表盘任务上，Qwen4 用时 30:55、消耗 147,000 token；Flash Next 用时 12:53、消耗 36,000 token。作者认为，不值得在 128GB Mac 上把主力智能体模型换成 Qwen4，但它适合作为处理长文档的第二模型。Qwen4 把 501 份文档（527,175 token）全部放进 1M token 的上下文，连续回答 20 个问题共用时 4:57（包含读取文档的 3:21）。Flash Next 每个问题都要重新检索，用时 7:23。[Jaevis Buildlog 的 12/5/26 视频](https://www.youtube.com/watch?v=aNTdFHKVA-g)（Jaevis Buildlog，12/5/26）。

同一台 Mac（oMLX 0.8.5）上的一次后续测试，把 Qwen4-35B-A3B 的 4-bit、FP8 和原始 BF16 精度作为 Hermes Agent 智能体核心做了对比：

| 精度 | 内存占用 | 解码中位数 |
|---|---|---|
| 4-bit | 34GB | 139.2 tok/s |
| FP8 | 59GB | 79.2 tok/s |
| BF16（原始精度） | 111GB | 63.4 tok/s |

- 在 4 项简短任务上，4-bit 和 FP8 都得了满分，但在更长的真实任务上 FP8 耗时最多多出约 53%（一个仪表盘任务：4-bit 30:55，FP8 47:13）。
- 原始 BF16 权重在 128GB 的 Mac 上，9 个真实 Hermes Agent 任务里只跑完了 3 个，其余任务都被 macOS 的内存保护机制终止。
- 长上下文的可靠性同样偏向更轻的量化版本：只有 4-bit 量化版本把文档读到接近 1M token 并找出全部 5 条隐藏测试记录（约 7.5 分钟，峰值内存 94GB）；FP8 在约 893,000 到 900,000 token 左右触及内存上限，BF16 则在约 200,000 token 以上就失败了。
- 4-bit 量化版本在坐标选择一类子任务上可能陷入推理死循环（某次运行里，反复校验约 40 个唯一坐标超过 170 次）；测试过的四种修复方法中（中等推理强度、加一条"不要重复校验"的指令、presence_penalty 设为 1.5，各自只修好了 4 次尝试里的 2 次），只有把思考（thinking/reasoning）token 预算上限设到 8,192 才是可靠的修复办法（4 次尝试里 4 次全部正确）。
- 实际可用的建议：128GB Mac 用 4-bit 量化版本加一个思考 token 预算上限；只有在需要更接近原始精度、且 900K token 以内的上下文上限够用时，FP8 才值得用；64GB Mac 上 4-bit 是唯一现实的选择，因为光是 FP8 就需要约 60GB。

[Jaevis Buildlog 的 12/8/26 视频，《Qwen4 4-bit 对比 FP8：真实 Hermes Agent 使用场景哪个更好？》](https://www.youtube.com/watch?v=en1JTZaJPFg)（Jaevis Buildlog，12/8/26）。

### 故障排查要点

- **推荐的 Splash 版本：1.8.2 或更新**（默认 INT8 KV 缓存）。`--kv-format nvfp4` 选项在 150k 到 426k token 的长智能体会话中可能会陷入循环（[incoai/splash#1127](https://github.com/incoai/splash/issues/1127)，未关闭），请保持默认的 INT8。
- 在某些 Splash 版本上，上下文超过约 200k token 后解码速度会明显变慢；据报告 1.8.2 修复了这个问题（[incoai/splash#1225](https://github.com/incoai/splash/issues/1225)，未关闭，有一位复测者反馈在 1.8.2 上已修复）。
- 在长时间、大量使用工具的智能体对话中，模型有时会把自己的规划文字泄漏到回答里；这在多个 Splash 版本上都有报告，但尚未确认是 Splash 特有的问题（[incoai/splash#1300](https://github.com/incoai/splash/issues/1300)，未关闭，尚无维护者确认）。
- 模型有时在调用工具后不会结束自己的回合（[QwenLM/Qwen4#16](https://github.com/QwenLM/Qwen4/issues/16)，未关闭），而且在部分 llama.cpp 构建版本上，带多个参数的工具调用有时会得到空参数（[ggml-org/llama.cpp#34529](https://github.com/ggml-org/llama.cpp/issues/34529)，未关闭且有争议：一位维护者在官方权重上未能复现）。

### 硬件建议

针对这个模型实测速度最快的是搭载 M5 Ultra 的 Mac Studio，在一台 96GB 机型上用 Splash 1.8.1 加 DFlash2 草稿模型测得解码速度 378 tok/s（[libre-software.net，更新于 12/17/26](https://libre-software.net/ai/qwen4-35b-a3b-mac-studio-m5-ultra/)），其次是任何搭载 M5 Max 芯片、64GB 或更大内存的 Mac。Max 和 Ultra 芯片更快的原因之一是内存带宽：Apple 公布的数据是 M4 Pro 273 GB/s，M5 Pro 307 GB/s，M4/M5 Max 约 410 到 610 GB/s（[Apple M4 Pro 规格](https://support.apple.com/en-us/121553)、[M5 Pro/Max 规格](https://support.apple.com/en-us/126318)）。搭载 M5 Pro、48GB 或 64GB 的 Mac，在没有 Max 级别芯片的情况下也能提供不错的速度。运行 Splash 的最低要求：M3 或更新芯片、macOS 26.4 或更新版本，内存 16GB（用更小的 `UD-Q2_K_XL` 量化版本，见 [Splash 模型文档](https://github.com/incoai/splash/blob/main/docs/models.md)），或 24GB（用 `UD-Q4_K_M`，速度慢，因为模型要从 SSD 流式读取）；M1 和 M2 Mac 完全无法运行 Splash。用电池供电时，一台 16 英寸 MacBook Pro（M5 Pro，64GB）在低电量模式（Low Power Mode）下据报告解码速度为 58.9 tok/s，平均功耗 5 W，而在高性能模式（High Power Mode）下是 121.7 tok/s、27.5 W：速度约为一半，但完成同样固定的工作量，总耗电量约少 2.7 倍，也就是说同一块电池能多跑约 2.7 倍这样的会话（[wccftech，引用一份社区 Reddit 测量](https://wccftech.com/apple-silicon-low-power-mode-m5-pro-draws-5w-qwen4-35b-a3b-60-toks/)）。另见 [AMD 对比 NVIDIA 迷你工作站对比](15-qwen4-on-pcs.md)，了解同一模型在其他硬件上的表现。

## 9. 该买哪款 Mac？

核对于 12/18/26。价格每周都在变，购买前请重新核对当前价格。

- **[Mac Studio](https://www.apple.com/mac-studio/) M5 Max 或 M5 Ultra**，适合聊天和大模型的最佳全能工作站
  - 8/25/26 更新换代；M4 Max 和 M3 Ultra 机型已被取代，Mac Pro 已于 3/26/26 停产（[Apple Newsroom](https://www.apple.com/newsroom/2026/08/apple-introduces-new-mac-studio-with-m5-max-and-m5-ultra/)、[9to5Mac](https://9to5mac.com/2026/03/26/apple-discontinues-the-mac-pro/)）。
  - M5 Max：18 核 CPU，最多 40 核 GPU，最多 128GB 统一内存，带宽 460 到 614 GB/s。起价 $2,499；128GB 配置需要 40 核 GPU，起价 $5,099。比这个 128GB 配置多花 $400，就能换成 96GB 的 M5 Ultra，带宽是它的 2 倍。
  - M5 Ultra：36 核 CPU，最多 80 核 GPU，最多 512GB，带宽 1.2 TB/s。起价 $5,499；512GB/16TB 配置约 $29,799。Apple 宣称 AI 算力最高可达 M3 Ultra 的 4.3 倍（[Apple Newsroom](https://www.apple.com/newsroom/2026/08/apple-introduces-new-mac-studio-with-m5-max-and-m5-ultra/)）。
  - 在统一内存机型中，每美元能换来的内存带宽最高，因此 token 生成速度也最快，没有 CUDA，所以只能用 MLX、llama.cpp、Ollama 或 LM Studio。
  - 对比 [NVIDIA DGX Spark](11-local-nvidia.md#7-我该买哪种硬件)（128GB，带宽 273 GB/s）：M5 Max 的 460 到 614 GB/s 是这个带宽的 1.7 到 2.2 倍，M5 Ultra 的 1.2 TB/s 则是 4.4 倍，所以两档 Mac Studio 在稠密模型和大型 MoE 模型上解码都更快。DGX Spark 在提示处理（prefill）上更胜一筹：在 Mac Studio 上，对超大模型输入很长的提示，首个 token 出现前可能要等上几分钟。
  - 128GB 配置能跑 gpt-oss-120b 和大约 200B 参数级别的 MoE 模型；512GB 配置能以 4-bit 跑 DeepSeek 级别（约 670B 参数）的模型。上一代的 M3 Ultra、512GB 配置，已经能以约 17 到 18 tok/s 跑 DeepSeek R1 671B（[MacRumors](https://www.macrumors.com/2025/03/17/apples-m3-ultra-runs-deepseek-r1-efficiently/)）。
- **[MacBook Pro](https://www.apple.com/macbook-pro/) 16 英寸 M5 Max**，兼顾速度与续航、适合运行大模型的最佳笔记本电脑
  - 最多 128GB 内存，带宽 614 GB/s。
  - 14 英寸和 16 英寸两款都有；对持续高负载工作来说，16 英寸是更好的选择（散热器更大，风扇更安静）。一份评测测得 14 英寸平均续航约 18 小时（[TechRadar](https://www.techradar.com/computing/apples-latest-macbook-pro-surges-ahead-for-battery-life-but-with-one-disappointing-surprise)）。
- **相比其他平台的取舍**：没有 CUDA（需要改用 MLX/llama.cpp/Ollama/LM Studio，而不是 NVIDIA 技术栈），而且在处理很长文档时的提示处理（prefill）速度比 NVIDIA GPU 或 DGX Spark 慢；对比可参见 NVIDIA 篇的[该买哪款硬件？](11-local-nvidia.md#7-我该买哪种硬件)以及 AMD 篇的 [12-local-amd.md](12-local-amd.md#7-该买什么硬件)。

## 10. 费用：本地 Mac 电费对比云端 API

一份第一手、持续一整天的测试，把每天的新闻定时任务（在搭载 16GB 内存的 MacBook M1 Pro 上用 LM Studio 跑 Qwen3.5-9B 做文章评分；在搭载 128GB 内存的 MacBook M5 Max 上用 oMLX 跑 Qwen3.8-Flash-Next 做韩文标题/摘要）重新跑了一遍云端模型（通过一个编程智能体订阅，推理强度设为中等）做对比，时长一天：
- 云端：2,427 次调用（1,811 次评分加 616 次摘要），当天花费 $0.73（约合每月 $22）。
- 本地：只计电费，当天测得约 0.24 kWh（约合每天 $0.04，按住宅阶梯电价 2 档约合每月 $1.10），硬件本身已经购置。
- 由第三个模型（不告知它答案来自哪个系统）对 136 篇抽样文章做盲评，结果云端模型在 80 个有分歧的评分里赢了 50 个（本地赢 13 个，双方都对 8 个，双方都错 9 个），在 40 份摘要里有 30 份更受青睐（本地在 7 份上更受青睐，3 份评为相近）；这里的 80 和 40 是创建者从 136 篇文章里挑出的抽样子集，仅限两套结果分歧大到需要评分的那些，并不是两份各自独立的样本。本地模型的错误包括把"费城半导体指数"和一个非半导体指数搞混、把一支台币计价股票的价格翻译错，以及摘要里留下未翻译的中文词。

请把这当作一位创作者在两个特定小型本地模型上一天真实流量的结果，而不是对本地对比云端质量的普遍结论：换成更大的本地模型（比如用 Qwen4-35B-A3B 或 Qwen3.8-Flash-Next 代替 9B 评分模型）大概率能缩小这个质量差距，代价是更多电费和更慢的吞吐；摘要环节用的已经是 Qwen3.8-Flash-Next。[Jaevis Buildlog 的 11/26/26 短视频](https://www.youtube.com/watch?v=WJqO6TAUshM)（Jaevis Buildlog，11/26/26）。

## 11. 实战案例：本地模型加 Codex 做内容生成

一份第一手搭建记录，在一台 MacBook M5 Max 128GB 上做了一个 200 关的"找不同"游戏，把本地模型和云端编程智能体结合使用：本地模型 Qwen3.8-Flash-Next 为 200 关里的 117 关挑选了修改点，云端智能体（Codex）负责 74 关（9 关未记录）；在一次直接复测中，对一张预设了 5 处修改的图片，云端智能体全部 5 处都找对了，而本地模型只找对了 2 处。

- 本地视觉模型 Gemma（4，31B）被用来判断某处提议的修改是否"适合用来找不同"，但它既会放过几乎看不出来的修改，也会放过太过明显的修改，作为这项任务的判断者并不可靠。
- 图像生成用的是 Qwen-Image，它在"新增物体"这类修改上表现吃力；换色改在另一个画图程序里完成，而擦除物体会留下模糊的涂抹痕迹。
- 这个 200 关游戏的预估成本：只用云端智能体做修改点判断时约为每关 $0.22（总共约 $43）；如果连图像也让云端智能体来画，预估为 $102（根据一个测试关卡推算，假设一次成功）；实际工作用的是一份现有每月 $100 订阅里的闲置额度，没有单独计费。

游戏与源码：[dadak-spotdiff](https://wonjho-crypton.github.io/dadak-spotdiff/)（[GitHub](https://github.com/wonjho-crypton/dadak-spotdiff)）。[Jaevis Buildlog 的 11/30/26 视频](https://www.youtube.com/watch?v=9a4pMLaoGps)（Jaevis Buildlog，11/30/26）。

---

## 📚 来源

本节引用的每个公开页面，均已打开并核对：

1. <https://support.apple.com/guide/mac-help/view-about-settings-mchlea7173f3/mac>
2. <https://ss64.com/mac/sysctl.html>
3. <https://ss64.com/mac/sw_vers.html>
4. <https://ai-on-mac.com/articles/unified-memory-mac-en/>
5. <https://brew.sh>
6. <https://github.com/Homebrew/install/blob/HEAD/install.sh>
7. <https://github.com/ollama/ollama/releases>
8. <https://lmstudio.ai/changelog/lmstudio>
9. <https://github.com/ggml-org/llama.cpp/releases>
10. <https://github.com/ml-explore/mlx-lm/releases>
11. <https://github.com/incoai/splash/releases>
12. <https://github.com/jundot/omlx/releases>
13. <https://huggingface.co/nace-ai/Qwen3.8-Flash-Next-MLX>
14. <https://www.youtube.com/watch?v=Pge7v5fjxfw>
15. <https://github.com/ollama/ollama/blob/main/docs/macos.mdx>
16. <https://lmstudio.ai/docs/app/system-requirements>
17. <https://ml-explore.github.io/mlx/build/html/install.html>
18. <https://github.com/incoai/splash>
19. <https://github.com/jundot/omlx>
20. <https://formulae.brew.sh/formula/ollama>
21. <https://ollama.com/download>
22. <https://github.com/ollama/ollama/blob/main/docs/api/openai-compatibility.mdx>
23. <https://ollama.com/library/qwen3.8>
24. <https://ollama.com/library/qwen3.5/tags>
25. <https://ollama.com/library/muse-glimmer-1.5>
26. <https://docs.ollama.com/macos>
27. <https://github.com/ollama/ollama/releases/tag/v0.40.0>
28. <https://github.com/ollama/ollama/releases/tag/v0.40.23>
29. <https://github.com/ollama/ollama/releases/tag/v0.40.24>
30. <https://github.com/ollama/ollama/releases/tag/v0.40.26>
31. <https://github.com/ollama/ollama/blob/main/docs/faq.mdx>
32. <https://lmstudio.ai/docs/developer/openai-compat>
33. <https://lmstudio.ai>
34. <https://lmstudio.ai/docs/developer/core/server/serve-on-network>
35. <https://lmstudio.ai/blog/splash-engine>
36. <https://formulae.brew.sh/formula/llama.cpp>
37. <https://github.com/ggml-org/llama.cpp/blob/b6000/tools/server/README.md>
38. <https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md>
39. <https://github.com/ml-explore/mlx-lm>
40. <https://github.com/ml-explore/mlx>
41. <https://formulae.brew.sh/formula/mlx-lm>
42. <https://github.com/ml-explore/mlx/releases>
43. <https://docs.brew.sh/Language-Runtimes-and-Packages>
44. <https://github.com/ml-explore/mlx-lm/blob/main/mlx_lm/SERVER.md>
45. <https://github.com/incoai/splash/blob/main/docs/performance.md#smaller-ggufs-on-16-gb-macs>
46. <https://github.com/incoai/splash/blob/main/docs/performance.md#smaller-ggufs-on-24-gb-macs>
47. <https://github.com/incoai/splash/blob/main/docs/server.md#network-and-authentication>
48. <https://github.com/incoai/splash/releases/tag/1.9.3>
49. <https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview>
50. <https://huggingface.co/unsloth/NemoChonk-Nano-95B-A7B-Preview-GGUF>
51. <https://github.com/jundot/omlx/releases/tag/v0.8.9>
52. <https://www.youtube.com/watch?v=Mft7RnlzCEc>
53. <https://github.com/antonellof/saetta>
54. <https://www.youtube.com/watch?v=uKpI58dOCKQ>
55. <https://www.youtube.com/watch?v=u00q3KfPyP8>
56. <https://github.com/incoai/splash/blob/main/dev/benchmarks/speed.py>
57. <https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF>
58. <https://ollama.com/library/qwen4>
59. <https://github.com/incoai/splash/issues/1142>
60. <https://github.com/incoai/splash/blob/main/docs/performance.md>
61. <https://inco.ai/blog/splash/>
62. <https://github.com/incoai/splash/releases/tag/1.7.6>
63. <https://github.com/incoai/splash/releases/tag/1.8.1>
64. <https://tudalex.com/blog/splash-vs-ollama-vs-mlx/>
65. <https://halfpennymac.com/omlx-vs-llamacpp-qwen38-27b-mac-benchmark>
66. <https://computingforgeeks.com/ollama-lm-studio-mlx-mac/>
67. <https://github.com/HDZucht/Mac-Mini-M6-LLM-benchmarks>
68. <https://modelpiper.com/blog/iogpu-wired-limit-mb-mac>
69. <https://blog.peddals.com/en/fine-tune-vram-size-of-mac-for-llm/>
70. <https://github.com/incoai/splash/blob/main/docs/server.md#memory-and-context>
71. <https://huggingface.co/docs/huggingface_hub/package_reference/environment_variables>
72. <https://huggingface.co/docs/huggingface_hub/guides/manage-cache>
73. <https://lmstudio.ai/docs/developer/core/authentication>
74. <https://github.com/ml-explore/mlx-lm/blob/main/mlx_lm/server.py>
75. <https://github.com/jundot/omlx/blob/main/omlx/cli.py>
76. <https://man.openbsd.org/ssh>
77. <https://support.apple.com/guide/mac-help/allow-a-remote-computer-to-access-your-mac-mchlp1066/mac>
78. <https://support.apple.com/guide/activity-monitor/check-if-your-mac-needs-more-ram-actmntr34865/mac>
79. <https://lmstudio.ai/docs/developer/core/server/settings>
80. <https://support.apple.com/guide/activity-monitor/view-cpu-activity-actmntr43452/mac>
81. <https://learn.microsoft.com/en-us/windows-app/device-audio-folder-redirection-teams>
82. <https://huggingface.co/docs/huggingface_hub/package_reference/cli>
83. <https://support.apple.com/en-us/102426>
84. <https://support.apple.com/guide/messages/set-up-messages-ichte16154fb/mac>
85. <https://support.apple.com/guide/facetime/sign-in-to-or-out-of-facetime-on-mac-fctme7243ba3/mac>
86. <https://ml-explore.github.io/mlx/build/html/usage/distributed.html>
87. <https://github.com/incoai/splash/blob/main/docs/models.md>
88. <https://unsloth.ai/docs/models/qwen4>
89. <https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF/discussions/30>
90. <https://github.com/incoai/splash/blob/main/docs/server.md#agent-launchers>
91. <https://huggingface.co/litert-community/Qwen4-35B-A3B>
92. <https://huggingface.co/spaces/OpenEvals/local-llm-leaderboard>
93. <https://huggingface.co/spaces/OpenEvals/local-llm-leaderboard/blob/main/README.md>
94. <https://www.youtube.com/watch?v=aNTdFHKVA-g>
95. <https://www.youtube.com/watch?v=en1JTZaJPFg>
96. <https://github.com/incoai/splash/issues/1127>
97. <https://github.com/incoai/splash/issues/1225>
98. <https://github.com/incoai/splash/issues/1300>
99. <https://github.com/QwenLM/Qwen4/issues/16>
100. <https://github.com/ggml-org/llama.cpp/issues/34529>
101. <https://libre-software.net/ai/qwen4-35b-a3b-mac-studio-m5-ultra/>
102. <https://support.apple.com/en-us/121553>
103. <https://support.apple.com/en-us/126318>
104. <https://wccftech.com/apple-silicon-low-power-mode-m5-pro-draws-5w-qwen4-35b-a3b-60-toks/>
105. <https://www.apple.com/mac-studio/>
106. <https://www.apple.com/newsroom/2026/08/apple-introduces-new-mac-studio-with-m5-max-and-m5-ultra/>
107. <https://9to5mac.com/2026/03/26/apple-discontinues-the-mac-pro/>
108. <https://www.macrumors.com/2025/03/17/apples-m3-ultra-runs-deepseek-r1-efficiently/>
109. <https://www.apple.com/macbook-pro/>
110. <https://www.techradar.com/computing/apples-latest-macbook-pro-surges-ahead-for-battery-life-but-with-one-disappointing-surprise>
111. <https://www.youtube.com/watch?v=WJqO6TAUshM>
112. <https://wonjho-crypton.github.io/dadak-spotdiff/>
113. <https://github.com/wonjho-crypton/dadak-spotdiff>
114. <https://www.youtube.com/watch?v=9a4pMLaoGps>

---

[🏠 首页](../README.md) · [◀ 在 AMD（Radeon、Ryzen AI）上运行模型](12-local-amd.md) · [在你的工具里使用本地模型 ▶](14-local-tools.md)

<sub>最后更新 1/2/27。仅使用公开来源。</sub>
