#import "../template.typ": *

= 第 22 章　水生生态系统中的气候变化与寄生

#chap-meta([Climate Change and Parasitism in Aquatic Ecosystems], [David J. Marcogliese])

#abstract-box[
  气候变化已成为全球陆生和水生生态系统巨大威胁。虽然大多数关注聚焦对自由生活生物潜在效应，对病原体和疾病效应也有广泛兴趣。寄生虫无疑将受气候变化影响，但其丰度增加还是减少或分布增加还是减少并不明显。因为寄生虫传播与潜在宿主丰度和多样性相关，气候变化对自由生活生物效应也将影响其寄生虫。本章探索温度升高对寄生虫和宿主—寄生虫相互作用效应进展，重点近期适应效应进展和代谢模型在特定宿主—寄生虫系统应用。气候变化也将影响水生物免疫功能和生理。此外气候变化不在真空中运作，有许多相关非生物效应将影响寄生虫及其宿主。考察降水干旱、水文变化、富营养化、酸化、盐度和污染物与变暖气候关系对淡水和海洋生态系统寄生虫影响。这些效应也不独立运作，讨论多重胁迫对宿主—寄生虫系统联合效应。本章最后审视变暖气候中寄生更高阶生态效应和生态系统后果，最后提供气候变化对特别充分研究水生寄生虫效应系列案例。
]

== 22.1　引言

根据政府间气候变化专门委员会（IPCC）最新发现（Arias et al. 2021），全球生物圈正处于其气候绝无异议人类诱导的深刻变化之中。自 1850 年代中期以来全球地表温度增加超过 1 °C。各种模型预测 21 世纪剩余时间低 CO#sub[2] 和高 CO#sub[2] 排放情景温度增加分别从 1.0—1.8 °C 到 3.3—5.7 °C（Arias et al. 2021）。该变暖被认为至少数世纪不可逆。此外极端温暖条件频率将增加而极端寒冷减少，大多数区域极端降水增加（Arias et al. 2021）。确实（并非危言耸听），我在 2023 年夏季写本章时 BBC 新闻报道：（i）2023 年 7 月是自 1940 年有记录最热一天；（ii）6 月是自 1850—1900 全球有记录最热月；（iii）整个北大西洋 2023 年 4 月至 7 月经历相比 1985—1993 平均强烈热浪；（iv）大西洋 50°—60° N 之间日平均海表温度 2023 年为 1979 以来最高，比平均高 5 °C；（v）南极海冰范围 7 月为 1979 以来最低（https://www.bbc.com/news/science-environment-66229065；2023 年 11 月 3 日访问）。

必须记住气候变暖不在真空中发生。所有生态系统包括水生有无数连锁环境效应（Marcogliese 2001, 2008, 2016, 2023）。海洋已发生并将未来几十年继续发生众多前所未有变化（表 22.1）。所有这些扰动很可能影响海洋生物寄生。其中许多包括深海变暖、酸化和海平面上升被认为千年不可逆（Arias et al. 2021）。

#include "../tables/tab22_1.typ"

淡水环境变化相对幅度类似（表 22.2）。最重要者包括温度增加、更强降水、水文改变、氧浓度降低、富营养化和污染物水平增加，主要因长期低流量期和强降水径流（Jiménez Cisneros et al. 2014）。

#include "../tables/tab22_2.typ"

政府间生物多样性和生态系统服务科学政策平台（IPBES）和世界自然基金会（WWF）已确定气候变化为海洋和淡水生态系统生物多样性丧失主要驱动因素之一（IPBES 2019; WWF 2020）。海洋和淡水生态系统已全球改变且对自由生活物种效应广泛。有数据物种中约一半分布区向极地转移，三分之二物候提前（Pörtner et al. 2022）。生态系统经历局域物种丧失、疾病增加和大规模死亡事件。海洋生态系统不可逆转变源自珊瑚、海带和海草丧失（Pörtner et al. 2022）。河流生态系统中生物多样性和丰度已下降（Jiménez Cisneros et al. 2001, 2016; Jiménez Cisneros et al. 2014）。对淡水、沿岸和海洋生态系统效应正且将继续被污染、栖息地破碎化、土地利用变化和入侵物种加剧导致进一步不可逆变化（Jiménez Cisneros et al. 2014; Settele et al. 2014; Pörtner et al. 2022）。

作为变温生物且在水生生态系统中主要寄生于变温宿主，寄生虫预期受温度强烈影响。使用各种无脊椎动物和脊椎动物实验研究元分析发现暴露于温度作为胁迫增加病原体强度（Vicente-Santos et al. 2023）。此外由于其复杂生活史和依赖营养传播，寄生虫生物多样性与自由生活动物多样性相关（Hechinger and Lafferty 2005; Hechinger et al. 2007; Kamiya et al. 2014; Johnson et al. 2016）。因此水生生态系统寄生虫预期受气候变化广泛影响（综述见 Dobson and Carper 1992; Patz et al. 1996, 2000; Harvell et al. 1999, 2002; Marcogliese 2001, 2008, 2016, 2023; Altizer et al. 2013; Burge et al. 2014; Barber et al. 2016; Lõhmus and Björklund 2015; Byers 2020, 2021; Rohr and Cohen 2020; Woo et al. 2020）。确实寄生虫分布区转移可导致 5—10% 物种因气候变化诱导栖息地丧失灭绝，而宿主因气候变化和其他相关压力灭绝可导致仅蠕虫物种 30% 丧失（Carlson et al. 2017）。总体而言，气候变化应比直接生活史物种更多影响使用多宿主完成发育和繁殖复杂生活史物种（Harvell et al. 2002; Rohr et al. 2011）。专性寄生虫也应比广适者更受风险（Rohr et al. 2011），以及生活史某时感染变温宿主者（Harvell et al. 2002）。须注意后者包括水生生态系统绝大多数寄生虫。Carlson 等（2017）对野生动物寄生虫全球分析也发现变化气候中外寄生虫比内寄生虫更可能经历分布区缩减。

气候变化寄生虫和疾病研究众多研究空白和混杂因素已被鉴定（Marcogliese 2001, 2016; Rohr et al. 2011; Altizer et al. 2013）。一些未决问题包括：（i）温度变异和适应对寄生虫、宿主及寄生虫—宿主相互作用作用是什么；（ii）温度变化对寄生虫适合度净效应是什么；（iii）气候变化对寄生虫和宿主生态生理效应包括宿主免疫是什么；（iv）是否会发生寄生虫分布区转移、收缩或扩张及寄生虫与宿主间是否发生物候不匹配；（v）气候变化导致各种非生物变化包括降水水流、富营养化、酸化、海平面盐度和污染物水平对寄生影响是什么（见表 22.1 和 22.2）；（vi）气候诱导寄生和疾病变化在群落水平级联效应是什么？这些问题将是本章剩余焦点。

== 22.2　温度与寄生虫

温度无疑研究最充分影响寄生虫环境因素。对其影响蠕虫经典广泛综述可追溯 40 多年前（Chubb 1977, 1979, 1980, 1982）。更高温度将加速寄生虫生长率、发育和成熟（Marcogliese 2001; Barber et al. 2016），也增加死亡率（Dobson and Carper 1992; Harvell et al. 2002）（图 22.1），使净效应预测困难（Dobson and Carper 1992; Harvell et al. 2002; Altizer et al. 2013）。温度对寄生虫效应不仅物种间包括近缘种间变化，还可同一生活史内阶段间变化（Marcogliese 2001; Morley 2011; Altizer et al. 2013; Morley and Lewis 2015; Barber et al. 2016; Scott 2023）。此外对寄生虫效应还因温度升高对宿主特别变温宿主效应复杂化（Marcogliese 2001; Altizer et al. 2013）。由于气候变化对寄生虫或宿主适合度非线性效应预测进一步复杂，适合度在低于和高于最适温度均应下降（Rohr et al. 2011; Altizer et al. 2013; Rohr and Cohen 2020）。本质上为准确预测气候变化对复杂生活史寄生虫效应，必须知道温度对所有寄生虫阶段和所有生活史宿主影响及各种宿主—寄生虫相互作用（图 22.1；Barber et al. 2016）。温度也可调节宿主和寄生虫栖息地选择和行为，影响宿主与寄生虫相遇率和抗性（图 22.1；Barber et al. 2016）。例如人类吸虫病原曼氏血吸虫 *Schistosoma mansoni* 毛蚴和尾蚴游泳速度均与温度正相关，提示更暖温度可导致传播增加（Nguyen et al. 2020）。然而这些行为改变不一定可预测。温度增加影响不同吸虫物种尾蚴活动水平幅度不同有时方向相反（Koprivnikar and Poulin 2009; Koprivnikar et al. 2010; Selbach and Poulin 2020）。潮间带吸虫 *Maritrema novaezealandense* 尾蚴逸出和活动平均均随温度增加但也受寄生虫基因型影响，使复杂情况更复杂（Berkhout et al. 2014）。确实温度响应方向随基因型变化。

#fig("22.1", "figures/fig22_1.svg", [概念模型描绘假设具自由生活卵、自由生活感染阶段、一个变温中间宿主和一个变温终宿主的蠕虫寄生虫受变暖气候修饰易感生活史性状。受温度影响宿主性状涉及中间和终宿主。黑实线：温度对寄生虫阶段和宿主直接效应；深蓝虚线：寄生虫生活史阶段序列进展；浅蓝实线：变暖气候因宿主性状修饰对寄生虫生活史阶段效应；红实线：与更暖气候相关环境扰动对寄生虫生活史阶段和宿主效应。须注意效应不仅寄生虫物种间变化，也物种内阶段间变化。此外效应将依特定生态系统中经历胁迫组合变化。修改重绘自 Marcogliese（2001）。])

寄生虫自由生活阶段直接受环境条件包括温度影响（Pietrock and Marcogliese 2003）。作为类群在温度对自由生活阶段效应大规模分析综合之处，吸虫研究最充分之一。一项已发表研究元分析中，螺中间宿主尾蚴逸出在 10 °C 增加后增加高达 200 倍平均八倍（Poulin 2006）。这些尾蚴生产力增加高于大多数生理功能敏感性预测（预期两至三倍增加）。相反另一纳入最低逸出温度阈值和适应的低中纬度物种元分析中，尾蚴逸出在 20 和 25 °C 间不受影响而在更高温度下降（Morley and Lewis 2013）。温度对螺宿主内尾蚴发育也无影响。这些结果共同提示某种程度热稳定性（Morley and Lewis 2013）。两项研究对气候变化吸虫传播效应产生截然不同预测。吸虫卵发育随温度增加但在高温减慢，典型无脊椎动物响应（Morley and Lewis 2017）。相反卵孵化在吸虫物种中中温范围显示热稳定性然后在高温下降（Morley and Lewis 2017）。热稳定性也观察到吸虫毛蚴，其从卵孵化并感染螺宿主。确实毛蚴存活和代谢很大程度上不受温度影响，甚至比尾蚴更甚，反映该生活史阶段热稳定性（Morley 2012）。最后毛蚴和尾蚴对下一宿主感染性在最佳热范围随温度增加随后在更高温度下降（Morley and Lewis 2015）。相反囊蚴感染性在低温最高并随温度增加下降。

具直接生活史鱼类病原如寄生于鲑科鱼海虱（*Lepeophtheirus salmonis*），更暖温度一个效应是增加发育但也增加幼虫阶段死亡率并可能限制扩散（Costello 2006; Fast and Dalvin 2020）。然而延长更暖温度到深秋延长感染期允许感染率和丰度增加。减少世代时间和延长暴露期可能也将导致更大总体繁殖（Fast and Dalvin 2020）。然而夏季高于特定阈值（18 °C）更暖温度可限制寄生虫发育甚至停止繁殖（Fast and Dalvin 2020）。暴露于更暖空气温度潮间带东部牡蛎（*Crassostrea virginica*）相比暴露更冷温度潮下带淹没牡蛎具有更高原生生物寄生虫 *Perkinsus marinus* 强度（Malek and Byers 2018）。虽对牡蛎本身无不利，实验暴露牡蛎于高于平均空气温度 35 °C 导致寄生虫强度峰值，提示气候变暖将通过增加 *P. marinus* 感染水平对东部牡蛎负面效应（Malek and Byers 2018）。

