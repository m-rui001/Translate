#import "../template.typ": *

// 与 template.typ 中的 refitem 版式一致（兼容当前 Typst 对长度参数的要求）
#let refitem(body) = block(width: 100%, above: 0pt, below: 0.42em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.3em, justify: false, leading: 0.72em)
  #set text(size: 8.9pt)
  #body
]

// 更简句法（SiSx）的多层属性—值矩阵（AVM）：左侧竖线模拟方括号
#let savm(..rows) = block(above: 0.35em, below: 0.35em, align(center, {
  let rs = rows.pos()
  table(
    columns: (auto, auto),
    align: (left + horizon, left + horizon),
    stroke: none,
    inset: (x: 0.55em, y: 0.13em),
    table.vline(x: 0, start: 0, end: rs.len(), stroke: 0.8pt + luma(30)),
    table.vline(x: 2, start: 0, end: rs.len(), stroke: 0.8pt + luma(30)),
    ..rs.map(r => (
      text(weight: "bold", size: 9.0pt, r.at(0)),
      text(size: 8.9pt, r.at(1))
    )).flatten()
  )
}))

// 引文块
#let qblock(body) = block(
  width: 100%, inset: (left: 1.5em, right: 1.0em), above: 0.45em, below: 0.55em,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.76em, spacing: 0.5em)
  #set text(size: 9.4pt, fill: luma(45))
  #body
]

#chap(42, [LFG 与更简句法])
#byline[朱塞佩·瓦拉斯金（Giuseppe Varaschin）]
#affil[柏林洪堡大学（Humboldt-Universität zu Berlin）]

#abstract[
词汇功能语法（Lexical Functional Grammar, LFG）（Kaplan & Bresnan 1982）与更简句法（Simpler Syntax, SiSx）（Culicover & Jackendoff 2005）这两种理论都源于对主流生成语法（Mainstream Generative Grammar, MGG）（Chomsky 1957, 1965, 1981, 1995）的概念与形式假设的不满。由于起源相似，LFG 与 SiSx 有许多共同点：短语结构在解释语言现象中的作用被削弱，采用基于约束的形式体系，承认语法功能具有自主的表征。但两种方法之间也存在关键差异，这些差异涉及语言学中一些最活跃的议题，例如词汇的性质以及形式语法在解释语言判断中的作用。本章旨在比较这两种 MGG 的替代方案，突出它们在理论与经验问题上的差异与相似之处。
]

#block(width: 100%, above: 0em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #set text(size: 8.4pt, fill: luma(85))
  Giuseppe Varaschin. 2023. LFG and Simpler Syntax. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 2029–2067. Berlin: Language Science Press. DOI: 10.5281/zenodo.10186052.
]

#sec[引言]

本章旨在对词汇功能语法（LFG）与更简句法（SiSx）作一比较。从历史上看，这两种理论都诞生于对主流生成语法（MGG）（Chomsky 1957, 1965, 1981, 1995）的概念与形式假设的不满。由于起源相似，LFG 与 SiSx 有许多共同点：短语结构在解释语言现象中的作用被削弱，采用基于约束的形式体系，承认语法功能具有自主的表征，等等。但两者之间也存在关键差异，这些差异涉及语言学中一些最活跃的议题，例如词汇的性质以及语法在解释语言判断中的作用。

第 2 节简要概述更简句法假说（Simpler Syntax Hypothesis, SSH）。第 3 节阐明 SiSx 与 LFG 共有的一些目标与架构假设，以及两种方法之间的一些重要理论差异。第 4 节讨论 SiSx 所设定的构式词库（constructional lexicon）的动因；这种词库并不遵循 LFG 的词汇完整性原则（Bresnan & Mchombo 1995）。第 5 节考察不属于语法的约束所起的作用，并将 SiSx 与一种 LFG 替代方案进行比较。第 6 节总结 LFG 与 SiSx 可以相互学习之处。

在全章中，我假定读者对比较中 LFG 一侧已有基本了解，而主要着力解释 SiSx 方法。后者的基本文献是 Culicover & Jackendoff (2005)，但我也会自由地引用 Jackendoff (2002, 2010)、Jackendoff & Audring (2019) 以及 Culicover (2009, 2013b, 2021)。

#sec[更简句法假说]

与其他句法理论一样，SiSx 试图描述并解释语言使用者建立意义与声音（或手势）之间对应关系的能力。使其成为一家的，是这样一种主张：这种对应关系应当尽可能精简——也就是说，只有当其他因素（例如语义、韵律、加工）不足以解释手头现象时，才应当诉诸句法。这一主张体现为更简句法假说（Culicover & Jackendoff 2005: 5）：

#ex(1)[
  #block(width: 100%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.74em)
    #text(weight: "bold")[更简句法假说（SSH）]\
    #text(size: 9.4pt)[
      最具解释力的句法理论，是那种只赋予在音系与意义之间起中介作用所必需的最小结构的理论。
    ]
  ]
]

若采用 Chomsky (1965) 关于描述充分性与解释充分性的概念，SSH 所表达的是：给定某一语言 #box($L$) 的一组描述充分的语法，理论家应当选择（即更具解释力的）那一种，是赋予 #box($L$) 的表达更少结构的那一种。因此，SSH 更青睐表征经济性（Chomsky 1991, Trotzke & Zwart 2014），而非其他意义上的简单性，例如使可能语法的类别最小化，或使具体语法中的原则数目最小化。后两个目标自原则与参数框架（Chomsky 1973, 1981, 1995）出现以来，一直是 MGG 的主要驱动力。

作为一个例子，可以把 SiSx 赋予英语句子 Hector might give the cake to Bianca 的 (2b) 中相对平坦的成分结构，与 (2a) 中的 MGG 变体作对比；后者基于被广泛采用的动词短语壳（VP-shell）分析（Larson 1988, Kratzer 1996, Hale & Keyser 1993, Chomsky 1995）：

#ex(2)[
  #grid(columns: (1.7em, 1fr), column-gutter: 0.4em, row-gutter: 0.7em, align: (left + top, center + top),
    [a.], ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 0.72, (
      [IP],
      ([DP], [Hector#sub[1]]),
      ([I′],
        ([I], [might]),
        ([VoiceP],
          ([DP], [$t_1$]),
          ([Voice′],
            ([Voice], [give#sub[2]]),
            ([VP],
              ([DP], [the cake]),
              ([V′],
                ([V], [$t_2$]),
                ([PP], [to Bianca])
              )
            )
          )
        )
      )
    ))),
    [b.], ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 0.9, (
      [S],
      ([NP], [Hector]),
      ([Aux], [might]),
      ([VP],
        ([V], [give]),
        ([NP], [the cake]),
        ([PP], [to Bianca])
      )
    )))
  )
]

MGG 之所以选择像 (2a) 这样的结构，是因为生成这些结构的语法比生成 (2b) 的语法包含更少的原则#box[#footnote[认为 (2a) 意味着更具限制性的语法形式体系的看法大概并不正确。正如 Kornai & Pullum (1990) 所表明的，一旦引入空成分，X′ 理论就等价于可以生成像 (2b) 这样结构的任意上下文无关语法。类似的考虑也适用于 X′ 理论的最简主义后继者（参看 Chomsky 1995）。]]（并且据称更具限制性）。其想法是，(2a) 遵循一种跨语言几乎不变的、普遍的结构构建蓝图——它强制严格的二叉分支、向心性以及中心语之间的固定顺序。此外，(2a) 中短语的层级组织在语义上是透明的，反映了一种普遍的角色层级：施事高于主题，主题高于目标，目标高于修饰语（见 Baker 1997）。

然而，结构本身在 (2b) 中显然简单得多：(2b) 的嵌入层次更少（只有两层），没有空的功能投射（例如 VoiceP），也没有语音上为空素的成分（语迹或被删除的复制成分）。给定一个足够灵活的接口，(2a) 也可以与语义结构层（Jackendoff 1990）建立对应。 (2a) 声称反映的那些语义性质，可以在这个层级上得到更自然的表征；而该层级本身就是为了解释远远超出窄句法所能表达#box[#footnote[即使是 (2a) 中丰富的结构，也无法编码如下推论：Hector 是蛋糕的来源（除了是 give 的施事之外），或者蛋糕是通常用于食用的制品。后者会影响评价性形容词的解释：a good cake 是指好吃的蛋糕（Pustejovsky 1995）。短语结构形式体系没有自然的方式来表征这一点。]]的推论而独立需要的。因此，在表征 (2a) 与 (2b) 之间——前者展示原则的简单性，后者展示结构的简单性——SSH 推荐 (2b)。

追求 SSH（而非其他简单性标准）的一个理论理由是：它使句法结构更接近可以直接从输入推断出的东西，从而减轻语言学习者的任务（参看 Culicover 1998, 1999, Jackendoff 2011a）。儿童对于 (2a) 所假设的语迹和空成分没有直接证据。正如 Chomsky (1982: 19) 所指出的，这会引发刺激贫乏问题，从而需要诉诸更丰富的普遍语法（UG）。SiSx 设定越具体的结构，就越有助于实现更精简的 UG 这一最简主义工程（参看 Chomsky 2005, Hornstein 2009）。

除了更具解释力之外，选择更简单的结构在描述上也比基于像 (2a) 那样丰富而统一的表征的方案更充分。例如，经典的成分性测试只为 (2b) 中所示的主要成分划分提供动机：VP、PP、NP 等等。SSH 的经验优势还体现在对具体语言现象的解释上（其中一些将在第 4、5 节提及）。对 SiSx 分析的大多数论证都具有如下形式：

#qblock[
  给定某种为复杂句法结构提供了所谓证据的现象，仍然存在大量明显涉及语义或语用因素的例子，而在这些例子中，此类因素 \[……\] 不可能被统一地编码进一个合理的句法层级 \[……\]。因此，概括性表明：给定一个合适的句法—语义接口解释，该现象的所有情况都可以依据语义/语用的相关性质得到说明；从而句法中不需要任何复杂化。（Culicover & Jackendoff 2005: 5）
]

这段话清楚地表明，SSH 回避任何仅仅为了提供向语义的统一映射而设定的隐性结构。这意味着，SiSx 拒斥 MGG 的句法中心架构——即认为句法是语言组合丰富性的唯一承担者的观点（Culicover & Jackendoff 2005: 17）——也拒斥接口一致性（Interface Uniformity）假设，即认为句法与语义之间的接口是完全透明的观点（Culicover & Jackendoff 2005: 47）。

作为一种替代，SiSx 采纳了 Jackendoff (2002) 的并行架构（Parallel Architecture）。根据这一架构，语言结构由（至少）三个独立的形式系统决定：音系、句法和语义。此外，SiSx 从 LFG 借来了为语法功能设立独立句法层的想法：GF 层（GF-tier）（Culicover & Jackendoff 2005: 第 6 章）。这些系统中的每一个都由其自身特有的基本单位和形成规则定义，并通过或松或紧的接口与其他系统相连：

#figblock(1, [SiSx 的并行架构], {
  align(center, canvas(length: 1cm, {
    let bx(cx, w, t) = {
      draw.rect((cx - w/2, -0.55), (cx + w/2, 0.55), stroke: 0.6pt + luma(30))
      draw.content((cx, 0), text(size: 8.4pt, t))
    }
    let bi(x1, x2) = draw.line((x1, 0), (x2, 0),
      mark: (start: "<", end: ">", fill: luma(20), scale: 0.5), stroke: 0.6pt + luma(30))
    bx(0.0, 2.9, [音系结构])
    bx(3.6, 2.9, [句法结构])
    bx(6.7, 1.75, [GF 层])
    bx(9.4, 2.9, [语义结构])
    bi(1.5, 2.1)
    bi(5.1, 5.8)
    bi(7.6, 7.9)
    draw.bezier((4.85, 0.6), (5.6, 1.8), (8.2, 1.8), (8.95, 0.6),
      mark: (start: "<", end: ">", fill: luma(20), scale: 0.5), stroke: 0.6pt + luma(30))
    draw.bezier((0.7, -0.6), (2.8, -1.95), (9.2, -1.95), (10.5, -0.6),
      mark: (start: "<", end: ">", fill: luma(20), scale: 0.5), stroke: 0.6pt + luma(30))
  }))
})

一个合式的句子必须在每个层级上都是合式的，并且各接口之间的链接#box[#footnote[接口链接是合式的，当且仅当它实例化了语法中的某个词位或构式：例如，(3) 中由下标 1 标出的链接符合 Mary 的词条所规定的内容。SiSx 表征词位和构式的方式将在第 4 节讨论。]]也必须是合式的。一个简化的例子见 (3)，其中自然数#box[#footnote[在全章中，我将采用 Culicover (2021) 用来表征语言对象以及这些对象必须满足的约束的 AVM 记法。为方便起见，SEM 的形式体系将是 Montague (1974) PTQ 的简化版本，并附加（隐含的）事件语义。题元谓词（agent、patient 等）是 Parsons (1990) 中个体与其所参与事件之间关系的缩写。因此，(3) 中的 SEM 层等价于 #box($exists e [ "kiss′"(e) & "Agent′"(e, "mary") & "Patient′"(e, "john") & "past′"(e) ]$)。]]表示各成分之间的接口链接：

