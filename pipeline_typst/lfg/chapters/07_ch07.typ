#import "../template.typ": *

// 与 template.typ 中的 refitem 版式一致（兼容当前 Typst 对长度参数的要求）
#let refitem(body) = block(width: 100%, above: 0pt, below: 0.42em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.3em, justify: false, leading: 0.72em)
  #set text(size: 8.9pt)
  #body
]

// 本章局部辅助：逐词对照行与树节点标注
#let ann(b) = text(size: 7.4pt, b)
#let gline(..items) = grid(
  columns: range(items.pos().len()).map(_ => auto), column-gutter: 0.42em, align: center,
  ..items.pos().map(x => text(size: 9.0pt, x))
)
#let ggloss(..items) = grid(
  columns: range(items.pos().len()).map(_ => auto), column-gutter: 0.42em, align: center,
  ..items.pos().map(x => text(size: 8.4pt, fill: luma(85), x))
)

#chap(7, [复合谓语])
#byline[艾弗里·D. 安德鲁斯（Avery D. Andrews）]
#affil[澳大利亚国立大学（The Australian National University）]

#block(width: 100%, above: 0em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #set text(size: 8.4pt, fill: luma(85))
  Avery D. Andrews. 2023. Complex predicates. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 267–308. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185946.
]

本章综述 LFG 对一组多少有些多样的结构的研究，这些结构通常被称为复合谓语结构。对其的大致刻画是：表面上出现的谓词数目可以说与实际谓词数目有所不同——或者两个表面上的谓词可以被论证为已合并为一个，或者一个带词缀的表面谓词实际上是两个谓词。其中一些结构也被称为“重新分析”（Reanalysis）、“重组”（Restructuring）、“小句合并”（Clause Union）或“轻动词结构”（Light Verb Constructions），另一些则常被称为“连动结构”（Serial Verb Constructions）。这里我们讨论 LFG 中已出现的对这些结构的主要分析，并概述 LFG 文献中出现过的各类判据与分析方式。

#sec[引言]

“复合谓语”（complex predicate）这一术语已被广泛而相当松散地用于各种结构：由于某种原因，两个本可视为独立的谓词表现得像是一个。这以多种方式发生，结果该术语也被用于彼此也许并不十分亲近的结构。主要情形似乎有以下几类：

#ex(1)[
  #grid(columns: (1.6em, 1fr), column-gutter: 0.35em, row-gutter: 0.45em, align: (left + top, left + top),
    [a.], [
      两个表面上的谓词似乎在句法和形态上都是自主的，但在语义上却紧密结合。在 Cattell (1984) 的非 LFG 分析中，这类结构被称为“组合谓语”（composite predicates），而在 Ishikawa (1985) 和 Matsumoto (1996) 的 LFG 分析中则被称为“复合谓语”（complex predicates）。其中一个成分——句法上较高的那个——是动词，通常称为“轻动词”。另一个成分可以属于各种范畴；Cattell 研究了英语中的动词—名词复合谓语，Ishikawa 考察了日语中的少数动词—动词复合谓语，而 Matsumoto 则考察了日语中的这两种复合谓语。
    ],
    [b.], [
      两个或更多表面上出现的谓词在语义上整合，并且在句法上的整合程度高于 (1a) 或 (1c)，但在形态上仍然彼此区分，尤其是轻动词仍然是独立的词干而非词缀。例子包括印地语中的“名词+动词”组合（Mohanan 1994），以及 Jaminjung 语中名词和其他难以归类的成分与动词的组合（Schultze-Berndt 2000）。
    ],
    [c.], [
      表面上似乎是不同的形态词和句法词，却表现出更深层的整合迹象，例如共享同一个论元结构。这通常被称为“重组”“重新分析”或“小句合并”，其例证包括多种结构，特别是罗曼语中的使役结构（Alsina 1996, 1997, Andrews & Manning 1999, Andrews 2018b, Manning 1992, 1996b），以及乌尔都语中的相关结构（Butt 1995, 1997, Lowe 2016）。
    ],
    [d.], [
      两个或更多成分在形态上整合（例如，一个是词干，另一个像词缀），但在语义和句法上具有相当程度的自主性（例如日语中的使役结构（Ishikawa 1985）和班图语中的使役结构（Alsina 1997））。
    ],
    [e.], [
      连动结构（SVC），其中两个或更多 V 或 VP 一起出现，并伴随某种论元结构的共享或组合（例如 Aikhenvald 2003 描写的塔里亚纳语，Andrews & Manning 1999 在 LFG 中的分析；Bodomo 1996, 1997 描写和分析的达加雷语与阿坎语；以及 Lovestrand 2018 描写和分析的巴拉因语）。
    ]
  )
]

这些划分与结构所表达的语义/概念范畴广泛交叉分类：

#ex(2)[
  #grid(columns: (1.6em, 1fr), column-gutter: 0.35em, row-gutter: 0.45em, align: (left + top, left + top),
    [a.], [愿望、情态、可能及其他概念，以不甚清晰的方式过渡到表达时、体、式的助动词（在 LFG 文献中，与重组和 SVC 一起讨论）。],
    [b.], [使役、施用及其他配价变化（重组、SVC 和形态）。],
    [c.], [伴随位移（重组、SVC 和形态）。#footnote[这一范畴对一些读者可能不熟悉，它指与某一活动相关联的运动模式，最早由 Koch (1984) 识别并命名。]],
    [d.], [单词汇谓词的替代形式（SVC 和轻动词结构）。]
  )
]

在接下来的各节中，我将依次讨论 (1) 中的结构类型，并讨论它们所表达的语义范畴，特别是用于把所谓的复合谓语结构与类似结构（如控制结构）区分开来的各种判据。

#sec[组合谓语]

这一术语在 Cattell (1984) 的非 LFG 分析中用来指诸如 take a walk 或 have a look 这样的组合：它们似乎既涉及一个主要动词，又涉及一个表面上完整的 NP 宾语，而这两者在语义上被一起解释为在许多情况下至少大致等同于一个单词汇动词。据我所知，还没有人尝试用 LFG 重新分析 Cattell 的英语材料，但日语中的类似表达已得到详尽处理（Matsumoto 1996），不过他把它们称为“复合谓语”。他还考察了各种“动词+动词”结构，例如受益义动词 morau，这类结构早先被 Ishikawa (1985) 称为“复合谓语”。

Ishikawa 和 Matsumoto 提出了类似的分析，后者的分析要广泛和细致得多。在两种情况下，这些结构都被当作 xcomp 结构处理，并对一个 subj 施加功能控制，其动因是 zibun 的反身化可能性；同时还有一种机制，允许论元既可在较高结构中表达，也可在较低结构中表达。Ishikawa (1985: 99–100) 提出了“宾语功能共享”（Object Function Sharing）原则，据此可以在各种情况下把等式 (↑ obj) = (↑ xcomp obj) 添加到词汇条目中。Matsumoto 注意到，在较高或较低层级表达论元的表面可能性同样适用于附加语和论元，并且广泛存在于各种 xcomp 结构中——事实上，日语中的所有 xcomp 结构都是如此。因此他提出，S 的非构型 c-结构规则可以引入前面带任意数量 xcomp 的语法功能，这构成了对功能不确定性的一种运用（Matsumoto 1996: 87）：

#ex(3)[
  #grid(columns: (auto, auto, auto, auto), column-gutter: 0.9em, align: (left + horizon, center + horizon, center + horizon, center + horizon),
    [S], [#box[$arrow.r$]],
    [#box[$"NP"^*$] #linebreak() #ann[(↑ xcomp\* gf) = ↓]],
    [#box[$"\{V, A\}"$] #linebreak() #ann[↑ = ↓]]
  )
]

这些 xcomp 的谓词可以是动词、形容词或动词性名词，但它们都被分析为具有类动词的 pred 特征，并携带小句性的语法关系。不过 Matsumoto 利用 LFG 的资源来确保：当论元在 NP 中表达时，它用名词依存标记 no 标记，而不是用小句宾语标记 o 标记。

例如，一个示例结构是：

#ex(4)[
  Japanese（Matsumoto 1996: 88）\
  a.\ #h(0.5em) #ctreebox(above: 0.2em, below: 0.2em, ctree(spread: 0.78, (
    [S],
    ([NP #ann[(↑ SUBJ)=↓]], [karera wa #linebreak() #ggloss[they]]),
    ([PP #ann[(↑ XCOMP\* OBL#sub[GOAL])=↓]], [Tookyoo e #linebreak() #ggloss[to Tokyo]]),
    ([NP #ann[(↑ XCOMP)=↓]],
      ([NP #ann[(↑ OBJ)=↓]], [busshi no #linebreak() #ggloss[goods]]),
      ([NP #ann[↑=↓]], [yusuu o #linebreak() #ggloss[transportation]])),
    ([V #ann[↑=↓]], [hajimeta #linebreak() #ggloss[began]])
  )))
  #v(0.35em)
  #h(1.5em) #text(size: 9pt)[b. #h(0.4em) #box[$"karera wa Tookyoo e busshi no yusuu o hajimeta"$]]\
  #h(2.9em) #text(size: 8.4pt, fill: luma(80))[they　TOP　Tokyo　to　goods　GEN　transportation　ACC　begin.PST]\
  #h(2.9em) ‘他们开始把货物运往东京。’
]
主语通过功能控制在主句和 xcomp 之间共享，而方向论元通过功能不确定性表达式归属于补足语小句，宾语则在补足语小句中表达（两处的格标记惯例不同，Matsumoto 已在 LFG 中将其形式化）。因此得到的 f-结构是：

#ex(5)[
  #align(center)[
    #fs(
      ("pred", "‘begin〈xcomp〉subj’"),
      ("subj", fs(("pred", "‘they’"))),
      ("xcomp", fs(
        ("pred", "‘transportation〈subj, obj, obl#sub[goal]〉’"),
        ("subj", "—"),
        ("obj", fs(("pred", "‘goods’"))),
        ("obl#sub[goal]", fs(
          ("pred", "‘to〈obj〉’"),
          ("case", "goal"),
          ("obj", fs(("pred", "‘Tokyo’")))
        ))
      ))
    )
  ]
]

这项工作针对广泛结构出现了各种变体，包括带“名词+suru”的结构（其中名词以宾格标记 o 标记；还有不带 o 的并入结构，将在后面讨论）。在这类结构中，xcomp 的值想必提供意义，而 suru 在语义上是空的，仅仅把它传递到顶层小句：

#ex(6)[
  Japanese（Matsumoto 1996: 74）\
  #gline([karera], [wa], [soko], [e], [sono], [busshi], [no], [yusoo], [o], [suru]) \
  #ggloss([they], [top], [there], [GOAL], [the], [goods], [gen], [transport], [acc], [do])\
  ‘他们将把货物运到那里。’
]

在这种分析下，这些结构不涉及任何特殊的谓词组合，因此我认为，根据其中一些结构与 Cattell 所考察结构的相似性，把它们称为“组合谓语”是合理的。但它们确实有一个特征使它们与更明确的复合谓语情形相联系，即非主语论元的共享。日语的语序特征（动词居末，论元与附加语的次序可变）使得可以用 (3) 的短语结构规定相当干净地处理这一点；这也与 LFG 对西日耳曼语不定式补足语复杂性的提议非常相似（Zaenen & Kaplan 1995, Kaplan & Zaenen 2003）。这些结构在极简主义文献中常被当作一种复合谓语（例如 Wurmbrand 2017，其中把复合/重组谓词分析为某些动词性投射的缺失），但在 LFG 中并非如此，因为在 LFG 中通常要求语法属性的共享才使用“复合谓语”这一术语。

#sec[轻动词 + 副动词结构]

接下来考虑的结构在若干方面类似组合谓语，但轻动词表面上的补足语表现出句法或形态简化的迹象。LFG 中的大部分工作针对印地语，始于 Mohanan (1994)，随后是 Mohanan (1997)。偶尔也有后来的讨论，例如 Andrews & Manning (1999: 34–37)，考虑的是 Wagiman 语而非印地语。Mohanan 考察了如下例子：

#ex(7)[
  Hindi\
  #gline([Mohan], [ko], [kahaanii], [yaad], [aayii])\
  #ggloss([Mohan], [dat], [story.nom], [memory.nom], [come.prf])\
  ‘Mohan 想起了那个故事。’
]

这里 yaad aayii 的组合在功能上等同于英语的屈折动词“remembered”。她确立了关于这些结构的若干事实，将它们与组合谓语区分开来：

#ex(8)[
  #grid(columns: (1.6em, 1fr), column-gutter: 0.35em, row-gutter: 0.45em, align: (left + top, left + top),
    [a.], [名词成分（这里是 yaad）不是 NP 的中心语（不能被形容词修饰，也不能并列），而是类似 [N V]V 结构中的 N 成分（这些结构是递归的，除 V 和 N 之外还包含各种其他成分）。],
    [b.], [V 成分具有一定移动性（可以话题化，但不能乱序移位）；N 成分则没有。],
    [c.], [名词和动词共同负责允准论元。],
    [d.], [然而，在最常见的次类型中，动词可以与名词一致，因此在传统假设下它似乎承担一个 f-结构中的语法功能（关于形态结构的提议可能会改变这一点）。],
    [e.], [参与这一结构的动词也具有独立的动词功能。]
  )
]

与 (8a) 相伴随，没有理由相信论元会通过任何名词性策略来表达：所有论元都像是简单词汇动词的论元那样表达。

Mohanan 通过利用 LFG 部署多个表征层级这一事实，来调和这些多少有些矛盾的现象：最初包括 c-结构和 f-结构，后来又扩展到包括某种论元结构（ARG STR）和语义结构（SEM STR）（关于这些以及其他附加层级的具体提议，文献中存在相当大的差异）。在她的分析中，ARG STR 介于 f-结构和 SEM STR 之间，并允许一个语义上复杂的组合在某些方面像一个单层级、单小句的结构那样运作。

轻动词和名词的 SEM STR 以标准的谓词—论元组合方式结合在一起；例如，在下面意义为“remember”的例子中，上层谓词是一个隐喻解释的位移动词，而下层谓词意为“记忆”，上层谓词的目的地（Destination）与下层谓词的体验者（Experiencer）同一，下层谓词还有一个“被体验者”（Experienced）论元：

#ex(9)[
  #align(center)[
    #fs(
      ("rel", "come"),
      ("dest", "［］"),
      ("come-er", fs(
        ("rel", "memory"),
        ("exp-er", fs(("exp-ed", "［］")))
      ))
    )
  ]
]

