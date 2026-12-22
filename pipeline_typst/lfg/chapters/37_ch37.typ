#import "../template.typ": *

#chap(37, [LFG 与认知及构式理论])
#byline[松本曜（Yo Matsumoto）]
#affil[日本国立国语研究所（National Institute for Japanese Language and Linguistics）]

#abstract[
本章将 Goldberg 的（认知）构式语法和 Langacker 的认知语法与 LFG 进行比较。比较涉及这些理论所承认的表征中编码的概念差异。文章表明，LFG 中在不同结构之间分解出来的信息，在这两种理论中往往编码在单一结构之中。一旦认识到这些差异，尽管它们在语言研究领域和语法概念化方面存在明显不同，仍能进行富有成效的分析比较。
]

#block(width: 100%, above: 0em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #set text(size: 8.4pt, fill: luma(85))
  Yo Matsumoto. 2023. LFG and Cognitive and Constructional Theories. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 1807–1828. Berlin: Language Science Press. DOI: 10.5281/zenodo.10186034.
]

#sec[引言]

在本章中，我将 LFG 与认知及构式语法理论进行比较。我将具体讨论 Adele Goldberg 的（认知）构式语法（Construction Grammar, CxG）和 Ronald Langacker 的认知语法（Cognitive Grammar, CogG）。这两种理论有若干共同点，包括语法的非推导性、平行结构架构，形式—意义对的核心地位，基于用法的语法观的体现，以及语言认知语言学式的概念化。这些特点使它们与 LFG 的比较既呈现出有趣的相似之处，也呈现出差异。

#sec[构式语法]

#subsec[什么是构式语法？]

#subsubsec[构式语法的特征]

构式语法（CxG）起源于 Charles Fillmore 在 20 世纪 80 年代的工作，当时他开始研究大于词的语言单位的非组合性特征（例如 Fillmore 1988, Fillmore et al. 1988；参见 Fillmore 2020）。他的思想由 Adele Goldberg 关于论元结构构式的工作得到进一步发展（Goldberg 1995, 2003, 2006, 2019）。多年来，出现了各种版本的构式语法，包括激进构式语法（Radical Construction Grammar；Croft 2001）、体验构式语法（Embodied Construction Grammar；Bergen & Chang 2005）、基于符号的构式语法（Sign-based Construction Grammar；Boas & Sag 2012）以及流变构式语法（Fluid Construction Grammar；Steels 2011）。（我不打算比较这些理论；概览见 Hoffmann & Trousdale 2013。）Culicover & Jackendoff（2005）的《更简句法》也是构式语法的一个版本（参见 Varaschin 2023 [本卷]）。将在第 3 节讨论的 Langacker 认知语法也纳入了构式的概念（Langacker 2003, 2005）。构式的观念还被应用于形态学领域，见 Riehemann（1998）的工作以及 Booij（2010, 2018）的构式形态学。

构式观跨越了形式主义与认知主义语法理论之间的区分。构式语法中较为形式化的版本之一是基于符号的构式语法，它是 HPSG 的一个变体（Pollard & Sag 1994；另见 Sag 2010 和 Müller 2021）。在本章中，我主要考虑 Goldberg 的版本，由于 Lakoff（1987）思想的影响——如隐喻和原型的作用所见（隐喻的作用见第 2.1.2 节）——它常被称为认知构式语法（Goldberg 2006: 214）。我还会简要涉及其他包含构式概念的理论。

CxG 以构式概念为核心。构式是句法、音系、语义和语用属性的规约化集群。根据 Fillmore 和 Goldberg 的看法，构式体现在语言结构的所有层级：句子、短语、词、语素等。这种观点概括在口号“一路到底都是构式”（it’s constructions all the way down）之中（Goldberg 2006: 18）。

句子层面的语法构式的一个例子见 (1)。

#ex(1)[
  #text(style: "italic")[比较关联构式（协变条件构式）：]\
  The higher you go, the cooler it becomes.\
  #text(size: 8.8pt, fill: luma(75))[你走得越高，天气就越凉爽。]
]

(1) 中的比较关联构式具有若干形式与语义属性，这些属性无法从其各部分的形/义以及它们组合的常规规则中预测出来（见 Goldberg 2006: 6；另见 Culicover & Jackendoff 2005；Hoffmann 2019）。两个小句不用连词直接并置在英语中并不常见，包含 the 加比较级前置的平行结构同样不寻常。关联的意义无法还原为其中任何一个部分（即没有像连词 as 那样明确表示关联的词汇项），尽管关联感隐含在两个小句的形式平行之中。有理由认为，像 (1) 这样的句子的属性必须在大于词的单位上以形式与意义的配对来陈述，这表明符号的概念可以扩展到非词汇单位，从而对语法中组合性的地位产生影响。因此可以说，CxG 关注语法组合中的次正则性（subregularities），而像 LFG 这样的理论则关注正则性和广泛的概括。

Goldberg 的 CxG 纳入了基于用法的语法观和语言习得观：语法的表征由语言使用塑造（参见 Langacker 1988, Barlow & Kemmer 2000, Bybee 2006, Diessel 2015, 2019）。这反映在“具体项目的知识与概括并存”这一观点中（Goldberg 2006: 12），它在 CxG 的构式层级中得到实现（见第 2.1.2 节）。这也意味着，关于语法构式的知识包括形式被使用的频率（Goldberg 2006, Diessel 2015, Perek 2015），而语言习得被视为对具体构式作出概括的过程（Goldberg 2006, Goldberg et al. 2004, Tomasello 2003）。这种基于用法的语法观在很大程度上也为概率性和基于范例的 LFG 所共享（Bresnan & Hay 2008, Bresnan & Ford 2010），尽管或许并非所有 LFG 实践者都共享。

什么被视作构式，这些年来发生了一些变化。在 Goldberg（1995: 4）中，构式被定义为一种形式—意义对，其中“形式或功能的某些方面不能严格地从其组成部分预测出来”。在 Goldberg（2006: 5）中，构式的范围被扩大，以包括完全可预测的模式，“只要它们以足够的频率出现”。更晚近时，Goldberg 指出，人们需要追踪所有用法，才能知道某个形式—意义对是否以足够的频率出现，因此无论频率如何，说话者都拥有形式—意义对的表征。她现在把构式定义为“在我们的［……］概念空间中，依据共享的形式、功能和语境维度而排列起来的有损（即未被完整详细说明的）记忆痕迹的涌现性集群”（Goldberg 2019: 8）。#footnote[我想就构式形态学（CxM；Booij 2008, 2010, 2018；另见 Chen & Matsumoto 2018）补充一点简短的评论。CxM 受到 Goldberg 的 CxG 的影响。CxM 是一种形态学理论，其中复杂词以构式（形式与意义的配对）来分析，构式以构式图式的形式表示（例如 [[x]#sub[A]-ness]#sub[N] ↔ ‘A 的性质/状态’）。在该理论中，词典既列出构式图式，也列出实例化这些图式的词，它们组织在一个层级网络中，如同 Goldberg 的 CxG 一样。\
CxM 与 LFG 的一个显著相似之处在于词汇项的“全条目”观（Jackendoff 1997, Jackendoff & Audring 2019）。这意味着在 CxM 中，包括屈折形式在内的词都是完整形成的并列入词典，正如 LFG 一样。在这方面，CxM 与 LFG 高度相容。]

#subsubsec[论元结构构式]

有些构式，如双及物构式、致使移动构式、结果构式，与论元结构相关，因而被称为论元结构构式（Goldberg 1995, 2003, 2006, 2019, Boas 2003, Barðdal 2008）。以 (2) 所例示的致使移动构式为例。

#ex(2)[
  #text(style: "italic")[致使移动构式：]\
  Susan sneezed the napkin off the table.\
  #text(size: 8.8pt, fill: luma(75))[苏珊打了个喷嚏，把餐巾从桌上喷了下去。]
]

使致使移动具有构式地位的理据在于：通常不次范畴化宾语和旁格成分的动词，如 sneeze，在这一构式中可以带宾语和旁格成分出现。Goldberg 主张，(2) 中的论元结构和致使移动语义来自构式，而不是来自动词。Goldberg 把这一构式的形式和意义表示如 (3)。