#ex(3)[
  #savm(
    ("PHON", [mɛəri#sub[1] \#kɪs#sub[2]+d#sub[3] \#ʤɒn#sub[4]]),
    ("SYN", [ [S NP#sub[1] [VP V#sub[2] - past#sub[3] NP#sub[4]]] ]),
    ("GF", [ [pred GF#sub[1] > GF#sub[4]]#sub[2] ]),
    ("SEM", [ past′#sub[3] (kiss′#sub[2] (agent: mary#sub[1], patient: john#sub[4])) ])
  )
]

(3) 中的结构表示句子 Mary kissed John。这个形式体系中最不透明的方面大概是 GF 层。该层级的基本单位是 pred（syntactic predicate 的缩写，即句法谓词），它包含一个按顺序排列的句法论元位置序列（不包括附加语）。这些位置并没有明确标注主语或宾语这样的语法功能名称。出于第 4 节将阐明的原因，这些概念是通过关系来定义的：pred 的第一 GF、pred 的第二 GF，等等。GF 的排序由功能层级决定，其根源在于关系语法（Relational Grammar）（Perlmutter & Postal 1977, 1983）以及 Keenan 和 Comrie (1977) 的工作。

此外还要注意，SYN 中没有任何东西表明 (3) 中的 NP#sub[1] 对应于字符串 Mary——这一信息是音系的，因此只表征在 PHON 中。于是，像 (2b) 那样的树中的末端字符串严格说来并不属于句法结构。这种在音系形式、句法形式和语义形式之间的区分，在分布式形态学（Halle & Marantz 1994, Marantz 1997）以及建立在 Curry (1963) 的显层语法（phenogrammar）与隐层语法（tectogrammar）区分之上的各种范畴语法变体中已经有所预示（例如 Oehrle 1994, Mihaliček & Pollard 2012）。

为了刻画语言各子系统的内部运作以及这些系统如何相互作用，SiSx 放弃了推导这一形式手段，转而采用约束（或者用 Jackendoff & Audring (2019) 的术语来说，图式（schema））。正如我们在下一节将看到的，这一点以及上面提到的许多其他要点都与 LFG 相同。SiSx 还大量借鉴了 HPSG（Pollard & Sag 1994, Müller et al. 2021, Przepiórkowski 2023 [本卷]），这一点在第 4 节将变得尤其清楚。

#sec[目标与假设]

在所有非转换句法理论中，就纲领性抱负和架构假设而言，SiSx 与 LFG 大概是最接近的两种理论。这些抱负和假设大多源于对 Jackendoff (2007b: 第 2 章) 所指出的生成语法两大奠基主题的坚持：心理主义（mentalism）与组合性（combinatoriality）。

心理主义认为，语言是个别说话者心智/大脑的产物。SiSx 与 LFG 都承诺一种特别强版本的心理主义，Bresnan & Kaplan (1982) 与 Kaplan & Bresnan (1982) 追随 Chomsky (1965: 9) 将其称为能力假说（Competence Hypothesis）。这一假说认为，同一套知识构成了每一种与语言相关的行为（例如说话、阅读、学习）的基础。在这种方法中，语言学家的理论构造不仅在最抽象的意义上具有心理真实性，而且必须被整合进关于真实说话者实际如何加工和习得语言的说明之中。

LFG 与 SiSx 共有的生成语法第二个奠基主题是组合性：即认为语言知识体现为一个有限的规则系统，它定义（或“生成”）一个无界的有结构表达集合。语言学家对这些规则的明确表述（即语法）理想上必须蕴含所有被说话者判断为可接受的句子都是合式的——并且在“核心语法”的纯粹表现与“边缘数据”之间不作原则性的区分（Culicover 1999）。

与这些承诺相一致，LFG 和 SiSx 试图以如下方式刻画人类语言能力：（i）心理上可信，力求使语言学理论与关于心智/大脑结构和功能的知识优雅地整合（Bresnan 1978, Jackendoff 2011b）；（ii）在形式上与描述上充分，以足够的精确度表征不同颗粒度的概括。LFG 与 SiSx 强调这些目标的不同方面（例如，LFG 更关注形式基础，而 SiSx 更关注心理与生物学基础）。本节余下部分概述两种理论在实现这些目标时趋同与分歧的一些方式。

#subsec[语法的结构]

对心理主义和组合性的承诺，使 SiSx 与 LFG 在语法的总体结构上得出了相似的结论。请把上文的图 1（其中包含 SiSx 的架构）与下面 LFG 的架构作比较：

#figblock(2, [LFG 架构], {
  align(center, canvas(length: 1cm, {
    let bx(cx, w, t) = {
      draw.rect((cx - w/2, -0.45), (cx + w/2, 0.45), stroke: 0.6pt + luma(30))
      draw.content((cx, 0), text(size: 8.8pt, t))
    }
    let ar(x1, x2, lab) = {
      draw.line((x1, 0), (x2, 0),
        mark: (end: ">", fill: luma(20), scale: 0.5), stroke: 0.6pt + luma(30))
      draw.content(((x1 + x2) / 2, 0.38), text(size: 8.4pt, lab))
    }
    bx(0.0, 1.75, [音系])
    bx(2.75, 2.15, [c-结构])
    bx(5.75, 2.15, [f-结构])
    bx(8.75, 2.15, [s-结构])
    ar(0.92, 1.64, [π])
    ar(3.86, 4.64, [φ])
    ar(6.86, 7.64, [σ])
  }))
})

上面两种架构之间最显著的相似之处在于，它们都遵循 Jackendoff (1997)#box[#footnote[实际上，LFG 的一般架构有若干不同版本，可追溯到 Kaplan (1987)（Ash 2006, Findlay 2016, Dalrymple & Findlay 2019 等），但它们在图 2 的基本要点上都是一致的。图 2 最显著的遗漏是 Butt et al. (1997) 提出、随后为 LFG 内大多数研究者所采纳的独立的 a-结构（论元结构）成分。]] 所定义（Representational Modularity）：

#qblock[
  总的想法是，心智/大脑以某种有限数量的不同表征格式或“心智语言”来编码信息。这些“语言”中的每一种都是一个形式系统，拥有其专属的基本单位和组合原则，从而按照熟悉的生成方式定义一个无限的表达集合。对于每一种这样的格式，心智/大脑中都有一个模块负责它。（Jackendoff 1997: 41）
]

在两种理论中，音系的基本单位都是诸如音段（或其特征分解）和音节这样的东西。句法中的成分结构由句法范畴（例如 V、N、VP 和 Aux）及其支配与先序关系构建，就像在上下文无关语法中那样。GF 层和 f-结构的基本单位是句法谓词及其论元。语义（至少）由实体、事件、属性和关系组成。这些模块通过系统的对应关系彼此相连。在这个意义上，图 1 和图 2 中的架构可以称为对应架构（correspondence architectures）。

这种对应架构使 LFG 与 SiSx 区别于诸如 HPSG（Pollard & Sag 1994, Przepiórkowski 2023 [本卷]）和 SBCG（Sag 2012）这样的基于符号（sign-based）的理论。后者使用同一种数据结构来建模语言对象的所有方面：即组织在 AVM 中的有类型特征。不同类型的信息不是通过模块化对应关系相互关联，而是作为同一符号不同属性的值而相互关联。HPSG/SBCG 的设计并没有表明音系、句法和语义是自主的组合系统。组合性只作为整体符号的层面存在（例如在像 dtrs 这样的特征中，其取值为符号列表，而不是句法节点）。

尽管 SiSx 与 HPSG/SBCG 一样使用 AVM 来表征语言对象的所有方面，但其基本本体论要接近 LFG 得多：每个语言层级都被设想为自身独立的自主形式系统。正如在 LFG 中一样，这需要设定对应原则，把各个系统独立定义的对象联系起来。

然而，LFG 与 SiSx 对这些对应关系的理解不同。在 LFG 中，不同类型的结构通过图 2 中的投射函数 π、φ 和 σ 相互关联。这种映射允许用函数定义域中的元素来定义函数值域中元素的描写。例如，函数 φ——其定义域和值域分别是 c-结构节点和 f-结构——允许从 c-结构构型中“读出”f-结构的属性。

这一点在 LFG 的带标注短语结构规则中得到了关键性的利用。例子见 (4)，其中“∗”代表与规则中其上方的元素相匹配的节点，而 M 是母亲函数（mother-of function）（Kaplan 1995: 18）：

#ex(4)[
  #grid(columns: (auto, auto, auto), column-gutter: 1.2em, align: (left + top, center + top, left + top),
    [S], [$arrow.r$],
    grid(columns: (auto, auto), column-gutter: 1.0em, row-gutter: 0.3em, align: center,
      [NP], [VP],
      [$ (phi (M (∗)) "subj") = phi (∗) $], [$ phi (M (∗)) = phi (∗) $]
    )
  )
]

这条规则使人们能够从 Anna wrote books 的 c-结构（假定 Anna 词条上的标注）推出 (5) 中的对应关系：

#ex(5)[
  #grid(columns: (auto, auto, auto), column-gutter: 1.0em, align: horizon,
    ctreebox(above: 0.1em, below: 0.1em, ctree((
      [S],
      ([NP], [Anna]),
      ([VP], [wrote books])
    ))),
    box[$arrow.r$],
    fs(("subj", fs(("pred", "‘Anna’"))))
  )
]

由于 φ 是一个（全）函数，它要求定义域中的所有元素都被映射到值域中的元素。这意味着每一个 c-结构节点——甚至对应于附加语的节点——都必须被指派一个特定的 f-结构。

另一方面，在 SiSx 中，不同类型结构之间的对应关系不是函数性的，而仅仅是关系性的。因此，并不存在任何一个层级的属性从另一个层级的属性“投射”出来的意义，就像在 LFG 中 f-结构从 c-结构投射出来那样。从 SiSx 的角度看，这看起来像是 MGG 句法中心主义的残余。请比较与 LFG 的带标注短语结构规则 (4) 等价的 SiSx 规则 (6)（斜体表示该元素是一个变量，而不是其所属范畴的具体成员）：

#ex(6)[
  #savm(
    ("SYN", [ [S NP#sub[1] VP#sub[2]]#sub[3] ]),
    ("GF", [ [pred GF#sub[1] > ...]#sub[2,3] ])
  )
]

与 (4) 一样，(6) 表达了这样的信息：VP 的姐妹节点对应一个主语（即 pred 中排序最高的 GF）。但与 (4) 不同，(6) 不是一条短语结构规则：它是一条对应规则，定义在 SYN 和 GF 层上各自独立的良构表征之上。没有任何层级对其他层级具有优先性，这一点由同指标记法的对称性所暗示。由于结构层级被允许具有更大的独立性，它们之间的映射也可以被视为只是部分的。这避免了所有 SYN 中的节点都必须对应于 GF 层上的单位的蕴含。下面我将回到这一更宽松要求的某些积极后果。

尽管存在这些差异，LFG 和 SiSx 都从对应架构的一般优势中受益：与句法中心模型相比，对应架构更适合与关于其他认知能力的理论相整合（Bresnan (1993: 45) 暗示了这一点，但完整的论证见 Jackendoff (2007a, 2011b)）。可以确定的是，心智包含非语言表征之间的关系。例如，视觉与触觉信息与对物体空间结构的模态无关理解相关（Marr 1982）。而这一空间结构又与语言相关联，使我们能够谈论我们所感知到的东西（Jackendoff 1987, Landau & Jackendoff 1993）。动作也受空间引导，需要空间结构与编码动作模式的图式之间的接口。认为这些表征中的任何一个是从其他表征通过算法推导出来的，都毫无意义——毋宁说，它们是通过模块化对应关系相互关联的。

在这个意义上，LFG 与 SiSx 的对应架构把语言的内部成分视为“彼此相连的方式，与语言同心灵其他部分相连的方式相同，也与其他心智能力彼此相连的方式相同”（Jackendoff & Audring 2019: 8）。尽管关于这类连接如何运作的许多细节仍不清楚，但 LFG 和 SiSx 似乎比选择句法中心推导式设计的 MGG 更适合与认知科学进行富有成果的跨学科对话。

#subsec[语法功能的作用]

在任何理论中，语法功能（GF）都充当一类表层句法属性（例如线性顺序、格标记）与语义角色之间的抽象“关联项”。MGG 假设这些抽象 GF 以与句法分组相同的格式表征——也就是说，GF 被当作成分结构构型的附带现象。MGG 观点的早期表述见于 Chomsky (1965: 68–74)，他声称主语和宾语这样的概念可以普遍地用 (7) 中的结构位置来定义：

#ex(7)[
  #grid(columns: (1fr, 1fr), column-gutter: 1.2em, align: horizon,
    ctreebox(above: 0.1em, below: 0.1em, ctree((
      [S],
      ([NP], [主语]),
      ([VP], [谓语])
    ))),
    ctreebox(above: 0.1em, below: 0.1em, ctree((
      [VP],
      ([V], [主动词]),
      ([NP], [宾语])
    )))
  )
]

LFG 与 SiSx 出于相似的理由都拒斥这种 UG 的构型设计。考虑它对 (8) 中英语句子所蕴含的内容：

#ex(8)[
  Brad seems to like Janet.
]

在 (8) 中，Brad 的行为像两个谓词的主语：一个是 seem 统领的谓词（它在此建立一致关系），另一个是 like 统领的谓词（它在此获得语义解释）。构型设计要求这些 GF 各自在不同的位置上实现，而 Brad 必须同时占据这些位置。然而，这在典型的短语结构系统中在技术上是不可行的，因为它蕴含多重支配。替代方案是设定一串短语标记，使这些位置在不同阶段被占据，如 (9) 所示：

#ex(9)[
  seems [S Brad [VP to like Janet]] ⇒ [S Brad#sub[i] [VP seems [S #box($t_i$) to like Janet]]]
]

因此，构型设计要求把短语标记映射为短语标记的操作——即句法转换（Chomsky 1957: 44）。不过要注意，这些映射只是在一种并不自然允许多重支配的系统中编码多重支配效果的方式。

尽管这对英语来说似乎可信（在英语中主语通常对应于 (7) 中的构型），但对像俄语这样的语言来说就不那么有吸引力了；俄语的语序更自由，GF 主要通过名词的格词尾来标示。(10) 中俄语 OVS 句子的推导必须像 (11) 那样：

#ex(10)[
  #align(center)[
    #grid(columns: (auto, auto, auto), column-gutter: 1.3em, row-gutter: 0.22em, align: center,
      [俄语], [], [],
      [Vaz-u], [razbila], [Olj-a],
      [vase-acc], [broke], [Olya-nom]
    )
    #v(0.25em)
    #text(size: 8.6pt, fill: luma(75))[（Kallestinova 2007: 30）]
    #v(0.2em)
    #align(center)[‘奥莉娅打破了花瓶’]
  ]
]

