#import "../template.typ": *

#chapter-title[第 5 章　森林与牧场土壤生物多样性]

#author-line[Stephanie A. Yarwood, Elizabeth M. Bach, Matt Busse, Jane E. Smith, Mac A. Callaham Jr, Chih-Han Chang, Taniya Roy Chowdhury, and Steven D. Warren]

#affil-block(("S. A. Yarwood (*) 马里兰大学环境科学与技术系，美国马里兰州大学公园市，电子邮箱：syarwood@umd.edu", "E. M. Bach 全球土壤生物多样性倡议，科罗拉多州立大学环境可持续性学院，美国科罗拉多州柯林斯堡", "M. Busse 美国农业部林务局太平洋西南研究站，美国加利福尼亚州戴维斯", "J. E. Smith 林业科学实验室，美国农业部林务局太平洋西北研究站，美国俄勒冈州科瓦利斯", "M. A. Callaham Jr 美国农业部林务局南方研究站森林干扰中心，美国佐治亚州雅典", "C.-H. Chang 马里兰大学环境科学与技术系，美国马里兰州大学公园市", "约翰斯·霍普金斯大学地球与行星科学系，美国马里兰州巴尔的摩", "T. R. Chowdhury 太平洋西北国家实验室地球与生物科学部，美国华盛顿州里奇兰", "S. D. Warren 美国农业部林务局落基山研究站，美国犹他州普罗沃",))

== 引言

无论土壤如何定义，土壤都是所有生态系统中多样性最高的。据估计，地球上所有物种中有25–30%的全部或部分生命生活在土壤中（Decaëns et al. 2006）。据估计，一克土壤中含有1 × 10⁹个微生物，其种群规模大致相当于非洲的人口数量（Microbiology by Numbers 2011）。同样的一克土壤可能含有4000个物种。然而，它们只是一个更大食物网的一部分，该食物网还包括线虫（线虫门 Nematoda）、跳虫（弹尾目 Collembola）和其他动物区系（图 5.1）。土壤动物区系的数量同样惊人（例如，每1 m²中有40,000只跳虫）。从微生物到鼹鼠（鼹鼠科 Talpidae）的土壤生物，促进作物生长和畜牧生产（Barrios 2007; Kibblewhite et al. 2008）、产生抗生素（Wall et al. 2015）、控制表层土壤和地下水中的养分负荷（De Vries et al. 2011），并调节温室气体排放（Singh et al. 2010）。理解控制土壤群落规模和组成的过程以及生物多样性的功能意义具有挑战性。许多微生物和土壤动物利用相同的碳（C）源，并将其中至少一部分C矿化为二氧化碳（CO₂），但在任何土壤生态系统中，特化生物都能分解木质素、转化含氮（N）分子并产生甲烷（CH₄）。然而，很少有研究系统地检验生物多样性在维持一般功能和特化功能方面的作用。一项研究报告称，当使用加热实验性地减少微生物生物量时，氮循环功能出现丧失（Philippot et al. 2013b），但较不剧烈的变化也可能导致功能转变，而这些转变用我们目前的一些测量方法（如土壤酶测定（Burns et al. 2013）或气体通量）无法检测到。干扰、发育和气候变化可能影响森林和牧场土壤的功能能力，但目前我们对这些情景下土壤群落的抵抗力和恢复力知之甚少（Allison and Martiny 2008; Coyle et al. 2017）（专栏 5.1）。

若干研究已报道了干扰后土壤生物多样性的变化。例如，在冰川退缩（Sigler and Zeyer 2004）和土地抬升（Yarwood and Högberg 2017）形成的中间龄期土壤中，已观察到细菌多样性增加，而成熟土壤通常含有更多的土壤动物，这一现象可由中度干扰假说解释（Connell 1978; Huston 2014）。土壤食碎屑动物也随植物凋落物的分解而呈现演替格局，这种精细尺度的时间演替很可能促成了土壤中发现的高多样性（Bastow 2012）。这两种情况都凸显了立地遗留效应和时间变化对决定物种丰富度的重要性。这就引出了一个问题：我们如何解释大多数仅在单一时间点调查土壤生物区系的研究？土壤大量的功能冗余（高生物多样性）被认为有助于抗性和恢复力，但已有许多研究观察到土壤群落对干扰的敏感性（Shade et al. 2012）。群落变化是否导致功能变化在很大程度上仍不清楚，但有一种模型表明，理解生物多样性的丧失不仅需要了解干扰发生时环境条件下生态系统的功能，还需要了解群落在不同环境条件下如何发挥功能（Fetzer et al. 2015）。换言之，生物多样性的丧失可能不会立即影响功能，但其变化可能改变土壤的功能容量，并影响环境条件变化时的响应。

#fig("5.1", "/figures/fig_5_1.png", [图 5.1土壤生物在多营养级食物网中相互联系。（插图由马里兰大学 S. Yarwood 绘制）], width: 15.80cm)

#boxhead[框 5.1 抗性与恢复力 预测群落将如何对干扰作出反应，需要同时了解群落的抗性和恢复力。抗性是指群落在被干扰改变之前所能承受的干扰水平。在这种情况下，可利用沿梯度（如火灾强度梯度）的干扰前和干扰后测量来建立该指标（Cowan et al. 2016）。已有若干关于土壤抗性的研究（综述见 Griffiths and Philippot 2013）。然而，测量恢复力更为复杂。恢复力定义为群落在干扰后恢复到其原始状态的速率（Allison and Martiny 2008）。抗性可在两个时间点之间测量，而恢复力则需要在干扰事件之后、往往是在未明确界定的时间范围内进行监测。干扰还可能导致一个新的稳定状态，该状态在功能上甚至可能与干扰前的状况相似，但这也难以确定（Shade et al. 2012）。]

为增加另一层复杂性，用于研究土壤群落的方法已经发生变化，新方法已被采用数十年。在漫长的基于培养和显微镜方法的历史之后，脂质和核酸等生物标志物的使用如今已司空见惯。然而，利用高通量测序技术充分捕捉土壤生物多样性仅在过去十年才出现，而用于分析这些数据的便捷计算工具仍在开发中。试图调和采用不同方法所获得的观察结果仍然具有挑战性，但随着土壤生态学界通过地球微生物组计划（Earth Microbiome Project）、全球凋落物无脊椎动物分解实验（GLIDE）（Wall et al. 2008）及其他倡议推动一致性提高，这有望变得更容易。许多新兴的土壤生物多样性研究，特别是针对微生物和小型动物的研究，以DNA（脱氧核糖核酸）为目标以捕捉整个群落。然而，这种方法也可能因休眠而存在问题。在任何时候，土壤中检测到的所有细胞中可能有25–50%处于休眠状态（Lennon and Jones 2011），而DNA同时包含活跃和非活跃的群落。除休眠之外，人们也日益认识到土壤中含有胞外残留DNA（Carini et al. 2016; Dlott et al. 2015）。残留DNA使我们对当前群落的理解复杂化，因为它同时反映了当前状况和遗留状况。就残留DNA而言，在提取前用DNAse处理土壤可能会消除这一非活跃库（Lennon et al. 2017），但这并不常用。还应指出，残留DNA可用于研究蚯蚓等土壤动物（Ficetola et al. 2015）。残留DNA和非活跃细胞很可能阻碍了将生物群落与目标功能联系起来的努力。在本章末尾，我们将讨论其他可能为结构-功能关系提供更好见解的新兴方法。

在讨论新方法之前，本章将介绍构成土壤群落的各种类群，重点介绍美国森林和牧场土壤中各类生物已知的趋势。在讨论这些格局时，将承认这一告诫：所使用的所有方法都有局限性以及可能无法满足的基本假设，而且难以在使用不同方法的研究之间进行比较。在介绍各类群之后，我们考虑影响土壤生物的土壤生境特性，如土壤质地和植物群落。我们还将讨论周期性干扰（例如来自火灾或入侵物种）和长期气候变化对土壤生物学的可能影响。最后，我们将展望森林和牧场土壤生物学的未来，重点介绍有望加深我们对土壤生物多样性认识的新兴方法和长期研究。

== 土壤生物的主要类群

=== 病毒

病毒颗粒在各生态系统中的丰度差异极大；在炎热沙漠土壤中仅计数到几百个病毒，但森林和湿地每克干重可含 10⁹ 个病毒（Kimura et al. 2008）。目前对土壤病毒的了解甚少，仅有少数研究对其进行了计数和表征。大多数文献将土壤病毒描述为噬菌体，部分原因是土壤中细菌数量众多，且噬菌体一直是大多数研究的对象。目前仅有约 2000 种已描述的土壤病毒，这一数量过低，难以对任何多样性预测建立信心（Williamson et al. 2017）。在水生系统中，10–50% 的细菌细胞裂解由病毒引起，但其对细菌和其他土壤种群的影响尚不确定，需要更多研究（Williamson et al. 2017）。