#ex(3)[
  #text(style: "italic")[致使移动构式，Goldberg（2006: 73）：]\
  #grid(columns: (auto, 1fr), column-gutter: 0.8em, row-gutter: 0.28em, align: (left, left),
    [形式], [\[Subj V Obj Obl#sub[path/loc]\]],
    [意义], [\[X causes Y to move Z#sub[path/loc]\]]
  )
]

在 Goldberg 看来，动词具有的角色和构式具有的角色是不同的，分别称为参与者角色和论元角色。动词的参与者角色（例如动词 sneeze 的打喷嚏者）与构式的论元角色按照图 1 所示的方式联系起来。参与者角色基于动词的语义框架（参见 Fillmore 1982），带有针对所描述事件的具体名称（例如 sneezer），而不是题元角色名称。连贯原则（Coherence Principle；Goldberg 1995）确保只有那些与论元角色相容的参与者角色才能被“融合”或联系起来。

#figblock(1, [致使移动 + sneeze 的复合结构（Goldberg 1995: 54）], [
  #align(center)[
    #canvas(length: 1cm, {
      let t(x, y, body, size: 8pt) = draw.content((x, y), align(center, text(size: size, body)))
      draw.rect((-5.6, -1.7), (5.6, 1.75), stroke: 0.55pt + luma(35), fill: white)
      // 语义行
      t(-4.85, 1.3, [语义], size: 8pt)
      t(-2.4, 1.3, [致使-移动], size: 7.8pt)
      t(-0.65, 1.3, [⟨])
      t(0.25, 1.3, [致使者], size: 7.5pt)
      t(1.65, 1.3, [目标], size: 7.5pt)
      t(3.05, 1.3, [客体], size: 7.5pt)
      t(4.35, 1.3, [⟩])
      // 第二语义行
      t(-4.85, 0.5, [R：手段], size: 7.3pt)
      t(-2.4, 0.5, [打喷嚏], size: 7.8pt)
      t(-0.65, 0.5, [⟨])
      t(0.25, 0.5, [打喷嚏者], size: 7.2pt)
      t(4.35, 0.5, [⟩])
      // 句法行
      t(-4.85, -1.15, [句法], size: 8pt)
      t(-2.4, -1.15, [V], size: 8pt)
      t(0.25, -1.15, [SUBJ], size: 7.5pt)
      t(1.65, -1.15, [OBL], size: 7.5pt)
      t(3.05, -1.15, [OBJ], size: 7.5pt)
      // 连接线与箭头
      draw.line((-2.4, 1.12), (-2.4, 0.92), stroke: 0.55pt + luma(30))
      t(-2.05, 1.03, [R], size: 7.2pt)
      draw.line((-2.4, 0.32), (-2.4, -0.78), mark: (end: ">", fill: luma(20), scale: 0.5), stroke: 0.55pt + luma(30))
      draw.line((0.25, 1.12), (0.25, 0.78), stroke: 0.55pt + luma(30))
      draw.line((0.25, 0.32), (0.25, -0.78), mark: (end: ">", fill: luma(20), scale: 0.5), stroke: 0.55pt + luma(30))
      draw.line((1.65, 1.12), (1.65, -0.35), stroke: (paint: luma(30), thickness: 0.55pt, dash: "dotted"))
      draw.line((1.65, -0.35), (1.65, -0.78), mark: (end: ">", fill: luma(20), scale: 0.5), stroke: 0.55pt + luma(30))
      draw.line((3.05, 1.12), (3.05, -0.35), stroke: 0.55pt + luma(30))
      draw.line((3.05, -0.35), (3.05, -0.78), mark: (end: ">", fill: luma(20), scale: 0.5), stroke: 0.55pt + luma(30))
    })
  ]
])

CxG 中一个重要概念是构式网络（constructional network）的概念（Goldberg 1995, 2006）。构式网络通过继承链接建立起来，特定构式的许多属性经由这些链接由更一般或更大的构式得到理据。继承链接有几种类型。一种是隐喻延伸链接，当两个构式按 Lakoff & Johnson（1980）意义上的隐喻映射相关联时，就设立这种链接。Goldberg 指出，结果构式隐喻地继承自致使移动构式（Goldberg 1995），如图 2 所示。#footnote[相比之下，Jackendoff（1990）把这两种构式视为同一题元结构的平行实例化，只是语义场特征不同（见 Goldberg & Jackendoff 2004：注 13）。]

实例链接则在特定构式是更一般构式的特例时设立。广泛的概括在一般构式层面上捕捉，并由更具体的构式继承。次正则性则通过设立位于网络较低层级的构式来捕捉。具体构式的终极情形是带有词汇项、完全实例化的句子。Goldberg（2006: 55）主张，即使是一般的构式，也与高度规约化且高频的具体例子一起存储于心理词典中（例如把 Give me a break 作为双及物构式的一个实例）。她认为，在这种情况下，概括和实例显然都被存储。CxG 允许这种冗余，因为特定构式（包括具体例子）常常与特异的意义和特殊的语用功能相关联。此外，说话者拥有具体实例的频率知识，这为即使高度组合性的构式也把此类实例纳入语法提供了证据。

还需要注意的是，由于多重继承，表达式会从若干构式继承（Goldberg 1995, 2003）。例如，(4) 不仅继承自致使移动构式，还继承自主语—助动词倒装构式和被动构式。

#ex(4)[
  Was the ball thrown into the net?\
  #text(size: 8.8pt, fill: luma(75))[这个球被扔进网里了吗？]
]

Goldberg（1995）的论元结构构式理论曾在 CxG 共同体内部受到批评，理由是所设立的构式过于宽泛，并且低估了动词意义的作用；关于动词意义发挥更大作用的模型，参见 Boas（2003）和 Iwata（2008, 2020）。

