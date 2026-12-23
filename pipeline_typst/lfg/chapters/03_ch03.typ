#import "../template.typ": *

// 与 template.typ 中的 refitem 版式一致（兼容当前 Typst 对长度参数的要求）
#let refitem(body) = block(width: 100%, above: 0pt, below: 0.42em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.3em, justify: false, leading: 0.72em)
  #set text(size: 8.9pt)
  #body
]

#chap(3, [LFG 中的语法功能])
#byline[奥列格·别利亚耶夫（Oleg Belyaev）]
#affil[罗蒙诺索夫莫斯科国立大学；俄罗斯科学院语言学研究所；普希金国立俄语学院]

#abstract[
语法功能（grammatical functions，gfs）如主语和宾语，在 LFG 的架构中发挥着核心作用，这使 LFG 与大多数其他形式语法理论颇为不同。本章讨论这一设计决策背后的动因，以及语法功能彼此区分的方式：它们的分类，以及某些个别语法功能——即主语、从句补足语（comp）和领属者——的特性。我还讨论所谓覆盖功能或话语功能的地位，这些功能用以规定语法功能相对于附加句法约束的地位。
]

#block(width: 100%, above: 0em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #set text(size: 8.4pt, fill: luma(85))
  Oleg Belyaev. 2023. Grammatical functions in LFG. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 97–161. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185938.
]

#sec[引言]

LFG 的一个显著特征在于，语法功能（gfs）是句法结构中的一等公民。可用的语法功能集合被视为普遍的，而每个语法功能都与一组不同的结构特性相关联。有些句法规则和概括直接指称个别语法功能；另一些则指称它们的相对排名，但与 GB/最简方案（Sells 2023 [本卷]）或 HPSG（Przepiórkowski 2023 [本卷]）不同，排名本身是被直接规定的，并且相对于语法功能地位而言是次要的。大多数 LFG 研究中所使用的语法功能清单包括主语（subj）、直接宾语（obj）、次宾语（obj#sub[θ] 或 obj2）、旁格（obl#sub[θ]）以及附加语（adj），这些功能在传统语法中为人所熟悉，但在 LFG 中获得了更精确的定义。这一清单并非任意；它受到语法功能分类的推动：不可支配（adj）对可支配功能，项（subj 和 obj）对非项，语义受限制（obj#sub[θ] 和 obl#sub[θ]）对不受限制；每个类别都与一种不同的预期行为模式相关联。基本语法功能的清单还受到语义角色与其句法表达之间映射规律性的推动：把语法功能交叉分类为两个二元特征 [±#emph("o")] 和 [±#emph("r")]，以及词汇映射理论（Bresnan & Kanerva 1989）所假设的映射原则，正确地预测了规则映射及其可能的置换。更不寻常的是，LFG 还把某些专门的语法功能——即从句补足语（comp）、领属者（poss），有时还有非动词谓语（predlink）——视为与主语和宾语同等地位的理论基元。

LFG 还使用覆盖功能（overlay functions）来表示 wh-提取等长距离依存的落点。这些功能在形式上并不属于语法功能类别，但与之相似：它们由表示小句参与者的同一批 f-结构占据。在较早版本的 LFG 中，大多数覆盖功能被称为“话语功能”，并且还表示话题和焦点等信息结构概念。在现代 LFG 中，信息结构通常有单独的层级，无需在 f-结构中重复；相反，所有长距离依存只使用单一功能，这里称为 dis；一些作者还提出额外的覆盖功能来建模其他语法信息，例如 Falk (2006) 用 pivot 表示“枢纽”（pivots）。只要覆盖功能与语法功能相关，本章就会讨论它们；关于与长距离依存有关的覆盖功能的更多信息，见 Kaplan 2023 [本卷]。

在本章中，我概述 LFG 对语法功能理解的关键要素。第 2 节简要讨论语法功能的形式地位及其在 LFG 中作为句法基元的角色。第 3 节描述语法功能获得其独特性质的主要机制——它们的层级排序和交叉分类。第 4 节转向个别语法功能——主语、宾语和旁格——并讨论那些不能从其分类或层级中的排名推出的独特性质。最后，第 5 节讨论覆盖功能，这些功能表示把从句参与者与更广泛的句子或话语语境联系起来的额外功能。

#sec[一般概念]

LFG 中的语法功能表示句法依存成分对其谓词可能具有的各种关系。这既包括主语、宾语或附加语之类的语法关系，也包括把事件参与者置于更广泛的跨小句或话语语境中的额外功能——即所谓覆盖功能（例如用于错位——通常是话题化或焦点化——成分的 dis，或用于关系代词 relpro）。语法功能的值通常也是事件参与者——因此，用 Bresnan et al. (2016) 的话说，语法功能可以称为“c-结构到论元结构的‘关系词’”（第 94 页）。然而，情况并非总是如此：附加语不出现在论元结构上，而虚词论元，如 It rains 中的 it，则纯粹是句法的，不对应任何语义论元。

在形式术语上，语法功能是任何以 f-结构为值的 f-结构属性#footnote[以 f-结构为值的不只限于语法功能。例如，除其他作者外，Alsina & Vigo (2014) 和 Haug & Nikitina (2015) 使用功能 agr 作为一致特征的“束”，它是一个从不具有 pred 值、既不是论元也不是附加语的 f-结构。]，并且其出现受完整性（Completeness）、连贯性（Coherence）和扩展连贯性（Extended Coherence）制约。完整性要求作为论元列在 pred 特征值中的特征出现在与该 pred 相同的 f-结构中。连贯性防止可支配语法功能（见第 3.3 节）出现在 pred 值未列出它们的 f-结构中。扩展连贯性限制不可支配语法功能——附加语和覆盖功能——的出现：附加语只能出现在具有 pred 特征的 f-结构中（无论其值为何），而像 dis（用于错位成分）、relpro（关系代词）、topic 和 focus（见第 5 节）这样的覆盖功能必须通过结构共享或照应与非覆盖功能相连接。

例如，(1) 表示句子 Peter met Paul in Rome 的 f-结构。特征 pred 的值在尖括号中列出了动词 meet 所要求的论元——在英语中，这是一个及物动词，选择主语和宾语。这些论元表现为特征 subj 和 obj，其值分别是表示 NP Peter 和 Paul 的 f-结构。PP in Rome 不是由动词选择的（它的出现不是强制性的），表示为集合值特征 adj 的一个元素，即附加语。介词 in 贡献语义内容，它有自己的 f-结构，其 pred 特征的值定义了 obj 的价。名词 Peter、Paul 和 Rome 不需要任何句法论元，因此它们的 pred 特征值缺少尖括号中的论元列表。关于论元和附加语如何在 f-结构上获得许可的更多细节，见 Belyaev 2023a [本卷]。

#ex(1)[
  #align(center)[
    #fs(
      ("pred", "‘meet〈subj, obj〉’"),
      ("tense", "past"),
      ("subj", fs(("pred", "‘Peter’"), ("pers", "3"), ("num", "sg"))),
      ("obj", fs(("pred", "‘Paul’"), ("pers", "3"), ("num", "sg"))),
      ("adj", $ { #fs(("pred", "‘in〈obj〉’"), ("obj", fs(("pred", "‘Rome’"), ("pers", "3"), ("num", "sg")))) } $)
    )
  ]
]

把依存成分表示为 f-结构特征的值，这一事实绝非微不足道。类型学中使用的“语法关系”一语意味着论元和小句被看作通过关系字面连接起来的对象。因此，在 LFG 中有 (f subj) = g（f 是函数，subj 是论元，g 是特征值）的地方，直觉传统宁可有 subj(f) = g（subj 是函数，f 是论元，g 是值）。LFG 的观点对许多句法现象的处理具有某些有趣的后果。例如，并列结构限制（Coordinate Structure Constraint，Ross 1967）在该框架中没有特殊地位——其效应与语法特征（如语气或格）对并列结构中并列项的辖域作用性质完全相同。这直接源于以下事实：像 subj 或 obj 这样的语法功能与像 case 或 mood 这样的语法特征在完全相同的意义上是特征；更多信息见 Patejuk 2023 [本卷]。

LFG 的一条核心信条是语法功能是理论基元；它们的集合是普遍的，其性质并非从其他更根本的原则推导而来。#footnote[词汇映射理论（Bresnan & Kanerva 1989）有时被解释为把语法功能分解为两个二元特征的束：[±r]、[±o]，例如参见：“基本论元功能不是原子的，而是可分解为特征的”（Kibort 2014）。在这种观点下，这些特征才是基元，而不是语法功能。但词汇映射理论也可以被解释为一种分类而非实际的分解；例如，《牛津 LFG 参考指南》（Dalrymple et al. 2019）就采取这一立场。]

把语法功能视为基元，等于说短语结构关系或语义都不足以解释个别论元的全部性质。如 Belyaev 2023b [本卷] 和 Andrews 2023 [本卷] 所讨论的，从 c-结构到语法功能的映射相对不受约束。X′ 理论在 Bresnan (2001) 和 Bresnan et al. (2016) 等表述中确实施加了某些限制，但这些限制非常一般，并不强加任何特定映射。例如，假定词汇投射的补足语映射到语法功能，但没有强制特定映射：VP 的补足语不必映射到 obj，而可以映射到任何语法功能，甚至是 subj。因此在 King (1995) 中，俄语中所有动词后（对比性）焦点，包括主语 (2)，都被分析为 VP 补足语。

#block(breakable: false)[
#ex(2)[
  #grid(columns: (1.3em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [], [俄语（斯拉夫语族 > 印欧语系）],
    [], [Evgenija Onegina napisal Puškin],
    [], [Evgenija（E.）：宾格　Onegina（O.）：宾格　napisal ‘写了’　Puškin（P.）：主格],
    [], [‘正是普希金写了《叶甫盖尼·奥涅金》。’]
  )
  #ctreebox(above: 0.3em, below: 0.2em, ctree(spread: 1.05, (
    [IP],
    ([NP #linebreak() #text(size: 8.0pt)[$(arrow.t "obj") = arrow.b$] #linebreak() #text(size: 8.0pt)[$(arrow.t "topic") = arrow.b$]], [Evgenija Onegina]),
    ([I′], ([I #linebreak() #text(size: 8.0pt)[$arrow.t = arrow.b$]], [napisal]), ([VP #linebreak() #text(size: 8.0pt)[$arrow.t = arrow.b$]], ([NP #linebreak() #text(size: 8.0pt)[$(arrow.t "subj") = arrow.b$]], [Puškin])))
  )))
]
]

事实上，即使在所谓构型语言如英语中，也不能假设一致的映射：虽然在英语陈述句中宾语出现在 VP 的 Comp 位置，但在疑问句中排列发生了变化，宾语占据小句开头位置（Spec,CP 或 CP 附加语），而 VP 的 Comp 留空。由于 LFG 不使用转换或任何类似机制，这就必须通过设定一个独立于 c-结构位置的语法功能概念来解释。

语法功能也区别于语义角色。例如，受事既可以映射到 obj（主动语态），也可以映射到 subj（被动语态），其句法特性（例如控制动词一致、反身代词约束）证明了这一点。在 LFG 中，这两种句子类型被定义为语义角色与语法功能之间的两种不同词汇映射。尽管在论元结构方面，即从语义角色到语法功能的映射方面，被动被视为相对于主动的派生形式，但在 f-结构上，被动主语是真正的、一等的主语，在任何意义上都不是从宾语派生的。

最后，语法功能不能等同于格标记或其他论元编码机制，如动词一致。首先，许多语言完全没有一致和格标记，但仍然显示出语法功能的证据。例如，曼丁卡语（Mande > Niger-Congo）既没有格标记也没有动词索引，但在若干不同构式中仍然显示出主语（不及物动词的唯一论元，即类型学意义上的 S，以及及物动词的施事，即 A）与所有其他论元之间的区别（Creissels 2019）。例如，关系从句中的代词复指只对非主语论元可用。在 (3a) 和 (3b) 中，主语（分别为 S 和 A 论元）被关系化，复指代词 à 不能出现在从句的常规主语位置；主语由空位表示。相反，在 (3c) 中，被关系化的是宾语，代词 à 可以（可选地）出现在动词后的宾语位置。

#ex(3)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.5em, align: (left + top, left + top),
    [a.], [
      #set text(size: 8.8pt)
      S 关系化：复指不合语法\
      #grid(columns: 5, column-gutter: 0.35em, row-gutter: 0.18em, align: left,
        [mùs-ôo], [míŋ], [(\*à)], [táa-tá], [fàr-ôo],
        [woman-det], [rel], [3sg], [go-compl.pos], [rice.field-det])
      ‘去稻田的那个女人’
    ],
    [b.], [
      #set text(size: 8.8pt)
      A 关系化：复指不合语法\
      #grid(columns: 6, column-gutter: 0.35em, row-gutter: 0.18em, align: left,
        [mùs-ôo], [míŋ], [(\*à)], [yè], [fǎaŋ-ó], [tǎa],
        [woman-det], [rel], [3sg], [compl.pos], [cutlass-det], [take])
      ‘拿了那把砍刀的女人’
    ],
    [c.], [
      #set text(size: 8.8pt)
      P 关系化：复指可用\
      #grid(columns: 6, column-gutter: 0.35em, row-gutter: 0.18em, align: left,
        [fǎaŋ-ò], [míŋ], [mùs-ôo], [yè], [à], [tǎa],
        [cutlass-det], [rel], [woman-det], [compl.pos], [3sg], [take])
      ‘那个女人拿走的那把砍刀’
    ]
  )
]

此外，格标记或一致并不总能一致地识别特定语法功能。例如，在冰岛语（Andrews 1982）中，一致总是与主格论元一致，但主语可以是非主格。许多具有差分宾语标记（DOM）的语言允许主格宾语（Dalrymple & Nikolaeva 2011）。例如，在奥塞梯语中，人类宾语通常标属格 (4a)，无生命宾语标主格 (4b)，也就是说，主语和宾语的格标记可以完全相同。

#ex(4)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.5em, align: (left + top, left + top),
    [a.], [
      #set text(size: 8.8pt)
      人类 P：属格\
      #grid(columns: 3, column-gutter: 0.4em, row-gutter: 0.18em, align: left,
        [alan], [šošlan-ə], [fetː-a],
        [A.], [S.-gen], [see.pfv-pst.3sg])
      ‘阿兰看见了索斯兰。’
    ],
    [b.], [
      #set text(size: 8.8pt)
      无生命 P：主格\
      #grid(columns: 3, column-gutter: 0.4em, row-gutter: 0.18em, align: left,
        [alan], [štʼol], [fetː-a],
        [A.], [table], [see.pfv-pst.3sg])
      ‘阿兰看见了（一张/那张）桌子。’
    ]
  )
]

当然，这并不是说语法功能从不系统地对应于任何句法或形态标记；如果它们完全不对应，就无法识别它们。把语法功能视为基元的要点在于，作为一般规则，我们不能把它们还原为任何其他语言现象，如格标记或语序。这一逻辑符合 LFG 的一般精神：LFG 可称为“反还原论的”，因为它力求把语法现象分解为不同的概念，各自负责不同的行为模式，而这些模式在语言之间可能系统相关，也可能不系统相关。因此，在 LFG 对论元编码的处理中，成分结构、语义角色和格标记在形式上彼此独立。框架本身对它们之间的关系不施加任何约束；理论家的任务是确定它们在不同语言之间以及个别语言内部究竟如何能够或不能够相关。

我们还必须作为工作假设假定，个别语法功能与一组在语言间相对稳定的核心句法特性相关联。如果不是这样，那么把“主语”或“直接宾语”这样的术语用作超出方便的语言内部标签之外的东西就不合理了。这个问题仍然是类型学讨论的中心，参见 Bickel (2010) 的概述。在许多句法框架中，语法功能至多以论元之间排序关系的形式存在——至少对大多数 HPSG 变体（Pollard & Sag 1994, Müller et al. 2021）和更简句法（Culicover & Jackendoff 2005, Varaschin 2023 [本卷]）来说确实如此。因此，在近年来的 HPSG 版本中，有一个包含所有动词论元的列表 arg-st（或 deps）；主语是列表的第一个元素，直接宾语是第二个，依此类推，通常依据 Keenan–Comrie 层级（Keenan & Comrie 1977）。在许多情况下，两种方法作出相同的预测，因为在 LFG 中语法功能层级也起主要作用（见第 3.2 节）；例如，在 LFG（Rákosi 2023 [本卷]）和 HPSG（Müller 2021）中，照应关系都由动词论元的相对排名许可。但关键的实际区别在于，在 HPSG 或更简句法中，独特性质并不与个别语法功能相关联。例如，在 LFG 中，当“排名第二”的论元被认为缺少通常与直接宾语相关联的特征时，可以把句子分析为只有主语（subj）和次宾语（obj#sub[θ]，而没有主要 obj）。例如，Dahlstrom (2009) 对平原克里语的某些谓词类别就这样处理，Dalrymple & Nikolaeva (2011) 对差分宾语标记系统中无标记直接宾语的分析也是如此。如果排名最高的论元缺少与主语身份相关联的特性，甚至无主语句子也是可能的（Kibort 2006）。LFG 对补足结构的标准分析（第 4.3 节）也依赖于语法功能 comp 和 xcomp（用于从句补足语）区别于 obj（Dalrymple & Lødrup 2000, Alsina et al. 2005）。如果语法功能只是排名问题，这一切都不可能。

虽然语法功能自 LFG 创立以来一直是其基石，但也可以设想一种没有传统语法功能概念的 LFG 变体。Patejuk & Przepiórkowski (2016) 就作了这样的尝试，他们提出用 HPSG 风格的有序集合 deps 替换 subj、obj 和 adjunct 等特征。对这项提议的详细反驳见 Kaplan (2017)。

在以下各节中，我将描述当前 LFG 中语法功能的标准观点：它们的清单、分类以及核心语法功能的特性。

#sec[语法功能的分类]

#subsec[一般说明]

LFG 通常使用以下语法功能集合（再加上将在第 5 节讨论的覆盖功能）：

#ex(5)[
  #grid(columns: (auto, 1fr), column-gutter: 1.5em, row-gutter: 0.25em, align: (left, left),
    [subj], [主语],
    [obj], [宾语],
    [obj#sub[θ]], [次宾语],
    [obl#sub[θ]], [旁格],
    [comp (xcomp)], [补足语（封闭/开放）],
    [predlink], [系词结构中的非动词谓语],
    [adj (xadj)], [附加语（封闭/开放）],
    [poss], [领属者]
  )
]

obj#sub[θ] 和 obl#sub[θ] 中的 θ 表示该论元所填充的特定语义角色。例如，具有语义角色 Goal 的次宾语和旁格将分别称为 obj#sub[goal] 和 obl#sub[goal]。因此，obj#sub[θ] 和 obl#sub[θ] 不是个别语法功能，而是与特定语义角色相关联但共享某些共同特性的语法功能“家族”。其主要动因将在第 3.5 节讨论。

如上所述，LFG 中的语法功能是与成分、形态句法特征或音系特征等实体同等地位的理论基元。这类基元从不依据一组固定测试或标准来定义或识别；相反，它们与一组特性相关联，并作为构建假设的积木，其预测有待检验。但这并不意味着 (5) 中的语法功能清单完全任意。相反，在以下各节中我将表明，核心语法功能（subj、obj、obj#sub[θ]、obl#sub[θ]、adj）主要依据三种分类来区分：不可支配（adj）对可支配，项（subj、obj、obj#sub[θ]）对非项，语义不受限制（subj、obj）对受限制。这样只剩下 subj 与 obj——两个语义不受限制的项——之间的区别未说明；但可以通过主语具有更高的结构优先性来区分它们。

这种分类由词汇映射理论（LMT，Bresnan & Kanerva 1989）中一个不同但相关的交叉分类补充，该分类基于两个特征：[±r]（表示“（语义上）受限制”）和 [±o]（表示“宾语性”），见 (6)。

