#import "../template.typ": *

#chap(38, [LFG 与依存语法])
#byline[达格·豪格（Dag Haug）]
#affil[奥斯陆大学（University of Oslo）]

#abstract[
本章从 LFG 的视角讨论依存语法。我首先介绍依存语法背后的核心思想及其与 LFG 概念的关系。接着展示如何把 LFG 和依存语法都转换为多重上下文无关语法，以研究两个框架之间的形式差异。随后讨论近期把 LFG 分析转换为通用依存所采用的依存语法版本的两项工作。最后展示如何把 Glue 语义应用于依存结构。
]

#block(width: 100%, above: 0em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #set text(size: 8.4pt, fill: luma(85))
  Dag Haug. 2023. LFG and Dependency Grammar. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 1829–1859. Berlin: Language Science Press. DOI: 10.5281/zenodo.10186040.
]

// ---------------- 本章局部辅助 ----------------
// 重入标记方框
#let rn(n) = box(stroke: 0.45pt, inset: (x: 1.2pt, y: 0.2pt), radius: 0.4pt,
  text(size: 8.8pt, weight: "bold", fill: c-main-d, str(n)))
#let fsv(..r) = $#fs(..r)$
#let fsr(n, ..r) = $#rn(n) #fs(..r)$
#let zfs(..r) = $#fs(..r)$

// 依存图绘制辅助（CeTZ）
#let dw(x, y, w, size: 9.0pt) = draw.content((x, y), text(size: size, w))
#let darc(x1, x2, y0, rise, lbl, lbl-dx: 0, size: 6.5pt) = {
  let midx = (x1 + x2) / 2
  let apex = (midx, y0 + rise)
  draw.line((x1, y0), apex, stroke: 0.55pt + luma(45))
  draw.line(apex, (x2, y0), stroke: 0.55pt + luma(45),
    mark: (end: ">", fill: luma(25), scale: 0.48))
  if lbl != none {
    let ly = if rise > 0 { apex.at(1) + 0.18 } else { apex.at(1) - 0.22 }
    draw.content((midx + lbl-dx, ly), text(size: size, fill: luma(35), lbl))
  }
}
#let drootd(x, y0, top) = {
  draw.line((x, top), (x, y0), stroke: 0.55pt + luma(45),
    mark: (end: ">", fill: luma(25), scale: 0.48))
  draw.content((x, top + 0.18), text(size: 6.5pt, fill: luma(35), "ROOT"))
}

#sec[引言]

依存语法（Dependency Grammar，DG）是一种句法分析传统，以词与词之间的二元、非对称关系为基础，这些关系称为依存关系（dependency relations），或简称依存（dependencies）。这些关系通常带有标记，从而形成一组可视为语法功能的标签；语法功能在 LFG 中当然同样重要。事实上，DG 中的依存关系与 LFG 中的语法功能之间的对应关系，以及二者在两种理论中的核心地位，正是两个框架在形式上与概念上的主要相似之处。

对依存关系首要地位（primacy of dependencies）的坚持，是把 DG 传统中的各项工作维系在一起的共同点。正如我们将看到的，几乎所有 DG 理论的一个特征是，它们承认一个我们称之为核心依存（core dependencies）的句法层级。这是一组受到限制的依存关系，它们在句子各词之上形成一棵树，即这样一种结构：每个词恰有一个中心词（head），惟根词没有中心词（或等价地说，附着在一个虚拟的根节点上）。例 (1) 展示了一个非常简单的例子。

#ex(1)[
  #align(center)[
    #canvas(length: 1cm, {
      dw(-2.5, 0, [Tracy]); dw(0, 0, [loves]); dw(2.5, 0, [Chris])
      drootd(0, 0.22, 1.55)
      darc(0, -2.5, 0.2, 0.55, [subj])
      darc(0, 2.5, 0.2, 0.55, [obj])
    })
  ]
]

大多数理论工作和具体分析都认为有必要引入超出核心依存关系的额外机制或结构层级，以使理论具有更强的分析力；这一做法可以一直追溯到现代 DG 的奠基之作 Tesnière (1959)。然而，在 DG 传统内工作的不同学者之间，对于这些额外机制或结构层级通常鲜有共识。因此，尽管核心依存表征常被认为在理论上并不充分，它作为一种简化表征，在计算语言学和自然语言处理的实际应用中却广受欢迎。

不过，即便只关注核心依存关系，不同依存框架也会在许多抉择点上作出不同决定。例如，当核心依存关系要建模由词汇词和一个或多个功能词构成的结构（如冠词与名词、助动词与实义动词、介词与其补足语）时，我们必须就词汇词还是功能词作中心词表明立场：LFG 中常用的共中心词（co-head）选项在这里并不存在。例 (2) 展示了简单句的无标签依存结构在以功能词为中心词（左）和以词汇词为中心词（右）时分别是什么样子。

#ex(2)[
  #grid(columns: (1fr, 1fr), column-gutter: 0.8em, align: horizon)[
    #align(center)[
      #canvas(length: 1cm, {
        let xs = (0, 1.35, 2.7, 4.05, 5.4, 6.75)
        let ws = ([Fido], [has], [slept], [on], [the], [mat])
        for i in range(6) { dw(xs.at(i), 0, ws.at(i), size: 8.0pt) }
        drootd(xs.at(1), 0.22, 1.25)
        darc(xs.at(1), xs.at(0), 0.18, 0.55, none)
        darc(xs.at(1), xs.at(2), 0.18, 0.55, none)
        darc(xs.at(2), xs.at(3), 0.18, 0.55, none)
        darc(xs.at(3), xs.at(4), 0.18, 0.55, none)
        darc(xs.at(4), xs.at(5), 0.18, 0.55, none)
      })
    ]
  ][
    #align(center)[
      #canvas(length: 1cm, {
        let xs = (0, 1.35, 2.7, 4.05, 5.4, 6.75)
        let ws = ([Fido], [has], [slept], [on], [the], [mat])
        for i in range(6) { dw(xs.at(i), 0, ws.at(i), size: 8.0pt) }
        drootd(xs.at(2), 0.22, 1.55)
        darc(xs.at(2), xs.at(0), 0.18, 0.85, none)
        darc(xs.at(2), xs.at(1), 0.18, 0.55, none)
        darc(xs.at(2), xs.at(5), 0.18, 1.2, none)
        darc(xs.at(5), xs.at(3), 0.18, 0.55, none)
        darc(xs.at(5), xs.at(4), 0.18, 0.55, none)
      })
    ]
  ]
]

显然，没有必要对所有功能词作同样处理，因此在两个极端之间存在各种中间变体，例如以介词和冠词为中心词，但不以助动词为中心词。

依存语法学家产生分歧的另一点是对并列结构的处理。由于并列通常被认为是对称的（symmetric），用有向依存关系不容易表示。这里最常见的两种竞争分析见例 (3)：一种是以第一个并列项为中心词（左），这等于放弃对称性；另一种是以连词为中心词（右）并维持对称性，但代价是把并列项与其通常的中心词（例如动词）分离开来，而后者是大多数形态句法和语义制约的基础。

#ex(3)[
  #grid(columns: (1fr, 1fr), column-gutter: 0.8em, align: horizon)[
    #align(center)[
      #canvas(length: 1cm, {
        let xs = (0, 1.3, 2.55, 3.75, 4.95)
        let ws = ([Mary], [likes], [fruit], [and], [vegetables])
        for i in range(5) { dw(xs.at(i), 0, ws.at(i), size: 8.0pt) }
        drootd(xs.at(1), 0.22, 1.45)
        darc(xs.at(1), xs.at(0), 0.18, 0.55, none)
        darc(xs.at(1), xs.at(2), 0.18, 0.55, none)
        darc(xs.at(2), xs.at(3), 0.18, 0.55, none)
        darc(xs.at(2), xs.at(4), 0.18, 1.05, none)
      })
    ]
  ][
    #align(center)[
      #canvas(length: 1cm, {
        let xs = (0, 1.3, 2.55, 3.75, 4.95)
        let ws = ([Mary], [likes], [fruit], [and], [vegetables])
        for i in range(5) { dw(xs.at(i), 0, ws.at(i), size: 8.0pt) }
        drootd(xs.at(1), 0.22, 1.45)
        darc(xs.at(1), xs.at(0), 0.18, 0.55, none)
        darc(xs.at(1), xs.at(3), 0.18, 0.95, none)
        darc(xs.at(3), xs.at(2), 0.18, 0.5, none)
        darc(xs.at(3), xs.at(4), 0.18, 0.5, none)
      })
    ]
  ]
]

面对例 (2) 和 (3) 所示的抉择，DG 传统中的许多语言学家感到两种分析都不令人满意，于是以各种方式丰富依存形式系统，产生出与 LFG 有更多共同点的数据结构。我将在第 2 节讨论一些关键例子。尽管 DG 的许多理论工作假定这种丰富的数据结构，大多数 DG 的实际应用仍依赖核心依存关系，从而迫使作出——至少从 LFG 视角看——有些武断的选择。

DG 与 LFG 的一个关键区别在于，依存语法学家通常不对其工作进行形式化，在许多情况下也不提供生成他们所关心构式的哪怕是非形式的规则，而满足于给出整体结构的分析。这可以追溯到 Tesnière 等最早的依存语法学家，但在数据驱动句法分析中依存结构日益广泛的使用使其更加突出：在那里，目标不是定义一种识别（或生成）形式语言字符串的语法，而是把字符串解析为单个看似合理的结构表征。尽管如此，我们仍然可以把 DG 设想为形式语法。第 3 节讨论如何用多重上下文无关语法（MCFG）框架做到这一点。虽然这不是大多数依存语法学家采用的方法，但它为比较 DG 与 LFG 提供了一个有用的框架。第 4 节讨论近期把 LFG 资源转换为 DG 资源的努力，这为理解 DG 与 LFG 提供了另一个有用视角。第 5 节探讨把依存语法与 Glue 语义（LFG 的标准语义框架）结合起来的潜力。

#sec[依存语法传统与 LFG]

