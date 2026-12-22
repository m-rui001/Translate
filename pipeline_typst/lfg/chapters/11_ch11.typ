#import "../template.typ": *

// ---------------- 本章局部辅助函数 ----------------
#let sb(body) = text(size: 0.72em, baseline: -0.25em, body)
#let fn(body) = box(footnote(body))

// 逐词对照（带可选标签 a./b. 与整句译文）
#let gl(lab, morphs, glosses, trans, gap: 0.62em, size: 9.1pt, gsize: 8.2pt) = {
  let n = morphs.len()
  let haslab = lab != none
  let cols = if haslab { (1.5em,) + range(n).map(_ => auto) } else { range(n).map(_ => auto) }
  let row1 = if haslab { (lab,) } else { () }
  let showg = glosses.any(g => g != "")
  let row2 = if haslab and showg { ([],) } else { () }
  block(above: 0.22em, below: 0.5em, width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.7em, spacing: 0.3em)
    #grid(columns: cols, column-gutter: gap, row-gutter: 0.22em, align: left + horizon,
      ..row1,
      ..morphs.map(m => text(size: size)[#m]),
      ..(if showg { row2 + glosses.map(g => text(size: gsize, fill: luma(75))[#g]) } else { () }),
    )
    #block(above: 0.55em, below: 0.08em)[#text(size: size)[#trans]]
  ]
}

// 词汇条目（词形 + 范畴 + 等式）
#let lex(word, cat, eqs, src: none) = block(above: 0.12em, below: 0.36em, width: 100%, breakable: false)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.82em, spacing: 0.3em)
  #grid(columns: if cat == none { (auto, 1fr) } else { (auto, auto, 1fr) }, column-gutter: 1.1em,
    align: left + top,
    text(style: "italic")[#word],
    ..(if cat != none { (text[#cat],) } else { () }),
    grid(columns: (auto,), row-gutter: 0.55em, align: left,
      ..eqs.map(e => text(size: 8.9pt)[#e]))
  )
  #if src != none {
    block(above: 0.45em)[#text(size: 8.6pt, fill: luma(45))[#src]]
  }
]

// 例句来源说明行
#let src(body) = block(above: 0.1em, below: 0.05em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.68em)
  #text(size: 9.2pt)[#body]
]

// ============================================================
#chap(11, [否定])
#byline[奥利弗·邦德（Oliver Bond）]
#affil[萨里大学（University of Surrey）]

#abstract[
否定是少数在所有语言中都能观察到的语法特征之一。人们通常把它看作谓词的一种属性，但它可以在与动词相关的多种结构位置上体现（通常是 V、I 或 Î，或作为动词附加语，记作 NEG），也可以出现在其他词类上（例如 D/N、C、P 和 CONJ），有时还跨越 c-结构中的两个或多个节点来表达（如 Butt et al. 1999, Alsharif & Sadler 2009, Laczkó 2014, Bond 2016, Alruwaili & Sadler 2018）。在最直接的情形中，f-结构里只有一种否定表征，用一个二元特征表示该值的有无。然而，表面相似的否定词之间的分布差异，以及单一小句中包含多个否定形式的结构的证据，都表明可能需要不止一个特征来解释否定语境中观察到的句法与语义效应。例如，当否定在 c-结构中对一个次成分进行辖域（所谓成分否定或 cneg），而该次成分又是一个同样被否定的限定句法结构的一部分（称作事件性否定或 eneg）时，同一个 f-结构内似乎就需要两种否定表征（Przepiórkowski & Patejuk 2015）。否定一致项（NCI）、否定极性项（NPI）以及由否定允准的格形式之分布也表明，多个特征在解释反真实性语境中某些形式出现的限制方面同样必须发挥重要作用（Sells 2000, Camilleri & Sadler 2017）。
]

#block(width: 100%, above: 0em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #set text(size: 8.4pt, fill: luma(85))
  Oliver Bond. 2023. Negation. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 483–522. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185956.
]

#sec[引言]

若没有一种方式来表征否定以及它在语言结构中引发的一系列语法效应，任何语言理论模型都不能算完整。从表面上看，这是必要的，因为否定是少数毫无争议地具有普遍性的语法范畴之一。然而，正如我们将看到的，这并不意味着否定在不同语言之间特别一致：否定的跨语言表现形式多种多样，而与否定出现相关的结构后果也纷繁复杂、各不相同。#fn[例如，否定常被视为区分不同词汇范畴（如 Stassen 1997）或不同结构（如 Brown & Sells 2016）的重要诊断工具，其中否定语境下的差异行为被用来支持语言学论证。与此同时，我们直觉上认为的否定本身也常受到诊断的检验，这些诊断试图区分否定与肯定，或区分该现象的不同子类型（如 Jespersen 1917；Klima 1964；Jackendoff 1969；de Haan 1997；Zanuttini 2001；Giannakidou 2006；Przepiórkowski & Patejuk 2015）。]

就本章而言，我把否定视为一个语义算子 ¬ 的形式体现，它与其论元 A 组合形成复合语义表达式 ¬A。在命题逻辑中，否定与命题论元 P 组合形成 ¬P。否定的出现表明命题 P 为真的条件在参照时间未得到满足。

考虑 (1) 中给出的命题 P：

#ex(1)[
  $ P$：伊娃（Eva）是一位经验丰富的宇航员。
]

如果伊娃被认为是一位缺乏经验的宇航员，或者她根本不是宇航员，那么 (1) 中命题 P 的真值条件就没有得到满足。在这种情况下，我们可以说 P 为假，并用否定来表达这一点。#fn[本章只讨论矛盾否定（contradictory negation）。近期讨论见 Horn (2020)。] 否定的一个重要逻辑属性是：如果 P 为假，则 ¬P 必为真。类似地，如果 ¬P 为真，则 P 必为假。¬P 也可以转述为“P 并非如此”（it is not the case that P），如 (2) 对 (1) 所示。能否作出这种转述，已被提议作为 Jackendoff（1969）所谓句子否定（sentential negation）的一个粗略语义检验。

#ex(2)[
  $ not P$：并非伊娃是一位经验丰富的宇航员。
]

Jackendoff 的句子否定概念与否定的宽辖域解读相关联。当整个命题——包括主语——都处于否定辖域之内时，否定具有最大宽域。#fn[严格从语义上说，否定的辖域描述的是其操作域。当其他语义操作在否定生效之前发生时，可以说否定的辖域是宽的而非窄的。具有命题辖域的否定通常也称为外部否定，因为否定操作位于命题之外。] 实际上，在自然语言中，主语通常是既定的语篇指称，位于否定辖域之外（Keenan 1976；Givón 1979）。因此，语法书和一般否定讨论中通常报告的否定结构都是谓词否定（predicate negation）的例子，其中否定是对主语与谓词之间关系的评价。#fn[参较 Jespersen（1917）的系句否定（nexal negation）、Klima（1964）的句子否定以及 Payne（1985）的标准否定。] 句子否定与谓词否定的共同之处在于，主要谓词处于否定辖域之内，而否定算子辖域高于其他谓词层级的算子（见 Payne 1985；Acquaviva 1997, De Clercq 2020）。

谓词被否定的小句例子见 (3)–(5)，分别来自波兰语、现代标准阿拉伯语和埃莱梅语（Eleme，尼日尔—刚果语系，奥戈诺伊德语支；尼日利亚）。在 (3) 的波兰语例子中，否定由否定小品词 nie 标记（见第 2.1 节）。在 (4) 的现代标准阿拉伯语中，否定由否定助动词 laysuu 表达（见第 2.3 节）。在 (5) 的埃莱梅语例子中，否定通过形态手段标示，肯定动词形式与否定所用的形式相当不同（见第 2.2 节）。

#ex(3)[
  #src[波兰语（Przepiórkowski & Patejuk 2015: 324；作者自采数据）]
  #gl([a.], ("Janek", "lubi", "Marię."), ("Janek.nom", "likes", "Maria.acc"), "‘扬内克喜欢玛丽亚。’")
  #gl([b.], ("Janek", "nie", "lubi", "Marii."), ("Janek.nom", "neg", "likes", "Maria.gen"), "‘扬内克不喜欢玛丽亚。’")
]

#ex(4)[
  #src[现代标准阿拉伯语（Alsharif & Sadler 2009: 23；作者自采数据）]
  #gl([a.], ("al-awlad-u", "ya-ktub-uu-n"), ("the-boys-nom", "3m-study.ipfv-3mp-ind"), "男孩子们在写／正在写。")
  #gl([b.], ("al-awlad-u", "lays-uu", "ya-ktub-uu-n"), ("the-boys-nom", "neg-3mp", "3m-write.ipfv-3mp-ind"), "男孩子们不写／没有在写。")
]

#ex(5)[
  #src[埃莱梅语（Bond 2016: 283；作者自采数据）]
  #gl([a.], ("òsáro", "è-dé-a", "òfĩ́"), ("Osaro", "3[sg]-eat-hab", "mango"), "‘奥萨罗（通常）吃芒果。’")
  #gl([b.], ("òsáro", "è-dé∼dè", "òfĩ́"), ("Osaro", "3[sg]-neg∼eat[hab]", "mango"), "‘奥萨罗（通常）不吃芒果。’")
]

除否定主句主要谓词的手段外，语言还常有行为属性不同的否定词，它们不对限定谓词辖域，因此可以说具有较低（低层级）的否定辖域（De Clercq 2020）。这类否定词在描写中通常被归为成分否定（constituent negation）的例子。术语“成分否定”源自 Klima（1964）的工作，他拟定了一系列如今著名的测试，用以将其与对谓词辖域的否定区分开来（讨论见 Payne 1985, de Haan 1997 和 De Clercq 2020）。英语中的成分否定例子见 (6)。这里处于否定辖域内的是一个修饰名词的无动词次谓述，而不是主要谓词。这类否定词据称具有窄辖域。

#ex(6)[
  #src[多拉找到了一份工作 \[距离不远\]。]
  （参较：多拉找到了一份距离不远的工作。）
]

常可发现，用于否定谓词的否定词也可用于窄辖域否定（De Clercq 2020）。以下来自 Laczkó（2014: 306–307）的匈牙利语数据例示了谓词否定 (7a) 以及对宾语所指的窄辖域否定 (7b)。小型大写字母表示焦点成分。在 (7a) 中，否定对谓词辖域，换言之，谓词与其主语之间关系的真值条件未得到满足。在 (7b) 中，窄辖域否定表明相关的是宾语所指与断言其余部分之间的关系。

#ex(7)[
  #src[匈牙利语（Laczkó 2014: 306–307）]
  #gl([a.], ("Péter", "nem", "hívta", "fel", "a", "barátjá-t."), ("Peter.nom", "not", "called", "up", "the", "friend.his-acc"), "‘彼得没有给他的朋友打电话。’")
  #gl([b.], ("Péter", "nem", "a", "barátjá-t", "hívta", "fel."), ("Peter.nom", "not", "the", "friend.his-acc", "called", "up"), "‘彼得打电话的对象不是他的朋友。’")
]

在 (8) 中，这两种策略在同一小句内结合，提供了证据说明形式模型需要能够同时区分这些否定类型（讨论见第 3 节）。