#tbl("t5_1", "表5.1 土壤生物多样性与丰度的估计值", block(width: 100%)[
#table(
  columns: (1.5fr, 1.4fr, 1.3fr),
  stroke: (x: 0.45pt + luma(120), y: 0.45pt + luma(120)),
  inset: 3pt,
  table.hline(stroke: 0.8pt + luma(70)),
  table.header(
    [#text(weight: "bold", size: 8.0pt, "类群")], [#text(weight: "bold", size: 8.0pt, "每单位土壤量或面积的多样性")], [#text(weight: "bold", size: 8.0pt, "丰度（估计值）")],
  ),
  table.hline(stroke: 0.6pt + luma(70)),
  [#text(size: 8.0pt, "原核生物")], [#text(size: 8.0pt, "100–9000")], [#text(size: 8.0pt, "4–20 × 109 cm−3")],
  [#text(size: 8.0pt, "")], [#text(size: 8.0pt, "基因组当量 cm−3")], [#text(size: 8.0pt, "")],
  [#text(size: 8.0pt, "真菌")], [#text(size: 8.0pt, "200–235")], [#text(size: 8.0pt, "100 mg−1")],
  [#text(size: 8.0pt, "")], [#text(size: 8.0pt, "操作分类单元 g−1")], [#text(size: 8.0pt, "")],
  [#text(size: 8.0pt, "丛枝菌根真菌 AMF（物种）")], [#text(size: 8.0pt, "10–20 m−2")], [#text(size: 8.0pt, "81–111 m cm−3")],
  [#text(size: 8.0pt, "原生生物")], [#text(size: 8.0pt, "600–4800 条序列 g−1")], [#text(size: 8.0pt, "104–107 m−2")],
  [#text(size: 8.0pt, "线虫（属）")], [#text(size: 8.0pt, "10–100 m−2")], [#text(size: 8.0pt, "2–90 × 105 m−2")],
  [#text(size: 8.0pt, "线蚓")], [#text(size: 8.0pt, "1–15 ha−1")], [#text(size: 8.0pt, "12,000– 311,000 m−2")],
  [#text(size: 8.0pt, "弹尾纲")], [#text(size: 8.0pt, "20 m−2")], [#text(size: 8.0pt, "1–5 × 104 m−2")],
  [#text(size: 8.0pt, "螨类（甲螨亚目，Orbatida）")], [#text(size: 8.0pt, "100–150 m−2")], [#text(size: 8.0pt, "1–10 × 104 m−2")],
  [#text(size: 8.0pt, "等足目")], [#text(size: 8.0pt, "10–100 m−2")], [#text(size: 8.0pt, "10 m−2")],
  [#text(size: 8.0pt, "倍足纲")], [#text(size: 8.0pt, "10–2500 m−2")], [#text(size: 8.0pt, "110 m−2")],
  [#text(size: 8.0pt, "蚯蚓（寡毛纲）")], [#text(size: 8.0pt, "10–15 ha−1")], [#text(size: 8.0pt, "300 m−2")],
  table.hline(stroke: 0.8pt + luma(70)),
)
], extra: "这些估计值应视为大致平均值并谨慎使用，因为它们仅基于少量研究", notes: (), breakable: true)

#tbl-note[修改自 Bardgett 和 van der Putten（2014），其中包含额外的参考文献]

=== 细菌与古菌

原核生物是土壤中数量最多的细胞生物，代表了地球上DNA多样性的很大一部分（表5.1）。在陆地生态系统中，细菌的数量大大超过古菌，包括森林土壤，其中古菌仅占群落的2%（Bates et al. 2011）。在森林和草地中，优势古菌类群与推定鉴定出的氨氧化菌相符（Bates et al. 2011），表明它们对土壤功能的贡献可能较为有限。相比之下，细菌包含广泛的功能类群：化能异养菌、化能自养菌和光合蓝细菌（图5.2f）。特别是在干旱牧场，蓝细菌在生物土壤结皮中具有重要作用（Briske 2017）（框5.2，框图5.1和5.2）。尽管酸杆菌门、变形菌门和疣微菌门等主要细菌门在土壤中广泛分布，但也存在大量没有培养代表且功能未知的候选门（Youssef et al. 2015）。许多研究侧重于比较不同土壤类型之间的组成差异。就古菌和细菌而言，已发现土壤pH与不同类型生态系统中的群落组成相关（Fierer et al. 2009）。尽管pH、矿物学和质地等土壤特征似乎结皮生物在全球大气中分布和扩散，只要气候和大气条件允许，它们就会在任何地方和任何时候沉降（Warren et al. 2017）。它们存在于所有生态系统中，但在密林、草地、冰川和冰盖中分布较少，因为这些地方它们很少接触矿质土壤。生物土壤结皮的生态作用多种多样，包括养分循环、水文学和土壤稳定（Belnap and Lange 2001; Warren 1995; Weber et al. 2016）。土壤结皮还是原生动物、线虫、缓步动物、轮虫、螨类、弹尾目甚至更大的节肢动物和软体动物的重要食物来源（Weber et al. 2016）。鉴于所涉及的数千个物种及其多样性、丰度、多样性和生态作用，生物土壤结皮生物在牧场土壤生物多样性中发挥着重要作用。生物土壤结皮及其生态功能可受到多种因素的干扰，包括牲畜践踏（Warren and Eldridge 2001）、越野车辆（Wilshire 1983）和火灾（Johansen 2001），这些在牧场中都很常见。对影响细菌组成最为重要，在一些森林土壤比较中，植被群落物种组成的变化已与微生物群落的变化相关联（Urbanová et al. 2015; Uroz et al. 2016）。

#fig("5.2", "/figures/fig_5_2.png", [图5.2 土壤是地球上超过25%的生物多样性的家园，包括（a）黏菌（原生生物）、（b）蚯蚓（寡毛纲）、（c）白蚁（蜚蠊目）、（d）线虫（线虫纲）、（e）跳虫（弹尾目，Dicyrtoma fusca var. rubrocula）、（f）细菌，以及（g）马陆（多足亚门）和蘑菇（真菌，青褶伞属Chlorophyllum）。（图片来源：（a）Creative Commons, Stu’s Images；（b）Creative Commons slappytheseal；（c）M. Bertone；（d）D. Robson；（e）V. Gutekunst；（f）P. Turconi/Fondazione, Istituto Insubrico di Ricerca per la Vita；（g）A. Harrington。所有图片均经许可使用）], width: 15.80cm)

#boxhead[专栏 5.2 生物土壤结皮 生物土壤结皮发育于微小的细菌、蓝细菌、藻类、非地衣化真菌、地衣、苔藓植物及类似微生物以各种组合占据土壤表面及上部数毫米之处（专栏图 5.1 和 5.2）。历史上，它们曾被称为隐生结皮、隐花结皮、微生物结皮、微植物区系结皮、微植物结皮或有机成因结皮。生物土壤结皮及作为结皮组成部分的生物，当干扰或干旱（或二者兼有）限制了维管植物覆盖并为其定殖创造机会时，可在广泛的生态、演替和气候条件下以个体或共生体的形式存在。然而，它们在干旱和半干旱生态系统中最为普遍，这些系统中维管植物覆盖和多样性通常较低，从而留下大片区域可供上述某些生物类群的组合定殖。]

#boxhead[专栏图 5.1 一块土壤结皮，其下方悬垂着蓝细菌。（照片来源：Steve Warren，美国农业部林务局。）]

#boxhead[专栏图 5.2 细质地土壤中蓝细菌结皮的表面。（照片来源：Steve Warren，美国农业部林务局。）]

=== 真菌

在所有土壤类型中，真菌既包括属于若干分类群的单细胞酵母，也包括丝状物种，其中最大的丝状物种跨度达 9.6 km²。由于具有可见的子实体，森林真菌已被研究了数百年，但其地上结构与地下结构之间的联系仅在过去几十年间得到研究。子实体采集和更近期的 DNA 分析均有助于凸显植物群落在塑造真菌群落方面的重要性。据估计，北方森林土壤中全部碳的 25% 来自真菌生物量（Högberg et al. 2011），其中大部分属于菌根真菌。然而，菌根真菌的类型因生态系统而异，北方森林和苔原系统分别以ectomycorrhizal（EM）真菌和杜鹃花类菌根为主。太平洋西北部的针叶林也以 EM 真菌为主，其中一些产生可覆盖 40% 森林地表的菌丝垫（Kluber et al. 2010）。与植物生物多样性随纬度降低而增加不同，EM 真菌呈现相反的趋势（Tedersoo and Nara 2010）。阔叶林和以草本植物为主的生态系统往往宿主丛枝菌根真菌（AMF）。与由众多担子菌和子囊菌物种所代表的 EM 真菌不同，丛枝菌根真菌亲缘关系相对较近，全部属于球囊菌纲。

除共生和互利共生真菌外，腐生真菌和寄生真菌同样塑造着植物群落并提供重要的生态系统服务。木质素降解担子菌在降解木质素方面具有独特能力，在森林中表现为可见的白腐现象。此外，担子菌和子囊菌降解纤维素，导致倒木发生褐腐。真菌病原体能够显著改变森林面貌，例如荷兰榆树病导致英国和美国1亿棵榆树（Ulmus spp.）死亡，以及枯萎病导致美国35亿棵栗树（Castanea dentata）死亡（Fisher et al. 2012）。除这些历史性暴发外，还有许多其他致病真菌被认为是新发传染病的病因。自2000年代初以来，由入侵性红湾小蠹（Xyleborus glabratus）传播的月桂枯萎病菌（Raffaelea lauricola）已导致美国东南部红湾树（Persea borbonia）及其他乡土树种大面积死亡。分子技术已成为研究真菌日益重要的工具，既用于研究其互利共生关系，也用于病原体追踪。然而，土壤真菌在公共序列数据库中的代表性不足，土壤文库中通常有三分之一的真菌DNA序列与未知物种相匹配（Smith and Peay 2014）。

=== 原生生物

原生生物分为七个主要分类群：红藻和绿藻（Archaeplastida）、变形虫门（Amoebozoa）、后鞭毛生物（Opisthokonta）、不等鞭毛类（Stramenopiles）、囊泡虫类（Alveolata）、有孔虫界（Rhizaria）和古虫界（Excavata）（Orgiazzi et al. 2016）。在变形虫门中，黏菌是研究较为深入的类群之一，主要描述于温带森林（图 5.2a）。这些生物具有复杂的生命周期，涉及大量的社会性相互作用。在繁殖过程中，它们形成多核且肉眼可见的复杂结构（Stephenson 2011）。尽管许多原生动物以细菌为食，但有证据表明存在选择性摄食。原生生物的活动通常未被纳入微生物群落组成的调查中（Bonkowski et al. 2009; Geisen 2016）。虽然线虫等较大的食细菌者取食土壤中成片的细菌，但原生生物通常以单个细胞为食。原生生物既直接又间接地影响植物生长：直接通过促进氮矿化，间接通过根际内的选择性捕食（Ekelund et al. 2009）。利用稳定同位素标记，Crotty等人（2012）证明了变形虫在土壤食物网中的核心作用。当研究人员将标记的变形虫添加到草地和林地土壤中时，他们能够追踪该标记进入多种土壤微型动物和中型动物物种体内。

=== 微型动物

土壤中的动物按体型大小而非功能或分类属性进行划分（Coleman et al. 2018）。第一类群为微型动物，体型小于 0.1 mm，包括缓步动物（缓步动物门）、轮虫（轮虫门）和线虫（线虫门）（图 5.2d）。线虫又称圆虫，分布广泛且多样性丰富，已描述物种超过 14,000 种（Kergunteuil et al. 2016）（图 5.2d）。土壤线虫特化于多种食物来源。目前已描述出八种不同的线虫取食策略，包括取食细菌、真菌、植物和其他线虫（Orgiazzi et al. 2016）。这些取食策略意味着线虫常出现于土壤食物网的多个营养级中（图 5.1），对碳流动具有重要意义，并且是微生物与动物之间的纽带。已有观察表明，线虫多样性在森林中高于其他生态系统（Ettema and Yeates 2003），而林龄对线虫群落和取食通道有重大影响（Zhang et al. 2015）。线虫群落结构因树种而异（Keith et al. 2009），并受森林火灾（Butenko et al. 2017）和放牧（Wang et al. 2006）的影响。反过来，线虫可以改变真菌和细菌群落（Blanc et al. 2006），并可通过增强氮和磷（P）的矿化来促进植物生长（Gebremikael et al. 2016）。北美线虫群落的研究主要集中于农业和草地样地，但需要开展更多森林线虫研究以填补这一重要的知识空白。

=== 中型动物

中型动物体型处于 2–20 mm 的中间范围，包括线蚓或仙女虫（线蚓科）、螨类（蜱螨亚纲）、跳虫（弹尾目）、蚖类（原尾目）、双尾类（双尾目）和拟蝎（拟蝎目）。中型动物取食细菌、真菌、植物碎屑以及微型动物，包括线虫、缓步动物和轮虫。线蚓是小型分节蠕虫，主要取食细菌、真菌，并在较小程度上取食死亡植物材料。它们比蚯蚓小，是寒冷、潮湿生态系统中土壤群落的重要成员（Orgiazzi et al. 2016）。跳虫是小型节肢动物，具有六条腿，背部有一个短管（黏管），有助于平衡体液和电解质（Orgiazzi et al. 2016）（图 5.2e）。研究表明，跳虫优先取食真菌和植物（Ruess et al. 2007），包括腐生真菌和菌根真菌。取食丛枝菌根推测会妨碍植物生长，但近期一项研究表明，弹尾目通过抑制丛枝菌根产孢来促进植物生长，这实质上是使真菌维持活跃生长状态（Ngosong et al. 2014）。在约 7000 种跳虫中（Deharveng 2004），有些分布于多种生态系统，另一些则是专性种。在不同森林类型中，跳虫群落随树种而变化，针叶树与阔叶树之间观察到的差异最大（Sławska et al. 2017）。森林中有许多螨类物种捕食其他微型节肢动物，包括跳虫和蚖类，它们可用作某些致病微生物和微型动物的生物防治因子（Schneider and Maraun 2009）。

=== 大型动物

大型动物群包括蚂蚁（蚁科 Formicidae）、白蚁（蜚蠊目 Blattodea）、潮虫或鼠妇（等足目 Isopoda）、蜈蚣、马陆、少蚰、综合纲（多足亚门 Myriapoda）、蚯蚓、甲虫（鞘翅目 Coleoptera）以及众多昆虫幼虫（图 5.2b、c 和 g）。要归入这一组，动物必须大于 2 mm。

蚂蚁无处不在，是宝贵的生态系统工程师，它们通过地下通道使土壤通气并增强排水（Nemec 2014）。蚂蚁的活动还会导致土壤有机质分布的改变，因为有些种类将底土物质带到地表并埋藏有机质，而另一些种类则将大量地表有机质和新鲜叶片搬运到矿质土壤中（Orgiazzi et al. 2016）。北美原产的蚂蚁约有 1000 种（Miravete et al. 2014），此外可能还有几百种外来蚂蚁，它们大多见于城市环境。尽管大多数蚂蚁的引入似乎对森林和牧场生态系统影响甚微，但也有值得注意的例外。从南美洲引入美国南部的红火蚁（Solenopsis spp.）减少了其他无脊椎动物的种群，并阻碍了一些鸟类种群，其蜇刺可导致牲畜失明或死亡（Belnap et al. 2012）。自 20 世纪 30 年代引入以来，火蚁一直在美国南部持续扩散，据估计这一入侵每年造成 10 亿美元的损失（Pimentel 2014）。

一项从康涅狄格州到佛罗里达州的东部硬木林调查显示，所有大型无脊椎动物中 52% 为蚂蚁，45% 为白蚁。白蚁是木材中数量最多的生物（King et al. 2013）（图 5.2c）。与蚂蚁一样，白蚁常被视为害虫物种，但白蚁也是南部森林中主要的木材降解者，它们可在 3 年内消耗新沉积木材的 15–20%（Ulyshen et al. 2014）。它们不仅直接影响木质残体的分解速率，还改变细菌和真菌种群（Ulyshen et al. 2014）。蚂蚁和白蚁都会产生可抑制腐木中微生物活动的抗菌化合物。Ulyshen 等人（2014）观察到，在有无大型无脊椎动物的木材中，木材分解速率相同，这很可能是由于微生物种群受到抑制。关于森林和牧场系统中大型无脊椎动物与微生物之间联系的研究还很少。

蚯蚓是环节动物（分节蠕虫），具有物理改造土壤的能力。因此，它们被称为生态系统工程师。根据偏好的食物来源，蚯蚓具有三种不同的行为特征。表栖种生活在凋落物层中，取食新鲜有机质。内栖种生活在矿质土壤中，取食土壤基质中的微生物生物量和其他形式的有机质。深栖种建造永久性洞穴，通过将地表的叶片拖入洞穴并在这些叶片周围排泄矿质土壤，将凋落物与矿质土壤混合。大多数蚯蚓物种或多或少都对表层土壤的生物扰动起作用，导致地表沉积物质与矿质土壤混合（Orgiazzi et al. 2016）。尽管北美未受冰川作用地区的许多生态系统含有本土蚯蚓种群，但蚯蚓的入侵已显著改变了一些美国阔叶林（见“入侵生物塑造土壤生物多样性”一节）。

=== 大型动物

土壤大型动物包括哺乳动物、爬行动物和两栖动物。鼹鼠（如 Scalopus aquaticus）、田鼠（田鼠亚科 Arvicolinae，田鼠族 Arvicolini）、小鼠（Mus spp.）、囊鼠（囊鼠科 Geomyidae）、草原犬鼠（Cynomys spp.）、雪貂（Mustela putorius furo）和獾（如 Taxidea taxus）是最常见的一些土壤栖息者。这些哺乳动物在土壤中挖掘，改变空气和水在土壤中的流动。它们还可能将食物拖入地下，供其他土壤生物利用。两栖动物如蚓螈（蚓螈目 Gymnophiona）和蝾螈（有尾目 Caudata）可以生活在土壤中或土壤表面，并能对死亡植物凋落物的分解产生重大影响。

爬行动物包括龟（龟鳖目 Testudines）、陆龟（陆龟科 Testudinidae）、蛇（蛇亚目 Serpentes）和蜥蜴（蜥蜴亚目 Sauria），即使成体主要生活在地表以上，也常在土壤中产卵（Orgiazzi et al. 2016）。有几种蛇生活在凋落物层中或营弱穴居生活。这些蛇捕食昆虫和其他无脊椎动物，较大的物种捕食田鼠、鼹鼠和鼩鼱等土壤栖息哺乳动物。一些穴居哺乳动物（如囊鼠和草原犬鼠）是重要的地下食草动物，在其数量丰富的生态系统中可对植物生产力和植物群落动态产生显著影响。在某些情况下，这些动物通过建造可存续数世纪的土丘，能对局部地形产生显著影响。鼹鼠是重要的土壤栖息哺乳动物，影响土壤通气，并捕食多个土壤无脊椎动物类群（在某些生态系统中包括大量蚯蚓）。当其数量丰富时，它们的筑丘活动是生物扰动的另一重要来源。

== 土壤生境

=== 质地与团聚

土壤栖息地的核心在于由结构、生态位以及迷宫般的孔隙网络组成的复合体，它们在从团聚体到景观的所有空间尺度上各不相同，这有助于解释土壤生物无与伦比的多样性（Young and Crawford 2004）。研究土壤最引人入胜且最具挑战性的现实之一是其异质性。例如，好氧和厌氧过程可以发生在同一土壤剖面中，甚至可以同时进行。饱和度的变化可以发生在几毫米之内，水分能够渗入土壤团聚体，并在原本排水良好的土壤中形成微厌氧空间。氧化还原变化不仅由水分运动引起，生物热点也能迅速耗尽微孔隙中的氧气，从而导致厌氧状态（Raynaud and Nunan 2014）。土壤生态学家必须不断将生物群落与非生物土壤条件结合起来，以理解生物体在原位可能经历的环境。

#fig("5.3", "/figures/fig_5_3.png", [图 5.3 土壤内部结构大小的比较], width: 15.80cm)

土壤质地和结构是土壤栖息地的基础组成部分（图 5.3）。质地指土壤矿物（砂粒、粉粒、黏粒）的粒径分布，结构则是矿物、有机质和孔隙空间在三维上排列成不同大小团聚体的方式（Wall et al. 2012）。团聚体的形成取决于土壤有机质、真菌菌丝、分泌物、蚯蚓粪、根系、黏粒以及金属离子的离子桥联作用（Bronick and Lal 2005）。将微团聚体和宏团聚体分类（Six et al. 2000）为理解物理栖息地如何影响土壤生物区系提供了框架。微团聚体（20–50 μm）保护土壤碳免受分解、保护微生物生物量免受捕食（Li et al. 2016），并支持更高的微生物多样性（Bach et al. 2018）。微团聚体还因强结合和胶结特性而在物理上保持稳定，使其能够抵抗自然和人为干扰的破坏。宏团聚体（\>250 μm）排列较为松散，对生物提供的保护较少。它们也更容易受到森林和牧场干扰的破坏（Li et al. 2016）。

孔隙空间是土壤生物的主要栖息地（图 5.3）。与团聚体一样，孔隙空间在大小、功能和主要生物类型方面也存在差异。微孔（\<0.15 μm）几乎排斥所有生物，并在植物根系无法吸收的张力下保持水分。中孔（0.15–30 μm）为细菌、真菌和微型动物群（如原生动物、线虫）提供栖息地，并含有植物有效水；大孔（\>30 μm）对重力水流至关重要，并为真菌菌丝和中型动物群提供栖息地。较大的土壤生物（如蚯蚓、蚂蚁、白蚁）充当土壤工程师，因为它们的运动需要推开并混合土壤颗粒。孔径分布调控着水、气体、养分、热量和生物在土壤中的运动与繁衍（Wall et al. 2012）。土壤异质性促成了生物活动的热点，并支持较高的功能冗余（Wall et al. 2012; Wilhelm et al. 2017a）。生物可能在物理上与邻近的捕食者或资源竞争者隔离，藏在微孔的安全庇护之中，或者相反，在孔隙大小连续性充足的地方经历广布性的生与死。孔隙空间的排列和总体积调节着土壤生物的微气候（Jury et al. 1991）。因此，温度波动在土壤表层附近最大，并随土壤深度因土壤孔隙的隔热效应而减弱（Busse et al. 2010）。

可以对土壤物理栖息地及其对土壤生物多样性的影响作出概括。例如，粗质地的砂质土壤支持最适应水分和养分限制胁迫的生物。较细质地的土壤提供更多样化的结构栖息地，从而导致土壤生物多样性相对较高。然而，由于物理栖息地与气候、地形、植物群落、时间和立地干扰之间不可预测的相互作用，概括并不总是有用的。因此，关于栖息地条件及其与森林和牧场土壤生物多样性关系的推论仍在不断发展，最好逐立地加以审视。

=== 土壤化学

随着原生矿物风化为黏土，带电表面和阳离子交换量增加。土壤有机质附着在矿物表面，黏土和有机质的积累共同导致土壤溶液中氢离子（H+）增加。大量研究报告称，微生物组成与土壤 pH 相关（Fierer and Jackson 2006; Fierer et al. 2009）。土壤 pH 由土壤中众多生化反应和矿物学决定（Fernández-Calviño et al. 2011）。土壤生物区系与矿物学之间的关系可能随生态系统年龄而变化。有人提出假说认为，在生态系统发育早期，生物学塑造了矿物学。例如，地衣分泌有机酸，溶解矿物以获取养分。然而，随着生态系统老化，一些养分从系统中流失，此类缺乏会限制生物区系（Brantley et al. 2011）。

矿物的分子组成各不相同，可被土壤生物优先风化。这方面最著名的例子涉及菌根真菌的作用，它们能够风化含磷矿物（Quirk et al. 2012）。细菌也能定殖于特定矿物。例如，生物浸出利用定殖于含铁（Fe）和硫（S）矿物上的硫酸盐还原菌来回收贵金属（Hutchens 2009）。尽管酸性森林土壤中的养分获取主要归因于菌根共生，但好氧细菌可定殖于黑云母等矿物，使 Fe 和 P 更易被植物利用（Uroz et al. 2009）。动物对土壤的生物扰动可使下层土壤被带到地表，暴露于地表风化过程。此外，土壤通过蚯蚓肠道会显著提高矿物风化速率（Carpenter et al. 2007; Resner et al. 2011）。

重金属也会影响森林和牧草地。在森林中，重金属可改变林下层（Stefanowicz et al. 2016）和土壤生物区系（Tyler et al. 1989）。美国约有 50,000 处地点的金属浓度高于 1–6.5 ppm 的正常范围（Bothe and Słomka 2017）。美国每年花费 60–80 亿美元修复受金属污染的区域（Gall et al. 2015）。重金属浓度及其生物有效性的影响呈斑块状分布，这使得追踪毒性和量化生态系统效应变得困难。基于实验室的研究评估了细菌毒性水平，但与原位测量并不相符（Giller et al. 2009）。重金属对土壤微生物区系的影响通常包括微生物生物量减少和群落组成转变（Gall et al. 2015），尽管金属可分布在整个土壤食物网中，但重金属耐受性差异很大。例如，蚯蚓和甲螨似乎对重金属敏感，而跳虫的耐受性更强（Tyler et al. 1989）。

=== 根际

根际是围绕植物根系并受其影响的土壤，其中进行着大量生物地球化学过程。由于植物根系系统固有的复杂性和多样性，根际并非一个大小或形状可界定的区域，而是包含沿根系径向和纵向均发生变化的化学、生物和物理性质梯度（图 5.4）。根系每年可释放 10–250 mg C g−1，约占其光合固定 C 总量的 10–40%（Jones et al. 2009）。

#fig("5.4", "/figures/fig_5_4.png", [图 5.4 微生物与拟南芥（Arabidopsis）植物根际或根区结合的横截面视图。（图片来源：扫描电子显微镜图像拍摄于美国能源部环境分子科学实验室，华盛顿州里奇兰，由 Alice Dohnalkova 着色）], width: 15.80cm)

释放化合物的组成和数量可受植物物种、冠层位置、气候条件、食草作用、养分缺乏或毒害以及周围土壤性质的影响。分泌的化合物包括有机酸、氨基酸、蛋白质、糖类、酚类及其他次生代谢物，这些物质是土壤微生物易于利用的底物。这些化合物影响根际过程，包括养分获取（如Fe和P的获取）、化感作用、趋化性（如根瘤菌与豆科植物之间）以及促进有益微生物在根表面的定殖（如枯草芽孢杆菌 Bacillus subtilis、荧光假单胞菌 Pseudomonas fluorescens）（Bais et al. 2004; Park et al. 2004）。

根系构型由植物物种以及生物和非生物土壤条件决定。土壤中养分的分布是不均一的，植物在感知到养分存在时可改变其形态。它们能够向根系分配更多资源并引导根系生长。例如，牧场草类如入侵性的旱雀麦（Bromus tectorum）具有很大的根系可塑性，使其能够迅速利用富养斑块（Arredondo and Johnson 1999）。从石灰性土壤中获取养分涉及根际过程，如分泌活化磷的羧酸盐（Hinsinger 2001）或释放螯合Fe的植物铁载体（Ma et al. 2003; Robin et al. 2008）。

越来越多的研究指出植物根际对塑造土壤微生物群落遗留效应（Philippot et al. 2013a）和线虫多样性（Keith et al. 2009）的影响。有证据表明，根际中植物根系、微生物与土壤之间的相互作用具有长期的、进化上的维度（Lambers et al. 2009）。除了这些相互作用在种植系统中的作用外，近期人们关注根际动态如何影响恢复的成功（Kardol and Wardle 2010; Philippot et al. 2013a）。重建互惠关系和限制病原体负荷现已被公认为恢复工作的组成部分。

== 干扰对土壤生物多样性的影响

=== 压实

保持适当的土壤孔隙度是森林土壤管理最重要的目标之一（Powers 2006），许多森林早已制定了扰动阈值的长期指导准则。采伐过程中的土壤压实和车辙令人担忧，因为它们常常改变总孔隙度、孔径分布和孔隙连续性，并可能导致土壤质量和植物生产力发生不利变化（Powers et al. 2005）。采伐后常见压实导致的大孔隙度下降，同时随着大孔隙尺寸减小，中孔隙度和微孔隙度相应增加（Shestak and Busse 2005）。由于大孔隙度降低，水分入渗速率减慢，并可能对侵蚀潜力、黏质土壤中的涝渍以及土壤生物的间接变化产生影响。此外，大孔隙的塌陷意味着土壤大型动物区系和中型动物区系栖息地的丧失，导致其丰度和多样性下降（Battigelli et al. 2004）。扰动往往不可避免，但可以通过采用最佳管理措施加以缓解，例如在指定的集材道上或在冻结或干燥的土壤表面作业（Craigg et al. 2015）。长期存在的联邦指导准则建议将压实限制在按空中投影面积计不超过土地面积的 15%（Page-Dumroese et al. 2000）。然而，许多地区已废弃这一用意良好却效果不佳的准则，因为它未考虑坡度、微地形或地表与地下水流的多变格局。

#fig("5.5", "/figures/fig_5_5.png", [图 5.5(a) 2003 年，B&B 火灾烧毁了俄勒冈州中部的德舒特国家森林和威拉米特国家森林、杰斐逊山荒野区以及沃姆斯普林斯保留地超过 36,422 公顷的土地。在一些区域，整根原木都被火烧尽。大型木质材料燃烧产生的强烈高温导致土壤氧化，使土壤颜色明显由黑色变为深浅不一的红色。烧尽整根原木或树桩的高强度火灾影响的面积相对较小，但可对土壤产生深远影响。严重火灾之后，土壤可能几乎丧失全部生物活性，而恢复所需的时间尚不清楚。（照片来源：Doni McKay，美国农业部林务局。）(b) 2013 年春季在俄勒冈州中部德舒特国家森林 Pringle Falls 实验林，通过燃烧平行堆叠的大型倒木实施高强度土壤燃烧处理后的火后照片（Cowan et al. 2016; Smith et al. 2016）。（照片来源：Ariel D. Cowan，俄勒冈州立大学，经许可使用。）(c) 照片显示 2002 年 Biscuit 火灾后的春季，火后羊肚菌（Morchella spp.）在密花石栎（Notholithocarpus densiflorus）的落叶间出菇；该场大火烧毁了俄勒冈州南部和加利福尼亚州北部锡斯基尤国家森林近 202,343 公顷（2020 平方千米）的土地。（照片来源：Jane E. Smith，美国农业部林务局）], width: 15.80cm)

压实和土壤破坏在牧场系统中构成了相似的挑战。在西部山间地区，牛群放牧已经影响了河岸带土壤，导致河岸侵蚀、河岸压实以及土壤结皮的破碎（专栏 5.2）。1934 年的《泰勒放牧法》为公共土地上的放牧制定了指导方针，但放牧与生态系统保护之间的平衡仍然是一个有争议的问题。一项长期研究观察到，重度放牧会导致土壤碳的损失以及微生物群落的变化（Ingram et al. 2008）。在全球范围内，大型食草动物的放牧——如牛（Bos taurus）、驼鹿（Alces alces）或牦牛（Bos grunniens）——会减少土壤动物和微生物，但响应幅度因生物群系而异（Andriuzzi and Wall 2017）。在一项长期实验中，践踏导致细菌生物量下降，并尤其引起蓝细菌群落的转变，其中固氮蓝细菌减少（Steven et al. 2015）。

=== 火后生物多样性

野火是一种常见的大尺度干扰，对土壤群落和生产力产生差异化影响，这在很大程度上取决于土壤燃烧严重程度（Certini 2005）。大多数火灾为混合严重程度，在景观上形成由过火斑块和未过火斑块构成的镶嵌体（Keeley 2009; NWCG 2003）（图 5.5a, b）。许多土壤栖息生物已经演化出与混合严重程度火灾共存并存活的能力。例如，两栖动物会钻入地下、躲藏在潮湿的倒木中，或藏身于岩石之下。跳虫能够迁移到更深的土壤层位（Malmström 2012）。

土壤微生物往往聚集在养分浓度最高的土壤剖面上部（Oliver et al. 2015），但它们对火灾引起的生态系统扰动反应迅速（Barker et al. 2013; Hebel et al. 2009; Smith et al. 2004, 2005, 2017）。当大型倒木燃烧时，其下方的土壤会暴露于持续时间长、强度高的热量之中，温度可超过细根和大多数土壤生物的致死阈值（Busse et al. 2013; Smith et al. 2016）。高强度火灾的土壤表面燃烧温度可能超过 300 °C（Smith et al. 2016），可导致地上植被部分至全部死亡，并使土壤剖面顶部 10 cm 内的地下土壤微生物完全或近乎完全丧失（Hebel et al. 2009; Smith et al. 2017）。土壤微生物群落对高强度火灾的响应往往持续时间更长、程度更为极端。另一方面，在实行频繁火 regime 管理的森林生态系统中（如美国东南部），火会改变土壤微生物组成，但不影响总多样性（Brown et al. 2013; Oliver et al. 2015）。此类生态系统中的火强度通常较低，因为可燃物载量较低。低强度火灾在地表产生的温度通常低于 100 °C。这类火灾主要清除较小的灌木和小径级树木，而保留较大的树木。土壤深度 5 cm 以下的土壤微生物保持完好（Cowan et al. 2016; Reazin et al. 2016）。完好的 EM 真菌群落可能有助于森林的更新成功与恢复力（Cowan et al. 2016）。火刺激喜火真菌（phoenicoid fungi）的出现（Carpenter and Trappe 1985），尤其是盘菌目（Pezizales）的成员，它们通常在火灾后仅数周便开始结实，并可持续结实长达 2 年（Adamczyk et al. 2012; Fujimura et al. 2005; Petersen 1970; Warcup 1990; Wicklow 1975）。羊肚菌（Morchella spp.）是盘菌目中广为人知的成员（图 5.5c）。跳虫可能在低强度火灾后数年恢复，但高强度火灾可能导致其长期从食真菌物种向食细菌物种转变（Malmström 2012）。火的斑块性也已被证明可增加森林大型动物的多样性，包括蜘蛛（蜘蛛目 Araneae）、等足类、蜈蚣（唇足纲 Chilopoda）、马陆（倍足纲 Diplopoda）以及叩甲（叩甲科 Elateridae）幼虫（Gorbunova et al. 2017）。

整个二十世纪，美国西部的环境变化与火抑制创造了有利于高强度森林火灾发生的条件（Hessburg et al. 2015）。大型倒木的存在及其数量影响着土壤极端燃烧的程度（Busse et al. 2013; Smith et al. 2016）。人们愈发重视恢复和维持健康的景观以及火的生态效益，这增加了对计划烧除和人工清除林区木质材料的兴趣，以降低火强度。目前仍在开展研究，以确定经历过严重火灾的土壤是否保持独特的土壤群落轨迹而区别于同时燃烧但强度较低的区域，抑或两种火强度都会趋同于与火扰动之前相似的系统状态（Reazin et al. 2016）。

=== 入侵生物

入侵生物是本地物种丧失的第二大常见原因，仅次于栖息地破坏（Wilcove et al. 1998）。就植物入侵而言，存在大量植物—土壤反馈，既影响植物的入侵能力，也影响土壤群落的组成，尤其是在根际。例如，植物与菌根真菌的关系可影响其入侵新生态系统的能力。如果植物具有专性共生关系，其分布就受限于共生体的分布（Pringle et al. 2009）。缺乏共生关系的入侵植物能够扩散到新环境，并且一旦定殖，它们还会影响本地植物的共生关系。例如，在被旱雀麦入侵的草地土壤中，邻近本地物种的丛枝菌根群落发生了改变（Hawkes et al. 2006）。菌根网络的破坏可导致植物特征和生态系统功能的差异。

入侵植物对土壤群落尤其是根际群落的影响可能是复杂的，并且因个体及其位置而异（Coats et al. 2014）。日本小檗（Berberis thunbergii）是一种常见于美国东北部森林的入侵灌木。该灌木的入侵能力似乎最受土地利用遗留效应的影响，包括农业之后的再造林（DeGasperis and Motzkin 2007）。研究表明，日本小檗的生长会改变微生物群落的组成和功能，部分是通过改变氮循环以及提高土壤 pH 实现的（Kourtev et al. 2002）。此外，还观察到该灌木增加了蚯蚓的密度，且蚯蚓种类与非本土的欧洲物种相符（Kourtev et al. 1999）。

入侵性欧洲蚯蚓（正蚓亚目 Lumbricina）随欧洲定居者、船舶压舱物和观赏植物传入北美（Bohlen et al. 2004; Hendrix et al. 2008）。美国东部的森林砍伐导致了栖息地丧失，这大大减少了本地蚯蚓种群，并促进了十几种欧洲物种的扩散。在欧洲物种定殖之前，加拿大的硬木林、五大湖地区和新英格兰自数千年前末次冰期结束以来一直无蚯蚓分布（Hendrix 1995）。然而，自 20 世纪 90 年代以来，入侵性欧洲蚯蚓已侵入这些无蚯蚓的森林，导致森林地表和土壤生境发生剧烈变化（Bohlen et al. 2004）。三种共同入侵的亚洲蚯蚓（Metaphire hilgendorfi、Amynthas agrestis 和 Amynthas tokioensis）近期的扩散加剧了这些影响（Chang et al. 2018），它们在过去的 15–20 年间分布区的扩张可能得益于休闲垂钓、越野车辆以及堆肥、园艺废弃物和覆盖物的运输（Bellitürk et al. 2015; Chang et al. 2017）。包括土壤性质和凋落物输入在内的环境因素在决定入侵蚯蚓丰度方面起着重要作用（Crumsey et al. 2014; Szlávecz and Csuzdi 2007）。近期研究还表明，白尾鹿（Odocoileus virginianus）的丰度会增加入侵蚯蚓的丰度（Dávalos et al. 2015）。

在北美森林中，入侵性蚯蚓的存在已导致植被、土壤物理和化学性质以及生物地球化学循环发生重大变化。它们与植物多样性下降相关，并已知会改变植物群落组成，使禾草类植物和非本地植物（包括日本小檗）相对于本地物种占据优势（Craven et al. 2017）。通过取食、钻洞和排泄，入侵性蚯蚓减少了林下植被和凋落物层（Dempsey et al. 2011; Dobson and Blossey 2015; Hale et al. 2005, 2006; Nuzzo et al. 2009），并引起土壤混合以及森林地表碳从 O 层向土壤中的转移，从而导致凋落物分解速率增加、A 层增厚以及团聚体形成增加（Bohlen et al. 2004; Greiner et al. 2012; Snyder et al. 2011; Szlavecz et al. 2011）。非本地蚯蚓改变了土壤中各种碳库和氮库的大小（Fahey et al. 2013; Ma et al. 2013; Yavitt et al. 2015），并增加了 CO₂ 和氧化亚氮（N₂O）的排放通量（Eisenhauer et al. 2007）。它们的活动还影响土壤养分（钙、镁、钾和磷）浓度（Resner et al. 2015）并提高土壤 pH。总之，土壤生境中的这些变化深刻影响了土壤微型动物和中型动物。通过消除土壤表面厚厚的凋落物层（O 层），入侵性蚯蚓减少了真菌生物量并提高了细菌与真菌的比值（Dempsey et al. 2011, 2013）。然而，描述其对整个土壤剖面微生物生物量影响的案例研究报告的结果不一，从正面（Groffman et al. 2004, 2015）到中性（Snyder et al. 2011）再到负面（Eisenhauer et al. 2007）均有报道。所观察到的一些差异很可能归因于蚯蚓的物种身份和种间相互作用（Chang et al. 2016）。通过改变土壤结构、土壤有机质性质和土壤微生物群落，入侵性蚯蚓可能改变土壤微生物的碳利用效率、提高土壤微生物生物量的承载能力并促进碳代谢（Dempsey et al. 2013; Groffman et al. 2015）。总体而言，它们还对土壤微型节肢动物（如跳虫和螨类）产生负面影响（Eisenhauer et al. 2007; Gao et al. 2017）。

=== 气候变化与地下生物多样性

气候变化的影响包括若干直接和间接改变土壤生物区系的具体条件。在多个生态系统中已测定的三种条件是CO₂富集、温度升高和降水格局改变。一项比较75项土壤生物学研究的荟萃分析发现，降水改变对生态系统产生的影响最为显著且最为一致（Blankinship et al. 2011）。降水增加导致微生物区系和动物区系的生物量增加，但干旱条件下效应更大。特别是在森林系统中，干旱可导致生物量降低（Blankinship et al. 2011）以及凋落物分解速率下降（Lensing and Wise 2007）。森林生态系统中效应更为显著的一个原因可能与凋落物层干燥程度更高有关（Keith et al. 2010）。在一项牧场试验中，降水增加使可见的土壤结皮减少，但DNA分析显示蓝细菌增加，表明干旱生态系统中降水的改变可能显著改变基本的土壤群落结构（Steven et al. 2015）。

在CO₂富集的情况下，一些研究观察到微生物和微型动物种群发生变化，但另一些研究则未观察到（Blankinship et al. 2011; García-Palacios et al. 2015）。在长达十年的自由空气CO₂富集（FACE）实验中，还注意到落叶林与针叶林之间的响应存在差异。在研究早期，净初级生产量增加，但后来针叶林日益受到N限制，净生产量下降。落叶林则并非如此，其净初级生产量持续增强（Walker et al. 2015）。CO₂富集也未导致FACE站点针叶树菌根定殖增加（Pritchard et al. 2014），尽管其他研究观察到菌根生物量增加（Treseder 2004）。与CO₂富集相关的响应的复杂性部分源于不同分类群和功能群之间的响应差异（García-Palacios et al. 2015）；例如，多项研究注意到食碎屑动物丰度增加而食草动物未增加（Blankinship et al. 2011）。

土壤温度升高会加快土壤生物分解和呼吸有机质的速率（Zhang et al. 2005），包括长期存留于土壤有机质库中的C（Briones et al. 2010; Treseder et al. 2016）。这些功能变化伴随土壤生物区系的转变。García-Palacios等人（2015）观察到草地增温时真菌生物量增加，其他人也报告了类似的真菌相对于细菌占优势的转变（Zhang et al. 2005）。更详细的系统发育分析尚未在不同生态系统中得出一致结果，不同研究中大量微生物功能群和分类群的丰度发生了变化（Pold and DeAngelis 2013）。植物响应的差异可能促成了这些不同结果，但研究间采用不同分析方法也使这些跨生态系统比较更加复杂。

== 森林经营

=== 采伐

北美一项长期土壤研究的最新成果为森林采伐对土壤微生物多样性的影响提供了深刻见解。长期土壤生产力（LTSP）研究于20世纪90年代初在美国和加拿大的针叶林和阔叶林中建立，旨在了解皆伐采伐和整地扰动对土壤及植被生产力的影响（Powers 2006）。各试验点的常见处理包括土壤压实（无、中度、重度）以及采伐期间的生物量移除（仅主干材、全树、全树加林地枯落物层）。对细菌和真菌群落的详尽遗传分析识别出群落组成的诸多变化，包括在北美18个试验点的采伐样地中，外生菌根（EM）真菌多样性丧失以及耐热和耐干燥生物增加（Wilhelm et al. 2017b）。然而，大多数分类群未受采伐影响，作者因此指出：“与土壤层次间和地理区域间的变异性相比，采伐引起的变化相对较小。”针对亚北方LTSP试验点的结果还发现，采伐导致真菌种群呈斑块状分布（Hartmann et al.

2012），压实对真菌群落的影响强于对细菌群落的影响（Hartmann et al. 2012），采伐对半纤维素分解种群的影响温和（Leung et al. 2016），以及负责有机质分解的微生物群落发生了明显变化（Cardenas et al. 2015）。

将这些结果与长期土壤生产力研究网络中10年期的植被响应进行比较，并探讨土壤群落与植物群落之间是否存在共同或平行的响应，是很有意义的。与土壤群落表现出的多样化响应不同，在整个试验点和处理网络中，植被生长的变化很少（Ponder et al. 2012）。Cardenas等人（2015）提出，“土壤微生物群落比地上生物量对采伐更敏感，可能是扰动的响应指示物。”这也再次证实，土壤生物多样性与森林功能或生产力之间的联系尚未得到确凿确立（Grigal 2000），并且仍是一个需要持续研究的重要领域。

=== 可燃物削减措施（火烧、间伐、粉碎）

野火减缓是美国森林和牧场的优先事项，间伐和火烧是当前最常用的最佳管理措施。这些处理旨在（1）减少危险可燃物载量，（2）降低野火严重程度和蔓延范围，（3）改善森林健康及其对自然扰动的恢复力，（4）提高森林生产力。任何影响土壤生物多样性的生态后果虽属非有意造成，但仍需加以审视。例如，在对139项已发表的森林扰动研究进行的荟萃分析中，Holden和Treseder（2013）发现，包括间伐和规定火烧在内的自然扰动和管理引起的扰动导致土壤微生物生物量减少了近30%。

来自美国森林的大多数证据表明，单次施用疏伐或火烧对土壤微生物多样性和功能的影响是温和的或短暂的（Grayston and Rennenberg 2006; Overby and Gottfried 2017; Overby and Hart 2016; Overby et al. 2015）。就真菌多样性而言，Cairney and Bastias（2007）指出，处理效应具有地点特异性，尤其是火强度特异性，且群落响应在土壤上层最为显著。相比之下，多项独立研究表明，重复火烧会产生有利于火选择型真菌群落的积极变化（Oliver et al. 2015），并降低有助于驱动土壤碳周转的纤维素分解真菌的活性（Bastias et al. 2009）。

最近一项针对俄勒冈州中部黄松（Pinus ponderosa）林的研究，为火强度及火烧后时间对土壤真菌群落响应的重要性提供了见解。处理包括原木堆高强度火烧、低强度全面火烧以及未火烧对照（Cowan et al. 2016）。火烧后 1 周内，高强度样地上真菌群落周转出现强烈响应，有利于子囊菌和火响应型种群，而低强度全面火烧相对于对照仅表现出中等程度的变化（Reazin et al. 2016）。然而，火烧后 1 年内，各处理间外生菌根（EM）真菌的丰富度、多样性或组成几乎没有差异（Cowan et al. 2016），这表明混合强度火烧在确保真菌避难所存活和实现可燃物减少目标方面具有价值。其他研究注意到外生菌根群落存在多种火后响应，从基本无变化到群落组成发生显著变化不等，且相对于火强度没有一致的趋势（Glassman et al. 2016; Smith et al. 2004; Southworth et al. 2011; Trappe et al. 2009）。

== 理解土壤生物多样性的新途径

过去几十年中，用于研究土壤生物多样性的方法发生了巨大变化。其中最显著的变化是采用了以构成土壤的生物分子为靶标的分子方法，以及分析这些生物分子以更好地描述土壤群落的日益精密的技术。到21世纪初，大多数土壤微生物学实验室已开始纳入脂质测定或DNA指纹分析，但当时的技术水平使得即使仅有几百条序列也被视为数量庞大，尽管人们怀疑这远不能代表群落的全貌。随着如今下一代测序技术日益普及（Metzker 2010），大多数微生物DNA研究现在每个样本包含数千条序列，越来越多的土壤动物研究也采用测序来评估生物多样性（Creer et al. 2016）。这种向测序的转变带来了与数据存储和解读相关的新挑战，新一代土壤生物学家花在编写代码上的时间已多于透过显微镜观察的时间。这些新工具提供了巨大的机遇，使学界能够提出新的、令人兴奋的问题：哪些生物体具有活性？我们已经测序但尚未培养或广泛观察的所有生物体具有什么功能？有多少隐存种？土壤生物学组成何时影响土壤功能？我们如何确定合适的研究尺度？

未来几年，我们无疑将继续看到采用分子方法的研究，但这些研究将超越仅基于核糖体DNA的群落表征。我们将看到对结构与功能之间联系的日益重视。探索功能的一条途径是利用鸟枪法宏基因组学。该方法已被用于考察各大类功能基因的丰度（Myrold et al. 2014）。例如，Uroz等人（2013）表征了挪威云杉（Picea abies）有机层土壤，发现其与矿质层相比富含降解碳水化合物的基因；并且分析了代表不同pH范围的土壤样品，以确定对酸性和碱性条件的生理适应（Malik et al. 2017）。最近，线粒体宏基因组分析已被用于研究土壤动物，除其他发现外，还揭示了森林岛屿中弹尾目的扩散格局（Cicconardi et al. 2017）。

以 DNA 为靶标的测序只是统称为“组学”的众多方法之一。以信使 RNA（即群落转录组）为靶标，可用于确定短期响应，例如树木根系与新定殖菌根之间的遗传互作（Kurth et al. 2015）。关于土壤宏转录组的首次报道来自一项方法开发研究，该研究旨在阐明森林土壤中真核微生物的功能多样性（Bailly et al. 2007）。在所获得的互补 DNA（cDNA）序列中，研究人员发现了磷酸盐转运蛋白和谷氨酰胺合成酶，从而对养分获取获得了新的认识。宏转录组分析的关键特征在于，在缺乏预设引物或探针特异性的情况下对微生物群落 RNA 进行随机测序；因此，宏转录组学在发现新基因方面具有巨大潜力。

自 19 世纪以来，人们一直通过测定特定有机分子的降解来研究土壤中的酶活性，但新技术可以直接以蛋白质分子本身为靶标（Bastida et al. 2009）。宏蛋白质组学被用于鉴定在凋落物分解中起重要作用的真菌酶，并揭示了从子囊菌到担子菌的季节性转变（Schneider et al. 2012）。土壤宏蛋白质组学和代谢组学（Koek et al. 2006; Kind et al. 2009）均仍在发展之中，但二者都是有前景的工具，将在不久的将来被应用于更好地将微生物群落与功能联系起来。

除单独使用分子方法外，若干研究还将分子方法与稳定同位素结合，以靶向特定的功能群落。通过使用标记底物（如 18O、13C 或 15N），稳定同位素探针（SIP）可将土壤群落中代谢活跃的成员与非活跃成员区分开来。标记充分掺入目标生物分子（如脂类、核酸、蛋白质）后，可使“重”组分与“轻”组分分离。稳定同位素探针可鉴定环境样品中的活跃消费者（Dumont and Murrell 2005），将代谢能力与系统发育学（Hungate et al. 2015）和基因组学（Chen and Murrell 2010）联系起来。SIP 方法已被应用于研究某些食物网结构。例如，利用 DNA-SIP 追踪了与甲烷氧化菌群落相关的微生物（Maxfield et al. 2012），并利用标记脂类研究了跳虫的取食习性（Menzel et al. 2017）。一个快速发展的研究领域将分子肠道内含物分析、稳定同位素技术和脂肪酸分析相结合。该方法被用于研究蚯蚓（Ferlian et al. 2014; Chang et al. 2016）、跳虫（Ferlian et al. 2015）和螨类（Pollierer et al. 2009）的取食类群、营养级或食物资源偏好。借助高通量测序，分子肠道内含物分析将成为理解基本捕食者—猎物联系更为强大的工具。

此处描述的技术无疑将继续塑造土壤生物多样性的研究。测序技术和分析方法的未来进展可能带来强大的替代策略，例如将mRNA-SIP与宏转录组分析相结合（Dumont et al. 2011; Jansson et al. 2012）。在空间和时间上更高分辨率的测序将使研究人员能够将网络分析（Faust and Raes 2012）和结构方程模型应用于群落分析，从而揭示群落成员与其环境之间的新相互作用。然而，采用这些新方法不应以牺牲用于更好地描述物种的方法为代价。大量土壤微生物仍然未被培养或表征，而土壤无脊椎动物（包括微型动物）方面的专业知识正在减少。在新分子技术开辟许多令人振奋的途径的同时，保留分类学知识并将其传递给新一代科学家也应成为优先事项。

== 结论

美国的森林和牧场土壤是无数生物多样性的家园。多样的土壤生境——涵盖养分有效性、含水量、气体扩散、孔隙大小以及来自地表的输入等一系列梯度——为生物特化和相互作用提供了充足的空间。这些生境随时间也是动态变化的，响应于自然和人为干扰，如压实、野火、入侵物种和气候变化。人们通过选择管理森林和牧场的方式塑造着这些生物相互作用。尽管将生物多样性响应与管理实践联系起来的确定性证据远未完备，但我们知道微生物物种丰富度、多样性和群落组成的变化是管理实践的常见后果。与间伐等强度较低的措施相比，集约采伐导致生物多样性发生更大变化，且最强的生物多样性效应出现在O层和上部矿质土壤中。可以预期生物多样性的短期变化（干扰后0–5年），但长期响应不太常见，这表明群落具有恢复力（框 5.1）。

近期分子方法学的进展增进了对土壤生物多样性、尤其是微生物的认识。然而，在识别活跃的土壤群落、生物之间及营养级之间的相互作用，以及对整个生态系统的功能重要性方面仍存在挑战。加深对土壤内生物相互作用的理解，是当前和未来维持和保护森林与牧场的关键。对土壤生物多样性认识的提高有可能改善功能预测。最近一项对82个环境数据集的荟萃分析表明，过程速率的变异中44%可由温度、水分和pH等环境变量解释，但在大多数情况下，当纳入微生物群落数据时，碳和氮循环模型得到了改善（Graham et al. 2014）。未来几年的挑战将在于确定需要测量的最佳生物学参数，以及如何确切地将这些数据整合到现有模型和新模型中。

在一个快速变化的世界中，关于生物多样性丧失已有大量讨论。这些讨论主要集中在植物和动物上，而我们是否也在丧失土壤生物多样性，仍是一个悬而未决的问题。总体而言，高水平的的地下生物多样性并不一定与地上生物多样性热点地区（如热带地区）相对应。这意味着，优先保护地上生物多样性高的区域，可能无法保护土壤生物以及我们从其相互作用及由此产生的生态系统功能和服务中获得的益处。最近一项关于土壤生物多样性研究的荟萃分析得出结论：由于功能冗余，除非关键生物丧失，否则生物多样性的丧失不太可能导致碳循环发生变化（Nielsen et al. 2011）。这一结论的问题在于，我们尚不清楚这些关键生物可能是什么，而获得这一知识很可能还需要多年的研究。与此同时，我们是否应当保护土壤生物多样性？土壤中的功能冗余很可能确实增强了其抵抗力和恢复力，而如果我们继续忽视对土壤生物多样性的保护，就有可能面临在关键物种被认识之前便将其丧失的风险（Turbé et al. 2010）。

== 主要发现

#li[土壤是无数生物多样性的家园，约占地球上所有物种的 25–30%。群落成员在体型大小、移动能力、生态功能以及对干扰的响应方面差异极大，它们共同繁盛于多种多样的物理和化学土壤生境中。]

#li[物种丰富度、多样性和群落组成的变化是管理措施的常见后果。尽管可以预期出现短期变化（干扰后 0–5 年），但长期响应仍不清楚。]

#li[与强度较低的措施（如疏伐或低强度计划烧除）相比，强度采伐和严重火烧会导致物种多样性和群落组成发生更大变化。限制土壤压实、严重土壤加热和裸露矿质土壤暴露的最佳管理措施有助于维持群落多样性和恢复力。]

#li[野火、入侵动植物和气候变化等重大干扰很可能改变土壤生物的健康和功能。然而，此类变化的程度难以概括（超出特定地点的响应），因为各项研究在不同生态系统和干扰强度下得出了不一致的结果。]

#li[在美国森林和牧场中，植物多样性与土壤生物多样性之间的联系并不明确。因此，优先保护植物多样性高的区域可能无法保护土壤生物的多样性或功能。]

#li[更好地理解土壤生物多样性、组成、功能和恢复力，是协助维持和保护我们的森林和牧场的迫切需求。直到最近，传统研究技术的使用对填补这一知识空白所提供的洞见仍然有限。新的且不断扩展的分子技术如今为解决当前和未来的生态学问题提供了前所未有的能力，以服务于土地管理。]

== 关键信息需求

=== 科学

#li[增进对土壤生物多样性的认识——目前，土壤多样性在很大程度上仍缺乏描述。未描述分类单元最多的类群是细菌和古菌，但许多类群，包括真菌、线虫和昆虫，也有大量未描述的分类单元。]

#li[北美各生态系统中土壤生物的分布——此类信息有助于识别受病原体威胁的区域，并对能良好执行特定生态系统功能（如碳储存、植物生产、水分入渗）的群落进行分类。]

#li[延续分类学专长，尤其是无脊椎动物类群的分类学专长——接受这些专长领域培训的年轻科学家越来越少，该领域面临停滞甚至知识流失的风险。]

#li[关于多样的土壤群落如何贡献关键生态系统功能的更详细信息，包括]

#li[水分过滤与储存、养分与碳循环以及野生动物栖息地——结合高通量测序和稳定同位素探针（SIP）等新兴技术将加深我们对这些领域的理解。]

#li[确定气候变化对土壤群落的影响——这是一个持续进行的研究领域，相关工作需要继续开展。]

=== 管理问题

#li[土壤生物如何响应疏伐、计划烧除和放牧等管理方式？本文件对文献中报道的一些响应进行了初步综合，但全面的综合报告和提炼后的事实简报可进一步为管理决策过程提供信息。]

#li[存在哪些入侵性土壤生物，它们如何扩散？目前正在对入侵性蚯蚓和扁形动物开展一些监测工作，但需要持续、系统的监测。]

#li[森林和牧场管理如何预见气候变化，并保护或增强土壤生物多样性以促进生态系统的抵抗力和恢复力？]

== 参考文献

== 参考文献

#refs-wrap[
#ref-entry[#text("Adamczyk JJ, Kruk A, Penczak T, Minter D (2012) Factors shaping communities of pyrophilous macrofungi in microhabitats destroyed by illegal campfires. Fungal Biol 116(9):995–1002")]
#ref-entry[#text("Allison SD, Martiny JB (2008) Resistance, resilience, and redundancy in microbial communities. Proc Natl Acad Sci 105(Suppl 1):11512–11519")]
#ref-entry[#text("Andriuzzi WS, Wall DH (2017) Responses of belowground communities to large aboveground herbivores: meta-analysis reveals biome--dependent patterns and critical research gaps. Glob Chang Biol 23(9):3857–3868")]
#ref-entry[#text("Arredondo JT, Johnson DA (1999) Root architecture and biomass allocation of three range grasses in response to nonuniform supply of nutrients and shoot defoliation. New Phytol 143(2):373–385")]
#ref-entry[#text("Bach EM, Williams RJ, Hargreaves SK et al (2018) Greatest soil microbial diversity found in micro-habitats. Soil Biol Biochem 118:217–226")]
#ref-entry[#text("Bailly J, Fraissinet-Tachet L, Verner M-C et al (2007) Soil eukaryotic functional diversity, a metatranscriptomic approach. ISME J 1(7):632–642")]
#ref-entry[#text("Bais HP, Fall R, Vivanco JM (2004) Biocontrol of Bacillus subtilis against infection of Arabidopsis roots by Pseudomonas syringae is facilitated by biofilm formation and surfactin production. Plant Physiol 134(1):307–319")]
#ref-entry[#text("Bardgett RD, van der Putten WH (2014) Belowground biodiversity and ecosystem functioning. Nature 515(7528):505–511")]
#ref-entry[#text("Barker JS, Simard SW, Jones MD, Durall DM (2013) Ectomycorrhizal fungal community assembly on regenerating Douglas-fir after wildfire and clearcut harvesting. Oecologia 172(4):1179–1189")]
#ref-entry[#text("Barrios E (2007) Soil biota, ecosystem services and land productivity. Ecol Econ 64(2):269–285")]
#ref-entry[#text("Bastias BA, Anderson IC, Rangel-Castro JI et al (2009) Influence of repeated prescribed burning on incorporation of 13C from cellulose by forest soil fungi as determined by RNA stable isotope probing. Soil Biol Biochem 41(3):467–472")]
#ref-entry[#text("Bastida F, Moreno JL, Nicolás C et al (2009) Soil metaproteomics: a review of an emerging environmental science—significance, methodology and perspectives. Eur J Soil Sci 60(6): 845–859")]
#ref-entry[#text("Bastow J (2012) Chapter 3.1: Succession, resource processing, and diversity in detrital food webs. In: Wall DH, Bardgett RD, Behan--Pelletier V et al (eds) Soil ecology and ecosystem services. Oxford: Oxford University Press, pp 117–135")]
#ref-entry[#text("Bates ST, Berg-Lyons D, Caporaso JG et al (2011) Examining the global distribution of dominant archaeal populations in soil. ISME J 5(5): 908–917")]
#ref-entry[#text("Battigelli JP, Spence JR, Langor DW, Berch SM (2004) Short-term impact of forest soil compaction and organic matter removal on soil mesofauna density and oribatid mite diversity. Can J For Res 34(5):1136–1149")]
#ref-entry[#text("Bellitürk K, Görres JH, Kunkle J, Melnichuk RDS (2015) Can commercial mulches be reservoirs of invasive earthworms? Promotion of ligninolytic enzyme activity and survival of Amynthas agrestis (Goto and Hatai, 1899). Appl Soil Ecol 87:27–31")]
#ref-entry[#text("Belnap J, Lange OL (2001) Structure and functioning of biological soil crusts: a synthesis. In: Belnap J, Lange OL (eds) Biological soil crusts: structure, function, and management, Ecological Studies 150. Springer, Berlin/Heidelberg, pp 471–479")]
#ref-entry[#text("Belnap J, Ludwig JA, Wilcox BP et al (2012) Introduced and invasive species in novel rangeland ecosystems: friends or foes? Rangel Ecol Manag 65(6):569–578")]
#ref-entry[#text("Blanc C, Sy M, Djigal D, Brauman A et al (2006) Nutrition on bacteria by bacterial-feeding nematodes and consequences on the structure of soil bacterial community. Eur J Soil Biol. 42(Suppl 1): S70–S78")]
#ref-entry[#text("Blankinship JC, Niklaus PA, Hungate BA (2011) A meta-analysis of responses of soil biota to global change. Oecologia 165(3):553–565")]
#ref-entry[#text("Bohlen PJ, Scheu S, Hale CM et al (2004) Nonnative invasive earthworms as agents of change in northern temperate forests. Front Ecol Environ 2(8):427–435")]
#ref-entry[#text("Bonkowski M, Villenave C, Griffiths B (2009) Rhizosphere fauna: the functional and structural diversity of intimate interactions of soil fauna with plant roots. Plant Soil 321(1–2):213–233")]
#ref-entry[#text("Bothe H, Słomka A (2017) Divergent biology of facultative heavy metal plants. J Plant Physiol 219:45–61")]
#ref-entry[#text("Brantley SL, Megonigal JP, Scatena FN et al (2011) Twelve testable hypotheses on the geobiology of weathering: hypotheses on geobiology of weathering. Geobiology 9(2): 140–165")]
#ref-entry[#text("Briones MJI, Garnett MH, Ineson P (2010) Soil biology and warming play a key role in the release of ‘old C’ from organic soils. Soil Biol Biochem 42(6):960–967")]
#ref-entry[#text("Briske DD (ed) (2017) Rangeland systems, Springer series on environmental management. Springer, Cham")]
#ref-entry[#text("Bronick CJ, Lal R (2005) Soil structure and management: a review. Geoderma 124(1):3–22")]
#ref-entry[#text("Brown SP, Callaham MA, Oliver AK, Jumpponen A (2013) Deep Ion Torrent sequencing identifies soil fungal community shifts after frequent prescribed fires in a southeastern US forest ecosystem. FEMS Microbiol Ecol 86(3):557–566")]
#ref-entry[#text("Burns RG, DeForest JL, Marxsen J et al (2013) Soil enzymes in a changing environment: current knowledge and future directions. Soil Biol Biochem 58:216–234")]
#ref-entry[#text("Busse MD, Shestak CJ, Hubbert KR, Knapp EE (2010) Soil physical properties regulate lethal heating during burning of woody residues. Soil Sci Soc Am J 74(3):947–955")]
#ref-entry[#text("Busse MD, Shestak CJ, Hubbert KR (2013) Soil heating during burning of forest slash piles and wood piles. Int J Wildland Fire 22(6):786")]
#ref-entry[#text("Butenko KO, Gongalsky KB, Korobushkin DI et al (2017) Forest fires alter the trophic structure of soil nematode communities. Soil Biol Biochem. 109(Suppl C):107–117")]
#ref-entry[#text("Cairney JWG, Bastias BA (2007) Influences of fire on forest soil fungal. Can J For Res 37(2):207–215")]
#ref-entry[#text("Cardenas E, Kranabetter JM, Hope G, et al (2015) Forest harvesting reduces the soil metagenomic potential for biomass decomposition. ISME J 9(11):2465–2476")]
#ref-entry[#text("Carini P,; Marsden PJ, Leff JW et al (2016) Relic DNA is abundant in soil and obscures estimates of soil microbial diversity. Nat Microbiol 2: 6242")]
#ref-entry[#text("Carpenter S, Trappe JM (1985) Phoenicoid fungi: a proposed term for fungi that fruit after heat treatment of substrates. Mycotaxon 103:203–206")]
#ref-entry[#text("Carpenter D, Hodson ME, Eggleton P, Kirk C (2007) Earthworm induced mineral weathering: preliminary results. Eur J Soil Biol 43:S176–S183")]
#ref-entry[#text("Certini G (2005) Effects of fire on properties of forest soils: a review. Oecologia 143(1):1–10")]
#ref-entry[#text("Chang C-H, Szlavecz K, Buyer JS (2016) Species-specific effects of earthworms on microbial communities and the fate of litterderived carbon. Soil Biol Biochem 100:129–139")]
#ref-entry[#text("Chang C-H, Szlavecz K, Buyer JS (2017) Amynthas agrestis invasion increases microbial biomass in Mid-Atlantic deciduous forests. Soil Biol Biochem 114:189–199")]
#ref-entry[#text("Chang C-H, Johnston MR, Görres JH et al (2018) Co-invasion of three Asian earthworms, Metaphire hilgendorfi, Amynthas agrestis and Amynthas tokioensis in the USA, Biol Invasions 20: 843–848")]
#ref-entry[#text("Chen Y, Murrell JC (2010) When metagenomics meets stableisotope probing: progress and perspectives. Trends Microbiol 18(4):157–163")]
#ref-entry[#text("Cicconardi F, Borges PAV, Strasberg D et al (2017) MtDNA metagenomics reveals large-scale invasion of belowground arthropod communities by introduced species. Mol Ecol 26(12): 3104–3115")]
#ref-entry[#text("Coats VC, Pelletreau KN, Rumpho ME (2014) Amplicon pyrosequencing reveals the soil microbial diversity associated with invasive Japanese barberry (Berberis thunbergii DC.). Mol Ecol 23(6):1318–1332")]
#ref-entry[#text("Coleman DC, Callaham MA Jr, Crossley DA Jr (2018) Chapter 7: Soil biodiversity and linkages to soil processes. In: Coleman DC, Callaham MA Jr, Crossley DA Jr (eds) Fundamentals of soil ecology, 3rd edn. Academic, London, pp 233–253. https://www. sciencedirect.com/science/article/pii/B9780128052518000077 (January 22, 2018)")]
#ref-entry[#text("Connell JH (1978) Diversity in tropical rain forests and coral reefs. Science 199(4335):1302")]
#ref-entry[#text("Cowan AD, Smith JE, Fitzgerald SA (2016) Recovering lost ground: effects of soil burn intensity on nutrients and ectomycorrhiza communities of ponderosa pine seedlings. For Ecol Manag 378:160–172")]
#ref-entry[#text("Coyle DR, Nagendra UJ, Taylor MK et al (2017) Soil fauna responses to natural disturbances, invasive species, and global climate change: current state of the science and a call to action. Soil Biol Biochem 110:116–133")]
#ref-entry[#text("Craigg TL, Adams PW, Bennett KA (2015) Soil matters: improving forest landscape planning and management for diverse objectives with soils information and expertise. J For 113(3):343–353")]
#ref-entry[#text("Craven D, Thakur MP, Cameron EK et al (2017) The unseen invaders: introduced earthworms as drivers of change in plant communities in North American forests (a meta-analysis). Glob Chang Biol 23(3):1065–1074")]
#ref-entry[#text("Creer S, Deiner K, Frey S et al (2016) The ecologist’s field guide to sequence-based identification of biodiversity. Methods Ecol Evol 7(9):1008–1018")]
#ref-entry[#text("Crotty FV, Adl SM, Blackshaw RP, Murray PJ (2012) Protozoan pulses unveil their pivotal position within the soil food web. Microb Ecol 63(4):905–918")]
#ref-entry[#text("Crumsey JM, Le Moine JM, Vogel CS, Nadelhoffer KJ (2014) Historical patterns of exotic earthworm distributions inform contemporary associations with soil physical and chemical factors across a northern temperate forest. Soil Biol Biochem 68:503–514")]
#ref-entry[#text("Dávalos A, Simpson E, Nuzzo V, Blossey B (2015) Non-consumptive effects of native deer on introduced earthworm abundance. Ecosystems 18(6):1029–1042")]
#ref-entry[#text("De Vries FT, van Groenigen JW, Hoffland E, Bloem J (2011) Nitrogen losses from two grassland soils with different fungal biomass. Soil Biol Biochem 43:997–1005")]
#ref-entry[#text("Decaëns T, Jiménez JJ, Gioia C et al (2006) The values of soil animals for conservation biology. Eur J Soil Biol 42:S23–S38")]
#ref-entry[#text("DeGasperis BG, Motzkin G (2007) Windows of opportunity: historical and ecological controls on Berberis thunbergii invasions. Ecology 88(12):3115–3125")]
#ref-entry[#text("Deharveng L (2004) Recent advances in Collembola systematics. Pedobiologia 48(5–6):415–433")]
#ref-entry[#text("Dempsey MA, Fisk MC, Fahey TJ (2011) Earthworms increase the ratio of bacteria to fungi in northern hardwood forest soils, primarily by eliminating the organic horizon. Soil Biol Biochem 43(10):2135–2141")]
#ref-entry[#text("Dempsey MA, Fisk MC, Yavitt JB et al (2013) Exotic earthworms alter soil microbial community composition and function. Soil Biol Biochem 67:263–270")]
#ref-entry[#text("Dlott G, Maul JE, Buyer J, Yarwood S (2015) Microbial rRNA:rDNA gene ratios may be unexpectedly low due to extracellular DNA preservation in soils. J Microbiol Methods 115:112–120")]
#ref-entry[#text("Dobson A, Blossey B (2015) Earthworm invasion, white-tailed deer and seedling establishment in deciduous forests of north-eastern North America. J Ecol 103(1):153–164")]
#ref-entry[#text("Dumont MG, Murrell JC (2005) Stable isotope probing—linking microbial identity to function. Nat Rev Microbiol 3(6):499")]
#ref-entry[#text("Dumont MG, Pommerenke B, Casper P, Conrad R (2011) DNA-, rRNA- and mRNA-based stable isotope probing of aerobic methanotrophs in lake sediment: stable isotope probing of methanotrophs. Environ Microbiol 13(5):1153–1167")]
#ref-entry[#text("Eisenhauer N, Partsch S, Parkinson D, Scheu S (2007) Invasion of a deciduous forest by earthworms: changes in soil chemistry, microflora, microarthropods and vegetation. Soil Biol Biochem 39(5):1099–1110")]
#ref-entry[#text("Ekelund F, Saj S, Vestergård M et al (2009) The “soil microbial loop” is not always needed to explain protozoan stimulation of plants. Soil Biol Biochem 41(11):2336–2342")]
#ref-entry[#text("Ettema CH, Yeates GW (2003) Nested spatial biodiversity patterns of nematode genera in a New Zealand forest and pasture soil. Soil Biol Biochem 35(2):339–342")]
#ref-entry[#text("Fahey TJ, Yavitt JB, Sherman RE et al (2013) Earthworm effects on the incorporation of litter C and N into soil organic matter in a sugar maple forest. Ecol Appl 23(5):1185–1201")]
#ref-entry[#text("Faust K, Raes J (2012) Microbial interactions: from networks to models. Nat Rev Microbiol 10(8):538–550")]
#ref-entry[#text("Ferlian O, Cesarz S, Marhan S, Scheu S (2014) Carbon food resources of earthworms of different ecological groups as indicated by 13C compound-specific stable isotope analysis. Soil Biol Biochem 77:22–30")]
#ref-entry[#text("Ferlian O, Klarner B, Langeneckert AE, Scheu S (2015) Trophic niche differentiation and utilisation of food resources in Collembolans based on complementary analyses of fatty acids and stable isotopes. Soil Biol Biochem 82:28–35")]
#ref-entry[#text("Fernández-Calviño D, Rousk J, Brookes PC, Bååth E (2011) Bacterial pH-optima for growth track soil pH, but are higher than expected at low pH. Soil Biol Biochem 43(7):1569–1575")]
#ref-entry[#text("Fetzer I, Johst K, Schäwe R et al (2015) The extent of functional redundancy changes as species’ roles shift in different environments. Proc Natl Acad Sci 112(48):14888–14893")]
#ref-entry[#text("Ficetola GF, Pansu J, Bonin A et al (2015) Replication levels, false presences and the estimation of the presence/absence from eDNA metabarcoding data. Mol Ecol Resour 15(3):543–556")]
#ref-entry[#text("Fierer N, Jackson RB (2006) The diversity and biogeography of soil bacterial communities. Proc Natl Acad Sci 103(3):626–631")]
#ref-entry[#text("Fierer N, Strickland MS, Liptzin D et al (2009) Global patterns in belowground communities. Ecol Lett 12(11):1238–1249")]
#ref-entry[#text("Fisher MC, Henk DA, Briggs CJ et al (2012) Emerging fungal threats to animal, plant and ecosystem health. Nature 484(7393):186–194")]
#ref-entry[#text("Fujimura KE, Smith JE, Horton TR et al (2005) Pezizalean mycorrhizas and sporocarps in ponderosa pine (Pinus ponderosa) after prescribed fires in eastern Oregon, USA. Mycorrhiza 15(2):79–86")]
#ref-entry[#text("Gall JE, Boyd RS, Rajakaruna N (2015) Transfer of heavy metals through terrestrial food webs: a review. Environ Monit Assess 187:201")]
#ref-entry[#text("Gao M, Taylor MK, Callaham MA (2017) Trophic dynamics in a simple experimental ecosystem: interactions among centipedes, Collembola and introduced earthworms. Soil Biol Biochem 115:66–72")]
#ref-entry[#text("García-Palacios P, Vandegehuchte ML, Shaw EA et al (2015) Are there links between responses of soil microbes and ecosystem functioning to elevated CO2, N deposition and warming? A global perspective. Glob Chang Biol 21(4): 1590–1600")]
#ref-entry[#text("Gebremikael MT, Steel H, Buchan D et al (2016) Nematodes enhance plant growth and nutrient uptake under C and N-rich conditions. Sci Rep 6: 32862")]
#ref-entry[#text("Geisen S (2016) The bacterial-fungal energy channel concept challenged by enormous functional versatility of soil protists. Soil Biol Biochem 102:22–25")]
#ref-entry[#text("Giller KE, Witter E, McGrath SP (2009) Heavy metals and soil microbes. Soil Biol Biochem 41(10):2031–2037")]
#ref-entry[#text("Glassman SI, Levine CR, DiRocco AM et al (2016) Ectomycorrhizal fungal spore bank recovery after a severe forest fire: some like it hot. ISME J 10(5): 1228–1239")]
#ref-entry[#text("Gorbunova AY, Korobushkin DI, Zaitsev AS, Gongalsky KB (2017) Forest fires increase variability of soil macrofauna communities along a macrogeographic gradient. Eur J Soil Biol 80:49–52")]
#ref-entry[#text("Graham EB, Wieder WR, Leff JW et al (2014) Do we need to understand microbial communities to predict ecosystem function? A comparison of statistical models of nitrogen cycling processes Soil Biol Biochem 68: 279–282")]
#ref-entry[#text("Grayston SJ, Rennenberg H (2006) Assessing effects of forest management on microbial community structure in a central European beech forest. Can J For Res 36(10):2595–2604")]
#ref-entry[#text("Greiner HG, Kashian DR, Tiegs SD (2012) Impacts of invasive Asian (Amynthas hilgendorfi) and European (Lumbricus rubellus) earthworms in a North American temperate deciduous forest. Biol Invasions 14(10):2017–2027")]
#ref-entry[#text("Griffiths BS, Philippot L (2013) Insights into the resistance and resilience of the soil microbial community. FEMS Microbiol Rev 37(2):112–129")]
#ref-entry[#text("Grigal DF (2000) Effects of extensive forest management on soil productivity. For Ecol Manag 138(1):167–185")]
#ref-entry[#text("Groffman PM, Bohlen PJ, Fisk MC, Fahey TJ (2004) Exotic earthworm invasion and microbial biomass in temperate forest soils. Ecosystems 7(1):45–54")]
#ref-entry[#text("Groffman PM, Fahey TJ, Fisk MC et al (2015) Earthworms increase soil microbial biomass carrying capacity and nitrogen retention in northern hardwood forests. Soil Biol Biochem 87:51–58")]
#ref-entry[#text("Hale CM, Frelich LE, Reich PB, Pastor J (2005) Effects of european earthworm invasion on soil characteristics in Northern Hardwood forests of Minnesota, USA. Ecosystems 8(8):911–927")]
#ref-entry[#text("Hale CM, Frelich LE, Reich PB (2006) Changes in hardwood forest understory plant communities in response to European earthworm invasions. Ecology 87(7):1637–1649")]
#ref-entry[#text("Hartmann M, Howes CG, VanInsberghe D et al (2012) Significant and persistent impact of timber harvesting on soil microbial communities in northern coniferous forests. ISME J 6: 2199")]
#ref-entry[#text("Hawkes CV, Belnap J, D’Antonio C, Firestone MK (2006) Arbuscular mycorrhizal assemblages in native plant roots change in the presence of invasive exotic grasses. Plant Soil 281(1–2):369–380")]
#ref-entry[#text("Hebel CL, Smith JE, Cromack K (2009) Invasive plant species and soil microbial response to wildfire burn severity in the Cascade Range of Oregon. Appl Soil Ecol 42(2):150–159")]
#ref-entry[#text("Hendrix PF (ed) (1995) Earthworm ecology and biogeography in North America. CRC Press, Boca Raton")]
#ref-entry[#text("Hendrix PF, Callaham MA, Drake JM et al (2008) Pandora’s box contained bait: the global problem of introduced earthworms. Annu Rev Ecol Evol Syst 39(1): 593–613")]
#ref-entry[#text("Hessburg PF, Churchill DJ, Larson AJ et al (2015) Restoring fire-prone Inland Pacific landscapes: seven core principles. Landsc Ecol 30(10):1805–1835")]
#ref-entry[#text("Hinsinger P (2001) Bioavailability of soil inorganic P in the rhizosphere as affected by root-induced chemical changes: a review. Plant Soil 237(2):173–195")]
#ref-entry[#text("Högberg P, Johannisson C, Yarwood S et al (2011) Recovery of ectomycorrhiza after ‘nitrogen saturation’ of a conifer forest. New Phytol 189(2):515–525")]
#ref-entry[#text("Holden SR, Treseder KK (2013) A meta-analysis of soil microbial biomass responses to forest disturbances. Front Microbiol 4:163")]
#ref-entry[#text("Hungate BA, Mau RL, Schwartz E et al (2015) Quantitative microbial ecology through stable isotope probing. Appl Environ Microbiol 81(21):7570–7581")]
#ref-entry[#text("Huston MA (2014) Disturbance, productivity, and species diversity: empiricism vs. logic in ecological theory. Ecology 95(9):2382–2396")]
#ref-entry[#text("Hutchens E (2009) Microbial selectivity on mineral surfaces: possible implications for weathering processes. Fungal Biol Rev 23(4):115–121")]
#ref-entry[#text("Ingram LJ, Stahl PD, Schuman GE et al (2008) Grazing impacts on soil carbon and microbial communities in a mixed-grass ecosystem. Soil Sci Soc Am J 72(4): 939")]
#ref-entry[#text("Jansson JK, Neufeld JD, Moran MA, Gilbert JA (2012) Omics for understanding microbial functional dynamics. Environ Microbiol 14(1):1–3")]
#ref-entry[#text("Johansen JR (2001) Impacts of fire on biological soil crusts. In: Belnap J, Lange OL (eds) Biological soil crusts: structure, function, and management, Ecological Studies 150. Springer, Berlin/ Heidelberg, pp 385–397")]
#ref-entry[#text("Jones DL, Nguyen C, Finlay RD (2009) Carbon flow in the rhizosphere: carbon trading at the soil–root interface. Plant Soil 321(1–2):5–33")]
#ref-entry[#text("Jury WA, Gardner WR, Gardner WH (1991) Soil physics. Wiley, New York. 328 p")]
#ref-entry[#text("Kardol P, Wardle DA (2010) How understanding aboveground– belowground linkages can assist restoration ecology. Trends Ecol Evol 25(11):670–679")]
#ref-entry[#text("Keeley JE (2009) Fire intensity, fire severity and burn severity: a brief review and suggested usage. Int J Wildland Fire 18(1):116")]
#ref-entry[#text("Keith AM, Brooker RW, Osler GHR et al (2009) Strong impacts of belowground tree inputs on soil nematode trophic composition. Soil Biol Biochem 41(6):1060–1065")]
#ref-entry[#text("Keith DM, Johnson EA, Valeo C (2010) Moisture cycles of the forest floor organic layer (F and H layers) during drying. Water Resour Res 46:7529")]
#ref-entry[#text("Kergunteuil A, Campos-Herrera R, Sánchez-Moreno S et al (2016) The abundance, diversity, and metabolic footprint of soil nematodes is highest in high elevation alpine grasslands. Front Ecol Evol 4:84")]
#ref-entry[#text("Kibblewhite MG, Ritz K, Swift MJ (2008) Soil health in agricultural systems. Philos Trans R Soc B Biol Sci 363:685–701")]
#ref-entry[#text("Kimura M, Jia Z-J, Nakayama N, Asakawa S (2008) Ecology of viruses in soils: past, present and future perspectives. Soil Sci Plant Nutr 54(1):1–32")]
#ref-entry[#text("Kind T, Wohlgemuth G, Lee DY et al (2009) FiehnLib: mass spectral and retention index libraries for metabolomics based on quadrupole and time-of-flight gas chromatography/mass spectrometry. Anal Chem 81(24):10038–10048")]
#ref-entry[#text("King JR, Warren RJ, Bradford MA (2013) Social insects dominate eastern US temperate hardwood forest macroinvertebrate communities in warmer regions. PLoS One 8(10):e75843")]
#ref-entry[#text("Kluber LA, Tinnesand KM, Caldwell BA et al (2010) Ectomycorrhizal mats alter forest soil biogeochemistry. Soil Biol Biochem 42(9):1607–1613")]
#ref-entry[#text("Koek MM, Muilwijk B, van der Werf MJ, Hankemeier T (2006) Microbial metabolomics with gas chromatography/mass spectrometry. Anal Chem 78(4):1272–1281")]
#ref-entry[#text("Kourtev PS, Huang WZ, Ehrenfeld JG (1999) Differences in earthworm densities and nitrogen dynamics in soils under exotic and native plant species. Biol Invasions 1(2–3):237–245")]
#ref-entry[#text("Kourtev PS, Ehrenfeld JG, Häggblom M (2002) Exotic plant species alter the microbial community structure and function in the soil. Ecology 83(11):3152–3166")]
#ref-entry[#text("Kurth F, Feldhahn L, Bönn M et al (2015) Large scale transcriptome analysis reveals interplay between development of forest trees and a beneficial mycorrhiza helper bacterium. BMC Genomics 16:658")]
#ref-entry[#text("Lambers H, Mougel C, Jaillard B, Hinsinger P (2009) Plant-microbe-soil interactions in the rhizosphere: an evolutionary perspective. Plant Soil 321(1–2):83–115")]
#ref-entry[#text("Lennon JT, Jones SE (2011) Microbial seed banks: the ecological and evolutionary implications of dormancy. Nat Rev Microbiol 9(2):119–130")]
#ref-entry[#text("Lennon JT, Placella SA, Muscarella ME (2017) Relic DNA contributes minimally to estimates of microbial diversity. bioRxiv:131284")]
#ref-entry[#text("Lensing JR, Wise DH (2007) Impact of changes in rainfall amounts predicted by climate-change models on decomposition in a deciduous forest. Appl Soil Ecol 35(3):523–534")]
#ref-entry[#text("Leung HTC, Maas KR, Wilhelm RC, Mohn WW (2016) Long-term effects of timber harvesting on hemicellulolytic microbial populations in coniferous forest soils. ISME J 10(2):363–375")]
#ref-entry[#text("Li L, Vogel J, He Z et al (2016) Association of soil aggregation with the distribution and quality of organic carbon in soil along an elevation gradient on Wuyi Mountain in China. PLoS One 11(3):e0150898")]
#ref-entry[#text("Ma JF, Ueno H, Ueno D et al (2003) Characterization of phytosiderophore secretion under Fe deficiency stress in Festuca rubra. Plant Soil 256(1):131–137")]
#ref-entry[#text("Ma Y, Filley TR, Johnston CT et al (2013) The combined controls of land use legacy and earthworm activity on soil organic matter chemistry and particle association during afforestation. Org Geochem 58:56–68")]
#ref-entry[#text("Malik AA, Thomson BC, Whiteley AS et al (2017) Bacterial physiological adaptations to contrasting edaphic conditions identified using landscape scale metagenomics. MBio. 8(4):e00799–e00717")]
#ref-entry[#text("Malmström A (2012) Life-history traits predict recovery patterns in Collembola species after fire: a 10 year study. Appl Soil Ecol 56(Suppl C):35–42")]
#ref-entry[#text("Maxfield PJ, Dildar N, Hornibrook ERC et al (2012) Stable isotope switching (SIS): a new stable isotope probing (SIP) approach to determine carbon flow in the soil food web and dynamics in organic matter pools. Rapid Commun Mass Spectrom 26(8):997–1004")]
#ref-entry[#text("Menzel R, Ngosong C, Ruess L (2017) Isotopologue profiling enables insights into dietary routing and metabolism of trophic biomarker fatty acids. Chemoecology 27(3):101–114")]
#ref-entry[#text("Metzker ML (2010) Sequencing technologies—the next generation. Nat Rev Genet 11(1):31–46")]
#ref-entry[#text("Microbiology by numbers (2011) Nat Rev Microbiol 9(9):628")]
#ref-entry[#text("Miravete V, Roura-Pascual N, Dunn RR, Gómez C (2014) How many and which ant species are being accidentally moved around the world? Biol Lett 10:20140518")]
#ref-entry[#text("Myrold DD, Zeglin LH, Jansson JK (2014) The potential of metagenomic approaches for understanding soil microbial processes. Soil Sci Soc Am J 78(1):3")]
#ref-entry[#text("National Wildlife Coordinating Group [NWCG] (2003) Glossary of wildland fire terminology. https://www.nwcg.gov/glossary-ofwildland-fire-terminology. Accessed 8 Jan 2018")]
#ref-entry[#text("Nemec KT (2014) Tallgrass prairie ants: their species composition, ecological roles, and response to management. J Insect Conserv 18(4):509–521")]
#ref-entry[#text("Ngosong C, Gabriel E, Ruess L (2014) Collembola grazing on arbuscular mycorrhiza fungi modulates nutrient allocation in plants. Pedobiologia 57(3):171–179")]
#ref-entry[#text("Nielsen UN, Ayres E, Wall DH, Bardgett RD (2011) Soil biodiversity and carbon cycling: a review and synthesis of studies examining diversity–function relationships. Eur J Soil Sci 62(1):105–116")]
#ref-entry[#text("Nuzzo VA, Maerz JC, Blossey B (2009) Earthworm invasion as the driving force behind plant invasion and community change in northeastern North American forests. Conserv Biol 23(4):966–974")]
#ref-entry[#text("Oliver AK, Callaham MA, Jumpponen A (2015) Soil fungal communities respond compositionally to recurring frequent prescribed burning in a managed southeastern US forest ecosystem. For Ecol Manag 345:1–9")]
#ref-entry[#text("Orgiazzi A, Bardgett RD, Barrios E et al (eds) (2016) Global soil diversity atlas. Luxembourg: European Commission. https://doi. org/10.2788/2613")]
#ref-entry[#text("Overby ST, Gottfried GJ (2017) Microbial and nitrogen pool response to fuel treatments in pinyon-juniper woodlands of the southwestern USA. For Ecol Manag 406(Suppl C):138–146")]
#ref-entry[#text("Overby S, Hart S (2016) Short-term belowground responses to thinning and burning treatments in southwestern ponderosa pine forests of the USA. Forests 7(2):45")]
#ref-entry[#text("Overby ST, Owen SM, Hart SC et al (2015) Soil microbial community resilience with tree thinning in a 40-year-old experimental ponderosa pine forest. Appl Soil Ecol 93:1–10")]
#ref-entry[#text("Page-Dumroese D, Jurgensen M, Elliot W et al (2000) Soil quality standards and guidelines for forest sustainability in northwestern North America. For Ecol Manag 138(1):445–462")]
#ref-entry[#text("Park O, Kim J, Ryu C-M, Park C-S (2004) Colonization and population changes of a biocontrol agent, Paenibacillus polymyxa E681, in seeds and roots. Plant Pathol J 20(2):97–102")]
#ref-entry[#text("Petersen PM (1970) Danish fireplace fungi: an ecological investigation on fungi on burns. Dansk Botanisk Arkiv 27(3):1–97")]
#ref-entry[#text("Philippot L, Raaijmakers JM, Lemanceau P, van der Putten WH (2013a) Going back to the roots: the microbial ecology of the rhizosphere. Nat Rev Microbiol 11(11):789–799")]
#ref-entry[#text("Philippot L, Spor A, Hénault C et al (2013b) Loss in microbial diversity affects nitrogen cycling in soil. ISME J 7(8):1609–1619")]
#ref-entry[#text("Pimentel D (ed) (2014) Biological invasions: economic and environmental costs of alien plant, animal, and microbe species. CRC Press, Boca Raton. 463 p")]
#ref-entry[#text("Pold G, DeAngelis K (2013) Up against the wall: the effects of climate warming on soil microbial diversity and the potential for feedbacks to the carbon cycle. Diversity 5(2):409–425")]
#ref-entry[#text("Pollierer MM, Langel R, Scheu S, Maraun M (2009) Compartmentalization of the soil animal food web as indicated by dual analysis of stable isotope ratios (15N/14N and 13C/12C). Soil Biol Biochem 41(6):1221–1226")]
#ref-entry[#text("Ponder F, Fleming RL, Berch S et al (2012) Effects of organic matter removal, soil compaction and vegetation control on 10th year biomass and foliar nutrition: LTSP continent-wide comparisons. For Ecol Manag. 278(Suppl C):35–54")]
#ref-entry[#text("Powers RF (2006) Long-Term Soil Productivity: genesis of the concept and principles behind the program. Can J For Res 36(3):519–528")]
#ref-entry[#text("Powers RF, Scott DA, Sanchez FG et al (2005) The North American Long-Term Soil Productivity experiment: findings from the first decade of research. For Ecol Manag 220(1):31–50")]
#ref-entry[#text("Pringle A, Bever JD, Gardes M et al (2009) Mycorrhizal symbioses and plant invasions. Annu Rev Ecol Evol Syst 40(1):699–715")]
#ref-entry[#text("Pritchard SG, Taylor BN, Cooper ER et al (2014) Long-term dynamics of mycorrhizal root tips in a loblolly pine forest grown with free-air CO2 enrichment and soil N fertilization for 6 years. Glob Chang Biol 20(4):1313–1326")]
#ref-entry[#text("Quirk J, Beerling DJ, Banwart SA et al (2012) Evolution of trees and mycorrhizal fungi intensifies silicate mineral weathering. Biol Lett 8(6):1006–1011.")]
#ref-entry[#text("Raynaud X, Nunan N (2014) Spatial ecology of bacteria at the microscale in soil. PLoS One 9(1):e87217")]
#ref-entry[#text("Reazin C, Morris S, Smith JE et al (2016) Fires of differing intensities rapidly select distinct soil fungal communities in a northwest US ponderosa pine forest ecosystem. For Ecol Manag 377:118–127")]
#ref-entry[#text("Resner K, Yoo K, Hale C et al (2011) Elemental and mineralogical changes in soils due to bioturbation along an earthworm invasion chronosequence in northern Minnesota. Appl Geochem 26:S127–S131")]
#ref-entry[#text("Resner K, Yoo K, Sebestyen SD et al (2015) Invasive earthworms deplete key soil inorganic nutrients (Ca, Mg, K, and P) in a northern hardwood forest. Ecosystems 18(1):89–102")]
#ref-entry[#text("Robin A, Vansuyt G, Hinsinger P et al (2008) Iron dynamics in the rhizosphere: consequences for plant health and nutrition. Adv Agron 99:183–225")]
#ref-entry[#text("Ruess L, Schütz K, Migge-Kleian S (2007) Lipid composition of Collembola and their food resources in deciduous forest stands: implications for feeding strategies. Soil Biol Biochem 39(8):1990–2000")]
#ref-entry[#text("Schneider K, Maraun M (2009) Top-down control of soil microarthropods: evidence from a laboratory experiment. Soil Biol Biochem 41(1):170–175")]
#ref-entry[#text("Schneider T, Keiblinger KM, Schmid E et al (2012) Who is who in litter decomposition? Metaproteomics reveals major microbial players and their biogeochemical functions. ISME J 6:1749")]
#ref-entry[#text("Shade A, Peter H, Allison SD et al (2012) Fundamentals of microbial community resistance and resilience. Front Microbiol 3:417")]
#ref-entry[#text("Shestak CJ, Busse MD (2005) Compaction alters physical but not biological indices of soil health. Soil Sci Soc Am J 69(1):236–246")]
#ref-entry[#text("Sigler WV, Zeyer J (2004) Colony-forming analysis of bacterial community succession in deglaciated soils indicates pioneer stress-tolerant opportunists. Microb Ecol 48(3):316–323")]
#ref-entry[#text("Singh BK, Bardgett RD, Smith P, Reay DS (2010) Microorganisms and climate change: terrestrial feedbacks and mitigation options. Nat Rev Microbiol 8(11):779–790")]
#ref-entry[#text("Six J, Elliott ET, Paustian K (2000) Soil macroaggregate turnover and microaggregate formation: a mechanism for C sequestration under no-tillage agriculture. Soil Biol Biochem 32(14):2099–2103")]
#ref-entry[#text("Sławska M, Bruckner A, Sławski M (2017) Edaphic Collembola assemblages of European temperate primeval forests gradually change along a forest-type gradient. Eur J Soil Biol 80:92–101")]
#ref-entry[#text("Smith DP, Peay KG (2014) Sequence depth, not PCR replication, improves ecological inference from next generation DNA sequencing. PLoS One 9(2):e90234")]
#ref-entry[#text("Smith JE, McKay D, Niwa CG et al (2004) Short-term effects of seasonal prescribed burning on the ectomycorrhizal fungal community and fine root biomass in ponderosa pine stands in the Blue Mountains of Oregon. Can J For Res 34(12):2477–2491")]
#ref-entry[#text("Smith JE, McKay D, Brenner G et al (2005) Early impacts of forest restoration treatments on the ectomycorrhizal fungal community and fine root biomass in a mixed conifer forest: prescribed fire and EMF species richness. J Appl Ecol 42(3):526–535")]
#ref-entry[#text("Smith JE, Cowan AD, Fitzgerald SA (2016) Soil heating during the complete combustion of mega-logs and broadcast burning in central Oregon USA pumice soils. Int J Wildland Fire 25(11):1202")]
#ref-entry[#text("Smith JE, Kluber LA, Jennings TN (2017) Does the presence of large down wood at the time of a forest fire impact soil recovery? For Ecol Manag 391:52–62")]
#ref-entry[#text("Snyder BA, Callaham MA, Hendrix PF (2011) Spatial variability of an invasive earthworm (Amynthas agrestis) population and potential impacts on soil characteristics and millipedes in the Great Smoky Mountains National Park, USA. Biol Invasions 13(2):349–358")]
#ref-entry[#text("Southworth D, Donohue J, Frank JL, Gibson J (2011) Mechanical mastication and prescribed fire in conifer–hardwood chaparral: differing responses of ectomycorrhizae and truffles. Int J Wildland Fire 20(7):888")]
#ref-entry[#text("Stefanowicz AM, Stanek M, Woch MW (2016) High concentrations of heavy metals in beech forest understory plants growing on waste heaps left by Zn-Pb ore mining. J Geochem Explor 169:157–162")]
#ref-entry[#text("Stephenson SL (2011) From morphological to molecular: studies of myxomycetes since the publication of the Martin and Alexopoulos (1969) monograph. Fungal Divers 50(1):21–34")]
#ref-entry[#text("Steven B, Kuske CR, Gallegos-Graves LV et al (2015) Climate change and physical disturbance manipulations result in distinct biological soil crust communities. Appl Environ Microbiol 81(21): 7448–7459")]
#ref-entry[#text("Szlávecz K, Csuzdi C (2007) Land use change affects earthworm communities in eastern Maryland, USA. Eur J Soil Biol 43:S79–S85")]
#ref-entry[#text("Szlavecz K, McCormick M, Xia L et al (2011) Ecosystem effects of nonnative earthworms in Mid-Atlantic deciduous forests. Biol Invasions 13(5):1165–1182")]
#ref-entry[#text("Taylor Grazing Act of 1934; Act of June 28, 1934; as amended June 26, 1936; 43 U.S.C. 315")]
#ref-entry[#text("Tedersoo L, Nara K (2010) General latitudinal gradient of biodiversity is reversed in ectomycorrhizal fungi. New Phytol 185(2):351–354")]
#ref-entry[#text("Trappe MJ, Cromack K Jr, Trappe JM et al (2009) Interactions among prescribed fire, soil attributes, and mycorrhizal community structure at Crater Lake National Park, Oregon, USA. Fire Ecol 5(2):30–50")]
#ref-entry[#text("Treseder KK (2004) A meta-analysis of mycorrhizal responses to nitrogen, phosphorus, and atmospheric CO2 in field studies. New Phytol 164(2):347–355")]
#ref-entry[#text("Treseder KK, Marusenko Y, Romero-Olivares AL, Maltz MR (2016) Experimental warming alters potential function of the fungal community in boreal forest. Glob Chang Biol 22(10):3395–3404")]
#ref-entry[#text("Turbé A, De Toni A, Benito P et al (2010) Soil biodiversity: functions, threats and tools for policy makers. Bioemco 00560420")]
#ref-entry[#text("Tyler G, Påhlsson A-MB, Bengtsson GE et al (1989) Heavy-metal ecology of terrestrial plants, microorganisms and invertebrates. Water Air Soil Pollut 47(3):189–215")]
#ref-entry[#text("Ulyshen MD, Wagner TL, Mulrooney JE (2014) Contrasting effects of insect exclusion on wood loss in a temperate forest. Ecosphere 5(4):1–15")]
#ref-entry[#text("Urbanová M, Šnajdr J, Baldrian P (2015) Composition of fungal and bacterial communities in forest litter and soil is largely determined by dominant trees. Soil Biol Biochem 84:53–64")]
#ref-entry[#text("Uroz S, Calvaruso C, Turpault M-P, Frey-Klett P (2009) Mineral weathering by bacteria: ecology, actors and mechanisms. Trends Microbiol 17(8):378–387")]
#ref-entry[#text("Uroz S, Ioannidis P, Lengelle J et al (2013) Functional assays and metagenomic analyses reveals differences between the microbial communities inhabiting the soil horizons of a Norway spruce plantation. PLoS One 8(2):e55929")]
#ref-entry[#text("Uroz S, Buée M, Deveau A et al (2016) Ecology of the forest microbiome: highlights of temperate and boreal ecosystems. Soil Biol Biochem 103:471–488")]
#ref-entry[#text("Walker AP, Zaehle S, Medlyn BE et al (2015) Predicting long-term carbon sequestration in response to CO2 enrichment: how and why do current ecosystem models differ? Glob Biogeochem Cycles. 29(4):2014GB004995")]
#ref-entry[#text("Wall DH, Bradford MA, St. John MG et al (2008) Global decomposition experiment shows soil animal impacts on decomposition are climate-dependent. Glob Chang Biol 14(11):2661–2677")]
#ref-entry[#text("Wall DH, Bardgett RD, Behan-Pelletier V et al (eds) (2012) Soil ecology and ecosystem services. Oxford: Oxford University Press. 464 p")]
#ref-entry[#text("Wall DH, Nielsen UN, Six J (2015) Soil biodiversity and human health. Nature 528(7580):69–76")]
#ref-entry[#text("Wang K-H, McSorley R, Bohlen P, Gathumbi SM (2006) Cattle grazing increases microbial biomass and alters soil nematode communities in subtropical pastures. Soil Biol Biochem 38(7):1956–1965")]
#ref-entry[#text("Warcup JH (1990) Occurrence of ectomycorrhizal and saprophytic discomycetes after a wild fire in a eucalypt forest. Mycol Res 94(8):1065–1069")]
#ref-entry[#text("Warren S (1995) Chapter 11: Ecological role of microphytic soil crusts in arid environments. In: Allsopp A, Colwell RR, Hawksworth DL (eds) Microbial diversity and ecosystem function. CAB International, Wallingford, pp 199–209")]
#ref-entry[#text("Warren SD, Eldridge DJ (2001) Chapter 10: Biological soil crusts and livestock in arid ecosystems: are they compatible? In: Belnap J, Lange OL (eds) Biological soil crusts: structure, function, and management. Springer, Berlin/Heidelberg, pp 401–415")]
#ref-entry[#text("Warren SD, St. Clair LL, Leavitt SD (2017) Aerobiology and passive restoration of biological soil crusts. Biogeosci Discuss. https://doi. org/10.5194/bg-2017-430")]
#ref-entry[#text("Weber B, Burkhard Büdel B, Belnap J (eds) (2016) Biological soil crusts: an organizing principle in drylands. Springer, Cham")]
#ref-entry[#text("Wicklow DT (1975) Fire as an environmental cue initiating ascomycete development in a tallgrass prairie. Mycologia 67(4):852–862")]
#ref-entry[#text("Wilcove DS, Rothstein D, Dubow J et al (1998) Quantifying threats to imperiled species in the United States. Bioscience 48(8):607–615")]
#ref-entry[#text("Wilhelm RC, Cardenas E, Leung H et al (2017a) A metagenomic survey of forest soil microbial communities more than a decade after timber harvesting. Sci Data 4:170092")]
#ref-entry[#text("Wilhelm RC, Cardenas E, Maas KR et al (2017b) Biogeography and organic matter removal shape long-term effects of timber harvesting on forest soil microbial communities. ISME J 11(11):2552")]
#ref-entry[#text("Williamson KE, Fuhrmann JJ, Wommack KE, Radosevich M (2017) Viruses in soil ecosystems: an unknown quantity within an unexplored territory. Ann Rev Virol 4(1):201–219")]
#ref-entry[#text("Wilshire HG (1983) The impact of vehicles on desert soil stabilizers. In: Webb RH, Wilshire HG (eds) Environmental effects of off-road vehicles: impacts and management in arid regions. Springer, New York, pp 31–50")]
#ref-entry[#text("Yarwood SA, Högberg MN (2017) Soil bacteria and archaea change rapidly in the first century of Fennoscandian boreal forest development. Soil Biol Biochem 114:160–167")]
#ref-entry[#text("Yavitt JB, Fahey TJ, Sherman RE, Groffman PM (2015) Lumbricid earthworm effects on incorporation of root and leaf litter into aggregates in a forest soil, New York State. Biogeochemistry 125(2):261–273")]
#ref-entry[#text("Young IM, Crawford JW (2004) Interactions and self-organization in the soil-microbe complex. Science 304(5677):1634–1637")]
#ref-entry[#text("Youssef NH, Couger MB, McCully AL et al (2015) Assessing the global phylum level diversity within the bacterial domain: a review. J Adv Res 6(3):269–282")]
#ref-entry[#text("Zhang W, Parker KM, Luo Y et al (2005) Soil microbial responses to experimental warming and clipping in a tallgrass prairie. Glob Chang Biol 11(2):266–277")]
#ref-entry[#text("Zhang X, Song C, Mao R et al (2015) Comparing differences in early--stage decay of macrophyte shoots between in the air and on the sediment surface in a temperate freshwater marsh. Ecol Eng 81:14–18")]
]

#license-note[本章依据 Creative Commons Attribution 4.0 International（CC BY 4.0）许可协议开放获取。本章中的图像及其他第三方材料均包含在本章的 CC BY 4.0 许可范围内，除非材料署名处另有说明；若拟按其他方式使用本章内容，请直接联系版权持有人。]