用二元、有标记、非对称的关系来分析句法的思想见于 Pāṇini、古希腊与罗马语法学家以及中世纪思辨语法学家的工作（Covington 1984）。单凭这一思想还过于模糊，不足以定义一个理论框架，而且 Pāṇini 和思辨语法学家也都被视为生成语法的先驱（Kiparsky 1993, Chomsky 1966）。现代依存语法传统始于 Tesnière (1959)，其定义性特征在于试图主要地、甚至完全地把句法建立在核心依存关系概念之上，而不是建立在美国结构主义和生成传统发展起来的成分概念之上。尽管曾有许多把依存语法发展为成熟语法理论的尝试（最著名的包括功能生成描写（Sgall et al. 1986）、意义—文本理论（MTT）（Mel’čuk 1988）以及词语法（Word Grammar）（Hudson 1984, 2010）），但它们都没有在其发源环境之外广泛传播，因此并不存在一个单一、连贯的作为形式框架的 DG 版本。因此，本节的焦点不是识别具体框架中的假设，而是比较依存语法传统中常见的观念与 LFG。

#subsec[依存图与 f-结构]

DG 中的依存关系与 LFG f-结构节点之间的二元、有标记、非对称关系#box[#footnote[为了强调 f-结构与依存图之间的平行性，这里我们采用属性—值矩阵的图论解释：特征结构和原子值是节点，属性是这些节点之间有标记的边；而不是“官方”的把 f-结构解释为函数的做法（Kaplan 1995, Kaplan & Bresnan 1982）。图论解释在从功能合一语法（Kay 1979）起的大多数其他基于合一的框架中是标准做法，并且据我所知，最早由 Moshier & Rounds (1987) 形式化。它在 HPSG（Richter 2021）中被使用；关于两种观点差异的讨论，参见 Przepiórkowski 2023：第 4 节 [本卷]。]]之间存在明显的相似性。 在这两种情况下，关系都在对应于语言材料的节点之上形成有向有标图。这种相似性甚至延伸到所用标签集合，二者都包含主语、宾语等传统语法功能。然而在形式上，有两个重要区别：第一，f-结构的节点不是词，而是对应于零个、一个或多个词/c-结构末端节点。LFG 正是以这种方式摆脱了例 (2) 中看到的、在组合词汇词与功能词的构式中中心词方向的不确定性。第二，有标依存不一定是函数性的，即可能有多个女儿节点与同一中心词具有相同关系#box[#footnote[LFG 可以通过使用集合值属性（例如用于附加语）来处理多个依存词具有同一关系的情况；这引入了集合概念，而集合在 DG 中同样没有对应物。]]，这违反了 LFG 的唯一性条件。

除这两个形式区别外，实践中还有更多区别，因为 DG 分析很少使用有向图的全部能力，而通常强调核心依存关系，后者形成覆盖句子各词的树。即便使用多重中心词，通常也把其中一个中心词视为“主要”中心词。尽管如此，依存关系与 f-结构之间的形式相似性意味着 DG 和 LFG 中可能出现类似的理论问题，甚至可以把 LFG 的 f-结构看作是在 DG 某些基础问题上采取特定立场#box[#footnote[此外，在实现层面，Bröker (1998) 展示了如何把 DG 编码为 LFG 并在 XLE 平台上实现。]]的依存图。

DG 传统中一个总括性的问题（参见 de Marneffe & Nivre 2019: 199f.）是依存关系是否足以分析句法。在一种意义上，答案显然是否定的。与 f-结构一样，依存结构对词序只字未提。这在 LFG 中由 c-结构处理，依存语法内部的学者也感到有必要用某种机制来约束词序。我将在第 3 节回到这一点。但更根本地说，人们可以问：核心依存关系，即词之上的树结构，是否足以像 LFG 的 f-结构那样捕捉句法的功能方面？

事实上不难看出，核心依存关系不能完全表示句子的功能关系。例如考虑提升构式中的主语。

#ex(4)[
  #align(center)[
    #canvas(length: 1cm, {
      let xs = (-1.6, 0, 1.7)
      dw(xs.at(0), 0, [It]); dw(xs.at(1), 0, [seems]); dw(xs.at(2), 0, [to rain])
      drootd(xs.at(1), 0.22, 0.9)
      darc(xs.at(1), xs.at(0), 0.18, 0.5, [subj])
      darc(xs.at(1), xs.at(2), 0.18, 0.5, [xcomp])
    })
  ]
]

虚词 it 与提升动词 seems 之间存在一种功能关系，这一点由一致关系表明；但虚词的形式是由词汇动词 rain 允准的（例如在 There seems to be a problem 中形式会不同），这给出了第二种功能关系的证据。如果坚持核心依存关系，就必须让两种关系中的一种享有特权。

另一种选择是提高理论的表达力，而这实际上正是 Tesnière 在依存关系之外引入另外两种可存在于词之间的关系时所做的，即连接（junction，法语 jonction）和转移（transfer，法语 translation）。连接是存在于并列项之间的关系，这些并列项要么是同一中心词的依存词，要么是同一依存词的中心词。转移是存在于词汇词和功能词之间的关系，功能词允准词汇词出现在各种依存关系中。例如，按照 Tesnière (1959: 24) 的分析，补足语化标记“转移”动词，从而允准动词出现在宾语位置；对限定词和 adposition 也给出了类似分析。

关键在于，由连接或转移联系起来的词在依存图中形成一个复杂节点（nucleus dissocié），并共同缔结依存关系。这样，它们的依存词最终拥有不止一个中心词；而且它们可以集体与自己的中心词保持单一依存关系。在这方面，Tesnière 的分析其实与标准 LFG f-结构相当接近：在 LFG 中，并列用集合值属性分析 (5)，助动词等功能词与其词汇动词形成单个 f-结构节点 (6)。

#ex(5)[
  #grid(columns: (1.6em, 1fr), column-gutter: 0.3em, align: (left + top, left + top), row-gutter: 0.7em,
    [a.], [All boys and girls dance.],
    [b.], block(breakable: false)[#align(center)[
      #zfs(
        ("pred", "‘dance〈subj〉’"),
        ("subj", $#fset(
          fs(("pred", "‘boy’"), ("spec", $#rn(1) #fs(("pred", "‘all’"))$)),
          fs(("pred", "‘girl’"), ("spec", rn(1)))
        )$)
      )
    ]],
    [c.], block(breakable: false)[#align(center)[
      #canvas(length: 1cm, {
        let xs = (0, 1.3, 2.6, 3.9, 5.2)
        let ws = ([All], [boys], [and], [girls], [dance])
        for i in range(5) { dw(xs.at(i), 0, ws.at(i), size: 8.6pt) }
        // 复杂节点框：boys — and — girls
        draw.line((xs.at(1) - 0.35, -0.28), (xs.at(3) + 0.35, -0.28), stroke: 0.5pt + luma(50))
        draw.line((xs.at(1) - 0.35, 0.28), (xs.at(3) + 0.35, 0.28), stroke: 0.5pt + luma(50))
        draw.line((xs.at(1) - 0.35, -0.28), (xs.at(1) - 0.35, 0.28), stroke: 0.5pt + luma(50))
        draw.line((xs.at(3) + 0.35, -0.28), (xs.at(3) + 0.35, 0.28), stroke: 0.5pt + luma(50))
        drootd(xs.at(4), 0.22, 1.8)
        darc(2.25, xs.at(0), 0.62, 0.7, [det])
        darc(xs.at(1), xs.at(0), 0.32, 0.45, [det], lbl-dx: -0.3)
        darc(2.25, xs.at(4), 0.55, 0.9, [subj], lbl-dx: 0.6)
      })
    ]]
  )
]

#ex(6)[
  #grid(columns: (1.6em, 1fr), column-gutter: 0.3em, align: (left + top, left + top), row-gutter: 0.7em,
    [a.], [Mary has arrived.],
    [b.], block(breakable: false)[#align(center)[
      #zfs(
        ("pred", "‘arrive〈subj〉’"),
        ("tense", "perfect"),
        ("subj", fsv(("pred", "‘Mary’")))
      )
    ]],
    [c.], block(breakable: false)[#align(center)[
      #canvas(length: 1cm, {
        let xs = (0, 1.45, 2.85)
        dw(xs.at(0), 0, [Mary], size: 8.8pt); dw(xs.at(1), 0, [has], size: 8.8pt); dw(xs.at(2), 0, [arrived], size: 8.8pt)
        // 复杂节点框：has arrived
        draw.line((xs.at(1) - 0.38, -0.28), (xs.at(2) + 0.42, -0.28), stroke: 0.5pt + luma(50))
        draw.line((xs.at(1) - 0.38, 0.28), (xs.at(2) + 0.42, 0.28), stroke: 0.5pt + luma(50))
        draw.line((xs.at(1) - 0.38, -0.28), (xs.at(1) - 0.38, 0.28), stroke: 0.5pt + luma(50))
        draw.line((xs.at(2) + 0.42, -0.28), (xs.at(2) + 0.42, 0.28), stroke: 0.5pt + luma(50))
        drootd((xs.at(1) + xs.at(2)) / 2, 0.5, 1.45)
        darc((xs.at(1) + xs.at(2)) / 2, xs.at(0), 0.35, 0.65, [subj])
      })
    ]]
  )
]

在这方面，Tesnière 的理论和 LFG 的 f-结构都反对如下观念：句法依存可以充分地用句子各词之上的树结构来捕捉。尽管如此，LFG 的方法比 Tesnière 的方法普遍得多。Tesnière 根据并非依存的关系允许词与依存节点之间的多对一关系，但他保持依存节点之上的树结构。因此，一个词拥有两个中心词的唯一方式是这些中心词通过连接或转移构成单个节点，如 (5c) 和 (6c)；而 LFG 还允许一个词拥有不构成一个组的两个中心词，如功能控制动词的分析 (7) 所示。

#ex(7)[
  #grid(columns: (1.6em, 1fr), column-gutter: 0.3em, align: (left + top, left + top), row-gutter: 0.7em,
    [a.], [Chris persuaded Mary to come.],
    [b.], block(breakable: false)[#align(center)[
      #zfs(
        ("pred", "‘persuade〈subj, obj, xcomp〉’"),
        ("subj", fsv(("pred", "‘Chris’"))),
        ("obj", fsr(1, ("pred", "‘Mary’"))),
        ("xcomp", fs(("pred", "‘come〈subj〉’"), ("subj", $#rn(1)$)))
      )
    ]]
  )
]

这样的依存关系无法在 Tesnière 的形式系统中表达，因为 persuade 和 come 共享依存词 Mary，尽管它们不构成一个组。此外，Mary 与二者各自具有不同的句法关系，这在 Tesnière 的形式系统中同样不可能。较新的依存语法版本通常通过设定更多表征层级来解释控制与提升动词，见第 2.2 节。

最后，Tesnière 依存图与 f-结构的一个重要区别是，f-结构可以包含不对应于任何显性词的节点。典型情形是代词脱落，如例 (8) 中的意大利语。

