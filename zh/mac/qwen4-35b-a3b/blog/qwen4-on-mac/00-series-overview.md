# 第 0 部分:系列概览

给还在决定要不要开始的新用户:本系列会带你搭建什么、你需要什么,以及你怎么知道它成功了。

- **Checked:** 12/17.

## 本系列会带你走到哪里

你从一台 Mac 开始,结束时会跑起 Qwen4-35B-A3B:一个本地服务器、浏览器里的一个聊天页面,以及如果你想要的话,一个不再连接云服务、而是和这台本地服务器对话的编程智能体。模型在你的 Mac 上运行,并在 `http://127.0.0.1:8000` 上应答([模型 README,你会得到什么](../../README.md#你会得到什么))。

读完[第 3 部分](03-first-run.md)之后,你就已经通过本地 API 测试过这个模型了。第 4 到第 6 部分会连接你的工具,把这套设置变成日常习惯,并介绍出问题时该怎么办。

## 你需要什么

- **一台较新的 Mac。** 本系列使用的引擎 Splash,需要 M3 或更新芯片,以及 macOS 26.4 或更新版本。
- **内存。** 至少 24GB,推荐 32GB 或以上。
  - 更小的 Mac 并非走投无路:[03. 其他引擎](../../docs/03-alternatives.md)列出了适用于 24GB 的 llama.cpp `UD-IQ4_XS` 文件([下载](../../docs/03-alternatives.md#下载)),以及适用于 16GB 的 LiteRT-LM 版本([LiteRT-LM](../../docs/03-alternatives.md#litert-lm))。
- **磁盘。** 每个档位大约需要 70GB 空闲空间(本仓库的估算),用于首次下载以及 Splash 的 SSD 缓存。
- **访问权限。** 本系列引用的所有内容(脚本、配置、文档)都在本指南的 `mac/qwen4-35b-a3b/` 文件夹中,公开且可以自由使用。
- **对 Terminal 的熟悉程度。** 你会粘贴命令,并用 Homebrew 安装软件。

具体的检查项:[01,第 0 步:检查你的 Mac](../../docs/01-setup-step-by-step.md#第-0-步检查你的-mac)。如果你的 Mac 是 M1 或 M2,或者 macOS 版本低于 26.4,请直接前往[第 6 部分](06-troubleshooting-and-alternatives.md)。

## 各部分内容

- [第 1 部分](01-why-local-and-which-mac.md):为什么这个模型适合 Mac,以及哪条路线适合你。
- [第 2 部分](02-install.md):一台检查合格的 Mac,以及装好的 Splash。
- [第 3 部分](03-first-run.md):正在运行的服务器,以及通过的冒烟测试。
- [第 4 部分](04-coding-agents-and-apps.md):连接好的编程智能体、另一个应用,或者你自己的 Python 程序。
- [第 5 部分](05-tuning-and-daily-use.md):日常的启动与停止、值得了解的设置,以及测量你的速度。
- [第 6 部分](06-troubleshooting-and-alternatives.md):修复方法、其他引擎,以及卸载。

## 需要多长时间

第 2 和第 3 部分大约需要 15 分钟的动手操作,外加约 37GB 的下载([01,开始之前](../../docs/01-setup-step-by-step.md#开始之前))。下载需要多久取决于你的网络连接。

## 怎么判断它成功了

到第 3 部分结束时:

- 服务器所在的标签页打印出 `Ready`。
- 冒烟测试以 `PASS` 结束。
- `http://127.0.0.1:8000` 能打开 Splash 的聊天页面。

如果过程中出了问题,[第 6 部分](06-troubleshooting-and-alternatives.md)有简短版本,[04. 故障排查](../../docs/04-troubleshooting.md)有完整的修复方法。

---

- **上一篇:** [博客索引](../README.md)
- **下一篇:** [第 1 部分:为什么要本地运行,以及你的 Mac 属于哪一档](01-why-local-and-which-mac.md)
