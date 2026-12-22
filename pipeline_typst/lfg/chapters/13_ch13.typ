#import "../template.typ": *

// 与 template.typ 中的 refitem 版式一致（兼容当前 Typst 对长度参数的要求）
#let refitem(body) = block(width: 100%, above: 0pt, below: 0.42em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.3em, justify: false, leading: 0.72em)
  #set text(size: 8.9pt)
  #body
]

// 词汇条目：左侧词形，右侧若干特征等式
#let lex(form, ..eqs) = grid(
  columns: (auto, 1fr), column-gutter: 1.2em, align: (left + top, left + top),
  text(style: "italic", form),
  grid(columns: (auto,), row-gutter: 0.28em, ..eqs.pos())
)

// 双栏词条对照（代词 / 一致标记等）
#let lexpair(headL, eqsL, headR, eqsR) = grid(
  columns: (auto, auto), column-gutter: 1.8em, align: (left + top, left + top),
  grid(columns: (auto,), row-gutter: 0.26em, ..([#text(weight: "bold", headL)] + eqsL)),
  grid(columns: (auto,), row-gutter: 0.26em, ..([#text(weight: "bold", headR)] + eqsR))
)

// 勾号/星号等非法性标记
#let agram = text(fill: c-accent, weight: "bold")[\*]

// 子例标签（a./b. 等）与内容的并排布局
#let subex(lab, body) = grid(
  columns: (1.5em, 1fr), column-gutter: 0.35em,
  align: (left + top, left + top),
  lab, body
)

#chap(13, [代词并入])
#byline[艾达·托伊沃宁（Ida Toivonen）]
#affil[卡尔顿大学（Carleton University）]

#abstract[
在 LFG 中，所谓的“pro-drop”（代词脱落）被分析为代词并入（pronoun incorporation），即中心词上的人称和数标记就是代词。因此，中心词上的形态具有双重功能：当小句中存在独立的名词或代词时，它是一致标记；当不存在独立的名词性成分时，它是并入的代词。本章阐明 LFG 中代词并入与一致标记之间互动的基本分析，并以多种语言的主语、宾语和领属标记为例加以说明。本章还讨论了这样一些情况：一致标记表现出与同音的并入代词显著不同的特征。
]

#block(width: 100%, above: 0em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #set text(size: 8.4pt, fill: luma(85))
  Ida Toivonen. 2023. Pronoun incorporation. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 563–601. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185960.
]

#sec[引言]

在 LFG 中，pro-drop 被分析为代词并入。术语 pro-drop（来自较长的 pronoun/pronominal dropping，即“代词脱落”）指某些情形：虽然句子具有代词性解释，但某个形态上独立的代词并未发音。例 (1) 中的 pro-drop 例子来自意大利语，这是一种允许主语 pro-drop 的语言（该例来自 Burzio 1986: 92）：

#ex(1)[
  意大利语\
  #grid(columns: (auto, auto, auto), column-gutter: 0.8em, row-gutter: 0.15em, align: left,
    [Ho], [mangiato], [bene.],
    [have.1sg], [eaten], [well]
  )\
  ‘我吃得好。’
]

英语不是 pro-drop 语言，代词不能像在意大利语中那样省略不发音。然而，代词能否省略并不是全或无的现象。Haegeman (1990) 和 Weir (2008) 讨论了英语某些语体中可以出现的主语省略（尤其是所谓的“日记体省略”，diary drop）；Cardinaletti (2014) 则表明，意大利语各方言之间在何时可以省略代词方面存在变异。概括地说，在大多数语言中（如意大利语、阿拉伯语、奇切瓦语 Chicheŵa），代词都可以相当自由地省略，尽管有些语言抗拒省略（如英语、法语）。

例 (1) 的意大利语例子说明了传统上所谓的 pro-drop，在这种现象中，代词的省略与动词上丰富的一致标记相伴而生（参见，如 Chomsky 1981）。主语的人称、数，有时还有性，由动词上的形态表示，使独立代词在某种意义上变得多余。这种类型的 pro-drop 在 LFG 中被分析为代词并入：一致语素同时充当并入的代词。第 2 节阐述这种 pro-drop 并入分析的基本内容，其中所谓的一致标记实际上在一致语素和代词之间存在歧义。当独立代词缺席（被“脱落”）时，该语素被分析为一个代词，其形式在形态上并入中心词。当独立代词出现时，该语素仅与它一致。

第 3 节提供 pro-drop 的例子，以展示该现象的丰富性。术语 pro-drop 常被用来专指主语代词的省略，如意大利语的情形，但该现象实际上并不局限于限定动词的主语：任何索引一致（index agreement；Haug 2023 [本卷]，Wechsler & Zlatić 2003）的实例都可能涉及代词并入。

第 4 节结合关于一致标记如何通过语言演变产生的标准看法，讨论 LFG 对 pro-drop 的分析。该节回顾以往的研究，这些研究论证道：鉴于从独立代词到粘着一致语素的语法化路径，假定一致标记与代词之间存在歧义的标准 LFG 分析是自然的。

第 5 节探讨那些已经超出其作为代词或一致标记的单纯身份而进一步分化的歧义形式。来自多种语言的许多令人困惑的一致现象都可以通过以下洞见得到解释：LFG pro-drop 分析中所假定的代词/一致标记歧义，可能导致共享同一形式的词汇条目之间产生更为根本的差异。

最后，第 6 节简要讨论篇章代词脱落（discourse pro-drop）和话题脱落（topic drop）。这两类 pro-drop 在 LFG 文献中受到的关注较少，而且似乎在整个语言学文献中也是如此。这些类型的 pro-drop 与丰富的一致标记无关，因此倾向于用不同于本章主要关注的意大利语式 pro-drop 的句法机制来分析。

与大多数关注 pro-drop 的 LFG 研究相一致，本章侧重于代词并入的形态句法方面。然而，篇章—语用因素对于全面理解这一现象也高度相关。在 pro-drop 于句法上可选的情况下，代词的分布由篇章因素决定。Pešková (2013) 提供的例 (2) 中的西班牙语例子说明了这一点。在 (2a) 中，第二个动词的独立主语 yo 必须显式表达；但在 (2b) 中，在第二个动词前加入主语，在 Pedro 同时充当两个动词主语的预期解释下会显得不恰当：

#ex(2)[
  西班牙语\
  #subex([a.], grid(columns: (auto,) * 7, column-gutter: 0.55em, row-gutter: 0.15em, align: left,
    [Juan], [habla], [checo,], [pero], [yo], [hablo], [eslovaco.],
    [John], [speak.3sg.pres.ind], [Czech], [but], [I.nom], [speak.1sg.pres.ind], [Slovak]
  ))\
  ‘约翰说捷克语，但我说斯洛伐克语。’\
  #subex([b.], grid(columns: (auto,) * 6, column-gutter: 0.55em, row-gutter: 0.15em, align: left,
    [Pedro], [canta], [y], [toca], [la], [guitarra.],
    [Peter], [sing.3sg.pres.ind], [and], [play.3sg.pres.ind], [the], [guitar]
  ))\
  ‘佩德罗唱歌并弹吉他。’
]

例 (2a) 与 (2b) 的不同之处在于，(2a) 中第二个动词的主语是对比话题，而对比话题在跨语言上常由强调形式或重音来标记。在西班牙语和许多其他语言中，只有当合适的先行项在篇章语境中可得时，才会出现 pro-drop。然而，确定什么算作合适的先行项并非易事，而且似乎因语言和方言而异（见 Alonso-Ovalle et al. 2002；Holmberg 2010；以及这些著作中提供的参考文献）。

pro-drop 的语用方面已在 LFG 文献中得到讨论。例如，Dahlstrom (1991: 第 4–5 章) 表明，平原克里语（Plains Cree）的独立代词只在对比使用时才出现。第 6 节还提到其他一些在篇章—语用层面处理 pro-drop 的 LFG 提议。然而，与并入式 pro-drop（意大利语、西班牙语和芬兰语类型）的形态句法不同，对于篇章因素并不存在一个在整个 LFG 共同体中一致采用的唯一分析，因此关于“可选”代词究竟何时表达这一重要问题，本文将不作详细讨论。

#sec[LFG 中的代词并入与一致]

LFG 中 pro-drop 的标准分析#box[#footnote[LFG 内部也提出过 pro-drop 的其他分析；近期的一个例子见 Alsina (2020)。]]假定，中心词（通常是动词）上的人称和数形态就是代词。因此，当字符串中没有相应的独立代词或 NP 时，所谓“一致”形态可以被看作一个并入的代词。自 Fassi Fehri (1984, 1988, 1993) 和 Bresnan & Mchombo (1987) 以来，这一直是 LFG 对规则 pro-drop 的基本分析。然而，这一洞见早于 Fassi Fehri、Bresnan 和 Mchombo，甚至早于 LFG 框架。一些描写具有大量 pro-drop 现象的语言的传统语法学家早已采用了同样的基本思想。例如，Ashton (1944) 在其斯瓦希里语语法中含蓄地假定了这一点，她指出：“……在班图语言中，功能比形式更重要，一个词缀常常具有不止一种功能”（1944: 8）。

LFG 对 pro-drop 的形式分析实际上并不涉及代词的“脱落”或删除。短语结构中没有音系上为空的代词，也不涉及移位：并不假定代词性信息已经移动到动词位置以便并入动词。

成分结构（c-结构）与功能结构（f-结构）的分离是理解 LFG 如何建模 pro-drop 的关键。c-结构和 f-结构关涉句法结构的不同方面。c-结构通常用短语结构树来建模，展示关于句法范畴（如名词、动词）、语序和成分性的信息。f-结构被建模为特征结构（属性—值矩阵，AVM），包含关于时态、格等形式特征的信息。重要的是，LFG 还用 f-结构来建模语法功能（如主语、附加语）。

LFG 对 pro-drop 的基本分析在 Haug 2023 [本卷] 中有描述，这里也将借助来自芬兰语（芬兰—乌戈尔语系）的例 (3) 加以说明：#box[#footnote[这里的例子来自标准芬兰语，即用于正式场合和书面语中的变体。事实上，在非正式芬兰语中 pro-drop 较少见。此外，这里的讨论只涉及第一和第二人称代词；芬兰语中的第三人称 pro-drop 受到更多限制（Holmberg forthcoming）。]]

#ex(3)[
  芬兰语\
  #grid(columns: (auto,) * 2, column-gutter: 0.8em, row-gutter: 0.15em, align: left,
    [Join], [kahvia.],
    [drink.past.1sg], [coffee.part]
  )\
  ‘我喝了咖啡。’
]

芬兰语动词按三个人称和两个数进行屈折。动词 juoda“喝”的完整过去时词形变化表见 (4)：

#block(width: 100%, breakable: false)[
#ex(4)[
  juoda“喝”（芬兰语）\
  #grid(columns: (auto, auto), column-gutter: 0.9em, row-gutter: 0.15em, align: left,
    [*sg*], [],
    [1], [join],
    [2], [joit],
    [3], [joi],
    [*pl*], [],
    [1], [joimme],
    [2], [joitte],
    [3], [joivat]
  )
]
]

动词形式提供了关于主语人称和数的信息。在像 (3) 这样的例子中，没有句法上独立的主语。标准的 LFG 分析会假定，动词上关于主语的形态信息就是主语。(3) 的 c-结构和 f-结构见 (5)：

#ex(5)[
  #grid(columns: (1fr, 1fr), column-gutter: 1.6em, align: horizon)[
    #ctreebox(above: 0.1em, below: 0.1em, ctree((
      [S],
      ([VP],
        ([V], [Join]),
        ([NP], [kahvia]))
    )))
  ][
    #align(center)[
      #fs(
        ("pred", "‘drink〈subj, obj〉’"),
        ("tense", "past"),
        ("obj", fs(("pred", "‘coffee’"), ("num", "sg"), ("pers", "3"), ("case", "partitive"))),
        ("subj", fs(("pred", "‘pro’"), ("num", "sg"), ("pers", "1")))
      )
    ]
  ]
]

(3) 中的动词 join 并非在 c-结构或 f-结构中构成的；它在词库中已经完全形成。#box[#footnote[LFG 的模块化架构与不同的形态理论相容（Dalrymple 2015, Dalrymple et al. 2019: 第 12 章；Bond 2016）。]] c-结构无法访问 join 的内部结构：短语结构中的终结节点是形态上完整的词。

c-结构与 f-结构之间的映射不一定是一一对应的；它允许不匹配。因此，多个 f-结构可以从同一个词获得特征信息。在像 (3) 这样的句子中，句子的主要 f-结构（外层 f-结构）和主语 f-结构都从动词 join 获得信息：