#ex(8)[
  #grid(columns: (1.6em, 1fr), column-gutter: 0.3em, align: (left + top, left + top), row-gutter: 0.7em,
    [a.], [
      #text(size: 8.8pt, style: "italic")[vengono] #linebreak() #text(size: 8.2pt, fill: luma(70))[come-prs.3pl]
    ],
    [b.], block(breakable: false)[#align(center)[
      #zfs(
        ("pred", "‘come〈subj〉’"),
        ("subj", fsv(("pred", "‘pro’")))
      )
    ]],
    [c.], block(breakable: false)[#align(center)[
      #canvas(length: 1cm, {
        dw(0, 0, [vengono], size: 8.8pt)
        drootd(0, 0.22, 1.0)
      })
    ]]
  )
]

同样，Tesnière 的形式系统无法捕捉这一点：依存节点可以对应于一个词，或者若这些词通过连接或转移构成一个组则可对应于多个词，但不能对应于零个词。后来 DG 版本中的策略与处理 LFG 使用结构共享的现象时相同，即引入更多的表征层级。

总之，从 LFG 的视角可以说，Tesnière 的依存图虽然当然比核心依存关系更具表达力，但仍不够普遍，无法处理自然语言句子中存在的复杂功能关系。

#subsec[其他句法表征层级]

Tesnière 的策略是丰富依存图，使其能够表示比核心依存关系更多的功能关系。较新的 DG 版本则选择保持核心依存关系简单，转而超越单一语法描写层级以容纳更多信息。一个突出例子是功能生成描写（Sgall et al. 1986）及相关布拉格树库（Hajič et al. 2020）中所谓的构造层（tectogrammatical layer）。该层用一棵丰富的依存树标注，其中包含不对应于词的节点（例如脱落的主语）#box[#footnote[构造层的地位并不完全清楚：布拉格依存树库标注指南（https://ufal.mff.cuni.cz/pdt2.0/doc/manuals/en/t-layer/html/ch02.html）说它“表示句子的语义结构”，但 Hajič et al. (2020) 把它描述为“深层句法”。这一差异可能仅仅是术语上的。]]以及捕捉控制等多重中心词现象的次级边。

Mel’čuk 的意义—文本理论明确区分位于语义层与表层句法之间的深层句法层。然而，正如 Kahane (2003) 所指出的，深层句法层是 MTT 中定义最不明确的层级，不清楚它应包含多少信息。但清楚的是，语法上强制的共指关系在深层句法中得以消解，从而为处理诸如控制之类的现象开辟了道路。

在词语法（Hudson 1984, 2010）中，控制也通过放松依存结构上的树约束来处理。例 (9) 取自 Hudson (2003: 521)，说明如何用结构共享分析提升#box[#footnote[我使用了 LFG 关系 xcomp，而不是 Hudson 的 sharer；Hudson 明确提到 xcomp 是同一概念的另一个名称。Hudson (2003: 521) 中的图在 you 与 looking 之间没有主语关系，尽管 looking 是 been 的一个 xcomp。不清楚这是否只是一个错误。]]（you 由 have 和 been 共享） 和提取（what 由 have、been、looking 和 at 共享）。

#ex(9)[
  #align(center)[
    #canvas(length: 1cm, {
      let xs = (0, 1.8, 3.6, 5.4, 7.2, 9.0)
      let ws = ([What], [have], [you], [been], [looking], [at?])
      for i in range(6) { dw(xs.at(i), 0, ws.at(i), size: 8.6pt) }
      drootd(xs.at(1), 0.25, 2.0)
      // 上方依存弧
      darc(xs.at(1), xs.at(0), 0.2, 1.35, [extractee])
      darc(xs.at(1), xs.at(2), 0.2, 0.55, [subj])
      darc(xs.at(1), xs.at(3), 0.2, 1.0, [xcomp])
      darc(xs.at(3), xs.at(4), 0.2, 0.55, [xcomp])
      darc(xs.at(4), xs.at(5), 0.2, 0.55, [prep])
      // 下方依存弧（结构共享）
      darc(xs.at(3), xs.at(2), -0.15, -0.55, [subj])
      darc(xs.at(4), xs.at(0), -0.15, -0.95, [extractee])
      darc(xs.at(3), xs.at(0), -0.15, -1.4, [extractee])
      darc(xs.at(5), xs.at(0), -0.15, -1.85, [extractee,complement])
    })
  ]
]

#block(width: 96%, inset: (left: 1.1em, right: 0.4em), above: 0.4em, below: 0.6em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  #set text(size: 9.3pt)
  该图还说明了“表层结构”这一概念 […] 。每个依存都由语法网络允准，但当结果是结构共享时，这些依存中只有一个被画在词的上方；以这种方式画出的全部依存构成句子的表层结构。原则上可以任选相互竞争的依存之一，但一般来说只有一种选择与良构表层结构的“几何形状”相容，这种结构必须没有“缠绕”（交叉依存——即不连续短语）和“悬垂”（未整合的词）。对非表层依存没有这样的约束。（Hudson 2003: 521）
]

这说明了我在引言中提出的观点：不同种类的依存语法可能对“深层句法”有不同的概念，但它们都共享这样一个观念：存在一种有意义的句法依存表征，它是节点之上的有根树，而这些节点与句子各词一一对应。这与 LFG 非常不同：f-结构图的所有边都是平等的。把控制构式的主语连接到控制动词的主语边，与把主语连接到非限定动词的主语边具有完全相同的地位。因此，f-结构中不存在形成词之上有根树的“特权子图”。相比之下，Hudson 对表层结构与非表层依存的区分产生了这样一个特权子图，尽管必须说表层依存与非表层依存的区分在词语法中并未得到进一步发展。

依存语法对“空词”的处理也不同，即 LFG 中会有不对应任何表层词的 f-结构节点的情形，例如代词脱落。大多数依存分析会直接省略这样的主语，如我们在 (8) 中所见。但在这方面，许多依存语法也在“更深”的投射中引入缺失的主语，例如在功能生成描写的构造层中。事实上，词语法是少数承认核心句法图中空成分的依存语法框架之一。Creider & Hudson (2006) 对此提出的论证沿着标准的 LFG 思路展开。在古希腊语中，谓语名词和形容词在格（形容词还在数和性）上与其主语一致；不定式的主语用宾格。

#ex(10)[
  #block(above: 0.1em, below: 0.15em)[#text(size: 8.8pt, style: "italic")[Ancient Greek（Xenophon, Anabasis 1.3.6）]]
  #grid(columns: (auto, auto, auto, auto, auto, auto, auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.3em, align: center,
    [nomízo:], [gàr], [humâ:s], [emoì], [eînai], [kaì], [patrída], [kaì], [phílous],
    text(size: 8.0pt, fill: luma(75))[think-1.prs], text(size: 8.0pt, fill: luma(75))[for], text(size: 8.0pt, fill: luma(75))[you-acc], text(size: 8.0pt, fill: luma(75))[me-dat], text(size: 8.0pt, fill: luma(75))[be-inf], text(size: 8.0pt, fill: luma(75))[and], text(size: 8.0pt, fill: luma(75))[fatherland-acc], text(size: 8.0pt, fill: luma(75))[and], text(size: 8.0pt, fill: luma(75))[friends-acc]
  )
  #excont[‘因为我认为你对我来说既是祖国又是朋友’]
]

#ex(11)[
  #block(above: 0.1em, below: 0.15em)[#text(size: 8.8pt, style: "italic")[Ancient Greek（Isocrates 2.15）]]
  #grid(columns: (auto, auto, auto), column-gutter: 0.6em, row-gutter: 0.3em, align: center,
    [philánthro:pon], [eînai], [deî],
    text(size: 8.0pt, fill: luma(75))[humane-acc], text(size: 8.0pt, fill: luma(75))[be-inf], text(size: 8.0pt, fill: luma(75))[must]
  )
  #excont[‘人必须仁慈’]
]

#ex(12)[
  #block(above: 0.1em, below: 0.15em)[#text(size: 8.8pt, style: "italic")[Ancient Greek（Plato, Alcibiades 2, 141a7）]]
  #grid(columns: (auto, auto, auto, auto), column-gutter: 0.6em, row-gutter: 0.3em, align: center,
    [exarkései], [soi], [túrannon], [genésthai],
    text(size: 8.0pt, fill: luma(75))[suffice-fut], text(size: 8.0pt, fill: luma(75))[you-dat], text(size: 8.0pt, fill: luma(75))[king-acc], text(size: 8.0pt, fill: luma(75))[become-inf]
  )
  #excont[‘你成为国王就足够了’]
]

在例 (12) 中，我们看到谓语名词 turannon 并不直接与其逻辑主语 soi 一致，而是与不定式未表达的主语一致。由于格一致通常被认为是句法的（而数和性的一致可能是语义的），Creider & Hudson (2006) 得出结论：不定式的未表达主语仍然必须出现在句法中。从 LFG 视角看这并不令人惊讶，但在 DG 中似乎并未被普遍接受。例如不清楚功能生成描写会如何处理这类数据，因为空词只在构造层插入，而那里没有格特征。

#sec[词序与 DG、LFG 的生成能力]

在大多数依存语法版本中，假定依存结构的节点本身没有线性次序：依存关系并不蕴含中心词与其依存词之间的特定线性顺序，而可以与不同的表层线性化相关联。这一观点可追溯到 Tesnière (1959: 第 7 章)，他严格区分结构次序（依存）与线性次序。主要例外是功能生成描写，它即便在构造层也假定节点上的线性次序，以捕捉信息结构。

但即便依存结构的节点没有线性次序，约束依存结构与线性化之间的关系仍是可能的（而且对大多数语言是必要的）。一个广受讨论的约束是投射性#box[#footnote[这一术语似乎源于 P. Ihm 和 Y. Lecerf 的技术报告 “Eléments pour une grammaire générale des langues projectives”，Bruxelles 1960，但我未能找到这篇论文。]]（projectivity）。

#ex(13)[
  #block(width: 100%, inset: (left: 0.5em, right: 0.3em), stroke: (left: 1.4pt + luma(120)))[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    依存图是投射的（projective），当且仅当对于它包含的每条边 #box[$n_h arrow.r n_d$]，#box[$n_h$] 支配所有出现在 #box[$n_h$] 与 #box[$n_d$] 之间的节点（其中支配是边/依存关系的传递闭包）。
  ]
]

