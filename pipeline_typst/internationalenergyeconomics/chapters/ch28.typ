#import "../template.typ": *
#import "../figures/figures.typ": *
#chapter-head(28, [能源可及性经济学], [Economics of Access to Energy], [Giacomo Falchetta and Simone Tagliapietra])

#heading(level: 3, outlined: true, bookmarked: true)[1 能源可及性：一个根本性的经济问题]

能源是人类活动的关键赋能因素。能源服务的提供支撑着国家社会经济发展及其日益繁荣（Fouquet 2016）。能源不仅是所有工业活动所必需的，而且对于提供清洁水、环境卫生和医疗保健，以及高效照明、制冷、烹饪、机械动力使用、交通和电信服务也至关重要（McCollum et al. 2018; Nerini et al. 2018）。因此，使人们能够获得负担得起的现代能源服务，是消除贫困和减少不平等的一项关键要求。正因如此，联合国（2015）将实现人人获得负担得起、可靠、可持续和现代能源的目标，纳入其2030年可持续发展议程核心的可持续发展目标之中。

能源可及性并没有唯一且得到广泛认同的定义（International Energy Agency 2017）。一般而言，它指家庭在电器使用和清洁烹饪需求方面获得最低水平的现代能源。然而，围绕这些最低水平的量化及其测量，激烈争论仍在继续（Bhatia and Angelou 2015; Nussbaumer et al. 2012; Pachauri 2011）。最广泛使用的电力和清洁烹饪解决方案可及性指标，是获得每种能源服务的国家人口比例。然而，这一测量方法受到诸多批评，因为它本质上受限于高度聚合和单维性。该方法忽视了供应可靠性以及名义上获得能源之后的实际使用等关键问题（Falchetta et al. 2020）。这些讨论推动了测量方案的建立，例如世界银行多层级框架（Multi-Tier Framework），适合提供能源可及性的多维指标（Bhatia and Angelou 2015）。这些框架提出的关键论点之一是，能源可及性与能源贫困并非互斥。同时，能源可及性不是一个静态概念，而应被视为沿着“阶梯”演进的动态过程（Bensch et al. 2017; Chattopadhyay et al. 2015; Grimm et al. 2016; Monyei et al. 2018）。在这一过程中，不同的技术和解决方案逐步取代原有技术和方案，提供更大功率并支持更多电器和用途。尽管如此，由于全国层面的可及水平指标被广泛使用，本章仍大量参考这些指标。不过，我们虽知其固有局限，但能更好刻画能源可及性多维特征的概念和指标仍是讨论的核心。

全球仍有8.4亿人无法获得电力，29亿人无法获得清洁烹饪设施。过去十年，该领域已作出巨大努力，全球电气化水平从2010年的83%升至2017年的89%。正如国际能源署、国际可再生能源署和联合国统计司（2019）所强调的，中亚和南亚的电气化工作尤为成功，2017年该地区91%的人口获得了电力。拉丁美洲和加勒比地区以及东亚和东南亚的可及水平升至98%。在无电人口最多的20个国家中，印度、孟加拉国、肯尼亚和缅甸取得的进展最为显著。撒哈拉以南非洲仍是可及性缺口最大的地区：这里约有5.7亿人——超过总人口的一半——无法获得电力。在电气化水平最低的20个国家中，该大陆占15个（图28.1）。

迄今为止，实现普遍清洁烹饪的进展慢于电气化的推进。全球获得清洁烹饪燃料和技术的人口比例从2010年的57%升至2017年的61%。撒哈拉以南非洲、中亚和南亚以及东亚和东南亚占无清洁烹饪可及人口的大多数（图28.2）。在撒哈拉以南非洲，强劲的人口增长势头超过清洁烹饪可及性的改善速度，导致无法获得清洁烹饪的人数持续上升。整个非洲大陆上，无法获得清洁烹饪的人口从2010年的不足7.5亿增至2017年的约9亿（International Energy Agency et al. 2019）。同一时期，亚洲相对于人口增长则取得了显著进展。这一结果

#fig-image("28.1", [2017年获得电力的人口比例。（来源：国际能源署等，《跟踪可持续发展目标7：2019年能源进展报告》。版权所有）], "/figures/fig_28_28_1.svg", w: 88%)

#fig-image("28.2", [2017年获得清洁烹饪燃料和技术的人口比例。（来源：国际能源署等，《跟踪可持续发展目标7：2019年能源进展报告》。版权所有）], "/figures/fig_28_28_2.svg", w: 88%)

是通过多种因各国国情而异的策略实现的（例如，印度推广液化石油气（LPG），或中国建设天然气管道）。全球范围内，这一挑战呈现显著的城乡分化：城市地区获得清洁烹饪燃料和技术的水平为83%，而农村地区仅为34%。

实现电力和清洁烹饪的普遍可及，将极大改善当前缺乏可及性人口的生活水平并提升其经济前景。电气化的案例说明了能源可及性缺乏如何成为社会经济发展的主要绊脚石。任何发达国家都将保障电力获取以促进经济发展列为其关键优先事项之一。电力可及对于改善健康状况、提高生产率、增强整体经济竞争力，并最终促进经济增长和减贫至关重要。实证研究表明，扩大电力可及确实增加了用于创收活动的时间（Bernard 2010; Bos et al. 2018; Rathi and Vermaak 2017; Van de Walle et al. 2013），尤其是在农业部门之外。电气化还增加了制造业企业数量、其生产率和收入（Bonan et al. 2017）。此外，电力可及对包括制冷和灌溉在内的适应目的的重要性日益上升，因为巧合的是，缺乏电力可及的地区也正是预计未来几十年因人为气候变化而经历最大幅度升温的地区（Byers et al. 2018）。

清洁烹饪的案例说明了能源可及性挑战的社会属性。在发展中国家，妇女和儿童常常负责拾柴，据估计这项活动平均每天需要一个半小时（International Energy Agency 2017）。这些时间本可用于教育或生产性活动，并支持妇女赋权。此外，全球每年约有380万人因这些烹饪做法产生的室内空气污染所致疾病而过早死亡（Amegah and Jaakkola 2016）。由于妇女和儿童在室内停留的时间更长，他们首当其冲成为这一现象的受害者（Rumchev et al. 2007）。实证研究清楚表明，扩大清洁烹饪可及性将降低这一过早死亡人数，改善最弱势群体的生活条件，并带来显著的经济协同效益（Rosenthal et al. 2018）。

本章讨论为何迄今阻碍全球10亿人获得现代商业能源的主要障碍在根本上都具有经济性质。进而，本章探讨将能源可及性与技术、治理和融资方面联系起来的各种根源。尽管缺乏电力或清洁烹饪解决方案有若干共同原因，我们仍分别讨论二者，以突出每项服务背后的具体技术经济问题。这有助于有针对性地讨论实现现代能源普遍可及所需的关键经济政策工具和融资方式。

#heading(level: 3, outlined: true, bookmarked: true)[2 电力可及：经济问题]

#heading(level: 4, outlined: true, bookmarked: true)[2.1 发电、输电和配电基础设施扩建]

在存在电力可及性缺口的国家，发电能力往往有限。在运电厂还反复面临维护和燃料供应保障问题。因此，一部分国家需求仍未得到满足，配电企业被迫采取限电政策。这些动态导致并网用户反复面临供电可靠性问题。例如，世界银行报告称，2018年撒哈拉以南非洲的企业平均每月面临9次停电。这意味着，即使是被视为已电气化的家庭和企业，也未能受益于安全的能源获取。归根结底，在不扩大供应来源的情况下，电力可及规划者扩大用户基础（进而扩大国内需求）面临重大制约。

与此同时，国家输配电网络的范围和覆盖有限。现有基础设施通常将电厂与主要城市地区相连，而集中了大部分人口的大批农村居民点仍远离电网。基础设施供给的不平等造成了城乡电力可及水平严重失衡的局面（International Energy Agency et al. 2019）。这表明，通常报告的全国电气化水平掩盖了巨大差距，尤其是考虑到发展中国家的大部分人口生活在农村地区（World Bank 2018）。值得强调的是，能源可及性的不均衡扩展——包括各国国内的城乡差距和省际差距（Falchetta et al. 2020）——是明确政治选择的产物，即在特定地区定向投资和扩建基础设施，而这些选择未必符合效率标准。大量文献（Onyeji et al. 2012; Trotter 2016）强调了政治因素和地方制度在决定电气化路径方面的作用，尤其是同一国家不同地区之间可及性的不平等。此外，由于持续快速的城市化趋势，城市周边近郊地区正在出现显著的无电力可及人口热点。在这些地区，尽管地理上靠近现有变电站，但当地配电网络有时仍然缺失，或者居民根本无力支付并网费用。

