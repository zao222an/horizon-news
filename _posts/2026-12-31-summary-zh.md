---
layout: default
title: "Horizon Summary: 2026-12-31 (ZH)"
date: 2026-12-31
lang: zh
---

{% raw %}
> 从 187 条内容中筛选出 12 条重要资讯。

---

**科技博客**
1. [四倍提升数字电位器旋钮分辨率](#item-tech-blog-1) ⭐️ 5.0/10
2. [火柴盒学习机与早期强化学习](#item-tech-blog-2) ⭐️ 5.0/10
3. [免费可定制的卡扣式机甲手办生成器](#item-tech-blog-3) ⭐️ 5.0/10
4. [无需硬件改造：Apple II 读取 NES/SNES 手柄](#item-tech-blog-4) ⭐️ 5.0/10

**足球与篮球**
1. [桑托斯门将迪奥热内斯遇难](#item-sports-news-1) ⭐️ 8.0/10
2. [丘萨替补首触破门，利物浦逆转维拉](#item-sports-news-2) ⭐️ 7.0/10
3. [阿森纳 2-1 逆转富勒姆，齐奥利斯锁定胜局](#item-sports-news-3) ⭐️ 7.0/10
4. [拉姆塞出任布里斯托尔城主教练](#item-sports-news-4) ⭐️ 7.0/10

**国内外热点**
1. [报道称美轰炸古巴的拉美战略影响](#item-general-news-1) ⭐️ 9.0/10
2. [美国民众对轰炸古巴反应不一](#item-general-news-2) ⭐️ 9.0/10
3. [中俄在联合国谴责美国对古巴动武](#item-general-news-3) ⭐️ 9.0/10
4. [美国空袭古巴 哈瓦那港船厂受损](#item-general-news-4) ⭐️ 9.0/10

---

## 科技博客

<a id="item-tech-blog-1"></a>
### [四倍提升数字电位器旋钮分辨率](https://www.edn.com/quadruple-digital-pot-control-knob-resolution/) ⭐️ 5.0/10

rss · EDN · 12月30日 13:00

**「背景」** 手动调节数字电位器通常依赖上/下按钮，但作者认为这种操作方式不如旋转旋钮自然。低成本的双向增量式旋转编码器可提供更符合直觉的旋钮界面，不过其原始分辨率可能偏粗。

**「方案」** 文中以每转 24 个正交脉冲的接触式编码器为例：最初只把 A 相信号经 RC 消抖和施密特触发器整形后送入数字电位器的边沿触发时钟端，在 A 相由通到断时执行一次加/减，并由 A、B 两相的相位关系决定顺时针递增、逆时针递减。这样每转只有 24 步，相邻脉冲之间相隔 15 度，128 档数字电位器从一端调到另一端需要 5 又 1/3 圈，操作较慢。改进方案加入 LS7184 正交时钟转换器，利用 A、B 两路信号在接通和断开时都能提供旋转信息的特点，而原电路只用了 A 相闭合，从而把每转增量提高到 96 步。于是 128 档电位器从限位到限位只需 1 又 1/3 圈，且仅小幅增加元件数量。作者强调这是一种更充分地利用编码器已有信息来节省操作时间的电路设想，并未给出实测性能或进一步的实现权衡。

**「启示」** 正交解码的价值在于充分提取编码器两相、双边沿所携带的信息；以此换取四倍分辨率，只需少量额外硬件，就能让旋钮式数字电位器控制更接近自然、高效的手动调节体验。

**标签**: `#digital potentiometers`, `#rotary encoders`, `#quadrature decoding`, `#circuit design`

---

<a id="item-tech-blog-2"></a>
### [火柴盒学习机与早期强化学习](https://hackaday.com/2026/12/30/even-a-pile-of-matchboxes-can-learn/) ⭐️ 5.0/10

rss · Hackaday · 12月30日 15:00

**「背景」** 现代大语言模型的权重在训练后固定，开启新会话并不会继续学习；但文章指出，学习机制可以非常简单，早期人工智能甚至用一堆火柴盒就实现了。

**「方案」** 1961 年，Donald Michie 与 Roger Chambers 造出用 304 个火柴盒和彩色珠子下井字棋的 MENACE。作者解释，先手玩家可能遇到的状态在合并旋转、镜像后只有 304 种（各轮为 1、12、108、183 个），每个盒子装若干珠子，颜色对应棋盘九格，只放入该状态下的合法走法；人随机摇出一颗珠子作为走子，再按胜负调整：赢则放回该珠并加三颗同色珠，平局加一颗，输则不放回，且开局盒子每色放四颗、后续依次为三、二、一颗，以免一次失败永久抹掉某步。由此盒子对应状态、珠子对应权重、训练就是增减珠子；文章还介绍了 Martin Gardner 的 24 盒 Hexapawn，以及靠人类问答构建二叉树的动物猜谜程序，并指出后者依赖“知识工程”。有评论者补充，火柴盒只是存储，实际执行仍靠人。

**「启示」** 作者认为，这些装置虽简陋，却是现代强化学习与早期 AI 的踏脚石；把复杂系统追溯到最简单的实体模型，有助于真正理解学习，而今天的技术未来也可能显得同样古朴。

**标签**: `#reinforcement learning`, `#AI history`, `#MENACE`, `#educational`, `#matchbox computing`

---

<a id="item-tech-blog-3"></a>
### [免费可定制的卡扣式机甲手办生成器](https://hackaday.com/2026/12/30/make-a-mini-mechanic-manikin/) ⭐️ 5.0/10

rss · Hackaday · 12月30日 12:00

**「背景」** 假期里新到一台 3D 打印机，很多人第一反应就是打印可动人形，但要从零设计带关节和装甲的模型并不容易。作者介绍了 Danilo 发布的一套免费卡扣式机器人素体，作者本人直接表示“请偷走我的作品”。

**「方案」** 其核心是一个交互式网站：用户可从几套高达或机甲风格的预设中挑选，调整装甲的厚度、纹理与配色，生成能卡在球窝关节骨架上的外壳；网站还会检查装甲配合，确保穿上外壳后模型仍可摆姿势。作者提到该网站还提供 AI MCP 接口，用于调整设计细节，但对目标年龄段的孩子来说，配置门槛偏高。他在下载 Bambu 格式的.3MF 后在 Prusa XL 上打印，结果颜色设置没有传递过去，好在压缩包中附有按颜色分组的 STL 文件，于是用它们打印约四小时，得到一套多色零件。他认为装配说明是最精彩的部分：动画逐步指出该取用哪个零件，并演示如何剥离内置支撑；支撑量很大，作者建议备一把止血钳来处理细小部位。骨架本身也有让孩子（以及大人）进一步改装的潜力。

**「启示」** 这套免费、可修改的卡扣式素体把“打印自己的可动模型”变成亲子可以一起动手的低门槛项目，而真正影响体验的往往是跨打印机兼容性和支撑清理这类细节。

**标签**: `#3D printing`, `#snap-fit assembly`, `#articulated figures`, `#maker projects`, `#printer compatibility`

---

<a id="item-tech-blog-4"></a>
### [无需硬件改造：Apple II 读取 NES/SNES 手柄](https://hackaday.com/2026/12/30/nes-snes-controllers-can-work-on-apple-ii-no-hardware-mods-needed/) ⭐️ 5.0/10

rss · Hackaday · 12月30日 09:00

**「背景」** Apple II 的 16 针游戏端口原本用于读取模拟摇杆电位器，而 NES/SNES 手柄采用串行协议，需要主机主动锁存并逐位提供时钟，两者在接口和协议层面并不兼容。

**「方案」** 作者 Adrian 的做法是在不加入微控制器、也不改动主机和手柄硬件的前提下，仅用一条自制转接线把两者连接起来。关键利用 Apple II 游戏端口的通用 I/O 能力进行软件模拟：由“Annunciator”输出引脚产生 Nintendo 手柄所需的锁存和时钟信号，再用数字开关输入读取串行数据线，以汇编程序完成位操作通信。代价是现有游戏必须打补丁才能识别并读取这种新输入；作者演示了包括经典作品《Karateka》在内的多款游戏，认为相比模拟摇杆，这类数字手柄通常能带来更顺手的操作。不过原文只给出原理级描述，没有提供接线、代码或时序细节。

**「启示」** 这说明老式计算机游戏端口的通用 I/O 引脚可以通过软件位操作承担原本不属于它的串行协议，但其可用性依赖针对具体程序打补丁，并非即插即用。

**标签**: `#Apple II`, `#retrocomputing`, `#game controllers`, `#bit-banging`, `#hardware hacking`

---

## 足球与篮球

<a id="item-sports-news-1"></a>
### [桑托斯门将迪奥热内斯遇难](https://www.theguardian.com/football/2026/dec/30/santos-goalkeeper-diogenes-boat-accident-brazil) ⭐️ 8.0/10

桑托斯俱乐部确认，25 岁的门将迪奥热内斯·维尼修斯（Diógenes Vinicius）在巴西里约热内卢州沿海城镇布济乌斯附近的一起船只事故中遇难，遗体已被找到。据《卫报》报道，这起事故还造成他 11 个月大的儿子米格尔·维尼修斯、他的母亲维尔玛·玛丽亚·席尔瓦以及孩子的保姆卡蒂亚·雷吉娜·努内斯死亡。俱乐部表示“怀着难以言喻的悲痛”宣布其去世，并设立三天官方哀悼期，同时将向家属提供协助。

rss · The Guardian - Football · 12月30日 15:43

**「背景」** 迪奥热内斯此前已在桑托斯成长为球队的首发门将。

**标签**: `#Brazil football`, `#Santos`, `#Diógenes`, `#Club statement`, `#Obituary`

---

<a id="item-sports-news-2"></a>
### [丘萨替补首触破门，利物浦逆转维拉](https://www.theguardian.com/football/2026/dec/30/aston-villa-liverpool-premier-league-match-report) ⭐️ 7.0/10

据《卫报》报道，12 月 30 日英超利物浦客场逆转击败阿斯顿维拉。维拉在明斯上半场被罚下时仍以 2-0 领先，但利物浦随后反扑。替补登场的丘萨首次触球即破门，库马斯和维尔茨在比赛后段相继进球，将比分拉开；库马斯最后时刻还错失了一次将比分扩大到六球的机会。

rss · The Guardian - Football · 12月30日 22:25

**「背景」** 丘萨加盟利物浦后出场时间一直有限；报道称，他目前已有 3 个英超进球，而英超首发次数为 2 次。

**标签**: `#Premier League`, `#Liverpool`, `#Aston Villa`, `#Federico Chiesa`, `#Match report`

---

<a id="item-sports-news-3"></a>
### [阿森纳 2-1 逆转富勒姆，齐奥利斯锁定胜局](https://www.theguardian.com/football/2026/dec/30/fulham-arsenal-premier-league-match-report) ⭐️ 7.0/10

据《卫报》比赛报道，阿森纳在英超客场对阵富勒姆的比赛中先失球，随后以 2-1 完成逆转。齐奥利斯为阿森纳打入锁定胜局的一球。此役过后，阿森纳继续以 6 分优势领跑英超积分榜。

rss · The Guardian - Football · 12月30日 21:47

**标签**: `#Premier League`, `#Arsenal`, `#Fulham`, `#match report`, `#comeback win`

---

<a id="item-sports-news-4"></a>
### [拉姆塞出任布里斯托尔城主教练](https://www.theguardian.com/football/2026/dec/30/aaron-ramsey-appointed-bristol-city-head-coach-oxford-united) ⭐️ 7.0/10

布里斯托尔城已确认任命阿伦·拉姆塞为球队主教练，合同为期三年半，他的任务是带领这支英冠球队完成保级。拉姆塞的首场比赛是周五主场对阵西汉姆联；布里斯托尔城周二主场 0 比 3 不敌斯托克城后降至英冠第 23 位，已连续 11 场不胜，自 10 月 31 日以来没有胜绩。36 岁的拉姆塞是前阿森纳中场，此次从牛津联加盟。

rss · The Guardian - Football · 12月30日 17:00

**「背景」** 拉姆塞退役后曾于 2024-25 赛季末在儿时俱乐部卡迪夫城担任三场代理主教练，随后在牛津联完成首段全职执教，本赛季率队排名英甲第二。牛津联周二 1 比 2 不敌布罗姆利一战并非由他指挥。

**标签**: `#Championship`, `#Bristol City`, `#Aaron Ramsey`, `#managerial appointment`, `#relegation battle`

---

## 国内外热点

<a id="item-general-news-1"></a>
### [报道称美轰炸古巴的拉美战略影响](https://www.bbc.com/zhongwen/articles/cv622x0y9g75o/trad?at_medium=RSS&amp;at_campaign=rss) ⭐️ 9.0/10

BBC 中文报道称，其访问了研究中美关系及拉丁美洲事务的专家，梳理中国与古巴之间的关系联系，并分析美国军事行动背后的战略考量及其潜在影响。该报道围绕所称美国轰炸古巴一事展开，但所给摘要未提供行动日期、官方确认或具体行动细节。

rss · BBC Chinese · 12月30日 01:53

**「为何重要」** 报道提出的核心问题是，这一事态可能如何影响中国在拉丁美洲的战略部署；不过，所给材料未提供足以评估具体后果的确认信息或行动细节。

**标签**: `#US-Cuba`, `#China-Latin America`, `#geopolitics`, `#military strike`, `#BBC Chinese`

---

<a id="item-general-news-2"></a>
### [美国民众对轰炸古巴反应不一](https://www.bbc.com/zhongwen/articles/ck4ggpy2zp71o/trad?at_medium=RSS&amp;at_campaign=rss) ⭐️ 9.0/10

BBC 中文报道称，一些美国民众对轰炸古巴表示欢迎，另一些人则担心美国可能因此被卷入又一场冲突。报道未提供此次军事行动的时间、规模、伤亡情况或官方确认信息，因此美国公众反应的具体范围尚不明确。

rss · BBC Chinese · 12月30日 10:13

**标签**: `#US-Cuba relations`, `#military strike`, `#public opinion`, `#international security`

---

<a id="item-general-news-3"></a>
### [中俄在联合国谴责美国对古巴动武](https://www.bbc.com/zhongwen/articles/cmvggezz7wn5o/trad?at_medium=RSS&amp;at_campaign=rss) ⭐️ 9.0/10

据 BBC 中文报道，在联合国安理会就古巴局势举行的紧急公开会上，俄罗斯与中国代表均谴责美国对古巴发动的袭击，美方则为该行动进行辩护。联合国秘书长古特雷斯表示，美方行动违反国际法。报道未提供袭击的时间、地点、规模或伤亡等细节，上述说法均来自相关各方的表态。

rss · BBC Chinese · 12月30日 04:14

**「关注焦点」** 联合国秘书长对行动违反国际法的判断，使争议集中于该军事行动的合法性以及安理会后续如何应对；目前尚无公开信息显示安理会是否就此采取进一步行动。

**标签**: `#US airstrike on Cuba`, `#China-Russia diplomacy`, `#United Nations`, `#International law`, `#Geopolitical tension`

---

<a id="item-general-news-4"></a>
### [美国空袭古巴 哈瓦那港船厂受损](https://www.bbc.com/zhongwen/articles/cw077z4n8kgvo/trad?at_medium=RSS&amp;at_campaign=rss) ⭐️ 9.0/10

据 BBC 中文报道，美国于周一（28 日）对古巴发动空袭。该报道的标题称，此次行动由特朗普下令。报道援引最新卫星影像称，古巴首都哈瓦那港内的一处造船厂受损。BBC 中文提供的摘要未提及人员伤亡、行动规模或美古双方的官方回应，相关细节尚未得到独立核实。

rss · BBC Chinese · 12月30日 09:42

**「为何重要」** 报道未提供伤亡情况、破坏范围以及华盛顿与哈瓦那的官方表态，因此此次空袭的规模及其后续影响仍是待确认的问题。

**标签**: `#古巴`, `#美国`, `#军事冲突`, `#国际新闻`, `#卫星影像`

---
{% endraw %}
