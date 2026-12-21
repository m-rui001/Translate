#import "../template.typ": *
#import "../cetz_figs.typ": *

#chapter-head(6, "路径分析、因果中介与因果机制的识别",
  "Pathway Analysis, Causal Mediation, and the Identification of Causal Mechanisms",
  "Leonce Röth")

#abstract-box[
  本章从路径分析的视角对因果机制进行系统分析，将其作为传统因果关系路径的必要补充。它立足于如下证据：可信的因果识别使基于设计的策略（如随机化或线性中介分析）面临困难，除非其研究设计得到可靠机制知识的支持。本章论证，对机制的可靠因果识别需要“自然间接效应”概念与双重嵌套的反事实策略。它讨论因果机制的经验量化及其潜在假设，提供澄清这些假设的经验例子，并评述该策略的条件与局限。
]

#objective-box(items: (
  [从路径视角理解机制的含义。],
  [了解因果关系的反事实视角如何与机制性思维相联系。],
  [学会使用非参数程序识别并量化因果机制。],
  [理解为什么仅靠随机化不足以识别因果机制。],
  [学会在处理与中介变量相互作用时识别机制。],
  [理解间接自然效应估计等于已识别因果机制所依赖的关键假设。],
))

#sec[6.1　引言]

因果分析中一个日益流行的公设认为，好的研究应包含关于一个变量如何生成另一个变量的某种说明，以支撑因果主张。因果机制处于小样本分析研究的中心，常常是大样本研究中理论论证的关键部分，并且对系统路径分析的学者而言不可或缺。在一些论述中，可信的因果机制决定了命题是否具有解释力（Waldner, 2007, 146; Kiser & Hechter, 1991, 5; Mayntz, 2004, 14; Hedström, 2008）。

不仅追问一个结果的原因，而且追问其间的中间过程，是追问“为什么”的一种更深或第二种形式（Pearl & Mackenzie, 2018, 299–300）。对这种更深层“为什么”的回答总是补充其他类型的证据，但对于限定因果关系的外部有效性与内部有效性仍然至关重要。事实上，机制可以提升我们对已确立的因果关联有效性的信心——也可以削弱它（内部有效性）。此外，关于机制的知识甚至能够改变对来自执行良好的试验之证据的推断，并改进下一次实验设置。这是因为机制传递了关于因果关联范围条件的信息，这些范围条件暴露了因果效应及其背后过程的界限（外部有效性）。此外，关于机制的知识能够揭示原因与结果之间的多条路径，从而引导我们采取更有效的干预。

这些要点的一个教科书式例证来自最早有记载的对照实验之一。1747 年，James Lind 观察到食用柑橘类水果可以预防坏血病；而理解并验证柑橘摄入与坏血病预防之间的机制又花了 183 年。在此期间，从柑橘到坏血病的联系曾因机制及其范围条件未知而受到质疑。#footnote[坏血病疗法这段令人惊叹的历史在 Lewis（1972）中有很好的叙述。Pearl 与 Mackenzie（2018）回忆它来例示中介。本章的版本用一些关于因果机制的近期知识丰富了这段历史，并把中心舞台给予其范围条件。]

关于柑橘疗法的核心直觉是它涉及维生素 C——一种特定类型的酸，后来因认识到其预防坏血病的特性而被称为“抗坏血酸”。我们现在知道，维生素 C 暴露于热与光或与铜接触时会氧化。换句话说，柑橘疗法只在特定范围条件下起作用。然而在当时，果汁被加热以便保存，铜管被广泛使用，并且暴露于光是常态。因此，许多为海上航行生产青柠汁的尝试被证明对坏血病无效。

此外，机制展开需要时间。今天我们知道，摄入抗坏血酸会激活胶原蛋白 IV 这种酶的合成。胶原蛋白是健康血管、肌肉、皮肤、骨骼、软骨及其他结缔组织所需的结构蛋白。抗坏血酸是多种生物合成途径所必需的；当这些途径衰退时，人类会出现一系列被统称为坏血病诊断的症状。此外，没有抗坏血酸，人类无法合成胶原蛋白，而且储存它的能力很低。由于胶原蛋白 IV 的合成在最后一次摄入抗坏血酸后 4–12 周停止，坏血病症状在 4 周后开始可见。柑橘摄入在海上航行中也显得无效，因为蒸汽航行的扩散使许多海上航程太短，症状来不及显现。然而，北极探险仍然足够漫长，许多海员在直到二十世纪初的探险中都遭受坏血病折磨。#footnote[值得注意的是，Robert Falcon Scott 在 1903 年与 1911 年的两次南极探险都深受坏血病之苦。]

长期以来，关于柑橘摄入对预防坏血病无效的错误推断之所以存在，是因为缺乏关于激活胶原蛋白 IV 合成机制的知识。填补这一空白被证明对恢复因果关联至关重要，因为该机制揭示了许多使其成立所必需的范围条件——即时间、温度以及暴露于光或铜。这些条件意味着，治疗效果与结果之间的联系只能在至少 4 周的研究期内、并且抗坏血酸保持完整时才能建立。此外，它们提示，每当等效路径被激活时——例如，如果海员能够食用生肉或任何含有足够抗坏血酸的新鲜食物——这种联系就会变得模糊。因此，当设计没有考虑机制的相关范围条件时，即便对柑橘摄入进行完美随机化，也可能无法揭示其预防效应。

简言之，机制知识改进了科学推断的三项重要标准——可靠性以及内部与外部有效性。但如何系统地研究机制呢？

在下文中，我将呈现路径分析特定版本所提供的答案；该版本把图论与因果关系的反事实模型融合为一个识别机制的强大框架。这一发展大约有 15 年历史，目前仍在全面展开。它已经席卷计算机科学与生物学：生物统计学家现在通常每分钟运行数百万个路径模型来分析基因表达，并理解连接药物治疗及其效果的机制。相比之下，社会科学家似乎仍犹豫不决，不愿拥抱这种路径视角所能带来的诸多好处。本章首要的目的是减少这种犹豫。#footnote[关于使用图论进行机制因果识别的出色讨论见 Morgan 与 Winship（2015，第 10 章）；Pearl 与 Mackenzie（2018，第 9 章）；VanderWeele（2015，第一部分）。本章几乎一切都归功于这些贡献。然而，它对社会科学的机制因果识别采取了更具体的角度。]

为此，6.2 节在科学哲学中定位机制性的“为什么”问题，并讨论在哪些假设下路径或中介变量#footnote[注意，在一些学科中，机制识别与因果中介分析是同义的。这里则把中介视为路径分析的一个特例。]的一般定义可以被称为“机制”。然后，6.3 节讨论如何区分机制性关联与因果机制。为此，它详细阐述这一方法在路径分析方面的一项显著优势——因果假设的图形化呈现，有助于铺陈路径被因果识别或弄错的结构条件。这样，它阐明了图视角如何改进社会科学史上最常应用与引用的方法之一——所谓 Baron-Kenny 中介分析路径——并在此过程中增强我们的条件化策略。

6.4 节讨论路径分析的创新核心——即在观察数据上对总效应、直接效应与间接效应的“分解”与量化。事实上，Judea Pearl 等人引领了一场因果革命，他们定义了因果识别路径的条件，并发展了把总效应分解为直接与间接效应的非参数公式（Pearl, 2022）。这种路径效应量化策略花了一段时间才被接受，并面临来自更传统因果分析阵营的一些根深蒂固的怀疑（例如 Rubin, 2004; Rubin, 2005）。尽管如此，社会科学学者正在慢慢熟悉间接效应及其背后的反事实因果关系理论（见 Imbens, 2020）。

6.5 节复现了发展经济学中一个有影响力的模型，并勾勒了教育研究中的另一个模型。第一个例子展示了在肯尼亚基于创新性整群随机化的所谓机制推断可能具有多强的误导性。第二个例子展示了路径分析如何能够从一个看似毫无效果的美国随机对照试验中得出重要的机制教训。这些例子证明，机制知识对于验证并改进即便来自令人信服研究设计的因果证据都是必不可少的。

本章最后一节旨在约束路径方法的承诺，并驱散因果识别是一项简单技术练习的幻觉。正如随机对照试验或工具变量应用所表明的，魔鬼藏在排他性限制的细节中；在这方面，路径因果识别甚至比通过随机化或准随机化识别总效应要求更高。路径分析提醒我们，我们的模型很少能确保对机制的完美因果识别。事实上，现实世界的复杂性通常使我们用需要排他性限制的分析工具绘制详尽因果地图的尝试受挫。尽管如此，这些限制确保了透明的严谨性，使证据有资格成为因果的、并与单纯关联区分开来。

#sec[6.2　路径可以是机制吗？]

有时，机制、路径与中介这几个概念会令人困惑。这三个术语都遵循增加因果深度的一般观念，即缩小原因与结果之间时间与空间上的邻近性。然而，究竟什么算作因果框架、什么算作机制框架，取决于一个研究领域的相对地位，并且不断变化（另见第 2 章 2.3.1 节）。

