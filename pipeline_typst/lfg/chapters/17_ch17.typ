#import "../template.typ": *

// 与 template.typ 中的 refitem 版式一致
#let refitem(body) = block(width: 100%, above: 0pt, below: 0.42em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.3em, justify: false, leading: 0.72em)
  #set text(size: 8.9pt)
  #body
]

// ---------------- 绘图辅助函数 ----------------
#let clabel(x, y, body, ..args) = {
  let size = if args.pos().len() > 0 { args.pos().at(0) } else { 7.8pt }
  draw.content((x, y), text(size: size, body))
}
#let cline(x1, y1, x2, y2, dash: false) = draw.line((x1, y1), (x2, y2),
  stroke: if dash { (paint: luma(45), thickness: 0.5pt, dash: "dashed") } else { 0.5pt + luma(45) })
#let carrow(x1, y1, x2, y2) = draw.line((x1, y1), (x2, y2),
  mark: (end: ">", fill: luma(20), scale: 0.45), stroke: 0.5pt + luma(30))
#let cbiarrow(x1, y1, x2, y2) = draw.line((x1, y1), (x2, y2),
  mark: (start: ">", end: ">", fill: luma(20), scale: 0.45), stroke: 0.5pt + luma(30))
#let cbox(x, y, w, h, body, size: 7.8pt) = {
  draw.rect((x - w / 2, y - h / 2), (w, h), stroke: 0.45pt + luma(70), fill: white, radius: 0.05)
  draw.content((x, y), text(size: size, body))
}

#chap(17, [韵律及其接口])
#byline[蒂娜·伯格尔（Tina Bögel）]
#affil[康斯坦茨大学（University of Konstanz）]

#abstract[
LFG 历来高度重视句法与语义，但过去二十年里，在把 p（音系）结构整合进 LFG 方面取得了显著进展。本章首先简要介绍韵律分析的重要概念，并概述广泛采用的句法—韵律接口研究方法。第二部分综述把 p-结构及其接口整合进 LFG 的各种提议，特别关注每种方法背后的架构假设及其对语法架构所产生的后果。
]

#block(width: 100%, above: 0em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #set text(size: 8.4pt, fill: luma(85))
  Tina Bögel. 2023. Prosody and its interfaces. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 779–821. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185970.
]

#sec[引言]

LFG 历来高度重视句法与语义。然而，随着人们认识到韵律信息能够显著促进语言分析，并且常常对意义的正确解读至关重要（例如，以韵律方式消解句法歧义结构，或正确解读信息结构），过去二十年在把韵律结构整合进 LFG 方面取得了显著进展。

LFG 假定语法的不同方面（即句法、语义等）由各自独立的模块（也称“投射”）来表征，每个模块都受自身原则和约束的支配，其表征方式适合其独特功能（参 Dalrymple 2001, Sadock 1991，另见 Belyaev 2023b [本卷]）。例如，句法组成部分由 c（成分）-结构和 f（功能）-结构表征，关注成分性（通过短语结构规则）以及语法功能和形态句法特征的编码；而音系（包括韵律）由 p（音系）-结构表征，关注韵律切分、节奏约束和语调等音系与韵律属性。#footnote[在第 4 节讨论的大多数方法中，p-结构中的“p”代表 p（韵律）-结构，因为韵律特征通常包含对句法、语义和信息结构接口分析有用的信息。然而，韵律只是音系学更大领域的一部分，某些不属于韵律的现象（如词后连读变调）可能与韵律紧密交织，因为它们可以标示特定的韵律域。因此本章将使用 p（音系）-结构这一术语：韵律是其中一部分，但这本身并不把 p-结构限制为只表征韵律。]

不同模块之间的交流由 LFG 的对应架构处理，它使相关信息在各自的接口上可以获得。这些接口的建立必然预设某种特定的语法架构；也就是说，它预设了各模块相对于彼此的明确定位。因此，讨论每种 p-结构提议所作的架构假设，对于理解韵律表征以及接口交流方面的（部分根本性的）差异至关重要。

本章概述 LFG 中研究韵律及其接口的不同方法，并将这些方法置于更广泛文献的提议之中。本章还讨论每种提议所作的架构假设，并提供对更一般的语法观的见解。本章结构如下：第 2 节概括介绍韵律的两个主要方面（切分和语调），并讨论更广泛文献中当前研究韵律及其接口的方法。第 3 节讨论 LFG 的语法架构以及音系模块（包括韵律）的位置。该节还就各提议如何看待一般语法确立一个根本区别。第 4 节按时间顺序概述 LFG 中研究韵律及其接口的不同方法，特别关注每种提议所作的架构假设。第 5 节总结全章。

#sec[韵律及其接口]

第 4 节讨论的 LFG 韵律研究方法借鉴了更广泛文献中确立的一系列概念和理论。本节首先概述与接口韵律分析特别相关的一般特征，然后描述句法与韵律接口的主要方法。

#subsec[什么是韵律？]

韵律是用来描述超音段音系学的术语。它超越音段音系学的音位层面，关注口语中更大的单位，包括韵律分组、语调和/或声调、节奏以及重音模式。韵律可用于表达多种属性和功能，其中包括小句类型、小句结构、语义辖域、话题和焦点等信息结构概念，也包括说话人的情绪、反讽或讽刺。对韵律的详细描写远远超出本章的目标，本节只关注对 LFG 当前研究现状而言被视为基础的一些韵律基本概念，即韵律切分、语调，以及韵律与语法其他模块之间的关系。

传统上假定口语被分组为具有层级结构的韵律域（如 Selkirk 1978, Nespor & Vogel 1986, Hayes 1989）。例 (1) 展示最初由 Selkirk (1978) 提出（基于 McCawley 1968 的早期提议；关于不同建议另见 Frota 2012）的最广泛使用的韵律层级提议。

#ex(1)[
  #align(center)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.28em)
    #text(size: 9.4pt, weight: "bold")[韵律层级（The Prosodic Hierarchy, Selkirk 1978）]
    #v(0.2em)
    #grid(columns: (auto, auto), column-gutter: 0.8em, row-gutter: 0.18em, align: (left, left),
      [U], [话语（utterance, Ut）],
      [|], [],
      [ι], [语调短语（intonational phrase, IntP）],
      [|], [],
      [φ], [音系短语（phonological phrase, PhP）],
      [|], [],
      [ω], [韵律词（prosodic word, PW）],
      [|], [],
      [Σ], [音步（foot, Ft）],
      [|], [],
      [σ], [音节（syllable, Syll）]
    )
  ]
]

此外，假定 (2) 中的约束适用于韵律层级。#footnote[这些约束已受到质疑，现在大多被认为是“软”约束，例如见 Bennett & Elfner (2019)。]

#ex(2)[
  #block(width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.72em, spacing: 0.32em)
    #text(size: 9.2pt, weight: "bold")[韵律支配的约束（Selkirk 1995: 例 4）]
    #h(0.4em)（其中 C_n = 某个韵律范畴）
    #grid(columns: (auto, 1fr), column-gutter: 0.55em, row-gutter: 0.34em, align: (left + top, left + top),
      [(i)], [层次性（Layeredness）：没有 C_i 支配 C_j（j > i），例如“没有音节支配音步”。],
      [(ii)], [中心性（Headedness）：任何 C#sub[i] 必须支配一个 C#sub[i−1]（若 C#sub[i] = 音节则除外），例如“一个韵律词必须支配一个音步”。],
      [(iii)], [穷尽性（Exhaustivity）：没有 C#sub[i] 直接支配成分 C#sub[j]（j < i−1），例如“没有韵律词直接支配音节”。],
      [(iv)], [非递归性（Nonrecursivity）：没有 C#sub[i] 支配 C#sub[j]（j = i），例如“没有音步支配音步”。]
    )
  ]
]

韵律单位的识别基于多种类型的证据，并且在语言间差异很大。这些证据类型包括连读变调过程（如英语中的连读和插入 /r/（Wells 1970））、声调事件（如 Beckman & Pierrehumbert 1986, Pierrehumbert & Beckman 1988）以及节奏模式（如 Liberman 1975, Nespor & Vogel 1989）。例如，英语的音系短语假定在语调上由一个音高重音和一个短语重音表征，并表现出短语末延长，即最后一个音节比该音系短语的其他音节显著更长（Lehiste et al. 1976, Frota 2012）。

重音和边界调等声调事件可以对小句的意义做出显著贡献。这些事件通常按照 ToBI 标注规约用高（H）调和低（L）调及调型组合来描述。#footnote[自主音段—节律/声调与间歇指数框架（AM/ToBI）（Pierrehumbert 1980, Silverman et al. 1992, Beckman et al. 2005）是描述语调轮廓中声调事件的一套普遍采用的规约。表示词间停顿强度的间歇指数（break indices）本章不再进一步讨论。] 第一套规约于 1992 年为美式英语制定（Silverman et al. 1992）；随后针对其他语言也有了具体改编（如德语 GToBI (Grice & Baumann 2002)）。ToBI 规约区分三种声调事件：

#glist(
  [*音高重音*（L\* 和 H\*，以及 L+H\* 和 L\*+H 等组合）通常出现在对解读最重要的词上。在一个中性发音的句子如 Amra went to the playground to meet her friends 中，“Amra”“playground”和“friends”通常携带音高重音。音高模式可以反映信息结构（Zaenen 2023 [本卷]）：例如，日耳曼语中的对比焦点可以通过使用一个音高跨度明显大于小句其他重音的重音来标示（如见 Féry 2020）。],
  [*边界调*（H% 和 L%）只与大韵律单位的短语边缘相联系，最常见的是语调短语边界。例如，它们可以通过句末短语边界调的上升或下降，标示具有相同线性词序的疑问句和陈述句之间的差异。],
  [*短语重音*（H- 和 L-）位于音高重音和边界调之间。它们通常与语调短语以下的韵律域边缘相关，但存在一些变异（见 Grice et al. 2000 的讨论）。它们可以显著地帮助消解句法歧义结构。]
)

虽然这些规约被该领域绝大多数人采用，但近来也发展出对声调事件作更精细理解、并结合例如一个独立的显著度层级（这对焦点类型的解读至关重要）的提议（如 DIMA: Kügler et al. 2019）。这些提议是否能更透彻地解读韵律与意义，尚有待未来研究。

韵律成分性和语调这两个领域彼此深度交织，并且也与音段音系学密切相关，因为音系过程（如重新音节化）可能受限于特定的韵律域（如音系短语），或者元音的音质可能在它与音高重音关联时发生变化。音段韵律和超音段韵律都属于词汇音系学和词后音系学。韵律成分性和（词汇）重音也是词词汇条目的一部分，关于韵律上有缺陷的附着词的知识也是如此，而音段现象则经常也发生在两个词之间，因此不限于词库。因此，p-结构应当不仅表征韵律结构，而且应包括词汇与词后的音段和超音段音系学（参脚注 1）。

语音学可以看作是音系学向具体语音信号的物理转换（反之亦然），这反映在音高、时长或响度等韵律术语与基频、时长和强度等语音学术语之间的密切关系（详见 Kingston 2019 的讨论）。语音学尚未成为 LFG 中各项提议的焦点，尽管已开展了初步的整合尝试（见 Butt et al. 2020, Bögel 2020；另见第 4.5 节）。

显然，韵律结构受 p-结构内部原则和约束的支配，例如节奏和词的韵律地位（韵律词 vs. 韵律上有缺陷的附着词）可以决定韵律域的形成。然而，人们同样假定韵律受到句法结构以及与话语相关的方面（如新信息与已知信息的区分以及不同焦点类型的表达）的影响（Zaenen 2023 [本卷]）。此外，“语言外”因素如语速或频率效应也会影响 p-结构。#footnote[关于对韵律的不同约束的详尽讨论，见 Shattuck-Hufnagel & Turk (1996)。] 这些因素及其他因素对韵律的确切影响远未被充分探究。由于绝大多数研究（LFG 内外）都集中于探讨句法与韵律之间的关系，下面先简要介绍这一接口的主要方法，然后再转向 p-结构的作用以及 LFG 中关于韵律及其接口的不同提议。

#subsec[韵律—句法接口的理论]

关于句法模块和韵律模块如何互动的文献大致可分为两大阵营：直接参照与间接参照（每种方法的详细讨论见 Bennett & Elfner 2019）。直接参照方法提议，音系规则和分组可以直接以句法关系或属性为条件，例如以 c-统制、姐妹关系或“中心词”地位为条件，而无需一个独立的韵律结构介入（如 Kaisse 1985；概述见 Elordieta 2008）。由于 LFG 假定模块化的语法观，且没有 LFG 方法提议（非模块化的）直接参照方法，本章将不再进一步讨论这种接口方法。

另一学派采取间接参照方法，它假定句法结构首先映射到 (1) 所示的韵律域。然后音系规则以这些韵律域为条件（如 Hayes & Lahiri 1991）。著名的提议包括基于边界的方法（end-based approach）（Selkirk 1986, Chen 1987），它假定映射算法仅限于句法中心词和最大投射的边缘。在图 1 的抽象例子中，每个句法中心词获得一个韵律词边界，每个 XP 在其右边缘获得一个音系短语边界。由于所有 XP 的右边缘彼此对齐，只包含一个音系短语边界。#footnote[是对齐右边缘还是左边缘，似乎取决于语言特有的约束。] 功能词（“fw”）被排除在映射算法之外。

#figblock(1, [基于边界的分析方法（Selkirk 1986: 387，有删节和改动）], align(center)[
  #canvas(length: 1cm, {
    // 左侧句法片段：NP 与 PP
    clabel(1.2, 0.35, [NP], 8.4pt)
    clabel(3.7, 0.35, [PP], 8.4pt)
    cline(1.2, 0.18, 0.45, -0.25)
    cline(1.2, 0.18, 1.15, -0.25)
    cline(1.2, 0.18, 1.75, -0.25)
    clabel(0.4, -0.45, [fw], 7.8pt)
    clabel(1.15, -0.45, [N], 7.8pt)
    clabel(1.75, -0.45, [...], 7.8pt)
    cline(3.7, 0.18, 2.9, -0.25)
    cline(3.7, 0.18, 3.55, -0.25)
    cline(3.7, 0.18, 4.2, -0.25)
    clabel(2.85, -0.45, [fw], 7.8pt)
    clabel(3.55, -0.45, [NP], 7.8pt)
    clabel(4.2, -0.45, [...], 7.8pt)
    cline(3.55, -0.62, 3.4, -1.0)
    cline(3.55, -0.62, 3.8, -1.0)
    clabel(3.4, -1.2, [N], 7.8pt)
    clabel(3.8, -1.2, [...], 7.8pt)
    // 右侧韵律括号序列
    clabel(5.1, 0.35, [φ( ω ... N ... )ω ...], 8.0pt)
    clabel(5.1, -0.25, [φ( ω ... N ... )ω ... )φ], 8.0pt)
    clabel(5.1, -0.85, [( φ( ω ... N ... )ω ... )φ], 8.0pt)
    // 图例
    carrow(7.9, 0.55, 8.5, 0.55)
    clabel(9.9, 0.55, [韵律词（ω）], 7.8pt)
    carrow(7.9, -0.05, 8.5, -0.05)
    clabel(9.9, -0.05, [音系短语（φ）], 7.8pt)
    carrow(7.9, -0.65, 8.5, -0.65)
    clabel(9.9, -0.65, [“闭合”算法], 7.8pt)
  })
]) 

本例中所有韵律域都通过假定自动插入左边界而与相邻的右边界或整个构造的边缘“闭合”。这实际上把所有功能词与其相应的句法中心词组合成韵律词，并把两个韵律词都放在音系短语内：#box[$(φ(ω"fw N")ω(ω"fw N")ω)φ$]。

基于边界的方法已在最优性理论（OT; McCarthy & Prince 1993, Prince & Smolensky 2004）中被重新表述为广义对齐约束，并且通常以这种格式表示，例如 Align-XP-R(ight): Align (XP, R; φ, R)#footnote[读作：“把 XP 的右边缘与音系短语/φ 的右边缘对齐”。]（Selkirk 1995）。

在后来的工作中，Selkirk (2009, 2011) 引入了匹配理论（match theory）（其先驱包括 Ladd 1986 等）。与先前的基于边界的方法不同，匹配理论假定句法成分的两个边缘同时与一个韵律成分匹配。

#glist(
  [*match-clause*：句法成分结构中的小句必须由韵律成分结构中相应的语调短语（ι）匹配：match (clause, ι)],
  [*match-phrase*：句法成分结构中的短语必须由韵律成分结构中相应的音系短语（φ）匹配：match (xp, φ)],
  [*match-word*：句法成分结构中的（词汇）词必须由韵律成分结构中相应的韵律词（ω）匹配：match (lex-word, ω)],
  [（Selkirk 2011: 439，有改动）]
)

