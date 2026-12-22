#import "../template.typ": *

// 与 template.typ 中的 refitem 版式一致（兼容当前 Typst 对长度参数的要求）
#let refitem(body) = block(width: 100%, above: 0pt, below: 0.42em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.3em, justify: false, leading: 0.72em)
  #set text(size: 8.9pt)
  #body
]

#chap(1, [LFG 导论])
#byline[奥列格·别利亚耶夫（Oleg Belyaev）]
#affil[罗蒙诺索夫莫斯科国立大学；俄罗斯科学院语言学研究所；普希金国立俄语学院]

#abstract[
本章概述了 LFG 的整体架构，主要聚焦于描写两个主要的句法层级——c-结构和 f-结构——以及 LFG 中通用的一般投射架构。本章还描述了用于定义可能的 c-结构范围及其对应 f-结构的记法。结构共享和 X 阶理论等核心句法机制也作简要介绍。
]

#block(width: 100%, above: 0em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #set text(size: 8.4pt, fill: luma(85))
  Oleg Belyaev. 2023. Introduction to LFG. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 3–22. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185934.
]

#sec[引言]

在本章中，我旨在概述 LFG 的主要句法层级，即成分结构（c-结构）和功能结构（f-结构），同时对本框架的基础特征作一般性总览。第 2 节简要描述 LFG 的基本架构以及各句法层级所发挥的整体作用。第 3 节描述标准 LFG 中使用的 c-结构模型、其对成分性的理解以及 X′ 理论的作用。第 4 节引入 f-结构的概念，并介绍其记法约定以及将 c-结构映射到 f-结构的系统。第 5 节展示如何扩展 c-结构和 f-结构的基本系统，以纳入构成 LFG 架构的其他投射层级。

#sec[LFG 的基本架构]

在 Kaplan & Bresnan (1982) 最初提出的 LFG 架构中，其核心是将句法划分为两个层级：成分结构（c-结构）和功能结构（f-结构）。对应函数 #box[$phi (x)$] 将每个 c-结构节点映射到一个 f-结构。作为例子，考虑例 (1) 中句子 John has seen David 的 LFG 分析，其中映射函数由箭头表示。

#ex(1)[
  #grid(columns: (1fr, 1fr), column-gutter: 1.2em, align: horizon)[
    #ctreebox(above: 0.2em, below: 0.2em, ctree((
      [IP],
      ([NP], ([N], [John])),
      ([I′], ([I], [has]), ([VP], ([V], [seen]), ([NP], ([N], [David]))))
    )))
  ][
    #align(center)[
      #grid(columns: (auto, auto), column-gutter: 0.35em, align: horizon,
        fs(
          ("pred", "‘see〈(↑ SUBJ)(↑ OBJ)〉’"),
          ("tense", "prs"),
          ("aspect", "perf"),
          ("subj", $g #fs(("pred", "‘John’"), ("pers", "3"), ("num", "sg"))$),
          ("obj", $h #fs(("pred", "‘David’"), ("pers", "3"), ("num", "sg"))$)
        ),
        box[$f$]
      )
    ]
  ]
]

如 (1) 所见，这两个平行结构差别很大：c-结构是一棵表示语序和层级嵌入的短语结构树，而 f-结构是一种特征—值结构，表示谓词—论元关系以及句子所有主要成分的语法特征。特征作为 f-结构属性的原子值出现，而论元和附加语则作为嵌入的 f-结构出现，充当 (1) 中 subj 和 obj 等属性的值；哪些论元能够、并且确实必须出现在 f-结构中，由 pred 属性的值规定。虽然两个结构之间的映射遵循由形式元语言和理论考量共同施加的某些约束（关于这一点见 Belyaev 2023a [本卷] 和 Andrews 2023 [本卷]），但它在原则上是语言特有的：一本 LFG 语法由一组规则和词汇条目构成，它们为某一特定语言定义可能的 c-结构及其对应的 f-结构。

c-结构到 f-结构对应的这种灵活性确保每一方都对应一组特定的语法概括。总的来说，f-结构是主要的句法层级，它表示谓词、其价以及语法关系，还表示数、格、体、性等语法特征。大多数与特征指派和特征核查有关的句法现象都用 f-结构约束来描写；这些现象包括：

#glist(
  [特征支配（格指派、语气、对非限定形式使用的限制等）；],
  [一致关系；],
  [照应限制；],
  [wh-移位、话题化以及其他长距离依存。]
)

所有与论元关系和语法特征有关的概括都必须用 f-结构来陈述。例如，要求动词与 Spec,IP 一致或给 Comp,VP 指派宾格的约束，要表述起来会复杂且多少不自然（尽管并非不可能）。在 LFG 中，这类规则改为指称诸如 subj 和 obj 这样的语法功能，要简单自然得多。这意味着成分结构的作用比其他框架中更受限制；在大多数情况下，c-结构约束只捕捉与语序和各种嵌入可能性有关的概括。

对应架构不限于句法。文献中还提出了把 c-结构节点或 f-结构映射到其他结构（如信息结构、语义结构或韵律）的其他投射：详见第 5 节。

#sec[c-结构]

#subsec[c-结构的概念]

LFG 中的 c-结构（成分结构）是一棵短语结构树。可能的树由一组上下文无关的陈述（“短语结构规则”）定义，形式为 #box[$A arrow.r alpha$]，其中 #box[$A$] 是非终结符（表示某个句法范畴），而 #box[$alpha$] 是非终结符串或单个终结符。许可 (1) 中英语句子的一组简单规则见 (2)。

