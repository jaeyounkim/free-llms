# 01. Mac 分步设置（复制粘贴即可）

从一台全新的 Mac 开始,直到跑起 Qwen4-35B-A3B 服务器和一个编程智能体:每个代码块都可以直接原样粘贴进 Terminal。

- **Checked:** 12/17.

## 开始之前

- **时间:** 操作本身约 15 分钟,另外还要下载约 37GB(模型、PLE 表、视觉投影器和草稿模型,依据 Splash 的 [server docs](https://github.com/incoai/splash/blob/main/docs/server.md))。
- **更简短的版本:** [README,快速开始](../README.md#快速开始)。本页包含全部步骤。
- **引擎:** 本页基于 [Splash](https://github.com/incoai/splash) 1.8.2 或更新版本,运行在 M3 或更新芯片、macOS 26.4 或更新版本的 Mac 上。
  - 它内置了一份针对这个模型(`unsloth/Qwen4-35B-A3B-GGUF:UD-Q4_K_M`)的现成方案,Splash 文档称其为桌面应用在 24GB 及以上内存 Mac 上推荐的模型([performance.md](https://github.com/incoai/splash/blob/main/docs/performance.md))。
  - 它会把内存装不下的部分(路由专家、11.5GB 的逐层嵌入表(PLE)、旧的 KV 缓存)从 SSD 流式读取,因此只需设置一个参数 `--max-memory`,就能让它适配 24GB 到 128GB 的 Mac。
  - 它提供兼容 OpenAI 和 Anthropic 的 API、一个对话页面,以及 Claude Code、Codex、OpenCode、Hermes 和 pi 的一键启动器([Splash README](https://github.com/incoai/splash))。
  - 为什么选 Splash 而不是其他引擎:来源视频的正面对比([06,引擎基准测试](06-references.md#引擎测评500))和 [README,选择哪个引擎](../README.md#该选哪个引擎)。
- **M1 或 M2 Mac,或低于 26.4 的 macOS:** Splash 无法运行。用 [03,llama.cpp](03-alternatives.md#llamacpp) 代替第 5 到第 7 步。其他引擎及其速度:[03,一览速度](03-alternatives.md#速度一览)。
- **你的 Mac 的速度**取决于内存带宽,以及模型有多大比例能装进 `--max-memory`。
  - Splash 的 [performance 页面](https://github.com/incoai/splash/blob/main/docs/performance.md#smaller-ggufs-on-24-gb-macs)说,这个模型在 24GB Mac 上的解码速度比在 36GB 及以上的 Mac 上慢,因为专家和 11.5GB 的 PLE 表要从 SSD 流式读取;Splash 尚未在 24GB Mac 上做过测量。
  - 每种内存大小的预期速度:[02. 按 Mac 内存大小设置](02-tiers-32-48-64-128.md)。按芯片:[05. 选什么 Mac](05-hardware.md)。
  - 自己测量:[第 10 步](#第-10-步基准测试-可选)。
- **一般性的 Mac 设置**(引擎版本、内存、存储、隐私):[Mac 最佳实践](mac-best-practices.md)。

## 第 0 步:检查你的 Mac

苹果菜单 > 关于本机,可以看到芯片、内存和 macOS 版本。或者直接粘贴:

Mac 默认的 shell 是 zsh,请先在每个终端标签页里运行 `setopt interactivecomments`。否则粘贴带 `#` 注释的命令会报错。

```bash
sysctl -n machdep.cpu.brand_string                      # chip, e.g. Apple M4 Pro
echo "$(( $(sysctl -n hw.memsize) / 1073741824 ))GB RAM"
sw_vers -productVersion                                 # macOS version
df -h ~ | tail -1                                       # free disk (Avail column)
```

| 检查项 | 要求 |
|---|---|
| 芯片 | Apple M3 或更新版本(M1/M2:见 [03,llama.cpp](03-alternatives.md#llamacpp)) |
| macOS | 26.4 或更新版本 |
| 内存 | 最低 24GB,推荐 32GB 及以上 |
| 可用磁盘空间 | 每个档位都约需 70GB(37GB 的文件加上最多 32 GiB 的 SSD 缓存);[第 4 步](#第-4-步运行-preflight-检查) 会检查 |

- 32 GiB 是 Splash 自动 SSD 缓存([`--max-cache-disk`](#可选参数))的上限。

## 第 1 步:打开 Terminal

- 按 Cmd+Space,输入 `Terminal`,按 Return。
- 你会用到两个 Terminal 标签页:一个运行服务器,另一个运行其他所有操作。Cmd+T 打开新标签页。

## 第 2 步:安装 Homebrew

如果 `brew --version` 已经能用,跳过这一步。

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

- 它会要求输入你的 Mac 密码,并可能会安装 Apple 的 Command Line Tools(其中包含 `git`)。
- 安装完成后,它会打印 "Next steps",里面是类似下面这样的几行(如果它打印的内容不同,请复制它实际打印的内容):

```bash
echo >> ~/.zprofile
echo 'eval "$(/opt/homebrew/bin/brew shellenv zsh)"' >> ~/.zprofile
eval "$(/opt/homebrew/bin/brew shellenv zsh)"
brew --version
```

## 第 3 步:获取这些脚本

把 `scripts/`、`configs/hermes-config.yaml` 以及这个 `docs/` 文件夹(上面的链接)下载到一个名为 `qwen4-35b-a3b` 的本地目录,然后:

```bash
cd qwen4-35b-a3b
chmod +x scripts/*.sh
```

之后的每条命令都在这个文件夹里运行。在新的 Terminal 标签页里,先重新运行一遍这条 `cd` 命令。

## 第 4 步:运行 preflight 检查

```bash
scripts/preflight.sh
```

在一台 32GB Mac 上的示例输出:

```text
Chip:            Apple M4
RAM:             32GB
macOS:           26.4
Free disk:       180GB (need about 70GB: model + PLE table + SSD KV cache)
GPU wired limit: 0 MB (0 = macOS default)
Tier:            32GB
Splash supported: true (needs M3+ and macOS 26.4+; else see docs/03-alternatives.md)
Recommended:     quant=UD-Q4_K_M  --max-memory 24G  --max-context 200K
Launch:          scripts/splash_start.sh 32
Status:          ok
```

- `Status: ok`:可以继续。
- `Status: low_disk`,并带有磁盘相关的 `WARNING`:先清理空间(清空废纸篓、移走大文件),然后再运行一次。
- `Splash supported: false`(`Status: splash_unsupported`):改为按照 [03,llama.cpp](03-alternatives.md#llamacpp) 操作,跳过第 5 到第 7 步。
- 每个档位的设置分别意味着什么:[02,选择你的档位](02-tiers-32-48-64-128.md#选择你的档位)。

## 第 5 步:安装 Splash 1.8.2

```bash
brew install incoai/tap/splash
splash --version                   # should print 1.8.2 or newer
```

已经安装过:`brew update && brew upgrade splash`。每个引擎的当前版本:[Mac 最佳实践,引擎版本](mac-best-practices.md#引擎版本)。

### 为什么是 1.8.2

状态截至 12/17;每个问题的最新状态见 [04,已知问题与状态](04-troubleshooting.md#已知问题与状态)。

- **1.8.0 (12/8)** 新增了 4-bit KV 格式 `--kv-format nvfp4`,在同样内存下能多装 71% 的上下文。
  - 在 Qwen4 上,长时间智能体会话(150k 到 426k token)会出现循环:[incoai/splash#1127](https://github.com/incoai/splash/issues/1127)。
  - **不要添加 `--kv-format nvfp4`。** 默认的 INT8 就很好。
- **1.8.1** 在超过 200k token 后解码速度减半:[incoai/splash#1225](https://github.com/incoai/splash/issues/1225)。
- **从 1.7.8 到 1.8.2:** 在长时间、大量使用工具的智能体对话中,把 effort 设为 `high` 时,模型可能会把计划性的套话("I need to investigate this further. Let me check the details.")写进答案里:[incoai/splash#1300](https://github.com/incoai/splash/issues/1300),于 12/17 提交。报告者认为这与 Splash 版本无关,而是模型本身的问题。
- 来源视频固定使用 1.7.7 并阻止自动更新。如果你也想这样做:[04,回退到 1.7.7](04-troubleshooting.md#回退到-177)。

## 第 6 步:启动服务器

在 Terminal 标签页 1 里运行:

```bash
scripts/splash_start.sh
```

- 它会检测你的内存大小,并用对应档位的 `--max-memory` 和 `--max-context`([02,选择你的档位](02-tiers-32-48-64-128.md#选择你的档位))启动 Splash,再加上[下面的参数](#启动脚本设置的参数)。
- **首次运行:** 会下载约 37GB 到 Hugging Face 缓存目录 `~/.cache/huggingface/hub`。之后再启动会复用这些文件。
  - 想把模型放在外接磁盘上,先设置 `HF_HUB_CACHE`:[Mac 最佳实践,把模型存到外接磁盘](mac-best-practices.md#将模型文件存放在外接硬盘上)。
- 等到它打印出 `Ready`。**保持这个标签页打开**:关闭它或按 Ctrl+C 都会停止服务器。
- **还开着其他应用(浏览器、IDE、Docker)?** 把上限调低 2G,例如在 32GB 上:`MAX_MEMORY=22G scripts/splash_start.sh`。
- **覆盖设置:** 环境变量 `MAX_MEMORY`、`MAX_CONTEXT`、`PORT`(默认 8000)和 `EFFORT`(默认 `low`),或者在脚本后面加额外参数,例如 `scripts/splash_start.sh --offline`。

### 推理强度 (Reasoning effort)

- 该脚本会为 OpenAI Chat 和 Responses 客户端(Codex CLI、OpenCode、Hermes、pi、你自己写的代码)设置为 `low`。Claude Code 不受影响:它会在每次请求中自带推理设置([server docs](https://github.com/incoai/splash/blob/main/docs/server.md))。
- **在 `low` 下反复失败或重试的智能体:** 用 `EFFORT=high scripts/splash_start.sh` 重启(high 是模型自身的默认值)。
  - Qwen 的[模型卡](https://huggingface.co/Qwen/Qwen4-35B-A3B)警告,在多轮智能体任务中,较低的推理强度“并不总是能缩短整体任务完成时间”:反而可能导致更多失败和重试。
  - 在 `high` 强度下,留意长时间、大量使用工具的对话中出现的 [#1300](https://github.com/incoai/splash/issues/1300) 套话问题。
- **出现循环的智能体:** 保持 `low`([04,循环](04-troubleshooting.md#循环))。来源视频在更高强度下出现了循环。
- Qwen4 接受 `off`、`low`、`high` 和 `xhigh`。Splash 会把 `minimal` 映射为 low,`medium` 映射为 high,`max` 映射为 xhigh([server docs](https://github.com/incoai/splash/blob/main/docs/server.md))。

## 启动脚本设置的参数

| 参数 | 原因 |
|---|---|
| `--model unsloth/Qwen4-35B-A3B-GGUF:UD-Q4_K_M` | Unsloth 的 4-bit 文件:在 Unsloth 的准确率测试中为 94.4%,BF16 为 95.3%([Unsloth](https://unsloth.ai/docs/models/qwen4)) |
| `--max-memory` | 关键设置:限制 Splash 使用的内存,其余部分从 SSD 流式读取 |
| `--max-context` | 服务器接受的最长对话长度;Qwen4 原生支持 1M([model card](https://huggingface.co/Qwen/Qwen4-35B-A3B)) |
| `--default-reasoning-effort low` | 见 [推理强度 (Reasoning effort)](#推理强度-reasoning-effort) |
| `--idle-release off` | 让模型保持加载;Splash 的默认行为是空闲 10 分钟后释放它 |
| `--sampling-default` temperature 1.0, top_p 0.95, top_k 20 | Qwen 的思考模式采样值([model card](https://huggingface.co/Qwen/Qwen4-35B-A3B)) |
| `--kv-format`(未设置) | 保持默认的 INT8;见 [为什么是 1.8.2](#为什么是-182) |

- **两种模式下的采样**(依据 Qwen 模型卡):
  - 思考模式(默认):temperature 1.0,top_p 0.95,top_k 20,min_p 0,presence_penalty 0。
  - 关闭思考:temperature 0.7,top_p 0.8,top_k 20,presence_penalty 1.5。脚本的默认值是为思考模式设置的,所以要在每次请求中单独发送这些值。
  - 模型卡警告,presence_penalty 过高会导致语言混杂。
- **为什么 `--max-memory` 很重要:** 在没有设置上限的情况下,来源视频中那台 64GB Mac 在处理 759k token 的输入时,内存占用升到了 39.3GiB;设置为 `34G` 后就没有问题([06,主讲人的启动脚本](06-references.md#主讲人的启动脚本1128))。每种预算能装下什么:[02](02-tiers-32-48-64-128.md#选择你的档位)。
- **草稿模型(DFlash2)** 会自动下载并运行。它会提前猜测若干个 token,主模型一次性校验,从而加快解码速度。不需要额外设置;如果工具调用出现异常,参见 [04,工具调用失败](04-troubleshooting.md#工具调用失败)。
- **智能体任务请保持 4-bit。** 在一次长时间的编程智能体任务中,来源视频的 2-bit 得分出现崩溃,而短时间的基准测试看不出这个差距([06,量化精度](06-references.md#量化精度812))。

## 可选参数

把它们加在脚本后面,例如 `scripts/splash_start.sh --verify-rows all`(Splash 1.8.2 [server docs](https://github.com/incoai/splash/blob/main/docs/server.md))。

| 参数 | 作用 |
|---|---|
| `--max-concurrent-requests N` | 同时处理的请求数:默认 4,范围 1 到 8。如果只有你一个人用,设为 1 |
| `--verify-rows all` | 在单独运行、缓存状态相同且内存充足的情况下,让贪心或带种子的请求可复现。默认的 `auto` 更快,但不可复现 |
| `--ple-memory off` | 把整张 11.5GB 的 PLE 表都加载到内存里。默认的 `auto` 会通过行缓存流式读取;只有在能腾出 11.5GB 内存时才用 `off` |
| `--max-cache-disk <size>` | 缓存用的 SSD 空间。默认值:在一个下限(10 GiB,或容量低于 200 GiB 的卷上为 5%)之上可用空间的四分之一,最多 32 GiB。`0` 表示关闭 |

## 第 7 步:冒烟测试

在 Terminal 标签页 2 里运行:

```bash
cd ~/qwen4-35b-a3b
WAIT=3600 scripts/smoke_test.sh
```

- 它会等待服务器就绪(最多一小时,给首次下载留出时间),发送一个简短的请求,并在最后一行打印 `PASS`。
- 在浏览器里打开 http://127.0.0.1:8000:Splash 内置的对话页面。
- 回答期间打开"活动监视器 > 内存"。内存压力应保持绿色。
  - 变成黄色或红色:停止服务器,把 `MAX_MEMORY` 调低 2 到 4G 再重启([04,内存压力](04-troubleshooting.md#内存压力))。

## 第 8 步:连接智能体与应用

### 编程智能体

先安装智能体,然后在标签页 2 里运行它的 `splash` 启动器,同时服务器在标签页 1 里运行:

| 智能体 | 安装,然后启动 |
|---|---|
| Claude Code | `curl -fsSL https://claude.ai/install.sh \| bash`,然后 `splash claude` |
| Codex CLI | `brew install --cask codex`,然后 `splash codex` |
| OpenCode | `curl -fsSL https://opencode.ai/install \| bash`,然后 `splash opencode` |
| Hermes | `curl -fsSL https://hermes-agent.nousresearch.com/install.sh \| bash`([Hermes agent](https://github.com/NousResearch/hermes-agent)),然后 `splash hermes` |
| pi | `curl -fsSL https://pi.dev/install.sh \| sh`([pi](https://github.com/earendil-works/pi),需要 Node 22.19+:先运行 `brew install node`),然后 `splash pi` |

- 启动器会让智能体指向本地服务器;不需要再配置其他东西。参数会原样传递,例如 `splash codex resume --last`。
- `splash claude` 会以默认权限模式启动 Claude Code;加上 `--permission-mode auto` 可以启用自动模式(需要 Claude Code 2.1.278 或更新版本,据 Splash [server docs](https://github.com/incoai/splash/blob/main/docs/server.md))。
- **上下文:** 编程智能体大约需要 100K token 的上下文([Splash performance docs](https://github.com/incoai/splash/blob/main/docs/performance.md#smaller-ggufs-on-24-gb-macs):Claude Code 自身的提示词约为 33K);每个档位至少能提供 128K。
  - 把智能体的上下文长度设置为你档位对应的 `--max-context`;`splash` 启动器会自动帮你做这件事。
- **回答长度**([server docs](https://github.com/incoai/splash/blob/main/docs/server.md)):
  - `splash opencode` 和 `splash pi` 会把每次回答限制在 32K token。
  - Hermes 2026.9.7 及之后的版本会忽略这个上限,和 Codex 一样把限制交给服务器处理([Hermes releases](https://github.com/NousResearch/hermes-agent/releases))。
  - Claude Code 从 `CLAUDE_CODE_MAX_OUTPUT_TOKENS` 读取它的上限。
- 用 Claude Code 搭配 llama.cpp 或其他服务器:[Mac 最佳实践,搭配本地服务器使用 Claude Code](mac-best-practices.md#将-claude-code-连接到本地服务器)。

### Hermes 压缩

`splash hermes` 会把配置写入 `~/.hermes/profiles/splash/config.yaml`,并替你设置好上下文长度。先运行一次,然后在那里加一段压缩配置,让 Hermes 在上下文填满之前先做摘要。在 24GB 到 48GB 的 Mac 上,粘贴前先把 `0.8` 改成 `0.5`:

```bash
cat >> ~/.hermes/profiles/splash/config.yaml <<'YAML'
compression:
  threshold: 0.8
YAML
```

- **64GB 和 128GB:** `0.8` 在 800k 处开始摘要,早于来源视频的 64GB Mac 上约 850k 的内存内 KV 上限([06,Hermes 设置](06-references.md#hermes-设置1615))。
- **24GB 到 48GB:** `0.5`(估计值,本指南给出)。
- 完整的手动设置,包含每个档位的上下文长度:[configs/hermes-config.yaml](../configs/hermes-config.yaml)。

### 任何其他兼容 OpenAI 的工具

- Base URL:`http://127.0.0.1:8000/v1`
- API key:任意字符串。除非你设置了 `SPLASH_API_KEY`,否则 Splash 不需要密钥([Mac 最佳实践,隐私与鉴权](mac-best-practices.md#隐私与认证))。
- Model:从 `curl -s http://127.0.0.1:8000/v1/models` 得到的 id。
- **让每次请求的开头保持完全一致**(系统提示、工具列表,然后才是对话内容)。
  - 只有开头完全匹配时,Splash 才会复用之前请求的计算结果。
  - 需要共享这个缓存的请求还需要相同的 `cache_salt`([API docs](https://github.com/incoai/splash/blob/main/docs/api.md))。
- **严格工具(Strict tools):** 把工具标记为 `"strict": true`,会让 Splash 强制参数匹配其 JSON schema(字段按 schema 顺序排列,且全部必填)。当工具调用返回格式错误时可以用这个。
- **关闭思考:** 发送 `reasoning_effort: "off"`,并配合[参数说明](#启动脚本设置的参数)里关闭思考时的采样值。

### 用你自己的代码 (Python)

macOS 自带的 Python(3.9)对当前版本的 `openai` 包来说太旧了,该包需要 3.10 或更新版本([PyPI](https://pypi.org/project/openai/)),所以请用 Homebrew 装的 Python:

```bash
brew install python
"$(brew --prefix)/bin/python3" -m venv ~/qwen4-venv
~/qwen4-venv/bin/pip install openai
cat > ~/qwen4_hello.py <<'EOF'
from openai import OpenAI

client = OpenAI(base_url="http://127.0.0.1:8000/v1", api_key="local")
model = client.models.list().data[0].id
reply = client.chat.completions.create(
    model=model,
    messages=[{"role": "user", "content": "Explain MoE models in two sentences."}],
)
print(reply.choices[0].message.content)
EOF
~/qwen4-venv/bin/python ~/qwen4_hello.py
```

- 想要更快但不思考的回答:在 `create(...)` 里加上 `reasoning_effort="off"`。

### 韩文或其他语言的回答

韩文(或其他非英语)回答可能会混入汉字。修复方法,从最轻到最重:[04,回答中出现汉字](04-troubleshooting.md#回答中出现汉字)。

## 第 9 步:日常使用

- **启动:** 标签页 1,`cd ~/qwen4-35b-a3b && scripts/splash_start.sh`。
  - 没有网络,或想跳过更新检查:`scripts/splash_start.sh --offline`(不询问 Hugging Face,直接启动已安装的模型)。
- **停止:** 在标签页 1 按 Ctrl+C。
- **使用电池时:** 低电量模式(Low Power Mode)下表现依然良好。社区在一台 64GB M5 Pro(Splash 1.7.6,`UD-Q4_K_M`)上测得平均约 5W 功耗下 58.9 tok/s([wccftech,12/9](https://wccftech.com/apple-silicon-low-power-mode-m5-pro-draws-5w-qwen4-35b-a3b-60-toks/))。
- **睡眠:** Splash 只在有请求处理时才阻止 Mac 睡眠。
  - 想在请求间隙也阻止空闲睡眠:`caffeinate -i scripts/splash_start.sh`。
  - 合上盖子仍然会让 Mac 睡眠。
- **更新 Splash:** `brew update && brew upgrade splash`。更换版本之前,先查看 [04,已知问题与状态](04-troubleshooting.md#已知问题与状态)。
- **模型更新:** 在线启动时会检查 Hugging Face,只下载新模型提交中发生变化的文件;`--offline` 会跳过这一步。
- **单用户 API 服务器**(来源视频的配置):一次只处理一个请求,没有对话页面,启动时不联网:

```bash
scripts/splash_start.sh --offline --max-concurrent-requests 1 --no-webui
```

## 第 10 步:基准测试 (可选)

Splash 自带一个客户端基准测试工具 `speed.py`,可以用同样的方式对任何兼容 OpenAI 的服务器计时([validate.md](https://github.com/incoai/splash/blob/main/docs/validate.md#speed-against-other-engines))。在服务器运行的情况下,在本文件夹中运行:

```bash
git clone --depth 1 https://github.com/incoai/splash ~/splash-src
scripts/run_bench.sh my-mac --concurrency 1,4
```

- 结果保存在 `benchmarks/results/`。
- 脚本如何在 Mac 空闲时才运行、如何运行其他引擎,以及可以用来对比的本指南自身数据:[benchmarks,自己运行](../benchmarks/README.md#5-自己运行)。

## 第 11 步:卸载

```bash
brew uninstall splash
brew untap incoai/tap               # optional
ls ~/.cache/huggingface/hub          # model and draft folders, models--...
```

然后在 Finder 里把下面这些移到废纸篓(Cmd+Shift+G 可以直接打开路径):

- 在 `~/.cache/huggingface/hub`(或你设置的 `HF_HUB_CACHE`)里:
  - `models--unsloth--Qwen4-35B-A3B-GGUF`。
  - 草稿模型 `models--incoai--Qwen4-35B-A3B-DFlash2`;较旧的安装可能还有 `models--RadixArk--Qwen4-35B-A3B-Dflash2`。
- `~/Library/Application Support/Splash`(已安装模型的链接、运行时文件、thinking key)。
- `~/Library/Caches/Splash`(如果存在)。
- 启动器写入的智能体设置:`~/.hermes/profiles/splash`,以及 `~/.pi/agent/models.json` 里的 `splash` 提供方条目。
- 保存这些脚本的文件夹,以及如果创建过的话,`~/qwen4-venv`、`~/qwen4_hello.py`、`~/splash-src`。

任何一步出了问题:[04. 故障排查](04-troubleshooting.md)。

---

- **上一篇:** [Mac 上的 Qwen4-35B-A3B(24GB 到 128GB)](../README.md)
- **下一篇:** [02. 按 Mac 内存大小划分的设置（24 到 128GB）](02-tiers-32-48-64-128.md)
