#import "../template.typ": *

// 与 template.typ 中的 refitem 版式一致（兼容当前 Typst 对长度参数的要求）
#let refitem(body) = block(width: 100%, above: 0pt, below: 0.42em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.3em, justify: false, leading: 0.72em)
  #set text(size: 8.9pt)
  #body
]

// 本章局部辅助：树节点标注与逐词对照行
#let ann(b) = text(size: 7.0pt, b)
#let rgrid(..cells) = grid(
  columns: range(cells.pos().len()).map(_ => auto),
  column-gutter: 0.55em,
  align: left + top,
  ..cells.pos()
)
#let wline(..items) = grid(
  columns: range(items.pos().len()).map(_ => auto),
  column-gutter: 0.4em,
  align: center,
  ..items.pos().map(x => text(size: 8.8pt, x))
)
#let wgloss(..items) = grid(
  columns: range(items.pos().len()).map(_ => auto),
  column-gutter: 0.4em,
  align: center,
  ..items.pos().map(x => text(size: 8.0pt, fill: luma(82), x))
)
#let wg(orig, gloss) = grid(
  columns: range(orig.len()).map(_ => auto),
  column-gutter: 0.4em,
  row-gutter: 0.55em,
  align: center,
  ..orig.map(x => text(size: 8.8pt, x)),
  ..gloss.map(x => text(size: 8.0pt, fill: luma(82), x))
)
#let trans(body) = block(above: 0.62em, below: 0em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
  #text(size: 9.2pt, body)
]

#chap(9, [小句结构与配置性])
#byline[艾弗里·D. 安德鲁斯（Avery D. Andrews）]
#affil[澳大利亚国立大学（The Australian National University）]

#block(width: 100%, above: 0em, below: 0.9em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #set text(size: 8.4pt, fill: luma(85))
  Avery D. Andrews. 2023. Clause structure and configurationality. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 375–424. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185952.
]

LFG 与主流生成语法（Mainstream Generative Grammar）的显著区别在于：它把小句结构理论建立在显性的表层形式——即作为剖析器输入的形式——之上，而不是建立在可能生成这些结构的推导过程的输出之上。这导致若干差异，例如功能投射的数量少得多，以及更加强调对显性结构的类型学描写，包括对“非配置性”（non-configurationality）的特殊处理。本章考察从 LFG 创立之初 Bresnan (1982b) 到 Bresnan et al. (2016) 所呈现的理论为止，由这一视角产生的 LFG 分析。

#sec[引言]

LFG 的基础是用短语结构规则（PS 规则，其中实质性地涉及普遍原则）直接描写显性结构，而诸如 f-结构这样更为抽象的层级则由这些规则上的标注来确定。因此，这些规则在描写小句结构的组织方面承担着主要负担。尤其是，不能借助“移位”机制把成分弄到表层位置上。相反，除了一个看似合理的细微例外#box[#footnote[“第二位置”项，见下文讨论。]]之外，PS 规则必须把所有成分都放在它们表面上实际出现的确切位置上，尽管可能有语法其他成分的过滤机制会提供帮助。

部分出于这个原因，在 LFG 中，小句结构的处理从一开始就与“非配置性”概念密切相关。这一术语由 Hale (1981) 提出，用来指称这样一些情形：线性顺序不以任何明确的方式决定语法关系，并且指称表达式以及其他小句成分有时是不连续的。转换语法及其更直接的继承者——有时称为“主流生成语法”——通过提出底层小句结构经由“乱序”（scrambling）规则的应用转换为表层结构，来避免这个问题（在后来的工作中，这些规则有时被归入“音系学”）。但是，当要用短语结构规则直接刻画表层结构（并辅以其他成分的过滤）时，这种做法就不可能了。

另一个相关问题是主语的位置。如果一种语言似乎拥有把表面上的“主语”NP 论元排除在外的动词短语，那么 PS 规则就必须为 NP 提供一个位于 VP 之外的位置；而如果所谓的主语可以自由地与其他论元交错出现，那么我们大概不想要一个包含动词和其他论元的完整大小的 VP，而是让动词和论元直接出现在 S 之下。#box[#footnote[正如我们将看到的，语言有时有一个较小的动词短语，包含动词以及某些其他材料，但通常不包含宾语；这有时被当作 VP，有时被当作另一种动词短语，通常记作 V̄。]] 于是，理论应当合理地提供如下 (a) 与 (b) 两种可能性：(a) 把一个 NP 放在 VP 之前，而 (b) 没有 VP：#box[#footnote[我们没有使用 Gazdar (1982) 的 ID/LP 记法（Falk 1984 首先将其应用于 LFG）来允许 (1b) 中 S 的女儿以任意顺序出现（S → NP#super[#text("*")], V），因为这种记法可能被理解为在 V 之前或之后的一串可能为空的 NP。这里有一些值得进一步研究的问题，但本章不予讨论。]]

#ex(1)[
  #grid(columns: (1.6em, 1fr), column-gutter: 0.35em, row-gutter: 0.4em, align: (left + top, left + top),
    [a.], [#rgrid([S], [#box[$arrow.r$]], [NP VP])],
    [b.], [#rgrid([S], [#box[$arrow.r$]], [NP#super[#text("*")] V NP#super[#text("*")]])]
  )
]

也可以把逗号纳入第一条规则，以允许 NP 出现在 VP 之前或之后，如 Makua 语中的情形（Stucky 1983）。

这一架构的另一个一般性后果是：由于包括一致、格标记和照应在内的许多现象，都可以在很大程度上或完全用更抽象的 f-结构层级来描写，短语结构的证据来源比在主流生成语法中更为有限。例如，我们不能轻易地用同指现象来证明双宾语结构中一个宾语 c-统制另一个宾语的短语结构，而是需要非常广泛（因而脆弱）的论证来表明诸如 f-结构这样的其他层级不足以描写这些现象。

在本章中，我主要采取一种历史性的方法来处理 LFG 中的小句结构，理由在于读者可能希望阅读从 1980 年代初直到现在的任何时期的文献，因此了解一下不同时期提出了哪类主张或许会有所帮助。迄今为止，我把 LFG 中小句结构的历史分为三个时期，而第四个时期可能正在开始。第一个时期从 1980 年代初 LFG 的创立延续到 1990 年代初，当时假定某种版本的 X 阶理论，但对其确切内容很少有明确的讨论。1990 年代构成一个过渡时期，其中既采纳了来自最简方案的“扩展投射”，也采纳了来自优选论（Optimality Theory）的思想。第三个时期可以说始于 Bresnan (2001) 的结构—功能映射理论；这一理论可以看作过渡时期工作的整合，它建立在“向心”结构与“离心”结构的区分之上：前者服从带有功能结构的 X 阶理论，后者则不服从；此外还有一些源自优选论的原则，如表达经济性（Economy of Expression）。这一进路从 Bresnan et al. (2016) 直到现在几乎没有改变地延续下来。由于它是多人对多种语言进行多次分析的产物，我将其称为“2001 综合”（2001 Synthesis）。最近，第四个时期可能已经随着 Lowe & Lovestrand (2020) 和 Lovestrand (2022) 而开始：他们对底层短语结构理论作了彻底修订，更多地利用 LFG 的架构性思想，而不是简单地套用某种版本的主流 X 阶理论。不过，在这一新进路中，对各种小句结构的研究还不多。

本章将在第 1 节讨论早期 LFG，第 2 节讨论过渡时期，第 3 节讨论 2001 综合。然后在第 4 节中，我将参照 2001 综合回顾一些早期与过渡时期的体系，讨论由此引发的修订，最后以对 S 的一个推测作结——这一推测源自 Lovestrand (2022) 对新 X 阶框架的一处修改。

#sec[早期 LFG]

在早期 LFG 中，人们假定某种版本的 X 阶理论是正确的，但没有尝试对当时通行的主张进行严肃的形式化或修订。Bresnan (1982a: 354–356)——该文也收入了奠基性的 LFG 论文集 Bresnan (1982b)——发展了一套相当宽松的“结构—功能映射”理论，其中许多规定一直延续至今。这一理论约束 c-结构节点如何被标注以产生 f-结构，并显示出 Ken Hale 关于“配置性”与“非配置性”语言思想的影响。1982b 论文集中的其他论文则倾向于遵循这些思想，而没有明确讨论它们。

在这些论文中，被视为配置性的语言（语法关系主要由短语结构位置编码）是英语、法语、俄语和冰岛语，它们全都被分析为 SVO；而唯一被分析为非配置性的是马拉雅拉姆语，它主要是动词居末的。大多数 SVO 语言都用如下这样区分 S 与 VP 的规则来分析：

#ex(2)[
  #grid(columns: (1.6em, auto, 1fr), column-gutter: 0.4em, row-gutter: 0.55em, align: (left + top, left + top, left + top),
    [a.],
    [#rgrid(
      [S], [#box[$arrow.r$]],
      [#grid(columns: (auto, auto), column-gutter: 1.1em, align: center,
        [NP #linebreak() #ann[#box[$(arrow.t "subj") = arrow.b$]]],
        [VP #linebreak() #ann[#box[$arrow.t = arrow.b$]]])]
    )],
    [],
    [b.],
    [#rgrid(
      [VP], [#box[$arrow.r$]],
      [V #linebreak() #ann[#box[$arrow.t = arrow.b$]]],
      [NP #linebreak() #ann[#box[$(arrow.t "obj") = arrow.b$]]],
      [⋯]
    )],
    []
  )
]

但对于冰岛语，Andrews 使用了一条主语居首的平坦 S 规则（这与 Bresnan 1982a: 354/296#box[#footnote[斜线前的页码是期刊版页码，斜线后的页码是 1982 年论文集中的页码。]] 的图式一致，不过他并没有引用或讨论这一图式）。

从那时到现在，LFG 作者的一个主要关切一直是汇集论证，表明 c-结构关系既不是分配语法关系的必要条件，也不是充分条件——不是按 Chomsky (1965) 提出并在 Chomsky (1981) 中延续下来的那种一般方式；后者出现于 LFG 的早期乃至更晚。因此，人们花了相当多的注意力论证：在那些似乎没有 VP 成分的语言中，不存在 VP 节点；而对配置性的英语与非配置性的瓦尔皮里语所作的对比性概述，构成了高层次 LFG 教材（Bresnan et al. 2016）的第一章。

在接下来的两个小节中，我们首先考察马拉雅拉姆语，然后考察瓦尔皮里语——这一时期受到相当多注意的另一种非配置性语言；对瓦尔皮里语的讨论见于 Bresnan (1982a) 以及 Bresnan (1982b) 论文集中的其他若干章。#box[#footnote[瓦尔皮里语在 Simpson & Bresnan (1983) 中也有讨论，但该文的重点是一般语法关系而非小句结构本身。]]

#subsec[马拉雅拉姆语]

非配置性的马拉雅拉姆语基本上是一种动词居末语言，Mohanan (1982) 用小句范畴 S 来分析它，把它的论元作为无结构的、可能为空的 NP 串引入。他提出了一条动词居末的 S 规则，其中 NP 由一条规则引入，该规则的第一个版本是（Mohanan 1982: 507）：

#ex(3)[
  #align(center)[#rgrid([S], [#box[$arrow.r$]], [NP#super[#text("*")] V])]
]

这一版本规则的标注没有具体说明。后来（Mohanan 1982: 542–643），他提出了一系列标注，把特定语法功能与格及有生性等其他属性联系起来，例如：

#ex(4)[
  #block(width: 92%, above: 0.1em, below: 0.1em)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.72em, spacing: 0.35em)
    #grid(columns: (auto,), align: left,
      [#box[$(arrow.t "obj") = arrow.b$]],
      [#box[$(arrow.b "case") = "acc"$]],
      [#box[$(arrow.b "anim") = +$]]
    )
  ]
]

这是规则 (3) 中 NP 的备选标注之一，它允许该系列中的任何 NP 承担任何语法功能，但须受 LFG 其他约束的过滤。

(3) 所给出的结构之所以平坦、没有支配宾语的 VP，是由若干论据推动的，其中之一是语法关系的承担者可以以任意顺序出现。但按照 Mohanan (1982: 526–533) 的说法，最重要的论据是一种分裂结构（clefting）现象的运作方式：它允许且仅允许 S 的直接女儿被分裂，而不允许任何次一级成分（如领属者或介词的宾语）被分裂。该构式通过在被分裂成分的最后一个词后加后缀 -aanə ‘是’，并在动词后加 -ṯə ‘是’来实现。一些相关例子如下：

#ex(5)[
  #text(style: "italic")[马拉雅拉姆语（Mohanan 1982: 528–529）]
  #grid(columns: (auto, 1fr), column-gutter: 0.8em, row-gutter: 0.35em, align: (left + top, left + top),
    [a.],
    [
      #wg(([Kuṭṭi], [iṉṉale], [ammakkə], [anaayey-aaṇə], [koṭuṯṯa-ṯə.]), ([child], [yesterday], [mother.dat], [elephant-is], [gave-it]))
      #trans[“昨天孩子交给母亲的是一头大象。”]
    ],
    [b.],
    [
      #wg(([kuḷaṯṯil], [wecc-aaṇə], [jooṇinte], [kuṭṭi], [aanaye], [ṇuḷḷia-ṯə.]), ([pond], [at-is], [John.gen], [child], [elephant], [pinched-it]))
      #trans[“约翰的孩子是在池塘边捏了大象。”]
    ],
    [c.],
    [
      #wg(([\*kuḷaṯṯil], [aaṇə], [weccə], [jooṇinte], [kuṭṭi], [aanaye], [ṇuḷḷia-ṯə.]), ([pond], [is], [at], [John.gen], [child], [elephant], [pinched-it]))
    ]
  )
]

在 (a) 中，宾语被分裂；在 (b) 中，PP 被分裂；但当我们试图分裂 PP 的宾语（或者，虽然未予展示，分裂宾语的领属者）时，结果就不好了。所提出的一般化是：你可以分裂 S 的直接成分，但不能分裂 S 的次成分，这就排除了在动词及其宾语之上还存在一个 VP 的可能。

Mohanan 的分析中还有两处重要的进一步阐述。首先，结果表明马拉雅拉姆语实际上并不是严格动词居末的：在主句中，动词之后可以跟有额外的 NP，但这通常要求给动词加上一个重核音调，抹去后面 NP 上的词调，并延长动词的元音，显然带有某种对比意义（Mohanan 1982: 511）。此外，这在某些类型的从句中是不可能的。Mohanan 建议采用一种作用于 S 规则的“乱序规则”来分析，但这不是 LFG 形式体系中所能采用的选项；这些 NP 需要在它们的表层位置上引入，大概要带有把它们与话语功能联系起来的标注（Zaenen 2023 [本卷]）。

第二处阐述是：存在一种动词短语，但它只包含动词和某些附加成分，例如用于构成系词结构与复合谓语的 NP 和 PP（Mohanan 1982: 513–534）。例如：