#ex(8)[
  #src[匈牙利语（Laczkó 2014: 306–307）]
  #gl(none, ("Péter", "nem", "a", "barátjá-t", "nem", "hívta", "fel."), ("Peter.nom", "not", "the", "friend.his-acc", "not", "called", "up"), "‘彼得打电话的对象不是他的朋友，他没打给那个人。’")
]

跨语言上，窄辖域否定与更宽辖域的谓词否定通过多种手段在形式上区分，包括句法差异、使用不同否定词或韵律交替等。

其他被描述为成分否定的例子涉及修饰名词的否定量词，如 (9)。在这类情形中，谓词的否定通过更复杂的逻辑蕴涵过程实现：

#ex(9)[
  #src[多拉没有找到［任何担忧的理由］。]
  （参较：多拉没有找到担忧的理由。）
]

非正式地说，我们可以这样理解 (9)：如果多拉没有找到担忧的理由，那么担忧的理由数等于零，因此多拉没有找到任何（即 > 0）担忧的理由。

量词与否定以许多复杂方式互动，关于这一主题的文献非常广泛（见 Krifka 1995；de Swart 2009；Penka 2010 等）。虽然否定与量化在 LFG 文献中已有一些讨论（Fry 1999；Dalrymple 2001: 291–295; 309–311），我将把这一主题搁置一旁。

虽然句法与语义常常一致，但否定的辖域实际上应被视为一种语义现象（形式语义学中否定的概述见 Penka 2016），并且必须与考察它在句法和韵律中如何体现并行地在语法的语义组件中加以分析。在实践中，作者谈论辖域时常常把它当作句法现象，因为可以观察到否定效应在句法域上的差异（见 Reinhart 1979；Szabolcsi 2012）。因此，术语“辖域”通常也用来指称观察到否定效应的句法域。不过，把否定小句的这两个属性区分开来是有益的。在像 LFG 这样的模型中，这在理论上是容易做到的，因为句法和语义是在语法中分离而并行的模块中处理的。确定二者在多大程度上相互独立，是研究句法—语义接口的主要目标之一。

从这一简要概述应当清楚，对这一主题的充分讨论不仅需要探讨用来表达否定的形式手段（以及观察到否定效应的域），还需要探讨这与话语的语义解读有何关联。

迄今为止，大多数 LFG 否定分析都通过考察否定在 c-结构和 f-结构中的作用来聚焦否定构式的句法属性，其中最著名的是 Sells（2000）对瑞典语、Alsharif & Sadler（2009）对阿拉伯语、Przepiórkowski & Patejuk（2015）对波兰语以及 Camilleri & Sadler（2017）对马耳他语的研究。尽管这一领域成果日益增多（其中一部分在 Dalrymple et al. 2019: 67–69 中作了简要概述），否定研究仍聚焦于否定的句法属性与效应。一个少见的例外是 Dalrymple & Nikolaeva（2011），他们在信息结构背景下简要讨论了否定的语义贡献，而 Bond（2016）则考察了与否定形态表达相关的问题（第 2.2 节）。

否定通过各种形式手段体现，这些手段的差异在于其影响程度：(i) 否定小句的句法成分结构；(ii) 对否定敏感的操作为之发生的域。下文我们先考察支持语法中否定句法成分之可能表征的论据（第 2 节），然后探讨 LFG 独有的语法组件，即 f-结构中的否定表征（第 3 节）。

#sec[否定作为构形成分的表征]

动词谓词的否定可以以多种不同方式体现，最常见的是通过（副词性）小品词（第 2.1 节）、动词形态变化（第 2.2 节）或使用否定助动词（第 2.3 节）。这些策略的组合也广泛存在（第 4 节）。

#subsec[否定小品词]

大量跨语言研究（Dahl 1979；Dryer 1989；Payne 1985；Miestamo 2005；Dryer 2013）表明，世界各语言表达关于（认识上未加修饰的）动态事件的命题之否定的最常见方式，即标准否定（Payne 1985；Miestamo 2005）或“陈述句中的小句否定”（Dryer 2013），是使用一个不发生屈折变化的否定小品词。在 Dryer 2013 年涵盖 1157 种语言的样本中，至少在 44%（n=502）的语言中可以观察到这一点。其样本中还有更多语言把小品词作为由多个构形成分组成的更复杂策略的一部分（n=119），另有一些语言则在究竟是小品词还是无屈折否定助动词方面被归为不明确（n=73）。#fn[这里报告的世界语言结构地图集（World Atlas of Language Structures）数字取自 Dryer（2013）；最早版本中的数字因一处编程错误而偏低。] 鉴于其同构性质，Bond（2013）把通过小品词表达否定视为典型否定（canonical negation）的一种属性。

在关于否定的类型学研究中，术语“小品词”（particle）被用作一个通用名称，指称其分布无法通过参照更大词类得到更好刻画的独立词，其中包括被描述为否定副词的否定词。否定小品词（类型学意义上的）的句法地位在理论句法文献中备受关注（见 Pollock 1989；Haegeman 1995；Zanuttini 1997；Rowlett 1998 等），包括在 LFG 中（见 Butt et al. 1999；Przepiórkowski & Patejuk 2015）。部分原因在于，英语中的否定小品词（以及相关语言中的类似形式）通常被描述为副词。虽然它们常常具有所处语言中副词的一些属性，但也往往具有特殊的句法特征，使其区别于普通副词。这些特征——例如对其句法位置的限制，或不能被修饰——使它们不同于常规的短语中心语（如 Butt et al. 1999: 141–142）。关键的是，这些属性即使在关系密切的语言之间也不相同，这表明在大规模类型学研究中采用“小品词”这一范畴，提供了一个便利的机会，可以对任一给定否定构形成分的句法属性保持模糊而非明确。例如，Repp（2009）采取最简主义路径，论证说尽管德语 nicht 和英语 not 在各自的描写传统中都被描述为副词，二者的句法行为却不同：前者被提出是附接于动词短语（VP）的简单副词性成分，而后者则是投射 NegP 的功能中心语。Butt et al.（1999: 141–142）得出结论，nicht 和 not 都属于一个特殊范畴 neg，这使它们区别于其他副词，而分布的差异则在 c-结构规则中编码。

在许多 Chomsky 式英语否定处理中，not 是 NegP（一个独立的否定投射）的标示语（见 Pollock 1989；Repp 2009 等）。即便 NegP 路径的有效性在某些分析中看似恰当，对所有否定实例都设定这样一个功能中心语，可能与词汇主义句法路径不一致。否定通常通过形态交替来表达，这暗示对于通过非续接形态表达该范畴的语言来说，这种工具在解释否定方面远不那么有用（第 2.2 节）。

这便引出了第一个问题：应当如何在大多数 LFG 工作用来表示 c-结构的 X 阶理论中表征否定小品词。鉴于否定几乎可以关联到任何词类，而在 LFG 中功能投射并非出于移位目的所需，那么在一个声明式句法理论中，NegP 是否真有理由存在？

处理这一问题有几种可能：第一，需要一个具有常规短语中心语（如 AdvP）属性的成分结构节点；第二，需要一个特殊的功能中心语（即 NegP）；第三，否定小品词占据一个非投射短语（依 Toivonen 2003 的意义）。

第一篇专门在 LFG 框架内处理否定的重要论文是 Sells（2000），他提出了对瑞典语否定的分析。文中他考虑是否需要 NegP 来解释否定副词 inte 的分布。他回顾了支持把瑞典语否定副词 inte 置于 VP 之内或之外的证据，得出结论：否定副词 inte 和否定量词都不能出现在 VP 之内。Sells 观察到，否定的无标记位置是在 VP 左侧，不过 IP 和 CP 中更高的位置也是可能的。他得出结论，inte 在 c-结构中占据一个特殊的 neg 节点，但反对需要 NegP 来解释其句法属性的观点。

与瑞典语 inte 一样，英语 not 通常也被描述为副词，但二者分布不同。由于在表达句子否定时 not 必须紧跟在有屈折的助动词之后，如 (10)，Dalrymple（2001: 61）假定它附接于 I 中的有屈折动词，如 (11) 所示。Bresnan（2001a）也提出了类似结构。

#ex(10)[
  大卫没有在打哈欠。
]

#ex(11)[
  #block(breakable: false, width: 100%)[
  #src[英语非投射否定小品词 not（据 Dalrymple 2001: 61）]
  #ctreebox(above: 0.35em, below: 0.35em, ctree(spread: 1.0, (
    [IP],
    ([NP], ([N], [David])),
    ([I′],
      ([I],
        ([I], [is]),
        ([Neg], [not])
      ),
      ([VP], ([V], [yawning]))
    )
  )))
  ]
]

虽然简短，Dalrymple（2001: 61）的分析捕捉到一个观察：有些否定小品词是非投射范畴，它们不是短语的中心语，而是附接于中心语。Toivonen（2003）提出，非投射范畴具有不同于常规短语的突出特征：

#glist(
  [它们是独立词，但不投射短语。],
  [它们必须附接于 X0（即在词汇层面）。],
  [它们不能带补足语或修饰语。]
)

在 (11) 中，Neg 不是 NegP，而是附接于 I 的非投射词。

Alsharif & Sadler（2009）和 Alsharif（2014）在考察现代标准阿拉伯语（MSA）中的否定时，也提出了类似的否定小品词分析。MSA 有三个与未完成体谓词连用的否定小品词 laa、lam 和 lan。这些小品词按与其组合的语法范畴而不同。它们各自都与一个作为主要谓词的动词性成分共现：laa 与陈述式未完成体连用，lam 与祈使式（jussive）未完成体连用，表达过去否定，lan 与虚拟式未完成体连用，表达将来否定（Alsharif & Sadler 2009: 8）。无论组合潜能如何，它们的默认句法分布相同——紧邻助动词之前——如 (12) 所示。#fn[我已调整这些例子中的标注，以纠正原例中的切分问题。]

#ex(12)[
  #src[现代标准阿拉伯语（Benmamoun 2000: 95，转引自 Alsharif & Sadler 2009: 7–8）]
  #gl([a.], ("t-tullaab-u", "laa", "ya-drus-uu-n"), ("the-students-nom", "neg", "3m-study.ipfv-3mpl-ind"), "‘学生们不学习／没有在学习。’")
  #gl([b.], ("t-tullaab-u", "lan", "ya-dhab-u"), ("the-students-nom", "neg.fut", "3m-go.ipfv-mpl.sbjv"), "‘学生们将不去。’")
  #gl([c.], ("t-tullaab-u", "lam", "ya-dhab-uu"), ("the-students-nom", "neg.pst", "3m-go.ipfv-mpl.juss"), "‘学生们没有去。’")
]

鉴于小品词与后续助动词之间有强邻接限制，Alsharif & Sadler（2009）提出它们为附接于 I 的非投射范畴。(13)（不含时间状语）的 c-结构表征见 (14)。在句法上，小品词 laa 占据一个 Î 节点，该节点依据其在结构上所依赖的 I 来定义。

#ex(13)[
  #src[现代标准阿拉伯语（Alsharif & Sadler 2009: 7）]
  #gl(none, ("Zayd-un", "laa", "y-aktub-u", "al-yawm-a", "al-risalat-a"), ("Zayd-nom", "neg", "3m-write.ipfv-3ms.ind", "the-day-acc", "the-letter-acc"), "扎伊德今天没有写那封信。")
]