#ex(6)[
  #grid(columns: (auto, auto, auto), column-gutter: 1.4em, row-gutter: 0.25em, align: center,
    [], [$-r$], [$+r$],
    [$-o$], [subj], [obl#sub[θ]],
    [$+o$], [obj], [obj#sub[θ]]
  )
]

这种分类产生语法功能的标记性层级：subj [−r, −o] < obj [−r, +o]，obl#sub[θ] [+r, −o] < obj#sub[θ] [+r, +o]（Bresnan & Moshi 1990）。该层级与映射原则一起确保语义角色到语法功能的正确默认映射。它还预测了被动、使役和施益结构中语法功能重映射的可能方式，尽管细节因变体而异（例如，某些 LMT 版本允许把施事映射到 obj，而另一些则不允许）。应当强调，LMT 并不直接为语法功能集合提供证据，因为在 LFG 中 f-结构理论和语义角色到 f-结构的映射理论在形式上是独立的：可以分析语法功能而不采纳任何特定映射理论。但间接地，核心语法功能的交叉分类可以作为其清单的独立辩护。关于 LFG 中映射原则的更多信息，见 Findlay et al. 2023 [本卷]。

#subsec[功能层级]

语法功能之间最根本的区别是 (7) 中的普遍功能层级，它是 Keenan–Comrie 层级（Keenan & Comrie 1977）的 LFG 版本。#footnote[与 Keenan 和 Comrie 的区别主要在术语上（他们所称的间接宾语对应 obj#sub[θ]），但也包括 obj 与 (x)comp 的区分，以及在层级底部加入附加语。比较对象在 LFG 中不被视为特殊语法功能，因此未列入。此外，Keenan 和 Comrie 包括属格领属者，而 LFG 不这样做，因为领属者并不直接与小句论元竞争，且有些特殊；它们将在第 4.4 节讨论。]

#ex(7)[
  #align(center)[
    #box[$"subj" > "obj" > "obj"_theta > "comp", "xcomp" > "obl"_theta > "adj", "xadj"$]
  ]
]

Keenan–Comrie 层级最初被设计为一个类型学层级，限制关系从句中被关系化论元所能占据的语法功能范围。现在人们普遍承认，同一层级也可以决定单一语言内的许多语法过程。基于短语结构的框架试图通过把层级还原为短语结构构型的差异来解释这类概括。例如，照应约束中的不对称通常用 c-统制来描述（Chomsky 1982）。在 LFG 中，大多数此类约束，如果确实是句法的#footnote[对于许多现象，不容易决定约束应以句法、语义还是二者来表述；在很大程度上这取决于这两种理论以及句法—语义接口的具体理论。例如，主流生成语法以句法中心著称，而更简句法代表另一个极端：其句法结构只包含非常基本的语法关系概念，f-结构所做的大部分工作被分配给（非常精细的）语义结构。作为 Culicover 和 Jackendoff 方法与 LFG 之间关系的一个例证，Belyaev (2015) 表明，Culicover & Jackendoff (1997) 视为语义的标准在 LFG 中是在 f-结构层面捕捉的。]，都用 f-结构来描述。#footnote[有人论证说，照应有时直接受线性先序约束，例如 Mohanan (1982) 对马拉雅拉姆语的讨论。在 LFG 中，这通过 f-先序关系（Kaplan & Zaenen 1989，另见 Belyaev 2023a [本卷]）来建模，实质上是说映射到先行语 f-结构的 c-结构节点必须先于映射到照应表达 f-结构的 c-结构节点。值得注意的是，起点仍然是 f-结构，c-结构只是通过反向映射被访问。] 因此，c-统制关系被 (7) 层级中的“高于”（outranking）关系取代：见 Rákosi 2023 [本卷]。

#subsec[可支配与不可支配语法功能]

如上所述，大多数语法功能是可支配的：用 LFG 的术语说，它们必须出现在其 f-结构的 pred 值的论元列表中才能获得许可。pred 值通常是动词或其他小句谓词的值，如 (8) 所示，它是句子 Mary ran quickly 的 f-结构。

#ex(8)[
  #align(center)[
    #fs(
      ("pred", "‘run〈subj〉’"),
      ("tense", "past"),
      ("subj", fs(("pred", "‘Mary’"), ("pers", "3"), ("num", "sg"))),
      ("adj", $ { #fs(("pred", "‘quickly’")) } $)
    )
  ]
]

在这个句子中，subj 是一个可支配语法功能，出现在 pred 的论元列表中。quickly 的 f-结构是语法功能 adj 的值，adj 是不可支配的，不受 pred 值许可。

如果一个可支配语法功能列入 pred 的论元列表但没有值，则违反完整性；相反，如果一个可支配语法功能出现但未列入列表，则违反连贯性。修饰语（adj 和 xadj）是唯一不可支配的语法功能。它们出现的唯一条件是它们所在的 f-结构应具有某个 pred 值。#footnote[这一约束是扩展连贯性的一部分（Bresnan et al. 2016），并非所有 LFG 实践者都接受它为普遍良构条件。虽然只有具有 pred 值的 f-结构才能有修饰语这一观念在直觉上合理，但很难为这一附加语条件找到经验依据，因为没有 pred 的 f-结构通常对应于虚词代词或 P 等类别的中心词，而这两者通常都不在 c-结构上附加任何修饰语。违反扩展连贯性可能与某些介词有 pred 值而另一些没有的语言有关；只有前者才能有附加语。]

确定给定谓词的依存成分的地位一般并不简单，在 LFG 中尤其如此，因为它严格区分各层级。对 LFG 来说有两个区分特别重要：语义论元性与句法论元性之间的区分，因为语义论元不一定在句法中表达为论元，反之亦然（第 3.3.1 节）；以及句法中论元与附加语之间的区分，后者的地位不一定与语义论元性和附加语性相关（第 3.3.2 节）。

#subsubsec[语义论元与句法论元]

首先，必须清楚区分语义论元性与句法论元性。句法论元可能没有语义对应物；例如 rain 这类动词的主语，或 John seemed to come 中的 John 和 I saw David come 中的 David 这样的“提升”主语和宾语（用 LFG 术语说，是功能控制的）就是如此。在 LFG 中，这类“非论元”在 pred 特征值的论元列表中记作位于尖括号之外，例如 ‘rain〈〉subj’ 或 ‘believe〈subj xcomp〉obj’。这实际上使 f-结构包含语义信息。如 Belyaev 2023a [本卷] 所讨论的，在现代基于 Glue 语义的方法中，可以完全从句法中消除 pred 特征，或至少移除语义角色信息，这将使句法与语义的区分更加清楚。

相反，语义论元可能没有句法表达。例如，未指定宾语删除或去及物化可以把及物动词变成只有一个论元（施事）的不及物动词（We ate a meal. → We ate.）。语义谓词 ‘eat’ 以及对应的现实事件显然有一个受事参与者，无论它是否在句法上表达出来，这个被省略的参与者都会以某种方式得到解释。但文献中有广泛共识（见 Melchin 2019），未指定宾语不以任何形式出现在句法中。在 LFG 中，这意味着它们既不在 c-结构中作为成分出现，也不在 f-结构中作为语法功能出现，因为 f-结构是一个不直接反映论元题元角色的句法层级。#footnote[从语义角色到语法功能的映射在 LFG 中由单独的成分——连接理论——处理。在最普遍的连接理论变体——词汇映射理论——中，未指定宾语删除通过抑制受事论元的实现来捕捉，即阻止它映射到任何语法功能。进一步解释见 Findlay et al. 2023 [本卷]。]

必须把这种在 f-结构中真正省略语义论元的情况，与论元不在 c-结构中显性出现但仍在 f-结构中存在的情况区分开来。后者的两个常见情况是代词脱落（如意大利语 ha vinto，字面‘赢了’ = ‘他/她赢了’）和提升（John seems to have won，其中 to have won 似乎缺少主语）。意大利语这类语言中空主语的“小 pro”分析至少自 Perlmutter (1971) 以来就被假定，并得到大量经验证据支持，如控制 PRO 的可能性、充当照应语的先行语、控制一致等，这些在基础句法教科书中众所周知，无需在此重复。这些证据在 LFG 中同样有效，并导致结论：虽然 pro 在 c-结构中不需要，但它必须在 f-结构的主语位置出现。类似地，“提升”（功能控制）论元显性出现在主句中，但仍必须满足嵌入小句的次范畴化约束。在 LFG 对提升的分析中，主句主语或宾语与嵌入小句的主语共享一个 f-结构。因此，功能控制关系的两个组成部分都作为各自小句的论元出现在句法中；详见第 4.3.2 节和 Vincent 2023 [本卷]。

#subsubsec[论元与附加语]

论元与附加语的问题以某种形式与所有语法框架相关，但 LFG 的特殊之处在于，它把论元与附加语之间的句法区分与同名的语义区分完全分开。论元与附加语之间的句法区分在其他框架中也不以同样形式存在；例如，HPSG 方法通常把所有动词依存成分列入有序列表 deps。这意味着语义次范畴化和语义强制性本身不能用作可靠标准：上面已经表明，语义论元可能不对应句法中的任何语法功能。类似地，一些分析把被动施事视为附加语，尽管它们具有语义论元性。这个问题还因以下事实而进一步复杂化：不在谓词词汇条目中的额外派生论元可以在句法中引入（Needham & Toivonen 2011）。因此，区分论元与附加语的标准必须是纯句法的。

论元与附加语之间的主要经验差异可以用 Dowty (1982) 的次范畴化测试来表述：修饰语可以省略，而论元不可以。在像 LFG 这样不使用空中心词的语法中（见 Belyaev 2023a [本卷]），这一标准显然不够普遍，因为在 f-结构中存在的语法功能在 c-结构中可能没有实现，例如在代词脱落情况下（见上文第 3.3.1 节）。通常，pro 这类“空”元素及其特征的存在会通过一致或论元并入反映在形态中，尽管有些语言，如日语，以允许几乎不受限制的代词脱落而著称——对这些语言来说，用次范畴化测试区分论元与附加语尤其成问题。

另一个真正句法的标准是，附加语可以自由地任意增殖，而论元不能（Kaplan & Bresnan 1982: 40）：

#ex(9)[
  The girl handed the baby a toy on Tuesday#sub[adj] in the morning#sub[adj].
]

#ex(10)[
  #box[$∗$] The girl saw the baby#sub[obj] the boy#sub[obj].
]

关键在于，增殖测试只对同一类型的附加语有意义。一个小句至多可以有一个主语和宾语，但可以有若干旁格或间接宾语（详见下文第 3.5.2 和 3.5.3 节）。但具有同一语义角色的间接宾语或旁格仍然只能有一个：

#ex(11)[
  #box[$∗$] John went to Moscow to Red Square.
]

其他标准与 LFG 对语法功能的具体理解、它们的相对排序以及长距离依存的许可有关。例如，某些代词，如挪威语中的反身代词 seg selv，其共指被特别限制为与共论元共指（Hellan 1988），因此不能出现在附加语位置。(12) 中的例子引自 Dalrymple et al. (2019)。在 (12a) 中，这个反身代词是与主语共指的直宾——二者都是论元。类似地，在 (12b) 中，反身代词用于一个 PP 中，该 PP 是动词 ‘告诉’ 所选择的旁格论元。但在 (12c) 中，包含反身代词的介词短语不是谓词的论元，因此不能以主语为先行语。因此，seg selv 在 (7) 层级中的截断点就在 adj, xadj 的左侧。

#ex(12)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.5em, align: (left + top, left + top),
    [a.], [
      #set text(size: 8.8pt)
      挪威语（日耳曼语族 > 印欧语系）\
      #grid(columns: 4, column-gutter: 0.35em, row-gutter: 0.18em, align: left,
        [Jon], [forakter], [seg selv.], [],
        [Jon], [despises], [self], [])
      ‘Jon#sub[i] 憎恨他自己#sub[i]。’
    ],
    [b.], [
      #set text(size: 8.8pt)
      #grid(columns: 7, column-gutter: 0.35em, row-gutter: 0.18em, align: left,
        [Jon], [fortalte], [meg], [om], [seg selv.], [], [],
        [Jon], [told], [me], [about], [self], [], [])
      ‘Jon#sub[i] 告诉我关于他自己#sub[i] 的事。’
    ],
    [c.], [
      #set text(size: 8.8pt)
      #box[$∗$] #grid(columns: 7, column-gutter: 0.35em, row-gutter: 0.18em, align: left,
        [Hun], [kastet], [meg], [fra], [seg selv.], [], [],
        [she], [threw], [me], [from], [self], [], [])
      （‘她#sub[i] 把我从她自己#sub[i] 身边扔开。’）
    ]
  )
]

文献中也普遍假定从附加语进行 wh-提取是不可能的（Pollard & Sag 1987, Huang 1982, Rizzi 1990）。然而，这一约束似乎并非跨语言普遍，或者至少不适用于所有类型的修饰语。例如，在英语中虽然从从句附加语提取被禁止 (13)，但从 PP 提取是允许的 (14)。

#ex(13)[
  #box[$∗$] Which man did John leave when he saw #underline[　]?
]

#ex(14)[
  Which bed did David sleep in #underline[　]?
]

#subsec[项与非项]

另一个区分是核心论元即项（terms）与非核心论元即非项（non-terms）之间的区分。

#ex(15)[
  #align(center)[
    #box[$underbrace("subj" > "obj" > "obj"_theta, "项（terms）") > "comp", "xcomp" > "obl"_theta > "adj", "xadj"$]
  ]
]

没有一套普遍适用的测试来区分项与非项，但不同语言中的许多构式系统地对此区分敏感；关于项性的详细讨论见 Alsina (1993)。其中一些约束将在以下各节讨论。

#subsubsec[一致]

在许多语言中，动词一致似乎只可能与项，即主语、宾语或次宾语发生。这一思想至少可追溯到 Johnson (1977: 157)，他在那里称之为一致律（Agreement Law）。它在关系语法中具有同样地位（Frantz 1981）。与主语的一致非常普遍；许多语言也有（强制性或可选性）与直接宾语的一致；WALS 中的地图（Siewierska 2013）在 378 种语言的样本中引用了 193 种同时具有主语（A/S）和宾语（P）一致的语言。仅宾语（更确切地说，P/S）一致则少得多，在上述样本中只有 24 种语言表现出这种一致。索引其他论元更为罕见，但有些语言，如巴斯克语（孤立语言），也与次宾语一致。如 (16) 所示，巴斯克语中的限定双及物动词在人称和数上与作格（subj）、绝对格（obj）和与格（obj#sub[θ]）论元一致。

#ex(16)[
  #grid(columns: (auto, 1fr), column-gutter: 0.6em, align: (left + top, left + top),
    [], [
      #set text(size: 8.8pt)
      巴斯克语（孤立语言）\
      #grid(columns: 2, column-gutter: 0.4em, row-gutter: 0.18em, align: left,
        [d-a-kar-ki-da-zu], [],
        [3sg.abs-prs-bring-dat-1sg.dat-2sg.erg], [])
      ‘你把（它）带给我。’（Hualde et al. 2003: 209）
    ]
  )
]

从当前 LFG 文献来看，尚不清楚把一致限制于项是理论公设还是经验观察，因为一致控制者的项性通常由独立的句法证据确认。

#subsubsec[控制]

跨语言地，只有项倾向于成为控制构式中的控制者或被控制者，无论是词汇决定的（从句补足语）还是非词汇决定的（从句附加语）。例如，Kroeger (1993) 表明，在他加禄语中，只有项可以在分词补足语构式中充当照应控制对象#footnote[关于 LFG 中照应控制与功能控制（“提升”）的区分，见下文第 4.3.2 节和 Vincent 2023 [本卷]。]，并在附加语构式中充当控制者。据 Kroeger，他加禄语中的语态后缀把任何论元提升到主语地位，而原来的主语（施事）变成 obj#sub[θ]（例子见下文 (23)）。#footnote[这类论元必须被视为次宾语，因为它们由标记直接宾语的同一个属格前附词 ng= 标记，而当施事被降级时，直接宾语的映射不变。] 因此，(17) 示主动语态的动词 ‘读’；控制者是主语。在 (18) 中，动词 ‘读’ 带“宾语语态”后缀：受事被提升到主语地位，并带主格前附词 ang=。被控制者仍然是施事，在这个例子中施事被降为 obj#sub[ag]。最后，(19) 表明旁格，即不是主语、直接宾语或语态构式中被降级的类施事论元的论元，不能充当被控制者，即使它们具有相同的语义角色 Agent。

#ex(17)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #set text(size: 8.8pt)
      他加禄语（马来-波利尼西亚语族 > 南岛语系）\
      #grid(columns: 9, column-gutter: 0.3em, row-gutter: 0.18em, align: left,
        [In-abut-an], [ko], [siya=ng], [\[nagbabasa], [subj ng=komiks], [sa=eskwela.\]], [], [], [],
        [pfv-find-dv], [1sg.gen], [3sg.nom=comp], [], [av.ipfv.read], [gen=comics], [dat=school], [], [])
      ‘我撞见他在学校读漫画书。’（Kroeger 1993，转引自 Dalrymple et al. 2019: 16）
    ],
    [b.], [],
    [c.], []
  )
]

#ex(18)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [], [
      #set text(size: 8.8pt)
      #grid(columns: 8, column-gutter: 0.3em, row-gutter: 0.18em, align: left,
        [In-iwan-an], [ko], [siya=ng], [\[sinususulat], [obj#sub[ag] ang=liham.\]], [], [], [],
        [pfv-leave-dv], [1sg.gen], [3sg.nom=comp], [], [ipfv.write.ov], [nom=letter], [], [])
      ‘我留下他写那封信。’（Kroeger 1993，转引自 Dalrymple et al. 2019: 16）
    ]
  )
]

#ex(19)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [], [
      #set text(size: 8.8pt)
      #box[$∗$] #grid(columns: 10, column-gutter: 0.3em, row-gutter: 0.18em, align: left,
        [In-abut-an], [ko], [si=Luz], [na], [\[ibinigay], [ni=Juan], [ang=pera], [obl#sub[goal].\]], [], [],
        [pfv-find-dv], [1sg.gen], [nom=Luz], [link], [], [iv.ipfv.give], [gen=Juan], [nom=money], [], [])
      （‘我撞见卢兹被胡安给钱。’）（Kroeger 1993，转引自 Dalrymple et al. 2019: 16）
    ]
  )
]

类似地，Kibrik (2000) 论证说，在阿尔奇语（列兹金语族 > 东北高加索语系）中，任何核心论元/项（主语或直接宾语）都可以在控制构式中充当被控制者。

#subsubsec[反身化]

Kibrik (2000) 实际上声称，不仅控制构式，阿尔奇语中的大多数构式都不在项与非项的区分之外单独挑出任何论元。他表明，领属反身代词可以由主语或直接宾语（即 A、S 或 P）控制，方向不限 (20a)，但不能由非核心论元控制 (21)。

#ex(20)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.5em, align: (left + top, left + top),
    [a.], [
      #set text(size: 8.8pt)
      阿尔奇语（列兹金语族 > 东北高加索语系）\
      #grid(columns: 4, column-gutter: 0.35em, row-gutter: 0.18em, align: left,
        [tow-mu#sub[i]], [žu-n-a-ru#sub[i]], [łːonnol], [a\<r\>č-u],
        [he-erg], [self-gen-emph-cl2], [wife(cl2)], [〈cl2〉kill-prf])
      ‘他#sub[i]（代词，作格）杀死了他（反身代词）的妻子#sub[i]（绝对格）。’（A > P）
    ],
    [b.], [
      #set text(size: 8.8pt)
      #grid(columns: 4, column-gutter: 0.35em, row-gutter: 0.18em, align: left,
        [tor#sub[i]], [že-n-a-w#sub[i]], [bošor-mu], [a\<r\>č-u],
        [she], [self-gen-emph-cl1], [husband(cl1)-erg], [〈cl2〉kill-prf])
      ‘她#sub[i]（反身代词）的丈夫（作格）杀死了她（代词，绝对格）。’（P > A）\
      （Kibrik 2000: 62）
    ]
  )
]

