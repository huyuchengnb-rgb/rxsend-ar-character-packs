# 更新日志（Changelog）

本文件记录 RXSend / MIO AR 机器人美化包合集的发布版本与各单包修订摘要。

---

## [v1.0.0] - 2026-12-01

首次合集公开发布，包含四款安德森机器人（Anderson Robotics）阵营第三人称角色替换包。四款包体路径彼此独立、无交叉冲突，第一人称手臂均沿用客户端已有资源。

### 包含包体

| 文件名 | 角色替换 | 版本说明 | 大小 | SHA-256 |
| :--- | :--- | :--- | ---: | :--- |
| `deepseek-ar-range.zip` | AR 急袭 → DeepSeek 大肥鱼 | 死亡布娃娃修正版 | 14.74 MB | `339a80a4b5748655c262e93c337b2d4e57c09ec251e989b13c1aee4cdcf41544` |
| `gpt-ar-assault.zip` | AR 突击 → GPT 娘 | 死亡布娃娃修正版 | 18.77 MB | `8aa2fdf6011278f5db59fa5fdc17b1f2e2b489d31dba1ac4e38ad0bd5c24798d` |
| `claude-ar-deadshot-v4.zip` | AR 死射 → Claude 娘 | V4 裙摆修正版 | 18.93 MB | `2253498d8a0093418a17d7da817e5086db809be3b1f9c6e605188bb02cc43ec4` |
| `gemini-ar-thunder-bodyform.zip` | AR 雷暴（重装）→ Gemini 娘 | 身形修正版 | 6.44 MB | `acc692aa1e6bfef1cd4c7539506eb66f3a1c85707c31d12ce39b01f24109e2a4` |

### 主要改动与亮点

- **AR 急袭（DeepSeek 大肥鱼）**：完成 RXSend 急袭角色模型替换与死亡布娃娃表现修正。
- **AR 突击（GPT 娘）**：沿用原版 15 物理体并重对齐死亡渲染关节，固定裙摆根部初始姿态以缓解倒地拉伸。
- **AR 死射（Claude 娘 V4）**：恢复原模身材比例、补回 2,082 个面部非表情三角面与 30 表情、沿用 17 物理体修正尸体关节接缝、修复 G7 第三人称握枪与 70 骨骼编号、新增深蹲/跪地裙骨姿态。
- **AR 雷暴（Gemini 娘）**：完成重装模型身形修正、头发与衣装距离网格（LOD）、姿态与蒙皮权重优化。

### 校验与测试范围

- 四个 ZIP 压缩包均已通过归档完整性与模型文件组校验，并附带 `SHA256SUMS.txt`。
- 动作与死亡布娃娃测试基于本机 Garry's Mod 环境，RXSend / MIO 原服对局与尸体搜刮效果待服内复测。
