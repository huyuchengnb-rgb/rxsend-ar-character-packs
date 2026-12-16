<div align="center">

# RXSend / MIO AR 机器人美化包

**Garry's Mod 安德森机器人（Anderson Robotics）阵营客户端第三人称角色替换合集**

[![Release](https://img.shields.io/github/v/release/huyuchengnb-rgb/rxsend-ar-character-packs?style=flat-square&label=Release)](https://github.com/huyuchengnb-rgb/rxsend-ar-character-packs/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/huyuchengnb-rgb/rxsend-ar-character-packs/total?style=flat-square&label=Downloads)](https://github.com/huyuchengnb-rgb/rxsend-ar-character-packs/releases)
[![Game](https://img.shields.io/badge/Garry's%20Mod-RXSend%20%2F%20MIO-2f81f7?style=flat-square)](https://github.com/huyuchengnb-rgb/rxsend-ar-character-packs/releases/latest)
[![Packs](https://img.shields.io/badge/4%20可用-零路径冲突-2da44e?style=flat-square)](#-下载与包体总览)

<img src="assets/ar-character-showcase.jpg" alt="RXSend / MIO AR 机器人美化包合集预览：DeepSeek 大肥鱼、GPT 娘、Claude 娘、Gemini 娘（Chiffon）" width="900" />

[立即下载 (v1.1.0)](https://github.com/huyuchengnb-rgb/rxsend-ar-character-packs/releases/latest) ·
[快速安装](#-安装指南) ·
[单包改动详情](#-单包改动说明) ·
[常见问题](#-常见问题) ·
[素材署名与许可](CREDITS.md)

</div>

---

> [!NOTE]
> **重新上架公告（2026-12-16）**：AR 雷暴 → Gemini 娘 由全新的 **V4** 包（`gemini-ar-thunder-v4.zip`，Chiffon · Gemini 4 Carbon）替代，原次品包 `gemini-ar-thunder-bodyform.zip`（文件夹 `Gemini AR Heavy Optimized`）仍保持下架，不再提供下载。两版来源、文件夹名与文件名均不同，互不覆盖。若此前装过旧次品包，请退出游戏后删除 `garrysmod/addons/Gemini AR Heavy Optimized/`，或运行 `powershell -ExecutionPolicy Bypass -File .\scripts\install-ar-packs.ps1 -Packs gemini-legacy -Uninstall` 清理。

## 简介

本仓库收录面向 **Garry's Mod — RXSend / MIO** 的客户端人物模型替换包，目前提供安德森机器人（Anderson Robotics）阵营 **急袭、突击、死射、雷暴** 四款可用 AI 娘美化包：

- **可单选也可全装**：当前在架的四款美化包替换的模型与材质路径彼此独立、**零路径冲突**，可任意组合安装。
- **仅替换第三人称身体**：不修改第一人称手臂（沿用客户端已有手模或默认手臂资源），不影响其他阵营角色。
- **可校验、可一键安装**：全部在架发布包均附带 [`SHA256SUMS.txt`](https://github.com/huyuchengnb-rgb/rxsend-ar-character-packs/releases/latest/download/SHA256SUMS.txt)，并提供 Windows 一键安装 / 冲突检测 / 卸载脚本。

---

## 📦 下载与包体总览

| AR 原角色 | 美化角色 | 状态 / 版本 | 下载包（压缩 / 解压） | 替换目标模型路径 |
| :--- | :--- | :--- | :--- | :--- |
| **AR 急袭** | DeepSeek 大肥鱼 | 可用 · 死亡布娃娃修正版 | [deepseek-ar-range.zip](https://github.com/huyuchengnb-rgb/rxsend-ar-character-packs/releases/latest/download/deepseek-ar-range.zip) (`14.7 MB` / `86.8 MB`) | `models/rx_mio/lapupu/andersonrobotics/falcon_range.mdl` |
| **AR 突击** | GPT 娘 | 可用 · 死亡布娃娃修正版 | [gpt-ar-assault.zip](https://github.com/huyuchengnb-rgb/rxsend-ar-character-packs/releases/latest/download/gpt-ar-assault.zip) (`18.8 MB` / `82.3 MB`) | `models/rx_mio/lapupu/andersonrobotics/falcon_assault.mdl` |
| **AR 死射** | Claude 娘 | 可用 · V4 裙摆修正版 | [claude-ar-deadshot-v4.zip](https://github.com/huyuchengnb-rgb/rxsend-ar-character-packs/releases/latest/download/claude-ar-deadshot-v4.zip) (`18.9 MB` / `43.2 MB`) | `models/rx_mio/lapupu/andersonrobotics/falcon_elite.mdl` |
| **AR 雷暴（重装）** | Gemini 娘 · Chiffon | 可用 · V4 布娃娃修正版 | [gemini-ar-thunder-v4.zip](https://github.com/huyuchengnb-rgb/rxsend-ar-character-packs/releases/latest/download/gemini-ar-thunder-v4.zip) (`8.6 MB` / `37.7 MB`) | `models/rx_mio/lapupu/andersonrobotics/falcon_heavy.mdl` |

> 当前在架四包合计下载约 **61.0 MB**（解压约 **250.0 MB**）。
> 查看全部发布文件：[Latest Release](https://github.com/huyuchengnb-rgb/rxsend-ar-character-packs/releases/latest) · 校验清单：[`SHA256SUMS.txt`](https://github.com/huyuchengnb-rgb/rxsend-ar-character-packs/releases/latest/download/SHA256SUMS.txt)
> 已下架旧包：`gemini-ar-thunder-bodyform.zip`（旧 Gemini 次品包，文件夹 `Gemini AR Heavy Optimized`，不再提供下载，仅支持脚本清理）。

---

## 🛠️ 安装指南

> [!IMPORTANT]
> 安装或卸载前，请先**彻底退出 Garry's Mod**。如果之前装过同一 AR 角色的旧版美化文件夹或 `.gma`，请先将其移出 `garrysmod/addons/`，避免同路径覆盖冲突。

### 前置依赖

本合集需要 RXSend / MIO 原有的角色与动作资源（正常进服一般已自动订阅）：

- [RXSEND Breach Characters](https://steamcommunity.com/sharedfiles/filedetails/?id=3432036871)
- [RXSEND Breach Animations](https://steamcommunity.com/sharedfiles/filedetails/?id=3432028684)

### 方式一：Windows 一键脚本安装（推荐）

仓库自带零依赖 PowerShell 脚本 [`scripts/install-ar-packs.ps1`](scripts/install-ar-packs.ps1)，可自动识别 Steam 下的 `GarrysMod\garrysmod\addons` 路径、检查旧美化冲突、下载发布包、校验 SHA-256 并按正确目录层级解压：

```powershell
# 克隆或下载仓库后，在仓库根目录执行：
# 1. 交互式选择要安装的美化包
powershell -ExecutionPolicy Bypass -File .\scripts\install-ar-packs.ps1

# 2. 直接安装全部 4 款在架美化包（急袭、突击、死射、雷暴）
powershell -ExecutionPolicy Bypass -File .\scripts\install-ar-packs.ps1 -Packs all

# 3. 仅安装指定角色（可选：deepseek, gpt, claude, gemini）
powershell -ExecutionPolicy Bypass -File .\scripts\install-ar-packs.ps1 -Packs gemini,claude

# 4. 仅检测当前 addons 目录中的旧美化路径冲突（含已下架的旧 Gemini 次品包检测）
powershell -ExecutionPolicy Bypass -File .\scripts\install-ar-packs.ps1 -CheckConflicts

# 5. 清理此前安装的旧 Gemini 次品包（文件夹 Gemini AR Heavy Optimized）
powershell -ExecutionPolicy Bypass -File .\scripts\install-ar-packs.ps1 -Packs gemini-legacy -Uninstall

# 6. 一键卸载全部美化包（含旧版 Gemini 文件夹）
powershell -ExecutionPolicy Bypass -File .\scripts\install-ar-packs.ps1 -Packs all -Uninstall
```

### 方式二：手动下载与解压

1. 从上方表格或 [Releases 页面](https://github.com/huyuchengnb-rgb/rxsend-ar-character-packs/releases/latest) 下载需要的 `.zip` 文件。
2. 解压 `.zip`，只将里面**包含 `models` 和 `materials` 的 addon 文件夹**复制到 `GarrysMod/garrysmod/addons/` 中（不要把说明文档直接丢进 `addons/`，也不要多套一层文件夹）。
3. 确认放置后的目录结构如下：

```text
GarrysMod/
└─ garrysmod/
   └─ addons/
      ├─ deepseek娘替换ar急袭/
      │  ├─ addon.json
      │  ├─ models/
      │  └─ materials/
      ├─ gpt娘替换AR突击/
      │  ├─ addon.json
      │  ├─ models/
      │  └─ materials/
      ├─ ar死射（不是区）Claude娘模型替换/
      │  ├─ addon.json
      │  ├─ models/
      │  └─ materials/
      └─ rx_ar_thunder_gemini_carbon/
         ├─ addon.json
         ├─ models/
         └─ materials/
```

4. 重新启动 Garry's Mod 即可生效。卸载时退出游戏，删除对应 addon 文件夹即可。

---

## 🔍 单包改动说明

<details>
<summary><strong>AR 急袭 → DeepSeek 大肥鱼（死亡布娃娃修正版）</strong></summary>

- **Addon 文件夹**：`deepseek娘替换ar急袭`
- **替换路径**：`models/rx_mio/lapupu/andersonrobotics/falcon_range.mdl`
- **主要内容**：完成 RXSend 急袭骨架接口适配与死亡布娃娃表现修正，配套独立材质路径 `materials/tex/deepsleep/`。

</details>

<details>
<summary><strong>AR 突击 → GPT 娘（死亡布娃娃修正版）</strong></summary>

- **Addon 文件夹**：`gpt娘替换AR突击`
- **替换路径**：`models/rx_mio/lapupu/andersonrobotics/falcon_assault.mdl`
- **主要内容**：适配 AR 突击骨架；尸体沿用原版 15 个物理体并重新对齐渲染关节；为减少倒地时裙摆被拉开，裙摆根部采用固定初始姿态并保留小幅摆动（倒地贴地极端姿态仍可能轻微穿裙）。配套独立材质路径 `materials/tex5/chatgpt/`。

</details>

<details>
<summary><strong>AR 死射 → Claude 娘（V4 裙摆修正版）</strong></summary>

- **Addon 文件夹**：`ar死射（不是区）Claude娘模型替换`
- **替换路径**：`models/rx_mio/lapupu/andersonrobotics/falcon_elite.mdl`
- **主要内容**：恢复工坊原模肩宽、躯干、前臂、腿长与网格比例；补回导出遗漏的 2,082 个非表情面部三角面并保留 30 个表情；尸体沿用 RX 原版 17 个物理体并修正渲染关节接缝；依据死射步枪动作修正第三人称 G7 双手握持并恢复 70 个原骨骼编号；V4 为深蹲和跪地增加裙骨姿态，减少膝盖穿裙与裙摆沉地。配套独立材质路径 `materials/models/rxsend_claude_deadshot/`。

</details>

<details>
<summary><strong>AR 雷暴（重装）→ Gemini 娘 · Chiffon（V4 布娃娃修正版）</strong></summary>

- **Addon 文件夹**：`rx_ar_thunder_gemini_carbon`
- **替换路径**：`models/rx_mio/lapupu/andersonrobotics/falcon_heavy.mdl`（须保留包内 `models/rx_thunder_carbon/native_v4.mdl`）
- **主要内容**：以 Chiffon · Gemini 4 Carbon 为供体，适配 AR 雷暴第三人称身体；保留 RX 原有 70 根骨骼名称与层级、5,620 个动作编号、21 项姿态参数及 15 个物理体；保留 V3 的指骨绑定方向、手掌与指根权重、两侧前臂辅助骨及身高设置（等比倍率 1.0514、根部偏移 −0.80），配套材质路径 `materials/models/rx_thunder_carbon/`。
- **V4 修正**：V3 在倒地等物理驱动状态下渲染骨各自跟随原骨，肩、脊柱、膝会被拉开。V4 把渲染骨改为父子链并固定局部位置，以姿态插值跟随原骨旋转：四组联网布娃娃样本中头颈、上胸脊柱、右上臂根、左膝相对父骨的局部位置最大偏差由 1.509～5.774 单位降至 0.001 单位以内，伸长超过 1 单位的网格边合计由 1,234 条降至 782 条。极端姿势下仍有局部拉伸，长发与衣裙可能穿插；未进入 RX 正式服验证。

</details>

---

## ✅ 验证范围与完整性校验

- **离线与包体校验**：在架四个 ZIP 归档的完整性、内部模型配套文件（`.mdl` / `.vvd` / `.dx90.vtx` / `.dx80.vtx` / `.phy`）及相互零路径冲突均已校验通过。
- **游戏测试边界**：现有动作与死亡布娃娃测试记录来自本机 Garry's Mod 环境（Gemini V4 含隔离客户端冷启动与联网布娃娃对照），**RXSend / MIO 原服实际对局与尸体搜刮等效果待服内复测**。如在服内遇到模型、布娃娃或贴图异常，欢迎通过 [Issue 模板](https://github.com/huyuchengnb-rgb/rxsend-ar-character-packs/issues/new/choose) 附截图反馈。
- **手动校验下载文件**：

```powershell
# 下载 4 个在架 ZIP 与 SHA256SUMS.txt 到同一目录后运行：
powershell -ExecutionPolicy Bypass -File .\scripts\verify-release.ps1 -Dir "<下载目录>"
```

---

## ❓ 常见问题

<details>
<summary><strong>进游戏后角色还是原版 AR 机器人，没有生效？</strong></summary>

请按顺序排查：
1. **检查目录层级**：必须是 `garrysmod/addons/<addon文件夹>/models/...`，不要多嵌套一层 ZIP 解压出来的同名外层目录。
2. **检查同路径冲突**：确认 `garrysmod/addons/` 里没有其他同样替换 `falcon_range` / `falcon_assault` / `falcon_elite` / `falcon_heavy` 的旧文件夹或 `.gma`（可用 `install-ar-packs.ps1 -CheckConflicts` 快速扫描）。
3. **重启游戏**：在游戏运行时拖入 `addons/` 不会重新挂载模型，需完全退出并重启 GMod。

</details>

<details>
<summary><strong>出现紫黑格、动作 T-Pose 或错位怎么办？</strong></summary>

1. 确认已订阅并完整下载 [Breach Characters](https://steamcommunity.com/sharedfiles/filedetails/?id=3432036871) 与 [Breach Animations](https://steamcommunity.com/sharedfiles/filedetails/?id=3432028684)。
2. 确认 addon 文件夹内的 `materials/` 与 `models/` 都已完整解压，未出现解压中断或杀毒软件拦截。
3. 使用 `scripts/verify-release.ps1` 核对下载的 ZIP 是否与 `SHA256SUMS.txt` 一致。

</details>

<details>
<summary><strong>AR 雷暴的 Gemini 娘换了吗？旧版文件夹怎么办？</strong></summary>

2026-12-16 起 AR 雷暴使用全新的 **Chiffon · Gemini 4 Carbon（V4）** 包，文件为 `gemini-ar-thunder-v4.zip`，解压后的文件夹名为 `rx_ar_thunder_gemini_carbon`。旧的次品包 `gemini-ar-thunder-bodyform.zip` / `Gemini AR Heavy Optimized` 仍已下架，两者不是同一个包。如装有旧版，请退出游戏后手动删除 `garrysmod/addons/Gemini AR Heavy Optimized/`，或运行 `.\scripts\install-ar-packs.ps1 -Packs gemini-legacy -Uninstall`。

</details>

<details>
<summary><strong>安装后会修改第一人称手臂（ViewModel 手套）吗？</strong></summary>

不会。本合集仅替换第三人称身体模型，第一人称手臂完全沿用客户端原有资源或你单独安装的手模包。

</details>

---

## 📜 素材署名与许可说明

本项目是玩家制作的客户端非商业美化合集。原角色设定、供体模型、材质及游戏资源的权利归各自权利人所有，分别适用其原始来源所列条款；详细署名与许可边界见 [`CREDITS.md`](CREDITS.md)，版本变更记录见 [`CHANGELOG.md`](CHANGELOG.md)。

- **DeepSeek 大肥鱼**：年轻果酱🥫制作供体模型，参考哔哩哔哩用户 ZipZipPipe 角色设定；本包进行 RXSend 模型与死亡表现适配。[供体工坊页](https://steamcommunity.com/sharedfiles/filedetails/?id=3779279684)
- **GPT 娘**：年轻果酱🥫制作供体模型；本包进行 RXSend 模型、死亡布娃娃与裙摆适配。[供体工坊页](https://steamcommunity.com/sharedfiles/filedetails/?id=3817142308)
- **Claude 娘**：ZipZipPipe 创作角色设定，SheepyLord 等人制作供体模型（供体页标明 **CC BY-NC 4.0**）；本包进行 RXSend 动作/死亡适配、网格与表情恢复及 V4 裙骨调整。[供体工坊页](https://steamcommunity.com/sharedfiles/filedetails/?id=3843323597) · [CC BY-NC 4.0](https://creativecommons.org/licenses/by-nc/4.0/)
- **Gemini 娘 · Chiffon**：原角色 Chiffon 由 あまとうさぎ / komado 创作，Gemini 4 Carbon 同人设计为 ZipZipPipe，工坊发布者为 Rememorize；本包采用[共享材质 #3851726185](https://steamcommunity.com/sharedfiles/filedetails/?id=3851726185) 与配套 [Zoey 网格 #3851731778](https://steamcommunity.com/sharedfiles/filedetails/?id=3851731778) 完成 RXSend / AR 雷暴第三人称适配与 V3/V4 骨骼修正。供体工坊页未明确标注公开再分发许可，如权利人提出异议将立即下架。
- **旧 Gemini 娘（次品 · 已下架）**：原供体模型由 ningfangtianwai-pixel 制作（按 **CC BY 4.0** 发布）；对应旧包已下架移除，与新 V4 包无关。[源模型项目](https://github.com/ningfangtianwai-pixel/ai-girls-3d) · [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)