#ex(6)[
  #grid(columns: (1fr, 1fr), column-gutter: 1em, align: horizon,
    [
      #ctreebox(above: 0.2em, below: 0.2em, ctree((
        [S],
        ([N], [kaʐuṯa #linebreak() #text(size: 8.2pt)[donkey]]),
        ([V],
          ([N],
            ([Det], [or̄ə #linebreak() #text(size: 8.2pt)[one]]),
            ([N], [mrəgan #linebreak() #text(size: 8.2pt)[animal]])),
          ([V], [aaṇə #linebreak() #text(size: 8.2pt)[is]])
        )
      )))
    ],
    [
      #align(center)[#trans[“驴是一种动物。”] #linebreak() #text(size: 8.4pt, fill: luma(90))[（Mohanan 1982: 513–534）]]
    ]
  )
]

这些可以合理地视为 VP（V 的最大投射，马拉雅拉姆语只有一层短语投射），然而它们在能够引入的成分种类和语法关系承担者方面受到很大限制。另一方面，其他语言中某些表面上类似的复合动词性成分似乎不包含任何最大投射，因此可以分析为带有附加“非投射”词汇节点的 V#super[0] 节点（Toivonen 2001），Belyaev 2023 [本卷] 也对此作了讨论。一个例子是日语中的复合谓语构式（Ishikawa 1985, Matsumoto 1996），Andrews 2023 [本卷] 对此有讨论；另一个是瓦尔皮里语的前动词，下文稍后将会考虑。

马拉雅拉姆语及其他非配置性语言的另一个重要特征是：动词的所有或大多数论元都可以自由省略，并被理解为仿佛由代词表示。Mohanan (1982: 544) 对此作了简要讨论，并给出了几个例子，其中包括：

#ex(7)[
  #text(style: "italic")[马拉雅拉姆语（Mohanan 1982: 544）]
  #wg(([Roṭṭi], [ewiṭe?]), ([bread], [where?]))
  #wg(([Kuṭṭi], [ṯiṉṉu.]), ([child], [ate.]))
  #trans[“面包在哪儿？孩子吃了它。”]
]

LFG 对这类现象的处理使用 Bresnan (1982a) 所发展的“回指控制”（anaphoric control）词汇规则，它可选地给动词的词项添加一个代词性 f-结构说明。在上述情形中，这就是 (↑obj pred)=‘pro’。在马拉雅拉姆语中，回指控制适用于语法功能 subj、obj 和 obj#sub[θ]（“间接宾语”；原文中作 obj2）。回指控制并不限于非配置性语言，而且在不同的语言中有许多变异。在英语中，回指控制主要用于非限定动词的主语，但也适用于某些其他更为有限的情形。例如，一个无生命主语可以被省略，但被理解为似乎指称受话群体正在注视的某个东西：

#ex(8)[
  [Looks bad!] [由一群正盯着一个冒烟的发动机的人中的一位所说]
  #trans[“看起来糟透了！”]
]

这类构式的类型学范围及其语义值得在 LFG 中作进一步研究。

#subsec[瓦尔皮里语]

Simpson (1983) 对瓦尔皮里语作了全面分析，处理了一种更为极端的非配置性形式；该文后来经大幅修订出版为 Simpson (1991)，Nordlinger 2023 [本卷] 也作了讨论。瓦尔皮里语在若干方面不同于马拉雅拉姆语（以及日语）：

#ex(9)[
  #grid(columns: (1.8em, 1fr), column-gutter: 0.35em, row-gutter: 0.35em, align: (left + top, left + top),
    [a.], [在限定小句中，对动词之后出现 NP 没有限制。],
    [b.], [NP 可以是不连续的，不同成分之间可以隔着该小句的其他成分。],
    [c.], [有一个“助动词”，服从复杂的“第二位置”约束。]
  )
]

所有这些现象都在下面的例子中得到展示：

#ex(10)[
  #text(style: "italic")[瓦尔皮里语]
  #wg(([Kurdu-jarra-rlu], [ka-pala], [maliki], [wajilipi-nyi], [wita-jarra-rlu.]), ([child-du-erg], [prs-du], [dog(abs)], [chase-npast], [small-du-erg]))
  #trans[“（那）两个小孩正在追狗。”]
  #trans[“（那）两个孩子正在追狗，而且他们个子小。”]
]

理论上最有趣的一点是 (9b)。

Hale (1981) 把 (10) 中的两个名词性成分 ‘child’ 和 ‘small’ 描述为有两种解释方式：一种是“合并”解释，如上方译文所示，两个成分像英语中的普通 NP 一样被解释；另一种是“未合并”解释，如下方译文所示，第二个名词性成分被解释为一个提供附加信息的次级谓语。

为了捕捉合并解释，Simpson 提出：一个 NP（在她的分析中，对瓦尔皮里语而言是一个 N，因为该语言既没有证据支持词汇投射的标示语层级，也没有任何 DP）可以扩展为一个没有中心语的单独附加语（当然也可以扩展为单个中心语），从而两个独立引入的、对应 f-结构 NP 的成分可以合并，这反映在例 (10) 的树的标注中：#box[#footnote[注意，Simpson 假定有一条规则或约定，把一致特征从 NP 的 f-结构对应体复制到其 adj 成员的 f-结构对应体。此外，AUX 的定位还有一个问题，我们稍后会考虑。]]

#ex(11)[
  #scale(76%, ctreebox(above: 0.2em, below: 0.2em, ctree(spread: 1.05, (
    [S],
    (
      [#ann[#box[$(arrow.t "subj") = arrow.b$]] #linebreak() #overline[N]],
      [N #linebreak() #ann[#box[$arrow.t = arrow.b$]] #linebreak() N #linebreak() #ann[#box[$(arrow.t "pred") = "‘child’"$]] #linebreak() #ann[#box[$(arrow.t "case") = "erg"$]] #linebreak() #ann[#box[$(arrow.t "num") = "du"$]] #linebreak() kurdu-jarra-rlu]
    ),
    (
      [AUX #linebreak() #ann[#box[$arrow.t = arrow.b$]]],
      [#ann[#box[$(arrow.t "asp") = "prs"$]] #linebreak() #ann[#box[$(arrow.t "subj pers") = 1$]] #linebreak() #ann[#box[$(arrow.t "subj num") = "du"$]] #linebreak() ka=pala]
    ),
    (
      [#ann[#box[$(arrow.t "obj") = arrow.b$]] #linebreak() #overline[N]],
      [N #linebreak() #ann[#box[$arrow.t = arrow.b$]] #linebreak() N #linebreak() #ann[#box[$(arrow.t "pred") = "‘dog’"$]] #linebreak() maliki]
    ),
    (
      [#ann[#box[$arrow.t = arrow.b$]] #linebreak() #overline[V]],
      [V #linebreak() #ann[#box[$arrow.t = arrow.b$]] #linebreak() V #linebreak() #ann[#box[$(arrow.t "pred") = "‘chase〈(↑subj),(↑obj)〉’"$]] #linebreak() #ann[#box[$(arrow.t "tense") = "npst"$]] #linebreak() #ann[#box[$(arrow.t "pred") = "‘pro’"$]] #linebreak() wajilipi-nyi]
    ),
    (
      [#ann[#box[$(arrow.t "subj") = arrow.b$]] #linebreak() #overline[N]],
      [N #linebreak() #ann[#box[$(arrow.t "pred") = "‘small’"$]] #linebreak() #ann[#box[$(arrow.t "case") = "erg"$]] #linebreak() #ann[#box[$(arrow.t "num") = "du"$]] #linebreak() wita-jarra-lu]
    )
  ))))
  #align(center)[#text(size: 8.4pt, fill: luma(90))[（Simpson 1991: 283）]]
]

第一和最后一个 N 上的标注使它们能够统一为一个 f-子结构，即 subj 的值：

#ex(12)[
  #align(center)[
    #scale(85%, fs(
      ("subj", fs(
        ("pred", "‘child’"),
        ("adj", $ \{ #h(0.15em) #fs(("pred", "‘small’"), ("case", "erg")) #h(0.15em) \} $),
        ("case", "erg")
      )),
      ("pred", "‘chase〈(↑subj),(↑obj)〉’"),
      ("asp", "prs"),
      ("tense", "npst"),
      ("obj", fs(("pred", "‘dog’")))
    ))
  ]
]

与马拉雅拉姆语类似，瓦尔皮里语也大量使用回指控制，尽管许多未以 NP 形式表达的论元会在 AUX 成分中获得形态上的登记，我们稍后会讨论这一点。

Simpson 的分析还有两个彼此互动、并在后来的发展中很重要的特征。第一，与马拉雅拉姆语类似，Simpson 把瓦尔皮里语分析为有一个内部的 VP，记作 V̄，包含动词和某些其他成分，尤其是“前动词”，见 Simpson (1991: 111)。然而，这些项目都不能包含复杂的短语成分，因此也许最好把它们当作附加到 V 上的非投射词。

瓦尔皮里语的第二个附加特征——已经在瓦尔皮里语的树结构 (11) 中看到——是“AUX”成分。Hale (1973: 310) 的经典文章为瓦尔皮里语#box[#footnote[AUX 作为一种节点类型，当时被广泛提议用于分析许多其他语言，包括英语，例如 Akmajian et al. (1979) 作了广泛讨论。]]假定了这一成分，它包含三类成分，全部可选。首先是“补足语化成分”（complementizer），它有多种功能，后来被 Laughren (2002) 称为“增补成分”（augment）。我们将沿用这一用法。接下来是“基式”（base），它是时—体标记之一：-ka ‘现在未完成’或 -lpa ‘过去未完成’。#box[#footnote[Hale 把将来标记 kapi 当作基式，但 Legate (2008) 表明它实际上是增补成分。]]最后是一致标记，用于主语和宾语。Hale (1973: 312) 提出，如果增补成分+基式的序列长度少于两个音节，那么助动词不能出现在句首位置，而只能出现在某个其他显然居首的小句元素之后。#box[#footnote[例外是某些项目，如用停顿隔开的话题，被视为出现在基本小句结构之外；如果把这些项目计算在内，AUX 就可以出现在表面上的第三位置。]]

Simpson (1991: 83) 提出 AUX 的底层位置是句首，由下面这条规则规定：

#ex(13)[
  #block(width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.72em, spacing: 0.42em)
    #grid(columns: (auto, auto, 1fr), column-gutter: 0.6em, row-gutter: 0.45em, align: (left + top, left + top, left + top),
      [S], [#box[$arrow.r$]], [#box[$(bracket.l "AUX" bracket.r)$] #h(0.35em) #box[$alpha$] #h(0.35em) #box[$(alpha)^*$]],
      [], [], [#box[$alpha = "V", "N", "Particle"$]],
      [], [], [#box[$(arrow.t "aspect") arrow.l.r (arrow.t "tense")$]],
      [], [], [Assign #box[$(arrow.t g) = arrow.b$] freely（其中 g 代表任意语法功能）]
    )
  ]
]

第二行告诉我们，#box[$alpha$] 可以是三类成分中的任何一类；第三行补充了这样一条信息：aspect 被赋值当且仅当 tense 被赋值，这一做法产生的效果是，通过我们这里不考虑的机制，要求在 AUX 出现时也必须出现动词。最后两行允许成分被自由标注为任意中心语（↑=↓）或承担任意语法功能的论元，从而提供了高度的非配置性，包括生成多个带有 (↑subj)=↓ 标注的 N 节点，以允许 NP 分裂。

然后，在大多数例子中，AUX 通过以下方式被置于第二位置：首先允许所有 AUX 被归类为附着词，但基式为单音节的 AUX 必须如此（Simpson 1991: 69）。接着，一条句子音系规则把附着词后置到第一个音系单元之后的位置：

#ex(14)[
  #block(width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.72em, spacing: 0.42em)
    附着化规则（Encliticization Rule）：#linebreak()
    $ "]AUX" #h(0.22em) [alpha] #h(0.22em) [alpha]^* arrow.r alpha + "AUX" #h(0.22em) [alpha]^* $
    #linebreak()
    （AUX 前面的 “\]” 表示该 AUX 具有附着词地位。）
  ]
]

也许值得指出的是，在所有 AUX 出现在第二位置的例子中，树也都把 AUX 写在第二位置，包括在图中体现附着化规则的效果。在后来的工作中，这一提议的各个方面都受到质疑并提出了修订，我们将在本章第 3.2 节中看到。

关于瓦尔皮里语我要作的最后一点评论涉及不连续 NP 的处理。LFG 分析允许一个 NP 分裂成任意数量的分离成分，所有这些成分都可以贡献给一个带有名词性 pred 特征的单一 f-结构，不受任何种类的约束。已有相当多的研究表明这似乎不成立，包括 Schultze-Berndt & Simard (2012)、Schultze-Berndt (2022) 和 Louagie & Verstraete (2016)。相反，不连续 NP 似乎与一系列特定的话语功能相关联（而且相当罕见，大概不超过 NP 的 1%），并且将 NP 分裂为 f-结构中同一层级的三个或更多成分（例如指示词、修饰语和中心名词）的例子，迄今在文献中似乎未见有证。遗憾的是，这些近期文献都没有讨论瓦尔皮里语，但据我所知，在 Simpson (1983, 1991)、Nash (1986) 或 Laughren (1989)#box[#footnote[后者还提供了一个不连续的分词性 VP 的例子，Simpson (1991) 论证这些是名词化的。]]中，以及在 Devine & Stephens (2000) 对拉丁语和古典希腊语不连续 NP 的讨论中，都没有三度分裂的 NP。因此，“不连续成分限于两个成分”这一命题值得进一步研究。

与 Mohanan 类似，Simpson 也提供了一些支持平坦结构和没有 VP 的论据，但它们比 Mohanan 的分裂论据更为复杂，一个涉及同指，另一个涉及非限定构式。这些这里不予讨论。

总结第一个时期的讨论，我们发现配置性与非配置性编码之间的基本区分：前者与 SVO 语言相关，通常与 VP 相关；后者与动词居末或动词位置自由的语言相关，通常具有平坦结构。当时通常假定某种 X 阶理论，但对其细节并不十分具体。不过也有一些后来发展的征兆，例如 Falk (1984) 对英语助动词系统的分析：他受 Jackendoff (1977) 影响，把助动词当作词汇范畴 M，以 VP 为补足语，以主语为标示语。这可以看作功能性投射 IP 这一思想的早期版本，其二叉助动词结构与 Akmajian et al. (1979) 为 S 提出的平坦三元结构 NP AUX VP 相对；后者将在第三个时期，即 2001 综合（第 4 节）中被采纳。

#sec[过渡时期]

过渡时期的特征是：(a) 从 GB 和最简方案框架中引入了“功能范畴”概念，这一特征一直保留下来；(b) 对优选论思想进行了相当多的实验，这种实验似乎在某种程度上已经减少，尽管仍在探索（Kuhn 2023 [本卷]）。这一时期的断代很困难，因为功能范畴的使用可以说已由 Falk (1984) 预见，而我认为是第三个时期开端的 Bresnan (2001) 的草稿，早在 1996 年就可为一些研究者所获得（Nordlinger 1998: 15）。但我在这里把它定在 Kroeger (1993)#box[#footnote[该书所依据的斯坦福大学博士学位论文完成于 1991 年。]]开始，其中功能范畴 I 和 C 采自管辖—约束理论；这一阶段一直持续到 Bresnan (2001) 出版。我将在下一节称为“2001 综合”的许多特征，已经出现在过渡时期的分析中，以至于有些讨论可以放在两节中的任何一节。但这里我们采取一种本质上按时间顺序的观点，考察导致 2001 综合的现象，同时在第 4 节呈现由此产生的体系，并给出一些新的分析以及对旧有分析的可能更新。

#subsec[Kroeger (1993) 论他加禄语]

他加禄语是一种动词居首的语言，带有动词前的话语位置；按照 Kroeger 的看法，它没有 VP 的证据，并且有一些反对 VP 的证据（我们将在下面考虑一种不同的观点），但有支持其他谓语短语——即 PP、AP 和 NP——的证据。Kroeger 分析这些模式的方式是：从 Chung & McCloskey (1987) 那里借用特殊范畴“S”的思想，这种 S 可以构成一个谓述（“小句”，small clause）而不提供 TAM 信息；并把这一思想与“功能投射”IP 的概念结合起来，其中 S 作为 I 的补足语出现。他还偏离 Chung & McCloskey，允许 S 扩展为一个词汇谓语和多个论元，而不仅仅扩展为一个主语 NP 和一个谓语短语。

对于带有体标记动词的小句，该动词出现在功能投射 IP 的 I 中心语中（Kroeger 称之为 INFL），而论元和附加语则以自由顺序出现在 S 之下，尽管有一些倾向（p. 111）：

#ex(15)[
  #grid(columns: (1.8em, 1fr), column-gutter: 0.35em, row-gutter: 0.38em, align: (left + top, left + top),
    [a.], [“施事”（Actor，以 ng 标记、专名时用 ni 的非主格 Agent）倾向于最先出现。],
    [b.], [“主格”（Nominative，以 ang 标记、专名时用 si）倾向于出现在其他论元之后。],
    [c.], [“较重”的 NP 倾向于跟在“较轻”的 NP 之后。]
  )
]