Gaifman (1965) 的一个早期结果表明，投射依存语法弱等价于上下文无关语法#box[#footnote[另见 Hays (1964)。]]。 这一结果实际上可能导致了对依存语法兴趣的缺乏，因为二十世纪六七十年代人们普遍认为（并在八十年代最终证明）自然语言不是上下文无关的。另一方面，对完全没有线性化约束的依存语法#box[#footnote[正如我们将在第 4 节看到的，这在数据驱动分析中不是问题，因为它绕过了识别问题，直接旨在提供上下文上合理的分析。]]（因而允许任意不连续性）的识别问题是 NP 完全的（Neuhaus & Bröker 1997）。

随着 2000 年代依存语法日益流行，这促使人们在严格投射性与任意非投射性之间寻找中间线性化约束。一类重要约束基于块度（block degree）概念（Holan et al. 1998）。直观地说，例 (13) 定义的投射性确保 #box[$n_h$] 的子图（即 #box[$n_h$] 及其支配的节点集合）形成由相邻节点构成的单个块。我们可以改为允许子图形成两个相邻节点块，中间被一段连续词串打断。我们说 #box[$n_h$] 的块度为 2；依存树的块度是其任何节点的最高块度。等价地，我们可以说间隙度（gap degree），即块度减 1（即允许的间隙数）。例 (14) 用拉丁语例子说明这一点。

#ex(14)[
  #grid(columns: (1.6em, 1fr), column-gutter: 0.35em, align: (left + top, left + top),
    [a.],
    [
      #text(size: 8.8pt, style: "italic")[Latin]
      #v(0.15em)
      #grid(columns: (auto, auto, auto, auto), column-gutter: 0.85em, row-gutter: 0.4em, align: center,
        [Mihi], [nullus], [est], [terror],
        text(size: 8.0pt, fill: luma(75))[me.dat], text(size: 8.0pt, fill: luma(75))[none.nom], text(size: 8.0pt, fill: luma(75))[is], text(size: 8.0pt, fill: luma(75))[fear.nom]
      )
      #v(0.25em)
      ‘我没有恐惧。’
    ],
    [b.],
    align(center)[
      #canvas(length: 1cm, {
        let xs = (0, 1.7, 3.4, 5.1)
        let ws = ([mihi], [nullus], [est], [terror])
        for i in range(4) { dw(xs.at(i), 0, ws.at(i), size: 8.8pt) }
        drootd(xs.at(2), 0.22, 1.5)
        darc(xs.at(2), xs.at(0), 0.2, 0.55, [obl])
        darc(xs.at(2), xs.at(3), 0.2, 0.55, [subj])
        darc(xs.at(3), xs.at(1), 0.2, 1.0, [adj])
      })
    ]
  )
]

est 的间隙度为 0，因为它的子图是连续的；但 terror 的间隙度为 1，因为它的子图中有一个间隙——est 介于 terror 与 nullus 之间，却不受 terror 支配。因此整棵树的间隙度为 1。

为了研究能够生成像 (14) 这样结构的依存语法的计算复杂性，以及它们与 LFG 语法的关系，方便的做法是使用允许不连续性的基于短语结构的系统，即所谓的线性上下文无关重写系统（LCFRS，Vijay-Shanker et al. 1987）或其记法变体多重上下文无关语法（MCFG，Seki et al. 1991）。MCFG 形式系统是 CFG 的推广，它保留普通 CFG 产生式以表达范畴结构，但使用显式的产出函数（yield function）来从女儿的产出计算母亲的产出。在普通 CFG 中，产出计算与范畴形成混在一起：例如规则 DP → D NP 既表示范畴 DP 由 D 和 NP 构成，也表示所得 DP 的产出由 D 和 NP 的产出连接而成。因此，CFG 实际上可以看作以连接为唯一产出函数#box[#footnote[面向语言学的易懂介绍见 Clark (2014)，更形式化的介绍见 Kallmeyer (2010: 第 6 章)。]]的 MCFG。

为了允许更大的表达力，MCFG 允许产出为字符串元组。例如，我们可能想说 DP 的产出是由 D 和 NP 的产出组成的对（2 元组）。这个对随后将成为进一步产出函数的输入，这些函数应用于右侧含 DP 的产生式。更一般地，我们可以允许产出为字符串的 #box[$n$] 元组。有趣之处在于，MCFG 中的产出分量与相应依存结构中的块之间有密切对应关系。我们可以从依存树中提取 MCFG 规则，如 Kuhlmann (2013) 所示，那里给出了形式化阐述。这里我只提供例 (14b) 中树如何产生表 1 中规则的直观理解。

#tableblock(1, [从例 (14b) 的树中提取的规则], table(
  columns: (auto, auto, auto),
  column-gutter: 1.6em, row-gutter: 0.45em,
  align: left + horizon,
  stroke: none,
  th[规则], th[产出函数], th[紧凑记法],
  tc[$"adj" arrow.r g()$], tc[$g = ⟨ "nullus" ⟩$], tc[$"adj" arrow.r ⟨ "nullus" ⟩$],
  tc[$"obl" arrow.r h()$], tc[$h = ⟨ "mihi" ⟩$], tc[$"obl" arrow.r ⟨ "mihi" ⟩$],
  tc[$"subj" arrow.r i("adj")$], tc[$i = ⟨ x_1, "terror" ⟩$], tc[$"subj" arrow.r ⟨ x_1, "terror" ⟩ (upright("adj"))$],
  tc[$"root" arrow.r j("obl" thin "subj")$], tc[$j = ⟨ x_1 y_1 thin "est" thin y_2 ⟩$], tc[$"root" arrow.r ⟨ x_1 y_1 thin "est" thin y_2 ⟩ (upright("obl subj"))$],
))

观察例 (14b) 中的 nullus，我们看到它没有依存词，因此第一条规则右侧是一个将产出固定为字符串 nullus 的常函数，mihi 类似。对 terror 来说情况更有趣。它带一个依存词 adj，因此其产出函数 #box[$i$] 依赖于该自变量的值。具体地说，节点 terror 的产出是一个元组#box[#footnote[约定是：用 #box[$x$] 表示第一个依存词的产出，用 #box[$y$] 表示第二个依存词的产出，并用指向产出各块的索引作为这些变量的下标。]]，由 adj 依存词的产出（记作 #box[$x_1$]） 和字符串 terror 组成。最后，动词带两个自变量 subj 和 obl。其产出由以下各项连接而成：obl 的产出（即 #box[$x_1$]）、subj 的第一个分量（即 #box[$y_1$]）、字符串 est，以及 subj 的第二个分量（#box[$y_2$]）。

利用表 1 中的规则，我们可以构造例 (15) 中的 MCFG 派生树。

#ex(15)[
  #ctreebox(ctree(spread: 1.2, (
    [$⟨x_1 y_1 "est" y_2⟩$],
    [$⟨"mihi"⟩$],
    ([$⟨x_1, "terror"⟩$], [$⟨"nullus"⟩$])
  )))
]

但请注意，由于该 MCFG 语法是词汇化的，即每条规则恰好引入一个词汇项，所以例 (15) 中的树与例 (14b) 中的依存树同构。换言之，一个词汇化的 MCFG 可以直接解释为一种同时约束词序的依存语法。

这使我们能够比较依存语法与其他形式系统的生成能力和分析复杂性。在对不连续性施加合理约束 的情况下，MCFG 的表达力仅取决于语法的最大块度#box[#footnote[即良嵌套性（wellnestedness）；若不存在线性上重叠的不相交子树，则树是良嵌套的。]]，从而产生 #box[$k$]-MCFG 的层级，其中 #box[$k$] 是语法中最复杂产出函数的块度。结果表明，2-MCFG（因而最多允许一个间隙的依存语法）弱等价于树邻接语法和“经典”组合范畴语法，正如 Bodirsky et al. (2005)#box[#footnote[另见 Kuhlmann (2007, 2010)。]] 所证明的。

从 LFG 视角看更有趣的是，还有一个结果表明 LFG 语法的一个子类，即所谓的有限复制 LFG（finite copying LFGs），可以转换为弱等价的 MCFG/LCFRS（Seki et al. 1993）。有限复制 LFG 对允许的功能标注有相当严格的限制，特别是它们不允许中心词标注（#box[$arrow.t = arrow.b$]）或重入，并且还施加一项关键约束：语法对对应于单个 f-结构的 c-结构节点数目设定上界。Wedekind & Kaplan (2020) 表明，只要这些约束是非构造性的，就可以在仍允许中心词标注和重入的同时施加这一上界。这允许使用语言工作中常用的大多数功能等式，包括形如 #box[$(arrow.t "f" thin "g") = (arrow.t "h")$] 的功能控制等式。Wedekind & Kaplan (2020) 称这些语法为 #box[$k$]-有界 LFG，并证明对任意 #box[$k$]-有界 LFG 都可以构造一个弱等价的 #box[$k$]-MCFG。此外，MCFG 规则可以标注功能描写，使我们能够构造相应 #box[$k$]-有界 LFG 指派给句子的 f-结构，从而得到强等价的 MCFG。

这些结果使我们能够以精确方式比较依存语法和 LFG。首先，依存语法与 #box[$k$]-有界 LFG 弱等价。然而，尽管可以从依存语法和 #box[$k$]-LFG 两者构造强等价的 MCFG，却并非可以从 LFG 构造强等价的依存语法。把 MCFG 解释为依存语法依赖于唯一的词汇化：每条规则包含单个被解释为中心词的词汇项。Wedekind & Kaplan (2020) 从 LFG 构造的 MCFG 并不是以这种方式词汇化的。它们确实包含可以识别中心词的功能描写，但由于 LFG 允许共中心词，中心词并不保证唯一。此外，从 LFG 构造的 MCFG 中的功能描写可能包含重入，即具有不止一个中心词的词，这在依存语法一侧没有解释，从而丢失信息。最后一个小点是，Kuhlmann 把 MCFG 解释为依存语法时并未涉及边标签；把 LFG 的普通功能指派解释为这样的标签将是自然且直接的。

总之，形式分析告诉我们，#box[$k$]-有界 LFG 与依存语法之间的差异恰恰在于是否存在共中心词和重入，这些从语言学观点看提供了重要信息。最后应当指出，限制为 #box[$k$]-有界 LFG 虽然保留了许多（也许是大多数）语言现象的覆盖，却并非无关紧要。Rambow (2014) 论证说，德语和其他自由词序语言中出现的无界乱序超出了 MCFG（以及一般轻度上下文敏感语法形式系统）的生成能力，因而也超出了 #box[$k$]-有界 LFG 的能力。

