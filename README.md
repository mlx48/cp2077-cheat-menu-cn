# 赛博朋克 2077 中文作弊菜单（含《边缘行者》联动装备一键获取）

暂停菜单里的全中文作弊面板，基于 [RED Cheat Menu 2](https://www.nexusmods.com/cyberpunk2077/mods/30063) v1.2.0 汉化并扩展。
纯 Redscript 实现，**不依赖 CET、不依赖 RED4ext**，Windows 与 macOS 都能用。

> **仅供学习与个人单机娱乐使用。** 请勿用于任何联机、排行榜或商业场景；使用作弊功能可能影响成就与存档体验，请自行备份存档。

---

## 这个版本做了什么

| 项目 | 说明 |
| --- | --- |
| 界面汉化 | 面板标题、全部开关、倍率项、按钮、提示文案改为中文 |
| 新增「大卫夹克」按钮 | 一键拿到大卫·马丁内斯的黄夹克，不用做「边缘之外」支线 |
| 新增「丽贝卡霰弹枪」按钮 | 一键拿到丽贝卡的标志性霰弹枪 Guts |
| 新增「一键黑墙武器」按钮 | 一次发放厄瑞玻斯冲锋枪 + 篇章 6 型黑墙接入仓，绕过「一个行为系统组件只能造一件」的设计限制 |
| 新增「一键满配」按钮 | 等级/声望/技能拉满、属性与专长点给足、义体容量补到 424、随机 8 件顶级改装部件，且不触碰任何义体槽 |
| 发放结果真实校验 | 发放后读取背包实际数量确认成功，避免「提示成功但东西没来」 |
| 已验证游戏版本 | 2.51（build 5832355，macOS） |

原模组的全部功能都保留：无限生命 / 弹药 / RAM、超级潜行、穿墙飞行、快速破解光环、时间与倍率调节、加钱加组件加属性点等。

---

## 安装

### 前置：redscript

本作任何 `.reds` 脚本都需要 redscript 编译器。

- **Windows**：用 Vortex 安装 [redscript](https://www.nexusmods.com/cyberpunk2077/mods/1511) 即可。
- **macOS**：按 [REDmodding 官方 macOS 教程](https://wiki.redmodding.org/cyberpunk-2077-modding/for-mod-users/users-modding-cyberpunk-2077/modding-on-macos) 装好 redscript，确认游戏目录下存在 `engine/tools/scc`。

### 放置脚本

把本仓库的 `REDCheatMenu2.reds` 复制到：

```
<游戏目录>/r6/scripts/REDCheatMenu2.reds
```

macOS 上 `<游戏目录>` 通常是：

```
~/Library/Application Support/Steam/steamapps/common/Cyberpunk 2077
```

如果游戏装在外置硬盘的 Steam 库，就是那个库下的 `steamapps/common/Cyberpunk 2077`。

**只放这一个文件即可**，不要同时装原版 RED Cheat Menu 2，否则会重复定义、编译报错。

### 编译

装好 redscript 后，Steam 正常启动游戏时会自动编译。也可以手动编译确认没有报错：

```bash
cd "<游戏目录>"
./engine/tools/scc -compile ./r6/scripts
```

看到 `Compilation complete` 就是成功。日志在 `r6/logs/redscript_rCURRENT.log`。

### macOS 额外一步：必须走 mod 启动器

macOS 版从 Steam 直接点「开始游戏」加载的是**原版脚本缓存**，mod 不会生效。需要用启动脚本：

```bash
cd "<游戏目录>"
./launch_modded.sh
```

本仓库 `scripts/launch_modded.sh` 是一份可直接用的模板，复制到游戏根目录并赋可执行权限：

```bash
cp scripts/launch_modded.sh "<游戏目录>/launch_modded.sh"
chmod +x "<游戏目录>/launch_modded.sh"
```

它做三件事：编译 `r6/scripts` → 跑 `inputloader.pl` → 启动游戏本体。

另外 macOS 建议把 `engine/tools/inputloader.pl` 换成原模组页面提供的修正版，否则部分输入映射会失效。

---

## 使用

进游戏读档后按**暂停**，右侧就是中文作弊面板。

### 一键拿《边缘行者》联动装备

面板下方两个按钮：

| 按钮 | 物品 | 成功提示 |
| --- | --- | --- |
| **大卫夹克** | 大卫·马丁内斯的黄夹克 | 夹克已入手！ |
| **丽贝卡霰弹枪** | 丽贝卡的霰弹枪 Guts | 霰弹枪已入手！ |
| **智能武器套装** | 8 把锁定追踪武器 + 智能连接义体 | 套装 +N 件 |
| **一键黑墙武器** | 厄瑞玻斯 + 篇章 6 型黑墙接入仓 | 黑墙武器 +2 件 |
| **一键满配** | 等级/声望/技能/点数/容量 + 随机 8 件改装件 | 一键满配完成 |

点「智能武器套装」会依次尝试发放：斯基皮、源次郎、应龙、试作型信玄 Mk V、分则能成、八星冲、赫拉克勒斯 3AX、阿修罗，外加 **智能连接（Smart Link）义体**——顶级和低阶各一份，防义体容量不够装不上。每件单独校验，成功几件就报几件，没成功的会在提示行里以「缺：xxx」列出来，不会假装发成功。

义体拿到后是躺在背包里的未安装状态，要去**义体医生**那儿装到手掌槽位（2.0 之后义体只能在义体医生处安装）。装好后智能枪才有追踪锁定；不装的话智能枪当普通枪打。

- 提示成功 → 已进背包。夹克在物品栏的服装分类，霰弹枪在武器分类，直接装备
- 提示 **「未找到…记录」** → 说明当前游戏版本里这件物品的记录名又变了，见下文排查

夹克在 2.0 之后是纯外观，没有数值加成，价值在收藏；霰弹枪是实际能用的武器。

### 一键黑墙武器（《往日之影》里德线限定装备）

第四个自定义按钮，一次发放两件：

| 物品 | 类型 | 记录名 |
| --- | --- | --- |
| 厄瑞玻斯（Erebus） | 不朽动能冲锋枪 | `Items.Preset_Borg4a_HauntedGun` |
| 军用科技篇章 6 型（Canto MK.6） | 网络接入仓 / 操作系统义体 | `Items.HauntedCyberdeck_LegendaryPlusPlus`（5++ 档，无效时依次退到 5+、5） |

**为什么需要这个按钮**：正常流程里这两件共用同一个「行为系统组件（Behavioral System Component）」，全游戏只给一个，所以设计上只能**二选一**；而且必须 Firestarter 选帮里德抓百灵鸟，选帮百灵鸟整条线锁死。按钮直接各发一件，绕过这个限制。

发放后：

- 厄瑞玻斯进背包**武器栏**，直接装备。黑墙弹药是被动效果（命中挂义体故障、残血接近即死），不需要额外操作，但它**不能主动施放**黑墙网关
- 篇章 6 型是**未安装的义体**，要去**义体医生**装到操作系统槽，会顶掉当前操作系统。装上后 4 个破解槽里有 1 个被黑墙网关永久占用、占 33 义体容量；也只有装上之后才有「抬手传 5 个、机甲/机器人/炮塔瘫痪」的主动施放

每按一次各 +1，重复点会堆出多把。脚本只加物品，不播获取演出、不解锁成就、不改剧情选择。

### 一键满配（等级 / 属性 / 专长 / 容量 + 随机改装件）

第五个自定义按钮，一次把养成侧能升的全部推满，并随机发 8 件顶级改装部件。

| 项目 | 处理方式 |
| --- | --- |
| 等级、街头声望 | 循环 `AddExperience(GetRemainingExpForLevelUp(...))` 吃到上限；已满时该值返回 0，等于空转 |
| 五项技能 | 猎头 / 黑客 / 忍者 / 独狼 / 工程师各拉满 |
| 属性点 / 专长点 / 遗物点 | +95 / +120 / +15（五项属性 3→20 共需 85 点，留 10 点余量） |
| 义体容量 | 按 `+6 / +4 / +3 / +2` 分档补到 424 上限；每轮重算剩余空间，某轮容量没涨立即 `break`，不刷多余奖励件 |
| 改装部件 | 从 32 条传说档记录随机抽 8 件，按索引去重，不会重复发同一件 |

**为什么属性是给点数而不是直接改值**：引擎没有暴露稳定的「设置已分配属性」接口，硬改 stat 容易在存档里留下不一致。按钮只负责把点数给足，分配仍在 `人物` 面板里完成；等级、技能、义体容量是直接生效的。

**改装件的兼容性分两类**：

- `w_att_scope_*` / `w_muzzle_brake_*`（瞄具、枪口）在 2.5 一定装得上
- 按枪种的老插件（`HGMod` / `ShotgunMod` / `SmartMod` / `TechMod` / `PowerMod` / `ARSMGLMGMod` / `MeleeMod`）记录仍在 TweakDB 里，但 2.0 改过武器插件槽规则，可能装不上，只能收藏或出售

**不碰义体槽**：这段逻辑只加点数、只发容量奖励件，不动任何已装义体，所以智能连接（自动瞄准）与篇章 6 型（黑墙接入仓）原样保留，状态栏也会回显这一点。

同理，池子里的记录名不是猜的——用同样的 CRC32 方法扫了 268 个候选，命中 88 条，只取传说档入池。

### 手动给任意物品

面板底部输入框填物品 ID，点 **「给予物品」**。

**不要带 `Items.` 前缀**，菜单会自动补上。例如：

| 想输入的内容 | 实际发放 |
| --- | --- |
| `MQ049_martinez_jacket` | 大卫的夹克 |
| `Preset_Carnage_Edgerunners` | 丽贝卡的霰弹枪 Guts |
| `money` | 欧元 |

### 其余功能

开关类直接点，倍率类用 `+` / `-` 调整，通缉等级可锁定在默认 / 关闭 / 1–5 级。穿墙飞行是**快速连按两次跳跃**进入或退出。

---

## 联动装备的实现与坑

这部分值得单独说明，因为踩坑过程本身就是个通用的排查方法。

### 坑 1：`TDBID.IsValid` 不代表物品存在

原版「给予物品」的判断是：

```redscript
let itemID = ItemID.FromTDBID(TDBID.Create("Items." + txt));
let valid = TDBID.IsValid(ItemID.GetTDBID(itemID));
```

`TDBID.IsValid` 只校验 **ID 本身格式是否合法**，不检查 TweakDB 里是否真有这条记录。
所以填一个格式正确但不存在的名字，它照样返回 true、照样提示成功，而背包里什么都没有。

本版本的按钮改成**发放后查背包实际数量**：

```redscript
ts.GiveItem(player, itemID, 1);
if ts.GetItemQuantity(player, itemID) > 0 {
  found = candidates[i];   // 只有真的拿到了才算成功
  break;
}
```

### 坑 2：网上流传的 ID 不一定对应当前版本

- `Items.Jacket_21_edgerunners_01` —— 从游戏外观名 `t2_jacket_21_edgerunners_01_` 反推出来的，**2.51 里不存在**
- `Items.MQ049_martinez_jacket` —— 1.6 时代的老代码，**2.51 里依然有效**，这才是正确答案

### 离线校验物品 ID 是否存在的方法

TweakDB 用 **CRC32** 作为记录名哈希。可以直接在 `r6/cache/tweakdb.bin` 里搜这个名字的 CRC32 小端字节序，命中即存在：

```python
import zlib, struct

data = open('r6/cache/tweakdb.bin', 'rb').read()

def exists(name: str) -> int:
    return data.count(struct.pack('<I', zlib.crc32(name.encode()) & 0xFFFFFFFF))

print(exists('Items.MQ049_martinez_jacket'))        # 3  → 存在
print(exists('Items.Jacket_21_edgerunners_01'))     # 0  → 不存在
print(exists('Items.Preset_Carnage_Edgerunners'))   # 3  → 存在（丽贝卡霰弹枪）
print(exists('Items.Pants_21_basic_01'))            # 3  → 存在（已知有效，作对照）
print(exists('Items.Totally_Bogus_Name_XYZ'))       # 0  → 不存在（阴性对照）
```

注意：**名字字符串在 `tweakdb.bin` 里搜不到，不代表记录不存在**。只被任务奖励引用、不出现在商店或掉落表里的物品，其记录名只以哈希形式存储，字符串池里没有。所以直接 grep 字符串会误判，必须走哈希。

各按钮都内置了一串候选名并按顺序尝试，配合上面的真实数量校验，版本改名时也能自动落到正确的那个。发放与提示逻辑抽成了 `TryGiveItemCandidates` 和 `ShowItemGiveStatus` 两个方法，想再加别的装备按钮，照着 `OnCustomBtn3` / `OnCustomBtn4` 填候选名即可。

黑墙两件同样跑过这套离线校验（2.51，`tweakdb.bin` + `tweakdb_ep1.bin` 合并统计）：

```
  3  Items.Preset_Borg4a_HauntedGun
  5  Items.HauntedCyberdeck_LegendaryPlusPlus
  5  Items.HauntedCyberdeck_LegendaryPlus
 13  Items.HauntedCyberdeck_Legendary
 44  Items.Preset_Chao_Default          # 已知有效的对照项（A-22B 超式）
  0  Items.Totally_Bogus_Name_XYZ       # 阴性对照
```

计数大于 0 即记录存在（同一哈希会被多条扁平记录引用，所以数字不是 1）。

---

## 兼容性

- 已在 **2.51 / macOS / Apple Silicon** 上编译通过并实机验证
- 脚本共 hook 一百余个游戏方法与字段，游戏小版本更新后建议重新跑一次 `scc -compile` 确认没有 API 变动
- 与同样修改暂停菜单的模组（如旧版 MenuMod、Debug and Cheat）冲突，只能留一个

## 常见问题

**面板没出现**
macOS 八成是从 Steam 直接启动的，改用 `launch_modded.sh`。Windows 检查 redscript 是否装好、`r6/logs` 里有没有编译报错。

**点了按钮提示成功但背包没有**
你用的是原版脚本。本版本已修掉这个问题，确认覆盖的是本仓库的 `REDCheatMenu2.reds`。

**编译报错 duplicate / already defined**
同时装了原版和本版，删掉其中一个。

**游戏更新后 mod 失效**
更新会覆盖 `r6/cache/final.redscripts`，重新编译一次即可；旧缓存会自动备份为 `final.redscripts.bk`。

---

## 致谢与许可

- 原模组 **RED Cheat Menu 2** 作者 **usarandom**，项目页 <https://www.nexusmods.com/cyberpunk2077/mods/30063>。作者在权限说明中写的是「Do whatever, have fun!」，本仓库据此进行汉化与功能扩展，原始版权归原作者所有。
- 感谢 redscript 与 REDmodding 社区，特别是 Mac 平台的模组支持文档。
- 本仓库的汉化文本、「大卫夹克」按钮与校验逻辑为附加改动，同样仅供学习使用。
- 《赛博朋克 2077》《边缘行者》相关名称与素材版权归 CD PROJEKT RED 及相关权利人所有。