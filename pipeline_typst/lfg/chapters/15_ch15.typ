#import "../template.typ": *

// 与 template.typ 中的 refitem 版式一致
#let refitem(body) = block(width: 100%, above: 0pt, below: 0.42em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.3em, justify: false, leading: 0.72em)
  #set text(size: 8.9pt)
  #body
]

// 证明推导行：左侧为公式（上带横线），右侧为规则名
#let pr(body, rule) = (
  block(stroke: (top: 0.45pt), inset: (top: 1.7pt, x: 1pt), width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.68em)
    #text(size: 8.2pt, body)
  ],
  text(size: 7.0pt, fill: luma(60), rule)
)
#let pr0(body) = (
  block(width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.68em)
    #text(size: 8.4pt, body)
  ],
  [],
)
#let pblock(rows) = grid(
  columns: (1fr, auto),
  column-gutter: 0.55em,
  row-gutter: 0.34em,
  align: (left + bottom, left + bottom),
  ..rows.flatten()
)

#chap(15, [Glue 语义学])
#byline[阿什·阿苏德（Ash Asudeh）]
#affil[罗切斯特大学（University of Rochester）]

#abstract[
胶水语义学（Glue Semantics，简称 Glue）是一个关于语义组合与句法—语义接口的通用框架。它假定句法具有自主性，因此必须与某种句法理论配对；本章聚焦于以 LFG 作为句法理论。首先介绍 Glue 逻辑（线性逻辑的一个片段），以此突显 Glue 中语义组合的资源敏感性。其次，在不涉及 LFG 或其他句法理论的情况下呈现 Glue，以此突显 Glue 的灵活组合特性。第三，讨论句法—语义接口，以此突显 Glue 的句法自主性，并借此将 Glue 与一些著名的替代方案进行比较对照。第四，将 Glue 与 LFG 配对（LFG+Glue），以此突显该理论的另一重要特性——句法/语义非同构。最后，简要回顾若干具体现象并概述其分析：量词辖域、修饰、时态、事件、论元结构、多词表达式以及照应。
]

#block(width: 100%, above: 0em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #set text(size: 8.4pt, fill: luma(85))
  Ash Asudeh. 2023. Glue semantics. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 651–697. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185964.
]

#sec[引言]

组合语义学的基本原理如下：

#ex(1)[
  #block(width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
    #strong[组合性原则（Principle of Compositionality, PoC）]\
    “整体的意义是各部分意义的函数。”（Partee 1995）
  ]
]

根据组合性原则，一个表达式的意义既取决于它的各部分，也取决于它的句法。与意义相关的句法方面包括 num、pers、tense 等标准特征，以及句法谓词—论元关系和局部与非局部句法依存关系。在 LFG 中，这些内容全部在功能结构（f-结构）中表示，因此 LFG 中与组合语义学相关的句法表征就是 f-结构。

但组合上相关的特征和关系是如何从 f-结构获得的呢？这实际上是一个关于句法与语义之间映射的问题，即句法—语义接口的性质问题。#footnote[遗憾的是，由于在句法理论中被过度使用，这一术语的含义已经有些被稀释；在那些理论中，这种映射往往没有得到足够细致的刻画。] LFG 的对应架构（Correspondence Architecture，Kaplan 1987, 1995）中不同层级之间可以通过两种基本方式建立联系：通过分析来描写（description by analysis）和共描写（co-description）。这两种方法都已被应用于 LFG 的句法—语义接口。

Halvorsen (1983) 为 LFG 发展了最初的语义学，其中对 f-结构分析特征（包括语法功能和其他关系依存），以获得对组合语义的描写。这是通过分析来描写的一个例子（Halvorsen & Kaplan 1988, Kaplan 1995），在精神上类似于逻辑形式（LF）语义学（Heim & Kratzer 1998），尽管输入的句法结构在形式上相当不同。这种通过分析来描写的方法实际上作出了与 LF 语义学相同的假设：语义解释函数作用于整个句法结构——在 LF 语义学中是一棵标准的非缠结树，在 LFG 的通过分析来描写语义学中则是一个 f-结构。

Halvorsen & Kaplan (1988) 提出了一种共描写的替代方案。按照共描写，一个词汇项指定它的 c-结构范畴（这刻画了其句法分布），同时也指定它对 f-结构、语义结构（s-结构）以及任何其他语法模块的贡献。对 f-结构、s-结构等的贡献通过一组约束和等式来实现，这些约束和等式的解决定该词汇项的非 c-结构贡献。#footnote[关于对应架构某一版本的基本介绍，见 Asudeh (2012: 第 3 章)。] 因此，在这一观点下，一个句法构成成分同时共描写它对组合语义的贡献。

Glue 语义学进一步发展和系统化了 Halvorsen & Kaplan (1988) 的共描写思想。#footnote[为 LFG 的 Xerox 语言环境（XLE）实现（Crouch et al. 2011）所开发的 Glue 实现采用了通过分析来描写的方法，但这是出于必要而非设计。共描写版本的 Glue 需要对 XLE 底层实现进行修改，而通过分析来描写的 Glue 则不需要。另见 Andrews (2008) 对通过分析来描写与共描写两种 Glue 路径的讨论。] 与通过分析来描写相对，共描写式的 LFG 语义学属于由 Montague (1973) 逐条规则方法发展而来的句法—语义接口传统，这里采用 Bach (1976) 的术语。这一传统的典型代表是范畴语法（Categorial Grammar, CG；基本概览和基础文献见 Wood 1993）。事实上，Dalrymple, Gupta, et al. (1999) 讨论了 Glue 与类型逻辑传统中的范畴语法之间的紧密联系（概览与进一步文献见例如 Carpenter 1997, Morrill 1994, 2011, Moortgat 1997）。

然而，Glue 语义学和范畴语法对语序句法与组合语义句法之间的关系作出了不同的假设（关于 CG 这一方面的讨论和进一步文献，见 Steedman 2014）。LFG 关于普遍语法的论断（Bresnan et al. 2016: 第 4 章）有助于突显这一区别。表示语序的 c-结构在跨语言上高度变异，而表示句法特征和依存关系的 f-结构在跨语言上基本不变。这反映在如下事实上：嵌入在 f-结构中是有意义的，但同一 f-结构中特征之间的顺序则没有意义，如 (2) 和 (3) 所示：

#ex(2)[
  #grid(columns: (auto, auto, auto), column-gutter: 0.7em, align: horizon,
    fs(("att1", fs(("att2", "val")))),
    $≠$,
    fs(("att2", "val"))
  )
]

#ex(3)[
  #grid(columns: (auto, auto, auto), column-gutter: 0.7em, align: horizon,
    fs(("att1", "val1"), ("att2", "val2")),
    $=$,
    fs(("att2", "val2"), ("att1", "val1"))
  )
]

像瓦尔皮里语（Warlpiri）这样语序相对自由的语言，其 c-结构与像英语这样语序相对固定的语言差别很大。然而，两种语言具有相似的 f-结构，这预测它们在句法特征和依存关系方面是相似的（Bresnan et al. 2016: 第 1 章）。如果组合语义是从 c-结构计算的，那将与理论相抵触，因为对语义而言跨语言相关的信息被捕捉在无序的 f-结构中。因此，Glue 语义学使用一种可交换的逻辑来进行组合，而事实证明这带来了超出最初启发 Glue 的那些洞见。#footnote[注意，这里的“逻辑”一词不仅仅意指表示意义的表征语言，而是指一个从其他公式推导公式的演绎系统，即从前提和已证结论证明结论的系统。] 下面将从更高层次的视角更仔细地探讨这一点。

Glue 语义学框架的最早论文发表于 20 世纪 90 年代中期（Dalrymple et al. 1993, Dalrymple, Lamping, Pereira, et al. 1995, Dalrymple, Gupta, et al. 1997, Dalrymple, Lamping, Pereira, et al. 1997）。关于 Glue 的最初几部主要出版物，包括这些论文中大多数的修订版本，出现在 Dalrymple (1999) 中。这些出版物都假定某种版本的 LFG 句法。然而应当牢记，Glue 语义学是一个关于语义组合和句法—语义接口的通用框架，在这个意义上它独立于 LFG 本身。Glue 作出的关键句法假设是向心性（headedness），这一假设在所有形式句法理论中都是普遍的，尽管具体细节各有不同。因此，Glue 为语义组合和句法—语义接口提供了一种高度灵活且适应性强的路径。除 LFG 外，Glue 语义学还已被定义用于若干句法框架，包括词汇化树邻接语法（Frank & van Genabith 2001）、HPSG（Asudeh & Crouch 2002b）、最简方案（Gotham 2018）以及通用依存（Gotham & Haug 2018）。

Asudeh (2022: 324) 强调了 Glue 语义学的以下高层特性：#footnote[感谢 Asudeh (2022) 的一位匿名审稿人提出“句法/语义非同构”这一术语。]

#glist-enum(
  [*资源敏感的组合*。Glue 中组合的逻辑是资源敏感的：组合的底层逻辑本身要求，从句法中例示出来的所有且仅有那些资源/前提都被用于语义组合。],
  [*灵活的组合*。Glue 中组合的逻辑是可交换的。语义组合与句法有系统性的关联并受其约束，但并不由句法语序决定。语义组合受到资源敏感组合的严格限制。],
  [*句法的自主性*。作为灵活组合的推论，Glue 的逻辑假设产生真正自主的句法。语义组合是可交换的，但句法不是：句法受语序约束，而这些约束不适用于语义组合。],
  [*句法/语义非同构*。作为句法自主性的推论，语法构成成分（例如词汇项）可以贡献多个 Glue 项，它们全都被贡献给语义证明；也可以完全不贡献 Glue 项。并不要求一个构成成分必须对解释恰好作出一个贡献。]
)

在 Asudeh (2022) 中，我把这些特性用作一个宏观讨论的组织主题，那个讨论主要把 LFG 与 Glue 的结合（通常称为 LFG+Glue）置于背景之中。这里我希望反过来把 LFG+Glue 置于前景，但把这些特性集中放在一处仍然是有用的，因为下文偶尔会提到它们。

我还想强调，至少就上述表述而言，这些特性并非完全相互独立。资源敏感的程度源于人们为 Glue 逻辑所选择的线性逻辑（Girard 1987）的特定片段，但带有全称例示的蕴涵片段是常用的，而且这一片段高度资源敏感，下一节将对此作出说明。从资源敏感性可以推出对灵活组合的一些自动约束，使其并非“怎么都行”。灵活组合反过来又允许真正的句法自主性，这自然契合 LFG 的总体理念：允许对应架构中不同语言模块之间存在不匹配（Kaplan 1987, 1995, Asudeh 2006）。最后，既然句法自主于语义，又具备灵活组合，那么并不能推出组合分析只有在每个构成成分都对语义组合恰好贡献一个意义时才可能。构成成分可以对意义毫无贡献，例如虚主语（expletive subjects）或 do-支持中的 do；也可以对语义组合贡献多个意义。

#sec[Glue 逻辑：资源敏感的组合]

Glue 逻辑是线性逻辑的一个片段（Girard 1987, Crouch & van Genabith 2000）。线性逻辑可以看作一种资源逻辑：线性逻辑证明中的每个前提都必须恰好使用一次。#footnote[Girard (1987) 为线性逻辑定义了两个模态算子：!（Of course!）和 ?（Why not?）。这些算子加在特定前提之前（如 !A 或 ?A），从而允许关闭对该前提的资源核算。Glue 的一些早期工作在并列分析中使用了 ! 模态（Kehler et al. 1995, 1999）。然而，Asudeh (2004, 2005a) 主张一种更严格的资源敏感性概念，它来自一个更简单、不含模态的线性逻辑片段。Asudeh & Crouch (2002a) 提出了并列的多态 Glue 分析（Steedman 1985, Emms 1990, 1992）。Asudeh & Crouch (2002a) 的路径不需要该模态；另见 Dalrymple et al. (2019: 第 16 章)。] 这可以从子结构逻辑的视角得到有益的理解。子结构逻辑“关注结构规则的行为和存在——更具启发性地说，是结构规则的缺失。这些是逻辑中的特定规则，支配信息集合的行为。”（Restall 2000: 1–2；原文强调）基本的直觉是，结构规则的选择允许对某些信息系统作出精确的逻辑刻画。语言可以被理解为信息。例如，Chomsky (1986, 1995) 可以理解为从认知视角把语言刻画为信息。另一个例子是从逻辑视角把语言刻画为信息，如 van Benthem (1991) 那样。

与语言学中的子结构逻辑特别相关的三条结构规则是弱化、收缩和交换律：#footnote[这些结构规则中的记法理解如下。Γ 表示逻辑中的一组项，而 A、B 表示逻辑中的特定项。单横线 ⊢ 表示从左侧到右侧的有效推导/证明；例如 Γ ⊢ B 表示 B 可从 Γ 证明。分隔规则上下部分的横线表示，底部可以通过所讨论的规则从顶部推导出来（即顶部序列可以被底部序列替换）。例如，弱化规则说的是：给定 Γ ⊢ B，可以推出 Γ, A ⊢ B；即在该规则下，每个 Γ ⊢ B 的实例都可以替换为 Γ, A ⊢ B。]

#ex(4)[
  #grid(columns: (1fr, 1fr), column-gutter: 1.2em, align: horizon,
    align(center)[$ frac((Gamma ⊢ B), (Gamma, A ⊢ B)) $],
    [直觉：一个前提可以被自由地添加]
  )
]

#ex(5)[
  #grid(columns: (1fr, 1fr), column-gutter: 1.2em, align: horizon,
    align(center)[$ frac((Gamma, A, A ⊢ B), (Gamma, A ⊢ B)) $],
    [直觉：一个前提的任何额外出现都可以被自由地丢弃]
  )
]

#ex(6)[
  #grid(columns: (1fr, 1fr), column-gutter: 1.2em, align: horizon,
    align(center)[$ frac((Gamma, A, B ⊢ C), (Gamma, B, A ⊢ C)) $],
    [直觉：前提可以被自由地重新排序]
  )
]

如果一个逻辑缺少弱化和收缩规则，那么该逻辑中的前提就不能被添加或丢弃，因此该逻辑就是一个资源逻辑。不过，我们也可以根据交换律来区分逻辑：资源逻辑可以是可交换的，也可以是非可交换的。线性逻辑是一种可交换的资源逻辑。相比之下，Lambek 逻辑 L（Lambek 1958）是一种非可交换的资源逻辑。L 是 Lambek 演算的基本逻辑，也是范畴语法的类型逻辑路径的基础（见例如 van Benthem 1991, Moortgat 1997）。图 1 的示意图展示了线性逻辑在与它相关的子结构逻辑空间中的位置。#footnote[注意，直觉主义逻辑与经典逻辑之间的关系通过加入排中律来刻画。然而，这条定律严格来说不是一条结构规则，因此在图 1 中使用虚线而非实线。]

#figblock(1, [由结构规则关联的逻辑层级（Asudeh 2012: 103；经许可使用）], [
  #align(center)[
    #canvas(length: 1cm, {
      let nbox(x, y, body) = draw.content((x, y), box(stroke: 0.7pt + luma(30), inset: (x: 5pt, y: 3.2pt), text(size: 7.8pt, body)))
      let edge(a, b, label, lx, ly) = {
        draw.line(a, b, stroke: 0.6pt + luma(30))
        draw.content((lx, ly), text(size: 7.4pt, label))
      }
      nbox(6.0, 4.6, [Lambek 逻辑 L])
      nbox(6.0, 3.4, [线性逻辑])
      nbox(3.4, 2.1, [相关逻辑])
      nbox(8.6, 2.1, [仿射/BCK 逻辑])
      nbox(6.0, 0.9, [直觉主义逻辑])
      nbox(6.0, -0.35, [经典逻辑])
      edge((6.0, 4.3), (6.0, 3.75), [交换律], 7.1, 4.0)
      draw.line((5.75, 3.05), (3.65, 2.4), stroke: 0.6pt + luma(30))
      draw.content((3.8, 2.75), text(size: 7.4pt)[收缩])
      draw.line((6.25, 3.05), (8.35, 2.4), stroke: 0.6pt + luma(30))
      draw.content((8.0, 2.75), text(size: 7.4pt)[弱化])
      draw.line((3.65, 1.8), (5.75, 1.15), stroke: 0.6pt + luma(30))
      draw.content((3.9, 1.45), text(size: 7.4pt)[弱化])
      draw.line((8.35, 1.8), (6.25, 1.15), stroke: 0.6pt + luma(30))
      draw.content((7.6, 1.45), text(size: 7.4pt)[收缩])
      draw.line((6.0, 0.6), (6.0, -0.05), stroke: (paint: luma(30), thickness: 0.6pt, dash: "dashed"))
      draw.content((7.35, 0.25), text(size: 7.4pt)[排中律])
      draw.line((0.45, 4.9), (0.45, -0.7), stroke: 0.7pt + luma(20), mark: (end: ">", scale: 0.6))
      draw.content((0.15, 2.1), rotate(-90deg, text(size: 7.6pt)[更多结构规则]))
      draw.line((11.6, 4.9), (11.6, -0.7), stroke: 0.7pt + luma(20), mark: (end: ">", scale: 0.6))
      draw.content((11.95, 2.1), rotate(90deg, text(size: 7.6pt)[逻辑强度更强]))
    })
  ]
])