发电能力不足或维护不善以及电网范围有限背后的主要经济根源包括：（i）发电设施可观的初始投资需求和运营成本。根据Enerdata（2016），非洲新建电厂的成本为：（i）水电2,000美元\/千瓦；（ii）开式和联合循环燃气轮机分别为1,112和1,290美元\/千瓦；（iii）燃煤电厂2,153美元\/千瓦；（iv）公用事业规模太阳能光伏（PV）电厂2,011美元\/千瓦；（v）太阳能聚光发电厂11,300美元\/千瓦；（vi）规模低于100 MW的风力发电厂2,450美元\/千瓦。经济发展（例如，2018年非洲和南亚年均分别为2.4%和6.8%）与人口增长（2018年非洲和南亚年均分别为2.7%和1.2%）共同推动电力需求急剧增长，这意味着需要大量新增装机容量。这反过来需要大量投资，而过去几十年由于下文讨论的原因，这些投资并未得到充分引导。（ii）运行成本的关键作用。电厂缺乏维护和老化的状况导致撒哈拉以南非洲25%的装机容量不可用（Findt et al. 2014）。为现有电厂供电所需燃料的供应安全是另一个问题。例如，尼日利亚的装机容量（超过10 GW，USAID 2019）在技术上足以满足当前国家需求，但由于管道损坏、地缘政治问题或价格波动造成的供应中断，这些容量未得到充分利用，从而难以为并网用户保障安全的电力供应（例如参见Occhiali and Falchetta 2018）。水电厂——在许多存在电力可及缺口的国家中是主要电力来源——也受到日益频繁和持久干旱期的制约，干旱迫使公用事业企业暂停发电或限制运行容量（Falchetta et al. 2019）。严重依赖煤炭的国家——如南非、印度和中国——正面临巨大的社会经济压力。例如，南非水资源短缺且反复遭遇干旱，这要求政府削减居民用水。这也是由于燃煤电厂冷却水需求量很大（van Vliet et al. 2016）。在亚洲，由于燃煤对公共健康产生的社会影响，燃煤被视为成本日益高昂。（iii）电网扩建成本高昂，从低压配电线路每公里3000美元到高压输电线路每公里30,000美元不等，这反过来意味着每新增一个接入国家电网的家庭平均需要1500美元（Rosnes and Vennemo 2009）。考虑到中央规划者面临高贴现率（撒哈拉以南非洲中期政府债券平均收益率为15%），资本成本因而很高，这些成本就更难以承受。这当然会抑制长期基础设施投资。（iv）人口分散——尤其是在农村地区——导致人口密度低（例如，撒哈拉以南非洲平均为51人\/平方千米，而印度为455人\/平方千米；印度的大部分接电是通过直接接入国家电网实现的）。低人口密度往往使投资在经济上不具盈利性。（v）新用户支付能力低且短期消费量低（Blimpo and Cosgrove-Davies 2019; Jacome et al. 2019; Taneja 2018），二者共同导致国家公用事业企业无法收回将新家庭接入国家电网所需的大量初始投资。

近年来，已开发出若干决策支持工具，用于优化电力可及规划、量化所需投资，并确定将电力可及性带给每个具体居民点的最优技术解决方案。这些工具利用人口居民点、现有能源基础设施以及电力供应选项的潜力和成本的地理空间数据。一般而言，最低成本电气化工具会对每个居民点进行优化，即在当地人口、基础设施、地理、电力需求来源和发电潜力等因素约束下，寻找当地供电成本最低的技术。电气化建模工具尤其具有洞察力，因为它们能够呈现并可视化一条技术经济边界，用以区分采用基于电网的解决方案还是分散式解决方案能更高效地实现政策制定者所定可及目标的区域。图28.3展示了OnSSET地理空间电气化工具针对撒哈拉以南非洲的输出示例（Mentis et al. 2017），其中颜色标明每个区域最高效的技术，而

#fig-image("28.3", [地理空间电气化模型的输出示例。（来源：Mentis et al. 2017）], "/figures/fig_28_28_3.svg", w: 88%)

黑线表示当前输电网络。例如，结果表明，在大多数远离电网的地区，基于太阳能光伏的解决方案是最低成本电气化选项，而且不同地区通过开发微型电网或安装家庭级基础设施能更高效地实现电气化。因此，当获得关于居民部门和生产性用途潜在需求的可靠数据时，电气化工具可以就电气化计划设计与实施的当地技术经济方面为政策制定者提供信息。

#heading(level: 4, outlined: true, bookmarked: true)[2.2 国家公用事业企业的预算赤字与补贴改革]

在公用事业企业为促进电气化进程而采取的众多经济政策措施中，有两个方面至关重要：定价（Kojima and Trimble 2016）和补贴方案（IMF 2013; Vagliasindi 2012）。

定价方案决定了以下三者之间的关系：（i）家庭层面的可支配收入；（ii）支付电费的能力；以及（iii）公用事业企业收回成本并实现正预算平衡的能力。从历史上看，电价分为：（a）一次性接入费；（b）年度服务费；以及（c）所消费电力的单位（边际）成本。显然，组成部分（a）和（b）是家庭层面提高当地电力可及水平所面临的最大前期障碍。受信贷约束的家庭需要有选择能够分期支付这些初始费用，或通过适当补贴获得免除。

传统上，电力系统通过国家公用事业企业的投资来发展，这些企业通过出售大型电厂生产的电力来维持稳健的资产负债表。收益是电网基础设施扩建和强化以及新增装机容量的主要融资来源，而且在许多市场中，这些收益使公用事业企业能够从独立发电商（IPPs）购电。

至关重要的是，电力的边际成本是决定家庭长期最终用电量的关键运行成本。因此，电力公司一直力求将电价保持在尽可能低的水平，结果造成巨额预算赤字。图28.4比较了撒哈拉以南非洲国家电力公司的供电成本（资本与运营成本）与实收电费。该图显示，大多数电力公司每年都需要政府财政支持，从而不断推高国家债务。

造成赤字的主要原因包括显著的输电、配电和电费收缴损失，人员冗余，以及最关键的、设计不当的用户补贴，后者导致电价过低。特别是，价格补贴的普遍性意味着需要大量公共支出，以维持所有并网家庭的消费，甚至包括那些并未受到信贷约束的家庭。普遍性能源补贴数十年来在发展中国家盛行，却并不公平，因为它们主要惠及

#fig-image("28.4", [撒哈拉以南非洲国家电力公司：2014年供电成本与所收取现金比较（美元\/已计费千瓦时）。（来源：Kojima and Trimble 2016）], "/figures/fig_28_28_4.png", w: 72%)

高收入群体，因为他们消费最多（Vagliasindi 2012）。这类补贴还具有累退性，因为通过国家电网获得电力高度偏向高收入群体。其次，普遍性电能补贴对能源系统发展极为不利。事实上，这类补贴抑制了对能源部门的维护和投资，使能源短缺和低普及率长期持续。只有当补贴以降低接网费用、激励新增国家电网接入为目标，而不是降低用户消费电力的边际价格时，才算设计有效。巨额预算赤字反过来又产生不利影响，削弱电力公司投资新基础设施和新增接网以改善电力可及性的能力。总体而言，与预算赤字相关的因素共同构成了国家电网扩张有限、进而电力可及性不足的重要并发原因。

如今，新的、“更智能的”定价与政策范式正在展现替代传统补贴模式的成功方案。数字技术能够自动、近乎实时地监测每个用户的消费水平。这使家庭之间及其消费档次之间能够实行差异化定价结构。这些方法既能通过对未受收入约束的高消费家庭收取显著更高的电价来实现有效的交叉补贴，也能重新平衡电力公司的赤字。