#ex(14)[
  #block(breakable: false, width: 100%)[
  #src[现代标准阿拉伯语非投射否定小品词 laa（Alsharif & Sadler 2009: 14）]
  #ctreebox(above: 0.35em, below: 0.35em, ctree(spread: 1.0, (
    [IP],
    ([NP], ([N], [Zaydun])),
    ([I′],
      ([I],
        ([Î], [laa]),
        ([I], [y-aktub-u])
      ),
      ([S], ([VP], ([NP], [al-risalat-a])))
    )
  )))
  ]
]

laa 的词汇条目见 (15)。

#ex(15)[
  #lex("laa", [Î], ("(↑ TENSE PAST) ≠ +", "(↑ POL) = NEG"), src: "（Alsharif & Sadler 2009: 16）")
]

它规定其 f-结构具有极性值 NEG，但也规定它不能具有时态值 PAST。这类等式可以用来解释同一语言中不同否定形式的分布，如 (16) 和 (17) 中对 lam 和 lan 的词汇条目所示。

#ex(16)[
  #lex("lam", [Î], ("(↑ TENSE PAST) = +", "(↑ POL) = NEG", [(↑ MOOD) =#sb[c] JUSS]), src: "（Alsharif & Sadler 2009: 16）")
]

#ex(17)[
  #lex("lan", [Î], ("(↑ TENSE FUT) = +", "(↑ POL) = NEG", [(↑ MOOD) =#sb[c] SBJV]), src: "（Alsharif & Sadler 2009: 16）")
]

LFG 中可以为不同否定词拟定不同词汇条目，这提供了一个额外机会来解释它们在行为分布及可兼容特征方面的差异。

#subsec[否定动词形态]

在世界上至少 36% 的语言中，否定由动词形态表示（Dryer 2013）。#fn[这是一个保守数字，由 Dryer 的 1157 种语言样本中两个类别的数量相加得出：否定词缀（n = 395）与否定词和词缀之间的变异（n = 21）。] 否定词缀的前缀化略多于后缀化（Dryer 2013），这反映了跨语言上否定词倾向于位于动词之前的普遍偏好（Dryer 1989）。

在像 LFG 这样的词汇主义句法路径中，从概念上说让否定通过形态表达是直接了当的，但对于形态本身应如何建模却少有共识。主要问题在于，词缀常被呈现为具有与其宿主不同的词汇条目。这暗示所采用的是增量式形态模型，即随着语素加到词干上，形态句法信息被逐步添加（关于第 3.3 节讨论的波兰语 nie 的词汇条目，见 Camilleri & Sadler 2017: 158）。然而，有强有力的论据支持在解释形态时采用实现式（realizational）路径，即一个词与某些形态句法属性的关联允准形态操作。在这种路径下，为否定语素设立独立词汇条目很成问题。

第一篇对通过形态手段表达的否定进行详细 LFG 分析的是 Bond（2016），他考察了尼日利亚河流州所说的埃莱梅语（Eleme，尼日尔—刚果语系，克罗斯河语支，奥戈诺伊德语组）中通过声调和重叠表达否定的情况。与非洲许多其他语言一样，埃莱梅语有大量表达否定的手段，其中许多涉及否定形态。从跨语言视角看，埃莱梅语的否定很独特：除了词缀化之外，动词谓词的否定还通过其他形态手段表示，尤其是声调交替和词干重叠。两种基本交替——完成体与习惯体之间——见 (18) 和 (19)。

完成体的否定用一组形状为 rV́- 的前缀实现。元音的音质取决于若干因素：(i) 主语的人称和数；(ii) 与动词词干首段的元音和谐（Bond 2016: 280）。#fn[首辅音的实现还存在说话人内部变异，在齿龈鼻音和齿龈近音之间变化。] 该否定前缀在否定完成体动词形式上是强制出现的。#fn[完成体在埃莱梅语中是默认范畴，不在动词词干上由音段形态显性实现。] 它是 (18b) 中唯一明确的否定标示。然而在某些语篇语境中，前缀化还伴随动词词干首音拍的预重叠——(18b) 中以括号标出。这导致单音拍词干发生完全重叠，双音拍词干发生部分重叠（例子见 Bond 2016: 281）。

#ex(18)[
  #src[埃莱梅语（Bond 2016: 281）]
  #gl([a.], ("ǹ-sí",), ("1sg-go",), "‘我去了。’")
  #gl([b.], ("rĩ́-(si)∼sí",), ("neg.1sg-(neg)∼go",), "‘我没有去。’")
]

埃莱梅语的习惯体谓词以词汇动词词干上的习惯体后缀 -a 为特征，如 (19a)。否定习惯体通过强制预重叠动词词干的首音拍构成，如 (19b)。习惯体后缀 -a 在否定习惯体中不出现，从而在 Miestamo（2005）的意义上形成不对称否定模式。否定习惯体没有否定前缀。在 (19b) 中，否定通过词干重叠和声调表达。

#ex(19)[
  #src[埃莱梅语（Bond 2016: 278）]
  #gl([a.], ("ǹ-sí-a",), ("1sg-go-hab",), "‘我（通常）去。’")
  #gl([b.], ("ǹ-sí∼sì",), ("1sg-neg∼go",), "‘我（通常）不去。’")
]

及物构式的一些例子见 (20)。

#ex(20)[
  #src[埃莱梅语（Bond 2016: 283；作者自采数据）]
  #gl([a.], ("òsáro", "ré-de∼dé", "òfĩ́"), ("Osaro", "neg.3sg-(neg)∼eat[hab]", "mango"), "‘奥萨罗（通常）不吃（任何）芒果。’")
  #gl([b.], ("òsáro", "è-dé∼dè", "òfĩ́"), ("Osaro", "3[sg]-neg∼eat[pfv]", "mango"), "‘奥萨罗（通常）不吃芒果。’")
]

这些例子表明，没有单个词缀可以挑出来解释埃莱梅语中的否定，而是有若干不同的形态过程负责派生否定动词词干（这需要一种独特的形态理论来解释，因为 LFG 尚未有自己的成熟原生路径）。在埃莱梅语这样的语言中，为这类小句的 f-结构贡献否定的特征直接来自动词的词汇条目。这些动词形式的词汇条目见 (21) 和 (22)：

#ex(21)[
  #lex("rédedé", [V], ("(↑ PRED) = ‘EAT〈SUBJ,OBJ〉’", "(↑ POL) = NEG", "(↑ ASP) = PFV", "(↑ SUBJ PERS) = 3", "(↑ SUBJ NUM) = SG"))
]

#ex(22)[
  #lex("èdédè", [V], ("(↑ PRED) = ‘EAT〈SUBJ,OBJ〉’", "(↑ POL) = NEG", "(↑ ASP) = HAB", "(↑ SUBJ PERS) = 3", "(↑ SUBJ NUM) = SG"))
]

(20b) 的 c-结构见 (23)。

#ex(23)[
  #block(breakable: false, width: 100%)[
  #src[包含埃莱梅语否定习惯体动词 èdédè 的 c-结构]
  #ctreebox(above: 0.35em, below: 0.35em, ctree(spread: 1.05, (
    [IP],
    ([NP], ([N], [Osaro])),
    ([VP],
      ([V], [èdédè]),
      ([NP], ([N], [òfĩ́]))
    )
  )))
  ]
]

关于这类否定动词的核心主张是：无论否定是由词缀化、词干改变、重叠、声调还是其他任何形态手段表达，形态否定词都不占据与其所属成分相区别的句法节点，任何可识别为标记否定的形态实现都应被理解为动词形式的一种属性（即范式的一部分），而不是拥有自己独立的词汇条目。

HPSG 对否定形态表达的分析（如 Borsley & Krer 2012, Kim 2000, Kim 2021）同样提出形态实现由语法的词汇组件处理，因此各个形态实现不具有与其所属词相区别的句法地位。Kim（2000）提出由词缀标记的否定通过一条词汇规则实现（概述见 Kim 2021）。Bond（2016）提出的形态观更为复杂，是为了处理非续接实现以及更直接的词缀化实例而选择的。不过基本底层假设相同：形态受自主的、非句法原则支配（Bresnan & Mchombo 1995）。

在把形态视为句法后过程的派生句法理论中，词与句子的构造之间没有分界。例如在分布形态学（DM）中，词通过 Merge 和 Move 等句法操作形成。否定词缀——像其他表达屈折信息的词缀一样——是与词根合并的抽象语素的实现。在像 LFG 这样的词汇主义理论中，无需为形态操作辩护这样的动机。DM 中解释重叠有两种主要路径（讨论见 Frampton 2009, Haugen 2011）：重叠被提出要么是由某个（通常为空）词缀触发的对某词干的重新调整操作的结果，要么是通过插入一种特殊词缀——它插入句法节点以兑现某些形态句法特征，但获得自己独立于其词基的音系内容。关于用声调表达语法范畴的近期分析提议，可见 Rolle（2018）和 Pak（2019）。关于 DM 中否定和增补形式，见 Chung（2007）。要解释这里所见的形态复杂的否定表达，需要这些路径的组合。

#subsec[否定助动词]

否定助动词在世界语言中广泛存在。除第 2.1 节讨论的否定小品词外，MSA 还有一个用于否定未完成体的否定助动词 laysa。

Alsharif & Sadler（2009）论证 laysa 是一个完全投射的 I，带一系列补足语。与第 2.1 节讨论的小品词不同，它不受动词邻接限制，如 (24) 所示。#fn[(24b) 的标注已据原始文献更正，以显示当否定助动词位于主语之前时其数的一致是有缺陷的（Alsharif & Sadler 2009: 7）。] 如果否定助动词位于其主语之后，它与主语在性和数上一致。如果主语跟在助动词之后，数一致则是有缺陷的，使用默认单数形式。

#ex(24)[
  #src[现代标准阿拉伯语（Alsharif & Sadler 2009: 23）]
  #gl([a.], ("al-awlad-u", "lays-uu", "ya-ktub-uun"), ("the-boys-nom", "neg-3mp", "3m-write.ipfv-3mp-ind"), "男孩子们不写／没有在写。")
  #gl([b.], ("lays-a", "al-awlad-u", "ya-ktub-uun"), ("neg-3ms", "the-boys-nom", "3m-write.ipfv-3mp-ind"), "男孩子们不写／没有在写。")
]

(24) 中例子的相应 c-结构见 (25) 和 (26)。

#ex(25)[
  #block(breakable: false, width: 100%)[
  #src[S-AUX 语序中的现代标准阿拉伯语否定助动词 laysa（Alsharif & Sadler 2009: 23）]
  #ctreebox(above: 0.35em, below: 0.35em, ctree(spread: 1.0, (
    [IP],
    ([NP], ([N], [al-awlad-u])),
    ([I′],
      ([I], ([I], [lays-uu])),
      ([S], ([VP], ([V], [ya-ktub-uun])))
    )
  )))
  ]
]

#ex(26)[
  #block(breakable: false, width: 100%)[
  #src[AUX-S 语序中的现代标准阿拉伯语否定助动词 laysa（Alsharif & Sadler 2009: 23）]
  #ctreebox(above: 0.35em, below: 0.35em, ctree(spread: 1.0, (
    [IP],
    ([I′],
      ([I], [laysa]),
      ([S],
        ([NP], [al-awlad-u]),
        ([VP], ([V], [ya-ktub-uun]))
      )
    )
  )))
  ]
]