在某个特定研究传统与时代中看似足够深的因果机制，在另一个传统中可能被视为肤浅的关联。理想情况下，研究领域随时间增加因果深度，并对可取的具体性与有用的简约性之间的权衡保持谨慎（Craver & Kaplan, 2020）。具体性与简约性的平衡随研究进展而变化，曾经被视为机制的东西可能被作为单独的因果关系来处理。回想引言，识别柑橘摄入与坏血病预防之间机制的关键酸花了 183 年。在尝试分离抗坏血酸的过程中，维生素 C 的摄入本可以恰当地被描述为因果机制。根据新知识，今天的研究者聚焦于更具体的生物合成途径作为不同的因果关系。简言之，研究者已经以更大的因果深度逼近旧的机制。科学哲学家把这种深化过程称为“触底”（bottoming-out，见图 6.1），或者更简单地说，是满足对能够停止因果分析中无限回溯之解释的需求。

追求基础性解释在社会 sciences 中长期以来具有强烈吸引力（见 Elster, 1989; Goldthorpe, 2001; Hedström et al., 1998; Hedström & Ylikoski, 2010; Knight & Winship, 2013）。尽管如此，因果机制也被视为最不被理解的一类因果主张（Gerring, 2010; Hedström & Ylikoski, 2010; Waldner, 2012）。

一些学者用“机制”一词指原始原因与结果之间的一系列事件（Abell, 2004; Mahoney, 2012; Morgan & Winship, 2015; Pearl, 2009; Pearl & Mackenzie, 2018）。“路径”概念同样表示连接原因与结果的中介变量链条。因此，一些人接受把“机制”一词用于跨案例路径分析（见 Gerring, 2010; Imai et al., 2011; Weller & Barnes, 2014; Woodward, 2003, 350–58; Runhardt, 2015; Morgan & Winship, 2015, 325–352）。然而，另一些学者试图把“因果机制”一词专门用于单个案例内的过程追踪（例如 Beach, 2017）。这些学者坚持因果关系的“过程”或“物理”理论，这些理论根据科学告诉我们的世界知识，对因果过程是什么提供实质性说明（Dowe, 2000, 1–11 与第 10 章）。

这些用法远非术语上的微妙差别，而是指向关于机制概念的根本分歧。第一组把因果关系视为认识论问题，可以用概率或反事实模型处理。从这一立场看，确立因果关系是一项逻辑练习，许多技术都能执行——只要它们提供比较（“类型”因果关系；见 Rohlfing & Zuber, 2021, 1634–35）。相反，因果过程理论的持有者坚持因果关系必然是局部的——这意味着它只体现在个别案例中（“标记”因果关系）。按照过程观，在每个独特案例中，因果关系存在于实体活动的细粒度序列中，这些序列必须满足无缝生产连续性标准（Dowe, 2000）。从触底的角度看，过程观的机制因果关系对因果深度提出了最高可能的要求。

作为中介变量（或交互）序列的路径无法满足机制因果关系过程观所建立的本体论标准。第一，无缝生产连续性很难通过路径分析来证明。第二，路径分析的力量恰恰在于从跨案例或样本的比较中作出推断。简言之，从过程因果观来看，路径不配称为“机制”。然而，这种保留在社会科学中相对少见。大多数学者满足于一种证据性的机制观，即把机制视为至少包含一个中介变量的从原因到结果的路径。即便没有满足过程观的高要求，路径分析者也逼近因果深度，因为他们想知道在基础层面是什么连接了假定的原因与其结果，因而以一般形式来追问。正如我们将在下一部分看到的，路径分析在这种追求更深解释的雄心中最大的力量是认识论的。路径分析已经发展出清晰而透明的标准，用以区分因果机制与机制性关联。

#fig("6.1", [逼近因果深度。], scale(125%, reflow: true, cetz_6_1()), width: 92%)

#sec[6.3　用图识别因果机制]

因果识别是一个独立于对机制理论承诺的一般问题（Pearl, 2009）。Pearl 的“因果之梯”隐喻把识别问题的解决方案呈现为通向更可靠因果知识的历史努力（Pearl & Mackenzie, 2018, 23–52）。在这种思路中，科学家从规律性理论经过概率论理论走向干预主义理论，最后到达反事实理论的顶层。正如 Pearl 的论证所示，反事实赢得了最高音调，因为它们综合并改进了先前对因果识别问题的解决方案。

从规律性视角看，只有候选原因与结果的完美序列才构成因果关系的证据。在我们的坏血病例子中，规律性标准要求每一次柑橘摄入都毫无例外地预防坏血病。机制的范围条件表明这一朴素推断大多是错误的。在某些情况下，柑橘可能失效，或者可能在没有柑橘的情况下观察到因果效应。在 Pearl 的论述中，完美规律性的局限促使人们转向概率论的因果说明。

概率论说明承认因果关系由于范围条件与替代机制而展开或失败，但坚持其中许多仍然未知。因此，我们关于柑橘摄入的最佳知识可以聚焦于它是否在净去语境变幻之后影响患坏血病的概率——即平均而言。然而，一个因素影响结果概率的证据也不构成因果关系证据。概率路径的一个局限是它无法确立因果方向——一个被称为“不对称性”或“内生性”的问题。例如，根据观察到的概率，也可能是坏血病导致柠檬摄入。

当候选原因先于结果时，不对称性问题就解决了。确保这种顺序的最佳方式是对候选因果因素获得某种控制。因此，如果我们给健康且顺从的海员在登船时规定柑橘摄入，我们就能为其对患坏血病概率的贡献收集更有说服力的证据。这一路径是因果关系“干预主义”学派的核心。

随着不对称性问题得到解决，因果识别最棘手的问题登上中心舞台。即便在干预主义框架中，混杂因素也可能使识别产生偏误。因此，我们可能把两个事件的序列误认为因果的，尽管它实际上是由于某个第三未观察因素。从逻辑上，反事实因果关系理论能够区分混杂关系与因果关系。当观察到的原因先于结果，并且对其操纵与结果的改变相呼应——若没有干预该改变就不会发生——它就是真正的原因。因此，反事实理论包含了先前所有因果识别路径。此外，它拥抱“本会如何”，并在此基础上为不对称性与混杂问题提供单一的理论解决方案。

反事实路径深深嵌入带图的路径分析中。其记号通过使用有向箭头来回应不对称性问题，以澄清因果方向，与回归框架中典型的等号形成对照。有向箭头在结构依赖中连接“节点”或变量，这些结构让人想起家谱。因此，有向箭头路径中的节点可被称为“祖父母”“父母”“子女”与“孙辈”。这些结构体现强因果假设与弱因果假设。两个节点之间的箭头表示一个弱因果假设。它呈现依赖方向——子变量值响应于父变量所取值而变化——但既不表示其符号#footnote[然而，一些生物学家在记号中引入了正效应与负效应的区分。]也不表示因果效应的规模。最强的因果假设是两个节点之间没有箭头，因为它表明相应变量彼此独立取值。此外，路径分析者引入了所谓“do 算子”来模拟对箭头的干预，并建模其对观察数据移除该箭头的效应。这一算子标志着与基于非干预的传统反事实研究的重要差别。

#subsec[6.3.1　关闭后门]

图论为处理因果识别的两个关键问题——不对称性与混杂——提供了透明策略。图 6.2 以其最简单形式例示了这一任务。

在图 6.2 左侧，我们看到总效应框架的识别，就像在典型的相关或回归分析中一样。要宣称 $X$ 与 $Y$ 之间的关联是因果的，我们首先需要证明 $X$ 先于 $Y$，而不是相反。这一假设体现在箭头的方向中。第二项任务是检查 $X$ 与 $Y$ 之间的关联没有被诸如 $C$ 的第三因素混杂。路径 $X <- C -> Y$ 是所谓“开放后门路径”，可以看作一根管道，非因果方差在其中流动，混杂了 $X$ 与 $Y$ 之间的真实关系。后门路径可以通过两种方式关闭。第一，以 $C$ 为条件。如果我们能保持 $C$ 不变，$X$ 与 $Y$ 之间的后门路径就被关闭，$X$ 与 $Y$ 之间的关联不再被混杂。保持混杂因素不变是一种常见识别策略——例如在多元回归中，我们把 $Y$ 对 $X$ 回归并以 $C$ 为条件（Pearl & Mackenzie, 2018, 157）。第二种广泛使用的方法是随机化 $X$。如果我们随机指派 $X$ 的处理条件，所有流入 $X$ 的关联都被打断，因此所有后门路径都被关闭（比较图 6.2 中间部分）。实验设计建立在处理随机化之上。在准实验设计中——例如断点回归或工具变量——处理指派中的随机性独立于所关注的因果渠道，从自然因素或事件中间接产生（见第 3 章）。如果我们能排除反向因果与混杂，$X$ 与 $Y$ 之间的关联就必然蕴含因果关系。后门标准的力量在于，它揭示了在哪些条件下即便基于观察数据，关联也是因果的。