通过 MCFG 比较依存语法与 LFG 从其他观点看也很有趣。正如 Wedekind & Kaplan (2020) 所指出的，把 LFG 转换为 MCFG 的效果是预先计算 f-结构与 c-结构之间的互动，并构造一种语法，它识别且仅识别其 f-描写可满足的 c-结构。从实践观点看，这在分析中可能是一个优势。但从理论 LFG 的视角看，可以认为 MCFG 以及由它们产生的依存语法把 c-结构与 f-结构混为一谈，使语言概括更难陈述。LFG 投射架构的优势恰恰在于“以分解且模块化的方式，借助相互关联但适当不同的表征，来解释重要的语言概括”（Kaplan 1989: 309）。从依存语法一侧看，这些形式结果为它提供了一个选择：Kuhlmann 向 MCFG 的转换使得在单一组件中用词序描写来丰富依存语法成为可能；而 Wedekind & Kaplan (2020) 的结果表明，MCFG 可以“模块化”为词序组件和功能组件（鉴于 MCFG 正是通过分离支配与线性化来推广 CFG，这并不令人惊讶），从而得到非常接近 LFG 的东西。无论哪种方式，形式分析都揭示了两个框架之间的相似与差异。原则上，这为理论层面的相互借鉴铺平了道路，但实践中这种收益受到如下事实的限制：正如我在第 1 节指出的，依存语法学家通常不按照生成其关心构式的（形式或非形式）规则来思考，而满足于给出整体结构的分析。

#sec[计算语言学中的 DG 与 LFG]

#subsec[数据驱动依存分析]

在计算方面，DG 与 LFG 及大多数其他形式语言学传统之间也存在类似差异，即人们普遍对开发能够生成或分析语言的形式语法兴趣不大。这方面有一些例外：在约束依存语法（Maruyama 1990）框架中，例如有一个宽覆盖的德语分析器（Foth et al. 2005）；约束语法（Karlsson et al. 1995）则是一个广泛使用的系统，已为各种语言创建了实现语法。这些语法中有许多满足于给词指派句法功能标签而不构建完整句法树，但即便如此，许多已被证明在实际任务中有用。

然而，DG 在计算语言学中的主导用途与机器学习方法密切相关，在这些方法中计算机从人工标注数据中寻找模式。对这类方法而言，只要标注者为语料提供逐例分析，而实际上不抽象出会生成这些分析的规则，就足够了。一致性仍是一个目标，因为它使模式更易学习，但它并不像基于语法的标注那样被强制执行——例如典型的 LFG 分析库（parsebank）创建场景，标注者在底层语法提供的备选分析之间作选择。

正如我们截至目前已多次看到的，核心依存句法的约束——唯一的母亲以及节点与词符之间的一一对应——意味着许多理论上相关的区分无法被编码。另一方面，这使标注任务更容易，因为标注者不必接受绘制这些区分的训练。其结果通常也更容易被最终用户获取：基于语法的树库虽然包含比依存树多得多的信息，但这些信息通常以特定理论框架编码，对未受过该框架训练的用户并不总是容易获取。简言之，核心依存树在实践考量与理论深度之间提供了一种权衡，这对许多较深语言学区分并不太重要的应用可能很有吸引力。

此外，简单的目标结构使得训练非常高效的统计依存分析器成为可能。这种方法与 Kuhlmann (2013) 在 DG 中发展的形式语法方法（我们在第 3 节看到）根本不同。数据驱动分析器从人工标注中学习，并试图提供上下文中最为合理的分析，而不判断可接受性或枚举可能的分析。在这种语境下，非投射依存不是问题，并且可以被高效捕捉（McDonald et al. 2005）。Nivre (2008) 引入了能在输入线性时间内产生投射依存分析的算法，以及允许非投射分析并在二次时间内运行的算法。这些结果导致了对依存分析的巨大兴趣增长，依存分析很快在计算语言学的统计方法中占据主导地位。

数据驱动分析需要标注数据，过去十年中可用的依存树库数量大幅增加，尤其由通用依存（UD）计划#box[#footnote[见 https://universaldependencies.org/ 以及 de Marneffe et al. (2021)。]]推动。 UD 从英语的 Stanford 依存关系（de Marneffe & Manning 2008）发展而来（这意味着它有一定程度的 LFG 遗产），旨在创建一种可跨语言使用的标注方案。虽然它主要由 NLP 研究中的实践考量驱动，近年来也被用于语言学研究（例如 Hahn et al. 2020, Berdicevskis & Piperski 2020）。

截至 2.9 版（2021 年 11 月），UD 包含来自 122 种语言的 217 个树库。与 LFG 的 ParGram 方法比较#box[#footnote[关于 ParGram 的更多内容，见 Forst & King 2023 [本卷]。]]，可以看出这一方法的优缺点。 借助以 DG 提供逐例分析而非抽象语法的悠久传统，它实现了前所未有的覆盖广度。另一方面，这些分析比 LFG 语法提供的更浅，而缺乏底层语法使 UD 计划更容易在树库内部和树库之间出现不一致。

#subsec[把 LFG 分析库转换为依存树库]

LFG 和 DG 两种格式的标注资源的存在，使我们能够从不同于第 3 节所采用形式语言方法的另一视角来研究二者差异。本节考察把基于 LFG 的资源转换为依存结构的工作，以了解两种格式如何比较，以及在转换为表达力较弱的 DG 格式时信息能在多大程度上得到保留。

为完整起见，我们提到也有一些工作是对依存结构加以丰富以得到 LFG 结构，例如 Forst (2003) 和 Haug (2012)。然而，Forst 和 Haug 都从相对丰富的依存标注（带次级边）出发，因此转换为 f-结构并不困难，其他问题更为重要（例如 Haug 从依存表征创建 c-结构）。

已经开发出若干把 LFG 结构转换为依存结构的算法。这里我讨论 Meurer (2017) 和 Przepiórkowski & Patejuk (2020)#box[#footnote[Dione (2020) 提出了一种结合 Meurer (2017) 与 Przepiórkowski & Patejuk (2020) 的方法。较早的工作见 Øvrelid et al. (2009) 和 Çetinoǧlu et al. (2010)。]] 的两种近期方法， 它们以有趣的方式形成对比，因为 Meurer 从 c-结构出发，而 Przepiórkowski 和 Patejuk 从 f-结构出发。两者都是自然的起点：f-结构表示语法功能，正如目标依存结构一样；但 c-结构的优势在于其末端节点与句子各词一一对应，正如依存结构中一样。两种算法都针对 UD 采用的特定依存标注风格，但分两步进行：首先创建依存结构，然后修改该结构以符合 UD 中选定的精确表征。这里我们聚焦第一步。为说明两种算法如何工作，我们考虑例 (16)–(17) 中的 LFG 结构。

