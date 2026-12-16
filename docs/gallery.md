[← 返回下载页](../README.md)　·　[安装指南](install.md)　·　[素材署名](../CREDITS.md)

# 角色图鉴

以下图片用 v1.1.1 的四个发布包在 Garry’s Mod 中拍摄。每组左侧为正面，右侧为背面或侧后方。镜头按角色单独调整，身高请以游戏中同一地面的对照为准。

[急袭](#deepseek)　/　[突击](#gpt)　/　[死射](#claude)　/　[雷暴](#gemini)

<a id="deepseek"></a>

## 01　急袭 · DeepSeek 大肥鱼

![急袭的正面和侧后方，蓝发、鲸尾和深蓝女仆裙](../assets/range.jpg)

适配急袭角色的骨骼与动作，修正切换到死亡布娃娃时的拉伸。

[下载急袭](https://github.com/huyuchengnb-rgb/rxsend-ar-character-packs/releases/download/v1.1.1/deepseek-ar-range.zip)　·　安装目录 `deepseek娘替换ar急袭`

<a id="gpt"></a>

## 02　突击 · GPT 娘

![突击的正面和背面，白发、龙角、双翼和长尾](../assets/assault.jpg)

保留原版 15 个物理体，重新对齐死亡时的渲染关节。裙摆根部固定在初始姿态，裙摆仍能小幅摆动。倒地贴地时可能发生穿插。

[下载突击](https://github.com/huyuchengnb-rgb/rxsend-ar-character-packs/releases/download/v1.1.1/gpt-ar-assault.zip)　·　安装目录 `gpt娘替换AR突击`

<a id="claude"></a>

## 03　死射 · Claude 娘 V5

![死射的正面和侧后方，橙发与白色花纹长裙](../assets/elite.jpg)

恢复原模型的肩宽、躯干和腿长，补回 2,082 个面部三角面及 30 个表情。保留 70 个原骨骼编号与 17 个物理体，调整第三人称手部姿态和死亡时的关节接缝。V5 保留 V4 的蹲跪裙摆调整，重新对齐双腿和短靴。

[下载死射](https://github.com/huyuchengnb-rgb/rxsend-ar-character-packs/releases/download/v1.1.1/claude-ar-deadshot-v5.zip)　·　安装目录 `ar死射（不是区）Claude娘模型替换`

<a id="ankles"></a>

### 死射脚踝对照

下图均为相同站姿的正面、侧面和背面。注意鞋带的走向和后跟位置。

**V4**　靴筒向外弯，脚踝向内折。

![V4 靴筒与鞋底错开](../assets/claude-ankles-v4.jpg)

**V5**　靴筒与后跟对齐，鞋底更贴近地面。

![V5 正侧背三视图](../assets/claude-ankles-v5.jpg)

V4 的膝盖和脚踝绑定点偏离游戏动作使用的骨轴。V5 保留大腿、小腿长度，按实测骨轴重排关节与腿部网格。上图站姿中，双脚踝相对小腿的最大局部位置偏差从 2.60 降至 0.001 个 Source 单位以内。另测了走路、跑步、蹲姿、跪姿和六组本地联网布娃娃。正式服表现待验证。

<a id="gemini"></a>

## 04　雷暴 · Gemini 娘 V4

![雷暴的正面和侧后方，猫耳、异色瞳和双侧飘带](../assets/heavy.jpg)

Chiffon · Gemini 4 Carbon 保留 70 根 RX 原骨的名称与层级、5,620 个动作编号、21 个姿态参数和 15 个物理体。V4 延续 V3 的手指绑定、腕部辅助骨与身高设置。解压时请保留 `models/rx_thunder_carbon/native_v4.mdl`。

[下载雷暴](https://github.com/huyuchengnb-rgb/rxsend-ar-character-packs/releases/download/v1.1.1/gemini-ar-thunder-v4.zip)　·　安装目录 `rx_ar_thunder_gemini_carbon`

<a id="ragdoll"></a>

### 雷暴倒地对照

同一组物理姿势下，左侧为 V3，右侧为 V4。可对照肩部、领口和上臂的连接位置。

![雷暴布娃娃同姿势对照，左为 V3，右为 V4](../assets/thunder-ragdoll.jpg)

V3 的各段渲染骨在倒地时分别跟随雷暴原骨，肩膀和脊柱容易被拉开。V4 将渲染骨按关节顺序连接，在保持骨段长度的同时跟随原骨旋转。

| 本地联机测试 | V3 | V4 |
| :--- | ---: | ---: |
| 右上臂根部最大局部位置偏差 | 5.774 | < 0.001 |
| 上胸脊柱最大局部位置偏差 | 3.756 | < 0.001 |
| 头颈连接最大局部位置偏差 | 1.740 | < 0.001 |
| 四组中伸长超过 1 单位的网格边合计 | 1,234 | 782 |

偏差以 Source 单位计，比较的是关节相对父骨的局部位置与供体目标位置。测试由本地服务端加载雷暴原版，隔离客户端加载替换包。另测了玩家死亡初期和稳定后的尸体。极端动作仍可能出现局部拉伸，正式服的额外脚本、装备与动态 IK 尚未验证。

[返回下载页](../README.md)
