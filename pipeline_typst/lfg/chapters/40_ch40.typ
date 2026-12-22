#import "../template.typ": *

// 与 template.typ 中的 refitem 版式一致
#let refitem(body) = block(width: 100%, above: 0pt, below: 0.42em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.3em, justify: false, leading: 0.72em)
  #set text(size: 8.9pt)
  #body
]

// 带标注的树节点标签
#let nt(lbl, a: none) = if a == none { lbl } else {
  [#lbl#linebreak()#text(size: 7.0pt)[#box[#a]]]
}
#let T(lbl, ..kids) = (lbl: lbl, kids: kids.pos())
#let L(lbl) = (lbl: lbl, kids: ())

// 通用的 CeTZ 树绘制（自动布局）
#let tdraw(root, spread: 2.0, level: 1.55) = {
  let rec(node, depth, offset) = {
    let kids = node.at("kids", default: ())
    if kids.len() == 0 {
      let pos = (offset * spread, depth * level)
      (nodes: ((pos: pos, lbl: node.lbl),), pos: pos, first: offset, last: offset, next: offset + 1)
    } else {
      let allnodes = ()
      let cpos = ()
      let cur = offset
      let first = offset
      let last = offset
      for (i, k) in kids.enumerate() {
        let r = rec(k, depth + 1, cur)
        allnodes = allnodes + r.nodes
        cpos = cpos + (r.pos,)
        if i == 0 { first = r.first }
        last = r.last
        cur = r.next
      }
      let x = (cpos.first().at(0) + cpos.last().at(0)) / 2
      let pos = (x, depth * level)
      let n = (pos: pos, lbl: node.lbl, kids: cpos)
      (nodes: allnodes + (n,), pos: pos, first: first, last: last, next: cur)
    }
  }
  let res = rec(root, 0, 0)
  let nodes = res.nodes
  canvas(length: 1cm, {
    for n in nodes {
      if n.at("kids", default: none) != none {
        for kp in n.kids {
          draw.line(
            (n.pos.at(0), -n.pos.at(1) - 0.34),
            (kp.at(0), -kp.at(1) + 0.36),
            stroke: 0.6pt + luma(40),
          )
        }
      }
    }
    for n in nodes {
      draw.content(
        (n.pos.at(0), -n.pos.at(1)),
        align(center, text(size: 8.2pt, fill: luma(20), n.lbl)),
      )
    }
  })
}
#let tbox(body) = block(width: 100%, above: 0.35em, below: 0.35em, breakable: false,
  align(center, box(body)))

// 两行/多行逐词对照
#let interlin(forms, glosses, trans) = block(above: 0.25em, below: 0.25em, width: 100%)[
  #grid(
    columns: forms.len(), column-gutter: 0.32em, row-gutter: 0.08em, align: center,
    ..forms.map(f => text(size: 8.5pt, f)),
    ..glosses.map(g => text(size: 7.7pt, fill: luma(70), g)),
  )
  #v(0.1em)
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
  #text(size: 8.8pt, trans)
]

#chap(40, [LFG 与最简方案])
#byline[彼得·塞尔斯（Peter Sells）]
#affil[英国约克大学（University of York）]

#abstract[
本章围绕两个框架的不同总体方面比较并对照 LFG 与最简方案（Chomsky 1995）：基本设计属性、短语结构的表征、小句语法信息的表征、句法特征的性质与作用，以及对一致关系的分析。
]

#block(width: 100%, above: 0em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #set text(size: 8.4pt, fill: luma(85))
  Peter Sells. 2023. LFG and Minimalism. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 1919–1965. Berlin: Language Science Press. DOI: 10.5281/zenodo.10186044.
]

#sec[一个比较的框架]

LFG 与最简方案（Minimalist Program，MP；Chomsky 1995, 2000）并非可以直接比较，因为二者的阐述方式相当不同。追溯到 20 世纪 80 年代，可以说 LFG 与管辖与约束理论（Government-Binding Theory，GB；Chomsky 1981）在方法上有一定共同之处，但随着 MP 从早期的管辖与约束理论发展而来，MP 越来越强调推导（参见 Hornstein et al. 2006, Hornstein 2018），而不是信息与表征——后者当然是 LFG 的基石。

由于 LFG 和 GB 都是对 20 世纪 70 年代发展起来的“经典”转换语法的理论关切的回应，因此从早期转换阶段的遗产开始讨论是有益的；我在 (1) 中对此作了概括：

#ex(1)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.3em,
    [a.], [句法的表层部分用短语结构树表征；],
    [b.], [句法中的所有信息都是结构化的；],
    [c.], [句法表征的不同部分可以共享信息。]
  )
]

随着 GB 发展为 MP，人们假定 (1b-c) 指的是与 (1a) 相同的结构：只有短语结构才表征句法信息，各种关系都在该结构中表达，并由移位操作建立。例如，宾语的话题化通过 MP 中的一个推导操作，在话题位置与宾语位置之间建立关系。

LFG 同样基于“所有句法信息都是结构化的”这一原则，但重要的是，并非所有句法信息都是短语结构意义上的“结构”，因此它让一个句子的整体表征（至少）具有三个方面来体现 (1)：

#ex(2)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.3em,
    [a.], [表层短语结构（c-结构）；],
    [b.], [表示其传达信息的小句层面表征（f-结构）；],
    [c.], [表示谓词—论元结构的论元结构表征（a-结构）。]
  )
]

所有句法框架都有表征论元结构的手段；对于任何给定谓词，其论元结构都按照题元层级（Thematic Hierarchy，如 Jackendoff 1972）或某种等价物加以结构化。这就是 LFG 中的 a-结构（见 Findlay et al. 2023 [本卷]）。该结构与表层语法属性 f-结构（即 (2b) 的表征）之间存在映射。这些属性包括 subj 和 obj 这样的语法功能（GF）。小句语法信息的表征 (2b) 并不属于短语结构表征 (2a)，而是表层结构所传达的信息。尽管如此，这种小句表征是有结构的：它所包含的信息按照适用于该层级的原则被组织、分组。

这与 MP 处理小句信息的方式不同。在 MP 中，信息最初可能分散在整个推导过程中，但可以通过连续移位聚集起来，也可能被修改（例如某个特征规范用来驱动一次操作，随后在该操作应用后被删除；见第 4.2 节）。谓词的核心论元首先合并进 vP-VP 结构（见 Chomsky 1995: 315ff.），这就是论元结构的表征；内部论元合并进 VP，外部论元是 vP 的指示语。随后在 vP 之上投射 TP 或 CP 等功能结构。“主语”“宾语”等功能或关系属性由 v 与 Obj 之间、T 与 Subj 之间的特定“Agree”关系来刻画。

宽泛地说，Keenan (1976) 确定的“主语性”属性可分为两类：真正关涉论元结构的属性，以及关涉小句语法信息的属性（Manning 1996）。不同句法现象可能关联其中任一表征。例如，在某些语言中，照应语约束由论元结构层级决定（如 Schachter 1976 论他加禄语；Wechsler & Arka 1998 论巴厘语）。在其他语言中，作用于 f-结构之上的语法功能层级最为相关（参见 Bresnan 2001: 212–213；Bresnan et al. 2016: 217 关于“句法等级”）。

论元结构表征和小句信息表征在很大程度上是语言不变的，尽管它们之间的映射表现出更多变异，不同句法现象指涉它们的方式也是如此。它们所表征的信息由表层短语结构 (2a) 承载，而后者当然变异最大，因此对语言的“深层”属性揭示得最少。

本章我将评估 LFG 与 MP 方法在语法理论不同方面的特点。第 2 节讨论框架的总体“设计特征”及其动因，特别概述 LFG 如何走上不同于转换语法的方向。第 3 节比较各框架对短语结构的处理，以及 LFG 中 c-结构与 f-结构之间的分析平衡如何分配。最后，第 4 节比较特征在 LFG 与 MP 中的作用，以及特征规范如何参与一致关系。

#sec[语法框架的设计特征]

Kaplan (2019a) 以个人视角叙述了 Chomsky (1965) 下面这段话如何启发了他的研究，而这项研究后来成为 LFG 基础的一部分（参见 Kaplan & Bresnan 1982: 173–174）：

#block(width: 100%, above: 0.5em, below: 0.55em, inset: (left: 1.1em, right: 0.4em), stroke: (left: 1.4pt + luma(150)))[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.76em)
  #set text(size: 9.3pt, fill: luma(55))
  毫无疑问，一个合理的语言使用模型将把生成语法作为基本组成部分包含进来，该语法表达说话者—听话者对语言的知识；但这种生成语法本身并不规定知觉模型或言语产生模型的性质或运作方式。（Chomsky 1965: 9）
]

Kaplan 还追求这样一个想法：语言复杂性最好通过不同（相对简单的）成分、不同表征维度之间的（可能复杂的）互动来建模，这受到 Simon (1962) 的启发。

本节考虑 LFG 如何回应生成语法的核心目标，以及它如何依据某些关键的基础属性来实现这一点，这些属性使它与 Chomsky 所领导的 GB/MP 方法所具有的过程性方法区别开来。

#subsec[充分性层次]

考察一个给定框架如何处理生成语法的议程，一种方式是看它如何关注 Chomsky 相继提出的充分性层次：

#block(width: 100%, above: 0.5em, below: 0.55em, inset: (left: 1.1em, right: 0.4em), stroke: (left: 1.4pt + luma(150)))[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.76em)
  #set text(size: 9.3pt, fill: luma(55))
  简而言之，可以从两个方面谈论“证明一个生成语法合理”。在一个层次上（描写充分性的层次），语法在正确描写其对象——即母语者的语言直觉（默示能力）——的范围内得到辩护。在这个意义上，语法是在外部依据上、在与语言事实相符合的依据上得到辩护的。在一个更深因而也更难达到的层次上（解释充分性的层次），语法在其成为一个有原则的描写充分系统的范围内得到辩护，即与之相联系的语言理论在所有语法都与之相容的初始语言数据面前，选择该语法而非其他语法。在这个意义上，语法是在内部依据上、在其与构成关于语言形式本身的解释假说的语言理论的关系上得到辩护的。内部辩护——解释充分性——的问题本质上是构造语言习得理论的问题，即说明使这一成就成为可能的特定先天能力的理论。（Chomsky 1965: 26–27）
]

自 GB 时代以来，Chomsky 一直把解释充分性视为句法理论化的焦点（Rizzi 2016；D’Alessandro 2019）。然而这样做预设存在一组核心事实和概括，从而存在一组稳定满足描写充分性的语法。Hornstein (2018: 55) 列出了一组句法学家可能都同意的语法“中层概括”的结构属性；另见 D’Alessandro (2019: 8) 的总结。例如，(3)–(4) 中来自 Chomsky (1973: 261) 的数据导致了公认的概括，可把动词分类为提升谓词或控制谓词，并得到照应语和代词的约束条件：

#ex(3)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.25em,
    [a.], [They appeared to John to like each other.],
    [b.], [\* They appealed to John to like each other.]
  )
]

#ex(4)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.25em,
    [a.], [\* We appeared to John to like us.],
    [b.], [We appealed to John to like us.]
  )
]

就“哪些事实以及哪些种类的事实属于句法领域”（例如上面刚给出的事实）而言，GB/MP、LFG 和 HPSG（Pollard & Sag 1987, 1994）等框架大致相称，因此可以比较它们如何体现描写充分性。当然，旨在“与语言事实良好对应”的句法系统的形式细节在各框架间各不相同，但这些是比较起来最容易的方面。我在下文第 3、4 节进行这类比较。

LFG 是为回应描写充分性而发展起来的框架，并且按照上面第一段 Chomsky 引文，可以成为人类语言更广泛认知或计算路径的一部分。在这个意义上，或许可以说 LFG 在 40 年前就致力于 MP 文献中后来称为 Chomsky“第三因素”（Chomsky 2005: 6）的东西，以解释语法知识的格式：

#ex(5)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.74em, spacing: 0.35em)
  “……因此，我们应当寻找三种进入个体语言成长的因素：
  #glist-enum(
    [遗传禀赋，显然对该物种几乎一致，它把环境的一部分解释为语言经验，……],
    [经验，它导致变异，且处在一个相当狭窄的范围内，……],
    [不为语言机能所特有的原则……
      #glist(
        [可用于语言习得的数据分析原则；],
        [结构架构原则；],
        [高效计算原则。]
      )]
  )
]

GB 视角的语言机能把很大负担放在一个先天的普遍语法上，后者本质上是为任何个体语法提供的参数化蓝图。这对应 Chomsky 的第一因素。过去 25 年里，MP 发展的趋势是减少对这种纯先天语法成分的依赖，转而倚重第三因素。该因素提到数据分析原则和结构架构原则，这一点非常突出，因为这些正是我在下一小节提出的考虑的基础；当然，这并不意味着 LFG 等框架否认我们的语言能力存在任何“第一因素”属性或原则。然而，正如 O’Grady (2012: 498) 所评论的：“……生成语法中焦点转向第三因素效应在某种意义上标志着一个里程碑。不是因为这一想法是新的，因为它并非新想法。宽泛地说，该领域其余部分几十年来一直致力于第三因素解释的优先性。”

#subsec[句法系统的基础属性]

哪些属性是句法的根本属性，并从一种“构成关于语言形式的解释假说”的理论中涌现出来，正如 Chomsky 的解释充分性概念？从最简视角看，这里的关键概念是抽象句法元素的二元合并——初始结构构建的“外部合并”（External Merge），以及从已有位置向另一位置移位的“内部合并”（Internal Merge）。结构逐步建立，推导步骤由组合的范畴要求或特征驱动（见下文第 3.2 节和第 4.2 节）；结构的终端节点在句法操作发生之后才在形态上拼出。

LFG 对句法关键属性的起点不同；本小节余下部分强调几个例子，它们决定了 LFG 的“词汇主义”和“功能性”（即基于信息的）方面。

#subsubsec[词汇主义]

LFG 是一个词汇主义框架，建立在如下假设上：短语结构中的终端是词层面的实体，即 X′ 理论中的 X#super[0]。这一路径的根源在 Chomsky (1970) 的词汇主义假说（Lexicalist Hypothesis）。Chomsky 论证，基于同一词位的不同词的共有属性可以不借助转换来解释（对该文所考虑的具体例子而言是名词化转换），并且引入 X′ 理论来解释跨范畴的结构相似性。LFG 与其他声明性框架一样扩展了这一视角，使用不直接表征在短语结构中的其他句法信息（参见 (2)）来捕捉相应的相似性。一个 X#super[0] 内部可以是复杂的，携带与句法中其他元素或构型所能表达的同种信息，但它是按照其形态约束而非句法约束构成的。