#ex(6)[
  映射关系：c-结构与 f-结构，例 (3)\
  #align(center)[
    #canvas(length: 1cm, {
      let tsize = 9.2pt
      let nd(x, y, lab) = draw.content((x, y), text(size: tsize, lab))
      let ar(x1, y1, x2, y2) = draw.line((x1, y1), (x2, y2),
        mark: (end: ">", fill: luma(20), scale: 0.55), stroke: 0.55pt + luma(30))
      // 映射箭头（先画，位于文字下方）
      ar(-1.35, -0.1, 2.6, -0.75)
      ar(-1.2, -0.9, 2.6, -0.75)
      ar(-2.15, -1.75, 2.6, -0.75)
      ar(-0.55, -2.65, 3.0, -1.55)
      draw.line((-1.95, -2.75), (-1.95, -3.05), (2.75, -3.05), (3.0, -2.45),
        mark: (end: ">", fill: luma(20), scale: 0.55), stroke: 0.55pt + luma(30))
      // 树边
      draw.line((-1.5, -0.25), (-1.5, -0.65), stroke: 0.6pt + luma(40))
      draw.line((-1.7, -1.05), (-2.2, -1.6), stroke: 0.6pt + luma(40))
      draw.line((-1.3, -1.05), (-0.8, -1.6), stroke: 0.6pt + luma(40))
      draw.line((-2.3, -2.0), (-2.3, -2.5), stroke: 0.6pt + luma(40))
      draw.line((-0.7, -2.0), (-0.7, -2.5), stroke: 0.6pt + luma(40))
      // 节点标签
      nd(-1.5, 0, [S])
      nd(-1.5, -0.85, [VP])
      nd(-2.3, -1.8, [V])
      nd(-0.7, -1.8, [NP])
      nd(-2.3, -2.7, [Joi-ⓝ])
      nd(-0.7, -2.7, [kahvia])
      // f-结构
      draw.content((4.85, -1.8), fs(
        ("pred", "‘drink〈subj, obj〉’"),
        ("tense", "past"),
        ("obj", fs(("pred", "‘coffee’"), ("num", "sg"), ("pers", "3"), ("case", "partitive"))),
        ("subj", fs(("pred", "‘pro’"), ("num", "sg"), ("pers", "1")))
      ))
    })
  ]
]

来自多个不同词的信息也可以映射到同一个 f-结构上。例如，在芬兰语句子 (7) 中，关于主语的信息既来自代词 minä，也来自动词上的一致形态。

#ex(7)[
  芬兰语\
  #grid(columns: (auto, auto, auto), column-gutter: 0.8em, row-gutter: 0.15em, align: left,
    [Minä], [join], [kahvia.],
    [I.nom], [drink.past.1sg], [coffee.part]
  )\
  ‘我喝了咖啡。’
]

(7) 的 c-结构和 f-结构见 (8)：

#ex(8)[
  映射关系：c-结构与 f-结构，例 (7)\
  #align(center)[
    #canvas(length: 1cm, {
      let tsize = 9.2pt
      let nd(x, y, lab) = draw.content((x, y), text(size: tsize, lab))
      let ar(x1, y1, x2, y2) = draw.line((x1, y1), (x2, y2),
        mark: (end: ">", fill: luma(20), scale: 0.55), stroke: 0.55pt + luma(30))
      // 映射箭头（先画，位于文字下方）
      ar(-1.35, -0.1, 2.75, -0.75)
      ar(-0.45, -0.95, 2.75, -0.75)
      ar(0.15, -1.75, 2.75, -0.75)
      draw.line((-2.15, -2.75), (-2.15, -3.05), (1.0, -3.05), (2.75, -2.75), (3.1, -2.45),
        mark: (end: ">", fill: luma(20), scale: 0.55), stroke: 0.55pt + luma(30))
      draw.line((0.5, -2.75), (0.5, -3.25), (2.85, -2.85), (3.1, -2.45),
        mark: (end: ">", fill: luma(20), scale: 0.55), stroke: 0.55pt + luma(30))
      ar(1.45, -2.65, 3.15, -1.55)
      // 树边
      draw.line((-1.6, -0.25), (-2.5, -0.85), stroke: 0.6pt + luma(40))
      draw.line((-1.6, -0.25), (-0.6, -0.85), stroke: 0.6pt + luma(40))
      draw.line((-2.5, -1.05), (-2.5, -1.55), stroke: 0.6pt + luma(40))
      draw.line((-0.6, -1.05), (-0.6, -1.55), stroke: 0.6pt + luma(40))
      draw.line((-0.6, -1.05), (0.0, -1.55), stroke: 0.6pt + luma(40))
      draw.line((-0.6, -1.05), (1.2, -1.55), stroke: 0.6pt + luma(40))
      draw.line((-2.5, -1.95), (-2.5, -2.45), stroke: 0.6pt + luma(40))
      draw.line((0.0, -1.95), (0.0, -2.45), stroke: 0.6pt + luma(40))
      draw.line((1.2, -1.95), (1.2, -2.45), stroke: 0.6pt + luma(40))
      // 节点标签
      nd(-1.6, 0, [S])
      nd(-2.5, -0.95, [NP])
      nd(-0.6, -0.95, [VP])
      nd(-2.5, -1.75, [N])
      nd(0.0, -1.75, [V])
      nd(1.2, -1.75, [NP])
      nd(-2.5, -2.6, [Minä])
      nd(0.0, -2.6, [joi-ⓝ])
      nd(1.2, -2.6, [kahvia])
      // f-结构
      draw.content((5.05, -1.85), fs(
        ("pred", "‘drink〈subj, obj〉’"),
        ("tense", "past"),
        ("obj", fs(("pred", "‘coffee’"), ("num", "sg"), ("pers", "3"), ("case", "partitive"))),
        ("subj", fs(("pred", "‘pro’"), ("num", "sg"), ("pers", "1"), ("case", "nom")))
      ))
    })
  ]
]

总之，在芬兰语和其他主语 pro-drop 语言中，代词性主语信息可以仅由动词上的形态提供（如 (3)），也可以由主语和动词共同提供（如 (7)）。

根据上面概述的 LFG 分析，第一人称单数词尾 -n 在 (3) 中的功能与在 (7) 中不同。在 (3) 中，该词尾是代词；但在 (7) 中，它仅仅是一致标记。因此，在 pro-drop 语言中，一致形态同时充当代词并入。在形式上刻画这种双重功能的核心是 pred 特征：代词具有 pred 特征，而一致标记没有。pred 特征值是一个语义形式，因此性质不同于其他特征值：#box[#footnote[时态和数等形式句法特征以 past 和 plural 之类的符号作为值。特征也可以以特征结构作为值。例如，语法功能属性（如 subj、obj）的值就是特征结构。不同类型的特征在上面的 f-结构中有所展示。]] 它标示该形式的语义，同时也包含关于其可能论元结构的信息（Bresnan et al. 2016: 第 4 章），不过对这些方面的更充分处理是在论元结构和语义结构这些独立的语法层级上给出的。#box[#footnote[关于 pred 特征的更多参考文献和讨论，见 Dalrymple et al. (2019: 第 8.2 节)。]] pred 特征与其他特征的另一个不同之处在于，它的值是唯一的，因此不能与另一个 pred 特征合一，即使两者完全相同。这一特性对于理解 LFG 中的 pro-drop 至关重要，下文将予以说明。

芬兰语第一人称单数词尾 -n 的词汇条目如下：

#ex(9)[
  #lex([-n],
    [$ (arrow.t "subj num") = "sg" $],
    [$ (arrow.t "subj pers") = 1 $],
    [$ ((arrow.t "subj pred") = "‘pro’") $]
  )
]

该词汇条目的前两行表明，带词尾 -n 的动词的主语是单数第一人称。第三行表明，一个值为 ‘pro’ 的 pred 特征（代词性指称特征）可选择性地贡献给主语。圆括号表示可选性。这个可选特征实际上产生了两个非常相似但并不完全相同的词汇条目，一个带 pred 特征，一个不带：

#ex(10)[
  #grid(columns: (auto, 1.6em, auto), column-gutter: 0.6em, align: (left + top, left + top, left + top),
    [a. #lex([-n#sub[1]],
      [$ (arrow.t "subj num") = "sg" $],
      [$ (arrow.t "subj pers") = 1 $]
    )],
    [],
    [b. #lex([-n#sub[2]],
      [$ (arrow.t "subj num") = "sg" $],
      [$ (arrow.t "subj pers") = 1 $],
      [$ (arrow.t "subj pred") = "‘pro’" $]
    )]
  )
]

词尾 -n 映射到 subj f-结构，并且不能与不是第一人称单数的独立主语组合，因为那会违反 LFG 的唯一性（uniqueness）原则。唯一性规定每个属性都有唯一的值。由于 LFG 允许特征合一，只要不存在特征冲突，(10b) 中的 -n#sub[2] 词尾就可以把它的 pers 和 num 值与独立代词 minä 的值组合起来，但不能与代词 te“你们”的值组合。minä 和 te 的词汇条目分别见 (11a) 和 (11b)：

#ex(11)[
  #grid(columns: (auto, 1.8em, auto), column-gutter: 0.6em, align: (left + top, left + top, left + top),
    [a. #lex([minä],
      [$ (arrow.t "pred") = "‘pro’" $],
      [$ (arrow.t "num") = "sg" $],
      [$ (arrow.t "pers") = 1 $],
      [$ (arrow.t "case") = "nom" $]
    )],
    [],
    [b. #lex([te],
      [$ (arrow.t "pred") = "‘pro’" $],
      [$ (arrow.t "num") = "pl" $],
      [$ (arrow.t "pers") = 2 $],
      [$ (arrow.t "case") = "nom" $]
    )]
  )
]

第二人称复数代词 te 不会与第一人称单数 -n 共现，因为特征不匹配。第一人称单数 minä 则会与 -n 共现（参见例 (7)）。pers 或 num 没有不匹配，minä 可以与 (10b) 中的一致标记词尾一起出现。然而，如上所述，每个 pred 值都被假定为唯一的，因此 minä 不能与本身贡献 pred 特征的 (10a) 中的代词性 -n 词尾映射到同一个 f-结构上。minä 的 pred 特征也会是 ‘pro’，但由于每个 pred 特征值都是唯一的，两者不能结合。语义形式两边的单引号表示它是唯一的。这种唯一性有时也用下标记法表示。

同样，(10b) 中的一致标记 -n#sub[2] 可以与 minä 共现：-n#sub[2] 没有可能与 minä 的 pred 特征冲突的 pred 特征，pers 和 num 特征匹配并可以合一，而 case 特征仅由 minä 贡献。事实上，-n#sub[2] 必须与字符串中某个贡献 pred 特征的词汇条目共现，否则句子的 f-结构最终会包含一个没有 pred 的 subj 特征。这仅对不是语义论元的句法论元（如虚代词 expletive）才是可接受的。根据 LFG 的完整性（completeness）原则，每个语义论元都需要一个 pred 特征。Bresnan et al. (2016: 62) 给出了完整性的如下表述：

#ex(12)[
  完整性（completeness）：\
  #grid(columns: (1.6em, 1fr), column-gutter: 0.4em, row-gutter: 0.3em, align: (left + top, left + top),
    [i.], [由 pred 指定的每个功能都必须存在于该 pred 所在的 f-结构中。],
    [ii.], [如果某个指称式（↑gf）被 pred 关联到一个语义角色，那么满足该指称式的 f-结构元素本身必须包含一个语义特征 [pred v]。]
  )
]

minä 提供的特征将通过 c-结构与 f-结构之间的常规映射原则映射到 f-结构上的 subj 功能（Bresnan et al. 2016: 第 4 章），-n#sub[1] 提供的特征也将如此。就特征内容而言，minä 与 -n#sub[1] 的唯一差别在于 minä 有一个主格 case 特征。两个条目在形式上截然不同：一个是独立的词，另一个是粘着语素，而且它们在音系上也不同。然而，就它们贡献给 f-结构的特征内容而言，这两个条目几乎相同。由于 minä 和 -n#sub[1] 都具有 pred 特征 ‘pro’，它们都充当代词，尽管在形态音系实现上存在差异。LFG 的并行架构容许这样的可能性：形式在 c-结构上看起来不同，但在 f-结构上却具有相同的功能。

LFG 也容许反方向的不匹配：相同形式，不同功能。-n 形式的一词多义说明了这一点。pred 特征的可选性对 -n 语素的功能有重要影响：带 pred ‘pro’ 特征的 -n#sub[1] 是代词，而不带 pred 特征的词尾 -n#sub[2] 是一致标记。

上述例子涉及主语。标准芬兰语中的代词性领有者也表现出 pro-drop，如例 (13) 所示。领属后缀（第一人称单数为 -ni）是必需的，但独立代词是可选的：#box[#footnote[然而，有些芬兰语变体中，不带后缀的例 (13b) 是合乎语法的。]]

#ex(13)[
  芬兰语\
  #subex([a.], grid(columns: (auto,) * 4, column-gutter: 0.55em, row-gutter: 0.15em, align: left,
    [(Minun)], [auto-ni], [on], [vanha.],
    [my], [car-1sg.Px], [is], [old]
  ))\
  ‘我的车很旧。’\
  #subex([b. #text(fill: c-accent)[\*]], grid(columns: (auto,) * 4, column-gutter: 0.55em, row-gutter: 0.15em, align: left,
    [Minun], [auto], [on], [vanha.],
    [my], [car], [is], [old]
  ))
]

