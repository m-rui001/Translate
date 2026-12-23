#import "../template.typ": *

// 与 template.typ 中的 refitem 版式一致（兼容当前 Typst 对长度参数的要求）
#let refitem(body) = block(width: 100%, above: 0pt, below: 0.42em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.3em, justify: false, leading: 0.72em)
  #set text(size: 8.9pt)
  #body
]

// 带框的共享下标（结构共享标记）
#let bi(n) = box(stroke: 0.5pt, inset: 0.25pt, outset: 0.25pt, text(size: 0.78em, str(n)))

// f-结构中的集合：把若干 f-结构横向排成 { ... , ... }
#let fset(..items) = {
  let arr = items.pos()
  let cells = ()
  for (i, it) in arr.enumerate() {
    cells.push(it)
    if i < arr.len() - 1 { cells.push([$ , $]) }
  }
  grid(
    columns: (auto,) * (cells.len() + 2),
    column-gutter: 0.22em,
    align: horizon,
    [$ \{ $], ..cells, [$ \} $],
  )
}

// 逐词对照（左对齐两行）；参数写法："原文 => 释义"
#let ig(..items) = {
  let pairs = items.pos().map(s => s.split("=>"))
  grid(
    columns: (auto,) * pairs.len(),
    column-gutter: 0.4em,
    row-gutter: 0.05em,
    align: (left + bottom, left + top),
    ..pairs.map(p => p.at(0)),
    ..pairs.map(p => text(size: 8.1pt, fill: luma(72), p.at(1))),
  )
}

// 只用于显著缩小大型 f-结构
#let fsz(body) = text(size: 8.5pt, body)

#chap(8, [并列])
#byline[阿格涅什卡·帕特尤克（Agnieszka Patejuk）]
#affil[波兰科学院；牛津大学]

#block(width: 100%, above: 0em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #set text(size: 8.4pt, fill: luma(85))
  Agnieszka Patejuk. 2023. Coordination. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 309–374. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185948.
]

#abstract[
并列是一个丰富而复杂的主题。为避免重复许多优秀教科书和参考指南中已经写过的内容，本章采取一种非标准的做法。它首先介绍 LFG 中并列的最基本内容，指出与并列相关的一致现象，然后讨论若干较少为人所知的并列现象及其在 LFG 中的处理，包括：非成分并列、异类范畴并列、异类语法功能并列以及涉及省略的并列。
]

#sec[引言]

本小节首先介绍 LFG 中并列的两个关键概念：集合与混合对象。接着基于特征分解（针对非分配属性）和依存语共享（针对属于分配属性的语法功能），简要介绍分配性这一并列的关键概念。最后，介绍单并列项一致，作为特征分解下分解一致的一种替代方案。

长期以来，f-结构使用过不同的约定。为避免可能的混淆，本章呈现的 f-结构已经过规范化处理：因此，虽然本章的 f-结构始终使用同一套约定，它们可能与原始论文中的样子不同。此外，为节省篇幅，部分 f-结构通过删除在给定语境中无关的属性（例如 spec）而得到简化。

本章的 c-结构规则使用如下约定：如果右侧的某个范畴没有标注，则假定它具有（共）中心语标注（↓=↑）。

#subsec[并列基础：集合与混合对象]

一条基本的 LFG 并列规则见 (1)，其中 XP 是范畴变量：(1) 中 XP 的每一次出现都必须替换为同一个范畴（例如 NP）。

#ex(1)[
  #align(center)[
    #grid(columns: (auto,) * 5, column-gutter: 1.1em, align: horizon,
      [XP], [$arrow.r$],
      [XP #linebreak() $arrow.b in arrow.t$],
      [Conj],
      [XP #linebreak() $arrow.b in arrow.t$],
    )
  ]
]

尽管 (1) 中的规则只能连接两个并列项，其稍作修改的版本 (2) 可以连接两个以上的并列项：XP+ 对应于 XP 的一次或多次出现。#footnote[非末位并列项之间的标点符号在 (2) 中忽略。] 此外，(2) 中的规则还包含一个可选的并列前连词（例如 both… and… 中的 both，或 either… or… 中的 either）：#footnote[尽管 (2) 会过度生成（both… and… 只能与两个并列项连用），有些说话者可以把 either… or… 用于两个以上的并列项（例如 either X, Y or Z）。]

#ex(2)[
  #align(center)[
    #grid(columns: (auto,) * 5, column-gutter: 1.1em, align: horizon,
      [XP], [$arrow.r$],
      [(PreConj) #linebreak() $ "XP"^+ $ #linebreak() $arrow.b in arrow.t$],
      [Conj],
      [XP #linebreak() $arrow.b in arrow.t$],
    )
  ]
]

尽管并列有多种模式（一个连词、连词数与并列项数相同、连词数比并列项数少一等），其基本标注是相同的：任何（前）连词都是共中心语（↓=↑；按照无标注等价于有 ↓=↑ 标注的约定，上面省略了标注），而并列项则是对应于并列结构的集合的成员（↓∈↑）。

让我们用下面简化的词汇条目来考察这些规则所生成的结构：

#ex(3)[
  #grid(columns: (auto, auto, 1fr), column-gutter: 1.8em, row-gutter: 0.35em,
    align: (left + top, left + top, left + top),
    [*John*], [N], [#box[$(arrow.t "pred") = "‘John’"$]],
    [*Mary*], [N], [#box[$(arrow.t "pred") = "‘Mary’"$]],
    [*and*], [Conj], [#box[$(arrow.t "conj") = "and"$]],
    [*both*], [PreConj], [#box[$(arrow.t "preconj") = "both"$] #linebreak() #box[$(arrow.t "conj") =\_c "and"$]],
  )
]

(4)—(5) 中的结构可以由 (1) 和 (2) 两条规则生成，而带有并列前连词的 (6)—(7) 中的结构只能由 (2) 中的规则生成。

#ex(4)[
  #ctreebox(ctree((
    [NP],
    ([NP], [John]),
    ([Conj], [and]),
    ([NP], [Mary]),
  )))
]

#ex(5)[
  #align(center)[
    #fs(
      fset(
        fs(("pred", [‘John’])),
        fs(("pred", [‘Mary’])),
      ),
      ("conj", [and]),
    )
  ]
]

#ex(6)[
  #ctreebox(ctree((
    [NP],
    ([PreConj], [both]),
    ([NP], [John]),
    ([Conj], [and]),
    ([NP], [Mary]),
  )))
]

#ex(7)[
  #align(center)[
    #fs(
      fset(
        fs(("pred", [‘John’])),
        fs(("pred", [‘Mary’])),
      ),
      ("preconj", [both]),
      ("conj", [and]),
    )
  ]
]

表示并列的 f-结构是混合对象。这是因为它们包含两类对象：一个包含各个并列项的集合（集合用花括号表示；集合元素可以横向或纵向排布），以及属于整个并列结构的属性（其中包括分别表示连词和并列前连词的属性 conj 和 preconj#footnote[有些研究使用不同的属性名，例如 coord-form 和 precoord-form。]）。

#subsec[非分配性与特征分解]

如上所述，(3) 中的词汇条目是简化的。当 f-结构中表示更多特征时，混合对象的重要性就更加清楚。因此，让我们通过添加 num（数）特征来扩展 (8) 中的词汇条目（仍然忽略其他特征）：

#ex(8)[
  #grid(columns: (auto, auto, 1fr), column-gutter: 1.8em, row-gutter: 0.35em,
    align: (left + top, left + top, left + top),
    [*John*], [N], [#box[$(arrow.t "pred") = "‘John’"$] #linebreak() #box[$(arrow.t "num") = "sg"$]],
    [*Mary*], [N], [#box[$(arrow.t "pred") = "‘Mary’"$] #linebreak() #box[$(arrow.t "num") = "sg"$]],
  )
]

如 (9) 所示#footnote[例句中的方括号标示并列及各个并列项的边界。]，尽管两个并列项都是单数，整个并列主语却是复数——因此，动词要求复数一致：

#ex(9)[
  \[\[John\] and \[Mary\]\] sing/\*sings.
]

#ex(10)[
  #grid(columns: (auto, auto, 1fr), column-gutter: 1.8em, row-gutter: 0.35em,
    align: (left + top, left + top, left + top),
    [*sing*], [V], [#box[$(arrow.t "pred") = "‘sing〈(arrow.t subj)〉’"$] #linebreak() #box[$(arrow.t "subj num") =\_c "pl"$]],
    [*sings*], [V], [#box[$(arrow.t "pred") = "‘sing〈(arrow.t subj)〉’"$] #linebreak() #box[$(arrow.t "subj num") =\_c "sg"$]],
  )
]

(11) 显示了这如何反映在 f-结构中：各个并列项是单数（其 num 值为 sg），而整个并列结构是复数（其 num 为 pl）：

#ex(11)[
  #align(center)[
    #fs(
      fset(
        fs(("pred", [‘John’]), ("num", [sg])),
        fs(("pred", [‘Mary’]), ("num", [sg])),
      ),
      ("num", [pl]),
      ("conj", [and]),
    )
  ]
]

为了得到这样的表示，等式 (↑num)=pl 必须放置在语法的某个位置。通常它会是更复杂的数特征分解规则的一部分#footnote[这类规则应当考虑连词的类型（and 与 or）。即使使用 and，数也不总是复数：my doctor and best friend 可以指一个人，也可以指两个人。]，这里为简化起见，它被放在处理 NP 并列的简化规则中，见 (12)。

#ex(12)[
  #align(center)[
    #grid(columns: (auto,) * 6, column-gutter: 0.9em, align: horizon,
      [NP], [$arrow.r$], [(PreConj)], [XP+ #linebreak() $arrow.b in arrow.t$],
      [Conj #linebreak() $arrow.b = arrow.t$ #linebreak() $(arrow.t "num") = "pl"$],
      [NP #linebreak() $arrow.b in arrow.t$],
    )
  ]
]

该等式按期望发挥作用的前提是 num 属性必须是非分配性的。这意味着这样的等式不会分配到各个并列项（否则会与其词汇条目中的 (↑num)=sg 冲突），而是作用于对应于整个并列短语的最上层 f-结构，见 (11)。

除 num（数）之外，一些典型的非分配属性（或特征）还包括 gend（性）和 pers（人称）。如上面针对 num（数）所述，这类非分配属性受特征分解制约：这类规则规定，在给定各并列项的这些属性值的情况下，整个并列短语应采用这些属性的哪个值。特征分解规则因属性而异，也可能因语言而异。更多讨论和参考文献见 Haug 2023 [本卷]。

#subsec[分配性与依存语共享]

(1)—(2) 中的规则也可以用来连接 NP 以外的范畴。例如，(13) 涉及两个句子的并列，而 (14) 涉及两个不同层级上的两次并列：上面描述过的 NP 并列（John and Mary，用更专门的规则 (12)），以及动词短语的并列（sing and walk）。

#ex(13)[
  \[\[John sings\] and \[Mary walks\]\].
]

#ex(14)[
  \[\[John\] and \[Mary\]\] \[\[sing\] and \[walk\]\].
]

在 (14) 中，并列的名词主语（John and Mary，其中部分 f-结构见 (11)）是并列动词短语（sing and walk，见 (15)）的共享依存语。

#ex(15)[
  #align(center)[
    #fs(
      fset(
        fs(("pred", [‘sing〈subj〉’])),
        fs(("pred", [‘walk〈subj〉’])),
      ),
      ("conj", [and]),
    )
  ]
]

由于语法功能是分配性的，处理像 (14) 这样带有共享依存语的例子不需要特殊规则。在 (16) 中把 subj 语法功能指派给 NP 的等式 (↑subj)=↓ 会分配到对应于 VP 的集合的每个元素上#footnote[大多数近期分析会使用 IP 代替 S、I′ 代替 VP。然而，由于这些区分并非本章的主要关注点，文献中的规则和 c-结构未作规范化。]。结果，(11) 成为 (15) 中两个并列项的主语，得到 (17)，其中涉及结构共享，用带框的下标（①）表示。

#ex(16)[
  #align(center)[
    #grid(columns: (auto,) * 4, column-gutter: 1.1em, align: horizon,
      [S], [$arrow.r$],
      [NP #linebreak() $(arrow.t "subj") = down$],
      [VP],
    )
  ]
]

#ex(17)[
  #align(center)[
    #fsz[
      #fs(
        fset(
          fs(
            ("pred", [‘sing〈#bi(1)〉’]),
            ("subj", $#bi(1) #fs(
              fset(
                fs(("pred", [‘John’]), ("num", ["sg"])),
                fs(("pred", [‘Mary’]), ("num", ["sg"])),
              ),
              ("num", ["pl"]),
              ("conj", ["and"]),
            )$),
          ),
          fs(
            ("pred", [‘walk〈#bi(1)〉’]),
            ("subj", $#bi(1)$),
          ),
        ),
        ("conj", [and]),
      )
    ]
  ]
]

#subsec[单并列项一致]

单并列项一致（single conjunct agreement, SCA）是某些语言中在并列下可用的一种替代一致策略。在 SCA 下，一致的目标（例如动词）不是按照特征分解与整个并列短语一致，而是与其一致控制者的某一个并列项一致（对动词而言通常是主语），通常是最近的并列项——这称为最近并列项一致（closest conjunct agreement, CCA）。虽然最远并列项一致（furthest conjunct agreement, FCA）也有attested，但相比 CCA 相当罕见。

(18) 是一个波兰语例子，显示分解一致（szli ‘走了’ 是阳性复数）与最近并列项一致（szła ‘走了’ 是阴性单数）的对比：

#ex(18)[
  [Polish #h(1.2em)] #ig(
    "Szli/szła => walked.3.pl.m1/3.sg.f",
    "[[Marysia] => Marysia.sg.f",
    "i => and",
    "[Janek]] => Janek.sg.m1",
  ) #linebreak()
  ‘Janek and Marysia walked.’
]

关于 SCA 的更多讨论和参考文献，见 Haug 2023 [本卷]。

#sec[非成分并列]

讨论并列时，通常讨论的是成分的并列（通常是同一范畴、对应同一语法功能的成分）。Kaplan & Maxwell (1988) 是发表于世的第一个此类并列的 LFG 分析。

Maxwell & Manning (1996) 是一部开创性的 LFG 著作，讨论非成分并列（non-constituent coordination, NCC），其中并列项不对应于成分。相反，每个并列项对应于一个成分序列（或可能是其部分），不严格要求并列项之间的平行性。Maxwell & Manning (1996: 1) 给出了以下“通常被负面地归类为非成分并列的其他常见并列情形的大杂烩”，这些情形在 Kaplan & Maxwell (1988) 的讨论范围之外，并把 (19) 标为“连词缩减”（conjunction reduction, CR），(20) 标为“右节点提升”（Right-Node Raising, RNR），(21) 标为“空缺”（Gapping），(22) 标为“省略”（Ellipsis），(23) 标为“非对称并列”（non-symmetric coordination）：

#ex(19)[
  Bill gave \[\[the girls spades\] and \[the boys recorders\]\].\
  #align(right)[(Maxwell & Manning 1996: (2a))]
]

#ex(20)[
  \[\[Bill likes\], and \[Joe is thought to like\]\] cigars from Cuba.\
  #align(right)[(Maxwell & Manning 1996: (2b))]
]

#ex(21)[
  \[\[Bill gave a rhino to Fred\], and \[Sue a camera to Marjorie\]\].\
  #align(right)[(Maxwell & Manning 1996: (2c))]
]

#ex(22)[
  \[\[Bill likes big cars\], and \[Sally does too\]\].\
  #align(right)[(Maxwell & Manning 1996: (2d))]
]

#ex(23)[
  Bill \[\[went\] and \[took the test\]\].\
  #align(right)[(Maxwell & Manning 1996: (2e))]
]

为了解释 CR 和 RNR 的实例，Maxwell & Manning (1996: 3) 提出扩展并列分析，允许“c-结构规则的部分扩展的并列”，即 VP 规则（例如下面讨论的 (26)）的部分扩展，并指出这一解决方案使得可以“保持简单而经典的并列规则：只有相同的东西才允许并列”。#footnote[它也可以用来把异类范畴并列重新分析为同类范畴并列，见第 3.1 节。]

#subsec[Maxwell & Manning (1996) 分析的基础]

让我们考虑 (24)，其中 NCC（to Mary on Wednesday and to Scott on Friday）#footnote[Wednesday 和 Friday 在树和 f-结构中分别缩写为 Wed 和 Fri。] 被共享材料环绕：左侧的主语（Fred）和主动词（lent），以及右侧的宾语（his Dubé torches）。(25) 是对应于 (24) 的树。

#ex(24)[
  Fred lent \[\[to Mary on Wednesday\] and \[to Scott on Friday\]\] his Dubé torches.
]

#ex(25)[
  #ctreebox(ctree(spread: 0.92, (
    [S],
    ([NP], [Fred]),
    ([VP],
      ([VP-x], ([V], [lent])),
      ([x-VP-w],
        ([x-VP-w],
          ([PP], [to Mary]),
          ([PP], [on Wed]),
        ),
        ([Conj], [and]),
        ([x-VP-w],
          ([PP], [to Scott]),
          ([PP], [on Fri]),
        ),
      ),
      ([w-VP], ([NP], [his Dubé torches])),
    ),
  )))\
  #align(right)[(Maxwell & Manning 1996: (15))]
]

下面的修改规则可以从 (25) 中的树读出：#footnote[虽然 Maxwell & Manning (1996) 在他们的规则中使用“and”，为保持一致这里替换成了“Conj”。]

#ex(26)[#grid(columns: (auto,) * 4, column-gutter: 1.1em, align: horizon, [VP], [$arrow.r$], [VP-x], [x-VP-w #h(0.8em) w-VP])]

#ex(27)[#grid(columns: (auto,) * 3, column-gutter: 1.1em, align: horizon, [VP-x], [$arrow.r$], [V])]

#ex(28)[#grid(columns: (auto,) * 5, column-gutter: 0.9em, align: horizon, [x-VP-w], [$arrow.r$], [x-VP-w], [Conj], [x-VP-w])]

#ex(29)[#grid(columns: (auto,) * 3, column-gutter: 1.1em, align: horizon, [x-VP-w], [$arrow.r$], [PP #h(0.8em) PP])]

#ex(30)[#grid(columns: (auto,) * 3, column-gutter: 1.1em, align: horizon, [w-VP], [$arrow.r$], [NP])]

然而，上面的规则并不完整，因为缺少 f-描写。虽然通常可以使用 (31) 中的规则，但为了处理 (24) 中的 NCC，(28)—(30) 中的规则必须加上如 (32)—(34) 所示的 f-描写标注：

#ex(31)[
  #align(center)[
    #grid(columns: (auto,) * 4, column-gutter: 1.0em, align: horizon,
      [VP], [$arrow.r$],
      [V #linebreak() #box[$(arrow.t "obj") = down$]],
      [PP #linebreak() $ (arrow.t "obl") = down $ #linebreak() $ "PP"^* $ #linebreak() $ down in (arrow.t "adj") $ #linebreak() [NP #linebreak() $(arrow.t "obj") = down$]],
    )
  ]
]

#ex(32)[
  #align(center)[
    #grid(columns: (auto,) * 4, column-gutter: 0.9em, align: horizon,
      [x-VP-w], [$arrow.r$],
      [x-VP-w #linebreak() $arrow.b in arrow.t$],
      [Conj],
      [x-VP-w #linebreak() $arrow.b in arrow.t$],
    )
  ]
]

#ex(33)[
  #align(center)[
    #grid(columns: (auto,) * 3, column-gutter: 1.0em, align: horizon,
      [x-VP-w], [$arrow.r$],
      [PP #linebreak() $(arrow.t "obl") = down$ #linebreak() [PP #linebreak() $down in (arrow.t "adj")$]],
    )
  ]
]

#ex(34)[
  #align(center)[
    #grid(columns: (auto,) * 3, column-gutter: 1.1em, align: horizon,
      [w-VP], [$arrow.r$],
      [NP #linebreak() $(arrow.t "obj") = down$],
    )
  ]
]

像 (31) 这样的“标准”规则与旨在处理 NCC 的修改规则之间有一个重要区别。在 (31) 中，后续依存语具有恰当的语法功能标注（斜格 PP 用 (↑obl)=↓，修饰语 PP 用 ↓∈(↑adj)，NP 宾语用 (↑obj)=↓），而在 (26) 中对应的 NCC 部分范畴 x-VP-w 和 w-VP 没有标注，按默认解释为共中心语标注（↓=↑）。因此，指派恰当语法功能的标注改为等价地放在 (33)（针对改写为斜格 PP 后接修饰语 PP 的 x-VP-w）和 (34)（针对改写为 NP 宾语的 w-VP）中。由于 f-描写的位置不同#footnote[以这种方式移动 f-描写，在其他一些现象的分析中至关重要，包括不同语法功能的并列（第 4 节）和空缺（第 5.3 节）。]，这些修改规则能够解释 NCC，而 (31) 中的“标准”VP 规则则不能。

为了更好地理解 Maxwell & Manning (1996) 的分析，让我们通过检查这些规则创建的部分 f-结构来考察其过程性直觉。NCC 的每个并列项用 (33) 中的规则建立其部分 f-结构：(35) 对应于第一个并列项（to Mary on Wednesday），(36) 对应于第二个（to Scott on Friday）。

#ex(35)[
  #align(center)[
    #fs(
      ("obl", fs(("pred", [‘Mary’]))),
      ("adj", fset($#fs(("pred", [‘on〈#bi(4)〉’]), ("obj", $#bi(4) #fs(("pred", [‘Wed’]))$))$)),
    )
  ]
]

#ex(36)[
  #align(center)[
    #fs(
      ("obl", fs(("pred", [‘Scott’]))),
      ("adj", fset($#fs(("pred", [‘on〈#bi(6)〉’]), ("obj", $#bi(6) #fs(("pred", [‘Fri’]))$))$)),
    )
  ]
]

接着，使用 (32) 中的并列规则把 (35) 和 (36) 作为集合元素加入。#footnote[像 (32) 这样的部分扩展的并列由 (1) 中的一般并列规则处理。]

#ex(37)[
  #align(center)[
    #fsz[
      #fs(
        fset(
          fs(
            ("obl", fs(("pred", [‘Mary’]))),
            ("adj", fset($#fs(("pred", [‘on〈#bi(4)〉’]), ("obj", $#bi(4) #fs(("pred", [‘Wed’]))$))$)),
          ),
          fs(
            ("obl", fs(("pred", [‘Scott’]))),
            ("adj", fset($#fs(("pred", [‘on〈#bi(6)〉’]), ("obj", $#bi(6) #fs(("pred", [‘Fri’]))$))$)),
          ),
        ),
        ("conj", [and]),
      )
    ]
  ]
]