现在考虑某个待解释的二元结构的一般情形。如果一个分支表示函数，另一个分支表示论元，那么函数就作用于该论元，无论函数在左边还是右边：

#ex(7)[
  #align(center)[
    #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.6em, align: horizon,
      $mat(delim: "{", u; v) mat(delim: "{", "函数"; "论元")$,
      $tilde.equiv$,
      $mat(delim: "{", u; v) mat(delim: "{", "论元"; "函数")$
    )
  ]
]

例如，在英语的基本语序中，作为及物动词指称的函数在右边取得其论元，而由此得到的作为 VP 指称的函数则在左边取得其论元。

决定组合的并不是函数和论元的顺序，而是它们的语义类型（Klein & Sag 1985）。在广为熟悉的 Heim & Kratzer (1998: 44, 95) 系统中，函数应用规则鲜明地例示了这一点。组合范畴语法中正斜杠规则和反斜杠规则的等价解释也例示了这一点（见例如 Steedman 1987: 406 或 Steedman & Baldridge 2011: 186）。

但语义学如何做到资源敏感呢？下面引自 Klein & Sag (1985: 172) 的一段话说明了这一点：

#block(width: 100%, above: 0.4em, below: 0.5em, inset: (left: 1.2em, right: 0.8em))[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.74em)
  #text(size: 9.4pt, fill: luma(45))[
    Montague 语义学中的翻译规则具有这样的性质：复杂表达式每个成分的翻译在整个表达式的翻译中恰好出现一次。……也就是说，我们不希望集合 S［一个短语的语义解释集合］包含所有可以由 S 的元素构造出来的 IL［内涵逻辑］有意义表达式，而只包含那些恰好使用每个元素一次的表达式。
  ]
]

换言之，Montague (1973) 的翻译规则是资源敏感的。然而，就他的翻译过程而言，这仅仅是巧合。Klein & Sag (1985: 174) 在推广 Montague 系统时，需要定义一种有界闭包（bounded closure）运算。这一运算确保语义组合中每个元素的意义确实被“恰好使用一次”。

如果我们为语义组合采用一种资源逻辑，就可以以更一般的方式获得这一结果。这依赖于收缩和弱化这两条结构规则的缺失。收缩的缺失意味着一个前提出现的次数是重要的，因此线性逻辑前提的集合是一个多重集（multiset，有时称为袋）。弱化的缺失意味着在构造有效证明时这个袋必须被清空。换句话说，从收缩和弱化的缺失可以直接推出“每个元素”都必须被“恰好使用一次”。Klein & Sag (1985) 的有界闭包实际上就是在尝试捕捉线性逻辑或 L 的逻辑资源敏感性（Asudeh 2012: 110–111）。

逻辑资源敏感性反过来又构成语言资源敏感性的基础（Asudeh 2012: 第 4 章）。这是通过在 Glue 逻辑证明上放置一个由语言学动机驱动的目标条件来实现的；例如，我们可以要求一个句子的证明终止于一个类型为 t 的单一意义构造子（Dalrymple, Gupta, et al. 1999）。Asudeh (2012: 110–123) 论证说，资源敏感组合不仅直接捕捉了有界闭包，可以说还捕捉了各种框架中一组多样化的原则。这些原则包括完整性与连贯性（Kaplan & Bresnan 1982）、题元准则（Chomsky 1981）、投射原则（Chomsky 1981, 1982, 1986）、无空量词化（No Vacuous Quantification；Chomsky 1982, 1995, Kratzer 1995, Kennedy 1997, Heim & Kratzer 1998, Fox 2000）、完全解释原则（Chomsky 1986, 1995）以及包含性条件（Inclusiveness Condition；Chomsky 1995）。

此外，如 Asudeh (2012: 98–99) 所概述的，从逻辑视角看，音系学和句法同样可以被视为资源敏感的，即缺少弱化和收缩。这允许我们得到关于自然语言作为计算的更深层概括（Steedman 2007），即自然语言是资源敏感的。这一主张在资源敏感性假设（Resource Sensitivity Hypothesis；Asudeh 2012: 95）中得以表述。音系学和句法与语义学形成对比的地方不在弱化和收缩，而在交换律。音系学严格地非可交换，而句法在自由语序的某些情形中显示出可交换性。这留下两种选择。句法的部分可交换性可以通过把结构的句法与组合的句法分离开来、把句法模块自主地处理来捕捉，正如 Glue 语义学所做的那样。另一种选择是不分离结构句法和组合句法，而是在句法—语义接口引入一种机制，在原本非可交换的系统中放宽交换律。这种机制的一个例子是 Baldridge (2002) 的范畴模态。

#sec[不含 LFG 的 Glue：灵活的组合]

Glue 中的语言意义编码在意义构造子（meaning constructor）中。意义构造子是来自两种逻辑的项的对子。这些项可以表示为 ℳ 和 𝐺（其中 ℳ 是意义语言的助记符，𝐺 是 Glue 逻辑的助记符）。它们可以按照任何书写对子的常规方式写成，例如 ⟨ℳ, 𝐺⟩，但过去二十多年中大多数 Glue 工作都使用一个未加解释的冒号作为配对符号来书写这个对子，如 (8)：

#ex(8)[
  $M : G$
]

意义语言可以是任何支持 λ 演算的东西，例如语言语义学中常使用的简单类型 λ 演算。不过，也可以使用更专门的 λ 语言，如 van Genabith & Crouch (1999)、Bary & Haug (2011) 和 Lowe (2015)，它们都使用 Muskens (1996) 的组合话语表示理论（CDRT）；或者 Dalrymple et al. (2019: 第 14 章)，它使用 Haug (2014) 的部分化版本——部分组合话语表示理论（PCDRT）。Glue 逻辑是线性逻辑的一个片段（Girard 1987）。Glue 逻辑根据一个句法分析来指定语义组合，该句法分析把 𝐺 中的一般项例示到具体的句法结构。因此，意义构造子充当组合语义的线性逻辑证明中的前提。

线性逻辑的蕴涵连接词 ⊸#footnote[这是多重映射符号（multimap），但在 Glue 的讨论中它通常被称为“棒棒糖”（lollipop）。] 是函数应用这一基本组合规则的基础。函数应用对应于自然演绎风格中的线性蕴涵消去：

#ex(9)[
  #align(center)[
    #grid(columns: (auto, auto), column-gutter: 0.8em, align: horizon,
      grid(columns: (auto,), row-gutter: 0.28em,
        [*函数应用：*], [蕴涵消去], [肯定前件式]
      ),
      $ frac(beta : A ⊸ B quad alpha : A, beta(alpha) : B) quad ⊸_E $
    )
  ]
]

蕴涵消去规则就是标准的肯定前件式。该规则读作：给定 𝛽: 𝐴 ⊸ 𝐵，并给定 𝛼: 𝐴，可以有效地推出 𝛽(𝛼): 𝐵。

柯里—霍华德同构（Curry-Howard Isomorphism, CHI；Curry & Feys 1958, Howard 1980）决定了冒号左侧的项（来自 ℳ 的项）与冒号右侧的项（来自 𝐺 的项）之间的对应关系。CHI 把逻辑公式与计算类型对应起来。在这里，线性逻辑公式与 λ 演算中的类型相对应。#footnote[Glue 的一些早期论文（Dalrymple et al. 1993, Dalrymple, Lamping, Pereira, et al. 1995, 1997, Crouch & van Genabith 1999, van Genabith & Crouch 1999, Fry 1999a, Kehler et al. 1999）使用了一种更临时的方法来关联意义项与 Glue 逻辑，但 Dalrymple, Gupta, et al. (1997, 1999) 为 Glue 引入了柯里—霍华德路径，这现在已成为标准。Kokkonidis (2008) 引入了一种称为一阶 Glue 的替代方案，它在后续的 Glue 文献中也颇有影响（例如 Bary & Haug 2011, Lowe 2014, Gotham 2018, Gotham & Haug 2018, Findlay 2019；另见 Andrews 2010 的一个相关提议）。] (9) 中的项 𝐴、𝐵 是可能复杂的公式的图式；𝛼、𝛽 同样可以是复杂的项。

线性蕴涵引入的规则对应于函数抽象。

#ex(10)[
  #align(center)[
    #grid(columns: (auto, auto), column-gutter: 0.8em, align: horizon,
      grid(columns: (auto,), row-gutter: 0.28em,
        [*函数抽象：*], [蕴涵引入], [假设推理]
      ),
      $ frac(mat(delim: "[", alpha : A)^1 space dots.v space beta : B, lambda alpha. beta : A ⊸ B) quad ⊸_("I",1) $
    )
  ]
]

在这一图式中，一个假设用数字索引唯一地标记。它是一个假设这一事实——即它不是由意义构造子编码的前提——用方括号表示。如果通过某系列证明步骤（由纵向省略号表示），在给定该假设的情况下可以推导出某个结论，那么我们就知道该假设蕴涵该结论：该假设被解除（作为以该结论为后件的蕴涵的前件），其标记被撤销。在意义语言中，这对应于对假设在意义语言一侧引入的变量进行抽象。

让我们看一个简单的语言学例子：

#ex(11)[
  Blake called Alex.
]

让我们假定动词 called 具有如下意义构造子，暂且忽略时态：#footnote[注意，λ 项 𝜆𝑦.𝜆𝑥.call(𝑦)(𝑥) 在 λ 演算中通过 𝜂-等价等同于函数 call。然而，为了下文的阐述，以非 𝜂-归约形式呈现它是有用的。]

#ex(12)[
  $ lambda y. lambda x. "call"(y)(x) : a ⊸ b ⊸ c $
]

在 Glue 一侧，𝑐 是 called 的助记符，𝑎 是 Alex 的助记符，𝑏 是 Blake 的助记符。这个意义构造子实际上会以某种一般形式被指定，但相对于特定的句法结构被例示。现在，让我们暂且假定某个例示已经给了我们 (12) 中的意义构造子。在下面第 5 节中，我们将看到给定 LFG 通常的 f-描写语言，如何以一般项来指定意义构造子。

假设 Alex 和 Blake 的词汇条目贡献的意义构造子分别例示为 $"alex" : a$ 和 $"blake" : b$，那么给定 (12)，我们可以构造如下证明；注意 ⇒𝛽 表示 λ 项的 𝛽-归约。

#ex(13)[
  #pblock((
    pr0[$"blake" : b$],
    pr0[$lambda y. lambda x. "call"(y)(x) : a ⊸ b ⊸ c$],
    pr0[$"alex" : a$],
    pr($lambda x. "call"("alex")(x) : b ⊸ c$, $⊸E, ⇒β$),    pr($"call"("alex")("blake") : c$, $⊸E, ⇒β$),  ))
]

结论中的意义项在常用的关系记法中（Montague 1973）等价于 call(blake, alex)。

注意，证明是可以以各种方式写下来的抽象数学对象。这与我们选择用什么约定或记法来书写它们完全不同。例如，即使保持我们的自然演绎记法不变，(13) 所示的也只是书写那个唯一的抽象正规形证明（Prawitz 1965）的四种方式之一。把证明写下来会强加一种顺序，#footnote[Alex 的意义构造子/前提必须写在函数（动词）意义构造子/前提的右边或左边，Blake 的意义构造子/前提同样如此。] 但既然 Glue 逻辑是可交换的（详见第 2 节），该证明的四种书写表示都是等价的。

给定 Glue 逻辑的可交换性，函数的论元可以被自由地重新排序（重新柯里化），如下面的 (14) 所示，但仍然产生适当的意义：

#ex(14)[
  $ lambda x. lambda y. "call"(y)(x) : b ⊸ a ⊸ l $
]

下面的 (15) 是这种论元重排如何在证明中运作的示意性演示；该例抽象掉了特定的 call 函数。这个例子还展示了蕴涵引入规则的实际作用。

#ex(15)[
  #pblock((
    pr0[$lambda y. lambda x. f(y)(x) : a ⊸ b ⊸ c$],
    pr0[$[v : a]^1$],
    pr($lambda x. f(v)(x) : b ⊸ c$, $⊸E$),    pr0[$[u : b]^2$],
    pr($f(v)(u) : c$, $⊸E$),    pr($lambda v. f(v)(u) : a ⊸ c$, $⊸I,1$),    pr($lambda u. lambda v. f(v)(u) : b ⊸ a ⊸ c$, $⊸I,2$),    pr($lambda x. lambda y. f(y)(x) : b ⊸ a ⊸ c$, $⇒α, ⇒α$),  ))
]

结果是一个重新排序的原始项形式，但意义没有任何改变，因为 CHI 确保意义项中函数的论元也被相应地重新排序。其中对变量重新命名的 𝛼-等价并不是严格必需的，但为了完全透明而加上了。一般来说，给定 𝑛 个论元，按顺序为 𝑎₁ … 𝑎ₙ，可以通过对论元作一系列假设并按作出假设的顺序解除它们，来获得逆序 𝑎ₙ … 𝑎₁。更一般地，通过混合假设引入和解除的顺序，论元可以被重新排列成任意顺序。

#sec[句法—语义接口：句法的自主性]

Glue 建立在关于句法—语义接口的两个一般假设之上：

#glist(
  [语义组合的逻辑句法（logical syntax；Fenstad et al. 1987）不同于结构句法（structural syntax）。线性逻辑证明的句法捕捉 Glue 中的逻辑句法。某种独立的句法框架（如 LFG）捕捉范畴决定分布、成分性、特征以及局部和非局部依存的结构句法（即标准意义上的句法）。],
  [逻辑句法和结构句法通过 Glue 意义构造子的例示而系统地关联起来。]
)

这些假设将 Glue 与语义组合的解释性理论和并行理论都区分开来。解释性理论的一个著名例子是逻辑形式语义学（例如 Heim & Kratzer 1998）。Halvorsen (1983) 为 LFG 提出的通过分析来描写语义学是解释性理论的另一个例子。并行理论的两个著名例子是组合范畴语法（例如 Steedman & Baldridge 2011）和类型逻辑范畴语法（例如 Carpenter 1997）。#footnote[并行理论常常在“逐条规则组合”（rule-by-rule composition；Bach 1976）的标题下讨论，但“逐条规则”这一术语已不再准确。该术语源于 Montague (1973) 成对的句法/语义规则，这现已废弃。这类理论有时也被称为“直接组合性”（direct compositionality；Barker & Jacobson 2007, Jacobson 2014），但这引起了许多问题（Asudeh 2006），因此我不太喜欢这个术语。]

就 LF 语义学而言，Glue 关于存在一个独立的结构句法层级的假设是相似的。然而，在其标准的共描写形态中，Glue 与 LF 语义学不同，因为 Glue 并不假定整个句法结构都是语义解释的输入。就范畴语法而言，我们也既看到相似也看到分歧。我们看到相似之处在于，Glue 假定函数应用（基本组合操作）与以蕴涵方式定义复杂范畴的项相配对。#footnote[范畴语法的斜杠是有方向的蕴涵。例如，X/Y 表示只要有某个范畴 Y 在右边，就可以推出范畴 X；换言之，X/Y 的意思是只要 Y 在 X 右边，Y → X 就产生 X。] 然而，Glue 也与范畴语法不同，因为 Glue 并不假定蕴涵范畴负责语序（因此它们没有方向性），而是假定存在一个独立的句法表征。总之，Glue 是第三种组合语义理论。从宏观视角看，Glue 综合了 LF 语义学和范畴语法的某些方面，却又与这两种理论都有所不同。

本节开头的假设 1 和 2 导出了一个强的句法自主性概念。范畴语法作出了一个非常强的假设：句法和语义是同构的。这一假设意味着任何语义区别都必须是某种句法区别的反映。LF 语义学同样假定，任何解释/语义区别都必须归因于底层的句法区别。在像 LF 语义学这样的解释性语义理论中，语义的需求决定了句法中有什么，即使所涉及的东西在句法上值得怀疑。Heim & Kratzer (1998: 186) 中的谓词抽象/数值节点就是一个例子，因为它们要求向句法树添加 λ 算子。从语义理论的角度看这令人惊讶，因为这意味着对象语言（即被分析的自然语言）实际上必须包含这些逻辑算子，而对此没有令人信服的证据（例如某种语言的词汇化）。

量词辖域歧义或许最直接地展示了 Glue 一方面与 LF 语义学和范畴语法另一方面之间的区别。考虑下面这个标准例子：

#ex(16)[
  Everybody loves somebody.
]