就像主语 pro-drop 一样，领有者 pro-drop 的分析依赖于领属后缀 -ni 的 pred 特征。当 -ni 单独出现时，它贡献 pred ‘pro’ 特征；当它被独立代词 minun 同现复指时，它就没有 pred 特征。

宾语 pro-drop 的例子也在跨语言上得到证实。宾语 pro-drop 在班图语言中很常见，例如（Bresnan & Mchombo 1987, Hualde 1989, Barrett-Keach 1995, Riedel 2009 等）。下面改编自 Hualde (1989) 的例子来自班图语言基里米语（KiRimi，又称 Nyaturu）：#box[#footnote[注释中的 FV 代表“词尾元音”（final vowel）。班图语中的这个“词尾元音”在文献中受到过一些关注，原因与本文无关。]]

#ex(14)[
  KiRimi（基里米语）\
  #subex([a.], grid(columns: (auto,) * 2, column-gutter: 1.2em, row-gutter: 0.15em, align: left,
    [N-a-kU-on-aa], [(veve).],
    [1-tns-om-saw-fv], [you]
  ))\
  ‘我看见了（你）。’\
  #subex([b. #text(fill: c-accent)[\*]], grid(columns: (auto,) * 2, column-gutter: 0.8em, row-gutter: 0.15em, align: left,
    [N-a-on-aa], [veve.]
  ))
]

与上面芬兰语的主语和领有者例子平行，在 KiRimi 中与独立代词一致的宾语标记是必需的，而独立代词本身则是可选的。上面提出的分析同样可以应用于这种情况：前缀 -kU- 具有可选的 pred ‘pro’ 特征，并且仅在 veve 缺席时贡献其 pred 特征。

#sec[跨语言中的代词性标记]

本节探讨语言利用中心词上的形态来提供关于依存项信息的各种不同方式。上一节介绍了 LFG 对 pro-drop 的标准分析，该分析建立在以下洞见之上：中心词上的语素具有作为一致标记和并入代词的双重功能。当然，这并不意味着一致语素必须能够同时充当代词。例如，英语现在时动词上的第三人称单数标记（Mia walks 中的 -s）仅起一致标记的作用。与英语一样，法语也不允许 pro-drop，尽管法语动词表现出比英语更详细的主语一致标记，尤其是在书面形式中。(15) 中动词 finir“结束、完成”的词形变化表可作说明：

#ex(15)[
  finir“结束、完成”（法语）\
  #grid(columns: (auto, auto), column-gutter: 1.0em, row-gutter: 0.15em, align: left,
    [*sg*], [],
    [1], [finis],
    [2], [finis],
    [3], [finit],
    [*pl*], [],
    [1], [finissons],
    [2], [finissez],
    [3], [finissent]
  )
]

用 LFG 的话说，法语和英语动词上的主语词尾仅仅是一致标记，不带 pred 特征，连可选的 pred 特征也没有。丰富的一致标记而没有 pro-drop 在跨语言上非常罕见（Siewierska 1999）。

反过来，并入的代词也不一定同时充当一致标记。例如，Bresnan & Mchombo (1987) 论证道，班图语言奇切瓦语（Chicheŵa）中的宾语标记毫无歧义地是并入代词。#box[#footnote[Bresnan & Mchombo (1987) 用“回指一致”（anaphoric agreement）一词指具有代词功能的标记，用“语法一致”（grammatical agreement）指仅起一致标记功能而不具指称特性的标记。]] 奇切瓦语的宾语标记在例 (16) 中由语素 chí 示例（Bresnan & Mchombo 的例 (12)）：

#ex(16)[
  Chicheŵa（奇切瓦语）\
  #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.8em, row-gutter: 0.15em, align: left,
    [Fîsi], [anadyá], [chímanga.], [Á-tá-chí-dya,], [anapítá ku San Francîsco.],
    [hyena], [ate], [corn(7)], [he-serial-it(7)-eat], [he-went to San Francisco]
  )\
  ‘鬣狗吃了玉米。吃掉它之后，他去了圣弗朗西斯科。’
]

宾语标记 chí 被指定为第七名词类别，#box[#footnote[班图语言以其丰富的名词类别（性）系统而闻名；广泛的概述见 Katamba (2003)。奇切瓦语有 18 个名词类别，列于 Bresnan & Mchombo (1987: 表 1)。一致标记和代词反映它们所一致或所指的名词的类别。]] 并且自然地解释为回指 (16) 中的“玉米”。也可以像下面 (17) 那样加入一个独立的代词（Bresnan & Mchombo 的例 (13)），但此时该代词并不解释为回指上一句中的“玉米”宾语：

#ex(17)[
  Chicheŵa（奇切瓦语）\
  #grid(columns: (auto, auto, auto, auto, auto, auto), column-gutter: 0.7em, row-gutter: 0.15em, align: left,
    [Fîsi], [anadyá], [chímanga.], [Á-tá-chí-dya], [icho,], [anapítá ku San Francîsco.],
    [hyena], [ate], [corn(7)], [he-serial-it(7)-eat], [it], [he-went to San Francisco]
  )\
  ‘鬣狗吃了玉米。吃掉它（玉米以外的某个东西）之后，他去了圣弗朗西斯科。’
]

(17) 第二句中的语法宾语是宾语标记，独立代词 icho 则是回指地与宾语相连的话题。在奇切瓦语中，独立代词只用于引入新话题或表示对比（Bresnan & Mchombo 1987: 748）。

宾语标记也可以与以非代词性名词为中心的 NP 共现：

#ex(18)[
  Chicheŵa（奇切瓦语）\
  #grid(columns: (auto, auto, auto), column-gutter: 0.8em, row-gutter: 0.15em, align: left,
    [Njâchi], [zi-ná-wá-lúm-a], [alenje.],
    [bees], [sm-past-om-bite-indic], [hunters]
  )\
  ‘蜜蜂咬了它们，那些猎人。’
]

在 (18)（Bresnan & Mchombo 的例 (2)）中，alenje 是一个与宾语标记 wá 相连的游离话题，wá 是并入代词。然而，如果完整 NP 是没有任何特殊篇章地位的常规宾语，则宾语标记不出现：

#ex(19)[
  Chicheŵa（奇切瓦语）\
  #grid(columns: (auto, auto, auto), column-gutter: 0.8em, row-gutter: 0.15em, align: left,
    [Njâchi], [zi-ná-lúm-a], [alenje.],
    [bees], [sm-past-bite-indic], [hunters]
  )\
  ‘蜜蜂咬了那些猎人。’
]

宾语标记不能与常规宾语共现，因为这会导致“pred 冲突”（pred clash）：两者都会贡献一个 pred 特征值，从而违反唯一性原则。

Bresnan & Mchombo (1987) 基于语序、语调、声调标记和其他现象提供了充分证据，表明奇切瓦语的代词性宾语标记不同于主语标记。奇切瓦语主语表现出规则的 pro-drop。与宾语标记不同，主语标记是必需的。主语标记可以是如上面 (19) 中的一致标记，也可以是如 (20) 中的并入代词：

#ex(20)[
  Chicheŵa（奇切瓦语）\
  #grid(columns: (auto,) * 2, column-gutter: 0.8em, row-gutter: 0.15em, align: left,
    [Zi-ná-lúm-a], [alenje.],
    [sm(10)-past-bite-indic], [hunters]
  )\
  ‘它们咬了那些猎人。’
]

奇切瓦语数据表明，不同的语素类别（主语标记和宾语标记）可以在同一语言内部表现出不同的 pro-drop 特性。宾语标记只起并入代词的作用，而主语标记则具有既是一致标记又是代词的双重功能。

一致标记常常表现出对生命度的敏感性。具体而言，指称生命度等级较高实体的名词更可能触发一致。这一效应在许多班图语言中都可观察到（Riedel 2009），例如斯瓦希里语（Barrett-Keach 1995）和 KiRimi（Hualde 1989）。KiRimi 的宾语标记与有生命宾语一致，但不与无生命宾语一致（Hualde 1989）。

KiRimi 的宾语 pro-drop 已在第 2 节的 (14) 中示例，并在 (21) 中进一步示例。(21–22) 和 (24) 中的 KiRimi 例子来自 Hualde (1989)。

#ex(21)[
  KiRimi（基里米语）\
  #subex([a.], grid(columns: (auto,) * 2, column-gutter: 1.2em, row-gutter: 0.15em, align: left,
    [N-a-mU-on-aa], [Maria.],
    [1-tns-om-saw-fv], [Maria]
  ))\
  ‘我看见了玛丽亚。’\
  #subex([b.], grid(columns: (auto,) * 1, row-gutter: 0.15em, align: left,
    [N-a-mU-on-aa.], [1-tns-om-saw-fv]
  ))\
  ‘我看见了（她）。’
]

与奇切瓦语主语一样，KiRimi 的有生命宾语标记具有既是一致标记（21a）又是代词（21b）的双重功能。这里通过在表示有生命宾语标记的词汇条目中设置可选的 pred ‘pro’ 来刻画这一点。另一方面，无生命宾语标记不能与独立宾语共现：

#block(width: 100%, breakable: false)[
#ex(22)[
  KiRimi（基里米语）\
  #subex([a.], grid(columns: (auto,) * 1, row-gutter: 0.15em, align: left,
    [N-a-ki-on-aa.], [1-tns-om-saw-fv]
  ))\
  #subex([b. #text(fill: c-accent)[\*]], grid(columns: (auto,) * 2, column-gutter: 0.8em, row-gutter: 0.15em, align: left,
    [N-a-ki-on-aa], [kItabu.],
    [1-tns-om-saw-fv], [book]
  ))\
  ‘我看见了（它）。’
]
]

无生命宾语标记可以充当代词（22a），但不能与宾语一致（22b）。因此，KiRimi 的无生命宾语标记像奇切瓦语的宾语标记一样具有必需的 pred 特征。第七名词类别宾语标记 -ki- 的词汇条目见 (23)：

#ex(23)[
  #lex([-ki-],
    [$ (arrow.t "obj pred") = "‘pro’" $],
    [$ (arrow.t "obj animate") = - $],
    [$ (arrow.t "obj pers") = 3 $],
    [$ (arrow.t "obj def") = + $]
  )
]

与之一致出现的宾语标记进一步表明宾语具有有定解释。这在 (24a) 和 (24b) 中显示出来，其中解释上的差异由译文表示：

#ex(24)[
  KiRimi（基里米语）\
  #subex([a.], grid(columns: (auto,) * 2, column-gutter: 1.2em, row-gutter: 0.15em, align: left,
    [N-a-mU-on-aa], [mwalimu.],
    [1-tns-om-saw-fv], [teacher]
  ))\
  ‘我看见了那位老师。’\
  #subex([b.], grid(columns: (auto,) * 2, column-gutter: 0.8em, row-gutter: 0.15em, align: left,
    [N-a-on-aa], [mwalimu.],
    [1-tns-saw-fv], [teacher]
  ))\
  ‘我看见了一位老师。’
]

例 (24a) 中带宾语标记的宾语获得有定解释，而 (24b) 中不带宾语标记的宾语获得无定解释。第一名词类别宾语标记 -mU- 的词汇条目见 (25)：

#ex(25)[
  #lex([-mU-],
    [$ ((arrow.t "obj pred") = "‘pro’") $],
    [$ (arrow.t "obj def") = + $],
    [$ (arrow.t "obj animate") = + $],
    [$ (arrow.t "obj pers") = 3 $]
  )
]

有生命标记 -mU- 的 pred 特征是可选的：当宾语标记是代词性时该特征出现，当宾语标记起一致标记作用时该特征缺席。代词和一致标记都是有定的：人称代词通常是有定的，而一致标记确保非代词性宾语获得有定解释。

KiRimi 宾语标记只与既有定又有生命的宾语同现这一概括，在这里通过简单的词汇规定和 LFG 的唯一性原则得到了刻画。该分析直接明了，但它并未解释 KiRimi 的事实为何遵循某些跨语言概括：有定且生命度高的依存项在跨语言上更可能触发中心词上的一致。我们将在第 4 节回到这一点。#box[#footnote[一位匿名审稿人指出，可能存在兼含有生命和无生命成员的名词类别。Hualde (1989) 并未讨论这种可能性，但 Olson (1964) 对 KiRimi 名词类别的描写表明，第 9–10 类以及可能第 12–13 类（指小类）都兼含有生命和无生命成员。Beletskiy & Diyammi (2010) 对关系密切的方言/语言 Isanzu 中名词类别的记录证实了这一点。我尚未发现对这些名词类别中一致数据为何的讨论。Hualde 作出了只有有定的有生命成分触发一致的绝对断言。如果这是正确的，那么每个相关前缀最好用两个相当不同的词汇条目来表示，因此它们是词汇分裂（lexical splits）的例子（第 5 节将讨论）。然而，Olson (1964: 171) 提供了几个例子，其中来自第 9 类的无生命宾语（“花园”“蜂巢”“肉”）与宾语标记共现。这将表明指称第 9 类生物学上无生命实体的名词带有一个语法上的 [+animate] 特征。关于生物学生命度与语法生命度之间不一致的其他例子，见 Bayanati & Toivonen (2019) 及其中引用的参考文献。]]

