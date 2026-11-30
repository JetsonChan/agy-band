<div align="center">

<img src="assets/logo.svg" width="96" height="96" alt="AGY-Band" />

# AGY-Band

**Your Antigravity Composer, Upgraded**

Antigravity 输入框增强插件<br>上下文与额度状态 · 一键呼叫 Codex · 输入效率增强

<!-- plugin-badges:start -->
<p>
  <a href="https://github.com/JetsonChan/agy-band/releases"><img src="https://img.shields.io/github/v/release/JetsonChan/agy-band?style=flat-square&label=Release&color=2563eb" alt="Release" /></a>
  <a href="https://github.com/JetsonChan/agy-band/actions/workflows/ci.yml"><img src="https://img.shields.io/github/actions/workflow/status/JetsonChan/agy-band/ci.yml?style=flat-square&label=CI" alt="CI" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/JetsonChan/agy-band?style=flat-square&color=16a34a" alt="MIT License" /></a>
  <img src="https://img.shields.io/badge/Antigravity-2.33%2B-0f172a?style=flat-square" alt="Antigravity 2.33+" />
  <img src="https://img.shields.io/badge/Platform-macOS%20%7C%20Windows%20%7C%20Linux-475569?style=flat-square" alt="macOS / Windows / Linux" />
</p>
<!-- plugin-badges:end -->