#figblock(2, [致使移动构式与结果构式（Goldberg 1995: 88）], [
  #align(center)[
    #canvas(length: 1cm, {
      let t(x, y, body, size: 7.8pt) = draw.content((x, y), align(center, text(size: size, body)))
      let ar(x1, y1, x2, y2) = draw.line((x1, y1), (x2, y2), mark: (end: ">", fill: luma(20), scale: 0.48), stroke: 0.55pt + luma(30))
      // 上框：致使移动构式
      draw.content((-5.7, 3.45), text(size: 8.2pt)[致使移动构式], anchor: "west")
      draw.rect((-5.7, -0.1), (3.7, 3.2), stroke: 0.55pt + luma(35), fill: white)
      t(-4.95, 2.75, [语义], size: 8pt)
      t(-2.75, 2.75, [致使-移动], size: 7.5pt)
      t(-1.15, 2.75, [⟨])
      t(-0.35, 2.75, [致使者], size: 7.3pt)
      t(1.15, 2.75, [目标], size: 7.3pt)
      t(2.45, 2.75, [客体], size: 7.3pt)
      t(3.35, 2.75, [⟩])
      t(-2.75, 1.95, [PRED], size: 7.8pt)
      t(-1.15, 1.95, [⟨])
      t(3.35, 1.95, [⟩])
      t(-4.95, 0.45, [句法], size: 8pt)
      t(-2.75, 0.45, [V], size: 7.8pt)
      t(-0.35, 0.45, [SUBJ], size: 7.3pt)
      t(1.15, 0.45, [OBL#sub[PP]], size: 7.3pt)
      t(2.45, 0.45, [OBJ], size: 7.3pt)
      draw.line((-2.75, 2.53), (-2.75, 2.18), stroke: 0.55pt + luma(30))
      ar(-2.75, 1.75, -2.75, 0.75)
      draw.line((-0.35, 2.53), (-0.35, 2.18), stroke: 0.55pt + luma(30))
      ar(-0.35, 1.75, -0.35, 0.75)
      draw.line((1.15, 2.53), (1.15, 2.18), stroke: (paint: luma(30), thickness: 0.55pt, dash: "dotted"))
      ar(1.15, 1.75, 1.15, 0.75)
      draw.line((2.45, 2.53), (2.45, 2.18), stroke: (paint: luma(30), thickness: 0.55pt, dash: "dotted"))
      ar(2.45, 1.75, 2.45, 0.75)
      draw.content((4.15, 1.9), text(size: 7.3pt)[（例如：\
        “Joe kicked\
        the bottle into\
        the yard.”）\
        #text(size: 6.9pt, fill: luma(70))[（乔把瓶子踢进了院子。）]], anchor: "west")
      // 继承箭头（在下方框绘制后补画，避免被遮挡）
      // 下框：结果构式
      draw.content((-5.7, -0.7), text(size: 8.2pt)[结果构式], anchor: "west")
      draw.rect((-5.7, -4.1), (3.7, -0.8), stroke: 0.55pt + luma(35), fill: white)
      t(-4.95, -1.25, [语义], size: 8pt)
      t(-2.75, -1.25, [致使-变成], size: 7.5pt)
      t(-1.15, -1.25, [⟨])
      t(-0.35, -1.25, [施事], size: 7.3pt)
      t(1.15, -1.25, [结果-目标], size: 7.1pt)
      t(2.45, -1.25, [受事], size: 7.3pt)
      t(3.35, -1.25, [⟩])
      t(-2.75, -2.05, [PRED], size: 7.8pt)
      t(-1.15, -2.05, [⟨])
      t(3.35, -2.05, [⟩])
      t(-4.95, -3.55, [句法], size: 8pt)
      t(-2.75, -3.55, [V], size: 7.8pt)
      t(-0.35, -3.55, [SUBJ], size: 7.3pt)
      t(1.15, -3.55, [OBL#sub[PP/AP]], size: 7.1pt)
      t(2.45, -3.55, [OBJ], size: 7.3pt)
      draw.line((-2.75, -1.47), (-2.75, -1.82), stroke: 0.55pt + luma(30))
      ar(-2.75, -2.25, -2.75, -3.25)
      draw.line((-0.35, -1.47), (-0.35, -1.82), stroke: 0.55pt + luma(30))
      ar(-0.35, -2.25, -0.35, -3.25)
      draw.line((1.15, -1.47), (1.15, -1.82), stroke: (paint: luma(30), thickness: 0.55pt, dash: "dotted"))
      ar(1.15, -2.25, 1.15, -3.25)
      draw.line((2.45, -1.47), (2.45, -1.82), stroke: (paint: luma(30), thickness: 0.55pt, dash: "dotted"))
      ar(2.45, -2.25, 2.45, -3.25)
      draw.content((4.15, -2.2), text(size: 7.3pt)[（例如：\
        “Joe kicked\
        Bob black and\
        blue.”）\
        #text(size: 6.9pt, fill: luma(70))[（乔把鲍勃踢得青一块紫一块。）]], anchor: "west")
      draw.line((-3.45, -0.12), (-3.45, -0.78), mark: (end: ">", fill: luma(20), scale: 0.5), stroke: 0.55pt + luma(30))
      draw.content((-3.2, -0.45), text(size: 7.5pt)[I#sub[M]：状态变化作为位置变化], anchor: "west")
    })
  ]
])

#subsec[CxG 与 LFG]

#subsubsec[CxG 与 LFG 中的语法分解]

CxG 与 LFG 一样，是一种非推导性的语法理论，其中两种表征（形式与意义）不是通过推导（即转换）联系起来的，而是以平行方式存在。在比较 LFG 和 CxG 时，值得考虑两种理论在不同表征中实现了怎样的语法分解。LFG 承认 c-结构和 f-结构作为语法结构，在其中编码不同的语法信息（Kaplan & Bresnan 1982），此外还有 p-结构、a-结构、s-结构和 i-结构，以表示其他信息（见 Dalrymple et al. 2019）。相比之下，Goldberg 的 CxG 承认两种表征：形式与意义。

需要考虑的一个问题是，CxG 中的形式对应于哪一种 LFG 语法结构。在某些情况下，它似乎对应于 c-结构。有些构式的形式，例如词汇填充的习语（如 give the devil his due），包括词的语音形式和线性顺序，这些是 c-结构信息。然而，在 (3) 对致使移动构式的表述中，形式包含线性顺序排列的语法功能，因而包含部分 c-结构和 f-结构信息。CxG 中形式的形式化是折衷性的。#footnote[下面引自 Goldberg（2013）的话揭示了她对构式语法中的形式主义的看法。\
“我在自己的工作中尽量避免使用除最简形式化之外的一切形式化手段，因为我认为，形式化所必需的特征使用会误导研究者，使他们相信也许存在一份有限的特征清单，或者认为许多或大多数特征在跨语言工作中是有效的。事实并非如此。词和构式的意义或功能并不适合进行语义分解……而诸如名词、主语、一致或施事等常被提出的句法基元，实际上在跨语言之间也各不相同……”（Goldberg 2013: 30）\
应当指出，CxG 中关于句子的短语结构或音系并没有多少讨论。]

Goldberg 的 CxG 与另一些构式理论形成对比，后者对音系和语法作了更严格的分离。例如，Jackendoff（1997）、Jackendoff & Audring（2019）和 Booij（2010）采用三分式的平行结构架构，涉及音系结构、句法结构和语义结构。在这些理论中，构式是这三种结构的一组。#footnote[在 Jackendoff 的结构中承认多个层次（tiers）。其中之一是语法功能层（Grammatical Function Tier），它把语法功能与短语结构分开表示（Culicover & Jackendoff 2005: 第 6 章）。]

Langacker（2005）和 Verhagen（2009）讨论过 Goldberg 使用“形式”这一术语的方式。Langacker 指出，Goldberg 的 CxG（以及 Croft 的激进 CxG）中的形式在许多情况下并不是音系的，因此并非真正的形式。他主张，形式不应包括语法信息，语法信息必须存在于形式与意义之间的关系之中（见第 3 节）。

人们可以注意到，Goldberg 对论元结构构式形式属性的表述显示出 LFG 的一些影响，这从 SUBJ、OBJ 和 OBL 等语法功能的使用中可以看出（尽管 Goldberg 常用范畴性术语 PP 代替 OBL）。有时她甚至使用 LFG 的术语 XCOMP 来指结果构式中的结果短语（例如 Goldberg 1995: 3），不过在她后来的著作中并非如此（例如 Goldberg 2006）。

#subsubsec[构式、词汇完整性与词典]

CxG 与 LFG 之间最重要的差异在于句法—词典区分的角色。LFG 把词汇完整性原则视为核心（Bresnan & Mchombo 1995, Bresnan 2001），根据这一原则，句法不能作用于词的内部结构。Bresnan（2001: 91）把这一思想表述为：“形态上完整的词是 c-结构树的叶节点，每个叶节点对应且仅对应一个 c-结构。”这一原则意味着句法与词典之间有着明确的分工。LFG 还假定整体的所有特征都由其中心词的特征共享，这一点由中心词上的上等于下（up-equals-down）功能标注来保证。相比之下，在 CxG 中，所有语法实体（例如短语、词和语素）都是构式，在这个意义上，句法与词典之间没有严格的分界。句法构式和词汇构式在内部结构上有所不同，但本质上都是同一类形式—意义对（Goldberg 1995: 7）。此外，CxG 承认构式的属性可能与其中心词的属性不同，这从 (2) 中致使移动构式所涉及的论元结构可以看出。

在 LFG 中已有尝试处理构式属性。Kaplan & Bresnan（1982）把习语 keep tabs on 的特殊属性放在 keep 的词汇条目中，该条目要求使用一个特定的宾语，以表达“密切注视”的意义。Alsina（1996）和 Butt（1995）在某种程度上超出了通常对 LFG 词汇完整性的预期，承认了两个不相邻的词汇项构成一个复合谓语（f-结构中的单一谓词：见 Andrews 2023 [本卷]）的情形。他们主张，谓词组合机制在这种情况下产生单一谓词，并表述了复杂的 a-结构如何映射到 f-结构中的单一谓词（见 Findlay et al. 2023 [本卷]）。

Asudeh et al.（2013）主张一种纳入构式同时保持词汇完整性的分析。他们区分了短语结构标记构式（Phrase-structurally flagged constructions，例如瑞典语定向移动构式；见 Lødrup 2023 [本卷]）和词汇标记构式（Lexically flagged constructions，例如英语 way 构式；见 Goldberg 1995: 第 9 章）。在前一种情况下，设立一条构式特有的特殊短语结构规则，它编码构式的次范畴化框架，并引入一个包含该构式特殊属性信息的模板。在后一种情况下，这样的模板由构式中的关键词汇项引入。按照这种观点，词汇完整性得到保持，但次范畴化现在通过 c-结构规则以构式方式捕捉，而词典中指定的次范畴化只是默认的次范畴化（见 Asudeh et al. 2013: 27–29）。这一分析似乎能够捕捉句子性构式的某些属性。然而，尚不清楚 Asudeh et al.（2013）是否愿意把这种分析应用于 Goldberg 构式的所有情形，若如此将导致大量构式特有的短语结构规则。关于 Asudeh et al.（2013）的讨论见 Müller（2018），关于 LFG 中多词构式更晚近的处理见 Findlay（2019）。

#sec[认知语法]

#subsec[什么是认知语法？]

认知语法（CogG）是由 Ronald Langacker 及其合作者发展起来的一种理论（Langacker 1987, 1990, 1991, 1999, 2008, 2009, Van Hoek 1995, Kumashiro & Langacker 2003 等）。该理论源于 Langacker 对生成语法的不满，他曾经信奉生成语法。CogG 放弃 Chomsky 的自治论题（语法独立于语义或语言使用的事项），把“语言视为认知的一个不可分割的方面”，并把语法视为“内在地有意义的”（Langacker 1987: 509）。对 Langacker 来说，语言研究的目标是把语言刻画为一种认知实体。在这方面，CogG 是与 Lakoff（1987）等人的工作一起被称为认知语言学的语言研究事业的一部分。像 LFG 这样的理论关注不同语法信息（如语法范畴和语法功能）的作用，而 CogG 则关注语法概念的语义蕴含。

CogG 基于语言的“符号”观，只设立语义结构、音系结构以及两者之间的符号联系，如 (5) 所示。

#ex(5)[
  #text[Langacker 的符号结构：]\
  #align(center)[
    #canvas(length: 1cm, {
      draw.rect((-2.8, -0.65), (2.8, 2.3), stroke: 0.55pt + luma(30), fill: white)
      draw.rect((-1.75, 1.45), (1.75, 1.9), stroke: 0.55pt + luma(30), fill: white)
      draw.content((0, 1.675), text(size: 8.8pt)[语义结构])
      draw.rect((-1.75, 0.35), (1.75, 0.8), stroke: 0.55pt + luma(30), fill: white)
      draw.content((0, 0.575), text(size: 8.8pt)[音系结构])
      draw.line((0, 1.45), (0, 0.8), stroke: 0.55pt + luma(30))
      draw.content((0, -0.3), text(size: 8.8pt)[符号结构])
    })
  ]
]