与 KiRimi 一样，爱尔兰语也表明，在同一词形变化系统内部，代词和一致标记之间可能存在差异。然而，在爱尔兰语中，这种变异不是由有定性或生命度支配的；其模式反而似乎是由形式特异决定的。在爱尔兰语中，某些动词形式（综合形式，synthetic forms）提供关于主语的人称—数信息，而其他形式（分析形式，analytic forms）则不提供。下面来自阿尔斯特爱尔兰语的将来条件式词形变化表来自 McCloskey & Hale (1984)：

#block(width: 100%, breakable: false)[
#ex(26)[
  cuir“放”（爱尔兰语）\
  #grid(columns: (auto, auto), column-gutter: 0.9em, row-gutter: 0.15em, align: left,
    [*sg*], [],
    [1], [chuirfinn],
    [2], [chuirfeá],
    [3], [chuirfeadh sé (masc), chuirfeadh sí (fem)],
    [*pl*], [],
    [1], [chuirfimis],
    [2], [chuirfeadh sibh],
    [3], [chuirfeadh siad]
  )
]
]

综合形式 chuirfinn、chuirfeá 和 chuirfimis 包含关于代词性主语的信息，但 chuirfeadh 不包含。分析形式 chuirfeadh 允许主语独立地表达为代词（(26) 中的 sé、sí、sibh 或 siadh）或完整 NP。综合形式不能与独立代词共现，McCloskey & Hale (1984) 的 (27) 的不合语法性证明了这一点：

#ex(27)[
  爱尔兰语：\
  #grid(columns: (auto,) * 7, column-gutter: 0.5em, row-gutter: 0.15em, align: left,
    [#text(fill: c-accent)[\*] Chuirfinn], [mé], [isteach], [ar], [an], [phost], [sin.],
    [put.cond.1sg], [I], [in], [on], [the], [job], [that]
  )\
  ‘我会申请那份工作。’（预期解释）
]

独立主语代词被排除这一事实表明，综合形式 chuirfinn、chuirfeá 和 chuirfimis 词汇条目中的代词性 pred 特征是必需的，这与芬兰语和奇切瓦语中可选的主语 pred ‘pro’ 特征不同。综合动词形式贡献的 pred 特征不能与独立代词的 pred 特征合一。然而，在第二人称复数和第三人称单数及复数中，动词形式不包含任何关于主语的信息。这些信息反而由独立代词贡献。关于现代爱尔兰语内部变异的更多例子和讨论，见 McCloskey & Hale (1984)。详细的 LFG 分析见 Andrews (1990) 和 Sulger (2010)。

这一简要概述提供了 pro-drop 语言在跨语言上展示的多样模式的一个样本。跨语言差异在 LFG 中是在词库层面刻画的：并入的代词具有 pred ‘pro’ 特征，一致标记没有 pred 特征，而兼具代词和一致标记双重身份的语素具有可选的 pred 特征。我们在此考察的数据表明，各语言在使用这些可能性方面存在差异。这些数据还表明，同一语言内部不同词形变化系统之间可能存在差异，而且或许令人惊讶的是，在同一词形变化系统内部也可能存在差异。

关于 pro-drop 的更多 LFG 分析，涵盖多种语言以及多种类型的 pro-drop，参见：Dahlstrom (1991: 第 5 章) 对平原克里语主语和宾语的分析；Sadler (1997) 对威尔士语主宾语附着词的分析；Toivonen (2000, 2001) 对芬兰语不定式的分析；Strunk (2004, 2005) 对低地撒克逊语名词性领属结构的分析；Rákosi & Laczkó (2011) 对匈牙利语空间小品词的分析；Bayram (2013) 对土耳其语主语和领有者的分析；Laczkó (2017) 对匈牙利语领有者的分析；以及 Dione (2019) 对沃洛夫语主语的分析。

#sec[语法化]

鉴于代词到一致标记的典型语法化路径（Givón 1976, Mithun 1988, Hopper & Traugott 2003, van Gelderen 2011），一个词缀在一致标记和代词之间存在歧义的阶段并不令人惊讶：

#ex(28)[
  #align(center)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.75em)
    独立代词 #text(fill: c-accent)[>] 弱代词 #text(fill: c-accent)[>] 附着代词 #text(fill: c-accent)[>] 一致词缀 #text(fill: c-accent)[>] 融合一致标记
  ]
]

在先前对 pro-drop 的许多分析中，包括 Fassi Fehri (1984)、Bresnan & Mchombo (1987)、Austin & Bresnan (1996)、Toivonen (2001)、Morimoto (2002)、Butt (2007)、Coppock & Wechsler (2010)、Barbu & Toivonen (2018) 和 Haug 2023 [本卷]，都已经指出了 (28) 中的语法化连续统使代词/一致标记歧义显得自然。这些作者和其他学者指出，当代词过渡为一致词缀时，可能存在一个阶段，其中这些形式尚未立即被重新分析为彻底的一致标记，而是在复指 NP 时是一致标记、在不复指 NP 时是代词。

(28) 中的语法化连续统合并了多个语言维度。其中一个维度涉及功能：该标记是具有代词性指称能力，还是仅仅是一致标记？这在 LFG 中于 f-结构层面建模。其他维度涉及作为独立词、附着词、粘着粘合语素或融合语素的形态音系实现。这在 LFG 中于 c-结构、m-结构和韵律结构（p-结构）层面建模。一个词汇条目原则上可以在代词和一致标记之间存在歧义，而不管其形态音系实现如何。

因此，(28) 中的语法化路径合并了常常但并非总是平行的变化序列。一个序列涉及 c-结构实现：

#ex(29)[
  #align(center)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.75em)
    投射词 #text(fill: c-accent)[>] 非投射词 #text(fill: c-accent)[>] 真附着词 #text(fill: c-accent)[>] 词缀 #text(fill: c-accent)[>] 融合词缀
  ]
]

投射词是投射短语的词，非投射词是形态和音系上独立但不投射短语的词。这里的“真附着词”指一个不投射短语、在音系上依附于宿主但不是粘着语素的形式。投射词也可以在音系上依附于宿主，这说明韵律实际上有其自身的相关维度，可以与 (29) 分开。Toivonen (2003: 45) 提供了不同类型的投射词、非投射词和附着词的例子。关于 LFG 中附着词的详细处理，另见 Lowe (2016)。

另一个相关的尺度涉及指称能力：

#ex(30)[
  #align(center)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.75em)
    名词 #text(fill: c-accent)[>] 代词 #text(fill: c-accent)[>] 歧义代词/一致标记 #text(fill: c-accent)[>] 一致标记 #text(fill: c-accent)[>] 及物性标记
  ]
]

(29) 中的韵律或短语结构实现与 (30) 中的尺度是正交的，后者是一个指称强度的名词性尺度。这在很大程度上用 pred 特征来建模。如上面各节所示，名词、代词和一致标记的 pred 特征不同：名词具有有内容的指称性 pred 特征，代词具有 pred 特征 ‘pro’，而一致标记完全没有 pred 特征。及物性标记的指称性很弱，因为它仅仅表明存在一个宾语，而不说明宾语指什么。

沿 (29) 连续统的变化往往与沿 (30) 的变化密切相关。在 Siewierska (1999) 对 272 种语言的调查中，大多数代词（具有必需 pred ‘pro’ 的形式）是独立词；歧义形式（可选 pred）是小词、附着词或词缀；而纯粹的一致标记是词缀。然而，(29) 和 (30) 中的尺度并非内在地相连。van Rijn (2016) 仔细论证了这种脱节，她借鉴了来自 39 种不同语言的人称领有者样本。她得出结论：“指称性的丧失与形式的丧失相关，但这种相关是相对的而非绝对的……功能与形式朝同一方向演变，但不必以相同的步调演变”（2016: 233）。

功能与形式可以彼此独立变化这一洞见在 LFG 中不难捕捉，因为该框架在 c-结构、p-结构和 f-结构等不同层级上建模不同类型的语言信息。这些变化也不难形式化，而且事实上变化的方向性在该框架内似乎是自然的。正如 Bresnan & Mchombo (1987) 所解释的，从代词到可选一致标记的一步，是通过 pred 特征从必需变为可选来建模的。从歧义代词/一致标记到纯粹一致标记的一步，是通过 pred 特征的丧失来建模的。然而重要的是要注意，尽管这一语法化路径在 LFG 内部可以自然地形式化建模，LFG 框架本身并不规定变化的方向性。对这种方向性的解释需要来自实质性的语言变化理论。这里我将不提供这样的理论，但会提及先前文献中的一些洞见。

如上面的层级所示，独立代词可以并入动词。这种变化不一定发生，而且无法精确预测它何时发生。然而，鉴于代词通常不带重音且常常位于动词附近，这种并入相当普遍并不令人惊讶。代词也常与完整 NP 或重读代词同现复指，有时以某种特殊形态或语调标记：（至于）Carina，我真的很喜欢她。很容易看出这样的“话题/焦点 NP + 代词”如何可能被重新分析为“论元 NP + 一致标记”。例如，回想一下，奇切瓦语的宾语标记是并入代词，它们可以与作为篇章话题的宾语同现复指（Bresnan & Mchombo 1987）。那么字符串“主语—动词—代词—话题”（其中话题和代词性宾语同指，例如 (18)）原则上就很容易被重新分析为“主语—动词-一致标记—宾语”。Bresnan & Mchombo (1987) 指出，这正是其他一些班图语言（例如马库阿语 Makua）中发生的情况。有鉴于此，许多一致标记在跨语言上只与话题性高的论元一致也就说得通了（Comrie 1981, Woolford 1999, Coppock & Wechsler 2010, Dalrymple & Nikolaeva 2011）：这源于以下观察——被重新分析为一致标记的代词原本是与话题同现复指的。由于话题往往是有生命的（Comrie 1981: 225；Arnold 2013 等），有生命成分比无生命成分更可能触发一致也就不足为奇了。

其他跨语言观察则直接源于一致标记曾经是代词这一事实。一致标记常常局限于有定或具体（specific）的论元（例如见下文对罗马尼亚语的讨论）。人称代词通常内在地是有定且具体的，因此很容易看出，当这些标记丧失其代词地位时，这类限制如何可能保留下来。

因此，若干跨语言倾向可以从对一致标记历史的理解中推导出来：一致可能局限于话题以及具有有生命、有定或具体指称的名词。重要的是要注意，尽管这些概括可以随时用 LFG 形式系统捕捉，但形式系统本身既不预测也不规定这些倾向。例如，在 LFG 中，形式化规定某种语言中只有无定成分才触发一致同样容易。然而，鉴于历史语言学和心理语言学研究所告诉我们的，这样的系统不太可能出现。

另一个重要的跨语言概括涉及主语和宾语之间的不对称：宾语一致标记比主语一致不那么常见。事实上，Siewierska (1999) 论证道，不存在纯粹的宾语一致标记。按照 Siewierska 的看法，表面上的宾语一致例子实际上是歧义标记的情形：一致语素同时充当代词。Siewierska (1999) 为这种不对称提供了一些可能的解释，但强调那些解释是尝试性的。在 LFG 中，形式上建模宾语一致并不比建模主语一致更难。这些形式只需缺乏 pred 特征，就像第 3 节提到的英语和法语主语一致标记那样。因此，对 Siewierska 概括的解释并不来自 LFG 形式系统。

总体而言，我假定关于语言使用和语言变化的洞见在很大程度上独立于用来建模语法的形式工具。然而，原则上可以构造一个与 LFG 框架相容的实质性语言变化理论，它或许能阐明已证实的跨语言概括。

到目前为止，我们主要关注 pred 特征的作用。然而，其他特征也参与其中，并且这些特征也会变化和磨蚀。Coppock & Wechsler (2010) 详细描述了在芬兰—乌戈尔诸语言北奥斯恰克语和东奥斯恰克语（汉特语 Khanty）以及匈牙利语中，pred 特征的丧失伴随以不同方式影响 pers、num、话题性和有定性等其他特征的变化。Toivonen (2001) 同样追踪了导致芬兰语和萨米语不同方言领属系统差异的各种特征变化。这些著作追踪的是针对 pred 特征以外其他特征的历史变化，而当某个语素处于歧义阶段时，这类变化可能导致超出 pred 特征的差异。下一节专门讨论代词性语素与一致标记尽管形式相同却相当不同的例子。

#sec[词汇分裂]

上面提出的 LFG 对 pro-drop 的处理依赖于以下洞见：一个形式可以具有既是一致标记又是并入代词的双重功能。这种二元性为以下可能性打开了大门：由于语言变化，这些语素可能进一步分化：由于形态形式对应于两个相似但不同的词汇条目（一个带 pred 特征，一个不带），这两个条目可能各自独立发展。这在跨语言上实际上很常见，本节将给出若干例子。

