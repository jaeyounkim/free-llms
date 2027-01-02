# 03. 其他引擎

面向无法运行 Splash 或更喜欢其他引擎的读者:llama.cpp、MLX、Ollama、LM Studio、oMLX 和 LiteRT-LM 的命令、设置和实测速度。

- **Checked:** 12/17.

## 何时离开 Splash

- **M1 或 M2 芯片,或 macOS 低于 26.4:** Splash 需要 M3 或更新的芯片,以及 macOS 26.4 或更新版本([Splash README](https://github.com/incoai/splash))。请使用可在任意 Apple Silicon Mac 上运行的 [llama.cpp](#llamacpp),或在 macOS 15 及以上使用 [oMLX](#omlx)。
- **16GB Mac:** 低于 Splash 推荐的 24GB([02,选择你的档位](02-tiers-32-48-64-128.md#选择你的档位))。可以试试 [LiteRT-LM](#litert-lm)。
- **已经在用其他工具:** 下面每一节都给出了模型名称、设置和公开的速度数据。当前引擎版本见 [Mac 最佳实践,引擎版本](mac-best-practices.md#引擎版本)。

## 速度一览

这些解码速度来自不同的 Mac、引擎版本和设置,因此不能一一对比。Splash 自身的数据见 [06,引擎测评](06-references.md#引擎测评500) 和 [05,一眼看懂该选哪台](05-hardware.md#一眼选型)。

| 引擎 | 解码速度(标注、来源) |
|---|---|
| llama.cpp | 91.2 tok/s,使用 MTP 时为 118.5(代码提示词),M5 Max 128GB(官方,[Unsloth](https://unsloth.ai/docs/models/qwen4)) |
| MLX(mlx-lm) | 69 到 75 tok/s,M5 Max 128GB(官方,[Unsloth](https://unsloth.ai/docs/models/qwen4)) |
| Ollama 0.40.21 | 约 90 tok/s,M5 Max 64GB(社区,[eppser/qwen4-mac-bench](https://github.com/eppser/qwen4-mac-bench)) |
| LM Studio | 98.5 tok/s,M5 Max,内存未注明(社区,[ai-on-mac.com](https://ai-on-mac.com/articles/qwen4-35b-a3b-mac-en/)) |
| oMLX 0.8.5 | 127 到 178 tok/s,40 核 M5 Max,内存未注明(社区,[llmcheck.net](https://llmcheck.net/blog/qwen4-35b-a3b-mac-ollama-omlx-lm-studio/)) |
| LiteRT-LM | 43.7 tok/s(16GB M6 Mac mini)到 60.3 tok/s(M5 Max,不设内存上限)(社区,[LiteRT-LM](#litert-lm)) |

## llama.cpp

可在任意 Apple Silicon Mac 和 macOS 版本上运行。除非另有标注,来源均为 [Unsloth Qwen4 指南](https://unsloth.ai/docs/models/qwen4#run-qwen4-in-llama-cpp)。

### 安装

- 使用 Metal 构建 llama.cpp([构建文档](https://github.com/ggml-org/llama.cpp/blob/master/docs/build.md)),或执行 `brew install llama.cpp`([Homebrew formula](https://formulae.brew.sh/formula/llama.cpp))。
- 使用包含 Qwen4 支持的构建版本:[PR #33626](https://github.com/ggml-org/llama.cpp/pull/33626)(12/3 合并)或更新版本。

### 下载

- 根据你的 Mac 选择量化版本：
  - 24GB 用 `UD-IQ4_XS`,32GB 及以上用 `UD-Q4_K_XL`(Unsloth)。
  - 128GB 用 `UD-Q6_K` 或 `UD-Q8_K_XL`(本指南的推荐,非 Unsloth 推荐)。
- 下面的命令以 `UD-Q4_K_XL` 为例。24GB 的 Mac 请替换为 `UD-IQ4_XS`(文件夹名和文件名都要替换)。

```bash
brew install python
"$(brew --prefix)/bin/python3" -m venv ~/hf-venv
~/hf-venv/bin/pip install -U huggingface_hub
~/hf-venv/bin/hf download unsloth/Qwen4-35B-A3B-GGUF \
  --include "UD-Q4_K_XL/*" --include "mmproj-BF16.gguf" \
  --local-dir unsloth/Qwen4-35B-A3B-GGUF
```

### 运行服务器

```bash
llama-server \
  --model unsloth/Qwen4-35B-A3B-GGUF/UD-Q4_K_XL/Qwen4-35B-A3B-UD-Q4_K_XL-00001-of-00002.gguf \
  --mmproj unsloth/Qwen4-35B-A3B-GGUF/mmproj-BF16.gguf \
  --load-mode mmap --lazy-mode on \
  -ot per_layer_token_embd=CPU \
  --temp 1.0 --top-p 0.95 --top-k 20 --min-p 0.0 \
  --spec-type draft-mtp --spec-draft-n-max 2 \
  --ctx-size 65536 \
  --jinja --port 8080
```

- 各参数的作用:
  - `-ot per_layer_token_embd=CPU` 让 Unsloth 称为 Engram 表的逐层嵌入(PLE)表留在 GPU 内存之外。
  - `--spec-type draft-mtp --spec-draft-n-max 2` 启用内置的 MTP 头,每个 Unsloth GGUF 都包含它。
  - `--jinja` 使用模型自带的聊天模板,工具调用需要它。当前版本的 llama-server 默认就会启用它([server README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)),所以这个参数无害。
  - 显式设置 `--port 8080` 是有意为之:llama-server 自身的默认端口是 9931([server README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md))。
- MTP 速度:
  - Unsloth,M5 Max 128GB(官方):不使用 MTP 为 91.2 tok/s,n-max 1(代码提示词)时为 118.5,n-max 3 时为 118.8。
- Claude Code 可以直接与 llama-server 通信:见 [Mac 最佳实践,搭配本地服务器使用 Claude Code](mac-best-practices.md#将-claude-code-连接到本地服务器)。
- 对于 1-bit 和 2-bit 量化(UD-IQ1_S、UD-IQ1_M、UD-IQ2_XXS),Unsloth 建议使用 `--min-p 0.01 --presence-penalty 1.5`。

### 上下文大小(`--ctx-size`)

- 起始值(本指南的估计值,非官方发布数据):
  - 24GB 和 32GB 的 Mac 上用 `--ctx-size 65536`。
  - 48GB 及以上用 `--ctx-size 131072`。
- 只在活动监视器的内存压力保持绿色时才调高该值。
- 把你的智能体的上下文长度设为同一个值。

### 内存

- PLE(Engram)表的不同大小,如果你想要更小或更高精度的版本:BF16 40.96GB,Q8_0 21.76GB,Q5_1 15.36GB,IQ4_NL 11.52GB([Unsloth](https://unsloth.ai/docs/models/qwen4#switching-the-engram-in-unsloth))。
- Unsloth 的内存指南(RAM 加 VRAM,或统一内存):

| 量化等级 | 所需内存 |
|---|---|
| 1-bit | 10 到 11GB |
| 2-bit | 12 到 16GB |
| 3-bit | 17 到 19GB |
| 4-bit | 21 到 25GB |
| 5-bit | 26 到 28GB |
| 6-bit | 29 到 31GB |
| 8-bit | 40.5GB(PLE 表放在 SSD 上) |

- 以上是 PLE 表留在 SSD 上时的 Unsloth GGUF 大小;完整下载体积更大(UD-Q6_K 50.9GB,UD-Q8_K_XL 62.3GB)([Unsloth](https://unsloth.ai/docs/models/qwen4))。
- 在 64GB 和 128GB 的 Mac 上,可以为 llama.cpp 和 MLX 提高 GPU wired 内存上限:见 [Mac 最佳实践,内存与 wired 限制](mac-best-practices.md#内存与-wired-限制)。

## MLX

Apple 的 mlx-lm 搭配 Unsloth 的 MLX 构建版本。来源:[Unsloth Qwen4 指南,MLX 部分](https://unsloth.ai/docs/models/qwen4#mlx-run-on-mac)。

- 使用 Unsloth 的混合精度构建版本:[unsloth/Qwen4-35B-A3B-MLX-4bit](https://huggingface.co/unsloth/Qwen4-35B-A3B-MLX-4bit)(34.0GB)。
- 加载前需要打上 Unsloth 的补丁:
  - `from mlx_qwen4_moe import patch_qwen4_moe; patch_qwen4_moe()`。
  - 根据[模型卡](https://huggingface.co/unsloth/Qwen4-35B-A3B-MLX-4bit),把 Unsloth 仓库 `studio/backend/core/inference/` 目录下的 `mlx_qwen4_moe.py` 放在你的脚本旁边。
- 速度,Unsloth,M5 Max 128GB(官方):
  - 512 token 提示词:解码 75 tok/s,prefill 2,711 tok/s,峰值内存 35.0GB。
  - 4,096 token 提示词:解码 69 tok/s,prefill 3,977 tok/s,峰值内存 36.2GB。
- **不要**自己用普通的 `mlx_lm.convert -q` 做 4-bit 转换:其 KL 散度为 0.3356,而 Unsloth 构建版本只有 0.0432,质量差得多([模型卡](https://huggingface.co/unsloth/Qwen4-35B-A3B-MLX-4bit))。
- 最适合:有充裕余量的 64GB 和 128GB Mac。模型卡提到 Unsloth Desktop 可以把 PLE 表卸载到 SSD,因此 4-bit 版本在 24GB 上也能运行。
- 主线 mlx-lm(PyPI 发行版)目前还不能自行支持 Qwen4。上面的 Unsloth 补丁就是本指南的解决办法。问题详情见 [04,mlx-lm](04-troubleshooting.md#mlx-lm)。

## Ollama

- Qwen4 支持始于 Ollama [v0.40.21](https://github.com/ollama/ollama/releases/tag/v0.40.21)(官方发布说明)。
- 运行:`ollama run qwen4:35b-a3b`。这是一个 37GB 的下载([ollama.com/library/qwen4/tags](https://ollama.com/library/qwen4/tags)),所以请使用 48GB 或更大内存的 Mac(本指南的估算)。
- 速度:在 M5 Max 64GB 上约 90 tok/s,基于 Ollama 0.40.21 测得(社区,[eppser/qwen4-mac-bench](https://github.com/eppser/qwen4-mac-bench))。
  - 更新版本:[v0.40.23](https://github.com/ollama/ollama/releases/tag/v0.40.23)(12/14)新增了"在 Apple silicon 上更快的 Qwen4"(官方发布说明),所以 0.40.21 的数字现在可能偏低。本仓库在 M5 Pro 64GB 上用 Ollama 0.40.23 测得 150 tok/s([自测,12/18/26](../../../docs/13-local-mac.md#我们自己的测试qwen4-35b-a3bm5-pro121826))。测量前请先更新;v0.40.24(12/17/26)修复了带草稿模型加载 Qwen4 时的崩溃([发布说明](https://github.com/ollama/ollama/releases/tag/v0.40.24))。
- 需要注意:有用户反馈 Ollama 的默认设置曾让一台 24GB Mac 卡死(社区,[dev.to](https://dev.to/vladimir_beskorovainyi/run-qwen-4-locally-ollama-defaults-froze-my-24-gb-mac-llamacpp-ran-it-at-5-tokens-a-second-2gk4))。

## LM Studio

- LM Studio 是一款带有兼容 OpenAI 服务器的桌面应用。Bionic 是一个独立应用,是 LM Studio 面向开放模型的智能体([lmstudio.ai/bionic](https://lmstudio.ai/bionic))。
- 模型:`qwen/qwen4-35b-a3b`,最低需要 22GB([llmcheck.net](https://llmcheck.net/blog/qwen4-35b-a3b-mac-ollama-omlx-lm-studio/))。
- 请使用 LM Studio 0.4.31(12/9)或更新版本([changelog](https://lmstudio.ai/changelog/lmstudio)):
  - 改进了 Qwen4 35B-A3B 的默认 GPU 卸载。
  - 在 Mac 上修复了 MLX 下 Qwen4 的工具调用问题。
- 速度:在 M5 Max 上为 98.5 tok/s,内存未注明(社区,[ai-on-mac.com](https://ai-on-mac.com/articles/qwen4-35b-a3b-mac-en/),12/5)。
- Bionic 可以在 Splash 上运行 Qwen4。请使用 Bionic 1.2.6 或更新版本:
  - 1.2.5(12/5)新增了在 macOS 上为 Splash 选择 Qwen4-35B-A3B GGUF 和 MLX 模型,并将 Qwen4 35B-A3B GGUF 模型的 "Keep model in memory" 默认关闭([changelog](https://lmstudio.ai/changelog/bionic-v1.2.5))。
  - 1.2.6(12/9)修复了部分 Qwen4 GGUF 模型在 macOS 上无法用 Splash 加载的问题,并让其 Qwen4 内存检查更准确([changelog](https://lmstudio.ai/changelog/bionic-v1.2.6))。
- 把 Claude Code 连接到 LM Studio:[Mac 最佳实践,搭配本地服务器使用 Claude Code](mac-best-practices.md#将-claude-code-连接到本地服务器)。

## oMLX

- 需要 macOS 15 或更新版本([oMLX README](https://github.com/jundot/omlx))。
- 速度:在 40 核 M5 Max 上为 127 到 178 tok/s,内存未注明,基于 oMLX 0.8.5 测得(社区,[llmcheck.net](https://llmcheck.net/blog/qwen4-35b-a3b-mac-ollama-omlx-lm-studio/)收集的五个会话)。存在更新的 oMLX 构建版本([releases](https://github.com/jundot/omlx/releases)),但未被纳入此次测试。
- 可以把 PLE 表卸载到 SSD;此时驻留权重约为 22GB([llmcheck.net](https://llmcheck.net/blog/qwen4-35b-a3b-mac-ollama-omlx-lm-studio/))。
- 同一台 Mac 上 Splash 对比 oMLX:来源视频在同一台 Mac 上测量了 oMLX 0.8.5 对比 Splash 1.7.7([06,引擎测评](06-references.md#引擎测评500))。
- 更多社区数据(YouTube):
  - 2023 款 M2 Ultra 64GB,oMLX 0.8.5,使用 MTP 的 `oQ4e-mtp` 量化版本:4K 上下文下峰值达到 122.73 tok/s([GeekLab AI](https://www.youtube.com/watch?v=3Vi6NfyW3bo),12/5)。
  - 约 400 次社区 oMLX 运行,专家层卸载到 SSD:一台 48GB 的 M5 Pro 约 86 tok/s,一台 24GB 的约 22([The 10x Stack](https://www.youtube.com/watch?v=XR2gV-EE9HQ),12/16)。
- M3 上 oQh 与 oQe 构建版本对比:
  - 128GB M3 Max,Splash 1.8.2,相同的 DFlash2 草稿模型:`oQ4h-mtp` 解码为 101.5 tok/s,`oQ4e-mtp` 为 154.7(社区报告 [incoai/splash#1264](https://github.com/incoai/splash/issues/1264),12/16,仍未关闭,维护者尚未回复)。
  - 只测量了 M3 Max。在 M3 Mac 上,请在选择 oQh 版本前先对比两者。

## LiteRT-LM

- Hugging Face 上的一篇社区文章(12/15,`litert-community` 组织)在 [litert-community/Qwen4-35B-A3B](https://huggingface.co/litert-community/Qwen4-35B-A3B) 发布了单文件 LiteRT-LM 构建版本,面向 16GB 和 24GB 的 Mac([文章](https://huggingface.co/blog/litert-community/qwen4-16gb-24gb-litertlm)):
  - 面向 24GB Mac 的 Q3 "Balanced"(约 3.4-bit)。
  - 面向 16GB Mac 的 Q2 "Compact"(约 2.4-bit)。
  - 两者都支持完整上下文。
- 在 16GB Mac 上安装并运行(24GB Mac 请改用 `qwen4-35b-a3b-q3.litertlm`)。该软件包是 nightly 版本:

```bash
brew install uv
uv tool install --upgrade litert-lm-nightly
export PATH="$(uv tool dir --bin):$PATH"
litert-lm run --from-huggingface-repo=litert-community/Qwen4-35B-A3B \
  qwen4-35b-a3b-q2.litertlm --backend=gpu --vision-backend=gpu
```

- 文章作者测得的速度(社区;prefill / 解码 tok/s):

| 配置 | 速度 |
|---|---|
| M5 Max 上的 Q3 | 4K 时 3,435 / 60.3(无内存上限);256K 时 2,111 / 54.4(24GB 内存上限) |
| 16GB M6 Mac mini 上的 Q2 | 4K 时 1,271 / 49.9;128K 时 875 / 43.7 |

- 质量(作者数据):Q3 在 HumanEval 上得分 92.1%,高于作者的 Q4 版本(88.4%),且少用 16% 的 GPU 内存。

---

- **上一篇:** [02. 按 Mac 内存大小划分的设置（24 到 128GB）](02-tiers-32-48-64-128.md)
- **下一篇:** [04. 故障排查](04-troubleshooting.md)
