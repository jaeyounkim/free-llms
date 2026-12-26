# 第 4 部分:编程智能体与应用

写给已经跑起服务器的新用户:如何把编程智能体、其他应用,或你自己的 Python 代码连接到服务器,以及关于每一种需要了解的事。

- **Checked:** 12/17.

## 开始之前

让第 3 部分的服务器继续在 Terminal 标签页 1 中运行,这里使用标签页 2。快速确认 API 是否响应:运行 `curl -s http://127.0.0.1:8000/v1/models`,会打印出包含模型 id 的 JSON。记下这个 id,应用会需要它。

这一部分的全部内容,就是把 [01,第 8 步:连接智能体与应用](../../docs/01-setup-step-by-step.md#第-8-步连接智能体与应用)用故事的方式讲一遍。命令都在那份文档里。

## 一条命令搞定编程智能体

这一步就像变魔术一样。Splash 为每个受支持的智能体提供启动器:Claude Code、Codex CLI、OpenCode、Hermes 和 pi。你只需安装一次智能体,然后用 `splash claude`、`splash codex` 等命令启动。启动器会让智能体指向你的本地服务器,并把它的上下文长度设置为你所在档位对应的值,不需要再配置别的。参数会原样传递,所以 `splash codex resume --last` 也能正常工作。

- 安装命令和启动器细节:[01,编程智能体](../../docs/01-setup-step-by-step.md#编程智能体)。
- **上下文:** 根据 Splash 的性能文档,编程智能体需要约 100K token 的上下文,而每个档位至少提供 128K([01,编程智能体](../../docs/01-setup-step-by-step.md#编程智能体))。
- **让 Claude Code 对接 Splash 以外的服务器**,比如 llama.cpp 或 LM Studio:[Mac 最佳实践,将 Claude Code 连接到本地服务器](../../docs/mac-best-practices.md#将-claude-code-连接到本地服务器)。

当智能体打开时没有连接错误,并且能在标签页 1 持续运行的同时回答一个提示,就说明它工作正常了。

## Hermes 与很长的会话

很长的 Hermes 会话可能会把上下文填满。在它的 Splash 配置中加入一个压缩阈值,可以让它在那之前就开始做摘要。来源视频的主讲人在一台 64GB 的 Mac 上把这个值设为 0.8,让摘要正好在内存缓存用尽之前开始;内存更小的 Mac 使用更低的值。要添加的配置块和各档位对应的值:[01,Hermes 压缩](../../docs/01-setup-step-by-step.md#hermes-压缩)。

## 任何其他兼容 OpenAI 的应用

大多数聊天应用和编辑器插件都能与兼容 OpenAI 的服务器通信。把 base URL 设为 `http://127.0.0.1:8000/v1`,model 设为 `/v1/models` 返回的 id。如果某个应用坚持要填 API key,只要你没有开启身份验证,填任意字符串都可以([01,任何其他兼容 OpenAI 的工具](../../docs/01-setup-step-by-step.md#任何其他兼容-openai-的工具))。

来自同一节的三个习惯,能帮你省去后面的麻烦:

- **让每次请求的开头部分保持一致**(系统提示词、工具列表,然后才是对话内容)。只有开头一致时,Splash 才会复用之前的工作。
- **工具参数格式有误?** 把该工具标记为 `"strict": true`,Splash 就会强制让它的参数符合 schema。
- **关闭思考(thinking)** 需要在每次请求中都带上 `reasoning_effort: "off"` 以及 Qwen 的非思考采样设置;服务器的默认值是为思考模式准备的([01,启动脚本设置的参数](../../docs/01-setup-step-by-step.md#启动脚本设置的参数))。

## 让它只留在你的 Mac 上

Splash 只监听 `127.0.0.1`,除非你自己设置,否则没有 API key。保持这个状态。要从另一台电脑使用它,SSH 隧道比向你的网络开放端口更安全。每个引擎的默认设置,以及安全共享的方法:[Mac 最佳实践,隐私与认证](../../docs/mac-best-practices.md#隐私与认证)。

## 从你自己的 Python 调用

macOS 自带的 Python 3.9 对当前的 `openai` 包来说太旧了,所以指南会在一个小型虚拟环境中安装 Homebrew 版 Python,并运行一个简短脚本,让模型用两句话解释 MoE 模型。从 [01,用你自己的代码(Python)](../../docs/01-setup-step-by-step.md#用你自己的代码-python) 复制即可。要在不思考的情况下更快得到回答,在请求中加上 `reasoning_effort="off"`。

## 韩文或其他语言的回答

如果你用韩文或其他非英语语言工作,回答可能会偏向汉字。修复方法从最轻量的开始,见 [04,回答中出现汉字](../../docs/04-troubleshooting.md#回答中出现汉字);[第 6 部分](06-troubleshooting-and-alternatives.md)解释了为什么会这样。

## 如果出了问题

- **`curl` 无法访问 `/v1/models`:** 回到第 3 部分,确认标签页 1 仍在运行服务器。
- **某个智能体报告连接错误:** 用对应的 `splash` 启动器启动它,而不是直接打开。
- **Python 报告缺少 `openai`:** 重新运行 01 中的 `pip install openai` 这一行。
- **长时间的智能体会话出现循环或变慢:** 先看[第 5 部分](05-tuning-and-daily-use.md),再看[第 6 部分](06-troubleshooting-and-alternatives.md)。

现在,同一个服务器既服务你的智能体,也服务你的应用和你的代码。第 5 部分会把它变成日常习惯。

---

- **上一篇:** [第 3 部分:首次运行](03-first-run.md)
- **下一篇:** [第 5 部分:调优与日常使用](05-tuning-and-daily-use.md)