下面的瑞典语例子来自 Müller & Wechsler (2014: 29)，展示了若干促发词汇主义分析的性质。它涉及一个主动动词和一个被动动词的并列：

#ex(6)[
  #text(size: 8.6pt, style: "italic")[Swedish]
  #v(0.15em)
  #grid(columns: (auto,)*7, column-gutter: 0.5em, row-gutter: 0.08em, align: center,
    [Golfklubben], [begärde], [och], [beviljade-s], [marklov], [för], [banbygget],
    [golf.club.def], [requested], [and], [granted-pass], [ground.permit], [for], [track.build.def],
  )
  #v(0.08em)
  #grid(columns: (auto,)*7, column-gutter: 0.5em, row-gutter: 0.08em, align: center,
    [efter], [en], [hel], [del], [förhandlingar], [och], [kompromisser],
    [after], [a], [whole], [part], [negotiations], [and], [compromises],
  )
  #v(0.08em)
  #grid(columns: (auto,)*5, column-gutter: 0.5em, row-gutter: 0.08em, align: center,
    [med], [Länsstyrelsen], [och], [Naturvårdsverket.], [],
    [with], [county.board.def], [and], [nature.protection.agency.def], [],
  )
  #v(0.12em)
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
  #text(size: 8.8pt)[‘The golf club requested and was granted a ground permit for track construction after a lot of negotiations and compromises with the County Board and the Environmental Protection Agency.’]
]

Müller 和 Wechsler 论证，这个例子不涉及右节点提升（Right-Node Raising），而是在 X#super[0] 层面上并列两个限定动词（begärde och beviljades）。每个动词都是一个句法词，带有过去时标记（各自中的 de 部分），第二个还带有被动标记（s）。因此，主动/被动的语态交替表征在单个词上，而不涉及包含 V、v 和 Voice 等独立中心词的句法结构跨度。此外，第二个动词直接构成“镜像原则”（Mirror Principle，Baker 1985）的反例，该原则本应用于诊断句法结构与词内语素结构之间的密切关系。瑞典语被动后缀 -s 总是出现在词上其他时态或体后缀的外部，尽管在扩展的 MP 式小句结构中，相对于 Aspect 或 Tense 中心词，Voice 中心词会被认为位置更低、因而更靠近词位词干。

(7) 中的法语例子同样既促发了词汇主义路径，也促发了“一致关系不是方向性的”这一设计特征。

#ex(7)[
  #text(size: 8.6pt, style: "italic")[French]
  #v(0.15em)
  #grid(columns: (auto, auto, auto), column-gutter: 0.8em, row-gutter: 0.08em, align: center,
    [Je], [suis], [heureuse.],
    [I], [am], [happy.f.sg],
  )
  #v(0.12em)
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
  #text(size: 8.8pt)[‘I am happy.’（由一位女性说出）]
]

主语代词 je 和屈折动词 suis 都没有被范畴化或标记性别——与英语和许多其他语言一样——但谓语形容词被标记为阴性（以及单数）。形容词与其主语一致，或者说“与一个名词一致”这一非形式化的语言直觉，一直是许多形式化语言学分析的基础：谓语形容词是目标，主语应是其控制者。然而，在 (7) 的词汇内容中，除了形容词之外，并不存在阴性的合理来源。句子 (7) 确实表达了一个涉及女性主语的意义，但根据对这些词任何合理的分析，该意义的形态句法基础都不可能是 je 或 suis。

这个例子非常有说服力。由此可以推出，heureuse 是一个独立于其出现于其中的句法结构而被标记为阴性的词汇项，因为结构的其余部分没有阴性的来源。这就蕴含了词汇主义假说，因为句法结构中的每个 X#super[0] 都具有不指涉结构中任何其他 X#super[0] 的属性——这通常被称为“词汇完整性”（Lexical Integrity，如 Bresnan 2001: 92；Bresnan et al. 2016: 92）。

#subsubsec[基于信息的小句表征]

其次，从同一个例子可以推出，“一致（agreement）”是我们给如下情形起的名称：两个或更多句法元素对单一信息单位施加约束，但其中没有任何一个元素相对于其他元素具有优先性。在 (7) 中，所有三个这样的元素（本例中是三个词）都对主语是什么施加约束；由于这些约束的组合不矛盾，该例子是合语法的。每个词对 f-结构的贡献如 (8) 所示。(9) 显示了完整例子的 f-结构。

#ex(8)[
  #grid(columns: (1.4em, auto, auto), column-gutter: 0.5em, row-gutter: 0.55em, align: (left, left, left),
    [a.],
    fs(("pred", "‘pro’"), ("pers", "1"), ("num", "sg")),
    [$=$ je],
    [b.],
    fs(
      ("subj", fs(("pers", "1"), ("num", "sg"))),
      ("tense", "pres"),
      ("pred", "‘be〈(↑subj)(↑xcomp)〉’"),
      ("xcomp", fs(("subj", box[$[ thin ]$])))
    ),
    [$=$ suis],
    [c.],
    fs(("subj", fs(("gend", "fem"))), ("pred", "‘happy〈(↑subj)〉’")),
    [$=$ heureuse],
  )
]

#ex(9)[
  #align(center)[#fs(
    ("subj", fs(("pred", "‘pro’"), ("pers", "1"), ("num", "sg"), ("gend", "fem"))),
    ("tense", "pres"),
    ("pred", "‘be〈(↑subj)(↑xcomp)〉’"),
    ("xcomp", fs(("subj", box[$[ thin ]$]), ("pred", "‘happy〈(↑subj)〉’")))
  )]
]

上面看到的结构共享所体现的局部句法关系通常位于谓词之中——这些关系涉及谓词接受何种论元，可能还包括格的规范、它是提升谓词还是控制谓词、一致信息，等等。典型例子中一致关系表面上的方向性，与“一致”本身无关——因为并不存在一种叫作一致的机制——而是来自 suis 的第二个属性：它实际上是一个提升谓词，因此其补足语主语的任何属性都同样适用于其主语。在 (9) 中，显示为 subj 值的信息，是 (8) 中每个条目所提出的约束都为其成立的最小量。

就解释充分性而言，这个简单的例子表明，语法的格式只与缺乏推导和方向性的语法相容——换言之，如果假说空间被限制为声明式陈述的语法，我们预计语言会相当普遍地表现出像 (7) 这样的例子。第 4.3 节将更详细地讨论我们非正式地称为“一致”的、基于信息的关键属性。

其他例子也表明，一个条目所携带的信息相对于其短语结构属性的重要性。(10)（原出自 Hudson 1977；另见 Gazdar et al. 1985: 64；Bresnan 2001: 19, Bresnan et al. 2016: 14）说明了“移位悖论”之一：

#ex(10)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.25em,
    [a.], [\* I aren’t happy.],
    [b.], [Aren’t I happy?]
  )
]

内部带有否定的助动词出现在句首位置，在移位分析中被视为该助动词经历了数次移位的证据：先与 Neg 合并，然后与 T[ense] 合并，再移位到 C。然而，从意念上的分析性来源 I am not happy 出发，并不存在 T 到 C 移位之前的版本 \*I amn’t happy，因为在（标准）英语中没有 amn’t 这一形式，而且 (10a) 也不合语法。这样一来，aren’t 形式就是一个只能出现在 C（即倒装助动词）位置、不能出现在任何其他位置的词。用转换语法早期熟悉的术语来说，(10b) 就必须被分析为一个从不合语法的来源推导出来的合语法例子。

(10) 中的对比表明，一个条目所具有的句法属性（在本例中是一个带时态的否定助动词）并不必然与聚集信息的结构推导相联系。基于移位的 (10) 分析必须假定，aren’t 的句法特征可以在 T 上组装，然后从那里移位到 C，但不存在能够在 T 上拼出这些特征的词汇项，只能在 C 上拼出。换句话说，真正重要的是_一组句法属性之实现形式的表层位置_，而不是那些属性最初来自何处。这正是 LFG 这样的声明性框架所提供的东西，并且对解释充分性具有同样的含义——如果一个更高位置上的元素必须对应于它在更低位置上某个与推导相关的版本，那么像 (10) 这样的配对就不应该存在。但它们确实存在，并且表明语法的格式应当承认，词具有与（若干）句法位置相关联的特征束。在更宽泛的最简主义路径内部，分布式形态学框架（Halle & Marantz 1993；近期概述见 Bobaljik 2017）中的实现性形态学观念对句法位置有同样的敏感性：对于 aren’t，词汇插入规则可以对 C 语境中的相关句法特征集合敏感，而不对 T 语境中的相应集合敏感。

#subsec[规则与表征]

随着句法框架自 20 世纪 80 年代以来的发展，它们在焦点是陈述于表征之上的约束，还是过程性推导中的步骤这一点上出现了分歧。管辖与约束理论混合了多种属性：既有对规则应用的条件，也有对表征的条件。例如，上面 (3)–(4) 中的例子涉及 appear 作为提升谓词，它要求应用规则 Move-#box[$alpha$]；而 appeal 是控制谓词，它要求一种涉及 pro 主语的表征性核查（GB 的综述见 Haegeman 1994）。更晚近的“控制的移位理论”（movement theory of Control，如 Hornstein & Polinsky 2010）取消了关于空范畴主语的表征条件，转而采用一种在相关方面与提升谓词分析相似的推导分析。

GB 的约束理论原则 A 和原则 B 最初各自被表述为对表征的条件。例如，原则 A 寻找先行语与照应语在某个域内特定的同标关系；若重新解释为对规则应用的条件，该原则就必须涉及在某个域内向上移动到（靠近）先行语的操作，这遵循 Lebeaux (1983) 首先提出的想法。

在 MP 的发展中，Chomsky 采取的观点是：既然语法的某些方面是过程性的，从而需要规则应用条件，那么简约性将要求所有语法条件都属于这种类型，不再有对表征的条件。因此，GB 中用来陈述表征性条件的各个层次都被取消了。MP 是试图沿着纯过程性方面解构 GB（参见 Hornstein 2018: 54）——在极限上，不存在任何“停靠点”来评估一个表征。不过实际上，推导中的每一步都必须涉及一个局部表征——只不过是一个在其中或向其中应当进行下一步操作的局部表征。为 Agree 操作提出的“最小搜索”（Minimal Search）操作（Chomsky 2007: 9）必须检查一个结构以在其中找到某物——这里是在结构 Z 中进行探测的元素 W——而这一结果将约束（在过程上）接下来能发生什么：“由于 W 包含与涉及 Z 的进一步计算相关的所有信息，W 也必然是任何 Z 的内部修改中选择目标的探针。最小搜索条件把探针的目标限制在其补足语，即最小可搜索域内。”

句法的输出被送入“接口”。在语义一侧，句法推导的终点对应 GB 的逻辑形式（Logical Form，LF）层次，它输入“概念—意向”（conceptual-intentional）接口。在语音一侧，推导的表层输出拼出为语音形式（Phonetic Form，PF），它输入称为“发音—知觉”（articulatory-perceptual）或“感觉运动”（sensorimotor）的接口（参见 Chomsky 1995: 2, Chomsky 2007: 5）。最简纲领的一个主导思想是，LF 和 PF 没有专门属于它们的属性；相反，任何表面上的良构条件都完全源于接口的属性。

在句法的核心领域内，似乎有若干现象涉及规则与表征的问题，并且似乎有利于后者——因为它们的分析看起来不可约地是表征性的。我将提到两个不同的实例，然后更详细地讨论另外两个。第一，正如刚才指出的，MP 的 Agree 操作必须访问一个表征，以便在探针（Probe）与目标（Goal）之间建立关系（另见第 4.2 节）。第二，称为“依存格”（Dependent Case，如 Baker 2015）的格标记路径通过参照更大的结构来计算名词短语的格值——其基本直觉是：在一个包含两个名词短语、主语 c-统制宾语的小句中，宾语带标记的受格值被赋予一个被另一个名词短语 c-统制的名词短语；而在类型学上不同的系统中，主语带标记的作格值被赋予一个 c-统制另一个名词短语的名词短语。因此，格值的计算必须参照结构表征。

现在我更深入地讨论两个实例，它们说明了一种不同类型的表征性条件——否定条件。很难想象这类条件能够成功地用过程性方式捕捉。回到 GB 的约束条件，对于原则 A，有不同的提议将其重新解释为推导性的，例如 Lidz & Idsardi (1998)、Hornstein (2001) 和 Boeckx et al. (2007)，而另一些人则持更传统的观点，如 Safir (2008) 和 Charnavel & Sportiche (2016)。原则 A 要求两个元素具有某种关系，而原则 B 则禁止两个元素具有某种关系——它是一个否定条件。对原则 B 而言，过程性重新解释似乎无法直接实现，因为它要求相斥性（disjointness）（除非也许复兴 Chomsky 1980 记录反向标引的系统）；不过 Reuland (2011) 提出了一个修订的约束理论，它参照谓词的属性以及对其论元解释的语义约束。

适用于英语的原则 A 和原则 B 是熟悉的。在一些语言中，照应系统的复杂度超过英语，对该系统各元素的条件可能同时涉及肯定约束和否定约束——例如挪威语（Dalrymple 2001: 279–288, Bresnan et al. 2016: 259–261）。挪威语有四个相关的照应语/代词形式，在 (11) 中连同其 LFG 约束属性一起列出。约束属性的内容在 (12) 中给出：

#ex(11)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.76em, spacing: 0.32em)
  挪威语代词的属性分析：
  #grid(columns: (1.8em, auto, auto), column-gutter: 0.9em, row-gutter: 0.25em,
    [a.], [seg], [[+sbj, −ncl]],
    [b.], [ham], [[−ncl]],
    [c.], [seg selv], [[+sbj, +ncl]],
    [d.], [ham selv], [[−sbj, +ncl]],
  )
]