匹配理论更细致地反映句法结构；特别是（与基于边界的方法不同），它预测递归性，因为句法上嵌套的 XP 将在韵律成分性中被切分为递归结构。来自 Selkirk (2011) 的 (3)（改动过的）例子以一个及物动词短语说明了这一点。

#ex(3)[
  #grid(columns: (1fr, 1fr), column-gutter: 1em, align: horizon)[
    #ctreebox(above: 0.1em, below: 0.2em, ctree((
      [VP],
      ([NP#sub[1]], [V], [NP#sub[2]])
    )))
  ][
    #set par(first-line-indent: 0pt, justify: false, leading: 0.72em, spacing: 0.35em)
    #text(size: 8.8pt)[Align-L(eft): \
      #box[$(upright("NP")_1)_(φ)(upright("NP")_2 " " V)_(φ)$] \
      Match-phrase: \
      #box[$((upright("NP")_1)_(φ)(upright("NP")_2)_(φ) V)_(φ)$]]
  ]
]

在 (3) 中，按基于边界的方法（Align-L），每个 VP/NP 都获得一个前置的左音系短语边界。NP#sub[1] 的 φ 边界与 VP 的边界相同。NP#sub[1] 的右边界被置于（“闭合”于）NP#sub[2] 之前，第二个右 φ 边界被置于 V 之后，而 V 本身不获得任何边界。因此第一个音系短语包含 NP#sub[1]，第二个音系短语把动词与 NP#sub[2] 归为一组。相反，匹配算法把每个 XP（NP#sub[1]、NP#sub[2] 和 VP）映射为一个音系短语，从而形成递归结构。

除了直接参照和间接参照这两大流派之外，关于韵律结构的形成还有第三种提议也已被 LFG 学界采纳（最突出的是 Dalrymple & Mycock 2011, Mycock & Lowe 2013 及后续工作），本章称之为并行方法（parallel approach）。并行方法的主要动机是经常观察到的句法成分性与韵律成分性之间的非同构现象，如例 (4) 所示。

#ex(4)[
  #grid(columns: (auto, 1fr), column-gutter: 0.7em, row-gutter: 0.42em, align: (left + top, left + top),
    [句法切分：], [#text(font: ("Times New Roman", "Noto Serif SC"))[\[Drink \[\[a pint\] \[of milk\]\] \[a day\]\]]],
    [韵律切分：], [#text(font: ("Times New Roman", "Noto Serif SC"))[(Drink a) (pint a) (milk a) (day)]]
  )
  #v(0.15em)
  #align(right)[#text(size: 8.4pt)[（Lahiri & Plank 2010: 376，有改动）]]
]

这种频繁的不匹配似乎排除了任何把句法成分映射到韵律域的方法，而提示韵律结构是仅依据韵律原则建立起来的。基于对节奏模式的观察（如 Sweet 1904），Lahiri & Plank (2010) 假定扬抑格音步（trochaic foot，X –）是英语中韵律结构形成的决定要素，重读音节作为每个韵律块的起始要素。Lahiri 和 Plank 结合若干历时和共时例子讨论了这一韵律切分方法，这些例子支持如下假设：功能词经常与前行的强音节归为一组（如例 4），而不一定与后行的句法中心词归为一组（如图 1 所建议的）。

然而，尽管并行方法为较低韵律域（音步和韵律词结构）的创建提供了建议，却未对较高韵律域（音系短语和语调短语）的形成提出建议；Lahiri 和 Plank 也没有明确排除其他语法模块的影响。此外，长期以来间接参照传统一直认为，“关键的是……并非某一类型的所有句法边界都必须对应于某一给定类型的韵律边界，反之亦然”（Frota 2012: 256）。大多数研究者假定“韵律重构”（Nespor & Vogel 1986: 172），其依据例如词的类型（功能词 vs. 词汇词）、音系短语的大小或递归嵌套的程度。#footnote[关于最优性理论中表达的韵律重构机制/“韵律标记性约束”，概述见 Selkirk (2011: 468ff)。] 因此，间接参照方法并不把韵律成分性视为句法的简单派生物，而是假定韵律结构也通过独立于句法的约束形成，其中包括并行方法所提出的节奏约束。

这两种韵律及其接口方法之间的差异必然反映了两种不同的总体语法观。由于 LFG 的提议中两条路线都有所追求，下一节简要讨论韵律结构如何整合进整体语法架构，以及间接参照方法和并行方法在接口交流方面的差异。

#sec[LFG 语法架构中的韵律]

关于 LFG 的语法架构已有若干提议（另见 Belyaev 2023b [本卷]），而对本章介绍的不同韵律及其接口方法的更深入讨论，一方面为不同模块的定位提供了有趣的见解，另一方面也提供了对语法的一般理解。

韵律结构尤其有趣，因为它通常被认为表征形式，因而被置于形式—意义关系的一端，例如 Kaplan (1987: 362) 所讨论的。在 Kaplan 最初的提议中（图 2 所示），p-结构尚未成为语法架构的一部分；相反，（词）串被视为句子的外部形式。这也反映在 Asudeh (2009: 110) 中，他把串理解为“线性音系学的表征”以及句法—音系接口的中心，这一提议在 Bögel et al. (2009, 2010)、Dalrymple & Mycock (2011) 和 Mycock & Lowe (2013) 的方法中得到了具体贯彻（见第 4 节）。

#figblock(2, [Kaplan (1987: 362) 中的（简化）形式—意义关系], align(center)[
  #canvas(length: 1cm, {
    clabel(0.9, 0.72, [形式], 8.6pt)
    clabel(7.6, 0.72, [意义], 8.6pt)
    clabel(0.9, 0.0, [串], 8.6pt)
    clabel(3.4, 0.0, [c-结构], 8.6pt)
    clabel(5.4, 0.0, [f-结构], 8.6pt)
    clabel(7.6, 0.0, [s-结构], 8.6pt)
    carrow(1.45, 0.0, 2.75, 0.0)
    carrow(4.0, 0.0, 4.85, 0.0)
    carrow(6.0, 0.0, 7.05, 0.0)
    clabel(2.1, 0.3, [#box[$pi$]], 8.4pt)
    clabel(4.42, 0.3, [#box[$phi$]], 8.4pt)
    clabel(6.52, 0.3, [#box[$sigma$]], 8.4pt)
  })
])

更广泛文献中的提议假定对形式作稍复杂的表征。很早以前，Selkirk (1984) 就提出，句法结构首先映射到一个音系（包括韵律）表征，然后该表征通过音系规则和约束进一步加工，之后再映射到语音表征。在这个模型中，串并不置于句法模块和音系模块之间，而是音系模块和语音模块的输出。这样的模型与言语生成和理解的心理语言学模型非常一致，例如 Levelt (1999) 以及 Jackendoff (2002) 关于并行语法的著作中所见；见 Varaschin 2023 [本卷]。

#figblock(3, [语言加工器（参 Jackendoff 2002: 197，有改动）], align(center)[
  #canvas(length: 1cm, {
    clabel(0.35, 1.15, [（形式）], 8.2pt)
    clabel(9.4, 1.15, [（意义）], 8.2pt)
    clabel(0.9, 0.65, [理解], 8.2pt)
    carrow(1.55, 0.65, 2.25, 0.65)
    clabel(2.85, 0.65, [听辨], 8.2pt)
    clabel(0.9, -0.35, [生成], 8.2pt)
    carrow(1.55, -0.35, 2.25, -0.35)
    clabel(2.85, -0.35, [发音], 8.2pt)
    cline(3.35, 0.55, 4.1, 0.12)
    cline(3.35, -0.25, 4.1, 0.12)
    clabel(4.6, 0.12, [音系学], 8.2pt)
    cline(5.1, 0.12, 5.75, 0.62)
    cline(5.1, 0.12, 5.75, -0.38)
    clabel(6.55, 0.72, [词库], 8.2pt)
    clabel(6.55, -0.48, [句法], 8.2pt)
    cbiarrow(6.55, 0.42, 6.55, -0.18)
    carrow(5.75, 0.72, 6.0, 0.72)
    carrow(5.75, -0.48, 6.0, -0.48)
    cline(7.1, 0.62, 7.85, 0.12)
    cline(7.1, -0.38, 7.85, 0.12)
    clabel(8.55, 0.12, [语义], 8.2pt)
    cbiarrow(9.05, 0.12, 9.7, 0.12)
    clabel(10.15, 0.12, [思想], 8.2pt)
  })
])

图 3 的模型清楚地陈述了理论 LFG 中只是隐含表达的东西：#footnote[例如图 2 中以箭头方式表示，而在众多计算 LFG 语法实现的流水线架构中表达得更为明确（见 Forst & King 2023 [本卷]）。] 置于形式与意义之间的不同模块具有某种方向性，在更广泛文献中通常称为“理解”（分析）和“生成”（产生）。这似乎与 LFG 中不同模块“并行”存在的假设相冲突（Dalrymple et al. 2019: 265）；然而，正如 Jackendoff 明确指出的，这未必是障碍：

#block(width: 100%, above: 0.4em, below: 0.5em, inset: (left: 1.2em))[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  #set text(size: 9.3pt)
  P[arallel] A[rchitecture] is nondirectional, but its constraints can be implemented in any order suited to particular processing tasks. (Jackendoff 2009: 589)\
  并行架构是无方向的，但其约束可以按适合特定加工任务的任何顺序来实现。
]

在这种方法下，“并行”指的是如下一般理解：每个模块都受自身原则和约束的支配（= 模块性）。它并不意味着每个组件都构建一个完全孤立的结构，然后再与其他模块的输出对齐。相反，各个约束应当根据手头的加工任务（要么从形式到意义（理解/分析），要么从意义到形式（生成/产生））来调整。

虽然如果语言分析是在语法的某一个模块内提供的（如某个句法现象），这种区分可能没有多大分量，但在为接口处的约束建模时它至关重要，因为涉及两个（或更多）模块总是涉及一个“方向”。例如，Selkirk 上述所作的假设是从生成的角度出发的，而 Kaplan 在图 2 中提出的架构（以及一般而言绝大多数 LFG 相关的语言分析）则是从理解的角度出发的。图 3 所明确表达的对这种双向性的承认，对于讨论不同模块之间的任何接口都是根本性的，因而对于把韵律及其接口整合进 LFG 的提议也是必不可少的。

遵循第 2.2 节详述的并行方法、假定各模块彼此独立建立并在每个接口处匹配其输出以获得最佳对齐的模型，似乎与模块并行存在的概念相一致。然而，这样的模型并不是为了反映给定语音信号经过加工以理解其意义的过程（→理解），或生成表达特定思想的信号的过程（→生成）而构建的。

#sec[LFG 中韵律及其接口的研究方法]

关于韵律及其接口，LFG 学界既探索了间接参照方法，也探索了并行方法，并且大多采取有方向的视角。由于这些提议经常互相影响，并且代表了非常不同的语法观，下一节按时间顺序概述不同方法，特别关注每种提议背后的架构假设。

#subsec[从 c-结构到 p-结构：Butt & King (1998)]

Butt & King (1998) 最先在 LFG 中引入对句法—韵律接口和 p-结构的讨论。他们假定一个相互制约的模型，其中 d（话语）-结构和 p-结构都从 c-结构投射出来（与 f-结构并行），如图 4 所示。

#figblock(4, [Butt & King (1998) 的语法架构（有改动）], align(center)[
  #canvas(length: 1cm, {
    clabel(4.9, 1.05, [p-结构], 8.4pt)
    clabel(6.8, 1.05, [音系学], 8.4pt)
    clabel(1.0, 0.0, [串], 8.4pt)
    clabel(3.5, 0.0, [c-结构], 8.4pt)
    clabel(5.2, 0.0, [f-结构], 8.4pt)
    clabel(6.8, 0.0, [s-结构], 8.4pt)
    clabel(5.2, -1.05, [d-结构], 8.4pt)
    cline(1.5, 0.0, 2.95, 0.0)
    cline(4.05, 0.0, 4.65, 0.0)
    cline(5.75, 0.0, 6.3, 0.0)
    cline(3.7, 0.15, 4.85, 0.9)
    cline(3.7, -0.15, 4.85, -0.9)
    cline(5.55, 1.05, 6.35, 1.05)
  })
])

在这种方法下，c-结构是 d-结构和 p-结构之间的枢纽点。#footnote[与本章把韵律视为音系学的一部分不同（见脚注 1），Butt 和 King 区分 p（韵律）-结构和音系组件。] P（韵律）-结构被视为 c-结构与音系组件本身（其中也包含词后音系规则）之间的中介。基于 Hayes & Lahiri (1991) 的工作，Butt 和 King 关注孟加拉语的句法歧义句，如例 (5)。

#ex(5)[
  #grid(columns: (auto, auto, auto, auto), column-gutter: 0.6em, row-gutter: 0.3em, align: (left, left, left, left),
    [ami], [bHut], [dekH-l-am], [],
    [I], [ghost], [see-pst-1sg], [],
    [a.], [‘I was startled’], [], [（惯用解读）],
    [b.], [‘I saw a ghost.’], [], [（及物解读）]
  )
]

根据 Hayes 和 Lahiri 讨论的发现，Butt 和 King 假定韵律可以用来区分惯用解读和及物解读。对于孟加拉语，句法—韵律成分映射的假定是：每个小句映射到一个语调短语（ι, IntP），每个 NP 映射到一个音系短语（φ, PhP），每个主要 V 或复合谓语单独切分。图 5 展示了 (5) 的 c-结构以及 bHut dekHlam 的切分可能性：在及物解读中它们构成分开的音系短语，在惯用解读中构成单一的音系短语。

#figblock(5, [例 (5) 的两种 c-结构分析（Butt & King 1998，有改动）], align(center)[
  #canvas(length: 1cm, {
    clabel(3.0, 1.15, [基本及物解读], 8.2pt)
    clabel(3.0, 0.85, [S], 8.4pt)
    cline(3.0, 0.68, 1.6, 0.35)
    cline(3.0, 0.68, 4.4, 0.35)
    clabel(1.6, 0.2, [NP], 8.4pt)
    clabel(4.4, 0.2, [VP], 8.4pt)
    cline(1.6, 0.05, 1.6, -0.25)
    clabel(1.6, -0.4, [PRON], 8.2pt)
    clabel(1.6, -0.72, [ami], 8.2pt)
    cline(4.4, 0.05, 3.7, -0.25)
    cline(4.4, 0.05, 5.1, -0.25)
    clabel(3.7, -0.4, [NP], 8.4pt)
    clabel(5.1, -0.4, [V′], 8.4pt)
    cline(3.7, -0.55, 3.7, -0.85)
    clabel(3.7, -1.0, [N], 8.2pt)
    clabel(3.7, -1.32, [bHut], 8.2pt)
    clabel(3.7, -1.75, [(　)φ], 8.2pt)
    cline(5.1, -0.55, 5.1, -0.85)
    cline(5.1, -0.55, 5.55, -0.85)
    clabel(5.35, -1.0, [V], 8.2pt)
    clabel(5.35, -1.32, [dekHlam], 8.2pt)
    clabel(5.9, -1.75, [(　)φ], 8.2pt)
    // 惯用解读
    clabel(10.0, 1.15, [惯用解读], 8.2pt)
    clabel(10.0, 0.85, [S], 8.4pt)
    cline(10.0, 0.68, 8.6, 0.35)
    cline(10.0, 0.68, 11.4, 0.35)
    clabel(8.6, 0.2, [NP], 8.4pt)
    clabel(11.4, 0.2, [VP], 8.4pt)
    cline(8.6, 0.05, 8.6, -0.25)
    clabel(8.6, -0.4, [PRON], 8.2pt)
    clabel(8.6, -0.72, [ami], 8.2pt)
    cline(11.4, 0.05, 10.5, -0.25)
    clabel(10.5, -0.4, [V′], 8.4pt)
    cline(10.5, -0.55, 10.5, -0.85)
    cline(10.5, -0.55, 11.5, -0.85)
    clabel(10.2, -1.0, [N], 8.2pt)
    clabel(10.2, -1.32, [bHut], 8.2pt)
    clabel(10.2, -1.75, [(　)φ], 8.2pt)
    clabel(11.65, -1.0, [V], 8.2pt)
    clabel(11.65, -1.32, [dekHlam], 8.2pt)
    clabel(11.65, -1.75, [(　)φ], 8.2pt)
  })
])

