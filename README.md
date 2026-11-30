<div align="center">

<img src="assets/logo.svg" width="96" height="96" alt="AGY-Band" />

# AGY-Band

**Antigravity 2.33+ 输入框轻量化增强插件**

上下文占用 · 缓存命中 · 5h / 7d 额度，收进输入框底栏一条细带；再给 Codex 留一枚一键呼叫按钮

<!-- plugin-badges:start -->
<p>
  <a href="https://github.com/JetsonChan/agy-band/releases"><img src="https://img.shields.io/github/v/release/JetsonChan/agy-band?style=flat-square&label=Release&color=2563eb" alt="Release" /></a>
  <a href="https://github.com/JetsonChan/agy-band/actions/workflows/ci.yml"><img src="https://img.shields.io/github/actions/workflow/status/JetsonChan/agy-band/ci.yml?style=flat-square&label=CI" alt="CI" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/JetsonChan/agy-band?style=flat-square&color=16a34a" alt="MIT License" /></a>
  <img src="https://img.shields.io/github/stars/JetsonChan/agy-band?style=flat-square&color=facc15" alt="GitHub Stars" />
  <img src="https://img.shields.io/badge/Antigravity-2.33%2B-0f172a?style=flat-square" alt="Antigravity 2.33+" />
  <img src="https://img.shields.io/badge/Node.js-%3E%3D22.13-339933?style=flat-square" alt="Node.js >= 22.13" />
  <img src="https://img.shields.io/badge/Platform-Windows%20%7C%20macOS%20%7C%20Linux-475569?style=flat-square" alt="Windows / macOS / Linux" />
</p>
<!-- plugin-badges:end -->

<p>
  <a href="#功能">功能</a> ·
  <!-- <a href="#界面预览">界面预览</a> · -->
  <a href="#快速开始">快速开始</a> ·
  <a href="#设置">设置</a> ·
  <a href="#常见问题">常见问题</a> ·
  <a href="#致敬与来源">致谢</a>
</p>

<!-- 主视觉截图，文件放在 docs/images/hero.png
<img src="docs/images/hero.png" alt="AGY-Band 效果：Antigravity 输入框底栏的上下文点阵、缓存命中率与 5h / 7d 额度条" width="880" />
-->

</div>

---