Glue 逻辑为这个句子计算两种解读，但没有强加一种句法歧义，而那种歧义在结构上似乎缺乏动机；详见第 6.1 节。这与 LF 语义学和范畴语法都不同；这两种理论都要求两种解读在句法上得到区分。在下一节中，我将 Glue 与作为句法框架的 LFG 配对，以使这些一般论点更为具体。尽管鉴于本章的场合以及大多数 Glue 工作都假定 LFG 句法，LFG 是自然的选择，但关于已与 Glue 配对的其他句法框架列表，见上文第 1 节。

#sec[与 LFG 结合的 Glue：句法/语义非同构]

考虑图 2 中的例子，它展示了芬兰语和英语中句子 I drank water（我喝了水）的 c-结构和 f-结构。#footnote[我采用 LFG 的扩展中心词理论，该理论允许芬兰语动词生成在 I 中（Bresnan et al. 2016: 第 6–7 章）。] 不同的 c-结构捕捉了两种语言在句法实现上的变异。特别是，它们捕捉了芬兰语允许空主语而英语不允许这一事实。f-结构表明，这些不同的 c-结构编码了相同的句法特征和依存关系。图 3 展示了同样的结构，但其中的箭头已被求解。求解等式的一种方式是用 f-结构变量标记所有带下箭头的 c-结构节点。元变量 ↑ 和 ↓ 的例示是任意的（除非偶然同一），并解决这些等式（Bresnan et al. 2016: 54–58）。

在芬兰语和英语的 c-结构中，到宾语（object）的映射都是由 V′ 的 NP 女儿上的标注 (↑ OBJ) = ↓ 在结构上贡献的。在英语 c-结构中，到主语（subject）的映射也是由 SpecIP 中 DP 上的标注 (↑ SUBJ) = ↓ 在结构上贡献的。相比之下，主语信息在芬兰语 c-结构中是由形态贡献的。这一区别反映在表 1 的词汇条目中。注意，这些词汇条目中的 f-描写不仅描写它们对 f-结构的词汇贡献，还具有适当的 Glue 意义构造子，这些构造子定义了到语义结构（s-结构）的映射，并把中心词及其依存成分的组合编码为线性蕴涵。#footnote[vettä/water 的项中的星号是 Link (1983) 的累积算子。它表明 water 是一个物质名词项，不过这对我们当前的目的并不重要。] 我在语义中暂且搁置了时态，但会在下面第 6.3 节回到它。Glue 意义构造子中箭头上的标注 𝜎 表示这些是相关 f-结构的 s-结构对应物。𝜎 对应函数从 f-结构映射到 s-结构。

表 1 中的上箭头被例示为相关前终结节点的 f-结构：g（芬兰语 join）、w（芬兰语 vettä）、p（英语 I）、i（英语 drank）以及 w（英语 water）。#footnote[在缩略的（三角形）结构中，会有中间节点。但在词与其所引导的短语之间会有一连串 ↑=↓ 标注，因此这是一个无害的简化。] 然而，我们从图 3 知道 g = i = d。因此我们可以在所有相关情形中直接使用助记标签 d。我们还可以利用等式 (d SUBJ) = p。我们得到每种语言如下相同的已例示意义构造子集合：

#ex(17)[
  $ \{ "speaker" : p_sigma, quad "drink" : w_sigma ⊸ p_sigma ⊸ d_sigma, quad "*water" : w_sigma \} $
]

这为相应的芬兰语句子和英语句子产生单一的正规形证明（即最小证明；Prawitz 1965），可以用自然演绎格式呈现如下（回想一下，由于 Glue 逻辑可交换，证明行中前提的顺序无关紧要）：

#ex(18)[
  #pblock((
    pr0[$"speaker" : p_sigma$],
    pr0[$"drink" : w_sigma ⊸ p_sigma ⊸ d_sigma$],
    pr0[$"*water" : w_sigma$],
    pr($"drink"("*water") : p_sigma ⊸ d_sigma$, $⊸E$),    pr($"drink"("*water")("speaker") : d_sigma$, $⊸E$),  ))
]

#figblock(2, [芬兰语和英语中 I drank water 的 c-结构与 f-结构（改编自 Asudeh & Toivonen 2015: 27；经许可使用）], [
  #align(center)[
    #canvas(length: 1cm, {
      let node(x, y, body, size: 8pt) = draw.content((x, y), text(size: size, body))
      let lab(x, y, body, size: 6.8pt) = draw.content((x, y), text(size: size, fill: luma(40), body))
      let br(x1, y1, x2, y2) = draw.line((x1, y1), (x2, y2), stroke: 0.55pt + luma(40))
      let phat(x, y) = draw.content((x, y), $phi$)
      // 芬兰语 c-结构
      lab(2.5, 6.45, [芬兰语：I drank water], size: 7.8pt)
      node(2.5, 5.95, [IP]); phat(3.3, 5.7)
      node(2.5, 5.05, [I′])
      node(1.3, 4.15, [I]); node(3.85, 4.15, [VP])
      node(1.3, 3.7, [join], size: 7pt); node(3.85, 3.65, [V′])
      node(3.85, 2.85, [NP]); node(3.85, 2.4, [vettä], size: 7pt)
      br(2.5, 5.75, 2.5, 5.25); br(2.5, 4.85, 1.3, 4.35); br(2.5, 4.85, 3.85, 4.35)
      br(3.85, 3.95, 3.85, 3.85); br(3.85, 3.45, 3.85, 3.05)
      br(3.85, 2.65, 3.85, 2.55)
      lab(1.3, 4.62, [↑=↓]); lab(3.35, 4.62, [↑=↓]); lab(4.35, 3.85, [↑=↓])
      lab(4.85, 2.85, [(↑ OBJ)=↓], size: 6.2pt)
      // 英语 c-结构
      lab(8.7, 6.45, [英语：I drank water], size: 7.8pt)
      node(8.7, 5.95, [IP]); phat(9.5, 5.7)
      node(6.9, 5.05, [DP]); node(10.0, 5.05, [I′])
      node(6.9, 4.6, [I], size: 7pt); node(9.3, 4.15, [I]); node(10.9, 4.15, [VP])
      node(10.9, 3.65, [V′]); node(10.1, 2.85, [V]); node(11.7, 2.85, [NP])
      node(10.1, 2.4, [drank], size: 7pt); node(11.7, 2.4, [water], size: 7pt)
      br(8.7, 5.75, 6.9, 5.25); br(8.7, 5.75, 10.0, 5.25)
      br(10.0, 4.85, 9.3, 4.35); br(10.0, 4.85, 10.9, 4.35)
      br(10.9, 3.95, 10.9, 3.85); br(10.9, 3.45, 10.1, 3.05); br(10.9, 3.45, 11.7, 3.05)
      br(10.1, 2.65, 10.1, 2.55); br(11.7, 2.65, 11.7, 2.55)
      lab(5.45, 5.5, [(↑ SUBJ)=↓], size: 6.2pt); lab(8.45, 4.62, [↑=↓]); lab(11.15, 4.62, [↑=↓])
      lab(11.15, 3.85, [↑=↓]); lab(9.35, 3.15, [↑=↓]); lab(11.55, 3.15, [(↑ OBJ)=↓], size: 6.0pt)
      // f-结构
      lab(14.1, 5.75, [f-结构], size: 7.8pt)
      draw.content((14.1, 3.7), scale(80%, fs(
        ("pred", "‘drink〈(↑ SUBJ)(↑ OBJ)〉’"),
        ("tense", "past"),
        ("subj", fs(("pred", "‘pro’"), ("pers", "1"), ("num", "sg"))),
        ("obj", fs(("pred", "‘water’"), ("pers", "3"), ("num", "sg")))
      )))
      // 到 f-结构的箭头
      draw.line((2.75, 5.95), (12.6, 4.3), stroke: (paint: luma(50), thickness: 0.5pt), mark: (end: ">", scale: 0.5))
      draw.line((8.95, 5.95), (12.6, 4.3), stroke: (paint: luma(50), thickness: 0.5pt), mark: (end: ">", scale: 0.5))
      draw.line((1.4, 4.15), (12.5, 3.3), stroke: (paint: luma(50), thickness: 0.45pt), mark: (end: ">", scale: 0.45))
      draw.line((6.9, 4.6), (12.5, 3.3), stroke: (paint: luma(50), thickness: 0.45pt), mark: (end: ">", scale: 0.45))
      draw.line((3.85, 2.4), (12.6, 2.85), stroke: (paint: luma(50), thickness: 0.45pt), mark: (end: ">", scale: 0.45))
    })
  ]
  #v(-0.2em)
  #text(size: 7.4pt, fill: luma(60))[图中 φ 表示从 c-结构到 f-结构的对应映射。]
])

#figblock(3, [芬兰语和英语结构，其中 ↑ 和 ↓ 元变量已求解（Asudeh 2022: 330；经许可使用）], [
  #align(center)[
    #canvas(length: 1cm, {
      let node(x, y, body, size: 8pt) = draw.content((x, y), text(size: size, body))
      let lab(x, y, body, size: 6.8pt) = draw.content((x, y), text(size: size, fill: luma(40), body))
      let br(x1, y1, x2, y2) = draw.line((x1, y1), (x2, y2), stroke: 0.55pt + luma(40))
      // 芬兰语
      lab(2.5, 5.55, [芬兰语], size: 7.8pt)
      node(2.5, 5.1, $ "IP"_d $)
      node(2.5, 4.25, $ "I′"_f $)
      node(1.15, 3.35, $ "I"_g $); node(3.85, 3.35, $ "VP"_h $)
      node(1.15, 2.9, [join], size: 7pt); node(3.85, 2.55, $ "V′"_i $)
      node(3.85, 1.75, $ "NP"_w $)
      node(3.85, 1.3, [vettä], size: 7pt)
      br(2.5, 4.9, 2.5, 4.45); br(2.5, 4.05, 1.15, 3.55); br(2.5, 4.05, 3.85, 3.55)
      br(3.85, 3.15, 3.85, 2.75); br(3.85, 2.35, 3.85, 1.95)
      lab(1.5, 4.62, [d = f], size: 6.4pt); lab(3.55, 4.62, [f = h], size: 6.4pt)
      lab(0.35, 4.0, [f = g], size: 6.3pt); lab(4.4, 3.0, [h = i], size: 6.3pt)
      lab(5.0, 1.65, [(i OBJ)=w], size: 6.0pt)
      // 英语
      lab(9.4, 5.55, [英语], size: 7.8pt)
      node(9.4, 5.1, $ "IP"_d $)
      node(6.8, 4.25, $ "DP"_p $); node(10.8, 4.25, $ "I′"_f $)
      node(6.8, 3.8, [I], size: 7pt); node(10.25, 3.4, $ "VP"_g $)
      node(10.25, 2.6, $ "V′"_h $); node(9.35, 1.8, $ "V"_i $); node(11.45, 1.8, $ "NP"_w $)
      node(9.35, 1.35, [drank], size: 7pt); node(11.45, 1.35, [water], size: 7pt)
      br(9.4, 4.9, 6.8, 4.45); br(9.4, 4.9, 10.8, 4.45)
      br(10.8, 4.05, 10.25, 3.6); br(10.25, 3.2, 10.25, 2.8)
      br(10.25, 2.4, 9.35, 2.0); br(10.25, 2.4, 11.45, 2.0)
      br(9.35, 1.6, 9.35, 1.5); br(11.45, 1.6, 11.45, 1.5)
      lab(5.3, 4.65, [(d SUBJ)=p], size: 6.1pt); lab(9.85, 4.65, [d = f], size: 6.4pt)
      lab(11.15, 3.65, [f = g], size: 6.4pt); lab(11.15, 2.75, [g = h], size: 6.4pt)
      lab(8.15, 2.25, [h = i], size: 6.4pt); lab(12.55, 1.75, [(h OBJ)=w], size: 5.9pt)
    })
  ]
])

#tableblock(1, [芬兰语和英语中 I drank water 的词汇表], [
  #set text(size: 8.3pt)
  #table(
    columns: (auto, auto, 1fr, auto, auto, 1fr),
    column-gutter: 0.55em,
    row-gutter: 0.42em,
    align: (left + top, center + top, left + top, left + top, center + top, left + top),
    table.header(
      table.cell(colspan: 3, align: center)[*芬兰语*],
      table.cell(colspan: 3, align: center)[*英语*],
      th([词项]), th([范畴]), th([f-描写与 Glue 意义构造子]),
      th([词项]), th([范畴]), th([f-描写与 Glue 意义构造子]),
    ),
    [*join*], [I],
    [#grid(columns: (auto,), row-gutter: 0.2em,
      [(↑ PRED) = ‘drink’], [(↑ TENSE) = PAST],
      [(↑ SUBJ PRED) = ‘pro’], [(↑ SUBJ PERS) = 1], [(↑ SUBJ NUM) = SG],
      [$"speaker" : (↑ "SUBJ")_sigma$],
      [$"drink" : (↑ "OBJ")_sigma ⊸ (↑ "SUBJ")_sigma ⊸ ↑_sigma$]
    )],
    [*I*], [D],
    [#grid(columns: (auto,), row-gutter: 0.2em,
      [(↑ PRED) = ‘pro’], [(↑ PERS) = 1], [(↑ NUM) = SG],
      [$"speaker" : ↑_sigma$]
    )],
    [*vettä*], [N],
    [#grid(columns: (auto,), row-gutter: 0.2em,
      [(↑ PRED) = ‘water’], [(↑ PERS) = 3], [(↑ NUM) = SG],
      [$"*water" : ↑_sigma$]
    )],
    [*drank*], [V],
    [#grid(columns: (auto,), row-gutter: 0.2em,
      [(↑ PRED) = ‘drink’], [(↑ TENSE) = PAST],
      [$"drink" : (↑ "OBJ")_sigma ⊸ (↑ "SUBJ")_sigma ⊸ ↑_sigma$]
    )],
    [], [], [],
    [*water*], [N],
    [#grid(columns: (auto,), row-gutter: 0.2em,
      [(↑ PRED) = ‘water’], [(↑ PERS) = 3], [(↑ NUM) = SG],
      [$"*water" : ↑_sigma$]
    )],
  )
])

#tnote[注：芬兰语 *join* 意为“我喝了”，*vettä* 是“水”的部分格形式；英语 *drank* 是 *drink* 的过去式。表中 ((↑ SUBJ PERS) = 1) 等采用原书的属性路径简写，即 (↑ SUBJ PERS) 表示先取 SUBJ 再取 PERS。]

因此，我们可以在所有相关情形中直接使用助记标签 d。我们还可以利用等式 (d SUBJ) = p。

#sec[Glue 语义学的一些应用]

#subsec[量词辖域]

让我们回到上面 (16) 中的量词辖域例子，这里重述为 (19)。

#ex(19)[
  Everybody loves somebody.
]

Glue 的句法自主性和灵活组合特性允许把 (19) 视为句法上无歧义但语义上有歧义。

这里我不展示 c-结构，因为相关的句法表征就是这里所示的 (19) 的单一 f-结构，助记标签照常使用：

