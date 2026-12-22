#import "../template.typ": *

// 与 template.typ 中的 refitem 版式一致（兼容当前 Typst 对长度参数的要求）
#let refitem(body) = block(width: 100%, above: 0pt, below: 0.42em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.3em, justify: false, leading: 0.72em)
  #set text(size: 8.9pt)
  #body
]

// 链接配置图的小型辅助（用网格呈现事件角色与论元的对应）
#let linkcfg(labels, event, left, right, left-case, right-case) = align(center)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
  #grid(columns: (1fr, 1fr, 1fr, 1fr), column-gutter: 0.5em, align: center,
    ..labels.map(l => text(size: 8.6pt, l)),
    grid.cell(colspan: 4)[#text(size: 9.0pt, event)],
    grid.cell(colspan: 4)[#h(0.3em)],
    text(size: 8.4pt)[#left],
    grid.cell(colspan: 2, align: center)[#text(size: 8.5pt, fill: luma(30))[↓　　↓]],
    text(size: 8.4pt)[#right],
    text(size: 8.6pt, fill: rgb("#1a6fa8"))[#left-case],
    grid.cell(colspan: 2)[],
    text(size: 8.6pt, fill: rgb("#1a6fa8"))[#right-case],
  )
]

#chap(6, [格])
#byline[米里亚姆·巴特（Miriam Butt）]
#affil[康斯坦茨大学（University of Konstanz）]

#abstract[
本章综述 LFG 内部关于格的研究，从 Bresnan (1982) 中一些最早的研究开始。随后介绍映射理论与格标记的互动、格的最优化理论路径，以及建构性格（Constructive Case）所阐述的思想。最后展望较新的分析。这些近期分析虽立足于当代 LFG 并适用于更广泛的现象，但它们呼应了最早一批格研究的基本洞见：本质上采取词汇语义的格观，但超越词库，运用 LFG 的投射架构来刻画格标记跨语言呈现的词汇、结构与语义/语用因素之间的复杂互动，包括核心格标记。本章例句主要取自澳大利亚、斯堪的纳维亚和南亚语言。
]

#block(width: 100%, above: 0em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #set text(size: 8.4pt, fill: luma(85))
  Miriam Butt. 2023. Case. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 219–266. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185944.
]

#sec[引言]

在 LFG 中并不存在单一的格理论，因此本章将考察多种不同的路径。这些路径在形式上各有不同，关注的现象也各异，但它们统一于同一种关于应如何分析格的底层认识。格标记被视为与语法关系的识别密切相关（下文简称语法功能或 gf），同时也与词汇语义信息的实现密切相关，例如体验者或致使者/受使者语义、工具、目标、处所等。像任何形态或句法信息一样，格被认为有助于对小句的整体形态句法及语义分析作出贡献。也就是说，格标记被认为提供了关于 gf 地位（例如 subj 对 obj 对 obj#box[$theta$] 或 obl#box[$theta$]）以及谓词论元词汇语义的重要信息。这种作用甚至可以达到“建构性格”的程度：格标记负责在句法中“创造”或引入某个特定的 gf（第 4 节）。例如，作格可能附带这样的信息：小句中必须存在一个 subj，从而为 f-结构分析贡献一个 subj 特征。

本章首先在第 2 节考察 LFG 中最早的格处理方式，它们形成了影响后来工作的基本洞见。格标记被建模为句法信息与词汇语义信息的结合，并在从语义论元到 gf 的映射中发挥作用。这将在第 3 节讨论，而第 6 节则阐明格在小句语义层面的效应，即就终结性或部分性以及情态而言。格似乎还具有语用影响，因为它可以表达信息结构意义，并受信息结构关切的支配。

随着最优化理论（Prince & Smolensky 1993）的兴起，Aissen 以及 Woolford 有影响力的工作试图通过最优化理论（OT）路径来解释差合格标记（DCM）以及其他格的分布（Aissen 1999, 2003, Woolford 2001）。LFG 很早就对 OT 的可能性产生了兴趣（Bresnan 2000），如第 5 节所讨论，这包括尝试将 OT 用于格的分析。

本章部分材料已在 Butt (2006) 和 Butt (2008) 中呈现，特别是对建构性格的描述以及语义论元与 gf 之间的映射。不过，本章更深入地考察早期 LFG 中的格以及受 OT 启发的路径中的格。它还根据关于映射/联结的新提议更新了讨论，并在第 7 节勾勒一个总体综合路径的草图，将格标记的各个方面联系起来。第 8 节作总结。

#sec[早期 LFG]

一些最早的 LFG 工作包括专门讨论格的论文。本节讨论 Neidle (1982)、Andrews (1982) 和 Mohanan (1982) 分别针对俄语、冰岛语和马拉雅拉姆语等不同语言所作的贡献。

#subsec[俄语]

Neidle (1982) 考察了俄语补足语和次级谓语中的格一致模式。本质上，Neidle 对格的总体处理与当时的标准假设差别不大：她把格分为两大类：1）结构上可预测的格；2）词汇上要求的格及例外。这种二分仍然构成标准 GB/最简方案路径中关于格的大多数假设和理论化基础，例如 Butt (2006)、Bobaljik & Wurmbrand (2008) 的综述，目前则被表述为依存格与固有格的对立，例如 Baker & Bobaljik (2017)。

Neidle 路径的一个特殊之处是采用 Jakobson 的格特征分解方法（Jakobson 1936）。Neidle 还简要涉及俄语中属格宾语的问题，这类宾语在否定语境中、更一般地在宾语为非量化时由结构引入。在后一种情况下，属格可能是差合格标记（DCM）模式的一部分：非量化宾语用属格，量化宾语用宾格，例如在 'demand' 这类动词中（Neidle 1982: 400）。属格有时也由动词固有的词汇语义要求（例如 'wish'）。

Neidle 并未把量化性语义完全整合进她的分析，而是选择了结构与固有格之间的简单区分。结构格通过 c-结构规则上的 f-结构标注来指派。例如，宾语 obj 和间接宾语（早期 LFG 中称为 obj2）上的标注可能如 (1) 所示，其中受 Jakobson 启发的特征分解 $(-, -, +)$ 对应宾格，而 $(+, -, +)$ 与格对应。

#ex(1)[
  #grid(columns: (auto, auto, auto, auto), column-gutter: 1.0em, align: (left + horizon, center + horizon, left + horizon, left + horizon),
    [VP], [$arrow.r$],
    [#grid(columns: (auto,), row-gutter: 0.25em,
      [V],
      [#box[$(arrow.t = arrow.b)$]],
    )],
    [#grid(columns: (auto, auto), column-gutter: 1.2em, row-gutter: 0.25em,
      [NP], [NP],
      [$(arrow.t "obj") = arrow.b$], [$(arrow.t "obj2") = arrow.b$],
      [$(arrow.b "case") = (-, -, +)$], [$(arrow.b "case") = (+, -, +)$],
    )]
  )
]

结构格指派与从名词、代词、形容词等形态格标记中获得的 gf 信息相匹配。也就是说，如果像 (1) 这样的短语结构规则要求一个宾格宾语，那么充当该 NP 的名词或代词就需要具有宾格形态。给定这种结构格处理方式，动词的词汇条目一般不含关于格的信息：如 (2) 所示，动词指定所期望的 gf 的类型和数量（依照基本 LFG 理论），但不含额外的格信息。#footnote[（2）中的词汇条目在如何表示动词词干方面已根据原文作了改编。% 表示一个可由某值填充的变量（Crouch et al. 2011）。例如在（2）的词汇条目中，这个变量可能是动词 'kill'。]

#ex(2)[
  #grid(columns: (auto, auto, auto), column-gutter: 1.4em, align: (left + horizon, center + horizon, left + horizon),
    [#text("%vstem")], [V], [#box[$(arrow.t "pred") = "‘%vstem〈(↑subj),(↑obj)〉’"$]]
  )
]

另一方面，对于那些格标记模式可以认定是由动词语义引起的动词条目（例如 'wish'），会添加格标记的说明。这在 (3) 中说明，其中格信息对应对格（属格）。#footnote[这里对 Neidle 路径的说明旨在呈现其思想精髓，而非细节。因此词汇条目作了简化，作为简化的一部分，动词词干用英语给出。Neidle 为俄语提出的整体分析细节复杂，感兴趣的读者可参阅原文，以了解更多关于格的特征分解方法以及她所勾勒的形态、c-结构与词库之间复杂互动的内容。不过，由于 Neidle 的论文是最早的 LFG 论文之一，而理论此后已有发展，特别是在形态学处理方面，因此若如一些审稿人所建议的那样在本章中提供更多细节，就会把我们带得太远，进入早期 LFG 与当前 LFG 的比较。]

#ex(3)[
  #grid(columns: (auto, auto), column-gutter: 1.4em, align: (left + horizon, center + horizon),
    [wish], [V],
    [], [#box[$(arrow.t "pred") = "‘wish〈(↑subj),(↑obj)〉’"$]],
    [], [#box[$(arrow.t "obj" thin "case") = (-, +, +)$]]
  )
]

否定属格的效应在 c-结构层面处理：引入否定的规则同时引入触发宾语属格的信息。因此总体路径是 c-结构、形态与词汇信息之间存在复杂互动。虽然 Neidle 采用受 Jakobson 启发的格特征分解这一具体路径未被 LFG 采纳，但建模词汇语义、短语结构与形态信息之间互动的基本路径持续影响着 LFG。

#subsec[冰岛语]

如 Neidle 的路径所示，LFG 内部从未假定格应严格与某一个 gf 相关联（或反之），也从未假定一致关系与格必然密不可分。这是因为 LFG 很早就认识到，除了像俄语中那样的非宾格宾语之外：1）世界语言中也存在非主格主语，因此需要加以解释；2）一致关系不一定追踪主语地位。这一点在 LFG 早期就针对冰岛语得到了著名确立（Andrews 1976, Zaenen et al. 1985）。在 (4) 的两个例子中（基于 Andrews 1982: 462–463），与格论元可以通过一系列主语测试证明为主语，如反身化、控制、主谓倒装、从补足语小句提取以及主语省略。(4b) 的例子还表明，在冰岛语中一致关系并不是主语地位的指标，因为第三人称单数动词并不与第一人称单数主语一致。

#ex(4)[
  #text(style: "italic")[冰岛语]
  #grid(columns: (1.4em, auto, auto, auto), column-gutter: 0.8em, row-gutter: 0.15em, align: left,
    [a.], [Barn-inu], [batnaði], [veik-in.],
    [], [#text(size: 8.4pt)[child-def.dat]], [#text(size: 8.4pt)[recovered.from.3sg]], [#text(size: 8.4pt)[disease-def.nom]],
    [b.], [Mér], [er], [kalt.],
    [], [#text(size: 8.4pt)[I.dat]], [#text(size: 8.4pt)[be.3sg]], [#text(size: 8.4pt)[cold]]
  )
  #pad(left: 1.4em)[
    a. ‘孩子从疾病中康复了。’\
    b. ‘我冷。’
  ]
]

Andrews (1982) 还讨论了非宾格宾语的实例#footnote[关于非宾格宾语标记的更近期深入分析，另见 Svenonius (2002)。]，并指出如 (4a) 这样的与格主语例句中主格宾语是常规现象。这些以及其他考虑促使 Andrews 在一篇关于冰岛语句法的长文中对冰岛语的格标记模式作了丰富而详尽的分析。

总体格处理方式与 Neidle 相似，但形式化相当不同。与 Neidle 一样，Andrews (1982) 援引 Jakobson 论格，但不采用特征分解方法。相反，他建立在 Jakobson 的观念之上：在印欧语中，主格应被分析为默认的、无标记的（几乎非格）。因此，Andrews 发展出一种解释：如果没有指定其他格，主格作为默认格在句法（c-结构规则）中指派。宾格同样默认指派给宾语，但仅在存在主格主语的结构中。所有其他格标记都在词库中指定。

Andrews 特别指出，非默认格标记的选择并非任意，而是可以联系到语义概括，例如体验者/感知语义、缺乏和想要类动词的语义等（Andrews 1982: 463）。基本上，非主格主语似乎都标记某种非施事性。然而，尽管语义与格标记之间的联系背后有系统性，Andrews 决定，由于无法给格指派不变的意义，应当采取将非主格主语（以及非宾格宾语）的格作为词库一部分进行编码的策略：“格选择基本上是词汇性的、特异性的，但受制于与主句动词语义相关的规律”（Andrews 1982: 464）。与 Neidle 的路径一样，还允许其他由结构驱动的非默认格标记实例。俄语中的结构性属格即为一例，而在冰岛语中，非默认格出现在某些被动化实例中。超出核心模式的其他格标记则通过词汇（或其他方式）规定的信息来处理。

有趣的是，Andrews 的基本路径预示了依存格（Dependent Case）概念（Marantz 2000, Baker 2015）。这一概念认为格理论的核心问题在于决定如何在两个核心论元参与者之间分摊结构格，其中一个的格标记依赖于另一个的结构。因此，如果主语是作格，就有机制确保宾语是主格/通格。这类似于（但不完全相同于）Andrews 对与格主语出现时主格宾语、主格主语出现时宾格宾语的处理。

#subsec[马拉雅拉姆语]

另一种格处理方式由 Mohanan (1982) 提出。Mohanan 研究马拉雅拉姆语，采纳了由梵语语法学家波你尼（Böhtlingk 1839–1840）开创、经 Ostler (1979) 发展的路径。该路径认为格的分布可以用直接指称题元/语义角色的概括来表达。然而，Mohanan 表明，为了恰当地解释马拉雅拉姆语中格的分布，还必须假定一个编码 gf 的结构层面。也就是说，gf 层面（f-结构）必须在格的显性表达与动词的词汇语义之间起中介作用。与 Andrews 对冰岛语的发现一致，Mohanan 在词汇语义与格之间建立了一种系统关系，但不是一一对应关系。作为映射理论（第 3 节）的先驱，Mohanan 提出 (5) 中的原则。#footnote[为便于阐述，这些原则在与格方面略有简化。]

#ex(5)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.35em, align: (left + top, left + top),
    [a.], [把宾格解释为直接宾语（obj）。],
    [b.], [把与格解释为间接宾语（obj2）或主语（subj）。],
    [c.], [如果 NP 是 #text("[−animate]")，则把主格解释为主语（subj）或直接宾语（obj）；否则把主格解释为主语（subj）。]
  )
]

关于这些原则有几点值得注意。首先，它们假定格标记在确定 gf 中起核心作用（而不是像 GB/最简方案路径那样，构成必须被拼出、核查或解释的特征）。其次，(5c) 中的生命性条件构成对马拉雅拉姆语中 DCM 现象的一种间接分析，即有生宾语必须带宾格标记。

