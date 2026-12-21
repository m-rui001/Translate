#import "../template.typ": *

// ============================================================
//  序言与撰稿人
// ============================================================

#heading(level: 1, numbering: none, outlined: true, bookmarked: true)[序一　瓦尔特·J·拉德马赫]

#v(0.2em)
#block(below: 1.0em)[
  #set par(first-line-indent: 0pt)
  #text(font: "Times New Roman", size: 10pt, fill: luma(115))[Foreword by Walter J. Radermacher]
  #v(0.3em)
  #line(length: 100%, stroke: 0.8pt + accent2)
]

一本关于官方统计中机器学习的书可谓雄心勃勃：它试图把两个本身就很复杂的学科领域结合起来。因此，人们可能很容易想把讨论局限于方法和技术层面。本书并未采取这种思路。相反，它选择了一条宽广的路径，既讨论基础，也讨论进展；既追溯起源，也展望未来。这样的安排恰到好处，因为它使作者们能够把机器学习的融入理解为官方统计中的一个演化进程，进而能够依托早期阶段形成的结构以及从中积累的经验。过去两个世纪里，官方统计为国家建设作出了贡献，也在政治潮起潮落中经历了各种起伏、顺境与逆境。统计的发展通常连续而缓慢；但有时也会发生突变，即多种驱动力同时起作用的时候——新的数据、方法与技术，或者新的社会信息需求、危机与框架条件，又或者这些驱动力之间的相互作用。统计行业上一次经历这种重大发展跃升，是在四分之一世纪之前：柏林墙倒塌、冷战结束之后，同一时期个人计算机与互联网开始彻底改变统计工厂的工作方式，以及同社会用户和群体的沟通方式。这里之所以使用“统计行业”一词，是因为它让我们能够指出若干发展中的相似之处，例如转向更加分散化的数据处理组织方式：其光明面是提高了效率、加快了速度，而其阴影面则给统计质量带来风险，并对统计机构的人员结构提出颇具挑战性的调整要求。现代官方统计观念——即把官方统计理解为基于可信信息的公共话语与公共福祉的基础设施——的起源，正可追溯到那个在技术上和社会上都充满剧变的时代。自那以后，我们已习惯于从结果端来界定统计质量，即“合目的性”（fitness for purpose）。现代意义上的全面“总体”质量管理，以及伦理准则，已经进入国际标准和规范，例如《联合国官方统计基本原则》、国际统计学会的《职业道德宣言》以及《欧洲统计行为准则》。统计行业的组织结构与流程、商业模式与治理方式已经发生根本变化，国际合作也变得更加重要。在发展的洪流中，我们再次经过一段水流湍急、浅滩密布的河段，需要迅速而警觉地掌舵。焦点在于技术集群中相互关联的要素，其中既包括机器学习，也包括网络安全或社交媒体等。社会政治背景同样重要：社会凝聚力受到侵蚀，生活方式发生变化，信息流与新技术总体上改变着社会制度，而这些又反过来在通过信息进行政治治理的过程中得到回响。本书讨论与数字化转型相关的广泛议题，着眼于在保持和维护官方统计核心品牌的同时，可能提高效率、及时性及其他质量方面。统计价值链的所有阶段都涉及其中，从设计与生产，到传播与用户应用。统计方法论的开发被转化并部署到实践中，各领域的专家需要熟悉这些方法。无论是在数据收集还是传播方面，新技术都在开辟有待探索的可能性。最后，本书还包含治理与伦理问题，它们为负责任、安全和公平地处理新技术与数据提供了框架。统计界作为一个整体，最好通过尽可能迅速、尽可能国际化的协作来应对这些问题。技术应被视为一种驱动力，但不是唯一的驱动力。同样重要的是用户及其信息需求，以及作为统计生产者的专家——他们负责确保高质量。“未来需要起源”（Zukunft braucht Herkunft）#footnote[O. Marquard. *Zukunft braucht Herkunft: Philosophische Essays*. Reclam, 2003.] 一语出自德国哲学家奥多·马夸德（Odo Marquard）的一篇随笔。技术与危机以新的组合出现，带来新的挑战，对此旧药方已经不够用。然而，如果没有对过去的了解，没有从经验中汲取的教训，人们就会在当下失去指南针。在对未来的开放与对既有事物的定向之间取得平衡，在不撼动需要保留的支柱的前提下推动快速的演化发展——这就是这个转型时代的挑战与艺术。