#ex(21)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.5em, align: (left + top, left + top),
    [a.], [
      #set text(size: 8.8pt)
      #grid(columns: 5, column-gutter: 0.35em, row-gutter: 0.18em, align: left,
        [tow#sub[i]], [žu-n-a-bu#sub[i]], [abej.me-tːi-š], [kʼolma-ši], [w-i],
        [he], [self-gen-emph-cl1.pl], [parents(cl1.pl)-super-el], [separate-adv], [cl1-be.prs])
      ‘他#sub[i]（代词，绝对格）与他的#sub[i]（反身代词）父母分开住。’（subj > obl）（同上）
    ],
    [b.], [
      #set text(size: 8.8pt)
      #box[$∗$] #grid(columns: 6, column-gutter: 0.35em, row-gutter: 0.18em, align: left,
        [tow.mu-tːi-š#sub[i]], [žu-n-a-bu], [abaj], [kʼolma-ši], [b-i], [],
        [he-super-el], [self-gen-emph-cl1.pl], [parents(cl1.pl)], [separate-adv], [cl1-be.prs], [])
      （‘他的#sub[i]（反身代词）父母（绝对格）与他#sub[i]（代词，绝对格）分开住。’）（obl > abs）（同上）
    ]
  )
]

因此，虽然主语取向的反身代词出现在许多语言中（见 Dalrymple 1993 和 Rákosi 2023 [本卷]），阿尔奇语的不同之处在于它有主语和宾语即项取向的反身代词。

#subsec[语义受限制与语义不受限制的论元]

把语法功能分类为项和非项使我们能够区分主语、宾语与所有其他语法功能。但“主要”宾语与“次要”宾语（obj 与 obj#sub[θ]）之间的区别仍未定义。这一区别由另一个分类——把语法功能分为语义受限制论元和语义不受限制论元——来捕捉：

#ex(22)[
  #align(center)[
    #box[$underbrace("subj" > "obj", "语义不受限制") > "obj"_theta > "comp", "xcomp" > "obl"_theta > "adj", "xadj"$]
  ]
]

如上所述，语法功能名称 obj#sub[θ] 和 obl#sub[θ] 中的 θ 表示该论元填充的特定题元角色。因此它们是语法功能家族，每个都与特定语义角色相关联：obl#sub[goal]、obj#sub[theme] 等。在这一点上，它们与主语（subj）和直接宾语（obj）形成对比，后者没有附加这种额外限定词。

题元角色的具体清单在 LFG 中并未达成一致。就 obj#sub[θ] 和 obl#sub[θ] 而言，甚至不清楚 θ 中出现的角色是普遍的还是语言特有的（θ 常常等同于介词提供的 pcase 值，这一事实暗示后者）。关于从题元角色到语法功能的映射的更多信息，见 Findlay et al. 2023 [本卷]。

语义受限制语法功能与语义不受限制语法功能之间区分的一个后果是，只有后者可以在语义层面是非论元；前者必须被指派某个题元角色。这反过来预测：第一，缺少任何语义角色的论元（虚词或假位论元），如英语的 it 或 there（如 It rained 中的 it），只能出现在主语或直接宾语位置；第二，“提升”（LFG 术语中的功能控制）只有当主句位置是 subj 或 obj 时才可能。

下面我将详细讨论把每个这些语法功能视为语义受限制或不受限制的动因。

#subsec[不受限制的语法功能]

#subsubsec[主语]

主语的关键特征之一是它们不限于一种语义角色（Fillmore 1968）。被动构式的存在完美地说明了主语的语义不受限制性：同一个词汇动词可以以施事（主动语态）或受事（被动语态）作为主语。有些语言走得更远，允许把任何论元提升到主语地位，只要它具有话语显著性，或出于句法原因。他加禄语就是这样的语言，根据 Kroeger (1993) 的分析，动词上的语态后缀决定哪个论元承担 subj 语法功能：

#ex(23)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.45em, align: (left + top, left + top),
    [a.], [
      #set text(size: 8.8pt)
      他加禄语（大中菲律宾语族 > 南岛语系）\
      主动语态\
      #grid(columns: 5, column-gutter: 0.3em, row-gutter: 0.18em, align: left,
        [B\<um\>ili], [ang=lalake], [ng=isda], [sa=tindahan.], [],
        [\<prf.av\>buy], [nom=man], [gen=fish], [dat=store], [])
      ‘那个男人在商店买了鱼。’
    ],
    [b.], [
      #set text(size: 8.8pt)
      宾语语态\
      #grid(columns: 5, column-gutter: 0.3em, row-gutter: 0.18em, align: left,
        [B\<in\>ili-∅], [ng=lalake], [ang=isda], [sa=tindahan.], [],
        [\<prf\>buy-ov], [gen=man], [nom=fish], [dat=store], [])
      ‘那个男人在商店买了那条鱼。’
    ],
    [c.], [
      #set text(size: 8.8pt)
      与格语态\
      #grid(columns: 5, column-gutter: 0.3em, row-gutter: 0.18em, align: left,
        [B\<in\>ilih-an], [ng=lalake], [ng=isda], [ang=tindahan.], [],
        [\<prf\>buy-dv], [gen=man], [gen=fish], [nom=store], [])
      ‘那个男人在商店买了鱼。’
    ],
    [d.], [
      #set text(size: 8.8pt)
      工具语态\
      #grid(columns: 5, column-gutter: 0.3em, row-gutter: 0.18em, align: left,
        [Ip\<in\>am-bili], [ng=lalake], [ng=isda], [ang=pera.], [],
        [\<pfv\>iv-buy], [gen=man], [gen=fish], [nom=money], [])
      ‘那个男人用那笔钱买了鱼。’
    ],
    [e.], [
      #set text(size: 8.8pt)
      受益语态\
      #grid(columns: 5, column-gutter: 0.3em, row-gutter: 0.18em, align: left,
        [I-b\<in\>ili], [ng=lalake], [ng=isda], [ang=bata.], [],
        [bv-\<prf\>buy], [gen=man], [gen=fish], [nom=child], [])
      ‘那个男人为孩子买了鱼。’
    ]
  )
]

主语的形式标记通常也不直接从其语义角色派生。我们上面看到，在他加禄语中，主语总是带主格介词 ang。在允许非典范主语标记的语言中，格标记与主语的语义角色之间仍然没有一致关联。例如，冰岛语旁格主语从不类施事，但格标记的选择在其他方面并不一致地与特定语义角色相关（Jónsson 2003）。即使在达吉斯坦（东北高加索）语言中，体验者主语通常标与格而不是作格，哪个动词选择哪个格仍有一些变异；例如，在古布登达尔格瓦语中，动词 ‘看见’ 选择作格，动词 ‘想要’ 选择与格，而在关系密切的胡杜茨达尔格瓦语中，两个动词都带与格主语（Ganenkov 2013: 246）。#footnote[值得指出的是，有人认为某些达吉斯坦语言缺少主语语法功能。如上所述，Kibrik (2000) 论证说，在阿尔奇语中只能区分核心论元（LFG 中的项），但没有证据表明任一核心论元具有特权地位。主语的普遍性将在第 4.2.4 节讨论。] 简言之，主语通常不论其语义角色都得到一致编码，而当标记存在变异时，通常也是词汇性的和特异的。

#subsubsec[直接宾语]

直接宾语也不与特定语义角色相关联。虽然在英语中直接宾语从不是施事，但它们仍可以有一系列语义角色：受事（John ate the cookie）、刺激（John saw David）、体验者（It surprised me）、客体（I gave the book to John）。正如他加禄语可以把各种论元提升为主语，有些语言允许通过所谓施益构式把论元提升为直接宾语。哈卡莱语（藏缅语族 > 汉藏语系）就是这样的语言，我依据 Peterson (2007: 15ff.) 来描述。在哈卡莱语中，及物动词的动词与两个核心论元——主语和宾语——一致，如 (24) 所示。

#ex(24)[
  #grid(columns: (auto, 1fr), column-gutter: 0.6em, align: (left + top, left + top),
    [], [
      #set text(size: 8.8pt)
      哈卡莱语（藏缅语族 > 汉藏语系）\
      #grid(columns: 2, column-gutter: 0.4em, row-gutter: 0.18em, align: left,
        [ʔan-kan-thoʔŋ], [],
        [subj.3pl-obj.1pl-hit], [])
      ‘他们打了我们。’（Peterson 2007: 16）
    ]
  )
]

可以合理假定，用 LFG 术语说，第一个前缀索引的论元是 subj，第二个前缀索引的论元是 obj。哈卡莱语还有一系列施益后缀，把额外的形态上无标记的论元引入动词的论元结构。其中一个标记是受益/受损后缀 -piak。当使用这个后缀时，占据 obj 位置的是新引入的论元，从 (25) 的一致模式可以看出：动词与第一人称单数受益论元（‘在我身上’）一致，而不是与第三人称单数受事（‘木板’）一致。

#ex(25)[
  #grid(columns: (auto, 1fr), column-gutter: 0.6em, align: (left + top, left + top),
    [], [
      #set text(size: 8.8pt)
      #grid(columns: 6, column-gutter: 0.35em, row-gutter: 0.18em, align: left,
        [ʔaa!], [tleem-pii], [khaa], [maʔ-tii], [tsun], [taar-nuu=niʔ],
        [interj], [wood.slab-aug], [deic], [dem-do], [deic], [old-woman=erg])
      #grid(columns: 2, column-gutter: 0.4em, row-gutter: 0.18em, align: left,
        [ʔa-ka-khaʔŋ-piak=ʔii…], [],
        [subj.3sg-obj.1sg-burn-mal=conn], [])
      ‘啊，那个老妇人把大木板给我烧了，而且……’（Peterson 2007: 17）
    ]
  )
]

#subsec[旁格]

把旁格视为语义受限制的功能家族的原因是，与主语和宾语不同，它们的标记总是随语义角色而变化。例如，英语中的 Goal 使用介词 to（如 Mary went to London），而 Source 使用介词 from（David came from Paris）。这证明把 obl 视为功能家族而不是单一语法功能是合理的。

这一架构决策的另一个原因是，一个小句中可能有多个旁格。在英语中，可以用 John moved from London to Paris 这样的句子说明，其中 from London 可分析为 obl#sub[source]，to Paris 为 obl#sub[goal]。不过这一点可能有争议，因为两个旁格中的任一个或两者都可以省略；因此 Zaenen & Crouch (2009) 提议完全取消 obl，用集合值 adj 替换 obl。然而在其他语言中，多个旁格论元的证据可能更有说服力。Dahlstrom (2014) 表明，在阿尔冈昆语系的梅斯克瓦基语中，旁格严格位于动词之前 (26)，而其他论元（主语、宾语、次宾语和补足语从句）出现在动词之后，如 (27) 所示，其中 Dahlstrom 把 ‘Wisahkeha’ 分析为直接宾语。

#ex(26)[
  #grid(columns: (auto, 1fr), column-gutter: 0.6em, align: (left + top, left + top),
    [], [
      #set text(size: 8.8pt)
      梅斯克瓦基语（阿尔冈昆语族 > 阿尔吉克语系）\
      #grid(columns: 4, column-gutter: 0.35em, row-gutter: 0.18em, align: left,
        [a˙kwi], [nekotahi], [wi˙h-nahi-iha˙-yanini], [],
        [not], [anywhere], [fut-be.in.habit.of-go(thither)-2/neg], [])
      ‘你永远不会去任何地方。’（Dahlstrom 2014: 57）
    ]
  )
]

#ex(27)[
  #grid(columns: (auto, 1fr), column-gutter: 0.6em, align: (left + top, left + top),
    [], [
      #set text(size: 8.8pt)
      #grid(columns: 5, column-gutter: 0.35em, row-gutter: 0.18em, align: left,
        [i˙ni=ke˙hi=ipi=meko], [e˙h-awataw-a˙či], [wi˙sahke˙h-ani], [metemo˙h-e˙h-a], [],
        [then=and=hrsy=emph], [aor-take.obj2.to-3>3′/aor], [W.-sg], [old.woman-dim-sg], [])
      ‘据说就在那时，那个老妇人把它拿给了 Wisahkeha。’（Dahlstrom 2014: 58）
    ]
  )
]

在梅斯克瓦基语中，旁格不是可选的，而是由动词词干或前动词要求的。例如，所有引述动词都要求一个旁格论元。因此，Dahlstrom 称为“旁格”的参与者在 LFG 意义上不能分析为附加语。

Dahlstrom 进一步表明，额外旁格论元可能与前动词（可视为一种施益标记）或复合动词词干相关联。当一个小句中出现多个旁格时，所有旁格都必须位于动词之前，并且每个旁格论元都必须与相关词根或前动词相邻。

#ex(28)[
  #grid(columns: (auto, 1fr), column-gutter: 0.6em, align: (left + top, left + top),
    [], [
      #set text(size: 8.8pt)
      #grid(columns: 5, column-gutter: 0.35em, row-gutter: 0.18em, align: left,
        [awitameko], [ke˙ko˙hi], [iši–], [ateška˙wi], [–išawihkapa],
        [not.pot=emph], [any.way], [thus–], [with.delays], [–thus.happen.to.S-2/pot])
      ‘你无论如何都不会经历延误。’（Dahlstrom 2014: 64）
    ]
  )
]

在 (28) 中，ateška˙wi 与动词词干相关联，而 ke˙ko˙hi 满足前动词 iši- 引入的价。这些旁格各自具有特殊位置，似乎为把它们视为单独的（尽管相关的）语义受限制语法功能提供了有力证据。

#subsec[次宾语]

在所有主要语法功能中，次宾语也许最难刻画。它们与宾语相似之处在于都是项，与旁格相似之处在于都是语义受限制的。但这些分类不容易转化为具体的经验特性。我们上面已经看到，分析为次宾语的论元与直接宾语相似，都是项，这使它们能够触发动词一致并充当被控制者。但这些标准并不总能用来区分 obj#sub[θ]；例如，两者都不适用于英语。次宾语的另一个使它们类似旁格的特性是语义受限制性。

次宾语最初被认为占据单一语法功能 obj2（Kaplan & Bresnan 1982），并根据英语和冰岛语等其他日耳曼语中像 (29) 这样的构式来识别。在英语中，obj2 的识别很直接，因为它是除主语和直接宾语之外唯一不由介词标记的论元（这是旁格的特性），也因为 (29) 中的双宾语构式与 (30) 中的旁格与格构式相互交替。因此，相同的题元角色映射到两种构式，它们在语序和格/介词标记上都不同。这意味着至少必须区分三种不同语法功能：obj、obl#sub[θ] 和 obj#sub[θ]。

#ex(29)[
  John gave [Mary]#sub[obj1] [a book]#sub[obj2].
]

#ex(30)[
  John gave [a book]#sub[obj1] [to Mary]#sub[obl].
]

Mary 在 (29) 中确实是直接宾语，尽管传统语法中由于它与格语义而称之为“间接宾语”，这可以从以下事实看出：在 (29) 的被动版本中，被提升到主语地位的是接受者 (31)。

#ex(31)[
  #grid(columns: (1.6em, 1fr), column-gutter: 0.4em, row-gutter: 0.3em, align: (left + top, left + top),
    [a.], [Mary was given a book.],
    [b.], [#box[$∗$] A book was given Mary.]
  )
]

被动化并不是宾语性的直接标准，因为在 LFG 中被动是词汇过程而不是句法转换（Dalrymple et al. 2019: 28）。但间接地，词汇映射约束确实决定哪些论元可以被被动化。宾语可以被被动化，因为它们本质上被分类为 [−r]，并且在缺少更高排名论元时填充定义为 [−o, −r] 的 subj 语法功能。相反，次宾语不能被被动化，因为它们本质上定义为 [+o]。这是次宾语区别于直接宾语的关键特征之一。

在英语中，obj2 这个标签可能确实合适，因为只能有一个次宾语，而且这个宾语只与一个语义角色（客体）相关联。但其他语言更广泛地使用次宾语功能，可能存在多个 obj#sub[θ]，每一个都限于不同的语义角色。例如，Bresnan & Moshi (1990) 把基查加语（班图语）分析为具有多个题元受限制宾语的动词索引，每一个在动词形式中都有自己的位置：

#ex(32)[
  #grid(columns: (auto, 1fr), column-gutter: 0.6em, align: (left + top, left + top),
    [], [
      #set text(size: 8.8pt)
      基查加语（班图语）\
      #grid(columns: 2, column-gutter: 0.4em, row-gutter: 0.18em, align: left,
        [n-ä-lꜝé-kú-shí-kí-kóṛ-í-à], [],
        [focus-1subj-pst-17obj-8obj-7obj-cook-appl-fv], [])
      ‘她/他在那里用它们把它煮了。’（Bresnan & Moshi 1990: 151）
    ]
  )
]

在这个例子中，三个宾语前缀里只有工具宾语（8obj-）是不受限制的；另外两个是题元宾语，分别占据语法功能 obj#sub[loc]（17obj-）和 obj#sub[patient]（7obj-）。

obj2 / obj#sub[θ] 的另一个用处是捕捉具有差分宾语标记（DOM）的语言中带格标记（话题性）宾语与无标记宾语之间的区别；在这些语言中，直接宾语可以由特殊（宾格）格标记，也可以不带标记（如第 2 节所讨论；另见 Butt 2023 [本卷]）。根据 Dalrymple & Nikolaeva (2011)，在许多这类系统中，带宾格标记的直接宾语具有语法功能 obj，而无标记宾语是 obj#sub[θ]。同样的区分也可能反映在一致模式中：Dalrymple & Nikolaeva (2011) 表明，在奥斯佳克语（鄂毕-乌戈尔语族 > 乌拉尔语系）中，触发一致的宾语是 obj，而不触发一致的是 obj#sub[θ]。就格标记而言，Butt & King (1996) 采取了相反观点，把焦点性的无标记宾语视为 obj。可能不同语言中观察到不同模式。也可能在某些语言中，这种区分不反映在任何显性格标记或一致上；理论本身对此不作任何约束。

#subsec[普遍性]

从这些例子可以清楚看出，次宾语与旁格非常相似，都是语义受限制的，并覆盖类似的语义角色集合。只有在那些有证据表明某些论元比旁格更显著（例如在格标记、动词形态或照应中）但不如直接宾语显著的语言中，才需要承认次宾语。并非所有语法都涉及如此精细的区分，在这个意义上 obj#sub[θ] 可能不是普遍的。

相比之下，LFG 中所理解和使用的 obl#sub[θ] 实际上是架构上必需的#footnote[假定了 obj#sub[θ] 不是普遍的。逻辑上说，如果语言只区分 subj、obj 和所有其他论元，那么后者称为 obj#sub[θ] 还是 obl#sub[θ] 并不重要。]，因为 subj 和 obj 只提供两个位置，不足以映射动词可能具有的所有题元角色。

