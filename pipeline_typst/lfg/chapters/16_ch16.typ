#import "../template.typ": *

#set grid(row-gutter: 0.28em)

#let refitem(body) = block(width: 100%, above: 0pt, below: 0.42em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.3em, justify: false, leading: 0.72em)
  #set text(size: 8.9pt)
  #body
]

// 论元结构小工具：ast3 用于 ⟨论元⟩ + 特征行 + 语法功能行
#let ast3(verb, ..args) = {
  let args = args.pos()
  let n = args.len()
  let cell(x) = if x == none [] else if type(x) == str { eval(x, mode: "markup") } else [#x]
  let v = if type(verb) == str { eval(verb, mode: "markup") } else [#verb]
  grid(
    columns: (auto,) * (n + 3),
    column-gutter: 0.5em,
    row-gutter: 0.28em,
    align: center,
    text(style: "italic", v), [⟨], ..args.map(a => cell(a.at(0))), [⟩],
    [], [], ..args.map(a => cell(a.at(1))), [],
    [], [], ..args.map(a => cell(a.at(2))), [],
  )
}

// ast4 在最上方多一行语义参与者
#let ast4(verb, ..args) = {
  let args = args.pos()
  let n = args.len()
  let cell(x) = if x == none [] else if type(x) == str { eval(x, mode: "markup") } else [#x]
  let v = if type(verb) == str { eval(verb, mode: "markup") } else [#verb]
  grid(
    columns: (auto,) * (n + 3),
    column-gutter: 0.5em,
    row-gutter: 0.28em,
    align: center,
    [], [], ..args.map(a => cell(a.at(0))), [],
    text(style: "italic", v), [⟨], ..args.map(a => cell(a.at(1))), [⟩],
    [], [], ..args.map(a => cell(a.at(2))), [],
    [], [], ..args.map(a => cell(a.at(3))), [],
  )
}

// 逐词对照表：每行一个词/语素层的数组
#let igl(..rows) = {
  let rows = rows.pos()
  let n = rows.at(0).len()
  grid(
    columns: (auto,) * n,
    column-gutter: 0.55em,
    row-gutter: 0.28em,
    align: left,
    ..rows.flatten().map(x => eval(x, mode: "markup"))
  )
}

#chap(16, [论元结构与映射理论])
#byline[
  #set text(size: 10.4pt)
  杰米·Y. 芬德利（Jamie Y. Findlay）、罗克珊·泰勒（Roxanne Taylor）、安娜·基博特（Anna Kibort）
]
#v(0.55em)
#affil[
  #set text(size: 8.8pt)
  奥斯陆大学（University of Oslo）；哈德斯菲尔德大学（University of Huddersfield）；三一学院图书馆（Trinity College Library）
]

#abstract[
本章介绍 LFG 对两个密切相关的研究领域的看法：论元结构，即表示谓词在句法上可实现的论元的一个结构层级；以及映射理论，即这些论元如何与 f-结构中的语法功能相联系，以及由被动化等过程带来的这种联系的变化。在介绍若干初步概念之后，本章探讨 LFG 内部的各种路径：最早使用词汇规则解释论元交替的工作；20 世纪 80 年代末至 90 年代初发展起来的“经典”词汇映射理论（Lexical Mapping Theory, LMT）；以及 LMT 后来的各种修正、扩展和重构，包括聚焦于论元结构与映射理论的形式地位及其与语法其余部分之联系的当代工作。
]

#block(width: 100%, above: 0em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #set text(size: 8.4pt, fill: luma(85))
  Jamie Y. Findlay, Roxanne Taylor & Anna Kibort. 2023. Argument structure and mapping theory. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 699–778. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185966.
]

#sec[引言]

谓词既有句法论元也有语义论元，二者并不总是对齐。例如，如 (1) 所示，虚代词（expletive）是其动词支配语的句法论元而非语义论元：

#ex(1)[
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, align: (left, left),
    [a.], [It is snowing.],
    [b.], [There seems to be a problem.]
  )
]

另一方面，像 *saddle* 这样的动词：从概念上看，一个备鞍事件涉及三个实体——备鞍者、被备鞍者（通常是一匹马）以及鞍本身——但只有前两个能在句法中表达（cf. Bresnan 1980）。类似地，关于哪类语义论元由哪类语法功能实现，也存在明显的规律——一般而言，越像施事的论元越可能作主语，越像受事的论元越可能作宾语——但也有例外。例如，有些动词似乎表达同一类事件，却在句法中以不同方式实现语义参与者（Rappaport 2006 [1983]: 132）：

#ex((2))[
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, align: (left, left),
    [a.], [Fred fears the prospect of failure.],
    [b.], [The prospect of failure frightens Fred.]
  )
]

#ex((3))[
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, align: (left, left),
    [a.], [I like a job well done.],
    [b.], [A job well done pleases me.]
  )
]

由于这类错配，句法论元与语义论元都不能还原为另一方；我们需要某种介于二者之间的表征层级来调节它们之间的关系。这就是所谓的*论元结构*（argument structure）；在 LFG 中，它通常被视为语法的一个独立模块，称为 *a-结构*（a-structure）。尽管论元结构位于句法与（词汇）语义之间，它本身通常被当作一个特定的句法表征层级（Alsina 2001），#box[#footnote[的确，在最简方案传统中，论元结构通常直接表示在短语句法本身之中——概述见 Harley (2011) 及其中参考文献。]] 其主要目的是解释谓词的句法价模式——同时也承认至少部分解释要到词汇语义属性中寻找。因此，论元结构所表示的论元，就是那些能够或必须在句法上实现的论元。

解释这些论元究竟如何实现，是*映射理论*（mapping theory）的范围。这样的理论寻求论元结构与句法本身之间映射的概括，并解释任何可能的交替（如被动化、使动化、去及物化等）。在 LFG 中，这意味着确定论元将例示什么语法功能（GF）——显性的短语实现随后由语言特定的短语结构规则或格标记系统处理，后者决定特定 GF 如何显形（关于 LFG 对语法功能及其与短语句法关系的看法，见 Belyaev 2023a,b [本卷]）。

作为这本 LFG 手册的一部分，本章着重综述采取词汇功能路径的论元结构与映射理论研究。#box[#footnote[关于一般人门介绍以及其他传统工作的批判性概述，读者可参考 Grimshaw (1990)、Comrie (1993)、Levin & Rappaport Hovav (2005)、Ramchand (2014)、Williams (2015)。关于 LFG 文献的不同视角，见 Dalrymple et al. (2019: ch. 9)。]] 本章结构如下：第 2 节先对全章将反复回到的一些问题与现象作简要的高层次介绍。第 3 节考察 LFG 中关于这些问题的最早工作，它们使用词汇规则解释论元交替。第 4 节是全章篇幅最大的一节，介绍 20 世纪 80 年代末和 90 年代初发展起来、至今仍被视为“经典”的论元结构与映射理论，即词汇映射理论（LMT）。第 5 节考察 LMT 的一个不同版本，即 Kibort (2007 等) 的版本；其目标之一是扩展映射理论的经验覆盖范围，使之包括所谓的形态语义交替。第 6 节更深入地讨论一些形式问题与替代方案，第 7 节作结。

#sec[背景与基本概念]

#subsec[从语义到句法]

谓词的语义参与者在句法上实现的方式存在规律。例如，在像英语这样的主格—宾格语言中，当一个动词描述的事件有一个意志性施事以及一个受事件影响的主题或受事时，施事将实现为主动语态的主语，主题/受事实现为宾语：

#ex((4))[
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, align: (left, left),
    [a.], [Your dog is chasing my rabbit!],
    [], [(cf. \# My rabbit is chasing your dog!)#box[#footnote[这些异常替代表达的要点在于说明：所呈现的（原型）情境是通过 (a) 编码表达的，其中施事作主语、主题/受事作宾语，而不是先验上同样合理的 (b) 编码——在 (b) 中语义角色与句法角色的配对正好相反。当然，(b) 句子是完全合乎语法的英语字符串，但它们描述的情境与我们的现实世界知识或预期相悖，恰恰因为每个句子中的主语都被解读为施事。]]],
    [b.], [The engineers will build the bridge there.],
    [], [(cf. \# The bridge will build the engineers there.)],
    [c.], [The teacher opened the cupboard.],
    [], [(cf. \# The cupboard opened the teacher.)]
  )
]

#ex((5))[
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, align: (left, left),
    [a.], [The key opened the cupboard.],
    [], [(cf. \# The cupboard opened the key.)]
  )
]

同样，如果句子还表达一个用来执行所述动作的工具（Instrument），并带有主题/受事，那么工具作主语，主题/受事作宾语。但若施事也存在，那么施事作主语：

#ex((6))[
  [The teacher opened the cupboard with the key.]
]

这一概括可追溯至 Fillmore (1968: 33)，其表述如下：

#ex((7))[
  [If there is an A [= Agent], it becomes the subject; otherwise, if there is an I [= Instrument], it becomes the subject; otherwise, the subject is the O [= objective, i.e. Theme/Patient].]
]

这是一条能产的规则（至少在英语中如此），从新造词也遵循同样模式这一事实可以看出。例如，Alsina (1996: 5–6) 设想一个动词 *obliquate*，意为“建造或置于斜向位置或方向”，并指出一种明确的直觉：如果真有这样一个动词，我们会说像 (8a) 那样的句子，而不会说 (8b)：

#ex((8))[
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, align: (left, left),
    [a.], [Jim obliquated the door of the closet.],
    [b.], [\# The door of the closet obliquated Jim.]
  )
]

这一切都说明了一个关键的待解释现象：论元与其动词之间的语义关系也参与决定其句法关系，但究竟以何种方式？映射理论感兴趣的是发现这种联系的性质，并寻找语义关系与句法关系之间联系的概括。

(7) 中的观察引出了语义/题元角色的排序，#box[#footnote[本章中我们将交替使用这两个术语，不在理论上对二者作出区分。]] 其中最高的可用论元成为主语：

#ex((9))[
  $ "A" > "I" > "O" $
]

这可以看作著名的题元层级（Jackendoff 1972: 43）的先声，后者有许多版本。在 LFG 中最有影响的一个来自 Bresnan & Kanerva (1989: 23)，见 (10)：

#ex((10))[
  *题元层级*（The Thematic Hierarchy）：\
  Agent > Beneficiary > Recipient/Experiencer \
  > Instrument > Theme/Patient > Location
]

在这个层级上题元上越“显著”的论元，通常由语法上越“显著”的 GF 实现，例如按 Keenan-Comrie 层级（Keenan & Comrie 1977；另见 Belyaev 2023b [本卷]）所定义的——特别是，subj 功能通常由题元层级上最高的论元充当（Grimshaw 1990, Speas 1990）。这一洞见常常处于各种映射理论的核心，因此题元层级在词汇映射理论的标准版本（我们在第 4 节探讨）以及下文讨论的其他路径中占据中心地位。

然而，题元层级的使用也受到质疑。一方面，一套一致的角色清单及其定义一直难以确定，因此论元的分类可能成问题并易生分歧（Gawron 1983, Dowty 1991, Ackerman & Moore 2001, Davis 2011）。另一方面，即使对一组角色达成一致，其相对排序问题也未解决，不同现象甚至同一现象都有人提出不同的层级（Newmeyer 2002: 65ff. Levin & Rappaport Hovav 2005: ch. 6; Rappaport Hovav & Levin 2007）。虽然不同排序对不同事情都相关是完全可能的，但文献中的变异程度——即便针对同一现象——与一个统一的题元层级所设想的吸引力形成鲜明对比；后者用一套固定的角色来抽象掉谓词特定的语义蕴含。由于这些顾虑，LFG 映射理论的一些近期工作，尤其是 Kibort (2007 等) 的工作，尝试完全不用题元角色。我们在第 5 节讨论 Kibort 的工作。

映射的一些问题并不取决于论元与其动词之间的语义关系，而取决于动词本身的词汇语义属性。例如，*break* 和 *hit* 都带施事和受事论元，但 *break* 有一个不及物变体，其中受事作主语，而 *hit* 没有：

#ex((11))[
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, align: (left, left),
    [a.], [The teacher broke the ruler.],
    [b.], [The ruler broke.]
  )
]

#ex((12))[
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, align: (left, left),
    [a.], [The teacher hit the ruler.],
    [b.], [\* The ruler hit.]
  )
]

Fillmore (1970) 指出，这一对比并非这两个动词的词汇特异性，而是适用于两大语义相关的动词类，如 (13–14) 所示：

#ex((13))[
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, align: (left, left),
    [a.], [The teacher {bent / folded / shattered / cracked / …} the ruler.],
    [b.], [The ruler {bent / folded / shattered / cracked / …}.]
  )
]

#ex((14))[
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, align: (left, left),
    [a.], [The teacher {slapped / struck / bumped / stroked / …} the ruler.],
    [b.], [\* The ruler {slapped / struck / bumped / stroked / …}.]
  )
]

再次，如果我们考察对新造形式的直觉，就能看到这是一条能产的概括。例如，设想一个动词 *jellate*，意为“变成果冻”。很清楚，这个动词可以出现在与 *break* 相同的构式中。

#ex((15))[
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, align: (left, left),
    [a.], [The wizard jellated the box.],
    [b.], [The box jellated.]
  )
]

但若我们新造一个词 *coude*，意为“用肘部触碰”，同样清楚的是它会与 *hit* 模式相同：

#ex((16))[
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, align: (left, left),
    [a.], [I couded the wall.],
    [b.], [\* The wall couded.]
  )
]

我们不想简单地逐个规定每个新动词的可能性，因为那样就无法捕捉我们直觉中的规律性与能产性。

映射理论应当对这类模式作出解释。为此，它必须能够获取详细的词汇语义信息，如事件结构。例如，击打事件不一定导致受影响的实体发生状态变化，而破坏事件则会；也就是说，用 Ramchand (2008) 的术语，击打事件的结构不包含结果状态。这一点可以表达在指派给受影响实体的语义角色中——在某些理论中，受事与主题的区别就在于前者经历状态变化而后者不经历。但这些细微差别往往无法由简单的语义角色分析捕捉——例如 (10) 中的题元层级把主题和受事合并为一个位置——而且，哪些词汇语义信息与映射问题相关，显然并没有任何原则性的限制，因此映射理论很可能需要获取非常丰富的词汇语义表征。总的来说，LFG 的论元结构方案并未接受这一挑战，而是把这一表征层级视为信息上相对贫乏的（通常不过是一列论元及其相关题元角色）。尽管如此，例外一直存在，并且越来越多，我们将在第 6.1 节考察这些例外。

#subsec[论元交替]

解释语义论元的句法实现，也意味着要处理这样一个事实：同一个谓词可能允许多种表达其论元的方式（包括完全不表达某些论元）——即论元交替的存在，例如上文 (11) 所示的及物与起始（inchoative）之间的交替。其中最著名、研究最充分的大概是主动—被动交替：这是一种类型学上常见的模式，及物动词与一个不及物动词交替，后者的主语论元要么不表达，要么表达为非核心的旁格语法功能：

#ex((17))[
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, align: (left, left),
    [a.], [Active: The dog chased the rabbit.],
    [b.], [Passive: The rabbit was chased (by the dog).]
  )
]

主动—被动交替的一个重要特性是它不涉及任何词汇语义变化。也就是说，(17a) 与（长式）(17b) 所描述的情境在真值条件上等价，因此这种交替被称为*保义的*（meaning-preserving）（cf. Sadler & Spencer 1998）。不过这个标签略有不妥，因为一旦我们超越单纯的真值条件，就会发现“意义”的其他方面当然也会变化：例如，信息结构上的话题在 (17a) 中是 *the dog*，而在 (17b) 中是 *the rabbit*。这并不奇怪，因为语言厌恶真正的同义（Cruse 1986, Goldberg 2019），任何种类的变异都不可避免地会被用于交际目的（Clark 1987, Eckert 2018）——但这确实意味着“保义”一词必须在适当狭窄的意义上理解。

这类保义交替称为*形态句法交替*（morphosyntactic），因为它们是改变参与者句法对齐的形态操作；这与*形态语义交替*（morphosemantic）相对，后者涉及（真值条件）词汇意义的变化。另一个形态句法交替的例子是方位倒装，在 (18) 中以齐切瓦语（Chicheŵa）为例（Bresnan & Kanerva 1989: 2）。在这种交替中（英语中也有，见下面译文——见 Bresnan 1994），通常作旁格的方位短语可以作主语，同时把非倒装形式的主语降级为宾语：#box[#footnote[数字表示名词类别：这也部分地说明为什么 (18b) 中的方位短语是主语，因为动词现在在这一点上与它一致。]]

#ex((18))[
  #grid(columns: (1.8em, auto, auto, auto, 1fr), column-gutter: 0.55em, align: (left, left, left, left, left),
    [a.], [Chi-tsîme], [chi-li], [ku-mu-dzi.], [],
    [], [7-well], [7-be], [17-3-village], [‘The well is in the village.’],
    [b.], [Ku-mu-dzi], [ku-li], [chi-tsîme.], [],
    [], [17-3-village], [17-be], [7-well], [‘In the village is a well.’]
  )
]

再次，这会影响句子信息结构的某些属性，例如改变什么可用于对比焦点（Bresnan & Kanerva 1989: 35, Bresnan 1994: 86–87），但它不改变真值条件意义。

形态语义交替则改变谓词的词汇意义——这一变化随后可能产生句法效应，但后者在某种意义上只是附带的，只是词汇语义变化的自动后果（Kibort 2004: 374）。例子包括 Levin (1993) 中列出的许多交替，如 (19) 所示的 spray/load 交替或 (20) 所示的与格移位交替：

#ex((19))[
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, align: (left, left),
    [a.], [Carly loaded the wagon with barrels.],
    [b.], [Carly loaded barrels onto the wagon.]
  )
]

#ex((20))[
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, align: (left, left),
    [a.], [Julian brought Elim the message.],
    [b.], [Julian brought the message to Elim.]
  )
]

在 (19a) 中，目标/位置 *the wagon* 实现为宾语，此时有一种“整体”解读（Levin 1993: 50），即目标/位置被理解为完全受动作影响（也就是马车装满了木桶）。这一蕴含在 (19b) 中不存在，那里主题实现为宾语。类似地，在 (20a) 中，有一个蕴含：与格移位的目标宾语是有生的（Goldberg 1995: 146–147），但同样的限制不适用于介词变体 (20b) 中的目标论元，如下面对比所示：

#ex((21))[
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, align: (left, left),
    [a.], [\# Julian brought Elim’s study the message.],
    [b.], [Julian brought the message to Elim’s study.]
  )
]

这两种交替都涉及同一组论元的不同句法实现，但与上面展示的形态句法交替不同，它们也改变其支配动词所表达的真值条件意义的某些属性。其他形态语义交替，如使动，还会引入新论元，而不仅仅是重新排列已有论元。使动引入一个新的致使者（Causer）论元，它促成谓词所描述的事件。下面是土耳其语中的一个经典例子（Comrie 1974: 5）：

#ex((22))[
  #grid(columns: (1.6em, auto, auto, auto), column-gutter: 0.8em, row-gutter: 0.28em, align: left,
    [a.], [Hasan], [öl-dü.], [],
    [], [Hasan], [die-pst], [],
    [b.], [Ali], [Hasan-ı], [öl-dür-dü.],
    [], [Ali], [Hasan-obj], [die-caus-pst]
  )
  #excont[‘哈桑死了。’／‘阿里杀死了哈桑。’（直译：‘阿里让哈桑死。’）]
]

如上所见，这也有句法效应，因为使动化增加了谓词的价。这里不及物变成及物，原先的主语被降级为宾语。

世界各语言充满了各种各样、种类繁多的论元交替，既有保义的也有改义的，其中许多极具能产性。因此，任何映射理论都必须能够一般地解释这类交替，这一直是研究的重点，我们将在下文看到。

#sec[词汇规则]

论元交替从 LFG 一开始就处于其工作核心。LFG 作为一个框架的种子可见于 Bresnan (1978) 关于转换语法的心理可行性的工作，其中说明被动可以有益地被看作对词汇表征的操作，而不是对短语级句法结构的操作。Bresnan (1980) 以更接近 LFG 的形式呈现了这一分析，并把该方法扩展到英语中不及物和中间语态的形成。在这项以及 LFG 早期许多其他工作中，论元交替被视为涉及*词汇规则*（lexical rules），后者系统地关联同一个动词的不同变体（如主动与被动）。本节简要概述这一方法，并强调它在近期工作中失宠的一些原因。

在 Bresnan (1980) 中，假定词汇项拥有抽象的谓词—论元结构，它们刻画“语义谓词中那些对语法解释开放的论元”（Bresnan 1980: 100）。这些论元位置随后通过各种（未详述的）词汇过程与语法功能关联，结果是一个*词汇形式*（lexical form）——可以识别为后来 LFG 中 pred 属性的语义形式值（Belyaev 2023a [本卷]）。例如，及物 *read* 在 *John read my letter* 中的词汇形式如 (23) 所示（Bresnan 1980: 116）：

#ex((23))[
  #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.55em, align: center,
    text(style: "italic")[read], [⟨], [(subj)], [(obj)], [⟩]
  )
]

这里第一个论元（对应读者）与 subj 联系，第二个论元（被读的东西）与 obj 联系。这种初始的论元—GF 联系的确切性质并未得到明确说明，通常被视作由角色与句法功能的某些内在配对所决定的。此外，在这项早期工作中，每个论元的具体角色并未在表征中标出，必须从它们的排序以及意义的词汇特异性中推断。在其他工作（如 Baker 2006 [1983]）中，词汇形式在相关 GF 旁同时显示语义角色，从而在表征中显式凸显联系问题的两个方面。为清晰起见，本节其余部分我们将沿用这一约定；因此不用 (23)，而用 (24) 写出 *read* 的词汇形式：

#ex((24))[
  #ast3("read", ("Agent", "(subj)", none), ("Theme", "(obj)", none))
]

然而，无论这类结构如何表征，一旦论元与 GF 之间的联系建立，其他规则便可作用于它们，捕捉各种论元交替的效果。例如，不及物化通过下面的词汇规则实现（Bresnan 1980: 116）：

#ex((25))[
  *不及物化*（Intransitivisation）：\
  #h(1em) (obj) ↦ ∅
]

这里原先与 obj 联系的论元被指派特殊的空 GF ∅，表示该论元在语义上被存在量词约束，且在句法上不显性表达。把 (25) 应用于 (24)，便得到 (26) 中的词汇形式，对应 *read* 的不及物形式，如 *John read all night*。

#ex((26))[
  #ast3("read", ("Agent", "(subj)", none), ("Theme", "∅", none))
]

显然，这种方法可以扩展到其他更复杂的交替。例如，Bresnan (1982) 为被动化提出如下词汇规则：#box[#footnote[Bresnan (1982) 其实是关于被动的一般词汇主义路径的经典出处。在该文中，Bresnan 令人信服地反驳了当时流行的观点，即被动化应被当作一种转换，也就是发生在短语句法中的事实；相反，她表明它必须被当作发生在词库内部的过程。Bresnan et al. (2016: ch. 3) 提供了相关论证的当代版本。]]

#ex((27))[
  *被动化*（Passivisation）：\
  #h(1em) (subj) ↦ ∅ / (obl#sub[agent]) \
  #h(1em) (obj) ↦ (subj)
]

这把主语降级为未表达的空 GF（如英语的短被动、无施事被动）或旁格（如英语的长被动、by-被动），并把宾语提升为主语。

这种词汇规则的一个重要优势在于它们操作的是语法功能，而不是表层成分结构；也就是说，(27) 提升的是 obj，而不是譬如把动词后的 NP 移到 IP 的标示语位置。这意味着同一条规则可以在世界各语言中使用，语言特定的变异则来自各语言中 c-结构到 f-结构的映射规则（Belyaev 2023a [本卷]）。#box[#footnote[这一洞见源自关系语法（Relational Grammar）的工作（如 Perlmutter & Postal 1977）。]] 这种路径是如下主张的推论：论元交替在论元结构层面上运作，而不是直接作用于短语句法。