评估气候变化对寄生虫效应一困难是缺乏长期数据。近期 Wood 等（2023）检查 1880 至 2019 美国西北沿岸普吉特湾海洋鱼类寄生虫长期变化，使用博物馆标本藏品获得历史数据及温度和其他环境因素历史记录。他们发现某些物种 52% 随时间下降。这些下降发生在生活史有三个或更多宿主蠕虫寄生虫而非一或两宿主者，提示生活史复杂性促成寄生虫对气候变化脆弱性（Wood et al. 2023）。虽然温度仅解释寄生虫丰度时间变异有限量，他们发现污染物水平或宿主密度对丰度无影响。

=== 22.2.1　热适应和温度变异性

温度变异性和极端温度预期随气候变化增加（Arias et al. 2021）。热适应能力反映生物响应变化温度能力（Rohr et al. 2013, 2018）。由于其小体型和比宿主更快代谢率，寄生虫可能预期更快适应变化温度因而在气候变化条件下增殖（Raffel et al. 2013; Rohr and Cohen 2020）。确实 500 多种外温生物大规模分析提示小生物比大生物适应更快（Rohr et al. 2018）。虽然温度对寄生虫效应已研究数十年（Marcogliese 2001），早期实验工作未考虑适应（Morley and Lewis 2013; Marcogliese 2016），然而一项吸虫尾蚴从其螺中间宿主发育和逸出研究考虑适应效应导致与先前研究不同结论（Morley and Lewis 2013）。一组纳入适应效应实验，淡水吸虫 *Ribeiroia ondatrae* 从其螺中间宿主[*Planorbella*（=*Helisoma*）*trivolvis*]尾蚴释放受适应温度和持续时间影响（Paull et al. 2015）。适应效应也随温度变化且 *R. ondatrae* 与其绿蛙（*Lithobates clamitans*）蝌蚪宿主间不同（Altman et al. 2016）。尾蚴在蝌蚪建立及囊蚴消除也随适应温度变化但程度不同（Altman et al. 2016）。

宿主—寄生虫相互作用不仅受温度增加影响也受温度变异影响（Marcogliese 2016）。暴露于变化温度制度导致古巴树蛙（*Osteopilus septentrionalis*）壶菌 *Batrachochytrium dendrobatidis*（Bd）更高强度及相比恒定温度制度更大宿主死亡（Raffel et al. 2013；另见第 4 章）。此外中美洲和南美洲 *Atelopus* 和 *Telmatobius* 属无尾类 Bd 感染全面分析清楚将宿主种群下降与全球 El Niño 气候事件相关温度变异性联系（Rohr and Raffel 2010）。感染新西兰泥螺（*Zeacumantus subcarinatus*）*M. novaezealandense* 尾蚴生产及生活史中对下一宿主（端足类 *Paracalliope novizealandiae*）感染性受可变温度暴露与恒定温度不同影响（Studer and Poulin 2013）。值得注意传播成功在热浪处理最高（Studer and Poulin 2013）。另一热浪实验暴露螺中间宿主（*Lymnaea stagnalis*）于吸虫 *Echinoparyphium aconiatum* 导致感染增加无论暴露 3 或 7 天。然而第二实验仅 7 天后观察到感染成功增加（Leicht and Seppälä 2014）。温度变化也影响 *R. ondatrae*—*P. trivolvis* 寄生虫—宿主系统尾蚴释放幅度（Paull et al. 2015）。总体这些研究证明适应效应和温度变异性对寄生虫及其生活史阶段、宿主和宿主—寄生虫相互作用有不同效应使预测成问题（Marcogliese 2016）。

=== 22.2.2　气候变化对寄生虫和宿主性状净效应

如上所述温度对寄生虫及其生活史阶段、宿主和宿主—寄生虫相互作用有不同效应（Marcogliese 2001, 2016）。因此为理解变化气候中寄生和疾病必须在寄生虫整个生活史检查温度对宿主—寄生虫系统效应（Barber et al. 2016; Marcogliese 2016, 2023）。少数研究能检查模拟气候变化更暖温度对寄生虫生活史内多个中间宿主传播和感染效应（表 22.3）。这些研究清楚突出考虑温度对宿主和寄生虫二者效应时可导致非线性（见 Rohr et al. 2011）。此外它们强化尽管 22.2 节描述常见模式，净效应在物种和宿主—寄生虫系统间可变使预测困难观念。

#include "../tables/tab22_3.typ"

上述 *R. ondatrae* 系统中暴露高温导致寄生虫卵和尾蚴发育速率增加同时增加尾蚴死亡率（Paull and Johnson 2011）。它也增强螺中间宿主 *P. trivolvis* 生长、繁殖力和死亡率，而感染螺生长率增加但繁殖力降低（Paull and Johnson 2011）。第二中间宿主此例太平洋 chorus 蛙（*Pseudacris regilla*），尾蚴穿透增加但建立随温度增加下降（Paull et al. 2012）。囊蚴强度也在最高温度（26 °C）下降但畸形形式病理在中间温度（20 °C）最高最低在最高温度（Paull et al. 2012）。

螺 *Z. subcarinatus* 尾蚴生产力、端足类第二中间宿主（*P. novizealandiae*）感染和囊蚴发育均在 *M. novaezealandense* 中间温度（20—25 °C）达到峰值（Studer et al. 2010）。端足类存活随温度下降但即使寄生虫传播减少，寄生虫诱导死亡在最高温度（≥30 °C）最大（Studer et al. 2010）。

另一海洋吸虫 *Himasthla elongata* 研究提供可比信息。温暖温度（22 °C）从第一中间宿主螺 *Littorina littorea* 尾蚴生产力及对第二中间宿主蓝贻贝（*Mytilus edulis* 广义）感染性达到峰值而尾蚴存活降低（Díaz-Morales et al. 2022），类似上述研究。螺死亡率也在温暖温度增加。作者结论更暖温度尾蚴和螺死亡率将超过尾蚴生产力和感染性增加从而减少传播（Díaz-Morales et al. 2022）。奇怪的是同一宿主—寄生虫系统单独实验中蓝贻贝（*M. edulis* 广义）中度 *H. elongata* 感染结合温度增加对贻贝存活有相加负面效应，但高感染水平似乎保护贻贝免受温度胁迫对这些宿主负面冲击（Selbach et al. 2020）。

=== 22.2.3　生态生理方法

准确模型需预测气候变化对宿主—寄生虫相互作用效应（Rohr et al. 2013; Molnár et al. 2017）。两种方法可能。第一标准易感—感染—恢复（SIR）模型数据密集且特定于宿主—寄生虫系统。第二更一般策略模型基于对温度变化一般生理响应并可解释数据非线性（Altizer et al. 2013; Rohr et al. 2013; Rohr and Cohen 2020）。这方面生态代谢理论大有前景（Rohr et al. 2011, 2013; Altizer et al. 2013; Rohr and Cohen 2020）。该应用发展温度与寄生虫和宿主体型及代谢间关系预测气候变化对宿主—寄生虫相互作用效应（Rohr et al. 2011; Altizer et al. 2013; Molnár et al. 2017）。模型成功应用于北极陆地线虫—驯鹿系统（Molnár et al. 2013）但需在其他寄生虫测试（Molnár et al. 2017），特别水生环境。
寄生虫及其宿主可对相同温度条件响应不同（Marcogliese 2001; Altizer et al. 2013）并具有不同最佳性能峰。宿主和寄生虫生命率响应可由热性能曲线（TPCs）描述，通常非线性并在可耐受温度范围边缘逐渐或突然减弱（Molnár et al. 2017; Byers 2020, 2021）。TPCs 可在宿主和寄生虫间比较以确定谁将从温度增加受益。更具体地可计算寄生虫生长或复制及宿主减少或限制寄生虫生长能力的 TPCs（Raffel et al. 2013; Rohr et al. 2013）。TPCs 也可用于比较感染与未感染宿主在一系列温度范围存活（Byers 2020）。Gehman 等（2018）实验证明感染（或未）根头类 *Loxothylacus panopaei* 蟹 *Eurypanopeus depressus* 存活热最适偏移，寄生宿主比未感染蟹有更低存活热最适和致死最大温度。基本上感染蟹比未感染有更低存活最佳温度（Gehman et al. 2018）。因此预测寄生虫感染率随温度增加下降且 2 °C 变暖将灭绝。因此作者建议 *L. panopaei* 无适应不能从目前美国东海岸分布区向北扩张（Gehman et al. 2018）。比较寄生甲藻 *Haematodinium* spp. 在两种不同蟹的 TPCs 提示寄生虫在更暖温度比宿主表现更好（Shields 2019）。相反若宿主比寄生虫拥有更广热范围可能因其较大体型更大适应能力，它可能找到寄生虫热避难所（Gsell et al. 2023）。另一复杂因素是感染可改变宿主热限对其不利（Hector et al. 2021）。

预测温度转移时寄生虫将胜过宿主，且寄生虫在其响应比宿主更好情况而非单独确定最佳温度时应达到最高丰度（Rohr and Cohen 2020）。这称热不匹配假说（TMH），为两栖动物壶菌 Bd 跨近 600 种群开发（Cohen et al. 2017）。提示冷气候宿主在温暖条件更感染风险，而暖气候宿主在寒冷条件更风险（Cohen et al. 2017; Rohr and Cohen 2020）。确实分析 >7000 陆地淡水宿主种群观察到正是如此，外温宿主显示最强结果（Cohen et al. 2020）。此外直接生活史寄生虫比复杂生活史显示更强病理效应（Cohen et al. 2020）。模型预测温带外温生物将经历感染风险增加而热带区域感染风险降低（Cohen et al. 2020）。温带蠕虫在温带区域表现最好而真菌寄生虫感染率在热带下降。TMH 相比替代模型最好解释大量 *Atelopus* spp. 种群因 Bd 下降时间和地点并受实验室实验支持（Cohen et al. 2019; Rohr and Cohen 2020）。

=== 22.2.4　气候变化与免疫响应

变温动物免疫系统像所有生理过程依温度（Bowden 2008; Scharsack and Franke 2022）。鱼免疫功能与寄生虫感染率均因温度变化季节变化（Magnadottir 2010），但依赖宿主适应温度范围其物种特异（Scharsack and Franke 2022）。溶菌酶活性、血浆免疫球蛋白 M（IgM）浓度及主要组织相容性复合体（MHC）和细胞因子基因表达在鱼中均温度依赖，溶菌酶和 IgM 水平与温度正相关（Bowden 2008）。然而先天免疫响应相对温度独立（Magnadóttir 2006）。确实在鱼种可耐受温度范围内先天免疫响应在相对低温及广泛温度范围运作，而获得性免疫响应在较高温度更好（Magnadóttir 2006, 2010; Scharsack and Franke 2022）。两个系统和总体免疫功能在中间温度最佳（Scharsack and Franke 2022）。通常急性温度变化降低吞噬活性、呼吸爆发性能和抗体产生（Martin et al. 2010）。确实极端温度特别热浪可导致更低免疫功能和疾病增加（Martin et al. 2010）。快速大幅温度偏移导致胁迫和免疫功能障碍，因此温度变异也可降低疾病抗性（Harvell et al. 1999; Scharsack and Franke 2022）。然而鉴于温暖温度增加免疫酶活性（Altizer et al. 2013），全球变暖可能对外温动物疾病免疫正面效应（Martin et al. 2010; Rohr et al. 2011），只要温度不接近宿主上限允许范围（Scharsack and Franke 2022）。或者长期温暖温度可导致慢性胁迫阻碍免疫响应和疾病抗性（Marcogliese 2001, 2008; Harvell et al. 2002; Scharsack and Franke 2022）。此外病原体和寄生虫感染也可降低上限热限（Marcogliese 2008; Hector et al. 2021）。产生基本问题“谁从气候变化受益最多，寄生虫还是宿主？”（Scharsack et al. 2016）。虽然温度增加加速寄生虫生长和发育，宿主免疫活动也可能增加。此外若免疫响应调节宿主—寄生虫相互作用，气候变化预期对寄生虫种群动态影响较小（Harvell et al. 2007）。