在机制框架中，关联之因果解释的两个条件相同：$X$ 需要先于 $Y$，并且 $X$ 与 $Y$ 之间的所有后门路径需要被关闭，如图 6.2 右侧所示。然而，这些条件容许对 $X$ 与 $Y$ 之间总效应的因果解释，而不是对机制框架中其他感兴趣量的因果解释——即 $X$ 对 $M$ 的效应（$X -> M$，$M$ 为中介变量），以及 $M$ 对 $Y$ 的效应（$M -> Y$；$Y$ 为结果）。必须满足更多条件，才容许对图 6.2 右侧关联 $b$ 与 $c$ 的因果解释：$X$ 必须先于 $M$，$M$ 必须先于 $Y$。此外，所有三种关联（$a$、$b$ 与 $c$）都必须无混杂，以揭示从 $X -> M$、从 $M -> Y$ 以及 $X -> Y$ 剩余效应的“真实”因果效应。在那个框架中，总效应等于从 $X$ 经 $M$ 到 $Y$ 的效应（间接效应）与 $X$ 对 $Y$ 的剩余效应（直接效应）之和。

如果我们随机化中介模型的处置 $X$，随机化处理会阻断所有流入 $X$ 的箭头。在图 6.2 右侧例子中，随机化意味着排除 $C_1$ 与 $C_2$ 的混杂，使得 $X$ 对 $Y$ 的总效应仍然是真实因果效应。然而，即便处理被随机化，我们仍然无法量化间接效应。原因是 $C_3$ 未被条件化，并混杂了 $M$ 与 $Y$ 之间的关系（路径 $c$）。处置随机化确实关闭了所有流入 $X$ 的后门路径，但不足以识别机制。不幸的是，$M$ 与 $Y$ 之间潜在混杂的问题甚至更深。

#fig("6.2", [有机制与无机制时的因果识别：（a）总效应；（b）随机化；（c）机制；（d）随机化加机制。], scale(122%, reflow: true, cetz_6_2()), width: 96%)

图 6.3 表示一个关于吸烟对子女死亡率效应的著名因果模型。它恰好表示图 6.2 右侧所描述的星座，并代表机制识别的一个根本问题——对撞偏误。对撞偏误困扰了统计学家数百年，并导致无数错误推断，出生体重悖论只是其中一个突出例子。#footnote[很可能是 Barbara Burks 在 1926 年首先使用因果图对这一问题建模。]

让我们考虑图 6.3 中的例子。二十世纪六十年代中期，Jacob Yerushalmy 指出，如果婴儿碰巧出生体重偏低，那么孕期吸烟似乎有益于子女健康——所谓“出生体重悖论”（见 Yerushalmy, 1971）。#footnote[关于出生体重悖论的出色讨论见 Wilcox（2006）。] 直到 2006 年，这一悖论仍未得到解释。

在一个广泛的数据集中，Yerushalmy 发现了意想不到的关系。吸烟者的婴儿比不吸烟者的婴儿更轻。然而，在低出生体重婴儿组内，吸烟母亲的婴儿比不吸烟母亲的婴儿有更高的存活率。仿佛母亲吸烟在出生体重偏低的婴儿组内具有保护效应。推断是“从吸烟到死亡率不存在因果路径”（Yerushalmy, 1971）。怎么会这样？

Yerushalmy 的发现是一种有问题的条件化策略的后果。他没有意识到遗传倾向的重要性，并在图 6.4 左侧模型的假设下运作。然而，即便在那个模型中，以出生体重为条件也没有意义。出生体重不是混杂因素，而是中介变量。以中介变量为条件意味着校正流经它的方差。在例子中，这意味着控制出生体重的间接效应。$X$ 对 $Y$ 的剩余效应通常被视为直接效应。

#fig("6.3", [中介分析中的对撞偏误。], scale(118%, reflow: true, cetz_6_3()), width: 88%)

以中介变量为条件，其正当性在于把间接效应（$X -> M -> Y$）与直接效应（$X -> Y$）分开。因此，它处于传统中介分析的核心。事实上，传统中介分析比较基于两个单独回归的原因效应估计。关键差异在于：在没有中介变量的模型中，$X$ 对 $Y$ 的系数估计与以中介变量为条件的模型中的系数估计之间的差别。作为例示，如果来自原因 $X$ 的效应有 100% 的方差流经中介变量 $M$，那么以 $M$ 为条件会导致原因的零系数。Baron 与 Kenny（1986）沿这些思路定义了检测中介的三个必要但非充分条件#footnote[注意，这篇论文是科学史上被引用最多的论文之一。]：

#bullet-list((
  [$X$ 必须与 $M$ 显著相关。],
  [$M$ 必须与 $Y$ 显著相关。],
  [当 $M$ 保留在模型中时，$X$ 与 $Y$ 之间的总关联必须下降。],
))

这种推理容许根据当我们以 $M$ 为条件时 $X$ 对 $Y$ 的效应如何变化，推断四种类型的中介（见图 6.5）。

传统中介分析在总方差与从 $X$ 经 $M$ 到 $Y$ 的路径（间接效应）相关联、且 $X$ 对 $Y$ 的直接效应没有留下任何未解释部分时，称之为“完全中介”。当以中介变量为条件后 $X$ 对 $Y$ 的直接效应减小时，推断为“部分中介”。当以中介变量为条件不影响 $X$ 对 $Y$ 的直接效应时，推断为“无中介证据”。最后，当对中介变量的调整逆转了 $X$ 对 $Y$ 的效应方向时，推断为“不一致中介”。

出生体重悖论是不一致中介的一个有启发性的例子。原因是低出生体重最突出的因素是一种特定遗传倾向，它对死亡率的影响甚至比吸烟更大。遗传倾向混杂了路径 $M -> Y$，如图 6.4 右侧所示。很容易看出 Yerushalmy 忽略了一个重要混杂因素；不那么容易看出的是，Yerushalmy 对一个对撞变量进行了条件化。

#fig("6.4", [中介分析中的对撞偏误：（a）基础模型；（b）加入遗传倾向。], scale(118%, reflow: true, cetz_6_4()), width: 94%)

当一个相同结果依赖于两个不同原因时，或者用图形术语说，当至少两个箭头指向同一节点时，就出现了对撞变量。在图 6.4 中，出生体重是一个中介变量（$X -> M -> Y$）和一个对撞变量（$X -> M <- C$）。调整对撞变量意味着打开一条从 $X$ 经 $C$ 到 $Y$ 的原本关闭的后门路径。换句话说，以出生体重为条件在母亲吸烟与子女存活之间制造了一种虚假的正关联，因为遗传倾向混杂了出生体重与子女死亡率之间的关系。

简言之，Yerushalmy 令人惊讶的发现来自这种麻烦的条件化策略。以出生体重为条件导致在低出生体重儿童层内进行一种全新的比较。在这个新层内，吸烟母亲似乎对婴儿存活有正向影响。然而，这种关联是虚假的。遗传倾向对出生体重的影响甚至比吸烟更强，而且如果不加控制，它会使出生体重与子女死亡率之间的关联产生偏误。

出生体重悖论的图论解决方案至少提供两个重要教训。第一，以混杂因素为条件关闭后门路径并产生无偏关联，而以中介变量和/或对撞变量为条件则导致有偏关联。第二，对机制的因果识别更重要的是，标准中介分析被证明不可靠。以对撞变量为条件已经造成了无数“中介谬误”（Pearl & Mackenzie, 2018, 315）。尽管意识有所提高，这一问题的普遍性仍可能被低估。事实上，中介谬误并不限于不一致中介的情形。相反，它们可能影响所有类型的传统中介，并带来显著后果。如果无法排除对撞变量，基于回归的中介分析就不能被信任会产生可靠效应估计，因为我们无法量化以中介变量为条件所引入的偏误。

#fig("6.5", [中介的类型。（注：\*\*\* 表示显著性水平。）], scale(118%, reflow: true, cetz_6_5()), width: 98%)

图 6.6 例示了一个更复杂的因果系统，其中我们可能对路径 $X -> M_1 -> M_2 -> Y$ 相对于路径 $X -> M_3 -> Y$ 的相对重要性感兴趣。这一识别任务显然超出了回归框架的可能性，要求图所提供的更强大的路径分析路径。

整体模型包含 11 个变量，由 16 条路径组成。后门标准引导我们采取有效的条件化策略。$X$ 与 $Y$ 之间不存在混杂，总效应代表真实因果效应，因为我们宣称该因果系统是穷尽的。然而，估计所关注两条路径的间接效应需要条件化。路径 $b$ 的效应除非以 $C_1$ 为条件，否则有偏。路径 $d$ 的效应除非以 $C_2$、$C_3$ 或 $C_2$ 与 $C_3$ 为条件，否则有偏——以这些混杂因素中的任何一个为条件都有效地阻断了后门路径 $M_2 <- C_2 -> C_3 -> Y$。$A_1$ 可以被视为 $Y$ 的一个替代解释，对其无需条件化，因为它不影响所关注的量。$C_4$ 与 $C_5$ 不应被条件化：$C_4$ 是一个对撞变量，会打开非活跃的后门路径 $M_3 -> C_4 -> C_5 -> Y$；类似地，由于扩展对撞规则——甚至对撞变量的“后代”也会激活后门路径——$C_5$ 也不应被条件化。

