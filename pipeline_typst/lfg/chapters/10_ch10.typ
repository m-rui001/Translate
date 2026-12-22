#import "../template.typ": *

// 与 template.typ 中的 refitem 版式一致
#let refitem(body) = block(width: 100%, above: 0pt, below: 0.42em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.3em, justify: false, leading: 0.72em)
  #set text(size: 8.9pt)
  #body
]

// 本地辅助：规则中纵向排列的节点与标注
#let stack(..cells) = grid(columns: (auto,), row-gutter: 0.16em, align: center, ..cells)

// 本地辅助：规则行（编号、箭头、左成分、间隔、右成分）
#let rgrid(..cells) = grid(
  columns: (auto, auto, auto, 0.55em, auto),
  column-gutter: 0.55em, row-gutter: 0.3em,
  align: (left + top, center + top, left + top, center + top, left + top),
  ..cells
)

// 本地辅助：复杂 f-结构用无边框表格排版，保证嵌套行高与字号
#let fst(..rows) = block(
  stroke: (left: 0.7pt + luma(45)),
  inset: (left: 0.35em, y: 0.08em),
  table(
    columns: (auto, auto), stroke: none,
    align: (left + top, left + top),
    column-gutter: 0.42em, row-gutter: 0.16em,
    ..rows.pos().map(r => {
      if type(r) == array and r.len() == 2 {
        (
          if type(r.at(0)) == str { text(weight: "bold", size: 8.8pt, r.at(0)) } else { r.at(0) },
          block(r.at(1))
        )
      } else {
        (block(r),)
      }
    }).flatten()
  )
)

// 本地辅助：使脚注标记保持行内（与第 1、2 章写法一致）
#let fn(body) = box(footnote(body))

#chap(10, [无界依存])
#byline[罗纳德·M. 卡普兰（Ronald M. Kaplan）]
#affil[斯坦福大学（Stanford University）]

#block(width: 100%, above: 0em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #set text(size: 8.4pt, fill: luma(85))
  Ronald M. Kaplan. 2023. Unbounded dependencies. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 425–481. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185954.
]

#sec[引言]

词汇功能语法的基本语法表征与形式运算，都是为了利用如下事实而设计的：大多数句法依存关系作用于字符串、成分结构或功能结构中邻近的成分。众所周知，语言中还表现出一些句法关系，它们跨越更宽、甚至可能无界的范围。LFG 最早处理这类无界依存关系的方法，是仿照其他框架的短语结构解法建立的。但如今人们普遍认识到，f-结构中所体现的功能构型，能够为这类依存关系如何与小句和句子的局部组织相互作用，提供最简洁的描写与解释。本章综述 LFG 文献以及更广泛的语言学文献中讨论过的许多理论、经验和技术问题。现代 LFG 对无界依存关系的处理，运用了带有路径外标注的功能不确定性（functional uncertainty）——一套经过精心定义的技术手段，能够与 LFG 形式体系的其他方面良好整合。

#sec[话题化：一种简单的无界依存]

无界依存关系的典型例子包括英语及其他语言中的话题化、成分疑问句和关系从句。这些构式中的重要之处在于：主句中的一个成分承担某个语法功能，而该功能由句中可能任意遥远的小句里的动词所支配。例 (1) 的话题化就体现了这一点。

#ex(1)[
  Mary, John claimed that Bill said that Henry called.
]

在 (1) 中，Mary 被理解为 called 的宾语，但它出现在包含该动词谓语的嵌入小句之外。因此，局部的功能等式无法描写这一依存关系，也无法从局部的 c-结构层级中推断出来。若不作进一步规定，嵌入小句的 f-结构将是不完整的。当然，语法可以针对这个特定句子，加入一个带有一长串属性的局部功能依存关系，以便在高层和低层小句之间共享信息。但这类依存关系的标志性特征在于，它们往往是无界的，也就是说嵌入结构的深度可以任意增加，正如 (1) 的下列变体所示：

#ex(2)[
  Mary, John claimed that Bill said that Henry expected to call.
]

英语话题化成分几乎没有形态标记。但在其他语言中，很明显外部成分必须带有与其所指派的小句内语法功能相一致的标记。下列德语例子就展示了这种对应关系：

#ex(3)[
  #text(size: 8.8pt)[德语（Berman 2003）]
  #grid(columns: (auto,) * 9, column-gutter: 0.55em, row-gutter: 0.22em, align: (left, center),
    [Den], [Peter], [glaube], [ich], [hat], [die], [Maria], [eingeladen], [],
    [the.#smallcaps[acc]], [Peter], [believe], [I], [has], [the], [Maria], [invited], [],
  )
  [‘彼得，我认为玛丽邀请了他。’]
]

这里 den Peter 取宾格，是因为 einladen“邀请”带宾格宾语。格标记并不是唯一的连通性效应。反身化限制也会把外部成分记录为在嵌入的 f-结构中履行某个功能，如下列冰岛语例子所示：

#ex(4)[
  #text(size: 8.8pt)[冰岛语]
  #grid(columns: (auto,) * 7, column-gutter: 0.55em, row-gutter: 0.22em, align: (left, center),
    [Sjálfum sér], [held], [ég], [ekki], [að], [Jón], [geðjist.],
    [Himself], [think], [I], [not], [that], [John], [likes.],
  )
  [‘我不认为约翰喜欢他自己。’]
]

在冰岛语中，与其小句主语同指的代词性成分必须采取反身形式（本例中的 sjálfum），以区别于非反身代词（hann）。即使主语在从句之外实现，这一要求也必须得到满足。

作为初步近似，处理这类相互作用最明显的办法，是采用 LFG 对提升构式（Vincent 2023 [本卷]）描写中的那种结构共享。在提升构式中同样存在一个 f-结构成分担任两种角色的情况，例如既是低层小句的主语又是高层小句的宾语。无界依存关系的不同之处在于：高层与低层成分之间可能存在的 f-结构路径，原则上无法用有限的中间功能序列来刻画。

#sec[LFG 的形式化]

LFG 有两类句法表征，而先验地看，并不清楚无界依存关系究竟应当在 c-结构还是在 f-结构中建模。

#subsec[早期基于 c-结构的方法]

在 Kaplan & Bresnan (1982) 中，无界依存关系像当时许多其他框架一样，是通过 c-结构“主脊”来建模的。句子 (1) 的表征示于图 1。#fn[该 c-结构中的节点采用了现代 X′ 范畴标签，而非早期 LFG 论文（如 Kaplan & Bresnan 1982、Kaplan & Zaenen 1989）中的传统标签。不过，我偏离了常见的 X′ 假设，所展示的 c-结构并未塞满那些无分支、非主要、非词汇且功能透明（标注为 ↑ = ↓）的节点。其他范畴（如 C′ 与 VP′）可以出现在 c-结构语法规范中，作为宏论元、虚范畴或元范畴（Kaplan & Maxwell 1996, Crouch et al. 2011），因此仍可用于表述对描写良构 c-结构的上下文无关规则的概括。就此而言，它们与 Dalrymple et al. (2004) 所讨论的 f-结构模板的名称和论元具有同样的解释价值。这些简化的 c-结构与 Bresnan (2001) 的“经济性”概念以及 Lovestrand & Lowe (2017) 的最小短语结构理论相容。]

#figblock(1, [句子 (1) 中的远距离关系在 c-结构中诱发 f-结构共享（依 Kaplan & Bresnan 1982）], [
  #ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 0.84, (
    [CP],
    ([NP #linebreak() #text(size: 7.6pt)[#box[⇓ NP]]], ([N], [Mary])),
    ([IP #linebreak() #text(size: 7.6pt)[#box[↑ = ↓]]],
      ([NP], ([N], [John])),
      ([VP],
        ([V], [claimed]),
        ([CP],
          ([C], [that]),
          ([IP],
            ([NP], ([N], [Bill])),
            ([VP],
              ([V], [said]),
              ([CP],
                ([C], [that]),
                ([IP],
                  ([NP], ([N], [Henry])),
                  ([VP],
                    ([V], [called]),
                    ([NP #linebreak() #text(size: 7.6pt)[#box[NP ⇑ e]]], [#text(size: 8.6pt, style: "italic")[e]])
                  )
                )
              )
            )
          )
        )
      )
    )
  )))
  #text(size: 8.8pt)[（c-结构：前部 NP 与句末空语迹节点由虚线相连）]
  #v(0.25em)
  #align(center)[
    #fst(
      ("topic", "‘Mary’"),
      ("pred", "‘claim〈subj comp〉’"),
      ("subj", fst(("pred", "‘John’"))),
      ("comp", fst(
        ("pred", "‘say〈subj comp〉’"),
        ("subj", fst(("pred", "‘Bill’"))),
        ("comp", fst(
          ("pred", "‘call〈subj obj〉’"),
          ("subj", fst(("pred", "‘Henry’"))),
          ("obj", "‘Mary’（与 topic 共享）")
        ))
      ))
    )
  ]
])

在这一表述中，小句外成分与其小句内功能之间的联系由 (5) 中的 c-结构规则规定。这一分析依赖于这样一个事实：obj 功能被指派给 VP 下的一个 NP（(5c)），并且任何 NP 都可以扩展为一个空的“语迹”节点，在 (5b) 中以 e 表示。