Raffel 等（2006）探索温度变化如何改变最佳免疫功能。通过检查季节性采集红点蝾螈（*Notophthalmus viridescens*）免疫功能，他们测试不同时间尺度两个预测。第一短期滞后假说认为温度依赖免疫响应滞后温度变化。第二季节适应假说认为免疫细胞生产随长期温度下降降低直至宿主适应低温。结果支持两个假说：蝾螈淋巴细胞水平对温度变化观察几天滞后；相反蝾螈观察季节适应效应，秋季血液淋巴细胞、中性粒细胞和嗜酸性粒细胞水平降低（Raffel et al. 2006）。作者结论温度变异性可能增加感染易感性（Raffel et al. 2006）。

气候变化可能不同影响寄生虫取决于调节各种群过程。一项欧洲兔（*Oryctolagus cuniculus*）两种单宿主线虫二十年研究值得提及，因水生生态系统无类似研究。*Graphidium strigosum* 种群在兔中不受调节而 *Trichostrongylus retortaeformis* 受免疫响应调节（Mignatti et al. 2016）。气候变暖与两种线虫土壤幼虫感染阶段增加相关。然而 *G. strigosum* 在兔中强度随时间增加而 *T. retortaeformis* 无长期趋势（Mignatti et al. 2016）。当然这些结果可能不适用于外温动物，其免疫响应随温度变化。

总体已研究鱼中（图 22.2），获得性免疫响应和免疫基因表达增加而先天免疫响应在所测最高温度降低（Dittmar et al. 2014）。水体外温动物免疫功能温度效应也许最好研究于三刺鱼（*Gasterosteus aculeatus*）（另见 22.6 节）。令人惊讶测量两个不同种群三刺鱼若干免疫参数，先天和获得性免疫响应均在次优温度（13 °C）最高。先天和获得性免疫响应从最适（18 °C）增至更暖（24 °C）后降低（另见 Franke et al. 2017, 2019）。包括作为先天免疫响应指标呼吸爆发和反映获得性免疫响应淋巴细胞增殖（Dittmar et al. 2014; Franke et al. 2017, 2019; Scharsack et al. 2021）。暴露模拟热浪 28 °C 及随后恢复最适温度后免疫功能破坏（Dittmar et al. 2014）。有趣的是来自溪流环境冷适应鱼比来自更多变栖息地鱼响应更强更易受热浪效应。将实验中宇宙三刺鱼暴露热浪后，中等数量主要组织相容性复合体（MHC）IIb 等位基因者比低和高数量者存活最好且寄生虫数最低（Wegner et al. 2008）。因此 MHC 多样性可能在极端气候事件对鱼健康和寄生抗性效应中起作用。一项检查 14 个免疫相关基因表达实验室研究发现暴露增加温度影响三刺鱼基因表达。主导短期热效应（寄生虫暴露后改变温度）对基因表达影响强于滞后长期热效应（寄生虫暴露前改变温度制度），尽管后者效应不可忽略（Stewart et al. 2018）。主导温度效应实验中 14 个基因中 12 个在 7 和 23 °C 间显示基因表达变化，14 中 6 个在 7 和 15 °C 间受影响（Stewart et al. 2018）。然而允许区分热效应和非热季节效应对免疫基因表达长期中宇宙实验证明潜在季节效应与热效应同样重要，对寄生虫疾病严重性有意义（Stewart et al. 2018）。总体三刺鱼中急性温度增加后有宿主胁迫响应且免疫活动降低。慢性暴露较高温度免疫响应显示一些恢复迹象但仍有宿主胁迫指示（Scharsack et al. 2016）。

#fig("22.2", "figures/fig22_2.svg", [源自已发表实验研究几种淡水海洋鱼温度对免疫活动效应示意。x 轴水平条显示研究温度范围。箭头指示该物种对免疫系统特定效应发生温度。y 轴显示不同鱼自然温度范围（经许可重绘自 Dittmar et al. 2014）。原始参考文献见 Dittmar et al.（2014）。])

像其他外温动物两栖动物显示温度依赖免疫（Rollins-Smith and Woodhams 2012; Rollins-Smith 2017）。众所周知两栖动物免疫在低温受损（Rollins-Smith 2017），但对暴露温暖温度效应相对少知（Rollins-Smith and Le Sage 2023）。然而两栖动物免疫系统与其他脊椎动物类似尽管变态时完全重组织（Rollins-Smith and Woodhams 2012）。应预期两栖动物免疫在高温可能增强如鱼。太平洋 chorus 蛙（*P. regilla*）在 17 至 26 °C 实验感染中所测最高温度显示最高吸虫囊蚴清除率（Paull et al. 2012）。证据提示两栖动物在更暖温度可能更好抵抗壶菌（*Batrachochytrium* spp.）感染（Rollins-Smith 2017）。幼虫两栖动物微生物组近期受关注并被认为在疾病抗性中功能。这些微生物群落在升高温度改变可能降低病原体抗性（Rollins-Smith and Le Sage 2023）。

温度对无脊椎动物免疫系统效应知之甚少。无脊椎动物免疫系统非适应性由先天和体液组分组成（Mydlarz et al. 2006; Ellis et al. 2011）。相比脊椎动物无脊椎动物研究相对少（Ellis et al. 2011）。淡水中池塘螺 *Lymnaea stagnalis* 酚氧化酶和抗菌活性 30 °C 低于 15 °C（Seppälä and Jokela 2011）。模拟热浪对 *L. stagnalis* 免疫响应 1—5 天无影响，但模拟热浪维持更长时间血细胞浓度和酚氧化酶样活性降低（Leicht et al. 2013, 2017; Salo et al. 2017）。海洋等足类 *Idotea balthica* 模拟热浪导致免疫能力降低特别吞噬作用（Roth et al. 2010）。相反模拟热浪后雄性酚氧化酶活性降低而雌性不（Roth et al. 2010）。等足类或 *L. stagnalis* 模拟热浪均不影响血细胞数（Roth et al. 2010; Seppälä and Jokela 2011）。元分析揭示延长热浪对水体外温脊椎动物氧化状态强效应（Messina et al. 2023）。温度增加对海洋无脊椎动物先天和体液免疫组分效应众多其他例子见表 22.4 和 Mydlarz 等（2006）。一般而言暴露持续时间重要且效应取决于如温度等胁迫联合或单独测试（Ellis et al. 2011）。总体温度增加将影响先天和体液免疫响应组分包括抗菌蛋白、酚氧化酶系统、抗菌蛋白和抗氧化酶活性等（Mydlarz et al. 2006; Ellis et al. 2011）。珊瑚和其他宿主专性藻类共生体生物特别受温度胁迫影响（Mydlarz et al. 2006）。确实与气候变化相关免疫受损宿主疾病暴发被认为在珊瑚最知名。热胁迫包括变暖导致共生藻从珊瑚排出导致白化，被认为增加机会性病原体如真菌 *Aspergillus sydowii* 易感性（Mydlarz et al. 2006）。

#include "../tables/tab22_4.typ"

== 22.3　分布区转移、季节性和物候

全球变暖已导致淡水和海洋宿主分布区转移（Pörtner et al. 2022）。这些转移将把寄生虫带入新栖息地并与新幼稚宿主接触（Marcogliese 2001; Altizer et al. 2013）。例如 Marcogliese（2001）推算总计 83 种潜在寄生引入北美五大湖可能随变化气候向北扩张分布区入侵鱼到达。然而尚不清楚气候变化导致寄生物种分布纬度转移是否将导致疾病净增加或减少（Lafferty 2009）。此外气候变化可能提供有利于外来物种在其本土范围外入侵和建立条件（Marcogliese 2001; Walther et al. 2009; Byers 2021）。

或许与温度气候相关寄生分布区变化最公认关联是东部牡蛎 *Crassostrea virginica* 及其原生生物寄生虫 *Perkinsus marinus*（Dermo 病病原）。美国东海岸该牡蛎在温暖冬季期间从长岛向北分布扩张至缅因，现在疾病暴发观察于远北于先前分布区区域（见 Harvell et al. 2002; Marcogliese 2008; Burge et al. 2014; Byers 2021; Okon et al. 2023）。东部牡蛎另一疾病 MSX 病（由原生生物 *Haplosporidium elson* 引起）流行也沿东海岸向北扩散随后温暖冬季条件（见 Marcogliese 2008; Burge et al. 2014）。其他病原体如海虱也可能预期向北扩张分布（Fast and Dalvin 2020）。

宿主物候和季节传播模式转变也将影响宿主—寄生虫相互作用（Marcogliese 2001; Altizer et al. 2013）。许多寄生虫已使其生活史适应宿主季节出现以促进中间和终宿主间传播（Marcogliese 2001）。然而关于寄生虫丰度随温度物候变化信息很少。Paterson 等（2023）搜索淡水生态系统吸虫在中间和终宿主中丰度从春季到夏季过渡随季节温度变暖一般模式。除第一中间宿主螺感染率从春到夏增加弱倾向外，他们无法检测季节间感染率或丰度任何普遍趋势在第二中间或终宿主无论宿主类群或栖息地，在 39 个不同吸虫科代表中。确实从春到夏种群下降与增加一样常见（Paterson et al. 2023）。显然这些结果指示物种特异响应变化再次使气候变化对寄生虫效应预测成问题。

暴露高温加速中间螺宿主生长、产卵和死亡率及蝌蚪发育。它们也促进吸虫 *R. ondatrae* 卵和尾蚴发育（Paull and Johnson 2011; Paull et al. 2012）。该寄生虫导致无尾类畸形但两栖动物发育存在关键窗口此时蝌蚪对寄生虫导致肢体畸形最敏感（Bowerman and Johnson 2003; Paull et al. 2012）。该关键窗口部分解释为何一些两栖物种畸形率更高。宿主—寄生虫相互作用时间此类偏移可将寄生虫传播移到关键窗口外蝌蚪（见 Paull and Johnson 2018）。若发生则两栖动物畸形率将下降。虽然尚不知畸形是否增加变态无尾类对捕食脆弱性（Johnson et al. 2004），如此假定并非不合理。感染两栖动物捕食任何减少可降低向终宿主传播并限制随后寄生虫繁殖。

控制寄生虫强度后，太平洋 chorus 蛙（*Pseudacris regilla*）来自更暖低海拔地点相比更冷高海拔区域 *R. ondatrae* 导致严重肢体畸形高 50%（McDevitt-Galles et al. 2020）。宿主与寄生虫物候同步被认为在更暖温度最大导致作者结论气候变暖可增加畸形率（McDevitt-Galles et al. 2020）。

两种吸虫从螺尾蚴释放时间和食蚊鱼（*Gambusia affinis*）感染在美国南卡罗来纳暴露热排放水库改变。*Tylodelphys scheuringi* 从 *Planorbella trivolvis* 到食蚊鱼传播期在水库延长，尽管最暖月尾蚴释放停止相比环境条件（Aho et al. 1982）。类似地 *Posthodiplostomum*（=*Ornithodiplostomum*）*ptychocheilus* 从 *Physa* sp. 尾蚴释放时间也延长且最暖月也停止相比参考水。然而虽然该吸虫被食蚊鱼招募期延长也在最暖月中断（Camp et al. 1982）。绦虫 *Schyzocotyle*（=*Bothriocephalus*）*acheilognathi* 招募在北卡罗来纳另一热改变水库食蚊鱼持续整年而环境水域较冷月无招募（Granath and Esch 1983）。顺便这些研究也说明使用热改变冷却水库模拟气候变化对寄生虫种群动态效应价值（Dobson and Carper 1992; Marcogliese 2001）。

== 22.4　相关环境效应

如上所述气候变化环境效应不限于温度（表 23.1 和 23.2）。连锁效应渗透淡水和海洋生态系统。此处须指出寄生虫和宿主对下文任何环境条件耐受可能相当不同。若寄生虫耐受比宿主广它可能环境变化表现更好。然而若宿主耐受更广它可能找到环境避难所远离寄生虫类似先前描述热避难所效应（Gsell et al. 2023）。

=== 22.4.1　降水和文水