格解释原则通过 c-结构规则上的 f-结构标注编码进语法，这些标注确保间接宾语为与格，主语为主格或与格，宾语为宾格或主格。Mohanan 还借助 Jakobson 的格特征，优雅地捕捉了这一可能性空间。虽然主格宾语与宾格宾语之间的交替被认为受生命性支配（通过 f-结构处的良构性检查），但系统并未内置关于与格主语与主格主语出现的一般原则。相反，与 Neidle 和 Andrews 一样，Mohanan 通过动词条目中的词汇规定来引导与格主语的允准，如 (6) 所示，取自 Mohanan (1982: 545)。他把 'sleep' 和 'be hungry' 都归类为非及物体验者动词。'sleep' 主语上的主格被认为由格解释的一般原则结合 c-结构规则上的功能标注推出。另一方面，动词 'be hungry' 在词汇上规定带与格主语。因此，与格主语与主格主语的选择通过词汇条目中信息的有无来引导。

#ex(6)[
  #grid(columns: (1.4em, auto, auto), column-gutter: 0.8em, align: (left + top, left + top, left + top),
    [a.], [uraŋŋ], [#grid(columns: (auto,), row-gutter: 0.2em,
      [V],
      [#box[$(arrow.t "pred") = "‘sleep〈(↑subj) experiencer〉’"$]],
    )],
    [b.], [wiśakk], [#grid(columns: (auto,), row-gutter: 0.2em,
      [V],
      [#box[$(arrow.t "pred") = "‘be hungry〈(↑subj) experiencer〉’"$]],
    )]
  )
]

Mohanan 通常假定动词的词条既表达其所取的题元角色，也表达这些角色对应的语法关系，如 (6) 和 (7) 所示。这与早期 LFG 处理谓词—论元结构的方式一致，后者假定题元角色与 gf 之间存在密切联系，但尚未详细阐明这种关系（参见 Butt & King 2006 [1983] 中的贡献）。对这种关系的阐明随着联结理论的兴起而出现（第 3 节）。

#ex(7)[
  #grid(columns: (auto, auto), column-gutter: 1.4em, align: (left + horizon, center + horizon),
    [t̪inn], [V],
    [], [#box[$(arrow.t "pred") = "‘eat〈(↑subj) agent, (↑obj) patient〉’"$]]
  )
]

LFG 在 20 世纪 80 和 90 年代关于题元角色与 gf 之间联结或映射的工作，也要求更仔细地考察动词和动词类别的词汇语义，Jackendoff (1990) 和 Levin (1993) 等详细工作提供了启发。因此，Mohanan 关于马拉雅拉姆语格模式过于不规则而无法由一般原则支配的结论，从今天的视角值得重新审视。例如，考虑 (8) 和 (9) 中的对立，取自 Mohanan (1982: 540–541)。#footnote[这些马拉雅拉姆语例句中的注释比原文略为详细。] Mohanan 认为这些动词“大概具有相同的题元角色”（Mohanan 1982: 540），即都具有体验者论元。然而，(8a) 中的 'became' 更像是指示受事/经历者，因此这更可能是一个非宾格动词，而不是体验者动词。这种词汇语义差异很可能决定了主语格的差异，使得体验者语义通过与格主语表达，而非宾格动词则默认获得主格主语。

#ex(8)[
  #text(style: "italic")[马拉雅拉姆语]
  #grid(columns: (1.4em, auto, auto), column-gutter: 0.8em, row-gutter: 0.15em, align: left,
    [a.], [awaḷ], [taḷarn̪n̪u.],
    [], [#text(size: 8.4pt)[she.nom]], [#text(size: 8.4pt)[was tired]],
    [b.], [awaḷ-kkə], [wiśan̪n̪u.],
    [], [#text(size: 8.4pt)[she-dat]], [#text(size: 8.4pt)[hungered]]
  )
  #pad(left: 1.4em)[
    a. ‘她累了。’\
    b. ‘她饿了。’
  ]
]

同样，(9a) 与 (9b) 之间的对立可能可以通过 (9b) 涉及一种隐喻性的处所（“幸福来到我身上”）来解释，这种处所易于接受与格主语，正如 Landau (2010) 等人所论证，并由 Gruber (1965)、Jackendoff (1990) 等关于格和论元结构的方位主义路径所暗示。

#ex(9)[
  #text(style: "italic")[马拉雅拉姆语]
  #grid(columns: (1.4em, auto, auto, auto), column-gutter: 0.8em, row-gutter: 0.15em, align: left,
    [a.], [n̄aan], [san̪t̪ooṣiccu.], [],
    [], [#text(size: 8.4pt)[I.nom]], [#text(size: 8.4pt)[was happy]], [],
    [b.], [eni-kkə], [san̪t̪ooṣam], [wan̪n̪u.],
    [], [#text(size: 8.4pt)[I-dat]], [#text(size: 8.4pt)[happiness]], [#text(size: 8.4pt)[came]]
  )
  #pad(left: 1.4em)[
    a. ‘我很高兴。’\
    b. ‘我很高兴。’（字面：幸福来到我身上。）
  ]
]

像 (9) 这样的对立在南亚语言中标准而系统地出现，因此值得比归入词汇规定更好的解释。(10) 中的对立同样如此，取自 Mohanan (1982: 542)，其中情态差异仅通过主语格标记的差异来表达。

#ex(10)[
  #text(style: "italic")[马拉雅拉姆语]
  #grid(columns: (1.4em, auto, auto, auto), column-gutter: 0.8em, row-gutter: 0.15em, align: left,
    [a.], [kuṭṭi], [aanaye], [ṇuḷḷ-aṇam.],
    [], [#text(size: 8.4pt)[child.nom]], [#text(size: 8.4pt)[elephant.acc]], [#text(size: 8.4pt)[pinch-mod]],
    [b.], [kuṭṭi-kkə], [aanaye], [ṇuḷḷ-aṇam.],
    [], [#text(size: 8.4pt)[child-dat]], [#text(size: 8.4pt)[elephant.acc]], [#text(size: 8.4pt)[pinch-mod]]
  )
  #pad(left: 1.4em)[
    a. ‘孩子必须捏大象。’\
    b. ‘孩子想捏大象。’
  ]
]

Mohanan 再次诉诸词汇规定来建模两种不同解读（许可对承诺），但鉴于这类对立在南亚其他语言中也广泛存在（Butt & Ahmed Khan 2011, Bhatt et al. 2011），同样需要一个更有原则的分析（见第 7 节）。

#sec[映射理论]

随着时间的推移，对格及其与谓词论元关系的理解不断加深，LFG 发展出专门的映射理论，以建模和解释跨类型多样语言中发现的系统性。因此，与格相关的语义中有一部分迄今已由这种更具原则性的词汇语义与 gf 关系解释所涵盖。本节简要梳理映射理论从早期思想与表述到今日标准实例的发展，特别聚焦于格的作用。关于映射理论及更近期发展的更充分讨论，读者可参阅 Findlay et al. 2023 [本卷]。

#subsec[带格的关联原则]

LFG 的映射理论最初是围绕冰岛语（Zaenen et al. 1985）阐述的，这或许并非偶然——冰岛语有强健的格标记，因展示出非主格主语的用法而在 20 世纪 80 年代引起语言学的强烈兴趣（Andrews 1976）。Zaenen et al. (1985) 详细研究了冰岛语格与 gf 的互动，与上一节勾勒的路径有相似之处。然而，Zaenen et al. (1985) 在 (11) 中表述的冰岛语关联原则与 Mohanan 为马拉雅拉姆语提出的原则形成对比。Mohanan 将格直接与 gf 联系起来，而 Zaenen et al. (1985) 则假定格、题元角色与 gf 之间存在复杂相互关系。这些原则的另一个特点是同时包含普遍性与语言特有的设定，这可以通过比较冰岛语和德语看出，Zaenen et al. (1985) 对此作了比较分析。

#ex(11)[
  #text(style: "italic")[冰岛语关联原则]
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.35em, align: (left + top, left + top),
    [1.], [施事联结到 subj。（普遍）],
    [2.], [带格标记的主题被指派给最低的可用 gf。（语言特有）],
    [3.], [如果只有一个题元角色，它被指派给 subj；如果有两个，它们被指派给 subj 和 obj；如果有三个，它们被指派给 subj、obj、2obj。#footnote[这对应于后来 LFG 路径中的 OBJ#box[$theta$]。] 本原则在原则 2 之后以及受限 gf 的指派之后适用。（普遍）],
    [4.], [默认格标记：最高的可用 gf 被指派主格，次高者被指派宾格。（普遍）]
  )
]

#ex(12)[
  #text(style: "italic")[德语关联原则]
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.35em, align: (left + top, left + top),
    [1.], [施事联结到 subj。（普遍）],
    [2.], [带格标记的题元角色被指派给 2obj。（语言特有）],
    [3.], [如果只有一个题元角色，它被指派给 subj；如果有两个，它们被指派给 subj 和 obj；如果有三个，它们被指派给 subj、obj、2obj。本原则在原则 2 之后以及受限 gf 的指派之后适用。（普遍）],
    [4.], [默认格标记：最高的可用 gf 被指派主格，次高者被指派宾格。（普遍）]
  )
]

与 1982 年 Neidle、Mohanan 和 Andrews 的路径一样，Zaenen et al. (1985) 依赖于普遍性与结构决定的格指派（主语默认主格、宾语默认宾格）、语言特有规则以及词汇规定的格标记模式的混合。然而，Zaenen et al. (1985) 与 Andrews 的冰岛语路径有显著不同：他们在概括陈述中纳入题元角色，并把格作为与给定 gf 相关联的若干特征之一。另一方面，Andrews 主张使用“复合功能”，把 gf 与格信息焊接在一起以区分不同 gf。例如，可以有 subj dat 与 subj acc 或 obj acc。这些复合功能由 f-结构标注与词汇规定之间的复杂互动来允准。随着时间推移，Zaenen et al. 技术上更简单但架构上更复杂的路径被采纳为 LFG 内思考冰岛语格标记模式的标准方式。

#subsec[论元结构]

我们这里通过 (13) 中的例子说明 Zaenen et al. 的系统（Zaenen et al. 1985: 470）。冰岛语动词 óska '希望' 是双及物动词，但目标论元（(13) 中的“她”）是可选的。

#ex(13)[
  #text(style: "italic")[冰岛语]
  #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.8em, row-gutter: 0.15em, align: left,
    [þú], [hefur], [óskað], [(henni)], [þess],
    [#text(size: 8.4pt)[you]], [#text(size: 8.4pt)[have]], [#text(size: 8.4pt)[wished]], [#text(size: 8.4pt)[her.dat]], [#text(size: 8.4pt)[this.gen]]
  )
  #pad(left: 1.0em)[‘你曾希望这件事发生在她身上/为她。’]
]

主题（theme）和目标（goal）论元上的属格和与格分别编码为动词词条的一部分，如 (14) 所示。注意，这个词条与 1982 年论文中的词条不同，Zaenen et al. (1985: 465)“假定一个表示层面，在此确定动词的配价，并能按其题元角色区分其论元。”通过独立的论元结构层编码动词论元的数量和类型，源于 Rappaport (2006 [1983]) 关于派生名词的有力论证：论元结构需要被设定为独立的表示层面。#footnote[关于名词化，见 Chomsky (1970) 的类似结论，它导致人们普遍将论元结构理解为独立的表示层面，目前在句法最简方案路径中通常实现为 vP。]

#ex(14)[
  #grid(columns: (auto, auto, auto, auto), column-gutter: 1.1em, row-gutter: 0.2em, align: (left + top, center + top, center + top, center + top),
    [óska:], [〈 agent], [theme], [(goal) 〉],
    [], [#text(size: 8.4pt)[[+gen]]], [#text(size: 8.4pt)[[+dat]]], [],
    [a.], [subj], [2obj], [obj],
    [b.], [#text(size: 8.0pt)[subj [+nom]]], [obj], []
  )
]

动词论元结构中的题元角色通过 (11) 的关联原则与 gf 联结。施事与 subj 联结，并通过普遍原则 1 和 4 获得主格。当目标论元出现时，带格标记的主题被指派给最低的可用 gf（原则 2，语言特有），即次级宾语。这样目标论元就被指派给 obj，因为根据原则 3（普遍），如果有三个题元角色，它们需要被指派给 subj、obj 和 2obj。在这种情况下 subj 和 2obj 已被指派，只剩下 obj。

当目标论元不出现时，施事再次与 subj 联结，并通过普遍原则 1 和 4 获得主格。但这次带属格标记的主题被指派给 obj，作为最低的可用 gf，如 (14b) 所示。obj 的地位很重要，因为正是这个论元在被动化下可以实现为主语。词汇决定的格标记也很重要，因为这些格在被动等构式中倾向于保留，如 (15) 所示（Zaenen et al. 1985: 471）。

#ex(15)[
  #block(breakable: false)[
    #text(style: "italic")[冰岛语]
    #grid(columns: (1.4em, auto, auto, auto, auto), column-gutter: 0.8em, row-gutter: 0.15em, align: left,
      [a.], [þess], [var], [óskað], [(\*henni)],
      [], [#text(size: 8.4pt)[this.gen]], [#text(size: 8.4pt)[was]], [#text(size: 8.4pt)[wished]], [#text(size: 8.4pt)[her.dat]],
      [b.], [Henni], [var], [óskað], [þess],
      [], [#text(size: 8.4pt)[her.dat]], [#text(size: 8.4pt)[was]], [#text(size: 8.4pt)[wished]], [#text(size: 8.4pt)[this.gen]]
    )
    #pad(left: 1.4em)[
      a. ‘这件事被希望。’\
      b. ‘她被希望这件事。’
    ]
  ]
]

今日标准的映射理论通过两个抽象的联结特征 #text("[±o]")（bjective，客体性）和 #text("[±r]")（estrictive，限制性）将 gf 与题元角色联系起来，借此可以同时对题元角色和 gf 分类（Bresnan & Zaenen 1990, Bresnan 2001, Butt 2006）。此外，还有一些原则支配 gf 与题元角色的关联。这些原则是在包括班图语、日耳曼语和罗曼语在内的大量数据基础上得出的。LFG 的映射理论可以解释广泛的论元变化操作，如处所倒置、使役化、被动（论元删除）或适用式（论元增加），例如见 Levin (1987)、Alsina & Mchombo (1993)、Bresnan & Kanerva (1989)、Bresnan & Moshi (1990)、Alsina & Joshi (1991)。