#ex(2)[
  #grid(columns: (1.2em, 1fr), column-gutter: 0.4em, row-gutter: 0.35em, align: (left, left),
    [a.], [#box[$"IP" arrow.r "NP" thin "I′"$]],
    [b.], [#box[$"I′" arrow.r "I" thin "VP"$]],
    [c.], [#box[$"VP" arrow.r "V" thin "NP"$]],
    [d.], [#box[$"NP" arrow.r "N"$]]
  )
]

此类规则至少自 Chomsky (1957) 以来在现代语言学中已得到充分确立，几乎无需进一步讨论。然而应当注意，在 LFG 中，这些规则不应被理解为直接（过程性）意义上的“规则”，而是一组约束母亲与女儿之间——关键地，不是更远的层级之间，如孙女等——层级关系的短语结构原则。短语结构语法是描述此类原则的一种方式，在 LFG 实践者中最受欢迎，但不是唯一方式——可能的替代方案包括 ID/LP 规则（Falk 1983）以及 Potts (2002) 所描述、建立在 Blackburn & Gardent (1995) 的规范语言之上的规范语言。

以这种方式受到约束的结构不只是字符串#box[#footnote[事实上，在 Kaplan (1989) 引入的 LFG 架构原始版本中，c-结构本身就是从字符串出发的一种投射。在近期的 LFG 工作中，这一思想通过区分 s-串（句法单位的串）和 p-串（音系单位的串）得到更细致的发展，参见 Dalrymple & Mycock (2011) 和 Bögel 2023 [本卷]。]]，而是成分结构树，其节点分别映射到 f-结构，如 (1) 所示。

LFG 中短语结构规则的句法比其他许多框架中更为丰富，因为右侧的 #box[$alpha$] 允许是正则表达式，并包含诸如可选性（在符号两边加圆括号表示）、析取（析取项放在花括号中，用竖线（｜）或逻辑析取符号（∨）分隔：例如 { NP | DP }）、Kleene 星号（零次或多次，NP#box[$∗$]）、Kleene 加号（一次或多次，NP+）以及其他一些较少使用的表达。右侧可以包含正则表达式的语法称为扩展上下文无关语法或正则右部语法，并且已知（Woods 1970）它们所描述的语言集合与标准上下文无关文法相同。

#subsec[c-结构的主要性质]

LFG 在所有框架中独树一帜之处在于其成分结构表征的简洁性。这是一个刻意的设计决策，之所以可能，是因为 LFG 的并行架构路径。自 Chomsky (1957) 以来，人们广泛接受上下文无关语法本身不足以作为描写自然语言的充分形式系统；尽管大多数句法构式确实可以用上下文无关语法描写（Pullum & Gazdar 1982），但所需的描写会笨拙、人工化，并且作为人类语言能力的模型在理论上缺乏启发性。因此，大多数使用成分结构作为主要句法表征层级的语法都会引入诸如转换之类的额外机制，以增强其表达力。但在 LFG 中不需要此类附加机制，因为所有需要更强机制的现象都在 f-结构和其他层级处理。c-结构仍然限于建模基本语序事实、层级嵌入和递归，这些现象一直是、也仍然是短语结构最为充分的形式表征。

这种简洁性的优点在于，LFG 中的成分结构有清晰的实证基础，可以基于经典测试为各别语言确定，而不受额外考量的遮蔽。例如，由于没有句法移位，LFG 中的成分按定义是连续的——表面上“不连续”的材料最终可能汇聚于一个 f-结构，但在 c-结构上仍会被切分为独立的成分。

相比之下，某些在其他框架中有效的成分性诊断在 LFG 中并不有效。例如，由于 c-统制（c-command）在主流转换语法中是一种基于短语结构的关系，主语和宾语之间约束不对称的存在意味着存在一种构型结构，其中主语 c-统制宾语或反之。因此，Speas (1990: 137) 论证说，在标准 GB 假设下，平坦结构预测存在由宾语约束的主语反身代词；由于实际上很少发现（如果有的话）这样的语言，具有 VP 且主语 c-统制直接宾语的层级结构的存在就成了普遍语法的一部分。

在 LFG 中，这样的结论是推不出来的（non sequitur），因为对照应关系以及其他相关现象的限制主要用 f-结构来表述；有时用信息结构、语义、甚至线性先后；但几乎从不用 c-结构构型来表述。原则上提及 c-统制是可能的#box[#footnote[例如在 Bresnan et al. (2016: 136) 对扩展中心词的定义中。注意这是一个用来描述 c-结构到 f-结构映射中规律性的概念，而不是对 f-结构关系本身的约束。]]，但由于 LFG 的核心假设——c-结构的跨语言变异性、f-结构层面语法功能的普遍性#box[#footnote[这里的“普遍性”指普遍可用性，如同一个语法工具箱（参见 Jackendoff 2002），而不是指所有语言甚至单一语言中把相同语义角色映射到相同语法功能。更多细节见 Belyaev 2023b [本卷]。]]以及句法—语义接口的变异——它作为有效概括的来源基本上没有用处。

因此，LFG 中的成分结构表征相当“浅”，其构成由一组有限的实证诊断决定，这些诊断大多基于语序可能性。这些事实在语言间差异很大，c-结构规则及由此产生的结构也是如此。虽然 f-结构具有一定程度的普遍性（共享单一的语法功能清单，并且类似现象如照应、并列、一致等的表征方式大体相似），c-结构则是语言特有的。

不过，即使在 c-结构中，也有某些被认为普遍适用于所有语言的基本理论约束。在主流 LFG 中，这些是向心性（endocentricity）和词汇完整性（lexical integrity）。前者通常由某种版本的 X 阶理论（X-Bar Theory）来刻画，通常与 GB 中的相同（见 Chomsky 1970, Jackendoff 1977），但限制较少：不假设普遍的小句或 NP 结构，不假设从 X′ 理论位置（标示语、补足语）到语法功能的普遍映射；允许非二叉分支；允许各种向心性的例外，最突出的是在非构型语言中使用的离心 S 节点。关于 LFG 所用 X 阶理论版本的更多信息，见 Belyaev 2023a [本卷] 和 Andrews 2023 [本卷]。

词汇完整性是 LFG 自创立以来就假设的另一条原则。其核心是，词由不同元素并按照与句法短语不同的规则构造，并且词的内部结构对句法规则不可见（Bresnan & Mchombo 1995: 181）。在形式术语中，这通常被解释为 c-结构树的叶节点必须是形态上完整的词（Bresnan et al. 2016: 92）。关于 LFG 中词汇完整性的用法、它面临的挑战以及提出的修正，详见 Belyaev 2023a [本卷]。

#sec[f-结构]

#subsec[定义等式]

如上所述，在最基本的层面上，LFG 中的 f-结构是一种属性—值结构#box[#footnote[Carpenter (1992) 是此类特征结构数学性质的标准参考。然而，Carpenter 所描述的结构是有类型的，这与 LFG 的 f-结构有至关重要的区别，后者是无类型的，并用函数记法定义。]]。然而，与大多数处理这一数据类型的其他框架不同，LFG 形式系统并不把 f-结构当作可操作、可施加各种运算的对象来指称。相反，f-结构被视为一个将属性（属性名）映射到其值的函数#box[#footnote[因此，术语 f(unctional)-结构（f-结构）可以从两方面理解：作为表示词和短语“功能”的结构（相对于表示“形式”的 c-结构），以及更形式化地，作为一个真正的函数。这种对 f-结构的集合论理解在 LFG 文献中是标准做法，但 f-结构也可以用图论建模；这种方法的一个例子见 Kuhn (2003)。]]。

从这个角度看，描写一个 f-结构就在于为该函数定义域中的每个参数 #box[$x$]（即属性名集合）定义值 #box[$y$]。在 LFG 中，属性—值对通常使用函数应用的记法来描写，这很可能受 Lisp 编程语言启发，即更传统的 #box[$f (x) = y$] 写作 #box[$(f x) = y$]。因此，对于 (1) 中的 f-结构 #box[$f$]，属性 tense 的值由等式 #box[$(f "tense") = "prs"$] 定义。作为例子，(3) 给出了描写 (1) 的 f-结构的完整（最小）等式集。

#ex(3)[
  #align(center)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.72em, spacing: 0.35em)
    $ (f "pred") &= "‘see〈(f subj) (f obj)〉’" \
      (f "tense") &= "prs" \
      (f "aspect") &= "perf" \
      (f "subj") &= g \
      (f "obj") &= h \
      (g "pred") &= "‘John’" \
      (g "pers") &= 3 \
      (g "num") &= "sg" \
      (g "pred") &= "‘David’" \
      (g "pers") &= 3 \
      (g "num") &= "sg" $
  ]
]