#fig("6.6", [更复杂的路径。], scale(122%, reflow: true, cetz_6_6()), width: 96%)

由后门标准引导的条件化策略的总体目标是阻断所有在原因与结果之间产生非因果关联的路径，同时又不经意地阻断任何产生因果效应本身的路径（Morgan & Winship, 2015, 109）。在图 6.2 中以 $C$ 为条件是一个可行选项，而在图 6.3 中以 $M$ 为条件会打开一条原本关闭的后门路径。最终，按照 Morgan 与 Winship（2015, 109），后门标准可以定义如下：

#quote-block[
  如果一条或多条后门路径连接因果变量与结果变量，那么在对一组变量 $Z$ 进行条件化后，因果效应被识别，如果：

  条件 1：在对 $Z$ 条件化后，因果变量与结果变量之间的所有后门路径都被阻断；如果每条后门路径（a）包含一条中介链，其中间变量属于 $Z$；或（b）包含一个相互依赖的分叉，其中间变量属于 $Z$；或（c）包含一个相互因果的倒分叉，其中间变量及其所有后代都不属于 $Z$，那么情况总是如此。

  并且

  条件 2：$Z$ 中没有变量是因果变量的后代，且位于从因果变量出发并到达结果变量的任何有向路径上。
]

然而，关闭后门只是两种可能识别策略之一。

#subsec[6.3.2　关闭前门]

前门标准提供了另一种有趣的识别策略，来自因果图论，适用于关键混杂因素仍未被观察到的情况。例如，让我们转向 Glynn 与 Kashin（2018）关于技能与劳动力市场的获奖论文。Glynn 与 Kashin 把前门标准应用于一个关于《职业培训伙伴法案》（JTPA）效应的知名数据集。该法案设立了一个职业培训项目，为参与者装备不同技能。数据集包含申请该项目的人、他们是否出席以及他们在 18 个月内收入的数据。该研究包括一个随机对照试验（RCT）与一个观察成分。图 6.7 提供了一般问题（左）、示例（中）与前门路径（右）的因果图。

变量 `signed up` 记录一个人是否报名参加职业培训，变量 `showed up` 记录报名者是否使用了服务。项目只有在使用者出席时才能影响收入，因此 `signed up` 到收入之间没有直接箭头很容易证成。换句话说，整个效应都被中介了。比方说，原因、结果与中介变量都受申请者一般动机的影响，但不幸的是，我们没有测量动机。在因果图中，未测量变量通常用空心节点描绘。

前门的逻辑是阻断所有流入 $M$ 的路径——换句话说，屏蔽中介变量。在图 6.7 的例子中，我们可以随机致电申请者使其退出，并把被随机取消的申请者与获得真正培训的申请者相比较。当所有前门路径都被关闭时，路径 $b$ 与 $c$ 的估计可以计算，并且按定义是无偏的。在那个例子中，在没有直接效应的情况下，间接效应等于总效应，而使用前门得到的估计等于基于 $X$ 随机化的估计。Glynn 与 Kashin 把前门预测与随机对照实验的预测相比较，发现结果非常相似（Glynn & Kashin, 2018）。

前门路径可以移除几乎全部因遗漏动机混杂因素而引入的偏误。相比之下，在没有条件化动机可能性的情况下同时使用后门进行估计，与实验结果和前门路径都存在实质性差异（Glynn & Kashin, 2017, 2018）。

按照 Morgan 与 Winship（2015, 333–334），前门标准可以定义如下：

#quote-block[
  如果一条或多条未阻断的后门路径连接因果变量与结果变量，那么在对一组构成识别机制的观测变量 $M$ 进行条件化后，因果效应被识别，如果

  条件 1（穷尽性）：集合 $M$ 中的变量拦截了从因果变量到结果变量的所有有向路径。

  并且

  条件 2（隔离性）：没有未阻断的后门路径连接因果变量与集合 $M$ 中的变量，并且从集合 $M$ 中的变量到结果变量的所有后门路径都可以通过对因果变量进行条件化而阻断。
]

#fig("6.7", [如何屏蔽中介变量。], scale(135%, reflow: true, cetz_6_7()), width: 98%)

至此，我们已经学习了两种识别因果机制的不同方式。按定义，关闭所有后门路径或关闭所有前门路径，即便在观察数据中也能得到因果估计。后门路径的逻辑解释了为什么间接效应的识别既不能由原因的随机化来保证，也不能由传统基于回归的中介分析所应用的以中介变量为条件来保证。下一节讨论尽管如此如何识别间接效应与直接效应。

#sec[6.4　识别间接效应]

长期以来，中介分析者定义：

$ "总效应" = "直接效应" + "间接效应" . $

这一公式把间接效应理解为一个剩余范畴。Baron-Kenny 路径（1986）完全建立在这一逻辑支柱上。作为直接后果，传统路径建议以中介变量为条件来得到直接效应，并凭借复合假设，把中介的间接效应计算为总效应减去直接效应。

如已经看到的，第一个问题是复合成立需要 $M$ 与 $Y$ 不被混杂，或者换句话说，对撞偏误可以被排除。第二个问题是剩余项的估计只有在严格线性系统中才可信。一旦我们放松线性假设，复合规则就失效（Pearl & Mackenzie, 2018, 322–336）。#footnote[传统中介分析的问题非常根本。基于差分方法的中介分析（Baron & Kenny, 1986; Judd and Kenny, 1981）与线性回归模型在存在交互、非线性、二值结果、未观察混杂因素及其他建模复杂情况时会遭受问题（见 Shpitser, 2013）。]

#subsec[6.4.1　非线性系统中的间接效应]

间接效应、直接效应与总效应的语言在 1970 年代发展起来，但直到最近，间接效应才以因果术语被定义。这一转变意味着拥抱反事实思维。

让我们从使用 do 演算的直接效应开始。在处理（$X$）、中介变量（$M$）与结果（$Y$）的简单图中，当我们干预 $X$ 而不允许 $M$ 改变时，就得到 $X$ 对 $Y$ 的直接效应。我们执行 $op("do")(M = 0)$，并把单元随机分配到 $op("do")(X = 1)$ 或 $op("do")(X = 0)$。我们称之为“受控直接效应”或 CDE。

当我们强制中介变量取值为零时，得到 CDE(0)，可以计算为

$ op("CDE")(0) = op("Pr")(Y = 1 | op("do")(X = 1), op("do")(M = 0)) - op("Pr")(Y = 1 | op("do")(X = 0), op("do")(M = 0)) . $

如果强制中介变量为 1，我们会把所得的受控直接效应记为 CDE(1)。然而在实践中，这种替代策略可能证明是不明智的，因为它把 $M$ 强制在可能不合理观察到的 $X$ 实例上。此外，从 CDE(1) 与 CDE(0) 之差推断直接效应，是从过度控制的实验进行推断。

所谓“自然直接效应”或 NDE 提供了另一种视角。我们随机化 $X$，但让 $M$ 取它自然会取的值。“本会”表明需要反事实，可以计算如下：

$ op("NDE") = op("Pr")(Y_(M = M_0) = 1 | op("do")(X = 1)) - op("Pr")(Y_(M = M_0) = 1 | op("do")(X = 0)) . $

NDE 从处理（$X = 1$）下且在空 $M$ 下出现正面结果的概率中，减去无处理（$X = 0$）下且 $M$ 等于零时出现正面结果的概率。简言之，NDE 保持中介变量不变，同时把处理强制推向特定值。与直接效应不同，间接效应没有受控版本，因为无法通过保持某个变量不变来禁用直接路径。

间接效应也有自然版本，同样需要以反事实术语思考。当我们将放弃处理、但允许中介变量在场时，就是自然间接效应（NIE）。理解间接效应的因果属性需要双重嵌套反事实。用形式化术语，我们可以如下定义自然间接效应：

$ op("NIE") = op("Pr")(Y_(M = M_1) = 1 | op("do")(X = 0)) - op("Pr")(Y_(M = M_0) = 1 | op("do")(X = 0)) . $

第一项表示在无处理但中介变量在场时出现正面结果的概率。从这个量中，我们减去在“自然”情境（处理与中介变量都给定）下正面结果的概率。

反事实 $M_1$ 必须逐案为每个观测计算。这一要求使自然间接效应超出实验者的能力范围，因为他们可能不知道在个体单元层面任何特定处理 $X$ 下中介变量 $M_1$ 的值。然而，假设 $X$ 与 $M$ 以及 $M$ 与 $Y$ 之间没有混杂（即排除混杂与对撞偏误），NIE 仍然可以在观察数据上计算。自然间接效应意味着拒绝给任何人处理，并让中介变量对每个个体取其在反事实处理在场时会取的值。其差值产生 Pearl 与 Mackenzie（2018, 333）的中介公式如下：