MSA 中否定小品词（见第 2.1 节讨论）与否定助动词行为之间的差异，通过它们词汇条目的差异来捕捉。laysa 的词汇条目见 (27)。

#ex(27)[
  #lex("laysa", [I], ("(↑ TENSE PAST) = −", "(↑ TENSE FUT) = −", "(↑ POL) = NEG", "(↑ SUBJ PERS) = 3", "(↑ SUBJ GEND) = MASC", [V ∈ CAT(↑) ⇒ (↑ ASP) =#sb[c] PROG]), src: "（Alsharif & Sadler 2009: 24）")
]

Dalrymple & Nikolaeva（2011: 87）提出，英语 didn’t 也占据 c-结构中的 I 节点（参较第 2.1 节中作为附接于 I 的非投射中心语的 not）。

#sec[否定的特征表征]

人们通常把否定看作谓词的一种属性，与小句中的动词性成分密切相关。在 f-结构表征中，否定通常以三种不同方式之一表示：作为特征—值对（第 3.1 节）、作为带否定值的附加语（第 3.2 节），或承认否定可以在同一 f-结构内由多个特征表示（第 3.3 节）。

#subsec[单一特征—值对]

大多数 LFG 否定分析把否定视为谓词层级特征 pol(arity) 的一个值。与 f-结构中其他属性如 \[TENSE\] 和 \[ASP\] 一样，\[POL\] 说明有不止一个可能值：或者表示为二元特征（即 = ±pol 或 ±neg），或者作为一个多值特征，如 \[AFF\] 和 \[NEG\]。前者用于 King（1995）、Niño（1997）、Butt et al.（1999）、Bresnan（2001b: 183）和 Dalrymple & Nikolaeva（2011: 87），而 Alsharif & Sadler（2009）和 Bond（2016）采用多值路径（即 POL: NEG）。Falk（2001: 12, 149）在同一本书中同时使用 NEG+ 和 POL: NEG。

在每种情形中，总能识别出一个内在否定的成分；该成分总是向 f-结构贡献说明 \[POL −\]、\[NEG +\] 或 \[POL NEG\]。它们用不同的记法系统表示完全相同的东西。在目前的词汇条目中，我使用属性 POL 和值 NEG 来解释句子否定。

在随后对各种提议的图示中，我使用原分析中提出的表征系统。

我们先从 Dalrymple & Nikolaeva（2011: 87）的英语例子 (28) 开始，其 f-结构见 (29)。

#ex(28)[
  约翰不爱罗莎。
]

#ex(29)[
  #align(center)[
    #fs(
      ("pol", "−"),
      ("pred", "‘love〈subj, obj〉’"),
      ("subj", fs(("pred", "‘John’"))),
      ("obj", fs(("pred", "‘Rosa’")))
    )
  ]
]

这里，f-结构中唯一的否定表征是特征 POL（Dalrymple & Nikolaeva 2011: 87）。“−”说明表示它不具有肯定极性。

#subsec[附加语值]

与通过二元特征（如 NEG）引入否定不同，在一些 LFG 分析中，否定被作为 adj(unct) 特征的一个适当元素引入，如 (30) 的 (31) 所示，讨论见 Przepiórkowski & Patejuk（2015: 323–324）。#fn[Przepiórkowski & Patejuk（2015）指出，在 PARGRAM 内，迄今大多数否定的 XLE 实现采用这一路径，但这并未反映在 LFG 文献中；在他们论文之前的工作中，动词否定几乎总是用特征来表示（如 Sells 2000, Alsharif & Sadler 2009）。]

#ex(30)[
  约翰不喜欢玛丽。
]

#ex(31)[
  #align(center)[
    #fs(
      ("pred", "‘like〈subj, obj〉’"),
      ("subj", fs(("pred", "‘John’"))),
      ("obj", fs(("pred", "‘Rosa’"))),
      ("adj", ${#fs(("pred", "‘not’"), ("adj-type", "neg"))}$)
    )
  ]
]

这里，adj(unct) 类型特征使否定附加语的句法属性能够与其他附加语区分开来。#fn[一位匿名审稿人指出，如果 not 作为附加语加入，该模型在解释英语否定中 do 的出现时会增加复杂性。] 采用这一路径的一个理由是，它便于表示多重否定（通过 adj 集合中的多个否定元素）。这是 Laczkó（2014）在解释匈牙利语否定时采取的路径：他把谓词否定和窄辖域否定都处理为附加语，因为它们可以共现，如 (32)（重自 (8)）所示。

#ex(32)[
  #src[匈牙利语（Laczkó 2014: 307）]
  #gl(none, ("Péter", "nem", "a", "barátjá-t", "nem", "hívta", "fel."), ("Peter.nom", "not", "the", "friend.his-acc", "not", "called", "up"), "‘彼得打电话的对象不是他的朋友，他没打给那个人。’")
]

重要的是，两个 nem 实例出现在同一小句中，尽管不在同一 f-结构内（参较英语的双小句翻译）。表示 (32) 的简化 f-结构 (33) 与 Laczkó（2014）对类似句子的分析主旨一致。#fn[Laczkó（2014）的形式化有些个人特色，其 f-结构表征偏离 LFG 文献中通常所见。虽然他实际上没有给出包含两个 nem 实例的 f-结构，但该文包含的分析远多于此处所能讨论，读者可参阅其论文以了解关于匈牙利语否定的详尽讨论。]

#ex(33)[
  #align(center)[
    #fs(
      ("pred", "‘call.up〈subj, obj〉’"),
      ("subj", fs(("pred", "‘Peter’"), ("case", "nom"))),
      ("obj", fs(
        ("pred", "‘his friend’"),
        ("case", "acc"),
        ("adj", ${#fs(("pred", "‘not’"), ("adj-type", "neg"))}$)
      )),
      ("adj", ${#fs(("pred", "‘not’"), ("adj-type", "neg"))}$)
    )
  ]
]

这一路径的一个主要问题在于如何限制附加语在小句中出现的次数。Przepiórkowski & Patejuk（2015）报告说，在后来的一次报告中，Laczkó（2015）修订了自己的分析，提出可能需要两个二元特征来解释匈牙利语否定。他提议区分 ±POL 和 ±NEG，二者各为不同的特征（而不是同一特征的不同记法）。

#subsec[多重特征—值对]

在 Laczkó（2015）对匈牙利语的观察基础上，Przepiórkowski & Patejuk（2015）提出需要两种不同类型的二元值属性来解释波兰语否定。这一区分的动因是：(i) 两组否定构式表现出不同行为，其中否定词 nie 显示不同程度的句法独立性；(ii) 同一小句内可能有两个否定实例。这促使他们提出两个不同特征：事件性否定（eneg）和成分否定（cneg）。

虽然 nie 在正字法上通常写成一个分离的词，但其体现可以大致区分为“黏附的”（bound）和“独立的”（independent）。黏附的 nie 与其宿主有强邻接要求，被描述为与所附词干构成韵律单位的前缀（Kupść & Przepiórkowski 2002；Przepiórkowski & Patejuk 2015: 324）。由前缀性 nie 表达的否定不能对并列成分辖域，表明其语义效应是有界的。它触发一系列句法效应：第一，它要求被否定成分原本为宾格的其他论元以属格出现（即所谓“否定属格”），见 (34a)；第二，它允准一个在其中可以出现否定不定代词的句法域，如 (34b) 所示。

#ex(34)[
  #src[波兰语（Przepiórkowski & Patejuk 2015: 324）]
  #gl([a.], ("Janek", "nie", "lubi", "Marii."), ("Janek.nom", "neg", "likes", "Maria.gen"), "‘扬内克不喜欢玛丽亚。’")
  #gl([b.], ("Nikt", "nie", "lubi", "nikogo."), ("nobody.nw.nom", "neg", "likes", "nobody.nw.gen"), "‘没有人喜欢任何人。’")
]

黏附的 nie 与事件性否定相关联，之所以如此称呼，是因为它用于否定事件性（即事件和状态）。eneg 相关的句法属性在 nie 实现于动词、形容词和形容词派生副词时观察到；正因如此，他们倾向于采用“事件性否定”而非“句子否定”或“谓词否定”这一术语（讨论见 Przepiórkowski & Patejuk 2015: 324–326）。否定不定代词（见第 5.2 节）也由介词 bez（‘无、没有’）允准，这促使 Przepiórkowski & Patejuk（2015: 326）提出 bez 也引入一个 eneg 特征值。

与黏附实现不同，独立的 nie 可以与其辖域的充当成分分离（Przepiórkowski & Patejuk 2015: 329），表明它不是否定的形态实现。这一结构差异反映在若干相关效应中。与黏附否定词不同，它可以对并列成分辖域，并且不允准否定格交替或否定不定代词，如 (35) 中属格宾语 Marii 或否定不定代词宾语的不合语法性所示。

#ex(35)[
  #src[波兰语（Przepiórkowski & Patejuk 2015: 326）]
  #gl(none, ("Nie", "Janek", "lubi", "Marię", "*Marii", "*nikogo"), ("neg", "Janek.nom", "likes", "Maria.acc", "Maria.gen", "nobody.nw.acc/gen"), "（但托梅克喜欢。）", gap: 0.5em, size: 8.8pt, gsize: 8.0pt)
  #gl(none, ("(lecz", "Tomek)."), ("but", "Tomek.nom"), "‘喜欢玛丽亚的不是扬内克（而是托梅克）。’")
]

关键的是，两类否定有时出现在表面相似的环境中，例如不定式小句。在 (36) 中，不定式小句处于否定辖域内而主要谓词的中心语不在，此时不允许否定属格。这是 cneg 的一个例子。在 (37) 中，被否定的不定式小句充当动词后主语，只允许属格：这是 eneg 的一个例子。否定不定代词的允准也观察到类似效应（Przepiórkowski & Patejuk 2015: 327）。

#ex(36)[
  #src[波兰语（Przepiórkowski & Patejuk 2015: 326）]
  #gl(none, ("Ma", "skakać,", "a", "nie", "pisać", "wiersze", "*wierszy."), ("has", "jump.inf", "and", "neg", "write.inf", "poems.acc", "poems.gen"), "‘他得跳，而且不要写诗。’（说的是运动员）", gap: 0.45em, size: 8.8pt, gsize: 8.0pt)
]

#ex(37)[
  #src[波兰语（Przepiórkowski & Patejuk 2015: 327）]
  #gl(none, ("Poetyckim", "marzeniem", "Karpowicza", "było:", "nie", "pisać", "wierszy", "*wiersze."), ("poetic.ins", "dream.ins", "Karpowicz.gen", "was", "neg", "write.inf", "poems.gen", "poems.acc"), "‘卡尔波维奇的诗歌梦想是不写诗。’", gap: 0.45em, size: 8.7pt, gsize: 7.9pt)
]

在这些观察基础上，Camilleri & Sadler（2017: 158）为两类否定提出以下（基本）词汇条目，以明确刻画它们的差异：

#ex(38)[
  #lex("nie: eneg", none, ("(↑ ENEG) = +",), src: "（Camilleri & Sadler 2017: 158）")
]

#ex(39)[
  #lex("nie: cneg", none, ("(↑ CNEG) = +",), src: "（Camilleri & Sadler 2017: 158）")
]