#ex(11)[
  [S Olja [VP razbila vazu]] ⇒ [S′ [VP razbila vazu]#sub[i] [S Olja #box($t_i$)]]
  ⇒ [S″ vazu#sub[k] [S′ [VP razbila #box($t_k$)]#sub[i] [S Olja #box($t_i$)]]]
]

(11) 中的主语和宾语在 (7) 所标示的位置基础生成，然后通过滚卷移位（roll-up movement）错位到它们实际发音的位置（参看 Bailyn 2003）。由此得到的结构是一种“似乎性质上相当不同的几类信息”（Kaplan & Zaenen 1989: 137）的表征：一方面是主语和宾语这样的 GF，另一方面是线性顺序、支配关系和句法范畴。

LFG 与 SiSx 以表征模块性为理由拒斥这一点。支配、顺序和句法范畴在短语结构系统中得到自然表征，但 GF 的组织具有不同的形式属性（例如多重支配），这为设定一个独立成分提供了理由。这就是 SiSx 中的 GF 层和 LFG 中的 f-结构。(8) 的 SiSx 分析概略地展示在 (12) 中（从现在起，时态将被忽略，PHON 简化为正字法）：

#ex(12)[
  #savm(
    ("PHON", [Brad#sub[1] seems#sub[2] to like#sub[3] Janet#sub[4]]),
    ("SYN", [ [S NP#sub[1] V#sub[2] [VP V#sub[3] NP#sub[4]]] ]),
    ("GF", [ [pred GF#sub[1]]#sub[2] [pred GF#sub[1] > GF#sub[4]]#sub[3] ]),
    ("SEM", [seem′#sub[2] (like′#sub[3] (experiencer: brad#sub[1], theme: janet#sub[4]))])
  )
]

在 GF 层中，GF#sub[1]（对应于 Brad）同时受与 seem 相联的 pred 和与 like 相联的 pred 的双重支配。这种对多重支配的直接编码——它也是 LFG 对提升的功能控制分析的核心（见 Bresnan 1982a）——使得像 (9) 这样的转换成为不必要。

同样，SiSx 和 LFG 中 GF 的自主性也使得在不指定句法构型或线性顺序的情况下陈述 GF 与 SYN 之间的映射成为可能。因此，对于像俄语这样的从属标记语言，GF 可以直接与带有相应格形态的名词相连，如 (13) 所示（Culicover 2009: 154）：

#ex(13)[
  #grid(columns: (1.7em, auto), column-gutter: 0.4em, row-gutter: 0.45em, align: (left + top, left + top),
    [a.], savm(
      ("SYN", [ [S ... N-nom#sub[1] ...]#sub[2] ]),
      ("GF", [ [pred GF#sub[1] > ...]#sub[2] ])
    ),
    [b.], savm(
      ("SYN", [ [S ... N-acc#sub[3] ...]#sub[4] ]),
      ("GF", [ [pred GF > GF#sub[3] ...]#sub[4] ])
    )
  )
]

这一提议避免了像 (11) 那样的抽象且特设的 MGG 推导，为允准平坦结构开辟了可能。在这个精神下，(10) 的 SiSx 分析可以类似于 (14)。注意，在这种情况下，构型在确定 GF 时不起作用。（这并不意味着它不能在定义信息结构属性时起作用，只是这些属性未在 (14) 中表征。）

#ex(14)[
  #savm(
    ("PHON", [Vaz-u#sub[3] razbila#sub[2] Olj-a#sub[1]]),
    ("SYN", [ [S N-acc#sub[3] V#sub[2] N-nom#sub[1]] ]),
    ("GF", [ [pred GF#sub[1] > GF#sub[3]]#sub[2] ]),
    ("SEM", [break′#sub[2] (agent: olya#sub[1], patient: the-vase#sub[3])])
  )
]

词的部分可以绕过句法携带关于 GF 的信息，这一想法与 LFG 相通（Bresnan 2001）。(13–14) 中概略展示的提议与 Nordlinger (1998) 的建构性格（constructive case）理论特别接近。

尽管动机相似，LFG 的 f-结构与 SiSx 中的 GF 层却具有非常不同的形式属性。其中最显著的是，SiSx 中的 GF 是无标签的；因此，主语和宾语这样的概念不是理论的初始概念。它们是根据论元层级按关系定义的，就像在关系语法中那样（Perlmutter & Postal 1977, 1983）——据 Jackendoff（私人通信）所说，这是 GF 层最直接的灵感来源。第 4.6 节#box[#footnote[Patejuk & Przepiórkowski (2016) 论证类似的举措对 LFG 也有利。继 Alsina (1996) 之后，他们表明大多数 GF 标签都冗余地表示了形态句法和 s-结构中已经可得的信息。借用 HPSG 的想法（Przepiórkowski 2023 [本卷]），他们提议用单一的有序 deps 列表取代 GF 属性，该列表看起来很像 SiSx 的 GF 层。这也允许直接编码功能层级，而功能层级被用于 LFG 对约束（Falk 2001）和控制（Bresnan 1982a）的分析。]]将给出这样做的动机。

GF 层的另一个特点是，它缺乏 LFG 的 f-结构中所具有的无限制嵌套。GF 层中的每个 pred 都被表征为一个自足的单元。并不存在 (12) 中对应于 like 的 pred 嵌在对应于 seem 的 pred 之下的意义。另一方面，LFG 赋予同一句子的 f-结构几乎镜像了其据以投射的 c-结构的层级组织：

#ex(15)[
  $f_1$: #fs(
    ("pred", "‘seem〈xcomp〉subj’"),
    ("subj", $f_2: #fs(("pred", "‘brad’"))$),
    ("xcomp", $f_3: #fs(
      ("pred", "‘like〈subj, obj〉’"),
      ("subj", $f_2$),
      ("obj", $f_4: #fs(("pred", "‘janet’"))$)
    )$)
  )
]

此外，由于 SiSx 并不承诺从 SYN 节点到 GF 层的穷尽映射，GF 的清单可以比 LFG 小得多。只有那些形态句法形式不能揭示其语义角色的元素——例如直接 NP 或 CP 论元——才真正需要在 GF 层上得到表征（Culicover 2021: 第 6 章）。附加语和（大多数）旁格则不是这样，它们的 θ 角色在形态或介词选择上是透明的。例如在英语中，由 near 和 under 引导的 PP 总是表示位置，而由 during 和 after 引导的 PP 则总是被解释为时间。因此，这些元素的对应规则可以直接陈述为 SYN 与 SEM 之间的关系，绕过 GF 层（正如在图 1 中已预示的）。

因此，SiSx 中的 GF 层局限于 LFG 的核心 GF（Bresnan 2001: 96）：subj、obj 和 obj2（关系语法中的关系 1、2、3）。这些正是最有力地证明为 GF 设立一个层级的合理性的 GF，因为它们是诸如一致、提升、被动和结构格标记等现象的典型目标——这些现象都无法用 SEM 与 SYN 之间的直接对应来陈述（Culicover & Jackendoff 2005: 188–189）。LFG 的非核心功能（例如 adj、obl#sub[θ]、comp、xcomp）在 SiSx 中并非必需。

这所表明的是，总的来说，SYN 和 SEM 中存在的大部分丰富性在 GF 层中都不存在，GF 层最终成为一个比 LFG 的 f-结构简单得多的层级。这源于 SiSx 建立在一种比 LFG 所假设的更为激进的表征经济性版本之上——它不仅适用于短语结构，而且适用于语法的所有层级。如果某些对应关系可以陈述为 SYN 与 SEM 之间的直接关系，SiSx 就可以这样做，而无需通过 GF 层进行中介映射。

然而，这之所以可能，只是因为 SiSx 还放弃了接口一致性假设（第 2 节讨论过），该假设在 MGG 中无处不在，并且在 LFG 的对应架构版本（图 2）中依然存在——尽管以轻得多的形式。正是“向语义的映射统一地建立在 GF 基础上”这一想法，迫使 LFG 用与语义相关的 c-结构信息填充 f-结构。

SiSx 对 GF 更为节省的使用，部分地受到 Jackendoff (2011a) 所称的进化约束（evolutionary constraint）的驱动——即认为语法的架构应当与一个可信的进化情景相容。SiSx 的支持者与主流进化心理学家一样，假定人类语言的出现是渐进的，涉及一系列增量的步骤（原始语言），每一步都为此前的一步提供了某种适应优势（Pinker & Bloom 1990, Corballis 2017, Dennett 2017, Fitch 2017, Boeckx 2017, Martins & Boeckx 2019, de Boer et al. 2020）。

鉴于缺乏化石记录，研究这一增量过程各个特定阶段的主要途径之一是逆向工程：即追问语言的哪些成分在整体系统尚未到位时就是有利的（Jackendoff 1999, Jackendoff & Pinker 2005, Progovac 2016）。本着这种精神，Jackendoff (2002: 261) 推测 GF 层大概是“架构中最后发展起来的部分”，因为它的属性不对称地依赖于成分结构和语义系统的存在——也就是说，后两个成分可以在没有 GF 层的情况下存在，但反过来不行。很难把 LFG 的架构——在其中 f-结构对于 c-结构与语义之间的映射至关重要——与这些考虑调和起来。

尽管存在这些差异，要点仍然是：GF 的自主层级（如我们在 LFG 和 SiSx 中所见）有助于语法的总体简化。只要这些层级把句法从以构型方式编码 GF 中解放出来，成分结构就可以变得更加具体。下一节将表明，对于以心理可信性为目标的理论来说，这是一个优势。

#subsec[面向表面的语法与模型论语语法]

与 HPSG（Przepiórkowski 2023 [本卷]）和构式语法（Matsumoto 2023 [本卷]）一样，LFG 与 SiSx 都是面向表面的（surface-oriented）。一个语法模型是面向表面的，如果它设定的句法结构直接与可观察的词串相关联，并且空成分和嵌入层次最少。在 LFG 和 SiSx 中，这种“所见即所得”（WYSIWYG）的特点是对应架构的一个结果——对应架构为编码 GF 和语义关系提供了其他层级——再加上把表征经济性强加于短语结构表征的原则：LFG 中的表达经济性（Economy of Expression）（Bresnan 2001: 91）和 SiSx 中的 SSH。

面向表面性是由心理可信性问题驱动的。空成分不容易从语言输入中检测到。这引出了它们如何被习得（如上文联系 SSH 所讨论的）以及在实时语言加工中如何被推断的问题（见 Sag & Wasow 2011）。共同的结论是，它们不是习得来的，而是构成 UG 的一部分。尽管这一举措确实解决了可学性问题（虽然又引出了这些成分如何在人类中进化的更困难的问题），但它几乎没有回应关于语言加工的担忧。

然而，如果空成分可以基于语言内部证据被推断出来，可学性和加工问题就不会出现。在不可见结构系统性地与可见材料交替出现的情况下，可以说正是如此，例如无界依存构式中的空缺#box[#footnote[对于大多数这类情况，还可以证明带空成分的语法在外延上等价于不带空成分的语法。这实际上把空成分归结为一种记号手段，用来更直接地陈述概括并降低语法的总体复杂度（讨论见 Müller (2018: 第 19 章)）。如果采用像 Chomsky (1951) 那样基于简单性的评价标准，这种记号选择实际上对语言习得有经验后果（类似的观点见 Chomsky (1965: 45)）。]]（见。在这些情况下，LFG 和 SiSx 确实允许把它们作为一种“最后手段”，以维持形式与意义之间映射的概括性（Bresnan 2001: 193; Culicover & Jackendoff 2005: 304）。

空成分在 LFG 和 SiSx 中的地位与它们在 MGG 中的地位非常不同：它们不是转换的残留物，而是直接由约束允准的。这一区分反映了 MGG 的证明论设计与 SiSx、LFG 以及许多其他句法理论的模型论风格之间的对比（Pullum & Scholz 2001, Pullum 2013）。证明论语法（PTG）依赖逐步算法推导的技术，递归地枚举一种语言中无限的合式表达集合。另一方面，模型论语法（MTG）把其基本陈述表述为陈述性约束。满足这些约束的对象（即逻辑学家意义上的模型）就是语法所允准的表达。

PTG 中刻画表达的方式招致了 MGG 文献中经常使用的动态与程序性隐喻。这类说法的毛病在于，不清楚它们在实时加工方面应当意味着什么。其实际后果是，在 MGG 的历史中，能力/运用（competence/performance）的区分逐渐僵化。MTG 的形式体系避免了所有这些问题，使它更适合与加工模型建立更直接的关系（Sag & Wasow 2011, Jackendoff 2007a, 2011b）。由于约束没有固有的方向性，它们可以以任意顺序被调用。从音系的一个片段开始，人们可以经过其向句法和语义的映射，也可以反过来进行。这解释了加工器是“机会主义的”，一旦不同类型的信息变得可用就加以利用（Acuña-Fariña 2016）。它还使 MTG 相对于生成（从语义到音系）和理解（从音系到语义）保持中性。

此外，约束还产生从形式到意义的单调映射——也就是说，不存在抛弃可从结构部分推断出的信息的破坏性操作。这使 MTG 适合处理语言片段的合式性以及剖析的增量性质——这又是心理充分性的另一个理想属性（Cahill & Way 2023 [本卷]）。

SiSx 和 LFG 都可以自然地表述为 MTG（参看 Blackburn & Gardent 1995；一些保留意见见 Pullum 2019）。这对语法的总体架构具有实际后果。正如我们将在下文看到的，在一个成熟的 MTG 中，不再需要坚持词库与语法之间的僵硬区分，因为二者可以用同一种格式来陈述：即作为约束。

#sec[词库的结构]

到目前为止，我主要谈论了 SiSx 和 LFG 如何表征语言对象的结构。本节转向负责允准这些对象的那类约束。一个广泛持有的假设是，这些约束分成两个截然不同的类别，取决于它们是适用于词及其内部部分，还是适用于更大的短语单位。这一观点在 LFG 的词汇完整性原则（Lexical Integrity Principle, LIP）中得到了著名的表述：

#ex(16)[
  #block(width: 100%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.74em)
    #text(weight: "bold")[词汇完整性原则（Bresnan & Mchombo 1995: 181）：]\
    #text(size: 9.4pt)[词由不同的结构元素、按照与句法短语不同的组合原则构建。]
  ]
]

LFG 通过把词库与（短语）语法规则分开来实行 LIP。后者负责新短语的组织，而前者被认为既记录特例，#box[#footnote[在其当代形式中，这一区分可追溯到 Chomsky (1970) 的词汇主义假设。然而，在那个框架中，词汇规则与语法规则之间的划分与约束和算法之间的区分相重叠。在一个 MTG 中——所有规则都陈述为约束——这两类规则只能通过它们所包含的变量类型来区分：词汇约束上的变量范围覆盖类词的成分，语法约束上的变量范围覆盖短语。因此，LIP 就成了一种要求：包含不同类型变量的约束必须涉及根本不同的关系（即“不同的组合原则”）：例如，关于构词的约束不应当提及条目之间的长距离关系，就像短语语法中的那些关系。尽管这一要求在 MTG 背景下是可以表述的，但尚不清楚它是否能得到经验上的辩护。相关讨论见 Bruening (2018)。]]也捕捉已存储条目之间的某些部分规律性（以词汇规则的形式）。

SiSx 则主张，放弃这一区分可以带来很多好处。论证的第一步涉及追问词库是什么。由于心理主义承诺，SiSx 本质上用心理语言学的术语来框定这个问题，把词库视为语言使用者必须学习和存储在长时记忆中的一切。论证接着表明，这样设想的词库必须包含种类繁多的条目，以至于词项与语法规则之间的鲜明区分变得人为（见 Jackendoff 1997, Culicover et al. 2017, Jackendoff & Audring 2019 等）。从词到语法规则的滑坡促使 SiSx 把后者视为词库的一部分，就像构式语法那样（Goldberg 1995, Sag 2012）。在词库和语法同样陈述为约束的 MTG 设计中，这看起来很自然。

词项的典型实例是像 cow 这样的单个词。SiSx 遵循图 1 中的并行架构，将其视为一条接口规则，把一小段音系、一个句法范畴和一个意义联系起来，如 (17) 所示：

#ex(17)[
  #savm(
    ("PHON", [cow#sub[1]]),
    ("SYN", [N#sub[1]]),
    ("SEM", [λx [cow′#sub[1] (x)]])
  )
]

同样的格式可以用来表征具有特异的次范畴化属性、不能从一般联结规则推出的条目。例如，动词 depend 次范畴化一个由 on 引导的 PP 内的 NP，如 (18) 所示：

#ex(18)[
  #savm(
    ("PHON", [depend#sub[1] on#sub[2] φ#sub[3]]),
    ("SYN", [ [VP V#sub[1] [PP P#sub[2] NP#sub[3]]] ]),
    ("SEM", [λy [λx [depend′#sub[1] (experiencer: x, theme: y)]](σ#sub[3])])
  )
]

斜体元素和希腊字母表示有类型变量，它们必须在语境中被实例化，条目才能被允准（Culicover 2021）。正是它们赋予了词项组合潜力。能产的形态得到类似的对待。由于规则形式可以在线计算——而在像土耳其语这样的黏着语中必须在线计算（Hankamer 1989）——我们不能要求每一个规则形式都存储在词库中（Jackendoff 1997, 2002）。因此，规则词缀必须有它们自己的词条，用变量来指明其假定词根的音系、范畴和语义——正如美国结构主义直接成分分析模型也假定的那样（Bloomfield 1933）。(19) 是英语过去时后缀的一个词条。

#ex(19)[
  #savm(
    ("PHON", [φ#sub[2]-ed#sub[1]]),
    ("SYN", [ [V V#sub[2]-past#sub[1]] ]),
    ("SEM", [past#sub[1] (σ#sub[2])])
  )
]

注意，就 SiSx 而言，(18) 中动词的句法组合性与 (19) 中词缀的形态组合性之间没有深层的形式区分。唯一的区别在于 SYN 中变量的性质：(18) 中的 NP#sub[3] 是短语性的，而 (19) 中的 V#sub[2] 不是。因此，SiSx 与 LFG 不同（见 Sadler & Spencer 2004），没有独立的形态成分。

如此设想的词库还应当包含各种各样的多词条目（Culicover et al. 2017）。其中包括在所有层级上材料都完全指明的习语，例如 kick the bucket。在 SiSx 中，这些表达可以作为完整的音系/句法单位存储，并与非组合语义相联，如 (20) 所示。我们知道这个特定的习语实例化了英语 VP 的典范句法结构，因为 kick 像普通动词一样屈折变化（例如 John kicked the bucket、John will kick the bucket 等）。

#ex(20)[
  #savm(
    ("PHON", [kick#sub[1] the#sub[2] bucket#sub[3]]),
    ("SYN", [ [VP V#sub[1] [NP Det#sub[2] N#sub[3]]]#sub[4] ]),
    ("SEM", [λx [die′#sub[4] (patient: x)]])
  )
]

像 (18) 中的动词和 (19) 中的词缀一样，有些习语拥有赋予其自身组合潜力的变量。这类情况如 stab NP in the back、put NP on ice 和 catch NP’s eye。下面是最后一个的一个词条：

#ex(21)[
  #savm(
    ("PHON", [catch#sub[1] φ#sub[2]’s#sub[3] eye#sub[4]]),
    ("SYN", [ [VP V#sub[1] [NP NP#sub[2]-genitive#sub[3] N#sub[4]]] ]),
    ("SEM", [λx [notice′(experiencer: σ#sub[2], theme: x)]])
  )
]

(20) 和 (21) 中的条目对假定语法与词库彻底分离的理论（如 LIP 所规定的那样）造成了一种排序悖论。kick the bucket 和 catch NP’s eye 是 VP 这一信息必须在词库中陈述，因为它们的语义是特异的。然而，生成 VP 的短语结构规则只能在词库之外应用。

除了这些情况之外，词库还必须包括一类构式习语，它们用正常的句法达到不寻常的（即非组合的）语义目的（Jackendoff 1997, 2002）。一个例子是 (22) 中的声音+运动构式（Levin & Rappaport Hovav 1995, Goldberg & Jackendoff 2004）：

#ex(22)[
  The car [VP rumbled past Sue].\
  #text(size: 9.0pt)[$ "go′"("theme": "the-car", "path": "past-Sue", "effect": "rumble′"("the-car")) $]
]

在句法上，(22) 中的 VP 仅仅是一个动词后接一个 PP 的序列。其语义之所以不寻常，是因为该动词不是被解释为作用于 PP 的函子，而是具体说明一种运动的效应，这种效应并没有被句中任何词编码。而且，运动的效应被述谓为那个被解释为受事（theme，即经历运动的实体）的事物。具有这些属性的词条概略地见 (23)。

#ex(23)[
  #text(weight: "bold")[声音+运动构式]（改编自 Culicover 2013b: 42）：\
  #savm(
    ("SYN", [ [VP V#sub[1] PP#sub[2]] ]),
    ("SEM", [λx [go′(theme: x, path: σ#sub[2], effect: σ#sub[1] (x))]])
  )
]

构式习语的特别之处在于，其词条的 SYN 层#box[#footnote[在对应架构中，“有缺陷的”词条缺少某些层级上的项并不令人惊讶。Jackendoff (1997: 94) 指出，有些词有音系、有句法但没有意义（例如虚词），另一些有意义、有音系但没有句法（hello、ouch、yes），甚至还有仅具音系的序列（e-i-e-i-o、inka-dinka-doo、tra-la-la）。所有这些显然都存储在长时记忆中，并且像典型词一样被识别。此外，它们符合英语的音位配列和重音模式。这表明，尽管其中一些没有句法，它们仍然是语言的一部分。把它们排除在词库之外的唯一理由就是句法中心主义——而这一点在 SiSx 和 LFG 中已被放弃。]]完全由与音系毫无关联的变量组成。这使它们比词更像#box[#footnote[正是这一点促使 Asudeh et al. (2013) 提出，像 (23) 这样的习语不是从词条推导出来的，而是从带有模板标注的短语结构规则推导出来的。其他习语，例如 way 构式（如 Sue laughed her way out of the restaurant），则由个别词（在那个例子中是 way）在词库中编码。然而，尚不清楚这一解释如何扩展到像 (20–21) 这样由不连续的形态句法部分指明的习语。篇幅所限，我无法进一步探讨 LFG 基于模板的构式解释的更多细节。]]规则。然而，由于它们的解释不能从一般原则推出，它们必须像词一样被明确学习和存储（见 Culicover 1999）。

下面再给出 SiSx 文献中提出的另外两个构式习语及其相关词条：(24) 表示双及物构式（Jackendoff 1990, Goldberg 1995, Asudeh et al. 2014）；(25) 表示代理构式（Nunberg 1979, Jackendoff 1997, Varaschin 2020），其中 NP 的意义被强制为其字面所指的代理。

#ex(24)[
  #text(weight: "bold")[双及物构式]（改编自 Culicover 2021: 40）：\
  #grid(columns: (1.7em, auto), column-gutter: 0.4em, row-gutter: 0.35em, align: (left + top, left + top),
    [a.], [Brad kicked Janet the ball.],
    [b.], savm(
      ("PHON", [φ#sub[1] φ#sub[2] φ#sub[3]]),
      ("SYN", [ [VP V#sub[1] NP#sub[2] NP#sub[3]] ]),
      ("SEM", [λx. transfer′(source: x, goal: σ#sub[2], theme: σ#sub[3], means: σ#sub[1] (x))])
    )
  )
]

#ex(25)[
  #text(weight: "bold")[代理构式]（改编自 Varaschin 2020: 11）：\
  #grid(columns: (1.7em, auto), column-gutter: 0.4em, row-gutter: 0.35em, align: (left + top, left + top),
    [a.], [I put ⟨book-by ⟩Keynes on the top shelf.],
    [b.], savm(
      ("SYN", [NP#sub[1]]),
      ("SEM", [proxy′(σ#sub[1])])
    )
  )
]

语言中充满了像这样的构式习语（见 Goldberg 1995, Jackendoff 1997, 2008, Culicover 1999）。然而，只要承认它们的存在就使我们承诺存在没有音系、句法上复杂的词项，那么没有什么能阻止我们以同样的方式看待一般的句法规则和接口规则——它们通常被认为是语法的一部分。及物 VP 的上下文无关规则可以被解釋为允准某种带标签节点构型的陈述性图式，如 (26) 所示：

#ex(26)[
  #text(weight: "bold")[及物 VP 构式]（改编自 Jackendoff 2002: 180）：\
  #savm(
    ("SYN", [ [VP V NP] ])
  )
]

就 SiSx 而言，这仅仅是系统所允许的可能性之一：一个没有特异音系或语义、只有按特定构型排列的句法范畴变量的词项。在这一点上，SiSx 偏离了那些要求每一种句法构型都必须与一个意义配对的构式语法变体（例如 Goldberg 1995）。

默认的基于类型驱动的组合性解释原则也可以表征为词项，它们允准句法变量与相应类型的意义变量之间最大程度的概括对应。(27) 表示 Heim & Kratzer (1998) 功能应用规则#box[#footnote[这些关于形式和解释的一般约束不需要被一种语言中的所有合式表达实例化。例如，许多习语就不满足它们。在 SiSx 中，一个语言对象要被允准，只需它的每个项和对应关系完全实例化某个约束即可（Culicover 2021）。这意味着，一个语言对象可以不满足某个给定约束，但只要语法中有另一个它满足的约束，它仍然是合式的。例如，(22) 中的习语不满足 (27) 中的组合性构式。由于存在另一个它满足的（更具体的）构式（即 (23) 中的声音+运动构式），SiSx 预测 (22) 是合式的。]]（其中 X、Y、Z 是取值范围为句法范畴的变量）的两种可能情况。

#ex(27)[
  #text(weight: "bold")[组合性构式]：\
  #grid(columns: (1.7em, auto), column-gutter: 0.4em, row-gutter: 0.4em, align: (left + top, left + top),
    [a.], savm(
      ("SYN", [ [X Y#sub[1] Z#sub[2]] ]),
      ("SEM", [σ#sub[1] (σ#sub[2])])
    ),
    [b.], savm(
      ("SYN", [ [X Y#sub[1] Z#sub[2]] ]),
      ("SEM", [σ#sub[2] (σ#sub[1])])
    )
  )
]

同样，指导联结构式层级的主要直觉——例如 LFG 的词汇映射理论（Bresnan & Kanerva 1989）中的层级——也可以在 SiSx 中被形式化为建立 GF 变量与 SEM 变量之间对应关系的构式。(28) 表示这样一条规则：排序最高的题元论元映射到第一 GF。

#ex(28)[
  #text(weight: "bold")[联结构式]（改编自 Culicover & Jackendoff 2005: 185）：\
  #savm(
    ("GF", [ [pred GF#sub[1] (> ...)]#sub[2] ]),
    ("SEM", [σ#sub[2] (θ: σ#sub[1], ...)])
  )
]

GF 与 SYN 之间的对应关系——在 LFG 中由功能标注完成——也可以陈述为抽象词项。英语中主语和（及物）宾语的典范对应分别是 (29a) 和 (29b)：

#ex(29)[
  #text(weight: "bold")[论元结构构式]：\
  #grid(columns: (1.7em, auto), column-gutter: 0.4em, row-gutter: 0.4em, align: (left + top, left + top),
    [a.], savm(
      ("SYN", [ [S NP#sub[1] VP#sub[2]]#sub[3] ]),
      ("GF", [ [pred GF#sub[1] (> ...)]#sub[2,3] ])
    ),
    [b.], savm(
      ("SYN", [ [VP V#sub[2] NP#sub[1]]#sub[3] ]),
      ("GF", [ [pred GF > GF#sub[1]]#sub[2,3] ])
    )
  )
]

在这种设置中，被动可以看作一种把 GF 层与 SYN 联系起来的更复杂策略，如下面的 (30) 所示。其他语言中改变关系的构式（例如施用构式、反被动）也是如此（Culicover 2009）。

#ex(30)[
  #text(weight: "bold")[被动构式]（改编自 Culicover & Jackendoff 2005: 203）：\
  #savm(
    ("PHON", [φ#sub[1] (by#sub[2] φ#sub[3])]),
    ("SYN", [ [ ... V-passive#sub[1] ([PP P#sub[2] NP#sub[3]]) ]#sub[4] ]),
    ("GF", [ [pred GF#sub[3] > [pred GF]]#sub[1,4] ])
  )
]

(30) 中的构式看起来非常像关系语法对被动化解释的非推导版本（Perlmutter & Postal 1977）。它表达了两个基本直觉：（i）第一 GF（即“逻辑主语”）被“降格”为一个可选的 by 短语（而不破坏该 GF 与其 θ 角色之间的联系，如 (28) 所定义的）；以及（ii）第二 GF 根据 (29a) 像典型主语那样被映射到 SYN。后一个结果是通过在第二 GF 外面再加一对括号#box[#footnote[这也恰好是 SiSx 中 GF 无标签的主要技术原因。如果像在 LFG 中那样用实质性角色（例如 subj、obj）定义 GF，那么对被动这类改变关系的规则作构式解释就涉及把一个功能名称替换为另一个。这会违反单调性以及 Kaplan & Bresnan (1982) 的直接句法编码原则。LFG 通过把被动陈述为一条词汇规则来避免这个问题（Bresnan 1982c）。关于论元结构的词汇解释（如 LFG 中的那种）优于这里概略描绘的 SiSx 构式解释的证据，见 Müller (2013, 2018)。SiSx 中（类似于 LFG 的）被动词汇解释见 Culicover (2021)。]]来实现的。实例化 (30) 的一个语言对象的具体例子见 (31)：

#ex(31)[
  #savm(
    ("PHON", [The-cake#sub[1] was-eaten#sub[2] by#sub[3] Hector#sub[4]]),
    ("SYN", [ [S NP#sub[1] [VP V-passive#sub[2] [PP P#sub[3] NP#sub[4]]]]#sub[5] ]),
    ("GF", [ [pred GF#sub[4] > [pred GF#sub[1]]]#sub[2,5] ]),
    ("SEM", [eat′#sub[2,5] (agent: hector#sub[4], theme: the-cake#sub[1])])
  )
]

SiSx 的类规则词条可以在语法中扮演两种角色：生成角色，即它们在线加工中被用来通过与其他词项合一推导新结构；以及关系角色，即它们像继承层级中的节点那样运作，把其结构“借给”其他独立存储的条目（Jackendoff & Audring 2019）。

词条的关系角色可以用存储于词库中的不同约束之间的蕴含来定义。词项 α 蕴含词项 β，当且仅当每一个作为 α 模型的语言对象也是 β 的模型。当一个具体词项 α 蕴含一个更一般的词项 β 时，我们可以说 α 从 β 继承结构。在这个意义上，(20) 中的 kick the bucket 习语从 (26) 中更一般的 VP 构式继承结构，而后者又从一个更抽象的中心语—补足语构式继承结构，类似于 HPSG 的中心语—补足语图式（Pollard & Sag 1994: 33–34; Przepiórkowski 2023: 1867–1868, 1878 [本卷]）。

同样，如果特定的被动或过去时动词由于高频率而被显性存储，它们将从 (19) 和 (30) 中的过去时图式和被动图式继承结构。这些关系链接可以在一个继承层级中表征，其中受支配更多的节点蕴含受支配更少的节点。SiSx 假定，在其他条件相同的情况下，带关系链接的词项应当比没有此类链接的词项更容易存储和学习（见 Jackendoff 1975）。

词项的这种关系功能与 LFG 中模板的使用以及 HPSG/SBCG 中的构式之间有着明显的联系（Sag et al. 2003, Dalrymple et al. 2004, Asudeh et al. 2013）。这些手段都承担了早期方法（可追溯到 Chomsky 1970）中词汇规则的工作。但存在一个差异：由于 SiSx 的许多抽象词条也可以被生成性地使用，无标记的词汇属性（例如规则形态、次范畴化）原则上可以保持在个别词位之外。不需要为所有动词分别列出主动、被动和规则过去时形式。这些形式可以通过与像 (29b)、(30) 和 (19) 这样的抽象条目（分别）合一而被“构建”出来（Culicover & Jackendoff 2005: 188）。用 LFG 的术语来说，就好像像 (29b)、(30) 和 (19) 这样的图式同时是可以在特定词条和规则中调用的模板，以允准不在词库中的新结构。

总之，SiSx 的观点是：语法规则就是词项。存在着一个连续统，从完全关联音系、句法和语义的典型词（参看 (17)），经过带有少数变量的习语（参看 (21)）、只有变量的构式习语（参看 (23–25)），到完全一般的规则（参看 (26–30)），许多构式可以从这些规则继承结构。所有这些东西都以同一种格式陈述：作为陈述性图式，要么允准单一层级上的结构（例如 (26)），要么建立不同层级之间的对应关系（例如 (17)）。像 LFG 这样采用僵硬的词库/语法区分的理论，必须在这个连续统中的某个地方划出一条人为的界线。

#sec[语法之外的约束]

如果语言确实被整合进心灵更大的生态之中，那么可以预期，语法的约束并不是解释句子（不）可接受性的全部。自 Miller & Chomsky (1963) 以来，语法外因素对语言判断的影响一直是一个主要的研究课题——这与追求 SSH 非常相关。本节结合无界依存（unbounded dependencies, UD）现象来探讨这一问题。

UD 的标志是存在一个空缺（gap），通过它，处于非典范位置的成分（即填位语 filler）获得其语义角色。在 SiSx 中——如同在 HPSG 中一样（Pollard & Sag 1994: 161）——空缺的效果可以通过一个词项来再现，该词项在包含空串（ε）的任意音系序列、包含一个 XP 的成分，以及一个由对 XP 本应具有的语义作 λ 抽象而得到的属性之间建立对应关系（范畴语法中的类似提议见 Muskens 2003）：

#ex(32)[
  #text(weight: "bold")[空缺构式]：（改编自 Culicover 2021: 第 7 章）\
  #savm(
    ("PHON", [/... ε .../#sub[2]]),
    ("SYN", [ [... XP ...]#sub[2] ]),
    ("SEM", [λz [σ#sub[2] (z)]])
  )
]

SiSx 还需要一条类似于 (26) 的短语结构构式，以便允准小句左缘的填位语。(33) 实现了这一效果：

#ex(33)[
  #text(weight: "bold")[填位语构式]：\
  #savm(
    ("SYN", [ [S′ YP S] ])
  )
]

考虑一下这在 (34) 中话题化的简单情况里如何运作（我忽略 GF 层以及话题的信息结构地位）。(32) 中的构式允准一个空 NP 作为 Janet kissed 的补足语，而这个空 NP 又获得一个属性解释（即 #box($lambda z ["kiss′"("agent": "janet", "theme": z)]$)）。(33) 允准一个填位语（即 Brad）处于句首位置。凭借 (27b) 中的组合性构式，(32) 所得到的属性被应用于填位语的语义，从而得到正确的解释。

#ex(34)[
  #savm(
    ("PHON", [Brad#sub[1], /Janet#sub[2] kissed#sub[3] ε/#sub[4]]),
    ("SYN", [ [S′ NP#sub[1] [S NP#sub[1] [VP V#sub[3] NP]]]#sub[4] ]),
    ("SEM", [λz [kiss′#sub[3,4] (agent: janet#sub[2], theme: z)](brad#sub[1])])
  )
]

类似的结构被赋予 (35) 中的 wh-问句。我遵循 Culicover (2021)，为 wh-词设定一个像量词一样的词条，如 (36) 所示。

#ex(35)[
  [What#sub[i] [did [Sue say Don bought #box($t_i$)]]]?
]

#ex(36)[
  #savm(
    ("PHON", [what#sub[1]]),
    ("SYN", [NP#sub[1]]),
    ("SEM", [λP [WH x#sub[1] (P(x))]])
  )
]

空缺构式为 (35) 中排除 wh-短语的部分（Sue say Don bought ε）允准一种属性解释。这个属性又作为论元输入给 WH 量词（由 (33) 在句首位置允准），后者最终约束一个对应于空缺的变量。(37) 说明了 (35) 的 SEM 层中的 β 归约：

#ex(37)[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  $lambda P ["WH" x (P(x))](lambda z ["say′"("agent": "sue", "theme": "buy′"("agent": "don", "theme": z))])$ \
  $arrow.r.long "WH" x (lambda z ["say′"("agent": "sue", "theme": "buy′"("agent": "don", "theme": z))](x))$ \
  $arrow.r.long "WH" x ("say′"("agent": "sue", "theme": "buy′"("agent": "don", "theme": x)))$
]

(32–33) 中的构式加上基于类型的解释的标准原则#box[#footnote[顺带注意，(27) 中的类型驱动规则使得像 Who sang? 这样的句子中主语空缺的出现变得不必要。在这些情况下，WH 量词可以直接与 VP 的裸属性语义组合，无需调用空缺构式。]]，就是 SiSx 模拟 UD 的句法与语义效果所需要的全部。填位语与空缺之间的依存关系被表征为变量约束，而 SYN 中的一个空 XP 保证允准填位语的中心语的次范畴化要求得到局部满足。

然而，由于这一机制假定空缺可以自由地引入表征，它并不能解释为什么像 (38) 这样的句子不好：

#ex(38)[
  #box[$*$] Who#sub[i] does that Brad admires #box($t_i$) disturb Janet?
]

根据迄今为止阐明的原则，完全可以为 (38) 推导出一个完全合式的结构。大多数 UD 方法把这种“过度生成”视为缺陷，并试图把防止空缺出现在像 (38) 这样的岛屿环境中的限制编码进语法（Ross 1967）。

Kaplan & Zaenen (1989) 的 LFG 岛屿约束解释例示了这一倾向。他们的提议用 f-结构中的功能同一性来表征 UD（Kaplan 2023 [本卷]）。因此，对于上面的句子 (35)，焦点化的 wh-词与 buy 的 obj 之间的同一关系由等价式 #box($(f "focus") = (f "comp obj")$) 实现。这个表达式是更一般的功能不确定性等式的一个实例，该等式标注在引入话语功能（即话题或焦点）的短语结构规则上。Kaplan & Zaenen (1989: 153) 为英语建议的具体等式是 (39)。

#ex(39)[
  $ (f "df") = (f {"comp", "xcomp"}* "gf" - "comp") $
]

(39) 所说的意思是：任何话语功能（df）的 f-结构都将与沿着 comp 和 xcomp 功能构成的（可能为空的）路径上的某个从属 f-结构相同，只要该路径以一个不是 comp 的 GF 功能终止。像 (39) 这样的不确定性路径的主体（即中间部分）和底部的规定，就是 LFG 记录关于 UD 的限制的方式。例如，(38) 中填位语与空缺之间的同一关系必须经过 subj，而 subj 并没有在 (39) 的主体中被指明为可能的属性。这就解释了主语岛屿违反的一般情况。同样，像 (40) 这样的复杂 NP 岛屿也得到了涵盖，因为 relmod（Kaplan & Zaenen (1989) 赋予关系从句的 GF）也没有在 (39) 的主体中被指定。

#ex(40)[
  #box[$*$] What castle#sub[i] does Janet know the strange man [who owns #box($t_i$)]?
]

从 SiSx 的角度看，功能不确定性形式体系作为模拟 UD 的手段是无可非议的。然而，尚不清楚它是否真的应当包含实质性的限制，以便从句法上解释 UD 的不可接受性。仔细考察就会发现，对于某些 UD 模式被说话者排除的精确语境，似乎并没有纯粹语法的刻画。因此，对大多数（如果不是全部）岛屿约束的解释必须位于语法之外，在于语用、话语结构或加工复杂度。越来越多的文献指向这一结论（Hofmeister et al. 2007, Hofmeister & Sag 2010, Hofmeister et al. 2013, Kluender 1991, 1992, 2004, Kluender & Kutas 1993, Sag et al. 2007, Chaves 2013, Chaves & Dery 2014, 2019, Culicover 2013a,b）。下面我简要总结一些反对岛屿的语法理论的经验证据。篇幅所限，无法深入探讨各种基于运用的替代方案的细节。

怀疑纯粹语法解释在岛屿现象中出了问题的，是这样一种观察：具体的提议往往既太弱又太强。例如，(39) 中的约束太弱，因为它未能解释像 (41–42) 这样的真实对比，这些对比最初来自 Erteschik-Shir (1973: 84)。

#ex(41)[
  #grid(columns: (1.7em, auto), column-gutter: 0.4em, row-gutter: 0.3em, align: (left + top, left + top),
    [a.], [What#sub[i] did Janet claim that veganism can do #box($t_i$) for you?],
    [b.], [?? What#sub[j] did Janet transcribe that veganism can do #box($t_j$) for you?]
  )
]

#ex(42)[
  #grid(columns: (1.7em, auto), column-gutter: 0.4em, row-gutter: 0.3em, align: (left + top, left + top),
    [a.], [What#sub[i] did Frank say that Brad would like #box($t_i$) for lunch?],
    [b.], [?? What#sub[j] did Frank snarl that Brad would like #box($t_j$) for lunch?]
  )
]

(39) 中的等式预测 b 类情况与 a 类情况一样好，因为在两类情况下，focus 属性的值都通过一条仅由一个 comp 构成的路径与 obj 的值同一——完全与 (35) 中一样。也就是说，a 类和 b 类的 f-描写中都包含 #box($(f "focus") = (f "comp obj")$)。

当然，也可以赋予 transcribe 和 snarl 的补足语不同于 comp 的 GF（类似 islandcomp 的东西）。在这种情况下，(41b) 和 (42b) 会因为 (39) 中的主体约束而被排除。但这个举措只是一种特设规定——很难想象儿童如何习得它。最终解释可能与动词的词汇语义有关（即 UD 不可能出现在具体说明言说方式的动词上），或者仅仅与频率有关（claim 和 say 比 transcribe 和 snarl 更常用）。无论最终真相如何，对于像 (41–42) 这样的成对句子，似乎都无法找出任何句法差异——无论在 f-结构还是其他地方。

还有一些情况，旨在解释岛屿现象的语法原则太强——即它们排除了实际上可接受的句子。我在上面注意到，(39) 推导出了主语岛屿和复杂 NP 岛屿的效果。然而，在适当的条件下，空缺包含在主语和复杂 NP 内部的 UD 是相当可接受的（Kluender 2004, Sag et al. 2007, Chaves 2013），正如 (43–44) 中的 b 类情况所示：

#ex(43)[
  #grid(columns: (1.7em, auto), column-gutter: 0.4em, row-gutter: 0.3em, align: (left + top, left + top),
    [a.], [#box[$*$] Who#sub[j] does [that you baked ginger cookies for #box($t_j$)] irritate you?],
    [b.], [Who#sub[i] does [baking ginger cookies for #box($t_i$)] irritate you?]
  )
]

#ex(44)[
  #grid(columns: (1.7em, auto), column-gutter: 0.4em, row-gutter: 0.3em, align: (left + top, left + top),
    [a.], [#box[$*$] Who#sub[i] did Phyllis hear the claim [that Bob is dating #box($t_i$)]?],
    [b.], [Who#sub[j] did Phyllis make the claim [that Bob is dating #box($t_j$)]?]
  )
]

(39) 中的等式正确地排除了 (43a) 和 (44a)。问题在于，同样地，它也禁止了 (43b) 和 (44b)。由于 a-b 配对在功能上无法区分——方括号内的字符串映射到相同的 GF（(43) 中的 subj 和 (44) 中的 relmod）——对这些对比的真正解释必须在别处。

Kluender (2004) 论证，(43) 中的对比是由于话语指称加工量的差异。在 (43a) 中，主语是一个限定小句，它引入了对时间事件的指称。而 (43b) 中的非限定形式没有这种指称，这使得相关句子在加工上不那么复杂（类似解释见 Gibson (2000)）。

对于 (44)，Culicover & Jackendoff (2005) 建议了一种沿循 Kroch (1998) 的解释：(44a) 预设 claim 的存在，而 (44b) 不预设。(44a) 的不可接受性来自一条一般原则：如果一个空缺的指称是话语中预设的一部分，那么它就不能在与算子有指称依赖关系。这一原则也延伸到像 (45) 这样的对比，而这些对比也很难用纯句法术语来解释。

#ex(45)[
  #grid(columns: (1.7em, auto), column-gutter: 0.4em, row-gutter: 0.3em, align: (left + top, left + top),
    [a.], [#box[$*$] Who#sub[i] did he buy that picture of #box($t_i$)? \
      #text(size: 8.6pt, fill: luma(75))[（预设存在一幅画）]],
    [b.], [Who did he buy a picture of #box($t_i$)? \
      #text(size: 8.6pt, fill: luma(75))[（无预设）]]
  )
]

关于是否所有岛屿约束都归结为语法外因素的争论仍在热烈进行（有用的综述见 Newmeyer (2016)）。本节意在说明的是，SiSx 的观点——乍看可能显得过于不受约束——最终可能恰恰是数据所需要的。如果对 UD 何时不可接受没有语法上连贯的刻画，那么岛屿约束就不应当被构建进允准 UD 的规则中（用 SiSx 的术语说，它们不应当被登记为对空缺构式的条件）。在这种观点下，招致岛屿违反的句子在技术上并非不合语法，而只是由于#box[#footnote[对岛屿约束的语法外解释在 SiSx 中有很长的历史。它们可追溯到 Jackendoff & Culicover (1972)。在这篇早期论文中，作者提出“对可接受性的知觉策略约束”解释了像 (i) 这样原本令人困惑的对比：
#v(0.2em)
#grid(columns: (1.5em, auto), column-gutter: 0.3em, row-gutter: 0.2em,
  [a.], [Who#sub[i] did John give a book to #box($t_i$)?],
  [b.], [#box[$*$]? Who#sub[j] did John give #box($t_j$) a book?]
)
#v(0.1em)
注意，(i) 也没有被 Kaplan & Zaenen (1989) 解释，因为在 (ib) 中建立依存所需的等式——即 #box($(f "focus") = (f "obj")$)——满足 (39) 中的约束。]]与运用相关的原因而不可接受。

SiSx 最终得到的总体观点是：对我们关于哪些结构是可能的直觉的解释，划分为语法约束（记录在词库中）和语法外因素（语用、加工等）。前者往往与鲜明的判断相关，而后者往往表现出更多的变异性和对语境因素的依赖（见 Culicover 2013c）。普遍性的来源大多局限于语法外因素以及降低构式复杂性的压力（Culicover 2013b）。这些对应于 Chomsky (2005) 的第三因素属性。

这导致一种非常最简主义的 UG 概念——碰巧，它以某种非正统的方式符合 Baker (2008: 353) 所称的 Borer-Chomsky 猜想：即认为语言之间所有变异参数都归因于词项的个别属性的假说。在这一点上，SiSx 比 LFG 更接近 MGG。但 SiSx 与 MGG 的区别在于，正如第 4 节所讨论的，词项是高度结构化的，并且包含传统上被认为是语法规则的东西。其结果是，说话者语言知识的许多方面最终都可能成为变异的对象。

#sec[SiSx 与 LFG 可以相互学习什么？]

本章的目的是概览 SiSx 的理论图景，并将其与 LFG 作比较。这一工作表明，两种方法都试图调和形式语法理论与心理现实性——这一共同目标使它们对特定现象采取相似的架构和分析。

然而，尽管存在这些纲领性和架构上的相似之处，两种理论在重要方面仍有差异。这些差异中有许多源于 SiSx 对表征经济性的激进承诺，即使这导致接口更加杂乱、更不系统，它仍然坚持这一承诺。另一个分歧来源是 SiSx 明确承认语法外因素对语言判断的影响，如第 5 节所讨论的。

只要 SiSx 设定更少的约束和更少的表征手段，归因于学习者的关于抽象语言结构（各类）的知识就越少。这减少了设定丰富的 UG 原则的冲动，而后者又减轻了语言能力进化解释的某些负担（Jackendoff 1999, 2002, Jackendoff & Pinker 2005）。对进化充分性的类似关注也驱动着 MGG 中当前的最简主义工作（Hornstein 2009, Berwick & Chomsky 2015）。这在 LFG 中似乎不是一个多大的担忧，因为 LFG 更关注提供一个形式上精确、计算上可处理的框架。

形式精细性与与其他科学统一这一总体目标之间有时存在权衡。正如我们在第 3 节所见，SiSx 中从形式到意义的映射可以绕过 GF 层，这一事实有助于把该理论整合进语言进化的渐进主义情景，因为原始语言阶段不太可能有任何类似抽象 GF 的东西（Jackendoff 1999, 2002, Progovac 2016）。由于 LFG 使向语义的映射关键性地依赖于 f-结构，很难想象在语言的进化前身中这些更简单的音义配对如何可能存在。另一方面，LFG 对 f-结构的丰富概念化使其适合得到更完整、对计算更友好的形式化，这使该理论更容易被检验。

因此，SiSx 和 LFG 可以相互学到很多。LFG 可以从 SiSx 更具雄心的抱负中受益，即把语言学与人类生物学联系起来。这意味着寻求不仅在描述和解释上充分，而且还有望与可信的进化情景整合的语言理论。反过来，更简句法也可以从 LFG 中所发现的若干优点中受益，例如：（i）发展出一个形式上精确且完全明确表述的架构，可以为计算应用和模拟提供输入；（ii）各种各样的类型学导向工作不断把理论的形式假设置于描述充分性的检验之下（第六编）。

一旦 SiSx 和 LFG 吸收了彼此的优点，它们之间的一些差异可能会缩小，而另一些差异可能会变得更加鲜明。无论结果如何，跨理论比较的过程都是富有成果的，因为它常常带来形式上的创新以及对语言学理论基础的惊人发现。

#sec[致谢]

我想向 Peter Culicover、Ray Jackendoff 和 Rafaela Miliorini 表达我的感谢，感谢他们持续不断的对话以及对本章先前草稿的众多评论。我还要感谢 Bob Levine、Vitor Augusto Nóbrega 和 Symon Stevens-Guille 对其中一些话题的讨论，以及 Mary Dalrymple 对 LaTeX 的帮助。本研究部分由 CAPES 资助，项目包括 PROEX 奖学金 88882.344838/2019-01、PDSE 奖学金 88881.189650/2018-01，以及德国研究基金会（DFG, German Research Foundation）——SFB 1412, 416591334。

#refhead()

#refitem[Acuña-Fariña, J. Carlos. 2016. Opportunistic processing of language. Language Sciences 57. 34–48. DOI: 10.1016/j.langsci.2016.05.003.]
#refitem[Alsina, Alex. 1996. The role of argument structure in grammar: Evidence from Romance (CSLI Lecture Notes). Stanford: CSLI Publications.]
#refitem[Asudeh, Ash. 2006. Direct compositionality and the architecture of LFG. In Miriam Butt, Mary Dalrymple & Tracy Holloway King (eds.), Intelligent linguistic architectures: Variations on themes by Ronald M. Kaplan, 363–387. Stanford: CSLI Publications.]
#refitem[Asudeh, Ash, Mary Dalrymple & Ida Toivonen. 2013. Constructions with Lexical Integrity. Journal of Language Modelling 1(1). 1–54. DOI: 10.15398/jlm.v1i1.56.]
#refitem[Asudeh, Ash, Gianluca Giorgolo & Ida Toivonen. 2014. Meaning and valency. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’14 conference, 68–88. Stanford: CSLI Publications.]
#refitem[Bailyn, John Frederick. 2003. A (purely) derivational approach to Russian scrambling. In Wayles Browne, Ji-Yung Kim, Barbara H. Partee & Robert A. Rothstein (eds.), Formal approaches to Slavic linguistics, vol. 11, 41–62. Ann Arbor: University of Michigan Press.]
#refitem[Baker, Mark C. 1997. Thematic roles and syntactic structure. In Liliane Haegeman (ed.), Elements of grammar: Handbook of generative syntax, 73–137. Dordrecht: Kluwer Academic Publishers. DOI: 10.1007/978-94-011-5420-8\_2.]
#refitem[Baker, Mark C. 2008. The macroparameter in a microparametric world. In Theresa Biberauer (ed.), The limits of syntactic variation, 351–374. Philadelphia: John Benjamins. DOI: 10.1075/la.132.16bak.]
#refitem[Berwick, Robert C. & Noam Chomsky. 2015. Why only us: Language and evolution. Cambridge, MA: The MIT Press. DOI: 10.7551/mitpress/9780262034241.001. 0001.]
#refitem[Blackburn, Patrick & Claire Gardent. 1995. A specification language for Lexical-Functional Grammars. In Proceedings of the 7th conference of the European chapter of the ACL (EACL 1995), 39–44. Association for Computational Linguistics. DOI: 10.3115/976973.976980.]
#refitem[Bloomfield, Leonard. 1933. Language. New York: Henry Holt.]
#refitem[Boeckx, Cedric. 2017. Not only us. Inference: International Review of Science 3(1). DOI: 10.37282/991819.17.7.]
#refitem[Bresnan, Joan. 1978. A realistic transformational grammar. In Morris Halle, Joan Bresnan & George A. Miller (eds.), Linguistic theory and psychological reality, 1–59. Cambridge, MA: The MIT Press.]
#refitem[Bresnan, Joan. 1982a. Control and complementation. Linguistic Inquiry 13(3). Reprinted in Bresnan 1982b, 343–434.]
#refitem[Bresnan, Joan (ed.). 1982b. The mental representation of grammatical relations. Cambridge, MA: The MIT Press.]
#refitem[Bresnan, Joan. 1982c. The passive in lexical theory. In Joan Bresnan (ed.), The mental representation of grammatical relations, 3–86. Cambridge, MA: The MIT Press.]
#refitem[Bresnan, Joan. 1993. Interaction between grammar and discourse in Chicheŵa (Bantu). In William A. Foley (ed.), The role of theory in language description, 45–60. Berlin: Mouton de Gruyter.]
#refitem[Bresnan, Joan. 2001. Lexical-Functional Syntax. Oxford: Blackwell.]
#refitem[Bresnan, Joan & Jonni M. Kanerva. 1989. Locative inversion in Chicheŵa: A case study of factorization in grammar. Linguistic Inquiry 20(1). 1–50.]
#refitem[Bresnan, Joan & Ronald M. Kaplan. 1982. Introduction: Grammars as mental representations of language. In Joan Bresnan (ed.), The mental representation of grammatical relations, xvii–lii. Cambridge, MA: The MIT Press.]
#refitem[Bresnan, Joan & Sam A. Mchombo. 1995. The lexical integrity principle: Evidence from Bantu. Natural Language & Linguistic Theory 13(2). 181–254. DOI: 10.1007/ bf00992782.]
#refitem[Bruening, Benjamin. 2018. The lexicalist hypothesis: Both wrong and superfluous. Language 94(1). 1–42. DOI: 10.1353/lan.2018.0000.]
#refitem[Butt, Miriam, Mary Dalrymple & Anette Frank. 1997. An architecture for linking theory in LFG. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’97 conference, 1–16. Stanford: CSLI Publications.]
#refitem[Cahill, Aoife & Andy Way. 2023. Treebank-driven parsing, translation and grammar induction using LFG. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 1125–1167. Berlin: Language Science Press. DOI: 10 . 5281 / zenodo.10185989.]
#refitem[Chaves, Rui P. 2013. An expectation-based account of subject islands and parasitism. Journal of Linguistics 49(2). 285–327.]
#refitem[Chaves, Rui P. & Jeruen E. Dery. 2014. Which subject islands will the acceptability of improve with repeated exposure? In Robert E. Santana-LaBarge (ed.), Proceedings of the 31st West Coast Conference on Formal Linguistics, 96–106. Somerville, MA: Cascadilla Proceedings Project.]
#refitem[Chaves, Rui P. & Jeruen E. Dery. 2019. Frequency effects in subject islands. Journal of Linguistics 55(3). 475–521.]
#refitem[Chomsky, Noam. 1951. Morphophonemics of Modern Hebrew. Philadelphia: University of Pennsylvania. (MA thesis).]
#refitem[Chomsky, Noam. 1957. Syntactic structures. The Hague: Mouton. DOI: 10.1515/ 9783110218329.]
#refitem[Chomsky, Noam. 1965. Aspects of the theory of syntax. Cambridge, MA: The MIT Press.]
#refitem[Chomsky, Noam. 1970. Remarks on nominalization. In Roderick A. Jacobs & Peter S. Rosenbaum (eds.), Readings in English transformational grammar, 184–221. Waltham, MA: Ginn.]
#refitem[Chomsky, Noam. 1973. Conditions on transformations. In Stephen R. Anderson & Paul Kiparsky (eds.), A festschrift for Morris Halle, 232–286. New York: Holt, Reinhart & Winston.]
#refitem[Chomsky, Noam. 1981. Lectures on government and binding. Dordrecht: Foris Publications. DOI: 10.1515/9783110884166.]
#refitem[Chomsky, Noam. 1982. Some concepts and consequences of the theory of government and binding (Linguistic Inquiry Monographs). Cambridge, MA: The MIT Press.]
#refitem[Chomsky, Noam. 1991. Some notes on economy of derivation and representation. In Robert Freidin (ed.), Principles and parameters in comparative grammar, 417– 454. Cambridge, MA: The MIT Press. DOI: 10.7551/mitpress/9780262527347. 003.0002.]
#refitem[Chomsky, Noam. 1995. The Minimalist Program. Cambridge, MA: The MIT Press. DOI: 10.7551/mitpress/9780262527347.001.0001.]
#refitem[Chomsky, Noam. 2005. Three factors in language design. Linguistic Inquiry 36(1). 1–22. DOI: 10.1162/0024389052993655.]
#refitem[Clark, Alexander & Shalom Lappin. 2011. Linguistic nativism and the poverty of the stimulus. Oxford: Blackwell. DOI: 10.1002/9781444390568.]
#refitem[Corballis, Michael C. 2017. The evolution of language. In Josep Call, Gordon M. Burghardt, Irene M. Pepperberg, Charles T. Snowdon & Thomas R. Zentall (eds.), APA handbook of comparative psychology: Basic concepts, methods, neural substrate, and behavior, 273–297. Washington, DC: American Psychological Association. DOI: 10.1037/0000011-014.]
#refitem[Culicover, Peter W. 1998. The Minimalist impulse. In Peter W. Culicover & Louise McNally (eds.), The limits of syntax (Syntax and Semantics 29), 47–77. San Diego, CA: Academic Press. DOI: 10.1163/9789004373167\_004.]
#refitem[Culicover, Peter W. 1999. Syntactic nuts: Hard cases, syntactic theory, and language acquisition. Oxford: Oxford University Press.]
#refitem[Culicover, Peter W. 2009. Natural language syntax. Oxford: Oxford University Press.]
#refitem[Culicover, Peter W. 2013a. English (zero-)relatives and the competence-performance distinction. International Review of Pragmatics 5. 253–270. DOI: 10.1163/18773109-13050206.]
#refitem[Culicover, Peter W. 2013b. Grammar and complexity: Language at the intersection of competence and performance. Oxford: Oxford University Press.]
#refitem[Culicover, Peter W. 2013c. Simpler Syntax and explanation. In Stefan Müller (ed.), Proceedings of the 20th international conference on Head-Driven Phrase Structure Grammar, 263–283. Stanford: CSLI Publications.]
#refitem[Culicover, Peter W. 2021. Language change, variation and universals – A constructional approach. Oxford: Oxford University Press.]
#refitem[Culicover, Peter W. & Ray Jackendoff. 2005. Simpler Syntax. Oxford: Oxford University Press. DOI: 10.1093/acprof:oso/9780199271092.001.0001.]
#refitem[Culicover, Peter W., Ray Jackendoff & Jenny Audring. 2017. Multiword constructions in the grammar. Topics in Cognitive Science 9(3). 552–568. DOI: 10.1111/ tops.12255.]
#refitem[Curry, Haskell B. 1963. Some logical aspects of grammatical structure. In Roman Jakobson (ed.), Structure of language and its mathematical aspects: Proceedings of the twelfth Symposium in Applied Mathematics, 56–68. American Mathematical Society.]
#refitem[Dalrymple, Mary & Jamie Y. Findlay. 2019. Lexical Functional Grammar. In András Kertész, Edith Moravcsik & Csilla Rákosi (eds.), Current approaches to syntax: A comparative handbook, 123–154. Berlin: De Gruyter. DOI: 10.1515/ 9783110540253-005.]
#refitem[Dalrymple, Mary, Ronald M. Kaplan & Tracy Holloway King. 2004. Linguistic generalizations over descriptions. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’04 conference, 199–208. Stanford: CSLI Publications.]
#refitem[Dalrymple, Mary, Ronald M. Kaplan, John T. III Maxwell & Annie Zaenen (eds.). 1995. Formal issues in Lexical-Functional Grammar. Stanford: CSLI Publications.]
#refitem[de Boer, Bart, Bill Thompson, Andrea Ravignani & Cedric Boeckx. 2020. Evolutionary dynamics do not motivate a single-mutant theory of human language. Scientific Reports 10(1). 1–9. DOI: 10.1038/s41598-019-57235-8.]
#refitem[Dennett, Daniel C. 2017. From bacteria to Bach and back: The evolution of minds. New York: WW Norton & Company.]
#refitem[Erteschik-Shir, Nomi. 1973. On the nature of island constraints. Cambridge, MA: Massachussetts Institute of Technology. (Doctoral dissertation).]
#refitem[Falk, Yehuda N. 2001. Lexical-Functional Grammar: An introduction to parallel constraint-based syntax. Stanford: CSLI Publications.]
#refitem[Findlay, Jamie Y. 2016. Mapping theory without argument structure. Journal of Language Modelling 4(2). 293–338. DOI: 10.15398/jlm.v4i2.171.]
#refitem[Fitch, W. Tecumseh. 2017. Empirical approaches to the study of language evolution. Psychonomic Bulletin & Review 24(1). 3–33. DOI: 10.3758/s13423-017-1236-5.]
#refitem[Gibson, Edward. 2000. The dependency locality theory: A distance-based theory of linguistic complexity. In Alec Marantz, Yasushi Miyashita & Wayne O’Neil (eds.), Image, language, brain, 95–126. Cambridge, MA: The MIT Press.]
#refitem[Goldberg, Adele E. 1995. Constructions: A Construction Grammar approach to argument structure. Chicago: University of Chicago Press.]
#refitem[Goldberg, Adele E. & Ray Jackendoff. 2004. The English resultative as a family of constructions. Language 80(3). 532–568. DOI: 10.1353/lan.2004.0129.]
#refitem[Hale, Kenneth & Samuel Jay Keyser. 1993. On argument structure and the lexical expression of syntactic relations. In Kenneth Hale & Samuel Jay Keyser (eds.), The view from Building 20: Essays in linguistics in honor of Sylvain Bromberger, 53–110. Cambridge, MA: The MIT Press.]
#refitem[Halle, Morris & Alec Marantz. 1994. Some key features of Distributed Morphology. MIT Working Papers in Linguistics 21. 275–288.]
#refitem[Hankamer, Jorge. 1989. Morphological parsing and the lexicon. In William Marslen-Wilson (ed.), Lexical representation and process, 392–408. Cambridge, MA: The MIT Press.]
#refitem[Heim, Irene & Angelika Kratzer. 1998. Semantics in generative grammar. Malden, MA: Blackwell.]
#refitem[Hofmeister, Philip, T. Florian Jaeger, Ivan A. Sag, Inbal Arnon & Neal Snider. 2007. Locality and accessibility in Wh-questions. In Sam Featherston & Wolfgang Sternefeld (eds.), Roots: Linguistics in search of its evidential base, 185–206. Berlin: Mouton de Gruyter.]
#refitem[Hofmeister, Philip & Ivan A. Sag. 2010. Cognitive constraints and island effects. Language 86. 366–415. DOI: 10.1353/lan.0.0223.]
#refitem[Hofmeister, Philip, Laura Staum Casasanto & Ivan A. Sag. 2013. Islands in the grammar? Standards of evidence. In Jon Sprouse & Norbert Hornstein (eds.), Experimental syntax and the islands debate, 42–63. Cambridge, UK: Cambridge University Press.]
#refitem[Hornstein, Norbert. 2009. A theory of syntax: Minimal operations and universal grammar. Cambridge, UK: Cambridge University Press.]
#refitem[Jackendoff, Ray. 1975. Morphological and semantic regularities in the lexicon. Language 51(3). 639–671. DOI: 10.2307/412891.]
#refitem[Jackendoff, Ray. 1987. On beyond zebra: The relation of linguistic and visual information. Cognition 26(2). 89–114. DOI: 10.1016/0010-0277(87)90026-6.]
#refitem[Jackendoff, Ray. 1990. Semantic structures. Cambridge, MA: The MIT Press.]
#refitem[Jackendoff, Ray. 1997. The architecture of the language faculty. Cambridge, MA: The MIT Press.]
#refitem[Jackendoff, Ray. 1999. Possible stages in the evolution of the language capacity. Trends in Cognitive Sciences 3(7). 272–279. DOI: 10.1016/s1364-6613(99)01333-9.]
#refitem[Jackendoff, Ray. 2002. Foundations of language: Brain, meaning, grammar, evolution. Oxford: Oxford University Press. DOI: 10.1093/acprof:oso/9780198270126. 001.0001.]
#refitem[Jackendoff, Ray. 2007a. A parallel architecture perspective on language processing. Brain Research 1146. 2–22. DOI: 10.1016/j.brainres.2006.08.111.]
#refitem[Jackendoff, Ray. 2007b. Language, consciousness, culture: Essays on mental structure. Cambridge, MA: The MIT Press. DOI: 10.7551/mitpress/4111.001.0001.]
#refitem[Jackendoff, Ray. 2008. Construction After Construction and its theoretical challenges. Language 84(1). 8–28. DOI: 10.1353/lan.2008.0058.]
#refitem[Jackendoff, Ray. 2010. Meaning and the lexicon. Oxford: Oxford University Press.]
#refitem[Jackendoff, Ray. 2011a. Alternative minimalist visions of language. In Robert D. Borsley & Kersti Börjars (eds.), Non-transformational syntax: Formal and explicit models of grammar, 268–296. Oxford: Wiley-Blackwell. DOI: 10.1002/ 9781444395037.ch7.]
#refitem[Jackendoff, Ray. 2011b. What is the human language faculty? Two views. Language 87(3). 586–624. DOI: 10.1353/lan.2011.0063.]
#refitem[Jackendoff, Ray & Jenny Audring. 2019. The texture of the lexicon: Relational morphology and the parallel architecture. Oxford: Oxford University Press. DOI: 10.1093/oso/9780198827900.001.0001.]
#refitem[Jackendoff, Ray & Peter W. Culicover. 1972. A reconsideration of dative movement. Foundations of Language 7(3). 397–412.]
#refitem[Jackendoff, Ray & Steven Pinker. 2005. The nature of the language faculty and its implications for evolution of language (Reply to Fitch, Hauser, and Chomsky). Cognition 97(2). 211–225. DOI: 10.1016/j.cognition.2005.04.006.]
#refitem[Kallestinova, Elena Dmitrievna. 2007. Aspects of word order in Russian. Iowa City: University of Iowa. (Doctoral dissertation).]
#refitem[Kaplan, Ronald M. 1987. Three seductions of computational psycholinguistics. In Peter Whitelock, Mary McGee Wood, Harold L. Somers, Rod Johnson & Paul Bennett (eds.), Linguistic theory and computer applications, 149–188. London: Academic Press. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 339–367).]
#refitem[Kaplan, Ronald M. 1989. The formal architecture of Lexical-Functional Grammar. Journal of Information Science and Engineering 5. 305–322. Revised version published as Kaplan (1995).]
#refitem[Kaplan, Ronald M. 1995. The formal architecture of Lexical-Functional Grammar. In Mary Dalrymple, Ronald M. Kaplan, John T. III Maxwell & Annie Zaenen (eds.), Formal issues in Lexical-Functional Grammar, 7–27. Stanford: CSLI Publications. Earlier version published as Kaplan (1989).]
#refitem[Kaplan, Ronald M. 2023. Unbounded dependencies. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 425–481. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185954.]
#refitem[Kaplan, Ronald M. & Joan Bresnan. 1982. Lexical-Functional Grammar: A formal system for grammatical representation. In Joan Bresnan (ed.), The mental representation of grammatical relations, 173–281. Cambridge, MA: The MIT Press. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 29–130).]
#refitem[Kaplan, Ronald M. & Annie Zaenen. 1989. Long-distance dependencies, constituent structure, and functional uncertainty. In Mark Baltin & Anthony Kroch (eds.), Alternative conceptions of phrase structure, 17–42. Chicago: University of Chicago Press. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 137–165).]
#refitem[Keenan, Edward L. & Bernard Comrie. 1977. Noun phrase accessibility and universal grammar. Linguistic Inquiry 8(1). 63–99.]
#refitem[Kluender, Robert. 1991. Cognitive constraints on variables in syntax. La Jolla, CA: University of California, San Diego. (Doctoral dissertation).]
#refitem[Kluender, Robert. 1992. Deriving island constraints from principles of predication. In Helen Goodluck & Michael Rochemont (eds.), Island constraints: Theory, acquisition and processing, 223–258. Dordrecht: Springer. DOI: 10.1007/978-94-017-1980-3\_8.]
#refitem[Kluender, Robert. 2004. Are subject islands subject to a processing account? In Proceedings of the 23rd West Coast Conference on Formal Linguistics, 475–499. Somerville, MA: Cascadilla Press.]
#refitem[Kluender, Robert & Marta Kutas. 1993. Bridging the gap: Evidence from ERPs on the processing of unbounded dependencies. Journal of Cognitive Neuroscience 5(2). 196–214. DOI: 10.1162/jocn.1993.5.2.196.]
#refitem[Kornai, András & Geoffrey K. Pullum. 1990. The X-bar theory of phrase structure. Language 66(1). 24–50. DOI: 10.1353/lan.1990.0015.]
#refitem[Kratzer, Angelika. 1996. Severing the external argument from its verb. In Johan Rooryck & Laurie Zaring (eds.), Phrase structure and the lexicon, 109–137. Dordrecht: Kluwer Academic Publishers. DOI: 10.1007/978-94-015-8617-7\_5.]
#refitem[Kroch, Anthony. 1998. Amount quantification, referentiality, and long wh-movement. In Alexis Dimitriadis, Hikyoung Lee, Christine Moisset & Alexander Williams (eds.), Penn Working Papers in Linguistics, vol. 5(2). Philadelphia: University of Pennsylvania.]
#refitem[Landau, Barbara & Ray Jackendoff. 1993. “What” and “where” in spatial language and spatial cognition. Behavioral and Brain Sciences 16(2). 217–238.]
#refitem[Larson, Richard. 1988. On the double object construction. Linguistic Inquiry 19(3). 335–392.]
#refitem[Levin, Beth & Malka Rappaport Hovav. 1995. Unaccusativity. Cambridge, MA: The MIT Press.]
#refitem[Marantz, Alec. 1997. No escape from syntax: Don’t try morphological analysis in the privacy of your own lexicon. University of Pennsylvania Working Papers in Linguistics 4(2).]
#refitem[Marr, David. 1982. Vision: A computational investigation into the human representation and processing of visual information. San Francisco: W. H. Freeman & Company. DOI: 10.7551/mitpress/9780262514620.001.0001.]
#refitem[Martins, Pedro Tiago & Cedric Boeckx. 2019. Language evolution and complexity considerations: The no half-merge fallacy. PLoS Biology 17(11). DOI: 10.1371/ journal.pbio.3000389.]
#refitem[Matsumoto, Yo. 2023. LFG and Cognitive and Constructional Theories. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 1807–1828. Berlin: Language Science Press. DOI: 10.5281/zenodo.10186034.]
#refitem[Mihaliček, Vedrana & Carl Pollard. 2012. Distinguishing phenogrammar from tectogrammar simplifies the analysis of interrogatives. In Philippe De Groote & Mark-Jan Nederhof (eds.), Formal grammar, 130–145. Berlin/Heidelberg: Springer. DOI: 10.1007/978-3-642-32024-8\_9.]
#refitem[Miller, George & Noam Chomsky. 1963. Finitary models of language users. In R. Duncan Luce, Robert R. Bush & Eugene Galanter (eds.), Handbook of mathematical psychology, vol. 2, 419–492. New York: Wiley.]
#refitem[Montague, Richard. 1974. Formal philosophy. New Haven: Yale University Press.]
#refitem[Müller, Stefan. 2013. Unifying everything. Language 89(4). 920–950.]
#refitem[Müller, Stefan. 2018. Grammatical theory: From transformational grammar to constraint-based approaches. 2nd edn. Berlin: Language Science Press. DOI: 10.5281/zenodo.1193241.]
#refitem[Müller, Stefan, Anne Abeillé, Robert D. Borsley & Jean-Pierre Koenig (eds.). 2021. Head-Driven Phrase Structure Grammar: The handbook (Empirically Oriented Theoretical Morphology and Syntax). Berlin: Language Science Press.]
#refitem[Muskens, Reinhard. 2003. Language, lambdas, and logic. In Geert-Jan Kruijff & Richard T. Oehrle (eds.), Resource-sensitivity, binding and anaphora, 23–54. Dordrecht: Kluwer Academic Publishers. DOI: 10.1007/978-94-010-0037-6\_2.]
#refitem[Newmeyer, Frederick J. 2016. Nonsyntactic explanations of island constraints. Annual Review of Linguistics 2. 187–210. DOI: 10.1146/annurev-linguistics-011415-040707.]
#refitem[Nordlinger, Rachel. 1998. Constructive case: Evidence from Australian languages. Stanford: CSLI Publications.]
#refitem[Nunberg, Geoffrey. 1979. The non-uniqueness of semantic solutions: Polysemy. Linguistics and Philosophy 3(2). 143–184. DOI: 10.1007/BF00126509.]
#refitem[Oehrle, Richard T. 1994. Term-labeled categorial type systems. Linguistics and Philosophy 17(6). 633–678. DOI: 10.1007/bf00985321.]
#refitem[Parsons, Terence. 1990. Events in the semantics of English: A study in subatomic semantics (Current Studies in Linguistics 19). Cambridge, MA: The MIT Press.]
#refitem[Patejuk, Agnieszka & Adam Przepiórkowski. 2016. Reducing grammatical functions in LFG. In Doug Arnold, Miriam Butt, Berthold Crysmann, Tracy Holloway King & Stefan Müller (eds.), Proceedings of the joint 2016 conference on Head-Driven Phrase Structure Grammar and Lexical Functional Grammar, 541– 559. Stanford: CSLI Publications.]
#refitem[Perlmutter, David M. & Paul M. Postal. 1977. Toward a universal characterization of passivization. In Kenneth Whistler, Robert Van Valin Jr., Chris Chiarello, Jeri J. Jaeger, Miriam Petruck, Henry Thompson, Ronya Javkin & Anthony Woodbury (eds.), Proceedings of the 3rd annual meeting of the Berkeley Linguistics Society, 394–417. Berkeley: Berkeley Linguistics Society. DOI: 10.3765/bls. v3i0.2266.]
#refitem[Perlmutter, David M. & Paul M. Postal. 1983. Some proposed laws of basic clause structure. In David M. Perlmutter (ed.), Studies in Relational Grammar 1, 81– 128. Chicago: University of Chicago Press.]
#refitem[Pinker, Steven & Paul Bloom. 1990. Natural language and natural selection. Behavioral and Brain Sciences 13(4). 707–727. DOI: 10.1017/s0140525x00081061.]
#refitem[Pollard, Carl & Ivan A. Sag. 1994. Head-Driven Phrase Structure Grammar. Chicago: University of Chicago Press & CSLI Publications.]
#refitem[Progovac, Ljiljana. 2016. A gradualist scenario for language evolution: Precise linguistic reconstruction of early human (and Neandertal) grammars. Frontiers in Psychology 7. 1714. DOI: 10.3389/fpsyg.2016.01714.]
#refitem[Przepiórkowski, Adam. 2023. LFG and HPSG. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 1861–1918. Berlin: Language Science Press. DOI: 10.5281/zenodo.10186042.]
#refitem[Pullum, Geoffrey K. 2013. The central question in comparative syntactic metatheory. Mind & Language 28(4). 492–521. DOI: 10.1111/mila.12029.]
#refitem[Pullum, Geoffrey K. 2019. What grammars are, or ought to be. In Stefan Müller & Petya Osenova (eds.), Proceedings of the 26th international conference on Head-Driven Phrase Structure Grammar, 58–79. Stanford: CSLI Publications.]
#refitem[Pullum, Geoffrey K. & Barbara C. Scholz. 2001. On the distinction between model-theoretic and generative-enumerative syntactic frameworks. In Philippe de Groote, Glyn Morrill & Christian Retoré (eds.), Logical Aspects of Computational Linguistics: 4th International Conference (Lecture Notes in Artificial Intelligence 2099), 17–43. Berlin: Springer. DOI: 10.1007/3-540-48199-0\_2.]
#refitem[Pustejovsky, James. 1995. The generative lexicon. Cambridge, MA: The MIT Press. DOI: 10.7551/mitpress/3225.001.0001.]
#refitem[Ross, John R. 1967. Constraints on variables in syntax. Cambridge, MA: Massachusetts Institute of Technology. (Doctoral dissertation).]
#refitem[Sadler, Louisa & Andrew Spencer (eds.). 2004. Projecting morphology. Stanford: CSLI Publications.]
#refitem[Sag, Ivan A. 2012. Sign-Based Construction Grammar: An informal synopsis. In Hans C. Boas & Ivan A. Sag (eds.), Sign-Based Construction Grammar, 61–197. Stanford: CSLI Publications.]
#refitem[Sag, Ivan A., Philip Hofmeister & Neal Snider. 2007. Processing complexity in subjacency violations: The complex noun phrase constraint. In Malcolm Elliott, James Kirby, Osamu Sawada, Eleni Staraki & Suwon Yoon (eds.), Proceedings from the 43rd annual meeting of the Chicago Linguistic Society, 215–229.]
#refitem[Sag, Ivan A. & Thomas Wasow. 2011. Performance-compatible competence grammar. In Robert D. Borsley & Kersti Börjars (eds.), Non-transformational syntax: Formal and explicit models of grammar, 359–377. Oxford: Wiley-Blackwell. DOI: 10.1002/9781444395037.ch10.]
#refitem[Sag, Ivan A., Thomas Wasow & Emily M. Bender. 2003. Syntactic theory: A formal introduction. Stanford: CSLI Publications.]
#refitem[Trotzke, Andreas & Jan-Wouter Zwart. 2014. The complexity of narrow syntax: Minimalism, representational economy, and simplest merge. In Frederick J. Newmeyer & Laurel B. Preston (eds.), Measuring grammatical complexity, 128– 147. Oxford: Oxford University Press. DOI: 10.1093/acprof:oso/9780199685301. 003.0007.]
#refitem[Varaschin, Giuseppe. 2020. Anti-reflexivity and logophoricity: An account of unexpected reflexivization contrasts. Glossa: A Journal of General Linguistics 5(1). DOI: 10.5334/gjgl.974.]
