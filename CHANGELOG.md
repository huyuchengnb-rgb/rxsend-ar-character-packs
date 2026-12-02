# 更新日志（Changelog）

本文件记录 RXSend / MIO AR 机器人美化包合集的发布版本与各单包修订摘要。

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
