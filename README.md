# RXSend / MIO · 安德森机器人美化包

为 Garry’s Mod 的 AR 急袭、突击、死射和雷暴替换第三人称角色。四款可单独安装，也能一起使用。第一人称手模保持原样。

[![四款游戏内模型，从左到右为急袭 DeepSeek、突击 GPT、死射 Claude、雷暴 Gemini](assets/ar-character-showcase.jpg)](docs/gallery.md)

**[全身预览](docs/gallery.md)**　·　[安装与回退](docs/install.md)　·　[版本记录](CHANGELOG.md)　·　[作者与许可](CREDITS.md)　·　[反馈问题](https://github.com/huyuchengnb-rgb/rxsend-ar-character-packs/issues/new/choose)

## 选一个角色下载

点击表中的 **下载 ZIP** 即可获取模型。[v1.1.2 全部文件](https://github.com/huyuchengnb-rgb/rxsend-ar-character-packs/releases/tag/v1.1.2) 共约 61 MiB，另附 [SHA-256 校验清单](https://github.com/huyuchengnb-rgb/rxsend-ar-character-packs/releases/download/v1.1.2/SHA256SUMS.txt)。

| 原角色 | 替换外观 | 适配重点 | v1.1.2 下载 |
| :--- | :--- | :--- | ---: |
| AR 急袭 | [DeepSeek 大肥鱼](docs/gallery.md#deepseek) | 修正倒地时的关节拉伸 | [下载 ZIP · 14.7 MiB](https://github.com/huyuchengnb-rgb/rxsend-ar-character-packs/releases/download/v1.1.2/deepseek-ar-range.zip) |
| AR 突击 | [GPT 娘](docs/gallery.md#gpt) | 调整死亡姿态和裙摆根部 | [下载 ZIP · 18.8 MiB](https://github.com/huyuchengnb-rgb/rxsend-ar-character-packs/releases/download/v1.1.2/gpt-ar-assault.zip) |
| AR 死射 | [Claude 娘](docs/gallery.md#claude) | V5 修复脚踝内折，保留蹲跪裙摆调整 | [下载 ZIP · 18.9 MiB](https://github.com/huyuchengnb-rgb/rxsend-ar-character-packs/releases/download/v1.1.2/claude-ar-deadshot-v5.zip) |
| AR 雷暴 | [Gemini 娘 · Chiffon](docs/gallery.md#gemini) | [V5 修复第一人称双臂重叠](docs/gallery.md#firstperson)，保留双腿和独立手模 | [下载 ZIP · 8.6 MiB](https://github.com/huyuchengnb-rgb/rxsend-ar-character-packs/releases/download/v1.1.2/gemini-ar-thunder-v5.zip) |

**从 v1.1.1 升级**　只需更新雷暴。V5 是纯模型包，不含 Lua，不必关闭“看到你的双腿”。[查看持枪和换弹对照](docs/gallery.md#firstperson)

## 安装指南

1. 确认已下载工坊依赖 [Breach Characters](https://steamcommunity.com/sharedfiles/filedetails/?id=3432036871) 和 [Breach Animations](https://steamcommunity.com/sharedfiles/filedetails/?id=3432028684)。
2. 退出游戏，把替换同一角色的旧文件夹或 GMA 移出 `garrysmod/addons`。雷暴用户如装过 `Gemini AR Heavy Optimized` 或 `rx_gemini_firstperson`，也请一并移出。
3. 解压所选 ZIP，把含有 `models`、`materials` 和 `addon.json` 的**那一层文件夹**放入 `GarrysMod/garrysmod/addons/`，再启动游戏。

想批量安装或备份旧版？[下载 Windows 工具及文档](https://github.com/huyuchengnb-rgb/rxsend-ar-character-packs/archive/refs/heads/main.zip)，解压后按[脚本指南](docs/install.md#windows)操作。仓库源码 ZIP 只含工具、说明及预览图，游戏资源请从上表下载。

> [!NOTE]
> 四包已在本地检查，178 条模型及材质路径互不重复。其他插件仍可能覆盖同一路径。联机测试使用本地服务端，RXSend / MIO 正式服表现仍待验证。极端姿势下长发和衣裙可能穿插。

[死射 V5 脚踝对照](docs/gallery.md#ankles)　·　[模型没生效、出现紫黑格或动作异常？](docs/install.md#troubleshooting)　·　[查看雷暴 V4 倒地对照](docs/gallery.md#ragdoll)