Mohanan 根据反身化现象论证说，这些结构构成一个“单小句”的集合（Mohanan 1994: 281, 1997: 443–444），但这里有一个问题。她表明复合谓语分为两种类型。在占多数的类型中，如果主语是作格，轻动词在性上与名词一致，这恰恰与名词是普通直接宾语时会发生的情况相同。此外，这个名词的唯一论元必须用旁格，绝不能是主格（没有任何显性格标记）或宾格。在另一种类型中，动词不能与名词一致，而名词的任何唯一论元都像普通直接宾语那样是主格/宾格（Mohanan 1997: 457–469）。这表明在第一种类型中有两个 f-结构层级，较低层级对论元的标记乃至其语法功能产生影响。我不清楚如何把一致现象与单小句性这一主题整合起来（但它与各种形式的论元共享并不冲突）。

总之，第一种类型类似于 Matsumoto 所分析的组合谓语，但在反身化行为上有明显差异；而第二种类型似乎更像主要不是由 LFG 研究者、而是由类型学取向的研究者如 Schultze-Berndt (2000) 等所考察的那些结构，其中似乎没有证据表明非动词成分（常称为副动词 coverb）承担任何语法功能。这两种类型在 1990 年代之后的 LFG 文献中似乎都没有引起太多注意，这一状况或许应当加以弥补。

#sec[“重组”复合谓语]

这些结构似乎是 1990 年代以来引起讨论最多的结构，但关于应如何处理它们尚未形成完全共识。从 LFG 的角度看，它们总体上像是控制结构，其次级结构的句法自主性比前一种类型更明显；但主要结构和次级结构也表现出被压缩进单一 f-结构（单小句性）的迹象，并有一些反对 xcomp 分析的证据。对这些结构的研究似乎始于 1980 年代末和 1990 年代初，较早的完整发表是 Butt (1993, 1995) 对乌尔都语的研究，以及 Alsina (1996) 对加泰罗尼亚语的研究。#footnote[这是对 Alsina (1993) 中罗曼语部分工作的改写。]这些密切相关的路径随后以较短的形式呈现于 Butt (1997) 和 Alsina (1997)。此外，Manning (1992) 就西班牙语的成分结构展开了论证，而 Andrews & Manning (1993, 1999) 则提出了在实质性修改后的 LFG 版本中处理这些结构的方式。稍后，人们开始研究大陆斯堪的纳维亚语言中的类似结构；最近的综述见 Lødrup (2014a)，其中特别引用了 Niño (1997) 和 Sells (2004) 较早的 LFG 工作。这项工作在描写层面提出了相当多有趣的问题，但似乎并未引起大量理论关注。

这些结构的研究与 Ishikawa 和 Matsumoto 早先关于日语的工作的区别在于：有证据表明存在单小句性，说明尽管它们表面上像 xcomp 结构，却只有一个 f-结构层级，构成了 LFG 版本的 Aissen & Perlmutter (1983) 的“小句合并”（Clause Union）或 Rizzi (1978) 的“重组”（Restructuring）。然而，这与支持与 c-结构相配的层级性语义解释的证据之间产生了张力，对此已经提出了各种解决方案。乌尔都语—印地语#footnote[在这一组合中把乌尔都语放在前面，因为实际工作主要针对乌尔都语，但与印地语的研究具有高度适用性和密切联系。]和罗曼语这两条线索为图景贡献了颇为不同的要素；我们先从乌尔都语—印地语开始，然后考察罗曼语，最后对大陆斯堪的纳维亚语作一些较简短的观察。本节以一些理论讨论作结。

#subsec[乌尔都语—印地语]

Butt (1993, 1995, 1997) 考察了两种复合谓语结构：与“指令式”结构形成有趣对比的“允许式”，以及“体貌”复合谓语；前者似乎是一种普通的 xcomp 结构。前者在随后的讨论中占据了突出位置，而后者迄今似乎只引起了较为有限的兴趣。

#subsubsec[允许式]

Butt 对允许式结构的处理至少以两种方式为此后的讨论作出了基础性贡献。第一，她表明“复合谓语”（允许式）与“补足语结构”（指令式）之间存在区别，二者各自都可以出现于相同的两种不同成分结构中：一种是从属动词作为其自身 VP 的中心语，另一种是它与轻动词构成复合动词。既然在罗曼语中这两种结构都曾被论证过，那么能够在单一语言中同时发现二者就非常有意义。第二，她运用了若干最初由 Mohanan (1994) 为表明允许式是单小句而开发的测试。这些测试涉及（与宾语的）一致、控制和回指现象。

涉及回指的测试尤其重要，因为它们否定了以 Ishikawa 或 Matsumoto 的方式把允许式分析为 xcomp 的可能性。有两个相关现象：apnaa 的约束回指，以及 uskaa 的异指（obviation），如下面选自 Andrews & Manning (1999) 的例子所示：

#ex(10)[
  Urdu\
  #grid(columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.55em, align: (left + top, left + top),
    [a.], [#gline([Anjum#sub[i]], [ne], [Saddaf#sub[j]], [ko], [apnaa#sub[i/∗j]], [xat], [likh-ne], [di-yaa]) \
      #ggloss([Anjum], [erg], [Saddaf], [dat], [self's], [letter.m.nom], [write-inf], [give-prf.m.sg]) \
      ‘Anjum#sub[i] 让 Saddaf#sub[j] 写了她#sub[i/∗j] 的信。’],
    [b.], [#gline([Anjum#sub[i]], [ne], [Saddaf#sub[j]], [ko], [us-kaa#sub[∗i/j]], [xat], [likh-ne], [di-yaa]) \
      #ggloss([Anjum], [erg], [Saddaf], [dat], [her], [letter.m.nom], [write-inf], [give-prf.m.sg]) \
      ‘Anjum#sub[i] 让 Saddaf#sub[j] 写了她#sub[∗i/j] 的信。’],
    [c.], [#gline([Anjum#sub[i]], [ne], [Saddaf#sub[j]], [ko], [apnaa#sub[i/j]], [xat], [likh-ne], [ko], [kah-aa]) \
      #ggloss([Anjum], [erg], [Saddaf], [dat], [self's], [letter.m.nom], [write-inf], [acc], [say-prf.m.sg]) \
      ‘Anjum#sub[i] 告诉 Saddaf#sub[j] 写她#sub[i/j] 的信。’],
    [d.], [#gline([Anjum#sub[i]], [ne], [Saddaf#sub[j]], [ko], [us-kaa#sub[i/∗j]], [xat], [likh-ne], [ko], [kah-aa]) \
      #ggloss([Anjum], [erg], [Saddaf], [dat], [her], [letter.m.nom], [write-inf], [acc], [say-prf.m.sg]) \
      ‘Anjum#sub[i] 告诉 Saddaf#sub[j] 写她#sub[i/∗j] 的信。’]
  )
]

(10a) 和 (10b) 是允许式。我们在 (10a) 中看到，约束代词 apnaa 可以由显性句法主语 Anjum 作为先行语，却不能由充当所谓“被使役施事”（causee agent）#footnote[被使役施事是使役/允许式结构中嵌入动词的施事。]的显性宾语 Saddaf 作为先行语。但在 (10b) 中，自由代词 uskaa 的情况恰好相反：与使役对象施事的同指是好的，而与显性主语的同指是坏的。在两种情况下，事实都如同简单小句中的情形。关于单小句性的这一论证及其他论证的更新版本见 Butt (2014)，其中还讨论了 Davison (2013) 的观察，即 (10a) 中的同标是对事实的过度简化：有些说话者确实接受与显性主语或被使役施事中的任一者同指。Butt 解释说，这是因为跨语言地看，约束代词常常可以接受“逻辑主语”（谓词中等级最高的论元）作为其先行语，而不管它是否为句法主语。因此，像 (10a) 这样的例子在说话者内部的变异并不是关键问题。

允许式的另一个重要特征是，它似乎与指令式具有相同的 c-结构构型。要么嵌入动词及其补足语可以表现为一个 VP，它可以作为一个整体乱序移到句首，但不能被打断；要么两个动词可以表现为一个复合动词，而名词性补足语可以乱序移位，此时两个动词只能作为一个整体移动（Butt 1995: 43–47, 1997: 113–115）。下面选自 Andrews & Manning (1999: 23) 的例子说明了 VP 乱序及不可打断性：

#ex(11)[
  Urdu 指令式（双小句）\
  #grid(columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.5em, align: (left + top, left + top),
    [a.], [#gline([Anjum], [ne], [ciṭṭʰii], [likʰ-ne], [ko], [Saddaf], [ko], [kah-aa]) \
      #ggloss([Anjum], [erg], [letter(nom)], [write-inf], [acc], [Saddaf], [dat], [say-prf.m.sg]) \
      ‘Anjum 告诉 Saddaf 写一封信。’],
    [b.], [#gline([Anjum], [ne], [kah-aa], [Saddaf], [ko], [ciṭṭʰii], [likʰ-ne], [ko]) \
      #ggloss([Anjum], [erg], [say-prf.m.sg], [Saddaf], [dat], [letter.nom], [write-inf], [acc]) \
      ‘Anjum 告诉 Saddaf 写一封信。’],
    [c.], [#text[\*Anjum ne kah-aa ciṭṭʰii Saddaf ko likʰ-ne ko]]
  )
]

#ex(12)[
  Urdu 允许式（单小句）\
  #grid(columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.5em, align: (left + top, left + top),
    [a.], [#gline([Anjum], [ne], [ciṭṭʰii], [likʰ-ne], [Saddaf], [ko], [d-ii]) \
      #ggloss([Anjum], [erg], [letter(nom)], [write-inf], [Saddaf], [dat], [give-prf.f.sg]) \
      ‘Anjum 让 Saddaf 写了一封信。’],
    [b.], [#gline([Anjum], [ne], [d-ii], [Saddaf], [ko], [ciṭṭʰii], [likʰ-ne]) \
      #ggloss([Anjum], [erg], [give-prf.f.sg], [Saddaf], [dat], [letter(nom)], [write-inf]) \
      ‘Anjum 让 Saddaf 写了一封信。’],
    [c.], [#text[\*Anjum ne d-ii ciṭṭʰii Saddaf ko likʰ-ne]]
  )
]

(b) 例由于语用原因而有所退化，#footnote[由 Miriam Butt 给 Christopher Manning 的个人通信，1997。]而 (c) 例则不合语法。

但不可打断性存在表面上的例外，它们恰好发生在两个 V 相邻时，这促使人们提出一种表层复合动词结构，类似于 Mohanan 考察的“名词+动词”结构：

#ex(13)[
  Urdu\
  a. Anjum ne Saddaf ko likʰ-ne ko kah-aa ciṭṭʰii.\
  b. Anjum ne likʰ-ne ko kah-aa Saddaf ko ciṭṭʰii.
]

