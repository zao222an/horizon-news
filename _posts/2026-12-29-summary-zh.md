---
layout: default
title: "Horizon Summary: 2026-12-29 (ZH)"
date: 2026-12-29
lang: zh
---

{% raw %}
> 从 180 条内容中筛选出 11 条重要资讯。

---

**科技新闻**
1. [瑞萨以 22.5 亿美元现金收购 PLM 厂商 Aras](#item-tech-news-1) ⭐️ 7.0/10

**科技博客**
1. [磁带降噪系统如何弥补磁带缺陷](#item-tech-blog-1) ⭐️ 6.0/10
2. [声学相机设计入门：从麦克风阵列到波束成形](#item-tech-blog-2) ⭐️ 4.0/10
3. [激光触发火花隙驱动马克思发生器](#item-tech-blog-3) ⭐️ 4.0/10

**足球与篮球**
1. [因凡蒂诺承诺披露 FIFA 废弃项目及诉讼费用](#item-sports-news-1) ⭐️ 6.0/10
2. [伊普斯维奇与科尔贝兰进入主帅谈判最后阶段](#item-sports-news-2) ⭐️ 6.0/10

**国内外热点**
1. [特朗普称打击古巴 古巴宣布断交](#item-general-news-1) ⭐️ 9.0/10
2. [BBC 中文报道美国袭击哈瓦那军事基地](#item-general-news-2) ⭐️ 9.0/10
3. [半岛电视台就美攻击古巴发布视频](#item-general-news-3) ⭐️ 9.0/10
4. [美国打击古巴 古巴断绝关系](#item-general-news-4) ⭐️ 9.0/10

**社交平台热梗**
1. [雪地卖霉豆腐梗在台湾回潮](#item-internet-memes-1) ⭐️ 6.0/10

---

## 科技新闻

<a id="item-tech-news-1"></a>
### [瑞萨以 22.5 亿美元现金收购 PLM 厂商 Aras](https://www.powerelectronicsnews.com/renesas-acquires-aras-to-connect-design-and-manufacturing-data/) ⭐️ 7.0/10

瑞萨电子已签署最终协议，将以 22.5 亿美元现金收购美国产品生命周期管理（PLM）与数字线程软件供应商 Aras。Aras 拥有 500 多家汽车、工业设备、技术和医疗设备等行业客户，2025 年营收为 1.75 亿美元，其 Aras Innovator 平台以可配置、基于模型的架构和开放 API 整合现有设计、PLM、企业及制造系统。交易预计在获得监管批准并满足惯例条件后于 2027 年上半年完成，届时 Aras 将成为瑞萨的间接子公司。

rss · Power Electronics News · 12月28日 13:00

**「背景」** Aras 的平台把需求、物料清单（BOM）、审批和工程变更连接在共享数据基础上，瑞萨此前已在内部使用 Aras Innovator 管理产品开发数据与流程。瑞萨在 2024 年收购 Altium 获得电子设计能力后，此次交易意在把其软件组合从电子设计延伸至覆盖开发、制造到退役的完整产品生命周期。

**「影响」** 对现有 Aras 和 Altium 用户而言，瑞萨计划短期内先在 Altium 组合中扩展电子生命周期管理，为元件、原理图、PCB 版图和工程变更提供版本控制、治理与连续性。瑞萨表示将保留 Aras 平台的开放、可适配方式；该平台被定位为与既有设计、PLM、企业和制造系统集成，而非要求客户替换现有软件基础设施，但相关整合仍属交易完成后的预期计划。

**标签**: `#semiconductors`, `#PLM`, `#mergers-and-acquisitions`, `#industrial-software`, `#digital-thread`

---

## 科技博客

<a id="item-tech-blog-1"></a>
### [磁带降噪系统如何弥补磁带缺陷](https://hackaday.com/2026/12/28/the-noise-reduction-systems-that-addressed-audio-tapes-flaws/) ⭐️ 6.0/10

rss · Hackaday · 12月28日 15:30

**「背景」** 模拟磁带靠磁化铁颗粒记录信号，但磁介质本身会产生高频嘶声，也就是噪声底；盒式磁带的速度和带宽由格式固定后，更难靠调整硬件绕过这一缺陷，工程师于是转向在不改动磁带的前提下处理噪声。

**「方案」** 作者先梳理磁带配方：IEC I 型为伽马氧化铁，II 型为氧化铬，III 型为铁铬混合，后来的 IV 型金属带兼容 II 型但价格高、市场影响有限；80 年代铁钴“超级铁带”模糊了 I 至 III 型的界限，动态范围可达约 60 dB，且 I 型所需偏置电流更低。降噪主流是压扩：把信号分频、预加重并按频段压缩，回放时再扩展和去加重，压缩幅度从 Dolby A 约 10 dB、B 约 9 dB，到 C 约 15 dB、SR/S 最高 25 dB，dbx 也采用类似思路。Dolby HX Pro 则通过自适应调整写入偏置来改变频率响应，是无需解码芯片的纯录音端方案。作者指出，90 年代消费设备多见 Dolby B/C，A、SR 和 HX Pro 主要留在专业领域，2010 年代 Dolby 停止授权后新机不再配备。他个人用带 Dolby B/C 的 Pioneer CT-W205R 录制 Maxell UR 90，开启 C 可去除大部分嘶声并提升清晰度，但在没有 C 解码的机器上播放会因缺少去加重而高频过亮；B/S 录制的带子同样依赖对应解码器。

**「启示」** 这些系统本质上依靠编解码配对来压缩存储所需的动态范围，收益与兼容性绑定；作者认为，今天追求“复古磁带声”却跳过 80—90 年代的降噪，实际是回到更早、嘶声更明显的时代。

**标签**: `#magnetic tape`, `#noise reduction`, `#companding`, `#Dolby NR`, `#audio engineering`

---

<a id="item-tech-blog-2"></a>
### [声学相机设计入门：从麦克风阵列到波束成形](https://www.edn.com/seeing-sound-demystifying-the-design-of-acoustic-cameras/) ⭐️ 4.0/10

rss · EDN · 12月28日 07:39

**「背景」** 在工厂、数据中心和车辆中，电机、轴承、风扇及泄漏等声源相互叠加，反射又使问题复杂，人耳难以准确判断噪声来自何处。作者由此介绍声学相机如何把空气中的压力波转化为实时可视的声场图。

**「方案」** 声学相机并非单个麦克风，而是光学相机与几十至数百个数字 MEMS 麦克风阵列的结合，由光学图像提供声学数据叠加的背景。阵列几何直接影响空间分辨率、工作频段和区分相邻声源的能力：圆形阵列简单且覆盖对称，螺旋或非均匀布局则有助于减少空间模糊。系统还必须让所有通道高精度同步，因为波束成形依赖的到达时间差可能只有几微秒，微小失配就会使声像模糊。核心处理是延时求和波束成形：针对空间中某一点计算各麦克风的飞行时间差，对信号延时对齐后相加，使来自该点的声音相长增强、其他方向的声音相消，从而以电子方式转向“听束”。作者列举了汽车与航空风噪和异响定位、压缩空气泄漏查找、高压设备局部放电及轴承故障监测等应用，并以 Fotric 的 345 麦克风、200 kHz 采样产品，miniDSP 的 16 通道 4×4 均匀矩形阵列，以及 Fotric TD2e 的 64 麦克风加 FPGA 方案为例；不过全文以概念介绍为主，未给出设计公式、校准误差预算或实测数据。

**「启示」** 作者认为，MEMS 麦克风的小型化、低成本化和嵌入式 DSP 的进步，正把声学成像从专用实验室推向工厂、测试车辆和手持仪器；其意义在于把原本不可见的声学线索转化为可定位、可诊断的信息。

**标签**: `#acoustic imaging`, `#beamforming`, `#MEMS microphone arrays`, `#predictive maintenance`, `#signal processing`

---

<a id="item-tech-blog-3"></a>
### [激光触发火花隙驱动马克思发生器](https://hackaday.com/2026/12/28/firing-a-marx-generator-with-a-laser-triggered-spark-gap/) ⭐️ 4.0/10

rss · Hackaday · 12月28日 21:00

**「背景」** 桑迪亚国家实验室的 Z 机器需要控制用于引发聚变反应的极高电压放电，其做法之一是用强激光脉冲聚焦在火花隙两极之间，触发介质击穿，让主脉冲通过。把改装过的纹身去除激光器做到能在空气中打出可见火花后，\[Les\] 决定在更小尺度上复刻这一思路。

**「方案」** 他制作的火花隙由两个安装在高压绝缘子上的铝电极组成，其中一个电极中心钻孔并装入可滑动的透镜，用来把焦点调节到间隙内；由于透镜焦距较长，形成的焦点区域也较长。激光源是取自纹身去除设备的调 Q 钇铝石榴石（YAG）激光器，发射时经透镜在焦点处产生火花，从而触发间隙。据文中描述，触发时会出现约 5 毫米长的火花，对侧电极还会喷出等离子体羽流，而激光脉冲本身会在电极间产生约 50 伏的脉冲，原因未作解释。测试中，电容充电至 30 kV 时，间隙被激光干净地触发，形成几乎笔直的火花；低至 300 V 也能工作，并伴随电容放电产生大团等离子体云。它还能在低于自发放电电压时触发马克思发生器，按指令产生长火花。此前 \[Les\] 还为 TEA 激光器做过触发火花隙。

**「启示」** 这一演示表明，用改装调 Q YAG 激光器可以按需触发自制火花隙，并在 30 kV 及低至 300 V 的条件下工作，还可用于同步驱动马克思发生器。不过报道只停留在项目简报层面，没有解释激光脉冲产生约 50 V 电压的机制，也未讨论效率、可靠性和适用边界。

**标签**: `#laser-triggered spark gap`, `#high voltage`, `#Marx generator`, `#DIY electronics`, `#pulsed power`

---

## 足球与篮球

<a id="item-sports-news-1"></a>
### [因凡蒂诺承诺披露 FIFA 废弃项目及诉讼费用](https://www.theguardian.com/football/2026/dec/28/gianni-infantino-pledges-detail-costs-scrapped-fifa-forward-enterprise-plans) ⭐️ 6.0/10

国际足联（FIFA）主席詹尼·因凡蒂诺承诺，将在下一次国际足联理事会会议上详细说明已废弃的 FIFA Forward Enterprise（FFE）项目所产生的开支，以及美国相关诉讼的法律费用。两周前在多哈举行的理事会会议上，欧洲籍理事会成员批评了国际足联在顾问和法律费用方面的支出，因凡蒂诺随后作出上述承诺，费用明细将在一次计划中的线上峰会公布。报道正文称这场线上峰会定于 2 月举行，但同一报道的副标题则称他将于 3 月公布费用明细，两处说法并不一致。

rss · The Guardian - Football · 12月28日 15:00

**「背景」** FFE 项目已被放弃，相关费用尚未公开，因此这次承诺属于对未来披露的保证，而非已经公布的金额或决定。

**标签**: `#FIFA`, `#Gianni Infantino`, `#governance`, `#football finance`

---

<a id="item-sports-news-2"></a>
### [伊普斯维奇与科尔贝兰进入主帅谈判最后阶段](https://www.theguardian.com/football/2026/dec/28/ipswich-carlos-corberan-advanced-talks-head-coach) ⭐️ 6.0/10

伊普斯维奇正与卡洛斯·科尔贝兰进行深入谈判，希望由他出任主教练，带领球队争取英超保级。据《卫报》报道，这位前瓦伦西亚和西布朗主帅已成为接替 12 月 20 日被解雇的加里·奥尼尔的热门人选，但双方尚未达成协议。此前，俱乐部与安东尼·巴里的谈判在上周六主场对阵布伦特福德的比赛前破裂。报道称，科尔贝兰还希望从哈德斯菲尔德带来马丁·德鲁里出任副手。

rss · The Guardian - Football · 12月28日 17:54

**标签**: `#Ipswich Town`, `#Carlos Corberán`, `#head coach search`, `#Gary O'Neil`, `#Premier League`

---

## 国内外热点

<a id="item-general-news-1"></a>
### [特朗普称打击古巴 古巴宣布断交](https://www.bbc.com/zhongwen/articles/cq622ekp6e36o/trad?at_medium=RSS&amp;at_campaign=rss) ⭐️ 9.0/10

特朗普表示，美军部队在其指示下对古巴发动“精确打击”，摧毁了“数量相当庞大”的武器。相关打击的具体目标、规模和损害情况尚未披露。另有报道称，古巴已宣布与美国断绝外交关系，但相关声明细节尚未得到独立核实。

rss · BBC Chinese · 12月28日 14:43

**「为何重要」** 如果相关打击与断交说法得到确认，将意味着美古关系出现严重升级；目前外界仍无法核实袭击的具体目标、武器是否被摧毁以及古巴断交声明的正式内容。

**标签**: `#US-Cuba relations`, `#military strike`, `#diplomatic rupture`, `#geopolitics`

---

<a id="item-general-news-2"></a>
### [BBC 中文报道美国袭击哈瓦那军事基地](https://www.bbc.com/zhongwen/articles/ckz74xyy5202o/trad?at_medium=RSS&amp;at_campaign=rss) ⭐️ 9.0/10

据 BBC 中文报道，华盛顿对古巴哈瓦那的一处军事基地发动了袭击。报道称，事发前美国总统特朗普曾连续数周公开预言古巴政权即将垮台。该报道未提供袭击的独立核实或具体行动细节，也未说明袭击的具体时间、规模或伤亡情况。

rss · BBC Chinese · 12月29日 00:26

**「背景」** 在报道所述的袭击发生之前，特朗普总统已连续数周预言古巴政府将垮台。

**「待解问题」** BBC 中文称，其报道正请专家解读此事对古巴意味着什么。由于报道未给出独立核实或行动细节，袭击是否发生、其规模以及对古巴的影响目前仍未获确认。

**标签**: `#US-Cuba relations`, `#military strike`, `#Havana`, `#geopolitics`, `#Trump administration`

---

<a id="item-general-news-3"></a>
### [半岛电视台就美攻击古巴发布视频](https://www.aljazeera.com/video/newsfeed/2026/12/29/why-did-the-us-attack-cuba?traffic_source=rss) ⭐️ 9.0/10

据半岛电视台报道，该媒体于 2026 年 12 月 29 日发布视频，由半岛电视台的哈拉·沙米解释美国为何在当前时点攻击古巴。报道称美方对古巴发动攻击，但现有材料未说明攻击的具体时间、地点、规模或伤亡情况，也未提供美方确认或其他官方信息。

rss · Al Jazeera · 12月29日 00:09

**标签**: `#US-Cuba relations`, `#military strike`, `#geopolitics`, `#Al Jazeera`

---

<a id="item-general-news-4"></a>
### [美国打击古巴 古巴断绝关系](https://www.aljazeera.com/news/liveblog/2026/12/29/us-strikes-cuba-live-havana-slams-imperial-aggression-vows-to-prevail?traffic_source=rss) ⭐️ 9.0/10

据半岛电视台 2026 年 12 月 29 日报道，美国对古巴发动军事打击。该媒体称，古巴已与美国断绝关系，总统米格尔·迪亚斯-卡内尔表示，尽管面临压力，其政府不会作出让步，并誓言坚持到底。上述信息来自该媒体的简短报道摘要。

rss · Al Jazeera · 12月29日 00:00

**「待核实之处」** 报道未披露袭击目标、伤亡情况或美方回应，相关军事行动的范围以及两国断绝关系后的具体安排仍待核实。

**标签**: `#US-Cuba relations`, `#military strike`, `#diplomatic rupture`, `#Miguel Díaz-Canel`, `#breaking news`

---

## 社交平台热梗

<a id="item-internet-memes-1"></a>
### [雪地卖霉豆腐梗在台湾回潮](http://www.bing.com/news/apiclick.aspx?ref=FexRss&amp;aid=&amp;tid=6b32ff6e6c4848f9819ca5527208403e&amp;url=https%3a%2f%2fwww.hkcna.hk%2fcn%2fcontent%2fs6b324b31e4b08868105dbfa6.html&amp;c=3411424412636107130&amp;mkt=en-us) ⭐️ 6.0/10

“霉豆腐梗”指与“在雪地卖霉豆腐”相关的大陆网络表达。据香港新闻网报道，2026 年底赏雪旺季，台湾民众在出游时模仿这一桥段，形成“雪地卖霉豆腐”模仿秀，使该梗在岛内再度走红。报道举例称，一名台湾网友在 Threads 分享北海道旅游必做清单时列入“雪地卖霉豆腐”，数日内获得 9.2 万人点赞。

rss · Bing News - 网络热梗 · 12月28日 11:42

**标签**: `#霉豆腐梗`, `#雪地卖霉豆腐`, `#Threads`, `#两岸网络文化`

---
{% endraw %}
