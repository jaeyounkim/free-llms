# AGENT_SETUP:AI 智能体操作手册

供 AI 编程智能体(Claude Code、Codex、Cursor 等)在其运行所在的 Mac 上安装 Qwen4-35B-A3B 时参考:该做什么、检查什么、何时停止。

- **检查日期:** 12/17。

用户会说:"按照 AGENT_SETUP.md 操作。"每一步都标注了它自动化的 [01. Mac 分步设置（复制粘贴即可）](docs/01-setup-step-by-step.md) 中的步骤;需要了解某条命令背后的原因时,阅读对应步骤。

## 智能体规则

- 按顺序执行每一步。如果某一步的检查失败,停止并报告。
- 在执行 `sudo`、删除任何内容之前,以及如果磁盘检查发出过警告,在第 3 步的大文件下载之前,先询问用户。
- 所有命令都从这个文件夹运行。如果这台 Mac 上还没有它,先获取([01,第 3 步](docs/01-setup-step-by-step.md#第-3-步获取这些脚本)),再 `cd` 进入 `mac/qwen4-35b-a3b`。
- 整个流程使用同一个端口:Splash 用 8000,llama.cpp 分支用 8080。
  - 如果用户想用其他端口,执行一次 `export PORT=<port>`,之后的每一步(包括后台服务器)都在同一个 shell 中运行。
- 除非用户要求,否则保持 API key 认证关闭。Splash 默认关闭该功能;`--api-key` 或 `SPLASH_API_KEY` 可以将其打开([Splash 服务器文档](https://github.com/incoai/splash/blob/main/docs/server.md#network-and-authentication))。

## 第 1 步:Preflight 预检

自动化 [01 Step 0](docs/01-setup-step-by-step.md#第-0-步检查你的-mac) 和 [01 Step 4](docs/01-setup-step-by-step.md#第-4-步运行-preflight-检查)。

```bash
scripts/preflight.sh          # add --json for machine-readable output
```

- 退出码:
  - `0`:可以运行 Splash。继续。
  - `1`:无法运行(不是 Apple Silicon,或内存低于 24GB)。停止并报告。
  - `2`:磁盘空间不足。告诉用户需要把可用空间腾到约 70GB(本指南对所有档位的估算值),然后重新运行。
  - `3`:不支持 Splash(M1/M2 芯片,或 macOS 低于 26.4)。使用 [llama.cpp 分支](#llamacpp-分支m1m2-或-macos-低于-264) 代替第 2 到 4 步。
- 记下 `Tier` 的值(24、32、48、64 或 128);后续步骤会用到它。

## 第 2 步:安装 Splash

自动化 [01 Step 5](docs/01-setup-step-by-step.md#第-5-步安装-splash-182)。

```bash
command -v brew || { echo "Install Homebrew first: https://brew.sh"; exit 1; }
brew install incoai/tap/splash   # already installed: brew update && brew upgrade splash
splash --version
```

- 如果 `brew` 不存在:停止,并请用户安装 Homebrew([01 Step 2](docs/01-setup-step-by-step.md#第-2-步安装-homebrew)),这需要他们的密码。
- 检查:版本号为 **1.8.2 或更新**。
- 来源视频固定的 1.7.7 版本,只有用户要求时才使用([04,运行 1.7.7 固定版本](docs/04-troubleshooting.md#回退到-177))。

## 第 3 步:启动服务器

自动化 [01 Step 6](docs/01-setup-step-by-step.md#第-6-步启动服务器)。首次运行会下载约 37GB 的模型文件(估算值)。

```bash
nohup scripts/splash_start.sh <tier> > ~/splash.log 2>&1 &
echo $! > ~/splash.pid
```

- 在与后续步骤相同的 shell 中运行;下载期间留意 `~/splash.log`。
- 仅在用户要求时使用的覆盖项:环境变量 `MAX_MEMORY`、`MAX_CONTEXT`、`EFFORT`、`PORT`,例如 `MAX_MEMORY=22G scripts/splash_start.sh 32`。
  - 额外的 `splash serve` 参数跟在档位之后,例如 `scripts/splash_start.sh 32 --offline`。
- **不要**添加 `--kv-format nvfp4`([04,循环](docs/04-troubleshooting.md#循环))。

## 第 4 步:冒烟测试

自动化 [01 Step 7](docs/01-setup-step-by-step.md#第-7-步冒烟测试)。

```bash
WAIT=3600 scripts/smoke_test.sh   # polls http://127.0.0.1:${PORT:-8000} for up to an hour
```

- 检查:最后一行是 `PASS`。
- 这个脚本不发送 API key。如果用户打开了密钥认证,它会在 `/v1/models` 处失败;改为手动检查:
  - `curl -s -H "Authorization: Bearer $SPLASH_API_KEY" http://127.0.0.1:${PORT:-8000}/v1/models`。
- 告诉用户对话页面位于 `http://127.0.0.1:${PORT:-8000}`。
- 请用户在模型回答时留意活动监视器(Activity Monitor)中的内存压力。
  - 如果变为黄色或红色:停止服务器,把 `MAX_MEMORY` 调低 2 到 4G 并重启([04,内存压力](docs/04-troubleshooting.md#内存压力))。

## 第 5 步:连接编程智能体

自动化 [01 Step 8](docs/01-setup-step-by-step.md#第-8-步连接智能体与应用)。第 3 步的服务器必须在运行。

```bash
splash claude     # Claude Code
splash codex      # Codex CLI
splash opencode   # OpenCode
splash hermes     # Hermes agent
splash pi         # pi
```

- 每个智能体都必须先安装好:安装命令参见 [01,编程智能体](docs/01-setup-step-by-step.md#编程智能体)。
- Hermes:`splash hermes` 会写入其配置文件;需要添加 [01,Hermes 压缩](docs/01-setup-step-by-step.md#hermes-压缩) 中的压缩配置块。手动配置参见 [configs/hermes-config.yaml](configs/hermes-config.yaml)。
- 其他兼容 OpenAI 的工具([01,其他兼容 OpenAI 的工具](docs/01-setup-step-by-step.md#任何其他兼容-openai-的工具))。
- 把智能体的上下文长度设为对应档位的 `--max-context`([02,选择你的档位](docs/02-tiers-32-48-64-128.md#选择你的档位))。`splash` 启动器会自动完成这一步。

## llama.cpp 分支(M1/M2 或 macOS 低于 26.4)

当 preflight 退出码为 `3` 时,用这部分代替第 2 到 4 步。相关命令和设置参见 [03,llama.cpp](docs/03-alternatives.md#llamacpp)。

1. `command -v brew` 必须成功(否则停止,同第 2 步)。然后执行 `brew install llama.cpp`,并检查 `llama-server --version`。
2. 在之后整个流程使用的 shell 中执行 `export PORT=8080`(或用户指定的端口)。
3. 确认可用磁盘空间(preflight 会打印出来)装得下适合用户内存的 GGUF 文件;文件大小见 [Unsloth 仓库页面](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF/tree/main)。preflight 的 70GB 这个数字是针对 Splash 的。
4. 按照 [03,llama.cpp](docs/03-alternatives.md#llamacpp) 中的说明下载 GGUF 文件并启动 `llama-server`,并做以下更改:
   - 用 `--port "$PORT"` 代替 `--port 8080`。
   - 添加适合用户内存的 [03,上下文大小](docs/03-alternatives.md#上下文大小--ctx-size) 中的 `--ctx-size`。
   - 像第 3 步一样在后台运行并记录日志:`nohup llama-server ... > ~/llama.log 2>&1 &`。
5. 冒烟测试:`WAIT=3600 scripts/smoke_test.sh`。检查:最后一行是 `PASS`。
6. 第 5 步的 `splash` 启动器不可用:用 base URL `http://127.0.0.1:$PORT/v1` 连接智能体,并把智能体的上下文长度设为你使用的 `--ctx-size`。

## 第 6 步:向用户报告

- 芯片、内存、档位,以及使用的 `splash_start.sh` 命令行(或 `llama-server` 命令)。
- Splash 或 llama.cpp 的版本。
- 冒烟测试结果和耗时。
- 任何警告(磁盘、内存压力)。

## 可选

- 韩文或其他非英语回答:[04,汉字问题](docs/04-troubleshooting.md#回答中出现汉字)。
- 各档位更快或更高质量的设置:[02](docs/02-tiers-32-48-64-128.md)。
- 停止服务器:`kill "$(cat ~/splash.pid)"`([01 Step 9](docs/01-setup-step-by-step.md#第-9-步日常使用))。
- 测量速度:[01 Step 10](docs/01-setup-step-by-step.md#第-10-步基准测试-可选) 和 [benchmarks,自己运行](benchmarks/README.md#5-自己运行)。
- 卸载:[01 Step 11](docs/01-setup-step-by-step.md#第-11-步卸载)。在把任何内容移到废纸篓之前,先询问用户。

---

返回 [Mac 上的 Qwen4-35B-A3B](README.md)。
