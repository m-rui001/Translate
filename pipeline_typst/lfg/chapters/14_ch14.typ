#import "../template.typ": *

// 与 template.typ 中的 refitem 版式一致（兼容当前 Typst 对长度参数的要求）
#let refitem(body) = block(width: 100%, above: 0pt, below: 0.42em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.3em, justify: false, leading: 0.72em)
  #set text(size: 8.9pt)
  #body
]

// 逐词对照（左对齐两行）；参数写法："原文 => 释义"
#let ig(..items) = {
  let pairs = items.pos().map(s => s.split("=>"))
  grid(
    columns: (auto,) * pairs.len(),
    column-gutter: 0.42em,
    row-gutter: 0.14em,
    align: (left + bottom, left + top),
    ..pairs.map(p => text(size: 9.2pt, p.at(0))),
    ..pairs.map(p => text(size: 8.1pt, fill: luma(72), p.at(1))),
  )
}

// 例句中的子项（a. b. c. ...）
#let subex(..items) = {
  let arr = items.pos()
  grid(
    columns: (1.45em, 1fr),
    column-gutter: 0.35em,
    row-gutter: 0.24em,
    align: (left + top, left + top),
    ..arr.enumerate().map(((i, it)) => (
      text(fill: c-main-d)[#(("a".to-unicode())[0])],
      it,
    )).flatten()
  )
}
#let exsub(labels, bodies) = grid(
  columns: (1.45em, 1fr),
  column-gutter: 0.35em,
  row-gutter: 0.24em,
  align: (left + top, left + top),
  ..labels.zip(bodies).map(((l, b)) => (text(fill: c-main-d)[#l], b)).flatten()
)

// 词条（动词/名词 + 词类 + f-结构方程）
#let lexentry(head, cat, ..eqs) = grid(
  columns: (auto, 1fr),
  column-gutter: 0.75em,
  align: (left + top, left + top),
  grid(columns: (auto,), row-gutter: 0.12em, align: left,
    text(weight: "bold", head), text(size: 8.8pt, cat)),
  grid(columns: (auto,), row-gutter: 0.12em, align: left,
    ..eqs.pos().map(e => text(size: 9.2pt, e))),
)

#chap(14, [提升与控制])
#byline[奈杰尔·文森特（Nigel Vincent）]
#affil[曼彻斯特大学（The University of Manchester）]

#block(width: 100%, above: 0em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #set text(size: 8.4pt, fill: luma(85))
  Nigel Vincent. 2023. Raising and control. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 603–647. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185962.
]

#sec[现象：提升、控制与补足]

“提升”（raising）一词指例 (1) 中的现象，“控制”（control）一词指例 (2) 中的现象，二者标示的是支配动词与其补足语之间可能持有的不同类型的关系。

#ex(1)[
  #grid(columns: (1.45em, 1fr), column-gutter: 0.35em, row-gutter: 0.24em, align: (left + top, left + top),
    [a.], [The teacher seemed to like the students. \ （老师似乎喜欢这些学生。）],
    [b.], [The students believed the teacher to like them. \ （学生们相信老师喜欢他们。）],
  )
]

#ex(2)[
  #grid(columns: (1.45em, 1fr), column-gutter: 0.35em, row-gutter: 0.24em, align: (left + top, left + top),
    [a.], [The teacher tried to help the students. \ （老师试图帮助这些学生。）],
    [b.], [The students persuaded the teacher to help them. \ （学生们说服老师帮助他们。）],
  )
]

从表面上看，这些句子非常相似：(1a) 和 (2a) 中，动词后面紧跟着一个不定式补足语；(1b) 和 (2b) 中，动词后面跟着一个 NP，然后是一个不定式。然而，稍加审视便足以揭示根本差异。虽然 (2b) 确实意味着学生们说服了老师，但 (1b) 对于学生们是否相信老师却什么都没说。与此同时，在 (1b) 和 (2b) 中，NP the teacher 都符合宾语性的标准诊断，例如可以用代词 her/him 替换，以及在被动化时转为主语：The teacher was believed to like the students 和 The teacher was persuaded to help the students。

从语义角度看，这里的本质差异在于：像 seem 这样的提升动词并不给其外部论元指派题元角色；相反，含 seem 的句子是否可接受，取决于其外部论元与后续不定式所表达的谓词在语义上的相容性。因此，(1a) 合格，是因为 like 需要一个有生命、有感知能力的主体作主语，而 teacher 正符合这一要求；相比之下，?The blackboard seemed to like the students 则不可接受或带有语用上的怪异。就此而言，seem 这类词与 be 或 become 这样的助动词或系词有相似之处，事实上它们有时被称为“半助动词”或“半系词”（Pustet 2003: 5–6）。这种介于语法词与词汇词之间的中间地位往往是历史变化的产物，我们将在下文第 13 节回到这一话题。相比之下，像 persuade 或 try 这样的控制（又称 equi）动词，其外部论元确实指明了说服或努力的来源。

尽管与许多文献一样，我们上文把 seem 称为提升动词，但更准确的说法是提升谓词，因为正如人们经常观察到的，同一个词汇项可能表达不止一个谓词，而并非所有谓词都表现出相同的控制/提升地位。例如，appear 有时与 seem 同义，如 (3a) 之于 (1a)；但它也可以出现在 seem 不适用的其他语境中，因此 (3b) 与 (3c) 在合法性上形成对比，而 (3d) 完全可接受，(3e) 则至多是同义反复：

#ex(3)[
  #grid(columns: (1.45em, 1fr), column-gutter: 0.35em, row-gutter: 0.24em, align: (left + top, left + top),
    [a.], [The teacher appeared to like the students.],
    [b.], [The teacher appeared as if from nowhere.],
    [c.], [\* The teacher seemed as if from nowhere.],
    [d.], [The teacher seemed to appear from nowhere.],
    [e.], [? The teacher appeared to seem to like the students.],
  )
]

类似地，(4a) 中的 wants 有两种读法：一种读法是 Sally 希望自己更加勤奋；另一种读法表达的是她老师的看法，即使 Sally 本人并没有这种愿望！前者是控制读法，后者是提升读法。当补足语为动名词时，如 (4b)，只有提升选项可用；苏格兰英语及其他一些英语变体中所见的 (4c) 这一替代表达也是如此：

#ex(4)[
  #grid(columns: (1.45em, 1fr), column-gutter: 0.35em, row-gutter: 0.24em, align: (left + top, left + top),
    [a.], [Sally wants to work harder.],
    [b.], [This shirt wants washing.],
    [c.], [This shirt wants washed.],
  )
]

更一般地说，与其把动词截然二分为提升动词和控制动词，不如说存在一个从提升到控制的连续统，不同语言中的不同动词分布在其间（Barron 2001: 75–79，她引用了 Huddleston 1976 较早的讨论）。这类证据反过来表明，既需要考察这些构式的句法基础，也需要考察其语义基础，还要考虑个别语言特有的词汇癖性。正如我们将看到的，后者同样支持采取历时与共时并重的视角。

“提升”和“控制”这两个术语都可以追溯到生成语法的早期，并以一种有趣的互补方式暗示了学者们在分析 (1)、(2) 这类例子时所采取的不同视角。提升意味着在句法表征内部从较低位置向较高位置移动，因而唤起的是 LFG 已经摒弃的派生式分析。控制则指支配成分与非限定语境（事实上，正如我们将看到的，也包括一些限定语境）中的从属成分或位置之间的关系，但并未进一步暗示这种关系应如何建模。换言之，它属于更广泛的同指现象的一部分，标示的是一种既可以在上述补足结构中成立、也可以在 (5) 这类更宽广的句法语境中成立的关系：

#ex(5)[
  #grid(columns: (1.45em, 1fr), column-gutter: 0.35em, row-gutter: 0.24em, align: (left + top, left + top),
    [a.], [Glad to be home again, Sally waved to her neighbours in the garden.],
    [b.], [Bill called a plumber to fix the drain.],
    [c.], [Sally came across Bill in the garden crying his eyes out.],
  )
]

在 (5a) 中，glad 所谓述的论元只能是 Sally，而不可能是她的邻居，但这一关系由小句结构决定，而不是由某个特定词汇项决定；在 (5b) 中，主句 Bill called a plumber 之上附加了一个可选的目的从句；在 (5b) 和 (5c) 中，修饰性从句 to fix the drain 和 crying his eyes out 都由主句的宾语控制。这类情形归入附加语控制（adjunct control）的标题之下，我们将在下文第 12 节更详细地讨论。

关于这些构式及其可能分析的文献汗牛充栋（专著篇幅的处理见 Davies & Dubinsky 2004 和 Landau 2013，更简短但同样有价值的综述见 Polinsky 2013），而 Dalrymple et al. (2019: 第 15 章) 现在也提供了基于 LFG 的非常详尽且最新的论述。因此，自然会问：像本章这样的章节还能带来什么新东西？本章不再只是再提供一份综述，而是集中讨论三个主题，并在每一主题中力求展示采取 LFG 视角所固有的优势——以及在某些情况下——问题：

#glist-enum(
  [控制/提升结构的跨语言变异与历时变异；],
  [晚于上述综述提出的各种方案，特别是 Landau (2015) 提出的“两层”模型、对所谓重组动词的分析（Grano 2015）、对部分控制的处理（Pearson 2016、Sheehan 2018a,b、Sevdali & Sheehan 2021），以及对附加语控制的处理（Donaldson 2021a,b、Landau 2021）；],
  [LFG 与其他理论路径的跨理论比较，尤其是一方面与最简方案各版本中的派生式分析相比较，另一方面与 Jackendoff & Culicover (2003)、Culicover & Jackendoff (2006) 的词汇语义路径相比较。]
)

话虽如此，我们仍需先奠定一些基础。因此，我们先回顾迄今构成大部分文献框架的一系列二分法及次类型（第 2 节至第 5 节），然后再转向所选定的主题及其理论意涵。

#sec[功能控制与照应控制]

除了细节和阐释上的差异，LFG 对这些词项和构式的分析都建立在 Bresnan (1982a) 及早期 LFG 相关研究（如 Mohanan 1983）提出的功能控制与照应控制这一经典区分之上。功能控制涉及控制性语法关系与一个开放功能（由词汇项引发的控制为 xcomp，附加语控制为 xadj）之间的同一关系。关键在于，按照 Bresnan 的论述，功能控制提供了一种既能模拟传统上称为提升的动词、又能模拟传统上称为 equi 的动词的手段，这从 (6) 中 seem 和 try 的 f-结构可以看出：

#ex(6)[
  #grid(columns: (1fr, 1fr), column-gutter: 1.6em, align: (left + top, left + top),
    lexentry([a.　seem], [V], [(↑ PRED) = ‘seem〈XCOMP〉SUBJ’], [(↑ SUBJ) = (↑ XCOMP SUBJ)]),
    lexentry([b.　try], [V], [(↑ PRED) = ‘try〈SUBJ,XCOMP〉’], [(↑ SUBJ) = (↑ XCOMP SUBJ)]),
  )
]

这些表征区分了提升动词 seem 与 equi 动词 try：在 seem 中，SUBJ 位于括住语义相关论元的尖括号之外；而在 try 中，所有论元都位于括号之内。换言之，try 给其主语指派题元角色，而 seem 不指派。

开放功能 xcomp 也被用来模拟某些系词构式和助动词构式（Falk 1984）。例如，在马耳他语中，现在时的系词可以缺省，如 (7a) 与过去时 (7b) 形成对比；一种解决方案是允许将 PRED 值 ‘be〈XCOMP〉SUBJ’ 赋予系词，或在系词缺省时赋予谓语名词。这实际上把这些构式当作一种提升来处理。

#ex(7)[
  \_马耳他语\_
  #v(0.15em)
  #grid(columns: (1.3em, 1fr), column-gutter: 0.4em, row-gutter: 0.34em, align: (left + top, left + top),
    [a.], [#ig("Albert=>Albert", "tabib=>doctor") ‘Albert is a doctor.’（阿尔伯特是医生。）],
    [b.], [#ig("Albert=>Albert", "kien=>be.pst.m.sg", "tabib=>doctor") ‘Albert was a doctor.’（阿尔伯特曾是医生。）],
  )
]

这里的另一种选择——也许更符合把系词视为连接主语与各种语法类别谓词的成分的传统看法——是采用封闭功能 predlink，并让系词带有 PRED 值 ‘be〈SUBJ,PREDLINK〉’（关于这些选择的更多讨论，以及“没有任何单一分析能涵盖所有跨语言系词模式”这一结论，见 Dalrymple et al. (2019: 189–197)）。

还有一种可能性我们在此不讨论，即允许控制进入某些宾语结构和旁格结构，这一分析需要假定标准封闭功能 obj 和 obl 的开放变体 xobj 和 xobl（Falk 2005）。与这些由词汇决定的结构不同，像 (5a) 这样的例子需要在相关短语结构规则中陈述关系等价，而不是把它作为词条的一部分：

#ex(8)[
  #align(center)[
    #grid(columns: (auto, auto, auto, auto), column-gutter: 1.0em, row-gutter: 0.25em, align: (left + top, left + top),
      [IP], [#box[$arrow.r$]], [AP], [IP],
      [], [], [#box[$(↑ "XADJ") = ↓$]], [#box[$↑ = ↓$]],
      [], [], [#box[$(↑ "SUBJ") = (↓ "SUBJ")$]], [],
    )
  ]
]

通过这种方式，像 glad to be home again 这样的附加语短语（AP）被标记为在更高层 IP 的 f-结构中充当 xadj 角色，而 xadj 的开放主语将在小句层面确定，而不是由某个特定词条决定。

xcomp 和 xadj 构式的共同性质在于控制功能与被控制功能之间的同一关系；这不仅意味着相关成分必须同指，而且意味着它们必须共享所有语法和语义特征，如格、性、数和人称。它们还共同具有一点：在某些语境中，它们可以与封闭功能交替出现。因此，例 (9a) 和 (9b) 展示了由 believe 和 promise 这类动词次范畴化的封闭 comp that-小句；而在 (10a) 和 (10b) 中，我们看到了封闭 adj 的实例，分别与成分 everyone having gone home 和 with Sally away 相关联：

#ex(9)[
  #grid(columns: (1.45em, 1fr), column-gutter: 0.35em, row-gutter: 0.24em, align: (left + top, left + top),
    [a.], [The doctor promised Sally that the medicine would work.],
    [b.], [Sally believed that the doctor was right.],
  )
]

#ex(10)[
  #grid(columns: (1.45em, 1fr), column-gutter: 0.35em, row-gutter: 0.24em, align: (left + top, left + top),
    [a.], [Everyone having gone home, Bill could finally relax.],
    [b.], [With Sally away, the house seemed very quiet.],
  )
]

像 (9) 和 (10) 中的例子都是具有独立定义主语的封闭功能。然而，封闭 comp 也可以有一个受控制的主语，如 (11) 和 (12) 所示。

#ex(11)[
  #grid(columns: (1.45em, 1fr), column-gutter: 0.35em, row-gutter: 0.24em, align: (left + top, left + top),
    [a.], [Losing the race upset Bill.],
    [b.], [Bill and Sally discussed complaining to the teacher.],
  )
]