Kroeger 实际上没有给出带有多个 NP 论元的小句的结构：最接近的是一个带有附着词 Actor 和一个焦点附加语位于 IP 标示语中的例子。然而，附着词受到非常有趣的位置限制；在此例中，这些限制把附着词 ko 放在 IP 的 SPEC 之后，如下例所示（Kroeger 1993: 129），其中原有的树用的是 INFL 而不只是 I：#box[#footnote[附着词规则（Kroeger 1993: 119–123）是：“附着词紧接在包含它们的最小最大投射的第一个女儿之后出现”（但有一些表面例外）。标为 ov 的“宾语焦点”后缀表明动词的受事是“语法主语”，在菲律宾语言学中传统上称为“焦点”，Kroeger 在其 LFG 分析中将其分析为 subj 语法功能。]]

#ex(16)[
  #text(style: "italic")[他加禄语]
  #grid(columns: (1.8em, 1fr), column-gutter: 0.35em, row-gutter: 0.35em, align: (left + top, left + top),
    [a.],
    [
      #wg(([Para], [kay=Pedro], [ko], [binili], [ang=laruan.]), ([for], [dat=Pedro], [1sg.gen], [prf.buy.ov], [nom=toy]))
      #trans[“为了佩德罗，我买了那个玩具。”]
    ],
    [b.],
    [
      #align(center)[#canvas(length: 1cm, {
        let nd(x, y, body, sz: 8.8pt) = draw.content((x, y), align(center, text(size: sz, body)))
        let eg(a, b) = draw.line(a, b, stroke: 0.55pt + luma(40))
        // 树边
        eg((0, -0.2), (-2.4, -0.85))
        eg((0, -0.2), (1.0, -0.85))
        eg((-2.4, -1.25), (-2.4, -1.7))
        eg((0.95, -1.3), (0.2, -1.78))
        eg((1.08, -1.3), (1.7, -1.78))
        eg((0.2, -2.3), (0.2, -2.65))
        eg((1.62, -2.35), (1.2, -2.72))
        eg((1.82, -2.35), (2.48, -2.72))
        eg((1.15, -3.18), (1.15, -3.6))
        eg((2.55, -3.2), (2.55, -3.62))
        // 附着词移位箭头（从 ko 指向 IP 首成分之后）
        draw.line((0.88, -3.66), (-0.85, -3.66), stroke: 0.55pt + luma(60))
        draw.line((-0.85, -3.66), (-1.05, -1.35), stroke: 0.55pt + luma(60),
          mark: (end: ">", fill: luma(45), scale: 0.55))
        // 节点与词项
        nd(0, 0, [IP])
        nd(-2.4, -1.05, [PP])
        nd(1.0, -1.05, [I′])
        nd(-2.4, -1.95, [para kay=Pedro #linebreak() #text(size: 8.0pt)[for dat=Pedro]])
        nd(0.2, -2.05, [I])
        nd(1.75, -2.05, [S], sz: 8.8pt)
        nd(0.2, -2.95, [binili #linebreak() #text(size: 8.0pt)[prf.buy.ov]])
        nd(1.15, -3.0, [NP])
        nd(2.55, -3.0, [NP])
        nd(1.15, -3.85, [ko])
        nd(2.55, -3.95, [ang=laruan #linebreak() #text(size: 8.0pt)[nom=toy]])
      })]
    ]
  )
]

在这棵树中，ko 被赋予 S 之下的一个位置，在那里本可以出现一个完整的 NP 论元（按照上面注意到的顺序倾向，该位置居首）；箭头表示某种附着词位移，移到 IP 第一个成分之后。另一点值得注意的是，这里使用的是撇号记法（prime）而不是杠记法（bar），因此写作 I′ 而不是 Ī。在本章中，我将沿用原作者使用的记法。

由于功能投射的中心语和补足语都标注了 ↑=↓，为像 (16b) 这样的 c-结构组装 f-结构就没有问题。最前面的 PP 是 Kroeger 以及许多后续工作所称的“附加语前置”（Adjunct Fronting）的一个实例，它适用于非核心语法功能的承担者，即附加语、旁格论元和状语（Kroeger 1993: 43）。我们可以这样来分析：允许 IP 的 SPEC 获得一个非核心论元语法功能，同时带某种类似焦点的话语功能。我在文献中找不到对此的明确陈述，但这似乎是 Kroeger 以及 Gerassimova & Sells (2008) 等其他来源讨论的一个推论：该构式受小句界限限制，因为只有主语才能从从句中提取，而且只能从本身是主语的从句中提取（Kroeger 1993: 210, 215–221）。

因此，我们可以为例句提出如下带有标注的结构 (17)：附着词 ko 显性地放在它的第二位置上，这里不关心是什么约束把它放在那里；Kaufman (2010) 对此作了广泛讨论，但过于复杂，无法在此尝试给出更新的说明。我们按照 Manning (1996) 对诸如因纽特语这类句法作格语言中 Agent 的选择，把它记作 ‘a-sb’，表示菲律宾语言中的非主语 Agent：

#ex(17)[
  #scale(78%, ctreebox(above: 0.2em, below: 0.2em, ctree(spread: 1.0, (
    [IP],
    (
      [#ann[#box[$(arrow.b in arrow.t "adj")$]] #linebreak() #ann[#box[$(arrow.t "foc") = arrow.b$]] #linebreak() PP],
      [para kay=Pedro #linebreak() #text(size: 8.2pt)[for dat]]
    ),
    (
      [#ann[#box[$(arrow.t "a-sb") = arrow.b$]] #linebreak() Cl],
      ([I#h(0.35em)], [ko])
    ),
    (
      [#ann[#box[$arrow.t = arrow.b$]] #linebreak() I′],
      ([I#h(0.35em) #linebreak() #ann[#box[$arrow.t = arrow.b$]]], [binili #linebreak() #text(size: 8.2pt)[prf.buy.ov]]),
      ([S #linebreak() #ann[#box[$arrow.t = arrow.b$]]],
        ([NP #linebreak() #ann[#box[$(arrow.t "subj") = arrow.b$]]], [ang=laruan #linebreak() #text(size: 8.2pt)[nom=toy]]))
    )
  ))))
]

在给出适当的词项之后，这将产生如下 f-结构：#box[#footnote[这一结构使用的是较早的处理方式，即把 focus 等话语功能当作 f-结构中的语法功能，沿袭 Bresnan (2001: 97–98) 或 Bresnan et al. (2016: 97) 的做法。Kroeger (1993) 没有给出任何具体的 f-结构。关于当代观点，见 Zaenen 2023 [本卷]。]]

#ex(18)[
  #align(center)[
    #scale(86%, fs(
      ("foc", fs(("pred", "‘for’"), ("obj", fs(("pred", "‘Pedro’"))))),
      ("subj", fs(("pred", "‘toy’"), ("case", "nom"), ("spec", "def"))),
      ("pred", "‘buy〈(↑a-sb)(↑subj)〉’"),
      ("asp", "prf"),
      ("a-sb", fs(("pred", "‘pro’"), ("pers", "1"), ("num", "sg"), ("case", "gen"))),
      ("adjuncts", $ \{ #h(0.15em) [thin] #h(0.15em) \} $)
    ))
  ]
]

除了动词性小句之外，还有以形容词、名词和介词性谓语构成的小句。Kroeger 论证说，这些显示出不同的模式：某些附着词位置现象据说表明，主要谓语可以作为 S 的第一个女儿单独出现，也可以作为包含其补足语的短语的中心语出现；在前一种情况下，主语居末位于 S 之下，如下面这些（略有缩写的）结构所示（Kroeger 1993: 133）：

#ex(19)[
  #grid(columns: (1.6em, 1fr), column-gutter: 0.35em, row-gutter: 0.45em, align: (left + top, center + top),
    [a.],
    [#ctreebox(above: 0.1em, below: 0.1em, ctree(([S],
      ([XP #linebreak() #ann[(pred)]]),
      ([NP #linebreak() #ann[(subj)]]))))],
    [b.],
    [#ctreebox(above: 0.1em, below: 0.1em, ctree(([S],
      ([X#super[0]]),
      ([YP]),
      ([YP]))))]
  )
]

遗憾的是，Kaufman (2010: 259–260) 在最简方案框架内工作，他发现 Kroeger 所引用的附着词事实#box[#footnote[最初来自 Schachter & Otanes (1972) 和 Sityar (1989)。]]似乎不具代表性，从而削弱了 Kroeger 的分析。由于这对本课题的历史有一定意义，我认为值得考察这些例子，希望能在 LFG 中进一步研究。

Kroeger 所说的是：对于名词性、形容词性和介词性短语谓语，人称代词附着词既可以出现在句末，也可以出现在谓语词之后；这里以 PP 为例：

#ex(20)[
  #text(style: "italic")[他加禄语]
  #grid(columns: (1.8em, 1fr), column-gutter: 0.35em, row-gutter: 0.35em, align: (left + top, left + top),
    [a.], [
      #wg(([Galing], [sa=Maynila], [siya.]), ([from], [dat=Manila], [3sg.nom]))
      #trans[“他来自马尼拉。”]
    ],
    [b.], [
      #wg(([Galing], [siya], [sa=Maynila.]), ([from], [3sg.nom], [dat=Manila]))
      #trans[“他来自马尼拉。”]
    ]
  )
]

但对于动词性主要谓语，句末位置则不可能：

#ex(21)[
  #text(style: "italic")[他加禄语]
  #grid(columns: (1.8em, 1fr), column-gutter: 0.35em, row-gutter: 0.35em, align: (left + top, left + top),
    [a.], [
      #wg(([??Hinangkan], [ng=nanay], [ako.]), ([prf.kiss.dv], [gen=mother], [1sg.nom]))
      #trans[“?？我被母亲亲了。”]
    ],
    [b.], [
      #wg(([Hinangkan], [ako], [ng=nanay.]), ([prf.kiss.dv], [1sg.nom], [gen=mother]))
      #trans[“我被母亲亲了。”]
    ]
  )
]

这可以由以下两点来解释：

#ex(22)[
  #grid(columns: (1.8em, 1fr), column-gutter: 0.35em, row-gutter: 0.38em, align: (left + top, left + top),
    [a.], [一条原则，大意是附着词被置于它们所作用领域中的第一个成分之后，而这个领域是 IP。],
    [b.], [(19) 中的两个成分结构可用于非动词谓语，但动词谓语只能使用 (19b) 中的平坦结构。]
  )
]

然而，Kaufman 发现，动词谓语与非动词谓语在附着词句末位置上没有显著差异：两者都相当不好。他还论证说，Kroeger 关于附着词出现位置的一般化并不充分，并提出了一种不同的说明，远超本章范围。这样，对以下的事实就只有平坦规则 (19b) 得到了证据支持，而 (19a) 在他加禄语中则没有。不过，在 Austronesian 语系的其他地方，存在对 (22a) 这种一般形式结构的动机：Dalrymple 与 Randriamiasimanana 在他们关于马达加斯加语的 XLE 语法中使用了它#box[#footnote[http://users.ox.ac.uk/~cpgl0015/pargram/；不过文中未提供论证。]]，Liu (2017) 也给出了 Squliq Atayal 语的 LFG 分析，基于各种理由论证这种结构。最后，Kaufman & Chen (2017) 回顾了 Austronesian 历史句法中一个相当悠久的论证传统，支持这样的观点：带小句首谓语短语和随后主语的结构，是“菲律宾类型”的原始形式，而他加禄语是这一类型讨论得最多的范例。

也许值得强调，菲律宾语言中的“主语”并不是西欧语言中那种与语义上的 Agent 属性强烈关联的经典主语，而是 Foley & Van Valin (1984) 所说的“语用峰”（Pragmatic Peak）——大量借鉴了 Paul Schachter 和 Edward Keenan 的早期工作（Keenan 1976, Schachter 1977）——或者 Manning (1996) 所说的“g-主语”（g-subject）。它们与类似话题的语用功能相关，而与施事性无关。事实上，受事作主语的构式往往比施事作主语的构式更常见，而且形式上更接近所提出的历时原始形式，正如 Kaufman & Chen (2017) 所讨论的。

最后一点是，在 IP 之上——可以说那里是附着词定位的领域——还有被 Kroeger 当作 CP 的投射，它们与附着词定位无关（从而导致“第三位置”现象），这一总体进路也为 Kaufman (2010) 所采纳。

#subsec[瓦尔皮里语：澳大利亚语言中的非配置性]

Austin & Bresnan (1996) 更新了 Simpson (1983, 1991) 对瓦尔皮里语的分析，使用功能性投射 IP 来容纳构成助动词的材料，并对 Jiwarli 语作了扩展处理。就 I 而言，瓦尔皮里语与迦洛语（Tagalog）之间有两个重要差异：

#ex(23)[
  #grid(columns: (1.8em, 1fr), column-gutter: 0.35em, row-gutter: 0.38em, align: (left + top, left + top),
    [a.], [在瓦尔皮里语中，动词不出现在 I 中。#box[#footnote[Legate (2008) 在其最简方案分析中提出动词可以被吸引到 I，但在 LFG 中，允许它出现在那里并不能带来什么好处，我们将在下文看到这一点。]]],
    [b.], [瓦尔皮里语中的 I 节点在满足某一条件（下文马上讨论）时不能居首，至少在音系上独立的小句中如此。],
    [c.], [大多数项目，包括动词，都可以出现在助动词材料（I 的内容）之前。这一分析提出了两种情况下的两种机制：出现在 IP 的 SPEC 中的 NP，以及作用于动词和前动词的韵律倒置操作。]
  )
]

条件 (b) 的性质需要作些讨论。

如上所述，从 Hale (1981) 到 Simpson (1991) 的早期工作提出：如果增补成分+基式是单音节的，AUX 就必须出现在第二位置；但 Laughren (2002) 表明双音节条件不正确，理由是：补足语化成分 yi- ‘为了，因为’后跟一个空基式时可以居首，只要整个助动词（包括一致标记）是双音节的（所有其他增补成分都是双音节的）。现在未完成基式 -ka 也是如此，但过去未完成基式 -lpa 显然不是这样。#box[#footnote[不过，Laughren (2002: 125, 脚注 19) 讨论了可能的例外之存在。]]因此我建议，实际条件应该是音系与形态的结合：

#ex(24)[
  #block(width: 96%)[
    #set par(first-line-indent: 0pt, leading: 0.72em)
    要使 I 在瓦尔皮里语中显性居首，其内容必须：
    #grid(columns: (1.6em, 1fr), column-gutter: 0.35em, row-gutter: 0.3em, align: (left + top, left + top),
      [a.], [至少是双音节的；],
      [b.], [在音系上是合格的词（不允许词首 -lp 辅音丛）；],
      [c.], [有一个显性的增补成分+基式（增补成分或基式有其一即可，只要出现某个东西）。]
    )
  ]
]