与 CxG 不同，Langacker 把符号结构中的形式部分设定为纯粹音系的（Langacker 2005: 104）。CogG 中的词典、形态学和句法存在于音系结构与语义结构相互联系的方式之中，CogG 中不存在独立的语法结构。在这方面，CogG 与 LFG 有根本差异。

Langacker（1987: 53）对在其表征中使用的实体采取内容要求（content requirement）：只有那些属于直接理解的第一手数据之部分的元素，或者通过“图式化和范畴化的基本心理现象”从这些数据中产生的元素，才被允许进入语法。#footnote[所谓图式化，Langacker 指的是“从多次经验中提取固有共性，从而形成表示更高抽象层级的概念的过程”；所谓范畴化，指的是“参照先前已有的结构来解释经验”（Langacker 2008: 17）。]这导致了 CogG 中句法概念的消除：

#excont[
  #block(width: 100%, inset: (left: 1.6em, right: 1em))[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.76em)
    语义结构、音系结构以及两者之间的符号联系，是语言发挥其交际功能所必需的最低限度。因此，认知语法主张只有这些元素才是必要的，可谓最大程度地节俭。（Langacker 2005: 106）
  ]
]

CogG 与 Goldberg 的 CxG 一样，体现了基于用法的语言观（参见 Langacker 1988, 2000）。Langacker 是第一个使用“基于用法”（usage-based）这一术语的人（Langacker 1987: 46），对他来说，这意味着与生成语法学家不同，语法列出“语言规约的全部范围，无论这些规约是否可以归入更一般的陈述”（Langacker 1987: 494）。因此，语法不仅包括高层次的广泛概括，也包括说话者能够从他们所接触的具体形式中作出的低层次、有限范围的概括，这一观点影响了 Goldberg（见上文第 2.1 节）。晚近的基于用法的研究已转向基于语料库的频率研究，但 Langacker 本人并未从事基于语料库的频率研究。

#subsec[CogG 与 LFG]

#subsubsec[表征的性质]

Langacker 的 CogG 似乎与 LFG 几乎没有相似之处，两种理论之间也没有多少互动。CogG 中采用的意象图式表征（见下文）可能会让 LFG 实践者觉得相当陌生，而 CogG 对 LFG 所用关键语法概念的放弃，可能会让人以为任何比较都毫无希望。因此，本节的一个重要目的是尝试寻找共同点和可比较的领域。

两种理论之间有一些有趣的相似之处，值得进行有意义的比较。认知语法是一种非推导性理论，其中不同结构共存，它们之间没有任何推导（即转换）关系，正如 LFG 一样。如上所述，CogG 承认两种结构：音系结构和语义结构。把 CogG 的音系结构与 LFG 的 c-结构和 p-结构相比较，把语义结构与 f-结构和 a-结构相比较，是有益的。

音系结构编码表层形式分组和线性顺序，在这个意义上，它编码了 LFG c-结构中的部分信息。它也没有空范畴，再次类似于 c-结构，在 c-结构中空范畴被避免，只作为最后手段使用（见 Kaplan & Zaenen 1989, Bresnan 1998, Bresnan et al. 2016: 第 9 章）。然而，与 c-结构不同，它不包含范畴标签和句法短语结构。Langacker 所设想的形式分组更多是音系的，而不是句法的。句子 (6a) 的音系结构就是 (6b)，而不是 (6c)（Langacker 2003: 79）。

#ex(6)[
  #grid(columns: (auto, 1fr), column-gutter: 0.6em, row-gutter: 0.25em, align: (left, left),
    [a.], [Bill said Joe believes Roger is angry.],
    [b.], [Bill said / Joe believes / Roger is angry.],
    [c.], [\[Bill said \[Joe believes \[Roger is angry\]\]\]]
  )\
  #text(size: 8.6pt, fill: luma(75))[（比尔说乔认为罗杰生气了。）]
]

Langacker 主张，常被指派给像 (6a) 这样的句子的语法成分性（嵌入）实际上是概念分组，并不存在于音系结构中。因此，Langacker 的音系结构更类似于 Bögel et al.（2009）提出的 LFG 中的 p-结构，后者编码了韵律短语划分。

CogG 最具特色的方面是在语义结构中采用意象图式表征。语义结构的例子见图 3，它表示 near the door 的语义结构。

#figblock(3, [near the door 的语义结构（Langacker 2008: 201）], [
  #align(center)[
    #canvas(length: 1cm, {
      let t(x, y, body, size: 8pt) = draw.content((x, y), align(center, text(size: size, body)))
      // 左侧：被凸显的 near 框
      draw.rect((-5.4, -1.35), (-1.1, 1.35), stroke: 1.6pt + luma(20), fill: white, radius: 0.04)
      // 附近区域（长圆形）
      draw.rect((-5.05, -0.95), (-1.45, 0.95), stroke: 0.55pt + luma(50), fill: luma(235), radius: 0.95)
      // 左圆（tr）
      draw.circle((-4.15, 0), radius: 0.27, stroke: 1.7pt + luma(20), fill: white)
      // 右圆（带斜线，lm）
      draw.circle((-2.35, 0), radius: 0.27, stroke: 0.6pt + luma(20), fill: white)
      draw.line((-2.54, 0.18), (-2.16, -0.18), stroke: 0.55pt + luma(20))
      draw.line((-3.82, 0), (-2.68, 0), stroke: 1.0pt + luma(20),
        mark: (start: ">", end: ">", fill: luma(20), scale: 0.55))
      t(-4.15, -0.55, [tr], size: 7.6pt)
      t(-2.35, -0.55, [lm], size: 7.6pt)
      t(-3.25, -1.68, [near（在……附近）], size: 8pt)
      // 右侧：the door 框
      draw.rect((-0.25, -1.0), (3.45, 1.0), stroke: 0.55pt + luma(40), fill: white)
      // 门的简图
      draw.rect((0.55, -0.65), (2.05, 0.7), stroke: 0.55pt + luma(30), fill: white)
      draw.rect((0.72, 0.15), (1.88, 0.53), stroke: 0.45pt + luma(60), fill: none)
      draw.circle((1.82, -0.1), radius: 0.055, fill: luma(20), stroke: none)
      t(1.6, -1.33, [the door（门）], size: 8pt)
      // 同一性虚线与详述细箭头
      draw.line((-2.08, 0), (-0.25, 0), stroke: (paint: luma(40), thickness: 0.55pt, dash: "dashed"))
      draw.line((-2.08, 0.12), (-0.3, 0.38), mark: (end: ">", fill: luma(25), scale: 0.45), stroke: 0.45pt + luma(30))
    })
  ]
])

介词 near 表示两个实体（由圆表示）在某一附近区域（由长圆形区域表示）之内的关系（由双向箭头表示）。带斜线的实体由 the door 的语义结构加以详述，详述由细箭头表示，而虚线表示同一性。（缩写“lm”和“tr”分别指“landmark（地标）”和“trajector（射体）”，这两个术语将在下文详述。）#footnote[关于语义结构的性质，Langacker（2008: 12）有如下陈述：\
还有一种［误解］是，这些图式意象意在对概念结构作直接描绘。这些图示的实际意图其实要谦逊得多：让概念组织的某些方面能够以一种既便于使用、又足够明确的形式表示出来，从而为语义和语法分析提供基础。]

值得注意的是，语义结构不仅包括每个表达式意义中被前景化的部分（凸显，profile），也包括背景中的部分（基底，base），例如附近区域的边界。凸显以较粗的线条表示。near 的框被凸显，因为它是短语 near the door 的中心词。

在上面看到的两种结构中，我们看到了一种尝试：用具有自身几何形状和范畴的不同表征来编码不同信息，LFG 也是如此。尽管所选择的具体表征差别很大，但我们在两种理论中都看到一种尝试，即寻找替代短语结构树的方案，而短语结构树曾被用来表示各种语言信息。因此，两种理论共享一种精神：把语言学家从 Chomsky 生成语法所熟悉的短语结构树中解放出来。在 LFG 中，这体现在为 f-结构采用属性—值矩阵，其中编码功能信息（Kaplan & Bresnan 1982）；在 CogG 中，这体现在为上述语义结构采用意象图式表征。