#ex(12)[
  #grid(columns: (1.45em, 1fr), column-gutter: 0.35em, row-gutter: 0.24em, align: (left + top, left + top),
    [a.], [Bill prefers to leave now.],
    [b.], [Bill wishes to leave tomorrow.],
  )
]

在这种情况下，为了在封闭功能内部建立控制者与被控制项之间的联系，我们需要照应控制。顾名思义，这涉及一个标作 pro 的成分，它在与自身所在成分之外的成分建立指称联系方面表现得像代词，但像反身代词这类显性照应语而不像代词的是，它不能独立指称。在形式上，这涉及 (13)（= Bresnan 1982a: 326 的 (35)）中的规则，其中 G 标识语义不受限制功能的普遍集合，Δ 则允许对任一给定语言中可用功能施加特定限制：

#ex(13)[
  对于所有词条 L，对所有 #box[$g in Δ$]，将可选的一对方程 #box[$({ (↑ g "PRED") = "‘pro’", quad (↑ "FIN") =_c α })$] 赋予 L。
]

这一一般原则允许把取值为 pro 的功能赋予词条，同时尊重特定语言关于什么可以充当功能 g、以及它可以适用于哪一组形式的限制。因此，在英语中，g 只能是 subj，而且所指形式必须是非限定形式；但正如我们将看到的，其他语言可能有所不同。该规则既适用于没有显性主语的谓词，如 (11a) 中的 losing the race 或 (11b) 中的 complaining to the teacher，也适用于某些动词（特别是表示愿望和想要的动词）的补足语，如 (12) 所示。我们将在下文第 4 节再回到分析这些动词所引发的特殊问题。

在冰岛语中，功能控制动词与照应控制动词之间的差异非常清楚（Andrews 1982, 1990）；在冰岛语中，某些成分表现出主语特性（例如决定反身代词），但其格标记却不是通常的主格。因此，在简单句 (14a) 中，gengur vel ‘做得好’ 的主语带与格。当这个谓词嵌入功能控制动词之下时，如 (14b)，与格得以保留；但当它嵌入照应控制动词之下时，如 (14c)，对许多说话者来说，是后一个成分决定主语的格为主格（例子取自 Andrews 1990: (39) 和 (43)）：

#ex(14)[
  \_冰岛语\_
  #v(0.15em)
  #grid(columns: (1.3em, 1fr), column-gutter: 0.4em, row-gutter: 0.36em, align: (left + top, left + top),
    [a.], [#ig("Drengnum=>boy.def.dat", "gengur=>go.prs.3sg", "vel=>well", "við=>at", "vinnuna=>work") ‘The boy is doing well at work.’（这个男孩在工作上干得不错。）],
    [b.], [#ig("Drengnum=>boy.def.dat", "virðist=>seem.prs.3sg", "ganga=>go.inf", "vel=>well", "við=>at", "vinnuna=>work") ‘The boy seems to be doing well at work.’（这个男孩似乎在工作上干得不错。）],
    [c.], [#ig("Drengurinn=>boy.def.nom", "vonast=>hope.prs.3sg", "til=>c", "að=>infl", "ganga=>go.inf", "vel=>well", "við=>at", "vinnuna=>work") ‘The boy hopes to do well at work.’（这个男孩希望在工作上干得好。）],
  )
]

为了模拟 (14c)，需要为 vona ‘希望’ 设置如 (15) 的词条：

#ex(15)[
  #lexentry([vona], [V], [(↑ PRED) = ‘vona〈SUBJ,COMP〉’], [(↑ COMP SUBJ PRED) = ‘pro’])
]

当 pro 的出现由词条决定时，如这里所示，我们得到的是强制照应控制的实例。相比之下，在 (16) 中我们看到的是所谓任意控制（arbitrary control），其中 pro 的先行语不取决于母句动词的要求，而取决于更广泛的语境。

#ex(16)[
  #grid(columns: (1.45em, 1fr), column-gutter: 0.35em, row-gutter: 0.24em, align: (left + top, left + top),
    [a.], [Bill gestured but nobody noticed it.],
    [b.], [Bill gestured to leave.],
    [c.], [Bill gestured for everyone to leave.],
    [d.], [Sally said everyone thought Bill should have gestured (for them/her) to leave.],
  )
]

像 gesture 这样的动词并不要求补足语，(16a) 表明了这一点。然而，如果它与不定式连接，那么不定式动词的外部论元既可以隐含并依赖于话语情境，如 (16b)，也可以显性表达，如 (16c)。此外，如果存在显性先行语，它可能出现在两个甚至更多小句之前，如 (16d)。

必须强调，正如我们已经说过的，尽管提升动词/控制动词或构式这样的标签常被用来对经验现象进行分类，但功能控制与照应控制之间的区分是旨在模拟这些数据的理论建构。因此，在 LFG 中正如在其他框架中一样，同一组数据完全可能有不同的分析。例如，对于动词 try，Bresnan 在 (6b) 中的词条暗示了一种功能控制分析，Mohanan (1983: 644) 认可这一分析，Börjars et al. (2019: 103) 也重复了它。类似地，Falk (2001: 141–144) 主张区分带功能控制的 try 与带照应控制的 agree 这类动词。相比之下，Dalrymple et al. (2019: 561–566) 以及更早的 Dalrymple (2001: §4.2) 更倾向于把 try 也分析为要求强制照应控制，因此其 PRED 值如 (17) 所示，类似于 (15) 中冰岛语 vona 的值：

#ex(17)[
  #lexentry([try], [V], [(↑ PRED) = ‘try〈SUBJ,COMP〉’], [(↑ COMP SUBJ PRED) = ‘pro’])
]

这样做的好处是，可以让传统类别与不同分析之间实现更紧密的对应：提升归入功能控制，equi 动词归入照应控制。当考虑到控制/提升的语义时，这也会产生后果，因为 comp 自然地对应一个命题，而 xcomp 的明显语义对应物是属性。此外，它还有助于削弱 Landau (2013: 61–62) 继 Davies (1988) 之后对 LFG 提出的批评之一，即功能控制与传统上归入控制标题下的现象无关。但这取决于分析，而不是框架。Landau 正确地接着指出，正如其他人已经做过的，在这方面 LFG 的分析与 Hornstein 及其同事提出的控制移位理论有相似之处（Hornstein 1999, Hornstein & Polinsky 2010）：他们移动一切，Bresnan 什么都不移动！但这再次是相关框架内部的争论，而不是先验的规定。清楚的是，要涵盖语言内部和跨语言的完整经验现象范围，需要不止一种分析工具。

还应强调，在 LFG 中，无论是功能控制还是照应控制，都不要求在 c-结构层面上设定比 VP 更多的东西；这与派生式/配置式分析中分配给这些构式的句法树里充斥着的 FinPs、ForcePs、TPs、vPs 之类形成鲜明对照，而不论补足语是否为限定形式。

我们将在第 6 节回到限定性与控制/提升之间的关系问题，并在第 10 节讨论适当的语义分析问题。

#sec[强制性控制与非强制性控制]

强制性控制（OC）与非强制性控制（NOC）之间的区分可追溯到 Williams (1980)；自那时起，关于二者边界应划在何处以及如何划分，已有大量讨论。正如 Williams (1980: 208–209) 所阐述的，关键差异在于：在 OC 情形中，pro 不能被显性词汇项替换，而且必须有一个由语法决定的先行语。因此，人们普遍同意提升构式属于 OC 的领地，而 (18) 这类例子中的 pro 则需要 NOC。

#ex(18)[
  #grid(columns: (1.45em, 1fr), column-gutter: 0.35em, row-gutter: 0.24em, align: (left + top, left + top),
    [a.], [It is not possible [pro to open the window].],
    [b.], [\[pro forgetting his own birthday\] is typical of Bill.],
  )
]

相比之下，其他类型的控制应放在哪里、如何建模，仍有争论。例如，Williams (1980) 的二分法与 Bresnan (1982a) 最初表述的功能控制/照应控制区分之间存在密切对应，尽管即便在当时二者也并不等价（尽管例如 Landau 2013: 241 持不同看法）。然而自那时以来，人们普遍同意，例如愿望动词的照应控制必须归入 OC。因此，为了展开讨论，我们需要划定这些经验领域的标准；为此，我们将采用 Landau (2013: 29) 所称的 OC“签名”，他在 (19) 中对其作了定义（= 他的 (74)）：

#ex(19)[
  在控制构式 [... X_i ... [S pro_i ...] ...] 中，X 控制小句 S 的 pro 主语：
  #grid(columns: (1.45em, 1fr), column-gutter: 0.35em, row-gutter: 0.2em, align: (left + top, left + top),
    [a.], [控制者 X 必须是 S 的（共同）依存项；],
    [b.], [pro 或其一部分必须被解释为受约束变量。],
  )
]

于是 NOC 被定义为任何不符合这些标准的情况。或者，从更积极的角度说，NOC 涵盖进入主语小句以及附加小句或外置小句的控制（Landau 2013: 38, (96)），而且如果我们遵循 Landau (2020)，它还涵盖某些词汇谓词类别。我们将在第 11 节讨论 Landau 的两层模型时再回到 NOC 问题。

#sec[穷尽控制与部分控制]

在 OC 这一更广的领域内，有一个次类型引发了特别关注，即如今被称为部分控制（partial control, PC）的现象。我们已经看到，在 (4a) 这类例子的某一种读法中——这里重复为 (20a)——want 的主语可以与其不定式补足语中未表达的主语处于控制关系：Sally 既是愿望的来源，也是将要更加努力工作的人。

#ex(20)[
  #grid(columns: (1.45em, 1fr), column-gutter: 0.35em, row-gutter: 0.24em, align: (left + top, left + top),
    [a.], [Sally wants to work harder.],
    [b.], [The chair wanted to meet without me.],
    [c.], [Morten wants to leave the European Union.],
  )
]

另一方面，在 (20b) 中，不定式的主语包含但不简单等同于 want 的主语。更确切地说，嵌入动词 meet 需要一个语义上的复数主语，这从 (21a) 的不合法性可以清楚看出；但即便如此，即使 want 的主语是单数，它仍然可以出现在 want 的补足语中。类似地，(20c) 作为表达 Morten 对他所属国家的政治抱负是合适的，而 (21b) 则描述了一种奇怪的事态，因为像欧盟这样的组织的成员资格并不是个人决定或努力的事。

#ex(21)[
  #grid(columns: (1.45em, 1fr), column-gutter: 0.35em, row-gutter: 0.24em, align: (left + top, left + top),
    [a.], [\* The chair met.],
    [b.], [\# Morten tried to leave the European Union.],
  )
]

同时，隐含主语的语义复数性并不会对所有说话者都触发形态句法上的复数。因此，(22a) 合格，而未受控制的 (22b) 失败。(22c) 没有问题，因为 Sally 和 herself 都是单数；而美式英语说话者不太接受 (22d) 中的复数 by themselves，除非不定式小句包含复数主语，如 (22e)（Landau 2013: 161）。

#ex(22)[
  #grid(columns: (1.45em, 1fr), column-gutter: 0.35em, row-gutter: 0.24em, align: (left + top, left + top),
    [a.], [Sally wanted to work together.],
    [b.], [\* Sally worked together.],
    [c.], [Sally wanted to work by herself.],
    [d.], [? Sally wanted to work by themselves.],
    [e.], [Sally wanted her and Bill to work by themselves.],
  )
]

鉴于 PC 效应取决于支配动词的选择，由 (19) 的原则可知，部分控制必定是 OC 的一个次类型。Asudeh (2005) 接受这一结论，并提出了一个结合 f-结构与 Glue 语义的分析，对穷尽控制 try 见 (23)，对部分控制 want 见 (24)：

#ex(23)[
  #align(center)[$λ x . λ P . "try"(x, P(x)) : (↑ "SUBJ")_σ ⊸ [(↑ "XCOMP SUBJ")_σ ⊸ (↑ "XCOMP")_σ] ⊸ ↑_σ$]
]

#ex(24)[
  #align(center)[$λ x . λ P . ∃ y . "want"(x, P(y)) ∧ x ⊑ y : (↑ "SUBJ")_σ ⊸ [(↑ "XCOMP SUBJ")_σ ⊸ (↑ "XCOMP")_σ] ⊸ ↑_σ$]
]

这里不是深入 Glue 分析技术细节的地方。关键在于，虽然 (23) 对 try 的分析直接映射到 (6b) 中的 f-结构表征，但 (24) 对 want 的分析引入了一个额外的变量 #box[$y$]，它可以等同于 #box[$x$]，也可以标识一个 #box[$x$] 必然作为成员包含于其中的超集。在其他方面，(24) 是功能控制的直截了当的实例。然而，正如 Haug (2013) 所指出的，对于像 (25)（= Haug 的 (29)）这样的量化例子，这会给出错误的结果：

#ex(25)[
  Everybody wanted to have lunch together.
]

这句话最自然的读法是集体读法，其中 everybody 和 together 指同一组个体；而 (24) 中的表征却暗示一种分配读法：对于 everybody 所标示集合中的每个成员，都有一个不同的、未必重叠的人群，他/她想与之共进午餐。

因此，Haug 提出了一种替代分析，涉及他所谓的“准强制性照应控制”。这类成分与任意控制的语境相区别，是因为控制谓词强加了一种局部性限制；但与强制控制动词不同的是，这种限制是语义的而非句法的。我们在此不深入其分析的形式细节（另见 Haug 2014），只需指出：如果采纳这些方案，我们最终得到一种控制的类型学，允许表 1 列出的四种选项。关键在于，这种类型学在事实上创建了一个从句法到由话语决定的结构之间的连续统，而不是把所有模式都化约为句法配置。

#tableblock(1, [控制的类型学（Haug 2013: 61）], table(
  columns: (auto, auto, auto, auto, auto),
  inset: 4pt,
  align: (left + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
  stroke: none,
  table.hline(stroke: 0.8pt),
  table.hline(stroke: 0.8pt),
  [], th([准强制性\ 照应控制]), th([强制性\ 照应控制]), th([任意\ 照应控制]), th([功能控制]),
  table.hline(stroke: 0.5pt),
  tc([局部性]), tc([句法]), tc([句法]), tc([语义]), tc([话语]),
  tc([同一性]), tc([+]), tc([−]), tc([−]), tc([−]),
  table.hline(stroke: 0.8pt),
  table.hline(stroke: 0.8pt),
))

在精神上类似、但在结构上范围更广的是 Szűcs (2018b) 提出的基于 LFG 的控制类型学，见表 2。这里纳入类型学的新数据是 Szűcs 所称的“prolepsis”，如匈牙利语例 (26)（= 他的 1b）所示：