#ex(12)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.3em,
    [a.], [[+sbj, −ncl] —— 先行语必须是包含该代词的最小核心（minimal nucleus）之外的最小限定域中的主语。],
    [b.], [[−ncl] —— 先行语必须在包含该代词的最小核心之外。],
    [c.], [[+sbj, +ncl] —— 先行语必须是包含该代词的最小核心中的主语。],
    [d.], [[−sbj, +ncl] —— 先行语必须是包含该代词的最小核心中的非主语。]
  )
]

这里的否定条件似乎关键地指涉表征——核查某种关系在某个局部域中不成立，或者核查某种关系成立，但不是与主语成立。

关于表征作用的另一个不同考虑来自 Tsez 语中描写语 sisxoli“独自”的分布；Tsez 是南高加索的一种语言，具有作格—通格格标记系统。描写语可以与它前面的名词短语相关联，但本身不能先于其关联名词短语（Polinsky 2000）。因此，在 (13a) 中描写语有两个可能的关联语，在 (13b) 中有一个，在 (13c) 中则没有。

#ex(13)[
  #text(size: 8.6pt, style: "italic")[Tsez]
  #v(0.15em)
  #interlin(
    ([kid-bā], [ziya], [sisxoli], [bišer-si]),
    ([girl-erg], [cow.abs], [alone], [feed-pst.evid]),
    [‘The girl#sub[i] alone#sub[i] fed the cow.’\
     ‘The girl fed the cow#sub[i] alone#sub[i].’]
  )
  #interlin(
    ([kid-bā], [sisxoli], [ziya], [bišer-si]),
    ([girl-erg], [alone], [cow.abs], [feed-pst.evid]),
    [‘The girl#sub[i] alone#sub[i] fed the cow.’\
     \*‘The girl fed the cow#sub[i] alone#sub[i].’]
  )
  #interlin(
    ([\* sisxoli], [kid-bā], [ziya], [bišer-si]),
    ([alone], [girl-erg], [cow.abs], [feed-pst.evid]),
    [（不合语法）]
  )
]

关于这些例子的线性先序条件，在后来 Polinsky & Potsdam (2006) 和 Fukuda (2008) 对这些同一组例子的讨论中被重新解释为 c-统制条件——关联语必须 c-统制描写语。

在提升谓词和控制谓词的语境中，描写语的分布变得更加有趣。在 Tsez 语中，谓词 yoq-“开始”在控制与提升之间是有歧义的，实际上它在控制用法中是后向控制谓词，在提升用法中是前向提升谓词（Polinsky & Potsdam 2006）。在 LFG 中，控制或提升的较高与较低 subj 值在 f-结构中结构共享；正如 Sells (2006) 所讨论的，这一 f-结构属性与相关论元在母句（“前向”）或嵌入句（“后向”）中的 c-结构表达相容。(14a) 是一个关于描写语句法的有趣例子，因为尽管描写语表面上先于其关联语，它仍然是合语法的。Polinsky & Potsdam (2006) 将其分析为后向控制结构：谓词“开始”有一个空（通格）主语，在 (14b) 中用 ∅ 表示，它控制“喂”的较低（作格）主语。这里的 ∅ 只是一种提示该例子分析的记法，但在 c-结构中没有实际的对应成分，这是 LFG 对控制与提升分析的标准做法。在这个例子中，由 ∅ 表示的空的母句论元才是描写语的关联语，二者都是主句的构成成分（见下文 (17) 中的 f-结构）：

#ex(14)[
  #text(size: 8.6pt, style: "italic")[Tsez]
  #v(0.15em)
  #interlin(
    ([sisxoli], [kid-bā], [ziya], [bišra], [yoq-si]),
    ([alone], [girl-erg], [cow.abs], [feed], [begin-pst.evid]),
    [（后向控制）\
     ‘The girl#sub[i] alone#sub[i] began to feed the cow.’\
     \*‘The girl began to feed the cow#sub[i] alone#sub[i].’]
  )
  #interlin(
    ([∅#sub[i]], [sisxoli], [kid-bā#sub[i]], [ziya], [bišra], [yoq-si]),
    ([ ], [alone], [girl-erg], [cow.abs], [feed], [begin-pst.evid]),
    []
  )
]

yoq- 的另一种用法是常规的前向提升谓词。其主语带通格，因为该谓词在形式上不是及物的；较低小句中的主语是空位置，这里同样用 ∅ 表示。正如 (15a) 所见，在 (15b) 的句法分析下，与 (14a) 相同的元素顺序在这个例子中不合语法，因为描写语确实先于其关联语：

#ex(15)[
  #text(size: 8.6pt, style: "italic")[Tsez]
  #v(0.15em)
  #interlin(
    ([\* sisxoli], [kid], [ziya], [bišra], [yoq-si]),
    ([alone], [girl-abs], [cow.abs], [feed], [begin-pst.evid]),
    [（前向提升）]
  )
  #interlin(
    ([\* sisxoli], [kid#sub[i]], [∅#sub[i]], [ziya], [bišra], [yoq-si]),
    ([alone], [girl-abs], [ ], [cow.abs], [feed], [begin-pst.evid]),
    []
  )
]

LFG 对这些数据的解释需要 f-统制（f-command）的概念——它像 c-统制，但陈述在 f-结构上——以及 f-先序（f-precedence）的概念（f-command 和 f-precedence 见术语表）。后一个概念指涉 f-结构元素的 c-结构表达（如果有的话）。关键在于，诸如仅存在于 f-结构中而不存在于 c-结构中的空论元这样的元素，没有定义于其上的（f-）先序关系（Bresnan 2001: 195；Bresnan et al. 2016: 213）。Tsez 语描写语的 LFG 分析可以简单地陈述为 (16)：

#ex(16)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.3em,
    [a.], [关联语与描写语相互 f-统制。],
    [b.], [描写语不得 f-先于关联语。]
  )
]

(16a) 本质上是一个同句条件（clause-mate condition），(16b) 是一个否定条件。它并不要求关联语 f-先于描写语，而是要求描写语不 f-先于关联语。

(14) 的 f-结构如 (17) 所示，省略了论元的格值，因为在直接的结构共享（LFG 术语中的形式相等）下这些格值会在形式上冲突。格值需要稍加细致的分析，无论采用哪个框架（见 Polinsky & Potsdam 2002, Sells 2006）。为便于呈现，这里假定描写语与关联语之间的形式关系是它们共享一个索引值。彼此相互 f-统制的语法功能（GF）在矩阵核心中用粗体 GF 名称标出。矩阵 subj 与嵌入 subj 结构共享，因为该谓词是后向控制。虽然 f-结构中有一个矩阵 subj，但它没有 c-结构表达（c-结构中没有“∅”）；只有嵌入主语出现在 c-结构中。因此，限于关联语与描写语相互 f-统制的矩阵 f-结构，粗体 subj 上没有定义先序关系，所以 (16b) 的条件也得到满足。

#ex(17)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
  (14) 的 f-结构，忽略格值。*adj* 不 f-先于 *subj*：
  #align(center)[
    #fs(
      ("pred", "‘begin〈(↑subj)(↑xcomp)〉’"),
      ("tense", "past"),
      ("subj", box[$[ thin ]$]),
      ("adj", fs(("pred", "‘alone’"), ("index", $i$))),
      ("xcomp", fs(
        ("subj", fs(("pred", "‘girl’"), ("pers", "3"), ("num", "sg"), ("index", $i$))),
        ("obj", fs(("pred", "‘cow’"))),
        ("pred", "‘feed〈(↑subj)(↑obj)〉’")
      ))
    )
  ]
  #v(0.15em)
  #text(size: 8.2pt, fill: luma(80))[矩阵 subj 与嵌入 xcomp 的 subj 结构共享；*subj* 与 *adj* 相互 f-统制。]
]

相反，对于 (15)，它涉及谓词的前向提升用法，(16b) 的约束得不到满足，因为 subj 在母句中是显性的，因此 f-先于描写语 adj。

#ex(18)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
  (15) 的 f-结构，忽略格冲突。*adj* f-先于 *subj*：
  #align(center)[
    #fs(
      ("pred", "‘begin〈(↑xcomp)〉(↑subj)’"),
      ("tense", "past"),
      ("subj", fs(("pred", "‘girl’"), ("pers", "3"), ("num", "sg"), ("index", $i$))),
      ("adj", fs(("pred", "‘alone’"), ("index", $i$))),
      ("xcomp", fs(
        ("subj", box[$[ thin ]$]),
        ("obj", fs(("pred", "‘cow’"))),
        ("pred", "‘feed〈(↑subj)(↑obj)〉’")
      ))
    )
  ]
  #v(0.15em)
  #text(size: 8.2pt, fill: luma(80))[xcomp 的 subj 与矩阵 subj 结构共享。]
]

Polinsky & Potsdam (2006) 的最简主义解释（另见 Fukuda 2008）是用肯定条件陈述的，其中 (19b) 是重要的一个。

#ex(19)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.3em,
    [a.], [关联语与描写语是同句成分。],
    [b.], [关联语 c-统制/约束（≡先于）描写语。]
  )
]

(19b) 的有趣之处在于，它只能被成功地作表征性解释。假设在推导的某个时刻，关联语（无论是显性还是隐性）c-统制描写语，相关的句法关系得以建立，满足了 (19b)。然而，有什么能阻止后来的某个操作把描写语移位到更高处，使它 c-统制其关联语，从而违反 (19b)？为了防止这种可能，(19b) 必须被解释为对“最终”表征的输出条件，而不管关联语与描写语之间的关系是在推导中的什么时候建立的。因此，尽管 (19b) 是一个肯定条件而非否定条件，它仍然是必然表征性的。

在 LFG 分析中，(16b) 必然是一个否定条件，因为后向控制中的空主语只在 f-结构 (14) 中得到表征，因此永远无法对照像 (19b) 这样的肯定先序条件来求值。来自其他语言的证据支持如下立场：空论元存在于 f-结构中但不出现在 c-结构中。马拉雅拉姆语的空代词对 f-先序条件不敏感，而显性代词则敏感（Mohanan 1983: 664–665）。Kameyama (1985) 为日语提出了类似的论证（概述见 Dalrymple 2001: 171ff. 和 288ff.）。对于马拉雅拉姆语，Mohanan 观察到显性代词不能先于其先行语——比较 (20) 和 (21a) 与 (21b)——而空代词（在 (21b) 中为呈现方便记为 pro）可以“先于”其先行语：

#ex(20)[
  #text(size: 8.6pt, style: "italic")[Malayalam]
  #v(0.15em)
  #interlin(
    ([kuṭṭiyute], [ammaye], [awan], [n̲uḷḷi]),
    ([child.gen], [mother.acc], [he.nom], [pinched]),
    [‘He#sub[i] pinched the child#sub[i]’s mother.’]
  )
  #interlin(
    ([\* awante], [ammaye], [kuṭṭi], [n̲uḷḷi]),
    ([he.gen], [mother.acc], [child.nom], [pinched]),
    [‘The child#sub[i] pinched his#sub[i] mother.’]
  )
]

#ex(21)[
  #text(size: 8.6pt, style: "italic")[Malayalam]
  #v(0.15em)
  #interlin(
    ([awan], [aanaye], [n̲uḷḷiyat̲inə], [s̄eeṣam], [kuṭṭi#sub[i]]),
    ([he.nom], [elephant.acc], [pinched.it], [after], [child.nom], [uraŋŋi], [slept]),
    [‘The child#sub[i] slept [after he#sub[∗i/j] pinched the elephant].’]
  )
  #interlin(
    ([pro], [aanaye], [n̲uḷḷiyat̲inə], [s̄eeṣam], [kuṭṭi#sub[i]]),
    ([ ], [elephant.acc], [pinched.it], [after], [child.nom], [uraŋŋi], [slept]),
    [‘The child#sub[i] slept [after he#sub[i,j] pinched the elephant].’]
  )
]

(21a) 中的显性代词“he”不能把“child”作为其先行语，因为前者先于后者，但在 (21b) 中空代词没有这一限制。为什么显性代词和空代词会有不同的先序条件？Mohanan (1983: 664) 提出，正确的分析是：代词不能先于其先行语，其中先序定义在诸如显性代词这样的 c-结构元素上，但对仅存在于 f-结构中的空代词没有定义。

考虑这些例子相关部分的 c-结构关系，如 (22a) 所示，例子的 f-结构如 (22b) 所示。下标数字表示 c-结构到 f-结构的对应：

#ex(22)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.74em)
  a. C-structure: (pronoun#sub[1]) pinched#sub[2] child#sub[3]
  #v(0.2em)
  b. F-structure:
  #align(center)[
    #fs(
      ("subj", fs(("pred", $"‘child’"_3$))),
      ("pred", "‘sleep〈(↑subj)〉’"),
      ("tense", "past"),
      ("adj", fs(
        ("pred", "‘pinch’"),
        ("subj", fs(("pred", $"‘pro’"_1$))),
        ("…", $"…"_2$)
      ))
    )
  ]
]

在 (21) 的两个例子中，附加语小句 2 f-先于 3“child”，因为 2 的 c-结构对应成分先于 3 的对应成分。然而，就 1 和 3 而言，只有当 1 出现在 c-结构中时（这只在 (21a) 中成立），1 才 f-先于 3。因此，代词表面上不同的约束属性归结为它们句法分析不同部分中的不同属性。

这一分析的含义是深远的：如果某些句法元素可以具有一系列语法属性却不在短语结构中表征——而上述正是它们不在短语结构中表征的正面证据——那么语法分析中任何能够或必须指涉那些属性的方面，也必须独立于任何短语结构表征，包括主语性、一致、约束等现象。

声明性框架有不同的分析维度——如下文所述的 c-结构和 f-结构——但没有 GB 意义上的不同层次（如 D-结构、S-结构）。由于没有规则或操作，也就没有对规则的条件，因此所有条件都作为约束陈述在表征之上。

#sec[短语结构]

#subsec[中心词与向心结构]

LFG 的 c-结构与晚期 GB 的 S-结构有一些相似之处。一个典型小句（对 SVO 语言而言）围绕一个带有“中轴”（spine）的“骨架”（skeleton）来构造（Sells 2001: 17）。下文 (24) 显示了该骨架，中轴对应于所有非论元部分，即 V、I、C 及其投射。这些是各自独立的范畴，参与熟悉的子句扩展投射（Grimshaw 2000: 116ff.；Bresnan 2001: 100），现在常称为“投射层级”（Hierarchy of Projections，Adger 2003）。

c-结构中 V、I、C 之间的形式关系通常由 Grimshaw (2000) 的“扩展投射”思想发展而来；另见 Bresnan (2001: 100–101)、Bresnan et al. (2016: 103)。小句范畴都是动词范畴的投射，动词由传统特征标签 [+V, −N] 规定（Chomsky 1970）。

#ex(23)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.76em, spacing: 0.32em)
  扩展投射
  #grid(columns: (1.4em, auto, auto), column-gutter: 0.5em, row-gutter: 0.25em,
    [a.], [V], [#text("= [+V, −N, P0]（V 的第零层投射）")],
    [b.], [I], [#text("= [+V, −N, P1]（V 的第一层投射）")],
    [c.], [C], [#text("= [+V, −N, P2]（V 的第二层投射）")],
  )
]

这个粗略的小句结构具有 CP 和 IP 的指示语，以及 VP 内部的补足语位置；这里用一个占位标签 Complement 来示意。

#ex(24)[
  #grid(columns: (1.15fr, 1fr), column-gutter: 0.5em, align: horizon)[
    #tdraw(
      T([CP],
        L([XP]),
        T([C′],
          L([C]),
          T([IP],
            L([NP]),
            T([I′],
              L([I]),
              T([VP],
                L([V]),
                L([Complement])
              )
            )
          )
        )
      ),
      spread: 1.7, level: 1.35
    )
  ][
    #align(center)[
      #fs(
        ("subj", box[$[…]$]),
        ("tense", box[$…$]),
        ("pred", box[$…$]),
        ("…", box[$…$])
      )
    ]
    #v(0.15em)
    #text(size: 8.0pt, fill: luma(80))[（虚线表示信息流）]
  ]
]