在他们的形式化中，除所引入的特征外，词汇条目完全相同。然而，由于 nie 在引入 eneg 值时是前缀，因而是动词形态的一部分，所以不应认为它具有与其所属动词形式不同的词汇条目（参较 Bond 2016 对埃莱梅语否定动词形式的分析，见第 2.2 节）。niepisać 的最小词汇条目见 (40)。

#ex(40)[
  #lex("niepisać", [V], ("(↑ PRED) = ‘write〈SUBJ, OBJ〉’", "(↑ ENEG) = +"))
]

需要这两个不同特征来解释两类否定可以出现在同一小句中的事实，如 (41) 所示（参较‘The Catholic Church not cannot...’）。Przepiórkowski & Patejuk（2015: 327）在标注中没有区分两类否定。

#ex(41)[
  #src[波兰语（Przepiórkowski & Patejuk 2015: 327）]
  #gl(none, ("Kościół", "katolicki", "nie", "nie", "potrafi,", "ale", "nie", "chce."), ("church.nom", "catholic.nom", "neg", "neg", "can", "but", "neg", "want"), "‘并非天主教会不能，而是它不愿意。’", gap: 0.45em, size: 8.7pt, gsize: 7.9pt)
]

Przepiórkowski & Patejuk（2015: 327）提出以下 f-结构来解释 (41) 的前半部分：

#ex(42)[
  #align(center)[
    #fs(
      ("eneg", "+"),
      ("cneg", "+"),
      ("pred", "‘can〈subj, xcomp〉’"),
      ("subj", fs(("pred", "‘Catholic Church’"))),
      ("xcomp", "[...]")
    )
  ]
]

其他学者也观察到一个小句内可能需要不止一个否定（如 Butt et al. 1999, Sells 2000, Laczkó 2014）。我们现在在第 4 节结合多成分否定、在第 5 节结合反真实性语境来探讨这一问题。

#sec[多成分否定]

在许多语言中，否定反映在小句内多个元素的形式属性上。例如，标准（书面）法语构成否定小句时通常要求使用动词前的 ne 和动词后的 pas。#fn[法语口语变体中并非如此，pas 通常不与 ne 连用。] 在一篇非常简短的分析中，Butt et al.（1999: 142–143）提出两个元素都应在 f-结构中表示：起始成分 ne 贡献一个 NEG 特征，pas 贡献一个相关的 NEG-FORM 特征，如 (44) 中 (43) 所示，引自 Dalrymple et al.（2019: 67）。

#ex(43)[
  #src[法语（据 Butt et al. 1999: 143 改编，转引自 Dalrymple et al. 2019: 67）]
  #gl(none, ("David", "n’", "a", "pas", "mangé", "de", "soupe."), ("David", "neg", "have", "postneg", "eaten", "of", "soup"), "‘大卫没有喝汤。’", gap: 0.55em)
]

#ex(44)[
  #align(center)[
    #fs(
      ("neg", "+"),
      ("neg-form", "pas"),
      ("pred", "‘eat〈subj, obj〉’"),
      ("subj", fs(("pred", "‘David’"))),
      ("obj", fs(("pred", "‘soup’")))
    )
  ]
]

在 Butt et al.（1999: 142–143）的分析中，在 f-结构提供 NEG + 特征的标记只有在另一否定小品词贡献的 NEG-FORM 特征存在时才能出现。

他们的提议旨在捕捉以下观点：(i) 否定一个小句需要两种不同的否定体现；(ii) 两个否定词在其特征说明方面的作用不对称；(iii) ne 的出现依赖于某个其他否定构形成分的出现。这有助于解释 ne 在像 (45) 这样的小句中的分布，其中它与副词 jamais（‘从不’）共现。#fn[然而，jamais 只在否定语境中有这种解读，在非否定语境中意为“曾经”。如果他们的分析正确，那么 jamais 在非否定时必须有另一个词汇条目，否则该提议需要以其他方式修订。] 然而，他们的分析没有处理 pas 作为小句唯一否定词的用法，而这在法语口语变体中很常见。在这种情况下，要么必须把 pas 处理为不依赖 ne 而单独贡献 NEG 特征的否定项，要么对该分析作出更认真的修订。

#ex(45)[
  #src[法语（据 Butt et al. 1999: 143 改编）]
  #gl(none, ("David", "ne", "mange", "jamais", "de", "soupe."), ("David", "neg", "eat", "postneg.never", "of", "soup"), "‘大卫从不喝汤。’")
]

在 HPSG 中工作的 Kim（2000, 2021）采取不同路径分析口语法语中 ne 和 pas 的分布，提出 ne-pas 是单个词汇条目的一部分，在此意义上与英语 not 的类型化词汇条目类似。

由多个否定构形成分表达否定在非洲尼日尔—刚果语系语言中极为常见。例如埃维语（Ewe，尼日尔—刚果语系，克瓦语支；加纳）就是如此：否定同时由位于 VP 之前的否定小品词 mé 和位于 VP 之后、跟在 VP 内宾语和状语元素之后的 o 表达，如 (46) 所示。#fn[尽管 Collins et al.（2018）采用把 mé 写成前缀的正字法惯例，但他们的描写结合 Ameka（1991: 64–69）和 Aboh（2010: 64–69）中的讨论，表明 mé 在句法中占据一个与其宿主不同的节点。Ameka（1991: 64–69）指出 mé 通常后附于动词。] neg1 和 neg2 都是强制性的。#fn[这与典型的否定一致例子不同——在那些例子中，所谓的 n-词只在句子否定存在时才被允准，并且可以作句子片段问句的回答（见第 5.2 节）。大多数片段回答强制要求 o 出现，但这是因为 o 与 NPI 一起出现，而不是与 n-词一起出现（Collins et al. 2018: 350–354）。]

#ex(46)[
  #src[埃维语（Collins et al. 2018: 333–334, 361）]
  #gl([a.], ("Kofi", "mé-ɖu", "nú", "o"), ("Kofi", "neg1-eat", "thing", "neg2"), "‘科菲没有吃东西。’")
  #gl([b.], ("nye-mé-ƒo", "nu", "kplé", "Kofí", "o"), ("1sg-neg1-hit", "mouth", "with", "Kofi", "neg2"), "‘我没有和科菲说话。’")
  #gl([c.], ("Kofí", "mé-wɔ-a", "é-ƒé", "aƒéme-dɔ́", "gbeɖé", "o"), ("Kofi", "neg1-do-hab", "3sg-poss", "home-work", "ever", "neg2"), "‘科菲从不做他的作业。’", gap: 0.45em, size: 8.7pt, gsize: 7.9pt)
]

当助动词出现时，它承载否定标记，如 (47) 中将来助动词 -á 和 (48) 中“尚未”助动词 kpɔ́ 所示。

#ex(47)[
  #src[埃维语（Collins et al. 2018: 360）]
  #gl(none, ("nye-mé-á", "yi", "China", "gbeɖé", "o"), ("1sg-neg1-fut", "go", "China", "ever", "neg2"), "‘我将永远不去中国。’")
]

#ex(48)[
  #src[埃维语（Ameka 1991: 50）#fn[标注略有调整以反映 Collins et al.（2018）的惯例，但文本行保持不变。]]
  #gl(none, ("nye-mé", "kpɔ́", "wɔ", "dɔ", "lá", "o"), ("1sg-neg", "mod", "do", "work", "def", "neg2"), "‘我还没有机会做那项工作。’", gap: 0.5em)
]

Collins et al.（2018）把 (46) 这类句子分析为具有这样的结构：neg1 和 neg2 不属于同一屈折短语。在他们的分析中，neg2 占据 TP（在典型 LFG 分析中即 IP）之外的句法位置，位于 C 的标示语位置（结构见 Collins et al. 2018: 293）。(49) 中的 c-结构反映了他们描写分析的主要方面，不过 neg1 小品词 mé 被分析为附接于 I（而非 T 的标示语），这与第 2.1 节讨论的 Alsharif & Sadler（2009）的分析类似。假定 o 带 IP 补足语，这里把 neg2 表示为 C（而非位于空 C 的标示语位置）。

#ex(49)[
  #block(breakable: false, width: 100%)[
  #src[埃维语双重否定（据 Collins et al. 2018: 293）]
  #ctreebox(above: 0.35em, below: 0.35em, ctree(spread: 1.0, (
    [CP],
    ([IP],
      ([DP], ([N], [Kofi])),
      ([I′],
        ([I],
          ([Î], [mé]),
          ([I], [ɖu])
        ),
        ([VP], ([DP], ([N], [nú])))
      )
    ),
    ([C], [o])
  )))
  ]
]

与法语一样，问题在于这两种否定体现是否应在 f-结构中用多个特征表示，还是单个特征就足够。我认为是后者：尽管小句内有多个体现，但只需一种 f-结构的否定表征，如 (50) 的 f-结构所示。#fn[参较 Dalrymple（2001: 79–81）对附着词复现的表征。] 这对应于 (50) 中的 f-结构。

#ex(50)[
  #align(center)[
    #fs(
      ("eneg", "+"),
      ("compform", "neg"),
      ("pred", "‘eat〈subj, obj〉’"),
      ("subj", fs(("pred", "‘Kofi’"))),
      ("obj", fs(("pred", "‘thing’")))
    )
  ]
]

关键在于，两个否定元素都是强制性的，但在我为埃维语提出的 (50) 分析中，两个否定小品词约束同一个属性—值对。这种分析在处理 LFG 特征时很常见——例如当一个语法功能（如 SUBJ）的特征说明由谓词及其主语名词短语共同指定时（入门见 Dalrymple 2001: 100–104）。由于两个 f-结构描写约束相同的属性—值对是可能的、甚至常见的，否定也能如此就不应特别奇怪。在其他语言中，如果 POL 特征的值必须由单个形式贡献，因此不允许重复贡献，则可以使用一个实例化符号作为 POL 属性的值。关于该符号用法的例子见第 5.2 节。

为了确保两个元素都出现在合式的否定句中，需要指定一个约束等式，对 f-描写中定义等式所得的最小解施加额外要求。这些结构的完整分析需要约束 o 的出现（因为这里它是强制性的）。若没有对埃维语否定系统的非常详细的考察，很难说究竟哪种约束最合适。不过对具有双成分否定的其他语言的分析都涉及在 f-结构中增加一个特殊特征 NEG-FORM，它必须由第二个否定构形成分贡献（见第 3.1 节）。

#sec[否定敏感项]

关于否定句法的大部分理论文献都考察所谓否定敏感项（NSI）的分布，即分布对一个小句中否定的出现敏感的词语。这里我们考虑三种敏感性。第一种我称为极性敏感格（PSC），在第 5.1 节讨论。文献中区分另外两种主要 NSI 类型：否定一致项（NCI），在第 5.2 节介绍；否定极性项（NPI），在第 5.3 节讨论。

#subsec[极性敏感格]

当论元的格标记对其小句的极性敏感时，就可观察到极性敏感格。最著名的例子是斯拉夫语中的否定属格（如 Neidle 1988, Brown 1999）。格指派的基本对比见 (51) 和 (52)，引自 Patejuk & Przepiórkowski（2014），使用波兰国家语料库中的波兰语例子。

#ex(51)[
  #src[波兰语（Patejuk & Przepiórkowski 2014: 431）]
  #gl(none, ("Poczytam", "książkę."), ("read.1sg", "book.acc"), "‘我要读一本书。’")
]

