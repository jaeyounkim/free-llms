# 在 Mac 上运行 Qwen4-35B-A3B（24GB 到 128GB）

写给想在 Apple Silicon Mac 上本地运行 Qwen4-35B-A3B 的人:这是什么、该用哪个引擎、如何开始,以及每个细节分别在哪里。

- **核实:** 12/17。
- 属于本网站的 [Apple Silicon Mac 指南](../../docs/13-local-mac.md),这个文件夹是该页面背后的详细参考和原始基准数据。这是一份非正式的社区指南:每个速度数据都标注了来源,官方、社区、本指南或估算。

## 你会得到什么

- **模型:** [Qwen4-35B-A3B](https://huggingface.co/Qwen/Qwen4-35B-A3B)(官方模型卡)。
  - Apache 2.0,12/4 发布([QwenLM/Qwen4](https://github.com/QwenLM/Qwen4))。
  - 专家混合(Mixture of Experts):总参数 35B,每个 token 激活约 3B,因此解码速度快。
  - 原生 1M token 上下文,支持视觉输入,有 thinking 和 non-thinking 两种模式。
- **引擎:** [Splash](https://github.com/incoai/splash)。
  - 会把内存装不下的部分从 SSD 流式读取,因此 24GB 或 32GB 的 Mac 也能运行。
- **API:** 地址为 `http://127.0.0.1:8000/v1` 的 OpenAI 兼容服务器,另有一个对话页面 http://127.0.0.1:8000。

## 该选哪个引擎

- **推荐:Splash**,需要 M3 或更新芯片,macOS 26.4 或更新版本。
  - 在一个社区来源视频的同一台 Mac 测试中(社区,Splash 1.7.7)也比 oMLX 更快:[06,引擎基准测试](docs/06-references.md#引擎测评500)。
- **M1/M2 Mac,或低于 26.4 的 macOS:** Splash 无法运行。请使用 llama.cpp([03,llama.cpp](docs/03-alternatives.md#llamacpp));如果内存装得下这个模型,也可以用 Ollama([03,Ollama](docs/03-alternatives.md#ollama)):在本仓库的自测中,Ollama 更快([Mac 指南](../../docs/13-local-mac.md#我们自己的测试qwen4-35b-a3bm5-pro121826))。
- 这项选择的原因,以及其他引擎的速度:[01,开始之前](docs/01-setup-step-by-step.md#开始之前) 和 [03. 其他引擎](docs/03-alternatives.md)。

## 快速开始

不熟悉 Terminal 或 Homebrew?请跟着可以直接复制粘贴的指南操作:[01. Mac 分步设置](docs/01-setup-step-by-step.md)。先获取这个文件夹([01 第 3 步](docs/01-setup-step-by-step.md#第-3-步获取这些脚本));下面的所有命令都从这个文件夹(`mac/qwen4-35b-a3b/`)运行。

1. 检查你的 Mac:`scripts/preflight.sh`([01 第 4 步](docs/01-setup-step-by-step.md#第-4-步运行-preflight-检查))。
   - 至少需要 24GB 内存,推荐 32GB 或以上。
   - 每个档位都需要约 70GB 可用 SSD 空间(本指南的估算)。
2. 安装 Splash:`brew install incoai/tap/splash`,1.8.2 或更新版本([01 第 5 步](docs/01-setup-step-by-step.md#第-5-步安装-splash-182))。
3. 启动:`scripts/splash_start.sh`([01 第 6 步](docs/01-setup-step-by-step.md#第-6-步启动服务器))。
   - 会根据你的内存大小自动选择设置。
   - 首次运行会下载约 37GB(根据文件大小估算)。
4. 测试:`WAIT=3600 scripts/smoke_test.sh` 会输出 `PASS`([01 第 7 步](docs/01-setup-step-by-step.md#第-7-步冒烟测试))。
5. 使用([01 第 8 步](docs/01-setup-step-by-step.md#第-8-步连接智能体与应用))。
   - 对话页面:http://127.0.0.1:8000。
   - 编程智能体:`splash claude`、`splash codex` 或 `splash opencode`。

让你的 AI 智能体代劳:告诉它 **"Follow mac/qwen4-35b-a3b/AGENT_SETUP.md in this guide."** ([AGENT_SETUP.md](AGENT_SETUP.md))。

## 已知问题

- Splash 特有的问题和推荐版本:[04,已知问题与状态](docs/04-troubleshooting.md#已知问题与状态)。
- 其他引擎(Ollama、LM Studio/mlx-engine、mlx-lm、llama.cpp)的问题:thinking 模式解析、工具调用、崩溃、内存、视觉与量化缺口、最低版本要求:[04,按引擎分类的已知问题](docs/04-troubleshooting.md#按引擎分类的已知问题ollamalm-studiomlx-lmllamacpp)。

## 选择你的设置

启动脚本使用下列数值。按档位划分的完整表格、速度和注意事项:[02,选择你的档位](docs/02-tiers-32-48-64-128.md#选择你的档位)。

| Mac 内存 | 起始设置 |
|---|---|
| 24GB | `--max-memory 16G --max-context 128K`(本指南的选择;较慢,从 SSD 流式读取) |
| 32GB | `--max-memory 24G --max-context 200K`(上限来自一个社区来源视频,约 60 到 75 tok/s,来源视频估算) |
| 48GB | `--max-memory 34G --max-context 512K`(本指南的选择) |
| 64GB | `--max-memory 34G --max-context 1M`(一个社区来源视频的实际配置) |
| 128GB | `--max-memory 64G --max-context 1M`(本指南的选择),或 llama.cpp UD-Q6_K / UD-Q8_K_XL([03](docs/03-alternatives.md#llamacpp)) |

## 按阅读顺序排列的文档

1. [01. Mac 分步设置](docs/01-setup-step-by-step.md):从一台全新的 Mac 开始,可以直接复制粘贴的搭建步骤,启动脚本的每个参数及其原因,智能体,卸载。
2. [02. 按 Mac 内存大小划分的设置（24 到 128GB）](docs/02-tiers-32-48-64-128.md):档位表格和各档位的注意事项。
3. [03. 其他引擎](docs/03-alternatives.md):llama.cpp、MLX、Ollama、LM Studio、oMLX、LiteRT-LM。
4. [04. 故障排查](docs/04-troubleshooting.md):已知的 Splash 问题,回答中出现汉字,内存压力,循环,工具调用。
5. [05. 选什么 Mac](docs/05-hardware.md):按 Mac 芯片和内存大小整理的公开速度数据图表。
6. [基准测试](benchmarks/README.md):本指南的测量数据,以及如何测量你自己的机器。
7. [06. 参考资料](docs/06-references.md):来源视频的数据,以及全部来源链接。
8. 更完整的叙事式教程(安装、首次运行、编程智能体、调优、故障排除):[blog/qwen4-on-mac/](blog/qwen4-on-mac/)。

## 仓库结构

- `scripts/preflight.sh`:只读的 Mac 检测脚本,输出你的档位和设置(供智能体使用的 `--json`)。
- `scripts/splash_start.sh`:按你的档位设置启动 Splash。
- `scripts/smoke_test.sh`:检查 API 是否有响应。
- `scripts/run_bench.sh`:用 Splash 的基准测试客户端测量速度([benchmarks](benchmarks/README.md#5-自己运行))。
- `configs/hermes-config.yaml`:长上下文场景下的 Hermes 智能体设置。

## 备注

- **来源视频:** [32GB 맥 미니에 Qwen4 올리는 법 | 메모리가 모자라면 SSD를 씁니다](https://www.youtube.com/watch?v=JKGuj0O2bT8)（在 32GB Mac mini 上运行 Qwen4：内存不够就用 SSD）,Drive Tech Odyssey,12/15。其数据:[06,来源视频](docs/06-references.md#来源视频)。
- **安全性:** Splash 仅监听 127.0.0.1。API 密钥认证默认关闭,但可通过 `--api-key` 或 `SPLASH_API_KEY` 启用([Splash 服务器文档](https://github.com/incoai/splash/blob/main/docs/server.md#network-and-authentication))。不要将该端口暴露到网络中:[隐私与认证](docs/mac-best-practices.md#隐私与认证)。

---

- **上一篇:** [在 Mac 上运行本地 LLM:当前最佳实践](docs/mac-best-practices.md)
- **下一篇:** [01. Mac 分步设置](docs/01-setup-step-by-step.md)
