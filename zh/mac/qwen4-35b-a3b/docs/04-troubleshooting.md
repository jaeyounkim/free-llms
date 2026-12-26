# 04. 故障排查

面向任何 Qwen4 设置出问题的读者:找到你的症状;每条修复方法都链接它所改动的步骤。本页也负责维护已知问题的状态和版本锁定。

- **Checked:** 12/17.

## 已知问题与状态

状态截至 12/17。每个问题的来龙去脉见 [06,Splash 版本](06-references.md#splash-版本648)。

- **推荐 Splash:1.8.2(12/14)或更新**,使用默认的 INT8 KV 缓存。原因:[01,为什么是 1.8.2](01-setup-step-by-step.md#为什么是-182)。
- [incoai/splash#1127](https://github.com/incoai/splash/issues/1127):使用 `--kv-format nvfp4` 时,智能体在 150k 到 426k 上下文之间会陷入循环。**未关闭**,无评论。
  - 解决方法:不要使用 `--kv-format nvfp4`。启动脚本保持 INT8 默认值。
- [incoai/splash#1225](https://github.com/incoai/splash/issues/1225):1.8.1 上超过 200k token 后解码速度减半。**未关闭。**
  - 另一位用户(CarloArpini)于 12/15 在 1.8.2(M3 Ultra)上重新测试,写道"从我们这边看,1.8.2 似乎已经完全修复了"。
- [incoai/splash#1300](https://github.com/incoai/splash/issues/1300)(关注项):12/17 提交的**未关闭报告**,尚未得到维护者确认。
  - 报告内容:在长而充满工具调用的智能体对话中,Qwen4 会把计划性文字("I need to investigate this further. Let me check the details.")写进答案里。在使用 INT8 KV 和 `high` 推理强度的 Splash 1.7.8 到 1.8.2 上都出现过。
  - 报告者认为这与切换到 Qwen4 有关,而不是 Splash 版本的问题。
- [QwenLM/Qwen4#16](https://github.com/QwenLM/Qwen4/issues/16):模型有时在工具调用后不结束当前轮次。**未关闭**(自 12/4 起)。
- [ggml-org/llama.cpp#34529](https://github.com/ggml-org/llama.cpp/issues/34529):带多个参数的工具会收到空参数。**未关闭,存疑**:一位维护者在官方 Qwen4 检查点上无法复现。
  - 详情:[按引擎分类的已知问题,llama.cpp](#llamacppmetal)。
- [incoai/splash#1264](https://github.com/incoai/splash/issues/1264):在 M3 Max 上 `oQ4h-mtp` 比 `oQ4e-mtp` 慢很多。详情见 [03,oMLX](03-alternatives.md#omlx)。

## 按引擎分类的已知问题(Ollama、LM Studio、mlx-lm、llama.cpp)

以下是 Splash 之外其他引擎特有的问题,截至 12/17 已在公开页面上确认。各引擎的安装命令见 [03,其他引擎](03-alternatives.md)。

### Ollama

- 需要 **Ollama 0.40.21**(12/4)或更新版本,`qwen4:35b-a3b` 才存在([发布说明](https://github.com/ollama/ollama/releases/tag/v0.40.21),[模型标签](https://ollama.com/library/qwen4/tags))。
- 如果生成正常停止,但模型始终没有输出结尾的 `</think>` 标签,Ollama 会把整个回答当作 `thinking` 返回,`content` 为空。**未关闭**,0.40.21([ollama/ollama#20230](https://github.com/ollama/ollama/issues/20230))。
- 如果模型自己的推理文本里出现了字面的 `</think>` 字符串,Ollama 会在那里截断,并把多余的 `</think>` 泄漏进可见的回答里。**未关闭**,0.40.22([ollama/ollama#20440](https://github.com/ollama/ollama/issues/20440))。
- MLX 运行器在上下文超过约 2k token 后会崩溃(Metal 编译器中止,表现为 HTTP 500 或流被截断)。在 0.40.21 之后**已修复**:请更新到最新版本([ollama/ollama#20173](https://github.com/ollama/ollama/issues/20173))。
- 在 MLX 运行器上将 `OLLAMA_NUM_PARALLEL` 设为大于 1 同时处理多个请求,可能会把两个对话的上下文搞混。**未关闭**,0.40.21,仅限 MLX 运行器。解决方法:设置 `OLLAMA_NUM_PARALLEL=1`,或改用 GGUF 标签而不是 `-nvfp4` 标签([ollama/ollama#20402](https://github.com/ollama/ollama/issues/20402))。
- 宽幅(横向)图片有时会得到一个看似自信但完全不相关的错误答案;同一张图片裁剪成正方形或竖向后则能正确读取。**未关闭,存疑**:一位维护者未能复现([ollama/ollama#20206](https://github.com/ollama/ollama/issues/20206))。

### LM Studio 与 mlx-engine

- MLX 上使用 Qwen4 工具调用需要 **LM Studio 0.4.31**(12/9)或更新版本,并运行 `lms runtime update --all`([更新日志](https://lmstudio.ai/changelog/lmstudio))。
- 在 0.4.30 及更早版本上,MLX 引擎会返回原始的工具调用文本(`<tool_call><function=...>`)而不是实际调用工具;GGUF 不受影响。**已在 0.4.31 修复**([lmstudio-ai/lmstudio-bug-tracker#2738](https://github.com/lmstudio-ai/lmstudio-bug-tracker/issues/2738))。
- 持续一小时以上的并行智能体会话可能因 Metal 缓冲区数量上限错误而让 MLX 引擎崩溃并卸载模型;之后的请求会收到 HTTP 400。**未关闭**,0.4.31,MLX 引擎构建版本 `app-mlx-generate-mac14-arm64@46`,在 8 位 MTP 加 `--parallel 4` 时出现([lmstudio-ai/lmstudio-bug-tracker#2759](https://github.com/lmstudio-ai/lmstudio-bug-tracker/issues/2759))。
  - 解决方法:定期重启服务器,或调低 `--parallel`。
- 在内存紧张的 Mac(22GB 或更少)上,加载前先提高 GPU wired 内存上限:[Mac 最佳实践,内存与 wired 限制](mac-best-practices.md#内存与-wired-限制)。
- 普通的 4 位 MLX 构建([mlx-community/Qwen4-35B-A3B-4bit](https://huggingface.co/mlx-community/Qwen4-35B-A3B-4bit))在 oMLX 下对大多数提示都会循环。解决方法:改用混合精度构建(`oQ4e`/`oQ6e`)而不是普通 4 位版本([讨论 #2](https://huggingface.co/mlx-community/Qwen4-35B-A3B-4bit/discussions/2))。
- 目前没有任何 MLX 构建支持视频输入;图片输入只能通过基于 mlx-vlm 的构建实现([lmstudio-ai/mlx-engine](https://github.com/lmstudio-ai/mlx-engine))。

### mlx-lm

- 主线 mlx-lm(PyPI 发行版)目前还不支持 Qwen4:加载时会报 `ValueError: Model type qwen4_moe not supported`。相关补丁是两个尚未合并的开放 PR,[ml-explore/mlx-lm#2140](https://github.com/ml-explore/mlx-lm/pull/2140)(文本)和 [#2141](https://github.com/ml-explore/mlx-lm/pull/2141)(图片)。
  - 直接使用它们:在虚拟环境中运行 `pip install -U git+https://github.com/ml-explore/mlx-lm.git@refs/pull/2141/head`。本指南的 MLX 路线改用 Unsloth 的补丁来避开这个问题([03,MLX](03-alternatives.md#mlx))。
- 该 PR 分支的视觉转换版本不包含 MTP 头,也不支持视频输入([mlx-community/Qwen4-35B-A3B-4bit 模型卡](https://huggingface.co/mlx-community/Qwen4-35B-A3B-4bit))。
- 不带 `--max-kv-size` 运行 `mlx_lm.server` 可能会占用 Mac 的大部分内存,一旦智能体会话的上下文超过约 58k token 就会导致内核崩溃。**已在 mlx-lm 0.31.0 修复**([ml-explore/mlx-lm#883](https://github.com/ml-explore/mlx-lm/issues/883))。
  - 0.31.0 加入了 `--max-kv-size` 和缓存大小限制。在长时间的智能体会话中请加上 `--max-kv-size`。
- 该架构的 `gated_delta_update` 缺少一个读出缩放系数,修复前会导致输出不连贯(数值大约偏大 11 倍)。**已在 `main` 分支修复**([ml-explore/mlx-lm#1798](https://github.com/ml-explore/mlx-lm/issues/1798));请保持 mlx-lm 代码为最新。
- 当模型的 `sanitize()` 步骤重命名权重时,按模块设置的量化覆盖可能被悄悄丢弃,这会影响 Qwen4 的混合精度方案(路由器和视觉部分保持 bf16)。**未关闭**([ml-explore/mlx-lm#1924](https://github.com/ml-explore/mlx-lm/issues/1924))。
- 统一内存的 wired 限制解决方法同样适用于此:[Mac 最佳实践,内存与 wired 限制](mac-best-practices.md#内存与-wired-限制)。

### llama.cpp(Metal)

- 需要 **12/3 或之后**的构建版本(最早的原生支持版本,[build b12969](https://github.com/ggml-org/llama.cpp/releases/tag/b12969)),否则会看到 `unknown pre-tokenizer 'qwen4'` 错误。
- 带有两个或更多参数的工具调用可能会收到空参数。**未关闭,存疑**([ggml-org/llama.cpp#34529](https://github.com/ggml-org/llama.cpp/issues/34529))。
  - 维护者 aldehir 在官方 Qwen4 检查点上未能复现,怀疑这是某个第三方转换版本的问题,而不是官方权重的问题。
- 视觉功能需要单独的投影文件(`mmproj-BF16.gguf`),通过 `llama-mtmd-cli --mmproj ... --image ...` 使用;除非单独获取该文件,否则 Unsloth 的默认转换版本只支持文本([Unsloth 指南](https://unsloth.ai/docs/models/qwen4))。
- 在一次后端对比中,输出相对同一量化级别的 Qwen3.6 漂移更多;该报告对比的是 Vulkan 与 CPU,尚未确认是否为 Metal 特有问题。**未关闭**([ggml-org/llama.cpp#34491](https://github.com/ggml-org/llama.cpp/issues/34491))。
- 社区对量化质量的看法:动态量化(Unsloth)在简单任务上到 IQ2 至 IQ3 仍可用,但在长任务或困难任务上会明显下降,且下降程度因后端而异([讨论 #65](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF/discussions/65))。本指南自己的量化精度表见 [06,量化精度](06-references.md#量化精度812)。
- GPU wired 内存上限在这里同样适用:[Mac 最佳实践,内存与 wired 限制](mac-best-practices.md#内存与-wired-限制)。

## 回答中出现汉字

- 症状:韩文(或其他非英语)回答中出现汉字。
- 原因:分词器中汉字 token 的数量约为韩文(谚文)token 的 8 倍,因此采样会偏向汉字。证据见 [06,韩文回答中的汉字](06-references.md#韩文回答中的汉字1010)。
- 解决方法,从轻到重:
  1. 在思考模式下将 `presence_penalty` 保持为 0。启动脚本不会设置这个值,而 [Qwen 模型卡](https://huggingface.co/Qwen/Qwen4-35B-A3B)警告数值过高可能导致语言混杂。
  2. 加入一条系统消息:"Answer only in Korean."
  3. 应用 [LPFchan/Qwen4-35B-A3B-Multilingual-Fix-LoRA](https://huggingface.co/LPFchan/Qwen4-35B-A3B-Multilingual-Fix-LoRA)(17.7MiB)。在来源视频中,11 个韩文回答里含汉字的从 7 个降到 0 个,但解码速度从 149 降到 144 tok/s,智能体评分从 7.22 降到 6.41。
  4. 纯韩文的社区变体版本:[jaymunsh/qwen4-35b-a3b-ko-langfix](https://github.com/jaymunsh/qwen4-35b-a3b-ko-langfix)(MLX 4-bit 合并版本,本指南未测试)。
- 如果你主要用英文工作,可以跳过这项修复。

## 内存压力

- 症状:出现内存交换或回答极慢;活动监视器显示黄色或红色内存压力;一次回答要花几分钟。
- 解决方法:把内存上限调低 2 到 4G 并重启,例如在 64GB Mac 上执行 `MAX_MEMORY=30G scripts/splash_start.sh`(默认 34G)。你所在档位的默认值见 [02,选择你的档位](02-tiers-32-48-64-128.md#选择你的档位);具体设置见 [01,第 6 步](01-setup-step-by-step.md#第-6-步启动服务器)。
  - 在来源视频中,一台不设上限的 64GB Mac 在 759k token 输入时很慢:幻灯片给出一次回答耗时 262 秒,旁白说的是 26 秒([06,来源视频](06-references.md#来源视频))。
- 关闭不需要的浏览器标签页和应用;它们会占用同一块内存。
- 检查内存交换:`sysctl vm.swapusage`。
- 如果直接运行 llama.cpp、MLX 或 mlx-lm 而不是 Splash:请按引擎分别提高 GPU wired 内存限制,见 [按引擎分类的已知问题](#按引擎分类的已知问题ollamalm-studiomlx-lmllamacpp) 和 [Mac 最佳实践,内存与 wired 限制](mac-best-practices.md#内存与-wired-限制)。

## 磁盘空间不足

- Splash 需要约 37GB 的模型文件,加上 SSD 上最多 32GiB 的 KV 缓存。
- 检查:`df -h ~`。在每个档位上都保留约 70GB 空闲空间(本指南的估算:37GB 下载加最多 32GiB 的 SSD KV 缓存)。preflight 脚本会检查这一点。
- 缩小 SSD KV 缓存:`scripts/splash_start.sh --max-cache-disk 16G`(或设为 `0` 关闭)。选择该值的规则见 [01,可选参数](01-setup-step-by-step.md#可选参数)。

## 循环

- 症状:长时间智能体会话中出现循环或重复推理。
- 把推理强度保持在启动脚本的默认值 `low`(`EFFORT=low`)。它适用于 OpenAI Chat 和 Responses 客户端;Claude Code 会在每次请求中自行设置推理强度。
  - 如果你把它调高到 `high` 后智能体开始循环,就改回 `low`。如果在 `low` 下失败或重试更多,就用 `high`。推理强度说明见 [01,推理强度](01-setup-step-by-step.md#推理强度-reasoning-effort)。
- 确认你**没有**使用 `--kv-format nvfp4`([#1127](#已知问题与状态))。
- 在智能体中更早进行摘要压缩(Hermes 的 `compression.threshold`)。
- 各种量化等级都有循环的报告,不只是小量化版本:
  - [Discussion #32](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF/discussions/32) 报告了 UD-Q4_K_XL、450k 上下文下的 UD-IQ4_XS,以及 Q5 和 Q6 量化版本都出现过循环。
  - Unsloth 自己的指南也指出,小量化版本更容易出现循环([unsloth.ai/docs/models/qwen4](https://unsloth.ai/docs/models/qwen4))。
- 答案里出现 "Let me check the details." 这类计划性文字是另一个问题,相关报告尚未关闭:[#1300](#已知问题与状态)。
- 普通 4 位 MLX 构建(非 Splash)下的循环问题:[按引擎分类的已知问题,LM Studio 与 mlx-engine](#lm-studio-与-mlx-engine)。

## 超过 200k 后变慢

- 症状:超过 200k token 后解码变慢。
- 原因:1.8.1 上的 [incoai/splash#1225](https://github.com/incoai/splash/issues/1225);12/15 在 1.8.2 上的重新测试发现已修复([状态](#已知问题与状态))。
- 解决方法:执行 `brew update && brew upgrade splash` 升级。
- 在内存较小的 Mac 上,Splash 的[服务器文档](https://github.com/incoai/splash/blob/main/docs/server.md)提到,内存压力下 KV 会溢出到 SSD,这也会在长上下文时拖慢解码速度。

## 工具调用失败

- 模型在工具调用后不结束当前轮次:[QwenLM/Qwen4#16](https://github.com/QwenLM/Qwen4/issues/16),未关闭。
- llama.cpp 给带多个参数的工具返回空参数。未关闭,存疑:[按引擎分类的已知问题,llama.cpp](#llamacppmetal)。
- Mac 上的 LM Studio:0.4.31 修复了 MLX 下 Qwen4 的工具调用问题([03,LM Studio](03-alternatives.md#lm-studio))。
- 包含 Ollama 在内的完整按引擎列表:[按引擎分类的已知问题](#按引擎分类的已知问题ollamalm-studiomlx-lmllamacpp)。

## 服务器无法启动

- `splash: command not found`:运行 `brew install incoai/tap/splash`,然后打开一个新终端。
- 需要 M3 或更新芯片,以及 macOS 26.4 或更新版本(`sw_vers -productVersion`)。在 M1 或 M2 上,请改用 llama.cpp([03,llama.cpp](03-alternatives.md#llamacpp))。
- 端口被占用:用 `PORT=8001 scripts/splash_start.sh` 在其他端口启动(默认是 8000)。

## 模型没有保持加载状态

- 症状:模型过一段时间就会卸载。
- 启动脚本已经传入了 `--idle-release off`,所以模型会保持加载状态。
- 如果你自己运行 `splash serve`,Splash 默认会在空闲 10 分钟后释放内存([服务器文档](https://github.com/incoai/splash/blob/main/docs/server.md))。加上 `--idle-release off` 可以保持加载。

## 回退到 1.7.7

- 来源视频使用的是 Splash 1.7.7。要运行它:
  - 从 [1.7.7 发布页](https://github.com/incoai/splash/releases/tag/1.7.7)(12/5)下载 `Splash-1.7.7.dmg`(应用程序)或 `splash-1.7.7-arm64-macos26.tar.gz`(CLI 压缩包),并用 `SHA256SUMS` 核对。
  - 如果用 CLI 压缩包:把解压出的 `splash` 可执行文件复制到 `/opt/homebrew/bin/splash`,替换 Homebrew 安装的那个,这样 `scripts/splash_start.sh` 运行的就是它。用 `splash --version` 检查。
  - 如果 1.7.7 是通过 Homebrew 安装的,用 `brew pin splash` 阻止升级。
- Sparkle(该应用的更新器)会在第二次启动时询问是否自动检查更新;选择否。目前没有记录可单独切换此选项的设置([Splash docs/package.md](https://github.com/incoai/splash/blob/main/docs/package.md))。

---

- **上一篇:** [03. 其他引擎](03-alternatives.md)
- **下一篇:** [05. 选什么 Mac](05-hardware.md)