LFG 的 pro-drop 理论最早为之发展的语言之一是阿拉伯语。Abdelkader Fassi Fehri 在若干演讲和论文中探讨了现代标准阿拉伯语以及阿拉伯语地方变体的主语一致系统。Fassi Fehri (1988) 表明，其中一些词缀专门是代词性的（第一和第二人称词缀就是这种情况），而另一些则在代词和一致标记之间存在歧义。他进一步论证道，在某些情况下，代词性词缀与一致标记词缀显著不同，这表明它们的词汇条目在 pred 特征之外也存在差异。

这里将回顾 Fassi Fehri (1988) 对现代标准阿拉伯语（MSA）阴性主语的分析。Fassi Fehri 表明，词缀 -at（在 Fassi Fehri 的例子中有时也作 -ati）是有歧义的。在其代词性用法中，它是第三人称阴性单数。然而，作为一致标记，同一词缀受到的限制较少。例如，-at（此处为 -ati）在 (31) 中与复数主语一致：

#ex(31)[
  现代标准阿拉伯语\
  #grid(columns: (auto, auto), column-gutter: 0.9em, row-gutter: 0.15em, align: left,
    [ja:ʔ-ati], [l-bana:tu],
    [came-fem.sg], [the-girls]
  )\
  ‘女孩们来了。’
]

Fassi Fehri (1988) 为 -at 词缀提出了 (32) 中的词汇条目，表明作一致标记的词缀仅受性限制。

#ex(32)[
  #grid(columns: (auto, 1.8em, auto), column-gutter: 0.6em, align: (left + top, left + top, left + top),
    grid(columns: (auto,), row-gutter: 0.26em,
      [*代词：*],
      [$ (arrow.t "subj pred") = "‘pro’" $],
      [$ (arrow.t "subj gend") = "fem" $],
      [$ (arrow.t "subj num") = "sg" $],
      [$ (arrow.t "subj pers") = 3 $],
    ),
    [],
    grid(columns: (auto,), row-gutter: 0.26em,
      [*一致标记：*],
      [$ (arrow.t "subj gend") = "fem" $],
    )
  )
]

Fassi Fehri (1988) 进一步提出，代词的重读形式在阿拉伯语中从不直接被指派次范畴化的功能。相反，它们总是被指派焦点（focus）功能，这是一个语法化的篇章功能。因此，现代标准阿拉伯语中的强调代词即使为阴性，也不与 -at 的一致标记版本共现。这会导致连贯性（coherence）违反：强调代词和一致标记都不向 subj 贡献 pred 特征。

词尾 -at 可以与第三人称阴性复数词缀 -na 形成对比；与 -at 不同，-na 仅是代词，不能作一致标记：

#ex(33)[
  现代标准阿拉伯语\
  #subex([a.], grid(columns: (auto,) * 1, row-gutter: 0.15em, align: left,
    [ji:ʔ-na], [came-fem.pl.hum]
  ))\
  ‘她们来了。’\
  #subex([b. #text(fill: c-accent)[\*]], grid(columns: (auto,) * 2, column-gutter: 0.8em, row-gutter: 0.15em, align: left,
    [ji:ʔ-na], [l-bana:tu],
    [came-fem.pl.hum], [the-girls]
  ))
]

阴性复数代词 -na 只有在独立表达的名词是话题时才能与其共现：

#ex(34)[
  现代标准阿拉伯语\
  #grid(columns: (auto, auto), column-gutter: 0.9em, row-gutter: 0.15em, align: left,
    [al-bana:tu], [ji:ʔ-na],
    [the-girls], [came-fem.pl.hum]
  )\
  ‘至于女孩们，她们来了。’
]

在 (34) 中，代词性词缀 -na 是真正的主语。名词 al-bana:tu 是话题，部分由语序证明：标准阿拉伯语的无标记语序是 VSO。当 al-bana:tu 位于动词之前时，-at 不恰当：

#block(width: 100%, breakable: false)[
#ex(35)[
  现代标准阿拉伯语\
  #grid(columns: (auto, auto), column-gutter: 0.9em, row-gutter: 0.15em, align: left,
    [#text(fill: c-accent)[\*] al-bana:tu], [ja:ʔ-at],
    [the-girls], [came-fem.sg]
  )\
  （预期）‘至于女孩们，她们来了。’
]
]

代词性 -at 是单数，不能指称复数 al-bana:tu。作一致标记的 -at 不贡献 pred 特征。作为话题，NP al-bana:tu 也不向 subj 贡献 pred 特征。仅凭一致标记不能对应于 subj 功能，因为根据上面 (12) 提供的 LFG 完整性条件，主语需要 pred 特征。在这些具体例子中，动词“来”要求一个带语义角色的主语，而该主语需要 pred。在 (31) 中，l-bana:tu 是主语，提供 pred 特征。在 (33) 和 (34) 中，代词性词缀 -na 向 subj f-结构贡献代词性 pred 特征。在 (35) 中，al-bana:tu 向话题功能而非 subj 功能提供 pred 特征。动词上的一致标记词缀根本不提供 pred 特征。

Fassi Fehri (1988) 还引入了更多词汇条目以及特定规则，以涵盖标准阿拉伯语中复杂的代词和一致系统。Hoyt (2004) 和 Attia (2008) 提供了更多例子以及对阿拉伯语一致计算实现的讨论。这里的关键在于，LFG 对 pro-drop 的最早处理之一就已经指出，一致词缀可以在除 pred 特征之外的其他特征上不同于同音的代词性词缀。一致标记 -at 不同于同一形式的代词版本，而 Fassi Fehri 用词汇条目直接明了地捕捉了这些差异。

接下来我们考察罗马尼亚语中所谓的“附着词重叠”（clitic doubling）。在罗马尼亚语中，宾语可以由一个在人称、数和性上一致的语素“重叠”（doubled）。该语素通常被称为附着词（clitic），但其形态音系地位存在争议（Dobrovie-Sorin 1994, Monachesi 1998, Popescu 2000, Luís 2004）。罗马尼亚语的附着词重叠在 (36) 中示例，其中宾语 pe băiat 由附着词 l- 重叠：

#ex(36)[
  罗马尼亚语：\
  #grid(columns: (auto, auto, auto, auto), column-gutter: 0.6em, row-gutter: 0.15em, align: left,
    [L-am], [văzut], [pe], [băiat.],
    [3sg.m.acc-have.1sg], [seen], [acc], [boy]
  )\
  ‘我看见了那个男孩。’
]

在罗马尼亚语的某些方言中，所有有定宾语都被重叠（Tomić 2006: 第 4 章；Tomić 2008: 84；Hill 2013, Barbu & Toivonen 2018）。阿罗马尼亚方言（使用于阿尔巴尼亚、马其顿、罗马尼亚、保加利亚、塞尔维亚和克罗地亚）和梅格莱诺—罗马尼亚方言（使用于希腊和马其顿）就是这种情况。由于相关代词内在地是有定的，这些方言可以在 LFG 中用附着词词汇条目中的可选 pred 特征来分析，就像上面讨论的大多数 pro-drop 例子那样。

然而，在罗马尼亚语的其他方言中，包括标准变体，重叠仅限于带 pe 标记的、指人的有定宾语。例如，(37) 中非指人的直接宾语“蜗牛”不能由附着词重叠：

#ex(37)[
  罗马尼亚语：\
  #subex([a.], grid(columns: (auto,) * 3, column-gutter: 0.8em, row-gutter: 0.15em, align: left,
    [Am], [văzut], [melcul.],
    [have.1sg], [seen], [snail.def]
  ))\
  ‘我看见了那只蜗牛。’\
  #subex([b. #text(fill: c-accent)[\*]], grid(columns: (auto,) * 4, column-gutter: 0.6em, row-gutter: 0.15em, align: left,
    [L-am], [văzut], [(pe)], [melc.],
    [3sg.m-have.1sg], [seen], [acc], [snail]
  ))
]

当附着词单独出现时，它可以指非指人对象。例如，(38) 中的 l- 可以回指 melcul“蜗牛”：

#ex(38)[
  罗马尼亚语：\
  #grid(columns: (auto, auto), column-gutter: 0.8em, row-gutter: 0.15em, align: left,
    [L-am], [văzut.],
    [3sg.m.acc-have.1sg], [seen]
  )\
  ‘我看见了它/他。’
]

(38) 中的附着词也可以指一个指人的参与者。

该罗马尼亚语变体中重叠的限制表明，一致标记附着词和代词性附着词之间的差异超出了 pred 特征的有无。Barbu & Toivonen (2018) 详细阐述了这种分析的细节，其解释在此概述。他们遵循罗马尼亚语研究传统，把 pe 视为宾格标记（如 Cornilescu 2000），并指定其用于指人生命度；他们为代词性附着词和一致标记附着词设定了 (39) 中的词汇条目。

#block(width: 100%, breakable: false)[
#ex(39)[
  #grid(columns: (auto, 2.4em, auto), column-gutter: 0.6em, align: (left + top, left + top, left + top),
    grid(columns: (auto,), row-gutter: 0.26em,
      [*代词：*],
      [$ (arrow.t "pred") = "‘pro’" $],
      [$ (arrow.t "pers") = alpha $],
      [$ (arrow.t "num") = beta $],
      [$ (arrow.t "gend") = gamma $],
      [$ (arrow.t "case") = "acc" $],
      [$ (arrow.t "def") = + $],
    ),
    [],
    grid(columns: (auto,), row-gutter: 0.26em,
      [*一致标记：*],
      [$ (arrow.t "pers") = alpha $],
      [$ (arrow.t "num") = beta $],
      [$ (arrow.t "gend") = gamma $],
      [$ (arrow.t "case") =_c "acc" $],
      [$ (arrow.t "def") = + $],
    )
  )
]
]

变量 α、β 和 γ 仅仅代表不同的 pers、num 和 gend 特征，它们随使用哪个形式而变化：第一人称单数为 mă/m-，第二人称单数为 te，第三人称阳性单数为 îl/l-，等等。

(39) 中的两个条目只有非常细微的差别。代词具有 pred ‘pro’ 特征，而一致标记没有，这与我们在上面几个例子中看到的一样。然而，还有一个微小但重要的进一步差异：格对于代词被规定为定义等式（defining equation），对于一致标记则被规定为约束等式（constraining equation）。代词的常规定义等式直接向宾语 f-结构贡献一个 [case acc] 特征。约束等式要求一个 [case acc] 特征，但本身并不提供它。如果该特征没有以其他方式提供，一致标记就是不合法的。标记 pe 提供了所需的 acc 特征。这解释了为什么附着词不能在没有 pe 的情况下出现。当 pe 充当格标记时（pe 还有作为介词“在……上”的附加功能），它也被指定用于指人生命度，这间接解释了为什么只有指人宾语才能被重叠。

Tigău (2010, 2014) 报告说，一些罗马尼亚语使用者允许附着词与无定成分重叠：

#ex(40)[
  罗马尼亚语：\
  #grid(columns: (auto, auto, auto, auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.15em, align: left,
    [Petru], [(l-)a], [vizitat], [pe], [un], [prieten.],
    [Peter], [3sg.m-have.3sg], [visited], [acc], [a], [friend]
  )\
  ‘彼得拜访了一位朋友。’
]

即使是允许与无定宾语重叠的使用者，也只是有时允许。Tigău (2010, 2014) 论证道，被重叠的无定宾语获得具体（specific）解释（另见 Aoun 1981: 第 3 章）。

罗马尼亚语标准变体（由 (39) 刻画）与 Tigău 所描述的无定宾语重叠方言之间的差异，由 (41) 中的词汇条目捕捉：

#ex(41)[
  #grid(columns: (auto, 2.4em, auto), column-gutter: 0.6em, align: (left + top, left + top, left + top),
    grid(columns: (auto,), row-gutter: 0.26em,
      [*代词：*],
      [$ (arrow.t "pred") = "‘pro’" $],
      [$ (arrow.t "pers") = alpha $],
      [$ (arrow.t "num") = beta $],
      [$ (arrow.t "gend") = gamma $],
      [$ (arrow.t "case") = "acc" $],
      [$ (arrow.t "def") = + $],
    ),
    [],
    grid(columns: (auto,), row-gutter: 0.26em,
      [*一致标记：*],
      [$ (arrow.t "pers") = alpha $],
      [$ (arrow.t "num") = beta $],
      [$ (arrow.t "gend") = gamma $],
      [$ (arrow.t "case") =_c "acc" $],
      [$ (arrow.t "specific") = + $],
    )
  )
]

在该方言中，代词与标准方言相同，但一致标记被标记为具体性而非有定性。

在这里考察的两种罗马尼亚语方言中，一致标记附着词与代词性附着词之间的差异都超出了 pred 特征。同样，这种“分裂”在 LFG 的 pro-drop 解释下并不出乎意料，因为可选的 pred 特征实际上意味着存在两个词汇条目：一个一致标记和一个代词。

