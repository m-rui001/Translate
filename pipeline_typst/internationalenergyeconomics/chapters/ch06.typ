#import "../template.typ": *
#import "../figures/figures.typ": *
#chapter-head(6, [煤炭、石油、天然气与生物质发电], [Power Generation from Coal, Oil, Gas, and Biofuels], [Arash Farnoosh])

#heading(level: 3, outlined: true, bookmarked: true)[1 引言]

本章介绍基于煤炭、石油、天然气和生物燃料四种不同能源的发电经济学。内容涵盖各类发电生产技术及其关键经济特征，包括资本支出（CAPEX）、运营支出（OPEX）、可调度性、灵活性、选址和预期使用寿命。文中给出公式与计算方法，以便进一步分析发电项目并优化技术选择。最后通过对燃煤、燃油、燃气和生物燃料发电机组的比较分析得出若干结论。

火电始终占世界发电量的很大比例。自20世纪90年代以来一直超过60%。1875年，世界上第一座火电厂在巴黎北站建成，为附近提供照明；此后世界电力工业逐步向更高性能和更大容量演进。

目前，按装机容量计算，世界最大的燃煤电厂是中国托克托电厂，最大的燃气电厂是俄罗斯苏尔古特电厂，最大的燃油电厂是沙特阿拉伯舒艾巴电站（表6.1）。

煤炭、石油和天然气一直是发电的主要能源（图6.1）。尽管随着环境

#tab-block("6.1", [世界十大火电厂], [
  #set par(first-line-indent: 0pt, justify: false, leading: 0.68em)
  #set text(size: 8.5pt)
  #table(
    columns: (2.00fr, 0.82fr, 0.91fr),
    inset: (x: 3.2pt, y: 2.6pt),
    align: (left + top, center + top, center + top),
    stroke: none,
    table.hline(stroke: 0.85pt),
    table.header([#text(weight: "bold")[发电站]], [#text(weight: "bold")[燃料]], [#text(weight: "bold")[装机容量（MW）]]),
    table.hline(stroke: 0.45pt),
    [中国内蒙古托克托], [煤炭], [6720],
    [韩国泰安发电站], [煤炭], [6100],
    [韩国唐津发电站], [煤炭], [6000],
    [中国台中发电站], [煤炭], [5700],
    [沙特阿拉伯舒艾巴], [燃油], [5600],
    [俄罗斯苏尔古特-2发电站], [天然气], [5597],
    [波兰贝乌哈图夫], [煤炭], [5300],
    [阿联酋杰贝勒阿里发电与海水淡化厂], [天然气], [5163],
    [日本东新潟发电站], [天然气], [5149],
    [中国嘉兴发电厂], [煤炭], [5120],
    table.hline(stroke: 0.85pt),
  )
], note: [资料来源：http:\/\/dy.163.com\/v2\/article\/detail\/EEM9SO3F05484WS6.html])

#fig-image("6.1", [2019年按燃料划分的区域发电量（百分比）。BP《世界能源统计年鉴2020》], "/figures/fig_06_6_1.png", w: 88%)

保护意识的增强，可再生能源逐渐发挥作用，但化石能源在发电中的地位依然不可动摇。

煤炭约占全球发电量的40%，是世界上最重要的发电燃料，也是二氧化碳排放的主要来源。煤炭之所以占据主导地位，是因为其价格低廉且分布广泛。人类使用煤炭作为能源已有4000多年历史，但用煤炭发电直到19世纪末才开始。最初基于蒸汽机，随着汽轮机的发展，煤炭在20世纪成为发电的主要手段。许多国家依靠煤炭建立繁荣。国内燃煤发电量最大的用户是中国、美国和印度。

目前，天然气发电占总发电量的23.23%，预计将持续增长。由于全球碳排放增长和世界各地温室效应加剧，多个国家正积极采取措施减排。这些国家常用天然气替代煤炭，因为天然气相关二氧化碳排放平均仅为燃煤电厂的54%。

在燃气电站中，空气经压缩机压缩，在燃烧室与天然气混合并燃烧。高温燃烧气体膨胀，驱动燃气轮机并带动发电机发电。废气通过烟囱排入大气，也可在蒸汽发生单元中回收利用，以并行驱动汽轮机。（这被称为联合循环燃气轮机电站，即CCGT。）

石油可用于发电，其电站与天然气电站非常相似。

无论是煤炭、天然气、石油还是生物质能，它们都有一个共同特点，即通过燃烧驱动汽轮机，使热能转化为机械能，再进一步转化为电能，从而实现一次能源向二次能源的转换。天然气可通过空气循环和冷凝进行回收利用。

从环境保护角度看，就CO2排放而言，天然气和生物质比煤炭更清洁。然而，从所生产电力的总成本看，燃煤电厂最便宜，燃气电厂紧随其后，因为天然气在生产、运输和储存方面成本更高，尽管它在所有其他类型电厂中效率最高。

下文将详细讨论这些不同类型电厂的发电过程。

#heading(level: 3, outlined: true, bookmarked: true)[2 替代发电方案]

#heading(level: 4, outlined: true, bookmarked: true)[2.1 燃煤电厂]

#heading(level: 5, outlined: true, bookmarked: true)[燃煤发电的历史]

美国于19世纪80年代开始利用煤炭发电，所用技术与当时利用蒸汽机产生机械动力的技术相同。燃烧煤炭产生蒸汽，蒸汽驱动发动机，进而带动直流发电机或交流发电机发电。第一座完全商业化的电站是纽约珍珠街电站，由托马斯·爱迪生建造，于1882年开始运营。珍珠街电站使用波特-艾伦往复式蒸汽机和发电机生产直流电，仅供照明使用。