#ex(16)[
  #ctreebox(ctree(spread: 1.25, (
    [IP],
    ([NP1 #linebreak() #text(size: 6.6pt)[#box[$(arrow.t "topic") = arrow.b$]]],
      ([N #linebreak() #text(size: 6.6pt)[#box[$arrow.t = arrow.b$]]],
        ([this #linebreak() #text(size: 6.6pt)[#box[$arrow.t = arrow.b$]]]))),
    ([IP #linebreak() #text(size: 6.6pt)[#box[$arrow.t = arrow.b$]]],
      ([NP2 #linebreak() #text(size: 6.6pt)[#box[$(arrow.t "subj") = arrow.b$]]],
        ([N #linebreak() #text(size: 6.6pt)[#box[$arrow.t = arrow.b$]]],
          ([John #linebreak() #text(size: 6.6pt)[#box[$arrow.t = arrow.b$]]]))),
      ([V′ #linebreak() #text(size: 6.6pt)[#box[$arrow.t = arrow.b$]]],
        ([V #linebreak() #text(size: 6.6pt)[#box[$arrow.t = arrow.b$]]],
          ([wants #linebreak() #text(size: 6.6pt)[#box[$arrow.t = arrow.b$]]])),
        ([VP #linebreak() #text(size: 6.6pt)[#box[$(arrow.t "xcomp") = arrow.b$]]],
          ([PART #linebreak() #text(size: 6.6pt)[#box[$arrow.t = arrow.b$]]],
            ([to #linebreak() #text(size: 6.6pt)[#box[$arrow.t = arrow.b$]]])),
          ([V #linebreak() #text(size: 6.6pt)[#box[$arrow.t = arrow.b$]]],
            ([see #linebreak() #text(size: 6.6pt)[#box[$arrow.t = arrow.b$]]]))))
      )
    )
  )))
]

#ex(17)[
  #align(center)[
    #zfs(
      ("pred", "‘want〈subj, xcomp〉’"),
      ("topic", fsr(1, ("pred", "‘pro’"))),
      ("subj", fsr(2, ("pred", "‘John’"))),
      ("xcomp", fs(
        ("pred", "‘see〈subj, obj〉’"),
        ("subj", $#rn(1)$),
        ("obj", $#rn(2)$)
      ))
    )
  ]
]

在 Meurer 的方法中，第一步是通过递归地用由标注 #box[$arrow.t = arrow.b$] 确定的功能中心词节点替换每个非终结节点，来“词汇化”c-结构树。对于 (16) 中的 IP、NP1 和 NP2 这很直接：wants、this 和 John 通过不间断的 #box[$arrow.t = arrow.b$] 链分别与这些节点唯一相连。但更一般地，这里的挑战与词汇化由 Wedekind-Kaplan 构造得到的 MCFG 时相同：共中心词和中心词缺失意味着可能没有唯一的女儿可提升。为在这种情况下找到唯一中心词，算法如下：1）如果 #box[$x$] 没有女儿是功能中心词，则把 #box[$x$] 的所有女儿都附着到 #box[$x$] 的母节点并继续；2）如果 #box[$x$] 有不止一个女儿是功能中心词，选择嵌入路径最短的那个；3）如果仍并列，选择最左边的节点。对我们的例子中的 VP，适用情形 3，我们选择 to 作为中心词；因此它被提升到 VP 节点，而 see 只被提升到 V 节点。这些提升操作得到例 (18) 中的树。

#ex(18)[
  #ctreebox(ctree(spread: 1.1, (
    [wants],
    [this],
    [John],
    ([to], [see])
  )))
]

然后我们需要给边加标签。Meurer 的算法通过用从 #box[$phi (x)$] 到 #box[$phi (y)$] 的 f-结构路径标注所得树中节点 #box[$x$] 与其女儿 #box[$y$] 之间的边来做到这一点。因此，从 John 到 wants 的边被标为 subj，因为那是从 wants 的 f-结构到 John 的 f-结构的路径。但由于 f-结构中的重入，两个 f-结构之间的路径并不总是唯一的：例如，从 wants 的 f-结构到 this 的 f-结构有一条标为 topic 的路径，但也有另一条标为 xcomp obj 的路径。在这种情况下，Meurer 选择只包含语法功能（即不含话语功能）的最短路径；在我们的例子中，这得到复合标签 xcomp.obj，其中 f-结构路径的两个元素用点连接。共中心词给标注方法带来另一个问题：to 和 see 共享同一个 f-结构，因此没有路径。在这种情况下使用虚拟关系 =。

该算法产生一个带复合标签的投射依存图，如例 (19) 左侧所示。下一步，解析复合标签并相应地附着节点，可能引入非投射性。在我们的例子中，当复合关系 xcomp.obj 被解析时，我们得到例 (19) 右侧的非投射树。

#ex(19)[
  #grid(columns: (1fr, auto, 1fr), column-gutter: 0.3em, align: horizon)[
    #align(center)[
      #canvas(length: 1cm, {
        let xs = (0, 1.15, 2.35, 3.55, 4.75)
        let ws = ([This], [John], [wants], [to], [see])
        for i in range(5) { dw(xs.at(i), 0, ws.at(i), size: 8.2pt) }
        drootd(xs.at(2), 0.22, 1.55)
        darc(xs.at(2), xs.at(0), 0.18, 1.05, [xcomp.obj])
        darc(xs.at(2), xs.at(1), 0.18, 0.55, [subj])
        darc(xs.at(2), xs.at(3), 0.18, 0.55, [xcomp])
        darc(xs.at(3), xs.at(4), 0.18, 0.45, [=])
      })
    ]
  ][
    →
  ][
    #align(center)[
      #canvas(length: 1cm, {
        let xs = (0, 1.15, 2.35, 3.55, 4.75)
        let ws = ([This], [John], [wants], [to], [see])
        for i in range(5) { dw(xs.at(i), 0, ws.at(i), size: 8.2pt) }
        drootd(xs.at(2), 0.22, 1.55)
        darc(xs.at(2), xs.at(0), 0.18, 1.05, [obj])
        darc(xs.at(2), xs.at(1), 0.18, 0.55, [subj])
        darc(xs.at(2), xs.at(3), 0.18, 0.55, [xcomp])
        darc(xs.at(3), xs.at(4), 0.18, 0.45, [=])
      })
    ]
  ]
]

这随后是最后一步的输入，其中依存树按 UD 标注标准规范化。

相比之下，Przepiórkowski & Patejuk (2020) 从已经表示句法依存的 f-结构出发。这意味着挑战不同，即把 f-结构的节点与句子的词（目标依存图的节点）匹配起来。f-结构节点可能对应于零个、一个或多个词；它们由 #box[$phi^(-1)$] 给出，而 #box[$phi^(-1)$] 是源标注的一部分。不对应任何词的 f-结构（例如代词脱落中）可以在依存结构中直接忽略；但对于对应于不止一个词的 f-结构，必须识别出将在相应依存结构中取代 f-结构的“真正”中心词，并用适当关系附着 #box[$phi^(-1)$] 中的其他词。基本算法很简单：如果 #box[$phi^(-1)$] 中有动词词元，选择它作为真正中心词；否则选择名词或形容词词元；否则选择显性词汇连词。然后其他节点以按其自身前终结范畴命名的关系附着到真正中心词上。这从例 (17) 的 f-结构得到例 (20) 中的结构。

#ex(20)[
  #align(center)[
    #canvas(length: 1cm, {
      let xs = (0, 1.15, 2.35, 3.55, 4.75)
      let ws = ([This], [John], [wants], [to], [see])
      for i in range(5) { dw(xs.at(i), 0, ws.at(i), size: 8.4pt) }
      drootd(xs.at(2), 0.22, 1.45)
      darc(xs.at(2), xs.at(0), 0.2, 0.95, [TOPIC])
      darc(xs.at(2), xs.at(1), 0.2, 0.5, [SUBJ])
      darc(xs.at(2), xs.at(3), 0.2, 0.55, [XCOMP])
      darc(xs.at(3), xs.at(4), 0.2, 0.45, [PART])
      darc(xs.at(4), xs.at(0), -0.15, -0.85, [OBJ])
    })
  ]
]

正如我们所见，Przepiórkowski & Patejuk (2020) 算法的输出不是树，而是图，其中所有 f-结构关系都得到保留，包括指向 this 的两条入边。这被用来生成允许此类图结构的增强型 UD；但输出也会被修剪以产生基本 UD 结构。

(19)–(20) 说明了转换第一步的输出，其目标是产生所需的数据结构，即词之上的依存树或图。如前所述，下一步是把该结构规范化到 UD 标注标准的具体要求。从我们的观点看这不太有趣，但值得考察几个主题，它们显示了标准 LFG 方案与以 UD 为代表的依存语法共同体所作选择之间的分歧。

第一，UD 奉行实词优先（primacy of content words）。这意味着实词通常是功能词的中心词，例如在由助动词与动词、adposition 与名词、限定词与名词构成的结构中，如第 1 节例 (2) 下方图所示。此外，功能词之间不存在嵌套结构，因此在有多个助动词的结构（may have been understood）中，所有助动词都直接附着到词汇动词上。虽然 UD 在所有情况下都采用这一原则，在依存语法方法中可能较为极端，但在其他框架中也能找到对其中某些结构的类似分析。相比之下，LFG 文献中不存在此类分析，除了名词—限定词结构（限定词常被分析为名词的 spec 依存词）：功能词通常要么是共中心词，要么是单独的中心词，以词汇词作为其依存词。例如，有把助动词分析为共中心词的方案，它们指定 f-结构的特征，而词汇动词贡献 pred；也有替代分析把助动词当作带 xcomp 依存词的中心词，可能形成以词汇动词结尾的级联序列。

事实上，功能词的共中心词分析与 UD 依存分析之间的差异相当小，这由 Przepiórkowski & Patejuk (2020) 的转换程序揭示出来。在具有功能共中心词的 f-结构中，转换时会选择词汇中心词作为中心词，因此功能词最终会成为依存词。而且，鉴于 UD 对多个功能词使用平坦结构#box[#footnote[https://universaldependencies.org/u/overview/syntax.html]]，这意味着两种表征或多或少等价——UD 文档也提出了这一点， 其中说功能词关系不同于实词之间的依存关系，实际上形成 Tesnière 式的核心（nuclei）。

这反过来为理论上的相互借鉴打开了大门。在两种分析之间作选择的良好标准是什么？UD 的论点是实词优先最大限度地提高跨语言平行性，LFG 文献中也提出过完全相同的论点（Butt et al. 1996）。另一方面，Dyvik (1999) 反驳说，这导致语言普遍性概念成为规定性的而非经验性的，并且可能导致语言内部缺乏动因的分析。最近 Osborne & Gerdes (2019) 批评 UD 方法，主张功能词应当始终作中心词。他们显然不知道关于该主题的 LFG 文献，也许是因为它是以共中心词与 xcomp 的对立来表述的。但正如我们所见，共中心词分析与 UD 式标注之间差异很小，因此在 LFG 语境中提出的论点当然也适用于 DG 共同体。

转换算法得到的初始依存关系与目标 UD 结构之间的另一主要分歧涉及并列。这里 LFG 使用一种额外的数据结构——集合，它在标准依存语法或 UD 中没有对应物（尽管如我们上面所见，Tesnière 的连接接近于此）。依存文献中有许多相互竞争的并列分析#box[#footnote[以及（UD 之前的）依存树库中的分析，参见 Popel et al. (2013)。]]， 这也许表明依存树的基本数据结构不适合建模并列，正如 Tesnière 所论证的。UD 的选择是把第一个并列项作为中心词，并用特殊依存关系 conj 把其他并列项附着到它上面，而连词和标点符号则分别用 cc 和 punct 附着到其后的并列项上。已知这种标注风格不能捕捉所有重要结构差异，例如第一个并列项的依存词与多个并列项共享的依存词之间的区别，或不同类型的嵌套并列。转换程序暴露了这种表达力缺失，但也使量化其影响成为可能。正如 Przepiórkowski & Patejuk (2020) 所观察到的#box[#footnote[关于如何在 UD 中捕捉嵌套并列的提议，见 Przepiórkowski & Patejuk (2019)。]]，波兰语 LFG 结构库中 21,732 个话语里只有 12 个受影响。

更一般地，Przepiórkowski & Patejuk (2020) 得出结论：从 LFG 转换为（增强型）UD 的信息损失实际上可以忽略不计，代词脱落结构除外。随着 UD 计划继续扩展，因此存在相当大的理论相互借鉴潜力。

#sec[语义]

Tesnière 总体上对意义的关注远少于对结构的关注，但在多处确实谈到语义依存。几种依存语法版本（功能生成描写、意义—文本理论）承接了这一点，并运行一个独立的语义结构层级。还有各种基于图的语义表征语言，如抽象语义表征（AMR，Banarescu et al. 2013），它们可以说是不带伴随句法表征的语义依存表征。所有这类语义依存图，无论是否与句法耦合，都与 LFG 及大多数其他形式框架所使用的标准基于逻辑的意义形式化有相当大的不同。这里不再进一步讨论它们。

Robaldo 的依存树语义（Robaldo 2006）更接近形式语义的标准概念，因为它旨在把依存树转换为可在模型论上解释的结构。但就与 LFG 比较而言，更有趣的是注意到 Bröker (2003: 308) 在讨论依存语法的形式基础时曾简要提出，依存树与 LFG 功能结构之间的相似性可能使 Glue 语义（Dalrymple et al. 1993, Dalrymple 1999；另见 Asudeh 2023 [本卷]）应用于依存语法成为一个有前景的研究领域。Gotham & Haug (2018) 充实了这一想法，并展示如何把通用依存与部分组合话语表征理论（Haug 2014）结合起来。

在形式方面，这种应用几乎没有（如果有的话）障碍。Glue 语义背后的基本思想是让线性逻辑项引导相应 λ 项的组构。在一阶 Glue 设定中，线性逻辑的项是 f-结构，原子公式通过把谓词应用于 f-结构而形成（在类型论术语中，这些谓词起一元类型构造器的作用），复合公式用 #box[$⊸$] 构成，#box[$⊸$] 起二元函数类型构造器的作用。考虑例 (21)，它给出 Everybody loves somebody 的意义、依存结构和 f-结构。我们用 #box[$e_1$] 表示 #box[$e(1)$]，即把类型构造器/谓词 #box[$e$] 应用于索引为 1 的句法对象/项。

#ex(21)[
  [a.] #grid(columns: (auto, auto, auto), column-gutter: 1.2em, row-gutter: 0.35em, align: (left + horizon, left + horizon, left + horizon),
    [everybody], [$lambda P. forall x. "person"(x) arrow.r P(x)$], [$(e_1 ⊸ t_2) ⊸ t_2$],
    [somebody], [$lambda P. forall x. "person"(x) and P(x)$], [$(e_3 ⊸ t_2) ⊸ t_2$],
    [loves], [$lambda x. lambda y. "love"(x, y)$], [$e_1 ⊸ e_3 ⊸ t_2$]
  )\
  [b.] #align(center)[
    #canvas(length: 1cm, {
      let xs = (-2.2, 0, 2.2)
      dw(xs.at(0), 0, [everybody], size: 8.6pt); dw(xs.at(1), 0, [loves], size: 8.6pt); dw(xs.at(2), 0, [somebody], size: 8.6pt)
      drootd(xs.at(1), 0.22, 1.05)
      darc(xs.at(1), xs.at(0), 0.2, 0.5, [subj])
      darc(xs.at(1), xs.at(2), 0.2, 0.5, [obj])
    })
  ]\
  [c.] #align(center)[
    #zfs(
      ("pred", "‘love〈subj〉’"),
      ("subj", fsv(("pred", "‘everybody’"))),
      ("obj", fsv(("pred", "‘somebody’")))
    )
  ]
]

