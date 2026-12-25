#import "../template.typ": *

// 本地辅助：带方程标注的树节点标签
#let ann(lbl, eq) = [#lbl #linebreak() #text(size: 6.3pt)[#eq]]

// 本地辅助：模型转换示意图
#let mtdiagram(tau: true, gamma: false) = canvas(length: 1cm, {
  let lbl(x, y, body, size: 8.2pt) = draw.content((x, y), text(size: size, body))
  // 上下两条结构线
  draw.line((0, 0.55), (3.7, 0.55), stroke: 0.8pt + luma(25))
  draw.line((0, -0.2), (3.7, -0.2), stroke: 0.8pt + luma(25))
  // 端点标签
  lbl(-0.28, 0.55, [#box[$c$]])
  lbl(4.02, 0.55, [#box[$f$]])
  lbl(-0.32, -0.2, [#box[$c′$]])
  lbl(4.02, -0.2, [#box[$f′$]])
  // 顶部与底部名称
  lbl(1.85, 1.05, [LFG-DOP-φ])
  lbl(1.85, -0.72, [LFG-DOP-φ′])
  // 右侧 τ 箭头
  if tau {
    draw.line((3.7, 0.43), (3.7, -0.08), mark: (end: ">", fill: luma(20), scale: 0.55), stroke: 0.6pt + luma(25))
    lbl(4.12, 0.18, [τ])
  }
  // 左侧 γ 箭头
  if gamma {
    draw.line((0, 0.43), (0, -0.08), mark: (end: ">", fill: luma(20), scale: 0.55), stroke: 0.6pt + luma(25))
    lbl(-0.48, 0.18, [γ])
  }
})

// 本地辅助：缩小以适配页宽的树
#let stree(root, spread: 0.8, scl: 72%) = box(scale(scl, reflow: true, ctree(root, spread: spread)))
// 双语树叶子(原词 + 英文释义)
#let leaf(w, g) = [#w \ #text(size: 6.8pt, fill: luma(75))[#g]]

#chap(24, [树库驱动的剖析、翻译与语法归纳])
#byline[奥伊费·卡希尔（Aoife Cahill）、安迪·韦（Andy Way）]
#affil[奥伊费·卡希尔：美国教育考试服务中心（Educational Testing Service）；安迪·韦：都柏林城市大学计算机学院 ADAPT 中心（ADAPT Centre, School of Computing, Dublin City University）]

#abstract[
本章综述一系列关于词汇功能语法（Lexical Functional Grammar，LFG）概率模型的工作。Kaplan & Bresnan (1982) 最初构想的 LFG 语法由语法规则和约束定义，因此无法描写不合语法的字符串；而一旦遇到其覆盖范围之外的合语法字符串，语法就会失败。相比之下，Bod & Kaplan 1998 和 Bod & Kaplan 2003 的混合 LFG-DOP 模型能够通过 Discard（舍弃）操作对合语法分析进行泛化，从而处理不合语法的字符串以及此前未被覆盖的合语法字符串。Way (1999) 和 Way (2001) 扩展 LFG-DOP 以处理翻译，并展示了其 LFG-DOT 模型的两个优势：(i) 由于具有概率性，LFG-DOT 能够处理一系列对 LFG-MT（Kaplan et al. 1989）的描写来说颇为棘手的翻译现象；(ii) 由于具有 f-结构约束，LFG-DOT 能够克服 DOT（Poutsma 2000）——一种基于 DOP（Bod 1992, Sima'an 1997, Bod 1998）的翻译模型——所面临的问题。与大多数概率模型一样，LFG-DOP（以及 LFG-DOT）需要大量标注数据。在一系列开创性的语法归纳工作——如今语法归纳本身已发展为一个研究领域，但在当时还相当新颖——中，研究者展示了如何自动为字符串标注 LFG 的 c-结构和 f-结构信息（Sadler et al. 2000, Cahill et al. 2002a）。这些数据随后被用于多语言概率剖析（Cahill et al. 2005, Cahill, Burke, O'Donovan, et al. 2008）和词库归纳实验（O'Donovan 2006），我们将在本章中加以介绍。
]

#block(width: 100%, above: 0em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #set text(size: 8.4pt, fill: luma(85))
  Aoife Cahill & Andy Way. 2023. Treebank-driven parsing, translation and grammar induction using LFG. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 1125–1167. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185989.
]

#sec[引言]

本章概述对核心 LFG 形式体系的若干扩展工作，这些扩展使得大规模概率 LFG 剖析与翻译模型成为可能。传统 LFG 语法（Kaplan & Bresnan 1982）以良构的语法规则和约束来定义。这带来两个主要局限：(i) 不合语法的输入难以处理#box[#footnote[对于语法未覆盖的合法字符串，情况同样如此。]]；(ii) 当一个语法对某一输入产生多种分析时，语法本身没有内在的方式对竞争性的解答进行排序。

我们介绍 LFG-DOP（Bod & Kaplan 1998），这是一个将数据驱动剖析（Data-Oriented Parsing，DOP；Bod 1992, Sima'an 1997, Bod 1998）与 LFG 结合起来的混合模型，它允许概率树剖析，其生成能力超出上下文无关语法。我们说明这一工作如何促成了用 LFG 进行机器翻译（machine translation，MT）的 LFG-DOT 框架（Way 1999, 2001）。

大规模概率剖析通常需要大量标注训练数据。我们介绍为自动生成大规模 LFG 标注树库而开发的技术，这些树库提供了概率 LFG 剖析所需的训练数据。我们说明这项工作不仅应用于英语，还应用于其他若干语言，包括德语（Cahill et al. 2005, Rehbein & van Genabith 2009）、法语（Schluter 2011）、西班牙语（O'Donovan et al. 2005, Chrupała & van Genabith 2006）、汉语（Burke, Cahill, et al. 2004, Guo 2009）、日语（Oya & van Genabith 2007）和阿拉伯语（Tounsi et al. 2009a）。与之相关的一个工作领域是从这些 LFG 标注树库中自动抽取大规模词库资源（O'Donovan 2006）。尽管迄今为止尚未开展大规模 LFG-DOT 实验#box[#footnote[Bod (2000) 指出，Cormons (1999) “完成了第一个简单的 LFG-DOP 实验”。Bod & Kaplan (2003) 包含一项针对 DOP 基线的大规模 LFG-DOP 评估。Hearne (2005) 将这些实验扩展到 DOP，并证明使用改进的采样技术后，精确匹配指标取得了更高准确率。]]，但这些语法和语义形式（即次范畴化框架）恰恰是 LFG-DOT 构建模型所需要的。因此，我们勾画出开展此类实验所需要完成的工作。

最后，我们将这种半自动的词库与语法归纳方法与基于手工编写的 XLE 语法的方法进行比较。

#sec[LFG-DOP]

本节描述如何将 LFG 与数据驱动剖析（DOP）模型结合，从而创建一个更稳健的概率语言处理模型——LFG-DOP。在后续各节中，我们将说明 DOP 和 LFG-DOP 如何被用来构建强大而稳健的机器翻译模型。

#subsec[数据驱动剖析]

DOP 模型（Bod 1992, Sima'an 1997, Bod 1998）假定过去语言经验在感知和产出两方面都具有重要意义。DOP 更偏好基于表现（performance）的模型而非基于能力（competence）的语法，它舍弃抽象语法规则，转而采用基于大量先前出现过的语言片段的模型。此前未被覆盖的句子参照树库中已有的片段来处理，这些片段使用概率技术组合起来，以确定新片段最可能的分析。

一般的 DOP 架构规定了四个参数，具体模型据此实例化：

#glist-enum(
  [句子分析的良构表征的形式定义；],
  [把句子分析切分为若干片段的分解操作集合；],
  [为了推导新字符串的分析而重新组合这些片段的组合操作集合；],
  [概率模型的定义，它根据句子分析各成分的概率来指示该分析的可能性。]
)

DOP 模型通常为字符串指派表层短语结构（phrase-structure，PS）树（因此称为“Tree-DOP”，在 Bod (1992) 中称为“DOP1”）。然而，上下文无关模型的表达力不足以处理人类语言的所有方面。另一方面，已知 LFG 超出上下文无关语法，能够捕捉并表征表层结构之外的语言现象。#box[#footnote[注意，当 LFG 最初被提出时，乔姆斯基层级（Chomsky 1956）中何种语法类型能够处理人类语言是一个重要问题，但如今这一点似乎不那么受关注了。当然，这与乔姆斯基关于普遍语法（Chomsky 1981）的主张有关，但已有研究表明不同语言需要不同的语法类型；例如，荷兰语的交叉序列依存只能由上下文有关语法处理，而英语可以说是上下文无关的。值得注意的是，Futrell et al. (2016) 声称亚马逊语言皮拉罕语是有限状态的，因此乔姆斯基层级作为对人类语言的一般刻画似乎不再特别有帮助。尽管如此，LFG 超出上下文无关这一事实使其可以主张自己是一个足够一般的模型，能够处理像荷兰语这样的语言。还要注意，一个语法形式体系应当受到足够约束，以确保剖析能在多项式时间内完成。]]

#subsec[将 DOP 与 LFG 结合：LFG-DOP]

据此，Bod & Kaplan (1998) 用 LFG 的句法表征扩展了 DOP，创造出一个新的、更强大的语言处理混合模型——LFG-DOP，它增加了一层仅基于 LFG 的模型所不具备的稳健性。

LFG-DOP 使用与 Tree-DOP 相同的四个参数来定义。我们将在接下来几节中分别描述这些参数。

#subsubsec[LFG-DOP 中的表征]

LFG-DOP 的表征就是 LFG 传统上使用的表征：每个字符串都标注有一个 c-结构、一个 f-结构，以及二者之间的映射 #box[$phi$]。良构条件一如既往地只作用于 f-结构。

#subsubsec[LFG-DOP 中的分解]

由于现在我们处理的是结构对 #box[$⟨c, f⟩$]，DOP 的 Root 与 Frontier 分解操作需要加以调整，以明确规定哪些 c-结构节点与哪些 f-结构片段相链接，从而维持 c-结构与 f-结构对应的基本性质。由于 LFG 的 c-结构不过就是带标注的 PS 树，我们可以大体按照 Tree-DOP 的相同方式来进行。Root 删除所选节点之外的所有节点，并额外删除所有 #box[$phi$]-链接（非正式地说，即与某个 c-结构节点相链接的 f-结构部分），留下被删除的节点，以及所有不能从剩余节点经 #box[$phi$] 访问的 f-结构单元。Bod & Kaplan (1998) 将 #box[$phi$]-可访问性定义如下：

#block(width: 100%, above: 0.4em, below: 0.5em, inset: (left: 1.2em, right: 0.5em))[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
  #set text(size: 9.7pt, fill: luma(35))
  “一个 f-结构单元 #box[$f$] 可从节点 #box[$n$] 经 #box[$phi$] 访问，当且仅当 #box[$n$] 与 #box[$f$] 有 #box[$phi$]-链接（即 #box[$f = phi(n)$]），或者 #box[$f$] 包含在 #box[$phi(n)$] 之内（即存在一条从 #box[$phi(n)$] 通向 #box[$f$] 的属性链）。”（Bod & Kaplan 1998: 146）
]

例如，考虑 (1)：

#ex(1)[
  #grid(columns: (1fr, 1fr), column-gutter: 0.8em, align: horizon)[
    #ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 1.0, (
      [S: n#sub[1]],
      ([NP: n#sub[2]], [John]),
      ([VP: n#sub[3]], ([V: n#sub[4]], [swims]))
    )))
  ][
    #align(center)[
      #grid(columns: (auto, auto), column-gutter: 0.4em, align: horizon,
        fs(
          ("subj", $#grid(columns: (auto, auto), column-gutter: 0.25em, align: horizon,
            fs(("pred", "‘John’"), ("num", "sg")),
            text(size: 8.4pt)[f#sub[2]])$),
          ("pred", "‘swim〈(↑subj)〉’"),
          ("tense", "pres")
        ),
        text(size: 8.6pt)[f#sub[1] f#sub[3] f#sub[4]]
      )
    ]
  ]
]

#box[$phi$]-链接如 (2) 所示：

#ex(2)[
  #align(center)[
    $phi(n_1) = f_1, quad phi(n_2) = f_2, quad phi(n_3) = f_3, quad phi(n_4) = f_4, quad phi(n_1) = phi(n_3) = phi(n_4)$
  ]
]

#box[$phi$]-可访问性反映了这样一个直观观念：树中的节点只携带其所处树根节点允许访问的那些 f-结构元素的信息，正如 (1) 所示。注意，所有 f-结构单元都可从 S、VP 和 V 节点经 #box[$phi$] 访问，但 tense 以及顶层 pred（主动词 swim）不能从主语 NP 节点经 #box[$phi$] 访问。

Frontier 的操作与 Tree-DOP 相同：删除所选边缘节点的所有子树。它还删除这些被删节点的所有 #box[$phi$]-链接以及任何语义形式（例如 (1) 中的‘swim〈(↑subj)〉’），就像 (3) 中当 V:swims 节点被删除时那样：

#ex(3)[
  #grid(columns: (1fr, 1fr), column-gutter: 0.8em, align: horizon)[
    #ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 1.0, (
      [S: n#sub[1]],
      ([NP: n#sub[2]], [John]),
      [VP: n#sub[3]]
    )))
  ][
    #align(center)[
      #grid(columns: (auto, auto), column-gutter: 0.35em, align: horizon,
        fs(
          ("subj", $#grid(columns: (auto, auto), column-gutter: 0.25em, align: horizon,
            fs(("pred", "‘John’"), ("num", "sg")),
            text(size: 8.4pt)[f#sub[2]])$),
          ("tense", "pres")
        ),
        text(size: 8.6pt)[f#sub[1] f#sub[3]]
      )
    ]
  ]
]

这说明 Root 节点即使在子节点被删除之后仍能访问某些 f-结构特征。尽管 V:swims 节点在 c-结构树上被删除了，f-结构中只删除了语义形式‘swim〈(↑subj)〉’，而 tense 特征仍然保留。#box[#footnote[注意，在某些语言（如印地语）中可以看到主语—时态一致。因此，并不存在一条应当排除 (3) 这类片段的普遍原则。]]

然而，还可以进一步修剪 (3)，如 (4) 所示：

#ex(4)[
  #grid(columns: (1fr, 1fr), column-gutter: 0.8em, align: horizon)[
    #ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 1.0, (
      [S: n#sub[1]],
      ([NP: n#sub[2]], [John]),
      [VP: n#sub[3]]
    )))
  ][
    #align(center)[
      #grid(columns: (auto, auto), column-gutter: 0.35em, align: horizon,
        fs(
          ("subj", $#grid(columns: (auto, auto), column-gutter: 0.25em, align: horizon,
            fs(("pred", "‘John’"), ("num", "sg")),
            text(size: 8.4pt)[f#sub[2]])$)
        ),
        text(size: 8.6pt)[f#sub[1] f#sub[3]]
      )
    ]
  ]
]

这是对 (3) 中的 tense 特征施加第三种、也是新增的操作——Discard——而实现的。#box[#footnote[该函数为英语生成恰当的、没有主语—时态依存的片段；因此，我们预计英语树库中会出现更多像 (4) 这样的片段，而鉴于脚注 4 所指出的问题，印地语等语言中此类片段则会更少。]] Discard 操作通过自由删除 f-结构中任意组合的属性—值对来提供泛化片段（但那些与某个仍保留的 c-结构节点有 #box[$phi$]-链接的属性—值对，或受局部谓词支配（即必须出现）的属性—值对除外），从而大大增强了 LFG 的稳健性。它的引入还要求对句子相对于语料库的合语法性作出新定义：任何句子，只要它至少有一个推导，其片段仅由 Root 和 Frontier 而不由 Discard 产生，就是合语法的。Way (1999) 将片段划分为 Discard 片段和非 Discard 片段两个独立的袋子，以便“便于考虑合语法性”。Bod (2000) 在 Verbmobil 和 Homecentre 语料库上的实验表明，这对 LFG-DOP 同样有帮助，其结果优于 Bod & Kaplan (1998) 的原始模型。相比之下，Hearne & Sima'an (2004) 提出了一种改进的回退估计方法，其中非 Discard 片段会自然地受到偏好。

这里我们省略句子 John swims 的完整 LFG-DOP 树库（忽略 Discard 算子的影响），感兴趣的读者可参看 Way (2001: 114) 的图 4.1。不过，正如他一样，我们也指出：LFG-DOP 语料库中的每个 c-结构片段不一定与唯一的 f-结构片段相链接。由他的图 4.1，考虑 (5) 中的三个片段：

#ex(5)[
  #grid(columns: (1fr, 1fr, 1fr), column-gutter: 0.6em, align: center, row-gutter: 0.2em)[
    #ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 0.85, (
      [S],
      ([NP], [ ]),
      ([VP], ([V], [swims]))
    )))
  ][
    #ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 0.85, (
      [VP],
      ([V], [swims])
    )))
  ][
    #ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 0.85, ([V], [swims])))
  ]
]