#subsubsec[短语结构、语法范畴与语法功能]

CogG 在对独立语法结构和语法概念的（缺乏）信念方面显然不同于 LFG。在 CogG 中没有短语结构、语法范畴或语法功能本身。如上所述，CogG 的音系结构不编码句法成分性。按照 Langacker 的看法，成分性实际上是概念分组。也没有独立表征来陈述语法范畴或语法功能。所表示的是这些概念的概念蕴含。

CogG 对语法范畴采取一种“概念（notional）路径”（Rauh 2010）。语法范畴根据语义结构中凸显的性质来定义。名词指称事物（Things）；动词指称过程（Processes）；形容词、副词和介词指称非时间关系（Atemporal Relationships）。按照这种观点，动词 choose 可以表示如图 4a，名词 choice（就选择这一动作而言）如图 4b。

#figblock(4, [choose 与 choice 的语义结构（Langacker 2008: 100）], [
  #align(center)[
    #canvas(length: 1cm, {
      let oval(cx, cy, rx, ry, stroke: 1pt, fill: none) = {
        let pts = range(0, 48).map(i => (cx + rx * calc.cos(i * 7.5deg), cy + ry * calc.sin(i * 7.5deg)))
        draw.line(..pts, close: true, stroke: stroke, fill: fill)
      }
      // a 面板
      draw.rect((-5.0, -1.2), (-0.6, 1.2), stroke: 0.55pt + luma(35), fill: white)
      draw.circle((-4.0, 0), radius: 0.22, stroke: 1.7pt + luma(15), fill: white)
      draw.line((-3.68, 0), (-2.62, 0), stroke: (paint: luma(15), thickness: 0.9pt, dash: "dashed"),
        mark: (end: ">", fill: luma(20), scale: 0.52))
      draw.circle((-2.3, 0), radius: 0.22, stroke: 1.7pt + luma(15), fill: white)
      draw.line((-2.3, -0.55), (-2.3, 0.55), stroke: 0.65pt + luma(20),
        mark: (start: ">", end: ">", fill: luma(20), scale: 0.55))
      draw.content((-3.72, 0.45), text(size: 7.8pt)[tr])
      draw.content((-1.65, 0.3), text(size: 7.8pt)[lm])
      draw.content((-2.8, -1.48), text(size: 8pt)[a. choose（V，选择）])
      // b 面板
      draw.rect((0.6, -1.2), (5.0, 1.2), stroke: 0.55pt + luma(35), fill: white)
      oval(2.8, 0, 1.72, 0.92, stroke: 1.6pt + luma(15), fill: white)
      draw.circle((1.75, 0), radius: 0.22, stroke: 0.55pt + luma(20), fill: white)
      draw.line((2.08, 0), (2.68, 0), stroke: (paint: luma(20), thickness: 0.6pt, dash: "dashed"),
        mark: (end: ">", fill: luma(20), scale: 0.45))
      draw.circle((3.05, 0), radius: 0.22, stroke: 0.55pt + luma(20), fill: white)
      draw.line((3.05, -0.5), (3.05, 0.5), stroke: 0.55pt + luma(20),
        mark: (start: ">", end: ">", fill: luma(20), scale: 0.45))
      draw.content((2.8, -1.48), text(size: 8pt)[b. choice（N，选择）])
    })
  ]
])

这里，圆表示事物，箭头表示过程。动词 choose 凸显一个涉及两个事物的过程，而对于名词 choice（就选择这一动作而言），整个过程被识解为一个事物（由大的长圆形表示）。两者指称同一事件，但表示该事件的不同识解。

语法功能本身在 CogG 中也没有得到承认，这与 LFG 形成鲜明对比。CogG 中的主语和宾语是在语义结构中指称显著参与者的名词性成分。在诸如动词和介词这类关系表达的参与者中，获得主要焦点显著性的参与者称为射体（Trajector，tr），获得次要焦点显著性的参与者称为地标（Landmark，lm）。就动词而言，前者是动词的主语，后者是宾语。图 5 对此作了图示，它表示及物动词在主动、被动和中动用法中的语义结构（例如 I opened the door; The door was opened; The door opens easily）。（双箭头表示涉及力的传递的过程；单箭头表示变化；Δ 表示某一参与者未予明示。）

#figblock(5, [主动、被动与中动语态的意象图式表征（Langacker 2008: 396）], [
  #align(center)[
    #canvas(length: 1cm, {
      let t(x, y, body, size: 7.8pt) = draw.content((x, y), align(center, text(size: size, body)))
      let force(x1, y) = {
        draw.line((x1, y + 0.045), (x1 + 0.95, y + 0.045), stroke: 0.65pt + luma(20), mark: (end: ">", fill: luma(20), scale: 0.5))
        draw.line((x1, y - 0.045), (x1 + 0.95, y - 0.045), stroke: 0.65pt + luma(20), mark: (end: ">", fill: luma(20), scale: 0.5))
      }
      let change(x, y) = draw.line((x, y), (x + 0.9, y), stroke: 1.0pt + luma(20), mark: (end: ">", fill: luma(20), scale: 0.55))
      // a. 主动
      draw.circle((-4.2, 0), radius: 0.25, stroke: 1.8pt + luma(15), fill: white)
      force(-3.85, 0)
      draw.circle((-2.55, 0), radius: 0.25, stroke: 1.8pt + luma(15), fill: white)
      change(-2.2, 0)
      t(-4.2, -0.52, [tr])
      t(-2.55, -0.52, [lm])
      t(-3.3, -1.2, [a. 主动], size: 8pt)
      // b. 被动
      draw.circle((-0.45, 0), radius: 0.25, stroke: 0.9pt + luma(25), fill: white)
      draw.content((-0.45, 0), text(size: 8pt)[Δ])
      force(-0.1, 0)
      draw.circle((1.2, 0), radius: 0.25, stroke: 1.8pt + luma(15), fill: white)
      change(1.55, 0)
      t(1.2, -0.52, [tr])
      t(0.35, -1.2, [b. 被动], size: 8pt)
      // c. 中动
      draw.circle((3.2, 0), radius: 0.25, stroke: (paint: luma(35), thickness: 0.7pt, dash: "dashed"), fill: white)
      force(3.55, 0)
      draw.circle((4.85, 0), radius: 0.25, stroke: 1.8pt + luma(15), fill: white)
      change(5.2, 0)
      t(4.85, -0.52, [tr])
      t(4.0, -1.2, [c. 中动], size: 8pt)
    })
  ]
])

三者在所表示的使能链方面是相同的（其能量来源是施事，施事作用于受事，受事经历变化）。然而，三种表征在被识解为射体的参与者方面有所不同：在主动语态中是施事，在被动和中动语态中是受事。还请注意，中动词中的施事（它不是动词的论元）虽未被凸显，但仍被表示出来。Langacker 的语义结构包含这种存在于被凸显过程背景中的实体，这与 LFG 的 f-结构和 a-结构不同。

射体的概念被用来作出在 LFG 中会涉及 SUBJ 的概括。众所周知，主语更可能成为动词一致的控制器、反身代词的先行语、嵌入述谓补足语的控制器等。按照 Langacker 的看法，这些现象是射体底层认知显著性的表征（Langacker 1987: 235）。因此，日语的主语敬语（在 LFG 分析中指向 f-结构中的 SUBJ；Ishikawa 1985, Matsumoto 1996）在 CogG 中则参照谓词的射体（参与者主语；Kumashiro & Langacker 2003, Kumashiro 2016）来分析（见图 6a 中的射体）。CogG 还承认场景主语（setting subject）或小句的主语，用于像 Friday saw a big event 这样的句子，由图 6b 中的射体表示。Kumashiro（2016）主张，日语的反身化参照这种意义上的主语作为先行语。