最后，理论上某些语言可能不使用语法功能 obj。这样的语言将只有一个语义不受限制的功能 subj；所有其他论元都是具有各种语义角色的 obj#sub[θ] 或 obl#sub[θ]。它也将缺少被动，因为在词汇映射理论下，被动化取决于存在第二个 [−r] 论元被提升到主语地位。实际上，这将是一种大多数语义角色直接编码在句法中的语言，即语法功能与题元角色之间除了一个不受限制的论元外存在一一对应。这一思想以两种不同方式被讨论过。Börjars & Vincent (2008) 考虑是否应就这样放弃 obj 与 obj#sub[θ] 的区分（即所有语言中的所有宾语都是 obj#sub[θ]）。相反，Lander et al. (2021) 针对西切尔克斯语（西北高加索语）的具体情况提出了这一主张。西切尔克斯语是一种多式综合语，具有相当不寻常的施益前缀系统，不同于上面讨论的哈卡莱语那种更常见的类型学系统：见上文 (25)。在哈卡莱语中，由施益形态引入的额外论元被提升为 obj 地位，而原来的宾语被降为 obj#sub[θ]。在西切尔克斯语中，施益前缀只是引入额外论元而不改变现有论元的地位。绝对格论元不在动词上索引，对应的完整 NP（如果出现）带绝对格。所有其他论元由前缀引入，其完整 NP 对应物带旁格。例如，在 (33) 中，绝对格受事是 ‘盘子’（laʁe-xe-r），没有对应的动词前缀。另外三个论元带旁格：‘男孩’（č̣ʼale-m）对应前缀 jə-，‘女孩’（pŝaŝe-m）对应 ∅-r-，‘你’只由前缀 b-də- 表达。#footnote[颜色表示与小句论元相关联的词素和 f-结构，以便理解。作格主语（‘男孩’）为红色，带旁格标记的接受者（‘给女孩’）为棕色，无格伴随代词（‘与你’）为蓝色。]

#ex(33)[
  #grid(columns: (auto, 1fr), column-gutter: 0.6em, align: (left + top, left + top),
    [], [
      #set text(size: 8.8pt)
      西切尔克斯语（西北高加索语）\
      #grid(columns: 6, column-gutter: 0.35em, row-gutter: 0.18em, align: left,
        [č̣ʼale-m#sub[i]], [pŝaŝe-m#sub[j]], [laʁe-xe-r], [we#sub[k]], [qə-b-kdə-∅-jr-jə-itə-ʁe-x], [],
        [boy-obl], [girl-obl], [dish-pl-abs], [you.sg], [dir-2sg.io-com-3sg.io-dat-3sg.erg-give-pst-pl], [])
      ‘那个男孩把盘子给了女孩，和你一起（单数）。’（Lander et al. 2021: 226）
    ]
  )
]

Lander et al. (2021) 主张对西切尔克斯语作句法作格分析，表明绝对格论元在某些构式中具有特权地位；它被指派语法功能 subj。相反，他们没有发现区分不同类型被索引论元的证据，并把它们全部分析为 obj#sub[θ]：作格施事是 obj#sub[agent]，接受者是 obj#sub[recip]，工具是 obj#sub[instr] 等。因此，在他们分析中，句子 (33) 得到 f-结构 (34)。

#ex(34)[
  #align(center)[
    #fs(
      ("pred", [‘give〈subj, obj#sub[ag], obj#sub[goal], obj#sub[com]〉’]),
      ("tense", "past"),
      ("dir", "qə"),
      ("subj", fs(("pred", "‘dish’"), ("pers", "3"), ("num", "pl"))),
      ([obj#sub[ag]], fs(("pred", "‘boy’"), ("pers", "3"), ("num", "sg"))),
      ([obj#sub[goal]], fs(("pred", "‘girl’"), ("pers", "3"), ("num", "sg"))),
      ([obj#sub[com]], fs(("pred", "‘pro’"), ("pers", "2"), ("num", "sg")))
    )
  ]
]

根据 Lander et al.，西切尔克斯语确实对不索引并由后置词标记的论元使用语法功能 obl#sub[θ]，但该语言不需要语法功能 obj。

#sec[个别语法功能]

#subsec[一般说明]

上一节描述了按照三个参数对语法功能进行交叉分类：可支配性、项性和语义受限制性。这主要把语法功能细分为四类：(1) subj 和 obj（可支配、语义不受限制的项）；(2) obj#sub[θ]（可支配、语义受限制的项）；(3) obl#sub[θ]（可支配、语义不受限制的非项）；(4) adj（不可支配）。然而，这不足以刻画所有语法功能，原因如下。首先，(x)comp 和 poss 限于相当特定的句法构型，不太容易适合这一图景：虽然 (x)comp 当然是可支配的，但它是否是项并不清楚；至于 poss，虽然它当然是语义不受限制的，但它是否是项以及实际上是否可支配并不清楚。其次，subj 与 obj 之间的区分仍未说明。#footnote[如上所述，词汇映射理论把它们都分类为语义不受限制的 [−r]，但 obj 是“宾语性” [+o]，而 subj 不是 [−o]。然而这一区分只在把题元角色映射到语法功能时起作用；它并不涉及主语和宾语的实际上句法特性，而后者才是本章的焦点。] 第三，语法功能的交叉分类并不意在解释其全部特性：即使像 obj#sub[θ] 这样其存在由交叉分类本身预测的语法功能，也可能有不从其类别成员身份推出的个别特性。

因此，在本节中，我将从上面勾勒的“大图景”出发，转向刻画 LFG 中某些更具特色的语法功能的独特性质，有时把它们与其他语法功能放在一起以便形成更好的对照。主语与所有其他语法功能相对立，将在第 4.2 节单独讨论。许多 LFG 方法类似地处理从句补足和非动词谓语，二者都在第 4.3 节讨论。LFG 对领属者的处理相当特殊：在许多方面它们像主语，但有时也被视为不可支配的，从而更像附加语。因此，它们在第 4.4 节单独处理。

#subsec[主语]

所有具有任何语法功能概念的语法框架都赋予主语特殊地位。其特性主要源于它在功能层级顶端的地位，将在第 4.2.1 节讨论。主语的中心性也提出了其普遍性问题，可以从三个不同角度来探讨。第一，主语在单一语言内部是否跨句子普遍，即是否所有句子都必须有主语（第 4.2.2 节）？第二，是否所有语言都以相同方式把语义论元映射到主语？例如，作格语言是否采用与宾格语言相同的映射？这在第 4.2.3 节讨论。最后，主语概念本身是否普遍——是否存在没有任何单一论元可以被认定为大多数句法关系和过程优先目标的语言（第 4.2.4 节）？

#subsec[核心特性]

主语可以刻画为小句中最显著的论元，这既体现在 (7) 的层级中，也体现在它通常是句子话题（至少在有句法宾格语言中）。与所有其他语法功能一样，没有一套特定测试能跨语言地定义主语。相反，作为 Keenan–Comrie 层级中排名最高的成分，它们预期总是参与依赖此层级的过程。更具体地说，如果一个句法构式总是只针对一个小句的一个论元，这个论元很可能被认定为主语。文献中提出了许多主语性测试（一个总结见 Andrews 2007）；#footnote[文献中通常提出的主语标准包括：格标记和一致；并列下的省略；反身代词的约束；不定式和动名词空主语（PRO）的控制；转换指称系统中的选择（同主语/异主语）。还提出了许多更多语言特有的测试。] 最终，具体的诊断集合应当根据具体语言来确定。

一个诊断是一致。我们上面看到，跨语言地只有项能控制一致。但如果一个语言中只有一个项是唯一的一致控制者，它必须是主语。Moravcsik (1978: 364) 提出一个类型学普遍规律：如果一种语言与不及物主语以外的任何成分有一致，它也必须表现出与不及物主语的一致。注意这个普遍规律经过仔细表述，以包括作格语言（只显示 S/P 一致），并且不会自动识别“宾格”意义（A/S）的主语。我将在下面回到非宾格语言中的主语性问题。

似乎也只有主语可以被“提升”，#footnote[基于跨语言数据，Falk (2006: 155–161) 论证说，只有带语法功能 pivot（在宾格语言中等于 subj，见第 4.2.3 节）的论元可以在功能控制（提升）构式中充当被控制者，唯一例外是某些波利尼西亚语言。对于后者，他允许功能控制的自内向外许可，不遵守他关于 pivot 的概括。] 即用 LFG 术语说，与主句中的项论元共享（功能控制）。英语只有主语到主语 (35) 和主语到宾语 (36) 提升。#footnote[一位审稿人提出像 This book is tough to read 这样的英语句子作为潜在反例；然而，Dalrymple & King (2000) 论证说这个构式涉及照应控制而不是提升/功能控制（关于某些语言中照应被控制者的项性约束，见上文第 3.4.2 节）。]

#ex(35)[
  John seemed [to agree].
]

#ex(36)[
  John believed David [to be crossing the street].
]

在冰岛语中，提升规则也适用于非主格（“奇特”）主语（Andrews 1982）。因此，在 (37a–c) 中动词分别选择宾格、与格和属格主语。

#ex(37)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.45em, align: (left + top, left + top),
    [a.], [
      #set text(size: 8.8pt)
      冰岛语（日耳曼语族 > 印欧语系）\
      #grid(columns: 3, column-gutter: 0.4em, row-gutter: 0.18em, align: left,
        [Drengina], [vantar], [mat.],
        [boys.def.acc], [lacks], [food.acc])
      ‘那些男孩缺食物。’
    ],
    [b.], [
      #set text(size: 8.8pt)
      #grid(columns: 4, column-gutter: 0.4em, row-gutter: 0.18em, align: left,
        [Barninu], [batnaði], [veikin.], [],
        [child.def.dat], [recovered.from], [disease.def.nom], [])
      ‘那个孩子从疾病中康复了。’
    ],
    [c.], [
      #set text(size: 8.8pt)
      #grid(columns: 3, column-gutter: 0.4em, row-gutter: 0.18em, align: left,
        [Verkjanna], [gætir], [ekki.],
        [pains.def.gen], [is.noticeable], [not])
      ‘那些疼痛不明显。’
    ]
  )
]

这种格标记在提升到主句后仍然保留 (38)。这些例子也说明主语性不仅独立于语义角色，也独立于格标记。

#ex(38)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.45em, align: (left + top, left + top),
    [a.], [
      #set text(size: 8.8pt)
      #grid(columns: 9, column-gutter: 0.3em, row-gutter: 0.18em, align: left,
        [Hann], [telur], [mig], [(í], [barnaskap], [sínum)], [vanta], [peninga.], [],
        [he], [believes], [me.acc], [(in], [foolishness], [his)], [to.lack], [money.acc], [], [])
      ‘他（在其愚痴中）相信我记得缺钱。’
    ],
    [b.], [
      #set text(size: 8.8pt)
      #grid(columns: 9, column-gutter: 0.3em, row-gutter: 0.18em, align: left,
        [Hann], [telur], [barninu], [(í], [barnaskap], [sínum)], [hafa], [batnað], [veikin.],
        [he], [believes], [child.def.dat], [(in], [foolishness], [his)], [to.have], [recovered.from], [disease.def.nom], [])
      ‘他（在其愚痴中）相信那个孩子已经从疾病中康复了。’
    ],
    [c.], [
      #set text(size: 8.8pt)
      #grid(columns: 4, column-gutter: 0.3em, row-gutter: 0.18em, align: left,
        [Hann], [telur], [verkjanna], [(í],
        [he], [believes], [pains.def.gen], [(in])
      #grid(columns: 4, column-gutter: 0.3em, row-gutter: 0.18em, align: left,
        [barnaskap], [sínum)], [ekki], [gæta.],
        [foolishness], [his)], [not], [noticeable])
      ‘他（在其愚痴中）相信那些疼痛不明显。’
    ]
  )
]

#subsec[有无主语句子吗？]

理论语言学中一个持续的问题是主语是否普遍——即是否存在无主语句子。注意这个问题本身有效这一事实源于 LFG 的假设：像 subj 这样的语法功能是理论基元（即使它们倾向于与一组典型经验诊断相关联）。如果主语只被定义为 args 列表中的最高排名论元（如更简句法和某些 HPSG 变体那样），那么只要谓词有任何句法论元，每个小句就自动会有“主语”。在 LFG 中，也假定主语大体上在不同意义上是显著的（下面详述），但这并不蕴含无主语句子不可能存在，哪怕只在语法的边缘。

话虽如此，(39) 中的主语条件在 LFG 中被广泛假定成立（Bresnan & Kanerva 1989）——作为理论规定，而不是框架架构的后果。大多数词汇映射理论版本也预测论元之一总会映射到 subj。

#ex(39)[
  #block(width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.7em)
    #text(weight: "bold")[主语条件：]\
    每个动词谓词都必须有主语。
  ]
]

主语条件当然在英语以及许多其他语言中成立。但它是否普遍？来自德语 (40) 和俄语 (41) 的例子乍看似乎是主语条件的例外。

#ex(40)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [], [
      #set text(size: 8.8pt)
      德语（日耳曼语族 > 印欧语系）\
      #grid(columns: 3, column-gutter: 0.4em, row-gutter: 0.18em, align: left,
        [… weil], [getanzt], [wird],
        [because], [danced], [become.prs.3sg])
      ‘因为有人在跳舞’
    ]
  )
]

#ex(41)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [], [
      #set text(size: 8.8pt)
      俄语（斯拉夫语族 > 印欧语系）\
      #grid(columns: 2, column-gutter: 0.4em, row-gutter: 0.18em, align: left,
        [menja], [tošnit],
        [I.acc], [nauseate.prs.3sg])
      ‘我觉得恶心。’
    ]
  )
]

(40) 中的德语例子有一个不带任何显性论元的不及物动词，尽管德语通常不是代词脱落语言。(41) 中的俄语动词只有一个宾格体验者论元；虽然俄语确实允许空主语，但它只在有限语境中并且总是可选地允许，而这里不能表达任何主格论元。然而，Berman (1999, 2003) 论证说，一致形态表明德语例子包含一个只有 pers 和 num 特征、没有 pred 值的空虚词主语。同样的分析可以扩展到俄语数据。

在 Kibort (2006) 讨论的像 (42) 这样的波兰语例子中，可以找到更有说服力的无主语句子。在这个构式中，动词以不定式形式出现，因此没有一致形态。对 Kibort 来说，这表明此类句子真正无主语。施事可以可选地表达，但作为旁格介词论元——而不是主语。

#ex(42)[
  #grid(columns: (auto, 1fr), column-gutter: 0.6em, align: (left + top, left + top),
    [], [
      #set text(size: 8.8pt)
      波兰语（斯拉夫语族 > 印欧语系）\
      #grid(columns: 4, column-gutter: 0.35em, row-gutter: 0.18em, align: left,
        [Słychać], [ją /], [jakieś], [mruczenie.],
        [hear.inf], [her.acc], [some.n.acc], [murmuring(n).acc])
      ‘能听见她/某种低语。’
    ]
  )
]

无主语句子也出现在 Lowe et al. (2021) 对梵语提升动词 śak ‘能’ 的分析中。当这个动词被动化时，可能的结果之一是提升的从句主语处于工具格，而宾语保持宾格：

#ex(43)[
  #grid(columns: (auto, 1fr), column-gutter: 0.6em, align: (left + top, left + top),
    [], [
      #set text(size: 8.8pt)
      梵语（印度-雅利安语族 > 印欧语系）\
      #grid(columns: 6, column-gutter: 0.35em, row-gutter: 0.18em, align: left,
        [rājabhī], [rāmaṃ], [hantuṃ], [na], [śakyate], [],
        [kings.ins], [R.acc], [slay.inf], [not], [can.pass.3sg], [])
      ‘罗摩不能被众国王杀死。’
    ]
  )
]

Lowe et al. 论证说，在这个构式中主句有两个论元：工具格是 obl#sub[θ]，从句是 xcomp，因此没有显性主语。#footnote[Lowe et al. 承认，如果假定 (x)comp 不作为单独语法功能存在（见第 4.3.1 节），那么小句本身将不得不被视为 subj。]

因此，主语条件作为一般规则可能并不普遍——尽管它作为总体趋势确实成立，因为无主结构如果有的话通常只出现在语法的边缘。

#subsec[非宾格语言中的主语]

主语的普遍性也可以从另一个角度受到质疑：相同的题元角色与语法功能之间的映射是否在所有语言中都成立？这在关于作格和其他非宾格对齐类型的文献中争论已久。大多数作格语言实际上只在形态上作格，即具有作格格标记但句法行为与宾格语言相同。但有少数语言被声称作格句法一致作格，例如迪尔巴尔语（Dixon 1979），尽管这一分析有争议，见 Legate (2012)；较不常见的句法对齐类型也有出现。这些事实要求对论元映射的标准方法进行调整。

LFG 中处理非宾格语言有两个基本提议。一个是在 Manning (1996) 中发展的，保留标准语法功能集合，但在不同语言中以不同方式把 subj 和 obj 映射到题元角色。因此，不及物动词总是有单一 subj 论元，而及物动词在宾格语言中把施事映射到 subj、受事映射到 obj (44a)；在作格语言中映射相反 (44b)。

#ex(44)[
  #grid(columns: (auto, auto, auto), column-gutter: 1.2em, row-gutter: 0.2em, align: left,
    [a. 宾格模式], [], [],
    [eat], [〈 ag　pt 〉], [],
    [], [ag ↦ subj], [pt ↦ obj],
    [b. 作格模式], [], [],
    [eat], [〈 ag　pt 〉], [],
    [], [ag ↦ obj], [pt ↦ subj]
  )
]

因此，在作格语言中，及物施事（A）是 obj，而及物受事（P）是 subj。这解释了为什么受事在各种构式中具有类主语特性。从传统视角把施事称为“直接宾语”既陌生又令人困惑，因此 Manning 提出替代术语 pivot（= subj）和 core（= obj，表示核心论元）。

这种方法适用于某个论元完全“接管”所有主语性句法特性的语言。但这类语言是例外而非规范。更常见的是，主语特性分布在及物施事（A）和绝对格论元（P）之间：有些构式按作格方式对齐，另一些仍以 A 为导向。例如，在阿什蒂达尔格瓦语（田野数据）中，动词上的性一致遵循作格模式（S/P），甚至可以是长距离的 (45)，这暗示句法作格。但反身代词约束仍然偏好 A 论元，如宾格语言中那样 (46)。

#ex(45)[
  #grid(columns: (auto, 1fr), column-gutter: 0.6em, align: (left + top, left + top),
    [], [
      #set text(size: 8.8pt)
      阿什蒂（达尔格瓦语 > 东北高加索语系）\
      #grid(columns: 5, column-gutter: 0.35em, row-gutter: 0.18em, align: left,
        [di-l], [šin], [d-ečː-ib], [ha\<d\>eχʷ-i], [], [],
        [I(m)-erg], [], [water(npl)], [npl-drink.pfv-pcvb], [\<npl\>finish.pfv-pret])
      ‘我喝完了水。’
    ]
  )
]

#ex(46)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.45em, align: (left + top, left + top),
    [a.], [
      #set text(size: 8.8pt)
      #grid(columns: 4, column-gutter: 0.35em, row-gutter: 0.18em, align: left,
        [rasul-li], [sin-na], [sa-w], [w-aˁqˁ.aqˁ-ipːi],
        [R.-erg], [self-gen], [self-m(abs)], [m-hurt.pfv-prf.3])
      ‘拉苏尔（作格）伤了他自己（绝对格）。’
    ],
    [b.], [
      #set text(size: 8.8pt)
      #box[$∗$] #grid(columns: 4, column-gutter: 0.35em, row-gutter: 0.18em, align: left,
        [sin-na], [sin-dil], [rasul], [w-aˁqˁ.aqˁ-ipːi],
        [self-gen], [self-erg], [R.(abs)], [m-hurt.pfv-prf.3])
      （预期译义：‘拉苏尔伤了他自己。’；字面：‘他自己（作格）伤了拉苏尔（绝对格）。’）
    ]
  )
]

Falk (2006) 观察到，跨语言地，主语特性恰好沿这些线索倾向于分为两类：照应显著性、转换指称、空表达、PRO 的控制（照应控制）以及一些其他特性如充当祈使句主语的能力，几乎总是与 A/S 相关联，即使在作格语言中也是如此。同时，与跨小句连续性有关的特性——功能控制、提取特性、长距离一致——以及某些次要特性（非构型语言中的外部结构位置、一致）在不同语言中可能与句子的不同论元相关联。