由于 (2) 中的 #box[$phi(n_1) = phi(n_3) = phi(n_4)$] 之类的等式，这三个 c-结构片段都映射到 (6) 中的同一个 f-结构片段：

#ex(6)[
  #align(center)[
    #fs(
      ("subj", fs(("num", "sg"))),
      ("pred", "‘swim〈(↑subj)〉’"),
      ("tense", "pres")
    )
  ]
]

这个 f-结构表明，swims 是单数形式，因而要求单数主语。当然，完全准确地说，我们还应当加上 subj:pers:3 约束，以免 I swims 和 you swims 之类的字符串被视为合语法。

我们可以用 (7) 说明 Discard 在放松 swims 的 subj:num:sg 约束方面的作用：

#block(breakable: false)[
#ex(7)[
  #grid(columns: (1fr,), row-gutter: 0.55em, align: left,
    grid(columns: (auto, auto), column-gutter: 0.8em, align: horizon,
      ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 0.85, (
        [VP],
        ([V], [swims])
      ))),
      fs(
        ("subj", fs()),
        ("pred", "‘swim〈(↑subj)〉’"),
        ("tense", "pres")
      )
    ),
    grid(columns: (auto, auto), column-gutter: 0.8em, align: horizon,
      ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 0.85, (
        [VP],
        ([V], [swims])
      ))),
      fs(
        ("subj", fs()),
        ("pred", "‘swim〈(↑subj)〉’")
      )
    )
  )
]
]

据此，如果输入不合语法的字符串 The men swims，它可以借助这类泛化片段由 LFG-DOP 处理；但在 LFG 中，给定像 (6) 这样的 f-结构，它会被判为不合语法。注意，(7) 中最右侧的 f-结构已经施加了 Discard。

#subsubsec[LFG-DOP 中的组合]

LFG-DOP 中的组合也是一个两步操作。c-结构像 Tree-DOP 中那样通过最左替换进行组合，但须满足其节点相匹配。与这些节点对应的 f-结构随后递归地合一，所得的 f-结构再接受 LFG 的合语法性检查。

#subsubsec[LFG-DOP 的概率模型]

#box[$"CP"(f | "CS")$] 表示从竞争片段集合 CS 中选取片段 f 的概率。在 Tree-DOP 中，我们希望从树库中选取一棵树 t，而在 LFG-DOP 中，我们关心的是从语料库中选取一个 #box[$⟨c, f⟩$] 对。LFG-DOP 推导的概率与 Tree-DOP 相同，改变的只是推导本身。于是与 DOP 一样，LFG-DOP 推导 #box[$D = ⟨f_1, f_2, ..., f_n⟩$] 由一个随机分支过程产生，该过程在每一阶段从竞争采样集合 CS 中随机抽取，如 (8) 所示（参见 Bod & Kaplan 1998: 148 的例 (10)）：

#ex(8)[
  #align(center)[
    $P(⟨f_1, f_2, ... f_n⟩) = product_(i=1)^n "CP"(f_i | "CS"_i)$
  ]
]

这一竞争概率 #box[$"CP"(f | "CS")$] 用片段概率 #box[$P(f)$] 表达为 (9)（参见 Bod & Kaplan 1998: 148 的例 (11)）：

#ex(9)[
  #align(center)[
    $"CP"(f | "CS") = P(f) / (sum_(f′ in "CS") P(f′))$
  ]
]

把 (8) 和 (9) 结合起来，一个推导 #box[$f$] 的概率通过将组合成该片段的各个片段 #box[$f_i$] 的概率相乘来计算；这类似于 Tree-DOP 中推导的计算方式：区别在于 Tree-DOP 中只有树片段，而 LFG-DOP 中还有与树片段相关联的 f-结构片段。

在 Tree-DOP 中，除了 Root 和 Frontier 操作之外，没有其他良构性检查。然而 LFG 有若干合语法性条件，其中一些——至少 Completeness（完整性）检查——无法在随机过程中求值。因此，有效表征的概率只能通过在随机过程输出之后从表征集合中事后采样来定义。采样到有效表征的概率为 (10)（参见 Bod & Kaplan 1998: 148 的例 (12)）：

#ex(10)[
  #align(center)[
    $P(R | R "有效") = P(R) / (sum_(R′ "有效") P(R′))$
  ]
]

Bod & Kaplan (1998) 指出，(10) 会为有效表征指派概率，无论随机过程是否保证有效性。特定话语 u 的有效表征通过进一步的采样步骤得到，其概率由 (11) 给出（参见 Bod & Kaplan 1998: 148 的例 (13)）：

#ex(11)[
  #align(center)[
    $P(R | R "有效且生成" u) = P(R) / (sum_(R′ "有效且生成" u) P(R′))$
  ]
]

将 (10)–(11) 与计算 Tree-DOP 表征某一特定分析概率的相应公式相比，Way (2001) 观察到 LFG-DOP 公式中包含对有效结构的引用。在 Tree-DOP 中，除了根匹配标准之外没有其他有效性条件；而在 LFG-DOP 中，取决于所选的竞争集，可能存在若干个有效性条件。

出于篇幅原因省略细节，Bod & Kaplan (1998) 根据 LFG 合语法性检查在哪个阶段进行，给出了三种不同的竞争集，它们影响 LFG-DOP 的概率模型：

#glist-enum(
  [Tree-DOP 概率模型的直接扩展，其中片段的选择只取决于其 Root 节点（即 c-结构匹配范畴），而不取决于 LFG 的 Uniqueness、Completeness 或 Coherence 条件，这些条件离线执行。],
  [根节点必须匹配，并且若要组合两个 LFG 片段，它们的 f-结构必须可合一。该模型同时考虑 LFG 的 Uniqueness 条件（即每个属性只有一个值）和 Root 范畴。由于所产生的片段随推导路径不同而变化，必须在过程的每一步确定可合一性。],
  [在前两步之外，每一步还执行 LFG 的 Coherence 检查，确保 f-结构中出现的每个语法功能（subj、obj 等）都受某个 pred 支配。这意味着在该模型中，我们只处理与连贯且一致的 f-结构相对应的良构 c-结构，即满足 LFG Uniqueness 检查的结构，从而只允许在完全恰当的情况下进行合一。如我们已经指出的，LFG 的 Completeness 检查只能在所有其他有效性采样完成之后执行。]
)

现在让我们回到句子 John swims，展示 (1) 中 #box[$⟨c, f⟩$] 对的一种可能推导。一种直接的做法是通过 (12) 中的“o”算子，把 (3) 中的 #box[$⟨c, f⟩$] 片段与 (7) 中最左边的片段组合起来；我们将其完整列于 (12)：

#ex(12)[
  #scale(28%, reflow: true)[
  #grid(columns: (1fr, auto, 1fr), column-gutter: 0.55em, align: horizon)[
    #align(center)[
      #grid(columns: (auto, 1fr), column-gutter: 0.4em, align: horizon)[
        #ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 0.9, (
          [S: n#sub[1]],
          ([NP: n#sub[2]], [John]),
          [VP: n#sub[3]]
        )))
      ][
        #fs(
          ("subj", $#grid(columns: (auto, auto), column-gutter: 0.22em, align: horizon,
            fs(("pred", "‘John’"), ("num", "sg")),
            text(size: 8.0pt)[f#sub[2]])$),
          ("tense", "pres")
        )
      ]
      #v(0.2em)
      #text(size: 8.4pt)[f#sub[1] f#sub[3] f#sub[4]]
    ]
  ][
    #align(center)[
      #set par(first-line-indent: 0pt)
      #text(size: 13pt)[o]
    ]
  ][
    #align(center)[
      #grid(columns: (auto, 1fr), column-gutter: 0.4em, align: horizon)[
        #ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 0.9, (
          [VP: n#sub[3]],
          ([V: n#sub[4]], [swims])
        )))
      ][
        #fs(
          ("subj", fs()),
          ("pred", "‘swim〈(↑subj)〉’"),
          ("tense", "pres")
        )
      ]
      #v(0.2em)
      #text(size: 8.4pt)[f#sub[1] f#sub[3] f#sub[4]]
    ]
  ]
  ]
]

这是可能的，因为上层树中的 VP 节点是空位，所以下层的 VP 树可以替换这个节点。随后相应的 f-结构进行合一，得到 (1) 中的 #box[$⟨c, f⟩$] 片段。在这一 #box[$⟨c, f⟩$] 对的整个推导过程中，我们既满足了 DOP 的 Root 条件（只对同类范畴进行最左替换），也满足了 LFG 的 Uniqueness、Completeness 和 Coherence 合语法性条件。因此，(1) 中的结果结构是有效的。这等价于使用上面给出的第三种竞争集选项。

当然，还会有许多其他可能的推导对句子 John swims 的总概率作出贡献。注意，如果我们在线的执行 LFG 的合语法性检查，对非 Discard 片段的最左替换会缩小后续组合迭代的竞争集规模。例如在 (12) 中，在线执行 Uniqueness 条件（上述模型 2 或 3）会阻止任何除单数非及物 VP 之外的片段被替换到 VP 位置。而在 Tree-DOP 中，任何 VP 都可以被替换到这个节点。

#sec[LFG-DOT]

在本节中，我们证明来看 LFG-MT（Kaplan et al. 1989）和数据驱动翻译（Data-Oriented Translation，DOT；Poutsma 2000）这两个翻译模型的问题，可以通过 LFG-DOT 得到解决。#box[#footnote[Hearne (2005) 证明，用 DOT 可以构建规模相当可观的模型，其表现大大优于统计机器翻译（SMT）。Bod (2007) 包含的结果也表明相对于当时的 SMT 有类似改进，但当时针对的是真正大规模的模型。考虑到处理 DOP 模型所涉及的巨大时间和空间约束，值得注意的是，Bod 能够构建在超过 75 万对德英 Europarl 数据（Koehn 2005）上训练的 DOT 模型。]] 由于 Way (1999) 和 Way (2001) 提出的 LFG-DOT 模型基于 LFG-DOP，它们具有上一节所示的同样优势，只不过现在应用于翻译：