#heading(level: 4, outlined: true, bookmarked: true)[2.3 投资吸引力与私人资本]

从历史上看，电力供应基础设施——包括装机容量以及输配电网——缺乏的根本原因，是发展中国家电力部门私人投资不足。由于宏观经济、政治和货币不稳定，当地资本的借贷成本极高，中期政府债券收益率往往超过15%，相比之下，截至2020年美国为1.8%，德国甚至仅为0.3%。

独立发电商（IPPs）是新兴国家电力部门发展的关键参与者，因为它们发挥补充作用，并在迈向竞争性电力供应市场的过程中逐步替代国家电力公司的角色。这是因为电气化投资具有不均衡性，需要大量前期资本，而发展中国家公共资金因在紧张预算约束下还需满足众多其他优先事项而无力承担。大量文献指出，那些政策、制度和总体投资环境能够吸引IPPs的国家，其电力可及性水平改善也最为显著（Eberhard et al. 2017b, 2018; Eberhard and Gratwick 2011）。肯尼亚和南非是过去十年最突出的两个例子。

另一方面，被投资者列为不安全且缺乏私人电力和基础设施供应商监管框架的国家（可持续能源监管指标数据库RISE（2017）提供了很好的参考），历来难以扩大电力可及性和国内供应能力。最近，国际捐助方、银行等金融机构以及关键的中国国有企业，甚至向这些国家提供了大量投资，尽管规模小于监管框架更合适的国家。如图28.5所示，中国发挥了重要作用。过去十年间，中国已成为撒哈拉以南非洲发电基础设施的第一大投资来源（Eberhard et al. 2017a）。

#fig-image("28.5", [撒哈拉以南非洲发电基础设施投资流。（来源：Eberhard et al. 2017a）], "/figures/fig_28_28_5.svg", w: 88%)

根据国际能源署（2016），中国公司（其中90%为国有企业）在2010年至2015年间占撒哈拉以南非洲新增发电装机容量的30%，五年间总投资约130亿美元。2010年至2020年，中国承包商已建成或已签约建设撒哈拉以南非洲17 GW的发电装机容量，相当于现有已安装装机容量的10%。迄今为止，这些项目覆盖该地区54个国家中的至少37个。

#heading(level: 4, outlined: true, bookmarked: true)[2.4 家庭的支付能力、接网费用与新型支付方案]

电力可及性的障碍不仅来自供应侧，也与受收入约束的家庭无力支付有关。该问题涉及多个维度，而所有这些维度都可以通过适当的政策设计加以解决。

(i) 第一个问题涉及国家电力公司对新接入国家主干电网收取的费用，传统上这些费用一次性收取，金额高于大多数家庭的月收入（参见表28.1）。(ii) 第二个方面涉及运行成本，即电价，以及国家电力公司定期收缴电费的能力。

#tab-block("28.1", [部分国家的接网费用与电力可及水平], [
  #set par(first-line-indent: 0pt, justify: false, leading: 0.68em)
  #set text(size: 8.5pt)
  #table(
    columns: (1.15fr, 1.19fr, 0.82fr),
    inset: (x: 3.2pt, y: 2.6pt),
    align: (left + top, center + top, center + top),
    stroke: none,
    table.hline(stroke: 0.85pt),
    table.header([#text(weight: "bold")[国家]], [#text(weight: "bold")[每户接电费用]], [#text(weight: "bold")[电力普及率]]),
    table.hline(stroke: 0.45pt),
    [肯尼亚], [145 USD], [73%],
    [卢旺达], [350 USD], [43%],
    [坦桑尼亚], [300 USD], [33%],
    [赞比亚], [200 USD], [33%],
    [加纳], [35 USD], [84%],
    [埃塞俄比亚], [75 USD], [45%],
    [乌干达], [125 USD], [20%],
    [印度], [25 USD], [88%],
    [孟加拉国], [25 USD], [80%],
    [老挝], [100 USD], [94%],
    table.hline(stroke: 0.85pt),
  )
], note: [资料来源：Golumbeanu and Barnes（2013），国际能源署（2018）])

(iii) 第三个方面涉及国家电网供电的可靠性。频繁停电的不可靠供电可能促使家庭，尤其是小企业、医院和学校，购买备用发电机，这使消费者为享受电力服务承担双重成本，甚至可能使其决定不接入电网。例如，撒哈拉以南非洲与其他地区已获得电力供应的人口之间，用电水平存在巨大差异。例如，尼日利亚人均年用电量为140 kWh。相比之下，中国人均年用电量为4300 kWh，欧洲人为6000 kWh\/年，美国人为13,000 kWh\/年。更清楚地说，在许多撒哈拉以南非洲国家，人均年用电量仅为美国典型厨房中用于冷藏可乐瓶的冰箱年耗电量的十分之一。

扩大离网电气化可能比并网电力系统面临更大的融资挑战。投资于并网、公用事业规模项目对能源公司和投资者而言更为有利，因为高密度的电力需求能够保证更稳定的收入流。如果能够实施电力公司和能源补贴的合理改革，未来确保并网电力基础设施扩张的可融资性应不存在重大问题。更成问题的是，确保发展小电网和离网解决方案，以便为居住在农村地区、因地理限制或电网扩张缺乏商业可行性而无法被国家电网覆盖的人口提供电力。

近期出现了一种独立发电解决方案扩散的趋势，特别是采用即付即用商业模式的户用规模光伏组件（Mazzoni 2019）。几家公司——最初位于西非和东非——已将其商业模式转向移动支付，这对那些无力一次性支付系统费用或接网费用的潜在客户尤为适合（Bensch et al. 2018; Muchunku et al. 2018）。客户支付首付款后即可将系统带回家，并定期支付小额费用以维持系统运行，经过一定时间后最终成为设备所有者（表28.2）。太阳能家庭系统包括一块太阳能电池板、一个内置电池的充电控制器、一个手机充电器、若干用于其他电器的直流端口以及若干照明点。其近期发展使得接入越来越大功率的直流电器成为可能，例如冰箱、风扇、电视、笔记本电脑、小企业和农产品加工机械，甚至太阳能水泵（国际能源署2017）。图28.6展示了新兴数字化趋势下电力可及领域预期技术和服务的突破路线图。时间线分为三个维度，即按接入解决方案类型（国家电网、迷你电网或独立太阳能家庭系统）划分。

#tab-block("28.2", [在撒哈拉以南非洲运营的主要公司的即付即用太阳能家庭系统成本], [
  #set par(first-line-indent: 0pt, justify: false, leading: 0.68em)
  #set text(size: 8.5pt)
  #table(
    columns: (1.28fr, 1.46fr, 1.46fr, 1.64fr),
    inset: (x: 3.2pt, y: 2.6pt),
    align: (left + top, center + top, center + top, center + top),
    stroke: none,
    table.hline(stroke: 0.85pt),
    table.header([#text(weight: "bold")[公司]], [#text(weight: "bold")[提供的系统功率]], [#text(weight: "bold")[首付款]], [#text(weight: "bold")[每日分期付款]]),
    table.hline(stroke: 0.45pt),
    [M-KOPA], [8 W–20 W], [30–60 USD], [0.5–1 USD],
    [Mobisol], [80 W–200 W], [63–126 USD], [1–2 USD],
    [Fenix 国际], [10 W–34 W], [5–37 USD], [0.2–0.75 USD],
    table.hline(stroke: 0.85pt),
  )
], note: [资料来源：公司网站，2019年9月访问])

#fig-image("28.6", [若干发展预计将带来电力部门“跨越式”数字化转型。（来源：Mazzoni 2019）], "/figures/fig_28_28_6.png", w: 88%)

#heading(level: 3, outlined: true, bookmarked: true)[3 清洁烹饪可及性：经济问题]

#heading(level: 4, outlined: true, bookmarked: true)[3.1 现代烹饪燃料：缺乏基础设施与经济激励]

清洁烹饪挑战与电力可及性的一个关键区别在于，人可以没有电，但不能不做饭；严格来说，他们并不需要电力可及才能生存。因此，无法获得现代能源服务的人口会退而采用传统方式烹饪食物。全球有30个国家90%的人口依赖固体生物质进行日常烹饪，其中23个位于撒哈拉以南非洲（国际能源署2017）。全球至少有28亿人（Bonjour et al. 2013），即近四成的人，生活在这些条件下。

