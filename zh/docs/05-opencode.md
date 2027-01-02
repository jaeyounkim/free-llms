[🏠 首页](../README.md) · [◀ 免费编程智能体和 IDE](04-coding-tools.md) · [免费模型 API ▶](06-free-apis.md)

# <img src="../images/logos/opencode.png" width="28" height="28" alt=""> OpenCode 免费模型

[OpenCode](https://opencode.ai/docs/) 是一个终端编程智能体（coding agent）。它提供一批轮换的免费模型，仅限一段时间内可用。本页针对每个模型回答两个问题：**能用多少**，以及**是否会保留或训练你的代码**。

![OpenCode 免费模型：免费额度和你的数据会怎样](../images/opencode_models.png)

> 📑 **本页内容：** [⏱️ 免费额度有多少](#%EF%B8%8F-免费额度有多少) · [🔐 哪些能保护你的数据](#-哪些能保护你的数据) · [📋 所有免费模型](#-所有免费模型) · [▶️ 3 步开始](#%EF%B8%8F-3-步开始)

## ⏱️ 免费额度有多少

- **没有公布具体数字。**
  - [OpenCode 的模型列表](https://opencode.ai/docs/console/models/)对其免费模型没有说明每天请求数（requests per day）或每天 token 数（tokens per day）的限制。
  - 每个模型都是"限时免费"，随时可能被下架或变为付费，没有固定日期。
- **免费聊天模型只能在 OpenCode 内使用。**
  - [OpenCode 表示](https://opencode.ai/docs/console/models/)，在其他应用中请使用付费模型或 OpenCode Go。
- **实用提示：** 如果某个免费模型不再响应或消失了，
  - 输入 `/models`，
  - 再选一个标记为 Free 的模型。
- **看到 "Free usage limit reached"（免费用量已达上限）？** 以下内容来自 [OpenCode 的免费套餐求助帖](https://github.com/anomalyco/opencode/issues/59387)：
  - 免费消息有每日上限，具体数字未公布。
  - 请更新到 OpenCode v2：0.x 和 1.x 版本已不再支持免费模型。用 `opencode --version` 查看版本（桌面应用：Settings → About，即"设置 → 关于"）。
  - v1 桌面应用的更新程序只会停留在 1.x，请从[安装页面](https://opencode.ai/docs/)手动下载 v2。
  - v1 是用 npm 安装的？请先卸载：`npm uninstall -g opencode-ai`。
  - 在 Windows 上，Chocolatey 和 Scoop 不支持 v2。

## 🔐 哪些能保护你的数据

```mermaid
flowchart LR
  P(["你的提示词和代码"]) --> O["OpenCode Console<br/>主要托管在美国和欧盟"]
  O --> G["✅ 默认政策<br/>零保留，不训练"]
  O --> X["❌ 列出的例外<br/>数据可能被保留<br/>并用于改进模型"]
```

- ✅ **可放心用于自己的代码**
  - 模型提供商（provider）不会用你的数据训练，大多数也不保留任何数据。
  - 例外：Muse Ember 1.1 Free [会保留数据 30 天](https://opencode.ai/docs/console/models/)。
  - SubQ Savant 1.4 Free [已不在 OpenCode 的列表中](https://opencode.ai/docs/console/models/)（12/26/26 核对）。
- ❌ **涉及隐私内容请避免使用**
  - OpenCode 列为例外的模型。
  - 在免费期间，你的提示词可能会被保留并用于改进模型。
  - Crux-Alpha Free 还[托管在美国和欧盟以外，且在美国不可用](https://opencode.ai/docs/console/models/)。
- ℹ️ **模型不在例外列表中？**
  - 适用 [OpenCode 的默认政策](https://opencode.ai/docs/console/models/)：零保留，不用于训练。

## 📋 所有免费模型

**本列表共 13 个：**

- ✅ [DeepSeek V4.1 Flash 1214 Free](#deepseek-v41-flash-1214-free-)：由 DeepSeek 提供
- ✅ [MiMo-V2.6-Flash Free](#mimo-v26-flash-free-)：由小米（Xiaomi）提供
- ✅ [Hy4.1 flash Free](#hy41-flash-free-)：由腾讯（Tencent）提供（OpenCode 页面未标明）
- ✅ [SubQ Savant 1.4 Free](#subq-savant-14-free-)：由 Subquadratic 提供（OpenCode 页面未标明）
- ✅ [Muse Ember 1.1 Free](#muse-ember-11-free-)：由 Meta 提供（OpenCode 页面未标明）
- ✅ [Jev 1.13 Free](#jev-113-free-)：由 TypeSafe AI 提供
- ❌ [Crux-Alpha Free](#crux-alpha-free-)：未披露提供商（OpenCode 称其为"隐身模型（stealth model）"）
- ❌ [Big Pickle](#big-pickle-)：未披露提供商（OpenCode 称其为"隐身模型（stealth model）"；未找到相关厂商页面）
- ❌ [Tidepool Alpha Free](#tidepool-alpha-free-)：未披露提供商（OpenCode 称其为"隐身模型（stealth model）"）
- ❌ [Iceman Free](#iceman-free-)：未披露提供商（OpenCode 称其为"隐身模型（stealth model）"）
- ❌ [Flint 1.1 Free](#flint-11-free-)：由 Recursive 提供（OpenCode 页面未标明）
- ❌ [Nemotron 3.5 Lightning Free](#nemotron-35-lightning-free-)：由 NVIDIA 提供
- ❌ [Nemotron 3.5 Super VL Free](#nemotron-35-super-vl-free-)：由 NVIDIA 提供

### [DeepSeek V4.1 Flash 1214 Free](https://opencode.ai/docs/console/models/) ✅

<sub>由 [DeepSeek](https://www.deepseek.com/) 提供</sub>

- 🎁 **免费：** 在 OpenCode 上限时免费，OpenCode 未公布具体的请求数 / token 数上限。
  - 👍 适合：编程和长程智能体（long-horizon agent）/ 计算机使用（computer-use）任务（并行工具调用、更快完成任务），依据 DeepSeek 自己的发布说明
  - 📏 上下文：免费端点为 200,000 token（最大输出 32,000），依据 OpenCode 的模型数据库
  - ⏳ 免费截止：限时免费，未公布结束日期
  - 🌍 地区：未说明
- 🛡️ **隐私：** ✅ 政策称免费层数据不用于训练
  - 数据保留情况：零保留（提供商的政策）
- 📎 **来源：** [模型列表 1](https://opencode.ai/docs/console/models/) · [模型列表 2](https://api-docs.deepseek.com/news/news261214/) · [模型列表 3](https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/deepseek-v4.1-flash-free.toml) · [隐私来源](https://opencode.ai/docs/console/models/)

### [MiMo-V2.6-Flash Free](https://opencode.ai/docs/console/models/) ✅

<sub>由小米（Xiaomi）提供</sub>

- 🎁 **免费：** 在 OpenCode 上限时可用，团队正在收集反馈期间开放。未公布 OpenCode 专属的具体数字上限。
  - 👍 适合：全模态、高智能、低成本的推理模型，小米称其在专业工作流中的高频调用和大规模任务上达到最佳平衡
  - 📏 上下文：免费端点为 200,000 token（最大输出 32,000），依据 OpenCode 的模型数据库
  - ⏳ 免费截止：限时免费，未公布结束日期
  - 🌍 地区：未说明
- 🛡️ **隐私：** ✅ 政策称免费层数据不用于训练
  - 数据保留情况：不保留（零保留，Console 默认政策；未被列入隐私例外名单）
- 📎 **来源：** [模型列表 1](https://opencode.ai/docs/console/models/) · [模型列表 2](https://mimo.mi.com/models/en-US/mimo-v2.6-flash) · [模型列表 3](https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/mimo-v2.6-flash-free.toml) · [隐私来源](https://opencode.ai/docs/console/models/)

### [Hy4.1 flash Free](https://opencode.ai/docs/console/models/) ✅

<sub>由[腾讯（Tencent）](https://huggingface.co/tencent/Hy4)提供（OpenCode 页面未标明）</sub>

- 🎁 **免费：** 在 OpenCode 上限时免费。未公布具体数字上限。
  - 📏 上下文：最高 1M token，依据 OpenCode 的公开模型列表和腾讯自己的 Hy4.1 flash 模型卡
  - ⏳ 免费截止：限时免费，未公布结束日期
  - 🌍 地区：未说明
- 🛡️ **隐私：** ✅ 政策称免费层数据不用于训练
  - 数据保留情况：不保留（零保留，提供商的政策）
- 📎 **来源：** [模型列表 1](https://opencode.ai/docs/console/models/) · [模型列表 2](https://opencode.ai/inference/v1/models) · [模型列表 3](https://huggingface.co/tencent/Hy4.1-flash) · [隐私来源](https://opencode.ai/docs/console/models/)

### [SubQ Savant 1.4 Free](https://opencode.ai/docs/console/models/) ✅

<sub>由 [Subquadratic](https://vercel.com/ai-gateway/models/subquadratic/subq-savant-1.4) 提供（OpenCode 页面未标明）</sub>

- 🎁 **免费：** 不再免费：免费活动已结束。OpenCode 的模型页面已不再列出 SubQ Savant 1.4 Free（12/26/26 核对）。
  - ⏳ 免费截止：已结束：已不在 OpenCode 的列表中（12/26/26 核对）
  - 🌍 地区：未说明
- 🛡️ **隐私：** ✅ 政策称免费层数据不用于训练
  - 数据保留情况：提供期间：不用于训练，但请求会被保留，并可能被审查以发现滥用行为（未说明保留时长）
- 📎 **来源：** [模型列表 1](https://opencode.ai/docs/console/models/) · [模型列表 2](https://github.com/anomalyco/opencode/pull/75344) · [隐私来源](https://opencode.ai/docs/console/models/)

### [Muse Ember 1.1 Free](https://opencode.ai/docs/console/models/) ✅

<sub>由 [Meta](https://vercel.com/ai-gateway/models/meta/muse-ember-1.1) 提供（OpenCode 页面未标明）</sub>

- 🎁 **免费：** 在 OpenCode 上限时免费。仅特定地区可用。未公布具体数字上限。
  - 👍 适合：智能体任务，依据 OpenCode 的模型数据库
  - 📏 上下文：1,048,576 token（免费端点最大输出 270,000），依据 OpenCode 的模型数据库
  - ⏳ 免费截止：限时免费，未公布结束日期
  - 🌍 地区：仅特定地区可用（未说明具体地区）
- 🛡️ **隐私：** ✅ 政策称免费层数据不用于训练
  - 数据保留情况：保留 30 天
- 📎 **来源：** [模型列表 1](https://opencode.ai/docs/console/models/) · [模型列表 2](https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/muse-ember-1.1-free.toml) · [模型列表 3](https://raw.githubusercontent.com/anomalyco/models.dev/dev/models/meta/muse-ember-1.1.toml) · [隐私来源](https://opencode.ai/docs/console/models/)

### [Jev 1.13 Free](https://opencode.ai/docs/console/models/) ✅

<sub>由 TypeSafe AI 提供</sub>

- 🎁 **免费：** 在 OpenCode 上限时可用。未公布具体数字上限。付费版 Jev 1.13 的输入价格为每 1M token $0.042，输出标注为 Free。
  - 👍 适合：快速的结构化决策，而非文本生成：它针对某个状态回答是非题、选择题和打分题。根据 OpenCode 文档，通过 Console API 密钥在 System One 端点调用
  - 📏 上下文：64,000 token（单次请求中的状态和全部问题合计），依据 OpenCode 的模型数据库
  - ⏳ 免费截止：限时免费，未公布结束日期
  - 🌍 地区：未说明
- 🛡️ **隐私：** ✅ 政策称免费层数据不用于训练
  - 数据保留情况：不保留（零保留，Console 默认政策；未被列入隐私例外名单）
- 📎 **来源：** [模型列表 1](https://opencode.ai/docs/console/models/) · [模型列表 2](https://raw.githubusercontent.com/anomalyco/models.dev/dev/models/typesafe/jev-1.13.0.toml) · [隐私来源](https://opencode.ai/docs/console/models/)

### Crux-Alpha Free ❌

<sub>未披露提供商（OpenCode 称其为"隐身模型（stealth model）"）</sub>

- 🎁 **免费：** 在 OpenCode 上限时免费。未公布具体数字上限。仅限试用：请勿提交个人或机密数据。在美国不可用。
  - 👍 适合：未说明（一个支持文本和图像输入的推理模型）
  - 📏 上下文：1,048,576 token（最大输出 131,072），依据 OpenCode 的模型数据库
  - ⏳ 免费截止：限时免费，未公布结束日期
  - 🌍 地区：在美国不可用。托管在美国和欧盟以外
- 🛡️ **隐私：** ❌ 免费层数据可能被用于训练
  - 数据保留情况：在免费期间，收集的数据可能会被保留并用于改进模型（未说明时长）
- 📎 **来源：** [模型列表 1](https://opencode.ai/docs/console/models/) · [模型列表 2](https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/crux-alpha-free.toml) · [隐私来源](https://opencode.ai/docs/console/models/)

### [Big Pickle](https://opencode.ai/docs/console/models/) ❌

<sub>未披露提供商（OpenCode 称其为"隐身模型（stealth model）"；未找到相关厂商页面）</sub>

- 🎁 **免费：** 在 OpenCode 上限时免费。未公布具体的请求数 / token 数上限。
  - 📏 上下文：200,000 token（最大输出 32,000），依据 OpenCode 的模型数据库
  - ⏳ 免费截止：限时免费，未公布结束日期
  - 🌍 地区：未说明
- 🛡️ **隐私：** ❌ 免费层数据可能被用于训练
  - 数据保留情况：免费期间收集的数据可能被用于改进模型（未说明时长）
- 📎 **来源：** [模型列表 1](https://opencode.ai/docs/console/models/) · [模型列表 2](https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/big-pickle.toml) · [隐私来源](https://opencode.ai/docs/console/models/)

### [Tidepool Alpha Free](https://opencode.ai/docs/console/models/) ❌

<sub>未披露提供商（OpenCode 称其为"隐身模型（stealth model）"）</sub>

- 🎁 **免费：** 在 OpenCode 上限时免费。未公布具体数字上限。它仍在 OpenCode 的模型页面上，但 OpenCode 的实时模型列表里没有它（1/2/27 核对），OpenCode 的模型数据库也将它标记为已弃用（deprecated）：如果 /models 里看不到它，请换一个模型。
  - 📏 上下文：1,048,576 token（最大输出 131,072），依据 OpenCode 的模型数据库
  - ⏳ 免费截止：限时免费，未公布结束日期
  - 🌍 地区：未说明
- 🛡️ **隐私：** ❌ 免费层数据可能被用于训练
  - 数据保留情况：在免费期间，收集的数据会被保留并用于改进模型（未说明时长）
- 📎 **来源：** [模型列表 1](https://opencode.ai/docs/console/models/) · [模型列表 2](https://opencode.ai/inference/v1/models) · [模型列表 3](https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/tidepool-alpha-free.toml) · [隐私来源](https://opencode.ai/docs/console/models/)

### [Iceman Free](https://opencode.ai/docs/console/models/) ❌

<sub>未披露提供商（OpenCode 称其为"隐身模型（stealth model）"）</sub>

- 🎁 **免费：** 在 OpenCode 上限时免费。未公布具体数字上限。
  - 📏 上下文：262,144 token（最大输出 131,072），依据 OpenCode 的模型数据库
  - ⏳ 免费截止：限时免费，未公布结束日期
  - 🌍 地区：未说明
- 🛡️ **隐私：** ❌ 免费层数据可能被用于训练
  - 数据保留情况：在免费期间，收集的数据会被保留并用于改进模型（未说明时长）
- 📎 **来源：** [模型列表 1](https://opencode.ai/docs/console/models/) · [模型列表 2](https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/iceman-free.toml) · [隐私来源](https://opencode.ai/docs/console/models/)

### [Flint 1.1 Free](https://opencode.ai/docs/console/models/) ❌

<sub>由 [Recursive](https://openrouter.ai/recursive/flint-v1.1:free) 提供（OpenCode 页面未标明）</sub>

- 🎁 **免费：** 在 OpenCode 上限时免费。未公布具体数字上限。
  - 👍 适合：带工具调用（tool calling）的编程，依据 OpenCode 的模型数据库
  - 📏 上下文：262,144 token，依据 OpenCode 的模型数据库
  - ⏳ 免费截止：限时免费，未公布结束日期
  - 🌍 地区：未说明
- 🛡️ **隐私：** ❌ 免费层数据可能被用于训练
  - 数据保留情况：保留 30 天；免费期间，收集的数据可能被用于改进模型
- 📎 **来源：** [模型列表 1](https://opencode.ai/docs/console/models/) · [模型列表 2](https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/flint-v1.1-free.toml) · [隐私来源](https://opencode.ai/docs/console/models/)

### [Nemotron 3.5 Lightning Free](https://opencode.ai/docs/console/models/) ❌

<sub>由 [NVIDIA](https://www.nvidia.com/) 提供</sub>

- 🎁 **免费：** 在 OpenCode 上限时可用（NVIDIA 免费端点，仅限试用）。未公布 OpenCode 专属的具体数字上限。
  - 👍 适合：长时间运行的自主智能体、子智能体（sub-agent）工作负载部署，以及智能体化工作流（也支持编程语言），依据 NVIDIA 自己的模型卡
  - 📏 上下文：最高 1M token，依据 NVIDIA 针对 nemotron-3.5-lightning-30b-a3b 的模型卡
  - ⏳ 免费截止：限时免费，未公布结束日期
  - 🌍 地区：未说明
- 🛡️ **隐私：** ❌ 免费层数据可能被用于训练
  - 数据保留情况：仅限试用，请勿提交个人或机密数据；使用情况会被记录以用于安全和改进 NVIDIA 产品；用于改进目的的会话日志数据不会关联到你的身份或持久性标识符
- 📎 **来源：** [模型列表 1](https://opencode.ai/docs/console/models/) · [模型列表 2](https://build.nvidia.com/nvidia/nemotron-3.5-lightning-30b-a3b/modelcard) · [隐私来源](https://opencode.ai/docs/console/models/)

### [Nemotron 3.5 Super VL Free](https://opencode.ai/docs/console/models/) ❌

<sub>由 [NVIDIA](https://www.nvidia.com/) 提供</sub>

- 🎁 **免费：** 在 OpenCode 上限时可用（NVIDIA 免费端点，仅限试用）。未公布 OpenCode 专属的具体数字上限。
  - 👍 适合：文本智能体。目前在 OpenCode 上仅支持文本：图像输入自 12/18/26 起一直报错，已暂时停用，依据 OpenCode 的模型数据库（NVIDIA 的模型卡将其描述为视觉语言（vision-language）模型）
  - 📏 上下文：最高 1M token，依据 NVIDIA 针对 nemotron-3.5-super-vl-120b-a12b 的模型卡
  - ⏳ 免费截止：限时免费，未公布结束日期
  - 🌍 地区：未说明
- 🛡️ **隐私：** ❌ 免费层数据可能被用于训练
  - 数据保留情况：仅限试用，请勿提交个人或机密数据；使用情况会被记录以用于安全和改进 NVIDIA 产品；用于改进目的的会话日志数据不会关联到你的身份或持久性标识符
- 📎 **来源：** [模型列表 1](https://opencode.ai/docs/console/models/) · [模型列表 2](https://build.nvidia.com/nvidia/nemotron-3.5-super-vl-120b-a12b/modelcard) · [模型列表 3](https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/nemotron-3.5-super-vl-free.toml) · [隐私来源](https://opencode.ai/docs/console/models/)

## ▶️ 3 步开始

1. **安装**
   - macOS 和 Linux：`curl -fsSL https://opencode.ai/v2/install | bash`
   - Windows（PowerShell）：`winget install --id Anomaly.OpenCode --exact`（[安装页面](https://opencode.ai/docs/)）
     - WinGet 的版本可能落后于最新版。如果装了 Node.js，可以改用 `npm install -g @opencode/cli`。
     - 上面的 `curl` 命令在 PowerShell 或命令提示符（Command Prompt）中无法使用，但在 Git Bash 中可以运行。
   - 比起终端，更喜欢图形窗口？[安装页面](https://opencode.ai/docs/)提供 macOS、Windows 和 Linux 的桌面应用。
   - 其他安装方式：见 [OpenCode README](https://github.com/anomalyco/opencode)
2. **运行：** 在项目文件夹中执行 `opencode`。
   - 免费聊天模型[不需要账号](https://opencode.ai/)。
   - 在公司或团队中使用？[政策可能会禁用](https://opencode.ai/docs/policies/)这个无需登录的免费套餐。
3. **选择模型：** 输入 `/models`，选择一个标有 Free 的 ✅ 模型（[模型列表](https://opencode.ai/docs/console/models/)）。

- 💳 **已经在为 Copilot 或其他提供商付费？**
  - 可以在同一个 `/models` 列表中连接它：参见 [搭配付费工具使用](09-with-paid-tools.md)。

## 📚 来源

本节引用的每个公开页面，均已打开并核实：

1. <https://opencode.ai/docs/>
2. <https://opencode.ai/docs/console/models/>
3. <https://github.com/anomalyco/opencode/issues/59387>
4. <https://www.deepseek.com/>
5. <https://api-docs.deepseek.com/news/news261214/>
6. <https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/deepseek-v4.1-flash-free.toml>
7. <https://mimo.mi.com/models/en-US/mimo-v2.6-flash>
8. <https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/mimo-v2.6-flash-free.toml>
9. <https://huggingface.co/tencent/Hy4>
10. <https://opencode.ai/inference/v1/models>
11. <https://huggingface.co/tencent/Hy4.1-flash>
12. <https://vercel.com/ai-gateway/models/subquadratic/subq-savant-1.4>
13. <https://github.com/anomalyco/opencode/pull/75344>
14. <https://vercel.com/ai-gateway/models/meta/muse-ember-1.1>
15. <https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/muse-ember-1.1-free.toml>
16. <https://raw.githubusercontent.com/anomalyco/models.dev/dev/models/meta/muse-ember-1.1.toml>
17. <https://raw.githubusercontent.com/anomalyco/models.dev/dev/models/typesafe/jev-1.13.0.toml>
18. <https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/crux-alpha-free.toml>
19. <https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/big-pickle.toml>
20. <https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/tidepool-alpha-free.toml>
21. <https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/iceman-free.toml>
22. <https://openrouter.ai/recursive/flint-v1.1:free>
23. <https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/flint-v1.1-free.toml>
24. <https://www.nvidia.com/>
25. <https://build.nvidia.com/nvidia/nemotron-3.5-lightning-30b-a3b/modelcard>
26. <https://build.nvidia.com/nvidia/nemotron-3.5-super-vl-120b-a12b/modelcard>
27. <https://raw.githubusercontent.com/anomalyco/models.dev/dev/providers/opencode/models/nemotron-3.5-super-vl-free.toml>
28. <https://github.com/anomalyco/opencode>
29. <https://opencode.ai/>
30. <https://opencode.ai/docs/policies/>

---

[🏠 首页](../README.md) · [◀ 免费编程智能体和 IDE](04-coding-tools.md) · [免费模型 API ▶](06-free-apis.md)

<sub>最后更新 1/2/27。仅限公开来源。</sub>