#ex(14)[
  Urdu\
  a. Anjum ne Saddaf ko likʰ-ne d-ii ciṭṭʰii.\
  b. Anjum ne likʰ-ne d-ii Saddaf ko ciṭṭʰii.
]

这至少有两方面的重要意义。第一，正如 Butt 所强调的，它证实了 LFG 的论点：存在（至少）两个不同的层级——c-结构和 f-结构——并且二者具有相当程度的独立性，因为这两种 c-结构中的每一种都可以与两种 f-结构中的任一种共同出现。第二，这两种 c-结构都曾被提出来分析罗曼语的复合谓语，例如 Manning (1992) 论证西班牙语复合谓语的 VP 补足语，类似地 Alsina (1996) 论证 Chicheŵa 语；而 Kayne (1975) 及后续工作则论证法语使役结构的复合动词处理。注意，(13) 中的例子要求能够在矩阵小句中把一个 NP 标注为 xcomp obj（Butt 1997: 117, 例 (19a)），这也是 Ishikawa 和 Matsumoto 对日语分析所需要的。

#subsubsec[体貌复合谓语]

允许式复合谓语似乎与许多补足语结构（例如英语的 let 或 allow）具有相同的语义结构，只是 c-结构和 f-结构的包装不同；而体貌复合谓语的语义则较难解释。它们关注动作的完成、开始和意愿性等属性，却并不给人一种把主要动词当作论元的感觉（这通常是下文所考虑的罗曼语复合谓语的情形）。相反，Butt 使用 Jackendoff (1990) 的一般框架赋予它们一种丰富的论元结构，使其与主要动词的论元结构相结合。一些例子是：

#ex(15)[
  Urdu\
  #grid(columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.55em, align: (left + top, left + top),
    [a.], [#gline([Anjum], [ne], [ciṭṭii], [likʰ], [l-ii]) \
      #ggloss([Anjum], [erg], [note.f.nom], [write], [take-prf.f.sg]) \
      ‘Anjum 写了（完整地）一张字条。’（Butt 1995: 93）],
    [b.], [#gline([vo], [ro], [paṛ-aa]) \
      #ggloss([he.nom], [cry], [fall-prf.m.sg]) \
      ‘他（不由自主地）哭了起来。’（Butt 1995: 109）],
    [c.], [#gline([us], [ne], [ro], [ḍaal-aa]) \
      #ggloss([he], [erg], [cry], [put-prf.m.sg]) \
      ‘他（故意地）大哭了一场。’（Butt 1995: 109）]
  )
]

Butt 表明这些结构通过了单小句性测试，但其中唯一真正重要的测试是与宾语的一致，如 (15a) 所示；#footnote[尽管施事在语义上是阴性，但它也是作格，所以动词不可能与它一致。]因为如果它们是 xcomp，补足语主语和矩阵主语就会相同，那么回指和控制测试就会得到相同的结果。她还表明这些 c-结构有所不同：由于 VP 结构不可用，只有带复合动词的那种结构才可能。

这些结构似乎与罗曼语中的不及物复合谓语相当不同；从语义角度看，后者似乎是普通 xcomp 的句法替代形式。也许正因如此，此后对它们的工作相对较少，但请参见 Butt (2010)。

#subsec[罗曼语]

罗曼语中复合谓语的 LFG 处理大致在同一时期发展起来，并与印地语和乌尔都语的工作密切交流，主要由 Alex Alsina 和 Christopher Manning 完成，见 Alsina (1993, 1996, 1997)、Manning (1992, 1996b) 以及 Andrews & Manning (1993, 1999)；这些工作建立在早先主要属于关系语法（Relational Grammar）和政府—约束理论框架的研究之上。

尽管乌尔都语—印地语的允许式复合谓语与罗曼语的复合谓语之间有许多相似之处，但在一些经验上更引人注目的现象上存在显著差异。在乌尔都语—印地语的允许式中，有明确证据表明存在两种不同的成分结构：一种是复合动词，另一种是 VP 补足语；二者也都被指令式使用，而指令式显然是一种控制结构，在 f-结构中带有 xcomp 语法功能。然而在罗曼语中，尽管也有在形态上类似复合谓语的 xcomp，但它们具有不同的语序特征，暗示着不同的 c-结构。此外，许多动词可以出现在任一种结构中，不同动词的偏好各不相同。

罗曼语中 xcomp 结构与复合谓语结构的语序相关性在 LFG 文献中似乎讨论得不多，但 Sheehan (2016: 982) 作了考虑；她说明在法语中感知动词两种结构都可能，其中 xcomp 结构（即极简主义框架中的例外格标记 ECM）更受偏好：

#ex(16)[
  French\
  #grid(columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.55em, align: (left + top, left + top),
    [a.], [#gline([Jean], [voir], [Marie], [manger], [le], [gâteau.]) \
      #ggloss([Jean], [sees], [Marie], [eat.inf], [the], [cake]) \
      ‘Jean 看见 Marie 在吃蛋糕。’（Sheehan (2016: 982, 例 8b)，ECM/xcomp）],
    [b.], [#gline([Jean], [voit], [manger], [le], [gâteau], [à], [Marie.]) \
      #ggloss([Jean], [sees], [eat], [the], [cake], [to], [Mary]) \
      ‘Jean 看见 Marie 在吃蛋糕。’（例 15a，第 983 页；Sheehan (2016: 983, 例 15a)，重组/复合谓语）]
  )
]

文献一致认为，任何支持复合谓语结构的证据都不能出现在 ECM/控制结构语序中。

从表面上看，对于复合谓语而言，类似印地语的复合动词结构似乎可行，但正如我们将要讨论的，LFG 文献提供了若干反对这一点的论证。另一个差异是，罗曼语语言有大量证据表明轻动词的不同排列会产生不同解释，并且轻动词对语义上从属的动词有更为丰富的形态标记系统。这些现象给一个 f-结构为扁平结构的提议带来了困难。

此外，这些结构的语义范围比乌尔都语—印地语中的更加多样，包括：

#ex(17)[
  #grid(columns: (1.6em, 1fr), column-gutter: 0.35em, row-gutter: 0.45em, align: (left + top, left + top),
    [a.], [使役，包括许可、命令和劝说等引申义；],
    [b.], [“情态”（能力、可能性、愿望）；],
    [c.], [体貌（开始和完成，以及完成体和进行体）；],
    [d.], [伴随位移。]
  )
]

另一个差异是，在乌尔都语—印地语中轻动词列表似乎是有限且封闭的，而在某些罗曼语语言中它似乎更大、更模糊；例如 Solà (2002: 226–228) 列出了加泰罗尼亚语中的 31 个谓词（不包括传统的体貌助动词，它们可以有论元的附着词攀升），并且他指出还有更多。#footnote[另请注意 García (2009: 185) 在强功能主义路径下的相关观察：通常排斥复合谓语迹象（如附着词攀升，见下文）的结构，在某些语用条件下也可能接受它。]

小句合并最常用的论证是“附着词攀升”（clitic climbing）现象，即动词前附着词出现在轻动词之前，而不是紧邻它作为其论元的动词：

#ex(18)[
  Spanish\
  #gline([Lo], [quiero], [ver.]) \
  #ggloss([it], [want.1.sg], [see.inf])\
  ‘我想看见它。’
]

原则上，可以通过允许附着词携带诸如“(↑ xcomp\* obj) = ↓”这样的标注来绕开这一论证；但这存在一些问题，例如 Rizzi (1978: 120) 最初指出的：在意大利语中，当假定的 xcomp 通过 wh-移位被前置时（以及其他各种情形下），附着词攀升的能力就消失了：

#ex(19)[
  Italian\
  #grid(columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.55em, align: (left + top, left + top),
    [a.], [#gline([questi], [argomenti,], [dei], [quali], [ti], [verrò], [a], [parlare], [al], [più], [presto,], […]) \
      #ggloss([these], [arguments], [of.the], [which], [you.dat], [come.fut.1sg], [to], [talk.inf], [as], [soon], [as possible], […]) \
      ‘这些论元，我最早将尽快开始谈论它们，……’],
    [b.], [#text[\*] #gline([questi], [argomenti,], [a], [parlare], [dei], [quali], [ti], [verrò], [a], [più], [presto,], […]) \
      #ggloss([these], [arguments], [to], [talk.inf], [of.the], [which], [you.dat], [come.fut.1sg], [as], [soon], [as possible], […]) \
      ‘这些论元，我最早将尽快开始谈论它们，……’]
  )
]

在 LFG 中，这至少表明这些表面上的 VP 有两种可能的标注：一种允许（ pied-piped）wh-移位，另一种不允许。

附着词攀升的一个重要特征——Sheehan (2016) 以及 Andrews & Manning (1993) 都讨论过——是它通常并非强制性的，而是可选的，受复杂的偏好和条件制约；García (2009) 从功能角度对此作了广泛讨论。

文献中还有各种进一步论证在 Andrews & Manning (1999: 47–59) 中从 LFG 视角得到评述，其中我们将特别提到 Alsina (1996: 217) 为加泰罗尼亚语提出的一个论证：它表明重组结构中的表面补足语没有主语，这一点与 xcomp 不同。其论证是：被使役施事不能承载赤裸的浮动量词，而非显性的等值不定式主语可以：

#ex(20)[
  Catalan（Alsina, p.c.）\
  #grid(columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.55em, align: (left + top, left + top),
    [a.], [#gline([Els], [metges#sub[i]], [ens#sub[j]], [deixen], [beure], [una], [cervesa], [cadascun#sub[i/∗j].]) \
      #ggloss([the], [doctors], [us], [let], [drink], [a], [beer], [each]) \
      ‘每位医生都让我们喝一杯啤酒。’\
      　\*‘几位医生让我们每人喝一杯啤酒。’],
    [b.], [#gline([Els], [metges#sub[i]], [ens#sub[j]], [han], [convençut], [beure], [una], [cervesa], [cadascun#sub[i/∗j].]) \
      #ggloss([the], [doctors], [us], [have], [convinced], [drink], [a], [beer], [each]) \
      ‘每位医生都说服我们喝一杯啤酒。’\
      　\*‘几位医生说服了我们每人喝一杯啤酒。’]
  )
]

这与 Mohanan 和 Butt 从印地语和乌尔都语回指现象出发为小句合并提出的论证属于同一类。

罗曼语中支持小句合并的论证与乌尔都语—印地语中的类似，但 c-结构的情况则不那么清楚，因为这里没有可以与 Butt 的论证相媲美的东西来表明 VP 结构和复合 V 结构都可使用。相反，两种结构都曾被论证过：复合 V 结构主要在 HPSG 中（Abeillé & Godard 1994, 1996），VP 补足语则在 LFG 中。Manning (1992, 1996b) 大量借鉴 Kayne 等人此前关于法语的工作，指出附着词在西班牙语和法语中都可以从并列的 VP（每个都有自己的被使役施事）中攀升出来：

#ex(21)[
  #grid(columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.55em, align: (left + top, left + top),
    [a.], [French\
      #gline([Marie], [le], [ferait], [lire], [à], [Jean], [et], [dechirer], [à], [Paul.]) \
      #ggloss([Marie], [it], [will.make], [read.inf], [to], [Jean], [and], [tear up.inf], [to], [Paul]) \
      ‘Marie 会让 Jean 读它，让 Paul 撕碎它。’],
    [b.], [Spanish\
      #gline([Carlos], [me], [estaba], [tratando], [de], [topar], [y], [de], [empujar], [contra], [María.]) \
      #ggloss([Carlos], [me], [was], [trying], [of], [bump.inf], [and], [of], [push.inf], [against], [Maria]) \
      ‘Carlos 当时正试图撞到我，并把我推向 Maria。’]
  )
]

他反驳了用并列缩减来解释这一现象的各种提议。

Alsina (1997: 226) 从并列结构给出一个论证，并补充了来自名词化以及各种成分（如用逗号停顿隔开的句子副词）可以插入主要动词和轻动词之间的论证：

#ex(22)[
  Catalan\
  #grid(columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.55em, align: (left + top, left + top),
    [a.], [#gline([La], [Maria], [ha], [fet], [de debó], [riure], [el], [nen.]) \
      #ggloss([the], [Mary], [has], [made], [truly], [laugh.inf], [the], [boy]) \
      ‘Mary 真的把那个男孩逗笑了。’],
    [b.], [#gline([La], [Maria], [ha], [fet,], [em], [penso,], [riure], [el], [nen.]) \
      #ggloss([the], [Mary], [has], [made], [I], [think], [laugh.inf], [the], [boy]) \
      ‘Mary 把那个男孩逗笑了，我想。’]
  )
]