下一项重大进步是汽轮机，由查尔斯·帕森斯于1884年发明。汽轮机实现了更高效的能量转换和更高输出。20世纪期间，使用汽轮机的燃煤电站成为全球最重要的电力来源。在21世纪第二个十年，它们仍是单个最重要的电力来源。

#heading(level: 5, outlined: true, bookmarked: true)[全球燃煤发电]

2018年世界煤炭产量增加2.5亿吨，增幅3.3%，主要由动力煤和炼焦煤产量增长推动。

2018年全球煤炭产量增长4.3%，显著高于1.3%的10年平均增速（图6.2）。产量增长集中在亚太地区（1.63亿吨油当量），其中中国占全球增长的一半，印度尼西亚产量增加5100万吨油当量。中国自1985年以来一直是世界最大煤炭生产国，2018年保持首位，煤炭总产量35.5亿吨，比2017年增长4.5%。美国产量2018年下降2.5%，延续了自2008年以来下降超过三分之一的长期趋势。

2018年煤炭消费增长1.4%，为2013年以来最快增速。增长再次由亚太地区（7100万吨油当量）推动，尤其是印度（3600万吨油当量）。该地区目前占全球消费量四分之三以上，而10年前占三分之二。

在全球层面，煤炭仍占发电量的38%，与20年前份额相同。煤炭仍主要用于发电和商业供热，占66.5%。然而在经合组织国家，以原煤为燃料生产的电力和热量份额从1985年的44.4%降至2018年的25.2%。

#fig-image("6.2", [各区域煤炭产量（左）和消费量（右）（百万吨油当量）。BP《世界能源统计年鉴2020》], "/figures/fig_06_6_2.png", w: 88%)

#fig-image("6.3", [天然气发电在全球总发电量中的份额。BP《世界能源统计年鉴2020》], "/figures/fig_06_6_3.png", w: 88%)

#heading(level: 4, outlined: true, bookmarked: true)[2.2 全球天然气发电]

#heading(level: 5, outlined: true, bookmarked: true)[现状]

从折线图（图6.3）可以看出，过去20年全球天然气相对于其他发电来源的份额呈逐步上升趋势。由于全球碳排放增长和温室效应加剧，一些国家已用天然气替代煤炭。

美国页岩气革命导致天然气供应激增、价格下跌，从而显著降低天然气成本；加之天然气电厂比燃煤电厂更易建造、成本更低且污染排放更少，天然气发电比例因此大幅上升。2019年，美国天然气发电占世界天然气发电总量的27%，占世界总发电量的6%。

俄罗斯也拥有丰富的天然气资源，适合天然气发电，但位居世界第二。排名第三的日本使用进口液化天然气促进天然气发电，这本身也刺激了全球LNG产业的发展。然而，日本拥有最多的燃气电站，早在20世纪70年代就开始使用进口液化天然气发电。世界前10大燃气电站中有7座位于日本。

世界不同地区能源结构中天然气发电份额差异很大（表6.2）。天然气在发电中的份额在中东最高（约63%），其次是独联体国家（主要是俄罗斯和乌克兰）。由于各国石油和天然气储量差异很大，各国天然气发电比例也相差悬殊（表6.3）。2019年，天然气发电占3%

#tab-block("6.2", [2019年世界天然气发电占总发电量的份额], [
  #set par(first-line-indent: 0pt, justify: false, leading: 0.68em)
  #set text(size: 7.4pt)
  #table(
    columns: (1.55fr, 1.00fr, 1.00fr, 1.00fr, 1.00fr, 1.00fr, 1.00fr, 1.00fr),
    inset: (x: 3.2pt, y: 2.6pt),
    align: (left + top, center + top, center + top, center + top, center + top, center + top, center + top, center + top),
    stroke: none,
    table.hline(stroke: 0.85pt),
    table.header([#text(weight: "bold")[指标]], [#text(weight: "bold")[北美]], [#text(weight: "bold")[中南美洲]], [#text(weight: "bold")[欧洲]], [#text(weight: "bold")[独联体]], [#text(weight: "bold")[中东]], [#text(weight: "bold")[非洲]], [#text(weight: "bold")[亚太地区]]),
    table.hline(stroke: 0.45pt),
    [总发电量（太瓦时）], [5426], [1329], [3993], [1431], [1264], [870], [12,691],
    [天然气发电量（太瓦时）], [1976], [245], [768], [693], [793], [340], [1483],
    [占比], [36%], [18%], [18%], [48%], [63%], [40%], [12%],
    table.hline(stroke: 0.85pt),
  )
], note: [资料来源：BP《世界能源统计年鉴2020》])
#tab-block("6.3", [2019年部分国家天然气发电占总发电量的份额], [
  #set par(first-line-indent: 0pt, justify: false, leading: 0.68em)
  #set text(size: 7.0pt)
  #table(
    columns: (1.55fr, 1.00fr, 1.00fr, 1.00fr, 1.00fr, 1.00fr, 1.00fr, 1.00fr, 1.00fr, 1.00fr, 1.00fr),
    inset: (x: 3.2pt, y: 2.6pt),
    align: (left + top, center + top, center + top, center + top, center + top, center + top, center + top, center + top, center + top, center + top, center + top),
    stroke: none,
    table.hline(stroke: 0.85pt),
    table.header([#text(weight: "bold")[指标]], [#text(weight: "bold")[美国]], [#text(weight: "bold")[加拿大]], [#text(weight: "bold")[德国]], [#text(weight: "bold")[英国]], [#text(weight: "bold")[俄罗斯]], [#text(weight: "bold")[伊朗]], [#text(weight: "bold")[南非]], [#text(weight: "bold")[中国]], [#text(weight: "bold")[日本]], [#text(weight: "bold")[印度]]),
    table.hline(stroke: 0.45pt),
    [总发电量（太瓦时）], [4401], [660], [612], [324], [1118], [319], [253], [7503], [1037], [1559],
    [天然气发电量（太瓦时）], [1701], [69], [91], [133], [520], [200], [2], [236], [362], [71],
    [占比], [38%], [10%], [15%], [40%], [47%], [63%], [1%], [3%], [35%], [5%],
    table.hline(stroke: 0.85pt),
  )
], note: [资料来源：BP《世界能源统计年鉴2020》])