降水变异性预期增加，全球大多数区域强降水频率和强度增加（Arias et al. 2021）。干旱也预期增加（Arias et al. 2021）。这些变化可对淡水和沿岸生态系统深远影响（图 22.3）。对淡水寄生虫效应已由 Marcogliese（2001, 2016）综述。强降水带来径流增加和更高溪流流量。寄生虫自由生活阶段可在强水流从栖息地移除及经历低感染率（Marcogliese 2001, 2016）。这些包括粘体动物如 *Myxobolus cerebralis*（鲑科鱼旋转病病原）和吸虫如 *Schistosoma mansoni* 和 *Diplostomum spathaceum*（见 Marcogliese 2001, 2016）。类似地强水流可破坏直接生活史外寄生虫传播（Marcogliese 2001）。

#fig("22.3", "figures/fig22_3.svg", [降水变化对湖泊、河流和沿岸区域非生物和生物效应一般示意。降水增加效应以黑字显示。降水减少效应以红字显示。变化将以不同方式影响寄生虫及其群落依对不同非生物参数敏感性、传播方式及其中间和终宿主。所示许多非生物和生物效应将被温度增加加剧。HABs 有害藻华。])

Marcogliese（2001）预测高溪流流量将降低寄生虫多样性，部分基于粘体动物和吸虫研究实验结果。此外寄生虫多样性与美国内布拉斯加 Platte 河系统平原 killifish（*Fundulus zebrinus*）和 fathead minnow（*Pimephales promelas*）溪流流量负相关伴幼虫吸虫感染率和丰度下降（Janovy and Hardin 1988; McDowell et al. 1992; Janovy et al. 1997）。加拿大魁北克 Richelieu 河，spottail shiners（*Notropis hudsonius*）寄生虫物种丰富度实际在高水位年高于低水位年但总体寄生虫丰度低水位年更大（Marcogliese et al. 2016）。此外圣劳伦斯河魁北克 spottail shiners 平均粘体动物群落内组合物种丰富度与水流负相关。降雨显示对墨西哥 Yucatan Celestun 沿岸潟湖螺和鱼寄生虫季节效应。若干寄生物种感染宿主比例主要显示与长期盛行降雨模式滞后相关增加尽管也观察感染率立即增加（Pech et al. 2010）。降雨也影响两栖动物壶菌 Bd 感染率，巴西大西洋森林雨季月更高（Ruggeri et al. 2018）。相反哥斯达黎加各地点七种无尾类 Bd 感染率与年降水负相关（Whitfield et al. 2017）。

一些淡水生态系统水位预期随气候变化下降包括五大湖和圣劳伦斯河因预测蒸发超过降水（Marcogliese 2001）。因此吸虫如导致鱼白内障失明的 *Diplostomum* spp. 及导致黑点病者感染预测增加（Marcogliese 2001）。太平洋西北地区气候温度和降水变化预期导致更早春季径流、更低春季洪水及延长更低更暖夏季流量期，所有这些可导致粘体动物 *M. cerebralis* 传播增强（Alexander and Bartholomew 2020）。

虽然世界许多地区降水预期增加其他地区减少导致全球溪流流量下降（Zhang et al. 2023）、湿地和洪泛平原面积丧失（Marcogliese 2001; Schindler 2001）、延长旱季（Fu et al. 2013）和更频繁区域干旱（Feyen and Dankers 2009; Espinoza et al. 2019; Stokstad 2021; Bochow and Boers 2023）。美国持续 16 个月干旱……
1976—77 年英国对动植物生活产生巨大影响。淡水生态系统经历更高温度、更低水位、溶解氧降低和营养输入富营养化（Morley and Lewis 2014a）。鱼场遭受众多疾病暴发包括由原生生物 *Ichthyobodo necator* 引起 costiasis 和由真菌 *Saprolegnia parasitica* 引起 saprolegniosis。低溪流流量、温度增加和富营养化与水生野生动物各种寄生虫出现相关而其他下降。然而寄生虫包括原生生物、吸虫和真菌对干旱条件总体正面响应（Morley and Lewis 2014a）。水位下降和干旱增加影响寄生虫传播过程季节性和物候（Marcogliese 2001）。例如太平洋 chorus 蛙变态个体 *R. ondatrae* 囊蚴感染率随池塘面积减少显著下降。池塘更快干涸蝌蚪更快变态因而感染尾蚴暴露减少（Paull and Johnson 2018）。这些效应超过富营养化对蛙感染强度和畸形程度效应（Paull and Johnson 2018；见下文 22.4.2 富营养化）。另一蛙—吸虫系统观察临时和永久池塘间感染差异。临时池塘灰树蛙（*Dryophytes versicolor*）蝌蚪吸虫 *Telorchis* sp. 囊蚴平均丰度比永久池塘高四倍（Kiesecker and Skelly 2001）。临时池塘暴露感染螺（*Pseudosuccinea columella*）蝌蚪相比永久池塘无效应经历显著更高死亡和更低变态成功，然而未感染螺存在对两种池塘无尾类生长和发育无影响（Kiesecker and Skelly 2001）。更高感染率及随后无尾类宿主效应归因于池塘干涸时水温增加和水体积下降（Kiesecker and Skelly 2001）。类似地旧金山湾流域 foothill yellow-legged 蛙（*Rana boylii*）Bd 暴发观察于秋季极低溪流流量和冬季缺乏峰值流量后（Adams et al. 2017）。低秋季溪流流量迫使蛙集中数量于干涸池塘而冬季缺乏峰值流量允许可分布感染的美洲牛蛙[*Lithobates catesbeianus*（=*Rana catesbeiana*）]扩大局域范围。此外 Bd 强度与低溪流流量负相关（Adams et al. 2017）。

=== 22.4.2　富营养化

预测气候变化下淡水生态系统富营养化增加（表 22.2）。沿岸海洋生态系统 2003 至 2020 浮游植物藻华总体增加（Dai et al. 2023），许多河口生态系统富营养化增加（Byers 2021）。1984 至 2012 全球淡水湖泊密集浮游植物藻华激增（Ho et al. 2019）。海洋、沿岸水域和湖泊均经历溶解氧下降至少部分与气候变化相关（Jane et al. 2021）。暴露缺氧即使仅暂时可抑制鱼和甲壳动物免疫功能（Bowden 2008; Uribe et al. 2011; Abdel-Tawwab et al. 2019; Shields 2019; Byers 2021）。营养输入和富营养化对寄生虫效应已多次综述总结（Marcogliese 2004, 2005; Johnson and Carpenter 2008; McKenzie and Townsend 2007; Blanar et al. 2009; Johnson et al. 2010a; Budria 2017; Byers 2021）。确实该主题也在气候变化直接背景下专门综述（Marcogliese 2001, 2016; Byers 2021）。已出现关于富营养化相关淡水鱼寄生虫一些常见模式和趋势（综述见 Marcogliese 2001）。相比寡营养系统，富营养系统以鲤科鱼和鸟寄生虫为特征，这些更广适、异源、具直接或短生活史伴寡毛类和浮游动物中间宿主并倾向复殖吸虫和绦虫。相反寡营养系统倾向鲑科鱼寄生虫、专性、自源、具复杂生活史伴底栖中间宿主并倾向线虫和棘头虫。因此随富营养化进展可预期从后者组向前者组转变（Marcogliese 2001）。

元分析进一步启示富营养化如何影响水生生态系统寄生虫。Lafferty（1997）发现总体富营养化对寄生虫有正效应。Blanar 等（2009）总体模式一般分析得出相同结论。然而当考虑效应量，Blanar 等（2009）揭示富营养化对吸虫种群及复杂生活史寄生虫有负效应。另一考虑效应量和寄生虫种群参数自然变异元分析产生略有不同结果（Vidal-Martínez et al. 2010）。该分析中富营养化对寄生虫及其群落正效应。此外大多数寄生虫类群观察到正效应（Vidal-Martínez et al. 2010）。

然而没有分析考虑富营养化水平。总体效应已显示随富营养化强度变化，或可解释上述分析某些对比结果（图 22.4）。营养输入倾向促进寄生虫种群和多样性，很可能因初级生产增加促进作为中间宿主的自由生活无脊椎动物种群（Marcogliese 2001）。随富营养化增加水质下降且底层水变缺氧。不仅湖泊和海洋发生缺氧而且河流生态系统缺氧增加（Zhi et al. 2023）。因此生态系统将见自由生活动物种群和物种丰富度下降伴随依赖这些宿主传播寄生虫减少（Marcogliese 2001）。波罗的海小体型鱼寄生虫很好说明此现象。随富营养化增加和底层水缺氧，鱼寄生虫群落经历从具涉及底栖中间宿主的长期复杂生活史异源寄生虫向低多样性由利用浮游动物中间宿主较短生活史自源寄生虫主导转变（Zander 1998; Zander and Reimer 2002）。波罗的海跨不同富营养化程度广泛空间尺度长期研究也说明为何复殖吸虫至少初期对富营养化正响应。随生产力上升螺中间宿主繁盛且丰富底栖猎物局域系统吸引鸟来此觅食，提供异源吸虫完成生活史所需所有组分。因此吸虫受青睐但一旦富营养化进展到底层水缺氧水平，螺宿主和其他底栖生物不再存活、更少鸟光顾区域且自由生活和寄生虫多样性均下降（Zander and Reimer 2002）。中太平洋岛链大尺度研究发现生产力与五种鱼营养传播寄生虫总体丰度相关但非直接生活史寄生虫（Wood et al. 2015）。寄生虫类群中吸虫和绦虫与生产力正关联但非其他蠕虫。作者归因于浮游动物和软体动物中间宿主增加（Wood et al. 2015）。此外寄生虫与生产力关联适用于专性者但非广适者。作者再次归因于各自宿主可用性对专性寄生虫更受限（Wood et al. 2015）。

#fig("22.4", "figures/fig22_4.svg", [富营养化相关事件链及随后对自由生活生物和寄生虫效应概念模型。达到阈值后发生深刻变化影响寄生虫物种组成。变化将以不同方式影响单个寄生物种依其对各非生物参数敏感性、传播方式及其中间和终宿主。虽然寄生虫物种丰富度随过度富营养化下降某些寄生物种将增殖。HABs 有害藻华。])

富营养化可促成水生生态系统更高疾病水平特别具直接或简单生活史广适寄生虫（McKenzie and Townsend 2007; Johnson et al. 2010a）。吸虫 *R. ondatrae* 导致无尾类中间宿主畸形。营养输入增加导致软体动物第一中间宿主 *Planorbella* spp. 数量更大（Johnson and Chase 2004）。中宇宙实验证明螺因高藻生产力增殖（Johnson et al. 2007）。两栖宿主畸形增加部分因感染螺宿主更高密度也因在更高营养水平经历更大生长和状况螺中寄生虫尾蚴生产增强（Johnson et al. 2007）。确实对 *R. ondatrae* 和 *Echinostoma* spp. 在螺（*Planorbella trivolvis*）和蛙（*P. regilla*）中间宿主野外研究提示富营养化效应可在其研究系统主导温度效应（Paull and Johnson 2018）。加拿大安大略南部一系列溪流 pumpkinseed（*Lepomis gibbosus*）吸虫 *Posthodiplostomum* spp. 囊蚴丰度增加与富营养化程度一致（Chapman et al. 2015）。作者归因于富营养化对螺第一中间宿主正影响。其他已知随富营养化增殖寄生虫包括经寡毛类传播者含线虫 *Eustrongylides* spp.（水禽已知病原体）和各种粘体动物（可对鱼致病）（Marcogliese 2001, 2005, 2016; Alexander and Bartholomew 2020）。富营养化促进粘体动物 *Tetracapsuloides bryosalmonae*（鲑科鱼增生性肾病病原）暴发（Okamura et al. 2011）。它由苔藓虫替代宿主传播，后者种群随富营养化增加（另见第 3 章）。然而营养水平也促进寄生虫生长和发育（Okamura et al. 2011; Okamura 2016）。加拿大魁北克蒙特利尔市下游 1999 至 2004 圣劳伦斯河 spottail shiners（*Notropis hudsonius*）平均粘体动物感染率和群落内组合物种丰富度更高（Marcogliese and Cone 2001; Marcogliese et al. 2009）。该效应归因于城市市政污水处理厂营养输入增强导致下游寡毛类替代宿主更高丰度（Marcogliese et al. 2009）。加拿大魁北克西南 Richelieu 河 spottail shiners 和 Bras d'Henri 流域 common shiners（*Luxilus cornutus*）寄生虫物种丰富度也与富营养化相关（Marcogliese and Cone 2021）。海洋例子，常见 gorgonian sea fan *Gorgonia ventalina* 由广适真菌 *Aspergillus sydowii* 引起曲霉病在营养富集实验中更严重（Bruno et al. 2003）。

