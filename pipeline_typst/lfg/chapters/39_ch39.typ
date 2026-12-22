#import "../template.typ": *

// 与 template.typ 中的 refitem 版式一致（兼容当前 Typst 对长度参数的要求）
#let refitem(body) = block(width: 100%, above: 0pt, below: 0.42em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.3em, justify: false, leading: 0.72em)
  #set text(size: 8.9pt)
  #body
]

// 带方框的变元/编号（如 HPSG 中的盒装变量 1、2、…）
#let bn(n) = box(stroke: 0.45pt + luma(55), inset: (x: 2.2pt, y: 0.9pt), baseline: 2.0pt, text(size: 0.78em, str(n)))

// 空方框（s-结构中的论元占位）
#let eb = box(stroke: 0.5pt + luma(45), width: 5.5pt, height: 7.5pt, inset: 0pt)

// 属性—值矩阵：左侧为加粗属性名，右侧为值；嵌套结构保持正常字号
#let A(..rows) = {
  let rs = rows.pos()
  table(
    columns: (auto, auto),
    align: (right + top, left + top),
    column-gutter: 0.45em,
    stroke: (x, y) => (
      left: if x == 0 { 0.55pt + luma(35) },
      right: if x == 1 { 0.55pt + luma(35) },
      top: none, bottom: none,
    ),
    inset: (y: 1.7pt, x: 1.5pt),
    ..rs.map(r => {
      if type(r) == array and r.len() == 2 {
        (align(right, text(weight: "bold", r.at(0))), align(left, r.at(1)))
      } else if type(r) == array { (r,) } else { (r,) }
    }).flatten()
  )
}

#let fn(body) = box(footnote(body))

// 值位置中的小字号 AVM
#let As(sz, ..rows) = text(size: sz, A(..rows))

// 逐词对照（行对齐）
#let gl(..cols) = text(size: 8.6pt, grid(
  columns: cols.pos().len(), column-gutter: 0.45em, row-gutter: 0.12em,
  align: center, ..cols.pos()
))

#chap(39, [LFG 与 HPSG])
#byline[亚当·普热皮乌尔科夫斯基（Adam Przepiórkowski）]
#affil[华沙大学；波兰科学院；牛津大学（University of Warsaw, Polish Academy of Sciences & University of Oxford）]

#block(width: 100%, above: 0em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #set text(size: 8.4pt, fill: luma(85))
  Adam Przepiórkowski. 2023. LFG and HPSG. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 1861–1918. Berlin: Language Science Press. DOI: 10.5281/zenodo.10186042.
]

#sec[引言]

本章旨在并置两种高度形式化的语法理论：词汇功能语法（Lexical Functional Grammar，LFG；Kaplan & Bresnan 1982，Bresnan et al. 2016，Dalrymple et al. 2019）与中心词驱动短语结构语法（Head-driven Phrase Structure Grammar，HPSG；Pollard & Sag 1987, 1994；Müller et al. 2021）#fn[本章不预设读者对 LFG 或 HPSG 有大量事先了解。]。LFG 酝酿于 1970 年代末，HPSG 则形成于 1980 年代中期，因此两种理论都已存在数十年之久。在这两种理论内部，众多现象都曾得到分析、随后又被重新分析，而且许多现象无疑还将在未来获得新的分析。有鉴于此，本章并不比较对某些现象的具体分析，而是聚焦于更为根本的问题：两种理论的总体表征架构（第 2 节）、导致这些表征的语法类型（第 3 节），以及两种理论所假定的模型（第 4 节）。Wechsler & Asudeh (2021) 比较了两种理论对各种现象的处理，因而可与本章互补。

#sec[表征]

在各自的学术共同体之外，两种理论最广为人知的身份都是句法理论，尽管在创立之初它们就已被设想为涵盖多个语言层级的理论（包括语义学）。两种理论的当前版本都拥有发展成熟的语义学方法，也都提出了表征其他语言层级的方案：两者都涉及形态层和信息结构层，HPSG 还涉及音系层，LFG 则涉及韵律层。

然而，两种理论在如何表征各个语言层级方面采取了相当不同的路径。

#subsec[LFG]

让我们先看看简单句 (1) 在两种理论中可能的表征，从图 1 中的 LFG 表征开始。

#ex(1)[She loves you.]

#figblock(1, [例句 (1) 的 LFG 表征], [
  #align(center)[
    #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.5em, align: horizon,
      ctree((
        [S],
        ([NP], ([Pron], [she])),
        ([VP], ([V], [loves]), ([NP], ([Pron], [you])))
      )),
      text(size: 10pt)[$phi arrow.r$],
      A(
        ("pred", [‘love〈subj,obj〉’]),
        ("subj", A(
          ("pred", [‘pro’]),
          ("prontype", [personal]),
          ("case", [nom]),
          ("index", A(("pers", [3]), ("num", [sg]), ("gend", [f])))
        )),
        ("obj", A(
          ("pred", [‘pro’]),
          ("prontype", [personal]),
          ("case", [acc]),
          ("index", A(("pers", [2])))
        )),
        ("tense", [pres])
      ),
      text(size: 10pt)[$sigma arrow.r$],
      A(
        ("rel", [love]),
        ("arg1", eb),
        ("arg2", eb)
      )
    )
  ]
])

LFG 表征的一个显著特点是多层级。图 1 包含三个这样的层级：成分结构（c-结构；左侧的树）、功能结构（f-结构；中间属性—值矩阵，简称 AVM）和语义结构（s-结构；右侧的 AVM）。前两个层级在性质上是句法的，它们是任何 LFG 分析的核心。其他层级的清单与确切性质（包括 s-结构）则存在一些争论。LFG 中广为假定的其他重要层级还包括韵律结构（综述见 Dalrymple et al. 2019: 第 11 章以及 Bögel 2023 [本卷]）和信息结构（见 Dalrymple et al. 2019: 第 10 章以及 Zaenen 2023 [本卷]）。论元结构也曾被假定为一个独立层级（例如见 Butt et al. 1997），但一旦以适当方式详细阐明语义学方法，独立的 a-结构似乎就不再需要（例如见 Asudeh & Giorgolo 2012 和 Findlay 2016）。

如图 1 所示，各表征层级通过映射函数相连（图中以层级之间的箭头表示）。其中一个函数通常称为 #box[$phi$]，把 c-结构映射到 f-结构；另一个函数 #box[$sigma$] 把 f-结构映射到 s-结构。这些函数不必是全域的（total）。尤其常常假定 #box[$phi$] 只把 c-结构的非终结节点映射到 f-结构。例如在图 1 中，最左侧的节点 NP 和 Pron 映射到表征主语的 f-结构（即 subj 属性的值），而它们所支配的终结节点 she 不映射；最右侧的节点 NP 和 Pron 映射到表征宾语的 f-结构，而终结节点 you 不映射，等等。类似地，#box[$sigma$] 的定义域由三个 f-结构组成（即包含 pred 属性的那些 f-结构），不包括作为 index 值的那些 f-结构。这些函数也不是满射的（非到上的），例如 f-结构中 index 的值就不在 #box[$phi$] 的值域内。

让我们简要看看各个层级。图 1 中的 c-结构应当不言自明。与派生理论不同（见 Sells 2023 [本卷]），但与更简句法（见 Varaschin 2023 [本卷]）和 HPSG 一样，LFG 假定非常简单的成分结构树，通常不含空语类——例外见 Bresnan et al. (2016: 第 9 章)——也不含大量功能性节点。成分结构被假定为在语言之间差异很大，尽管其语法须遵循某种适当放宽的 X′ 理论版本。#fn[例如见 Bresnan et al. (2016: 第 6 章) 和 Dalrymple et al. (2019: 第 3.2 节)。LFG 版本的 X′ 理论在多个方面有所放宽。标准 X′ 理论至多假定二叉分支，LFG 则不作此假定。此外，标准派生版本的 X′ 理论假定中心词的存在（或许随后移位到不同的树位置，或者一开始就实现为语音上为空的成分），而在 LFG 中，中心词在一条规则里可以是可选的，甚至在生成的树中完全缺席。在这个意义上，LFG 版本的 X′ 理论可以被视为关于描写的理论而非关于结构的理论。]

另一方面，功能结构在跨语言上更为统一。虽然它们包含形态句法信息（不同语言差别很大），其主要功能是表征主语、宾语等语法功能，而语法功能的清单被假定为普遍的。#fn[对这一假定的批判性讨论见 Patejuk & Przepiórkowski (2016)，回应见 Kaplan (2017)。] f-结构还包含“语义形式”——pred 属性的值——最初设计用来在句法中编码映射到语义表征的信息；正如文献中反复指出的，在当代 LFG 中，鉴于语义结构的存在，这一信息在很大程度上是冗余的。#fn[例如见 Dalrymple et al. (1993: 13–14) 和 Kuhn (2001: 第 1.3.3、1.4.1 节)。] 就图 1 而言，主 f-结构表征一个现在时的表述，其语义形式为 ‘love〈subj,obj〉’。该表述的主语和宾语都具有语义形式 ‘pro’，即它们都是代词，具体来说是（人称）代词。它们的形态句法信息在 case 和 index 的值中表示。#fn[LFG 与 HPSG 中的分析常常遵循 Wechsler & Zlatić (2003)，区分 index 一致与 concord 一致；这里我把 index 保留为单独的特征包，但不显式表示 concord 特征包，只表示其中的 case 特征。]

最后，s-结构包含纯粹的语义信息。在当前情形中，它表达的信息是：该表述的意义由关系 love 建模，该关系有两个论元，分别对应于主语和宾语。

#subsec[HPSG]

现在我们来看图 2 中 (1) 的 HPSG 表征。HPSG 表征在形式上更为统一：只有一种连续的数据结构用于表示所有语言层级的信息，即属性—值矩阵。#fn[图 2 也包含用尖括号表示的列表，但这只是 AVM 的简写记法，这些 AVM 具有 first 与 rest（或 head 与 tail）之类的属性，其值分别是列表的第一个元素（head）和列表的其余部分（tail）。] 具体而言，并没有独立的表征层级——所有成分结构、形态句法和语义信息都穿插在整个结构之中。

显然，形式统一性更强的代价是图 2 这类表征的可读性降低（对于不习惯的眼睛来说，简直是无法卒读）。有鉴于此，HPSG 实践者常常使用各种缩写和表征手段使表征更易读。例如，该图的结构可以像图 3 那样呈现，此时成分结构变得一目了然。