基于他对罗曼语（主要是加泰罗尼亚语）的研究，Alsina (1996) 提出了映射理论的另一种版本；近年来，Kibort 制定了一个修订版本，它抽象掉题元角色的使用，转而使用抽象论元位置以及句法与语义之间的复杂互动（Kibort 2007, 2013, 2014, Kibort & Maling 2015）。本章不再深入联结的细节，因为在大多数联结版本中，格的作用一直接近 Zaenen et al. 对冰岛语的分析：它是一条额外信息，帮助确定 gf 与题元角色之间的映射，并需要作为论元结构与 gf 之间映射的一部分加以解释。概述性讨论见 Butt (2006) 和 Findlay et al. 2023 [本卷]。

不过，我们将在第 6 节讨论 Schätzle (2018)，因为她采用 Kibort 修订版联结理论，并发展出一种基于事件的联结理论，用以分析冰岛语与格主语的历史兴起与扩散（没错——又是冰岛语！）。

#subsec[奇特格]

在离开早期 LFG 对格与联结的处理之前，本节考察另一个重要的概念，它也源于对冰岛语的集中研究：词汇固有的格或奇特格（quirky case）。来自冰岛语和其他语言的数据支持至少两种格指派/允准类型之间的区分。在前面讨论的论文中，这被视为结构指派的格与“词汇固有”格之间的区分。后者也被称为“奇特格”。

然而，把格标记信息锚定在词汇条目中，再加上“奇特”这个术语，暗示着一种随机的无规律性，必须作为词汇条目的一部分特异规定。这种关于非默认格的观点在语言学中已被广泛接受，但缺乏经验支持。例如，Andrews (1982) 已经针对冰岛语指出，并且 Zaenen et al. 论文中的数据分析也证实，冰岛语中题元角色与格标记之间的相关性实际上相当规则：“奇特”格一般与给定题元角色规律性地相关联。真正特异、不遵循一般语义原则的格标记实例似乎极少。

Van Valin (1991) 明确重新审视了 Zaenen et al. 的论文并提出了这一点，在角色与参照语法（RRG）内给出了另一种分析。Van Valin (1991) 采用基于事件的路径，结合 Vendler 的状态、活动、达成和完成之间的差异，以及谓词论元的宏观角色路径。该文主要关注与格论元，其中与格指派给那些不能被指派宏观角色（施事者或受事者）的论元。因此与格论元构成“其他情况”格，不需要词汇编码/规定。Van Valin 没有明确处理其他类型的非默认格标记。

尽管 Van Valin 把带与格标记的论元从词汇规定中解放出来，他本质上仍采用二分系统：通过参照宏观角色系统决定的格标记对特异性的格标记。然而，经验证据支持三分而非二分的格处理方式：1）结构格（例如主格/宾格），2）语义条件决定的格；3）特异性格。尽管有经验证据支持三分观，这种路径在文献中却是例外而非规则。例如 Donohue (2004) 和 Woolford (2006) 论证过格标记三分观的某些版本。在 LFG 内，这种观点最早由 Butt & King (2004) 清晰阐述，见第 7 节。

#sec[建构性格]

本节转向一种非常不同类型的格标记，即被称为格堆叠（case stacking）的现象，如 (16) 所示。在 LFG 内，Nordlinger (1998, 2000) 针对澳大利亚语言处理这一现象，提出了一种强词汇主义分析，其中格标记本身贡献关于小句 gf 的信息。

#ex(16)[
  #text(style: "italic")[Martuthunira（Dench 1995: 60）]
  #grid(columns: (auto, auto, auto, auto, auto, auto), column-gutter: 0.7em, row-gutter: 0.15em, align: left,
    [Ngayu], [nhawu-lha], [ngurnu], [tharnta-a], [mirtily-marta-a], [thara-ngka-marta-a.],
    [#text(size: 8.2pt)[I.nom]], [#text(size: 8.2pt)[saw-pst]], [#text(size: 8.2pt)[that.acc]], [#text(size: 8.2pt)[euro-acc]], [#text(size: 8.2pt)[joey-prop-acc]], [#text(size: 8.2pt)[pouch-loc-prop-acc]]
  )
  #pad(left: 1.0em)[‘我看到那只袋鼠，育儿袋里有一只幼袋鼠。’]
]

在 (16) 中，主要谓词是 'see'，它取一个主格主语（“我”）和一个宾格宾语 'euro'（一种袋鼠）。小句还包含两个修饰 NP：'joey'（幼袋鼠）和 'pouch'（育儿袋）。这些名词上的宾格表示它们修饰 obj 'euro'，所有格表示它们与另一个词处于拥有或伴随关系，而 'pouch' 上的方位格表示这是幼袋鼠所在的位置。(17) 中的 f-结构显示了 NP 之间的这些依存关系。

#ex(17)[
  #align(center)[
    #fs(
      ("pred", "‘see〈subj,obj〉’"),
      ("subj", fs(("pred", "‘pro’"), ("num", "sg"), ("pers", "1"), ("case", "nom"))),
      ("obj", fs(
        ("pred", "‘euro’"), ("pers", "3"), ("num", "sg"), ("case", "acc"),
        ("adjunct", [#text("{")#fs(
          ("pred", "‘joey’"), ("pers", "3"), ("num", "sg"), ("case", "prop"),
          ("adjunct", [#text("{")#fs(
            ("pred", "‘pouch’"), ("pers", "3"), ("num", "sg"), ("case", "loc")
          )#text("}")])
        )#text("}")])
      )),
      ("tense", "pst"),
      ("mood", "indicative")
    )
  ]
]

这些格标记本身没有一样是超乎寻常的。特别之处在于像 Martuthunira 这样的语言能够把格一层层堆叠起来。在词序相当自由的 Martuthunira 这类语言中，这种对依存成分的堆叠标记无歧义地表明哪些成分在句法上属于哪些其他成分（一些讨论见 Butt 2000）。

各个格标记可以像过去那样，通过结构格与词汇固有格的混合来简单处理。然而，格堆叠是另一回事。把所有可能的格堆叠模式都规定在动词词条中并不特别可行。这种“预期性”格标记会导致动词词库中出现不必要的析取增殖。鉴于 Martuthunira 词序相当自由，试图在句法中写出能预期所有可能格堆叠模式的规则，会导致对该现象笨重而无洞见的处理。

相反，Nordlinger 的解决方案是把格形态视为建构性的：格标记附带关于它预期标记何种 gf 的信息。形式上，这通过由内而外功能指定实现（Dalrymple 1993, 2001），如 (18) 中格标记的（次）词汇条目所示。每个条目中的第一行是标准的：每个格标记指定属性 case 被赋予某个值（作格、宾格等）。这确保携带该格标记的任何成分都会被分析为作格、宾格或方位格等。

每个条目中的第二行把 ↑ 放在 gf 之后而不是之前，表示由内而外功能指定（Belyaev 2023: 第 3.2.4 节 [本卷]）。其效果是对该格标记可关联的 gf 类型添加约束。在 (18) 中，效果是作格被约束为出现在 subj 内，宾格出现在 obj 内，等等。#footnote[Andrews (1996) 也处理格堆叠，同样使用 LFG 的由内而外功能。不过，他的关注点是形态与句法的互动，而不是格本身。]

#ex(18)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.5em, row-gutter: 0.55em, align: (left + top, left + top),
    [a.], [#grid(columns: (auto,), row-gutter: 0.15em,
      [ergative:],
      [#box[$(arrow.t "case") = "erg"$]],
      [#box[$(("subj" thin arrow.t))$]]
    )],
    [b.], [#grid(columns: (auto,), row-gutter: 0.15em,
      [accusative:],
      [#box[$(arrow.t "case") = "acc"$]],
      [#box[$(("obj" thin arrow.t))$]]
    )],
    [c.], [#grid(columns: (auto,), row-gutter: 0.15em,
      [locative:],
      [#box[$(arrow.t "case") = "loc"$]],
      [#box[$(("adjunct" thin arrow.t))$]]
    )],
    [d.], [#grid(columns: (auto,), row-gutter: 0.15em,
      [proprietive:],
      [#box[$(arrow.t "case") = "prop"$]],
      [#box[$(("adjunct" thin arrow.t))$]]
    )]
  )
]

Nordlinger 研究澳大利亚语言 Wambaya，并分析了格堆叠所刻画的形态与句法之间的复杂互动。完整复现整个分析（包括对 Wambaya 形态句法的解释）远远超出一篇手册文章的有限篇幅：因此本节保留 Martuthunira 例子，以说明建构性格背后的一般思想。

为具体起见，本节采用一种形态—句法接口观，其中次词汇项由类似于短语结构规则的规则产生。这是 ParGram 语法开发界普遍采用的方法（Butt et al. 1999），因此便于具体说明。不过请注意，当前 LFG 文献对形态—句法接口的假设有所不同。这里的说明采用 Dalrymple (2015) 阐述的一般架构。

首先，让我们考虑仅由 'pouch' 上的信息产生的部分 f-结构，如 (19) 所示。这个名词上的堆叠格标记不仅提供关于名词格的信息（最内层的格形态），还“预期”它将嵌入的更大结构。那个更大结构的 pred 将在整体带标注的 c-结构分析中填入，而与每个名词（以及动词）对应的部分 f-结构将统一为 (17) 中的完整 f-结构。

#ex(19)[
  #align(center)[
    #fs(
      ("obj", fs(
        ("case", "acc"),
        ("adjunct", [#text("{")#fs(
          ("case", "prop"),
          ("adjunct", [#text("{")#fs(
            ("case", "loc"), ("pred", "‘pouch’"), ("num", "sg"), ("pers", "3")
          )#text("}")])
        )#text("}")])
      ))
    )
  ]
]

回顾一下，由内而外功能指定仅作为 f-结构上的约束。也就是说，'pouch' 上的信息设定应当存在一个可嵌入它的 obj。只有在这样的 obj 最终在某处被引入时，这一条件才会得到满足，因此 obj 的实际引入需要来自句法或词库的其他部分。

为便于说明，让我们假定 (20) 中（简化的）小句短语结构规则。它反映澳大利亚语言中（限定）动词倾向于位于第二位置，并模拟澳大利亚语言的一般自由词序。因此，我们可以有一个由动词前的 xp 引入的 gf 或附加语，以及动词后的任意 gf 或附加语。注意 'gfs-adj' 是一个可按 (21) 展开的模板。类似地，xp 可展开为若干不同的短语结构范畴，包括 np。

#ex(20)[
  #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 1.2em, row-gutter: 0.25em, align: (left + horizon, center + horizon, left + horizon, left + horizon, left + horizon),
    [S], [$arrow.r$], [XP], [V], [XP\*],
    [], [], [#text(size: 8.2pt)[\@gfs-adj]], [#text(size: 8.2pt)[↑=↓]], [#text(size: 8.2pt)[\@gfs-adj]]
  )
]

#ex(21)[
  #box[#text("gf-adjs = { (↑subj) = ↓ | (↑obj) = ↓ | (↑oblθ) = ↓ | (↑objθ) = ↓ | ↓∈(↑adjunct)}")]
]

由于在 Martuthunira 中大部分活动发生在形态部分，让我们看看一个可能的次词汇结构（关于次词汇结构和次词汇规则的讨论，见 Belyaev 2023: 2.2 [本卷]）。在 (22) 中，N 展开为一组次词汇范畴，为便于阐述用 + 标记。在我们的例子中，有一个名词词干可与格标记结合，产生次词汇 N（+N）。它还可以与更多格标记结合，如 (22) 所示，最终产生 N。#footnote[当然，形态部分中可能的组合空间必须受到约束，这可以通过编写适当的次词汇规则简单地做到，但在此描述所有细节会离题太远。]