据此，Falk 提议把传统 LFG 语法功能 subj 重新表述为 ĝf，即最显著的论元（A/S），同时引入额外的连续功能 pivot，它可以与 ĝf 或 obj 等同。主语性特性沿 (47) 的线索分布在这两个功能之间。

#ex(47)[
  #grid(columns: (1fr, 1fr), column-gutter: 2em, row-gutter: 0.25em,
    [#text(weight: "bold")[根据 Falk (2006) 的主语特性]], [],
    [#text(weight: "bold")[ĝf]], [#text(weight: "bold")[pivot]],
    [照应显著性], [提取],
    [照应控制], [功能控制],
    [转换指称], [长距离一致],
    [空表达], [强制成分],
    [祈使句主语], [“外部”结构位置]
  )
]

在这两个功能中，只有 ĝf 可以恰当地称为语法功能：它取代 pred 特征值论元列表中的 subj；用词汇映射理论的话说，语义角色层级上最显著的论元映射到的正是这个功能。pivot 总是必须与动词论元之一结构共享，因此更恰当的特征是覆盖功能（见第 5 节）。

pivot 的所有多样表层表现可以概括为 Falk 所称的 pivot 条件，非正式总结于 (48)。这个条件意味着，所有跨小句依存，如果不是用 dis 这样的长距离依存特殊覆盖功能（用于“错位”，或早期方法中的话题和焦点：见第 5 节和 Kaplan 2023 [本卷]）来表述，就必须与 pivot 相联系。因此 pivot 是论元信息跨小句共享的通道。

#ex(48)[
  #block(width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.7em)
    #text(weight: "bold")[pivot 条件：]\
    向内穿过 f-结构进入另一个谓词—论元域，或横向进入并列 f-结构的路径，必须以功能 pivot 终止。（Falk 2006: 78）
  ]
]

在英语和其他纯宾格语言中，ĝf 和 pivot 总是由同一个 f-结构占据。Falk 称此类系统为“统一主语的”（uniform-subject）。在其他语言中，二者并不总是重合——这类语言称为“混合主语的”（mixed-subject）。混合主语类并不统一。其最广泛的成员是作格语言，其中 pivot 在不及物小句中与 ĝf 等同，在及物小句中与 obj 等同。

鉴于 (45)–(46) 的事实，阿什蒂达尔格瓦语可以分析为混合主语的作格语言，及物句 ‘女孩喝了水’ 的 f-结构如 (49) 所示。

#ex(49)[
  #align(center)[
    #fs(
      ("pred", "‘drink〈ĝf, obj〉’"),
      ("ĝf", fs(("pred", "‘girl’"), ("num", "sg"), ("gend", "f"), ("case", "erg"))),
      ("obj", fs(("pred", "‘water’"), ("num", "pl"), ("gend", "n"), ("case", "abs"))),
      ("pivot", $g$)
    )
  ]
]

菲律宾型对齐，如上文 (23) 所示，任何论元都可以通过语态形态成为“主语”，Falk 把它解释为提升到 pivot，如 (50)；最显著的论元 ĝf 不改变其映射。

#ex(50)[
  #grid(columns: (auto, auto), column-gutter: 1em, row-gutter: 0.35em, align: (left, left),
    [“主动语态”：], [$(arrow.t "pivot") = (arrow.t "ĝf")$],
    [“直接宾语语态”：], [$(arrow.t "pivot") = (arrow.t "obj")$],
    [“间接宾语/处所语态”：], [$(arrow.t "pivot") = (arrow.t "obj"_theta)$],
    [“工具语态”：], [$(arrow.t "pivot") = (arrow.t "obl"_"ins")$],
    […], […]
  )
]

有些语言并不完全适合统一主语与混合主语的区分。在像亚齐语这样话题显著的语言中，根据 Falk (2006: 172) 对 Durie (1985) 数据的解释，只要核心论元（ĝf 和 obj）带信息结构功能 topic，pivot 就可以与其中任何一个等同。因此 Falk 的方法并不要求 pivot 必然与特定论元功能相关联。

#subsec[普遍性]

由于 Falk 的框架把传统 subj 分成两个语法功能，它们在不同语言和构式中可以与不同论元等同，因此传统意义上的主语——即支配所有句法规则和过程的单一最高排名语法功能——并不普遍。但我们也可以问 ĝf 和 pivot 是否普遍。

说一种语言缺少 ĝf 有两种方式。一种是这种语言在句法中直接编码题元角色。文献中对不同语言提出过此类主张，特别是在类型学传统中。Falk (2006: 169) 观察到，用 LFG 术语说，这等于说该语言只有旁格语法功能：obl#sub[ag]、obl#sub[pat] 等。这反过来蕴含该语言不会有核心论元与非核心论元的区分——这一预测具有经验后果。评估亚齐语的这种可能性时——亚齐语曾被声称其语法不指称语法关系（Van Valin & LaPolla 1997）——Falk 得出结论说，其句法确实区分核心功能与非核心功能，因此需要指称 ĝf。类似地，Kibrik (2000) 如第 3.4.3 节所述，论证说阿尔奇语中的大多数构式只对项（核心论元）与非项的区分敏感。但阿尔奇语中有一个构式以 A/S 论元为导向（即用 Falk 的术语说，ĝf）：同小句反身化。尽管如此，语言只有旁格论元的理论可能性仍然存在，值得更详细研究，尽管根据我们当前的理解状态，其存在似乎不太可能。

语言缺少 ĝf 的另一种相反意义是，如果它在核心论元之间作更精细的区分，即不以任何方式统一及物施事（A）和唯一的不及物论元（S）。#footnote[Falk 理论以及 LFG 语法关系观的一般另一个可能复杂因素是所谓分裂 S 语言，参见 Van Valin (1990)，有时被描述为具有主动对齐的语言，这一观点至少可追溯到 Sapir (1911)。在此类语言中，S 的标记取决于小句或谓词的特性，如施事性、控制和有界性。非宾格性（Perlmutter 1978）是相关现象，因为它相当于不同类不及物动词或不及物主语之间的差异。这种标记差异是否需要区分两种不同语法功能并不明显。LFG 工作倾向于用论元结构（参见 Bresnan & Zaenen 1990 对英语非宾格性的讨论）或语义（参见 Belyaev 2020 对阿什蒂达尔格瓦语动词上分裂 S 标记的讨论）来描述分裂不及物性。然而，分裂不及物性/主动对齐在 LFG 中仍需要更彻底和系统的处理。] 同样，这种方法在类型学/功能主义传统中很普遍，一个突出例子是 Dixon (1994)，他把 A、S 和 P 视为句法基元。这对类型学和跨语言比较有用：A、S 和 P 在 Haspelmath (2009) 的意义上是有效的比较概念。但应用于个别语法时，这种区分似乎过于精细，不能捕捉重要概括。例如，众所周知，在绝大多数语言中，无论其其他对齐模式如何，ĝf 在照应构式中都高于其他论元。也不存在 S、A 和 P 具有彼此不同、不相交特性集的“句法三分”语言。#footnote[Kibrik (1997: 323–326) 声称根据 Van Valin (1981) 的分析，在哈卡尔特克语（玛雅语系）中观察到句法三分对齐，Van Valin 在该语言中识别出多个 pivot。然而 Falk (2006: 93–94) 根据他的 LFG 分析把哈卡尔特克语解释为句法作格。]

因此，ĝf 很可能是普遍的。另一个问题是 pivot 缺失的语言会是什么样子，以及此类语言是否存在。pivot 缺失的语言并不是无法把 pivot 与任何语法功能容易地等同起来的语言；它可以与话题等同，如亚齐语，或与人称层级上的最高排名论元等同，如某些对奥吉布瓦语（阿尔冈昆语族 > 阿尔吉克语系，Rhodes 1994）的分析。pivot 缺失的语言倒更可能缺少按 pivot 条件 (48) 预测为 pivot 敏感的那类构式。例如，不会有跨小句提取，所有疑问句和关系句都局限在各自局部域内；并列和其他多小句构式中的共指也同样不涉及 pivot 敏感性。Falk 论证说，至少有两种语言，乔克托语和瓦尔皮里语，符合 pivot 缺失地位。因此，根据 Falk，pivot 不像 ĝf 那样普遍。

Falk 的方法富有洞见，提出了许多值得更彻底跨语言研究的强主张。它被广泛接受为 LFG 内处理作格和其他句法对齐的最充分解决方案，尽管许多作者仍继续对 Falk 的精细分析无关的语言（即主要是有句法宾格的语言）使用 subj-obj 区分。Falk 的 ĝf 和 pivot 概念也尚未与 LFG 相关领域的最新发展（如词汇映射理论和语义组合）完全整合。

#subsec[补足结构与谓词性非动词谓语]

在以上各节中，我大多避免讨论从句补足语，因为它们的专门语法功能 comp 在 LFG 中与其他语法功能不同。comp 不容易按项性和语义受限制性分类，而且它限于单一语义类型（小句/事态）对 LFG 来说也不寻常。事实上，(x)comp 作为单独语法功能的存在本身在理论文献中受到质疑，如第 4.3.1 节所讨论。在第 4.3.2 节中，我讨论封闭补足语（comp）与开放补足语（xcomp）的区别。非动词谓语有时也用语法功能 xcomp 分析，因此也在第 4.3.3 节同一标题下讨论。

#subsubsec[comp 的地位]

comp 作为 LFG 中专门语法功能的地位有争议。从一开始就假定所有从句补足语都归类为 comp（Kaplan & Zaenen 1989, Bresnan et al. 2016）。作为一个形式假设，这一想法值得怀疑：LFG 的精神一般是将范畴信息与功能信息分开，因此 f-结构不应区分 NP 补足语和 CP 补足语。由于这个原因，comp 的存在本身受到质疑，最早是 Alsina et al. (1996) 提出 comp 可以由 obj 替代。

支持 comp 的一个论据是它可以与 obj 和 obj#sub[θ] 共存，如 (51) 所示。

#ex(51)[
  David bet [Chris]#sub[obj] [five dollars]#sub[obj#sub[goal]] [that he would win]#sub[comp].
]

作为进一步论据，Dalrymple & Lødrup (2000) 表明，虽然英语、德语和瑞典语中的许多从句补足语确实像宾语一样行为，但另一些则不是。例如，在德语中，动词 ‘相信’ 的补足语可以由代词替代并移到小句开头位置 (52)；后一选项也适用于普通宾语 NP (53)。相反，对于 ‘高兴’ 的补足语，两种选项都不可能 (54)。

#ex(52)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.45em, align: (left + top, left + top),
    [a.], [
      #set text(size: 8.8pt)
      德语（日耳曼语族 > 印欧语系）\
      #grid(columns: 8, column-gutter: 0.3em, row-gutter: 0.18em, align: left,
        [Ich], [glaube], [dass], [die], [Erde], [rund], [ist.], [],
        [I], [believe], [that], [the], [earth], [round], [is], [])
      ‘我相信地球是圆的。’
    ],
    [b.], [Ich glaube es. #h(0.3em) ‘我相信它。’],
    [c.], [
      #set text(size: 8.8pt)
      #grid(columns: 6, column-gutter: 0.3em, row-gutter: 0.18em, align: left,
        [Dass], [Hans], [krank], [ist], [glaube], [ich.],
        [that], [Hans], [sick], [is], [believe], [I])
      ‘汉斯病了，我相信。’
    ]
  )
]

#ex(53)[
  #grid(columns: (auto, 1fr), column-gutter: 0.6em, align: (left + top, left + top),
    [], [
      #set text(size: 8.8pt)
      #grid(columns: 4, column-gutter: 0.35em, row-gutter: 0.18em, align: left,
        [Einen], [Hund], [habe], [ich],
        [a], [dog], [have], [I])
      #grid(columns: 2, column-gutter: 0.35em, row-gutter: 0.18em, align: left,
        [gesehen.], [],
        [seen], [])
      ‘一只狗，我看见过。’
    ]
  )
]

#ex(54)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.45em, align: (left + top, left + top),
    [a.], [
      #set text(size: 8.8pt)
      #grid(columns: 8, column-gutter: 0.3em, row-gutter: 0.18em, align: left,
        [Ich], [freue], [mich], [dass], [Hans], [krank], [ist], [],
        [I], [gladden], [myself], [that], [Hans], [sick], [is], [])
      ‘汉斯病了，我很高兴。’
    ],
    [b.], [#box[$∗$] Ich freue mich das / es.　（‘我很高兴它。’）],
    [c.], [#box[$∗$] Dass Hans krank ist freue ich mich.　（‘汉斯病了，我很高兴。’）]
  )
]

Dalrymple & Lødrup (2000) 得出结论说，虽然像 ‘相信’ 这样的动词的从句论元在德语中确实带功能 obj，但像 ‘高兴’ 这样的动词的补足语应被认定为真正的 comp。然而 Alsina et al. (2005) 通过引用加泰罗尼亚语和西班牙语数据来反驳这一结论。他们声称，像 (51) 这样的例子和 Dalrymple 与 Lødrup 引用的数据都只表明，单靠 obj 不足以捕捉所有类型从句补足语的行为。但如果某些补足语被视为 obj#sub[θ] 和 obl#sub[θ]，它们可以与直接宾语共存，其句法特性可以得到充分捕捉。Forst (2006) 对德语数据得出类似结论。

这场争论在 LFG 文献中仍在继续。因此 Belyaev et al. (2017) 得出结论说，莫克沙莫尔多瓦语的补足结构句法除了 obj 和 obl#sub[θ] 之外还需要诉诸 comp。莫克沙语及物动词有宾语一致形态。如第 3.4 节所讨论，一致是项的特征；控制一致的从句补足语因此可以被视为 obj。在莫克沙语中，按这个标准有一种分裂。事实动词控制一致，也可以由 pron 形式替代 (55)，像德语中 obj 补足语那样，可以被被动化、与名词并列，并由量化表达替代。

#ex(55)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.45em, align: (left + top, left + top),
    [a.], [
      #set text(size: 8.8pt)
      莫克沙莫尔多瓦语（莫尔多瓦语族 > 乌拉尔语系）\
      事实补足语\
      宾语一致\
      #grid(columns: 5, column-gutter: 0.3em, row-gutter: 0.18em, align: left,
        [učitʼəlʼ-sʼ], [sodas-inʼə /], [\*soda-sʼ], [što], [petʼɛ],
        [teacher-def.sg[nom]], [know-npst.3pl.o.3sg.s], [know-npst.3sg], [comp], [Peter])
      #grid(columns: 5, column-gutter: 0.3em, row-gutter: 0.18em, align: left,
        [erʼ], [mejnʼɛ], [vorʼg-əčnʼ-i], [urok-stə], [],
        [every], [what.tmpr], [run.away-ipfv-npst.3sg], [class-el], [])
      ‘老师知道（subj-obj）彼得总是缺课。’
    ],
    [b.], [
      #set text(size: 8.8pt)
      代词化\
      #grid(columns: 5, column-gutter: 0.3em, row-gutter: 0.18em, align: left,
        [mon], [kunarə], [soda-jnʼə], [što], [vasʼɛ],
        [I[nom]], [for.a.long.time], [know-pst.3.o.1sg.s], [comp], [Basil[nom]])
      #grid(columns: 5, column-gutter: 0.3em, row-gutter: 0.18em, align: left,
        [ašč-əlʼ], [tʼurʼma-sə], [—], [də], [mon-gə],
        [be-pqp.3sg], [prison-in], [—], [yes], [I-add])
      #grid(columns: 5, column-gutter: 0.3em, row-gutter: 0.18em, align: left,
        [tʼɛ-nʼ], [soda-sa], [], [], [],
        [this-gen], [know-npst.3sg.o.1sg.s], [], [], [])
      ‘我早就知道（subj-obj）巴西尔在监狱里。——是的，我也知道（subj-obj）这件事。’
    ]
  )
]

其他补足语小句不控制主句动词一致，即动词只与主语一致。但这一类并不统一。某些非事实补足语，如 ‘害怕’ 的补足语，可以由代词性后置词短语或旁格格标记代词替代——这些可以无争议地归类为旁格 (56)。但其他非事实动词的补足语，如动词 ‘说’，不能由代词替代——应使用副词性 ‘如此’ (57)。它们也不能由量化表达替代或与名词论元并列。Belyaev et al. (2017) 得出结论说，后一类补足语既不同于 obj 也不同于 obl#sub[θ]，应指派语法功能 comp。#footnote[还有另一种选择：这些不一致补足语可以是 obj#sub[θ]。这一想法有吸引力，因为 Dalrymple & Nikolaeva (2011) 把 DOM 系统中的某些无标记直接宾语分析为 obj#sub[θ]。在莫克沙语中，直接宾语可以带主格（无标记）或属格。确实，莫克沙语中与 ‘说’ 这类动词补足语相似的是无标记直接宾语：它们不触发一致，不能与量词共用；代词宾语总是带格标记等。但不清楚莫克沙语中无标记和属格直接宾语是否应指派不同语法功能：例如，带标记和无标记直接宾语可以并列（Natalia Serdobolskaya，个人通信）。相反，像 ‘说’ 这样的动词的补足语不能与名词短语并列（Belyaev et al. 2017）。因此对莫克沙语而言，答案取决于该语言中无标记直接宾语是否是 obj#sub[θ]，以及并列事实是否可以另作解释。]

#ex(56)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.45em, align: (left + top, left + top),
    [], [
      #set text(size: 8.8pt)
      莫克沙莫尔多瓦语（莫尔多瓦语族 > 乌拉尔语系）\
      非事实 ‘害怕’：代词化\
      #grid(columns: 5, column-gutter: 0.3em, row-gutter: 0.18em, align: left,
        [mon], [dumand-an], [što], [vasʼɛ], [af],
        [I[nom]], [think-npst.1sg], [comp], [Basil[nom]], [neg])
      #grid(columns: 5, column-gutter: 0.3em, row-gutter: 0.18em, align: left,
        [pastupanda-v-i], [institut-u], [—], [mon], [tožə],
        [enter-pass-npst.3sg], [institute-lat], [—], [I[nom]], [also])
      #grid(columns: 5, column-gutter: 0.3em, row-gutter: 0.18em, align: left,
        [tʼa-də], [pelʼ-an], [], [], [],
        [that-abl], [fear-npst.1sg], [], [], [])
      ‘我想（subj）巴西尔不会进大学。——我也害怕（subj）那件事。’
    ]
  )
]

#ex(57)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.45em, align: (left + top, left + top),
    [], [
      #set text(size: 8.8pt)
      非事实 ‘说’：不能代词化\
      #grid(columns: 4, column-gutter: 0.35em, row-gutter: 0.18em, align: left,
        [nu], [mon], [tʼaftə /], [\*tʼɛ-nʼ],
        [well], [I[nom]], [thus], [this-gen])
      #grid(columns: 4, column-gutter: 0.35em, row-gutter: 0.18em, align: left,
        [af], [dumand-an], [], [],
        [neg], [think-npst.1sg], [], [])
      {语境：‘巴西尔那么聪明，他肯定能以优异成绩通过考试！’——} ‘嗯，我不这么/ \*那样想（subj）。’
    ]
  )
]

然而，并非所有具有宾语一致或索引的语言都在不同补足语类型之间作出如此鲜明的区分。例如，西切尔克斯语（西北高加索语，多式综合语）对大多数从句补足语的处理与 NP 论元相同，这与该语言名词和动词区分较弱相一致（Letuchiy 2016）。

Letuchiy (2012) 还描述了俄语中从句补足语与 subj、obj 等“名词性”语法功能之间的显著差异。总体而言，数据强烈表明至少应承认 comp 是补足语小句的可能语法功能，尽管各语言使用这一可能性的程度似乎不同。obj 与 comp 补足语小句之间的语义差异也应更详细地研究。