#figblock(2, [例句 (1) 的 HPSG 表征], [
  #align(center)[
    #text(size: 5.8pt)[
      #let wshe = A(
        ("word", []),
        ("phon", [⟨she⟩]),
        ("synsem", A(
          ("synsem", A(
            ("cat", A(
              ("category", A(
                ("head", A(("noun", []), ("case", [nom]))),
                ("val", A(("valence", A(("subj", [⟨⟩]), ("comps", [⟨⟩])))))
              ))
            )),
            ("cont", A(
              ("ppro", []),
              ("index", A(("ref", []), ("pers", [3]), ("num", [sg]), ("gend", [f])))
            ))
          ))
        ))
      )
      #let wyou = A(
        ("word", []),
        ("phon", [⟨you⟩]),
        ("synsem", A(
          ("synsem", A(
            ("cat", A(
              ("category", A(
                ("head", A(("noun", []), ("case", [acc]))),
                ("val", A(("valence", A(("subj", [⟨⟩]), ("comps", [⟨⟩])))))
              ))
            )),
            ("cont", A(("ppro", []), ("index", A(("ref", []), ("pers", [2])))))
          ))
        ))
      )
      #let wloves = A(
        ("word", []),
        ("phon", [⟨loves⟩]),
        ("synsem", A(
          ("synsem", A(
            ("cat", A(
              ("category", A(
                ("head", A(
                  ("verb", []),
                  ("vform", [fin]),
                  ("aux", [–]),
                  ("inv", [–])
                )),
                ("val", A(("valence", A(("subj", [⟨#bn(8)⟩]), ("comps", [⟨#bn(9)⟩])))))
              ))
            )),
            ("cont", A(
              ("love-rel", []),
              ("act", bn(3)),
              ("und", bn(5))
            ))
          ))
        ))
      )
      #let hdcomp = A(
        ("hd-comp-ph", []),
        ("phon", [⟨loves, you⟩]),
        ("synsem", A(
          ("synsem", A(
            ("cat", A(
              ("category", A(
                ("head", bn(10)),
                ("val", A(("valence", A(("subj", [⟨#bn(8)⟩]), ("comps", [⟨⟩])))))
              ))
            )),
            ("cont", bn(7))
          ))
        )),
        ("dtrs", [⟨ #bn(2), #wyou ⟩]),
        ("hd-dtr", grid(columns: (auto, auto), column-gutter: 0.5em, align: horizon, bn(2), wloves))
      )
      #A(
        ("hd-subj-ph", []),
        ("phon", [⟨she, loves, you⟩]),
        ("synsem", A(
          ("synsem", A(
            ("cat", A(
              ("category", A(
                ("head", bn(10)),
                ("val", A(("valence", A(("subj", [⟨⟩]), ("comps", [⟨⟩])))))
              ))
            )),
            ("cont", bn(7))
          ))
        )),
        ("dtrs", [⟨ #wshe , #bn(1) ⟩]),
        ("hd-dtr", grid(columns: (auto, auto), column-gutter: 0.5em, align: horizon, bn(1), hdcomp))
      )
    ]
  ]
])

#figblock(3, [例句 (1) 的 HPSG 简写表征], [
  #align(center)[
    #canvas(length: 1cm, {
      let nd(x, y, body) = draw.content((x, y), box(body, inset: 1.5pt))
      let ar(a, b, lab: none) = {
        draw.line(a, b, stroke: 0.55pt + luma(40))
        if lab != none {
          draw.content(((a.at(0) * 0.55 + b.at(0) * 0.45), (a.at(1) * 0.55 + b.at(1) * 0.45) + 0.18), text(size: 6.4pt, fill: luma(40), lab))
        }
      }
      nd(5.5, 7.2, A(
        ("hd-subj-ph", []),
        ("head", bn(10)),
        ("val", A(("subj", [⟨⟩]), ("comps", [⟨⟩]))),
        ("cont", bn(7))
      ))
      nd(1.4, 4.4, [#text(size: 7pt)[#bn(8) NP[nom]#bn(3) \ she]])
      nd(6.0, 4.4, A(
        ("hd-comp-ph", []),
        ("head", bn(10)),
        ("val", A(("subj", [⟨#bn(8)⟩]), ("comps", [⟨⟩]))),
        ("cont", bn(7))
      ))
      nd(4.2, 1.9, A(
        ("word", []),
        ("head", bn(10)),
        ("val", A(("subj", [⟨#bn(8)⟩]), ("comps", [⟨#bn(9)⟩]))),
        ("cont", bn(7))
      ))
      nd(9.4, 1.4, [#text(size: 7pt)[#bn(9) NP[acc]#bn(5) \ you]])
      ar((4.7, 6.5), (1.8, 5.1))
      ar((5.6, 6.4), (6.0, 5.6))
      ar((5.4, 3.5), (4.2, 2.7), lab: "hd")
      ar((6.8, 3.5), (9.0, 2.3))
      draw.content((4.0, 0.75), text(size: 7pt)[loves])
    })
  ]
])


仔细观察图 2 中的 AVM，我们首先可以注意到，与 LFG 中的 f-结构（或 s-结构）不同，HPSG 中的特征结构是有类型的。例如，整个 AVM 所表征的结构属于类型 hd-subj-ph（即 head-subject-phrase，中心词—主语短语），属性 hd-dtr 的值属于类型 hd-comp-ph（即 head-complement-phrase，中心词—补足语短语）。

正如第 3.2 节将更详细讨论的，类型决定由 AVM 所描述的对象（不一定是 AVM 本身，AVM 可能是这类对象的部分描写；这一点在下面至关重要）上可以出现以及必须出现哪些属性，以及这些属性的值可以是什么样的、必须是什么样的。#fn[用 HPSG 的行话说，这意味着特征结构是完全良类型的（totally well-typed；Carpenter 1992: 94–95；Pollard & Sag 1994: 18）。] 类型按继承层级排列，子类型继承超类型强加的条件，并可增加更多此类条件。#fn[有时有人论证说，LFG 模板（本质上是可以带参数的宏，就像编程语言中的宏）"can play the same role in capturing linguistic generalizations as hierarchical type systems in theories like HPSG"（Dalrymple et al. 2004: 207）；遗憾的是，详细讨论这两种机制的异同——尤其是关键的本体论差异——超出了这篇相当入门性的章节的范围。] 例如，hd-subj-ph 和 hd-comp-ph 都是 headed-phrase 的子类型，headed-phrase 是 phrase 的子类型，而 phrase 连同 word 又是 sign 的子类型；见图 4。

sign 的所有对象都必须有两个属性：phon 和 synsem（其作用我马上解释）。word 子类型不增加任何条件，图 2 中三个类型为 word 的附属 AVM 都恰好只有这两个属性，没有别的。另一方面，phrase 是 sign 的一个子类型，要求增加一个属性，即 dtrs（即 daughters，女儿），其值是直接成分的列表。phrase 的一个重要子类型是 headed-phrase；在 headed-phrase 中，直接成分之一被挑出作为句法中心词，这个成分是附加属性 hd-dtr（即 head-daughter，中心词女儿）的值。因此，任何类型为 headed-phrase 的对象都必须具有四个属性：phon、synsem、dtrs 和 hd-dtr。由于 hd-subj-ph 和 hd-comp-ph 不增加任何属性，对应于短语 she loves you 和 loves you 的两个 AVM 恰好具有这四个属性。

让我们更仔细地看看如何通过 dtrs 和 hd-dtr 属性编码成分结构。在图 2 的根 AVM 中，dtrs 的值是一个含两个元素的列表，第一个元素是 she 的词结构，第二个元素是 loves you 的 hd-comp-ph 结构。第二个元素在 dtrs 列表上仅标记为 #bn(1)，但它作为 hd-dtr 属性的值被完整呈现；像 #bn(1) 这样的带框数字应理解为约束变量，表示同一结构在不同位置多次出现（此处是在 dtrs 列表中和 hd-dtr 的值中）。结构 #bn(1) 作为（headed phrase 的一个子类型）headed phrase，也有属性 dtrs，其值是 loves 与 you 两个结构的对，还有属性 hd-dtr，它挑出 loves 的结构作为中心词。dtrs、hd-dtr 及其值的这种配置编码了图 3 的句法树。

phrase 结构的另外两个属性（也出现在 word 结构上）是 phon 和 synsem。在不处理音系学或语音学的著作中，phon 的值被取为词的列表，如图 2 那样；但显然，在完备的表征中，phon 的值必须是高度结构化的。#fn[例如见 Bird & Klein (1994) 和 Höhle (1999) 提出的两种截然不同的方案。] 就我们的目的而言，synsem 的值更重要——它们表示除成分结构之外的所有语法信息。图 2 呈现的是略有简化的 synsem 值：它省略了 synsem 结构中负责非局部信息的部分，即与无界依存和关系从句相关的簿记工作（见 Borsley & Crysmann 2021、Arnold & Godard 2021、Chaves 2021 及其中的参考文献）。#fn[通常，synsem 结构包含两个属性：local 和 nonlocal。由于这里省略了 nonlocal 及其值，本章也不再提及 local 属性，并把类型为 local 的值呈现为类型为 synsem 的 synsem 值。] 局部信息分配在 cat(egory) 和 cont(ent) 两个属性之间，此外还有这里也未表示的 context（见 Pollard & Sag 1994: 332–337，以及 De Kuthy 2021 及其中的参考文献）。cont 表示语义信息，其地位相当于 LFG 中分布在 f-结构与 s-结构之间的信息。例如，两个人称代词（见两个类型为 ppro 的 cont 值）贡献指称索引，记作 #bn(3) 和 #bn(5)；动词贡献 love-rel(ation)，以 she 的索引 #bn(3) 为 act(or)，以 you 的索引 #bn(5) 为 und(ergoer)。这种动词语义沿着动词中心词链共享，因此 loves、loves you 和 she loves you 的结构都具有相同的 cont 值 #bn(7)。

synsem 值的另一部分是 category 结构，它建模形态句法与组合属性。前者是 head 的值：she 是主格（代）名词，you（在这里）是宾格（代）名词，loves 是定式动词（非助动词、非倒装）。head 的值在母亲与其中心词女儿之间共享——见 #bn(10) 的多次出现。最后，组合属性编码在 val(ence) 的值中：动词 loves 需要一个主语（#bn(8)——she 的 synsem 值）和一个补足语（#bn(9)——you 的 synsem 值）；loves you 不再期待进一步的补足语，但仍需要一个主语；而 she loves you 是一个完全饱和的最大投射——其配价特征的值是空列表。这类最大投射通常按图 3 所示的方式缩写：NP[nom]#bn(3) 表示（其 synsem 值为）这样一个结构：subj 和 comps 为空，head 指明一个主格名词，且 cont|index 的值为 #bn(3)。#fn[LFG 中路径的属性分隔符是空格，例如 “subj case”；HPSG 中则使用竖线，例如 “synsem|cat|head|case”。]

#figblock(4, [HPSG 类型层级的一个小片段], [
  #align(center)[
    #canvas(length: 1cm, {
      let bx(x, y, w, body) = draw.content((x, y), box(width: w, stroke: 0.55pt + luma(45), inset: (x: 4pt, y: 2.5pt), text(size: 7.6pt, body)))
      let ln(x1, y1, x2, y2) = draw.line((x1, y1), (x2, y2), stroke: 0.55pt + luma(45))
      bx(6.0, 3.6, 4.4cm)[#text(weight: "bold")[sign] \ phon : list \ synsem : synsem]
      bx(3.4, 1.9, 2.0cm)[#text(weight: "bold")[word]]
      bx(8.2, 1.9, 2.6cm)[#text(weight: "bold")[phrase] \ dtrs : list]
      bx(6.5, 0.15, 3.3cm)[#text(weight: "bold")[headed-phrase] \ hd-dtr : sign]
      bx(11.6, 0.15, 3.6cm)[#text(weight: "bold")[non-headed-phrase]]
      bx(5.1, -1.65, 2.2cm)[#text(weight: "bold")[hd-subj-ph]]
      bx(8.4, -1.65, 2.6cm)[#text(weight: "bold")[hd-comps-ph]]
      ln(5.55, 3.05, 3.9, 2.35)
      ln(6.5, 3.05, 8.1, 2.35)
      ln(7.6, 1.55, 7.2, 0.6)
      ln(9.0, 1.55, 11.2, 0.6)
      ln(7.35, -0.25, 6.15, -1.15)
      ln(8.5, -0.25, 9.1, -1.15)
    })
  ]
])

#subsec[比较]

#subsubsec[表征层级]

图 1 和图 2 中的两个结构在某种意义上看起来有些相似，因为二者都使用复杂的 AVM；但它们在另一种意义上又非常不同：LFG 表征区分多个层级，每个层级有自己的数据结构，层级之间由函数映射相连，而 HPSG 表征则是一个整体式的 AVM。这一差异有多重要？我的看法是，它没有通常假定的那么重要。例如，可以定义一个双射（一一对应），把图 1 这样的 LFG 表征与图 5 这样相应的类 HPSG 整体式 AVM 表征对应起来。在这种表征中，c-结构借助 label、dtrs 和 phon 属性进行编码，从 c-结构到 f-结构的映射 #box[$phi$] 通过属性 synsem 实现，而从 f-结构到 s-结构的映射 #box[$sigma$] 则通过属性 cont 实现。#fn[事实上，这种表征使 pred 值相对于 s-结构（即这里的 cont 值）的冗余——第 2.1 节曾提及——变得格外显眼。]

#figblock(5, [例句 (1) 的类 HPSG 式 LFG 表征], [
  #align(center)[
    #text(size: 6.3pt)[
      #let den = A(
        ("phon", [⟨she⟩]),
        ("label", [Pron]),
        ("synsem", bn(8))
      )
      #let den2 = A(("phon", [⟨you⟩]), ("label", [Pron]), ("synsem", bn(9)))
      #A(
        ("phon", [⟨she, loves, you⟩]),
        ("label", [S]),
        ("synsem", grid(columns: (auto, auto), column-gutter: 0.4em, align: horizon, bn(0), A(
          ("pred", A(("fn", [love]), ("args", [⟨#bn(8), #bn(9)⟩]))),
          ("subj", grid(columns: (auto, auto), column-gutter: 0.4em, align: horizon, bn(8), A(
            ("pred", [pro]),
            ("prontype", [personal]),
            ("case", [nom]),
            ("cont", grid(columns: (auto, auto), column-gutter: 0.4em, align: horizon, bn(3), A(
              ("index", A(("pers", [3]), ("num", [sg]), ("gend", [f])))
            )))
          ))),
          ("obj", grid(columns: (auto, auto), column-gutter: 0.4em, align: horizon, bn(9), A(
            ("pred", [pro]),
            ("prontype", [personal]),
            ("case", [acc]),
            ("cont", grid(columns: (auto, auto), column-gutter: 0.4em, align: horizon, bn(5), A(
              ("index", A(("pers", [2])))
            )))
          ))),
          ("tense", [pres]),
          ("cont", grid(columns: (auto, auto), column-gutter: 0.4em, align: horizon, bn(7), A(
            ("rel", [love]),
            ("arg1", bn(3)),
            ("arg2", bn(5))
          )))
        ))),
        ("dtrs", [⟨ #A(
          ("phon", [⟨she⟩]),
          ("label", [NP]),
          ("synsem", bn(8)),
          ("dtrs", [⟨ #den ⟩])
        ), #A(
          ("phon", [⟨loves, you⟩]),
          ("label", [VP]),
          ("synsem", bn(0)),
          ("dtrs", [⟨ #A(
            ("phon", [⟨loves⟩]),
            ("label", [V]),
            ("synsem", bn(0))
          ), #A(
            ("phon", [⟨you⟩]),
            ("label", [NP]),
            ("synsem", bn(9)),
            ("dtrs", [⟨ #den2 ⟩])
          ) ⟩])
        ) ⟩])
      )
    ]
  ]
])

反过来，图 2 的 HPSG 表征也可以拆解并“LFG 化”，如图 6 所示。c-结构中的非终结节点是 AVM，这一事实本身并不是问题；在 LFG 中，人们常常假定 c-结构节点标签实际上是特征矩阵的缩写（例如见 Kaplan 1995、Dalrymple 2017 以及 Lowe & Lovestrand 2020）。略显不寻常的是，这些 AVM 中的某些属性是列表值，并且指称同一 c-结构内的其他 AVM（而不是指称此类 AVM 内部的特定值，如 Lowe & Lovestrand 2020 那样）。然而，这似乎并不违反任何深层的 LFG 原则。

#figblock(6, [例句 (1) 的类 LFG 式 HPSG 表征], [
  #align(center)[
    #canvas(length: 1cm, {
      let nd(x, y, body) = draw.content((x, y), box(body, inset: 1.5pt))
      let ar(a, b) = draw.line(a, b, stroke: 0.55pt + luma(40))
      nd(4.2, 6.6, A(("cat", [verb]), ("subj", [⟨⟩]), ("comps", [⟨⟩])))
      nd(1.4, 4.9, grid(columns: (auto, auto), column-gutter: 0.35em, align: horizon, bn(8), A(
        ("cat", [noun]), ("subj", [⟨⟩]), ("comps", [⟨⟩]))))
      nd(4.6, 4.9, A(("cat", [verb]), ("subj", [⟨#bn(8)⟩]), ("comps", [⟨⟩])))
      nd(3.4, 2.9, A(("cat", [verb]), ("subj", [⟨#bn(8)⟩]), ("comps", [⟨#bn(9)⟩])))
      nd(6.6, 2.9, grid(columns: (auto, auto), column-gutter: 0.35em, align: horizon, bn(9), A(
        ("cat", [noun]), ("subj", [⟨⟩]), ("comps", [⟨⟩]))))
      draw.content((1.4, 4.0), text(size: 7pt)[she])
      draw.content((3.4, 2.0), text(size: 7pt)[loves])
      draw.content((6.6, 2.0), text(size: 7pt)[you])
      ar((3.9, 6.0), (1.8, 5.4))
      ar((4.3, 6.0), (4.6, 5.5))
      ar((3.9, 4.3), (3.5, 3.5))
      ar((5.4, 4.3), (6.4, 3.5))
      nd(9.5, 4.8, A(
        ("subj", A(("case", [nom]), ("index", A(("pers", [3]), ("num", [sg]), ("gend", [f]))))),
        ("comp", A(("case", [acc]), ("index", A(("pers", [2]))))),
        ("vform", [fin]),
        ("aux", [–]),
        ("inv", [–])
      ))
      nd(13.5, 2.0, A(("rel", [love]), ("act", eb), ("und", eb)))
      draw.line((6.0, 6.3), (8.3, 5.2), stroke: 0.55pt + luma(35), mark: (end: ">", scale: 0.5))
      draw.content((7.2, 6.0), text(size: 8pt, $phi$))
      draw.line((11.1, 4.6), (12.7, 2.7), stroke: 0.55pt + luma(35), mark: (end: ">", scale: 0.5))
      draw.content((12.2, 4.1), text(size: 8pt, $sigma$))
    })
  ]
])

LFG 语法及其引出的多层级表征试图捕捉的是各个语言层级的认知模块性与封装性；成分结构、功能结构、语义结构等各自拥有自己的基元与操作集合，它们之间的交互只能通过映射函数 #box[$phi$]、#box[$sigma$] 等进行。相比之下，HPSG 并不尝试这种封装，因此在该理论中很容易陈述同时指称句子结构中任意部分的约束，例如某个动词的语音属性与其主语的语义；这样的约束在 LFG 中陈述起来要繁琐得多。另一方面，实际的 LFG 分析有时确实会利用 #box[$phi$]、#box[$sigma$] 等的逆，即从 f-结构层面指称 c-结构、从 s-结构层面指称 f-结构，因此原则上可以从任何层级指称任何其他层级。#fn[然而，正如 Ash Asudeh（私人通信）所指出的，LFG 中的对应函数通常不是单射（即多对一的），因此它们的逆是真正的关系而不是函数。例如，#box[$phi$] 把特定的 c-结构节点映射到特定的 f-结构，而 #box[$phi$] 的逆会把 f-结构映射到 c-结构节点的集合，这使得从 f-结构层面指称特定的 c-结构节点更为困难。对应函数之逆的这种“模糊化”或“模糊性”，或许可以被视为关于语法层级封装性的实质性假设。] 因此，在语言层级封装问题上，LFG 与 HPSG 的差异是程度上的——以及跨语法层级陈述约束的相对难易上的——而不是完全封装与完全缺乏封装之间的绝对差别。

总之，虽然像图 1 和图 6 这样区分语言层级的表征肯定比图 2 和图 5 这样整体式的表征更直接可读，但很难说 LFG 与 HPSG 所预设的语言分析种类之间存在任何根本差异。#fn[但关于 LFG 与 HPSG 背后的形式系统的表达力，见第 3.3.3 节。]

#subsubsec[语法功能]

HPSG 与 LFG 之间也许更重要——而且在语言学上肯定更有内容——的差异涉及语法功能。在 LFG 中，每个论元都具有不同的语法功能，这些功能取自一个包含 subj(ect)、obj(ect) 的清单，如图 1 所示，此外还有 obl(ique)、comp(lement)（封闭的句子论元）、xcomp（开放的动词性论元）等。此外，至少 obj 和 obl 常常带有题元角色、语法格或特定介词的索引。例如，对于句子 (2)，f-结构在 subj（对应 you）和 obj（对应 me）之外还会包含另一个属性，即 obj#sub[theme]（对应 your money）。类似地，对于 (3)，to you 的语法功能可以是 obl#sub[goal]，等等（例如见 Dalrymple et al. 2019: 第 10.3 节及其中的参考文献）。

#ex(2)[You never give me your money.]
#ex(3)[But what I’ve got I’ll give to you.]

HPSG 命名论元的方式截然不同：通常只区分 subj(ect)（见 Pollard & Sag 1994: 第 9 章及其中的参考文献），而且常常纯粹出于树结构配置的考虑，其余所有论元都列在谓词的 comp(lement)s 值中。对于像 love 这样的二元动词，这一差异并不显眼；但对于比如说 give，两个非主语论元都会是 comps 列表的元素，无论它们实现为直接宾语和主题宾语（如 (2)），还是实现为直接宾语和终点旁格（如 (3)）。因此，subj 和 comps 这两个属性就足以涵盖任何论元配置。#fn[此外，subj/comps 二分法在某些版本的 HPSG 中并未被假定（包括 Pollard & Sag 1987 的早期版本和 Pollard & Sag 1994 第 1–8 章，以及有时被视为 HPSG 一个版本的 Sag 2012 的基于符号的构式语法），在某些语言的 HPSG 语法中也未假定（例如德语；Stefan Müller，私人通信）。]

注意，这是 LFG 与 HPSG 作为语言学理论之间的差异，而不是作为语言形式系统之间的差异。任一路径都可以在另一种形式系统中模拟。例如，在 LFG 内部，Alsina (1996) 提议把显式命名的语法功能限制为主语和宾语，Patejuk & Przepiórkowski (2016) 和 Przepiórkowski (2016) 进一步为这一路径辩护，并受 HPSG 对扩展论元结构的分析启发，给出了 LFG 形式化。#fn[另有两个更形式化的论据支持在本质上是 LFG 的框架中采用类 HPSG 的语法功能表征，见 Johnson (1988: 第 4 章)：第一，它们免除了 LFG 的完整性与连贯性原则（参看第 3.3.4 节）的需要，而这些原则是通过形式上存在问题的（参看第 4.3.3 节）约束性陈述编码的；第二，它们引出了对荷兰语不定式结构的分析，该分析不同于当时标准的 LFG 分析，不违反离线可解析性约束（参看第 3.3.3 节）。（Johnson (1988) 自己对荷兰语不定式结构的分析所存在的一些问题，在 Zaenen & Kaplan 1995 中被指出。）] 反过来，关于特定论元之语法功能的显式信息也可以添加到 HPSG 表征中，如 Ackerman & Webelhuth (1998) 或 Hellan (2019) 所做的那样。

#subsubsec[词形]

我想指出的图 1 与图 2 两种表征之间的最后一个差异，涉及词串在这些表征中的位置。传统上，在 LFG 中，词形序列——即表述的形式——是 c-结构的产出（yield），也就是叶节点的序列。因此，寻找一个表述的 LFG 表征，就相当于寻找一个语法表征，使得其 c-结构的产出正是该表述。

而在 HPSG 中，表述中的词序列是该表述 phon 属性的值。这意味着寻找一个表述的 HPSG 表征，归结为寻找一个语法结构，使得 phon 的值正是该表述中词的列表。通常这相当于与从成分树叶子读出的相同的词序列。例如，如果在一棵简单的二叉树中，第一个成分的 phon 是 〈come〉，第二个成分的 phon 是 〈together〉，那么母亲的 phon 就是 〈come, together〉，而不是 〈together, come〉（也不是 〈drive, my, car〉或别的什么）。这种对应关系在图 2 的表征中明确存在，在图 3 的简写表征中被隐含地假定，但 HPSG 中有一套发展成熟的线性化理论，允许对这种对应关系进行受控的偏离。

关于词形串在两种语言学理论中的确切作用，我将在第 3.3.1 节进一步讨论。

#subsec[小结]

让我们总结一下 LFG 与 HPSG 所假定的表征种类之间的异同。LFG 的多层级架构与 HPSG 所假定的整体式结构之间著名的差异，对两种理论的许多实践者来说当然很重要，并且影响着（LFG 表征的）可读性以及（为使 HPSG 表征可读而）应用额外约定和缩写的必要性；但在我看来，其实质后果很小。把 LFG 表征无损地转换为类 HPSG 表征是轻而易举的，反过来，HPSG 结构也可以转换为类 LFG 表征，区分成分结构、表示其他句法信息的结构以及语义结构。

然而，图 1 与图 2 的表征中至少还有两个更为实质的差异很显眼。一个涉及语法功能：LFG 中每个论元有一个功能，HPSG 中只有一个被区分的论元。另一个涉及构成表述的词序列的位置：LFG 中通常假定这一序列对应于 c-结构中叶节点的序列，而 HPSG 允许词串与成分结构相互分离。

#sec[语法]

什么样的语法会导致图 1 和图 2 那样的表征？我先考察 LFG，再考察 HPSG，然后比较两种路径。

#subsec[LFG]

以下是生成图 1 中结构的 LFG 语法的相关部分。#fn[这里只假定核心机制——除 #box[$sigma$] 投射的 s-结构之外——它们大多已出现在 Kaplan & Bresnan (1982) 中。关于后来的增补，如功能不确定性（包括由内而外功能不确定性）、偏离路径约束、限制算子、局部名称、模板等，例如见 Dalrymple et al. (2019: 第 6 章)。]

#text(weight: "bold")[语法规则：]

#ex("4")[
  #grid(columns: (auto, auto, auto, auto), column-gutter: 0.8em, align: (left + top, center + top, left + top, left + top),
    [S], [$arrow.r$],
    grid(columns: (auto,), row-gutter: 0.25em,
      text(weight: "bold")[NP], [(↑ subj) = ↓], [(↓ case) = nom]),
    grid(columns: (auto,), row-gutter: 0.25em,
      text(weight: "bold")[VP], [↑= ↓], [(↓ tense)])
  )
]

#ex("5")[
  #grid(columns: (auto, auto, auto, auto), column-gutter: 0.8em, align: (left + top, center + top, left + top, left + top),
    [VP], [$arrow.r$],
    grid(columns: (auto,), row-gutter: 0.25em, text(weight: "bold")[V], [↑= ↓]),
    grid(columns: (auto,), row-gutter: 0.25em,
      text(weight: "bold")[NP], [(↑ obj) = ↓], [(↓ case) = acc])
  )
]

#ex("6")[
  #grid(columns: (auto, auto, auto), column-gutter: 0.8em, align: (left + top, center + top, left + top),
    [NP], [$arrow.r$],
    grid(columns: (auto,), row-gutter: 0.25em, text(weight: "bold")[Pron], [↑= ↓])
  )
]

#text(weight: "bold")[词库：]

#ex("7")[
  #grid(columns: (auto, auto), column-gutter: 1.2em, align: (left + top, left + top),
    grid(columns: (auto, auto), column-gutter: 0.6em, [loves], text(weight: "bold")[V]),
    grid(columns: (auto,), row-gutter: 0.25em,
      [(↑ pred) = ‘love〈subj,obj〉’],
      [(↑ subj index pers) =#sub[c] 3],
      [(↑ subj index num) =#sub[c] sg],
      [(↑ tense) = prs],
      [(↑ σ rel) = love],
      [(↑ σ arg1) = (↑ subj) σ],
      [(↑ σ arg2) = (↑ obj) σ]
    )
  )
]

#ex("8")[
  #grid(columns: (auto, auto), column-gutter: 1.2em, align: (left + top, left + top),
    grid(columns: (auto, auto), column-gutter: 0.6em, [she], text(weight: "bold")[Pron]),
    grid(columns: (auto,), row-gutter: 0.25em,
      [(↑ pred) = ‘pro’],
      [(↑ prontype) = personal],
      [(↑ case) = nom],
      [(↑ index pers) = 3],
      [(↑ index num) = sg],
      [(↑ index gend) = f]
    )
  )
]

#ex("9")[
  #grid(columns: (auto, auto), column-gutter: 1.2em, align: (left + top, left + top),
    grid(columns: (auto, auto), column-gutter: 0.6em, [you], text(weight: "bold")[Pron]),
    grid(columns: (auto,), row-gutter: 0.25em,
      [(↑ pred) = ‘pro’],
      [(↑ prontype) = personal],
      [(↑ index pers) = 2]
    )
  )
]

LFG 语法可以视为带标注的上下文无关文法（Context-Free Grammar，CFG）；(4)–(9) 中语法的纯 CFG 部分如下：

#ex("4′")[S #box[$arrow.r$] NP VP]
#ex("5′")[VP #box[$arrow.r$] V NP]
#ex("6′")[NP #box[$arrow.r$] Pron]
#ex("7′")[V #box[$arrow.r$] loves]
#ex("8′")[Pron #box[$arrow.r$] she]
#ex("9′")[Pron #box[$arrow.r$] you]

在标注中，↑ 指经由 #box[$phi$] 函数与树中母节点相关联的 f-结构（对于词汇条目而言即前终结节点），↓ 指与当前节点相关联的 f-结构。例如，规则 (4) 中 S 之下 NP 下方的功能等式 #box[(↑ subj) = ↓] 说的是：与 S 节点相关联的 f-结构具有属性 subj，其值是与 NP 节点相关联的 f-结构。NP 下方的另一个等式 #box[(↓ case) = nom] 说的是：这个 NP 的 f-结构具有属性 case，其值为 nom。同一条规则中 VP 下方的中心词等式 #box[↑= ↓] 说的是：S 与 VP 关联到同一个 f-结构。

这些是所谓的“定义等式”——可以认为它们构造性地建立表征。规则 (4) 中 VP 下方的陈述 #box[(↓ tense)] 是一个约束条件，要求在与 VP 节点相关联的 f-结构中出现属性 tense。这个约束条件不能替换为像 #box[(↓ tense) = prs] 这样的定义等式，因为人们假定不定式动词根本没有 tense 属性，因此这种定义等式的效果会错误地把属性 tense（及其值 prs）添加到这类无时形式的 f-结构中。类似地，loves 的词汇条目 (7) 中的约束等式 #box[(↑ subj index pers) =#sub[c] 3] 要求：与该动词主语相关联的 f-结构具有属性 index，其值具有属性 pers，且该属性的值为 3；但这个值不是由动词本身指派的——必须由语法的其他部分（在这里是 she 的词汇条目 (8)）来负责这一点。正如我们将在第 4.3.3 节看到的，这类约束性陈述的存在给 LFG 的模型论形式化带来了困难。

虽然符号 ↑ 和 ↓ 只是隐含地指称把 c-结构映射到 f-结构的函数 #box[$phi$]，函数 #box[$sigma$]（把 f-结构映射到 s-结构）则在一些陈述中被明确提及。例如，词汇条目 (7) 中的陈述 #box[(↑ σ arg1) = (↑ subj) σ] 相当简洁地说：存在一个 s-结构与跟前终结节点 V 相关的 f-结构相关联；这个 s-结构包含属性 arg1；该属性的值是与作为该前终结节点相关 f-结构中 subj 之值的 f-结构相关联的 s-结构。很容易检验，图 1 中的表征反映了这一陈述以及本小节中的所有其他陈述。

#subsec[HPSG]

理论性的 HPSG 语法给人的感觉非常不同：它们没有 CFG 骨架，而是包含关于各种类型语言对象的陈述——不仅是短语和词，还有配价、内容、格等。#fn[然而，其中一些陈述，即直接支配图式（Immediate Dominance Schemata；Pollard & Sag 1994: 第 1.5 节），直接编码了短语结构规则的某些效果。] HPSG 语法由两部分组成：类型层级（第 2.2 节已提及，也称“种类层级”和“签名”）与理论本身。

图 2 的 AVM 所假定的类型层级的一个小片段已在图 4 中给出，更大的一部分则呈现在图 7 中。这个类型层级似乎提到了图 2 中出现的所有类型，但实际上它并不包含出现在 phon 值中的词形的类型；在对 phon 值的最简单处理中，每个词形都是诸如 she 或 loves 之类类型的原子。（在更全面的处理如 Höhle 1999 中，phon 值是高度结构化的，包含各种音系信息。）在一个更真实的语法中，类型层级还会包含更多 headed-phrase 的子类型（见 Abeillé & Borsley 2021: 第 5–6 节及其中的参考文献）、content 之下的一个更大的类型子层级（例如见 Richter & Sailer 1997, 1999 和 Davis 2001，它们针对语义表征的不同方面提出了两种非常不同的方案）、head 子类型的多重继承层级（Malouf 1998）、更多 vform 的子类型，等等。如图 7 所示，类型层级不仅仅是类型的简单分类法：它们还决定特定类型的结构中可能出现哪些属性，以及这些属性的值的类型。

#figblock(7, [HPSG 类型层级的较大部分], [
  #align(center)[
    #scale(x: 80%, y: 90%)[
    #canvas(length: 1cm, {
      let b(x, y, body, w: auto, sz: 7.3pt) = draw.content((x, y), box(width: w, stroke: 0.5pt + luma(45), inset: (x: 3pt, y: 1.8pt), text(size: sz, body)))
      let ln(a, b, dash: none) = draw.line(a, b, stroke: (paint: luma(45), thickness: 0.5pt, dash: dash))
      // 顶层
      b(5.6, 8.2, [#text(weight: "bold")[object]])
      b(5.6, 7.1, [#text(weight: "bold")[sign] \ phon : list \ synsem : synsem])
      b(2.4, 5.6, [#text(weight: "bold")[word]])
      b(8.9, 5.6, [#text(weight: "bold")[phrase] \ dtrs : list])
      b(6.7, 4.0, [#text(weight: "bold")[headed-phrase] \ hd-dtr : sign])
      b(11.4, 4.0, [#text(weight: "bold")[non-headed-phrase]])
      b(5.1, 2.5, [#text(weight: "bold")[hd-subj-ph]])
      b(8.3, 2.5, [#text(weight: "bold")[hd-comps-ph]])
      ln((5.6, 8.0), (5.6, 7.5))
      ln((5.3, 6.7), (2.7, 6.0))
      ln((6.0, 6.7), (8.6, 6.0))
      ln((8.2, 5.1), (7.0, 4.5))
      ln((9.6, 5.1), (11.3, 4.5))
      ln((6.6, 3.4), (5.3, 2.9))
      ln((7.2, 3.4), (8.2, 2.9))
      // synsem 侧
      b(13.4, 6.6, [#text(weight: "bold")[synsem] \ cat : category \ cont : content], sz: 7.1pt)
      ln((6.4, 7.0), (12.6, 6.8), dash: "dashed")
      b(13.4, 5.1, [#text(weight: "bold")[category] \ head : head \ val : valence], sz: 7.1pt)
      b(13.4, 3.7, [#text(weight: "bold")[content]], sz: 7.1pt)
      ln((13.4, 6.2), (13.4, 5.6))
      ln((13.4, 4.7), (13.4, 4.1))
      b(11.9, 2.6, [#text(weight: "bold")[ppro] \ index : ref], sz: 7.1pt)
      b(15.1, 1.2, [#text(weight: "bold")[love-rel] \ act : ref \ und : ref], sz: 7.1pt)
      ln((12.9, 3.4), (12.3, 3.1))
      ln((14.0, 3.4), (15.1, 1.9))
      b(11.4, 1.2, [#text(weight: "bold")[ref] \ pers : person \ num : number \ gend : gender], sz: 7.1pt)
      ln((11.9, 2.2), (11.6, 1.7))
      ln((15.0, 0.8), (14.4, 1.2))
      b(9.7, 0.0, [#text(weight: "bold")[person] \ 1 \ 2 \ 3], sz: 7.1pt)
      b(11.9, 0.0, [#text(weight: "bold")[number] \ sg \ pl], sz: 7.1pt)
      b(13.9, 0.0, [#text(weight: "bold")[gender] \ f \ m \ n], sz: 7.1pt)
      ln((11.2, 0.7), (10.2, 0.5))
      ln((11.5, 0.7), (11.9, 0.5))
      ln((12.2, 0.7), (13.6, 0.5))
      // head / valence 侧
      b(16.0, 5.1, [#text(weight: "bold")[head]], sz: 7.1pt)
      b(16.0, 3.7, [#text(weight: "bold")[valence] \ subj : list \ comps : list], sz: 7.1pt)
      ln((14.4, 5.1), (15.4, 5.1))
      ln((15.0, 4.8), (15.4, 3.8))
      b(15.4, 2.6, [#text(weight: "bold")[verb] \ vform : vform \ aux : bool \ inv : bool], sz: 7.0pt)
      b(17.7, 2.6, [#text(weight: "bold")[noun] \ case : case], sz: 7.0pt)
      ln((15.8, 4.7), (15.6, 3.2))
      ln((16.4, 4.7), (17.6, 3.2))
      b(17.0, 1.2, [#text(weight: "bold")[vform] \ fin \ inf], sz: 7.0pt)
      b(18.8, 1.2, [#text(weight: "bold")[bool] \ + \ –], sz: 7.0pt)
      ln((16.2, 2.1), (17.1, 1.7))
      ln((16.6, 2.1), (18.7, 1.7))
      b(20.0, 1.2, [#text(weight: "bold")[case] \ nom \ acc], sz: 7.0pt)
      ln((18.2, 2.1), (20.0, 1.7))
      b(19.4, 4.9, [#text(weight: "bold")[list]], sz: 7.1pt)
      ln((17.2, 4.0), (19.2, 4.7))
      b(18.0, 3.7, [#text(weight: "bold")[elist]], sz: 7.0pt)
      b(19.8, 3.7, [#text(weight: "bold")[nelist] \ first : object \ rest : list], sz: 7.0pt)
      ln((19.4, 4.4), (18.2, 4.0))
      ln((19.4, 4.4), (19.8, 4.0))
    })
    ]
  ]
])

理论本身是一组陈述——常称为原则——它们施加额外的、更复杂的约束。例如，著名的中心词特征原则（Head Feature Principle，HFP）说的是：在 headed-phrase 中，母亲具有与中心词女儿相同的 head 属性值。形式上，该原则可以陈述如下：

#ex(10)[
  #text(weight: "bold")[中心词特征原则：]\
  $ "headed-phrase" arrow.r [
    #text(size: 8pt)[#A(("synsem|cat|head", bn(1)))]
    #h(0.3em)
    #text(size: 8pt)[#A(("hd-dtr|synsem|cat|head", bn(1)))]
  ]$
]

这类原则被普遍地理解：每个语言对象都必须满足它们。因此，它们通常是蕴涵式的，前件界定原则的适用范围。就 (10) 而言，要么对象属于 headed-phrase 类型，于是前件为真，因此后件也必须为真；要么对象不属于该类型，此时前件为假，整个蕴涵式平凡地成立。

图 2 中的 AVM 描述了一个对象配置，其中包含两个属于 headed-phrase 类型的对象，即满足 HFP 前件的对象：根对象属于 hd-subj-ph 类型，其 hd-dtr 值属于 hd-comp-ph 类型。二者都满足 HFP——见该图中 #bn(10) 的三次出现。这一配置中的所有其他对象都平凡地满足 HFP，因为它们不由 HFP 的前件所描述；这包括表征 she、loves 和 you 的 word 对象，作为 synsem 属性值的 synsem 对象，作为 phon、subj、comps 和 dtrs 各种出现之值的列表对象，等等。

还有约束把 val 与 dtrs 的值联系起来。配价属性的作用类似于范畴语法中的斜线（Ajdukiewicz 1935，Lambek 1958；另见 Kubota 2021 及其中的参考文献）——它们表达关于一个元素组合潜力的信息。例如，图 2 中 loves 的词结构规定该词期待一个补足语和一个主语。一旦它与补足语 you 组合，类型为 hd-comp-ph 的母亲短语就只需要一个主语就能成为完全饱和的短语（即句子）——它的 comps 列表为空（“⟨⟩”是图 7 中 elist 类型的同义词）。此外，一旦这个短语与主语 she 组合，两个配价列表都变为空。这一行为由如下原则调节：

#ex(11)[
  #text(weight: "bold")[配价原则（修改并简化）：]
  #grid(columns: (1.4em, 1fr), column-gutter: 0.35em, align: (left + top, left + top), row-gutter: 0.4em,
    [a.], [hd-subj-ph #box[$arrow.r$] #A(
      ("synsem|cat|val", A(("subj", [⟨⟩]), ("comps", [⟨⟩]))),
      ("dtrs", [⟨ #A(("synsem", bn(2))) , #bn(1) ⟩]),
      ("hd-dtr", grid(columns: (auto, auto), column-gutter: 0.35em, align: horizon, bn(1), A(
        ("synsem|cat|val", A(("subj", [⟨#bn(2)⟩]), ("comps", [⟨⟩]))))))
    )],
    [b.], [hd-comps-ph #box[$arrow.r$] #A(
      ("synsem|cat|val", A(("subj", bn(0)), ("comps", [⟨⟩]))),
      ("dtrs", [⟨ #bn(1), #A(("synsem", bn(2))) ⟩]),
      ("hd-dtr", grid(columns: (auto, auto), column-gutter: 0.35em, align: horizon, bn(1), A(
        ("synsem|cat|val", A(("subj", bn(0)), ("comps", [⟨#bn(2)⟩]))))))
    )]
  )
]

约束 (11a) 说的是：在类型为 hd-subj-ph 的短语中，中心词女儿（#bn(1)）只需要一个主语（其 comps 列表为空）；这个主语（#bn(2)）是该短语的第一个女儿（的 synsem 值），而第二个女儿（#bn(1)）是中心词女儿；短语本身完全饱和（subj 和 comps 都为空）。类似地，(11b) 说的是：在类型为 hd-comps-ph 的短语中，中心词女儿的单个 comps 元素实现为其第二个女儿，第一个女儿是中心词，短语不再期待补足语。另一方面，它仍期待中心词女儿所期待的任何主语（如果有的话）。HPSG 中实际假定的配价原则更为一般；特别是，它允许更长的 comps 列表以及在一个局部树中实现多个论元（例如见 Pollard & Sag 1994: 348）。

注意，配价属性的值是 synsem 结构的列表（见 (11) 中的 #bn(2)），而不是整个短语。这是对选择施加局部性约束的一种尝试：谓词只能通过提供编码在 synsem 值中的那类信息来指定其论元，因此它不能依据论元的 phon 值或指称其内部成分结构（编码在 dtrs 和 hd-dtr 的值中）来选择论元。#fn[还要注意，这些原则没有说明 phon 值的任何内容。我们将在第 3.3.1 节很快处理 phon 值。]

那么词库呢？HPSG 有成熟的层级词库理论，使得编码跨词汇项的各种概括成为可能（见 Davis & Koenig 2021 及其中的参考文献）；但就本比较而言，图 8 中的简单原则就足够了。这个原则说的是，任何 word 对象必须满足第一个析取项中的描述（定义词 she），或第二个析取项（you），或第三个析取项（loves），等等。同样容易看出，图 2 中 AVM 所描述的结构符合这个原则。

#figblock(8, [词原则], [
  #align(center)[
    #text(size: 6.6pt)[
      #let sheword = A(
        ("phon", [⟨she⟩]),
        ("synsem", A(
          ("cat", A(
            ("head", A(("noun", []), ("case", [nom]))),
            ("val", A(("valence", A(("subj", [⟨⟩]), ("comps", [⟨⟩])))))
          )),
          ("cont", A(
            ("ppro", []),
            ("index", A(("ref", []), ("pers", [3]), ("num", [sg]), ("gend", [f])))
          ))
        ))
      )
      #let youword = A(
        ("phon", [⟨you⟩]),
        ("synsem", A(
          ("cat", A(
            ("head", [noun]),
            ("val", A(("valence", A(("subj", [⟨⟩]), ("comps", [⟨⟩])))))
          )),
          ("cont", A(("ppro", []), ("index", A(("ref", []), ("pers", [2])))))
        ))
      )
      #let lovesword = A(
        ("phon", [⟨loves⟩]),
        ("synsem", A(
          ("cat", A(
            ("head", A(
              ("verb", []),
              ("vform", [fin]),
              ("aux", [–]),
              ("inv", [–])
            )),
            ("val", A(
              ("subj", [⟨ #A(
                ("cat", A(("head|case", [nom]), ("val", A(("subj", [⟨⟩]), ("comps", [⟨⟩]))))),
                ("cont|index", grid(columns: (auto, auto), column-gutter: 0.3em, align: horizon, bn(1), A(("pers", [3]), ("num", [sg]))))
              ) ⟩]),
              ("comps", [⟨ #A(
                ("cat", A(("head|case", [acc]), ("val", A(("subj", [⟨⟩]), ("comps", [⟨⟩]))))),
                ("cont|index", bn(2))
              ) ⟩])
            ))
          )),
          ("cont", A(("love-rel", []), ("act", bn(1)), ("und", bn(2))))
        ))
      )
      #grid(columns: (auto,), column-gutter: 0.4em, row-gutter: 0.3em, align: center,
        [word $arrow.r$],
        sheword,
        [∨],
        youword,
        [∨],
        lovesword,
        [∨ …]
      )
    ]
  ]
])

上述给出或提及的所有原则都约束 sign——词和短语——的形状，但原则也可以指称其他类型的对象。例如，图 7 中的类型层级只说 subj 和 comps 的值是列表，但 subj 的值不能有任何长度——其最大长度为 1（一个谓词不能有两个主语）。这可以用约束 (12) 来调节，或者——等价地（给定图 7 中的类型层级）但更简洁地——用 (13)。

#ex(12)[valence #box[$arrow.r$] [subj elist] ∨ [subj|rest elist]]
#ex(13)[valence #box[$arrow.r$] ¬[subj|rest nelist]]

此外，subj 和 comps 的值不能是任意列表——它们必须是 synsem 对象的列表。这可以通过约束 (14) 实现，其前件不只是类型指定，谓词 list-of-synsems 定义如 (15)。#fn[我扩充了 Richter (2004: 第 3.2 节) 定义的记法约定：出现在蕴涵式前件中的带框变量被理解为受全称量词约束，量词辖域覆盖整个公式。因此，(14) 的量词图式为：$forall #bn(1) forall #bn(2) (phi (#bn(1), #bn(2)) arrow.r psi (#bn(1), #bn(2)))$。]

#ex(14)[#grid(columns: (auto, auto), column-gutter: 0.4em, align: horizon,
  [$[$ #A(("subj", bn(1)), ("comps", bn(2))) $]$], [#box[$arrow.r$] list-of-synsems(#bn(1)) ∧ list-of-synsems(#bn(2))])]

#ex(15)[
  #set par(first-line-indent: 0pt)
  list-of-synsems(elist). \
  list-of-synsems([nelist first synsem rest #bn(0)]) $forall arrow.l.double$ list-of-synsems(#bn(0)).
]

这个简单的约束说明了当代 HPSG 的一个重要方面，即可以定义任何关系并在约束中使用它们（Richter 1999, 2004）。定义此类关系的记法受 Prolog 编程语言启发。(15) 中的定义由两个子句组成，共同规定什么样的对象具有 list-of-synsems 性质：第一个子句说空列表是 synsem 的列表；第二个（递归）子句说，一个非空列表若其第一个元素是 synsem 对象，则当该列表的其余部分是 synsem 的列表时，它也是 synsem 的列表。除此之外没有别的对象是 synsem 的列表。

#subsec[比较]

#subsubsec[语序]

两个框架之间一个明确的差异源自以下事实：LFG 语法基于 CFG 骨架，而 HPSG 语法则不是。传统上（但见下文），句子串是 c-结构的产出，即从树的叶子读出。对于自由语序语言，这导致树中功能上相关的成分——例如名词及其形容词修饰语——并不总是在配置上直接相关。

考虑出自 Simpson (1991: 257) 的瓦尔皮里语句子 (16)。

#ex(16)[
  #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.5em, row-gutter: 0.12em, align: center,
    [Kurdu-jarra-rlu], [ka-pala], [maliki], [wajili-pi-nyi], [wita-jarra-rlu.],
    [child-du-erg], [prs-3.du], [dog.abs], [chase-npst], [small-du-erg]
  )\
  #excont[‘两个小孩正在追那条狗。’]
  #excont[‘两个小孩正在追那条狗，而且他们很小。’]
]

在这个例子中，wita-jarra-rlu ‘小’ 是 kurdu-jarra-rlu ‘小孩’ 的修饰语，但在 LFG 分析中它们不构成一个成分，因为其他成分线性地插在这两个词之间。例如，Austin & Bresnan (1996: 225) 提出了一种分析，其结果是图 9 中的 c-结构（参看 Dalrymple et al. 2019: 112）。

#figblock(9, [例句 (16) 的 LFG c-结构], [
  #align(center)[
    #ctree(spread: 1.3, (
      [IP],
      ([NP], ([N], [kurdu-jarra-rlu \ #text(size: 7.2pt)[child-du-erg]])),
      ([I′],
        ([I], [ka-pala \ #text(size: 7.2pt)[prs-3.du]]),
        ([S],
          ([NP], ([N], [maliki \ #text(size: 7.2pt)[dog.abs]])),
          ([V], [wajili-pi-nyi \ #text(size: 7.2pt)[chase-npst]]),
          ([NP], ([N], [wita-jarra-rlu \ #text(size: 7.2pt)[small-du-erg]]))
        )
      )
    ))
  ]
])

相比之下，可以为瓦尔皮里语语序提出这样一种 HPSG 分析：在 (16) 中，wita-jarra-rlu ‘小’ 和 kurdu-jarra-rlu ‘小孩’ 确实构成一个成分（就 dtrs 属性表示直接成分这一意义而言）。这样分析结果的简写且非常示意的表征见图 10（据 Donohue & Sag 1999: 13）。注意，这棵树根的 phon 值中各词的顺序与叶子的 phon 值的顺序不同。

#figblock(10, [例句 (16) 的 HPSG 成分结构，其中逃逸默认语序约束的词形以粗体标出], [
  #align(center)[
    #canvas(length: 1cm, {
      let ph(x, y, body, sz: 6.9pt) = draw.content((x, y), text(size: sz, body))
      let ln(a, b) = draw.line(a, b, stroke: 0.55pt + luma(40))
      ph(5.4, 4.8, [$[$phon ⟨kurdu-jarra-rlu, ka-pala, maliki, wajili-pi-nyi, wita-jarra-rlu⟩$]$])
      ph(2.3, 3.8, [$[$phon ⟨kurdu-jarra-rlu, wita-jarra-rlu⟩$]$])
      ph(8.6, 3.8, [$[$phon ⟨ka-pala⟩$]$])
      ph(1.15, 2.8, [$[$phon ⟨kurdu-jarra-rlu⟩$]$])
      ph(1.15, 2.15, [child-du-erg])
      ph(3.45, 2.8, [#text(weight: "bold")[$[$phon ⟨wita-jarra-rlu⟩$]$]])
      ph(3.45, 2.15, [small-du-erg])
      ph(6.9, 2.8, [$[$phon ⟨maliki, wajili-pi-nyi⟩$]$])
      ph(5.85, 1.85, [$[$phon ⟨maliki⟩$]$])
      ph(5.85, 1.2, [dog.abs])
      ph(7.95, 1.85, [$[$phon ⟨wajili-pi-nyi⟩$]$])
      ph(7.95, 1.2, [chase-npst])
      ln((5.4, 4.65), (2.5, 3.95))
      ln((5.4, 4.65), (8.4, 3.95))
      ln((2.3, 3.6), (1.3, 2.98))
      ln((2.3, 3.6), (3.3, 2.98))
      ln((6.9, 2.65), (5.95, 2.0))
      ln((6.9, 2.65), (7.85, 2.0))
    })
  ]
])

这种分析之所以可能，是因为 phon 的值与任何其他结构一样受到同样的约束。通常的树行为——母亲的 phon 值是各女儿的 phon 值按其在 dtrs 列表上出现的顺序拼接而成——可以用 (17) 中的约束来模拟，其中 append-phons(#bn(2), #bn(1)) 在 #bn(1) 是 #bn(2) 各元素的 phon 值的拼接时成立。#fn[形式上，关系 append-phons 定义如 (i)，它所依赖的关系 append 定义如 (ii)：
  #ex([i])[append-phons(elist, elist). \ append-phons([first [phon #bn(1)] rest #bn(2)], #bn(3)) $forall arrow.l.double$ append-phons(#bn(2), #bn(4)) ∧ append(#bn(1), #bn(4), #bn(3)).]
  #ex([ii])[append(elist, #bn(1) list, #bn(1)). \ append([first #bn(1) rest #bn(2)], #bn(3) list, [first #bn(1) rest #bn(4)]) $forall arrow.l.double$ append(#bn(2), #bn(3), #bn(4)).]]

#ex(17)[#grid(columns: (auto, auto), column-gutter: 0.6em, align: horizon, A(("phrase", []), ("phon", bn(1)), ("dtrs", bn(2))), [#box[$arrow.r$] append-phons(#bn(2), #bn(1))])]

如果 (17) 中的约束被纳入瓦尔皮里语语法，图 10 中的表征就会是不合式的。

然而，其他定义也是可能的，它们放宽了这一通常的处理方式。事实上，HPSG 中这类线性化方案有着悠久的传统，可追溯到 Reape (1992, 1996)、Kathol & Pollard (1995) 和 Kathol (1995, 2000)（另见 Müller 2021b 及其中的参考文献）；这种放宽的语序处理方式在 HPSG 对省略和并列的分析中通常被假定（见 Nykiel & Kim 2021、Abeillé & Chaves 2021 及其中的参考文献）。在这类分析中，(18) 中的两个句子（出自 Chaves 2008: 286）具有完全相同的成分结构，但 phon 值不同。

#ex(18)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.3em, align: (left, left), row-gutter: 0.25em,
    [a.], [Tim gave a rose to Mary and a tulip to Sue.],
    [b.], [Tim gave a rose to Mary and Tim gave a tulip to Sue.]
  )
]

在 LFG 中，这种放宽的语序处理原则上也是可能的，前提是句子串有一个独立于 c-结构的表征。这种独立的串结构——有时称为 s-串（Dalrymple et al. 2019: 第 3.5 节）——在 Kaplan (1987) 中被程序性地提出，并在 Wescoat (2002)、Asudeh (2009) 以及尤其是 Dalrymple & Mycock (2011) 等著作中得到充实；但人们通常假定，这个附加串结构中词的顺序与 c-结构中叶子的顺序相同。这一通常假定的一个例外是 Bögel et al. (2010) 和 Lowe (2016) 对附着词化的分析，其中附着词在 s-串中的位置可能不同于它们在树中的位置。#fn[这种韵律倒置机制也在 Simpson (1991: 69)、Kroeger (1993: 140) 和 Austin & Bresnan (1996: 226) 中被提及——但没有给出 LFG 形式化。] 然而，据我所知，还没有 LFG 分析对放宽 s-串与 c-结构之间映射的可能性作出更实质的利用，类似于 HPSG 省略分析中常见的那种。

#subsubsec[属性的可选性]

正如上面已经提及的，并且第 4 节将完全澄清的，语法可以被理解为描述某些语言对象的理论。图 1 和图 2 这样的图就是这类对象的表征。这两幅图都表示由本节所勾勒的各种语法的所有语法规则和原则推出的一切信息，但在某种意义上，图 1 中的 LFG 表征是完备的，而图 2 中的 HPSG 表征只是部分的：它表示语法本身中所有约束的效果，但不包含由类型层级推出的一切信息。

让我们更仔细地看看对应于词 you 的结构中的 index 值。在图 1 和图 2 两种表征中，这个值都表示为一个只有一个属性 pers 的 AVM，其值表示第二人称。就 LFG 而言，这是对底层特征结构的完整描述；这个附属 AVM 所描述的语言对象恰好只有一个属性：pers。然而，就 HPSG 而言，相应的 AVM 被标记为表示类型为 ref(erential index) 的结构，而且——根据图 7 中的类型层级（以及标准的 HPSG 类型系统；见 Pollard & Sag 1994: 399）——每个 ref 对象都恰好有三个属性：pers(on)、num(ber) 和 gend(er)。因此，表示 you 的 index 值的附属 AVM 只是对一个完整语言对象的部分描述；任何这样的对象还必须具有特定的 num（sg 或 pl）和 gend（m、f 或 n）值。也就是说，这个附属 AVM 描述了六种不同的语言对象，它们在数和性上各不相同。

两种形式系统之间的这一技术差异反映了两者之间一个潜在重要的语言学差异：被描述的语言对象在多大程度上可以是部分的或不确定的？#fn[关于这个问题及相关问题，另见 Kaplan (2019)。] 这类部分对象是 Pollard & Sag (1987) 早期 HPSG 的主要特征，在那里被描述的对象不被理解为严格的语言对象，而是信息对象——有能力的说话者关于语言所拥有的信息碎片（包括析取信息和否定信息）。#fn[关于早期 HPSG 与后期 HPSG 之差异的讨论，见 Richter (2004: 第 2 章)。] 但看上去 LFG 与后来的 HPSG 站在一边，描述的是语言对象而不是信息对象。因此，you 的 index 值这两种表征之间的差异似乎是一个语言学上有内容——而且潜在可验证——的差异：在 LFG 看来，代词 you 指定了人称，但在数和性上未指定或中和；而在 HPSG 看来，它在数和性的不同值之间是有歧义的。

有趣的是，在 LFG 中模拟 HPSG 路径很容易，但在 HPSG 中模拟 LFG 路径却远非显而易见。在 LFG 中，you 的词汇条目可以从 (9) 扩展为 (19)，最后两个陈述要求 num 和 gend 必须出现且其值在适当的集合内：

#ex(19)[
  #grid(columns: (auto, auto), column-gutter: 0.6em, align: (left + top, left + top),
    [you], text(weight: "bold")[Pron])
  #grid(columns: (auto,), row-gutter: 0.2em,
    [(↑ pred) = ‘pro’],
    [(↑ prontype) = personal],
    [(↑ index pers) = 2],
    [(↑ index num) ∈ {sg, pl}],
    [(↑ index gend) ∈ {m, f, n}]
  )
]

这会导致代词 you 有六种不同的 f-结构表征，其 num 和 gend 值各不相同。

在 HPSG 中，一个更复杂的类型子层级可以允许 ref 的不同子类型，其中一个子类型只指定属性 pers；我们把这个子类型称为 ref-pers。那么，代词 you 的 index 值可以是类型 ref-pers，其 pers 等于 2。另一个子类型，我们称之为 ref-pers-num，将指定 pers 和 num，它适用于代词 I（pers 1，num sg）和 we（pers 1，num pl）的 index 值。然而，鉴于以下例子，这个解决方案是有问题的：

#ex(20)[Creatures, I give you yourselves… \ #text(size: 8.6pt)[（C.S. Lewis, *The Magician’s Nephew*）]]
#ex(21)[Creature, I give you yourself…]

回指代词 yourselves 和 yourself 指定了人称（第二人称）和数（分别为复数和单数），但没有指定性，因此它们应当具有类型为 ref-pers-num 的 index 值。但是，根据标准的 HPSG 约束理论（参看下文第 4.3.2 节），这些 index 值应当等于其约束者的 index 值——以上两个例子中都是代词 you——因此它们应当是类型 ref-pers。唯一可能的方式是这两个类型 ref-pers 和 ref-pers-num 有一个共同子类型。但是，这个共同子类型将不得不从 ref-pers-num 继承属性 num，因此 ref-pers 会有一个带属性 num 的子类型。鉴于 HPSG 模型中的所有对象——包括所有属性的值——都必须带有最大具体类型（这一点将在下文第 4.1 节中阐明），代词 you 会有歧义：在一种解释下，其 index 的值（属于这个共同子类型）具有 num sg；在另一种解释下，则具有 num pl。这将与设置多个 ref 子类型的初衷相矛盾，即让代词 you 在数和性上是不确定的，而不是有歧义的。在我看来，如果不使标准的 HPSG 约束理论复杂化，就不清楚如何在 HPSG 中模拟 LFG 的行为——也就是使代词 you 默认在数上不确定（即，除了像 (20)–(21) 这样的约束语境之外）。

总之，虽然一种路径也许可以在另一种理论中模拟，但 HPSG 分析自然地导致多种模型，它们以语言学家常常不关心的方式彼此不同；而 LFG 语法自然地只指定较少的语言对象，仅在语言上相关的方面有所不同。我们将在第 4.3 节回到这个问题。

#subsubsec[表达力]

LFG 和 HPSG 与乔姆斯基—舒岑贝格尔语法形式系统层级（Chomsky 1956）之间是什么关系？也就是说，可能的 LFG 和 HPSG 语法描述的是哪些语言类？如果不把“可能的 LFG/HPSG 语法”这一概念弄得更精确，这个问题无法回答。鉴于两种理论都在发展，并且在任何特定时刻关于理论各个方面都存在相互竞争的提议，这一概念并未完全明确，或许永远不会完全明确。

尽管如此，仍然可以追问底层形式系统的复杂度；显然，在没有额外约束的情况下，二者都等价于图灵机，即它们可以描述任何在算法上可描述的语言。这里没有篇幅正式证明这一论断，但它基于一个众所周知的事实：属性—值语法可以编码图灵机（Johnson 1988: 第 3.4.2 节；另见 Kaplan & Bresnan 1982: 脚注 32）。特别是，Francez & Wintner (2012: 第 6.2 节) 提出的用于模拟任何图灵机效果的合一语法图式（即定义与图灵机所识别语言相同的语言）可以很容易地在 LFG 和 HPSG 背后的形式系统中编码。#fn[在 LFG 的情况下，Francez & Wintner (2012: 230–232) 的图式 #box[$rho_1$]–#box[$rho_8$] 可以直接翻译成 LFG 短语结构规则：把 cat 值取作节点标签，并通过直接的功能等式编码 #box[$rho_1$]–#box[$rho_8$] 中 AVM 里出现的所有其他信息。在 HPSG 的情况下，这些图式可以编码为直接支配图式（Pollard & Sag 1994: 第 1.5 节），再用一个附加的 phon 属性收集终结符号（对偶于 Francez & Wintner 2012 中用 left 属性值收集的方式）。图式 #box[$rho_1$]–#box[$rho_8$] 本质上是——经适当标注（这是额外复杂度的来源）——用于读取终结符号的带二叉分支规则的右线性语法，加上用于模拟图灵机的带一元分支规则的语法（包括一个空产生式）。容易修改这种编码以去掉空产生式（编码图灵机转移的一元规则可以用在树的顶部而不是右手底部），但使用实际上的一元规则并且可能沿一元链条重复非终结符号，这一点是不可协商的。]

鉴于底层形式系统具有这样的形式能力，识别问题（给定一个语法和一个句子，该句子是否被该语法预测？）是不可判定的——不存在一种通用算法，能对任意语法和句子总在有限时间内回答这个问题。就 LFG 而言，这个潜在问题很早就被认识到，并提出了一种解决方案（Kaplan & Bresnan 1982: 266–267），即后来所谓的离线可解析性（Pereira & Warren 1983: 142）：对成分结构的全局条件，即第一，它们不包含同一范畴出现两次的一元链条（只有一元分支的子树）；第二，它们不使用空产生式（即树中没有空叶子）。Francez & Wintner (2012: 第 6.2 节) 中对图灵机的编码违反了这两个条件（参看脚注 25）。Wedekind & Kaplan (2020) 提出了一种使 LFG 语法可处理的不同方式——并给出了对其他尝试的引用。#fn[简化地说，Wedekind & Kaplan (2020) 要求语法对可能映射到同一 f-结构的 c-结构节点数目有上界。]

就 HPSG 而言，占主导地位的底层形式系统（RSRL，Richter 1999, 2004；见第 4.1 节）已知是不可判定的（Kepser 2004）。Søgaard & Lange (2009) 提出了一种基于模态逻辑扩展（即多元动态逻辑）的不同形式化，并表明它具有更理想的复杂度性质，但据我所知，它在 HPSG 共同体内部很大程度上一直未受注意。

不过，让我重申，上面提到的任何不太理想的复杂度结论都针对语言学理论背后的形式系统，而不是理论本身。正如两个框架中都反复指出的（例如见 Kaplan & Bresnan 1982: 271–272，Johnson 1988: 94–95，以及 Richter 2004: 242–243），语言约束很可能充分限制可能语法的空间，使识别问题变得可判定且高效；反过来，人类语言也可能实际上是不可判定的。这意味着，语言学理论背后形式系统的高复杂度结论不一定应当被用来否定该理论。

#subsubsec[生成—枚举还是模型论？]

Pullum & Scholz (2001) 把句法框架分为“生成—枚举”（generative-enumerative，GE）和“模型论”（model-theoretic，MT）。GE 框架带有派生色彩：其核心是把某些串或结构重写为其他串或结构的指令。典型的例子是乔姆斯基层级意义上的形式语法，例如 (4′)–(9′) 中的 CFG，其中特定规则就是这样的指令。在自顶向下模式中，从一个串 “S” 开始，使用规则重写任何非终结符号——例如用规则 (4′) 把 “S” 替换为 “NP VP”——直到得到的串只包含终结符号，例如 “she loves you”。在自底向上模式中，从一个终结符号串开始，例如 “she loves you”，反向使用规则，直到得到串 “S”，例如：“she loves you” → “she loves Pron” → “she loves NP” → “she V NP” → “she VP” → … → “S”。一个语法定义的语言就是该过程成功终止的那些终结符号串的集合。GE 系统的例子有各种转换语法、范畴语法、树邻接语法等。GE 框架在逻辑的句法——证明论——方面有类似物。

相比之下，MT 框架在逻辑的语义——模型论——方面有类似物。语法是一组逻辑公式，可以理解为定义模型（即所有公式在其中都为真的那些模型）。早期的一个历史例子是弧对语法（Arc-Pair Grammar），但目前 HPSG 似乎是最明确的 MT 框架例子（Pullum 2019: 60）。我们将在第 4.1 节很快更仔细地考察 HPSG 语法的模型。

有些 GE 框架具有某种混合性质：它们有 GE 骨架，但也对生成的结构施加某些约束。#fn[感谢 Geoff Pullum 的讨论，以及澄明这种“混合”框架仍应明确归类为 GE。] 两个例子是 1980 年代的转换语法（GB；Chomsky 1981, 1986），以及在一定程度上还有广义短语结构语法（GPSG；Gazdar et al. 1985）。看来，至少就最初的设想而言，LFG 属于同一类别：有一个生成性的 CFG 骨架负责构造 c-结构（Kaplan & Bresnan 1982: 175），但也负责生成功能陈述，这些陈述充当对与特定 c-结构节点相关联的 f-结构的约束（Kaplan & Bresnan 1982: 181）。下面这段引文使最初 LFG 的这种双重性质格外清楚：

#block(width: 92%, inset: (left: 0.9em), stroke: (left: 1.5pt + luma(120)), above: 0.4em, below: 0.5em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
  #set text(size: 9.2pt, fill: luma(45))
  一个串的成分结构由上下文无关的 c-结构语法生成。该语法经过扩充，使其还产生一个有限陈述集合，规定该串的 f-结构的多项性质。（Kaplan & Bresnan 1982: 180–181）
]

如果这些陈述——即功能等式——不能满足，那么给定输入的整体描述就失败了，即使 c-结构规则为该输入生成了适当的成分树。因此，功能成分充当 c-结构成分输出的过滤器（正如 Kaplan & Bresnan 1982: 203–204 中明确陈述的）。

此外，一些一般的 LFG 原则也被表述为对可能 f-结构的约束（Kaplan & Bresnan 1982: 178–179，Dalrymple et al. 2019: 第 2.4.6 节）：完整性与连贯性共同说明——稍微简化地说——pred 值中提到的语法功能必须恰好是作为属性出现的语法功能。图 1 中的主 f-结构满足这一约束：pred 提到了 subj 和 obj，而它们恰好是在这个 f-结构中刻画语法功能的属性。类似地，作为 subj 和 obj 值的 f-结构也满足这一约束：它们的 pred 值不提及任何语法功能，而这些 f-结构中也没有任何语法功能作为属性出现。

生成—枚举框架常常可以被赋予模型论重述。通常认为 McCawley (1968) 首先指出短语结构规则可以理解为对树的条件；#fn[但参看 Pullum (2007: 第 1.7 节)。] 而 Rogers (1997, 1998) 提出了各种 GE 形式系统的完全展开的 MT 等价物。虽然还没有关于 LFG 的全面 MT 形式化，但 Kaplan (1989: 第 2 节) 对 LFG 总体架构的描述是以对特定结构、也包括对 c-结构以及它们之间对应关系的条件来表述的，#fn[几年后发表的 Kaplan (1989) 稍作修改的版本明确把“基于模型的方法”称为“当然，是 LFG 的标志”（Kaplan 1995: 11）。对类 LFG 形式系统的早期模型论形式化（但没有定义陈述与约束性陈述之间的区分）是 Johnson (1988)。另见 Blackburn & Gardent (1995) 的另一个尝试（也仅限于定义陈述；参看 Börjars & Payne 2013）。] 并且这种观点在当代 LFG 中很普遍。#fn[例如：“在 LFG 中，短语结构规则不是重写规则，而是‘节点容许条件’（McCawley, 1968）；它们是约束而不是程序。”（Snijders 2015: 61）。] 因此，Pullum & Scholz (2001: 20) 把“近期的 LFG”归类为“也许”是 MT。我将在第 4 节对 LFG 和 HPSG 的模型论方面作更多讨论。

#subsec[小结]

在这一节中，我们考察了 LFG 与 HPSG 语法之间两个相当具体的差异以及两个更为一般的方面。一个具体差异涉及语序：在 HPSG 中（但不在 LFG 中），串常常——尤其是在省略分析中——被假定为与成分结构相分离。另一个涉及确定性：HPSG 分析常常导致多个结构，即有歧义，而 LFG 分析更自然地导致更紧凑的不确定结构。有趣的是，尽管两种理论都有强大的表达力，但在一种理论中优雅地模拟另一种理论通常假定的分析，并不总是显而易见。

两个更一般的问题是表达力以及它与 Pullum & Scholz (2001) 所提出的生成—枚举 vs. 模型论二分法的关系。两种理论的底层形式系统除非额外加约束，都具有图灵机的表达力；这类额外约束在 LFG 中一开始就被提出了，并且是持续工作的主题，而在 HPSG 中对复杂度问题的关注则少得多。最后，HPSG 是一种原型的模型论理论，而 LFG 在这一二分法中的位置则不那么清楚，因为从未有人为 LFG 提出过明确的模型论。这就是我接下来要转向的问题。

#sec[模型]

像第 3 节讨论的那些语法是对语言对象集合的描述，第 2 节图 1 和图 2 那样的图是对这类对象特定配置的表征，但这些对象本身究竟是什么？也就是说，LFG 和 HPSG 语法的模型是什么？

两种理论在提供这些问题的答案的程度上差异很大：HPSG 提出了完全明确的模型论，而在 LFG 中只能找到草图与直观想法。因此，在本节中我先把 HPSG 放在前面。不过，先就模型一般说几句话。

考虑以下一阶逻辑公式：

#ex(22)[$forall x. "black"(x) ↔ not "white"(x)$]
#ex(23)[$forall x forall y. "bw"(x, y) arrow.r "black"(x) and "white"(y)$]
#ex(24)[$forall x. "black"(x) arrow.r exists y. "white"(y) and "bw"(x, y)$]
#ex(25)[$forall x. "white"(x) arrow.r exists y. "black"(y) and "bw"(y, x)$]

它们合起来说的是：一切事物要么是黑的，要么是白的（见 (22)）；存在一种关系 bw，它成立于黑事物与白事物之间（见 (23)），使得每个黑事物都与某个（至少一个）白事物处于这种关系中（见 (24)），并且每个白事物都与某个（至少一个）黑事物相关（见 (25)）。非正式地说，前一句就是公式 (22)–(25) 的可能模型的描述。一个模型是一个二元集合，其中一个元素是黑的，另一个是白的，且二者相关。另一个模型有两个黑元素和两个白元素，它们两两相关，即关系 bw 指称两对元素。再一个模型——同样有两个黑元素和两个白元素——见图 11。空集也是一个模型，此外还有无穷多个其他模型，既有有限的（除基数为 1 之外的任意基数）也有无限的（任意超限基数）。

#figblock(11, [(22)–(25) 的众多模型之一], [
  #align(center)[
    #canvas(length: 1cm, {
      let dot(x, y, lab) = {
        draw.circle((x, y), radius: 0.12, fill: luma(60), stroke: none)
        draw.content((x, y - 0.42), text(size: 7.6pt, lab))
      }
      let arr(a, b, lx, ly) = {
        draw.line(a, b, stroke: 0.55pt + luma(35), mark: (end: ">", scale: 0.5))
        draw.content((lx, ly), text(size: 7.2pt)[bw])
      }
      dot(-2.0, 1.0, [black])
      dot(-2.0, -1.0, [black])
      dot(2.0, 1.0, [white])
      dot(2.0, -1.0, [white])
      arr((-1.8, 1.05), (1.8, 1.05), 0.0, 1.28)
      arr((-1.8, -1.05), (1.8, -1.05), 0.0, -0.82)
      arr((-1.75, 0.9), (1.75, -0.9), 0.0, -0.05)
    })
  ]
])

理论 (22)–(25) 的意义可以与理论的所有模型的集合相等同。然而，我们可能想排除某些模型，认为它们没有意思，或者没有真正捕捉到公式 (22)–(25) 想要捕捉的东西。例如，也许我们想让模型非空，并且——尽管可以任意大——是有限的。第一个条件可以通过给理论增加公式 $exists x. x = x$ 来陈述。#fn[给定公式 (22)–(25)，同样的效果也可以通过例如 $exists x. "black"(x)$ 或 $exists x. "white"(x)$ 实现。] 然而，第二个条件，即任意有穷性，不能在一阶逻辑内部陈述，因此必须在元理论层面陈述，作为对允许模型的附加约束。#fn[或者，也可以采用一种表达力更强的逻辑。] 正如我们将在下文看到的，两种理论都利用了对模型的这种元理论条件。

#subsec[HPSG]

在所有语言学理论中，HPSG 也许是唯一如此集中关注语法实际上描述什么——HPSG 理论的模型是什么——这一问题的。这里没有篇幅总结 HPSG 文献中的不同提议；其中一些在 Richter (2004: 第 2.2 节) 中得到批判性讨论。这里，我将非正式地——并用便于与标准逻辑模型以及潜在 LFG 模型相比较的术语——描述我所认为的标准 HPSG 路径，即 RSRL 的模型论（Richter 1999, 2004）。#fn[RSRL——关系性种可重入语言（Relational Speciate Re-entrant Language）——在 King 1989, 1999 的 SRL——种可重入语言（Speciate Re-entrant Language）——的基础上增加了关系与量词（另见 Pollard 1999）。综述见 Richter 2021。]

与数理逻辑一样，RSRL 模型是对象的集合，这些对象可以具有各种定义在其上的性质与关系。这些性质对应于类型层级的最大类型——称为“种”（species）：每个对象被指派恰好一个种。#fn[也就是说，用 HPSG 的行话说，对象是种类解析的（sort-resolved；Pollard & Sag 1994: 18）。] 例如，假定图 7 的层级，一个对象仅仅具有 list 性质是不够的；它必须是 elist 或 nelist。类似地，任何 sign 对象实际上必须是 word，或 hd-subj-ph，或 hd-comps-ph，或 non-headed-phrase。换言之，HPSG 类型层级的种划分 HPSG 模型中对象的集合，就像性质 black 与 white 划分一阶理论 (22)–(25) 模型中对象的集合一样。

属性对应于关系。例如，仍然假定图 7 的类型层级，属性 rest 被建模为 nelist 对象与 list（即 elist 和 nelist）对象之间的关系。类似地，synsem 把 sign 对象（即种类为 word、hd-subj-ph、hd-comps-ph 和 non-headed-phrase 之一的对象）与类型为 synsem 的对象（按照这个类型层级，它是一个种）联系起来。这类似于在 (22)–(25) 中定义的关系 bw 的可能解释：该关系的定义域是黑对象的集合，陪域是白对象的集合。然而，HPSG 属性的意义不仅仅是任意关系；它们是在适当种类的对象集合（就 rest 而言是 nelist）上的全函数，其值在适当种类的对象集合（就 rest 而言是 elist 和 nelist）中。

对对象及其间关系的附加约束由理论本身提供，即由 (10) 中的 HFP 之类原则——下面重复为 (26)——以及 (11)–(14) 中的原则提供。

#ex(26)[
  #text(weight: "bold")[中心词特征原则：]\
  $ "headed-phrase" arrow.r [
    #text(size: 8pt)[#A(("synsem|cat|head", bn(1)))]
    #h(0.3em)
    #text(size: 8pt)[#A(("hd-dtr|synsem|cat|head", bn(1)))]
  ]$
]

例如，HFP 说的是：每当存在一个类型为 headed-phrase 的对象——即种类为 hd-subj-ph 或 hd-comps-ph 的对象——就必须存在其他对象，通过对应于 hd-dtr、synsem、cat 和 head 的函数与它相关联，如图 12 所示。在这个情形中，(26) 中变量 #bn(1) 的值是对象编号 7。

#figblock(12, [满足中心词特征原则的对象配置], [
  #align(center)[
    #canvas(length: 1cm, {
      let nd(x, y, lab: none) = {
        draw.circle((x, y), radius: 0.09, fill: luma(45), stroke: none)
        if lab != none {
          draw.content((x, y - 0.34), text(size: 6.8pt, lab))
        }
      }
      let ed(a, b, lab, lx, ly) = {
        draw.line(a, b, stroke: 0.5pt + luma(45), mark: (end: ">", scale: 0.4))
        draw.content((lx, ly), text(size: 6.6pt, fill: luma(35), lab))
      }
      // 节点编号紧贴圆点
      let num(x, y, n) = draw.content((x + 0.18, y + 0.16), text(size: 6.6pt, str(n)))
      nd(3.0, 2.0); num(3.0, 2.0, 1)
      draw.content((3.0, 2.55), text(size: 6.8pt)[hd-subj-ph #bn(1)])
      nd(1.1, 4.0); num(1.1, 4.0, 2)
      nd(1.1, 5.6); num(1.1, 5.6, 3)
      nd(5.0, 5.6); num(5.0, 5.6, 4)
      nd(7.0, 4.0); num(7.0, 4.0, 5)
      nd(7.0, 5.6); num(7.0, 5.6, 6)
      nd(8.9, 2.0); num(8.9, 2.0, 7)
      ed((3.0, 2.2), (1.3, 3.85), "synsem", 1.3, 3.15)
      ed((1.1, 4.2), (1.1, 5.4), "cat", 1.5, 4.75)
      ed((1.3, 5.75), (4.8, 5.65), "head", 3.0, 6.0)
      ed((3.2, 2.0), (8.7, 2.0), "hd-dtr", 5.8, 2.2)
      ed((7.0, 2.2), (7.0, 3.8), "synsem", 7.45, 3.0)
      ed((7.0, 4.2), (7.0, 5.4), "cat", 7.35, 4.75)
      ed((6.8, 5.65), (5.2, 5.65), "head", 5.9, 5.9)
    })
  ]
])

给定其他原则和类型层级，我们对这个对象配置的了解远比图 12 中明确说出的多。例如，类型层级意味着对象 #bn(4) 的种必须是 sign 的一个最大子类型，对象 #bn(2) 和 #bn(5) 的种必须是 synsem，等等。涉及类型为 hd-subj-ph 的对象的配置的附加约束，通过配价原则之一（即 (11a)）等施加。

现在，HPSG 模型就是对象的集合，使得每个对象满足由类型层级和理论本身推出的一切约束。例如，图 12 中的所有七个对象都必须满足 HFP，而不仅仅是对象 #bn(1)。而且它们都确实满足，尽管——除了对象 #bn(1) 之外——是平凡地满足：由于对象 #bn(2)–#bn(7) 不属于 headed-phrase 类型，HFP 的前件对它们为假，整个陈述为真。但是，这个图中的配置并不是一个完整模型。例如，根据图 7 的类型层级，对象 #bn(7)——它是 head 的一个值——必须属于类型 head，即种为 verb 或 noun。如果它是 verb，模型中应当存在通过属性 vform、aux 和 inv 与对象 #bn(7) 相关的 vform 对象和 bool 对象。如果它是 noun，应当存在通过 case 与对象 #bn(7) 相关的对象。类似地，根据类型层级，对象 #bn(1) 应当通过 phon 和 dtrs 与另外两个对象相关；而根据配价原则 (11a)，dtrs 的值应当是一个含两个元素的列表，等等。

自 1980 年代末以来，所有 HPSG 模型的处理方式在模型的总体观点上是一致的，但它们都对什么算作有趣的模型施加了额外的——技术上的，有时是哲学上的——约束。例如，空集是一个模型（这个集合中的所有元素都满足所有约束），但它是一个平凡模型。只包含一个种类为 elist 的对象的集合也是一个模型，但它没有意思。共同的观点是，HPSG 模型应当是整个语言的模型，它们应当是穷尽的（exhaustive）；特别是，单个穷尽模型包含对应于语法所许可的所有表述的配置。技术性稍强但仍非常非正式地说，穷尽模型模拟所有其他模型：如果在某个模型中存在一个结构，那么这个结构（或者更确切地说，一个同构结构）也必须出现在一个穷尽模型中（King 1999）。因此，在单个穷尽模型中，存在对应于图 2 中 AVM 的对象配置，#fn[回想一下，该图中的 AVM 仍然是一个欠指定的描述，因为它没有固定标记为 #bn(5) 的 ref 对象内 num 和 gend 的值。它在其他方面也是欠指定的，这将在第 4.3.2 节讨论。] 存在对应于表述 (2)（You never give me your money）的其他配置，对于语法所许可的任何其他结构也是如此。这是一种有点不寻常的建模方式；一阶理论 (22)–(25) 情形中类似的穷尽性要求将意味着只允许无限模型，即那些包含黑白对象所有可能对应关系的模型。#fn[事实上，这样的模型会如此之大，以至于它们不再是集合，而是真类。] 我们将在第 4.3 节回到这个问题。

上述考虑仍然留下一个问题：这些模型中的对象究竟是什么？对 King (1999) 来说，它们是现实的碎片，是实际的语言例符（例如任何人对 She loves you 的每一次说出），但也是非实际的——潜在的——语言例符，即不幸从未被实际说出的合语法表述。后一个概念在本体论上可疑，并且还会导致单个模型内同构结构的增生，因此在 HPSG 共同体内部并不经常被接受。#fn[此外，除了非实际例符这个奇特概念之外，什么算作单个表述例符也不清楚。例如，当约翰·列侬和保罗·麦卡特尼一起唱 She loves you 时，这是一个例符，还是两个例符（或者也许没有，因为他们在唱而不是在说）？答案是否取决于他们齐唱还是和声？当这首歌在广播中播出时，有多少语言例符（如果有的话）？这是否取决于不同地点的听众人数？] 相反，人们常常假定 HPSG 模型中的对象是集合论对象——或抽象特征结构——它们只与实际或可能的表述处于约定性的对应关系中（Pollard & Sag 1994，Pollard 1999）。这些抽象对象被设计成——再次简化地说——任何两个同构结构实际上必须是同一个结构。或者，这些对象究竟是什么的问题被保持未指定，但施加了一个附加要求：穷尽模型在某种意义上是最小的，即它们对任何相关配置只包含一份拷贝（Richter 2007）。

#subsec[LFG]

虽然 Kaplan (1995: 11) 把 LFG 刻画为“基于模型的”，但据我所知，从未有人为 LFG 提出过明确而成熟的模型论。尽管如此，让我们尝试构造一个对应于图 1 征表的可能模型，一个与 Kaplan & Bresnan (1982) 和 Kaplan (1995) 中的非正式描述相一致的模型。

首先，模型必须包含一个表示 c-结构节点的对象集合，以及一个节点标签集合（Kaplan 1995: 10）。我假定语法范畴（例如 S 或 Pron）和正字法形式（例如 she）都是标签。在这些对象上定义了三个关系：m（mother，母亲）是从节点到节点的部分函数，定义在除根之外的所有节点上；< 是节点上的偏序关系；#box[$lambda$] 是从节点到标签的函数。因此，图 1 表征的模型的一部分——对应于 c-结构的那部分——可以如图 13 所示（线性关系 < 未显式表示）。这个模型中有 18 个对象：八个标签（S、VP、V、NP、Pron、she、loves、you）和十个节点（其确切性质未指定）。要使 LFG 语法产生这样的模型，必须把它翻译为适当的公式，必须明确陈述适当的树公理，而且这些公理应当以适用于树节点而不是标签或对应于特征结构的对象的方式来表述。

Kaplan & Bresnan (1982) 和 Kaplan (1995) 对对应于特征结构的对象种类要明确得多。特征结构模型涉及三类对象：原子（例如 pred、subj、nom、3 等）、语义形式（粗略地说，是诸如 ‘love〈subj,obj〉’ 之类的串）以及集合。特别地，特征结构被建模为有限函数——对的集合，使得一个对的第一元素是原子，第二元素要么是原子，要么是语义形式，要么是特征结构（即又是一个集合）。#fn[与 Kaplan & Bresnan (1982) 和 Kaplan (1995) 一样，我不考虑除建模特征结构的集合之外的集合，即这里忽略并列结构、属性 adjunct 的值等。] 例如，(27) 中的 AVM 是 (28) 中对之集合的表征，即——给定通常假定的库拉托夫斯基对 ⟨a, b⟩ 编码为集合 { {a}, {a, b} }（例如见 Enderton 1977: 36）——是 (29) 中的集合。#fn[这种把 f-结构理解为集合的标准 LFG 理解存在一个潜在问题：鉴于循环 f-结构的可能性——它们自然出现在各种修饰类型的分析中，例如 Johnson (1988: 19–20)、Zweigenbaum (1988) 和 Haug & Nikitina (2012: 298)，以及在其他语境中，例如 Fang & Sells (2007: 209)、Przepiórkowski & Patejuk (2012: 第 4.3.2 节) 和 Dalrymple et al. (2020)——用于建模 f-结构的集合不是标准（策梅洛—弗兰克尔）集合论中的良基集合，而必须依赖非标准的非良基集合概念（关于这个概念的历史见 Aczel 1988: 103–112）。据我所知，LFG 文献迄今尚未注意到这一点。]

#ex(27)[#align(center)[#A(("pers", [3]), ("num", [sg]), ("gend", [f]))]]
#ex(28)[$\{("pers", 3), ("num", "sg"), ("gend", f)\}$]
#ex(29)[$\{\{"pers"\}, \{"pers", 3\}\}, \{"num"\}, \{"num", "sg"\}\}, \{"gend"\}, \{"gend", f\}\}\}$]

由于 f-结构的某些部分（特定属性的值，以及属性本身）可以在功能等式中被直接指称，它们都必须成为模型的直接元素。也就是说，表示 f-结构的集合不能被视为模型中不可分析的元素；相反，这类集合内的子集和原子也必须成为 LFG 模型的元素，因此应当通过成员关系 ∈ 的（逆）显式地联系起来。因此，对应于 f-结构 (27) 的 (29) 中的集合翻译为图 14 中的模型对象配置。这个配置中有 10 个节点编码特定的集合（其中节点 1 表示整个 f-结构 (27)），还有六个节点是原子。

#figblock(13, [She loves you 的 c-结构的一个可能 LFG 模型（未显式表示 <）], [
  #align(center)[
    #canvas(length: 1cm, {
      let nd(x, y, n) = {
        draw.circle((x, y), radius: 0.08, fill: luma(45), stroke: none)
        draw.content((x + 0.17, y + 0.14), text(size: 6.4pt, str(n)))
      }
      let ed(a, b) = {
        draw.line(a, b, stroke: 0.5pt + luma(45))
        draw.content(((a.at(0) + b.at(0)) / 2 + 0.16, (a.at(1) + b.at(1)) / 2), text(size: 6.0pt, fill: luma(45), "m"))
      }
      let lab(x, y, body) = {
        draw.line((x + 0.1, y + 0.12), (x + 0.35, y + 0.18), stroke: (paint: luma(65), thickness: 0.4pt, dash: "dashed"), mark: (end: ">", scale: 0.25))
        draw.content((x + 0.85, y + 0.18), text(size: 7.0pt, body))
      }
      nd(4.5, 5.8, 1); lab(4.5, 5.8, [S])
      nd(2.4, 4.5, 2); lab(2.4, 4.5, [NP])
      nd(6.6, 4.5, 3); lab(6.6, 4.5, [VP])
      nd(2.4, 3.2, 4); lab(2.4, 3.2, [Pron])
      nd(5.4, 3.2, 5); lab(5.4, 3.2, [V])
      nd(7.8, 3.2, 6); lab(7.8, 3.2, [NP])
      nd(2.4, 1.9, 7); lab(2.4, 1.9, [she])
      nd(5.4, 1.9, 8); lab(5.4, 1.9, [loves])
      nd(7.8, 1.9, 9); lab(7.8, 1.9, [Pron])
      nd(7.8, 0.6, 10); lab(7.8, 0.6, [you])
      ed((4.4, 5.55), (2.55, 4.65))
      ed((4.6, 5.55), (6.45, 4.65))
      ed((2.4, 4.25), (2.4, 3.4))
      ed((6.5, 4.25), (5.55, 3.4))
      ed((6.75, 4.25), (7.65, 3.4))
      ed((2.4, 3.0), (2.4, 2.15))
      ed((5.4, 3.0), (5.4, 2.15))
      ed((7.8, 3.0), (7.8, 2.15))
      ed((7.8, 1.75), (7.8, 0.8))
      draw.content((3.3, 0.6), text(size: 6.6pt, $lambda$))
    })
  ]
])

#figblock(14, [f-结构 (27) 的一个可能 LFG 模型], [
  #align(center)[
    #canvas(length: 1cm, {
      let nd(x, y, n) = {
        draw.circle((x, y), radius: 0.075, fill: luma(45), stroke: none)
        draw.content((x + 0.17, y + 0.13), text(size: 6.4pt, str(n)))
      }
      let at(x, y, body) = draw.content((x, y), text(size: 7.2pt, body))
      let ed(a, b) = {
        draw.line(a, b, stroke: 0.5pt + luma(45), mark: (end: ">", scale: 0.35))
        draw.content(((a.at(0) + b.at(0)) / 2, (a.at(1) + b.at(1)) / 2 + 0.16), text(size: 6.2pt, $∋$))
      }
      nd(4.0, 5.2, 1)
      nd(2.2, 4.0, 2); nd(4.0, 4.0, 3); nd(5.8, 4.0, 4)
      nd(1.1, 2.7, 5); nd(2.7, 2.7, 6); nd(3.4, 2.7, 7); nd(4.7, 2.7, 8); nd(5.4, 2.7, 9); nd(6.8, 2.7, 10)
      at(0.35, 1.6, [pers]); at(1.8, 1.6, [3]); at(3.2, 1.6, [num]); at(4.4, 1.6, [sg]); at(5.6, 1.6, [gend]); at(6.9, 1.6, [f])
      ed((3.85, 5.0), (2.35, 4.15)); ed((4.0, 4.95), (4.0, 4.15)); ed((4.15, 5.0), (5.65, 4.15))
      ed((2.05, 3.8), (1.2, 2.85)); ed((2.35, 3.8), (2.65, 2.85))
      ed((3.85, 3.8), (3.5, 2.85)); ed((4.15, 3.8), (4.65, 2.85))
      ed((5.65, 3.8), (5.5, 2.85)); ed((5.95, 3.8), (6.75, 2.85))
      ed((1.0, 2.5), (0.4, 1.75)); ed((2.6, 2.5), (1.85, 1.75))
      ed((3.3, 2.5), (3.25, 1.75)); ed((4.7, 2.5), (4.45, 1.75))
      ed((5.3, 2.5), (5.6, 1.75)); ed((6.75, 2.5), (6.85, 1.75))
    })
  ]
])

图 14 的模型与 (27) 中 AVM 的简单性相比相当复杂。为什么不假定图 15 中的模型呢？#fn[比较下文图 16 中 (30) 的 HPSG 模型。这种更简单的模型——其中特征结构表示为对象、属性表示为对象上的关系——在其他处理 AVM 的理论中也很常见（例如见 Blackburn & Spaan 1993: 132–133）。] 遗憾的是，正如马上要更详细解释的（第 4.3.1 节），这个更简单的模型与 LFG 的一个观念不相容，即属性和原子值在本体论上是同一类实体，即原子。相比之下，按照图 15 的模型，原子值是原子——模型论域的对象——但属性是这类对象上的二元关系，即本体论上非常不同的实体。因此，下文我将假定图 14 的模型最直接地反映了 LFG 关于 f-结构是有限函数的观点。

让我结束本节，指出图 13 和图 14 中的配置是图 1 所给 She loves you 表征对应的更大模型的片段。完整模型还会包含表示语义形式的串，以及更多原子、更多表示完整 f-结构的集合、表示 s-结构的集合，以及关系 #box[$phi$] 和 #box[$sigma$]。

#figblock(15, [AVM (27) 的假想更简单模型], [
  #align(center)[
    #canvas(length: 1cm, {
      draw.circle((-1.6, 0.6), radius: 0.08, fill: luma(45), stroke: none)
      draw.circle((-1.6, -0.2), radius: 0.08, fill: luma(45), stroke: none)
      draw.circle((-1.6, -1.0), radius: 0.08, fill: luma(45), stroke: none)
      draw.content((-1.4, 1.0), text(size: 7.2pt)[pers])
      draw.content((-1.4, 0.2), text(size: 7.2pt)[num])
      draw.content((-1.4, -0.6), text(size: 7.2pt)[gend])
      draw.circle((1.6, 0.6), radius: 0.08, fill: luma(45), stroke: none)
      draw.circle((1.6, -0.2), radius: 0.08, fill: luma(45), stroke: none)
      draw.circle((1.6, -1.0), radius: 0.08, fill: luma(45), stroke: none)
      draw.content((1.8, 1.0), text(size: 7.2pt)[3])
      draw.content((1.8, 0.2), text(size: 7.2pt)[sg])
      draw.content((1.8, -0.6), text(size: 7.2pt)[f])
      draw.line((-1.5, 0.6), (1.5, 0.6), stroke: 0.5pt + luma(45), mark: (end: ">", scale: 0.4))
      draw.line((-1.5, -0.2), (1.5, -0.2), stroke: 0.5pt + luma(45), mark: (end: ">", scale: 0.4))
      draw.line((-1.5, -1.0), (1.5, -1.0), stroke: 0.5pt + luma(45), mark: (end: ">", scale: 0.4))
    })
  ]
])

#subsec[比较]

#subsubsec[特征结构的建模]

从上面的讨论应当清楚，AVM 表征在两种理论中对应于非常不同的模型配置。例如，(30) 中 AVM 的 HPSG 模型（见图 16）只包含四个节点，分别直接对应于整个 index（种类为 ref 的对象 #bn(1)）、第三人称（种类为 3 的对象 #bn(2)）、单数（#bn(3)——sg）和阴性（#bn(4)——f）；而 (27) 中对应 AVM 的 LFG 模型（见图 14）包含 16 个节点，不仅建模了整个 f-结构以及三个属性的各自值，还建模了属性本身和各种中间集合。

#ex(30)[#align(center)[#A(("ref", []), ("pers", [3]), ("num", [sg]), ("gend", [f]))]]

这不是两种理论之间的偶然差异。在 HPSG 中，像 pers、num 和 gend 这样的属性与像 3、sg 和 f 这样的类型具有非常不同的解释：属性指称模型中对象之间的关系（部分函数），而类型指称对象可能具有的性质。特别地，不同对象可以——而且常常确实——具有相同的种，因此可以有许多类型为 sg 的对象，等等。属性与类型的这种区别在排版上通过用小大写字母表示属性、用斜体表示类型来体现。

而在 LFG 中，像 pers、num 和 gend 这样的属性及其原子值如 3、sg 和 f 是同一类对象，即原子，每个原子在模型中只能出现一次（只有一个原子 sg，等等）。因此，属性与属性原子值之间也没有排版上的区别。

属性和原子值的这种本体论一致性在一些 LFG 分析中被加以利用。例如，根据 Kaplan & Bresnan (1982: 196–201) 对旁格论元的分析，可以引入这类旁格论元的“格标记”介词把属性 pcase 的值定义为与这个介词同名的旁格功能，例如：

#ex(31)[
  #grid(columns: (auto, auto), column-gutter: 0.6em, align: (left + top, left + top),
    [to], text(weight: "bold")[P])
  #box[(↑ pcase) = to]
]

这个特征及其值也出现在对应于所得 PP 成分的 f-结构中。像 Kaplan & Bresnan (1982: 196) 中 (32) 所用的 handed 这样的动词形式，除了任何主语和宾语之外，还期待一个带有这个语法功能的论元，见 (33)。

#ex(32)[A girl handed a toy to the baby.]

#ex(33)[
  #grid(columns: (auto, auto), column-gutter: 0.6em, align: (left + top, left + top),
    [handed], text(weight: "bold")[V])
  #grid(columns: (auto,), row-gutter: 0.2em,
    [(↑ pred) = ‘hand〈subj,obj,to〉’],
    [(↑ tense) = pst]
  )
]

最后，一个适当的 VP 规则——这里简化为 (34)——在 PP 下方包含关键等式 (35)：

#ex(34)[
  #grid(columns: (auto, auto, auto, auto), column-gutter: 0.8em, align: (left + top, center + top, left + top, left + top),
    [VP], [#box[$arrow.r$]],
    grid(columns: (auto,), row-gutter: 0.25em, text(weight: "bold")[V], [↓= ↑]),
    grid(columns: (auto,), row-gutter: 0.25em,
      text(weight: "bold")[NP], [(↑ obj) = ↓], [(↓ case) = acc],
      text(weight: "bold")[PP], [(↑ (↓ pcase)) = ↓])
  )
]

#ex(35)[#box[(↑ (↓ pcase)) = ↓]]

应用于句子 (32) 且 PP 为 to the baby 时，等式 (35) 中的 #box[(↓ pcase)] 求值为 to，因此整个等式等价于 #box[(↑ to) = ↓]。注意，to——介词 to 的 pcase 原子值——在这里被用作表示旁格语法功能的属性。虽然原子作为值和属性的这种双重使用在实际 LFG 分析中很少见，但它并非 Kaplan & Bresnan (1982) 旁格分析所独有；例如，它也出现在 Dalrymple & Nikolaeva (2011: 第 4.3.3–4.3.5 节) 对信息结构的形式化中。

以上考虑并不意味不区分属性与原子值就必然导致如图 14 部分展示的那样复杂的模型。例如，Johnson (1988: 第 2.1.3 节) 把 f-结构的模型定义为由一个原子集合、一个直接建模特定特征结构的对象集合以及一个二元部分函数 #box[$delta$] 组成，#box[$delta$] 的第一个参数是 f-结构，第二个参数是作为属性的原子，其值是该属性在这个 f-结构中的值。按照这条路径，(27) 中的 AVM 得到的模型可以图 17 那样图示。然而要注意，按照这种观点，特征结构不再是 ⟨属性, 值⟩ 对的集合，这与 Kaplan & Bresnan (1982) 和 Kaplan (1995) 相反。

#figblock(16, [AVM (30) 的 HPSG 模型], [
  #align(center)[
    #canvas(length: 1cm, {
      let nd(x, y, lab: none) = {
        draw.circle((x, y), radius: 0.08, fill: luma(45), stroke: none)
        if lab != none { draw.content((x + 0.42, y), text(size: 7.0pt, lab)) }
      }
      let num(x, y, n) = draw.content((x - 0.25, y + 0.2), text(size: 6.4pt, str(n)))
      nd(3.0, 3.4); num(3.0, 3.4, 1)
      draw.content((3.0, 3.95), text(size: 7.0pt)[ref])
      nd(1.3, 1.2, lab: [3]); num(1.3, 1.2, 2)
      nd(3.0, 1.2, lab: [sg]); num(3.0, 1.2, 3)
      nd(4.7, 1.2, lab: [f]); num(4.7, 1.2, 4)
      draw.line((2.85, 3.25), (1.45, 1.35), stroke: 0.5pt + luma(45), mark: (end: ">", scale: 0.4))
      draw.line((3.0, 3.2), (3.0, 1.35), stroke: 0.5pt + luma(45), mark: (end: ">", scale: 0.4))
      draw.line((3.15, 3.25), (4.55, 1.35), stroke: 0.5pt + luma(45), mark: (end: ">", scale: 0.4))
      draw.content((1.85, 2.6), text(size: 6.6pt)[pers])
      draw.content((3.25, 2.2), text(size: 6.6pt)[num])
      draw.content((4.1, 2.6), text(size: 6.6pt)[gend])
    })
  ]
])

#figblock(17, [Johnson (1988) 中 (27) 的 f-结构的一个模型], [
  #align(center)[
    #canvas(length: 1cm, {
      draw.circle((1.0, 1.8), radius: 0.08, fill: luma(45), stroke: none)
      draw.content((1.25, 1.98), text(size: 6.6pt)[#bn(1)])
      let atom(x, y, lab) = {
        draw.circle((x, y), radius: 0.07, fill: luma(55), stroke: none)
        draw.content((x + 0.38, y), text(size: 7.0pt, lab))
      }
      atom(4.8, 3.3, [3])
      atom(4.8, 2.1, [SG])
      atom(4.8, 0.9, [F])
      draw.line((1.15, 2.2), (4.55, 3.25), stroke: 0.5pt + luma(45), mark: (end: ">", scale: 0.4))
      draw.line((1.15, 1.85), (4.55, 2.1), stroke: 0.5pt + luma(45), mark: (end: ">", scale: 0.4))
      draw.line((1.15, 1.6), (4.55, 0.95), stroke: 0.5pt + luma(45), mark: (end: ">", scale: 0.4))
      draw.content((1.7, 2.75), text(size: 6.6pt)[PERS])
      draw.content((2.3, 2.1), text(size: 6.6pt)[NUM])
      draw.content((2.4, 1.15), text(size: 6.6pt)[GEND])
      draw.content((2.6, 2.85), text(size: 6.6pt, $delta$))
      draw.content((3.2, 2.25), text(size: 6.6pt, $delta$))
      draw.content((3.4, 1.25), text(size: 6.6pt, $delta$))
    })
  ]
])

#subsubsec[不可分辨者的同一性？]

两种理论都在处理不可分辨结构时遇到困难。让我们用句子 (36) 来说明这一点。

#ex(36)[She says she loves you.]

考虑这个句子在图 18 中的 LFG f-结构。在对应于这个 AVM 的模型配置中，有单个对象表示特定的原子：只有一个对象 nom，一个 sg，一个 prs，一个 tense，等等。此外，由于特征结构是 ⟨属性, 值⟩ 对的集合，两个 index 值——标记为 #bn(2) 和 #bn(4) 的子结构——是同一个集合（即 (29) 中的那个），因此它们应当用模型中同一个单个对象来建模（或者更确切地说，用图 14 所示的单个对象配置，根于同一个对象 #bn(1)）。问题在于，在我们对预期 LFG 模型论的重建中，没有任何东西保证这一点：两个不同的模型都是可能的，一个满足 #bn(2) = #bn(4)，另一个满足 #bn(2) ≠ #bn(4)。只有前一个模型正确地编码了特征结构是集合这一观念。#fn[有趣的是，用于实现 LFG 语法的 XLE 平台（Crouch et al. 2011）通常非常忠实于 LFG 理论，却不把 f-结构当作（标准）集合：在该平台中，两个不可分辨的 f-结构被假定为不同的对象，除非语法中有陈述明确要求它们同一。] 我们将在下面讨论 HPSG 模型时回到这个问题。

#figblock(18, [例句 (36) 的 f-结构], [
  #align(center)[
    #text(size: 7.2pt)[
      #A(
        ("pred", [‘say〈subj,comp〉’]),
        ("subj", grid(columns: (auto, auto), column-gutter: 0.35em, align: horizon, bn(1), A(
          ("pred", [‘pro’]),
          ("prontype", [personal]),
          ("case", [nom]),
          ("index", grid(columns: (auto, auto), column-gutter: 0.35em, align: horizon, bn(2), A(
            ("pers", [3]), ("num", [sg]), ("gend", [f])
          )))
        ))),
        ("comp", A(
          ("pred", [‘love〈subj,obj〉’]),
          ("subj", grid(columns: (auto, auto), column-gutter: 0.35em, align: horizon, bn(3), A(
            ("pred", [‘pro’]),
            ("prontype", [personal]),
            ("case", [nom]),
            ("index", grid(columns: (auto, auto), column-gutter: 0.35em, align: horizon, bn(4), A(
              ("pers", [3]), ("num", [sg]), ("gend", [f])
            )))
          ))),
          ("obj", A(
            ("pred", [‘pro’]),
            ("prontype", [personal]),
            ("case", [acc]),
            ("index", A(("pers", [2])))
          )),
          ("tense", [pres])
        )),
        ("tense", [pres])
      )
    ]
  ]
])

更大的问题在于：如果 f-结构是集合，那么表示 she 的两个 f-结构，即图 18 中的 #bn(1) 和 #bn(3)，就是同一个集合论对象。（在上面建议的 f-结构建模中，它们可以是同一对象，但——正如上一段所讨论的——它们不一定是。）但 LFG 要求它们是不同的对象——我们不想说这两个 f-结构中的 ‘pro’ 值必然指称同一个人。LFG 处理这个问题的方式是假定 pred 值——语义形式——带有唯一的索引（通常不在 AVM 中显示），也就是说，每当使用像 #box[(↑ pred) = ‘pro’] 这样的等式时，就给语义形式指派一个新的索引。因此，在构造图 18 的 f-结构过程中对 she 的词汇条目 (8) 的两次引用导致两个不同的等式，就好像使用了以下两个陈述：

#ex(37)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.3em, align: (left, left), row-gutter: 0.25em,
    [a.], [#box[(↑ pred) = ‘pro’]#sub[1]],
    [b.], [#box[(↑ pred) = ‘pro’]#sub[2]]
  )
]

遗憾的是，这个机制就其现状而言似乎是内在地程序性的：在派生的相关步骤必须已经知道哪些索引已被使用，这样才能给新的语义形式指派新索引。如何把这个机制翻译成 LFG 的模型论观点，并不是一眼就能看清的。#fn[鉴于 pred 值在很大程度上是冗余的（参看第 2.1 节和脚注 12），这个问题也许可以通过把 pred 从 f-结构中完全移除来解决。另一个——或许更保守的——可能解决方案由 Ash Asudeh（私人通信）提出，即给索引提供足够的固有结构以保证其唯一性。在 (36) 这个简单情形中，把索引取为相关的 c-结构节点就足够了，但要同时适用于 pro-脱落成分情形下 pred 的 ‘pro’ 值（特别是在允许单个谓词的多个论元发生 pro-脱落的语言中），则需要更复杂的解决方案。]

HPSG 也存在一个问题，即确切说明什么情况下不可分辨结构应当被视为同一结构。#fn[马上要描述的问题有时称为“Höhle 问题”（Pollard 2001，2014: 113）。] 在 HPSG 中，连原子都不能保证唯一，因此句子 (36)（She says she loves you）的一个模型——其部分 AVM 在图 19 中给出——可能涉及图 20 中的配置，其中类型 3 和 sg 各只有一个对象，而类型 f 有两个不同对象。给定两个不同的 ref 对象，这部分模型有八种可能的配置；再考虑到可能有两个不同的 nom 对象、两个不同的 she 对象（在 phon 值中）、不同的 elist 对象等等，句子 (36) 有数十亿个不同的模型，全都由图 19 中的 AVM 所描述，而它们以语言学家不关心的方式彼此不同。#fn[每个词引入三个列表（phon、val|subj 和 val|comps 的值），这个句子有五个词，所以仅来自词的就有 15 个 elist 对象。把一个含 #box[$n$] 个元素的集合划分为等价类的方式数由贝尔数 #box[$B_n$] 给出，而 $B_15 = 1,382,958,545$（见 https://oeis.org/A000110/list）。这还应乘以两个 ref 对象的八种配置，等等。Richter (2007) 提出了一个约束，其效果是所有 elist 对象都是同一个对象，但其他虚假歧义的问题依然存在。] 这与 HPSG 内部为使各种表述解释的模型唯一（至少在同构意义下）所做的努力（Pollard & Sag 1994，Pollard 1999，Richter 2007）形成对比。

现在，可以在 RSRL 中表述一个约束，确保所有不可分辨结构实际上是同一结构（Sailer 2003: 第 3.1.4 节），但这样的约束如果被不确定地应用，就会与各种 HPSG 分析不相容——最重要的是与标准的 HPSG 约束理论不相容（Pollard & Sag 1994: 第 6 章）。#fn[此外，Höhle (1999) 提出的音系学架构也关键地依赖于并非所有不可分辨结构都是同一结构。Sailer (2003) 把相关约束表述为只适用于一类结构。] 这里没有篇幅呈现那个理论（综述见 Müller 2021a），但只需指出，传统的生成性同标（coindexation）概念在这里被按字面理解：作为 index 值的同一性。例如，在 HPSG 中句子 (36) 被假定有两个不同的结构，对应于以下两种索引方式：

#ex(38)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.3em, align: (left, left), row-gutter: 0.25em,
    [a.], [She#sub[#box[$i$]] says she#sub[#box[$i$]] loves you.],
    [b.], [She#sub[#box[$i$]] says she#sub[#box[$j$]] loves you. #h(0.6em) (#box[$i ≠ j$])]
  )
]

因此，虽然 (38a) 的任何模型都应当把句子中两个 she 词内的 index 值等同起来，但在 (38b) 的任何模型中这些 index 值必须是不同的对象，尽管它们是不可分辨的。

据我所知，如何避免虚假不同的模型而又不与现有 HPSG 分析（特别是标准约束理论）相冲突，这个问题仍未解决。

#figblock(19, [例句 (36) 的部分 HPSG 表征], [
  #align(center)[
    #text(size: 6.4pt)[
      #A(
        ("hd-subj-ph", []),
        ("phon", [⟨she, says, she, loves, you⟩]),
        ("dtrs", [⟨ #grid(columns: (auto,), row-gutter: 0.2em,
          [#bn(1) #A(
            ("word", []),
            ("phon", [⟨she⟩]),
            ("synsem|cont|index", grid(columns: (auto, auto), column-gutter: 0.3em, align: horizon, bn(2), A(
              ("ref", []), ("pers", [3]), ("num", [sg]), ("gend", [f])
            )))
          )],
          [#bn(5)]
        ) ⟩]),
        ("hd-dtr", grid(columns: (auto, auto), column-gutter: 0.35em, align: horizon, bn(5), A(
          ("hd-comp-ph", []),
          ("phon", [⟨says, she, loves, you⟩]),
          ("dtrs", [⟨ #bn(6), #A(
            ("hd-subj-ph", []),
            ("phon", [⟨she, loves, you⟩]),
            ("dtrs", [⟨ #grid(columns: (auto,), row-gutter: 0.2em,
              [#bn(3) #A(
                ("word", []),
                ("phon", [⟨she⟩]),
                ("synsem|cont|index", grid(columns: (auto, auto), column-gutter: 0.3em, align: horizon, bn(4), A(
                  ("ref", []), ("pers", [3]), ("num", [sg]), ("gend", [f])
                )))
              )],
              [#bn(7)]
            ) ⟩]),
            ("hd-dtr", grid(columns: (auto, auto), column-gutter: 0.3em, align: horizon, bn(7), A(
              ("hd-comp-ph", []),
              ("phon", [⟨loves, you⟩])
            )))
          ) ⟩]),
          ("hd-dtr", grid(columns: (auto, auto), column-gutter: 0.3em, align: horizon, bn(6), A(
            ("word", []),
            ("phon", [says])
          )))
        )))
      )
    ]
  ]
])

#figblock(20, [图 19 中 AVM 的一个可能 HPSG 模型的片段], [
  #align(center)[
    #canvas(length: 1cm, {
      let nd(x, y, n, lab: none) = {
        draw.circle((x, y), radius: 0.08, fill: luma(45), stroke: none)
        draw.content((x - 0.28, y + 0.2), text(size: 6.4pt, str(n)))
        if lab != none { draw.content((x, y - 0.36), text(size: 6.8pt, lab)) }
      }
      nd(1.5, 3.0, 1, lab: [ref])
      nd(1.5, 1.0, 5, lab: [ref])
      nd(4.6, 3.6, 2, lab: [3])
      nd(4.6, 2.0, 3, lab: [sg])
      nd(4.6, 0.4, 4, lab: [f])
      nd(6.1, 1.0, 6, lab: [f])
      let ed(a, b, lab, lx, ly) = {
        draw.line(a, b, stroke: 0.5pt + luma(45), mark: (end: ">", scale: 0.35))
        draw.content((lx, ly), text(size: 6.4pt, lab))
      }
      ed((1.65, 3.15), (4.45, 3.6), "pers", 2.6, 3.65)
      ed((1.65, 3.0), (4.45, 2.05), "num", 3.2, 2.6)
      ed((1.65, 2.85), (4.45, 0.55), "gend", 2.4, 1.4)
      ed((1.65, 1.15), (4.45, 3.45), "pers", 2.4, 2.1)
      ed((1.65, 1.0), (4.45, 1.95), "num", 2.9, 1.05)
      ed((1.65, 0.85), (5.9, 0.95), "gend", 4.6, 0.4)
      draw.content((0.5, 3.0), text(size: 6.2pt)[index])
      draw.content((0.5, 1.0), text(size: 6.2pt)[index])
    })
  ]
])

#subsubsec[对模型的条件]

两种理论都对什么算作意向模型施加了元理论条件。正如第 4.1 节所提到的，对 HPSG 模型的共同约束是它们必须穷尽，即非正式地说，模拟所有其他模型：它们应当包含语法所允许的所有结构。这一要求背后的直觉是，单个模型对应于语法所描述的整个语言。

LFG 显然假定了更常见的模型观点，即每个模型对应单个表述，只有所有这类模型的集合才对应于整个语言。然而，对 LFG 模型的元理论条件在某种意义上比施加于 HPSG 模型的条件更复杂。

首先，LFG 模型被要求是极小的。例如，she 的词汇条目（见 (8)）中涉及属性 index 的功能等式，即在 (39) 中重复的等式，把 (27) 中的特征结构（在下面重复为 (40)）以及 (41) 中的特征结构乃至无穷多个其他特征结构（包括无限特征结构——既包括无限嵌套的，也包括在原子集合可以无限的假定下具有无限多个属性的）都描述为 index 的可能值。

#ex(39)[#grid(columns: (auto,), row-gutter: 0.2em, align: (left,),
  [(↑ index pers) = 3], [(↑ index num) = sg], [(↑ index gend) = f])]
#ex(40)[#align(center)[#A(("pers", [3]), ("num", [sg]), ("gend", [f]))]]
#ex(41)[#align(center)[#A(("pers", [3]), ("num", [sg]), ("gend", [f]), ("arbitrary", []), ("non", [sen se]))]]

语法中的其他约束并不排除这些 index 值，因此需要一个元理论约束，其效果是模型中只允许满足语法的极小特征结构。技术性地说，这相当于在模型上定义一个偏序，并只允许这个偏序的极小元素。

对模型的第二个条件更复杂，它涉及诸如 (42a)（来自语法规则 (4)）和 (42b)（来自词汇条目 (7)）这样的约束性陈述。

#ex(42)[#grid(columns: (1.4em, 1fr), column-gutter: 0.3em, align: (left, left), row-gutter: 0.25em,
  [a.], [#box[(↓ tense)]],
  [b.], [#box[(↑ subj index pers) =#sub[c] 3]])]

这类陈述被理解为对语法极小模型的附加过滤器，或者——更精确地说——对删除了所有这类约束性陈述的语法版本的极小模型的附加过滤器。

据我所知，这个机制的确切模型论性质从未被明确说明。这种约束性陈述在 Kaplan (1995) 的 LFG 模型论观点中没有被提及，并且在以前为 LFG（或类 LFG）形式系统提供模型论的尝试中被明确排除（见 Johnson 1988: 第 4.2 节和 Blackburn & Gardent 1995: 第 6 节；另见 Börjars & Payne 2013）。但是，一旦允许对模型以及模型间关系的元理论量化——而它们已经内在于 HPSG 的穷尽模型概念和 LFG 的极小模型概念之中——就有可能用模型论术语理解约束性陈述。一种可能性如下：#fn[鉴于陈述可能包含析取，而不同的约束性陈述可能出现在不同析取项中，实际定义必须更复杂：语法必须转换为析取范式，并且必须为此范式的每个析取项定义模型集合。然后语法的最终模型集合将是所有这类集合的总和。]

#glist(
  [设 #box[$theta$] 是一个 LFG 语法，理解为逻辑公式的集合。其中一些（子）公式被标记为约束性的，其他被理解为定义性的。],
  [设 #box[$theta_"all"$] 是整个语法 #box[$theta$]，不把（子）公式分为定义性的和约束性的；而 #box[$theta_"def"$] 是同一语法去掉所有约束性（子）公式后的版本。],
  [设 #box[$M_"all"$] 是 #box[$theta_"all"$] 的所有模型的集合，而 #box[$M_"def"$] 是 #box[$theta_"def"$] 的所有极小模型的集合。#fn[形式上，极小模型是在模型上按 Johnson (1988: 第 2.8 节) 定义的包含关系（subsumption）的极小元素。]],
  [那么 #box[$M_"df" ≡ M_"def" ∩ M_"all"$] 是 #box[$theta$] 的被允许模型的集合。]
)

这里的想法是，#box[$M_"def"$] 是在应用约束过滤器之前的所有极小模型的集合，而与 #box[$M_"all"$]（即满足所有约束性陈述的模型）的交集从 #box[$M_"def"$] 中移除那些不满足某些约束性陈述的模型。

#subsec[小结]

本节旨在呈现并比较 HPSG 与 LFG 所假定的模型论，它比前面各节更具思辨性。原因在于比较的一个对象存在，而另一个不存在，因此有必要从非正式的和非常片面的提示中重建 LFG 的一个可能模型论。

也许令人惊讶的是，f-结构是 ⟨属性, 值⟩ 对的集合这一观念并未转化为优雅的模型，反而造成了一种额外负担，即需要把这些集合作为模型内的对象来表示。此外，还需要格外小心以确保外延相同的集合确实是同一个模型对象。而且，如何形式化地、非程序性地确保语义形式的唯一索引，也并非一眼就能看清。尽管如此，尽管有这些困难，也尽管在以前为 LFG 构造模型论的尝试中约束性陈述被排除在外，但如果只允许对候选模型进行适当强大的元理论操作（鉴于极小性要求，在某种程度上已经允许了），那么构造这样一个模型论并不难想象。

同样有些令人惊讶的是，虽然 HPSG 内部对模型论投入了大量关注，那里仍然存在未解决的问题，涉及典型 HPSG 语法所允许的不同模型的多样性，它们以语言学家常常意想不到、当然也不关心的方式彼此不同。

本节结论不妨是：尽管两种理论都已成熟且稳定，它们都仍将从对其形式基础的更多工作中受益。

#sec[结论]

那么 LFG 与 HPSG 究竟有多相似？我同意 Carl Pollard 的观点，即在某些方面它们比有时所认为的更相似：

#block(width: 92%, inset: (left: 0.9em), stroke: (left: 1.5pt + luma(120)), above: 0.4em, below: 0.5em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em)
  #set text(size: 9.2pt, fill: luma(45))
  我认为，LFG 与所谓的 PSG［即 GPSG 和 HPSG 之类的理论；AP］之间的差异，并不比 PSG 内部各种理论提议之间、甚至 HPSG 自身内部的差异更大。就我而言，PSG 与 LFG 之间的分离更多存在于社会学层面，而不是科学内容层面——但我知道并非每个人都同意这一点。（Pollard 1997: 4）
]

特别是，LFG 的多层级表征与 HPSG 所假定的整体式 AVM 之间的差异——在我看来——在形式上后果很小，尽管它对于所得结构的紧凑性与可读性肯定很重要。

事实上，LFG 与 HPSG 在许多方面趋同。正如上面所强调的，两种理论都高度形式化，而且——不同于派生理论或范畴语法——二者都自我描述为基于约束的或模型论的，尽管 HPSG 可以夸耀其模型论发达得多。重要的是，二者都有发展成熟的计算平台用于实现语法：LFG 有 XLE（Crouch et al. 2011），HPSG 有 LKB（Copestake 2002）和 Trale（Carpenter et al. 2003），其中 XLE 允许非常直接地实现理论分析。#fn[更精确地说，XLE 可以忠实地实现 LFG 分析的句法部分，并在 Dalrymple et al. (2020) 所述扩展下实现语义部分。就 HPSG 而言，Trale 似乎更接近其基于约束的性质，而 LKB 更高效且更发达。] 在两种情形中，都已经开发了多种语言的大规模语法。

此外，与一些其他高度形式化且可实现的理论不同，LFG 和 HPSG 都具有丰富的经验内容。在每种理论内部，都针对类型学上多样的语言中的多种现象提供了大量分析，出现在大量顶级语言学期刊的文章和最著名出版社出版的众多专著中。二者都有非常发达的语义组成部分，并且都使得表述涵盖多个语言层级的精确分析成为可能。正如 Wechsler & Asudeh (2021) 所强调的，许多现象在两种理论中得到了相似的处理。

总之，LFG 与 HPSG 显然是 2020 年代初语言学理论图景中的近邻；我希望本章能鼓励两种理论之间更多邻近式的合作。

#subsec[致谢]

非常感谢以下人士对本章第一版提出评论，并在某些情况下参与讨论：Doug Arnold、Ash Asudeh、Stefan Müller、Agnieszka Patejuk、Geoff Pullum、Frank Richter、Shuly Wintner、Annie Zaenen，以及匿名审稿人。他们不应对这里表达的任何有争议的观点或任何仍存在的不足之处负责；如果他们的一些建议没有得到充分处理，那只是因为这是一章（而且已经太长了！），而不是一部充分呈现与比较 LFG 和 HPSG 所应得的专著。也非常感谢本卷编者 Mary Dalrymple 的无限耐心！

#refhead()

#refitem[Abeillé, Anne & Robert D. Borsley. 2021. Basic properties and elements. In Stefan Müller, Anne Abeillé, Robert D. Borsley & Jean-Pierre Koenig (eds.), Head-Driven Phrase Structure Grammar: The handbook (Empirically Oriented Theoretical Morphology and Syntax), 3–45. Berlin: Language Science Press. DOI: 10.5281/zenodo.5599818.]
#refitem[Abeillé, Anne & Rui P. Chaves. 2021. Coordination. In Stefan Müller, Anne Abeillé, Robert D. Borsley & Jean-Pierre Koenig (eds.), Head-Driven Phrase Structure Grammar: The handbook (Empirically Oriented Theoretical Morphology and Syntax), 725–776. Berlin: Language Science Press. DOI: 10.5281/zenodo.5599848.]
#refitem[Ackerman, Farrell & Gert Webelhuth. 1998. A theory of predicates (CSLI Lecture Notes 76). Stanford: CSLI Publications.]
#refitem[Aczel, Peter. 1988. Non-well-founded sets. Stanford: CSLI Publications.]
#refitem[Ajdukiewicz, Kazimierz. 1935. Die syntaktische Konnexität. Studia Philosophica 1. 1–27.]
#refitem[Alsina, Alex. 1996. The role of argument structure in grammar: Evidence from Romance (CSLI Lecture Notes). Stanford: CSLI Publications.]
#refitem[Arnold, Doug & Danièle Godard. 2021. Relative clauses in HPSG. In Stefan Müller, Anne Abeillé, Robert D. Borsley & Jean-Pierre Koenig (eds.), Head-Driven Phrase Structure Grammar: The handbook (Empirically Oriented Theoretical Morphology and Syntax), 595–663. Berlin: Language Science Press. DOI: 10.5281/zenodo.5599844.]
#refitem[Asudeh, Ash. 2009. Adjacency and locality: A constraint-based analysis of complementizer-adjacent extraction. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’09 conference, 106–126. Stanford: CSLI Publications.]
#refitem[Asudeh, Ash & Gianluca Giorgolo. 2012. Flexible composition for optional and derived arguments. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’12 conference, 64–84. Stanford: CSLI Publications.]
#refitem[Austin, Peter K. & Joan Bresnan. 1996. Non-configurationality in Australian aboriginal languages. Natural Language & Linguistic Theory 14(2). 215–268. DOI: 10.1007/bf00133684.]
#refitem[Bird, Steven & Ewan Klein. 1994. Phonological analysis in typed feature systems. Computational Linguistics 20(3). 455–491.]
#refitem[Blackburn, Patrick & Claire Gardent. 1995. A specification language for Lexical-Functional Grammars. In Proceedings of the 7th conference of the European chapter of the ACL (EACL 1995), 39–44. Association for Computational Linguistics. DOI: 10.3115/976973.976980.]
#refitem[Blackburn, Patrick & Edith Spaan. 1993. A modal perspective on the computational complexity of attribute value grammar. Journal of Logic, Language and Information 2. 129–169. DOI: 10.1007/bf01050635.]
#refitem[Bögel, Tina. 2023. Prosody and its interfaces. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 779–821. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185970.]
#refitem[Bögel, Tina, Miriam Butt, Ronald M. Kaplan, Tracy Holloway King & John T. III Maxwell. 2010. Second position and the prosody-syntax interface. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’10 conference, 106–126. Stanford: CSLI Publications. http://csli-publications.stanford.edu/LFG/15/papers/lfg10boegeletal.pdf.]
#refitem[Börjars, Kersti & John R. Payne. 2013. Dimensions of variation in the expression of functional features: Modelling definiteness in LFG. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’13 conference, 152–170. Stanford: CSLI Publications.]
#refitem[Borsley, Robert D. & Berthold Crysmann. 2021. Unbounded dependencies. In Stefan Müller, Anne Abeillé, Robert D. Borsley & Jean-Pierre Koenig (eds.), Head-Driven Phrase Structure Grammar: The handbook (Empirically Oriented Theoretical Morphology and Syntax), 537–594. Berlin: Language Science Press. DOI: 10.5281/zenodo.5599842.]
#refitem[Bresnan, Joan, Ash Asudeh, Ida Toivonen & Stephen Wechsler. 2016. Lexical-Functional Syntax. 2nd edn. (Blackwell Textbooks in Linguistics 16). Malden, MA: Wiley-Blackwell.]
#refitem[Butt, Miriam, Mary Dalrymple & Anette Frank. 1997. An architecture for linking theory in LFG. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’97 conference, 1–16. Stanford: CSLI Publications.]
#refitem[Carpenter, Bob, Gerald Penn & Mohammad Haji-Abdolhosseini. 2003. The Attribute Logic Engine User’s Guide with TRALE Extensions. Version 4.0 Beta. http://www.ale.cs.toronto.edu/docs/man/ale_trale_manual.pdf.]
#refitem[Carpenter, Robert L. 1992. The logic of typed feature structures. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511530098.]
#refitem[Chaves, Rui P. 2008. Linearization-based word-part ellipsis. Linguistics and Philosophy 31. 261–307. DOI: 10.1007/s10988-008-9040-3.]
#refitem[Chaves, Rui P. 2021. Island phenomena and related matters. In Stefan Müller, Anne Abeillé, Robert D. Borsley & Jean-Pierre Koenig (eds.), Head-Driven Phrase Structure Grammar: The handbook (Empirically Oriented Theoretical Morphology and Syntax), 665–723. Berlin: Language Science Press. DOI: 10.5281/zenodo.5599846.]
#refitem[Chomsky, Noam. 1956. Three models for the description of language. IRE Transactions on Information Theory 2(3). 113–124. DOI: 10.1109/tit.1956.1056813.]
#refitem[Chomsky, Noam. 1981. Lectures on government and binding. Dordrecht: Foris Publications. DOI: 10.1515/9783110884166.]
#refitem[Chomsky, Noam. 1986. Barriers. Cambridge, MA: The MIT Press.]
#refitem[Copestake, Ann. 2002. Implementing typed feature structure grammars. Stanford: CSLI Publications.]
#refitem[Crouch, Richard, Mary Dalrymple, Ronald M. Kaplan, Tracy Holloway King, John T. III Maxwell & Paula S. Newman. 2011. XLE Documentation. Xerox Palo Alto Research Center. Palo Alto, CA. https://ling.sprachwiss.uni-konstanz.de/pages/xle/doc/xle_toc.html.]
#refitem[Dalrymple, Mary. 2017. Unlike phrase structure category coordination. In Victoria Rosén & Koenraad De Smedt (eds.), The very model of a modern linguist – In honor of Helge Dyvik, vol. 8, 33–55. Bergen: Bergen Language & Linguistics Studies (BeLLS). DOI: 10.15845/bells.v8i1.1332.]
#refitem[Dalrymple, Mary, Angie Hinrichs, John Lamping & Vijay Saraswat. 1993. The resource logic of complex predicate interpretation. In Proceedings of ROCLING 1993, 3–21. http://www.aclclp.org.tw/rocling/1993/K01.pdf.]
#refitem[Dalrymple, Mary, Ronald M. Kaplan & Tracy Holloway King. 2004. Linguistic generalizations over descriptions. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’04 conference, 199–208. Stanford: CSLI Publications.]
#refitem[Dalrymple, Mary, Ronald M. Kaplan, John T. III Maxwell & Annie Zaenen (eds.). 1995. Formal issues in Lexical-Functional Grammar. Stanford: CSLI Publications.]
#refitem[Dalrymple, Mary, John J. Lowe & Louise Mycock. 2019. The Oxford reference guide to Lexical Functional Grammar. Oxford: Oxford University Press. DOI: 10.1093/oso/9780198733300.001.0001.]
#refitem[Dalrymple, Mary & Louise Mycock. 2011. The prosody-semantics interface. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’11 conference, 173–193. Stanford: CSLI Publications.]
#refitem[Dalrymple, Mary & Irina Nikolaeva. 2011. Objects and information structure (Cambridge Studies in Linguistics). Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511993473.]
#refitem[Dalrymple, Mary, Agnieszka Patejuk & Mark-Matthias Zymla. 2020. XLE+Glue – A new tool for integrating semantic analysis in XLE. In Miriam Butt & Ida Toivonen (eds.), Proceedings of the LFG ’20 conference, 89–108. Stanford: CSLI Publications.]
#refitem[Davis, Anthony R. 2001. Linking by types in the hierarchical lexicon. Stanford: CSLI Publications.]
#refitem[Davis, Anthony R. & Jean-Pierre Koenig. 2021. The nature and role of the lexicon in HPSG. In Stefan Müller, Anne Abeillé, Robert D. Borsley & Jean-Pierre Koenig (eds.), Head-Driven Phrase Structure Grammar: The handbook (Empirically Oriented Theoretical Morphology and Syntax), 125–176. Berlin: Language Science Press. DOI: 10.5281/zenodo.5599824.]
#refitem[De Kuthy, Kordula. 2021. Information structure. In Stefan Müller, Anne Abeillé, Robert D. Borsley & Jean-Pierre Koenig (eds.), Head-Driven Phrase Structure Grammar: The handbook (Empirically Oriented Theoretical Morphology and Syntax), 1043–1078. Berlin: Language Science Press. DOI: 10.5281/zenodo.5599864.]
#refitem[Donohue, Cathryn & Ivan A. Sag. 1999. Domains in Warlpiri. Unpublished manuscript, Stanford University. https://www.academia.edu/download/30754990/donohue-sag99.pdf.]
#refitem[Enderton, Herbert B. 1977. Elements of set theory. New York: Academic Press.]
#refitem[Fang, Ji & Peter Sells. 2007. A formal analysis of the verb copy construction in Chinese. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’07 conference, 198–213. Stanford: CSLI Publications.]
#refitem[Findlay, Jamie Y. 2016. Mapping theory without argument structure. Journal of Language Modelling 4(2). 293–338. DOI: 10.15398/jlm.v4i2.171.]
#refitem[Francez, Nissim & Shuly Wintner. 2012. Unification grammars. Cambridge, UK: Cambridge University Press.]
#refitem[Gazdar, Gerald, Ewan Klein, Geoffrey K. Pullum & Ivan A. Sag. 1985. Generalized Phrase Structure Grammar. Cambridge, MA: Harvard University Press.]
#refitem[Haug, Dag & Tatiana Nikitina. 2012. The many cases of non-finite subjects: The challenge of “dominant” participles. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’12 conference, 292–311. Stanford: CSLI Publications.]
#refitem[Hellan, Lars. 2019. Construction-based compositional grammar. Journal of Logic, Language and Information 28. 101–130. DOI: 10.1007/s10849-019-09284-5.]
#refitem[Höhle, Tilman N. 1999. An architecture for phonology. In Robert D. Borsley & Adam Przepiórkowski (eds.), Slavic in Head-Driven Phrase Structure Grammar, 61–90. Stanford: CSLI Publications. Reprinted in Müller, Reis & Richter 2019.]
#refitem[Johnson, Mark. 1988. Attribute-value logic and the theory of grammar. Stanford: CSLI Publications.]
#refitem[Kaplan, Ronald M. 1987. Three seductions of computational psycholinguistics. In Peter Whitelock, Mary McGee Wood, Harold L. Somers, Rod Johnson & Paul Bennett (eds.), Linguistic theory and computer applications, 149–188. London: Academic Press. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 339–367).]
#refitem[Kaplan, Ronald M. 1989. The formal architecture of Lexical-Functional Grammar. Journal of Information Science and Engineering 5. 305–322. Revised version published as Kaplan (1995).]
#refitem[Kaplan, Ronald M. 1995. The formal architecture of Lexical-Functional Grammar. In Mary Dalrymple, Ronald M. Kaplan, John T. III Maxwell & Annie Zaenen (eds.), Formal issues in Lexical-Functional Grammar, 7–27. Stanford: CSLI Publications. Earlier version published as Kaplan (1989).]
#refitem[Kaplan, Ronald M. 2017. Preserving grammatical functions in LFG. In Victoria Rosén & Koenraad De Smedt (eds.), The very model of a modern linguist – In honor of Helge Dyvik, 127–142. Bergen: Bergen Language & Linguistics Studies (BeLLS). DOI: 10.15845/bells.v8i1.1342.]
#refitem[Kaplan, Ronald M. 2019. Formal aspects of underspecified features. In Cleo Condoravdi & Tracy Holloway King (eds.), Tokens of meaning: Papers in honor of Lauri Karttunen, 349–369. Stanford: CSLI Publications.]
#refitem[Kaplan, Ronald M. & Joan Bresnan. 1982. Lexical-Functional Grammar: A formal system for grammatical representation. In Joan Bresnan (ed.), The mental representation of grammatical relations, 173–281. Cambridge, MA: The MIT Press. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 29–130).]
#refitem[Kathol, Andreas. 1995. Linearization-based German syntax. Columbus, OH: Ohio State University. (Doctoral dissertation).]
#refitem[Kathol, Andreas. 2000. Linear syntax. Oxford: Oxford University Press.]
#refitem[Kathol, Andreas & Carl Pollard. 1995. Extraposition via complex domain formation. In Proceedings of the 33rd annual meeting of the Association for Computational Linguistics, 174–180. Cambridge, MA: Association for Computational Linguistics. DOI: 10.3115/981658.981682.]
#refitem[Kepser, Stephan. 2004. On the complexity of RSRL. In Electronic notes in theoretical computer science, vol. 53, 146–162. Amsterdam: Elsevier. DOI: 10.1016/s1571-0661(05)82580-0.]
#refitem[King, Paul John. 1989. A logical formalism for Head-Driven Phrase Structure Grammar. Manchester: University of Manchester. (Doctoral dissertation).]
#refitem[King, Paul John. 1999. Towards truth in HPSG. In Valia Kordoni (ed.), Tübingen studies in Head-Driven Phrase Structure Grammar (Arbeitspapiere des Sonderforschungsbereichs 340, Bericht Nr. 132), 301–352. Tübingen: Universität Tübingen.]
#refitem[Kroeger, Paul R. 1993. Phrase structure and grammatical relations in Tagalog. Stanford: CSLI Publications.]
#refitem[Kubota, Yusuke. 2021. HPSG and Categorial Grammar. In Stefan Müller, Anne Abeillé, Robert D. Borsley & Jean-Pierre Koenig (eds.), Head-Driven Phrase Structure Grammar: The handbook (Empirically Oriented Theoretical Morphology and Syntax), 1331–1394. Berlin: Language Science Press. DOI: 10.5281/zenodo.5599876.]
#refitem[Kuhn, Jonas. 2001. Resource sensitivity in the syntax-semantics interface: Evidence from the German split NP construction. In W. Detmar Meurers & Tibor Kiss (eds.), Constraint-based approaches to Germanic syntax (Studies in Constraint-Based Lexicalism), 177–216. Stanford: CSLI Publications.]
#refitem[Lambek, Joachim. 1958. The mathematics of sentence structure. The American Mathematical Monthly 65(3). 154–170. DOI: 10.2307/2310058.]
#refitem[Lowe, John J. 2016. Clitics: Separating syntax and prosody. Journal of Linguistics 52(2). 375–419.]
#refitem[Lowe, John J. & Joseph Lovestrand. 2020. Minimal phrase structure: A new formalized theory of phrase structure. Journal of Language Modelling 8(1). 1–51. DOI: 10.15398/jlm.v8i1.247.]
#refitem[Malouf, Robert. 1998. Mixed categories in the hierarchical lexicon. Stanford: Stanford University. (Doctoral dissertation).]
#refitem[McCawley, James D. 1968. Concerning the base component of a transformational grammar. Foundations of Language 4(3). 243–269.]
#refitem[Müller, Stefan. 2021a. Anaphoric binding. In Stefan Müller, Anne Abeillé, Robert D. Borsley & Jean-Pierre Koenig (eds.), Head-Driven Phrase Structure Grammar: The handbook (Empirically Oriented Theoretical Morphology and Syntax), 889–944. Berlin: Language Science Press. DOI: 10.5281/zenodo.5599858.]
#refitem[Müller, Stefan. 2021b. Constituent order. In Stefan Müller, Anne Abeillé, Robert D. Borsley & Jean-Pierre Koenig (eds.), Head-Driven Phrase Structure Grammar: The handbook (Empirically Oriented Theoretical Morphology and Syntax), 369–417. Berlin: Language Science Press. DOI: 10.5281/zenodo.5599836.]
#refitem[Müller, Stefan, Anne Abeillé, Robert D. Borsley & Jean-Pierre Koenig (eds.). 2021. Head-Driven Phrase Structure Grammar: The handbook (Empirically Oriented Theoretical Morphology and Syntax). Berlin: Language Science Press.]
#refitem[Müller, Stefan, Marga Reis & Frank Richter (eds.). 2019. Beiträge zur deutschen Grammatik: Gesammelte Schriften von Tilman N. Höhle. Berlin: Language Science Press.]
#refitem[Nykiel, Joanna & Jong-Bok Kim. 2021. Ellipsis. In Stefan Müller, Anne Abeillé, Robert D. Borsley & Jean-Pierre Koenig (eds.), Head-Driven Phrase Structure Grammar: The handbook (Empirically Oriented Theoretical Morphology and Syntax), 847–888. Berlin: Language Science Press. DOI: 10.5281/zenodo.5599856.]
#refitem[Patejuk, Agnieszka & Adam Przepiórkowski. 2016. Reducing grammatical functions in LFG. In Doug Arnold, Miriam Butt, Berthold Crysmann, Tracy Holloway King & Stefan Müller (eds.), Proceedings of the joint 2016 conference on Head-Driven Phrase Structure Grammar and Lexical Functional Grammar, 541–559. Stanford: CSLI Publications.]
#refitem[Pereira, Fernando & David H. D. Warren. 1983. Parsing as deduction. In Proceedings of the 21st annual meeting of the Association for Computational Linguistics, 137–144. DOI: 10.3115/981311.981338.]
#refitem[Pollard, Carl. 1997. The nature of constraint-based grammar. Linguistic Research 15. 1–18. http://isli.khu.ac.kr/journal/content/data/15/1.pdf.]
#refitem[Pollard, Carl. 1999. Strong generative capacity in HPSG. In Gert Webelhuth, Jean-Pierre Koenig & Andreas Kathol (eds.), Lexical and constructional aspects of linguistic explanation, 281–297. Stanford: CSLI Publications.]
#refitem[Pollard, Carl. 2001. Cleaning the HPSG garage: Some problems and some proposals. Unpublished manuscript, Ohio State University. http://utkl.ff.cuni.cz/~rosen/public/cp_garage.ps.]
#refitem[Pollard, Carl. 2014. Type-logical HPSG. In Gerhard Jäger, Paola Monachesi, Gerald Penn & Shuly Wintner (eds.), Proceedings of Formal Grammar 2004, 111–128. Stanford: CSLI Publications.]
#refitem[Pollard, Carl & Ivan A. Sag. 1987. Information-based syntax and semantics. Stanford: CSLI Publications.]
#refitem[Pollard, Carl & Ivan A. Sag. 1994. Head-Driven Phrase Structure Grammar. Chicago: University of Chicago Press & CSLI Publications.]
#refitem[Przepiórkowski, Adam. 2016. How not to distinguish arguments from adjuncts in LFG. In Doug Arnold, Miriam Butt, Berthold Crysmann, Tracy Holloway King & Stefan Müller (eds.), Proceedings of the joint 2016 conference on Head-Driven Phrase Structure Grammar and Lexical Functional Grammar, 560–580. Stanford: CSLI Publications.]
#refitem[Przepiórkowski, Adam & Agnieszka Patejuk. 2012. The puzzle of case agreement between numeral phrases and predicative adjectives in Polish. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’12 conference, 490–502. Stanford: CSLI Publications.]
#refitem[Pullum, Geoffrey K. 2007. The evolution of model-theoretic frameworks in linguistics. In James Rogers & Stephan Kepser (eds.), Model-theoretic syntax at 10, 1–10.]
#refitem[Pullum, Geoffrey K. 2019. What grammars are, or ought to be. In Stefan Müller & Petya Osenova (eds.), Proceedings of the 26th international conference on Head-Driven Phrase Structure Grammar, 58–79. Stanford: CSLI Publications.]
#refitem[Pullum, Geoffrey K. & Barbara C. Scholz. 2001. On the distinction between model-theoretic and generative-enumerative syntactic frameworks. In Philippe de Groote, Glyn Morrill & Christian Retoré (eds.), Logical Aspects of Computational Linguistics: 4th International Conference (Lecture Notes in Artificial Intelligence 2099), 17–43. Berlin: Springer. DOI: 10.1007/3-540-48199-0_2.]
#refitem[Reape, Mike. 1992. A formal theory of word order: A case study in West Germanic. Edinburgh: University of Edinburgh. (Doctoral dissertation).]
#refitem[Reape, Mike. 1996. Getting things in order. In Harry Bunt & Arthur van Horck (eds.), Discontinuous constituency, 209–253. Berlin: Mouton.]
#refitem[Richter, Frank. 1999. RSRL for HPSG. In Valia Kordoni (ed.), Tübingen studies in Head-Driven Phrase Structure Grammar (Arbeitspapiere des Sonderforschungsbereichs 340, Bericht Nr. 132), 74–115. Tübingen: Universität Tübingen.]
#refitem[Richter, Frank. 2004. A mathematical formalism for linguistic theories with an application in Head-Driven Phrase Structure Grammar. Tübingen: Universität Tübingen. (Doctoral dissertation).]
#refitem[Richter, Frank. 2007. Closer to the truth: A new model theory for HPSG. In James Rogers & Stephan Kepser (eds.), Model-theoretic syntax at 10, 99–108.]
#refitem[Richter, Frank. 2021. Formal background. In Stefan Müller, Anne Abeillé, Robert D. Borsley & Jean-Pierre Koenig (eds.), Head-Driven Phrase Structure Grammar: The handbook (Empirically Oriented Theoretical Morphology and Syntax), 89–124. Berlin: Language Science Press. DOI: 10.5281/zenodo.5599822.]
#refitem[Richter, Frank & Manfred Sailer. 1997. Underspecified semantics in HPSG. In Harry Bunt & Reinhard Muskens (eds.), Computing meaning (Studies in Linguistics and Philosophy), 95–112. Dordrecht: Springer. DOI: 10.1007/978-94-011-4231-1_5.]
#refitem[Richter, Frank & Manfred Sailer. 1999. LF conditions on expressions of Ty2: An HPSG analysis of negative concord in Polish. In Robert D. Borsley & Adam Przepiórkowski (eds.), Slavic in Head-Driven Phrase Structure Grammar, 247–282. Stanford: CSLI Publications.]
#refitem[Rogers, James. 1997. “Grammarless” phrase structure grammar. Linguistics and Philosophy 20. 721–746.]
#refitem[Rogers, James. 1998. A descriptive approach to language-theoretic complexity. Stanford: CSLI Publications.]
#refitem[Sag, Ivan A. 2012. Sign-Based Construction Grammar: An informal synopsis. In Hans C. Boas & Ivan A. Sag (eds.), Sign-Based Construction Grammar, 61–197. Stanford: CSLI Publications.]
#refitem[Sailer, Manfred. 2003. Combinatorial semantics and idiomatic expressions in Head-driven Phrase Structure Grammar. Tübingen: Universität Tübingen. (Doctoral dissertation).]
#refitem[Sells, Peter. 2023. LFG and Minimalism. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 1919–1965. Berlin: Language Science Press. DOI: 10.5281/zenodo.10186044.]
#refitem[Simpson, Jane. 1991. Warlpiri morpho-syntax: A lexicalist approach. Dordrecht: Kluwer Academic Publishers.]
#refitem[Snijders, Liselotte. 2015. The nature of configurationality in LFG. Oxford: University of Oxford. (D.Phil. Thesis).]
#refitem[Søgaard, Anders & Martin Lange. 2009. Polyadic dynamic logics for HPSG parsing. Journal of Logic, Language and Information 18. 159–198.]
#refitem[Varaschin, Giuseppe. 2023. LFG and Simpler Syntax. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 2029–2067. Berlin: Language Science Press. DOI: 10.5281/zenodo.10186052.]
#refitem[Wechsler, Stephen & Ash Asudeh. 2021. HPSG and Lexical Functional Grammar. In Stefan Müller, Anne Abeillé, Robert D. Borsley & Jean-Pierre Koenig (eds.), Head-Driven Phrase Structure Grammar: The handbook (Empirically Oriented Theoretical Morphology and Syntax), 1395–1446. Berlin: Language Science Press. DOI: 10.5281/zenodo.5599878.]
#refitem[Wechsler, Stephen & Larisa Zlatić. 2003. The many faces of agreement. Stanford: CSLI Publications.]
#refitem[Wedekind, Jürgen & Ronald M. Kaplan. 2020. Tractable Lexical-Functional Grammar. Computational Linguistics 46(2). 515–569. DOI: 10.1162/coli_a_00384.]
#refitem[Wescoat, Michael T. 2002. On lexical sharing. Stanford: Stanford University. (Doctoral dissertation).]
#refitem[Zaenen, Annie. 2023. Information structure. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 823–853. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185972.]
#refitem[Zaenen, Annie & Ronald M. Kaplan. 1995. Formal devices for linguistic generalizations: West Germanic word order in LFG. In Jennifer S. Cole, Georgia M. Green & Jerry L. Morgan (eds.), Linguistics and computation, 3–27. Stanford: CSLI Publications. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 215–240).]
#refitem[Zweigenbaum, Pierre. 1988. Attributive adjectives, adjuncts and cyclic f-structures in Lexical-Functional Grammar. DIAM Rapport Interne RI-58a. Paris: Departement Intelligence Artificielle et Medecine.]