Butt & King (1998) 把 p-结构表征为基于上文 (1) 所示韵律层级的 AVM 结构。AVM 结构允许纳入超出韵律域和 p（音系）-形式之外的更详细信息，如音高重音或边界调。Butt 和 King 还讨论了任何 AVM 方法都会遇到的线性顺序问题。为了应用音系和语音过程，有必要保留串的线性顺序。对于这一问题的一种可能解决方案，Butt 和 King 指出投射先行（projection precedence）（Zaenen & Kaplan 1995），它把 p-结构中的属性排列得与串类似。

图 6 展示了 (5) 中惯用解读的韵律结构，其中 bHut 和 dekHlam 被切分为一个音系短语（dom(ain): p-phrase）。该 AVM 包含树结构中的所有信息以及关于该语言声调的额外信息，例如，在一个中性（非音系）焦点构造中，一个高调与最右 p-短语中的左 p-词相联系，整个小句获得一个低边界调。这一信息存储在 AVM 中（tone high），但高调与正确 p-形式（以及该 p-形式中正确音节）的最终联系则留给音系组件本身。原因在于，最终的 p-短语只有在韵律切分完成后才能确定，而音高重音在正确音节上的放置完全取决于词本身的音系结构。

#figblock(6, [与例 (5) 惯用解读相关的韵律结构，中性焦点], align(center)[
  #block(width: 100%)[
    #set text(size: 8.4pt)
    #table(
      columns: (auto, 1fr), stroke: 0.45pt + luma(65), inset: 0.30em, align: (left + top, left + top),
      [dom], [intonational-phrase],
      [集合], [
        #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
        #box[$\{$]　\[ dom　p-phrase\
        #h(1.3em) #box[$\{$]　\[ dom p-word　p-form *ami* \] #box[$\}$]\
        #h(1.3em) #box[$\{$]　\[ dom　p-phrase\
        #h(2.6em) #box[$\{$]　\[ dom p-word　p-form *bHut* \]　\[ dom p-word　p-form *dekHlam* \] #box[$\}$]　#box[$\}$]\
        #box[$\}$]
      ],
      [tone], [high],
      [bnd-tone], [low]
    )
  ]
])

另一方面，对比焦点由一个低音高重音和一个位于音系短语层面的高（中间）边界调标示，如图 7 所示。由于对比焦点的目标由语法决定（这里是 d（话语）-结构），相关的音高重音和边界调可以连同其域一起映射到 p-结构。

#figblock(7, [与例 (5) 惯用解读相关的韵律结构，对比焦点], align(center)[
  #block(width: 100%)[
    #set text(size: 8.4pt)
    #table(
      columns: (auto, 1fr), stroke: 0.45pt + luma(65), inset: 0.30em, align: (left + top, left + top),
      [dom], [intonational-phrase],
      [集合], [
        #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
        #box[$\{$]　\[ dom　p-phrase\
        #h(1.3em) #box[$\{$]　\[ dom p-word　p-form *ami* \] #box[$\}$]\
        #h(1.3em) #box[$\{$]　\[ dom p-phrase　tone high\
        #h(2.6em) #box[$\{$]　\[ dom p-word　tone low　p-form *bHut* \]　\[ dom p-word　p-form *dekHlam* \] #box[$\}$]　#box[$\}$]\
        #box[$\}$]
      ],
      [bnd-tone], [low]
    )
  ]
])

Butt 和 King 通过把 c-结构作为 d-结构和 p-结构之间的枢纽来确定声调分布，如 (6) 所示。#footnote[给感兴趣的读者：孟加拉语中的焦点也可以由附着词 -o 标示。遵循 Lahiri & Fitzpatrick-Cole (1999)，Butt 和 King 假定一个词汇高调，它随附着词的词汇规定一起引入到韵律词上。]

#ex(6)[
  #block(width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.8em, spacing: 0.3em)
    #box[$(arrow.b_d "focus-type") =_c "contrastive"$] \
    #grid(columns: (auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.26em, align: (left, left, left),
      [#box[$(arrow.t_p "tone") = "high"$]], [#box[$arrow.r$]], [短语高调（phrasal high）],
      [#box[$(arrow.b_p "tone") = "low"$]], [#box[$arrow.r$]], [局部低调（local low）]
    )
  ]
]

Butt & King (1998) 提出的方法后来被 Bögel et al. (2008) 在其乌尔都语 ezafe 分析中采纳。在 (7) 的 ezafe 构造中，ezafe 附着词在句法上与后行的修饰名词归为一组，但在韵律上附着于前面的中心名词。

#ex(7)[
  #grid(columns: (auto, auto, auto), column-gutter: 0.6em, row-gutter: 0.3em, align: (left, left, left),
    [sher=e], [lion=Ez], [],
    [panjAb], [Punjab], [],
    [‘a/the lion of Punjab’], [], [（旁遮普的那头狮子）],
    [], [],
    [句法切分：], [\[\[sher\] \[e panjAb\]\]], [],
    [韵律切分：], [((sher e) panjAb)], []
  )
]

例 (7) 展示了句法结构与韵律结构之间的典型不匹配，如果韵律成分性直接基于句法成分性，就很难解释。Bögel et al. (2008) 提出的解决方案是利用若干记账特征把 ezafe 附着词（cl-form）整合进音系短语，以确保存在一个 ezafe 附着词，如图 8 所示。

#figblock(8, [Bögel et al. (2008) 中的（简化）ezafe 规则及生成的 p-结构], align(center)[
  #block(width: 100%)[
    #set text(size: 8.4pt)
    #set par(first-line-indent: 0pt, justify: false, leading: 0.75em, spacing: 0.3em)
    #grid(columns: (auto, 1fr), column-gutter: 0.8em, align: (left + top, left + top),
      [
        #text(weight: "bold")[NP#sub[ez′]] #box[$arrow.r$] #text(weight: "bold")[N]:
      ],
      [
        #box[$(arrow.t_p "dom") = "p-word"$]\
        #box[$(arrow.b_p "p-form") = "sher"$]\
        #box[$(arrow.b_p "cl-form") = "ezafe"$]\
        #box[$(arrow.t "check ezafe") =_c +$]
      ],
      [#text(weight: "bold")[ezafe:]], [#box[$(arrow.t "check ezafe") = +$]]
    )
    #v(0.3em)
    #table(
      columns: (auto, 1fr),
      stroke: 0.45pt + luma(65), inset: 0.3em, align: (left + top, left + top),
      [dom], [p-phrase],
      [集合], [
        #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
        #box[$\{$]　\[ dom p-word　p-form *sher*　cl-form ezafe \]　\[ dom p-word　p-form *panjAb* \] #box[$\}$]
      ]
    )
  ]
])

这种方法并不完全令人满意。首先，在这种方法中实际上是名词在“检查”后行的附着词，而不是附着词“要求”与前行的韵律宿主归为一组。此外，这种方法不允许语言特有的韵律原则表达，例如把后附着词一般整合进前行的韵律域、把前附着词整合进后行的韵律域。相反，必须为每个附着词单独创建规定。这不仅不直观，而且无法对一般韵律结构作出任何预测。

综上所述，Butt 和 King 首次提出把韵律信息纳入 LFG，并展示了它如何与 d-结构和 c-结构互动。与 Hayes & Lahiri (1991) 的原始方法不同（也与 Dalrymple et al. 2019 中的主张不同），他们的模型不允许音系重构规则直接参照句法结构内部的关系（如“右姐妹”或修饰语—中心词构造），而是为接口提供了一种间接的、模块化的方法。

Butt 和 King 区分两种结构：p-结构和音系组件。P-结构只包括由语法其他模块预先决定的信息，例如由不同句式类型和焦点引入的音高模式，以及基于句法成分性的韵律成分性。这些信息作为音系组件（其论文未进一步定义）及其固有规则和约束的输入，其中包括韵律重构，或音高重音在正确域内正确音节上的放置。这种从 c-结构到 p-结构再到音系学的方向性分析反映了图 3 中生成过程的一部分。然而，Butt 和 King 的模型（如图 4 所示）总体上与图 2 和图 3 中的架构假设不一致，因为在他们的模型中，串不是形式的代表：串既不等于音系输出，也不与音系模块密切相关。没有这种联系，就不清楚串如何能以（物理）语音信号的形式实现。


#subsec[韵律与 i-结构：O’Connor (2005)]

O’Connor (2005) 在其博士论文中讨论了韵律与信息结构之间的接口。O’Connor (2005) 假定一种双向方法，区分“基于听者”和“基于说话人”的方法。他明确只关注基于听者的方向（从 p-结构到 d-结构 → 理解），而把基于说话人的方向（从 d-结构到 p-结构 → 生成）留给未来研究。

O’Connor 的方法基于 AM/ToBI 框架（见第 2.1 节），但重音的描写仅限于高调和低调。#footnote[O’Connor 没有区分不同类型的高音重音以及它们可能如何与特定 i-结构范畴相关，例如基于不同音高模式的宽焦点与窄焦点之别（等，Baumann et al. 2007）。] 他主要关注意义差异仅通过韵律强调来表达的话语（例 (8) 中用大写字母表示）。

#ex(8)[
  #grid(columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.32em, align: (left, left),
    [a.], [He rode \[a green DRAGON\]#sub[foc].],
    [b.], [He rode a \[GREEN\]#sub[foc] dragon.]
  )
  #v(0.15em)
  #excont[（译：a. 他骑了一头绿色的龙。 b. 他骑了一条绿色的龙——对比重音在“绿色”上。）]
]

这两个命题具有不同的信息结构。例 (8a) 可以是宽焦点问题的回答（例如“他骑的是绿色的龙还是夜骐？”），而例 (8b) 更可能是对“他骑的是绿色的龙还是蓝色的龙？”这类问题的（对比）回答。

在其提议中，O’Connor 赋予 i-结构核心角色。由于 AM/ToBI 系统不关注句法结构对韵律的影响，O’Connor 假定韵律和 i-结构可以无需句法中介而彼此关联，如图 9 所示。#footnote[O’Connor 并未完全排除 c-结构对韵律的影响，只是承认小句的线性和层级句法结构对于声调事件之间过渡的长度以及音高的一般对齐具有相关性。]

#figblock(9, [O’Connor (2005: 图 6.3, 142，有改动) 提出的架构], align(center)[
  #canvas(length: 1cm, {
    clabel(1.0, 0.0, [d-结构], 8.4pt)
    clabel(3.0, 0.0, [i-结构], 8.4pt)
    clabel(5.4, 0.72, [p-结构], 8.4pt)
    clabel(5.4, 0.0, [c-结构], 8.4pt)
    clabel(5.4, -0.72, [词库/形态学], 8.4pt)
    cbiarrow(1.45, 0.0, 2.5, 0.0)
    carrow(3.35, 0.1, 4.55, 0.68)
    carrow(3.35, 0.0, 4.55, 0.0)
    carrow(3.35, -0.1, 4.55, -0.68)
  })
])

遵循自主音段方法（Goldsmith 1976）背后的一般思想，O’Connor 追求一种独立于音段/音位表征的声调信息表征。他提议 p-结构应由层级性的成分结构表征（从而与 c-结构平行）。通过 (9) 中那样的所谓“调型结构规则”（tune structure rules），创建一个树状结构来表征语调，其中终端节点对应于欠指定的声调事件：t\* 表示音高重音，t− 表示短语重音，t% 表示边界调。

#ex(9)[
  #grid(columns: (auto, auto), column-gutter: 0.8em, row-gutter: 0.36em, align: (left, left),
    [#box[$n >= 1$]], [],
    [a.], [#box[$"Tune"_"IP" arrow.r "tune"_"ip"^n thin "t% "$]],
    [b.], [#box[$"tune"_"ip" arrow.r "t"^(ast n) thin "t"^−$]]
  )
]

因此，基于这些规则构建的每个韵律树都有四个必有节点：韵律“中间短语”（tune#sub[ip]）由核心重音 t\* 和一个短语重音 t− 组成，而韵律“语调短语”（TUNE#sub[IP]）由至少一个中间短语和一个边界重音 t% 组成。例如，对于 Butt & King (1998) 的例 (5)（另见图 5，基本及物），O’Connor 提出图 10 中的 p-结构。

#figblock(10, [O’Connor 应用于 Butt & King (1998) 例 (5) 的 p-结构], align(center)[
  #canvas(length: 1cm, {
    clabel(3.4, 1.55, [TUNE#sub[IP]], 8.6pt)
    cline(3.2, 1.38, 2.5, 1.05)
    cline(3.6, 1.38, 4.3, 1.05)
    clabel(2.35, 0.9, [tune#sub[ip]], 8.4pt)
    clabel(4.45, 0.9, [t%], 8.4pt)
    cline(2.3, 0.72, 1.85, 0.4)
    cline(2.45, 0.72, 2.85, 0.4)
    clabel(1.72, 0.25, [t\*], 8.4pt)
    clabel(3.0, 0.25, [t−], 8.4pt)
    cline(1.72, 0.05, 1.72, -0.25)
    clabel(1.72, -0.4, [H\*], 8.4pt)
    cline(3.0, 0.05, 3.0, -0.25)
    clabel(3.0, -0.4, [t−], 8.4pt)
    cline(4.45, 0.72, 4.45, -0.25)
    clabel(4.45, -0.4, [L%], 8.4pt)
    cline(0.35, -0.72, 5.4, -0.72, dash: true)
    clabel(2.1, -1.05, [\[\[ami bHut dekHlam], 8.4pt)
    clabel(3.55, -1.05, [\]], 8.4pt)
    clabel(3.62, -1.15, [ip], 7.2pt)
    clabel(4.0, -1.05, [\]], 8.4pt)
    clabel(4.07, -1.15, [IP], 7.2pt)
  })
])

树形表征主要关心声调事件的组织；虚线以下的材料包括正字法层以及括弧形式的韵律域信息。#footnote[由于 O’Connor (2005) 主要关注语调与话语功能之间的关系，进一步韵律/音系信息（如音节结构或词汇重音）的编码在论文中未进一步讨论。]

O’Connor 强调，在他的方法下，高调的关联并不像上文第 4.1 节讨论的 Butt & King (1998) 所提议的那样留给进一步的音系组件。然而，在 O’Connor 的方法中，高调如何与正确的串序列关联并不十分清楚，因为其论文没有建立串与音高（即 c-结构与 p-结构）的形式对齐。实际上，在 Butt 和 King 提供的数据中，高调应指派给“最右”音系短语中的“最左”韵律词。由于 O’Connor 把 Butt 和 King 提出的所有三个音系短语都归并到一个 tune#sub[ip] 之下，如何确保高调与正确词关联并不清楚。

关于 i-结构，O’Connor 假定焦点和话题等范畴在话语中线性组织，并把每个范畴指派给一个 tune#sub[ip]，如 (10) 所示。如果没有足够的调型，则假定没有话题对应成分。

#ex(10)[
  #block(width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.82em, spacing: 0.26em)
    #box[$"Tune"_"IP" arrow.r$] \
    #h(1.3em) #box[$"tune"_"ip" (arrow.b in {arrow.t_d "topic"})$] \
    #h(1.3em) #box[$"tune"_"ip" (arrow.b in {arrow.t_d "focus"})$] \
    #h(1.3em) #box[$"t" %$]
  ]
]

正如 O’Connor 所指出的，有一些情况中提议的 i-结构范畴与调型的关联不成立。像 “It broke.”（它坏了。）这样的句子只会有一个调型，表示一个焦点。然而从 i-结构角度，It 是一个话题。调型与 i-结构角色之间的这种不匹配在 O’Connor (2005: 161) 中有所讨论，但未解决。

总之，O’Connor 对韵律与 i-结构关系的间接、方向性方法提出了 Butt & King (1998) 所提出的句法中心观的一种替代方案。然而，仍有许多悬而未决的问题。除了刚才讨论的 i-结构范畴与调型结构规则关联不完整之外，还有一个根本重要的问题：声调事件如何能不参照形态句法串就与目标关联，或者共同现象（如韵律表达的焦点的（句法）辖域）如何能在不参照句法成分性的情况下确定。因此，p-结构、串和 c-结构之间关联的缺失以及其他未解决的问题，使得这一分析只能具有较偏描写性的性质。

#subsec[作为 c-结构与 p-结构之间接口的串：Bögel et al. (2009, 2010)]