#v(0.8em)
#block[
  #set par(first-line-indent: 0pt, leading: 0.8em)
  #text(size: 9.6pt, fill: luma(60))[
    德国慕尼黑路德维希—马克西米利安大学统计系 \
    *瓦尔特·J·拉德马赫*（Walter J. Radermacher）\
    2025 年 3 月
  ]
]

#pagebreak()

#heading(level: 1, numbering: none, outlined: true, bookmarked: true)[序二　韦斯利·容]

#v(0.2em)
#block(below: 1.0em)[
  #set par(first-line-indent: 0pt)
  #text(font: "Times New Roman", size: 10pt, fill: luma(115))[Foreword by Wesley Yung]
  #v(0.3em)
  #line(length: 100%, stroke: 0.8pt + accent2)
]

2019 年，我有幸与弗洛里安·杜姆佩特（Florian Dumpert）相识，当时我们正在参与一个由官方统计现代化高级别小组资助的官方统计机器学习项目。见面时，弗洛里安正在完成博士学业；鉴于他对机器学习的了解以及在统计学方面扎实的理论功底，我当时就觉得他是能够推动机器学习在官方统计中应用的人。他后来组织的工作坊以及这部由他担任主编的书，证明了我的判断没有错。在我们将机器学习融入官方统计生产的过程中，本书正是文献中极佳的补充。

国家统计机构（NSO）正处在十字路口：一方面，对更及时、更细致、概念更复杂的数据的需求不断增加；另一方面，NSO 也面临外部压力，例如来自生产统计信息的数据持有机构的竞争、调查应答率下降、公众对政府信任减弱以及预算削减。为应对这些挑战，许多 NSO 正在寻求利用图像、文本信息和其他非结构化数据等替代数据。使用这类数据源需要数据科学技术，例如机器学习，并且有望提高及时性、减轻或消除受访者负担、提升数据质量。同时，NSO 也在借助机器学习优化运营，以缓解预算压力。由此看来，《官方统计中的机器学习：基础与进展》的出版非常及时。

机器学习在官方统计中的应用必须审慎进行、深思熟虑。官方统计服务于公共利益，有可能影响数百万公民的生活。正因如此，官方统计工作者制定了许多框架，以确保对目标总体作出的任何推断都建立在科学方法之上。《联合国官方统计基本原则》（第 2 条原则）就包含了对科学方法的运用。为忠于这些原则，机器学习需要在现有框架下加以考虑，或者需要扩展现有框架以涵盖机器学习。这方面必须开展基础性工作，因为官方统计工作者不能让自己被机器学习或人工智能的热潮所裹挟。他们生产的统计影响深远，不能在没有坚实统计基础的情况下实施各种方法。

NSO 的核心业务是估计目标总体的参数。这些估计使数据用户能够对总体作出推断。此类推断估计的一个核心组成部分是不确定性度量。如何为许多机器学习方法计算这些不确定性度量，仍是一个有待解决的问题；如果 NSO 想要充分释放机器学习模型的潜力并直接由模型得到估计值，就必须解决这个问题。本丛书中关于重采样以及总机器学习误差框架的章节讨论了这一开放挑战。采用机器学习进行官方统计生产的其他重要方面，在关于法律影响和机器学习公平性的章节中得到了很好的阐述。尽管 NSO 目前或许还不能直接利用机器学习模型产出推断估计，但还有其他领域会从其应用中受益。例如，关于精简业务经验、构建平台与管线的章节，以及关于德国和意大利案例的章节。

机器学习和数据科学总体上有可能成为官方统计工作者非常强大的工具。目前的用途更多属于我所称的 NSO 辅助业务，而非核心业务，但它们无疑有助于缓解部分预算压力。要扩展到 NSO 的核心业务还需要一些研究，但一旦实现，将是十分值得的。由于这是所有 NSO 共同面临的挑战，我鼓励采取有利于 NSO 之间以及同学术界合作的方式。我希望本书能为这一非常重要的研究课题拉开序幕。

#v(0.8em)
#block[
  #set par(first-line-indent: 0pt, leading: 0.8em)
  #text(size: 9.6pt, fill: luma(60))[
    加拿大统计局，加拿大渥太华 \
    *韦斯利·容*（Wesley Yung）\
    2025 年 3 月
  ]
]