#tableblock(2, [基于 LFG 的控制类型学（Szűcs 2018b: 359）], table(
  columns: (auto, auto, auto, auto),
  inset: 4pt,
  align: (left + horizon, center + horizon, center + horizon, center + horizon),
  stroke: none,
  table.hline(stroke: 0.8pt),
  table.hline(stroke: 0.8pt),
  th([控制类型\ （控制者的题元性）]), th([识别的性质]), th([有限性]), th([示例]),
  table.hline(stroke: 0.5pt),
  table.cell(rowspan: 4, align: center + horizon, tc([equi\ （题元性）])),
  table.cell(rowspan: 2, align: center + horizon, tc([照应\ 识别])),
  tc([限定补足语]), tc([prolepsis]),
  table.hline(stroke: 0.3pt, start: 2),
  tc([非限定\ 补足语]), tc([典型控制\ （“agree 型”）]),
  table.hline(stroke: 0.5pt, start: 1),
  table.cell(rowspan: 2, align: center + horizon, tc([功能\ 识别])),
  tc([限定补足语]), tc([土耳其语宾语\ 控制（?）#super[a]]),
  table.hline(stroke: 0.3pt, start: 2),
  tc([非限定\ 补足语]), tc([典型控制\ （“try 型”）]),
  table.hline(stroke: 0.6pt),
  table.cell(rowspan: 4, align: center + horizon, tc([提升\ （非题元性）])),
  table.cell(rowspan: 2, align: center + horizon, tc([照应\ 识别])),
  tc([限定补足语]), tc([不预期]),
  table.hline(stroke: 0.3pt, start: 2),
  tc([非限定\ 补足语]), tc([不预期]),
  table.hline(stroke: 0.5pt, start: 1),
  table.cell(rowspan: 2, align: center + horizon, tc([功能\ 识别])),
  tc([限定补足语]), tc([拷贝提升/\ 超提升#super[b]]),
  table.hline(stroke: 0.3pt, start: 2),
  tc([非限定\ 补足语]), tc([典型提升]),
  table.hline(stroke: 0.8pt),
  table.hline(stroke: 0.8pt),
))
#tnote[
  #super[a] 这里引用土耳其语，作为进入限定小句的控制的一个进一步例子，此类现象在下文第 6 节结合若干其他语言作了讨论。\
  #super[b] “超提升”（hyper-raising）这一术语取自 Carstens & Diercks (2013)，指在所有相关方面与拷贝提升（见下文第 9 节）平行的结构，但其中嵌入的限定小句具有隐性主语而非虚代词主语。关于最简方案框架内分析的进一步讨论和评估，见 Zyman (2023)。
]

#ex(26)[
  \_匈牙利语\_
  #v(0.15em)
  #ig("Janós(-t)=>John(-acc)", "mondtad=>say.pst.2sg", "hogy=>c", "jön=>come.prs.3sg", "a=>the", "partira=>party.onto")
  ‘(Of) John, you said that he is coming to the party.’（至于约翰，你说他正来参加聚会。）
]

前置论元 Janós 可以选择性带宾格标记。Szűcs 将此视为证据，表明它是动词 mond ‘说’ 的可选论元，因此该动词具有可能的 PRED 值 〈(SUBJ)(OBJ)(COMP)〉。他在这里与英语例子 I read of Carol that she was awfully shy 作了类比，这类结构迄今在文献中很少或几乎没有受到关注。prolepsis 与控制的关系最近由 Landau (2021: §14.4.5) 重新讨论，但没有提及 Szűcs 的贡献。

另一种把提升（但不包括控制）归入更广构式集合的策略，是 Alsina (2008, 2010) 提出的结构共享概念。按照这种观点，提升与长距离依存（话题和 wh-疑问）以及寄生空隙构式所共有的，是一个支配性的、题元上不受限制的功能，它与嵌入的论元位置共享。这里没有篇幅深入 Alsina 方案的全部细节，但总体逻辑与 Szűcs 类似：论元结构和代词性结构具有共同属性，需要以适当的形式方式加以刻画，而这种刻画应建立在功能结构而非范畴结构之上。

同样值得注意的是，在像更简句法（Simpler Syntax）这样比 LFG 走得更远、力图把句法运算和结构减到最少的模型中，功能而非配置发挥关键作用的一个领域恰恰就是提升与控制（Culicover & Jackendoff 2019: §3.3）。

把这些路径与以句法为中心的路径（例如近期派生式研究中的路径）相比较是有启发性的。例如，Sheehan (2014) 论证说，为了解释 (20b) 这类例子中隐含的额外参与者，需要假定一个非显性的伴随论元；这一分析策略类似于 Asudeh (2005)，只不过把额外变量插在句法中而不是语义中。然而，这同样会受到 Haug 提出的反驳，并且 Landau (2016) 从该理论自身的立场对其提出了挑战。或者，正如 Sheehan (2018b) 和 Sevdali & Sheehan (2021) 所论证的，穷尽控制与部分控制之间的差异可以归因于句法构造 Agree 和 Case，而在理论上更为经济的 LFG 框架中，这两个构造既不可用——也不需要。

#sec[分裂控制与隐性控制]

部分控制需要与另外两个次类型区分开来，即 (27) 所示的分裂控制（split control）以及 (28) 所示的隐性控制（implicit control）：

#ex(27)[
  John#sub[i] discussed with Mary#sub[j] [which club pro#sub[i+j] to become members of].
]

#ex(28)[
  #grid(columns: (1.45em, 1fr), column-gutter: 0.35em, row-gutter: 0.24em, align: (left + top, left + top),
    [a.], [It was fun to visit the new museum.],
    [b.], [It was not permitted to cross the track.],
  )
]

在前者中，先行语分配在动词的各个论元之间，因此 (27) 中的 members 必须共同且穷尽地回指 John 和 Mary。正如 Landau 所指出的，这一现象不容易归入任何现有路径，他得出结论说，在写作时“还没有关于分裂控制构式句法的令人满意的理论”（Landau 2013: 174）。当然，这可能是因为该模式并非固有的句法现象，而是属于 Haug 类型学中语义/话语的领域。以下的语言事实进一步强化了这一结论：该模式尤其见于日语和韩语中带有劝诱标记的语境，如韩语例 (29)（= Landau 的 328b）：

#ex(29)[
  \_韩语\_
  #v(0.15em)
  #grid(columns: (auto,) * 7, column-gutter: 0.4em, row-gutter: 0.04em, align: (left + bottom, left + top),
    [Chelsu#sub[i]-ka], [Hwun#sub[j]-eykey], [\[pro#sub[i+j]], [ilbon], [umsik-ul], [mek-ca-ko], [mal-ha-yess-ta\]],
    [Chelswu-nom], [Hwun-dat], [\[pro], [Japan], [food-acc], [eat-exh-c], [tell-do-pst-decl\]],
  )
  直译：‘Chelswu 对 Hwun 说一起吃日本料理。’
]

这句报告的是一个建议（“我们一起吃吧”），虽然不是直接引语，但动词上劝诱标记 -ca 的出现允准了分裂控制。类似地，(30) 中的日语最小对立对（改编自 Fujii 2010 的例 (38)）表明，当劝诱助词 -(y)oo- 出现时可以存在分裂控制，而使用祈使助词 -e- 时例子不合语法：

#ex(30)[
  \_日语\_
  #v(0.15em)
  #grid(columns: (1.45em, 1fr), column-gutter: 0.35em, row-gutter: 0.4em, align: (left + top, left + top),
    [a.], [#grid(columns: (auto,) * 6, column-gutter: 0.35em, row-gutter: 0.04em, align: (left + bottom, left + top),
      [\* Taro-wa], [Hiroshi-ni], [\[pro], [otagai-o], [sonkeesi-a-e-to\]], [itta/meireisita],
      [Taro-top], [Hiroshi-dat], [\[pro], [each.other-acc], [respect-recp-imp-c\]], [say/order.pst],
    ) ‘Taro said to/ordered Hiroshi that they should respect each other.’（Taro 对/命令 Hiroshi，他们应当互相尊重。）],
    [b.], [#grid(columns: (auto,) * 6, column-gutter: 0.35em, row-gutter: 0.04em, align: (left + bottom, left + top),
      [Taro-wa], [Hiroshi-ni], [\[pro], [otagai-o], [sonkeesi-a-oo-to\]], [it-ta/teiansita],
      [Taro-top], [Hiroshi-dat], [\[pro], [each.other-acc], [respect-recp-exh-c\]], [say/propose.pst],
    ) ‘Taro said/proposed to Hiroshi that they should respect each other.’（Taro 对/向 Hiroshi 提议，他们应当互相尊重。）],
  )
]

换言之，允准分裂控制效应的，是言语行为的性质，而不是句法配置。

像 (28) 中的隐性控制则在某种意义上正好相反，因为不定式补足语没有显性先行语。在文献中，并且沿袭 Bresnan (1982a)，这一点被联系到所谓的 Visser 概括（VG）：主语控制动词不能被被动化；据称这解释了为何 (31a, 31c)（= Bresnan 1982a 的 86c,e）不合语法：#footnote[在文献中，VG 常伴有所谓 Bach 概括（BG）——例如见 Dalrymple et al. (2019: 586)——但正如 Landau (2013: 179–179) 所指出的，BG 的经验基础已受到质疑，我们在此不再讨论。]

#ex(31)[
  #grid(columns: (1.45em, 1fr), column-gutter: 0.35em, row-gutter: 0.24em, align: (left + top, left + top),
    [a.], [\* She was failed (by Max) as a husband.],
    [b.], [Max failed her as a husband.],
    [c.], [\* Frank was promised to leave (by Mary).],
    [d.], [Mary promised Frank to leave.],
  )
]

这类例子促使 Bresnan 提出一条普遍原则：控制者必须是显性的，并占据语义上不受限制的语法功能，如 subj 或 obj。然而，虽然这对英语可能成立，但跨语言地并不一定成立，如下列荷兰语 (32) 和德语 (33) 例子的合法性，以及它们直译英语译文的不合法性——取自 Wurmbrand (2021) 的讨论——所证明：#footnote[在这里及下文的所有逐词对照中，为避免混淆，我们用 c 标示范畴“补足语化成分”（complementizer），以区别于功能 comp；尽管在一般文献中以及按照莱比锡惯例的建议，comp 通常被用作补足语化成分的注释。]

#ex(32)[
  \_荷兰语\_
  #v(0.15em)
  #grid(columns: (auto,) * 8, column-gutter: 0.38em, row-gutter: 0.04em, align: (left + bottom, left + top),
    [Er], [werd], [mij], [beloofd/aangeboden], [om], [me], [op], [de],
    [There], [be.pst], [I.dat], [promise/offer.pst.ptcp], [c], [I.dat], [on], [the],
    [hoogte], [te], [houden], [], [], [], [], [],
    [height], [to], [keep.inf], [], [], [], [], [],
  )
  ‘It was promised/offered to keep me informed.’（有人答应/提出让我了解最新情况。）
]

#ex(33)[
  \_德语\_
  #v(0.15em)
  #grid(columns: (auto,) * 6, column-gutter: 0.4em, row-gutter: 0.04em, align: (left + bottom, left + top),
    [Mir], [wurde], [versprochen], [mir], [noch], [heute],
    [I.dat], [become.pst], [promise.pst.ptcp], [I.dat], [still], [today],
    [den], [Link], [für], [das], [Update], [zu],
    [the], [link], [for], [the], [update], [to],
    [schicken], [], [], [], [], [],
    [send.inf], [], [], [], [], [],
  )
  ‘It was promised to me to send me the link for the update today.’（有人答应今天把更新的链接发给我。）
]

鉴于这类数据，van Urk (2013) 提出了如今所称的（Landau 2013: 182）受限 VG，如 (34)：

#ex(34)[
  如果 T 与一个指称性 DP 一致，隐性主语就不能控制。
]

关于这一现象更近期的跨语言调查见 Pitteroff & Schäfer (2019)，Wurmbrand (2021) 则提供了一个最简方案框架内的形式分析。在 LFG 内部，如 Reed (2020: 13–16) 在讨论 Landau 的两层路径时所指出的，这类数据可以在 Haug (2014) 发展的框架内处理，尽管她本人提供了又一个最简方案分析。

#sec[控制与限定性]

处理控制理论的大部分（如果不是绝大多数）文献都聚焦于英语，但正如我们已经不止一次看到的，来自其他语言的对比模式为这些现象及其建模方式提供了新的启示。早期争论所围绕的英语数据几乎完全聚焦于不定式构式，但正如 Haspelmath (2013) 所展示的，英语在允许带主语和不带主语的不定式小句方面都很不寻常，其中主语既可以与控制谓词的主语同指，也可以不同指，如最小对立对 I want to leave 与 I want Bill to leave 所示。在本节中，我们回顾一些类型学多样性，特别集中于限定与非限定的分野（意大利语、丹麦语、匈牙利语）、进入限定小句的控制（如希腊语、罗马尼亚语、汉语和日语），以及屈折不定式的特殊情况（如葡萄牙语和撒丁语）。

我们首先从下方意大利语例子中所见的限定/非限定交替开始：

#ex(35)[
  \_意大利语\_
  #v(0.15em)
  #grid(columns: (1.45em, 1fr), column-gutter: 0.35em, row-gutter: 0.32em, align: (left + top, left + top),
    [a.], [#ig("Giorgio=>Giorgio", "vuole=>want.prs.3sg", "partire=>leave.inf", "domani=>tomorrow") ‘George wants to leave tomorrow.’（乔治想明天离开。）],
    [b.], [#ig("Giorgio=>Giorgio", "vuole=>want.prs.3sg", "che=>c", "Paolo=>Paolo", "parta=>leave.prs.sbjv.3sg", "domani=>tomorrow") ‘George wants Paul to leave tomorrow.’（乔治想让保罗明天离开。）],
  )
]

这里的模式很清楚：当支配动词的主语与嵌入谓词的主语同指时，使用不定式小句；当主语不同时，使用限定（且为虚拟式）小句。用 LFG 的术语说，“want”动词的功能结构保持不变——‘volere〈SUBJ,COMP〉’——但句法实现不同。由于输入语义的是 f-结构，所以不需要像那些由配置句法驱动语义的框架所要求的那样创建平行的 c-结构。

(36) 中的丹麦语例子运作方式类似，但多出一层复杂性：

#ex(36)[
  \_丹麦语\_
  #v(0.15em)
  #grid(columns: (1.45em, 1fr), column-gutter: 0.35em, row-gutter: 0.35em, align: (left + top, left + top),
    [a.], [#ig("Georg=>Georg", "vil=>want.prs", "gerne=>with-pleasure", "tage=>go.inf", "af=>from", "sted=>place", "i=>in", "morgen=>morning") ‘George wants to leave tomorrow.’（乔治想明天离开。）],
    [b.], [#ig("Georg=>Georg", "vil=>want.prs", "gerne=>with-pleasure", "*(have)=>have.inf", "at=>c", "Paul=>Paul", "tager=>go.prs", "af=>from", "sted=>place", "i=>in", "morgen=>morning") ‘George wants Paul to leave tomorrow.’（乔治想让保罗明天离开。）],
    [c.], [#ig("Georg=>Georg", "vil=>want.prs", "gerne=>with-pleasure", "*(have)=>have.inf", "æg=>egg.pl", "til=>for", "morgenmad=>breakfast") ‘George wants eggs for breakfast.’（乔治早饭想吃鸡蛋。）],
  )
]

“want”的译法是 vil gerne，字面意思是“将会带着愉快”，在 (36a) 中，与意大利语 (35a) 及英语译文平行，在同指构式中它支配一个不定式。另一方面，在 (36b) 中，当主语不同时，嵌入小句是限定形式，但中间插入了一个不定式的动词 have ‘有’。当“want”动词带名词宾语时，如 (36c)，同样需要这个额外成分；如果省略 have，这两个例子都不合语法，而 (36a) 如果插入 have 则不合语法。

乍看之下，丹麦语数据似乎支持 Grano (2015: 83) 提出的“want”动词句法分析，按照该分析，英语 want 各种用法背后的结构如 (37) 所示：

#ex(37)[
  #grid(columns: (1.45em, 1fr), column-gutter: 0.35em, row-gutter: 0.24em, align: (left + top, left + top),
    [a.], [John wants [∅have an apple].],
    [b.], [John wants [VP to stay].],
    [c.], [John wants [VP ∅have [vP Mary to stay]].],
    [d.], [John wants [VP ∅have [vP pro to stay]].],
  )
]

