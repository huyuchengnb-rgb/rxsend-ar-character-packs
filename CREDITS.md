# 素材署名与许可说明（Credits & Licensing）

本仓库为面向 Garry's Mod（RXSend / MIO）的玩家自制客户端模型美化合集，**仅限非商业交流与个人客户端使用**。

不同组成部分分别适用其各自权利人指定的条款，请勿将单一开源许可证套用到全部二进制模型或贴图资产。

---

## 1. 上游角色设定与供体模型

| 本合集角色 | 对应原模型 | 状态 | 角色设定 / 供体模型作者 | 来源链接 | 原始许可 / 说明 | 本合集所作适配改动 |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **DeepSeek 大肥鱼** | `falcon_range.mdl`（AR 急袭） | 可用 | 供体模型：年轻果酱🥫<br>角色设定参考：哔哩哔哩用户 ZipZipPipe | [Steam Workshop #3779279684](https://steamcommunity.com/sharedfiles/filedetails/?id=3779279684) | 遵循 Steam 工坊原始发布条款 | RXSend 骨架与动作接口适配、死亡布娃娃表现修正 |
| **GPT 娘** | `falcon_assault.mdl`（AR 突击） | 可用 | 供体模型：年轻果酱🥫 | [Steam Workshop #3817142308](https://steamcommunity.com/sharedfiles/filedetails/?id=3817142308) | 遵循 Steam 工坊原始发布条款 | RXSend 骨架适配、15 物理体死亡布娃娃关节重对齐、裙摆根部固定姿态优化 |
| **Claude 娘** | `falcon_elite.mdl`（AR 死射） | 可用 | 角色设定：ZipZipPipe（胖次狐）<br>供体模型与材质：SheepyLord 等人 | [Steam Workshop #3843323597](https://steamcommunity.com/sharedfiles/filedetails/?id=3843323597) | [CC BY-NC 4.0](https://creativecommons.org/licenses/by-nc/4.0/)（署名-非商业性使用） | RXSend 动作/死亡适配、原模比例与 2,082 个面部三角面及 30 表情恢复、G7 双手握持修正、70 骨骼编号恢复、V4 深蹲/跪地裙骨姿态调整 |
| **Gemini 娘 · Chiffon** | `falcon_heavy.mdl`（AR 雷暴） | 可用 · V4 | 角色设定：ZipZipPipe（Gemini 4 Carbon 同人设计）<br>原角色 Chiffon：あまとうさぎ / komado<br>工坊发布者：Rememorize | 共享材质 [Steam Workshop #3851726185](https://steamcommunity.com/sharedfiles/filedetails/?id=3851726185) · 配套 Zoey 网格 [Steam Workshop #3851731778](https://steamcommunity.com/sharedfiles/filedetails/?id=3851731778) | 遵循 Steam 工坊原始发布条款（页面未明确标注公开再分发许可） | AR 雷暴第三人称适配、70 根 RX 骨与 15 物理体保留、指骨绑定与手部权重修正、V4 渲染骨父子链姿态插值修正 |
| ~~旧 Gemini 娘~~ | `falcon_heavy.mdl`（AR 雷暴） | **次品 · 已下架** | 供体模型：ningfangtianwai-pixel | [GitHub: ai-girls-3d](https://github.com/ningfangtianwai-pixel/ai-girls-3d) | [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)（署名） | 旧适配包已标为次品并从本仓库 Release 下架（仅保留历史署名记录，与新 V4 包无关） |

---

## 2. 运行依赖资源

本合集不包含原版 RXSend / MIO 服务器角色包与动画库，运行时需通过 Steam 创意工坊获取原版依赖：

- **RXSEND Breach Characters**：[Steam Workshop #3432036871](https://steamcommunity.com/sharedfiles/filedetails/?id=3432036871)
- **RXSEND Breach Animations**：[Steam Workshop #3432028684](https://steamcommunity.com/sharedfiles/filedetails/?id=3432028684)

---

## 3. 仓库文档与脚本的许可边界

- **模型、材质与 Release 压缩包资产**：所有权归原设定作者、供体作者及各权利人所有；再分发或二次修改时，必须完整保留原始署名，并遵守对应来源的非商业（如 CC BY-NC 4.0）及其他限制条款。
- **本仓库内的文档与辅助脚本**（`README.md`、`CHANGELOG.md`、`CREDITS.md`、`scripts/*.ps1`）：允许以非商业方式自由使用、修改与分享，转载或二次引用请注明本仓库来源。

如涉及任何权利人署名修正或下架请求，请提交 Issue 与仓库维护者联系处理。