像 (3) 这样的等式集称为 f-描写（f-description）。一个句子的有效 f-结构是满足该句 f-描写的最小 f-结构。因此，(1) 中显示的 f-结构就是满足 (3) 的最小 f-结构；若添加属性—值对 \[mood indicative\]，(3) 仍会被满足，但该结构就不再是最小的了。

由于 f-结构函数应用产生属性值，并且如 (1) 和 (3) 所示这些值也可以是 f-结构，因此可以使用嵌套函数应用。于是，由于 #box[$(f "subj") = g$]，#box[$((f "subj") "pers")$] 等价于 #box[$(g "pers")$]，其值为 3。按照约定，函数应用是左结合的，因此括号可以省略，等式写作 #box[$(f "subj" "pers") = 3$]。LFG 早期还采用了一种函数应用的扩展，称为功能不确定性（functional uncertainty）（Kaplan & Zaenen 1989b），它允许把函数应用的右侧（属性名“路径”）替换为正则表达式；因此，#box[$(f "comp"^* "subj")$] 表示 #box[$f$] 的 subj 属性的值，或者 #box[$f$] 内任意数量的 comp 属性中嵌入的任何 f-结构的 subj 值。关于功能不确定性的形式定义和更详细的讨论，见 Belyaev 2023a [本卷]。

虽然可以用像 (3) 这样的等式集来描写单个 f-结构，但显然这样的系统无法作为任何规则的语法描写的基础，因为它缺少规定从词或短语到表示它们的 f-结构的映射的方式。在 LFG 中，这一任务通过 c-结构来中介；单个句子的 f-描写是在带标注的 c-结构规则（annotated c-structure rules）的基础上构造的，下一节将描述这些规则。

#subsec[带标注的 c-结构规则]

第 4.1 节引入的形式元语言提供了描写抽象句法表征的方式，但仅靠它本身并不能描写实际语法并对语言概念作出概括。这是因为 f-结构也应当以规则的方式映射到句子结构的构件——词和 c-结构节点。换言之，第 2 节引入的对应函数 #box[$phi$] 必须被定义。在 LFG 中，这是通过带标注的短语结构规则（annotated phrase structure rules）完成的。这些规则包含以功能描写元语言表述的附加陈述，规定从每个节点到 f-结构的映射。为了指称 f-结构投射，等式使用以下附加记法：

#ex(4)[
  #grid(columns: (auto,), row-gutter: 0.35em, align: (left,),
    [当前 c-结构节点：#h(0.6em) #box[$∗$]],
    [直接支配当前节点的 c-结构节点：#h(0.6em) #box[$hat(∗)$]]
  )
]

使用这种记法，我们可以表述如下短语结构规则：

