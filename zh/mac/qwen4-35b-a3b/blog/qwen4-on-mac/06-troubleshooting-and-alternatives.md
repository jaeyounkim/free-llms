# 第 6 部分:故障排除与替代方案

写给遇到问题、或无法使用 Splash 的新用户:常见症状以及对应修复方法所在的位置、面向较旧 Mac 的 llama.cpp 路线、其他引擎,以及如何卸载。

- **Checked:** 12/17.

## 如何使用这一部分

在下面找到你的症状。每一条都有简短说明,并链接到 [04. 故障排查](../../docs/04-troubleshooting.md)中的修复方法,命令和每个已知问题的最新状态都以该文档为准([04,已知问题与状态](../../docs/04-troubleshooting.md#已知问题与状态))。一次只改动一项,并在尝试另一种修复方法前先回到档位默认值。

## 韩文或其他答案中出现汉字

Qwen4 的分词器中,汉字 token 的数量大约是韩文 token 的八倍,因此采样可能会偏向汉字。修复方法从最轻量的开始,先是把 `presence_penalty` 保持为 0 并加一条只有一行的系统消息,最后是来源视频测量过的 LoRA:它以速度和智能体得分上的小幅下降为代价,去除了汉字([06,韩文回答中的汉字](../../docs/06-references.md#韩文回答中的汉字1010))。具体步骤见 [04,回答中出现汉字](../../docs/04-troubleshooting.md#回答中出现汉字)。如果你主要用英文工作,可以跳过这一步。

## 内存压力与非常慢的回答

如果活动监视器变成黄色或红色,或者一次回答要花几分钟,说明 Mac 内存不足。关闭不需要的程序,用更低的 `MAX_MEMORY` 重启 Splash([04,内存压力](../../docs/04-troubleshooting.md#内存压力))。

## 磁盘被占满

Splash 需要约 37GB 的模型文件,外加最多 32GiB 用于 SSD 上的 KV 缓存。这就是为什么 preflight 脚本在每个档位都检查约 70GB 的空闲空间(这是本仓库的估算)。你可以缩小或关闭 SSD 缓存,代价是在小内存 Mac 上牺牲长上下文([04,磁盘空间不足](../../docs/04-troubleshooting.md#磁盘空间不足))。

## 长时间智能体会话中的循环

首先确认你从未添加过 `--kv-format nvfp4`;在 Qwen4 上它会导致循环,而且这个 issue 仍未解决。然后把推理强度保持在 `low`,并让智能体更早地进行摘要。循环问题在多个量化版本上都有报告,所以换一个更小的文件并不是修复方法([04,循环](../../docs/04-troubleshooting.md#循环))。

## 超过 200k token 后变慢

Splash 1.8.1 在超过 200k token 后解码速度减半;12/15 的一次在 1.8.2 上的重测发现这个问题已经修复。请先升级 Splash([04,超过 200k 后变慢](../../docs/04-troubleshooting.md#超过-200k-后变慢))。

## 工具调用失败

大多数报告背后是两个未解决的 issue:模型有时在工具调用后不会结束自己的回合,而 llama.cpp 可能对带有多个参数的工具发送空参数。通过 Splash 时,把工具标记为 `"strict": true` 可以让它的参数保持在 schema 范围内([04,工具调用失败](../../docs/04-troubleshooting.md#工具调用失败))。

## Splash 无法启动,或卸载了模型

- `splash: command not found`、不受支持的 Mac,或 8000 端口已被占用:[04,服务器无法启动](../../docs/04-troubleshooting.md#服务器无法启动)。要换另一个端口,用 `PORT=8001` 启动,并让客户端也指向那里。
- 模型过一段时间后被卸载:启动脚本已经让它保持加载;如果你自己运行 `splash serve`,参见 [04,模型没有保持加载状态](../../docs/04-troubleshooting.md#模型没有保持加载状态)。
- 你想要来源视频里用的那个确切的 Splash 1.7.7:[04,回退到 1.7.7](../../docs/04-troubleshooting.md#回退到-177)。

## 在 M1、M2 或更旧的 macOS 上使用 llama.cpp

Splash 需要 M3 或更新的芯片,以及 macOS 26.4 或更新版本。llama.cpp 可以在任何 Apple Silicon Mac 上运行,提供同一类兼容 OpenAI 的 API,并使用 Unsloth 的 GGUF 文件,配合模型内置的 MTP head 获得额外速度。安装、下载、服务器命令,以及每个参数的作用,都在 [03,llama.cpp](../../docs/03-alternatives.md#llamacpp) 中。

有两件事容易让人出错:

- **端口。** 当前 `llama-server` 默认使用 9931 端口,所以指南的命令会显式设置 `--port 8080`。
- **24GB 的 Mac** 使用更小的文件 `UD-IQ4_XS`,而不是 `UD-Q4_K_XL`。

Claude Code 可以直接与 llama.cpp 通信:[Mac 最佳实践,将 Claude Code 连接到本地服务器](../../docs/mac-best-practices.md#将-claude-code-连接到本地服务器)。

## 其他引擎

已经在用其他工具了?[03. 其他引擎](../../docs/03-alternatives.md)给出了每一个的模型名称、设置和公开速度数据:

- **MLX(mlx-lm):** 使用 Unsloth 的混合精度 4-bit 构建版本;不要用你自己做的普通 4-bit 转换来替代它([03,MLX](../../docs/03-alternatives.md#mlx))。
- **Ollama:** 一条命令,下载约 37GB,因此需要 48GB 或更多内存(估算)([03,Ollama](../../docs/03-alternatives.md#ollama))。
- **LM Studio:** 一个带内置服务器的桌面应用;使用 0.4.31(12/9)或更新版本。Bionic 是一个独立的应用,是 LM Studio 面向开放模型的智能体;要用它在 Splash 上运行 Qwen4,请使用 Bionic 1.2.6 或更新版本([03,LM Studio](../../docs/03-alternatives.md#lm-studio))。
- **oMLX:** 可以在 macOS 15 或更新版本上运行,并能把逐层嵌入表卸载到 SSD 上([03,oMLX](../../docs/03-alternatives.md#omlx))。
- **LiteRT-LM:** 面向 16GB 和 24GB Mac 的单文件构建版本([03,LiteRT-LM](../../docs/03-alternatives.md#litert-lm))。

不同 Mac 和设置下的速度对比:[03,速度一览](../../docs/03-alternatives.md#速度一览)。每个引擎的当前版本(Splash 1.8.2、Ollama v0.40.24、oMLX 0.8.6rc2、mlx-lm 0.32.2,llama.cpp v1.2.0,截至 12/17):[Mac 最佳实践,引擎版本](../../docs/mac-best-practices.md#引擎版本)。

## 卸载

移除所有内容只需要两条 Homebrew 命令,加上把几个文件夹移到废纸篓:Hugging Face 缓存中的模型和草稿模型、`~/Library` 中 Splash 自己的文件夹、启动器写入的智能体设置,以及本指南本身。完整清单见:[01,第 11 步:卸载](../../docs/01-setup-step-by-step.md#第-11-步卸载)。

## 怎么判断修复生效了

- Splash 到达 `Ready`,`scripts/smoke_test.sh` 以 `PASS` 结束。
- 在回答期间,Memory Pressure 保持绿色。
- 在 llama.cpp 上,`http://127.0.0.1:8080/v1/models` 返回一个模型 id。
- 你的客户端能正常回答,没有连接错误、循环或工具错误。

这就是本系列的终点。从现在起,[Qwen4 指南](../../README.md)就是你的参考资料。

---

- **上一篇:** [第 5 部分:调优与日常使用](05-tuning-and-daily-use.md)
- **下一篇:** 返回[博客目录](../README.md)