尽管某些类型的助词常可插入复合动词结构中，#footnote[如 Aikhenvald (2003) 对塔里亚纳语、Schultze-Berndt (2000) 对 Jaminjung 语的讨论。]但这似乎超出了通常允许的范围，从而证实了这一论证。

尽管 LFG 文献对复合谓语的 c-结构谈得不多，我建议可以合理地提出：它们是“内层 VP”或 V 扩展为 V 和 VP，如 (23a) 所示；而 xcomp/控制/ECM 结构则是 VP 的扩展，如 (23b) 所示：

#ex(23)[
  #grid(columns: (1fr, 1fr), column-gutter: 1.6em, align: top)[
    #align(center)[
      #ctreebox(above: 0.1em, below: 0.1em, ctree((
        [VP],
        ([V], ([V], [V]), ([VP], [VP]))
      )))
      #text(size: 8.6pt)[a.]
    ]
  ][
    #align(center)[
      #ctreebox(above: 0.1em, below: 0.1em, ctree((
        [VP],
        ([V], ([V], [V])),
        ([NP], [NP]),
        ([VP], [VP])
      )))
      #text(size: 8.6pt)[b.]
    ]
  ]
]

c-结构差异的性质仍有待充分阐明。

尽管罗曼语复合谓语的成分结构性质并不完全清楚，但有一点是清楚的：c-结构对语义解释有影响。Alsina (1997: 238) 提供的例子表明，相同的轻动词在加泰罗尼亚语小句合并结构中可出现于不同排列，Solà (2002: 239) 又提供了几个例子：

#ex(24)[
  Catalan\
  #grid(columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.55em, align: (left + top, left + top),
    [a.], [#gline([Li], [acabo], [de], [fer], [llegir], [la], [carta.]) \
      #ggloss([him.dat], [finish.1sg], [of], [make.inf], [read.inf], [the], [letter]) \
      ‘我做完让他读那封信这件事。’（Alsina 1997: 238）],
    [b.], [#gline([Li], [faig], [acabar], [de], [llegir], [la], [carta.]) \
      #ggloss([him.dat], [make.1sg], [finish.inf], [of], [read.inf], [the], [letter]) \
      ‘我让他读完那封信。’（Alsina 1997: 238）],
    [c.], [#gline([Les], [pot], [aver], [vistes.]) \
      #ggloss([them.f.pl], [can.sg], [have.inf], [seen.pst.ptcp.f.pl]) \
      ‘他/她可能已经见过她们。’（Solà 2002: 239）],
    [d.], [#gline([Les], [ha], [pogudes], [veure.]) \
      #ggloss([them.f.pl], [have.3sg], [been able.pst.ptcp.f.pl], [see.inf]) \
      ‘他/她已经能够看见她们。’（Solà 2002: 239）]
  )
]

另一方面，在乌尔都语中，多个轻动词的出现顺序与语义解释一致（假设中心语居末的次序），但尚未产生多个可能次序的情形。因此，如何在罗曼语语言中控制语义解释的问题更为尖锐，而如何做到这一点也存在分歧，我们将在下文讨论。

罗曼语的最后一个特征是，从属动词形式丰富得多。有三种屈折范畴：不定式、主动（现在）分词和被动（过去）分词，后者既有与主语一致的变体，也有不一致的变体；此外还有把谓词标记指定为诸如 a “to/at”、de “of” 等（历史上多为介词）的问题。这意味着如何标记从属动词的问题更为尖锐。不过，正如我们将看到的，理论处理并不像语义那样棘手。

#subsec[大陆斯堪的纳维亚语]

斯堪的纳维亚语结构最显著的特征是，支持单小句性的最明显证据是轻动词与其语义补足语之间表面上的动词特征一致，如下列挪威语例子所示：

#ex(25)[
  Norwegian（Lødrup 2014a: 4）\
  #grid(columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.55em, align: (left + top, left + top),
    [a.], [#gline([Forsøk], [å], [les!]) \
      #ggloss([try.imp], [to], [read.imp]) \
      ‘试着读！’],
    [b.], [#gline([Det], [har], [jeg], [glemt], [å], [fortalt.]) \
      #ggloss([that], [have.prs], [I], [forget.ptcp], [to], [tell.ptcp]) \
      ‘我忘了说那件事。’],
    [c.], [#gline([Jeg], [prøvde], [å], [leste], [det], [lure], [smilet], [hennes.]) \
      #ggloss([I], [try.pst], [to], [read.pst], [the], [sly], [grin.def], [her]) \
      ‘我试着读出她狡猾的笑容。’]
  )
]

上述例子中的屈折一致是可选的：在祈使形式 (25a) 中最常见，在分词 (25b) 中较少见，在限定过去时 (25c) 中只有部分说话者可以接受。

关于重新分析，讨论最多的证据是“长被动”（long passives），按 Lødrup (2014b) 的分析，它们可以说是由与被动语态相关的形态特征跨越两个层级共享而产生的。一个例子是：

#ex(26)[
  Norwegian（Lødrup 2014b: 388）\
  #gline([at], [vaskemaskin-en], [må], [huskes], [å], [slås], [på]) \
  #ggloss([that], [washing machine-the], [must], [remember.inf.pass], [‘to’], [turn.inf.pass], [on])\
  ‘你必须记得打开洗衣机。’
]

(25) 的时—式特征似乎从上层动词向下渗透到下层动词，而 (26) 的语态特征则向相反方向渗透，这在某种程度上让人想起 Andrews & Manning (1999: 56–60) 对意大利语助动词选择的分析。#footnote[据我回忆，这归功于 Manning。]这表明这是一种复合谓语结构，其中两个动词都与同一个 f-结构相关联。Lødrup 还讨论了与这些类似但似乎不是复合谓语结构的进一步动词结构；因篇幅所限，这里不讨论。类似现象似乎也见于瑞典语和丹麦语，但未见诸冰岛语的报道。

#subsec[理论路径]

从这些语言的材料中得出的一个核心结论是：表面上多个层级的 c-结构对应于一个层级的 f-结构。例如，按照 Butt 和 Alsina 的分析，(24a) 的 f-结构将是：

#ex(27)[
  #align(center)[
    #fs(
      ("subj", fs(("pred", "‘pro’"), ("pers", "1"), ("num", "sg"))),
      ("pred", "‘finish-make-read’"),
      ("obj", fs(("spec", "def"), ("gend", "fem"), ("num", "sg"), ("pred", "‘letter’"))),
      ("obj#sub[θ]", fs(("case", "dat"), ("num", "sg"), ("pers", "3")))
    )
  ]
]

由此产生三个问题：

#ex(28)[
  #grid(columns: (1.6em, 1fr), column-gutter: 0.35em, row-gutter: 0.45em, align: (left + top, left + top),
    [a.], [形态标记],
    [b.], [多个 pred 值如何合并为一个],
    [c.], [排列方式对语义解释的影响]
  )
]

(28a) 最容易处理，因为正如 Butt et al. (1999) 所讨论的，可以通过提出一个形态投射（m-结构）来管理它；该投射直接从 c-结构生成，相关特征信息可以存储在其中。通常提出的 m-结构属性是 vmark（其值为 de、a 等，用于表面上的介词性标记）和 vform（用于屈折范畴，其值为 fin、inf、prs.ptcp 和 pst.ptcp）。那么 (24) 中轻动词词汇条目的相关部分将是：

#ex(29)[
  #grid(columns: (auto, 1fr), column-gutter: 0.6em, row-gutter: 0.4em, align: (left, left),
    [a.], [#box[$"acabo": (↑m "dep" "vmark") = "de", (↑m "dep" "vform") = "inf", (↑m "vform") = "fin"$]],
    [b.], [#box[$"fer": ¬(↑m "dep" "vmark"), (↑m "dep" "vform") = "inf", (↑m "vform") = "inf"$]]
  )
]

c-结构会给所有 VP 标注 ↑=↓ 以用于 f-结构，但会在 m-结构中给它们指派一个 dep 值：