c-结构中的每个节点都带有关于它如何对 f-结构作出贡献的标注。为简单起见，(24) 中没有显示节点上的形式标注，但虚线表示信息从 c-结构流向 f-结构的方式。

子句中轴上的每个节点都将其信息贡献给主要 f-结构，这可以从汇聚到外部 f-结构（它表示小句的语法信息）的若干条线索看出（同样为简单起见，我省略了来自 X′ 节点的线）。其他节点 XP、NP 和 Complement 带有不同的标注，因为它们分别贡献给整个 f-结构的各个部分。例如，NP 节点上的标注意为它的贡献是作为主语——换句话说，NP 作为 IP 的指示语就是主语位置。这由从 c-结构中的 NP 通向 f-结构中 subj 值的虚线表示。

就小句信息而言，动词本身无论位于 V、I 还是 C，都对小句作出相同的贡献，这一属性通常称为“中心词移动性”（head mobility；如 Bresnan 2001: 126ff.；Bresnan et al. 2016: 129ff.）。例如，除非在 (25b) 中给 C 节点关联了额外信息，(25) 中的两个 c-结构将确定相同的 f-结构：

#ex(25)[
  #grid(columns: (1fr, 1fr), column-gutter: 0.6em, align: top)[
    #align(center)[
      #text(size: 8.4pt, fill: luma(80))[a.]
      #ctreebox(ctree(spread: 1.0, (
        [IP],
        (nt("NP", a: [$(arrow.t "subj") = arrow.b$]), [Maria]),
        (nt("I′", a: [$arrow.t = arrow.b$]),
          (nt("I", a: [$arrow.t = arrow.b$]), [is]),
          (nt("VP", a: [$arrow.t = arrow.b$]),
            (nt("AP", a: [$(arrow.t "xcomp") = arrow.b$]),
              (nt("A", a: [$arrow.t = arrow.b$]), [happy])
            )
          )
        )
      )))
    ]
  ][
    #align(center)[
      #text(size: 8.4pt, fill: luma(80))[b.]
      #ctreebox(ctree(spread: 1.0, (
        [CP],
        (nt("C′", a: [$arrow.t = arrow.b$]),
          (nt("C", a: [$arrow.t = arrow.b$]), [is]),
          (nt("IP", a: [$arrow.t = arrow.b$]),
            (nt("NP", a: [$(arrow.t "subj") = arrow.b$]), [Maria]),
            (nt("I′", a: [$arrow.t = arrow.b$]),
              (nt("VP", a: [$arrow.t = arrow.b$]),
                (nt("AP", a: [$(arrow.t "xcomp") = arrow.b$]),
                  (nt("A", a: [$arrow.t = arrow.b$]), [happy])
                )
              )
            )
          )
        )
      )))
    ]
  ]
]

可以用上面的 c-结构来说明中心词移动性。假定只有 VP 能作 I 的 c-结构补足语，那么对于 (25a) 中的例子 Maria is happy，VP 缺少 c-结构的中心词 V，因为动词 is 位于 I；而在 (25b) 中，对于字符串 Is Maria happy，IP 和 VP 都缺少它们的 X#super[0] 中心词。在这些结构中，be 的限定形式充当助动词，因此不领头一个表层 VP，而是出现在更高的功能中心词位置（相比之下，be 的非限定形式会领头 VP，如 Maria could [be happy] 中那样）。

在形式上，该理论要求每个 XP 要么具有标准 X′ 意义上的 c-结构中心词，要么映射到一个与至少一个在 c-结构中受中心词支配的 YP 共享的 f-结构。这样的 Y#super[0] 被称为 XP 的“扩展中心词”（extended head）（这个概念最初来自 Zaenen & Kaplan 1995: 221，由 Bresnan 2000: 353 修订为这里给出的表述）。所以在 (25a) 中，I 是 VP 的扩展中心词；在 (25b) 中，C 是 IP 和 VP 的扩展中心词，从而造成中心词在“移动”的错觉。不过，不同的动词类别可能被限制在特定的 c-结构位置上：英语的限定助动词只能出现在 I 或 C，不能出现在 V；限定非助动词必须出现在 V。因此，限定助动词具有范畴 [+V, −N, P>0]，限定动词具有范畴 [+V, −N, P0]。

过去 25 年 MP 文献中关于中心词移动是否存在、或者它是否属于“狭义句法”的讨论（概述见 Roberts 2011；Harizanov & Gribanova 2019），从 LFG 或 HPSG 这样的声明性框架视角看相当令人费解，因为中心词是句法分析的核心。这个问题产生于 MP 的发展过程中，因为占据位置的中心词移位不遵守 Chomsky (1995) 的扩展条件（Extension Condition），该条件要求每一次合并操作都扩展当前树的根节点。中心词移位违反这一条件，因为它在形式上涉及向低于根节点的节点进行附接（相比之下，XP 附接确实附接在根节点上）。因此 Chomsky 在 MP 路径内提出了中心词移位的地位问题（如 Chomsky 2000: 136–137；Chomsky 2001: 38）。

正如 LFG 中从 c-结构到 f-结构的映射所提示的，关于子句中轴的关键事实是中心词位置共享信息，每个中心词都是一个功能性共中心词（functional co-head；参见 (25)）。这一点直接体现在单一域中同一语法信息的多重表达的各种核心情形中，Niño (1997) 最早在 LFG 中描述了这一现象。小句信息的同一属性在不止一个中心词上表达（另见 Sells 2004, Lødrup 2014）。(26) 和 (27) 中的芬兰语例子（Niño 1997: 135, 137）展示了这一现象：

#ex(26)[
  #text(size: 8.6pt, style: "italic")[Finnish]
  #v(0.15em)
  #interlin(
    ([Äl-kää], [puhu-ko.]),
    ([neg.imp-imp.2.pl], [speak-imp]),
    [‘Don’t (you pl.) speak!’]
  )
]

#ex(27)[
  #text(size: 8.6pt, style: "italic")[Finnish]
  #v(0.15em)
  #interlin(
    ([Ei], [ol-lut], [sano-ttu]),
    ([neg.3.sg], [prf-pst.ptcp.sg], [say-pass.pst.ptcp.sg]),
    [‘It has not been said.’]
  )
  #interlin(
    ([Ei], [ol-ttu], [sano-ttu]),
    ([neg.3.sg], [prf-pass.pst.ptcp.sg], [say-pass.pst.ptcp.sg]),
    [‘It has not been said.’]
  )
]

(26) 涉及一种只限于祈使形式的特殊否定形式，同时在助动词和主要动词上都有祈使标记。在 (27) 中，单数标记出现在全部三个词上：否定词（一种助动词）、另一个助动词以及主要动词。这些例子还表明，“被动”是 f-结构中的一个可访问特征——另见 Lødrup (2014) 关于挪威语中同样结论的证据。(27b) 是 (27a) 的口语变体，其中主要动词上的被动标记也出现在中间的助动词上。(27b) 的 c-结构和 f-结构如 (28) 所示。很容易看出，来自 (27b) 中每个词的约束（以 gloss 为指导）都满足这个 f-结构：

#ex(28)[
  #grid(columns: (1fr, 1fr), column-gutter: 0.8em, align: horizon)[
    #ctreebox(ctree(spread: 1.0, (
      [IP],
      ([I], [ei]),
      ([VP],
        ([V], [ol-ttu]),
        ([VP], ([V], [sano-ttu]))
      )
    )))
  ][
    #align(center)[#fs(
      ("subj", fs(("pers", "3"), ("num", "sg"))),
      ("tense", "pres"),
      ("neg", "+"),
      ("asp", "perf"),
      ("pass", "+"),
      ("pred", box[$…$])
    )]
  ]
]

LFG 的共中心词路径允许同一约束（例如 num 的值为 sg）有不同来源，而该约束对单一对象（例如主语）为真。因此，特征体现可以是分布的，或者表面上是多重化的。在 MP 路径中，每个特征必然只起源于结构中的一个位置，然后为了让上述数据得到描写，必须复制或扩散到其他位置。在 MP 分析中，“祈使”对应于小句中的一个高位，因此 (27) 中的 imp 特征必须向下扩散。然而在 (27b) 中，pass 特征会起源于最低的动词（(27a) 中唯一带该标记的动词），因此必须向上扩散。

形态体现的分布可能与扩散方向无关，而更多涉及对每类词的形态约束，即规定它必须表达、可能表达或不能表达哪些特征。这可以从 (30) 中的利沃尼亚语（Livonian）例子（Niño 1997: 131）清楚看出，它们遵守 (29) 中的概括：

#ex(29)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.3em,
    [a.], [动词标记数；],
    [b.], [分词不标记人称。]
  )
]

#ex(30)[
  #text(size: 8.6pt, style: "italic")[Livonian]
  #v(0.15em)
  #interlin(
    ([ä-b], [u-m], [and-ên-∅]),
    ([neg-1], [be-1.sg], [give-pst.ptcp-sg]),
    [‘I have not given.’]
  )
  #interlin(
    ([ä-b], [ù-om], [and-ên-d]),
    ([neg-1], [be-1.pl], [give-pst.ptcp-pl]),
    [‘We have not given.’]
  )
  #interlin(
    ([ä-d], [ù-od], [and-ên-∅]),
    ([neg-2], [be-2.sg], [give-pst.ptcp-sg]),
    [‘You have not given.’]
  )
  #interlin(
    ([ä-d], [ù-ot], [and-ên-d]),
    ([neg-2], [be-2.pl], [give-pst.ptcp-pl]),
    [‘You have not given.’]
  )
]

(31) 显示了 (30d) 的 c-结构和 f-结构。再次按照 gloss 可以看出，主语的 pers 值同样受到前两个词的约束，而 num 值受到后两个词的约束：

#ex(31)[
  #grid(columns: (1fr, 1fr), column-gutter: 0.8em, align: horizon)[
    #ctreebox(ctree(spread: 1.0, (
      [IP],
      ([I], [ä-d]),
      ([VP],
        ([V], [ù-ot]),
        ([VP], ([V], [and-ên-d]))
      )
    )))
  ][
    #align(center)[#fs(
      ("subj", fs(("pers", "2"), ("num", "pl"))),
      ("tense", "pres"),
      ("neg", "+"),
      ("asp", "perf"),
      ("pred", box[$…$]),
      ("…", box[$…$])
    )]
  ]
]

这些多重表达的模式延伸到简单小句之外，进入各种复杂谓词（如 Sells 2004, Lødrup 2014），这可能比简单嵌入 f-结构核心需要更细致的句法分析——Andrews & Manning (1999) 基于完全不同的数据也提出了这样的论证。多重表达数据可以在一个实现性框架中获益良多地加以分析（如 Sells 2004 所建议）——某个域内的每个信息元素都必须至少有一条实现规则适用于它（这一思想在 Crysmann & Bonami 2016 中被明确形式化），但在某些情况下，同一条信息可以被指涉不止一次，正如 (29) 中的概括所提示的。关键的一点再次在于：不是 c-结构中心词上的某个形态体现被复制到另一个中心词上，而是不同的（共）中心词充当同一语法信息的体现形式。

#subsec[最简方案的短语结构路径：合并]

管辖与约束理论的句法模型留给 MP 的遗产是一种对待结构和结构构建的过程性路径。二元结构通过两个元素的合并（Merge）建立起来，这通常称为外部合并或“第一次合并”。GB 的移位思想在 MP 中被重新解释为内部合并——给定结构内部的一个元素被（重新）合并到结构顶部附近。正如第 1 节所指出的，谓词的论元结构表征在 vP-VP 结构中，其上方还有 TP 和 CP 等进一步投射。当结构至少构建到 TP 时，这个结构实际上就编码了小句信息。

严格说来，句法推导是抽象的，句法关系指涉 c-统制这一结构概念，而不涉及线性顺序；线性顺序来自从句法到语音形式（PF）的映射。结构的相关终端节点通过分布式形态学的原则拼出为词（关于该框架的概述，见 Harley & Noyer 2003 或 Embick & Noyer 2007）。考虑例子 several prizes were awarded 在 (32) 中的推导，它稍后还会出现：