#glist-enum(
  [作为概率模型，LFG-DOT 能够克服仅基于 LFG 约束的 LFG-MT 所遇到的问题；],
  [通过借助 LFG 的 f-结构约束，LFG-DOT 能够克服仅基于树的 DOT 所遇到的问题。]
)

#subsec[LFG-MT]

基于 LFG 的翻译模型最早由 Kaplan et al. (1989) 提出。这一原始模型引入 #box[τ]-对应作为源 f-结构与目标 f-结构之间的映射。对于 swim，我们需要像 (13) 这样的转换词库条目来实现英语与法语之间的翻译：

#ex(13)[
  #grid(columns: (auto, 1fr), column-gutter: 0.8em, align: (left + top, left + top),
    [swim:],
    [#grid(columns: (auto,), row-gutter: 0.32em,
      [#box[$(tau arrow.t "pred") = "nager"$]],
      [#box[$(tau arrow.t "subj") = tau(arrow.t "subj")$]]
    )]
  )
]

作为一个直截了当的翻译示例，这个条目展示了两个事实：(i) 动词 swim 的翻译是 nager；(ii) swim 的主语的翻译是 nager 的主语。

这一模型非常优雅，使一些困难的翻译问题可以借助 LFG-MT 形式体系来处理。例如，具有不同语义形式的动词可以相对直接地处理。假设有 (14) 中的翻译实例：

#ex(14)[
  The student answers the question #h(0.4em)#box[$arrow.l.r.double.long$]#h(0.4em) L'étudiant répond à la question.
]

这一情形可以像 (15) 那样处理：

#ex(15)[
  #grid(columns: (auto, 1fr), column-gutter: 0.8em, align: (left + top, left + top),
    [answer:],
    [#grid(columns: (auto,), row-gutter: 0.32em,
      [#box[$(tau arrow.t "pred") = "répondre"$]],
      [#box[$(tau arrow.t "subj") = tau(arrow.t "subj")$]],
      [#box[$(tau arrow.t "obl obj") = tau(arrow.t "obj")$]]
    )]
  )
]

这说明 répondre 是 answer 对应的法语谓词，subj 的翻译是直接的，而 answer 的 obj 的翻译对应 répondre 的 obl obj。

Kaplan et al. (1989) 的 LFG-MT 模型也能正确处理 like–plaire 这种关系转换情形，如 (16) 所示：

#ex(16)[
  #grid(columns: (auto, 1fr), column-gutter: 0.8em, align: (left + top, left + top),
    [like:],
    [#grid(columns: (auto,), row-gutter: 0.32em,
      [#box[$(tau arrow.t "pred") = "plaire"$]],
      [#box[$(tau arrow.t "obl") = tau(arrow.t "subj")$]],
      [#box[$(tau arrow.t "subj") = tau(arrow.t "obj")$]]
    )]
  )
]

也就是说，like 的主语翻译为 plaire 的旁格论元，而 like 的宾语翻译为 plaire 的主语。

然而，一系列工作表明，尽管 Kaplan et al. (1989) 的 #box[τ]-等式大体上能够准确地连接那些互为翻译的源—目标元素，但在若干情况下，这种机制无法应付某些翻译情形，尤其是内嵌的中心词转换（embedded headswitching）示例以及附加语的正确翻译（参见 Arnold et al. 1990, Sadler & Thompson 1991, Way 2001）。#box[#footnote[为了让读者无需查阅原始文献就能大致了解第一个问题：LFG-MT 能够处理像 The baby just fell ⟷ Le bébé vient de tomber 这样“直截了当的”中心词转换示例。然而，当这类示例出现在内嵌小句中，如 I think that the baby just fell ⟷ Je pense que le bébé vient de tomber，就需要 ad hoc 的解决办法来避免目标 f-结构出现双重根，即两个 #box[τ]-等式导致不一致的解答，其中一部分 f-结构被要求同时填入两个不同的槽位。]]

值得注意的是，Kaplan & Wedekind (1993) 描述了一个更新版的 LFG-MT，它使用 Restriction（限制）概念，试图克服从平坦的句法 f-结构映射到层级语义 f-结构时的一些问题。然而，除了受到来自单语视角的批评（参见 Butt (1994) 以及乌尔都语的复合谓词）之外，Way (2001) 还证明这一新方法未能确保只产生正确的翻译；相反，它把从一组备选中选出正确翻译的工作留给了人类专家，而这些备选中许多是错误的。尽管这是对 Kaplan et al. (1989) 原始模型的改进，它作为一般翻译模型仍然可受批评。

大约同一时期提出的另一个解决方案是使用线性逻辑（van Genabith et al. 1998），但这会在转换词库中引入大量冗余，参见 Way (2001: 92–96)。

还要注意，在 LFG-DOT 被提出之后，以 LFG 为基础的机器翻译工作仍在继续。其中一个模型是 Riezler & Maxwell (2006) 的模型。注意他们的论文并不是与 LFG-MT 比较，而是与 SMT（Koehn et al. 2003）比较。注意他们添加了一个“片段语法”，“允许将标准语法范围之外的句子剖析为良构的片段”（第 251 页），但他们没有将其与 LFG-DOT 中由 Discard 生成的片段对袋子进行比较。这一工作由 Graham & van Genabith (2012) 扩展，他们将深层句法语言模型直接整合进解码器，而不是事后用来改进目标译文的合语法性。注意这两种方法都没有说明其模型如何处理任何传统的“困难”翻译情形。对于 Riezler & Maxwell (2006) 的方法，由于它基于转换规则——尽管是自动抽取的规则——它肯定会以与 LFG-MT 类似的方式失败。至于 Graham & van Genabith (2012) 的模型以及一般基于 SMT 的方法，系统设计者能否回答这类翻译现象如何处理的问题，令人怀疑，因为 SMT 并不是这样工作的。当然，可以设计包含这类“困难”情形的测试集，并检查翻译输出，但 SMT 系统按其本性而言，其可检视性远不如包含句法约束的系统；因此即使这些句子被正确翻译，也很难确切知道原因。当然，在今天最先进的神经模型下，这个问题更加严重；尽管可以获得更好的质量，但我们对系统内部究竟发生了什么了解得比以往任何时候都少。

#subsec[数据驱动翻译]

Poutsma (2000) 提出了两种基于树的翻译模型：DOT1 和 DOT2。这些模型按照与 DOP 和 LFG-DOP 相同的思路来制定，定义了所使用的表征、这些表征如何分解和重新组合，以及一个概率模型。

在 DOT 中，后者确定给定源字符串时目标翻译的可能性。所使用的表征是 PS 树；分解描述了如何从这些表征中抽取良构的子树对#box[#footnote[Way 2001 在其博士论文中引入标记 #box[γ]，用来指称连接 DOT 源语言和目标语言子树片段的函数。关于在 LFG-DOT 中使用 #box[γ] 函数的模型，参见第 3.3.2 节；关于如何从 (17) 这样的树对中抽取 (18) 中带 V 标记的片段这类链接子树，参见 Poutsma 2000: 第 2.1 节。]]；所用的组合算子是对匹配 Root 标签进行最左替换（以确保推导唯一）。

我们在 (17) 中为句子对 #box[$⟨"John swims", "Jan zwemt"⟩$] 展示 DOT 中的一个链接翻译对：#box[#footnote[这里我们把名字“翻译”过来，以表示翻译过程已经成功，而不是仅仅把源词作为未翻译的词汇外项目传递到目标一侧。]]

#ex(17)[
  #grid(columns: (1fr, 1fr), column-gutter: 1.4em, align: center)[
    #ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 0.9, (
      [S],
      ([NP], [John]),
      ([VP], ([V], [swims]))
    )))
  ][
    #ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 0.9, (
      [S],
      ([NP], [Jan]),
      ([VP], ([V], [zwemt]))
    )))
  ]
]

如果我们假定 (17) 中的句子片段在我们的 DOT 树库中未出现过，那么给定源句子 John swims 时，翻译 Jan zwemt 的一个推导可能是 (18)：

#block(breakable: false)[
#ex(18)[
  #grid(columns: (1fr, 1fr), column-gutter: 1.4em, align: center, row-gutter: 0.15em,
    ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 0.85, (
      [S],
      ([NP], [John]),
      ([VP], [V])
    ))),
    ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 0.85, (
      [S],
      ([NP], [Jan]),
      ([VP], [V])
    ))),
    grid.cell(colspan: 2, align(center)[#text(size: 13pt)[o]]),
    ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 0.85, (
      [V],
      [swims]
    ))),
    ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 0.85, (
      [V],
      [zwemt]
    )))
  )
]
]

Way (1999) 表明，DOT1 模型不能总是明确地把源语言结构的各个部分与目标结构中相应的正确部分关联起来，因此在源字符串和目标字符串词序不同的情况下会翻译失败（例如像 like ⇔ plaire 这样的关系转换情形——LFG-MT 能够处理它，参见 (16)——以及 Way et al. (1997) 中描述的许多其他“困难”翻译情形）。

DOT2 正是作为这些缺陷的后果而开发的，它通过不再把组合操作限制为两侧的最左替换而改进了 DOT1。凭借这一改变，DOT2 大体上克服了词序差异的情形。然而，Way (2001) 指出：

#block(width: 100%, above: 0.45em, below: 0.5em, inset: (left: 1.2em, right: 0.8em))[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
  #set text(size: 9.7pt, fill: luma(35))
  “这是以翻译过程中组合性的减少为代价的。鉴于在某些涉及复杂现象的翻译推导中起作用的片段数量很少，几乎整个链接句子对都必须存在，翻译才成为可能。此外，所生成的任何此类翻译相对于语料库而言概率都极小。最后，当然，纯粹基于 PS 树的翻译系统最终将无法处理某些语言现象。”（Way 2001: 190）
]

为了说明 DOT2 中的“组合性有限”问题，Way (2001) 举出 (19) 中的翻译对为例：#box[#footnote[鉴于还存在其他类似情形，例如 DE: Josef läuft zufällig ⇔ EN: Joseph happens to run，当这些情形组合起来时，DOT2 方法中的冗余确实会显现出问题，例如像 John likes to happen to swim（即约翰碰巧喜欢游泳，而不是事先计划）和 John happens to like to swim 这样的字符串。]]

#ex(19)[
  DE: Johannes schwimmt gerne #h(0.4em)#box[$arrow.l.r.double.long$]#h(0.4em) EN: John likes to swim.
]

从本质上说，VP 无法进一步分解；schwimmt 和 swim 并不翻译对等——一个是屈折形式，另一个是不定式形式——因此在它们的源—目标树对中，我们无法像原本希望的那样在 (20) 的片段对之间画出链接，以描述 (19) 中的基本翻译关系：

#ex(20)[
  #grid(columns: (1fr, 1fr), column-gutter: 1.2em, align: center)[
    #ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 0.85, (
      [VP],
      ([V], [ ]),
      ([Adv], [gerne])
    )))
  ][
    #ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 0.85, (
      [VP],
      ([V], [likes]),
      ([V′], ([V], [to]))
    )))
  ]
]

因此，尽管 DOT2 能够处理这类示例，而 DOT1 完全无法处理它们，但确切的 VP（这里是 likes to swim）必须事先存在于树库中。这是因为这些链接的 VP 对在 DOT2 中在德语和英语之间按非组合方式处理，而单语 VP 在 DOP 中则按组合方式处理。可以看出，DOT2 在这些情形下近似于一本翻译词典——因为 likes to 在英语中后面几乎可以接任何动词，而 gerne 在德语中几乎可以修饰任何动词——这显然不切实际，因此作为一般翻译模型可以不予考虑。

#subsec[结合 DOT 与 LFG-MT：两全其美]

Way (2001) 在其博士论文中提出了四种 LFG-DOT 模型，解决了所有这些“困难”情形：

#glist-enum(
  [模型 1：通过 #box[τ] 翻译；],
  [模型 2：通过 #box[τ] 与 #box[γ] 翻译；],
  [模型 3：通过 #box[γ] 并结合单语过滤翻译；],
  [模型 4：通过 #box[γ] 与“扩展转换”翻译。]
)

#subsubsec[LFG-DOT1]

Way (2001) 将这一模型描述为一个简单的线性模型，如 (21) 所示：

#ex(21)[
  #align(center)[#mtdiagram(tau: true, gamma: false)]
]

所需的不同组件是：

#glist(
  [一个源语言 LFG-DOP 模型；],
  [#box[τ] 映射；],
  [一个目标语言 LFG-DOP 模型。]
)

Way (2001: 193) 指出：“LFG-DOT1 包含两个单语 LFG-DOP 语言模型……因此 Discard 可以在源语言和目标语言两侧运行。这意味着 LFG-DOT1 能够处理不合语法或此前未被覆盖的输入，而 LFG-MT 根本无法处理这些输入。”尽管有这个优势，LFG-DOT1 不出所料地仍然遭受与 LFG-MT 相同的问题，因为它的翻译函数由同一个算子 #box[τ] 描述。

#subsubsec[LFG-DOT2]

鉴于 #box[τ] 是定义所有翻译问题的一个不充分的算子（例如参见脚注 7），Way (2001) 在其 LFG-DOT2 模型中同时使用 #box[γ] 和 #box[τ] 函数来描述翻译关系，其概要如 (22) 所示：

#ex(22)[
  #align(center)[#mtdiagram(tau: true, gamma: true)]
]

这显然比 LFG-DOT1 更复杂，需要：

#glist(
  [一个源语言 LFG-DOP 模型；],
  [#box[γ] 映射（即 DOT2 的翻译模型，参见脚注 8）；],
  [一个目标语言 LFG-DOP 模型；],
  [一个概率转换组件。]
)

Way (2001) 给出了在其 LFG-DOT2 模型中 #box[γ] 和 #box[τ] 函数可能协同工作的若干方式。他指出，使用 LFG-DOP 作为源语言和目标语言模型可以克服 Tree-DOP 和 LFG 二者的缺点，而加入 #box[τ] 则使某些“困难”情形（如关系转换）能够得到正确处理，这与 DOT1 模型不同。

此外，Way (2001) 指出 LFG-DOT2 比 LFG-MT 更稳健，因为 Discard 可以产生泛化片段，这些片段或许能够处理 LFG-MT 无法给出任何翻译的输入。

最终，由于 #box[τ] 映射并不总能产生所需的翻译，Way 在其 LFG-DOT3 和 LFG-DOT4 模型中舍弃了这一函数；接下来我们转向这两种模型。

#subsubsec[LFG-DOT3]

LFG-DOT3 完全依赖 #box[γ] 来表达翻译关系。LFG-DOT3 的架构如 (23) 所示：

#ex(23)[
  #align(center)[#mtdiagram(tau: false, gamma: true)]
]