#ex(22)[
  #ctreebox(ctree(spread: 1.35, (
    [N],
    ([+N #linebreak() #text(size: 7.2pt)[gfs-adj]],
      ([+N #linebreak() #text(size: 7.2pt)[gfs-adj]],
        ([+Nstem #linebreak() #text(size: 7.4pt)[↑=↓] #linebreak() #text(style: "italic")[thara]],),
        ([+Case #linebreak() #text(size: 7.0pt)[(↑case loc)=↓] #linebreak() #text(size: 7.0pt)[(adjunct ↑)] #linebreak() #text(style: "italic")[ngka]],)
      ),
      ([+Case #linebreak() #text(size: 7.0pt)[(↑case prop)=↓] #linebreak() #text(size: 7.0pt)[(adjunct ↑)] #linebreak() #text(style: "italic")[marta]],)
    ),
    ([+Case #linebreak() #text(size: 7.0pt)[(↑case acc)=↓] #linebreak() #text(size: 7.0pt)[(obj ↑)] #linebreak() #text(style: "italic")[a]],)
  )))
]

例如，ngka 上的由内而外功能指定要求它成为某个附加语的一部分。这只是一个约束，本身并不“构造”附加语。然而，结合母节点 +N 上的功能标注所允准的可能性空间，由内而外指定实际上从 (21) 中 gfs-adj 展开所提供的可能性空间中恰好选出附加语，因此实际上通过格标记上的次词汇规定“构造”了这个 gf。

宾格标记也产生同样的形式效果——这里支配性 gf 被约束为 obj，这导致从 (21) 的可能性集合中选出 obj 选项，但这次它们是从规则 (20) 中 xp 的功能标注中选出的，而该 xp 由 np 实例化并展开为 (22) 中的 N。

总体而言，把短语结构中的功能标注与 N 内次词汇空间的功能标注结合起来，就得到 (19) 中的 f-结构。这个部分 f-结构然后可以通过 LFG 的标准统一机制，与来自小句其他部分的信息直接统一。例如，把 (19) 与 (23) 中所示词 mirtily-marta-a ‘joey-prop-acc’ 对应的部分 f-结构统一，得到 (24) 中的统一 f-结构。这一统一也针对来自小句其他词的信息进行，最终得到 (17) 中的 f-结构分析。

#ex(23)[
  #align(center)[
    #fs(
      ("obj", fs(
        ("case", "acc"),
        ("adjunct", [#text("{")#fs(
          ("case", "prop"), ("pred", "‘joey’"), ("num", "sg"), ("pers", "3")
        )#text("}")])
      ))
    )
  ]
]

#ex(24)[
  #align(center)[
    #fs(
      ("obj", fs(
        ("case", "acc"),
        ("adjunct", [#text("{")#fs(
          ("case", "prop"), ("pred", "‘joey’"), ("num", "sg"), ("pers", "3"),
          ("adjunct", [#text("{")#fs(
            ("case", "loc"), ("pred", "‘pouch’"), ("num", "sg"), ("pers", "3")
          )#text("}")])
        )#text("}")])
      ))
    )
  ]
]

Nordlinger 的建构性格观念由此确立格标记承载对整体小句分析的重要信息，并赋予格标记（次）词汇上贡献的信息。由于格标记上的 gf 规定清楚表明小句的哪些部分属于一起，自由词序的效应便自动得到解释。例如，(25) 中 Wambaya 例子所说明的不连续成分可以非常自然地处理。如上面针对 Martuthunira 所勾勒的，小句中的每个词产生一个部分 f-结构。这些部分 f-结构随后彼此统一以产生整体分析，而小句中的具体位置或邻接关系对 f-结构分析无关紧要。重要的是来自小句各个片段的信息之间的兼容性，这意味着各自标记为作格的不连续成分最终会在 f-结构上统一到同一 gf 之下，在此即作格主语。

#ex(25)[
  #text(style: "italic")[Wambaya（Nordlinger 1998: 96）]
  #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.8em, row-gutter: 0.15em, align: left,
    [galalarrinyi-ni], [gini-ng-a], [dawu], [bugayini-ni], [],
    [#text(size: 8.2pt)[dog.i-erg]], [#text(size: 8.2pt)[3sg.m.a-1.o-nfut]], [#text(size: 8.2pt)[bite]], [#text(size: 8.2pt)[big.i-erg]], []
  )
  #pad(left: 1.0em)[‘那只大狗咬了我。’]
]

Butt & King (1991, 2004) 在讨论乌尔都语的格标记和自由词序模式时采用了类似的建构性格路径，并将其与联结理论结合起来。这将在第 7 节讨论。在继续讨论这点以及 LFG 视角下支配格分布的一些其他方面之前，我们首先深入探讨把最优化理论引入 LFG 所带来的洞见。

#sec[最优化理论路径]

最优化理论（OT）最初针对音系现象提出（Prince & Smolensky 1993, Kager 1999），但很快进入句法研究（Grimshaw 1997）和格模式分析（Legendre et al. 2000）。OT 假定一种架构：给定语法生成若干输入候选，这些候选受一系列有排序的约束作用，最终只有一个候选被选为最“最优”的，即作为表层串输出。这个版本的 OT 本质上聚焦于产出，但双向 OT 版本也已提出，可同时考虑产出和理解视角（Blutner 2000, Dekker & von Rooy 2000）。约束被认为普遍适用于所有语言，但约束的排序可能不同，从而产生语言特有的模式（概述见 Kuhn 2023 [本卷]）。

Bresnan (2000) 引入了与 LFG 兼容的 OT 版本，并论证了这种路径的优点。在 OT-LFG 中，OT 约束评价的输入被假定为 f-结构与 c-结构的配对，而 OT 约束的任务是选出最优配对。OT-LFG 中关于格的工作一般建立在 Bresnan 的蓝图以及双向 OT 引入的概念之上。

#subsec[和谐对齐与 DCM]

OT-LFG 的格工作还关键性地利用了 Aissen 开创性 OT 论文（Aissen 1999, 2003）中的思想，她在其中提出一系列具有类型学动机的“和谐对齐尺度”来解释 DCM。例如，Aissen 针对分裂作格性使用 Silverstein 著名的人称与生命性等级（Silverstein 1976）。她把他的洞见以及文献中的其他洞见提炼为 (27) 所示的三个普遍显著性尺度。这些尺度应用于 DCM，例如针对 (26) 中旁遮普语所说明的那种差格主语标记。在旁遮普语中，第三人称主语（但非第一或第二人称主语）可以显性标作格。

#ex(26)[
  #text(style: "italic")[旁遮普语]
  #grid(columns: (1.4em, auto, auto, auto, auto), column-gutter: 0.8em, row-gutter: 0.15em, align: left,
    [a.], [mɛ̃], [bɑkra], [vech-i-a], [],
    [], [#text(size: 8.2pt)[pron.1.sg.f/m]], [#text(size: 8.2pt)[goat.m.sg.nom]], [#text(size: 8.2pt)[sell-pst-m.sg]], [],
    [b.], [o=ne], [bɑkra], [vech-i-a], [],
    [], [#text(size: 8.2pt)[pron.3.sg.f/m=erg]], [#text(size: 8.2pt)[goat.m.sg.nom]], [#text(size: 8.2pt)[sell-pst-m.sg]], []
  )
  #pad(left: 1.4em)[
    a. ‘我（男或女）卖掉了那只山羊。’\
    b. ‘他/她卖掉了那只山羊。’
  ]
]

#ex(27)[
  #grid(columns: (auto, 1fr), column-gutter: 0.6em, row-gutter: 0.3em, align: (left + top, left + top),
    [题元角色尺度：], [Agent > Patient],
    [关系尺度：], [Subject > Non-subject],
    [人称尺度：], [Local Person (1st&2nd) > 3rd Person]
  )
]

这三个独立的偏好尺度跨语言相互作用。在 OT 中，这种互动通过和谐对齐概念建模（Prince & Smolensky 1993），即把一个尺度中的每个元素与另一个尺度中的元素从右到左关联起来。仅 (27) 中关系尺度与人称尺度的和谐对齐如 (28) 第二列所示（Aissen 1999: 681）。(28) 第三列显示由两个尺度和谐对齐导出的 OT 约束。约束是通过把和谐对齐中有序元素解释为应当避免的情境而得到的，其中排序较低的元素比排序较高的元素更强烈地应被避免。因此在第 2 列中 'x ≻ y' 表示“x 比 y 标记性更低/更和谐”，而在第 3 列中 'x ≫ y' 表示 x 约束排序高于（即强于）y 约束。

#ex(28)[
  #grid(columns: (auto, auto, auto), column-gutter: 1.4em, row-gutter: 0.3em, align: (left, left, left),
    [尺度], [和谐对齐], [约束对齐],
    [Local > 3], [Su/Local ≻ Su/3], [\*Su/3 ≫ \*Su/Local],
    [Su > Non-Su], [Non-Su/3 ≻ Non-Su/Local], [\*Non-Su/Local ≫ \*Non-Su/3]
  )
]

OT 中的约束被理解为与标记性概念互动，约束共同趋向无标记情境而反对有标记情境。上述和谐对齐尺度表明，第一和第二人称主语比第三人称主语标记性更低，第三人称非主语比第一或第二人称非主语标记性更低（符合类型学观察）。在显性格用于标记那些以某种方式有标记的 NP 的假设下，这些尺度及由其导出的约束正确预测：作格更可能出现在第三人称主语（更有标记的情境）上，而不是第一人称主语上。这正是旁遮普语 (26) 以及跨语言观察到的现象。

Aissen 还导出了另一组针对宾语格实现的约束，见 (29)。她用这些约束分析著名的差格宾语标记（DOM）现象，如 Enç (1991) 为土耳其语讨论的有定性/特指性效应；概述讨论另见 Butt (2006)。

#ex(29)[
  #grid(columns: (auto, 1fr), column-gutter: 0.6em, row-gutter: 0.3em, align: (left + top, left + top),
    [关系尺度：], [Subject > Non-subject],
    [生命性尺度：], [Human > Animate > Inanimate],
    [有定性尺度：], [Pronoun > Proper Name > Definite > Indefinite Specific > Nonspecific]
  )
]

同样，这些关系尺度基于跨语言观察。我们已经看到生命性在马拉雅拉姆语格指派中起作用（第 2 节）。这个特征连同其他特征也在印度—雅利安语格标记中起作用，如特指性交替所示（例子见例 (31)）。

#subsec[OT-LFG 与格]

Deo & Sharma (2006) 在 OT-LFG 框架内广泛处理了一系列印度—雅利安语言中动词一致与主语/宾语上“核心”格标记（作格、宾格、主格）之间的互动。模式很复杂，但 Deo 和 Sharma 识别出一组普遍适用的约束，其可变排序解释了他们所发现的印度—雅利安语及方言变异中的模式。在此，他们借鉴 Aissen 主要针对格显性形态实现的工作，并结合 Woolford (2001) 的论证和提议，后者更关注格的抽象实现。

Asudeh (2001) 通过处理 OT 内如何处理可选性问题，对 OT 与格的讨论作出贡献。这是一个有趣的问题，因为 OT 假定应当恰有一个最优候选，而不是两个或更多。Asudeh 聚焦于 Joshi (1993) 编纂的马拉地语数据，后者表明某些动词类别（大多涉及与格）允许可变联结。例如在 (30) 中，任一论元都可以联结到 subj，另一个则联结到 obj。

#ex(30)[
  #text(style: "italic")[马拉地语]
  #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.8em, row-gutter: 0.15em, align: left,
    [sumaa-laa], [ek], [pustak], [milaale], [],
    [#text(size: 8.2pt)[Suma-dat]], [#text(size: 8.2pt)[one]], [#text(size: 8.2pt)[book.nom]], [#text(size: 8.2pt)[got]], []
  )
  #pad(left: 1.0em)[‘苏玛得到了一本书。’]
]

为了解释马拉地语联结可能性中这种无可争议的可选性，Asudeh 使用了随机 OT 版本（Boersma 2000），它允许约束排序在连续而非离散尺度上进行，从而提供允许可选性的方式。基于 Joshi 的原始分析，Asudeh 使用原型角色（见第 6 节）来引导格指派，并在讨论 OT 处理可选性进而歧义性的路径时采纳双向 OT。

Lee (2001a,b) 聚焦于两种原本允许主要成分相当自由乱序的语言——印地语和韩语——中的词序冻结问题。例如在印地语中，主语和宾语原则上可以任意顺序出现，如 (31) 所示，其中宾语显性标为宾格，表示宾语的特别性。

#ex(31)[
  #text(style: "italic")[印地语]
  #grid(columns: (1.4em, auto, auto, auto), column-gutter: 0.8em, row-gutter: 0.15em, align: left,
    [a.], [pɑtthɑr], [botɑl=ko], [toḍ-e-g-a],
    [], [#text(size: 8.2pt)[stone.nom]], [#text(size: 8.2pt)[bottle=acc]], [#text(size: 8.2pt)[break.3.sg-fut-m.sg]],
    [b.], [botɑl=ko], [pɑtthɑr], [toḍ-e-g-a],
    [], [#text(size: 8.2pt)[bottle=acc]], [#text(size: 8.2pt)[stone.nom]], [#text(size: 8.2pt)[break.3.sg-fut-m.sg]]
  )
  #pad(left: 1.4em)[
    a. ‘石头会打破（那个特定的）瓶子。’\
    b. ‘石头会打破（那个特定的）瓶子。’
  ]
]

然而，当两个论元具有相同格标记时，小句首论元必须解释为主语，如 (32) 所示。当宾语也是主格（因此在这一印地语 DOM 现象中是非特指的），且其他条件相同，例如两个论元同样无生时，就会出现这种情况。

#ex(32)[
  #text(style: "italic")[印地语]
  #grid(columns: (1.4em, auto, auto, auto), column-gutter: 0.8em, row-gutter: 0.15em, align: left,
    [a.], [pɑtthɑr], [botɑl], [toḍ-e-g-a],
    [], [#text(size: 8.2pt)[stone.nom]], [#text(size: 8.2pt)[bottle.nom]], [#text(size: 8.2pt)[break.3.sg-fut-m.sg]],
    [b.], [botɑl], [pɑtthɑr], [toḍ-e-g-a],
    [], [#text(size: 8.2pt)[bottle.nom]], [#text(size: 8.2pt)[stone.nom]], [#text(size: 8.2pt)[break.3.sg-fut-m.sg]]
  )
  #pad(left: 1.4em)[
    a. ‘石头会打破一个/那个瓶子。’\
    b. ‘瓶子会打破一个/那块石头。’
  ]
]

Lee 结合标记性概念与双向 OT 约束来建模这类现象。其思想是，来自产出方与理解方的约束共同作用，使得在 (32) 这类情境中只允许小句首主语，并且这种约束的共同作用揭示了印地语和韩语中无标记词序为 SOV 这一事实（“无标记现象的显现”）。

印地语和韩语的词序已被证明与信息结构效应相关，因此 Lee 的工作还包括从信息结构角度对词序作更广泛的处理。Lee 提出 OT 约束来建模格标记、词序和话语功能（如话题和焦点）之间的互动。

与 Lee 一样，Dalrymple & Nikolaeva (2011) 认定信息结构在格标记现象中起核心作用。与 Lee 不同，Dalrymple & Nikolaeva (2011) 认为话题性概念与格标记及格标记的创新直接相关。Dalrymple & Nikolaeva (2011) 处理了大量语言中的 DOM，并论证 Aissen 开创的 OT 格路径不够深入，信息结构关切必须被视为起核心作用。他们发展出一种替代的 LFG 分析，利用 LFG 的投射架构建模 c-结构、f-结构、信息结构（i-结构）和语义解释之间的复杂互动。语义部分通过胶水语义建模，见 Asudeh 2023 [本卷]。Dalrymple & Nikolaeva (2011) 从这种小句语义视角分析了许多非常不同语言中的大量 DOM。在更近期的工作中，Donohue (2020) 通过建立在 OT-LFG、Aissen 的显著性尺度以及 Lee (2001a,b) 开创的双向 OT 格路径之上，分析了巴布亚语言 Fore 的格标记系统。该解释聚焦于词序冻结实例，更一般地聚焦于 Fore 中发现的格消歧策略。

#sec[小句视角与词汇视角]

LFG 最初处理联结、论元交替和配价变化关系（如被动、适用式、使役）的方式完全在词库内进行，这与 LFG 主要以词汇视角看待句法一致，参见 Findlay et al. 2023 [本卷] 及本章第 3 节。Mohanan (1994)、Butt (1995) 和 Alsina (1996) 确立，这种词汇版本的联结无法解释句法上形成的复杂谓词所呈现的论元结构现象。因此，LFG 内的联结不再局限于词库内进行。

除了关于联结域的这一基本洞见之外，词汇/小句区分还有另一个维度与理解格相关。格经典地被理解为标记中心词与其依存成分之间的关系（Blake 2001）。这种关系可以完全在词汇上表达。但正如我们已经看到的，格所表达的远不止说明一个依存成分如何与中心词/谓词相关。第 5 节关于 OT 表明，格在广泛语言中规律性地标记施事性、生命性和指称性的程度。Dalrymple & Nikolaeva (2011) 进一步确证信息结构在格系统的发展和结构中起很大作用，并且我们在 (10) 的马拉雅拉姆语例子中看到格可以用来表达情态。这些格标记的语义反映必然需要考虑，Dalrymple & Nikolaeva (2011) 正确批评现有 OT 解释本质上过于有限，无法充分解释经验上证实的模式。