#ex(32)[
  #tdraw(
    T([TP],
      L([DP#linebreak()#text(size: 7.4pt)[[Case:Nom]]#linebreak()#text(size: 8.0pt, style: "italic")[several prizes]]),
      T([T′],
        T([T],
          L([T#linebreak()#text(size: 7.4pt)[[Tns:Past]]#linebreak()#text(size: 7.4pt)[[Pers:3]]#linebreak()#text(size: 7.4pt)[[Num:Pl]]]),
          L([Pass#linebreak()#text(size: 8.0pt)[be]])
        ),
        T([PassP],
          L([Pass#linebreak()#text(size: 8.0pt)[#text("<be>")]]),
          T([vP],
            T([v],
              L([v#linebreak()#text(size: 7.4pt)[[Infl:Pass]]]),
              L([V#linebreak()#text(size: 8.0pt, style: "italic")[award]])
            ),
            T([VP],
              L([V#linebreak()#text(size: 8.0pt, style: "italic")[#text("<award>")]]),
              L([DP#linebreak()#text(size: 8.0pt, style: "italic")[#text("<several prizes>")]])
            )
          )
        )
      )
    ),
    spread: 1.9, level: 1.5
  )
]

及物动词的内部论元与 VP 内部的 V（一种词根）合并，位于结构的右下方。结构通过连续应用合并自下而上构建。VP 直接是一个“小 v”vP 的补足语，后者在典型及物结构中引入外部论元。这里的具体例子是被动结构，外部论元被抑制。动词的两个成分 V 和 v 通过 V 到 v 的中心词移位合并，正如结构所示。#text("<award>") 这一记法表示 V 在移位前的位置。

这里按照 Adger (2003) 对英语助动词的分析，用 PassP 表示被动。Pass 中心词 be 与 vP 合并，vP 是其补足语。接着，在它上方建立一个 T′，其 T 中心词带有一个过去时构形成分。助动词 be 也经历中心词移位，与 T 合并。最后，按照 X′ 理论，T′ 有一个指示语，容纳表层主语。在被动例子中，一个 DP 从 VP 内部位置提升上来填充主语位置。

(32) 中的箭头表示移位。在最简路径中，移位标准上会在原位置留下一个被移成分的“副本”（Chomsky 1995），像 #text("<award>") 这样的记法就是用来表达这一点。PF 的实现原则决定哪个副本是显性的（被发音的）——通常是最高处的副本，这类似于转换语法早期版本中移位成分留下一个按定义不发音的语迹。Collins & Stabler (2016) 对 MP 句法推导的形式化通过把每次移位操作处理为从单一终端元素创建一个多支配（multidominance）结构来捕捉“副本”思想；这一形式化由 Bleaman (2021) 扩展到中心词移位。不过，为便于呈现，这里展示更熟悉的带副本移位结构。

(32) 中的 T 和 v 处都有复杂中心词，二者都是通过中心词移位形成的。它们还带有在推导过程中存在或被打值的各种特征的表示（见第 4.2 节）。这些复杂中心词将把其词汇和特征信息实现为词 were 和 awarded。

因此，最简路径中的短语结构推导表征了所有小句信息，在某种程度上类似于 LFG 的 f-结构；随后它拼出为表层形式，这在一定程度上对应 LFG 的 c-结构。

#subsec[短语结构与子句信息不同构]

LFG 与 MP 的一个差异在于，短语结构在多大程度上直接表征小句信息。正如刚才指出的，在最简路径中，小句信息的表征被编码在短语结构之内（在其构型和推导中），而在 LFG 中，f-结构与 c-结构之间的关系从根本上更为灵活。汉语的动词复制结构（Li & Thompson 1981, Huang 1982）很好地说明了 f-结构中的小句信息如何能够独立于任何特定的 c-结构属性而存在。动词后的论元和附加语似乎在一个 VP 内相互竞争：为了表达一个论元和一个附加语，主要动词必须被复制以形成第二个 VP，如 (33b) 所示。

#ex(33)[
  #text(size: 8.6pt, style: "italic")[Mandarin]
  #v(0.15em)
  #interlin(
    ([\* Zhangsan], [tan], [gangqin], [de], [hen], [hao]),
    ([Zhangsan], [play], [piano], [lnk], [very], [well]),
    [‘Zhangsan plays piano very well.’]
  )
  #interlin(
    ([Zhangsan], [tan], [gangqin], [tan], [de], [hen], [hao]),
    ([Zhangsan], [play], [piano], [play], [lnk], [very], [well]),
    [‘Zhangsan plays piano very well.’]
  )
]

Huang (1982) 提出了一个短语结构过滤器，它实质上不允许论元和附加语处于同一个 VP 中。Fang & Sells (2007) 指出，双及物动词的两个论元都出现在第一个 VP 中（(34a) 中带下划线），而宾语可以从第一个 VP 内部移位出来，其余部分保持短语结构不变：

#ex(34)[
  #text(size: 8.6pt, style: "italic")[Mandarin]
  #v(0.15em)
  #interlin(
    ([wo], [#underline[song ta zhe jian liwu]], [song], [de], [hen], [hao]),
    ([I], [give him this cl gift], [give], [lnk], [very], [well]),
    [‘I gave him this gift and it turned out to be a very good idea.’]
  )
  #interlin(
    ([zhe jian liwu], [wo], [song], [ta], [#box[#h(1.4em)]], [song], [de], [hen], [hao]),
    ([this cl gift], [I], [give], [him], [ ], [give], [lnk], [very], [well]),
    [‘This gift, I gave (it) him and (it turned out to be) very good.’]
  )
]

然而，如果一个宾语从单及物 VP 中移位出来，动词“复制”就不再是一个选项（另见 Huang 1982: 53）：

#ex(35)[
  #text(size: 8.6pt, style: "italic")[Mandarin]
  #v(0.15em)
  #interlin(
    ([\* gangqin], [Zhangsan], [tan], [tan], [de], [hen], [hao]),
    ([piano], [Zhangsan], [play], [play], [lnk], [very], [well]),
    [(不合语法)]
  )
  #interlin(
    ([gangqin], [Zhangsan], [tan], [de], [hen], [hao]),
    ([piano], [Zhangsan], [play], [lnk], [very], [well]),
    [‘The piano, Zhangsan played (it) very well.’]
  )
]

如果我们把 (36) 视为 (33) 中应在单一结构中表达的内容的基本 f-结构，那么给定论元和附加语不能处于同一个 c-结构 VP 中的约束，就可以推出 (33b) 是唯一可能的表达。

#ex(36)[
  #align(center)[#fs(
    ("pred", "‘play〈(↑subj)(↑obj)〉’"),
    ("subj", fs(("pred", "‘Zhangsan’"))),
    ("obj", fs(("pred", "‘piano’"))),
    ("adjunct", fs(("pred", "‘very well’")))
  )]
]

另一方面，如果“piano”作为结构性话题出现在小句起始位置，那么只需要一个 VP 来表达原位材料，该材料由 (37) 中的 pred 及其附加语组成，如例 (35b) 所示。话题与 obj 的等同只在 f-结构层面进行（Kaplan & Zaenen 1989）。

#ex(37)[
  #align(center)[#fs(
    ("topic", fs(("pred", "‘piano’"))),
    ("pred", "‘play〈(↑subj)(↑obj)〉’"),
    ("subj", fs(("pred", "‘Zhangsan’"))),
    ("obj", box[$[ thin ]$]),
    ("adjunct", fs(("pred", "‘very well’")))
  )]
]

像 (35b) 这样的例子表明，论元与附加语对同一个 VP 的竞争是一种短语结构现象，与小句语法信息的层次无关：汉语中的一个动词完全可以拥有一整套论元和任何附加语，但其中只有一部分能够在单个 VP 内表达。Bartos (2019) 在对该主题研究进行细致考察后提出了一个 MP 分析，该分析不得不借助 V 的 haplology（叠音删除）从 (35a) 推导出 (35b)（Huang 1982: 99 已经提出过），但这只是一个潜在错误分析的症状，因为谓词与其论元、附加语之间的核心关系并没有同构地表征在短语结构中。

#sec[特征与一致]

#subsec[特征理论与 LFG]

LFG 建立在如下基础之上：形态句法中的特征规范具有 [属性 值] 的形式，并且良构性要求给定表征中的每个属性都有一个适当的取值。属性—值格式在 LFG 中用于表示功能结构，它表示小句的关系和特征内容，而不是成分结构。f-结构被有意设计得不像短语结构，以表明它表示的是另一种句法信息，同时也表明其中的各部分是无序的。（LFG 中 f-先序的概念关键地指涉 f-结构元素的 c-结构实现。）

Adger (2010) 讨论了 MP 中的特征及特征格式。他也得出结论，特征应当表示为属性—值对，但反对特征名称可以具有结构化值的想法，因为那会在短语结构内部重新创造出层级结构（例如，subj 的结构化值对应于短语结构中具有内部成分结构的 DP）。当然，LFG 并不主张 f-结构中的每个属性都是某个特征的名称——“f”代表“功能性”（functional），而不是“特征”（feature）。因此最接近的比较是 f-结构中原子取值的属性，它们与 MP 中的特征最相对应，也符合形态句法特征的一般概念。更准确地说，这些将是 Sadler & Spencer (2001) 所确定的“句法”特征（另见 Spencer 2013），它们是形态句法体现的目标（正如上文第 3.1 节对芬兰语和利沃尼亚语的讨论）。在本小节中，我比较 LFG 与 MP 对这类特征的处理路径。关于 MP 中特征并与其他框架比较的扩展讨论，可见 Asudeh & Toivonen (2006: 409–420)。

与每个词相关联的特征信息在整个结构的良构性上引入约束，处于一个“单调的”系统之中：信息不能被选择性地忽略，也不能被改变。因此，像 LFG 这样的声明性框架必然具有一个后来在 MP 讨论中成为焦点的属性——“不可篡改条件”（No Tampering Condition，Chomsky 2007），它不允许在推导过程中某个条目被合并时改变其上的信息（另见第 5 节）。

例如，(38) 不合语法，因为来自词汇项的所有约束不能同时得到满足，而且信息的任何部分都不能被忽略：

#ex(38)[
  \* You am happy.
]

在这个例子中，you 将主语的人称值规定为 2，而 am 将同一个值规定为 1。在一个结构中无法同时满足前两个词的要求。

LFG 通过词汇项或许可短语结构的规则引入特征信息。f-结构中每个良构的特征规范按定义都是 [属性 值] 的形式（参见 Kaplan & Bresnan 1982: 181–182）。如果某个词汇项规定了一个特征但没有给出值，那就是一个“无值特征”（unvalued feature）；结构中的某个其他元素必须为该特征引入值，否则整个结构将不合法。无值特征在 MP 分析中扮演重要角色（因为它们的功能超出了单纯表示信息；见第 4.2 节）；它们在声明性分析中也占有一席之地，如下文所述，尽管有值特征往往是常态。

规定信息的基本方式是作为定义等式——例如，由适当的词汇条目所携带的、给出 (8) 中 f-结构的信息。还有另一种信息贡献，即 LFG 的约束等式（constraining equation）。Kaplan & Bresnan (1982: 207–209) 用 (39) 中熟悉的事实及其在 (40) 中提出的分析来促发约束等式：

#ex(39)[
  A girl is handing (\*is hands, \*is handed) the baby a toy.
]

#ex(40)[
  #box[is: $(arrow.t "xcomp participle") =_c "present"$]
]

is 的 VP 补足语在 LFG 分析中具有语法功能 xcomp；在该补足语内部，语法形式 handing 会为属性 participle 提供“present”的值。这就满足了 (40) 中的要求。从定义等式转向约束等式的重要一步涉及 (39) 中不合语法的变体。例如，作为限定形式，hands 根本没有为属性 participle 规定任何信息，因此不能提供 (40) 所需的信息。然而，如果 (40) 中的信息被规定为定义性信息，它就会与来自 hands 的信息统一起来——至少就这一点而言——序列 \*is hands 就不会不合语法，因为没有任何不一致之处。Kaplan 和 Bresnan 指出，在基于统一的系统中，约束等式有一个重要后果：可以避免为本来不必要的特征作负值规定。（关于特征的更多内容见 Kaplan 2019b。）

涉及约束型分析的解释很常见。这种情况在 MP 分析中通过“不可解释”特征来建模——两个元素之间存在某种依存关系，它们具有相同的特征规范，但只有一个这样的规范是“真正的”。Aelbrecht & Harwood (2015) 对英语助动词系统的 MP 分析包含了与 (40) 相同的想法，提出不可解释但有值的特征在被管辖动词与管辖它的更高助动词之间进行匹配。

约束等式的使用还可以通过严格否定极性项（negative polarity item，NPI）来进一步说明——这种条目必须出现在否定语境中，但本身并不是否定的表达。这样的 NPI 约束其句法环境具有取值为 + 的 neg 特征（参见 Sells 2000）；这一信息必须存在，但由某个其他元素，即显性否定来提供。从 MP 视角看，Zeijlstra (2015) 讨论了一种 NPI 分析，其中它们“携带某种不可解释的否定特征 [uneg]，该特征必须与一个更高的、语义上否定的、携带可解释形式否定特征 [ineg] 的元素进行核查”。同样，在相关意义上，这是一个在某个元素上具有内容、而在另一个元素上仅仅为了建立抽象句法关系而存在的有值特征。

回到一个属性被引入但没有值的情况，这是对 f-结构的存在约束（existential constraint，见 Kaplan & Bresnan 1982: 210ff. 和 Dalrymple 2001: 112–114）。例如，英语中的补足语标记 that 引入一个有时态的小句，但它对 tense 的值不作任何限制。因此，与 that 相关联的功能信息的一部分就是存在约束 #box[$(arrow.t "tense")$]。这约束该小句的 f-结构具有属性 tense，而任何良构的 f-结构都必须为该属性提供一个值。该值不是由 that 提供的，因此信息必须来自 that 所引入小句中的其他地方。

总之，MP 分析中重要的“无值”和“不可解释”特征概念——见紧接下文——在 LFG 中都有形式化的对应物；而且在 LFG 中，二者中任何一个本身都不能导致一个良构的 f-结构：f-结构不能包含没有值的属性，约束等式的贡献必须由一个（有值的）定义等式的贡献来匹配。与 LFG 和 MP 路径之间差异的特征一致，LFG 中的小句 f-结构从来不是部分的或不合法的，不像 MP 推导中的各个阶段那样。相反，给定例子中 c-结构里的每个元素都贡献一组约束，整体 f-结构必须满足这些约束。如果这些约束冲突，就不存在满足它们的 f-结构，该例子因此不合语法。

#subsec[最简方案中的特征]

特征在 MP 分析中至少有三种用途（见 Adger 2010: 200–212）。第一是表示信息，第二是建立一种关系，第三是使某事发生。表征方面通常涉及有值特征，也可能涉及无值特征。第二种用途涉及可解释特征与不可解释特征的概念，这是建立称为“Agree”的关系的机制，该关系存在于探针（Probe）与目标（Goal）之间（Chomsky 2000: 101）。

