# 更新日志（Changelog）

本文件记录 RXSend / MIO AR 机器人美化包合集的发布版本与各单包修订摘要。

---

## [v1.1.2] - 2026-12-19

### AR 雷暴 · Gemini 娘 V5

- 修复开启双腿显示后，雷暴手臂与第一人称武器手模重叠的问题。纯模型实现，不带 Lua，保留独立手模和双腿显示。[M600 持枪和换弹对照](docs/gallery.md#firstperson)
- 保留 V4 的身高、手部绑定与倒地修正。已在本地对照第三人称动作、联网布娃娃和玩家死亡，RXSend / MIO 正式服仍待验证。
- 更新雷暴 ZIP、安装工具和离线校验。配套动作文件沿用旧文件名，升级时应替换整个插件目录。急袭、突击、死射三个 ZIP 与 v1.1.1 完全一致。

## [v1.1.1] - 2026-12-16

### AR 死射 · Claude 娘 V5

- 修复脚踝内折及靴筒与鞋底错位，保留大腿、小腿长度和脚锁。[同姿势对照](docs/gallery.md#ankles)
- 重新拟合倒地时的腿部位置。本地检查了九组动作及视角样本、六组联网布娃娃，原有动作编号、姿态参数和物理体顺序保持一致。
- 更新死射下载文件名和安装工具。急袭、突击、雷暴三个 ZIP 与 v1.1.0 完全一致。

## 2026-12-16 · 仓库与安装工具更新

- 首页提供四款独立下载，[角色图鉴](docs/gallery.md)新增游戏内正背面预览和雷暴 V3、V4 倒地对照。
- [Windows 工具](docs/install.md#windows)支持按角色校验，检查缺失的校验记录和残留的物理文件。更新或卸载会备份旧目录，安装中断时尝试恢复。
- 安装与校验脚本共用 `pack-tools.ps1`，请一并下载整个 `scripts` 文件夹。新增 Windows PowerShell 5.1 和 PowerShell 7 自动测试。

本次更新保留 v1.1.0 的四个模型 ZIP 和校验清单。

## [v1.1.0] - 2026-12-16

### 新增 / 重新上架：AR 雷暴 → Gemini 娘 · Chiffon（V4）

- **新上架**：`gemini-ar-thunder-v4.zip`（供体 Chiffon · Gemini 4 Carbon，Addon 文件夹 `rx_ar_thunder_gemini_carbon`），替换 `models/rx_mio/lapupu/andersonrobotics/falcon_heavy.mdl`。
- **旧包仍下架**：`gemini-ar-thunder-bodyform.zip` / `Gemini AR Heavy Optimized` 继续标记为次品、不提供下载，仅保留 `-Packs gemini-legacy -Uninstall` 一键清理。两版来源、文件夹名、文件名不同，互不覆盖。
- **V4 说明**：沿用 V3 的指骨绑定、手部权重、前臂辅助骨与身高设置；将渲染骨改为父子链并以姿态插值跟随原骨旋转，修复物理驱动（倒地布娃娃）时肩、脊柱、膝被拉开的问题。四组联网样本最大局部位置偏差由 1.509～5.774 单位降至 0.001 以内，伸长超过 1 单位的网格边合计由 1,234 条降至 782 条。
- **脚本更新**：`install-ar-packs.ps1` 支持 `-Packs gemini` 安装新包与 `-Packs gemini-legacy -Uninstall` 清理旧包；`verify-release.ps1` 校验在架四个 ZIP。

### 当前在架包体（4 款）

| 文件名 | 角色替换 | 版本说明 | 大小 | SHA-256 |
| :--- | :--- | :--- | ---: | :--- |
| `deepseek-ar-range.zip` | AR 急袭 → DeepSeek 大肥鱼 | 死亡布娃娃修正版 | 14.74 MB | `339a80a4b5748655c262e93c337b2d4e57c09ec251e989b13c1aee4cdcf41544` |
| `gpt-ar-assault.zip` | AR 突击 → GPT 娘 | 死亡布娃娃修正版 | 18.77 MB | `8aa2fdf6011278f5db59fa5fdc17b1f2e2b489d31dba1ac4e38ad0bd5c24798d` |
| `claude-ar-deadshot-v4.zip` | AR 死射 → Claude 娘 | V4 裙摆修正版 | 18.93 MB | `2253498d8a0093418a17d7da817e5086db809be3b1f9c6e605188bb02cc43ec4` |
| `gemini-ar-thunder-v4.zip` | AR 雷暴（重装）→ Gemini 娘 · Chiffon | V4 布娃娃修正版 | 8.60 MB | `0abc172c2d8d4ced22925189b71e79d2cc3a55a9dae1b1b2ad03633dbed0788a` |

### 已下架记录

| 原文件名 | 角色替换 | 状态 | 说明 |
| :--- | :--- | :--- | :--- |
| ~~`gemini-ar-thunder-bodyform.zip`~~ | ~~AR 雷暴（重装）→ 旧 Gemini 娘~~ | **次品 · 已下架** | 2026-12-02 从 GitHub Release 删除；与新 V4 包无关，不建议继续使用 |

### 校验与测试范围

- 在架四个 ZIP 压缩包已通过归档完整性、模型文件组校验与跨包零路径冲突检查，随附 `SHA256SUMS.txt`。
- Gemini V4 含隔离客户端冷启动挂载与联网布娃娃对照测试；所有动作与死亡布娃娃记录均来自本机 Garry's Mod 环境，RXSend / MIO 原服对局与尸体搜刮效果待服内复测。

---

## [v1.0.0] - 2026-12-01（2026-12-02 下架更新）

### 2026-12-02 变更：下架 Gemini 娘美化包（标为次品）

- **已下架（次品）**：`gemini-ar-thunder-bodyform.zip`（AR 雷暴 · Gemini 娘）已被标记为**次品**，从 GitHub `v1.0.0` Release 中永久移除。
- 同步更新 `v1.0.0` Release 附带的 `SHA256SUMS.txt`、`README.md` 与辅助脚本：
  - `install-ar-packs.ps1` 已禁止安装 Gemini 包，但保留 `-Packs gemini -Uninstall` 与 `-CheckConflicts` 支持，方便已安装的旧用户一键清理。
  - `verify-release.ps1` 现校验在架的三款有效发布包。

### 当前在架包体（3 款）

| 文件名 | 角色替换 | 版本说明 | 大小 | SHA-256 |
| :--- | :--- | :--- | ---: | :--- |
| `deepseek-ar-range.zip` | AR 急袭 → DeepSeek 大肥鱼 | 死亡布娃娃修正版 | 14.74 MB | `339a80a4b5748655c262e93c337b2d4e57c09ec251e989b13c1aee4cdcf41544` |
| `gpt-ar-assault.zip` | AR 突击 → GPT 娘 | 死亡布娃娃修正版 | 18.77 MB | `8aa2fdf6011278f5db59fa5fdc17b1f2e2b489d31dba1ac4e38ad0bd5c24798d` |
| `claude-ar-deadshot-v4.zip` | AR 死射 → Claude 娘 | V4 裙摆修正版 | 18.93 MB | `2253498d8a0093418a17d7da817e5086db809be3b1f9c6e605188bb02cc43ec4` |

### 已下架记录

| 原文件名 | 角色替换 | 状态 | 说明 |
| :--- | :--- | :--- | :--- |
| ~~`gemini-ar-thunder-bodyform.zip`~~ | ~~AR 雷暴（重装）→ Gemini 娘~~ | **次品 · 已下架** | 已于 2026-12-02 从 GitHub Release 删除，不建议继续使用 |

### 在架单包主要改动与亮点

- **AR 急袭（DeepSeek 大肥鱼）**：完成 RXSend 急袭角色模型替换与死亡布娃娃表现修正。
- **AR 突击（GPT 娘）**：沿用原版 15 物理体并重对齐死亡渲染关节，固定裙摆根部初始姿态以缓解倒地拉伸。
- **AR 死射（Claude 娘 V4）**：恢复原模身材比例、补回 2,082 个面部非表情三角面与 30 表情、沿用 17 物理体修正尸体关节接缝、修复 G7 第三人称握枪与 70 骨骼编号、新增深蹲/跪地裙骨姿态。

### 校验与测试范围

- 当前在架的三个 ZIP 压缩包均已通过归档完整性与模型文件组校验，路径彼此独立、零交叉冲突，随附 `SHA256SUMS.txt`。
- 动作与死亡布娃娃测试基于本机 Garry's Mod 环境，RXSend / MIO 原服对局与尸体搜刮效果待服内复测。