#ex(52)[
  #src[波兰语（Patejuk & Przepiórkowski 2014: 431）]
  #gl(none, ("Nie", "poczytają", "książki", "czy", "gazety."), ("neg", "read.3pl", "book.gen", "or", "newspaper.gen"), "‘他们不会读书或报纸。’")
]

Patejuk & Przepiórkowski（2014）提出，这类结构格指派概括可以用放在遵循此模式的动词词汇条目中的约束形式化。

(53) 中的 STRCASE 约束表明，遵循结构格指派规则的动词遵循不同的析取约束，分别标记为 AFFIRMATIVE 和 NEGATIVE。注意在 Patejuk & Przepiórkowski（2014）的分析中，否定被假定为由 f-结构中的属性 NEG 表示的二元特征。

#ex(53)[
  #box[STRCASE ≡ \[AFFIRMATIVE ∨ NEGATIVE\]]
]

#ex(54)[
  #box[AFFIRMATIVE ≡ \[¬(↑NEG) ∧ (↑OBJ CASE) =#sb[c] ACC\]]
]

#ex(55)[
  #box[NEGATIVE ≡ \[(↑NEG) =#sb[c] + ∧ (↑OBJ CASE) =#sb[c] GEN\]]
]

(54) 中的肯定约束确保当中心语的 f-结构中没有否定（¬(↑NEG)）时，宾语标为宾格：(↑OBJ CASE) =#sb[c] ACC。(55) 中的否定约束确保当中心语的 f-结构为否定（(↑NEG) =#sb[c] +）时，宾语标为属格：(↑OBJ CASE) =#sb[c] GEN。

Patejuk & Przepiórkowski（2014）表明，虽然这类约束可以解释结构格指派的简单情形，但在控制或提升动词与（开放）不定式论元（即 XCOMP）组合的构式中，格指派并不遵循这些约束。考虑 (56)。在这个例子中，动词 chcesz（‘想要’）带一个不定式补足语，其主语由更高动词的主语控制。

对宾语进行次范畴化的动词（即不定式动词 poczytać‘读’）不是否定的，但因为 chcesz（‘想要’）是否定的，仍然要求否定属格。(56) 中存在否定，但它相对于对宾语次范畴化的动词的不定式小句是“非局部”的。

#ex(56)[
  #src[波兰语（Patejuk & Przepiórkowski 2014: 432）]
  #gl(none, ("Nie", "chcesz", "poczytać", "Kodeksu."), ("neg", "want.2sg", "read.inf", "Code.gen"), "‘你不想读法典。’")
]

虽然否定为非局部时否定属格是可能的，但他们观察到，较低宾语应出现为宾格还是属格似乎存在一些变异，并把语义以及结构或线性距离因素列为潜在重要因素。

例如，在 (57) 中，尽管句子结构中更高处（主要动词 chce‘想要’）存在（非局部）动词否定，宾语仍标为宾格（książkę‘书’）。这说明更高小句中存在否定并不足以确保出现否定属格。

#ex(57)[
  #src[波兰语（Patejuk & Przepiórkowski 2014: 432）]
  #gl(none, ("Mama", "nie", "chce", "iść", "poczytać", "książkę."), ("mum", "neg", "want.3sg", "go.inf", "read.inf", "book.acc"), "‘妈妈不想去读一本书。’")
]

为解释这种格标记差异，他们提出可将 (53)–(55) 中的约束改写为 (58)–(60)。

#ex(58)[
  #box[STRCASE ≡ \[AFFIRMATIVE ∨ NEGATIVE\]]
]

#ex(59)[
  #box[AFFIRMATIVE ≡ \[¬(↑NEG) ∧ (↑OBJ CASE) =#sb[c] ACC\]]
]

#ex(60)[
  #box[NEGATIVE ≡ \[((XCOMP\* ↑) NEG) =#sb[c] + ∧ (↑OBJ CASE) =#sb[c] GEN\]]
]

(59) 中的约束表明，只要没有局部否定，就必须用宾格；而 (60) 表明，只要动词链中某处（局部或非局部）存在句子否定，就可以用属格。具体而言，这是通过使用由内向外路径 ((XCOMP\* ↑) NEG) =#sb[c] + 实现的，它使得可以深入到任意数量的连续更高谓词（这些谓词对不定式补足语即 XCOMP 进行次范畴化），并检查其中是否有谓词被否定。

#subsec[否定一致项]

在许多语言中，否定可以通过否定不定代词表达，如英语 nothing 和波兰语 nikt（‘没有人’）。Haspelmath（1997）论证涉及否定不定代词的构式主要有三个子类型。第一，在一些语言中，否定不定代词总是与动词否定共现，例如波兰语的 ni- 系列，如 (61)。

#ex(61)[
  #src[波兰语（Haspelmath 1997: 194）]
  #gl([a.], ("Nikt", "nie", "przyszedł."), ("nobody", "neg", "come.pst.3sg"), "‘没有人来。’")
  #gl([b.], ("Nie", "widziałam", "nikogo."), ("neg", "saw", "nobody"), "‘我没有看见任何人。’")
]

第二类否定不定代词通常不与动词否定共现，例如标准英式英语的 no- 系列：Nobody came 和 I saw nobody。如果它们确实共现，说话人会拒斥，或解读为“双重否定”读法，参较 Nobody didn’t come（= Everybody came）。#fn[其他一些英语变体中 no- 系列的否定不定代词并不这样表现，因此属于其他类型之一。]

他的第三类否定不定代词有时与动词否定共现，有时不共现，例如西班牙语的 n- 系列，(62) 为例。#fn[用来例示这些类型的语言都来自欧洲语言，这一事实表明不定代词在这一领域的普遍性。不定代词在多大程度上可能受地域或发生学因素限制，在很大程度上仍不清楚。]

#ex(62)[
  #src[西班牙语（Haspelmath 1997: 201）]
  #gl([a.], ("Nadie", "vino."), ("nobody", "came"), "‘没有人来。’")
  #gl([b.], ("No", "vi", "a", "nadie."), ("neg", "I.saw", "acc", "nobody"), "‘我没有看见任何人。’")
]

否定代词在否定小句中所起的作用取决于它独立于另一否定策略出现的能力。像波兰语中那样不伴随否定表达就不出现的否定代词是否定一致项（NCI），有时称为 n-词。按定义，NCI 从不出现在否定语境之外，当它们与其他否定表达组合时，只贡献一个语义否定（Labov 1972）。NCI 必须与句子否定组合，如 (34b) 和 (61) 中的波兰语 nikt‘没有人’。NCI 是考察否定在哪些结构域中产生结构效应的重要工具。Camilleri & Sadler（2017: 150）采用以下基于 Giannakidou（2006: 328）的定义：

#ex(63)[
  #block(width: 92%, above: 0.1em, below: 0.2em)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    n-词或 NCI 被理解为一个表达式 α，它可用于包含句子否定或另一个 α-表达式的结构中，产生相当于一个逻辑否定的解读，并且能够提供否定片段回答。
  ]
]

由于波兰语中的 NCI 总是与另一个否定词共现，nikt（‘nobody.nom’）和 nikogo（‘nobody.acc/gen’）等 n-词的词汇条目必须包含一个约束等式，确保其 f-结构指定了事件性否定（Przepiórkowski & Patejuk 2015: 331）：

#ex(64)[
  #lex("nikt", [N], ("(↑ CASE) = NOM", [((XCOMP\* GF+ ↑) ENEG) =#sb[c] +]))
]

#ex(65)[
  #lex("nikogo", [N], ("(↑ CASE) ∈ {ACC, GEN}", [((XCOMP\* GF+ ↑) ENEG) =#sb[c] +]))
]

关于 NCI 跨语言分布差异如何在 LFG 中建模，还有很多可说的，但这里把它留作进一步研究的课题。

#subsec[否定极性项]

否定极性项（NPI）是一组元素，它们本身并非否定性，但在包括否定语境在内的一组受限语境中被允准。英语例子包括不定量词 any 和副词 yet，如 (66) 所示。

#ex(66)[
  #gl([a.], ("Isaac wouldn’t give her any", "*Isaac would give her any."), ("", ""), "艾萨克不会给她任何东西。／*艾萨克会给她任何东西。", size: 9.0pt)
  #gl([b.], ("Eva hasn’t finished yet", "*Eva has finished yet."), ("", ""), "伊娃还没有完成。／*伊娃已经完成了。", size: 9.0pt)
]

由于 NPI 也出现在一系列其他句法语境中，如比较句、情态和条件语境以及极性疑问句，如 (67)，它们本身并非否定性，因此这个术语（Haspelmath 1997 将其归给 Baker 1970）有些误导。

#ex(67)[
  #gl([a.], ("Would Isaac give her any?",), ("",), "艾萨克会给她任何东西吗？", size: 9.1pt)
  #gl([b.], ("Has Eva finished yet?",), ("",), "伊娃已经完成了吗？", size: 9.1pt)
]

然而，假定所有被描述为 NPI 的项都至少在否定语境中得到允准，它们可以进一步分为两个主要类型，且可能在同一语言中共存：

#glist(
  [弱否定极性项：表现出在多种非否定语境中使用的 NPI。这些有时称为受影响极性项（api）（Giannakidou 1998）。],
  [强否定极性项：只在反真实性语境（Giannakidou 1998）中被允准的 NPI，即句子否定和“without”小句（参较事件性否定）。]
)

对于弱极性项，如 (66) 和 (67) 中的那些，否定是允准的充分但不必要条件。对于强否定极性项，语境必须是反真实性的（见 Zwarts 1995 和 Giannakidou 1998）。

考虑 Giannakidou（2002）在 (68) 中的技术性定义，她把真实性（veridicality）处理为命题算子：

#ex(68)[
  #block(width: 92%, above: 0.1em, below: 0.2em)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    一个命题算子 F 是真实的，当且仅当 Fp 蕴涵 p：Fp → p；否则 F 是非真实的。此外，非真实算子 F 是反真实的，当且仅当 Fp 蕴涵非 p：Fp → ¬p。
  ]
]

真实语境是对一个话语的真值作出语义或语法断言的语境。真实性的出现蕴涵底层命题的真值条件得到满足，而非真实表达式不蕴涵底层命题的真值条件得到满足。尽管 (69a) 无论有无助动词都是真实的，(69b–69c) 都是非真实的。

#ex(69)[
  #gl([a.], ("I (do) like her.",), ("",), "我确实喜欢她。", size: 9.1pt)
  #gl([b.], ("I might like her.",), ("",), "我可能喜欢她。", size: 9.1pt)
  #gl([c.], ("I don’t like her.",), ("",), "我不喜欢她。", size: 9.1pt)
]

非真实算子是反真实的，当且仅当底层命题的真值条件不满足，如 (69c)。强 NPI 对这类环境敏感。

这些行为差异提出了重要问题：如何最好地解释 NSI 的分布，以及在语法的哪些结构中——本质上是，在多大程度上能够且应当通过 c-结构和 f-结构表征来解释 NCI 和 NPI 的分布。Sells（2000）针对瑞典语、Camilleri & Sadler（2017）针对马耳他语处理过这类问题。