富营养化另一后果是藻类和蓝细菌导致有害藻华（HABs）（图 22.3 和 22.4）可对海洋淡水生态系统深远影响（Patz et al. 1996; Johnson et al. 2010a）。自约 1800 北温带和亚北极湖泊蓝细菌生物量增加，效应与营养浓度增加相关（Taranu et al. 2015）。沿岸浮游植物藻华全球增加许多与 HABs 相关，与 2003 至 2020 海表温度关联（Dai et al. 2023）。暴露 HABs 及其相关蓝藻毒素已知负面影响无脊椎动物和鱼免疫功能但其他研究增强宿主抗性（见 Budria 2017）。此外暴露 HABs 可能对寄生虫有害包括菲律宾蛤仔 *Ruditapes philippinarum* 病原 *Perkinsus olseni*（见 Budria 2017 参考文献）。豹蛙（*Lithobates pipiens*）暴露低剂量蓝藻毒素微囊藻毒素-LR（MC-LR）导致 *Echinostoma* sp. 囊蚴更高感染水平（Milotic et al. 2018）。然而三种吸虫暴露相对低浓度 MC-LR 不降低尾蚴存活（Milotic et al. 2019）。实际上一种吸虫未鉴定 strigeid 尾蚴存活增加（Milotic et al. 2019）。另一研究未鉴定 echinostome 尾蚴暴露广泛 MC-LR 浓度以剂量依赖方式增加死亡率但低浓度不影响感染性（Buss et al. 2019）。奇怪的是绿蛙（*Lithobates clamitans*）蝌蚪暴露最低 MC-LR 浓度增加感染易感性而略高浓度不（Buss et al. 2019）。因此作者结论高 MC-LR 水平应限制寄生虫传播而较低水平感染由对蝌蚪而非寄生虫非线性效应决定。瑞士湖泊浮游水蚤（*Daphnia* sp.）蓝细菌密度与鱼孢菌肠寄生虫 *Caullerya mesnili* 暴发相关（Tellenbach et al. 2016）。此外实验证明 *Daphnia* sp. 暴露蓝细菌增加对寄生虫易感性（Tellenbach et al. 2016）。然而总体我们对 HABs 对宿主—寄生虫相互作用效应信息很少。此外鉴于 HABs 对生态系统广泛生态效应可预期对寄生虫及其宿主众多间接效应但此方面知之甚少。

=== 22.4.3　酸化

淡水和海洋水域均预期经历或已正经历气候变化导致酸化。淡水增加降水和径流将导致缓冲差源头溪流和湖泊酸化（Marcogliese 2001; Schindler 2001）。海洋中化石燃料燃烧产生 CO#sub[2] 吸收增加将导致 pH 下降（综述见 Byers 2020, 2021）。众多生物对 pH 扰动敏感包括某些鱼和无脊椎动物（综述见 Marcogliese 2001; Byers 2021）。虽然 pH 对鱼免疫响应效应研究提供矛盾结果（Bowden 2008; Uribe et al. 2011），酸化已知导致水生物无脊椎和脊椎动物氧化应激，能量昂贵生理条件可能与免疫功能权衡（Baag and Mandal 2022; Thomas et al. 2022; Messina et al. 2023; Okon et al. 2023）。此外一些软体动物和甲壳动物暴露酸化时更易疾病包括牡蛎严重病原 *Perkinsus marinus*（Shields 2019; Okon et al. 2023）。然而探索酸化对其他寄生虫和宿主—寄生虫关系效应工作相对少（见 Marcogliese 2001, 2005; Byers 2020, 2021），尽管寄生虫自由生活阶段已知耐受广泛 pH（Pietrock and Marcogliese 2003）。

寄生虫物种丰富度在若干暴露低 pH 淡水系统降低包括芬兰酸化水库鲈（*Perca fluviatilis*）（Halmetoja et al. 2000）和加拿大东部新斯科舍河流美洲鳗鲡（*Anguilla rostrata*）（Cone et al. 1993; Marcogliese and Cone 1996, 1997）。这两个生态系统寄生虫物种下降主要因吸虫丧失，源于酸敏感软体动物中间宿主下降（Marcogliese 2005）。因此任何气候变化导致酸化预期特别影响吸虫区系。暴露酸化条件也显著增加感染棘头虫幼虫（*Pomphorhynchus laevis*）端足类中间宿主（*Gammarus pulex*）死亡率相比未感染端足类（McCahon and Poulton 1991）。

海洋中最敏感物种是经历壳和外结构钙化者如珊瑚和软体动物（Byers 2021）。迄今海洋酸化大多数工作为实验性结果随寄生虫及其宿主变化。一项研究 pH 对从潮间带角螺 *Cerithideopsis*（=*Cerithidea*）*californica*（第一中间宿主）释放两种吸虫尾蚴寿命无影响（Koprivnikar et al. 2010）。然而另一研究四种吸虫从新西兰泥螺 *Zeacumantus subcarinatus* 或 littorinid *Austrolittorina cincta*（第一中间宿主）释放，所有四种随 pH 下降经历活动期减少（MacLeod and Poulin 2015a）。其中一种 *Maritrema novaezealandense*，第二中间宿主潮间带端足类 *Paracalliope novizealandiae* 易感性在最低测试 pH 增加（Harland et al. 2015）。因此对该寄生虫寄生虫传播在 pH 7.4 最高尽管该酸化水平尾蚴寿命减少（Harland et al. 2015）。另两种 *Philophthalmus* sp. 和 *Parorchis* sp. 使用 *Z. subcarinatus* 和 *A. cincta* 作为第一中间宿主并作为囊蚴包囊于外部环境硬基质。*Philophthalmus* sp. 尾蚴生产在最低测试 pH 最高而囊蚴存活最低（Guilloteau et al. 2016）。相反 *Parorchis* sp. 存活不受 pH 影响（Guilloteau et al. 2016）。又另一研究从海洋螺 *Littorina scutulata*（第一中间宿主）释放 *Himasthla* sp. 尾蚴绝对寿命与 pCO#sub[2]（与酸化相关）非线性变化（Franzova et al. 2019）。另一实验 *Himasthla elongata* 向第二中间宿主鸟蛤 *Cerastoderma edule* 尾蚴传播在较低 pH 更成功（Magalhães et al. 2018）。从潮间带螺 *Echinolittorina peruviana*（第一中间宿主）释放 echinostome 吸虫尾蚴不受 pCO#sub[2] 影响而 philophthalmid 在升高浓度最高（Leiva et al. 2019）。显然尾蚴释放和寿命模式在吸虫随酸化极大变化阻止任何概括。与温度非线性对比相互作用进一步复杂化。Franzova 等（2019）不同温度导致 pCO#sub[2] 响应进一步变化，而 Leiva 等（2019）pCO#sub[2] 增加 philopthalmid 出现但非 echinostome 在所测最高温度。

寄生虫对不同 pH 也有不同宿主效应。虽然 pH 负面影响 *Z. subcarinatus* 壳生长、长度和拉伸强度，感染三种不同吸虫任一在降低 pH 进一步减少壳生长拉伸强度（MacLeod and Poulin 2015b）。虽然酸化水降低 *Z. subcarinatus* 氧消耗率和组织葡萄糖含量，感染三种吸虫各自在不同酸度水平不同影响螺代谢（MacLeod and Poulin 2016）。因此通过影响宿主代谢寄生虫可能随酸化进一步影响宿主存活和适合度。

=== 22.4.4　盐度

海平面正增加并将随气候变化继续增加（Arias et al. 2021）。海平面上升将伴随咸水入侵沿岸淡水（图 22.3）导致这些区域盐度变化特别水位和流速已下降处（Marcogliese 2001）。随后对寄生虫效应已在 Marcogliese（2001, 2016）讨论。相反降水及随后径流和水流增加处，河口和其他沿岸环境盐度可能预期下降随后影响寄生和疾病（Byers 2020, 2021）。盐度已知影响在变盐度区域间迁徙或栖于不同盐度区域鱼寄生虫区系包括比目鱼和鲑科鱼（MacKenzie et al. 1995; El-Darsh and Whitfield 1999; Marcogliese and Jacobson 2015）。盐水风暴潮涌入低盐区域也可杀死狭盐性（即低盐度变化耐受）中间宿主和寄生虫自由生活阶段（Overstreet 1997, 2007）。然而盐度对寄生虫及其自由生活阶段效应取决于所讨论物种淡水或海洋栖息地（Pietrock and Marcogliese 2003）。此外盐度不同影响寄生虫每个阶段及其宿主（Overstreet 1993）。各种宿主包括无脊椎和脊椎动物元分析提示实验研究暴露盐度作为胁迫导致病原体强度增加（Vicente-Santos et al. 2023）。淡水溯河鱼暴露升高盐度导致先天和适应免疫响应众多组分改变（Bowden 2008; Uribe et al. 2011）。

盐度对寄生虫效应研究最好通过检查来自不同生态系统广盐性宿主完成。全球三刺鱼（*Gasterosteus aculeatus*）从淡水半咸水海洋栖息地寄生虫分析揭示三个独立地理区域（欧亚、北美东部、北美西部）各区域内相似盐度区域寄生虫群落相似性更大（Poulin et al. 2011）。波罗的海众多无脊椎动物和鱼宿主中盐度从西向东下降，海洋和半咸水寄生虫出现整个区域（Zander and Reimer 2002）。淡水寄生虫因有限盐水条件耐受主要限于波罗的海东部（Zander and Reimer 2002）。甚至低盐度水平似乎限制淡水鱼寄生虫区系。比较 bream（*Abramis brama*）和 roach（*Rutilus rutilus*）寄生虫在淡水湖和德国 Kiel 运河间盐度从 2.5 到 15 ppt 变化（Rückert et al. 2007）。运河中两宿主寄生虫物种丰富度更低。淡水寄生虫似乎有限盐度耐受甚至在低盐度负面影响（Rückert et al. 2007）。Byers（2021）提出许多海洋外寄生虫对低盐度敏感而内寄生虫可能缓冲盐度变化。然而其他观察寄生虫物种丰富度包括内寄生虫在较低盐水更高（Blanar et al. 2011）。芬兰 Bothnian 湾波罗的海低盐区域（0.5—3.5 ppt）居住主要淡水鱼但包括一些海洋鱼。这里海洋寄生虫发现于海洋和淡水鱼而淡水寄生虫也出现海洋鱼（Valtonen et al. 2001）。然而发现 63 种寄生虫中仅 8 种海洋起源。寄生虫出现似乎由存在无脊椎动物物种决定。海洋软体动物缺席且海洋桡足类有限解释海洋吸虫缺席和贫乏海洋绦虫区系。然而淡水和半咸水桡足类丰富因而淡水绦虫常见（Valtonen et al. 2001）。

特定宿主研究也产生有趣模式。检查加拿大新不伦瑞克两条河口上游低盐地点和下游高盐地点广盐 mummichog（*Fundulus heteroclitus*）寄生虫（Blanar et al. 2011）。每河上游和下游地点寄生虫群落结构明显差异。值得注意的是盐度对寄生虫群落结构影响强于富营养化和其他污染物（Blanar et al. 2011）。

许多重要疾病受盐度影响。沿岸水域降雨和径流减少将导致盐度增加于许多沿岸区域。例如美国东部 Chesapeake 湾盐度随时间增加尽管预测因降水增加变化（Shields 2019）。盐度增加预期导致寄生甲藻 *Haematodinium perezi* 在蟹感染增加。虽然蓝蟹（*Callinectes sapidus*）可耐受低盐度，寄生虫 dinospores 活力在较低盐度下降（Shields 2019; Byers 2021）。牡蛎病原 *Perkinsus marinus* 在低盐条件也表现差（Burge et al. 2014; Shields 2019; Okon et al. 2023）。确实墨西哥湾温度总适合 *P. marinus* 处感染受周期性气候条件决定低盐度限制（Burge et al. 2014）。海虱（*L. salmonis*）浮游幼虫阶段易感盐度变化。幼虫发育低于 30 ppt 不一致（Brooks 2005）。孵化 and 幼虫活动高于 25 ppt 增加而鱼上成虫阶段更耐受低盐度（Fast and Dalvin 2020）。英国强干旱期间苏格兰养殖鲑（*Salmo salar*）海虱流行增加与河流排放减少及随后沿岸盐度增加相关（Morley and Lewis 2014a）。高盐条件也可增加牡蛎疾病易感性（Okon et al. 2023）。淡水中中宇宙实验盐度从 0.5 ppt 增至 3.5—4.5 ppt 降低壶菌传播并降低绿金钟蛙 *Litoria aurea* 死亡率（Clulow et al. 2018）。