我把满足这些条件的助动词称为“重”助动词，不满足的称为“轻”助动词。因此我们的基本一般化是：只有重助动词才能居于句首。

考虑完这个问题之后，我们考察 Austin & Bresnan (1996) 为瓦尔皮里语提出的基本句子结构：一个居首的 NP 位于 IP 的 SPEC 位置，而助动词材料位于随后的 I 中：

#ex(25)[
  #ctreebox(above: 0.2em, below: 0.2em, ctree(spread: 1.1, (
    [IP],
    ([NP], [kurdu-jarra-rlu #linebreak() #text(size: 8.2pt)[child-du-erg]]),
    ([I′],
      ([I#h(0.35em)], [ka=pala #linebreak() #text(size: 8.2pt)[prs=3du.subj]]),
      ([S],
        ([NP], [maliki #linebreak() #text(size: 8.2pt)[dog.abs]]),
        ([V], [wajilipi-nyi #linebreak() #text(size: 8.2pt)[chase-npst]]),
        ([NP], [wita-jarra-rlu #linebreak() #text(size: 8.2pt)[small-du-erg]])
      )
    )
  )))
]

这说明了助动词材料出现在第二位置的第一种机制，但对于动词居首的情况却不合理，因为按照 Austin & Bresnan (1996: 226) 的看法，词汇范畴不应出现在瓦尔皮里语的 SPEC 位置。

为了处理动词居首的句子，Austin & Bresnan 提出了 Halpern (1995) 的韵律倒置规则，它把 I 的内容移到一个位于动词之后（有时是复合动词初始部分之后）的位置。这种分工使得倒置规则可以适用于比 Simpson 的附着化规则窄得多的情形，从而不再需要让它在多词短语周围交换助动词。

多词短语的例子包括：带有格标记（只标在最后一个成分或两个成分都标）的修饰语+被修饰名词性构式，以及并列 NP（助动词用粗体，以便更容易跟上例子）：

#ex(26)[
  #text(style: "italic")[瓦尔皮里语]
  #grid(columns: (1.8em, 1fr), column-gutter: 0.35em, row-gutter: 0.35em, align: (left + top, left + top),
    [a.], [
      #wg(([Kurdu(-ngku)], [wita-ngku=#strong[ka]], [maliki], [wajilipi-nyi]), ([child(-erg)], [small-erg=prs], [dog(abs)], [chase-npst]))
      #trans[“那个小孩正在追狗。”]
      #text(size: 8.2pt, fill: luma(90))[（Nash 1986: 159–160，引自 Hale (1981)）]
    ],
    [b.], [
      #wg(([Karnta-ngku], [manu], [ngarka-ngku=#strong[pala]], [kurdu], [nya-ngu]), ([woman-erg], [and], [man-erg=3.du.subj], [child.(abs)], [see-pst]))
      #trans[“那个男人和女人看见了孩子。”]
      #text(size: 8.2pt, fill: luma(90))[（Nash 1986: 177）]
    ]
  )
]

由于这些多词 NP 可以生成在 I 之前的位置，我们不需要任何把助动词放在它们之后的规则。

然而，在助动词之前出现非 NP 的句子会带来一些棘手的问题。如果出现在这个位置上的东西全都是且仅仅是动词，我们就可以提出 V 可选地附加到 I 上，出现在助动词材料之前。但这一提议面临两个问题。第一，如果前动词出现在动词之前的正常位置，那么只要助动词不包含增补成分，它就可以出现在二者之间（带有基式 ka 的多音节助动词是可以的）：#box[#footnote[标作 dd 的后缀 -jinta 表明这是 Hale (1973: 336) 所讨论的“失败效果”（failed effect）构式，其中宾语标为与格，表示动词所指的动作没有成功。]]

#ex(27)[
  #text(style: "italic")[瓦尔皮里语（Austin & Bresnan 1996: 227）]
  #grid(columns: (1.6em, 1fr), column-gutter: 0.35em, row-gutter: 0.35em, align: (left + top, left + top),
    [a.], [
      #wg(([Rambal-luwa-rnu=rna=rla=jinta], [marlu-ku]), ([mistake-shoot-pst=1sg.subj-1sg.dat-dd], [kangaroo-dat]))
    ],
    [b.], [
      #wg(([Rambalpa=rna=rla=jinta], [luwa-rnu], [marlu-ku]), ([mistake=1sg.subj-3sg.dat-dd], [shoot-pst], [kangaroo-dat]))
    ],
    [], [#trans[“我朝一只袋鼠射击，但没打中。”]]
  )
]

如果助动词介入，那么词干以辅音结尾的前动词必须以词干扩展成分 -pa 结尾，而它本来也可以这样。这表明介入的一个要求是：前动词必须在某种意义上被理解为独立词。

另一个问题是，对于那些可以出现在动词之后或之前的“能产”前动词，当前动词居后时，助动词材料似乎几乎必须出现在仅动词之后，而不是整个动词+前动词组合之后（Simpson 1991: 117）：

#ex(28)[
  #text(style: "italic")[瓦尔皮里语（Nash 1986: 52）]
  #wg(([Yani=rli], [wurulypa]), ([go-npst=12], [seclusion]))
  #trans[“我们去躲起来吧。”]
]

Nash 观察到，顺序 yani-wurulypa=rli 在一篇文本中出现过一次，但似乎比其他可能性少见得多；而 Simpson 则将其描述为“极少见到，而且通常会被说话人拒绝”。对于任何把 V 放在 c-结构中 I 之前的分析来说，这都是一个问题，除非我们假定一个不同于 V 的范畴来支配 V+前动词的顺序。#box[#footnote[另一方面，Laughren (2002: 100) 提供了一个这样的例子而未加评论，但它带有一个不能插入动词的重助动词。]]

因此结论是：需要一条类似 Simpson 附着化的倒置规则，但其适用范围更窄，更符合一种形态或音系操作的性质。Austin & Bresnan (1996) 假定它就是 Halpern (1995) 的“韵律倒置”，只在最后手段时应用。这被认为解释了为什么附着词不能插入像 (27) 这样的短语单位中；但这里有一个问题：短语 NP 位于 IP 的 SPEC 中的结构，与它位于 I 之后 S 初始位置的结构并不相同，因此不清楚“最后手段”限制能否以定义良好的方式应用。#box[#footnote[而且很明显，第二位置的附着词一般并非不可能插入本来完整的 NP 中；例如这在拉丁语的 -que ‘和’中相当常见。]]另一个问题是，重助动词出现在动词之后似乎也是可以的（Laughren 2002: 97），因此“最后手段”限制行不通。

我建议的倒置规则可以表述如下：

#ex(29)[
  #align(center)[
    #grid(columns: (auto, auto, auto), column-gutter: 1.2em, row-gutter: 0.25em, align: center,
      [I], [V/Pvb], [],
      [1], [2], [⇒ #h(0.35em) 2+1]
    )
  ]
  #trans[受有待进一步研究的限制条件制约。]
]

范畴限制足以防止 I 被插入 NP（Laughren 对此作了相当详细的记录）；另一条未在这里形式化的限制是：带有增补成分的助动词不能插入动词。

Laughren (2002) 和 Legate (2008) 讨论的最后一个问题涉及有证据表明在 S 之上不止一个功能投射，尽管没有证据表明同一小句中有两个不同的中心语位置被占据。这就是问句中话题化与焦点的相互作用。在下面的 (30) 中，我们看到助动词位于话题和一个疑问词之间：

#ex(30)[
  #text(style: "italic")[瓦尔皮里语（Legate 2008: 34）]
  #wg(([Kuturu-ju], [ka=npa=nyanu], [nyarrpara-wiyi], [marda-rni?]), ([nullanulla-top], [prs.ipfv=2sg.nom=anaphobj], [where-first], [have-npst]))
  #trans[“你把你那根 nullanulla 放在哪儿了？”]
]

而在下面的 (31a–c) 中，我们看到一个潜在的疑问词如果紧跟在助动词之后，既可以解释为疑问词也可以解释为不定词；如果出现在助动词之前，则只能解释为疑问词。而 (31d) 表明，如果一个潜在的疑问词出现在小句更靠后的位置，即助动词和动词之后，它就只能解释为不定词：

#ex(31)[
  #text(style: "italic")[瓦尔皮里语]
  #grid(columns: (1.6em, 1fr), column-gutter: 0.35em, row-gutter: 0.42em, align: (left + top, left + top),
    [a.], [
      #wg(([Kaji=ka=rna], [nyarrpara-kurra], [ya-ni.]), ([nfactc=prs.ipfv=1sg], [where-all], [go-npst]))
      #trans[“我也许会去某个地方。”／“我可能去哪儿？”（Legate 2008: 17）]
    ],
    [b.], [
      #wg(([Nyarrpara-kurra], [kaji=ka=rna], [ya-ni.]), ([where-all], [nfactc=prs.ipfv=1sg], [go-npst]))
      #trans[\*“我也许会去某个地方。”／“我可能去哪儿？”（Legate 2008: 17）]
    ],
    [c.], [
      #wg(([Nyiya=rlangu], [kaji=ka=rlu], [nyina], [wampana-piya-ju.]), ([what-for.example], [nfactc=prs.ipfv=3pl.obj], [be.npst], [spectacled.hare.wallaby-like-top]))
      #trans[“比如说，哪些可能会像这种眼镜兔袋鼠？”（Legate 2008: 18）]
    ],
    [d.], [
      #wg(([Kaji=lpa=ngu], [wanti-yarla], [nyiya-rlangu], [milpa-kurra.]), ([nfactc=pst.ipfv=2sg.obj], [fall=irr], [what-for.example], [eye-all]))
      #trans[“如果有什么掉进了你的眼睛里……”]
      #trans[\*“可能有什么掉进了你的眼睛里？”（Legate 2008: 18）]
    ]
  )
]

我初步提出如下分析。助动词出现在一个固定的位置，Austin & Bresnan 称之为 I，不过 C 也行。疑问词/不定代词如果出现在“S 外部”，就解释为疑问词；如果出现在“S 内部”，就解释为不定词。“S 内部”意味着它们出现在一串可附加成分的 S 中最低的那个 S 之内（因而它们本身不是附加的）；“S 外部”意味着它们出现在这种 S 栈中最低那个 S 之外，因此或者是附加到某个 S 上，或者是在更高的投射中。在瓦尔皮里语中，这可以以两种方式发生：它们可以出现在 CP 的 Spec 中，从而产生上面的 (31b–c)；或者附加到 S 上，从而产生 (31a) 的疑问词解释，其中内部位置也是可能的，从而产生不定词解释。但对于 (31d) 的情况，代词只能是 S 内部的，因此只能有不定词解释。不过，要做到这一点，我们还需要更多一点，即对 S 附加的限制：它只能添加一个疑问焦点；这用适当的标注很容易安排。#box[#footnote[我不知道如果有不止一个疑问词会怎样；类型学上有各种可能性。]]最后，在 (30) 的情况下，CP 的 Spec 位置被话题占据，因此附加到 S 上（并因而位于紧接助动词之后的位置）是获得疑问词读法的唯一可能性（这也是语境中唯一讲得通的读法）。

当前 LFG 分析与 Legate 的本质区别在于：在 LFG 分析中，助动词出现在一个位置上，而疑问词出现在两个位置上，分别位于助动词两侧；在 Legate 的分析中，疑问词出现在一个位置上，而助动词可以显性地出现在两个位置上。据我所知，没有明确的理论独立的经验证据可以区分这些可能性；每一种都是由在该理论的资源下看起来最奏效的方式所推动的。

#subsec[俄语]

虽然俄语有时被呈现为非配置性的，但 King (1995) 论证它是配置性的，只是有一些使其词序比英语灵活得多的规定。她首先给出了一个管辖—约束（GB）分析，然后给出了一个 LFG 分析，后者在数据和相关讨论上严重依赖 GB 分析。

她把俄语小句分析为具有 CP、IP 和 VP 层级，每一层都有两个杠层级。VP 的外层引入主语，并且在 CP 之上还有一个层级，只出现在主句中。这是为“外部话题”准备的：它们以一个居首的 XP 开始，用停顿隔开，小句中后面可能有一个回指代词（King 1995: 202）：

#ex(32)[
  #text(style: "italic")[俄语]
  #grid(columns: (1.8em, 1fr), column-gutter: 0.35em, row-gutter: 0.42em, align: (left + top, left + top),
    [a.], [
      #wg(([Gleb,], [ja], [ego], [ne], [ljublju.]), ([Gleb,], [I], [him], [not], [like]))
      #trans[“格列布，我不喜欢他。”]
    ],
    [b.], [
      #scale(90%, wline([Opera,], [net], [drugogo], [vida], [musykal’nogo], [iskusstva,], [kotoryj], [privlekal], [by], [k], [sebe], [takoe], [vnimanie.]))
      #scale(90%, wgloss([opera], [not], [other], [type], [musical], [art], [which], [attract], [would], [to], [itself], [such], [attention.]))
      #trans[“歌剧，没有别的音乐艺术能吸引如此多的关注。”]
    ]
  )
]

她按照如下的“表达短语”（expression phrase）规则（Banfield 1982, Rudin 1985）来分析这一点，该规则在 X 阶系统之外（在她的 GB 分析中也类似）：