#subsubsec[开放补足语与封闭补足语]

我们上面提到，LFG 中的从句补足语分为两个语法功能：comp 和 xcomp。前者称为“封闭的”，后者称为“开放的”。封闭从句补足语原则上完全自足，有自己的主语（例如限定补足语小句）；后者没有主语，其主语必须与另一小句的论元结构共享。开放补足语（xcomp）出现在称为功能控制的构式中，涉及主句的一个论元与从句的一个论元（通常是主语）之间的结构共享。功能控制通常用于表示所谓提升构式，如 (35)（此处重复），其 f-结构见 (58)。

#ex(35)[
  John seemed [to agree].
]

#ex(58)[
  #align(center)[
    #fs(
      ("pred", "‘seem〈xcomp〉subj’"),
      ("subj", fs(("pred", "‘John’"), ("pers", "3"), ("num", "sg"))),
      ("xcomp", fs(("pred", "‘agree〈subj〉’"), ("subj", "与主句 subj 共享")))
    )
  ]
]

LFG 中的功能控制与照应控制相对立，后者常用于分析英语中称为 Equi 或简单称为控制的构式，见 (59)。#footnote[这里的讨论呈现了问题的简化观点。在某些 LFG 工作中，功能控制不仅限于提升构式，也用于分析传统上称为 Equi 或控制的部分或全部构式。关于 LFG 中控制与提升的详细信息，见 Vincent 2023 [本卷]。]

#ex(59)[
  Chris told John#sub[i] [(PRO#sub[i]) to come tomorrow].
]

照应控制不涉及结构共享，只涉及从句中的隐性代词主语（PRO）；因此，其主语由照应控制的补足语被视为封闭的（comp）。(59) 的 f-结构如 (60) 所示，其中虚线表示共指。

#ex(60)[
  #align(center)[
    #fs(
      ("pred", "‘tell〈subj, obj, comp〉’"),
      ("subj", fs(("pred", "‘Chris’"), ("pers", "3"), ("num", "sg"))),
      ("obj", fs(("pred", "‘John’"), ("pers", "3"), ("num", "sg"))),
      ("comp", fs(
        ("pred", "‘come〈subj〉’"),
        ("subj", fs(("pred", "‘pro’"))),
        ("adj", $ { #fs(("pred", "‘tomorrow’")) } $)
      ))
    )
  ]
]

尚不清楚 comp 与 xcomp 之间的区分是否真的需要用来解释控制构式的行为。毕竟，强制结构共享的等式自动确保补足语小句的主语只显性表达一次：双重表达会导致 pred 冲突。f-结构不考虑元素的线性顺序或 c-结构位置，因此原则上论元在哪里表达并不重要。这意味着 LFG 默认允许像西切尔克斯语 (61) 中的反向提升构式（Sells 2006）。在 (61) 中，“提升”的 NP 只在从句中显性表达，从其格标记可以看出：作格由动词 ‘带领’ 选择。主句主语如果显性出现，就会是绝对格（如被划掉的代词所示）。

#ex(61)[
  #grid(columns: (auto, 1fr), column-gutter: 0.6em, align: (left + top, left + top),
    [], [
      #set text(size: 8.8pt)
      西切尔克斯语（西北高加索语）\
      #grid(columns: 5, column-gutter: 0.35em, row-gutter: 0.18em, align: left,
        [a-xe-r], [[] [a-xe-me], [se], [s-a-šʼe-new]], [∅-fježʼa-ʁe-x], [], [],
        [dem-pl-abs], [], [dem-pl-erg.pl], [1sg.abs], [1sg.abs-3pl.erg-lead-inf])
      #grid(columns: 2, column-gutter: 0.4em, row-gutter: 0.18em, align: left,
        [3abs-begin-pst-3pl.abs], [],
        [])
      ‘他们开始带领我。’（Potsdam & Polinsky 2012: 76）
    ]
  )
]

这个例子的英语对应形式会是 \*Began [they to lead me]（或者，举一个无争议的提升例子，\*Seem they to come）。这类例子的不合语法性需要独立解释（例如，英语的 xcomp 在 c-结构上由 VP 表达，VP 没有主语位置）。关于 LFG 对反向提升分析的进一步讨论，见 Vincent 2023: §7 [本卷]。

类似地，照应控制通常分析为通过像 (↑subj index) = (↑comp subj index)#footnote[在把共指视为语义关系的方法中，如 Haug (2013)，它不能在 f-结构中直接强制，但可以通过 Glue 意义构造器实现（Haug 2014, Asudeh 2023 [本卷]）。] 以及可能的 (↑comp subj pred) = ‘pro’ 这样的等式在句法上强制的共指。如果后一个等式存在，补足语小句中的显性主语会因 pred 冲突而被排除。如果不存在，论元表达只受一般照应要求约束，这就是为什么反向控制（Polinsky & Potsdam 2002）在大多数语言中由于违反 C 原则而不可能（关于 C 原则的细节见 Rákosi 2023 [本卷]）。

关键在于，这类约束源于普遍考量、功能等式和个别语法的一般原则，而不是源于补足语是 xcomp 而非 comp。因此，尚不清楚传统上 comp 与 xcomp 的区分是否仅仅是方便记号约定；二者都可以说指称同一语法功能。

#subsubsec[非动词谓语]

传统上，LFG 中用 xcomp 表示非动词谓语，把它们视为 be 等系动词的论元，如 (62) 所示。

#ex(62)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.35em, align: (left + top, left + top),
    [a.], [John is kind.],
    [b.], [
      #fs(
        ("pred", "‘be〈subj, xcomp〉’"),
        ("subj", fs(("pred", "‘John’"), ("pers", "3"), ("num", "sg"))),
        ("xcomp", fs(("pred", "‘kind〈subj〉’"), ("subj", " ")))
      )
    ]
  )
]

这实际上把非动词谓语变成了一种小句。这种方法的主要问题在于，所有能充当谓词的词汇项都必须有两个次范畴化框架，因为在正常语境中，至少名词，可能还有形容词（如果不假定它们是就其中心名词而言的谓语），不具有 subj 的价。如 Dalrymple et al. (2004) 所观察到的，这种方法的另一个问题是，已经带有主语的从句也可以充当谓语，如句子 The problem is that John came。这类从句没有开放的的主语位置可与主句主语共享。

主要替代方案是用特殊语法功能 predlink（Butt et al. 1999）替换 xcomp，predlink 不是开放补足语语法功能，因此不必共享主语价；John is kind 的 f-结构见 (63)，The problem is that John came 的见 (64)。

#ex(63)[
  #align(center)[
    #fs(
      ("pred", "‘be〈subj, predlink〉’"),
      ("subj", fs(("pred", "‘John’"), ("pers", "3"), ("num", "sg"))),
      ("predlink", fs(("pred", "‘kind’")))
    )
  ]
]

#ex(64)[
  #align(center)[
    #fs(
      ("pred", "‘be〈subj, predlink〉’"),
      ("subj", fs(("pred", "‘problem’"), ("det", "def"), ("pers", "3"), ("num", "sg"))),
      ("predlink", fs(
        ("pred", "‘come〈subj〉’"),
        ("subj", fs(("pred", "‘John’"), ("pers", "3"), ("num", "sg")))
      ))
    )
  ]
]

与 xcomp 方法相比，predlink 方法的一个缺点与以下事实有关：在有形容词一致的语言如俄语中 (65)，谓语形容词与主语在性上一致。在 (65a) 中，词 komnata ‘房间’ 是阴性，因此谓语形容词 malenʼkaja 是阴性。在 (65b) 中，dom ‘房子’ 是阳性，形容词也是阳性。

#ex(65)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.45em, align: (left + top, left + top),
    [a.], [
      #set text(size: 8.8pt)
      俄语（斯拉夫语族 > 印欧语系）\
      #grid(columns: 3, column-gutter: 0.4em, row-gutter: 0.18em, align: left,
        [Komnata], [byla], [malen’kaja.],
        [room(f).sg.nom], [was.f.sg], [small.f.sg.nom])
      ‘房间很小（阴性）。’
    ],
    [b.], [
      #set text(size: 8.8pt)
      #grid(columns: 3, column-gutter: 0.4em, row-gutter: 0.18em, align: left,
        [Dom], [byl], [malen’kij.],
        [house(m).sg.nom], [was.m.sg], [small.m.sg.nom])
      ‘房子很小（阳性）。’
    ]
  )
]

这在 xcomp 方法中很容易捕捉，因为形容词有自己的局部主语，可以与之保持一致：见 (66)。

#ex(66)[
  #align(center)[
    #fs(
      ("pred", "‘be〈subj, xcomp〉’"),
      ("subj", fs(("pred", "‘room’"), ("pers", "3"), ("num", "sg"), ("gend", "f"))),
      ("xcomp", fs(("pred", "‘small〈subj〉’"), ("subj", " ")))
    )
  ]
]

像 (67a) 中的定语形容词可以用循环 f-结构 (67b) 以同样方式处理（见 Haug & Nikitina 2012），词汇条目中只需一个一致模式 (68)。

#ex(67)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.35em, align: (left + top, left + top),
    [a.], [
      #set text(size: 8.8pt)
      俄语（斯拉夫语族 > 印欧语系）\
      #grid(columns: 2, column-gutter: 0.4em, row-gutter: 0.18em, align: left,
        [malenʼkaja], [komnata],
        [small(f).sg.nom], [room(f).sg.nom])
      ‘小房间’
    ],
    [b.], [
      #fs(
        ("pred", "‘room’"),
        ("pers", "3"),
        ("num", "sg"),
        ("gend", "f"),
        ("xadj", $ { #fs(("pred", "‘small〈subj〉’"), ("subj", " ")) } $)
      )
    ]
  )
]

#ex(68)[
  #grid(columns: (auto, 1fr), column-gutter: 1.2em, row-gutter: 0.25em, align: (left + top, left + top),
    [malenʼkaja], [#box[$A$] #grid(columns: (auto,), row-gutter: 0.2em,
      [#box[$(arrow.t "pred") = "‘small〈subj〉’"$]],
      [#box[$(arrow.t "subj num") = "sg"$]],
      [#box[$(arrow.t "subj gend") = "f"$]])]
  )
]

在 predlink 方法中，一致规则必须更复杂，使用像 (69a)（定语形容词）和 (69b)（谓语形容词）这样的自内向外功能表达式。

#ex(69)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.3em, align: (left, left),
    [a.], [#box[$((("adj" in arrow.t)) "num") = "sg"$]],
    [b.], [#box[$(((("predlink") arrow.t)) "subj num") = "sg"$]]
  )
]

还有一种方法是通过 ↑=↓ 把非动词谓语的 f-结构与小句的 f-结构统一；Dalrymple et al. (2004) 针对像日语这样谓语形容词不需要系词的语言 (70) 提出了这种方法。

#ex(70)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.35em, align: (left + top, left + top),
    [a.], [
      #set text(size: 8.8pt)
      日语（日本语系）\
      #grid(columns: 4, column-gutter: 0.4em, row-gutter: 0.18em, align: left,
        [hon], [wa], [akai], [],
        [book], [topic], [red], [])
      ‘书是红的。’
    ],
    [b.], [#fs(("pred", "‘red〈subj〉’"), ("subj", fs(("pred", "‘book’"))))]
  )
]

在日语中，这种分析相当合理，因为形容词在形态上是动词的一个子类。可以合理假定甚至定语形容词也有主语，因此总是有像 ‘red〈subj〉’ 这样的 pred 值。但对于像俄语这样形容词像名词一样变格的语言，把每个形容词都视为有主语的证据较少。因此，这种分析与 xcomp 方法有同样的缺点，需要为每个形容词或名词提供两个词汇定义。除此之外，它在结构上与 xcomp 和 predlink 两种方法都相当不同，因为它是单层级的。

总体而言，正如 Dalrymple et al. (2004) 所总结的，很可能三种方法都需要用来解释不同语言中的不同构式。关于 LFG 中系词构式的更多信息，见 Dalrymple et al. (2019: 189–197)。

#subsubsec[comp 的分类]

#subsubsec[项性]

从句补足语的项性在文献中不常讨论。这在很大程度上是由于语法功能 comp 本身的地位不清楚（见上文第 4.3.1 节）。Dalrymple et al. (2019) 给出了若干支持把 comp 视为非项语法功能的论据。如果把这个观点与从句补足语分为 comp 和 obj 的观点（Dalrymple & Lødrup 2000）结合起来，可以预测在有宾语一致的语言中，类 obj 补足语可能触发动词一致，而 comp 可能不触发。这一预测在莫克沙莫尔多瓦语（莫尔多瓦语族 > 乌拉尔语系）等语言中得到证实：如 Belyaev et al. (2017) 所论证的，动词与类 obj 补足语（主要是 ‘知道’ 这类事实动词的补足语）一致，但不与类 comp 补足语（主要是 ‘承诺’ 这类动词的命题补足语）一致：

#ex(71)[
  #grid(columns: (auto, 1fr), column-gutter: 0.6em, align: (left + top, left + top),
    [], [
      #set text(size: 8.8pt)
      莫克沙莫尔多瓦语（莫尔多瓦语族 > 乌拉尔语系）\
      #grid(columns: 5, column-gutter: 0.3em, row-gutter: 0.18em, align: left,
        [učitʼəlʼ-sʼ], [soda-si-nʼə /], [\*soda-sʼ], [što], [petʼɛ],
        [teacher-def.sg[nom]], [know-npst.3pl.o.3sg.s], [know-npst.3sg], [comp], [Peter])
      #grid(columns: 5, column-gutter: 0.3em, row-gutter: 0.18em, align: left,
        [erʼ], [mejnʼɛ], [vorʼg-əčnʼ-i], [urok-stə], [],
        [every], [what.tmpr], [run.away-ipfv-npst.3sg], [class-el], [])
      ‘老师知道（subj + obj）彼得总是缺课。’
    ]
  )
]

#ex(72)[
  #grid(columns: (auto, 1fr), column-gutter: 0.6em, align: (left + top, left + top),
    [], [
      #set text(size: 8.8pt)
      #grid(columns: 5, column-gutter: 0.3em, row-gutter: 0.18em, align: left,
        [paša], [abəščanda-sʼ /], [\*abəščanda-zʼə], [što], [il̥ʼсamanʼ],
        [Paul[nom]], [promise-pst.3sg], [promise-pst.3sg.o.3sg.s], [comp], [accompany.npst.1sg.o.3sg.s])
      #grid(columns: 2, column-gutter: 0.35em, row-gutter: 0.18em, align: left,
        [kud-u], [],
        [house-lat], [])
      ‘保罗承诺（subj）他会陪我回家。’
    ]
  )
]

#subsubsec[语义受限制性]

(x)comp 作为语义受限制功能的地位不那么清楚。当然，从句补足语在语义上是多样的：至少自 Kiparsky & Kiparsky (1970) 以来就区分了事实与非事实，此后文献中还讨论了其他区分，如事实、命题、事件（Peterson 1997）以及其他抽象对象（Asher 1993）之间的区分。然而，这是论元语义类型及其蕴含/预设的差异，与语义角色不直接相关；它也许更恰当地可以比作定指与不定指 NP 之间的区分——因为定指像事实一样预设其指称对象的存在，并具有其他类似特性（见 Melvold 1991）。

从句论元可能关联的语义角色范围很难确定，因为这些论元的分布相当受限。只有极少数动词带两个从句论元（例外是 prove、entail 等动词），而且这些动词都只有 subj 和 comp 论元；我不知道有任何动词带两个从句性非主语（comp、obj 或 obl）。从句论元通常不能带 NP 论元特有的标记，而且几乎从不经历价变过程（甚至归类为 obj 的从句补足语也可能难以被动化）。因此，几乎没有分布证据可以帮助区分 comp 的语义角色。纯粹推测地说，大多数 comp 是客体，一些是刺激（心理谓词），还有一些可以归类为 Goal（例如 try 这类动词）。用 Dowty (1991) 的术语说，这些都归入原角色 Patient；因此这些精细区分是否具有语法相关性仍是一个开放问题。Zaenen & Engdahl (1994) 认为它们不相关，并且 (x)comp 实际上是语义受限制的，因为这个语法功能只能由从句论元占据。类似地，区分 comp 和 obj 的 Dalrymple & Lødrup (2000)（见第 4.3.1 节）假定 comp 是语义受限制的，而这正是 comp 区别于 obj 之处。

替代方案是干脆避免明确把 comp 和 xcomp 归类为语义受限制或语义不受限制。Falk (2001) 提出 comp 和 xcomp 与所有其他语法功能不同，具有一个特殊特征 [c]（表示补足语）的正值。实际而言，这等同于 Zaenen & Engdahl (1994) 的立场。另一种方法是在语境中把 comp 视为对语义受限制或不受限制未充分指定，如 Berman (2007) 对德语的分析。

解决这个问题的困难恰好说明 comp 和 xcomp 确实与所有其他语法功能不同，需要特殊分析——如果要区分它们的话，如第 4.3.1 节所详细讨论的那样。

#subsec[领属者]

到目前为止，关于语法功能的讨论一直避免提及领属者。这是因为作为名词性依存成分，它们不容易与小句层面的其他语法功能相比较。

在 LFG 中，标准假定领属者带语法功能 poss。在小句语法功能中，它在两个方面最像 subj。第一，它是最显著的论元，因为除领属者外，名词可能只有旁格依存成分。第二，它是语义不受限制的。众所周知，领属者（在句法意义上，即属格依存成分）与其中心词可以有非常广泛的关系。领属者的语义非限制性还从以下事实明显可见：在许多语言中，属格在非限定小句中标记与限定小句中映射到 subj 相同的论元 (73)。

#ex(73)[
  #grid(columns: (1.6em, 1fr), column-gutter: 0.4em, row-gutter: 0.3em, align: (left + top, left + top),
    [a.], [The enemy destroyed the city.],
    [b.], [the enemy’s destruction of the city]
  )
]

因此，一些作者提议把 poss 还原为 subj（Sulger 2015）。然而，这似乎过于激进——至少对某些语言如此。Chisarik & Payne (2003) 最先引入一种混合方法，在名词短语中同时使用 subj 和 poss。他们分析了英语和匈牙利语，二者都允许两种领属者表达：英语有“萨克森属格” ’s 和 of 领属者，而匈牙利语有主格和与格领属者。Chisarik 和 Payne 论证说，英语 ’s 领属者和匈牙利语主格领属者是 subj，而另外两种领属者是 adnom，对应 poss。Laczkó (2004) 批评他们对匈牙利语数据的分析，但也坚持匈牙利语领属者可以是 subj 或 poss，但论证说领属者的语法功能独立于其标记模式。Laczkó 在一系列论文中进一步发展了这种匈牙利语分析，特别是 Laczkó (2009, 2017)。Laczkó & Rákosi (2019) 进一步论证说，在某些匈牙利语例子如 (74) 中，subj 和 poss 都出现在名词化的 f-结构中。在这种情况下，领属者是相互代词，触发名词化动词的第三人称单数一致，而主语是与主句中 ‘男孩们’ 共指的空代词 (75)。

#ex(74)[
  #grid(columns: (auto, 1fr), column-gutter: 0.6em, align: (left + top, left + top),
    [], [
      #set text(size: 8.8pt)
      匈牙利语\
      #grid(columns: 8, column-gutter: 0.3em, row-gutter: 0.18em, align: left,
        [A], [fiúk#sub[i]], [dijazzák], [DP az], [egymás#sub[i]], [lefest-és-é-t.], [], [],
        [the], [boys], [appreciate.3pl], [the], [each.other], [paint-nmlz-poss.3sg-acc], [], [])
      ‘男孩们欣赏彼此的画。’（Laczkó & Rákosi 2019: 163）
    ]
  )
]