#ex(30)[
  #ctreebox(above: 0.2em, below: 0.2em, ctree(spread: 0.72, (
    [VP #ann[↑=↓]],
    ([V′ #ann[↑=↓ #linebreak() (↑m=↓)]], [li], [acabo]),
    ([VP #ann[↑=↓ #linebreak() (↑m DEP)=↓]], [de],
      ([V #ann[↑=↓]], [fer]),
      ([VP #ann[↑=↓]],
        ([V #ann[↑=↓]], [llegir]),
        ([PP #ann[(↑OBJθ)=↓]],
          ([P], [al]),
          ([NP], [nen]))))
  )))
]

这样形式就可以得到管理，这一解决方案显然也适用于印地语。

然而存在一个潜在问题：Frank & Zaenen (2002) 后来论证说，m-结构应从 f-结构而非直接从 c-结构生成。有了这一改变，形式决定就变得更复杂了。他们的解决方案涉及相当复杂的规定，适用于法语助动词；但正如 Andrews (2018b) 所讨论的，对于加泰罗尼亚语等其他一些罗曼语语言中更丰富的轻动词系统，它似乎不太可行。不过我们在这里不再深入，转而考虑下一个问题。

这个问题是：如果主要动词和轻动词都被解释为带有 pred 特征，那么 f-结构标注会产生 pred 值冲突。在主流 LFG 中已经提出了三种解决方案。第一种由 Alsina (1996: 189) 以较早的形式提出，随后由 Alsina (1997: 235–237) 以更形式化的形式提出。尽管它受到 Andrews & Manning (1999: 28–34) 的广泛批评，我认为它可以进一步修订，以削弱他们某些批评的力量。

Alsina 提议的核心思想是：轻动词有一个空的论元位置，其语义补足语的 pred 值被代入其中。示意性说明如下：

#ex(31)[
  #align(center)[
    #text(size: 9.4pt)[‘cause〈[P-A] [P-P] P∗〈…[ ]…〉〉’]
  ]
]

‘[P-A]’和‘[P-P]’代表 Dowty (1991) 的原施事和原受事角色，‘P∗’代表待填入的未指定谓词，下划线表示：在“直接使役”结构中，使役动词的受事要与被使役动词的某个论元同一。给定 (32a) 作为要填入的从属动词，一个可能的结果是 (32b)：

#ex(32)[
  #grid(columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.4em, align: (left, left),
    [a.], [‘read〈[P-A] [P-P]〉’],
    [b.], [‘cause〈[P-A] [P-P] read〈[P-A] [P-P]〉〉’]
  )
]

Alsina 没有用属性—值记法来呈现这一点，而在那种记法下 LFG 的通常合一方法可以适用；但这显然只是细枝末节。在下文中，为便于以更常规的记法形式化地构造像 (32b) 这样的复合谓语，我们将假设轻动词中的空谓词槽是某个诸如 parg 的属性的值。

下一个组成部分是这样一个思想：轻动词 VP 补足语上的“↑=↓”标注要么以特殊方式解释（Alsina 1996），要么替换为稍有不同之物（Alsina 1997）。我们采取第二种路径。在这里，这些 VP 被标注以新的标注 ↑#sub[H]=↓，其解释如下。两项最重要的规定是：第一，pred 值不在层级之间共享，这可以通过 LFG 的“限制”（restriction）机制实现；第二，VP 的 pred 值被填入轻动词 pred 的 parg 值。这可形式化如下：

#ex(33)[
  #align(center)[
    #grid(columns: (auto, auto, auto), column-gutter: 0.5em, row-gutter: 0.35em, align: left,
      [#box[$↑#sub[H]=↓$]], [#box[$=$]],
      [#box[$↑ backslash "pred" = ↓ backslash "pred"$]],
      [], [],
      [#box[$(↑ "pred" "parg") = (↓ "pred")$]]
    )
  ]
]

这一处理接近于后来 Butt & King (2006) 为乌尔都语提出的处理，区别在于他们还提出了一种不同的论元结构与配距理论处理方式。

如上阐述的 Alsina 处理比它本可以做到的稍欠清晰，因为他把 ↑#sub[H] 同时附加到轻动词 V 及其语义补足语 VP 上，而这并不必要，Butt & King (2006: 241) 已隐含地注意到这一点。在 c-结构规则中操作论元结构可能显得有些奇怪，但这些结构本身很困难，似乎抵制完全常规的处理。

最后一个要素是配距理论（linking theory）。Alsina 和 Butt 的分析都要求配距理论适用于组装后的句法结构，而不是单个词汇条目。这与词汇映射理论最初设想——应适用于词库中列出的条目——相比是一个实质性的改变。Alsina 和 Butt 的方法在细节上不同，但基本思想是：论元结构位置按照显著性层级被指派语法关系，因此最显著者将表达为 subj，除非动词是被动，此时它表达为旁格。复合谓语的配距理论，包括 Andrews & Manning (1999) 的理论，直到最近仍在某种程度上不够形式化；最近的提议包括 Lowe (2016) 使用胶水语义学，以及 Andrews (2018b) 使用 Asudeh et al. (2014) 和 Findlay (2016) 所发展出的“Kibort–Findlay 映射理论”。不过我们在这里不深入配距理论，而是评述对原始分析的一些后续提议。

Andrews & Manning (1999) 提出以一种在某些方面与原始分析没有太大不同、但置于 LFG 相当大重组之下的方式来重新分析这些材料。他们提出，不再只有 c-结构和 f-结构这两个核心层级，而是所有属性首先被指派给 c-结构节点，然后通过以属性类别表述的标注来有差别地共享，不同类别以不同方式共享，有些比其他更为积极。例如，N 理论的 bar 特征只在某些并列结构和修饰构型中在母女之间共享；category 特征共享得更广（例如在 N（= N0）与 NP（= N2）之间）。于是小句合并复合谓语将在上层 VP 与下层 VP 之间共享语法功能 subj、obj、obj#sub[θ] 等（它们被称为 ρ-投射），而 xcomp 则不共享。形态特征则不共享，实际上在分析中包含了一种原始类型的、从 c-结构而非 f-结构生成的形态投射。

这一路径反映了与 Alsina 不同的哲学立场：他提出轻动词与其语义补足语的谓词以一种从根本上不同于普通补足的方式结合，产生真正的“复合谓语”，由此产生配距的特殊性以及支持小句合并的证据。Andrews 和 Manning 并不分享这一直觉。在他们的解释中，轻动词结构出现在与补足语结构非常相似的构型中，主要区别在于前者共享语法关系而后者不共享，#footnote[轻动词的 VP 补足语作为属性 arg 的值引入；只要 xcomp 不在 ρ-投射中，arg 原则上可以与 xcomp 相同。正文未讨论这一问题。在这一路径较早的版本 Andrews & Manning (1993) 中，arg 必须是与 xcomp 不同的属性。]但其语义补足语由另一个属性 arg 引入，arg 处于与 f-结构属性 xcomp 不同的投射上，而语义组合方式在根本上相同。

这可以为如下立场辩护：有理由引入 arg 的结构与没有附着词攀升、需要 xcomp 的结构之间似乎没有重大语义差异。相比之下，Butt 和 Mohanan 考察的许多复合谓语确实似乎在轻动词和实义动词之间有更紧密的结合，这一点由 Butt 引入 Jackendoff 概念结构的各个方面所表明。这引出了进一步的问题：助动词的处理。Butt (2010) 强烈论证助动词不是轻动词，理由是一般行为和历时轨迹不同。但在罗曼语语言中，助动词往往表现出轻动词的典型行为，包括附着词攀升以及制约其表面补足语形式的能力；而非助动词性的轻动词似乎具有其他语言中普通补足语结构的语义。例如加泰罗尼亚语的 voler 在重组情况下，其意义似乎基本上与英语 want 相同，而从 LFG 角度看英语 want 并没有表现出明确的重组证据。#footnote[不过 Grano (2015) 在极简主义内部论证英语 want 确实有重组（对现代希腊语中甚至表面上更像双小句的结构也类似）。但他的论证主要基于各种修饰语不能出现，这可以用某些功能投射（或语义算子）的缺失来解释，而不是 f-结构的共享，而后者才是 LFG 中小句合并的基础。]相比之下，乌尔都语轻动词 paṛ “落”与 ḍaal “放”之间的对比分别表示偶然动作与意愿动作的对比（Butt 1995: 108–109），这种意义并不容易被通常为补足语提出的语义组合方式所捕捉。

还有三种分析需要考虑：Butt 和 King 2006 年对乌尔都语的分析、Lowe (2016) 对同一语言的颇为不同的分析，以及 Andrews (2018b) 对罗曼语的分析。Butt 和 King 的处理与这里提出的 Alsina 分析的修改版本非常相似，但有一个重要区别：它不使用配距理论，而是使用限制来阻止 subj 和 obj#sub[goal]（被使役施事的语法功能）在两层之间共享，并用一个等式来同一它们的值（Butt & King 2006: 241, 例 8）。这也许可以推广到罗曼语，但在罗曼语和印地语（想必也包括乌尔都语）中都面临一个问题：它不能解释（来自乌尔都语回指和加泰罗尼亚语主语导向副词的）证据，即被使役施事不是主语。例如在像 (10a) 这样的句子中，与主语约束的回指词 apnaa 位于一个小句核心中，其 subj 值是 Saddaf ko，因此不清楚为什么它不能被 Saddaf ko 约束，即使由于限制的作用，发生这一情况的 f-结构实际上并不属于矩阵 S 的 f-结构。

Andrews 和 Manning 的 1999 年分析以及 Butt 和 King 的 2006 年分析缺少一个对 LFG 而言相对典型的特征：一个 c-结构成分的 f-结构包含该成分所有子成分的 f-结构。我们可以称此性质为“f-结构（相对于 c-结构）的单调性”。当这一性质被丢弃时，涉及功能不确定性的分析可能以难以预测的方式失败，这也许为在可能时偏好其他分析提供了理由。一个进一步的相关点是，“遗忘”子成分的大部分抽象结构是 HPSG 及其中心特征约束的本质特征。以明显区别于 HPSG 的方式发展 LFG 很可能是个好主意。

接下来的两种分析保留了 f-结构的单调性。

第二种是 Lowe (2016) 对乌尔都语的分析；它既不用限制，也不对 LFG 框架提出任何改变，而是利用了两种不同思想。第一是把轻动词视为没有 pred 特征，而是引入诸如 [permissive +] 这样的语法特征。这对乌尔都语—印地语可行，因为轻动词的清单显然是封闭的，且它们在语义上被漂白；但对罗曼语来说不太可行，因为清单更大，而且如前所述界限不那么分明，许多动词具有相当多的词汇内容，正如前面提到的 Solà (2002) 所讨论的。另一方面，在胶水语义学下，并不清楚 pred 特征究竟 accomplish 什么，因此这可能并不是真正的问题。由于不存在 pred 特征冲突的问题，他使用了一种相当巧妙的胶水语义学技巧来获得正确解释，因篇幅有限这里无法恰当说明。在使用形态投射或类似机制的情况下，这一分析解决了所有问题，除了罗曼语中辖域解释对 c-结构的依赖。特别是，由于被使役施事 NP 在任何层级上都不是 subj 的值，乌尔都语—印地语的回指现象或加泰罗尼亚语的浮动量词都不成问题。Lowe (2016) 还对 LFG 中此前所有复合谓语分析作了极其彻底的讨论和批判。

最后一种分析是 Andrews (2018b) 的分析，它解决了层级解释问题，既不使用独立的形态投射，又遵守 f-结构单调性。它与 Andrews & Manning (1999) 和 Butt & King (2006) 的分析都有显著相似之处。它需要对 LFG 框架作一些修改，但比 Andrews 和 Manning 的路径要小得多。基本思想是把 Dalrymple & Kaplan (2000) 的“分配属性”和“混合对象”概念应用于只有一个成员的集合，从而把复合谓语结构视为一个以语义补足语为集合成员的混合对象：

#ex(34)[
  #align(center)[
    #fs(
      ("pred", "‘let’"),
      ("…", "〔 " + fs(("pred", "‘write’"), ("…", " ")) + " 〕")
    )
  ]
]

这为定位形态上要求特征提供了合适的位置，而无需新的投射；同时也为确定语义解释提供了结构，代价是需要一定数量的规定来区分需要共享的特征与不能共享的特征。Kibort–Findlay 映射理论被用来获得动词论元的恰当解释，而不必把被使役施事当作 subj 值。

#sec[形态整合的复合谓语]

这些结构可以被分析为派生形态，但由于各种原因也吸引人们把其分析为前述结构在形态上紧凑化的版本。两个主要例子是 Ishikawa (1985) 对日语的分析，以及 Alsina (1997) 对 Chicheŵa 语的分析；他们把自己对前面所讨论复合谓语结构（用作者的术语说）的分析扩展到当前这些结构。

#subsec[石川与松本论日语]

为了分析日语的 -(s)ase- 使役结构，#footnote[起始的 s 出现在以元音结尾的词干之后，而在辅音之后则没有。]Ishikawa 使用早先 LFG 工作（如 Simpson (1983)）中的技术，允许词层面的短语结构规则引入带语法功能的词干或词缀。例如，下文例 (35a) 中的动词词干 aruk-ase 被赋予树结构 (35b)：

#ex(35)[
  Japanese（Ishikawa 1985: 98）\
  #grid(columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.55em, align: (left + top, left + top),
    [a.], [#gline([John], [ga], [Mari], [ni/o], [aruk-ase-ta]) \
      #ggloss([John], [nom], [Mary], [dat/acc], [walk-cause-pst]) \
      ‘John 让 Mary 走路。’]
  )
  #v(0.4em)
  #ctreebox(above: 0.2em, below: 0.2em, ctree((
    [V #ann[(↑ XCOMP)=↓]],
    ([V #ann[(↑ PRED) = ‘aruk〈subj〉’]], [aruk]),
    ([V #ann[↑=↓ #linebreak() (↑ PRED) = ‘(s)ase〈subj, obj2, xcomp〉’ #linebreak() (↑ XCOMP SUBJ) = (↑ OBJ2)]], [-(s)ase])
  )))
  #text(size: 8.6pt)[b.]
]

被使役施事上格与宾格的区别在语义上很重要，处理为：当语法功能是 iobj2（现在记作 obj#sub[θ]）时为与格，是 obj 时为宾格。

Ishikawa 把这一分析扩展到“间接”或“受害”被动，其中主语被刻画为承受动作的影响（Kuno 1973: 303）：

#ex(36)[
  Japanese（Ishikawa 1985: 106）\
  #gline([John], [ga], [ame], [ni], [hur-are-ta]) \
  #ggloss([John], [nom], [rain], [dat], [fall-pass-dat])\
  ‘John 遭遇了雨落在他身上的事（被雨淋了）。’
]

其带标注的 c-结构是：

#ex(37)[
  #ctreebox(above: 0.2em, below: 0.2em, ctree((
    [V #ann[(↑ XCOMP)=↓]],
    ([V #ann[(↑ PRED) = ‘hur〈subj〉’]], [hur]),
    ([V #ann[↑=↓ #linebreak() (↑ PRED) = ‘(r)are〈subj, obj2, xcomp〉’ #linebreak() (↑ XCOMP SUBJ) = (↑ OBJ2)]], [-(r)are])
  )))
]

关于受害被动是否必须总是增加一个新论元，还是可以表面上类似于常规被动、只是对显性（提升的）主语表达受害，一直存在争议。Kuno 认为不增加，而 Ishikawa (1985: 114–124) 认为增加；不过论证很复杂，依赖太多日语细节，这里不再进一步讨论。

Matsumoto (1996) 对使役以及某些愿望结构提供了类似但实现方式有所不同的分析。对于后者，他论证说：把所愿望事件对象标记为宾格的愿望结构具有双小句结构，而该对象为主格的则是单小句结构：

#ex(38)[
  Japanese（Matsumoto 1996: 103）\
  #grid(columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.55em, align: (left + top, left + top),
    [a.], [#gline([boku], [wa], [hon], [o], [yomi-tai]) \
      #ggloss([I], [top], [book], [acc], [read-want]) \
      ‘我想读那本书。’],
    [b.], [#gline([boku], [wa], [hon], [ga], [yomi-tai]) \
      #ggloss([I], [top], [book], [nom], [read-want]) \
      ‘我想读那本书。’]
  )
]

Matsumoto 的论证很复杂，依赖于被动化的可能性。其中一点是，愿望形式构成形容词而非动词，而形容词本身不能被被动化。不过有一个出路：表达主观状态的形容词可以通过加后缀 -gar（意为“表现出处于该状态的迹象”）而动词化。这些派生动词与非第一人称主语搭配很自然，而原形容词则不然。尽管这些派生动词带宾格宾语，被动化方面却有差别：其基础形式排斥 ga 标记宾语的那些，也正是被动式中可接受的那些。这些是主语在某种意义上想要“拥有”宾语的动词：

#ex(39)[
  Japanese（Matsumoto 1996: 107）\
  #grid(columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.55em, align: (left + top, left + top),
    [a.], [#gline([boku], [wa], [sono], [hon], [o/ga], [yomi-tai]) \
      #ggloss([I], [top], [the], [book], [acc/nom], [read-want]) \
      ‘我想读那本书。’],
    [b.], [#gline([boku], [wa], [kare], [o/∗ga], [machi-tai]) \
      #ggloss([I], [top], [him], [acc/nom], [wait-want]) \
      ‘我想等他。’]
  )
]