例如，Adger (2010: 189) 给出了下面这个关于既无值又不可解释的特征的说明性例子。某些特征不可解释的想法最初由 Chomsky (1995: 277–278) 引入。在 (41) 中，第一组特征是主语 DP 的特征，第二组是 TP 的 T 中心词上的特征。

#ex(41)[
  #text("{D, definite, plural} … {T, past, uplural}")
]

DP 是定指复数，T 是过去时并且也被标记为复数，但前缀记法 u 表明复数特征虽然出现在 T 上，却在 T 上不可解释。Adger 对 (41) 的描述如下：

#block(width: 100%, above: 0.45em, below: 0.5em, inset: (left: 1.1em, right: 0.4em), stroke: (left: 1.4pt + luma(150)))[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.76em)
  #set text(size: 9.2pt, fill: luma(55))
  其想法是，像 [plural] 这样的特征只有在规定在一个可能被解释为复数的范畴（例如名词）上时才具有解释，否则该特征的一个实例将不可解释：可解释性可以从特征的句法/语义语境中检测出来。使特征能够进入依存关系的形式属性（u 前缀）因此与特征的解释联系起来……（Adger 2010: 189）
]

[plural] 特征在 T 上不可解释——时态的解释从不指涉单数/复数——但主语 DP 上匹配出现的 [plural] 在这两组特征之间建立了 Agree 关系。在被匹配的可解释特征核查之后，[plural] 就在 T 上被消除。

从 LFG 视角看，(41) 中 [uplural] 的等价物将如 (42) 所示。

#ex(42)[
  #box[$(arrow.t "subj num") =_c "pl"$]
]

正如 (41) 一样，由 (42) 描述的结构只有在某个其他元素（例如主语）为该特征规定 pl 值时才是良构的，但它代表了一种关于特征作用的不同路径。在 (41) 中，T 上的特征被理解为传达“我是复数”，这是不可解释的；但 (42) 中的规范传达的是“我的主语的数是复数”，这实际上是直接可解释的。

MP 中特征的第三种用途是触发一个操作。这类特征似乎与上面考虑的特征不重叠，它们的存在仅仅是为了使某事发生。典型的例子是从 GB 派生而来的“EPP 特征”，它在许多 MP 分析中以不同方式被用来强制 XP 移位或 X#super[0] 移位（中心词移位）。这个特征最近被重新表述为“边缘特征”（Edge Feature，如 Chomsky 2005）。它在形式上究竟是什么类型的特征并不清楚——它必须得到满足，作为构建某个结构的指令；而一旦得到满足，有两种选择：要么变为不活跃，要么保持活跃，从而允许多个指示语（Chomsky 2007: 11）。

现在我更详细地展示（无）值特征和（不）可解释特征如何参与 MP 推导。这里展示的内容基于 Radford (2009: 284ff.) 的呈现，但使用一种略有不同、内部更一致、并且在上述 LFG 特征处理路径的语境中更透明的表征格式。事实上，有值特征与可解释特征之间存在密切关系，这将在下面的结构中变得明显。然而，这两个概念在形式上是不同的，并且可以在整体句法分析中扮演不同角色（参见 Aelbrecht & Harwood 2015）。(43) 中的结构是片段 were awarded several prizes 的基础，这是我们的说明性例子。DP several prizes 具有可解释的人称和数特征（它是第三人称复数），在句法中它将有一个格值；但格特征最初是无值的，因为格的具体值将取决于 DP 的句法语境。最终寄宿 award 的 v 有一个 Infl 特征（在 LFG 中有时称为 vform），它也将根据动词的句法语境而被赋予值。最后，中心词 T 被规定为过去时，并且它还寄宿人称和数的一致特征，这些特征在这个初始阶段是无值的。在结构中，粗体显示的特征是可解释的特征，它们也是有值的特征。

