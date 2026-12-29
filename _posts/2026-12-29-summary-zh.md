---
layout: default
title: "Horizon Summary: 2026-12-29 (ZH)"
date: 2026-12-29
lang: zh
---

{% raw %}
> 从 146 条内容中筛选出 9 条重要资讯。

---

**科技博客**
1. [磁带降噪：压缩扩展与自适应偏磁](#item-tech-blog-1) ⭐️ 6.0/10
2. [声学相机：让声音来源可视化](#item-tech-blog-2) ⭐️ 5.0/10
3. [拆解长距 2.5G SFP 光模块](#item-tech-blog-3) ⭐️ 4.0/10
4. [ESP32-C3 开放原始 FTM 时间戳](#item-tech-blog-4) ⭐️ 4.0/10

**足球与篮球**
1. [拉亚称阿森纳须适应更艰难的英超争冠](#item-sports-news-1) ⭐️ 6.0/10

**国内外热点**
1. [特朗普称不签芯片出口管制法案](#item-general-news-1) ⭐️ 8.0/10
2. [喜马拉雅山区降水创新高 至少 12 人死](#item-general-news-2) ⭐️ 8.0/10
3. [人工智能法草案提请全国人大常委会初次审议](#item-general-news-3) ⭐️ 8.0/10

**社交平台热梗**
1. [“雪地卖霉豆腐”成台湾赏雪游新玩法](#item-internet-memes-1) ⭐️ 6.0/10

---

## 科技博客

<a id="item-tech-blog-1"></a>
### [磁带降噪：压缩扩展与自适应偏磁](https://hackaday.com/2026/12/28/the-noise-reduction-systems-that-addressed-audio-tapes-flaws/) ⭐️ 6.0/10

rss · Hackaday · 12月28日 15:30

**「背景」** 模拟磁带通过磁化颗粒记录音频波形，但磁介质本身存在嘶声噪声底，且高频灵敏度会衰减。盒式磁带成为标准后，带速和带宽难以像开盘机那样调整，这些缺陷更难规避。

**「方案」** 作者梳理的降噪思路并非改造硬件，而是用信号处理绕开材料限制。dbx 和杜比 NR 采用压缩扩展：录音前分频段提升高频并压缩动态范围，播放时反向扩展和去加重；所需压缩量从杜比 A 的约 10 dB、B 的约 9 dB，到 C 的 15 dB 以及 SR/S 的最高约 25 dB 不等，DNR/DNL 则主要靠滤波。杜比 HX Pro 改用自适应偏磁，在录音时调整写磁头偏流以改善高频响应，无需专用解码芯片。作者用 1997 年的 Pioneer CT-W205R 和仍在产的 Maxell UR 90 Type I 带实测：关闭降噪时嘶声明显，开启杜比 C 可压掉大部分嘶声并提升清晰度，但若在无杜比 C 解码的机器上播放，预加重的高频会显得偏亮；杜比 B/S 录音也有类似兼容性问题。杜比 A/SR/HX 多用于专业设备，B/C/S 进入消费市场，而杜比在 2010 年代停止授权后，新机不再配备这些降噪。

**「启示」** 这些系统通过预加重、压缩与反向解码，在有限磁带动态范围上换取更低噪声和更好的高频响应；但编码与解码必须匹配，否则声音反而失真，而授权终止和兼容设备稀缺也使这类技术难以延续到新设备。

**标签**: `#magnetic tape`, `#noise reduction`, `#Dolby NR`, `#companding`, `#analog audio`

---

<a id="item-tech-blog-2"></a>
### [声学相机：让声音来源可视化](https://www.edn.com/seeing-sound-demystifying-the-design-of-acoustic-cameras/) ⭐️ 5.0/10

rss · EDN · 12月28日 07:39

**「背景」** 工程测量常关注电压、电流、温度和振动，但声音在复杂环境中会被反射和其他声源掩盖，仅靠耳朵很难准确定位噪声源。声学相机将光学相机与麦克风阵列结合，把空气中的声压波转换为实时声像图。

**「方案」** 它依靠麦克风阵列和延迟求和波束成形工作：声波在室温空气中的速度约为 343 m/s，到达各麦克风的时差常只有几微秒，因此所有 MEMS 麦克风或 ADC 通道必须高度同步采样，否则会模糊声像、降低定位精度。阵列几何也决定空间分辨率和可分辨声源的能力：环形阵列简单且覆盖对称，螺旋等非均匀布局有助于减少空间模糊。处理时，系统按飞行时间差对每个通道的数字信号施加延迟后求和，使目标方向的信号相长干涉增强、其他方向相消，相当于不移动硬件就把“听束”指向空间任意点。文中提到使用 345 个 MEMS 麦克风、200 kHz 采样的设备，以及 64 个麦克风配合 FPGA 的实现；应用包括汽车和航空的风噪、异响定位，工业压缩空气泄漏、高压设备局部放电及轴承、电机早期故障检测。

**「启示」** 作者认为，声学相机的意义在于把不可见的声学线索变成可操作的视觉信息；随着 MEMS 麦克风更小、更便宜且处理能力提升，它正从专业实验室进入工厂、测试车辆和便携维护工具。真正起作用的不是单个麦克风，而是同步阵列与波束成形共同形成的空间定位能力。

**标签**: `#acoustic imaging`, `#beamforming`, `#MEMS microphones`, `#predictive maintenance`, `#signal processing`

---

<a id="item-tech-blog-3"></a>
### [拆解长距 2.5G SFP 光模块](https://www.edn.com/disassembling-a-sfp-module-tailored-for-the-long-haul/) ⭐️ 4.0/10

rss · EDN · 12月28日 13:00

**「背景」** 作者继续其 SFP 模块拆解系列，这次对象是在 Amazon Resale 以 10.47 美元购入的 QSFPTEK 2.5Gbase-ZX+。商品页标题称 ZX+、描述却称 ZR+，作者确认实际为 ZX+：2.5Gbps 对应 SFP，而 ZR+属于 10Gbps SFP+；他并把它与先前 1.25Gbps、1310nm、20km 的 TP-Link 单模模块比较，追问 120km、1550nm 的差距究竟来自内部元件还是发射能力。

**「方案」** 拆解时需先将锁扣拨到行程中点以收回固定销，再撬开两侧压痕卡扣；作者用缝纫针勉强把卡扣从外壳内拔出，最后卸下一颗螺丝取出 PCB。板子一面只有一颗 24C08A 8Kbit 两线 I²C 串行 EEPROM，作者从其带弧线的“W”标志猜测是 Winbond 但未确认；另一面是据信来自 Semtech 的 GN25L96 3.1Gbps 激光驱动器及 G/EPON ONU 收发器，较上一款单模模块中的 1Gbps Uxfastic UX3320 有所提升。不过，激光器和接收器肉眼看去与前代 LX/LR 单模模块无明显差别，文章没有给出测量或性能数据，也未解释 120km 如何实现。

**「启示」** 这次拆解的价值在于记录低成本长距模块的封装、拆解手法和器件选型，并显示速率相关芯片的升级；但它并未说明 120km 传输究竟靠哪些设计或参数实现，因此更多是实物观察而非长距性能的验证。

**标签**: `#SFP module teardown`, `#optical transceivers`, `#long-haul fiber`, `#hardware disassembly`, `#component identification`

---

<a id="item-tech-blog-4"></a>
### [ESP32-C3 开放原始 FTM 时间戳](https://hackaday.com/2026/12/28/40c3-liberating-distance-measurement-on-the-esp32-c3/) ⭐️ 4.0/10

rss · Hackaday · 12月29日 00:00

**「背景」** ESP32-C3 的 WiFi 精细时间测量（FTM）由闭源固件直接给出距离估计，虽然足以应付简单的点对点测距，却拿不到底层时间戳，难以支撑更灵活的应用。

**「方案」** 在 40c3 上，Daniel von Kirschten 与 maxdos 逆向 ESP32-C3 的闭源 WiFi 栈，直接暴露 FTM 数据中的原始时间戳。FTM 的流程是一端发出带时间戳的包，另一端接收并以自己的时间戳确认，固件据此算出距离；报道指出这些时间戳具有纳秒级分辨率，按飞行时间可推算到约 30 厘米（1 英尺）的精度。拿到原始数据后，接收端可在混杂模式下监听，并结合多个已知位置接收器的时间差到达（TDOA）实现室内定位；演讲演示还利用对任意载荷打时间戳的能力，做出类似 Apple Watch 的安全近距离开锁。相关代码已开源，团队下一步正尝试逆向其他芯片的 FTM 实现，例如大多数 Android 手机使用的 Broadcom 芯片，但报道未给出具体实现细节或实测结果。

**「启示」** 释放原始 FTM 时间戳，让一袋廉价 ESP32 就有机会承担室内定位与近距感知，也凸显了逆向其他厂商闭源 FTM 栈的价值。

**标签**: `#ESP32-C3`, `#WiFi FTM`, `#indoor localization`, `#reverse engineering`, `#open-source hardware`

---

## 足球与篮球

<a id="item-sports-news-1"></a>
### [拉亚称阿森纳须适应更艰难的英超争冠](https://www.theguardian.com/football/2026/dec/28/david-raya-feels-premier-league-harder-arsenal-title-defence) ⭐️ 6.0/10

阿森纳门将拉亚表示，上赛季夺冠对再次争冠没有帮助，球队必须适应竞争日益激烈的英超，并称“今年够用的标准已经不够”。周日阿森纳客场 1 比 1 被水晶宫逼平，这是他们近 7 轮联赛的第 5 场平局，对曼城的领先优势为 4 分。拉亚对第 80 分钟丢球感到愤怒，强调球队需要改进。

rss · The Guardian - Football · 12月28日 13:00

**「背景」** 水晶宫赛前排名垫底，此役拿分后升至第 19 位；阿森纳接下来周三客战富勒姆、周六主场对阵伊普斯维奇，这两队分列第 18 和第 20 位。

**标签**: `#Premier League`, `#Arsenal`, `#Crystal Palace`, `#title race`, `#David Raya`

---

## 国内外热点

<a id="item-general-news-1"></a>
### [特朗普称不签芯片出口管制法案](https://www.bbc.com/zhongwen/articles/cvj665w798g7o/trad?at_medium=RSS&amp;at_campaign=rss) ⭐️ 8.0/10

据 BBC 中文 2026 年 12 月 28 日报道，唐纳德·特朗普表示，他不会签署一项芯片出口管制法案，并称该法案将损害美国与中国的关系。报道还称，特朗普仍会允许该法案在没有他签署的情况下继续推进。报道未说明法案的具体条款和当前立法阶段，也未提供中方回应的具体内容。

rss · BBC Chinese · 12月28日 02:55

**「为何重要」** 这项芯片出口管制法案的推进直接关系美国相关出口管制安排。由于报道未交代法案具体内容及在他不签署情况下的后续程序，相关管制措施能否实施、何时实施仍不明确。

**标签**: `#US-China relations`, `#chip export controls`, `#US policy`, `#semiconductors`

---

<a id="item-general-news-2"></a>
### [喜马拉雅山区降水创新高 至少 12 人死](https://www.bbc.com/zhongwen/articles/cmzxxk3yw3r4o/trad?at_medium=RSS&amp;at_campaign=rss) ⭐️ 8.0/10

BBC 中文报道，喜马拉雅山区降雪和降雨量创下新高，过去 48 小时内该地区至少 12 人丧生。报道称，当地雪崩和山体滑坡风险增加。专家将降雨量增加归因于厄尔尼诺现象。

rss · BBC Chinese · 12月28日 06:19

**「为何重要」** 由于报道只给出“至少 12 人死亡”，完整伤亡数字仍未明确；雪崩和山体滑坡风险上升，也使当地居民和山区通行面临直接安全威胁。

**标签**: `#喜马拉雅山区`, `#极端天气`, `#雪崩山崩`, `#厄尔尼诺`, `#灾害伤亡`

---

<a id="item-general-news-3"></a>
### [人工智能法草案提请全国人大常委会初次审议](https://news.google.com/rss/articles/CBMiaEFVX3lxTE9JNkFqaFhiRnFqTXViUmNmaHp5cnBDbWlVXzdJb0RlSHJGZDVub3l5bERoaDdFeVBBY1RhZVJQMjFjcUdPVXZiVS1zNUpKSFBZanNqbUhKTGoySVNkdDdTX29ZRjVEcWEt?oc=5) ⭐️ 8.0/10

据中国新闻网报道，人工智能法草案已提请全国人民代表大会常务委员会会议进行初次审议。报道未披露草案的具体条文、审议时间安排或后续立法程序。目前可确认的信息仅限于该草案进入初次审议这一程序性进展。

rss · Google News - China and World · 12月28日 02:41

**「为何重要」** 若草案进入全国人大常委会审议程序，意味着人工智能立法将从部门规章层面上升至国家法律层面；但报道未说明草案的适用范围、监管对象及与现行规定的衔接方式，这些细节仍有待公开。

**标签**: `#AI regulation`, `#China`, `#Legislation`, `#NPC Standing Committee`, `#Technology policy`

---

## 社交平台热梗

<a id="item-internet-memes-1"></a>
### [“雪地卖霉豆腐”成台湾赏雪游新玩法](http://www.bing.com/news/apiclick.aspx?ref=FexRss&amp;aid=&amp;tid=6b32fae088bb45d0966d62d0f9823d37&amp;url=https%3a%2f%2fwww.hkcna.hk%2fcn%2fcontent%2fs6b324b31e4b08868105dbfa6.html&amp;c=3411424412636107130&amp;mkt=en-us) ⭐️ 6.0/10

“雪地卖霉豆腐”是大陆“霉豆腐梗”在台湾旅客赏雪时的一种现场模仿玩法，指在雪地场景中模仿售卖霉豆腐。据香港新闻网报道，一名台湾网友在社交平台 Threads 分享北海道旅游必做清单，将“雪地卖霉豆腐”与打雪仗、滚雪球、堆雪人、做冰淇淋并列，帖文短短几日获得 9.2 万人点赞。报道称，台湾民众趁 2026 年底赏雪旺季玩起这一模仿秀，使霉豆腐梗在岛内再度翻红。

rss · Bing News - 网络热梗 · 12月28日 11:42

**「使用语境」** 该玩法语气轻松、带有戏谑性的旅行模仿色彩，多出现在赏雪行程的清单式分享和现场模仿中；现有报道只提到这一项清单玩法，未给出更多变体或更广的平台传播情况。

**标签**: `#霉豆腐梗`, `#雪地卖霉豆腐`, `#Threads`, `#两岸网络文化`, `#旅游模仿秀`

---
{% endraw %}