造成这种局限的一个根本原因是，虽然 OT 解释参照语义概念，但它们主要关心解释小句两个核心论元（一般是 subj 和 obj）之间的结构关系以及这两个核心论元格标记中的交替。Butt & King (2003, 2004) 清晰阐述了一种允许结合结构考量系统表达语义维度的格路径，并在 Schätzle (2018) 和 Beck & Butt (2024) 中最近得到扩展。如第 7 节所讨论，这种路径相当复杂，建立在若干重要的语义洞见和形式构件之上。这些将在本节中介绍。

#subsec[原型角色]

经典 LFG 的映射理论使用题元角色如施事、受事、目标等。这类题元角色标签的使用已反复显示有问题：Grimshaw (1990) 主张一种把论元位置与语义内容分离的路径，而 Dowty (1991) 则提议把谓词论元视为一组语义蕴含的集合，从中可以定义典型的施事角色对受事角色。Van Valin (1991) 和 Van Valin & LaPolla (1997) 提出类似路径，根据基于事件的性质（例如活动对结果）来定义宏观角色施事者对受事者。

采纳这些观察和提议，Kibort 在一系列论文中制定了 LFG 映射理论的新版本（Kibort 2007, 2013, 2014, Kibort & Maling 2015）。这个修订版采用 Grimshaw 把论元位置与语义内容分离的思想，但没有纳入原型角色概念。然而，原型角色概念已在 LFG 内的其他多种工作中被采纳，例如 Alsina (1996)、Asudeh (2001)，也许最重要的是 Zaenen (1993)。

Zaenen 展示了如何把 Dowty 在 (33) 中所示的一组原型施事对原型受事语义蕴含映射到 LFG 现有的映射理论上，后者使用特征 #text("[±o, r]") 来联系 gf 与题元角色（见 Findlay et al. 2023 [本卷]）。Zaenen 的原则见 (34)。这些原则与 LFG 映射理论的其他原则互动，确保标记 #text("[−o]") 的参与者实现为 subj 或 obl，标记 #text("[+o]") 的参与者联结到 obj 或 obj#box[$theta$]，等等。

#ex(33)[
  #grid(columns: (1fr,), row-gutter: 0.3em, align: left,
    [*原型角色蕴含*],
    [*原型施事性质*],
    [a. 自愿参与事件或状态\
      （例：Kim is ignoring Sandy 中的 Kim。）],
    [b. 有感知（和/或知觉）\
      （例：Kim sees/fears Sandy 中的 Kim。）],
    [c. 造成另一参与者的变化或状态改变\
      （例：Loneliness causes unhappiness 中的 loneliness。）],
    [d. 相对于另一参与者的位置而运动\
      （例：The tumbleweed passed the rock 中的 tumbleweed。）],
    [e. （独立于动词所命名的事件而存在）\
      （例：Kim needs a new car 中的 Kim。）],
    [*原型受事性质*],
    [a. 经历状态变化\
      （例：Kim baked a cake 中的 cake；Kim erased the error 中的 error。）],
    [b. 增量题元\
      （例：Kim ate the apple 中的 apple。）],
    [c. 受另一参与者因果影响\
      （例：Kim kicked Sandy 中的 Sandy。）],
    [d. 相对于另一参与者的运动而静止\
      （例：The tumbleweed passed the rock 中的 rock。）],
    [e. （不独立于事件而存在，或根本不存在）\
      （例：Kim built a house 中的 house。）]
  )
]

#ex(34)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.3em, align: (left + top, left + top),
    [1.], [如果参与者具有的受事性质多于施事性质，则标记为 #text("[−r]")。],
    [2.], [如果参与者具有的施事性质多于受事性质，则标记为 #text("[−o]")。],
    [3.], [如果参与者具有的性质数量相等，则标记为 #text("[−r]")。],
    [4.], [如果参与者既无施事性质也无受事性质，则标记为 #text("[−o]")。]
  )
]

Kibort 和 Zaenen 都没有直接处理格标记本身。Zaenen 把她的形式体系应用于不呈现格的荷兰语。Kibort 研究有格的斯拉夫语言和冰岛语，但她把格视为告知联结的一条信息，而不是需要解释的现象。相比之下，Schätzle (2018) 明确研究格，并结合 Kibort 的修订联结理论与 Zaenen 对原型角色的整合，分析冰岛语与格主语的历时轨迹，见第 7 节。

#subsec[小句语义]

原型角色概念原则上可以在词库内应用，以指称谓词的词汇语义。然而，诸如经历状态变化、作为增量题元或沿路径达到终点等性质，迄今已被牢固确立为由原型受事论元的语义与动词所描述事件的语义互动而产生（例如 Krifka 1992, Verkuyl 1993）。原型受事论元的量化性已被证明对确定事件的终结性至关重要；最近这种效应以尺度性来指称（Hay et al. 1999, Kennedy & Levin 2008）。(35) 中的 DCM 交替提供了芬兰语中这一现象的代表性例子（也回顾 Neidle 讨论的俄语关于量化性的属格交替，第 2 节）。当 'bear' 为宾格时，它确实经历状态变化（死亡），整个事件是终结性的。相反，当想要表达动作的预期终点未达成时，'bear' 以部分格出现。

#ex(35)[
  #text(style: "italic")[芬兰语]
  #grid(columns: (1.4em, auto, auto, auto), column-gutter: 0.8em, row-gutter: 0.15em, align: left,
    [a.], [Ammu-i-n], [karhu-n], [],
    [], [#text(size: 8.2pt)[shoot-pst-1sg]], [#text(size: 8.2pt)[bear-acc]], [],
    [b.], [Ammu-i-n], [karhu-a], [],
    [], [#text(size: 8.2pt)[shoot-pst-1sg]], [#text(size: 8.2pt)[bear-part]], []
  )
  #pad(left: 1.4em)[
    a. ‘我射中了一只/那只熊。’（Kiparsky 1998: 267）\
    b. ‘我朝一只/那只熊射击（熊没有死）。’（Kiparsky 1998: 267）
  ]
]

Ramchand (1997) 讨论了芬兰语数据以及 (36) 和 (37) 中的苏格兰盖尔语交替。她用有界性来分析这些差异。(36) 中的交替与 (35) 的芬兰语例子基本平行。(37) 中的交替呈现一种有趣的不同情况，但也可以用有界性分析：它表达想要某物（无界）与得到它（有界）之间的差别。

#ex(36)[
  #text(style: "italic")[苏格兰盖尔语]
  #grid(columns: (1.4em, auto, auto, auto, auto, auto, auto, auto), column-gutter: 0.45em, row-gutter: 0.15em, align: left,
    [a.], [tha], [Calum], [air], [na], [craobhan], [a], [ghearradh],
    [], [#text(size: 7.8pt)[be.prs]], [#text(size: 7.8pt)[Calum]], [#text(size: 7.8pt)[asp]], [#text(size: 7.8pt)[the]], [#text(size: 7.8pt)[trees.dir]], [#text(size: 7.8pt)[oagr]], [#text(size: 7.8pt)[cut.vn]],
    [b.], [tha], [Calum], [a’], [ghearradh], [nan], [craobhan], [],
    [], [#text(size: 7.8pt)[be.prs]], [#text(size: 7.8pt)[Calum]], [#text(size: 7.8pt)[asp]], [#text(size: 7.8pt)[cut.vn]], [#text(size: 7.8pt)[the]], [#text(size: 7.8pt)[trees.gen]], []
  )
  #pad(left: 1.4em)[
    a. ‘Calum 已经砍了那些树。’\
    b. ‘Calum 正在砍那些树（不一定已有树被砍下）。’
  ]
]

#ex(37)[
  #block(breakable: false)[
    #text(style: "italic")[苏格兰盖尔语]
    #grid(columns: (1.4em, auto, auto, auto, auto, auto, auto), column-gutter: 0.5em, row-gutter: 0.15em, align: left,
      [a.], [tha], [mi], [air], [am], [ball], [iarraidh],
      [], [#text(size: 7.8pt)[be.prs]], [#text(size: 7.8pt)[I]], [#text(size: 7.8pt)[asp]], [#text(size: 7.8pt)[the]], [#text(size: 7.8pt)[ball.dir]], [#text(size: 7.8pt)[want.vn]],
      [b.], [tha], [mi], [ag], [iarraidh], [a’bhuill], [],
      [], [#text(size: 7.8pt)[be.prs]], [#text(size: 7.8pt)[I]], [#text(size: 7.8pt)[asp]], [#text(size: 7.8pt)[want.vn]], [#text(size: 7.8pt)[the ball.gen]], []
    )
    #pad(left: 1.4em)[
      a. ‘我已经得到了球。’\
      b. ‘我要那个球。’
    ]
  ]
]

Ramchand (2008) 扩展并改进了她的分析，使事件被视为由三分结构构成：起始（init(iation)）子事件、过程（proc(ess)）子事件和结果（res(ult)）子事件。这种三分结构对比于大多数基于事件的联结路径中更常见的二分路径。例如，Jackendoff (1990) 假定基本的 cause-become（init-res）关系，并为活动动词（proc）留出空间，但并未把三种子事件类型结合进一个三分模板（概述见 Levin & Rappaport Hovav 2005）。Ramchand 证明她的系统适用于跨语言的多种不同现象，并已被 LFG 内的 Schätzle (2018) 和 Beck & Butt (2024) 采纳，如下一节所讨论。

#sec[一个综合理论]

本节首先介绍 Butt 和 King 在各种论文中发展出的格总体框架（第 7.1 节），然后第 7.2 节考察格与 Schätzle (2018) 和 Beck & Butt (2024) 发展的联结理论之间的关系。

#subsec[格的类型]

Butt & King (2003, 2004) 发展出一种格理论，容许四种基本类型：1）结构格；2）默认格；3）语义格；4）特异性格。这种分类与其他格理论显著不同，将在下面各小节通过例子较详细解释。特别是，Butt 和 King 的语义格概念在其他理论中常与特异性格混同，被归为奇特/固有格的一个类别。相反，Butt 和 King 主张为了有效理解格系统，需要把两种类型分开。Butt 和 King 还把结构格定义为仅由纯结构因素造成的格。他们系统中最常见的格标记类型是语义格，它表现出系统语义与结构因素的混合。至关重要的是，Butt 和 King 把分析围绕格交替（包括 DCM）的解释来组织，因此把他们的理论称为差合格理论（Differential Case Theory）或 DCT。Butt 和 King 主要用乌尔都语说明分析，但也包括格鲁吉亚语数据。

#subsubsec[语义格：结构与语义的混合]

乌尔都语有复杂的格标记系统。大多数格标记涉及结构与语义因素的混合，如 (38) 和 (39) 中的核心例子所示。显性格标记一般采取格附词形式（乌尔都语格标记发展的历史见 Butt & Ahmed Khan 2011），没有任何格标记则标注为主格（Mohanan 1994）。当动词形态为完成体时，(双)及物施事性动词要求作格，见 (38a) 对 (38b)。宾格 ko 与零形式主格参与 DOM，宾格表达特指性（Butt 1993），并且一般要求用于有生宾语，见 (38a,b) 对 (38c)。#footnote[乌尔都语/印地语的一致关系如下。动词只与一个主格（无标记）论元一致。如果 subj 无标记，动词与它一致（38b）；否则如果 obj 无标记，动词与 obj 一致（38a）。如果 subj 和 obj 都不能用于一致，动词默认为阳性单数形式，如 (38c)。综合讨论见 Mohanan (1994)，关于超越简单小句的动词一致信息见 Butt (2014) 及其中的参考文献。]

#ex(38)[
  #text(style: "italic")[乌尔都语]
  #grid(columns: (1.4em, auto, auto, auto, auto), column-gutter: 0.8em, row-gutter: 0.15em, align: left,
    [a.], [nadya=ne], [gaṛi], [cɑla-yi], [hɛ],
    [], [#text(size: 8.2pt)[Nadya.f.sg=erg]], [#text(size: 8.2pt)[car.f.sg.nom]], [#text(size: 8.2pt)[drive-pfv.f.sg]], [#text(size: 8.2pt)[be.prs.3.sg]],
    [b.], [nadya], [gaṛi], [cɑla-ti], [hɛ],
    [], [#text(size: 8.2pt)[Nadya.f.sg.nom]], [#text(size: 8.2pt)[car.f.sg.nom]], [#text(size: 8.2pt)[drive-ipfv.f.sg]], [#text(size: 8.2pt)[be.prs.3.sg]],
    [c.], [nadya=ne], [gaṛi=ko], [cɑla-ya], [hɛ],
    [], [#text(size: 8.2pt)[Nadya.f.sg=erg]], [#text(size: 8.2pt)[car.f.sg=acc]], [#text(size: 8.2pt)[drive-pfv.m.sg]], [#text(size: 8.2pt)[be.prs.3.sg]]
  )
  #pad(left: 1.4em)[
    a. ‘Nadya 开过一辆车。’\
    b. ‘Nadya 开（一辆）车。’\
    c. ‘Nadya 开过那辆车。’
  ]
]

乌尔都语的作格和宾格是结构性的，因为它们只能分别出现在主语和宾语上。然而，它们在语义上也受到约束：它们表达宾语指称性和生命性（宾格）以及主语施事性。后者由 (39) 说明：在非作格动词上出现作格会得到“故意”的解读，而当主语为主格时这种解读不存在。

#ex(39)[
  #text(style: "italic")[乌尔都语]
  #grid(columns: (1.4em, auto, auto, auto), column-gutter: 0.8em, row-gutter: 0.15em, align: left,
    [a.], [ram], [khãs-a], [],
    [], [#text(size: 8.2pt)[Ram.m.sg.nom]], [#text(size: 8.2pt)[cough-pfv.m.sg]], [],
    [b.], [ram=ne], [khãs-a], [],
    [], [#text(size: 8.2pt)[Ram.m.sg=erg]], [#text(size: 8.2pt)[cough-pfv.m.sg]], []
  )
  #pad(left: 1.4em)[
    a. ‘Ram 咳嗽了。’（Tuite et al. 1985: 264）\
    b. ‘Ram（故意）咳嗽了。’（Tuite et al. 1985: 264）
  ]
]

乌尔都语中大多数格标记表现出这种结构与语义性质的混合，在 DCT 中归入语义格类别。

Butt 和 King 通过本质上是词汇语义的格路径来建模语义格：他们把相关信息直接与格标记关联，同时指定该格标记相容的 gf 以及任何伴随的语义信息。(40) 中宾格的例子说明了这一点。

