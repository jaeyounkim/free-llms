# 05. 选什么 Mac

面向为 Qwen4-35B-A3B 选择 Mac 的读者:按 Mac 芯片和内存大小整理的公开速度数据,共三张图表。

- **Checked:** 12/17.

- **只做粗略比较。** 各来源的引擎、量化、草稿模型和提示词都不同;每个数字都注明了来源和标签(官方、社区、本指南、估算;来源视频和 Unsloth 的数字标为社区(来源视频)、官方(Unsloth))。
- 你已有的 Mac 的设置:[02,选择你的档位](02-tiers-32-48-64-128.md#选择你的档位)。
- 本指南自己的测量和原始文件:[基准测试](../benchmarks/README.md)。

## 一眼选型

| 目标 | Mac |
|---|---|
| 本模型实测最快 | 搭载 M5 Ultra 的 Mac Studio(社区,378 tok/s,[图 1](#1-解码速度)),其次是搭载 M5 Max 的 Mac,64GB 或以上 |
| 不用 Max 芯片也很快 | 搭载 M5 Pro 的 Mac,48GB 或 64GB |
| 能运行 Splash 的最低配置 | M3 或更新芯片,macOS 26.4 或更新,24GB 的 Mac(较慢:模型从 SSD 流式加载)([Splash README](https://github.com/incoai/splash)) |
| 用 Splash 时要避开 | M1 和 M2 Mac:Splash 需要 M3 或更新 |

- **内存:** 128GB 的 Mac 能放下 64GB Mac 放不下的模型。
- **为什么 Splash 在这里很重要:** Splash 只能在 Mac 上运行。Mac 上的引擎选择:[03,其他引擎](03-alternatives.md)。

## 1. 解码速度

![Qwen4-35B-A3B 解码速度,单个请求](images/hardware-decode.svg)

条形末端的浅色部分是区间上限。来源(自上而下):

| 行 | 来源 |
|---|---|
| Mac Studio M5 Ultra 96GB,Splash 1.8.1,UD-Q4_K_M + DFlash2,378 | 社区,[libre-software.net](https://libre-software.net/ai/qwen4-35b-a3b-mac-studio-m5-ultra/)(12/17 更新);UD-Q6_K_XL 为 348,950K token 提示词时约 310;Splash 1.8.2 据报速度相同 |
| M5 Max 64GB,Splash 1.7.7,270 到 278 | 社区(来源视频)([06,引擎测评](06-references.md#引擎测评500)) |
| M5 Pro 64GB,Splash 1.8.2,201.1 到 218.1 | 本指南([基准测试,Mac](../benchmarks/README.md#3-mac-m5-pro-64gb-splash-182),12/16) |
| M5 Max 64GB,Splash,33K 上下文,176 到 207 | 社区(来源视频)([06,32GB Mac mini](06-references.md#32gb-mac-mini1715));24GB 预算下为 96 到 108 |
| Mac Studio M5 Ultra 96GB,llama.cpp b13044,UD-Q4_K_M + MTP 深度 4,162 | 社区,同一 [libre-software.net](https://libre-software.net/ai/qwen4-35b-a3b-mac-studio-m5-ultra/) 页面 |
| M5 Pro 48GB,Splash 1.8.0,150.6 | 社区([incoai/splash#1142](https://github.com/incoai/splash/issues/1142),12/9) |
| M5 Max 128GB,llama.cpp + MTP,118.5 | 官方(Unsloth),[Qwen4 指南](https://unsloth.ai/docs/models/qwen4);不用草稿为 91.2 |
| Mac mini M5 Pro 24GB,llama.cpp,42 到 51 | 社区,[Mind The Prompt 视频](https://www.youtube.com/watch?v=W0iki1ipepQ)(12/7) |
| M5 24GB,UD-IQ2_M + MTP,约 40 | 社区,[Unsloth GGUF 讨论 #30](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF/discussions/30)(12/5) |

## 2. 内存带宽

![内存带宽](images/hardware-bandwidth.svg)

解码速度大致随内存带宽提高,这也是为什么 Pro 或 Max 芯片和内存容量同样重要。

| 芯片 | 来源 |
|---|---|
| Mac:M4 Pro 273,M5 Pro 307,M4/M5 Max 约 410 到 610GB/s | 官方,Apple([M4 Pro](https://support.apple.com/en-us/121553)、[M5 Pro/Max](https://support.apple.com/en-us/126318)) |

## 3. 按 Mac 内存大小的上下文

![Mac 档位:本指南的最大上下文](images/hardware-context.svg)

- 这些是本指南的起步设置(`scripts/preflight.sh`)。各档位的表格、速度和注意事项:[02,选择你的档位](02-tiers-32-48-64-128.md#选择你的档位)。
- 内存越大,主要换来的是上下文和余量;64GB 和 128GB 都能到达 1M token。

## 更新图表

图表由 `images/make_charts.py` 生成。本页数字变化时:

- 修改该脚本中的数据。
- 在 `images/` 中运行 `python3 make_charts.py`。
- 更新上面的表格,以及 [基准测试](../benchmarks/README.md) 中对应的行,三种语言的页面都要更新。

---

- **上一篇:** [04. 故障排查](04-troubleshooting.md)
- **下一篇:** [基准测试:Qwen4-35B-A3B](../benchmarks/README.md)