LFG 中的词汇规则被视为*冗余规则*（redundancy rules）（Bresnan 1990: 638）：它们不是在剖析过程中在线应用的，而是描写词库中各个项目之间的规则关系。换言之，像 (28a) 这样的词汇形式的存在，蕴含对应的被动形式 (28b) 的存在，因为规则 (27) 的存在：#box[#footnote[Bresnan (1980, 1982) 把这类规则呈现为有方向的，即主动映射到被动；但它们也可以被看作双向的，即任一类条目的存在都蕴含另一类的存在——例如 Bresnan (1990) 就是这样呈现的。]]

#ex((28))[
  #grid(columns: (1.8em, auto), column-gutter: 0.4em, align: (left, top),
    [a.], ast3("read", ("Agent", "(subj)", none), ("Theme", "(obj)", none)),
    [b.], ast3("read", ("Agent", "(obl#sub[agent])", none), ("Theme", "(subj)", none))
  )
]

这种限制来自 Bresnan (1980: 118) 的主张：“由词汇规则分析的结构必须是词汇结构，不能从句法上派生。”Bresnan (1982: 6) 更进一步，提出论元到 GF 指派的变化只能在词库中通过词汇规则发生，不能由句法规则在线完成——她称之为*直接句法编码原则*（principle of direct syntactic encoding）。尽管当代 LFG 对词汇规则的使用少得多（甚至不用），它仍然坚持这一原则的前半部分，把所有论元交替都视为在词库中应用，而不是在句法中。

虽然作为 pred 属性值出现在 f-结构中的词汇形式，是通过给谓词—论元结构添加 GF 联系而得到的，但在 LFG 发展的这一阶段，谓词—论元结构本身的形式地位并未明确。它们当然不是一个独立于 c-结构和 f-结构的表征层级（即不存在 a-结构）。事实上，直到 Butt et al. (1997)，论元结构在 LFG 架构中的形式位置才被正面处理——我们将在第 6.1 节进一步讨论。

早期词汇规则路径更紧迫的缺陷在于，它没有说明最初如何把 GF 指派给论元——也就是说，正如 Falk (2001b: 96) 所观察到的，早期 LFG 有通过词汇规则进行重映射的理论，却没有初始映射的理论。Bresnan (1980: 112) 简要提出了一些默认指派原则，但未充分展开。由于我们在第 2.1 节看到，初始映射同样适合系统研究，并表现出若干清晰的概括，这一空白因此相当重要。

还有一个问题是如何恰当地约束词汇规则。显然，(25) 给出的不及物化规则不能自由地应用于任何带宾语的动词，否则我们会预期像 (29b) 这样的例子合乎语法，而事实并非如此：

#ex((29))[
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, align: (left, left),
    [a.], [Naomi told the story to Jim.],
    [b.], [\* Naomi told to Jim.]
  )
]

必须为词汇规则指派句法、语义和形态条件，以约束其应用。即便如此，词汇规则仍然是非常强大的形式装置：原则上对其可描述的交替种类没有任何限制，这意味着任何重映射都可以表示，包括一些在世界各语言中最不自然的映射（Bresnan 1980: 639ff.）。#box[#footnote[当然，我们也许并不期望形式化系统以这种方式约束理论（cf. Pollard 1997），若是如此，这一反对意见就不那么值得担心。]]

词汇规则不受约束的表达力源于它们不是单调的（Bresnan 1990）：由于这类规则覆盖论元到 GF 的原有指派，它们不是信息保持的。#box[#footnote[注意，这并非词汇规则本身的固有属性；正如一位审稿人指出的，在 XLE（LFG 的计算实现——Kaplan & Newman 1997, Crouch et al. 2011）中，词汇规则被实现为功能描写的析取，从而恢复了单调性。这种路径也被 LFG 的一些理论工作采用，始于 Butt et al. (1997)——见下文第 6.2 节。HPSG 对词汇规则又采取了不同的处理，把它们视为类型层级中的一元分支规则（见 e.g. Davis & Koenig 2021: 155ff.）。]] 除了可能表达不自然的交替之外，非单调性可能带来问题的另一个原因与处理有关。任意重写规则使系统难以处理（cf. Peters & Ritchie 1973），这与 LFG 追求心理可行性的愿望相悖（Kaplan & Bresnan 1982: 173–174）。不过，这一反对意见只有在规则于在线处理过程中应用时才有分量；如果它们只在词库中应用，其计算能力就无关紧要，因为词库条目存储在记忆中。然而，复合谓词要求有一种分析使论元结构可以在句法中组装（Butt 1995, Alsina 1996；下文第 4.2.4 节），这一发现挑战了上述解决方案。中和处理反对意见的另一种方式，是把词汇规则形式化地实现为可处理的，例如把由词汇规则关联的两个词汇条目视为包含析取规范的单个词汇条目（cf. 注 10）。这可能导致理论 LFG 与计算实现之间出现相当差距（这又与 Kaplan & Bresnan 1982 的能力假设相悖），但至少避免了不可处理性。

尽管这些反对意见未必不可克服，词汇规则在 LFG 中仍然已经失宠。词汇映射理论提供了一种富有成果的替代方案，避免了词汇规则的形式与概念问题，并且更进一步，提供了关于论元与 GF 初始联系的说明。不过，词汇规则并未完全消失，有时仍被用来捕捉词库中的某些概括——例如见 Bresnan et al. (2016: 315–319) 对领属者和动名词的分析。但这些概括也可以借助模板来捕捉（Dalrymple et al. 2004, Asudeh et al. 2013, Belyaev 2023a [本卷]），从而有可能完全取消词汇规则。

#sec[经典 LMT]

词汇映射理论（LMT）的兴起，部分源于对词汇规则的缺陷与不受约束之特性的不满（Bresnan 1990）。因此，LMT 试图为论元交替和初始的论元—GF 映射二者提供一种更有原则、更有约束的理论。自 LMT 的基础工作（Levin 1986, Bresnan & Kanerva 1989, Bresnan & Zaenen 1990）以来，该理论经历了许多改动和扩展；其中一些建立在彼此之上，一些提供相互竞争的视角，还有一些只是同一内容的不同说法。此外，有些只是扩展或微小调整，另一些则从基础上重建理论。我们觉得，追踪 LMT 传统中每一条分歧的研究线索会既繁琐又缺乏启发，因此本节尝试呈现该理论的一个单一而连贯的版本，我们称之为*经典 LMT*（Classical LMT）。为保持这种连贯性，我们会在必要时调整和更新分析，只要不损害相关工作的主要目标。

经典 LMT 代表了很多人视为 LFG 中映射理论的“经典”版本，也是教科书式介绍中经常出现的变体（如 Dalrymple 2001: 202ff. Falk 2001b: ch. 4, Bresnan 2001: ch. 14, Bresnan et al. 2016: ch. 14, and Börjars et al. 2019: ch. 8；另见 Butt 2006: pp. 117ff.）。然而，人们早已认识到“词汇映射理论”这一名称并不恰当，因为“该理论不能只适用于单个词”（Dalrymple 2001: 212）：例如，分析性构成的复合谓词尽管包含多个词位，却贡献一个单一的（复合）论元结构（Mohanan 1994, Butt 1995, Alsina 1996；下文第 4.2.4 节）。因此，有人为该理论提出了替代名称，包括直接称为 Mapping Theory（如 Kibort & Maling 2015）、Functional Mapping Theory（Alsina 1996）和 Linking Theory（Butt et al. 1997）。我们使用“经典 LMT”作为统称，并与使用“LMT”这一名称的大量文献保持一致，但这并不意味着我们否认关于复合谓词的工作的重要性——这些工作表明 LMT 不能只适用于词库。

本节对经典 LMT 的呈现分为两部分：第 4.1 节介绍刻画经典 LMT 的基本形式工具与理论假设；第 4.2 节讨论若干案例研究，展示该理论对某些经验挑战的应用，其中一些挑战要求对该理论作出（微小的）修改。

#tableblock(1, [语法功能的特征分解], table(
  columns: (auto, auto, auto),
  stroke: none,
  inset: (x: 0.55em, y: 0.28em),
  align: center,
  [ ], th[$-r$], th[$+r$],
  th[$-o$], tc[subj], tc[obl#sub[θ]],
  th[$+o$], tc[obj], tc[obj#sub[θ]],
))

#subsec[理论框架]

本节介绍经典 LMT 所使用的理论与形式工具。第 4.1.1 节先引入用二元特征分解语法功能的思想，这是 LMT 映射路径的基础。第 4.1.2 节处理论元到 GF 的初始（无标记）映射问题，这是词汇规则路径所忽略的。最后，第 4.1.3 节讨论经典 LMT 处理论元交替的方式。

#subsubsec[特征分解]

在第 3 节所描述的理论世界中，论元在词库中与 GF 关联。如果这些论元由于某种交替（如被动）而由不同的 GF 实现，原有的指派就必须被覆盖。如前所述，这意味着论元交替涉及非单调的重写规则。经典 LMT 得以避免这一不理想结论的关键创新，是通过把 GF 分组成自然类，从而对论元与 GF 之间的映射作欠规定。每个论元随后可以与这些自然类之一关联，而不是与某个具体 GF 关联，从而约束但并非完全决定其最终实现。而且，由于这些 GF 的分组应当具有自然性，这也回应了针对词汇规则路径“不受约束”的批评：我们不再能把一个 GF 替换为任意其他 GF；相反，一个论元可用的 GF 选择被限制在一个自然类之内。

为实现这种交叉分类，经典 LMT 用两个二值特征 [±r] 和 [±o] 分解 GF（Bresnan & Kanerva 1989: 24–25）。第一个 [±r] 表示 GF 是否在题元上受限制：obj#sub[θ] 和 obl#sub[θ] 受限制；subj 和 obj 不受限制。第二个 [±o] 表示 GF 是否具有宾语性：obj 和 obj#sub[θ] 具有；subj 和 obl#sub[θ] 不具有。这如表 1 所示。现在，语法功能可以用两个特征来描述：subj 是 [−r, −o]，obj 是 [−r, +o]，obl#sub[θ] 是 [+r, −o]，obj#sub[θ] 是 [+r, +o]。#box[#footnote[如果我们按字面理解这种特征分解，那么语法功能就不再是理论中的原始概念，特征才是。Butt (1995: 31) 明确作了这一主张。不过，也可以避免这一结论，保留语法功能在 LFG 中的原始地位，只把这种特征分解视为描述性的，即它交叉分类 GF，但不在形式上分解它们（Butt et al. 1997, Findlay 2016: 298ff.；见下文第 6.2 节）。]] 每个单独特征也可以用来描述一对 GF，如表 1 的两行两列所示。这正是使论元能够与有限自然类 GF 关联的原因：在经典 LMT 中，论元与单个特征联系（具体方式将在下一节探讨），从而与两个 GF 兼容。这比最初的 LFG 路径更宽松——最初论元与具体 GF 联系——但仍然有限：论元交替只能把论元映射到*另一个* GF，而不能映射到任意不同的 GF。

Bresnan & Kanerva (1989: 25) 主张上述特征分解所引出的配对是自然类。这在很大程度上是经典 LMT 解释力的来源，因此值得稍作停留。事实上，这也是经典 LMT 受到一些批评的地方。例如，Alsina (1996) 指出，标准特征分解在两个方向上都失败了：它既描述了一个不自然的类，也未能捕捉一个重要而自然的类。由 [+r] 描述的一对 GF，即 obj#sub[θ] 和 obl#sub[θ]，似乎不构成自然类，因为没有任何论元在这两者之间交替的例子。与此同时，项/直接 GF 与非项/旁格之间的区分具有若干语言学反映（Dalrymple et al. 2019: 15–17），但没有任何单一特征能够挑出项，即 subj、obj 和 obj#sub[θ]，或非项，即 obl#sub[θ]（Alsina 1996: 29, fn. 9）。因此，Alsina (1996: 19–20) 建议一种不同的分解，即根据特征 [±subj] 和 [±obl]。

与此相关，Findlay (2020: 130) 和 Asudeh (2021: 32) 反对 [±o] 的“可疑地循环的”（同上）定义。虽然 [±r] 可能具有什么独立内容相对清楚（在语法功能的语境之外，“在语义上受限制”是有意义的），但 [±o] 可能具有什么独立内容就很不清楚：它把一个 GF 识别为属于或不属于集合 {obj, obj#sub[θ]}，但除了该集合的成员资格之外没有其他属性作为依据。

尽管有这些疑虑，[r] 和 [o] 特征引出的划分仍被普遍使用，即使其解释被重新构想（如 Kibort 2014: 266 把 [+o] 视为挑出补足语与非补足语，把 [−r] 视为挑出核心论元与非核心论元——见第 5 节）。其中最重要的原因归根结底是它们的成功：表 1 中的交叉分类已被证明在描写各类语言中多种论元结构现象时极为有用——我们将在本节后面、尤其是第 4.2 节看到一些例子。

一个潜在的直接问题是，使用两个二值特征使我们能够描述四类分类，而 LFG 的语法功能清单成员超过四个。当然，把 adj 和 xadj 排除在考虑之外没有问题，因为附加语并不直接参与论元结构与映射，按定义不能被谓词选择。#box[#footnote[事实上，有人认为存在所谓“强制性附加语”，鉴于下面这类对比：省略括号中的材料会在动词的预期解读下导致不合语法：\
(i) a. Cat behaves \*(badly).\
b. Lister lives \*(in space).\
c. This book reads \*(well).\
进一步讨论和例证见 Przepiórkowski (2016: 262–263) 及其中参考文献。]] 不过，两个小句 GF comp 和 xcomp，都是论元 GF，也缺席于表 1。事实上，尽管存在一些反对声音（Dalrymple & Lødrup 2000, Lødrup 2012），很多研究者主张通过把它们归并到一个或多个其他补足语 GF（即 obj、obj#sub[θ] 和 obl#sub[θ]）来取消这两个 GF（Zaenen & Engdahl 1994: 197–198, Alsina 1996, Alsina et al. 2005, Forst 2006, Berman 2007, Patejuk & Przepiórkowski 2016, Szűcs 2018）。如果是这样，表 1 中省略 comp 和 xcomp 就不成问题。即使小句 GF 未完全取消，它们与其他补足语 GF 之间的区分似乎仍有可能在映射理论所要求的特异性层面上被中和。因此，我们可以继续假定表 1 中的四个 GF 是唯一与映射相关的 GF。

除了划分 GF，[r] 和 [o] 特征还可以用来给它们排序。Bresnan & Zaenen (1990: 49) 主张这些特征指示 GF 的有标记性，即拥有更多负值特征的 GF 比拥有更多正值特征的 GF 标记性更低。这引出了称为*标记性层级*（Markedness Hierarchy）的部分排序：

#ex((30))[
  *标记性层级*（The Markedness Hierarchy）：\
  subj > obj, obl#sub[θ] > obj#sub[θ]
]

subj 两个特征都是负值，是最低标记性的 GF，位于层级顶端；obj#sub[θ] 有两个正值，是标记性最高的，位于底端。由于 obj 和 obl#sub[θ] 各有一个负值和一个正值特征，它们位于中间，彼此之间没有排序。#box[#footnote[注意，该层级中 GF 的顺序不同于类型学上动机明确的*功能层级*（Functional Hierarchy），Dalrymple et al. (2019: 11) 把它作为 LFG 中的标准（基于 Keenan & Comrie 1977 的可及性层级）：\
(i) 功能层级：subj > obj > obj#sub[θ] (> xcomp, comp) > obl#sub[θ] (> xadj, adj)\
值得注意的是，(i) 中 obj#sub[θ] 的排序高于 obl#sub[θ]，而 (30) 中则相反。]] 这一 GF 层级对于经典 LMT 用来确定论元到 GF 最终映射的原则很重要，我们现在转向这一点。

#subsubsec[论元的初始分类与映射]

正如第 3 节一样，我们假定谓词配备一个论元结构，列出其在句法上可实现的论元。(31) 展示了 *kick* 的一个简单例子：

#ex((31))[
  #ast3("kick", ("Agent", none, none), ("Patient", none, none))
]

尽管经典 LMT 对其在 LFG 架构中的地位或位置仍没有正式共识，这样的清单现在开始被称为 a-结构，仿佛它是一个独立的并行投射架构层级（一些讨论见 Falk 2001b: 97–106）。a-结构中的论元根据其题元角色排序，依照 (10) 引入并在 (32) 重复的题元层级（Bresnan & Kanerva 1989: 23）：

#ex((32))[
  *题元层级*（The Thematic Hierarchy）：\
  Agent > Beneficiary > Recipient/Experiencer \
  > Instrument > Theme/Patient > Location
]

这一排序在经典 LMT 中最重要的功能，就是识别排序最高的论元，我们称之为 #box[$hat(theta)$]。#box[#footnote[它有时也被称为题元主语（thematic subject）或 a-结构主语（a-structure subject），并被等同于逻辑主语的概念。这种“题元上最显著的论元”观念也被表明在映射理论之外发挥作用，例如在确定反身代词的先行语时（Dalrymple 1993, Joshi 1993, Mohanan 1994, Manning & Sag 1999）。]] 这是因为观察到最“显著”的题元角色常常与最“显著”的 GF（即 subj）对齐（Fillmore 1968, Grimshaw 1990, Speas 1990）。我们将在下文看到经典 LMT 如何兑现这一点。

以前论元在词库中与具体 GF 关联，而在经典 LMT 中，它们改为与单个 [±o/r] 特征关联（即与一对 GF 关联）。在 LMT 的早期版本中，如 Bresnan & Kanerva (1989: 25–26) 或 Bresnan & Moshi (1990)，这是通过具体命名的题元角色与特征之间的内在联系实现的，如 (33) 所示，取自 Bresnan & Moshi (1990: 168)：

#ex((33))[
  *内在分类*（Intrinsic classifications）：\
  #grid(columns: (auto, auto, auto), column-gutter: 1.2em, row-gutter: 0.28em, align: center,
    [Agent], [Theme/Patient], [Location],
    [[−o]], [[−r]], [[−o]]
  )
]

这是基于关于各题元角色跨语言常见实现的类型学观察：例如，跨语言来看，主题/受事典型地在无限制的 GF 即主语和宾语之间交替，而施事、位置等其他角色则典型地在非宾语功能即主语和旁格之间交替（Bresnan & Kanerva 1989: 26）。哪些角色可以得到这样的内在分类，并没有原则性的限制。

在经典 LMT 后来的工作中，这种开放性被拒绝，初始分类原则被缩减为三条（Bresnan & Zaenen 1990: 49；cf. Her 2003, 2013；当代教科书式呈现见 Bresnan et al. 2016: 331），并声称跨语言普遍有效：#box[#footnote[“θ”用来代表任意题元角色，因为这些原则不再指称具体角色。]]

#ex((34))[
  *内在分类（一般）*（Intrinsic classifications, general）：\
  #grid(columns: (auto, auto, auto), column-gutter: 1.2em, row-gutter: 0.28em, align: (left, left, left),
    [patientlike roles:], [secondary patientlike roles:], [other roles:],
    [#box[$theta$]], [#box[$theta$]], [#box[$theta$]],
    [[−r]], [[+o]], [[−o]]
  )
]

虽然这在理论简洁性上是进步，但在明确性上却有代价。例如，Asudeh (2021: 32) 抱怨“patientlike”这一概念“晦涩”，并指出“不清楚满足‘像’受事这一标准的条件是什么”。

不过，让我们假定一个角色是否 patientlike 足够清楚。那么次级 patientlike 角色呢？当动词有一个以上 patientlike 论元时，如双及物动词中，两个中的一个可以是 Dryer (1986) 意义上的“次级”，该论元将标为 [+o]。这类语言称为*非对称宾语语言*（asymmetrical object languages），与允许把多个 patientlike 角色标为 [−r] 的*对称宾语语言*（symmetrical object languages）相对（见 Bresnan & Moshi 1990 与下文第 4.2.3 节）。即使在非对称宾语语言中，两个论元中哪一个算主要或次级也存在变异——事实上，单一语言可以同时允许两种可能性（见下文对英语 *give* 的讨论）。

给定这些基本指派，我们这个简单及物动词 *kick* 的 a-结构将如下：

#ex((35))[
  #ast3("kick", ("Agent", "[−o]", none), ("Patient", "[−r]", none))
]

有一个 patientlike 角色，即受事本身，因此标为 [−r]；另一个角色按 (34) 的第三条“其他”原则标为 [−o]。

为了把这些单个特征解析为完全确定的 GF，经典 LMT 使用两条映射原则：#box[#footnote[我们遵循 Bresnan et al. (2016: 334) 的表述；这些原则最早出现于 Bresnan & Zaenen (1990: 51)。]]

#ex((36))[
  *映射原则*（Mapping Principles）：\
  #grid(columns: (1.4em, 1fr), column-gutter: 0.35em, row-gutter: 0.32em, align: (left, left),
    [a.], [主语角色：],
    [i.], [#box[$hat(theta)$] [−o] 在 a-结构中居于首位时映射到 subj；],
    [], [否则：],
    [ii.], [#box[$theta$] [−r] 映射到 subj。],
    [b.], [其他角色映射到 (30) 的标记性层级上特征上兼容的最低（即标记性最高的）功能。]
  )
]

如前所述，题元上最显著的论元 #box[$hat(theta)$] 与 subj 位置强烈关联；映射原则 (a-i) 捕捉了这一点，要求非 patientlike 的 #box[$hat(theta)$] 尽可能映射到 subj。要求 #box[$hat(theta)$] 在 a-结构中位于最左端，是为了照顾非题元论元的存在，它们可能在映射到 subj 时具有优先权。例如，像 *seem* 这样的提升动词的 a-结构如 (37) 所示（Zaenen & Engdahl 1994: 200）：

#ex((37))[
  #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.45em, row-gutter: 0.28em, align: center,
    text(style: "italic")[seem], [\_\_], [⟨], [Proposition], [⟩],
    [], [[−r]], [], [[−o]], []
  )
]

尽管 *seem* 只带一个语义论元（它所嵌入的命题），这个论元不能作主语，动词反而带一个非题元的虚代词主语：#box[#footnote[当然，还有“提升”意义上的替代形式 *Kira seemed to smile*。关于 LFG 对提升的处理，见 Zaenen & Engdahl (1994) 和 Dalrymple et al. (2019: ch. 15)。]]

#ex((38))[
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, align: (left, left),
    [a.], [\* That Kira smiled seemed.],
    [b.], [It seemed that Kira smiled.]
  )
]

因此，(37) 包含两个论元槽位，尽管其中一个没有语义内容，因而标为 [−r]，因为非题元论元按定义不能在语义上受限制。最高的题元角色 #box[$hat(theta)$] 仍然是命题，它标为 [−o]，但由于它不再是 a-结构中的首位，就不会由映射原则 (a-i) 映射到 subj，从而让虚代词论元可按照原则 (a-ii) 映射到 subj。

除 (36) 中的映射原则外，还有另外两个关于映射的良构条件：*功能—论元双射唯一性*（Function-Argument Biuniqueness）（Bresnan 1980: 112），以及*主语条件*（Subject Condition）（Baker 2006 [1983], Bresnan & Kanerva 1989: 28）：#box[#footnote[我们同样采用 Bresnan et al. (2016: 334) 的具体措辞。]]

#ex((39))[
  *功能—论元双射唯一性*（Function-Argument Biuniqueness）：\
  每个 a-结构角色必须与一个唯一的功能关联，反之亦然。
]

#ex((40))[
  *主语条件*（The Subject Condition）：\
  每个谓词都必须有一个主语。
]

第一个条件确保一个谓词不能选择多个相同的 GF，也确保单个论元不能由同一个谓词的多个 GF 实现。#box[#footnote[其第一部分已经由 f-结构的良构条件“一致性”（Consistency）所排除（Dalrymple et al. 2019: 53–54），该条件源于 f-结构作为函数的性质：f-结构中的每个属性，如 subj 或 obj 这样的 GF，只能有一个值。]] 第二个条件表达了一个假定的语言普遍性：所有谓词都拥有主语——即使它们没有显性表达。这一主张的普遍性一直受到一些怀疑（如见 Bresnan & Kanerva 1989: 28, fn. 37, Bresnan et al. 2016: 334, fn. 9, Kibort 2006 及其中参考文献），因此把它视为一个因语言而异的参数可能更恰当。#box[#footnote[Kibort (2004: 358–359) 改写经典 LMT 的映射原则，使她能完全不用主语条件——详见第 5 节。]]