#ex(40)[
  #grid(columns: (auto,), row-gutter: 0.2em, align: left,
    [ko],
    [#box[$(arrow.t "case") = "acc"$]],
    [#box[$(("obj" thin arrow.t))$]],
    [#box[$(arrow.t "specificity") = +$]]
  )
]

Butt 和 King 的路径像 Nordlinger 的建构性格路径（第 4 节）一样使用由内而外功能指定，并与它有相似之处：格标记被认为以超出仅仅说明涉及何种格的信息，对小句整体分析作出贡献。#footnote[Butt & King (2003, 2004) 建立在 Butt & King (1991) 的初步提议之上，预示了 Nordlinger (1998) 关于建构性格的思想。] 然而，该路径超越建构性格，对动词词汇语义、格语义与结构格要求之间的互动提供了更完整的看法。

#subsubsec[结构格]

结构格的例子往往有限。在乌尔都语中，纯结构格的一个例子是 NP 内的属格，如 (41) 所示，取自 Bögel & Butt (2012)。

#ex(41)[
  #text(style: "italic")[乌尔都语]
  #grid(columns: (auto, auto), column-gutter: 0.8em, row-gutter: 0.15em, align: left,
    [pakıstan=ki], [hυkumɑt],
    [#text(size: 8.2pt)[Pakistan=gen.f.sg]], [#text(size: 8.2pt)[government.f.sg]]
  )
  #pad(left: 1.0em)[‘巴基斯坦的政府’]
]

NP 内的属格完全基于结构理由指派——没有与它相关的特殊语义。如早期 LFG 路径（第 2 节）一样，因此这类格仅基于 c-结构构型，通过适当 c-结构节点上的 f-结构标注来指派。基于 Bögel & Butt (2012) 的一个例子见 (42)。

#ex(42)[
  #ctreebox(ctree(spread: 1.35, (
    [NP],
    ([KPposs #linebreak() #text(size: 7.4pt)[(↑poss) = ↓]],
      ([NP #linebreak() #text(size: 7.4pt)[↑=↓]],
        ([N #linebreak() #text(size: 7.4pt)[↑=↓]],
          ([N #linebreak() #text(size: 7.4pt)[↑=↓] #linebreak() #text(style: "italic")[pakistan]],)
        )
      ),
      ([Kposs #linebreak() #text(size: 7.4pt)[(↓case) = gen]],
        ([ki],)
      )
    ),
    ([NP #linebreak() #text(size: 7.4pt)[↑=↓]],
      ([N #linebreak() #text(size: 7.4pt)[↑=↓] #linebreak() #text(style: "italic")[hυkumɑt]],)
    )
  )))
]

#subsubsec[重新评估奇特格]

Butt 和 King 的语义格类别把那些与系统语义意义相关的格标记模式，与需要规定（主要作为词汇条目一部分）的真正特异性格标记区分开来。与格是典型例子：它常被分析为奇特/固有/特异性格的实例，尽管可以被证明且非常系统地与某种语义意义相关（参见上文第 2 节和第 3 节的讨论）。

在乌尔都语中，与格也由附词 ko 实现。作为与格时，ko 可以出现在 (43) 的间接目标宾语上，也可以出现在 (44) 的体验者主语上。

#ex(43)[
  #text(style: "italic")[乌尔都语]
  #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.8em, row-gutter: 0.15em, align: left,
    [nadya=ne], [bılli=ko], [dud], [di-ya], [hɛ],
    [#text(size: 8.2pt)[Nadya.f=erg]], [#text(size: 8.2pt)[cat.f.sg=dat]], [#text(size: 8.2pt)[milk.m.nom]], [#text(size: 8.2pt)[give-pfv.m.sg]], [#text(size: 8.2pt)[be.prs.3.sg]]
  )
  #pad(left: 1.0em)[‘Nadya 把牛奶给了猫。’]
]

#ex(44)[
  #text(style: "italic")[乌尔都语]
  #grid(columns: (auto, auto, auto, auto), column-gutter: 0.8em, row-gutter: 0.15em, align: left,
    [nadya=ko], [ḍɑr], [lɑg-a], [],
    [#text(size: 8.2pt)[Nadya.f.sg=dat]], [#text(size: 8.2pt)[fear.m.sg.nom]], [#text(size: 8.2pt)[be attached-pfv.m.sg]], []
  )
  #pad(left: 1.0em)[‘Nadya 害怕。’（字面：恐惧附着在 Nadya 身上。）]
]

与格系统地与作格交替，以表达施事性的对比，其中与格表示施事性减弱，一般产生如 (44) 和 (45a) 的体验者语义，但也产生如 (46a) 的道义情态。

#ex(45)[
  #text(style: "italic")[乌尔都语]
  #grid(columns: (1.4em, auto, auto, auto, auto, auto), column-gutter: 0.7em, row-gutter: 0.15em, align: left,
    [a.], [nadya=ko], [kɑhani], [yad], [a-yi], [],
    [], [#text(size: 8.0pt)[Nadya.f.sg=dat]], [#text(size: 8.0pt)[story.f.sg.nom]], [#text(size: 8.0pt)[memory]], [#text(size: 8.0pt)[come-pfv.f.sg]], [],
    [b.], [nadya=ne], [kɑhani], [yad], [k-i], [],
    [], [#text(size: 8.0pt)[Nadya.f.sg=erg]], [#text(size: 8.0pt)[story.f.sg.nom]], [#text(size: 8.0pt)[memory]], [#text(size: 8.0pt)[do-pfv.f.sg]], []
  )
  #pad(left: 1.4em)[
    a. ‘Nadya 想起了那个故事。’\
    b. ‘Nadya（主动地）想起了那个故事。’
  ]
]

#ex(46)[
  #text(style: "italic")[乌尔都语]
  #grid(columns: (1.4em, auto, auto, auto, auto, auto), column-gutter: 0.7em, row-gutter: 0.15em, align: left,
    [a.], [nadya=ko], [zu], [ja-na], [hɛ], [],
    [], [#text(size: 8.0pt)[Nadya.f.sg=dat]], [#text(size: 8.0pt)[zoo.m.sg.obl]], [#text(size: 8.0pt)[go-inf.m.sg]], [#text(size: 8.0pt)[be.prs.3.sg]], [],
    [b.], [nadya=ne], [zu], [ja-na], [hɛ], [],
    [], [#text(size: 8.0pt)[Nadya.f.sg=erg]], [#text(size: 8.0pt)[zoo.m.sg.obl]], [#text(size: 8.0pt)[go-inf.m.sg]], [#text(size: 8.0pt)[be.prs.3.sg]], []
  )
  #pad(left: 1.4em)[
    a. ‘Nadya 得去/想去动物园。’\
    b. ‘Nadya 想去动物园。’
  ]
]

系统的与格—作格交替以及与情态的关联表明，这些格模式并非完全由动词词汇规定的固有语义造成，而是与格标记关联的信息对小句整体语义作出显著贡献。一般来说，与格标记目标论元，无论这些是接受者 (43) 还是体验者 (44)。在与格和作格的非常系统的交替中，与格表示施事性减弱。与格及其伴随的施事性减弱信号在乌尔都语情态表达中被更普遍地使用，乌尔都语/印地语情态词概述见 Bhatt et al. (2011)。因此乌尔都语与格 ko 在 DCT 中也被分析为语义格的实例。

#subsubsec[特异性格]

特异性格是找不到结构或语义类系统概括的那种格。这就是把特异性格与语义格和结构格区分开来的地方。特异性格实例通常源于历时发展，使格标记的最初理由变得不透明，或导致形态音位变化，使格标记本身发生变化并被重新分类。

乌尔都语中真正特异性标记的一个例子见 (47)。回顾一下，乌尔都语要求施事性及物完成体动词的主语带作格。然而，虽然 (47) 中的动词 'bring' 属于这一类别，其主语却是主格。

#ex(47)[
  #grid(columns: (auto, auto, auto, auto), column-gutter: 0.8em, row-gutter: 0.15em, align: left,
    [nadya], [kıtab], [la-yi], [],
    [#text(size: 8.2pt)[Nadya.f.sg.nom]], [#text(size: 8.2pt)[book.f.sg.nom]], [#text(size: 8.2pt)[bring-pfv.f.sg]], []
  )
  #pad(left: 1.0em)[‘Nadya 带来了一本书。’]
]

没有其他直接是施事性及物动词的动词表现出这种行为，因此这个例外的特异性主格必须作为 la 'bring' 词汇条目的一部分加以规定。另一个例外动词是 bol 'speak'，它是非作格动词，因此在完成体中应允许作格主语，但并不如此。

#subsubsec[默认格]

最后，Butt 和 King 还提供默认格标记。当 NP 尚未通过语法的某一部分（词库、句法）规定格特征时，就出现默认格标记。在要求所有 NP 都带格标记的语言中，这类 NP 获得默认格。在乌尔都语中，默认格是音系上为零的主格，它只能出现在主语和宾语上。默认格可通过 c-结构上 NP 节点功能标注中的良构性陈述来保证，如 (48) 所示。

#ex(48)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.28em, align: (left + top, left + top),
    [1.], [良构性原则：NP: (↑case)],
    [2.], [默认：(↑subj case)=nom],
    [3.], [默认：(↑obj case)=nom]
  )
]

这些规则约束每个 NP 与一个格特征关联，并确保在没有其他规定时主语和宾语被指派主格。基本上，这些标注检查是否实现了格特征。如果没有，则默认指派主格。这种 if-then 式的功能标注实现比 (48) 所示的略为复杂，这里为说明而保持简单。完整实现可在乌尔都语 ParGram 语法中找到（Butt & King 2002, Bögel et al. 2009）。

#subsec[基于事件的联结]

第 7.1 节关于必须解释的格类型的理论没有参照联结。然而，显然也需要一种联结理论，因为它决定动词的事件语义如何体现在句法配价和格标记上。我们在第 6 节看到，为了理解 DCM 模式（例如终结性或更一般的有界性/尺度性），需要基于事件的路径。基于事件的路径也是 Dowty 的原型角色或 Van Valin 的宏观角色背后普遍接受的观念的基础，因为典型施事/受事性质是根据参与者如何与所描述事件相关联来定义的（状态变化正在发生，一个参与者相对于另一个参与者静止，等等）。

基于事件的联结路径很常见（例如 Jackendoff 1990, Van Valin & LaPolla 1997, Rappaport Hovav & Levin 1998, Croft 2012，概述见 Levin & Rappaport Hovav 2005），但在 LFG 内只在部分联结路径中被使用。这要么通过纳入原型角色概念间接发生，要么像 Butt (1995) 那样明确改编 Jackendoff 的词汇—概念结构。

Kibort 对映射理论的修订版通过把论元位置与语义内容分离，并制定参照语义的新映射原则，改进了 LFG 内经典映射版本（Kibort 2014）。然而，语义原则只是偶尔且相对间接地被使用。

Schätzle (2018) 基于 Kibort 的修订映射理论，但在若干维度上明确引入语义信息。重要的是，她采纳 Ramchand (2008) 把事件分为三类子事件的三分法：init(iation)、proc(ess)、res(ult)。这一事件语义维度用于推导原型角色性质，后者反过来用于确定论元位置与 gf 之间的联结。Schätzle 还整合了图形/背景维度。这是为了公正对待与格相关的信息结构效应。不过，她不需要 Dalrymple & Nikolaeva (2011) 发展出的成熟信息结构表示，而是采纳 Talmy (1978) 最早发展的基本图形/背景区分。

Schätzle 的基本系统在下面通过 (49) 的冰岛语例子说明，该例取自 Beck & Butt (2024)，代表 Schätzle (2018) 原文的修订版。