#pagebreak()

#heading(level: 1, numbering: none, outlined: true, bookmarked: true)[撰稿人]

#v(0.2em)
#block(below: 0.8em)[
  #set par(first-line-indent: 0pt)
  #text(font: "Times New Roman", size: 10pt, fill: luma(115))[Contributors]
  #v(0.3em)
  #line(length: 100%, stroke: 0.8pt + accent2)
]

#set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.4em)
#set text(size: 9.6pt)
#let contributor(name, aff) = grid(
  columns: (7.6em, 1fr),
  column-gutter: 0.6em,
  align: (left + top, left + top),
  text(weight: "bold")[#name], aff,
)

#contributor("罗曼·阿武瓦克（Romain Avouac）")[法国国家统计与经济研究所（INSEE），法国蒙鲁日]
#contributor("桑德拉·巴拉甘（Sandra Barragán）")[西班牙国家统计局（INE），西班牙马德里]
#contributor("费利克斯·博伊特（Felix Beuter）")[德国联邦统计局，德国威斯巴登]
#contributor("贝恩德·比施尔（Bernd Bischl）")[慕尼黑大学统计系，德国慕尼黑；慕尼黑机器学习中心（MCML），德国慕尼黑]
#contributor("路德维希·博特曼（Ludwig Bothmann）")[慕尼黑大学统计系，德国慕尼黑；慕尼黑机器学习中心（MCML），德国慕尼黑]
#contributor("安娜—洛尔·布莱斯泰（Anne-Laure Boulesteix）")[慕尼黑大学医学院医学信息处理、生物计量与流行病学研究所，德国慕尼黑；慕尼黑机器学习中心（MCML），德国慕尼黑]
#contributor("毛罗·布鲁诺（Mauro Bruno）")[意大利国家统计局（Istat），意大利罗马]
#contributor("埃莱娜·卡塔内塞（Elena Catanese）")[意大利国家统计局（Istat），意大利罗马]
#contributor("埃里卡·切拉斯蒂（Erika Cerasti）")[意大利国家统计局（Istat），意大利罗马]
#contributor("弗雷德里克·孔特（Frédéric Comte）")[法国国家统计与经济研究所（INSEE），法国蒙鲁日]
#contributor("皮特·J·H·达斯（Piet J. H. Daas）")[荷兰统计局方法部，荷兰海尔伦]
#contributor("苏珊娜·丹德尔（Susanne Dandl）")[慕尼黑大学统计系，德国慕尼黑；慕尼黑机器学习中心（MCML），德国慕尼黑]
#contributor("马西莫·德库贝利斯（Massimo De Cubellis）")[意大利国家统计局（Istat），意大利罗马]
#contributor("法布里齐奥·德福斯蒂（Fabrizio De Fausti）")[意大利国家统计局（Istat），意大利罗马]
#contributor("马尔科·迪齐奥（Marco Di Zio）")[意大利国家统计局（Istat），意大利罗马]
#contributor("亨德里克·克里斯蒂安·多尔（Hendrik Christian Doll）")[德意志联邦银行，德国美因河畔法兰克福]
#contributor("弗洛里安·杜姆佩特（Florian Dumpert）")[德国联邦统计局，德国威斯巴登]
#contributor("托马斯·法里亚（Thomas Faria）")[法国国家统计与经济研究所（INSEE），法国蒙鲁日]
#contributor("拉尔斯·菲德勒（Lars Fiedler）")[联邦就业局 IT 中心，德国纽伦堡]
#contributor("塞巴斯蒂安·菲舍尔（Sebastian Fischer）")[慕尼黑大学统计系，德国慕尼黑]
#contributor("杰拉尔达·格里波（Gerarda Grippo）")[意大利国家统计局（Istat），意大利罗马]
#contributor("约翰内斯·古森鲍尔（Johannes Gussenbauer）")[奥地利统计局，奥地利维也纳]
#contributor("芭芭拉·霍夫曼（Barbara Hofmann）")[联邦就业局 IT 中心，法国蒙鲁日]#footnote[原文如此，疑为德国纽伦堡。]
#contributor("罗曼·霍农（Roman Hornung）")[慕尼黑大学医学院医学信息处理、生物计量与流行病学研究所，德国慕尼黑；慕尼黑机器学习中心（MCML），德国慕尼黑]
#contributor("克里斯托夫·克恩（Christoph Kern）")[慕尼黑大学统计系，德国慕尼黑；慕尼黑机器学习中心（MCML），德国慕尼黑]
#contributor("艾米莉·科尔曼约斯（Emily Kormanyos）")[德意志联邦银行，德国美因河畔法兰克福]
#contributor("弗劳克·克罗伊特（Frauke Kreuter）")[慕尼黑大学统计系，德国慕尼黑；慕尼黑机器学习中心（MCML），德国慕尼黑；美国马里兰大学，美国马里兰州学院公园]
#contributor("莱昂·克勒格（Leon Krög）")[曼海姆大学，德国曼海姆]
#contributor("特蕾莎·金茨勒（Theresa Küntzler）")[德国复兴信贷银行（KfW），德国美因河畔法兰克福]
#contributor("朱塞佩·兰乔尼（Giuseppe Lancioni）")[意大利国家统计局（Istat），意大利罗马]
#contributor("科恩·洛格曼（Koen Loogman）")[FOM 经济与管理高等学校硕士研究生，德国纽伦堡]
#contributor("朱利奥·马萨奇（Giulio Massacci）")[意大利国家统计局（Istat），意大利罗马]
#contributor("埃利亚斯·明特尔（Elias Minther）")[德国联邦统计局，德国威斯巴登]
#contributor("斯特凡诺·穆尼奥利（Stefano Mugnoli）")[意大利国家统计局（Istat），意大利罗马]
#contributor("弗朗切斯科·奥尔塔梅（Francesco Ortame）")[意大利国家统计局（Istat），意大利罗马]
#contributor("安杰拉·帕帕加洛（Angela Pappagallo）")[意大利国家统计局（Istat），意大利罗马]
#contributor("阿德里安·佩雷斯—博特（Adrián Pérez-Bote）")[西班牙国家统计局（INE），西班牙马德里]
#contributor("弗朗切斯科·普列塞（Francesco Pugliese）")[意大利国家统计局（Istat），意大利罗马]
#contributor("马尔科·J·H·普茨（Marco J. H. Puts）")[荷兰统计局方法部，荷兰海尔伦]
#contributor("亚历山德拉·里吉（Alessandra Righi）")[意大利国家统计局（Istat），意大利罗马]
#contributor("阿尔贝托·萨比（Alberto Sabbi）")[意大利国家统计局（Istat），意大利罗马]
#contributor("尤尼斯·赛达尼（Younes Saidani）")[德国联邦统计局，德国威斯巴登]
#contributor("大卫·萨尔加多（David Salgado）")[西班牙国家统计局（INE），西班牙马德里]
#contributor("路易斯·桑吉亚奥—桑德（Luis Sanguiao-Sande）")[西班牙国家统计局（INE），西班牙马德里]
#contributor("帕特里克·奥利弗·申克（Patrick Oliver Schenk）")[慕尼黑大学统计系，德国慕尼黑；慕尼黑机器学习中心（MCML），德国慕尼黑]
#contributor("托比亚斯·舍尔（Tobias Scherl）")[联邦就业局 IT 中心，德国纽伦堡]
#contributor("汉娜·舒尔茨—金佩尔（Hannah Schulz-Kümpel）")[慕尼黑大学统计系，德国慕尼黑]
#contributor("塞巴斯蒂安·塞尔特曼（Sebastian Seltmann）")[德意志联邦银行，德国美因河畔法兰克福]
#contributor("卡洛斯·萨埃斯（Carlos Sáez）")[西班牙国家统计局（INE），西班牙马德里]
#contributor("弗朗切斯科·西斯蒂（Francesco Sisti）")[意大利国家统计局（Istat），意大利罗马]
#contributor("多纳托·苏马（Donato Summa）")[意大利国家统计局（Istat），意大利罗马]
#contributor("维多利亚·绍博（Viktoria Szabo）")[Reply 公司，德国慕尼黑]
#contributor("卢卡·瓦伦蒂诺（Luca Valentino）")[意大利国家统计局（Istat），意大利罗马]
#contributor("苏珊娜·韦格纳（Susanne Wegner）")[德国联邦统计局，德国威斯巴登]