中国国内发电量的比例，而美国、俄罗斯和日本分别为38%、47%和35%。

这也与国内资源和能源政策有关。例如，土库曼斯坦、卡塔尔和马来西亚等国天然气产量相当高，而煤炭和水资源有限，天然气发电占总发电量的70%以上。阿根廷和荷兰等国尽管天然气产量高，但还有其他电力来源，约50%的电力由天然气生产。天然气发电占20%至40%的国家有英国、日本和意大利，而韩国和匈牙利等国占10%至20%。

#heading(level: 5, outlined: true, bookmarked: true)[未来规划]

未来全球天然气发电的趋势可能取决于各国为应对全球气候变化而进行的政策调整，以及新风能和太阳能等可再生能源的不稳定性对天然气发电灵活性的需求，但天然气价格高企抑制了其在发电领域更广泛的应用。

总体而言，天然气发电具有节能减排、提高供电安全、电力与天然气供应削峰填谷、促进循环经济发展等诸多优势，是现代能源领域不可逆转的趋势。随着未来全球用电量增长，用于发电的天然气消费绝对量必将进一步增长。尽管增速放缓，但在未来十年左右，它仍将占全球新增发电装机容量的最大份额。

根据多种情景，全球电力需求整体上升推动天然气需求上升；尽管如此，天然气在电力行业中的比例可能相对平稳，维持在20%左右。

#heading(level: 4, outlined: true, bookmarked: true)[2.3 生物燃料发电]

#heading(level: 5, outlined: true, bookmarked: true)[现状]

生物质是一种具有实现CO2中和潜力的可再生能源，通常与其他燃料一起用于所谓的混烧系统发电。

世界许多地区，特别是欧洲和北美，已有若干成功的混烧项目。然而，尽管生物质混烧在欧洲取得了显著商业成功，北美的生物质混烧大多仍局限于示范水平。

生物燃料可分为四类。第一代生物燃料可由油菜籽、谷物、马铃薯、甜菜和甘蔗生产。这些生物燃料由油料植物、淀粉作物和糖类制成。燃料工业必须与营养和饲料工业竞争这些产品。另一方面，第二代生物燃料的生产对于限制食物与燃料竞争至关重要，它使用农业废弃物和残留物等非食用油料原料。第二代生物燃料由非营养产品生产，主要来自秸秆、芒草、薹草和能源种植园，大多来自农业和林业残留物。由产油微生物衍生的第三代生物燃料最近也受到关注，被视为生产能源燃料的潜在原料。它们不与粮食作物争夺耕地。藻类可在废水和其它残余水中培养。最后，第四代生物燃料由转基因（GM）藻类生产，以提高生物燃料产量。尽管转基因藻类生物燃料是化石燃料的知名替代品，但其潜在环境和健康相关风险仍备受关注。

#heading(level: 5, outlined: true, bookmarked: true)[工艺与技术现状]

混烧被认为是生物质发电最具吸引力的短期选择。它被定义为生物质与煤或天然气等其他燃料混合并同时燃烧，以提高蒸汽并发电。燃煤电厂中的生物质混烧远比燃气电厂普遍且经过广泛验证。混烧可在提高生物质和可再生能源在全球能源结构中的份额以及减少温室气体（GHG）排放方面发挥重要作用。它还为林业、农业、建筑、制造、食品加工和运输等行业创造机会，以更好地管理大量农业和木材废弃物。改造现有燃煤电厂混烧生物质的成本显著低于建设仅依赖生物质的新系统。尽管专用生物质电厂具有显著环境效益，但仅依赖生物质因原料供应不可预测而存在风险。仅用生物质发电的其他制约因素是低热值和燃料低堆积密度，这导致需要运输大量生物质。

混烧包括三种主要技术：直接混烧、间接混烧和并行混烧。这些方法在锅炉系统设计以及待混烧生物质比例方面有所不同。

直接混烧是最简单、最便宜且最常见的选择。生物质可与煤一起研磨（即按能量含量通常低于5%），也可预先研磨后分别送入同一锅炉。可使用共用或单独燃烧器，后一选项在生物质类型和数量方面具有更大灵活性。图6.4显示，在直接混烧技术中，生物质与基础燃料一起或分别研磨后直接送入炉膛。

间接混烧是一种较不常见的工艺，其中气化器将固体生物质转化为燃料气，然后与煤在同一锅炉中燃烧。尽管由于额外技术设备（即气化器）而成本更高，但该选项允许使用更多种类和更高比例的生物质。燃烧前需要气体净化和过滤以去除杂质，两种燃料的灰分保持分离。

最后，并行混烧需要单独的生物质燃烧锅炉，向同一蒸汽循环供应蒸汽。该方法允许较高生物质比例，常用于纸浆和造纸工业设施，以利用造纸副产品，如树皮和废木材。在并行生物质混烧技术中，如图6.5所示，生物质