[安装](#安装) · [功能合规性](#功能合规性) · [输入框增强](#输入框增强) · [一键呼叫 Codex](#一键呼叫-codex) · [顺手的小功能](#顺手的小功能) · [设置](#设置) · [数据与卸载](#数据与卸载) · [致谢](#致谢)

<br>
<picture>
  <source media="(prefers-color-scheme: light)" srcset="docs/images/hero-light.png" />
  <source media="(prefers-color-scheme: dark)" srcset="docs/images/hero-dark.png" />
  <img src="docs/images/hero-dark.png" width="880" alt="AGY-Band：Antigravity 输入框底栏的上下文点阵、缓存命中率、5h / 7d 额度条与 Codex 快捷按钮" />
</picture>

</div>

---

## 安装

需要 Antigravity 2.33 及以上版本，以及 Node.js `>= 22.13`（若未单独安装 Node.js，只要启动过一次 Antigravity，脚本会自动复用客户端内置的 `agy-node`）。

### 方式一：让 Agent 代装（推荐）

直接把下面这段话发给 Antigravity，它会自动完成下载、校验与安装（详见 [docs/INSTALL_AGENT.md](docs/INSTALL_AGENT.md)）：

```text
请帮我安装 AGY-Band：https://github.com/JetsonChan/agy-band 。先阅读 README.md 和 docs/INSTALL_AGENT.md，使用项目提供的统一安装器安装。保留其他插件、账户设置和聊天记录，不要强制退出当前客户端。安装后核对版本并告诉我结果；需要重启时最后提醒我。
```

### 方式二：macOS / Linux 一键安装

```sh
curl -fsSL https://raw.githubusercontent.com/JetsonChan/agy-band/main/get.sh | sh
```

> **macOS 提示**：从原图标冷启动时，插件会带着本地调试参数自动重启一次 Antigravity。如果想省掉这一次重启，安装时加上 `--launcher` 参数，或之后在设置底部点「macOS 一次直启图标 → 创建」，会在 `~/Applications` 生成一个直启图标（随时可删）：
>
> ```sh
> curl -fsSL https://raw.githubusercontent.com/JetsonChan/agy-band/main/get.sh | sh -s -- --launcher
> ```

### 方式三：Windows（PowerShell）一键安装

```powershell
irm https://raw.githubusercontent.com/JetsonChan/agy-band/main/get.ps1 | iex
```

脚本会自动拉取最新 Release 压缩包并校验 `.sha256`，安装过程不会强制关闭正在运行的 Antigravity。装完后重新打开客户端，输入框底栏出现状态条即生效。

<details>
<summary>手动下载 ZIP 安装 / 更新</summary>

- **手动安装**：从 [Releases](https://github.com/JetsonChan/agy-band/releases) 下载 `agy-band-v*.zip`，解压后在目录内运行 `sh ./install.sh`（Windows 运行 `powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1`）。
- **更新**：重新执行上面的任意一种安装方式即可覆盖升级，个人设置会保留。

</details>

## 功能合规性

AGY-Band 的工作方式完全在本机闭环，不会进行任何客户端改动，仅基于本地调试端口工作，不会进行任何远程遥测或 API 调用：

- **基于本地调试端口挂载，不改客户端文件**：通过 Antigravity 本机的本地调试窗口将界面挂载到输入框区域，不修改、不反编译、不替换任何客户端安装包或程序文件。
- **不调远程或第三方 API 查额度**：上下文占用、缓存命中率以及 5h / 7d 用量，全部只读解析自本机 Antigravity 的本地数据库与会话记录——不会额外替你的账号发起任何远程请求，也不经过第三方中转服务，避免异常请求触发风控。
- **数据完全隔离，随时干净还原**：插件配置与缓存存放在独立的本地目录，不改动原生聊天记录、账号登录态和工作区；卸载后客户端即恢复原状。

## 输入框增强

AGY-Band 把最常用的上下文与额度信息直接放进输入框底栏，抬眼就能看清当前对话状态，不用切出去翻面板：

- **上下文点阵**：用 `2×5` 点阵实时显示当前对话的上下文占用，点开弹窗可看各部分 token 拆解与压缩次数。
- **缓存命中率**：显示本步的缓存复用比例，点开查看命中明细。
- **5h / 7d 额度条**：直观展示两个周期的额度进度；弹窗支持「已用 / 剩余」一键切换，底栏会跟着同步变化。

底栏提供「流光」和「纯色」两套配色，四项指标都可以按习惯单独开关。

<p align="center">
  <img src="docs/images/popover-context.png" width="48%" alt="上下文点阵与分类拆解弹窗" />
  <img src="docs/images/popover-quota.png" width="48%" alt="5h / 7d 额度条与已用/剩余切换" /><br>
  <sub>左：上下文拆解 · 右：5h / 7d 额度</sub>
</p>
<p align="center">
  <img src="docs/images/popover-cache.png" width="48%" alt="缓存命中率明细弹窗" />
  <img src="docs/images/settings.png" width="48%" alt="AGY-Band 设置浮窗" /><br>
  <sub>左：缓存命中明细 · 右：设置浮窗</sub>
</p>

## 一键呼叫 Codex

底栏最右侧有一枚圆形 GPT 按钮，用来在当前对话里随手把一件事交给本机 Codex CLI 处理（内置 `find-codex` Skill）：

1. **输入框有字**：直接把你写的那句话作为任务；**输入框为空**：Agent 会结合当前上下文列出 2～3 个候选任务供你点选。
2. **启动前确认**：每次都会先让你确认一次模型和推理档位，确认后才在后台开跑。
3. **不污染当前上下文**：Codex 在后台异步运行，只有发起任务的那个会话按钮外圈会亮起细弧；它的过程日志写进本地文件，跑完后细弧熄灭，再由当前 Agent 把最终结论读回对话。

> 该功能为可选项，需要本机已安装 Python 3 以及已登录且在 `PATH` 中的官方 `codex` CLI（做代码审查另需 Git）。没装 Codex 不影响其他功能，也可以在设置里把这枚按钮关掉。

<p align="center">
  <img src="docs/images/codex-ask-task.png" width="720" alt="第 1 步：空输入框触发时的上下文候选任务提问卡" /><br>
  <sub>① 空输入框触发：结合当前上下文列出候选任务，也可自定义输入</sub>
</p>
<p align="center">
  <img src="docs/images/codex-ask-model.png" width="720" alt="第 2 步：启动前的模型与推理档位确认卡" /><br>
  <sub>② 启动前确认：选择本次调用的模型与推理档位</sub>
</p>
<p align="center">
  <img src="docs/images/codex-button.webp" width="720" alt="第 3 步：底栏右侧 Codex 快捷按钮的运行态细弧动效" /><br>
  <sub>③ 后台异步运行：仅发起任务的当前会话按钮亮起单色细弧，完成后自动熄灭并回收结论</sub>
</p>

## 顺手的小功能

- **长文本自动转 `.txt` 附件**（常驻）：往输入框粘贴超过 2000 字符的内容时，自动收成 `.txt` 附件，不再把输入框撑爆。
- **大文件自动转引用**（常驻）：拖入超过 20 MB 的本地文件时，自动转为原生文件引用。
- **工作时边框流光**（默认关闭）：Agent 干活时在输入框边缘亮起一圈细流光，结束就淡出停止渲染。内置 6 套配色、速度滑条和一键预览。

<p align="center">
  <img src="docs/images/border-beam.webp" width="840" alt="Agent 运行时的输入框边框流光" /><br>
  <sub>工作时输入框边框流光（Gemini 配色）</sub>
</p>

## 设置

点底栏左侧的 **`AGY-Band · Setting`** 打开设置浮窗，改动即时生效：

| 分组 | 选项 | 说明 |
| :--- | :--- | :--- |
| 组件开关 | 上下文点阵 / 缓存命中率 / 5h 额度条 / 7d 额度条 | 各自独立开关，默认全开 |
| 主题色 | 流光 / 纯色 | 底栏配色，默认流光 |
| Codex 按钮 | 开关 | 显示或隐藏底栏右侧的 GPT 按钮，默认开 |
| 输入框流光 | 开关 / 配色 / 速度 | 6 套配色，速度 `0.25x`–`2.00x`，支持一键预览，默认关 |
| macOS 直启图标 | 创建 / 访达 / 删除 | 仅 macOS 显示 |
| 恢复默认 | — | 回到初始配置 |

## 数据与卸载

| 路径 | 用途 |
| :--- | :--- |
| `~/.gemini/config/plugins/agy-band/` | 插件文件与运行时脚本 |
| `~/.gemini/antigravity/plugin_data/agy-band/` | 个人设置、额度缓存与 Codex 运行心跳 |
| `~/.agents/skills/find-codex/` | 内置 `find-codex` Skill（检测到本地修改时自动保留不覆盖） |

**卸载**（保留原生聊天记录、工作区与你改过的 Skill；加 `--keep-settings` 可保留个人设置）：

```sh
# macOS / Linux
sh ~/.gemini/config/plugins/agy-band/uninstall.sh
```

```powershell
# Windows (PowerShell)
powershell -NoProfile -ExecutionPolicy Bypass -File "$HOME\.gemini\config\plugins\agy-band\uninstall.ps1"
```

<details>
<summary>常见问题：装完没看到底栏？</summary>

1. 先完全退出并重新打开一次 Antigravity，安装过程不会替你重启客户端。
2. macOS 从原图标冷启动时会自动重启一次，稍等几秒即可。
3. 仍然没有时，点开 `AGY-Band · Setting` 看看是不是把组件全关了，或者点「恢复默认」。

</details>

## 致谢

感谢 **[WhiteBr1ck/agy-powertools](https://github.com/WhiteBr1ck/agy-powertools)**（MIT）——本项目的插件骨架、安装卸载生命周期、原生 UI 注入与 sidecar 机制均源自该项目，并在此基础上做了大幅裁剪与重构。

底栏的视觉设计与信息排布基于我的另一个 Claude Code 项目 **[CC-Usage-Band](https://github.com/JetsonChan/CC-Usage-Band)**，如果你也在用 Claude Code 欢迎一起试试。

## 许可证

[MIT](LICENSE) © AGY-Band contributors，完整保留上游版权声明。

<!-- 后续 Star 稳定后再打开
## Star 趋势

<p align="center">
  <a href="https://www.star-history.com/#JetsonChan/agy-band&Date">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/svg?repos=JetsonChan/agy-band&type=Date&theme=dark" />
      <source media="(prefers-color-scheme: light)" srcset="https://api.star-history.com/svg?repos=JetsonChan/agy-band&type=Date" />
      <img src="https://api.star-history.com/svg?repos=JetsonChan/agy-band&type=Date" width="80%" alt="AGY-Band Star History" />
    </picture>
  </a>
</p>
-->