固体生物质包括薪柴——有时被制成木炭——以及农业残留物。这些燃料由大多数没有清洁烹饪解决方案的人口每天收集、购买和燃烧。与固体生物质相关的主要经济问题在于，在家庭或社区层面收集时，它具有很高的非市场化（因而为影子）成本。这些成本包括：(i) 收集木材所花时间的机会成本；(ii) 为获取燃料而砍伐树木的环境与资源价值；以及 (iii) 对健康的不利影响（Karekezi et al. 2006）。因此，尽管固体生物质存在影子价格，但这一价格往往没有被明确说明或在市场上体现，这使个人难以将其与清洁烹饪解决方案的市场价格进行比较。从这个意义上说，建立和监管当地木炭与薪柴市场，有助于提供固体生物质真实成本的信号。然而，只有当批发商的生产活动受到监管以减少环境损害（例如森林砍伐和土地利用退化）时，这才可能实现。此外，要使固体生物质的真实成本显现，就不能在家庭层面剥削无酬的儿童和女性劳动；否则，即便存在正式市场，也可能激励家庭自行获取生物质。

向现代烹饪燃料转型是比电气化更大的经济挑战，因为无论考虑何种燃料或能源载体，现代烹饪燃料的边际运输成本都大大高于为家庭提供基本电力可及的成本。例如，建设天然气输送网络——欧洲和北美大部分地区最流行的解决方案——据估计（能源监管机构合作署2015），根据管道直径不同，成本在35万至100万美元\/千米之间。例如，将天然气从莫桑比克输送到南非的LL2 210千米管道，成本为165万美元\/千米（SASOL 2015），而高压输电电网为3万美元\/千米（Rosnes and Vennemo 2009）。

全球没有清洁烹饪可及性的人口大部分集中在气候温暖、无需住宅供暖的地区；在非赤道国家，住宅供暖是家庭天然气消费的首要来源，因而也是电力公司收入的首要来源。与此同时，以固体生物质烹饪的家庭属于人口中收入约束最强的群体。即便在城市和城郊地区，大多数城市聚落的横向且往往非正规的扩张，也使天然气配送管道的发展成本高昂且风险较大。因此，至少在中期内，显然缺乏进行此类大规模固定基础设施投资的经济激励。

因此，必须考虑管道天然气的替代模式。最常被考虑且至少在一些国家正在实施的方案，是发展液化石油气（LPG）配送网络：用卡车将气瓶运送到末端分布的取气点，家庭可在这些取气点购买零售规模的燃料。值得注意的是，LPG是少数能够达到世界卫生组织室内污染标准的烹饪燃料之一，多项研究也指出其适合发展中国家烹饪使用。国际能源署估计，到2030年将不再使用固体生物质的人口中，约90%将转向LPG。

然而，特别是对农村用户而言，由于道路基础设施差以及人口居住在偏远、低密度农村地区，配送困难很可能仍是更广泛采用的主要障碍（Van Leeuwen et al. 2017）。将LPG从生产地或进口站配送到单个用户，需要对加压气体进行谨慎处理、储存和运输。显然，出于安全原因，例如由未受过培训的人员处理加压气瓶，这类供应链不能临时拼凑。

尽管LPG的单位能源成本低于传统烹饪燃料，但首个气瓶和LPG炉灶的前期成本构成了很高的进入壁垒。愿意放弃固体生物质或煤油的消费者往往缺乏足够的可支配现金。运输通常也是一个额外问题：对于居住在远离配送点的农村家庭而言，搬运沉重气瓶颇具挑战。这是由于偏远地区乃至一些城市中心的配送网络不完善。另一个障碍是缺乏政府补贴，再加上缺乏适当的供应链，这些都阻碍了LPG的采用。从经济角度看，政策设计在向更清洁烹饪燃料转型中也至关重要。塞内加尔在LPG方面的经验具有代表性：得益于最初以高额补贴为基础的战略，LPG在城市用户中的份额达到约70%。然而，政府一旦决定取消补贴，消费量便大幅下降。下一节将阐述这种逆转背后的一些经济原因。印度也出现了相关趋势：超过7000万贫困妇女根据一项政府计划获得了免费LPG炉灶。然而，这并未伴随LPG销量的增长，表明由于计划实施过程中配套激励不足，LPG可及性并未促使人们完全放弃使用高污染固体燃料（Kar et al. 2019）。

#heading(level: 4, outlined: true, bookmarked: true)[3.2 短期与长期的互补烹饪解决方案]

如果目标还要让农村用户用上LPG烹饪，成功的最关键要素将是一方面存在覆盖广泛的LPG价值链，另一方面是面向贫困人口的定向交叉补贴是否有效。更智能的支付方式仍有可能帮助加快LPG配送的可及性（就像太阳能灯正在发生的那样）——既可以作为纯粹市场驱动的解决方案，也可以与补贴相结合。然而，迄今为止，这一方案的累积经验仍然有限（国际能源署2017）。

尽管存在这些问题，仍有大量证据表明，一旦LPG可获得且价格可负担，它就能满足客户需求，这一点并非无关紧要。例如，南非的经验表明，即便电力烹饪可及且廉价，（有补贴的）LPG烹饪也能扎根（Kimemia and Annegarn 2016）。与此同时，在固体生物质使用同样广泛的印度，经过数十年推广改良生物质炉灶却最终成效不佳后，LPG似乎促成了固体生物质消费下降的最初迹象（国际能源署2017）。

尽管液化石油气（LPG）市场已经出现，但相关估算（International Energy Agency 2017）表明，固体生物质烹饪在未来数十年内仍将是主要烹饪燃料。这既是因为覆盖偏远社区所需的毛细管式基础设施和市场发展，也是因为与当地传统和饮食习惯相关的行为因素。因此，在短期和中期，需要能够提高烹饪效率并最大限度减少健康危害暴露的解决方案。最可行且最常得到支持的解决方案是改良生物质炉灶，这类炉灶能够大幅提高燃料效率（Mehetre et al. 2017）。目前已采用多种方法来评定炉灶效率，特别是利用㶲分析（Colpan 2012）。

改良炉灶的采用在很大程度上受家庭收入影响，同时也受供应链稳健性和当地市场所提供设备类型的影响（Pattanayak et al. 2019）。经验证据表明，在缺乏针对阻碍采用的社会文化因素的具体政策时，技术弃用率很高（Okuthe and Akotsi 2014）。从经济角度看，改良炉灶具有显著的货币收益（烹饪同等数量食物所需的生物质更少）以及非市场化的经济收益——既体现在地方层面，也体现在全球层面。这些收益包括：由于室内空气污染暴露较低而带来的健康收益；收集或购买生物质所需时间减少、森林砍伐减少以及温室气体排放降低。经验证据显示，替代传统炉灶的折现（按12%）回收期可短至5个月（Rubab and Kandpal 1996；Suvarnakuta and Suwannakuta 2006），此后还将产生可观的燃料成本节约。因此，最大的经济障碍在于前期成本部分，必须通过量身定制的商业模式和补贴策略加以削减。与此同时，确保在最初采用后持续使用，需要克服社会和社区层面的障碍（Ruiz-Mercado et al. 2011）。

另一种清洁烹饪选择是电力。例如，电力已在南非城市地区的烹饪用途中得到广泛使用；在可负担性充足的前提下，它可能成为其他发展中国家未来烹饪能源组合中的关键载体。当然，与其他基本家庭用电相比，烹饪需要大得多的功率（Bhatia and Angelou 2015）和可靠供电。尽管如此，近年来太阳能光伏组件和电池储能成本的下降，正显著拉近这样一种可能性：将太阳能电力烹饪作为当前大量以固体生物质烹饪人口的最低成本方案加以推广（Batchelor et al. 2018）。

事实上，与近年来太阳能户用系统所呈现的情况类似，清洁烹饪市场也正在——尽管速度较慢——转向更具创新性、以私营部门为基础的商业模式。提供即用即付智能LPG阀门的公司已在一些国家（如肯尼亚和坦桑尼亚）开展业务。这些公司在气瓶上安装支持机器对机器（M2M）连接的智能计量表，以提供价格可负担的烹饪用LPG，并监测和支持其消费。该模式通过对设备实行租赁或分期付款，降低了进入门槛。