显然，把例 (21a) 中的 Glue 类型解释在例 (21b) 的依存树上，还是解释在例 (21c) 的 f-结构上，并无区别：两种情况下我们只需要在索引 1、2、3 与相应 f-结构或依存节点之间建立相同映射。

然而，虽然两种理论的形式性质足够相似，使 Glue 语义可用于 LFG 和 DG，但一个实际考量是依存树通常不包含我们在相应 f-结构中找到的所有语义相关信息。控制结构就是一个例子 (22)。

#ex(22)[
  #align(center)[
    #canvas(length: 1cm, {
      let xs = (0, 1.85, 3.25, 4.35, 5.85, 7.05)
      let ws = ([Abrams], [persuaded], [the], [dog], [to], [bark])
      for i in range(6) { dw(xs.at(i), 0, ws.at(i), size: 8.6pt) }
      drootd(xs.at(1), 0.22, 1.5)
      darc(xs.at(1), xs.at(0), 0.2, 0.55, [subj])
      darc(xs.at(1), xs.at(3), 0.2, 0.55, [obj])
      darc(xs.at(3), xs.at(2), 0.2, 0.45, [det])
      darc(xs.at(1), xs.at(5), 0.2, 1.0, [xcomp])
      darc(xs.at(5), xs.at(4), 0.2, 0.45, [mark])
    })
  ]
]

例 (22) 中的依存树缺少 the dog 是 to bark 的主语这一信息。然而，标签 xcomp 确实告诉我们 to bark 缺失的主语是 persuaded 的一个依存词。因此，我们最多只能引入一个话语指称 #box[$x_2$]，它是不定式小句的主语，并且必须与主句事件中的某个参与者相关联，但除非我们能获得 persuade 是宾语控制动词的词汇信息，否则不知道究竟与哪一个相关联。我们看到，可以补偿依存树中的一部分信息损失，但结果只有在拥有其他词汇信息源时才有用：依存树本身通常并不附带 Glue（以及其他形式语义理论）所需的丰富语义词汇条目。更多细节请参见 Gotham & Haug (2018)。

#sec[总结]

我们已经看到，用于分析功能句法的基本关系——DG 中的依存关系与 LFG 中的语法功能——在形式上与概念上都非常相似。然而，DG 工作中常见的对核心依存关系的关注，使其他分析层级的发展不如 LFG 充分。尤其是词序尚未受到太多关注，但我们已经看到，可以通过词汇化 MCFG 对它进行有趣的约束，这为与同样可转换为 MCFG 的 LFG 提供了比较点。把 LFG 分析库转换为依存树库的工作也提供了另一个比较点。最后，我们看到了 DG 与 LFG 的相似性也意味着它们可以使用相同的句法—语义接口，即 Glue 语义。

总而言之，两种理论之间相当大的相似性表明，存在充分的空间进行互惠的讨论，尤其是如果 DG 在计算语言学中日益广泛的使用能激发对理论 DG 的相应兴趣的话。

#sec[致谢]

感谢两位匿名审稿人、一位非匿名审稿人（Adam Przepiórkowski）以及编辑 Mary Dalrymple 对本章前一版本提出的非常有帮助的意见。

#refhead()

#refitem[Asudeh, Ash. 2023. Glue semantics. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 651–697. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185964.]

#refitem[Banarescu, Laura, Claire Bonial, Shu Cai, Madalina Georgescu, Kira Griffitt, Ulf Hermjakob, Kevin Knight, Philipp Koehn, Martha Palmer & Nathan Schneider. 2013. Abstract Meaning Representation for sembanking. In Proceedings of the 7th Linguistic Annotation Workshop and Interoperability with Discourse, 178–186. Sofia: Association for Computational Linguistics. https://www.aclweb.org/anthology/W13-2322.]

#refitem[Berdicevskis, Aleksandrs & Alexander Piperski. 2020. Corpus evidence for word order freezing in Russian and German. In Proceedings of the fourth workshop on Universal Dependencies (UDW 2020), 26–33. Barcelona: Association for Computational Linguistics. https://aclanthology.org/2020.udw-1.4.]

#refitem[Bodirsky, Manuel, Marco Kuhlmann & Mathias Möhl. 2005. Well-nested drawings as models of syntactic structure. In James Rogers (ed.), Proceedings of FG-MoL 2005: The 10th conference on Formal Grammar and the 9th meeting on Mathematics of Language, 195–203. Stanford: CSLI Publications. http://cslipublications.stanford.edu/FG/2005/bodirsky.pdf.]

#refitem[Bröker, Norbert. 1998. How to define a context-free backbone for DGs: Implementing a DG in the LFG formalism. In Processing of dependency-based grammars. https://aclanthology.org/W98-0504.]

#refitem[Bröker, Norbert. 2003. Formal foundations of dependency grammar. In Vilmos Ágel (ed.), Dependency and valency (Handbook of Linguistics and Communication Sciences 25), 294–310. Berlin: De Gruyter.]

#refitem[Butt, Miriam, María-Eugenia Niño & Frederique Segond. 1996. Multilingual processing of auxiliaries in LFG. In D. Gibbon (ed.), Natural language processing and speech technology: Results of the 3rd KONVENS conference, 111–122. Berlin: Mouton de Gruyter.]

#refitem[Çetinoǧlu, Özlem, Jennifer Foster, Joakim Nivre, Deirdre Hogan, Aoife Cahill & Josef van Genabith. 2010. LFG without c-structures. In NEALT proceedings, vol. 9, 43–54.]

#refitem[Chomsky, Noam. 1966. Cartesian linguistics: A chapter in the history of rationalist thought. New York: Harper & Row. DOI: 10.1017/cbo9780511803116.]

#refitem[Clark, Alexander. 2014. An introduction to multiple context free grammars for linguists. https://alexc17.github.io/papers/mcfgsforlinguists.pdf.]

#refitem[Covington, Michael A. 1984. Syntactic theory in the High Middle Ages. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511735592.]

#refitem[Creider, Chet & Richard Hudson. 2006. Case agreement in Ancient Greek: Implications for a theory of covert elements. In Kensei Sugayama & Richard Hudson (eds.), Word Grammar: New perspectives on a theory of language structure, 35–53. London: Continuum.]

#refitem[Dalrymple, Mary (ed.). 1999. Semantics and syntax in Lexical Functional Grammar: The resource logic approach (Language, Speech, and Communication). Cambridge, MA: The MIT Press. DOI: 10.7551/mitpress/6169.001.0001.]

#refitem[Dalrymple, Mary, Ronald M. Kaplan, John T. III Maxwell & Annie Zaenen (eds.). 1995. Formal issues in Lexical-Functional Grammar. Stanford: CSLI Publications.]

#refitem[Dalrymple, Mary, John Lamping & Vijay Saraswat. 1993. LFG semantics via constraints. In Proceedings of the 6th conference of the European chapter of the ACL (EACL 1993), 97–105. Association for Computational Linguistics. DOI: 10.3115/976744.976757.]

#refitem[de Marneffe, Marie-Catherine & Christopher D. Manning. 2008. The Stanford typed dependencies representation. In COLING 2008: Proceedings of the Workshop on Cross-framework and Cross-domain Parser Evaluation, 1–8. Manchester. DOI: 10.3115/1608858.1608859.]

#refitem[de Marneffe, Marie-Catherine, Christopher D. Manning, Joakim Nivre & Daniel Zeman. 2021. Universal Dependencies. Computational Linguistics 47(2). 255–308. DOI: 10.1162/coli_a_00402.]

#refitem[de Marneffe, Marie-Catherine & Joakim Nivre. 2019. Dependency grammar. Annual Review of Linguistics 5(1). 197–218. DOI: 10.1146/annurev-linguistics-011718-011842.]

#refitem[Dione, Cheikh M. Bamba. 2020. From LFG to UD: A combined approach. In Proceedings of the fourth workshop on Universal Dependencies (UDW 2020), 57–66. Barcelona: Association for Computational Linguistics. https://aclanthology.org/2020.udw-1.7.]

#refitem[Dyvik, Helge. 1999. The universality of f-structure: Discovery or stipulation? The case of modals. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’99 conference, 1–11. Stanford: CSLI Publications.]

#refitem[Forst, Martin. 2003. Treebank conversion – Establishing a testsuite for a broad-coverage LFG from the TIGER treebank. In Proceedings of the 4th International Workshop on Linguistically Interpreted Corpora (LINC-03) at EACL 2003, 205–216. Association for Computational Linguistics. https://www.aclweb.org/anthology/W03-2404.]

#refitem[Forst, Martin & Tracy Holloway King. 2023. Computational implementations and applications. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 1083–1123. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185986.]

#refitem[Foth, Kilian, Wolfgang Menzel & Ingo Schröder. 2005. Robust parsing with weighted constraints. Natural Language Engineering 11(1). 1–25. DOI: 10.1017/S1351324903003267.]

