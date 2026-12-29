---
layout: default
title: "Horizon Summary: 2026-12-29 (ZH)"
date: 2026-12-29
lang: zh
---

{% raw %}
> 从 182 条内容中筛选出 10 条重要资讯。

---

**科技博客**
1. [磁带降噪：压扩与自适应偏磁](#item-tech-blog-1) ⭐️ 5.0/10
2. [声学相机：用麦克风阵列看见声音](#item-tech-blog-2) ⭐️ 4.0/10
3. [40c3：ESP32-C3 开放 WiFi FTM 原始时间戳](#item-tech-blog-3) ⭐️ 4.0/10
4. [激光触发火花隙驱动马克思发生器](#item-tech-blog-4) ⭐️ 4.0/10

**足球与篮球**
1. [波波维奇预计离任 澳足协面临选帅抉择](#item-sports-news-1) ⭐️ 6.0/10

**国内外热点**
1. [特朗普称美军打击古巴 古巴宣布断交](#item-general-news-1) ⭐️ 9.0/10
2. [特朗普政府对古巴发动军事打击](#item-general-news-2) ⭐️ 9.0/10
3. [半岛电视台：加沙战争死亡人数达 7.5 万](#item-general-news-3) ⭐️ 9.0/10
4. [特朗普就美国打击古巴发表讲话：援引门罗主义，称行动关乎国土安全](#item-general-news-4) ⭐️ 9.0/10

**社交平台热梗**
1. [“雪地卖霉豆腐”成台湾游客新玩法](#item-internet-memes-1) ⭐️ 7.0/10

---

## 科技博客

<a id="item-tech-blog-1"></a>
### [磁带降噪：压扩与自适应偏磁](https://hackaday.com/2026/12/28/the-noise-reduction-systems-that-addressed-audio-tapes-flaws/) ⭐️ 5.0/10

rss · Hackaday · 12月28日 15:30

**「背景」** 模拟磁带依靠磁化铁磁颗粒记录波形，但磁介质本身存在高频噪声底（嘶声），带速、带宽和颗粒特性也会限制高频响应；盒式磁带标准化后，硬件调整空间更小，只能靠信号处理弥补材料缺陷。

**「方案」** 作者介绍，dbx 与 Dolby 等系统采用压扩（companding）：录音时把信号分频、提升特定频段并压缩动态范围，播放时再反向扩展与去加重，从而降低记录完整信号所需的动态范围。各代 Dolby 的这一压缩量从约 10 dB（专业 Dolby A）和 9 dB（B）提高到 15 dB（C），再到 25 dB（SR/S）；Dolby HX Pro 则另辟蹊径，在录音时自适应调整偏磁电流以改善高频响应，因此是无需专用解码的“只写”系统。作者指出，Dolby B/C/S 主要是专业系统的消费化版本，而 Dolby 在 2010 年代停止授权后，新磁带机已不再配备这些降噪解码器。实践上，他用 1997 年的 Pioneer CT-W205R 和仍在生产的 Maxell UR 90 Type I 磁带测试：不用降噪时嘶声明显，开启 Dolby C 录音可大幅降低嘶声并提升清晰度，但若在无 Dolby C 解码的机器上播放，预先提升的高频无法去加重，声音会偏亮；Dolby B/S 录音同样依赖对应解码器。文中还提到，现产 Maxell 磁带从颜色看可能仍采用铁钴配方，但厂商未公布细节。

**「启示」** 磁带降噪的关键不是事后滤掉噪声，而是把录音与回放视为成对过程：压缩、预加重或自适应偏磁在写入时改变信号，只有配套解码才能兑现收益。因此老录音的保真度不仅取决于磁带和机器，也取决于能否匹配当年的编码体系。

**标签**: `#audio tape`, `#noise reduction`, `#Dolby`, `#companding`, `#analog audio`

---

<a id="item-tech-blog-2"></a>
### [声学相机：用麦克风阵列看见声音](https://www.edn.com/seeing-sound-demystifying-the-design-of-acoustic-cameras/) ⭐️ 4.0/10

rss · EDN · 12月28日 07:39

**「背景」** 工程师习惯测量电压、电流、温度和振动，但工厂、数据中心或电动车中大量噪声源相互混叠，仅靠耳朵难以在三维空间中准确定位声源。声学相机试图把不可见的声压波转化为实时可视化声源图。

**「方案」** 作者介绍，声学相机将光学相机与数十至数百个数字 MEMS 麦克风阵列结合，把声学数据叠加到实时画面上。空气声速约为 343 m/s，而波束成形依赖声波到达各麦克风时仅数微秒的时间差，因此所有通道必须精确同步采样，否则声学图像会模糊、定位精度下降。核心的延迟求和波束成形会按选定空间位置计算飞行时间差，对各通道信号延时对齐后相加：来自该位置的声波因相长干涉而增强，其他方向则因相消干涉被抑制，从而形成可电子转向的空间滤波器。阵列几何决定系统的空间分辨率、频率范围和区分邻近声源的能力：圆形阵列结构简单、覆盖对称，螺旋及非均匀布局则有助于减少空间模糊。文中以 Fotric 设备为例，其配置 345 个 MEMS 麦克风、200 kHz 声学采样率和片上处理；TD2e 采用 64 个 MEMS 麦克风与 FPGA 波束成形；低成本 UMA-16 v2 则以 4×4 均匀矩形阵列提供 16 通道 USB/ASIO 原始音频。应用涵盖汽车与航空的风噪、异响和螺旋桨湍流定位，以及压缩空气泄漏、高压设备局部放电与电晕、轴承和电机早期故障的预测性维护。

**「启示」** 作者认为，随着 MEMS 麦克风更小、更便宜且处理能力增强，声学成像正从专业实验室走向工厂、测试车辆和手持工具；其核心价值在于把隐藏的声学线索转化为可定位、可行动的视觉信息。

**标签**: `#acoustic imaging`, `#beamforming`, `#microphone arrays`, `#MEMS microphones`, `#predictive maintenance`

---

<a id="item-tech-blog-3"></a>
### [40c3：ESP32-C3 开放 WiFi FTM 原始时间戳](https://hackaday.com/2026/12/28/40c3-liberating-distance-measurement-on-the-esp32-c3/) ⭐️ 4.0/10

rss · Hackaday · 12月29日 00:00

**「背景」** 常规 WiFi 精细定时测量（FTM）只向应用返回设备间的估计距离，底层时间戳被固件封装，开发者难以借此实现更精细的定位或安全功能。在 40c3 大会上，Daniel von Kirschten 与 maxdos 针对 ESP32-C3 闭源 WiFi 栈内部进行逆向，开放了对 FTM 原始数据的直接访问。

**「方案」** FTM 测量由一方发送带时间戳的包、另一方接收并回传带时间戳的确认完成，固件随后计算距离。该工作让开发者能直接取得纳秒级时间戳，文章估计这可将飞行时间测距分辨率做到约 30 厘米（1 英尺）。更有意思的是，接收端可在混杂模式下监听，由多个位置已知的接收器根据到达时间差实现室内定位。演讲演示还利用对任意载荷打时间戳的能力，做出了类似 Apple Watch 的安全近场解锁系统。项目已开源；团队正继续逆向其他芯片的 FTM 实现，例如大多数 Android 手机使用的 Broadcom 芯片，文章认为这会非常有用。

**「启示」** 这项工作把 FTM 从“返回一个距离值”变为可编程的原始计时能力，为分布式室内定位和近场解锁打开了空间，也降低了实验门槛；不过要进入主流手机生态，仍有赖于对其他厂商 FTM 实现的进一步逆向。

**标签**: `#ESP32-C3`, `#WiFi FTM`, `#indoor localization`, `#reverse engineering`, `#open source`

---

<a id="item-tech-blog-4"></a>
### [激光触发火花隙驱动马克思发生器](https://hackaday.com/2026/12/28/firing-a-marx-generator-with-a-laser-triggered-spark-gap/) ⭐️ 4.0/10

rss · Hackaday · 12月28日 21:00

**「背景」** 桑迪亚国家实验室的 Z 机用激光触发火花隙控制极高电压放电，以引发聚变反应。受此启发，\[Les\]在改装的纹身去除激光器已能在空气中打出可见火花后，尝试在较小尺度上复现这一方案。

**「方案」** 火花隙由两个装在高压绝缘子上的铝电极构成，其中一个电极中心钻孔并嵌入可前后滑动的透镜，用于在间隙内调节焦点；较长焦距形成了较长的焦区。触发光源是一台取自纹身去除设备的 Q 开关钇铝石榴石（YAG）激光器，光束穿过透镜，在焦点处产生火花并击穿间隙。作者称，激光会打出约 5 毫米长的火花，并在对侧电极激发出等离子体羽流；激光脉冲本身还会在电极间感应出约 50 伏的电压脉冲，原因未说明。测试中，电容充至 30 kV 时，间隙被激光整齐触发，形成近乎笔直的放电；低至 300 V 时仍能触发，并伴随大团等离子体放电。装置还在低于自发击穿电压的条件下触发马克思发生器，使其按指令产生长火花。\[Les\]此前也为 TEA 激光器做过触发火花隙。

**「启示」** 这一小规模复现显示，用现成的 Q 开关 YAG 激光器配合可调焦的透镜电极，即可按需触发从数百伏到数十千伏的火花隙及马克思发生器；不过原文只给出定性观察，未提供击穿、抖动或对准等量化数据。

**标签**: `#laser-triggered spark gap`, `#Marx generator`, `#pulsed power`, `#high-voltage switching`, `#hobbyist engineering`

---

## 足球与篮球

<a id="item-sports-news-1"></a>
### [波波维奇预计离任 澳足协面临选帅抉择](https://www.theguardian.com/football/blog/2026/dec/29/socceroos-tony-popovic-exit-football-australia-uncertainty) ⭐️ 6.0/10

据《卫报》评论文章，托尼·波波维奇预计将离开澳大利亚男足主帅岗位并重返俱乐部执教，但文章未给出已确认的官宣或明确时间表。这一预期使澳大利亚足协面临关键选帅任务，需物色本土继任者。

rss · The Guardian - Football · 12月28日 14:00

**「背景」** 亚洲杯已延期至 2027 年 12 月；波波维奇的合同虽在世界杯前续签以带队参赛，但于 3 月到期。他在 11 月国际比赛日后未明确未来，令继任问题更显紧迫。

**标签**: `#Socceroos`, `#Tony Popovic`, `#Football Australia`, `#Coaching change`, `#Asian Cup`

---

## 国内外热点

<a id="item-general-news-1"></a>
### [特朗普称美军打击古巴 古巴宣布断交](https://www.bbc.com/zhongwen/articles/cq622ekp6e36o/trad?at_medium=RSS&amp;at_campaign=rss) ⭐️ 9.0/10

据 BBC 中文报道，美国总统特朗普称，美军部队在其指示下对古巴哈瓦那的一处设施发动「精确打击」，并摧毁了「数量相当庞大」的武器。报道称，古巴随后宣布与美国断绝外交关系。该报道篇幅简短，目前尚无独立来源证实打击本身或古巴宣布断交的消息，相关说法均由报道转述。

rss · BBC Chinese · 12月28日 14:43

**「关注点」** 若上述说法得到证实，这将是美古之间罕见的国家间军事行动，并直接导致两国外交关系中断，影响双方人员往来与地区局势；目前关键未决问题是打击规模、伤亡情况及古巴方面的具体决定尚未获独立核实。

**标签**: `#US-Cuba relations`, `#military strike`, `#diplomatic rupture`, `#Trump administration`, `#Caribbean security`

---

<a id="item-general-news-2"></a>
### [特朗普政府对古巴发动军事打击](https://www.aljazeera.com/news/2026/12/28/why-did-trump-strike-cuba-now?traffic_source=rss) ⭐️ 9.0/10

半岛电视台 12 月 28 日报道称，特朗普政府对古巴实施了军事打击，并将此举描述为美国针对哈瓦那的持续行动的一部分。该报道未说明打击的具体方式、地点、时间、伤亡情况，也未附美方或古巴方面的官方确认。

rss · Al Jazeera · 12月28日 22:34

**「背景」** 半岛电视台的报道将此次打击与此前已有的对哈瓦那行动相衔接，但未披露该行动的内容或起始时间。

**「待解问题」** 由于目前只有标题和一句概述，尚无美方或古方的公开确认，打击的规模、是否造成人员伤亡以及是否会引发进一步回应均未明确。

**标签**: `#US-Cuba relations`, `#military strike`, `#Trump administration`, `#geopolitics`

---

<a id="item-general-news-3"></a>
### [半岛电视台：加沙战争死亡人数达 7.5 万](https://www.aljazeera.com/video/newsfeed/2026/12/28/75000-palestinians-killed-in-israels-genocidal-war-on-gaza?traffic_source=rss) ⭐️ 9.0/10

半岛电视台 12 月 28 日报道称，自 2023 年 10 月以来，以色列对加沙的战争已造成 7.5 万名巴勒斯坦人死亡；该报道将最新确认的死者指认为安瓦尔·阿布·拉亚拉（Anwar Abu Rayala）。报道以“种族灭绝战争”描述这场冲突，相关死亡人数与定性均来自半岛电视台，未经独立核实。

rss · Al Jazeera · 12月28日 21:59

**标签**: `#Gaza war`, `#Palestinian casualties`, `#humanitarian crisis`, `#Israel-Palestine conflict`

---

<a id="item-general-news-4"></a>
### [特朗普就美国打击古巴发表讲话：援引门罗主义，称行动关乎国土安全](https://www.aljazeera.com/news/2026/12/28/five-key-takeaways-from-donald-trumps-speech-about-the-us-strikes-in-cuba?traffic_source=rss) ⭐️ 9.0/10

据半岛电视台报道，特朗普于 12 月 28 日就美国对古巴的军事打击发表讲话，为这一行动作出辩护，称其是维护国土安全的必要之举。他在讲话中援引门罗主义，并宣称美国在本地区的支配地位。该报道未提供打击的具体时间、目标、方式或伤亡等行动细节，也未说明古巴方面的回应；上述表述均为特朗普本人及其政府的说法。

rss · Al Jazeera · 12月28日 21:57

**「关注焦点」** 半岛电视台称此次讲话援引门罗主义并主张地区支配地位，这意味着华盛顿把对古巴的打击置于对西半球秩序的宣示之中，而不仅是单一反恐或安全行动。由于报道未披露打击细节与法律依据，行动范围、是否持续以及拉美国家如何回应仍是未解问题。

**标签**: `#US foreign policy`, `#Cuba`, `#military strikes`, `#Monroe Doctrine`, `#Latin America`

---

## 社交平台热梗

<a id="item-internet-memes-1"></a>
### [“雪地卖霉豆腐”成台湾游客新玩法](http://www.bing.com/news/apiclick.aspx?ref=FexRss&amp;aid=&amp;tid=6b32fdc40cae4e38a25912c3e1c91bec&amp;url=https%3a%2f%2fwww.hkcna.hk%2fcn%2fcontent%2fs6b324b31e4b08868105dbfa6.html&amp;c=3411424412636107130&amp;mkt=en-us) ⭐️ 7.0/10

香港新闻网报道称，2026 年底赏雪季，台湾民众外出旅游时玩起大陆网络流行的“霉豆腐梗”，把它改编成“雪地卖霉豆腐”的模仿秀，使这一梗在岛内再度翻红。所谓“霉豆腐梗”是源自大陆网络、模仿摊贩叫卖霉豆腐的表演式玩法，这次被放进雪地旅游场景。一个具体例子是 Threads 上一名台湾网友分享北海道旅游必做清单，把“雪地卖霉豆腐”与打雪仗、堆雪人并列，帖文数日内获约 9.2 万点赞。

rss · Bing News - 网络热梗 · 12月28日 11:42

**「来源与传播」** 报道仅称该梗来自大陆网络，未说明最初创作者或具体出处；此次走红与赏雪季台湾游客在雪地模仿，以及 Threads 上的北海道旅游清单帖传播相伴。

**「使用场景」** 它主要用于社交平台上的旅行打卡和搞怪模仿：游客在雪景中摆出卖霉豆腐的摊贩姿态，作为轻松、好玩的拍照或拍片桥段，报道中的北海道清单也把它列为冬季游玩项目之一。

**标签**: `#霉豆腐梗`, `#雪地卖霉豆腐`, `#两岸网络文化`, `#Threads模仿潮`, `#旅游打卡梗`

---
{% endraw %}