图28.7展示了智能清洁烹饪解决方案预计实现市场突破的时间线；电力烹饪目前仍相对落后，但未来数十年必将兴起，这也得益于它与电力可及性解决方案发展的强互补性——无论是独立式方案，还是通过连接微电网乃至国家电网的方案。

#fig-image("28.7", [预计若干发展将推动清洁烹饪可及性实现“跨越式”数字化转型。（来源：Mazzoni 2019）], "/figures/fig_28_28_7.svg", w: 96%)

#heading(level: 4, outlined: true, bookmarked: true)[3.3 燃料选择与行为障碍]

最后，在考察家庭烹饪燃料决策时（Poblete-Cazenave and Pachauri 2018），政策制定者必须考虑到，这未必是一个明确的、无摩擦的成本最小化决策，因为行为因素在发挥作用（Lewis Jessica J. and Pattanayak Subhrendu K. 2012；Sunil Malla Govinda and R Timilsina 2014）。这些因素与传统的烹饪习惯和食谱有关，也与所涉及的社会文化动态有关；从经济学的角度看，它们表明，构建该问题最合适的方法是将其视为不完全理性选择（Vigolo et al. 2018；Akintan et al. 2018）。

因此，旨在扩大现代烹饪燃料可及性的能源政策设计必须认识到，价格信号未必足以促使人们从固体生物质转向替代烹饪燃料。面向整个社区的支持性措施（Vulturius and Wanjiru 2017），尤其是与教育相关的措施，就是一个重要例子。

无论考虑何种技术，都会发现类似的障碍，即缺乏基础设施和能够促进其发展的适当政策。迄今为止，旨在实现清洁烹饪可及性现代化的政策在很大程度上仍不充分，而清洁烹饪普遍可及的挑战所受到的关注仍少于电气化。其原因之一是，创新的独立式技术（如太阳能或沼气灶具）尚未取得真正的市场突破，如今传统烹饪的替代方案与几十年前大体相同，最重要的是石油基燃料和电力。换言之，清洁烹饪的主要挑战仍然在于改善物流，并提高替代简陋炉灶的解决方案的可负担性和文化接受度。

#heading(level: 3, outlined: true, bookmarked: true)[4 结论：实现能源可及性]

#heading(level: 4, outlined: true, bookmarked: true)[4.1 能源可及性的经济问题]

要实现可持续发展目标7（SDG7）提出的到2030年确保人人普遍获得现代能源的目标，需要在不同层面加大努力。特别是，解决能源可及性缺乏的经济根源，是释放发展中国家社会发展与经济潜力的基本要求。在本章中，我们始终强调，仍然阻碍全球10亿人获得电力的主要障碍既包括基础设施方面，也包括政策方面。

#list-item([•], [第一，国家输配电网覆盖范围和覆盖程度有限，造成城乡电力可及水平严重失衡。加之发电能力不足，既难以通过建立新连接来扩大用户群体——因为这些新连接缺乏电力供应，也难以向已通电的家庭和企业保障可靠的电力供应。这种情况源于庞大的发电容量和电网扩建成本、投资者面临的高折现率，以及撒哈拉以南非洲人口的高度分散——该地区是受电力可及性不足影响最严重的区域，人口分散使投资在经济上无利可图。最后，新客户的支付能力低且短期消费量低，这两点共同导致国家电力公司无法收回为将新家庭接入国家电网而承担的大额前期投资。])

#list-item([•], [第二，存在大多数发展中国家的能源公用事业公司所面临的预算赤字问题。造成赤字的关键原因包括输配电损失和电费收缴损失巨大、人员冗余，以及最关键的——设计不当的用户补贴（例如普遍性能源补贴），这导致电价过低。])

#list-item([•], [第三，存在难以吸引投资的问题，尤其是私人投资（独立发电商，IPPs）和外国资本，这些投资本可有力促进发电、输电和配电能力提升，从而扩大电力可及性并增加电力使用。缺乏吸引力的原因在于宏观经济、政治和货币不稳定，这意味着当地资本成本极高。])

#list-item([•], [第四，涉及潜在客户的支付能力及相关前期障碍的问题，例如并网费，传统上以一次性总付方式征收，其金额高于大多数家庭的月收入。其他障碍包括运行成本，即电价，国家电力公司定期收缴电费的能力，以及国家电网供电的可靠性——当法律强制小企业、医院和学校购买备用发电机时，这会抑制新的并网连接。])

#list-item([•], [第五，人们认识到存在一个相关的政治经济维度，它取决于政治因素和地方机构在决定电气化路径中的作用。])

就保障清洁烹饪解决方案普遍可及的挑战而言，这一挑战更加严峻，原因既在于偏远社区替代固体生物质的结构性困难，也在于所涉及的行为方面。

#list-item([•], [第一，缺乏能够推动清洁烹饪解决方案普及的基础设施，其根本原因是缺乏经济激励，至少在以欧洲和北美所遵循的传统模式为参照时是如此。建设毛细管式天然气输送网络资本密集度很高，如果其唯一需求来源是烹饪，没有供暖需求且工业消费很少，那么根本不盈利。])

#list-item([•], [第二，固体生物质的影子成本和机会成本仍然是隐性的。家庭往往忽视收集薪柴所花费时间的机会成本、为获取燃料而砍伐树木的环境和资源价值，以及不利的健康影响。])

#list-item([•], [第三，与传统烹饪习惯和食谱以及所涉及的社会文化动态相关的行为障碍，使燃料选择问题成为一种不完全理性选择问题，其中的摩擦阻碍了经济上最优方案被采用。])

#heading(level: 4, outlined: true, bookmarked: true)[4.2 实现能源可及性的协调政策行动]

总体而言，需要一套协调的政策行动，以释放电力和清洁烹饪行动的协同效应（Hafner et al. 2018）。旨在到2030年实现能源普遍可及的综合政策行动尤其需要包括：(i) 技术解决方案的组合；(ii) 定价和补贴改革；(iii) 数字化和智能支付方案；(iv) 国际组织在撬动国际投资方面发挥强有力的作用；以及(v) 重视能源可及性与其它可持续发展目标之间的协同效应。下面我们详细回顾这些内容。

(i) 到2030年实现能源普遍可及需要技术解决方案的组合。电力规划涵盖关于发展国家电网连接、发展微电网或安装独立离网解决方案的决策。类似地，烹饪涵盖管道天然气（主要在高需求密度的城市地区，例如来自工业部门的需求）、罐装LPG、eCook（电烹饪，与电力可及性协同），或者在上述方案在中期内均不可行时采用改良生物质炉灶。在这两种情况下，用于评估每个居民点最优技术组合的建模工具对于为政策制定者和私营部门决策提供信息至关重要。(ii) 定价和补贴改革是电力与清洁烹饪解决方案可及性的关键有利条件。补贴是克服能源可及障碍的一种可能非常有效的政策工具。然而，政策制定者必须充分利用当今的数据收集和分析能力，尽可能精准地瞄准补贴对象，只提供给那些需要补贴且否则无力负担能源可及的家庭。每一美元花在补贴错误的家庭上，就是从能源可及投资中拿走的一美元。非常类似地，定价方案必须认识到国家内部客户的异质性，并设计成与不同收入群体的支付能力和支付意愿相匹配。如果定价改革得到有效实施，能源公用事业公司可以低于成本的价格向特定客户群体提供电力和清洁烹饪解决方案，同时保持资产负债表为正。(iii) 数字化和智能支付方案正开始作为新商业模式的推动者发挥更大作用，这些方案通过降低前期成本障碍使客户受益，同时确保提供服务的企业具备偿付能力并消除交易成本。数据收集与分析——例如关于能源使用习惯和支付模式的数据——可以变得更加广泛，从而改进规划。必须满足的一个必要条件是，这些信息在公共和私营部门之间共享。(iv) 国际组织在撬动国际资本流向发展中国家能源部门方面发挥关键作用。当一国的金融部门被认为不够稳定、无法在市场条件下吸引所需投资时，发展和援助银行的作用就是为私人投资者提供足够的担保。这是通过与各国政府谈判以及在公共基础设施融资中采取附加条件的方式实现的。(v) 能源可及项目的成本效益分析在所有情况下都可能存在向下偏差，因为能源可及投资与其他发展目标的实现存在很强的相互联系（Bos et al. 2018；McCollum et al. 2018；Nerini et al. 2018）。其中最关键的一个方面是能源可及性与气候变化减缓和适应目标之间的协同效应（Dagnachew et al. 2018）。特别是，已有研究表明，提供普遍电力可及对全球CO2排放影响很小（Calvin et al. 2016），而转向普遍清洁烹饪甚至会因显著的效率提升而意味着排放和能源需求下降（例如见 Rosenthal et al. 2018；Singh et al. 2017）。与此同时，提供能源可及性可以通过例如实现空气冷却和电信等手段，大幅提高适应能力。最后，从治理和融资的角度看，同时针对气候变化适应和能源可及的协同举措也能带来共同效益（参见 Chirambo 2018）。