注意，这些良构条件在早期 LMT 工作（如 Bresnan & Kanerva 1989）中更重要，因为该理论版本不包含像 (36) 这样的显式映射原则。相反，通过一套更丰富的、关于特征内在指派与默认指派的理论，若干映射成为可能，随后由功能—论元双射唯一性和主语条件筛选出唯一解（Bresnan & Kanerva 1989: 28ff.）。从“设定规则更少”的意义上说，这是一个更简单的理论——但它所包含的规则更具体（即按名称指称特定题元角色），整体上因而更不一般。

现在回到像 *kick* 这样简单及物谓词的例子，看看映射原则在实践中如何应用。由于施事在题元层级上高于受事，施事被识别为 #box[$hat(theta)$]；由于这个论元在 a-结构中也居于首位，因此它映射到 subj。剩下的论元，即 [−r] 的受事，则映射到标记性层级上兼容的最低 GF：最低的 [−r] GF 是 obj。这正好给出了主动语态的映射：施事实现在主语位置，受事实现在宾语位置：

#ex((41))[
  #ast3("kick", ("Agent", "[−o]", "subj"), ("Patient", "[−r]", "obj"))
]

其他谓词类型又如何呢？#box[#footnote[本章只考虑动词谓词。本注为有兴趣了解更多名词域内论元结构与映射现象的读者提供一些参考文献。最突出的观念由 Rappaport (2006 [1983]) 提出：由动词派生的名词继承该动词的论元结构，但名词短语内部的映射可能性受到更多限制——例如，subj 和 obj 功能不能用于名词的依存成分（cf. *Luke destroyed the Death Star* 与 *Luke’s destruction of the Death Star*）。这一视角仍占主导——见 e.g. Laczkó (2000, 2003, 2007), Kelling (2003), Chisarik & Payne (2001, 2003)——但也有人主张名词要么没有论元结构，要么在其拥有论元结构时可以不同于相应的动词论元结构（Ramchand 1997, Lowe 2017, Taylor 2023）。Börjars & Lowe (2023) [本卷] 对这些问题提供了有用的当代综述。LFG 中已就名词论元结构及其映射可能性研究过多种语言：见 Saiki (1987) 论日语、Markantonatou (1995) 论现代希腊语、Laczkó (2000, 2003, 2004, 2010) 论匈牙利语、Falk (2001a) 论现代希伯来语、Kelling (2003) 论法语、Sulger (2013) 论印地语—乌尔都语、Lowe (2017) 论梵语及其他早期印度-雅利安语，以及 Taylor (2023) 论古英语。]] 不及物动词应把其唯一论元映射到 subj。这个论元的初始特征赋值将取决于该谓词是非宾格（unaccusative）还是非作格（unergative）（Perlmutter 1978）：由于非宾格动词的唯一论元是 patientlike 的，它被指派 [−r]；而非作格动词则有更像施事的论元，因此被指派 [−o]。不过，在两种情况下这都会导致正确的映射（在简单的主动情形中）：对于非宾格动词 (42)，适用映射原则 (a-ii)；而对于非作格动词 (43)，原则 (a-i) 就足够了。

#ex((42))[
  #ast3("fall", ("Patient", "[−r]", "subj"))
]

#ex((43))[
  #ast3("run", ("Agent", "[−o]", "subj"))
]

像 *give* 这样的双及物动词稍复杂一些。它们的 a-结构中当然有三个论元：

#ex((44))[
  #ast3("give", ("Agent", none, none), ("Beneficiary/Recipient", none, none), ("Theme", none, none))
]

按照通常的初始分类，主题作为 patientlike 论元与 [−r] 联系，而受益者/接受者和施事都得到“其他”的 [−o] 特征。根据映射原则，施事——一个位于 a-结构首位、值为 [−o] 的 #box[$hat(theta)$] 论元——映射到 subj。受益者/接受者映射到最低的 [−o] GF，即 obl#sub[θ]，而主题映射到最低的 [−r] GF，即 obj。这给出了 *give* 的一个正确映射，体现在 *Peter gave a present to Harriet* 这样的句子中。

#ex((45))[
  #ast3("give", ("Agent", "[−o]", "subj"), ("Beneficiary/Recipient", "[−o]", "obl#sub[θ]"), ("Theme", "[−r]", "obj"))
]

当然，双及物动词如 *give* 的论元还有另一种实现方式：与格移位版本，体现在 *Peter gave Harriet a present*。由于这涉及相同的题元角色，在经典 LMT 中不添加进一步规定就无法派生这一交替（Kibort 2008: 314）。看来我们可以选择把受益者/接受者视为 patientlike（cf. Toivonen 2013），此时它由内在分类规则指派 [−r]（Bresnan 2003: 14–15；cf. also Bresnan et al. 2016: 337–340）。现在，英语是一种非对称宾语语言，这意味着它不允许 a-结构中存在两个 [−r] 论元（见第 4.2.3 节），因此（排序较低的）主题必须改为标为 [+o]，作为次级 patientlike 论元，依照 (34)。施事照常得到“其他”的 [−o] 规范，于是我们得到如下 a-结构与 GF 映射：

#ex((46))[
  #ast3("give", ("Agent", "[−o]", "subj"), ("Beneficiary/Recipient", "[−r]", "obj"), ("Theme", "[+o]", "obj#sub[θ]"))
]

这就是 *give* 的双宾语版本：施事照常映射到 subj，然后其他论元映射到兼容的最低 GF，这里受益者/接受者映射到 obj（最低的 [−r] GF），主题映射到 obj#sub[θ]（最低的 [+o] GF）。因此，经典 LMT 可以解释与格移位交替，但最初得规定受益者/接受者可被视为 patientlike，从而在 a-结构中被指派 [−r]。事实上，形态语义交替总体上对经典 LMT 都是成问题的，Kibort (2007, 2014) 试图纠正这一缺陷，我们将在第 5 节更详细地考察。不过目前，我们先考虑经典 LMT 对（形态句法）交替的成熟解释。

#subsubsec[论元交替]

经典 LMT 中论元交替的处理方式，是给论元添加额外的规范——这样信息只会被添加而不会被删除，意味着“即使关系变化的领域也能满足单调性的计算要求”（Bresnan 1990: 650）。

一个常见机制是*抑制*（suppression），示意于 (47)：

#ex((47))[
  #grid(columns: (auto, auto, auto), column-gutter: 1.2em, align: center,
    [#box[$theta$]], [→], [∅]
  )
]

这阻止论元在 f-结构中映射到 GF，并在语义上对该论元作存在量化（不过它确实允许该论元由附加语实现，如英语的 by-短语可以表达被动的施事，因此这种量化只在论元保持未表达时才适用）。抑制局限于无标记论元，即在 a-结构中被预先规定为负值特征的论元（Alsina 1999；相关例子见 Bresnan et al. 2016: 338–340），这一原则称为*抑制的可恢复性*（Recoverability of Suppression）（Bresnan et al. 2016: 333）。

涉及删除的词汇规则可以用抑制重新表述。例如，不及物化不再像 (25) 那样删除 obj，而是抑制一个主题/受事论元：

#ex((48))[
  *不及物化*（Intransitivisation）：\
  #h(1em) Theme/Patient → ∅
]

被动化也不再删除或重写 subj、把 obj 改为 subj（如 (27)），而只涉及单一过程，即抑制最高题元角色：

#ex((49))[
  *被动化*（Passivisation）：\
  #h(1em) #box[$hat(theta)$] → ∅
]

这种被动的简化分析之所以有效，是因为经典 LMT 所假定的总体映射系统。在像 *kick* 这样的标准二元谓词中，最高的施事论元将是 [−o]，而下一个受事论元将是 [−r]。如果施事论元被抑制，映射原则 (a-i) 将不适用，而把 [−r] 论元映射到 subj 的原则 (a-ii) 会介入，正确提升受事论元，无需任何进一步规定：#box[#footnote[按照映射原则的写法，我们觉得论元抑制应当导致矛盾。假定这些原则的意图是陈述性的而非程序性的，那么 (50) 似乎就违反了映射原则 (a-i)，因为并不是一个位于 a-结构首位、值为 [−o] 的 #box[$hat(theta)$] 被映射到了 subj：相反，它根本没有映射到任何东西；不及物化也一样：及物动词中被抑制的主题/受事论元不会被映射到标记性层级上特征上兼容的最低功能，这与原则 (b) 相反。也许抑制是把论元从 a-结构的考虑中完全移除，但那样它就不是单调的了。一种解决方案是给每条映射原则都加上“除非被抑制”的附加说明，但这似乎远不够简洁。]]

#ex((50))[
  #ast3("kicked#sub[passive]", ("Agent", "[−o]", "∅"), ("Patient", "[−r]", "subj"))
]

被动化也能正确适用于双及物动词的两种 a-结构实现。例如，在非移位版本中抑制施事（(51) 重复），会依据映射原则 (a-ii) 把主题提升为 subj，因为它是 [−r] 论元。

#ex((51))[
  #ast3("give", ("Agent", "[−o]", "∅"), ("Beneficiary/Recipient", "[−o]", "obl#sub[θ]"), ("Theme", "[−r]", "subj"))
]

这给出了正确的交替，如 (52) 所示，其中受益者/接受者仍是 obl#sub[θ]（因为这仍是最低标记性的 [−o] GF）：

#ex((52))[
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, align: (left, left),
    [a.], [Peter gave a present to Harriet.],
    [b.], [A present was given to Harriet (by Peter).]
  )
]

另一方面，当在与格移位版本中抑制施事时，受益者/接受者反而被提升，因为它现在是 [−r] 论元，而主题仍是 obj#sub[θ]（因为这仍是最低标记性的 [+o] GF）：

#ex((53))[
  #ast3("give", ("Agent", "[−o]", "∅"), ("Beneficiary/Recipient", "[−r]", "subj"), ("Theme", "[+o]", "obj#sub[θ]"))
]

这同样符合事实：#box[#footnote[对于那些 *\%A present was given Harriet (by Peter)* 合乎语法的方言，当然还需要多说一些。这些英语变体中可能没有启用非对称宾语参数（Bresnan & Moshi 1990）（关于 AOP 见第 4.2.3 节）。]]

#ex((54))[
  [Peter gave Harriet a present.]
]

#ex((55))[
  [Harriet was given a present (by Peter).]
]

注意，由于映射原则 (b) 要求论元映射到层级上兼容的最低 GF，这类双宾语动词的 [+o] 论元在被动中仍是 obj#sub[θ]，而不会例如“提升”为 obj。单从英语数据根本看不出这是正确结果：判断是否为 obj 的通常测试是能否通过被动化提升，但我们不能对被动式再被动化。在 obj 与 obj#sub[θ] 之间没有任何形态标记区分的情况下，没有明显办法判断 (55) 中的 *a present* 承担的是这两个 GF 中的哪一个。

然而，来自其他语言（如班图语系齐切瓦语）的数据支持经典 LMT 的分析。齐切瓦语可以通过应用化（applicativisation）构成双及物动词；当被应用的论元是受益者时，它在 a-结构中被赋予 [−r] 分类，而主题被赋予 [+o]，与英语双宾语构式完全相同，并导致我们上面看到的相同 GF 指派（Alsina & Mchombo 1993: 28）。在这类齐切瓦语应用式结构中，只有 obj（受益者）可以由动词上的宾语标记索引，而 obj#sub[θ]（主题）不能（Bresnan & Moshi 1990; Alsina & Mchombo 1993: 22）：#box[#footnote[被动词索引的宾语 NP 可以省略，此处用括号表示。数字表示名词类别；s = 主语标记；o = 宾语标记；fv = 末尾元音。]]

#ex((56))[
  #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.28em, align: left,
    [a.], [Chi-tsîru], [chi-na-wá-gúl-ir-á], [m-phâtso], [(a-tsíkāna).],
    [], [7-fool], [7s-pst-2o-buy-appl-fv], [9-gift], [2-girls],
    grid.cell(colspan: 5)[(‘The fool bought a gift for them (the girls).’)]
  )
  #grid(columns: (auto, auto, auto, auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.28em, align: left,
    [b.], [\* Chi-tsîru], [chi-na-í-gúl-ir-á], [a-tsíkāna], [(m-phâtso).], [],
    [], [7-fool], [7s-pst-9o-buy-appl-fv], [2-girls], [9-gift], []
  )
]

现在，给定 a-结构指派，我们也观察到齐切瓦语应用式结构与英语双宾语构式具有相同的被动化模式：受益者 obj 被提升为 subj（Alsina & Mchombo 1993: 29）：

#ex((57))[
  #grid(columns: (auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.28em, align: left,
    [Atsíkāna], [a-na-phík-ír-idw-á], [nyêmba.],
    [2-girls], [2s-pst-cook-appl-pass-fv], [10-beans],
    grid.cell(colspan: 3)[(‘The girls were cooked beans.’)]
  )
]

关键的是，我们现在有一个诊断手段来识别剩余主题论元的 GF：如果它被提升为 obj，就应能与动词上出现的一致宾语标记共存；如果它仍是 obj#sub[θ]，那么宾语标记的使用就不可能。事实上，这一构式中宾语标记的使用不合语法（Alsina & Mchombo 1993: 30）：

#ex((58))[
  #grid(columns: (auto, auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.28em, align: left,
    [\* Atsíkāna], [a-na-zí-phík-ír-idw-á], [(nyêmba).], [],
    [2-girls], [2s-pst-10o-cook-appl-pass-fv], [10-beans], [],
    grid.cell(colspan: 4)[(‘The girls were cooked beans.’)]
  )
]

这种不相容性表明，这里的受益者论元必然仍是 obj#sub[θ] 而非 obj，从而支持了映射原则 (b)：论元与兼容的最低标记性 GF 联系（不过经验图景可能不像这一单一数据点所显示的那么直接：关于其中复杂性的一些讨论见 Kibort 2008）。

除抑制外，论元交替还可能涉及向 a-结构添加新论元，如班图语的应用式（Bresnan & Moshi 1990）或英语的受益构式（Toivonen 2013）。例如，Toivonen (2013: 514) 为英语受益构式给出规则 (60)，它把及物动词变为双及物动词，如 (59) 所示：

#ex((59))[
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, align: (left, left),
    [a.], [I’ll pack some sandwiches.],
    [b.], [I’ll pack the children some sandwiches.]
  )
]

#ex((60))[
  *英语受益构式*（English benefactive）：\
  #grid(columns: (auto, auto, auto, auto, auto, auto), column-gutter: 0.5em, row-gutter: 0.28em, align: center,
    [⟨], [#box[$hat(theta)$]], [Beneficiary/Recipient], [∅], [Theme], [⟩],
    [], [[−o]], [[−r]], [], [[+o]], []
  )
]

注意这里 ∅ 符号的用法与上文不同，上文它表示论元抑制。这里它捕捉的事实是：受益者/接受者被添加到一个原本只包含主题和 #box[$hat(theta)$] 的 a-结构中，无论 #box[$hat(theta)$] 扮演什么角色；也就是说，(60) 在原先没有论元的位置添加了受益者/接受者。

除了添加或抑制论元，交替还可以涉及约束论元的映射可能性。例如，方位倒装中发生的就是这种情况。齐切瓦语的相关例子在 (61) 中重复：

#ex((61))[
  #grid(columns: (auto, auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.28em, align: left,
    [a.], [Chi-tsîme], [chi-li], [ku-mu-dzi.],
    [], [7-well], [7-be], [17-3-village],
    grid.cell(colspan: 4)[(‘The well is in the village.’)],
    [b.], [Ku-mu-dzi], [ku-li], [chi-tsîme.],
    [], [17-3-village], [17-be], [7-well],
    grid.cell(colspan: 4)[(‘In the village is a well.’)]
  )
]

Bresnan & Kanerva (1989: 27) 用如下方式分析相关过程：

#ex((62))[
  *方位倒装*（Locative inversion）：\
  #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.5em, row-gutter: 0.28em, align: center,
    [⟨], [Theme], […], [Location], [⟩],
    [], [[−r]], [], [], []
  )
]

也就是说，当位置与主题出现在同一个 a-结构中时，除了给位置指派其内在特征外，再附加 [−r] 规范。让我们看看这如何产生 (61) 中的对比。

在相关意义上，动词 *-li* ‘是/在’ 带一个主题论元和一个位置论元；按照 (34) 的内在规范，patientlike 的主题被指派 [−r]，另一个角色被指派 [−o]。在其他条件相同的情况下，这将给出 (61a) 所例示的映射：主题由映射原则 (a-ii) 映射到 subj，位置映射到 obl#sub[θ]，即最低的 [−o] GF。

#ex((63))[
  #ast3("-li", ("Theme", "[−r]", "subj"), ("Location", "[−o]", "obl#sub[θ]"))
]

然而，一旦应用 (62) 中的附加指派，情况就改变了：

#ex((64))[
  #ast3("-li", ("Theme", "[−r]", "obj"), ("Location", "[−o] [−r]", "subj"))
]

这里，位置论元被完全确定为 subj，这意味着由于功能—论元双射唯一性，主题也不能再映射到 subj。相反，它必须映射到标记性层级上可用的最低 GF，即 obj。这给出了 (61b) 所例示的映射。

本节抽样展示了经典 LMT 中处理论元交替的不同方法。通过抑制、添加或进一步规定论元，该理论能简洁地解释各种不同现象。只要这些简单描写与底层理论相结合能作出正确预测，这也就为后者提供了佐证。当然，寥寥数页远不足以公正对待如此丰富的文献，但我们希望已经说明了关键的技术要点。在下一节，我们将提供更多案例研究，进一步展示经典 LMT 给出优雅而富有启发性的分析之处。
#sec[案例研究与扩展]

经典 LMT 的框架已被表明能为许多棘手的经验问题提供优雅的解决方案，但有时也需要在经验不足或理论缺陷面前扩展或修改该理论。本节讨论若干展示经典 LMT 运作方式的主题。

#subsec[结果谓词]

正如 Simpson (2006 [1983]) 首先观察到的，英语中的结果谓词可以述谓于及物动词的宾语或其相应被动式的主语，如 (65) 所示；也可以述谓于非宾格不及物动词的主语而非非作格动词的主语，如 (66) 所示（例子取自 Bresnan & Zaenen 1990: 46）：

#ex((65))[
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, align: (left, left),
    [a.], [We pounded the metal flat.],
    [b.], [The metal was pounded flat.]
  )
]

#ex((66))[
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, align: (left, left),
    [a.], [The river froze solid.],
    [b.], [\* The dog barked hoarse.]
  )
]

于是问题来了：我们应如何刻画所有且仅有那些可以带上结果谓词的论元？

这一概括不能基于表层语法功能。一方面，上述数据显示主语和宾语都可以带结果谓词。更重要的是，只有某些主语被牵涉进来：(66b) 不合语法；如果 (65a) 想表达“我们把金属敲打到我们自己变扁为止”，它也会不合语法。

鉴于非宾格与非作格谓词之间的对比，我们或许会转而诉诸所讨论论元的题元角色：也许结果谓词可以适用于主题，而不适用于施事？这能解释 (65–66) 的数据，但不幸的是还有其他数据使这样的概括失效。结果谓词也可以应用于非题元论元，如“假反身代词”（fake reflexives），见 (67)，或“非次范畴化宾语”（non-subcategorised objects），它们与主动词没有直接的语义关系，见 (68)（例子取自 Bresnan & Zaenen 1990: 47）：

#ex((67))[
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, align: (left, left),
    [a.], [The dog barked itself hoarse.],
    [b.], [We ran ourselves ragged.]
  )
]

#ex((68))[
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, align: (left, left),
    [a.], [The dog barked us awake.],
    [b.], [We ran the soles right off our shoes.]
  )
]

经典 LMT 的工具为这一描写挑战提供了直接的解决方案：所讨论的论元正是那些在 a-结构中被指派 [−r] 作为初始特征值的论元。对于 (65–66) 中的主题，这来自它们的 patientlike 性质；对于 (67–68) 中的棘手论元，这来自它们的非题元性质（因而按定义在语义上不受限制）。及物动词和非作格动词中更具施事性的主语则按“其他”条件归为 [−o]，这把它们区分开来。

#subsec[原型角色与非宾格性]

另一个领域是 Zaenen (1993) 对荷兰语非宾格性的分析，其中在 a-结构中对论元位置作内在分类被证明比其他概念更有用。不过在考察数据之前，我们先介绍 Zaenen 对内在特征规范化的创新方法。

为了决定一个论元在 a-结构中的初始特征规范应被指派 [−r] 还是 [−o]，我们不必凭印象决定它是否 “patientlike”；Zaenen (1993: 146–154) 提议把 Dowty (1991) 的语义原型角色（proto-role）概念操作化。

Dowty (1991: 571–575) 把语义角色设想为原型：论元可以拥有若干原型施事属性和原型受事属性，其行为取决于两组属性的平衡。这允许一种更模糊的语义角色概念，并避免使用命名角色的一些定义难题。原型施事性与原型受事性由若干词汇蕴含决定，包括意愿性、状态变化和移动，这些蕴含描写参与者与事件之间关系的各个方面（Dowty 1991: 572）：

#ex((69))[
  *原型施事蕴含*（Proto-agent entailments）：\
  #glist(
    [对事件或状态的意愿性参与],
    [感知性（和/或知觉）],
    [导致另一参与者发生事件或状态变化],
    [（相对于另一参与者的位置）移动],
    [独立于动词命名的事件而存在]
  )
]

#ex((70))[
  *原型受事蕴含*（Proto-patient entailments）：\
  #glist(
    [经历状态变化],
    [增量主题#box[#footnote[Dowty (1991: 588) 把增量主题定义为“能够决定句子体貌的 NP〔……〕；只有当该 NP 所指对象的所有部分都受影响（或被造成）时，事件才算‘完成’”。例如，在 *Chrisjen ate a pistachio* 中，只有当开心果的所有（可食）部分都被吃掉后，吃事件才算完成。]]],
    [受另一参与者因果影响],
    [相对于另一参与者的移动保持静止],
    [不独立于事件而存在，或根本不存在]
  )
]

Dowty (1991: 576) 用这些原型属性来决定主语和宾语 GF 向论元的指派（拥有更多原型施事属性的论元成为主语，而拥有更多原型施事属性的论元成为宾语），但 Zaenen (1993: 149) 反而用它们来决定论元在 a-结构中的内在特征规范：拥有更多原型施事属性的论元将归为 [−o]，而拥有更多原型受事属性的论元将归为 [−r]。这因此捕捉了与 (34) 中经典 LMT 内在指派原则相同的一般直觉，即 patientlike 论元是 [−r]，其他论元是 [−o]，但这样做使一个论元要算作 patientlike 必须满足什么标准更加明确。（当然，判断一个论元是否满足原型属性有时也可能相当依赖印象，但许多属性足够明确，至少能提供一个分析抓手。）

当一个论元拥有同等数量的原型施事和原型受事属性（包括零）时，问题就出现了。Dowty (1991: 576) 提议在这种情况下两种映射都可用。Zaenen (1993: 150) 则假定此时论元被指派 [−r]。这有点自利，因为它给了她荷兰语的正确结果（见下文）；但正如她所观察到的，恰恰在这种区分不那么明确的地方语言会发生变异，这似乎并非不合理，因此一定程度的任意性也许是不可避免的。

现在转向 Zaenen (1993) 用这些工具分析的荷兰语数据。荷兰语的不及物动词在复合过去时中根据是非宾格还是非作格而使用不同助动词。非作格动词用 *hebben* ‘have’，非宾格动词用 *zijn* ‘be’：

#ex((71))[
  *非作格动词*（Unergative verbs）：\
  #grid(columns: (auto, auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.28em, align: left,
    [a.], [Hij], [heeft/\*is], [gelopen.],
    [], [he], [has/is], [run],
    grid.cell(colspan: 4)[(‘He has run.’)],
    [b.], [Ze], [heeft/\*is], [getelefoneerd.],
    [], [she], [has/is], [telephoned],
    grid.cell(colspan: 4)[(‘She has telephoned.’)]
  )
]