#ex(49)[
  #grid(columns: (auto, auto, auto, auto, auto, auto), column-gutter: 0.6em, row-gutter: 0.15em, align: left,
    [Gunnar], [fann], [seint], [hrossin], [um], [daginn],
    [#text(size: 8.0pt)[Gunnar.nom]], [#text(size: 8.0pt)[find.pst.3sg]], [#text(size: 8.0pt)[late]], [#text(size: 8.0pt)[horse.pl.def.acc]], [#text(size: 8.0pt)[during]], [#text(size: 8.0pt)[day.def.acc]]
  )
  #pad(left: 1.0em)[
    ‘Gunnar 在白天很晚的时候找到了那些马。’\
    #text(size: 8.2pt)[(IcePaHC, 1400.GUNNAR.NAR-SAG,.281)]
  ]
  #v(0.25em)
  #linkcfg(([起始#text(size:7pt)[ init]], [过程#text(size:7pt)[ proc]], [结果#text(size:7pt)[ res]], [述题#text(size:7pt)[ rh]]),
    [find #h(0.3em)〈 #box[$x_("Gunnar")$] #h(1.0em) #box[$x_("horses")$] 〉],
    [图形 FIGURE #linebreak() P-A:\*\*\*, P-P:\* #linebreak() SUBJ],
    [背景 GROUND #linebreak() P-P:\*\* #linebreak() OBJ],
    [主格], [宾格])
]

这里的主要谓词是 finna 'find'，表达一个动态事件。事件由事件起始、事件发生的过程和结果组成。事件的起始者是 'Gunnar'，因此这一角色联结到 init 子事件。起始者也是事件展开过程中涉及的参与者，因此也联结到 proc 子事件。'horses' 论元联结到结果子事件，因为找到马代表事件的成功顶点。作为一个有感知的起始者同时又是小句的图形，Gunnar 因此获得三个原型施事（P-A）性质（感知、init、图形）。作为过程的受事者，Gunnar 获得一个原型受事（P-P）性质（原型角色性质的出现和数量由特征 P-A 和 P-P 上的“\*”数目表示）。'horses' 论元是背景和结果承受者，因此获得两个原型受事性质而没有原型施事性质。原型施事性质最多的参与者联结到 subj，剩下的马联结到 obj。此时 subj 和 obj 上的格标记是默认格的实例：在没有任何其他规定时，主语为主格，宾语为宾格。

Schätzle (2018) 主要关注考察冰岛语中与格主语出现的历时增长。运用语料库语言学方法，她确定原中动形式词汇化为体验者动词是冰岛语与格主语使用增加的主要原因之一。(49) 中出现的动词 finna 'find' 就是经历了这种词汇化的动词之一。在冰岛语历史中，它通过带中动语素 -st 的中动构形被重新分析为状态体验者和提升谓词，并逐渐表示 'find, feel, think, seem'。

Schätzle (2018) 表明这种重新分析过程可以理解为一种处所倒置。这一假定的历时变化有几个步骤。首先，考虑 (49) 例子中动版本的联结配置，如 (50) 所示。在中动构形下，finna 变为 finna-st，意为 'be found, meet'，并且为联结目的而言起始子事件缺席。中动述谓本质上描述一个结果，即发现了马。

#ex(50)[
  #linkcfg(([起始#text(size:7pt)[ init]], [过程#text(size:7pt)[ proc]], [结果#text(size:7pt)[ res]], [述题#text(size:7pt)[ rh (loc)]]),
    [#box[$"find"_"middle"$] #h(0.3em)〈 #box[$x_("horses")$] #h(1.0em) #box[$x_("lake")$] 〉],
    [图形 FIGURE #linebreak() P-A:\*, P-P:\* #linebreak() SUBJ],
    [背景 GROUND #linebreak() P-P:\* #linebreak() OBL],
    [主格], [与格])
]

Schätzle 还采纳 Ramchand (2008) 的述题（rh(eme)）概念。述题充当修改核心述谓的补足语槽位。在 (50) 中，这个述题槽位由处所 'at the lake' 占据。述题一般与图形角色不相容：它们提供背景论元。因此在 (50) 中 'horses' 充当图形，获得一个原型施事性质。该论元联结到结果子事件，产生一个原型受事性质。因此马的原型施事性质（一个）多于湖（零个），所以马联结到 subj。述题也是处所，这一配置产生联接到 obl。subj 默认为主格，obl 标以冰岛语空间与格。

(50) 中的配置事实上非常类似于直截了当的状态述谓，后者也是 'find' 中动形式的一种可能解释。在这种情况下，它大致表示 'be situated/located'。Schätzle 假定在这种情况下，原结果参与者被解释为状态持有者。在 Ramchand 的系统中，状态持有者联结到 init 子事件。如 (51) 所示，整体联结配置及伴随的格标记没有变化，但事件语义解释发生变化：(51) 显示状态述谓，而不是动态事件的结果部分。

#ex(51)[
  #linkcfg(([起始（持有者）#text(size:7pt)[ init (holder)]], [过程], [结果], [述题#text(size:7pt)[ rh]]),
    [#box[$"find"_"middle"$ #text("(stative)")] #h(0.3em)〈 #box[$x_("horses")$] #h(1.0em) #box[$x_("lake")$] 〉],
    [图形 FIGURE #linebreak() P-A:\*, P-P:\* #linebreak() SUBJ],
    [背景 GROUND #linebreak() P-P:\* #linebreak() OBL],
    [主格], [与格])
]

Schätzle 假定随着时间推移，这种通过中动构形的状态述谓导致 (52) 中的词汇化体验者谓词，其中 finna 表示 'feel'。这些体验者谓词共时上具有与格 subj，Schätzle 提出与格 subj 是当背景论元为有感知时发生的联结关系翻转的结果，如 (52) 中的联结配置所示。第一个配置对应于 'The night was found at him' 的字面处所解读，并显示与 (51) 相同的关系，只是背景为有感知的。但这个微小差异导致两个事件参与者之间原型角色性质平均分配。结合跨语言偏好有感知参与者被解释为图形而非背景，这导致不稳定的联结配置。

#ex(52)[
  #text(style: "italic")[冰岛语]
  #grid(columns: (auto, auto, auto, auto), column-gutter: 0.6em, row-gutter: 0.15em, align: left,
    [og], [fannst], [honum], [nótt.],
    [#text(size: 8.0pt)[and]], [#text(size: 8.0pt)[feel.pst.mid.3sg]], [#text(size: 8.0pt)[he.dat]], [#text(size: 8.0pt)[night.nom]]
  )
  #pad(left: 1.0em)[
    ‘于是他感觉到了那个夜晚。’\
    #text(size: 8.2pt)[(IcePaHC, 1861.ORRUSTA.NAR-FIC,.1670)]
  ]
  #v(0.3em)
  #linkcfg(([起始（持有者）#text(size:7pt)[ init (holder)]], [过程], [结果], [述题#text(size:7pt)[ rh]]),
    [#box[$"find"_"middle"$] #h(0.3em)〈 #box[$x_("night")$] #h(1.0em) #box[$x_("he")$] 〉],
    [图形 FIGURE #linebreak() P-A:\*, P-P:\* #linebreak() SUBJ],
    [背景 GROUND #linebreak() P-A:\*, P-P:\* #linebreak() OBL],
    [主格], [与格])
  #v(0.45em)
  #linkcfg(([起始（持有者）#text(size:7pt)[ init (holder)]], [过程], [结果], [述题#text(size:7pt)[ rh]]),
    [feel #h(0.3em)〈 #box[$x_("he")$] #h(1.0em) #box[$x_("night")$] 〉],
    [图形 FIGURE #linebreak() P-A:\*\*, P-P:\* #linebreak() SUBJ],
    [背景 GROUND #linebreak() P-P:\* #linebreak() OBJ],
    [与格], [主格])
]

这种不稳定的联结配置可以通过翻转图形/背景关系，并把有感知论元与状态持有者关联来解决，如下方联结配置所示。通过这一简单的配置变化，有感知论元现在获得两个原型施事性质（图形和感知）以及作为状态持有者的一个原型受事性质。另一个论元作为背景只获得一个原型受事性质。总体效果是有感知论元现在联结到 subj，另一个（非空间）论元联结到 obj。原空间与格标记保留在新铸就的 subj 上，并汇入该语言中与格体验者主语的一般模式。

Beck & Butt (2024) 使用相同的处所倒置分析来解释印度—雅利安语中的与格主语模式。他们的路径也解释了 Asudeh (2001) 和本章第 5 节讨论的马拉地语可选与格主语。在 Beck 和 Butt 的解释中，观察到的可选性被归因于 (52) 上半部分所示类型的不稳定联结配置。这导致一种可选性，随着时间推移缓慢地以 (52) 下半部分所示的与格主语格局为解决方案。Deo (2003) 表明这正是马拉地语中正在发生的变化，逐个动词类别、逐个动词地发生。

总体而言，在这种基于事件的联结路径中，格与某些联结配置相匹配。例如在冰岛语和马拉地语中，如 (52) 下方联结配置中的状态持有者必须系统地与格相关联，这表达体验者语义。

#sec[小结]

本章综述了 LFG 的格工作，从一些最早的 LFG 论文到一些最新的发展。LFG 视角，特别是关于冰岛语的视角，在确立结构格与词汇规定格之间的基本区分方面起了重要作用，后者也被称为“奇特”格。后来的工作通过制定映射理论，使谓词论元与 gf 之间的关系建立在更系统的基础上。格一直与映射相关，但并未整合进理论本身。Schätzle (2018) 和 Beck & Butt (2024) 发展的基于事件的联结提供了一种更自然的方式整合格信息，同时也建立在 Kibort 的修订映射理论之上，并允许整合原型角色性质。多年来，在 LFG 内已以多种方式尝试把这类原型角色性质整合进格与联结的解释，特别是在 OT-LFG 内的工作中。

Butt 和 King 制定了一种格理论，区分四种格类型：1）结构格，2）默认格，3）语义上可概括的格，4）特异性格。他们的语义格概念主要适用于动词的核心论元，并包括对差合格标记（包括情态）的解释。格标记被认为拥有自己的词汇条目，并与句法和语义信息相关联，这些信息对小句的整体句法和语义分析作出贡献。这与 Nordlinger 的建构性格思想一致，后者还可以解释格堆叠。

本章没有包括 LFG 与其他理论的比较。就联结而言，LFG 采用一种独特的版本，但联结的本质及其背后的洞见与其他关于词汇语义与句法接口的理论有很多共同之处。OT-LFG 的格路径同样如此，它直接建立在主流 OT 洞见和提议之上。然而，据我所知，建构性格的思想以及不同类型格之间的四分法是 LFG 独有的。

#sec[缩写]

除《莱比锡标注规范》中的缩写外，本章使用以下缩写。

#grid(columns: (auto, 1fr, auto, 1fr), column-gutter: 1.0em, row-gutter: 0.32em, align: (left + top, left + top, left + top, left + top),
  [a], [施事], [asp], [体标记],
  [dir], [方向], [I], [类 I],
  [mid], [中动], [mod], [情态],
  [o], [宾语], [oagr], [宾语一致],
  [part], [部分格], [pron], [代词],
  [prop], [所有格], [vn], [动词性名词]
)

#refhead()

#refitem[Aissen, Judith L. 1999. Markedness and subject choice in optimality theory. Natural Language & Linguistic Theory 17(4). 673–711. DOI: 10.1023/A:1006335629372.]

#refitem[Aissen, Judith L. 2003. Differential object marking: Iconicity vs. economy. Natural Language & Linguistic Theory 21. 435–483. DOI: 10.1023/A:1024109008573.]

#refitem[Alsina, Alex. 1996. The role of argument structure in grammar: Evidence from Romance (CSLI Lecture Notes). Stanford: CSLI Publications.]

#refitem[Alsina, Alex & Smita Joshi. 1991. Parameters in causative constructions. In Lise M. Dobrin, Lynn Nichols & Rosa M. Rodriguez (eds.), Papers from the 27th regional meeting of the Chicago Linguistic Society, 1–16.]

#refitem[Alsina, Alex & Sam A. Mchombo. 1993. Object asymmetries and the Chicheŵa applicative construction. In Sam A. Mchombo (ed.), Theoretical aspects of Bantu grammar 1, 17–45. Stanford: CSLI Publications.]

#refitem[Andrews, Avery D. 1976. The VP-complement analysis in Modern Icelandic. In Alan Ford, John Reighard & Rajendra Singh (eds.), Proceedings of the 6th annual meeting of the North Eastern Linguistic Society, 165–185. Reprinted with revisions in Maling & Zaenen (1990).]

#refitem[Andrews, Avery D. 1982. The representation of case in Modern Icelandic. In Joan Bresnan (ed.), The mental representation of grammatical relations, 427–503. Cambridge, MA: The MIT Press.]

#refitem[Andrews, Avery D. 1996. Semantic case-stacking and inside-out unification. Australian Journal of Linguistics 16(1). 1–55. DOI: 10.1080/07268609608599530.]

#refitem[Asudeh, Ash. 2001. Linking, optionality, and ambiguity in Marathi. In Peter Sells (ed.), Formal and empirical issues in Optimality Theoretic Syntax, 257–312. Stanford: CSLI Publications.]

#refitem[Asudeh, Ash. 2023. Glue semantics. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 651–697. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185964.]

#refitem[Baker, Mark C. 2015. Case: Its principles and its parameters (Cambridge Studies in Linguistics). Cambridge, UK: Cambridge University Press. DOI: 10.1017/CBO9781107295186.]

#refitem[Baker, Mark C. & Jonathan David Bobaljik. 2017. On inherent and dependent theories of ergative case. In Jessica Coon, Diane Massam & Lisa Travis (eds.), The Oxford Handbook of Ergativity, 111–134. Oxford: Oxford University Press. DOI: 10.1093/oxfordhb/9780198739371.013.5.]

#refitem[Beck, Christin & Miriam Butt. 2024. The rise of dative subjects: Relative prominence in event structure. In Christina Sevdali, Dionysios Mertyris & Elena Anagnostopoulou (eds.), The place of case in grammar. Oxford: Oxford University Press.]

#refitem[Belyaev, Oleg. 2023. Core concepts of LFG. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 23–96. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185936.]

#refitem[Bhatt, Rajesh, Tina Bögel, Miriam Butt, Annette Hautli & Sebastian Sulger. 2011. Urdu-Hindi modals. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’11 conference, 47–67. Stanford: CSLI Publications.]

#refitem[Blake, Barry J. 2001. Case. 2nd edn. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9781139164894.]

#refitem[Blutner, Reinhard. 2000. Some aspects of optimality in natural language interpretation. Journal of Semantics 17(3). 189–216. DOI: 10.1093/jos/17.3.189.]

#refitem[Bobaljik, Jonathan David & Susi Wurmbrand. 2008. Case in GB/Minimalism. In Andrej L. Malchukov & Andrew Spencer (eds.), The Oxford Handbook of Case, 44–58. Oxford: Oxford University Press. DOI: 10.1093/oxfordhb/9780199206476.013.0004.]

#refitem[Boersma, Paul. 2000. Learning a grammar in functional phonology. In Joost Dekkers, Frank van der Leeuw & Jeroen van de Weijer (eds.), Optimality Theory: Phonology, syntax, and acquisition, 465–523. Oxford: Oxford University Press.]

#refitem[Bögel, Tina & Miriam Butt. 2012. Possessive clitics and ezafe in Urdu. In Kersti Börjars, David Denison & Alan Scott (eds.), Morphosyntactic categories and the expression of possession (Linguistik Aktuell/Linguistics Today 199), 291–322. Amsterdam: John Benjamins. DOI: 10.1075/la.199.11bog.]

#refitem[Bögel, Tina, Miriam Butt, Ronald M. Kaplan, Tracy Holloway King & John T. III Maxwell. 2009. Prosodic phonology in LFG: A new proposal. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’09 conference, 146–166. Stanford: CSLI Publications.]

#refitem[Böhtlingk, Otto. 1839–1840. Pâṇinis grammatik. Delhi: Motilal Banarsidass. Republished in 1998.]

#refitem[Bresnan, Joan (ed.). 1982. The mental representation of grammatical relations. Cambridge, MA: The MIT Press.]

#refitem[Bresnan, Joan. 2000. Optimal syntax. In Joost Dekkers, Frank van der Leeuw & Jeroen van de Weijer (eds.), Optimality Theory: Phonology, syntax, and acquisition, 334–385. Oxford: Oxford University Press.]

#refitem[Bresnan, Joan. 2001. Lexical-Functional Syntax. Oxford: Blackwell.]

#refitem[Bresnan, Joan & Jonni M. Kanerva. 1989. Locative inversion in Chicheŵa: A case study of factorization in grammar. Linguistic Inquiry 20(1). 1–50.]

#refitem[Bresnan, Joan & Lioba Moshi. 1990. Object asymmetries in comparative Bantu syntax. Linguistic Inquiry 21. 147–186.]

#refitem[Bresnan, Joan & Annie Zaenen. 1990. Deep unaccusativity in LFG. In Katazyna Dziwirek, Patrick Farrell & Errapel Mejías-Bikandi (eds.), Grammatical relations: A cross-theoretical perspective, 45–57. Stanford: CSLI Publications.]

#refitem[Butt, Miriam. 1993. Object specificity and agreement in Hindi/Urdu. In Papers from the 29th regional meeting of the Chicago Linguistic Society, vol. 1, 80–103.]

#refitem[Butt, Miriam. 1995. The structure of complex predicates in Urdu (Dissertations in Linguistics). Stanford: CSLI Publications.]

#refitem[Butt, Miriam. 2000. Review of Constructive Case: Evidence from Australian languages by Rachel Nordlinger, CSLI Publications. Linguistic Typology 4(1). 143–156.]

#refitem[Butt, Miriam. 2006. Theories of case. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9781139164696.]

#refitem[Butt, Miriam. 2008. Case in Lexical-Functional Grammar. In Andrej Malchukov & Andrew Spencer (eds.), The Oxford handbook of case, 59–71. Oxford: Oxford University Press. DOI: 10.1093/oxfordhb/9780199206476.013.0005.]

#refitem[Butt, Miriam. 2014. Control vs. complex predication: Identifying non-finite complements. Natural Language & Linguistic Theory 32. 165–190. DOI: 10.1007/s11049-013-9217-5.]

#refitem[Butt, Miriam & Tafseer Ahmed Khan. 2011. The redevelopment of Indo-Aryan case systems from a lexical semantic perspective. Morphology 21(3). 545–572.]

#refitem[Butt, Miriam & Tracy Holloway King. 1991. Semantic case in Urdu. In Lise M. Dobrin, Lynn Nichols & Rosa M. Rodriguez (eds.), Papers from the 27th regional meeting of the Chicago Linguistic Society, 31–45.]

#refitem[Butt, Miriam & Tracy Holloway King. 2002. Urdu and the Parallel Grammar project. In N. Calzolari, K.-S. Choi, A. Kawtrakul, A. Lenci & T. Takenobu (eds.), Proceedings of the 3rd workshop on Asian Language Resources and International Standardization, 19th International Conference on Computational Linguistics (COLING ’02), 39–45. DOI: 10.3115/1118759.1118762.]

#refitem[Butt, Miriam & Tracy Holloway King. 2003. Case systems: Beyond structural distinctions. In Ellen Brandner & Heike Zinsmeister (eds.), New perspectives on case theory, 53–87. Stanford: CSLI Publications.]

#refitem[Butt, Miriam & Tracy Holloway King. 2004. The status of case. In Veneeta Dayal & Anoop Mahajan (eds.), Clause structure in South Asian languages. Berlin: Springer Verlag. DOI: 10.1007/978-1-4020-2719-2.]

#refitem[Butt, Miriam & Tracy Holloway King (eds.). 2006 [1983]. Lexical semantics in LFG. Stanford: CSLI Publications.]

#refitem[Butt, Miriam, Tracy Holloway King, María-Eugenia Niño & Frédérique Segond. 1999. A grammar writer’s cookbook. Stanford: CSLI Publications.]

#refitem[Chomsky, Noam. 1970. Remarks on nominalization. In Roderick A. Jacobs & Peter S. Rosenbaum (eds.), Readings in English transformational grammar, 184–221. Waltham, MA: Ginn.]

#refitem[Croft, William. 2012. Verbs: Aspect and causal structure. Oxford: Oxford University Press. DOI: 10.1093/acprof:oso/9780199248582.001.0001.]

#refitem[Crouch, Richard, Mary Dalrymple, Ronald M. Kaplan, Tracy Holloway King, John T. III Maxwell & Paula S. Newman. 2011. XLE Documentation. Xerox Palo Alto Research Center. Palo Alto, CA. https://ling.sprachwiss.uni-konstanz.de/pages/xle/doc/xle\_toc.html.]

#refitem[Dalrymple, Mary. 1993. The syntax of anaphoric binding. Stanford: CSLI Publications.]

#refitem[Dalrymple, Mary. 2001. Lexical Functional Grammar (Syntax and Semantics 34). New York: Academic Press. DOI: 10.1163/9781849500104.]

#refitem[Dalrymple, Mary. 2015. Morphology in the LFG architecture. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’15 conference, 64–83. Stanford: CSLI Publications.]

#refitem[Dalrymple, Mary & Irina Nikolaeva. 2011. Objects and information structure (Cambridge Studies in Linguistics). Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511993473.]

#refitem[Dekker, Paul & Rob von Rooy. 2000. Bi-directional optimality theory: An application of game theory. Journal of Semantics 17(3). 217–242. DOI: 10.1093/jos/17.3.217.]

#refitem[Dench, Alan. 1995. Martuthunira: A language of the Pilbara Region of Western Australia. Canberra: Pacific Linguistics.]

#refitem[Deo, Ashwini. 2003. Valency change and case marking: Marathi dative experiencers. Handout from PIONEER Workshop on ‘Case, Valency and Transitivity’.]

#refitem[Deo, Ashwini & Devyani Sharma. 2006. Typological variation in the ergative morphology of Indo-Aryan languages. Linguistic Typology 10(3). DOI: 10.1515/lingty.2006.012.]

#refitem[Donohue, Cathryn. 2004. Morphology matters: Case licensing in Basque. Stanford: Stanford University. (Doctoral dissertation).]

#refitem[Donohue, Cathryn. 2020. Optimal case marking in Fore. Oceanic Linguistics 56(1/2). 91–115. DOI: 10.1353/ol.2020.0007.]

#refitem[Dowty, David R. 1991. Thematic proto-roles and argument selection. Language 67. 547–619. DOI: 10.2307/415037.]

#refitem[Enç, Mürvet. 1991. The semantics of specificity. Linguistic Inquiry 22(1). 1–25.]

#refitem[Findlay, Jamie Y., Roxanne Taylor & Anna Kibort. 2023. Argument structure and mapping theory. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 699–778. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185966.]

#refitem[Grimshaw, Jane. 1990. Argument structure. Cambridge, MA: The MIT Press.]

#refitem[Grimshaw, Jane. 1997. Projection, heads, and optimality. Linguistic Inquiry 28. 373–422.]

#refitem[Gruber, Jeffrey S. 1965. Studies in lexical relations. Cambridge, MA: Massachusetts Institute of Technology. (Doctoral dissertation).]

#refitem[Hay, Jennifer, Chris Kennedy & Beth Levin. 1999. Scalar structure underlies telicity in ‘degree achievements’. In Tanya Matthews & Devon Strolovitch (eds.), Proceedings from Semantics and Linguistic Theory IX, 127–144. DOI: 10.3765/salt.v9i0.2833.]

#refitem[Jackendoff, Ray. 1990. Semantic structures. Cambridge, MA: The MIT Press.]

#refitem[Jakobson, Roman. 1936. Beiträge zur allgemeinen Kasuslehre: Gesamtbedeutungen der russischen Kasus. Travaux du Cercle Linguistique de Prague 6. 240–288. Reprinted in 1966 in Eric P. Hamp, Fred W. Householder and Robert Austerlitz (eds.), Readings in Linguistics II, 51–89. Chicago: The University of Chicago Press.]

#refitem[Joshi, Smita. 1993. Selection of grammatical and logical functions in Marathi. Stanford: Stanford University. (Doctoral dissertation).]

#refitem[Kager, René. 1999. Optimality Theory. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511812408.]

#refitem[Kennedy, Christopher & Beth Levin. 2008. Measure of change: The adjectival core of degree achievements. In Louise McNally & Chris Kennedy (eds.), Adjectives and adverbs: Syntax, semantics and discourse, 156–182. Oxford: Oxford University Press.]

#refitem[Kibort, Anna. 2007. Extending the applicability of Lexical Mapping Theory. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’07 conference, 250–270. Stanford: CSLI Publications.]

#refitem[Kibort, Anna. 2013. Objects and lexical mapping theory. Presented at the 18th International Lexical Functional Grammar Conference, University of Debrecen. Extended abstract available at https://csli-publications.stanford.edu/LFG/18/abstracts/lfg13abs-kibort.html.]

#refitem[Kibort, Anna. 2014. Mapping out a construction inventory with (Lexical) Mapping Theory. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’14 conference, 262–282. Stanford: CSLI Publications.]

#refitem[Kibort, Anna & Joan Maling. 2015. Modelling the syntactic ambiguity of the active vs. passive impersonal in LFG. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’15 conference, 145–165. Stanford: CSLI Publications.]

#refitem[Kiparsky, Paul. 1998. Partitive case and aspect. In Miriam Butt & Wilhelm Geuder (eds.), The projection of arguments: Lexical and compositional factors, 265–307. Stanford: CSLI Publications.]

#refitem[Krifka, Manfred. 1992. Thematic relations as links between nominal reference and temporal constitution. In Ivan A. Sag & Anna Szabolcsi (eds.), Lexical matters, 29–53. Stanford: CSLI Publications.]

#refitem[Kuhn, Jonas. 2023. LFG, Optimality Theory and learnability of languages. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 961–1032. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185980.]

#refitem[Landau, Idan. 2010. The locative syntax of experiencers. Cambridge, MA: The MIT Press.]

#refitem[Lee, Hanjung. 2001a. Markedness and word order freezing. In Peter Sells (ed.), Formal and empirical issues in Optimality Theoretic Syntax, 63–128. Stanford: CSLI Publications.]

#refitem[Lee, Hanjung. 2001b. Optimization in argument expression and interpretation: A unified approach. Stanford: Stanford University. (Doctoral dissertation).]

#refitem[Legendre, Géraldine, Jane Grimshaw & Sten Vikner (eds.). 2000. Optimality-Theoretic Syntax. Cambridge, MA: The MIT Press. DOI: 10.7551/mitpress/5161.001.0001.]

#refitem[Levin, Beth. 1993. English verb classes and alternations. Chicago: University of Chicago Press.]

#refitem[Levin, Beth & Malka Rappaport Hovav. 2005. Argument realization (Research Surveys in Linguistics). Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511610479.]

#refitem[Levin, Lori S. 1987. Toward a linking theory of relation changing rules in LFG. Tech. rep. CSLI-87-115. Stanford: Stanford University.]

#refitem[Levin, Lori S., Malka Rappaport & Annie Zaenen (eds.). 1983. Papers in Lexical-Functional Grammar. Bloomington, IN: Indiana University Linguistics Club.]

#refitem[Maling, Joan & Annie Zaenen (eds.). 1990. Modern Icelandic syntax (Syntax and Semantics 24). San Diego, CA: Academic Press. DOI: 10.1163/9789004373235.]

#refitem[Marantz, Alec. 2000. Case and licensing. In Eric J. Reuland (ed.), Arguments and case: Explaining Burzio’s Generalization, 11–30. Amsterdam: John Benjamins. DOI: 10.1075/la.34.04mar.]

#refitem[Mohanan, K. P. 1982. Grammatical relations and clause structure in Malayalam. In Joan Bresnan (ed.), The mental representation of grammatical relations, 504–589. Cambridge, MA: The MIT Press.]

#refitem[Mohanan, Tara. 1994. Argument structure in Hindi (Dissertations in Linguistics). Stanford: CSLI Publications.]

#refitem[Neidle, Carol. 1982. Case agreement in Russian. In Joan Bresnan (ed.), The mental representation of grammatical relations, 391–426. Cambridge, MA: The MIT Press.]

#refitem[Nordlinger, Rachel. 1998. Constructive case: Evidence from Australian languages. Stanford: CSLI Publications.]

#refitem[Nordlinger, Rachel. 2000. Australian case systems: Towards a constructive solution. In Miriam Butt & Tracy Holloway King (eds.), Argument realization, 41–72. Stanford: CSLI Publications.]

#refitem[Ostler, Nicholas. 1979. Case linking: A theory of case and verb diathesis, applied to Classical Sanskrit. Cambridge, MA: Massachusetts Institute of Technology. (Doctoral dissertation).]

#refitem[Prince, Alan & Paul Smolensky. 1993. Optimality Theory: Constraint interaction in Generative Grammar. Tech. rep. 2. New Brunswick, NJ: Rutgers University Center for Cognitive Science. Published as Prince & Smolensky (2004).]

#refitem[Prince, Alan & Paul Smolensky. 2004. Optimality theory: Constraint interaction in Generative Grammar. Oxford/Malden: Blackwell. DOI: 10.1002/9780470759400.]

#refitem[Ramchand, Gillian. 1997. Aspect and predication. Oxford: Oxford University Press.]

#refitem[Ramchand, Gillian. 2008. Verb meaning and the lexicon: A first phase syntax. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511486319.]

#refitem[Rappaport, Malka. 2006 [1983]. On the nature of derived nominals. In Miriam Butt & Tracy Holloway King (eds.), Lexical semantics in LFG, 121–148. Stanford: CSLI Publications. Originally published as Levin, Rappaport & Zaenen (1983: 113–142).]

#refitem[Rappaport Hovav, Malka & Beth Levin. 1998. Building verb meanings. In Miriam Butt & Wilhelm Geuder (eds.), The projection of arguments: Lexical and compositional factors, 97–134. Stanford: CSLI Publications.]

#refitem[Schätzle, Christin. 2018. Dative subjects: Historical change visualized. Konstanz: University of Konstanz. (Doctoral dissertation).]

#refitem[Silverstein, Michael. 1976. Hierarchy of features and ergativity. In R. M. W. Dixon (ed.), Grammatical categories in Australian languages. Australian Institute of Aboriginal Studies.]

#refitem[Svenonius, Peter. 2002. Icelandic case and the structure of events. Journal of Comparative Germanic Linguistics 5. 197–225.]

#refitem[Talmy, Leonard. 1978. Figure and ground in complex sentences. In Joseph H. Greenberg (ed.), Universals of human language, vol. 4, 625–649. Stanford: Stanford University Press.]

#refitem[Tuite, Kevin J., Asif Agha & Randolph Graczyk. 1985. Agentivity, transitivity, and the question of active typology. In William H. Eilfort, Paul D. Kroeber & Karen L. Peterson (eds.), Papers from the 21st regional meeting of the Chicago Linguistic Society: Parasession on causatives and agentivity, 252–270.]

#refitem[Van Valin, Robert, Jr. 1991. Another look at Icelandic case marking and grammatical relations. Natural Language & Linguistic Theory 9. 145–194. DOI: 10.1007/bf00133328.]

#refitem[Van Valin, Robert, Jr. & Randy J. LaPolla. 1997. Syntax: Structure, meaning, and function. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9781139166799.]

#refitem[Verkuyl, Henk. 1993. A theory of aspectuality. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511597848.]

#refitem[Woolford, Ellen. 2001. Case patterns. In Géraldine Legendre, Jane Grimshaw & Sten Vikner (eds.), Optimality-Theoretic Syntax, 509–543. Cambridge, MA: The MIT Press.]

#refitem[Woolford, Ellen. 2006. Lexical case, inherent case, and argument structure. Linguistic Inquiry 37(1). 111–130. DOI: 10.1162/002438906775321175.]

#refitem[Zaenen, Annie. 1993. Unaccusativity in Dutch: Integrating syntax and lexical semantics. In James Pustejovsky (ed.), Semantics and the lexicon, 129–161. Dordrecht: Kluwer Academic Publishers. DOI: 10.1007/978-94-011-1972-6_9.]

#refitem[Zaenen, Annie, Joan Maling & Höskuldur Thráinsson. 1985. Case and grammatical functions: The Icelandic passive. Natural Language & Linguistic Theory 3(4). 441–483. DOI: 10.1007/bf00133285. Reprinted in Maling & Zaenen (1990: 95–136).]
