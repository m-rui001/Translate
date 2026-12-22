#import "../style.typ": *

#chapter(18)[森林昆虫的空间动态]

#author-line[Patrick C. Tobin, Kyle J. Haynes,、Allan L. Carroll]

#affil-block(([P. C. Tobin ✉ School of Environmental and Forest Sciences, University of Washington, Seattle, WA, USA e-mail: pctobin\@uw.edu], [K. J. Haynes Department of Environmental Sciences, University of Virginia, Boyce, VA, USA], [A. L. Carroll Faculty of Forestry, University of British Columbia, Vancouver, BC, Canada],))

#h2([18.1 引言])

森林昆虫空间动态的研究历史悠久，许多森林昆虫物种一直是研究种群生物学和生态学概念过程的模型系统。被视为北美森林昆虫学奠基学者的 A. D. Hopkins 的早期部分研究，重点关注森林昆虫及其与天敌的相互作用（Hopkins 1899a），或是森林昆虫在树木死亡格局中所起的作用（Hopkins 1899b）。毫不奇怪，对森林昆虫空间动态的研究远早于计算机、地理数据库和空间统计软件的出现，因为森林昆虫种群数据通常是在地理参考位置收集的。例如，加拿大和美国对受生物干扰因子（包括昆虫）影响的林分进行的航空调查，最早可追溯到 20 世纪 40 年代末。

过去几十年来，地统计学和计算机处理能力的进步使得森林昆虫学家能够从多个空间和时间尺度以及巨大的空间和时间范围来研究森林昆虫的动态。在本章中，我们首先介绍尺度在空间动态研究中的重要性，并回顾森林昆虫种群的空间格局形成。最后，我们探讨了集合种群动态以及暴发性森林昆虫空间同步性的概念。

#h2([18.2 空间尺度])

森林昆虫空间动态的概念最终取决于研究空间动态所采用的尺度。在单个木本植物寄主的水平上，植食性森林昆虫物种通常局限于特定的植物部位，如根部、韧皮部与形成层区域、叶片或针叶，或植物的生殖器官，因此许多森林昆虫学课程都重点关注取食各个植物部位的昆虫类群（即功能群）（Berryman 1986）。由于种间竞争，同时利用同一植物的几种物种可能会利用植物的不同部位。这个概念被称为生态位分化（Schoener 1974），在相互竞争的树皮小蠹物种中已被观察到，其中一些物种攻击树干下部，而另一些则攻击树干中部或上部（Paine 等 2001；Ayres 等 2001）。此外，攻击同一寄主植物的物种也可能表现出时间生态位分化，从而通过在不同时间取食同一寄主植物来避免竞争。例如，欧亚松树（主要为 _Pinus sylvestris_）的鳞翅目食叶昆虫在幼虫取食期的季节性出现上表现出显著差异；_Panolis flammea_ (Denis & Schiffermüller) 的取食期为 3 月至 7 月，_Lymantria monacha_ (L.) 为 4 月至 6 月，_Dendrolimus pini_ (L.) 为 6 月至 7 月，_Bupalus piniarius_ (L.) 则为 7 月至 11 月（Altenkirch 等 2002）。最后，不同的昆虫会在寄主的整个生命周期直至死亡期间取食木本植物。例如，许多树皮小蠹物种（最显著的是 _Dendrolimus_ spp. 或 _Dendroctonus_ spp.）是仅攻击活寄主树木的原生种，随后是攻击垂死或死亡树木的次生种，再之后是木材腐生和食碎屑物种，它们在养分循环中发挥着重要作用（Paine 等 1997；Grove 2002；Jonsson 等 2005）。

林分水平呈现了另一个尺度，通常是森林昆虫空间动态研究中最常涉及的尺度。林分被定义为一片连片的树木群落，其在组成、结构、年龄和大小级分布、空间配置、立地质量、状况或位置方面足够均匀，从而使其能够与相邻群落区分开来（例如 Nyland 2007）。在林分内，森林昆虫与许多互利共生者、竞争者和天敌相互作用（Janzen 1987；Komonen 2003）。例如，在 _Dendroctonus ponderosae_ Hopkins 大发生之后，Safranyik 等（2000）在一个成熟的 _Pinus contorta_（扭叶松）林分中，历时两年采集到了 30 种不同的齿小蠹亚科（Scolytinae）物种。

在研究影响森林昆虫空间动态的过程时，林分可以聚合为景观，景观可以聚合为生物群系。根据尺度的不同，可能会揭示出不同的空间结构格局。事实上，当在不同尺度上观察系统时，在一个尺度上起作用的基本过程可能会完全被掩盖（Raffa 等 2008）。因此，认识研究的空间尺度以及它如何影响和限制对空间动态的推断至关重要。

#h2([18.3 空间格局形成])

昆虫种群在空间上呈分布式样。昆虫种群的空间结构对于抽样和管理计划，以及量化影响昆虫种群动态的潜在因素的工作，具有至关重要的意义（Rossi 等 1992；Liebhold 等 1993；Tobin 2004）。空间格局发生在多个空间尺度上。例如，某个物种在单株寄主植物上的空间配置具有特定的结构，其在单个林分内或跨越由多个林分组成的景观中的配置也是如此。

不仅昆虫种群，而且无论属于哪个分类界，自然界的生物普遍存在三种基本的空间分布类型：随机分布、均匀分布和集群或聚合分布（图 18.1）。随机分布的种群在自然界中很少见，或许将随机空间配置视为昆虫空间结构的原假设是最好的理解方式。均匀分布也很少见，但在自然界的一定条件、特定空间尺度和特定种群密度下确实存在。例如，鉴于其摄食行为，在没有过度拥挤的情况下，固定取食者（如 _Adelges tsugae_ (Annand)）预计会均匀分布在单个铁杉枝条上。每个 _A. tsugae_ 个体占据一定的空间，并将其口针插入铁杉针叶的叶柄中，而针叶本身往往在枝条上均匀排列。毫无疑问，绝大多数昆虫物种（尤其是随着空间尺度的增加）都呈聚合分布（Taylor 1961）。

大多数植食性昆虫空间聚合的一个基本解释是，它们的生命史具有 r 对策者的特征，即雌性一次在同一区域产下数枚到多枚卵（或其他未成熟生命阶段）。尽管初孵幼虫可能具有扩散能力，但这种扩散通常局限于短距离。因此，每一个新的同龄群开始时都具有高度的聚合性。无论属于哪个取食功能群，昆虫往往也依赖于空间上有结构的资源。例如，由于温度、降水、太阳能和土壤特征等多种因素的变化，植物通常遵循海拔和纬度梯度。植物的空间格局对其所依赖的植食性昆虫进行了空间结构化，这反过来又对这些植食性昆虫的天敌进行了空间结构化，依此类推（Taylor 1984；McCoy 1990；Hodkinson 2005）。一些森林昆虫也可能从事群居行为；例如，杀树小蠹虫体内的信息化学物质（如聚集信息素）促进了对寄主树木的集群攻击（Borden 1989；Raffa 2001；Gitau 等 2013）。其他物种可能会使用性信息素或进行求偶场（lekking）行为，这可能导致成虫聚集以进行交配（Landolt 1997；Wickman 和 Rutowski 1999）。