#ex(75)[
  #align(center)[
    #fs(
      ("pred", "‘appreciate〈subj obj〉’"),
      ("subj", "“the boys”"),
      ("obj", fs(
        ("pred", "‘painting〈subj poss〉’"),
        ("subj", "“pro”"),
        ("poss", "“each other”")
      ))
    )
  ]
]

如果 poss 像 subj 一样是可支配语法功能，那么所有带可选领属者的名词都必须假定有两个变体 pred 值：带和不带领属者价，例如 ‘book’ 和 ‘book-of〈poss〉’（Bresnan 2001, Bresnan et al. 2016: 315 等处）。这似乎不可取，因此 Dalrymple et al. (2019) 提议把 poss 视为不可支配的，像 adj 一样，但位于语法功能层级顶端，像 subj 一样。这意味着 poss 在任何具有 pred 值的 f-结构中都获得许可，包括小句 f-结构；因此必须格外小心，确保 poss 被约束为不出现在不恰当位置。

#sec[覆盖功能与话语功能]

占据语法功能特征值的 f-结构可能在小句中具有额外功能，把该 f-结构连接到更广泛的句法或话语语境。沿用 Falk (2001: 59)——他从 Johnson & Postal (1981) 借用这个术语——这些可以称为覆盖功能，因为它们必须总是通过照应或结构共享与论元或附加语相连接（根据扩展连贯性，见 Fassi Fehri 1988, Zaenen 1985, Bresnan & Mchombo 1987, Bresnan et al. 2016: 62–63）。一个覆盖功能 pivot 用于捕捉核心论元的某些主语特性，已在第 4.2.3 节讨论。另外两个重要功能类别是所谓语法化话语功能，传统上包括 topic 和 focus，但现在越来越多地被单一功能 dis 或 udf 取代（在第 5.1 节讨论），以及像 q 或 relpro 这样旨在标记被关系化、被提问或以其他方式被选择作为其他句法或语义过程输入的元素的功能（在第 5.2 节讨论）。

#subsec[topic、focus 与 dis]

自 LFG 最早的工作以来，“语法（化）话语功能” topic 和 focus 就被用于 f-结构，以同时表示参与者的信息结构地位及其在建立 wh-提取等长距离依存中的作用。还常常假定，例如在 Bresnan (2001) 和 Bresnan et al. (2016) 中，subj 是唯一既是语法功能又是话语功能的功能。这意在表示主语的话语显著性，并捕捉 c-结构到 f-结构映射中的一些概括，但它也意味着在这种理解下话语功能不一定是覆盖功能。#footnote[Falk (2006) 的方法已在上面第 4.2.3 节讨论，他引入覆盖功能 pivot 来解释与句法显著性相关的主语特性。因此，Bresnan et al. 与 subj 作为话语功能相关联的特性，在 Falk 的方法中可以改为与 pivot 相关联，从而解决主语地位模糊的问题。感谢一位匿名审稿人提出这一观察。]

在这种观点下，f-结构结合了形态句法特征和信息结构特征，这与 LFG 把语言结构的不同方面定位在不同投射或层级上的倾向相悖（见 Belyaev 2023b [本卷] 和 Belyaev 2023a [本卷]）。这一点以及其他形式和经验考量，导致近期工作尤其是 King & Zaenen (2004) 和 Dalrymple & Nikolaeva (2011) 把信息结构提升为单独投射（见 Zaenen 2023 [本卷]），从而消除了在 f-结构表示 topic 和 focus 等概念的需要。因此，许多作者觉得现在一个覆盖功能就足以处理所有话题化、焦点化或以其他方式错位的材料。这个功能在文献中 variously 称为 udf（“无界依存功能”，Asudeh 2012）、op（“算子”，Alsina 2008）或 dis（“错位”，Dalrymple et al. 2019）。#footnote[LFG 中对长距离依存的处理在 Kaplan 2023 [本卷] 中详细描述；这里我只讨论与覆盖功能在其分析中所起作用有关的问题。]

无论使用 dis 还是 topic / focus，这些属性必须是集合值的，因为一个句子中可能有多个错位元素，无论是在同一位置，如法语 (76) 中两个短语右错位（带附着词复指），还是在不同位置，如英语 (77) 中 Mary 和 me 分别错位到小句左边缘和右边缘。