这一分析的关键部分（建立在 Cinque 2004 之上）是：英语 want 不被视为一个完全独立的词项，而是占据情态领域某个功能中心语的成分。当它表现为及物时，如 (37a)，是因为它伴随着一个赋予直接宾语的隐性及物 have。同样的道理也适用于意大利语的对应句 Giovanni vuole una mela。于是，丹麦语与英语、意大利语的区别仅在于 have 成分是显性的。

由此还可推出，如果 want 位于功能位置，那么像 (37b) 这样的例子是单小句的。意大利语 (38) 这类例子支持这一点：其中附着词宾语既可以附着在情态词“want”上，也可以附着在主要动词上：

#ex(38)[
  \_意大利语\_
  #v(0.15em)
  #grid(columns: (1.45em, 1fr), column-gutter: 0.35em, row-gutter: 0.32em, align: (left + top, left + top),
    [a.], [#ig("Giovanni=>Giovanni", "vuole=>want.prs.3sg", "mangiar=la=>eat.inf=it")],
    [b.], [#ig("Giovanni=>Giovanni", "la=vuole=>it=want.prs.3sg", "mangiare=>eat.inf") ‘Giovanni wants to eat it.’（乔瓦尼想吃它。）],
  )
]

引人注目的是，这种所谓的附着词爬升（clitic climbing）通常被视为从双小句重组为单小句配置的证据，但对许多说话者来说，在像 (39) 这样的 PC 语境中却不被允许：#footnote[这里母语者的判断并不一致，有些说话者两者都接受，有些则两者都不接受！然而，对大多数人来说 (39a) 可接受，而对于 (39b)，即使接受的人也倾向于改说带限定小句 che ci incontrassimo ‘我们应当彼此见面’ 的说法。]

#ex(39)[
  \_意大利语\_
  #v(0.15em)
  #grid(columns: (1.45em, 1fr), column-gutter: 0.35em, row-gutter: 0.32em, align: (left + top, left + top),
    [a.], [#ig("Giovanni=>Giovanni", "vuole=>want.prs.3sg", "incontrar=si=>meet.inf=recp", "domani=>tomorrow")],
    [b.], [#ig("*? Giovanni=>Giovanni", "si=vuole=>recp=want.prs.3sg", "incontrare=>meet.inf", "domani=>tomorrow") ‘Giovanni wants to meet tomorrow.’（乔瓦尼想明天见面。）],
  )
]

简言之，穷尽控制是单小句的，部分控制是双小句的，但后者的双小句性不是由 want 动词允准，而是由隐性 have 允准，其结构平行于为英语 (37d) 假定的结构。然而，这一分析有两个问题。第一，恰恰在部分控制语境中，丹麦语不允许 have；第二，在英语、丹麦语、意大利语以及许多其他语言的任何其他语境中，have 动词都不允许限定小句补足语。Grano 试图通过把隐性 have 的补足语分析为 vP 而非 Cinque 所提出的 CP 来回避后一指控；但考虑到 (35b) 中的意大利语 che 和 (36b) 中的丹麦语 at 是在广泛嵌入小句类型中使用的默认补足语化成分，这一摆脱困境的办法缺乏说服力。因此，最好的替代方案似乎是：让句法或 c-结构基于各语言中实际出现的显性范畴，并将其与一个在跨语言上更稳健的 f-结构，以及一个恰如上文表 1 那样的句法—语义构式层级联系起来。

在 f-结构方面，一个更激进的 LFG 替代方案——但仍与 Haug 层级一致——是像 Szűcs (2018a) 为匈牙利语 akar ‘want’ 所提议的那样，把 comp 和 obj 合并：

#ex(40)[
  \_匈牙利语\_
  #v(0.15em)
  #grid(columns: (1.45em, 1fr), column-gutter: 0.35em, row-gutter: 0.25em, align: (left + top, left + top),
    [a.], [#ig("Kati=>Kati", "ételt=>food.acc", "akar=>want.prs.3sg") ‘Kati wants food.’（Kati 想要食物。）],
    [b.], [#ig("Kati=>Kati", "enni=>eat.inf", "akar=>want.prs.3sg") ‘Kati wants to eat.’（Kati 想吃东西。）],
    [c.], [#ig("Kati=>Kati", "akarja=>want.prs.def.3sg", "hogy=>c", "együnk=>eat.sbjv.1pl") ‘Kati wants us to eat, lit. that we eat.’（Kati 想让我们吃，直译：我们吃。）],
    [d.], [#ig("Kati=>Kati", "ételt=>food.acc", "és=>and", "azzal=>it.with", "jóllakni=>satisfied.become.inf", "akar=>want.prs.3sg") ‘Kati wants food and to be satisfied with it.’（Kati 想要食物，并且想吃饱它而心满意足。）],
  )
]

这个动词表现出与意大利语和丹麦语相同的简单及物性模式，以及限定补足语与不定式补足语之间的交替。鉴于名词论元和从句论元可以并列，如 (40d) 所示，Szűcs 论证说，最经济的分析涉及单一的词汇谓词结构，即 〈(SUBJ)(OBJ)〉。他没有考虑 PC 选项，但没有理由认为这会削弱或改变他的论证。

另一类模式见于属于所谓巴尔干语言联盟（Balkan Sprachbund）的多种语言，如希腊语和罗马尼亚语、意大利南部某些方言以及日语和韩语；在这些语言中，不管是否存在同指，补足语都可以是限定形式。例如在希腊语中我们有：

#ex(41)[
  \_希腊语\_
  #v(0.15em)
  #grid(columns: (1.45em, 1fr), column-gutter: 0.35em, row-gutter: 0.25em, align: (left + top, left + top),
    [a.], [#ig("thelo=>want.prs.1sg", "na=>prt", "liso=>solve.prs.1sg", "to=>the", "provlima=>problem") ‘I want to solve the problem.’（我想解决这个问题。）],
    [b.], [#ig("O=>the", "Kostas=>Kostas", "theli=>want.prs.3sg", "na=>prt", "odhiji=>drive.prs.3sg") ‘Kostas wants (her/him) to drive.’（Kostas 想（让她/他）开车。）],
  )
]

在 (41a) 中，控制动词和嵌入动词都是限定第一人称单数，尽管它们指同一主语。由此推出，如果两个动词都是第三人称单数，如 (41b)，它们既可以同指（Kostas 想自己开车），也可以有不同所指（Kostas 想让别人开车）。

在韩语例 (42)（Lee 2009: 112）中可以看到类似的歧义：

#ex(42)[
  \_韩语\_
  #v(0.15em)
  #grid(columns: (auto,)*3, column-gutter: 0.4em, row-gutter: 0.04em, align: (left + bottom, left + top),
    [Mina-ke], [hakkyo-ey], [ka-nun],
    [M.-nom], [school-loc], [go-adn],
    [kes-ul], [para-yess-ta], [Wujin-to],
    [thing-acc], [want-pst-decl], [W.-also],
    [kuli-ha-yess-ta], [], [],
    [so-do-pst-decl], [], [],
  )
  ‘Mina wanted to go to school and so did Wujin.’（Mina 想去上学，Wujin 也是如此。）
]

这既可以表示 Mina 想去上学、Wujin 自己也想去上学，也可以表示 Wujin 也想让 Mina 去上学。

在所有这些语言中，嵌入谓词的时态或语气都有限制，限于篇幅我们在此不深入。然而，一般原则是清楚的：显性句法并不与语义要素一一对应，因此要么通过使用功能中心语、空中心语和句法移位使句法在语义上更透明，要么保持配置句法不变，把负担转移到其他层级。f-结构和 s-结构的使用显然走的是后一条路线；一般讨论见 Sells (2007) 和 Polinsky (2013)。

跨语言的另一个差异涉及 pro 成分的实现。虽然通常把它视为一个隐性范畴，但 Satik (2021) 论证说，在尼日尔—刚果语系埃维语（Ewe）的安洛方言（Anlo）中，(43)（= 他的 (5a)）例子里的代词 yè 表现出显性 pro 的特性（他的注释中的 pot 表示“潜在”potential）：

#ex(43)[
  \_埃维语（安洛方言）\_
  #v(0.15em)
  #grid(columns: (auto,)*4, column-gutter: 0.4em, row-gutter: 0.04em, align: (left + bottom, left + top),
    [Agbei], [dzagbagba/ŋlobe/dzina/vɔvɔm/wosusu/dzi/susum], [be], [yè#sub[i]-a],
    [Agbei], [try/forget/want/afraid/decide/like/intend], [c], [yè-pot],
    [dzo], [], [], [],
    [leave], [], [], [],
  )
  ‘Agbei tried/forgot/wanted/is afraid/decided/likes/intends pro#sub[i] to leave.’
]

Satik 接着对安洛方言数据发展了一个受最简方案启发的分析，我们在此不讨论。对我们而言，只需指出，正如他也论证的，存在带显性 pro 的语言，这有助于否证第 2 节末尾提到的控制移位分析，因为移位总会留下空语迹而不是显性语迹。这一结论因如下语言而得到加强：在预期的 pro 位置上出现的是完整 NP，如 Polinsky & Potsdam (2006) 引用的萨波特克语（Zapotec）例 (44)，他们称之为拷贝控制（copy control）（= 他们的 (22a)）：

#ex(44)[
  \_萨波特克语\_
  #v(0.15em)
  #ig("rcààa’z=>hab-want", "Gye’eihlly=>Mike", "g-auh=>irr-eat", "(Gye’eihlly)=>Mike", "bxaady=>grasshopper")
  ‘Mike wants to eat grasshopper.’（Mike 想吃蚱蜢。）
]

他们进一步指出，虽然完整 NP 是可选的，但控制小句中的代词主语会强制决定被控制小句中一个显性匹配代词，因此类似于 (43) 中的安洛方言例子。

还有一种交替类型见于葡萄牙语及其他若干罗曼语变体中光杆不定式与屈折不定式的对比。例如，考虑 (45) 中的例子：#footnote[需要注意的是，本节中的例子取自欧洲葡萄牙语（EP），因为巴西葡萄牙语及其他变体在这些构式上表现出显著差异（Madeira & Fiéis 2020）。关系密切的加利西亚语中也有与 EP 类似的模式（Sheehan et al. 2020）。]

#ex(45)[
  \_欧洲葡萄牙语\_
  #v(0.15em)
  #grid(columns: (1.45em, 1fr), column-gutter: 0.35em, row-gutter: 0.35em, align: (left + top, left + top),
    [a.], [#ig("Serà=>be.fut.3sg", "dificil=>difficult", "(eles)=>they", "aprovar-em=>approve-inf.3pl", "a=>the", "proposta=>proposal") ‘It will be difficult for them to approve the proposal.’（他们批准这项提案将有困难。）],
    [b.], [#ig("Eu=>I", "lamento=>regret.prs.1sg", "(eles)=>they", "terem=>have.inf.3pl", "trabalhado=>work.pst.ptcp", "pouco=>little") ‘I regret that they have worked very little; lit. them to have worked.’（我真遗憾他们干得很少；直译：他们工作了很少。）],
  )
]

在 (45a) 中，嵌入的不定式补足语 aprovarem 带有第三人称复数后缀，如 (45b) 中的完成体助动词 terem 一样。同一后缀也出现在 (46b) 提升语境中的限定形式 parecem ‘他们似乎’ 上，但在那个语境中不能加到嵌入的不定式上，因此 (46c) 不合语法。

#ex(46)[
  \_欧洲葡萄牙语\_
  #v(0.15em)
  #grid(columns: (1.45em, 1fr), column-gutter: 0.35em, row-gutter: 0.4em, align: (left + top, left + top),
    [a.], [#ig("parece=>seem.prs.3sg", "que=>c", "os=>the", "organizadores=>organizer.pl", "adiaram=>postpone.pst.3pl", "o=>the", "congresso=>conference") ‘It seems that the organizers have postponed the conference.’（似乎组织者们推迟了会议。）],
    [b.], [#ig("Os=>the", "organizadores=>organizer.pl", "parecem=>seem.prs.3pl", "ter=>have.inf", "adiado=>postpone.pst.ptcp", "o=>the", "congresso=>conference") ‘The organizers seem to have postponed the conference.’（组织者们似乎推迟了会议。）],
    [c.], [#ig("*Os=>the", "organizadores=>organizer.pl", "parecem=>seem.prs.3pl", "terem=>have.inf.3pl", "adiado=>postpone.pst.ptcp", "o=>the", "congresso=>conference")],
  )
]

在控制动词中，我们发现穷尽控制与部分控制之间存在显著差异（例子取自 Madeira & Fiéis 2020: 429）：

#ex(47)[
  \_欧洲葡萄牙语\_
  #v(0.15em)
  #grid(columns: (1.45em, 1fr), column-gutter: 0.35em, row-gutter: 0.25em, align: (left + top, left + top),
    [a.], [#ig("Prefer-ias=>prefer-ind.ipfv.2sg", "chegar(*es)=>arrive.inf (*2sg)", "a=>on", "tempo=>time") ‘You would prefer to arrive on time.’（你会宁愿准时到达。）],
    [b.], [#ig("O=>the", "João=>J.", "prefer-ia=>prefer-ind.ipfv.3sg", "reunir(%em)-se=>meet(%3pl)-recp", "mais=>more", "tarde=>late") ‘João would prefer to meet later.’（João 会宁愿晚点见面。）],
  )
]

在穷尽控制例 (47a) 中，不定式上的屈折不被允许，正如 (46c) 中的提升一样。另一方面，在 (47b) 中，记号 % 意味着母语者的判断存在显著比例差异，这一结论得到 Sheehan (2018a,b) 所呈现的更详细统计证据的证实。在这方面，它们与意大利语 PC 例 (39b) 中附着词爬升所注意到的说话者间差异相平行。这种程度的社会—语用变异反过来似乎支持 Haug 的控制连续统概念：从纯句法经过语义到话语，而不是试图用格和一致这类核心句法概念来解释差异。

到目前为止，本节考察的所有语言都具有限定性以及相关时态、语气、人称范畴的形态实现这一特性。然而，汉语普通话以及汉藏语系语言总体上并不表现出这样的形态，因而以另一种方式质疑限定性标准的相关性（关于讨论及相关文献的便利综述，见 Grano 2015: 第 6 章）。在他基于 LFG 对这一问题及相关问题的讨论中，Lam (2022) 的分析建立在以下对比之上：表示“尝试”的 shefa 带 xcomp，而部分控制动词 dasuan ‘打算’ 带 comp，且前者以 VP 为补足语，后者以 IP 为补足语。

#sec[逆向控制/提升与包含关系]

正如我们已经看到的，LFG 对控制与提升构式的处理依赖于形如 (↑ SUBJ) = (↑ XCOMP SUBJ) 的 f-结构陈述；这些陈述意味着功能角色的内容相等，但在支配关系上不对称，因为题元论元必然出现在更高的小句中。即使线性顺序不同也是如此，例如匈牙利语例 (40b) 和 (40d) 中 akar ‘want’ 位于其不定式补足语之后而非之前。然而，像 (48) 这样来自北高加索语言阿迪格语（Adyghe）的例子显示出不同的模式，其中题元论元可以位于嵌入小句中（Potsdam & Polinsky 2012: (1), (2)；在他们的记法中，删除线表示删除）：

#ex(48)[
  \_阿迪格语\_
  #v(0.15em)
  #grid(columns: (1.45em, 1fr), column-gutter: 0.35em, row-gutter: 0.3em, align: (left + top, left + top),
    [a.], [#grid(columns: (auto,) * 7, column-gutter: 0.4em, row-gutter: 0.04em, align: (left + bottom, left + top),
      [#strike[axe-r]], [\[] , [axe-me], [se], [saš’e-new], [\]], [∅-feže-ʁ-ex],
      [3pl-abs], [], [3pl-erg], [1sg.abs], [lead-inf], [], [3abs-begin-pst-3pl.abs],
    ) ‘They began to lead me.’（他们开始带领我。）],
    [b.], [#grid(columns: (auto,) * 7, column-gutter: 0.4em, row-gutter: 0.04em, align: (left + bottom, left + top),
      [axe-r], [\[] , [#strike[axe-me]], [#strike[se]], [saš’e-new], [\]], [∅-feže-ʁ-ex],
      [3pl-abs], [], [3pl-erg], [1sg.abs], [lead-inf], [], [3abs-begin-pst-3pl.abs],
    )],
  )
]