Camilleri & Sadler（2017）考察马耳他语句子否定与否定敏感项（NSI）集合之间的关系。他们表明马耳他语 n-系列否定不定代词在其出现的环境方面表现出混合行为（Camilleri & Sadler 2017: 154–156）。大多数项可以出现在一系列非真实语境中，不限于反真实性语境，表现出与归为弱 NPI 一致的属性。然而两个 NSI 分布更受限：限定词 ebda 严格限于反真实性语境（因而是强 NPI），而 ħadd 大多限制在反真实性语境之外，表现出不那么绝对的行为。

在马耳他语限定动词谓词中，否定由小品词 ma 与带后缀 -x 屈折的动词形式一起表达，如 (70) 和 (71) 所示。#fn[我已调整这些例子中的标注，使 -x 标注为 NVM 而非 NEG，以反映 Camilleri & Sadler（2017）最终提出的分析。]

#ex(70)[
  #src[马耳他语（Camilleri & Sadler 2017: 147）]
  #gl(none, ("Ma", "qraj-t-x", "il-ktieb."), ("neg", "read.pfv-1sg-nvm", "def-book"), "‘我没有读那本书。’")
]

#ex(71)[
  #src[马耳他语（Camilleri & Sadler 2017: 147）]
  #gl(none, ("Ma", "n-iekol-x", "ħafna."), ("neg", "1-eat.ipfv.sg-nvm", "a.lot"), "‘我吃得不多。’")
]

未完成体也可以用另一种通常与非动词谓词和非限定形式相关联的策略来否定。在 (72) 中，m(a)- 加在与主格代词形式相同的形式上，该形式与 (70) 和 (71) 中的动词一样也带后缀 -x。这个代词形式可以以默认的第三人称单数阳性形式出现，也可以随主语特征而变化，如此处所示。

#ex(72)[
  #src[马耳他语（Camilleri & Sadler 2017: 148）]
  #gl(none, ("Mhux ∼ minix", "n-iekol", "ħafna."), ("neg.3sgm.nvm ∼ neg.1sg.nvm", "1-eat.ipfv.sg", "a.lot"), "‘我吃得不多。’")
]

尽管 (70) 和 (71) 这类否定陈述小句的构成涉及小品词 ma 和后缀 -x 两者，但仅带 -x 屈折的动词形式不能允准 n-系列项或任何 NSI 可以出现的域。相反，这类项与 -x 呈互补分布。因此 Camilleri & Sadler（2017: 150）提出 ma 表达事件性否定（eneg），它引入对另一个元素的句法要求，他们称之为非真实性标记（nvm）。在 (70) 和 (71) 这样的例子中，动词上 -x 的出现满足这一要求；而在 (73) 这样的例子中，则由 NCI（如 xejn‘什么都没有’）的出现来满足。

#ex(73)[
  #src[马耳他语（Camilleri & Sadler 2017: 159）]
  #gl(none, ("Ma", "qraj-t", "xejn."), ("neg", "read.pfv-1sg", "nothing"), "‘我什么都没读。’")
]

(74) 这样的例子表明，满足这一要求的 NCI 不必是局部的，可以深深嵌入。

#ex(74)[
  #src[马耳他语（Camilleri & Sadler 2017: 153）]
  #gl(none, ("Ma", "smaj-t", "li", "qal-u", "li", "qal-t-i-l-hom", "li", "gèand-hom", "j-i-xtr-u", "xejn."), ("neg", "hear.pfv-1sg", "comp", "say.pfv.3-pl", "comp", "say.pfv.3sgf-epent.vwl-dat-3pl", "comp", "have-3pl.gen", "3-frm.vwl-buy.ipfv-pl", "nothing"), "‘我没听到他们说，她告诉他们他们得买点东西。’", gap: 0.34em, size: 8.4pt, gsize: 7.6pt)
]

如果包含否定不定代词的嵌入小句本身带有 ma 标记，则这种情形被禁止。Camilleri & Sadler（2017）提出以下词汇条目来解释这一点：

#ex(75)[
  #lex("xejn", [N], ("(↑ NVM) = +",), src: "（Camilleri & Sadler 2017: 159）")
]

#ex(76)[
  #lex("-x", none, ("(↑ NVM) = +", [¬(↑{XCOMP|COMP|ADJ}\* GF+ NVM) = +], "¬(→ENEG)"), src: "（Camilleri & Sadler 2017: 160）")
]

#ex(77)[
  #lex("ma", [eneg], ([(↑ ENEG) = +#sb("_")], [{ (↑{XCOMP|COMP|ADJ}\* ¬(→ENEG) GF+ NVM) | (↑NVM) } =#sb[c] +]), src: "（Camilleri & Sadler 2017: 160）")
]

#ex(78)[
  #box[GF ≡ { SUBJ | OBJ | OBJ#sb[θ] | OBL | POSS | ADJ ¬(→TENSE) } ∈]
]

(75) 中 xejn 的条目确保其 f-结构具有 NVM 值 +。(76) 中 -x 的条目——它实际上应被理解为所属动词形式词汇条目的一部分——做类似的事：确保其 f-结构把 NVM 特征实例化为值 +。但 (76) 的第二行进一步规定，该形式与任何带 NVM+ 的 XCOMP、COMP、ADJ 或语法功能（如 xejn）不相容，但本身标记句子否定的嵌入小句除外。

(77) 中 ma 的条目贡献值为 + 的 ENEG 特征。+ 后的下划线把该特征标记为“实例化的”。这意味着它必须被唯一贡献，即在 f-结构中只表达一次。它还提出必须存在一个 NVM 元素的要求，但这可以是局部的或非局部的。GF 的路径定义见 (78)。

Camilleri & Sadler（2017）的观察——一些乍看像否定词的形似元素（如 -x）实际上可能更适合描述为非真实性标记——是一个重要进展，不仅对于描写语言学，而且对于如何约束否定构式中不同元素的共现也是如此。

#sec[结语]

否定存在于每种语言中，却可以以大量方式和形式体现，几乎可以出现在 c-结构的每个位置。虽然 Chomsky 式句法模型通常采用否定词居于独立功能投射 NegP 中心语的路径，但在 LFG 中，否定词占据最能解释其分布的结构位置。这允许用确定和建模成分性的现有手段，捕捉否定词形在分布和范畴上的跨语言变异。实际上，在许多语言中否定词表现出非投射中心语的属性，这说明采用单一功能短语类型无法捕捉跨语言遇到的变异。

虽然已经提出多种路径来建模否定的特征属性，但近期用 LFG 建模否定的研究表明，需要两个不同的 f-结构特征来解释否定形式的分布以及它们所允准的句法和语义域。这两个特征称为 ENEG（事件性否定）和 CNEG（成分否定）。ENEG 的出现通常与比 CNEG 更广的句法和语义效应相关联。语用分布也不同，其中 CNEG 显著用于存在被否定命题的情形。

虽然它们通常独立出现，但否定的形式分析要求两个否定特征都可用，使二者可以同时存在于 f-结构中。否定一致项（NCI）、否定极性项（NPI）以及否定所允准的格形式的分布也表明，多个特征在解释反真实性语境中某些形式出现的限制方面同样必须发挥重要作用。

作为词汇主义语法模型，否定构形成分分布的许多方面由其词汇条目来解释。当某一否定词的出现对另一否定词或某种其他非真实性标记的出现施加规定时，这一点最为明显。

#sec[致谢]

感谢 Mary Dalrymple 和三位匿名审稿人对本章早期版本提出的非常有帮助的意见，并感谢 Dávid Győrfi 就匈牙利语和波兰语进行的讨论。

#sec[缩略语]

除莱比锡标注规则（Leipzig Glossing Conventions）中的缩略语外，本章还使用以下缩略语。

#block(width: 100%, above: 0.4em, below: 0.6em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em)
  #set text(size: 8.8pt)
  #grid(columns: (auto, 1fr, auto, 1fr), column-gutter: (0.55em, 1.6em, 0.55em), row-gutter: 0.42em, align: left + top,
    [aff], [肯定],
    [api], [受影响极性项],
    [cneg], [成分否定],
    [eneg], [事件性否定],
    [epent.vwl], [插入元音],
    [frm.vwl], [形式元音],
    [hab], [习惯体],
    [juss], [祈使式],
    [mod], [情态词],
    [MSA], [现代标准阿拉伯语],
    [NCI], [否定一致项],
    [neg1], [多成分否定表达中的第一个否定构形成分],
    [neg2], [多成分否定表达中的第二个否定构形成分],
    [NegP], [否定短语],
    [NPI], [否定极性项],
    [NSI], [否定敏感项],
    [nvm], [非真实性标记],
    [nw], [n-词],
    [pol], [极性],
    [postneg], [动词后否定词],
  )
]

#refhead()

#refitem[Aboh, Enoch O. 2010. C-type negation markers on the right edge. In Enoch O. Aboh & James Essegbey (eds.), Topics in Kwa syntax, 109–139. Amsterdam: Springer.]

#refitem[Acquaviva, Paolo. 1997. The logical form of negation: A study of operator-variable structures in syntax. New York/London: Garland.]

#refitem[Alruwaili, Shatha & Louisa Sadler. 2018. Negative coordination in (Turaif) Arabic. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’18 conference, 25–45. Stanford: CSLI Publications.]

#refitem[Alsharif, Ahmad. 2014. Negation in Arabic. Colchester, UK: University of Essex. (Doctoral dissertation).]

#refitem[Alsharif, Ahmad & Louisa Sadler. 2009. Negation in Modern Standard Arabic: An LFG approach. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’09 conference, 5–25. Stanford: CSLI Publications.]

#refitem[Ameka, Felix. 1991. Ewe: Its grammatical constructions and illocutionary devices. Canberra: Australian National University. (Doctoral dissertation).]

#refitem[Baker, C. Lee. 1970. Double negatives. Linguistic Inquiry 1. 169–186.]

#refitem[Benmamoun, Elabbas. 2000. The feature structure of functional categories: A comparative study of Arabic dialects. Oxford: Oxford University Press.]

#refitem[Bond, Oliver. 2013. A base for canonical negation. In Dunstan Brown, Marina Chumakina & Greville G. Corbett (eds.), Canonical morphology and syntax. Oxford: Oxford University Press.]

#refitem[Bond, Oliver. 2016. Negation through reduplication and tone: Implications for the lexical functional grammar/paradigm function morphology interface. Journal of Linguistics 52. 277–310.]

#refitem[Borsley, Robert D. & Mohamed Krer. 2012. An HPSG approach to negation in Libyan Arabic. Essex Research Reports in Linguistics 61(2). 1–24.]

#refitem[Bresnan, Joan. 2001a. Explaining morphosyntactic competition. In Mark Baltin & Chris Collins (eds.), Handbook of contemporary syntactic theory, 11–44. Oxford: Blackwell.]

#refitem[Bresnan, Joan. 2001b. Lexical-Functional Syntax. Oxford: Blackwell.]

#refitem[Bresnan, Joan & Sam A. Mchombo. 1995. The lexical integrity principle: Evidence from Bantu. Natural Language & Linguistic Theory 13(2). 181–254. DOI: 10.1007/bf00992782.]

#refitem[Brown, Dunstan & Peter Sells. 2016. Archi as a basis for comparing different frameworks. In Oliver Bond, Greville G. Corbett, Marina Chumakina & Dunstan Brown (eds.), Archi: Complexities of agreement in cross-theoretical perspective, 233–260. Oxford: Oxford University Press. DOI: 10.1093/acprof:oso/9780198747291.003.0008.]

