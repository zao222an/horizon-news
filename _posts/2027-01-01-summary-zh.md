---
layout: default
title: "Horizon Summary: 2027-01-01 (ZH)"
date: 2027-01-01
lang: zh
---

{% raw %}
> 从 145 条内容中筛选出 12 条重要资讯。

---

**科技博客**
1. [莫里斯蠕虫源代码重见天日](#item-tech-blog-1) ⭐️ 5.0/10
2. [商用飞机火工品点火电路的资质与采购要点](#item-tech-blog-2) ⭐️ 4.0/10
3. [光热驱动的 BrainBot 纳米机器人穿越血脑屏障](#item-tech-blog-3) ⭐️ 4.0/10
4. [ESP32-S3 封装拆解：射频、数字逻辑与 PSRAM 三裸片](#item-tech-blog-4) ⭐️ 4.0/10

**足球与篮球**
1. [湖人 125 亿美元出售案签署最终购买协议](#item-sports-news-1) ⭐️ 8.0/10
2. [埃弗顿触发费尔南德斯解约条款](#item-sports-news-2) ⭐️ 7.0/10
3. [弗利特伍德终止哈里森·尼尔合同](#item-sports-news-3) ⭐️ 7.0/10
4. [斯托克城女足确认不申请升入 WSL2](#item-sports-news-4) ⭐️ 7.0/10

**国内外热点**
1. [特朗普签法禁中国电动车输美 15 年](#item-general-news-1) ⭐️ 9.0/10
2. [美打击古巴后金正恩吁捍卫主权](#item-general-news-2) ⭐️ 9.0/10
3. [美国禁战争博彩法生效 古巴袭击后 Polymarket 交易员获利](#item-general-news-3) ⭐️ 9.0/10
4. [巴基斯坦称两省冲突致 68 人死亡](#item-general-news-4) ⭐️ 9.0/10

---

## 科技博客

<a id="item-tech-blog-1"></a>
### [莫里斯蠕虫源代码重见天日](https://hackaday.com/2026/12/31/the-morris-worm-source-code-surfaces/) ⭐️ 5.0/10

rss · Hackaday · 12月31日 09:00

**「背景」** 1988 年，罗伯特·莫里斯发布的自我复制蠕虫旨在测量互联网规模并暴露主机安全缺陷，却造成大范围网络瘫痪。流行说法将其归因于“七分之一概率重复感染已感染主机”的规则。

**「方案」** 据文章介绍，研究者塞巴斯蒂安·加西亚遍寻原始研究者未果后，从莫里斯审判相关记录中找到一批九轨磁带，其中保存了六个版本的蠕虫源代码；部分虽经加密，但密码早在 1988 年就因 C 文件中的模式与暴力破解而恢复。他此前找到的数据转储也并非无用：蠕虫藏在数据中，知道 XOR 密钥即可还原其二进制版本。更关键的是，加西亚发现即使去掉七分之一规则，结果也不会改变：蠕虫遇到另一副本时一方会同意终止，但这一过程可能耗时近半小时；期间新副本不断到达，最终让机器被大量“垂死”蠕虫占满。

**「启示」** 这次源代码回收不仅补全了早期恶意软件史料，也修正了灾难成因的流行叙事：即便没有重复感染规则，缓慢的终止过程本身也可能导致拒绝服务。

**标签**: `#Morris worm`, `#malware history`, `#software archaeology`, `#source code recovery`, `#cybersecurity`

---

<a id="item-tech-blog-2"></a>
### [商用飞机火工品点火电路的资质与采购要点](https://www.edn.com/high-stakes-electronics-behind-commercial-aircraft-squib-firing-circuits/) ⭐️ 4.0/10

rss · EDN · 12月31日 13:36

**「背景」** 商用飞机火工品点火电路必须在获准指令前保持电气隔离，并在规定响应窗口内完成可靠触发，这同时牵涉点火回路设计与切割器药筒的选型和供应链管理。

**「方案」** 文章梳理了资格认证与采购中几个不能混用的区别。灭火瓶排放药筒与切割器药筒虽都采用电起爆，但机械功能不同，不能仅因起爆方式相同就视为可互换。切割器药筒的检查与更换应遵循批准维修文件和组件寿命限制，并与所在组件的维护同步；采购还需核对保质期、装机寿命和批次可追溯性，结构密封等优势只有在满足具体安装环境与压力条件时才有意义。电起爆与机械行程完成也是两件事，活塞运动可从数毫秒到更久，资格记录必须说明计时终点，而机械锁定不等于电路防再触发。电容放电单元中，储能是否足够、点火回路连续性和抑制状态应分别验证；EMI、HIRF 与 ESD 证据也须独立保留，其中 HIRF 要求取决于功能失效后果。文章还提醒，NASA 的航天案例只能提供分阶段解除保险、受监控抑制和分离开火路径等故障隔离思路，不能直接当作商用飞机适航要求。

**「启示」** 关键在于把电路保护、具体安装条件下的响应证据和可追溯记录连成完整证明链，而不是比较表面上的毫秒数字或单一部件参数。

**标签**: `#aircraft safety`, `#pyrotechnic actuators`, `#component qualification`, `#EMI/HIRF`, `#avionics`

---

<a id="item-tech-blog-3"></a>
### [光热驱动的 BrainBot 纳米机器人穿越血脑屏障](https://hackaday.com/2026/12/31/nanobots-on-the-brain/) ⭐️ 4.0/10

rss · Hackaday · 1月1日 03:00

**「背景」** 血脑屏障能阻挡大部分外来物质，却也让许多潜在的脑部药物无法进入，限制了可用疗法。Hackaday 这篇简讯介绍了加州理工学院用纳米机器人主动穿越该屏障的尝试。

**「方案」** 作者转述的 BrainBot 直径约 250 纳米，后端装有碳酸氢铵推进剂，外覆月桂酸蜡质封盖，并掺入吲哚菁绿以吸收近红外光。研究人员用穿过颅骨的近红外光束瞄准肿瘤或其他目标；月桂酸在 43°C 熔化后，封盖打开，受热的碳酸氢铵在体液中分解，产生类似“醋和小苏打火箭”的推力，使机器人朝背离光束的方向运动并抵达血脑屏障。其载荷端修饰可选择性结合血脑屏障的 DNA 适配体，帮助机器人通过屏障并释放药物；完成任务后机器人会生物降解。论文在小鼠中报告，其递送剂量可达传统方法的五倍，作者还提到该平台未必只用于脑组织。

**「启示」** 这展示了一种用光热开关控制推进与穿越屏障的主动递送思路，但简讯主要复述论文卖点，未展开安全性、靶向精度或与聚焦超声等现有开障手段的比较；有读者也质疑该方案过于绕路，并指出聚焦超声已用于临时开放血脑屏障十余年。

**标签**: `#nanomedicine`, `#blood-brain barrier`, `#drug delivery`, `#microrobotics`, `#science journalism`

---

<a id="item-tech-blog-4"></a>
### [ESP32-S3 封装拆解：射频、数字逻辑与 PSRAM 三裸片](https://hackaday.com/2026/12/31/a-look-inside-the-esp32-s3s-multi-die-package/) ⭐️ 4.0/10

rss · Hackaday · 1月1日 00:00

**「背景」** ESP32-S3 是低成本项目中同时获得可观算力与 Wi-Fi、蓝牙 LE 的常用 MCU，\[electronupdate\] 因此将其封装拆开，观察内部裸片结构，并顺带调查了它在 GitHub 项目中的流行度。

**「方案」** 拆解显示，该封装的 ESP32-S3 内部共有三颗裸片：负责射频的部分、数字逻辑与处理器部分，以及这一版本集成的 PSRAM。作者指出，另有同时集成 Flash 与 PSRAM 的变体，但除新增的 Flash 以外，其余裸片不变。射频裸片上的电感很容易辨认，视频中将其与原理图对照，说明这一部分如何产生 2.4 GHz 频率，如何把处理器发出的数据混入信号，并提取接收端的数据。多裸片封装的意义在于：射频裸片可以在不同 ESP32 变体之间复用，而封装内 Flash 与 PSRAM 的容量可在组装和封装阶段灵活调整。由于所拆模块使用外部 Flash，这颗 Flash 裸片、电压调节器和 USB-UART 芯片被作为开发板上的其他部件单独分析。作者还提到，尽管这一工艺并非最先进，分析主裸片时，光学显微镜的解析能力也已接近极限。在 GitHub 项目中，目标为 ESP32-S3 的项目数量约为 ESP32-C3 的三倍，并远超其他变体。

**「启示」** 作者认为，多裸片封装用同一颗可复用的射频裸片搭配不同容量的存储，以较低成本覆盖多种产品变体；而这次拆解也表明，对这类仍属常规的工艺，光学显微分析正逐渐接近其分辨率上限。

**标签**: `#ESP32-S3`, `#multi-die packaging`, `#semiconductor teardown`, `#RF die`, `#embedded systems`

---

## 足球与篮球

<a id="item-sports-news-1"></a>
### [湖人 125 亿美元出售案签署最终购买协议](https://www.cbssports.com/nba/news/lakers-sale-ownership-josh-kushner-bob-iger-mark-walter-jeanie-buss/) ⭐️ 8.0/10

据 CBS 体育报道，洛杉矶湖人队价值 125 亿美元的出售交易已签署最终购买协议，交易向完成再推进一步。报道同时确认，NBA 方面就正式批准该交易的投票预计将在 2027 年初进行。在联盟投票通过之前，交易尚未获得最终批准。

rss · CBS Sports - NBA · 12月31日 20:11

**「背景」** 签署最终购买协议意味着交易从谈判阶段进入正式交易文件阶段，而联盟各队的表决是剩余的关键环节。最终批准时间定在 2027 年初，意味着在此之前球队所有权结构不会正式变更。

**标签**: `#NBA`, `#Los Angeles Lakers`, `#team ownership`, `#sale`

---

<a id="item-sports-news-2"></a>
### [埃弗顿触发费尔南德斯解约条款](https://www.theguardian.com/football/2026/dec/31/everton-bid-29m-roberto-fernandez-trigger-espanyol-buyout-clause) ⭐️ 7.0/10

埃弗顿已触发西班牙人前锋罗伯托·费尔南德斯的 2900 万英镑解约条款，并获得与这名 24 岁球员谈判的许可。该条款金额为 3500 万欧元，仅适用于巴塞罗那和英格兰俱乐部，并将在 1 月 15 日上涨 1000 万欧元。费尔南德斯本赛季 18 场比赛打入 10 球，其中联赛 9 球；埃弗顿主帅莫耶斯希望加强锋线。目前交易尚未完成。

rss · The Guardian - Football · 12月31日 21:00

**「背景」** 埃弗顿今夏转会窗操作混乱，一线队目前仅有蒂尔诺·巴里一名正印前锋，他本赛季已打入 13 球，其中联赛 7 球。

**标签**: `#Everton`, `#Roberto Fernández`, `#Espanyol`, `#Premier League`, `#Transfer news`

---

<a id="item-sports-news-3"></a>
### [弗利特伍德终止哈里森·尼尔合同](https://www.theguardian.com/football/2026/dec/31/fleetwood-town-terminate-harrison-neals-contract-over-non-football-incident) ⭐️ 7.0/10

弗利特伍德镇俱乐部宣布，已终止中场哈里森·尼尔的合同，理由是“与足球无关的事件”，并称解约基于严重不当行为。俱乐部声明未披露事件的具体情况；这一决定意味着尼尔将离开球队阵容。

rss · The Guardian - Football · 12月31日 22:14

**「背景」** 尼尔自 12 月初以来一直处于停赛状态，并缺席了球队在卡拉宝杯四分之一决赛输给埃弗顿的比赛。他自球队 12 月 1 日英乙客场 1 比 0 战胜北安普顿后便未再出场。

**标签**: `#Fleetwood Town`, `#Harrison Neal`, `#contract termination`, `#League Two`, `#club discipline`

---

<a id="item-sports-news-4"></a>
### [斯托克城女足确认不申请升入 WSL2](https://www.theguardian.com/football/2026/dec/31/stoke-rule-out-promotion-womens-team-wsl2-billionaire-owner) ⭐️ 7.0/10

斯托克城俱乐部确认，其女足将不会申请升入女足英超第二级别联赛（WSL2），尽管球队在女足第三级别联赛半程过后排名第三。俱乐部女足与女童表现总监斯蒂芬·韦克林在内部采访中列出原因，包括球场条件、训练基地可用场地，以及她所称的工作人员与运营要求方面的“巨大跨越”。这意味着斯托克城女足本赛季不会争取通过升级进入 WSL2。

rss · The Guardian - Football · 12月31日 09:24

**「背景」** 斯托克城女足在女足第三级别联赛半程位列第三，并每年从亿万富翁老板约翰·科茨和俱乐部获得 100 万英镑资助。

**标签**: `#women's football`, `#Stoke City`, `#WSL2`, `#promotion`, `#club decision`

---

## 国内外热点

<a id="item-general-news-1"></a>
### [特朗普签法禁中国电动车输美 15 年](https://www.bbc.com/zhongwen/articles/cx4gg2dnn8e2o/trad?at_medium=RSS&amp;at_campaign=rss) ⭐️ 9.0/10

据 BBC 中文报道，特朗普已签署一项法律，禁止中国电动汽车进口美国，期限为 15 年。报道将这项措施称为华盛顿数十年来在汽车产业采取的最重大行动之一。现有报道仅提供标题和一句话摘要，未披露签署日期、法律名称、适用范围或例外条款。

rss · BBC Chinese · 12月31日 07:27

**「为何重要」** 若按报道实施，中国电动汽车制造商将在 15 年内无法进入美国市场，美国汽车行业和消费者也可能受到影响。现有报道未提供禁令的适用范围和例外条款，这些细节将决定哪些企业和车型受影响。

**标签**: `#US-China trade`, `#electric vehicles`, `#import ban`, `#legislation`, `#auto industry`

---

<a id="item-general-news-2"></a>
### [美打击古巴后金正恩吁捍卫主权](https://www.aljazeera.com/news/2027/1/1/kim-jong-un-urges-cuba-to-safeguard-its-sovereignty-following-us-strikes?traffic_source=rss) ⭐️ 9.0/10

据半岛电视台报道，在美军对古巴发动打击后，朝鲜领导人金正恩呼吁古巴捍卫自身主权，并称赞朝鲜在导弹防御能力方面取得的进展。报道将美方行动称为“攻击”，但没有说明打击的具体时间、地点、方式或后果，也未提供金正恩表态的完整内容。

rss · Al Jazeera · 1月1日 02:47

**「影响」** 金正恩的表态使朝鲜在美方对古巴动武后公开支持哈瓦那；报道未说明平壤是否会提供除表态以外的援助，其实际影响仍不清楚。

**标签**: `#North Korea`, `#Cuba`, `#US military strikes`, `#Geopolitics`, `#Missile defence`

---

<a id="item-general-news-3"></a>
### [美国禁战争博彩法生效 古巴袭击后 Polymarket 交易员获利](https://www.aljazeera.com/news/2027/1/1/betting-on-the-cuba-strike-what-we-know?traffic_source=rss) ⭐️ 9.0/10

据半岛电视台报道，美国已实施一项禁止对战争进行投注的法律。报道称，在古巴遭到袭击几分钟后，Polymarket 上的交易员再次获得利润。该报道篇幅简短，未说明袭击由谁发动、伤亡情况，也未提供有关袭击本身的确认细节。

rss · Al Jazeera · 1月1日 00:58

**「待解问题」** 报道未披露袭击的实施方与伤亡信息，相关事实仍待确认；同时，在美国已立法禁止战争投注的背景下，此类市场合约将如何处置尚不明确。

**标签**: `#Cuba`, `#military strike`, `#US law`, `#Polymarket`, `#war betting`

---

<a id="item-general-news-4"></a>
### [巴基斯坦称两省冲突致 68 人死亡](https://www.aljazeera.com/news/2026/12/31/pakistan-says-23-soldiers-45-fighters-killed-in-two-provinces?traffic_source=rss) ⭐️ 9.0/10

半岛电视台 12 月 31 日报道，巴基斯坦军方称，在两个省发生的安全事件中有 23 名士兵和 45 名战斗人员死亡。军方表示，其中 18 名士兵是在靠近阿富汗边境的俾路支省一处安全哨所遭无人机袭击时死亡。

rss · Al Jazeera · 12月31日 20:46

**标签**: `#Pakistan`, `#Balochistan`, `#security`, `#armed conflict`, `#casualties`

---
{% endraw %}