#ex((72))[
  *非宾格动词*（Unaccusative verbs）：\
  #grid(columns: (auto, auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.28em, align: left,
    [a.], [Ze], [is/\*heeft], [overleden.],
    [], [she], [is/has], [died],
    grid.cell(colspan: 4)[(‘She has died.’)],
    [b.], [Hij], [is/\*heeft], [gevallen.],
    [], [he], [is/has], [fallen],
    grid.cell(colspan: 4)[(‘He has fallen.’)]
  )
]

这也与另一对比相关：过去分词能否用作名词前修饰语。对于非作格的、带 *hebben* 的动词，这不可能；对于非宾格的、带 *zijn* 的动词，则完全可以能产地使用：

#ex((73))[
  #grid(columns: (1.5em, auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.28em, align: left,
    [a.], [\* de], [gelopen/getelefoneerd], [man],
    [], [the], [run/telephoned], [man],
    [b.], [de], [overleden/gevallen], [vrouw],
    [], [the], [deceased/fallen], [woman],
    grid.cell(colspan: 4)[(‘the deceased/fallen woman’)]
  )
]

现在，如果不及物动词是我们在这里只需考虑的动词，那么语义解释或许是可能的。一方面，非宾格动词的唯一论元通常是主题/受事类的。Zaenen (1993: 132–136) 还讨论了区分这两类动词的其他语义标准。然而，一类及物动词（带经历者论元的动词）尽管语义不同，也表现出相同的句法分野。首先，有些在复合过去时中用 *hebben*，有些用 *zijn*：

#ex((74))[
  #grid(columns: (auto, auto, auto, auto, auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.28em, align: left,
    [a.], [Dat], [is/\*heeft], [me], [jarenlang], [goed], [bevallen.],
    [], [that], [is/has], [me], [for.years], [well], [pleased],
    grid.cell(colspan: 7)[(‘That has pleased me well for years.’)],
    [b.], [Hij], [heeft/\*is], [me], [jarenlang], [geïrriteerd.], [],
    [], [he], [has/is], [me], [for.years], [irritated], [],
    grid.cell(colspan: 7)[(‘He has irritated me for years.’)]
  )
]

这种区分再次对应于过去分词作名词前修饰语的差异。当那些带 *zijn* 的动词的过去分词用于名词前时，其中心名词可以理解为相当于其主动语态的主语；而那些带 *hebben* 的动词则不是这样：

#ex((75))[
  #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.28em, align: left,
    [het], [hem], [goed], [bevallen], [boek],
    [the], [him], [well], [pleased], [book],
    grid.cell(colspan: 5)[(‘the book that pleased him well’)]
  )
]

#ex((76))[
  #grid(columns: (auto, auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.28em, align: left,
    [a.], [de], [geïrriteerde], [jongen],
    [], [the], [irritated], [boy],
    grid.cell(colspan: 4)[(‘the irritated boy’)],
    [b.], [\# de], [geïrriteerde], [fouten],
    [], [the], [irritated], [mistakes],
    grid.cell(colspan: 4)[(‘the mistakes that were irritated’，而非 ‘the mistakes that caused irritation’)]
  )
]

但这里语义解释行不通：像 *bevallen* ‘使满意/合适’ 这样的动词的主语不是主题/受事，而是刺激物或类似物。Zaenen (1993: 144) 指出，“如果存在任何语义属性能够区分所考虑的这两类经历者动词，它们也不同于区分两类不及物动词的那些属性”。

事实上，解决方案再次是考察 a-结构中的内在特征指派。在 Zaenen (1993: 149) 看来，像 *bevallen* 这样的动词的主语不具有任何原型施事或原型受事蕴含；在平局情况下，Zaenen (1993: 150) 假定论元被指派 [−r]，因此这些论元被当作 patientlike。现在我们有了对不及物与及物中共同的非宾格/非作格分野的解释。与结果谓词一样，[−r] 论元的存在是重要因素：在内在标为 [−r] 的论元成为主语的动词中，使用助动词 *zijn*（否则动词用 *hebben*），而名词前分词的中心名词对应于 [−r] 论元——这使得这类分词用法对于没有 [−r] 论元的非作格不及物动词完全不可能，并意味着中心名词对应于及物动词的“逻辑宾语”。

#subsec[双宾语构式]

世界各语言在如何处理双及物谓词上存在分歧。对某些语言而言，双及物的两个宾语被同等对待：例如，任何一个都可以通过被动化提升为主语、由动词上的宾语标记标示，等等。如上所述，这类语言称为*对称宾语语言*（symmetrical object languages）。其他语言称为*非对称宾语语言*（asymmetrical object languages），在“主要”宾语与“次级”宾语之间表现出强烈差异，只有其中一个宾语有资格通过被动化提升、由动词上的宾语标记标示，等等。这一区分最初是班图语研究的结果（如 Gary & Keenan 1977, Kisseberth & Abasheikh 1977, Baker 1988），在那里分野尤其清晰：因为这类语言有能产的应用化过程，双及物谓词非常频繁，而且若干语法特征对宾语性敏感。

为说明对称与非对称宾语语言之间的对比，我们考察班图语系的两个语言：基查加语（Kichaga）和齐切瓦语。基查加语是对称宾语语言，因此主动式中动词后的任一论元都可以通过被动化提升为主语（Bresnan & Moshi 1990: 150）：

#ex((77))[
  #text(size: 8.6pt)[
  #grid(columns: (auto, auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.28em, align: left,
    [a.], [N-a̋-ı̋-lyì-í-à], [m̀-kà], [k-élyà],
    [], [foc-1s-prs-eat-appl-fv], [1-wife], [7-food],
    grid.cell(colspan: 4)[(‘He is eating food for/on his wife.’)],
    [b.], [M̀-kà], [n-a̋-ı̋-lyì-í-ò], [k-élyâ],
    [], [1-wife], [foc-1s-prs-eat-appl-pass], [7-food],
    grid.cell(colspan: 4)[(‘The wife is being eaten food for/on.’)],
    grid.cell(colspan: 4)[(i.e. ‘The wife is being benefitted/adversely affected by someone eating food.’)],
    [c.], [K-élyà], [k-ı̋-lyì-í-ò], [m̀-kà],
    [], [7-food], [7s-prs-eat-appl-pass], [1-wife],
    grid.cell(colspan: 4)[(‘The food is being eaten for/on the wife.’)]
  )
  ]
]

齐切瓦语则是非对称宾语语言。这里，主动式中只有紧接动词之后的论元可以在被动中提升为主语（Baker 1988: 248）：

#ex((78))[
  #text(size: 8.6pt)[
  #grid(columns: (auto, auto, auto, auto, auto, auto), column-gutter: 0.5em, row-gutter: 0.28em, align: left,
    [a.], [Kalulu], [a-na-gul-ir-a], [mbidzi], [nsapato.], [],
    [], [hare], [s-pst-buy-appl-asp], [zebras], [shoes], [],
    grid.cell(colspan: 6)[(‘The hare bought shoes for the zebras.’)],
    [b.], [Mbidzi], [zi-na-gul-ir-idw-a], [nsapato], [(ndi kalulu).], [],
    [], [zebras], [s-pst-buy-appl-pass-asp], [shoes], [(by hare)], [],
    grid.cell(colspan: 6)[(‘The zebras were bought shoes (by the hare).’)],
    [c.], [\* Nsapato], [zi-na-gul-ir-idw-a], [mbidzi], [(ndi kalulu).], [],
    [], [shoes], [s-pst-buy-appl-pass-asp], [zebras], [(by hare)], [],
    grid.cell(colspan: 6)[(‘Shoes were bought for the zebras (by the hare).’)]
  )
  ]
]

还有其他若干属性与被动化事实相关（Bresnan & Moshi 1990: 150–153）。例如，在基查加语中，动词后的两个论元中的任一或两者如果由宾语标记编码在动词上，都可以省略；而在齐切瓦语中，只有紧接动词之后的受益者论元可以这样编码/省略；基查加语允许在双及物中作未指定宾语删除（unspecified object deletion）删除受事，齐切瓦语不允许；基查加语允许在任何被应用宾语存在时通过动词上的相互标记来消除受事论元，齐切瓦语则不行；而且所有这些属性可以以不同方式互动。

这些模式在经典 LMT 中得到优雅的解释，靠的是*非对称宾语参数*（Asymmetrical Object Parameter, AOP；Alsina & Mchombo 1990, Bresnan & Moshi 1990: 172）。这是一个关于 a-结构的良构约束，作参数化处理，使某些语言适用它（即非对称宾语语言），另一些语言不适用（即对称宾语语言）。

#ex((79))[
  *非对称宾语参数*（Asymmetrical Object Parameter）：\
  $ * " " theta_([−r]) " … " theta_([−r]) $
]

AOP 禁止同一个 a-结构中存在两个内在分类为 [−r] 的论元：当它生效时，次级 patientlike 论元由第 4.1.2 节引入的内在联系原则指派 [+o]；当它不生效时，我们允许多个 patientlike 论元被指派 [−r]。

让我们看看这如何解释 (77) 和 (78) 所示的被动化事实。

齐切瓦语是非对称宾语语言，因此 AOP 生效。于是我们看到的 (78a) 这类应用式动词的 a-结构如下：

#ex((80))[
  #ast3("gulira ‘buy-for’", ("Agent", "[−o]", "subj"), ("Beneficiary", "[−r]", "obj"), ("Theme", "[+o]", "obj#sub[θ]"))
]

正如上面的英语双及物动词一样，我们把受益者解释为 patientlike，因而给它内在特征 [−r]。根据 AOP，第二个 patientlike 论元不能也标为 [−r]，因此改为归为 [+o]。这导致 (80) 中的（正确）映射。

在被动中，当施事被抑制时，只有受益者有资格提升为 subj，因为 [+o] 的主题在特征上不兼容。这解释了 (78b) 与 (78c) 之间的对比。

#ex((81))[
  #ast3("guliridwa ‘buy-for#sub[passive]’", ("Agent", "[−o]", "∅"), ("Beneficiary", "[−r]", "subj"), ("Theme", "[+o]", "obj#sub[θ]"))
]

现在考虑基查加语。由于它是对称宾语语言，我们可以自由忽略 AOP 对拥有两个内在标为 [−r] 论元的禁令。然而，如果我们这样做，在主动式中就会遇到麻烦：

#ex((82))[
  #ast3("lyìíà ‘eat-for’", ("Agent", "[−o]", "subj"), ("Beneficiary", "[−r]", "obj"), ("Patient", "[−r]", "\*"))
]

由于施事将映射到 subj，我们只剩下一个 [−r] GF 要在两个论元之间共享。因此这里基查加语必须采取与齐切瓦语相同的选项，把非受益者论元指派为 [+o]：

#ex((83))[
  #ast3("lyìíà ‘eat-for’", ("Agent", "[−o]", "subj"), ("Beneficiary", "[−r]", "obj"), ("Patient", "[+o]", "obj#sub[θ]"))
]

然而在被动中情况不同。现在施事没有映射到任何 GF，因此仍有两个 [−r] GF 可用。这意味着两个论元不受限制的内在 [−r] 映射是可能的，并且实际上会导致两种可能的最终映射：

#ex((84))[
  #ast3("lyìíò ‘eat-for#sub[passive]’", ("Agent", "[−o]", "∅"), ("Beneficiary", "[−r]", "subj/obj"), ("Patient", "[−r]", "obj/subj"))
]

这正是正确的预测，因为 (77b) 和 (77c) 都合乎语法。

其他属性也可以从是否可能拥有多个 [−r] 论元推出。回想一下，抑制这一论元结构操作局限于无标记论元（拥有负值内在特征的论元）——因此可以推出，例如未指定宾语删除在对称宾语语言中更自由地适用，因为相对于非对称宾语语言，它们可以拥有更多带负值特征的论元。

#subsec[复合谓词]

复合谓词是在句法上充当单小句中心语、但其意义包含多个语义中心语、因而具有复合论元结构的谓词。从最早的日子起，它们就处于 LFG 论元结构与映射理论工作的中心，并一直在文献中引起极大关注（如 Ishikawa 1985, Alsina 1992, 1996, Butt 1995, 2014, Mohanan 1994, Matsumoto 1992, 1996, Andrews & Manning 1999, Lowe 2016, Lovestrand 2020，以及许许多多其他工作；关于 LFG 中复合谓词跨语言工作范围的概述，另见 Dalrymple et al. 2019: 351–352）。#box[#footnote[对于能够处理复合谓词的 LFG 计算语法也有大量工作，尤其聚焦于印地语—乌尔都语：见 Butt et al. (2003, 2012), Butt & King (2007), Bögel et al. (2009), Sulger (2013)。另一条值得强调的研究线索考察复合谓词对句法—语义接口的后果：见 Dalrymple, Hinrichs, et al. (1993), Kaplan & Wedekind (1993), Andrews & Manning (1999), Andrews (2007), Homola & Coler (2013), Lowe (2015)。]] 因此正如人们所预期的，这项工作也带来了对经典 LMT 的各种创新和扩展。本小节讨论其中两点：一是这样一种观念，即一个 a-结构可以嵌入另一个 a-结构之中，并对重叠论元作适当融合；二是这样一种主张，即这种 a-结构组合可以在句法本身中进行，而不必只在词库中进行，从而彻底取消“词汇映射理论”中的“词汇”一面。

第一点可以通过考察齐切瓦语中的使动来看到（Alsina 1992）。含有使动后缀 *-íts* 的动词添加一个额外的致使者论元，它在主动式中作主语，原先的主语被降级，或降为宾语，或降为旁格（Alsina 1992: 518）：

#ex((85))[
  #text(size: 8.8pt)[
  #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.28em, align: left,
    [Nǔngu], [i-na-phík-íts-a], [kadzidzi], [maûngu.], [],
    [9.porcupine], [9s-pst-cook-caus-fv], [1a.owl], [6.pumpkins], [],
    grid.cell(colspan: 5)[(‘The porcupine made the owl cook the pumpkins.’)]
  )
  ]
]

#ex((86))[
  #text(size: 8.8pt)[
  #grid(columns: (auto, auto, auto, auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.28em, align: left,
    [Nǔngu], [i-na-phík-íts-a], [maûngu], [(kwá kádzīdzi).], [], [],
    [9.porcupine], [9s-pst-cook-caus-fv], [6.pumpkins], [(to 1a.owl)], [], [],
    grid.cell(colspan: 6)[(‘The porcupine had the pumpkins cooked by the owl.’)]
  )
  ]
]

现在，我们可能设想这类使动形式有一个简单的 a-结构，包含三个论元位置：致使者、被使者以及原受事（这里是 *maûngu*，‘南瓜’）。相反，Alsina (1992: 521) 提出它们有一个复合论元结构，由把基础动词的 a-结构嵌入使动谓词的 a-结构形成，后者的受事随后与基础谓词的某一个论元合并：

#ex((87))[
  #grid(columns: (auto, auto, auto, auto, auto, auto, auto), column-gutter: 0.5em, row-gutter: 0.28em, align: center,
    [cause ⟨], [Agent], [Patient], [pred ⟨], [… #box[$theta$] …], [⟩], [⟩],
    [], [], [], [（caused event）], [], [], []
  )
]

如果基础谓词有多个论元，这意味着这种论元融合有多种可能性：例如，使动的受事论元可以与 *phīka* ‘煮’ 的施事或受事融合。Alsina (1992: 523–524) 声称，这正是 (85) 与 (86) 两种实现之间的区别。在 (85) 中，使动受事与嵌入动词的施事结合，意味着致使者的目标是让猫头鹰执行煮的动作；因此这个句子——而不是 (86)——可以回答“豪猪对猫头鹰做了什么？”这一问题。在 (86) 中，使动受事与嵌入动词的受事融合，意味着致使者只是想让南瓜被煮，而并不特别关心是不是猫头鹰煮的；因此这个句子——而不是 (85)——可以回答“豪猪对南瓜做了什么？”这一问题。

基础谓词的论元本身是使动语素的受事这一事实有许多效应。例如，虽然动词 *phīka* ‘煮’ 通常允许删除其宾语，但在其使动形式中这不可能，表明在这方面宾语的表现像是使动语素的论元，而不是基础谓词的论元（Alsina 1992: 524–525）：

#ex((88))[
  #grid(columns: (auto, auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.28em, align: left,
    [Kadzīdzi], [a-na-phı̋k-a], [(maûngu).], [],
    [1a.owl], [1s-pst-cook-fv], [6.pumpkins], [],
    grid.cell(colspan: 4)[(‘The owl cooked (the pumpkins).’)]
  )
]

#ex((89))[
  #text(size: 8.6pt)[
  #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.28em, align: left,
    [Nǔngu], [i-na-phík-îts-a], [\*(maûngu)], [(kwá kádzīdzi).], [],
    [9.porcupine], [9s-pst-cook-caus-fv], [6.pumpkins], [(to 1a.owl)], [],
    grid.cell(colspan: 5)[(‘The porcupine had the pumpkins/something cooked (by the owl).’)]
  )
  ]
]

同时，融合后的论元也对其在嵌入谓词中的题元角色敏感——例如，如果它在基础谓词中是施事，就不能被提取（如通过关系化）；如果它是受事，则可以（Alsina 1992: 529–530）。这种混合行为促使人们设想：在这些复合谓词的 a-结构中有两个论元位置被融合。

论元融合的假定也允许用经典 LMT 直接解释齐切瓦语使动的映射可能性。例如，如果假定两个论元融合时只有较高的那个接受内在特征指派，那么 (85) 与 (86) 之间的交替就自然得出：#box[#footnote[我们在这里与 Alsina (1992) 的提议略有分歧——不过只是在细节上，而非精神上——以便与我们前面引入的映射方法协调。]]

#ex((90))[
  #grid(columns: (1.6em, 1fr), column-gutter: 0.4em, align: (left, top),
    [a.], ast3("phikītsa ‘cause to cook’", ("Agent", "[−o]", "subj"), ("Patient", "[−r]", "obj"), ([⟨Agent Patient⟩], "[+o]", "obj#sub[θ]")),
    [b.], ast3("phikītsa ‘cause to cook’", ("Agent", "[−o]", "subj"), ("Patient", "[−r]", "obj"), ([⟨Agent Patient⟩], "[−o]", "obl#sub[θ]"))
  )
]

当使动受事与嵌入施事融合时，嵌入受事作为次级 patientlike 论元标为 [+o]（较高的受事由于在 a-结构中的排序而优先）。当它与嵌入受事融合时，嵌入施事现在得到 [−o] 规范，但由于较高的施事在 a-结构中最左端，它将映射到 subj，让这个较低的施事映射到 obl#sub[θ]。

我们也能看出为什么不及物动词的使动不表现出同样的交替——它们的被使者只能作 obj，绝不能作 obl#sub[θ]：

#ex((91))[
  #text(size: 8.8pt)[
  #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.5em, row-gutter: 0.28em, align: left,
    [Chatsalǐra], [a-ku-nám-íts-á], [(\* kwá)], [mwa̋ina.], [],
    [1.Chatsalira], [1s-prs-lie-caus-fv], [(to)], [1.child], [],
    grid.cell(colspan: 5)[(‘Chatsalira is making the child tell lies.’)]
  )
  ]
]

这自然从论元结构事实推出：由于嵌入谓词只有一个论元，那必然就是与使动受事融合的论元，因此它映射到 obj，而不是 obl#sub[θ]：

#ex((92))[
  #ast3("namǐtsa ‘cause to lie’", ("Agent", "[−o]", "subj"), ("Patient", "[−r]", "obj"), ([⟨Agent⟩], none, none))
]


齐切瓦语通过形态方式构成使动，因此 a-结构组合和论元融合的过程可以被视为发生在词库中。然而，一些复合谓词由多个词组成，因此它们的论元结构必须在句法中而不是词库中构建。Butt (1995) 研究印地语—乌尔都语的准许与体貌构式，Alsina (1996) 研究罗曼语使动，是最早作出这一观察的人。我们将用印地语—乌尔都语数据说明这一现象。

在印地语—乌尔都语中，复合谓词可以由主动词和轻动词组合而成。在所谓的准许复合谓词中，相关的轻动词是 *de* ‘让’，与词汇动词‘给’同形（Butt 1995: 35）。与使动语素一样，轻动词贡献自己的论元，这些论元被添加到主动词的论元之上并与之重叠。例如，在 (93) 中，*saddaf=ko* 同时是轻动词 *diyaa* 的“准许对象”论元和 *banaane* ‘做’ 的“制作者”论元（其他论元只属于一个动词：*anjum=ne* 只是 *diyaa* 的论元——她是给予准许的人——而 *haar* ‘项链’ 只是 *banaane* 的论元——它是被制作的东西）。

#ex((93))[
  #text(size: 8.6pt)[
  #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.28em, align: left,
    [anjum=ne], [saddaf=ko], [haar], [banaa-ne], [di-yaa.],
    [Anjum.f=erg], [Saddaf.f=dat], [necklace.m.nom], [make-inf.obl], [give-perf.m.sg],
    grid.cell(colspan: 5)[(‘Anjum let Saddaf make a necklace.’)]
  )
  ]
]

轻动词与主动词在 c-结构上不必相邻或构成一个成分，因此不能把它们分析为单个形态复杂的词（Butt 1995: 46）：

#ex((94))[
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, align: (left, left),
    [a.], [anjum=ne saddaf=ko haar [banaa-ne di-yaa].],
    [b.], [anjum=ne di-yaa saddaf=ko [haar banaa-ne].],
    [c.], [anjum=ne [haar banaa-ne] saddaf=ko di-yaa.]
  )
]

尽管如此，这些句子不涉及小句嵌入：在一致、照应和控制方面，它们表现为单小句行为（详细证据见 Butt 1995: 36–43）。也就是说，它们有一个平坦的 f-结构，如 (95) 所示：#box[#footnote[这里复合 pred 值如何产生是一个未解问题——怀疑性评述见 Lowe (2016: sec. 2)，技术性解决方案见 Asudeh & Rad (2023: sec. 4)。]]

#ex((95))[
  #fs(
    ("pred", "‘let-make〈subj,obj,objgoal〉’"),
    ("subj", fs(("pred", "‘Anjum’"))),
    ("objgoal", fs(("pred", "‘Saddaf’"))),
    ("obj", fs(("pred", "‘necklace’")))
  )
]

这意味着复合谓词也必须有一个单一的、复合的 a-结构：

#ex((96))[
  #ast3("de ‘let/give’", ("Agent", "[−o]", "subj"), ("Goal", "[+o]", "obj#sub[goal]"), ([banaa ‘make’ ⟨Agent Theme⟩], "[−r]", "obj"))
]

但这个 a-结构不能是词库中任何一个词的属性，因为它结合了两个词的信息，而且轻动词可以自由地与各种谓词组合。更重要的是，复合谓词可以递归嵌入——例如 Butt et al. (2010) 给出了一个涉及四层嵌入的例子：

#ex((97))[
  #text(size: 8.4pt)[
  #grid(columns: (auto, auto, auto, auto, auto, auto, auto, auto), column-gutter: 0.45em, row-gutter: 0.28em, align: left,
    [taaraa-ne], [amu-ko], [(bacce-se)], [haathii], [pinc], [kar-vaa], [le-ne], [dii-yaa.],
    [Tara-erg], [Amu-dat], [child.obl-ins], [elephant.m.sg.nom], [pinch], [do-caus], [take-inf.obl], [give-prf.m.sg],
    grid.cell(colspan: 8)[(‘Tara let Amu have the elephant pinched (by the child) (completely).’)]
  )
  ]
]

这里核心意义是由 *pinc* ‘捏’ 和 *kar* ‘做’ 构成的名词—动词复合谓词。随后它被嵌入一个使动谓词之下，该使动谓词在形态上附着于同一个轻动词。然后我们有一个“完成”轻动词 *le*（词汇意义为‘拿’）。最后，整个复合体被嵌入我们上面见过的准许轻动词 *de* 之下。