盐度已知影响海洋寄生虫各种生活史阶段。寄生虫自由生活阶段存活和感染性暴露淡水后通常降低（Pietrock and Marcogliese 2003）。例如海豹线虫[*Phocanema*（=*Pseudoterranova*）*decipiens*]卵在淡水、半咸水和海水孵化但孵化幼虫存活淡水远低于其他处理（Measures 1996）。潮间带寄生虫尾蚴如 *Maritrema subdolum* 已知耐受广泛盐度（Mouritsen 2002）但并非总如此。吸虫 *Philophthalmus* sp. 传播受相对小盐度下降强烈影响（Lei and Poulin 2011）。*Philophthalmus* 尾蚴从潮间带新西兰泥螺释放并作为囊蚴包囊于硬外部基质。传播通过滨鸟偶然摄入完成。在较低盐度 25 和 30 ppt，螺尾蚴输出减少、包囊时间延长、包囊成功降低且囊蚴存活低于 35 ppt（Lei and Poulin 2011）。*M. novaezealandense* 从第一中间螺宿主（*Z. subcarinatus*）向第二中间端足类宿主（*P. novizealandiae*）传播也受盐度影响（Studer and Poulin 2012）。然而囊蚴发育在较低盐度更快（Studer and Poulin 2012）。低盐度减少尾蚴输出和存活但不影响尾蚴感染性或端足类易感性。低盐度也减少从第一中间宿主 periwinkles（Littorinidae）释放 *H. elongata* 尾蚴活动（Bonmarito et al. 2020）。第二中间宿主蓝贻贝（*Mytilus edulis* 广义）感染性也在低盐度降低及贻贝感染易感性（Bonmarito et al. 2020）。因此气候变化导致沿岸区域任何盐度下降很可能减少该寄生虫传播。然而奇怪的是 Koprivnikar 和 Poulin（2009）获得对比结果相等或更高尾蚴……
释放于 30 ppt 相比 35 ppt 尽管泥螺（*Z. subcarinatus*）来自与 Lei 和 Poulin（2011）相同区域。

淡水寄生虫及其宿主可能特别易感盐度变化。总体淡水寄生虫自由生活阶段可存活盐度轻微增加但吸虫尾蚴感染性短时间后受阻碍（Pietrock and Marcogliese 2003）。包于卵或角质层自由生活阶段存活通常延长但保护不完全（Pietrock and Marcogliese 2003）。然而宿主敏感性可能变化。例如幼虫无尾类盐度易感性不同。林蛙[*Lithobates*（=*Rana*）*sylvaticus*]和 spring peepers（*Pseudacris crucifer*）比美洲蟾蜍（*Anaxyrus americanus*）更易感氯化钠（NaCl）。这些物种蝌蚪实验预暴露盐度 1 ppt 随后单独或联合暴露棘口吸虫尾蚴导致混合结果（Buss and Hua 2023）。寄生虫暴露后预暴露 NaCl 林蛙和 spring peepers 棘口吸虫强度高于美洲蟾蜍而在对照环境未观察差异。这提示盐水环境负面影响林蛙和 spring peepers 对这些吸虫抗性但不影响美洲蟾蜍（Buss and Hua 2023）。类似地林蛙暴露低至 0.6 ppt 盐度导致 *R. ondatrae* 更高感染强度但北豹蛙暴露 *Echinostoma* sp. 不（Milotic et al. 2017）。可能解释是暴露盐水条件林蛙显示活动减少为抗尾蚴行为（Milotic et al. 2017）。人类吸虫寄生虫 *S. mansoni* 在其螺中间宿主（*Biomphalaria alexandrina*）感染率随暴露盐度增加 0.38 和 5.7 ppt 间下降而尾蚴存活在 3.8 ppt 峰值（Yu et al. 2022）。奇怪的是淡水幼虫棘头虫 *Polymorphus minutus* 在其端足类中间宿主（*Gammarus roeselii*）感染增加端足类对盐度变化耐受（Piscart et al. 2007）。此类生理变化可允许淡水无脊椎动物存活咸水入侵。

高盐条件可能有害影响寄生虫。例如吸虫缺席于美国新墨西哥特有受威胁鱼 White Sands pupfish（*Cyprinodon tularosa*）高盐地点很可能因中间宿主 springsnails（*Juturnia tularosae*）缺席（Rogowski and Stockwell 2006）。比起其他地区这些宿主其他寄生虫学调查，Iberian 半岛高盐沿岸潟湖 black-striped pipefish（*Syngnathus abaster*）和大理石虾虎鱼（*Pomatoschistus marmoratus*）吸虫和绦虫物种更少（Almeida et al. 2023）。南非严重干旱导致高盐条件几乎消灭一入侵鱼病原体。南非 Phongolo 河洪泛平原莫桑比克罗非鱼（*Oreochromis mossambicus*）感染寄生桡足类（*Lernaea cyprinacea*）平均强度每鱼 22。干旱期间这些鱼未发现一个寄生虫（Welicky et al. 2017）。

=== 22.4.5　污染物

气候变化可能对生物污染物可用性和代谢重要影响（表 22.5）。温度增加增强污染物毒性及其吸收速率（Schiedek et al. 2007; Noyes et al. 2009; Hooper et al. 2013）。此外盐度和 pH 影响某些污染物如金属生物利用度和毒性（Pietrock and Marcogliese 2003; Schiedek et al. 2007; Noyes et al. 2009; Hooper et al. 2013）。然而气候变化也可通过减少暴露缓和污染物效应（Landis et al. 2014）。气候变化相关胁迫可降低对污染物耐受及生物从毒物暴露恢复能力（Moe et al. 2013）。此外暴露污染物可能对处于温度、盐度、pH 和其他自然胁迫生理耐受范围极限生物构成额外风险（Noyes et al. 2009; Hooper et al. 2013）。此外气候变化相关其他变化可能影响污染物（图 22.3）。例如低 pH 导致金属对生物溶解度毒性和生物利用度增加（Overstreet and Howse 1977; Sures et al. 2023）。极端天气事件如风暴频率增加也可释放沉积物高浓度污染物导致无脊椎动物和鱼急性暴露（Overstreet 2007）。

#include "../tables/tab22_5.typ"

污染物已知影响寄生虫和宿主—寄生虫相互作用（另见第 20 章）。过去三十年众多综述和综合处理污染、污染物和寄生虫包括一些元分析（如 Khan and Thulin 1991; Poulin 1992; Overstreet 1993; MacKenzie et al. 1995; Lafferty 1997; MacKenzie 1999; Williams and MacKenzie 2003; Sures 2004, 2008; Marcogliese 2005, 2023; Blanar et al. 2009; Vidal-Martínez et al. 2010; Sures et al. 2017, 2023; Gilbert and Avenant-Oldewage 2021; Sures and Nachev 2022）。总之污染物对寄生虫效应常负面并可直接如对外寄生虫和自由生活阶段或间接作用于内寄生虫中间和终宿主（Lafferty 1997; Sures et al. 2017; Sures and Nachev 2022）。总体寄生虫多样性倾向在污染生态系统下降（MacKenzie 1999; Marcogliese 2004）。然而一些寄生虫可因宿主免疫响应受损增加感染率或丰度（MacKenzie et al. 1995; MacKenzie 1999; Marcogliese 2005）。这些寄生虫倾向具直接生活史包括原生生物和单殖虫。例如墨西哥超过 4000 水体两栖动物壶菌 Bd 感染率与城市工业废物差水质正相关很可能因污染物对宿主免疫损害效应（Jacinto-Maldonado et al. 2023）。

就直接暴露而言，污染物倾向降低寄生虫自由生活感染阶段寿命和感染性取决于浓度和暴露时间（Pietrock and Marcogliese 2003）。对自由生活阶段感染性效应通常比影响存活更早显现（Pietrock and Marcogliese 2003）。对吸虫污染物已证明影响毛蚴发育孵化、尾蚴存活感染性及囊蚴感染性（Morley et al. 2003）。污染物也已知损害无脊椎和脊椎动物宿主免疫响应（Fournier et al. 2005; Mydlarz et al. 2006; Martin et al. 2010; Rehberger et al. 2017）。对壶菌暴露不同农药不同程度影响游动孢子生产和孢子囊生长（Hanlon and Parris 2012）。施用农业抗真菌农药三唑浓度比抑制 Bd 生长所需低 10 倍预防 Alpine newts *Ichthyosaura alpestris* 壶菌感染（Barbi et al. 2023）。三唑在蝾螈皮肤生物积累十倍有效预防感染（Barbi et al. 2023）。无脊椎动物和鱼等动物暴露污染物时感染后存活常降低尽管某些情况感染可能实际增加宿主耐受（Morley et al. 2003; Marcogliese and Pietrock 2011）。

然而虽然污染物浓度及其毒性预期随气候变化增加，尚不知这些变化幅度在此时是否足以影响寄生虫和宿主—寄生虫相互作用。寄生虫群落不一定受低至中度污染影响实际上可能仅当污染物浓度高时显示变化（Marcogliese et al. 2006）。

=== 22.4.6　多重胁迫联合效应

理解多重胁迫对生物效应和相互作用显然重要（Sih et al. 2004; Holmstrup et al. 2010）。多重胁迫联合效应可相加、协同、拮抗或反转，后者净联合效应方向与各自单独效应之和相反（Jackson et al. 2016）。然而胁迫间相互作用可复杂使对寄生和疾病效应预测充满不确定性（Cable et al. 2017）。对气候变化重要的是淡水研究元分析揭示温度增加结合营养化导致相加净效应但温度增加和第二胁迫总体平均净联合效应为拮抗。确实淡水系统中自由生活生物间效应最常见相互作用为拮抗（Jackson et al. 2016）。相反沿岸和海洋生态系统中配对胁迫效应可变拮抗和协同而三胁迫组合主要协同（Crain et al. 2008）。另一海洋生态系统元分析具体考虑酸化和温度增加时协同效应更常见（Harvey et al. 2013）。

若干综合研究检查寄生虫和其他胁迫对宿主生物联合效应（Sures 2008; Marcogliese and Pietrock 2011; Sures et al. 2017; Grabner and Sures 2019; Grabner et al. 2023）。寄生虫感染不仅可修改宿主生长和发育还可改变其对其他胁迫生化响应包括环境监测生物标志物（Sures 2008; Marcogliese and Pietrock 2011; Sures et al. 2017; Grabner and Sures 2019; Grabner et al. 2023）。再次组合可对宿主健康和存活有相加、协同、拮抗或中性效应（Pietrock and Marcogliese 2003; Sures 2008; Marcogliese and Pietrock 2011; Cable et al. 2017; Sures et al. 2017, 2023; Sures and Nachev 2022; Grabner et al. 2023）。总体寄生和另一非生物胁迫联合效应被认为相加或协同（Marcogliese and Pietrock 2011; Sures and Nachev 2022）。许多这些非生物胁迫与气候变化相关包括温度、酸化、盐度、氧含量降低、HABs、干旱、UV-B 辐射和各种污染物（Marcogliese and Pietrock 2011）。一些近期研究证明寄生虫与气候变化相关胁迫间各种非致死相互作用。虽然 pH 下降减少新西兰泥螺 *Z. subcarinatus* 壳生长、壳长和拉伸强度，感染三种独立吸虫各自不同修改这些壳完整性度量（MacLeod and Poulin 2015b）。鸟蛤感染吸虫 *Himasthla elongata* 相比未寄生鸟蛤在实验纳入所有温度、盐度和 pH 水平几乎改变所有测试氧化应激生物标志物（Magalhães et al. 2018）。吸虫感染与低盐度组合降低第二中间宿主蓝贻贝 *M. edulis* 广义状况（Bommarito et al. 2022）。最后例子，干旱胁迫螺中间宿主（*Biomphalaria alexandrina*）感染吸虫 *Schistosoma mansoni* 未表现显著产卵前期繁殖期称繁殖力补偿不同于无胁迫环境螺（Gleichsner et al. 2016）。