#ex(5)[
  #rgrid(
    [a.], [#box[CP →]],
    stack([NP], [#box[(↑ topic) = ↓]], [#box[↓ = ⇓]]),
    [ ],
    stack([C′], [#box[↑ = ↓]]),
  )
  #rgrid(
    [b.], [#box[NP →]],
    stack([e], [#box[↑ = ⇑]]),
    [ ], [ ]
  )
  #grid(columns: (auto, auto, auto, auto), column-gutter: 0.9em, row-gutter: 0.42em, align: (left + top, center + top, left + top, left + top),
    [c.], [#box[VP →]],
    stack([V], [#box[↑ = ↓]]),
    stack([NP], [#box[(↑ obj) = ↓]])
  )
]

双箭头 ⇑（有界支配元变变量）与 ⇓ 和 ↑、↓ 一样，是元变变量，用来指称特定构型中与 c-结构节点相对应的 f-结构。在给定规则中某个女儿范畴的标注里，↑ 指称母节点所对应的 f-结构，↓ 指称女儿节点所对应的 f-结构。与之不同，双箭头（称为“有界支配元变变量”）匹配在 c-结构中彼此分离、但通过更长的支配路径相关联的节点。于是，前面的 NP 是包含语迹节点的小句的姐妹，而这两个节点之间的支配路径之所以被允许，是因为它不包含那些编码所谓岛限制的节点（见第 8.2 节）。图 1 中的虚线连接了具有匹配双箭头的两个 c-结构节点。随后，c-结构到 f-结构的对应关系便诱发了 f-结构中描绘的共享关系。topic 功能记录了外部成分作为占位符、供语法其他部分后续解释的特殊意义，但在这里它并不参与建立句法联系；第 5 节将重新讨论语篇属性 topic 和 focus 的语法地位。

在本例中，由双箭头连接的两个节点都标为同一个 c-结构范畴 NP，但这并非话题化构式的必然性质。事实上，Kaplan & Bresnan (1982) 注意到，在某些情况下反而要求节点具有不匹配的范畴，如 (6) 所示。例 (6a–b) 表明，CP 补足语可以出现在小句中紧接 think 之后的位置，但不能出现在 think of 之后。相反，处于话题化位置的 CP 补足语只有与 of 之后的规范 NP 位置相关联时才可以接受（(6c–d)）。

#ex(6)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.5em, row-gutter: 0.28em, align: (left, left),
    [a.], [He didn’t think that he might be wrong.],
    [b.], [#sym.ast He didn’t think of that he might be wrong.],
    [c.], [#sym.ast That he might be wrong he didn’t think.],
    [d.], [That he might be wrong he didn’t think of.],
  )
]

面对这类例子，Kaplan & Bresnan (1982) 扩展了他们的节点连接记法，以便处理节点与范畴之间更为复杂的关系。

然而，随后的研究表明，无界依存关系的限制总体上对功能性质而非 c-结构性质更为敏感。Kaplan & Zaenen (1989) 指出，例如在冰岛语中，向 comp 的约束是可能的，但向附加语小句的约束则受到限制，即使这两类嵌入具有相似的 c-结构。他们考察了下列句子：

#ex(7)[
  #text(size: 8.8pt)[冰岛语]
  #grid(columns: (auto,) * 8, column-gutter: 0.5em, row-gutter: 0.22em, align: (left, center),
    [a.], [Jón], [var], [að], [þvo], [gólfið], [eftir], [að],
    [], [John], [was], [at], [wash], [floor.the], [after], [that],
    [], [María], [hafði], [skrifað], [bréfið.], [], [], [],
    [], [Maria], [had], [written], [letter.the], [], [], [],
  )
  [‘约翰正在擦地板，此前玛丽写好了那封信。’]
  #v(0.25em)
  #grid(columns: (auto,) * 8, column-gutter: 0.5em, row-gutter: 0.22em, align: (left, center),
    [b.], [þu], [vonaðist], [til], [að], [hann], [fengi], [bíl.],
    [], [You], [hoped], [for], [that], [he], [will.get], [car],
  )
  [‘你希望他会得到一辆汽车。’]
]

他们论证说，两个嵌入小句都由一个 PP 引导，该 PP 是主要动词在 c-结构中的姐妹，但这些句子的 f-结构不同：在第一个例子中，嵌入小句不是主要动词的论元，而在第二个例子中它是论元。这一差异与 (8) 所示的约束对比相关。

#ex(8)[
  #text(size: 8.8pt)[冰岛语]
  #grid(columns: (1.8em,) + (auto,) * 7, column-gutter: 0.5em, row-gutter: 0.22em, align: (left, center),
    [a.], [∗Þessi], [bréf], [var], [Jón], [að], [þvo], [gólfið],
    [], [this], [letter], [was], [John], [at], [wash], [floor.the],
    [], [eftir], [að], [María], [hafði], [skrifað.], [], [],
    [], [after], [that], [Maria], [had], [written], [], [],
  )
  [‘这封信，约翰正在擦地板，此前玛丽写好了。’]
  #v(0.25em)
  #grid(columns: (1.8em,) + (auto,) * 6, column-gutter: 0.5em, row-gutter: 0.22em, align: (left, center),
    [b.], [Hvaða], [bíl], [vonaðist], [þú], [til], [að],
    [], [Which], [car], [hoped], [you], [for], [that],
    [], [hann], [fengi.], [], [], [], [],
    [], [he], [will.get], [], [], [], [],
  )
  [‘你希望他会得到哪一辆汽车？’]
]

这些冰岛语对比与英语例子 (6) 共同表明，无界依存关系的限制很难用 c-结构范畴和构型来表述。在这两种情况下，都可以用功能性质来构建更为自然的解释：在冰岛语中是论元与附加语之别，在英语中则是谓词 think 对 comp 功能的限制。

总的来说，只有当无界依存关系指派的句内功能满足嵌入谓词的次范畴化要求时，它们才是可接受的。话题化例子 (1) 合语法，是因为谓词 call 次范畴化要求 obj 功能；推测的话题化 (9c) 不合语法，是因为 arrive 是不及物的。

#ex(9)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.5em, row-gutter: 0.28em, align: (left, left),
    [a.], [I think Henry will call Mary.],
    [b.], [#sym.ast I think Henry will arrive Mary.],
    [c.], [#sym.ast Mary I think Henry will arrive.],
  )
]

LFG 中的次范畴化是通过完整性条件与连贯性条件在 f-结构层面定义的，这一事实为考察无界依存关系的功能进路提供了强有力的动机。

额外的动机来自如下事实：无界依存关系在与并列结构相互作用的方式上，与更局部的依存关系相似。句子 (10a) 合语法，是因为 dedicate 同时次范畴化要求一个 obj 和一个旁格功能 obl#sub[θ]，而 (10b) 不可接受，是因为 bake 不次范畴化要求 obl#sub[θ]。LFG 中的语法功能会分配到并列集的所有并列项上（Bresnan et al. 1985, Kaplan & Maxwell 1988b, Dalrymple & Kaplan 2000, Patejuk 2023 [本卷]），因此并列结构 (10c) 与未并列的情形一样违反连贯性。话题化 (10d) 同样不合语法，而最简单的解释是：外部短语的小句内功能以通常方式分配到了两个谓词上。

#ex(10)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.5em, row-gutter: 0.28em, align: (left, left),
    [a.], [John dedicated a pie to Bill.],
    [b.], [#sym.ast John baked a pie to Bill.],
    [c.], [#sym.ast John dedicated and baked a pie to Bill.],
    [d.], [#sym.ast To Bill, John dedicated and baked a pie.],
  )
]

#subsec[功能指派的不确定性]

基于上述考虑，Kaplan & Zaenen (1989) 提出了一种主要借助 f-结构概念来刻画无界依存关系性质的方法。图 1 中特定例子由支配元变变量所诱发的 f-结构共享，可以直接由备择规则 (11a) 中的 f-描写标注来规定。即使不使用像 (5b) 这样的 c-结构规则来提供语迹 NP，这一点也成立。相反，一个无语迹的 c-结构构型由备择的 VP 规则 (11b) 许可；该规则独立地也是分析不及物动词小句所需要的。

#ex(11)[
  #rgrid(
    [a.], [#box[CP →]],
    stack([NP], [#box[(↑ topic) = ↓]], [#box[(↑ comp comp obj) = ↓]]),
    [ ],
    stack([C′], [#box[↑ = ↓]]),
  )
  #rgrid(
    [b.], [#box[VP →]],
    stack([V], [#box[↑ = ↓]]),
    []
  )
]

#figblock(2, [句子 (1) 的无界关系直接定义在 f-结构中，路径由蓝色属性串 comp comp obj 标出（依 Kaplan & Zaenen 1989）], [
  #ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 0.84, (
    [CP],
    ([NP], ([N], [Mary])),
    ([IP],
      ([NP], ([N], [John])),
      ([VP],
        ([V], [claimed]),
        ([CP],
          ([C], [that]),
          ([IP],
            ([NP], ([N], [Bill])),
            ([VP],
              ([V], [said]),
              ([CP],
                ([C], [that]),
                ([IP],
                  ([NP], ([N], [Henry])),
                  ([VP], ([V], [called])))))))))
  )))
  #v(0.25em)
  #align(center)[
    #fst(
      ("topic", "‘Mary’"),
      ("pred", "‘claim〈subj comp〉’"),
      ("subj", fst(("pred", "‘John’"))),
      ([#text(fill: rgb(31, 95, 176))[comp]], fst(
        ("pred", "‘say〈subj comp〉’"),
        ("subj", fst(("pred", "‘Bill’"))),
        ([#text(fill: rgb(31, 95, 176))[comp]], fst(
          ("pred", "‘call〈subj obj〉’"),
          ("subj", fst(("pred", "‘Henry’"))),
          ([#text(fill: rgb(31, 95, 176))[obj]], "‘Mary’（与 topic 共享）")
        ))
      ))
    )
  ]
])

(11a) 中较长路径上的语法功能与图 2 中 f-结构里的蓝色属性相匹配，从而为句子 (1) 建立了预期的联系。然而，对于句子 (2) 中的依存关系，则需要一个更长、额外包含 xcomp 的等式；而且，在话题 NP 所在的位置上，并不清楚两个等式中的哪一个应当被选中，才能匹配后续小句的 f-结构嵌入。事实上，由于无界依存关系的深度原则上没有界限，为了涵盖外部 NP 与句内功能之间所有可能的联系，将有无限多个等式可供选择。

Kaplan & Zaenen (1989) 通过扩展 LFG 功能描写的记法与解释，解决了句内功能指派的无界不确定性。Kaplan & Bresnan (1982) 引入了单个属性的函数应用表达式的基本格式与满足条件 (12a)，并且为记法方便，给出了属性路径的左结合扩展 (12b)，其中 (12c) 定义了空串的基础情形。条件 (12d) 由一组 f-结构元素中的成员满足，而后来补充的 (12e) 则是 LFG 分配性并列理论的基础，如上面的 (10) 所示。

#ex(12)[
  #grid(columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.3em, align: (left + top, left + top),
    [属性满足条件], [],
    [a.], [#box[$(f a) = v$] 当且仅当 #box[$f$] 是 f-结构，#box[$a$] 是属性且 #box[$⟨a, v⟩ ∈ f$]。],
    [b.], [#box[$(f a σ) = v$] 当且仅当 #box[$a σ$] 是属性串且 #box[$((f a) σ) = v$]。],
    [c.], [#box[$(f e) = v$] 当且仅当 #box[$f = v$]（#box[$e$] 表示空串）。],
    [集合满足条件], [],
    [d.], [#box[$v ∈ f$] 当且仅当 #box[$f$] 是集合且 #box[$v$] 属于 #box[$f$]。],
    [e.], [
      #grid(columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.22em, align: (left, left),
        [#box[$(f a) = v$] 当且仅当 #box[$f$] 是集合且], [],
        [], [若 #box[$a$] 是分配属性，#box[$(g a) = v$] 对所有 #box[$g ∈ f$] 成立],
        [], [若 #box[$a$] 是非分配属性，#box[$⟨a, v⟩ ∈ f$]])
    ]
  )
]

Kaplan & Zaenen (1989) 首先把单串规定 (12b) 推广到属性串集合，如 (13a) 所示。

#ex(13)[
  #grid(columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.3em, align: (left + top, left + top),
    [功能不确定性], [],
    [a.], [
      若 Paths 是属性串的集合，
      #box[$(f "Paths") = v$] 当且仅当 #box[$((f a) "Suff"(a, "Paths")) = v$]，其中
      #box[$"Suff"(a, "Paths") = {σ ∣ a σ ∈ "Paths"}$]。
      （即 Paths 中以属性 #box[$a$] 开头的串的后缀集合）
    ],
    [b.], [#box[$(f ∈) = v$] 当且仅当 #box[$v ∈ f$]，其中 #box[$∈$] 是特殊的“属性”。]
  )
]

哪些路径可能产生完整且连贯的句内功能指派，这种不确定性在这种表述中由路径语言里各种备选串之间的选择来表示。例如，若一个语言至少包含串 comp comp obj 和 comp comp xcomp obj，就足以解释两个话题化句子 (1–2)。根据 (13b)，如果路径上特殊的属性 ∈ 与一个 f-结构集合相遇，路径就可以继续穿过该集合中任意自由选定的元素。

路径串的有限枚举，本质上只是规定有限析取的一种简洁方式，还不能表达这些依存关系的无界性质。但 Kaplan & Zaenen (1989) 更进一步，允许路径集合成为可能包含无限多个串的正则语言。这类语言可以规定为出现在规则和词汇条目标注中的正则表达式。规则 (14) 扩展了规则 (11) 中的特定标注，使其不仅能解释例子 (1–2)，还能解释具有任意深度 comp 嵌入的话题化。

#ex(14)[
  #rgrid(
    [], [#box[CP →]],
    stack([NP], [#box[(↑ topic) = ↓]], [#box[$(↑ "comp"^∗ "obj") = ↓$]]),
    [ ],
    stack([C′], [#box[↑ = ↓]]),
  )
]

这种不确定性语言中无限多条路径的每一条，都以若干 comp 开头——Kaplan 和 Zaenen 称之为“体”（body）——最后以 obj 结尾（“底”，bottom）。规则 (15) 通过放宽外部短语的范畴并扩大不确定性语言中的路径集合，涵盖了更大范围的英语话题化模式。#fn[在基于移位的框架中，话题化及其他构式中位于小句之外的 c-结构短语通常称为依存关系的“填充语”（filler），而假想的语迹节点的串位置则称为“空位”（gap）。这一传统术语可以转译到 LFG 的功能解释中，但须加一项说明：填充语指的不是外部短语，而是与之对应的 f-结构；空位则是该 f-结构在句内的功能指派。空位功能（或在基于语迹的分析中空节点的位置）的规范串位置通常用下划线标出，仅作为读者理解预期解释的指南。]

#ex(15)[
  #rgrid(
    [], [#box[CP →]],
    stack([XP], [#box[(↑ topic) = ↓]], [#box[$(↑ "TopicPaths") = ↓$]]),
    [ ],
    stack([C′], [#box[↑ = ↓]]),
  )
  其中 TopicPaths 为 #box[{"comp", "xcomp", "adj"(∈)}∗ ["gf" − "comp"]]
]

正如 Kaplan 和 Zaenen 所讨论的，CP 在此规则中可以作为泛称 XP 范畴的一种实现，因而为 (6c–6d) 中话题化的 think 补足语提供了 c-结构。每条不确定性路径底部的相对差 [gf–comp] 排除了 comp，但包括 obj、subj、obl#sub[θ]、adj 以及其他所有功能。于是，短小且仅位于底部的路径串 comp 就不能用于不可接受的例子 (6c)。在此表达式的主体中加入 xcomp，则允许底部功能嵌入在时态补足语和不定式补足语的混合之下。给定 (13b)，adj 与 ∈ 选项为英语句子 (16) 提供了分析（例子取自 Dalrymple 2001）；冰岛语的路径语言中大概不会出现 adj。

#ex(16)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.5em, row-gutter: 0.28em, align: (left, left),
    [a.], [Julius teaches his class in this room.],
    [b.], [This room Julius teaches his class in.],
    [c.], [In this room Julius teaches his class.],
  )
]

关于 TopicPaths 及其他路径语言的进一步扩展和限制，将在后面各节讨论。

功能不确定性已经成为 LFG 中描写无界依存关系的主要技术手段。不确定性语言可以用正则表达式的基本运算符来定义：连接、并（花括号）、可选（圆括号）以及 Kleene 星号与 Kleene 加号重复。事实上，由于正则语言对交与补运算封闭，属性路径的集合可以由 LFG c-结构规则右侧所允许的同一类正则谓词的任意布尔组合来规定（见 Kaplan & Maxwell 1996, Crouch et al. 2011）。这包括上面的相对差算子 [gf–comp]，以及与之等价但更简洁的项补谓词 \comp。因此，描写不同语言中广泛构式的路径语言，可以表达为分别编码独立语言学概括的简单公式的组合，后续各节将加以说明。同样重要的是，已有研究表明，当 LFG 形式体系扩展了正则路径语言后，功能描写的可满足性仍然是可判定的（如 Kaplan & Maxwell 1988a, Backofen 1993）。

#sec[成分疑问句]

英语成分疑问句与话题化相似之处在于，小句外短语的 f-结构被指派给其姐妹小句内部某一层级的语法功能。填充语与其句内功能之间依存路径的可能性也类似，但还有一个额外要求：填充语要么必须是一个疑问（wh）代词，要么必须包含一个疑问代词。(17) 中的间接疑问句例子说明了其中一些可能性。

#ex(17)[
  I wonder ...
  #grid(columns: (1.5em, 1fr), column-gutter: 0.5em, row-gutter: 0.26em, align: (left, left),
    [a.], [who John thinks Henry will call.],
    [b.], [which lawyer John thinks Henry will call.],
    [c.], [whose friend John thinks Henry will call.],
    [d.], [whose lawyer’s friend John thinks Henry will call.],
    [e.], [from whom John thinks Mary will get a call.],
    [f.], [when John will call Mary.],
    [g.], [#sym.ast this lawyer John thinks Henry will call.],
    [h.], [#sym.ast he John thinks Henry will call.],
  )
]

Kaplan & Bresnan (1982) 提议用属性 focus（区别于话题化属性 topic）作为疑问构式交际蕴含的占位符，并另设属性 q 把疑问代词置于规范位置，以供后续解释。(18) 展示了 (17b) 中嵌入式疑问句带有这些属性的 f-结构构型。

#ex(18)[
  #align(center)[
    #fst(
      ("focus", fst(("pred", "‘lawyer’"), ("num", "pl"), ("spec", fst(("pred", "‘which’"), ("prontype", "wh"))))),
      ("q", ""),
      ("pred", "‘think〈subj comp〉’"),
      ("subj", fst(("pred", "‘John’"))),
      ("comp", fst(
        ("pred", "‘call〈subj obj〉’"),
        ("tense", "future"),
        ("subj", "‘Henry’"),
        ("obj", "")
      ))
    )
  ]
]

这里 focus 的值被表示为一个 f-结构集合。因此，它可以容纳可能原位出现的其他英语疑问词的贡献 (19a)，也可以容纳其他语言可能允许的位于句首的多个疑问词 (19b)。

#ex(19)[
  #grid(columns: (1.5em, 1fr), column-gutter: 0.5em, row-gutter: 0.4em, align: (left, top),
    [a.], [I wonder who John thinks would like to get what.],
    [b.], [
      #text(style: "italic")[Hungarian]（取自 Mycock 2007）\
      #grid(columns: (auto, auto, auto, auto, auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.2em, align: center,
        [Ki], [ki-t], [ki-nek], [mutat-ott], [be?], [vm], [],
        [who-#smallcaps[nom]], [who-#smallcaps[acc]], [who-#smallcaps[dat]], [introduce-past-def.3sg], [vm], [], []
      )\
      ‘谁把谁介绍给了谁？’
    ],
  )
]

嵌入式疑问句 (17b) 的 f-结构 (18) 由规则 (20) 指派。FocusPaths 不确定性解析为一条蓝色属性序列，它把整个填充语 f-结构与其句内（非 comp）功能联系起来，这一点与话题化相同。取自 WhPaths 的绿色路径则把 q 确立为填充语内部的一个成分。与 WhPro 的交进一步确保 q 是疑问代词：给定路径外 =#sub[c] 约束，任何 WhPaths 串末端的 f-结构，只有在其也包含特征 [prontype wh] 时才可接受。路径外标注将在第 8.1 节讨论，并在那里由 (55) 定义。

#ex(20)[
  #rgrid(
    [], [#box[CP →]],
    stack(
      [XP],
      [#box[$↓ ∈ (↑ "focus")$]],
      [#box[$(↑ "FocusPaths") = ↓$]],
      [#box[$(↑ q) = (↓ "WhPaths" \& "WhPro")$]]
    ),
    [ ],
    stack([IP], [#box[↑ = ↓]])
  )
  #align(right)[
    #grid(columns: (auto, auto), column-gutter: 0.6em, row-gutter: 0.22em, align: (right, left),
      [其中], [#box[$"FocusPaths" = \{"comp", "xcomp", "adj"(∈)\}^∗ \\ "comp"$]],
      [], [#box[$"WhPaths" = \{"spec"^∗, "obj"\}$]],
      [], [#box[$"WhPro" = "gf"^∗ ["gf" (→ "prontype") =_c "wh"]$]],
    )
  ]
]

当然，在更完整的处理中，不确定性语言 FocusPaths 与 WhPaths 还会补充适当的旁格、附加语及其他语法功能构型。

英语 c-结构构型中位于句首的短语，是引入 FocusPaths 不确定性表达式的可能诱因（触发子），它随后必须解析为该焦点短语在句内的恰当语法功能。在普通话中，疑问代词出现在原位，即嵌入小句中由常规小句级规则指派恰当功能的位置。Huang (1993) 讨论了下列例子。

#ex(21)[
  #text(size: 8.8pt)[普通话]
  #grid(columns: (auto,) * 7, column-gutter: 0.55em, row-gutter: 0.22em, align: (left, center),
    [Zhangsan], [xiwang], [Lisi], [gen], [shei], [xue], [yuyanxue?],
    [Zhangsan], [hope], [Lisi], [gen(with)], [who], [learn], [linguistics],
  )
  [‘张三希望李四跟谁学语言学？’]
]

这里不需要用无界不确定性来确立句内功能，事实上 c-结构中也没有自然的位置可以像 (20) 那样规定 FocusPaths 联系。但 Huang 指出，该代词仍然必须与某个包含它的 f-结构相连，以便为语义和语篇解释建立必要的辖域。他提议在疑问代词的词汇条目中加入一个解析到更高层 f-结构的不确定路径语言。依照这一提议，词汇条目 (22) 把疑问代词放入某个小句的 focus 集合中，而该小句可通过（特定于普通话的）FocusPaths 集合中的一条路径从该代词到达。

#ex(22)[
  `shei: ↑ ∈ ((FocusPaths ↑) focus)`
]

这里使用了由内向外函数应用 (23a) 的形式手段，它最初由 Kaplan (1988) 引入，随后由 Halvorsen & Kaplan (1988) 扩展到不确定路径语言 (23b)。

#ex(23)[
  #grid(columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.3em, align: (left + top, left + top),
    [由内向外函数应用], [],
    [a.], [#box[$(σ f) = g$] 当且仅当 #box[$σ$] 是属性串且 #box[$(g σ) = f$]。],
    [b.], [#box[$("Paths" f) = g$] 当且仅当 Paths 是属性串集合且 #box[$(g "Paths") = f$]。]
  )
]

在这种情况下，也存在引发不确定性的明确诱因，即疑问代词词汇条目。相比之下，在基于语迹的无界依存理论中，附着于空节点的由内向外不确定性通常没有局部证据来触发（如 Bresnan 2001, Bresnan et al. 2016）。

#sec[语法化的语篇功能？]

Kaplan & Bresnan (1982) 引入了属性 topic 与 focus，以便把不同无界依存构式的填充语区分出来，并与其句内语法功能的确立分开。这些 f-结构属性被假定用来表示语义与语篇语法成分后续解释所需的句法特征，并且在后来的一些工作中作为“语法化的语篇功能”（grammaticized discourse functions）保留下来（如 Bresnan & Mchombo 1987）。其他章节描述了语义表征（Asudeh 2023 [本卷]）和信息结构（Zaenen 2023 [本卷]）的明确理论的后续发展，以及 LFG 的对应架构（Kaplan 1987, 1995）如何提供一个统一框架，把这类独立模块与语法的核心成分整合起来。那些章节以及 Dalrymple et al. (2019) 所综述的文献表明，topic、focus 这类语篇功能的蕴含可以在信息结构（i-结构）特征中加以阐明，例如 ±new、±prom(inent)，以及其他有助于管理语义内容如何从说话人传递到听话人的潜在 i-结构概念。

就话题化和疑问构成的句外短语而言，如果它们不同的语篇蕴含可以转移到 i-结构，那么或许就不再需要用专门的 topic 和 focus 属性在 f-结构中标记它们。于是，为了记录两种构式中的外部成分，Asudeh (2004, 2012) 提议只用一个“叠加功能”udf（“Unbounded Dependency Function”，无界依存功能），Alsina (2008) 建议用属性 op（“operator”，算子），Dalrymple et al. (2019) 则使用属性 dis（“dislocated”，移位）。Snijders (2015) 走得更远，质疑两种构式的填充语 f-结构除了在其句内位置之外是否还需要存在。这个问题在 King (1997) 较早且更一般的论证中已见端倪：语篇焦点应当表示在独立的信息结构模块中。如果这些语篇功能不与其他句法特征互动，并且不需要它们就能标示句内功能的 i-结构语篇地位，那么这些语法化功能在 f-结构中造成的杂乱就可以完全消除。下面我将探讨这种可能性。

对应架构旨在促进理论模块化，使语言描写的不同成分能以各自最自然的方式组织起来，并避免把概念上无关的基本构件混在单一表征中而造成的复杂与混乱。Dalrymple & Nikolaeva (2011) 提议用 (24) 中图示的对应函数把 f-结构与 i-结构联系起来（另见 Dalrymple et al. 2019）。投射 σ 把 f-结构中的单位映射到语义结构中的意义构造子，投射 ι 则把意义构造子映射到信息结构中相关联的属性。

#ex(24)[
  #align(center)[
    #canvas(length: 1cm, {
      let lbl(x, y, body, size: 8.8pt) = draw.content((x, y), text(size: size, body))
      let ar(x1, y1, x2, y2, name, nx, ny) = {
        draw.line((x1, y1), (x2, y2), mark: (end: ">", fill: luma(20), scale: 0.5), stroke: 0.55pt + luma(30))
        draw.content((nx, ny), text(size: 8.2pt, name))
      }
      lbl(0, 1.0, [c-结构])
      lbl(3.6, 1.0, [f-结构])
      lbl(7.2, 1.0, [s-结构])
      lbl(10.8, 1.0, [i-结构])
      ar(1.1, 1.0, 3.0, 1.0, [#box[$phi$]], 2.0, 1.22)
      ar(4.7, 1.0, 6.6, 1.0, [#box[$sigma$]], 5.6, 1.22)
      ar(8.3, 1.0, 10.2, 1.0, [#box[$iota$]], 9.2, 1.22)
    })
    #text(size: 8.4pt)[（对应关系，取自 Dalrymple & Nikolaeva 2011）]
  ]
]

给定这种安排，且不在 f-结构中引入任何特殊特征，投射的复合 ι ∘ σ ∘ φ 就可以用来表达如下事实：话题化构式中的填充语被解释为 i-结构的话题。按照这种组织方式，句法模块与信息模块之间的抽象接口在 (25a) 所示的话题化规则 (15) 的修订版中得以明确。原来对 topic 功能的指派已由 (25b) 中定义的 topic 模板调用所取代（关于模板解释价值的更多内容，见 Dalrymple et al. 2004 的讨论）。

#ex(25)[
  #rgrid(
    [a.], [#box[CP →]],
    stack([XP], [#box[@(topic ↑ ↓)]], [#box[$(↑ "TopicPaths") = ↓$]]),
    [ ],
    stack([C′], [#box[↑ = ↓]]),
  )
  #grid(columns: (auto, auto), column-gutter: 0.5em, row-gutter: 0.24em, align: (left, left),
    [b.], [#box[$"topic"("scope", "topic") ≡ @("i-topic" "scope" σ ι "topic" σ ι)$]]
  )
]

模板 i-topic 是独立的信息结构话题理论的占位符，其细节对句法模块是隐藏的；但用 f-结构指称 ↑ 和 ↓ 替换模板参数 scope 与 topic，就清楚地表明，解释话题所需的信息由外部短语携带。#fn[当然，如果原来的 f-结构 topic 属性有用，也可以通过备择定义 (i) 轻松恢复。
  #grid(columns: (auto, auto), column-gutter: 0.5em, row-gutter: 0.24em, align: (left, left),
    [(i)], [#box[$"topic"("scope", "topic") ≡ ("scope" "topic") = "topic"$]],
    [(ii)], [#box[$"topic"("scope", "topic"/"focus") ≡ "topic" ∈ ("scope" "dis")$]]
  )
  定义 (ii) 产生 Dalrymple et al. (2019) 为 topic 与 focus 两者所规定的通用 dis 表征。集合值提示，从句法上看话题不容易被访问。]

下标 σ ι 是 LFG 标注中表示投射复合的惯用记法。与图 2 中为句子 (1) 展示的结构相比，这就产生了 (26) 中的三模块关系。

#ex(26)[
  #grid(columns: (1.12fr, 1fr), column-gutter: 0.9em, align: (center + horizon, center + horizon), row-gutter: 0.35em)[
    #ctreebox(above: 0.05em, below: 0.05em, ctree(spread: 0.92, (
      [CP],
      ([NP], ([N], [Mary])),
      ([IP],
        ([NP], ([N], [John])),
        ([VP],
          ([V], [claimed]),
          ([CP], [#text(size: 8.2pt)[that Bill said that Henry called]])
        )
      )
    )))
  ][
    #fst(
      ("pred", "‘claim〈subj comp〉’"),
      ("subj", fst(("pred", "‘John’"))),
      ("comp", fst(
        ("pred", "‘say〈subj comp〉’"),
        ("subj", fst(("pred", "‘Bill’"))),
        ("comp", fst(
          ("pred", "‘call〈subj obj〉’"),
          ("subj", fst(("pred", "‘Henry’"))),
          ("obj", fst(("pred", "‘Mary’")))
        ))
      ))
    )
  ]
  #grid.cell(colspan: 2, align(center)[
    #text(size: 8.4pt)[（左：c-结构；右：f-结构，经 φ 与 c-结构对应，并经 ι ∘ σ 与 i-结构中的 i-topic(scope topic) 对应）]
  ])
]

注意，这个 f-结构中既没有 topic，也没有结构共享。填充语 f-结构只出现在其句内功能的位置上，投射线表明 c-结构短语如何通过 f-结构间接地与 i-结构中的话题相关联。

规则 (27a) 是对成分疑问句规则 (20) 的类似修订。(27b) 中定义的三位模板 FocusQ，使疑问代词的性质可供 i-结构解释使用，此外还提供关于焦点成分及其辖域的信息。

#ex(27)[
  #rgrid(
    [a.], [#box[CP →]],
    stack([XP], [#box[@(FocusQ ↑ ↓ (↓ "WhPaths" & "WhPro"))]], [#box[$(↑ "FocusPaths") = ↓$]]),
    [ ],
    stack([IP], [#box[↑ = ↓]]),
  )
  #grid(columns: (auto, auto), column-gutter: 0.5em, row-gutter: 0.24em, align: (left, left),
    [b.], [#box[$"FocusQ"("scope", "focus", "q") ≡ @("i-FocusQ" "scope" σ ι "focus" σ ι "q" σ ι)$]]
  )
]

这就为间接疑问句 (17a) 产生了 (28) 中展示的关系。

#ex(28)[
  #scale(62%, reflow: true)[
  #grid(columns: (1.1fr, 1fr), column-gutter: 0.9em, align: (center + horizon, center + horizon))[
    #ctreebox(above: 0.05em, below: 0.05em, ctree(spread: 0.95, (
      [CP],
      ([NP], ([Det], [which]), ([N], [lawyer])),
      ([IP], [#text(size: 8.2pt)[John thinks Henry will call]])
    )))
  ][
    #fst(
      ("pred", "‘think〈subj comp〉’"),
      ("subj", fst(("pred", "‘John’"))),
      ("comp", fst(
        ("pred", "‘call〈subj obj〉’"),
        ("tense", "future"),
        ("subj", "‘Henry’"),
        ("obj", fst(("pred", "‘lawyer’"), ("num", "pl"), ("spec", fst(("pred", "‘which’"), ("prontype", "wh")))))
      ))
    )
  ]
  #grid.cell(colspan: 2, align(center)[
    #text(size: 8.4pt)[（经 ι ∘ σ 与 i-结构中的 i-FocusQ(scope focus q) 对应）]
  ])
  ]
]

这个简化的 f-结构中既没有集合值的 focus 属性，也没有结构共享：该构式的语篇蕴含被转移到了独立的 i-结构模块。这一点很有吸引力，因为它利用对应架构简化了句法表征，但这种安排的完整后果仍有待研究。

#sec[tough 构式]

英语的 tough 形容词（easy、hard、difficult、impossible……）引发只涉及一种不确定性的无界依存关系，这一点与话题化相同；但它们既不同于话题化，也不同于成分疑问句：单个短语向由两个小句中的谓词支配的语法功能提供信息。这些形容词次范畴化要求一个主语和一个开放的 to-补足语。如果补足语具有简单的及物谓词，该形容词的主语就被理解为补足语的宾语，而补足语的宾语不能另行实现。基本模式见 (29)。

#ex(29)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.5em, row-gutter: 0.28em, align: (left, left),
    [a.], [Moths seem tough to kill. #h(0.8em) （比较：It seems tough to kill moths.）],
    [b.], [Moths are tough (for someone) to kill.],
    [c.], [#sym.ast Moths are tough to kill moths.],
    [d.], [#sym.ast Moths are tough to arrive.],
  )
]

人们也普遍接受，该形容词的 subj 可以充当直接补足语内部任意不确定深度处小句中的 obj，如 (30) 中的例子所示。

#ex(30)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.5em, row-gutter: 0.28em, align: (left, left),
    [a.], [Moths are tough to plan to kill.],
    [b.], [This book is hard to get her to avoid reading. #h(0.5em)（Dalrymple & King 2000）],
    [c.], [Kim would be difficult for me to persuade Robin to attempt to deal with. #h(0.5em)（Hukari & Levine 1991）],
    [d.], [Mary is tough for me to believe that John would ever marry. #h(0.5em)（Kaplan & Bresnan 1982）],
    [e.], [Kim is difficult to sit next to. #h(0.5em)（Grover 1995）],
  )
]

这种无界依存关系还不同于话题化之处在于：不确定性是由这一特定类形容词的词汇条目所键控的，而非由描述泛称 c-结构短语构型的规则键控。不确定性语言本身也颇不相同。这些路径以不与 comp 交替的 xcomp 序列开头 (31a–b)，并且只以 obj 结尾，而不以任何非 comp 语法功能结尾 (31c–d)。底部的 obj 前面可以出现旁格 (30c)、comp (30d)，或一组附加语中的成员 (30e)。

#ex(31)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.5em, row-gutter: 0.28em, align: (left, left),
    [a.], [#sym.ast Mary is tough that John would ever marry.],
    [b.], [#sym.ast Mary is difficult for me to believe that John wanted to plan to marry.],
    [c.], [#sym.ast Tuesday would be difficult to take the exam. #h(0.5em)（Dalrymple & King 2000）],
    [d.], [#sym.ast Mary is tough for me to believe would ever marry John.],
  )
]

这些可能性在 (32) 所示的词汇不确定性中得到了表达。

#ex(32)[
  #grid(columns: (auto, auto), column-gutter: 0.5em, row-gutter: 0.3em, align: (left, left),
    [tough], [A #h(0.5em) #box[$(↑ "pred") = "‘tough〈xcomp〉subj’"$]],
    [], [A #h(0.5em) #box[$(↑ "subj") = (↑ "xcomp" "ToughPaths")$]],
    [], [其中 ToughPaths = #box[$"xcomp"^∗ \{"obl"_θ, "comp", "adj" ∈\} "obj"$]],
  )
]

这就产生了 (33) 所示的外层联系，即句子 (30a) 所对应的 f-结构（内层线表示 plan 的局部功能控制关系）。

#ex(33)[
  #align(center)[
    #fst(
      ("subj", fst(("pred", "‘moth’"), ("num", "pl"), ("case", "nom"))),
      ("pred", "‘tough〈xcomp〉subj’"),
      ("xcomp", fst(
        ("subj", fst(("pred", "‘pro’"))),
        ("pred", "‘plan〈xcomp〉subj’"),
        ("xcomp", fst(
          ("subj", ""),
          ("pred", "‘kill〈subj obj〉’"),
          ("obj", "（与主句 subj 共享）")
        ))
      ))
    )
  ]
]

tough 不确定性在形容词的 subj 与其补足语内部某处的 obj 之间建立了同一关系。其效果是：主句 subj 的谓词及所有其他 f-结构属性也出现在嵌入的 obj 中。(34) 中的例子表明，这可能导致共享的格特征出现不一致的值。

#ex(34)[
  They/∗Them are tough to kill.\
  It is tough to kill ∗they/them.
]

这个连通性问题在文献中受到了一些关注（如 Hukari & Levine 1991, Dalrymple & King 2000）。Dalrymple & King (2000) 提议通过取消两个 f-结构值的功能同一性来避免这个问题。他们不是把 tough 的 subj 直接与嵌入的 obj 联系起来，而是依赖 subj 与 tough 直接补足语中一个语法化的代词性话题之间的强制回指关系。随后，正是该话题 f-结构与嵌入的 obj 由不确定性等同起来，如 (35a) 所阐明。#fn[Dalrymple & King (2000) 把直接补足语的功能指派为 comp 而非 xcomp，其理由与当前讨论无关。他们还论证 tough 的 subj 是题元性的，但这里我遵循 Kaplan & Bresnan (1982) 所建议的提升/非题元表征。就无界依存关系问题而言，这也是一个无关紧要的差别。] 这种两步联系保留了预期的语义蕴含，同时诉诸语法的指称成分，从而不仅抑制了格的传播，也抑制了所有其他句法特征的传播。(35b) 中的条目则仅通过断言 subj 与嵌入的 obj 只共享同一个唯一实例化的 pred，就达到了同样的效果，而无需依赖回指或显式语法化的话题。#fn[由于通常假定 subj 映射到 i-结构显著性的一个位置，因此为了正确解释，(35b) 中调用 topic 模板也许并非必要。]

#ex(35)[
  #grid(columns: (auto, auto), column-gutter: 0.5em, row-gutter: 0.3em, align: (left, left),
    [a.], [tough #h(0.4em) A #h(0.4em) #box[$(↑ "pred") = "‘tough〈xcomp〉subj’"$]],
    [], [A #h(0.4em) #box[$(↑ "xcomp" "topic" "pred") = "‘pro’"$]],
    [], [A #h(0.4em) #box[$(↑ "xcomp" "topic") = (↑ "xcomp" "ToughPaths")$]],
    [b.], [tough #h(0.4em) A #h(0.4em) #box[$(↑ "pred") = "‘tough〈xcomp〉subj’"$]],
    [], [A #h(0.4em) #box[$(↑ "subj" "pred") = (↑ "xcomp" "ToughPaths" "pred")$]],
    [], [A #h(0.4em) #box[$@("topic" (↑ "xcomp") (↑ "subj"))$]],
  )
]

词汇条目 (35a) 会把 f-结构 (36a) 指派给句子 (29b)，其中虚线表示回指关系。条目 (35b) 则指派 f-结构 (36b)。

#ex(36)[
  #align(center)[
    #text(size: 8.8pt)[a. 与 subj 的回指约束]
    #v(0.15em)
    #fst(
      ("subj", fst(("pred", "‘moth’"), ("num", "pl"), ("case", "nom"))),
      ("pred", "‘tough〈xcomp〉subj’"),
      ("xcomp", fst(
        ("topic", fst(("pred", "‘pro’"), ("case", "acc"))),
        ("subj", fst(("pred", "‘pro’"))),
        ("pred", "‘kill〈subj obj〉’"),
        ("obj", "（回指 topic / subj）")
      ))
    )
    #v(0.55em)
    #text(size: 8.8pt)[b. subj 与 obj 的 pred 共享]
    #v(0.15em)
    #fst(
      ("subj", fst(("pred", "‘moth’"), ("num", "pl"), ("case", "nom"))),
      ("pred", "‘tough〈xcomp〉subj’"),
      ("xcomp", fst(
        ("subj", fst(("pred", "‘pro’"))),
        ("pred", "‘kill〈subj obj〉’"),
        ("obj", fst(("pred", ""), ("case", "acc")))
      ))
    )
  ]
]

这些解法都支持预期的语义解释，同时避免了格的冲突。但它们都允许所有其他句法特征自由变化，甚至包括性、人称等可能进入一致关系模式而格并不参与的固有特征。

一个更精确的备择方案基于 (37) 中定义的限制算子。它允许放松对特定特征（如格）的相容性要求，同时仍强制所有其他未提及特征保持一致。

#ex(37)[
  限制的定义：（Kaplan & Wedekind 1993）\
  若 #box[$f$] 是 f-结构且 #box[$a$] 是属性，则 #box[$f$] 受 #box[$a$] 的限制是 f-结构 #box[$f \\ a = {⟨s, v⟩ ∈ f ∣ s ≠ a}$]。
]

受属性 #box[$a$] 限制的 f-结构 #box[$f$] 包含 #box[$f$] 的所有属性—值对，但不包括属性 #box[$a$] 及其值。Zaenen & Kaplan (2002) 曾用这种形式手段来抑制德语功能控制中不想要的格冲突。在 (38) 中，它被用来从 tough 的 subj 与嵌入 obj 之间的无界词汇不确定性中排除格。于是，那种特定的不相容性被消除，而所有其他特征仍然共享（并且可能冲突）。

#ex(38)[
  #grid(columns: (auto, auto), column-gutter: 0.5em, row-gutter: 0.3em, align: (left, left),
    [tough], [A #h(0.5em) #box[$(↑ "pred") = "‘tough〈xcomp〉subj’"$]],
    [], [A #h(0.5em) #box[$(↑ "subj") \\ "case" = (↑ "xcomp" "ToughPaths") \\ "case"$]],
    [], [A #h(0.5em) #box[$@("topic" (↑ "xcomp") (↑ "subj"))$]],
  )
]

格限制所引发的逻辑 f-结构关系在 (39) 中明确展示：

#ex(39)[
  #align(center)[
    #fst(
      ("subj", fst(("pred", "‘moth’ᵢ"), ("num", "pl"), ("case", "nom"))),
      ("pred", "‘tough〈xcomp〉subj’"),
      ("xcomp", fst(
        ("subj", fst(("pred", "‘pro’"))),
        ("pred", "‘kill〈subj obj〉’"),
        ("obj", fst(("pred", "‘moth’ᵢ"), ("num", "pl"), ("case", "acc")))
      ))
    )
    #v(0.15em)
    #text(size: 8.8pt)[右侧是跨越功能不确定性而共享的受格限制 f-结构：]
    #fst(
      ("pred", "‘moth’ᵢ"),
      ("num", "pl")
    )
  ]
]

右侧是跨越功能不确定性而共享的受格限制 f-结构。它包含 subj 与 xcomp obj 的值，使它们具有除格之外全部相同的句法特征。

同样的逻辑关系可以用 (40) 中简略的图形约定更直观地描绘。虽然该图中的灰色括号在形式上并非语言表征的一部分，但它们突出了：受限制的无界依存关系所诱发的功能同一性，仅存在于所围起的 subj 与 xcomp obj f-结构的真子集之间。

#ex(40)[
  #align(center)[
    #fst(
      ("subj", [#text(fill: luma(120), size: 12pt)[\[]#fst(("pred", "‘moth’"), ("num", "pl")) #h(0.25em) case nom#text(fill: luma(120), size: 12pt)[\]]]),
      ("pred", "‘tough〈xcomp〉subj’"),
      ("xcomp", fst(
        ("subj", fst(("pred", "‘pro’"))),
        ("pred", "‘kill〈subj obj〉’"),
        ("obj", [#text(fill: luma(120), size: 12pt)[\[]#h(0.35em)case acc#text(fill: luma(120), size: 12pt)[\]]]),
      ))
    )
  ]
]

总之，英语 tough 构式涉及两个语法功能之间的无界联系：主句中的 subj 和嵌入其补足语中的 obj。虽然这可能在小句特定的格特征值之间造成不想要的 f-结构冲突，但如果回指关系打破跨小句的功能同一性，或者只共享 pred 值，这种潜在冲突就可以避免。另一种解法使用 f-结构限制算子，只抑制格特征，而不干扰其他一致关系模式。

#sec[关系从句]

英语关系从句把 tough 构式的双重功能指派与成分疑问句的双重不确定性结合了起来，如 (41) 所示。#fn[如前所述，表示“空位”位置的下划线只是为读者提供预期解释的指南。至于它是否还应标示句法表征中空节点的存在，则是一个相当不同的问题，将在第 8.3 节讨论。]

#ex(41)[
  The shop [[the owner of which] [Sue knows #underline[ ]] #underline[ ]] sells books.
]

就功能指派而言，shop 既被理解为基质谓词 sells 的主语，又被理解为 owner 的（旁格）宾语。就不确定性而言，句首 owner 短语的 f-结构在本例中是 knows 的宾语，但它也可以与更深层补足语中的某个功能绑定。而关系代词 which 也可以出现在句首短语内部任意深度的位置。Ross (1967) 所说的“ Pied-piping（随伴移位）”例子 (42a–d) 展示了关系代词可能出现的一些位置；例子 (42e) 表明关系代词必须出现在某处。

#ex(42)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.5em, row-gutter: 0.28em, align: (left, left),
    [a.], [The man who we elected ...],
    [b.], [The woman to whom we gave the book ...],
    [c.], [The boy whose book Bill said was stolen ...],
    [d.], [Reports the height of the lettering on the covers of which the government prescribes ... #h(0.5em)（Ross 1967）],
    [e.], [#sym.ast The shop the owner of the car Sue knows sells books.],
  )
]

f-结构 (43) 列出了句子 (41) 的重要语法关系。句首短语的句内功能不确定性由 RelTopicPaths 中的蓝色 obj 路径解析，并且该短语也映射到 i-结构话题。关系代词则凭借 RelHeadPaths 中绿色路径上的属性被确定为小句的中心语（实线）。中心语与名词谓词之间的虚线表示强制回指控制联系，如同 tough 的 f-结构 (36a) 那样，以避免可能源于双重功能指派的任何类格不一致。

#ex(43)[
  #align(center)[
    #fst(
      ("pred", "‘sell〈subj obj〉’"),
      ("tense", "present"),
      ("subj", fst(
        ("pred", "‘shop’"),
        ("def", "+"),
        ("num", "sg"),
        ("case", "nom"),
        ("adj", fst(
          ("head", fst(("pred", "‘pro’"), ("prontype", "rel"))),
          ("pred", "‘know〈subj obj〉’"),
          ("tense", "present"),
          ("subj", fst(("pred", "‘Sue’"), ("num", "sg"), ("case", "nom"))),
          ("obj", fst(
            ("pred", [‘owner〈obl#sub[θ]〉’]),
            ([obl#sub[θ]], fst(("obj", ""))),
            ("num", "sg"),
            ("def", "+"),
            ("case", "acc")
          ))
        ))
      )),
      ("obj", fst(("pred", "‘book’"), ("num", "pl"), ("case", "acc"))),
    )
    #v(0.1em)
    #text(size: 8.4pt)[（adj 中的中心语经虚线回指控制与 subj 的 pred 相连；subj 与 obj 经 ι ∘ σ 投射到 i-结构的 i-topic）]
  ]
]

这一 f-结构由 (44) 中的规则与词汇条目导出。根据规则 (44a)，单个关系从句的 f-结构被加入 NP 的附加语集合；通过 NP 范畴的递归，可以允许多个从句的 NP。规则 (44b) 描写关系从句自身的内部结构。句首短语的 f-结构通过 RelTopicPaths 中的一条路径与其句内功能相联系，并且也由 topic 模板投射到 i-结构话题。顶部的 head 被设为某条 RelHeadPaths 末端所要求的关系代词。虚线回指联系并非在句法中建立。

#ex(44)[
  #rgrid(
    [a.], [#box[NP →]],
    stack([NP], [#box[↑ = ↓]]),
    [ ],
    stack([CP], [#box[$↓ ∈ (↑ "adj")$]]),
  )
  #rgrid(
    [b.], [#box[CP →]],
    stack([XP], [#box[@("topic" ↑ ↓)]], [#box[$(↑ "RelTopicPaths") = ↓$]], [#box[$(↑ "head") = (↓ "RelHeadPaths" \& "RelPro")$]]),
    [ ],
    stack([C′], [#box[↑ = ↓]]),
  )
  #align(right)[
    #grid(columns: (auto, auto), column-gutter: 0.6em, row-gutter: 0.22em, align: (right, left),
      [其中], [#box[$"RelTopicPaths" = \{"comp", "xcomp", ...\}^∗ \\ "comp"$]],
      [], [#box[$"RelHeadPaths" = \{"spec"^∗, [("obl"_θ) "obj"]^∗\}$]],
      [], [#box[$"RelPro" = "gf"^∗ ["gf" (→ "prontype") =_c "rel"]$]],
    )
  ]
  #grid(columns: (auto, auto), column-gutter: 0.5em, row-gutter: 0.24em, align: (left, left),
    [c.], [which #h(0.4em) Pro #h(0.4em) #box[$(↑ "pred") = "‘pro’"$] #h(0.4em) #box[$(↑ "prontype") = "rel"$]]
  )
]

句子 (45) 展示了一种英语关系从句模式，它不由规则 (44b) 导出。

#ex(45)[
  The books (that) the shop sells #underline[ ] are expensive.
]

这个句子中的嵌入小句并不以外部 XP 话题短语开头。相反，(44b) 的 XP 位置要么由补足语化词 that 填充，要么完全为空；无论哪种情况，都没有显式的关系代词来触发回指解释。(46) 中的备择 CP 扩展解释了这些 c-结构构型，通过引入一个空代词来模拟回指联系，并把中心语属性的值直接确定为句内功能。

#ex(46)[
  #rgrid(
    [], [#box[CP →]],
    stack(
      [#box[that | e]],
      [#box[@("topic" ↑ (↑ "head"))]],
      [#box[$(↑ "RelTopicPaths") = (↑ "head")$]],
      [#box[$(↑ "head" "pred") = "‘pro’"$]]
    ),
    [ ],
    stack([C′], [#box[↑ = ↓]])
  )
]

这为 (45) 中关系化的基质主语 NP 产生了 (47) 中的 f-结构（现在省略了那些大概默认把中心语映射到 i-结构话题的投射箭头）。

#ex(47)[
  #align(center)[
    #fst(
      ("pred", "‘book’"),
      ("num", "sg"),
      ("def", "+"),
      ("case", "nom"),
      ("adj", fst(
        ("head", fst(("pred", "‘pro’"))),
        ("pred", "‘sell〈subj obj〉’"),
        ("tense", "present"),
        ("subj", fst(("pred", "‘shop’"), ("num", "sg"), ("def", "+"), ("case", "nom"))),
        ("obj", "")
      ))
    )
  ]
]

中心语 ‘pro’ 是这种普遍接受的关系从句分析的关键成分。在这一解释下，中心名词与其小句内角色之间的语义联系是在没有直接句法关系的情况下建立的。其优点在于不会产生任何双重功能句法特征值之间不想要的不一致（参看 tough 的回指解法）。然而，Falk (2010) 对这种他称为“回指中介”（anaphorically mediated）的分析提出了若干反对意见。

其攻击路线之一是 (48) 中的对比。虽然习语 make headway 中的词 headway 可以作关系从句的中心语 (48a)，但它不能在其他情况下作指称代词的先行词 (48b)。

#ex(48)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.5em, row-gutter: 0.28em, align: (left, left),
    [a.], [Mary praised the headway that John made.],
    [b.], [#sym.ast Mary always praises headway when John makes it.],
  )
]

另一条论据是（援引 Maxwell 1979），他指出，在 Keenan & Comrie (1979) 的名词短语可及性层级数据库所列的 49 种语言中，没有代词引导的关系从句相当常见。他用若干语言的例子来说明这一点，包括 (49) 中的例子（英译中的 that 是补足语化词，而非代词）。

#ex(49)[
  #text(size: 8.8pt)[a. 希伯来语（取自 Falk 2010）]
  #grid(columns: (auto,) * 5, column-gutter: 0.55em, row-gutter: 0.22em, align: (left, center),
    [meabed], [hatamlilim], [s̆e], [Bill], [maadif.],
    [processor], [def.texts], [comp], [Bill], [prefers],
  )
  [‘比尔更喜欢的那款文字处理器’]
  #v(0.25em)
  #text(size: 8.8pt)[b. 日语（取自 Keenan & Comrie 1979）]
  #grid(columns: (auto,) * 9, column-gutter: 0.5em, row-gutter: 0.22em, align: (left, center),
    [Watashi], [wa], [sono], [otoko], [ga], [tataita], [inu], [o], [miru.],
    [I], [top], [that], [man], [nom], [struck], [dog], [acc], [see],
  )
  [‘我看见了那个男人打的那条狗。’]
]

有些语言（如英语）允许关系从句带或不带关系代词，但日语等其他语言中根本不存在关系代词。因此，Falk 提出，没有中介代词的关系从句是跨语言的典型情况，而像 (41) 这样的英语例子与其说是规则，不如说是例外。他总结道，关于中心语依存关系的普遍解释不应依赖回指约束机制。

于是，Falk (2010) 提出了一种关于关系化 NP 的 f-结构与小句中心语 f-结构之间联系的非回指中介解释。限制算子被用来防止选定特征发生冲突，其思路与上面 (38) 中的 tough 分析一致。他的提议实质上是给关系从句引入规则 (44a) 增加一个等式，把 NP 的（受限）f-结构与从句的（受限）中心语等同起来 (50)。#fn[属性 head 对于 Falk 更偏语义的 oper 属性和更接近以往基于回指解法的 relpro 属性来说是中立的。]

#ex(50)[
  #rgrid(
    [], [#box[NP →]],
    stack([NP], [#box[↑ = ↓]]),
    [ ],
    stack([CP], [#box[$↓ ∈ (↑ "adj")$]]),
  )
  #align(center)[#box[$(↑ \\ \{"case", "adj"\}) = (↓ "head") \\ \{"case", "adj"\}$]]
]

这允许 NP 与关系中心语的格特征不一致；包含关系的 adj 集合也受到限制，以避免循环性带来的技术混乱。修改后的规则既出现在带关系代词的关系从句推导中，也出现在不带关系代词的关系从句推导中。带有包含代词的句首 XP 短语的英语小句仍由规则 (44b) 导出，但关系代词不再引入自己的代词性 pred (51a)。相反，中心语显式地共享中心名词的 pred，从而建立语义联系。规则 (46) 也被简化，因为不再需要空 ‘pro’ 来补偿句首 XP 的缺失 (51b)。

#ex(51)[
  #grid(columns: (auto, auto), column-gutter: 0.5em, row-gutter: 0.3em, align: (left, left),
    [a.], [which #h(0.4em) Pro #h(0.4em) #box[$(↑ "prontype") = "rel"$]],
  )
  #rgrid(
    [b.], [#box[CP →]],
    stack(
      [#box[that | e]],
      [#box[@("topic" ↑ (↑ "head"))]],
      [#box[$(↑ "head") = (↑ "RelTopicPaths")$]]
    ),
    [ ],
    stack([C′], [#box[↑ = ↓]])
  )
]

有了这些修订，关系化 NP shop 在 (41) 中得到 f-结构 (52a)，book 在 (45) 中得到 f-结构 (52b)。

#ex(52)[
  #align(center)[
    #text(size: 8.8pt)[a.]
    #v(0.1em)
    #fst(
      ("", fst(("pred", "‘shop’"), ("num", "sg"), ("def", "+"))),
      ("case", "nom"),
      ("adj", fst(
        ("head", fst(("pred", "‘shop’"), ("prontype", "rel"))),
        ("pred", "‘know〈subj obj〉’"),
        ("tense", "present"),
        ("subj", fst(("pred", "‘Sue’"), ("num", "sg"), ("case", "nom"))),
        ("obj", fst(
          ("pred", [‘owner〈obl#sub[θ]〉’]),
          ([obl#sub[θ]], fst(("obj", ""))),
          ("num", "sg"),
          ("def", "+")
        ))
      ))
    )
    #v(0.6em)
    #text(size: 8.8pt)[b.]
    #v(0.1em)
    #fst(
      ("", fst(("pred", "‘book’"), ("num", "sg"), ("def", "+"))),
      ("case", "nom"),
      ("adj", fst(
        ("head", ""),
        ("pred", "‘sell〈subj obj〉’"),
        ("tense", "present"),
        ("subj", fst(("pred", "‘shop’"), ("num", "sg"), ("def", "+"), ("case", "nom"))),
        ("obj", "")
      ))
    )
  ]
]

在这些结构中，受限中心语 f-结构之间的联系严格局限于局部。小句内部的联系则是无界的，如来自 RelTopicPaths 与 RelHeadPaths 不确定性语言路径的彩色属性所示。

#sec[对不确定性路径的进一步限制]

在现代 LFG 理论中，特定无界依存关系是否可接受，首先且主要取决于不确定性路径语言中的属性串。但这些依存关系之所以给语言描写带来挑战，还因为它们在各种构式和不同语言中还受到与其他结构性质的二阶相互作用的制约。依存关系及其穿过的短语有时必须与特殊的形态或音系特征值相协调（第 8.1 节）。某些语言中彼此独立的依存关系不能穿过相同的 f-结构，从而产生岛效应（第 8.2 节）。无界依存关系当然通过语法常规的 c-结构规则和 f-结构标注间接地与词序相关，但它们也可能对额外的线性顺序限制敏感（第 8.3 节）。

#subsec[对中间 f-结构的标记]

Zaenen (1983) 讨论了许多语言；在这些语言中，位于填充语与其句内功能之间路径上的 f-结构，其形式不同于不在无界依存关系辖域内的 f-结构。她具体考察了爱尔兰语和吉库尤语，但此后文献中又讨论了更多情形（如 van Urk 2020）。这里我只关注该现象的爱尔兰语例子，如 (53) 中的对比所示（数据最初来自 McCloskey 1979）。#fn[在语言学文献中，补足语化词 a 通常写作 aL 或 aN，表明它触发后续词上的弱化音变（lenition）或鼻化音变（nasalization）。]

#ex(53)[
  #text(size: 8.8pt)[爱尔兰语中依路径而定的补足语化词选择]
  #grid(columns: (1.5em,) + (auto,) * 10, column-gutter: 0.45em, row-gutter: 0.2em, align: (left, center),
    [a.], [Deir], [siad], [goN/∗aL], [síleann], [an], [t-athair], [goN/∗aL], [bpósfaidh], [Síle], [é.],
    [], [Say], [they], [that], [thinks], [the], [father], [that], [will-marry], [Sheila], [him],
  )
  [‘他们说父亲认为希拉会嫁给他。’]
  #v(0.3em)
  #grid(columns: (1.5em,) + (auto,) * 7, column-gutter: 0.5em, row-gutter: 0.2em, align: (left, center),
    [b.], [An], [fear], [aL/∗goN], [deir], [siad], [a], [shíleann],
    [], [The], [man], [that], [say], [they], [that], [thinks],
    [], [an], [t-athair], [aL/∗goN], [phósfaidh], [Síle], [], [],
    [], [the], [father], [that], [will-marry], [Sheila], [], [],
  )
  [‘他们所说的父亲认为希拉会嫁的那个男人。’]
]

不在约束路径上的嵌入补足语 (53a) 由补足语化词 goN 而非 aL 引导，而关系从句依存关系穿过的补足语 (53b) 则要求 aL。如果所有且仅有依存路径上居中的 f-结构被标记上区别性附加特征 [ubd gap]（表示“有缺口的无界依存”，gapped unbounded dependency），这一模式就能得到简单解释。于是，该特征可供补足语化词的词汇标注 (54) 检验。#fn[这是 Dalrymple et al. (2019) 及其他文献中出现的 ldd（“long distance dependency”，长距离依存）特征的重新拼写。Ash Asudeh（个人通信）论证说，ubd 是更准确的名称，因为这些构式的某些实例实际上相当短。Falk (2009) 为相关的路径标记目的提出了特征 whpath。]

#ex(54)[
  #grid(columns: (auto, auto), column-gutter: 0.5em, row-gutter: 0.35em, align: (left, left),
    [爱尔兰语补足语化词], [],
    [aL], [C #h(0.5em) #box[$(↑ "ubd")$]],
    [goN], [C #h(0.5em) #box[$¬(↑ "ubd")$]],
  )
]

如果 aL 与一个没有 ubd 特征的 comp 同现，正向存在约束将无法满足；而如果该特征存在，goN 的负向存在约束则会失败。

Zaenen (1983) 在原始的 Kaplan & Bresnan (1982) c-结构无界依存表述（第 3.1 节）中工作，她在句子界限节点上以逐次循环的方式添加 f-结构标记特征（在她那里是 bnd）。在现代功能框架中，基本不确定性在沿路径穿过居中的 f-结构时不会留下足迹，但可以通过向正则表达式的属性添加路径外标注来表明其存在。路径外约束最初由 Kaplan & Maxwell (1996) 和 Crouch et al. (2011) 形式化；另见 Dalrymple et al. (2019)。路径外标注是附着在普通功能指称中某个属性上的功能描写，很像传统描写附着在 c-结构范畴上。区别在于，路径外标注可以使用元变变量 ← 与 →，以代替（或附加于）↑ 与 ↓。它们分别被实例化为包含被标注属性的 f-结构，以及该属性在包含它的 f-结构中的值。形式定义见 (55)。

#ex(55)[
  路径外标注\
  #box[$(f a_D) = v$] 当且仅当 #box[$(f a) = v$] 且 #box[$D ⟨←/f, →/v⟩$] 得到满足，其中 #box[$D$] 是功能描写，#box[$D ⟨←/f, →/v⟩$] 是把 #box[$D$] 中的 ← 替换为 #box[$f$]、→ 替换为 #box[$v$] 的结果。
]

这一定义扩展了原始函数应用指称 (12a) 的记法与意义，因而直接延续到功能不确定性的路径语言（参看 (13a)）。

路径外标注最初用于对爱尔兰语补足语化词标记的功能解释，该研究由 Mary Dalrymple、Ronald Kaplan、John Maxwell 和 Annie Zaenen 在未发表的研究中发展；Dalrymple (2001) 提供了这一进路的首个已发表解释。实质上，(56a) 中定义的不确定性表达式在每个居中的 f-结构处插入 ubd 特征，而不对路径上的语法功能施加任何进一步限制。然后，RelTopicPaths 图式 (56b) 应用正则语言交集，标出另行规定的任何路径语言的属性。

#ex(56)[
  #grid(columns: (auto, auto), column-gutter: 0.5em, row-gutter: 0.3em, align: (left, left),
    [a.], [#box[$"Mark" = "gf"^∗ ["gf" (← "ubd") = "gap"] "gf"$]],
    [b.], [#box[RelTopicPaths = [ ... ] & Mark]],
  )
]

路径外标注在 (57) 中的 comp 旁添加 ubd 特征，而 (57) 是句子 (53b)（的英语释义）的 f-结构；随后词汇约束 (54) 保证了补足语化词的恰当分布。

#ex(57)[
  #align(center)[
    #fst(
      ("", fst(("pred", "‘man’"), ("num", "sg"), ("def", "+"))),
      ("adj", fst(
        ("head", ""),
        ("pred", "‘say〈subj comp〉’"),
        ("subj", fst(("pred", "‘pro’"), ("num", "pl"))),
        ("comp", fst(
          ("pred", "‘think〈subj comp〉’"),
          ("subj", fst(("pred", "‘father’"), ("num", "sg"), ("def", "+"))),
          ("comp", fst(("pred", "‘marry〈subj obj〉’"), ("subj", fst(("pred", "‘Sheila’"))), ("obj", ""))),
          ("ubd", "gap")
        )),
        ("ubd", "gap")
      ))
    )
  ]
]

Asudeh (2012) 讨论了 McCloskey (2002) 所描写的更复杂的爱尔兰语关系从句模式。一般而言，如果沿途每个居中从句都标记为 aL，则中心名词被指派一个没有表层实现的句内功能（空位），如 (57)。但如果由 aN 触发的鼻化音变出现在沿途任何小句上，那么额外的 ubd 标记就被暂停，中心语必须与该小句或更下层中明确出现的复指代词绑定。McCloskey (2002) 用 (58) 中的关系从句说明了这一模式。

#ex(58)[
  #text(size: 8.8pt)[爱尔兰语]
  #grid(columns: (auto,) * 8, column-gutter: 0.5em, row-gutter: 0.22em, align: (left, center),
    [aon], [duine], [a], [cheap], [sé], [a], [raibh], [],
    [any], [person], [aL], [thought], [he], [aN], [was], [],
    [ruainne], [tobak], [aige], [], [], [], [], [],
    [scrap], [tobacco], [at-him], [], [], [], [], [],
  )
  [‘他所认为的、身上有一点烟草碎屑的任何人’]
]

这就促成了 (59a) 中更精细的标记语言版本。这里如以前一样，不确定性路径的任意（可能为空的）前缀上的 f-结构被标记为 [ubd gap]。但在路径上的任何一点，嵌入 f-结构的标记值都可以可选地切换为 res(umptive)（复指）。(59b) 中的语言 Resolve 与之相交后，只有当选择了 res 值时，才强制不确定性解析为复指代词。

#ex(59)[
  #grid(columns: (auto, auto), column-gutter: 0.5em, row-gutter: 0.3em, align: (left, left),
    [爱尔兰语缺口标记（含复指）], [],
    [a.], [#box[$"Mark" = "gf"^∗ [(← "ubd") = "gap"] ("gf"^∗ [(← "ubd") = "res"])$]],
    [b.], [#box[$"Resolve" = "gf"^∗ ["gf" (← "ubd") = "res" "iff" (→ "prontype") =_c "res"]$]],
    [c.], [#box[RelTopicPaths = [ ... ] & Mark & Resolve]],
  )
]

随后，词汇标注 (60) 确保沿途的补足语化词与底部不确定性解析方式正确相关。

#ex(60)[
  #grid(columns: (auto, auto), column-gutter: 0.5em, row-gutter: 0.3em, align: (left, left),
    [aL], [C #h(0.5em) #box[$(↑ "ubd") =_c "gap"$]],
    [aN], [C #h(0.5em) #box[$(↑ "ubd") =_c "res"$]],
  )
]

对于关系从句 (58)，这一分析产生简写的 f-结构 (61)。

#ex(61)[
  #align(center)[
    #fst(
      ("", fst(("pred", "‘person’"))),
      ("adj", fst(
        ("head", fst(("pred", ""), ("prontype", "res"))),
        ("pred", "‘think〈subj comp〉’"),
        ("subj", fst(("pred", "‘pro’"))),
        ("comp", fst(
          ("pred", "‘have〈subj obj〉’"),
          ("subj", ""),
          ("obj", fst(("pred", "‘scrap’"))),
          ("ubd", "res")
        )),
        ("ubd", "gap")
      ))
    )
  ]
]

Asudeh (2012) 对这一模式及其他爱尔兰语关系从句模式提供了另一种处理。在他的解释中，整个中心语 f-结构（而不仅仅是一个原子特征）在路径上的每个小句中都被实例化。在这种逐次循环的 comp 到 comp 安排中，中心语尤其出现在 aN 补足语化词小句中，然后由 aN 的词汇标注启动一个新的不确定性，在该处建立代词绑定。相比之下，标记策略 (59a) 把从空位到代词的转换提供为单一不确定性语言中由特征控制的任意选择。它允许空位和代词都以相同的端到端方式绑定，而无需任何中间着陆点。这产生了一个不那么杂乱的 f-结构，同时主张特定中心语的特征不与任何中间小句的性质相互作用。

对爱尔兰语而言，与无界依存路径相互作用的是补足语化词的选择。Zaenen (1983) 和 Dalrymple (2001) 所引用的吉库尤语数据显示，中间 f-结构中的动词也可能对依存关系的存在敏感。这种效应在英语中也能看到：无界依存关系可以自由穿过某些动词的补足语 (62a)，而（至少对某些说话人而言）另一些动词的补足语则充当屏障 (62b)。

#ex(62)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.5em, row-gutter: 0.28em, align: (left, left),
    [a.], [Mary, we thought that Henry called.],
    [b.], [#sym.ast Mary, we whispered that Henry called.],
  )
]

像 think 这样的动词称为桥动词（bridge verbs），而 whisper 属于非桥动词。若把 (56a) 中较简单的 Mark 应用于英语不确定性路径集合，则行为差异可由 (63b) 中的负向存在约束来解释。#fn[Dalrymple et al. (2019) 通过把 whisper 上的负定义等式 (↑ ldd) = – 与不确定性中的路径外负值约束 (↑ ldd) ≠ – 配对，形式化了桥接限制。于是，ldd 特征总是出现在非桥动词的补足语 f-结构中，即使不在无界依存关系的语境中也如此。在本文概述的解法中，该特征总是且仅沿依存路径出现，并可在那里供桥动词检验。]

#ex(63)[
  #grid(columns: (auto, auto), column-gutter: 0.5em, row-gutter: 0.3em, align: (left, left),
    [a.], [think #h(0.4em) V #h(0.4em) #box[$(↑ "pred") = "‘think〈subj comp〉’"$]],
    [b.], [whisper #h(0.4em) V #h(0.4em) #box[$(↑ "pred") = "‘whisper〈subj comp〉’"$] #h(0.4em) #box[$¬(↑ "ubd")$]],
  )
]

这捕捉了桥动词与非桥动词之间的句法差异，但该差异可能是更基本的语义或语用差异在结构上的反映。Erteschik-Shir (1973) 提出，暗示言说方式的动词比仅仅描述所述内容的动词更可能形成岛。目前尚不清楚，用 LFG 句法机制形式化的各种无界依存限制，是更好地通过诉诸语法其他成分来解释，还是通过认知、语用或计算原则来解释。

在这些例示中，无界依存关系通过其为特殊特征 ubd 所定义的值来表明自身的存在，随后可以检查该值，以限制依存关系穿过的 f-结构。英语附加语与无界依存关系的相互作用方式似乎不同。句子 (64a) 前面曾引用来说明附加语可以被话题化，并且（对英语而非冰岛语而言）话题化路径语言应把 adj (∈) 作为选项包含在内。但例子 (64c) 的不合语法性表明，必须对一般模式施加额外限制（例子取自 Dalrymple 2001）。

#ex(64)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.5em, row-gutter: 0.28em, align: (left, left),
    [a.], [This room Julius teaches his class in #underline[ ].],
    [b.], [We think that David laughed after we selected Chris.],
    [c.], [#sym.ast Chris, we think that David laughed after we selected #underline[ ].],
  )
]

这一差异被归因于 (64c) 中的 adj 小句是带时态的，而 (64a) 中的不是；尽管也可能有其他语用或语义因素在起作用（见 Toivonen 2021 及其中的参考文献）。

以桥动词为模型，可以通过给每个带时态动词添加负向存在约束 ¬(↑ ubd) 来把带时态附加语排除在无界依存关系之外。但更经济的做法是不去管所有动词，而是只细化不确定性，使其不能传递到或穿过一个标有时态特征的 adj 元素。路径语言 (65a) 与交集 (65b) 对 TopicPaths 施加了这一限制（Dalrymple 2001 与 Dalrymple et al. 2019 以略有不同但等价的方式表述 tac）。#fn[路径外标注的交与项补可以约化为更原始的表达，注意到 #box[$a_(D_1) & a_(D_2) = a_(D_1 ∧ D_2)$] 的等价，以及 #box[∖ \[a D\]] 与 #box[{∖aD, a(¬D)}] 的等价。]

#ex(65)[
  #grid(columns: (auto, auto), column-gutter: 0.5em, row-gutter: 0.3em, align: (left, left),
    [时态附加语限制], [],
    [a.], [#box[tac = ∖ [ adj (→ ∈ tense) ]∗]],
    [b.], [#box[TopicPaths = {comp, xcomp, adj(∈)}∗ ∖comp & mark & tac]],
  )
]

tac 限制可以用类似的交集适当地应用于 FocusPaths 及其他构式的路径语言。

然而，例子 (66) 表明，合语法性并不与 tense 特征的有无相关。(66a) 中的分词附加语没有时态，因此 (66b) 中不可接受的依存关系不会被时态附加语限制排除。

#ex(66)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.5em, row-gutter: 0.28em, align: (left, left),
    [a.], [The cat slept after devouring the rat.],
    [b.], [#sym.ast What did the cat sleep after devouring #underline[ ]?],
  )
]

相反，(64) 与 (66) 中不合语法例子的共同点在于主语的存在：或者由显式短语派生 (64c)，或者作为回指控制的空代词插入 (66b)。因此，无界依存关系可能对 (67) 中表述的限制更为敏感。

#ex(67)[
  #grid(columns: (auto, auto), column-gutter: 0.5em, row-gutter: 0.3em, align: (left, left),
    [主语附加语限制], [],
    [#box[$"sac" = \\ [ "adj" (→ ∈ "subj") ]^∗$]], [],
  )
]

像许多其他条件一样，对附加语依存关系的限制似乎是语言特有的，而非普遍的。例如，瑞典语在这方面似乎比英语更灵活（见 Müller 2019）。LFG 进路的一个优势在于，这类限制可以在形式体系内轻松表达，而无需诉诸超语法的（而且往往是错误的）一般原则。

#subsec[经典岛限制]

对无界依存关系的早期兴趣，主要源于 Ross (1967) 首次详细描写的一些限制。Ross 在转换规则框架中工作，列出了一系列阻止成分从一个小句移到另一个小句的“岛”构型。他特别观察到，句子主语、并列结构和复杂 NP 似乎都会干扰无界关系，如 (68) 中的对比所示（依 Ross 1967）。

#ex(68)[
  #text(size: 8.8pt)[句子主语限制]
  #grid(columns: (1.4em, 1fr), column-gutter: 0.5em, row-gutter: 0.26em, align: (left, left),
    [a.], [The reporters expected that the principal would fire some teacher.],
    [b.], [The teacher who the reporters expected that the principal would fire #underline[ ] ...],
    [c.], [That the principal would fire some teacher was expected by the reporters.],
    [d.], [#sym.ast The teacher who that the principal would fire #underline[ ] was expected by the reporters ...],
  )
  #text(size: 8.8pt)[并列结构限制]
  #grid(columns: (1.4em, 1fr), column-gutter: 0.5em, row-gutter: 0.26em, align: (left, left),
    [e.], [Henry plays the lute and sings madrigals.],
    [f.], [#sym.ast The lute which Henry plays #underline[ ] and sings madrigals ...],
    [g.], [#sym.ast The madrigals which Henry plays the lute and sings #underline[ ] ...],
  )
  #text(size: 8.8pt)[复杂 NP 限制]
  #grid(columns: (1.4em, 1fr), column-gutter: 0.5em, row-gutter: 0.26em, align: (left, left),
    [h.], [Phineas knows a girl who #underline[ ] is jealous of Maxime.],
    [i.], [#sym.ast Who does Phineas know a girl who #underline[ ] is jealous of #underline[ ]?],
    [j.], [#sym.ast Maxime, Phineas knows a girl who #underline[ ] is jealous of #underline[ ].],
  )
]

看起来，转换不能移动句子主语的成分 (68a–d)，不能移动并列结构中各个并列项的部分 (68e–g)，而关系从句所在的复杂 NP 也形成屏障 (68h–j)。Ross 用短语结构术语表述这些岛限制，并诉诸超语法的（大概也是普遍的）规定，把它们强加于原本不受拘束的各个转换规则的操作之上。

后来的转换分析仍然维持如下观点：除非会跨越短语岛，否则无界依存关系是被允许的；这一观念也被带入了早期基于 c-结构的 LFG 进路。Kaplan & Bresnan (1982) 和 Zaenen (1983) 提供了一种语法内部的方式来限制有界支配元变变量 ⇑ 与 ⇓ 的范围，从而实现更精细的岛构型刻画。他们允许把 c-结构规则中的特定范畴标记为“界限范畴”，而由这些范畴许可的节点不允许出现在连接 ⇑ 与 ⇓ 共实例化的支配路径上。例如，如果在规则 (44a) 中 NP 下的 CP 被标记为界限范畴，那么在该理论下 (68i) 的不合语法性就可以推得。但在现代 LFG 无界依存理论中，无需这类范畴区分，因为语法功能与特征的词汇表为表达这类岛式限制提供了自然平台。

例如，Ross 的句子主语限制可以由项补公式 (69a) 表达。它定义任意长度的路径，这些路径不经过主语，并以任意语法功能为底。然后，可以把该限制与任何其他长距离正则语言相交来强制实施，如 (69b)。任何带有包含 subj 前缀的路径都将不再可用。

#ex(69)[
  #grid(columns: (auto, auto), column-gutter: 0.5em, row-gutter: 0.3em, align: (left, left),
    [a.], [#box[ssc = ∖subj∗ gf]],
    [b.], [#box[RelTopicPaths = [ ... ] & ssc] #h(0.5em) （英语）],
    [c.], [#box[RelTopicPaths = subj#super[+] #h(0.5em) （他加禄语）]],
  )
]

如果可以说出某种解释优势，用简单但过于笼统的方式表述基本路径语言（如 #box[gf∗ ∖comp]），那么这一限制对英语关系从句会有所帮助。但如果基本不确定性的正则表达式更精确地定义了可允许的路径，就不需要它了。无论如何，这显然不是普遍限制：Kroeger (1993) 观察到，他加禄语无界依存关系的路径语言只包含主语，如 (69c)。这种超语法条件或许曾经是调节转换规则操作的唯一方式，但在功能不确定性的背景下并不具有特别用途。

LFG 中的并列结构在形式上表示为分配属性下包含并列项的集合，它们相对于 f-结构良构性的行为由 (12e) 规定，为方便起见在此重复。一个集合满足某个分配性 f-结构属性，当且仅当其所有元素都满足该属性。虽然这一并列解释只针对局部 f-结构构型定义，但无界依存关系凭借功能不确定性逐属性增量展开的方式，直接继承了这种局部行为，如 (13a) 所阐明，这里也一并重复。

#ex(12)[
  #grid(columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.28em, align: (left + top, left + top),
    [e.], [
      #box[$(f a) = v$] 当且仅当 #box[$f$] 是集合且：
      若 #box[$a$] 是分配属性，则 #box[$(g a) = v$] 对所有 #box[$g ∈ f$] 成立；
      若 #box[$a$] 是非分配属性，则 #box[$⟨a, v⟩ ∈ f$]。
    ],
    [13a.], [若 Paths 是属性串集合，#box[$(f "Paths") = v$] 当且仅当 #box[$((f a) "Suff"(a, "Paths")) = v$]。]
  )
]

(68e–g) 以及上面 (10) 所示的并列结构违反模式，立即由这一独立的并列理论推出：无需额外规定，一条进入并列结构的依存关系不能只影响其中一个并列项。#fn[所选属性的后缀语言必须传播到每个并列项，但 Kaplan & Zaenen (1989) 指出，剩余的各个不确定性随后不必都以相同方式解析：
  #ex("i")[Mary, John expected to see #underline[ ] and give the book to #underline[ ].]
  这里，xcomp 后缀路径集合在第一个补足语中解析为 obj，而在第二个中解析为 obl#sub[θ]。相比之下，Saiki (1985) 观察到，某些日语关系从句受到限制，使得所有并列项中的依存关系都必须解析为主语或非主语。这一限制可以通过把 [gf* subj | gf* \subj] 与基本日语路径规定相交来施加。]

对 Ross 而言，如果一个 NP 直接支配一个子句范畴（现在是 CP，最初表述为 S），它就是“复杂”的。复杂 NP 限制的实质是：任何无界依存关系都不能把这样一个 NP 外部的成分与它所支配小句内部的成分联系起来。例子 (68i) 与 (68j) 在这一理论中不合语法，因为关系化的 NP 以这种方式是复杂的，因而对疑问和话题化依存关系不透明。我们的框架对它们的不合语法性提供了不同的解释：这些主句在 f-结构中表示为中心名词 girl 的附加语，因此不满足英语 FocusPaths 与 TopicPaths 路径集合中安装的主语附加语限制。如前所述，tac 不是普遍的；它适用于英语，但不适用于例如瑞典语的依存关系。复杂 NP 限制在瑞典语中似乎也不起作用，这并不令人意外（Müller 2019）。

CNPC 把英语关系从句（指派给 adj）刻画为无界依存关系的岛。它并未覆盖依存关系似乎彼此排斥的其他情形。例子 (70b) 表明两个疑问依存关系不能重叠，(70c) 表明话题化不能进入疑问句，(70d) 表明疑问句也会阻碍关系从句依存关系。这些都不涉及复杂 NP。

#ex(70)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.5em, row-gutter: 0.28em, align: (left, left),
    [a.], [Phineas wonders which girl is jealous of Maxime.],
    [b.], [#sym.ast Who does Phineas wonder which girl #underline[ ] is jealous of #underline[ ]?],
    [c.], [#sym.ast Maxime, Phineas wondered which girl #underline[ ] is jealous of #underline[ ].],
    [d.], [#sym.ast The girl that Phineas wondered who #underline[ ] is jealous of #underline[ ] left.],
  )
]

一种进路是根据内层疑问 f-结构的显著特征来约束每条外层依存关系的路径语言，前提是假定这些特征可识别且有独立的理据（例如，如果由于其他原因仍需要语法化的 focus 属性）。Falk (2009) 则提议利用已经为动词和补足语化词选择所需的路径标记特征 ubd（他的 whpath）。于是，由内层构式决定是否保护自身免受其他无界依存关系影响。英语嵌入式疑问句因此成为依存岛：当向引入它们的规则 (71) 添加负向 ubd 约束时。

#ex(71)[
  #rgrid(
    [], [#box[CP →]],
    stack(
      [XP],
      [#box[@(FocusQ ↑ ↓ (↓ "WhPaths" & "WhPro"))]],
      [#box[$(↑ "FocusPaths") = ↓$]],
      [#box[$¬(↑ "ubd")$]]
    ),
    [ ],
    stack([IP], [#box[↑ = ↓]])
  )
]

阻止外层无界依存关系的约束与启动内层依存关系的等式在同一条规则中共现，这可能并非偶然。某些（但并非所有）语言可能用它作为一种策略，来避免过多重叠不确定性造成的混乱。

#subsec[线性顺序限制]

到目前为止考察的无界依存构式中，不确定性是从一个显性的 c-结构成分或词汇项启动的，并把该元素的内容与 f-结构中一个遥远的位置绑定。对于大多数构式，不确定性是由外向内的，外部成分的实现位置可能远离其句内功能指派的常规 c-结构位置。当依存关系的显性元素处于原位时，不确定性则是由内向外的，如普通话例子 (21)。这些纯功能性解释无需指称与依存关系另一个隐性端点（底端或顶端）相对应的 c-结构位置即可成立。到目前为止，还不需要在句法绑定其他理论中作为关键成分的音系空节点或语迹。

然而，有一些众所周知的情形表明，由外向内不确定性的底端必须锚定在特定的 c-结构位置上：外部元素除了句内功能之外，还必须与一个句内 c-结构位置相关联。(72) 中的弱交叉模式最先由 Wasow (1979) 讨论，受到最多关注。在控制其他可能相关因素后，它显示出代词线性位置与 who 所获 obj 或 obl#sub[θ] 功能通常应在句内表达的位置之间的相互作用。如果代词位于 who 假定的句内位置之前，代词 his 与 who 就不能指称同一个人：

#ex(72)[
  #text(size: 8.8pt)[弱交叉（例子取自 Dalrymple et al. 2001）]
  #grid(columns: (1.4em, 1fr), column-gutter: 0.5em, row-gutter: 0.28em, align: (left, left),
    [a.], [#sym.ast Who#sub[i] did his#sub[i] mother greet #underline[ ]? #h(0.5em)（不能表示：Whose#sub[i] mother greeted him#sub[i]？）],
    [b.], [#sym.ast Who#sub[i] did Sue talk to his#sub[i] mother about #underline[ ]?],
    [c.], [Who#sub[i] did Sue talk to #underline[ ] about his#sub[i] mother?],
  )
]

英语 (73) 中的对比也被当作证据，表明必须给疑问句和 tough 构式的外部元素指派句内位置（见 Kaplan & Bresnan 1982 及其中所引文献）。句子 (73b) 无法解释，因为从 sonata 到其假定的句内位置的连接，与从显性出现的 violin 到其隐性线性位置的连接发生了交叉。

#ex(73)[
  #text(size: 8.8pt)[嵌套句法依存关系]
  #grid(columns: (1.4em, 1fr), column-gutter: 0.5em, row-gutter: 0.28em, align: (left, left),
    [a.], [Which violin is this sonata easy to play #underline[ ] on #underline[ ]?],
    [b.], [#sym.ast Which sonata is that violin easy to play #underline[ ] on #underline[ ]?],
  )
]

这些例子所展示的顺序模式并非存在于所有语言中。例如，Maling & Zaenen (1982) 注意到，交叉依存关系在挪威语中可以接受，在瑞典语中只是不太受偏好。因此，必须能够把这些限制参数化，或以其他方式在个别语言的语法中表达出来。

#subsubsec[依据（空）语迹节点的排序]

Bresnan (2001) 提议在更大的跨语言回指约束理论中处理弱交叉的线性顺序事实。#fn[关于此提议所属的一般回指约束理论，见 Rákosi 2023 [本卷]。在 Bresnan (2001) 的理论中，代词不能比其潜在先行词更“显著”；对给定语言而言，显著性可以基于语法功能层级上的相对位置（subj 比 obj 更显著）、题元角色层级（施事比受事更显著），或对应 c-结构节点的线性顺序。对于这些英语弱交叉的特定例子，只有线性显著性条件相关。] 她把句内位置上的 NP 扩展为空串，然后安排 φ 对应函数把语迹节点与 who 处的 NP 映射到同一个 f-结构（如 obj 或 obl#sub[θ]）。这种多对一对应关系是通过把不确定性由外向内转换为由内向外，并把其启动位置移到新的语迹节点来实现的，如 (74) 所示。#fn[这一分析也被带入 Bresnan et al. (2016)，但后来的合著者对空元素的地位以及依存关系应当由外向内还是由内向外并非完全一致（Ash Asudeh，个人通信）。]

#ex(74)[
  #rgrid(
    [a.], [#box[CP →]],
    stack(
      [XP],
      [#box[@(FocusQ ↑ ↓ (↓ "WhPaths" & "WhPro"))]],
      [#box[$(↑ "FocusPaths") = ↓$]],
      [#box[$¬(↑ "ubd")$]]
    ),
    [ ],
    stack([IP], [#box[↑ = ↓]]),
  )
  #rgrid(
    [b.], [#box[NP →]],
    stack([#text(style: "italic")[e]], [#box[$(↑) = ("FocusPaths" ↑)$]]),
    []
  )
]

节点映射以这种方式建立后，线性顺序上的弱交叉限制就可以用 (75) 定义的功能先序（f-precedence）关系来陈述：代词不能功能先于（f-precede）其先行词。#fn[Bresnan 的功能先序定义 (75) 不同于其他作者的提议。它只比较逆 φ 像中最右端节点的位置，而 Kaplan & Zaenen (1989) 等人则考虑对应关系中的所有节点。
  #ex("i")[功能先序（Kaplan & Zaenen 1989）：#box[$f <_f g$] 当且仅当对所有 #box[$n_1 ∈ φ^(-1)(f)$] 和所有 #box[$n_2 ∈ φ^(-1)(g)$]，#box[$n_1$] c-先于 #box[$n_2$]（#box[$n_1 <_c n_2$]）。]
  就本文讨论的目的而言，这两个定义是等价的。]

#ex(75)[
  功能先序（Bresnan 2001）\
  #box[$f$] 功能先于 #box[$g$]（#box[$f <_f g$]）当且仅当 #box[$φ^(-1)(f)$] 中最右端的节点 c-先于 #box[$φ^(-1)(g)$] 中最右端的节点。
]

然而，把不确定性规定与依存关系的显性元素分开，在描写上是有代价的。如果不作进一步规定，语法就会接受 (74a) 的 XP 位置上出现一个短语，即使它并不对应小句 c-结构中的任何 FocusPath 语迹节点，因而没有被指派任何句内功能。这个问题已经通过引入一条关于良构 f-结构的全局条件——扩展连贯性条件——来解决。该条件最初由 Zaenen (1985) 提出；这里的版本取自 Dalrymple (2001)：#fn[如果在 f-结构中不表示语法化的语篇功能，这一约束背后的直觉就必须重新表述为关于 i-结构对应关系的条件。]

#ex(76)[
  扩展连贯性条件\
  focus 与 topic 必须与它们所在句子的语义谓词—论元结构相联系，方式是通过功能绑定或回指绑定一个论元。
]

这一重要要求可以重新解释为关于语法而非关于表征的良构条件。如果按惯例把一个简单的存在约束 (77) 作为额外标注附加到 (74a) 的填充语 XP 上，功能绑定就得到保证。

#ex(77)[
  扩展连贯性约束\
  #box[$(↓ "gf")$]
]

取决于回指绑定关系如何被形式地明确表达，也可以为那些联系定义一个类似的约束。

还需要另一项约定，以防止语迹节点在不同 c-结构位置上大量增殖，这些语迹节点的由内向外不确定性会把单个填充语绑定到相同或不同的句内功能（但见第 9 节）。Bresnan 的表达经济原则 (78) 的动机之一，就是排除包含这种无正当理由的语迹绑定的推导。#fn[另外，Dalrymple et al. (2015) 对作为一般句法原则的经济性提出了批判性讨论。]

#ex(78)[
  表达经济（Bresnan et al. 2016）\
  所有句法短语结构节点都是可选的，除非独立原则（完整性、连贯性、语义表达力）要求，否则不使用。
]

扩展连贯性与经济性有助于控制由语迹启动的不确定性的滥交行为，即那些并不直接与显性触发构型相关联的不确定性。#fn[虽然文献中尚未探讨，此处我也不打算提倡，但有一种基于语迹的备择方案可能不那么缺乏吸引力。在这种分析中，语迹只用来为不确定性确立一个句内线性位置：它并不充当启动点。不确定性仍留在显性的外部元素上，但每条路径语言（如 FocusPaths）都与 Locate (i) 中的路径外标注相交，以保证它终止于某个指派给 c-结构语迹节点的功能。簿记特征 trace 在所有且仅在语迹节点上定义。
  #ex("i")[#box[$"Locate" = "gf"^∗ ["gf" (→ "trace")] (→ "ubd") = "gap"$]]
  #grid(columns: (auto, auto, 1fr), column-gutter: 0.8em, align: (left, center, left),
    [NP →], [e], [#box[$(↑ "trace") = +$] #h(0.5em) #box[$(↑ "ubd")$]]
  )]

最后一点观察是，也不清楚 Bresnan 对弱交叉顺序的解释是否能扩展到刻画例子 (73) 中的嵌套依存模式，因为疑问构式与 tough 构式的路径语言并不相同。在原始 LFG 无界依存理论中，对空节点顺序的细致调节为 sonata/violin 对比提供了解决方案（Kaplan & Bresnan 1982），但该理论的 c-结构规定并不能自然地延续到现代进路的路径语言中。

#subsubsec[依据共论元的排序]

Dalrymple et al. (2001) 使用一种不同的线性显著性定义，它基于共论元性（coargumenthood）概念，以及代词与包含 wh-成分（称为“算子”）的 f-结构之间的关系。通过这种表述，他们证明弱交叉的线性顺序限制可以在不诉诸语迹的情况下建模。他们把共论元定义为单个谓词的论元与附加语#fn[Dalrymple et al. (2019) 指出，“共依存项”（co-dependent）可能是这一概念更准确的标签，因为附加语与论元一并包括在内。这里我继续使用原论文的术语。]，并提议必须同时满足下列两条显著性条件：

#ex(79)[
  设 CoargOp 与 CoargPro 是共论元 f-结构，使得 CoargOp 包含算子（wh-成分）的句内功能，CoargPro 包含代词。则：\
  句法［= 功能］显著性：算子 O 比代词 P 更显著，当且仅当 CoargOp 在功能层级上至少与 CoargPro 一样高。\
  线性显著性：算子 O 比代词 P 更显著，当且仅当 CoargOp 功能先于 CoargPro。
]

关键思想是，线性显著性取决于共论元——即包含算子与代词的句内 f-结构姐妹——之间的功能先序关系。在弱交叉例子 (72a) 中，由外向内不确定性映射到共论元的节点位置在 (80a) 中标出。注意 CoargOp 仅位于句首位置，因为其功能 obj 并非从任何句内（语迹）节点投射而来。这个句子满足线性显著性要求，但未通过句法显著性检验，因为在功能层级上 obj 低于 subj。

#ex(80)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.5em, row-gutter: 0.35em, align: (left, top),
    [a.], [
      #sym.ast Who#sub[i] did [his#sub[i] mother] greet?\
      #text(size: 8.0pt)[（CoargOp 位于句首；CoargPro = his mother 的 subj）]
    ],
    [b.], [
      #sym.ast Who#sub[i] did Sue talk [to his#sub[i] mother] about?\
      #text(size: 8.0pt)[（CoargPro = talk 的 obl#sub[to]；CoargOp = obl#sub[about]）]
    ],
    [c.], [
      Who#sub[i] did Sue talk to #underline[ ] [about his#sub[i] mother]?\
      #text(size: 8.0pt)[（CoargOp = talk 的 obl#sub[to]；CoargPro = obl#sub[about]）]
    ],
  )
]

对于例子 (72b) 与 (72c)，旁格功能在功能层级上处于相同位置，因此两者都满足句法显著性条件。这一合语法性差异来自 (80b) 与 (80c) 中分别标注的句内共论元节点位置。在 (80b) 中，CoargPro 是 talk 的 obl#sub[to]（因为 his 包含在 to-短语中），CoargOp 是 obl#sub[about]（因为由外向内不确定性解析为该功能）。该句不合语法，是因为映射到 CoargPro 与 CoargOp 的节点顺序错误。在合语法的句子 (80c) 中，共论元及其顺序发生了调换。

按照这一提议，算子的句内功能首先由由外向内不确定性确定。之后，在通往算子功能与代词功能的路径首次分岔的那个小句中识别共论元。然后，线性顺序定义在映射到这些显性、词汇化共论元功能的节点上。弱交叉是这一特定解释的目标，但共论元先序可能更普遍地适用。一旦为 violin 和 sonata 短语识别出共论元功能，嵌套依存限制 (73) 也许就可以从某种不同的共论元排序要求推出。

#ex(81)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.5em, row-gutter: 0.35em, align: (left, top),
    [a.], [
      [Which violin] is [this sonata] easy to play #underline[ ] on?\
      #text(size: 8.0pt)[（1 = CoargOp；2/Coarg2 = 内层共论元；Coarg1 = 外层共论元）]
    ],
    [b.], [
      #sym.ast [Which sonata] is [that violin] easy to play #underline[ ] on?\
      #text(size: 8.0pt)[（1/Coarg1；2 = Coarg2，顺序相反）]
    ],
  )
]

这类排序原则的形式细节尚未得到充分发展。

#subsubsec[依据次范畴化谓词的排序]

给定语法功能的次范畴化谓词，是通过连贯性与完整性条件在局部 f-结构中许可该功能的语义形式。这些条件在语言描写中的价值显而易见，但 Kaplan & Maxwell (1988a) 指出，它们对于功能不确定性的计算高效求解也至关重要。典型的不确定性允许全部语法功能，而在原则上，每一个功能都必须在每一层嵌入中被假设。如果把这种探索推迟到抵达次范畴化谓词时再进行，总体计算复杂度就会大大降低：可能的实现随后可以限制为它恰好支配的那些功能。Kaplan (1989a) 提出了一个相关的心理语言学处理观察：早期受语迹启发的逐词认知负荷测量实验（Kaplan 1974, Wanner & Maratsos 1978）的结果，也可以归因于首次遇到次范畴化谓词时的额外活动。这些早期研究并未认识到，次范畴化谓词还可以作为线性顺序合语法条件的无语迹解释的基础。

Pickering & Barry (1991) 提出了一个系统得多的句子处理论证：是显性的次范畴化谓词，而非空范畴，决定了外部元素如何整合进嵌入小句。Dalrymple & King (2013) 采纳他们的直接关联假说，勾画了一种关于嵌套依存关系的解释，它取决于分别次范畴化要求重叠不确定性路径底部功能的谓词的线性顺序。他们用“锚点”（anchor）这个术语来指底部功能的次范畴化谓词，如 (82) 所示。#fn[这里“锚点”的概念不应与 LFG 剖析与生成的可判定性证明中所使用的形式定义相混淆（Kaplan & Wedekind 2023 [本卷]）。]

#ex(82)[
  #text(size: 8.8pt)[锚点排序]
  #grid(columns: (1.4em, 1fr), column-gutter: 0.5em, row-gutter: 0.35em, align: (left, top),
    [a.], [
      [Which violin] is [this sonata] easy to #underline[play] on?\
      #text(size: 8.0pt)[（1 = 2 之间：Anchor2 = play；Anchor1 = on）]
    ],
    [b.], [
      #sym.ast [Which sonata] is [this violin] easy to #underline[play] on?\
      #text(size: 8.0pt)[（Anchor1 = play；Anchor2 = on，线性顺序相反）]
    ],
  )
]

在 (82a) 中，violin 锚定在 on 谓词上（如箭头所示），因为外层不确定性解析为 on 的 obj。同样，sonata 的锚点是 play。在 (82b) 中，锚定谓词相同，但它们的线性顺序相反。Dalrymple 和 King 明确了两个依存关系相互作用（直观地说，外层依存关系展开穿过包含内层依存关系的小句）的含义。于是，(82a) 与 (82b) 的差异就由他们的嵌套条件推出：如果两个依存关系 1 与 2 相互作用，则 Anchor1 不能先于 Anchor2。Nadathur (2013) 用一条单独的锚点排序约束来解释弱交叉的线性顺序：算子的锚点必须先于代词。

尽管 Dalrymple & King (2013) 与 Nadathur (2013) 没有给出其由外向内、基于锚点的线性顺序进路的详细规定，但基本概念很容易在现有 LFG 形式体系中表达。首先，不确定性路径的锚点是从底部往上一层 f-结构的 pred。路径语言 (83) 上的路径外标注挑出该 pred，并把它作为附加特征添加到路径顶端（即不确定性启动处）的 f-结构上。

#ex(83)[
  #align(center)[
    #box[$"Anchor" = "gf"^∗ ['"gf"' (↑ "anc") = (← "pred")]$]
  ]
]

把 Anchor 与任何其他路径语言（如 FocusPaths 或 ToughPaths）相交的效果，是使句内锚点直接在顶端可用，大概就在算子的 f-结构处。

其次，LFG 中的 pred 语义形式是复合实体，简洁地封装了一组句法与语义性质。这些性质可以通过专门属性 rel、arg1、arg2 等访问。语义形式也是被实例化的，而 Kaplan & Wedekind 2023 [本卷] 明确指出，pred 的实例化索引是另一个专门属性 source 的值。此外，source 的值是谓词被引入 f-描写的女儿节点，形式上记为 ∗。因此，每个 pred 都隐式地附带一个定义等式 (84)。

#ex(84)[
  pred 实例化（取自 Kaplan & Wedekind 2023 [本卷]）\
  #box[$(↑ "pred" "source") = ∗$]
]

pred-先序关系 (85) 自然地从实例化语义形式与 c-结构节点之间的直接联系推出：语义形式按其实例化源节点的 c-结构顺序排列。

#ex(85)[
  pred 先序\
  #box[$p_1 <_p p_2$] 当且仅当 #box[$(p_1 "source") <_c (p_2 "source")$]。
]

这比功能先序更简单，因为它直接定义在单节点上，而不是定义在节点的 φ#super[−1] 集合上。最后，路径语言 (86) 编码了嵌套顺序约束。

#ex(86)[
  #align(center)[
    #box[$"Nested" = "gf"^∗ ['"gf"' (↑ "anc") ≮_p (→ "anc")]$]
  ]
]