基于这样一种认识——韵律成分与句法成分的频繁错位会严重复杂化先前建立的韵律—句法映射算法——Bögel et al. (2009) 采纳了第 2.2 节讨论的并行方法概念。其基本假设是韵律组件独立于句法运作，并且两个组件并不通过 LFG 的投射架构关联。为了解释句法受韵律影响的情况，Bögel et al. (2009) 假定一种有方向的“流水线”架构（从理解视角）：首先，一个独立的韵律组件解释各种音系属性，从而建立韵律单位的边界。然后，通过把韵律括弧特征插入 c-结构的终端串，把这些韵律成分性信息提供给句法。#footnote[在这种方法下，串具有核心作用，因为它包含来自句法组件和韵律组件两方面的信息（类似于 Asudeh 2009: 110 把串理解为“音系学的线性表征”）。]

Bögel et al. (2009) 讨论了若干不同现象，其中包括乌尔都语 ezafe（Bögel et al. 2008：见第 4.1 节）。他们通过添加反映韵律成分性的左右韵律括弧（“词汇范畴” RB 和 LB）来扩展 c-结构规则。

#ex(11)[
  #grid(columns: (auto, auto, auto, auto), column-gutter: 0.5em, row-gutter: 0.36em, align: (left, left, left, left),
    [a.], [EzP], [#box[$arrow.r$]], [EZ RB N],
    [b.], [NP#sub[ez′]], [#box[$arrow.r$]], [LB \[…\] N]
  )
]

括弧的纳入极大地简化了原来在 Bögel et al. (2008: 图 10) 中使用的规则，那里应用了若干检查特征来控制中心名词后的 ezafe 附着词。所得到的 c-结构表征如图 11 所示，它能够描绘句法结构与韵律结构之间的错位。

#figblock(11, [Bögel et al. (2009) 提出的乌尔都语 ezafe 分析], align(center)[
  #canvas(length: 1cm, {
    clabel(3.6, 1.55, [NP], 8.5pt)
    cline(3.6, 1.4, 1.3, 1.05)
    cline(3.6, 1.4, 3.3, 1.05)
    cline(3.6, 1.4, 5.9, 1.05)
    clabel(1.1, 0.9, [LB], 8.3pt)
    clabel(1.35, 0.55, [(], 8.3pt)
    clabel(3.3, 0.9, [NP#sub[ez]], 8.3pt)
    clabel(5.95, 0.9, [RB], 8.3pt)
    clabel(6.15, 0.55, [)], 8.3pt)
    cline(3.3, 0.72, 3.3, 0.45)
    clabel(3.3, 0.28, [NP#sub[ez′]], 8.3pt)
    cline(3.3, 0.1, 0.65, -0.35)
    cline(3.3, 0.1, 1.85, -0.35)
    cline(3.3, 0.1, 3.5, -0.35)
    cline(3.3, 0.1, 5.0, -0.35)
    cline(3.3, 0.1, 6.25, -0.35)
    clabel(0.5, -0.52, [LB], 8.3pt)
    clabel(0.72, -0.85, [(], 8.3pt)
    clabel(1.85, -0.52, [N], 8.4pt)
    clabel(1.85, -0.85, [sher], 8.3pt)
    clabel(3.5, -0.52, [EzP], 8.4pt)
    clabel(5.0, -0.52, [N], 8.4pt)
    clabel(5.0, -0.85, [panjAb], 8.3pt)
    clabel(6.35, -0.52, [RB], 8.3pt)
    clabel(6.55, -0.85, [)], 8.3pt)
    cline(3.5, -0.7, 2.95, -1.1)
    cline(3.5, -0.7, 4.1, -1.1)
    clabel(2.75, -1.27, [EZ], 8.3pt)
    clabel(2.75, -1.58, [e], 8.3pt)
    clabel(4.45, -1.27, [RB], 8.3pt)
    clabel(4.68, -1.58, [)], 8.3pt)
  })
])

Bögel et al. (2009) 讨论的另一个方面是句法歧义结构的韵律消解。考虑下面的例子，其中 old 可以只修饰第一个名词（(12a)），也可以辖域覆盖整个并列结构（(12b)）。每种可能性都伴随一个不同的韵律分组。

#ex(12)[
  #grid(columns: (auto, auto), column-gutter: 1.2em, row-gutter: 0.5em, align: (left, left),
    [a. #h(0.4em) \[old men\] and \[women\]], [(old men) and (women)],
    [b. #h(0.4em) \[old \[men and women\]\]], [(old (men and women))]
  )
]

该文提出“韵律偏好原则”（Principle of Prosodic Preference），根据该原则，句法组件不偏好那些成分边界与韵律边界不重合的句法结构。在实现上，Bögel et al. (2009) 使用一条元规则，系统地转换句法组件的规则。在下面的元规则中，CAT 是一个非终端范畴，RHS 表示以共同描写约束标注的范畴上的正则语言。

#ex(13)[
  #block(width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.78em)
    #box[$ "CAT" arrow.r "RHS" $]
  ]
]

在 (14) 中 Bögel 等人的元规则里，规则的上半部分将匹配由韵律括弧（LB 和 RB）包围的（递归）CAT 序列。下半部分在忽略所有 LB 或 RB 出现的情况下匹配 RHS 正则表达式，从而防止插入的韵律括弧排除一个有效的句法分析。#footnote[“忽略算子” / 首先由 Kaplan & Kay (1994) 引入。]

#ex(14)[
  #block(width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.82em, spacing: 0.3em)
    #grid(columns: (auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.25em, align: (left, left + horizon, left),
      [CAT], [#box[$→$]], [LB CAT RB],
      [], [#box[$∣$]], [RHS / \[ LB | RB \]],
      [], [], [Disprefer]
    )
  ]
]

韵律偏好原则通过“Disprefer”最优性标记来实施，#footnote[关于最优性标记及相关文献的描述，见 Forst & King 2023: 第 1.5 节 [本卷]。] 每次应用 (14) 元规则的下半部分时，都对该构造赋予一个不偏好标记。在存在若干可能句法分析的情况下（如 (12)），这一扩展实际上对分析进行了排序：规则的上半部分仅在韵律括弧与句法结构匹配时适用，而韵律括弧不匹配的句法分析将由规则的下半部分分析，但会获得一个“Disprefer”标记。这使得韵律括弧与句法括弧匹配的构造被优先选择，而不匹配的构造只有在没有（括号匹配的）优选方案时才有效。

这种接口方法在 Bögel et al. (2010) 中得到扩展，该文讨论俄语和塞尔维亚/克罗地亚/波斯尼亚语（SCB）中的第二位（2P）附着词。它关注像 (15) 这样的例子，其中附着词簇（CCL）打断了 NP Taj čovek。

#ex(15)[
  #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.3em, align: (left, left, left, left, left),
    [\[Taj], [joj], [ga], [je\] čovek], [poklonio.],
    [that], [her], [it], [aux man], [presented]
  )
  #v(0.1em)
  #excont[‘That man presented her with it.’（那个男人把它送给了她。）（Schütze 1994）]
]

这些附着词出现在第一个韵律词之后的第二位，而不顾句法要求（(16)）。

#ex(16)[
  #block(width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.8em, spacing: 0.3em)
    #box[$((("Taj")_ω ("joj ga je")_"cl")_ω ("čovek")_ω)_φ ("poklonio")_φ$]
    #v(0.22em)
    #grid(columns: (auto, auto, auto, auto, auto, auto), column-gutter: 0.55em,
      [That], [her], [it], [aux], [man], [presented]) \
    ‘That man presented her with it.’（那个男人把它送给了她。）
  ]
]

这样的结构对传统 LFG 分析来说是个问题，因为很难解释附着词出现在 NP 内部，而且进一步还要恢复附着词对小句 f-结构的功能贡献。在纯句法分析中，这一信息被锁在 NP 的 f-结构内。

Bögel et al. (2010) 通过假定句法组件和韵律组件之间分担责任来解决这一问题：句法组件通过把附着词置于（线性）首位来确保功能信息的可获得性，而韵律组件确保附着词在小句中的正确位置，把附着词放在第一个韵律词之后。这种韵律修复机制已被证明适用于跨语言，Halpern (1995) 称之为“韵律倒置”（prosodic inversion）。#footnote[关于 LFG 中的进一步工作，见 Bögel et al. (2018) 对瓦夫西语（Vafsi）中由韵律决定的第二位附着词的分析。]

为了使附着词出现在正确的句法位置，Bögel et al. (2010) 定义了 (17) 中的规则，其中 RHS#sub[S] 表示小句 S 节点带左右括弧的可能扩展（如上所讨论）。LB#sub[S] 是一个前终端节点，标记小句的左边缘，并使句法/韵律约束能够相对于小句边界对齐。CCL 可以选择性地作为 S 扩展的前缀出现；↑=↓ 标注确保处理附着词的小句层功能信息。

#ex(17)[
  #block(width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.8em)
    #grid(columns: (auto, auto, auto, auto), column-gutter: 0.6em, row-gutter: 0.2em, align: (left, left, center, left),
      [S], [#box[$arrow.r$]], [LB#sub[S]], [(CCL) #h(0.6em) RHS#sub[S]],
      [], [], [], [#box[$↑=↓$]]
    )
  ]
]

为了解释韵律放置，Bögel et al. (2010) 区分韵律串和句法（c-结构终端）串，后者包含上面讨论的词汇形成项。这些（通常对齐的）串之间的接口是一个正则关系，其中句法串是“上层语言”，韵律串由“下层语言”表示。在 (18) 的简化图示中，紧接小句边界（S 之后）的句法串附着词序列（CS:0）被放置在下层语言/韵律串中第一个韵律词 ω 之后（0:CS）。

#ex(18)[
  #block(width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.82em)
    #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.3em, align: (left, center, center, center, center),
      [s（句法）-串（上层）：], [(S], [0], [CS], [ω],
      [p（韵律）-串（下层）：], [(S], [0], [CS], [ω]
    )
  ]
]

这一正则关系的效果是：具有句法上小句首附着词序列的串，被关联到这些附着词簇出现在相邻韵律词另一侧的串。句首位置使功能信息能为句法所用，但违反了韵律依赖附着词对前置宿主的需要。韵律串中的第二位满足这一韵律约束，因为附着词被放置在合法的韵律宿主之后。

#figblock(12, [第二位附着词与句法—韵律接口（Bögel et al. 2010: 13）], [
  #align(center)[
    #canvas(length: 1cm, {
      clabel(4.0, 3.0, [S], 8.4pt)
      cline(4.0, 2.85, 0.9, 2.35)
      cline(4.0, 2.85, 2.2, 2.35)
      cline(4.0, 2.85, 4.3, 2.35)
      cline(4.0, 2.85, 6.0, 2.35)
      clabel(0.8, 2.2, [LB#sub[S]], 8.2pt)
      clabel(2.2, 2.2, [CCL], 8.2pt)
      clabel(4.3, 2.2, [NP], 8.2pt)
      clabel(6.0, 2.2, [VP], 8.2pt)
      cline(2.2, 2.05, 1.7, 1.55)
      cline(2.2, 2.05, 2.2, 1.55)
      cline(2.2, 2.05, 2.7, 1.55)
      clabel(1.7, 1.4, [CL], 8.2pt)
      clabel(2.2, 1.4, [CL], 8.2pt)
      clabel(2.7, 1.4, [CL], 8.2pt)
      cline(4.3, 2.05, 3.75, 1.55)
      cline(4.3, 2.05, 4.85, 1.55)
      clabel(3.75, 1.4, [D], 8.2pt)
      clabel(4.85, 1.4, [N], 8.2pt)
      cline(6.0, 2.05, 6.0, 1.55)
      clabel(6.0, 1.4, [V], 8.2pt)
      clabel(1.7, 0.85, [joj], 8.1pt)
      clabel(2.2, 0.85, [ga], 8.1pt)
      clabel(2.7, 0.85, [je], 8.1pt)
      clabel(3.75, 0.85, [taj], 8.1pt)
      clabel(4.85, 0.85, [čovek], 8.1pt)
      clabel(6.0, 0.85, [poklonio], 8.1pt)
      clabel(0.3, 0.1, [s-串：], 7.8pt)
      clabel(1.2, 0.1, [\(S], 8.1pt)
      clabel(1.75, 0.1, [joj ga je], 8.1pt)
      clabel(3.0, 0.1, [taj], 8.1pt)
      clabel(3.7, 0.1, [čovek], 8.1pt)
      clabel(4.7, 0.1, [poklonio], 8.1pt)
      clabel(0.3, -0.5, [p-串：], 7.8pt)
      clabel(1.2, -0.5, [\(S], 8.1pt)
      clabel(1.7, -0.5, [taj], 8.1pt)
      clabel(2.4, -0.5, [joj ga je], 8.1pt)
      clabel(3.7, -0.5, [čovek], 8.1pt)
      clabel(4.7, -0.5, [poklonio], 8.1pt)
    })
  ]
  #v(0.4em)
  #block(width: 100%)[
    #set text(size: 8.2pt)
    #table(
      columns: (auto, 1fr), stroke: 0.42pt + luma(70), inset: 0.26em,
      align: (left + top, left + top),
      [pred], [‘present〈subj,obj,obj2〉’],
      [subj], [\[pred ‘man’, pers 3#sub[je], num sg#sub[je], spec that\]],
      [obj#sub[ga]], [#table(columns: (auto, auto), stroke: none, inset: 0.1em, align: (left, left),
        [pred], [‘pro’], [pers], [3], [num], [sg], [gend], [masc])　ga],
      [obj2#sub[joj]], [#table(columns: (auto, auto), stroke: none, inset: 0.1em, align: (left, left),
        [pred], [‘pro’], [pers], [3], [num], [sg], [gend], [fem])　joj],
      [tense], [past#sub[je]]
    )
  ]
])

总之，Bögel et al. (2009) 建立了一种方向性架构，假定一个独立的韵律组件处理与韵律有关的信息。关于韵律成分性的信息只以词汇形成项的形式进入终端句法串，也就是说，该方法追求的是上文第 2.2 节讨论的并行方法的一个较温和版本。这允许解释一般的韵律—句法错位，也允许对句法歧义结构作韵律消解。该方法还进一步扩展到解释第二位附着词。

这种方法也存在若干问题。首先，无法通过串传递更多韵律信息。然而，音高模式、重音类型或其他韵律特征的信息对正确解读意义可能至关重要。

另一个因素是韵律表征相对粗粒度。韵律单位可能相关到音节层面，而这种粒度难以通过把括弧插入终端 c-结构串来表征。最后，把韵律结构整合进 c-结构分析不仅使表征难以处理，而且在模块性方面也值得怀疑。

#subsec[严格并行的方法：Dalrymple & Mycock (2011), Mycock & Lowe (2013)]

Dalrymple、Mycock 和 Lowe 的方法#footnote[本节描述的接口方法是在多部著作中发展起来的，即 Mycock (2006)、Dalrymple & Mycock (2011)、Mycock & Lowe (2013)（另见 Lowe 2016 和 Jones 2016 的进一步讨论）；这里描述的版本是 Dalrymple et al. 2019 韵律一章中的一部分。] 基于这样一个假设：韵律组件和句法组件是并行但分离的组件，这超越了第 2.2 节简要讨论的韵律及其接口的直接方法和间接方法之分。在并行方法中，句法结构对韵律结构的形成没有影响（反之亦然）。#footnote[Dalrymple et al. (2019: 398) 把他们的方法归类为间接参照。然而，所有间接参照方法都把句法结构作为建立韵律结构的主要因素（大多从生成视角）。这里并非如此。] 相反，每个结构独立建立：句法结构按传统假定建立，韵律结构基于节奏原则，更具体地说，基于扬抑格音步建立。相比之下，间接参照方法假定节奏结构只是促成韵律结构形成的众多因素之一。

该方法在树状结构中表征韵律成分性，假定 Selkirk (1995) 提出的成分（见第 2.1 节）。与 Bögel et al. (2010) 的提议类似，句法组件和韵律组件之间的接口是 s（句法）-串与 p（音系）-串之间的接口。“语言信号”（Dalrymple et al. 2019: 407，其性质未进一步定义）在 s-串中被分析为最小句法单位，在 p-串中被分析为最小韵律单位（即音节）。图 13 给出了例句 Anna was studying at the university 的（非常简化的）表征（完整图景见图 15）。