$ op("NIE") = sum_m [op("Pr")(X = 1) - op("Pr")(X = 0)] dot op("Pr")(Y = 1 | X = 0, M = m) . $

该表达式代表 $X$ 对 $M$ 在（方括号中）中介变量取值 $m$ 的单元子集上的效应，乘以 $X = 0$ 且中介变量取值 $m$ 时 $Y = 1$ 的概率。如此表述，NIE 揭示了系数乘积观念的来源，并把两个非线性效应的乘积呈现出来。此外，这一公式允许计算由中介解释的部分以及归功于中介的百分比。

#subsec[6.4.2　当原因与中介变量相互作用时的间接效应]

当中介变量与假定原因（或“暴露”）相互作用时，间接效应的识别变得更加复杂。对独立变量与中介变量相互作用时总效应分解的统一视角由 VanderWeele（2014）提供。

迄今为止，效应分解意味着把总效应分为间接与直接效应。在存在暴露—中介交互时，需要增加两个组成部分：一个仅由交互导致；另一个由中介与交互共同导致（见 VanderWeele, 2014, 751）。识别效应量的反事实假设与无交互因果中介分析所需假设相似。与因果中介情形一样，包含交互的间接效应需要双重嵌套反事实，而直接效应需要较弱假设。将交互量归因于间接效应还是直接效应，仍然是一个经验问题。图 6.8 例示基于 VanderWeele（2014, 757）的两种可能回应策略。

#fig("6.8", [四重分解。], scale(125%, reflow: true, cetz_6_8()), width: 96%)

图 6.8 中描绘的四重分解同时包含中介分解与交互分解。

对于交互，参考交互（$op("INT")_("ref")$）与中介交互（$op("INT")_("med")$）合并为归因于交互的部分（PAI）。归因于交互的部分（PAI）与受控直接效应（CDE）及纯间接效应（PIE）合并，给出总效应（TE）。

对于中介，受控直接效应与参考交互（$op("INT")_("ref")$）合并，给出纯直接效应（PDE）；纯间接效应（PIE）与中介交互（$op("INT")_("med")$）合并，给出总间接效应（TIE）；纯直接效应（PDE）与总间接效应（TIE）合并，给出总效应（TE）。

#subsec[6.4.3　小结]

图论揭示，因果机制的识别需要反事实。当我们放弃处理但中介变量在场时，就是自然间接效应。与处理与中介变量都在场的情形相对照，我们可以量化 $X$ 对 $Y$ 的效应中有多少被中介变量 $M$ 捕捉，以及 $Y$ 中有多少归功于仅 $M$。一旦满足后门标准（例如所有后门路径都被关闭），这种自然间接效应就衡量了一个因果机制。

这一定义的后果是深远的。与传统中介分析相比，因果机制的识别似乎比随机化更遥不可及。看似坏消息的东西也可以是好洞见，因为自然间接效应产生了一个剥离任何参数假设的中介公式。在一些假设下，这一公式容许基于观察数据量化因果机制。6.5 节以一个著名识别争论的例子来证明这一主张。

#sec[6.5　应用]

#subsec[6.5.1　驱虫之争的机制视角]

在这一应用案例中，我为“驱虫之争”增添一个因果中介视角——这是一场关于肯尼亚有影响力的整群随机化解释的著名争论；除其他研究外，它为其作者之一 Michael Kremer 赢得了 2019 年诺贝尔经济学纪念奖。

该研究源于如下证据：全球近二十亿人——大多是儿童——感染肠道蠕虫。这些物种栖息在人类消化道中；它们通过感染者的粪便排出虫卵进行传播。没有良好的卫生条件，这些微小的虫卵可以不知不觉地到达另一个人的皮肤或食物上。一旦有人摄入虫卵，再感染循环就继续。糟糕的卫生设施与卫生习惯使感染在局部传播。

2004 年，一项里程碑式研究表明，一种廉价的寄生虫药物可以改善许多发展中国家数百万儿童的健康与入学率（Miguel & Kremer, 2004）。十一年后，《卫报》一则头条报道称驱虫治疗已被驳倒。2021 年，一项仔细开展的复现研究重申了最初发现（见 Ozier, 2021）。为什么？

Miguel 与 Kremer 有说服力地论证，由于蠕虫的传染性，个体治疗不太可能有效，因为儿童会很快与其他儿童互相再感染。因此，他们在肯尼亚开展了一项包罗广泛的实地实验，在学校层面使用整群随机化。该实验在三个波次中比较了 25,000 多名处理组儿童与每一波次属性相似但抑制了处理的对照组。他们发现治疗对入学率有显著效应，不仅在处理区域（最多 3 km）内，而且在周边区域（距处理区域 3–6 km）也是如此。

复现分析主要确认了处理区域内的直接效应。然而，溢出效应成为争论对象，并在一些设定中变得不显著（例如 Aiken et al., 2014）。关于复现的争论涉及许多有影响力的学者，被若干博客报道，最终被称为“驱虫之争”。对该争论的系统综述似乎恢复了对原研究关键发现的信任。Ozier（2021）得出结论：如果说有什么的话，多年争论与复现反而强化了他对主效应的信念。简言之，看起来 Miguel 与 Kremer 的处理确实对儿童入学率产生了可观的正面影响。

然而，还有第二条怀疑路线，它较少关心总效应的显著性水平，而更多关心间接效应的合理性。正如我们所学到的，间接效应考虑的是：在给定没有处理（未摄入驱虫药）但把中介变量（事实上被驱虫）设定为如同接受处理（摄入驱虫药）时的值的情况下，出现正面结果（入学）的概率。我们将其与在自然条件下同时给定处理（摄入驱虫药）与中介变量（被驱虫）时出现正面结果（入学）的概率作对比。基于 Pearl 的中介公式，我们可以使用观察数据计算自然间接效应。如果我们能排除中介变量（被驱虫）与结果（入学）之间的混杂，结果就能获得因果解释。

这一机制视角至少有两个理由非常令人感兴趣。第一，驱虫专家对发现投以相当怀疑。流行病学家因方法学理由（未实施盲法治疗）拒绝把该论文纳入元研究，而是引用现有流行病学研究；这些研究如果说有什么的话，只显示驱虫对入学率有非常温和的效应。换句话说，Cochrane 综述的作者不相信驱虫能产生如 Miguel 与 Kremer 所报告的那样可观的效应（Taylor-Robinson et al., 2015）。第二，原实验的作者把其研究及结果表述得仿佛他们拥有关于整个机制的有力证据。用作者摘要的话说，“驱虫实质性改善了处理学校与邻近学校未处理儿童的健康与学校参与，而且这些外部性大到足以证成完全补贴治疗”（Miguel & Kremer, 2004, 159）。简言之，作者的推断是其证据指向一个明确建议：补贴驱虫治疗，因为被驱虫的学生有更高的入学可能性。是经由药物摄入的驱虫导致学生更经常上学吗？

基于原始数据，中介公式可以被用来审视这一机制主张。表 6.1 包含基于 Miguel 与 Kremer（2014）及 Miguel 等人（2014）复现数据计算自然间接效应、自然直接效应与总效应所需的全部概率。#footnote[对于复现，我使用一个基于实地实验第一时期药物治疗的非常简单的模型。实验有三个波次，但比较组在波次之间发生变化，而且由于对入学率的效应主要是第一波次的结果，我只聚焦第一波次。对于中介变量，我使用基于 1999 年 WHO 标准的任何中度或重度蠕虫感染的反向指示变量。当处理组学生确实无蠕虫时，我认为机制在场。对于结果，我使用学生在突击访问时是否在校的虚拟变量。目前的数据文档堪称典范（见 Miguel and Kremer, 2014; Miguel et al., 2014; Hicks and Nekesa, 2014）。] 通过把间接与直接效应量与总效应联系起来，我们可以得出有价值的结论。自然间接效应支持流行病学家的怀疑。总效应中只有 1.8% 会仅由无蠕虫学生实现。相比之下，总效应的 94.2% 与除驱虫学生之外的处理的自然直接效应相关。最后，入学效应中的 5.8% 归功于处理驱虫学生的能力。#footnote[建模这些数字的另一种方式是使用 R 或 Stata 等软件中的现成包。在 Stata 中，你会使用模型构建器并绘制中介模型的简单图。估计所有路径系数后，可以使用 `teffects` 命令把效应分解为总效应、直接效应与间接效应（见 Bollen, 1989; Sobel, 1987）。注意该命令仍然假设线性，并在本例中导致有偏估计。]