但在实践中，如何在能源可及领域采取政策行动进行干预？从操作层面看，区分两个干预层次是合理的：(i) 释放投资的宏观层面改革；以及(ii) 促进可及性解决方案采用的微观层面干预。

在宏观层面，大规模投资是参与电气化进程的国内和国际政策制定者的主要责任。为此，需要若干协调一致的方案。这些包括：

(i) 确保宏观经济、汇率和政治稳定。这些是使一国被视为对私人资本——包括外国资本——具有有利环境的一阶必要条件；(ii) 通过竞争性程序而非直接谈判来引导基础设施投资（Ackah et al. 2017）。拍卖和招标程序已被证明在吸引IPPs方面特别有效，IPPs可以成为发电能力扩张的真正驱动力（Ackah et al. 2017；Kruger and Eberhard 2018），使公用事业公司能够专注于输配电网自然垄断的管理，而政府则负责行业治理。(iii) 在设计补贴时，确保补贴既不是普遍性的（即瞄准的人口群体过宽），也不是累退性的（即产生支持富人甚于穷人的逆向效应，因为富人更可能成为并网客户并消费更多电力），并且存在明确的长期融资战略。后一点尤其关键，必须避免出现问题。以塞内加尔的LPG补贴计划为例，最初LPG清洁烹饪迅速激增，但一旦公共补贴结束，就急剧回归固体生物质燃烧。(iv) 确保社会经济目标之间的协同效应得到充分利用。就能源可及规划而言，对具备eCook能力的电力可及性进行协同融资和补贴，就是一个相关例子（Pachauri et al. 2013）。(v) 鉴于挑战的规模之大，只有相关国家和国际公共与私营参与者（即公私合作，PPPs）的共同努力，才能提供全面的解决方案。发展中国家目前正在开展的许多倡议已经证明了这一点（Sovacool 2013）。PPP还包括能源可及领域公共和私营各方之间的数据交换，即安装微电网的公司与农村电气化机构之间的数据交换，从而实现最优的协同规划。国际组织可以发挥重要作用，方式是以利用这些公私合作为条件，确保融资和能力建设。

在微观层面（或地方层面），政策应足够灵活，以适应多样化的需求和障碍。正如本章所强调的，一些最重要的问题包括：

(i) 需要降低需求侧和供给侧的准入门槛，即同时减轻家庭的接网费用负担，并确保推广能源可及性解决方案的私营企业在所采用的商业模式和实施策略上拥有较大灵活性。(ii) 这意味着要充分挖掘数字技术的潜力，包括即付即用商业模式；这类模式大多依托移动电子银行运作，因而能与能源可及性形成强协同效应。(iii) 与此同时，如果行为宣传活动能就经济与健康效益提供有力证据，那么在推动弃用固体生物质方面可尤为有效。活动应针对妇女等特定群体。不过，这些活动也应认识到传统（食谱和口味）的作用，否则可能适得其反。(iv) 固体生物质烹饪问题没有灵丹妙药。虽然情景建模一致认为，到2030年无法实现全面转向LPG或电炊具（eCook），但改良生物质炉灶、LPG和eCook的有效组合在中期可作为一项联合战略，极为有效地大幅减少室内空气污染、减少森林砍伐，并使家庭无需自行收集薪柴。(v) 为准确评估能源可及性解决方案，需要在地方层面开展数据收集与分析。还必须考虑农业和创业企业等生产性部门产生的能源需求组成部分，因为若为这些部门提供充足的能源供应，它们就能推动地方社会经济发展和就业。忽视这些能源需求来源可能只能部分解决能源可及性问题，使能源贫困持续存在。

#refs-heading()

#ref-entry[Ackah, I., Opoku, F. A., & Suleman, S. (2017). To Toss a Coin or Shake a Hand: An Overview of Renewable Energy Interventions and Procurement in selected African Countries. MPRA Paper 77489]

#ref-entry[Agency for the Cooperation of Energy Regulators. (2015). Report on unit investment cost indicators and corresponding reference values for electricity and gas infrastructure: Electricity infrastructure. http:\/\/www.acer.europa.eu\/Official\_documents\/Acts\_ of\_the\_Agency\/Publication\/UICReport-Electricityinfrastructure.pdf]

#ref-entry[Akintan, O., Jewitt, S., & Clifford, M. (2018). Culture, tradition, and taboo: Understanding the social shaping of fuel choices and cooking practices in Nigeria. Energy Research & Social Science, 40, 14–22.]

#ref-entry[Amegah, A. K., & Jaakkola, J. J. (2016). Household air pollution and the sustainable development goals. Bulletin of the World Health Organization, 94(3), 215.]

#ref-entry[Batchelor, S., Brown, E., Leary, J., Scott, N., Alsop, A., & Leach, M. (2018). Solar electric cooking in Africa: Where will the transition happen first? Energy Research & Social Science, 40, 257–272. https:\/\/doi.org\/10.1016\/j.erss.2018.01.019]

#ref-entry[Bensch, G., Grimm, M., Huppertz, M., Langbein, J., & Peters, J. (2018). Are promotion programs needed to establish off-grid solar energy markets? Evidence from rural Burkina Faso. Renewable and Sustainable Energy Reviews, 90, 1060–1068.]

#ref-entry[Bensch, G., Peters, J., & Sievert, M. (2017). The lighting transition in rural Africa— From kerosene to battery-powered LED and the emerging disposal problem. Energy for Sustainable Development, 39, 13–20.]

#ref-entry[Bernard, T. (2010). Impact analysis of rural electrification projects in Sub-Saharan Africa. The World Bank Research Observer, 27(1 (February 2012)), 33–51.]

#ref-entry[Bhatia, M., & Angelou, N. (2015). Beyond connections: Energy access redefined. World Bank.]

#ref-entry[Blimpo, M. P., & Cosgrove-Davies, M. (2019). Electricity Access in Sub-Saharan Africa: Uptake, Reliability, and Complementary Factors for Economic Impact. World Bank Publications.]

#ref-entry[Bonan, J., Pareglio, S., & Tavoni, M. (2017). Access to modern energy: A review of barriers, drivers and impacts. Environment and Development Economics, 22(5), 491–516.]

#ref-entry[Bonjour, S., Adair-Rohani, H., Wolf, J., Bruce, N. G., Mehta, S., Prüss-Ustün, A., Lahiff, M., Rehfuess, E. A., Mishra, V., & Smith, K. R. (2013). Solid fuel use for household cooking: Country and regional estimates for 1980–2010. Environmental Health Perspectives, 121(7), 784–790.]

#ref-entry[Bos, K., Chaplin, D., & Mamun, A. (2018). Benefits and challenges of expanding grid electricity in Africa: A review of rigorous evidence on household impacts in developing countries. Energy for Sustainable Development, 44, 64–77.]

#ref-entry[Byers, E., Gidden, M., Leclère, D., Balkovic, J., Burek, P., Ebi, K., Greve, P., Grey, D., Havlik, P., Hillers, A., & others. (2018). Global exposure and vulnerability to multisector development and climate change hotspots. Environmental Research Letters, 13(5), 055012.]