#figblock(13, [Anna was studying at the university 的简化接口（Dalrymple et al. 2019: 408，仅显示 c-结构终端节点）], align(center)[
  #canvas(length: 1cm, {
    // c-结构终端节点
    let terminals = ((1.875, "N"), (3.3, "I"), (5.2, "V"), (7.1, "P"), (8.05, "D"), (10.9, "N"))
    for (x, lab) in terminals {
      clabel(x, 1.65, lab, 7.6pt)
      cline(x, 1.45, x, 1.02)
      clabel(x + 0.16, 1.22, [π], 6.8pt)
    }
    // s-string
    clabel(0.15, 0.78, [s-串：], 7.4pt)
    let words = (("Anna", 1.875), ("was", 3.3), ("studying", 5.2), ("at", 7.1), ("the", 8.05), ("university", 10.9))
    for (t, x) in words { clabel(x, 0.78, t, 7.6pt) }
    // p-string syllables
    clabel(0.15, 0.05, [p-串：], 7.4pt)
    let syls = (("æ", 1.4), ("nə", 2.35), ("wəz", 3.3), ("stʌ", 4.25), ("di", 5.2), ("ɪŋ", 6.15), ("ət", 7.1), ("ðə", 8.05), ("ju", 9.0), ("nə", 9.95), ("vɜ:", 10.9), ("sə", 11.85), ("ti", 12.8))
    for (sy, x) in syls { clabel(x, 0.05, sy, 7.5pt) }
    for (sy, x) in syls {
      cline(x, -0.1, x, -0.55)
      clabel(x + 0.15, -0.32, [β], 6.4pt)
      clabel(x, -0.72, [S], 6.8pt)
    }
    // PW / PhP 分组（三组）
    let groups = ((0, 2), (3, 9), (10, 12))
    for (a, b) in groups {
      let xa = syls.at(a).at(1)
      let xb = syls.at(b).at(1)
      cline(xa - 0.3, -0.98, xa - 0.3, -1.18)
      cline(xa - 0.3, -1.18, xb + 0.3, -1.18)
      cline(xb + 0.3, -1.18, xb + 0.3, -0.98)
      clabel((xa + xb) / 2, -1.42, [PW], 7.1pt)
      cline(xa - 0.3, -1.66, xa - 0.3, -1.86)
      cline(xa - 0.3, -1.86, xb + 0.3, -1.86)
      cline(xb + 0.3, -1.86, xb + 0.3, -1.66)
      clabel((xa + xb) / 2, -2.1, [PhP], 7.1pt)
    }
    // IntP 覆盖全部
    cline(syls.at(0).at(1) - 0.3, -2.34, syls.at(0).at(1) - 0.3, -2.54)
    cline(syls.at(0).at(1) - 0.3, -2.54, syls.at(12).at(1) + 0.3, -2.54)
    cline(syls.at(12).at(1) + 0.3, -2.54, syls.at(12).at(1) + 0.3, -2.34)
    clabel(7.1, -2.78, [IntP], 7.1pt)
  })
])

图 13 上半部分显示句法组件（s-串和 c-结构）。下半部分表征 p-结构：p-串和韵律树。p-串被分析为音节（但进一步规定见下文），音节被归组为韵律词。遵循 Lahiri & Plank (2010)，韵律结构基于节奏原则建立，具体基于扬抑格音步（见第 2.2 节）。该表征省略了音步结构，但底层形成算法仍然可见：每个韵律词的左边缘被放在词汇（句法）词中携带主重音的音节处；例如 u.ni.(VER.si.ty)#sub[ω]。功能词以及建立在次重音上的音步（如 (ˌu.ni)#sub[ft]）似乎通常与前行的韵律词一起切分。#footnote[看看这种方法如何应用于韵律单位第一个音节非重读的情况将会很有趣，例如例 (19) 的修改版 Anna or Ravi and Karla ... (Anna ∨ (Ravi ∧ Karla))，其中韵律边界直接位于 Anna 之后（Wagner 2010），而节奏方法会预测韵律边界出现在 or 之后。] 下面的例子展示了按扬抑格音步结构的韵律切分，主重读音节用大写字母表示。

#ex(19)[
  #block(width: 100%)[
    #set par(first-line-indent: 0pt, justify: false)
    (Anna was) (STUdying at the uni) (VERsity)
  ]
]

基于节奏原则形成韵律词自然会导致句法单位与韵律单位之间的规律性不匹配。然而，这种方法引出一个问题：这些单位究竟是韵律词，还是更应当被定义为音系短语？如果这些单位是韵律词，那么就出现这样的问题：在这种方法下音系短语如何定义？在图 13 中，每个音系短语都与一个韵律词相同，这是一种跨语言上非常罕见的 1 对 1 关系。#footnote[例如见 BinMin 约束族，它要求较高的韵律域包含不止一个较低韵律域的单位（等，Ghini 1993, Inkelas & Zec 1995）。]

Mycock & Lowe (2013) 扩展了串接口，假定串单位不是原子的，而应被看作特征束，以 AVM 表示。两个串及其单位之间的关系通过词库中存储的信息来调节。词汇的 s（句法）-形式包含传统形态句法信息，而 p（音系）-形式包含音段和音节结构信息以及表示词汇主重音位置的属性 syllstress。

除词汇信息外，接口处的特征结构还包括各模块中成分边缘的信息。这些“边缘特征”是必要的，以使韵律成分与句法成分能够匹配，例如为了对句法歧义结构作韵律消歧。Mycock 和 Lowe 定义了若干机制使边缘可为串所用：⇙ 和 ⇘ 表示句法节点的左、右边缘，⇝ 和 ⇝ 表示韵律节点的左、右边缘。#footnote[确切定义见 Dalrymple et al. (2019)。] 图 14 展示了例 (19) 第一个句法单位和第一个韵律单位的 AVM，其中 l(eft) 和 r(ight) 的值由一组句法节点和韵律节点组成，这些节点的边缘由该特定形式表示。

#figblock(14, [p-串与 s-串第一个单位的特征结构（Dalrymple et al. 2019: 412）], align(center)[
  #grid(columns: (1fr, 1fr), column-gutter: 1.2em)[
    #block(width: 100%)[
      #set text(size: 8.3pt)
      #align(center)[s-串单位：*Anna*]
      #table(columns: (auto, 1fr), stroke: 0.4pt + luma(70), inset: 0.25em,
        [fm], [Anna],
        [L], [#box[$\{$]IP, NP, N#box[$\}$]],
        [R], [#box[$\{$]NP, N#box[$\}$]]
      )
    ]
    #block(width: 100%)[
      #set text(size: 8.3pt)
      #align(center)[p-串单位：*æ*]
      #table(columns: (auto, 1fr), stroke: 0.4pt + luma(70), inset: 0.25em,
        [fm], [æ],
        [syllstress], [P],
        [L], [#box[$\{$]IntP, PhP, PW#box[$\}$]],
        [R], [#box[$\{\}$]]
      )
    ]
  ]
])

在接口处，“接口和谐原则”（Principle of Interface Harmony）确保 p-串与 s-串之间最佳匹配的分析被优先选择。然而要注意，该方法并未解释这一偏好如何实现。#footnote[Lowe (2016) 提出一种可能的接口和谐原则实现，采用 OT 约束形式的额外形式能力（另见 Lowe & Belyaev 2015）。对这一方法的批判性讨论见 Bögel (2015: 第 6 章)。]

此外，哪些句法成分边缘和韵律成分边缘应当匹配，即哪种韵律边界类型对句法重要、反之亦然，这一问题留待未来研究（Dalrymple et al. 2019: 419）。考虑到关于该主题已有大量文献，这令人惊讶，但某种意义上，这是假定严格并行模块（如第 2.2 节所讨论）的必然结果。

除了与句法的接口外，串接口还充当韵律与语义和 i-结构之间的接口。#footnote[由于 i-结构接口的描述与韵律—语义接口类似，感兴趣的读者可参 Dalrymple et al. (2019) 了解细节。] 语义—韵律接口通过陈述句来展示，其中语调轮廓区分陈述性陈述和疑问句。为了使语义信息在串接口处可用，c-结构获得一个“标签”PolarIntSem 以及意义构造项 [PolarInt]。与边缘值类似，该标签被下传给 s-串，放置在最右的 AVM 中。

对陈述疑问句的韵律解读需要音高信息。该信息以 H 和 L 音高重音以及边界调的形式包含在内。

Dalrymple et al. (2019) 假定，在英语陈述疑问句中，一个核心 L 调与最后一个音系短语中第一个韵律词的重读音节相联系，一个 H 边界调位于语调短语的右边缘。#footnote[英语陈述疑问句的韵律表达比这里假定的变化大得多，例如关于不同语调轮廓的讨论见 Gunlogson (2003)。] 与上文 O’Connor (2005)（第 4.2 节）类似，他们通过韵律短语结构规则来标注韵律结构。此外，一个标签 PolarInt 出现在 p-串最右的 AVM 中。于是 (20) 中的规则可以读作：在这个音系短语中，给最左的主重读音节（⇝#sub[s]）指派核心调 L，给最右单位指派右边界调；#footnote[这里右边界调的指派没有区分作为语调短语边界调出现的“边界调”（如 H%），与出现在音系短语边缘的“短语重音”（如 H−）。如果两个边缘重合，这些调形成组合，如 H-H%，这可能对解读至关重要。在音系短语层面使用边界调不幸地消除了这一区分。] 如果这些约束得到满足，则创建一个标签 PolarInt，它作为该最右单位右边缘的集合成员出现。

#ex(20)[
  #block(width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.82em, spacing: 0.3em)
    #grid(columns: (auto, auto), column-gutter: 0.5em, align: (left + top, left + top),
      [IntP #box[$arrow.r$]], [PhP\* PhP],
      [], [#box[$(("⇝"_s "n_tone") = L)$]],
      [], [#box[$(("⇝" "rb_tone") = H) arrow.r$]],
      [], [PolarInt #box[$in ("⇝" r)$]]
    )
  ]
]

图 15 展示了例 (19) 完整分析的一部分，即 PP *at the university*。除边缘特征外，两个标签 PolarIntSem 和 PolarInt 都出现在串接口的右边缘。接口和谐原则要求这两个标签同时出现，整个结构才合乎语法，但匹配过程这里未进一步详述。

#figblock(15, [陈述疑问句 *Anna was studying at the university?* 中 PP 的分析], [
  #align(center)[
    #canvas(length: 1cm, {
      let node(x, y, name, feats, fs: 5.2pt) = {
        clabel(x, y, [#text(weight: "bold", size: 7.6pt)[#name]], 7.6pt)
        if feats != none { clabel(x, y - 0.30, feats, fs) }
      }
      let mat(x, ytop, w, rows, rh: 0.31, fs: 4.9pt) = {
        let h = rows.len() * rh
        let st = 0.5pt + luma(30)
        draw.line((x - w/2, ytop), (x - w/2, ytop - h), stroke: st)
        draw.line((x - w/2, ytop), (x - w/2 + 0.08, ytop), stroke: st)
        draw.line((x - w/2, ytop - h), (x - w/2 + 0.08, ytop - h), stroke: st)
        draw.line((x + w/2, ytop), (x + w/2, ytop - h), stroke: st)
        draw.line((x + w/2 - 0.08, ytop), (x + w/2, ytop), stroke: st)
        draw.line((x + w/2 - 0.08, ytop - h), (x + w/2, ytop - h), stroke: st)
        for (i, r) in rows.enumerate() {
          clabel(x, ytop - (i + 0.5) * rh, r, fs)
        }
      }
      // ---------- 上层 c-结构 ----------
      let xc = 4.20
      node(xc, 14.68, [IP], [IP ∈(⇙ L), IP ∈(⇙ R)])
      cline(xc, 14.26, xc, 14.18)
      node(xc, 13.99, [I′], none)
      clabel(xc, 13.75, [PolarIntSem ∈(⇙ R)], 5.2pt)
      clabel(xc, 13.56, [[PolarInt]], 5.2pt)
      clabel(xc, 13.37, [I′ ∈(⇙ L), I′ ∈(⇙ R)], 5.2pt)
      cline(xc, 13.20, xc, 13.09)
      node(xc, 12.90, [VP], [VP ∈(⇙ L), VP ∈(⇙ R)])
      cline(xc, 12.48, xc, 12.39)
      node(xc, 12.21, [V′], [V′ ∈(⇙ L), V′ ∈(⇙ R)])
      cline(xc, 11.79, xc, 11.70)
      node(xc, 11.52, [PP], [PP ∈(⇙ L), PP ∈(⇙ R)])
      cline(xc, 11.10, xc, 11.01)
      node(xc, 10.83, [P′], [P′ ∈(⇙ L), P′ ∈(⇙ R)])
      // P′ 分叉到 P 与 NP
      cline(xc, 10.41, 0.82, 9.65)
      cline(xc, 10.41, 5.36, 10.33)
      node(0.82, 9.46, [P], [P ∈(⇙ L), P ∈(⇙ R)], fs: 4.9pt)
      node(5.36, 10.14, [NP], [NP ∈(⇙ L), NP ∈(⇙ R)], fs: 4.9pt)
      cline(5.36, 9.72, 3.42, 9.65)
      cline(5.36, 9.72, 6.82, 9.65)
      node(3.42, 9.46, [D], [D ∈(⇙ L), D ∈(⇙ R)], fs: 4.9pt)
      node(6.82, 9.46, [N′], [N′ ∈(⇙ L), N′ ∈(⇙ R)], fs: 4.9pt)
      cline(6.82, 9.04, 6.82, 8.96)
      node(6.82, 8.77, [N], [N ∈(⇙ L), N ∈(⇙ R)], fs: 4.9pt)
      // 省略材料的虚线
      cline(xc - 0.25, 14.38, 1.55, 13.72, dash: true)
      cline(xc - 0.25, 13.76, 1.55, 13.10, dash: true)
      cline(xc - 0.25, 12.62, 1.55, 11.96, dash: true)
      cline(xc - 0.25, 11.90, 1.55, 11.26, dash: true)
      cline(xc - 0.25, 11.28, 1.55, 10.64, dash: true)
      // ---------- π 迁移与词项矩阵 ----------
      carrow(0.82, 7.55, 0.82, 8.65)
      carrow(3.42, 7.55, 3.42, 8.65)
      carrow(6.82, 7.55, 6.82, 8.30)
      clabel(0.62, 8.10, [$pi$], 7.0pt)
      clabel(3.22, 8.10, [$pi$], 7.0pt)
      clabel(6.62, 8.10, [$pi$], 7.0pt)
      mat(0.82, 7.50, 1.45, (
        [FM　at],
        [L　{PP,P′,N}],
        [R　{P}]
      ), rh: 0.32, fs: 4.9pt)
      mat(3.42, 7.50, 1.45, (
        [FM　the],
        [L　{NP,D}],
        [R　{D}]
      ), rh: 0.32, fs: 4.9pt)
      mat(6.82, 7.50, 4.35, (
        [FM　university],
        [L　{N′,N}],
        [R　{IP,I′,VP,V′,PP,P′,NP,N′,N,PolarIntSem}]
      ), rh: 0.32, fs: 4.8pt)
      // ---------- 词项矩阵到 p-串单位的点线 ----------
      let dot(x1, y1, x2, y2) = draw.line((x1, y1), (x2, y2),
        stroke: (paint: luma(40), thickness: 0.45pt, dash: "dotted"))
      let ux = (0.46, 1.30, 2.14, 3.31, 5.10, 6.60, 8.52)
      dot(0.82, 6.52, ux.at(0), 5.78)
      dot(3.42, 6.52, ux.at(1), 5.78)
      dot(6.82, 6.52, ux.at(2), 5.78)
      dot(6.82, 6.52, ux.at(3), 5.78)
      dot(6.82, 6.52, ux.at(4), 5.78)
      dot(6.82, 6.52, ux.at(5), 5.78)
      dot(6.82, 6.52, ux.at(6), 5.78)
      // ---------- p-串特征矩阵 ----------
      let yb = 5.72
      mat(ux.at(0), yb, 0.80, (
        [FM　ət], [L　{}], [R　{}]
      ))
      mat(ux.at(1), yb, 0.80, (
        [FM　ðə], [L　{}], [R　{}]
      ))
      mat(ux.at(2), yb, 0.80, (
        [FM　ju], [L　{}], [R　{}]
      ))
      mat(ux.at(3), yb, 1.48, (
        [FM　nə], [L　{}], [R　{PhP,PW}]
      ))
      mat(ux.at(4), yb, 2.08, (
        [FM　v3:],
        [SYLLSTRESS　P],
        [N_TONE　L],
        [L　{PhP,PW}],
        [R　{}]
      ))
      mat(ux.at(5), yb, 0.84, (
        [FM　sə], [L　{}], [R　{}]
      ))
      mat(ux.at(6), yb, 2.86, (
        [FM　ti],
        [RB_TONE　H],
        [L　{}],
        [R　{IntP,PhP,PW,PolarInt}]
      ))
      // ---------- β 迁移到音节节点 ----------
      let yS = 3.55
      let sbot = (4.79, 4.79, 4.79, 4.79, 4.17, 4.79, 4.48)
      for i in range(7) {
        carrow(ux.at(i), sbot.at(i), ux.at(i), yS + 0.16)
        clabel(ux.at(i) - 0.22, sbot.at(i) - 0.35, [$beta$], 6.8pt)
        clabel(ux.at(i), yS, [*S*], 7.0pt)
      }
      // ---------- 下层 p-结构 ----------
      let pw1 = 1.91
      let pw2 = 7.57
      cline(ux.at(0), yS - 0.14, pw1, 2.92)
      cline(ux.at(1), yS - 0.14, pw1, 2.92)
      cline(ux.at(2), yS - 0.14, pw1, 2.92)
      cline(ux.at(3), yS - 0.14, pw1, 2.92)
      cline(ux.at(4), yS - 0.14, pw2, 2.92)
      cline(ux.at(5), yS - 0.14, pw2, 2.92)
      cline(ux.at(6), yS - 0.14, pw2, 2.92)
      clabel(pw1, 2.78, [*PW*], 7.2pt)
      clabel(pw1, 2.50, [PW ∈(⇙ L), PW ∈(⇙ R)], 5.0pt)
      clabel(pw2, 2.78, [*PW*], 7.2pt)
      clabel(pw2, 2.50, [PW ∈(⇙ L), PW ∈(⇙ R)], 5.0pt)
      cline(pw1, 2.34, pw1, 2.12)
      cline(pw2, 2.34, pw2, 2.12)
      clabel(pw1, 1.96, [*PhP*], 7.2pt)
      clabel(pw1, 1.68, [PhP ∈(⇙ L), PhP ∈(⇙ R)], 5.0pt)
      clabel(pw2, 1.96, [*PhP*], 7.2pt)
      clabel(pw2, 1.68, [PhP ∈(⇙ L), PhP ∈(⇙ R)], 5.0pt)
      let xI = 3.80
      cline(pw1, 1.50, xI - 0.35, 1.06)
      cline(pw2, 1.50, xI + 0.35, 1.06)
      clabel(xI, 0.88, [*IntP*], 7.4pt)
      clabel(xI, 0.60, [IntP ∈(⇙ L), IntP ∈(⇙ R)], 5.0pt)
      // 下方省略材料虚线
      cline(pw1 - 0.55, 2.68, 0.0, 2.35, dash: true)
      cline(pw1 - 0.55, 1.86, 0.0, 1.52, dash: true)
      cline(xI - 0.65, 0.78, 0.30, 0.96, dash: true)
      cline(pw1 - 0.55, 2.68, 0.0, 2.35, dash: true)
    })
  ]
])