#figblock(6, [CogG 中两种主语概念（Langacker 2008: 389）], [
  #align(center)[
    #canvas(length: 1cm, {
      let t(x, y, body, size: 7.8pt) = draw.content((x, y), align(center, text(size: size, body)))
      // a. 参与者主语
      draw.rect((-4.7, -0.9), (-0.5, 0.9), stroke: 0.55pt + luma(35), fill: white)
      draw.content((-4.45, 0.62), text(size: 7.8pt)[场景], anchor: "west")
      draw.circle((-3.6, 0), radius: 0.24, stroke: 1.7pt + luma(15), fill: white)
      draw.line((-3.25, 0), (-2.35, 0), stroke: (paint: luma(30), thickness: 0.6pt, dash: "dotted"),
        mark: (end: ">", fill: luma(25), scale: 0.45))
      draw.circle((-2.0, 0), radius: 0.24, stroke: 1.7pt + luma(15), fill: white)
      t(-3.6, -0.5, [tr])
      t(-2.0, -0.5, [lm])
      t(-2.6, -1.22, [a. 参与者主语], size: 8pt)
      // b. 场景主语
      draw.rect((0.6, -0.9), (4.8, 0.9), stroke: 1.7pt + luma(15), fill: white)
      draw.line((3.55, 0.9), (3.55, 0.0), stroke: 1.7pt + luma(15))
      draw.content((0.85, 0.62), text(size: 7.8pt)[场景], anchor: "west")
      draw.content((3.85, 0.62), text(size: 7.8pt)[tr], anchor: "center")
      draw.circle((1.7, 0), radius: 0.24, stroke: 0.55pt + luma(25), fill: white)
      draw.line((2.05, 0), (2.95, 0), stroke: (paint: luma(30), thickness: 0.6pt, dash: "dotted"),
        mark: (end: ">", fill: luma(25), scale: 0.45))
      draw.circle((3.3, 0), radius: 0.24, stroke: 1.7pt + luma(15), fill: white)
      t(3.3, -0.5, [lm])
      t(2.7, -1.22, [b. 场景主语], size: 8pt)
    })
  ]
])

Kumashiro（2016）主张，日语的双重主语构式中两者都存在。参与者主语对应于 LFG f-结构中的 SUBJ，而场景主语至少在某些情况下可能对应于 i-结构中的 TOPIC。

射体和地标与 LFG 中 SUBJ 和 OBJ 的对应关系，有助于用 LFG 的术语阐明 Langacker（1995）对主语—宾语提升的 CogG 分析。Langacker（1995）把句子 I expect Don to leave 的语义结构表示如图 7。

#figblock(7, [I expect Don to leave 的语义结构（Langacker 1995: 34）], [
  #align(center)[
    #canvas(length: 1cm, {
      let t(x, y, body, size: 7.8pt) = draw.content((x, y), align(center, text(size: size, body)))
      let oval(cx, cy, rx, ry, stroke: 0.45pt + luma(45)) = {
        let pts = range(0, 48).map(i => (cx + rx * calc.cos(i * 7.5deg), cy + ry * calc.sin(i * 7.5deg)))
        draw.line(..pts, close: true, stroke: stroke)
      }
      // 左侧 I 框与 S
      draw.rect((-6.4, -0.55), (-4.5, 1.35), stroke: 0.55pt + luma(35), fill: white)
      draw.content((-5.45, 1.55), text(size: 8pt)[I（我）])
      draw.circle((-5.45, 0.4), radius: 0.32, stroke: 1.7pt + luma(15), fill: white)
      draw.content((-5.45, 0.4), text(size: 8pt)[S])
      // 中间 EXPECT 框
      draw.rect((-3.7, -0.9), (0, 1.65), stroke: 1.7pt + luma(15), fill: white)
      draw.content((-1.85, 1.9), text(size: 8pt)[EXPECT#sub[2]（期望）])
      // 左侧带斜线的 tr 圆
      draw.circle((-3.05, 0.5), radius: 0.27, stroke: 0.75pt + luma(25), fill: white)
      draw.line((-3.25, 0.68), (-2.85, 0.32), stroke: 0.55pt + luma(25))
      t(-3.05, -0.05, [tr])
      // S 与 tr 之间的箭头和虚线
      draw.line((-2.75, 0.75), (-4.75, 1.05), mark: (end: ">", fill: luma(25), scale: 0.42), stroke: 0.5pt + luma(30))
      draw.line((-4.85, 0.2), (-3.4, 0.3), stroke: (paint: luma(35), thickness: 0.5pt, dash: "dashed"))
      // tr 到活跃区的粗点线箭头
      draw.line((-2.6, 0.55), (-1.85, 0.55), mark: (end: ">", fill: luma(25), scale: 0.55),
        stroke: (paint: luma(20), thickness: 1.3pt, dash: "dotted"))
      // 活跃区：带斜线填充的矩形
      draw.rect((-1.55, -0.3), (-0.5, 1.35), stroke: 0.55pt + luma(25), fill: white)
      for seg in (
        ((-1.55, -0.3), (-0.5, 0.75)),
        ((-1.55, 0.0), (-0.5, 1.05)),
        ((-1.55, 0.3), (-0.8, 1.35)),
        ((-1.55, 0.6), (-0.8, 1.35)),
        ((-1.55, 0.9), (-1.1, 1.35)),
        ((-1.2, -0.3), (-0.5, 0.4)),
        ((-0.85, -0.3), (-0.5, 0.05)),
      ) {
        draw.line(seg.at(0), seg.at(1), stroke: 0.35pt + luma(130))
      }
      // 活跃区内的顶部粗圆与下方小方框
      draw.circle((-1.0, 0.85), radius: 0.22, stroke: 1.7pt + luma(15), fill: white)
      draw.content((-0.3, 1.08), text(size: 7.8pt)[lm])
      draw.rect((-1.08, 0.2), (-0.92, 0.36), stroke: 0.5pt + luma(30), fill: white)
      draw.line((-1.0, 0.63), (-1.0, 0.36), stroke: 0.55pt + luma(25))
      // 活跃区指向右侧的箭头
      draw.line((-0.45, 0.85), (0.45, 0.85), stroke: (paint: luma(30), thickness: 0.5pt, dash: "dashed"))
      draw.line((-0.45, 0.55), (0.45, 0.72), mark: (end: ">", fill: luma(25), scale: 0.42), stroke: 0.55pt + luma(25))
      draw.line((-0.45, 0.05), (0.45, -0.52), mark: (end: ">", fill: luma(25), scale: 0.42), stroke: 0.5pt + luma(30))
      draw.line((-0.45, -0.15), (0.45, -0.72), stroke: (paint: luma(35), thickness: 0.5pt, dash: "dashed"))
      // 右上 DON 框
      draw.rect((0.6, -0.45), (3.0, 1.3), stroke: 0.55pt + luma(35), fill: white)
      draw.circle((1.8, 0.5), radius: 0.28, stroke: 1.7pt + luma(15), fill: white)
      draw.content((1.8, 0.5), text(size: 8pt)[D])
      draw.content((1.8, 1.5), text(size: 8pt)[DON])
      // 右下 LEAVE 框
      draw.rect((0.6, -2.05), (3.0, -0.7), stroke: 0.55pt + luma(35), fill: white)
      oval(1.75, -1.25, 0.78, 0.42)
      draw.circle((1.45, -1.25), radius: 0.22, stroke: 1.5pt + luma(15), fill: white)
      draw.line((1.67, -1.25), (2.35, -1.25), stroke: 1.0pt + luma(15), mark: (end: ">", fill: luma(20), scale: 0.5))
      t(1.45, -1.78, [tr])
      draw.content((1.8, -2.3), text(size: 8pt)[LEAVE（离开）])
    })
  ]
])

在这一结构中，DON 离开的整个过程是动词 expect 之过程的目标，这由虚线箭头指向 DON 离开的整个过程、而不是指向表示 DON 的圆来表示。（相比之下，表示 persuade 这类控制动词之过程的箭头会触及表示 DON 的圆。）另一方面，正是 DON 相对于 expect 的过程被赋予地标地位（由粗线圆表示），这意味着它是动词的宾语。

主语—宾语提升的关键之处在于，主动词过程把其语义参与者以外的某物作为地标。这种不一致之所以被允许，是因为 DON 是 DON 离开的“参照点”，而 DON 离开相对于动词 expect 是 DON 的“活跃区”（由图 7 中的阴影表示）。相对于某一过程的参照点的活跃区，是实际上参与该过程的实体，尽管与参照点有转喻联系的实体出现在（表层）形式中。

我们可以把这一分析与 Bresnan（1982a）对提升的 LFG 分析建立平行关系。DON 在 EXPECT 语义结构中的地标地位对应于 Don 的 OBJ 地位，而 DON 在 LEAVE 语义结构中的射体地位对应于其在嵌入结构（XCOMP）中的 SUBJ 地位。虚线箭头的尖端与地标不相接触，表示 OBJ 的非题元地位；相对于提升谓词 EXPECT 的活跃区对应于一个 XCOMP（它允许其中最显著的实体（即 SUBJ）与上位 PRED 相关联）；连接 EXPECT 的地标与 LEAVE 的射体的点线表示（功能控制的概念蕴含）。#footnote[请留意 Croft（1999: 108）的如下陈述：“尽管 Langacker 煞费苦心地表明他的理论框架与形式主义研究传统多么根本对立（在很大程度上确实如此），但即便如此，一个坚定的形式主义者也应当能够辨认出其分析的本质。”]

从 LFG 的观点看，CogG 的语义结构编码了不同性质的信息，这些信息在 LFG 中分解在不同的结构里。从 CogG 的观点看，语义结构中编码的信息全都属于同一种类，因为它们是语法功能和语法范畴等语法概念的概念蕴含。