#tab("6.1", [处理、机制、结果以及自然直接（NDI）、间接（NIE）与总效应（NTE）的概率], {
  set text(size: 8.4pt)
  set par(first-line-indent: 0pt, leading: 0.6em, justify: false)
  block(width: 92%, align(left)[*处理条件、中介条件与结果概率*])
  v(0.2em)
  align(center, table(
    columns: (auto, auto, auto, auto, auto, auto),
    inset: (x: 4pt, y: 2.2pt),
    align: center + horizon,
    stroke: none,
    table.header(
      [*处理*], [*被驱虫*], [*在校*], [], [*处理*], [*被驱虫（%）*],
      [], [], [*（%）*], [], [], [],
    ),
    table.hline(stroke: 0.55pt),
    [是], [是], [0.90], [], [否], [0.55],
    [是], [否], [0.86], [], [是], [0.59],
    [否], [是], [0.86], [], [], [],
    [否], [否], [0.85], [], [], [],
    table.hline(stroke: 0.55pt),
  ))
  v(0.5em)
  align(center, table(
    columns: (auto, auto, auto, auto),
    inset: (x: 5pt, y: 2.4pt),
    align: (left + horizon, left + horizon, left + horizon, left + horizon),
    stroke: none,
    table.header([], table.cell(colspan: 3, align: center)[*推断*]),
    table.hline(stroke: 0.55pt),
    [NIE], [0.05], [NIE/TE], [1.8　1.8% 的入学效应会仅由无蠕虫学生实现],
    [NDE], [2.7], [NDE/TE], [94.2　94.2% 的入学效应与除驱虫学生之外的处理相关],
    [TE], [2.9], [1-NDE/TE], [5.8　5.8% 的入学效应归功于处理驱虫学生的能力],
    table.hline(stroke: 0.55pt),
  ))
  v(0.25em)
  block(width: 92%, align(left)[
    #set text(size: 8pt, fill: luma(50))
    #set par(first-line-indent: 0pt, leading: 0.62em, justify: true)
    注：比较上文 NIE、NDE 与 TE 的方程。
  ])
})

这些数字如何理解？

Humphreys（2015）出于对研究机制要素的关切，非常详细地记录并评论了驱虫之争。他指出可以从实验文档中学到的若干重要方面。基于背景信息与流行病学家的怀疑评论，我们可能在处理与结果之间添加若干路径（见图 6.9）。因果图揭示，上述自然间接效应估计并未被识别。在这个路径系统中没有任何东西被识别，因为太多节点未被观察。让我们简要描述图 6.9 中的路径。

处理的一个要素是似乎有效驱虫的药物摄入。仅驱虫的效应相对较弱，如表 6.1 的路径分析所确认。药物摄入至少还有两个对入学率的影响，在现有数据下无法分离。被驱虫的学生产生溢出，而溢出可能反馈给处理组。这种反馈有问题，因为它破坏了处理组与对照组独立的假设——这个问题最初迫使人们诉诸整群随机化。

除溢出之外，药物摄入可以产生安慰剂效应。学生因为药物而感觉更好，无论是否被驱虫，这可能提高入学率。由于对照组未接受安慰剂治疗，我们无法估计安慰剂效应。更令人担忧的是研究组在药物摄入之外如何处理处理组。文档文件列出了健康讲座、学校墙报、对处理学校教师的培训、鼓励处理组学生洗手、穿鞋以及避免淡水（见 Hicks & Nekesa, 2014, 7）。#footnote[学校层面的教育处理是同一 NGO 另一项单独干预的一部分，原则上可以根据数据加以控制（见 Hicks & Nekesa, 2014, 5）。事实上 Miguel 与 Kremer 对这些干预进行了条件化。他们写道：“这些项目都不涉及学生的健康治疗，而且鉴于交叉设计，不太可能使识别 PSDP 项目学校与比较学校之间的平均处理效应复杂化。”然而，在许多设定中，Miguel 与 Kremer（2004）控制了通过这些其他项目的援助分配。仅一页之后，他们不考虑任何潜在偏误地写道：“干预的教育成分聚焦于教儿童避免疾病。健康教育者解释了不同类型蠕虫［相关蠕虫类型之一］的传播媒介，并促进洗手、穿鞋与避免接触淡水”（2014, 7）。] 这一广泛处理具有明显的健康效应——包括对驱虫的贡献——这提示处理组学生很可能清楚地意识到自己接受了一个包罗广泛的处理包。因此，除药物摄入之外，至少还有三条路径从该处理延伸出来。

第一，关于健康问题的教育要素可能除了驱虫之外还影响了学生的福祉，这提高了他们到校的概率。第二，如此明显地接受处理可能激活霍桑效应，即鉴于实验者为处理组提供的努力，参与者使实验成功的意愿上升。例如，教师可能只是鼓励处理组学生出席，因为他们知道入学率是一项重要测量（尽管必须指出，入学率的测量是通过突击访问实现的）。第三，健康教育除了驱虫药物摄入与入学率之外，还影响被驱虫的可能性。因此，被驱虫对入学率的效应（包括溢出效应）被混杂了。知道了健康教育影响的方向（增加驱虫与入学），经由药物摄入的驱虫对入学率本已微弱的间接效应很可能是向上有偏的。这一视角揭示，作者们作出了强烈的机制推断，却从未量化其假设机制的重要性，也没有注意到鉴于手头可观察数据，间接效应无法被精确识别。

#fig("6.9", [驱虫之争中的机制。], scale(128%, reflow: true, cetz_6_9()), width: 98%)

这种机制视角也揭示了对流行病学家主要批评的评价。Cochrane 综述者把该研究归类为证据非常弱，主要因为对照组缺乏安慰剂治疗。事实上，除溢出路径外，处理与结果之间的所有替代路径本都可以通过安慰剂治疗关闭。这一考虑也适用于教育健康要素。

因此，机制视角实质性地限定了这一里程碑研究的推断。第一，确认了从处理经被驱虫到更高入学率的显著间接效应。然而，这一间接效应只解释了入学率提高的非常边缘的部分。更重要的是由整个处理包（超出驱虫学生能力）触发的间接效应。入学率的上升主要是不同路径的复合：从霍桑路径经过健康教育路径到潜在安慰剂路径，合起来对入学率的作用大约比驱虫效应强 54 倍。建议分发廉价药物的总体推断可能会被建议提供所谓更昂贵的健康教育所取代。

需要非常清楚地说，Miguel 与 Kremer 的研究执行得相对良好，仅凭整群随机化的逻辑就值得称赞。尽管如此，对这一实验的机制视角表明，随机化并不容许机制推断。虽然处理包的总效应可能仍被完美识别，但机制视角有助于识别处理中哪些要素创造了更强或更弱的通往结果的路径。知道霍桑、安慰剂或健康教育对入学率大幅上升贡献了多少是极其有趣的，因为这种效应分解可以帮助改进未来类似实验。就像柠檬—坏血病例子一样，实验者需要禁用这些替代路径（排他性限制）才能得到正确推断。

机制视角可能有助于理解执行良好的实验中所谓强效应。此外，它可以在实验似乎毫无结果的地方揭示因果机制。

#subsec[6.5.2　芝加哥学校改革的机制视角]

1998 年，美国教育部长 William Bennet 称芝加哥公立学校是全国最差的。然而，1990 年代末的若干改革把它们从最差推向“全国创新者”。#footnote[其发明者之一 Arne Duncan 成为 Barack Obama 政府的教育部长。] 核心改革之一涉及一个名为“人人学代数”（Algebra for All）的项目，即高中九年级学生的必修预备课程。乍看之下，该项目似乎是成功的，因为数学成绩显著上升。然而，由于 K-8 课程的变化（一个重要混杂因素），入学九年级学生的资质已经在提高。一旦控制这一混杂因素，该改革与九年级学生的数学表现就没有显著相关。在这里，故事通常会结束。

幸运的是，Guanghei Hong 教授保持好奇，因为她知道当“人人学代数”引入时，改变的不只是课程。成绩较低的学生发现自己与成绩较高的学生同处教室，跟不上进度。与补习班相比，混合班级对学生与教师造成的有害效应是众所周知的。简言之，Hong 女士怀疑处理包产生了未预料到的副作用。把课堂环境作为改革与结果之间的中介变量进行检验清楚表明，这条路径有负面后果。一旦将其纳入考虑，直接效应转为正向。教训似乎很清楚：取消混合班级并保留预备课程是合乎逻辑的结果，并创造了修改后“人人学代数”项目的成功故事。

芝加哥的学生从一种机制视角中显著受益，而该教育项目乍看之下曾被错误地认为是失败。从这个例子我们学到，不同机制可以相互抵消（Kenny［1998］所谓的“相反中介”），这表明即便基于随机处理的零发现，也值得在机制层面更仔细地审视。“人人学代数”的例子类似于柠檬与坏血病预防之间曾被否定的因果联系，尽管其复兴发生在短得多的时间里。

#sec[6.6　不可制造因果幻觉]