Way (2001) 证明，与这里描述的其他模型不同，LFG-DOT3 中的内嵌中心词转换情形与非内嵌中心词转换情形以同样的方式处理，完全符合需要（参见脚注 7）。他还表明，LFG-DOT3 能够处理某些异常现象组合的情形，而这些情形对其他形式体系来说颇为棘手。然而，像 DOT2 一样（参见第 3.2 节），LFG-DOT3 也受到组合性有限问题的困扰。

#subsubsec[LFG-DOT4]

为了克服这一问题，Way (2001) 在 LFG-DOT4 的“扩展转换”阶段使用一种受限形式的 Discard，以恰当地泛化翻译关系。本质上，在 LFG-DOP（因而也在 LFG-DOT）中，由 Discard 生成的片段占据了概率空间中不合理的很大比例。据此，Way (1999) 提出把片段分成两个袋子：由 Root 和 Frontier 生成的片段，以及由 Discard 生成的片段。在 LFG-DOT4 中，Way (2001) 把概率空间的一小部分分配给通过第二次应用 Discard 产生的词元化翻译对。#box[#footnote[Way (2001: 112) 提出了缓解这一问题的另一种方法，即采用 Zaenen & Kaplan (1995) 的做法：与 Kaplan & Bresnan (1982) 对 LFG 的描述相比，这种做法减少了可能出现的 LFG-DOP 片段数量。在 Zaenen & Kaplan (1995) 中，词汇中心词只与语义形式有 #box[$phi$]-链接，而不与包含它们的 f-结构相链接，而其他原始特征值保持不链接。]]

回顾 (19) 中有问题的示例：如果用 Discard 放松时态约束，那么 (20) 中的 V 节点就可以链接起来；此前它们无法链接，因为德语中的 V 是限定动词，而英语中的 V 是不定式。据此，Way (2001: 190) 提出：“这一模型恰好按需要描述了翻译关系，并且还克服了 LFG-MT……以及 DOT 翻译模型的问题。”关于本章所涵盖各模型的比较优势和劣势的总结，见表 1。#box[#footnote[关于这些模型的更多细节参见 Way (2003)；关于一种基于 LFG-DOT3 但采用不同概率模型和片段化过程的替代 LFG-DOT 模型，参见 Hearne (2005)。]]

#tableblock(1, [本章所述机器翻译模型的优势与劣势比较], table(
  columns: (auto, auto, auto, auto, auto, auto),
  inset: 4pt,
  align: (left, center, center, center, center, center),
  stroke: 0.45pt + luma(150),
  table.header(
    [#th[模型]], [#th[不合语法输入]], [#th[词序]], [#th[内嵌中心词转换]], [#th[所有“困难”情形]], [#th[避免组合性有限]]
  ),
  [LFG-MT], [否], [是], [否], [否], [否],
  [DOT1], [是], [否], [否], [否], [否],
  [DOT2], [是], [是], [是], [否], [否],
  [LFG-DOT1], [是], [是], [否], [否], [否],
  [LFG-DOT2], [是], [是], [是], [否], [否],
  [LFG-DOT3], [是], [是], [是], [是], [否],
  [LFG-DOT4], [是], [是], [是], [是], [是],
))

#sec[从树库自动推导 f-结构]

本节讨论如何生成大规模 LFG-DOP 和 LFG-DOT 模型所需的资源。我们还解释从树推导 f-结构的两种不同方式。

#subsec[面向 LFG-DOP 与 LFG-DOT 的大规模资源]

LFG-DOP 需要大量单语标注数据（树库）才能剖析单语输入，LFG-DOT 则需要大量双语标注数据。在 LFG-DOP 和 LFG-DOT 开发之时，尚不存在这样的大规模 f-结构标注数据。成分树库已经问世多年，大规模手工编写的 LFG 语法也仅适用于少数几种语言。然而，这两者都无法提供支持 LFG-DOP 或 LFG-DOT 模型训练所需的输入。单独的成分树库无法提供所需语言学细节，而手工编写的语法也无法从（有时数量很大的）可能解答中选出最可能的剖析。

为解决这些不足，van Genabith, Way, et al. (1999b) 和 van Genabith, Sadler, et al. (1999) 提出了初步方法，以自动推导支持 LFG-DOP 和 LFG-DOT 模型训练所需的 LFG 树库资源，尽管这并不是这项工作的主要推动力。

最初，这项工作为英语生成了语法和词库，并由此催生了高性能的概率剖析器（见第 5 节）。后来，相关方法被用于为一系列其他语言抽取类似资源（参见第 6 节）。一旦这一总体方法在不同语言和树库上得到验证，就有可能勾画出一个研究项目，生成大规模 LFG-DOP 和 LFG-DOT 实验所需的资源。以 Europarl（Koehn 2005）这样的大规模平行语料库为例，我们需要：

#glist-enum(
  [剖析源语言侧和目标语言侧，为两种语言生成 c-结构树；],
  [对每一侧运行 f-结构标注算法；],
  [应用 Root 和 Frontier 操作，抽取各自独立的片段袋子。]
)

第 2 步之后，我们就得到语料库两侧所有句子的 #box[$⟨c, f⟩$] 结构对，因此可以通过在每一侧运行 Root 和 Frontier 操作来为源语言侧和目标语言侧分别构建 LFG-DOP 模型，并开始为新的单语输入生成 #box[$⟨c, f⟩$] 对。为了生成四种模型中更好的 LFG-DOT4 所需的资源，我们需要把第 1 步生成的每棵源语言树与同一步生成的每棵目标语言树对齐。幸运的是，Europarl 包含关于一种语言中的哪些句子映射到另一种语言中的哪些句子的信息，因此我们现在可以对两侧应用 Root 和 Frontier 操作，抽取所需的独立片段袋子，并开始翻译新的输入字符串。这一实验留待未来工作。

#subsec[直接转换与间接标注]

van Genabith, Way, et al. (1999b) 和 van Genabith, Sadler, et al. (1999) 的初步方法聚焦于从 PS 树推导 f-结构标注。其直觉是，当时已经有相当可靠的从输入句子自动生成树的工具，因此与从原始输入同时自动推导 c-结构和 f-结构相比，树标注加 f-结构推导的方法更容易扩展。

从树推导 f-结构有两种方式：直接转换或间接标注。直接方法递归地、破坏性地把树库树转换为 f-结构。间接方法只添加信息：用 f-结构标注（等式）标注树库树。随后这些标注被收集并传递给约束求解器，由求解器解出等式；如果等式一致，就输出一个 f-结构。

例 (24)–(26) 说明了间接方法：(24) 中树的所有节点都在 (25) 中用等式标注，这些等式被收集并解为 (26) 中的 f-结构。

#ex(24)[
  #ctreebox(above: 0.2em, below: 0.2em, ctree(spread: 0.82, (
    [S],
    ([NP-SBJ],
      ([NP], ([RB], [Not]), ([PDT], [all]), ([DT], [those])),
      ([SBAR],
        ([WHNP-3], ([WP], [who])),
        ([S],
          ([NP-SBJ], ([#text("-NONE-")], [#text("*T*-3")])),
          ([VP], ([VBD], [wrote]))
        )
      )
    ),
    ([VP],
      ([VBP], [oppose]),
      ([NP], ([DT], [the]), ([NNS], [changes]))
    )
  )))
]

#ex(25)[
  #block(width: 100%)[
    #set text(size: 7.3pt, font: ("Consolas", "Noto Sans SC"))
    #set par(first-line-indent: 0pt, justify: false, leading: 0.5em, spacing: 0.1em)
    #raw(block: true, lang: none, "(S
  (NP-SBJ[up-subj=down]
    (NP[up=down]
      (RB[down-elem=up:adjunct] Not[up-pred='not'])
      (PDT[up-spec:det=down] all[up-pred='all'])
      (DT[up=down] those[up-pred='those'])
    )
    (SBAR[up-relmod=down]
      (WHNP-3[up-topicrel=down,up-topicrel:index=3]
        (WP[up=down] who[up-pred=pro,up-pron_form='who'])
      )
      (S[up=down]
        (NP-SBJ[up-subj=down,up-subj=up:topicrel]
          (-NONE- *T*-3)
        )
        (VP[up=down]
          (VBD[up=down] wrote[up-pred='write',up-tense=past])
        )
      )
    )
  )
  (VP[up=down]
    (VBP[up=down] oppose[up-pred='oppose',up-tense=pres])
    (NP[up-obj=down]
      (DT[up-spec:det=down] the[up-pred='the'])
      (NNS[up=down] changes[up-pred='change', up-num=pl,up-pers=3])
    )
  )
  (. .)
)")
  ]
]

#ex(26)[
  #block(width: 100%)[
    #set text(size: 7.8pt, font: ("Consolas", "Noto Sans SC"))
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em, spacing: 0.1em)
    #raw(block: true, lang: none, "subj : adjunct : 1 : pred : not
spec : det : pred : all
pred : those
relmod : topicrel : index : 3
pred : pro
pron_form : who
subj : index : 3
pred : pro
pron_form : who
pred : write
tense : past
pred : oppose
tense : pres
obj : spec : det : pred : the
pred : change
num : pl
pers : 3")
  ]
]

自动识别 PS 树中 subj、obj 等功能语法范畴的最早方法很可能是 Lappin et al. (1989)。树中的节点与其对应的语法功能相链接。他们的动机是，作为一项机器翻译项目的一部分，生成一组基于语法功能的转换规则。

Sadler et al. (2000) 描述了一种基于正则表达式的间接自动标注方法。该方法涉及从树库片段中抽取上下文无关 PS 语法（CFG）。f-结构标注原则用与 CFG 规则匹配的正则表达式来陈述。通过把基于正则表达式的标注原则应用于抽取出的规则，并用这些带标注的规则重新匹配原始树，就可以为这些树生成 f-结构。标注原则的数量明显少于抽取出的 CFG 规则类型的数量，因为基于正则表达式的标注原则捕捉了语言学概括。

Frank (2000) 开发的用于自动为树标注 f-结构描述的、基于集合的扁平树描述重写方法，可以视为 Sadler et al. (2000) 基于正则表达式的方法的一般化。其思想是把每棵树翻译成一个扁平描述，使用树描述语言中的项（例如 lex、arc、phi 等）。随后，标注原则用采用重写系统的规则来定义，该系统最初是为基于转换的机器翻译架构开发的（Kay et al. 1994）。在某些情况下，这些原则可以按与顺序无关的方式应用，也可以按特定的级联顺序应用。这种方法的一个优势是可以考虑任意深度的树片段，而在基于正则表达式的方法中，树深度限于 1（即 CFG 规则）。

较早的方法在规模上局限于数百棵树量级的语料库。Cahill et al. (2002a) 描述了第一个大规模间接标注算法。该算法被扩展到包含数万棵树的语料库。该算法递归遍历 PS 树，并为每个节点标注 f-结构信息。McCarthy (2003) 和 Burke (2006) 继续在语言学覆盖范围方面扩展这一算法。算法本身是模块化的，把语言学数据与遍历算法分开。算法有两个阶段：(i) 生成包含未解决长距离依存（long-distance dependency，LDD）的“原生”（proto）f-结构；(ii) 利用树库中编码的踪迹（trace）信息，正确地把移位成分链接到其应在语义上得到解释的位置。给定带有 f-结构标注节点的 PS 树，使用一个基于 Gazdar & Mellish (1989) 所描述求解器的约束求解器，为树生成最终的 f-结构表征。这一系列工作产生了第一个把树库转换为 f-结构语料库的大规模算法。这是第 5 节所述基于该语料库的剖析工作的先决条件。

与 LFG 工作大致同时期，还出现了为 TAG（Xia 1999）、HPSG（Miyao et al. 2003）和 CCG（Hockenmaier & Steedman 2002）自动获取宽覆盖语法的类似努力。

#sec[使用 LFG 的概率剖析与词库归纳]

随着大规模 f-结构标注树库的出现，现在可以训练概率 LFG 剖析器了。

Cahill et al. (2002b) 最初的剖析实验在 Penn Treebank（Marcus et al. 1994）上进行。他们比较了两种主要方法：

#glist-enum(
  [用标准的 CFG 剖析器剖析，然后自动标注所得树（流水线架构）；],
  [自动为大规模语料库中树的节点标注 f-结构信息，并在此基础上训练概率剖析器（集成架构）。]
)