正是由愿望形式派生而来、容许其受事带 ga 的动词形式才可以被动化：

#ex(40)[
  Japanese\
  #grid(columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.55em, align: (left + top, left + top),
    [a.], [#gline([sono], [hon], [wa], [minna], [ni], [yomi-ta-gar-arete-iru]) \
      #ggloss([the], [book], [top], [all], [dat], [read-want-vblz-pass-asp]) \
      ‘那本书处于人人都想读它的状态。’],
    [b.], [#text[\*] #gline([kare], [wa], [minna], [ni], [machi-ta-gar-arete-iru]) \
      #ggloss([He], [top], [all], [dat], [wait-want-vblz-pass-asp]) \
      ‘他处于人人都想等他的状态。’]
  )
]

“长被动”在上一节所讨论的具有复合谓语结构的部分语言中可能，但并非所有语言都可能（意大利语和加泰罗尼亚语中有，西班牙语中没有）；但这些例子之间的对比确实表明存在两种不同的结构。Matsumoto 还讨论了附加语解释和动词性回指的差异，以证成他所提出的双小句与单小句之间的区分。

遗憾的是，后来似乎没有多少工作把 Ishikawa 和 Matsumoto 的分析与班图语和印地语—乌尔都语的较晚分析加以比较，接下来我们就转向这些。

#subsec[阿尔西纳论班图语及类似结构]

Alsina (1997) 提出了对 Chicheŵa 语使役结构的分析，基于与 Alsina (1996) 相同的论元结构和谓词组合解释。与加泰罗尼亚语处理的区别在于 c-结构：在两种情况下 c-结构都是单小句的，但在 Chicheŵa 语中，使役成分被处理为被使役动词词干的后缀词缀，而不是像加泰罗尼亚语那样独立的形态词干。Alsina 为这一区别提供了令人信服的证据。

c-结构与 Ishikawa 和 Matsumoto 为日语提出的相同，但标注不同：它们与加泰罗尼亚语的标注相同（假设我的主张成立，即我们只需要为语义补足语使用特殊标注，而不需要为中心语使用，并调整词汇条目以适合 Alsina 的配距理论）：

#ex(41)[
  #ctreebox(above: 0.2em, below: 0.2em, ctree((
    [V #ann[$↑#sub[H]=↓$]],
    ([V #ann[(↑ PRED) = ‘sēk〈[P-A]〉’]], [sēk]),
    ([Aff #ann[(↑ PRED) = ‘ets〈[P-A] [P-P] P∗〈…[ ]…〉〉’]], [ets])
  )))
]

这一分析实际上比罗曼语的分析更适合这个结构，因为我们不必操心制约从属动词的形式，而且不同排列产生不同语义解释的问题也不会出现。

这一分析形式已被更广泛地扩展到其他“配价变化”结构，包括 Chicheŵa 语中的相互结构（Alsina 1997）、多种语言中的被动和反被动（Manning 1994, 1996a），以及澳大利亚语言中的使役和施用结构（Austin 2005）。不过，基于复合谓语的形态配价变化分析近年来似乎没有太多后续工作。例如，最近对被动结构的 LFG 分析是在 Kibort–Findlay 映射理论内部进行的（Findlay 2016），并没有使用复合谓语分析。

类型学似乎为质疑这些分析提供了一些依据。被动结构（或更准确地说，各种语言中常被称为“被动”的结构）确实常常在可能合理的复合谓语结构中涉及助动词；但据我所知，通常称为反被动的结构总是形态性的，而对于反身和相互结构，看似补足语结构而实际是复合谓语的似乎也不存在。另一个有趣的不对称出现在使役和施用结构上。正如 Austin (2005) 所讨论的，形态使役和形态施用使用同一构成成分并不罕见。

Austin 把澳大利亚多种语言中的这些结构分析为使役/施用语素引入一个轻动词 affect，而使役义与施用义的差别基于不同的论元同一模式。使役与施用的组合示例见 (Austin 2005: 32–33)：

#ex(42)[
  #grid(columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.6em, align: (left + top, left + top),
    [a.], [使役：#linebreak()
      #text(size: 9pt)[AFFECT　〈Ext Arg　Int Arg　PRED　〈Arg〉〉#linebreak()
      #h(2.9em) +vol　　−vol　　−vol]#linebreak()
      例：‘那个人把孩子转了过去。’],
    [b.], [施用：
      #text(size: 9pt)[AFFECT　〈Ext Arg　Int Arg　PRED　〈Ext Arg　Goal/Loc〉〉#linebreak()
      #h(2.9em) +vol　　−vol　　+vol　　−vol]#linebreak()
      例：‘那个人嘲笑那个孩子。’]
  )
]
在使役中，affect 谓词的施事性论元与嵌入谓词的非宾格论元同一；而在施用中，两个谓词的施事性论元同一，同时 affect 的第二论元与嵌入动词的处所/方向论元同一。

这捕捉到了如下思想：这类动词的施用结构常常表达处所/方向受该动作影响的意义。

不过，这一分析也许存在类型学问题：使役常常由看起来像、且往往似乎确实是补足语结构的结构来表达，而施用则不是这样；不过施用的意义有时由连动结构表达，我们将在下一节考虑。这一类型学差异暗示着根本性的结构差异，但也有证据表明二者相关，因为同一个构成成分有时兼用于二者。我建议 affect 概念对二者是共同的，论元共享如 Austin 所提议，但结构关系不同。我们可以部分地使用 Anna Wierzbicka 及其同事的“自然语义元语言”（NSM）方法来表达它们（Wierzbicka 2006, Goddard 2011），该方法可以被视为一种用高度可译的简单词语表达意义的技术。#footnote[Andrews (2016) 尝试以受形式语义学训练的人可能理解的形式来表达 NSM 的基本思想。]对于使役，其意义是：#footnote[使役的 NSM 解释（称为“explications”）往往在“because of this”之后包含“after this”，但我建议最好把它处理为由一条规律（结果在其原因之后，至少就个体的局部时间线而言，不考虑科幻场景）所允准的推断。]

#ex(43)[
  #grid(columns: (1fr, 1fr), column-gutter: 0.6em, align: top)[
    [X does something to Y], [Because of this, 〈Caused Event〉]
  ]
]

对于施用，似乎不存在与 X 对 Y 所做之事不同的被使役事件；相反，X 所做之事本身就构成了 X 对 Y 做某事。为此我建议如下：

#ex(44)[
  #grid(columns: (1fr, 1fr), column-gutter: 0.6em, align: top)[
    [〈Applied event, performed by X involving Y〉], [This is X doing something to Y.]
  ]
]

这当然远不是对这些结构差异的完整解释，但也许是一个开端。特别是， (44) 中表达的同一关系似乎很可能不是通常由补足语结构表达的东西。

无论是这些关于形态使役和配价变化操作的当代分析，还是 Ishikawa 和 Matsumoto 早期把它们视为形态表达的 xcomp 结构的分析，近年来都没有得到多少讨论。

#sec[连动结构]

我们最后一种类型是连动结构（SVC）。对于这些结构，也许首先出现的问题是如何定义它们，这是一个颇有争议的问题。这里我将大致遵循 Aikhenvald (2006b)，把它们定义为满足以下条件的结构：

#ex(45)[
  #grid(columns: (1.6em, 1fr), column-gutter: 0.35em, row-gutter: 0.45em, align: (left + top, left + top),
    [a.], [有至少部分小句合并的某种证据；],
    [b.], [没有显性的从属或并列标记。]
  )
]

(45a) 表明 SVC 是复合谓语或至少是控制结构；而 (45b) 在形式句法分析中没有明确地位，但对其功能特征和历时发展倾向来说很可能非常重要，因为它们没有提供多少关于其句法结构是什么的显性线索。

SVC 在 LFG 文献中未受到太多关注，主要例外是 Andrews & Manning (1999) 对塔里亚纳语的处理、#footnote[并在 Andrews (2018a) 中对 Andrews (2018b) 框架作了更新。]Bodomo (1997) 对达加雷语和阿坎语的处理（附带对其他语言的观察），以及 Lovestrand (2018) 最近对巴拉因语的分析。在本节中，我将考虑这三种语言，然后简要考察米苏马尔潘语的使役结构：Andrews & Manning (1999) 把它当作复合谓语处理，而 Andrews (2018a) 论证它是某种不同的东西。

#subsec[塔里亚纳语]

塔里亚纳语 SVC#footnote[关于描写性说明，参见 Aikhenvald (2003, 2006a)。]由一系列在人称上作相同屈折的动词构成，另有一些语法标记只在若干位置上出现一次。这些结构的一个基本区分是“对称”SVC 与“不对称”SVC：前者看起来和运作起来像并列动词（但没有显性并列连词）；后者则多种多样，但其中许多在语义上类似于罗曼语复合谓语结构，并具有一定能力彼此嵌入。Andrews & Manning (1999) 以此为基础，用相似的 f-结构但不同的 c-结构来分析二者。支持这些结构单小句性的一个特别引人注目的证据是“一致依存屈折”（concordant dependent inflection）现象：被使役动词表现出与使役者的主语一致，想必是因为使役者是整个结构的主语，而不是被使役施事（它自身的施事）。下面的例子说明了这一点：

#ex(46)[
  Tariana（诱发材料，Aikhenvald p.c.）\
  #gline([nu-na=tha], [nu-ra], [nu-sata], [dineiru]) \
  #ggloss([1sg-want=frustr], [1sg-order], [1sg-ask], [money])\
  ‘我想命令（他）去要钱。’（使役上的情态）
]

在 Andrews 和 Manning 的分析中，轻动词与 c-结构母亲共享 f-投射和 a-投射（大致相当于 f-结构和论元结构），而其语义补足语只共享 f-结构，并作为属性 arg 的值被引入 a-结构。在 Andrews (2018a) 的较晚版本中，轻动词带 ↑=↓，而主要动词作为集合成员引入。

我们考虑过的其他各种分析对塔里亚纳语也同样适用，与它们对原始语料一样；而且无需引入形态投射来控制轻动词对语义补足语动词形式的支配。

#subsec[达加雷语与阿坎语]

大多数塔里亚纳语 SVC 可以被处理为句法并列结构（对称 SVC）或罗曼语型重组谓词的表达（不对称 SVC），只是形态表达技术不同。但加纳的两种主要语言达加雷语和阿坎语（Bodomo 1996, 1997 讨论）具有额外的 SVC 结构，不能归入此类分析，需要不同的处理。这些结构也比塔里亚纳语 SVC 更类似于许多其他语言中通常称为 SVC 的结构。

Bodomo (1997: 80–84) 讨论了若干类型。其特点之一是，在某些情况下，例如动作—致使，无法识别出任何可能被视为“轻动词”的嫌疑成分：#footnote[la 是达加雷语中的“事实”助词，标记肯定陈述（Bodomo 1997: 65–69）。]

#ex(47)[
  Dagaare\
  #grid(columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.55em, align: (left + top, left + top),
    [a.], [受益：\
      #gline([o], [da], [tong], [la], [toma], [ko], [ma]) \
      #ggloss([3sg], [pst], [work(v)], [fact], [work(m)], [give], [me]) \
      ‘他/她为我工作。’],
    [b.], [动作—致使（“使役”）：\
      #gline([o], [da], [daa], [ma], [la], [lɔɔ]) \
      #ggloss([3sg], [pst], [push], [me], [fact], [cause-fall]) \
      ‘他/她把我推倒了。’],
    [c.], [起始“拿”连动：\
      #gline([o], [de], [la], [gan], [ko], [ma]) \
      #ggloss([3sg], [take], [fact], [book], [give], [me]) \
      ‘他/她给了我一本书。’],
    [d.], [工具“拿”连动：\
      #gline([o], [da], [de], [la], [soɔ], [ngmaa], [a], [nɛb], [ɔɔ]) \
      #ggloss([3sg], [pst], [take], [fact], [knife], [cut], [def], [meat], [chew]) \
      ‘他/她用刀切了肉并吃了它。’],
    [e.], [指示（方向/伴随位移）：\
      #gline([o], [da], [zo], [wa-ɛ], [la]) \
      #ggloss([3sg], [pst], [run], [come.prf], [fact]) \
      ‘他/她跑到这里／他/她跑着来了。’]
  )
]

在 c-结构层面，Bodomo 提出扁平的二元 VP 结构，但没有说明像 (47d) 这样可能涉及嵌套的例子会发生什么，如下文我所建议的：