#fig-image("6.4", [直接生物质混烧技术], "/figures/fig_06_6_4.png", w: 96%)

#fig-image("6.5", [并行生物质混烧技术], "/figures/fig_06_6_5.png", w: 96%)

预处理、给料和燃烧活动在单独的生物质燃烧器中进行。并行混烧涉及安装一个完全独立的外部生物质燃烧锅炉，以产生用于电厂发电的蒸汽。

#heading(level: 4, outlined: true, bookmarked: true)[2.4 燃油电站]

#heading(level: 5, outlined: true, bookmarked: true)[当前作用]

与天然气类似，石油在电厂中燃烧产生热量，然后用于产生蒸汽、驱动汽轮机并发电。主要用作电厂燃料的石油产品有三种：原油、柴油和重质燃料油。

原油直接从油井中开采出来，处于最纯净的状态。它是所有石油产品的基础，包含500多种组分。根据含硫量，原油可分为“低硫原油”（含硫量低）或“高硫原油”（含硫量高）。

柴油是原油炼制过程中所得不同中间馏分的混合物，通常由轻质和重质瓦斯油、轻质和重质循环油以及减压瓦斯油组成。

重质燃料油（HFO），又称“残渣燃料油”，以原油炼制过程中经蒸馏及后续裂化后残留的高黏度、焦油状物质为基础。作为残余产品，HFO相对廉价——其成本通常比馏分燃料低30%，且低于原油。

燃油发电厂通常排放氮氧化物、硫氧化物、甲烷、汞化合物以及大量二氧化碳。与燃气和燃煤电厂类似，燃油电厂需要大量水用于生产蒸汽和冷却。电厂使用石油还会产生称为油泥的残留物，这些残留物未完全燃烧，因而需要送往填埋场处置。

大致而言，当今仍存在的燃油发电装机容量中约70%建于1980年之前。2018年底，报告以石油为主要燃料的公用事业规模发电机组仅占发电总装机容量的3%，发电量不足总发电量的1%。

燃烧液态石油燃料（如馏分燃料油或残渣燃料油）的电厂通常在电力需求高峰时段短期运行。除此之外，燃油电厂大多以较低的容量系数运行，原因是石油价格相对于其他燃料较高、空气污染限制以及其老化发电技术的效率较低。大多数燃油发电机组要么是燃气轮机，要么是内燃机，仅在电力需求高峰时，或当地天然气需求推动天然气价格上涨时用于供电。

#heading(level: 5, outlined: true, bookmarked: true)[不同国家的燃油电厂]

在美国，36.4 GW国内燃油发电装机容量中超过68%位于10个州，主要是可通达海港的沿海州。这些电厂大约建于20世纪70年代，当时燃煤发电机组是主要的电力来源。然而，沿海州（如佛罗里达州）距离煤炭产区相对较远。由于煤炭主要依靠铁路运输，在这些地区，长途煤炭运输成本与通过海运方式输送的石油相比可能不具竞争力。20世纪70年代，世界石油市场经历价格急剧上涨，不仅在美国，而且在全世界，人们对石油作为发电燃料的看法发生了根本性转变。主要石油冲击（阿拉伯石油禁运、伊朗革命和两伊战争）期间的供应短缺，也抑制了全球燃油发电装机容量的增加。

然而，在沙特阿拉伯，位于红海沿岸的舒艾巴燃油发电设施是世界最大的燃油发电厂，也是世界第二大火力发电厂。舒艾巴项目是沙特阿拉伯独具特色的项目。事实上，目前很少有国家正在建设燃油发电厂，部分原因是环境方面的担忧，因为石油燃烧是温室气体排放的重要来源。燃油电厂也不受欢迎，因为价格和供应存在不确定性，而沙特阿拉伯国内石油供应巨大，完全不存在这种情况。

伊朗拥有可观的化石燃料资源，因而也投资利用热力系统发电。所需电能的近90%由火力发电厂生产。天然气（66%）是最大的发电燃料来源（大多数其他波斯湾国家也是如此），其次是重油（17.4%）和瓦斯油（6.6%）（表6.4）。

最后但同样重要的是，日本也是燃油发电厂的主要使用国之一，这主要源于其地理位置。例如，位于日本海岸、东京东北约50英里处的鹿岛发电站装机容量为5204 MW，是世界第二大燃油（和燃气）火力发电站。

#tab-block("6.4", [世界最大的燃油发电厂], [
  #set par(first-line-indent: 0pt, justify: false, leading: 0.68em)
  #set text(size: 7.9pt)
  #table(
    columns: (1.15fr, 1.64fr, 1.00fr, 0.91fr, 1.46fr, 1.10fr),
    inset: (x: 3.2pt, y: 2.6pt),
    align: (left + top, center + top, center + top, center + top, center + top, center + top),
    stroke: none,
    table.hline(stroke: 0.85pt),
    table.header([#text(weight: "bold")[序号]], [#text(weight: "bold")[发电站名称]], [#text(weight: "bold")[国家]], [#text(weight: "bold")[装机容量（MW）]], [#text(weight: "bold")[燃料]], [#text(weight: "bold")[所属公司]]),
    table.hline(stroke: 0.45pt),
    [1.], [舒艾巴燃油联合循环发电厂], [沙特阿拉伯], [5600], [原油], [沙特电力公司],
    [2.], [鹿岛发电站], [日本], [4400], [燃料油、天然气], [东京电力公司],
    [3.], [姉崎发电站], [日本], [3600], [原油、燃料油、天然气], [东京电力公司],
    [4.], [广野发电站], [日本], [3200], [原油、燃料油、煤炭], [东京电力公司],
    [5.], [横须贺火力发电站], [日本], [2276], [轻油、天然气], [东京电力公司],
    table.hline(stroke: 0.85pt),
  )
], note: [资料来源：https:\/\/www.power-technology.com\/features\/feature-giga-projects-the-worlds-biggest-thermal-power-plants\/；http:\/\/dy.163.com\/v2\/article\/detail\/EEM9SO3F05484WS6.html])