**AGY-Band** 是 [Antigravity 2.33+](https://antigravity.google/) 的输入框增强插件。它只做输入框这一件事：不占侧栏、不占顶部栏，把 **上下文占用、缓存命中率、5h / 7d 额度** 收进输入框底栏一条细带，并在最右侧放一枚 **一键呼叫 Codex** 的快捷按钮。零第三方 npm 依赖，装完即用。

> [!TIP]
> 想让 Agent 代装？把 [docs/INSTALL_AGENT.md](docs/INSTALL_AGENT.md) 里的提示词直接发给 Antigravity 或 Codex 即可。

## 功能

| 功能 | 说明 | 默认 |
| --- | --- | :---: |
| 🟦 **上下文点阵** | `2×5` 扫光点阵实时显示上下文占用，弹窗按分类拆解用量，并显示压缩次数 | 开 |
| 🎯 **缓存命中率** | 本步缓存复用率，弹窗查看明细 | 开 |
| 📊 **5h / 7d 额度条** | 扫光额度条，弹窗支持「已用 / 剩余」一键切换，并与底栏同步联动 | 开 |
| 🤖 **一键呼叫 Codex** | 底栏最右侧的圆形 GPT 按钮，一键让本机 Codex CLI 在后台跑一个任务，并把结论带回当前会话 | 开 |
| 📎 **长文本自动转附件** | 粘贴超过 2000 字符的长文本，自动折叠为 `.txt` 附件 | 常驻 |
| 🗂️ **大文件自动转引用** | 拖入超过 20 MB 的本地文件，自动转为原生文件引用 | 常驻 |
| ✨ **工作时输入框流光** | Agent 运行时在输入框边框渲染轻量 WebGL SDF 流光，结束后淡出并停止渲染（空闲零占用）；6 套配色、速度滑条与一键预览 | 关 |

底栏组件支持 **流光 / 纯色** 两套主题色。所有开关与外观选项都收拢在底栏左侧的 **`AGY-Band · Setting`** 设置浮窗里，见[设置](#设置)。

<!-- 截图补齐后取消注释（文件放在 docs/images/，文件名与下方 src 保持一致）
## 界面预览

<table>
  <tr>
    <th width="50%">上下文点阵 · 分类拆解</th>
    <th width="50%">5h / 7d 额度 · 已用 / 剩余切换</th>
  </tr>
  <tr>
    <td><img src="docs/images/popover-context.png" alt="上下文点阵与分类拆解弹窗" width="100%" /></td>
    <td><img src="docs/images/popover-quota.png" alt="5h / 7d 额度条与额度弹窗" width="100%" /></td>
  </tr>
  <tr>
    <th>缓存命中明细</th>
    <th>一键呼叫 Codex（运行中亮起细弧）</th>
  </tr>
  <tr>
    <td><img src="docs/images/popover-cache.png" alt="缓存命中率与明细弹窗" width="100%" /></td>
    <td><img src="docs/images/codex-button.png" alt="Codex 快捷按钮" width="100%" /></td>
  </tr>
  <tr>
    <th>AGY-Band · Setting 设置浮窗</th>
    <th>工作时输入框流光（6 套配色）</th>
  </tr>
  <tr>
    <td><img src="docs/images/settings.png" alt="AGY-Band 设置浮窗" width="100%" /></td>
    <td><img src="docs/images/border-beam.webp" alt="工作时输入框边框流光" width="100%" /></td>
  </tr>
</table>
-->

## 快速开始

### 环境要求

| 项目 | 要求 |
| --- | --- |
| 客户端 | Antigravity 2.33 及以上版本（Windows / macOS / Linux） |
| 运行时 | Node.js `>= 22.13`；或已安装并启动过一次 Antigravity，安装脚本会自动回退到客户端自带的 `agy-node` |
| 依赖 | 零第三方 npm 依赖 |
| Codex 快捷按钮（可选） | Python 3（`python3` / Windows `python`）与已登录且在 `PATH` 中的官方 Codex CLI（`codex`）；执行代码审查另需 Git |

### 一键安装

**macOS / Linux**

```sh
curl -fsSL https://raw.githubusercontent.com/JetsonChan/agy-band/main/get.sh | sh
```

**Windows（PowerShell）**

```powershell
irm https://raw.githubusercontent.com/JetsonChan/agy-band/main/get.ps1 | iex
```

安装脚本会拉取最新 Release 的 ZIP，校验 `.sha256` 后安装，并清理临时目录。安装过程不会关闭正在运行的 Antigravity。

### 重新打开 Antigravity

装完后重新打开 Antigravity，输入框底栏出现细带即安装成功，无需任何配置。

> [!NOTE]
> **macOS 零重启直启（可选）**：从原来的图标冷启动时，插件会自动带着所需参数重启一次 Antigravity。想跳过这一次重启，可以在安装时追加 `--launcher`，或之后在 `AGY-Band · Setting` 最底部点击 **「macOS 一次直启图标 → 创建」**，在 `~/Applications` 生成一枚一步直达的启动图标（随时可删）。
>
> ```sh
> curl -fsSL https://raw.githubusercontent.com/JetsonChan/agy-band/main/get.sh | sh -s -- --launcher
> ```

### 更新与卸载

```sh
# 更新：重新执行上面的一键安装命令即可，个人设置会保留

# 卸载（macOS / Linux），加 --keep-settings 可保留个人设置
sh ~/.gemini/config/plugins/agy-band/uninstall.sh
```

```powershell
# 卸载（Windows，PowerShell）
powershell -NoProfile -ExecutionPolicy Bypass -File "$HOME\.gemini\config\plugins\agy-band\uninstall.ps1"
```

<details>
<summary>备选：手动下载 ZIP 安装 / 让 Agent 代装</summary>

从 [Releases](https://github.com/JetsonChan/agy-band/releases) 下载 `agy-band-v*.zip` 解压后在目录内执行 `sh ./install.sh`（Windows 执行 `powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1`）。

或详见 [docs/INSTALL_AGENT.md](docs/INSTALL_AGENT.md)，直接复制以下提示词发给 Antigravity / Codex：

> 请帮我安装 AGY-Band：https://github.com/JetsonChan/agy-band 。先阅读 README.md 和 docs/INSTALL_AGENT.md，使用项目提供的统一安装器安装。保留其他插件、账户设置和聊天记录，不要强制退出当前客户端。安装后核对版本并告诉我结果；需要重启时最后提醒我。

</details>

## 设置

点击底栏左侧的 **`AGY-Band · Setting`** 打开设置浮窗，改动即时生效：

| 分组 | 选项 | 说明 |
| --- | --- | --- |
| 组件开关 | 上下文点阵 / 缓存命中率 / 5h 额度条 / 7d 额度条 | 四个组件单独开关 |
| 组件主题色 | 流光 / 纯色 | 底栏组件配色，默认「流光」 |
| Codex 快捷按钮 | 开关 | 是否显示底栏右侧的 GPT 按钮 |
| 工作时输入框流光 | 开关 + 配色 + 速度 | 配色 6 套：Gemini / 极光 / 炫彩 / 霓虹 / 主题 / 额度；速度 `0.25x`–`2.00x`；可一键预览。默认关闭 |
| macOS 一次直启图标 | 创建 / 访达 / 删除 | 仅 macOS 显示 |
| 恢复默认 | — | 一键回到默认设置 |

长文本转附件与大文件转引用是常驻能力，不提供开关。

## 工作方式

- **挂载方式**：通过本机调试接口挂载在 Antigravity 客户端内部，不改写客户端安装文件。
- **数据来源**：上下文与用量数据只读解析自本机 Antigravity 的本地数据库与会话记录；安装过程不发送模型请求。
- **独立插件 ID**：使用 `agy-band`，不覆盖上游 `agy-powertools`。

### 数据目录

| 路径 | 用途 |
| --- | --- |
| `~/.gemini/config/plugins/agy-band/` | 已安装的插件文件与运行时脚本 |
| `~/.gemini/antigravity/plugin_data/agy-band/` | 插件配置、额度缓存与 Codex 运行心跳 |
| `~/.agents/skills/find-codex/` | 自动同步的内置 `find-codex` Skill（检测到已有自定义版本或本地修改时自动保留，不覆盖） |

## 常见问题

<details>
<summary>装完没看到底栏？</summary>

1. 先**重新打开 Antigravity**，安装过程不会替你关闭客户端。
2. macOS 从原来的图标冷启动时会自动重启一次，稍候即可；之后想省掉这一步，可以创建「一次直启图标」并改用它启动。
3. 仍然不显示时，点开 `AGY-Band · Setting`，确认「组件开关」没有全部关闭，或直接点「恢复默认」。

</details>

<details>
<summary>没装 Codex CLI 会影响其他功能吗？</summary>

不会。上下文点阵、缓存命中率、额度条、输入效率增强与流光都不依赖 Codex。没有 `codex` 命令时只是这枚按钮不可用，也可以在设置里直接关掉。

</details>

<details>
<summary>点击 GPT 按钮后会发生什么？</summary>

1. 输入框为空时，Agent 会结合当前对话给出 2～3 个候选任务供你选择（也可以自己输入）；输入框里已有内容时，那句话就是任务。
2. 调用前会**强制确认一次模型与推理档位**，确认后才启动。
3. Codex 在后台异步运行，期间只有发起任务的当前会话按钮外圈亮起细弧；它的思考过程与工具日志写进本地日志文件，不会灌进 Antigravity 的上下文。
4. 任务完成后细弧熄灭，由当前 Agent 读取结论并带回对话。

</details>

<details>
<summary>怎么更新？设置会丢吗？</summary>

重新执行一键安装命令即可覆盖升级到最新 Release。个人设置保存在独立的 `plugin_data` 目录，升级不受影响。

</details>

<details>
<summary>卸载会留下什么？</summary>

卸载会移除插件文件、恢复安装时调整过的启动入口，并清理未改动的内置 `find-codex` Skill。原生聊天记录、工作区、其他插件数据，以及你手动修改过的 Skill 文件都会保留。想保留个人设置，加 `--keep-settings`。

</details>

<details>
<summary>和 agy-powertools 是什么关系？</summary>

AGY-Band 的插件骨架、安装 / 卸载生命周期、原生 UI 注入与 sidecar 机制来自 [WhiteBr1ck/agy-powertools](https://github.com/WhiteBr1ck/agy-powertools)（MIT），并在此基础上做了大幅裁剪与重构，只保留输入框相关能力。两者插件 ID 不同（`agy-band` / `agy-powertools`），互不覆盖。

</details>

## 致敬与来源

AGY-Band 站在以下项目的肩膀上，感谢它们的作者：

- **[WhiteBr1ck/agy-powertools](https://github.com/WhiteBr1ck/agy-powertools)**（MIT）：Antigravity 原生界面增强插件。本项目的插件骨架、安装 / 卸载生命周期、原生 UI 注入与 sidecar 机制源自该项目，并在此基础上做了大幅裁剪与重构。
- **[JetsonChan/CC-Usage-Band](https://github.com/JetsonChan/CC-Usage-Band)**（MIT）：Claude Code 输入框上方的 usage-band。底栏「上下文 / 缓存命中 / 5h·7d 额度」的信息结构与视觉形态来自该项目。

## License

[MIT](LICENSE) © AGY-Band contributors。保留上游版权声明。

<!--
## Star History

如果 AGY-Band 帮上了忙，欢迎点个 Star ⭐ 支持一下。

[![Star History Chart](https://api.star-history.com/svg?repos=JetsonChan/agy-band&type=Date)](https://star-history.com/#JetsonChan/agy-band&Date)
-->