这类数据必然引导我们得出的结论是：复合谓词构成是一个能产的句法过程，这意味着我们需要能够在词库之外在线组合 a-结构。至少，这意味着“词汇映射理论”这一名称是用词不当，因为该理论不能只适用于单个词，也必须适用于在句法上构建起来的复合谓词—论元结构。
#sec[Kibort 映射理论：纳入形态语义交替]

我们现在已经看到了经典 LMT 的成功与挑战的一些样例。本节转向 LMT 一个相当不同的观点，即 Kibort 在一系列论文中发展的版本（Kibort 2001, 2007, 2008, 2009, 2013, 2014, Kibort & Maling 2015），它声称在多个方面改进了经典 LMT，尤其是处理形态语义交替的能力。我们将称这一理论为 *Kibort MT*。

如我们在第 4.1.2 节所见，与格移位交替对经典 LMT 构成挑战，因为该理论必须假定两套不同的初始特征指派才能派生两个变体。其他形态语义交替挑战更大。再次考虑 spray/load 交替（Levin 1993: 50–51），如 (98) 所示：

#ex((98))[
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, align: (left, left),
    [a.], [Adam sprayed the paint on the wall.],
    [b.], [Adam sprayed the wall with the paint.]
  )
]

这是形态语义的，因为两个变体的蕴含不同：在每种情况下，对应于 obj 的参与者都完全受影响——即在 (98a) 中油漆被完全用完，而在 (98b) 中墙被完全覆盖。再次，两个变体涉及相同的题元角色，因此基本的经典 LMT a-结构对二者相同：

#ex((99))[
  #ast3("spray", ("Agent", none, none), ("Goal", none, none), ("Theme", none, none))
]

我们会预期主题作为 patientlike 论元被指派 [−r]，其他论元得到默认的 [−o] 指派；这正确产生了 (98a) 中的变体，其中主题表层实现为 obj，目标为 obl#sub[θ]：

#ex((100))[
  #ast3("spray", ("Agent", "[−o]", "subj"), ("Goal", "[−o]", "obl#sub[θ]"), ("Theme", "[−r]", "obj"))
]

然而，产生 (98b) 中的另一个变体要困难得多。与 (98a) 相比，我们需要目标和主题交换 GF：前者现在表层实现为 obj，后者为 obl#sub[θ]。我们可以尝试像对双及物 *give* 那样，说目标论元算作 patientlike：这将允许我们把它归为 [−r]，从而映射到 obj。但现在主题将作为次级 patientlike 论元得到 [+o] 指派，这与 [−o] GF obl#sub[θ] 不兼容。事实上，根据 (34) 的内在指派，patientlike 论元只能归为 [−r] 或 [+o]，而这恰恰与和 obl#sub[θ] 的 [+r, −o] 规范兼容所需相反。

在 Kibort 看来，问题之所以出现，是因为经典 LMT 混淆了句法论元与语义参与者，在论元兼题元角色的清单中同时表示二者。因此，她提议扩展 a-结构与映射理论的领域，不仅包括论元—功能映射（即迄今我们一直视为映射理论领域的内容），也包括论元—参与者映射。#box[#footnote[在 Kibort 的其他作品中，这些被称为“论元到功能/参与者的映射”，但由于这些联系意图是双向的，我们省略介词以尽量减少程序性含义。]] 这在图 1 中说明，它表示波兰语双宾语动词 *dać* ‘给’ 的典型主动语态实现（cf. Kibort 2014: 265）。#box[#footnote[正如 Kibort (2007: 252) 指出的，把论元位置与语义参与者分开实际上可追溯至早期 LFG 工作（如 Bresnan 1982），并且 Grimshaw (1988: 1)、Mohanan (1990)、Ackerman (1991: 12, 1992: 57ff)、Mohanan (1994: 15ff)、Joshi (1993)、Alsina (1996: 37)、Falk (2001b: 105) 和 Ackerman & Moore (2013: 40ff) 等人都曾主张。]]

#figblock(1, [Kibort MT 中的层级分离], [
  #align(center)[
    #canvas(length: 1cm, {
      let lab(x, y, s, size: 7.8pt) = draw.content((x, y), align(center, text(size: size, s)))
      lab(1.25, 2.75, [语义参与者])
      lab(1.25, 1.75, [谓词的论元])
      lab(1.25, 0.75, [语法功能])
      lab(14.25, 2.75, [语义价])
      lab(14.25, 1.75, [词汇价])
      lab(14.25, 0.75, [功能次范畴化])
      let xs = (4.4, 7.4, 10.4)
      let top = ([施事], [主题], [接受者])
      let mid = ([arg1], [arg2], [arg3])
      let bot = ([subj], [obj], [obj#sub[θ]])
      for i in range(3) {
        lab(xs.at(i), 2.75, top.at(i), size: 8.2pt)
        lab(xs.at(i), 1.75, mid.at(i), size: 8.2pt)
        lab(xs.at(i), 0.75, bot.at(i), size: 8.2pt)
        draw.line((xs.at(i), 2.52), (xs.at(i), 2.02), stroke: 0.5pt + luma(55))
        draw.line((xs.at(i), 1.52), (xs.at(i), 1.02), stroke: 0.5pt + luma(55))
      }
      lab(3.35, 1.75, [⟨], size: 11pt)
      lab(11.45, 1.75, [⟩], size: 11pt)
    })
  ]
])

在给出 Kibort MT 对 spray/load 难题的解决方案之前，我们先更详细地介绍该理论。

Kibort 保留经典 LMT 的映射特征 [±r] 和 [±o]，但与图 1 所示的句法/语义分离一致，她按照动词依存成分的两个传统分类，用纯句法术语重新解释它们（Kibort 2014: 266）：#box[#footnote[至少还有两位 LFG 语言学家提出了不涉及语义/题元限制的 LMT 特征集：Alsina (1996) 和 Hemmings (2012)。]]

#ex((101))[
  #grid(columns: (auto, 1fr), column-gutter: 0.8em, row-gutter: 0.3em, align: (left, left),
    [[−o]], [非补足语（“外部”论元与旁格论元）],
    [[+o]], [补足语（谓词的“内部论元”）],
    [[−r]], [核心论元（仅主语和宾语）],
    [[+r]], [非核心论元（除主语和宾语外的所有论元）]
  )
]

这些特征与一个普遍可用的词汇价框架中的位置相关联，谓词从中选择论元位置的子集：

#ex((102))[
  #grid(columns: (auto, auto, auto, auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.28em, align: center,
    [⟨], [arg1], [arg2], [arg3], [… arg4 …], [⟩],
    [], [[−o]/[−r]], [[−r]], [[+o]], [[−o]], []
  )
]

(102) 中的排序与特征指派基于标准的 LFG 功能层级，在 (103) 中重复：

#ex((103))[
  *功能层级*（The Functional Hierarchy）：\
  subj > obj > obj#sub[θ] (> xcomp, comp) > obl#sub[θ] (> xadj, adj)。
]

(102) 中的第一个位置，按助记称为 arg1，对应于典型的主语，并与描述 subj 功能的两个特征之一相关联（在非作格谓词中它标为 [−o]，强调其非补足语地位；在非宾格谓词中它标为 [−r]，强调其核心地位）。#box[#footnote[虽然非作格/非宾格区分最初只适用于不及物谓词（Perlmutter 1978），后来的工作已把它扩展到所有价的谓词：讨论见 Kibort (2004: 74–75)，并 cf. 第 4.2.2 节讨论的荷兰语经历者动词，它们表现出与不及物非作格/非宾格相同的句法分野。]] 第二个位置 arg2 对应于典型的直接宾语，标为 [−r]（核心）。下一个位置 arg3 对应于受限宾语（restricted object），标为 [+o]（补足语）。最后，arg4 对应于典型的旁格论元，标为 [−o]（非补足语）。谓词可以从这个框架中选择任意数量的论元，但如所示，它们只能选择一个 arg1 和 arg2，尽管可以选择多个 arg3 和 arg4——这对应于一个谓词只能次范畴化单个 subj 和 obj，而允许多个 obj#sub[θ] 和 obl#sub[θ]，并通过下标区分（如 obj#sub[theme] vs. obj#sub[ben]）。#box[#footnote[虽然这些功能通常按题元角色加下标，但这可以纯粹理解为区分性，没有语义内容：不用 obj#sub[theme] 和 obj#sub[ben]，也可以用其他助记标签，如格名（e.g. obj#sub[acc] vs. obj#sub[dat] 等）或介词名（e.g. obl#sub[to] vs. obl#sub[on] 等），或纯任意的标签如 obj1 和 obj2。因此，保留 GF obj#sub[θ] 和 obl#sub[θ] 并不会削弱 Kibort MT 中 GF 的句法动机特征。]]

到目前为止本章所考虑的映射，对应于 Kibort MT 中的“论元—功能映射”，即论元位置与 GF 的联系。与经典 LMT 一样，Kibort MT 中的论元与一个特征规范相关联，使其与两个不同 GF 兼容，因此映射就在于确定二者中哪一个（如果有的话）将在句法上实现该论元。然而，Kibort MT 与经典 LMT 不同之处在于只有一条映射原则（Kibort 2014: 267；cf. Her 2013）：

#ex((104))[
  *映射原则（Kibort MT）*：\
  有序论元依次映射到标记性层级上最高（即标记性最低）的兼容语法功能。
]

这颠倒了经典 LMT 的映射原则 (b)——后者把论元映射到最低即标记性最高的兼容 GF——这样做就消除了对映射原则 (a) 以及主语条件的需要，我们将看到。这显然在简洁性上是巨大进步，但并非没有代价。

作为示例，再次考虑简单及物（且非作格）动词 *kick*。它有以下 Kibort MT a-结构：

#ex((105))[
  #ast3("kick", ("arg1", "[−o]", none), ("arg2", "[−r]", none))
]

根据映射原则，我们首先把最高的论元 arg1 映射到最高的兼容 GF：这里最高的 [−o] GF 是 subj，所以我们选择它。接下来，arg2 映射到最高的可用 [−r] GF：由于 subj 已被占用，这就是 obj。#box[#footnote[在 Kibort MT 中功能—论元双射唯一性仍然适用，尽管可能不必把它规定为一条独立原则——见注 19。]] 注意，尽管这里以及映射原则本身使用了程序性说法（论元“依次”映射），这一过程意图作陈述性理解。它可以被视为优化两个层级之间的对齐：最高论元是否与最高 GF 连接？这随后可以用各种基于约束的工具来求解，如优选论的工具（Prince & Smolensky 1993, 2004；cf. also Asudeh 2001 把 OT 应用于 LFG 语境下的映射）。

形态句法论元交替干扰默认的论元—功能映射。与经典 LMT 一样，这是以单调方式实现的，即进一步规定论元的映射可能性。然而 Kibort MT 在这方面走得更远，完全避免使用抑制，从而绕过注 22 中提到的问题。例如，Kibort (2001: 170) 把被动化处理为对 arg1 进一步规定 [+r]，在 (106) 中以被动式 *kicked* 说明（cf. 上文 (50)）：

#ex((106))[
  #ast3("kicked#sub[passive]", ("arg1", "[−o] [+r]", "obl#sub[θ]"), ("arg2", "[−r]", "subj"))
]

默认会映射到 subj 的论元反而被完全确定为 obl#sub[θ]，结果，arg2（如果存在）成为 subj。注意这为英语长被动给出了正确结果，其中施事表达为旁格 by-短语；但在短被动中，施事完全没有在语法上表达。Kibort（如 2004: 29）把这类旁格称为“可选”（optional），但不清楚是什么决定了这一点——例如，不可能 obl#sub[θ] 总是可选的，因为肯定存在强制性旁格的情形，如 *I gave the book \*(to my friend)*。

一般来说，形态句法操作被假定为通过添加额外的正值规范使论元变得更有标记：

#ex((107))[
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, row-gutter: 0.3em, align: (left, left),
    [a.], [给 [−o] 论元添加 [+r] 规范（如被动化）],
    [b.], [给 [+o] 论元添加 [+r] 规范（如次级宾语保留——Kibort 2007: 268）],
    [c.], [给 [−r] 论元添加 [+o] 规范（如方位倒装——Kibort 2004: 364–367）]
  )
]

关于 Kibort MT 中论元—功能映射，有一点需要注意：经典 LMT 的主语条件缺席了。其动机是，真正无主语的谓词在世界各语言中相当常见（讨论见 Kibort 2006 和 Lowe et al. 2021）。例如，波兰语不及物动词可以被被动化，产生无主语句子（Kibort 2006: 304–307）：

#ex((108))[
  #grid(columns: (auto, auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.28em, align: left,
    [Było], [codziennie], [sprzątane], [(przez firmę).],
    [was.3sg.n], [every-day], [clean.part.sg.n], [(by company)],
    grid.cell(colspan: 4)[(‘There was cleaning every day (by a company).’)]
  )
]

这在 Kibort MT 中自然得出，动词将有如下 a-结构，导致第一个也是唯一一个论元映射到 obl#sub[θ] 而非 subj：

#ex((109))[
  #ast3("sprzątać#sub[passive]", ("arg1", "[−o] [+r]", "obl#sub[θ]"))
]

跨语言对主语的强烈偏好由映射原则捕捉：由于论元映射到标记性层级上最高的可用 GF，而 subj 位于该层级顶端，subj 将始终是最受偏好的 GF，意味着通常会有东西映射到它。但通过把这一点变成强偏好而非语法原则，Kibort MT 也允许在标记性环境中出现无主语谓词——如不及物动词的被动化。

然而，这一选择的一个负面副作用是，Kibort MT 显然对双宾语动词的被动作出了错误预测。如第 4.1.3 节所述，当双宾语动词被被动化、主要宾语被提升为 subj 时，次级宾语显然没有被提升为主要宾语——但这恰恰是 Kibort MT 预测会发生的情况，因为次级宾语论元值为 [+o] 的 arg3 与 obj 兼容，而 obj 的标记性低于 obj#sub[θ]（不过见 Kibort 2008）。

Kibort MT 处理论元—功能映射的方式提供了与经典 LMT 不同的视角，或许在某些方面代表了进步，尤其是在理论简洁性方面。然而，该理论的真正优势在于论元—参与者映射可以以有趣的方式与论元—功能映射互动。现在回到 spray/load 交替问题。这个意义上的动词 *spray* 将有以下 a-结构与论元—功能映射：

#ex((110))[
  #ast3("spray", ("arg1", "[−o]", "subj"), ("arg2", "[−r]", "obj"), ("arg4", "[−o]", "obl#sub[θ]"))
]

事实上，这些 GF 在两种变体中都是相同的——唯一的区别是哪个参与者映射到哪个 GF。由于 Kibort MT 设定了独立的语义参与者层级，这些参与者与论元位置之间（并因此间接与 GF 之间）的映射可以允许变化。

#ex((111))[
  #grid(columns: (1fr,), row-gutter: 0.28em,
    [a. Adam sprayed the wall with the paint.],
    ast4("spray", ("Agent", "arg1", "[−o]", "subj"), ("Goal", "arg2", "[−r]", "obj"), ("Theme", "arg4", "[−o]", "obl#sub[θ]"))
  )
]

#ex((112))[
  #grid(columns: (1fr,), row-gutter: 0.28em,
    [a. Adam sprayed the paint on the wall.],
    ast4("spray", ("Agent", "arg1", "[−o]", "subj"), ("Theme", "arg2", "[−r]", "obj"), ("Goal", "arg4", "[−o]", "obl#sub[θ]"))
  )
]

虽然对人类读者而言，如果在像 (111b) 和 (112b) 这样的图中用题元角色标签表示重新对齐的参与者，可能更容易追踪，但 Kibort MT 认真对待第 2.1 节提到的对题元角色的批评，因此它们在该理论中不起作用。此外，Kibort (2014) 论证说，Dowty 式原型角色和特征分解尝试都不充分。在缺乏充分且完整的词汇知识表征的情况下，Kibort MT 反而采用一种非常简约的语义参与者表征。在这个系统中，语义参与者用数字标注，这些数字表明它们可以映射到哪些 arg 位置（Kibort 2014: 275ff.）。例如，*spray* 的 a-结构将按如下方式扩充：

#ex((113))[
  #ast4("spray", ("1", "arg1", "[−o]", none), ("24#sub[TH]", "arg2", "[−r]", none), ("24#sub[GO]", "arg4", "[−o]", none))
]

第一个语义参与者标为 1，因为它只能与 arg1 位置联系；但另外两个标为 24，因为它们可以与 arg2 或 arg4 位置联系。语义参与者上的下标纯粹用于区分，以区分两个标签相同的参与者，没有语义内容。

论元—参与者映射除了说明标为 n 的参与者可以与论元 arg n 联系之外，没有其他原则；标签包含多个数字的论元，如 (113) 中的主题和目标，被假定带有多个标签，即 (113) 中的主题和目标各自同时具有标签 2 和标签 4。在多种映射可能的情况下，Kibort MT 预测二者都不比另一个更基本，因为论元—参与者映射中没有编码偏好排序。对于 spray/load 交替而言这当然是对的，因为似乎没有理由假定一个变体派生自另一个，或一个比另一个更基本，尤其是考虑到这种交替在英语中是无标记的（即两个版本中都没有形态或句法标记）。#box[#footnote[也许可以论证其中一个变体在非语言学理由上更基本，例如参照 Figure 和 Ground 等认知概念的相对显著性（Talmy 1978；关于在 LFG 映射理论中实施这些概念，另见 Schätzle 2018），但 Kibort MT 的一个优势是这种举措并非必要，即使它有时可能获得独立动机。]]

因此，Kibort MT 在形态句法（保义）交替与形态语义（改义）交替之间作出了清晰的形式区分：前者影响论元—功能映射，所用技术与经典 LMT 非常相似；后者影响论元—参与者映射，而这通过分离这两个表征层级成为可能。

总之，Kibort MT 提供的映射理论一方面简化、另一方面详述了经典 LMT。它更简单，因为有一个普遍价框架、单一映射原则，并且不提题元角色；但它更复杂，因为它把论元概念与语义参与者分开。然而，这确实提供了直接表示改义的形态语义交替效果的可能性，这在经典 LMT 中并不总是能做到。
#sec[形式问题与近期发展]

除了 Kibort 聚焦于扩展 LMT 的经验覆盖范围之外，当代论元结构与映射理论工作的另一条主线是对形式化问题的兴趣日益增长。本节处理这一方面的三个领域：a-结构的形式地位、映射的本性，以及映射理论与组合语义的整合。

#subsec[a-结构的位置与性质]

在 Kibort MT、经典 LMT 以及更早的工作中，论元结构在语法架构中的位置含糊不清或未被提及。有时它被（隐含地）假定位于 f-结构内部，作为 pred 值的（一部分），否则这个问题就不会被提出。

Butt et al. (1997: 1) 首先正面处理这一形式缺陷，并提出论元结构形成自己的表征层级——a-结构——位于 LFG 投射架构中 c-结构与 f-结构之间：

#ex((114))[
  #grid(columns: (1fr,), row-gutter: 0.28em, align: center,
    [V #h(0.5em) #text(style: "italic")[cut]],
    [#box[$alpha$] ↓],
    fs(("rel", "eat"), ("agent", "[]"), ("theme", "[]")),
    [#box[$lambda$] ↓],
    fs(("pred", "‘eat’"), ("subj", "[]"), ("obj", "[]")),
    [#box[$sigma$] ↓],
    [#grid(columns: (auto, auto, auto), column-gutter: 0.5em, [[ ], [ ], [ ]])],
    [（其中 #box[$phi = lambda compose alpha$]）]
  )
]

（Butt et al. 1997: 1，其例 (1)）

这种定位的动机来自第 4.2.4 节讨论的复合谓词事实。由于复合 a-结构可以对应于简单（单小句）f-结构，而且投射函数作为函数可以多对一但不能一对多，a-结构必须映射到 f-结构，而不是反过来。另一方面，由于复合 a-结构可以从句法中不连续的片段构建，不一定在词库中生成，a-结构必须位于 c-结构之后，以便信息可以从后者传递到前者。

这种定位的一个直接后果是打破了传统的从 c-结构到 f-结构的 φ 映射：它现在是两个函数的复合，即从 c-结构到 a-结构的 α 函数，以及从 a-结构到 f-结构的 λ 函数，即 λ∘α。#box[#footnote[Butt et al. (1997: 1) 把 φ 等同于 α∘λ（而非 λ∘α），但这一定是笔误，因为按照他们的架构，α 必须先于 λ 应用。]] 一些人认为这不可取：例如，Asudeh & Giorgolo (2012) 提议修改架构（稍后讨论），其效果之一是恢复 φ 的原子地位，他们声称这是其提议的一个优点（Asudeh & Giorgolo 2012: 71）——但如果这算优点，我们看不出它除了美学上的优点还能是什么。

与大多数早期路径不同，对 Butt et al. (1997) 而言，a-结构不是简单的论元清单，而是 AVM。这允许更丰富的内部结构：例如，复合谓词有嵌套的 a-结构（Butt et al. 1997: 12）。每个 a-结构包含一个 rel 属性，命名它所编码的语义关系，以及以题元角色名命名、对应于论元位置的属性。关于这些属性的值没有进一步说明，在 Butt et al. (1997) 中它们被表示为空 AVM。然而这些必定是更完整结构的简写，否则在标准的 AVM 集合论解释下，所有“空”AVM 实际上都会是同一个。#box[#footnote[关于类似问题的讨论，这次是关于 s-结构，见 Findlay (2021: 348–353)。]]

Asudeh & Giorgolo (2012) 批评 Butt et al. (1997) 的架构，并提出一种此后颇具影响的替代方案。他们基于带可选宾语的动词（如英语 *eat*）作此批评：

#ex((115))[
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, align: (left, left),
    [a.], [Donatello ate a pizza earlier.],
    [b.], [Donatello ate earlier.]
  )
]

尽管受事论元不需要在句法中表达，它仍然必须出现在 a-结构中，因为它仍是动词所表达的核心关系的一部分（吃事件涉及某物被吃），并且也必须在 s-结构中被表示，因为它在语义上得到解释：*Donatello ate* 的真蕴含 *Donatello ate something* 的真。这给 Butt et al. (1997) 的架构带来一个问题，因为不存在一条穿过投射架构的路径，可以从 a-结构中的受事到达对应的 s-结构，而不经过其 f-结构表示，而它似乎没有 f-结构表示：

#ex((116))[
  #grid(columns: (1fr,), row-gutter: 0.28em, align: center,
    fs(("rel", "eat"), ("agent", "[]"), ("patient", "[]")),
    [#box[$lambda$] ↓ #h(0.5em) #box[$sigma$] ↓],
    fs(("pred", "‘eat’"), ("subj", fs(("pred", "‘Donatello’"))), ("adj", "{[pred ‘earlier’]}"), ("tense", "past")),
    [#box[$sigma$] ↓],
    [#grid(columns: (auto, auto, auto), column-gutter: 0.5em, [[ ], [ ], [ ]])]
  )
]

于是人们可能想当然地在 f-结构中预设一个不发音的 obj 属性来对应受事，但有经验证据反对这一点（Asudeh & Giorgolo 2012: 71）。例如，这个假定的零代词不能作为另一个后续代词的先行语：

#ex((117))[
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, align: (left, left),
    [a.], [Donatello ate a pizza, but it turned out to be Raphael’s.],
    [b.], [\* Donatello ate, but it turned out to be Raphael’s.]
  )
]

因此，我们被迫提出一个新函数，直接从 a-结构投射到 s-结构（即它不只是 σ 与 λ 的复合）；Asudeh & Giorgolo (2012: 70) 称之为 *θ 投射*。(118) 展示了这一新情形。

#ex((118))[
  #grid(columns: (1fr,), row-gutter: 0.28em, align: center,
    fs(("rel", "eat"), ("agent", "[]"), ("patient", "[]")),
    [#box[$lambda$] ↓ #h(0.4em) #box[$sigma$] ↓ #h(0.4em) #box[$theta$] ↓],
    fs(("pred", "‘eat’"), ("subj", fs(("pred", "‘Donatello’"))), ("adj", "{[pred ‘earlier’]}"), ("tense", "past")),
    [#box[$sigma$] ↓ #h(0.4em) #box[$theta$] ↓],
    [#grid(columns: (auto, auto, auto), column-gutter: 0.5em, [[ ], [ ], [ ]])]
  )
]

这一举措给语法增加了形式复杂性（一个全新的投射函数），也增加了不确定性：当 a-结构的某个元素在 f-结构中被表达时，现在有两条路径可以到达其 s-结构——一条经由 σ∘λ，一条直接经由 θ。即便这解决了未表达论元的问题，被迫进入这种局面在形式上也不令人愉快。

Asudeh & Giorgolo (2012) 的解决方案是取消 a-结构作为独立表征层级，代之以一个新的、连通的 s-结构——也就是说，各论元的 s-结构不再与从句的 s-结构相分离（也不彼此分离），而是嵌入其中。这使得这种新的 s-结构概念非常类似于 Butt et al. (1997) 的 a-结构。一个例子如 (119) 所示：

#ex((119))[
  #grid(columns: (auto, auto, auto), column-gutter: 0.7em, align: (center + horizon, center, center + horizon),
    fs(("pred", "‘eat’"), ("subj", fs(("pred", "‘Donatello’"))), ("adj", "{[pred ‘earlier’]}"), ("tense", "past")),
    [#box[$sigma$] →],
    fs(("rel", "eat"), ("arg1", fs(("rel", "Donatello"))), ("arg2", fs(("rel", "var"))))
  )
]

归根结底，把这种新的连通结构称为 s-结构还是 a-结构，是一个相当任意的选择。Asudeh & Giorgolo (2012) 称之为 s-结构，因为他们继续把它用作 Glue 语义意义构造器的线性逻辑组件的一部分；但它与 Butt et al. (1997) 的 a-结构也有很多共同点，即它在内部是有结构/连通的，表达从句的谓词—论元结构。更重要的是，后来的发展试图赋予这种新结构关于时、体、事件结构的额外信息（见 e.g. Lowe 2014, Lovestrand 2018, 2020, Findlay 2021），从而纳入一些也存在于 Butt (1995)“详述的”a-结构中的信息（见下文）。不过，为与其他工作保持一致，我们在这里继续称它们为 s-结构。

这些 s-结构的确切内容仍在研究中，但假定它们至少包含一个 rel 属性以识别所表达的语义关系（cf. Asudeh et al. 2013: 24），并可能包含若干带编号的 arg 属性，如 arg1、arg2，用于该关系的每个论元。Asudeh & Giorgolo (2012) 只对谓词使用 rel，并把论元的 s-结构留作“空”AVM，就像 Butt et al. (1997) 一样。然而，Lovestrand (2018: ch. 8.3) 和 Findlay (2020: 135f.) 把 rel 的存在推广到论元以及谓词的 s-结构，Findlay (2020: 144) 提议用“var”作为未表达/被抑制论元的 rel 值。

使用带编号的 arg 属性而不是 Butt et al. (1997) 的题元角色标签，部分是因为 Asudeh & Giorgolo (2012) 使用一种新戴维森意义语言（Parsons 1990），使题元角色信息直接在语义中表达——即不用 (120a)，而用 (120b) 表达 *eat* 的意义——因此在 s-结构中再编码这一信息就是冗余的。

#ex((120))[
  #grid(columns: (1.5em, auto), column-gutter: 0.5em, align: (left, left),
    [a.], [$lambda x lambda y lambda e. "eat"(e, x, y)$],
    [b.], [$lambda x lambda y lambda e. "eat"(e) and "agent"(e, x) and "theme"(e, y)$]
  )
]

