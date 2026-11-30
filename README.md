# AGY-Band

**Antigravity 2.0 输入框轻量化增强插件。** 只做输入框这一件事：把上下文、缓存命中、5h / 7d 额度收进底栏一条细带，并提供一键呼叫 Codex 的快捷按钮。

## 功能

1. **上下文点阵、缓存命中与 5h/7d 额度条**：在输入框底栏以统一 `12px` 网格实时查看上下文占用（`2×5` 扫光点阵 + 分类拆解弹窗）、本步缓存复用率（专属缓存弹窗），以及 `5h / 7d` 扫光额度条（弹窗支持「已用 / 剩余」一键切换，与底栏同步联动）。支持 **流光 / 纯色** 两套主题色。
2. **一键呼叫 Codex（内置 `find-codex` Skill）**：底栏最右侧提供圆形 GPT 快捷按钮，一键触发当前会话调用 `/find-codex`（空输入框时自动基于上下文弹提问卡确认任务，调用前强制确认模型）；Codex 在后台异步工作时，仅发起任务的当前会话按钮外圈亮起简洁单色细弧，完成后自动熄灭并由当前 Agent 回收结果。
3. **输入效率增强（默认常驻开启）**：粘贴超过 2000 字符的长文本自动折叠为 `.txt` 附件；拖入超过 20 MB 的本地文件自动转为原生文件引用。
4. **工作时输入框流光**：Agent 运行时在输入框边框渲染轻量 WebGL SDF 流光，结束后淡出并停止渲染（空闲零占用），支持 6 套配色、速度滑条与一键预览。

所有开关与外观选项均收拢在输入框底栏左侧的 **`AGY-Band · Setting` 极简设置浮窗** 内，不占用侧栏和顶部栏。

## 环境要求

- **插件安装与运行**：Node.js `>= 22.13`（或已安装并启动过一次 Antigravity，脚本会自动回退客户端自带的 `agy-node`），零第三方 npm 依赖。
- **Codex 快捷按钮（可选功能）**：需本机已安装 **Python 3**（`python3` / Windows `python`）以及已登录且在 `PATH` 中的官方 **Codex CLI**（`codex`）；执行代码审查（`review`）时另需 **Git**。若未安装 Codex CLI，其余输入框功能不受影响，也可在设置中关闭该按钮。

## 一键安装

### macOS / Linux

```sh
curl -fsSL https://raw.githubusercontent.com/JetsonChan/agy-band/main/get.sh | sh
```

macOS 可选附加 `--launcher` 在 `~/Applications` 生成一次直启图标（零冷启动重启）：

```sh
curl -fsSL https://raw.githubusercontent.com/JetsonChan/agy-band/main/get.sh | sh -s -- --launcher
```

### Windows (PowerShell)

```powershell
irm https://raw.githubusercontent.com/JetsonChan/agy-band/main/get.ps1 | iex
```

> 安装脚本会自动拉取最新 Release 的 ZIP 与 `.sha256` 校验并安装，完成后清理临时目录。
> **macOS 零重启提示**：默认不强行创建第二个应用图标；如需冷启动一步直达、跳过自动重启，可在安装时加 `--launcher`，或在 `AGY-Band · Setting` 最底部点击 **「macOS 一次直启图标 → 创建」**（随时可一键删除）。

### 卸载

```sh
# macOS / Linux（加 --keep-settings 保留配置）
sh ~/.gemini/config/plugins/agy-band/uninstall.sh
```

```powershell
# Windows (PowerShell)
powershell -NoProfile -ExecutionPolicy Bypass -File "$HOME\.gemini\config\plugins\agy-band\uninstall.ps1"
```

<details>
<summary>备选：手动下载 ZIP 安装 / 让 Agent 代装</summary>

从 [Releases](https://github.com/JetsonChan/agy-band/releases) 下载 `agy-band-v*.zip` 解压后在目录内执行 `sh ./install.sh`（Windows 执行 `powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1`）。

或详见 [docs/INSTALL_AGENT.md](docs/INSTALL_AGENT.md)，直接复制以下提示词发给 Antigravity / Codex：

> 请帮我安装 AGY-Band：https://github.com/JetsonChan/agy-band 。先阅读 README.md 和 docs/INSTALL_AGENT.md，使用项目提供的统一安装器安装。保留其他插件、账户设置和聊天记录，不要强制退出当前客户端。安装后核对版本并告诉我结果；需要重启时最后提醒我。

</details>

## 数据目录与归属

| 路径 | 用途 |
| --- | --- |
| `~/.gemini/config/plugins/agy-band/` | 已安装的插件文件与运行时脚本 |
| `~/.gemini/antigravity/plugin_data/agy-band/` | 插件配置、额度缓存与 Codex 运行心跳 |
| `~/.agents/skills/find-codex/` | 自动同步的内置 `find-codex` Skill（若检测到已有自定义版本或本地修改，会自动保留不覆盖） |

## 致敬与来源

AGY-Band 站在以下项目的肩膀上，感谢它们的作者：

- **[WhiteBr1ck/agy-powertools](https://github.com/WhiteBr1ck/agy-powertools)**（MIT）：Antigravity 原生界面增强插件。本项目的插件骨架、安装 / 卸载生命周期、原生 UI 注入与 sidecar 机制源自该项目，并在此基础上做了大幅裁剪与重构。
- **[JetsonChan/CC-Usage-Band](https://github.com/JetsonChan/CC-Usage-Band)**（MIT）：Claude Code 输入框上方的 usage-band。底栏「上下文 / 缓存命中 / 5h·7d 额度」的信息结构与视觉形态来自该项目。

## 协议

MIT License，详见 [LICENSE](LICENSE)。保留上游版权声明。