总之，Dalrymple et al. (2019) 提出的非方向性模型把模块化推向极致：句法组件和韵律组件被视为完全独立的结构，不允许 LFG 中常见的任何共同描写机制（见 Belyaev 2023a [本卷]）。相反，关于（至少）句法成分性、韵律成分性、语义、i-结构和语调轮廓的信息被交给各自的串。句法组件与韵律组件之间的接口于是位于 s-串与 p-串之间，其中根据接口和谐原则优先匹配边缘和“标签”。

除了 Lowe (2016) 和 Lowe & Belyaev (2015) 中涉及 OT 约束的初步建议外，接口和谐原则的形式实现没有进一步详述。考虑到韵律成分、音高重音、短语重音和边界调有大量组合可能性，并且它们几乎没有任何一个可以映射到某一种特定解读，而总是与其他语法模块相互依存，串接口处标签的匹配很可能被证明是困难的。然而，引入这些标签并混合来自不同模块的信息是并行方法的必然结果。把接口简化为串意味着来自其他模块的所有潜在相关信息都必须被复制并作为串的一部分出现，在那里它可能或可能不与并行串中的材料匹配。正如 Bögel et al. (2009, 2010)（第 4.3 节）的情况一样，这在模块性方面也成问题。

通过假定更传统的共同描写方法，可以避免结构的大量复制和混合，同时承认模块性：每个模块只处理与自身模块相关的（即“本地的”）信息。这种间接参照方法首先在 Butt & King (1998) 中得到追求，并在 Bögel (2015) 及后续工作中得到进一步发展，如下一节所讨论。

#subsec[生成与理解：Bögel (2015)]

从其 2015 年的博士论文开始，Bögel 发展了一种方向性的间接参照韵律—句法接口模型，能够把语音信号整合进 LFG，并能从生成和理解两个视角解释大量现象。在这种方法中（图 16 所示），c-结构与 p-结构之间的接口通过两个迁移过程来调节：“词汇迁移”（ρ），通过多维词库交换词汇元素的音系和形态句法信息；“结构迁移”（♮），交换有关句法切分、韵律切分和语调的信息。

#figblock(16, [韵律—句法接口的抽象概览（Bögel 2015）], [
  #align(center)[
    #canvas(length: 1cm, {
      let boxl(x, y, w, h, body) = {
        draw.rect((x - w/2, y - h/2), (x + w/2, y + h/2), stroke: 0.75pt + luma(25), fill: white)
        clabel(x, y, body, 8.2pt)
      }
      boxl(3.0, 1.35, 2.35, 0.46, [c-结构])
      boxl(3.0, -0.45, 2.35, 0.46, [p-结构])
      clabel(3.0, 0.50, [s-串], 8.2pt)
      draw.circle((5.45, 0.50), radius: 0.40, stroke: 0.75pt + luma(25), fill: white)
      clabel(5.45, 0.50, [词库], 8.2pt)
      // 虚线迁移箭头 π、ρ、♮
      draw.line((3.0, 1.12), (3.0, 0.70), stroke: (paint: luma(20), thickness: 0.55pt, dash: "dashed"),
        mark: (end: ">", fill: luma(20), scale: 0.45))
      clabel(3.22, 0.94, [$pi$], 8.2pt)
      draw.line((3.0, 0.30), (3.0, -0.20), stroke: (paint: luma(20), thickness: 0.55pt, dash: "dashed"),
        mark: (end: ">", fill: luma(20), scale: 0.45))
      clabel(3.22, 0.06, [$rho$], 8.2pt)
      draw.line((3.50, 0.50), (4.93, 0.50), stroke: (paint: luma(20), thickness: 0.55pt, dash: "dashed"),
        mark: (start: ">", end: ">", fill: luma(20), scale: 0.42))
      clabel(4.20, 0.78, [$beta$], 8.2pt)
      // 左侧 η 曲线：c-结构 → p-结构
      draw.line((1.80, 1.18), (1.35, 1.05), (0.95, 0.75), (0.78, 0.40), (0.95, 0.05), (1.35, -0.22),
        stroke: 0.55pt + luma(20))
      draw.line((1.35, -0.22), (1.80, -0.30),
        stroke: 0.55pt + luma(20), mark: (end: ">", fill: luma(20), scale: 0.45))
      clabel(0.45, 0.44, [$eta$], 8.2pt)
      // p-结构到语音信号
      draw.line((3.0, -0.70), (3.0, -0.95), stroke: (paint: luma(20), thickness: 0.55pt, dash: "dashed"))
      let hs = (0.10, 0.22, 0.13, 0.28, 0.16, 0.34, 0.20, 0.31, 0.14, 0.26, 0.18, 0.33, 0.15, 0.29, 0.21, 0.12)
      for (i, h) in hs.enumerate() {
        let x = 2.48 + i * 0.068
        draw.line((x, -1.02 - h), (x, -1.02 + h), stroke: 0.9pt + luma(20))
      }
      // 生成与理解方向
      clabel(6.15, 1.38, [生成], 8.2pt)
      draw.line((5.85, 1.16), (5.85, 0.84), stroke: 0.55pt + luma(25),
        mark: (end: ">", fill: luma(25), scale: 0.42))
      clabel(6.15, -0.66, [理解], 8.2pt)
      draw.line((5.85, -0.28), (5.85, 0.04), stroke: 0.55pt + luma(25),
        mark: (end: ">", fill: luma(25), scale: 0.42))
    })
  ]
])

词汇迁移要求词条包含关于（至少）形态句法形式以及音系形式（s-形式和 p-形式，Dalrymple & Mycock 2011）的详细信息。遵循 Levelt et al. (1999)，Bögel (2015) 建立了一个多维词库，其中 s-形式编码传统形态句法信息，p-形式包含音段、节律框架和韵律词地位的信息。#footnote[还假定第三个维度“概念”，包含语义信息，但这里不再进一步讨论。] 图 17 展示了 SCB 例 (15)（在 (21) 中重复）中 čovek（“男人”）、taj（“那个”）和 joj（“她”）的（简化的）词条，其中附着词簇（joj ga je）被置于韵律第二位，在句法上“打断”了 NP taj čovek。

#ex(21)[
  #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.3em, align: (left, left, left, left, left),
    [\[Taj], [joj], [ga], [je\] čovek], [poklonio.],
    [that], [her], [it], [aux man], [presented]
  )
  #v(0.1em)
  #excont[‘That man presented her with it.’（那个男人把它送给了她。）（Schütze 1994）]
]

čovek 和 taj 的词汇 p-形式条目都标为完整韵律词（ω）。相反，joj 的 p-形式标为韵律上有缺陷的后附着词（=σ），即它在韵律上依赖于前置宿主。遵循模块性概念，每个维度只能由相关模块访问：c-结构可以访问 s-形式，p-结构可以访问 p-形式。然而，在词汇迁移过程中，词库还假定 s-形式与 p-形式之间的“转换器功能”：如果访问某个特定维度（例如从 c-结构访问 s-形式），相关维度也变得可用，其中存储的信息被投射到相应结构（例如 p-形式信息对 p-结构可用）。

#figblock(17, [SCB 语言 čovek“男人”、taj“那个”和 joj“她”的词条], align(center)[
  #block(width: 100%)[
    #set text(size: 8.2pt)
    #table(
      columns: (auto, auto, 1fr), stroke: 0.45pt + luma(70), inset: 0.28em, align: (left + top, left + top, left + top),
      table.header([], [s（句法）-形式], [p（音系）-形式]),
      [*čovek*], [
        N　#box[$(arrow.t "pred") = "‘čovek’"$]\
        #box[$(arrow.t "pers") = 3$]\
        …
      ], [
        p-形式 [tʃoʋek]\
        音段 /tʃ o ʋ e k/\
        节律框架 (ˈσ σ)#sub[ω]
      ],
      [*taj*], [
        PRON　#box[$(arrow.t "pred") = "‘pro’"$]\
        #box[$(arrow.t "pron-type") = "demon"$]\
        …
      ], [
        p-形式 [taj]\
        音段 /t a j/\
        节律框架 (ˈσ)#sub[ω]
      ],
      [*joj*], [
        PRON　#box[$(arrow.t "pred") = "‘pro’"$]\
        #box[$(arrow.t "pron-type") = "pers"$]\
        …
      ], [
        p-形式 [joj]\
        音段 /j o j/\
        节律框架 =σ
      ]
    )
  ]
])

P-结构本身由 p-图（p-diagram）表征，p-图是话语的紧凑线性表征。p-图按音节组织，每个音节是一个向量（v(ector) index）的一部分，该向量把音节与相关的音段和超音段音系信息联系起来。#footnote[底层韵律或音系单位以及不同属性的选择由研究者决定。] 在词汇迁移过程中，每个词项 p-形式所存储的信息被存入 p-图。图 18 为例 (21) 说明了这一过程。

#figblock(18, [带有例 (21) 词汇迁移材料的 p-图（生成）], align(center)[
  #block(width: 100%)[
    #set text(size: 8.2pt)
    #table(
      columns: (auto, auto, auto, auto, auto, auto, auto, auto, auto, auto), stroke: 0.45pt + luma(70), inset: 0.28em, align: (center, left, center, center, center, center, center, center, center, center),
      table.cell(rowspan: 4, align: center + horizon)[↕],
      [切分（phrasing）], [=σ], [=σ], [=σ], [(σ)#sub[ω]], [(σ], [σ)#sub[ω]], […],
      table.cell(rowspan: 4, align: center + horizon)[↕],
      [词汇重音], [–], [–], [–], [prim], [prim], [–], […],
      [音段], [/joj/], [/ga/], [/je/], [/taj/], [/tʃo/], [/ʋek/], […],
      [向量索引], [S1], [S2], [S3], [S4], [S5], [S6], […]
    )
  ]
])

图 18 中 p-图的内容与图 17 中的词汇 p-形式信息相同：例如 tʃoʋek 由两个音节组成，每个音节包含若干音段。第一个音节有主重音，整个词形成一个韵律词。这些属性及其值按音节存储，从而创建音系串的线性表征，并纵向表征与音系串每个部分关联的不同值。

除词汇信息外，p-结构还通过结构迁移接收关于句法成分性的信息。这种方法假定匹配理论#footnote[句法成分性与韵律成分性之间映射采用哪种方法由研究者决定。在本例中，基于边界的方法对附着词位置不会导致不同结果。]（见第 2.2 节），其中每个句法小句映射到一个语调短语，每个 XP 映射到一个音系短语。(22) 中的 c-结构标注为小句节点 S 建模了这种句法成分与韵律成分之间的映射方法。

#ex(22)[
  #block(width: 100%)[
    #set text(size: 7.8pt)
    #align(center)[S]
  ]
  #v(0.28em)
  #block(width: 100%)[
    #set text(size: 7.8pt)
    #set par(first-line-indent: 0pt, justify: false)
    #h(1.15em) #box[$(♮(T(*)) S_"min" "phrasing") = ι($]
  ]
  #v(0.38em)
  #block(width: 100%)[
    #set text(size: 7.8pt)
    #set par(first-line-indent: 0pt, justify: false)
    #h(1.15em) #box[$(♮(T(*)) S_"max" "phrasing") = )ι$]
  ]
]
这一标注可以读作：取当前节点（\*，这里是 S）的所有终端节点（T），对于属性 phrasing，在 p-结构中给最左音节（S#sub[min]）指派一个左 IntP 边界（ι(），给最右音节（S#sub[max]）指派一个右 IntP 边界。因此，结构迁移把较大韵律域的信息编码进 p-结构。词汇迁移和结构迁移合在一起，一方面基于词汇音系信息、另一方面基于以较大韵律域形式出现的句法成分性，为 p-结构提供初始输入（见图 19）。

如上文第 4.3 节所讨论，例 (21) 的句法分析把附着词簇置于句首位置：[joj ga je]#sub[CCL] [taj čovek]#sub[NP] [poklonio]#sub[VP]。随着信息累积，一个韵律约束违反显现出来（与模块性一致，句法既未识别也不关心这一点）：附着词被置于语调短语 ι 的起始位置，在那里它们无法附着到前置韵律宿主：(ι=σ。这一问题通过假定 p-结构按其自身原则和约束组织来解决。其中一个约束是韵律倒置（Halpern 1995），它允许附着词被置于第一个合法韵律宿主之后——在本例中是 (/taj/)#sub[ω]。因此，图 19 所描绘的音系串初始线性顺序将被调整以满足韵律约束。结果得到（最终）p-串 (taj)#sub[ω]=joj =ga =je (tʃoʋek)#sub[ω]…，它进而构成语音表征的基础。