#sec[结语]

在本章中，我把（认知）构式语法和认知语法与 LFG 进行了比较。我们已经看到 LFG 与这两种理论之间的一些总体差异：强调次正则性（CxG）对强调概括（LFG），以及强调语法范畴（LFG）对强调其语义蕴含（CogG）。我们还看到，LFG 中分解在不同结构中的信息，在所考察的两种理论中往往编码在单一结构之中。尽管在语言研究领域和语法概念化方面存在这些差异，我希望本文已经表明，一旦理解了各理论所承认的结构中编码的信息的性质，这两种理论与 LFG 的比较就会比人们可能以为的更有成效。

#sec[致谢]

在撰写本章时，我感谢陈怡婷（Yi-Ting Chen）、氏家敬吾（Keigo Ujiie）、町田明（Akira Machida）和 Mary Dalrymple 的帮助。我还感谢四位审稿人提出的非常有帮助的意见。当然，所有残留的错误均由我本人负责。本工作得到日本国立国语研究所（NINJAL）“谓词的语义与语法”项目的支持。

#refhead()

#refitem[Alsina, Alex. 1996. The role of argument structure in grammar: Evidence from Romance (CSLI Lecture Notes). Stanford: CSLI Publications.]

#refitem[Andrews, Avery D. 2023. Complex predicates. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 267–308. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185946.]

#refitem[Asudeh, Ash, Mary Dalrymple & Ida Toivonen. 2013. Constructions with Lexical Integrity. Journal of Language Modelling 1(1). 1–54. DOI: 10.15398/jlm.v1i1.56.]

#refitem[Barðdal, Jóhanna. 2008. Productivity: Evidence from case and argument structure in Icelandic. Amsterdam: John Benjamins. DOI: 10.1075/cal.8.]

#refitem[Barlow, Michael & Suzanne Kemmer (eds.). 2000. Usage-based models of language. Stanford: CSLI Publications.]

#refitem[Bergen, Benjamin K. & Nancy Chang. 2005. Embodied construction grammar in simulation-based language understanding. In Jan-Ola Östman & Mirjam Fried (eds.), Construction grammars: Cognitive grounding and theoretical extensions, 147–190. Amsterdam: John Benjamins. DOI: 10.1075/cal.3.08ber.]

#refitem[Boas, Hans C. 2003. A constructional approach to resultatives (Stanford Monograph in Linguistics). Stanford: CSLI Publications.]

#refitem[Boas, Hans C. & Ivan A. Sag (eds.). 2012. Sign-Based Construction Grammar. Stanford: CSLI Publications.]

#refitem[Bögel, Tina, Miriam Butt, Ronald M. Kaplan, Tracy Holloway King & John T. III Maxwell. 2009. Prosodic phonology in LFG: A new proposal. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’09 conference, 146–166. Stanford: CSLI Publications.]

#refitem[Booij, Geert. 2008. Construction morphology and the lexicon. In Fabio Montermini, Gilles Boyé & Nabil Hathout (eds.), Selected proceedings of the 5th Décembrettes: Morphology in Toulouse, 34–44. Somerville, MA: Cascadilla Press.]

#refitem[Booij, Geert. 2010. Construction morphology. Oxford: Oxford University Press.]

#refitem[Booij, Geert. 2018. The construction of words: Advances in construction, morphology. Dordrecht: Springer.]

#refitem[Bresnan, Joan. 1982a. Control and complementation. Linguistic Inquiry 13(3). Reprinted in Bresnan 1982b, 343–434.]

#refitem[Bresnan, Joan (ed.). 1982b. The mental representation of grammatical relations. Cambridge, MA: The MIT Press.]

#refitem[Bresnan, Joan. 1998. Morphology competes with syntax: Explaining typological variation in weak crossover effects. In Pilar Barbosa, Danny Fox, Paul Hagstrom, Martha McGinnis & David Pesetsky (eds.), Is the best good enough? Optimality and competition in syntax, 59–92. Cambridge, MA: The MIT Press & MITWPL.]

#refitem[Bresnan, Joan. 2001. Lexical-Functional Syntax. Oxford: Blackwell.]

#refitem[Bresnan, Joan, Ash Asudeh, Ida Toivonen & Stephen Wechsler. 2016. Lexical-Functional Syntax. 2nd edn. (Blackwell Textbooks in Linguistics 16). Malden, MA: Wiley-Blackwell.]

#refitem[Bresnan, Joan & Marilyn Ford. 2010. Predicting syntax: Processing dative constructions in American and Australian varieties of English. Language 86. 168–213. DOI: 10.1353/lan.0.0189.]

#refitem[Bresnan, Joan & Jennifer Hay. 2008. Gradient grammar: An effect of animacy on the syntax of give in New Zealand and American English. Lingua 118. 245–259. DOI: 10.1016/j.lingua.2007.02.007.]

#refitem[Bresnan, Joan & Sam A. Mchombo. 1995. The lexical integrity principle: Evidence from Bantu. Natural Language & Linguistic Theory 13(2). 181–254. DOI: 10.1007/bf00992782.]

#refitem[Butt, Miriam. 1995. The structure of complex predicates in Urdu (Dissertations in Linguistics). Stanford: CSLI Publications.]

#refitem[Bybee, Joan. 2006. From usage to grammar: The mind’s response to repetition. Language 82(4). 711–733. DOI: 10.1353/lan.2006.0186.]

#refitem[Chen, Yi-Ting & Yo Matsumoto. 2018. Nihongo goiteki hukugoodoosi no imi to taikei 日本語語彙的複合動詞の意味と体系コンストラクション形態論とフレーム意味論 [The semantics and organization of Japanese lexical compound verbs: Construction Morphology and Frame Semantics]. Tokyo: Hituzi Syobo.]

#refitem[Croft, William. 1999. What (some) functionalists can learn from (some) formalists. In Michael Darnell, Edith A. Moravcsik, Michael Noonan, Frederick Newmeyer & Kathleen Wheatley (eds.), Functionalism and formalism in linguistics: General papers, vol. 1, 85–108. Amsterdam: John Benjamins. DOI: 10.1075/slcs.41.06cro.]

#refitem[Croft, William. 2001. Radical construction grammar: Syntactic theory in typological perspective. Oxford: Oxford University Press. DOI: 10.1093/acprof:oso/9780198299554.001.0001.]

#refitem[Culicover, Peter W. & Ray Jackendoff. 2005. Simpler Syntax. Oxford: Oxford University Press. DOI: 10.1093/acprof:oso/9780199271092.001.0001.]

#refitem[Dalrymple, Mary, Ronald M. Kaplan, John T. III Maxwell & Annie Zaenen (eds.). 1995. Formal issues in Lexical-Functional Grammar. Stanford: CSLI Publications.]

#refitem[Dalrymple, Mary, John J. Lowe & Louise Mycock. 2019. The Oxford reference guide to Lexical Functional Grammar. Oxford: Oxford University Press. DOI: 10.1093/oso/9780198733300.001.0001.]

#refitem[Diessel, Holger. 2015. Usage-based construction grammar. In Ewa Dabrowska & Dagmar Divjak (eds.), Handbook of cognitive linguistics, 295–321. Berlin: Mouton de Gruyter.]

#refitem[Diessel, Holger. 2019. The grammar network: How linguistic structure is shaped by language use. Cambridge, UK: Cambridge University Press. DOI: 10.1017/9781108671040.]

#refitem[Fillmore, Charles J. 1982. Frame semantics. In In-Seok Yang (ed.), Linguistics in the morning calm, 111–137. Seoul: Hanshin.]

#refitem[Fillmore, Charles J. 1988. The mechanisms of “Construction Grammar.” In Proceedings of the 14th annual meeting of the Berkeley Linguistics Society, 35–55. Berkeley: Berkeley Linguistics Society.]

#refitem[Fillmore, Charles J. 2020. Form and meaning in language: Papers on linguistic theory and constructions, vol. 3. Stanford: CSLI Publications. Edited by Pedro Gras, Jan-Ola Östman and Jef Verschueren.]

#refitem[Fillmore, Charles J., Paul Kay & Mary Catherine O’Connor. 1988. Regularity and idiomaticity in grammatical constructions: The case of let alone. Language 64. 501–538.]

#refitem[Findlay, Jamie Y. 2019. Multiword expressions and the lexicon. Oxford: University of Oxford. (D.Phil. Thesis).]

#refitem[Findlay, Jamie Y., Roxanne Taylor & Anna Kibort. 2023. Argument structure and mapping theory. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 699–778. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185966.]

#refitem[Goldberg, Adele E. 1995. Constructions: A Construction Grammar approach to argument structure. Chicago: University of Chicago Press.]