#ex(5)[
  #grid(columns: (auto, auto, auto, auto), column-gutter: 1.4em, align: (left + horizon, center + horizon, left + horizon, left + horizon),
    [VP], [#box[$arrow.r$]],
    [V #linebreak() #box[$phi (hat(∗)) = phi (∗)$]],
    [NP #linebreak() #box[$(phi (hat(∗)) "obj") = phi (∗)$]]
  )
]

在 (5) 中，V 的标注意为“该节点（V）映射到与支配节点（VP）相同的 f-结构”，而 NP 的标注意为“该节点（NP）映射到支配节点（VP）的 f-结构的 obj 属性”。

这条规则定义的映射在 (6) 中图示。节点 VP 和 V 映射到同一个 f-结构，记为 #box[$f$]，而 NP 映射到记为 #box[$g$] 的 f-结构——小句的直接宾语。

#ex(6)[
  #grid(columns: (1fr, 1fr), column-gutter: 1.5em, align: horizon)[
    #ctreebox(above: 0.1em, below: 0.1em, ctree(([VP], [V], [NP])))
  ][
    #align(center)[
      #grid(columns: (auto, auto), column-gutter: 0.35em, align: horizon,
        fs(("obj", box[$g thin [ thin ]$])),
        box[$f$]
      )
    ]
  ]
]

为方便起见，#box[$phi (∗)$] 和 #box[$phi (hat(∗))$] 通常分别由缩写 #box[$arrow.b$]（读作“down”）和 #box[$arrow.t$]（读作“up”）替代。这些元变体被认为是在短语结构规则中指称树中向上或向下材料的唯一方式；通常不在 LFG 分析中直接指称诸如 #box[$∗$] 这样的“低层”变量。(5) 中规则的传统表示见 (7)。