#refitem[Brown, Sue. 1999. The syntax of negation in Russian: A Minimalist approach. Stanford: CSLI Publications.]

#refitem[Butt, Miriam, Tracy Holloway King, María-Eugenia Niño & Frédérique Segond. 1999. A grammar writer’s cookbook. Stanford: CSLI Publications.]

#refitem[Camilleri, Maris & Louisa Sadler. 2017. Negative sensitive indefinites in Maltese. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’17 conference, 146–166. Stanford: CSLI Publications.]

#refitem[Chung, Inkie. 2007. Suppletive negation in Korean and Distributed Morphology. Lingua 117(1). 95–148. DOI: 10.1016/j.lingua.2005.10.002.]

#refitem[Collins, Chris, Paul M. Postal & Elvis Yevudey. 2018. Negative polarity items in Ewe. Journal of Linguistics 54. 331–365.]

#refitem[Dahl, Östen. 1979. Typology of sentence negation. Linguistics 17. 79–106. DOI: 10.1515/ling.1979.17.1-2.79.]

#refitem[Dalrymple, Mary. 2001. Lexical Functional Grammar (Syntax and Semantics 34). New York: Academic Press. DOI: 10.1163/9781849500104.]

#refitem[Dalrymple, Mary, John J. Lowe & Louise Mycock. 2019. The Oxford reference guide to Lexical Functional Grammar. Oxford: Oxford University Press. DOI: 10.1093/oso/9780198733300.001.0001.]

#refitem[Dalrymple, Mary & Irina Nikolaeva. 2011. Objects and information structure (Cambridge Studies in Linguistics). Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511993473.]

#refitem[De Clercq, Karen. 2020. Types of negation. In Viviane Déprez & Teresa Espinal (eds.), The Oxford handbook of negation, 58–74. Oxford: Oxford University Press. DOI: 10.1093/oxfordhb/9780198830528.013.2.]

#refitem[de Haan, Ferdinand. 1997. The interaction of negation and modality: A typological study. New York/London: Garland.]

#refitem[de Swart, Henriette. 2009. Expression and interpretation of negation: An OT typology. Dordrecht: Springer.]

#refitem[Dryer, Matthew S. 1989. Universals of negative position. In Michael Hammond, Edith A. Moravcsik & Jessica Wirth (eds.), Studies in syntactic typology, 93–124. Amsterdam: John Benjamins.]

#refitem[Dryer, Matthew S. 2013. Negative morphemes. In Matthew S. Dryer & Martin Haspelmath (eds.), The World Atlas of Language Structures Online. Chapter 112. Leipzig: Max Planck Institute for Evolutionary Anthropology. DOI: 10.5281/zenodo.7385533.]

#refitem[Falk, Yehuda N. 2001. Lexical-Functional Grammar: An introduction to parallel constraint-based syntax. Stanford: CSLI Publications.]

#refitem[Frampton, John. 2009. Distributed reduplication. Cambridge, MA: The MIT Press. DOI: 10.7551/mitpress/9780262013260.001.0001.]

#refitem[Fry, John. 1999. Proof nets and negative polarity licensing. In Mary Dalrymple (ed.), Semantics and syntax in Lexical Functional Grammar: The resource logic approach (Language, Speech, and Communication), 91–116. Cambridge, MA: The MIT Press.]

#refitem[Giannakidou, Anastasia. 1998. Polarity sensitivity as (non)veridical dependency. Amsterdam: John Benjamins. DOI: 10.1075/la.23.]

#refitem[Giannakidou, Anastasia. 2002. Licensing and sensitivity in polarity items: From downward entailment to (non)veridicality. In Mary Andronis, Erin Debenport, Anne Pycha & Keiko Yoshimura (eds.), Papers from the 38th regional meeting of the Chicago Linguistic Society: Parasession on polarity and negation, 29–54.]

#refitem[Giannakidou, Anastasia. 2006. N-words and negative concord. In Martin Everaert & Henk van Riemsdijk (eds.), The Wiley Blackwell companion to syntax, vol. 3, 327–391. Malden, MA: Blackwell.]

#refitem[Givón, Talmy. 1979. On understanding grammar. New York: Academic Press. DOI: 10.1075/z.213.]

#refitem[Haegeman, Liliane. 1995. The syntax of negation. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511519727.]

#refitem[Haspelmath, Martin. 1997. Indefinite pronouns. Oxford: Oxford University Press. DOI: 10.1093/oso/9780198235606.001.0001.]

#refitem[Haugen, Jason D. 2011. Reduplication in Distributed Morphology. In Jessamyn Schertz, Alan Hogue, Dane Bell, Dan Brenner & Samantha Wray (eds.), Proceedings of the Arizona Linguistics Circle 4. Coyote Papers Working Papers in Linguistics, vol. 18. Tucson, AZ: University of Arizona Linguistics Circle. http://hdl.handle.net/10150/143067.]

#refitem[Horn, Laurence R. 2020. Negation and opposition: Contradiction and contrariety in logic and language. In Viviane Déprez & Teresa Espinal (eds.), The Oxford handbook of negation, 7–25. Oxford: Oxford University Press. DOI: 10.1093/oxfordhb/9780198830528.013.1.]

#refitem[Jackendoff, Ray. 1969. An interpretive theory of negation. Foundations of Language 5(2). 218–241.]

#refitem[Jespersen, Otto. 1917. Negation in English and other languages. København: A. F. Høst & Søn.]

#refitem[Keenan, Edward L. 1976. Towards a universal definition of subject. In Charles N. Li (ed.), Subject and topic, 303–333. New York: Academic Press.]

#refitem[Kim, Jong-Bok. 2000. The grammar of negation: A constraint-based approach (Dissertations in Linguistics). Stanford: CSLI Publications.]

#refitem[Kim, Jong-Bok. 2021. Negation. In Stefan Müller, Anne Abeillé, Robert D. Borsley & Jean-Pierre Koenig (eds.), Head-Driven Phrase Structure Grammar: The handbook (Empirically Oriented Theoretical Morphology and Syntax), 811–845. Berlin: Language Science Press. DOI: 10.5281/zenodo.5599852.]

#refitem[King, Tracy Holloway. 1995. Configuring topic and focus in Russian. Stanford: CSLI Publications.]

#refitem[Klima, Edward S. 1964. Negation in English. In Jerry A. Fodor & Jerrold J. Katz (eds.), The structure of language: Readings in the philosophy of language, 246–323. Englewood Cliffs, NJ: Prentice Hall.]

#refitem[Krifka, Manfred. 1995. The semantics and pragmatics of polarity items. Linguistic Analysis 25. 209–258.]

#refitem[Kupść, Anna & Adam Przepiórkowski. 2002. Morphological aspects of verbal negation in Polish. In Peter Kosta & Jens Frasek (eds.), Current approaches to formal Slavic linguistics: Proceedings of the Second European Conference on Formal Description of Slavic Languages, Potsdam, 1997, 337–346. Frankfut am Main: Peter Lang.]

#refitem[Labov, William. 1972. Negative attraction and negative concord in English grammar. Language 48. 773–818. DOI: 10.2307/411989.]

#refitem[Laczkó, Tibor. 2014. Essentials of an LFG analysis of Hungarian finite sentences. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’14 conference, 325–345. Stanford: CSLI Publications.]

#refitem[Laczkó, Tibor. 2015. On negative particles and negative polarity in Hungarian. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’15 conference, 166–186. Stanford: CSLI Publications.]

#refitem[Miestamo, Matti. 2005. Standard negation: The negation of declarative verbal main clauses in a typological perspective. Berlin: Mouton de Gruyter. DOI: 10.1515/9783110197631.]

#refitem[Neidle, Carol. 1988. The role of case in Russian syntax. Dordrecht: Kluwer Academic Publishers. DOI: 10.1007/978-94-009-2703-2.]

#refitem[Niño, María-Eugenia. 1997. The multiple expression of inflectional information and grammatical architecture. In Francis Corblin, Danièle Godard & Jean-Marie Marandin (eds.), Empirical issues in syntax and semantics 1, 127–147. Bern: Peter Lang.]

#refitem[Pak, Majorie. 2019. Logoori grammatical tone: A Distributed Morphology analysis. In Florida linguistics papers (Proceedings of the Florida Linguistics Yearly Meeting (FLYM) 5 6), 51–62.]

#refitem[Patejuk, Agnieszka & Adam Przepiórkowski. 2014. Structural case assignment to objects in Polish. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’14 conference, 429–447. Stanford: CSLI Publications.]

#refitem[Payne, John R. 1985. Negation. In Timothy Shopen (ed.), Language typology and syntactic description, vol. I: Clause, 197–242. Cambridge, UK: Cambridge University Press.]

#refitem[Penka, Doris. 2010. Negative indefinites. Oxford: Oxford University Press. DOI: 10.1093/acprof:oso/9780199567263.001.0001.]

#refitem[Penka, Doris. 2016. Negation and polarity. In Nick Riemer (ed.), The Routledge handbook of semantics, 303–319. London: Routledge.]

#refitem[Pollock, Jean-Yves. 1989. Verb movement, Universal Grammar, and the structure of IP. Linguistic Inquiry 20. 365–424.]

#refitem[Przepiórkowski, Adam & Agnieszka Patejuk. 2015. Two representations of negation in LFG: Evidence from Polish. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’15 conference, 322–336. Stanford: CSLI Publications.]

#refitem[Reinhart, Tanya. 1979. Syntactic domains for semantic rules. In Franz Günthner & Siegfried J. Schmidt (eds.), Formal semantics and pragmatics for natural languages, 107–130. Dordrecht: Reidel.]

#refitem[Repp, Sophie. 2009. Negation in gapping. Oxford: Oxford University Press. DOI: 10.1093/acprof:oso/9780199543601.001.0001.]

#refitem[Rolle, Nicholas. 2018. Grammatical tone: Typology and theory. Berkeley: University of California, Berkeley. (Doctoral dissertation). DOI: 10.5070/bf211040767.]

#refitem[Rowlett, Paul. 1998. Sentential negation in French. Oxford: Oxford University Press.]

#refitem[Sells, Peter. 2000. Negation in Swedish: Where it’s not at. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’00 conference, 1–19. Stanford: CSLI Publications.]

#refitem[Stassen, Leon. 1997. Intransitive predication. Oxford: Clarendon Press.]

#refitem[Szabolcsi, Anna. 2012. Scope and binding. In Claudia Maienborn, Klaus von Heusinger & Paul Portner (eds.), Semantics: An international handbook of natural language meaning (Handbücher zur Sprach- und Kommunikationswissenschaft / Handbooks of Linguistics and Communication Science (HSK), 33/2 2), 1605–1641. Berlin: De Gruyter Mouton.]

#refitem[Toivonen, Ida. 2003. The phrase structure of non-projecting words: A case study of Swedish particles (Studies in Natural Language and Linguistic Theory 58). Dordrecht: Kluwer Academic Publishers.]

#refitem[Zanuttini, Raffaella. 1997. Negation and clausal structure. Oxford: Oxford University Press.]

#refitem[Zanuttini, Raffaella. 2001. Sentential negation. In Mark R. Baltin & Chris Collins (eds.), The handbook of contemporary syntactic theory, 511–535. Malden, MA: Blackwell.]

#refitem[Zwarts, Frans. 1995. Nonveridical contexts. Linguistic Analysis 25(3–4). 286–312.]