#heading(level: 3, outlined: true, bookmarked: true)[3 经济特征]

#heading(level: 4, outlined: true, bookmarked: true)[3.1 经济分析]

#heading(level: 5, outlined: true, bookmarked: true)[固定成本与可变成本]

发电厂项目的固定成本包括资本支出（CAPEX）和固定运营与维护成本（OPEX）。

1. 资本支出（CAPEX）

资本支出发生在项目投产前的建设阶段，以每千瓦装机容量或额定容量的货币单位（欧元、美元或所选定的任何货币）表示。必须根据各组成部分及其不同的技术使用寿命进行分解，并按股权投资者（如公用事业公司、私募股权持有人、消费者……）进行分解。

不同项目和技术下的CAPEX各不相同。从表6.5可以看出，燃煤和生物燃料电厂的资本支出远高于其他传统化石燃料电厂，而在所有技术中，天然气发电最具竞争力。

2. 运营支出（OPEX）

运营支出（OPEX）是每年发生的现金支出，既可能是固定的（若与生产无关），也可能是可变的（若与生产相关）。固定OPEX以每年每千瓦装机容量或额定容量的货币单位表示，可变OPEX以每千瓦时发电量的货币单位表示。

#tab-block("6.5", [中型发电项目的CAPEX范围], [
  #set par(first-line-indent: 0pt, justify: false, leading: 0.68em)
  #set text(size: 7.9pt)
  #table(
    columns: (1.55fr, 0.82fr, 0.91fr, 0.91fr, 0.91fr, 0.91fr, 0.91fr),
    inset: (x: 3.2pt, y: 2.6pt),
    align: (left + top, center + top, center + top, center + top, center + top, center + top, center + top),
    stroke: none,
    table.hline(stroke: 0.85pt),
    table.header([#text(weight: "bold")[指标]], [#text(weight: "bold")[统计项]], [#text(weight: "bold")[煤炭]], [#text(weight: "bold")[天然气]], [#text(weight: "bold")[生物质燃烧发电厂]], [#text(weight: "bold")[沼气池及发电机组]], [#text(weight: "bold")[柴油发电机]]),
    table.hline(stroke: 0.45pt),
    [资本性支出（\$\/kW）], [最小值], [3600], [900], [2500], [3000], [1000],
    [资本性支出（\$\/kW）], [最大值], [5000], [1300], [4500], [6500], [1300],
    table.hline(stroke: 0.85pt),
  )
], note: [资料来源：《可持续能源手册》，简化财务模型模块6.1，2016年])
#tab-block("6.6", [中型项目的OPEX范围], [
  #set par(first-line-indent: 0pt, justify: false, leading: 0.68em)
  #set text(size: 7.9pt)
  #table(
    columns: (2.19fr, 0.82fr, 1.00fr, 1.00fr, 1.00fr, 1.00fr, 1.00fr),
    inset: (x: 3.2pt, y: 2.6pt),
    align: (left + top, center + top, center + top, center + top, center + top, center + top, center + top),
    stroke: none,
    table.hline(stroke: 0.85pt),
    table.header([#text(weight: "bold")[指标]], [#text(weight: "bold")[统计项]], [#text(weight: "bold")[煤炭]], [#text(weight: "bold")[天然气]], [#text(weight: "bold")[生物质]], [#text(weight: "bold")[沼气]], [#text(weight: "bold")[柴油]]),
    table.hline(stroke: 0.45pt),
    [固定运营支出（占资本性支出的百分比）], [最小值], [1.0%], [0.5%], [4.0%], [5.0%], [2.0%],
    [固定运营支出（占资本性支出的百分比）], [最大值], [1.5%], [1.6%], [6.0%], [8.0%], [4.0%],
    [可变非燃料运营支出（\$\/kWh）], [最小值], [–], [–], [0.002], [0.020], [0.014],
    [可变非燃料运营支出（\$\/kWh）], [最大值], [–], [–], [0.004], [0.030], [0.028],
    [可变燃料运营支出（\$\/kWh）], [最小值], [0.004], [0.002], [0.005], [0.014], [0.300],
    [可变燃料运营支出（\$\/kWh）], [最大值], [0.007], [0.006], [0.022], [0.058], [0.500],
    table.hline(stroke: 0.85pt),
  )
], note: [资料来源：《可持续能源手册》，简化财务模型模块6.1，2016年])

从表6.6可以清楚看出，生物燃料电厂的固定和可变OPEX均高于化石燃料电厂，而天然气电厂再次最具优势。OPEX的一部分是可变的（按每千瓦时产出计），因为它与冷却水、化学品、润滑剂、易损件更换以及化石燃料等基础消耗品的消耗相关。由于存在固定运营成本，如果电厂产出低于预期，项目业主\/运营商将面临每千瓦时平均成本上升的风险；该平均成本可能超过购电协议收入，而后者通常严格与千瓦时产出成正比。对于新项目，OPEX是项目的全部运营成本。对于修复\/加固或扩建\/延伸项目，OPEX是项目所产生的边际运营成本。

3. 总成本