#ex(76)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.35em, align: (left + top, left + top),
    [a.], [
      #set text(size: 8.8pt)
      法语（罗曼语族 > 印欧语系）\
      #grid(columns: 8, column-gutter: 0.3em, row-gutter: 0.18em, align: left,
        [Je], [le], [lui], [ai], [donné,], [le], [livre,], [à Jean.],
        [I.cl], [it.cl], [to.him.cl], [have], [given], [the], [book], [to J.])
      ‘我把那本书给他了，给让。’
    ],
    [b.], [
      #fs(
        ("pred", [‘give〈subj, obj, obj#sub[recip]〉’]),
        ("tense", "past"),
        ("dis", $ { #fs(("pred", "‘book’"), ("def", "+"), ("pers", "3"), ("num", "sg"), ("gend", "m")), #h(0.6em), #fs(("pred", "‘Jean’"), ("pers", "3"), ("num", "sg"), ("gend", "m"), ("pcase", "a")) } $),
        ("subj", fs(("pred", "‘pro’"), ("pers", "1"), ("num", "sg"))),
        ("obj", fs(("pred", "‘pro’"), ("pers", "3"), ("num", "sg"), ("gend", "m"), ("case", "acc"))),
        ([obj#sub[recip]], fs(("pred", "‘pro’"), ("pers", "3"), ("num", "sg"), ("gend", "m"), ("case", "dat")))
      )
    ]
  )
]

#ex(77)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.35em, align: (left + top, left + top),
    [a.], [Mary, I saw her yesterday, me.],
    [b.], [
      #fs(
        ("pred", "‘see〈subj, obj〉’"),
        ("tense", "past"),
        ("dis", $ { #fs(("pred", "‘Mary’"), ("pers", "3"), ("num", "sg")), #h(0.6em), #fs(("pred", "‘pro’"), ("pers", "1"), ("num", "sg"), ("case", "acc")) } $),
        ("subj", fs(("pred", "‘pro’"), ("pers", "1"), ("num", "sg"), ("case", "nom"))),
        ("obj", fs(("pred", "‘pro’"), ("pers", "3"), ("num", "sg"), ("case", "acc"))),
        ("adj", $ { #fs(("pred", "‘yesterday’")) } $)
      )
    ]
  )
]

注意这些 f-结构不区分两种错位：在 dis 方法中，所有错位元素都是同一集合的成员；在 topic / focus 方法中，二者都会因其信息结构地位而成为话题。大概 f-结构上不需要区分，因为错位类型的差异在信息结构（i-结构）或韵律（p-结构）等其他层级捕捉。

事实上，当这么多信息已委托给其他层级时，是否真的有必要用任何 f-结构特征来标明成分的错位地位并不清楚。确实，在我所知的所有长距离依存分析中，dis 都是在定义错位位置的规则中局部引入的，通过等式 ↓∈(↑dis)，没有其他规则直接引用 dis 的值。用于约束长距离依存的路径中的符号 gf 通常只包括非覆盖语法功能（Dalrymple et al. 2019: 206），因此短语从一个主句错位到另一个小句并不影响其进一步提取的可用性。当错位短语与其他过程相关时，如在关系化和成分疑问句中，它占据特殊覆盖功能 relpro 和 q。因此看来，特征 dis 重复了 c-结构上已经存在的信息——即该元素处于某个错位位置——因此是冗余的。这个问题在 Snijders (2015: 第 4.6 节) 中详细讨论。

#subsec[relpro 与 q]

在某些构式中，错位到指定结构位置的元素充当其他句法或语义规则和约束的输入。例如，在关系从句中，关系代词必须与关系短语的中心词相连接，既在句法上（例如确保性/数一致），也在语义上（以便正确限制中心名词的指称）。类似地，成分疑问句的语义解释必须能够识别疑问成分的 f-结构。

在这类构式中只使用 dis 是不够的，因为 dis 不够具体。一个句子除了关系代词或疑问成分外，可能还有另一个错位元素：例如，在句子 John, who saw him? 中，John 和 who 的 f-结构都会是 dis 的元素，但只有 who 必须被正确识别为疑问词。传统的 topic 与 focus 区分也无济于事，因为对短语的关系化或提问常常导致提取包含它的更大成分（ pied piping），如在句子 Whose brother did John see? 中，占据 focus 的错位元素是 whose brother，但只有 whose 是疑问元素。

由于这些原因，LFG 对关系化和成分疑问句的分析分别使用额外覆盖特征 relpro 和 q，它们专门包含被关系化或被提问元素的 f-结构。#footnote[通过使用离路径约束（off-path constraints，关于这个概念见 Belyaev 2023a [本卷]）也可以达到类似效果，但这实质上似乎等同于使用覆盖功能，却导致更繁琐的分析（Tracy Holloway King，个人通信）。Kaplan 2023: 第 5 节 [本卷] 探讨了这种可能性。] 例如，句子 Whose brother did John see? 将具有 (78) 中的 f-结构。

#ex(78)[
  #align(center)[
    #fs(
      ("pred", "‘see〈subj, obj〉’"),
      ("tense", "past"),
      ("dis", $ { #fs(("pred", "‘brother’"), ("pers", "3"), ("num", "sg"), ("poss", fs(("pred", "‘pro’"), ("prontype", "wh"), ("pers", "3"), ("num", "sg"), ("case", "gen")))) } $),
      ("q", $g$),
      ("subj", fs(("pred", "‘John’"), ("pers", "3"), ("num", "sg"))),
      ("obj", $g$)
    )
  ]
]

在这个例子中，疑问词是领属者 whose，但英语不允许只提取领属者，因此整个宾语短语 whose brother 错位到左边缘，因而在 f-结构上出现在 dis 中。wh-词本身占据特殊覆盖功能 q 的值，q 表示被提问的元素。关于 LFG 中长距离依存处理的更多信息，见 Kaplan 2023 [本卷]。

#sec[结论]

在本章中，我描述了 LFG 语法功能观的关键特性。LFG 的一个重要方面是把语法功能赋予语法中的中心角色，而不把它们还原为语义角色、成分结构位置或相对句法排名等更基本现象。语法功能清单被假定为普遍的，每个语法功能被假定与一种不同的句法行为模式相关联。最佳清单及其成员的句法地位基于三个概括：(1) 功能层级，它决定对照应约束和语义角色映射的限制；(2) 语法功能分类为可支配与不可支配、语义受限制与不受限制、项与非项，以及词汇映射理论中相关的语法功能交叉分类；(3) 特定语法功能主要是主语的个别特性。这定义了 subj、obj、obj#sub[θ]、obl#sub[θ] 和 adj 之间的核心五向区分。四个语法功能——poss、comp、xcomp 和 predlink——有些不同，因为它们独特地与非常特定的论元类型相关联：名词领属者、从句补足语和非动词谓语。这导致了消除 predlink、把 poss 同化于 subj、把 (x)comp 同化于非从句的其他语法功能的尝试，但有有力的独立论据支持保留它们的独特地位。除这些语法功能外，LFG 还使用所谓覆盖功能，表示由跨小句或话语连续性所需的语法功能额外占据的位置。

这种方法使 LFG 与语言学的类型学和功能方法非常契合，在后者中语法关系直接对应 LFG 语法功能。尽管表面相似，两种方法之间却有关键区别：类型学一般并不假定一个特定语法关系系统是普遍的，而 LFG 至少在理论上关注普遍性。这种对普遍性的关注意味着 LFG 的语法功能概念与其传统定义相去甚远。特别地，主语的处理有了有趣的发展：Manning (1996) 用更抽象的功能 pivot 和 core 取代主语和宾语，它们在作格语言中接受反向映射；而 Falk (2006) 保留传统的 subj 作为最显著论元（ĝf），同时增加覆盖功能 pivot 来解释那些在句法非宾格语言中可与其他论元相关联的主语性特性。obj 与 obj#sub[θ] 之间的区分也超出了传统理解，obj#sub[θ] 被用于差分宾语标记语言中的无标记直接宾语（Dalrymple & Nikolaeva 2011）以及多式综合语言中的共指标记论元（相当激进的方法见 Lander et al. 2021）。最后，LFG 用不同语法功能 (x)comp 表示从句补足语在理论和类型学文献中是独特的，使得大量有趣的概括成为可能。

语法功能是 LFG 的基石，其分析与该框架的一般精神一致：该框架避免还原论，以至于有时把语言现象分成几个在不同层级运作的机制会显得明显冗余。框架本身对这些层级之间的关系不施加约束；确定映射在多大程度上是规则的成为一个经验问题。如果能证明语法功能可以还原为其他机制，那么从 LFG 中消除语法功能没有形式障碍。然而，迄今为止所有此类尝试都未成功，这证明了 LFG 语法功能方法的生命力。

#sec[致谢]

我感谢 Mary Dalrymple、Tracy Holloway King、Sylvain Kahane 和两位匿名审稿人对本章早期草稿提出的富有洞见的意见，这些意见使本章更加全面和连贯。我感谢俄罗斯科学基金会资助项目 No. 22-18-00528“句子与话语中的小句连接词：语义与语法化路径”的支持。

#sec[缩略语]

除莱比锡标注规范中的缩略语外，本章还使用以下缩略语。

#block(width: 100%, above: 0.5em, below: 1em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.3em)
  #set text(size: 9.2pt)
  #grid(columns: (3.2em, 1fr), column-gutter: 0.8em, row-gutter: 0.3em, align: (left + top, left + top),
    [#text(weight: "bold")[缩略语]], [#text(weight: "bold")[含义]],
    [add], [附加（additive）],
    [aor], [不定过去时（aorist）],
    [aug], [增扩（augmentative，哈卡莱语）],
    [av], [主动语态（active voice，他加禄语）],
    [bv], [受益语态（benefactive voice，他加禄语）],
    [cl], [附着词（clitic）],
    [cl1], [第一一致类（first agreement class，东北高加索诸语）],
    [cl2], [第二一致类（second agreement class，东北高加索诸语）],
    [conn], [连接词（connective，哈卡莱语）],
    [compl], [完成体（completive）],
    [dim], [指小（diminutive）],
    [dir], [方向（directive）],
    [dv], [与格/处所语态（dative/locative voice，他加禄语）],
    [el], [从格（elative）],
    [emph], [强调（emphatic）],
    [fv], [终端元音（final vowel，基查加语）],
    [hrsy], [传闻示证（hearsay evidential，梅斯克瓦基语）],
    [interj], [感叹词（interjection）],
    [in], [内格（inessive）],
    [io], [间接宾语（indirect object）],
    [iv], [工具语态（instrumental voice，他加禄语）],
    [lat], [向格（lative）],
    [lnk], [连接成分（linker）],
    [mal], [受损（malefactive）],
    [ov], [宾语语态（objective voice，他加禄语）],
    [pcvb], [分词-副动词（participle-converb，阿什蒂方言）],
    [pos], [肯定（positive）],
    [pot], [可能（potential）],
    [pqp], [过去完成时（pluperfect，莫克沙莫尔多瓦语）],
    [pret], [过去时（preterite）],
    [super], [上方位置（location above landmark）],
    [tmpr], [时间（temporal，莫克沙莫尔多瓦语）]
  )
]

#refhead()

#refitem[Alsina, Alex. 1993. Predicate composition: A theory of syntactic function alternations. Stanford: Stanford University. (Doctoral dissertation).]

#refitem[Alsina, Alex. 2008. A theory of structure-sharing: Focusing on long-distance dependencies and parasitic gaps. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’08 conference. Stanford: CSLI Publications.]

#refitem[Alsina, Alex, K. P. Mohanan & Tara Mohanan. 2005. How to get rid of the comp. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’05 conference, 21–41. Stanford: CSLI Publications.]

#refitem[Alsina, Alex, Tara Mohanan & K. P. Mohanan. 1996. Untitled submission to the LFG List. 3 sept 1996.]

#refitem[Alsina, Alex & Eugenio M. Vigo. 2014. Copular inversion and non-subject agreement. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’14 conference, 5–25. Stanford: CSLI Publications.]

#refitem[Andrews, Avery D. 1982. The representation of case in Modern Icelandic. In Joan Bresnan (ed.), The mental representation of grammatical relations, 427–503. Cambridge, MA: The MIT Press.]

#refitem[Andrews, Avery D. 2007. The major functions of the noun phrase. In Language typology and syntactic description: Complex constructions, vol. 1, 62–154. Cambridge, UK: Cambridge University Press.]

#refitem[Andrews, Avery D. 2023. Clause structure and configurationality. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 375–424. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185952.]

#refitem[Asher, Nicholas. 1993. Reference to abstract objects in discourse (Studies in Linguistics and Philosophy 50). Dordrecht: Kluwer Academic Publishers. DOI: 10.1007/978-94-011-1715-9.]

#refitem[Asudeh, Ash. 2012. The logic of pronominal resumption (Oxford Studies in Theoretical Linguistics). Oxford: Oxford University Press. DOI: 10.1093/acprof:oso/9780199206421.001.0001.]

#refitem[Asudeh, Ash. 2023. Glue semantics. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 651–697. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185964.]

#refitem[Belyaev, Oleg. 2015. Systematic mismatches: Coordination and subordination at three levels of grammar. Journal of Linguistics 51(2). 267–326.]

#refitem[Belyaev, Oleg. 2020. “Verbal case” in Ashti Dargwa. In Miriam Butt & Ida Toivonen (eds.), Proceedings of the LFG ’20 conference, 26–46. Stanford: CSLI Publications.]

#refitem[Belyaev, Oleg. 2023a. Core concepts of LFG. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 23–96. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185936.]

#refitem[Belyaev, Oleg. 2023b. Introduction to LFG. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 3–22. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185934.]

#refitem[Belyaev, Oleg, Anastasia Kozhemyakina & Natalia Serdobolskaya. 2017. In defense of comp: Complementation in Moksha Mordvin. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’17 conference, 83–103. Stanford: CSLI Publications.]

#refitem[Berman, Judith. 1999. Does German satisfy the Subject Condition? In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’99 conference. Stanford: CSLI Publications.]

#refitem[Berman, Judith. 2003. Clausal syntax of German. Stanford: CSLI Publications.]

#refitem[Berman, Judith. 2007. Functional identification of complement clauses in German and the specification of comp. In Annie Zaenen, Jane Simpson, Tracy Holloway King, Jane Grimshaw, Joan Maling & Chris Manning (eds.), Architectures, rules, and preferences: Variations on themes by Joan W. Bresnan, 69–83. Stanford: CSLI Publications.]

#refitem[Bickel, Balthasar. 2010. Grammatical relations typology. In Jae Jung Song (ed.), The Oxford handbook of linguistic typology. Oxford: Oxford University Press. DOI: 10.1093/oxfordhb/9780199281251.013.0020.]

#refitem[Börjars, Kersti & Nigel Vincent. 2008. Objects and obj. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’08 conference, 150–168. Stanford: CSLI Publications.]

#refitem[Bresnan, Joan. 2001. Lexical-Functional Syntax. Oxford: Blackwell.]

#refitem[Bresnan, Joan, Ash Asudeh, Ida Toivonen & Stephen Wechsler. 2016. Lexical-Functional Syntax. 2nd edn. (Blackwell Textbooks in Linguistics 16). Malden, MA: Wiley-Blackwell.]

#refitem[Bresnan, Joan & Jonni M. Kanerva. 1989. Locative inversion in Chicheŵa: A case study of factorization in grammar. Linguistic Inquiry 20(1). 1–50.]

#refitem[Bresnan, Joan & Sam A. Mchombo. 1987. Topic, pronoun, and agreement in Chicheŵa. Language 63(4). 741–782. DOI: 10.2307/415717.]

#refitem[Bresnan, Joan & Lioba Moshi. 1990. Object asymmetries in comparative Bantu syntax. Linguistic Inquiry 21. 147–186.]

#refitem[Bresnan, Joan & Annie Zaenen. 1990. Deep unaccusativity in LFG. In Katazyna Dziwirek, Patrick Farrell & Errapel Mejías-Bikandi (eds.), Grammatical relations: A cross-theoretical perspective, 45–57. Stanford: CSLI Publications.]

#refitem[Butt, Miriam. 2023. Case. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 219–266. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185944.]

#refitem[Butt, Miriam & Tracy Holloway King. 1996. Structural topic and focus without movement. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’96 conference. Stanford: CSLI Publications. http://csli-publications.stanford.edu/LFG/LFG1-1996/lfg96butt.pdf.]

#refitem[Butt, Miriam, Tracy Holloway King, María-Eugenia Niño & Frédérique Segond. 1999. A grammar writer’s cookbook. Stanford: CSLI Publications.]

#refitem[Chisarik, Erika & John R. Payne. 2003. Modelling possessor constructions in LFG: English and Hungarian. In Miriam Butt & Tracy Holloway King (eds.), Nominals: Inside and out, 181–199. Stanford: CSLI Publications.]

#refitem[Chomsky, Noam. 1982. Some concepts and consequences of the theory of government and binding (Linguistic Inquiry Monographs). Cambridge, MA: The MIT Press.]

#refitem[Creissels, Denis. 2019. Grammatical relations in Mandinka. In Alena Witzlack-Makarevich & Balthasar Bickel (eds.), Argument Selectors: A new perspective on grammatical relations (Typological Studies in Language 123), 301–348. Amsterdam: John Benjamins. DOI: 10.1075/tsl.123.09cre.]

#refitem[Culicover, Peter W. & Ray Jackendoff. 1997. Semantic subordination despite syntactic coordination. Linguistic Inquiry 28(2).]

#refitem[Culicover, Peter W. & Ray Jackendoff. 2005. Simpler Syntax. Oxford: Oxford University Press. DOI: 10.1093/acprof:oso/9780199271092.001.0001.]

#refitem[Dahlstrom, Amy. 2009. OBJ#sub[θ] without OBJ. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’09 conference, 222–239. Stanford: CSLI Publications.]

#refitem[Dahlstrom, Amy. 2014. Multiple oblique arguments in Meskwaki. In J. Randolph Valentine & Monica Macaulay (eds.), Papers of the forty-second Algonquian conference 2010, 56–68. Albany, NY: State University of New York Press.]

#refitem[Dalrymple, Mary. 1993. The syntax of anaphoric binding. Stanford: CSLI Publications.]

#refitem[Dalrymple, Mary, Helge Dyvik & Tracy Holloway King. 2004. Copular complements: Closed or open? In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’04 conference, 188–198. Stanford: CSLI Publications. http://csli-publications.stanford.edu/LFG/9/pdfs/lfg04ddk.pdf.]

#refitem[Dalrymple, Mary, Ronald M. Kaplan, John T. III Maxwell & Annie Zaenen (eds.). 1995. Formal issues in Lexical-Functional Grammar. Stanford: CSLI Publications.]

#refitem[Dalrymple, Mary & Tracy Holloway King. 2000. Missing-object constructions: Lexical and constructional variation. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’00 conference. Stanford: CSLI Publications.]

#refitem[Dalrymple, Mary & Helge Lødrup. 2000. The grammatical functions of complement clauses. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’00 conference, 104–121. Stanford: CSLI Publications.]

#refitem[Dalrymple, Mary, John J. Lowe & Louise Mycock. 2019. The Oxford reference guide to Lexical Functional Grammar. Oxford: Oxford University Press. DOI: 10.1093/oso/9780198733300.001.0001.]

#refitem[Dalrymple, Mary & Irina Nikolaeva. 2011. Objects and information structure (Cambridge Studies in Linguistics). Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511993473.]

#refitem[Dixon, R. M. W. 1979. Ergativity. Language 55(1). 59–138. DOI: 10.2307/412519.]

#refitem[Dixon, R. M. W. 1994. Ergativity. Cambridge/New York: Cambridge University Press. DOI: 10.1017/cbo9780511611896.]

#refitem[Dowty, David R. 1982. Grammatical relations and Montague Grammar. In Pauline Jacobson & Geoffrey K. Pullum (eds.), The nature of syntactic representation, 79–130. Dordrecht: Reidel. DOI: 10.1007/978-94-009-7707-5_4.]

#refitem[Dowty, David R. 1991. Thematic proto-roles and argument selection. Language 67. 547–619. DOI: 10.2307/415037.]

#refitem[Durie, Mark. 1985. A grammar of Acehnese on the basis of a dialect of North Aceh. Dordrecht: Foris Publications.]

#refitem[Falk, Yehuda N. 2001. Lexical-Functional Grammar: An introduction to parallel constraint-based syntax. Stanford: CSLI Publications.]

#refitem[Falk, Yehuda N. 2006. Subjects and universal grammar: An explanatory theory. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511486265.]

#refitem[Fassi Fehri, Abdelkader. 1988. Agreement in Arabic, binding and coherence. In Michael Barlow & Charles A. Ferguson (eds.), Agreement in natural language, 107–158. Stanford: CSLI Publications.]

#refitem[Fillmore, Charles J. 1968. The case for case. In Emmon W. Bach & Robert T. Harms (eds.), Universals in linguistic theory, 1–88. New York: Holt, Rinehart & Winston.]

#refitem[Findlay, Jamie Y., Roxanne Taylor & Anna Kibort. 2023. Argument structure and mapping theory. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 699–778. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185966.]

#refitem[Forst, Martin. 2006. comp in (parallel) grammar writing. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’06 conference, 222–239. Stanford: CSLI Publications.]

#refitem[Frantz, Donald G. 1981. Grammatical relations in Universal Grammar. Bloomington, IN: Indiana University Linguistics Club.]

#refitem[Ganenkov, Dmitry. 2013. Diachrony of experiencer subject marking: Evidence from East Caucasian. In The diachronic typology of non-canonical subjects (Studies in Language Companion Series 140), 231–2. Amsterdam: John Benjamins.]

#refitem[Haspelmath, Martin. 2009. Framework-free grammatical theory. In Bernd Heine & Heiko Narrog (eds.), The Oxford handbook of linguistic analysis, 341–365. Oxford: Oxford University Press. DOI: 10.1093/oxfordhb/9780199677078.013.0014.]

#refitem[Haug, Dag. 2013. Partial control and anaphoric control in LFG. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’13 conference, 274–294. Stanford: CSLI Publications.]

#refitem[Haug, Dag. 2014. Partial dynamic semantics for anaphora: Compositionality without syntactic coindexation. Journal of Semantics 31(4). 457–511. DOI: 10.1093/jos/fft008.]

#refitem[Haug, Dag & Tatiana Nikitina. 2012. The many cases of non-finite subjects: The challenge of “dominant” participles. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’12 conference, 292–311. Stanford: CSLI Publications.]

#refitem[Haug, Dag & Tatiana Nikitina. 2015. Feature sharing in agreement. Natural Language & Linguistic Theory 34. 865–910. DOI: 10.1007/s11049-015-9321-9.]

#refitem[Hellan, Lars. 1988. Anaphora in Norwegian and the theory of grammar. Dordrecht: Walter de Gruyter. DOI: 10.1515/9783110849134.]

#refitem[Hualde, José Ignacio, Bernard Oyharçabal & Jon Ortiz de Urbina. 2003. Verbs. In José Ignacio Hualde (ed.), A grammar of Basque (Mouton Grammar Library 26), 195–322. Berlin: Mouton de Gruyter.]

#refitem[Huang, C.-T. James. 1982. Logical relations in Chinese and the theory of grammar. Cambridge, MA: Massachusetts Institute of Technology. (Doctoral dissertation).]

#refitem[Johnson, David E. 1977. On relational constraints on grammars. In Peter Cole & Jerrold M. Sadock (eds.), Grammatical relations (Syntax and Semantics 8). New York: Academic Press.]

#refitem[Johnson, David E. & Paul M. Postal. 1981. Arc Pair Grammar. Princeton: Princeton University Press. DOI: 10.1515/9781400855551.]

#refitem[Jónsson, Jóhannes Gísli. 2003. Not so quirky: On subject case in Icelandic. In E. Brandner & H. Zinsmeister (eds.), New perspectives on case and case theory, 129–164. Stanford: CSLI Publications.]

#refitem[Kaplan, Ronald M. 2017. Preserving grammatical functions in LFG. In Victoria Rosén & Koenraad De Smedt (eds.), The very model of a modern linguist – In honor of Helge Dyvik, 127–142. Bergen: Bergen Language & Linguistics Studies (BeLLS). DOI: 10.15845/bells.v8i1.1342.]

#refitem[Kaplan, Ronald M. 2023. Unbounded dependencies. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 425–481. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185954.]

#refitem[Kaplan, Ronald M. & Joan Bresnan. 1982. Lexical-Functional Grammar: A formal system for grammatical representation. In Joan Bresnan (ed.), The mental representation of grammatical relations, 173–281. Cambridge, MA: The MIT Press. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 29–130).]

#refitem[Kaplan, Ronald M. & Annie Zaenen. 1989. Functional precedence and constituent structure. In Chu-Ren Huang & Keh-Jiann Chen (eds.), Proceedings of ROCLING II, 19–40. Taipei.]

#refitem[Keenan, Edward L. & Bernard Comrie. 1977. Noun phrase accessibility and universal grammar. Linguistic Inquiry 8(1). 63–99.]

#refitem[Kibort, Anna. 2006. On three different types of subjectlessness and how to model them in LFG. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’06 conference, 289–309. Stanford: CSLI Publications.]

#refitem[Kibort, Anna. 2014. Mapping out a construction inventory with (Lexical) Mapping Theory. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’14 conference, 262–282. Stanford: CSLI Publications.]

#refitem[Kibrik, Alexander E. 1997. Beyond subject and object: Toward a comprehensive relational typology. Linguistic Typology 1(3). 279–346. DOI: 10.1515/lity.1997.1.3.279.]

#refitem[Kibrik, Alexander E. 2000. K probleme jadernyx aktantov i ix “nekanoničeskogo kodirovanija”: svidetel’stva arčinskogo jazyka [Towards the problem of core arguments and their “non-canonical marking”: Evidence from Archi]. Voprosy Jazykoznanija 5. 32–67.]

#refitem[King, Tracy Holloway. 1995. Configuring topic and focus in Russian. Stanford: CSLI Publications.]

#refitem[King, Tracy Holloway & Annie Zaenen. 2004. F-structures, information structure, and discourse structure. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’04 conference. Stanford: CSLI Publications.]

#refitem[Kiparsky, Paul & Carol Kiparsky. 1970. Fact. In Manfred Bierwisch & Karl Erich Heidolph (eds.), Progress in linguistics, 143–173. The Hague: Mouton.]

#refitem[Kroeger, Paul R. 1993. Phrase structure and grammatical relations in Tagalog. Stanford: CSLI Publications.]

#refitem[Laczkó, Tibor. 2004. Grammatical functions, LMT, and control in the Hungarian DP revisited. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’04 conference, 313–333. Stanford: CSLI Publications.]

#refitem[Laczkó, Tibor. 2009. On the -Ás suffix: Word formation in the syntax? Acta Linguistica Hungarica 56(1). 23–114. DOI: 10.1556/aling.56.2009.1.2.]

#refitem[Laczkó, Tibor. 2017. Modelling (in)definiteness, external possessors and (typological) variation in Hungarian possessive DPs. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’17 conference, 243–263. Stanford: CSLI Publications.]

#refitem[Laczkó, Tibor & György Rákosi. 2019. Pronominal possessors and syntactic functions in the Hungarian possessive noun phrase. In Miriam Butt, Tracy Holloway King & Ida Toivonen (eds.), Proceedings of the LFG ’19 conference, 149–169. Stanford: CSLI Publications.]

#refitem[Lander, Yury, Oleg Belyaev & Irina Bagirokova. 2021. (Almost) everything is oblique in West Circassian. In Miriam Butt, Jamie Y. Findlay & Ida Toivonen (eds.), Proceedings of the LFG ’21 conference, 223–242. Stanford: CSLI Publications.]

#refitem[Legate, Julie Anne. 2012. Types of ergativity. Lingua. DOI: 10.1016/j.lingua.2011.10.014.]

#refitem[Letuchiy, Alexander. 2012. O nekotoryx svojstvax sentencial’nyx aktantov v russkom jazyke [On certain features of complement clauses in Russian]. Voprosy jazykoznanija 5. 57–87.]

#refitem[Letuchiy, Alexander. 2016. Agreement with complement clauses in Adyghe. RHEMA 4. 83–104.]

#refitem[Lowe, John J., Adriana Molina-Muñoz & Antonia Ruppel. 2021. Raising and passive in Sanskrit. In Miriam Butt, Jamie Y. Findlay & Ida Toivonen (eds.), Proceedings of the LFG ’21 conference, 243–263. https://csli-publications.stanford.edu/LFG/LFG-2021/lfg2021-lmr.pdf.]

#refitem[Manning, Christopher D. 1996. Ergativity: Argument structure and grammatical relations (Dissertations in Linguistics). Stanford: CSLI Publications.]

#refitem[Melchin, Paul B. 2019. The semantic basis for selectional restrictions. University of Ottawa. (Doctoral dissertation).]

#refitem[Melvold, Janis. 1991. Factivity and definiteness. MIT Working Papers in Linguistics.]

#refitem[Mohanan, K. P. 1982. Grammatical relations and clause structure in Malayalam. In Joan Bresnan (ed.), The mental representation of grammatical relations, 504–589. Cambridge, MA: The MIT Press.]

#refitem[Moravcsik, Edith A. 1978. Agreement. In Joseph H. Greenberg (ed.), Universals of human language, vol. 4, 331–374. Stanford: Stanford University Press.]

#refitem[Müller, Stefan. 2021. Anaphoric binding. In Stefan Müller, Anne Abeillé, Robert D. Borsley & Jean-Pierre Koenig (eds.), Head-Driven Phrase Structure Grammar: The handbook (Empirically Oriented Theoretical Morphology and Syntax), 889–944. Berlin: Language Science Press. DOI: 10.5281/zenodo.5599858.]

#refitem[Müller, Stefan, Anne Abeillé, Robert D. Borsley & Jean-Pierre Koenig (eds.). 2021. Head-Driven Phrase Structure Grammar: The handbook (Empirically Oriented Theoretical Morphology and Syntax). Berlin: Language Science Press.]

#refitem[Needham, Stephanie & Ida Toivonen. 2011. Derived arguments. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’11 conference, 401–421. Stanford: CSLI Publications.]

#refitem[Patejuk, Agnieszka. 2023. Coordination. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 309–374. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185948.]

#refitem[Patejuk, Agnieszka & Adam Przepiórkowski. 2016. Reducing grammatical functions in LFG. In Doug Arnold, Miriam Butt, Berthold Crysmann, Tracy Holloway King & Stefan Müller (eds.), Proceedings of the joint 2016 conference on Head-Driven Phrase Structure Grammar and Lexical Functional Grammar, 541–559. Stanford: CSLI Publications.]

#refitem[Perlmutter, David M. 1971. Deep and surface constraints in syntax (The Transatlantic Series in Linguistics). New York: Holt, Rinehart & Winston.]

#refitem[Perlmutter, David M. 1978. Impersonal passives and the unaccusative hypothesis. In Jeri J. Jaeger, Anthony C. Woodbury, Farrell Ackerman, et al. (eds.), Proceedings of the 4th annual meeting of the Berkeley Linguistics Society, 157–189. Berkeley: Berkeley Linguistics Society. DOI: 10.3765/bls.v4i0.2198.]

#refitem[Peterson, David A. 2007. Applicative constructions (Oxford Studies in Typology and Linguistic Theory). Oxford: Oxford University Press.]

#refitem[Peterson, Philip L. 1997. Fact, Proposition, Event (Studies in Linguistics and Philosophy 66). Dordrecht: Kluwer Academic Publishers. DOI: 10.1007/978-94-015-8959-8.]

#refitem[Polinsky, Maria & Eric Potsdam. 2002. Backward control. Linguistic Inquiry 33. 245–282. DOI: 10.1162/002438902317406713.]

#refitem[Pollard, Carl & Ivan A. Sag. 1987. Information-based syntax and semantics. Stanford: CSLI Publications.]

#refitem[Pollard, Carl & Ivan A. Sag. 1994. Head-Driven Phrase Structure Grammar. Chicago: University of Chicago Press & CSLI Publications.]

#refitem[Potsdam, Eric & Maria Polinsky. 2012. Backward raising. Syntax 12. 75–108.]

#refitem[Przepiórkowski, Adam. 2023. LFG and HPSG. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 1861–1918. Berlin: Language Science Press. DOI: 10.5281/zenodo.10186042.]

#refitem[Rákosi, György. 2023. Anaphora. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 165–192. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185940.]

#refitem[Rhodes, Richard R. 1994. Agency, inversion, and thematic alignment in Ojibwe. In Proceedings of the 20th annual meeting of the Berkeley Linguistics Society, 431–446. DOI: 10.3765/bls.v20i1.1436.]

#refitem[Rizzi, Luigi. 1990. Relativized Minimality. Cambridge, MA: The MIT Press.]

#refitem[Ross, John R. 1967. Constraints on variables in syntax. Cambridge, MA: Massachusetts Institute of Technology. (Doctoral dissertation).]

#refitem[Sapir, Edward. 1911. The problem of noun incorporation in American languages. American Anthropologist 13. 250–282. DOI: 10.1525/aa.1911.13.2.02a00060.]

#refitem[Sells, Peter. 2006. Using subsumption rather than equality in functional control. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’06 conference, 455–473. Stanford: CSLI Publications.]

#refitem[Sells, Peter. 2023. LFG and Minimalism. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 1919–1965. Berlin: Language Science Press. DOI: 10.5281/zenodo.10186044.]

#refitem[Siewierska, Anna. 2013. Verbal person marking. In Matthew Dryer & Martin Haspelmath (eds.), The World Atlas of Language Structures Online. Chapter 102. Max Planck Institute for Evolutionary Anthropology. http://wals.info/chapter/102.]

#refitem[Snijders, Liselotte. 2015. The nature of configurationality in LFG. Oxford: University of Oxford. (D.Phil. Thesis).]

#refitem[Sulger, Sebastian. 2015. Modeling nominal predications in Hindi/Urdu. University of Konstanz. (Doctoral dissertation).]

#refitem[Van Valin, Robert, Jr. 1981. Grammatical relations in ergative languages. Studies in Language 5. 361–394. DOI: 10.1075/sl.5.3.05van.]

#refitem[Van Valin, Robert, Jr. 1990. Semantic parameters of split intransitivity. Language 66. 221–260. DOI: 10.2307/414886.]

#refitem[Van Valin, Robert, Jr. & Randy J. LaPolla. 1997. Syntax: Structure, meaning, and function. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9781139166799.]

#refitem[Varaschin, Giuseppe. 2023. LFG and Simpler Syntax. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 2029–2067. Berlin: Language Science Press. DOI: 10.5281/zenodo.10186052.]

#refitem[Vincent, Nigel. 2023. Raising and control. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 603–647. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185962.]

#refitem[Zaenen, Annie. 1985. Extraction rules in Icelandic. New York: Garland.]

#refitem[Zaenen, Annie. 2023. Information structure. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 823–853. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185972.]

#refitem[Zaenen, Annie & Richard Crouch. 2009. OBLs hobble computations. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’09 conference, 644–654. Stanford: CSLI Publications.]

#refitem[Zaenen, Annie & Elisabet Engdahl. 1994. Descriptive and theoretical syntax in the lexicon. In Beryl T. S. Atkins & Antonio Zampolli (eds.), Computational approaches to the lexicon, 181–212. Oxford: Clarendon Press.]