#ref-entry[Calvin, K., Pachauri, S., De Cian, E., & Mouratiadou, I. (2016). The effect of African growth on future global energy, emissions, and regional development. Climatic Change, 136(1), 109–125. https:\/\/doi.org\/10.1007\/s10584-013-0964-4]

#ref-entry[Chattopadhyay, D., Bazilian, M., & Lilienthal, P. (2015). More power, less cost: Transitioning up the solar energy ladder from home systems to mini-grids. The Electricity Journal, 28(3), 41–50.]

#ref-entry[Chirambo, D. (2018). Towards the achievement of SDG 7 in sub-Saharan Africa: Creating synergies between Power Africa, Sustainable Energy for All and climate finance in-order to achieve universal energy access before 2030. Renewable and Sustainable Energy Reviews, 94, 600–608.]

#ref-entry[Colpan, C. O. (2012). Exergy analysis of an integrated two–stage biomass gasifier and Solid Oxide Fuel Cell system. International Journal of Exergy, 10(1), 61–76.]

#ref-entry[Dagnachew, A. G., Lucas, P. L., Hof, A. F., & van Vuuren, D. P. (2018). Trade-offs and synergies between universal electricity access and climate change mitigation in Sub- Saharan Africa. Energy Policy, 114, 355–366. https:\/\/doi.org\/10.1016\/j. enpol.2017.12.023]

#ref-entry[Eberhard, A., Gratwick, K., & Kariuki, L. (2018). Kenya’s lessons from two decades of experience with independent power producers. Utilities Policy, 52, 37–49.]

#ref-entry[Eberhard, A., Gratwick, K., Morella, E., & Antmann, P. (2017a). Accelerating investments in power in sub-Saharan Africa. Nature Energy, 2, 17005.]

#ref-entry[Eberhard, A., Gratwick, K., Morella, E., & Antmann, P. (2017b). Independent Power Projects in Sub-Saharan Africa: Investment trends and policy lessons. Energy Policy, 108, 390–424.]

#ref-entry[Eberhard, A., & Gratwick, K. N. (2011). IPPs in Sub-Saharan Africa: Determinants of success. Energy Policy, 39(9), 5541–5549.]

#ref-entry[Enerdata. (2016). Study of the Cost of Electricity Projects in Africa For the African Development Bank.]

#ref-entry[Falchetta, G., Gernaat, D. E. H. J., Hunt, J., & Sterl, S. (2019). Hydropower dependency and climate change in sub-Saharan Africa: A nexus framework and evidencebased review. Journal of Cleaner Production, 231, 1399–1417. https:\/\/doi. org\/10.1016\/j.jclepro.2019.05.263]

#ref-entry[Falchetta, G., Pachauri, S., Byers, Edward, Danylo, Olha, & Parkinson, Simon. (2020). Satellite observations reveal inequalities in the progress and effectiveness of recent electrification in sub-Saharan Africa. One Earth.]

#ref-entry[Findt, K., Scott, D. B., & Lindfeld, C. (2014). Sub-Saharan Africa Power Outlook 2014. KPMG Africa.]

#ref-entry[Fouquet, R. (2016). Path dependence in energy systems and economic development. Nature Energy, 1, 16098.]

#ref-entry[Golumbeanu, R., & Barnes, D. (2013). Connection charges and electricity access in sub- Saharan Africa. The World Bank.]

#ref-entry[Grimm, M., Munyehirwe, A., Peters, J., & Sievert, M. (2016). A first step up the energy ladder? Low cost solar kits and household’s welfare in rural Rwanda. The World Bank.]

#ref-entry[Hafner, M., Tagliapietra, S., & de Strasser, L. (2018). Energy Investments for Africa’s Energy Transition. In Energy in Africa (pp. 77–96). Springer.]

#ref-entry[IEA. (2017). WEO 2017 Special Report: Energy Access Outlook. International Energy Agency. https:\/\/www.iea.org\/publications\/freepublications\/publication\/weo-2017special-report-energy-access-outlook.html]

#ref-entry[IEA. (2018). World Energy Outlook 2018. https:\/\/www.iea.org\/weo2018\/]

#ref-entry[IEA, IRENA, & United Nations Statistics Division. (2019). Tracking SDG7: The Energy Progress Report 2019.]

#ref-entry[IMF. (2013, May 13). Reforming Energy Subsidies is Critical for Realizing Africa’s Growth Potential. ID4D. https:\/\/ideas4development.org\/en\/reforming-energysubsidies-is-critical-for-realizing-africas-growth-potential\/]

#ref-entry[International Energy Agency. (2016). Boosting the Power Sector in Sub-Saharan Africa. https:\/\/www.oecd-ilibrary.org\/content\/publication\/9789264262706-en]

#ref-entry[International Energy Agency. (2017). Energy Access Outlook (World Energy Outlook Special Report). https:\/\/www.iea.org\/publications\/freepublications\/publication\/ weo-2017-special-report-energy-access-outlook.html]

#ref-entry[Jacome, V., Klugman, N., Wolfram, C., Grunfeld, B., Callaway, D., & Ray, I. (2019). Power quality and modern energy for all. Proceedings of the National Academy of Sciences, 116(33), 16308–16313.]

#ref-entry[Kar, A., Pachauri, S., Bailis, R., & Zerriffi, H. (2019). Using sales data to assess cooking gas adoption and the impact of India’s Ujjwala programme in rural Karnataka. Nature Energy, 4(9), 806–814.]

#ref-entry[Karekezi, S., Lata, K., & Coelho, S. T. (2006). Traditional biomass energy: Improving its use and moving to modern energy use. Renewable Energy—A Global Review of Technologies, Policies and Markets, 1, 231–261.]

#ref-entry[Kimemia, D., & Annegarn, H. (2016). Domestic LPG interventions in South Africa: Challenges and lessons. Energy Policy, 93, 150–156.]

#ref-entry[Kojima, M., & Trimble, C. (2016). Making power affordable for Africa and viable for its utilities. World Bank, Washington, DC. https:\/\/openknowledge.worldbank. org\/handle\/10986\/25091]

#ref-entry[Kruger, W., & Eberhard, A. (2018). Renewable energy auctions in sub-Saharan Africa: Comparing the South African, Ugandan, and Zambian Programs. Wiley Interdisciplinary Reviews: Energy and Environment, 7(4), e295.]

#ref-entry[Lewis Jessica J., & Pattanayak Subhrendu K. (2012). Who Adopts Improved Fuels and Cookstoves? A Systematic Review. Environmental Health Perspectives, 120(5), 637–645. https:\/\/doi.org\/10.1289\/ehp.1104194]

#ref-entry[Mazzoni, D. (2019). Digitalization for Energy Access in Sub-Saharan Africa: Challenges, Opportunities and Potential Business Models. 2198-2019–1357, 61.]

#ref-entry[McCollum, D. L., Echeverri, L. G., Busch, S., Pachauri, S., Parkinson, S., Rogelj, J., Krey, V., Minx, J. C., Nilsson, M. and, Stevance, A.-S., & others. (2018). Connecting the sustainable development goals by their energy inter-linkages. Environmental Research Letters, 13(3), 033006.]

#ref-entry[Mehetre, S. A., Panwar, N. L., Sharma, D., & Kumar, H. (2017). Improved biomass cookstoves for sustainable development: A review. Renewable and Sustainable Energy Reviews, 73, 672–687. https:\/\/doi.org\/10.1016\/j.rser.2017.01.150]

#ref-entry[Mentis, D., Howells, M., Rogner, H., Korkovelos, A., Arderne, C., Zepeda, E., Siyal, S., Taliotis, C., Bazilian, M., & de Roo, A. (2017). Lighting the World: The first application of an open source, spatial electrification tool (OnSSET) on Sub-Saharan Africa. Environmental Research Letters, 12(8), 085003.]

#ref-entry[Monyei, C. G., Jenkins, K., Serestina, V., & Adewumi, A. O. (2018). Examining energy sufficiency and energy mobility in the global south through the energy justice framework. Energy Policy, 119, 68–76.]