路径学者已经彻底改变了我们对因果识别的看法。路径的反事实视角揭示，因果关系的根本问题——不对称性与混杂——可以在逻辑上通过关闭后门或前门来解决。这一视角拥抱诸如随机化或准实验的传统反事实因果推断。因果图有助于使其逻辑与假设非常透明。把后门逻辑应用于一般定义的因果机制揭示两件事。第一，传统路径不适合识别因果机制，因为它们可能弄错其结构。路径分析通过聚焦间接效应解决了这一问题。这一视角揭示，因果机制可以通过可观察概率与反事实概率的非参数比较来量化。赋予这些数字因果含义取决于一个简单假设：路径系统中的路径估计必须无混杂。

不幸的是，这种无混杂不能完全由随机化来确保——尽管处置的随机化对阻断所有流入候选原因的路径有很大帮助。此外，只有当给定一个理论上穷尽的因果系统，并且所有混杂因素都被观察到并加以条件化时，因果机制才能被识别。基于理论上定义的因果系统，可以确定有效的去混杂策略。当我们提醒自己对撞偏误问题时，任务的复杂性就显现出来。对撞偏误是路径系统中单一被混杂路径的实例，在最坏情况下导致对间接与直接效应的完全误导性估计——例如当吸烟母亲被理解为提高其子女存活率时。此外，包含许多中介变量序列的复杂路径会使识别任务复杂化，错误推断的机会成倍增加。

识别因果机制的路径视角在逻辑上很简单。然而，只有当给定一个理论上穷尽的因果系统，其中关闭后门所需的所有变量都被测量、无误差并加以条件化时，机制才能被识别。在经验上，这些假设很难满足。因此，依赖路径或因果机制的研究应当避免制造因果幻觉，以为后门标准将轻易解决识别任务。

路径路径更大的力量不在于提供现成的因果推断工具，而在于提供一种视角，能够增强对因果识别机制所需之物的透明度。它补充了通常寻求识别总效应的标准因果推断路径。寻找间接效应的机制分析追问一种更深形式的为什么。对这些更深问题的初步回答有时可能非常一般，例如连接原因与结果的单一中介变量；有时也可能跨越非常复杂的路径系统。然而，即便最一般的机制也能揭示大量信息。想一想柠檬预防坏血病的能力、吸烟母亲降低其子女存活率、驱虫提高入学率的能力，或预备课程改进学校表现。在本章所有例子中，关于单一中介变量的证据都相当程度地限定了因果关系的推断。

尽管机制视角能够限定即便执行良好的实验的推断，其附加值仍是补充性的。随机处理促进因果机制的识别，因为重要的混杂来源由设计抹去。反过来，机制也改进对执行良好的实验的操作与推断。我们对机制了解得越多，就越能识别总效应。

#subsec[延伸阅读]

有三本书对理解因果中介非常有帮助。关于因果中介分析（包括有调节的中介）最全面的著作很可能是 VanderWeele 的《因果推断中的解释：中介与交互的方法》，2015 年由 Oxford University Press 出版。尽管可能是最全面的，它从生物统计学视角处理该问题。更容易进入因果中介的可能是 Pearl 与 Mackenzie（2018）由 Basic Books 出版的《为什么之书》第 9 章“中介：寻找机制”。整本教科书都强烈推荐，以便在统计学史背景下阐明因果识别的近期发展。最后，Morgan 与 Winship（2015）第 10 章“机制与因果解释”在某种程度上介于 VanderWeele 基于方程的洞见与 Pearl 和 Mackenzie 引人入胜的叙事之间。他们关于反事实与因果推断的整本书都值得推荐，因为它从社会科学视角涵盖几乎所有因果识别任务，同时保持对图论与反事实思维的深层承诺。

#subsec[实用网站]

除书籍之外，还有两个关于因果中介的信息丰富的网站。David Kenny 的网站定期更新中介分析，也涵盖因果中介中的问题（http://davidakenny.net/cm/mediate.htm）。另外，哥伦比亚大学提供关于因果中介的信息，包括 VanderWeele 基于哈佛生物统计学研讨系列的录制讲座（https://www.publichealth.columbia.edu/research/population-health-methods/causal-mediation#websites）。

#subsec[软件推荐]

因果中介、机制识别或因果路径分析相对较新，并以快速发展为特征。公式、方法与软件应用也随之变化。尽管如此，若干软件包已被证明极其有用。

#num-list((
  [*R 的 mediation 包*（Tingley et al., 2014）：`mediate()` 函数基于 Pearl 的中介公式估计自然直接与间接效应；$X$-$M$ 交互可通过 `test.TMint()` 函数进行（显著发现意味着无 $X$-$M$ 交互假设不成立）；敏感性分析函数 `medsens()` 允许研究者通过模拟检验其发现对潜在未测量 $M$-$Y$ 混杂因素的稳健性。所有分析结果用 `summary()` 与 `plot()` 函数显示。],
  [*SAS 宏：*该 SAS 宏是一种基于回归的路径，用于估计受控直接效应以及自然直接与间接效应。该宏几乎可以处理所有分布与链接假设（比较 Valeri et al., 2013）。],
  [*Stata：*`paramed` 包（无敏感性分析）（Emsley et al., 2013）；`ldecomp`（无敏感性分析）（Buis, 2010）；`medeff`（敏感性分析）（Hicks and Tingley, 2011）；`gformula`（在处理后与时变混杂时有用）（Daniel et al., 2011）。],
))

#point-box("复习问题")[
  #num-list((
    [在哪些条件下机制可以被因果识别？],
    [与受控间接效应相比，什么是自然间接效应？],
    [为什么随机化可能识别因果关系，却不一定识别间接效应？],
    [为什么传统中介分析对于机制的因果识别可能具有误导性？],
    [机制证据如何帮助改进实验的实施？],
    [处理—中介交互对机制识别有何后果？],
    [机制因果识别的局限是什么？],
  ))
]

#refs-heading()

#ref-entry[Abell, P. (2004). Narrative explanation: An alternative to variable-centered explanation? _Annual Review of Sociology, 30_, 287–310. https://doi.org/10.1146/annurev.soc.29.010202.100113]

#ref-entry[Aiken, A., Davey, C., Hayes, R., & Hargreaves, J. (2014). _Re-analysis of health and educational impacts of a school-based deworming program in western Kenya: A pure replication_. 3ie replication paper 3, part 1. International Initiative for Impact Evaluation (3ie). https://doi.org/10.1093/ije/dyv127]

#ref-entry[Baron, R. M., & Kenny, D. A. (1986). The moderator–mediator variable distinction in social psychological research: Conceptual, strategic, and statistical considerations. _Journal of Personality and Social Psychology, 51_(6), 1173–1182. https://doi.org/10.1037/0022-3514.51.6.1173]

#ref-entry[Beach, D. (2017). What are we actually tracing? Process tracing and the benefits of conceptualizing causal mechanisms as systems. _Qualitative & Multi-Method Research, 14_(1/2), 15–22. https://doi.org/10.5281/zenodo.823306]

#ref-entry[Bollen, K. A. (1989). _Structural equations with latent variables_. Wiley. https://doi.org/10.1002/9781118619179]

#ref-entry[Buis, M. (2010). Direct and indirect effects in a logit model. _The Stata Journal, 10_(1), 11–29.]

#ref-entry[Craver, C. F., & Kaplan, D. M. (2020). Are more details better? On the norms of completeness for mechanistic explanations. _The British Journal for the Philosophy of Science, 71_(1), 287–319. https://doi.org/10.1093/bjps/axy015]

#ref-entry[Daniel, R. M., De Stavola, B. L., & Cousens, S. N. (2011). gformula: Estimating causal effects in the presence of time-varying confounding or mediation using the g-computation formula. _The Stata Journal, 11_(4), 479–517.]

#ref-entry[Dowe, P. (2000). _Physical causation_. Cambridge University Press. https://doi.org/10.1017/CBO9780511570650]

#ref-entry[Elster, J. (1989). _Nuts and bolts for the social sciences_. Cambridge University Press. https://doi.org/10.1017/CBO9780511812255]

#ref-entry[Emsley, R., & Liu, H. (2013). PARAMED: Stata module to perform causal mediation analysis using parametric regression models. _Statistical Software Components S457581_, Boston College Department of Economics.]

#ref-entry[Gerring, J. (2010). Causal mechanisms: Yes, but…. _Comparative Political Studies, 43_(11), 1499–1526. https://doi.org/10.1177/0010414010376911]

#ref-entry[Glynn, A. N., & Kashin, K. (2017). Front-door difference-in-differences estimators. _American Journal of Political Science, 61_(4), 989–1002. https://doi.org/10.1111/ajps.12311]

#ref-entry[Glynn, A. N., & Kashin, K. (2018). Front-door versus back-door adjustment with unmeasured confounding: Bias formulas for front-door and hybrid adjustments with application to a job training program. _Journal of the American Statistical Association, 113_(523), 1040–1049. https://doi.org/10.1080/01621459.2017.1398657]

#ref-entry[Goldthorpe, J. H. (2001). Causation, statistics, and sociology. _European Sociological Review, 17_(1), 1–20. https://www.jstor.org/stable/522622]