在 (48b) 中，动词 feže ‘开始’ 有一个显性的绝对格主语，同时嵌入不定式 saš’enew ‘带领’ 的主语未实现；而在 (48a) 中，显性成分是 axe-me，带有适合 ‘带领’ 主语的作格后缀。(48) 中的例子展示了顺向提升与逆向提升之间的自由交替。与此同时，正如 Perlmutter (1970) 在一篇经典论文中所证明的，表示“开始”的动词可以在提升用法与控制用法之间变化。带“开始”的逆向控制的实例见于马尔加什语例 (49a)。这里的差异既在于题元角色——Rabe 既是主动的开始者，也是主动的驾驶者——也在于马尔加什语中顺向版本 (49b) 不合语法。

#ex(49)[
  \_马尔加什语\_
  #v(0.15em)
  #grid(columns: (1.45em, 1fr), column-gutter: 0.35em, row-gutter: 0.35em, align: (left + top, left + top),
    [a.], [#grid(columns: (auto,) * 7, column-gutter: 0.4em, row-gutter: 0.04em, align: (left + bottom, left + top),
      [m-an-omboka], [\[] , [m-i-tondra], [ny], [fiara], [Rabe], [\]],
      [prs-act-begin], [], [prs-act-drive], [the], [car], [Rabe], [],
    ) ‘Rabe is beginning to drive the car.’（Rabe 开始开车。）],
    [b.], [#grid(columns: (auto,) * 7, column-gutter: 0.4em, row-gutter: 0.04em, align: (left + bottom, left + top),
      [\*m-an-omboka], [Rabe], [\[] , [m-i-tondra], [ny], [fiara], [\]],
      [prs-act-begin], [Rabe], [], [prs-act-drive], [the], [car], [],
    )],
  )
]

这里只有逆向控制选项可行；Sells (2006) 提出，这一特性可以通过引入标注为 ⊑ 的包含关系（subsumption）来模拟，它意味着信息从控制者流向被控制者的方向性，但不涉及层级预期。于是，阿迪格语和马尔加什语中“开始”动词的差异可以表示如 (50)：

#ex(50)[
  #grid(columns: (auto, 1fr), column-gutter: 0.9em, row-gutter: 0.25em, align: (left + top, left + top),
    [a.], [阿迪格语：feže \ (↑ SUBJ) ⊑ (↑ XCOMP SUBJ) (↑ XCOMP SUBJ) ⊑ (↑ SUBJ)],
    [b.], [马尔加什语：omboka \ (↑ XCOMP SUBJ) ⊑ (↑ SUBJ)],
  )
]

这类跨语言差异属于一个更大的类型学分布。表 3 改编自 Polinsky & Potsdam (2002: 278)，展示了迄今已证实的表示“开始”的动词的各种模式；这类动词属于具有体貌意义的大类，而体貌意义似乎是这里的一个关键因素。

包含关系概念及其与逆向控制和提升的关系可追溯到 Zaenen & Kaplan (2002)，他们提出一条普遍原则：提升动词涉及等式关系 (↑ SUBJ) = (↑ XCOMP SUBJ)，而控制/equi 动词具有包含关系 (↑ SUBJ) ⊑ (↑ XCOMP SUBJ)。Sells (2006) 更进一步，提议全面用包含关系取代等式。然而，这场争论尚未解决，部分原因是如我们所看到的，有理由支持把控制看作涉及 comp 而非 xcomp；部分原因是其他人——尤其是 LFG 内部的 Arka (2014)——论证说两种机制可以在同一语言中同时起作用。

#tableblock(3, [带“开始”的逆向控制的类型学], table(
  columns: (auto, auto, auto, auto),
  inset: 4pt,
  align: (left + horizon, center + horizon, center + horizon, center + horizon),
  stroke: none,
  table.hline(stroke: 0.8pt),
  table.hline(stroke: 0.8pt),
  [], th([逆向控制]), th([体貌性]), th([提升/控制\ 歧义]),
  table.hline(stroke: 0.5pt),
  tc([Tsez（纳赫—达吉斯坦语族）]), tc([是]), tc([是]), tc([是]),
  tc([Malagasy（南岛语系）]), tc([是]), tc([是]), tc([否]),
  tc([Tsaxur（纳赫—达吉斯坦语族）]), tc([是]), tc([是]), tc([否]),
  tc([英语]), tc([否]), tc([是]), tc([是]),
  table.hline(stroke: 0.8pt),
  table.hline(stroke: 0.8pt),
))

Polinsky & Potsdam (2006) 以及 Polinsky (2013) 再次论证说，逆向提升/控制支持移位分析，特别是拷贝—删除版本，跨语言差异取决于删除的是原拷贝还是移位后的拷贝；但如上文所指出的，这一分析在拷贝控制构式上遇到问题。与此同时，Polinsky (2013) 针对 Sells 和包含关系提出两个疑问：(a) 是否存在过度生成的风险？(b) 它如何与其他特性如词序和中心语位置相联系？

关于后一点，Haug (2011, 2017) 把逆向控制的讨论扩展到附加小句，如古希腊语例 (51)（= Haug 2011 的例 (15)）：

#ex(51)[
  \_古希腊语\_
  #v(0.15em)
  #grid(columns: (auto,) * 7, column-gutter: 0.4em, row-gutter: 0.04em, align: (left + bottom, left + top),
    [egertheis], [de], [Iôsêph], [apo], [tou], [hupnou], [epoiêsen...],
    [wake.pfv.ptcp.nom], [but], [Joseph.nom], [from], [def.gen], [dream.gen], [do.pst.pfv.3sg],
  )
  ‘When he woke up from the dream, Joseph did...’（当他从梦中醒来时，约瑟夫做了……）
]

在这里，epoiêsen ‘做了’ 的主语实现于附着的分词小句中，该小句在线性上先于主句，但在结构上从属于主句。因此，正如 Haug 所指出的，也许更好的叫法是“向上”控制；但无论哪种叫法，我们都有某种与前面逆向补足语控制例子中所见模式平行的现象。然而，正如他接着展示的，这里适当的分析涉及功能等价和线性居先，而不是包含关系；这一结论提示，包含关系作为一种操作，如果确实需要的话，应限制在补足语控制和提升的语境中——正如 (48) 和 (49) 这类例子所示，在这些语境中线性化不可能是答案。

#sec[名词性控制与提升]

另一种逻辑可能性是，控制成分为名词而非动词。这一点在所谓“美人鱼构式”（Mermaid Construction, MC，沿用 Tsunoda 2020 的叫法）的结构中尤为明显，如日语例 (52) 和 (53) 所示：

#ex(52)[
  \_日语\_
  #v(0.15em)
  #ig("Hanako=ga=>Hanako=nom", "Igirisu=ni=>UK=dat", "ik-u=>go-npst.adn", "ki=da=>feeling=cop.npst.decl")
  ‘Hanako intends to go to the UK.’（直译：‘Hanako 有去英国的感觉’或‘这是 Hanako 去英国的感觉’）
]

#ex(53)[
  \_日语\_
  #v(0.15em)
  #ig("Hanako=ga=>Hanako=nom", "Igirisu=ni=>UK=dat", "ik-u=>go-npst.adn", "yotei=da=>plan=cop.npst.decl")
  ‘Hanako is going to the UK.’（直译：‘Hanako 是去英国的计划’或‘这是 Hanako 去英国的计划’）
]

“美人鱼”这一标签反映出这些是混合构式，涉及一个完整名词 ki ‘感觉’ 和 yotei ‘计划’，以及一个相关的附着词系词 da ‘是’；二者合起来支配一个从属的名词化动词 ik- ‘去’，并翻译为情态或体貌标记。Tsunoda (2020) 把这些例子分析为单小句，把序列 iku kida 和 iku yotei 当作复合谓词。然而，Taguchi (2022) 论证说，所讨论的结构是双小句的，因此允许两个谓词各自独立否定并带副词：

#ex(54)[
  \_日语\_
  #v(0.15em)
  #grid(columns: (auto,) * 8, column-gutter: 0.4em, row-gutter: 0.04em, align: (left + bottom, left + top),
    [Kinoo], [Hanako=ga], [\[] , [asita], [Igirisu=ni], [ik-u], [\]], [yotei=datta],
    [yesterday], [Hanako=nom], [], [tomorrow], [UK=dat], [go-npst.adn], [], [plan=cop.pst.decl],
  )
  ‘Yesterday Hanako planned to go to the UK tomorrow.’（昨天 Hanako 计划明天去英国。）
]

#ex(55)[
  \_日语\_
  #v(0.15em)
  #grid(columns: (auto,) * 6, column-gutter: 0.4em, row-gutter: 0.04em, align: (left + bottom, left + top),
    [Hanako=ga], [\[] , [Igirisu=ni], [ik-anai], [\]], [yotei=dewanai],
    [Hanako=nom], [], [UK=dat], [go-neg.npst.adn], [], [plan=neg.cop.pst.decl],
  )
  ‘Hanako did not plan not to go to the UK.’（Hanako 没有计划不去英国。）
]

因此，他提出如下词条，其中 ki 涉及照应控制，而 yotei 被分析为带功能控制的提升动词：

#ex(56)[
  #grid(columns: (1.45em, 1fr), column-gutter: 0.35em, row-gutter: 0.35em, align: (left + top, left + top),
    [a.], [#lexentry([ki], [N], [(↑ PRED) = ‘ki〈SUBJ,COMP〉’], [(↑ COMP SUBJ PRED) = ‘pro’])],
    [b.], [#lexentry([yotei], [N], [(↑ PRED) = ‘yotei〈XCOMP〉SUBJ’], [(↑ SUBJ) = (↑ XCOMP SUBJ)])],
  )
]

MC 的例子见于范围广泛的语言——据 Tsunoda (2020: 1)，亚洲有二十六种、非洲有一种；Taguchi 又补充了苏格兰盖尔语、鞑靼语和俄语的平行例子。这里不是详细比较它们的地方；很可能即便 Taguchi 是对的、单小句分析对日语不成立，这却是其他语言中该构式的正确解释。因此，这些数据更普遍地展示的是提升/控制构式与复合谓词之间模糊的边界，以及前者随着时间可能发展为后者的可能性（见 Butt 2014、Booth & Butt 2023 [本卷] 以及下文第 13 节的讨论）。

#sec[拷贝提升、控制与复指]

除了广泛讨论的带不定式补足语的例子之外，英语动词 seem 还允许 (57) 中可见的模式：其中 be sick 的主语似乎已被提升，并在补足语小句中被代词 he 替换。

#ex(57)[
  Alfred seems like/as if he’s sick.
]

这类结构被称为“拷贝提升”（copy raising），其中代词被视为“复指成分”（resumptive）（Asudeh & Toivonen 2007, 2012; Asudeh 2012）。特别是后一著作展示了如何通过引入资源逻辑和 Glue 语义自然地解释这一构式，并提供了类似结构的跨语言证据。正如 Asudeh (2012: 第 12 章) 所示，拷贝提升的可用性由词汇决定；它见于 seem 和 appear，但例如不见于 tend：

#ex(58)[
  \*Alfred tends like he won.
]

因此，相关词项将通过局部拷贝名（如 (59)）以及通常的开放功能来获得词汇规定，以连接主句主语和嵌入谓词 like 的主语：

#ex(59)[
  #lexentry([seem], [V],
    [(↑ SUBJ)#sub[σ] = (%copy#sub[σ] antecedent)],
    [(↑ SUBJ) = (↑ XCOMP SUBJ)])
]

#ex(60)[
  #lexentry([like], [P], [(↑ PRED) = ‘like〈COMP〉’])
]

like 的 f-结构需要包含 comp 功能，以处理 like 后面的小句是限定小句这一事实。更有争议的是它的范畴地位：有人主张它是补足语化成分，但 Asudeh 选择更传统的假设，认为它是介词。后者更有道理，因为它也可以带简单 NP，如 Alfred looks like his sister。这一解决方案还可以透明地分析 (55) 中的 as if 变体：as 是与 like 平行的 P，而 if 是嵌入 comp 的 c 中心语。#footnote[Gisborne (2010: 第 7 章) 也主张把 like 当作介词，尽管那是在对整个构式作另一种词语法（Word Grammar）分析的背景下。相比之下，Landau (2011) 选择基于派生的分析，把 like 当作补足语化成分。]

介词分析得到 Camilleri (2018) 在 LFG 框架内对马耳他语平行构式分析的支持，如 (61)（= 她的例 (32)）：

#ex(61)[
  \_马耳他语\_
  #v(0.15em)
  #ig("qis-ha=>as.though-3f.sg.acc", "bħal(likieku)=>as.if", "ta-w-ha=>give.3pfv-pl-3f.sg.acc", "xebgħa=>smacking")
  ‘She’s as though they gave her a smacking.’（她就像他们打了她一巴掌似的。）
]

我们这里看到的是一个带空系词的拷贝提升构式（比较上文 (7) 的马耳他语数据），其中可选成分 likieku 确实是一个反事实补足语化成分，但关键在于它只能作为介词 bħal ‘像’ 的补足语出现在这个构式中。

尽管这里的篇幅只允许我们考察这一构式的一些核心例子，但这已足以表明这类数据对于分析语义、句法与词库之间关系的重要性。进一步的问题涉及这些例子与 (62) 中例子之间的关系：