#ex(20)[
  #align(center)[
    #fs(
      ("pred", "‘love’"),
      ("tense", "pres"),
      ("subj", [#fs(("pred", "‘everybody’"), ("person", "3"), ("number", "sg")) #h(0.15em) $e$]),
      ("obj", [#fs(("pred", "‘somebody’"), ("person", "3"), ("number", "sg")) #h(0.15em) $s$])
    ) #h(0.2em) $l$
  ]
]

词汇条目中的 Glue 意义构造子如 (21) 所示。时态再次被搁置一旁，而且为了阐述目的，以非 𝜂-归约形式展示 loves 的意义项再次是最透明的（关于 𝜂-归约见脚注 11）。

#ex(21)[
  #grid(columns: (auto, auto), column-gutter: 1.2em, row-gutter: 0.55em, align: (left + top, left + top),
    [*everybody*], [D #h(0.8em) $lambda Q. "every"("person", Q) : forall S. (↑_sigma ⊸ S) ⊸ S$],
    [*somebody*], [D #h(0.8em) $lambda Q. "some"("person", Q) : forall S. (↑_sigma ⊸ S) ⊸ S$],
    [*loves*], [V #h(0.8em) $lambda y. lambda x. "love"(y)(x) : (↑ "obj")_sigma ⊸ (↑ "subj")_sigma ⊸ ↑_sigma$],
  )
]

当我们将 (21) 中的意义构造子相对于 (20) 中的 f-结构例示时，得到：

#ex(22)[
  $ Gamma = { lambda y. lambda x. "love"(y)(x) : s ⊸ e ⊸ l, \
    lambda Q. "every"("person", Q) : forall S. (e ⊸ S) ⊸ S, \
    lambda Q. "some"("person", Q) : forall S. (s ⊸ S) ⊸ S } $
]

函数 every 和 some 是广义量词理论中的标准量词限定词（Montague 1973, Barwise & Cooper 1981, Keenan & Faltz 1985），其类型为 ⟨⟨e,t⟩,⟨⟨e,t⟩,t⟩⟩。函数 every 定义为 𝜆𝑃.𝜆𝑄.𝑃 ⊆ 𝑄。函数 some 定义为 𝜆𝑃.𝜆𝑄.𝑃 ∩ 𝑄 ≠ ∅。在这些公式中，𝑃 是作为限定词限制的实体集合，𝑄 是作为其辖域的实体集合。因此，量词 𝜆𝑄.every(person, 𝑄) 当人的集合是其辖域集合的子集时返回真。类似地，量词 𝜆𝑄.some(person, 𝑄) 当人的集合与其辖域集合的交集非空时返回真。

关于量词的 Glue 项中的全称量化符号 ∀，有必要作一点评论。这个全称量词的范围是 Glue 逻辑中的变量。它允许量词对量词的语义对应物的任何 Glue 逻辑依存关系取得辖域。Asudeh (2005b: 393–394) 讨论了线性逻辑中 ∀ 的解释。关键洞见是：给定线性逻辑的资源敏感性，全称量词的意思是“任何一个”，而不是“所有”。线性全称量词的功能是定义辖域点，其解释与意义语言中的量化力无关。注意 every 和 some 都与这些线性全称辖域项相关联，尽管 some 具有存在力量。

(22) 中的意义构造子恰好产生两个正规形/最小证明。它们可以如图 4 和图 5 所示来表示。#footnote[全称线性例示步骤是平凡的，正如经典/直觉逻辑中那样，因此我没有显式展示它。规则见 Asudeh (2012: 396)。] 在其他理论中，量词辖域歧义需要某种句法操作，如逻辑形式语义学中的量词提升（QR；May 1977, 1985, Heim & Kratzer 1998），或者需要某种类型转换操作及相应的范畴调整，如组合范畴语法或类型逻辑范畴语法语义学中那样（Partee & Rooth 1983, Hendriks 1993）。因此，解释性理论和并行理论都强加一种句法歧义来处理量词辖域歧义。#footnote[Jacobson (2014: 第 14 章) 提供了 LF 路径与 CG 路径的教科书式比较。] 这与 Glue 语义学形成对比。Glue 假定一个独立的句法层级（句法自主性），这允许组合是灵活的（灵活组合），从而允许该理论推导出两种不同的辖域解读，而无需设定句法歧义或类型转换。

#figblock(4, [Everybody loves somebody 的表层辖域解读], [
  #scale(38%, reflow: true)[#pblock((
    pr0[$lambda Q. "every"("person", Q) : forall S. (e ⊸ S) ⊸ S$],
    pr0[$lambda Q. "some"("person", Q) : forall S. (s ⊸ S) ⊸ S$],
    pr0[$lambda y. lambda x. "love"(y)(x) : s ⊸ e ⊸ l$],
    pr0[$[v : s]^1$],
    pr($lambda x. "love"(v)(x) : e ⊸ l$, $⊸E, ⇒β$),    pr0[$[u : e]^2$],
    pr($"love"(v)(u) : l$, $⊸E, ⇒β$),    pr($lambda y. "love"(y)(u) : s ⊸ l$, $⊸I,1, ⇒α$),    pr($"some"("person", lambda y. "love"(y)(u)) : l$, $⊸E, ∀E[l/S], ⇒β$),    pr($lambda x. "some"("person", lambda y. "love"(y)(x)) : e ⊸ l$, $⊸I,2, ⇒α$),    pr($"every"("person", lambda x. "some"("person", lambda y. "love"(y)(x))) : l$, $⊸E, ∀E[l/S], ⇒β$),  ))]
])

#figblock(5, [Everybody loves somebody 的逆辖域解读], [
  #scale(38%, reflow: true)[#pblock((
    pr0[$lambda Q. "some"("person", Q) : forall S. (s ⊸ S) ⊸ S$],
    pr0[$lambda Q. "every"("person", Q) : forall S. (e ⊸ S) ⊸ S$],
    pr0[$lambda y. lambda x. "love"(y)(x) : s ⊸ e ⊸ l$],
    pr0[$[v : s]^1$],
    pr($lambda x. "love"(v)(x) : e ⊸ l$, $⊸E, ⇒β$),    pr($"every"("person", lambda x. "love"(v)(x)) : l$, $⊸E, ∀E[l/S], ⇒β$),    pr($lambda y. "every"("person", lambda x. "love"(y)(x)) : s ⊸ l$, $⊸I,1, ⇒α$),    pr($"some"("person", lambda y. "every"("person", lambda x. "love"(y)(x))) : l$, $⊸E, ∀E[l/S], ⇒β$),  ))]
])

#subsec[修饰]

Glue 与范畴语法相似，都提供一种语义修饰分析，使得修饰语可以通过其形式外形轻易识别。例如，(23) 中的名词修饰范畴在 Glue 逻辑中有其对应物 (24)（暂且忽略意义语言）：

#ex(23)[
  $ "N/N" $
]

#ex(24)[
  $ A_(⟨e,t⟩) ⊸ A_(⟨e,t⟩) $
]

名词修饰语是一种功能范畴/类型，它以一个名词范畴/类型为输入，并返回相同的范畴/类型作为输出。修饰语义在意义语言一侧得到捕捉。

例如，定语形容词 Finnish 的 Glue 意义构造子会像 (25) 那样。

#ex(25)[
  $ lambda P lambda x. P(x) and "finnish"(x) : (a_e ⊸ b_t) ⊸ (a_e ⊸ b_t) $
]

继续这个例子，普通名词 city 会为 (25) 中的主蕴涵提供 ⟨e,t⟩ 输入，使得 Finnish city 对应于如下（组合后的）结果：

#ex(26)[
  $ lambda x. "city"(x) and "finnish"(x) : (a_e ⊸ b_t) $
]

更一般地，任何类型的修饰语都对应于具有如下形式的意义构造子：

#ex(27)[
  $ lambda f. "mod"(f) : X ⊸ X $
]

函数 mod 是修饰语任何语义效果的占位符。

句法—语义非同构这一特性允许一个词汇项贡献多个意义构造子，这使得对所谓递归修饰（recursive modification；Kasper 1997）的自然而优雅的分析成为可能。在如下名词中，我们希望得到的结果是：所谈论的城市显然是芬兰的：

#ex(28)[
  apparently Finnish city
]

换句话说，我们想要以某种方式保持 apparently 作为修饰语的一致语义，同时仍然允许它在名词内部履行这种修饰作用。尽管修饰语（它期望一个能构成命题的类型作为输入）与形容词 Finnish（它不具有这种类型）之间存在类型冲突。形容词反而具有修饰语的类型，即一个作用于 apparently 的解释所期望的类型的函数。

Glue 中的解决办法是把谓语形容词和定语形容词与形容词的属性指称关联起来，如 (29) 第一行所示，并进一步向定语形容词的词汇条目添加一个一般的名词修饰意义构造子，如 (29) 第二行所示。

#ex(29)[
  #grid(columns: (auto, auto), column-gutter: 1.0em, align: (left + top, left + top),
    [*Finnish*],
    [#grid(columns: (auto,), row-gutter: 0.28em,
      [$lambda x. "finnish"(x) : v ⊸ f$],
      [$( lambda Q lambda P lambda x. Q(x) and P(x) : (v ⊸ f) ⊸ (a ⊸ b) ⊸ (a ⊸ b) )$]
    )]
  )
]

读者可以验证，这两个意义构造子的组合产生上面 (25) 中的意义构造子（略去类型）。第二个意义构造子被视为可选的，以确保形容词的谓语用法按预期工作。资源敏感组合确保形容词的谓语出现不能使用第二个意义构造子，而定语出现则必须使用它。

修订后的分析允许由像 apparently 这样的修饰语进行递归修饰，假定我们有一个与 apparently 相关联的如下意义构造子，并适当地例示到一个 f-结构，其中 apparently 位于 Finnish 的 adj 集合中：

#ex(30)[
  #grid(columns: (auto, auto), column-gutter: 1.0em, align: (left + top, left + top),
    [*apparently*],
    [$lambda P lambda x. "apparently"(P(x)) : (v ⊸ f) ⊸ (v ⊸ f)$]
  )
]

这个 apparently 的意义构造子与 (29) 中第一个意义构造子的组合于是产生：

#ex(31)[
  $ lambda x. "apparently"("finnish"(x)) : v ⊸ f $
]

这对于谓语出现已经足够，如 Marimekko is apparently Finnish。

对于定语出现，(31) 然后与 (29) 中第二个意义构造子组合，产生所期望的结果：

#ex(32)[
  $ lambda P lambda x. "apparently"("finnish"(x)) and P(x) : (a ⊸ b) ⊸ (a ⊸ b) $
]

这随后会与 city 的解释组合，从而为例如 The apparently Finnish city is nice 产生正确的解释。

这里我暂且略去为完全捕捉如下例子中的递归修饰所必需的自然扩展：

#ex(33)[
  apparently obviously Finnish
]

该扩展只涉及为副词修饰语 obviously（以及 apparently 等）设置两个独立的意义构造子，以使系统完全一般化，正如我们在 (29) 中为形容词 Finnish 所做的那样。

据我所知，这里提出的扩展修饰语义的第一个方案见于 Dalrymple (2001: 255–274)。LFG+Glue 修饰路径（包括递归修饰）的最新版本是 Dalrymple et al. (2019: 第 13 章) 的主题。

#subsec[时态]

第 6.2 节开头概述的修饰基本路径，支持把时态作为基本动词意义之上的修饰语作简单处理，只要我们给动词意义添加一个时态坐标（关于组合语义学中时态路径的综述，见 Grønn & von Stechow 2016）。

让我们假定动词的基本意义构造子现在看起来像这样：

#ex(34)[
  #grid(columns: (auto, auto), column-gutter: 1.0em, align: (left + top, left + top),
    [*sigh*],
    [$lambda x lambda t. "sigh"(t, x) : "subj" ⊸ "tense" ⊸ "verb"$]
  )
]

再假定（遵循 Haug 2008）𝑢 代表话语时间（即 Grønn & von Stechow 2016 记作 𝑠\* 的说话时间）。那么我们可以如下捕捉简单现在、过去和将来时态，并按 (34) 中的项适当地例示 Glue 逻辑：#footnote[这类意义假定时间由点构成，但把时间视为由区间构成很可能更好（Dowty 1979）。基于区间的语义对 Glue 语义学中的时态本身不构成问题，但这里我选择保持简单。]

#ex(35)[
  #grid(columns: (auto, auto), column-gutter: 1.0em, row-gutter: 0.42em, align: (left + top, left + top),
    [a. *过去时*], [$lambda P lambda t. P(t) and t ≺ u : ("tense" ⊸ "verb") ⊸ ("tense" ⊸ "verb")$],
    [b. *现在时*], [$lambda P lambda t. P(t) and t = u : ("tense" ⊸ "verb") ⊸ ("tense" ⊸ "verb")$],
    [c. *将来时*], [$lambda P lambda t. P(t) and u ≺ t : ("tense" ⊸ "verb") ⊸ ("tense" ⊸ "verb")$],
  )
]

这种处理显然过于简单，但它例示了时态作为修饰语。注意，为了最大程度的清晰，我把时态“单独”呈现；但在像 LFG 这样的词汇主义框架中，通常会假定带时态屈折的形式作为词插入句法，由形态词汇过程形成。那只是意味着，例如，屈折形式 sighed 会同时贡献 (34) 中的意义构造子和 (35a) 中的意义构造子。还要注意，我假定对时间变量作某种适当的存在闭包。

人们也可以用类似的修饰方式纳入语法体（相对于词汇体）。关于 Glue 语义学中时态和语法体的分析，见 Haug (2008)、Bary & Haug (2011) 和 Lowe (2014, 2015)。#footnote[其中一些工作假定某种版本的事件语义学（第 6.4 节概述）。然而，如我在这里例示的，基本时态处理并不需要事件语义学。]

#subsec[事件]

第一个纳入事件语义学（Davidson 1967, Parsons 1990, Champollion 2017）的 Glue 分析从未发表（Fry 1999b, 2005）。据我所知，第一批使用事件语义学的主要出版物是 Asudeh & Toivonen (2012) 和 Asudeh et al. (2013)。与上面概述的时态分析非常相似，Glue 的事件语义学涉及添加一个对事件变量的依存。此外，Glue 中的事件语义学工作一般都采用 Parsons (1990) 的新戴维森式路径，其中动词（以及其他以事件为论元的谓词）指称从事件到真值的函数，使得动词的论元实际上是事件变量的修饰语。例如，(36) 中的句子会得到像 (37) 那样的解释，而 (38) 中的句子会得到像 (39) 那样的解释。#footnote[也可以把动词处理为关于事件的广义量词（Champollion 2017, Coppock & Champollion 2020），但据我所知迄今还没有 Glue 工作采取这种路径，而且这对这里概述的简单情形不会造成差别。]

#ex(36)[
  #grid(columns: (auto, 1fr), column-gutter: 0.6em, row-gutter: 0.34em,
    [a.], [Sam hugged Max.],
    [b.], [Max was hugged by Sam.]
  )
]

#ex(37)[
  $ exists e. "hug"(e) and "agent"(e) = "sam" and "patient"(e) = "max" $
]

#ex(38)[
  Max was hugged.
]

#ex(39)[
  $ exists e exists x. "hug"(e) and "agent"(e) = x and "patient"(e) = "max" $
]

从 (37) 和 (39) 可以观察到，事件变量最终被存在闭包。这是事件语义学中的标准假设。

事件语义学是 Glue 语义学的一种自然意义语言，因为事件变量允许高度因子化的语义，使用 LFG 的模板语言（Dalrymple et al. 2004），该语言旨在允许对包括意义构造子在内的语法成分作出概括。这反过来最大化了灵活组合和句法/语义非同构所提供的分析杠杆作用。

例如，动词 hugged 的词汇条目（同样暂且搁置时态）可以通过编码对主语和宾语的依存（以及事件变量）来捕捉其底层语义二价性：#footnote[在 Glue 的事件语义学工作中，通常使用 𝑒、𝑒′、𝑒″ 等作为事件变量，但更一般的事件语义学中的常见约定是使用 𝑣、𝑣′、𝑣″ 等（例如 Champollion 2017, Coppock & Champollion 2020）。]

#ex(40)[
  #grid(columns: (auto, auto), column-gutter: 1.0em, align: (left + top, left + top),
    [*hugged*],
    [#grid(columns: (auto,), row-gutter: 0.22em,
      [$lambda y lambda x lambda e. "hug"(e) and "agent"(e) = x and "patient"(e) = y :$],
      [$"obj" ⊸ "subj" ⊸ "event" ⊸ "verb"$]
    )]
  )
]

我们可以利用英语被动分词中普遍的同形现象，假定 (40) 中的意义构造子既与过去时相关联，也与被动分词相关联。

然后我们可以把被动语态处理为贡献一个重新映射论元的修饰意义构造子，如 (41)。我同样把它与一个抽象构成成分相关联，以略去词汇化的细节（相关提议见 Findlay 2019: 185–186）。#footnote[注意，这里概述的处理在 Glue 项中使用 f-结构语法功能的助记符，如 subj。然而，这类实际的 Glue 工作使用相对于论元结构定义的 Glue 项，如下一节所概述的。更多细节见 Asudeh & Giorgolo (2012: 75–76) 和 Asudeh et al. (2014: 77 以下)。]

#ex(41)[
  #grid(columns: (auto, auto), column-gutter: 1.0em, align: (left + top, left + top),
    [*passive*],
    [#grid(columns: (auto,), row-gutter: 0.22em,
      [$lambda P lambda x lambda y. P(x)(y) : ("obj" ⊸ "subj" ⊸ "verb") ⊸$],
      [$"subj" ⊸ "obl" ⊸ "verb"$]
    )]
  )
]

注意，这个条目要求对动词语义构造子中的事件项进行蕴涵消去，然后在被动修饰语与动词语义构造子组合之后重新引入该项（以便对相应变量作最终的存在约束）。我们很快会向 passive 条目添加第二个意义构造子，但仅这一个就足以捕捉 (36a–b) 的真值条件等价（这并不是说它们在信息结构上等价）。

(41) 中的意义构造子与 (40) 中的意义构造子组合的结果是 passive hugged：

#ex(42)[
  #grid(columns: (auto, auto), column-gutter: 1.0em, align: (left + top, left + top),
    [*hugged+passive*],
    [#grid(columns: (auto,), row-gutter: 0.22em,
      [$lambda x lambda y lambda e. "hug"(e) and "agent"(e) = y and "patient"(e) = x :$],
      [$"subj" ⊸ "obl" ⊸ "event" ⊸ "verb"$]
    )]
  )
]

换言之，被动语态修改 hugged 的意义，使得被动主语对应于逻辑宾语（这里的受事），而被动 by-短语对应于逻辑主语（这里的施事）。#footnote[我在选择助记符 𝑜𝑏𝑙 时隐含假定 by-短语是旁格，但没有什么是依赖于这一点的。如果把它处理为附加语，同一个项也适用，只是其助记功能不那么明显。] 图 6 展示了 (36b) 的证明。读者可以验证，结果与 (36a) 的解释相同。(36a,b) 的解释显示在上面的 (37) 中。