#ex(33)[
  #align(center)[#rgrid(
    [EP], [#box[$arrow.r$]],
    [#grid(columns: (auto, auto), column-gutter: 1em, align: center,
      [XP #linebreak() #ann[#box[$(arrow.t "e-top") = arrow.b$]]],
      [CP #linebreak() #ann[#box[$arrow.t = arrow.b$]]])]
  )]
]

King (1995: 105) 提出这些外部话题在管辖—约束理论中不属于 X 阶系统，也没有尝试在 LFG 中把它们纳入 X 阶理论；但我建议，(33) 中的规则也许可以替换为向 CP 的“Chomsky 附加”（Chomsky-adjunction）#box[#footnote[意思是以一个 CP 节点为姐妹，以另一个 CP 节点为母节点，二者具有相同的特征构成。]]，再加上某种进一步的限制（也许本质上是语义的），防止它们出现在嵌入位置上（King 1995: 106）：

#ex(34)[
  #align(center)[#rgrid(
    [CP], [#box[$arrow.r$]],
    [#grid(columns: (auto, auto), column-gutter: 1em, align: center,
      [XP #linebreak() #ann[#box[$(arrow.t "e-top") = arrow.b$]]],
      [CP #linebreak() #ann[#box[$arrow.t = arrow.b$]]])]
  )]
]

俄语不是完全的 pro-drop 语言，因此与 e-top 同指的 NP 通常会被表达出来。

在 C 中，我们找到补足语化成分 što 和疑问标记 li（在嵌入问句中最为常见），而在 CP 的 SPEC 中我们找到疑问词：在多重 wh-问句中，所有疑问词都出现在那里（King 1995: 215），不像英语中只出现一个。下面的例子说明了这一点（King 1995: 216，省略了 ↑=↓ 标注）：#box[#footnote[在树中，第一个成分上方的标注本应为 ↓∈(↑adjuncts)，但这里给出的是原文的结构。]]

#ex(35)[
  #grid(columns: (1.8em, 1fr), column-gutter: 0.35em, row-gutter: 0.5em, align: (left + top, center + top),
    [a.], [
      #text(style: "italic")[俄语]
      #wg(([kogda], [kto], [udaril], [Boris-a]), ([when], [who(nom)], [hit], [Boris-acc]))
      #trans[“谁什么时候打了鲍里斯？”]
    ],
    [b.], [
      #scale(86%, ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 1.0, (
        [CP],
        ([AP #linebreak() #ann[#box[$(arrow.t "adj") = arrow.b$]] #linebreak() #ann[#box[$(arrow.b in arrow.t "qfoc")$]]],
          [kogda #linebreak() #text(size: 8.0pt)[when]]),
        ([NP #linebreak() #ann[#box[$(arrow.t "subj") = arrow.b$]] #linebreak() #ann[#box[$(arrow.b in arrow.t "qfoc")$]]],
          [kto #linebreak() #text(size: 8.0pt)[who]]),
        ([C′],
          ([IP],
            ([I′],
              ([I#h(0.35em)], [udaril #linebreak() #text(size: 8.0pt)[hit.pst]]),
              ([VP],
                ([V′],
                  ([NP #linebreak() #ann[#box[$(arrow.t "obj") = arrow.b$]]],
                    [Borisa #linebreak() #text(size: 8.0pt)[Boris.acc]]))
              )
            )
          )
        )
      ))))
    ]
  )
]

是非问句既可以用语调标记，也可以用出现在第二位置（位于一个 XP 或动词之后）的标记 li。li 前面的 XP 被解释为焦点，问句的主体则被预设（King 1995: 236–237, King 1994）；IP 的 SPEC 中的项目是话题，如标注所示：

#ex(36)[
  #grid(columns: (1.8em, 1fr), column-gutter: 0.35em, row-gutter: 0.5em, align: (left + top, center + top),
    [a.], [
      #text(style: "italic")[俄语]
      #wg(([Knigu], [li], [ona], [pročitala?]), ([book.acc], [Q], [she.nom], [read.pst]))
      #trans[“她读的是一本书吗？”]
    ],
    [b.], [
      #scale(86%, ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 1.0, (
        [CP],
        ([NP #linebreak() #ann[#box[$(arrow.t "obj") = arrow.b$]] #linebreak() #ann[#box[$(arrow.b in arrow.t "qfoc")$]]],
          [N #linebreak() knigu #linebreak() #text(size: 8.0pt)[book.acc]]),
        ([C′],
          ([C], [li #linebreak() #text(size: 8.0pt)[Q]]),
          ([IP],
            ([NP #linebreak() #ann[#box[$(arrow.t "subj") = arrow.b$]] #linebreak() #ann[#box[$(arrow.b in arrow.t "topic")$]]],
              [ona #linebreak() #text(size: 8.0pt)[she.nom]]),
            ([I′],
              ([I#h(0.35em)], [pročitala #linebreak() #text(size: 8.0pt)[read.pst]])
            )
          )
        )
      ))))
    ]
  )
]

如果是非问句没有焦点，那么动词出现在 li 之前，King 提出动词附加到 C 上：

#ex(37)[
  #scale(86%, ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 1.0, (
    [CP],
    ([C′],
      ([C],
        ([I#h(0.35em)], [pročitala #linebreak() #text(size: 8.0pt)[read.pst]]),
        ([C], [li #linebreak() #text(size: 8.0pt)[Q]])),
      ([IP],
        ([NP #linebreak() #ann[#box[$(arrow.t "subj") = arrow.b$]] #linebreak() #ann[#box[$(arrow.b in arrow.t "topic")$]]],
          [ona #linebreak() #text(size: 8.0pt)[she.nom]]),
        ([I′],
          ([NP #linebreak() #ann[#box[$(arrow.t "obj") = arrow.b$]]],
            [N #linebreak() knigu #linebreak() #text(size: 8.0pt)[book.acc]]))
      )
    )
  ))))
]

这一解决方案避免了把非最大投射放在标示语位置的问题，并且还独立地得到动机：当有一个 XP 位于标示语位置时会出现焦点—预设的切分，这里则没有这种切分。形式上它也可以应用于瓦尔皮里语，但就目前所知并没有额外的动机，而且助动词插入动词与前动词组合中的问题仍未解决。

向下进入 IP，我们在这里找到的是“内部话题”，通常后接对比焦点，但某些话题（尤其是代词）有可能出现在焦点之后。对比焦点和焦点后话题都在其小句中承担语法功能，因此不与复指代词共现。这些顺序现象还与“表情句”（emotive）与“非表情句”的问题相关联；这是俄语句法中的一个重要课题，在 King 的 LFG 分析中讨论不多（尽管在 GB 分析中较多）。在考虑了各种提议（包括递归右分支）之后，King 的最终提议是使用 ID/LP 规则格式（King 1995: 208），前面脚注 3 已经提到过它，其中 (b) 中的 ‘<’ 符号表示如果两个项目都出现在结构中，< 前的项目必须出现在 < 后的项目之前：

#ex(38)[
  #block(width: 96%)[
    #set par(first-line-indent: 0pt, leading: 0.72em, spacing: 0.4em)
    #grid(columns: (1.6em, 1fr), column-gutter: 0.35em, row-gutter: 0.5em, align: (left + top, left + top),
      [a.], [#rgrid(
        [IP], [#box[$arrow.r$]],
        [#grid(columns: (auto, auto), column-gutter: 0.8em, align: center,
          [XP#super[#text("*")] #linebreak() #ann[#box[$(arrow.t "gf") = arrow.b$]] #linebreak() #ann[#box[$(arrow.b in arrow.t "df")$]]],
          [I′ #linebreak() #ann[#box[$arrow.t = arrow.b$]]])]
      )],
      [b.], [#box[$"top" < "cfoc", #h(0.4em) "XP" < "I′"$]]
    )
  ]
]

这里增加了一条把 I′ 放在 XP 之后的约束；并假定 ‘df’（话语功能）包括普通话题（top 而非 etop）和对比焦点（cfoc）。这一表述允许词序有相当的灵活性，尽管该语言根本上是配置性的。King 的俄语 IP 规则与 Bresnan 的英语规则的一大区别是：在俄语中，任何同时是话题或焦点的 gf 都可以出现在 IP 的 Spec 中，而在英语中只有主语可以。King (1995: 133) 指出，动词前主语的话题化标记性往往比其他动词前项目弱，并讨论了可能的原因，包括论元倾向于按照题元层级排序，这会把最常见的施事性主语放在最上面，从而倾向于最先出现。

在 I 本身中出现的是限定动词：或者是例 (36) 中的主要动词，或者是将来助动词 budet ‘be’（用于构成未完成将来时），主要动词则作为 VP 的中心语出现：

#ex(39)[
  #scale(82%, ctreebox(above: 0.2em, below: 0.2em, ctree(spread: 1.0, (
    [IP],
    ([NP #linebreak() #ann[#box[$(arrow.t "subj") = arrow.b$]] #linebreak() #ann[#box[$(arrow.b in arrow.t "topic")$]]],
      [Anna #linebreak() #text(size: 8.2pt)[Anna.nom]]),
    ([I′],
      ([I#h(0.35em)], [budet #linebreak() #text(size: 8.2pt)[will]]),
      ([VP],
        ([V], [čitat’ #linebreak() #text(size: 8.2pt)[read.inf]]),
        ([NP #linebreak() #ann[#box[$(arrow.t "obj") = arrow.b$]]],
          [knigu #linebreak() #text(size: 8.2pt)[book.acc]])
      )
    )
  ))))
]

这引出了 VP 的结构。

King 分析中一个有些不同寻常的特点是，它不仅把主语引入为 IP 的 SPEC，还引入为 VP 的 SPEC，与此同时其他受支配的语法功能照常出现在 V′ 中，从而产生下面的规则（King 1995: 209）：#box[#footnote[King 在 (b) 的补足语上省略了 Kleene 星号，大概是排版错误。]]

#ex(40)[
  #block(width: 100%)[
    #set par(first-line-indent: 0pt, leading: 0.72em, spacing: 0.4em)
    #grid(columns: (1.6em, 1fr), column-gutter: 0.35em, row-gutter: 0.55em, align: (left + top, left + top),
      [a.], [#rgrid(
        [VP], [#box[$arrow.r$]],
        [#grid(columns: (auto, auto), column-gutter: 0.9em, align: center,
          [(XP) #linebreak() #ann[#box[$(arrow.t "subj") = arrow.b$]]],
          [V′ #linebreak() #ann[#box[$arrow.t = arrow.b$]]])]
      )],
      [b.], [#rgrid(
        [V′], [#box[$arrow.r$]],
        [V #linebreak() #ann[#box[$arrow.t = arrow.b$]]],
        [#grid(columns: (auto, auto), column-gutter: 0.5em, align: center,
          [XP#super[#text("*")] #linebreak() #ann[#box[$(arrow.t "gf") = arrow.b$]]])]
      )]
    )
  ]
]

其证据来自各种主语不是话题的句子，在 King 的 GB 分析中比 LFG 版本讨论得更多。

一类例子是“断言句”（thetic sentences），它们断言某事发生了，没有 NP 或其他成分被单独挑出作为话题。这类例子中的顺序是 VSX#super[#text("*")]，如下面的例子所示，它回答“昨天发生了什么”这一问题（King 1995: 101）：

#ex(41)[
  #scale(84%, ctreebox(above: 0.2em, below: 0.2em, ctree(spread: 1.0, (
    [IP],
    ([AdvP #linebreak() #ann[#box[$(arrow.t "adj") = arrow.b$]] #linebreak() #ann[#box[$(arrow.b in arrow.t "topic")$]]],
      [včera #linebreak() #text(size: 8.2pt)[yesterday]]),
    ([I′],
      ([I#h(0.35em)], [prislal #linebreak() #text(size: 8.2pt)[sent]]),
      ([VP],
        ([NP #linebreak() #ann[#box[$(arrow.t "subj") = arrow.b$]]],
          [muž #linebreak() #text(size: 8.2pt)[husband]]),
        ([V′],
          ([NP #linebreak() #ann[#box[$(arrow.t "obj") = arrow.b$]]],
            [den’gi #linebreak() #text(size: 8.2pt)[money]]))
      )
    )
  ))))
  #trans[“昨天（我的）丈夫（焦点）寄了（焦点）钱（焦点）。”]
]

主语放在 VP 的 SPEC 而非 IP 的 SPEC 中，导致它被解释为焦点而不是话题，从而对除 včera ‘昨天’之外的小句材料产生断言性解释。我们将在后面的第 5.3 节中看到，这一分析可以通过让 I 的补足语成为（配置性的）S 而不是带有内部主语的 VP，被纳入该节所呈现的 2001 综合中其他语言的分析。

#subsec[德语]

Choi (1999)#box[#footnote[这是她 1996 年斯坦福大学同名博士论文的修订版。]]所分析的德语与瓦尔皮里语相似，可以说只有一个功能投射#box[#footnote[一个可能令人困惑的因素是，Bresnan et al. (2016: 375–379) 中的德语问题假定位于末尾的助动词 haben 是 I 的占据者，但没有为此分析提供论证，而 Choi 明确反对这一分析（Choi 1999: 33）。Berman (2003: 31–32) 引用 Choi，也讨论了缺乏 I 的证据。]]，但在若干方面有所不同：

#ex(42)[
  #grid(columns: (1.8em, 1fr), column-gutter: 0.35em, row-gutter: 0.38em, align: (left + top, left + top),
    [a.], [动词可以出现在功能投射中（而且常常必须如此），否则就出现在 VP 末尾。],
    [b.], [没有 NP 分裂。],
    [c.], [有一些支持 S 节点的证据，尽管这受到后来 Berman (2003) 工作的挑战。]
  )
]

在这些著作中，功能投射被标作“C′”#box[#footnote[大概是因为它包含一些传统补足语成分，如 dass ‘that’，尽管这一选择本质上是任意的。]]，它在从句中容纳补足语化成分，在主句中容纳最高的（主要）动词。否则，动词出现在小句末尾，而所谓的“助动词”被当作以 VP 为补足语的主要动词。完整小句由带有 NP VP 结构的 S 构成。一个带有助动词 sollte 的主句样例是：

#ex(43)[
  #text(style: "italic")[德语]
  #grid(columns: (1.6em, 1fr), column-gutter: 0.35em, row-gutter: 0.45em, align: (left + top, center + top),
    [a.], [
      #scale(90%, wg(
        ([Nachher], [sollte], [der], [Kurier], [dem], [Spion], [den], [Brief], [zustecken.]),
        ([later], [was.supposed.to], [the], [courier.nom], [the], [spy.dat], [the], [note.acc], [slip])
      ))
      #trans[“后来，信使本应把信悄悄塞给那个间谍。”]
    ],
    [b.], [
      #scale(82%, ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 1.0, (
        [CP],
        ([AdvP], [nachher #linebreak() #text(size: 8.0pt)[later]]),
        ([C′],
          ([C], [sollte #linebreak() #text(size: 8.0pt)[was.supposed.to]]),
          ([S],
            ([NP], [der Kurier #linebreak() #text(size: 8.0pt)[the courier.nom]]),
            ([VP],
              ([VP?],
                ([#overline[V]],
                  ([NP], [dem Spion #linebreak() #text(size: 8.0pt)[the spy.dat]]),
                  ([#overline[V]],
                    ([NP], [den Brief #linebreak() #text(size: 8.0pt)[the note.acc]]),
                    ([V], [zustecken #linebreak() #text(size: 8.0pt)[slip]])
                  )
                )
              )
            )
          )
        )
      ))))
    ]
  )
]

这一结构是从 Choi (1999: 19, ex. 7a) 根据后来的例子如 Choi (1999: 27, ex. 20) 外推而来的。嵌套的 V̄ 节点被假定用来引入 V 的补足语，这是 2001 综合的一个特征，看起来是任意的，我们将在第 4 节中讨论。

带有问号的 VP 只由另一个 VP 支配，其动机如下：传统上在德语中被称为“助动词”的动词（sein ‘be’、haben ‘have’、werden ‘become’，以及像 sollen ‘should’ 这样的情态动词，后者也有其他意义）在句法上似乎可以合理地被当作 C 中助动词 sollen 的补足语，其 VP 正好出现在带有问号的 VP 之上。另一方面，LFG 有一段时间强烈倾向于结构最小化原则，而上面那个标注为 ‘↑=↓’ 的 VP 什么也没做，因此极有可能被省略；事实上，Choi 在稍后的缩写结构 (17)（第 26 页）中似乎就省略了它。

一个典型的从句结构是：

#ex(44)[
  #text(style: "italic")[德语（Choi 1999: 27, ex. 20）]
  #grid(columns: (1.6em, 1fr), column-gutter: 0.35em, row-gutter: 0.45em, align: (left + top, center + top),
    [a.], [
      #wg(([dass], [der], [Kurier], [nachher], [dem], [Spion], [den], [Brief], [zustecken], [sollte]), ([that], [the], [courier.nom], [later], [the], [spy.dat], [the], [note.acc], [slip], [was.supposed.to]))
      #trans[“信使本应后来把信悄悄塞给那个间谍”]
    ],
    [b.], [
      #scale(82%, ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 1.0, (
        [CP],
        ([C], [dass #linebreak() #text(size: 8.0pt)[that]]),
        ([S],
          ([NP], [der Kurier #linebreak() #text(size: 8.0pt)[the courier.nom]]),
          ([VP],
            ([VP],
              ([AdvP], [nachher #linebreak() #text(size: 8.0pt)[later]]),
              ([VP],
                ([#overline[V]],
                  ([NP], [dem Spion #linebreak() #text(size: 8.0pt)[the spy.dat]]),
                  ([#overline[V]],
                    ([NP], [den Brief #linebreak() #text(size: 8.0pt)[the note.acc]]),
                    ([V], [zustecken #linebreak() #text(size: 8.0pt)[slip]])
                  )
                )
              )
            ),
            ([V], [sollte #linebreak() #text(size: 8.0pt)[was.supposed.to]])
          )
        )
      ))))
    ]
  )
]

这里我们看到补足语化成分占据 C，而助动词 sollte 的 VP 补足语位于末尾。

尽管这一分析与下一节将要讨论的 2001 综合一致，但 Berman (2003) 后来的分析否定了它的某些方面，特别是把主语放在 S 之下的论据，我们将在下面第 5.4 节中考虑。

#subsec[韩语]

迄今为止我们看到语言在 S 或等价物之上有一个或两个功能投射，但 Choi (1999) 呈现的韩语则一个也没有：S 扩展为 NP 后接 VP。她找不到 I 或 C 的证据，因为这些投射的功能由动词上的构形成分表达，无需任何短语结构位置来容纳它们，也没有其他种类的证据表明它们的存在。

她为 VP 提供了三条论据（Choi 1999: 43–47），这里我给出其中两条。其一是有一个对比焦点标记助词 nun，它可以附着在宾语 NP 或动词上，使所附着的成分或整个 VP 成为焦点，但不是包括主语在内的整个小句。下面说明标记在宾语上的两种读法：

#ex(45)[
  #text(style: "italic")[韩语]
  #wg(([Mary-ka], [chayk-un], [ilk-nun-ta]), ([Mary-nom], [book-top], [read-prs-dcl]))
  #trans[“玛丽只读书（别的什么都不读）。”]
  #text(size: 8.4pt, fill: luma(90))[（Choi 1999: 45, 例 52；注意 Choi 把该标记释作 ‘top’，尽管它在这里的功能被描述为对比焦点。）]
]

另一条论据是音系上的：在音系短语中，位于元音之后的成节首阻塞音会浊化；这发生在宾语和随后的副词 caypalli 之间，但不发生在主语和该副词之间；这里因这个原因而浊化的音段加了下划线：#box[#footnote[Choi 用下划线表示非音位性的浊化，而不是用不同的音段音标符号。]]

#ex(46)[
  #text(style: "italic")[韩语]
  #grid(columns: (1.8em, 1fr), column-gutter: 0.35em, row-gutter: 0.35em, align: (left + top, left + top),
    [a.], [
      #wg(([Cwuni-ga], [kong-ul], [#underline[j]aypalli], [ja#underline[b]-a.]), ([Cwuni-nom], [ball-acc], [quickly], [catch-prs]))
      #trans[“Cwuni 接球很快。”]
    ],
    [b.], [
      #wg(([Kong-ul], [Cwuni-ga], [caypalli], [ja#underline[b]-a.]), ([ball-acc], [Cwuni-nom], [quickly], [catch-prs]))
      #trans[“球，Cwuni 接得很快。”]
    ]
  )
]

这种处理与 Sells (1994) 的处理形成对比；Sells 提出韩语有一个“内部 VP”（类似于瓦尔皮里语中动词与前动词的组合），它可以合理地分析为一个带有附加非投射词的 V#super[0]，但没有 S 与 VP 的区分。相反，按照 Fukui (1986)，所有论元都通过把 VP 递归扩展为 XP 和 VP 的短语结构规则来附着。Sells 对 VP 的论据似乎有说服力，但对论元的二叉分支结构则不然（Sells 1994: 353, 脚注 2）。后来在 Bresnan (2001) 中，像 Sells 那样的分支 VP 得到接受，但没有认真尝试表明它优于 Choi 所假定的更传统的平坦 VP。

Choi 短语结构的另一个重要特征是缺少动词性功能投射。她考虑过一种分析，把时态和陈述标记分别当作 I 和 C 的占据者，并与动词形态融合，但她拒绝这种分析，理由是它违反了 LFG 的原则：屈折词插入在 c-结构中单个终端节点之下。人们可以提出这些投射确实存在，但通过词汇共享与动词融合；然而这样就会有一个问题：没有任何证据表明两个成分在句法上的自主性，而词汇共享机制正是为了解释这种自主性而设计的。

由于没有 C 和 I，我们不能用这些投射的 SPEC 位置来容纳前置项目，以处理像 (46b) 中发现的乱序现象。Choi 实际上没有给出韩语乱序句子的任何 c-结构，但她指出（Choi 1999: 9）这将是乱序的结构，并用德语例子（Choi 1999: 127, ex. 17a）以向 S 的左附加来说明。这体现了这样一条原则：如果没有任何材料能够占据某个功能投射的中心语（在任何结构中；允许在某些结构中中心语位置空置），LFG 就不提出该功能投射。

此外，既然没有 IP，我们就不能用 IP 的 SPEC 来容纳主语，因此 Choi 提出 S 扩展为 NP 和 VP。于是 (46b) 的结构是：

#ex(47)[
  #scale(82%, ctreebox(above: 0.2em, below: 0.2em, ctree(spread: 1.0, (
    [S],
    ([NP #linebreak() #ann[#box[$(arrow.t "obj") = arrow.b$]]],
      [kong-ul #linebreak() #text(size: 8.0pt)[ball-acc]]),
    ([S #linebreak() #ann[#box[$arrow.t = arrow.b$]]],
      ([NP #linebreak() #ann[#box[$(arrow.t "subj") = arrow.b$]]],
        [Cwuni-ka #linebreak() #text(size: 8.0pt)[Cwuni-nom]]),
      ([VP #linebreak() #ann[#box[$arrow.t = arrow.b$]]],
        ([AdvP #linebreak() #ann[#box[$(arrow.b in arrow.t "adj")$]]],
          [caypalli #linebreak() #text(size: 8.0pt)[quickly]]),
        ([#overline[V] #linebreak() #ann[#box[$arrow.t = arrow.b$]]],
          ([V #linebreak() #ann[#box[$arrow.t = arrow.b$]]],
            [cap-a #linebreak() #text(size: 8.0pt)[catch.prs]])
        )
      )
    )
  ))))
]

Caypalli 不是 Sells 所列出的限于紧接动词前位置的副词之一，因此我们在这里把它作为 VP 的女儿而不是附加到 V 上引入。VP 与 V̄ 的一般问题是一个难题；Lowe & Lovestrand (2020) 的新短语结构理论也许能让我们消除这个问题并从而解决它，但这超出本章范围。

#sec[2001 综合]

现在转向 Bresnan (2001) 所呈现的体系，它在前面讨论的各个地方已有所预示，并在其后续著作（Bresnan et al. 2016）中基本未变；我们将以后者作为页码引用的来源。我们已经介绍了这一提议的许多要素，因此现在是更系统地展开它的时候了。其基本组成部分（其中一些出现在所有中间阶段的分析中）是：

#ex(48)[
  #grid(columns: (1.8em, 1fr), column-gutter: 0.35em, row-gutter: 0.4em, align: (left + top, left + top),
    [a.], [Chomsky (1970) 的三层 X 阶理论，具有一个词汇层级和两个短语层级，并允许一种语言只有两层（一个词汇层级和一个短语层级），如瓦尔皮里语；],
    [b.], [来自 Jackendoff (1977) 和 Bresnan (1982a) 的经修改的范畴特征系统（用于名词、动词等）；],
    [c.], [Grimshaw (2000) 版本的功能（扩展）投射，其中扩展投射与其补足语共享范畴特征，这有助于把短语投射的数量保持在 2 个。这些通常称为 I（如瓦尔皮里语）或 C（如德语）；],
    [d.], [存在一个 X 阶系统之外的范畴 S，它可以是无配置性的（如对他加禄语和瓦尔皮里语所提出的），也可以是配置性的（将如对威尔士语和英语中某些次要构式所提出的）；],
    [e.], [结构—功能映射原则，限制哪些种类的语法功能可以在哪些位置上引入；],
    [f.], [X 阶系统中的短语是“向心的”，而 S 是“离心的”这一主张。]
  )
]

相对于 2001 年版，2016 年版的一个新特征是 Toivonen (2001) 的“非投射词”，Belyaev 2023 [本卷] 对此作了讨论；它们有一个范畴特征，但附加到另一个短语上，而自身不投射任何东西。两个版本都具有而 X 阶理论中并不普遍的另一特征是多重补足语的处理。Bresnan et al. (2016: 127) 观察到补足语有两种可能的处理方式：下面的 (49a) 是嵌套结构，(49b) 是平坦结构：

#ex(49)[
  #grid(columns: (1.8em, 1fr), column-gutter: 0.35em, row-gutter: 0.35em, align: (left + top, left + top),
    [a.], [#rgrid([X′], [#box[$arrow.r$]], [X′, YP])],
    [b.], [#rgrid([X′], [#box[$arrow.r$]], [X, YP#super[#text("*")]])]
  )
]

(49b) 是较早的 LFG 文献所假定的，(49a) 是 Bresnan (2001) 和 Bresnan et al. (2016) 所提出的，其依据是支持一种“向心补足语的灵活定义”（Bresnan 2001: 118, Bresnan et al. 2016: 123）。#box[#footnote[Bresnan et al. (2016), 脚注 50 指向脚注 41，但那似乎无关；相关定义出现在脚注 41 之后的下一页。]] 选项 (a) 是 Choi 在例 (43) 中对德语所作的选择，当补足语可以自由排序时它工作得很好；但在我看来，不清楚它如何解释双宾语构式中的排序限制，在那里 obj 往往先于 obj#sub[θ]；相关限制可以很容易地陈述，无论是用大多数早期 LFG 那样的传统短语结构规则，还是用 ID/LP 格式（脚注 3 简要提到过）。我建议这个问题最好留待未来研究。

与 X 阶原则相互作用的还有一个进一步主题：倾向于把 c-结构的复杂性降到最低。其中两个较重要的条件是：

#ex(50)[
  #grid(columns: (1.8em, 1fr), column-gutter: 0.35em, row-gutter: 0.38em, align: (left + top, left + top),
    [a.], [除非有一类项目可以填充某个 c-结构位置，否则不设定该位置。],
    [b.], [在任何特定结构中，所有节点都是可选的。]
  )
]

(50a) 阻止我们设定诸如‘T’（话题）或‘E’（示证）这样的功能投射，除非我们能找到一类可以合理出现在其中心语位置上的项目；而 (50b) 允许我们在特定情况下省去某些项目，如下文将讨论的那样。

c-结构位置的可选性是更一般的重要原则——表达经济性（Bresnan et al. 2016: 90）——的一个方面：

#ex(51)[
  #block(width: 96%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(weight: "bold")[表达经济性：]所有句法短语结构节点都是可选的，除非独立原则（完整性、连贯性、语义表达性）要求，否则不使用。
  ]
]

这一原则的一个后果是：传统的“S 作为句子短语结构推导的‘初始符号’”原则被放弃了：一个“句子”在短语结构上可以是 S、IP 或 CP，取决于语言和具体句子的细节。我建议这涉及从传统的“句法”句子性概念向更“语义”的概念的转变，因为粘合语义（glue semantics）（Asudeh 2023 [本卷]）可以把这些多种表层句法结构连接到一个单一的语义类型。进一步降低 c-结构复杂性的工作通过 Lovestrand & Lowe (2017) 所发展的 X 阶理论重制来实现，但这些工作尚未应用于足够广泛的类型学小句结构，以产生具有不同整体组织的结果，因此这里不予讨论。

c-结构原则与一组结构—功能映射原则相互作用，后者约束 c-结构与 f-结构之间的关系。这些原则（Bresnan et al. 2016: 105–109）主张：

#ex(52)[
  #grid(columns: (1.8em, 1fr), column-gutter: 0.35em, row-gutter: 0.38em, align: (left + top, left + top),
    [a.], [c-结构中心语是 f-结构中心语。],
    [b.], [功能范畴的补足语是 f-结构共同中心语。],
    [c.], [功能范畴的标示语是语法化的话语功能，如 subj、foc、top。],
    [d.], [语法范畴的补足语是非话语论元功能，如 obj、obj#sub[θ]（但不是 subj）。],
    [e.], [附加到短语成分上的成分可选地承担非论元功能，或者是附加语，或者是非论元话语功能。]
  )
]

这一原则不适用于 S，S 的女儿可以承担任意语法功能。

这些原则的一些简单效果体现在“玛丽游泳”这一结构上：#box[#footnote[Bresnan (2001) 版本用 S 而不是 IP，但由于英语主句（事实上包括限定小句和大多数非限定小句）中缺乏支持 S 的独立证据，这一做法被否定了。]]

#ex(53)[
  #ctreebox(above: 0.2em, below: 0.2em, ctree((
    [IP],
    ([NP], [Mary]),
    ([VP], ([V#super[0]], [swims]))
  )))
  #align(center)[#text(size: 8.4pt, fill: luma(90))[（Bresnan et al. 2016: 120）]]
]

NP ‘Mary’ 可以成为主语，因为它在 VP 之外，位于 IP 的 SPEC 位置；而其他节点承担 ↑=↓ 等式，因此对应于那个以 NP 的 f-结构对应体为 subj 的单一 f-结构。转向经济性，未填充的中心语以及除了自己的中心语之外不支配任何东西的中间层级节点被消除，于是 IP、VP 和 V 节点都对应于同一个 f-结构。

CP 层级出现在补足语小句中，其中补足语化成分是 C 的中心语；也出现在某些其他结构中，例如问句，在那里我们得到一个由助动词填充 C 的 CP 层级。这种分析还得到如下事实的加强：在条件从句的一种略显古旧/庄重的变体中，助动词可以替换补足语化成分 if：

#ex(54)[
  [Has he called?]
  #trans[“他打过电话了吗？”]
]

#ex(55)[
  #grid(columns: (1.8em, 1fr), column-gutter: 0.35em, row-gutter: 0.38em, align: (left + top, left + top),
    [a.], [If he had called, I would have answered.],
    [b.], [Had he called, I would have answered.]
  )
  #trans[“如果他打过电话，我就会接了。”／“若他打过电话，我就接了。”]
]

对于 (54)，根据前面的讨论，合理的结构是：

#ex(56)[
  #ctreebox(above: 0.2em, below: 0.2em, ctree((
    [CP],
    ([C′],
      ([C], [has]),
      ([IP],
        ([NP], ([N], [he])),
        ([VP], ([V], [called]))
      )
    )
  )))
]

IP 提供了主语的位置；在英语限定小句中，主语没有其他位置。#box[#footnote[但正如我们将很快看到的，某些非限定“小句”可以说使用 S 而不是 IP。“限定性”与 IP 之间联系的确切性质值得进一步研究。]] (55b) 中的条件从句具有同样的结构，只是前置的助动词替换了 (55a) 中出现的显性补足语化成分。

在 Bresnan et al. (2016: 103) 的系统化中，功能投射与词汇投射的区分在于前者对特征 F 取值为 1 或 2，而词汇投射的 F 值未指定。这意味着，在瓦尔皮里语和德语这样的 1 层语言中，选择 C 还是 I 是任意的；进一步的后果是，两层语言中把某些东西表达在 C 中、把另一些表达在 I 中的任何倾向，可能都源于功能上的原因。当然，也完全可能根本没有动词性功能投射，如 Choi 对韩语所论证的，而马拉雅拉姆语和日语很可能也是如此。

#sec[应用于语言]

在本节中，我们考虑 2001 综合对多种语言的应用，从威尔士语开始，然后回顾一些需要评论的先前语言。马拉雅拉姆语和韩语无需进一步讨论就能契合，因此这里省略。

#subsec[威尔士语]

主句的基本结构是：

#ex(57)[
  #ctreebox(above: 0.2em, below: 0.2em, ctree((
    [IP],
    ([I′],
      ([I#h(0.35em)], [Aux/V]),
      ([S],
        ([NP]),
        ([VP])
      )
    )
  )))
]

如果没有助动词，限定动词出现在句子前面，位于 I 位置，如下面的 (58a) 所示，这与 King (1995) 对俄语的分析非常相似。但如果有助动词，助动词出现在 I 中，动词则居首出现在 VP 的 V 中，同样与俄语相似，如 (58b) 所示，但 S 之下的 VP 支配主语，而不是两层的 VP（Bresnan et al. 2016: 131–133）：

#ex(58)[
  #grid(columns: (1.6em, 1fr), column-gutter: 0.35em, row-gutter: 0.4em, align: (left + top, center + top),
    [a.], [
      #scale(86%, ctreebox(above: 0.1em, below: 0.1em, ctree((
        [IP],
        ([I#h(0.35em)], [gwelodd #linebreak() #text(size: 8.0pt)[see.3.sg.pst]]),
        ([S],
          ([NP], [Siôn #linebreak() #text(size: 8.0pt)[John]]),
          ([VP], ([NP], [ddraig #linebreak() #text(size: 8.0pt)[dragon]]))
        )
      ))))
      #trans[“西昂（Siôn）看见了一条龙。”]
    ],
    [b.], [
      #scale(86%, ctreebox(above: 0.1em, below: 0.1em, ctree((
        [IP],
        ([I#h(0.35em)], [gwnaith #linebreak() #text(size: 8.0pt)[do.sg.pst]]),
        ([S],
          ([NP], [Siôn #linebreak() #text(size: 8.0pt)[John]]),
          ([VP],
            ([V], [weld #linebreak() #text(size: 8.0pt)[see]]),
            ([NP], [draig #linebreak() #text(size: 8.0pt)[dragon]])
          )
        )
      ))))
      #trans[“西昂（Siôn）看见了一条龙。”]
    ]
  )
]

这里的一个问题是：(58a) 中一个 VP 怎么能只坐落在 NP 之上？这与向心范畴需要有中心语的观点相冲突；然而 VP 的存在是由主语之后位置上可能出现的东西范围所推动的，在那里显性的 VP 有时会覆盖同样的材料。

这个问题由“扩展中心语原则”（Extended Head Principle）（Bresnan et al. 2016: 135–137）解决，它实际上说：一个短语可以有一个“移置的中心语”，只要该中心语出现在一个具有相同 f-结构对应体的更高短语之内。“扩展中心语”的定义是：

#ex(59)[
  #block(width: 96%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    给定包含节点 #box[$cal(N)$] 与 #box[$cal(C)$] 的 c-结构以及 c-结构到 f-结构的对应 #box[$phi$]，#box[$cal(N)$] 是 #box[$cal(C)$] 的扩展中心语，当且仅当 #box[$cal(N)$] 是 #box[$phi^(-1)(phi(cal(C)))$] 中 c-统制 #box[$cal(C)$] 但不支配 #box[$cal(C)$] 的最小节点。
    #h(1em)（Bresnan et al. 2016: 136）
  ]
]

而该原则是：

#ex(60)[
  #block(width: 96%)[
    #set par(first-line-indent: 0pt, leading: 0.72em)
    每个（短语性）#box[#footnote[这一限定在原文中没有，但在我看来，它能使该原则正确运作。]]词汇范畴都有一个扩展中心语。
  ]
]

尽管我们只讨论了 I，威尔士语也有一个功能投射 C，包含补足语化成分，例如 Roberts (2005) 所讨论的。因此它与英语一样是 2 层语言，但与英语的区别在于 I 的补足语是 S 而不是 VP。这是必需的，因为在威尔士语中主语的位置在助动词之后而不是之前。‘I+S’ 语言，例如他加禄语，也常常具有这样的性质：S 可以以 PP、AP 和 NP 以及 VP 作为谓语短语；但威尔士语似乎不是这样，因为当这些成分扮演谓语的语义角色时，它使用系词。#box[#footnote[Bresnan et al. (2016: 130) 提示威尔士语有这些作为 S 之下可能的谓语，但没有提供例子，而且威尔士语实际上似乎使用系词。关于该语言系词小句在 HPSG 框架中的近期讨论，见 Borsley (2019)。]] 威尔士语还不同于英语（而与大多数其他日耳曼语言相似）：所有动词都可以出现在 I 中，而不只是一类受限的“助动词”。

#subsec[更多英语]

如上所述，英语把主语放在 I 之前而不是之后，这一事实表明它的 I 补足语是 VP 而不是 S；这一分析还得到如下事实的佐证：限定小句中动词是必需的（回想一下 IP 与其补足语共享范畴特征，因此排除了非动词补足语）。然而，正如 Chung & McCloskey (1987) 所观察到的，英语可以说确实有非限定小句，其中 S 扩展为 NP 主语和一个谓语短语，后者可以是 NP、AP、VP 或 PP。这些所谓的“小句”（small clauses）在英语中用来表达一种难以置信、常常还有惊愕的组合（Akmajian 1984）：

#ex(61)[
  #grid(columns: (1.8em, 1fr), column-gutter: 0.35em, row-gutter: 0.35em, align: (left + top, left + top),
    [a.], [What?? Him an alcoholic?? #linebreak() “什么？？他是个酒鬼？？”],
    [b.], [What?? Her sick with the flu?? #linebreak() “什么？？她得了流感？？”],
    [c.], [What?? Him run(ning) a company?? #linebreak() “什么？？他经营一家公司？？”],
    [d.], [What?? That guy in the White House?? #linebreak() “什么？？那家伙在白宫？？”]
  )
]

与非线性伴随而来的是主语上的宾格，以及与任何动词性成分都不一致。这证明在英语中，NP 上的主格是小句限定性的标记，某种程度上类似 Pesetsky & Torrego (2007) 在最简方案中的提议，尽管 LFG 分析会有相当不同的实现，类似于 Tangkic 语言中“情态格”的处理，如 Andrews (1996) 和 Nordlinger (1998) 以略为不同的形式所呈现的。在这些语言中，主格形式会有一个等式，为它们所充当主语的任何成分指定一个适当的时态特征值。

另一个支持 S 的合理情形是带有宾格（而不是属格）主语的动名词化，如 Schachter (1976) 所分析的：

#ex(62)[
  [John giving/\*give an invited talk might be a good idea]
  #trans[“约翰作一次特邀报告可能是个好主意”]
]

这里让 NP 扩展为 S 的一个潜在问题是：S 的谓语短语被限制为动词标有 -ing 的 VP。但这可以通过在 c-结构规则中包含一个适当的约束等式来容纳：

#ex(63)[
  #align(center)[#rgrid(
    [NP], [#box[$arrow.r$]],
    [S #linebreak() #ann[#box[$arrow.t = arrow.b$]] #linebreak() #ann[#box[$(arrow.b "vform") =_c "ing"$]]]
  )]
]

约束等式将要求 S 的谓语是一个动词，而且是一个标有 -ing 的动词。把这一分析进一步推进将进入“混合范畴构式”的领域，超出本章范围。但显然存在一个问题：是什么导致 S 在英语中的分布相当有限，而在威尔士语或他加禄语等其他语言中则不然。

#subsec[俄语修订版]

转向俄语，第 3.3 节讨论的 King 分析与本节的先前分析不同之处在于使用了两层 VP，顶层引入主语。这一区别可以通过把上层 VP 替换为 S 而轻易消除，但这样做是否有严肃的动机？

(52) 中列出的结构—功能映射原则对此并不完全清楚：(52c) 说功能范畴的标示语是语法化的话语功能，这暗示没有动机；但语法化的话语功能也可以被附加 (52e)，这暗示可能有。支持 S 分析正确的一个一般性观点是：在许多语言（如英语）中，VP 的标示语应该出现什么，一直相当有争议。Fukui (1986) 提出只有功能范畴、而非词汇范畴才有标示语，这似乎与我们在前面看到的情况一致。另一方面，标示语至少是放置名词和形容词的数量与程度修饰语的一个有点合理的位置；但也可以采取较弱的立场，即词汇范畴的标示语不为这些范畴提供论元，而当它们存在时只发挥不同的功能。

如果我们接受这一重新分析，一个自然的伴随做法是把后置的焦点化主语和某些其他 NP 放在 S 之下、VP 之后：

#ex(64)[
  #align(center)[#rgrid(
    [S], [#box[$arrow.r$]],
    [#grid(columns: (auto, auto, auto), column-gutter: 0.8em, align: center,
      [(XP) #linebreak() #ann[#box[$(arrow.t "subj") = arrow.b$]]],
      [VP #linebreak() #ann[#box[$arrow.t = arrow.b$]]],
      [XP#super[#text("*")] #linebreak() #ann[#box[$(arrow.t "gf") = arrow.b$]] #linebreak() #ann[#box[$(arrow.t "foc") = arrow.b$]]])]
  )]
]

King (1995: 210) 把它们放在 V′ 之下，是为了处理如下例子：

#ex(65)[
  #text(style: "italic")[俄语（King 1995: 209）]
  #wg(([Kupila], [plat’e], [Inna.]), ([bought], [dress], [Inna]))
  #trans[“因娜（焦点）买了一条连衣裙。”]
]

但这实际上确实违背了结构—功能映射原则 (52d)。以这种方式使用 S，就给出了 King 分析的一个明显处于 2001 综合框架之内的版本。

#subsec[再说德语]

然而德语提出了一个问题。Choi 的处理是在综合框架内的，尽管它起源于 1996 年，但 Berman (2003) 侵蚀了它的一个重要方面，即主语出现在 S 之下。具体而言，按照 Haider (1990, 1995)，她得出结论：各种被假定为主语的项目都包含在 VP 前置之中，其中也包括相当难以排除的非作格动词，它们不能像某些其他例子那样被解释为主格宾语：

#ex(66)[
  #text(style: "italic")[德语（Berman 2003: 36）]
  #wg(([Kinder], [gespielt], [haben], [hier], [noch], [nie.]), ([children], [played], [have], [here], [still], [never]))
  #trans[“孩子们还从来没在这儿玩过。”]
]

她的解决方案是在嵌套的 VP 之下引入所有论元（包括主语），她的 VP 与 Choi 的 V 没有明显区别，复杂动词位于底部，这在不同的框架中已有相当多的文献讨论。#box[#footnote[例如最简方案中的 Wurmbrand (2017)，LFG 中的 Zaenen & Kaplan (1995)。]]

遗憾的是，她没有为这个例子（正文中的 (28b)，也没有为类似的 (28a)）提供实际的树，但我建议如下：

#block(breakable: false)[
#ex(67)[
  #text(style: "italic")[德语]
  #scale(82%, ctreebox(above: 0.2em, below: 0.2em, ctree(spread: 1.05, (
    [CP],
    ([VP],
      ([VP],
        ([NP], ([N], [Kinder #linebreak() #text(size: 8.0pt)[children]])),
        ([V], [gespielt #linebreak() #text(size: 8.0pt)[played]]),
      ),
      ([V], [haben #linebreak() #text(size: 8.0pt)[have]])
    ),
    ([C′],
      ([VP],
        ([AdvP], [hier #linebreak() #text(size: 8.0pt)[here]]),
        ([VP],
          ([AdvP], [noch nie #linebreak() #text(size: 8.0pt)[never]]),
          ([(VP)])
        )
      )
    )
  ))))
]
]

其中带括号的 (VP) 是一种非正式记法，表示上方不加括号的 VP 的中心语由扩展中心语原则从 CP 的 Spec 位置提供。

这似乎要求修订 Choi 对德语的结构，如 (44a)；但另一方面，VP 内部的主语似乎受到限制；例如它们必须是不定指的。因此不能排除既有一个大多数主语所居的 S（如 Choi 所提议的），又有出现在 VP 中的主语（如 Haider 所提议的）。另一种词序也由“乱序”产生，对信息结构有强烈影响，Choi 对此作了广泛讨论。

#subsec[最后评论]

我们可以把前面各小节的讨论总结为一组规则，说明何时设定 S 而非 VP 作为 I 的补足语，以及在其他一些环境中何时设定 S。

#ex(68)[
  #grid(columns: (1.8em, 1fr), column-gutter: 0.35em, row-gutter: 0.4em, align: (left + top, left + top),
    [a.], [如果 IP 的 SPEC 有主语位置，并且主语出现在那里，而不是出现在 I 的补足语中，那么 I 的补足语是 VP，或者可能还有其他最大词汇投射。],
    [b.], [如果主语出现在补足语中，而不是出现在 IP 的 SPEC 中，那么 I 的补足语是 S。],
    [c.], [这可以以两种方式发生：要么 S 是非配置性的，以可变顺序引入谓语和论元（谓语的顺序可能在 S 的末尾或开头），要么 S 是配置性的，支配 NP 和一个谓语短语（最大投射）。]
  )
]

在这一语境中，我们把“主语”解释为既是核心语法功能（Bresnan et al. 2016: 97），又是话语（话题）语法功能（Bresnan et al. 2016: 100）。当然，当没有 I 的证据时，如在韩语中，我们也假定 S。

另一方面，功能投射的组织方式要通过带有动词性特征标记的元素相对于小句其他成员的位置安排来确定；一般的倾向是，当这些投射位于主要动词位置之前时，介入的项目比它们位于之后时更多，从而导致动词居末语言看起来缺少动词性功能投射的倾向。

显然，我们考虑过的许多语言都有待于仔细的重新分析，因为存在未解决的问题以及 LFG 早期版本与晚期版本之间的差异，同时还要考虑 Lowe & Lovestrand (2020) 的新短语结构理论。特别值得关注的是他加禄语中附着词位置的性质，以及像他加禄语和德语这样的非配置性语言中平坦结构与嵌套结构的问题——在那里论元的顺序是自由的，但谓语固定在一端或另一端。

一个我们尚未尝试深入探讨的小句结构重要研究是 Sells (2001) 关于瑞典语的研究，原因是它大量使用优选论，而优选论在 LFG 中尚未成为主流。然而，斯堪的纳维亚语言的词序和小句结构是一个极其复杂而有趣的领域，值得进一步研究。

最后，我将以一个关于非配置性性质的推测作结。这一推测是：非配置性 S 是历时地当一种语言如此广泛地使用受话语条件驱动的前置，以致学习者放弃试图分析它，而是把某种本质上相当于一个片段列表的东西作为 c-结构交回来时所产生的结果——这类似于 XLE 系统（Forst & King 2023 [本卷]）在找不到解析时会做的那样。但句法确实会为出现在 S 之下的 c-结构片段列表找到一个 f-结构。把非配置性 S 看作 c-结构解析的一种部分失败，这一想法会与 Lovestrand (2022) 对 Lowe & Lovestrand (2020) 理论所作的修订相一致：在那里，非配置性 S 没有范畴特征值。

#sec[致谢]

谨此感谢 Jane Simpson 和三位匿名审稿人的帮助。

#refhead()

#refitem[Akmajian, Adrian. 1984. Sentence types and the form-function fit. Natural Language & Linguistic Theory 2(1). 1–23. DOI: 10.1007/bf00233711.]

#refitem[Akmajian, Adrian, Susan Steele & Thomas Wasow. 1979. The category AUX in Universal Grammar. Linguistic Inquiry 10. 1–64.]

#refitem[Andrews, Avery D. 1996. Semantic case-stacking and inside-out unification. Australian Journal of Linguistics 16(1). 1–55. DOI: 10.1080/07268609608599530.]

#refitem[Andrews, Avery D. 2023. Complex predicates. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 267–308. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185946.]

#refitem[Asudeh, Ash. 2023. Glue semantics. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 651–697. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185964.]

#refitem[Austin, Peter K. & Joan Bresnan. 1996. Non-configurationality in Australian aboriginal languages. Natural Language & Linguistic Theory 14(2). 215–268. DOI: 10.1007/bf00133684.]

#refitem[Banfield, Ann. 1982. Unspeakable sentences: Narration and representation in the language of fiction. Boston: Routledge & Kegan Paul.]

#refitem[Belyaev, Oleg. 2023. Core concepts of LFG. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 23–96. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185936.]

#refitem[Berman, Judith. 2003. Clausal syntax of German. Stanford: CSLI Publications.]

#refitem[Borsley, Robert D. 2019. The complexities of the Welsh copula. In Stefan Müller & Petya Osanova (eds.), Proceedings of the 26th international conference on Head-Driven Phrase Structure Grammar, 5–25. Stanford: CSLI Publications.]

#refitem[Bresnan, Joan. 1982a. Control and complementation. Linguistic Inquiry 13(3). Reprinted in Bresnan 1982b, 343–434.]

#refitem[Bresnan, Joan (ed.). 1982b. The mental representation of grammatical relations. Cambridge, MA: The MIT Press.]

#refitem[Bresnan, Joan. 2001. Lexical-Functional Syntax. Oxford: Blackwell.]

#refitem[Bresnan, Joan, Ash Asudeh, Ida Toivonen & Stephen Wechsler. 2016. Lexical-Functional Syntax. 2nd edn. (Blackwell Textbooks in Linguistics 16). Malden, MA: Wiley-Blackwell.]

#refitem[Choi, Hye-Won. 1999. Optimizing structure in context: Scrambling and information structure. Stanford: CSLI Publications.]

#refitem[Chomsky, Noam. 1965. Aspects of the theory of syntax. Cambridge, MA: The MIT Press.]

#refitem[Chomsky, Noam. 1970. Remarks on nominalization. In Roderick A. Jacobs & Peter S. Rosenbaum (eds.), Readings in English transformational grammar, 184–221. Waltham, MA: Ginn.]

#refitem[Chomsky, Noam. 1981. Lectures on government and binding. Dordrecht: Foris Publications. DOI: 10.1515/9783110884166.]

#refitem[Chung, Sandra & James McCloskey. 1987. Government, barriers and small clauses in Modern Irish. Linguistic Inquiry 18(2). 173–237.]

#refitem[Dalrymple, Mary, Ronald M. Kaplan, John T. III Maxwell & Annie Zaenen (eds.). 1995. Formal issues in Lexical-Functional Grammar. Stanford: CSLI Publications.]

#refitem[Devine, A. M. & Laurence D. Stephens. 2000. Discontinuous syntax: Hyperbaton in Ancient Greek. Oxford: Oxford University Press.]

#refitem[Falk, Yehuda N. 1984. The English auxiliary system: A lexical-functional analysis. Language 60(3). 483–509. DOI: 10.2307/413988.]

#refitem[Foley, William A. & Robert Van Valin Jr. 1984. Functional syntax and universal grammar. Cambridge, UK: Cambridge University Press.]

#refitem[Forst, Martin & Tracy Holloway King. 2023. Computational implementations and applications. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 1083–1123. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185986.]

#refitem[Fukui, Naoki. 1986. A theory of category projection and its applications. Cambridge, MA: Massachusetts Institute of Technology. (Doctoral dissertation).]

#refitem[Gazdar, Gerald. 1982. Phrase structure grammar. In Pauline Jacobson & Geoffrey K. Pullum (eds.), The nature of syntactic representation, 131–186. Dordrecht: Reidel. DOI: 10.1007/978-94-009-7707-5_5.]

#refitem[Gerassimova, Veronica A. & Peter Sells. 2008. Long distance dependencies in Tagalog: The case for raising. In Charles B. Chang & Hannah J. Haynie (eds.), Proceedings of the 26th West Coast Conference on Formal Linguistics, 190–198. Somerville, MA: Cascadilla Press.]

#refitem[Grimshaw, Jane. 2000. Locality and extended projection. In Peter Coopmans, Martin Everaert & Jane Grimshaw (eds.), Lexical specification and insertion, 115–133. Amsterdam/Philadelphia: John Benjamins. DOI: 10.1075/cilt.197.07gri.]

#refitem[Haider, Hubert. 1990. PRO-BLEME. In Gisbert Fanslow & Sascha W. Felix (eds.), Structuren und Merkmale syntaktischer Kategorien, 121–143. Tübingen: Narr.]

#refitem[Haider, Hubert. 1995. Studies in phrase structure and economy. Unpublished manuscript, University of Stuttgart.]

#refitem[Hale, Ken. 1981. On the position of Warlpiri in a typology of the base. Bloomington, IN: Indiana University Linguistics Club. Distributed by Indiana University Linguistics Club, Bloomington.]

#refitem[Hale, Kenneth. 1973. Person marking in Warlpiri. In Stephen R. Anderson & Paul Kiparsky (eds.), A festschrift for Morris Halle, 308–344. New York: Holt, Rinehart & Winston.]

#refitem[Halpern, Aaron. 1995. On the placement and morphology of clitics. Stanford: CSLI Publications.]

#refitem[Ishikawa, Akira. 1985. Complex predicates and lexical operations in Japanese. Stanford: Stanford University. (Doctoral dissertation).]

#refitem[Jackendoff, Ray. 1977. X̄ syntax: A study of phrase structure (Linguistic Inquiry Monographs 2). Cambridge, MA: The MIT Press.]

#refitem[Kaufman, Daniel. 2010. The morphosyntax of Tagalog clitics: A typologically driven approach. Ithaca: Cornell University. (Doctoral dissertation).]

#refitem[Kaufman, Daniel & Victoria Chen. 2017. Clausal constituency and historical Austronesian morphosyntax. Handout for talk at 24th meeting of the Austronesian Formal Linguistics Association, University of Washington. https://bahasawan.com/wp-content/uploads/2020/01/Clausal-constituency-and-historical-AN-morphosyntax-H.pdf.]

#refitem[Keenan, Edward L. 1976. Towards a universal definition of subject. In Charles N. Li (ed.), Subject and topic, 303–333. New York: Academic Press.]

#refitem[King, Tracy Holloway. 1994. Focus in Russian yes-no questions. Journal of Slavic Linguistics 2. 92–120.]

#refitem[King, Tracy Holloway. 1995. Configuring topic and focus in Russian. Stanford: CSLI Publications.]

#refitem[Kroeger, Paul R. 1993. Phrase structure and grammatical relations in Tagalog. Stanford: CSLI Publications.]

#refitem[Kuhn, Jonas. 2023. LFG, Optimality Theory and learnability of languages. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 961–1032. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185980.]

#refitem[Laughren, Mary. 1989. The configurationality parameter and Warlpiri. In László Marácz & Pieter Muysken (eds.), Configurationality, 319–354. Republished in 2019 by De Gruyter Mouton. Dordrecht: Foris Publications.]

#refitem[Laughren, Mary. 2002. Syntactic constraints in a “free word order” language. In Mengistu Amberber & Peter Collins (eds.), Language universals and variation, 83–130. New York: Ablex Publishing Corp.]

#refitem[Legate, Julie Anne. 2008. Warlpiri and the theory of second position clitics. Natural Language & Linguistic Theory 26. 3–60. DOI: 10.1007/s11049-007-9030-0.]

#refitem[Liu, (Adlay) Kun-Long. 2017. Syntactic interactions with information structure in Squliq Atayal. Canberra: Australian National University. (Doctoral dissertation). DOI: 10.25911/5d7632016f800.]

#refitem[Louagie, Dana & Jean-Christophe Verstraete. 2016. Noun phrase constituency in Australian languages: A typological study. Linguistic Typology 20(1). 25–80. DOI: 10.1515/lingty-2016-0002.]

#refitem[Lovestrand, Joseph. 2022. Barayin morphosyntax. Oxford: Oxford University Press. DOI: 10.1093/oso/9780198851158.001.0001.]

#refitem[Lovestrand, Joseph & John J. Lowe. 2017. Minimal c-structure: Rethinking projection in phrase structure. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’17 conference, 285–305. Stanford: CSLI Publications.]

#refitem[Lowe, John J. & Joseph Lovestrand. 2020. Minimal phrase structure: A new formalized theory of phrase structure. Journal of Language Modelling 8(1). 1–51. DOI: 10.15398/jlm.v8i1.247.]

#refitem[Manning, Christopher D. 1996. Ergativity: Argument structure and grammatical relations (Dissertations in Linguistics). Stanford: CSLI Publications.]

#refitem[Matsumoto, Yo. 1996. Complex predicates in Japanese: A syntactic and semantic study of the notion ‘word’. Stanford: CSLI Publications.]

#refitem[Mohanan, K. P. 1982. Grammatical relations and clause structure in Malayalam. In Joan Bresnan (ed.), The mental representation of grammatical relations, 504–589. Cambridge, MA: The MIT Press.]

#refitem[Nash, David G. 1986. Topics in Warlpiri grammar. Published version of 1980 MIT Dissertation. New York: Garland.]

#refitem[Nordlinger, Rachel. 1998. Constructive case: Evidence from Australian languages. Stanford: CSLI Publications.]

#refitem[Nordlinger, Rachel. 2023. LFG and Australian languages. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 1253–1287. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185998.]

#refitem[Pesetsky, David & Esther Torrego. 2007. The syntax of valuation and the interpretability of features. In Simin Karimi, Vida Samiian & Wendy K. Wilkins (eds.), Phrasal and clausal architecture: Syntactic derivation and interpretation, 262–294. Amsterdam: John Benjamins. DOI: 10.1075/la.101.14pes.]

#refitem[Roberts, Ian G. 2005. Principles and parameters in a VSO language: A case study in Welsh. Oxford: Oxford University Press. DOI: 10.1093/acprof:oso/9780195168211.001.0001.]

#refitem[Rudin, Catherine. 1985. Aspects of Bulgarian syntax: Complementizers and WH constructions. Columbus, OH: Slavica.]

#refitem[Schachter, Paul. 1976. The subject in Philippine languages: Actor, topic, actor-topic, or none of the above? In Charles N. Li (ed.), Subject and topic, 491–518. New York: Academic Press.]

#refitem[Schachter, Paul. 1977. Reference-related and role-related properties of subjects. In Peter Cole & Jerrold M. Sadock (eds.), Grammatical relations (Syntax and Semantics 8), 279–306. New York: Academic Press.]

#refitem[Schachter, Paul & Fe T. Otanes. 1972. Tagalog reference grammar. University of California Press. DOI: 10.1525/9780520321205.]

#refitem[Schultze-Berndt, Eva. 2022. When subjects frame the clause: Discontinuous noun phrases as an iconic strategy for marking thetic constructions. Linguistics 60(3). 865–898. DOI: 10.1515/ling-2020-0138.]

#refitem[Schultze-Berndt, Eva & Candide Simard. 2012. Constraints on noun phrase discontinuity in an Australian language: The role of prosody and information structure. Linguistics 50. 1015–1058. DOI: 10.1515/ling-2012-0032.]

#refitem[Sells, Peter. 1994. Sub-phrasal syntax in Korean. Language Research 30(2). 351–386.]

#refitem[Sells, Peter (ed.). 2001. Formal and empirical issues in Optimality Theoretic syntax. Stanford: CSLI Publications.]

#refitem[Simpson, Jane. 1983. Aspects of Warlpiri morphology and syntax. Cambridge, MA: Massachusetts Institute of Technology. (Doctoral dissertation). https://dspace.mit.edu/handle/1721.1/15468. Published in revised form as Simpson (1991).]

#refitem[Simpson, Jane. 1991. Warlpiri morpho-syntax: A lexicalist approach. Dordrecht: Kluwer Academic Publishers.]

#refitem[Simpson, Jane & Joan Bresnan. 1983. Control and obviation in Warlpiri. Natural Language & Linguistic Theory 1(1). 49–64. DOI: 10.1007/bf00210375.]

#refitem[Sityar, Emily M. 1989. Pronominal clitics in Tagalog. Los Angeles: University of California, Los Angeles. (MA thesis).]

#refitem[Stucky, Susan. 1983. Verb phrase constituency and linear order in Makua. In Gerald Gazdar, Ewan Klein & Geoffrey K. Pullum (eds.), Order, concord and constituency. Dordrecht: Foris Publications. DOI: 10.1515/9783110876734-005.]

#refitem[Toivonen, Ida. 2001. The syntax of non-projecting words. Stanford: Stanford University. (Doctoral dissertation).]

#refitem[Wurmbrand, Susi. 2017. Verb clusters, verb raising, and restructuring. In Martin Everaert & Henk van Riemsdijk (eds.), The Wiley Blackwell companion to syntax, 2nd edn. Hoboken: John Wiley & Sons. DOI: 10.1002/9781118358733.wbsyncom103.]

#refitem[Zaenen, Annie. 2023. Information structure. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 823–853. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185972.]

#refitem[Zaenen, Annie & Ronald M. Kaplan. 1995. Formal devices for linguistic generalizations: West Germanic word order in LFG. In Jennifer S. Cole, Georgia M. Green & Jerry L. Morgan (eds.), Linguistics and computation, 3–27. Stanford: CSLI Publications. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 215–240).]