#figblock(19, [例 (21) 的句法—韵律接口与 p-结构分析], [
  #align(center)[
    #canvas(length: 1cm, {
      let nl(x, y, body, fs: 7.4pt) = clabel(x, y, [#text(weight: "bold", size: fs)[#body]], fs)
      let dash(x1, y1, x2, y2) = cline(x1, y1, x2, y2, dash: true)
      let anno(x, y, body) = draw.content((x, y), block(fill: white, inset: 1.0pt, text(size: 5.1pt, body)))
      // ---------- 句法树 ----------
      nl(6.2, 7.75, [S])
      nl(2.1, 6.65, [CCL]); nl(5.8, 6.65, [NP]); nl(10.0, 6.65, [VP])
      nl(1.25, 5.55, [CL]); nl(2.1, 5.55, [CL]); nl(2.95, 5.55, [CL])
      nl(4.95, 5.55, [D]); nl(6.65, 5.55, [N]); nl(10.0, 5.55, [V])
      cline(6.2, 7.58, 2.1, 6.82)
      cline(6.2, 7.58, 5.8, 6.82)
      cline(6.2, 7.58, 10.0, 6.82)
      cline(2.1, 6.48, 1.25, 5.72); cline(2.1, 6.48, 2.1, 5.72); cline(2.1, 6.48, 2.95, 5.72)
      cline(5.8, 6.48, 4.95, 5.72); cline(5.8, 6.48, 6.65, 5.72)
      cline(10.0, 6.48, 10.0, 5.72)
      clabel(1.25, 4.75, [joj], 7.2pt); clabel(2.1, 4.75, [ga], 7.2pt); clabel(2.95, 4.75, [je], 7.2pt)
      clabel(4.95, 4.75, [taj], 7.2pt); clabel(6.65, 4.75, [čovek], 7.2pt); clabel(10.0, 4.75, [poklonio], 7.2pt)
      // 节点标注（带白底，避免树枝穿过文字）
      anno(5.0, 7.08, [#box[$(♮(T(*)) S_"min" "PHRASING") = ι($] \ #box[$(♮(T(*)) S_"max" "PHRASING") = )ι$]])
      anno(7.75, 6.10, [#box[$(♮(T(*)) S_"min" "PHRASING") = ϕ($] \ #box[$(♮(T(*)) S_"max" "PHRASING") = )ϕ$]])
      anno(11.15, 6.10, [#box[$(♮(T(*)) S_"min" "PHRASING") = ϕ($] \ #box[$(♮(T(*)) S_"max" "PHRASING") = )ϕ$]])
      // ---------- 虚线关联 ----------
      dash(3.75, 7.35, 1.05, 6.70)
      dash(1.05, 6.70, 0.55, 6.05)
      dash(0.55, 6.05, 0.75, 5.25)
      dash(0.75, 5.25, 1.80, 4.55)
      dash(5.65, 5.95, 4.15, 5.05)
      dash(4.15, 5.05, 3.25, 4.45)
      // 句法串
      clabel(4.55, 4.05, [joj ga je taj čovek …], 7.4pt)
      clabel(11.05, 4.05, [→ 句法串], 7.4pt)
      // 句法串到词库与 p-图的虚线
      dash(3.30, 3.78, 2.55, 2.55)
      clabel(2.15, 3.30, [$beta$], 8.2pt)
      dash(5.85, 3.78, 7.40, 3.95)
      clabel(6.65, 4.28, [$rho$], 8.2pt)
      dash(5.05, 3.78, 5.55, 2.55)
      // 词库
      let lx0 = 7.45
      let lx1 = 12.75
      let ly0 = 4.25
      let ly1 = 2.55
      draw.rect((lx0, ly1), (lx1, ly0), stroke: 0.6pt + luma(30), fill: white)
      draw.line((lx0, 3.86), (lx1, 3.86), stroke: 0.5pt + luma(30))
      draw.line((lx0, 3.42), (lx1, 3.42), stroke: 0.4pt + luma(120))
      draw.line((lx0, 2.98), (lx1, 2.98), stroke: 0.4pt + luma(120))
      draw.line((8.65, ly1), (8.65, ly0), stroke: 0.5pt + luma(30))
      clabel(10.10, 4.47, [*词库（Lexicon）*], 7.6pt)
      clabel(8.05, 4.05, [s-形式], 6.4pt); clabel(10.70, 4.05, [p-形式], 6.4pt)
      clabel(8.05, 3.64, [joj PRON], 6.4pt); clabel(10.70, 3.64, [音段 /j o j/], 6.4pt)
      clabel(8.05, 3.20, [čovek N], 6.4pt); clabel(10.70, 3.20, [音段 /tʃ o ʋ e k/], 6.4pt)
      clabel(8.05, 2.76, […], 6.4pt); clabel(10.70, 2.76, […], 6.4pt)
    })
  ]
  #v(0.35em)
  #block(width: 100%)[
    #set text(size: 7.0pt)
    #table(
      columns: (0.28fr, 2.15fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 0.55fr, 0.28fr),
      stroke: 0.45pt + luma(65), inset: 0.24em,
      align: (center, left, center, center, center, center, center, center, center, center),
      table.cell(rowspan: 4, align: center + horizon)[↕],
      [切分（PHRASING）], [(ι=σ], [=σ], [=σ], [(ϕ(σ)#sub[ω]], [(σ], [σ)#sub[ω])ϕ], […],
      table.cell(rowspan: 4, align: center + horizon)[↕],
      [词汇重音（LEX.STRESS）], [–], [–], [–], [prim], [prim], [–], […],
      [音段（SEGMENTS）], [/joj/], [/ga/], [/je/], [/taj/], [/tʃo/], [/ʋek/], […],
      [向量索引（V.INDEX）], [S1], [S2], [S3], [S4], [S5], [S6], […]
    )
  ]
  #v(0.15em)
  #align(right)[#text(size: 7.2pt)[→（初始）p-串]]
  #v(0.35em)
  #align(center)[#text(size: 8.0pt)[↓　音系原则与约束（包括韵律倒置）　↓]]
  #v(0.35em)
  #block(width: 100%)[
    #set text(size: 7.0pt)
    #table(
      columns: (0.28fr, 2.15fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 0.55fr, 0.28fr),
      stroke: 0.45pt + luma(65), inset: 0.24em,
      align: (center, left, center, center, center, center, center, center, center, center),
      table.cell(rowspan: 3, align: center + horizon)[↕],
      [切分（PHRASING）], [(ι(σ)#sub[ω]], [=σ], [=σ], [=σ], [(σ], [σ)#sub[ω]], […],
      table.cell(rowspan: 3, align: center + horizon)[↕],
      [音段（SEGMENTS）], [/taj/], [/ga/], [/je/], [/joj/], [/tʃo/], [/ʋek/], […],
      [向量索引（V.INDEX）], [S1], [S2], [S3], [S4], [S5], [S6], […]
    )
  ]
  #v(0.15em)
  #align(right)[#text(size: 7.2pt)[→（最终）p-串]]
  #v(0.30em)
  #align(center)[#text(size: 8.0pt)[↓　（语音学）]]
])

这种接口方法允许清楚地区分句法分析和韵律分析，也能解释许多其他现象，包括看似危及词汇完整性概念（Bresnan & Mchombo 1995）的著名问题。这些现象包括普什图语内附着词（Bögel 2015: 第 6 章）和瓦夫西语中附着词（Bögel et al. 2018），从纯句法视角难以解释，但用这里提出的方案可以直截了当地解释，因为韵律重构仅基于韵律约束，而不关心词完整性之类的句法约束。

刚才讨论的第二位附着词分析是一个生成过程的例子，即分析首先考虑句法结构，然后建立韵律结构。Bögel (2015) 提出的框架也允许理解过程，下面用 Butt et al. (2017, 2020) 关于乌尔都语极性 kya 的例子来展示。考虑例 (23)，该句既可以理解为极性疑问句，也可以理解为 wh-成分疑问句。

#ex(23)[
  #block(width: 100%, breakable: false)[
    #grid(columns: (auto, auto, auto, auto, auto, auto), column-gutter: 0.45em, row-gutter: 0.3em,
      [alina=ne], [zain=ko], [kya], [tohfa], [di-ya], [tʰ-a?],
      [Alina=Erg], [Zain=Acc], [what], [present.M.Sg], [give-Perf.M.Sg], [be.Past-M.Sg]
    )
    #v(0.3em)
    #block(width: 100%)[
      #set par(first-line-indent: 0pt, justify: false, leading: 0.8em, spacing: 0.25em)
      [成分疑问句：‘What gift did Alina give to Zain?’] \
      [（阿丽娜给了扎因什么礼物？）] \
      [极性疑问句：‘Did Alina give a gift to Zain?’] \
      [（阿丽娜给扎因送礼物了吗？）]
    ]
  ]
]

这一歧义对应于两种不同的可能句法分析，如图 20 所示。在 wh-成分解读中，kya 与后行名词 tohfa 一起切分。相反，在极性解读中，kya 被分析为 S 的直接女儿。

#figblock(20, [wh-解读与极性 kya 的 c-结构], align(center)[
  #grid(columns: (1fr, 1fr), column-gutter: 1em)[
    #block(width: 100%)[
      #align(center)[*wh-疑问句*]
      #ctreebox(above: 0.2em, below: 0.2em, ctree(spread: 0.95, (
        [S],
        ([KP], [alina]),
        ([KP], [zain]),
        ([NP], ([Q], [kya]), ([N], [tohfa])),
        ([VC], ([V], [diya]), ([N], [tʰa]))
      )))
    ]
    #block(width: 100%)[
      #align(center)[*极性 kya*]
      #ctreebox(above: 0.2em, below: 0.2em, ctree(spread: 0.95, (
        [S],
        ([KP], [alina]),
        ([KP], [zain]),
        ([Q], [kya]),
        ([NP], ([N], [tohfa])),
        ([VC], ([V], [diya]), ([N], [tʰa]))
      )))
    ]
  ]
])

韵律对于消解这一结构至关重要：如果 kya 是成分疑问句的一部分，它携带 H\* 重音，而在极性解读中它音高平坦。为了让语法利用这种消歧可能性，关于音高重音的信息必须在与 p-结构的接口处可用。

音高重音的范畴性解读取决于给定语音信号中的若干属性；对于 H\* 音高重音，需要基频 F0 突然上升随后相对突然下降。图 21 中的 p-图允许把这一（及其他）语音信号信息在“信号”层面（这里：每个音节的中位 F0 和时长）与在“解读”层面以 ToBI 标注形式给出的相关声学线索的范畴性解读整合起来：H\*。#footnote[解读层面的标注有意大幅简化。目前还没有完全发展的“UrduToBI”，也没有关于可能韵律域及其如何定义的清晰概念（但见 Urooj et al. 2019 的讨论）——因此用英语/德语标注系统来解读可能具有误导性。]

#figblock(21, [与例 (23) 中成分疑问句对应的语音信号的 p-图], align(center)[
  #block(width: 100%)[
    #set text(size: 7.4pt)
    #table(
      columns: (1.5cm, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
      stroke: 0.4pt + luma(75), inset: 0.16em, align: left + horizon,
      [音节索引], [S1], [S2], [S3], [S4], [S5], [S6], [S7], [S8], [S9], [S10], [S11], [S12],
      [值], [ə], [li], [na], [ne], [zæn], [ko], [kja], [t̪oh], [fa], [d̪i], [ja], [tʰa],
      [F0], [164], [211], [239], [243], [228], [229], [247], [229], [162], [147], [136], [(83)],
      [时长], [0.08], [0.16], [0.14], [0.17], [0.28], [0.23], [0.21], [0.20], [0.16], [0.13], [0.11], [0.22],
      [切分], [#box[$(ι$]], [], [], [], [], [], [], [], [], [], [], [#box[$)ι$]],
      [解读（ToBI）], [], [], [], [], [], [], [H\*], [], [], [], [], [L%]
    )
  ]
])

这实际上提供了一个语音学（即具体语音信号）与音系学/韵律之间的接口，并允许把语音信号中给出的信息整合进 LFG 语法。关于 H\* 重音的相关信息又通过结构迁移和词汇迁移在与 c-结构的接口处变得可用。

如图 22 所示，词汇迁移在多维词库中识别正确的 p-形式，并使相关的 s-形式对 c-结构可用。然后结构迁移“检查”与 c-结构节点 Q 关联的音节是否携带 H\* 重音——如果是，则把属性—值对 [question-type = constituent] 投射到 f-结构。这种方法还允许消解那些边界域是关键指示的句法歧义结构（Bögel 2020），并已被应用于更复杂的音高重音现象（Bögel & Raach 2020）。

#figblock(22, [作为成分疑问句一部分的 kya（Butt et al. 2020）], [
  #align(center)[
    #ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 1.0, (
      [S],
      ([KP], [alina=ne]),
      ([KP], [zain=ko]),
      ([NP], ([Q], [kya]), ([N], [tohfa])),
      ([VC], ([V], [diya]), ([AUX], [tha]))
    )))
  ]
  #v(0.15em)
  #block(width: 100%)[
    #set text(size: 7.8pt)
    #align(center)[Q 节点标注：#box[$(♮(T(*)) "S" "TOBI") =_c "H"$]\*；#box[$(arrow.t "QUESTION-TYPE") = "constituent"$]]
  ]
  #v(0.25em)
  #grid(columns: (1fr, 1.3fr), column-gutter: 1em, align: (top, top))[
    #block(width: 100%)[
      #set text(size: 7.6pt)
      #align(center)[*词库（Lexicon）*]
      #table(columns: (auto, 1fr), stroke: 0.4pt + luma(75), inset: 0.22em, align: (left + top, left + top),
        [s-形式], [p-形式],
        [kya Q], [/k j a/],
        [tohfa N], [/tʰ o h f a/]
      )
      #v(0.1em)
      #align(center)[ρ、♮ 迁移连接词库与 p-图（同图 19）。]
    ]
  ][
    #block(width: 100%)[
      #set text(size: 7.3pt)
      #align(center)[*p-图（S7–S12）*]
      #table(
        columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr), stroke: 0.4pt + luma(75), inset: 0.16em, align: left + horizon,
        [项目], [S7], [S8], [S9], [S10], [S11], [S12],
        [TOBI], [H\*], [], [], [], [], [],
        [时长], [0.21], [0.20], [0.16], [0.13], [0.11], [0.22],
        [F0], [247], [229], [162], [147], [136], [(83)],
        [值], [kja], [tʰoh], [fa], [dʰi], [ja], [tʰa]
      )
    ]
  ]
])

总之，Bögel (2015) 提出的方向性间接参照方法允许区分生成和理解，并已应用于大量不同语言现象。它是 LFG 中第一个以具体语音信号数据的形式整合口语的方法，并把 LFG 推向第 3 节讨论的更偏心理语言学的语言模型。

#sec[结论]

本章按时间顺序概述了 LFG 中研究韵律及其接口的不同方法。正如这些不同提议所示，在这一特定接口上的工作总是需要讨论一般语法架构，特别是模块互动。总体而言，LFG 文献中可区分两大思想流派：间接参照方法和并行方法。间接参照方法假定 p-结构受来自不同模块的信息（例如句法成分性）的影响。此外，p-结构假定受其自身原则和约束的支配，其中包括节奏原则、韵律倒置，或对韵律域大小的约束。间接参照方法在 Butt & King (1998)、O’Connor (2005) 和 Bögel (2015) 及后续论文中得到追求。虽然这些提议在整体架构上存在差异，但在所有这些方法中，模块之间的接口都按传统共同描写的 LFG 标注来组织。

第二大思想流派，即并行方法，假定各模块并行建立。在这种观点下，每个模块依据自身原则和约束建立，而不从其他模块获得“输入”。P-结构假定依据节奏原则形成，从而解释在韵律成分性与句法成分性之间发现的不匹配。c-结构与 p-结构之间的接口被简化为句法串与音系串之间的接口，这两个串被扩展以包含韵律信息和句法/语义信息。然后“匹配”两个串中都存在的信息。这种方法最突出地在 Dalrymple & Mycock (2011)、Mycock & Lowe (2013) 及后续工作中得到追求。Bögel et al. (2009, 2010) 也属于第二组。然而，在这种方法下，p-结构的确切性质从未被定义，因此更难划定界限。

本章第二个要点是，这里介绍的大多数提议都假定某种方向性，这也与心理语言学和计算方法一致（Forst & King 2023 [本卷]）：Butt & King (1998) 为“生成”，Bögel et al. (2009, 2010) 和 O’Connor (2005) 为“理解”，Bögel (2015) 对二者作开放讨论。这一区分在 Dalrymple & Mycock (2011) 和 Mycock & Lowe (2013) 的提议中不明显，它们代表一种每个模块独立于其他模块建立结构的视角。据我所知，这些语法架构观和一般语言分析观之间的差异尚未得到公开辩论。本章希望通过对每种思想流派所追求的目标以及这些思想如何实现作非常具体的展示，为更一般的语法架构讨论作出贡献。

#subsec[致谢]

感谢 Tracy H. King、Miriam Butt 和两位匿名审稿人提出的详细意见，感谢 Mary Dalrymple 的无限耐心。

#refhead()

#refitem[Asudeh, Ash. 2009. Reflexives in the correspondence architecture. Slides of a talk presented at the University of Iceland.]

#refitem[Baumann, Stefan, Johannes Becker, Martine Grice & Doris Mücke. 2007. Tonal and articulatory marking of focus in German. In *Proceedings of the International Congress of Phonetic Sciences (ICPhS)*.]

#refitem[Beckman, Mary E., Julia Hirschberg & Stefanie Shattuck-Hufnagel. 2005. The original ToBI system and the evolution of the ToBI framework. In Sun-Ah Jun (ed.), *Prosodic typology: The phonology of intonation and phrasing*, chap. 2, 9–54. Oxford: Oxford University Press. DOI: 10.1093/acprof:oso/9780199249633.003.0002.]