历史上的空间格局分析方法依赖于频率分布模型和均值-方差关系（例如 Southwood 1978）。这些方法包括检查来自取样样方或区域的集合样本的样本方差与样本均值的比率（Taylor 1961；Southwood 1978）。如果样本方差小于样本均值，则认为种群呈均匀分布。相比之下，如果样本方差大于

#fig("18.1", [随机 (A1)、均匀 (B1) 和聚集 (C1) 空间格局的空间表示，以及分别在 A2、B2 和 C2 中显示的相关空间相关图 (ρh)。在随机格局中，无论采样点之间的距离如何，采样点对数值之间的相关性均约为 0 (A2)。这与聚集种群 (C2) 形成对比，在聚集种群中，随着采样点对之间距离 → 0，采样点对之间存在高度相关性，空间依赖性的范围延伸至 ρh 约为 0 的距离。在均匀分布的种群中，高值通常位于低值旁边，这导致随着采样点之间距离 → 0，相关性为负 (B2)。© Patrick Tobin], [#figph("18.1")])

样本均值，则认为种群呈聚合分布。如果样本方差与样本均值大致相同，则认为种群呈随机分布。这种简单的方法在没有计算机的时代确实很有用，并且确实阐明了昆虫的基本空间格局，但不一定是空间显式的，也不适合进行统计假设检验。

更复杂的空间统计技术已经出现了一段时间（Legendre 和 Fortin 1989；Rossi 等 1992；Bjørnstad 和 Falck 2001）。这些现代技术依赖于空间相关图（correlogram）的估计，该图将样本对的值之间的空间相关性视为分隔两个样本距离的函数（Rossi 等 1992；图 18.1）。一个基本前提是，从空间距离较近的两个位置收集的给定变量的值，比从空间距离较远的两个位置收集的数据在值上更有可能相似。变量在空间中与其自身的相关性被称为空间自相关（Getis 2008）。

空间相关图的行为提供了有关局域空间自相关程度的信息，局域空间自相关是指随着样本对之间的距离接近 0（即 y 轴截距），样本对之间变量的相关性。随着样本对之间的距离接近 0，空间自相关的理论期望值为 1，即完全正自相关。然而，在野外收集的数据中，随着距离接近 0，空间自相关通常小于 1，部分原因是随机变异和测量误差。在地质学和采矿学文献（空间统计学的发展基础）中，局域空间自相关估计值与其理论值 1 之间的差值被称为“块金效应”（nugget effect）；这个术语的灵感来自于根据附近的样本在理论上未预料到的空间位置出现大型矿藏（如金块）的现象（Krige 1999）。空间相关图还提供了空间变程（spatial range）的估计值，该变程是样本对相关联的距离；因此，在此距离处，估计的空间自相关接近 0（即 x 轴截距）。空间变程可用于估计样本需要相隔多远才能获得空间独立的数据，以及昆虫种群中聚合的空间范围。

空间格局形成的量化及其所采用的方法，对森林昆虫种群的管理有着许多重要的影响。例如，利用对种群先验知识（如空间相关程度和变程）来设计旨在获得空间独立数据的抽样方案是有好处的。通过收集空间独立的数据，可以减少抽样工作量，同时仍允许将地理参考数据用于内插工作，例如通过克里金法（kriging）（Liebhold 等 1993；Fleischer 等 1999）。然而，应当指出的是，在种群密度估计值易于在小于空间自相关变程的精细尺度上获得的情况下，例如在利用给定林地面积内受害森林落叶比例作为 _Lymantria dispar_ (L.) 局域种群密度代理指标的研究中（Haynes 等 2018），已经开发出了统计方法来解释附近样区数据值的非独立性。方框 18.1 展示了基于 _L. dispar_ 野外收集数据的空间自相关的应用。

方框 18.1：北美洲的 _Lymantria dispar_ 入侵 _L. dispar_ 的生命阶段于 1869 年由业余昆虫学家 Étienne Léopold Trouvelot 引入美国马萨诸塞州梅德福（Riley 和 Vasey 1870）。据信在一次风暴之后，一些生命阶段从 Trouvelot 维护的饲养环境中逃逸（Forbush 和 Fernald 1896）。此后，它在北美洲扩散，目前其分布范围已占据美国从明尼苏达州到北卡罗来纳州再到缅因州，以及加拿大安大略省南部到新斯科舍省的区域。当前的管理工作包括在其已定居区域压制暴发、在其不断扩张的种群前沿减缓其扩散速度，以及根除已定居区域以外地区的种群（Tobin 等 2012）。

图 1 美国威斯康星州斯托克顿岛，生长在 _Betula papyrifera_（纸皮桦）上的 _Lymantria dispar_ 幼虫（图片来源：P. Tobin）

_Lymantria dispar_ 一年发生一代。越冬卵在春季孵化，幼虫和蛹的发育分别历时约 8 周和 2 周。雌成虫不具备持续飞行的能力，并产生性信息素以吸引雄性配偶。成虫寿命短（约 2-3 天）。在夏季，雌虫会将 200-500 粒卵产为一个卵块，这些卵要到第二年才会孵化。

幼虫（图 1）是高度多食性的，能够取食 300 多种寄主植物，其中包括约 80 种高度喜好的植物。高度喜好的寄主包括桦木属（_Betula_）、山楂属（_Crataegus_）、落叶松属（_Larix_）、杨属（_Populus_）、栎属（_Quercus_）和柳属（_Salix_）中的物种（Liebhold 等 1995）。

在其不断扩张的种群前沿，_L. dispar_ 通常通过分层扩散进行传播，即短距离扩散与领先边缘前方区域的长距离“跳跃”相结合。利用空间自相关对 _L. dispar_ 的扩散进行空间分析，表明其在跨区域入侵时存在空间趋势（图 2）。

(A) 雄蛾数量：0；1-9；10-99；100+ 2007 2008 2009 2010 25 (B)

扩散速率，km/yr 20 15 10 5 0 2007 2008 2009 2010 年份 0.6 空间自相关 (C)

2007 2008 2009 2010 0.4 0.2 0.0 -0.2 0 50 100 150 200 滞后距离 (km)