但是 (38) 中的短被动呢？这里我们可以利用可选性以及资源敏感组合和句法/语义非同构的特性来自然地扩展分析。我们只需向 (41) 添加一个可选的意义构造子，使得修订后的词汇条目如下：

#ex(43)[
  #grid(columns: (auto, auto), column-gutter: 1.0em, align: (left + top, left + top),
    [*passive*],
    [#grid(columns: (auto,), row-gutter: 0.24em,
      [$lambda P lambda y lambda x. P(x)(y) : ("obj" ⊸ "subj" ⊸ "verb") ⊸$],
      [$"subj" ⊸ "obl" ⊸ "verb"$],
      [$( lambda P exists x. P(x) : ("obl" ⊸ "verb") ⊸ "verb" )$]
    )]
  )
]

这个可选条目允许被动语态也贡献第二个意义构造子，对主语论元作存在约束。不过，如果存在实际的主语资源，正如 (36b) 中的长被动那样，资源敏感性确保可选的意义构造子不能被使用，因为那样实际的主语资源就会被闲置。图 7 展示了 (36b) 的证明。读者可以验证，结果与 (38) 的解释相同，如上面 (39) 所示。

LFG+Glue 中事件语义学的使用在论元结构这一研究工作线索中变得尤其普遍，这也是我们接下来要讨论的话题。

#figblock(6, [被动 (36b) Max was hugged by Sam 的证明], [
  #pblock((
    pr0[by Sam #box[$"sam" : "obl"$]],
    pr0[Max #box[$"max" : "subj"$]],
    pr0[hugged #box[$lambda y lambda x lambda e. "hug"(e) and "agent"(e) = x and "patient"(e) = y : "obj" ⊸ "subj" ⊸ "event" ⊸ "verb"$]],
    pr0[passive #box[$lambda P lambda x lambda y. P(x)(y) : ("obj" ⊸ "subj" ⊸ "verb") ⊸ "subj" ⊸ "obl" ⊸ "verb"$]],
    pr0[$[u : "obj"]^1$],
    pr($lambda x lambda e. "hug"(e) and "agent"(e) = x and "patient"(e) = u : "subj" ⊸ "event" ⊸ "verb"$, $⊸E$),    pr0[$[v : "subj"]^2$],
    pr($lambda e. "hug"(e) and "agent"(e) = v and "patient"(e) = u : "event" ⊸ "verb"$, $⊸E$),    pr0[$[e′ : "event"]^3$],
    pr($"hug"(e′) and "agent"(e′) = v and "patient"(e′) = u : "verb"$, $⊸E$),    pr($lambda v. "hug"(e′) and "agent"(e′) = v and "patient"(e′) = u : "subj" ⊸ "verb"$, $⊸I,2$),    pr($lambda u lambda v. "hug"(e′) and "agent"(e′) = v and "patient"(e′) = u : "obj" ⊸ "subj" ⊸ "verb"$, $⊸I,1$),    pr($(lambda P lambda x lambda y. P(x)(y))(lambda u lambda v. "hug"(e′) and "agent"(e′) = v and "patient"(e′) = u) : "subj" ⊸ "obl" ⊸ "verb"$, $⊸E$),    pr($lambda x lambda y. (lambda u lambda v. "hug"(e′) and "agent"(e′) = v and "patient"(e′) = u)(x)(y) : "subj" ⊸ "obl" ⊸ "verb"$, $⇒β$),    pr($lambda x lambda y. (lambda v lambda e′. "hug"(e′) and "agent"(e′) = v and "patient"(e′) = x)(y) : "subj" ⊸ "obl" ⊸ "verb"$, $⇒β$),    pr($lambda x lambda y lambda e′. "hug"(e′) and "agent"(e′) = y and "patient"(e′) = x : "subj" ⊸ "obl" ⊸ "verb"$, $⇒β$),    pr($lambda y. "hug"(e′) and "agent"(e′) = y and "patient"(e′) = "max" : "obl" ⊸ "verb"$, $⊸E$),    pr($"hug"(e′) and "agent"(e′) = "sam" and "patient"(e′) = "max" : "verb"$, $⊸E$),    pr($lambda e′. "hug"(e′) and "agent"(e′) = "sam" and "patient"(e′) = "max" : "event" ⊸ "verb"$, $⊸I,3$),    pr($lambda e. "hug"(e) and "agent"(e) = "sam" and "patient"(e) = "max" : "event" ⊸ "verb"$, $⇒α$),    pr($exists e. "hug"(e) and "agent"(e) = "sam" and "patient"(e) = "max" : "verb"$, $exists_"event"$),  ))
])

#figblock(7, [短被动 (38) Max was hugged 的证明], [
  #pblock((
    pr0[passive #box[$lambda P exists x. P(x) : ("obl" ⊸ "verb") ⊸ "verb"$]],
    pr0[Max #box[$"max" : "subj"$]],
    pr0[hugged #box[$lambda y lambda x lambda e. "hug"(e) and "agent"(e) = x and "patient"(e) = y : "obj" ⊸ "subj" ⊸ "event" ⊸ "verb"$]],
    pr0[$[u : "obj"]^1$],
    pr($lambda x lambda e. "hug"(e) and "agent"(e) = x and "patient"(e) = u : "subj" ⊸ "event" ⊸ "verb"$, $⊸E$),    pr0[$[v : "subj"]^2$],
    pr($lambda e. "hug"(e) and "agent"(e) = v and "patient"(e) = u : "event" ⊸ "verb"$, $⊸E$),    pr0[$[e′ : "event"]^3$],
    pr($"hug"(e′) and "agent"(e′) = v and "patient"(e′) = u : "verb"$, $⊸E$),    pr($lambda v. "hug"(e′) and "agent"(e′) = v and "patient"(e′) = u : "subj" ⊸ "verb"$, $⊸I,2$),    pr($lambda u lambda v. "hug"(e′) and "agent"(e′) = v and "patient"(e′) = u : "obj" ⊸ "subj" ⊸ "verb"$, $⊸I,1$),    pr($(lambda P lambda x lambda y. P(x)(y))(lambda u lambda v. "hug"(e′) and "agent"(e′) = v and "patient"(e′) = u) : "subj" ⊸ "obl" ⊸ "verb"$, $⊸E$),    pr($lambda x lambda y. (lambda u lambda v. "hug"(e′) and "agent"(e′) = v and "patient"(e′) = u)(x)(y) : "subj" ⊸ "obl" ⊸ "verb"$, $⇒β$),    pr($lambda x lambda y. (lambda v lambda e′. "hug"(e′) and "agent"(e′) = v and "patient"(e′) = x)(y) : "subj" ⊸ "obl" ⊸ "verb"$, $⇒β$),    pr($lambda x lambda y lambda e′. "hug"(e′) and "agent"(e′) = y and "patient"(e′) = x : "subj" ⊸ "obl" ⊸ "verb"$, $⇒β$),    pr($lambda y. "hug"(e′) and "agent"(e′) = y and "patient"(e′) = "max" : "obl" ⊸ "verb"$, $⊸E$),    pr($(lambda P exists x. P(x))(lambda y. "hug"(e′) and "agent"(e′) = y and "patient"(e′) = "max") : "verb"$, $⊸E$),    pr($exists x. (lambda y. "hug"(e′) and "agent"(e′) = y and "patient"(e′) = "max")(x) : "verb"$, $⇒β$),    pr($exists x. "hug"(e′) and "agent"(e′) = x and "patient"(e′) = "max" : "verb"$, $⇒β$),    pr($lambda e′ exists x. "hug"(e′) and "agent"(e′) = x and "patient"(e′) = "max" : "event" ⊸ "verb"$, $⊸I,3$),    pr($lambda e exists x. "hug"(e) and "agent"(e) = x and "patient"(e) = "max" : "event" ⊸ "verb"$, $⇒α$),    pr($exists e exists x. "hug"(e) and "agent"(e) = x and "patient"(e) = "max" : "verb"$, $exists_"event"$),  ))
])

#subsec[论元结构]

Glue 语义学中有一条关于论元结构和映射理论（即底层论元在句法中的实现）的突出研究工作线索。这一脉络的代表性工作包括 Arnold & Sadler (2013)、Asudeh & Giorgolo (2012)、Asudeh et al. (2014)、Asudeh (2021)、Findlay (2014, 2016, 2020)、Lowe (2016, 2019)、Lowe & Birahimani (2019)、Przepiórkowski (2017) 和 Lovestrand (2020)。

然而，在转向 Glue 的论元结构路径之前，值得先介绍一些导致该路径的背景，因为它突显了 Glue 语义学中另一个令一些研究者关切的问题。这种担忧的实质可以直截了当地概括为：空语义结构的同一性条件是什么？换言之，如果语义结构是某种属性—值矩阵，正如 Glue 语义学发展早期（Dalrymple, Gupta, et al. 1999, Dalrymple 2001）所假定的那样，那么怎么可能存在不同的空 s-结构呢？因为一个空的 AVM 似乎对应于空集，而空集是唯一的（Kokkonidis 2008, Findlay 2021）。

#ex(44)[
  #align(center)[
    #grid(columns: (auto, auto), column-gutter: 0.8em, align: horizon,
      [#box[#fs(
        ("pred", "‘call’"),
        ("subj", [#box[#fs(("pred", "‘Blake’")) #h(0.15em) $b$]]),
        ("obj", [#box[#fs(("pred", "‘Alex’")) #h(0.15em) $a$]])
      ) #h(0.2em) $c$]],
      grid(columns: (auto,), row-gutter: 0.45em, align: left,
        [$b_sigma$ [ ~ ]],
        [$a_sigma$ [ ~ ]],
        [$c_sigma$ [ ~ ]],
      )
    )
  ]
]

空 s-结构问题的一个可能解决办法是把标记（labelling）纳入结构的定义。换言之，如果标准属性—值矩阵是属性—值对的一个有限集合（见例如 Bresnan et al. 2016: 44），那么让我们把 s-结构定义为对子的有限集合，其中每个对子的第一个成员是一个字符串（唯一标签），第二个成员是一个（可能为空的）AVM。那样一来，显然 s-结构 {⟨𝑎𝜎, ∅⟩} 不等于 s-结构 {⟨𝑏𝜎, ∅⟩}，即使它们都以空 AVM 作为第二个坐标。

然而，(44) 中这种 s-结构的另一个问题是，它其实根本不是一个结构，因为各部分没有连接起来。换言之，(44) 中我们实际上有三个 s-结构，而不是一个。这对 Glue 语义学中可以做的各种证明并没有实质性的区别，但从一般的 LFG 理论视角看有点奇怪，因为我们期望对应架构中的所有模块都是结构，而且所有已被提出的模块（除上述版本的 s-结构外）确实都是结构。

Asudeh & Giorgolo (2012) 通过提供一个连通的 s-结构解决了后一个问题，该结构同时履行对应架构中论元结构（a-结构；Butt et al. 1997）的角色。这不仅消除了架构中把 a-结构作为独立模块的需要，而且把论元结构和映射理论更强地关联到组合语义学，因为二者的所在现在都是 s-结构。图 8 展示了 Asudeh & Giorgolo (2012) 对 (45) 的分析。

#ex(45)[
  Kim ate at noon.
]

动词 ate 在语义上是二价的，因为它蕴涵有某物被吃掉了，但它在句法上却可以是不及物的（Asudeh & Giorgolo 2012: 71）。这反映在图 8 的分析中。f-结构中没有宾语，但在连通的 s-结构中有两个论元，该结构同时也充当论元结构的表征。

#figblock(8, [Kim ate at noon（Asudeh & Giorgolo 2012: 72；经许可使用）], [
  #align(center)[
    #canvas(length: 1cm, {
      let n(x, y, body, size: 8pt) = draw.content((x, y), text(size: size, body))
      let lb(x, y, body, size: 6.6pt) = draw.content((x, y), text(size: size, fill: luma(35), body))
      let br(x1, y1, x2, y2) = draw.line((x1, y1), (x2, y2), stroke: 0.55pt + luma(40))
      // c-结构
      n(6.2, 6.3, [IP])
      br(6.2, 6.1, 4.5, 5.65); br(6.2, 6.1, 7.7, 5.65)
      n(4.5, 5.35, [DP]); n(7.7, 5.35, [I′])
      lb(3.7, 5.95, [(↑ SUBJ)=↓], size: 6.4pt); lb(8.1, 5.95, [↑=↓], size: 6.6pt)
      draw.content((4.5, 4.9), $triangle.stroked.t$)
      n(4.5, 4.25, [Kim], size: 7.4pt)
      n(7.7, 4.35, [VP])
      lb(8.35, 4.25, [↑=↓], size: 6.6pt)
      draw.line((7.7, 5.05), (7.7, 4.55), stroke: 0.55pt + luma(40))
      br(7.7, 4.15, 6.4, 3.65); br(7.7, 4.15, 9.2, 3.65)
      n(6.4, 3.45, [VP]); n(9.2, 3.45, [PP])
      lb(5.7, 4.05, [↑=↓], size: 6.6pt); lb(9.55, 4.5, [↓ ∈ (↑ ADJ)], size: 6.3pt)
      draw.content((6.4, 3.05), $triangle.stroked.t$)
      n(6.4, 2.4, [ate], size: 7.4pt)
      draw.content((9.2, 3.05), $triangle.stroked.t$)
      n(9.2, 2.4, [at noon], size: 7.4pt)
      // f-结构
      draw.content((4.35, 1.1), scale(78%, fs(
        ("pred", "‘eat’"),
        ("subj", fs(("pred", "‘Kim’"))),
        ("adj", [“at noon”]),
        ("tense", "past")
      )))
      // s-结构
      draw.content((9.0, 1.2), scale(78%, fs(
        ("rel", "eat"),
        ("event", [e v [ ~ ]]),
        ("arg1", [k [ ~ ]]),
        ("arg2", [p [ ~ ]])
      )))
      // φ 箭头
      draw.line((4.35, 4.65), (3.15, 2.0), stroke: (paint: luma(50), thickness: 0.5pt), mark: (end: ">", scale: 0.5))
      draw.line((3.15, 3.4), (5.8, 2.8), stroke: (paint: luma(50), thickness: 0.5pt), mark: (end: ">", scale: 0.5))
      draw.content((2.8, 3.7), $phi$)
      draw.content((4.0, 2.75), $phi$)
      // σ 箭头
      draw.line((6.3, 2.2), (7.4, 1.8), stroke: (paint: luma(50), thickness: 0.5pt), mark: (end: ">", scale: 0.5))
      draw.line((6.3, 1.6), (7.4, 1.55), stroke: (paint: luma(50), thickness: 0.5pt), mark: (end: ">", scale: 0.5))
      draw.content((6.85, 2.15), $sigma$)
      draw.content((6.85, 1.45), $sigma$)
    })
  ]
])

对于动词 ate 的句法/语义不匹配，解决办法是允许动词本身贡献一个可选的第二个意义构造子，对第二个论元的依存作存在闭包：#footnote[语义二价动词的不及物用法还会触发关于隐含论元的预设（Fillmore 1986）；例如 Kim ate at noon 预设 Kim 吃的是（对 Kim 而言）食物。我这里不尝试对此建模，但见 Asudeh & Giorgolo (2012) 和 Asudeh (2021) 的一些进一步讨论。]

#ex(46)[
  #grid(columns: (auto, auto), column-gutter: 1.0em, align: (left + top, left + top),
    [*ate*],
    [#grid(columns: (auto,), row-gutter: 0.22em,
      [$lambda y lambda x lambda e. "eat"(e) and "agent"(e) = x and "patient"(e) = y :$],
      [$"obj" ⊸ "subj" ⊸ "event" ⊸ "verb"$],
      [$( lambda P exists x. P(x) : ("obj" ⊸ "verb") ⊸ "verb" )$]
    )]
  )
]

这种处理与 (43) 中对被动的处理相似。注意，这是对 Asudeh & Giorgolo (2012) 和 Asudeh et al. (2014) 中实际路径的简化，因为在那些路径中，Glue 逻辑项是使用 s-结构上的 arg 特征定义的，这使分析能更自然地与论元交替正确互动。

#subsec[多词表达式]

多词表达式（multiword expressions, MWEs）对像 LFG 这样的词汇主义理论是一个挑战，因为它们在句法和语义上都表现出习语性与能产性的混合（Findlay 2019: 第 1 章）。一方面，我们看到像 by and large 这样的表达式，它们在句法上（表面上是介词和形容词的并列）和语义上（该表达式意义类似于副词 mostly，但这不能从其各部分的通常意义组合地获得）都具有特异性。另一方面，我们看到像 spill the beans 这样的表达式，它们在句法上无特别之处，并且可能可以接受一种换位式语义分析，其中 ⟦spill⟧ = ⟦reveal⟧ 且 ⟦the beans⟧ = ⟦the secret⟧。然而，即使对这个 MWE，我们也看到特定句法和语义限制的证据。例如，宾语必须是定指复数 beans，其他形式要么完全被排除（例如 \#a bean 或 \#the peas），要么至多像是元语言性的文字游戏（例如 the legumes）。