#ex(62)[
  #grid(columns: (1.45em, 1fr), column-gutter: 0.35em, row-gutter: 0.24em, align: (left + top, left + top),
    [a.], [Alfred seems like Thora hurt him.],
    [b.], [Alfred seems like Thora’s hurt.],
    [c.], [Alfred sounds/looks like he enjoyed the party.],
  )
]

在 (62a) 中，同指论元是宾语而不是主语；在 (62b) 中没有显性的同指成分，而只是从语境可推知 Alfred 和 Thora 以某种方式相关联。这样的假设清楚表明了说话者得出其结论的路径，因此这类词项被冠以“知觉相似动词”（perceptual resemblance verb, PRV）的标签。（与此相关，也请比较下文第 12 节的例 (67b)。）虽然 Asudeh (2012: 351–356) 展示了如何捕捉 (62) 这类例子及其相关的方言变异，Toivonen (2021) 则是对 PRV 及其在英语和瑞典语之间变异情况的探索。

这种带提升动词的构式在控制动词领域也有其对应物，正如我们在 (44) 中所谓“拷贝控制”构式处所见：在那里，反复作为嵌入限定小句中代词出现的是题元控制者。

#sec[提升与控制的语义]

虽然 LFG 内部和外部的大量文献都试图用句法（即 f-结构和/或 c-结构）术语来解释控制与提升效应，但有一条重要的工作路线论证说，这一现象本质上是语义的（关于英语，见 Jackendoff & Culicover 2003、Culicover & Jackendoff 2006 及其中的参考文献、Duffley 2014；关于日语，可比较 Akuzawa & Kubota 2020）。用 Culicover & Jackendoff (2006: 152) 的话说：“控制应从句法手中拿走，交给语义。”事实上，这些争论可以分解为两个虽不无联系但彼此独立的问题。第一个问题涉及支配谓词的语义，这些谓词可以根据其谓词的语义内容——从而与其相关的题元角色——划分为一系列词汇次类。例如，Akuzawa & Kubota (2020) 在处理日语控制时区分了以下类别：

#ex(63)[
  #grid(columns: (auto, 1fr), column-gutter: 0.8em, row-gutter: 0.22em, align: (left + top, left + top),
    [态度类（attitudinal）], [例如 try, decide],
    [承诺类（commissive）], [例如 declare],
    [指令类（directive）], [例如 order],
    [蕴涵类（implicative）], [例如 succeed],
    [事实类（factive）], [例如 regret],
  )
]

这样一份清单显然并不穷尽，但它在很大程度上能够预测不同类别词项所出现的结构类型和论元类型。这与 Culicover & Jackendoff 的思维方式以及下文讨论的 Landau 近期工作非常一致。话虽如此，事实仍然是：提升和控制表现出显性的句法模式，需要加以解释。引人注目的是，Culicover & Jackendoff 以“更简句法”之名部署的模型，关键性地使用了语法关系（他们的记法为 GR）而非范畴结构，其方式与 f-结构的作用惊人地相似。相比之下，像角色与指称语法（Role and Reference Grammar）这样的模型则直接根据题元角色来处理提升和控制，而不通过语法功能中介（见 Bentley & Vincent 2023 [本卷]）。在 LFG 内部，意义的作用——更确切地说，论元结构与 f-结构之间的关系——由词汇映射理论处理（见 Findlay et al. 2023 [本卷] 的章节），以及语义定义的模板（Dalrymple et al. 2019: 230–237）。

另一个问题涉及应赋予补足语的语义类别：它应被当作一个命题（如 Dalrymple 2001）还是一个谓词（如 Asudeh 2005 所建议）？命题/谓词之争在其他框架中也会出现。例如，Pearson (2016) 反对 Landau 的看法，主张属性解释，并在 Landau (2021) 中将其与附加语控制的对比联系起来使用。我们将在第 11 节和第 12 节再回到这一问题。

#sec[述谓与言者锚定]

Landau (2015) 对这场争论作出了实质性贡献，提出他所谓的“两层”控制理论，更确切地说是对 OC 的二分；NOC 不在这一图景之内。一方面，存在言者锚定（logophoric anchoring），其中控制谓词被标为“态度类”。#footnote[logophoricity 的概念可追溯到 Hagège (1974)，特指那些根据先行语是否为说话者而区分两套代词的语言。Sells (1987) 用 Kamp 的话语表征结构给出了早期形式化。Landau 对该术语的使用更为宽泛，但共享了回指说话者这一核心观念。]这与述谓锚定（predicative anchoring）形成对比，后者适用于非态度动词。这两类又可以进一步划分为次类：

#ex(64)[
  #grid(columns: (auto, 1fr), column-gutter: 0.6em, row-gutter: 0.22em, align: (left + top, left + top),
    [a.], [态度类：愿望、命题、疑问、事实，例如 want, refuse, agree, ask, pretend, plan, imagine 等。],
    [b.], [非态度类：情态、体貌、评价、蕴涵，例如 dare, see, remember 等。],
  )
]

在这一区分的基础上，Landau (2015: 20) 陈述了如下概括：

#ex(65)[
  非态度补足语强制要求穷尽控制（EC），态度补足语允许部分控制（PC）。
]

这又通过他所谓的“指称属性的投射”（定义述谓控制）与“命题投射”（定义言者锚定控制）之间的语义区分来落实。命题投射在包含属性投射的层级之上还涉及额外一层句法结构，因此是“两层的”。他在表 4 中列出了两类控制的特性，并在表 5 中总结了二者之间的经验对比。

#tableblock(4, [控制构式的特性（Landau 2015: 83）], table(
  columns: (auto, auto, auto),
  inset: 4pt,
  align: (left + horizon, center + horizon, center + horizon),
  stroke: none,
  table.hline(stroke: 0.8pt),
  table.hline(stroke: 0.8pt),
  [], th([述谓控制]), th([言者锚定控制]),
  table.hline(stroke: 0.5pt),
  tc([补足语的语义类型]), tc([〈d,〈e,〈s,t〉〉〉]), tc([〈〈e,〈κ,e〉〉,〈κ,t〉〉]),
  table.hline(stroke: 0.3pt),
  tc([补足语的中心语]), tc([及物 #box[$ "Fin"_("[uD]") $]]), tc([及物 #box[$ C_("[uD]") $]]),
  table.hline(stroke: 0.3pt),
  tc([控制与一致通过以下方式建立：]), tc([述谓]), tc([述谓\ + 变量约束]),
  table.hline(stroke: 0.8pt),
  table.hline(stroke: 0.8pt),
))

Landau (2015: 85) 的示意图复刻为图 1，展示了他对两类控制之间关系的构想。由此产生两个问题：我们是否需要这一区分？如果不需要，它旨在处理的问题如何能在像 LFG 这样的框架内容纳？第一个问题的答案很可能是不需要；第二个问题的答案是：它们已经被容纳了！正如我们已经指出的，Reed (2020) 讨论了对两层论的反对意见，将其与单层路径相对照，并在此联系中引用了 Haug (2014)。她接着发展了自己基于范畴的句法分析，但我们再次看到，与 LFG 核心的功能定义相比——特别是当它们与 Glue 型语义结合时——详细阐述句法配置是一种替代性的、较不经济的分析策略。

#figblock(1, [Landau (2015) 的两类控制（其图 6.1）], [
  #align(center)[
    #canvas(length: 1cm, {
      let bx(x, y, w, h, body) = {
        draw.rect((x - w / 2, y - h / 2), (x + w / 2, y + h / 2), stroke: 0.55pt + luma(35), fill: white)
        draw.content((x, y), align(center + horizon, body))
      }
      let ar(a, b) = draw.line(a, b, mark: (end: ">", fill: luma(20), scale: 0.5), stroke: 0.55pt + luma(35))
      bx(0, 5.0, 3.5, 0.68, [补足语小句])
      bx(-2.55, 3.35, 3.7, 0.9, [非态度补足语\ （OC）])
      bx(2.45, 3.35, 3.5, 0.9, [态度补足语\ （OC）])
      bx(0, 1.85, 3.2, 0.68, [附加语小句])
      bx(-2.55, 0.25, 3.7, 0.9, [右缘附加语\ （OC）])
      bx(2.45, 0.25, 3.5, 0.9, [左缘附加语\ （NOC）])
      bx(2.45, -1.35, 3.5, 0.9, [主语小句\ （NOC）])
      ar((-1.15, 4.66), (-2.1, 3.82))
      ar((1.15, 4.66), (2.0, 3.82))
      ar((-0.85, 1.51), (-2.1, 0.72))
      ar((0.85, 1.51), (2.0, 0.72))
      // 左侧大括号（述谓控制）
      let lx = -4.75
      draw.line((lx + 0.15, 4.55), (lx, 4.5), stroke: 0.6pt + luma(30))
      draw.line((lx, 4.5), (lx, 2.3), stroke: 0.6pt + luma(30))
      draw.line((lx, 2.3), (lx - 0.14, 2.15), stroke: 0.6pt + luma(30))
      draw.line((lx - 0.14, 2.15), (lx, 2.0), stroke: 0.6pt + luma(30))
      draw.line((lx, 2.0), (lx, -0.1), stroke: 0.6pt + luma(30))
      draw.line((lx, -0.1), (lx + 0.15, -0.15), stroke: 0.6pt + luma(30))
      draw.content((-5.55, 2.2), align(center)[述谓\ 控制])
      // 右侧大括号（言者锚定控制）
      let rx = 4.65
      draw.line((rx - 0.15, 4.55), (rx, 4.5), stroke: 0.6pt + luma(30))
      draw.line((rx, 4.5), (rx, -0.5), stroke: 0.6pt + luma(30))
      draw.line((rx, -0.5), (rx + 0.14, -0.7), stroke: 0.6pt + luma(30))
      draw.line((rx + 0.14, -0.7), (rx, -0.9), stroke: 0.6pt + luma(30))
      draw.line((rx, -0.9), (rx, -1.75), stroke: 0.6pt + luma(30))
      draw.line((rx, -1.75), (rx - 0.15, -1.8), stroke: 0.6pt + luma(30))
      draw.content((5.65, 1.4), align(center)[言者锚定\ 控制])
    })
  ]
])

#tableblock(5, [控制构式的经验诊断（Landau 2015: 65）], table(
  columns: (auto, auto, auto),
  inset: 4pt,
  align: (left + horizon, center + horizon, center + horizon),
  stroke: none,
  table.hline(stroke: 0.8pt),
  table.hline(stroke: 0.8pt),
  [], th([述谓控制]), th([言者锚定控制]),
  table.hline(stroke: 0.5pt),
  tc([屈折补足语]), tc([✓]), tc([\*]),
  tc([[−人类] PRO]), tc([✓]), tc([\*]),
  tc([隐性控制]), tc([\*]), tc([✓]),
  tc([控制转移]), tc([\*]), tc([✓]),
  tc([部分控制]), tc([\*]), tc([✓]),
  tc([分裂控制]), tc([\*]), tc([✓]),
  table.hline(stroke: 0.8pt),
  table.hline(stroke: 0.8pt),
))

#sec[附加语控制]

在标准文献中，附加语控制——如 (5) 所示，为方便起见这里重复为 (66)——与其他类型的控制相比受到的关注相对较少：

#ex(66)[
  #grid(columns: (1.45em, 1fr), column-gutter: 0.35em, row-gutter: 0.24em, align: (left + top, left + top),
    [a.], [Glad to be home again, Sally waved to her neighbours in the garden.],
    [b.], [Bill called a plumber to fix the drain.],
    [c.], [Sally came across Bill in the garden crying his eyes out.],
  )
]

然而，近来出现了一些重要贡献，为该现象的建模方式提供了有趣的对比。例如，Green (2019) 扩展了移位分析，并对 Landau (2021) 现在发展的路径的早期版本提出挑战，后者建立在前一节讨论的两层模型之上。Donaldson (2021a) 发展的 LFG 分析采取了类似的论证路线，但 Donaldson (2021b) 对其作了修正。

考虑 Donaldson (2021b) 开头引用的那对例子：

#ex(67)[
  #grid(columns: (1.45em, 1fr), column-gutter: 0.35em, row-gutter: 0.35em, align: (left + top, left + top),
    [a.], [Watching him, Thrasher realized that something in his appearance didn’t ring true. (Green 1956: *The Last Angry Man*)],
    [b.], [Watching him, it seemed as if a fibre, very thin but pure, of the enormous energy of the world had been thrust into his frail and diminutive body. (Woolf 1942: *The Death of the Moth*)],
  )
]

在 (67a) 中，watching him 的缺省主语由主句主语提供。相比之下，his appearance 中的 his 在语用上被解释为指称与 him 所指的是同一个个体。如果把 appearance 换成 memory，his 的自然先行语就会是 Thrasher。类似地，在 (67b) 中，正是语境引导读者把 him 和 his body 联系起来。然而，也正是语境决定了 watching him 的缺省主语，因为主句中没有任何论元可以填补这一角色。简言之，对于 (67b) 这类结构需要对缺省论元作句外解释这一点没有争议；换言之，这是任意照应控制，因而属于上文 Haug 表 1 中最右边的框。

然而，对于像 (67a) 这样的例子，人们提出了不同的分析。Donaldson (2021a) 沿袭 LFG 内部可追溯到 Mohanan (1983) 的分析路线，论证说，缺省论元与主句主语之间在解释上的严格联系，最好当作功能控制的实例来处理，它提供与开放 xadj 小句的联系。然而，Donaldson (2021b) 指出，功能控制分析不能推广到像 (68) 这样带嵌入式动名词的例子；但尽管如此，这两类结构在其他方面模式相似，如 (69) 所示。

#ex(68)[
  After a year of complaining, Bill finally left his job.
]

#ex(69)[
  #grid(columns: (1.45em, 1fr), column-gutter: 0.35em, row-gutter: 0.24em, align: (left + top, left + top),
    [a.], [After three days of preparing himself/\*herself, Bill spoke to Sue.],
    [b.], [While preparing himself/\*herself, Bill helped Sue.],
  )
]

因此，他为两者提出了强制照应控制分析。那么，我们如何在附加语中区分强制性照应控制与任意照应控制呢？

附加语控制横跨 OC 与 NOC 的对立，这促使 Landau (2021: 21) 提出如下标准：

#ex(70)[
  #grid(columns: (1.45em, 1fr), column-gutter: 0.35em, row-gutter: 0.24em, align: (left + top, left + top),
    [a.], [局部性：OC 控制者必须是直接支配该附加语的小句的论元。],
    [b.], [人类性：NOC 中的 pro 必须是 [+人类]，而 OC 中的 pro 不必如此。],
  )
]

另一个问题涉及附加语小句的位置。从图 1 可以清楚看出，Landau 认为他的两层理论适用于两者，并区分了右缘附加语（涉及 OC，是述谓性的）和左缘附加语（涉及 NOC，是言者锚定性的）（可比较 Williams 1992 早先关于言者锚定性和附加语控制的讨论）。因此，按照 (70b) 的原则，左缘附加语将被解释为适用于一个人类论元。这一结论似乎得到 Donaldson (2021b) 所引 (71) 中例子的支持：

#ex(71)[
  #grid(columns: (1.45em, 1fr), column-gutter: 0.35em, row-gutter: 0.24em, align: (left + top, left + top),
    [a.], [Being made of stainless steel, rust won’t be an issue. (after Davies 2018)],
    [b.], [\* Rust won’t be an issue, being made of stainless steel.],
    [c.], [The knife resists rusting, being made of stainless steel.],
  )
]

