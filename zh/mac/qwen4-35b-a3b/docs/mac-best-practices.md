# 在 Mac 上运行本地 LLM:当前最佳实践

写给在 Apple Silicon Mac 上运行本地 LLM 的用户:适用于所有模型的通用设置(引擎版本、内存、存储、Claude Code、隐私、测量)。模型专属设置请参见各模型自己的指南,例如 [Qwen4-35B-A3B](../README.md)。

- **核实:** 12/17。每一条都链接到在该日期仍然有效的来源。

## 引擎版本

以下为 12/17 的最新版本。各模型指南都链接到这里,而不是重复列出。

| 引擎 | 最新版本 |
|---|---|
| [Splash](https://github.com/incoai/splash/releases) | 1.8.2(12/14)。需要 M3 或更新芯片以及 macOS 26.4 或更新版本 |
| [Ollama](https://github.com/ollama/ollama/releases) | v0.40.24(12/17) |
| [oMLX](https://github.com/jundot/omlx/releases) | 0.8.6rc2(12/13),候选发布版;最新稳定版是 0.8.5(12/3) |
| [mlx-lm](https://github.com/ml-explore/mlx-lm/releases) | 0.32.2(10/15),暂无更新版本 |
| [llama.cpp](https://github.com/ggml-org/llama.cpp/releases) | v1.2.0(12/16);v1.0.0 于 11/13 发布;滚动构建以 bNNNNN 标记(预发布版;12/17 为 b13432,此后每日更新) |
| [LM Studio](https://lmstudio.ai/changelog/lmstudio) | 0.4.31(12/9) |
| [Bionic](https://lmstudio.ai/bionic) | 1.2.6(12/9)。LM Studio 面向开放模型的独立智能体应用,并非 LM Studio 改名;内置 llama.cpp、Splash 和 oMLX 引擎包([更新日志](https://lmstudio.ai/changelog)) |

- 在进行基准测试或提交 bug 之前先更新:Homebrew 安装请运行 `brew update && brew upgrade`。

## 内存与 wired 限制

- **Splash:** 启动时规划内存,放不下的部分从 SSD 流式读取([服务器文档](https://github.com/incoai/splash/blob/main/docs/server.md#memory-and-context))。
  - `--max-memory` 设置的是 Metal 分配量的上限(而非整个进程的内存),最大可到 GPU 推荐工作集减去一定余量。
  - 不设置时,自动预算最多使用 Mac 内存的十分之九。
  - 下面的 GPU wired 限制仍然适用:在调高了 `iogpu.wired_limit_mb` 的 Mac 上,Splash 的推荐值也会跟着调高的限制走。自动预算仍会保留十分之一的内存不被锁定;只有显式设置 `--max-memory` 才能超过这个比例,且最多到推荐值为止。
- **llama.cpp 和 MLX:** macOS 会限制 GPU 可锁定(wired)的内存量。对于接近你内存容量大小的模型,需要调高该限制([mlx-lm README](https://github.com/ml-explore/mlx-lm)):
  - `sudo sysctl iogpu.wired_limit_mb=<MB>`:数值要大于模型大小(单位 MB),但小于 Mac 的总内存。
  - 128GB Mac 上的示例:`sudo sysctl iogpu.wired_limit_mb=114688`(112GB),本指南采用的示例。
  - 为 macOS 和应用程序留出 8 到 16GB 是本指南的估算,没有已发布的来源给出具体数字。
- **Ollama:** 在 Apple Silicon 上,对于其 MLX 运行时支持的架构,默认使用 MLX 运行模型(自 [v0.40.0](https://github.com/ollama/ollama/releases/tag/v0.40.0) 起);其他模型则使用其 llama.cpp 运行时。

## 将模型文件存放在外接硬盘上

- Hugging Face 的下载内容(Splash、mlx-lm、`hf download`)会存放到 `HF_HUB_CACHE`,默认路径为 `$HF_HOME/hub`。
  - `HF_HOME` 默认是 `~/.cache/huggingface`,其中也保存着你的 token([环境变量](https://huggingface.co/docs/huggingface_hub/package_reference/environment_variables))。
- 若只想把模型存放在外接硬盘上:`export HF_HUB_CACHE=/Volumes/<disk>/huggingface/hub`。
  - 把 `<disk>` 换成 `ls /Volumes` 列出的名称。
- 要迁移已有缓存,请移动整个 `hub` 文件夹,而不是单个文件:缓存的快照是指向其 `blobs` 文件夹的符号链接([管理缓存](https://huggingface.co/docs/huggingface_hub/guides/manage-cache))。

## 将 Claude Code 连接到本地服务器

Claude Code 使用的是 Anthropic Messages API。以下服务器都提供该接口:

| 服务器 | 使用方法 |
|---|---|
| Splash | `splash claude`,无需配置;前提是已经安装了 Claude Code([智能体启动器](https://github.com/incoai/splash/blob/main/docs/server.md#agent-launchers)) |
| llama.cpp | `llama-server` 提供一个 Anthropic 风格的 `/v1/messages` 接口;其 README 并未做出明确的兼容性承诺,且工具调用需要 `--jinja`(默认开启)([服务器 README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md))。Claude Code 从 `ANTHROPIC_BASE_URL` 读取其接口地址([Claude Code LLM 网关文档](https://code.claude.com/docs/en/llm-gateway)),所以 `ANTHROPIC_BASE_URL=http://127.0.0.1:<port> claude` 理论上可行;本指南尚未测试过 |
| LM Studio | `ANTHROPIC_BASE_URL=http://localhost:1234 ANTHROPIC_AUTH_TOKEN=lmstudio claude`([文档](https://lmstudio.ai/docs/developer/anthropic-compat)) |
| Ollama | `ANTHROPIC_BASE_URL=http://localhost:11434 ANTHROPIC_AUTH_TOKEN=ollama claude`;该 token 是必填项,但内容会被忽略([文档](https://docs.ollama.com/api/anthropic-compatibility)) |

- llama-server 现在的默认端口是 9931,不再是 8080;如果某个指南给出的是其他端口,请传入 `--port`([服务器 README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md))。
  - Qwen4 指南以 `--port 8080` 启动,所以那里应该是 `ANTHROPIC_BASE_URL=http://127.0.0.1:8080 claude`([llama.cpp 命令](03-alternatives.md#llamacpp);[Claude Code LLM 网关文档](https://code.claude.com/docs/en/llm-gateway));本指南尚未测试过。
- Ollama 在该 API 上不支持提示词缓存(`cache_control`)、`tool_choice` 或 token 计数,因此长时间的智能体会话会重新处理更多的提示内容([文档](https://docs.ollama.com/api/anthropic-compatibility))。

## 隐私与认证

| 服务器 | 默认设置 |
|---|---|
| Splash | 127.0.0.1:8000。除非你设置了 `--api-key` 或 `SPLASH_API_KEY`,否则没有密钥([服务器文档](https://github.com/incoai/splash/blob/main/docs/server.md#network-and-authentication)) |
| llama-server | 127.0.0.1。可通过 `--api-key`、`--api-key-file` 或 `LLAMA_API_KEY` 设置密钥([服务器 README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)) |
| Ollama | 127.0.0.1:11434([常见问题](https://github.com/ollama/ollama/blob/main/docs/faq.mdx))。没有内置密钥;`OLLAMA_HOST` 可更改地址 |
| LM Studio | 仅限本机访问,除非开启了"在局域网上提供服务"([文档](https://lmstudio.ai/docs/developer/core/server/serve-on-network))。开启"需要身份验证"可添加 API token([文档](https://lmstudio.ai/docs/developer/core/authentication)) |
| mlx_lm.server | 127.0.0.1:8080,没有 API 密钥选项;其文档说明不建议用于生产环境([SERVER.md](https://github.com/ml-explore/mlx-lm/blob/main/mlx_lm/SERVER.md)) |

- 默认设置请保持在 127.0.0.1。
  - 若需要从其他机器访问服务器,请使用 SSH 隧道(`ssh -L 8000:127.0.0.1:8000 <mac>`),而不是直接绑定到网络。
- 如果必须绑定到网络,请使用带密钥选项的服务器(Splash、llama-server、LM Studio)并先设置密钥。
  - 让 Ollama 和 mlx_lm.server 保持在 127.0.0.1。

## 测量速度

- 分别比较解码速度(生成时每秒 token 数)和预填充速度(读取输入时);长输入往往受限于预填充阶段。
- **llama.cpp:** `llama-bench -m <model.gguf> -p 512 -n 128`(默认值:512 个提示 token,生成 128 个 token)。加上 `-d <tokens>` 可在更长的上下文深度下测试([llama-bench](https://github.com/ggml-org/llama.cpp/tree/master/tools/llama-bench))。
- **mlx-lm:** `mlx_lm.benchmark --model <repo> --prompt-tokens 4096 --generation-tokens 512 --num-trials 3`([benchmark.py](https://github.com/ml-explore/mlx-lm/blob/main/mlx_lm/benchmark.py))。
- **Splash,以及能与本指南结果对比的测试:** 参见 Qwen4 基准测试中的[自己运行](../benchmarks/README.md#5-自己运行)。

## mlx-lm 服务器

来自 [SERVER.md](https://github.com/ml-explore/mlx-lm/blob/main/mlx_lm/SERVER.md) 和 [mlx-lm README](https://github.com/ml-explore/mlx-lm):

- `mlx_lm.server --model <repo>` 会在 127.0.0.1:8080 上提供一个类 OpenAI 的 API。
- `--prompt-cache-size`(默认 10)和 `--prompt-cache-bytes` 可以让之前的提示保持缓存,这对需要重发长历史记录的智能体很有帮助。
- `--kv-bits`、`--kv-group-size` 和 `--quantized-kv-start` 可以量化 KV 缓存,以容纳更长的上下文。

## Thunderbolt 5

多台 Mac 可以共同运行一个模型([MLX 分布式文档](https://ml-explore.github.io/mlx/build/html/usage/distributed.html)):

- macOS 26.2 增加了通过 Thunderbolt 5 实现的 RDMA 功能,MLX 的分布式后端(JACCL)用它来把一个模型拆分到多台 Mac 上。
- 每台 Mac 都需要配备 Thunderbolt 5 接口。
- 需要在每台 Mac 的 macOS 恢复模式中分别启用一次:打开终端,运行 `rdma_ctl enable`,然后重启。
  - 即使使用 sudo,也无法远程操作。
  - 可用 `ibv_devices` 检查。

---

- **上一篇:** 无,这是本文件夹中的第一页。
- **下一篇:** [在 Mac 上运行 Qwen4-35B-A3B（24GB 到 128GB）](../README.md)