罗马尼亚语并不是唯一一种一致标记附着词与代词性附着词显著不同的罗曼语言。西班牙语的变体表现出与罗马尼亚语非常相似的附着词系统（例如见 Mayer 2017）。Andrews (1990) 和 Estigarribia (2013) 在 LFG 框架内分析拉普拉塔河西班牙语（Rioplatense Spanish），他们都为代词性附着词提出不同于一致附着词的条目，差异超出 pred 特征。Estigarribia 特别提出，一致标记具有一个具体性特征，而代词性附着词缺乏该特征，这将表明拉普拉塔河西班牙语的附着词与 (41) 所表示的罗马尼亚语附着词非常相似。

芬兰语的领属后缀提供了“词汇分裂”的又一个例子。标准芬兰语中的代词性领有者由独立代词加被领属名词上的后缀标记，或仅由后缀标记 (42)：

#ex(42)[
  芬兰语\
  #grid(columns: (auto, auto, auto, auto), column-gutter: 0.7em, row-gutter: 0.15em, align: left,
    [Jukka], [näkee], [(minun)], [ystävä-ni.],
    [Jukka], [sees], [my], [friend-1sg]
  )\
  ‘尤卡看见了（我的）朋友。’
]

在第一和第二人称中，独立代词是可选的，我们可以采用基本的 LFG pro-drop 分析：第一和第二人称领属后缀具有可选的 pred ‘pro’ 特征。

芬兰语领属后缀中 pred ‘pro’ 的可选性已在第 2 节提到。然而，第三人称后缀表现出更显著的分裂。当第三人称独立代词被省略、领属仅由第三人称后缀标记时，领有者必然受最小限定小句内主语的约束：

#block(width: 100%, breakable: false)[
#ex(43)[
  芬兰语\
  #grid(columns: (auto, auto, auto), column-gutter: 0.7em, row-gutter: 0.15em, align: left,
    [Jukka#sub[i]], [näkee], [ystävä-nsä#sub[i/∗j].],
    [Jukka], [sees], [friend-3]
  )\
  ‘尤卡看见了他（自己）的朋友。’
]
]

反过来，当独立代词出现时，领有者不能受主语约束：

#ex(44)[
  芬兰语\
  #grid(columns: (auto, auto, auto, auto), column-gutter: 0.7em, row-gutter: 0.15em, align: left,
    [Jukka#sub[i]], [näkee], [hänen#sub[∗i/j]], [ystävä-nsä.],
    [Jukka], [sees], [his/her], [friend-3]
  )\
  ‘尤卡看见了她的/他的朋友。’
]

在 Toivonen (2000) 的分析中，(43) 中的后缀是带 pred 特征的回指代词，而 (44) 中的后缀是不带 pred 特征的一致标记。这些条目还进一步不同：一致后缀仅限于与指人的个人代词一致（45a–45d），尽管代词性后缀可以受指人或非指人的名词和代词约束（45e）：

#ex(45)[
  芬兰语\
  #subex([a.], grid(columns: (auto,) * 4, column-gutter: 0.7em, row-gutter: 0.15em, align: left,
    [Jukka], [näkee], [Pekan], [ystävän.],
    [Jukka], [sees], [Pekka’s], [friend.acc]
  ))\
  ‘尤卡看见了佩卡的朋友。’\
  #subex([b. #text(fill: c-accent)[\*]], grid(columns: (auto,) * 4, column-gutter: 0.7em, row-gutter: 0.15em, align: left,
    [Jukka], [näkee], [Pekan], [ystävä-nsä.],
    [J.], [sees], [Pekka’s], [friend-3Px]
  ))\
  #subex([c.], grid(columns: (auto,) * 4, column-gutter: 0.7em, row-gutter: 0.15em, align: left,
    [Jukka], [näkee], [sen], [hännän.],
    [Jukka], [sees], [its], [tail.acc]
  ))\
  ‘尤卡看见了它的尾巴。’\
  #subex([d. #text(fill: c-accent)[\*]], grid(columns: (auto,) * 4, column-gutter: 0.7em, row-gutter: 0.15em, align: left,
    [Jukka], [näkee], [sen], [häntää-nsä.],
    [Jukka], [sees], [its], [tail-3Px]
  ))\
  #subex([e.], grid(columns: (auto,) * 3, column-gutter: 0.7em, row-gutter: 0.15em, align: left,
    [Se/koira#sub[i]], [heiluttaa], [häntää-nsä#sub[i].],
    [It/dog], [wags], [tail.part-3Px]
  ))\
  ‘它/那只狗正在摇它的尾巴。’
]

因此，芬兰语的代词性领属系统提供了又一个例子，其中 pro-drop 涉及两个同音但在句法上相当不同的词汇条目：一个一致标记和一个代词。就芬兰语第三人称领属后缀而言，代词受回指约束且没有生命度限制。一致标记仅与不受回指约束的、指人的个人代词一致。对于类似于上面概述的阿拉伯语主语标记和罗马尼亚语宾语附着词分析的词汇形式化，见 Toivonen (1996, 2000)。对于不同的分析，以及更多数据和参考文献和对 LFG 分析的批评，见 Humarniemi & Brattico (2015)。

本节我们将考察的最后一种语言是帕金卢库诺什莫特洛克语（Pakin Lukunosh Mortlockese）。莫特洛克语数据和概括来自 Odango (2014)。Odango 论证道，这种密克罗尼西亚语言的第三人称单数宾语标记表现出并入代词和及物性标记之间的分裂。他进一步表明，其他宾语后缀（第一和第二人称后缀以及第三人称复数后缀）不涉及分裂；它们专门起并入宾语代词的作用（Odango 沿用 Bresnan & Mchombo 1987 的术语，称之为“回指一致”）。例 (46) 示例了第二人称单数宾语后缀，它不能与独立代词共现：

#ex(46)[
  Mortlockese（莫特洛克语）\
  #grid(columns: (auto, auto, auto), column-gutter: 0.9em, row-gutter: 0.15em, align: left,
    [I=aa], [wor-o-k], [(\*een).],
    [1sg.sbj-realis], [see-th-2sg.obj], [2sg]
  )\
  ‘我看见你。’
]

当没有独立宾语时，第三人称单数标记也是并入代词：

#ex(47)[
  Mortlockese（莫特洛克语）\
  #grid(columns: (auto,) * 2, column-gutter: 0.9em, row-gutter: 0.15em, align: left,
    [anga-i-tou], [mwo],
    [take-3sg.obj-downward], [please]
  )\
  ‘请把它拿下来。’
]

这里宾语标记译为“它”，但也可以译为“他”或“她”。代词性第三人称单数标记具有 pred 特征 ‘pro’。

与其他宾语后缀不同，第三人称单数后缀可以与宾语共现。当它共现时，对宾语没有数限制。Odango 论证道，当后缀与宾语共现时，它是一个一般及物性标记。在 (48) 中，后缀与第三人称复数宾语一致：

#ex(48)[
  Mortlockese（莫特洛克语）\
  #grid(columns: (auto,) * 5, column-gutter: 0.7em, row-gutter: 0.15em, align: left,
    [Ngaan], [i=sán], [mwo], [shuu-{nge-i/#text(fill: c-accent)[\*]nge-er}], [mwáán=kewe.],
    [1sg.emph], [1sg.sbj=neg.pot], [yet], [meet-th-3sg.obj/th-3pl.obj], [man=dist.pl]
  )\
  ‘至于我，我还没有遇见那些男人。’
]

注意，第三人称复数标记在 (48) 中不可接受，因为它仅起带 pred ‘pro’ 的代词作用，因此不能与宾语 mwáán=kewe 共现。

按照 Odango 的看法，及物性标记后缀对许多使用者来说一般限于第三人称，但一些使用者也接受及物性标记与第一或第二人称独立代词共现的例子。#box[#footnote[独立代词只与借词以及少数不能屈折的动词一起出现（Odango 2014）。]] 他提供了以下例子，一些较年轻的使用者接受它：

#ex(49)[
  Mortlockese（莫特洛克语）\
  #grid(columns: (auto,) * 3, column-gutter: 0.8em, row-gutter: 0.15em, align: left,
    [R-aa], [wér-e-i], [kiish.],
    [3pl.subj-realis], [see-th-3sg.obj], [1pl.incl]
  )\
  ‘他们看见我们（包括式）。’
]

然而，对大多数使用者来说，及物性标记似乎限于第三人称。Odango (2014) 报告了关于及物性标记使用的另一个限制：它似乎受有定性或具体性之一的限制。Odango 还指出了关于该标记确切用法的有趣年龄和地理变异。变异的细节很有趣，但这里仍将搁置。

基本概括是清楚的：第三人称单数宾语标记已分裂为代词性后缀和及物性标记。Odango (2014) 将他的讨论与 Bresnan & Mchombo (1987) 联系起来，但他没有提供莫特洛克语的形式分析。然而，他所提供证据支持的概括可以用以下标记 -i 的词汇条目来捕捉：

#ex(50)[
  #grid(columns: (auto, 2.4em, auto), column-gutter: 0.6em, align: (left + top, left + top, left + top),
    grid(columns: (auto,), row-gutter: 0.26em,
      [*代词：*],
      [$ (arrow.t "obj pred") = "‘pro’" $],
      [$ (arrow.t "obj definite") = + $],
      [$ (arrow.t "obj pers") = 3 $],
      [$ (arrow.t "obj num") = "sg" $],
    ),
    [],
    grid(columns: (auto,), row-gutter: 0.26em,
      [*及物性标记：*],
      [$ (arrow.t "obj definite") = + $],
      [$ (arrow.t "obj pers") = 3 $],
    )
  )
]

(50) 中的词汇条目是尝试性的，但足以说明相关的词汇分裂。第三人称单数后缀的代词版本很直接。由于它提供 pred 特征，它不能与独立宾语共现。然而，该后缀的及物性标记版本要求有独立宾语。带有 (↑obj) 特征确保在词尾所附着的动词对应的 f-结构中存在 obj 功能。由于完整性条件，这个宾语功能需要 pred 特征，而该特征由 c-结构中的适当宾语提供。及物性标记的词汇条目包含一个第三人称宾语特征。然而，对于允许它与第一和第二人称代词共现的使用者（见 (49)），该词汇条目将不包含 pers 特征。这里我假定及物性标记被指定为有定性，但 Odango 暗示不清楚相关特征是有定性还是具体性。这个点也可能是使用者变异的问题。无论如何，及物性标记条目可以修改为包含具体性特征而非有定性特征。

尽管帕金卢库诺什莫特洛克语数据涉及变异和有待进一步研究的要点，但清楚的是，第三人称单数宾语标记涉及分裂。Odango 论证道，这种分裂是代词与及物性标记之间的分裂。从历史角度看，这种分裂的出现并不令人惊讶：宾语标记常常语法化为及物性标记，有时经由宾语一致标记（Lehmann 2002, Mayer 2017, Widmer 2018）。

总之，假定并入语素具有双重功能并同时对应于一致标记和代词的 pro-drop 分析，会导向这样一个预测：该语素的两个版本可以独立变化并进一步分化。本节考察了多个例子，表明这种情况确实发生。我们考察的例子来自标准阿拉伯语主语标记、罗马尼亚语宾语附着词重叠、芬兰语领属标记和莫特洛克语宾语标记。在前三种情况中，语素的代词版本表现出与相应一致标记语素不同的特征。在莫特洛克语的情况中，我们采纳了 Odango 的提议：第三人称单数并入代词的非代词版本是及物性标记。

#sec[没有一致标记的 pro-drop]

本章的重点一直是那些关于脱落论元的信息在中心词上编码为并入代词的情况。然而，有时代词被省略，尽管中心词上没有相应的形态。篇章代词脱落（discourse pro-drop）就是这种情况。本节将简要回顾关于这类 pro-drop 的一些 LFG 研究，尽管它不涉及形态上的代词并入。

汉语和日语缺乏形态一致标记，但仍然允许论元省略。一个来自 Luke et al. (2001) 的粤语例子见 (51)：

#ex(51)[
  粤语（谈论狗）\
  #grid(columns: (auto,) * 3, column-gutter: 0.8em, row-gutter: 0.15em, align: left,
    [wui5-m4-wui5], [beng6], [gaa3],
    [will-not-will], [ill], [part]
  )\
  ‘（它们 = 那些狗）会生病吗？’
]

这种代词省略被称为篇章代词脱落（discourse pro-drop）或激进代词脱落（radical pro-drop）。篇章代词脱落与和一致标记相联系的 pro-drop 有实质差异（Neeleman & Szendrői 2007, Sigurðsson 2011, Irgens 2017），#box[#footnote[有研究论证道，篇章代词脱落实际上更像一般名词性省略而非 pro-drop（Irgens 2017）。]]尽管它们出现的语用条件相似，而这些条件也是日耳曼诸语言中弱代词省略出现的条件（Sigurðsson 2011, Rosén 1998 及其中引用的参考文献）。Luke et al. (2001) 聚焦于省略的主语，在 LFG 中分析粤语篇章代词脱落。他们提出了特定的篇章—语用标准来解释空主语如何获得解释。他们还在 c-结构中设定了一个空主语节点，这使得他们的分析从主流 LFG 视角看不太寻常，因为在主流 LFG 中，空的 c-结构材料被认为不必要且计算代价高而受到避免。