简言之，MWEs 之所以有挑战性，是因为它们像词一样——似乎是被词汇存储的表达式——但又像短语一样具有句法部分，并且在某些情况下这些部分似乎对句法操作可见。例如，在 It’s too late: the beans have already been spilled 中，该 MWE 已被被动化，其中一个部分被副词修饰。对于词汇主义理论而言，同时捕捉 MWEs 的这些词汇性质和非词汇性质是困难的。事实上，为了解释这种词汇与句法特性的混合，Findlay (2019) 用树邻接语法（TAG；Joshi et al. 1975, Abeillé & Rambow 2000）替代了标准 LFG 的 c-结构部分，这允许把表达式与词典中的树而不是简单范畴相关联。TAG 允许这些树随后在短语句法中被插入或邻接。Findlay (2019) 把所得理论称为词汇化 LFG（Lexicalised LFG），这是向词汇化 TAG（Schabes et al. 1988）的致意，因为它允许把句法结构词汇化为 TAG 树，同时保持 LFG 标准的独立 f-结构层级以及基于 TAG 的 c-结构与 f-结构之间的映射。

无论人们如何捕捉 MWEs 的句法，Glue 语义学的句法/语义非同构都自然地捕捉了它们的句法/语义不匹配和习语性。例如，图 9 展示了 Findlay (2019) 对 by and large 的词汇条目。它是一个附加树，因为这是一个修饰语。by-and-large 的意义由对模板 \@By-And-Large-Meaning 的调用捕捉，但我们可以像 (47) 那样简化事物。

#ex(47)[
  #grid(columns: (auto, auto), column-gutter: 1.0em, align: (left + top, left + top),
    [*by and large*],
    [$lambda P lambda x. "mostly"(P(x)) : ("subj" ⊸ "verb") ⊸ ("subj" ⊸ "verb")$]
  )
]

这是一个相对直接的例子。对于更复杂的例子，见 Findlay (2019)。

#figblock(9, [by and large 的词汇条目（Findlay 2019: 265；经许可使用）], [
  #align(center)[
    #canvas(length: 1cm, {
      let n(x, y, body, size: 8pt) = draw.content((x, y), text(size: size, body))
      let lb(x, y, body, size: 6.6pt) = draw.content((x, y), text(size: size, fill: luma(35), body))
      let br(x1, y1, x2, y2, dashed: false) = draw.line((x1, y1), (x2, y2), stroke: (paint: luma(40), thickness: 0.55pt, dash: if dashed { "dashed" } else { "solid" }))
      n(6.0, 5.2, [VerbalP])
      // 虚线分支
      draw.line((5.6, 5.05), (3.5, 4.55), stroke: (paint: luma(60), thickness: 0.5pt, dash: "dotted"))
      draw.line((6.4, 5.05), (8.7, 4.55), stroke: (paint: luma(60), thickness: 0.5pt, dash: "dotted"))
      n(3.5, 4.35, [AdvP]); n(8.7, 4.35, [VerbalP])
      lb(3.5, 3.45, [↓ ∈ (↑ ADJ)], size: 6.4pt)
      lb(3.5, 3.05, [(↓ PRED) = ‘by-and-large’], size: 6.2pt)
      lb(3.5, 2.65, [\@By-And-Large-Meaning], size: 6.4pt)
      lb(8.7, 3.9, [↑=↓], size: 6.6pt)
      br(3.5, 2.35, 2.35, 1.95); br(3.5, 2.35, 3.75, 1.95); br(3.5, 2.35, 5.05, 1.95)
      n(2.35, 1.75, [P]); n(3.75, 1.75, [Conj]); n(5.05, 1.75, [Adj])
      lb(2.35, 1.3, [↑=↓], size: 6.4pt); lb(3.75, 1.3, [↑=↓], size: 6.4pt); lb(5.05, 1.3, [↑=↓], size: 6.4pt)
      br(2.35, 1.05, 2.35, 0.65); br(3.75, 1.05, 3.75, 0.65)
      br(5.05, 1.05, 5.05, 0.35, dashed: true)
      draw.line((5.05, 0.35), (5.05, -0.35), stroke: (paint: luma(40), thickness: 0.55pt, dash: "dashed"))
      n(2.35, 0.45, text(style: "italic", size: 7.4pt)[by])
      n(3.75, 0.45, text(style: "italic", size: 7.4pt)[and])
      n(5.05, -0.55, [Adj])
      lb(5.05, -1.0, [↑=↓], size: 6.4pt)
      draw.line((5.05, -1.2), (5.05, -1.55), stroke: 0.55pt + luma(40))
      n(5.05, -1.75, text(style: "italic", size: 7.4pt)[large])
    })
  ]
])

在更近的工作中，Findlay (2021) 采用了另一种 Glue 形式化，以解释那些只要保持某种核心意义就表现出形式灵活性的 MWEs，例如下面这个：

#ex(48)[
  a kick up the bum/backside/bottom/buttocks/ass/heinie/keister/booty/…
]

在这个 MWE 中，任何指称 ⟦bum⟧ 的词似乎都可以，无论其形式如何，但任何不指称 ⟦bum⟧ 的词似乎都不具有习语的“激励”解读（例如 \#crotch）。

#subsec[照应]

照应一直是 Glue 语义学中长期关注的课题。近期的一项 LFG+Glue 处理及对先前文献的综述见 Dalrymple et al. (2019: 第 14 章)。他们的处理相当精细，建立在 Haug (2014) 和 Dalrymple et al. (2018) 近期工作的基础之上。这里我给出一个更简单的概述，概括 Dalrymple, Lamping, Pereira, et al. (1997) 以及 Asudeh (2004, 2012) 中的路径。

灵活组合这一特性意味着 Glue 可以提供一种无变量的照应处理，而不需要照应依存关系（在句内情形中）穿过照应语与其先行语之间的所有中间材料，就像非可交换的范畴语法路径那样（Jacobson 1999 及以后）。捕捉这一点最简单的方式是通过如 (49) 中的蕴涵式意义构造子。我同样把这个意义构造子与一个抽象构成成分相关联，以略去特定人称代词的其他方面，如人称、数、性。

#ex(49)[
  #grid(columns: (auto, auto), column-gutter: 1.0em, align: (left + top, left + top),
    [*anaphor*],
    [$lambda y. y : "antecedent" ⊸ "anaphor"$]
  )
]

然而，由于资源敏感组合，这样简单的处理有一个问题。如果照应语消耗了先行语资源，那么先行语将不再可用于组合。这意味着任何以先行语指称为实际论元的函数都无法再满足其资源敏感的组合要求。将不存在有效证明。

为了补救这一点，一个简单的解决办法是稍微扩展充当 Glue 逻辑的线性逻辑片段。我们添加乘性合取算子 ⊗，它进行张量/配对构造。(49) 中的意义构造子于是修订如下：

#ex(50)[
  #grid(columns: (auto, auto), column-gutter: 1.0em, align: (left + top, left + top),
    [*anaphor*],
    [$lambda y. y times y : "antecedent" ⊸ ("antecedent" ⊗ "anaphor")$]
  )
]

照应语仍然是其先行语上的函数，但它现在返回自身的资源和先行语的资源两者。

在这种照应处理中，乘性合取 ⊗ 只在词汇层面引入（正如用于辖域点的线性逻辑全称量词；见上文）。因此我们只需添加这个连接词的消去规则，即如下规则：

#ex(51)[
  #align(center)[
    #grid(columns: (auto, auto), column-gutter: 0.9em, align: horizon,
      grid(columns: (auto,), row-gutter: 0.28em,
        [*结构化函数应用：*], [乘性合取消去], [成对替换]
      ),
      $ frac(dots.v quad alpha : A ⊗ B quad dots.v quad [beta : A]^1 quad dots.v quad [gamma : B]^2 quad dots.v quad delta : C, "let" alpha "be" beta times gamma "in" delta : C) quad ⊗_("E",1,2) $
    )
  ]
]

let 类型构造子对结果中的变量 𝑥、𝑦 执行成对替换。

这仍然相当抽象，因此看例子 (52) 及其伴随的图 10 中的证明可能是有帮助的，二者都来自 Asudeh (2012: 84)。#footnote[注意，我在证明中略去了 ⊸E 标注以减少杂乱。此外，使用了如下助记 Glue 项：𝑡 表示 Thora 贡献的项（它既是代词的先行语，又是句子的主语），𝑝 表示代词，𝑔 表示 giggle，𝑠 表示 said。]

#ex(52)[
  Thora said she giggled.
]

#figblock(10, [(52) Thora said she giggled 的句内照应解读的证明], [
  #pblock((
    pr0[Thora #box[$"thora" : t$]],
    pr0[she #box[$lambda z. z times z : t ⊸ (t ⊗ p)$]],
    pr0[said #box[$lambda u lambda q. "say"(u, q) : t ⊸ g ⊸ s$]],
    pr0[giggled #box[$lambda x. "giggle"(x) : p ⊸ g$]],
    pr($"thora" times "thora" : t ⊗ p$, $⊸E$),    pr0[$[x : t]^1$],
    pr($lambda q. "say"(x, q) : g ⊸ s$, $⊸E$),    pr0[$[y : p]^2$],
    pr($"giggle"(y) : g$, $⊸E$),    pr($"say"(x, "giggle"(y)) : s$, $⊸E$),    pr($"let" "thora" times "thora" "be" x times y "in" "say"(x, "giggle"(y)) : s$, $⊗E,1,2$),    pr($"say"("thora", "giggle"("thora")) : s$, $⇒β$),  ))
])

对于扩展到句际情形的更完整照应处理，见 Haug & Dalrymple (2020) 和 Dalrymple & Haug (2022)。

#sec[结语]

Glue 语义学是一个关于语义组合和句法—语义接口的通用框架。这里的重点一直是面向 LFG 的 Glue，通常称为 LFG+Glue。Glue 语义学的四个关键特性是资源敏感的组合、灵活的组合、句法的自主性以及句法/语义非同构（Asudeh 2022: 324）。Glue 语义学中的分析受到资源逻辑线性逻辑的高度约束，线性逻辑的一个片段充当语义组合的 Glue 逻辑。尽管资源敏感组合约束语义组合，它却允许组合是可交换的。这产生了灵活组合的特性：组合的逻辑句法不与结构句法相同。由此我们可以推出句法自主性的特性：句法和语义是分离的层级。由此我们最后推出句法/语义非同构的特性：无论结构句法的基本元素被看作什么（在标准 LFG 中是词），这些元素都可以对语义组合作出多个贡献或没有贡献。关于特定现象的 Glue 分析及进一步 Glue 参考文献的最佳来源是 Dalrymple et al. (2019)。不过，我在附录中按主题列出了 Glue 工作的一个代表性样本。

#sec[致谢]

非常感谢 Mary Dalrymple 编辑本卷，也感谢她在过去二十多年中关于 Glue 语义学的许多有益讨论。同样感谢 Avery Andrews、Doug Arnold、Dick Crouch、Jamie Findlay、Gianluca Giorgolo、Matthew Gotham、Dag Haug、Miltos Kokkonidis、John Lowe、Agnieszka Patejuk、Adam Przepiórkowski、Louisa Sadler 和 Vijay Saraswat。最后但同样重要的是，非常感谢三位匿名审稿人。所有残留的错误和误解都由我自己负责。

#sec[按主题列出的 Glue 工作]

以下是 Glue 语义学工作的一个代表性样本，按主题字母顺序组织：#footnote[对于我的疏漏可能无意中遗漏了其工作的任何人，在此致歉。]

#glist(
  [*照应*：Dalrymple, Lamping, Pereira, et al. (1997), Asudeh (2004, 2005b, 2012), Bary & Haug (2011), Belyaev & Haug (2014), Dalrymple et al. (2019: 第 14 章), Haug & Dalrymple (2020), Dalrymple & Haug (2022)。],
  [*论元结构与论元实现*：Asudeh & Giorgolo (2012), Asudeh et al. (2014), Asudeh (2021), Arnold & Sadler (2013), Findlay (2014, 2016, 2020), Lowe (2016, 2019), Lowe & Birahimani (2019), Przepiórkowski (2017), Lovestrand (2020)。],
  [*自然语言语义的范畴论*：Giorgolo & Asudeh (2012a,b), Giorgolo & Asudeh (2014a,b), Asudeh & Giorgolo (2016, 2020)。],
  [*复合谓词*：Andrews (2007, 2018), Lowe (2016, 2019), Lowe & Birahimani (2019), Lovestrand (2020)。],
  [*计算应用与工具（开源）*：#footnote[Zymla (2021c) 的工具与用于 LFG 语法的计算实现和测试的 XLE 工具（Crouch, Dalrymple, Kaplan, King, Maxwell & Newman 2011）配套使用。] Crouch et al. (1986), Lev (2007), Meßmer & Zymla (2018), Dalrymple et al. (2020), Zymla (2021a,b,c)。],
  [*伴随关系*：Haug (2009)。],
  [*构式*：Asudeh et al. (2008, 2013), Asudeh & Toivonen (2014)。],
  [*控制/等同与提升*：Asudeh (2005a), Haug (2013), Dalrymple et al. (2019: 第 15 章)。],
  [*规约蕴涵*：Asudeh (2004: 第 4 章), Potts (2005), Arnold & Sadler (2010, 2011), Giorgolo & Asudeh (2012a)。],
  [*并列*：Kehler et al. (1999), Asudeh & Crouch (2002a), Dalrymple et al. (2019: 第 16 章)。],
  [*复制提升*：Asudeh (2004, 2012), Asudeh & Toivonen (2007, 2012)。],
  [*距离分配性*：Przepiórkowski (2014a,b, 2015)。],
  [*动态语义学*：Crouch & van Genabith (1999), van Genabith & Crouch (1999), Dalrymple et al. (2019: 第 14 章)。],
  [*事件语义学*：Fry (2005), Asudeh & Giorgolo (2012), Asudeh & Toivonen (2012), Asudeh et al. (2013), Asudeh et al. (2014)。],
  [*示证性*：Asudeh & Toivonen (2017)。],
  [*形式基础*：Dalrymple, Gupta, et al. (1999), Dalrymple, Lamping, Pereira, et al. (1999), Dalrymple, Lamping, Pereira, et al. (1997)；Asudeh (2004, 2012: 第 5 章), Kokkonidis (2008), Andrews (2008, 2010), Findlay (2021)。],
  [*片段*：Asudeh (2012: 第 11 章)。],
  [*习语与多词表达式*：Findlay (2019, 2021)。],
  [*并入*：Asudeh (2007), Baker et al. (2010)。],
  [*信息结构*：Dalrymple & Nikolaeva (2011), Mycock (2006), Morrison (2017)。],
  [*内涵性*：Dalrymple, Lamping, Pereira, et al. (1997), Asudeh & Toivonen (2012)。],
  [*修饰*：Dalrymple et al. (1993), Dalrymple, Lamping, Pereira, et al. (1999), Dalrymple (2001), Asudeh & Crouch (2002b), Andrews (2018), Dalrymple et al. (2019: 第 13 章)。],
  [*负极性项*：Fry (1999a)。],
  [*感知动词*：Asudeh & Toivonen (2007, 2012), Asudeh (2012), Camilleri et al. (2014)。],
  [*述谓*：Dalrymple (2001), Asudeh & Crouch (2002b), Dalrymple et al. (2019: 第 13 章)。],
  [*量化与辖域*：Dalrymple, Lamping, Pereira, et al. (1997), Dalrymple et al. (2019: 第 8 章)。],
  [*关系名词*：Asudeh (2005b)。],
  [*复现代词*：Asudeh (2004, 2005b, 2011, 2012), Camilleri & Sadler (2011)。],
  [*分裂名词*：Kuhn (2001)。],
  [*时态与体*：Haug (2008), Bary & Haug (2011), Lowe (2014, 2015), Belyaev (2020)。],
  [*无界依存*：Asudeh (2012), Dalrymple et al. (2019: 第 17 章)。]
)

#refhead()

#refitem[Abeillé, Anne & Owen Rambow (eds.). 2000. Tree Adjoining Grammars: Formalisms, linguistic analysis and processing. Stanford: CSLI Publications.]

#refitem[Andrews, Avery D. 2007. Projections and glue for clause union complex predicates. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’07 conference, 44–65. Stanford: CSLI Publications.]

#refitem[Andrews, Avery D. 2008. The role of pred in LFG+Glue. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’08 conference, 46–67. Stanford: CSLI Publications.]

#refitem[Andrews, Avery D. 2010. Propositional glue and the architecture of LFG. Linguistics and Philosophy 33(3). 141–170.]

#refitem[Andrews, Avery D. 2018. Sets, heads and spreading in LFG. Journal of Language Modelling 6(1). 131–174. DOI: 10.15398/jlm.v6i1.175.]