图 2 2007–2010 年威斯康星州 _L. dispar_ 的扩散与空间动态。(A) 部署的信息素诱捕器捕获的雄蛾数量。(B) 逐年的平均扩散速率（km/yr）；例如，2007 年的扩散速率反映了从 2006 年到 2007 年的变化（Tobin 等 2007）。(C) 每年诱捕量空间自相关的估计值（Bjørnstad 和 Falck 2001）。在每一年中，在长达约 100 km 的距离（即 x 轴截距）内均检测到了空间自相关，且空间自相关的线性模式表明 _L. dispar_ 从东向西入侵威斯康星州时存在空间趋势。

准确划定种群的空间范围对于森林害虫管理和保护管理都具有重要意义。例如，了解害虫种群的空间范围有助于部署针对特定地点的防治干预措施，进而减少防治策略对非目标生物的影响（Sharov 等 2002；Tobin 等 2004；Blackburn 等 2011）。对于受威胁或濒危的森林昆虫，或在需要保护的区域，了解其空间动态有助于制定更好的保护计划（Didham 等 1996；Gering 等 2003）。许多森林昆虫物种在生态系统中发挥着重要作用，有些还提供重要的生态系统服务（Noriega 等 2018）。了解它们的空间结构可以深入洞察这些生态系统服务的空间范围。最后，关于森林昆虫空间动态的长期和基线知识，使得研究物种如何响应气候变化、栖息地破碎化、土地利用变化以及入侵物种的引入成为可能（Harrington 等 2001；Knops 等 2002；Walther 等 2002；Logan 等 2003；Opdam 和 Wascher 2004；Turner 2010）。

必须认识到，昆虫种群的空间格局并非静止不变；相反，它们在世代内和世代间都会发生变化。考虑栖息在朝南坡和朝北坡林分中的昆虫种群的物候（即生物生命周期中特定事件的季节性时间安排）和空间排列。繁殖不同步（即由于例如温度变化导致发育速率差异，使得种群内的成虫在不同时间出现）可能导致交配成功率的空间差异，进而导致种群增长随时间发生空间变化（Calabrese 和 Fagan 2004；Robinet 等 2008；Walter 等 2015）。因此，空间和时间对于理解影响昆虫种群动态的过程都是至关重要的。

#h2([18.4 集合种群动态])

许多森林昆虫种群，特别是在地方性种群密度下，以集合种群的形式存在，即一个物种在广阔的景观中存在空间上分离的亚种群（Levins 1969; Hanski 1998）。在森林生态系统中，这些空间上分离的亚种群通常是由于寄主植物资源破碎化而存在的。寄主植物资源的破碎化可能是人类活动（如伐木）的结果，也可能是环境条件（如适应中海拔或山谷的寄主树木被山峰隔开）的结果。Hanski (1997) 提出了一组定义集合种群的条件，其中一个条件是亚种群之间的距离足够近，可以通过扩散相互连接。因此，根据昆虫的扩散能力，集合种群可以在亚种群之间的一定距离范围内存在。集合种群的另一个重要条件是，寄主资源斑块在更大的景观中呈破碎化分布，且其中一些斑块必须具有足够的寄主质量和丰度，以维持种群的持续存在。然而，理论上所有斑块内的亚种群都容易灭绝，尽管灭绝率在不同斑块间可能存在差异。即使是栖息在拥有大量高质量寄主植物资源的林分中的昆虫，也存在一定的灭绝率，这归因于例如随机死亡因素，如气温降至过冷却点以下的冬季条件。集合种群的最后一个条件是，局部种群动态彼此独立，因此不一定同步；因此，一个斑块中的密度可能很高，理论上使其可以作为源，而其他斑块可能正在走向灭绝。这些条件构成了集合种群的经典模型（图 18.2）。

集合种群动态中适用于森林昆虫生态学研究的一个关键方面是导致昆虫种群破碎化的潜在空间异质性（Hunter 2002）。过去的研究强调了这种空间异质性如何影响天敌-受害者相互作用（Hastings 1990; Taylor 1990），这在森林昆虫物种的种群动态中起着重要作用。例如，Roland (1993) 研究了北美本土食叶昆虫森林天幕毛虫 _Malacosoma disstria_ Hübner 的暴发持续时间，并观察到伐木导致的森林破碎化增加，在空间上将 _M. disstria_ 与拟寄生物和病原体解耦，从而使该食叶昆虫受益。结果是在空间异质性高的地区，暴发持续时间更长、强度更大。尽管暴发动态本质上是空间同步的（见第 18.5 节），但局部种群的潜在破碎化（在地方性种群水平上可能是独立的）可以提供足够的逃避机会，使其免受本可提供种群控制的天敌的影响。

#fig("18.2", [经典集合种群模型。亚种群在空间上是破碎的，所有集合种群通过扩散连接，所有集合种群都有灭绝的概率（即空斑块），且集合种群是不同步的。© Patrick Tobin], [#figph("18.2")])

#h2([18.5 空间同步与暴发动态])

与集合种群的核心条件之一（即亚种群间动态的独立性）相反，空间同步是指地理上分离的种群在丰度的时间变化上的一致性（Bjørnstad 等 1999; Liebhold 等 2004）。换句话说，空间同步是指分布在某一区域的种群密度趋于同步升降的现象。在包括许多森林昆虫物种在内的多种分类群的种群中都发现了空间同步现象（Peltonen 等 2002; Liebhold 等 2004）。在森林昆虫种群中，已观察到数百公里（Peltonen 等 2002）至数千公里（Royama 1984）距离范围内的空间同步。有时，这些森林昆虫种群会发生爆发性增长，并在短时间内在广阔区域内急剧增加，这通常是昆虫暴发发展的情况（Aukema 等 2006）。

人们提出了几种机制来解释昆虫种群中的空间同步。一种生物机制是物种各亚种群之间以及种群内部的扩散（Peltonen 等 2002），特别是密度依赖性扩散，即来自高种群密度区域的个体扩散到低密度种群中，以减少种内竞争。另一种生物机制源于与其他空间同步的物种的种群之间的营养相互作用，从而诱导所研究的森林昆虫产生空间同步（Ims 和 Steen 1990）。

对于像昆虫这样的变温动物，影响其空间同步的最重要因素可能非天气的非生物效应莫属。例如，过于严酷或温和的冬季气温可能对昆虫种群产生巨大的区域性影响。通常，外源性天气因素（如温度或降水）在特定年份具有高度的空间自相关性，从而在大空间范围内同时影响昆虫种群；这种现象被称为莫兰效应（Moran 1953; Royama 1992; Myers 1998; Hudson 和 Cattadori 1999）。莫兰定理指出，两个种群随时间的相关性（空间同步）将与环境的同步性大致相同（Moran 1953）。因此，当昆虫种群受到一个或多个空间同步天气因素的强烈影响时，莫兰定理预测受影响的昆虫种群密度将高度同步。

