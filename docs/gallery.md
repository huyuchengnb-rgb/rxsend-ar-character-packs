[← 返回下载页](../README.md)　·　[安装指南](install.md)　·　[素材署名](../CREDITS.md)

# 角色图鉴

全身图均为 Garry’s Mod 实拍，左侧为正面，右侧为背面或侧后方。雷暴全身图沿用 V4，第一人称对照使用 V4 和 V5。镜头按角色单独调整，身高请以游戏中同一地面的对照为准。

[急袭](#deepseek)　/　[突击](#gpt)　/　[死射](#claude)　/　[雷暴](#gemini)

<a id="deepseek"></a>

## 01　急袭 · DeepSeek 大肥鱼

![急袭的正面和侧后方，蓝发、鲸尾和深蓝女仆裙](../assets/range.jpg)

适配急袭角色的骨骼与动作，修正切换到死亡布娃娃时的拉伸。

[下载急袭](https://github.com/huyuchengnb-rgb/rxsend-ar-character-packs/releases/download/v1.1.2/deepseek-ar-range.zip)　·　安装目录 `deepseek娘替换ar急袭`

<a id="gpt"></a>

## 02　突击 · GPT 娘

![突击的正面和背面，白发、龙角、双翼和长尾](../assets/assault.jpg)

保留原版 15 个物理体，重新对齐死亡时的渲染关节。裙摆根部固定在初始姿态，裙摆仍能小幅摆动。倒地贴地时可能发生穿插。

[下载突击](https://github.com/huyuchengnb-rgb/rxsend-ar-character-packs/releases/download/v1.1.2/gpt-ar-assault.zip)　·　安装目录 `gpt娘替换AR突击`

<a id="claude"></a>

## 03　死射 · Claude 娘 V5

![死射的正面和侧后方，橙发与白色花纹长裙](../assets/elite.jpg)

恢复原模型的肩宽、躯干和腿长，补回 2,082 个面部三角面及 30 个表情。保留 70 个原骨骼编号与 17 个物理体，调整第三人称手部姿态和死亡时的关节接缝。V5 保留 V4 的蹲跪裙摆调整，重新对齐双腿和短靴。

[下载死射](https://github.com/huyuchengnb-rgb/rxsend-ar-character-packs/releases/download/v1.1.2/claude-ar-deadshot-v5.zip)　·　安装目录 `ar死射（不是区）Claude娘模型替换`

<a id="ankles"></a>

### 死射脚踝对照

下图均为相同站姿的正面、侧面和背面。注意鞋带的走向和后跟位置。

**V4**　靴筒向外弯，脚踝向内折。

![V4 靴筒与鞋底错开](../assets/claude-ankles-v4.jpg)

**V5**　靴筒与后跟对齐，鞋底更贴近地面。

![V5 正侧背三视图](../assets/claude-ankles-v5.jpg)

V4 的膝盖和脚踝绑定点偏离游戏动作使用的骨轴。V5 保留大腿、小腿长度，按实测骨轴重排关节与腿部网格。上图站姿中，双脚踝相对小腿的最大局部位置偏差从 2.60 降至 0.001 个 Source 单位以内。另测了走路、跑步、蹲姿、跪姿和六组本地联网布娃娃。正式服表现待验证。

<a id="gemini"></a>

## 04　雷暴 · Gemini 娘 V5

![雷暴的正面和侧后方，猫耳、异色瞳和双侧飘带](../assets/heavy.jpg)

Chiffon · Gemini 4 Carbon 保留 70 根 RX 原骨的名称与层级、5,620 个动作编号、21 个姿态参数和 15 个物理体。V5 保留原有身高、手指绑定、腕部辅助骨和 V4 的倒地修正。`models/rx_thunder_carbon/native_v4.mdl` 已更新，安装时请使用同包文件。

[下载雷暴](https://github.com/huyuchengnb-rgb/rxsend-ar-character-packs/releases/download/v1.1.2/gemini-ar-thunder-v5.zip)　·　安装目录 `rx_ar_thunder_gemini_carbon`

<a id="firstperson"></a>

### 雷暴第一人称对照

两图均为左侧 V4、右侧 V5。注意枪身左侧多出的一只手和紫色衣袖。两版都启用了双腿显示，武器使用独立的信浓手模。

**M600 持枪**

![持枪时 V4 多出一只抬起的手，V5 只显示握枪手模](../assets/thunder-hold.jpg)

**M600 换弹**

![换弹时 V5 保留信浓手套和雷暴双腿，移除了 V4 多出的手臂](../assets/thunder-reload.jpg)

绘制第一人称双腿时，游戏会复制人物身体并移动上身骨骼。V4 的手臂由另一组骨骼驱动，仍会出现在镜头里。V5 通过模型内部约束识别这组位移，把副本的手臂移出视野。包内不含 Lua，也不包含图中的信浓手模。

本地 GMod 对照了 13 组姿态。M600 持枪和换弹时，信浓手模的 45 根受检骨骼均与原来一致，死射对照也未见变化。第三人称逐动作采样了 5,621 个序列，每个序列取一个时间点。另测了 78 组联网动作样本、四组布娃娃和玩家死亡初期及稳定后的状态。正式服若采用不同的骨骼位移，修正可能不会触发。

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
