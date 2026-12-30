---
layout: default
title: "Horizon Summary: 2026-12-30 (ZH)"
date: 2026-12-30
lang: zh
---

{% raw %}
> 从 137 条内容中筛选出 12 条重要资讯。

---

**科技博客**
1. [Neo98：在 Apple Silicon 上替换 Windows 98 底层](#item-tech-blog-1) ⭐️ 5.0/10
2. [2026 年波导技术与设计概览](#item-tech-blog-2) ⭐️ 4.0/10
3. [用麦克风估算微波爆米花爆裂率](#item-tech-blog-3) ⭐️ 4.0/10
4. [DIY GOES 接收站软件套件：一键部署与天线对准辅助](#item-tech-blog-4) ⭐️ 4.0/10

**足球与篮球**
1. [CBS 评安东尼·戴维斯交易：勇士冲冠，奇才重建](#item-sports-news-1) ⭐️ 8.0/10
2. [利兹联 5-0 客胜赫尔城升至英超第四](#item-sports-news-2) ⭐️ 7.0/10
3. [利拉德获准出战，此前因血栓疑虑缺阵](#item-sports-news-3) ⭐️ 7.0/10
4. [曼城客平埃弗顿，多纳鲁马被弃用](#item-sports-news-4) ⭐️ 6.0/10

**国内外热点**
1. [特朗普政府对古巴哈瓦那军事基地发动空袭](#item-general-news-1) ⭐️ 9.0/10
2. [贝安德称英国不能支持美轰炸古巴](#item-general-news-2) ⭐️ 9.0/10
3. [报道称哈瓦那遭美打击 古巴重提全民战争学说](#item-general-news-3) ⭐️ 9.0/10
4. [多国继续抗议美国空袭古巴](#item-general-news-4) ⭐️ 9.0/10

---

## 科技博客

<a id="item-tech-blog-1"></a>
### [Neo98：在 Apple Silicon 上替换 Windows 98 底层](https://hackaday.com/2026/12/29/windows-on-arm-try-98-on-apple-silicon/) ⭐️ 5.0/10

rss · Hackaday · 12月29日 09:00

**「背景」** Windows 95/98 是叠在 DOS 之上的 9x 系统，与 x86 平台绑定；作者想在现代 Mac 上尽可能原生地运行 Windows 98，而不是整机模拟。

**「方案」** Andreas Horvath 的 Neo98 利用这种分层设计，移除 DOS、原版 KERNEL32、USER32.DLL 和 GDI 图形层，用自研框架复刻 API 并把调用转交给宿主系统，因此在 ARM 上交给 macOS，在 x86-64 上也可运行于 Linux。这样 Explorer.exe 和完整 Win98 桌面能全屏显示，或在 Finder 中双击任意可执行文件并以 macOS 窗口运行。作者称项目在 Claude 协助下完成且仍有 bug，文章未给出性能数据。它与模拟器不同，也不同于 WINE：必须自行提供 Windows 98 安装光盘和产品密钥，仓库本身不能直接运行。评论者追问依赖硬件的旧游戏，作者回应多数 Win98 游戏经 DirectDraw、Direct3D、OpenGL 或 Glide 调用并由 Neo98 转给 Mac，DOS 游戏则用 DOSBox；选择 98 SE 是为游戏兼容性和 USB/HID 栈。

**「启示」** Neo98 展示的思路是保留原版 Windows 98 外壳而替换底层，这可能比整机模拟更能兼顾原生体验与现代硬件，但目前仍是一个缺少实测、依赖原版安装介质的早期项目。

**标签**: `#Windows 98`, `#retrocomputing`, `#Apple Silicon`, `#API emulation`, `#OS architecture`

---

<a id="item-tech-blog-2"></a>
### [2026 年波导技术与设计概览](https://www.edn.com/where-waveguides-and-their-designs-stand-in-2026/) ⭐️ 4.0/10

rss · EDN · 12月29日 09:08

**「背景」** 波导自 20 世纪 30 年代起用于以低损耗传输电磁能量，如今在卫星通信及毫米波、太赫兹等高频场景中仍被认真评估；尽管同轴电缆已可覆盖 100 GHz 以上，波导在功率容量和链路噪声方面的优势仍使其具有独特价值。

**「方案」** 作者指出，波导主要位于模拟信号链两端：在 LEO/MEO 卫星上行链路中连接功放与天线，以应对功率处理和热负载；在下行链路中连接天线与低噪声放大器（LNA），以降低噪声系数。矩形波导最常见，宽高比约为 2:1，以具有最低截止频率的 TE10 模工作；圆形波导较少见，但可支持 TE11 和 TE01 模，其中 TE01 适用于极低损耗和高功率。内表面粗糙度会直接造成损耗，材料选择则需在性能、重量和成本间权衡：铝较轻且耐腐蚀，但电热性能略逊于铜；黄铜和青铜便于精密弯折，镍耐高温且热膨胀系数低。镀层方面，银具有最高导电率和最低表面电阻，金用于长期防腐蚀，镍用于提高耐久性。制造路线包括金属粉末 3D 打印、铜箔包覆树脂软管（树脂会引入损耗）、薄金属片结构以及 PCB 中的共面或带状线方案，后者仅适合较低功率。介质波导由陶瓷或聚合物制成，依靠全内反射导波，可用于 Ku、Ka、Q、V 频段及光学和红外区域。作者引用 Fortune Business Insights 估算 2025 年美国波导市场为 15.4 亿美元、到 2034 年每年增长约 6%，但提醒这类预测的精度有限；与之相比，Yole Group 估算 2025 年 PCB 市场约为 880 亿美元，因此波导市场并不微不足道，但也相对有限。

**「启示」** 波导并非单一标准化器件，其形状、材料、镀层和制造方式都需围绕频率、功率、损耗、重量与成本进行折中；作者认为，对不熟悉该技术的设计者而言，供应商的应用工程支持有助于判断波导是否是复杂问题中的最佳方案。

**标签**: `#waveguides`, `#RF and microwave engineering`, `#materials selection`, `#transmission lines`, `#millimeter-wave`

---

<a id="item-tech-blog-3"></a>
### [用麦克风估算微波爆米花爆裂率](https://hackaday.com/2026/12/29/how-to-detect-microwave-popcorn-pops-reliably/) ⭐️ 4.0/10

rss · Hackaday · 12月29日 21:00

**「背景」** 微波爆米花的理想停止点是尽量爆完又不烧焦，但多数微波炉没有麦克风来自动判断；部分机型改用湿度感知蒸汽变化，评论区指出这还会受爆米花袋位置影响而不可靠。

**「方案」** 项目作者 Amarendra 的录音显示，加热时主要只有两种声音：机器低沉的持续嗡鸣，以及爆裂时短促尖锐的瞬态脉冲。他先录下尚未爆裂时的纯机器声作为噪声样本，从后续音频中减去该噪声轮廓，爆裂便清晰地凸显出来，再用一个简单阈值就能识别单次爆裂并统计其发生频率。这个办法的明显缺陷是同时爆开的多颗玉米会被合并成一次“爆裂”，但作者认为无需逐颗计数；一袋通常有 400 到 600 颗，只需跟踪整体进度。经验法则是当频率降到约每两秒一次时停止，手动很容易，自动化看起来也完全可行。评论区还提到可设想用定向耦合器检测爆裂时的反射功率，或把功率调低约三分之一来改善结果，但原文没有给出实现细节或对照数据。

**「启示」** 作者的核心结论是，借助噪声建模与阈值检测，用普通麦克风跟踪爆裂频率就足以逼近“听到爆裂变稀再停”的人工经验，说明这类自动停止功能并不需要复杂方案。

**标签**: `#audio signal processing`, `#event detection`, `#microwave popcorn`, `#embedded sensing`, `#thresholding`

---

<a id="item-tech-blog-4"></a>
### [DIY GOES 接收站软件套件：一键部署与天线对准辅助](https://hackaday.com/2026/12/29/software-upgrades-for-diy-goes-stations/) ⭐️ 4.0/10

rss · Hackaday · 12月29日 19:30

**「背景」** GOES 气象卫星处于地球静止轨道，持续向地面广播天气图像，接收者不需要跟踪机构或昂贵专用设备，只需一面提供足够增益的天线和现成的软件定义无线电硬件；真正的门槛在于软件配置的繁琐。

**「方案」** 作者介绍的 USRadioguy 软件套件在硬件达标后，用一个安装脚本即可在连接 SDR 的电脑上部署全部组件：Apache 服务器会把接收到的图像做成网页展示，同时装上现场编译的 goestools、接收机与解码器配置文件，并附带自动生成 24 小时视频循环和清理图像文件的脚本。套件还提供一个对准天线的辅助工具，它给出对应信号误码率的“vit average”数值，数值越低说明指向越准；由于卫星是静止的，达到合适数值后即可把天线固定。作者演示的系统一直运行良好，直到积雪压动天线使其轻微偏移，不过网页上的数据会几乎立刻暴露问题；若想接收更低的轨道卫星，则仍需某种跟踪机制。

**「启示」** 对 DIY 气象卫星接收站而言，把部署、展示与对准验证打包成一套脚本化工具，能把门槛从硬件拉到软件配置之上，而其代价是静态对准依赖天线不被外力扰动。

**标签**: `#GOES`, `#weather satellites`, `#software-defined radio`, `#satellite reception`, `#DIY`

---

## 足球与篮球

<a id="item-sports-news-1"></a>
### [CBS 评安东尼·戴维斯交易：勇士冲冠，奇才重建](https://www.cbssports.com/nba/news/anthony-davis-trade-grades-warriors-wizards-draymond-green-kristaps-porzingis-moses-moody/) ⭐️ 8.0/10

CBS 体育的萨姆·奎因发表交易评级分析，讨论一笔涉及安东尼·戴维斯的重磅交易：按文章所述，德雷蒙德·格林、克里斯塔普斯·波尔津吉斯、摩西·穆迪和一个无保护的 2032 年首轮签将前往奇才。文章认为，勇士得到戴维斯是为斯蒂芬·库里争取最后一次争冠机会，奇才则重新聚焦未来。该内容属于交易评级与分析，而非官方公告，文中交易细节也未在本稿中获得独立确认。若交易按所述完成，将同时改变两队的阵容结构和选秀资产。

rss · CBS Sports - NBA · 12月29日 20:21

**标签**: `#NBA`, `#Anthony Davis`, `#Golden State Warriors`, `#Washington Wizards`, `#Trade`

---

<a id="item-sports-news-2"></a>
### [利兹联 5-0 客胜赫尔城升至英超第四](https://www.theguardian.com/football/2026/dec/29/hull-leeds-premier-league-match-report) ⭐️ 7.0/10

据《卫报》报道，英超利兹联队在 12 月 29 日客场 5 比 0 大胜赫尔城，终结对手的主场不败纪录。卡尔弗特-勒温先拔头筹，贾斯汀和埃尔维迪在上半场结束前破门，斯塔赫在比赛末段连入两球。此役过后，丹尼尔·法尔克执教的球队升至英超第四，进入欧冠区。

rss · The Guardian - Football · 12月29日 21:37

**「背景」** 利兹联在周六负于阿斯顿维拉后迅速反弹，法尔克称这场胜利是“2026 年的完美收官”。赫尔城此役从后防到前场都缺少关键球员，其主场不败纪录就此告破。

**标签**: `#Premier League`, `#Leeds United`, `#Hull City`, `#match report`, `#top four`

---

<a id="item-sports-news-3"></a>
### [利拉德获准出战，此前因血栓疑虑缺阵](https://www.cbssports.com/nba/news/trail-blazers-damian-lillard-blood-clot-return/) ⭐️ 7.0/10

据 CBS Sports 记者 Jack Maloney 报道，波特兰开拓者队的达米安·利拉德已获准出战；他此前因血栓疑虑自 11 月 25 日起缺阵。报道确认了其医疗许可，但未提供具体复出日期或球队公告。

rss · CBS Sports - NBA · 12月29日 18:02

**标签**: `#NBA`, `#Portland Trail Blazers`, `#Damian Lillard`, `#Injury Update`, `#Player Availability`

---

<a id="item-sports-news-4"></a>
### [曼城客平埃弗顿，多纳鲁马被弃用](https://www.theguardian.com/football/2026/dec/29/everton-manchester-city-premire-league-match-report) ⭐️ 6.0/10

曼城在英超客场与埃弗顿互交白卷，主帅马雷斯卡将多纳鲁马放在替补席，由鲁利首发。鲁利做出关键扑救，挡出阿尔卡拉斯，帮助球队带走一分。马雷斯卡对球队未能缩小与阿森纳的差距感到遗憾；埃弗顿则终结联赛八轮不胜，莫耶斯在队长塔科夫斯基召集球员会议后看到球队表现明显改善。

rss · The Guardian - Football · 12月29日 22:22

**「背景」** 两队接下来还将在卡拉宝杯半决赛交手。

**标签**: `#Premier League`, `#Manchester City`, `#Everton`, `#Goalkeeping`

---

## 国内外热点

<a id="item-general-news-1"></a>
### [特朗普政府对古巴哈瓦那军事基地发动空袭](https://www.bbc.com/zhongwen/articles/ck8771p0lw3yo/trad?at_medium=RSS&amp;at_campaign=rss) ⭐️ 9.0/10

据 BBC 中文网报道，美国总统特朗普在连续数周预言古巴政权即将垮台之后，华盛顿方面对古巴哈瓦那的一处军事基地发动了空袭。报道称，特朗普为此次打击作出辩护，古巴方面誓言不屈服，古巴裔美国人的反应不一，古巴总统谴责了美国的袭击。该报道同时提到，西方盟国认为此次打击违反国际法。目前公开的报道细节有限，袭击的具体时间、规模与伤亡情况尚未在现有材料中得到确认，相关说法均出自上述报道。

rss · BBC Chinese · 12月29日 08:16

**「背景」** 报道称，在发动袭击之前，特朗普已连续数周公开预测古巴政权将走向垮台。此次对哈瓦那军事基地的打击，是这一表态之后出现的军事行动。

**「为何重要」** 报道显示，古巴方面已表示不屈服，古巴总统予以谴责，西方盟国则指此次打击违反国际法，后续行动方向仍不明朗。另据中国中央电视台相关报道，此次美军行动波及古巴居民区，多处民宅受损；相关情况目前仅见于上述媒体陈述。

**标签**: `#美国`, `#古巴`, `#军事冲突`, `#空袭`, `#地缘政治`

---

<a id="item-general-news-2"></a>
### [贝安德称英国不能支持美轰炸古巴](https://www.bbc.com/zhongwen/articles/c5744kdrkerpo/trad?at_medium=RSS&amp;at_campaign=rss) ⭐️ 9.0/10

据英国广播公司中文网 2026 年 12 月 29 日报道，在跨党派施压之后，贝安德表示，英国政府尚未看到足以证明美国对古巴采取军事行动具有正当理由的证据。报道称，贝安德还表示英国“不能支持”美国轰炸古巴。该报道仅引述了贝安德的这一表态，未提供更多证据或英国政府的正式回应。

rss · BBC Chinese · 12月29日 13:59

**「为何重要」** 贝安德的表态使英国政府是否会在外交上支持美国对古巴的军事行动成为待解问题；报道未说明英国政府的正式立场，也未提供美方回应。

**标签**: `#US-Cuba`, `#UK politics`, `#military strike`, `#diplomacy`, `#international relations`

---

<a id="item-general-news-3"></a>
### [报道称哈瓦那遭美打击 古巴重提全民战争学说](https://www.aljazeera.com/news/2026/12/29/could-havana-invoke-cubas-war-of-the-whole-people-doctrine?traffic_source=rss) ⭐️ 9.0/10

据半岛电视台报道，美国对哈瓦那发动打击后，古巴的“全民战争”学说重回政策中心。该报道称，这一学说将每一名公民都视为防御者。目前该报道未提供打击的规模、伤亡情况，也没有给出官方确认信息。

rss · Al Jazeera · 12月29日 21:44

**「背景」** “全民战争”学说将全体公民视为防御力量的一部分；据半岛电视台报道，在哈瓦那遭打击后，该学说再次成为古巴政策的焦点。

**「为何重要」** 报道所述打击的规模、伤亡与官方确认均未公布，这些关键信息仍待核实，也直接影响外界对事态程度的判断。

**标签**: `#Cuba`, `#United States`, `#military strikes`, `#War of the Whole People`, `#geopolitics`

---

<a id="item-general-news-4"></a>
### [多国继续抗议美国空袭古巴](https://www.aljazeera.com/video/newsfeed/2026/12/29/hands-off-cuba-protests-continue-over-us-air-strikes?traffic_source=rss) ⭐️ 9.0/10

据半岛电视台 12 月 29 日报道，日本、加拿大等国的抗议者举行集会，反对美国对古巴的空袭。报道以“从日本到加拿大”描述抗议范围，但未提供参与人数、具体地点或空袭的进一步细节。该报道也未说明美方或古巴方面是否对空袭作出确认或回应。

rss · Al Jazeera · 12月29日 20:01

**「为何值得关注」** 报道将日本和加拿大等地的抗议列为国际反应，但未说明抗议规模、空袭细节或相关方是否确认，外界对事件范围和影响的判断仍受限制。

**标签**: `#US-Cuba relations`, `#air strikes`, `#protests`, `#international reaction`

---
{% endraw %}
