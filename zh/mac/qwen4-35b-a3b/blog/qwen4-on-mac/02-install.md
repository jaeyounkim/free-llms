# 第 2 部分:安装

给准备动手安装的新用户:逐步检查 Mac、安装工具、获取本指南,并安装 Splash,附带指向具体命令的链接。

- **Checked:** 12/17.

## 这一部分会做什么

你会运行安装指南中的六个简短步骤,01 的第 0 到第 5 步。具体命令在[01. Mac 分步设置](../../docs/01-setup-step-by-step.md)里;这一部分会告诉你每一步是做什么用的,以及要留意什么。第 2 和第 3 部分合计大约需要 15 分钟的动手操作,外加第 3 部分中的首次下载。

准备好:你 Mac 的登录密码(Homebrew 会询问)。这一部分引用的脚本、配置和文档都在本指南的 [`mac/qwen4-35b-a3b/`](../../README.md) 文件夹中;你会在下面的"获取本指南"一节拿到它。不需要注册账号。

## 检查你的 Mac(01 第 0 步)

「苹果菜单 > 关于本机」会显示芯片、内存和 macOS 版本。如果你更喜欢用 Terminal,01 给出了四条一行命令,分别检查芯片、内存、macOS 版本和空闲磁盘。

简而言之,你需要:M3 或更新芯片,macOS 26.4 或更新版本,至少 24GB 内存(推荐 32GB 或以上),以及每个档位大约 70GB 的空闲空间。完整列表见[01,第 0 步](../../docs/01-setup-step-by-step.md#第-0-步检查你的-mac)。如果是 M1 或 M2,或者更旧的 macOS,请前往[第 6 部分](06-troubleshooting-and-alternatives.md)。

## 打开 Terminal(01 第 1 步)

按 Cmd+Space,输入 `Terminal`,再按回车。从现在开始你会保持打开两个标签页:一个跑服务器,另一个跑其他所有命令。Cmd+T 打开第二个标签页([01,第 1 步](../../docs/01-setup-step-by-step.md#第-1-步打开-terminal))。

## 安装 Homebrew(01 第 2 步)

Homebrew 是用来安装其他所有软件的包管理器。如果 `brew --version` 已经能打印出版本号,跳过这一步。

否则,粘贴[01,第 2 步](../../docs/01-setup-step-by-step.md#第-2-步安装-homebrew)里的安装行。它也可能会安装苹果的 Command Line Tools,其中包含 `git`。安装结束时,它会打印 "Next steps":按它打印的那几行执行,然后确认 `brew --version` 能用。

## 获取本指南(01 第 3 步)

把 `scripts/`、`configs/hermes-config.yaml` 和 `docs/` 下载到一个名为 `qwen4-35b-a3b` 的文件夹里,再 `cd` 进去([01,第 3 步](../../docs/01-setup-step-by-step.md#第-3-步获取这些脚本))。

之后每一条命令都从 `qwen4-35b-a3b` 运行。在新的 Terminal 标签页里,先 `cd` 到这里。

## 运行 preflight 检查(01 第 4 步)

`scripts/preflight.sh` 只读取你的 Mac,不会改动任何东西。它会打印你的芯片、内存、macOS 版本、空闲磁盘、你的档位以及该档位对应的确切启动命令,最后以一行状态结束([01,第 4 步](../../docs/01-setup-step-by-step.md#第-4-步运行-preflight-检查)):

- `Status: ok`:继续下一步。
- `Status: low_disk`:释放一些空间后再运行一次。它检查的是每个档位大约 70GB 的空间。
- `Status: splash_unsupported`:你的 Mac 无法运行 Splash;使用[第 6 部分](06-troubleshooting-and-alternatives.md)。

## 安装 Splash(01 第 5 步)

Splash 通过它的 Homebrew tap 安装,命令是 `brew install incoai/tap/splash`。用 `splash --version` 检查:应该打印 1.8.2 或更新版本。已经安装过了?执行 `brew update && brew upgrade splash`([01,第 5 步](../../docs/01-setup-step-by-step.md#第-5-步安装-splash-182))。

为什么至少要 1.8.2:1.8.1 在超过 200k token 后解码会变慢,而 12/15 对 1.8.2 的重测发现这个问题已经修复。完整原因,以及那一个永远不要添加的参数,见[01,为什么是 1.8.2](../../docs/01-setup-step-by-step.md#为什么是-182);实时的 issue 状态见[04,已知问题与状态](../../docs/04-troubleshooting.md#已知问题与状态)。来源视频用的是 1.7.7;如果你想用那一套设置,请看[04,回退到 1.7.7](../../docs/04-troubleshooting.md#回退到-177)。

## 如果出了问题

- `brew: command not found`:运行 Homebrew 给出的 "Next steps",然后打开一个新的 Terminal 标签页。
- preflight 的结果不是 `ok`:按上面对应状态行的处理方法操作。
- `splash --version` 的版本低于 1.8.2:执行 `brew update && brew upgrade splash`。

当 `brew --version` 和 `splash --version` 都能正常执行,且 preflight 显示 `ok` 时,你就准备好启动服务器了。

---

- **上一篇:** [第 1 部分:为什么要本地运行,以及你的 Mac 属于哪一档](01-why-local-and-which-mac.md)
- **下一篇:** [第 3 部分:首次运行](03-first-run.md)