这还有一个额外好处：把题元角色降到意义语言中，而不是让它们成为语法自身元语言的一部分。在那里，它们可以被视为我们所认定的任何语义蕴含集合（à la Dowty 1991）的缩写，具备所需的任意粒度，从而使语法本身摆脱题元角色这一模糊概念。

然而，arg 标签的意义（或无意义）一直存在分歧。它们最初只是作为任意标签，仅仅为了在 s-结构中实现区分性；但 Findlay (2016) 赋予它们意义，把它们等同于 Kibort MT 中带编号的 arg 位置（见第 5 节），作为在新架构中实施该理论的一部分。这一观点已被其他人采纳（如 Asudeh et al. 2014, Lowe 2016, Lovestrand 2018, 2020），但 Findlay (2020) 主张回到原状（status quo ante），即这些标签本身没有意义，并表明可以在避免把 s-结构属性名实体化的同时实现同样的 Kibort MT 实施。

Findlay (2016) 的标题是“没有论元结构的映射理论”，但这在很多方面是对 Asudeh & Giorgolo (2012) 架构提议所激发的研究纲领的错误刻画。这项工作与其说是取消论元结构，不如说更像是 LFG 架构的合理化：我们不再有两个层级——a-结构和信息上相当贫乏的 s-结构——而是有一个兼具二者属性的单一表征层级。#box[#footnote[细心的读者此时可能产生一个架构上的顾虑：前面我们借助复合谓词的事实来论证 Butt et al. (1997) 的架构：复合 a-结构可以对应于简单（单小句）f-结构，因此我们需要前者在投射架构中位于后者之前，以保持投射关系的函数性质。然而在新架构中，表示谓词—论元结构的连通 s-结构位于 f-结构之后，这看起来出了问题。针对这一谜题已提出两种解决方案。Lowe (2016) 在这一新框架中给出了复合谓词的第一个分析，主张它们应被赋予平坦的 s-结构（与通常假定的分层 a-结构相对），而在意义语言中表示其复杂性。这避免了因平坦 f-结构而产生的任何问题，因为不再需要随后投射一个更分层的 s-结构。或者，Lovestrand (2020) 提议最终给复合谓词分层的 f-结构，这意味着复合 s-结构也是可能的，而不会失去 σ 的函数性质。这两种路径都有经验缺陷，但并不比现有的替代路径更差，并且说明了复合谓词表面的单小句性并不迫使我们在投射架构中假定一个先于 f-结构的分层 a-结构。]]

如上所述，一些研究者已经赋予这种新结构关于词汇语义和事件结构的额外信息（如 Lowe 2014, Lovestrand 2018）。但向 a-结构添加这类信息的建议并不新鲜。Butt (1995) 发展了她所谓的*详述的 a-结构*（elaborated a-structure）（Butt 1995: 133），它比经典 LMT 的极简 a-结构包含多得多的结构和语义信息。这种详述的 a-结构基于 Jackendoff (1990) 的词汇概念结构（Lexical Conceptual Structures, LCS），但只包括与联系和语义格标记相关的概念（Butt 1995: 143）。乌尔都语主动词 *de* ‘给’ 的详述 a-结构例子如 (121) 所示：

#ex((121))[
  #grid(columns: (1fr,), row-gutter: 0.28em, align: center,
    [*de* ‘give’],
    [#fs(
      ("CS", "([α], GOPoss([ ], TO[ ]))"),
      ("AFF", "([ ]α, )"),
      ("ASP", "(_ _ _)")
    ) #h(0.2em) #text(size: 7.5pt)[E]]
  )
]

内框是实际的 a-结构，包含三个层级。前两个借自 Jackendoff 的 LCS：题元层（Thematic Tier）和行动层（Action Tier）。前者即题元层，用分解性术语描述动词的词汇意义——这里是某个实体致使（CS）另一个实体的占有（GOPoss）转移到第三个实体（TO）。后者即行动层，描述施动者、受事和受益者角色之间的关系——即那些通常接受结构格的角色。正如 Butt (1995: 137) 所指出的，它也可以被看作编码了 Dowty (1991) 原型角色的类似物。这里标为 α 的论元，即“给予者”（导致占有转移的人），被表示为影响（AFF）其他某物。函数 AFF 的第二个槽位留空，表示这里没有真正的受事或受益者（Butt 把接受者当作简单的目标而非受益者）。AFF 函数还有子类型，提供关于意愿性或自觉选择的信息。

最后一个层级是体貌层（Aspect Tier）。这不是借自 Jackendoff 式 LCS，而是 Butt 的创新。它表示体貌信息：具体而言，一个动词对起始、持续和/或完成是肯定还是否定规定（Butt 1995: 142）。函数 ASP 包含三个槽位，每个性质一个，每个都可以用 ‘1’ 肯定规定、用 ‘0’ 否定规定，或用 ‘\_’ 表示未规定。在 (121) 中，三个槽位都为空，表明该动词对这类体貌信息未作规定。

显然，这种论元结构概念比经典 LMT 使用的有序清单复杂得多，信息也比本节已讨论的两种结构丰富得多。#box[#footnote[事实上，一位审稿人提出，Butt (1995) 所提议的表征层级根本不是论元结构，而是某种“事件结构”或“语义结构”。只要额外信息是处理复合谓词构成等论元结构现象所必需的，并且鉴于这些结构也完成了我们对论元结构所期望的其他一切（例如关于映射见 Butt 1995: ch. 6），就很难理解这一抱怨究竟意欲何为。也许更极简的 a-结构确实足够，但若是如此，那是一个需要经验证明的问题，而不是靠定义命令来决定的。]] Butt 论证这种复杂性是有动机的，因为它能够优雅地解释复合谓词。一方面，详述的 a-结构向语法暴露更多词汇语义内容，从而能够对复合谓词构成施加适当细粒度的约束（例如见 Butt 1995: 147–155）。另一方面，它们增加了分层和结构，而如我们在第 4.2.4 节所见，恰当处理复合谓词需要假定比经典 LMT 标准更分层的 a-结构——至少一个能够递归嵌入的结构。

在 Butt (1995) 的方法中，用于复合谓词的轻动词本身拥有 a-结构，这些 a-结构含有供其他 a-结构使用的论元槽位，标为透明事件（#box[$E_T$]），因为承载它们的轻动词可以“看进”其内部结构。这种可见性允许不同种类的论元融合发生，即嵌入事件的参与者与轻动词所描述事件的参与者被识别为同一（如第 4.2.4 节讨论）。我们在此省略全部细节——更多信息见 Butt (1995: ch. 5)。举例来说，乌尔都语准许轻动词 *de-* ‘让’ 的 a-结构如 (122) 所示（Butt 1995: 156）：

#ex((122))[
  #align(center)[
    #table(
      columns: (auto,),
      stroke: none,
      inset: (x: 0.35em, y: 0.18em),
      table.cell(stroke: (left: 0.65pt + luma(30), right: 0.65pt + luma(30)))[
        #set align(left)
        de- ‘let’ \
        #grid(columns: (auto, auto), column-gutter: 0.1em, align: (left + horizon, right + bottom),
          [
            #table(
              columns: (auto,),
              stroke: none,
              inset: (x: 0.35em, y: 0.14em),
              table.cell(stroke: (left: 0.65pt + luma(30), right: 0.65pt + luma(30)))[
                #grid(columns: (auto, auto), column-gutter: 0.55em, row-gutter: 0.55em,
                  [CS], [$([alpha], "GO"_"Poss"({ }_(E_T), "TO"[ ]))$],
                  [AFF], [$([ ]^alpha, )$],
                  [ASP], [$(\_ \_ \_)$]
                )
              ]
            )
          ],
          [#sub[E]]
        )
      ]
    )
  ]
]

这与 (121) 中的 a-结构非常相似，唯一区别是 GOPoss 的第一个论元被一个透明事件取代（用花括号和下标 #box[$E_T$] 表示）。由这个轻动词表达的“准许”事件被隐喻性地视为一个转移事件，其中被转移的东西是被准许的事件。这解释了为什么两个动词在乌尔都语中共享同一形式，以及嵌入动词如何对复合谓词的整体解释作出贡献。它也允许递归构造嵌入在多个轻动词之下的复合谓词。#box[#footnote[关于复合谓词与 LMT 的其他工作，包括 Butt 自己后来的工作，往往不再使用这些更复杂的 a-结构，而偏向经典 MT 更简单的有序清单表征（如 Alsina 1996, 1997, Butt 2014）。但这导致对谓词融合过程作恰当形式化面临巨大困难：批判性讨论见 Lowe (2016: sec. 2)。]]

一种更当代的扩展 a-结构覆盖范围但不假定 Asudeh & Giorgolo (2012) 架构的方法，是 Schätzle (2018: ch. 6) 的方法。她假定一种丰富多维的 Kibort MT a-结构版本，其中每个论元可以标注各种非标准语义信息，例如它是图形（Figure）还是背景（Ground）（Talmy 1978），以及在 Ramchand (2008) 的初相句法类型学中它属于哪种事件参与者。Schätzle (2018: 202) 声称，这使得对映射和论元交替作出更“语义上现实”的解释成为可能，这一目标也为其他近期工作所共享——见第 6.3 节。

#subsec[作为共同描写的映射]

LFG 中对不同结构层级（如 a-结构与 f-结构）之间关系的处理有两种不同方式：共同描写（co-description）与通过分析来描写（description by analysis）（Kaplan 1995, Dalrymple et al. 2019: 267–270）。在共同描写中，多个结构层级被同时描写——例如 LFG 的带标注短语结构规则同时描写 c-结构和 f-结构。这是 LFG 中最常用的方法。另一种方法“通过分析来描写”则涉及通过检视并分析另一个结构来确定某一结构的描写。它曾被用于早期 LFG 语义分析提议（如 Halvorsen 1983）。Findlay (2021: 344–345) 讨论了通过分析来描写的各种缺点：尤其是，它忽视了层级之间不匹配的可能性，并且未能满足 Pollard & Sag (1994: 13) 为基于约束的语法所提出的“过程中性”（process neutral）要求：通过分析来描写不可避免地给剖析引入方向性，而共同描写则不会。因此共同描写“最直接地捕捉了基于约束的语言分析路径的精神”（Findlay 2021: 344），这或许解释了为什么它在 LFG 分析中占据主导——事实上，虽然通过分析来描写在 LFG 早期语义解释中很突出，但这些路径此后已被采用共同描写的 Glue 语义取代（Dalrymple, Lamping & Saraswat 1993, Dalrymple 1999, Asudeh 2022）。

不过，经典 LMT 非常符合“通过分析来描写”的精神：f-结构中的 GF 指派通过检视 a-结构并用映射原则分析它来决定。这种状况意味着 LFG 关于论元结构与映射的工作与理论主流（共同描写是常态）不同步。Butt et al. (1997: 6) 再次首先处理这一形式问题，把映射视为对 a-结构和 f-结构二者的共同描写。

例如，要说明一个谓词的施事论元表达为其 subj GF，我们可以在其词汇条目中包含如下功能描写片段（其中 ∗ 指带该标注的 c-结构节点，而 ∗̂ 指其母节点）：

#ex((123))[
  $ (hat("∗") alpha "agent")_lambda = (hat("∗") alpha lambda "subj") $
]

表达式 ∗̂α 通过从 c-结构到 a-结构的 α 投射指称词汇项的 a-结构，而表达式 ∗̂αλ 指称词汇项的 f-结构（相当于更熟悉的 ↑）。因此这个约束挑出对应于 a-结构 agent 的 f-结构，并把它与动词 f-结构的 subj 识别为同一。

当然，我们通常不希望把论元只与单个 GF 关联。相反，经典 LMT 把它与描述一对 GF 的特征关联。Butt et al. (1997: 6) 使特征的析取意义明确化：不是把论元与一个特征关联，而是给出像 (123) 这样的映射等式的析取，如 (124) 或 (125)：

#ex((124))[
  agent 与 [−o] 联系：\
  $ (hat("∗") alpha "agent")_lambda = (hat("∗") alpha lambda "subj") or$ \
  $ (hat("∗") alpha "agent")_lambda = (hat("∗") alpha lambda "obl" "agent") $
]

#ex((125))[
  theme 与 [−r] ∨ [+o] 联系：\
  $ (hat("∗") alpha "theme")_lambda = (hat("∗") alpha lambda "subj") or$ \
  $ (hat("∗") alpha "theme")_lambda = (hat("∗") alpha lambda "obj") or$ \
  $ (hat("∗") alpha "theme")_lambda = (hat("∗") alpha lambda "obj" "theme") $
]

Butt et al. (1997: 6) 提出这些内在规范可以是普遍的，如施事的 (124) 和主题的 (125)，也可以按语言逐个参数化，如位置、目标或工具等其他角色的情况。

当然，仅这些规范并不决定最终映射。事实上，Butt et al. (1997: 6) 在这方面提出了与经典 LMT 的重要理论断裂：

#quote(block: true)[
  我们的方法与 LMT 文献最根本的分歧在于，我们不假定 a-结构角色通过一组默认原则确定且唯一地与语法功能相联系。相反，我们提出一组偏好约束，对可用的联系可能性施加排序；最受偏好的那个（或那些）可能性被选中。
]

本质上，他们的方法拒绝经典 LMT 的机械式、规则驱动的方法，而提出存在一个 GF 层级，实现更高排序 GF 的映射更受偏好。他们提出的层级如下：#box[#footnote[Butt et al. (1997: 7) 声称 (126) 的层级可以在经典 [±o/r] 模式中重新表述为对负值特征的偏好：\
(i) a. [−r] > [+r]\
b. [−o] > [+o]\
但 (i)（即他们的 (15)）中的表达式与作者的散文描述不匹配，后者只在 [−r] GF 内部应用 (i-b)。如果我们直接把 (i) 理解为表达两个独立的偏好排序，就得到经典 LMT 的标记性层级（见第 4.1.1 节）：\
(ii) subj > obj, obl#sub[θ] > obj#sub[θ]\
或者，如果我们把 (i-a) 视为优先于 (i-b)，就得到另一种排序，这次是全序：\
(iii) subj > obj > obl#sub[θ] > obj#sub[θ]\
这些排序中哪一个（如果有的话）正确，当然是经验问题。]]

#ex((126))[
  subj > obj > obl#sub[θ], obj#sub[θ]
]

也就是说，subj 高于 obj，obj 又高于 obl#sub[θ] 和 obj#sub[θ]，后二者彼此同级。这意味着对每个论元而言，最好实现为 subj，否则实现为 obj，最后才是 obl#sub[θ] 或 obj#sub[θ]。因此论元将与其兼容的该层级上最高的 GF 联系，给定其内在分类中提供的析取规范。#box[#footnote[正如 Kibort MT 的映射原则（见第 5 节）一样，这颠倒了经典 LMT 偏好层级较低 GF 的映射原则。这意味着 Butt et al. (1997) 的提议与 Kibort MT 共有同一弱点：对双及物动词的被动作出错误预测——见第 4.1.3 节。]] 这给我们一个比经典 LMT 动态得多的系统：没有显式映射原则，论元只是竞争最高的可用 GF。为了向经典 LMT 的映射原则 (a-i) 致意（见第 4.1.2 节），Butt et al. (1997: 6) 确实包含一个偏好，即 subj 与题元层级上最高的可用论元联系，但关键的是这只是一个偏好，因而不是不可违背的。

所选定的最终映射被认为是在实现数量最多、排序最高的 GF 方面，以及在满足任何其他偏好约束（如刚才提到的主语偏好）方面“最优”的（同时不违反功能—论元双射唯一性或主语条件）。Butt et al. (1997: 7) 使用数值系统表达不同 GF 和其他约束的相对权重，但这不是理论的关键组成部分，任何根据一组偏好对不同解决方案排序的适当方法都可以使用——例如，作者推测（第 7 页）该提议可以按照优选论重新表述（Prince & Smolensky 1993, 2004, et seq.）。

作为示例，再次考虑像 *kick* 这样的简单及物动词。对每个论元而言，最受偏好的 GF 是 subj。但每个论元都与 subj 兼容吗？根据 (124) 和 (125) 中的析取，假定主题的内在分类也适用于受事，subj 是两个论元都可能实现的形式。但我们不能把二者都映射到 subj，否则就违反功能—论元双射唯一性，因此必须决定哪一个映射到 subj，哪一个映射到下一个排序最高的兼容 GF。由于按照题元层级，*kick* 的施事论元高于其受事论元，如果我们把施事映射到 subj 而把受事映射到其余位置，主语偏好就会得到满足；反之则不然，因此前者映射更受偏好。与受事内在规范兼容的下一个最高 GF 是 obj，因此我们最终得到正确结果：施事与 subj 联系，受事与 obj 联系。

Butt et al. (1997) 映射方法在理论上最有趣的后果是，某些构式可能有不止一个最优联系。Butt et al. (1997: 8ff.) 论证这实际上刻画了由语义/语用约束（如与格移位）而非形态句法约束（如被动）驱动的交替。#box[#footnote[然而，他们的区分似乎并不完美匹配保义（形态句法）与改义（形态语义）交替之间的区分，因为他们把方位倒装与与格移位归为一类（由多个最优联系的存在来解释）而与被动不同，尽管方位倒装并不比被动更改变意义（两种交替都不影响真值条件语义，只改变其论元的信息结构显著性）。]] 这比经典 LMT 分析更自然地解释了与格移位交替，后者需要两套不同的初始特征指派。在 Butt et al. (1997) 框架中，英语与格移位交替的两种实现都自动可用，因为它们具有等同的偏好排序：

#ex((127))[
  #grid(columns: (auto, auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.28em, align: (left, left, left, left),
    [Garak], [gave], [the datarod], [to Sisko.],
    [subj], [], [obj], [obl#sub[goal]]
  )
]

#ex((128))[
  #grid(columns: (auto, auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.28em, align: (left, left, left, left),
    [Garak], [gave], [Sisko], [the datarod.],
    [subj], [], [obj], [obj#sub[theme]]
  )
]

二者都包含一个 subj（与最高论元联系）和一个 obj；由于 obj#sub[θ] 和 obl#sub[θ] 排序相同，第三个论元的不同实现在两种映射的相对权重方面没有影响。因此两种映射都由语法提供，它们之间的选择必须由其他因素决定，如词汇偏好（例如与格移位变体在拉丁来源的动词中不可能）或语义/语用考量（关于该交替的基于用法/概率的解释，见 Bresnan 2007 和 Bresnan et al. 2007；关于英语双宾语构式相关的特殊意义，见 Goldberg 1995: ch. 6）。

假定 Asudeh & Giorgolo (2012) 架构的工作也利用共同描写来表达映射可能性，不过这里方向改变了：我们是从 f-结构映射到 s-结构，而不是从 a-结构映射到 f-结构。假定 arg1 对应于施事（见第 6.3 节），(123) 的等价形式是 (129)：

#ex((129))[
  $ (arrow.t "subj")_sigma = (arrow.t sigma "arg1") $
]

与 Butt et al. (1997) 一样，特征分解被对 GF 的显式析取取代。Findlay (2016: 299) 使用缩写来描述传统特征所捕捉的（假定的）自然类：

#ex((130))[
  #grid(columns: (auto, auto, auto), column-gutter: 0.7em, row-gutter: 0.25em, align: (left, left, left),
    [a.], [minuso], [≡ {subj | obl#sub[θ]}],
    [b.], [pluso], [≡ {obj | obj#sub[θ]}],
    [c.], [minusr], [≡ {subj | obj}],
    [d.], [plusr], [≡ {obl#sub[θ] | obj#sub[θ]}]
  )
]

这给了我们 (131) 作为 (124) 的等价形式：

#ex((131))[
  $ (arrow.t "minuso")_sigma = (arrow.t sigma "arg1") $
]

事实上，由于论元可能不由任何 GF 实现——例如短被动的施事论元——我们还需要一个描述，说明所讨论的论元在 f-结构中不对应于任何 GF。我们通过陈述从 f-到 s-结构的 σ 映射的逆在应用于该论元时为空来实现这一点，如 (132) 所示：

#ex((132))[
  $ (arrow.t sigma "arg1")_(sigma^(-1)) = emptyset $
]

这表示 s-结构的 arg1 没有 f-结构对应物，即该论元没有在句法上实现。

Findlay (2016: 319, 321) 提议使用模板来缩写这些映射等式并使之更易读：#box[#footnote[关于模板，见 Dalrymple et al. (2004)、Crouch et al. (2011)、Asudeh et al. (2013) 和 Belyaev (2023a: §5.1 [本卷])。]]

#ex((133))[
  $ "Map"(D, A) equiv (arrow.t D)_sigma = (arrow.t sigma A) $
]

#ex((134))[
  $ "NoMap"(A) equiv (arrow.t sigma A)_(sigma^(-1)) = emptyset $
]