较少研究检查多重非生物胁迫对寄生虫联合效应。早期结果显示可变响应无一致模式（Pietrock and Marcogliese 2003）。然而近年若干研究证明较高温度和海洋酸化组合影响甲壳动物和软体动物免疫响应并也增加寄生虫传播（Baag and Mandal 2022）。大多数检查气候变化相关胁迫对寄生虫和宿主—寄生虫相互作用联合效应研究为海洋吸虫涉及温度、盐度和/或酸化（表 22.6）。温度和盐度双向相互作用增加 *Acanthoparyphium spinulosum* 尾蚴死亡率并降低尾蚴活动但不影响 *Euhaplorchis californiensis*（Koprivnikar et al. 2010）。类似地温度和 pH 双向相互作用增加前者吸虫物种尾蚴死亡率并降低活动但非后者（Koprivnikar et al. 2010）。盐度—温度相互作用不影响新西兰泥螺 *Z. subcarinatus* 的 *M. novaezealandense* 尾蚴输出但对同一宿主 *Philophthalmus* sp. 不一致（Koprivnikar and Poulin 2009）。温度 and pCO#sub[2] 交互效应不影响活动游泳期但确实减少从 *Littorina scutulata* 逸出 *Himasthla* sp. 尾蚴寿命（Franzova et al. 2019）。或许最有趣结果见于 Mouritsen（2002），发现盐度和温度交互效应对从 *Peringia ulvae* 逸出 *Maritrema subdolum* 尾蚴数量但非寿命。尾蚴逸出正依赖温度。较低尾蚴数量随盐度增加在 15 °C 而较高数量释放随盐度增加在 20 °C 和 25 °C（Mouritsen 2002）。显然温度、盐度和 pH 等胁迫间交互效应在宿主和寄生虫物种间不可预测变化。

#include "../tables/tab22_6.typ"

寄生虫—污染物相互作用最后方面值得提及。已充分建立各种肠寄生虫特别棘头虫和绦虫可生物积累不同污染物（细节见第 20 章）最著名重金属浓度远高于宿主（Sures 2004, 2008; Sures et al. 2017）。迄今该能力已证明超过 50 种蠕虫（Sures et al. 2017）。此外它们似乎可通过转移污染物远离宿主提供宿主一些保护（Sures 2008; Sures et al. 2017）。可想象随气候变化污染物生物利用度增加这些寄生虫将吸收更高水平污染物。然而我们不知污染物可能变得更具生物利用度程度，此时气候变化是否影响寄生虫生物积累能力仅为推测。

== 22.5　生态相互作用和生态系统

寄生虫在生态系统中重要性无疑（Hatcher et al. 2012）。除对鱼健康和死亡总体效应因而能调节宿主种群外，它们也影响其他宿主性状如行为和与其他物种相互作用（Marcogliese 2004; Buck 2019；见第 7 章）。此外它们构成若干生态系统生物量相当比例（Kuris et al. 2008; Lagrue and Poulin 2016; Preston et al. 2021）并影响食物网结构（Lafferty et al. 2008）。除两物种间直接相互作用外生物可通过间接效应影响其他物种。这些效应可通过相互作用物种链在食物网传播。它们可为密度介导间接效应（DMIEs）通过食物网内种间相互作用链依赖引发者生物密度（Werner and Peacor 2003）。或者一个生物可通过调节第二物种表型（如行为）影响另一个称性状介导间接效应（TMIE）随后通过进一步相互作用在食物网传播（Werner and Peacor 2003）。DMIEs 和 TMIEs 均可发生于宿主—寄生虫相互作用通过寄生虫对宿主消耗效应或非消耗效应（Buck and Ripple 2017）。例如寄生虫常见 TMIE 为增加宿主被捕食脆弱性宿主操纵（Buck and Ripple 2017）。当然寄生虫、宿主和其他物种间这些生态相互作用很可能受温度及气候变化相关其他非生物变化影响。然而程度和方向此时仍纯推测。

然而少数研究检查寄生虫对腹足类摄食随温度效应。例如虽然感染 periwinkles 相比未感染在 18 °C 消耗更少但 21 °C 未观察差异。结果提示寄生可抵消气候变化对 periwinkle 摄食（TMIE）任何负面冲击（Larsen and Mouritsen 2009）。更复杂实验涉及腹足类 *Planorbella trivolvis* 和各种吸虫（Resetarits et al. 2023）。感染螺遭受更大死亡率减少消费但在 18 °C 比未感染螺吃得更多净对资源消费正效应。因此寄生虫对资源消费有负致死效应（DMIE）和正非致死效应（TMIE）（Resetarits et al. 2023）。然而这些效应随温度变化。在 24 °C 致死和非致死对摄入率效应相等。在 30 °C 寄生虫诱导宿主死亡率高但寄生虫对螺消费非致死效应再次超过致死效应净寄生正效应类似 18 °C 结果（Resetarits et al. 2023）。这些结果证明寄生致死和非致死效应可能不与温度协变。

寄生虫在食物网重要功能角色是捕食者消费自由生活阶段（Johnson et al. 2010b; Thieltges et al. 2013），其中尾蚴研究最充分（Koprivnikar et al. 2023）。极其广泛淡水海洋捕食者包括鱼、昆虫、甲壳动物、软体动物、寡毛类、轮虫和苔藓虫取食吸虫尾蚴（Koprivnikar et al. 2023）。温度增加将影响所有动物代谢和生命率。这些效应应扩展到行为过程包括摄食率。因此对寄生虫自由生活阶段捕食应随温度增加直到最大。可想象更暖条件此类消费增加可降低对下一宿主感染性。Goedknegt 等（2015）用吸虫 *Renicola parvicaudatus* 三个潜在尾蚴捕食者实验检查该问题。他们发现东部牡蛎 *Magallana gigas* 和藤壶 *Austrominius modestus* 捕食减少从第一中间宿主 periwinkle 释放随后能感染第二中间宿主贻贝（*Mytilus edulis*）尾蚴数量。此外捕食者以温度依赖方式减少贻贝感染（Goedknegt et al. 2016）。作者提出变暖气候尾蚴生产和感染性增加可能被捕食增加抵消（Goedknegt et al. 2016）。

1960 年代 Robert Paine 提出关键种概念，当时指生态系统关键捕食者其摄食活动限制竞争主导猎物物种扩散如食草者和滤食者（Paine 1966, 1969）。该概念由 Minchella 和 Scott（1991）应用于寄生虫学，他们定义关键寄生虫为通过负面影响丰度限制竞争主导物种者。一些例子提供于 Minchella 和 Scott（1991）、Marcogliese（2004, 2008）和 Sures 等（2017）。Mouritsen 和 Poulin（2002）实际将关键寄生虫导致关键海洋无脊椎动物大规模死亡与北大西洋气候振荡联系。相关工作中 Thomas 等（1998）将生态系统工程概念应用于寄生虫。这些是阻碍宿主工程性质和能力或以改变其他自由生活物种栖息地方式修改宿主的寄生虫。

端足类 *Corophium volutator* 在潮间带沉积物极其丰富且是北大西洋两岸滨鸟重要猎物（Mouritsen et al. 2005）。该端足类先前种群崩溃与热浪相关对丹麦瓦登海潮间带生态系统巨大影响因端足类丢失掘穴行为和天文数字数量。因此端足类被视为生态系统工程师（综述见 Mouritsen and Poulin 2002; Poulin and Mouritsen 2006; Marcogliese 2008）。从第一中间宿主 *Peringia ulva* 释放到第二中间宿主 *C. volutator* 两种微颈吸虫尾蚴传播率温度敏感如寄生虫诱导宿主死亡。Mouritsen 等（2005）开发模型模拟温度对丹麦瓦登海微颈吸虫对其第二中间宿主影响。模拟证明温度增加 3.8 °C 将导致端足类种群崩溃将对局域大型无脊椎动物区系级联效应（Mouritsen et al. 2005; Poulin and Mouritsen 2006）。后者作者预测气候介导尾蚴生产变化可对潮间带生态系统重大影响。户外中宇宙实验中温暖温度和 *P. ulva* 高微颈吸虫水平几乎消灭 *C. volutator*。虽然升高温度单独负面影响大型动物多样性高寄生虫处理伴高温增加大型动物多样性（Larsen and Mouritsen 2014）。该实验说明寄生虫随气候变化可能起混杂但关键作用。

相关实验检查微颈吸虫 *Maritrema novaezealandense* 对不同温度情景下无脊椎动物群落结构效应（Mouritsen et al. 2018）。寄生虫使用新西兰泥螺 *Z. subcarinatus* 作为第一中间宿主和各种端足类作为第二中间宿主。当前温度 and 寄生水平下寄生虫对端足类群落影响小。此外温度单独影响小。寄生虫存在时温度从 17 °C 增至 21 °C 降低表底栖端足类丰度但对内底栖物种影响小（Mouritsen et al. 2018）。通过温度从 19 °C 增至 25 °C 模拟热浪结合高寄生虫压力几乎完全消除实验围隔端足类种群而仅暴露热浪减少表底栖端足类但不内底栖者（Mouritsen et al. 2018）。Friesen 等（2021）后续中宇宙实验检查温度对甲壳动物无脊椎动物群落和两种吸虫寄生虫—宿主相互作用。一种端足类[*Indocalliope indica*（=*Paracalliope fluviatilis*）]丰度暴露升高温度和寄生虫显著下降而更高温度导致另一种端足类（*Paracorophium excavatum*）寄生虫诱导死亡（Friesen et al. 2014, 2021）。相反两种等足类宿主受影响小得多。作者提出温度上升下寄生虫可对无脊椎动物群落和生态系统大影响（Friesen et al. 2021）与上述先前研究一致。

Claar 和 Wood（2020）指出必须小心区分热浪等事件脉冲热应激效应与逐渐变暖效应因前者作用于短时间尺度生理过程。这当然与先前讨论适应效应相关（见 22.2.1 节）。脉冲热影响寄生虫、宿主及宿主—寄生虫相互作用不能从寄生虫或宿主与温度简单相关预测（Claar and Wood 2020）。就疾病影响而言进一步不确定性，寄生虫强度在热应激期间不总与毒力相关（Hector et al. 2023）。

== 22.6　案例研究

有若干宿主—寄生虫系统值得单独指出因对气候变化对这些特定寄生虫效应大量研究。虽然一些因是人类或水产资源病原体受关注，其他适合实验研究。这些研究得益于寄生虫适合实验如螺宿主吸虫或其他良好实验室模型建立。此外实验实验室和野外中宇宙方法应用大大推进领域（Marcogliese 2023）。

=== 22.6.1　*Ribeiroia ondatrae*（吸虫纲）

该吸虫因导致两栖动物畸形而成为广泛研究对象（Johnson et al. 2004）。该寄生虫已成为优秀实验室模型至少第一和第二中间宿主感染阶段。吸虫研究已反复提及与温度、干燥、富营养化和盐度效应关系（图 22.5）。然而此时综合结果合适且值得。

#fig("22.5", "figures/fig22_5.svg", [气候变化相关环境因素对 *Ribeiroia ondatrae* 生活史阶段及其两栖动物宿主影响的概念示意。])
温度对早期生活史阶段包括卵和尾蚴发育、尾蚴寿命感染性及囊蚴建立有深刻影响（Marcogliese 2016）。此外宿主—寄生虫相互作用包括感染螺繁殖力、感染蛙生长存活、存活及畸形感染率也已检查与温度关系（Paull and Johnson 2011; Paull et al. 2012；综述见 Marcogliese 2016）。总体温度效应寄生虫生活史阶段和宿主—寄生虫相互作用均变化最大效应发生在最低、中间或最高测试温度。野外工作提示更高温度促进感染寄生虫与易感蛙出现同步至少太平洋 chorus 蛙（*P. regilla*）（McDevitt-Galles et al. 2020）。