#ex(7)[
  #grid(columns: (auto, auto, auto, auto), column-gutter: 1.4em, align: (left + horizon, center + horizon, left + horizon, left + horizon),
    [VP], [#box[$arrow.r$]],
    [V #linebreak() #box[$arrow.t = arrow.b$]],
    [NP #linebreak() #box[$(arrow.t "obj") = arrow.b$]]
  )
]

在 c-结构的标准模型中，词汇条目不过是定义支配终结节点的前终结节点的规则。然而，它们使用略有不同的记法，即词形后跟其范畴和标注，如 (8) 所示。

#ex(8)[
  #grid(columns: (auto, auto, auto), column-gutter: 2.2em, align: (left + horizon, left + horizon, left + horizon),
    text(style: "italic")[John],
    [N],
    grid(columns: (auto,), row-gutter: 0.3em,
      [#box[$(arrow.t "pred") = "‘John’"$]],
      [#box[$(arrow.t "pers") = 3$]],
      [#box[$(arrow.t "num") = "sg"$]]
    )
  )
]

由于树下没有更多材料，词汇条目通常只用元变体 #box[$arrow.t$] 来提供与前终结节点相关的信息。在某些情况下，也使用 #box[$arrow.b$] 来在词本身贡献的信息与前终结节点贡献的信息之间作出细微区分。例如，Zaenen & Kaplan (1995: 230) 巧妙地将动词形式映射到 pred 值，而其他语法特征则假定由 V 节点贡献。在实践中，这种可能性很少使用。

投射函数 #box[$phi$] 将 c-结构节点映射到 f-结构，但也可以定义反向对应 #box[$phi^(-1)$] 以朝相反方向进行。该函数提供映射到其参数所给 f-结构的 c-结构节点集合。注意，反向投射不是一个函数，因为 f-结构到 c-结构的关系是一对多的。反向投射用于 f-描写中，以便在 f-结构约束中使用 c-结构特征。例如，要检查主语的 f-结构是否映射到 NP，可以使用等式 #box[$"NP" in "CAT"((arrow.t "subj"))$]。这很少需要，因为按设计，大多数对 f-结构属性的约束都可以仅用 f-结构来描写。然而，有时反向投射不可或缺，例如在表述 f-先序（f-precedence）概念时（见 Kaplan & Zaenen 1989a；另见 Belyaev 2023a [本卷]），用以描写照应的线性顺序条件（Rákosi 2023 [本卷]）。

#subsec[良构条件]

任何 f-结构要被视作有效，都必须满足三个条件：唯一性（Uniqueness，也称一致性 Consistency）、完整性（Completeness）和连贯性（Coherence）。任何违反这些条件的 f-结构都不能成为任何句子的有效分析的一部分。唯一性要求每个属性恰好有一个值——这实际上源于 f-结构作为函数的概念，因为函数按定义是多对一或一对一映射。完整性要求 f-结构的 pred 值（价信息所在之处）中列出的每个论元都在该 f-结构中出现；互补地，连贯性要求不引入未在 pred 值中列出的额外论元。关于这些条件实际如何运作的更多细节，见 Belyaev 2023a [本卷]。

#subsec[结构共享与“移位”]

与基于转换的语法方法不同，LFG 没有诸如移位或内部合并（Internal Merge）之类的特殊形式机制来处理不同结构位置之间的依存关系。与这种机制最接近的对应物是结构共享（structure sharing），即一个 f-结构成为两个或更多不同属性的值。结构共享的可能性源于形式系统的一般构成：如果 f-结构是函数而特征是它们的参数，那么可以预期这些结构是可重入的（reentrant）：一个函数可以对不同参数返回相同的值。由于重入对于最简单的如重入原子值的情况显然是必需的，结构共享只是这一性质的自然结果。

使用结构共享描写类移位过程的经典例子是 LFG 对提升（raising）的分析。像英语 seem 这样的提升动词被分析为具有一个非题元主语，该主语与补足语小句的主语共享：

#ex(9)[
  #grid(columns: (1.08fr, 1fr), column-gutter: 0.4em, align: horizon)[
    #ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 0.95, (
      [IP],
      ([NP #linebreak() #text(size: 7.6pt)[#box[$(arrow.t "subj") = arrow.b$]]], [John]),
      ([I′ #linebreak() #text(size: 7.6pt)[#box[$arrow.t = arrow.b$]]],
        ([VP #linebreak() #text(size: 7.6pt)[#box[$arrow.t = arrow.b$]]],
          ([V′ #linebreak() #text(size: 7.6pt)[#box[$arrow.t = arrow.b$]]],
            ([V #linebreak() #text(size: 7.6pt)[#box[$arrow.t = arrow.b$]]],
              [seemed #linebreak() #text(size: 7.0pt)[#box[$(arrow.t "pred") = "‘seem〈xcomp〉subj’"$]] #linebreak() #text(size: 7.0pt)[#box[$(arrow.t "subj") = (arrow.t "xcomp subj")$]]]),
            ([VP #linebreak() #text(size: 7.6pt)[#box[$(arrow.t "xcomp") = arrow.b$]]], [to agree])
          )
        )
      )
    )))
  ][
    #align(center)[
      #fs(
        ("pred", "‘seem〈xcomp〉subj’"),
        ("subj", fs(("pred", "‘John’"), ("pers", "3"), ("num", "sg"))),
        ("xcomp", fs(("pred", "‘agree〈subj〉’"), ("subj", "与主句 subj 共享")))
      )
    ]
  ]
]

这正确预测了被提升的主语作为主句的论元出现，同时在补足语小句中受到次范畴化并被指派语义角色。关于控制与提升的更多细节，见 Vincent 2023 [本卷]。

需要注意的是，虽然在形式术语上结构共享是 LFG 中最接近移位的对应物，但这并不意味着在转换框架中通过移位处理的所有现象在 LFG 中都应涉及结构共享。这是因为移位在转换框架中通常是材料“非规范”或“移位”定位的唯一机制，而 LFG 在 c-结构和 f-结构之间作出了关键区分。两个句子可以在 c-结构上不同而具有相同的 f-结构——这称为乱序（scrambling），这是非构型语言或允许映射到不同位置的同一语法功能的语言中最广泛的句法“移位”机制。例如，Arka (2003) 为巴厘语提出了如下 S 规则：

#ex(10)[
  #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.7em, align: horizon,
    [S], [#box[$arrow.r$]], [#box[$\{$]],
    grid(columns: (auto, auto), column-gutter: 1.4em, row-gutter: 0.35em, align: center,
      [VP], [NP],
      [#box[$arrow.t = arrow.b$]], [#box[$(arrow.t "gf") = arrow.b$]]
    ),
    [#box[$\}^*$]]
  )
]

这允许任意数量的 NP 与任意数量的 VP 以任意顺序交替；每个 NP 可以自由地指派给任意语法功能。因此，具有相同谓词和相同 NP 论元集合的句子将具有相同的 f-结构，唯一差别在 c-结构层面。但在任何形式意义上，都不会把某种 c-结构构型视为“基本”的。#box[#footnote[当然，即使在非构型语言中，某些语序通常也被视为比其他语序标记性更低。这可能是由于信息结构的差异；在现代 LFG 文献中，信息结构通常被当作一个独立层级，可能与 c-结构、f-结构和韵律等其他层级互动（Zaenen 2023 [本卷]；另见 Dalrymple & Nikolaeva 2011）。关键的是，句子之间的信息结构差异并不会自动导致 c-结构或 f-结构上的任何差异。]]

#sec[附加的投射层级]

c-结构和 f-结构最初被认为是 LFG 中仅有的语法层级：c-结构是一种“形式”表征，f-结构是一种“功能”表征，在某种意义上反映语义，并相对于 c-结构具有一定程度的普遍性。然而很快清楚的是，这两个层级不足以表示语法现象的全部复杂性。首先，语义应当与 f-结构分离，以处理未在句法中表示的现象，如量词辖域。其次，标准形式的 f-结构是不同类型信息的集合：纯形态和形态句法的原子特征；语法功能；价信息（pred 特征）；以及语义信息（如果诸如 anim 这样的特征被用来描写生命度对语法标记的影响）。第三，f-结构根本无法处理某些现象，如韵律，它们需要一种不同种类的结构，其成分既不等同于 c-结构成分，也不等同于 f-结构。

克服这些困难的一种可能方式是扩展现有 c-结构和 f-结构的作用，这将反映转换语法中的类似发展，即成分结构的中心角色以及功能投射的激增（见 Sells 2023 [本卷]）。然而，LFG 的架构允许一种更优雅的解决方案。虽然原始系统只包含 c-结构和 f-结构，但这种二分性并无内在必然：二者由将节点映射到 f-结构的投射函数 #box[$phi$] 连接。可以定义其他函数，把 c-结构或 f-结构连接到各种其他结构；因此，若 #box[$phi (∗)$]（缩写为 #box[$arrow.b$]）表示带标注节点的 f-结构，那么 #box[$mu (∗)$] 将是该 c-结构节点的形态句法结构（m-结构），而 #box[$sigma (phi (∗))$]（缩写为 #box[$arrow.t sigma$]）将是对应于此节点的 f-结构所映射到的语义结构（s-结构）（如果 s-结构被视为由 f-结构投射）。由同一条规则或词汇条目同时描写两个或更多语法结构称为共描写（codescription），这是主导 LFG 中层级互动的主要原则。

这种模块化已成功用于建模若干语法层级，以至于当前实践中的 LFG 不再以 c-结构和 f-结构之间的互动为中心，尽管它们作为主要句法表征仍发挥主要作用。同样关键的是，LFG 按设计仍保留一定程度的“句法中心性”（syntactocentricity），即所有附加投射都是参照 c-结构节点定义的。这与例如 Culicover & Jackendoff (2005) 所倡导的真正并行架构概念不同，在那里每个表征层级（在他们的模型中具体是句法与语义）被设想为一个独立的“组合自主”（combinatorially autonomous）系统，通过对应约束系统与其他层级相连。在 LFG 中，只有 c-结构在这种意义上是组合性的#box[#footnote[在 Halvorsen (1983) 和 Andrews (2008) 等路径中，c-结构规则的地位稍弱，这些路径使用“通过分析来描写”（description by analysis）而非标准共描写路径来描写句法—语义接口：在这些路径中，意义是在 f-结构的基础上构造的，而不直接参照 c-结构。然而即便在这里，语义也不是一个独立的组合系统，而是基于另一个本身由 c-结构投射而来的结构构造的；这似乎仍与 Culicover 和 Jackendoff 的并行架构设想相当不同。]]，可能的树直接通过短语结构规则定义；其他投射的内容不是自主生成的，而是通过短语结构标注定义的，这些标注把这些投射的元素连接到 c-结构节点。因此，虽然 c-结构不像其他框架中的成分结构那样居于中心，它充当连接句子结构所有不同层级的“枢纽”。#box[#footnote[这种句法中心性色彩远不如主流生成语法那样激进，而且在（广义）词汇主义框架中也许是不可避免的，因为词被视为句子的“构件”。事实上，我不知道有任何真正并行架构的完全成熟且形式化的实现。无法回避的事实是，语音形式是语言中唯一可直接用于感知的部分；因此，负责把此类“表层”元素组合成完整话语的那部分语法——即狭义句法——将始终具有特殊角色。]]

目前尚无一致公认的表征层级集合。有些，如 s-结构或韵律结构，几乎被普遍采用，并一致地以投射方式解释。其他，如信息结构（i-结构），为大多数作者所假设，但具体解释各异：例如，在 King (1997)、Butt & King (1997) 中，i-结构由 c-结构投射，而在更近的 Dalrymple & Nikolaeva (2011) 提议中则由 s-结构投射。最后，有些层级是特定路径特有的，并未被普遍采用，例如形态句法结构（m-结构），被视为由 c-结构投射（Butt et al. 2004, Butt, Fortmann, et al. 1996）或由 f-结构投射（Sadler & Nordlinger 2004）；或者论元结构（a-结构），它用于某些论元映射路径（Butt et al. 1997），但在一些更近的提议中如（Asudeh & Giorgolo 2012, Asudeh et al. 2014, Findlay 2016）被视为冗余。对应架构可能的样子的一种版本见 (11)。#box[#footnote[论元结构投射函数 #box[$alpha$] 和 #box[$lambda′$] 来自 Butt et al. (1997) 的提议。在这种文献中并未被普遍接受的路径中，投射函数 #box[$phi$] 是复合 #box[$alpha compose lambda′$]。我使用标签 #box[$lambda′$] 以区别于把 c-结构映射到 l-结构、规定范畴标签的投射函数 #box[$lambda$]（Lowe & Lovestrand 2020）。]]

#ex(11)[
  #align(center)[
    #canvas(length: 1cm, {
      let lbl(x, y, body, size: 7.8pt) = draw.content((x, y), text(size: size, body))
      let ar(x1, y1, x2, y2, name, name-x, name-y) = {
        draw.line((x1, y1), (x2, y2), mark: (end: ">", fill: luma(20), scale: 0.55), stroke: 0.55pt + luma(30))
        draw.content((name-x, name-y), text(size: 7.4pt, name))
      }
      lbl(0.0, 0.8, [形式], size: 8.2pt)
      lbl(2.9, 2.05, [p-结构])
      lbl(3.7, 0.8, [c-结构])
      lbl(6.1, 2.05, [l-结构])
      lbl(7.0, 0.8, [f-结构])
      lbl(5.4, -0.35, [a-结构])
      lbl(9.6, 2.05, [m-结构])
      lbl(10.5, 0.8, [s-结构])
      lbl(12.6, 2.05, [i-结构])
      lbl(13.65, 0.8, [模型], size: 8.2pt)
      // 形式 -> p-结构（β）、形式 -> c-结构（π）
      ar(0.75, 1.05, 2.55, 1.9, [#box[$beta$]], 1.15, 1.55)
      ar(1.1, 0.8, 3.35, 0.8, [#box[$pi$]], 2.3, 1.02)
      // c-结构 -> l-结构（λ）、f-结构（φ）、a-结构（α）
      ar(4.25, 1.05, 5.75, 1.9, [#box[$lambda$]], 4.35, 1.55)
      ar(4.85, 0.8, 6.65, 0.8, [#box[$phi$]], 5.85, 1.02)
      ar(4.25, 0.55, 5.05, -0.15, [#box[$alpha$]], 4.15, 0.1)
      // f-结构 -> m-结构（μ）、s-结构（σ）
      ar(7.55, 1.05, 9.15, 1.9, [#box[$mu$]], 7.7, 1.55)
      ar(8.15, 0.8, 10.05, 0.8, [#box[$sigma$]], 9.2, 1.02)
      // a-结构 -> f-结构（λ′）
      ar(6.3, -0.15, 7.25, 0.55, [#box[$lambda′$]], 6.45, 0.05)
      // s-结构 -> i-结构（ι）、模型（ψ）
      ar(11.05, 1.05, 12.2, 1.9, [#box[$iota$]], 11.15, 1.55)
      ar(11.75, 0.8, 13.1, 0.8, [#box[$psi$]], 12.5, 1.02)
    })
  ]
]

迄今为止，LFG 文献中讨论和描述过的附加层级与投射包括以下各项（部分提议的参考文献在括号中给出；大多数在手册中有独立章节，详细描述所提议的表征）：

#glist(
  [论元结构（a-结构）（Butt et al. 1997），见 Findlay et al. 2023 [本卷]；],
  [语义结构（s-结构）（Dalrymple 1999），见 Asudeh 2023 [本卷]；],
  [信息结构（i-结构）（King 1997, Butt & King 1997, Dalrymple & Nikolaeva 2011），见 Zaenen 2023 [本卷]；],
  [韵律结构（p-结构）（Dalrymple & Mycock 2011, Bögel 2012），见 Bögel 2023 [本卷]；],
  [形态/形态句法结构（m-结构），见（Butt et al. 2004, Sadler & Nordlinger 2004），Asudeh & Siddiqi 2023 [本卷]；],
  [语法标记结构（g-结构）（Falk 2006）；],
  [l-结构，Lowe & Lovestrand (2020) 路径中表示 c-结构节点复杂范畴的层级：见 Belyaev 2023a [本卷]。]
)

#sec[结语]

在本章中，我描述了 LFG 的主要架构概念——c-结构和 f-结构。LFG 可以被视为融合了基于成分结构（在 c-结构上）的框架和基于依存（在 f-结构上）的框架的最佳特征，同时避免了它们的主要缺点。仅使用短语结构作为句法表征的框架需要诸如转换、多重支配或独立线性化等额外机制，才能恰当捕捉语序变异和特征约束；LFG 能够保持 c-结构相对简单，因为所有特征互动都在 f-结构捕捉，而不指称成分结构位置。同时，f-结构不直接指称单个词或短语结构节点这一事实，使得能够恰当捕捉语序变异，同时在语言间保持谓词—论元表征相当统一。我还描述了核心架构如何扩展到 f-结构之外的其他投射。这些模块各捕捉语法的一个独立部分（韵律、语义结构、信息结构等），并各有其内部构成。各模块通过 c-结构规则的标注连接在一起，其方式与 f-结构由 c-结构投射相同。因此，LFG 中的语法被分解为若干不同组件，每个组件负责其自身范围的现象并大体按照自身原则运作，而 c-结构充当把所有组件系在一起的“枢纽”。

#sec[致谢]

我感谢 Mary Dalrymple 对本章提出的富有洞见的意见和细致的编辑工作。我还要感谢 Tina Bögel 对本章早期草稿的一些意见。最后，我感谢两位匿名审稿人仔细阅读本章并提出有用的意见。本研究得到莫斯科大学“世界文化与历史遗产保护”跨学科科学与教育学校的支持。

#refhead()

#refitem[Andrews, Avery D. 2008. The role of pred in LFG+Glue. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’08 conference, 46–67. Stanford: CSLI Publications.]

#refitem[Andrews, Avery D. 2023. Clause structure and configurationality. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 375–424. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185952.]

#refitem[Arka, I Wayan. 2003. Balinese morphosyntax: A lexical-functional approach. Canberra: Pacific Linguistics. DOI: 10.15144/PL-547.]

#refitem[Asudeh, Ash. 2023. Glue semantics. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 651–697. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185964.]

#refitem[Asudeh, Ash & Gianluca Giorgolo. 2012. Flexible composition for optional and derived arguments. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’12 conference, 64–84. Stanford: CSLI Publications.]

#refitem[Asudeh, Ash, Gianluca Giorgolo & Ida Toivonen. 2014. Meaning and valency. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’14 conference, 68–88. Stanford: CSLI Publications.]

#refitem[Asudeh, Ash & Daniel Siddiqi. 2023. Morphology in LFG. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 855–901. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185976.]

#refitem[Belyaev, Oleg. 2023a. Core concepts of LFG. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 23–96. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185936.]

#refitem[Belyaev, Oleg. 2023b. Grammatical functions in LFG. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 97–161. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185938.]

#refitem[Blackburn, Patrick & Claire Gardent. 1995. A specification language for Lexical-Functional Grammars. In Proceedings of the 7th conference of the European chapter of the ACL (EACL 1995), 39–44. Association for Computational Linguistics. DOI: 10.3115/976973.976980.]

#refitem[Bögel, Tina. 2012. The p-diagram — a syllable-based approach to p-structure. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’12 conference, 99–117. Stanford: CSLI Publications.]

#refitem[Bögel, Tina. 2023. Prosody and its interfaces. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 779–821. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185970.]

#refitem[Bresnan, Joan, Ash Asudeh, Ida Toivonen & Stephen Wechsler. 2016. Lexical-Functional Syntax. 2nd edn. (Blackwell Textbooks in Linguistics 16). Malden, MA: Wiley-Blackwell.]

#refitem[Bresnan, Joan & Sam A. Mchombo. 1995. The lexical integrity principle: Evidence from Bantu. Natural Language & Linguistic Theory 13(2). 181–254. DOI: 10.1007/bf00992782.]

#refitem[Butt, Miriam, Mary Dalrymple & Anette Frank. 1997. An architecture for linking theory in LFG. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’97 conference, 1–16. Stanford: CSLI Publications.]

#refitem[Butt, Miriam, Christian Fortmann & Christian Rohrer. 1996. Syntactic analyses for parallel grammars: Auxiliaries and genitive NPs. In COLING ’96: Proceedings of the 16th Conference on Computational Linguistics, 182–187. Copenhagen: International Committee on Computational Linguistics. DOI: 10.3115/992628.992662.]

#refitem[Butt, Miriam & Tracy Holloway King. 1997. Null elements in discourse structure. Unpublished manuscript intended for publication in the Proceedings of the NULLS Seminar. http://ling.uni-konstanz.de/pages/home/butt/main/papers/nulls97.pdf.]

#refitem[Butt, Miriam, María-Eugenia Niño & Frédérique Segond. 2004. Multilingual processing of auxiliaries within LFG. In Louisa Sadler & Andrew Spencer (eds.), Projecting morphology. Stanford: CSLI Publications. Previously published as Butt, Niño & Segond (1996).]

#refitem[Butt, Miriam, María-Eugenia Niño & Frederique Segond. 1996. Multilingual processing of auxiliaries in LFG. In D. Gibbon (ed.), Natural language processing and speech technology: Results of the 3rd KONVENS conference, 111–122. Berlin: Mouton de Gruyter.]

#refitem[Carpenter, Robert L. 1992. The logic of typed feature structures. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511530098.]

#refitem[Chomsky, Noam. 1957. Syntactic structures. The Hague: Mouton. DOI: 10.1515/9783110218329.]

#refitem[Chomsky, Noam. 1970. Remarks on nominalization. In Roderick A. Jacobs & Peter S. Rosenbaum (eds.), Readings in English transformational grammar, 184–221. Waltham, MA: Ginn.]

#refitem[Culicover, Peter W. & Ray Jackendoff. 2005. Simpler Syntax. Oxford: Oxford University Press. DOI: 10.1093/acprof:oso/9780199271092.001.0001.]

#refitem[Dalrymple, Mary (ed.). 1999. Semantics and syntax in Lexical Functional Grammar: The resource logic approach (Language, Speech, and Communication). Cambridge, MA: The MIT Press. DOI: 10.7551/mitpress/6169.001.0001.]

#refitem[Dalrymple, Mary, Ronald M. Kaplan, John T. III Maxwell & Annie Zaenen (eds.). 1995. Formal issues in Lexical-Functional Grammar. Stanford: CSLI Publications.]

#refitem[Dalrymple, Mary & Louise Mycock. 2011. The prosody-semantics interface. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’11 conference, 173–193. Stanford: CSLI Publications.]

#refitem[Dalrymple, Mary & Irina Nikolaeva. 2011. Objects and information structure (Cambridge Studies in Linguistics). Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511993473.]

#refitem[Falk, Yehuda N. 1983. Constituency, word order, and phrase structure rules. Linguistic Analysis 11. 331–360.]

#refitem[Falk, Yehuda N. 2006. Subjects and universal grammar: An explanatory theory. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511486265.]

#refitem[Findlay, Jamie Y. 2016. Mapping theory without argument structure. Journal of Language Modelling 4(2). 293–338. DOI: 10.15398/jlm.v4i2.171.]

#refitem[Findlay, Jamie Y., Roxanne Taylor & Anna Kibort. 2023. Argument structure and mapping theory. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 699–778. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185966.]

#refitem[Halvorsen, Per-Kristian. 1983. Semantics for Lexical-Functional Grammar. Linguistic Inquiry 14. 567–615.]

#refitem[Jackendoff, Ray. 1977. X̄ syntax: A study of phrase structure (Linguistic Inquiry Monographs 2). Cambridge, MA: The MIT Press.]

#refitem[Jackendoff, Ray. 2002. Foundations of language: Brain, meaning, grammar, evolution. Oxford: Oxford University Press. DOI: 10.1093/acprof:oso/9780198270126.001.0001.]

#refitem[Kaplan, Ronald M. 1989. The formal architecture of Lexical-Functional Grammar. Journal of Information Science and Engineering 5. 305–322. Revised version published as Kaplan (1995).]

#refitem[Kaplan, Ronald M. 1995. The formal architecture of Lexical-Functional Grammar. In Mary Dalrymple, Ronald M. Kaplan, John T. III Maxwell & Annie Zaenen (eds.), Formal issues in Lexical-Functional Grammar, 7–27. Stanford: CSLI Publications. Earlier version published as Kaplan (1989).]

#refitem[Kaplan, Ronald M. & Joan Bresnan. 1982. Lexical-Functional Grammar: A formal system for grammatical representation. In Joan Bresnan (ed.), The mental representation of grammatical relations, 173–281. Cambridge, MA: The MIT Press. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 29–130).]

#refitem[Kaplan, Ronald M. & Annie Zaenen. 1989a. Functional precedence and constituent structure. In Chu-Ren Huang & Keh-Jiann Chen (eds.), Proceedings of ROCLING II, 19–40. Taipei.]

#refitem[Kaplan, Ronald M. & Annie Zaenen. 1989b. Long-distance dependencies, constituent structure, and functional uncertainty. In Mark Baltin & Anthony Kroch (eds.), Alternative conceptions of phrase structure, 17–42. Chicago: University of Chicago Press. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 137–165).]

#refitem[King, Tracy Holloway. 1997. Focus domains and information structure. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’97 conference, 2–13. Stanford: CSLI Publications. http://csli-publications.stanford.edu/LFG/LFG2-1997/lfg97king.pdf.]

#refitem[Kuhn, Jonas. 2003. Optimality-Theoretic Syntax – A declarative approach. Stanford: CSLI Publications.]

#refitem[Lowe, John J. & Joseph Lovestrand. 2020. Minimal phrase structure: A new formalized theory of phrase structure. Journal of Language Modelling 8(1). 1–51. DOI: 10.15398/jlm.v8i1.247.]

#refitem[Potts, Christopher. 2002. Comparative economy conditions in natural language syntax. North American Summer School in Logic, Language, and Information 1, workshop on model-theoretic syntax, Stanford University.]

#refitem[Pullum, Geoffrey K. & Gerald Gazdar. 1982. Natural languages and context-free languages. Linguistics and Philosophy 4. 471–504. DOI: 10.1007/bf00360802.]

#refitem[Rákosi, György. 2023. Anaphora. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 165–192. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185940.]

#refitem[Sadler, Louisa & Rachel Nordlinger. 2004. Relating morphology to syntax. In Louisa Sadler & Andrew Spencer (eds.), Projecting morphology, 159–186. Stanford: CSLI Publications.]

#refitem[Sells, Peter. 2023. LFG and Minimalism. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 1919–1965. Berlin: Language Science Press. DOI: 10.5281/zenodo.10186044.]

#refitem[Speas, Margaret. 1990. Phrase structure in natural language. Dordrecht: Kluwer Academic Publishers. DOI: 10.1007/978-94-009-2045-3.]

#refitem[Vincent, Nigel. 2023. Raising and control. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 603–647. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185962.]

#refitem[Woods, William A. 1970. Transition network grammars for natural language analysis. Communications of the ACM 13(10). 591–606. DOI: 10.1145/355598.362773.]

#refitem[Zaenen, Annie. 2023. Information structure. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 823–853. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185972.]

#refitem[Zaenen, Annie & Ronald M. Kaplan. 1995. Formal devices for linguistic generalizations: West Germanic word order in LFG. In Jennifer S. Cole, Georgia M. Green & Jerry L. Morgan (eds.), Linguistics and computation, 3–27. Stanford: CSLI Publications. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 215–240).]
