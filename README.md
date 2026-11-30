<div align="center">

<img src="assets/logo.svg" width="96" height="96" alt="AGY-Band" />

# AGY-Band

**Antigravity 输入框增强插件**

把上下文占用、缓存命中与 5h / 7d 额度收进输入框底栏<br>右侧留一枚一键呼叫 Codex 的快捷按钮

<!-- plugin-badges:start -->
<p>
  <a href="https://github.com/JetsonChan/agy-band/releases"><img src="https://img.shields.io/github/v/release/JetsonChan/agy-band?style=flat-square&label=Release&color=2563eb" alt="Release" /></a>
  <a href="https://github.com/JetsonChan/agy-band/actions/workflows/ci.yml"><img src="https://img.shields.io/github/actions/workflow/status/JetsonChan/agy-band/ci.yml?style=flat-square&label=CI" alt="CI" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/JetsonChan/agy-band?style=flat-square&color=16a34a" alt="MIT License" /></a>
  <img src="https://img.shields.io/badge/Antigravity-2.33%2B-0f172a?style=flat-square" alt="Antigravity 2.33+" />
  <img src="https://img.shields.io/badge/Platform-macOS%20%7C%20Windows%20%7C%20Linux-475569?style=flat-square" alt="macOS / Windows / Linux" />
</p>
<!-- plugin-badges:end -->

[安装](#安装) · [底栏状态](#底栏状态) · [一键呼叫 Codex](#一键呼叫-codex) · [顺手的小功能](#顺手的小功能) · [设置](#设置) · [数据与卸载](#数据与卸载) · [致谢](#致谢)

<!-- 主视觉截图，补图后取消注释（docs/images/hero.png）
<br>
<img src="docs/images/hero.png" width="880" alt="AGY-Band：Antigravity 输入框底栏的上下文点阵、缓存命中率、5h / 7d 额度条与 Codex 快捷按钮" />
-->

</div>

---

## 安装

需要 Antigravity 2.33 及以上版本，以及 Node.js `>= 22.13`（若未单独安装 Node.js，只要启动过一次 Antigravity，脚本会自动复用客户端内置的 `agy-node`）。

**macOS / Linux**

```sh
curl -fsSL https://raw.githubusercontent.com/JetsonChan/agy-band/main/get.sh | sh
```

**Windows（PowerShell）**

```powershell
irm https://raw.githubusercontent.com/JetsonChan/agy-band/main/get.ps1 | iex
```

脚本会下载最新 Release 的压缩包，核对 `.sha256` 后完成安装，不会强行关闭正在运行的 Antigravity。装完后重新打开客户端，输入框底栏出现状态条即可。

> **macOS 提示**：从原图标冷启动时，插件会带着调试参数自动重启一次 Antigravity。如果想省掉这一次重启，安装时加上 `--launcher` 参数，或之后在设置底部点「macOS 一次直启图标 → 创建」，会在 `~/Applications` 生成一个直启图标（随时可删）：
>
> ```sh
> curl -fsSL https://raw.githubusercontent.com/JetsonChan/agy-band/main/get.sh | sh -s -- --launcher
> ```

<details>
<summary>其他方式：手动下载 ZIP / 让 Agent 代装</summary>

- **手动安装**：从 [Releases](https://github.com/JetsonChan/agy-band/releases) 下载 `agy-band-v*.zip`，解压后在目录内运行 `sh ./install.sh`（Windows 运行 `powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1`）。
- **让 Agent 代装**：详见 [docs/INSTALL_AGENT.md](docs/INSTALL_AGENT.md)，也可以直接把下面这段发给 Antigravity 或 Codex：

> 请帮我安装 AGY-Band：https://github.com/JetsonChan/agy-band 。先阅读 README.md 和 docs/INSTALL_AGENT.md，使用项目提供的统一安装器安装。保留其他插件、账户设置和聊天记录，不要强制退出当前客户端。安装后核对版本并告诉我结果；需要重启时最后提醒我。

</details>

**更新**：重新跑一遍上面的安装命令即可，个人设置会保留。

## 底栏状态

不改侧栏，也不占顶部栏，只把日常最常看的三项信息放到输入框底栏：

- **上下文点阵**：用 `2×5` 点阵实时显示当前对话的上下文占用；点开弹窗可看各部分 token 拆解与压缩次数。
- **缓存命中率**：显示本步的缓存复用比例，点开查看命中明细。
- **5h / 7d 额度条**：直接看到两个周期的额度进度；弹窗支持「已用 / 剩余」一键切换，底栏会跟着同步变化。

底栏提供「流光」和「纯色」两套配色，四项指标都可以按习惯单独开关。

<!-- 截图补齐后取消注释（文件放在 docs/images/）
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
-->

## 一键呼叫 Codex

底栏最右侧有一枚圆形 GPT 按钮，用来在当前对话里随手把一件事交给本机 Codex CLI 处理（内置 `find-codex` Skill）：

1. **输入框有字**：直接把你写的那句话作为任务；**输入框为空**：Agent 会结合当前上下文列出 2～3 个候选任务供你点选。
2. **启动前确认**：每次都会先让你确认一次模型和推理档位，确认后才在后台开跑。
3. **不污染当前上下文**：Codex 在后台异步运行，只有发起任务的那个会话按钮外圈会亮起细弧；它的过程日志写进本地文件，跑完后细弧熄灭，再由当前 Agent 把最终结论读回对话。

> 该功能为可选项，需要本机已安装 Python 3 以及已登录且在 `PATH` 中的官方 `codex` CLI（做代码审查另需 Git）。没装 Codex 不影响其他功能，也可以在设置里把这枚按钮关掉。

<!-- 截图补齐后取消注释
<p align="center">
  <img src="docs/images/codex-button.png" width="60%" alt="底栏右侧的 Codex 快捷按钮与运行态细弧" /><br>
  <sub>Codex 后台运行期间，按钮外圈亮起细弧</sub>
</p>
-->

## 顺手的小功能

- **长文本自动转 `.txt` 附件**（常驻）：往输入框粘贴超过 2000 字符的内容时，自动收成 `.txt` 附件，不再把输入框撑爆。
- **大文件自动转引用**（常驻）：拖入超过 20 MB 的本地文件时，自动转为原生文件引用。
- **工作时边框流光**（默认关闭）：Agent 干活时在输入框边缘亮起一圈细流光，结束就淡出停止渲染。内置 6 套配色、速度滑条和一键预览。

<!-- 截图补齐后取消注释
<p align="center">
  <img src="docs/images/border-beam.webp" width="60%" alt="Agent 运行时的输入框边框流光" /><br>
  <sub>工作时输入框边框流光</sub>
</p>
-->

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

AGY-Band 通过本机调试接口挂载在客户端内部，不修改 Antigravity 安装文件；上下文与用量数据只读解析自本机数据库与会话记录，不额外发送模型请求。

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

AGY-Band 离不开以下开源项目：

- **[WhiteBr1ck/agy-powertools](https://github.com/WhiteBr1ck/agy-powertools)**（MIT）：本项目的插件骨架、安装卸载生命周期、原生 UI 注入与 sidecar 机制源自该项目，并在此基础上做了大幅裁剪与重构。
- **[JetsonChan/CC-Usage-Band](https://github.com/JetsonChan/CC-Usage-Band)**（MIT）：底栏「上下文 / 缓存命中 / 5h·7d 额度」的信息组织与视觉形态来自该项目。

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