富营养化增加蛙感染因营养和藻生长增加导致螺中间宿主更高丰度（Johnson and Chase 2004; Johnson et al. 2007）。此外螺在这些条件下长得更大并释放更多尾蚴。因此富营养条件下蛙畸形率更高（Johnson and Chase 2004; Johnson et al. 2007）。重要的是富营养化效应可压倒温度效应（Paull and Johnson 2018）。寄生虫也易感低水平干燥（Paull and Johnson 2018）但暴露盐度无尾类强度增加（Milotic et al. 2017）。

=== 22.6.2　*Schistosoma* spp.（吸虫纲）

*Schistosoma* spp. 是人类严重病原体。早期工作提示血吸虫病将随气候变化扩散到温带区域但该观点受质疑（见 Lafferty 2009）。确实温度对 *Schistosoma mansoni*（人类疾病主要原因）感染率和丰度复杂影响（Mangal et al. 2008）。建模提示人类疾病增加至 30 °C 但随后在 35 °C 因螺中间宿主更高死亡率崩溃（Mangal et al. 2008）导致不稳定流行循环。分布方面近期建模努力结合寄生虫生活史阶段和螺中间宿主温度敏感性证明预测 *S. mansoni* 感染风险未来 50 年东非 24—36% 因温度增加上升（Stensgaard et al. 2016）。然而他们也预测区域 30—37% 风险总体下降（Stensgaard et al. 2016；另见 Lafferty 2009）。

寄生虫丰度已与作为第一中间宿主的螺种群大小联系（Patz et al. 2000）。疾病分布不仅受温度影响也受水体类型、降水、溪流流量和海拔影响，所有这些影响螺宿主分布和丰度（Mas-Coma et al. 2009）。导致洪水增加降水变化预期增加撒哈拉以南非洲传播（Adekiya et al. 2020）。

此外栖息地改变可影响疾病扩散（Marcogliese 2023）。例如大坝建设形成水库增加 *S. mansoni* 螺中间宿主栖息地（Steinmann et al. 2006; Mas-Coma et al. 2009）。然而实际情况比仅创建良好螺栖息地更复杂。大坝已证明阻断捕食性河虾（*Macrobrachium* spp.）迁徙后者消费和控制螺（Sokolow et al. 2017）。这值得注意因干旱增加区域包括血吸虫病可能流行区，大坝建设是缓解缺水和低水位一种可能修复技术（Marcogliese 2001; Jiménez Cisneros et al. 2014）。Stensgaard 等（2016）模拟中东非螺栖息地适宜性配套模型提示改变栖息地在中间宿主分布中起重要作用。

*Schistosoma* spp. 自由生活阶段像其他寄生虫不仅受温度影响也受 pH、盐度和污染物影响（Pietrock and Marcogliese 2003; Adekiya et al. 2020; Douchet et al. 2023）。这些因素也影响螺中间宿主和宿主—寄生虫相互作用（Adekiya et al. 2020）。如上讨论气候变化降水增加将增加径流因而污染物特别来自农业区域。这加上对寄生虫自由生活阶段潜在直接效应（Pietrock and Marcogliese 2003）。若干常用农药已证明间接增加 *Schistosoma* spp. 感染风险（Halstead et al. 2018）。某些除草剂和肥料通过促进作为螺食物的附石生物生长增加螺生物量。杀虫剂也可消灭螺捕食者（Halstead et al. 2018; Haggerty et al. 2022）。这些研究受 *Schistosoma haematobium* 传播数学模拟支持证明除草剂通过自下而上对螺中间宿主效应增加寄生虫传播但通过直接对毛蚴存活、螺繁殖和螺存活效应减少传播（Hoover et al. 2020）。类似地杀虫剂通过自上而下对螺捕食者效应增加传播但通过对毛蚴、尾蚴和螺存活及螺繁殖效应减少感染。虽然结果在农药间变化，它们显示农药因增殖 *S. haematobium* 增加人类死亡率。

=== 22.6.3　*Schistocephalus solidus*（绦虫纲）

气候变化对该绦虫传播研究大大得益于体外模型开发从裂头蚴阶段养蠕虫到成虫，该过程通常发生在鸟类（见 Barber 2013）。寄生虫感染桡足类作为第一中间宿主和三刺鱼作为第二中间宿主。这两个宿主也相对容易圈养创造详细实验研究机会。感染 *S. solidus* 的三刺鱼（图 22.6）尤其有用于检查生理、行为和生态水平宿主—寄生虫相互作用（Barber 2013）。

#fig("22.6", "figures/fig22_6.jpg", [从第二中间宿主三刺鱼（*Gasterosteus aculeatus*）体腔取出的 *Schistocephalus solidus* 裂头蚴。寄生虫具环极分布。绦虫感染对雌性三刺鱼繁殖有严重适合度后果但这些效应依宿主种群从极端到相当轻微变化。阿拉斯加种群观察远不明显效应（见 Barber 2013）。照片：David J. Marcogliese。])

Macnab 和 Barber（2012）进行一些迷人实验清楚证明更暖温度对 *S. solidus* 在三刺鱼中生长效应。来自 20 °C 饲养鱼裂头蚴几乎比 15 °C 饲养者重四倍。这尤其显著因即使裂头蚴质量轻微增加也导致蠕虫繁殖力增加因而这些质量大幅增加将导致寄生虫产卵巨量增加（Macnab and Barber 2012）。此外自然感染 *S. solidus* 三刺鱼显示对更暖水偏好，行为变化将增加寄生虫生长和繁殖力（Macnab and Barber 2012）。

冷温度饲养三刺鱼比暖温度饲养生长更快，而绦虫在暖温度生长更快（Franke et al. 2017）。更暖温度似乎有益寄生虫而鱼适合度和免疫在冷温度更强（Franke et al. 2017）。来自三个温度差异广泛不同栖息地绦虫和鱼用作鱼和寄生虫源种群用于检查鱼生长免疫功能和绦虫成熟繁殖力实验（Franke et al. 2019）。低温（13 °C）三刺鱼生长更快且免疫活动更高，寄生虫需长得多项时间达到感染性（64 天）。较高温度（18 °C 和 24 °C）寄生虫生长发育快得多 36 天达到感染性（Franke et al. 2019; Scharsack et al. 2021）。此外培养蠕虫产卵和孵化强烈增加而感染三刺鱼维持较高温度时宿主免疫和生长受损（Franke et al. 2019）。结果再次提示全球变暖将有利于该宿主—寄生虫系统中 *S. solidus* 因寄生虫生长增强和宿主免疫功能受损（Franke et al. 2019; Scharsack et al. 2021）。这些发现重要因证明外温宿主幼虫寄生虫暴露更暖温度可影响寄生虫在内温宿主繁殖和适合度（见 Morley and Lewis 2014b）。

=== 22.6.4　*Batrachochytrium dendrobatidis*（真菌）

壶菌 Bd 是两栖动物毁灭性疾病称壶菌病，导致全球种群下降、局部消失甚至灭绝（Lips et al. 2006; Skerratt et al. 2007; Lips 2016; Scheele et al. 2019；另见第 4 章）。这些丧失现被认为有记录以来疾病导致最大生物多样性丧失（Scheele et al. 2019）。因此该寄生虫受到大量关注特别与气候变化关系。这些研究结果有些争议。与许多其他病原体不同，壶菌在较冷温度表现更好且更致病。例如哥斯达黎加经历巨大下降七种蛙感染强度与年均温负相关（Whitfield et al. 2017）。哥斯达黎加因壶菌病两栖动物灭绝与海表和空气温度联系（Pounds et al. 2006）。作者提出冷山地点温度因气候变化变暖接近壶菌生长最适促进疾病流行（Pounds et al. 2006）。随后的研究反驳此观点并将疾病暴发扩散联系南美和安第斯引入（Lips et al. 2008）。

实验室研究证明较低温度降低壶菌繁殖力但增加成熟率；也增加感染性同时减慢生长（Woodhams et al. 2008）。建模拟各种种群参数，他们确定 Bd 种群可在广泛温度范围生长至 25 °C 并维持该范围低端高生长率。疾病在低温流行大概部分因两栖动物免疫受抑制因而宿主因素可促成较冷温度两栖动物下降（Woodhams et al. 2008）。

使用当时 IPCC 气候预测和发表 Bd 热耐受及温度依赖生长率数据，Rödder 等（2010）预测未来气候变化将限制寄生虫全球分布。再次使用全球气候预测证明季节性在疾病暴发中重要。暴发与春季解冻开始和法国比利牛斯全年居住两栖物种传播相关。预测气候变化更早春季解冻将增强局域两栖动物流行病（Clare et al. 2016）。更复杂建模努力涉及 13 个气候变量广泛全球壶菌分布数据库并基于 IPCC 预测发现。结果提示 Bd 暴发区域变化依不同气候条件但扩张风险在高海拔和高纬度高风险特别温带北美（Xie et al. 2016）。

又另一模型利用 Bd 和两栖宿主热耐受绘制区域温度和冠层覆盖全球感染模式（REF）。热耐受实验确定哥斯达黎加来自若干分类科常见蛙。结果提示感染率将随宿主和寄生虫热耐受差距扩大下降（TMH）并随两栖系统发育变化（Nowakowski et al. 2016）。然而另一组实验显示 Bd 感染降低宿主临界最高温度（Greenspan et al. 2017）。

如其他外温动物疾病研究温度变异和宿主适应可能重要。红点蝾螈 Bd 实验中经历温度转移者感染大于在该温度适应蝾螈无论低或高（Raffel et al. 2015）。适应效应向下温度转移比向上温度变化更强。然而绿蛙（*Lithobates clamitans*）蝌蚪实验虽指示感染随温度增加下降如预期但适应对感染强度影响小（Altman and Raffel 2019）。另一组实验适应增强热耐受但其效应可被高病原体强度抵消（Greenspan et al. 2017）。

== 22.7　结语

显然气候变化对寄生虫和宿主—寄生虫系统效应复杂。这因效应即使近缘物种及其宿主间也变化。此外寄生虫生活史各阶段及其在该生活史部分与特定宿主相互作用对温度响应不同。我们的理解得益于实验室和中宇宙实验应用于特定宿主—寄生虫系统清楚证明温度对寄生虫生活史不同组分效应复杂性。生态代谢理论（MTE）应用于选定宿主—寄生虫系统温度效应取得显著进展。此外分子技术进步允许更彻底检查温度对宿主免疫响应效应。然而不仅温度单独效应难以预测且被其他气候相关非生物胁迫修改使预测更复杂。这些包括降水和文水、富营养化、酸化、盐度及污染物以及多重胁迫联合效应。此处未涵盖其他气候相关非生物和生物因素包括冰盖、海洋环流、UV 辐射变化和入侵物种扩散（Marcogliese 2001）。此外许多环境因素特别人为因素可掩盖气候变化直接效应（Marcogliese 2008; Lafferty 2009）。最终热效应和其他气候相关非生物变化影响关键种和生态系统工程师寄生虫进而对整个生态系统深刻影响。

Byers（2021）建议为宿主和寄生虫构建 TPCs 是评估全球变暖对宿主—寄生虫系统效应良好起点。需来自各种系统发育多样类群更多例子。也应注意具复杂生活史寄生虫 TPCs 在生活史阶段间变化此事实应考虑。此外不仅应为未感染宿主构建 TPCs 也应为感染宿主构建特别非致死终点因宿主感染后可能改变。结合寄生虫种群模型与其生理耐受（MTE）数学建模方法进一步增强预测气候变化对寄生虫动态和传播效应能力（见 Molnár et al. 2013, 2017）。实验方面需更多适合实验实验室和中宇宙方法宿主—寄生虫模型系统以测试不仅温度而且其他气候相关胁迫效应。例如鱼类单殖虫 *Gyrodactylus* spp. 模型系统已广泛用于寄生虫流行病学（如 Tadiri et al. 2019）可更广泛用于气候变化相关问题。野外研究方面已指出热排放中寄生虫种群动态和传播详细研究为气候变化对宿主—寄生虫系统效应良好代理（Marcogliese 2001）。此外跨相对大空间尺度涵盖自然和人为胁迫沿环境梯度充分重复综合采样宿主—寄生虫系统需解开气候相关各种环境驱动因素在决定寄生虫丰度和多样性中相对重要性（见如 McDevitt-Galles et al. 2020）。

#include "refs/ch22.typ"
