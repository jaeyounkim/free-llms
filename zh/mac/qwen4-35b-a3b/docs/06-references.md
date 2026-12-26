# 06. 参考资料

面向想要查证据的读者:来源视频的数据和时间戳,以及本指南的全部出处。设置过程并不需要这一页。

- **Checked:** 12/17.

- 这里的每个数字都标注了来源:来源视频、具名的社区报告,或官方页面。
- 社区报告未经官方确认,也不是本指南复现的结果;本指南自己的测试见 [基准测试](../benchmarks/README.md)。
- 设置步骤见 [01. Mac 分步设置](01-setup-step-by-step.md);当前问题状态见 [04,已知问题与状态](04-troubleshooting.md#已知问题与状态)。

## 来源视频

- [32GB 맥 미니에 Qwen4 올리는 법 | 메모리가 모자라면 SSD를 씁니다](https://www.youtube.com/watch?v=JKGuj0O2bT8)（在 32GB Mac mini 上运行 Qwen4：内存不够就用 SSD）。
  - Drive Tech Odyssey,12/15,44 分钟,韩语。
  - 主讲人的 Mac:MacBook Pro,M5 Max,64GB。
- 相关思路:MiniMax 开源了 [MFlashKV](https://github.com/MiniMax-AI/MFlashKV)([博客](https://www.minimax.io/blog/mflashkv-open),12/7),把 KV 缓存放到 SSD 上、需要时再流式读回。Splash 在 Mac 上做的是同一件事,所以跑 4-bit Qwen4 不再需要 64GB 的 Mac。
- 下面的数字均为主讲人口述或展示(仅出现在幻灯片上的标注"画面展示"),并附时间戳。

### Splash 如何使用 SSD(3:56)

- Splash 为每个支持的模型构建专属引擎:按模型定制 GPU 内核和内存方案,几乎不需要手动调参。
- 对 Qwen4,长请求的 KV 缓存留在 SSD 上,内存里只放索引和当前正在读取的块。没有开关可切换,服务器会按请求实时检查剩余内存。
- **本指南使用的术语:** 逐层嵌入表(PLE)。模型卡称之为 n-gram embedding,Unsloth 称之为 Engram table,日志里的名字是 `per_layer_token_embd`。它可以留在 SSD 上。
- 主讲人 Mac 上的启动日志(`--max-memory 34G`,画面展示):
  - `SSD cache: up to 16.5 GiB of temporary files in /var/folders/...`
  - `Table per_layer_token_embd.weight streams from its file: 10986 MiB stay on the ...`(PLE 表留在 SSD 上)
  - `Routed experts load with their layers: memory holds their 19233 MiB`

### 引擎测评(5:00)

同配置的 M5 Max 64GB,oMLX 0.8.5 对比 Splash 1.7.7(日期 12/6,版本画面展示):

| 任务 | Splash 对比 oMLX |
|---|---|
| 聊天解码(画面展示) | 166 到 175 对比 149 到 157 tok/s |
| 写代码解码 | 270 到 278 对比 160 到 180 tok/s |
| 34.5k token 输入后的响应 | 238 到 286 对比 92 到 134 tok/s |
| 4 个智能体任务,总耗时 | 14.2 对比 23.2 分钟 |

两个引擎此后都发布了更新版本(版本号见 [mac-best-practices,引擎版本](mac-best-practices.md#引擎版本))。

### Splash 版本(6:48)

- 1.8.0(12/8):4-bit KV(`--kv-format nvfp4`,同样内存下多 71% 的 KV)和快 16.5% 的智能体解码([release notes](https://github.com/incoai/splash/releases/tag/1.8.0))。
- 幻灯片中同配置测试:4 个智能体任务在 1.8.0 上用时 13.1 分钟,在 1.7.7 上用时 10.5 分钟(与上文的 14.2 分钟不是同一次运行,两者不能比较)。Splash 1.8.x 尚未与 oMLX 直接对比测量;本仓库在 12/18/26 将 Splash 1.8.2 与 Ollama 和 llama.cpp 做了对比([自测](../../../docs/13-local-mac.md#我们自己的测试qwen4-35b-a3bm5-pro121826))。
- [#1127](https://github.com/incoai/splash/issues/1127):使用 NVFP4 KV 时,智能体轮次在 150k 到 426k 上下文之间会陷入循环。用 `--kv-format int8` 停止了。
- [#1225](https://github.com/incoai/splash/issues/1225):1.8.1 上超过 200k token 后解码速度减半。
- 视频发布之后:1.8.2(12/14)的发布说明称,准备一个解码批次的中位主机耗时降低了约 90%。另一位用户(CarloArpini)于 12/15 用 1.8.2 重新测试,写道:"从我们这边看,1.8.2 似乎已经完全修复了。"
- 今天应该跑什么版本:见 [04,已知问题与状态](04-troubleshooting.md#已知问题与状态)。

### 量化精度(8:12)

Unsloth 的测试,300 道数学/代码/知识题目,跑 4 次([Unsloth Qwen4 指南](https://unsloth.ai/docs/models/qwen4)):

| 量化(下载体积) | 准确率 |
|---|---|
| BF16 原始 | 95.3% |
| UD-Q8_K_XL(62.3GB) | 94.8% |
| UD-Q6_K(50.9GB) | 95.3% |
| UD-Q5_K_M(42.4GB) | 95.2% |
| UD-Q4_K_XL | 95.0% |
| UD-Q4_K_M(35.2GB),本指南使用 | 94.4% |
| UD-IQ2_XS | -1.6 个百分点 |
| UD-IQ2_XXS | -1.8 个百分点 |
| UD-IQ1_S | 89.6% |

- 下载体积包含 PLE 表:UD-Q4_K_M 为 11.5GB(IQ4_NL),UD-Q6_K 和 UD-Q8_K_XL 为 21.8GB(Q8_0)。UD-Q4_K_M 的主权重为 23.7GB。
- 智能体任务中的 2-bit:40 分钟编码智能体任务得分,BF16 为 43.1,UD-Q4_K_XL 为 33.7(不是本指南使用的 UD-Q4_K_M),UD-IQ2_M 为 6.6(画面展示;旁白说的是 43、34、6)。
- 普通的 MLX 4-bit 转换明显不如 Unsloth 的 4-bit(Unsloth 指南:标准 `mlx_lm.convert` 4-bit top-1 79.44% 对比 92.80%)。

### 韩文回答中的汉字(10:10)

- 分词器:汉字 token 55,328 个,对比谚文 token 6,807 个([tokenizer 文件](https://huggingface.co/Qwen/Qwen4-35B-A3B/tree/main/tokenizer-compat))。6,807 是韩文音节加字母的合计,只算音节则为 6,793。
- Multilingual-Fix LoRA([LPFchan/Qwen4-35B-A3B-Multilingual-Fix-LoRA](https://huggingface.co/LPFchan/Qwen4-35B-A3B-Multilingual-Fix-LoRA),rank 37,Global v3.2):只修改输出层,降低非检测语言文字系统 token 的权重。主讲人只在 GGUF 中加入了韩语部分。
- 11 个韩语问题:混有汉字的回答从 7 个降到 0 个,解码速度从 149 降到 144 tok/s,智能体得分从 7.22 降到 6.41。
- 可用的解决办法:[04,回答中出现汉字](04-troubleshooting.md#回答中出现汉字)。

### 主讲人的启动脚本(11:28)

画面展示:

```bash
exec /opt/homebrew/bin/splash serve \
  --model unsloth/Qwen4-35B-A3B-GGUF:UD-Q4_K_M \
  --model-dir "$F/model/Qwen4-35B-A3B-UD-Q4_K_M-00001-of-00002.gguf" \
  --draft-model "$F/draft" \
  --mmproj "$F/model/mmproj-BF16.gguf" \
  --offline \
  --port 1234 \
  --max-context 1M \
  --max-memory 34G \
  --default-reasoning-effort low \
  --max-concurrent-requests 1 \
  --no-webui \
  --idle-release off \
  --sampling-default temperature=1.0 \
  --sampling-default top_p=0.95 \
  --sampling-default top_k=20
```

- `--model-dir`、`--draft-model`、`--mmproj` 指向带有韩语修复的本地副本。`scripts/splash_start.sh` 则使用官方文件。本指南的参数说明见 [01. Mac 分步设置](01-setup-step-by-step.md)。
- 没有内存上限:759k token 的输入达到了 39.3GiB(画面展示)。幻灯片写一次响应用了 262 秒,但旁白说的是 26 秒。

### DFlash2 推测解码(13:15)

- 参数不到 0.4B 的草稿模型预测接下来的 7 个 token,主模型一次性验证。
- 开发者称输出与单独使用主模型一致,但主讲人发现了差异,Splash 开发者也承认了相关报告。
- 主讲人更早的测试(据旁白为 8 月,针对更早的 Qwen 模型):解码速度约为两倍,但智能体任务耗时没有改善,工具调用准确率从 27/30 降到 25/30(MTP:30/30)。
- 在韩语中,速度提升大约只有英语的一半。

### Hermes 设置(16:15)

- `context_length: 1000000`,`compression.threshold` 从 0.35 调高到 0.8(800k 时摘要)。
- 超过约 850k(这台 Mac 的内存内 KV 上限)的预填充会严重拖慢生成速度(16:39),所以在 800k 时就摘要。[28:43](https://www.youtube.com/watch?v=JKGuj0O2bT8&t=1723s) 的 KV 测试也显示出同样的约 850k 拐点。在 24GB 预算下,内存内 KV 上限约为 245k token。

### 32GB Mac mini(17:15)

- 验证运行:限制为 `--max-memory 28G` 的 64GB MacBook 处理了约 100 万 token 的输入(画面显示为 990k)。
- 24GB 预算下的内容,启动日志:`window 1048576, resident 245745 ... SSD room for active KV 32.0 GiB`;路由专家 15.0GiB(`7887 slots for 10240 experts`,77% 的专家),KV 2.5GiB,块与表缓存 0.7GiB,常驻权重加视觉与草稿模型共约 6GiB。
- M5 Max 在 33k token 时的成本:所有权重都在内存时为 176 到 207 tok/s,24GB 预算下为 96 到 108 tok/s。
- 32GB M6 Mac mini 的估算(主讲人根据 M6 带宽推算,并非实测):

| 配置 | 估算值 |
|---|---|
| 24GB 预算,只跑 Qwen4 | 60 到 75 tok/s |
| 22GB 预算,浏览器和应用同时运行 | 50 到 65 tok/s |
| 990k token 上下文,24GB 预算 | 33 到 43 tok/s |
| 33k token 预填充(画面展示) | 16 到 18 秒 |
| 990k token 预填充 | 14 到 16 分钟 |

- 在 24GB M5 上用 Splash 跑更小量化版本(视频幻灯片中的社区报告,主讲人未实测;% 为内存中主权重的占比):IQ2_M(74%)69 tok/s,Q3_K_XL(52%)52 tok/s,Q4_K_XL(41%)42 tok/s。
- 按内存容量的设置:[02,选择你的档位](02-tiers-32-48-64-128.md#选择你的档位)。

### 视频其余部分(21:43 到 43:59)

理论和行业背景,无设置步骤:稀疏注意力、Qwen4 放在 SSD 上的三组权重、MiniMax 的实现方式、内存价格、自动驾驶。

## 来源

### 主要来源

- 来源视频:见上方 [来源视频](#来源视频)。
- 模型卡:[Qwen/Qwen4-35B-A3B](https://huggingface.co/Qwen/Qwen4-35B-A3B)。
- GGUF 文件:[unsloth/Qwen4-35B-A3B-GGUF](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF)。
- Unsloth 指南:[unsloth.ai/docs/models/qwen4](https://unsloth.ai/docs/models/qwen4)。
- MLX 构建:[unsloth/Qwen4-35B-A3B-MLX-4bit](https://huggingface.co/unsloth/Qwen4-35B-A3B-MLX-4bit)。
- Splash 引擎:[incoai/splash](https://github.com/incoai/splash),[releases](https://github.com/incoai/splash/releases),[Homebrew tap](https://github.com/incoai/homebrew-tap),[服务器文档](https://github.com/incoai/splash/blob/main/docs/server.md),[API 文档](https://github.com/incoai/splash/blob/main/docs/api.md),[软件包文档](https://github.com/incoai/splash/blob/main/docs/package.md),[性能](https://github.com/incoai/splash/blob/main/docs/performance.md)(12/12),[PR #951](https://github.com/incoai/splash/pull/951)(spill 出去的 KV 速度优化,1.7.6)。
- Unsloth MTP 说明:[MTP/README.md](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF/blob/main/MTP/README.md)(12/9)。
- DFlash2 草稿模型:[incoai/Qwen4-35B-A3B-DFlash2](https://huggingface.co/incoai/Qwen4-35B-A3B-DFlash2);较早的安装用的是 [RadixArk/Qwen4-35B-A3B-Dflash2](https://huggingface.co/RadixArk/Qwen4-35B-A3B-Dflash2)。
- llama.cpp:[releases](https://github.com/ggml-org/llama.cpp/releases)(同时存在滚动的 `bNNNNN` 构建标签和 `v1.x.y` 正式版本),[tools/server/README.md](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)。GPU wired limit:[mlx-lm README](https://github.com/ml-explore/mlx-lm)。
- Apple 技术规格:[M4 Pro,273GB/s](https://support.apple.com/en-us/121553),[M5 Pro/Max,307GB/s Pro](https://support.apple.com/en-us/126318)。
- Ollama:[v0.40.21 release notes](https://github.com/ollama/ollama/releases/tag/v0.40.21)(加入 Qwen4),[v0.40.23](https://github.com/ollama/ollama/releases/tag/v0.40.23)(12/14,Apple silicon 上 Qwen4 更快),[qwen4 tag,37GB](https://ollama.com/library/qwen4/tags),[eppser/qwen4-mac-bench](https://github.com/eppser/qwen4-mac-bench)。
- oMLX:[releases](https://github.com/jundot/omlx/releases)(v0.8.6rc2,12/13)。
- Splash 相关议题:[#1127](https://github.com/incoai/splash/issues/1127),[#1225](https://github.com/incoai/splash/issues/1225),[#1264](https://github.com/incoai/splash/issues/1264)(M3 Max 上 oQh 对比 oQe,12/16),[#1142](https://github.com/incoai/splash/issues/1142)(M5 Pro 48GB 测评,12/9)。
- Inco 博客:[Splash](https://inco.ai/blog/splash/),[DFlash2](https://inco.ai/blog/dflash2/)。
- LM Studio:[changelog](https://lmstudio.ai/changelog/lmstudio)(0.4.31,12/9)。Bionic,LM Studio 面向开放模型的独立智能体应用:[1.2.5](https://lmstudio.ai/changelog/bionic-v1.2.5) 和 [1.2.6](https://lmstudio.ai/changelog/bionic-v1.2.6) changelog(macOS 上通过 Splash 跑 Qwen4)。
- 韩语修复 LoRA:[LPFchan/Qwen4-35B-A3B-Multilingual-Fix-LoRA](https://huggingface.co/LPFchan/Qwen4-35B-A3B-Multilingual-Fix-LoRA)。
- MiniMax MFlashKV:[MiniMax-AI/MFlashKV](https://github.com/MiniMax-AI/MFlashKV),[博客](https://www.minimax.io/blog/mflashkv-open)。

### 议题与讨论

- [QwenLM/Qwen4#16](https://github.com/QwenLM/Qwen4/issues/16):模型有时在工具调用后不结束当前轮次。
- [ggml-org/llama.cpp#34529](https://github.com/ggml-org/llama.cpp/issues/34529):带多个参数的工具收到空参数(未关闭;一位维护者在官方检查点上无法复现,12/13)。
- [unsloth GGUF discussion #32](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF/discussions/32):循环问题。
- [mlx-community 4-bit discussion #1](https://huggingface.co/mlx-community/Qwen4-35B-A3B-4bit/discussions/1):在 64GB Mac 上用 MLX 跑 Qwen4-35B-A3B(内存映射的 PLE 表、Q8 KV、DFlash2)。
- [unsloth GGUF discussion #30](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF/discussions/30):在 24GB M5 上日常使用 `UD-IQ2_M`(12/5)。
- [jaymunsh/qwen4-35b-a3b-ko-langfix](https://github.com/jaymunsh/qwen4-35b-a3b-ko-langfix):韩语专用变体。

### 社区文章(速度数字标注为"社区")

- [llmcheck.net: Mac 上的 Qwen4 35B-A3B,Ollama 对比 oMLX 对比 LM Studio](https://llmcheck.net/blog/qwen4-35b-a3b-mac-ollama-omlx-lm-studio/)
- [smartscope.blog: 32GB Mac 上的 Qwen4 35B-A3B](https://smartscope.blog/en/blog/qwen4-35b-a3b-runs-locally-32gb-mac-benchmarks-2026/)
- [anthonyguimard.fr: 16GB Mac mini 上的 Qwen4](https://anthonyguimard.fr/en/blog/qwen4-mac-mini-16-go/)
- [Hugging Face 社区文章:16GB 和 24GB 笔记本上的 Qwen4-35B-A3B(LiteRT-LM)](https://huggingface.co/blog/litert-community/qwen4-16gb-24gb-litertlm)(12/15)
- [astropad.com:在 Mac mini 上设置 Qwen 4](https://astropad.com/blog/how-to-setup-qwen-4-on-your-mac-mini/)
- [omidsaffari.com:本地运行 Qwen4 35B-A3B](https://omidsaffari.com/blog/run-qwen4-35b-a3b-locally)
- [digitalapplied.com:Qwen4 35B-A3B 的本地硬件](https://www.digitalapplied.com/blog/qwen4-35b-a3b-open-weights-local-hardware)
- [dev.to:Ollama 默认设置卡住了我的 24GB Mac](https://dev.to/vladimir_beskorovainyi/run-qwen-4-locally-ollama-defaults-froze-my-24-gb-mac-llamacpp-ran-it-at-5-tokens-a-second-2gk4)
- [dev.to:M4 Max 64GB 上的 Qwen4-35B-A3B,65 到 72 tok/s](https://dev.to/aiexplore369zoho/qwen4-35b-a3b-on-a-mac-a-35-gb-local-llm-that-keeps-24-gb-in-ram-and-runs-at-65-to-72-tokens-a-40j6)
- [ai-on-mac.com:Mac 上的 Qwen4-35B-A3B](https://ai-on-mac.com/articles/qwen4-35b-a3b-mac-en/)
- [mindstudio.ai:DFlash2 推测解码](https://www.mindstudio.ai/blog/qwen4-35b-dflash2-speculative-decoding)
- [oMLX Splash 说明](https://github.com/jundot/omlx/blob/main/docs/Splash.md)
- [wccftech:低功耗模式下的 M5 Pro,约 5W 时 58.9 tok/s](https://wccftech.com/apple-silicon-low-power-mode-m5-pro-draws-5w-qwen4-35b-a3b-60-toks/)(12/9)
- [libre-software.net:Mac Studio M5 Ultra 上的 Qwen4-35B-A3B,Splash 378 tok/s,llama.cpp 162 tok/s](https://libre-software.net/ai/qwen4-35b-a3b-mac-studio-m5-ultra/)(12/17 更新)

### 其他视频(12/17 确认;数字为社区数据,本仓库未复现)

| 视频 | 展示内容 |
|---|---|
| [Mind The Prompt:24GB Mac mini 上 51 tok/s](https://www.youtube.com/watch?v=W0iki1ipepQ)(12/7) | 24GB M5 Pro Mac mini,llama.cpp:未调优时 42 到 51 tok/s。llama.cpp 构建 b13005(12/5)或更新推荐使用 `UD-IQ4_XS`。在 64GB M1 Max 的 LM Studio 上,41 层里加载 30 层到 GPU 时为 26 tok/s,全部加载时为 45 到 50 |
| [GoVenture:在 16GB Mac 上测试](https://www.youtube.com/watch?v=DlulMSbSIwk)(12/6) | 16GB M1 Pro,llama.cpp,`UD-IQ2_XXS`,PLE 表放在 SSD:llama-bench 预填充 181 tok/s,解码 19.4 tok/s;实际聊天为 8 到 19 tok/s |
| [The 10x Stack:16GB Mac mini 上](https://www.youtube.com/watch?v=SPcXALaeOx0)(12/6) | 16GB M4 Mac mini,`UD-IQ2_XXS`:空白聊天下 32 tok/s。速度取决于模型的哪一部分在等待 SSD |
| [The 10x Stack:该不该买 32GB Mac mini?](https://www.youtube.com/watch?v=XR2gV-EE9HQ)(12/16) | 约 400 次社区 oMLX 运行:48GB M5 Pro 约 86 tok/s,24GB M5 Pro 在把专家卸载到 SSD 时约 22 |
| [WitWireAI:它在我的 MacBook 上构建的 7 个项目](https://www.youtube.com/watch?v=lu31HMSLjuA)(12/5) | M4 Max 128GB,llama.cpp,Q4_K_M:四个智能体合计 127 tok/s;341,216 token 输入用 8 分 12 秒读完(按耗时计算约为 694 tok/s,视频描述写的是 713) |
| [LLM Research Studio:MLX 161 tok/s,但 GGUF 读得更快](https://www.youtube.com/watch?v=XMam-Kfm7oE)(12/6) | M5 Pro 64GB,Splash 1.7.7,两者都用 DFlash2:MLX 4-bit 解码 161,对比 `UD-Q4_K_M` 141 tok/s;42K token 输入,MLX 用时 18.6 秒,GGUF 用时 17.4 秒 |
| [ふじもったチャンネル:M6 Mac mini 上 63.4 tok/s](https://www.youtube.com/watch?v=65FhiYGvZjE)(12/6,日语) | M6 Mac mini,`UD-IQ4_XS`:Splash 63.4 tok/s,对比 llama.cpp 约 40 |
| [GeekLab AI:PLE 节省 12GB,M2 Ultra 上 122 tok/s](https://www.youtube.com/watch?v=3Vi6NfyW3bo)(12/5) | 2023 年款 M2 Ultra 64GB,oMLX 0.8.5,`oQ4e-mtp`,开启 MTP:4K 上下文时峰值 122.73 tok/s;1,293 tok/s 的预填充是四个并发请求的合计 |
| [Execute Automation:用 oQh 跑出 150+ TPS](https://www.youtube.com/watch?v=dgDn8PBwS1Q)(12/15) | M6 Mac mini,Splash,[Jundot/Qwen4-35B-A3B-oQ3h-mtp](https://huggingface.co/Jundot/Qwen4-35B-A3B-oQ3h-mtp) |
| [Vivek Shetye:Qwen4 让本地 AI 变快了](https://www.youtube.com/watch?v=KWHGsHnEoj8)(12/15) | MacBook Pro M5 Max 48GB,oMLX 0.8.6 RC1 或更新,引擎为 Splash,DFlash2 草稿模型,MLX 4-bit:单条简短"hello"提示下解码 120 tok/s(视频描述称为 122 tok/s) |
| [Asian Dad Energy:16GB Mac mini](https://www.youtube.com/watch?v=aK1Mi2gYZYc)(12/15) | 16GB Mac mini(芯片未注明),llama.cpp 限制为 14GB,Unsloth 的 2-bit 构建,上下文最多约 100K |

- 确认后排除的内容:有一条视频的数字其实是 Qwen3 4B 的,不是 Qwen4 的;有一条视频描述里的速度与旁白不一致;还有一条视频无法从描述或字幕中确认速度数字。
- 关于模型大小:模型卡写明 35B 参数(含 3B 激活)加上 20B 的 n-gram embedding 和 2B 的 MTP,所以把它称为"57B"的视频,是把这些数字全部加在了一起。

---

- **上一篇:** [基准测试:Qwen4-35B-A3B](../benchmarks/README.md)
- **下一篇:** 回到 [在 Mac 上运行 Qwen4-35B-A3B（24GB 到 128GB）](../README.md)
