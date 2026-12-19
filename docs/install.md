[← 返回下载页](../README.md)　·　[角色图鉴](gallery.md)　·　[反馈问题](https://github.com/huyuchengnb-rgb/rxsend-ar-character-packs/issues/new/choose)

# 安装、升级与回退

首次安装只需下载喜欢的角色 ZIP。请先确认工坊中的 [Breach Characters](https://steamcommunity.com/sharedfiles/filedetails/?id=3432036871) 和 [Breach Animations](https://steamcommunity.com/sharedfiles/filedetails/?id=3432028684) 已下载完成。安装、更新或移除前请完全退出游戏。

## 手动安装

在 Steam 库中右键点击 Garry’s Mod，选择「管理 → 浏览本地文件」，打开 `garrysmod/addons`。解压[角色 ZIP](../README.md)，按下表只复制对应文件夹。放在压缩包最外层的说明文件可以留在下载目录。

| 角色 | 复制到 addons 的文件夹 | 模型文件 |
| --- | --- | --- |
| 急袭 | `deepseek娘替换ar急袭` | `falcon_range.mdl` |
| 突击 | `gpt娘替换AR突击` | `falcon_assault.mdl` |
| 死射 | `ar死射（不是区）Claude娘模型替换` | `falcon_elite.mdl` |
| 雷暴 | `rx_ar_thunder_gemini_carbon` | `falcon_heavy.mdl` |

模型位于每个插件的 `models/rx_mio/lapupu/andersonrobotics/`。游戏内共用同一模型路径的人物与预览都会变化。以雷暴为例，正确层级如下。

```text
garrysmod/
└── addons/
    └── rx_ar_thunder_gemini_carbon/
        ├── addon.json
        ├── materials/
        └── models/
            ├── rx_mio/
            └── rx_thunder_carbon/
```

手动更新时先把旧目录移出 addons，保留一份备份。移除新版后可将旧目录放回。旧版雷暴 `Gemini AR Heavy Optimized` 与当前雷暴使用相同的模型路径，即使目录名称不同也会冲突。

### 雷暴 V5 升级

从 v1.1.1 升级只需更换雷暴。若曾单独装过 `rx_gemini_firstperson`，请手动移出该补丁。V5 只修改角色模型，可以继续使用信浓手模和“看到你的双腿”。配套动作文件 `models/rx_thunder_carbon/native_v4.mdl` 沿用旧文件名，内容已更新，请随包一起替换。

<a id="windows"></a>

## Windows 工具

[下载仓库 ZIP](https://github.com/huyuchengnb-rgb/rxsend-ar-character-packs/archive/refs/heads/main.zip)，解压后在含有 `README.md` 和 `scripts` 的目录中打开 PowerShell。请将 `scripts` 内的三个脚本放在一起。支持 Windows PowerShell 5.1 和 PowerShell 7。

旧工具可能仍在查找 V4 文件名。升级雷暴或死射前请重新下载工具，或手动替换整个插件目录。用新版安装脚本回退雷暴 V4 时指定 `-Packs gemini -Tag v1.1.1`，回退死射 V4 时指定 `-Packs claude -Tag v1.1.0`。

### 先看安装位置

```powershell
.\scripts\install-ar-packs.ps1 -CheckConflicts
.\scripts\install-ar-packs.ps1 -Packs gemini -WhatIf
```

脚本会查找 Steam 库。若有多个库，可在命令末尾加 `-AddonsDir 'D:\SteamLibrary\steamapps\common\GarrysMod\garrysmod\addons'` 指定目录。扫描会逐项检查解包插件中的 MDL、VVD、两种 VTX 和 PHY。它无法判断同名目录的实际版本，也不检查 GMA、VPK 或挂载优先级。

### 按需安装

以下命令任选其一。默认下载最新发行包，指定 `-Tag v1.1.2` 可使用固定版本。

```powershell
# 交互选择
.\scripts\install-ar-packs.ps1

# 只装雷暴和死射
.\scripts\install-ar-packs.ps1 -Packs gemini,claude

# 安装四款
.\scripts\install-ar-packs.ps1 -Packs all
```

可选名称为 `deepseek`、`gpt`、`claude`、`gemini`。安装前会核对所选 ZIP 的 SHA-256、目录、模型文件组、配套动作和材质。任一包未通过时不会替换原目录。更新会先移动同名旧目录，若中途出错会尝试还原。

### 下载后离线安装

将选中的 ZIP 和[同版本的 SHA256SUMS.txt](https://github.com/huyuchengnb-rgb/rxsend-ar-character-packs/releases/download/v1.1.2/SHA256SUMS.txt) 放进同一目录。以下示例仅检查并安装雷暴。校验全部四包时省略 `-Packs gemini`，安装全部四包时使用 `-Packs all`。

```powershell
.\scripts\verify-release.ps1 -Dir 'D:\Downloads\AR' -Packs gemini
.\scripts\install-ar-packs.ps1 -LocalDir 'D:\Downloads\AR' -Packs gemini
```

### 卸载与恢复

```powershell
# 移出当前雷暴
.\scripts\install-ar-packs.ps1 -Packs gemini -Uninstall

# 只移出旧版 Gemini AR Heavy Optimized
.\scripts\install-ar-packs.ps1 -Packs gemini-legacy -Uninstall
```

更新和卸载时，旧目录会移到 `garrysmod/rx-ar-backups/<本次操作编号>/`，实际位置由脚本打印。需要恢复时，退出游戏，先移出与备份冲突的当前插件，再将备份中的对应角色文件夹放回 addons。`all` 只包括四款当前角色，旧雷暴需单独指定。

<a id="troubleshooting"></a>

## 遇到问题

| 现象 | 优先检查 |
| --- | --- |
| 仍是原版角色 | 完整重启游戏。检查 `addons/角色文件夹/models` 是否多套了一层，并排查同路径的旧 GMA。 |
| 出现紫黑格、ERROR 或 T 姿势 | 确认依赖已下载，检查 `materials`、`models` 和包内专属动作文件是否完整。 |
| 校验失败 | 从同一版本重新下载 ZIP 和清单。下载 GitHub 的 Source code 不会得到模型包。 |
| 雷暴低头时仍多出一双手 | [对照持枪与换弹画面](gallery.md#firstperson)，确认 V5 整包已替换，并记录服务器、武器、姿态和触发动作。不同的双腿绘制方式可能影响修正。 |
| 只有死亡后出现拉伸 | 检查同路径的旧 PHY 是否残留。记录死亡前动作、刚倒地和稳定后的画面。 |
| 在线下载中断 | 用浏览器下载发行文件和校验清单，再用离线安装命令。 |

仍有问题可[提交反馈](https://github.com/huyuchengnb-rgb/rxsend-ar-character-packs/issues/new/choose)，请附上角色、版本、游戏环境、复现步骤和截图。日志中如含本机用户名或个人信息，请先遮挡。