在最简单的层面上，同步的量化涉及对随时间测量（即时间序列）的种群两个特征（例如一组空间上分离的亚种群的种群增长率或种群密度）之间相关性的估计。空间同步即是对这种同步在空间尺度上存在程度的度量。过去的研究回顾了量化同步和空间同步的基础（Bjørnstad 等 1999; Buonaccorsi 等 2001; Liebhold 等 2004）。简而言之，用于量化同步的统计技术是用于估计空间自相关工具的扩展，其中范围（即 x 轴截距）的估计值提供了种群同步波动相似的空间范围的估计。图 18.3 展示了空间同步昆虫暴发的概念图以及由此产生的同步估计值。

#fig("18.3", [昆虫暴发严重程度或受影响区域在时间步长 t (A)、t + 1 (B) 和 t + 2 (C) 随时间推移的假设空间和时间演变。通常，以暴发严重程度随时间的相关性来衡量的空间同步性强度，会随着地点间距离的增加而下降 (D)。© Patrick Tobin], [#figph("18.3")])

暴发在昆虫学术语中被定义为昆虫种群丰度在相对较短的时间内呈爆发式增长（Barbosa 和 Schultz 1987），其本质上是空间同步的，即在大约相同的时间内，广阔的地理区域内都存在高密度种群。森林昆虫暴发就像森林火灾一样，可能是森林生态系统动态中极其重要的组成部分，但也像森林火灾一样，它们可能产生深远的生态和经济影响（Barbosa 和 Schultz 1987; Mattson 和 Haack 1987; McCullough 等 1998; Raffa 等 2008）。在非本土森林昆虫暴发，或者本土物种的暴发发生的时间间隔、强度或栖息地与历史常态不同时，情况尤其如此。尽管所有昆虫暴发在某种空间尺度上都是空间同步的，但暴发发生的范围往往决定了一种森林昆虫是否被视为害虫。影响局部森林资源的小规模暴发当然会产生可测量的影响；然而，最具破坏性的是大规模且空间同步的暴发（Raffa 等 2008; Liebhold 等 2012）。

大规模森林昆虫暴发的一个重要经济后果是，它们会加重个体利益相关者和土地所有者的经济负担，因为他们很大一部分林地往往会受到影响。从管理的角度来看，在大范围内空间同步的暴发可能会使联邦、州/省或工业机构在实施旨在减轻影响和潜在抑制种群的防治策略时，在预算和后勤能力上不堪重负。暴发的空间同步行为还可以减少，甚至在极端情况下消除那些本可作为抵御暴发影响的避难所的未受干扰区域。最后，空间同步的暴发可能会稀释任何本可提供局部控制的天敌的调节作用，这本身可能就是导致高密度森林昆虫种群发展的一个促成因素。

森林昆虫暴发，特别是食叶昆虫的暴发，可能是循环的（即周期性的），并且有时尽管有大量可利用的易感寄主树木，种群仍维持在地方性水平。暴发峰值之间的时间间隔被称为暴发间隔或周期长度。有趣的是，许多暴发性森林昆虫表现出相对固定周期长度的循环。例如，先前的研究强调了_Lymantria dispar_（舞毒蛾）暴发中根据林分组成不同而呈 8–12 年或 4–5 年的循环（Johnson et al. 2005, 2006a）、_Lymantria monacha_（黑纹舞毒蛾）暴发中 7–11 年的循环（Haynes et al. 2014），以及_Choristoneura fumiferana_（云杉卷蛾）暴发中 35–40 年的循环（Royama 1984; Royama et al. 2005）。具有循环特性物种的周期性可以持续非常长的时间，有证据表明_Zeiraphera diniana_（落叶松小卷蛾）存在持续约 1200 年的 8–9 年循环（Esper et al. 2007）。量化森林昆虫暴发周期性的统计技术包括通过例如谱分析来估计周期图。基于小波的谱分析（Torrence and Compo 1998; Cazelles et al. 2014）是用于量化描述昆虫种群动态的时间序列（包括昆虫暴发时间序列）的技术之一（Johnson et al. 2006b）。该技术相对于其他技术（例如使用傅里叶变换的技术）的一个优点是，小波变换可以应用于非平稳时间序列，在此类序列中诸如周期长度和波动振幅等特征随时间而变化（Torrence and Compo 1998）；暴发性昆虫物种丰度的时间序列通常就是这种情况（Aukema et al. 2006; Liebhold et al. 2012）。小波分析的过程本质上类似于取已知周期长度的小波函数，并将其在时间序列（本例中为以固定时间间隔调查的昆虫丰度组成的时间序列）上滑动。然后，在每个时间点，测量小波函数与种群丰度数据之间的重叠程度。通过这样做，人们可以确定丰度波动呈循环状态的程度、任何此类循环的周期长度，以及循环的存在或周期长度随时间的变化（Torrence and Compo 1998）。图 18.4 展示了将小波分析应用于昆虫暴发假设时间序列的一个示例。

对森林昆虫暴发周期性和强度研究的应用包括为森林健康管理者提供背景知识，他们可能会利用这些发现来预测下一次森林暴发，并抢先应用诸如育林学策略等管理措施（Sartwell and Stevens 1975; Bergeron et al. 1999; Muzika and Liebhold 2000; Coyle et al. 2005）。对昆虫暴发空间同步性的研究也可以阐明受影响区域的范围。例如，Aukema 等人（2006）在加拿大不列颠哥伦比亚省测量了一起山松小蠹暴发的空间同步性，该同步性在超过 900 公里外依然显著，这不仅反驳了暴发始于保护区的流行观点，而且提供了山松小蠹种群在其整个分布区内爆发的证据。专栏 18.2 展示了加拿大西部山松小蠹暴发的案例研究。

#fig("18.4", [昆虫暴发的假设时间序列，显示了暴发峰值之间不同的时间周期（周期性），包括长周期 (A1)、短周期 (B1) 以及从长周期向短周期转变的周期 (C1)。相应的子波分析显示在 A2、B2 和 C2 中，实心黑线代表时间上的预期周期性，而由白线包围的彩色区域代表置信区间。对于 A1，测得的周期性约为 25 个时间单位 (A2)；对于 B1，测得的周期性约为 10 个时间单位 (B2)。具有转变的时间序列（显示在 C1 中）的周期性呈现在 C2 中。这种方法可用于统计量化昆虫暴发或其他任何测得的人口统计学特征随时间变化的周期性。© Patrick Tobin], [#figph("18.4")])

