---
layout: default
title: "Horizon Summary: 2026-12-28 (ZH)"
date: 2026-12-28
lang: zh
---

{% raw %}
> 从 64 条内容中筛选出 6 条重要资讯。

---

**科技博客**
1. [手工打造重型布基胶带切割器](#item-tech-blog-1) ⭐️ 5.0/10
2. [用 AVR 模拟 Fairchild F8 处理器](#item-tech-blog-2) ⭐️ 4.0/10

**国内外热点**
1. [特朗普称不签署芯片出口管制法案](#item-general-news-1) ⭐️ 8.0/10
2. [人工智能法草案提请全国人大常委会初次审议](#item-general-news-2) ⭐️ 8.0/10
3. [泽连斯基称国产导弹袭击俄罗斯](#item-general-news-3) ⭐️ 7.0/10
4. [国有资产法草案三审聚焦境外监管](#item-general-news-4) ⭐️ 7.0/10

---

## 科技博客

<a id="item-tech-blog-1"></a>
### [手工打造重型布基胶带切割器](https://hackaday.com/2026/12/27/overbuilding-a-tape-dispenser-with-hand-tools/) ⭐️ 5.0/10

rss · Hackaday · 12月27日 12:00

**「背景」** 布基胶带用途广泛却不易处理，作者受一款适配小卷胶带的 Ponco Leader 切割器启发，决定仅靠手锯、手摇钻床和锉刀等手工工具，制作一台能容纳最大号布基胶带卷的切割器。

**「方案」** 机架由矩形低碳钢管对半切开，轮廓先用手摇钻床配合钢锯切割，再以锉刀修出干净的斜面。固定刀齿的横杆取自方钢棒，端面在粘于花岗岩上的砂纸表面磨平，随后用 CA 胶临时粘到机架上的最终位置再钻孔，以保证螺栓孔对齐；退火弹簧钢刀片手工锉出锯齿，也同样粘在横杆上定位，之后回火并在金刚石磨刀石上开刃，全部以沉头螺栓固定。卷轴主要由铝板制成，包括两个三臂段和三块连接件，支臂在台钳中折弯；中心轴由铝棒制成，在手工钻床上钻孔攻丝，并把钻床当作简易车床来修整端面。中心轴用螺栓与卷轴段对位，整体以铆钉连接，再用部分螺纹螺栓安装到机架上。成品经喷漆、抛光和组装后，作者认为只要有耐心，几乎任何东西都能用手工工具做出来。

**「启示」** 这项制作说明，借助胶合定位、把钻床临时当作车床等巧思，手工工具同样能完成需要精确对齐的金属加工，关键在于耐心和对工序的安排。

**标签**: `#metalworking`, `#hand-tools`, `#diy-fabrication`, `#shop-tricks`, `#tape-dispenser`

---

<a id="item-tech-blog-2"></a>
### [用 AVR 模拟 Fairchild F8 处理器](https://hackaday.com/2026/12/27/emulating-the-fairchild-f8-processor-with-an-avr/) ⭐️ 4.0/10

rss · Hackaday · 12月27日 09:10

**「背景」** Andrew Holme 把一台 Racal RA1792 短波接收机从存放处取出后，发现后备电池漏液，腐蚀了处理器电路板；清理并修复走线后设备只短暂恢复，随后又需要更换零件。这促使他考虑用微控制器替代 1975 年的 Fairchild F8 及其外围芯片。

**「方案」** 原板使用 Mostek 生产的 3850 CPU、3853 静态存储接口，以及 SCORE 接口卡上的 3851 PIO。作者认为 F8 即便按 8 位微控制器的标准也很简陋，例如栈由软件实现、甚至没有程序计数器，因此选择 ATmega328P 设计定制替换板；许多 AVR 原生支持 5V，可直接用于这种系统，省去电平转换和额外稳压器。他还加入 NJU2103A 复位监控芯片以求稳妥，并在项目页提供模拟器汇编、PCB 等文件。该模拟器是周期精确的，但由于 2 MHz 的 F8 每周期需要 4 个以上时钟，AVR 大部分时间都在执行 NOP。文章没有给出实测结果；评论者追问为何不用芯片内置的掉电复位模块，作者只表示外部芯片是为了安全，相关电流或去耦电容问题并未定论，之后又有人发现板底装有许多贴片电容。

**「启示」** 这一替换方案的可行性，既来自原生 5V AVR 与老式系统的电气兼容，也来自原处理器足够慢，使现代 MCU 有大量余量完成周期精确模拟；不过复位与供电细节仍需进一步验证。

**标签**: `#Fairchild F8`, `#AVR`, `#emulation`, `#retrocomputing`, `#hardware replacement`

---

## 国内外热点

<a id="item-general-news-1"></a>
### [特朗普称不签署芯片出口管制法案](https://www.bbc.com/zhongwen/articles/cvj665w798g7o/trad?at_medium=RSS&amp;at_campaign=rss) ⭐️ 8.0/10

据 BBC 中文报道，特朗普表示他不会签署一项芯片出口管制法案，并称该法案将损害美国与中国的关系。他同时表示，会允许该法案在没有他签署的情况下继续推进。报道未说明法案的具体范围、通过时间或涉及哪些出口限制。

rss · BBC Chinese · 12月28日 02:55

**「待解问题」** 由于报道没有提供法案覆盖的产品类别与实施时间，哪些出口限制会随之生效、对美国芯片企业及其中国客户的既有安排会产生什么影响，目前仍不清楚。

**标签**: `#US-China relations`, `#semiconductor export controls`, `#US politics`, `#legislation`

---

<a id="item-general-news-2"></a>
### [人工智能法草案提请全国人大常委会初次审议](https://news.google.com/rss/articles/CBMiaEFVX3lxTE9JNkFqaFhiRnFqTXViUmNmaHp5cnBDbWlVXzdJb0RlSHJGZDVub3l5bERoaDdFeVBBY1RhZVJQMjFjcUdPVXZiVS1zNUpKSFBZanNqbUhKTGoySVNkdDdTX29ZRjVEcWEt?oc=5) ⭐️ 8.0/10

据中国新闻网报道，人工智能法草案已提请全国人大常委会会议进行初次审议。报道未说明草案的具体条款、审议日期或后续安排，相关细节尚待官方进一步披露。

rss · Google News - China and World · 12月28日 02:41

**「为何重要」** 此次初审意味着草案进入全国人大常委会审议程序，但最终条款、适用范围及通过时间仍待观察。

**标签**: `#AI regulation`, `#China policy`, `#Legislation`, `#NPC Standing Committee`, `#Technology governance`

---

<a id="item-general-news-3"></a>
### [泽连斯基称国产导弹袭击俄罗斯](https://www.bbc.com/zhongwen/articles/cq622e3yx0yyo/trad?at_medium=RSS&amp;at_campaign=rss) ⭐️ 7.0/10

据 BBC 中文 2026 年 12 月 28 日报道，乌克兰总统泽连斯基表示，乌克兰已使用本国生产的弹道导弹和巡航导弹袭击俄罗斯，并实现了在年底前将国产弹道导弹投入实战使用的目标。报道称，这一说法来自泽连斯基本人，所提供的报道内容未说明袭击的具体时间、地点、数量或打击效果。该说法在现有材料中没有获得独立核实。

rss · BBC Chinese · 12月28日 02:59

**「待解问题」** 报道未披露所用导弹的型号、射程、数量与打击效果，也未提供独立核实信息；这些细节是评估该说法影响所需的关键信息。

**标签**: `#Ukraine`, `#Russia`, `#missile strikes`, `#defense`, `#Zelensky`

---

<a id="item-general-news-4"></a>
### [国有资产法草案三审聚焦境外监管](https://news.google.com/rss/articles/CBMiaEFVX3lxTFB4MHFubTdfSVpwWlJFMlAzSENXNUhKbjdqZjdPemUySzVqMk5CdU42VU9UU2pQb0YyTFpibGhObDNLRGhwOUNsTHp3RGRhdWZFTUdIanJ3YW03YVlkTVFhaXhPel9VUEdT?oc=5) ⭐️ 7.0/10

据中国新闻网 2026 年 12 月 28 日报道，国有资产法草案已进入第三次审议，报道称草案明确加强境外国有资产管理。该报道仅提及上述审议进展和方向，未披露具体条款、表决安排或执行机制，相关规定的具体内容仍有待公开。

rss · Google News - China and World · 12月28日 01:27

**「为何值得关注」** 草案的审议方向显示，境外国有资产管理被纳入立法层面的监管范围；但在具体条款公布前，监管对象、责任主体和执行方式仍不明确。

**标签**: `#China`, `#state-owned assets`, `#legislation`, `#SOE oversight`, `#overseas assets`

---
{% endraw %}