#refitem[Beckman, Mary E. & Janet B. Pierrehumbert. 1986. Intonational structure in English and Japanese. *Phonology Yearbook* 3. 255–309.]

#refitem[Belyaev, Oleg. 2023a. Core concepts of LFG. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 23–96. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185936.]

#refitem[Belyaev, Oleg. 2023b. Introduction to LFG. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 3–22. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185934.]

#refitem[Bennett, Ryan & Emily Elfner. 2019. The syntax-prosody interface. *Annual Review of Linguistics* 5. 151–171. DOI: 10.1146/annurev-linguistics-011718-012503.]

#refitem[Bögel, Tina. 2015. *The syntax-prosody interface in Lexical Functional Grammar*. Konstanz: University of Konstanz. (Doctoral dissertation).]

#refitem[Bögel, Tina. 2020. German case ambiguities at the interface: Production and comprehension. In Gerrit Kentner & Joost Kremers (eds.), *Prosody in syntactic encoding* (Linguistische Arbeiten 573), 51–84. Berlin: De Gruyter.]

#refitem[Bögel, Tina, Miriam Butt, Ronald M. Kaplan, Tracy Holloway King & John T. III Maxwell. 2009. Prosodic phonology in LFG: A new proposal. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’09 conference*, 146–166. Stanford: CSLI Publications.]

#refitem[Bögel, Tina, Miriam Butt, Ronald M. Kaplan, Tracy Holloway King & John T. III Maxwell. 2010. Second position and the prosody-syntax interface. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’10 conference*, 106–126. Stanford: CSLI Publications. http://csli-publications.stanford.edu/LFG/15/papers/lfg10boegeletal.pdf.]

#refitem[Bögel, Tina, Miriam Butt & Sebastian Sulger. 2008. Urdu Ezafe and the morphology-syntax interface. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’08 conference*, 129–149. Stanford: CSLI Publications.]

#refitem[Bögel, Tina & Lea Raach. 2020. Swabian ed and edda: Negation at the interfaces. In Miriam Butt & Ida Toivonen (eds.), *Proceedings of the LFG ’20 conference*, 47–67. Stanford: CSLI Publications.]

#refitem[Bögel, Tina, Saeed Reza Yousefi & Mahinnaz Mirdehghan. 2018. Vafsi oblique pronouns: Stress-related placement patterns. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’18 conference*, 88–108. Stanford: CSLI Publications.]

#refitem[Bresnan, Joan & Sam A. Mchombo. 1995. The lexical integrity principle: Evidence from Bantu. *Natural Language & Linguistic Theory* 13(2). 181–254. DOI: 10.1007/bf00992782.]

#refitem[Butt, Miriam, Tina Bögel & Farhat Jabeen. 2017. Polar kya and the prosody-syntax-pragmatics interface. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’17 conference*, 125–145. Stanford: CSLI Publications.]

#refitem[Butt, Miriam, Farhat Jabeen & Tina Bögel. 2020. Ambiguity resolution via the syntax-prosody interface: The case of kya ‘what’ in Urdu/Hindi. In Gerrit Kentner & Joost Kremers (eds.), *Prosody in syntactic encoding* (Linguistische Arbeiten 573), 85–118. Berlin: De Gruyter.]

#refitem[Butt, Miriam & Tracy Holloway King. 1998. Interfacing phonology with LFG. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’98 conference*. Stanford: CSLI Publications.]

#refitem[Chen, Matthew Y. 1987. The syntax of Xiamen tone sandhi. *Phonology Yearbook* 4. 109–149. DOI: 10.1017/s0952675700000798.]

#refitem[Dalrymple, Mary. 2001. *Lexical Functional Grammar* (Syntax and Semantics 34). New York: Academic Press. DOI: 10.1163/9781849500104.]

#refitem[Dalrymple, Mary, Ronald M. Kaplan, John T. III Maxwell & Annie Zaenen (eds.). 1995. *Formal issues in Lexical-Functional Grammar*. Stanford: CSLI Publications.]

#refitem[Dalrymple, Mary, John J. Lowe & Louise Mycock. 2019. *The Oxford reference guide to Lexical Functional Grammar*. Oxford: Oxford University Press. DOI: 10.1093/oso/9780198733300.001.0001.]

#refitem[Dalrymple, Mary & Louise Mycock. 2011. The prosody-semantics interface. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’11 conference*, 173–193. Stanford: CSLI Publications.]

#refitem[Elordieta, Gorka. 2008. An overview of theories of the syntax-phonology interface. *Anuario del Seminario de Filología Vasca “Julio de Urquijo”* 42(1). 209–286.]

#refitem[Féry, Caroline. 2020. Grammatical reflexes of information structure in Germanic languages. In Michael T. Putnam & B. Richard Page (eds.), *Cambridge handbook for Germanic linguistics*, 661–685. Cambridge, UK: Cambridge University Press. DOI: 10.1017/9781108378291.029.]

#refitem[Forst, Martin & Tracy Holloway King. 2023. Computational implementations and applications. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 1083–1123. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185986.]

#refitem[Frota, Sónia. 2012. Prosodic structure, constituents, and their implementation. In Abigail C. Cohn, Cécile Fougeron & Marie K. Huffman (eds.), *The Oxford handbook of laboratory phonology*, chap. 11, 255–265. Oxford: Oxford University Press.]

#refitem[Ghini, Mirco. 1993. Phi-formation in Italian: A new proposal. *Toronto Working Papers in Linguistics* 12(2). 41–78.]

#refitem[Goldsmith, John. 1976. *Autosegmental phonology*. Cambridge, MA: Massachusetts Institute of Technology. (Doctoral dissertation).]

#refitem[Grice, Martine & Stefan Baumann. 2002. Deutsche Intonation und GToBI. *Linguistische Berichte* 191. 267–298.]

#refitem[Grice, Martine, D. Robert Ladd & Amalia Arvaniti. 2000. On the place of phrase accents in intonational phonology. *Phonology* 17(2). 143–185. DOI: 10.1017/s0952675700003924.]

#refitem[Gunlogson, Christine. 2003. *True to form: Rising and falling declaratives as questions in English*. New York: Routledge. DOI: 10.4324/9780203502013.]

#refitem[Halpern, Aaron. 1995. *On the placement and morphology of clitics*. Stanford: CSLI Publications.]

#refitem[Hayes, Bruce. 1989. The prosodic hierarchy in meter. In Paul Kiparsky & Gilbert Youmanns (eds.), *Rhythm and meter*, 201–260. Orlando: Academic Press. DOI: 10.1016/b978-0-12-409340-9.50013-9.]

#refitem[Hayes, Bruce & Aditi Lahiri. 1991. Bengali intonational phonology. *Natural Language & Linguistic Theory* 9(1). 47–96. DOI: 10.1007/bf00133326.]

#refitem[Inkelas, Sharon & Draga Zec. 1995. Syntax-phonology interface. In John A. Goldsmith (ed.), *The handbook of phonological theory*, chap. 15, 535–549. Cambridge, MA: Blackwell.]

#refitem[Jackendoff, Ray. 2002. *Foundations of language: Brain, meaning, grammar, evolution*. Oxford: Oxford University Press. DOI: 10.1093/acprof:oso/9780198270126.001.0001.]

#refitem[Jackendoff, Ray. 2009. The Parallel Architecture and its place in cognitive science. In Bernd Heine & Heiko Narrog (eds.), *The Oxford handbook of linguistic analysis*, chap. 23, 583–605. Oxford: Oxford University Press. DOI: 10.1093/oxfordhb/9780199544004.013.0023.]

#refitem[Jones, Stephen. 2016. The syntax–prosody interface in Korean: Resolving ambiguity in questions. In Doug Arnold, Miriam Butt, Berthold Crysmann, Tracy Holloway King & Stefan Müller (eds.), *Proceedings of the joint 2016 conference on Head-Driven Phrase Structure Grammar and Lexical Functional Grammar*. Stanford: CSLI Publications.]

#refitem[Kaisse, Ellen M. 1985. *Connected speech: The interaction of syntax and phonology*. Orlando: Academic Press.]

#refitem[Kaplan, Ronald M. 1987. Three seductions of computational psycholinguistics. In Peter Whitelock, Mary McGee Wood, Harold L. Somers, Rod Johnson & Paul Bennett (eds.), *Linguistic theory and computer applications*, 149–188. London: Academic Press. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 339–367).]

#refitem[Kaplan, Ronald M. & Martin Kay. 1994. Regular models of phonological rule systems. *Computational Linguistics* 20. 331–478.]

#refitem[Kingston, John. 2019. The interface between phonetics and phonology. In William F. Katz & Peter F. Assmann (eds.), *The Routledge handbook of phonetics*, 359–400. Abingdon/New York: Routledge. DOI: 10.4324/9780429056253-14.]

#refitem[Kügler, Frank, Stefan Baumann, Bistra Andreeva, Bettina Braun, Martine Grice, Jana Neitsch, Oliver Niebuhr, Jörg Peters, Christine T. Röhr, Antje Schweitzer & Petra Wagner. 2019. Annotation of German intonation: DIMA compared with other annotation systems. In S. Calhoun, P. Escudero, M. Tabain & P. Warren (eds.), *Proceedings of the International Congress of Phonetic Sciences (ICPhS)*. Australasian Speech Science & Technology Association Inc.]

#refitem[Ladd, D. Robert. 1986. Intonational phrasing: The case for recursive prosodic structure. *Phonology Yearbook* 3. 311–340. DOI: 10.1017/s0952675700000671.]

#refitem[Lahiri, Aditi & Jennifer Fitzpatrick-Cole. 1999. Emphatic clitics and focus intonation in Bengali. In René Kager & Wim Zonneveld (eds.), *Phrasal phonology*, 119–144. University of Nijmegen Press.]

#refitem[Lahiri, Aditi & Frans Plank. 2010. Phonological phrasing in Germanic: The judgement of history, confirmed through experiment. *Transactions of the Philological Society* 108(3). 372–398. DOI: 10.1111/j.1467-968x.2010.01246.x.]

#refitem[Lehiste, Ilse, Joseph P. Olive & Lynn A. Streeter. 1976. Role of duration in disambiguating syntactically ambiguous sentences. *The Journal of the Acoustical Society of America* 60. 1199–1202. DOI: 10.1121/1.381180.]

#refitem[Levelt, Willem J. M. 1999. Models of word production. *Trends in Cognitive Sciences* 3(6). 223–232. DOI: 10.1016/s1364-6613(99)01319-4.]

#refitem[Levelt, Willem J. M., Ardi Roelofs & Antje S. Meyer. 1999. A theory of lexical access in speech production. *Behavioral and Brain Sciences* 22. 1–75. DOI: 10.1017/s0140525x99001776.]

#refitem[Liberman, Mark. 1975. *The intonational system of English*. Cambridge, MA: Massachusetts Institute of Technology. (Doctoral dissertation).]

#refitem[Lowe, John J. 2016. Clitics: Separating syntax and prosody. *Journal of Linguistics* 52(2). 375–419.]

#refitem[Lowe, John J. & Oleg Belyaev. 2015. Clitic positioning in Ossetic. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’15 conference*, 229–249. Stanford: CSLI Publications.]

#refitem[McCarthy, John J. & Alan Prince. 1993. Generalized alignment. In Geert Booij & Jaap van Marle (eds.), *Yearbook of morphology*, 79–153. Dordrecht: Kluwer Academic Publishers. DOI: 10.1007/978-94-017-3712-8_4.]

#refitem[McCawley, James D. 1968. *The phonological component of a grammar of Japanese*. The Hague: Mouton.]

#refitem[Mycock, Louise. 2006. *The typology of wh-questions*. Manchester: University of Manchester. (Doctoral dissertation).]

#refitem[Mycock, Louise & John J. Lowe. 2013. The prosodic marking of discourse functions. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’13 conference*, 440–460. Stanford: CSLI Publications.]

#refitem[Nespor, Marina & Irene Vogel. 1986. *Prosodic phonology*. Berlin: De Gruyter Mouton. DOI: 10.1515/9783110977790.]

#refitem[Nespor, Marina & Irene Vogel. 1989. On clashes and lapses. *Phonology* 6(1). 69–116. DOI: 10.1017/s0952675700000956.]

#refitem[O’Connor, Robert. 2005. Clitics in LFG: Prosodic structure and phrasal affixation. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’05 conference*. Stanford: CSLI Publications.]

#refitem[Pierrehumbert, Janet B. 1980. *The phonology and phonetics of English intonation*. Cambridge, MA: Massachusetts Institute of Technology. (Doctoral dissertation).]

#refitem[Pierrehumbert, Janet B. & Mary E. Beckman. 1988. *Japanese tone structure*. Cambridge, MA: The MIT Press.]

#refitem[Prince, Alan & Paul Smolensky. 2004. *Optimality theory: Constraint interaction in Generative Grammar*. Oxford/Malden: Blackwell. DOI: 10.1002/9780470759400.]

#refitem[Sadock, Jerrold M. 1991. *Autolexical Syntax: A theory of parallel grammatical representations*. Chicago: University of Chicago Press.]

#refitem[Schütze, Carson. 1994. Serbo-Croatian second position clitic placement and the phonology-syntax interface. In Andrew Carnie, Heidi Harley & T. Bures (eds.), *MIT Working Papers in Linguistics: Papers on phonology and morphology*, 373–473. Cambridge, MA: Department of Linguistics & Philosophy, MIT. Revised version.]

#refitem[Selkirk, Elisabeth O. 1978. On prosodic structure and its relation to syntactic structure. In Thorstein Fretheim (ed.), *Nordic Prosody II*, 111–140. Tapir.]

#refitem[Selkirk, Elisabeth O. 1984. *Phonology and syntax: The relation between sound and structure*. Cambridge, MA: The MIT Press.]

#refitem[Selkirk, Elisabeth O. 1986. On derived domains in sentence phonology. *Phonology Yearbook* 3. 371–405. DOI: 10.1017/s0952675700000695.]

#refitem[Selkirk, Elisabeth O. 1995. The prosodic structure of function words. In Jill N. Beckmann, Laura Walsh Dickey & Suzanne Urbanczyk (eds.), *Papers in Optimality Theory*. Amherst: GLSA.]

#refitem[Selkirk, Elisabeth O. 2009. On clause and intonational phrase in Japanese: The syntactic grounding of prosodic constituent structure. *Gengo Kenkyu (Journal of the Linguistic Society of Japan)* 136. 35–73.]

#refitem[Selkirk, Elisabeth O. 2011. The syntax-phonology interface. In John A. Goldsmith, Jason Riggle & Alan C. L. Yu (eds.), *The handbook of phonological theory*, 435–484. Malden, MA: Blackwell. DOI: 10.1002/9781444343069.ch14.]

#refitem[Shattuck-Hufnagel, Stefanie & Alice Turk. 1996. A prosody tutorial for investigators of auditory sentence processing. *Journal of Psycholinguistic Research* 25(2). 193–247. DOI: 10.1007/bf01708572.]

#refitem[Silverman, Kim, Mary Beckman, John Pitrelli, Mari Ostendorf, Colin Wightman, Patti Price, Janet B. Pierrehumbert & Julia Hirschberg. 1992. ToBI: A standard for labeling English prosody. In *Proceedings of the 1992 International Conference on Spoken Language Processing*. Banff.]

#refitem[Sweet, Henry. 1904. *Elementarbuch des gesprochenen Englisch*. 3rd edn. Leipzig: Tauchnitz [u.a.]]

#refitem[Urooj, Saba, Benazir Mumtaz & Sarmad Hussain. 2019. Urdu intonation. *Journal of South Asian Linguistics* 10. Special issue on the prosody of South Asian languages.]

#refitem[Varaschin, Giuseppe. 2023. LFG and Simpler Syntax. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 2029–2067. Berlin: Language Science Press. DOI: 10.5281/zenodo.10186052.]

#refitem[Wagner, Michael. 2010. Prosody and recursion in coordinate structures and beyond. *Natural Language & Linguistic Theory* 28. 183–237. DOI: 10.1007/s11049-009-9086-0.]

#refitem[Wells, John C. 1970. Local accents in England and Wales. *Journal of Linguistics* 6(2). 231–252. DOI: 10.1017/s0022226700002632.]

#refitem[Zaenen, Annie. 2023. Information structure. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 823–853. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185972.]

#refitem[Zaenen, Annie & Ronald M. Kaplan. 1995. Formal devices for linguistic generalizations: West Germanic word order in LFG. In Jennifer S. Cole, Georgia M. Green & Jerry L. Morgan (eds.), *Linguistics and computation*, 3–27. Stanford: CSLI Publications. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 215–240).]