#refitem[Goldberg, Adele E. 2003. Constructions: A new theoretical approach to language. Trends in Cognitive Sciences 7. 219–224. DOI: 10.1016/s1364-6613(03)00080-9.]

#refitem[Goldberg, Adele E. 2006. Constructions at work: The nature of generalization in language. Oxford: Oxford University Press.]

#refitem[Goldberg, Adele E. 2013. Constructionist approaches. In Thomas Hoffmann & Graeme Trousdale (eds.), The Oxford handbook of Construction Grammar. Oxford: Oxford University Press. DOI: 10.1093/oxfordhb/9780195396683.013.0002.]

#refitem[Goldberg, Adele E. 2019. Explain me this: Creativity, competition, and the partial productivity of constructions. Princeton: Princeton University Press.]

#refitem[Goldberg, Adele E., Devin M. Casenhiser & Nitya Sethuraman. 2004. Learning argument structure generalizations. Cognitive Linguistics 15. 289–316. DOI: 10.1515/cogl.2004.011.]

#refitem[Goldberg, Adele E. & Ray Jackendoff. 2004. The English resultative as a family of constructions. Language 80(3). 532–568. DOI: 10.1353/lan.2004.0129.]

#refitem[Hoffmann, Thomas. 2019. English comparative correlatives: Diachronic and synchronic variation at the lexicon-syntax interface. Cambridge, UK: Cambridge University Press. DOI: 10.1017/9781108569859.]

#refitem[Hoffmann, Thomas & Graeme Trousdale (eds.). 2013. The Oxford handbook of Construction Grammar. Oxford: Oxford University Press. DOI: 10.1093/oxfordhb/9780195396683.001.0001.]

#refitem[Ishikawa, Akira. 1985. Complex predicates and lexical operations in Japanese. Stanford: Stanford University. (Doctoral dissertation).]

#refitem[Iwata, Seizi. 2008. Locative alternation: A lexical-constructional approach. Amsterdam: John Benjamins. DOI: 10.1075/cal.6.]

#refitem[Iwata, Seizi. 2020. English resultatives: A force-recipient account. Amsterdam: John Benjamins. DOI: 10.1075/cal.26.]

#refitem[Jackendoff, Ray. 1990. Semantic structures. Cambridge, MA: The MIT Press.]

#refitem[Jackendoff, Ray. 1997. The architecture of the language faculty. Cambridge, MA: The MIT Press.]

#refitem[Jackendoff, Ray & Jenny Audring. 2019. Relational morphology in the parallel architecture. In Jenny Audring & Francesca Masini (eds.), The Oxford handbook of morphological theory. Oxford: Oxford University Press.]

#refitem[Kaplan, Ronald M. & Joan Bresnan. 1982. Lexical-Functional Grammar: A formal system for grammatical representation. In Joan Bresnan (ed.), The mental representation of grammatical relations, 173–281. Cambridge, MA: The MIT Press. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 29–130).]

#refitem[Kaplan, Ronald M. & Annie Zaenen. 1989. Long-distance dependencies, constituent structure, and functional uncertainty. In Mark Baltin & Anthony Kroch (eds.), Alternative conceptions of phrase structure, 17–42. Chicago: University of Chicago Press. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 137–165).]

#refitem[Kumashiro, Toshiyuki. 2016. A cognitive grammar of Japanese clause structure. Amsterdam: John Benjamins. DOI: 10.1075/hcp.53.]

#refitem[Kumashiro, Toshiyuki & Ronald W. Langacker. 2003. Double-subject and complex-predicate constructions. Cognitive Linguistics 14. 1–45. DOI: 10.1515/cogl.2003.001.]

#refitem[Lakoff, George. 1987. Women, fire, and dangerous things: What categories reveal about the mind. Chicago: University of Chicago Press.]

#refitem[Lakoff, George & Mark Johnson. 1980. Metaphors we live by. Chicago: University of Chicago Press. DOI: 10.7208/chicago/9780226470993.001.0001.]

#refitem[Langacker, Ronald W. 1987. Foundations of cognitive grammar: Theoretical prerequisites, vol. 1. Stanford: Stanford University Press.]

#refitem[Langacker, Ronald W. 1988. A usage-based model. In Brygida Rudzka-Ostyn (ed.), Topics in cognitive linguistics, 127–161. Berlin: Mouton de Gruyter. DOI: 10.1075/cilt.50.06lan.]

#refitem[Langacker, Ronald W. 1990. Concept, image, and symbol: The cognitive basis of grammar. Berlin/New York: Mouton de Gruyter. DOI: 10.1515/9783110857733.]

#refitem[Langacker, Ronald W. 1991. Foundations of cognitive grammar: Descriptive application, vol. 2. Stanford: Stanford University Press.]

#refitem[Langacker, Ronald W. 1995. Raising and transparency. Language 71. 1–62. DOI: 10.2307/415962.]

#refitem[Langacker, Ronald W. 1999. Grammar and conceptualization. Berlin/New York: Mouton de Gruyter. DOI: 10.1515/9783110800524.]

#refitem[Langacker, Ronald W. 2000. A dynamic usage-based model. In Michael Barlow & Suzanne Kemmer (eds.), Usage based models of language, 1–64. Stanford: CSLI Publications.]

#refitem[Langacker, Ronald W. 2003. Constructions in cognitive grammar. English Linguistics 20. 41–83. DOI: 10.9793/elsj1984.20.41.]

#refitem[Langacker, Ronald W. 2005. Construction grammars: Cognitive, radical, and less so. In Francisco J. Ruiz de Mendoza Ibáñez & M. Sandra Peña Cervel (eds.), Cognitive linguistics: Internal dynamics and interdisciplinary interaction, 101–159. Berlin/New York: Mouton de Gruyter.]

#refitem[Langacker, Ronald W. 2008. Cognitive grammar: A basic introduction. Oxford: Oxford University Press. DOI: 10.1093/acprof:oso/9780195331967.001.0001.]

#refitem[Langacker, Ronald W. 2009. Investigations in cognitive grammar. Berlin/New York: Mouton de Gruyter. DOI: 10.1515/9783110214369.]

#refitem[Lødrup, Helge. 2023. LFG and Scandinavian languages. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 1597–1650. Berlin: Language Science Press. DOI: 10.5281/zenodo.10186018.]

#refitem[Matsumoto, Yo. 1996. Complex predicates in Japanese: A syntactic and semantic study of the notion ‘word’. Stanford: CSLI Publications.]

#refitem[Müller, Stefan. 2018. A lexicalist account of argument structure: Template-based phrasal LFG approaches and a lexical HPSG alternative (Conceptual Foundations of Language Science 2). Berlin: Language Science Press. DOI: 10.5281/zenodo.1441351.]

#refitem[Müller, Stefan. 2021. HPSG and Construction Grammar. In Stefan Müller, Anne Abeillé, Robert D. Borsley & Jean-Pierre Koenig (eds.), Head-Driven Phrase Structure Grammar: The handbook (Empirically Oriented Theoretical Morphology and Syntax), 1497–1553. Berlin: Language Science Press. DOI: 10.5281/zenodo.5599882.]

#refitem[Perek, Florent. 2015. Argument structure in usage-based construction grammar: Experimental and corpus-based perspectives. Amsterdam: John Benjamins. DOI: 10.1075/cal.17.]

#refitem[Pollard, Carl & Ivan A. Sag. 1994. Head-Driven Phrase Structure Grammar. Chicago: University of Chicago Press & CSLI Publications.]

#refitem[Rauh, Gisa. 2010. Syntactic categories: Their identification and description in linguistic theories. Oxford: Oxford University Press.]

#refitem[Riehemann, Susanne Z. 1998. Type-based derivational morphology. Journal of Comparative Germanic Linguistics 2(1). 49–77. DOI: 10.1023/A:1009746617055.]

#refitem[Sag, Ivan A. 2010. English filler-gap constructions. Language 86(3). 486–545. http://www.jstor.org/stable/40961690.]

#refitem[Steels, Luc (ed.). 2011. Design patterns in fluid construction grammar. Amsterdam: John Benjamins. DOI: 10.1075/cal.11.]

#refitem[Tomasello, Michael. 2003. Constructing a language: A usage-based theory of language acquisition. Boston: Harvard University Press.]

#refitem[Van Hoek, Karen. 1995. Conceptual reference points: A cognitive grammar account of pronominal anaphora constraints. Language 71. 310–340. DOI: 10.2307/416165.]

#refitem[Varaschin, Giuseppe. 2023. LFG and Simpler Syntax. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 2029–2067. Berlin: Language Science Press. DOI: 10.5281/zenodo.10186052.]

#refitem[Verhagen, Arie. 2009. The conception of constructions as complex signs: Emergence of structure and reduction to usage. Constructions and Frames 1. 119–152. DOI: 10.1075/cf.1.1.06ver.]