专栏 18.2：加拿大西部的山松小蠹（山松小蠹）暴发山松小蠹原产于北美洲西部。它在大多数松树种类的韧皮部组织内取食并繁殖。在夏年中期到晚期，小蠹选择寄主树木并通过钻透树皮来引发攻击。树木通过产生粘性的、有毒的树脂来作出反应（图 1）。小蠹摄入防御性树脂，并在化学上将其某些成分转化为吸引更多小蠹的聚集信息素。其结果是爆发大规模攻击，压倒树木的防御并导致树木迅速死亡。

图 1 山松小蠹正在攻击一株_Pinus contorta_（扭叶松）树。注意树木的防御性树脂（照片提供：A. Carroll）

通常情况下，山松小蠹种群是无害的，仅侵害森林中偶见的树势衰弱的树木；然而，它们会周期性地同步爆发为大规模虫害，导致大面积树木死亡（图 2A）。这很可能是莫兰效应（Moran 1953; Aukema et al. 2006）的结果。大多数山松小蠹在寻找新寄主时在森林中进行短距离扩散，但小比例的个体会在林冠上方飞行（Safranyik et al. 1992）。因此，暴发前的种群在景观上很大程度上是独立的。在暴发期间，大量小蠹可能会被盛行风带到林冠上方（Jackson et al. 2008），从而导致非常大距离上的同步动态（图 2B）。

由于灭火导致易感树木数量增加，以及全球变暖导致气候适宜栖息地的扩张，山松小蠹种群在 20 世纪 90 年代中期爆发，并迅速增加到史无前例的水平，在历史上气候不适宜的高纬度和高海拔松林中建立起种群（Carroll et al. 2004; Safranyik et al. 2010）。

图 2 (A) 基于层次聚类分析（例如 Swanson & Johnson 1999），1999 年至 2003 年间加拿大不列颠哥伦比亚省 12 × 12 公里网格内由山松小蠹引起的树木死亡率的时间序列模式。尽管暴发在省份中西部最早加剧 [聚类 (i)]，但整个区域的种群同时增加 [聚类 (ii)、(iii) 和 (iv)]，这表明许多局部的虫害暴发发生在地缘隔离的区域，而不是源自某个震中并向外扩散。(B) 在初始年（1990–1996 年）和流行年（1999–2003 年）期间，由山松小蠹引起的树木死亡率空间自相关性（Bjørnstad and Falck 2001）的估计值。注意，在大规模暴发之前，种群在尺度 >200 公里时基本独立；然而，在流行年期间，种群在距离 >900 公里时呈同步状态。改编自 Aukema 等人（2006）

最近，量化森林昆虫暴发的动态使得人们能够研究暴发强度和周期性如何因气候变化而改变。例如，由于气候变暖，_Z. diniana_ 持续了约 1200 年的规律暴发（Esper et al. 2007）在最近几十年里崩溃了（Johnson et al. 2010）。Haynes 等人（2014）利用森林食叶昆虫的长期数据，量化了其各自暴发强度和周期性响应气候变化的正向和负向变化。最后，对加拿大西部山松小蠹暴发的空间分析提供了气候变化导致山松小蠹分布区扩张的证据和量化结果（Aukema et al. 2008; Sambaraju et al. 2012）。使用小波分析等分析技术为更好地理解气候变化与昆虫暴发之间的关系提供了机会，对于某些物种而言，暴发可能会变得更加强烈和频繁，而对于其他物种，暴发可能会被打破，并带来尚未预知的生态后果（Weed et al. 2013; Tobin et al. 2014）。

#h2([18.6 结论])

某些现象，如空间自相关和空间同步性，在森林昆虫种群中普遍存在，但对于任何给定的物种而言，这些及其他空间特性是动态的。近年来，量化这些特性如何随时间或空间推移而发生变化，为探索森林昆虫物种种群动态背后过程开辟了新的途径。一个发展中的研究领域侧重于通过研究与空间同步性强度地理变异相关的因素，来理解种群空间同步性的驱动因素（Walter et al. 2017）。确定给定研究生物中空间同步性的原因通常很困难，部分原因在于不同的机制可能导致相似的空间模式，例如同步性强度随种群间距离增加而下降的趋势。此外，森林昆虫种群中的空间同步性往往延伸至如此大的距离，以至于实地实验变得不可行。然而，通过利用空间同步性强度的地理变异，研究人员已经开始发现空间同步性与被视为潜在驱动因素的因素之间的关系（Haynes et al. 2013, 2018; Walter et al. 2017）。

森林昆虫物种分布区的动态性质揭示了许多关于分布区扩张或收缩模式背后的生物学过程以及人类活动影响的信息。例如，本地和非本地入侵性森林昆虫局部扩散速率的时间模式和空间变异性，突显了诸如森林管理实践、人类对入侵昆虫的意外运输、在入侵前沿起作用的阿利效应（低密度下正密度依赖的种群增长）以及扩散速率中的种群循环等因素的重要性（Johnson et al. 2006b; Tobin et al. 2007; Walter et al. 2015; Cooke and Carroll 2017）。但人类诱发的气候变化在全球尺度上的影响也在改变森林昆虫害虫物种的空间分布。

某些森林昆虫害虫的暴发正发生比历史记录更高纬度或更高海拔的地区，这很可能是因为变暖的气温导致种群增长适宜温度的出现位置发生了地理位移（Carroll et al. 2004; Battisti et al. 2005; Jepsen et al. 2008, 2011; Johnson et al. 2010; Safranyik et al. 2010）。气候变化的其他方面，如更温和的冬季气温和不断加剧的夏季干旱，增加了树皮小蠹暴发的空间范围和持续时间，导致树木死亡率急剧上升（Taylor et al. 2006; Raffa et al. 2008; Bentz et al. 2010; Cooke and Carroll 2017）。气候变化对森林害虫和森林生态系统的影响还涉及相对短期事件（如昆虫暴发）与长期过程（包括树木种类的区域性枯死以及因树木死亡率增加而向大气中释放更多 CO₂）之间的反馈（Raffa et al. 2008）。例如，涉及气候变化导致山松小蠹暴发引起的树木死亡率增加、向大气中的 CO₂ 通量增加、进而导致气候变化加剧并因此增加进一步暴发可能性的正反馈，其意义似乎相当明确（Kurz et al. 2008）。然而，气候-害虫-生态系统反馈的后果通常很难预测。鉴于理解此类相互作用的重要性，森林昆虫物种空间动态的变化及其影响可能在未来几十年内仍将是一个主要的 研究领域。

#refs-heading()