#refitem[Gaifman, Haim. 1965. Dependency systems and phrase-structure systems. Information and Control 8(3). 304–337. DOI: 10.1016/s0019-9958(65)90232-9.]

#refitem[Gotham, Matthew & Dag Haug. 2018. Glue semantics for Universal Dependencies. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’18 conference, 208–226. Stanford: CSLI Publications.]

#refitem[Hahn, Michael, Dan Jurafsky & Richard Futrell. 2020. Universals of word order reflect optimization of grammars for efficient communication. Proceedings of the National Academy of Sciences 117(5). 2347–2353. DOI: 10.1073/pnas.1910923117.]

#refitem[Hajič, Jan, Eduard Bejček, Jaroslava Hlaváčová, Marie Mikulová, Milan Straka, Jan Štěpánek & Barbora Štěpánková. 2020. Prague Dependency Treebank - Consolidated 1.0. In Proceedings of the 12th International Conference on Language Resources and Evaluation (LREC’20), 5208–5218. Marseille: European Language Resources Association (ELRA). https://www.aclweb.org/anthology/2020.lrec-1.641.]

#refitem[Haug, Dag. 2012. From dependency structures to LFG representations. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’12 conference, 271–291. Stanford: CSLI Publications.]

#refitem[Haug, Dag. 2014. Partial dynamic semantics for anaphora: Compositionality without syntactic coindexation. Journal of Semantics 31(4). 457–511. DOI: 10.1093/jos/fft008.]

#refitem[Hays, David G. 1964. Dependency theory: A formalism and some observations. Language 40(4). 511–525. DOI: 10.2307/411934.]

#refitem[Holan, Tomáš, Vladislav Kuboň, Karel Oliva & Martin Plátek. 1998. Two useful measures of word order complexity. In Processing of dependency-based grammars. https://aclanthology.org/W98-0503.]

#refitem[Hudson, Richard. 1984. Word Grammar. Oxford: Blackwell.]

#refitem[Hudson, Richard. 2003. Word Grammar. In Vilmos Ágel (ed.), Dependency and valency, vol. 25 (Handbook of Linguistics and Communication Sciences), 508–526. Berlin: De Gruyter. DOI: 10.1093/oxfordhb/9780199738632.013.0019.]

#refitem[Hudson, Richard. 2010. An introduction to Word Grammar. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511781964.]

#refitem[Kahane, Sylvain. 2003. The Meaning-Text Theory. In Vilmos Ágel (ed.), Dependency and valency (Handbook of Linguistics and Communication Sciences 25). Berlin: De Gruyter.]

#refitem[Kallmeyer, Laura. 2010. Parsing beyond context-free grammars. Berlin: Springer. DOI: 10.1007/978-3-642-14846-0.]

#refitem[Kaplan, Ronald M. 1989. The formal architecture of Lexical-Functional Grammar. Journal of Information Science and Engineering 5. 305–322. Revised version published as Kaplan (1995).]

#refitem[Kaplan, Ronald M. 1995. The formal architecture of Lexical-Functional Grammar. In Mary Dalrymple, Ronald M. Kaplan, John T. III Maxwell & Annie Zaenen (eds.), Formal issues in Lexical-Functional Grammar, 7–27. Stanford: CSLI Publications. Earlier version published as Kaplan (1989).]

#refitem[Kaplan, Ronald M. & Joan Bresnan. 1982. Lexical-Functional Grammar: A formal system for grammatical representation. In Joan Bresnan (ed.), The mental representation of grammatical relations, 173–281. Cambridge, MA: The MIT Press. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 29–130).]

#refitem[Karlsson, Fred, Atro Voutilainen, Juha Heikkilae & Arto Anttila. 1995. Constraint grammar: A language-independent system for parsing unrestricted text. Berlin: Walter de Gruyter.]

#refitem[Kay, Martin. 1979. Functional grammar. In Proceedings of the 5th annual meeting of the Berkeley Linguistics Society, 142–158. Berkeley: Berkeley Linguistics Society. DOI: 10.3765/bls.v5i0.3262.]

#refitem[Kiparsky, Paul. 1993. Paninian linguistics. In Ronald Asher & Seumas Simpson (eds.), Encyclopedia of languages and linguistics. Oxford: Pergamon.]

#refitem[Kuhlmann, Marco. 2007. Dependency structures and lexicalized grammars. Saarbrücken: Universität des Saarlandes. (Doctoral dissertation). http://www.ida.liu.se/~marku61/pdf/kuhlmann2007dependency.pdf.]

#refitem[Kuhlmann, Marco. 2010. Dependency structures and lexicalized grammars: An algebraic approach. Berlin: Springer. DOI: 10.1007/978-3-642-14568-1.]

#refitem[Kuhlmann, Marco. 2013. Mildly non-projective dependency grammar. Computational Linguistics 39(2). 355–387. DOI: 10.1162/COLI_a_00125.]

#refitem[Maruyama, Hiroshi. 1990. Structural disambiguation with constraint propagation. In Proceedings of the 28th annual meeting of the Association for Computational Linguistics, 31–38. Pittsburgh: Association for Computational Linguistics. DOI: 10.3115/981823.981828.]

#refitem[McDonald, Ryan, Fernando Pereira, Kiril Ribarov & Jan Hajič. 2005. Non-projective dependency parsing using spanning tree algorithms. In Proceedings of Human Language Technology conference and Conference on Empirical Methods in Natural Language Processing, 523–530. Vancouver: Association for Computational Linguistics. DOI: 10.3115/1220575.1220641.]

#refitem[Mel’čuk, Igor A. 1988. Dependency syntax: Theory and practice. Albany, NY: State University of New York Press.]

#refitem[Meurer, Paul. 2017. From LFG structures to dependency relations. Bergen Language and Linguistics Studies 8. 183–201. DOI: 10.15845/bells.v8i1.1341.]

#refitem[Moshier, M. D. & W. C. Rounds. 1987. A logic for partially specified data structures. In Proceedings of the 14th ACM SIGACT-SIGPLAN Symposium on Principles of Programming Languages (POPL ’87), 156–167. Munich: Association for Computing Machinery. DOI: 10.1145/41625.41639.]

#refitem[Neuhaus, Peter & Norbert Bröker. 1997. The complexity of recognition of linguistically adequate dependency grammars. In Proceedings of the 35th annual meeting of the Association for Computational Linguistics and 8th conference of the European chapter of the ACL (ACL ’98/EACL ’98), 337–343. Association for Computational Linguistics. DOI: 10.3115/976909.979660.]

#refitem[Nivre, Joakim. 2008. Algorithms for deterministic incremental dependency parsing. Computational Linguistics 34(4). 513–553. DOI: 10.1162/coli.07-056-r1-07-027.]

#refitem[Osborne, Timothy & Kim Gerdes. 2019. The status of function words in dependency grammar: A critique of Universal Dependencies (UD). Glossa: A Journal of General Linguistics 4(1). 17. DOI: 10.5334/gjgl.537.]

#refitem[Øvrelid, Lilja, Jonas Kuhn & Kathrin Spreyer. 2009. Cross-framework parser stacking for data-driven dependency parsing. Traitement automatique des langues 50(3). 109–138.]

#refitem[Popel, Martin, David Mareček, Jan Štěpánek, Daniel Zeman & Zdeněk Žabokrtský. 2013. Coordination structures in dependency treebanks. In Proceedings of the 51st annual meeting of the Association for Computational Linguistics (volume 1: long papers), 517–527. Sofia. http://www.aclweb.org/anthology/P13-1051.]

#refitem[Przepiórkowski, Adam. 2023. LFG and HPSG. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 1861–1918. Berlin: Language Science Press. DOI: 10.5281/zenodo.10186042.]

#refitem[Przepiórkowski, Adam & Agnieszka Patejuk. 2019. Nested coordination in Universal Dependencies. In Proceedings of the third workshop on Universal Dependencies (UDW SyntaxFest 2019), 58–69. Paris: Association for Computational Linguistics. DOI: 10.18653/v1/W19-8007.]

#refitem[Przepiórkowski, Adam & Agnieszka Patejuk. 2020. From Lexical Functional Grammar to Enhanced Universal Dependencies: The UD-LFG treebank of Polish. Language Resources and Evaluation 54. 185–221. DOI: 10.1007/s10579-018-9433-z.]

#refitem[Rambow, Owen. 2014. Formal and computational aspects of natural language syntax. Philadelphia: University of Pennsylvania. (Doctoral dissertation).]

#refitem[Richter, Frank. 2021. Formal background. In Stefan Müller, Anne Abeillé, Robert D. Borsley & Jean-Pierre Koenig (eds.), Head-Driven Phrase Structure Grammar: The handbook (Empirically Oriented Theoretical Morphology and Syntax), 89–124. Berlin: Language Science Press. DOI: 10.5281/zenodo.5599822.]

#refitem[Robaldo, Livio. 2006. Dependency tree semantics. Turin: University of Turin. (Doctoral dissertation).]

#refitem[Seki, Hiroyuki, Takahashi Matsumura, Mamoru Fujii & Tadao Kasami. 1991. On multiple context-free grammars. Theoretical Computer Science 88(2). 191–229. DOI: 10.1016/0304-3975(91)90374-b.]

#refitem[Seki, Hiroyuki, Ryuichi Nakanishi, Yuichi Kaji, Sachiko Ando & Tadao Kasami. 1993. Parallel multiple context-free grammars, finite-state translation systems, and polynomial-time recognizable subclasses of Lexical-Functional Grammars. In Proceedings of the 31st annual meeting of the Association for Computational Linguistics, 130–139. Columbus, OH: Association for Computational Linguistics. DOI: 10.3115/981574.981592.]

#refitem[Sgall, Petr, Eva Hajičová & Jarmila Panevová. 1986. The meaning of the sentence in its semantic and pragmatic aspects. Prague: Academia.]

#refitem[Tesnière, Lucien. 1959. Éléments de syntaxe structurale. Paris: Klincksieck.]

#refitem[Vijay-Shanker, K., David J. Weir & Aravind K. Joshi. 1987. Characterizing structural descriptions produced by various grammatical formalisms. In Proceedings of the 25th annual meeting of the Association for Computational Linguistics, 104–111. Stanford: Association for Computational Linguistics. DOI: 10.3115/981175.981190.]

#refitem[Wedekind, Jürgen & Ronald M. Kaplan. 2020. Tractable Lexical-Functional Grammar. Computational Linguistics 46(2). 515–569. DOI: 10.1162/coli_a_00384.]