已安装技术的总生产成本（€\/MWh）包括固定成本和可变成本：

Ctotal = Cf + PCO2 × (1\/E) + VCOM + FCOM + aI\/U

其中

Cf为燃料成本，以€\/MWh计，

PCO2为所排放CO2的价格，单位为€\/t，适用于征收碳税或实行排放交易体系的司法辖区，

1\/E为所考虑燃料的排放因子，单位为t\/MWh，

VCOM为运营与维护的可变成本，单位为€\/MWh，

FCOM为固定部分，

a为对应于i（利率）的年金系数，I为单位投资成本，单位为€\/MW，

U为年利用小时数。

从公式中我们很容易看出，与初始投资成本较低但燃料成本更高的发电机组相比，投资成本高的发电机组的总成本对利用时间要敏感得多。

对利率i或发电机组摊销年限的敏感性也是如此。

#heading(level: 5, outlined: true, bookmarked: true)[寿命期与收入]

对于某些技术，资本支出（CAPEX）可能是一项经常性支出，因为必须定期（如每5年或10年）考虑再投资，以更换使用寿命短于项目有效寿命的特定部件。这就是为什么CAPEX要按技术使用寿命短于项目经济寿命的部件进行分解。将那些从制造商处获得性能保证、且保证期短于项目经济寿命的部件单独列出，也可能是有益的。在后一种情况下，假定该部件必须在保证期届满时更换。

项目产生的收入按年度计算，从项目商业投产开始。该收入用于抵补项目成本，通常按项目产生的（或由付费消费者承购的）能源实物量乘以单位价格计算。

#heading(level: 5, outlined: true, bookmarked: true)[基本经济指标]

1. 投资回收期

投资回收期计算的是，用年度净收入（即年收入减去年OPEX支出）覆盖CAPEX需要多少年。项目的经济可持续性取决于投资回收期是否短于项目经济寿命。

2. 内部收益率

内部收益率计算的是使收入确定期内所有现金流（包括负的现金流即成本，以及正的现金流即收入）的净现值等于零的利率。

其中，Rt为第t年的收入；Ct为第t年的总成本；i等于内部收益率；I0为初始投资（在电力行业术语中亦称“隔夜成本”）。

第一年的现金流由CAPEX构成，为负值。从第二年到时间序列结束，现金流为收入减OPEX（如适用，再减去再投资成本）。为使投资在财务上可行，其内部收益率应超过加权平均资本成本（WACC）。

3. 净现值（NPV）

最后但绝非最不重要的标准，是项目在其经济寿命期内的净现值（NPV）。自第二年起，其现金流时间安排与内部收益率计算相同。

其中，Rt为第t年的收入；Ct为第t年的成本；i为折现率；I0为初始投资。项目若要在经济上可行，其NPV必须为正。

#heading(level: 4, outlined: true, bookmarked: true)[3.2 财务分析]

需要融资的总额包括经济分析部分所述的资本投资成本，加上建设期内发生的特定融资成本，即建设期利息（IDC）。在建设期内，项目无法用收入支付融资费用。因此，该成本必须计入用于计算资金需求的项目成本。

融资来源有三类：股权、贷款，以及在某些情况下的赠款。股权是项目业主以自有资金或通过股权合作伙伴投入的资金。贷款是银行按照预定还款计划承诺提供的资金。赠款是捐赠方提供的无需偿还的资金（假定存在这样的捐赠方）。

1. 加权平均资本成本（WACC）

加权平均资本成本（WACC）是适用于项目成本的等效折现率，足以偿还贷款并产生预期的股权回报。WACC按贷款期限计算如下：

在上述公式中，赠款占比越高，WACC越低（因为贷款与股权合计占比降低）。

2. 平准化度电成本（LCOE）

平准化度电成本（LCOE）通过将年金化资本成本与年度运营支出相加，再除以发电量计算得出。LCOE应低于电价——否则项目将产生亏损。

其中，i为折现率，n为电厂寿命。

#heading(level: 4, outlined: true, bookmarked: true)[3.3 可调度性与灵活性]

世界上主要有两类电站：基荷发电机组和调峰电站。基荷发电机组（大多数燃煤电厂）适用于需求稳定且有稳定燃料来源（如煤炭或天然气）为发电机供电的场景。调峰电站（表6.5），亦称削峰电厂，旨在帮助平衡电网波动的电力需求。调峰电站通常以备用模式运行，当电网电力需求出现高峰时，它们会收到信号并开始运行。凭借其灵活性和稳健性，它们能够对波动的需求作出快速响应。随后，随着需求下降，它们会被关闭。

例如，燃油发电机组往往用于满足高峰时段的电力需求，其容量系数通常低于大多数其他类型的电厂，热耗率则更高。它们安装在难以获得替代电源的地方，主要在停电时作为不间断供电的备用电源。此外，这些电厂只需很小面积即可安装，且与燃煤电厂相比具有更高的热效率。

总体而言，液体燃料电厂具有很强的可调度性，可在数秒内向电网供电，并在数分钟内达到满容量。此外，它们具有极大的燃料灵活性，可以使用重质燃料油、轻质燃料油、原油、乳化燃料或液体生物燃料运行。一些燃油电厂能够在不同燃料之间切换，这可能会使容量系数的计算复杂化。例如，通常燃烧天然气的电厂可能在天然气需求高企时选择燃烧石油（或石油产品）。