Rosén (1998) 为越南语发展了一种不同的 LFG 分析。越南语允许主语、宾语和第二宾语（objθ）被省略，尽管中心词上没有形态来表明被省略成分的特征。Rosén (1998: 146) 的两个例子见 (52)：

#ex(52)[
  越南语\
  #subex([a.], grid(columns: (auto,) * 4, column-gutter: 0.8em, row-gutter: 0.15em, align: left,
    [Ăn], [ít], [cỏ], [lắm.],
    [eat], [few], [grass], [very]
  ))\
  ‘（它）吃很少的草。’\
  #subex([b.], grid(columns: (auto,) * 8, column-gutter: 0.45em, row-gutter: 0.15em, align: left,
    [Ông Ba], [tặng], [một], [bó], [hoa], [hồng], [hôm], [nọ.],
    [Mr. Ba], [give], [one], [bunch], [flower], [pink], [day], [other]
  ))\
  ‘巴先生那天送了（她）一束粉红色的玫瑰。’
]

在 Rosén 的分析中，脱落的代词（上面例子中的“它”和“她”）不在 c-结构中表示。在 f-结构中，它们被表示为相关的语法功能。pred ‘pro’ 特征由 S 的短语结构规则中针对 subj 的可选等式以及 VP 规则中针对 obj 和 objθ 的可选等式贡献。因此，带 pro-drop 的越南语例子的 f-结构看起来与 c-结构中确实包含显性代词的例子相当相似，也与意大利语式 pro-drop 语言（其中其他形态提供代词性信息）的 f-结构相似。一个差别在于，越南语中 pro-drop 语法功能的 f-结构不包含人称和数信息。根据 Rosén 的看法，理解空代词在越南语中如何指派指称的关键在于语义结构（s-结构）和篇章结构（d-结构）。与 f-结构信息一样，未发音代词的 s-结构所需的语义图式由 c-结构规则贡献。这些图式包括基本的语义信息，例如关于论元—功能映射的规定。

Rosén (1998) 强调，脱落代词的解释并不依赖于猜测。根据 Rosén (1998: 第 7 章)，代词省略的一个条件是所指给定性（referential givenness），即存在唯一指称的预设。另一个重要条件是关系给定性（relational givenness）：在语境中相对于动词而言，预期的指涉对象是清楚的。#box[#footnote[根据 Rosén 对篇章条件的形式分析，空代词必须始终是 d-结构中 tail 值的一部分，其中 tail 被理解为句子的 s-结构减去 link 和 focus 的值。]] 例如，当动词与紧邻前述语境中的动词相同时，就是这种情况。在这种情况下，动词所指事件的参与者保持不变，可以被省略。例如，如果有人问“Sarah 煮了肉吗？”，而回答重复了动词“煮”，那么在越南语中不包含任何代词，因为很清楚参与者保持不变。关系给定性的另一个例子是“Sarah 买了一些肉并（她）煮了（它）”，在越南语对应表达中，主语代词和宾语代词都可以省略。空代词的使用表明说话者确信命题内容明确说明了为论元提供哪些指涉对象（Rosén 1998: 137）。

Butt & King (1997) 表明，印地语/乌尔都语中的 pro-drop 不一定与一致相联系，并且像 Rosén 一样，他们主张基于篇章的解释。他们论证道，代词只有在是延续话题或被背景化的信息时才能被省略，并且他们把分析建立在独立的信息结构（i-结构）语言层级上。#box[#footnote[Rosén (1998) 使用 d(iscourse)-结构（篇章结构）这一标签，Butt & King (1997) 使用 i(nformation)-结构（信息结构）来形式化同一类现象。Zaenen 2023 [本卷] 全面概述了 LFG 中关于 i-s 和 d-s 的研究。她把术语 i-s 保留给句内信息，把 d-s 保留给更大的篇章单位。]] Butt (2007) 将 Butt & King 的分析扩展到旁遮普语。Butt & King (2000)、Luke et al. (2001) 和 Rosén (1998) 所发展的分析彼此差异显著，这表明在 LFG 内部对篇章代词脱落还有更多（或许是跨语言的）研究空间。总体而言，篇章结构在 LFG 中受到的关注少于其他语言表征层级，但关于重要提议，见 King & Zaenen (2004)、Dalrymple et al. (2018) 以及这些著作中引用的参考文献。

还有另一种代词省略类型是话题脱落（topic drop），它出现在若干日耳曼语言中，(53) 的瑞典语例子作了示例：

#block(width: 100%, breakable: false)[
#ex(53)[
  瑞典语\
  #grid(columns: (auto,) * 5, column-gutter: 0.7em, row-gutter: 0.15em, align: left,
    [Kommer], [kanske], [att], [sakna], [det.],
    [come], [perhaps], [to], [miss], [it]
  )\
  ‘[我/我们/他们……]也许会想念它。’
]
]

瑞典语动词不携带一致标记，脱落成分的解释由语境提供。在这两个方面，话题脱落与篇章代词脱落相似。然而，话题脱落受到更多限制，只有句子左缘的成分才能被脱落（Neeleman & Szendrői 2007, Sigurðsson & Maling 2008, Sigurðsson 2011）。话题脱落尚未在 LFG 中得到广泛处理，但 Berman (1996) 提供了对德语中该现象的分析。

#sec[小结]

本章的重点是 LFG 的代词并入理论，以及名词、独立代词、并入代词和一致标记之间的互动。对规则 pro-drop 的分析以中心词上的人称、数和性标记为中心，这些标记常在一致标记和代词之间存在歧义。换言之，该标记是一个并入的代词，否则它只是与一个独立代词或名词一致。

各语言在代词性信息究竟如何在形态句法上表达方面存在差异，许多不同的系统已经用 LFG 分析捕捉，这些分析以基本的一致标记—代词歧义为出发点。本章提供的文献概述说明了，如何通过诉诸特征、特征合一以及独立语言层级之间的映射，在形式上理解类型学多样性。

LFG 的代词并入和 pro-drop 理论与关于代词形式和一致标记语法化的研究很好地吻合。第 4 节论证道，尽管 LFG 在技术上并不提供实质性的历史解释，但该框架提供了适合建模已证实的历时变化和趋势的形式工具。

一致标记与代词之间的歧义可以导致进一步区分代词性语素和一致语素的变化。这种漂移并不罕见，第 5 节的例子说明了这一点。许多语言的一致语素在明确而重要的方面不同于并入代词。例如，芬兰语第三人称领属后缀在其一致用法中仅限于非回指的指人个人代词，但在其代词用法中没有生命度限制且必须受回指约束。

最后，本章第 6 节简要回顾了一些不涉及代词并入、也没有任何形态表明被省略篇章参与者人称和数的 pro-drop 的 LFG 解释。这些情况在许多方面都很有趣。第一，它们说明了篇章—语用原则对代词解释的重要性。第二，这些情况对 LFG 的 f-结构理论提出了一个有趣的挑战。完整性原则规定语义论元需要 pred 特征，而在篇章代词脱落的情况下，参与者没有音系实现，该特征从何而来并不明显。

总之，最早由 Fassi Fehri (1984, 1988) 和 Bresnan & Mchombo (1987) 提出的关于代词并入与一致的基本 LFG 理论至今仍被采用。在过去的四十年中，该理论一直被用作一种工具，以深入了解大量语言中 pro-drop 的细节。

#sec[致谢]

我要感谢三位匿名审稿人非常透彻且富有洞见的评论。我还要感谢 Raj Singh、Victoria Rosén、Mary Dalrymple、Roxana-Maria Barbu 和 Katie Van Luven 对本章早期版本提出的有益意见。由于收到的反馈，本文得到了很大改进，但我要强调，所有遗留的错误和误解都是我自己的责任。

#refhead()

#refitem[Alonso-Ovalle, Luis, Charles Clifton, Susana Fernández-Solera & Lyn Frazier. 2002. Null vs. overt pronouns and the topic-focus articulation in Spanish. Journal of Italian Linguistics 14(2). 151–169.]

#refitem[Alsina, Alex. 2020. Obligatory clitic expression, clitic omission, and the morphology-syntax interface. In Miriam Butt & Ida Toivonen (eds.), Proceedings of the LFG ’20 conference, 5–25. Stanford: CSLI Publications.]

#refitem[Andrews, Avery D. 1990. Unification and morphological blocking. Natural Language & Linguistic Theory 8(4). 507–557. DOI: 10.1007/bf00133692.]

#refitem[Aoun, Joseph. 1981. The formal nature of anaphoric relations. Cambridge, MA: Massachusetts Institute of Technology. (Doctoral dissertation).]

#refitem[Arnold, Jennifer. 2013. Information status relates to production, distribution, and comprehension. Frontiers in Psychology 4. 235. DOI: 10.3389/fpsyg.2013.00235.]

#refitem[Ashton, Ethel O. 1944. Swahili grammar (including intonation). London: Longmans, Green & Co.]

#refitem[Attia, Mohammed. 2008. Alternate agreement in Arabic. Presented at the Parallel Grammar (ParGram) Meeting, Istanbul, Turkey.]

#refitem[Austin, Peter K. & Joan Bresnan. 1996. Non-configurationality in Australian aboriginal languages. Natural Language & Linguistic Theory 14(2). 215–268. DOI: 10.1007/bf00133684.]

#refitem[Barbu, Roxana-Maria & Ida Toivonen. 2018. Romanian object clitics: Grammaticalization, agreement and lexical splits. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’18 conference, 67–87. Stanford: CSLI Publications.]

#refitem[Barrett-Keach, Camillia. 1995. Subject and object markers as agreement and pronoun incorporation in Swahili. In Akinbiyi Akinlabi (ed.), Theoretical approaches to African linguistics (Trends in African Linguistics 1), 109–116. Trenton, NJ: Africa World Press.]

#refitem[Bayanati, Shiva & Ida Toivonen. 2019. Humans, animals, things and animacy. Open Linguistics 5. 156–170. DOI: 10.1515/opli-2019-0010.]

#refitem[Bayram, Faith. 2013. The acquisition of Turkish by heritage speakers: A processability approach. Newcastle upon Tyne: Newcastle University. (Doctoral dissertation).]

#refitem[Beletskiy, Stanislav & Mark Paul Diyammi. 2010. A phonological and morphological sketch of Isanzu lect (Bantu, Tanzania). Journal of Siberian Federal University, Humanities & Social Sciences 12(1). 4–19. DOI: 10.17516/1997-1370-0376.]

#refitem[Berman, Judith. 1996. Topicalization vs. left dislocation of sentential arguments in German. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’96 conference. Stanford: CSLI Publications.]

#refitem[Bond, Oliver. 2016. Negation through reduplication and tone: Implications for the lexical functional grammar/paradigm function morphology interface. Journal of Linguistics 52. 277–310.]

#refitem[Bresnan, Joan, Ash Asudeh, Ida Toivonen & Stephen Wechsler. 2016. Lexical-Functional Syntax. 2nd edn. (Blackwell Textbooks in Linguistics 16). Malden, MA: Wiley-Blackwell.]

#refitem[Bresnan, Joan & Sam A. Mchombo. 1987. Topic, pronoun, and agreement in Chicheŵa. Language 63(4). 741–782. DOI: 10.2307/415717.]

#refitem[Burzio, Luigi. 1986. Italian syntax: A Government-Binding approach. Dordrecht: Reidel.]

#refitem[Butt, Miriam. 2007. The role of pronominal suffixes in Punjabi. In Annie Zaenen, Jane Simpson, Tracy Holloway King, Jane Grimshaw, Joan Maling & Christopher Manning (eds.), Architectures, rules, and preferences: Variations on themes by Joan W. Bresnan. Stanford: CSLI Publications.]

#refitem[Butt, Miriam & Tracy Holloway King. 1997. Null elements in discourse structure. Unpublished manuscript intended for publication in the Proceedings of the NULLS Seminar. http://ling.uni-konstanz.de/pages/home/butt/main/papers/nulls97.pdf.]

#refitem[Cardinaletti, Anna. 2014. Cross-linguistic variation in the syntax of subjects. In M. Carme Picallo (ed.), Linguistic variation in the Minimalist framework, 82–107. Oxford: Oxford University Press. DOI: 10.1093/acprof:oso/9780198702894.003.0005.]

#refitem[Chomsky, Noam. 1981. Lectures on government and binding. Dordrecht: Foris Publications. DOI: 10.1515/9783110884166.]

#refitem[Comrie, Bernard. 1981. Language universals and linguistic typology. Chicago: University of Chicago Press.]

