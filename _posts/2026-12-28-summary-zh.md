---
layout: default
title: "Horizon Summary: 2026-12-28 (ZH)"
date: 2026-12-28
lang: zh
---

{% raw %}
> 从 75 条内容中筛选出 11 条重要资讯。

---

**科技博客**
1. [用手工工具打造重型胶带切割器](#item-tech-blog-1) ⭐️ 5.0/10
2. [用 AVR 仿真 Fairchild F8 处理器](#item-tech-blog-2) ⭐️ 5.0/10
3. [用无线电接收双子座流星雨回波](#item-tech-blog-3) ⭐️ 4.0/10

**足球与篮球**
1. [波波维奇离任澳大利亚队主帅](#item-sports-news-1) ⭐️ 8.0/10
2. [阿森纳战平水晶宫，榜首优势缩至四分](#item-sports-news-2) ⭐️ 6.0/10
3. [若昂·佩德罗帽子戏法后膝盖受伤离场，切尔西客胜考文垂](#item-sports-news-3) ⭐️ 6.0/10
4. [阿尔特纳任意球制胜，哈茨赢德比](#item-sports-news-4) ⭐️ 6.0/10

**国内外热点**
1. [特朗普称不签署芯片出口管制法案 仍允许其推进](#item-general-news-1) ⭐️ 8.0/10
2. [人工智能法草案提请初审](#item-general-news-2) ⭐️ 8.0/10
3. [泽连斯基称乌仅用国产导弹打击俄目标](#item-general-news-3) ⭐️ 7.0/10

**社交平台热梗**
1. [“闹太套”梗与黄晓明抑郁经历](#item-internet-memes-1) ⭐️ 7.0/10

---

## 科技博客

<a id="item-tech-blog-1"></a>
### [用手工工具打造重型胶带切割器](https://hackaday.com/2026/12/27/overbuilding-a-tape-dispenser-with-hand-tools/) ⭐️ 5.0/10

rss · Hackaday · 12月27日 12:00

**「背景」** 普通胶带切割器难以应付又重又宽的布基胶带卷，作者遂受一款小型胶带切割器启发，决定完全依靠手工工具制作一台能容纳最重胶带卷的装置。

**「方案」** 外壳取自矩形低碳钢管，对半切开后用曲柄钻床配合钢锯切出经典轮廓，再以锉刀修出倒角。横杆由方钢棒制成，先在粘于花岗岩板的砂纸上磨平端面，再用氰基丙烯酸酯瞬间胶临时粘到框架上，作者认为这样能保证钻孔时两件螺栓孔完全对齐；退火弹簧钢刀刃以锉刀锉出锯齿，同样先粘到横杆再钻孔固定，随后回火并在金刚石磨石上开刃，整体以沉头螺栓装配。线轴由铝片折成两个三臂段和三块连接件，轮毂靠台钳弯折；铝棒轴在手动钻床上钻孔、攻丝，并装到钻床侧面充当临时车床车削端面，再用螺栓与线轴段及连接件对齐，最后以铆钉连接、用部分螺纹螺栓固定到框架。成品经喷漆、抛光和组装，评论中有人建议把锋利边缘倒圆，也有人讨论锤纹涂层的厚度与耐候性问题。

**「启示」** 作者借此说明，只要有耐心，巧用临时粘接定位、磨石研磨和钻床改车床等土法，也能用手工工具做出高精度、耐用且美观的金属制品；不过文章主要展示制作顺序，未给出公差或实测性能。

**标签**: `#metalworking`, `#hand-tools`, `#fabrication`, `#machining`, `#diy`

---

<a id="item-tech-blog-2"></a>
### [用 AVR 仿真 Fairchild F8 处理器](https://hackaday.com/2026/12/27/emulating-the-fairchild-f8-processor-with-an-avr/) ⭐️ 5.0/10

rss · Hackaday · 12月27日 09:10

**「背景」** 一台 Racal RA1792 短波接收机因后备电池漏液腐蚀了处理器电路板，清理并修复走线后仍反复出现故障。于是 Andrew Holme 考虑，能否用 AVR 微控制器替换 1975 年代的 Fairchild F8 处理器及其外围芯片。

**「方案」** F8 本身相当精简：栈由软件实现，甚至没有程序计数器；原板使用 Mostek 生产的 3850 CPU 和 3853 静态内存接口芯片，SCORE 接口卡上还有 3851 PIO。选择 AVR 是因为不少型号原生支持 5V，可直接用于这类系统，省去电平转换和额外稳压。作者据此设计了基于 ATmega328P 的自定义板，并加入 NJU2103A 复位监控芯片以求稳妥；项目页面提供了完整的汇编代码清单和 PCB 文件。该 F8 仿真器是周期精确的，作者指出这主要意味着 AVR 大部分时间都在执行 NOP 指令，因为 2 MHz 的 F8 3850 本身就很慢，每周期还要耗费 4 个以上时钟。评论区有人质疑 ATmega328P 已内置欠压复位模块，为何还要外置监控芯片，作者回答是为了保险；另有人指出板上看不到去耦电容，随后确认底面有多个贴片电容。

**「启示」** 这个项目表明，对于老式 5V 系统，原生 5V 的 AVR 足以承载周期精确的 F8 仿真，而且被仿真的旧处理器足够慢，反而给仿真留出了充裕的性能余量。其实用价值更多体现在保持电气兼容和便于维护，而非追求性能。

**标签**: `#Fairchild F8`, `#AVR`, `#hardware emulation`, `#retrocomputing`, `#cycle-accurate emulation`

---

<a id="item-tech-blog-3"></a>
### [用无线电接收双子座流星雨回波](https://hackaday.com/2026/12/27/watching-the-geminids-by-radio/) ⭐️ 4.0/10

rss · Hackaday · 12月28日 00:00

**「背景」** 无线电信号会被多种物体反射，这一特性也可用于天文观测：流星在大气层中烧毁时会短暂反射雷达信号，使原本难以察觉的流星变得可探测。项目的关键限制在于，接收者与雷达站之间隔着地平线，需要借助反射路径才能收到信号。

**「方案」** 居住在波尔多的 Nicolas 距离一座 GRAVES 雷达站较远，正常情况下无法直接接收其信号。为此，他制作了一根 1.4 米偶极天线并接入软件定义无线电，持续监听雷达频段；当流星烧毁时，反射回来的信号会短暂出现，并被软件记录为候选事件。整套装置只需小型天线、RTL-SDR 接收棒和树莓派，门槛相当低。在双子座流星雨期间，系统记录到 75 个流星候选，而流星数量未明显高于平时的参考夜晚仅有单个位数，从而验证了这一方法。作者表示，其博客还详细记录了天线、架设位置及信号分析。

**「启示」** 这项实验表明，借助现有雷达信号和廉价的软件定义无线电硬件，业余爱好者也能以很低的成本开展流星散射观测；当然，若愿意投入更多资源，设备和观测规模仍可继续扩展。

**标签**: `#meteor scatter`, `#radio astronomy`, `#software-defined radio`, `#GRAVES radar`, `#DIY antenna`

---

## 足球与篮球

<a id="item-sports-news-1"></a>
### [波波维奇离任澳大利亚队主帅](https://www.theguardian.com/football/2026/dec/28/tony-popovic-socceroos-coach-successor-search-begins-football) ⭐️ 8.0/10

澳大利亚男足主教练托尼·波波维奇已离任，转赴俱乐部足球岗位，澳大利亚足协正紧急寻找新任主帅。澳大利亚队下一场比赛在 3 月，世界杯预选赛将于 9 月开始，足协需要在赛程推进前敲定人选。

rss · The Guardian - Football · 12月27日 23:24

**「背景」** 波波维奇的合同原定持续至亚洲杯结束后，而在沙特阿拉伯举行的亚洲杯已因地区局势不稳从 1 月至 2 月推迟至 12 月。

**标签**: `#football`, `#Socceroos`, `#coaching change`, `#Australia`, `#World Cup qualifying`

---

<a id="item-sports-news-2"></a>
### [阿森纳战平水晶宫，榜首优势缩至四分](https://www.theguardian.com/football/2026/dec/27/mikel-arteta-thomas-frank-crystal-palace-arsenal-premier-league) ⭐️ 6.0/10

阿森纳在英超客场被保级球队水晶宫逼平，榜首领先优势缩小至四分。主帅阿尔特塔赛后表示球队“必须照照镜子”，批评球队防守不力。哈弗茨在第 71 分钟打破僵局，但这粒进球引发争议，水晶宫主帅弗兰克认为应因手球被判无效。随后迪萨西任意球头球扳平，阿森纳错失扩大到 2 比 0 的机会。

rss · The Guardian - Football · 12月27日 22:43

**「背景」** 这场平局使阿森纳连续七场英超比赛未能零封，为 2024 年 11 月以来首次；各项赛事连续九场失球，为 2022 年 5 月以来首次。

**标签**: `#Premier League`, `#Arsenal`, `#Crystal Palace`, `#Mikel Arteta`, `#match report`

---

<a id="item-sports-news-3"></a>
### [若昂·佩德罗帽子戏法后膝盖受伤离场，切尔西客胜考文垂](https://www.theguardian.com/football/2026/dec/27/coventry-chelsea-premier-league-match-report) ⭐️ 6.0/10

切尔西在英超客场击败弗兰克·兰帕德执教的考文垂，若昂·佩德罗在重返首发阵容的比赛中上演帽子戏法，三脚射正全部转化为进球。但打进第三球仅几分钟后，这名巴西前锋因膝盖受伤倒地，接受队医处理后与主帅哈维·阿隆索短暂交流，随后自行走回球员通道。报道未给出最终比分，也没有说明伤情的具体程度。

rss · The Guardian - Football · 12月27日 16:07

**「背景」** 佩德罗此前因伤缺阵两个月，本场是他回到首发后的首战，因此再次受伤格外令人关注。

**标签**: `#Premier League`, `#Chelsea`, `#Coventry City`, `#João Pedro`, `#injury`

---

<a id="item-sports-news-4"></a>
### [阿尔特纳任意球制胜，哈茨赢德比](https://www.theguardian.com/football/2026/dec/26/scottish-roundup-celtic-motherwell-rangers-aberdeen) ⭐️ 6.0/10

在苏格兰足球超级联赛的一场爱丁堡德比中，哈茨主场 1 比 0 击败希伯尼安。荷兰右后卫阿尔特纳在下半场中段打入一记精彩任意球，成为全场唯一进球；队友克劳迪奥·布拉加在半场前罚失点球。此役过后，哈茨继续排名第三，与第二名的凯尔特人相差 6 分，希伯尼安则仍并列垫底。

rss · The Guardian - Football · 12月27日 14:47

**标签**: `#Scottish Premiership`, `#Edinburgh derby`, `#Hearts`, `#Hibernian`, `#match report`

---

## 国内外热点

<a id="item-general-news-1"></a>
### [特朗普称不签署芯片出口管制法案 仍允许其推进](https://www.bbc.com/zhongwen/articles/cvj665w798g7o/trad?at_medium=RSS&amp;at_campaign=rss) ⭐️ 8.0/10

美国总统特朗普表示，他不会签署一项芯片出口管制法案，理由是这项法案可能损害美国与中国的关系。他同时表示，将允许该法案在没有他签署的情况下继续推进。据 BBC 中文报道，这是特朗普对该法案的公开表态；报道未提及法案名称、具体条款或时间安排等细节。

rss · BBC Chinese · 12月28日 02:55

**「为何值得关注」** 特朗普选择让法案在其不签署的情况下继续推进，意味着相关芯片出口管制措施仍有可能生效；由于报道未说明法案的具体内容，该措施对中美技术贸易的实际影响目前尚不明确。

**标签**: `#中美关系`, `#晶片出口管制`, `#特朗普`, `#美国政策`, `#国际贸易`

---

<a id="item-general-news-2"></a>
### [人工智能法草案提请初审](https://news.google.com/rss/articles/CBMiaEFVX3lxTE9JNkFqaFhiRnFqTXViUmNmaHp5cnBDbWlVXzdJb0RlSHJGZDVub3l5bERoaDdFeVBBY1RhZVJQMjFjcUdPVXZiVS1zNUpKSFBZanNqbUhKTGoySVNkdDdTX29ZRjVEcWEt?oc=5) ⭐️ 8.0/10

中国新闻网报道，人工智能法草案已提请全国人大常委会会议进行初次审议。报道未披露草案具体条款、适用范围或后续审议安排，目前可确认的是该草案进入初次审议阶段。

rss · Google News - China and World · 12月28日 02:41

**「后续影响」** 后续审议将决定草案的适用范围、合规义务和生效时间，这直接影响人工智能企业的合规安排；上述关键内容在现有报道中尚未公开。

**标签**: `#China`, `#AI regulation`, `#Legislation`, `#NPC Standing Committee`, `#Technology policy`

---

<a id="item-general-news-3"></a>
### [泽连斯基称乌仅用国产导弹打击俄目标](https://www.bbc.com/zhongwen/articles/cq622e3yx0yyo/trad?at_medium=RSS&amp;at_campaign=rss) ⭐️ 7.0/10

据 BBC 中文报道，乌克兰总统泽连斯基表示，乌方已达成在年底前把国产弹道导弹投入实战运用的目标，并称已仅使用乌克兰制造的弹道导弹和巡航导弹打击俄罗斯境内目标。报道未说明这些打击发生的时间、地点、导弹型号或规模。上述说法仅来自乌方领导人的公开表态，目前没有独立来源核实相关打击或其效果。

rss · BBC Chinese · 12月28日 02:59

**「尚待核实的问题」** 泽连斯基这一表态是否属实、被打击目标的性质与战果如何，外界尚无独立信息可判断；缺少这些细节，难以评估乌方国产远程打击能力的实际水平及其对战局的影响。

**标签**: `#Ukraine`, `#Russia`, `#missile strike`, `#Zelensky`, `#war`

---

## 社交平台热梗

<a id="item-internet-memes-1"></a>
### [“闹太套”梗与黄晓明抑郁经历](http://www.bing.com/news/apiclick.aspx?ref=FexRss&amp;aid=&amp;tid=6b31da35d3fe4a5bb3d37ccaca8254b6&amp;url=https%3a%2f%2fent.china.com%2fmovie%2fnewszh%2f11005281%2f20261228%2f50093321.html&amp;c=7449765338511435628&amp;mkt=en-us) ⭐️ 7.0/10

“闹太套”是与黄晓明 2008 年北京奥运会歌曲演唱相关的长期网络梗。报道说，黄晓明在综艺《宇宙闪烁请注意 2》中喊出“闹太套，去你的！”，并坦言被这个梗困扰的那两年曾陷入严重抑郁，甚至有过轻生念头。该报道称，他打开自己的作品时，字幕弹幕和评论区总会反复出现这句话。

rss · Bing News - 网络热梗 · 12月27日 13:18

**「来源」** 据该报道，这一梗可追溯至 2008 年黄晓明演唱北京奥运会歌曲；报道未进一步说明最初传播者或具体扩散过程。

**「使用语境」** 该梗在弹幕和评论区被反复刷出，对当事人构成持续调侃与困扰；黄晓明在节目中以“闹太套，去你的！”回应，带有宣泄情绪的语气。

**标签**: `#闹太套`, `#黄晓明`, `#网络梗`, `#名人舆论`, `#娱乐新闻`

---
{% endraw %}