天然气电站也非常灵活，其爬坡时间（从零到满容量）较短。在仅运行一台燃气轮机的单循环模式下，从启动到满负荷仅需约10分钟，而联合循环（燃气轮机和蒸汽轮机同时运行）则需要40—50分钟。天然气电厂具有良好的调节性能，可在25%至100%出力范围内无故障运行。例如，装机容量为570兆瓦的GE HA级燃气联合循环电厂可在不到30分钟内启动，并以每分钟60兆瓦的速率增加或减少负荷。在某些负荷条件下，只要负荷至少为200 MW，它仍能满足排放标准并稳定供电，还可以与间歇性电源（如风能和太阳能）形成可靠备用，促进可再生能源的快速增长。此外，它可以像液体燃料电厂一样灵活运行，并提供多燃料版本。当天然气供应不确定或价格波动时，可以在天然气和液体燃料之间切换，反之亦然，甚至可以在运行过程中切换。

值得指出的是，目前燃气发电相比所有其他电力来源具有一些独特优势。例如，通用电气（GE）与南加州爱迪生公司部署了全球首个电池—燃气轮机混合发电系统。该系统集成了10兆瓦锂离子电池储能系统、一台LM6000航空燃气轮机及相应的控制系统，使燃气轮机能够在无需消耗燃料的情况下处于旋转备用模式，并对不断变化的电力调度要求立即作出响应。当不需要调峰时，燃气轮机处于旋转备用状态（与电池相连）；当需要调峰时，通过先进控制系统立即将燃气轮机从旋转备用状态唤醒，燃气轮机迅速带负荷启动，电力随即输送至电网。

#heading(level: 4, outlined: true, bookmarked: true)[3.4 选址]

燃煤发电的选址比其他技术受到更多限制，因为煤是固体、运输成本高，而且燃烧效率低于其他技术。燃煤电厂通常建在煤矿附近；不同运输方式的选择会影响厂区位置以及所需地块的规模和形态，对大型电厂尤其如此。运输方式应能实现大运量、低运费、高速度和灵活性，这使燃煤电厂选址更难。

相反，石油易于运输，可选方式多样，包括管道运输和船舶运输；因此，燃油电厂通常位于沿海地区。燃气电厂的特点是用地少，非常适合人口稠密、土地资源稀缺的国家和地区。与燃煤电厂相比，燃气发电设备更紧凑，不占用大面积土地。此外，其耗水量仅为燃煤电厂所需水量的三分之一。

#heading(level: 4, outlined: true, bookmarked: true)[3.5 预期使用寿命]

火电厂的设计经济寿命为30至40年，但在某些地区，一些电厂的使用已超出设计寿命。关键部件是锅炉和汽轮机。火力发电运行面临有形老化和无形老化。有形老化也称物理老化，指设备在高温高压下运行并承受机械应力，发生磨损、蠕变、腐蚀等物理和化学变化，逐渐无法在规定的设计参数下继续安全运行。无形老化指技术进步。效率更高或所需人力更少的生产设备出现后，较旧设备将在越来越不经济的条件下运行。某些设备的物理老化（如凝汽器铜管、加热器管、锅炉受热面管、汽轮机叶片、炉墙等）可在检修中消除。然而，决定火电厂技术寿命乃至经济寿命的，往往正是这些重要部件的老化。运行经验表明，在450 °C以下运行的设备，使用寿命为40至50年。对于在450 °C以上温度运行的设备，运行小时数甚至可能缩短至100,000小时。

燃气轮机和汽轮机都是通过高温高湿的高压气体驱动转子高速旋转的装置。区别在于燃气轮机中气体的压力和温度高于汽轮机。以GE PG9351FA F级燃气轮机为例，从燃烧室进入透平的燃气温度为1327 °C，排气温度为609 °C。如此高温和热应力下的工作环境会加剧燃气轮机的周期性损伤。热部件材料在低周疲劳2和热应力作用下变形，这增加了不同部件的失效概率，并严重影响设备的使用寿命。此外，对双轴调峰发电机组而言，频繁启停也是寿命缩短的主要原因之一。对燃气—蒸汽联合循环机组而言，调峰运行可能严重影响燃气轮机、余热锅炉和汽轮机的寿命。最后应当指出，燃气轮机的可靠运行和合理维护不仅影响安全性，也影响整个机组的经济性。

#heading(level: 3, outlined: true, bookmarked: true)[4 结论]

本章阐述了不同化石能源发电的经济学基础。首先介绍全球最大的化石燃料发电厂，然后介绍各种发电能源（煤炭、天然气、生物燃料和石油）及其技术性能。随后引入并讨论经济分析，涉及资本支出、运营支出、净现值（NPV）、内部收益率（IRR）和平准化度电成本等指标，以及各种技术的可调度性、灵活性和预期使用寿命等技术经济特征。根据上述讨论，可以得出以下结论及相关建议：

一般技术成本评估虽能提供粗略估计，但各种技术的实际成本高度取决于项目特定因素。电力部门规划者不应低估技术成本或未来运营成本的不确定性。国家层面的分析能更准确地反映各种技术的相对成本，但即便如此，任何预测都应谨慎对待。他们不应试图挑选“最佳”技术，而应确定哪些技术和燃料最适合其特定情况，然后设法建立多样化的选择组合。这样做可以防范任何技术或燃料的重大中断，有助于平衡资本支出和运营支出，同时减轻环境影响。

#refs-heading()

#ref-entry[Valdemaras, M., Astrida, M., Tatiana, S., Natalia, T., Tadas, S. The impact of biofuels production development in the European Union. Agricultural Economics (Zemědělská ekonomika). 2018,64(No. 4):170–185.]

#ref-entry[Agbor, E., Zhang, X., Kumar, A. A review of biomass co-firing in North America. Renewable and Sustainable Energy Reviews. 2014,40:930–943.]