(71a) 可接受，即使句外控制者必然是无生命的；而 (71b) 失败，因为附加语现在位于左缘，因此必须是人，除非它能被解释为 OC 的实例，如 (71c)。

Fischer & Høyem（in preparation, 2022）对 OC 与 NOC 附加语之间的差异提出了另一种解释。他们不诉诸右缘和左缘，而是区分嵌入层级，从而是句法辖域，作为决定因素。OC 限于动词领域内的论元，而表现出 NOC 特性的命题修饰附加语则根据语用因素解释。所有这些分析的共同特性是，它们都涉及一个从句法（无论是关系性定义还是范畴性定义）经过语义到语用的连续统；我们已经不止一次看到，这个连续统最好用 Haug (2013, 2014) 的术语来定义，而不是总是化约为句法配置。Donaldson 引入的一个有趣额外维度是加工（processing）：他援引一条基于心理语言学的原则，用他的话说，“语言使用者一旦发现需要一个控制者，就会立刻猜测一个控制者”（Donaldson 2021b: 100），因此对句首、句中、句末附加语具有不同的后果。这里也与 Haug (2017) 就上文 (51) 这类例子所注意到的线性化效应有相似之处。

#sec[提升与控制的历时演变]

关于提升与控制构式的大部分文献是共时取向的，但也有一些工作研究这些模式如何随时间变化。在本节中，我们将简要考察若干个案研究，以及基于 LFG 的路径对建模这些变化所作的贡献。

我们的第一批例子来自 Barron (1997, 2001) 关于表示“似乎”的动词从知觉动词发展而来的历史研究。其中一个例子是拉丁语 videri，形式上它是动词 videre ‘看见’ 的被动式，但常用于 (72) 中“似乎”的意义，与 (73) 中的字面意义形成对比：

#ex(72)[
  \_拉丁语\_
  #v(0.15em)
  #ig("... ill-orum=>they-gen.pl", "beata=>blessed.nom.f.sg", "mors=>death.nom.f.sg", "vid-et-ur=>see-prs.3sg-pass")
  ‘... their death seems blessed’（……他们的死似乎是幸福的）（Cicero *De amicitia* 23,7）
]

#ex(73)[
  \_拉丁语\_
  #v(0.15em)
  #grid(columns: (auto,) * 5, column-gutter: 0.4em, row-gutter: 0.04em, align: (left + bottom, left + top),
    [ubi], [sol], [etiam], [sex], [mensibus],
    [where], [sun.nom.sg], [even], [six], [month.abl.pl],
    [continuis], [non], [vid-et-ur], [], [],
    [continual.abl.pl], [neg], [see-prs.3sg-pass], [], [],
  )
  ‘where the sun is not seen for six months in a row’（在那里，连续六个月看不到太阳）（Varro *Res rusticae* 1,2,4）
]

(72) 和 (73) 的共同点是感知者论元被抑制，结果感知对象由于主语条件而占据 SUBJ 功能。然而，动词的屈折形态和小句的句法配置保持不变。在拉丁语中，两种用法都在很长的时间跨度内得到证实；但按照语法化的普遍原则——具体意义发展为抽象意义，而非相反——可以合理假设“被看见”的意义比“似乎”的意义更古老。

在 Barron 的第二个例子中，历时序列则毫无疑问：法语 sembler 和意大利语 sembrare 都只表示“似乎”，它们从拉丁语 simulare ‘假装’ 发展而来。在功能和论元结构层面上，变化是平行的。在这种情况下，“假装者”，即感知的致使者已经消失，结果是“被使之显现”的对象接管了主语角色。

上述例子涉及原本在词源上已是动词的成分向提升功能的历史转变；而我们的下一批例子取自 Camilleri & Sadler (2019)，展示同一动词功能如何从属于其他范畴的成分发展而来，这里具体是一个名词 šakl ‘形状、形式’ 和一个介词 zēy ‘像’。例 (74) 展示了“形状”一词的名词用法，带一个从属属格和一个谓语形容词，后者既可以与阳性中心语 šakl 一致，也可以与其阴性领属成分 dærah ‘圆圈’ 一致。（注意这里没有系词，因为这是现在时，如同上文马耳他语例 (7a)。）

#ex(74)[
  \_埃及阿拉伯语\_
  #v(0.15em)
  #ig("šakl=>shape.m.sg", "id-dærah=>def-circle.f.sg", "mdawwar/mdawwar-ah=>round.m.sg/round-f.sg")
  ‘The shape of the circle is round.’（圆圈的形状是圆的。）
]

相比之下，在 (75) 中，šakl 充当提升谓词，以完成体 rigiʕ ‘返回’ 为其补足语：

#ex(75)[
  \_埃及阿拉伯语\_
  #v(0.15em)
  #ig("Morsi=>M.", "šakl-u=>shape-3m.sg.gen", "rigiʕ=>return.pfv.3m.sg")
  ‘Morsi seems to have come back.’（Morsi 似乎已经回来了。）
]

用 LFG 的术语说，这里的历时发展涉及从谓词 ‘šakl〈POSS〉’ 向 ‘šakl〈XCOMP〉SUBJ’ 的转变。

Camilleri & Sadler (2019) 的第二个个案可以从 (76) 和 (77) 这两个来自不同阿尔及利亚阿拉伯语变体的例子的差异中看到，它们取自不同时期进行的研究：

#ex(76)[
  \_赛伊达阿尔及利亚阿拉伯语，1908\_
  #v(0.15em)
  #ig("lābes=>wear.act.ptcp.m.sg", "zēy=>like", "el-mɣāṛba=>def-moroccan.pl")
  ‘He was wearing (i.e. dressed) like Moroccans.’（他穿得像摩洛哥人。）
]

#ex(77)[
  \_吉杰勒阿尔及利亚阿拉伯语，1954\_
  #v(0.15em)
  #ig("zēyu=>like.m.sg.gen", "nsā-na=>forget.pfv.3m.sg-1pl.acc")
  ‘He seems to have forgotten us.’（他似乎已经忘了我们。）
]

在这个例子中，来源是介词性的，但结果再次是一个提升谓词：‘zēy〈XCOMP〉SUBJ’。这一发展的语义平行现象可见于英语 like 在第 9 节考察的拷贝提升构式中的用法，以及上文讨论过的拉丁语 simulare ‘假装’ 的起源——它是建立在与 similis ‘相似’ 相同词干上的致使词。

把所有这些例子放在一起，它们表明：把词源成分——分别是动词、名词、介词——统一起来的，不是它们的范畴地位，而是一个共同的语义核心加上向功能结构 〈XCOMP〉SUBJ 的过渡；这一共同发展正是像 LFG 这样的框架在建模上尤为得心应手的。

现在转向控制谓词的发展，即日耳曼语中的 will 动词。它们都可以追溯到原始印欧语词根 \*wel-，并与拉丁语 velle ‘想要’ 同源，而后者又是第 6 节讨论过的法语 vouloir 和意大利语 volere 的来源。正如 Börjars & Vincent (2019) 所详细展示的，比较语系内各语言可以看到一个从原初“想要”意义经过意图意义到现代英语将来意义的序列发展。最保守的语言是瑞典语和冰岛语：在现代语言中，动词 vilja 只有“想要”的意义，在这方面类似于上文 (36) 中的丹麦语模式。相比之下，现代英语 will 已经失去了这些用法，尽管它们在古英语和中古英语中有证。丹麦语处于中间：它保留了“想要”的意义，但也发展出了意图和将来意义。因此，像 (78) 这样的例子是有歧义的：

#ex(78)[
  \_丹麦语\_
  #v(0.15em)
  #ig("Peter=>Peter", "vil=>will.prs", "hjælpe=>help.inf", "dig=>you.acc")
  ‘Peter will help you.’ 或 ‘Peter wants to help you.’（彼得会帮助你。／彼得想帮助你。）
]

在语法化研究中，这类发展通常用非正式的连续统或语义地图来建模（Bybee et al. 1994, Narrog & van der Auwera 2011），例如 Börjars & Vincent (2019: 301) 提出的：

#ex(79)[
  愿望 > 意图 > 预测
]

我们现在可以提供这一发展的一个更精细版本；实际上是 Haug 连续统的一个历时实例化：

#ex(80)[
  准强制性照应控制 > 照应控制 > 功能控制 > PREDLINK
]

于是我们在这里看到的是：从一个独立的词汇项发展为控制动词，再发展为提升动词，最终发展为单纯的时态和/或体貌标记；这与控制动词和提升动词词源上的跨语言多样性相一致（Barron 2001, Vincent 2019）。也可以比较 Butt (2014) 以及 Booth & Butt 2023 [本卷] 中讨论的从控制动词到复合谓词的历时发展。

#sec[结论]

本章得出的一般结论——与 Landau (2013: 257–258) 表达的观点一致——是：控制与提升并不构成一个单一的现象。相反，这些前理论标签涵盖了多种结构可能性，它们跨语言各不相同，并且可能随时间变化。然而，与 Landau (2013, 2015) 相反，我们论证说，这些模式不仅可以在像 LFG 这样的框架内被捕捉，而且这种并行的对应模型——它不让所有概括都取决于句法配置性——有可能在共时和历时两个领域都提供更丰富的洞见。

#sec[致谢]

感谢 Nik Gisborne、Louisa Sadler、Peter Szűcs 以及两位匿名审稿人的评论和建议，感谢 Mary Dalrymple 的建议、洞见与耐心。

#sec[缩写]

除莱比锡注释惯例中的缩写外，本章还使用以下缩写。

#grid(columns: (auto, 1fr), column-gutter: 1.1em, row-gutter: 0.22em, align: (left + top, left + top),
  [act], [主动（active）],
  [adn], [连体形（名词修饰）标记（adnominalizer）],
  [c], [补足语化成分（complementizer）],
  [exh], [劝诱（exhortative）],
  [hab], [惯常（habitual）],
  [infl], [IP 中心语（head of IP）],
  [pot], [潜在（potential）],
  [prt], [小品词（particle）],
)

#refhead()

#refitem[Akuzawa, Koyo & Yusuke Kubota. 2020. A semantic analysis of finite control in Japanese. In Shoichi Iwasaki, Susan Strauss, Shin Fukuda, Sun-Ah Jun, Sung-Ock Sohn & Kie Zuraw (eds.), *Japanese/Korean linguistics 26*. Stanford: CSLI Publications. https://csli-publications.stanford.edu/ja-ko-contents/JK26/jako26-posters.shtml.]

#refitem[Alsina, Alex. 2008. A theory of structure-sharing: Focusing on long-distance dependencies and parasitic gaps. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’08 conference*. Stanford: CSLI Publications.]

#refitem[Alsina, Alex. 2010. Raising in a unified theory of structure-sharing in LFG. In Linda Ann Uyechi & Lian-Hee Wee (eds.), *Reality exploration and discovery: Pattern interaction in language and life* (CSLI Lecture Notes 197), 213–230. Stanford: CSLI Publications.]

#refitem[Andrews, Avery D. 1982. The representation of case in Modern Icelandic. In Joan Bresnan (ed.), *The mental representation of grammatical relations*, 427–503. Cambridge, MA: The MIT Press.]

#refitem[Andrews, Avery D. 1990. Case structure and control in Modern Icelandic. In Joan Maling & Annie Zaenen (eds.), *Modern Icelandic syntax* (Syntax and Semantics 24), 187–234. San Diego, CA: Academic Press. DOI: 10.1163/9789004373235\_009.]

#refitem[Arka, I Wayan. 2014. Double and backward control in Indonesian: An LFG analysis. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’14 conference*, 26–46. Stanford: CSLI Publications. http://hdl.handle.net/1885/29065.]

#refitem[Asudeh, Ash. 2005. Control and semantic resource sensitivity. *Journal of Linguistics* 41(3). 465–511. DOI: 10.1017/s0022226705003427.]

#refitem[Asudeh, Ash. 2012. *The logic of pronominal resumption* (Oxford Studies in Theoretical Linguistics). Oxford: Oxford University Press. DOI: 10.1093/acprof:oso/9780199206421.001.0001.]

#refitem[Asudeh, Ash & Ida Toivonen. 2007. Copy raising and its consequences for perception reports. In Annie Zaenen, Jane Simpson, Tracy Holloway King, Jane Grimshaw, Joan Maling & Chris Manning (eds.), *Architectures, rules, and preferences: Variations on themes by Joan W. Bresnan*, 49–67. Stanford: CSLI Publications.]

#refitem[Asudeh, Ash & Ida Toivonen. 2012. Copy raising and perception. *Natural Language & Linguistic Theory* 30(2). 321–380. DOI: 10.1007/s11049-012-9168-2.]

#refitem[Barron, Julia. 1997. LFG and the history of raising verbs. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’97 conference*. Stanford: CSLI Publications.]

#refitem[Barron, Julia. 2001. Perception and raising verbs: Synchronic and diachronic relationships. In Miriam Butt & Tracy Holloway King (eds.), *Time over matter: Diachronic perspectives on morphosyntax*, 73–103. Stanford: CSLI Publications.]

#refitem[Bentley, Delia & Nigel Vincent. 2023. LFG and Role and Reference Grammar. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 1967–2027. Berlin: Language Science Press. DOI: 10.5281/zenodo.10186048.]

#refitem[Booth, Hannah & Miriam Butt. 2023. LFG and historical linguistics. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 905–960. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185978.]

#refitem[Börjars, Kersti, Rachel Nordlinger & Louisa Sadler. 2019. *Lexical-Functional Grammar: An introduction*. Cambridge, UK: Cambridge University Press. DOI: 10.1017/9781316756584.]

#refitem[Börjars, Kersti & Nigel Vincent. 2019. Modelling step change: The history of will-verbs in Germanic. In Nuria Yañez-Bouza, Willem Hollmann, Emma Moore & Linda van Bergen (eds.), *Categories, constructions and change in English syntax*, 283–314. Cambridge, UK: Cambridge University Press. DOI: 10.1017/9781108303576.013.]

#refitem[Bresnan, Joan. 1982a. Control and complementation. *Linguistic Inquiry* 13(3). Reprinted in Bresnan 1982b, 343–434.]

#refitem[Bresnan, Joan (ed.). 1982b. *The mental representation of grammatical relations*. Cambridge, MA: The MIT Press.]

#refitem[Butt, Miriam. 2014. Control vs. complex predication: Identifying non-finite complements. *Natural Language & Linguistic Theory* 32. 165–190. DOI: 10.1007/s11049-013-9217-5.]

#refitem[Bybee, Joan, Revere Perkins & William Pagliuca. 1994. *The evolution of grammar: Tense, aspect, and modality in the languages of the world*. Chicago: University of Chicago Press.]

#refitem[Camilleri, Maris. 2018. On raising and copy raising in Maltese. In Patrizia Paggio & Albert Gatt (eds.), *The languages of Malta*, 171–201. Berlin: Language Science Press. DOI: 10.5281/zenodo.1181783.]