#ref-entry[Muchunku, C., Ulsrud, K., Palit, D., & Jonker-Klunne, W. (2018). Diffusion of solar PV in East Africa: What can be learned from private sector delivery models? Wiley Interdisciplinary Reviews: Energy and Environment, 7(3), e282. https:\/\/doi. org\/10.1002\/wene.282]

#ref-entry[Nerini, F. F., Tomei, J., To, L. S., Bisaga, I., Parikh, P., Black, M., Borrion, A., Spataru, C., Broto, V. C., & Anandarajah, G. (2018). Mapping synergies and trade-offs between energy and the Sustainable Development Goals. Nature Energy, 3(1), 10.]

#ref-entry[Nussbaumer, P., Bazilian, M., & Modi, V. (2012). Measuring energy poverty: Focusing on what matters. Renewable and Sustainable Energy Reviews, 16(1), 231–243.]

#ref-entry[Occhiali, G., & Falchetta, G. (2018). The Changing Role of Natural Gas in Nigeria. FEEM Working Paper.]

#ref-entry[Okuthe, I. K., & Akotsi, E. N. (2014). Adoptions of improved biomass cook stoves by households: An example from Homabay County. International Journal of Humanities and Social Science, 4(9 (1)), 191–206.]

#ref-entry[Onyeji, I., Bazilian, M., & Nussbaumer, P. (2012). Contextualizing electricity access in sub-Saharan Africa. Energy for Sustainable Development, 16(4), 520–527.]

#ref-entry[Pachauri, S. (2011). Reaching an international consensus on defining modern energy access. Current Opinion in Environmental Sustainability, 3(4), 235–240.]

#ref-entry[Pachauri, S., van Ruijven, B. J., Nagai, Y., Riahi, K., van Vuuren, D. P., Brew-Hammond, A., & Nakicenovic, N. (2013). Pathways to achieve universal household access to modern energy by 2030. Environmental Research Letters, 8(2), 024015.]

#ref-entry[Pattanayak, S. K., Jeuland, M., Lewis, J. J., Usmani, F., Brooks, N., Bhojvaid, V., Kar, A., Lipinski, L., Morrison, L., Patange, O., Ramanathan, N., Rehman, I. H., Thadani, R., Vora, M., & Ramanathan, V. (2019). Experimental evidence on promotion of electric and improved biomass cookstoves. Proceedings of the National Academy of Sciences, 116(27), 13282–13287. https:\/\/doi.org\/10.1073\/pnas.1808827116]

#ref-entry[Poblete-Cazenave, M., & Pachauri, S. (2018). A structural model of cooking fuel choices in developing countries. Energy Economics, 75, 449–463. https:\/\/doi. org\/10.1016\/j.eneco.2018.09.003]

#ref-entry[Rathi, S. S., & Vermaak, C. (2017). The impacts of rural electrification on labour market outcomes in developing countries: Evidence from India and South Africa. Paper Presented at the ESSA 2017 BIENNIAL CONFERENCE, RHODES UNIVERSITY, GRAHAMSTOWN. https:\/\/2017.essa.org.za\/fullpaper\/essa\_3565.pdf]

#ref-entry[RISE. (2017). RISE Renewable Indicators for Sustainable Energy. http:\/\/rise. esmap.org\/]

#ref-entry[Rosenthal, J., Quinn, A., Grieshop, A. P., Pillarisetti, A., & Glass, R. I. (2018). Clean cooking and the SDGs: Integrated analytical approaches to guide energy interventions for health and environment goals. Energy for Sustainable Development, 42, 152–159. https:\/\/doi.org\/10.1016\/j.esd.2017.11.003]

#ref-entry[Rosnes, O., & Vennemo, H. (2009). Powering up: Costing power infrastructure spending needs in Sub-Saharan Africa. World Bank.]

#ref-entry[Rubab, S., & Kandpal, T. C. (1996). Biofuel mix for cooking in rural areas: Implications for financial viability of improved cookstoves. Bioresource Technology, 56(2–3), 169–178.]

#ref-entry[Ruiz-Mercado, I., Masera, O., Zamora, H., & Smith, K. R. (2011). Adoption and sustained use of improved cookstoves. Energy Policy, 39(12), 7557–7566.]

#ref-entry[Rumchev, K., Spickett, J. T., Brown, H. L., & Mkhweli, B. (2007). Indoor air pollution from biomass combustion and respiratory symptoms of women and children in a Zimbabwean village. Indoor Air, 17(6), 468–474.]

#ref-entry[SASOL. (2015). Mozambique Gas Pipeline In US\$210 Million Expansion. https:\/\/ www.sasol.com\/media-centre\/media-releases\/mozambique-gas-pipeline-us210million-expansion]

#ref-entry[Singh, D., Pachauri, S., & Zerriffi, H. (2017). Environmental payoffs of LPG cooking in India. Environmental Research Letters, 12(11), 115003.]

#ref-entry[Sovacool, B. K. (2013). Expanding renewable energy access with pro-poor public private partnerships in the developing world. Energy Strategy Reviews, 1(3), 181–192.]

#ref-entry[Sunil Malla Govinda R Timilsina. (2014). Household Cooking Fuel Choice and Adoption of Improved Cookstoves in Developing Countries: A Review. The World Bank. https:\/\/ doi.org\/10.1596\/1813-9450-6903]

#ref-entry[Suvarnakuta, P., & Suwannakuta, P. (2006). Biomass cooking stove for sustainable energy and environment. The 2nd Joint International Conference on “Sustainable Energy and Environment (SEE 2006)“, Bangkok, Thailand.]

#ref-entry[Sweerts, B., Dalla Longa, F., & van der Zwaan, B. (2019). Financial de-risking to unlock Africa’s renewable energy potential. Renewable and Sustainable Energy Reviews, 102, 75–82.]

#ref-entry[Taneja, J. (2018). If You Build It, Will They Consume? Key Challenges for Universal, Reliable, and Low-Cost Electricity Delivery in Kenya. Center for Global Development Working Paper, 491.]

#ref-entry[Trotter, P. A. (2016). Rural electrification, electrification inequality and democratic institutions in sub-Saharan Africa. Energy for Sustainable Development, 34, 111–129.]

#ref-entry[The General Assembly (2015). Resolution adopted by the General Assembly on 25 September 2015: Transforming our world: The 2030 Agenda for Sustainable Development.]

#ref-entry[United Nations. (2015). Resolution adopted by the General Assembly on 25 September 2015. https:\/\/www.un.org\/en\/development\/desa\/population\/migration\/generalassembly\/docs\/globalcompact\/A\_RES\_70\_1\_E.pdf]

#ref-entry[USAID. (2019). Nigeria Power Africa Fact Sheet. https:\/\/www.usaid.gov\/powerafrica\/nigeria\#Energy%20Sector]

#ref-entry[Vagliasindi, M. (2012). Implementing energy subsidy reforms: An overview of the key issues. The World Bank.]

#ref-entry[Van de Walle, D. P., Ravallion, M., Mendiratta, V., & Koolwal, G. B. (2013). Long-term impacts of household electrification in rural India. No 6527, Policy Research Working Paper Series]

#ref-entry[Van Leeuwen, R., Evans, A., & Hyseni, B. (2017). Increasing the use of liquefied petroleum gas in cooking in developing countries. World Bank. https:\/\/openknowledge. worldbank.org\/bitstream\/handle\/10986\/26569\/114846-BRI-PUBLIC-addseries-VC-LWLJfinOKR.pdf?sequence=5&isAllowed=y]

#ref-entry[van Vliet, M. T. H., van Beek, L. P. H., Eisner, S., Flörke, M., Wada, Y., & Bierkens, M. F. P. (2016). Multi-model assessment of global hydropower and cooling water discharge potential under climate change. Global Environmental Change, 40, 156–170. https:\/\/doi.org\/10.1016\/j.gloenvcha.2016.07.007]

#ref-entry[Vigolo, V., Sallaku, R., & Testa, F. (2018). Drivers and barriers to clean cooking: A systematic literature review from a consumer behavior perspective. Sustainability, 10(11), 4322.]

#ref-entry[Vulturius, G., & Wanjiru, H. (2017). Role of social relations in the adoption of improved cookstoves. Stockholm Environment Institute.]

#ref-entry[World Bank. (2018). World Bank Data. https:\/\/data.worldbank.org\/]