#ref-entry[Washburn, C., Pablo-Romero, M. Measures to promote renewable energies for electricity generation in Latin American countries. Energy Policy. 2019,128:212–222.]

#ref-entry[Freitas, F.F., De Souza, S.S., Ferreira, L.R.A., Otto, R.B., Alessio, F.J., De Souza, S.N.M., Venturini, O.J., Ando Junior, O.H. The Brazilian market of distributed biogas generation: Overview, technological development and case study. Renewable and Sustainable Energy Reviews. 2019,101:146–157.]

#ref-entry[Bórawski, P., Bełdycka-Bórawska, A., Szymańska, E.J., Jankowski, K.J., Dubis, B., Dunn, J.W. Development of renewable energy sources market and biofuels in The European Union. Journal of Cleaner Production. 2019,228:467–484.]

#ref-entry[Borychowski, M. Journal of Agribusiness and Rural Development. 2017,16(2):263–275.]

#ref-entry[Fantin, V., Giuliano, A., Manfredi, M., Ottaviano, G., Stefanova, M., Masoni, P. Environmental assessment of electricity generation from an Italian anaerobic digestion plant. Biomass and Bioenergy. 2015,83:422–435.]

#ref-entry[Loução, P.O., Ribau, J.P., Ferreira, A.F. Life cycle and decision analysis of electricity production from biomass—Portugal case study. Renewable and Sustainable Energy Reviews. 2019,108:452–480.]

#ref-entry[Gómez, A., Rodrigues, M., Montañés, C., Dopazo, C., Fueyo, N. The potential for electricity generation from crop and forestry residues in Spain. Biomass and Bioenergy. 2010,34(5):703–719.]

#ref-entry[Topcu, I., Ülengin, F., Kabak, Ö., Isik, M., Unver, B., Onsel Ekici, S. The evaluation of electricity generation resources: The case of Turkey. Energy. 2019,167:417–427.]

#ref-entry[Arifin, Y., Tanudjaja, E., Dimyati, A., Pinontoan, R. A Second Generation Biofuel from Cellulosic Agricultural By-product Fermentation Using Clostridium Species for Electricity Generation. Energy Procedia. 2014,47:310–315.]

#ref-entry[Leong, W.-H., Lim, J.-W., Lam, M.-K., Uemura, Y., Ho, Y.-C. Third generation biofuels: A nutritional perspective in enhancing microbial lipid production. Renewable and Sustainable Energy Reviews. 2018,91:950–961.]

#ref-entry[Abdullah, B., Syed Muhammad, S.A.F.A, Shokravi, Z., Ismail, S., Kassim, K.A., Mahmood, A.N., Aziz, M.M.A. Fourth generation biofuel: A review on risks and mitigation strategies. Renewable and Sustainable Energy Reviews. 2019,107:37–50.]

#ref-entry[Zhou, Q., Cai, W., Zhang, Y., Liu, J., Yuan, L., Yu, F., Wang, X., Liu, M. Electricity generation from corn cob char though a direct carbon solid oxide fuel cell. Biomass and Bioenergy. 2016,91:250–258.]

#ref-entry[Hassan, S.H.A., el Nasser A. Zohri, A., Kassim, R.M.F. Electricity generation from sugarcane molasses using microbial fuel cell technologies. Energy. 2019,178:538–543.]

#ref-entry[Adeniyi, O.M., Azimov, U., Burluka, A. Algae biofuel: Current status and future applications. Renewable and Sustainable Energy Reviews. 2018,90:316–335.]

#ref-entry[Jin, E., Sutherland, J.W. An integrated sustainability model for a bioenergy system: Forest residues for electricity generation. Biomass and Bioenergy. 2018,119:10–21.]

#ref-entry[Sagani, A., Hagidimitriou, M., Dedoussis, V. Perennial tree pruning biomass waste exploitation for electricity generation: The perspective of Greece. Sustainable Energy Technologies and Assessments. 2019,31:77–85.]

#ref-entry[Biomass Co-firing Technology Brief. IEA-ETSAP and IRENA Technology Brief E21. 2013.]

#ref-entry[Chiodo, V., Zafarana, G., Maisano, S., Freni, S., Galvagno, A., Urbani, F. Molten carbonate fuel cell system fed with biofuels for electricity production. International Journal of Hydrogen Energy. 2016,41(41):18815–18821.]

#ref-entry[Nazari, S., Shahhoseini, O., Sohrabi-Kashani, A., Davari, S., Sahabi, H., Rezaeian, A. SO2 pollution of heavy oil-fired steam power plants in Iran. Energy Policy. 2012,43:456–465.]

#ref-entry[Park, J.-K., Park, S., Kim, M., Ryu, C., Baek, S.H., Kim, Y.J., Kim, H.H., Park, H.Y. CFD analysis of combustion characteristics for fuel switching to bioliquid in oil-fired power plant. Fuel. 2015,159:324–333.]

#ref-entry[Kharbach, M., Chfadi, T. Oil prices and electricity production in Morocco. Energy Strategy Reviews. 2018,22:320–324.]

#ref-entry[Wu, T.Y.-W., Rai, V. Quantifying diversity of electricity generation in the U.S. The Electricity Journal. 2017,30(7):55–66.]

#ref-entry[Sustainable Energy Handbook. Simplified Financial Models. Module 6.1.2016.]

#ref-entry[Jed Bailey. Inter-fuel Competition in Electricity Generation. A Latin American & Caribbean Experience. Inter-American Development Bank. 2012.]

#ref-entry[BP Statistical Review of World Energy 2020.]