#refitem[Camilleri, Maris & Louisa Sadler. 2019. A non-canonical diachronic formation of raising predicates. In Miriam Butt, Tracy Holloway King & Ida Toivonen (eds.), *Proceedings of the LFG ’19 conference*, 90–110. Stanford: CSLI Publications.]

#refitem[Carstens, Vicki & Michael Diercks. 2013. Parameterizing case and activity: Hyper-raising in Bantu. In Seda Kan, Claire Moore-Cantwell & Robert Staubs (eds.), *Proceedings of the 40th annual meeting of the North Eastern Linguistic Society*, 99–118. GLSA.]

#refitem[Cinque, Guglielmo. 2004. “Restructuring” and functional structure. In Adriana Belletti (ed.), *Structures and beyond: The cartography of syntactic structures*, 123–191. Oxford: Oxford University Press.]

#refitem[Culicover, Peter W. & Ray Jackendoff. 2006. Turn over control to the semantics! *Syntax* 9. 131–152.]

#refitem[Culicover, Peter W. & Ray Jackendoff. 2019. Simpler syntax. In András Kertész, Edith Moravcsik & Csilla Rákosi (eds.), *Current approaches to syntax: A comparative handbook*, 97–121. Berlin: De Gruyter. DOI: 10.1515/9783110540253-004.]

#refitem[Dalrymple, Mary. 2001. *Lexical Functional Grammar* (Syntax and Semantics 34). New York: Academic Press. DOI: 10.1163/9781849500104.]

#refitem[Dalrymple, Mary, John J. Lowe & Louise Mycock. 2019. *The Oxford reference guide to Lexical Functional Grammar*. Oxford: Oxford University Press. DOI: 10.1093/oso/9780198733300.001.0001.]

#refitem[Davies, Mark. 2018. The iWeb corpus. https://www.english-corpora.org/iWeb/.]

#refitem[Davies, William D. 1988. The case against functional control. *Lingua* 76. 1–20. DOI: 10.1016/0024-3841(88)90016-2.]

#refitem[Davies, William D. & Stanley Dubinsky. 2004. *The grammar of raising and control: A course in syntactic argumentation*. Oxford: Blackwell.]

#refitem[Donaldson, James. 2021a. *Control in free adjuncts: The ‘dangling modifier’ in English*. Edinburgh: University of Edinburgh. (Doctoral dissertation). http://www.lel.ed.ac.uk/\~gpullum/Donaldson2021.pdf.]

#refitem[Donaldson, James. 2021b. Obligatory and arbitrary anaphoric control in adjuncts. In Miriam Butt, Jamie Y. Findlay & Ida Toivonen (eds.), *Proceedings of the LFG ’21 conference*, 93–103. Stanford: CSLI Publications.]

#refitem[Duffley, Patrick. 2014. *Reclaiming control as a semantic and pragmatic phenomenon*. Amsterdam: John Benjamins. DOI: 10.1075/pbns.251.]

#refitem[Falk, Yehuda N. 1984. The English auxiliary system: A lexical-functional analysis. *Language* 60(3). 483–509. DOI: 10.2307/413988.]

#refitem[Falk, Yehuda N. 2001. *Lexical-Functional Grammar: An introduction to parallel constraint-based syntax*. Stanford: CSLI Publications.]

#refitem[Falk, Yehuda N. 2005. Open argument functions. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’05 conference*, 136–153. Stanford: CSLI Publications.]

#refitem[Findlay, Jamie Y., Roxanne Taylor & Anna Kibort. 2023. Argument structure and mapping theory. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 699–778. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185966.]

#refitem[Fischer, Silke & Inghild Flaate Høyem. 2022. Adjunct control in German, Norwegian and English. *Journal of Comparative Germanic Linguistics* 25. 1–41. DOI: 10.1007/s10828-022-09132-0.]

#refitem[Fischer, Silke & Inghild Flaate Høyem. In preparation. Adjuncts in control theory: A scope-based approach. Unpublished manuscript.]

#refitem[Fujii, Tomohiro. 2010. Split control and the principle of minimal distance. In Norbert Hornstein & Maria Polinsky (eds.), *Movement theory of control*, 211–244. Amsterdam: John Benjamins. DOI: 10.1075/la.154.08fuj.]

#refitem[Gisborne, Nikolas. 2010. *The event structure of perception verbs*. Oxford: Oxford University Press. DOI: 10.1093/acprof:oso/9780199577798.001.0001.]

#refitem[Grano, Thomas. 2015. *Control and restructuring*. Oxford: Oxford University Press. DOI: 10.1093/acprof:oso/9780198703921.001.0001.]

#refitem[Green, Jeffrey J. 2019. A movement theory of adjunct control. *Glossa: A Journal of General Linguistics* 4(1). 87. DOI: 10.5334/gjgl.724.]

#refitem[Hagège, Claude. 1974. Les pronoms logophoriques. *Bulletin de la Société de Linguistique de Paris* 69. 287–310.]

#refitem[Haspelmath, Martin. 2013. On the cross-linguistic distribution of same-subject and different-subject ‘want’ complements: Economic vs. iconic motivation. *SKY Journal of Linguistics* 26. 41–69.]

#refitem[Haug, Dag. 2011. Backward control in Ancient Greek – Subsumption or linearization? In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’11 conference*. Stanford: CSLI Publications.]

#refitem[Haug, Dag. 2013. Partial control and anaphoric control in LFG. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’13 conference*, 274–294. Stanford: CSLI Publications.]

#refitem[Haug, Dag. 2014. The anaphoric semantics of partial control. In Todd Snider, Sarah D’Antonio & Mia Weigand (eds.), *Proceedings of Semantics and Linguistic Theory 24*, 213–233. Ithaca: Cornell Linguistics Circle.]

#refitem[Haug, Dag. 2017. Backward control in Ancient Greek and Latin participial adjuncts. *Natural Language & Linguistic Theory* 35. 99–159. DOI: 10.1007/s11049-016-9339-7.]

#refitem[Hornstein, Norbert. 1999. Movement and control. *Linguistic Inquiry* 30. 69–96. DOI: 10.1162/002438999553968.]

#refitem[Hornstein, Norbert & Maria Polinsky (eds.). 2010. *Movement theory of control*. Amsterdam/Philadelphia: John Benjamins. DOI: 10.1075/la.154.]

#refitem[Huddleston, Rodney. 1976. Some theoretical issues in the description of the English verb. *Lingua* 40. 331–383. DOI: 10.1016/0024-3841(76)90084-x.]

#refitem[Jackendoff, Ray & Peter W. Culicover. 2003. The semantic basis of control in English. *Language* 79. 517–556.]

#refitem[Lam, Chit Fung. 2022. Rethinking “restructuring” in Mandarin Chinese: Empirical properties, theoretical insights, and LFG/XLE computational implementation. In Miriam Butt, Jamie Y. Findlay & Ida Toivonen (eds.), *Proceedings of the LFG ’22 conference*, 202–222. Stanford: CSLI Publications.]

#refitem[Landau, Idan. 2011. Predication vs. aboutness in copy raising. *Natural Language & Linguistic Theory* 29. 779–813. DOI: 10.1007/s11049-011-9134-4.]

#refitem[Landau, Idan. 2013. *Control in generative grammar: A research companion*. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9781139061858.]

#refitem[Landau, Idan. 2015. *A two-tiered theory of control*. Cambridge, MA: The MIT Press. DOI: 10.7551/mitpress/9780262028851.001.0001.]

#refitem[Landau, Idan. 2016. Against the null comitative analysis of partial control. *Linguistic Inquiry* 47(3). 572–580. DOI: 10.1162/ling\_a\_00222.]

#refitem[Landau, Idan. 2020. Nonobligatory control with communication verbs: New evidence and implications. *Linguistic Inquiry* 51(1). 75–96. DOI: 10.1162/ling\_a\_00332.]

#refitem[Landau, Idan. 2021. *A selectional theory of adjunct control*. Cambridge, MA: The MIT Press. DOI: 10.7551/mitpress/13925.001.0001.]

#refitem[Lee, Kum Yung. 2009. *Finite control in Korean*. University of Iowa. (Doctoral dissertation). https://iro.uiowa.edu/esploro/outputs/doctoral/Finite-control-in-Korean/9983777169302771.]

#refitem[Madeira, Ana & Alexandra Fiéis. 2020. Inflected infinitives in Portuguese. In Ludovico Franco & Paolo Lorusso (eds.), *Linguistic variation: Structure and interpretation*, 423–437. Berlin: De Gruyter Mouton.]

#refitem[Mohanan, K. P. 1983. Functional and anaphoric control. *Linguistic Inquiry* 14. 641–674.]

#refitem[Narrog, Heiko & Johan van der Auwera. 2011. Grammaticalization and semantic maps. In Heiko Narrog & Bernd Heine (eds.), *The Oxford handbook of grammaticalization*, 318–327. Oxford: Oxford University Press.]

#refitem[Pearson, Hazel. 2016. The semantics of partial control. *Natural Language & Linguistic Theory* 34. 691–738. DOI: 10.1007/s11049-015-9313-9.]

#refitem[Perlmutter, David M. 1970. The two verbs begin. In Roderick A. Jacobs & Peter S. Rosenbaum (eds.), *Readings in English transformational grammar*, 107–119. Waltham, MA: Ginn.]

#refitem[Pitteroff, Marcel & Florian Schäfer. 2019. Implicit control cross-linguistically. *Language* 95. 136–184. DOI: 10.1353/lan.2019.0016.]

#refitem[Polinsky, Maria. 2013. Raising and control. In Marcel den Dikken (ed.), *The Cambridge handbook of generative syntax*, 577–606. Cambridge, UK: Cambridge University Press.]

#refitem[Polinsky, Maria & Eric Potsdam. 2002. Backward control. *Linguistic Inquiry* 33. 245–282. DOI: 10.1162/002438902317406713.]

#refitem[Polinsky, Maria & Eric Potsdam. 2006. Expanding the scope of control and raising. *Syntax* 9. 171–192. DOI: 10.1111/j.1467-9612.2006.00090.x.]

#refitem[Potsdam, Eric & Maria Polinsky. 2012. Backward raising. *Syntax* 12. 75–108.]

#refitem[Pustet, Regina. 2003. *Copulas: Universals in the categorization of the lexicon*. Oxford: Oxford University Press.]

#refitem[Reed, Lisa A. 2020. On single and two-tiered approaches to control. *Languages* 5(4). 71. DOI: 10.3390/languages5040071.]

#refitem[Satik, Deniz. 2021. Control is not movement: Evidence from overt PRO in Ewe. https://ling.auf.net/lingbuzz/004685.]

#refitem[Sells, Peter. 1987. Aspects of logophoricity. *Linguistic Inquiry* 18(3). 445–479.]

#refitem[Sells, Peter. 2006. Using subsumption rather than equality in functional control. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’06 conference*, 455–473. Stanford: CSLI Publications.]

#refitem[Sells, Peter. 2007. Finiteness in non-transformational syntactic frameworks. In Irina Nikolaeva (ed.), *Finiteness: Theoretical and empirical foundations*, 59–88. Oxford: Oxford University Press.]

#refitem[Sevdali, Christina & Michelle Sheehan. 2021. Rethinking partial control: New evidence from finite control languages. In András Bárány, Theresa Biberauer, Jamie Douglas & Sten Vikner (eds.), *Syntactic architecture and its consequences III: Inside syntax*, 323–340. Berlin: Language Science Press.]

#refitem[Sheehan, Michelle. 2014. Partial control in Romance languages: The covert comitative analysis. In Karen Lahousse & Stefania Marzo (eds.), *Romance Languages and Linguistic Theory 2012. Selected papers from ‘Going Romance’, Leuven 2012*, 181–198. Amsterdam: John Benjamins. DOI: 10.1075/rllt.6.09she.]

#refitem[Sheehan, Michelle. 2018a. Control of inflected infinitives in European Portuguese. In Ana-Lúcia Santons & Anabela Gonçalves (eds.), *Complement clauses in Portuguese: Syntax and acquisition*, 29–58. Amsterdam: John Benjamins. DOI: 10.1075/ihll.17.02she.]

#refitem[Sheehan, Michelle. 2018b. On the difference between exhaustive and partial control. In Federica Cognola & Jan Casalicchio (eds.), *Null subjects in generative grammar: A synchronic and diachronic perspective*, 141–170. Oxford: Oxford University Press. DOI: 10.1093/oso/9780198815853.003.0006.]

#refitem[Sheehan, Michelle, Jeffrey Blokzijl & M. Carmen Parafita Couto. 2020. Inflected infinitives in Galician. In Irene Vogel (ed.), *Romance Languages and Linguistic Theory 16: Selected papers from the 47th Linguistic Symposium on Romance Languages (LSRL)*, 260–273. Amsterdam: John Benjamins. DOI: 10.1075/rllt.16.16she.]

#refitem[Szűcs, Péter. 2018a. A comp-less approach to Hungarian complement clauses. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’18 conference*, 325–342. Stanford: CSLI Publications.]

#refitem[Szűcs, Péter. 2018b. Operator fronting in Hungarian. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’18 conference*, 343–363. Stanford: CSLI Publications.]

#refitem[Taguchi, Chihiro. 2022. Mermaid constructions in Lexical Functional Grammar. In Miriam Butt, Jamie Y. Findlay & Ida Toivonen (eds.), *Proceedings of the LFG ’22 conference*, 365–384. Stanford: CSLI Publications.]

#refitem[Toivonen, Ida. 2021. Perception verbs, copy raising and evidentiality in Swedish and English. In I Wayan Arka, Ash Asudeh & Tracy Holloway King (eds.), *Modular design of grammar: Linguistics on the edge*, 149–159. Oxford: Oxford University Press. DOI: 10.1093/oso/9780192844842.003.0010.]

#refitem[Tsunoda, Tasaku (ed.). 2020. *Mermaid construction: A compound predicate construction with biclausal appearance*. Berlin: Mouton De Gruyter. DOI: 10.1515/9783110670844.]

#refitem[van Urk, Coppe. 2013. Visser’s generalization: The syntax of control and passive. *Linguistic Inquiry* 44. 168–178.]

#refitem[Vincent, Nigel. 2019. The diachrony of control...and the control of diachrony. Plenary paper presented at the 24th International Conference on Historical Linguistics (ICHL), Australian National University.]

#refitem[Williams, Edwin. 1980. Predication. *Linguistic Inquiry* 11. 203–238.]

#refitem[Williams, Edwin. 1992. Adjunct control. In Richard Larson, Sabine Iatridou, Utpal Lahiri & James Higginbotham (eds.), *Control and grammar*, 297–322. Dordrecht: Springer.]

#refitem[Wurmbrand, Susi. 2021. Rethinking implicit control. In András Bárány, Theresa Biberauer, Jamie Douglas & Sten Vikner (eds.), *Syntactic Architecture and its Consequences III: Inside syntax*, 313–321. Berlin: Language Science Press.]

#refitem[Zaenen, Annie & Ronald M. Kaplan. 2002. Subsumption and equality: German partial fronting in LFG. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’02 conference*, 409–426. Stanford: CSLI Publications.]

#refitem[Zyman, Erik. 2023. Raising out of finite clauses (Hyperraising). *Annual Review of Linguistics* 9. 29–48. DOI: 10.1146/annurev-linguistics-022421-070658.]