第一个 (133) 说明 GF 或 GF 析取 D 映射到 s-结构论元 A，而 (134) 说明 s-结构论元 A 在 f-结构中没有 GF 对应物。#box[#footnote[NoMap 模板的一个问题是，如果论元没有在句法上表达，就没有任何东西确保它在 s-结构中的存在。因此 Findlay (2020: 135–136) 论证，每个论元的引入都必须伴随存在约束。]] 这些模板随后可以组合，因此例如捕捉指派给 arg1 的施事的映射可能性的正确表达式如下：

#ex((135))[
  \{\@Map(minuso, arg1) | \@NoMap(arg1)\}
]

也就是说，要么这个论元映射到两个 minuso GF（subj 或 obl#sub[θ]）之一，要么它根本没有在句法上表达。

使用对 minuso 或 plusr 之类 GF 的析取，而不是假定 [−o] 和 [+r] 之类特征，绕开了把 GF 视为可分解为特征所引发的任何形式问题（如第 4.1.1 节所讨论），并直接表示基于特征的方法最重要的经验主张——GF 可以归入自然类（[±o/r] 分类是否是分组它们的正确方式则是正交问题）。有人反对说，这种析取的使用使该方法比 LMT 的早期版本在某种程度上更任意或动机更弱，因为我们完全可以轻松地在 (130) 中写出另一组析取。这一反对意见在两个重要方面是错位的。首先，它试图把析取方法的任意性与特征分解方法的理论动机相对比。但这只在后者的特征具有独立动机的程度上成立。虽然可以基于这些理由为 [±r] 辩护（可以设想一个独立标准来判断语义受限性），但正如第 4.1.1 节提到的，[±o] 似乎并非如此，它除了识别两个宾语功能 obj 和 obj#sub[θ] 之外没有内容，因此其定义是循环的。鉴于这种情况，我们认为使用明确“任意”的析取机制实际上是相对于经典方法的优势，因为它把任意性摆在明面上，而不是隐藏在理论动机的外衣后面。

第二点，也是重要得多的一点，是这类反对意见混淆了形式系统与理论之间的关键区分。形式系统本身不必对世界中语言里出现哪些 GF 自然分组发表任何意见。相反，形式系统给我们提供工具，对这类事情作出明确主张——而这些主张构成理论。正如 Pollard (1997: 9) 所说，“施加约束的是理论，而不是表达理论的语言”。因此，尽管我们可以在 (130) 中写出不同的析取，但正是通过写出一组表达式而不是另一组，我们作出了理论主张。这一主张可能被证明为真或假，但如果它是假的，我们希望能用同样熟悉的工具表达另一个修正后的假设，而不是因为工具被过度设计以适配某种特定实在观而不得不将其完全丢弃。因此我们再次把这一属性视为析取方法的优势。举例来说，考虑第 4.1.1 节提到的 Alsina (1996: 29, fn. 9) 的反对意见：传统 [±o/r] 特征不能用来描述项（terms）或直接 GF 的自然类，即 subj、obj 和 obj#sub[θ]。他反而提议用 [±subj/obl] 特征作不同分类，其中 [−obl] 描述项（Alsina 1996: 27–30）。在传统观点中，这种方法与经典 LMT 方法根本不可通约：它们代表两种包含不同原始元素的形式系统。但在我们所考虑的观点中，二者都可以用相同的术语表达——比较 (130) 与 (136)——从而凸显它们作为竞争性理论主张而非完全不同的形式方法的地位。