两种方法都产出了节点标签包含 f-结构标注的 c-结构。随后这些 f-结构标注被收集并求解，生成最终的 f-结构。最初的剖析器生成所谓的“原生”f-结构，其中不包含任何 LDD 消解。应当指出，由于这些技术是概率性的，因此也可以直接产生一组 n-best 树（因而也是 n-best f-结构）。这对于手工编写的语法来说是不可能的：后者为给定句子输出所有可能的 f-结构解答，却没有任何排序方式。不过，Riezler et al. (2002) 表明，对此类剖析器的输出进行事后排序是可行的。

在 Cahill (2004) 和 Cahill et al. (2004) 中，原始算法增加了额外功能，以支持 LDD 消解。这产生了更完整的 f-结构。算法有两个主要组件：(i) 一组可能的功能不确定性路径；(ii) 一个次范畴化词库。

为了获得可能的功能不确定性路径集合，他们从自动推导出的 Penn Treebank f-结构中抽取了共指成分之间所有观察到的路径。这些路径被赋予概率。O'Donovan et al. (2004) 和 O'Donovan (2006) 描述了一种从 Penn Treebank 自动获取大规模次范畴化词库的方法。这依赖于这样一个直觉：如果树库最初转换为 f-结构的过程质量足够高，那么所有谓词的词库条目都可以被逆向工程出来（van Genabith, Way, et al. 1999a）。框架并非预先定义，但自动获取的框架充分反映了源数据结构中的 LDD，区分主动框架与被动框架，并且每个框架都关联有条件的概率。

给定一组语义形式 #box[$s$] 及其概率 #box[$P(s | l)$]（其中 #box[$l$] 是词元）、一组路径 #box[$p$] 及其概率 #box[$P(p | t)$]（其中 #box[$t$] 是 topic、topicrel 或 focus 之一）以及一个 f-结构 #box[$f$]，消解 LDD 的算法核心是递归遍历 #box[$f$]，以确定共指成分最可能的位置。

随着时间推移，对两种剖析方法所产生的 f-结构，曾在若干语料库上进行了评估：DCU-105 语料库（Cahill et al. 2002a）、自动转换的 Penn Treebank 第 23 节、PARC 700 语料库（King et al. 2003）以及 CBS 500（Carroll et al. 1998）。f-结构被转换为依存三元组格式，并与金标准三元组比较，以精确率、召回率和 f-值给出结果。结果显示，与当时可用的其他“深层”剖析器相比，达到了最先进水平。Cahill, Burke, O'Donovan, et al. (2008) 总结了一大组剖析器比较，并表明上述自动过程产生的 f-结构能够优于两个手工编写的剖析器：RASP（Carroll & Briscoe 2004）以及运行在 XLE 上的英语 ParGram LFG（Riezler et al. 2002）。Rimell et al. (2009) 在一个专门由仅含 LDD 的句子组成的语料库上比较了若干“深层”剖析器。他们发现，在这组困难句子上，HPSG 和 CCG 剖析器的表现优于 DCU LFG 剖析器。

#sec[多语言概率 LFG 归纳]

为英语开发的方法是与语言无关的。给定一个足够大且足够详细的树库，理论上可以遵循同一框架为其他语言生成剖析器和词库。事实上，鉴于其他一些语言也存在可比的树库，随之出现了大量相关工作。

Cahill et al. (2003) 首次尝试将这一方法用于德语，使用的是 TiGer Treebank（Brants et al. 2002）。该树库与 Penn Treebank 的不同之处在于，它把剖析编码为允许交叉边的带标签图。在 Cahill et al. (2003) 中，这些图首先被转换为类似于 Penn Treebank 中的树，并加入踪迹信息以解释移位成分。随后开发了一组规则，自动把 f-结构等式指派给树中的节点，并使用 Cahill et al. (2002b) 中描述的相同技术，自动获取第一个大规模德语概率 LFG。

我们在 (27) 中给出 TiGer 树库中的一个示例图，对应德语句子“Geschäftemachen ist seine Welt und nicht die Politik”（“做生意是他的世界，而不是政治”）。

#ex(27)[
  #align(center)[
    #canvas(length: 1cm, {
      let bnode(x, y, lbl) = draw.content((x, y), box(stroke: 0.5pt, fill: luma(225), inset: (x: 3.2pt, y: 1pt), text(size: 7.4pt, lbl)))
      let onode(x, y, lbl) = draw.content((x, y), box(stroke: 0.55pt, fill: white, radius: 3pt, inset: (x: 4pt, y: 1pt), text(size: 7.4pt, lbl)))
      let term(x, word, gloss, pos) = {
        draw.content((x, 0.92), text(size: 7.2pt, word))
        draw.content((x, 0.52), text(size: 6.5pt, gloss))
        draw.content((x, 0.14), text(size: 6.3pt, pos))
      }
      let ln(x1, y1, x2, y2) = draw.line((x1, y1), (x2, y2), stroke: 0.5pt + luma(35))
      // 末端词与标注位置
      let xs = (0.35, 1.75, 4.0, 5.45, 7.0, 8.65, 10.25, 11.75, 13.1, 14.1, 14.75)
      term(xs.at(0), "“", "", "$(")
      term(xs.at(1), "Geschäftemachen", "做生意", "NN")
      term(xs.at(2), "ist", "是", "VAFIN")
      term(xs.at(3), "seine", "他的", "PPOSAT")
      term(xs.at(4), "Welt", "世界", "NN")
      term(xs.at(5), "und", "和", "KON")
      term(xs.at(6), "nicht", "不", "PTKNEG")
      term(xs.at(7), "die", "这", "ART")
      term(xs.at(8), "Politik", "政治", "NN")
      term(xs.at(9), ".", ".", "$.")
      term(xs.at(10), "”", "", "")
      // 树的边（先画线，再画节点）
      ln(7.6, 4.68, 7.6, 4.45)
      ln(3.9, 4.45, 7.85, 4.45)
      ln(3.9, 4.45, 3.9, 4.24)
      ln(6.2, 4.45, 6.2, 4.24)
      ln(7.85, 4.45, 7.85, 4.24)
      ln(3.9, 3.98, 4.0, 1.12)
      ln(6.2, 3.98, 6.2, 2.2)
      ln(7.85, 3.98, 7.85, 3.52)
      ln(7.85, 3.18, 7.85, 3.02)
      ln(1.75, 3.02, 12.25, 3.02)
      ln(1.75, 3.02, 1.75, 2.82)
      ln(8.65, 3.02, 8.65, 2.82)
      ln(12.25, 3.02, 12.25, 2.82)
      ln(1.75, 2.48, 1.75, 1.12)
      ln(8.65, 2.48, 8.65, 1.12)
      ln(6.2, 1.82, 6.2, 1.68)
      ln(5.45, 1.68, 7.0, 1.68)
      ln(5.45, 1.68, 5.45, 1.52)
      ln(7.0, 1.68, 7.0, 1.52)
      ln(5.45, 1.18, 5.45, 1.12)
      ln(7.0, 1.18, 7.0, 1.12)
      ln(12.25, 2.48, 12.25, 2.2)
      ln(12.25, 1.82, 12.25, 1.68)
      ln(10.25, 1.68, 13.1, 1.68)
      ln(10.25, 1.68, 10.25, 1.52)
      ln(11.75, 1.68, 11.75, 1.52)
      ln(13.1, 1.68, 13.1, 1.52)
      ln(10.25, 1.18, 10.25, 1.12)
      ln(11.75, 1.18, 11.74, 1.12)
      ln(13.1, 1.18, 13.1, 1.12)
      // 节点
      onode(7.6, 4.85, "S")
      bnode(3.9, 4.11, "HD")
      bnode(6.2, 4.11, "PD")
      bnode(7.85, 4.11, "SB")
      onode(7.85, 3.35, "CNP")
      bnode(1.75, 2.65, "CJ")
      bnode(8.65, 2.65, "CD")
      bnode(12.25, 2.65, "CJ")
      onode(6.2, 2.0, "NP")
      onode(12.25, 2.0, "NP")
      bnode(5.45, 1.35, "NK")
      bnode(7.0, 1.35, "NK")
      bnode(10.25, 1.35, "NG")
      bnode(11.75, 1.35, "NK")
      bnode(13.1, 1.35, "NK")
      // 整句译文
      draw.content((7.6, -0.35), text(size: 8pt, "‘做生意是他的世界，而不是政治。’"))
    })
  ]
]

在 (28) 中，(27) 中的图首先被自动转换为带有踪迹和共指标引的 PS 树，用表明相链接的元素，这类似于英语 Penn-II 树库中这类信息的编码方式。

