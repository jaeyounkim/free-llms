# 基准测试:Qwen4-35B-A3B

面向想要实测数字的读者:本仓库对 Qwen4-35B-A3B 的实测速度、测量方法,以及如何运行同样的测试。

- **Checked:** 12/17.

- **每个数字的来源:** 除非某一行链接了其他来源,均由本仓库实测(12/16 和 12/17)。
- **原始文件:** [results/](results/),每台机器一套(见各自章节)。
- **图表和选购建议:** 把这些数字与其他公开结果放在一起:[05,选什么 Mac](../docs/05-hardware.md#1-解码速度)。

## 目录

1. [摘要](#1-摘要)
2. [方法](#2-方法)
3. [Mac: M5 Pro 64GB, Splash 1.8.2](#3-mac-m5-pro-64gb-splash-182)
4. [与公开数字的对比](#4-与公开数字的对比)
5. [自己运行](#5-自己运行)

## 1. 摘要

本仓库实测的数字,一次一个请求。

| 机器,引擎 | 解码,简短编程提示词 |
|---|---|
| M5 Pro 64GB, Splash 1.8.2, DFlash2 草稿模型 | 201.1 到 218.1 tok/s |

| 机器,引擎 | 33K token 提示词:首 token 时间、prefill |
|---|---|
| M5 Pro 64GB, Splash 1.8.2 | 12.89 到 12.96 s, 2,560 到 2,574 tok/s |

## 2. 方法

| 项目 | 这台 Mac |
|---|---|
| 模型 | `unsloth/Qwen4-35B-A3B-GGUF`, `UD-Q4_K_M`, 修订版 `3260a77d` |
| 客户端 | Splash 的 [speed.py](https://github.com/incoai/splash/blob/main/dev/benchmarks/speed.py),修订版 [dc47951](https://github.com/incoai/splash/blob/dc47951c3e2b778f3acae00dfd598eaa1be59c1b/dev/benchmarks/speed.py),通过各引擎的 OpenAI 兼容 API 调用 |
| 简短场景 | 16 个编程提示词,最多输出 1,024 个 token,贪婪解码(temperature 0) |
| 长场景 | 一个 33K token 提示词(33,167 到 33,172 个 token)的 3 个冷请求,输出 128 个 token,随后再发送同一提示词一次(前缀缓存) |
| 服务器 | 每次运行都使用全新启动的服务器 |

- **解码** 是所有请求的平均值 ± 标准误。
- **首 token 时间** 是所有请求的中位数。**Prefill** 是每个请求未缓存的提示词 token 数除以其首 token 时间,取所有请求的中位数。
- 每次运行都给提示词加上各自的随机标记,所以不会有运行复用其他运行的缓存。

## 3. Mac: M5 Pro 64GB, Splash 1.8.2

测量于 12/16。原始文件:`results/m5pro-64gb-*`:每次运行的请求日志(`.json`)、打印出的表格(`.log`),主要运行还另有一个 `.meta.json`,记录 Mac 的状态和引擎的数据。[m5pro-64gb-setup.txt](results/m5pro-64gb-setup.txt) 摘录了下方测试配置所依据的安装日志和服务器日志行。

### 测试配置

| 项目 | 值 |
|---|---|
| Mac | Apple M5 Pro, 20 核 GPU, 64GB (`Mac17,8`), macOS 27.2.1 |
| 引擎 | Splash 1.8.2(Homebrew), DFlash2 草稿模型开启(自动), KV 缓存 int8 |
| 服务器 | `scripts/splash_start.sh 64 --offline`: `--max-memory 34G --max-context 1M --default-reasoning-effort low --idle-release off` |
| 客户端 | `speed.py`,通过 [scripts/run_bench.sh](../scripts/run_bench.sh) 运行 |
| 条件 | 接电源,低电量模式关闭,无内存交换;每次主要运行前都通过了空闲检查(每次运行期间热状态从 nominal 变为 fair);桌面应用开着但处于空闲状态(其他进程的常驻内存合计约 23GB) |

### 主要结果

服务器 A 和 B 是以相同设置分别新启动的两个服务器实例,用来展示不同运行之间的波动。

**简短编程提示词,一次一个**

| 运行 | 解码 tok/s |
|---|---|
| 关闭思考,服务器 A | 218.1 ± 9.1 |
| 关闭思考,服务器 B | 210.4 ± 7.0 |
| 推理 `high`(回复约 870 个 token) | 202.9 ± 5.9 |
| 推理 `high`,只用一条通道 | 201.1 ± 6.1 |
| 首 token 时间(各运行中位数) | 141 到 144 ms |

**相同提示词,四路并发**

| 运行 | 每请求 / 总计 tok/s |
|---|---|
| 关闭思考,服务器 A | 109.1 ± 5.5 / 349.2 |
| 关闭思考,服务器 B | 107.2 ± 3.9 / 353.7 |
| 推理 `high` | 104.8 ± 4.3 / 369.1 |

**33K token 提示词**

| 指标 | 服务器 A / 服务器 B |
|---|---|
| Prefill | 2,560 / 2,574 tok/s |
| 首 token 时间 | 12.96 / 12.89 s |
| 之后的解码 | 182.0 ± 18.4 / 163.1 ± 6.5 tok/s |
| 再次发送同一提示词(前缀缓存) | 首 token 40 ms;解码 152.8 / 148.4 tok/s |

### 引擎数据

来自 Splash 的 `/status`,取自每次运行的前后。回复在不同运行间有差异(每次运行给提示词打上不同标记,Splash 默认的 `--verify-rows auto` 不会原样重复贪婪输出),所以 tok/s 会随文本波动,但引擎计数器波动较小。

- **每周期 token 数:** 解码输出 token 数除以推断出的通道周期数(输出减去被接受的草稿 token,算法与 [incoai/splash#1142](https://github.com/incoai/splash/issues/1142) 相同)。
- **每解码批次毫秒数:** 引擎的解码时间除以解码批次数。只有当每个批次都只有一条通道时,才等于每通道周期的毫秒数。
- 两者都覆盖整次运行,包括预热请求。

| 运行 | 每周期 token 数(推断);每解码批次毫秒数 |
|---|---|
| 推理 `high`,只用一条通道 | 5.17;26.52 ms(所有批次都是一条通道) |
| 关闭思考,服务器 A / B | 4.99 / 4.88;30.31 / 29.58 ms(78% / 82% 为单通道批次) |
| 推理 `high`,1 条和 4 条通道 | 4.76;29.88 ms(77% 为单通道批次) |

四次主要运行的 `.meta.json` 文件来自 `run_bench.sh` 的第一个版本:数字相同,但没有当前版本新增的请求计数和原始计数器。

### 额外运行(非全新服务器,未做空闲检查)

在同一晚更早的时候,在一台已经处理过其他运行的服务器上跑的,仅供参考。

| 运行 | 结果 |
|---|---|
| 本仓库的采样设置(temperature 1.0, top_p 0.95, top_k 20),简短提示词,32 个请求 | 194.0 ± 5.1 tok/s:比同一服务器上的贪婪运行(208.3)低 7%,约两个标准误 |
| 128K 提示词(2 个冷请求,132,356 和 132,357 个 token,各自随后再请求一次) | prefill 2,243 tok/s(首 token 时间中位数 59.0 s);解码 141.1 ± 6.6 tok/s |
| 256K 提示词(1 个冷请求,264,914 个 token,随后再请求一次) | prefill 2,036 tok/s(首 token 时间 130.1 s);256 个 token 内解码 165.1 tok/s |
| 当晚第一次运行,关闭思考 | 简短提示词 208.3 ± 5.5 tok/s;33K 时 prefill 2,427 tok/s,解码 148.0 tok/s |

- [incoai/splash#1225](https://github.com/incoai/splash/issues/1225) 报告称,1.8.1 上超过 200K token 后解码速度减半。在 1.8.2 上的这一次 265K 请求没有出现减半,但仅凭一次请求不足以断定已经修复。

## 4. 与公开数字的对比

不是本仓库的测试方式:引擎、量化、草稿模型和提示词各不相同,只做粗略比较。

### 48GB M5 Pro

社区记录:[incoai/splash#1142](https://github.com/incoai/splash/issues/1142)(12/9),在 [docs/02](../docs/02-tiers-32-48-64-128.md) 中作为 48GB 档位的参考。一台 16 核 GPU、48GB 的 M5 Pro,运行 Splash 1.8.0,默认内存设置加上 `--language-only --no-webui --offline`;使用它自己的八个编程提示词,推理 `high`,贪婪解码,1,024 token 上限;每次测试都重新启动服务器,基线取四次结果的中位数。

| 指标 | 48GB(#1142)/ 64GB(本仓库) |
|---|---|
| 编程解码,一条通道 | 150.6 / 201.1 tok/s |
| 编程,四条通道(总计;见下方说明) | 298.8 / 369.1 tok/s |
| Prefill,约 32K | 2,302 / 2,560 到 2,574 tok/s |
| 首 token 时间,约 32K | 14.2 到 14.4 / 12.9 到 13.0 s |
| 每解码周期 token 数(推断),一条通道 | 4.01 / 5.17 |
| 每解码周期毫秒数,一条通道 | 每通道周期 26.41 / 每解码批次 26.52 |

- 两台 Mac 的每解码周期耗时接近(26.41 对比 26.52 ms,计算方式略有不同)。单通道 tok/s 差距(34%)的大部分与每周期 token 数差距(多 29%)相符,而这取决于提示词(两者使用不同的编程提示词)和草稿模型,所以不要把 tok/s 差距当作硬件差距来看。
- 约 32K 时的客户端 prefill 在这台 Mac 上快了 11% 到 12%(20 核对比 16 核 GPU,以及 Splash 1.8.2 对比 1.8.0)。
- 测试方式不同:#1142 使用 Splash 自己的服务客户端和八个提示词,并把四条通道报告为每一波的合计速率;`speed.py` 使用十六个提示词,把四通道情况下的输出 token 数除以该情况的总耗时。

其他公开解码速度数据:[05,解码速度](../docs/05-hardware.md#1-解码速度)。

## 5. 自己运行

### 在装有 Splash 的 Mac 上

Mac 默认的 shell 是 zsh,请先在每个终端标签页里运行 `setopt interactivecomments`。否则粘贴带 `#` 注释的命令会报错。

在 `qwen4-35b-a3b/` 目录下运行,并保持服务器运行([01,第 6 步](../docs/01-setup-step-by-step.md#第-6-步启动服务器)):

```bash
[ -d ~/splash-src ] || git clone --depth 1 https://github.com/incoai/splash ~/splash-src   # speed.py
# 在服务器自己的终端里:先按 Ctrl+C,再运行 scripts/splash_start.sh --offline。等到出现 "Ready",然后运行:
scripts/run_bench.sh my-mac-standard --concurrency 1,4                # 关闭思考,简短提示词和 33K
scripts/run_bench.sh my-mac-reasoning --thinking on --extra-body '{"reasoning_effort":"high"}' --concurrency 1,4 --long-tokens 0
```

- 在两次运行之间重启服务器(Ctrl+C 后再启动),让每次运行都从干净状态开始。
- `run_bench.sh` 会拒绝在电池供电下运行,然后最多等待 5 分钟让 Mac 进入空闲(热状态为 nominal,连续五次 1 秒 GPU 采样都低于 15%);如果 Mac 没有稳定下来,它仍会继续测量并记录超时。随后它会把本次运行的 JSON、表格和 `.meta.json`(Mac 状态、服务器参数、草稿接受率、引擎数据)写入 `benchmarks/results/`。
- 运行期间不要向服务器发送其他请求。

### 在 Mac 上使用 llama.cpp

`run_bench.sh` 只测量 Mac 上的 Splash。对于 llama.cpp,按你自己环境的参数加上 `--port 8080` 启动 `llama-server`(要测试草稿模型(推测解码),请加上 MTP 参数),然后直接运行 `speed.py`:

```bash
[ -d ~/splash-src ] || git clone --depth 1 https://github.com/incoai/splash ~/splash-src
python3 ~/splash-src/dev/benchmarks/speed.py --engine my-box http://127.0.0.1:8080/v1 --concurrency 1 --nonce my-box --out my-box.json
```

### 加入你的机器

把每次运行的文件放进 `results/`,并在本页(及其翻译版本)中添加一节,使用相同的表格。

---

- **上一篇:** [05. 选什么 Mac](../docs/05-hardware.md)
- **下一篇:** [06. 参考资料](../docs/06-references.md)