#refs-list((
  [Altenkirch W, Majunke C, Ohnesorge B (2002) Waldschutz auf ökologischer Grundlage. Ulmer Verlag, Stuttgart, Germany],
  [Aukema BH, Carroll AL, Zhu J, Raffa KF, Sickley TA, Taylor SW (2006) Landscape level analysis of mountain pine beetle in British Columbia, Canada: spatiotemporal development and spatial synchrony within the present outbreak. Ecography 29:427–441],
  [Aukema BH, Carroll AL, Zheng Y, Zhu J, Raffa KF, Moore RD, Stahl K, Taylor SW (2008) Movement of outbreak populations of mountain pine beetle: influences of spatiotemporal patterns and climate. Ecography 31:348–358],
  [Ayres BD, Ayres MP, Abrahamson MD, Teale SA (2001) Resource partitioning and overlap in three sympatric species of Ips bark beetles (Coleoptera: Scolytidae). Oecologia 128:443–453],
  [Barbosa P, Schultz JC (eds) (1987) Insect outbreaks. Academic Press Inc, San Diego, CA],
  [Battisti A, Stastny M, Netherer S, Robinet C, Schopf A, Roques A, Larsson S (2005) Expansion of geographic range in the pine processionary moth caused by increased winter temperatures. Ecol Appl 15:2084–2096],
  [Bentz BJ, Régnière J, Fettig CJ, Hansen EM, Hayes JL, Hicke JA, Kelsey RG, Negrón JF, Seybold SJ (2010) Climate change and bark beetles of the western United States and Canada: direct and indirect effects. Bioscience 60:602–613],
  [Bergeron Y, Harvey B, Leduc A, Gauthier S (1999) Forest management guidelines based on natural disturbance dynamics: stand- and forest-level considerations. For Chron 75:49–54],
  [Berryman AA (1986) Forest insects. Principles and practice of population management. Plenum Press, New York],
  [Bjørnstad O, Falck W (2001) Nonparametric spatial covariance functions: estimating and testing. Environ Ecol Stat 8:53–70],
  [Bjørnstad ON, Ims RA, Lambin X (1999) Spatial population dynamics: analysing patterns and processes of population synchrony. Trends Ecol Evol 14:427–431],
  [Blackburn LM, Leonard DS, Tobin PC (2011) The use of Bacillus thuringiensis kurstaki for managing gypsy moth populations under the Slow-the-Spread program, 1996–2010, relative to the distributional range of threatened and endangered species. USDA Forest Service, Research Paper NRS-18],
  [Borden JH (1989) Semiochemicals and bark beetle populations: exploitation of natural phenomena by pest management strategists. Ecography 12:501–510],
  [Buonaccorsi JP, Elkinton JS, Evans SR, Liebhold AM (2001) Measuring and testing for spatial synchrony. Ecology 82:1668–1679],
  [Calabrese JM, Fagan WF (2004) Lost in time, lonely, and single: reproductive asynchrony and the Allee effect. Am Nat 164:24–37],
  [Carroll AL, Taylor SW, Régnière J, Safranyik L (2004) Effects of climate change on range expansion by the mountain pine beetle in British Columbia. In: Shore TL, Brooks JE, Stone JE (ed) Mountain Pine Beetle symposium: challenges and solutions. Vol. Pacific Forestry Centre Information Report BC-X-399. Natural Resources Canada, Canadian Forest Service, Victoria, pp 221–230],
  [Cazelles B, Cazelles K, Chavez M (2014) Wavelet analysis in ecology and epidemiology: impact of statistical tests. J R Soc Interface 11:20130585],
  [Cooke BJ, Carroll AL (2017) Predicting the risk of mountain pine beetle spread to eastern pine forests: considering uncertainty in uncertain times. For Ecol Manage 396:11–25],
  [Coyle DR, Nebeker TE, Hart ER, Mattson WJ (2005) Biology and management of insect pests in north american intensively managed hardwood forest systems. Annu Rev Entomol 50:1–29],
  [Didham RK, Ghazoul J, Stork NE, Davis AJ (1996) Insects in fragmented forests: a functional approach. Trends Ecol Evol 11:255–260],
  [Esper J, Büntgen U, Frank DC, Nievergelt D, Liebhold AM (2007) 1200 years of regular outbreaks in alpine insects. Proc R Soc B: Biol Sci 274:671–679],
  [Fleischer SJ, Blom PE, Weisz R (1999) Sampling in precision IPM: when the objective is a map. Phytopathology 89:1112–1118],
  [Forbush EH, Fernald CH (1896) The gypsy moth. Wright and Potter, Boston, MA],
  [Gering JC, Crist TO, Veech JA (2003) Additive partitioning of species diversity across multiple spatial scales: implications for regional conservation of biodiversity. Conserv Biol 17:488–499],
  [Getis A (2008) A history of the concept of spatial autocorrelation: a geographer’s perspective. Geogr Anal 40:297–309],
  [Gitau CW, Bashford R, Carnegie AJ, Gurr GM (2013) A review of semiochemicals associated with bark beetle (Coleoptera: Curculionidae: Scolytinae) pests of coniferous trees: a focus on beetle interactions with other pests and their associates. For Ecol Manage 297:1–14],
  [Grove SJ (2002) Saproxylic insect ecology and the sustainable management of forests. Annu Rev Ecol Syst 33:1–23],
  [Hanski I (1997) Metapopulation dynamics: from concepts and observations to predictive models. In: Hanski I, Gilpin ME (eds) Metapopulation biology. Academic Press, San Diego, pp 69–91],
  [Hanski I (1998) Metapopulation dynamics. Nature (London) 396:41–49],
  [Harrington R, Fleming RA, Woiwod IP (2001) Climate change impacts on insect management and conservation in temperate regions: can they be predicted? Agric For Entomol 3:233–240],
  [Hastings A (1990) Spatial heterogeneity and ecological models. Ecology 71:426–428],
  [Haynes KJ, Bjørnstad ON, Allstadt AJ, Liebhold AM (2013) Geographical variation in the spatial synchrony of a forest-defoliating insect: isolation of spatial and environmental drivers. Proc R Soc B: Biol Sci 280:20130112],
  [Haynes KJ, Allstadt AJ, Klimetzek D (2014) Forest defoliator outbreaks under climate change: effects on the frequency and severity of outbreaks of five pine insect pests. Glob Change Biol 20:2004–2018],
  [Haynes KJ, Liebhold AM, Bjørnstad ON, Allstadt AJ, Morin RS (2018) Geographic variation in forest composition and precipitation predict the synchrony of forest insect outbreaks. Oikos 127:634–642],
  [Hodkinson ID (2005) Terrestrial insects along elevation gradients: species and community responses to altitude. Biol Rev 80:489–513],
  [Hopkins AD (1899a) Preliminary report on the insect enemies of forests in the Northwest. U.S. Department of Agriculture Bulletin No. 21],
  [Hopkins AD (1899b) Report on investigations to determine the cause of unhealthy conditions of the spruce and pine from 1880–1893. West Virginia Agricultural Experiment Station Bulletin \#56],
  [Hudson P, Cattadori I (1999) The Moran effect: a cause of population synchrony. Trends Ecol Evol 14:1–2],
  [Hunter MD (2002) Landscape structure, habitat fragmentation, and the ecology of insects. Agric For Entomol 4:159–166],
  [Ims RA, Steen H (1990) Geographical synchrony in microtine population cycles: a theoretical evaluation of the role of nomadic avian predators. Oikos 57:381–387],
  [Jackson PL, Straussfogel D, Lindgren BS, Mitchell S, Murphy B (2008) Radar observation and aerial capture of mountain pine beetle, Dendroctonus ponderosae Hopk (Coleoptera: Scolytidae) in flight above the forest canopy. Can J For Res 38:2313–2327],
  [Janzen DH (1987) Insect diversity of a Costa Rican dry forest: why keep it, and how? Biol J Lin Soc 30:343–356],
  [Jepsen JU, Hagen SB, Ims RA, Yoccoz NG (2008) Climate change and outbreaks of the geometrids Operophtera brumata and Epirrita autumnata in subarctic birch forest: evidence of a recent outbreak range expansion. J Anim Ecol 77:257–264],
  [Jepsen JU, Kapari L, Hagen SB, Schott T, Vindstad OPL, Nilssen AC, Ims RA (2011) Rapid northwards expansion of a forest insect pest attributed to spring phenology matching with sub- Arctic birch. Glob Change Biol 17:2071–2083],
  [Johnson DM, Liebhold AM, Bjørnstad ON, McManus ML (2005) Circumpolar variation in periodicity and synchrony among gypsy moth populations. J Anim Ecol 74:882–892],
  [Johnson DM, Liebhold AM, Bjørnstad ON (2006a) Geographical variation in the periodicity of gypsy moth outbreaks. Ecography 29:367–374],
  [Johnson DM, Liebhold AM, Tobin PC, Bjørnstad ON (2006b) Allee effects and pulsed invasion of the gypsy moth. Nature 444:361–363],
  [Johnson DM, Büntgen U, Frank DC, Kausrud K, Haynes KJ, Liebhold AM, Esper J, Stenseth NC (2010) Climatic warming disrupts recurrent Alpine insect outbreaks. Proc Natl Acad Sci 107:20576–20581],
  [Jonsson BG, Kruys N, Ranius T (2005) Ecology of species living on dead wood—Lessons for dead wood management. Silva Fennica 39:289–309],
  [Knops JMH, Tilman D, Haddad NM, Naeem S, Mitchell CE, Haarstad J, Ritchie ME, Howe KM, Reich PB, Siemann E, Groth J (2002) Effects of plant species richness on invasion dynamics, disease outbreaks, insect abundances and diversity. Ecol Lett 2:286–293],
  [Komonen A (2003) Hotspots of insect diversity in boreal forests. Conserv Biol 17:976–981],
  [Krige DE (1999) Essential basic concepts in mining geostatitics and their links with geology and classical statistics. S Afr J Geol 102:147–151],
  [Kurz WA, Dymond CC, Stinson G, Rampley GJ, Neilson ET, Carroll AL, Ebata T, Safranyik L (2008) Mountain pine beetle and forest carbon feedback to climate change. Nature 452:987–990],
  [Landolt PJ (1997) Sex attractant and aggregation pheromones of male phytophagous insects. Am Entomol 43:12–22],
  [Legendre P, Fortin M-J (1989) Spatial pattern and ecological analysis. Vegetatio 80:107–138],
  [Levins R (1969) Some demographic and genetic consequences of environmental heterogeneity for biological control. Bull Entomol Soc Am 15:237–240],
  [Liebhold AM, Rossi RE, Kemp WP (1993) Geostatistics and geographical information systems in applied insect ecology. Annu Rev Entomol 38:303–327],
  [Liebhold AM, Koenig WD, Bjørnstad ON (2004) Spatial synchrony in population dynamics. Annu Rev Ecol Evol Syst 35:467–490],
  [Liebhold AM, Haynes KJ, Bjørnstad ON (2012) Spatial synchrony of insect outbreaks. In: Barbosa P, Letourneau DK, Agrawal AA (eds) Insect outbreaks revisited. Wiley-Blackwell, Oxford, UK, pp 113–125],
  [Liebhold AM, Gottschalk KW, Muzika RM, Montgomery ME, Young R, O’Day K, Kelley B (1995) Suitability of North American tree species to the gypsy moth: a summary of field and laboratory tests. USDA Forest Service, General Technical Report NE-211],
  [Logan JA, Régnière J, Powell JA (2003) Assessing the impacts of global warming on forest pest dynamics. Front Ecol Environ 1:130–137],
  [Mattson WJ, Haack RA (1987) The role of drought in outbreaks of plant-eating insects. Bioscience 37:110–118],
  [McCoy ED (1990) The distribution of insects along elevational gradients. Oikos 58:313–322],
  [McCullough DG, Werner RA, Neumann D (1998) Fire and insects in Northern and boreal forest ecosystems of North America. Annu Rev Entomol 43:107–127],
  [Moran PAP (1953) The statistical analysis of the Canadian lynx cycle. II. Synchronization and meteorology. Aust J Zool 1:291–298],
  [Muzika RM, Liebhold AM (2000) A critique of silvicultural approaches to managing defoliating insects in North America. Agric For Entomol 2:97–105],
  [Myers JH (1998) Synchrony in outbreaks of forest Lepidoptera: a possible example of the Moran effect. Ecology 79:1111–1117],
  [Noriega JA, Hortal J, Azcárate FM, Berg MP, Bonada N, Briones MJI, Del Toro I, Goulson D, Ibanez S, Landis DA, Moretti M, Potts SG, Slade EM, Stout JC, Ulyshen MD, Wackers FL, Woodcock BA, Santos AMC (2018) Research trends in ecosystem services provided by insects. Basic Appl Ecol 26:8–23],
  [Nyland RD (2007) Silviculture: concepts and applications, 2nd edn. Waveland Press, Long Grove, IL],
  [Opdam P, Wascher D (2004) Climate change meets habitat fragmentation: linking landscape and biogeographical scale levels in research and conservation. Biol Cons 117:285–297],
  [Paine TD, Birch MC, Švihra P (1981) Niche breadth and resource partitioning by four sympatric species of bark beetles (Coleoptera: Scolytidae). Oecologia 48:1–6],
  [Paine TD, Raffa KF, Harrington TC (1997) Interactions among scolytid bark beetles, their associated fungi, and live host conifers. Annu Rev Entomol 42:179–206],
  [Peltonen M, Liebhold AM, Bjørnstad ON, Williams DW (2002) Spatial synchrony in forest insect outbreaks: roles of regional stochasticity and dispersal. Ecology 83:3120–3129],
  [Raffa KF (2001) Mixed messages across multiple trophic levels: the ecology of bark beetle chemical communication systems. Chemoecology 11:49–65],
  [Raffa KF, Aukema BH, Bentz BJ, Carroll AL, Hicke JA, Turner MG, Romme WH (2008) Crossscale drivers of natural disturbances prone to anthropogenic amplification: the dynamics of bark beetle eruptions. Bioscience 58:501–517],
  [Riley CV, Vasey G (1870) Imported insects and native American insects. Am Entomol 2:110–112],
  [Robinet C, Lance DR, Thorpe KW, Tcheslavskaia KS, Tobin PC, Liebhold AM (2008) Dispersion in time and space affect mating success and Allee effects in invading gypsy moth populations. J Anim Ecol 77:966–973],
  [Roland J (1993) Large-scale forest fragmentation increases the duration of tent caterpillar outbreak. Oecologia 93:25–30],
  [Rossi RE, Mulla DJ, Journel AG, Franz EH (1992) Geostatistical tools for modeling and interpreting ecological spatial dependence. Ecol Monogr 62:277–314],
  [Royama T (1984) Population dynamics of the spruce budworm, Choristoneura fumiferana. Ecol Monogr 54:429–492],
  [Royama T, MacKinnon WE, Kettela EG, Carter NE, Hartling LK (2005) Analysis of spruce budworm outbreak cycles in New Brunswick, Canada, since 1952. Ecology 86:1212–1224],
  [Royama T (1992) Analytical population dynamics. Chapman & Hall, London, UK],
  [Safranyik L, Linton DA, Silversides R, McMullen LH (1992) Dispersal of released mountain pine beetles under the canopy of a mature lodgepole pine stand. J Appl Entomol 113:441–450],
  [Safranyik L, Linton DA, Shore TL (2000) Temporal and vertical distribution of bark beetles (Coleoptera: Scolytidae) captured in barrier traps at baited and unbaited lodgepole pines the year following attack by the mountain pine beetle. Can Entomol 132:799–810],
  [Safranyik L, Carroll AL, Régnière J, Langor DW, Riel WG, Shore TL, Peter B, Cooke BJ, Nealis VG, Taylor SW (2010) Potential for range expansion of mountain pine beetle into the boreal forest of North America. Can Entomol 142:415–442],
  [Sambaraju KR, Carroll AL, Zhu J, Stahl K, Moore RD, Aukema BH (2012) Climate change could alter the distribution of mountain pine beetle outbreaks in western Canada. Ecography 35:211–223],
  [Sartwell C, Stevens RE (1975) Mountain pine beetle in ponderosa pine–Prospects for silvicultural control in second-growth stands. J Forest 73:136–140],
  [Schoener TW (1974) Resource partitioning in ecological communities. Science 185:27–39],
  [Sharov AA, Leonard D, Liebhold AM, Clemens NS (2002) Evaluation of preventive treatments in low-density gypsy moth populations. J Econ Entomol 95:1205–1215],
  [Southwood TRE (1978) Ecological methods with particular reference to the study of insect populations. Chapman and Hall, London, UK, 524 pp],
  [Swanson BJ, Johnson DR (1999) Distinguishing causes of intraspecific synchrony in population dynamics. Oikos 86:265–274],
  [Taylor LR (1961) Aggregation, variance, and the mean. Nature 189:732–735],
  [Taylor LR (1984) Assessing and interpreting the spatial distributions of insect populations. Annu Rev Entomol 29:321–357],
  [Taylor AD (1990) Metapopulations, dispersal, and predator-prey dynamics: an overview. Ecology 71:429–433],
  [Taylor SW, Carroll AL, Alfaro RI, Safranyik L (2006) Forest, climate and mountain pine beetle outbreak dynamics in western Canada. In: Safranyik L, Wilson B (eds) The mountain pine beetle a synthesis of biology, management, and impacts on lodgepole pine. Natural Resources Canada, Canadian Forest Service, Victoria, BC, pp 67–94],
  [Tobin PC (2004) Estimation of the spatial autocorrelation function: consequences of sampling dynamic populations in space and time. Ecography 27:767–775],
  [Tobin PC, Sharov AA, Liebhold AM, Leonard DS, Roberts EA, Learn MR (2004) Management of the gypsy moth through a decision algorithm under the Slow-the-Spread project. Am Entomol 50:200–209],
  [Tobin PC, Whitmire SL, Johnson DM, Bjørnstad ON, Liebhold AM (2007) Invasion speed is affected by geographic variation in the strength of Allee effects. Ecol Lett 10:36–43],
  [Tobin PC, Bai BB, Eggen DA, Leonard DS (2012) The ecology, geopolitics, and economics of managing Lymantria dispar in the United States. International Journal of Pest Management 53:195–210],
  [Tobin PC, Parry D, Aukema BH (2014) The influence of climate change on insect invasions in temperate forest ecosystems. In: Fenning T (ed) Challenges and opportunities for the world’s forests in the 21st century. Springer, pp 267–296],
  [Torrence C, Compo GP (1998) A practical guide to wavelet analysis. Bull Am Meteor Soc 79:61–78],
  [Turner MG (2010) Disturbance and landscape dynamics in a changing world. Ecology 91:2833–2849],
  [Walter JA, Meixler MS, Mueller T, Fagan WF, Tobin PC, Haynes KJ (2015) How topography induces reproductive asynchrony and alters gypsy moth invasion dynamics. J Anim Ecol 84:188–198],
  [Walter JA, Sheppard LW, Anderson TL, Kastens JH, Bjørnstad ON, Liebhold AM, Reuman DC (2017) The geography of spatial synchrony. Ecol Lett 20:801–814],
  [Walther G-R, Post E, Convey P, Menzel A, Parmesan C, Beebee TJC, Fromentin J-M, Hoegh- Guldberg O, Bairlein F (2002) Ecological responses to recent climate change. Nature 416:389],
  [Weed AS, Ayres MP, Hicke JA (2013) Consequences of climate change for biotic disturbances in North American forests. Ecol Monogr 83:441–470],
  [Wickman P-O, Rutowski RL (1999) The evolution of mating dispersion in insects. Oikos 84:463–472],
))

#oa-box()