#refitem[Arnold, Doug & Louisa Sadler. 2010. Pottsian LFG. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’10 conference, 43–63. Stanford: CSLI Publications.]

#refitem[Arnold, Doug & Louisa Sadler. 2011. Resource splitting and reintegration with supplementals. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’11 conference, 26–46. Stanford: CSLI Publications.]

#refitem[Arnold, Doug & Louisa Sadler. 2013. Affected experiencers and mixed semantics in LFG/Glue. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’12 conference, 44–63. Stanford: CSLI Publications.]

#refitem[Asudeh, Ash. 2004. Resumption as resource management. Stanford: Stanford University. (Doctoral dissertation).]

#refitem[Asudeh, Ash. 2005a. Control and semantic resource sensitivity. Journal of Linguistics 41(3). 465–511. DOI: 10.1017/s0022226705003427.]

#refitem[Asudeh, Ash. 2005b. Relational nouns, pronouns, and resumption. Linguistics and Philosophy 28. 375–446. DOI: 10.1007/s10988-005-2656-7.]

#refitem[Asudeh, Ash. 2006. Direct compositionality and the architecture of LFG. In Miriam Butt, Mary Dalrymple & Tracy Holloway King (eds.), Intelligent linguistic architectures: Variations on themes by Ronald M. Kaplan, 363–387. Stanford: CSLI Publications.]

#refitem[Asudeh, Ash. 2007. Some notes on pseudo noun incorporation in Niuean. Unpublished manuscript, Carleton University. sas.rochester.edu/lin/sites/asudeh/pdf/niuean.pdf.]

#refitem[Asudeh, Ash. 2011. Towards a unified theory of resumption. In Alain Rouveret (ed.), Resumptive pronouns at the interfaces. Amsterdam: John Benjamins. DOI: 10.1075/lfab.5.03asu.]

#refitem[Asudeh, Ash. 2012. The logic of pronominal resumption (Oxford Studies in Theoretical Linguistics). Oxford: Oxford University Press. DOI: 10.1093/acprof:oso/9780199206421.001.0001.]

#refitem[Asudeh, Ash. 2021. The unrealized and the unheard. In I Wayan Arka, Ash Asudeh & Tracy Holloway King (eds.), Modular design of grammar: Linguistics on the edge, 22–44. Oxford: Oxford University Press. DOI: 10.1093/oso/9780192844842.003.0003.]

#refitem[Asudeh, Ash. 2022. Glue semantics. Annual Review of Linguistics 8. 321–341. DOI: 10.1146/annurev-linguistics-032521-053835.]

#refitem[Asudeh, Ash & Richard Crouch. 2002a. Coordination and parallelism in Glue Semantics: Integrating discourse cohesion and the element constraint. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’02 conference, 19–39. Stanford.]

#refitem[Asudeh, Ash & Richard Crouch. 2002b. Glue semantics for HPSG. In Frank Van Eynde, Lars Hellan & Dorothee Beermann (eds.), Proceedings of the 8th international conference on Head-Driven Phrase Structure Grammar, 1–19. Stanford: CSLI Publications. DOI: 10.21248/hpsg.2001.1.]

#refitem[Asudeh, Ash, Mary Dalrymple & Ida Toivonen. 2008. Constructions with lexical integrity: Templates as the lexicon–syntax interface. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’08 conference, 68–88. Stanford: CSLI Publications.]

#refitem[Asudeh, Ash, Mary Dalrymple & Ida Toivonen. 2013. Constructions with Lexical Integrity. Journal of Language Modelling 1(1). 1–54. DOI: 10.15398/jlm.v1i1.56.]

#refitem[Asudeh, Ash & Gianluca Giorgolo. 2012. Flexible composition for optional and derived arguments. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’12 conference, 64–84. Stanford: CSLI Publications.]

#refitem[Asudeh, Ash & Gianluca Giorgolo. 2016. Perspectives. Semantics & Pragmatics 920. 1–57. DOI: 10.3765/sp.9.21.]

#refitem[Asudeh, Ash & Gianluca Giorgolo. 2020. Enriched meanings: Natural language semantics with category theory. Oxford: Oxford University Press. DOI: 10.1093/oso/9780198847854.001.0001.]

#refitem[Asudeh, Ash, Gianluca Giorgolo & Ida Toivonen. 2014. Meaning and valency. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’14 conference, 68–88. Stanford: CSLI Publications.]

#refitem[Asudeh, Ash & Ida Toivonen. 2007. Copy raising and its consequences for perception reports. In Annie Zaenen, Jane Simpson, Tracy Holloway King, Jane Grimshaw, Joan Maling & Chris Manning (eds.), Architectures, rules, and preferences: Variations on themes by Joan W. Bresnan, 49–67. Stanford: CSLI Publications.]

#refitem[Asudeh, Ash & Ida Toivonen. 2012. Copy raising and perception. Natural Language & Linguistic Theory 30(2). 321–380. DOI: 10.1007/s11049-012-9168-2.]

#refitem[Asudeh, Ash & Ida Toivonen. 2014. With Lexical Integrity. Theoretical Linguistics 40(1–2). 175–186.]

#refitem[Asudeh, Ash & Ida Toivonen. 2015. Lexical-Functional Grammar. In Bernd Heine & Heiko Narrog (eds.), The Oxford handbook of linguistic analysis, 2nd edn., 373–406. Oxford: Oxford University Press. DOI: 10.1093/oxfordhb/9780199677078.013.0017.]

#refitem[Asudeh, Ash & Ida Toivonen. 2017. A modular approach to evidentiality. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’17 conference, 45–65. Stanford: CSLI Publications.]

#refitem[Bach, Emmon W. 1976. An extension of classical transformational grammar. In Jerrold M. Sadock, David J. Dwyer, Seok C. Song & Emmon Bach (eds.), Problems in linguistic metatheory: Proceedings of the 1976 conference, 183–224. East Lansing, MI: Michigan State University.]

#refitem[Baker, Brett, Kate Horrack, Rachel Nordlinger & Louisa Sadler. 2010. Putting it all together: Agreement, incorporation, coordination and external possession in Wubuy (Australia). In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’10 conference, 65–84. Stanford: CSLI Publications.]

#refitem[Baldridge, Jason. 2002. Lexically specified derivational control in Combinatory Categorial Grammar. University of Edinburgh. (Doctoral dissertation).]

#refitem[Barker, Chris & Pauline Jacobson (eds.). 2007. Direct compositionality. Oxford: Oxford University Press.]

#refitem[Barwise, Jon & Robin Cooper. 1981. Generalized quantifiers and natural language. Linguistics and Philosophy 4(2). 159–219.]

#refitem[Bary, Corien & Dag Haug. 2011. Temporal anaphora across and inside sentences: The function of participles. Semantics & Pragmatics 4(8). 1–56. DOI: 10.3765/sp.4.8.]

#refitem[Belyaev, Oleg. 2020. “Verbal case” in Ashti Dargwa. In Miriam Butt & Ida Toivonen (eds.), Proceedings of the LFG ’20 conference, 26–46. Stanford: CSLI Publications.]

#refitem[Belyaev, Oleg & Dag Haug. 2014. Pronominal coreference in Ossetic correlatives and the syntax-semantics interface. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’14 conference, 89–109. Stanford: CSLI Publications.]

#refitem[Bresnan, Joan, Ash Asudeh, Ida Toivonen & Stephen Wechsler. 2016. Lexical-Functional Syntax. 2nd edn. (Blackwell Textbooks in Linguistics 16). Malden, MA: Wiley-Blackwell.]

#refitem[Butt, Miriam, Mary Dalrymple & Anette Frank. 1997. An architecture for linking theory in LFG. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’97 conference, 1–16. Stanford: CSLI Publications.]

#refitem[Camilleri, Maris, Shaimaa ElSadek & Louisa Sadler. 2014. Perceptual reports in (dialects of) Arabic. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’14 conference, 179–199. Stanford: CSLI Publications.]

#refitem[Camilleri, Maris & Louisa Sadler. 2011. Restrictive relative clauses in Maltese and resumption. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’11 conference, 110–130. Stanford: CSLI Publications.]

#refitem[Carpenter, Bob. 1997. Type-logical semantics. Cambridge, MA: The MIT Press. DOI: 10.7551/mitpress/6945.001.0001.]

#refitem[Champollion, Lucas. 2017. Parts of a whole: Distributivity as a bridge between aspect and measurement. Oxford: Oxford University Press.]

#refitem[Chomsky, Noam. 1981. Lectures on government and binding. Dordrecht: Foris Publications. DOI: 10.1515/9783110884166.]

#refitem[Chomsky, Noam. 1982. Some concepts and consequences of the theory of government and binding (Linguistic Inquiry Monographs). Cambridge, MA: The MIT Press.]

#refitem[Chomsky, Noam. 1986. Knowledge of language: Its nature, origin, and use. New York: Praeger.]

#refitem[Chomsky, Noam. 1995. The Minimalist Program. Cambridge, MA: The MIT Press. DOI: 10.7551/mitpress/9780262527347.001.0001.]

#refitem[Coppock, Elizabeth & Lucas Champollion. 2020. Invitation to formal semantics. Unpublished manuscript, Boston University and New York University. http://eecoppock.info/bootcamp/semantics-boot-camp.pdf.]

#refitem[Crouch, Richard, Mary Dalrymple, Ronald M. Kaplan, Tracy Holloway King, John T. III Maxwell & Paula S. Newman. 2011. XLE Documentation. Xerox Palo Alto Research Center. Palo Alto, CA. https://ling.sprachwiss.uni-konstanz.de/pages/xle/doc/xle_toc.html.]

#refitem[Crouch, Richard, Anette Frank & Josef van Genabith. 1986. Glue, underspecification and translation. In Harry Bunt, Reinhard Muskens & Elias Thijsse (eds.), Computing meaning, vol. 2 (Studies in Linguistics and Philosophy 77), 165–184. Dordrecht: Springer.]

#refitem[Crouch, Richard & Josef van Genabith. 1999. Context change, underspecification, and the structure of Glue Language derivations. In Mary Dalrymple (ed.), Semantics and syntax in Lexical Functional Grammar: The resource logic approach (Language, Speech, and Communication), 117–189. Cambridge, MA: The MIT Press.]

#refitem[Crouch, Richard & Josef van Genabith. 2000. Linear logic for linguists. Lecture notes, ESSLLI 2000.]

#refitem[Curry, Haskell B. & Robert Feys. 1958. Combinatory logic, vol. 1. Amsterdam: North-Holland.]

#refitem[Dalrymple, Mary (ed.). 1999. Semantics and syntax in Lexical Functional Grammar: The resource logic approach (Language, Speech, and Communication). Cambridge, MA: The MIT Press. DOI: 10.7551/mitpress/6169.001.0001.]

#refitem[Dalrymple, Mary. 2001. Lexical Functional Grammar (Syntax and Semantics 34). New York: Academic Press. DOI: 10.1163/9781849500104.]

#refitem[Dalrymple, Mary, Vineet Gupta, John Lamping & Vijay Saraswat. 1997. Relating resource-based semantics to categorial semantics. In Proceedings of the Fifth Meeting on Mathematics of Language (MOL5), vol. 97-02 (DFKI Documents (D)), 22–29. Revised version published in Dalrymple (1999: 261–280).]

#refitem[Dalrymple, Mary, Vineet Gupta, John Lamping & Vijay Saraswat. 1999. Relating resource-based semantics to categorial semantics. In Mary Dalrymple (ed.), Semantics and syntax in Lexical Functional Grammar: The resource logic approach (Language, Speech, and Communication), 261–280. Earlier version published as Dalrymple, Gupta, Lamping & Saraswat (1997). Cambridge, MA: The MIT Press.]

#refitem[Dalrymple, Mary & Dag Haug. 2022. Reciprocal scope at the syntax-semantics interface. In Miriam Butt, Jamie Y. Findlay & Ida Toivonen (eds.), Proceedings of the LFG ’22 conference. Stanford: CSLI Publications.]

#refitem[Dalrymple, Mary, Dag T. Haug & John J. Lowe. 2018. Integrating LFG’s binding theory with PCDRT. Journal of Language Modelling 6(1). 87–129. DOI: 10.15398/jlm.v6i1.204.]

#refitem[Dalrymple, Mary, Ronald M. Kaplan & Tracy Holloway King. 2004. Linguistic generalizations over descriptions. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’04 conference, 199–208. Stanford: CSLI Publications.]

#refitem[Dalrymple, Mary, Ronald M. Kaplan, John T. III Maxwell & Annie Zaenen (eds.). 1995. Formal issues in Lexical-Functional Grammar. Stanford: CSLI Publications.]

#refitem[Dalrymple, Mary, John Lamping, Fernando Pereira & Vijay Saraswat. 1995. Linear logic for meaning assembly. In Suresh Manandhar, Gabriel Pereira Lopes & Werner Nutt (eds.), Proceedings of Computational Logic for Natural Language Processing. Edinburgh.]

#refitem[Dalrymple, Mary, John Lamping, Fernando Pereira & Vijay Saraswat. 1997. Quantification, anaphora, and intensionality. Journal of Logic, Language, and Information 6(3). Revised version published in Dalrymple (1999: 39–89), 219–273.]

#refitem[Dalrymple, Mary, John Lamping, Fernando Pereira & Vijay Saraswat. 1999. Overview and introduction. In Mary Dalrymple (ed.), Semantics and syntax in Lexical Functional Grammar: The resource logic approach. Cambridge, MA: The MIT Press.]

#refitem[Dalrymple, Mary, John Lamping & Vijay Saraswat. 1993. LFG semantics via constraints. In Proceedings of the 6th conference of the European chapter of the ACL (EACL 1993), 97–105. Association for Computational Linguistics. DOI: 10.3115/976744.976757.]

#refitem[Dalrymple, Mary, John J. Lowe & Louise Mycock. 2019. The Oxford reference guide to Lexical Functional Grammar. Oxford: Oxford University Press. DOI: 10.1093/oso/9780198733300.001.0001.]

#refitem[Dalrymple, Mary & Irina Nikolaeva. 2011. Objects and information structure (Cambridge Studies in Linguistics). Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511993473.]

#refitem[Dalrymple, Mary, Agnieszka Patejuk & Mark-Matthias Zymla. 2020. XLE+Glue – A new tool for integrating semantic analysis in XLE. In Miriam Butt & Ida Toivonen (eds.), Proceedings of the LFG ’20 conference, 89–108. Stanford: CSLI Publications.]

#refitem[Davidson, Donald. 1967. Truth and meaning. Synthèse. 304–323.]

#refitem[de Groote, Philippe (ed.). 1995. The Curry-Howard isomorphism (Cahiers du Centre de Logique 8). Louvain-la-Neuve: Academia.]

#refitem[Dowty, David R. 1979. Word meaning and Montague grammar: The semantics of verbs and times in generative semantics and in Montague’s PTQ (Synthese Language Library 7). Dordrecht: Reidel.]

#refitem[Emms, Martin. 1990. Polymorphic quantifiers. In Studies in Categorial Grammar, 65–111. Edinburgh: Centre for Cognitive Science.]

#refitem[Emms, Martin. 1992. Logical ambiguity. University of Edinburgh. (Doctoral dissertation).]

#refitem[Fenstad, Jens Erik, Per-Kristian Halvorsen, Tore Langhold & Johan van Benthem. 1987. Situations, language and logic. Dordrecht: Reidel. DOI: 10.1007/978-94-009-1335-6.]

#refitem[Fillmore, Charles J. 1986. Pragmatically controlled zero anaphora. In Proceedings of the twelfth annual meeting of the Berkeley Linguistics Society, 95–107. Berkeley: Berkeley Linguistics Society. DOI: 10.3765/bls.v12i0.1866.]

#refitem[Findlay, Jamie Y. 2014. The prepositional passive: A Lexical Functional account. University of Oxford. (M.Phil. Thesis).]

#refitem[Findlay, Jamie Y. 2016. Mapping theory without argument structure. Journal of Language Modelling 4(2). 293–338. DOI: 10.15398/jlm.v4i2.171.]

#refitem[Findlay, Jamie Y. 2019. Multiword expressions and the lexicon. Oxford: University of Oxford. (D.Phil. Thesis).]

#refitem[Findlay, Jamie Y. 2020. Mapping Theory and the anatomy of a verbal lexical entry. In Miriam Butt & Ida Toivonen (eds.), Proceedings of the LFG ’20 conference, 127–147. Stanford: CSLI Publications.]

#refitem[Findlay, Jamie Y. 2021. Meaning in LFG. In I Wayan Arka, Ash Asudeh & Tracy Holloway King (eds.), Modular design of grammar: Linguistics on the edge, 340–374. Oxford: Oxford University Press. DOI: 10.1093/oso/9780192844842.003.0020.]

#refitem[Fox, Danny. 2000. Economy and semantic interpretation. Cambridge, MA: The MIT Press.]