#ref-entry[Hedström, P. (2008). Studying mechanisms to strengthen causal inferences in quantitative research. In J. M. Box-Steffensmeier, H. E. Brady, & D. Collier (Eds.), _The Oxford handbook of political methodology_ (pp. 319–335). https://doi.org/10.1093/oxfordhb/9780199286546.003.0013]

#ref-entry[Hedström, P., & Ylikoski, P. (2010). Causal mechanisms in the social sciences. _Annual Review of Sociology, 36_(1), 49–67. https://doi.org/10.1146/annurev.soc.012809.102632]

#ref-entry[Hedström, P., Swedberg, R., & Hernes, G. (Eds.). (1998). _Social mechanisms: An analytical approach to social theory_. Cambridge University Press. https://doi.org/10.1017/CBO9780511663901]

#ref-entry[Hicks, J., & Nekesa, C. (2014). _Worms: Identifying impacts on education and health in the presence of treatment externalities. Codebooks_. Harvard Dataverse. https://dataverse.harvard.edu/dataset.xhtml?persistentId=doi:10.7910/DVN/28038]

#ref-entry[Hicks, R., & Tingley, D. (2011). _mediation: Stata package for causal mediation analysis_.]

#ref-entry[Humphreys, M. (2015). _What has been learned from the deworming replications: A nonpartisan view_. http://www.columbia.edu/~mh2245/w/worms.html]

#ref-entry[Imbens, G. W. (2020). Potential outcome and directed acyclic graph approaches to causality: Relevance for empirical practice in economics. _Journal of Economic Literature, 58_(4), 1129–1179. https://doi.org/10.1257/jel.20191597]

#ref-entry[Imai, K., Keele, L., Tingley, D., & Yamamoto, T. (2011). Unpacking the black box of causality: Learning about causal mechanisms from experimental and observational studies. _American Political Science Review, 105_(4), 765–789.]

#ref-entry[Judd, C., & Kenny, D. (1981). Process analysis: Estimating mediation in treatment evaluations. _Evaluation Review, 5_(5), 602–619.]

#ref-entry[Kiser, E., & Hechter, M. (1991). The role of general theory in comparative-historical sociology. _American Journal of Sociology, 97_(1), 1–30. https://doi.org/10.1086/229738]

#ref-entry[Knight, C., & Winship, C. (2013). The causal implications of mechanistic thinking: Identification using directed acyclic graphs (DAGs). In L. Morgan (Ed.), _Handbook of causal analysis for social research_ (pp. 275–299). Springer. https://doi.org/10.1007/978-94-007-6094-3_14]

#ref-entry[Lewis, H. E. (1972). Medical aspects of polar exploration: Sixtieth anniversary of Scott’s last expedition: State of knowledge about scurvy in 1911. _Proceedings of the Royal Society of Medicine, 65_(1), 39–42. https://doi.org/10.1177/003591577206500116]

#ref-entry[Mahoney, J. (2012). The logic of process tracing tests in the social sciences. _Sociological Methods & Research, 41_(4), 570–597. https://doi.org/10.1177/0049124112437709]

#ref-entry[Mayntz, R. (2004). Mechanisms in the analysis of social macro-phenomena. _Philosophy of the Social Sciences, 34_(2), 237–259. https://doi.org/10.1177/0048393103262552]

#ref-entry[Miguel, E., & Kremer, M. (2004). Worms: Identifying impacts on education and health in the presence of treatment externalities. _Econometrica, 72_(1), 159–217. https://doi.org/10.1111/j.1468-0262.2004.00481.x]

#ref-entry[Miguel, E., & Kremer, M. (2014). _Worms: Identifying impacts on education and health in the presence of treatment externalities. Guide to replication of Miguel and Kremer (2004)_. Harvard Dataverse. https://dataverse.harvard.edu/dataset.xhtml?persistentId=doi:10.7910/DVN/28038]

#ref-entry[Miguel, E., Kremer, M., Hicks, J., & Nekesa, C. (2014). _Worms: Identifying impacts on education and health in the presence of treatment externalities. Data user’s guide_. Harvard Dataverse. https://dataverse.harvard.edu/dataset.xhtml?persistentId=doi:10.7910/DVN/28038]

#ref-entry[Morgan, S. L., & Winship, C. (2015). _Counterfactuals and causal inference_. Cambridge University Press. https://doi.org/10.1017/CBO9781107587991]

#ref-entry[Ozier, O. (2021). Replication redux: The reproducibility crisis and the case of deworming. _The World Bank Research Observer, 36_(1), 101–130. https://doi.org/10.1093/wbro/lkaa005]

#ref-entry[Pearl, J. (2009). _Causality_. Cambridge University Press. https://doi.org/10.1017/CBO9780511803161]

#ref-entry[Pearl, J. (2022). Direct and indirect effects. In H. Geffner, R. Dechter, & J. Y. Halpern (Eds.), _Probabilistic and causal inference: The works of Judea Pearl_ (pp. 373–392).]

#ref-entry[Pearl, J., & Mackenzie, D. (2018). _The book of why: The new science of cause and effect_. Basic Books.]

#ref-entry[Rohlfing, I., & Zuber, C. I. (2021). Check your truth conditions! Clarifying the relationship between theories of causation and social science methods for causal inference. _Sociological Methods & Research, 50_(4), 1623–1659. https://doi.org/10.1177/0049124119826156]

#ref-entry[Rubin, D. B. (2004). Direct and indirect causal effects via potential outcomes. _Scandinavian Journal of Statistics, 31_(2), 161–170. https://doi.org/10.1111/j.1467-9469.2004.02-123.x]

#ref-entry[Rubin, D. B. (2005). Causal inference using potential outcomes: Design, modeling, decisions. _Journal of the American Statistical Association, 100_(469), 322–331. https://doi.org/10.1111/j.1467-9469.2004.02-123.x]

#ref-entry[Runhardt, R. W. (2015). Evidence for causal mechanisms in social science: Recommendations from Woodward’s manipulability theory of causation. _Philosophy of Science, 82_(5), 1296–1307. https://doi.org/10.1086/683679]

#ref-entry[Shpitser, I. (2013). Counterfactual graphical models for longitudinal mediation analysis with unobserved confounding. _Cognitive Science, 37_(6), 1011–1035. https://doi.org/10.1111/cogs.12058]

#ref-entry[Sobel, M. E. (1987). Direct and indirect effects in linear structural equation models. _Sociological Methods and Research, 16_, 155–176. https://doi.org/10.1177/0049124187016001006]

#ref-entry[Taylor-Robinson, D. C., Maayan, N., Soares-Weiser, K., Donegan, D., & Garner, P. (2015). Deworming drugs for soil-transmitted intestinal worms in children: Effects on nutritional indicators, haemoglobin, and school performance (review). _Cochrane Database of Systematic Reviews, 7_. https://doi.org/10.1002/14651858.CD000371.pub6]

#ref-entry[Tingley, D., Yamamoto, T., Hirose, K., Keele, L., & Imai, K. (2014). _Mediation: R package for causal mediation analysis_.]

#ref-entry[VanderWeele, T. J. (2014). A unification of mediation and interaction: A four-way decomposition. _Epidemiology, 25_(5), 749–761. https://doi.org/10.1097/EDE.0000000000000121]

#ref-entry[VanderWeele, T. (2015). _Explanation in causal inference: Methods for mediation and interaction_. Oxford University Press.]

#ref-entry[Valeri, L., & VanderWeele, T. J. (2013). Mediation analysis allowing for exposure–mediator interactions and causal interpretation: Theoretical assumptions and implementation with SAS and SPSS macros. _Psychological Methods, 18_(2), 137.]

#ref-entry[Waldner, D. (2007). Transforming inferences into explanations: Lessons from the study of mass extinctions. In R. N. Lebow & M. I. Lichbach (Eds.), _Theory and evidence in comparative politics and international relations_ (pp. 145–175). Palgrave Macmillan. https://doi.org/10.1057/9780230607507_6]

#ref-entry[Waldner, D. (2012). Process tracing and causal mechanisms. In H. Kincaid (Ed.), _The Oxford handbook of philosophy of social science_ (pp. 65–84). Oxford University Press.]

#ref-entry[Weller, N., & Barnes, J. (2014). _Finding pathways: Mixed-method research for studying causal mechanisms_. Cambridge University Press. https://doi.org/10.1017/CBO9781139644501]

#ref-entry[Wilcox, A. J. (2006). Invited commentary. The perils of birth weight—A lesson from directed acyclic graphs. _American Journal of Epidemiology, 164_(11), 1121–1123. https://doi.org/10.1093/aje/kwj276]

#ref-entry[Woodward, J. (2003). _Making things happen: A theory of causal explanation_. Oxford University Press.]

#ref-entry[Yerushalmy, J. (1971). The relationship of parents’ cigarette smoking to outcome of pregnancy—Implications as to the problem of inferring causation from observed associations. _American Journal of Epidemiology, 93_(6), 443–456. https://doi.org/10.1093/oxfordjournals.aje.a121278]