(↑ anc) 是外层不确定性的锚点（在 (82a) 中是 on，在 (82b) 中是 play）。在不确定性展开过程中，它保持不变。如果外层不确定性（wh 短语）与内层不确定性（easy）重叠，排序条件就会比较它们的两个锚点。嵌套关系来自如下事实：锚点在 f-结构中的层级位置与线性 c-结构顺序相反。在适用该约束的语言中，可以通过把 (86) 与各种构式的路径语言相交来施加嵌套顺序约束。

嵌套句子 (82a) 的 c-结构与 f-结构在 (87) 中勾勒。外层疑问依存关系的属性与锚点以蓝色表示，内层 easy 依存关系的以绿色表示。外层路径在 easy 的 xcomp 处与内层路径重叠，随后分岔。在这一点上，疑问不确定性中的 (↑ anc) 指称带源节点 #box[$n_o$] 的 on 语义形式，而 (→ anc) 的源节点（play 形式）是节点 #box[$n_p$]。嵌套检验成功，因为 #box[$n_o$] 不先于 #box[$n_p$]。对于不合语法的 (82b)，锚点顺序相反 (88)，检验失败。

#ex(87)[
  #grid(columns: (1.05fr, 1fr), column-gutter: 0.9em, align: (center + horizon, center + horizon))[
    #ctreebox(above: 0.05em, below: 0.05em, ctree(spread: 0.98, (
      [CP],
      ([NP], [#text(size: 8.2pt)[Which violin]]),
      ([C′],
        ([C], [is]),
        ([IP],
          ([NP], [#text(size: 8.2pt)[this sonata]]),
          ([AP],
            ([A′],
              ([A], [easy]),
              ([VP],
                ([V′],
                  ([V], [#text(size: 8.2pt)[play#sub[$n_p$]]]),
                  ([PP], ([P], [#text(size: 8.2pt, fill: rgb(31, 95, 176))[on#sub[$n_o$]]]))
                )
              )
            )
          )
        )
      )
    )))
  ][
    #fst(
      ("anc", [‘on〈obj〉’#sub[$n_o$]]),
      ("pred", "‘easy〈xcomp〉subj’"),
      ("subj", fst(("pred", "‘sonata’"), ("case", "nom"))),
      ("xcomp", fst(
        ("anc", [‘play〈subj obj〉’#sub[$n_p$]]),
        ("pred", [‘play〈subj obj〉’#sub[$n_p$]]),
        ("subj", fst(("pred", "‘pro’"))),
        ("obj", ""),
        ("adj", fst(
          ("pred", [‘on〈obj〉’#sub[$n_o$]]),
          ("obj", fst(("pred", "‘violin’"), ("spec", fst(("pred", "‘which’"), ("prontype", "wh")))))
        ))
      ))
    )
  ]
]

#ex(88)[
  #grid(columns: (1.05fr, 1fr), column-gutter: 0.9em, align: (center + horizon, center + horizon))[
    #ctreebox(above: 0.05em, below: 0.05em, ctree(spread: 0.98, (
      [CP],
      ([NP], [#text(size: 8.2pt)[Which sonata]]),
      ([C′],
        ([C], [is]),
        ([IP],
          ([NP], [#text(size: 8.2pt)[this violin]]),
          ([AP],
            ([A′],
              ([A], [easy]),
              ([VP],
                ([V′],
                  ([V], [#text(size: 8.2pt)[play#sub[$n_p$]]]),
                  ([PP], ([P], [#text(size: 8.2pt, fill: rgb(31, 95, 176))[on#sub[$n_o$]]]))
                )
              )
            )
          )
        )
      )
    )))
  ][
    #fst(
      ("anc", [‘play〈subj obj〉’#sub[$n_p$]]),
      ("pred", "‘easy〈xcomp〉subj’"),
      ("subj", fst(("pred", "‘violin’"), ("case", "nom"))),
      ("xcomp", fst(
        ("anc", [‘on〈obj〉’#sub[$n_o$]]),
        ("pred", [‘play〈subj obj〉’#sub[$n_p$]]),
        ("subj", fst(("pred", "‘pro’"))),
        ("obj", fst(("pred", "‘sonata’"), ("spec", fst(("pred", "‘which’"), ("prontype", "wh"))))),
        ("adj", fst(("pred", [‘on〈obj〉’#sub[$n_o$]]), ("obj", "")))
      ))
    )
  ]
]

#sec[多重空位构式]

在 LFG 中，某个从属 f-结构可以成为更高结构内部不同层级多个属性的值，这并不稀奇。这是功能描写中等同关系的结果，也是功能控制、一致关系、分配性并列以及 tough 形容词的无界依存（如果语法化语篇功能保留在 f-结构中，则还包括其他无界依存关系）等解释的基础。其他同一关系也许与 f-描写中的断言集合相容，但语言学上相关的最小模型只包含那些由基本命题及等同性的传递性推出的关系。这一简单图景被一些著名实例打破：单个无界依存填充语似乎解析为不止一个（未并列的）句内语法功能（用 LFG 术语说），或者以某种方式绑定到不止一个语迹位置（用其他框架说）。

Engdahl (1983) 的句子 (89) 是这种多重空位依存关系的典型例子。

#ex(89)[
  Which articles did John file #underline[ ] without reading #underline[ ]?
]

这句话被理解为询问某一组文章：它们由约翰归档，但约翰没有读过。按照文献惯例，第二个空位现在以下标 #sub[p] 标记，并通常被描述为寄生于第一个空位，因为存在 (90) 中的对比。

#ex(90)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.5em, row-gutter: 0.28em, align: (left, left),
    [a.], [#sym.ast Which articles did John file the book without reading #underline[#sub[p]]?],
    [b.], [Which articles did John file #underline[ ] without reading more than their titles?],
  )
]

例子 (90a) 不合语法，原因与通常的情形相同：其假想的空位处于对无界依存关系形成岛的附加语中（在 LFG 分析中，其 FocusPaths 不确定性将不满足路径语言 sac，即主语附加语限制 (67)）。(89) 表明，在早先的空位存在时，该屏障失去作用；而 (90b) 表明，解析为直接宾语并不需要附加语空位的支持。

与其他语法框架相比，多重空位依存关系在 LFG 中受到的关注相对较少。如果用由外向内不确定性来刻画无界依存关系，那么自然的解释是：所得 f-描写的最小模型只会为句首短语确立一个句内功能。而且，即便作出某种技术调整以一般地允许多重功能指派，仍须解释为什么正常 FocusPaths 的 sac 限制仅在 (89) 及类似的多重空位构型中可以被取消。

Alsina (2008) 在一种全新的 LFG 结构共享一般架构背景下讨论了寄生空位。在他的提议中，句子的 f-结构不是由特定 c-结构规则标注导出的 f-描写的最小模型。相反，所有形式上良构、具有无限结构共享关系的 f-结构所构成的论域，被一组限制性原则过滤；句子被指派所有且仅被指派那些未被排除的 f-结构。例如，过滤器 (91a) 禁止同一层级上的 op 与 subj 结构共享（回想一下，op(erator) 是 Alsina 用来表示 f-结构中填充语的无区分属性）。

#ex(91)[
  #text(size: 8.8pt)[Alsina (2008) 的“同句 op-subj 禁令”]
  #grid(columns: (1.4em, 1fr), column-gutter: 0.5em, row-gutter: 0.28em, align: (left, left),
    [a.], [#sym.ast #fst(("op", ""), ("subj", ""))],
    [b.], [对所有 f-结构 #box[$f$]，#box[$(f "op") ≠ (f "subj")$]。],
  )
]

这一原则的形式表达见 (91b)。基本命题用功能标注的普通记法表述。但这不同于传统 LFG 架构的标注之处在于：f-结构变量是通过对全部 f-结构空间的全称量化来实例化的，而不是通过 φ 对应映射特定 c-结构节点来实例化的。Alsina (2008) 论证说，这种新架构及其提出的一组原则可以为有界（提升）和无界依存关系提供统一处理，并且可以为带有寄生空位的句子指派恰当的 f-结构。然而，这一架构及其原则尚未得到广泛采纳。

Falk (2011) 在传统 LFG 架构内用另一种分析解决了多重空位问题。他推理说，如果单个不确定性只能许可一个依存关系，而句子对同一个填充语有多个依存关系，那么该句的 f-描写就必须有多个不确定性。进一步说，由于多重空位句中的依存关系数目由指派给给定填充语的句内功能数目决定，因此这些依存关系的不确定性必须在每个空位位置由内向外引入，而不是在单个句首短语处由外向内引入。于是，他提出一种基于语迹的由内向外分析，自由地预先期待任意数量的无界依存关系，即使可能没有局部证据来触发空的 c-结构节点。Falk 综述了大量关于寄生空位及其他多重空位构式的文献，提出它们的许多限制源于语用与处理因素的混合，另一些则是带有路径外标注的由内向外不确定性路径所携带的句法限制的结果。

寄生空位的关键事实在于：它们确实是寄生的。Alsina (2008) 或 Falk (2011) 对多重空位问题的解法都没有直接利用这一事实。在一个直觉上直接的说明中，在填充语短语处启动的由外向内不确定性会以通常的一对一方式解析为主空位（(89) 中的 obj）。但随后可以可选地启动一个次级不确定性，把同一个填充语也绑定到寄生空位的语法功能。这正是把 para 路径语言 (92a) 通过交集施加到 FocusPaths 不确定性 (92b) 上时发生的情况。

#ex(92)[
  #grid(columns: (auto, auto), column-gutter: 0.5em, row-gutter: 0.3em, align: (left, left),
    [a.], [#box[$"para" = "gf"^∗ \\ "subj" (→ = (← "adj" ∈ "gf"^+))$]],
    [b.], [#box[FocusPaths = [ ... ] & para & sac]],
  )
]

如果 FocusPaths 解析为非 subj 的句内功能，则可选的路径外标注中的右箭头 → 指称顶层的填充语 f-结构。因此，如果选择该选项，这个等式就会启动一个新的不确定性，它必须解析为某个 adj 集合元素内部的某个功能。凭借左箭头 ←，该 adj 必须是非 subj 的 f-结构姐妹。本例包含非 subj 限制，是为了说明解释 (93) 不合语法性的一种方式；显然，其他因素也可能起作用。

#ex(93)[
  #sym.ast Which articles did you say #underline[ ] got filed by John without him reading #underline[#sub[p]]? #h(0.5em)（取自 Engdahl 1983）
]

这一解法背后的思想是：如果允许一个不确定性启动另一个不确定性，那么单个填充语就可以在由外向内、一对一的设定下绑定到两个空位。沿着这一路线的分析细节仍有待发展。

事实上，Falk (2011) 指出，寄生空位可能是更一般的多重空位构式模式的特例。句子 (94b–c) 表明，(94a) 中的每个空位都可以在没有另一个空位支持的情况下被填补。

#ex(94)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.5em, row-gutter: 0.28em, align: (left, left),
    [a.], [Who did you tell #underline[ ] that you would visit #underline[ ]?],
    [b.], [Who did you tell #underline[ ] that you would visit your brother?],
    [c.], [Who did you tell your brother that you would visit #underline[ ]?],
  )
]

这一模式可以简单地通过扩大次级不确定性的路径语言，纳入 para 的由外向内路径外解法。对本例而言，就是在以 adj 开头的路径之外，增加 comp obj 作为备选。两个空位的依存关系之间仍然存在不对称：只有主不确定性（解析为较短路径）从顶端启动，而次级不确定性则在第一个不确定性的底端可选地引入。在这一理论中，附加语寄生空位与其他多重空位例子的区别，仅在于由 sac 与主路径语言相交所产生的附加语岛；该限制并未并入次级不确定性。#fn[进一步的研究和对更多例子的考察可能表明，多重空位是对称运作的，因而依次链接次级不确定性并不充分。那将为 Falk (2011) 偏好由内向外解法增加分量。另一种可能性（不区分由内向外还是由外向内）是扩展一般不确定性语言的解释，使多重空位不再被视为例外：
  #ex("i")[多重空位功能不确定性：若 Paths 是属性串集合且 ∅ ⊂ P ⊆ Pref(Paths)，则 #box[$(f "Paths") = v$] 当且仅当对所有 #box[$a ∈ P$]，#box[$((f a) "Suff"(a, "Paths")) = v$]，其中 #box[$"Pref"("Paths") = {a ∣ a σ ∈ "Paths"}$]（Paths 中串的单属性前缀集合）。
  在不确定性展开的每一点，都会选出可用属性的一个子集 P，这些属性各自的不确定后缀必须递归解析。这在技术上是一个容易的调整，但可能很难定义路径语言，使 P 子集恰当地处理任何跨路径的相互作用。]]

#sec[总结]

无界依存关系以复杂的方式与定义小句和句子局部组织的句法性质相互作用。本章提供了 LFG 文献及更广泛语言学文献中讨论过的许多理论与经验问题的一个样本，显然并不完整。最早对这类依存关系的 LFG 处理是仿照其他框架的短语结构解法建立的，但如今人们普遍认识到，f-结构中所体现的功能构型支持最自然、最直接的描写与解释。直接基于 f-结构的解释之所以可能，是因为用功能不确定性这一技术手段扩展了 LFG 的基本形式体系。

功能不确定性使话题化、成分疑问句、关系从句和 tough 构式的骨干依存关系能够被表述为包含 f-结构路径的正则语言，这些路径把填充语与其句内功能连接起来。但无界依存关系还因其可能对所穿过的 f-结构的各种特征敏感而具有额外挑战。居中的 f-结构可能以特殊方式被标记，它们可能形成阻碍依存关系的岛，也可能存在基于线性顺序的限制。本章表明，许多这类附带效应都可以通过在不确定性路径属性上附加路径外标注来解释。

总之，功能不确定性与路径外标注的结合是一种表达力强的工具，可用于描写无界依存关系丰富而多样的性质。它与 LFG 理论的其他形式手段良好整合，并且是现代 LFG 处理这些现象的基础。

#sec[致谢]

我非常感谢 Annie Zaenen 对本章早期草稿作出的重要贡献。我感谢 Ash Asudeh、Mary Dalrymple 和 Ida Toivonen 一路以来的有益评论与指导，也感谢匿名审稿人深思熟虑的批评与建议。当然，任何遗留的错误都由我负责。

#refhead()

#refitem[Alsina, Alex. 2008. A theory of structure-sharing: Focusing on long-distance dependencies and parasitic gaps. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’08 conference. Stanford: CSLI Publications.]

#refitem[Asudeh, Ash. 2004. Resumption as resource management. Stanford: Stanford University. (Doctoral dissertation).]

#refitem[Asudeh, Ash. 2012. The logic of pronominal resumption (Oxford Studies in Theoretical Linguistics). Oxford: Oxford University Press. DOI: 10.1093/acprof:oso/9780199206421.001.0001.]

#refitem[Asudeh, Ash. 2023. Glue semantics. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 651–697. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185964.]

#refitem[Backofen, Rolf. 1993. On the decidability of functional uncertainty. In 31st annual meeting of the association for computational linguistics, 201–208. Columbus, OH: Association for Computational Linguistics. DOI: 10.3115/981574.981601.]

#refitem[Berman, Judith. 2003. Clausal syntax of German. Stanford: CSLI Publications.]

#refitem[Bresnan, Joan. 2001. Lexical-Functional Syntax. Oxford: Blackwell.]

#refitem[Bresnan, Joan, Ash Asudeh, Ida Toivonen & Stephen Wechsler. 2016. Lexical-Functional Syntax. 2nd edn. (Blackwell Textbooks in Linguistics 16). Malden, MA: Wiley-Blackwell.]

#refitem[Bresnan, Joan, Ronald M. Kaplan & Peter Peterson. 1985. Coordination and the flow of information through phrase structure. Unpublished manuscript, Xerox PARC.]

#refitem[Bresnan, Joan & Sam A. Mchombo. 1987. Topic, pronoun, and agreement in Chicheŵa. Language 63(4). 741–782. DOI: 10.2307/415717.]

#refitem[Crouch, Richard, Mary Dalrymple, Ronald M. Kaplan, Tracy Holloway King, John T. III Maxwell & Paula S. Newman. 2011. XLE Documentation. Xerox Palo Alto Research Center. Palo Alto, CA. https://ling.sprachwiss.uni- konstanz.de/pages/xle/doc/xle_toc.html.]

#refitem[Dalrymple, Mary. 2001. Lexical Functional Grammar (Syntax and Semantics 34). New York: Academic Press. DOI: 10.1163/9781849500104.]

#refitem[Dalrymple, Mary & Ronald M. Kaplan. 2000. Feature indeterminacy and feature resolution. Language 76. 759–798. DOI: 10.2307/417199.]

#refitem[Dalrymple, Mary, Ronald M. Kaplan & Tracy Holloway King. 2004. Linguistic generalizations over descriptions. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’04 conference, 199–208. Stanford: CSLI Publications.]

#refitem[Dalrymple, Mary, Ronald M. Kaplan & Tracy Holloway King. 2015. Economy of Expression as a principle of syntax. Journal of Language Modelling 3(2). 377–412. DOI: 10.15398/jlm.v3i2.82.]

#refitem[Dalrymple, Mary, Ronald M. Kaplan, John T. III Maxwell & Annie Zaenen (eds.). 1995. Formal issues in Lexical-Functional Grammar. Stanford: CSLI Publications.]

#refitem[Dalrymple, Mary, Ronald R. Kaplan & Tracy Holloway King. 2001. Weak crossover and the absence of traces. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’01 conference. Stanford: CSLI Publications.]

#refitem[Dalrymple, Mary & Tracy Holloway King. 2000. Missing-object constructions: Lexical and constructional variation. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’00 conference. Stanford: CSLI Publications.]

#refitem[Dalrymple, Mary & Tracy Holloway King. 2013. Nested and crossed dependencies and the existence of traces. In Tracy Holloway King & Valeria de Paiva (eds.), From quirky case to representing space, 139–151. Stanford: CSLI Publications.]

#refitem[Dalrymple, Mary, John J. Lowe & Louise Mycock. 2019. The Oxford reference guide to Lexical Functional Grammar. Oxford: Oxford University Press. DOI: 10.1093/oso/9780198733300.001.0001.]

#refitem[Dalrymple, Mary & Irina Nikolaeva. 2011. Objects and information structure (Cambridge Studies in Linguistics). Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511993473.]

#refitem[Engdahl, Elisabet. 1983. Parasitic gaps. Linguistics and Philosophy 6(1). 5–34. DOI: 10.1007/bf00868088.]

#refitem[Erteschik-Shir, Nomi. 1973. On the nature of island constraints. Cambridge, MA: Massachussetts Institute of Technology. (Doctoral dissertation).]

#refitem[Falk, Yehuda N. 2009. Islands: A mixed analysis. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’09 conference, 261–281. Stanford: CSLI Publications. http://csli- publications.stanford.edu/LFG/14/papers/lfg09falk.pdf.]

#refitem[Falk, Yehuda N. 2010. An unmediated analysis of relative clauses. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’10 conference, 207–227. Stanford: CSLI Publications.]

#refitem[Falk, Yehuda N. 2011. Multiple gap constructions. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’11 conference. Stanford: CSLI Publications.]

#refitem[Grover, Claire. 1995. Rethinking some empty categories: Missing objects and parasitic gaps in HPSG. University of Essex. (Doctoral dissertation).]

#refitem[Halvorsen, Per-Kristian & Ronald M. Kaplan. 1988. Projections and semantic description in Lexical-Functional Grammar. In Proceedings of the International Conference on Fifth Generation Computer Systems, 1116–1122. Tokyo. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 279–292).]

#refitem[Huang, Chu-Ren. 1993. Reverse long-distance dependency and functional uncertainty: The interpretation of Mandarin questions. In Chungmin Lee & Boemmo Kang (eds.), Language. information, and computation, 111–120. Seoul: Thaehaksa.]

#refitem[Hukari, Thomas E. & Robert D. Levine. 1991. On the disunity of unbounded dependency constructions. Natural Language & Linguistic Theory 9(1). 97–144. DOI: 10.1007/bf00133327.]

#refitem[Kaplan, Ronald M. 1974. Transient processing load in relative clauses. Harvard University. (Doctoral dissertation).]

#refitem[Kaplan, Ronald M. 1987. Three seductions of computational psycholinguistics. In Peter Whitelock, Mary McGee Wood, Harold L. Somers, Rod Johnson & Paul Bennett (eds.), Linguistic theory and computer applications, 149–188. London: Academic Press. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 339–367).]

#refitem[Kaplan, Ronald M. 1988. Correspondences and their inverses. Presented at the Titisee Workshop on Unification Formalisms: Syntax, Semantics, and Implementations. Titsee, Germany.]

#refitem[Kaplan, Ronald M. 1989a. Processing functional uncertainties. Presented at the Second CUNY Conference on Human Sentence Processing. New York.]

#refitem[Kaplan, Ronald M. 1989b. The formal architecture of Lexical-Functional Grammar. Journal of Information Science and Engineering 5. 305–322. Revised version published as Kaplan (1995).]

#refitem[Kaplan, Ronald M. 1995. The formal architecture of Lexical-Functional Grammar. In Mary Dalrymple, Ronald M. Kaplan, John T. III Maxwell & Annie Zaenen (eds.), Formal issues in Lexical-Functional Grammar, 7–27. Stanford: CSLI Publications. Earlier version published as Kaplan (1989b).]

#refitem[Kaplan, Ronald M. & Joan Bresnan. 1982. Lexical-Functional Grammar: A formal system for grammatical representation. In Joan Bresnan (ed.), The mental representation of grammatical relations, 173–281. Cambridge, MA: The MIT Press. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 29–130).]

#refitem[Kaplan, Ronald M. & John T. III Maxwell. 1988a. An algorithm for functional uncertainty. In Proceedings of the 12th Conference on Computational Linguistics (COLING ’88), 297–302. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 177–197). Budapest. DOI: 10.3115/991635.991695.]

#refitem[Kaplan, Ronald M. & John T. III Maxwell. 1988b. Constituent coordination in Lexical-Functional Grammar. In COLING ’88: Proceedings of the 12th Conference on Computational Linguistics, 303–305. Budapest. DOI: 10.3115/991635.991696. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 199–210).]

#refitem[Kaplan, Ronald M. & John T. III Maxwell. 1996. LFG Grammar Writer’s Workbench. Xerox Palo Alto Research Center. Palo Alto, CA. https://www.researchgate.net/profile/John_Maxwell5/publication/2760068_Grammar_Writer’s_Workbench/links/0c96052405e97928e9000000.pdf.]

#refitem[Kaplan, Ronald M. & Jürgen Wedekind. 1993. Restriction and correspondence-based translation. In Proceedings of the 6th conference of the European chapter of the ACL (EACL 1993), 193–202. Association for Computational Linguistics. DOI: 10.3115/976744.976768.]

#refitem[Kaplan, Ronald M. & Jürgen Wedekind. 2023. Formal and computational properties of LFG. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 1035–1082. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185982.]

#refitem[Kaplan, Ronald M. & Annie Zaenen. 1989. Long-distance dependencies, constituent structure, and functional uncertainty. In Mark Baltin & Anthony Kroch (eds.), Alternative conceptions of phrase structure, 17–42. Chicago: University of Chicago Press. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 137–165).]

#refitem[Keenan, Edward L. & Bernard Comrie. 1979. Data on the Noun Phrase accessibility hierarchy. Language 55(2). 333–351. DOI: 10.2307/412588.]

#refitem[King, Tracy Holloway. 1997. Focus domains and information structure. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’97 conference, 2–13. Stanford: CSLI Publications. http://csli-publications.stanford.edu/LFG/LFG2-1997/lfg97king.pdf.]

#refitem[Kroeger, Paul R. 1993. Phrase structure and grammatical relations in Tagalog. Stanford: CSLI Publications.]

#refitem[Lovestrand, Joseph & John J. Lowe. 2017. Minimal c-structure: Rethinking projection in phrase structure. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’17 conference, 285–305. Stanford: CSLI Publications.]

#refitem[Maling, Joan & Annie Zaenen. 1982. A phrase structure account of Scandinavian extraction phenomena. In Pauline Jacobson & Geoffrey K. Pullum (eds.), The nature of syntactic representation, 229–282. Dordrecht: Reidel. DOI: 10.1007/978-94-009-7707-5_7.]

#refitem[Maxwell, Daniel N. 1979. Strategies of relativization and NP accessibility. Language 55. 352–371. DOI: 10.2307/412589.]

#refitem[McCloskey, James. 1979. Transformational syntax and model theoretic semantics: A case-study in Modern Irish. Dordrecht: Reidel.]

#refitem[McCloskey, James. 2002. Resumption, successive cyclicity, and the locality of operations. In Samuel David Epstein & T. Daniel Seely (eds.), Derivation and explanation in the minimalist program, 184–226. Malden: Blackwell. DOI: 10.1002/9780470755662.ch9.]

#refitem[Müller, Christiane. 2019. Permeable islands: A contrastive study of Swedish and English adjunct clause extraction. Lund.]

#refitem[Mycock, Louise. 2007. Constituent question formation and focus: A new typological perspective. Transactions of the Philological Society 105(2). 192–251. DOI: 10.1111/j.1467-968x.2007.00188.x.]

#refitem[Nadathur, Prerna. 2013. Weak-crossover and the Direct Association Hypothesis. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’13 conference. Stanford: CSLI Publications.]

#refitem[Patejuk, Agnieszka. 2023. Coordination. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 309–374. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185948.]

#refitem[Pickering, Martin & Guy Barry. 1991. Sentence processing without empty categories. Language and Cognitive Processes 6(3). 163–196. DOI: 10.1080/01690969108406944.]

#refitem[Rákosi, György. 2023. Anaphora. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 165–192. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185940.]

#refitem[Ross, John R. 1967. Constraints on variables in syntax. Cambridge, MA: Massachusetts Institute of Technology. (Doctoral dissertation).]

#refitem[Saiki, Mariko. 1985. On the coordination of gapped constituents in Japanese. In William H. Eilfort, Paul D. Kroeber & Karen L. Peterson (eds.), Papers from the 21st regional meeting of the Chicago Linguistic Society, 371–387.]

#refitem[Snijders, Liselotte. 2015. The nature of configurationality in LFG. Oxford: University of Oxford. (D.Phil. Thesis).]

#refitem[Toivonen, Ida. 2021. Arguments and adjuncts across levels. In Miriam Butt, Jamie Y. Findlay & Ida Toivonen (eds.), Proceedings of the LFG ’21 conference, 306–331. Stanford: CSLI Publications. http://cslipublications.stanford.edu/LFG/2021/lfg2021-toivonen.pdf.]

#refitem[van Urk, Coppe. 2020. Successive cyclicity and the syntax of long-distance dependencies. Annual Review of Linguistics 6. 111–130. DOI: 10.1146/annurev-linguistics-011718-012318.]

#refitem[Vincent, Nigel. 2023. Raising and control. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 603–647. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185962.]

#refitem[Wanner, Eric & Michael Maratsos. 1978. An ATN approach to comprehension. In Morris Halle, Joan Bresnan & George A. Miller (eds.), Linguistic theory and psychological reality, 119–161. Cambridge, MA: The MIT Press.]

#refitem[Wasow, Thomas. 1979. Anaphora in generative grammar. Ghent: SIGLA. DOI: 10.1075/sigla.2.]

#refitem[Zaenen, Annie. 1983. On syntactic binding. Linguistic Inquiry 14(3). 469–504.]

#refitem[Zaenen, Annie. 1985. Extraction rules in Icelandic. New York: Garland.]

#refitem[Zaenen, Annie. 2023. Information structure. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 823–853. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185972.]

#refitem[Zaenen, Annie & Ronald M. Kaplan. 2002. Subsumption and equality: German partial fronting in LFG. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’02 conference, 409–426. Stanford: CSLI Publications.]