#refitem[Frank, Anette & Josef van Genabith. 2001. GlueTag: Linear logic based semantics for LTAG – and what it teaches us about LFG and LTAG. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’01 conference, 104–126. Stanford: CSLI Publications.]

#refitem[Fry, John. 1999a. Proof nets and negative polarity licensing. In Mary Dalrymple (ed.), Semantics and syntax in Lexical Functional Grammar: The resource logic approach (Language, Speech, and Communication), 91–116. Cambridge, MA: The MIT Press.]

#refitem[Fry, John. 1999b. Resource-logical event semantics for LFG. Presented at the LFG ’99 Conference.]

#refitem[Fry, John. 2005. Resource-logical event semantics for LFG. Unpublished manuscript, Stanford University.]

#refitem[Giorgolo, Gianluca & Ash Asudeh. 2012a. ⟨𝑀, 𝜂, ⋆⟩ Monads for Conventional Implicatures. In Ana Aguilar Guevara, Anna Chernilovskaya & Rick Nouwen (eds.), Proceedings of Sinn und Bedeutung 16, vol. 1, 265–278. MIT Working Papers in Linguistics.]

#refitem[Giorgolo, Gianluca & Ash Asudeh. 2012b. Missing resources in a resource-sensitive semantics. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’12 conference, 219–239. Stanford: CSLI Publications.]

#refitem[Giorgolo, Gianluca & Ash Asudeh. 2014a. Monads as a solution for generalized opacity. In Proceedings of the EACL 2014 workshop on type theory and natural language semantics (TTNLS), 19–27. Stroudsburg, PA: Association for Computational Linguistics. DOI: 10.3115/v1/w14-1403.]

#refitem[Giorgolo, Gianluca & Ash Asudeh. 2014b. One semiring to rule them all. In Proceedings of the 36th annual meeting of the cognitive science society, 116–121.]

#refitem[Girard, Jean-Yves. 1987. Linear logic. Theoretical Computer Science 50. 1–102. DOI: 10.1016/0304-3975(87)90045-4.]

#refitem[Gotham, Matthew. 2018. Making Logical Form type-logical: Glue semantics for Minimalist syntax. Linguistics and Philosophy 41(5). 511–556. DOI: 10.1007/s10988-018-9229-z.]

#refitem[Gotham, Matthew & Dag Haug. 2018. Glue semantics for Universal Dependencies. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’18 conference, 208–226. Stanford: CSLI Publications.]

#refitem[Grønn, Atle & Arnim von Stechow. 2016. Tense. In Maria Aloni & Paul Dekker (eds.), The Cambridge handbook of formal semantics, 313–341. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9781139236157.012.]

#refitem[Halvorsen, Per-Kristian. 1983. Semantics for Lexical-Functional Grammar. Linguistic Inquiry 14. 567–615.]

#refitem[Halvorsen, Per-Kristian & Ronald M. Kaplan. 1988. Projections and semantic description in Lexical-Functional Grammar. In Proceedings of the International Conference on Fifth Generation Computer Systems, 1116–1122. Tokyo. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 279–292).]

#refitem[Haug, Dag. 2008. Tense and aspect for Glue Semantics: The case of participial XADJ’s. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’08 conference, 291–311. Stanford: CSLI Publications.]

#refitem[Haug, Dag. 2009. ‘med’ – The syntax and semantics of concomitance in Norwegian. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’09 conference, 338–356. Stanford: CSLI Publications.]

#refitem[Haug, Dag. 2013. Partial control and anaphoric control in LFG. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’13 conference, 274–294. Stanford: CSLI Publications.]

#refitem[Haug, Dag. 2014. Partial dynamic semantics for anaphora: Compositionality without syntactic coindexation. Journal of Semantics 31(4). 457–511. DOI: 10.1093/jos/fft008.]

#refitem[Haug, Dag & Mary Dalrymple. 2020. Reciprocity: Anaphora, scope, and quantification. Semantics and Pragmatics 13(10). DOI: 10.3765/sp.13.10.]

#refitem[Heim, Irene & Angelika Kratzer. 1998. Semantics in generative grammar. Malden, MA: Blackwell.]

#refitem[Hendriks, Herman. 1993. Studied flexibility: Categories and types in syntax and semantics. University of Amsterdam. (Doctoral dissertation).]

#refitem[Howard, William A. 1980. The formulae-as-types notion of construction. In Jonathan P. Seldin & J. Roger Hindley (eds.), To H.B. Curry: Essays on combinatory logic, lambda calculus and formalism, 479–490. Circulated in unpublished form from 1969. Reprinted in de Groote (1995: 15–26). London: Academic Press.]

#refitem[Jacobson, Pauline. 1999. Towards a variable-free semantics. Linguistics and Philosophy 22(2). 117–184.]

#refitem[Jacobson, Pauline. 2014. Compositional semantics: An introduction to the syntax/semantics interface. Oxford: Oxford University Press.]

#refitem[Joshi, Aravind K., Leon S. Levy & Masako Takahashi. 1975. Tree adjunct grammars. Journal of Computer and System Sciences 10(1). 136–163. DOI: 10.1016/S0022-0000(75)80019-5.]

#refitem[Kaplan, Ronald M. 1987. Three seductions of computational psycholinguistics. In Peter Whitelock, Mary McGee Wood, Harold L. Somers, Rod Johnson & Paul Bennett (eds.), Linguistic theory and computer applications, 149–188. London: Academic Press. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 339–367).]

#refitem[Kaplan, Ronald M. 1989. The formal architecture of Lexical-Functional Grammar. Journal of Information Science and Engineering 5. 305–322. Revised version published as Kaplan (1995).]

#refitem[Kaplan, Ronald M. 1995. The formal architecture of Lexical-Functional Grammar. In Mary Dalrymple, Ronald M. Kaplan, John T. III Maxwell & Annie Zaenen (eds.), Formal issues in Lexical-Functional Grammar, 7–27. Stanford: CSLI Publications. Earlier version published as Kaplan (1989).]

#refitem[Kaplan, Ronald M. & Joan Bresnan. 1982. Lexical-Functional Grammar: A formal system for grammatical representation. In Joan Bresnan (ed.), The mental representation of grammatical relations, 173–281. Cambridge, MA: The MIT Press. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 29–130).]

#refitem[Kasper, Robert. 1997. Semantics of recursive modification. Unpublished manuscript, Ohio State University.]

#refitem[Keenan, Edward L. & Leonard M. Faltz. 1985. Boolean semantics for natural language. Dordrecht: Reidel.]

#refitem[Kehler, Andrew, Mary Dalrymple, John Lamping & Vijay Saraswat. 1995. The semantics of resource-sharing in Lexical-Functional Grammar. In Proceedings of the 1995 Meeting of the European Chapter of the Association for Computational Linguistics, 31–38. Revised version published in Dalrymple (1999: 191–208). Dublin. DOI: 10.3115/976973.976979.]

#refitem[Kehler, Andrew, Mary Dalrymple, John Lamping & Vijay Saraswat. 1999. Resource sharing in Glue Language Semantics. In Mary Dalrymple (ed.), Semantics and syntax in Lexical Functional Grammar: The resource logic approach (Language, Speech, and Communication), 191–208. Earlier version published as Kehler, Dalrymple, Lamping & Saraswat (1995). Cambridge, MA: The MIT Press.]

#refitem[Kennedy, Christopher. 1997. Antecedent contained deletion and the syntax of quantification. Linguistic Inquiry 28. 662–688.]

#refitem[Klein, Ewan & Ivan A. Sag. 1985. Type-driven translation. Linguistics and Philosophy 8(2). 163–201. DOI: 10.1007/bf00632365.]

#refitem[Kokkonidis, Miltiadis. 2008. First-order glue. Journal of Logic, Language and Information 17(1). 43–68.]

#refitem[Kratzer, Angelika. 1995. Stage-level and individual-level predicates. In Gregory N. Carlson & Francis Jeffry Pelletier (eds.), The generic book, 125–175. Chicago: University of Chicago Press.]

#refitem[Kuhn, Jonas. 2001. Resource sensitivity in the syntax-semantics interface: Evidence from the German split NP construction. In W. Detmar Meurers & Tibor Kiss (eds.), Constraint-based approaches to Germanic syntax (Studies in Constraint-Based Lexicalism), 177–216. Stanford: CSLI Publications.]

#refitem[Lambek, Joachim. 1958. The mathematics of sentence structure. The American Mathematical Monthly 65(3). 154–170. DOI: 10.2307/2310058.]

#refitem[Lev, Iddo. 2007. Packed computation of exact meaning representations. Stanford: Stanford University. (Doctoral dissertation).]

#refitem[Link, Godehard. 1983. The logical analysis of plurals and mass terms: A lattice-theoretical approach. In Rainer Bäuerle, Christoph Schwarze & Arnim von Stechow (eds.), Meaning, use, and interpretation of language, 302–323. Reprinted in Link (1997: 11–34). Berlin: Walter de Gruyter. DOI: 10.1515/9783110852820.302.]

#refitem[Link, Godehard. 1997. Algebraic semantics in language and philosophy. Stanford: CSLI Publications.]

#refitem[Lovestrand, Joseph. 2020. F-structure and s-structure of Urdu complex predicates. In Miriam Butt & Ida Toivonen (eds.), Proceedings of the LFG ’20 conference, 232–249. Stanford: CSLI Publications.]

#refitem[Lowe, John J. 2014. Gluing meanings and semantic structures. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’14 conference, 387–407. Stanford: CSLI Publications.]

#refitem[Lowe, John J. 2015. Participles in Rigvedic Sanskrit: The syntax and semantics of adjectival verb forms. Oxford: Oxford University Press. DOI: 10.1093/acprof:oso/9780198701361.001.0001.]

#refitem[Lowe, John J. 2016. Complex predicates: An LFG+glue analysis. Journal of Language Modelling 3. 413–462. DOI: 10.15398/jlm.v3i2.125.]

#refitem[Lowe, John J. 2019. Argument alternations in complex predicates: An LFG+glue perspective. Linguistic Issues in Language Technology 17(2). 1–16. DOI: 10.33011/lilt.v17i.1421.]

#refitem[Lowe, John J. & Ali H. Birahimani. 2019. The argument structure of Siraiki causatives. In Miriam Butt, Tracy Holloway King & Ida Toivonen (eds.), Proceedings of the LFG ’19 conference, 191–211. Stanford: CSLI Publications.]

#refitem[May, Robert. 1977. The grammar of quantification. MIT. (Doctoral dissertation).]

#refitem[May, Robert. 1985. Logical form: Its structure and derivation. Cambridge, MA: The MIT Press.]

#refitem[Meßmer, Moritz & Mark-Matthias Zymla. 2018. The glue semantics workbench: A modular toolkit for exploring linear logic and glue semantics. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’18 conference, 268–282. Stanford: CSLI Publications.]

#refitem[Montague, Richard. 1973. The proper treatment of quantification in ordinary English. In Jaakko Hintikka, Julian Moravcsik & Patrick Suppes (eds.), Approaches to language, 221–242. Reprinted in Montague (1974: 247–270). Dordrecht: Reidel. DOI: 10.1007/978-94-010-2506-5_10.]

#refitem[Montague, Richard. 1974. Formal philosophy. New Haven: Yale University Press.]

#refitem[Moortgat, Michael. 1997. Categorial type logics. In Johan van Benthem & Alice ter Meulen (eds.), Handbook of logic and language, 1st edn., 93–177. Amsterdam: North-Holland.]

#refitem[Morrill, Glyn. 1994. Type logical grammar: Categorial logic of signs. Dordrecht: Kluwer Academic Publishers. DOI: 10.1007/978-94-011-1042-6.]

#refitem[Morrill, Glyn. 2011. Categorial grammar: Logical syntax, semantics, and processing. Oxford: Oxford University Press.]

#refitem[Morrison, Andrew. 2017. Adjectival focus as a granularity problem for LFG–Glue. Unpublished manuscript, University of Oxford.]

#refitem[Muskens, Reinhard. 1996. Combining Montague Semantics and Discourse Representation Theory. Linguistics and Philosophy 19(2). 143–186.]

#refitem[Mycock, Louise. 2006. The typology of wh-questions. Manchester: University of Manchester. (Doctoral dissertation).]

#refitem[Parsons, Terence. 1990. Events in the semantics of English: A study in subatomic semantics (Current Studies in Linguistics 19). Cambridge, MA: The MIT Press.]

#refitem[Partee, Barbara H. 1995. Lexical semantics and compositionality. In Lila R. Gleitman & Mark Liberman (eds.), An invitation to cognitive science: language, 2nd edn., vol. 1, 311–360. Cambridge, MA: The MIT Press. DOI: 10.7551/mitpress/3964.001.0001.]

#refitem[Partee, Barbara H. & Mats Rooth. 1983. Generalized conjunction and type ambiguity. In Rainer Bäuerle, Christoph Schwarze & Arnim von Stechow (eds.), Meaning, use, and interpretation of language, 361–383. Berlin: Walter de Gruyter. DOI: 10.1515/9783110852820.]

#refitem[Potts, Christopher. 2005. The logic of conventional implicatures. Oxford: Oxford University Press.]

#refitem[Prawitz, Dag. 1965. Natural deduction: A proof-theoretical study. Stockholm: Almquist & Wiksell.]

#refitem[Przepiórkowski, Adam. 2014a. Distance distributivity in Polish: Towards a Glue Semantics approach. In Christopher Piñón (ed.), Empirical issues in syntax and semantics 10, 107–124.]

#refitem[Przepiórkowski, Adam. 2014b. Locality constraints in distance distributivity: A propositional glue approach. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’14 conference, 402–502. Stanford: CSLI Publications.]

#refitem[Przepiórkowski, Adam. 2015. A weakly compositional analysis of distance distributivity in Polish. In Małgorzata Szajbel-Keck, Roslyn Burns & Darya Kavitskaya (eds.), Formal approaches to Slavic linguistics: The first Berkeley meeting, 262–281. Ann Arbor: Michigan Slavic Publications.]

#refitem[Przepiórkowski, Adam. 2017. Hierarchical lexicon and the argument/adjunct distinction. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’17 conference, 348–367. Stanford: CSLI Publications.]

#refitem[Restall, Greg. 2000. An introduction to substructural logics. London: Routledge. DOI: 10.4324/9780203016244.]

#refitem[Schabes, Yves, Anne Abeillé & Aravind K. Joshi. 1988. Parsing strategies with ‘lexicalized’ grammars: application to Tree Adjoining Grammars. In COLING ’88: Proceedings of the 12th Conference on Computational Linguistics, 578–583. Stroudsburg, PA: Association for Computational Linguistics. DOI: 10.3115/991719.991757.]

#refitem[Steedman, Mark. 1985. Dependency and coördination in the grammar of Dutch and English. Language 61(3). 523–568. DOI: 10.2307/414385.]

#refitem[Steedman, Mark. 1987. Combinatory grammars and parasitic gaps. Natural Language & Linguistic Theory 5(3). 403–440. DOI: 10.1007/bf00134555.]

#refitem[Steedman, Mark. 2007. On “the computation”. In Gillian Ramchand & Charles Reiss (eds.), The Oxford handbook of linguistic interfaces, 575–611. Oxford: Oxford University Press. DOI: 10.1093/oxfordhb/9780199247455.001.0001.]

#refitem[Steedman, Mark. 2014. Categorial grammar. In Andrew Carnie, Yosuke Sato & Daniel Siddiqi (eds.), The Routledge handbook of syntax, 670–701. New York: Routledge.]

#refitem[Steedman, Mark & Jason Baldridge. 2011. Combinatory categorial grammar. In Robert D. Borsley & Kersti Börjars (eds.), Non-transformational syntax: Formal and explicit models of grammar, 181–224. Oxford: Wiley-Blackwell.]

#refitem[van Benthem, Johan. 1991. Language in action: Categories, lambdas, and dynamic logic. Reprinted in 1995 by the MIT Press, Cambridge, MA. Amsterdam: North-Holland.]

#refitem[van Genabith, Josef & Richard Crouch. 1999. Dynamic and underspecified semantics for LFG. In Mary Dalrymple (ed.), Semantics and syntax in Lexical Functional Grammar: The resource logic approach (Language, Speech, and Communication), 209–260. Cambridge, MA: The MIT Press.]

#refitem[Wood, Mary McGee. 1993. Categorial grammars. London: Routledge.]

#refitem[Zymla, Mark-Matthias. 2021a. Abstract syntax annotator. Project, University of Konstanz. github.com/Mmaz1988/abstract-syntax-annotator-web.]

#refitem[Zymla, Mark-Matthias. 2021b. Glue semantics workbench, v.2. Project, University of Konstanz. github.com/Mmaz1988/GlueSemWorkbench_v2.]

#refitem[Zymla, Mark-Matthias. 2021c. XLE interface for glue semantics workbench. Project, University of Konstanz. github.com/Mmaz1988/xle-glueworkbench-interface.]