接下来，(26) 中的 VP 规则把三个共中心语的部分 f-结构统一起来：(38) 对应于 VP-x；(37) 是 x-VP-w 中对应于 NCC 的集合；(39) 由 (34) 中的 w-VP 规则创建。如第 1.3 节讨论 (14) 时所述，语法功能是分配性的；pred 也是。注意，作为分配性特征与作为实例化特征是一致的：当 pred 被分配时，它在每个并列项中都被唯一实例化。#footnote[这使得能够解释多小句并列现象，例如 NCC、不同语法功能的并列（第 4.4 节）、SGF（第 5.1 节）和空缺（第 5.3 节）。] 结果，(38) 和 (39) 分配到 (37) 上，得到 (40) 中的 f-结构。

#ex(38)[
  #align(center)[#fs(("pred", [‘lend〈subj, obj, obl〉’]))]
]

#ex(39)[
  #align(center)[#fs(("obj", fs(("pred", [‘Dubé torches’]))))]
]

#ex(40)[
  #align(center)[
    #fsz[
      #fs(
        fset(
          fs(
            ("pred", [‘lend〈subj, #bi(2), #bi(3)〉’]),
            ("obj", $#bi(2) #fs(("pred", [‘Dubé torches’]))$),
            ("obl", $#bi(3) #fs(("pred", [‘Mary’]))$),
            ("adj", fset($#fs(("pred", [‘on〈#bi(4)〉’]), ("obj", $#bi(4) #fs(("pred", [‘Wed’]))$))$)),
          ),
          fs(
            ("pred", [‘lend〈subj, #bi(2), #bi(5)〉’]),
            ("obj", $#bi(2)$),
            ("obl", $#bi(5) #fs(("pred", [‘Scott’]))$),
            ("adj", fset($#fs(("pred", [‘on〈#bi(6)〉’]), ("obj", $#bi(6) #fs(("pred", [‘Fri’]))$))$)),
          ),
        ),
        ("conj", [and]),
      )
    ]
  ]
]

(40) 中缺少一个元素：共享主语（Fred），见 (25) 中的树。假设 S 的规则如 (16)，标注 (↑subj)=↓ 把 NP 主语分配到 (40) 中的部分 f-结构上，得到 (41) 中的完整 f-结构。

#ex(41)[
  #align(center)[
    #fsz[
      #fs(
        fset(
          fs(
            ("pred", [‘lend〈#bi(1), #bi(2), #bi(3)〉’]),
            ("subj", $#bi(1) #fs(("pred", [‘Fred’]))$),
            ("obj", $#bi(2) #fs(("pred", [‘Dubé torches’]))$),
            ("obl", $#bi(3) #fs(("pred", [‘Mary’]))$),
            ("adj", fset($#fs(("pred", [‘on〈#bi(4)〉’]), ("obj", $#bi(4) #fs(("pred", [‘Wed’]))$))$)),
          ),
          fs(
            ("pred", [‘lend〈#bi(1), #bi(2), #bi(5)〉’]),
            ("subj", $#bi(1)$),
            ("obj", $#bi(2)$),
            ("obl", $#bi(5) #fs(("pred", [‘Scott’]))$),
            ("adj", fset($#fs(("pred", [‘on〈#bi(6)〉’]), ("obj", $#bi(6) #fs(("pred", [‘Fri’]))$))$)),
          ),
        ),
        ("conj", [and]),
      )
    ]
  ]
]

关于 Maxwell & Manning (1996) 的 NCC 分析，需要注意的重要一点是它创建了多小句结构。#footnote[多小句结构也会在空缺（第 5.3 节）、某些不同语法功能的并列实例（第 4.4 节）以及把异类范畴并列重新分析为 NCC 时（第 3.1 节）出现。] 这意味着它等价于两个 VP 的并列，其中给定动词出现两次——在 (41) 中很清楚，对应于并列的集合包含两个小句，其中主动词 lend 具有不同的实例化。

#subsec[与动词并列的互动]

(42) 展示了一个有趣的问题：当 NCC（to Mary on Wednesday and to Sue on Friday）与动词并列共现时会出现，后者也表示为一个集合：

#ex(42)[
  John \[\[gave a book\] or \[lent a record\]\] \[\[to Mary on Wednesday\] and \[to Sue on Friday\]\].\
  #align(right)[(Maxwell & Manning 1996: (43))]
]

严格来说，(42) 比展示手头问题所需的更复杂一些：#footnote[同样的问题也出现在 (24) 的修改版本中，其动词并列很简单（gave or lent）：\
  (i) Fred \[\[gave\] or \[lent\]\] \[\[to Mary on Wednesday\] and \[to Scott on Friday\]\] his Dubé torches.] \[\[gave a book\] or \[lent a record\]\] 是 NCC 的另一个实例，这意味着需要更复杂的 c-结构规则来处理这个例子。(43) 是“标准”VP 规则，在 (44)—(48) 中被拆分为部分 VP 规则，以处理 (42) 中的 NCC。

#ex(43)[
  #align(center)[
    #grid(columns: (auto,) * 5, column-gutter: 0.85em, align: horizon,
      [VP], [$arrow.r$],
      [V #linebreak() #box[$(arrow.t "obj") = down$]],
      [NP #linebreak() #box[$(arrow.t "obj") = down$]],
      [PP #linebreak() $(arrow.t "obl") = down$ #linebreak() $ "PP"^* $ #linebreak() $ down in (arrow.t "adj") $],
    )
  ]
]

#ex(44)[#grid(columns: (auto,) * 4, column-gutter: 1.1em, align: horizon, [VP], [$arrow.r$], [VP-x], [x-VP])]

#ex(45)[
  #align(center)[
    #grid(columns: (auto,) * 4, column-gutter: 0.9em, align: horizon,
      [VP-x], [$arrow.r$],
      [VP-x #linebreak() $arrow.b in arrow.t$], [Conj],
      [VP-x #linebreak() $arrow.b in arrow.t$],
    )
  ]
]

#ex(46)[
  #align(center)[
    #grid(columns: (auto,) * 4, column-gutter: 1.1em, align: horizon,
      [VP-x], [$arrow.r$],
      [V #linebreak() $(arrow.t "obj") = down$],
      [NP],
    )
  ]
]

#ex(47)[
  #align(center)[
    #grid(columns: (auto,) * 4, column-gutter: 0.9em, align: horizon,
      [x-VP], [$arrow.r$],
      [x-VP #linebreak() $arrow.b in arrow.t$], [Conj],
      [x-VP #linebreak() $arrow.b in arrow.t$],
    )
  ]
]

#ex(48)[
  #align(center)[
    #grid(columns: (auto,) * 3, column-gutter: 1.1em, align: horizon,
      [x-VP], [$arrow.r$],
      [PP #linebreak() $(arrow.t "obl") = down$ #linebreak() $ "PP"^* $ #linebreak() $ down in (arrow.t "adj") $],
    )
  ]
]

对 (42) 的分析的过程性直觉涉及在 (44) 的 VP 规则中统一两个部分 f-结构，而它们恰好都是集合：(49) 对应于用 (45)—(46) 中的规则建立的 VP-x（gave a book or lent a record），而 (50) 对应于用 (47)—(48) 建立的 x-VP（to Mary on Wednesday and to Sue on Friday）。

#ex(49)[
  #align(center)[
    #fsz[
      #fs(
        fset(
          fs(("pred", [‘give〈subj, #bi(2), obl〉’]), ("obj", $#bi(2) #fs(("pred", [‘book’]))$)),
          fs(("pred", [‘lend〈subj, #bi(3), obl〉’]), ("obj", $#bi(3) #fs(("pred", [‘record’]))$)),
        ),
        ("conj", [or]),
      )
    ]
  ]
]

#ex(50)[
  #align(center)[
    #fsz[
      #fs(
        fset(
          fs(
            ("obl", fs(("pred", [‘Mary’]))),
            ("adj", fset($#fs(("pred", [‘on〈#bi(4)〉’]), ("obj", $#bi(4) #fs(("pred", [‘Wed’]))$))$)),
          ),
          fs(
            ("obl", fs(("pred", [‘Sue’]))),
            ("adj", fset($#fs(("pred", [‘on〈#bi(5)〉’]), ("obj", $#bi(5) #fs(("pred", [‘Fri’]))$))$)),
          ),
        ),
        ("conj", [and]),
      )
    ]
  ]
]

如第 2.1 节所讨论的，当一个集合与一个非集合 f-结构统一时，非集合 f-结构分配到集合上。Maxwell & Manning (1996) 基于例子 (42) 讨论了两个集合统一的问题#footnote[两个集合统一的问题也出现在其他并列现象中，包括不同语法功能的多小句并列（第 4.4 节）和空缺（第 5.3 节）。]，其中第一个集合包含标为 f₁（gave a book）和 f₂（lent a record）的元素，见 (49) 中的 f-结构，而第二个集合包含 f₃（to Mary on Wednesday）和 f₄（to Sue on Friday），见 (50)。

Maxwell & Manning (1996) 指出，(49) 与 (50) 统一的一个可能但不理想的结果是集合的并，得到一个包含 4 个元素的集合的 f-结构。这在 (51) 中示意性给出，相应的部分 f-结构在 (52) 中给出。

#ex(51)[
  #align(center)[$ up { f_1, f_2, f_3, f_4 } $]
]

#ex(52)[
  #align(center)[
    #scale(52%, reflow: true)[
    #fsz[
      #fs(
        fset(
          fs(("pred", [‘give〈subj, #bi(2), obl〉’]), ("obj", $#bi(2) #fs(("pred", [‘book’]))$)),
          fs(("pred", [‘lend〈subj, #bi(3), obl〉’]), ("obj", $#bi(3) #fs(("pred", [‘record’]))$)),
          fs(
            ("obl", fs(("pred", [‘Mary’]))),
            ("adj", fset($#fs(("pred", [‘on〈#bi(4)〉’]), ("obj", $#bi(4) #fs(("pred", [‘Wed’]))$))$)),
          ),
          fs(
            ("obl", fs(("pred", [‘Sue’]))),
            ("adj", fset($#fs(("pred", [‘on〈#bi(5)〉’]), ("obj", $#bi(5) #fs(("pred", [‘Fri’]))$))$)),
          ),
        ),
        ("conj", [$"or" != "and"$]),
      )
    ]
    ]
  ]
]

(52) 因三个原因而是不良构形。#footnote[即使把主语（John）的 f-结构分配到所有集合元素上，这些问题依然存在。] 第一，它是不完整的：f₁ 和 f₂ 缺少 obl（斜格）论元。第二，它是不连贯的：f₃ 和 f₄ 没有次范畴化其 obl 论元的 pred。最后，它是不一致的，因为 conj 属性值冲突：f₁ 和 f₂ 用 or 连接（(↑conj)=or），而 f₃ 和 f₄ 用 and 连接（(↑conj)=and）。统一这些 f-描写会产生冲突（≠），见 (52)。

Maxwell & Manning (1996) 解释说，期望的结果是把一个集合分配到另一个集合上，从而得到一个包含 2 个元素的集合，其中每个元素又包含 2 个元素。这有两种做法。

把第一个集合（包含 f₁、f₂）分配到第二个集合（包含 f₃、f₄）上的结果在 (53) 中示意性给出。这得到 (54) 中的部分 f-结构，其中顶层连词是 and（连接 f₃ 和 f₄），而嵌入集合中的连词是 or（连接 f₁ 和 f₂）。句子 (55) 给出了 (54) 中 f-结构的自然语言直觉（方括号中补出了主语，因为其贡献不在 (54) 中）。

#ex(53)[
  #align(center)[$ up { f_3 { f'_1, f'_2 }, f_4 { f''_1, f''_2 } } $]
]

#ex(54)[
  #align(center)[
    #fsz[
      #fs(
        fset(
          fs(
            fset(
              fs(
                ("pred", [‘give〈subj, #bi(2), #bi(3)〉’]),
                ("obj", $#bi(2) #fs(("pred", [‘book’]))$),
                ("obl", $#bi(3) #fs(("pred", [‘Mary’]))$),
                ("adj", fset($#bi(4) #fs(("pred", [‘on〈#bi(5)〉’]), ("obj", $#bi(5) #fs(("pred", [‘Wed’]))$))$)),
              ),
              fs(
                ("pred", [‘lend〈subj, #bi(9), #bi(3)〉’]),
                ("obj", $#bi(9) #fs(("pred", [‘record’]))$),
                ("obl", $#bi(3)$),
                ("adj", fset($#bi(4)$)),
              ),
            ),
            ("conj", [or]),
          ),
          fs(
            fset(
              fs(
                ("pred", [‘give〈subj, #bi(2), #bi(6)〉’]),
                ("obj", $#bi(2)$),
                ("obl", $#bi(6) #fs(("pred", [‘Sue’]))$),
                ("adj", fset($#bi(7) #fs(("pred", [‘on〈#bi(8)〉’]), ("obj", $#bi(8) #fs(("pred", [‘Fri’]))$))$)),
              ),
              fs(
                ("pred", [‘lend〈subj, #bi(9), #bi(6)〉’]),
                ("obj", $#bi(9)$),
                ("obl", $#bi(6)$),
                ("adj", fset($#bi(7)$)),
              ),
            ),
            ("conj", [or]),
          ),
        ),
        ("conj", [and]),
      )
    ]
  ]
]

#ex(55)[
  #scale(66%, reflow: true)[
  (John) \[\[gave a book or lent a record\] to Mary on Wednesday\] and \[\[gave a book or lent a record\] to Sue on Friday\].
  ]
]

相反，(56) 示意性地显示了相反的情况，即第二个集合（包含 f₃、f₄）分配到第一个集合（包含 f₁、f₂）上。这得到 (57) 中的部分 f-结构，其中顶层连词是 or（连接 f₁ 和 f₂），而嵌入集合中的连词是 and（连接 f₃ 和 f₄）。(58) 给出了 (57) 的自然语言直觉。

#ex(56)[
  #align(center)[$ up { f_1 { f'_3, f'_4 }, f_2 { f''_3, f''_4 } } $]
]

#ex(57)[
  #align(center)[
    #fsz[
      #fs(
        fset(
          fs(
            fset(
              fs(
                ("pred", [‘give〈subj, #bi(2), #bi(3)〉’]),
                ("obj", $#bi(2) #fs(("pred", [‘book’]))$),
                ("obl", $#bi(3) #fs(("pred", [‘Mary’]))$),
                ("adj", fset($#bi(4) #fs(("pred", [‘on〈#bi(5)〉’]), ("obj", $#bi(5) #fs(("pred", [‘Wed’]))$))$)),
              ),
              fs(
                ("pred", [‘give〈subj, #bi(2), #bi(6)〉’]),
                ("obj", $#bi(2)$),
                ("obl", $#bi(6) #fs(("pred", [‘Sue’]))$),
                ("adj", fset($#bi(7) #fs(("pred", [‘on〈#bi(8)〉’]), ("obj", $#bi(8) #fs(("pred", [‘Fri’]))$))$)),
              ),
            ),
            ("conj", [and]),
          ),
          fs(
            fset(
              fs(
                ("pred", [‘lend〈subj, #bi(9), #bi(3)〉’]),
                ("obj", $#bi(9) #fs(("pred", [‘record’]))$),
                ("obl", $#bi(3)$),
                ("adj", fset($#bi(4)$)),
              ),
              fs(
                ("pred", [‘lend〈subj, #bi(9), #bi(6)〉’]),
                ("obj", $#bi(9)$),
                ("obl", $#bi(6)$),
                ("adj", fset($#bi(7)$)),
              ),
            ),
            ("conj", [and]),
          ),
        ),
        ("conj", [or]),
      )
    ]
  ]
]

#ex(58)[
  #scale(66%, reflow: true)[
  (John) \[gave a book \[to Mary on Wednesday and to Sue on Friday\]\] or \[lent a record \[to Mary on Wednesday and to Sue on Friday\]\].
  ]
]

如上所示，由于把一个集合分配到另一个集合上有两种方式，(42) 有两种可能的解释，取决于析取的范围是窄的（(53)—(54)）还是宽的（(56)—(57)）。虽然这可能不那么显而易见，但这两种解释在真值条件上有显著差异。

在 (54) 中析取取窄域，每位女性（Mary、Sue）被给了一本书或被借了一张唱片；而在 (57) 中析取取宽域，两位女性（Mary 和 Sue）都被给了一本书或被借了一张唱片。这就是为什么 (57) 可以称为对称解读——如果 Mary 被给了一本书，那么 Sue 也被给了一本书（反之亦然）；被借一张唱片也是如此。相反，(54) 不要求这种对称性：当 Mary（而非 Sue）被给了一本书而且 Sue（而非 Mary）被借了一张唱片（或相反情况）时，这种解读为真。虽然当 (57) 为真时 (54) 在所有情况下都为真，但反过来不成立：存在 (54) 为真而 (57) 不为真的场景。

尽管语法对 (42) 产生了上面讨论的两种解，但对于哪一种更自然存在不同看法。正如 Maxwell & Manning (1996: 13) 所报告的：“Blevins (1994) 论证说，析取的宽域解读是最自然的解释，但我们倾向于相反的看法”。

#sec[异类范畴并列]

虽然有人声称并列只能连接相同范畴（Chomsky (1957: 36), Williams (1981)；更晚近的 Bruening & Al Khalaf (2020)），但许多工作挑战了这种主张，表明并不存在这样的要求（Peterson (1981), Sag et al. (1985), Bayer (1996)；更晚近的 Patejuk & Przepiórkowski (2023)）。

讨论异类范畴并列时，经常使用以下例子：

#ex(59)[Pat is \[\[a Republican\] and \[proud of it\]\]. #h(1fr) (Sag et al. 1985: 117, (2b))]

#ex(60)[Pat is \[either \[stupid\] or \[a liar\]\]. #h(1fr) (Sag et al. 1985: 117, (2a))]

#ex(61)[Pat has become \[\[a banker\] and \[very conservative\]\]. #h(1fr) (Sag et al. 1985: 118, (3a))]

#ex(62)[I consider John \[\[stupid\] and \[a fool\]\]. #h(1fr) (Peterson 1981: (35))]

#ex(63)[I consider that \[\[a rude remark\] and \[in very bad taste\]\]. #h(1fr) (Sag et al. 1985: 118, (3b))]

#ex(64)[We walked \[\[slowly\] and \[with great care\]\]. #h(1fr) (Sag et al. 1985: 140, (57))]

除 (64)（修饰语并列的一个例子）外，上述所有例子都涉及表语补足语。修饰语和表语补足语是异类范畴并列文献中讨论的两种最流行的例子类型。

也有例子是异类范畴并列对应于非表语论元。正如 Patejuk & Przepiórkowski (2023) 基于下面的例子所讨论的，有些谓词要求一个按语义而非句法范畴定义的论元：表达位置（reside）、方式（treat）、持续时间（last）等。这样的短语也可以充当修饰语：(64) 就是方式修饰语的一个例子。

#ex(65)[\[\[That place\] and \[behind these shops\]\] are where many families reside.]

#ex(66)[Do you treat the four museums \[\[individually\] or \[as a collective\]\]?]

#ex(67)[Immunity may last \[\[10 years\] or \[longer\]\]]

也有并非按语义定义的非表语论元。(68) 是在异类范畴并列语境中经常引用的一个著名例子。

#ex(68)[You can depend on \[\[my assistant\] and \[that he will be on time\]\]. #h(1fr) (Sag et al. 1985: 165, (124b))]

然而，(68) 是有争议/成问题的，因为它涉及次范畴化违背。虽然较靠近中心语的并列项遵守其子范畴化要求（(69)），另一个并列项则没有，见 (70)——无论是作为介词 on 的补足语，还是作为动词的直接补足语：

#ex(69)[You can depend on my assistant.]

#ex(70)[\*You can depend (on) that he will be on time.]

通常期望每个并列项都满足其所依附的动词的次范畴化要求——Sag et al. (1985) 的另外两个著名例子就是如此：

#ex(71)[Pat remembered \[\[the appointment\] and \[that it was important to be on time\]\]. #h(1fr) (Sag et al. 1985: 165, (123a))]

#ex(72)[\[\[That Himmler appointed Heydrich\] and \[the implications thereof\]\] frightened many observers. #h(1fr) (Sag et al. 1985: 165, (123b))]

本节其余部分聚焦于满足这一约束的例子，因此不会涉及像 (68) 这样的次范畴化违背。

#subsec[异类范畴并列还是省略]

处理异类范畴并列现象的一种方式是假定涉及省略，从而被并列的不是异类范畴，而是同类的更大范畴：例如两个（或更多）S、CP 或 VP 之类的范畴——其中一个并列项（通常是第二个）中的动词被省略。

Maxwell & Manning (1996: 3) 指出，他们为非成分并列（NCC，第 2 节讨论）提出的解决方案可以用来避免像 John is a republican and proud of it 中的异类范畴并列，办法是“并列部分 VP，而不是试图并列一个 NP 和一个 AP”，见 (73)—(74) 中的结构。#footnote[在下面的 f-结构中一致地省略 of it 的贡献。]

#ex(73)[
  #ctreebox(ctree((
    [S],
    ([NP], [John]),
    ([VP],
      ([VP-x], ([V], [is])),
      ([x-VP],
        ([x-VP], ([NP], [a republican])),
        ([Conj], [and]),
        ([x-VP], ([AP], [proud of it])),
      ),
    ),
  )))\
  #align(right)[(Maxwell & Manning 1996: (14))]
]

#ex(74)[
  #align(center)[
    #fsz[
      #fs(
        fset(
          fs(
            ("pred", [‘be〈#bi(2)〉#bi(1)’]),
            ("subj", $#bi(1) #fs(("pred", [‘John’]))$),
            ("xcomp", $#bi(2) #fs(("pred", [‘republican〈#bi(1)〉’]), ("subj", $#bi(1)$))$),
          ),
          fs(
            ("pred", [‘be〈#bi(3)〉#bi(1)’]),
            ("subj", $#bi(1)$),
            ("xcomp", $#bi(3) #fs(("pred", [‘proud〈#bi(1)〉’]), ("subj", $#bi(1)$))$),
          ),
        ),
        ("conj", [and]),
      )
    ]
  ]
]

如第 2 节所解释的，这样的分析产生多小句 f-结构，如 (74) 所示。

虽然把异类范畴并列重新分析为更大范畴的同类范畴并列在某些情况下似乎是可能的，但也存在会产生不理想后果（例如具有不同解读）的情形。正如 Dalrymple (2017) 所观察到的，带有 simultaneously、alternately 之类修饰语的例子，其解读取决于涉及的是异类范畴并列（见 (75) 和 (77) 中的括号结构），还是“基于省略”的#footnote[这包括 Maxwell & Manning (1996) 提出的 NCC 重新分析。]分析（分别比较 (76) 和 (78)）：

#ex(75)[Fred is simultaneously \[\[a professor\] and \[ashamed of his work\]\]. #h(1fr) (Dalrymple 2017: (16a))]

#ex(76)[Fred \[\[is simultaneously a professor\] and \[is simultaneously ashamed of his work\]\]. #h(1fr) (Dalrymple 2017: (16b))]

#ex(77)[Fred is alternately \[\[in a good mood\] and \[suicidal\]\]. #h(1fr) (Dalrymple 2017: (17a))]

#ex(78)[Fred \[\[is alternately in a good mood\] and \[is alternately suicidal\]\]. #h(1fr) (Dalrymple 2017: (17b))]

就 John is a republican and proud of it 而言，无论该字符串被分析为异类范畴并列（得到一个单小句结构，其中表语补足语对应于 NP 与 AP 的异类范畴并列，见 (79)）还是 VP 的同类范畴并列（如 (74) 所示，等价于多小句的 John \[\[is a republican\] and \[is proud of it\]\]），真值条件都是相同的。

#ex(79)[
  #align(center)[
    #fsz[
      #fs(
        ("pred", [‘be〈#bi(2)〉#bi(1)’]),
        ("subj", $#bi(1) #fs(("pred", [‘John’]))$),
        ("xcomp", $#bi(2) #fs(
          fset(
            fs(("pred", [‘republican〈#bi(1)〉’]), ("subj", $#bi(1)$)),
            fs(("pred", [‘proud〈#bi(1)〉’]), ("subj", $#bi(1)$)),
          ),
          ("conj", ["and"]),
        )$),
      )
    ]
  ]
]

然而，当涉及否定时，就有明显差异。考虑字符串 John is not a republican and proud of it。在 Maxwell & Manning (1996) 提出的异类范畴并列的 NCC 重新分析下，这个句子涉及两个否定 VP 的并列——这对应于 (80)，涉及两个否定谓词的合取，示意性地显示在 (81) 中。

#ex(80)[John \[\[is not a republican\] and \[is not proud of it\]\].]

#ex(81)[#align(center)[$ not A and not B $]]

相反，在涉及真正的异类范畴并列的分析下，如 (82) 所示，其语义示意性地显示在 (83) 中，涉及一个合取的否定——根据德摩根律，这等价于否定的析取。

#ex(82)[John is not \[\[a republican\] and \[proud of it\]\].]

#ex(83)[#align(center)[$ not [A and B] equiv [not A or not B] $]]

因此，对字符串 John is not a republican and proud of it 的两种分析具有不同意义。在 (80) 中的 NCC 分析下，它只能表示（它只有一个为真的解读）：John 不是共和党人，他对此不自豪（[¬A ∧ ¬B]）。除这一解读外，在 (82) 中的异类范畴并列分析下还有以下两种解读：John 是共和党人，他对此不自豪（[A ∧ ¬B]）；John 不是共和党人，他对此自豪（[¬A ∧ B]）。尽管这两种是此字符串的可能解读，但它们在 NCC 分析下都不可得。

类似的问题也出现在像 (64) 这样带有修饰语的例子中。当存在否定时（We did not walk slowly and with great care），不同分析也具有不同意义。虽然 (84) 中的 NCC 具有 (81) 中的意义，只有一个解读（他没有慢慢地走，他没有带着极大的小心走），而 (85) 中的异类范畴并列具有 (83) 中的意义，其中还有两种解读可能（他慢慢地走了，他没有带着极大的小心走；他没有慢慢地走，他带着极大的小心走了）。

#ex(84)[We \[\[did not walk slowly\] and \[did not walk with great care\]\].]

#ex(85)[We did not walk \[\[slowly\] and \[with great care\]\].]

如上所示，尽管异类范畴并列的某些例子可以重新分析为连词缩减而不产生不理想的副作用（例如扭曲的、糟糕的语义），但并非所有异类范畴并列的实例都能（用为 NCC 设计的分析）重新分析为连词缩减。因此，让我们继续讨论如何在 LFG 中处理真正的异类范畴并列。

#subsec[范畴与 c-结构标签]

一旦放弃“并列只能连接对应同一范畴的元素”这一错误假定，下面这个问题立刻出现：当异类范畴并列时，整个并列短语的范畴是什么？长期以来，对这个问题有过各种回答——下面逐一讨论。

Peterson (2004) 提出异类范畴并列的范畴与第一个并列项的范畴相同，如 (86) 中的规则：#footnote[虽然 Peterson (2004) 用 C 范畴表示连词，但 (86) 中替换成了 Conj，以保持一致并避免可能的混淆（C 通常用于标补语化成分）。]

#ex(86)[
  #align(center)[
    #grid(columns: (auto,) * 5, column-gutter: 1.0em, align: horizon,
      [X], [$arrow.r$],
      [X #linebreak() $arrow.b in arrow.t$],
      [Conj],
      [X #linebreak() $arrow.b in arrow.t$],
    )
  ]\
  #align(right)[(Peterson 2004: (20))]
]

正如 Dalrymple (2017: 38) 所指出的：“这一分析作出了错误的预测：异类范畴并列结构的分布与第一个并列项的范畴的分布相匹配。”#footnote[正如 Bruening & Al Khalaf (2020) 所注意到的，Peterson (2004) 聚焦于并列短语位于选择词之后的情形，因此第一个并列项最靠近选择词。然而，也有并列位于选择词之前的情形（见 (72)），此时第一个并列项距离选择词最远（而非最近）。虽然可以通过假定最靠近选择词的并列项对应于顶层范畴来解决这个问题，但 Dalrymple (2017) 提出的论点仍然成立。]

Peterson (2004) 使异类范畴并列成为向心性的，即顶层范畴与其中一个并列项相同；而 Patejuk (2015) 则提出为异类范畴并列使用一个特殊范畴（XP 或 UP），使其成为离心的：(87) 中的规则使用 YP 和 ZP 作为不同范畴的变量。

#ex(87)[
  #align(center)[
    #grid(columns: (auto,) * 5, column-gutter: 1.0em, align: horizon,
      [XP], [$arrow.r$],
      [YP #linebreak() $arrow.b in arrow.t$],
      [Conj],
      [ZP #linebreak() $arrow.b in arrow.t$],
    )
  ]\
  #align(right)[(Patejuk 2015: (4.8))]
]

这一提议通过使用 f-结构中的分配性 cat 属性得到补充，从而可以在这个表征层级上施加范畴约束——而不是使用 CAT 谓词（见第 3.5.1 节）和 c-结构标签。在 Patejuk (2015) 的分析下，(88) 中的 f-结构对应于 John is a republican and proud (of it)。

#ex(88)[
  #align(center)[
    #fsz[
      #fs(
        ("pred", [‘be〈#bi(2)〉#bi(1)’]),
        ("subj", $#bi(1) #fs(("pred", [‘John’]))$),
        ("xcomp", $#bi(2) #fs(
          fset(
            fs(("pred", [‘republican〈#bi(1)〉’]), ("subj", $#bi(1)$), ("cat", ["n"])),
            fs(("pred", [‘proud〈#bi(1)〉’]), ("subj", $#bi(1)$), ("cat", ["adj"])),
          ),
          ("conj", ["and"]),
        )$),
      )
    ]
  ]
]

根据 Dalrymple (2017: 38)：“该提议不允许施加此前表明必要的范畴要求的可能性……因为在这种观点下，所有异类范畴并列都具有同一范畴。它也使得难以强制执行范畴—功能关联以及控制不同范畴短语的分布，因为异类范畴并列结构的范畴与并列项的范畴之间没有关系。”这一批评只在 c-结构方面成立（即使用作用于 c-结构标签的 CAT 谓词时；见第 3.5.1 节）。在 Patejuk (2015) 的提议下，Dalrymple (2017) 讨论的范畴约束使用 cat 属性在 f-结构层级施加。如 (88) 所示，对应于 xcomp 语法功能的并列项具有不同范畴：名词 republican 的 cat 值为 n，形容词 proud 的 cat 值为 adj。

Dalrymple (2017) 提供了一个新颖的、基于特征的方案来选择异类范畴并列的 c-结构标签。虽然它在概念上与 Sag et al. (1985) 的提议相似，但不涉及有争议的特征分解（对特征分解的广泛批评见 Bayer (1996)），因为特征直接对应于基本句法范畴，见 (89)：

#ex(89)[
  #grid(columns: (auto, auto), column-gutter: 1.6em, row-gutter: 0.32em, align: (left + top, left + top),
    [Abbreviation], [Feature matrix],
    [N], [\[n +, v −, p −, adj −, adv −\]],
    [V], [\[n −, v +, p −, adj −, adv −\]],
    [P], [\[n −, v −, p +, adj −, adv −\]],
    [Adj], [\[n −, v −, p −, adj +, adv −\]],
    [Adv], [\[n −, v −, p −, adj −, adv +\]],
  )\
  #align(right)[(Dalrymple 2017: (43))]
]

这些特征矩阵对应于词汇范畴。并列短语的范畴以不同方式确定（Dalrymple 2017: 48）：“如果存在某个并列项对某范畴特征取值为 +，则并列短语的范畴对该范畴特征取值为 +。”这使得可以对异类范畴并列给出简单而优雅的解释：(90) 中的 c-结构对应于 a Republican and proud of it，其中异类范畴并列的标签是 \[n +, adj +\]。

#ex(90)[
  #ctreebox(ctree(spread: 0.95, (
    [\[n +, adj +\]],
    ([\[n +, v −, p −, adj −, adv −\]], [a Republican]),
    [and],
    ([\[n −, v −, p −, adj +, adv −\]], [proud of it]),
  )))\
  #align(right)[(Przepiórkowski & Patejuk 2021: (5))]
]

然而，正如 Przepiórkowski & Patejuk (2021: 208, 脚注 4) 所指出的，在这种并列分析下，同类范畴并列的范畴与其并列项的范畴不同。例如，在 NP 并列的情况下，所有 NP 并列项的范畴都是 \[n +, v −, p −, adj −, adv −\]，而并列 NP 的范畴是 \[n +\]。

另外，Dalrymple (2017) 没有讨论像 CP（补足语化短语）或 InfP（不定式短语）这样的功能范畴在此方案下如何区分，而这对于异类范畴并列（例如 CP 和 NP、CP 和 PP 等）是相关的。

Przepiórkowski & Patejuk (2021) 为异类范畴并列的范畴问题提供了另一种解决方案。Dalrymple (2017) 提出的分析局限于范畴，而异类范畴并列的某些实例需要额外约束，例如适当的格、补足语化成分或介词形式（见第 3.5.2 节）。因此，为了解释异类范畴并列，仅用内置的 CAT 谓词陈述范畴约束是不够的（见第 3.5.1 节）。Przepiórkowski & Patejuk (2021) 提出完全移除 c-结构标签（这在形式上等价于只有一个标签），转而使用 f-结构中的 cat 属性来施范畴限制（如 Patejuk (2015)）。作为一个例子，Przepiórkowski & Patejuk (2021) 提出用 (91) 中的规则替代 (92) 中的规则：

#ex(91)[
  #align(center)[
    #grid(columns: (auto,) * 4, column-gutter: 1.0em, align: horizon,
      [•], [$arrow.r$],
      [• #linebreak() $(down "cat") =\_c "P"$ #linebreak() $up = down$],
      [• #linebreak() $(down "cat") in_c { "P", "N" }$ #linebreak() $(up "obj") = down$],
    )
  ]\
  #align(right)[(Przepiórkowski & Patejuk 2021: (35))]
]

#ex(92)[
  #align(center)[
    #grid(columns: (auto,) * 4, column-gutter: 1.0em, align: horizon,
      [P′], [$arrow.r$],
      [P #linebreak() $up = down$],
      [{NP|PP} #linebreak() $(up "obj") = down$],
    )
  ]\
  #align(right)[(Przepiórkowski & Patejuk 2021: (32))]
]

在这一提议下，与 Patejuk (2015) 一样，所有约束（与范畴以及其他特征如格、补足语化成分或介词形式等相关）都在 f-结构中施加。#footnote[虽然 Patejuk (2015) 用复杂的路径外约束（off-path constraints）形式化析取约束，但 Przepiórkowski & Patejuk (2021) 提出重用局部变量记法，从而得到更简单、更易读的约束——见第 3.5.2 节的讨论。] 然而，与 Patejuk (2015) 不同，异类范畴并列不需要任意的 c-结构标签（如 XP 或 UP），这一点曾在 Dalrymple (2017) 中受到批评。

总之，本小节介绍了选择对应于异类范畴并列的顶层范畴这一问题的不同方法。

#subsec[范畴与语法功能]

由于在 f-描写中施加约束依赖于语法功能来识别要约束的元素，于是出现一个关键问题：当并列异类范畴时，哪个语法功能是恰当的。

回答这个问题可能并不简单，部分原因是即使在并列之外，恰当语法功能的选择也可能有争议。虽然 LFG 把语法功能视为理论的原始概念，独立于 c-结构中的位置和/或 c-结构范畴，但对某些语法功能一直存在一些讨论和争议。讨论和参考文献见 Belyaev 2023 [本卷]。

大概争议最少的（尽管并非没有争议）语法功能包括 subj（主语）和 obj（宾语）。不过，对 obj 有不同的定义：有些人（例如 Patejuk (2015)）选择把它定义为经历被动化时变为 subj 的语法功能，而另一些人（例如 Börjars & Vincent (2008)）不认为这是必要条件。

关于补足语小句有过大量争论。Dalrymple & Lødrup (2000) 论证说，不同语言中补足语小句可能适用不同的语法功能，他们考虑 obj（宾语）和 comp（（非宾语）封闭补足语小句），并提出区分二者的标准。相反，Alsina et al. (2005) 论证应去掉 comp，对非宾语补足语小句改用 obl（斜格）（以及其他论元类型）。此外，Alsina et al. (2005) 建议也有可能去掉 xcomp（开放补足语小句）。

基于波兰语和英语的数据，Patejuk & Przepiórkowski (2014a) 论证说，用 xcomp 处理开放（受控）补足语小句可能有问题，因为可以把不定式短语（开放的、受控的）与封闭的（不需要控制的）非表语名词性成分并列：

#ex(93)[
  [Polish #h(1.2em)] #ig(
    "Chcę => want",
    "[[pić] => drink.inf",
    "i => and",
    "[papierosa]] => cigarette.acc",
  ) #linebreak()
  ‘I want to drink and a cigarette.’\
  #align(right)[(Patejuk & Przepiórkowski 2014a: (1))]
]

#ex(94)[
  My uncle said to hell with that and taught me \[\[karate\], and \[to fire weapons\]\].\
  #align(right)[(Patejuk & Przepiórkowski 2014a: (27))]
]

Patejuk & Przepiórkowski (2014a) 论证说，这类例子为去掉 xcomp 提供了独立动机：虽然 xcomp 适合受控的不定式并列项（其主语与主句主语结构共享），但不适合不受控且没有主语的名词性并列项。

Patejuk & Przepiórkowski (2014a) 提出了一个以异类范畴并列为基础的分析，选择 obj 作为对应于 (93) 中并列的语法功能。#footnote[如果可以被被动化是 obj 的定义性特征，那么波兰语中这个论元应当是 obl。] 这一分析的一个重要新特点是可以对选定的并列项建立控制。这是通过 controller 属性实现的（详细讨论见第 3.5.2 节），如 (95) 所示#footnote[此 f-结构中添加了 conj 属性。]，它对应于 (93)。

#ex(95)[
  #align(center)[
    #fsz[
      #fs(
        ("pred", [‘want〈#bi(1), #bi(2)〉’]),
        ("subj", $#bi(1) #fs(("pred", [‘I’]))$),
        ("obj", $#bi(2) #fs(
          fset(
            fs(("pred", [‘drink〈#bi(1)〉’]), ("subj", $#bi(1)$), ("controller", $#bi(1)$)),
            fs(("pred", [‘cigarette’]), ("case", ["acc"]), ("controller", $#bi(1)$)),
          ),
          ("conj", ["and"]),
        )$),
      )
    ]
  ]\
  #align(right)[(Patejuk & Przepiórkowski 2014a: (26))]
]

在 Alsina et al. (2005) 和 Patejuk & Przepiórkowski (2014a) 的提议基础上，Patejuk & Przepiórkowski (2016) 重新审视了 LFG 中的语法功能库，提供了去掉 comp 和 xcomp 的额外论证。他们表明，可以把通常对应于开放补足语和封闭补足语的范畴并列起来（这再次导致对选定并列项的控制问题）。

虽然 Patejuk & Przepiórkowski (2016) 聚焦于论元的讨论，对附加语也可以作类似的观察，其中通常也作类似区分，把附加语分成封闭的、不受控的（adj）和开放的、受控的（xadj）。在 (96)—(98) 的波兰语例子中，第一个并列项通常会被归类为封闭的（adj），而第二个并列项是开放的（xadj）。为了解释这样的并列，应当为这些依存语确定一个共同的语法功能：#footnote[在波兰语中，动词与其主语一致（主语可能是隐含的，如 (96)—(98)），而表语形容词与其控制者一致（控制者也可能隐含，如 (97)—(98)）。]

#ex(96)[
  [Polish #h(1.2em)] #ig(
    "Wychodziliśmy => left.1.pl.m1",
    "[[szybko] => quickly",
    "i => and",
    "[unikając => avoiding",
    "spojrzeń => gazes",
    "innych]] => others",
  ) #linebreak()
  ‘We were leaving quickly and avoiding peoples’ gazes.’
]

#ex(97)[
  [Polish #h(1.2em)] #ig(
    "Przyjechaliśmy => returned.1.pl.m1",
    "do => to",
    "Kotoru => Kotor",
    "[[dosyć] => pretty",
    "[późno] => late",
    "i => and",
    "[głodni => hungry.nom.pl.m1",
    "jak => like",
    "wilki]]… => wolves",
  ) #linebreak()
  ‘We returned to Kotor pretty late and hungry as wolves…’\
  #align(right)[(Google)]
]

#ex(98)[
  [Polish #h(1.2em)] #ig(
    "Gdy => when",
    "[[niechętnie] => reluctantly",
    "i => and",
    "[zażenowany]] => embarrassed.nom.sg.m1",
    "wchodził => entered.3.sg.m1",
    "za => after",
    "Nirą => Nira",
  ) #linebreak()
  ‘When, reluctantly and hungry, he entered following Nira…’\
  #align(right)[(NKJP)#footnote[NKJP 是波兰语国家语料库（Przepiórkowski et al. (2011, 2012)；http://nkjp.pl）。]]
]

这一观察与 Patejuk & Przepiórkowski (2016: 549) 的一般提议一致，他们得出结论：LFG 中的语法功能库可以限制为仅仅三个：subj（主语）、obj（宾语，定义为可以被被动化的项）以及 obl（斜格），后者充当“其他情形”语法功能：“所有其他依存语，包括附加语，都可以称为斜格，如 Alsina (1996) 那样。”对斜格的选定并列项的控制将按与 (95) 相同的方式处理。

Kaplan (2017) 提出，(99) 这样在 Patejuk & Przepiórkowski (2016) 中被分析为异类范畴并列的例子（见 f-结构 (100)），可以改为分析为非成分并列（NCC，Maxwell & Manning (1996)；见第 2 节和第 3.1 节），比较 f-结构 (101)。#footnote[(100)—(101) 中忽略 comfortable 的贡献。]

#ex(99)[The majority want \[\[peace\] and \[to live a comfortable life\]\]. #h(1fr) (Patejuk & Przepiórkowski 2016: (9))]

#ex(100)[
  #align(center)[
    #fsz[
      #fs(
        ("pred", [‘want〈#bi(1), #bi(2)〉’]),
        ("subj", $#bi(1) #fs(("pred", [‘majority’]))$),
        ("obj", $#bi(2) #fs(
          fset(
            fs(("pred", [‘peace’]), ("controller", $#bi(1)$)),
            fs(
              ("pred", [‘live〈#bi(1), #bi(3)〉’]),
              ("subj", $#bi(1)$),
              ("obj", $#bi(3) #fs(("pred", [‘life’]))$),
              ("controller", $#bi(1)$),
            ),
          ),
          ("conj", ["and"]),
        )$),
      )
    ]
  ]
]

#ex(101)[
  #align(center)[
    #fsz[
      #fs(
        fset(
          fs(
            ("pred", [‘want〈#bi(1), #bi(2)〉’]),
            ("subj", $#bi(1) #fs(("pred", [‘majority’]))$),
            ("obj", $#bi(2) #fs(("pred", [‘peace’]))$),
          ),
          fs(
            ("pred", [‘want〈#bi(1), #bi(3)〉’]),
            ("subj", $#bi(1)$),
            ("xcomp", $#bi(3) #fs(
              ("pred", [‘live〈#bi(1), #bi(4)〉’]),
              ("subj", $#bi(1)$),
              ("obj", $#bi(4) #fs(("pred", [‘life’]))$),
            )$),
          ),
        ),
        ("conj", [and]),
      )
    ]
  ]\
  #align(right)[(Kaplan 2017: (29))]
]

(100) 涉及谓词 want 的一个实例带并列宾语，而 (101) 中的 NCC 策略涉及同类更大范畴（VP）的并列，导致多小句分析：谓词 want 有两个实例，各带不同的非并列补足语（obj 与 xcomp）。

Kaplan (2017: 138) 解释说，通常 (102) 中的词汇条目不能产生 (101) 中的 f-结构，因为“LFG 中的析取通常具有宽域。因此要么 obj 框架要么 xcomp 框架会被分配到并列集合的两个元素上，而每种情况下其中一个元素都会通不过完整性/连贯性检验。”

#ex(102)[
  #grid(columns: (auto, 1fr), column-gutter: 1.6em, align: (left + top, left + top),
    [*want*],
    [#box[$(arrow.t "pred") = "‘want〈subj, obj〉’"$] #linebreak()
     $or$ #box[$(arrow.t "pred") = "‘want〈subj, xcomp〉’"$] #linebreak()
     #box[$(arrow.t "xcomp subj") = (arrow.t "subj")$]],
  )\
  #align(right)[(Kaplan 2017: (24))]
]

Kaplan (2017) 为这个问题提供了两种解决方案。第一种是使用 (103) 中的词汇条目，它对语法功能（obj 或 xcomp）使用功能不确定性，并加上一个附加到 xcomp 上的路径外约束来建立主语控制关系：

#ex(103)[
  #grid(columns: (auto, 1fr), column-gutter: 1.6em, align: (left + top, left + top),
    [*want*],
    [#box[$(arrow.t "pred") = "‘want〈subj, { obj | xcomp " (arrow.r "subj") " = " (arrow.l "subj") " }〉’"$]],
  )\
  #align(right)[(Kaplan 2017: (28))]
]

(103) 有两个潜在挑战：它建设性地使用功能不确定性（pred 中对语法功能的析取），并且建设性地使用路径外约束（引入一个定义性控制等式）。然而，正如 Patejuk & Przepiórkowski (2014a) 所提到的，虽然路径外约束在 XLE（Crouch et al. 2011）——实现 LFG 语法的原生平台——中是非建设性的，但在理论分析中不必如此（他们指出 Bresnan et al. (2016)、Dalrymple et al. (2019) 的著作初稿允许建设性的路径外约束）。

Kaplan (2017: 138, 脚注 9) 提出的第二种解决方案是引入一个新的内置模板 distrib（见第 3.5.2 节对 (134) 的讨论），它使得可以“把 want 的析取条目 [(102)] 声明为窄域分配属性”。

Kaplan (2017) 提出的两种方案都使得可以把异类范畴并列的简单情形重新分析为 NCC（基于 Maxwell & Manning (1996)），尽管不要求语法功能严格同一（因为不同并列项可以使用不同词汇条目）。然而，这些方案带有与 NCC 相同的问题：无法处理更复杂的异类情形（涉及否定或修饰语，见第 3.1 节的讨论）。假定异类范畴并列的分析则没有这些问题。

#subsec[表语补足语与分词的并列]

在早期 LFG 工作（Bresnan 1982, Kaplan & Bresnan 1982）中，助动词 be 被分析为提升动词。(104) 中的 f-结构#footnote[原始 f-结构（Joan Bresnan 私下通信）中的两处错误在 (104) 中得到纠正：在 be 的 pred 中加入非语义 subj；使 be 的 subj 与 worship 的 subj 结构共享。] 对应于句子 The elephant was worshipped by the child，其中涉及被动语态：be 是主动词（拥有 pred 属性，其值为 be），带一个提升主语和一个对应于被动词汇动词的动词补足语（vcomp）。

#ex(104)[
  #align(center)[
    #fs(
      ("pred", [‘be〈#bi(2)〉#bi(1)’]),
      ("subj", $#bi(1) #fs(("pred", [‘elephant’]))$),
      ("vcomp", $#bi(2) #fs(
        ("pred", [‘worship〈#bi(1), #bi(3)〉’]),
        ("subj", $#bi(1)$),
        ("oblag", $#bi(3) #fs(("pred", [‘child’]))$),
      )$),
      ("tense", [past]),
    )
  ]\
  #align(right)[(Bresnan 1982: 图 1.4b)]
]

早期 LFG 对进行构式的分析非常相似。Kaplan & Bresnan (1982) 用 (105)—(106) 中现在分词 handing 和助动词 is 的词汇条目分析句子 A girl is handing the baby a toy。#footnote[(106) 中的词汇条目的 pred 值已修改，以包含非语义 subj。] 这些会产生 (107) 中（简化的）f-结构，其中助动词是主动词（注意其 pred 值是 prog，不同于被动式 (104) 中那样），带一个提升主语和一个对应于词汇动词的动词补足语（vcomp）。

#ex(105)[
  #grid(columns: (auto, auto, 1fr), column-gutter: 1.6em, align: (left + top, left + top, left + top),
    [*handing*], [V],
    [#box[$(arrow.t "pred") = "‘hand〈(arrow.t subj)(arrow.t obj2)(arrow.t obj)〉’"$] #linebreak()
     #box[$(arrow.t "participle") = "present"$]],
  )\
  #align(right)[(Kaplan & Bresnan 1982: (65))]
]

#ex(106)[
  #grid(columns: (auto, auto, 1fr), column-gutter: 1.6em, align: (left + top, left + top, left + top),
    [*is*], [V],
    [#box[$(arrow.t "pred") = "‘prog〈(arrow.t vcomp)〉(arrow.t subj)"$] #linebreak()
     #box[$(arrow.t "vcomp participle") =\_c "present"$] #linebreak()
     #box[$(arrow.t "vcomp subj") = (arrow.t "subj")$] #linebreak()
     #box[$(arrow.t "subj num") = "sg"$]],
  )\
  #align(right)[(Kaplan & Bresnan 1982: (70))]
]

#ex(107)[
  #align(center)[
    #fs(
      ("pred", [‘prog〈#bi(2)〉#bi(1)’]),
      ("subj", $#bi(1) #fs(("pred", [‘girl’]))$),
      ("vcomp", $#bi(2) #fs(
        ("pred", [‘hand〈#bi(1), #bi(3), #bi(4)〉’]),
        ("subj", $#bi(1)$),
        ("obj", $#bi(3) #fs(("pred", [‘baby’]))$),
        ("obj2", $#bi(4) #fs(("pred", [‘toy’]))$),
        ("participle", ["present"]),
      )$),
    )
  ]
]

后来，被动/进行构式的标准 LFG 分析是把词汇动词作为主动词，而助动词只贡献一束特征（如一致特征、时态、体等）——它没有自己的 pred 属性。这导致这类构式的“平”分析（无嵌入）：(108) 是 (104) 的平的、单小句对应形式，而 (109) 对应于 (107)。#footnote[(109) 使用 obj_θ，而不是早期工作（如 (107)）中用于次宾语的 obj2。]

#ex(108)[
  #align(center)[
    #fs(
      ("pred", [‘worship〈#bi(1), #bi(2)〉’]),
      ("subj", $#bi(1) #fs(("pred", [‘elephant’]))$),
      ("oblag", $#bi(2) #fs(("pred", [‘child’]))$),
      ("tense", [past]),
      ("passive", [+]),
    )
  ]
]

#ex(109)[
  #align(center)[
    #fs(
      ("pred", [‘hand〈#bi(1), #bi(2), #bi(3)〉’]),
      ("subj", $#bi(1) #fs(("pred", [‘girl’]))$),
      ("obj", $#bi(2) #fs(("pred", [‘baby’]))$),
      ("objθ", $#bi(3) #fs(("pred", [‘toy’]))$),
      ("tense", [present]),
      ("aspect", [prog]),
    )
  ]
]

对于表语补足语，系动词长期以来一直被分析为提升动词——带一个主语和一个表语补足语：开放的（xcomp）#footnote[虽然 xcomp 是范畴中立的，在早期 LFG（Bresnan 1982, Kaplan & Bresnan 1982）中不同范畴使用不同语法功能：形容词用 acomp，名词用 ncomp，等等。] 或封闭的（predlink），取决于分析。也有分析把表语项作为主要谓词，而系动词只贡献某些特征（没有 pred）。对所有可能性的全面讨论见 Dalrymple et al. (2004)。

异类范畴并列与带助词的构式（如被动/进行构式）之间有一种有趣的互动。正如 Peterson (1981, 2004) 所讨论的，可以把表语补足语与现在/过去分词并列，见 (110)—(115)。为了避免不得不把这类例子分析为省略的实例（连词缩减导致多小句结构）#footnote[在 Kaplan (2017) 提出引入 distrib 模板、使析取词汇条目可以作为窄域分配属性处理时，情况也是如此（见第 3.5.2 节 (134)）。]，有必要对连接词采取统一分析（无论是不是主动词）。

在英语中，Peterson (1981) 讨论了许多表语补足语与现在分词异类范畴并列的例子。利用包括 (112) 在内的例子，Peterson (1981) 论证说这些不是省略（连词缩减）的实例，而是真正的异类范畴并列：

#ex(110)[The children were \[\[happy\] and \[smiling\]\]. #h(1fr) (Peterson 1981: (9))]

#ex(111)[John is \[\[awake\] and \[asking for you\]\]. #h(1fr) (Peterson 1981: (10))]

#ex(112)[He was \[both \[happy\] and \[smiling\]\]. #h(1fr) (Peterson 1981: (27))]

Peterson (2004) 提供了更多例子，包括一个带过去分词的例子 (114)：

#ex(113)[Bill could be \[\[a plumber\] and \[making a fortune\]\]. #h(1fr) (Peterson 2004: (8c))]

#ex(114)[I imagined John \[\[a convicted felon\] and \[imprisoned for life\]\]. #h(1fr) (Peterson 2004: (8g))]

#ex(115)[The children are \[\[awake\] and \[asking for you\]\]. #h(1fr) (Peterson 2004: (45))]

Peterson (2004) 提供 (116) 中的 f-结构作为 (115) 的表示：

#ex(116)[
  #align(center)[
    #fsz[
      #fs(
        ("pred", [‘be〈#bi(2)〉#bi(1)’]),
        ("subj", $#bi(1) #fs(("pred", [‘children’]))$),
        ("xcomp", $#bi(2) #fs(
          fset(
            fs(("pred", [‘awake〈#bi(1)〉’]), ("subj", $#bi(1)$)),
            fs(("pred", [‘ask〈#bi(1), #bi(3)〉’]), ("subj", $#bi(1)$), ("oblgoal", $#bi(3) #fs(("pred", [‘you’]))$)),
          ),
          ("conj", ["and"]),
        )$),
        ("tense", [pres]),
      )
    ]
  ]\
  #align(right)[(Peterson 2004: (47))]
]

虽然 Peterson (2004) 没有讨论把 Maxwell & Manning (1996) 的 NCC 分析用于异类范畴并列的可能性，但很清楚他不会愿意采用它，因为它导致多小句 f-结构表示，等价于 VP 层级的并列——而这正是 Peterson (2004) 明确反对的省略分析。

Patejuk & Przepiórkowski (2014b) 讨论了来自波兰语的类似数据，聚焦于形容词和被动分词的并列，如 (117)，其中第一个并列项（zrobiony ‘made’）是被动分词，第二个（bezpieczny ‘safe’）是形容词，第三个（zarejestrowany ‘registered’）是带 by 短语的被动分词：

#ex(117)[
  [Polish #h(1.2em)] #scale(86%, reflow: true)[#ig(
    "Nasz => our",
    "pas => runway.nom.sg.m3",
    "jest => is",
    "[[dobrze] => well",
    "[zrobiony] => made.nom.sg.m3",
    "[bezpieczny] => safe.nom.sg.m3",
    "i => and",
    "[zarejestrowany => registered.nom.sg.m3",
    "przez => by",
    "Urząd => Office.acc",
    "Lotnictwa => Aviation.gen",
    "Cywilnego]] => Civil.gen",
  )] #linebreak()
  ‘Our runway is well made, safe and registered by the Civil Aviation Office.’\
  #align(right)[(Patejuk & Przepiórkowski 2014b: (1))]
]

利用波兰语否定数据作为独立证据，Patejuk & Przepiórkowski (2014b) 论证对 być ‘be’ 采取统一处理，把它分析为提升动词，其补足语可以是形容词、被动分词或它们的并列——如 (117)，他们将其分析为 (118)。因此，与 Peterson (2004) 一样，被动构式和表语构式使用嵌入表示（相对于使用共中心语的平表示）。

#ex(118)[
  #align(center)[
    #fsz[
      #fs(
        ("pred", [‘be〈#bi(2)〉#bi(1)’]),
        ("subj", $#bi(1) #fs(("pred", [‘runway’]))$),
        ("xcomp", $#bi(2) #fs(
          fset(
            fs(
              ("pred", [‘make〈#bi(1)〉’]),
              ("subj", $#bi(1)$),
              ("adj", fset($#fs(("pred", [‘well’]))$)),
              ("passive", [+]),
            ),
            fs(("pred", [‘safe〈#bi(1)〉’]), ("subj", $#bi(1)$)),
            fs(
              ("pred", [‘register〈#bi(1), #bi(3)〉’]),
              ("subj", $#bi(1)$),
              ("oblag", $#bi(3) #fs(("pred", [‘cao’]))$),
              ("passive", [+]),
            ),
          ),
          ("conj", ["and"]),
        )$),
      )
    ]
  ]\
  #align(right)[(Patejuk & Przepiórkowski 2014b: (53))]
]

#subsec[析取约束]

与异类范畴并列相关的主要剩余问题是如何施加析取约束（例如前面讨论的例子中的次范畴化）。长期以来，对这个问题有两种主要方法。它们也可以一起使用。

#subsubsec[CAT 谓词]

第一种方法聚焦于与 c-结构范畴相关的约束，依赖内置的 CAT 谓词施加这类约束，如 (119) 所定义：

#ex(119)[
  #align(center)[$ "CAT"(f, C) "iff" exists n in phi^(-1)(f) : lambda(n) in C $]
  #block(width: 88%, inset: (left: 0em))[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    “CAT(f, C) 为真当且仅当存在某个节点 n，它通过逆 φ 对应（φ⁻¹）对应于 f，且其标签（λ）属于范畴集合 C。”（Dalrymple (2017: (24))，据 Kaplan & Maxwell (1996: 93)）
  ]
]

Dalrymple (2017) 展示了如何用 CAT 来解释动词 become 的析取次范畴化要求：假定 CAT 是分配性的，每个并列项都必须满足 CAT 施加的约束。结果，(120) 确保 become 的表语补足语（predlink 或 xcomp，取决于分析）必须是形容词短语（AdjP）、名词短语（NP）或它们的并列，如 (121)。

#ex(120)[#align(center)[$ "CAT"((arrow.t "predlink"), { "AdjP", "NP" }) $] #align(right)[(Dalrymple 2017: (26))]]

#ex(121)[Fred became \[\[a professor\] and \[proud of his work\]\]. #h(1fr) (Dalrymple 2017: (6a))]

CAT 谓词专门为施加 c-结构范畴约束而设计。然而，如前所述，解释异类范畴并列可能需要额外约束，例如具有特定的格值、介词或补足语化成分形式等，或引入控制等式（见 (93)—(94)）。

技术上，可以把格、介词形式和补足语化成分形式等特征加到 c-结构范畴标签上，形成复杂范畴如 NP[case]、PP[pform,case] 或 CP[compform]，从而可以用通常只用于范畴标签的 CAT 谓词施加额外约束。然而，这种解决方案存在一些问题。第一，它需要把 f-结构信息复制到 c-结构，造成冗余。更重要的是，对于更复杂的现象，例如波兰语中宾语的结构格指派，这种方案不够，因为其格值取决于指派格的动词上否定的有无。简化地说，波兰语中结构宾语在没有否定时是宾格，如果有否定则是属格。这需要更复杂的约束。

再次考虑 (93) 中的例子（对应 f-结构 (95)），其中宾语涉及异类范畴并列。虽然第一个并列项（pić ‘drink’）是受控的不定式短语（InfP），第二个并列项（papierosa ‘cigarette’）是带宾格（没有句子否定时的结构格）的 NP。简单的 CAT 约束 (122) 把对应于动词 chcieć ‘want’ 宾语的范畴限制为 InfP 或 NP。使用复杂范畴的版本 (123) 还把 NP 的格限制为宾格或属格（如上所述的两个可能值）。

#ex(122)[#align(center)[$ "CAT"((arrow.t "obj"), { "InfP", "NP" }) $]]

#ex(123)[#align(center)[$ "CAT"((arrow.t "obj"), { "InfP", "NP"["acc"], "NP"["gen"] }) $]]

(122) 完全不对 NP 宾语的格值施加限制，而 (123) 把它限制为宾格或属格，但使格值依赖于句子否定的关键约束缺失了。即使使用复杂范畴，也仍不足以用 CAT 谓词表达异类范畴并列所需的更复杂约束（这类约束在第 3.5.2 节讨论）。

Dalrymple (2017) 为异类范畴并列的范畴问题提供了一种新颖的解决方案：用由属性—值结构组成的标签替换原子 c-结构标签（如 NP、AdjP、PP）（见第 3.2 节）。然而，正如 Przepiórkowski & Patejuk (2021) 所讨论的，这种方案也无法处理解释异类范畴并列所需的更复杂的析取次范畴化要求。

作为替代，Przepiórkowski & Patejuk (2021) 提出从 c-结构中移除范畴标签，把范畴信息移到 f-结构（见第 3.2 节），以便所有必要约束都可以在一个表征层级上施加：f-结构。这在第 3.5.2 节中更详细地讨论。

#subsubsec[f-结构约束]

第二类析取约束与 f-结构相关。为了解释异类范畴并列，其中每个并列项可能满足不同的约束集，这类析取约束必须按分配方式解释，以便析取对每个并列项分别求值。

考虑 (124)：understand 的宾语涉及异类范畴并列——其第一个并列项是 NP，而第二个并列项是带补足语化成分 that 的 CP：

#ex(124)[I understand \[\[those concerns\] and \[that they are sincerely held\]\]. #h(1fr) (Patejuk & Przepiórkowski 2023: (39))]

直觉上，(125) 中的约束似乎适合解释 (124)：

#ex(125)[#align(center)[$ [ (arrow.t "obj case") =\_c "acc" or (arrow.t "obj comp-form") =\_c "that" ] $]]

然而，正如 Przepiórkowski & Patejuk (2012) 在讨论同样涉及析取的波兰语主语结构格指派时所观察到的#footnote[在波兰语中，要求结构格的主语——简化地说——可以是主格，或者如果它是 non-agreeing 数词，则可以是宾格，或者这些的并列。此外，某些谓词可以带动词性主语（InfP 或 CP），它们可以与带结构格的 NP 并列。]，虽然这种析取约束的预期效果是对每个并列项独立求值，从而不同并列项可以有不同的指定，但实际效果恰好相反：析取约束只求值一次（选定一个析取项），然后把结果分配到所有并列项——因此所有并列项必须具有相同的指定。来自 Patejuk (2015) 的以下公式形式化了这一对比：

#ex(126)[
  #grid(columns: (auto, 1fr), column-gutter: 1em, row-gutter: 0.3em, align: (left + top, left + top),
    [a.], [$ forall x in (arrow.t "gf") [ A(x) or B(x) ] $ #h(1fr) (intended)],
    [b.], [$ forall x in (arrow.t "gf") A(x) or forall x in (arrow.t "gf") B(x) $ #h(1fr) (actual)],
  )
]

Przepiórkowski & Patejuk (2012: 485) 提供的“自由”解决方案是“把（非）分配性理解为不是特征的属性，而是陈述的属性”。这涉及默认使陈述成为分配性的——非分配陈述必须显式标记（用“@”）。正如 Przepiórkowski & Patejuk (2012: 485) 所指出的：“这一提议的一个有趣结果是，给定特征可能在某些方面表现得像分配性的，在另一些方面表现得像非分配性的。”他们举格为例：虽然格在波兰语中是非分配属性，但会使用一个额外的分配陈述来确保每个并列项都带有适当的格值。

Przepiórkowski & Patejuk (2012: 486) 描述的第二种解决方案#footnote[如 Przepiórkowski & Patejuk (2012) 所解释的，这一解决方案是 Mary Dalrymple 的想法。]称为“保守”方案，因为它不需要对 LFG 理论作任何修改：它依赖现有的路径外约束机制。使用一个分配属性（通常是 pred，如下）作为锚点，以便析取约束分配到每个并列项并独立求值：(127) 是 (125) 的路径外对应形式，实现了其预期效果。这一解决方案在 Patejuk & Przepiórkowski (2012a) 中更详细地呈现。

#ex(127)[
  #align(center)[
    $ (arrow.t "obj" thin "pred") [ (arrow.l "case") =\_c "acc" or (arrow.l "comp-form") =\_c "that" ] $
  ]
]

注意 (127) 使用约束等式。虽然“普通”（非路径外）约束可以是定义性的（=，引入一个属性—值对）或约束性的（=\_c，检查给定属性—值对是否存在），但对路径外约束有不同的形式观点。有些工作假定它们是非建设性的，这意味着路径外约束只能是约束性的，因此不可能有定义性的路径外约束——这与路径外约束在 XLE 中的工作方式一致。#footnote[https://ling.sprachwiss.uni-konstanz.de/pages/xle/doc/notations.html\#N4.1.5b] 然而，一些理论工作假定路径外约束可以是建设性的（见第 3.3 节对 (103) 的讨论），从而可以用它们引入新的属性—值对。

这个问题（路径外约束是否可以建设性）在异类范畴并列的语境中非常重要，因为有些约束通常是定义性的——这包括 (93) 这类例子中的控制等式，其中一个并列项要求控制。正如 Patejuk & Przepiórkowski (2014a) 所解释的，(128) 中的控制等式#footnote[如脚注 22 所提到的，对于 (93) 中的并列短语，obl 可能比 obj 更合适。]会产生一个不良构形的、不连贯的 f-结构，因为非不定式并列项不带主语。旨在解决这一问题的析取约束 (129) 也不起作用——如上所述，它不会像 (126a) 那样被分配，而会被解释为 (126b)：取决于选择哪个析取项，其中一个并列项将不满足所选约束。(130) 是 (129) 的路径外版本——它是否具有预期效果取决于路径外约束是否可以建设性。

#ex(128)[#align(center)[$ (arrow.t "subj") = (arrow.t "obj subj") $]]

#ex(129)[
  #align(center)[
    $ [ (arrow.t "obj cat") =\_c "inf" and (arrow.t "subj") = (arrow.t "obj subj") ] or (arrow.t "obj cat") != "inf" $
  ]
]

#ex(130)[
  #align(center)[
    $ (arrow.t "obj" thin "pred") [ ((arrow.l "cat") =\_c "inf" and (arrow.l "subj") = (("obj" arrow.l) "subj")) or (arrow.l "cat") != "inf" ] $
  ]
]

为避开 (130) 的潜在问题（因为路径外约束在 XLE 中是非建设性的，这对已实现的语法来说是真实问题），Patejuk & Przepiórkowski (2014a) 描述了一种替代方案，同样归功于 Mary Dalrymple：想法是使用一个专用属性 controller 来容纳控制者。

让我们再次考虑 (93) 中的例子，其中 chcieć ‘want’ 的补足语由一个受主语控制的不定式短语和一个带结构格的名词短语组成。在这种替代提议下，chcieć 的词汇条目引入 (131) 中修改过的控制等式，而不是 (128)。结果，chcieć 的主语与其 obj 补足语的 controller 属性结构共享。这不会在 NP 并列项中触发由 (128) 引起的那种连贯性违背。

#ex(131)[#align(center)[$ (arrow.t "subj") = (arrow.t "obj controller") $]]

在缺少 (128) 的情况下，InfP 并列项将是不完整的（其 subj 需要被填充），因此改用 (132) 中的约束来满足完整性。当用在 InfP 内部时，(132) 使其 controller 属性的值与 subj 结构共享，从而为 chcieć 的 InfP 补足语提供主语。

#ex(132)[#align(center)[$ (down "controller") = (down "subj") $]]

(131) 和 (132) 一起使得可以通过为 InfP 提供其主语的控制者来满足完整性，同时不违背 (93) 这类例子中非不定式并列项的连贯性。#footnote[controller 属性也可以用来容纳表语补足语的控制者，为具有自己主语的表语补足语（如动名词或 CP）问题提供另一种解决方案（Dalrymple et al. 2004）。标准的开放补足语（xcomp(-pred)）分析会导致不连贯（subj 的两个不同值——一个内部的，一个由控制产生的），而当通过 controller 建立控制时不会有这种问题。] 这一解决方案也可用于 (96)—(98) 中的异类修饰语。

值得注意的是，(131) 引入的 controller 属性会表示在每个并列项中，无论给定并列项是否需要控制（如 (93) 中的不定式并列项）或不需要（如 (93) 中的名词性并列项）。即使没有并列项要求控制，controller 也会出现。如果认为这是个问题，可以使用限制算子（\\）在不需要的地方移除 controller 属性。

如上所述，chcieć ‘want’ 的补足语可以是一个带结构格（宾格或属格，取决于句子否定的有无）的 NP，或一个受控的 InfP。这在 (133) 中使用路径外约束（非建设性）形式化：

#ex(133)[
  #align(center)[
    #scale(55%, reflow: true)[
    $ (arrow.t "obj" thin "pred") [ ((arrow.l "cat") =\_c "inf" and (arrow.l "subj") =\_c (("obj" arrow.l) "subj")) or [ ((arrow.l "cat") =\_c "n" and [ [ not ((("obj" arrow.l) "neg")) and (arrow.l "case") =\_c "acc" ] or [ ((("obj" arrow.l) "neg")) =\_c "+" and (arrow.l "case") =\_c "gen" ] ]) ] ] $
    ]
  ]
]

虽然路径外约束使得可以在并列下施加析取约束，但得到的约束相当复杂且难以阅读。如果路径外约束是非建设性的（如 XLE 中那样），这一局限迫使采用特殊的约束施加方式（定义性约束必须在别处使用，如上所示）。

替代方案包括上面讨论的 Przepiórkowski & Patejuk (2012) 的“自由”解决方案（使分配性成为陈述的属性，从而陈述默认是分配性的，而非分配陈述必须如此标记）。

Kaplan (2017: 133–4, 脚注 6) 提供了另一种替代方案，提出通过引入 distrib 来形式化 Przepiórkowski & Patejuk (2012) 的“自由”解决方案的想法，即“一个显式算子，声明任意描写 P 在应用于恰好是集合的 f-结构 f 时是分配属性”：

#ex(134)[#align(center)[$ "distrib"(f, v, P) $]]

Kaplan (2017: 134) 补充说：“在任何调用中（或许记作内置模板调用），f 将是一个指称（例如 ↑），而 P 是一个含变量 v 的公式，v 在 P 的作用域内被绑定到由 f 指称的非集合或其每个元素。”

(135) 是对应于 (127) 中路径外约束的 distrib 模板调用，而 (136) 是 (133) 的对应形式。(136) 与 (131)—(132) 中展示的基于 controller 建立控制关系的方法兼容。

#ex(135)[
  #align(center)[$ @ "distrib"((arrow.t "obj"), %o, [ (%o "case") =\_c "acc" or (%o "comp-form") =\_c "that" ]) $]
]

#ex(136)[
  #align(center)[
    #scale(52%, reflow: true)[#text(size: 9pt)[
      $ @ "distrib"((arrow.t "obj"), %o,
        [ (%o "cat") =\_c "inf" and (arrow.t "subj") =\_c (%o "subj") ] \
        or [ (%o "cat") =\_c "n" and
          [ [ not (arrow.t "neg") and (%o "case") =\_c "acc" ] \
            or [ (arrow.t "neg") =\_c "+" and (%o "case") =\_c "gen" ] ] ]) $
    ]]
  ]
]

然而，由于用 distrib 施加的约束可以是建设性的，可以改用 (137)。它引入一个标准的定义性控制等式（(↑subj)=(%o subj) 而非 (↑subj)=\_c(%o subj)），因此不需要使用 controller 属性。

#ex(137)[
  #align(center)[
    #scale(52%, reflow: true)[#text(size: 9pt)[
      $ @ "distrib"((arrow.t "obj"), %o,
        [ (%o "cat") =\_c "inf" and (arrow.t "subj") = (%o "subj") ] \
        or [ (%o "cat") =\_c "n" and
          [ [ not (arrow.t "neg") and (%o "case") =\_c "acc" ] \
            or [ (arrow.t "neg") =\_c "+" and (%o "case") =\_c "gen" ] ] ]) $
    ]]
  ]
]

最后一种替代方案由 Przepiórkowski & Patejuk (2021) 提出，是重用局部名称（局部变量）的形式装置来陈述分配属性——(138) 是 (127) 的对应形式，而 (139) 对应于 (133)。

#ex(138)[
  #align(center)[$ (arrow.t "obj") = %o and [ (%o "case") =\_c "acc" or (%o "comp-form") =\_c "that" ] $]
]

#ex(139)[
  #align(center)[
    #scale(55%, reflow: true)[#text(size: 9pt)[
      $ (arrow.t "obj") = %o and [ (%o "cat") =\_c "inf" and (arrow.t "subj") =\_c (%o "subj") ] or [ (%o "cat") =\_c "n" and [ [ not (arrow.t "neg") and (%o "case") =\_c "acc" ] or [ (arrow.t "neg") =\_c "+" and (%o "case") =\_c "gen" ] ] ] $
    ]]
  ]
]

与 Kaplan (2017) 提出的 distrib 一样，以这种方式施加的约束也可以是建设性的，因此——如 (137) 一样——可以把 (139) 与定义性控制等式一起使用，以避免用 controller 属性建立控制。

虽然 Przepiórkowski & Patejuk (2012) 的“自由”解决方案使陈述（包括析取约束）成为分配性的（如 (126a)；非分配属性需要显式标记），但 Kaplan (2017) 和 Przepiórkowski & Patejuk (2021) 提出的方案都是“保守”的，即陈述是非分配性的（见 (126b)），除非分别用 distrib 模板或局部名称来陈述。

#sec[异类语法功能的并列]

并列甚至可以比涉及异类范畴时更加异类：在某些语言中，在某些情况下可以并列不同的语法功能。这在斯拉夫语、罗马尼亚语和匈牙利语中非常稳固，但在其他语言（包括英语）中也有程度较低的可能。这一现象在文献中以不同名称被讨论过，包括：“词汇—语义并列”（lexico-semantic coordination, Sannikov 1979, 1980, Mel’čuk 1988）、“混合并列”（hybrid coordination, Chaves & Paperno 2007）和“异功能并列”（heterofunctional coordination, Przepiórkowski 2022）。当讨论限于疑问项（如 (140)）时，这类并列有时被称为“wh-并列”（wh-coordination, Bîlbîie & Gazdik 2012）#footnote[本节使用的所有例子都是波兰语。除 (148) 外，所有例子都来自 Patejuk (2015)。一些释义和翻译作了修改。]，但并列项可能的类型要多得多，对应于不同类型的量词：(141) 中的全称量词、存在量词（(142) 中的不定代词、(143) 中的任选代词）、(144) 中的 n-词（否定辖域内的存在量词）等。基本概括是：这种并列连接属于相同（受限制的）语义类型的元素，但它们对应于不同的语法功能。

#ex(140)[
  [Polish #h(1.2em)] #ig(
    "[[Kogo] => who.acc",
    "i => and",
    "[komu]] => who.dat",
    "przedstawił? => introduced",
  ) #linebreak()
  ‘Who did he introduce to whom?’\
  #align(right)[(Kallas 1993: 121, (241))]
]

#ex(141)[
  [Polish #h(1.2em)] #ig(
    "Obiecać => promise",
    "można => may",
    "[[wszystko] => everything.acc",
    "i => and",
    "[wszystkim]] => everyone.dat",
  ) #linebreak()
  ‘One may promise everything to everyone.’\
  #align(right)[(NKJP)]
]

#ex(142)[
  [Polish #h(1.2em)] #ig(
    "[[Ktoś], => someone.nom",
    "[gdzieś] => somewhere",
    "i => and",
    "[coś]] => something.acc",
    "mocno => really",
    "pokiełbasił => messed up",
  ) #linebreak()
  ‘Someone really messed something up somewhere.’\
  #align(right)[(NKJP)]
]

#ex(143)[
  [Polish #h(1.2em)] #ig(
    "czy => prt",
    "[[komukolwiek], => anybody.dat",
    "[kiedykolwiek] => anytime",
    "i => and",
    "[do => for",
    "czegokolwiek]] => anything",
    "przydał się => come in handy",
    "poradnik => guide",
  ) #linebreak()
  ‘Has a(ny) guide ever come in handy to anybody for anything?’\
  #align(right)[(NKJP)]
]

#ex(144)[
  [Polish #h(1.2em)] #ig(
    "[[nikogo] => nobody.gen",
    "i => and",
    "[nic]] => nothing.nom",
    "nie => neg",
    "może => can",
    "tłumaczyć => excuse",
  ) #linebreak()
  ‘Nothing can excuse anybody.’\
  #align(right)[(NKJP)]
]

#subsec[这真的是并列吗？]

讨论不同语法功能的并列时，出现一个根本问题：这真的是并列吗？例如，波兰语中的词 i 可以是连词，但也可以是感叹词或小品词。因此，这个构式中看起来像连词的词也许不是连词（而是别的成分），这类例子并不涉及并列。Patejuk & Przepiórkowski (2012b)、Patejuk (2015)、Patejuk & Przepiórkowski (2019) 提出了一系列论证，表明不同语法功能的并列是真正的并列实例。

正如 Patejuk & Przepiórkowski (2019: 28) 所指出的：“在所有允许连接不同语法功能的语言中，连接成分都具有与连词相同的形式。”如下所示，可以使用不同的连词。

有带无歧义连词的例子，如 (145) 中的 oraz。

#ex(145)[
  [Polish #h(1.2em)] #ig(
    "[[kto] => who.nom",
    "oraz => and",
    "[kiedy]] => when",
    "miałby => should",
    "płacić => pay",
    "za => for",
    "postawiony => erected",
    "budynek => building",
  ) #linebreak()
  ‘Who and when would be supposed to pay for the erected building?’\
  #align(right)[(NKJP)]
]

也有像 (146) 这样的例子，其中存在其他解释，但在给定语境中不合适。除连词外，lub 的唯一替代解释是动词 lubić ‘like’ 的命令式形式，在 (146) 中显然不合适。

#ex(146)[
  [Polish #h(1.2em)] #ig(
    "Mile widziane => welcome",
    "odpowiedzi => responses",
    "merytoryczne => substantive",
    "bez => without",
    "przypuszczeń => speculating",
    "[[kto] => who.nom",
    "lub => or",
    "[czego]] => what.gen",
    "będzie => aux",
    "w => in",
    "Wikipedii => Wikipedia",
    "szukał => seek",
  ) #linebreak()
  ‘Welcome are substantive responses, without speculating who will seek what in Wikipedia.’\
  #align(right)[(NKJP)]
]

有些连词有特殊要求——例如，ani ‘neither/nor’ 属于 n-词，因此需要否定才能获得允准。如 (147) 所示，去掉否定会导致不合语法，这与连词 ani 的行为一致。

#ex(147)[
  [Polish #h(1.2em)] #ig(
    "Nigdy => never",
    "nie => neg",
    "wyjeżdżałyśmy => leave",
    "na => for",
    "wakacje => holidays",
    "bo => because",
    "*(nie) => neg",
    "miałyśmy => had",
    "[[z => with",
    "kim] => who.ins",
    "ani => nor",
    "[za => for",
    "co]]… => what.acc",
  ) #linebreak()
  ‘We would never go on holiday because there was nobody we could go with and there was no money to go.’ (Joanna Bator, *Ciemno, prawie noc*, 119)
]

有些例子除了连词之外还包含并列前连词，如 (148)。

#ex(148)[
  [Polish #h(1.2em)] #ig(
    "…kiedy => when",
    "wyjawisz => disclose",
    "[nie => not",
    "tylko => only",
    "[kto], => who.nom",
    "ale => but",
    "i => and",
    "[dlaczego]] => why",
    "otrzymał => received",
    "awans => promotion",
  ) #linebreak()
  ‘…when you explain not only who, but also why got promoted.’\
  #align(right)[(Patejuk & Przepiórkowski 2019: (9))]
]

最后，可以并列两个以上的项目——见 (142) 和 (143)。

总之，有大量证据表明不同语法功能是用连词连接的，所讨论的构式是并列的一种变体。

#subsec[如何表示这种并列？]

在确定不同语法功能的并列确实是并列的实例之后，下一个问题是它应当如何表示。

Patejuk & Przepiórkowski (2012b) 提供了一个有两种可能表示的分析：单小句的（涉及一个小句，所有并列项都是同一个小句的依存语）或多小句的（涉及多个小句，并列项是不同小句的依存语；这等价于带省略的小句层级并列）。可能同一种语言中需要两种不同表示，如波兰语中那样。

Patejuk (2015) 对各种用于确定不同语法功能并列的正确表示的诊断/论证作了批判性回顾。虽然存在必须采用多小句表示的情形（例如并列项不能属于同一小句，见第 4.4 节），但在其他地方很难排除多小句表示，除非假定省略只在同一性下运作。没有这一假定，就很难反对任意的省略机制（其能力可能任意强）。因此，似乎合理的做法是：除非有充分理由采用多小句分析，否则默认应优先采用单小句分析，作为更经济的表示。

下面呈现的分析是 Patejuk (2015) 提出的（它是 Patejuk & Przepiórkowski (2012b) 的改进版）。(149) 是对应于不同语法功能并列的最顶层规则；右侧的两个析取项对应于后面详细讨论的两种不同表示：XPlxm_type 是单小句的（第 4.3 节）#footnote[udf（无界依存功能，unbounded dependency function，Asudeh (2011)）是一种语篇功能，用来代替 topic/focus，以避免在 f-结构中表示信息结构概念。]，而 XPlxb_type 是双/多小句的（第 4.4 节）。

#ex(149)[
  #align(center)[
    #grid(columns: (auto, auto, auto), column-gutter: 1.0em, align: horizon,
      [#box[anyLEXSEM]], [$arrow.r$],
      [#grid(columns: (auto,), row-gutter: 0.3em,
        [$ \{ $],
        [XPlxm#sub[type] #h(0.5em) $down in (arrow.t "udf")$],
        [XPlxb#sub[type]],
        [$ \} $],
      )],
    )
  ]
]

范畴 anyLEXSEM 主要意图用作 S（或 CP）的初始#footnote[像 (147) 这样的例子表明，这种并列也可以非初始地使用。]依存语：(150) 是 (16) 的修改版。由于 anyLEXSEM 内部的并列项具有恰当的标注（包括 GF），anyLEXSEM 没有标注（等价于 ↓=↑）。

#ex(150)[#grid(columns: (auto,) * 3, column-gutter: 1.1em, align: horizon, [S], [$arrow.r$], [anyLEXSEM #h(0.8em) VP])]

#subsec[单小句]

当所有并列项都能是同一小句的依存语时，单小句表示适合用于不同语法功能的并列。到目前为止的所有例子都是这样。然而，并列项不必是同一个中心语的依存语。存在它们依赖于不同中心语的例子，如 (144) 及下面：

#ex(151)[
  [Polish #h(1.2em)] #ig(
    "[[Skąd] => whence",
    "i => and",
    "[jakie]] => what.acc",
    "otrzymujemy => receive",
    "informacje? => information.acc",
  ) #linebreak()
  ‘What information and from where do we receive?’\
  #align(right)[(NKJP)]
]

#ex(152)[
  [Polish #h(1.2em)] #ig(
    "[[Jakie] => what.acc",
    "i => and",
    "[kto]] => who.nom",
    "może => can",
    "ponieść => bear",
    "konsekwencje? => consequences.acc",
  ) #linebreak()
  ‘Who can suffer what consequences?’\
  #align(right)[(Google)]
]

#ex(153)[
  [Polish #h(1.2em)] #ig(
    "[[Ile] => how much.acc",
    "i => and",
    "[czego]] => what.gen",
    "znaleźli? => found",
  ) #linebreak()
  ‘How much, and (of) what, did they find?’\
  #align(right)[(NKJP)]
]

在 (144) 中，第一个并列项（nikogo ‘nobody’）是不定式补足语（tłumaczyć ‘excuse’）的宾语，而第二个并列项（nic ‘nothing’）是主动词（może ‘can’）的主语。在 (151) 中，第一个并列项（skąd ‘from where’）是动词（otrzymujemy ‘get’）的修饰语，而第二个并列项（jakie ‘what’）是动词宾语（informacje ‘information’）的修饰语。(152) 与 (144) 和 (151) 类似：第一个并列项（jakie ‘what’）是不定式补足语（ponieść ‘suffer’）的宾语（konsekwencje ‘consequences’）的修饰语，而第二个并列项（kto ‘who’）是主动词（może ‘can’）的主语。(153) 则不同，因为一个并列项依赖于另一个#footnote[znaleźć ‘find’ 不能带属格部分宾语，因此 czego 不能被分析为它的宾语：\*Czego znaleźli?]：第一个并列项（ile ‘how much’）是动词（znaleźli ‘found’）的宾语，而第二个并列项（czego ‘what’）是 ile 的名词性补足语。#footnote[在波兰语中，数词短语由数词充当中心语，它带一个名词性补足语（对于一致数词，它带相同的格；对于非一致数词，它带属格）。]

Patejuk (2015) 的形式化依赖以下成分：

#ex(154)[
  #align(center)[
    #grid(columns: (auto,) * 6, column-gutter: 0.85em, align: horizon,
      [XPlxm#sub[type]], [$arrow.r$],
      [XPlxmC#sub[type] #linebreak() $arrow.b in arrow.t$],
      [\[, XPlxmC#sub[type]\]#super[\*] #linebreak() $arrow.b in arrow.t$],
      [Conj],
      [XPlxmC#sub[type] #linebreak() $arrow.b in arrow.t$],
    )
  ]
]

#ex(155)[
  #align(center)[
    #grid(columns: (auto,) * 3, column-gutter: 0.9em, align: horizon,
      [XPlxmC#sub[type]], [$arrow.r$],
      [$ \{ $ XPextr#sub[type] #h(0.6em) XPlxm#sub[type] $ \} $],
    )
  ]
]

#ex(156)[
  #align(center)[
    #grid(columns: (auto,) * 3, column-gutter: 0.9em, align: horizon,
      [XPextr#sub[type]], [$arrow.r$],
      [XP#sub[type] #linebreak() $up = down$ #linebreak() $((("UDF" in^(*) up)) "XPATH" thin "GF"^+) = down$],
    )
  ]
]

#ex(157)[#align(center)[$ "XP"#sub["type"] equiv { "NP" | "PP" | "ADVP" | "AP" }#sub["type"] $]]

#ex(158)[#align(center)[$ "type" equiv \{ "all" | "any" | "int" | "neg" \} $]]

#ex(159)[#align(center)[$ "XPATH" equiv "XCOMP"^* $]]

#ex(160)[#align(center)[$ "gf" equiv \{ "subj" | "obj" | "obj"theta | "obl" | "adj" in \} $]]

(154)—(157) 中的所有规则都使用 (158) 中定义的 type 变量——其值在规则两边必须相同。(154) 是最顶层规则，对应于不同语法功能的单小句（因此 XPlxm 中的“m”）并列（XPlxm 中的“lx”代表“lexico-semantic”，这个术语最早由 Sannikov (1979, 1980) 用来指称这种并列）。XPlxm_type 改写为 XPlxmC_type 并列项的序列（因此 XPlxmC 中的“C”）——只能并列属于同一语义类型的并列项（列于 (158)）。(155) 把 XPlxmC_type 改写为 XPextr_type（无嵌入）或 XPlxm_type，从而可以嵌入这种并列。(156) 把 XPextr_type 改写为 XP_type——(157) 中定义的元范畴#footnote[与 XPlxm_type、XPlxmC_type 和 XPextr_type 不同，XP_type 是一个元范畴：在定义 XP_type 的规则中用 ≡ 代替 ⟶ 作为改写符号，因此 (157) 右侧的范畴出现在 c-结构中，而不是 XP_type。]，即同一类型的范畴的析取。

结合 (149)—(150)，这些规则为 (151) 生成以下单小句 f-结构：

#ex(161)[
  #align(center)[
    #fsz[
      #fs(
        ("pred", [‘receive〈#bi(1), #bi(2)〉’]),
        ("subj", $#bi(1) #fs(("pred", [‘pro’]))$),
        ("obj", $#bi(2) #fs(("pred", [‘information’]), ("case", ["acc"]), ("adj", fset($#bi(3)$)))$),
        ("adj", fset($#bi(4)$)),
        ("udf", fset($#fs(
          fset(
            fs(("pred", [‘whence’]), ("type", ["int"])),
            fs(("pred", [‘what’]), ("case", ["acc"]), ("type", ["int"])),
          ),
          ("conj", ["and"]),
        )$)),
      )
    ]
  ]\
  #align(right)[(Patejuk 2015: (5.125))]
]

为了看清 Patejuk (2015) 的单小句分析如何运作，让我们考察其过程性直觉，展示如何用 (149)—(150) 和 (154)—(160) 中的规则建立 (161)。

(162) 和 (163) 分别是由词 skąd 和 jakie 建立的部分 f-结构：

#ex(162)[#align(center)[#fs(("pred", [‘whence’]), ("type", [int]))]]

#ex(163)[#align(center)[#fs(("pred", [‘what’]), ("case", [acc]), ("type", [int]))]]

这些词是疑问词（其词汇条目把 type 属性的值指定为 int），因此它们分别对应于范畴 ADVP_int 和 AP_int。根据 (157)，这些范畴中的每一个都是 XP_int 元范畴的实例。遵循 (155)—(156)，XPextr_int 改写为 XP_int，XPlxmC_int 改写为 XPextr_int，因此：XPlxmC_int ⟶ XPextr_int ⟶ XP_int。接着，(154) 中的规则把 XPlxmC_int 并列项加入集合，建立 (164) 中的 f-结构，它包含 (162) 和 (163) 中的 f-结构作为集合元素。然后 (149) 中的规则把 anyLEXSEM 改写为带 ↓∈(↑udf) 标注的 XPlxm_int。结果，(164) 中的 f-结构作为成员加入 udf 集合，见 (165)。

#ex(164)[
  #align(center)[
    #fs(
      fset(
        fs(("pred", [‘whence’]), ("type", [int])),
        fs(("pred", [‘what’]), ("case", [acc]), ("type", [int])),
      ),
      ("conj", [and]),
    )
  ]
]

#ex(165)[
  #align(center)[
    #fs(
      ("obj", $#fs(("adj", fset($#bi(3)$)))$),
      ("adj", fset($#bi(4)$)),
      ("udf", fset($#fs(
        fset(
          fs(("pred", [‘whence’]), ("type", ["int"])),
          fs(("pred", [‘what’]), ("case", ["acc"]), ("type", ["int"])),
        ),
        ("conj", ["and"]),
      )$)),
    )
  ]
]

现在可以看清并解释 (156) 中规则的效果，其中 XP_int 有两个标注。↑=↓建立 (162)—(163) 中的 f-结构，它们稍后用于建立 (164) 中的并列 f-结构；而 ((udf∈*↑) xpath gf+)=↓使每个并列项的 f-结构结构共享。(udf∈*↑) 是通往包含 udf 属性的顶层 f-结构的路径，(159) 中定义的 xpath 产生任意序列（包括零个）xcomp（从而可以把 f-结构嵌入动词链内），而 gf+ 产生 (160) 中定义的 gf 的任意非零序列。这些等式一起使得可以把 udf 集合内的每个并列项与能用该路径可达的任意语法功能结构共享。作为这一标注的结果，在 (165) 中，对应于 skąd 的 f-结构 ④ 与主层 adj 集合的元素结构共享（通过解析后的 ((udf∈*↑) adj ∈)=↓ 标注，等价于 ↓∈((udf∈*↑) adj)），而对应于 jakie 的 f-结构 ③ 与主层 obj 属性 adj 集合的元素结构共享（通过解析后的 ((udf∈*↑) obj adj ∈)=↓ 标注，等价于 ↓∈((udf∈*↑) obj adj)）。

最后，使用 (150) 中的规则，对应于不同语法功能并列（skąd i jakie ‘where from and what’）的部分 f-结构 (165) 与对应于句子其余部分（otrzymujemy informacje ‘(we) get information’）的部分 f-结构 (166) 统一，得到 (161) 中的最终 f-结构——一个单小句表示，其中所有并列项都属于同一个小句（尽管它们依赖于不同中心语）。

#ex(166)[
  #align(center)[
    #fs(
      ("pred", [‘receive〈#bi(1), #bi(22)〉’]),
      ("subj", $#bi(1) #fs(("pred", [‘pro’]))$),
      ("obj", $#bi(2) #fs(("pred", [‘information’]), ("case", ["acc"]))$),
    )
  ]
]

#subsec[多小句（包括双小句）]

多小句表示与单小句不同，适合用于不同语法功能并列中并列项属于不同小句的实例。当并列项不能是共同依存语时（如在波兰语中某些例子否则会不合语法），这种表示是合适的。虽然由于其他原因它也可能更受偏好（如在英语以及其他有可选论元但没有 pro-drop 的语言中），但为节省篇幅这里不讨论。

在波兰语中，有两种情况必须对不同语法功能的并列采用多小句分析：是非疑问小品词 czy 与另一个疑问项的并列，如 (167)，以及关系词的并列，见 (168)：

#ex(167)[
  [Polish #h(1.2em)] #ig(
    "Nie => neg",
    "wiadomo => know",
    "było, => was",
    "[[czy] => prt",
    "*(i) => and",
    "[kiedy]] => when",
    "wróci => returns",
  ) #linebreak()
  ‘It was not clear whether and when (s)he/it would return.’\
  #align(right)[(NKJP)]
]

#ex(168)[
  [Polish #h(1.2em)] #ig(
    "SŁOWA => words",
    "tej => this",
    "księgi => book",
    "pozwalają => let",
    "budować => build",
    "człowieka => man",
    "[[któremu] => who.dat",
    "*(i) => and",
    "[z => with",
    "którym]] => whom",
    "jest => is",
    "dobrze => good",
    "żyć => live",
  ) #linebreak()
  ‘Words of this book let one build a man for and with whom it is good to live.’\
  #align(right)[(NKJP)]
]

Patejuk (2015) 为不同语法功能的多小句并列提出两种表示：一种涉及与并列项数相同的小句（第 4.4.1 节），另一种总是涉及两个小句（第 4.4.2 节）。虽然只有“与并列项数相同的小句”表示适合关系词并列，但 czy 与其他疑问项的并列可以用任一表示分析。当并列项多于两个时差异可见，因此让我们考虑一个有三个并列项的例子：

#ex(169)[
  [Polish #h(1.2em)] #ig(
    "[[Czy], => prt",
    "[kiedy] => when",
    "i => and",
    "[kto]] => who.nom",
    "zajmie się => take care",
    "drogami => roads.ins",
    "[…] =>",
    "nie => neg",
    "wiadomo => known",
  ) #linebreak()
  ‘It is not known, whether, who and when will take care of the roads.’\
  #align(right)[(NKJP)]
]

#subsubsec[与并列项数相同的小句]

以下规则产生可以有两个以上小句的表示：

#ex(170)[
  #align(center)[
    #grid(columns: (auto,) * 6, column-gutter: 0.7em, align: horizon,
      [XPlxb#sub[rel]], [$arrow.r$],
      [XPextrbicl#sub[rel] #linebreak() $arrow.b in arrow.t$],
      [\[, XPextrbicl#sub[rel]\]#super[\*] #linebreak() $arrow.b in arrow.t$],
      [Conj],
      [XPextrbicl#sub[rel] #linebreak() $arrow.b in arrow.t$],
    )
  ]
]

#ex(171)[
  #align(center)[
    #grid(columns: (auto,) * 6, column-gutter: 0.7em, align: horizon,
      [XPlxb#sub[int]], [$arrow.r$],
      [PARTbicl#sub[int] #linebreak() $arrow.b in arrow.t$],
      [\[, XPextrbicl#sub[int]\]#super[\*] #linebreak() $arrow.b in arrow.t$],
      [Conj],
      [XPextrbicl#sub[int] #linebreak() $arrow.b in arrow.t$],
    )
  ]
]

#ex(172)[
  #align(center)[
    #grid(columns: (auto,) * 3, column-gutter: 1.0em, align: horizon,
      [PARTbicl#sub[type]], [$arrow.r$],
      [PART#sub[type] #linebreak() $up = down$ #linebreak() $@ "PRODROP"$],
    )
  ]
]

#ex(173)[
  #align(center)[
    #grid(columns: (auto,) * 3, column-gutter: 1.0em, align: horizon,
      [XPextrbicl#sub[type]], [$arrow.r$],
      [XPextr#sub[type] #linebreak() $down in ((arrow.t "UDF"))$ #linebreak() $@ "PRODROP"$],
    )
  ]
]

#ex(174)[
  #align(center)[
    #grid(columns: (auto, 1fr), column-gutter: 1.2em, align: (left + top, left + top),
      [PRODROP], [$equiv$],
      [#box[$((arrow.t "SUBJ PRED")) = "‘PRO’"$] #linebreak()
       #box[$((arrow.t "OBJ PRED")) = "‘PRO’"$] #linebreak()
       [\…] #linebreak()
       #box[$((arrow.t "GF PRED")) = "‘PRO’"$]])
  ]
]

(170)—(171) 是处理不同语法功能的双/多小句（因此 XPlxb 中的“b”，而 XPlxm 中的“m”表示“单小句”）并列的最顶层规则，其中 XPlxb 改写为并列项的序列：(170) 中的关系词（XPextrbicl_rel），或 (171) 中的疑问词——以 PARTbicl_int（是非疑问小品词 czy）为第一个并列项，以 XPextrbicl_int 为其余并列项。根据 (172)—(173)，PARTbicl_type 和 XPextrbicl_type 分别改写为 PART_type 和 XPextr_type；两个右侧范畴都包含对 (174) 中定义的 prodrop 模板的调用。它包含合取的可选陈述，因此每次调用可以可选地引入各种隐含论元（如果这些论元没有在本地被填充，那会违背完整性）。

结合 (149)—(150) 和 (156)—(160)，(171)—(174) 中的规则为 (169) 生成以下多小句 f-结构（略去 nie wiadomo 的贡献）：

#ex(175)[
  #align(center)[
    #fsz[
      #fs(
        fset(
          fs(
            ("pred", [‘take_care〈#bi(1), #bi(2)〉’]),
            ("subj", $#bi(1) #fs(("pred", [‘pro’]))$),
            ("obl", $#bi(2) #fs(("pred", [‘roads’]))$),
            ("clause-type", [int]),
          ),
          fs(
            ("pred", [‘take_care〈#bi(3), #bi(2)〉’]),
            ("subj", $#bi(3) #fs(("pred", [‘pro’]))$),
            ("obl", $#bi(2)$),
            ("adj", fset($#bi(4)$)),
            ("udf", fset($#fs(("pred", [‘when’]), ("type", ["int"]))$)),
          ),
          fs(
            ("pred", [‘take_care〈#bi(5), #bi(2)〉’]),
            ("subj", $#bi(5)$),
            ("obl", $#bi(2)$),
            ("udf", fset($#fs(("pred", [‘who’]), ("type", ["int"]))$)),
          ),
        ),
        ("conj", [and]),
      )
    ]
  ]\
  #align(right)[(Patejuk 2015: (5.239))]
]

为了更好地理解这一多小句分析，让我们考察其过程性直觉，展示如何用上面列出的规则建立 (175) 中的 f-结构。(176)—(178) 分别是由词 czy ‘whether’、kiedy ‘when’ 和 kto ‘who’ 建立的 f-结构，它们分别对应于范畴 PART_int、ADVP_int 和 NP_int：

#ex(176)[#align(center)[#fs(("clause-type", [int]))]]

#ex(177)[#align(center)[#fs(("pred", [‘when’]), ("type", [int]))]]

#ex(178)[#align(center)[#fs(("pred", [‘who’]), ("type", [int]))]]

根据 (157)，ADVP_int 和 NP_int 是 XP_int 元范畴的实例。(173) 中的规则把 XPextrbicl_int 改写为 XPextr_int，而 (156) 把 XPextr_int 改写为 XP_int（因此：XPextrbicl_int ⟶ XPextr_int ⟶ XP_int）。(172) 中的规则把 PARTbicl_int 改写为 PART_int。下面由这些规则建立的 f-结构包含对 prodrop 模板调用的贡献以及通过 udf 的结构共享（来自 (156) 中的标注）：(179) 对应于 PARTbicl_int，而 (180)—(181) 对应于 XPextrbicl_int。

#ex(179)[
  #align(center)[#fs(("subj", fs(("pred", [‘pro’]))), ("clause-type", [int]))]
]

#ex(180)[
  #align(center)[
    #fs(
      ("subj", fs(("pred", [‘pro’]))),
      ("adj", fset($#bi(4)$)),
      ("udf", fset($#bi(4) #fs(("pred", [‘when’]), ("type", ["int"]))$)),
    )
  ]
]

#ex(181)[
  #align(center)[
    #fs(
      ("subj", $#bi(5)$),
      ("udf", fset($#bi(5) #fs(("pred", [‘who’]), ("type", ["int"]))$)),
    )
  ]
]

(179) 由 (176)（由第一个并列项 czy 贡献）和由 (174) 中定义的 prodrop 模板的第一个可选等式引入的隐含主语组成。(180) 由 (177)（由第二个并列项 kiedy 贡献）经 (173) 作为 ④ 加入 udf 集合、并经 (156) 结构共享为主层 f-结构的 adj 集合成员，再加上由 prodrop 引入的隐含主语组成。(181) 由 (178)（由第三个并列项 kto 贡献）作为 ⑤ 加入 udf 集合并与主层 f-结构的 subj 属性值结构共享组成。(181) 不包含 prodrop 的任何贡献——(174) 中的所有陈述都是可选的。

使用处理对应于不同语法功能的疑问项并列的 (171) 中的规则，把 (179)—(181) 中的 f-结构加入一个集合，得到 (182) 中的 f-结构，它对应于 XPlxb_int。(149) 中的规则把 anyLEXSEM 改写为 XPlxb_int 且没有任何标注（因此默认解释为 ↓=↑）。

#ex(182)[
  #align(center)[
    #fsz[
      #fs(
        fset(
          fs(("subj", fs(("pred", [‘pro’]))), ("clause-type", [int])),
          fs(
            ("subj", fs(("pred", [‘pro’]))),
            ("adj", fset($#bi(4)$)),
            ("udf", fset($#bi(4) #fs(("pred", [‘when’]), ("type", ["int"]))$)),
          ),
          fs(
            ("subj", $#bi(5)$),
            ("udf", fset($#bi(5) #fs(("pred", [‘who’]), ("type", ["int"]))$)),
          ),
        ),
        ("conj", [and]),
      )
    ]
  ]
]

#ex(183)[
  #align(center)[
    #fs(
      ("pred", [‘take_care〈subj, #bi(2)〉’]),
      ("obl", $#bi(2) #fs(("pred", [‘roads’]))$),
    )
  ]
]

最后，使用 (150) 中的规则，对应于不同语法功能并列（czy, kiedy i kto ‘whether, when and who’）的 f-结构 (182) 与对应于句子其余部分（zajmie się drogami ‘will take care of the roads’）的 f-结构 (183) 统一，得到 (169) 的最终 f-结构 (175)——它是一个多小句表示，其中每个并列项属于不同的小句。

虽然上面呈现的多小句表示很简单（小句数与并列项数相同），但它有一些缺点。由于每个小句都有自己的 prodrop 模板调用，这会导致多个隐含代词，如 (175) 中前两个小句具有不同的隐含主语——尽管它们看起来相同，却是不同的实体。虽然可以通过同标（coindexation）解决，但这样的表示不够经济。

还有另一个与表示的经济性有关的问题：虽然是非疑问小品词 czy 不能与其他疑问项（如 skąd ‘where’ 或 kto ‘who’）放在同一小句中，但 czy 以外的疑问项可以是共同依存语，这意味着它们可以放在同一小句中。这一观察是探索下面第 4.4.2 节讨论的替代多小句（双小句）表示的原因。

#subsubsec[总是两个并列项]

以下规则用于得到不同语法功能并列的双小句表示——总是涉及两个并列小句：第一个小句包含 PARTbicl_int，第二个小句包含 XPextrbicl_int。如果这种并列涉及两个以上的并列项，如 (169)，则第二个小句被分析为不同语法功能的单小句并列实例（XPlxm_type，见第 4.3 节）——这类情况涉及第二个并列项中嵌入的单小句并列。

#ex(184)[
  #align(center)[
    #grid(columns: (auto,) * 5, column-gutter: 0.85em, align: horizon,
      [XPlxb#sub[int]], [$arrow.r$],
      [PARTbicl#sub[int] #linebreak() $arrow.b in arrow.t$],
      [Conj],
      [XPextrbicl#sub[int] #linebreak() $arrow.b in arrow.t$],
    )
  ]
]

#ex(185)[
  #align(center)[
    #grid(columns: (auto,) * 3, column-gutter: 1.0em, align: horizon,
      [XPextrbicl#sub[type]], [$arrow.r$],
      [$ \{ $ #linebreak()
       [XPextr#sub[type] #linebreak() $down in ((arrow.t "udf"))$ #linebreak() $@ "PRODROP"$] #linebreak()
       [XPlxm#sub[type] #linebreak() $down in ((arrow.t "udf"))$ #linebreak() $@ "PRODROP"$] #linebreak()
       $ \} $],
    )
  ]
]

结合 (149)—(150)、(154)—(160)、(172) 和 (174)，(184)—(185) 中的规则为 (169) 产生 (186) 中的 f-结构。(186) 由两个小句组成：第一个小句包含是非疑问小品词 czy，而第二个小句涉及 kiedy ‘when’ 和 kto ‘who’ 在 udf 属性中的单小句并列，其元素与该小句的相关依存语（分别为 adj 和 subj）结构共享。

#ex(186)[
  #align(center)[
    #fsz[
      #fs(
        fset(
          fs(
            ("pred", [‘take_care〈#bi(1), #bi(2)〉’]),
            ("subj", $#bi(1) #fs(("pred", [‘pro’]))$),
            ("obl", $#bi(2) #fs(("pred", [‘roads’]))$),
            ("clause-type", [int]),
          ),
          fs(
            ("pred", [‘take_care〈#bi(3), #bi(2)〉’]),
            ("subj", $#bi(3)$),
            ("obl", $#bi(2)$),
            ("adj", fset($#bi(4)$)),
            ("udf", fset($#fs(
              fset(
                fs(("pred", [‘when’]), ("type", ["int"])),
                fs(("pred", [‘who’]), ("type", ["int"])),
              ),
              ("conj", ["and"]),
            )$)),
          ),
        ),
        ("conj", [and]),
      )
    ]
  ]\
  #align(right)[(Patejuk 2015: (5.244))]
]

由词 czy、kiedy 和 kto 产生的 f-结构与 (176)—(178) 相同。

虽然对应于 PARTbicl_int 的 f-结构与 (179) 相同，但对应于 XPextrbicl_int 的 f-结构与第 4.4.1 节所述的不同。根据 (185) 中的规则，XPextrbicl_int 改写为 XPextr_int 或 XPlxm_int。(169) 涉及三个并列项：第一个（czy）对应于 PARTbicl_int，其余两个必须分析为 XPlxm_int——即第 4.3 节所述不同语法功能的单小句并列。那里提出的规则为 kiedy i kto 产生 (187) 中的 f-结构：

#ex(187)[
  #align(center)[
    #fs(
      ("subj", $#bi(3)$),
      ("adj", fset($#bi(4)$)),
      ("udf", fset($#fs(
        fset(
          fs(("pred", [‘when’]), ("type", ["int"])),
          fs(("pred", [‘who’]), ("type", ["int"])),
        ),
        ("conj", ["and"]),
      )$)),
    )
  ]
]

使用 (184) 中处理不同语法功能双小句并列的最顶层规则，对应于 PARTbicl_int 和 XPextrbicl_int 的 f-结构 (179) 和 (187) 分别被加入一个集合，产生 czy, kiedy i kto 的 f-结构 (188)。

#ex(188)[
  #align(center)[
    #fs(
      fset(
        fs(("subj", $#bi(1) #fs(("pred", [‘pro’]))$), ("clause-type", [int])),
        fs(
          ("subj", $#bi(3)$),
          ("adj", fset($#bi(4)$)),
          ("udf", fset($#fs(
            fset(
              fs(("pred", [‘when’]), ("type", ["int"])),
              fs(("pred", [‘who’]), ("type", ["int"])),
            ),
            ("conj", ["and"]),
          )$)),
        ),
      ),
      ("conj", [and]),
    )
  ]
]

最后，对应于 czy, kiedy i kto 的 f-结构 (188) 与对应于句子其余部分（zajmie się drogami）的 f-结构 (183) 统一，得到 (186) 中的 f-结构作为 (169) 的最终表示。

与第 4.4.1 节讨论的 (175) 不同，(186) 中的表示是双小句的：第一个小句包含第一个并列项（czy），而第二个小句包含其余并列项（第二个 kiedy 和第三个 kto），被分析为不同语法功能的单小句并列（第 4.3 节）。因此，(186) 只使用一个隐含论元（第一个小句的主语），使其成为 (169) 比 (175) 更经济的表示。#footnote[连词被表示的位置是 (175) 与 (186) 之间的另一个区别。在 (175) 中它连接三个小句，而在 (186) 中它连接第二个小句 udf 集合内的最后两个并列项。Patejuk (2015: 131) 通过把连词从 udf 复制到小句层级来处理这个问题。]

#sec[并列与省略]

本节讨论涉及多小句结构和省略的若干选定现象。在德语限定/前置主语空缺（Subject Gap in Finite/Fronted, SGF）构式和波兰语“交织”并列中，一个依存语由以不同谓词为中心语的小句共享，而空缺则至少共享主要谓词。

#subsec[SGF：限定/前置构式中的主语空缺]

Frank (2002) 对德语 SGF 提出了一个分析：

#ex(189)[
  [German #h(1.2em)] #ig(
    "[[In => into",
    "den => the",
    "Wald => forest",
    "ging => went",
    "der => the",
    "Jäger] => hunter",
    "und => and",
    "[fing => caught",
    "einen => a",
    "Hasen]]. => rabbit",
  ) #linebreak()
  ‘The hunter went into the forest and caught a rabbit.’\
  #align(right)[(Frank 2002: (4), from Wunderlich 1988)]
]

如 (189) 所示，SGF 涉及小句（以不同动词为中心语）的并列，带一个共享主语，它被放在第一个小句内部（而不是位于并列小句的左侧或右侧，那样会使依存语共享变得直接）。

像 (189) 这样的例子用 (190) 处理，这是一条专门用于 CP 层级并列的 c-结构规则，它可选地把第一个并列项内部的 gdf（语法化的语篇功能）结构共享，使其分配到所有并列项。虽然按照 Bresnan (2001)，(191) 中把 gdf 定义为 subj、topic 或 focus，但在德语 SGF 中它进一步受限制——它必须是主语，如 Frank (2002) 所解释的。

#ex(190)[
  #align(center)[
    #grid(columns: (auto,) * 5, column-gutter: 0.85em, align: horizon,
      [CP], [$arrow.r$],
      [CP #linebreak() $arrow.b in arrow.t$ #linebreak() $((down "gdf") = (up "gdf"))$],
      [Conj],
      [CP #linebreak() $arrow.b in arrow.t$],
    )
  ]
]

#ex(191)[#align(center)[$ "gdf" equiv \{ "subj" | "topic" | "focus" \} $]]

下面用 (190) 建立的结构#footnote[(192)—(193) 是 Frank (2002: (36)) 的修改（规范化/翻译）版本。] 对应于 (189)。尽管在 (193) 的 c-结构中 NP der Jäger 只属于第一个并列项，相应的 f-结构片段 ① 在 (192) 中由两个并列项结构共享。

#ex(192)[
  #align(center)[
    #fsz[
      #fs(
        fset(
          fs(
            ("pred", [‘go〈#bi(1), #bi(2)〉’]),
            ("subj", $#bi(1) #fs(("pred", [‘hunter’]))$),
            ("obl", $#bi(2) #fs(("pred", [‘into〈#bi(3)〉’]), ("obj", $#bi(3) #fs(("pred", [‘forest’]))$))$),
            ("topic", $#bi(2)$),
          ),
          fs(
            ("pred", [‘catch〈#bi(1), #bi(4)〉’]),
            ("subj", $#bi(1)$),
            ("obj", $#bi(4) #fs(("pred", [‘rabbit’]))$),
          ),
        ),
        ("conj", [and]),
      )
    ]
  ]
]

#ex(193)[
  #ctreebox(ctree(spread: 0.95, (
    [CP],
    ([CP],
      ([PP], [in den Wald]),
      ([C′],
        ([C], [ging]),
        ([VP], ([NP], [der Jäger])),
      ),
    ),
    ([Conj], [und]),
    ([CP],
      ([C′],
        ([C], [fing]),
        ([VP], ([NP], [einen Hasen])),
      ),
    ),
  )))
]

#subsec[共享“交织”依存语]

在讨论来自波兰语的并列数据时#footnote[除 (203)—(204) 外，第 5.2 节中的所有例子都来自 Patejuk & Przepiórkowski (2015)。]，Patejuk & Przepiórkowski (2015) 提出了对“交织”依存语的分析——这些依存语被解释为所有并列项共享，尽管它们被放在第一个并列项内部，就像第 5.1 节讨论的德语 SGF 中的主语那样。然而，波兰语中限制更少——与德语不同，似乎任何依存语都可以共享：(194) 中的主语、(195) 中的宾语，甚至 (196) 中像 się 这样的小品词，在那里它是相互标记（recp）。

#ex(194)[
  [Polish #h(1.2em)] #ig(
    "[[Przyjechali => came.pl.m1",
    "żandarmi] => soldier.nom.pl.m1",
    "i => and",
    "[chodzili => walked.pl.m1",
    "od => from",
    "domu => house",
    "do => to",
    "domu]]. => house",
  ) #linebreak()
  ‘Soldiers came and walked from house to house.’\
  #align(right)[(NKJP)]
]

#ex(195)[
  [Polish #h(1.2em)] #ig(
    "[[Zakleiła => sealed.sg.f",
    "kopertę] => envelope.acc",
    "i => and",
    "[wepchnęła => stuffed.sg.f",
    "do => into",
    "torebki]]. => handbag",
  ) #linebreak()
  ‘She sealed the envelope and stuffed it into the handbag.’\
  #align(right)[(NKJP)]
]

#ex(196)[
  [Polish #h(1.2em)] #ig(
    "[[Całowali => kissed.pl.m1",
    "się] => recp|recp",
    "i => and",
    "[przytulali]]! => hugged.pl.m1",
  ) #linebreak()
  ‘They were kissing and hugging each other!’\
  #align(right)[(Google)]
]

虽然 (194) 和 (195) 也可以分析为第二个并列项中涉及隐含论元（pro-drop 的一个实例），通过同标与第一个并列项中恰当的论元（主语或宾语）同指，但这不适用于 (196)。这是因为 się 被分析为标记：它不在论元列表上（(196) 中的动词只带一个主语），因此不能被分析为隐含论元。

正如 Patejuk & Przepiórkowski (2015) 所讨论的，się 在波兰语中有许多功能：它可以是反身/相互标记、无人称标记，或者可以是“固有的”——一个语义上无内容、由某些谓词在词汇上要求的小品词。在 (196) 中，共享的 się 对两个谓词（kiss 和 hug）具有相同的功能（相互），这里释义为 recp|recp，其中 | 分隔功能。在 (197) 中，共享标记在每个并列项中有不同功能——如 (198) 所示，第一个并列项要求固有 się（inh），而第二个并列项带反身 się（refl）：

#ex(197)[
  [Polish #h(1.2em)] #ig(
    "[[Śmiali => laughed.pl.m1",
    "się] => inh|refl",
    "i => and",
    "[pukali => knocked.pl.m1",
    "w => in",
    "głowy]]. => heads",
  ) #linebreak()
  ‘They were laughing and asking if somebody is nuts.’（字面义：‘他们一边笑，一边敲自己的头。’）
]

#ex(198)[
  [Polish #h(1.2em)] #ig(
    "[[Śmiali => laughed.pl.m1",
    "się] => inh",
    "i => and",
    "[pukali => knocked.pl.m1",
    "[się] => refl",
    "w => in",
    "głowy]]. => heads",
  )
]

基于 (197) 这类例子，Patejuk & Przepiórkowski (2015) 论证 SGF 分析不合适：不仅因为 się 不是论元（它被分析为标记，因此不在论元列表上），还因为它是一个弱读、非重读形式（与代词 siebie ‘self’ 不同），因此不能承载 topic 或 focus 之类的语篇功能。此外，SGF 分析涉及把第一个并列项的一个指定语法功能（主语）分配到整个并列上，而 Patejuk & Przepiórkowski (2015) 表明，在 (197) 中共享对应于 się 的 f-结构贡献并不合适，因为如 (198) 所示，第一个并列项要求的 się 类型与第二个并列项不同。

在 Patejuk & Przepiórkowski (2015) 中，词 się 引入两种约束：(↑sie present) = +，一个标记此词存在于 f-结构中的定义性等式；以及一个约束等式，确保 się 的类型在别处被指定（如果词汇上要求，则由动词指定；对无人称 się 则由构式指定）。在词汇上要求 się 的动词也引入两种约束：一个要求此标记存在的约束等式 (↑sie present) =\_c +，以及一个指定 się 类型的定义性等式：反身 się 用 (↑sie refl) = +，固有 się 用 (↑sie inh) = +。如果采用类 SGF 分析，把第一个并列项的 sie 属性与整个并列结构共享，结果会不正确。这是因为 sie 属性包含第一个并列项中 się 和动词的贡献，因此不能对 (197) 给出恰当分析：第二个动词会有多功能的 się（固有和反身），而不是第一个并列项中为固有 się、第二个并列项中为反身 się。原则上，这个类 SGF 分析的问题可以通过在共享 się 时使用约束 (↓sie present)=(↑sie present) 而不是 (↓sie)=(↑sie) 来绕过。

然而，Patejuk & Przepiórkowski (2015) 没有采用类 SGF 分析，而是提出了另一种解决方案：引入一条处理带有“交织”依存语的并列的规则，见 (199)，其中这类依存语（DEP）在 c-结构中与并列项（IP）和连词（Conj）处于同一层级。这样，DEP 的 f-结构贡献（可能是析取的或欠指定的）可以对每个并列项独立解析，从而能够解释 (197) 这类例子。(199)—(200) 中的规则产生对应于 (197) 的结构 (201)—(202)。#footnote[还使用了额外约束来结构共享隐含主语（另见 (195)—(196)）。]

#ex(199)[
  #align(center)[
    #grid(columns: (auto,) * 5, column-gutter: 0.85em, align: horizon,
      [IPtop], [$arrow.r$],
      [IP #linebreak() $arrow.b in arrow.t$],
      [DEP #linebreak() $arrow.b in arrow.t$],
      [Conj],
      [IP #linebreak() $arrow.b in arrow.t$],
    )
  ]
]

#ex(200)[
  #align(center)[
    #grid(columns: (auto,) * 3, column-gutter: 1.0em, align: horizon,
      [DEP], [$arrow.r$],
      [$ \{ $ ARG #linebreak() $|$ #linebreak() MOD #linebreak() $|$ #linebreak() RM $ \} $
       #linebreak()
       $ (arrow.t "gf") = down $ #linebreak() $ down in ((arrow.t "adjunct")) $],
    )
  ]
]

#ex(201)[
  #ctreebox(ctree((
    [IPtop],
    ([IP], ([I], [Śmiali])),
    ([DEP], ([RM], [się])),
    ([Conj], [i]),
    ([IP],
      ([I], [pukali]),
      ([PP], [w głowy]),
    ),
  )))
]

#ex(202)[
  #align(center)[
    #fsz[
      #fs(
        fset(
          fs(
            ("pred", [‘laugh〈#bi(1)〉’]),
            ("subj", $#bi(1) #fs(
              ("pred", [‘pro’]),
              ("case", ["nom"]),
              ("num", ["pl"]),
            )$),
            ("sie", fs(("inh", [+]), ("present", [+]))),
          ),
          fs(
            ("pred", [‘knock〈#bi(1), #bi(2)〉’]),
            ("subj", $#bi(1)$),
            ("obl", $#bi(2) #fs(("pred", [‘head’]), ("pform", ["w"]))$),
            ("sie", fs(("refl", [+]), ("present", [+]))),
          ),
        ),
        ("conj", [and]),
      )
    ]
  ]\
  #align(right)[(Patejuk & Przepiórkowski 2015: (64))]
]

由 się 引入的定义性等式 (↑sie present) = + 在 (201) 中分配到并列结构上，同时还有要求指定 się 类型的约束等式（(↑sie {refl|recp|inh}) =\_c +）。后者对每个并列项独立解析：się 的类型由动词的词汇条目指定；在第一个并列项中是固有的（inh），而在第二个中是反身的（refl），如 (202) 所示。

Patejuk & Przepiórkowski (2015) 的分析也可用于德语 SGF：虽然 c-结构会不同，但相应的 f-结构相同。

除了共享 się 的分析外，还有一种情况明确区分了 Patejuk & Przepiórkowski (2015) 分析与类 SGF 分析的效果：当共享依存语显示出格同形（case syncretism），而要求不同格值的谓词将其消歧时，如下例：

#ex(203)[
  [Polish #h(1.2em)] #ig(
    "[[Marysia => Marysia.nom",
    "lubi => likes",
    "Janka]] => Janek.acc/gen",
    "a => and",
    "[Zosia => Zosia.nom",
    "nienawidzi]]. => hates",
  ) #linebreak()
  ‘Marysia likes Janek, while Zosia hates him.’
]

在这个例子中，第一个动词（lubi ‘likes’）要求宾格宾语（在没有句子否定时），而第二个动词（nienawidzi ‘hates’）要求属格宾语——形式 Janka 在宾格和属格之间同形，因此尽管两个谓词的格要求不同，它仍可作为二者的宾语。

除词序外，(203) 与 (204) 类似（原出自 Dyła (1984)）：

#ex(204)[
  [Polish #h(1.2em)] #ig(
    "Kogo => who.acc/gen",
    "[[Janek => Janek.nom",
    "lubi] => likes",
    "a => and",
    "[Jerzy => Jerzy.nom",
    "nienawidzi]]? => hates",
  ) #linebreak()
  ‘Who does Janek like and Jerzy hate?’\
  #align(right)[(Dalrymple et al. 2009: (10))]
]

Dalrymple et al. (2009) 对 (204) 提出了一个涉及复杂 case 属性的分析（而非迄今使用的原子值），从而可以解释格同形和特征不确定性。名词 kogo（同样适用于 (203) 中的 Janka）的词汇条目包含格的析取指定：(↑case {acc|gen}) = +，而动词的词汇条目为其宾语指派恰当的格值：lubi 用 (↑obj case acc) = +（没有句子否定时），nienawidzi 用 (↑obj case gen) = +。在这样的分析下，(205) 中的 f-结构对应于 (204)。#footnote[在 Dalrymple et al. (2009) 中，NP 在词汇上把不可能的格值指定为 −。为节省篇幅，(205) 中省略了这些属性—值对。对 obj 而言，它们是：nom −, dat −, inst −, loc −, voc −。]

#ex(205)[
  #align(center)[
    #fs(
      fset(
        fs(
          ("pred", [‘like〈#bi(1), #bi(2)〉’]),
          ("subj", $#bi(1) #fs(("pred", [‘Janek’]), ("case", ["nom"]))$),
          ("obj", $#bi(2) #fs(("pred", [‘who’]), ("case", [$( "acc" [+])$]))$),
        ),
        fs(
          ("pred", [‘hate〈#bi(3), #bi(4)〉’]),
          ("subj", $#bi(3) #fs(("pred", [‘Jerzy’]), ("case", ["nom"]))$),
          ("obj", $#bi(4) #fs(("pred", [‘who’]), ("case", [$( "gen" [+])$]))$),
        ),
      ),
      ("conj", [and]),
    )
  ]
]

回到 (203)：在类 SGF 分析下，第一个并列项的宾格宾语分配到整个并列结构上，因此第一个并列项的宾语会标为宾格，而第二个并列项的宾语会同时标为宾格和属格——这是不理想的。相反，在 Patejuk & Przepiórkowski (2015) 的方案下，格在每个并列项中独立指派（而非从第一个并列项复制），因此 (203) 的 f-结构表示将与 (205) 类似：第一个并列项的宾语只标为宾格，而第二个并列项的宾语只带属格。

#subsec[空缺]

空缺是一种小句层级并列，其中第一个并列项（非空缺并列项，没有空位的并列项）的某些元素被第二个并列项（空缺并列项，带有某些空位的并列项）共享（用下划线标示）。最低限度，主动词被共享，如 (206)，但其某些依存语也可以共享，如 (207)，其中直接宾语（an apple）也被共享。

#ex(206)[
  \[\[Marge #underline[gave] an apple to Lisa\], and \[Homer a donut to Bart\]\].\
  #align(right)[(Patejuk & Przepiórkowski 2017: (1))]
]

#ex(207)[
  \[\[Marge #underline[gave] #underline[an apple] to Lisa\], and \[Homer to Bart\]\].\
  #align(right)[(Patejuk & Przepiórkowski 2017: (2))]
]

#subsubsec[Patejuk & Przepiórkowski (2017) 分析的基础]

Patejuk & Przepiórkowski (2017) 提出了一个 LFG 空缺分析，它依赖两个关键特征：基于集合的并列表示和分配。第一个并列项中的材料（动词及其所有依存语）被分成两部分：共享的和非共享的。共享材料分配到非共享材料的并列上，即包含第一个并列项的非共享材料和第二个并列项中依存语产生的部分 f-结构的集合。

该分析依赖 (208)—(211) 所示的规则。(208) 是空缺的主要并列规则，其中 IP1 是非空缺并列项（定义于 (209)）#footnote[IP1 可以包含否定：句子否定在波兰语中是前缀（尽管它可以被空白与动词分开），因此它是 I 的一部分。然而，空缺并列项中的否定不是前缀（没有动词，被空缺了），并且作为最后一个元素出现——这就是为什么 (210) 中有一个额外的 NEG。]，而 IP 是空缺并列项（见 (210)）#footnote[(210) 中可选的 NEG（句子否定）是 (226) 这类波兰语例子所需要的。]。非空缺并列项（IP1）的每个依存语（DEP，见其定义 (211)）可以被共享或不共享。这是通过在 (209) 中 DEP 上的标注 (↑(local))=↓ 实现的，它解析为两种可能标注之一：↑=↓ 把 DEP 分配到整个并列上（因此所有并列项共享它：非空缺的和空缺的），而 (↑local)=↓ 使它只属于非空缺并列项（它在空缺中不分配到并列上）。最后，(211) 中每个依存语（IP1 和 IP 中的 DEP）被指派恰当的 f-结构标注（包括 GF）。

#ex(208)[
  #align(center)[
    #grid(columns: (auto,) * 5, column-gutter: 0.85em, align: horizon,
      [IP], [$arrow.r$],
      [IP1 #linebreak() $up = down$ #linebreak() $(down "local") in up$],
      [\[, IP\]$""^*$ #linebreak() $arrow.b in arrow.t$],
      [Conj],
      [IP #linebreak() $arrow.b in arrow.t$],
    )
  ]
]

#ex(209)[
  #align(center)[
    #grid(columns: (auto,) * 3, column-gutter: 1.0em, align: horizon,
      [IP1], [$arrow.r$],
      [DEP$""^*$, I #linebreak() $(up ("(local)")) = down$],
    )
  ]
]

#ex(210)[
  #align(center)[
    #grid(columns: (auto,) * 3, column-gutter: 1.0em, align: horizon,
      [IP], [$arrow.r$],
      [\[DEP$""^*$, (I)\] #h(0.6em) (NEG)],
    )
  ]
]

#ex(211)[
  #align(center)[
    #grid(columns: (auto, 1fr), column-gutter: 1.2em, align: (left + top, left + top),
      [DEP],
      [$equiv \{ "NP" | "PP" | "InfP" | \… \}$ #linebreak()
       #box[$(arrow.t \{ "subj" | "obj" \}) = down$] #linebreak()
       #box[$(arrow.t "obl") = down$] #linebreak()
       #box[$(arrow.t "xcomp") = down$]],
    )
  ]
]

这些规则一起产生 (212) 作为对应于 (206) 的 f-结构。

#ex(212)[
  #align(center)[
    #fsz[
      #fs(
        fset(
          fs(
            ("pred", [‘give〈#bi(1), #bi(2), #bi(3)〉’]),
            ("subj", $#bi(1) #fs(("pred", [‘Marge’]))$),
            ("obj", $#bi(2) #fs(("pred", [‘apple’]))$),
            ("obl", $#bi(3) #fs(("pred", [‘Lisa’]))$),
          ),
          fs(
            ("pred", [‘give〈#bi(4), #bi(5), #bi(6)〉’]),
            ("subj", $#bi(4) #fs(("pred", [‘Homer’]))$),
            ("obj", $#bi(5) #fs(("pred", [‘donut’]))$),
            ("obl", $#bi(6) #fs(("pred", [‘Bart’]))$),
          ),
        ),
        ("conj", [and]),
        ("local", $#bi(10)$),
      )
    ]
  ]\
  #align(right)[(Patejuk & Przepiórkowski 2017: (19))]
]

接下来是该分析的过程性直觉，展示 (212) 如何构造。

(213) 是对应于第一个（非空缺）并列项的部分 f-结构，用 (209) 和 (211) 中的规则构造。使用 (211)，第一个并列项的每个依存语被指派恰当的 GF，如 (214)—(216) 所示：Marge 是 subj（主语），an apple 是 obj（宾语），to Lisa 是 obl（斜格）。根据 (209)，主动词被共享（默认具有共中心语标注：↓=↑），而它的每个依存语（DEP）可以被共享或不共享。在 (206) 中，所有依存语的标注都解析为 (↑local)=↓，因此它们不被共享。这得到对应于 IP1 的部分 f-结构 (213)。

#ex(213)[
  #align(center)[
    #fs(
      ("pred", [‘give〈subj, obj, obl〉’]),
      ("local", $#bi(10) #fs(
        ("subj", fs(("pred", [‘Marge’]))),
        ("obj", fs(("pred", [‘apple’]))),
        ("obl", fs(("pred", [‘Lisa’]))),
      )$),
    )
  ]
]

#ex(214)[#align(center)[#fs(("subj", fs(("pred", [‘Marge’]))))]]

#ex(215)[#align(center)[#fs(("obj", fs(("pred", [‘apple’]))))]]

#ex(216)[#align(center)[#fs(("obl", fs(("pred", [‘Lisa’]))))]]

(217) 是对应于第二个（空缺）并列项的部分 f-结构，用 (210) 和 (211) 中的规则构造。使用 (211)，每个依存语（DEP）被指派恰当的 GF，如 (218)—(220) 所示。根据 (210)，空缺并列项（IP）的所有依存语（DEP）具有默认的共中心语标注，因此它们的部分 f-结构被统一，得到 (217) 作为对应于 IP（空缺并列项）的部分 f-结构。

#ex(217)[
  #align(center)[
    #fs(
      ("subj", fs(("pred", [‘Homer’]))),
      ("obj", fs(("pred", [‘donut’]))),
      ("obl", fs(("pred", [‘Bart’]))),
    )
  ]
]

#ex(218)[#align(center)[#fs(("subj", fs(("pred", [‘Homer’]))))]]

#ex(219)[#align(center)[#fs(("obj", fs(("pred", [‘donut’]))))]]

#ex(220)[#align(center)[#fs(("obl", fs(("pred", [‘Bart’]))))]]

最后一步是应用 (208) 中的空缺并列规则。虽然它同时做两件事，但为便于阐述将分成两步呈现。(208) 的第一个效果是产生 (221)——对应于两个并列项的非共享材料并列的部分 f-结构。由于 (208) 中非空缺并列项（IP1）上的 (↓local)∈↑ 标注，其 local 属性的内容被加入集合（非空缺并列项的 f-结构见 (213)）；空缺并列项（IP）上的标准 ↓∈↑ 标注把其 f-结构（见 (217)）加入集合。

#ex(221)[
  #align(center)[
    #fs(
      fset(
        fs(
          ("local", $#bi(10) #fs(
            ("subj", fs(("pred", [‘Marge’]))),
            ("obj", fs(("pred", [‘apple’]))),
            ("obl", fs(("pred", [‘Lisa’]))),
          )$),
        ),
        fs(
          ("subj", fs(("pred", [‘Homer’]))),
          ("obj", fs(("pred", [‘donut’]))),
          ("obl", fs(("pred", [‘Bart’]))),
        ),
      ),
      ("conj", [and]),
    )
  ]
]

(208) 的第二个效果来自 IP1 上的 ↓=↑ 标注，把对应于第一个并列项共享材料的部分 f-结构 (213)#footnote[除主要谓词外，这还包括 local 属性——这是期望的结果（第 5.3.2 节）。] 分配到对应于两个并列项非共享材料并列的 f-结构 (221) 上。这一操作的结果是 (212)：(206) 的最终 f-结构。

#subsubsec[空缺下的分配：与其他现象的互动]

Patejuk & Przepiórkowski (2017) 讨论了所提出的空缺分析（依赖分配）与其他现象之间的互动，包括主谓一致、格指派和异类范畴并列。

与 (206)—(207) 中第一个并列项使用的动词形式（gave）在第二个并列项中也适用（如果出现的话）不同，有些例子中不同并列项需要不同的一致特征，如来自波兰语的 (222)，相应 f-结构见 (223)：

#ex(222)[
  [Polish #h(1.2em)] #ig(
    "[[Lisa => Lisa.nom.f",
    "lubiła => liked.f",
    "Nelsona] => Nelson.acc.m1",
    "a => and",
    "[Nelson => Nelson.nom.m1",
    "lubił => liked.m1",
    "Lisę]]. => Lisa.acc.f",
  ) #linebreak()
  ‘Lisa liked Nelson and Nelson (liked) Lisa.’\
  #align(right)[(Patejuk & Przepiórkowski 2017: (28))]
]

#ex(223)[
  #align(center)[
    #fsz[
      #fs(
        fset(
          fs(
            ("pred", [‘like〈#bi(1), #bi(2)〉’]),
            ("subj", $#bi(1) #fs(("pred", [‘Lisa’]), ("case", ["nom"]), ("gend", ["f"]))$),
            ("obj", $#bi(2) #fs(("pred", [‘Nelson’]), ("case", ["acc"]), ("gend", ["m1"]))$),
          ),
          fs(
            ("pred", [‘like〈#bi(3), #bi(4)〉’]),
            ("subj", $#bi(3) #fs(("pred", [‘Nelson’]), ("case", ["nom"]), ("gend", ["m1"]))$),
            ("obj", $#bi(4) #fs(("pred", [‘Lisa’]), ("case", ["acc"]), ("gend", ["f"]))$),
          ),
        ),
        ("conj", [and]),
        ("local", $#bi(10)$),
      )
    ]
  ]\
  #align(right)[(Patejuk & Przepiórkowski 2017: (29))]
]

上面分析的关键特征是把第一个并列项的动词分配到整个并列上——结果，动词施加的所有约束都被分配。假定标准的 S-V 一致处理（在动词的词汇条目中处理，要求主语满足某些一致约束，如 (224) 中主语必须是单数阴性），这样的要求分配到每个并列项，因此每个并列项的主语都必须满足这些要求。

#ex(224)[#align(center)[$ (arrow.t "subj num") =\_c "sg" and (arrow.t "subj gend") =\_c "f" $]]

这在 (222) 中是有问题的，其中第一个并列项的动词 lubiła ‘liked’ 要求单数阴性主语。虽然 lubiła 与第一个并列项中的 Lisa 兼容，但对第二个（空缺）并列项中的 Nelson 不合适。虽然 Nelson 是单数，但它是阳性——因此会与阳性动词形式 lubił 兼容。

Patejuk & Przepiórkowski (2017) 提供了一个解决方案，将其呈现为概念上类似于单并列项一致（见第 1.4 节）：动词不是与整个主语一致，而是可以与一个指定的并列项作为一致目标一致。所提出的解决方案使用 local 属性来解释第一个并列项（无空位）与空缺并列项之间潜在的 S-V 一致不匹配，local 属性包含第一个并列项的非共享材料。下面的 (225) 是 (224) 的修改版。

#ex(225)[
  #align(center)[
    $ [ %s = (arrow.t "subj") or %s = (arrow.t "local subj") ] and [ (%s "num") =\_c "sg" and (%s "gend") =\_c "f" ] $
  ]
]

虽然 (224) 统一要求主语为单数阴性，(225) 对一致目标（%s）作了析取指定。(225) 中的约束分配到所有并列项，并在每个并列项中独立解析。当 %s 解析为 (↑subj) 时，(225) 与 (224) 效果相同，要求给定并列项的主语满足这些约束——这在 (222) 的第二个并列项中不被满足。然而，当 %s 在第二个并列项中解析为 (↑local subj) 时，相关的一致要求被平凡地满足，因为它们是针对 local 属性内部的 subj（见 f-结构 (223)）进行检验的——而不是针对给定并列项的 subj 属性。

动词施加的约束分配到所有并列项并在每个并列项中独立解析这一事实，使得可以解释空缺中的独立格指派。考虑 (226)，相应 f-结构见 (227)。

#ex(226)[
  [Polish #h(1.2em)] #ig(
    "[[Lisa => Lisa.nom.f",
    "lubiła => liked.f",
    "Nelsona] => Nelson.acc.m1",
    "a => but",
    "[Nelson => Nelson.nom.m1",
    "Lisy => Lisa.gen.f",
    "nie]]. => neg",
  ) #linebreak()
  ‘Lisa liked Nelson, but Nelson didn’t like Lisa.’\
  #align(right)[(Patejuk & Przepiórkowski 2017: (34))]
]

#ex(227)[
  #align(center)[
    #fsz[
      #fs(
        fset(
          fs(
            ("pred", [‘like〈#bi(1), #bi(2)〉’]),
            ("subj", $#bi(1) #fs(("pred", [‘Lisa’]), ("case", ["nom"]), ("gend", ["f"]))$),
            ("obj", $#bi(2) #fs(("pred", [‘Nelson’]), ("case", ["acc"]), ("gend", ["m1"]))$),
          ),
          fs(
            ("pred", [‘like〈#bi(3), #bi(4)〉’]),
            ("subj", $#bi(3) #fs(("pred", [‘Nelson’]), ("case", ["nom"]), ("gend", ["m1"]))$),
            ("obj", $#bi(4) #fs(("pred", [‘Lisa’]), ("case", ["gen"]), ("gend", ["f"]))$),
            ("neg", [+]),
          ),
        ),
        ("conj", [and]),
        ("local", $#bi(10)$),
      )
    ]
  ]\
  #align(right)[(Patejuk & Przepiórkowski 2017: (35))]
]

如前所述（见第 3.5.1 节），简化地说，在波兰语中，标有结构格的宾语在没有句子否定时要求宾格，如果有否定则要求属格。在 (226) 中，第一个并列项的宾语由于没有否定而是宾格，而空缺并列项的宾语由于那里有否定而是属格。相关的析取格约束在每个并列项中独立求值，得到 f-结构表示 (227)。

动词施加的析取约束在空缺下分配到并列结构上这一事实还有另一个有趣后果。如果给定动词允许不同范畴的并列——例如其宾语可以对应于 NP 或 CP，如 (228)——那么第一个并列项的宾语可以是 NP，而空缺并列项的宾语可以是 CP，如 (229)，其 f-结构由 (230) 给出。

#ex(228)[
  [Polish #h(1.2em)] #ig(
    "Lisa => Lisa.nom",
    "chciała => wanted",
    "[[książkę] => book.acc",
    "i => and",
    "[żeby => that",
    "ktoś => somebody.nom",
    "ją => she.acc",
    "przytulił]]. => hug",
  ) #linebreak()
  ‘Lisa wanted a book and that somebody hug her.’\
  #align(right)[(Patejuk & Przepiórkowski 2017: (38))]
]

#ex(229)[
  [Polish #h(1.2em)] #ig(
    "[[Lisa => Lisa.nom",
    "chciała => wanted",
    "książkę] => book.acc",
    "a => and",
    "[Maggie => Maggie.nom",
    "żeby => that",
    "ktoś => somebody.nom",
    "ją => she.acc",
    "przytulił]]. => hug",
  ) #linebreak()
  ‘Lisa wanted a book and Maggie wanted that somebody hug her.’\
  #align(right)[(Patejuk & Przepiórkowski 2017: (39))]
]

#ex(230)[
  #align(center)[
    #fsz[
      #fs(
        fset(
          fs(
            ("pred", [‘want〈#bi(1), #bi(2)〉’]),
            ("subj", $#bi(1) #fs(("pred", [‘Lisa’]), ("case", ["nom"]))$),
            ("obj", $#bi(2) #fs(("pred", [‘book’]), ("case", ["acc"]))$),
          ),
          fs(
            ("pred", [‘want〈#bi(3), #bi(4)〉’]),
            ("subj", $#bi(3) #fs(("pred", [‘Maggie’]), ("case", ["nom"]))$),
            ("obj", $#bi(4) #fs(
              ("pred", [‘hug〈#bi(5), #bi(6)〉’]),
              ("subj", $#bi(5) #fs(("pred", [‘sb’]), ("case", [nom]))$),
              ("obj", $#bi(6) #fs(("pred", [‘she’]), ("case", [acc]))$),
              ("comp-form", ["that"]),
            )$),
          ),
        ),
        ("conj", [and]),
        ("local", $#bi(10)$),
      )
    ]
  ]\
  #align(right)[(Patejuk & Przepiórkowski 2017: (41))]
]

#sec[结语]

基于各种现象，本章讨论了 LFG 中与并列相关的两个关键概念所带来的可能性：基于集合的表示（并列项是集合的元素）以及分配——其效果在两个层级上都很重要（属性与性质）。分配性与非分配属性之间的区分不仅对与一致相关的现象（包括特征分解）至关重要，而且使得可以共享 f-结构的部分（从而实现依存语共享）。本章还讨论了性质（复杂陈述）层级的分配，表明为了解释并列中的析取次范畴化约束这是必要的，这些约束不仅包括范畴，还包括格、介词/补足语化成分形式等特征。

除了一般的并列之外，本章呈现了一系列更具挑战性的并列现象，包括非成分并列（NCC）、异类范畴并列、不同语法功能并列（展示了单小句表示与多小句表示的区别）以及与省略相关的现象，如德语 SGF、共享交织依存语和空缺。还讨论了这些现象之间的一些选定互动。

尽管篇幅可观，本章只能讨论与并列相关的选题中的一部分。特征分解仅非常简要地提及，假定它与一致的关系比与并列的关系更密切。这里没有触及的一个关键问题是并列的语义。Dalrymple et al. (2019: Chapter 16) 是一章专门讨论 LFG 中并列的优秀章节（现象选择不同，提供了丰富的参考文献），广泛涵盖这两个主题。它之所以引人注目，是因为把语义作为其关键组成部分，并给出了 Glue 中的形式化。

#sec[缩略语]

除《莱比锡释义规范》（Leipzig Glossing Conventions）中的缩略语外，本章还使用以下缩略语。

#glist(
  [m1：#h(0.6em)人类阳性（virile）性],
  [m3：#h(0.6em)非生命阳性性],
  [prt：#h(0.6em)小品词],
  [inh：#h(0.6em)固有的],
)

#sec[致谢]

我非常感谢三位匿名审稿人、Mary Dalrymple 和 Adam Przepiórkowski 提供的宝贵反馈，它们使本章早期版本得到了许多改进。

#refhead()

#refitem[Alsina, Alex. 1996. The role of argument structure in grammar: Evidence from Romance (CSLI Lecture Notes). Stanford: CSLI Publications.]

#refitem[Alsina, Alex, K. P. Mohanan & Tara Mohanan. 2005. How to get rid of the comp. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’05 conference, 21–41. Stanford: CSLI Publications.]

#refitem[Asudeh, Ash. 2011. Resumptive Pronouns at the Interfaces. In Alain Rouveret (ed.), Towards a unified theory of resumption, 121–188. John Benjamins.]

#refitem[Bayer, Samuel. 1996. The coordination of unlike categories. Language 72(3). 579–616. DOI: 10.2307/416279.]

#refitem[Belyaev, Oleg. 2023. Grammatical functions in LFG. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 97–161. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185938.]

#refitem[Bîlbîie, Gabriela & Anna Gazdik. 2012. Wh-coordination in Hungarian and Romanian multiple questions. Empirical Issues in Syntax and Semantics 9. 19–36. http://www.cssp.cnrs.fr/eiss9/.]

#refitem[Blevins, James P. 1994. Phrasal coordination. Unpublished manuscript, University of Western Australia.]

#refitem[Börjars, Kersti & Nigel Vincent. 2008. Objects and obj. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’08 conference, 150–168. Stanford: CSLI Publications.]

#refitem[Bresnan, Joan. 1982. The passive in lexical theory. In Joan Bresnan (ed.), The mental representation of grammatical relations, 3–86. Cambridge, MA: The MIT Press.]

#refitem[Bresnan, Joan. 2001. Lexical-Functional Syntax. Oxford: Blackwell.]

#refitem[Bresnan, Joan, Ash Asudeh, Ida Toivonen & Stephen Wechsler. 2016. Lexical-Functional Syntax. 2nd edn. (Blackwell Textbooks in Linguistics 16). Malden, MA: Wiley-Blackwell.]

#refitem[Bruening, Benjamin & Eman Al Khalaf. 2020. Category mismatches in coordination revisited. Linguistic Inquiry 51(1). 1–36. DOI: 10.1162/ling_a_00336.]

#refitem[Chaves, Rui P. & Denis Paperno. 2007. On the Russian hybrid coordination construction. In Stefan Müller (ed.), Proceedings of the 14th international conference on Head-Driven Phrase Structure Grammar, 46–64. Stanford: CSLI Publications. DOI: 10.21248/hpsg.2007.3.]

#refitem[Chomsky, Noam. 1957. Syntactic structures. The Hague: Mouton. DOI: 10.1515/9783110218329.]

#refitem[Crouch, Richard, Mary Dalrymple, Ronald M. Kaplan, Tracy Holloway King, John T. III Maxwell & Paula S. Newman. 2011. XLE Documentation. Xerox Palo Alto Research Center. Palo Alto, CA. https://ling.sprachwiss.uni-konstanz.de/pages/xle/doc/xle_toc.html.]

#refitem[Dalrymple, Mary. 2017. Unlike phrase structure category coordination. In Victoria Rosén & Koenraad De Smedt (eds.), The very model of a modern linguist – In honor of Helge Dyvik, vol. 8, 33–55. Bergen: Bergen Language & Linguistics Studies (BeLLS). DOI: 10.15845/bells.v8i1.1332.]

#refitem[Dalrymple, Mary, Helge Dyvik & Tracy Holloway King. 2004. Copular complements: Closed or open? In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’04 conference, 188–198. Stanford: CSLI Publications. http://csli-publications.stanford.edu/LFG/9/pdfs/lfg04ddk.pdf.]

#refitem[Dalrymple, Mary, Ronald M. Kaplan, John T. III Maxwell & Annie Zaenen (eds.). 1995. Formal issues in Lexical-Functional Grammar. Stanford: CSLI Publications.]

#refitem[Dalrymple, Mary, Tracy Holloway King & Louisa Sadler. 2009. Indeterminacy by underspecification. Journal of Linguistics 45. 31–68. DOI: 10.1017/s0022226708005513.]

#refitem[Dalrymple, Mary & Helge Lødrup. 2000. The grammatical functions of complement clauses. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’00 conference, 104–121. Stanford: CSLI Publications.]

#refitem[Dalrymple, Mary, John J. Lowe & Louise Mycock. 2019. The Oxford reference guide to Lexical Functional Grammar. Oxford: Oxford University Press. DOI: 10.1093/oso/9780198733300.001.0001.]

#refitem[Dyła, Stefan. 1984. Across-the-board dependencies and case in Polish. Linguistic Inquiry 15(4). 701–705.]

#refitem[Frank, Anette. 2002. A (discourse) functional analysis of asymmetric coordination. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’02 conference, 174–196. Stanford: CSLI Publications.]

#refitem[Haug, Dag. 2023. Agreement. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 193–218. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185942.]

#refitem[Kallas, Krystyna. 1993. Składnia współczesnych polskich konstrukcji współrzędnych. Toruń: Wydawnictwo Uniwersytetu Mikołaja Kopernika.]

#refitem[Kaplan, Ronald M. 2017. Preserving grammatical functions in LFG. In Victoria Rosén & Koenraad De Smedt (eds.), The very model of a modern linguist – In honor of Helge Dyvik, 127–142. Bergen: Bergen Language & Linguistics Studies (BeLLS). DOI: 10.15845/bells.v8i1.1342.]

#refitem[Kaplan, Ronald M. & Joan Bresnan. 1982. Lexical-Functional Grammar: A formal system for grammatical representation. In Joan Bresnan (ed.), The mental representation of grammatical relations, 173–281. Cambridge, MA: The MIT Press. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 29–130).]

#refitem[Kaplan, Ronald M. & John T. III Maxwell. 1988. Constituent coordination in Lexical-Functional Grammar. In COLING ’88: Proceedings of the 12th Conference on Computational Linguistics, 303–305. Budapest. DOI: 10.3115/991635.991696. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 199–210).]

#refitem[Kaplan, Ronald M. & John T. III Maxwell. 1996. LFG Grammar Writer’s Workbench. Xerox Palo Alto Research Center. Palo Alto, CA. https://www.researchgate.net/profile/John_Maxwell5/publication/2760068_Grammar_Writer’s_Workbench/links/0c96052405e97928e9000000.pdf.]

#refitem[Maxwell, John T. III & Christopher D. Manning. 1996. A theory of non-constituent coordination based on finite-state rules. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’96 conference. Stanford: CSLI Publications. http://cslipublications.stanford.edu/LFG/1/MaxwellManning.ps.]

#refitem[Mel’čuk, Igor A. 1988. Dependency syntax: Theory and practice. Albany, NY: State University of New York Press.]

#refitem[Patejuk, Agnieszka. 2015. Unlike coordination in Polish: An LFG account. Cracow: Institute of Polish Language, Polish Academy of Sciences. (Doctoral dissertation). http://nlp.ipipan.waw.pl/Bib/pat:15.pdf.]

#refitem[Patejuk, Agnieszka & Adam Przepiórkowski. 2012a. A comprehensive analysis of constituent coordination for grammar engineering. In COLING 12: The 24th International Conference on Computational Linguistics, 2191–2207. Mumbai, India: The COLING 2012 Organizing Committee. http://aclweb.org/anthology/C/C12/C12-1134.pdf.]

#refitem[Patejuk, Agnieszka & Adam Przepiórkowski. 2012b. Lexico-semantic coordination in Polish. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’12 conference, 461–478. Stanford: CSLI Publications.]

#refitem[Patejuk, Agnieszka & Adam Przepiórkowski. 2014a. Control into selected conjuncts. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’14 conference, 448–460. Stanford: CSLI Publications.]

#refitem[Patejuk, Agnieszka & Adam Przepiórkowski. 2014b. In favour of the raising analysis of passivisation. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’14 conference, 461–481. Stanford: CSLI Publications.]

#refitem[Patejuk, Agnieszka & Adam Przepiórkowski. 2015. An LFG analysis of the so-called reflexive marker in Polish. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’15 conference, 270–288. Stanford: CSLI Publications.]

#refitem[Patejuk, Agnieszka & Adam Przepiórkowski. 2016. Reducing grammatical functions in LFG. In Doug Arnold, Miriam Butt, Berthold Crysmann, Tracy Holloway King & Stefan Müller (eds.), Proceedings of the joint 2016 conference on Head-Driven Phrase Structure Grammar and Lexical Functional Grammar, 541–559. Stanford: CSLI Publications.]

#refitem[Patejuk, Agnieszka & Adam Przepiórkowski. 2017. Filling the gap. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’17 conference, 327–347. Stanford: CSLI Publications.]

#refitem[Patejuk, Agnieszka & Adam Przepiórkowski. 2019. Coordination of unlike grammatical functions. In Kim Gerdes & Sylvain Kahane (eds.), Proceedings of the fifth international conference on Dependency Linguistics (DepLing, SyntaxFest 2019), 26–37. Association for Computational Linguistics. DOI: 10.18653/v1/w19-7705.]

#refitem[Patejuk, Agnieszka & Adam Przepiórkowski. 2023. Category mismatches in coordination vindicated. Linguistic Inquiry 54(2). 326–349. DOI: 10.1162/ling_a_00438.]

#refitem[Peterson, Peter G. 1981. Problems with constraints on coordination. Linguistic Analysis 8. 449–460.]

#refitem[Peterson, Peter G. 2004. Coordination: Consequences of a Lexical-Functional account. Natural Language & Linguistic Theory 22(4). 643–679. DOI: 10.1023/b:nala.0000027673.49915.2b.]

#refitem[Przepiórkowski, Adam. 2022. A compositional intersective account of heterofunctional coordination. In John R. Starr, Juhyae Kim & Burak Öney (eds.), Proceedings of Semantics and Linguistic Theory 32, 270–293. DOI: 10.3765/salt.v1i0.5333.]

#refitem[Przepiórkowski, Adam, Mirosław Bańko, Rafał L. Górski & Barbara Lewandowska-Tomaszczyk (eds.). 2012. Narodowy Korpus Języka Polskiego. Warsaw: Wydawnictwo Naukowe PWN.]

#refitem[Przepiórkowski, Adam, Mirosław Bańko, Rafał L. Górski, Barbara Lewandowska-Tomaszczyk, Marek Łaziński & Piotr Pęzik. 2011. National Corpus of Polish. In Zygmunt Vetulani (ed.), Proceedings of the 5th language & technology conference: human language technologies as a challenge for computer science and linguistics, 259–263. Poznań, Poland. http://nlp.ipipan.waw.pl/Bib/prz:etal:11a.pdf.]

#refitem[Przepiórkowski, Adam & Agnieszka Patejuk. 2012. On case assignment and the coordination of unlikes: The limits of distributive features. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’12 conference, 479–489. Stanford: CSLI Publications.]

#refitem[Przepiórkowski, Adam & Agnieszka Patejuk. 2021. Coordinate structures without syntactic categories. In I Wayan Arka, Ash Asudeh & Tracy Holloway King (eds.), Modular design of grammar: Linguistics on the edge, 205–220. Oxford: Oxford University Press. DOI: 10.1093/oso/9780192844842.003.0013.]

#refitem[Sag, Ivan A., Gerald Gazdar, Thomas Wasow & Steven Weisler. 1985. Coordination and how to distinguish categories. Natural Language & Linguistic Theory 3(2). 117–171. DOI: 10.1007/bf00133839.]

#refitem[Sannikov, Vladimir Z. 1979. Sočinitel’nye i sravnitel’nye konstrukcii: ix blizost’, ix sintaksičeskoe predstavlenie I. Wiener Slawistischer Almanach 4. 413–432. https://periodika.digitale-sammlungen.de/wsa/Blatt_bsb00000470,00413.html.]

#refitem[Sannikov, Vladimir Z. 1980. Sočinitel’nye i sravnitel’nye konstrukcii: ix blizost’, ix sintaksičeskoe predstavlenie II. Wiener Slawistischer Almanach 5. 211–242. https://periodika.digitale-sammlungen.de/wsa/Blatt_bsb00000473,00221.html.]

#refitem[Williams, Edwin. 1981. Transformationless grammar. Linguistic Inquiry 12(4). 645–653.]

#refitem[Wunderlich, Dieter. 1988. Some problems of coordination in German. In Uwe Reyle & Christian Rohrer (eds.), Natural language parsing and linguistic theories (Studies in Linguistics and Philosophy 35), 289–316. Dordrecht: Reidel. DOI: 10.1007/978-94-009-1337-0_11.]