#ex(28)[
  #ctreebox(above: 0.2em, below: 0.2em, scale(70%, reflow: true, ctree(spread: 0.72, (
    [TOP],
    ([#text("$*LRB*")], ["“"]),
    ([S],
      ([CNP-SB],
        ([NN-CJ], [Geschäftemachen]),
        ([#text("*T1*-CD")], [-#text("-")]),
        ([#text("*T2*-CJ")], [-#text("-")])
      ),
      ([VAFIN-HD], [ist]),
      ([NP-PD],
        ([PPOSAT-NK], [seine]),
        ([NN-NK], [Welt])
      ),
      ([#text("KON-*T1*")], [und]),
      ([#text("NP-*T2*")],
        ([PTKNEG-NG], [nicht]),
        ([ART-NK], [die]),
        ([NN-NK], [Politik])
      )
    ),
    ([#text("$.")], [.])
  ))))
]

在 (29) 中，(28) 中的树随后用 f-结构等式标注。标注算法在很大程度上依赖于树节点标签中的功能成分（例如 sb 表示主语）。

#ex(29)[
  #ctreebox(above: 0.2em, below: 0.2em, scale(72%, reflow: true, ctree(spread: 0.7, (
    [TOP],
    ([#text("$*LRB*")], ["“"]),
    ([S],
      ([#ann([CNP-SB], [↑subj=↓])],
        ([#ann([NN-CJ], [↓∈(↑conj])], [Geschäftemachen]),
        ([#text("*T1*-CD")], [-#text("-")]),
        ([#text("*T2*-CJ")], [-#text("-")])
      ),
      ([#ann([VAFIN-HD], [↑=↓])], [ist]),
      ([#ann([NP-PD], [↑xcomp.pred=↓])],
        ([#ann([PPOSAT-NK], [↑spec:poss=↓])], [seine]),
        ([#ann([NN-NK], [↑=↓])], [Welt])
      ),
      ([#ann([#text("KON-*T1*")], [↑subj=↓])], [und]),
      ([#ann([#text("NP-*T2*")], [↓∈↑subj:conj])],
        ([#ann([PTKNEG-NG], [↓∈↑adjunct])], [nicht]),
        ([#ann([ART-NK], [↑spec:det=↓])], [die]),
        ([#ann([NN-NK], [UP=↓])], [Politik])
      )
    ),
    ([#text("$.")], [.])
  ))))
]

最后，将 (25) 中的等式收集起来，并通过约束求解器生成 (30) 中的 f-结构，所用程序与英语相同。

#ex(30)[
  #align(center)[
    #scale(84%, fs(
      ("XCOMP.PRED", fs(
        ("SPEC", fs(("POSS", fs(("PRED", "PRO"))))),
        ("PRED", "WELT")
      )),
      ("SUBJ", fs(
        ("CONJ", fset(
          fs(("PRED", "GESCHÄFTEMACHEN")),
          fs(
            ("PRED", "POLITIK"),
            ("SPEC", fs(("DET", fs(("PRED", "DIE"))))),
            ("ADJUNCT", fset(fs(("PRED", "NICHT"))))
          )
        )),
        ("COORD-FORM", "UND")
      )),
      ("PRED", "IST")
    ))
  ]
]

Rehbein & van Genabith (2009) 继续了这一工作，并探讨了树库设计对技术成败的影响。他们比较了从 TiGer 和 TüBa-D/Z（Telljohann et al. 2006）二者中抽取概率 LFG 的结果，发现：(1) 从德语这种（半）自由词序语言中自动归纳语言学资源，比从英语这种更具构型性的语言中要困难得多；(2) 树库编码方式会对自动 f-结构标注方法的成败产生显著影响。Rehbein & van Genabith (2009) 发现，TiGer 树库对语言结构的编码更适合自动归纳 LFG 资源，因为按照 TüBa-D/Z 中编码的方式来学习语法功能关系更加困难。

对于汉语，Burke, Lam, et al. (2004) 首次把这一方法应用于 Penn Chinese Treebank（Xue et al. 2002）。我们在 (31) 中给出该树库中的一棵示例树。

#ex(31)[
  #ctreebox(above: 0.2em, below: 0.2em, ctree(spread: 0.85, (
    [IP-HLN],
    ([NP-PN-SBJ], ([NR], [江泽民]), ([NR], [李鹏])),
    ([VP],
      ([VV], [电唁]),
      ([NP-OBJ],
        ([NP-PN], ([NR], [尼克松])),
        ([NP], ([NN], [逝世]))
      )
    )
  )))
]

随后 (31) 中树的每个节点都用 f-结构等式标注，并推导出 (32) 中的 f-结构。

#ex(32)[
  #block(width: 100%)[
    #set text(size: 7.6pt, font: ("Consolas", "Noto Sans SC"))
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em, spacing: 0.1em)
    #raw(block: true, lang: none, "subj :
  coord_form : null
  coord :
    1 :
      pred : '江泽民'
      pers : 3
      noun_type : proper
      gloss : ‘Jiang_Zemin’
    2 :
      pred : '李鹏'
      pers : 3
      noun_type : proper
      gloss : ‘Li_Peng’
  pred : '电唁'
  gloss : condole_by_a_telegram
  obj :
  adjunct : 3 :
    pred : '尼克松'
    pers : 3
    noun_type : proper
    gloss : ‘Nixon’
    pred : '逝世'
    pers : 3
    noun_type : common
    gloss : ‘bereavement’
“江泽民李鹏电唁尼克松逝世”
“Jiang Zemin and Li Peng condoled the bereavement of Nixon by a
telegram.”")
  ]
]

Guo et al. (2007) 和 Guo (2009) 在所得 LFG 资源的覆盖范围、稳健性、质量和细粒度方面扩展了这一工作。他们提出了一种更通用的两阶段标注架构，避免了基于 PS 标注的方法的一些局限。他们认为这种方法可能更适合构型性较低的语言。该算法通过中间依存结构把树转换为 f-结构。

在 (33) 中，我们展示了一个示例：首先从树中抽取谓词信息，然后用一组更简单的基于功能的标注把中间结构转换为 f-结构。这种方法的优势在于它保证产生单个连通的 f-结构，并且简化了考虑 LDD 的过程。

#ex(33)[
  #align(center)[
    #canvas(length: 1cm, {
      let lbl(x, y, body, size: 8.0pt) = draw.content((x, y), text(size: size, body))
      let edge(x1, y1, x2, y2) = draw.line((x1, y1), (x2, y2), stroke: 0.55pt + luma(30))
      let dasharrow(x1, y1, x2, y2) = draw.line((x1, y1), (x2, y2),
        stroke: (paint: luma(80), thickness: 0.5pt, dash: "dashed"),
        mark: (end: ">", fill: luma(25), scale: 0.5))
      // 顶层 c-结构
      edge(5.4, 4.2, 2.4, 3.75)
      edge(5.4, 4.2, 4.4, 3.75)
      edge(5.4, 4.2, 6.6, 3.75)
      edge(5.4, 4.2, 9.4, 3.75)
      edge(2.4, 3.35, 1.7, 2.90)
      edge(2.4, 3.35, 3.1, 2.90)
      edge(4.4, 3.35, 4.4, 2.90)
      edge(6.6, 3.35, 5.9, 2.90)
      edge(6.6, 3.35, 7.3, 2.90)
      edge(9.4, 3.35, 9.4, 2.90)
      edge(1.7, 2.50, 1.7, 2.10)
      edge(3.1, 2.50, 3.1, 2.10)
      edge(4.4, 2.50, 4.4, 2.10)
      edge(5.9, 2.50, 5.9, 2.10)
      edge(7.3, 2.50, 7.3, 2.10)
      edge(9.4, 2.50, 9.4, 2.10)
      // 虚线箭头
      dasharrow(9.65, 3.65, 5.65, 4.36)
      dasharrow(3.25, 2.85, 2.62, 3.55)
      dasharrow(4.55, 2.85, 4.55, 3.55)
      dasharrow(7.45, 2.85, 6.75, 3.55)
      dasharrow(9.55, 2.85, 9.55, 3.55)
      // 节点与叶子
      lbl(5.4, 4.4, [IP])
      lbl(2.4, 3.55, [NP-TMP])
      lbl(4.4, 3.55, [NP-TPC])
      lbl(6.6, 3.55, [NP-SBJ])
      lbl(9.4, 3.55, [VP])
      lbl(1.7, 2.70, [NT])
      lbl(3.1, 2.70, [NT])
      lbl(4.4, 2.70, [PN])
      lbl(5.9, 2.70, [NN])
      lbl(7.3, 2.70, [NN])
      lbl(9.4, 2.70, [VA])
      lbl(1.7, 1.90, [过去])
      lbl(3.1, 1.90, [五年])
      lbl(4.4, 1.90, [广西])
      lbl(5.9, 1.90, [经济])
      lbl(7.3, 1.90, [发展])
      lbl(9.4, 1.90, [迅速])
      lbl(1.7, 1.45, [过去时], size: 6.8pt)
      lbl(3.1, 1.45, [五年], size: 6.8pt)
      lbl(4.4, 1.45, [广西], size: 6.8pt)
      lbl(5.9, 1.45, [经济], size: 6.8pt)
      lbl(7.3, 1.45, [发展], size: 6.8pt)
      lbl(9.4, 1.45, [迅速], size: 6.8pt)
    })
  ]
  #v(0.25em)
  #grid(columns: (1fr, 1fr), column-gutter: 1.4em, align: top)[
    #align(center)[
      #ctreebox(above: 0.1em, below: 0.35em, ctree(spread: 0.85, (
        [IP:VA:迅速],
        ([NP:NT:五年], ([NT], [过去])),
        ([NP:PN:广西]),
        ([NP:NN:发展], ([NN], [经济]))
      )))
      #text(size: 8.6pt)[（I）谓词抽取]
    ]
  ][
    #align(center)[
      #fs(
        ("PRED", "‘迅速’"),
        ("ADJUNCT", fset(fs(
          ("PRED", "‘五年’"),
          ("ADJUNCT", fset(fs(("PRED", "‘过去’"))))
        ))),
        ("TOPIC", fs(("PRED", "‘广西’"))),
        ("SUBJ", fs(
          ("PRED", "‘发展’"),
          ("ADJUNCT", fset(fs(("PRED", "‘经济’"))))
        ))
      )
      #v(0.15em)
      #text(size: 8.6pt)[（II）功能标注]
    ]
  ]
]

O'Donovan et al. (2005) 提出了把原始方法改编用于西班牙语，使用的是 CAST3LB 树库（Civit 2003）。我们在 (34) 中给出 CAST3LB 树库中的一个示例。

#ex(34)[
  #ctreebox(above: 0.2em, below: 0.2em, ctree(spread: 0.78, (
    [S],
    ([sn-SUJ],
      ([espec], ([da0ms0], leaf([el], [the]))),
      ([grup.nom],
        ([ncms000], leaf([recurso], [recourse])),
        ([sp],
          ([prep], ([spss00], leaf([de], [of]))),
          ([sn],
            ([espec], ([da-fs0], leaf([la], [the]))),
            ([grup.nom], ([ncfs000], leaf([amnestía], [amnesty])))
          )
        )
      )
    ),
    ([gv],
      ([vaip3s0], leaf([ha], [has])),
      ([vsp00sm], leaf([sido], [been])),
      ([vmp00sf], leaf([exigido], [demanded]))
    )
  )))
]

随后 (34) 中的树用等式标注，如 (35) 所示。然后这些等式被解为 (36) 中的 f-结构。

#ex(35)[
  #ctreebox(above: 0.2em, below: 0.2em, scale(72%, reflow: true, ctree(spread: 0.72, (
    [S],
    ([#ann([sn-SUJ], [↑subj=↓])],
      ([#ann([espec], [(↑spec det)=↓])], ([#ann([da0ms0], [↑=↓])], leaf([el], [the]))),
      ([#ann([grup.nom], [↑=↓])],
        ([#ann([ncms000], [↑=↓])], leaf([recurso], [recourse])),
        ([#ann([sp], [↓∈(↑adj)])],
          ([#ann([prep], [↑=↓])], ([#ann([spss00], [↑=↓])], leaf([de], [of]))),
          ([#ann([sn], [↑obj=↓])],
            ([#ann([espec], [(↑spec det)=↓])], ([#ann([da-fs0], [↑=↓])], leaf([la], [the]))),
            ([#ann([grup.nom], [↑=↓])],
              ([#ann([ncfs000], [↑=↓])], leaf([amnestía], [amnesty])))
          )
        )
      )
    ),
    ([#ann([gv], [↑=↓])],
      ([#ann([vaip3s0], [↑perfect=+])], leaf([ha], [has])),
      ([#ann([vsp00sm], [↑passive=+])], leaf([sido], [been])),
      ([#ann([vmp00sf], [↑=↓])], leaf([exigido], [demanded]))
    )
  ))))
]

#ex(36)[
  #align(center)[
    #fs(
      ("PRED", "‘exigir’"),
      ("perfect", "+"),
      ("passive", "+"),
      ("tense", "present"),
      ("SUBJ", fs(
        ("SPEC", fs(("DET", fs(
          ("PRED", "‘el’"), ("num", "sing"), ("gend", "masc")
        )))),
        ("PRED", "‘recurso’"),
        ("num", "sing"),
        ("gend", "masc"),
        ("ADJ", fset(fs(
          ("PRED", "‘de’"),
          ("OBJ", fs(
            ("SPEC", fs(("DET", fs(
              ("PRED", "‘el’"), ("num", "sing"), ("gend", "fem")
            )))),
            ("PRED", "‘amnestía’"),
            ("num", "sing"),
            ("gend", "fem")
          ))
        )))
      ))
    )
  ]
]

Chrupała & van Genabith (2006) 扩展了这一工作，处理了三个主要问题：(i) 已有标准 LFG 分析的新构式（例如 clitic doubling 和无主语结构）；(ii) 尚无 LFG 分析的新构式（例如西班牙语中的迂说构式，见图 1）；(iii) 先前方法由于树库和语言特定假设而造成的一些局限，这些假设对西班牙语和 CAST3LB 树库并不成立。与 Guo et al. (2007) 和 Rehbein & van Genabith (2009) 在其改编工作中所发现的情况类似，原始方法假定功能信息可以容易地从树配置推导出来，但对许多语言而言这并非事实。因此，剖析器输出中的功能标签对于这些标注算法的成功至关重要。结果，Chrupała & van Genabith (2006) 提出了一种改进的剖析树功能标注方法，不仅适用于西班牙语，也适用于英语。这是开发基于 CAST3LB 树库的概率西班牙语 LFG 剖析器的重要一步。

#figblock(1, [Chrupała & van Genabith (2006) 中概述的迂说构式处理方式], [
  #align(center)[
    #canvas(length: 1cm, {
      let lbl(x, y, body, size: 7.8pt) = draw.content((x, y), text(size: size, body))
      let edge(x1, y1, x2, y2) = draw.line((x1, y1), (x2, y2), stroke: 0.5pt + luma(40))
      let tri(px, py, x, y, w) = {
        edge(px, py, x, y + 0.6)
        draw.line((x, y + 0.6), (x - w/2, y), stroke: 0.5pt + luma(40))
        draw.line((x, y + 0.6), (x + w/2, y), stroke: 0.5pt + luma(40))
        draw.line((x - w/2, y), (x + w/2, y), stroke: 0.5pt + luma(40))
      }
      // 树节点
      lbl(5.0, 5.4, [S], size: 8.6pt)
      lbl(1.9, 4.7, [sn-SUJ])
      lbl(5.2, 4.7, [gv])
      lbl(9.2, 4.7, [S-CD])
      // S 到三个女儿
      edge(5.0, 5.25, 1.9, 4.92)
      edge(5.0, 5.25, 5.2, 4.92)
      edge(5.0, 5.25, 9.2, 4.92)
      // sn-SUJ 三角形
      tri(1.9, 4.52, 1.9, 3.55, 3.2)
      lbl(1.9, 3.15, [El hombre], size: 7.4pt)
      lbl(1.9, 2.75, [那个男人], size: 7.2pt)
      // gv 下级
      lbl(4.35, 4.0, [vm])
      lbl(6.2, 4.0, [inf])
      edge(5.2, 4.52, 4.35, 4.16)
      edge(5.2, 4.52, 6.2, 4.16)
      lbl(4.35, 3.35, [debió], size: 7.4pt)
      lbl(4.35, 2.97, [必须-过去时], size: 6.8pt)
      edge(4.35, 3.82, 4.35, 3.56)
      lbl(6.2, 3.35, [vm])
      edge(6.2, 3.82, 6.2, 3.56)
      lbl(5.5, 2.75, [acabar], size: 7.4pt)
      lbl(5.5, 2.38, [最终], size: 7.0pt)
      lbl(7.1, 2.75, [gerund], size: 7.4pt)
      edge(6.2, 3.18, 5.5, 2.94)
      edge(6.2, 3.18, 7.1, 2.94)
      lbl(7.1, 2.15, [vm], size: 7.6pt)
      edge(7.1, 2.55, 7.1, 2.3)
      lbl(7.1, 1.55, [creyendo], size: 7.4pt)
      lbl(7.1, 1.17, [相信], size: 7.0pt)
      edge(7.1, 1.95, 7.1, 1.75)
      // S-CD 三角形
      tri(9.2, 4.52, 9.2, 3.55, 3.0)
      lbl(9.2, 3.15, [que la vecina...], size: 7.2pt)
      lbl(9.2, 2.75, [那位邻居……], size: 7.0pt)
    })
  ]
  #v(0.25em)
  #align(center)[
    #fs(
      ("SUBJ", [#box(stroke: 0.5pt, inset: 1pt)[1] #h(0.25em) #text("“EL HOMBRE”")]),
      ("PRED", "‘DEBER’"),
      ("TENSE", "PAST"),
      ("LIGHT", "+"),
      ("XCOMP", fs(
        ("SUBJ", [#box(stroke: 0.5pt, inset: 1pt)[1]]),
        ("PRED", "‘ACABAR’"),
        ("LIGHT", "+"),
        ("XCOMP", fs(
          ("SUBJ", [#box(stroke: 0.5pt, inset: 1pt)[1]]),
          ("PRED", "‘CREER’"),
          ("LIGHT", "-"),
          ("COMP", [#text("[“QUE LA VECINA...”]")])
        ))
      ))
    )
  ]
])

对于法语，当时没有现成可用的合适树库。因此，Schluter & van Genabith (2007) 首先修改了 Paris 7 Treebank（Abeillé et al. 2004），因为它在格式上最接近所需。原始树库的一个子集被转换，得到一个更精简、更连贯的树库，其中有若干结构经过转换，并采用了新的语言学分析。在 Schluter & van Genabith (2008) 中，研究表明，在更干净、经过修改的树库上训练的概率剖析器，其表现优于在规模更大但噪声更多的原始树库上训练的剖析器。此外，Schluter & van Genabith (2008) 和 Schluter (2011) 表明，从树库自动获取 LFG 资源的技术可以成功地适用于法语。得益于树库中丰富的形态标注和功能标注，自动标注算法可以依赖节点标签，而不必通过树配置推断功能标签。这导致不完整的 f-结构更少，LDD 未被解决的情况也更少。

Oya & van Genabith (2007) 表明，这一方法也可以使用京都文本语料库（Kyoto Text Corpus；Kurohashi & Nagao 1997）改编用于日语。日语语料库除了丰富的形态信息外，还编码了句法单位。自动标注算法在句法单位层级添加 f-结构等式。图 2 展示了如何为句子“Taro went to Seoul”（太郎去了首尔）的每个句法单位添加 f-结构等式。在日语 LFG 剖析中，取得良好剖析结果的关键在于零代词识别。

#figblock(2, [京都文本语料库中的示例：从带句法标注的句子到 f-结构], [
  #block(width: 100%)[
    #set text(size: 7.0pt, font: ("Consolas", "Noto Sans SC"))
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em, spacing: 0.1em)
    #raw(block: true, lang: none, "#S-ID:950101001-001
* 0 2D
太郎 たろう        * 名詞 人名 ∗∗      （太郎 名词 人名∗∗）
が が              * 助詞 格助詞 ∗∗    （ga 助词 格∗∗）
F0:pred =’Taro’,
F0:case=’ga’,
F2:subj=F0,
* 1 2D
ソウル そうる      * 名詞 地名 ∗∗      （souru “首尔” * 名词 地名∗∗）
に                * 助詞 格助詞 ∗∗    （ni 助词 格∗∗）
F1:pred=’Seoul’,
F1:case=’ni’,
F2:obl=F1,
* 2 -1D
行った いった 行く 動詞*子音動詞過去形 （itta “去了” iku 动词*子音词干 过去形）
F2:pred=’iku’,
F2:tns=’pst’,
F2:stmt=’decl’,
F2:style=’plain’.
EOS")
  ]
  #v(0.25em)
  #align(center)[#text(size: 8.6pt)[（a）自动标注后的句子]]
  #v(0.35em)
  #align(center)[
    #fs(
      ("subj", fs(("pred", "‘Taro’"), ("case", "ga"))),
      ("obl", fs(("pred", "‘Seoul’"), ("case", "ni"))),
      ("pred", "‘iku〈subj, obl〉’"),
      ("stmt", "‘decl’"),
      ("style", "‘plain’"),
      ("tense", "pst")
    )
    #v(0.25em)
    #text(size: 8.6pt)[（b）所得 f-结构]
  ]
])

最后，Tounsi et al. (2009a) 和 Tounsi et al. (2009b) 证明，这一方法也可以用于阿拉伯语，使用的是 Penn Arabic Treebank（Maamouri & Bies 2004）。标注算法能够利用树库中丰富的形态标签来支持阿拉伯语是一种形态丰富语言这一事实。

在大多数情况下，我们观察到，最初依赖树配置来识别功能属性的做法对英语效果最好。对于其他语言，依赖原始树库中已有的功能信息，然后确保 CFG 剖析器也包含这些信息，产生了最准确的 f-结构剖析器。对其他语言的 LFG 剖析评估大致遵循与英语相同的程序：使用从用于推导该算法和剖析器的树库中抽取的一个小型人工标注句子语料库。

#sec[语法归纳的相关方法]

对创建大规模概率 LFG 剖析器的这一方法进行自然评估的一种方式，是与使用 XLE 平台手工创建的大规模语法进行比较。

Riezler et al. (2002) 提出的方法提供了一种机制，可以对由手工编写语法生成的所有可能解答进行排序，它依赖与上述方法相同类型的树库资源。Kaplan et al. (2004) 表明，手工编写语法的准确率高于 Collins (1999) 剖析器（f-值 77.6 对 74.6），而速度仅稍慢（剖析 560 句共耗时 299 CPU 秒，对 200 CPU 秒）。两种方法的目标相同：为给定输入提供带排序的 LFG 剖析列表。区别在于这一排序列表如何得出，以及需要多少人工努力。此外，Cahill, Maxwell, et al. (2008) 表明，对 XLE 剖析器生成的 c-结构森林采用一种简单的剪枝机制，可以在保持相当准确率的同时显著减少剖析时间。

#sec[结语]

本章描述了基于 LFG 的方法，这些方法使得能够从大量自动标注数据中构建准确、稳健、可扩展的概率 LFG 剖析器和机器翻译系统。虽然这在今天已司空见惯，但在 20–25 年前却远非如此。

LFG-DOP 通过泛化合语法分析来扩展 LFG，使不合语法的字符串和此前未被覆盖的字符串都能得到处理。LFG-DOT 是一种基于 LFG-DOP 的稳健混合翻译模型，已被证明能够解决 DOT 和 LFG-MT 感到困难的“困难”翻译情形。

这里总结的 LFG 语法自动标注工作系列，是确保可扩展性和稳健性的重要一步，而这两者如今已十分普遍。一旦能够通过这些技术生成大规模树库，就可以构建有竞争力的概率剖析器，并归纳出大规模词库资源。然而，使用 LFG-DOP（以及 LFG-DOT）进行的大多数实验规模相对较小；不过我们在这里勾画了一种利用本文所述技术创建的资源进行大规模实验的方法。

除了对核心 LFG 框架作出概率剖析方面的重要扩展之外，这一开创性工作还为如今司空见惯的大规模深层语言 LFG 标注任务奠定了基础。总之，本章所述工作为树库的多语言标注奠定了基础，进而使得开发出可扩展且有竞争力的剖析与机器翻译模型成为可能，而这些模型如今已被视为最佳实践。

#sec[致谢]

感谢匿名审稿人提出的意见，这些意见有助于改进本文。感谢玛丽·达尔林普尔（Mary Dalrymple）就皮拉罕语问题提供的意见。第二作者受 ADAPT SFI 数字内容技术中心资助，该中心由 SFI 研究中心计划（Grant 13/RC/2106）资助，并由欧洲区域发展基金共同资助。

#refhead()

#refitem[Abeillé, Anne, François Toussenel & Martine Chéradame. 2004. Corpus le monde: Annotations en constituants. Guide pour les correcteurs. Tech. rep. Paris: Laboratoire de Linguistique Formelle, Université Paris Diderot.]

#refitem[Arnold, Doug, Louisa Sadler, Ian Crookston & Andy Way. 1990. LFG and translation. In Proceedings of the Third International Conference on Theoretical and Methodological Issues in Machine Translation of Natural Languages, 121–130. Austin.]

#refitem[Bod, Rens. 1992. A computational model of language performance: Data-Oriented Parsing. In COLING ’92: Proceedings of the 14th international Conference on Computational Linguistics, vol. 3, 855–859. Nantes. DOI: 10.3115/992383.992386.]

#refitem[Bod, Rens. 1998. Beyond grammar: An experience-based theory of language. Stanford: CSLI Publications.]

#refitem[Bod, Rens. 2000. An empirical evaluation of LFG-DOP. In COLING 2000: The 18th Conference on Computational Linguistics, vol. 1. Saarbrücken. DOI: 10.3115/990820.990830.]

#refitem[Bod, Rens. 2007. Unsupervised syntax-based machine translation: The contribution of discontiguous phrases. In Proceedings of the Machine Translation Summit XI, 51–56. Copenhagen.]

#refitem[Bod, Rens & Ronald M. Kaplan. 1998. A probabilistic corpus-driven model for lexical-functional analysis. In ACL ’98/COLING ’98: Proceedings of the 36th Annual Meeting of the Association for Computational Linguistics and 17th International Conference on Computational Linguistics, vol. 2, 145–151. Montréal: Association for Computational Linguistics. DOI: 10.3115/980451.980869.]

#refitem[Bod, Rens & Ronald M. Kaplan. 2003. A Data-Oriented Parsing model for Lexical-Functional Grammar. In Rens Bod, Remko Scha & Ronald M. Kaplan (eds.), Data-oriented parsing. Stanford: CSLI Publications.]

#refitem[Brants, Sabine, Stefanie Dipper, Silvia Hansen, Wolfgang Lezius & George Smith. 2002. The TIGER treebank. In Proceedings of the 1st Workshop on Treebanks and Linguistic Theories, 24–41.]

#refitem[Burke, Michael. 2006. Automatic annotation of the Penn-II Treebank with f-structure information. Dublin: School of Computing, Dublin City University. (Doctoral dissertation).]

#refitem[Burke, Michael, Aoife Cahill, Mairéad McCarthy, Ruth O'Donovan, Josef van Genabith & Andy Way. 2004. Evaluating automatic LFG f-structure annotation for the Penn-II treebank. Research on Language and Computation 2(4). 523–547. DOI: 10.1007/s11168-004-7428-y.]

#refitem[Burke, Michael, Olivia S.-C. Lam, Aoife Cahill, Rowena Chan, Ruth O'Donovan, Adams Bodomo, Josef van Genabith & Andy Way. 2004. Treebank-based acquisition of a Chinese lexical-functional grammar. In Proceedings of the 18th Pacific Asia Conference on Language, Information and Computation, 161–172. Tokyo.]

#refitem[Butt, Miriam. 1994. Machine translation and complex predicates. In Konferenz zur Verarbeitung natürlicher Sprache (KONVENS 94), 62–71. Vienna.]

#refitem[Cahill, Aoife. 2004. Parsing with automatically acquired, wide-coverage, robust, probabilistic LFG approximations. Dublin: School of Computing, Dublin City University. (Doctoral dissertation).]

#refitem[Cahill, Aoife, Michael Burke, Ruth O'Donovan, Stefan Riezler, Josef van Genabith & Andy Way. 2008. Wide-coverage deep statistical parsing using automatic dependency structure annotation. Computational Linguistics 34(1). 81–124. DOI: 10.1162/coli.2008.34.1.81.]

#refitem[Cahill, Aoife, Michael Burke, Ruth O'Donovan, Josef van Genabith & Andy Way. 2004. Long-distance dependency resolution in automatically acquired wide-coverage PCFG-based LFG approximations. In Proceedings of the 42nd annual meeting of the Association for Computational Linguistics, 319–326. Barcelona: Association for Computational Linguistics. DOI: 10.3115/1218955.1218996.]

#refitem[Cahill, Aoife, Martin Forst, Michael Burke, Mairéad McCarthy, Ruth O'Donovan, Christian Rohrer, Josef van Genabith & Andy Way. 2005. Treebank-based acquisition of multilingual unification grammar resources. Journal of Research on Language and Computation; Special Issue on “Shared Representations in Multilingual Grammar Engineering” 3(2–3). 247–279. DOI: 10.1007/s11168-005-1296-y.]

#refitem[Cahill, Aoife, Martin Forst, Mairéad McCarthy, Ruth O'Donovan, Christian Rohrer, Josef van Genabith & Andy Way. 2003. Treebank-based multilingual unification-grammar development. In Proceedings of the Workshop on Ideas and Strategies for Multilingual Grammar Development at the 15th European Summer School in Logic, Language and Information, 17–24. Vienna.]

#refitem[Cahill, Aoife, John T. III Maxwell, Paul Meurer, Christian Rohrer & Victoria Rosén. 2008. Speeding up LFG parsing using c-structure pruning. In COLING 2008: Proceedings of the workshop on Grammar Engineering Across Frameworks, 33–40. Manchester. DOI: 10.3115/1611546.1611551.]

#refitem[Cahill, Aoife, Mairéad McCarthy, Josef van Genabith & Andy Way. 2002a. Automatic annotation of the Penn-Treebank with LFG F-structure information. In LREC'02 Workshop on Linguistic Knowledge Acquisition and Representation: Bootstrapping annotated language data, 76–95. Las Palmas.]

#refitem[Cahill, Aoife, Mairéad McCarthy, Josef van Genabith & Andy Way. 2002b. Parsing with PCFGs and automatic f-structure annotation. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’02 conference, 76–95. Stanford: CSLI Publications.]

#refitem[Carroll, John, Edward Briscoe & Antonio Sanfilippo. 1998. Parser evaluation: A survey and new proposal. In Proceedings of the International Conference on Language Resources and Evaluation, 447–454. Granada.]

#refitem[Carroll, John & Ted Briscoe. 2004. High precision extraction of grammatical relations. In Harry Bunt, John Carroll & Giorgio Satta (eds.), New developments in parsing technology (Text, Speech and Language Technology 23). Dordrecht: Springer. DOI: 10.1007/1-4020-2295-6_3.]

#refitem[Chomsky, Noam. 1956. Three models for the description of language. IRE Transactions on Information Theory 2(3). 113–124. DOI: 10.1109/tit.1956.1056813.]

#refitem[Chomsky, Noam. 1981. Lectures on government and binding. Dordrecht: Foris Publications. DOI: 10.1515/9783110884166.]

#refitem[Chrupała, Grzegorz & Josef van Genabith. 2006. Improving treebank-based automatic LFG induction for Spanish. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’06 conference, 91–106. Stanford: CSLI Publications.]

#refitem[Civit, Montserrat. 2003. Criterios de etiquación y desambiguación morfosintáctica de corpus en español. Barcelona: Universitat Politècnica de Catalunya. (Doctoral dissertation).]

#refitem[Collins, Michael. 1999. Head-Driven statistical models for natural language parsing. Philadelphia: University of Pennsylvania. (Doctoral dissertation).]

#refitem[Cormons, Boris. 1999. Analyse et désambiguisation: Une approche à base de corpus (Data-Oriented Parsing) pour les répresentations lexicales fonctionnelles. Rennes: Université de Rennes. (Doctoral dissertation).]

#refitem[Dalrymple, Mary, Ronald M. Kaplan, John T. III Maxwell & Annie Zaenen (eds.). 1995. Formal issues in Lexical-Functional Grammar. Stanford: CSLI Publications.]

#refitem[Frank, Anette. 2000. Automatic f-structure annotation of treebank trees. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’00 conference, 140–160. Stanford: CSLI Publications.]

#refitem[Futrell, Richard, Laura Stearns, Daniel L. Everett, Steven T. Piantadosi & Edward Gibson. 2016. A corpus investigation of syntactic embedding in Pirahã. PLoS ONE 11(3). DOI: 10.1371/journal.pone.0145289.]

#refitem[Gazdar, Gerald & Chris Mellish. 1989. Natural language processing in PROLOG: An introduction to computational linguistics. Wokingham, UK: Addison-Wesley.]

#refitem[Graham, Yvette & Josef van Genabith. 2012. Exploring the parameter space in statistical machine translation via f-structure transfer. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’12 conference, 254–270. Stanford: CSLI Publications.]

#refitem[Guo, Yuqing. 2009. Treebank-based acquisition of Chinese LFG resources for parsing and generation. Dublin: School of Computing, Dublin City University. (Doctoral dissertation).]

#refitem[Guo, Yuqing, Josef van Genabith & Haifeng Wang. 2007. Treebank-based acquisition of LFG resources for Chinese. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’07 conference, 214–232. Stanford: CSLI Publications.]

#refitem[Hearne, Mary. 2005. Data-oriented models of parsing and translation. Dublin: School of Computing, Dublin City University. (Doctoral dissertation).]

#refitem[Hearne, Mary & Khalil Sima'an. 2004. Structured parameter estimation for LFG-DOP. In Nicolas Nicolov, Kalina Bontcheva, Galia Angelova & Ruslan Mitkov (eds.), Recent Advances in Natural Language Processing III: Selected papers from RANLP 2003 (Current Issues in Linguistic Theory 260), 183–192. Amsterdam: John Benjamins. DOI: 10.1075/cilt.260.20hea.]

#refitem[Hockenmaier, Julia & Mark Steedman. 2002. Generative models for statistical parsing with combinatory categorial grammar. In Proceedings of the 40th annual meeting of the Association for Computational Linguistics, 335–342. Philadelphia.]

#refitem[Kaplan, Ronald M. & Joan Bresnan. 1982. Lexical-Functional Grammar: A formal system for grammatical representation. In Joan Bresnan (ed.), The mental representation of grammatical relations, 173–281. Cambridge, MA: The MIT Press. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 29–130).]

#refitem[Kaplan, Ronald M., John T. III Maxwell, Tracy Holloway King & Richard Crouch. 2004. Integrating finite-state technology with deep LFG grammars. In Proceedings of the Workshop on Combining Shallow and Deep Processing for NLP at the European Summer School on Logic, Language, and Information (ESSLLI).]

#refitem[Kaplan, Ronald M., Klaus Netter, Jürgen Wedekind & Annie Zaenen. 1989. Translation by structural correspondences. In Proceedings of the 4th conference of the European chapter of the ACL (EACL 1989), 272–281. Association for Computational Linguistics. DOI: 10.3115/976815.976852. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 311–330).]

#refitem[Kaplan, Ronald M. & Jürgen Wedekind. 1993. Restriction and correspondence-based translation. In Proceedings of the 6th conference of the European chapter of the ACL (EACL 1993), 193–202. Association for Computational Linguistics. DOI: 10.3115/976744.976768.]

#refitem[Kay, Martin, Jean Mark Gawron & Peter Norvig. 1994. Verbmobil: A translation system for face-to-face dialog. Stanford: CSLI Publications.]

#refitem[King, Tracy Holloway, Richard Crouch, Stefan Riezler, Mary Dalrymple & Ronald M. Kaplan. 2003. The PARC 700 Dependency Bank. In Proceedings of the 4th International Workshop on Linguistically Interpreted Corpora, held at the 10th Conference of the European Chapter of the Association for Computational Linguistics (EACL'03), 1–8. Budapest: Association for Computational Linguistics.]

#refitem[Koehn, Philipp. 2005. Europarl: A parallel corpus for statistical machine translation. In Proceedings of the Machine Translation Summit X, 79–86. Phuket, Thailand.]

#refitem[Koehn, Philipp, Franz Josef Och & Daniel Marcu. 2003. Statistical phrase-based translation. In Proceedings of the 2003 Human Language Technology Conference of the North American Chapter of the Association for Computational Linguistics, 127–133. Edmonton. DOI: 10.21236/ada461156.]

#refitem[Kurohashi, Sadao & Makoto Nagao. 1997. Kyoto Daigaku text corpus project. In Proceedings of the third annual meeting of the Association of Applied Natural Language Processing, 115–118. In Japanese.]

#refitem[Lappin, Shalom, Igal Golan & Mori Rimon. 1989. Computing grammatical functions from configurational parse trees. Technical Report 88.268. Haifa: IBM Israel.]

#refitem[Maamouri, Mohamed & Ann Bies. 2004. Developing an Arabic treebank: Methods, guidelines, procedures, and tools. In Proceedings of the workshop on Computational Approaches to Arabic Script-based Languages, 2–9. Geneva. DOI: 10.3115/1621804.1621808.]

#refitem[Marcus, Mitchell, Grace Kim, Mary Ann Marcinkiewicz, Robert MacIntyre, Ann Bies, Mark Ferguson, Karen Katz & Britta Schasberger. 1994. The Penn treebank: Annotating predicate argument structure. In Proceedings of the Workshop on Human Language Technology, 114–119. Plainsboro, NJ. DOI: 10.3115/1075812.1075835.]

#refitem[McCarthy, Mairéad. 2003. Design and evaluation of the linguistic basis of an automatic f-structure annotation algorithm for the Penn-II Treebank. Dublin: School of Computing, Dublin City University. (MA thesis).]

#refitem[Miyao, Yusuke, Takashi Ninomiya & Jun'ichi Tsujii. 2003. Probabilistic modeling of argument structures including non-local dependencies. In Proceedings of the Conference on Recent Advances in Natural Language Processing (RANLP 2003), 285–291. Borovets, Bulgaria.]

#refitem[O'Donovan, Ruth. 2006. Automatic extraction of large-scale multilingual lexical resources. Dublin: School of Computing, Dublin City University. (Doctoral dissertation).]

#refitem[O'Donovan, Ruth, Michael Burke, Aoife Cahill, Josef van Genabith & Andy Way. 2004. Large-scale induction and evaluation of lexical resources from the Penn-II Treebank. In Proceedings of the 42nd annual meeting of the Association for Computational Linguistics, 368–375. Barcelona. DOI: 10.3115/1218955.1219002.]

#refitem[O'Donovan, Ruth, Aoife Cahill, Josef van Genabith & Andy Way. 2005. Automatic acquisition of Spanish LFG resources from the CAST3LB treebank. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’05 conference, 334–352. Stanford: CSLI Publications.]

#refitem[Oya, Masanori & Josef van Genabith. 2007. Automatic acquisition of Lexical-Functional Grammar resources from a Japanese dependency corpus. In Proceedings of the 21st Pacific Asia Conference on Language, Information and Computation, 375–384. Seoul.]

#refitem[Poutsma, Arjen. 2000. Data-oriented translation. In COLING 2000: The 18th Conference on Computational Linguistics, vol. 2, 635–641. Saarbrücken. DOI: 10.3115/992730.992738.]

#refitem[Rehbein, Ines & Josef van Genabith. 2009. Automatic acquisition of LFG resources for German – As good as it gets. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’09 conference, 480–500. Stanford: CSLI Publications.]

#refitem[Riezler, Stefan, Tracy Holloway King, Ronald M. Kaplan, Richard Crouch, John T. III Maxwell & Mark Johnson. 2002. Parsing the Wall Street Journal using a Lexical-Functional Grammar and discriminative estimation techniques. In Proceedings of the 40th annual meeting of the Association for Computational Linguistics. Philadelphia: Association for Computational Linguistics.]

#refitem[Riezler, Stefan & John T. III Maxwell. 2006. Grammatical machine translation. In Proceedings of the Human Language Technology Conference of the NAACL, main conference, 248–255. New York: Association for Computational Linguistics. DOI: 10.3115/1220835.1220867.]

#refitem[Rimell, Laura, Stephen Clark & Mark Steedman. 2009. Unbounded dependency recovery for parser evaluation. In Proceedings of the 2009 conference on Empirical Methods in Natural Language Processing, 813–821. Singapore. DOI: 10.3115/1699571.1699619.]

#refitem[Sadler, Louisa & Henry Thompson. 1991. Structural non-correspondence in translation. In Proceedings of the 5th conference of the European chapter of the ACL (EACL 1991), 293–298. Berlin: Association for Computational Linguistics. DOI: 10.3115/977180.977231.]

#refitem[Sadler, Louisa, Josef van Genabith & Andy Way. 2000. Automatic f-structure annotation from the AP treebank. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’00 conference, 226–243. Stanford: CSLI Publications.]

#refitem[Schluter, Natalie. 2011. Treebank-based deep grammar acquisition for French probabilistic parsing resources. Dublin: School of Computing, Dublin City University. (Doctoral dissertation).]

#refitem[Schluter, Natalie & Josef van Genabith. 2007. Preparing, restructuring, and augmenting a French treebank: Lexicalised parsers or coherent treebanks? In Proceedings of the 10th Pacific Asia Conference on Language, Information and Computation, 200–209. Melbourne.]

#refitem[Schluter, Natalie & Josef van Genabith. 2008. Treebank-based acquisition of LFG parsing resources for French. In Proceedings of the 6th International Conference on Language Resources and Evaluation (LREC’08), 2909–2916. Marrakech.]

#refitem[Sima'an, Khalil. 1997. An optimized algorithm for Data-Oriented Parsing. In Ruslan Mitkov & Nicolas Nicolov (eds.), Recent Advances in Natural Language Processing: Selected papers from RANLP ’95 (Current Issues in Linguistic Theory), 35–46. Amsterdam: John Benjamins. DOI: 10.1075/cilt.136.05sim.]

#refitem[Telljohann, Heike, Erhard W. Hinrichs, Sandra Kübler, Heike Zinsmeister & Kathrin Beck. 2006. Stylebook for the Tübingen treebank of written German (TüBa-D/Z). Tübingen: Universität Tübingen.]

#refitem[Tounsi, Lamia, Mohammed Attia & Josef van Genabith. 2009a. Automatic treebank-based acquisition of Arabic LFG dependency structures. In Proceedings of the EACL 2009 Workshop on Computational Approaches to Semitic Languages, 45–52. Athens: Association for Computational Linguistics. DOI: 10.3115/1621774.1621783.]

#refitem[Tounsi, Lamia, Mohammed Attia & Josef van Genabith. 2009b. Parsing Arabic using treebank-based LFG resources. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’09 conference, 583–586. Stanford: CSLI Publications.]

#refitem[van Genabith, Josef, Anette Frank & Michael Dorna. 1998. Transfer constructors. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’98 conference, 190–205. Stanford: CSLI Publications.]

#refitem[van Genabith, Josef, Louisa Sadler & Andy Way. 1999. Deriving an LFG from a treebank resource. In Proceedings of the ATALA International Workshop on Treebanks, 107–114. Paris.]

#refitem[van Genabith, Josef, Andy Way & Louisa Sadler. 1999a. Data-driven compilation of LFG semantic forms. In Proceedings of the EACL Workshop on Linguistically Interpreted Corpora (LINC-99), 69–76. Bergen: Association for Computational Linguistics.]

#refitem[van Genabith, Josef, Andy Way & Louisa Sadler. 1999b. Semi-automatic generation of f-structures from treebanks. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’99 conference, 19–21. Stanford: CSLI Publications.]

#refitem[Way, Andy. 1999. A hybrid architecture for robust MT using LFG-DOP. Journal of Experimental and Theoretical Artificial Intelligence, Special Issue on Memory-Based Learning 11. 441–471. DOI: 10.1080/095281399146490.]

#refitem[Way, Andy. 2001. A hybrid architecture for robust MT. Colchester, UK: University of Essex. (Doctoral dissertation).]

#refitem[Way, Andy. 2003. Machine translation using LFG-DOP. In Rens Bod, Remko Scha & Khalil Sima'an (eds.), Data-oriented parsing, 359–384. Stanford: CSLI Publications.]

#refitem[Way, Andy, Ian Crookston & Jane Shelton. 1997. A typology of translation problems for Eurotra translation machines. Machine Translation 12. 323–374.]

#refitem[Xia, Fei. 1999. Extracting tree adjoining grammars from bracketed corpora. In Proceedings of the 5th Natural Language Processing Pacific Rim Symposium (NLPRS-99), 398–403. Peking.]

#refitem[Xue, Nianwen, Fu-Dong Chiou & Martha Palmer. 2002. Building a large-scale annotated Chinese corpus. In COLING 2002: The 19th International Conference on Computational Linguistics. Taipei. DOI: 10.3115/1072228.1072373.]

#refitem[Zaenen, Annie & Ronald M. Kaplan. 1995. Formal devices for linguistic generalizations: West Germanic word order in LFG. In Jennifer S. Cole, Georgia M. Green & Jerry L. Morgan (eds.), Linguistics and computation, 3–27. Stanford: CSLI Publications. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 215–240).]