#ex(43)[
  #tdraw(
    T([T′],
      T([T],
        L([T#linebreak()#text(size: 7.4pt)[[Tns:Past]]#linebreak()#text(size: 7.4pt)[[Pers: ]]#linebreak()#text(size: 7.4pt)[[Num: ]]]),
        L([Pass#linebreak()#text(size: 8.0pt)[be]])
      ),
      T([PassP],
        L([Pass#linebreak()#text(size: 8.0pt)[#text("<be>")]]),
        T([vP],
          T([v],
            L([v#linebreak()#text(size: 7.4pt)[[Infl: ]]]),
            L([V#linebreak()#text(size: 8.0pt, style: "italic")[award]])
          ),
          T([VP],
            L([V#linebreak()#text(size: 8.0pt, style: "italic")[#text("<award>")]]),
            L([DP#linebreak()#text(size: 8.0pt, style: "italic")[several prizes]#linebreak()#text(size: 7.4pt, weight: "bold")[[Pers:3]]#linebreak()#text(size: 7.4pt, weight: "bold")[[Num:Pl]]#linebreak()#text(size: 7.4pt)[[Case: ]]])
          )
        )
      )
    ),
    spread: 2.0, level: 1.5
  )
]

在形式上，Agree 在两个节点之间建立关系，即探针（Probe）和目标（Goal），其中一个具有可解释特征，另一个具有（匹配的）不可解释特征。在这个简单的例子中，不可解释特征就是无值特征，因此一旦 Agree 发生，它们就会获得值。例如，(43) 中的 Pass 中心词 be 与 v 进入 Agree 关系，并将 Infl 特征赋值为 Pass(ive)。T 中心词与 DP several prizes 进入 Agreement 关系，将 DP 上的 Case 赋值为 Nom，同时从该 DP 取得人称和数值。因此，在这些 Agree 关系建立之后，所有特征都有值，如 (44) 所示，这些特征规范将与形态实现相关（例如 be 的表层形式将是 were）。然而，非粗体（原先无值）的特征被归类为不可解释的，必须在句法推导结束时，即逻辑形式中删除。最后，(44) 还显示了 T 上的另一个特征 [EPP]，下面立即讨论。

#ex(44)[
  #tdraw(
    T([T′],
      T([T],
        L([T#linebreak()#text(size: 7.4pt)[[Tns:Past]]#linebreak()#text(size: 7.4pt)[[Pers:3]]#linebreak()#text(size: 7.4pt)[[Num:Pl]]#linebreak()#text(size: 7.4pt)[[EPP]]]),
        L([Pass#linebreak()#text(size: 8.0pt)[be]])
      ),
      T([PassP],
        L([Pass#linebreak()#text(size: 8.0pt)[#text("<be>")]]),
        T([vP],
          T([v],
            L([v#linebreak()#text(size: 7.4pt)[[Infl:Pass]]]),
            L([V#linebreak()#text(size: 8.0pt, style: "italic")[award]])
          ),
          T([VP],
            L([V#linebreak()#text(size: 8.0pt, style: "italic")[#text("<award>")]]),
            L([DP#linebreak()#text(size: 8.0pt, style: "italic")[several prizes]#linebreak()#text(size: 7.4pt, weight: "bold")[[Pers:3]]#linebreak()#text(size: 7.4pt, weight: "bold")[[Num:Pl]]#linebreak()#text(size: 7.4pt, weight: "bold")[[Case:Nom]]])
          )
        )
      )
    ),
    spread: 2.0, level: 1.5
  )
]

(44) 中的 T 具有上面提到的 [EPP] 特征，其效果是在推导的下一步必须创建一个指示语。因此，这个特征并不表示小句的“特征性”属性（不像“过去时”），而是表示一种结构属性。满足这个特征的一个选择是合并一个虚词占位符 there：

#ex(45)[
  #tdraw(
    T([TP],
      L([DP#linebreak()#text(size: 8.0pt, style: "italic")[there]]),
      T([T′],
        T([T],
          L([T#linebreak()#text(size: 7.4pt)[[Tns:Past]]#linebreak()#text(size: 7.4pt)[[Pers:3]]#linebreak()#text(size: 7.4pt)[[Num:Pl]]#linebreak()#text(size: 7.4pt)[#strike[[EPP]]]]),
          L([Pass#linebreak()#text(size: 8.0pt)[be]])
        ),
        T([PassP],
          L([Pass#linebreak()#text(size: 8.0pt)[#text("<be>")]]),
          T([vP],
            T([v],
              L([v#linebreak()#text(size: 7.4pt)[[Infl:Pass]]]),
              L([V#linebreak()#text(size: 8.0pt, style: "italic")[award]])
            ),
            T([VP],
              L([V#linebreak()#text(size: 8.0pt, style: "italic")[#text("<award>")]]),
              L([DP#linebreak()#text(size: 8.0pt, style: "italic")[several prizes]#linebreak()#text(size: 7.4pt, weight: "bold")[[Pers:3]]#linebreak()#text(size: 7.4pt, weight: "bold")[[Num:Pl]]#linebreak()#text(size: 7.4pt)[[Case:Nom]]])
            )
          )
        )
      )
    ),
    spread: 1.85, level: 1.5
  )
]

一旦指示语被合并，EPP 特征就得到满足，在 (45) 中用删除线表示。从 (44) 的阶段出发满足该特征的另一种方式是把宾语 DP 提升到主语位置，正如典型的被动结构：

#ex(46)[
  #tdraw(
    T([TP],
      L([DP#linebreak()#text(size: 8.0pt, style: "italic")[several prizes]#linebreak()#text(size: 7.4pt, weight: "bold")[[Pers:3]]#linebreak()#text(size: 7.4pt, weight: "bold")[[Num:Pl]]#linebreak()#text(size: 7.4pt, weight: "bold")[[Case:Nom]]]),
      T([T′],
        T([T],
          L([T#linebreak()#text(size: 7.4pt)[[Tns:Past]]#linebreak()#text(size: 7.4pt)[[Pers:3]]#linebreak()#text(size: 7.4pt)[[Num:Pl]]#linebreak()#text(size: 7.4pt)[#strike[[EPP]]]]),
          L([Pass#linebreak()#text(size: 8.0pt)[be]])
        ),
        T([PassP],
          L([Pass#linebreak()#text(size: 8.0pt)[#text("<be>")]]),
          T([vP],
            T([v],
              L([v#linebreak()#text(size: 7.4pt)[[Infl:Pass]]]),
              L([V#linebreak()#text(size: 8.0pt, style: "italic")[award]])
            ),
            T([VP],
              L([V#linebreak()#text(size: 8.0pt, style: "italic")[#text("<award>")]]),
              L([DP#linebreak()#text(size: 8.0pt, style: "italic")[#text("<several prizes>")]])
            )
          )
        )
      )
    ),
    spread: 1.85, level: 1.5
  )
]

#subsec[一致与 Agree 的方向]

上面提到的 MP 中特征的第二种用途是它们参与 Agree 过程（Chomsky 2000），这是句法中建立关系的前提。典型的句法关系是一致关系——比如主语与限定动词之间的一致。与典型的一致关系（如 Corbett 2006）一样，假定存在一致的控制者（controller）和一致的目标（target），这是一种方向性的或不对称的关系，在 MP 中形式化为探针（Probe）和目标（Goal）。MP 文献中关于 Agree 的“方向性”存在相当多的争论——它是向上的还是向下的？——以及特征赋值是从较高元素传递到较低元素还是反过来。例如，Polinsky & Preminger (2019) 就一致的方向（具体说是 𝜙 特征一致）提出了一个语言学论证；他们论证一致必须是有方向性的，向下看，但向上赋值特征。相比之下，Bjorkman & Zeijlstra (2019) 论证了一个更复杂的系统：首先只向上建立核查关系，然后赋值可以向任一方向进行。下面给出一些涉及这些问题的例子。这些提议都是“实质性”提议，由经验观察促发，因为 MP 系统在形式上没有任何东西要求 Agree 具有特定方向性。

正如上文第 2.2.2 节所指出的，在 LFG 中“一致”没有任何方向性的意义，因为“一致”是我们应用于如下情形的非正式概念：不止一个元素提供关于某个（其他）元素的特征信息。下面的 Archi（阿尔奇语）例子表明，控制者/目标或探针/目标之间的区分无论如何都不能维持。

Polinsky & Preminger (2019) 给出像 Tsez 语 (47) 这样的例子，来支持他们的主张：探针向下寻找目标——即探针 c-统制目标——然后目标中相关的特征值向上赋值给（先前不完整的）探针。这个例子的关键属性是它涉及长距离一致，其中母句动词不与任何局部论元一致，而是与嵌入小句的通格论元（宾语）一致。Tsez 语具有作格—通格格标记系统，动词与通格论元一致。(47) 中的嵌入通格是“面包”，第 iii 类，局部谓词“吃”和更高谓词“知道”都在类别上与它一致，在 gloss 中用粗体显示：

#ex(47)[
  #text(size: 8.6pt, style: "italic")[Tsez]
  #v(0.15em)
  #interlin(
    ([eni-r], [už-ā], [magalu], [b-āc’-ru-ɬi], [b-iy-xo]),
    ([mother-dat], [boy-erg], [bread.iii(abs)], [#strong[b]-eat-pst.ptcp-nmlz], [#strong[b]-know-pres]),
    [‘The mother knows that as for the bread, the boy ate it.’]
  )
]

Polinsky 和 Preminger 的具体论证基于如下观察：相反的构型似乎没有出现过——我们从未发现较低小句中的动词与较高小句中的论元一致的结构。为了排除这种逻辑可能性，他们论证句法理论应当只允许向下的 Agree/向上的赋值。他们论证的细节在这里并不关键——相关的是一致关系中两个元素之间的相对结构关系。在 (47) 中，由于通格控制更高谓词“知道”上的一致，我将这个例子归类为目标必须 c-统制控制者（因此赋值是向上的）。

本节其余例子取自 Archi（阿尔奇语），另一种具有作格—通格系统的语言。Archi 有范围很广的一致潜在目标，但控制者总是通格。(48) 来自 Bond & Chumakina (2016: 67)，展示了各种一致目标（在 gloss 中用粗体标出，每一个都对应体现形式 d-）：

#ex(48)[
  #text(size: 8.6pt, style: "italic")[Archi]
  #v(0.15em)
  #interlin(
    ([#strong[d-ez]], [χir], [d-e⟨r⟩qʕa-r-ši], [#strong[d-i]]),
    ([ii.sg-1sg.dat], [behind], [#strong[d]-ii.sg-⟨ipfv⟩go-ipfv-cvb], [#strong[d]-ii.sg-be.pres]),
    [‘She follows me.’（男性说话）]
  )
]

主要动词和助动词“be”都在性和数上与通格一致。Archi 的性系统由四个名词类组成，在这个例子中，性一致为第 ii 类。一致的控制者不是显性的——它是不及物谓词的隐含主语，形式上为通格。此外，作为由“behind”引导的方向性 PP 内部宾语的第一人称单数代词 d-ez 也与其小句的通格一致，尽管在这个例子中该代词并不是通格的直接共同论元。该代词本身是第一人称单数，但它也有一个用于小句通格的“外部一致”槽位。现在，PP 内部的这个代词不能 c-统制该 PP 之外的任何东西，但这里的直觉是它是一个一致目标：所以在这个例子中，必然是控制者（一个空主语通格）c-统制目标。如果赋值是有方向性的，它就应当是向下的——与 Tsez 语例子 (47) 正好相反。

Sadler (2016) 对 Archi 一致关系的 LFG 分析，将每个一致元素编码为意念的一致控制者——通格论元——的相关特征。由于该论元的 GF 可能是 subj 或 obj，取决于谓词的及物性，Sadler 使用了 Falk (2006) 提出的指示符 piv。Sadler (2016: 161) 还使用了模板方法（Dalrymple et al. 2004）来概括不同的组合。对于 (49) 中的形式，#text("@ii.sg") 把性和数的一致值与词关联起来，如第二个用方括号括起的说明：

#ex(49)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.78em, spacing: 0.3em)
  d-ez，代词
  #grid(columns: (auto, 1fr), column-gutter: 0.8em, row-gutter: 0.2em,
    [#box[$(arrow.t "pers") = 1$]], [],
    [#box[$(arrow.t "num") = "sg"$]], [#text(size: 8.4pt, fill: luma(80))[［它是一个第一人称单数代词］]],
    [#text("@ii.sg((gf ↑) piv)")], [#text(size: 8.4pt, fill: luma(80))[［它的外部一致特征为第 ii 类单数］]],
    [#box[$…$]], [],
  )
]

对于 (48)，(gf ↑) piv 实例化为 (obl obj ↑) subj。该例子的 f-结构如 (50) 所示，其中第一人称代词——内部的 [pred ‘pro’]——的外部一致路径遵循这一实例化，并规定了性和数的值，以粗体显示：

#ex(50)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.74em)
  (48) 的 f-结构；代词与通格的一致 ((obl obj ↑) subj) 必须是：第 ii 类，num sg
  #align(center)[#fs(
    ("subj", fs(("pred", "‘pro’"), ("pers", "3"), ("num", "sg"), ("class", "ii"), ("case", "abs"))),
    ("tense", "pres"),
    ("pred", "‘go〈(↑subj)(↑obl)〉’"),
    ("obl", fs(
      ("pred", "‘behind〈(↑obj)〉’"),
      ("obj", fs(("pred", "‘pro’"), ("pers", "1"), ("num", "sg"), ("case", "dat")))
    ))
  )]
]

注意，第一人称代词本身在其自身特征结构内没有任何“一致槽位”：它没有哪个一致特征规范应当匹配或被复制到（f-）结构中的其他地方。

控制者和目标这两个非正式概念没有具体的表征，这最终被证明是 LFG 分析的一个重要事实——因为有些例子中“控制者”和“目标”是同一个句法元素。在 Archi 中有不同类型例子，其中一个通格论元“与自身一致”——某个句法元素有一个外部一致槽位，用来与其小句的通格一致，但那个元素恰好就是通格本身。（另见 Corbett 2006: 68–69, Borsley 2016: 137。）在这些例子中，控制者与目标——作为不对称关系中的两个不同元素——之间的区分失效了，但在像 (49) 所展示的那种共描写解释中，这些例子可以很直接地得到处理。

(51) 就是这样一个例子。Archi 中的反身代词有两个一致槽位——一个是其先行语的特征（这是熟悉的），另一个是该小句通格的特征。在 (51)（来自 Bond & Chumakina 2016: 70）中，主语是代词“我”，作格/与格（原文为与格），宾语是反身代词，通格，为第 ii 类，表示女性指称。主语代词、主要动词和助动词都在类别上与通格一致，反身代词的一个槽位也是如此——整个形式是 1sg，与主语先行语一致，并且还有一个中缀的第 ii 类一致，同样与通格一致，而通格就是反身代词本身。

#ex(51)[
  #text(size: 8.6pt, style: "italic")[Archi]
  #v(0.15em)
  #interlin(
    ([d-ez], [zona⟨r⟩u], [d-ak:u-r-ši], [d-i], [daχon-n-a-š]),
    ([ii.sg-1sg.dat], [1sg.refl.abs⟨ii.sg⟩], [ii.sg-see-ipfv-cvb], [ii.sg-be.prs], [mirror(iv)-sg.obl-in-el]),
    [‘I am seeing myself in the mirror.’]
  )
]

所以在这里，(gf ↑) piv 实例化为 (obj ↑) obj，这是逻辑可能性之一。f-结构如 (52) 所示：

#ex(52)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.74em)
  (51) 的 f-结构；反身代词与通格的一致 ((obj ↑) obj) 必须是：第 ii 类，num sg
  #align(center)[#fs(
    ("subj", fs(("pred", "‘pro’"), ("pers", "1"), ("num", "sg"), ("class", "ii"), ("case", "dat"))),
    ("tense", "pres"),
    ("pred", "‘see〈(↑subj)(↑obj)〉’"),
    ("obj", fs(("pred", "‘pro’"), ("refl", "+"), ("pers", "1"), ("num", "sg"), ("class", "ii"), ("case", "abs"))),
    ("obl", "“mirror”")
  )]
]

与语法的其他方面一样，“一致”的正确解释并不涉及把某个东西——在这里是特征信息——从一个位置移动到另一个位置，而是对更大结构中特征信息的部分规范。

#sec[结论]

LFG 承担了 Chomsky 最初阐述的描写人类语言的挑战，但继续持有与他相当不同的观点，即句法系统的核心不可协商属性应当是什么。它被发展为一个系统而连贯的语法信息表征框架，建立在某些关键的设计特征之上。虽然这些设计特征使这些框架具有与 MP 这样的过程性框架非常不同的性格，但 MP 发展出的许多分析成分已经存在于声明性框架中（见第 4 节），对探索“第三因素”考量的兴趣汇聚也是如此（见 (5)）。

正如 Chomsky 所指出的，语法框架之间的选择可以用过度繁盛的方法将带来的“额外负担”来理解（Chomsky 2007: 10–11）。从声明性视角看，任何过程性方法都会产生这样的负担，因为所需机制要么过于强大，要么缺乏良好基础。如果这些机制能够改变甚至删除句法信息或句法实体，就必须用“不可篡改条件”来约束这些破坏性操作——这确实是语法系统一个非常自然的属性，但它应当是语法系统内在的。

移位的“副本理论”（Chomsky 1995）是表达某些信息被共享这一直觉的一种方式。然而，副本涉及实体的复制，这超出了信息共享。第 3 节对结构的讨论为基于副本的路径必然产生的两种额外负担提供了一个视角。第一，关于中心词移动性，LFG 的观点是：问题在于可供选择的位置，而不是为了给占据位置的移位提供宿主而存在的一系列相继位置。中心词确实只“在”一个中心词位置上，但它作出的贡献与它从任何其他可能位置作出的贡献相同，因此看起来好像它从每个位置都在作出贡献。小句信息多重表达的证据支持这一观点。Arregi & Pietraszko (2021) 最近对中心词句法的 MP 解释只把给定中心词的信息部分与若干中心词位置关联起来，实际上通过各种操作重新演现了 LFG 对中心词移动性的分析，以创造出正确的表征。第二，汉语动词复制的事实表明，句法分析的某些部分确实要求实体的复制（当汉语中同时有原位论元和附加语时），而其他部分则涉及更抽象的句法信息（动词拥有论元和拥有附加语的概念）。如果那种抽象信息与短语结构实体混为一谈，系统就会生成过多，然后不得不调用额外操作来修剪或合并实体。

Collins & Stabler (2016) 对 MP 的形式化，部分设计用来处理不可篡改条件和表面的实体复制。在这种形式化中，不是创建副本，而是给定元素的连续移位从那个单一元素创建新的多支配关系，因此该元素在推导过程中不发生变化。他们的形式化由 Bleaman (2021) 扩展到中心词移位。这种特定的形式化可能使 MP 推导在性质上稍微更接近 f-结构，因为推导中的每个对象都是一个单一的信息单位，可以具有多种语法关系和短语结构关系（例如，一个话题化的宾语既是宾语又是话题，但只有一个表层实现，位于话题位置）。

另一种潜在复杂性的负担落在 MP 的特征系统上，因为特征被用来做的不只是表示信息（见第 4 节）。有必要设定“坏的”特征规范，例如不可解释特征，它们按设计在其宿主上不可解释，并且必须在推导过程中被消除。LFG 具有不同性质的约束来核查某些语法关系是否存在，并且不需要求助于局部不可解释性的小口袋。

#sec[致谢]

本章内容得益于三位匿名审稿人的意见，我衷心感谢他们的贡献；并感谢玛丽·达尔林普尔（Mary Dalrymple）的持续指导。

#refhead()

#refitem[#text("Adger, David. 2003. Core syntax: A Minimalist approach. Oxford: Oxford University Press.")]
#refitem[#text("Adger, David. 2010. A Minimalist theory of feature structure. In Anna Kibort & Greville G. Corbett (eds.), Features: Perspectives on a key notion in linguistics, 185–218. Oxford: Oxford University Press. DOI: 10.1093/acprof:oso/9780199577743.003.0008.")]
#refitem[#text("Aelbrecht, Lobke & Will Harwood. 2015. To be or not to be elided: VP ellipsis revisited. Lingua 153. 66–97. DOI: 10.1016/j.lingua.2014.10.006.")]
#refitem[#text("Andrews, Avery D. & Christopher D. Manning. 1999. Complex predicates and information spreading in LFG. Stanford: CSLI Publications.")]
#refitem[#text("Arregi, Karlos & Asia Pietraszko. 2021. The ups and downs of head displacement. Linguistic Inquiry 52(2). 241–290. DOI: 10.1162/ling_a_00377.")]
#refitem[#text("Asudeh, Ash & Ida Toivonen. 2006. Symptomatic imperfections. Journal of Linguistics 42. 395–422.")]
#refitem[#text("Baker, Mark C. 1985. The Mirror Principle and morphosyntactic explanation. Linguistic Inquiry 16. 373–415.")]
#refitem[#text("Baker, Mark C. 2015. Case: Its principles and its parameters (Cambridge Studies in Linguistics). Cambridge, UK: Cambridge University Press. DOI: 10.1017/CBO9781107295186.")]
#refitem[#text("Bartos, Huba. 2019. The V-copy construction in Mandarin: A case temporarily reopened. In Jianhua Hu & Haihua Pan (eds.), Interfaces in grammar, 167–205. Amsterdam: John Benjamins.")]
#refitem[#text("Bjorkman, Bronwyn M. & Hedde Zeijlstra. 2019. Checking up on (Φ-)Agree. Linguistic Inquiry 50(3). 527–569. DOI: 10.1162/ling_a_00319.")]
#refitem[#text("Bleaman, Isaac. 2021. Predicate fronting in Yiddish and conditions on multiple copy Spell-Out. Natural Language & Linguistic Theory. DOI: 10.1007/s11049-021-09512-3.")]
#refitem[#text("Bobaljik, Jonathan David. 2017. Distributed morphology. In Joost Dekkers, Frank van der Leeuw & Jeroen van de Weijer (eds.), Oxford research encyclopedia of linguistics. Oxford: Oxford University Press. DOI: 10.1093/acrefore/9780199384655.013.131.")]
#refitem[#text("Boeckx, Cedric, Norbert Hornstein & Jairo Nunes. 2007. Overt copies in reflexive and control structures: A movement analysis. University of Maryland Working Papers in Linguistics 15. 1–46.")]
#refitem[#text("Bond, Oliver & Marina Chumakina. 2016. Agreement domains and targets. In Oliver Bond, Greville G. Corbett, Marina Chumakina & Dunstan Brown (eds.), Archi: Complexities of agreement in cross-theoretical perspective, 43–76. Oxford: Oxford University Press. DOI: 10.1093/acprof:oso/9780198747291.003.0003.")]
#refitem[#text("Borsley, Robert D. 2016. HPSG and the nature of agreement in Archi. In Oliver Bond, Greville G. Corbett, Marina Chumakina & Dunstan Brown (eds.), Archi: Complexities of agreement in cross-theoretical perspective, 118–149. Oxford: Oxford University Press. DOI: 10.1093/acprof:oso/9780198747291.003.0005.")]
#refitem[#text("Bresnan, Joan. 2000. Optimal syntax. In Joost Dekkers, Frank van der Leeuw & Jeroen van de Weijer (eds.), Optimality Theory: Phonology, syntax, and acquisition, 334–385. Oxford: Oxford University Press.")]
#refitem[#text("Bresnan, Joan. 2001. Lexical-Functional Syntax. Oxford: Blackwell.")]
#refitem[#text("Bresnan, Joan, Ash Asudeh, Ida Toivonen & Stephen Wechsler. 2016. Lexical-Functional Syntax. 2nd edn. (Blackwell Textbooks in Linguistics 16). Malden, MA: Wiley-Blackwell.")]
#refitem[#text("Charnavel, Isabelle & Dominique Sportiche. 2016. Anaphor binding: What French inanimate anaphors show. Syntax 47. 35–87. DOI: 10.1162/ling_a_00204.")]
#refitem[#text("Chomsky, Noam. 1965. Aspects of the theory of syntax. Cambridge, MA: The MIT Press.")]
#refitem[#text("Chomsky, Noam. 1970. Remarks on nominalization. In Roderick A. Jacobs & Peter S. Rosenbaum (eds.), Readings in English transformational grammar, 184–221. Waltham, MA: Ginn.")]
#refitem[#text("Chomsky, Noam. 1973. Conditions on transformations. In Stephen R. Anderson & Paul Kiparsky (eds.), A festschrift for Morris Halle, 232–286. New York: Holt, Reinhart & Winston.")]
#refitem[#text("Chomsky, Noam. 1980. On binding. Linguistic Inquiry 11. 1–46.")]
#refitem[#text("Chomsky, Noam. 1981. Lectures on government and binding. Dordrecht: Foris Publications. DOI: 10.1515/9783110884166.")]
#refitem[#text("Chomsky, Noam. 1995. The Minimalist Program. Cambridge, MA: The MIT Press. DOI: 10.7551/mitpress/9780262527347.001.0001.")]
#refitem[#text("Chomsky, Noam. 2000. Minimalist inquiries: The framework. In Roger Martin, David Michaels & Juan Uriagereka (eds.), Step by step: Essays on Minimalist syntax in honor of Howard Lasnik, 89–155. Cambridge, MA: The MIT Press.")]
#refitem[#text("Chomsky, Noam. 2001. Derivation by phase. In Michael Kenstowicz (ed.), Ken Hale: A life in language, 1–52. Cambridge, MA: The MIT Press.")]
#refitem[#text("Chomsky, Noam. 2005. Three factors in language design. Linguistic Inquiry 36(1). 1–22. DOI: 10.1162/0024389052993655.")]
#refitem[#text("Chomsky, Noam. 2007. Approaching UG from below. In Uli Sauerland & Hans-Martin Gärtner (eds.), Interfaces + recursion = language? Chomsky’s minimalism and the view from syntax-semantics, 1–29. Berlin: Walter de Gruyter.")]
#refitem[#text("Collins, Chris & Edward P. Stabler. 2016. A formalization of minimalist syntax. Syntax 19(1). 43–78. DOI: 10.1111/synt.12117.")]
#refitem[#text("Corbett, Greville G. 2006. Agreement. Cambridge, UK: Cambridge University Press.")]
#refitem[#text("Crysmann, Berthold & Olivier Bonami. 2016. Variable morphotactics in information-based morphology. Journal of Linguistics 52. 311–374.")]
#refitem[#text("D’Alessandro, Roberta. 2019. The achievements of Generative Syntax: A time chart and some reflections. Catalan Journal of Linguistics Special Issue: Generative Syntax: Questions, Crossroads, and Challenges. 7–26.")]
#refitem[#text("Dalrymple, Mary. 2001. Lexical Functional Grammar (Syntax and Semantics 34). New York: Academic Press. DOI: 10.1163/9781849500104.")]
#refitem[#text("Dalrymple, Mary, Ronald M. Kaplan & Tracy Holloway King. 2004. Linguistic generalizations over descriptions. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’04 conference, 199–208. Stanford: CSLI Publications.")]
#refitem[#text("Dalrymple, Mary, Ronald M. Kaplan, John T. III Maxwell & Annie Zaenen (eds.). 1995. Formal issues in Lexical-Functional Grammar. Stanford: CSLI Publications.")]
#refitem[#text("Embick, David & Rolf Noyer. 2007. Distributed morphology and the syntax-morphology interface. In Gillian Ramchand & Charles Reiss (eds.), The Oxford handbook of linguistic interfaces, 289–324. Oxford: Oxford University Press. DOI: 10.1093/oxfordhb/9780199247455.013.0010.")]
#refitem[#text("Falk, Yehuda N. 2006. Subjects and universal grammar: An explanatory theory. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511486265.")]
#refitem[#text("Fang, Ji & Peter Sells. 2007. A formal analysis of the verb copy construction in Chinese. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’07 conference, 198–213. Stanford: CSLI Publications.")]
#refitem[#text("Findlay, Jamie Y., Roxanne Taylor & Anna Kibort. 2023. Argument structure and mapping theory. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 699–778. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185966.")]
#refitem[#text("Fukuda, Shin. 2008. Backward control. Language and Linguistics Compass 2/1. 168–195. DOI: 10.1111/j.1749-818x.2007.00048.x.")]
#refitem[#text("Gazdar, Gerald, Ewan Klein, Geoffrey K. Pullum & Ivan A. Sag. 1985. Generalized Phrase Structure Grammar. Cambridge, MA: Harvard University Press.")]
#refitem[#text("Grimshaw, Jane. 2000. Locality and extended projection. In Peter Coopmans, Martin Everaert & Jane Grimshaw (eds.), Lexical specification and insertion, 115–133. Amsterdam/Philadelphia: John Benjamins. DOI: 10.1075/cilt.197.07gri.")]
#refitem[#text("Haegeman, Liliane. 1994. Introduction to government and binding theory. Oxford: Blackwell.")]
#refitem[#text("Halle, Morris & Alec Marantz. 1993. Distributed morphology and the pieces of inflection. In Kenneth Hale & Samuel Jay Keyser (eds.), The view from Building 20: Essays in linguistics in honor of Sylvain Bromberger, 111–176. Cambridge, MA: The MIT Press.")]
#refitem[#text("Harizanov, Boris & Vera Gribanova. 2019. Whither head movement? Natural Language & Linguistic Theory 37. 461–522. DOI: 10.1007/s11049-018-9420-5.")]
#refitem[#text("Harley, Heidi & Rolf Noyer. 2003. Distributed morphology. In Rint Sybesma & Lisa Cheng (eds.), The second ‘Glot International’ state-of-the-article book: The latest in linguistics, 463–496. Berlin & New York: Mouton de Gruyter.")]
#refitem[#text("Hornstein, Norbert. 2001. Move! A minimalist theory of construal. Malden, MA: Blackwell.")]
#refitem[#text("Hornstein, Norbert. 2018. The Minimalist Program after 25 years. Annual Review of Linguistics 4. 49–65. DOI: 10.1146/annurev-linguistics-011817-045452.")]
#refitem[#text("Hornstein, Norbert, Jairo Nunes & Kleathes K. Grohmann. 2006. Understanding minimalism. Cambridge, UK: Cambridge University Press.")]
#refitem[#text("Hornstein, Norbert & Maria Polinsky (eds.). 2010. Movement theory of control. Amsterdam/Philadelphia: John Benjamins. DOI: 10.1075/la.154.")]
#refitem[#text("Huang, C.-T. James. 1982. Logical relations in Chinese and the theory of grammar. Cambridge, MA: Massachusetts Institute of Technology. (Doctoral dissertation).")]
#refitem[#text("Hudson, Richard. 1977. The power of morphological rules. Lingua 42. 73–89. DOI: 10.1016/0024-3841(77)90020-1.")]
#refitem[#text("Jackendoff, Ray. 1972. Semantic interpretation in generative grammar. Cambridge, MA: The MIT Press.")]
#refitem[#text("Kameyama, Megumi. 1985. Zero anaphora: The case of Japanese. Stanford: Stanford University. (Doctoral dissertation).")]
#refitem[#text("Kaplan, Ronald M. 2019a. Computational psycholinguistics. Computational Linguistics 45(4). 607–626. DOI: 10.1162/coli_a_00359.")]
#refitem[#text("Kaplan, Ronald M. 2019b. Formal aspects of underspecified features. In Cleo Condoravdi & Tracy Holloway King (eds.), Tokens of meaning: Papers in honor of Lauri Karttunen, 349–369. Stanford: CSLI Publications.")]
#refitem[#text("Kaplan, Ronald M. & Joan Bresnan. 1982. Lexical-Functional Grammar: A formal system for grammatical representation. In Joan Bresnan (ed.), The mental representation of grammatical relations, 173–281. Cambridge, MA: The MIT Press. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 29–130).")]
#refitem[#text("Kaplan, Ronald M. & Annie Zaenen. 1989. Long-distance dependencies, constituent structure, and functional uncertainty. In Mark Baltin & Anthony Kroch (eds.), Alternative conceptions of phrase structure, 17–42. Chicago: University of Chicago Press. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 137–165).")]
#refitem[#text("Keenan, Edward L. 1976. Towards a universal definition of subject. In Charles N. Li (ed.), Subject and topic, 303–333. New York: Academic Press.")]
#refitem[#text("Lebeaux, David. 1983. A distributional difference between reciprocals and reflexives. Linguistic Inquiry 14(4). 723–730.")]
#refitem[#text("Li, Charles N. & Sandra A. Thompson. 1981. Mandarin Chinese: A functional reference grammar. Berkeley/Los Angeles: University of California Press.")]
#refitem[#text("Lidz, Jeffrey & William J. Idsardi. 1998. Chains and phonological form. University of Pennsylvania Working Papers in Linguistics 5. 109–125.")]
#refitem[#text("Lødrup, Helge. 2014. How can a verb agree with a verb? Reanalysis and pseudocoordination in Norwegian. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’14 conference, 367–386. Stanford: CSLI Publications.")]
#refitem[#text("Manning, Christopher D. 1996. Ergativity: Argument structure and grammatical relations (Dissertations in Linguistics). Stanford: CSLI Publications.")]
#refitem[#text("Mohanan, K. P. 1983. Functional and anaphoric control. Linguistic Inquiry 14. 641–674.")]
#refitem[#text("Müller, Stefan & Stephen Wechsler. 2014. Lexical approaches to argument structure. Theoretical Linguistics 40(1–2). 1–76. DOI: 10.1515/tl-2014-0001.")]
#refitem[#text("Niño, María-Eugenia. 1997. The multiple expression of inflectional information and grammatical architecture. In Francis Corblin, Danièle Godard & Jean-Marie Marandin (eds.), Empirical issues in syntax and semantics 1, 127–147. Bern: Peter Lang.")]
#refitem[#text("O’Grady, William. 2012. Three factors in the design and acquisition of language. Wiley Interdisciplinary Reviews: Cognitive Science 3. 493–499. DOI: 10.1002/wcs.1188.")]
#refitem[#text("Polinsky, Maria. 2000. Tsez beginnings. In Proceedings of the 25th annual meeting of the Berkeley Linguistics Society: Special session on Caucasian, Dravidian, and Turkic linguistics, 14–29. Berkeley: Berkeley Linguistics Society.")]
#refitem[#text("Polinsky, Maria & Eric Potsdam. 2002. Backward control. Linguistic Inquiry 33. 245–282. DOI: 10.1162/002438902317406713.")]
#refitem[#text("Polinsky, Maria & Eric Potsdam. 2006. Expanding the scope of control and raising. Syntax 9. 171–192. DOI: 10.1111/j.1467-9612.2006.00090.x.")]
#refitem[#text("Polinsky, Maria & Omer Preminger. 2019. The Agreement Theta Generalization. Glossa: A Journal of General Linguistics 4(1). 102.")]
#refitem[#text("Pollard, Carl & Ivan A. Sag. 1987. Information-based syntax and semantics. Stanford: CSLI Publications.")]
#refitem[#text("Pollard, Carl & Ivan A. Sag. 1994. Head-Driven Phrase Structure Grammar. Chicago: University of Chicago Press & CSLI Publications.")]
#refitem[#text("Radford, Andrew. 2009. Analysing English sentences: A minimalist approach. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511801617.")]
#refitem[#text("Reuland, Eric. 2011. Anaphora and language design. Cambridge, MA: The MIT Press.")]
#refitem[#text("Rizzi, Luigi. 2016. The concept of explanatory adequacy. In Ian Roberts (ed.), The Oxford handbook of universal grammar, 97–113. Oxford: Oxford University Press. DOI: 10.1093/oxfordhb/9780199573776.013.5.")]
#refitem[#text("Roberts, Ian. 2011. Head movement and the Minimalist Program. In Cedric Boeckx (ed.), The Oxford handbook of linguistic Minimalism, 195–219. Oxford: Oxford University Press. DOI: 10.1093/oxfordhb/9780199549368.013.0009.")]
#refitem[#text("Sadler, Louisa. 2016. Agreement in Archi: An LFG perspective. In Oliver Bond, Greville G. Corbett, Marina Chumakina & Dunstan Brown (eds.), Archi: Complexities of agreement in cross-theoretical perspective, 150–183. Oxford: Oxford University Press. DOI: 10.1093/acprof:oso/9780198747291.003.0006.")]
#refitem[#text("Sadler, Louisa & Andrew Spencer. 2001. Syntax as an exponent of morphological features. In Geert Booij & Jaap van Marle (eds.), Yearbook of morphology 2000, 71–96. Dordrecht: Kluwer Academic Publishers. DOI: 10.1007/978-94-017-3724-1_4.")]
#refitem[#text("Safir, Ken. 2008. Coconstrual and narrow syntax. Syntax 11. 330–355. DOI: 10.1111/j.1467-9612.2008.00117.x.")]
#refitem[#text("Schachter, Paul. 1976. The subject in Philippine languages: Actor, topic, actor-topic, or none of the above? In Charles N. Li (ed.), Subject and topic, 491–518. New York: Academic Press.")]
#refitem[#text("Sells, Peter. 2000. Negation in Swedish: Where it’s not at. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’00 conference, 1–19. Stanford: CSLI Publications.")]
#refitem[#text("Sells, Peter. 2001. Structure, alignment and optimality in Swedish. Stanford: CSLI Publications.")]
#refitem[#text("Sells, Peter. 2004. Syntactic information and its morphological expression. In Louisa Sadler & Andrew Spencer (eds.), Projecting morphology, 187–225. Stanford: CSLI Publications.")]
#refitem[#text("Sells, Peter. 2006. Using subsumption rather than equality in functional control. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’06 conference, 455–473. Stanford: CSLI Publications.")]
#refitem[#text("Simon, Herbert A. 1962. The architecture of complexity. Proceedings of the American Philosophical Society 106(6). 467–482. DOI: 10.1007/978-3-642-27922-5_23.")]
#refitem[#text("Spencer, Andrew. 2013. Lexical relatedness: A paradigm-based model. Oxford: Oxford University Press.")]
#refitem[#text("Wechsler, Stephen & I Wayan Arka. 1998. Syntactic ergativity in Balinese: An argument structure based theory. Natural Language & Linguistic Theory 16. 387–442. DOI: 10.1023/A:1005920831550.")]
#refitem[#text("Zaenen, Annie & Ronald M. Kaplan. 1995. Formal devices for linguistic generalizations: West Germanic word order in LFG. In Jennifer S. Cole, Georgia M. Green & Jerry L. Morgan (eds.), Linguistics and computation, 3–27. Stanford: CSLI Publications. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 215–240).")]
#refitem[#text("Zeijlstra, Hedde. 2015. The morpho-syntactic realization of negation. In Artemis Alexiadou & Tibor Kiss (eds.), Syntax — Theory and analysis. An international handbook, 274–308. Berlin: De Gruyter Mouton.")]