#refitem[Coppock, Elizabeth & Stephen Wechsler. 2010. Less-travelled paths from pronoun to agreement: The case of the Uralic objective conjugations. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’10 conference, 165–185. Stanford: CSLI Publications.]

#refitem[Cornilescu, Alexandra. 2000. Notes on the interpretation of the prepositional accusative. Bucharest Working Papers in Linguistics 2(1). 91–106.]

#refitem[Dahlstrom, Amy. 1991. Plains Cree morphosyntax. New York: Garland.]

#refitem[Dalrymple, Mary. 2015. Morphology in the LFG architecture. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’15 conference, 64–83. Stanford: CSLI Publications.]

#refitem[Dalrymple, Mary, Dag T. Haug & John J. Lowe. 2018. Integrating LFG’s binding theory with PCDRT. Journal of Language Modelling 6(1). 87–129. DOI: 10.15398/jlm.v6i1.204.]

#refitem[Dalrymple, Mary, John J. Lowe & Louise Mycock. 2019. The Oxford reference guide to Lexical Functional Grammar. Oxford: Oxford University Press. DOI: 10.1093/oso/9780198733300.001.0001.]

#refitem[Dalrymple, Mary & Irina Nikolaeva. 2011. Objects and information structure (Cambridge Studies in Linguistics). Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511993473.]

#refitem[Dione, Cheikh M. Bamba. 2019. Clause structure, pro-drop and control in Wolof: An LFG/XLE perspective. Nordic Journal of African Studies 28(3). 1–26.]

#refitem[Dobrovie-Sorin, Carmen. 1994. The syntax of Romanian: Comparative studies in Romance. Berlin/New York: Walter de Gruyter. DOI: 10.1515/9783110886597.]

#refitem[Estigarribia, Bruno. 2013. Rioplatense Spanish clitic doubling and “tripling” in Lexical-Functional Grammar. In Chad Howe, Sarah E. Blackwell & Margaret Lubbers Quesada (eds.), Selected proceedings of the 15th Hispanic Linguistics Symposium, 297–309. Somerville, MA: Cascadilla Proceedings Project.]

#refitem[Fassi Fehri, Abdelkader. 1984. Agreement in Arabic, binding and coherence. Presented at the Conference on Agreement in Natural Language, Stanford University.]

#refitem[Fassi Fehri, Abdelkader. 1988. Agreement in Arabic, binding and coherence. In Michael Barlow & Charles A. Ferguson (eds.), Agreement in natural language, 107–158. Stanford: CSLI Publications.]

#refitem[Fassi Fehri, Abdelkader. 1993. Issues in the structure of Arabic clauses and words. Dordrecht: Kluwer Academic Publishers. DOI: 10.1007/978-94-017-1986-5.]

#refitem[Givón, Talmy. 1976. Topic, pronoun and grammatical agreement. In Charles N. Li (ed.), Subject and topic, 151–188. New York: Academic Press.]

#refitem[Haegeman, Liliane. 1990. Understood subjects in English diaries. Multilingua 9(2). 157–199.]

#refitem[Haug, Dag. 2023. Agreement. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 193–218. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185942.]

#refitem[Hill, Virginia. 2013. The direct object marker in Romanian: A historical perspective. Australian Journal of Linguistics 33(2). 140–151. DOI: 10.1080/07268602.2013.814527.]

#refitem[Holmberg, Anders. 2010. Null subject parameters. In Theresa Biberauer, Anders Holmberg, Ian Roberts & Michelle Sheehan (eds.), Parametric variation: Null subjects in Minimalist theory, 88–124. Cambridge, UK: Cambridge University Press.]

#refitem[Holmberg, Anders. Forthcoming. Null subjects in Finnish and the typology of pro-drop. In Anne Tamm & Anne Vainikka (eds.), Uralic syntax, 1–30. Cambridge, UK: Cambridge University Press.]

#refitem[Hopper, Paul J. & Elizabeth Closs Traugott. 2003. Grammaticalization. 2nd edn. (Cambridge Textbooks in Linguistics). Cambridge, UK: Cambridge University Press. DOI: 10.1017/CBO9781139165525.]

#refitem[Hoyt, Frederick. 2004. Subject-verb agreement in Modern Standard Arabic: An LFG implementation in the Xerox Language Engineering Environment. Unpublished manuscript, University of Texas, Austin.]

#refitem[Hualde, José Ignacio. 1989. Double object constructions in KiRimi. In Paul Newman & Robert Botne (eds.), Current approaches to African linguistics 5, 179–190. Dordrecht: Foris Publications. DOI: 10.1515/9783112420089-014.]

#refitem[Humarniemi, Saara & Pauli Brattico. 2015. The development of bound pronominal paradigms. Finno-Ugric Languages and Linguistics 9(1–2). 2–41.]

#refitem[Irgens, Benedicte Mosby. 2017. Person deixis in Japanese and English: A contrastive functional analysis. Bergen: University of Bergen. (Doctoral dissertation).]

#refitem[Katamba, Francis. 2003. Bantu nominal morphology. In Derek Nurse & Gérard Philippson (eds.), The Bantu languages, 103–120. London: Routledge.]

#refitem[King, Tracy Holloway & Annie Zaenen. 2004. F-structures, information structure, and discourse structure. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’04 conference. Stanford: CSLI Publications.]

#refitem[Laczkó, Tibor. 2017. Modelling (in)definiteness, external possessors and (typological) variation in Hungarian possessive DPs. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’17 conference, 243–263. Stanford: CSLI Publications.]

#refitem[Lehmann, Christian. 2002. Thoughts on grammaticalization. 2nd edn. Erfurt: Arbeitspapiere des Seminars für Sprachwissenschaft der Universität Erfurt.]

#refitem[Lowe, John J. 2016. Clitics: Separating syntax and prosody. Journal of Linguistics 52(2). 375–419.]

#refitem[Luís, Ana. 2004. Clitics as morphology. Colchester, UK: University of Essex. (Doctoral dissertation).]

#refitem[Luke, Kang Kwong, Adams Bodomo & Owen Nancarrow. 2001. The subject condition in Cantonese. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’01 conference, 359–379. Stanford: CSLI Publications.]

#refitem[Mayer, Elisabeth. 2017. Spanish clitics on the move: Variation in time and space. Berlin: De Gruyter Mouton. DOI: 10.1515/9781614514213.]

#refitem[McCloskey, James & Kenneth Hale. 1984. On the syntax of person-number inflection in Modern Irish. Natural Language & Linguistic Theory 1. 487–533.]

#refitem[Mithun, Marianne. 1988. The development of bound pronominal paradigms. In Winfred P. Lehmann & Helen-Jo Jakusz Hewitt (eds.), Language Typology 1988: Typological models in the service of reconstruction, 85–104. Amsterdam: John Benjamins. DOI: 10.1075/cilt.81.07mit.]

#refitem[Monachesi, Paola. 1998. The morphosyntax of Romanian cliticization. In P. Coppen, H. van Halteren & L. Teunissen (eds.), Proceedings of Computational Linguistics in the Netherlands 1997, 99–118.]

#refitem[Morimoto, Yukiko. 2002. Prominence mismatches and differential object marking in Bantu. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’02 conference, 292–314. Stanford: CSLI Publications.]

#refitem[Neeleman, Ad & Kriszta Szendrői. 2007. Radical pro drop and the morphology of pronouns. Linguistic Inquiry 4(38). 671–714. DOI: 10.1162/ling.2007.38.4.671.]

#refitem[Odango, Emerson Lopez. 2014. The status of subject and object markers in Pakin Lukunosh Mortlockese. Oceanic Linguistics 53(1). 110–135. DOI: 10.1353/ol.2014.0004.]

#refitem[Olson, Howard S. 1964. The phonology and morphology of Ri̧mi. Hartford, CT: Hartford Seminary. (Doctoral dissertation).]

#refitem[Pešková, Andrea. 2013. Experimenting with pro-drop in Spanish. SKY Journal of Linguistics 26. 117–149.]

#refitem[Popescu, Alexandra. 2000. The morphophonology of the Romanian clitic sequence. Lingua 110. 773–799. DOI: 10.1016/s0024-3841(00)00016-4.]

#refitem[Rákosi, György & Tibor Laczkó. 2011. Inflecting spatial particles and shadows of the past in Hungarian. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’11 conference, 440–460. Stanford: CSLI Publications.]

#refitem[Riedel, Kristina. 2009. The syntax of object marking in Sambaa: A comparative Bantu perspective. Utrecht: LOT – Netherlands Graduate School of Linguistics. (Doctoral dissertation).]

#refitem[Rosén, Victoria. 1998. Topics and empty pronouns in Vietnamese. Bergen: University of Bergen. (Doctoral dissertation).]

#refitem[Sadler, Louisa. 1997. Clitics and the structure-function mapping. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’97 conference. Stanford: CSLI Publications.]

#refitem[Siewierska, Anna. 1999. From anaphoric pronoun to grammatical agreement marker: Why objects don’t make it. Folia Linguistica 33(2). 225–252. DOI: 10.1515/flin.1999.33.1-2.225.]

#refitem[Sigurðsson, Halldór Ármann. 2011. Conditions on argument drop. Linguistic Inquiry 2(42). 267–304. DOI: 10.1162/ling_a_00042.]

#refitem[Sigurðsson, Halldór Ármann & Joan Maling. 2008. Argument drop and the Empty Left Edge Condition. Working Papers in Scandinavian Syntax 81. 1–27.]

#refitem[Strunk, Jan. 2004. Possessive constructions in Modern Low Saxon. Stanford: Stanford University. (MA thesis).]

#refitem[Strunk, Jan. 2005. Pro-drop in nominal possessive constructions. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’05 conference, 447–467. Stanford: CSLI Publications.]

#refitem[Sulger, Sebastian. 2010. Analytic and synthetic verb forms in Irish – an agreement-based implementation in LFG. In Manfred Pinkal, Ines Rehbein, Sabine Schulte im Walde & Angelika Storrer (eds.), Semantic approaches in natural language processing: Proceedings of the Conference on Natural Language Processing 2010, 169–174. Saarbrücken: Saarland University Press.]

#refitem[Tigău, Alina Mihaela. 2010. Towards an account of differential object marking in Romanian. Bucharest Working Papers in Linguistics 12(1). 137–158.]

#refitem[Tigău, Alina Mihaela. 2014. Specificity effects with clitic doubling and pe marking. Bucharest Working Papers in Linguistics 16(1). 43–62.]

#refitem[Toivonen, Ida. 1996. Finnish possessive suffixes in Lexical-Functional Grammar. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’96 conference. Stanford: CSLI Publications.]

#refitem[Toivonen, Ida. 2000. The morphosyntax of Finnish possessives. Natural Language & Linguistic Theory 18(3). 579–609. DOI: 10.1023/A:1006424127728.]

#refitem[Toivonen, Ida. 2001. Language change, lexical features and Finnish possessors. In Miriam Butt & Tracy Holloway King (eds.), Time over matter: Diachronic perspectives on morphosyntax, 209–225. Stanford: CSLI Publications.]

#refitem[Toivonen, Ida. 2003. The phrase structure of non-projecting words: A case study of Swedish particles (Studies in Natural Language and Linguistic Theory 58). Dordrecht: Kluwer Academic Publishers.]

#refitem[Tomić, Olga Mišeska. 2006. Balkan sprachbund morphosyntactic features (Studies in Natural Language and Linguistic Theory 67). Dordrecht: Springer. DOI: 10.1007/1-4020-4488-7.]

#refitem[Tomić, Olga Mišeska. 2008. Towards grammaticalization of clitic doubling: Clitic doubling in Macedonian and neighbouring languages. In Dalina Kallulli & Liliane Tasmowski (eds.), Clitic doubling in the Balkan languages, 65–87. Amsterdam/Philadelphia: John Benjamins. DOI: 10.1075/la.130.06mis.]

#refitem[van Gelderen, Elly. 2011. The linguistic cycle: Language change and the language faculty. Oxford: Oxford University Press.]

#refitem[van Rijn, Marlou. 2016. The grammaticalization of possessive person marking: A typological approach. Transactions of the Philological Society 114(2). 233–276. DOI: 10.1111/1467-968x.12077.]

#refitem[Wechsler, Stephen & Larisa Zlatić. 2003. The many faces of agreement. Stanford: CSLI Publications.]

#refitem[Weir, Andrew. 2008. Subject pronoun drop in informal English. Edinburgh: University of Edinburgh. (MA thesis).]

#refitem[Widmer, Manuel. 2018. Transitivity markers in West Himalayish: Synchronic and diachronic considerations. Linguistics of the Tibeto-Burman Area 41(1). 75–105. DOI: 10.1075/ltba.17011.wid.]

#refitem[Woolford, Ellen. 1999. Animacy hierarchy effects on object agreement. In Paul Ketey (ed.), New dimensions in African linguistics (Trends in African Linguistics 3), 109–116. Trenton, NJ: Africa World Press.]

#refitem[Zaenen, Annie. 2023. Information structure. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 823–853. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185972.]