#ex((136))[
  #grid(columns: (auto, auto, auto), column-gutter: 0.7em, row-gutter: 0.25em, align: (left, left, left),
    [a.], [minusSubj], [≡ {obj | obj#sub[θ] | obl#sub[θ]}],
    [b.], [plusSubj], [≡ subj],
    [c.], [minusObl], [≡ {subj | obj | obj#sub[θ]}],
    [d.], [plusObl], [≡ obl#sub[θ]]
  )
]

这些分析中哪一个正确是经验问题，我们一般不应期望形式系统对经验问题作出裁决。相反，我们在使用该形式系统过程中发展的理论，才是我们期望与事实相符的东西。

#subsec[与语义的连接]

在经典 LMT 最具影响的研究进行之时，LFG 中还没有一个可供诉诸的句法—语义接口的规范理论。随着 Glue 语义（Glue）在世纪之交前后被 LFG 主流接受，情况发生了变化。#box[#footnote[虽然 Glue 最早出现于 90 年代初（Dalrymple, Lamping & Saraswat 1993），但在本章前面几节讨论的大部分工作进行时，它尚未在 LFG 共同体中牢固确立。第一个与 LFG 相关的 Glue 工作主要文集是 Dalrymple (1999)，该理论后来出现在 Dalrymple (2001) 手册式的 LFG 呈现中，以及最新的 LFG 参考指南 Dalrymple et al. (2019: ch. 8.5)。由于篇幅原因，我们无法在本章包含 Glue 语义的介绍，但进一步信息见刚引用的文献以及 Asudeh (2022) 和 Asudeh (2023) [本卷]。]] 因此，近期映射理论研究最重要的目标之一，就是把该理论整合进基于 Glue 的句法—语义接口分析中。具体而言，这一研究线索假定 Glue 的资源敏感性概念（Asudeh 2012: ch. 5）涵盖了传统 LFG 的完整性（Completeness）与连贯性（Coherence）原则，因此 f-结构中的 pred 特征不再包含论元清单。也就是说，不用 (137a)，我们用 (137b)：#box[#footnote[使用线性逻辑的资源敏感性来解释完整性与连贯性的想法，可追溯至第一篇 Glue 论文（Dalrymple, Lamping & Saraswat 1993），并再次由 Dalrymple et al. (1999)、Kuhn (2001) 和 Asudeh (2012: 112ff.) 指出，不过直到 Asudeh & Giorgolo (2012) 启动的研究纲领，它才进入更主流的 LFG 工作。把完整性与连贯性视为可还原为语义资源敏感性的一个常被注意到的（潜在）问题是虚代词论元，即不对应语义论元的句法论元。由于按假设它们不作语义贡献，它们不会被语义资源敏感性约束所要求，尽管它们对合语法性是必需的。然而，正如 Asudeh (2012: 113) 指出的，这远非不可克服的问题，并且有若干潜在解决方案（包括拒绝虚代词论元在语义上为空的观点——见 Bolinger 1977）。]]

#ex((137))[
  #grid(columns: (1.5em, auto), column-gutter: 0.5em, align: (left, left),
    [a.], [#fs(("pred", "‘eat〈subj, obj〉’"))],
    [b.], [#fs(("pred", "‘eat’"))]
  )
]

这在论元实现方面创造了更大的灵活性，因为同一个 pred 值可以对应于其论元的不同句法实现。在以前的概念中，每个论元阵列都需要单独的 pred 值（因此需要单独的词汇条目），因为 pred 值不能在句法中被操作（cf. 第 3 节引入并在 Kaplan & Bresnan 1982、Bresnan et al. 2016: sec. 5.2 和 Dalrymple et al. 2019: 329 进一步讨论的直接句法编码原则）。

这一研究线索中的一个典型词汇条目如 (138) 所示：

#ex((138))[
  #grid(columns: (auto, 1fr), column-gutter: 0.9em, row-gutter: 0.28em, align: (left, left),
    [*kick*], [V],
    [], [$(arrow.t "pred") = "‘kick’"$],
    [], [$(arrow.t sigma "rel") = "kick"$],
    [], [$\{"@Map"("minuso", "arg1") | "@NoMap"("arg1")\}$],
    [], [$\{"@Map"("minusr", "arg2") | "@NoMap"("arg2")\}$],
    [], [$lambda x lambda y lambda e. "kick"(e) and "agent"(e, x) and "patient"(e, y) :$],
    [], [$ (arrow.t sigma "arg1") ⊸ (arrow.t sigma "arg2") ⊸ (arrow.t sigma "event") ⊸ arrow.t sigma $]
  )
]

前两行给出 pred 值以及 s-结构中 rel 的值。#box[#footnote[pred 与 rel 在 LFG 中的当前地位尚未确定：pred 的许多（如果不是全部）重要功能已被 Glue 语义接管（Andrews 2008），而 rel 在理论中其实没有实质作用（Lovestrand 2018: 169ff.，尽管见 Lowe 2014）。它们在 (138) 中似乎也表达相同信息，这给语法增加了一定冗余。不过，它们至少有助于区分不同的 f-结构和 s-结构，并使表征更易读。]] 接下来两行给出映射信息，使用上一节解释的技术：论元要么映射到一对 GF 之一，要么不在句法上实现。这对应于 Kibort MT 中的论元—功能映射（见第 5 节）。整合句法—语义接口理论的关键优势在于，我们还能通过最后一行的意义构造器表达相当于 Kibort MT 的论元—参与者映射。这里变量 x 被识别为踢事件的施事，并通过线性逻辑项与 s-结构中的 arg1 连接；类似地，y 被识别为受事，并与 arg2 连接。也就是说，GF 与语义参与者之间的联系——任何映射理论的关键部分——由中间的 s-结构层级中介，这里扮演与 Kibort MT 的词汇价框架相同的角色。与 Kibort MT 一样，这一设置允许参与者重新对齐到论元位置——关于英语受益构式的例子，见 Findlay (2016: 328–332)。

通过把关于映射和关于语义的信息放在一起——在这种方法中它们是同一种对象，即功能描写片段——表达论元交替及其他论元结构操作的语义约束和语义后果就变得容易得多（cf. 也见上文对 Butt 1995 增强 a-结构的讨论）。Asudeh (2021: 32–39) 在他对英语“非施事性动态不及物”的分析中展示了这种方法的潜力，并将其与他所谓的经典 LMT “低分辨率”（low resolution）相对比，后者只能获取非常简朴的语义信息（通常只是论元的题元角色）。

这种“连接起来”的映射方法所开启的一个有前景的研究领域，是把语义和映射信息逐步捆绑成越来越复杂的价模板（如 Asudeh & Giorgolo 2012、Asudeh et al. 2014、Findlay 2020 所用），再结合模板之间的包含层级概念（尤其见 Asudeh et al. 2013: 17–20），可能导向一种纯粹基于丰富结构化和层级化词库的映射理论，沿着 Davis & Koenig (2000) 的路线。这一潜力尚未得到充分探索，不过 Przepiórkowski (2017) 已经指出了方向。

#sec[结论]

论元结构与映射理论现象的新方法，从一开始就处于 LFG 作为独立的语言理论路径得以产生之核心：Bresnan (1980, 1982) 关于论元交替的词汇性质以及把词汇谓词—论元结构与表层句法结构分离所带来的益处的观察，为 LFG 的词汇主义、模块化语法观奠定了基础。词汇映射理论（LMT）的出现帮助约束了论元交替理论，也提供了新的解释工具，这些工具被证实在刻画相当类型学多样的语言中的许多语言现象方面是成功的。近期在理论和形式系统两方面的发展表明，该领域正处于复兴的成熟时机，尽管已经取得了巨大进展，许多重要问题仍未得到回答。本章试图对现状作广泛而阐述性的概述，并略带介绍我们如何走到这里，希望借此汇聚不同理论视角，既能促进资深研究者之间的对话，也能帮助新学者迅速跟上，使二者都能处于最佳位置，为一个仍然充满未开发潜力的领域作出贡献。

#sec[致谢]

我们最衷心地感谢四位匿名审稿人，他们极其详细的意见极大地提高了本章质量。Jamie Findlay 还感谢挪威研究委员会（Research Council of Norway）资助项目 300495“Universal Natural Language Understanding”的财务支持。
#refhead()

#refitem[Ackerman, Farrell. 1991. Locative alternation vs. locative inversion. In Aaron Halpern (ed.), Proceedings of the 9th West Coast Conference on Formal Linguistics, 1–13. Stanford: CSLI Publications.]

#refitem[Ackerman, Farrell. 1992. Complex predicates and morpholexical relatedness: Locative alternation in Hungarian. In Ivan A. Sag & Anna Szabolcsi (eds.), Lexical matters (CSLI Lecture Notes), 55–83. Stanford: CSLI Publications.]

#refitem[Ackerman, Farrell & John Moore. 2001. Proto-properties and grammatical encoding. Stanford: CSLI Publications.]

#refitem[Ackerman, Farrell & John Moore. 2013. Proto-properties in a comprehensive theory of argument realization. In Tracy Holloway King & Valeria de Paiva (eds.), From quirky case to representing space: Papers in honor of Annie Zaenen, 9–20. Stanford: CSLI Publications.]

#refitem[Alsina, Alex. 1992. On the argument structure of causatives. Linguistic Inquiry 23. 517–555.]

#refitem[Alsina, Alex. 1996. The role of argument structure in grammar: Evidence from Romance (CSLI Lecture Notes). Stanford: CSLI Publications.]

#refitem[Alsina, Alex. 1997. Causatives in Bantu and Romance. In Alex Alsina, Joan Bresnan & Peter Sells (eds.), Complex predicates, 203–246. Stanford: CSLI Publications.]

#refitem[Alsina, Alex. 1999. Where’s the mirror principle? The Linguistic Review 16. 1–42. DOI: 10.1515/tlir.1999.16.1.1.]

#refitem[Alsina, Alex. 2001. On the nonsemantic nature of argument structure. Language Sciences 23(4–5). 355–389. DOI: 10.1016/s0388-0001(00)00030-9.]

#refitem[Alsina, Alex & Sam A. Mchombo. 1990. The syntax of applicatives in Chicheŵa: Problems for a theta theoretic asymmetry. Natural Language & Linguistic Theory 8(4). 493–506. DOI: 10.1007/bf00133691.]

#refitem[Alsina, Alex & Sam A. Mchombo. 1993. Object asymmetries and the Chicheŵa applicative construction. In Sam A. Mchombo (ed.), Theoretical aspects of Bantu grammar 1, 17–45. Stanford: CSLI Publications.]

#refitem[Alsina, Alex, K. P. Mohanan & Tara Mohanan. 2005. How to get rid of the comp. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’05 conference, 21–41. Stanford: CSLI Publications.]

#refitem[Andrews, Avery D. 2007. Projections and glue for clause-union complex predicates. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’07 conference, 44–65. Stanford: CSLI Publications.]

#refitem[Andrews, Avery D. 2008. The role of pred in LFG+Glue. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’08 conference, 46–67. Stanford: CSLI Publications.]

#refitem[Andrews, Avery D. & Christopher D. Manning. 1999. Complex predicates and information spreading in LFG. Stanford: CSLI Publications.]

#refitem[Asudeh, Ash. 2001. Linking, optionality, and ambiguity in Marathi. In Peter Sells (ed.), Formal and empirical issues in Optimality Theoretic Syntax, 257–312. Stanford: CSLI Publications.]

#refitem[Asudeh, Ash. 2012. The logic of pronominal resumption (Oxford Studies in Theoretical Linguistics). Oxford: Oxford University Press. DOI: 10.1093/acprof:oso/9780199206421.001.0001.]

#refitem[Asudeh, Ash. 2021. The unrealized and the unheard. In I Wayan Arka, Ash Asudeh & Tracy Holloway King (eds.), Modular design of grammar: Linguistics on the edge, 22–44. Oxford: Oxford University Press. DOI: 10.1093/oso/9780192844842.003.0003.]

#refitem[Asudeh, Ash. 2022. Glue semantics. Annual Review of Linguistics 8. 321–341. DOI: 10.1146/annurev-linguistics-032521-053835.]

#refitem[Asudeh, Ash. 2023. Glue semantics. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 651–697. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185964.]

#refitem[Asudeh, Ash, Mary Dalrymple & Ida Toivonen. 2013. Constructions with Lexical Integrity. Journal of Language Modelling 1(1). 1–54. DOI: 10.15398/jlm.v1i1.56.]

#refitem[Asudeh, Ash & Gianluca Giorgolo. 2012. Flexible composition for optional and derived arguments. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’12 conference, 64–84. Stanford: CSLI Publications.]

#refitem[Asudeh, Ash, Gianluca Giorgolo & Ida Toivonen. 2014. Meaning and valency. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’14 conference, 68–88. Stanford: CSLI Publications.]

#refitem[Asudeh, Ash & Siavash Rafiee Rad. 2023. Persian perception verbs. In Miriam Butt, Jamie Y. Findlay & Ida Toivonen (eds.), Proceedings of the LFG ’23 conference. Konstanz: PubliKon.]

#refitem[Baker, Mark C. 1988. Incorporation: A theory of grammatical function changing. Chicago: University of Chicago Press.]

#refitem[Baker, Mark C. 2006 \[1983\]. Objects, themes and lexical rules in Italian. In Miriam Butt & Tracy Holloway King (eds.), Lexical semantics in LFG, 11–57. Stanford: CSLI Publications. Originally published as Levin, Rappaport & Zaenen (1983: 1–45).]

#refitem[Belyaev, Oleg. 2023a. Core concepts of LFG. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 23–96. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185936.]

#refitem[Belyaev, Oleg. 2023b. Grammatical functions in LFG. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 97–161. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185938.]

#refitem[Berman, Judith. 2007. Functional identification of complement clauses in German and the specification of comp. In Annie Zaenen, Jane Simpson, Tracy Holloway King, Jane Grimshaw, Joan Maling & Chris Manning (eds.), Architectures, rules, and preferences: Variations on themes by Joan W. Bresnan, 69–83. Stanford: CSLI Publications.]

#refitem[Bögel, Tina, Miriam Butt, Annette Hautli & Sebastian Sulger. 2009. Urdu and the modular architecture of ParGram. In Proceedings of the Conference on Language and Technology 2009 (CLT09), 1–7. Lahore: Center for Research in Urdu Language Processing (CRULP).]

#refitem[Bolinger, Dwight. 1977. Meaning and form. London: Longman.]

#refitem[Börjars, Kersti & John J. Lowe. 2023. Noun phrases in LFG. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 523–561. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185958.]

#refitem[Börjars, Kersti, Rachel Nordlinger & Louisa Sadler. 2019. Lexical-Functional Grammar: An introduction. Cambridge, UK: Cambridge University Press. DOI: 10. 1017/9781316756584.]

#refitem[Bresnan, Joan. 1978. A realistic transformational grammar. In Morris Halle, Joan Bresnan & George A. Miller (eds.), Linguistic theory and psychological reality, 1–59. Cambridge, MA: The MIT Press.]

#refitem[Bresnan, Joan. 1980. Polyadicity: Part I of a theory of lexical rules and representations. In Teun Hoekstra, Harry van der Hulst & Michael Moortgat (eds.), Lexical grammar, 97–121. Dordrecht: Foris Publications.]

#refitem[Bresnan, Joan. 1982. The passive in lexical theory. In Joan Bresnan (ed.), The mental representation of grammatical relations, 3–86. Cambridge, MA: The MIT Press.]

#refitem[Bresnan, Joan. 1990. Monotonicity and the theory of relation-changes in LFG. Language Research 26(4). 637–652.]

#refitem[Bresnan, Joan. 1994. Locative inversion and the architecture of Universal Grammar. Language 70(1). 72–131. DOI: 10.2307/416741.]

#refitem[Bresnan, Joan. 2001. Lexical-Functional Syntax. Oxford: Blackwell.]

#refitem[Bresnan, Joan. 2003. Lexical syntax 25 years later: A retrospective and prospective look at the dative alternation in LFG. Handout of paper given at the LFG03 conference, University at Albany, State University of New York. https://web. stanford.edu/~bresnan/slides-lfg03.pdf.]

#refitem[Bresnan, Joan. 2007. Is syntactic knowledge probabilistic? Experiments with the English dative alternation. In Sam Featherston & Wolfgang Sternefeld (eds.), Roots: Linguistics in search of its evidential base (Studies in Generative Grammar), 77–96. Berlin: Mouton de Gruyter.]

#refitem[Bresnan, Joan, Ash Asudeh, Ida Toivonen & Stephen Wechsler. 2016. Lexical- Functional Syntax. 2nd edn. (Blackwell Textbooks in Linguistics 16). Malden, MA: Wiley-Blackwell.]

#refitem[Bresnan, Joan, Anna Cueni, Tatiana Nikitina & R. Harald Baayen. 2007. Predicting the dative alternation. In Gerlof Bouma, Irene Krämer & Joost Zwarts (eds.), Cognitive foundations of interpretation, 69–94. KNAW.]

#refitem[Bresnan, Joan & Jonni M. Kanerva. 1989. Locative inversion in Chicheŵa: A case study of factorization in grammar. Linguistic Inquiry 20(1). 1–50.]

#refitem[Bresnan, Joan & Lioba Moshi. 1990. Object asymmetries in comparative Bantu syntax. Linguistic Inquiry 21. 147–186.]

#refitem[Bresnan, Joan & Annie Zaenen. 1990. Deep unaccusativity in LFG. In Katazyna Dziwirek, Patrick Farrell & Errapel Mejías-Bikandi (eds.), Grammatical relations: A cross-theoretical perspective, 45–57. Stanford: CSLI Publications.]

#refitem[Butt, Miriam. 1995. The structure of complex predicates in Urdu (Dissertations in Linguistics). Stanford: CSLI Publications.]

#refitem[Butt, Miriam. 2006. Theories of case. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9781139164696.]

#refitem[Butt, Miriam. 2014. Control vs. complex predication: Identifying non-finite complements. Natural Language & Linguistic Theory 32. 165–190. DOI: 10.1007/s11049-013-9217-5.]

#refitem[Butt, Miriam, Tina Bögel, Annette Hautli, Sebastian Sulger & Tafseer Ahmed. 2012. Identifying Urdu complex predication via bigram extraction. In Proceedings of the 24th international conference on computational linguistics (coling 12), 409–424. Mumbai, India: The COLING 2012 Organizing Committee. https://aclanthology.org/C12-1026.]

#refitem[Butt, Miriam, Mary Dalrymple & Anette Frank. 1997. An architecture for linking theory in LFG. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’97 conference, 1–16. Stanford: CSLI Publications.]

#refitem[Butt, Miriam & Tracy Holloway King. 2007. Urdu in a parallel grammar development environment. Language Resources and Evaluation 41(2). Special Issue on Asian Language Processing: State of the Art Resources and Processing, 191– 207. DOI: 10.1007/s10579-007-9042-8.]

#refitem[Butt, Miriam, Tracy Holloway King & John T. III Maxwell. 2003. Complex predication via restriction. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’03 conference, 92–104. Stanford: CSLI Publications. http://cslipublications.stanford.edu/LFG/8/pdfs/lfg03buttetal.pdf.]

#refitem[Butt, Miriam, Tracy Holloway King & Gillian Ramchand. 2010. Complex predication: Who made the child pinch the elephant? In Linda Ann Uyechi & Lian-Hee Wee (eds.), Reality exploration and discovery: Pattern interaction in language and life, 231–256. Stanford: CSLI Publications.]

#refitem[Chisarik, Erika & John R. Payne. 2001. Modelling possessor constructions in LFG: English and Hungarian. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’01 conference, 33–46. Stanford: CSLI Publications.]

#refitem[Chisarik, Erika & John R. Payne. 2003. Modelling possessor constructions in LFG: English and Hungarian. In Miriam Butt & Tracy Holloway King (eds.), Nominals: Inside and out, 181–199. Stanford: CSLI Publications.]

#refitem[Clark, Eve V. 1987. The principle of contrast: A constraint on language acquisition. In Brian MacWhinney (ed.), Mechanisms of language acquisitions, 1–33. Lawrence Erlbaum Associates.]

#refitem[Comrie, Bernard. 1974. Causatives and Universal Grammar. Transactions of the Philological Society 73(1). 1–32. DOI: 10.1111/j.1467-968X.1974.tb01155.x.]

#refitem[Comrie, Bernard. 1993. Argument structure. In Joachim Jacobs, Arnim von Stechow, Wolfgang Sternefeld & Theo Vennemann (eds.), Syntax: An international handbook of contemporary research, vol. 1, 903–914. Berlin: Walter de Gruyter.]

#refitem[Crouch, Richard, Mary Dalrymple, Ronald M. Kaplan, Tracy Holloway King, John T. III Maxwell & Paula S. Newman. 2011. XLE Documentation. Xerox Palo Alto Research Center. Palo Alto, CA. https://ling.sprachwiss.uni-konstanz.de/pages/xle/doc/xle\_toc.html.]

#refitem[Cruse, D. Alan. 1986. Lexical semantics. Cambridge University Press.]

#refitem[Dalrymple, Mary. 1993. The syntax of anaphoric binding. Stanford: CSLI Publications.]

#refitem[Dalrymple, Mary (ed.). 1999. Semantics and syntax in Lexical Functional Grammar: The resource logic approach (Language, Speech, and Communication). Cambridge, MA: The MIT Press. DOI: 10.7551/mitpress/6169.001.0001.]

#refitem[Dalrymple, Mary. 2001. Lexical Functional Grammar (Syntax and Semantics 34). New York: Academic Press. DOI: 10.1163/9781849500104.]

#refitem[Dalrymple, Mary, Angie Hinrichs, John Lamping & Vijay Saraswat. 1993. The resource logic of complex predicate interpretation. In Proceedings of ROCLING 1993, 3–21. http://www.aclclp.org.tw/rocling/1993/K01.pdf.]

#refitem[Dalrymple, Mary, Ronald M. Kaplan & Tracy Holloway King. 2004. Linguistic generalizations over descriptions. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’04 conference, 199–208. Stanford: CSLI Publications.]

#refitem[Dalrymple, Mary, Ronald M. Kaplan, John T. III Maxwell & Annie Zaenen (eds.). 1995. Formal issues in Lexical-Functional Grammar. Stanford: CSLI Publications.]

#refitem[Dalrymple, Mary, John Lamping, Fernando Pereira & Vijay Saraswat. 1999. Overview and introduction. In Mary Dalrymple (ed.), Semantics and syntax in Lexical Functional Grammar: The resource logic approach. Cambridge, MA: The MIT Press.]

#refitem[Dalrymple, Mary, John Lamping & Vijay Saraswat. 1993. LFG semantics via constraints. In Proceedings of the 6th conference of the European chapter of the ACL (EACL 1993), 97–105. Association for Computational Linguistics. DOI: 10.3115/ 976744.976757.]

#refitem[Dalrymple, Mary & Helge Lødrup. 2000. The grammatical functions of complement clauses. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’00 conference, 104–121. Stanford: CSLI Publications.]

#refitem[Dalrymple, Mary, John J. Lowe & Louise Mycock. 2019. The Oxford reference guide to Lexical Functional Grammar. Oxford: Oxford University Press. DOI: 10.1093/ oso/9780198733300.001.0001.]

#refitem[Davis, Anthony R. 2011. Thematic roles. In Claudia Maienborn, Klaus von Heusinger & Paul Portner (eds.), Semantics: An international handbook of natural language meaning, vol. 1, 399–420. Berlin: De Gruyter Mouton.]

#refitem[Davis, Anthony R. & Jean-Pierre Koenig. 2000. Linking as constraints on word classes in a hierarchical lexicon. Language 6(1). 59–91. DOI: 10.1353/lan.2000. 0068.]

#refitem[Davis, Anthony R. & Jean-Pierre Koenig. 2021. The nature and role of the lexicon in HPSG. In Stefan Müller, Anne Abeillé, Robert D. Borsley & Jean-Pierre Koenig (eds.), Head-Driven Phrase Structure Grammar: The handbook (Empirically Oriented Theoretical Morphology and Syntax), 125–176. Berlin: Language Science Press. DOI: 10.5281/zenodo.5599824.]

#refitem[Dowty, David R. 1991. Thematic proto-roles and argument selection. Language 67. 547–619. DOI: 10.2307/415037.]

#refitem[Dryer, Matthew S. 1986. Primary objects, secondary objects, and antidative. Language 62(4). 808–845. DOI: 10.2307/415173.]

#refitem[Eckert, Penelope. 2018. Meaning and linguistic variation: The third wave in sociolinguistics. Cambridge University Press. DOI: 10.1017/9781316403242.]

#refitem[Falk, Yehuda N. 2001a. Constituent structure and grammatical functions in the Hebrew action nominal. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’01 conference, 83–103. Stanford: CSLI Publications.]

#refitem[Falk, Yehuda N. 2001b. Lexical-Functional Grammar: An introduction to parallel constraint-based syntax. Stanford: CSLI Publications.]

#refitem[Fillmore, Charles J. 1968. The case for case. In Emmon W. Bach & Robert T. Harms (eds.), Universals in linguistic theory, 1–88. New York: Holt, Rinehart & Winston.]

#refitem[Fillmore, Charles J. 1970. The grammar of hitting and breaking. In Roderick A. Jacobs & Peter S. Rosenbaum (eds.), Readings in English transformational grammar, 120–133. Waltham, MA: Ginn.]

#refitem[Findlay, Jamie Y. 2016. Mapping theory without argument structure. Journal of Language Modelling 4(2). 293–338. DOI: 10.15398/jlm.v4i2.171.]

#refitem[Findlay, Jamie Y. 2020. Mapping Theory and the anatomy of a verbal lexical entry. In Miriam Butt & Ida Toivonen (eds.), Proceedings of the LFG ’20 conference, 127– 147. Stanford: CSLI Publications.]

#refitem[Findlay, Jamie Y. 2021. Meaning in LFG. In I Wayan Arka, Ash Asudeh & Tracy Holloway King (eds.), Modular design of grammar: Linguistics on the edge, 340– 374. Oxford: Oxford University Press. DOI: 10.1093/oso/9780192844842.003.0020.]

#refitem[Forst, Martin. 2006. comp in (parallel) grammar writing. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’06 conference, 222–239. Stanford: CSLI Publications.]

#refitem[Gary, Judith Olmsted & Edward L. Keenan. 1977. On collapsing grammatical relations in universal grammar. In Peter Cole & Jerrold M. Sadock (eds.), Grammatical relations (Syntax and Semantics 8), 83–120. New York: Academic Press.]

#refitem[Gawron, Jean Mark. 1983. Lexical representations and the semantics of complementation. University of California, Berkeley. (Doctoral dissertation).]

#refitem[Goldberg, Adele E. 1995. Constructions: A Construction Grammar approach to argument structure. Chicago: University of Chicago Press.]

#refitem[Goldberg, Adele E. 2019. Explain me this: Creativity, competition, and the partial productivity of constructions. Princeton: Princeton University Press.]

#refitem[Grimshaw, Jane. 1988. Adjuncts and argument structure. Occasional Paper 36.]

#refitem[Grimshaw, Jane. 1990. Argument structure. Cambridge, MA: The MIT Press.]

#refitem[Halvorsen, Per-Kristian. 1983. Semantics for Lexical-Functional Grammar. Linguistic Inquiry 14. 567–615.]

#refitem[Harley, Heidi. 2011. A Minimalist approach to argument structure. In Cedric Boeckx (ed.), The Oxford handbook of linguistic Minimalism, 427–448. Oxford: Oxford University Press. DOI: 10.1093/oxfordhb/9780199549368.013.0019.]

#refitem[Hemmings, Charlotte. 2012. Causatives and applicatives: The case of polysemy in Javanese. London: School of Oriental & African Studies. (M.Sc. thesis).]

#refitem[Her, One-Soon. 2003. Chinese inversion constructions within a simplified LMT. Journal of Chinese Linguistics Monograph Series (19). 1–31.]

#refitem[Her, One-Soon. 2013. Lexical mapping theory revisited. In Tracy Holloway King & Valeria de Paiva (eds.), From quirky case to representing space: Papers in honor of Annie Zaenen, 47–60. Stanford: CSLI Publications.]

#refitem[Homola, Petr & Matt Coler. 2013. Causatives as complex predicates without the restriction operator. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’13 conference, 316–334. Stanford: CSLI Publications.]

#refitem[Ishikawa, Akira. 1985. Complex predicates and lexical operations in Japanese. Stanford: Stanford University. (Doctoral dissertation).]

#refitem[Jackendoff, Ray. 1972. Semantic interpretation in generative grammar. Cambridge, MA: The MIT Press.]

#refitem[Jackendoff, Ray. 1990. Semantic structures. Cambridge, MA: The MIT Press.]

#refitem[Joshi, Smita. 1993. Selection of grammatical and logical functions in Marathi. Stanford: Stanford University. (Doctoral dissertation).]

#refitem[Kaplan, Ronald M. 1989. The formal architecture of Lexical-Functional Grammar. Journal of Information Science and Engineering 5. 305–322. Revised version published as Kaplan (1995).]

#refitem[Kaplan, Ronald M. 1995. The formal architecture of Lexical-Functional Grammar. In Mary Dalrymple, Ronald M. Kaplan, John T. III Maxwell & Annie Zaenen (eds.), Formal issues in Lexical-Functional Grammar, 7–27. Stanford: CSLI Publications. Earlier version published as Kaplan (1989).]

#refitem[Kaplan, Ronald M. & Joan Bresnan. 1982. Lexical-Functional Grammar: A formal system for grammatical representation. In Joan Bresnan (ed.), The mental representation of grammatical relations, 173–281. Cambridge, MA: The MIT Press. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 29–130).]

#refitem[Kaplan, Ronald M. & Paula S. Newman. 1997. Lexical resource reconciliation in the Xerox Linguistic Environment. In Proceedings of the ACL workshop on Computational Environments for Grammar Development and Engineering. Association for Computational Linguistics.]

#refitem[Kaplan, Ronald M. & Jürgen Wedekind. 1993. Restriction and correspondencebased translation. In Proceedings of the 6th conference of the European chapter of the ACL (EACL 1993), 193–202. Association for Computational Linguistics. DOI: 10.3115/976744.976768.]

#refitem[Keenan, Edward L. & Bernard Comrie. 1977. Noun phrase accessibility and universal grammar. Linguistic Inquiry 8(1). 63–99.]

#refitem[Kelling, Carmen. 2003. French psych verbs and derived nouns. In Miriam Butt & Tracy Holloway King (eds.), Nominals inside and out, 151–180. Stanford: CSLI Publications.]

#refitem[Kibort, Anna. 2001. The Polish passive and impersonal in Lexical Mapping Theory. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’01 conference, 163–183. Stanford: CSLI Publications.]

#refitem[Kibort, Anna. 2004. Passive and passive-like constructions in English and Polish. Cambridge, UK: University of Cambridge. (Doctoral dissertation).]

#refitem[Kibort, Anna. 2006. On three different types of subjectlessness and how to model them in LFG. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’06 conference, 289–309. Stanford: CSLI Publications.]

#refitem[Kibort, Anna. 2007. Extending the applicability of Lexical Mapping Theory. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’07 conference, 250–270. Stanford: CSLI Publications.]

#refitem[Kibort, Anna. 2008. On the syntax of ditransitive constructions. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’08 conference, 312–332. Stanford: CSLI Publications.]

#refitem[Kibort, Anna. 2009. Intermediary agents and unexpressed pronouns. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’09 conference, 378– 398. Stanford: CSLI Publications.]

#refitem[Kibort, Anna. 2013. Objects and lexical mapping theory. Presented at the 18th International Lexical Functional Grammar Conference, University of Debrecen. Extended abstract available at https://csli-publications.stanford.edu/LFG/18/abstracts/lfg13abs-kibort.html.]

#refitem[Kibort, Anna. 2014. Mapping out a construction inventory with (Lexical) Mapping Theory. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’14 conference, 262–282. Stanford: CSLI Publications.]

#refitem[Kibort, Anna & Joan Maling. 2015. Modelling the syntactic ambiguity of the active vs. passive impersonal in LFG. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’15 conference, 145–165. Stanford: CSLI Publications.]

#refitem[Kisseberth, Charles W. & M. I. Abasheikh. 1977. The object relationship in Chi- Mwi:ni, a Bantu language. In Peter Cole & Jerrold M. Sadock (eds.), Grammatical relations (Syntax and Semantics 8). New York: Academic Press.]

#refitem[Kuhn, Jonas. 2001. Resource sensitivity in the syntax-semantics interface: Evidence from the German split NP construction. In W. Detmar Meurers & Tibor Kiss (eds.), Constraint-based approaches to Germanic syntax (Studies in Constraint-Based Lexicalism), 177–216. Stanford: CSLI Publications.]

#refitem[Laczkó, Tibor. 2000. Derived nominals, possessors, and lexical mapping theory in Hungarian DPs. In Miriam Butt & Tracy Holloway King (eds.), Argument realization, 189–227. Stanford: CSLI Publications.]

#refitem[Laczkó, Tibor. 2003. On oblique arguments and adjuncts in Hungarian event nominals. In Miriam Butt & Tracy Holloway King (eds.), Nominals: Inside and out, 201–234. Stanford: CSLI Publications.]

#refitem[Laczkó, Tibor. 2004. Grammatical functions, LMT, and control in the Hungarian DP revisited. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’04 conference, 313–333. Stanford: CSLI Publications.]

#refitem[Laczkó, Tibor. 2007. Revisiting possessors in Hungarian DPs: A new perspective. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’07 conference, 343–362. Stanford: CSLI Publications.]

#refitem[Laczkó, Tibor. 2010. A new account of possessors and event nominals in Hungarian. In Artemis Alexiadou & Monika Rathert (eds.), The semantics of nominalizations across languages and frameworks, 81–106. Berlin: Mouton de Gruyter. DOI: 10.1515/9783110226546.83.]

#refitem[Levin, Beth. 1993. English verb classes and alternations. Chicago: University of Chicago Press.]

#refitem[Levin, Beth & Malka Rappaport Hovav. 2005. Argument realization (Research Surveys in Linguistics). Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511610479.]

#refitem[Levin, Lori S. 1986. Operations on lexical forms: Unaccusative rules in Germanic languages. Cambridge, MA: Massachussetts Institute of Technology. (Doctoral dissertation).]

#refitem[Levin, Lori S., Malka Rappaport & Annie Zaenen (eds.). 1983. Papers in Lexical- Functional Grammar. Bloomington, IN: Indiana University Linguistics Club.]

#refitem[Lødrup, Helge. 2012. In search of a nominal comp. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’12 conference, 383–404. Stanford: CSLI Publications.]

#refitem[Lovestrand, Joseph. 2018. Serial verb constructions in Barayin: Typology, description and Lexical Functional Grammar. Oxford: University of Oxford. (D.Phil. Thesis). https://ora.ox.ac.uk/objects/uuid:39406562-02d3-46f5-abf3-180d22225925.]

#refitem[Lovestrand, Joseph. 2020. F-structure and s-structure of Urdu complex predicates. In Miriam Butt & Ida Toivonen (eds.), Proceedings of the LFG ’20 conference, 232–249. Stanford: CSLI Publications.]

#refitem[Lowe, John J. 2014. Gluing meanings and semantic structures. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’14 conference, 387–407. Stanford: CSLI Publications.]

#refitem[Lowe, John J. 2015. Degrees of degrammaticalization: A lexical sharing approach to the English possessive. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’15 conference, 208–228. Stanford: CSLI Publications.]

#refitem[Lowe, John J. 2016. Complex predicates: An LFG+glue analysis. Journal of Language Modelling 3. 413–462. DOI: 10.15398/jlm.v3i2.125.]

#refitem[Lowe, John J. 2017. Transitive nouns and adjectives: Evidence from Early Indo- Aryan. Oxford: Oxford University Press.]

#refitem[Lowe, John J., Adriana Molina-Muñoz & Antonia Ruppel. 2021. Raising and passive in Sanskrit. In Miriam Butt, Jamie Y. Findlay & Ida Toivonen (eds.), Proceedings of the LFG ’21 conference, 243–263. https://csli-publications.stanford. edu/LFG/LFG-2021/lfg2021-lmr.pdf.]

#refitem[Manning, Christopher D. & Ivan A. Sag. 1999. Dissociations between argument structure and grammatical relations. In Gert Webelhuth, Jean-Pierre Koenig & Andreas Kathol (eds.), Lexical and constructional aspects of linguistic explanation, 63–77. Stanford: Stanford University Press.]

#refitem[Markantonatou, Stella. 1995. Modern Greek deverbal nominals: An LMT approach. Journal of Linguistics 31(2). 55–58. DOI: 10.1017/s0022226700015619.]

#refitem[Matsumoto, Yo. 1992. On the wordhood of complex predicates in Japanese. Stanford: Stanford University. (Doctoral dissertation).]

#refitem[Matsumoto, Yo. 1996. Complex predicates in Japanese: A syntactic and semantic study of the notion ‘word’. Stanford: CSLI Publications.]

#refitem[Mohanan, Tara. 1990. Arguments in Hindi. Stanford: Stanford University. (Doctoral dissertation).]

#refitem[Mohanan, Tara. 1994. Argument structure in Hindi (Dissertations in Linguistics). Stanford: CSLI Publications.]

#refitem[Newmeyer, Frederick J. 2002. Optimality and functionality: A critique of functionally-based optimality-theoretic syntax. Natural Language & Linguistic Theory 20(1). 43–80. DOI: 10.1023/A:1014290005775.]

#refitem[Parsons, Terence. 1990. Events in the semantics of English: A study in subatomic semantics (Current Studies in Linguistics 19). Cambridge, MA: The MIT Press.]

#refitem[Patejuk, Agnieszka & Adam Przepiórkowski. 2016. Reducing grammatical functions in LFG. In Doug Arnold, Miriam Butt, Berthold Crysmann, Tracy Holloway King & Stefan Müller (eds.), Proceedings of the joint 2016 conference on Head-Driven Phrase Structure Grammar and Lexical Functional Grammar, 541– 559. Stanford: CSLI Publications.]

#refitem[Perlmutter, David M. 1978. Impersonal passives and the unaccusative hypothesis. In Jeri J. Jaeger, Anthony C. Woodbury, Farrell Ackerman, et al. (eds.), Proceedings of the 4th annual meeting of the Berkeley Linguistics Society, 157–189. Berkeley: Berkeley Linguistics Society. DOI: 10.3765/bls.v4i0.2198.]

#refitem[Perlmutter, David M. & Paul M. Postal. 1977. Toward a universal characterization of passivization. In Kenneth Whistler, Robert Van Valin Jr., Chris Chiarello, Jeri J. Jaeger, Miriam Petruck, Henry Thompson, Ronya Javkin & Anthony Woodbury (eds.), Proceedings of the 3rd annual meeting of the Berkeley Linguistics Society, 394–417. Berkeley: Berkeley Linguistics Society. DOI: 10.3765/bls. v3i0.2266.]

#refitem[Peters, Stanley & R. W. Ritchie. 1973. On the generative power of transformational grammars. Information Sciences 6. 49–83. DOI: 10.1016/0020-0255(73)90027-3.]

#refitem[Pollard, Carl. 1997. The nature of constraint-based grammar. Linguistic Research 15. 1–18. http://isli.khu.ac.kr/journal/content/data/15/1.pdf.]

#refitem[Pollard, Carl & Ivan A. Sag. 1994. Head-Driven Phrase Structure Grammar. Chicago: University of Chicago Press & CSLI Publications.]

#refitem[Prince, Alan & Paul Smolensky. 1993. Optimality Theory: Constraint interaction in Generative Grammar. Tech. rep. 2. New Brunswick, NJ: Rutgers University Center for Cognitive Science. Published as Prince & Smolensky (2004).]

#refitem[Prince, Alan & Paul Smolensky. 2004. Optimality theory: Constraint interaction in Generative Grammar. Oxford/Malden: Blackwell. DOI: 10.1002/9780470759400.]

#refitem[Przepiórkowski, Adam. 2016. How not to distinguish arguments from adjuncts in LFG. In Doug Arnold, Miriam Butt, Berthold Crysmann, Tracy Holloway King & Stefan Müller (eds.), Proceedings of the joint 2016 conference on Head-Driven Phrase Structure Grammar and Lexical Functional Grammar, 560–580. Stanford: CSLI Publications.]

#refitem[Przepiórkowski, Adam. 2017. A full-fledged hierarchical lexicon in LFG: The FrameNet approach. In Victoria Rosén & Koenraad De Smedt (eds.), The very model of a modern linguist – In honor of Helge Dyvik, 202–219. Bergen: Bergen Language & Linguistics Studies (BeLLS). DOI: 10.15845/bells.v8i1.1336.]

#refitem[Ramchand, Gillian. 1997. Aspect and predication. Oxford: Oxford University Press.]

#refitem[Ramchand, Gillian. 2008. Verb meaning and the lexicon: A first phase syntax. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511486319.]

#refitem[Ramchand, Gillian. 2014. Argument structure and argument structure alternations. In Marcel den Dikken (ed.), The Cambridge handbook of generative syntax, 265–321. Cambridge, UK: Cambridge University Press.]

#refitem[Rappaport, Malka. 2006 \[1983\]. On the nature of derived nominals. In Miriam Butt & Tracy Holloway King (eds.), Lexical semantics in LFG, 121–148. Stanford: CSLI Publications. Originally published as Levin, Rappaport & Zaenen (1983: 113–142). Rappaport Hovav, Malka & Beth Levin. 2007. Deconstructing thematic hierarchies. In Annie Zaenen, Jane Simpson, Tracy Holloway King, Jane Grimshaw, Joan Maling & Chris Manning (eds.), Architectures, rules, and preferences: Variations on themes by Joan W. Bresnan, 385–402. Stanford: CSLI Publications.]

#refitem[Sadler, Louisa & Andrew Spencer. 1998. Morphology and argument structure. In Andrew Spencer & Arnold M. Zwicky (eds.), The handbook of morphology, 206– 236. Oxford: Blackwell. DOI: 10.1002/9781405166348.ch10.]

#refitem[Saiki, Mariko. 1987. On the manifestations of grammatical functions in the syntax of Japanese nominals. Stanford: Stanford University. (Doctoral dissertation).]

#refitem[Schätzle, Christin. 2018. Dative subjects: Historical change visualized. Konstanz: University of Konstanz. (Doctoral dissertation).]

#refitem[Simpson, Jane. 2006 \[1983\]. Resultatives. In Miriam Butt & Tracy Holloway King (eds.), Lexical semantics in LFG, 149–161. Stanford: CSLI Publications. Originally published as Levin, Rappaport & Zaenen (1983: 143–157).]

#refitem[Speas, Margaret. 1990. Phrase structure in natural language. Dordrecht: Kluwer Academic Publishers. DOI: 10.1007/978-94-009-2045-3.]

#refitem[Sulger, Sebastian. 2013. Nominal argument structure and the stage/indiviual-level contrast in Hindi-Urdu. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’12 conference, 582–602. Stanford: CSLI Publications.]

#refitem[Szűcs, Péter. 2018. A comp-less approach to Hungarian complement clauses. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’18 conference, 325–342. Stanford: CSLI Publications.]

#refitem[Talmy, Leonard. 1978. Figure and ground in complex sentences. In Joseph H. Greenberg (ed.), Universals of human language, vol. 4, 625–649. Stanford: Stanford University Press.]

#refitem[Taylor, Roxanne. 2023. Argument realisation and argument structure in the Old English eventive noun phrase. University of Manchester. (Doctoral dissertation).]

#refitem[Toivonen, Ida. 2013. English benefactive NPs. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’13 conference, 503–523. Stanford: CSLI Publications.]

#refitem[Williams, Alexander. 2015. Arguments in syntax and semantics (Key Topics in Syntax). Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9781139042864.]

#refitem[Zaenen, Annie. 1993. Unaccusativity in Dutch: Integrating syntax and lexical semantics. In James Pustejovsky (ed.), Semantics and the lexicon, 129–161. Dordrecht: Kluwer Academic Publishers. DOI: 10.1007/978-94-011-1972-6\_9.]

#refitem[Zaenen, Annie & Elisabet Engdahl. 1994. Descriptive and theoretical syntax in the lexicon. In Beryl T. S. Atkins & Antonio Zampolli (eds.), Computational approaches to the lexicon, 181–212. Oxford: Clarendon Press.]