#ex(48)[
  #ctreebox(above: 0.2em, below: 0.2em, ctree(spread: 0.8, (
    [S],
    ([NP], [o #linebreak() #ggloss[he]]),
    ([I′ #ann[↑=↓]],
      ([I], [da #linebreak() #ggloss[pst]]),
      ([VP],
        ([V], [de #linebreak() #ggloss[take]]),
        ([V], [la #linebreak() #ggloss[fact]]),
        ([NP], [soɔ #linebreak() #ggloss[knife]]),
        ([VP],
          ([V], [ngmaa #linebreak() #ggloss[cut]]),
          ([NP], ([Det], [a #linebreak() #ggloss[the]]), ([N], [nɛb #linebreak() #ggloss[meat]])),
          ([VP], ([V], [ɔɔ #linebreak() #ggloss[chew]]))
        )
      )
    )
  )))
]
我提议的解释是：上面那一对 VP 构成工具连动，而嵌入在上层最右成员之下的一对则是一个搭配（(47) 中未列出的一种类型，意为“吃”）。不过 Bodomo 对此并不清楚，三个 VP 平铺在一个 VP 之下的扁平结构也与正文一致。

对于 f-结构分析，他遵循 Alsina，但作了一点修改：由于常常无法把一个动词视为轻动词、另一个视为实义动词，两个 pred 值被整合成一个“pred 链”值，其形式化方式可以有多种（他没有选定具体一种）。

语义则用“细胞理论”来处理，该理论是 Hellan & Dimitrova-Vulchanova (1996) 的“符号模型”的一部分；该模型似乎从未正式发表，但大体上与近来许多关于动词语义体貌构成的观念相容。事件具有多种属性，包括一个强制性的核心（Core）成分，以及可选的起始（Initiation）和终止（Termination）成分。尽管没有关于整个理论的已发表说明，这一路径似乎与 Butt 所采取的路径大体一致，并且有可能通过合一或通过 Kibort–Findlay 映射理论所使用的戴维森事件语义学（Asudeh et al. 2014, Findlay 2016）来实现。

例如在动作—致使结构中，第一个动词指定“动作”成分（做了什么），第二个指定“致使”成分（因为所做的事而发生了什么）。如果我们采取 Andrews (2018b) 所提出的复合谓语一般路径，就可以让一个 VP 扩展为两个 VP，每个 VP 产生集合的一个元素，并由一个“同步范畴的”（由 c-结构规则引入的）意义构造器把它们设置为主要事件的动作和致使子事件：

#ex(49)[
  #align(center)[
    #grid(columns: (auto, auto), column-gutter: 0.8em, row-gutter: 0.3em, align: (left + top, left + top),
      [VP], [#box[$arrow.r$]],
      [#box[$"VP"$] #linebreak() #box[$↓ ∈ ↑$] #linebreak() #box[$↓ = "％F"$]],
      [#box[$"VP"$] #linebreak() #box[$↓ ∈ ↑$] #linebreak() #box[$↓ = "％G"$]],
      [],
      [#grid(columns: (auto,), row-gutter: 0.25em, align: left,
        [#box[$λ e. ∃ e_1 ("Action"(e, e_1)) ∧ ∃ e_2 ("Result"(e, e_2)) :$]],
        [#box[$((％F σ "ev") ⊸ (％F σ)) ⊸ ((％G σ "ev") ⊸ (％G σ)) ⊸ (↑ σ "ev") ⊸ ↑ σ$]]
      )]
    )
  ]
]
它接受两个关于事件的谓词，并创造出一个单一的谓词，该谓词对一个事件为真，当且仅当它包含动作子事件和结果子事件。这只是关于一个充分展开的分析可能如何推进的初步建议，但我认为它表明 Bodomo 的工作提供了很好的出发点。

#subsec[巴拉因语]

Lovestrand (2018) 对巴拉因语 SVC 作了相当详细的分析，结合了对 Bresnan et al. (2016) 的 LFG 版本 X 阶理论所作的非常细致的主要修订，以及对 Asudeh et al. (2014) 和 Findlay (2016) 开创的“连通 s-结构”（语义结构）的发展。后者允许连动动词对意义作出各种贡献，足以覆盖巴拉因语中这些结构的范围，而无需像罗曼语中似乎发生的那样、并在较小程度上像塔里亚纳语中那样构建表面上的补足语结构。

这些结构的表面句法形式被论证为左向附加到 V 上的“非投射词”（Toivonen 2001）；一个典型例子是：

#ex(50)[
  Barayin\
  #ctreebox(above: 0.2em, below: 0.2em, ctree(spread: 0.8, (
    [S],
    ([NP #ann[(↑ SUBJ)=↓]], [duwa #linebreak() #ggloss[lion]]),
    ([VP #ann[↑=↓]],
      ([V #ann[↑=↓̂]],
        ([V #ann[↑=↓]], [kol-eyi #linebreak() #ggloss[go-ipfv]]),
        ([V #ann[↑=↓]], [d-eg-aga #linebreak() #ggloss[kill-ipfv-dat.3pl]])),
      ([NP #ann[(↑ OBJ)=↓]], [suu #linebreak() #ggloss[animal]]))
  )))
  #v(0.25em)
  b. #h(0.4em) #gline([duwa], [kol-eyi], [d-eg-aga], [suu]) \
  #h(1.3em) #ggloss([lion], [go-ipfv], [kill-ipfv-dat.3pl], [animal])\
  ‘狮子去为他们杀死了一只动物。’
]

这个例子的 f-结构和 s-结构将是（Lovestrand 没有明确给出，但从其他例子和 SV kol-o 的标注可以看出（Lovestrand 2018: 221））：

#ex(51)[
  #grid(columns: (1fr, 1fr), column-gutter: 1.2em, align: top)[
    #align(center)[
      #fs(
        ("subj", fs(("pred", "‘lion’"))),
        ("pred", "‘kill’"),
        ("obj", fs(("pred", "‘animal’"))),
        ("objrec", fs(("pred", "‘pro’"), ("pers", "3"), ("num", "pl")))
      )
    ]
  ][
    #align(center)[
      #fs(
        ("rel", "kill"),
        ("arg1", fs(("rel", "lion"))),
        ("arg2", fs(("rel", "animal"))),
        ("benef", fs(("rel", "they"))),
        ("path", fs(("rel", "toward"), ("arg1", " "), ("arg2", "there")))
      )
    ]
  ]
]

在 SV（SVC 结构的第一个成员）的语义中，还有一项尚未完全形式化的规定：沿路径的运动可以与主要动词的动作同时发生，也可以先于它。

pred 冲突的潜在问题通过如下提议得以避免：SV 没有 pred 特征。这可行，因为 SV 的数量有限，产生以下各类结构，每一种 Lovestrand 都作了讨论：

#ex(52)[
  #grid(columns: (1.6em, 1fr), column-gutter: 0.35em, row-gutter: 0.45em, align: (left + top, left + top),
    [a.], [指示（与诸如上例中的 kol-o “去”这样的指示位移动词构成的伴随位移）。],
    [b.], [方式（gor-o “跑”或其他方式位移动词）。],
    [c.], [站立（juk-o “站”，表示状态变化或叙述中的转折）。],
    [d.], [拿（pid-o “拿”，表示施事抓住受事）。]
  )
]

即使可能的 SV 清单最终证明至少在某种程度上是开放的，该结构中没有递归这一事实意味着额外的 pred 可以以某种方式处理，也许通过 Lovestrand (2020) 的“EP”提议的变体。这一分析另一个独特而有趣的特征是它已经在 XLE 系统中完全实现。连通 s-结构的使用与 Butt 对 Jackendoff 词汇概念结构的使用，以及 Bodomo 对未完成的细胞理论的使用，都有显著的相似之处。这显然是未来工作的一个有前景的领域。

#subsec[米苏马尔潘语]

我将考虑的最后一种情况是米苏马尔潘语系中米斯基托语和苏穆语的一些所谓连动结构，Andrews & Manning (1999) 把它们呈现为一种复合谓语。所讨论的结构具有连续小句的形式，表达事件链，但它们的解释方式范围类似于更标准的、动词无标记的 SVC 结构（Salamanca 1988）。可以说，这一解释范围证成了把它们视为 SVC 结构，无论我们是否认为其标记模式符合 (45)。

一个相当典型的例子是：

#ex(53)[
  Misumalpan（Hale 1991: 26, Andrews & Manning 1999: 93）\
  #gline([witin], [ai], [pruk-an], [kahw-ras]) \
  #ggloss([he], [me], [hit-obv.actual.3], [fall-neg])\
  ‘他打了我，而我没有倒下。’（连续解读）\
  ‘他没有把我打倒。’（使役 SVC 解读）
]

上面的后缀 -an 是“异指实际式”（obviative actual）：异指表示其动词带该标记的小句主语与下一个小句的主语不同，“实际”是一种时态。在连续解读中，各小句表示依次发生的不同事件，否定词缀作用于第二个事件。在使役 SVC 解读中，第一个小句是致使第二个事件发生的事件，否定词缀作用于整个复合事件。

Andrews & Manning (1999) 把这些结构分析为涉及一种相当不寻常的属性共享模式，而 Andrews (2018a) 论证说不需要不寻常的句法结构，并且这些解释可以通过胶水语义学获得。

#sec[结论]

LFG 对复合谓语的分析主要关注不同层级之间属性的对称共享，以及把多个动词的论元结构组合成一个与单一组语法关系相关联的论元结构的问题。一个仍然存在的挑战是在极简主义分析中更为突出的主题：涉及“缩减的投射”，即某些动词似乎没有独立主要动词所拥有的全部功能投射（Grano 2015, Wurmbrand 2017）。例如，复合谓语的下层成分常常不可能出现否定（如罗曼语中），但乌尔都语中并非如此（Butt 1995: 49）。这一领域显然还有更多工作要做，也许可以通过在 c-结构中详细说明功能投射、在胶水语义学中详细说明类型，或二者结合来实现。

#sec[致谢]

我感谢三位审稿人提出的许多非常有帮助的意见和推荐文献。

#refhead()

#refitem[Abeillé, Anne & Danièle Godard. 1994. The complementation of tense auxiliaries in French. In Raul Aranovich, William Byrne, Susanne Preuss & Martha Senturia (eds.), Proceedings of the 13th West Coast Conference on Formal Linguistics, 157–172. Stanford: Stanford Linguistics Association.]

#refitem[Abeillé, Anne & Danièle Godard. 1996. La complémentation des auxiliaires français. Langages 122. 32–61. DOI: 10.3406/lgge.1996.1748.]

#refitem[Aikhenvald, Alexandra Y. 2003. A grammar of Tariana. Cambridge, UK: Cambridge University Press.]

#refitem[Aikhenvald, Alexandra Y. 2006a. Serial verb constructions in Tariana. In Alexandra Y. Aikhenvald & R. M. W. Dixon (eds.), Serial verb constructions, 178–201. Oxford: Oxford University Press.]

#refitem[Aikhenvald, Alexandra Y. 2006b. Serial verb constructions in typological perspective. In Alexandra Y. Aikhenvald & R. M. W. Dixon (eds.), Serial verb constructions, 1–62. Oxford: Oxford University Press.]

#refitem[Aissen, Judith L. & David M. Perlmutter. 1976. Clause reduction in Spanish. In Proceedings of the 2nd annual meeting of the Berkeley Linguistics Society, 1–30. Berkeley: Berkeley Linguistics Society. DOI: 10.3765/bls.v2i0.2283.]

#refitem[Aissen, Judith L. & David M. Perlmutter. 1983. Clause reduction in Spanish. In David M. Perlmutter (ed.), Studies in Relational Grammar 1, 360–403. Chicago: University of Chicago Press. Earlier version published as Aissen & Perlmutter (1976).]

#refitem[Alsina, Alex. 1993. Predicate composition: A theory of syntactic function alternations. Stanford: Stanford University. (Doctoral dissertation).]

#refitem[Alsina, Alex. 1996. The role of argument structure in grammar: Evidence from Romance (CSLI Lecture Notes). Stanford: CSLI Publications.]

#refitem[Alsina, Alex. 1997. Causatives in Bantu and Romance. In Alex Alsina, Joan Bresnan & Peter Sells (eds.), Complex predicates, 203–246. Stanford: CSLI Publications.]

#refitem[Andrews, Avery D. 2016. Reconciling NSM and formal semantics. Australian Journal of Linguistics 36. 79–111. DOI: 10.1080/07268602.2016.1109431.]

#refitem[Andrews, Avery D. 2018a. More appendices for ‘Sets, Heads and Spreading in LFG’. https://ling.auf.net/lingbuzz/004179.]

#refitem[Andrews, Avery D. 2018b. Sets, heads and spreading in LFG. Journal of Language Modelling 6(1). 131–174. DOI: 10.15398/jlm.v6i1.175.]

#refitem[Andrews, Avery D. & Christopher D. Manning. 1993. Information-spreading and levels of representation in LFG. Tech. rep. CSLI-93-176. Stanford: Stanford University. http://nlp.stanford.edu/~manning/papers/proj.ps.]

#refitem[Andrews, Avery D. & Christopher D. Manning. 1999. Complex predicates and information spreading in LFG. Stanford: CSLI Publications.]

#refitem[Asudeh, Ash, Gianluca Giorgolo & Ida Toivonen. 2014. Meaning and valency. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’14 conference, 68–88. Stanford: CSLI Publications.]

#refitem[Austin, Peter K. 2005. Causative and applicative constructions in Australian Aboriginal languages. Unpublished manuscript, University of London. https://www.researchgate.net/publication/253456559_Causative_and_applicative_constructions_in_Australian_Aboriginal_Languages.]

#refitem[Bodomo, Adams. 1996. Complex predicates: The case of serial verbs in Dagaare and Akan. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’96 conference. Stanford: CSLI Publications.]

#refitem[Bodomo, Adams. 1997. Paths and pathfinders: Exploring the syntax and semantics of complex verbal predicates in Dagaare and other languages. Trondheim: Norwegian University of Science & Technology. (Doctoral dissertation).]

#refitem[Bresnan, Joan, Ash Asudeh, Ida Toivonen & Stephen Wechsler. 2016. Lexical-Functional Syntax. 2nd edn. (Blackwell Textbooks in Linguistics 16). Malden, MA: Wiley-Blackwell.]

#refitem[Butt, Miriam. 1993. The structure of complex predicates in Urdu. Stanford: Stanford University. (Doctoral dissertation). https://ojs.ub.uni-konstanz.de/jsal/dissertations/diss-butt.pdf.]

#refitem[Butt, Miriam. 1995. The structure of complex predicates in Urdu (Dissertations in Linguistics). Stanford: CSLI Publications.]

#refitem[Butt, Miriam. 1997. Complex predicates in Urdu. In Alex Alsina, Joan Bresnan & Peter Sells (eds.), Complex predicates, 107–150. Stanford: CSLI Publications.]

#refitem[Butt, Miriam. 2010. The light verb jungle: Still hacking away. In Mengistu Amberber, Brett Baker & Mark Harvey (eds.), Complex predicates: Cross-linguistic perspectives on event structure, 48–78. Cambridge, UK: Cambridge University Press.]

#refitem[Butt, Miriam. 2014. Control vs. complex predication: Identifying non-finite complements. Natural Language & Linguistic Theory 32. 165–190. DOI: 10.1007/s11049-013-9217-5.]

#refitem[Butt, Miriam & Tracy Holloway King. 2006. Restriction for morphological valency alternations: The Urdu causative. In Miriam Butt, Mary Dalrymple & Tracy Holloway King (eds.), Intelligent linguistic architectures: Variations on themes by Ronald M. Kaplan, 235–258. Stanford: CSLI Publications.]

#refitem[Butt, Miriam, Tracy Holloway King, María-Eugenia Niño & Frédérique Segond. 1999. A grammar writer’s cookbook. Stanford: CSLI Publications.]

#refitem[Cattell, Ray. 1984. Composite predicates in English (Syntax and Semantics 17). Sydney: Academic Press.]

#refitem[Dalrymple, Mary & Ronald M. Kaplan. 2000. Feature indeterminacy and feature resolution. Language 76. 759–798. DOI: 10.2307/417199.]

#refitem[Dalrymple, Mary, Ronald M. Kaplan, John T. III Maxwell & Annie Zaenen (eds.). 1995. Formal issues in Lexical-Functional Grammar. Stanford: CSLI Publications.]

#refitem[Davison, Alice. 2013. Non-finite complements and modality in de-na ‘allow’ in Hindi-Urdu. Natural Language & Linguistic Theory 32. 137–164. DOI: 10.1007/s11049-013-9224-6.]

#refitem[Dowty, David R. 1991. Thematic proto-roles and argument selection. Language 67. 547–619. DOI: 10.2307/415037.]

#refitem[Findlay, Jamie Y. 2016. Mapping theory without argument structure. Journal of Language Modelling 4(2). 293–338. DOI: 10.15398/jlm.v4i2.171.]

#refitem[Frank, Anette & Annie Zaenen. 2002. Tense in LFG: Syntax and morphology. In Hans Kamp & Uwe Reyle (eds.), How we say WHEN it happens: Contributions to the theory of temporal reference in natural language. Reprinted in Sadler & Spencer (2004: 23-66). Tübingen: Niemeyer. DOI: 10.1515/9783110923537.]

#refitem[García, Erica C. 2009. The motivated syntax of arbitrary signs: Cognitive constraints on Spanish clitic clustering. Amsterdam/Philadelphia: John Benjamins. DOI: 10.1075/sfsl.61.]

#refitem[Goddard, Cliff. 2011. Semantic analysis: A practical introduction. 2nd edn. Oxford: Oxford University Press.]

#refitem[Grano, Thomas. 2015. Control and restructuring. Oxford: Oxford University Press. DOI: 10.1093/acprof:oso/9780198703921.001.0001.]

#refitem[Hale, Ken. 1991. Misumalpan verb sequencing constructions. In Claire Lefebvre (ed.), Serial verbs: Grammatical, comparative and cognitive approaches, 1–36. Amsterdam: John Benjamins. DOI: 10.1075/ssls.8.02hal.]

#refitem[Hellan, Lars & Mila Dimitrova-Vulchanova. 1996. The sign. Preliminary text of The Sign Model Monograph. Unpublished and apparently unavailable manuscript, University of Trondheim.]

#refitem[Ishikawa, Akira. 1985. Complex predicates and lexical operations in Japanese. Stanford: Stanford University. (Doctoral dissertation).]

#refitem[Jackendoff, Ray. 1990. Semantic structures. Cambridge, MA: The MIT Press.]

#refitem[Kaplan, Ronald M. & Annie Zaenen. 2003. West-Germanic verb clusters in LFG. In Pieter A. M. Seuren & Gerard Kempen (eds.), Verb constructions in German and Dutch, 127–150. Amsterdam: John Benjamins. DOI: 10.1075/cilt.242.05kap.]

#refitem[Kayne, Richard. 1975. French syntax. Cambridge, MA: The MIT Press.]

#refitem[Koch, Harold. 1984. The category of ‘associated motion’ in Kaytej. Language in Central Australia 1. 23–34.]

#refitem[Kuno, Susumu. 1973. The structure of the Japanese language. Cambridge, MA: The MIT Press.]

#refitem[Lødrup, Helge. 2014a. How can a verb agree with a verb? Reanalysis and pseudocoordination in Norwegian. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’14 conference, 367–386. Stanford: CSLI Publications.]

#refitem[Lødrup, Helge. 2014b. Long passives in Norwegian: Evidence for complex predicates. Nordic Journal of Linguistics 37. 367–391. DOI: 10.1017/s0332586514000262.]

#refitem[Lovestrand, Joseph. 2018. Serial verb constructions in Barayin: Typology, description and Lexical Functional Grammar. Oxford: University of Oxford. (D.Phil. Thesis). https://ora.ox.ac.uk/objects/uuid:39406562-02d3-46f5-abf3-180d22225925.]

#refitem[Lovestrand, Joseph. 2020. F-structure and s-structure of Urdu complex predicates. In Miriam Butt & Ida Toivonen (eds.), Proceedings of the LFG ’20 conference, 232–249. Stanford: CSLI Publications.]

#refitem[Lowe, John J. 2016. Complex predicates: An LFG+glue analysis. Journal of Language Modelling 3. 413–462. DOI: 10.15398/jlm.v3i2.125.]

#refitem[Manning, Christopher D. 1992. Romance is so complex. Tech. rep. CSLI-92-168. Stanford: Stanford University. http://nlp.stanford.edu/~manning/papers/romance.ps.]

#refitem[Manning, Christopher D. 1994. Ergativity: Argument structure and grammatical relations. Stanford: Stanford University. (Doctoral dissertation). https://nlp.stanford.edu/~manning/dissertations/Manning-Christopher-ergativity-1994.pdf.]

#refitem[Manning, Christopher D. 1996a. Ergativity: Argument structure and grammatical relations (Dissertations in Linguistics). Stanford: CSLI Publications.]

#refitem[Manning, Christopher D. 1996b. Romance complex predicates: In defence of the right-branching structure. Presented at the Workshop on Surface-Based Syntax and Romance Languages, 1996 European Summer School on Logic, Language and Information, Prague. http://nlp.stanford.edu/~manning/papers/.]

#refitem[Matsumoto, Yo. 1996. Complex predicates in Japanese: A syntactic and semantic study of the notion ‘word’. Stanford: CSLI Publications.]

#refitem[Mohanan, Tara. 1994. Argument structure in Hindi (Dissertations in Linguistics). Stanford: CSLI Publications.]

#refitem[Mohanan, Tara. 1997. Multidimensionality of representations: NV complex predicates in Hindi. In Alex Alsina, Joan Bresnan & Peter Sells (eds.), Complex predicates, 431–472. Stanford: CSLI Publications.]

#refitem[Niño, María-Eugenia. 1997. The multiple expression of inflectional information and grammatical architecture. In Francis Corblin, Danièle Godard & Jean-Marie Marandin (eds.), Empirical issues in syntax and semantics 1, 127–147. Bern: Peter Lang.]

#refitem[Rizzi, Luigi. 1978. A restructuring rule in Italian syntax. In Samuel Jay Keyser (ed.), Recent transformational studies in European languages, 115–158. Cambridge, MA: The MIT Press. Republished as Rizzi (1982: Chapter 1).]

#refitem[Rizzi, Luigi. 1982. Issues in Italian syntax. Dordrecht: Foris Publications. DOI: 10.1515/9783110883718.]

#refitem[Sadler, Louisa & Andrew Spencer (eds.). 2004. Projecting morphology. Stanford: CSLI Publications.]

#refitem[Salamanca, Danilo. 1988. Elementos de la grammatica del Miskito. Cambridge, MA: Massachussetts Institute of Technology. (Doctoral dissertation).]

#refitem[Schultze-Berndt, Eva. 2000. Simple and complex verbs in Jaminjung: A study of event categorization in an Australian language. Nijmegen: Katholieke Universiteit Nijmegen & Max Planck Institute for Psycholinguistics. (Doctoral dissertation).]

#refitem[Sells, Peter. 2004. Syntactic information and its morphological expression. In Louisa Sadler & Andrew Spencer (eds.), Projecting morphology, 187–225. Stanford: CSLI Publications.]

#refitem[Sheehan, Michelle. 2016. Complex predicates. In Adam Ledgeway & Martin Maiden (eds.), The Oxford guide to the Romance languages, 981–993. Oxford: Oxford University Press. DOI: 10.1093/acprof:oso/9780199677108.003.0061.]

#refitem[Simpson, Jane. 1983. Aspects of Warlpiri morphology and syntax. Cambridge, MA: Massachusetts Institute of Technology. (Doctoral dissertation). https://dspace.mit.edu/handle/1721.1/15468. Published in revised form as Simpson (1991).]

#refitem[Simpson, Jane. 1991. Warlpiri morpho-syntax: A lexicalist approach. Dordrecht: Kluwer Academic Publishers.]

#refitem[Solà, Jaume. 2002. Clitic climbing and null subject languages. Catalan Journal of Linguistics 1. 225–255. DOI: 10.5565/rev/catjl.60.]

#refitem[Toivonen, Ida. 2001. The syntax of non-projecting words. Stanford: Stanford University. (Doctoral dissertation).]

#refitem[Wierzbicka, Anna. 2006. English: Meaning and culture. Oxford: Oxford University Press. DOI: 10.1093/acprof:oso/9780195174748.001.0001.]

#refitem[Wurmbrand, Susi. 2017. Verb clusters, verb raising, and restructuring. In Martin Everaert & Henk van Riemsdijk (eds.), The Wiley Blackwell companion to syntax, 2nd edn. Hoboken: John Wiley & Sons. DOI: 10.1002/9781118358733.wbsyncom103.]

#refitem[Zaenen, Annie & Ronald M. Kaplan. 1995. Formal devices for linguistic generalizations: West Germanic word order in LFG. In Jennifer S. Cole, Georgia M. Green & Jerry L. Morgan (eds.), Linguistics and computation, 3–27. Stanford: CSLI Publications. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 215–240).]
