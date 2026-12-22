#import "../template.typ": *
// 模板的脚注 show 规则会把行内脚注断成独立段落；用 box 包裹脚注引用可保持其行内排布。
#let _fn = footnote
#let footnote(body) = box(_fn(body))

// 与 template.typ 中的 refitem 版式一致
#let refitem(body) = block(width: 100%, above: 0pt, below: 0.42em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.3em, justify: false, leading: 0.72em)
  #set text(size: 8.9pt)
  #body
]

// 本章局部辅助：树节点标注、逐词对照与带场标签的对照行
#let nd(label, ann) = if ann == [] {
  [#label]
} else {
  [#box(fill: white, inset: (x: 0.08em, y: 0.02em))[#text(size: 6.9pt)[#ann]] #linebreak() #label]
}
#let tw(w, g) = [#w #linebreak() #text(size: 8.0pt, fill: luma(82))[#g]]
#let g1(words, glosses) = grid(
  columns: (auto,) * words.len(), column-gutter: 0.42em, row-gutter: 0.06em, align: left,
  ..words.map(w => text(size: 9.0pt, w)),
  ..glosses.map(g => text(size: 8.1pt, fill: luma(82), g))
)
#let cg(lbl, words, glosses) = {
  let ws = words.map(w => text(size: 9.0pt, w))
  let gs = glosses.map(g => text(size: 8.1pt, fill: luma(82), g))
  box(grid(
    columns: (auto,) * ws.len(), column-gutter: 0.42em, row-gutter: 0.07em, align: left,
    if lbl != none { grid.cell(colspan: ws.len(), text(size: 7.0pt, fill: luma(100), lbl)) },
    ..ws, ..gs
  ))
}
#let gl(..chunks) = box(grid(
  columns: (auto,) * chunks.pos().len(), column-gutter: 0.85em, row-gutter: 0.08em, align: top + left,
  ..chunks.pos()
))

#chap(30, [LFG 与大陆西日耳曼语])
#byline[赫尔洛夫·鲍马（Gerlof Bouma）]
#affil[哥德堡大学（University of Gothenburg）]

#block(width: 100%, above: 0em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #set text(size: 8.4pt, fill: luma(85))
  Gerlof Bouma. 2023. LFG and Continental West-Germanic languages. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 1407–1468. Berlin: Language Science Press. DOI: 10.5281/zenodo.10186010.
]

#sec[引言]

本章关注现存的西日耳曼语（英语和苏格兰语除外）的词汇功能语法研究。这一群体有时被称为大陆西日耳曼语（Continental West Germanic，Zwart 2008），因为它主要由欧洲大陆各国所讲的日耳曼语言组成#footnote[除非与讨论相关，我将宽泛地使用“语言”一词，忽略诸如某种语言／语言变体／区域变体／方言等的政治地位、一个语言标签涵盖的是同质子变体还是异质子变体，或者它是否与不属于同一标签的语言可以互通等问题。]：从比利时和荷兰，经卢森堡和德国，到瑞士、意大利最北部地区和奥地利；此外还包括与这些国家接壤的较小地区。尽管有“大陆”这一标签，大陆西日耳曼语（下称 CWG）群体也包含依地语（Yiddish，在以色列、北美等地使用）、南非荷兰语（Afrikaans，南非和纳米比亚）、安的列斯和苏里南的荷兰语（从语言政治角度看，与比利时和荷兰属于同一标准化机构），以及美洲（Putnam 2011）和西伯利亚（Andersen 2016）的德语传统变体等等——这里仅举出大陆欧洲以外的少数成员。

就母语（L1）使用者而言，其中最大的语言是德语和荷兰语的标准变体，分别约有 7500 万和 2500 万使用者#footnote[依据 Eberhard et al. (2019) 的统计。]。它们作为多个国家标准化国家语言的地位，也意味着它们得到了强大学术基础设施的支持。因此，LFG 中关于 CWG 的大部分工作都在这两种语言上进行，并不令人意外。标准德语和荷兰语#footnote[除非语境另有要求，我将不加修饰地使用“德语”和“荷兰语”来指代这两种 CWG 语言的标准化国家语言变体。]将在本章中占有突出地位。这仅仅反映了它们在 LFG 文献中的显著性，不应作语言学上的解读，例如不应视为它们比其他 CWG 成员更典型。

包含人口与语言信息的西日耳曼语全面清单可参见《民族语》（Ethnologue）#footnote[https://www.ethnologue.com/subgroups/west-0，2022 年 7 月查阅。]（Eberhard et al. 2019），文献目录数据可参见 Glottolog#footnote[https://glottolog.org/resource/languoid/id/west2793，2022 年 7 月查阅。]（Hammarström et al. 2019）。需注意，这两个资源在其分类体系中都没有区分出 CWG 这一分支。关于大陆西日耳曼语句法特征的概览，请参看 Zwart (2008)。对德语在句法上如何区别于英语以及北日耳曼语的通俗描述，可参见 Haider (2010) 的导论性各章，其中许多论证也适用于其他 CWG 语言。

#subsec[大陆西日耳曼语概貌：以小句为中心]

在本小节中，我们将讨论 CWG 的一些句法特征。我们的焦点是小句／动词领域，因为这一直是 LFG 关于 CWG 文献的主要兴趣所在。我们将更简要地讨论名词领域。本小节的目的有两个。第一，给出对 CWG 句法的非常一般的印象，并指出它与北日耳曼语和西日耳曼语邻近语言的不同之处。第二，介绍理解本章其余部分所讨论的各 LFG 分析所需的一些语言特有背景。

#subsubsec[小句布局]

CWG 语言的一个突出句法特征，是不对称动词第二位与动词居末的结合（Zwart 2008，Haider 2010）。前一个标签刻画这样一种小句结构：主句中的限定动词（而非从句中的限定动词）前面恰好有一个成分，该成分可以承担范围很广的语法功能。后一个标签涵盖如下概括：任何不处于第二位置的动词性材料——从句中的限定动词以及一般非限定动词——都聚集在小句末尾，并且可能位于论元和附加语之后。因此，CWG 与现代英语形成对比：现代英语既缺乏普遍的主句动词第二位，也缺乏动词居末，而是遵循较刻板的主语—动词—补足语顺序。CWG 也不同于现今的北日耳曼语，后者可概括为动词第二位与主语—动词—补足语顺序的结合#footnote[关于这里对 CWG 小句布局的刻画，需要作两点说明。第一，由于它既可以用来把 CWG 与英语区分开，也可以用来把 CWG 与北日耳曼语区分开，因此它为本章把 CWG 语言归为一组提供了一定的语言实质性依据。第二，这一概括在某种程度上被削弱：一旦我们更仔细地考察各个 CWG 语言，就会发现对一般模式的偏离。尤其是现代依地语，无论从动词第二位模式还是动词居末模式来看，都不太符合上述描述。本章不打算处理所有例外，但其中一些将在本小节末尾以及讨论这些例外的 LFG 分析时加以讨论。]。

为了讨论 CWG 小句的布局，使用所谓的小句拓扑场模型会很有帮助；该模型见于德语和荷兰语的传统描写以及 Zifonun et al. (1997)、Haeseryn (1997) 等参考语法。在这一模型中，小句的布局用线性排序的场（field）来描述，而不同小句类型对应的不同词序变体则通过把成分指派到不同的场来获得。本章使用的场图式如 (1) 所示。

#ex(1)[
  #align(center)[
    #grid(columns: (auto, auto, auto, auto, auto, auto, auto, auto, auto, auto, auto), column-gutter: 0.26em, align: horizon,
      [#text(size: 9pt)[lead] #linebreak() #text(size: 7pt, fill: luma(100))[前引]],
      [#text(size: 9.5pt)[‖]],
      [#text(size: 9pt)[Vorfeld] #linebreak() #text(size: 7pt, fill: luma(100))[前场]],
      [#text(size: 9.5pt)[|]],
      [#text(size: 9pt)[left bracket] #linebreak() #text(size: 7pt, fill: luma(100))[左括号]],
      [#text(size: 9.5pt)[|]],
      [#text(size: 9pt)[Mittelfeld] #linebreak() #text(size: 7pt, fill: luma(100))[中场]],
      [#text(size: 9.5pt)[|]],
      [#text(size: 9pt)[right bracket] #linebreak() #text(size: 7pt, fill: luma(100))[右括号]],
      [#text(size: 9.5pt)[|]],
      [#text(size: 9pt)[Nachfeld] #linebreak() #text(size: 7pt, fill: luma(100))[后场]],
      [#text(size: 9.5pt)[‖]],
      [#text(size: 9pt)[tail] #linebreak() #text(size: 7pt, fill: luma(100))[尾随]],
    )
  ]
]

在主句中，左括号（lb）和右括号（rb）留给动词性材料：单个处于第二位置的限定动词位于左括号，而所有其他动词构成右括号中的动词簇。两个括号之间是中场（Mittelfeld，Mf），它可以包含任意数量的成分。前场（Vorfeld，Vf）是限定动词之前那个单一成分的指定位置，而后场（Nachfeld，Nf）可以包含若干项目，通常留给较重的成分，如小句性论元、外置关系从句和状语介词短语。前引和尾随场#footnote[这两个场的术语不像小句本身的场那样确定。例如，前引也称 Vorvorfeld“前前场”或 linkes Außenfeld“左外场”，尾随场也称 Nachnachfeld“后后场”或 rechtes Außenfeld“右外场”。]承载与小句联系较松散的材料，如呼语和悬置话题。注意，并非每个场都需要有材料。不同类型的陈述主句示例如 (2)。

#ex(2)[
  #text(style: "italic")[荷兰语]\
  a. 主语居首的陈述句：\
  #gl(
    cg([Vf], ([De], [draken]), ([the], [dragons])),
    cg([lb], ([doen],), ([make.prs.pl],)),
    cg([Mf], ([Doris], [dadelijk]), ([Doris], [immediately])),
    cg([rb], ([duizelen.],), ([feel.dizzy.inf],)),
  )\
  ‘巨龙立刻让多丽丝感到头晕。’
  #v(0.3em)
  b. 宾语居首的陈述句：\
  #gl(
    cg([Vf], ([Doris],), ([Doris],)),
    cg([lb], ([doen],), ([make.prs.pl],)),
    cg([Mf], ([de], [draken], [dadelijk]), ([the], [dragons], [immediately])),
    cg([rb], ([duizelen.],), ([feel.dizzy.inf],)),
  )\
  ‘多丽丝感到巨龙立刻让她头晕。’
  #v(0.3em)
  c. 句子副词居首的陈述句：\
  #gl(
    cg([Vf], ([Dadelijk],), ([immediately],)),
    cg([lb], ([doen],), ([make.prs.pl],)),
    cg([Mf], ([de], [draken], [Doris]), ([the], [dragons], [Doris])),
    cg([rb], ([duizelen.],), ([feel.dizzy.inf],)),
  )\
  ‘立刻，巨龙让多丽丝感到头晕。’
]

动词第二位限制在这里很清楚：限定动词总是在左括号中，并且如果非主语成分位于前场，它就位于主语之前（2b,c）。主语和宾语可以出现在完全相同的位置——比较 (2b) 的 OVS 语序与 (2a) 的 SVO 语序。因此，线性顺序并非完全由语法功能决定，反之亦然。前场也是长距离依存的目标，例如 wh-成分从内嵌小句中前移（此处未展示）。中场可以包含一组（名词性）论元和（简单）状语，它们通常是小句局部的。中场内部材料排序的固定程度在不同语言间有所不同（见第 2.4.1 节）。词序变化下的语法功能指派、长距离依存以及中场内成分的顺序，都是下文讨论的 LFG 模型必须处理的基本 CWG 现象。

其他小句类型的前场区域为空，例如是非疑问句 (3a)，它是动词居首的结构；以及从句 (3b)，其中左括号由补足语引导词填充。

#ex(3)[
  #text(style: "italic")[荷兰语]\
  a. 是非疑问句：\
  #gl(
    cg([lb], ([Doen],), ([make.prs.pl],)),
    cg([Mf], ([de], [draken], [Doris], [dadelijk]), ([the], [dragons], [Doris], [immediately])),
    cg([rb], ([duizelen?],), ([feel.dizzy.inf],)),
  )\
  ‘巨龙立刻让多丽丝感到头晕吗？’
  #v(0.3em)
  b. 从句：\
  #gl(
    cg([lb], ([…dat],), ([comp],)),
    cg([Mf], ([de], [draken], [Doris], [dadelijk]), ([the], [dragons], [Doris], [immediately])),
    cg([rb], ([doen], [duizelen.],), ([make.prs.pl], [feel.dizzy.inf],)),
  )\
  ‘……巨龙立刻让多丽丝感到头晕。’
]

例 (3b) 中限定动词位于右括号的动词簇中。这显示了动词第二位现象的不对称性：与主句不同，从句中的限定动词前面可以有任意数量的中场成分。拓扑模型把主句限定动词和从句补足语引导词都定位于左括号，从而容纳二者的互补分布。

(3b) 的右括号包含两个动词：先是限定动词，然后是非限定动词。这被视为标准荷兰语的默认顺序，但这种排序在 CWG 语言之间和语言内部都有相当大的变异。Wurmbrand (2004) 对 CWG 动词簇中的排序可能性作了广泛概览。

基于动词第二位与动词居末结合的拓扑图式广泛适用于 CWG 语言，但与任何概括一样，也有不适用的情况。首先，我们必须把主句与从句的词序概念同非内嵌小句用法与内嵌小句用法的概念区分开。这是因为德语等语言允许内嵌小句在桥接动词（bridge verb）之下、在没有补足语引导词的情况下采用动词第二位（见第 2.2.1 节）；也就是说，它允许某些内嵌小句使用主句词序。其次，中场中的非动词性材料与右括号中的动词性材料的分离并不总像拓扑模型所暗示的那样干净，因为语言可能允许两个场的材料混在一起，模糊二者边界（见第 2.1.2 节）。最后，南非荷兰语和依地语的小句结构偏离得更远。口语南非荷兰语可选地允许从句中补足语引导词与动词第二位共现（Biberauer 2009）。现代依地语在主句和从句中都有动词第二位，此外它作为动词居末语言的地位尚有争议（Diesing 1997）。不过，依地语的历史阶段确实更贴近地遵循了 CWG 的特征模式（Santorini 1992）。

#subsubsec[小句合并]

(2) 和 (3) 中的每个例子都包含两个动词。我们此前把拓扑模型作为小句的图式来讨论，却没有追问这里处理的是否为单小句结构。自 Bech (1955/1957) 以来，人们通常区分*连贯*（coherent）与*不连贯*（incoherent）动词组合。前者描述两个动词合并为单个小句，即小句合并（clause union）；后者则产生双小句结构。下面说明这一对比。在 (4a) 中，连贯组合的 durfde‘敢于’与其内嵌动词 te kopen‘买’#footnote[注解中的缩写 teinf 和 zuinf 用于荷兰语和德语中把不定式标记（荷兰语为 te，德语为 zu）与不定式结合起来的动词形式。与例如英语中的对应形式不同，这些组合一般不可分离。]共享动词簇，内嵌宾语位于以小句 durfde 为带头的中场中。例 (4b) 包含不连贯组合的 beloofd‘承诺’，这里内嵌动词及其宾语都出现在母体动词之后，位于母小句的后场。如 (4c) 所示，这种词序对连贯组合的 durfde‘敢于’不适用。

#ex(4)[
  #text(style: "italic")[荷兰语]\
  a.\
  #gl(
    cg([lb], ([…omdat],), ([because],)),
    cg([Mf], ([hij], [geen], [auto]), ([he], [no], [car])),
    cg([rb], ([durfde], [te kopen.],), ([dared], [buy.teinf],)),
  )\
  ‘……因为他不敢买汽车。’
  #v(0.3em)
  b.\
  #gl(
    cg([lb], ([…omdat],), ([because],)),
    cg([Mf], ([hij],), ([he],)),
    cg([rb], ([beloofde],), ([promised],)),
    cg([Nf], ([geen], [auto], [te kopen.],), ([no], [car], [buy.teinf],)),
  )\
  ‘……因为他承诺不买汽车。’
  #v(0.3em)
  c. \* …omdat hij durfde geen auto te kopen.\
  #pad(left: 1.2em)[（because he dared no car buy）]
]

(4a) 处理的是一个小句而 (4b) 处理的是两个小句，第二个标志是否定的辖域，这在译文中可以看出。在两个例子中，否定都通过否定限定词标记在内嵌宾语上，但在 (4a) 中它仍然辖域覆盖限定动词。同样的否定标记在双小句的 (4b) 中则得到窄辖域否定。

与连贯组合相关的第三个现象，是有可能触发 *infinitivus pro participio*（IPP；德语：Ersatzinfinitiv‘替代不定式’）。IPP 指的是：依据选择它的助动词本应期待分词，实际却以不定式实现该动词。要出现这一现象，小句本身还必须包含一个更低的、位于其下的不定式动词#footnote[还可能适用进一步条件，例如关于助动词与中间动词的顺序。]。因此，IPP 的出现是中间动词与更低动词连贯组合的证据。在下面，(5a) 中触发了 IPP，影响连贯组合的 durven‘敢于’；而 (5b) 中不连贯组合的 beloofd‘承诺’则不触发。#footnote[本章例子中括号与圆括号的用法说明：我将用花括号表示选择。选择既可以是在同一位置上的若干形式之间，如当前例 (5)，也可以是一个形式的若干位置之间，如例 (28)。方括号在相关时界定成分，如 (6)。圆括号照常表示可选性。]

#ex(5)[
  #text(style: "italic")[荷兰语]\
  a.\
  #g1(
    ([Hij], [heeft], [geen], [auto], [durven / \*gedurfd], [te kopen.]),
    ([he], [has], [no], [car], [dare.inf / dare.ptcp], [buy.teinf],)
  )\
  ‘他没有敢买汽车。’
  #v(0.3em)
  b.\
  #g1(
    ([Hij], [had], [beloofd / \*beloven], [geen], [auto], [te kopen.]),
    ([he], [had], [promise.ptcp / promise.inf], [no], [car], [buy.teinf],)
  )\
  ‘他承诺过不买汽车。’
]

例 (5a) 还表明，一个小句可以包含两个以上动词。原则上，参与小句合并的动词数量没有限制，因为同一对连贯组合的动词可以出现在多个内嵌层级上#footnote[实际上，三动词组合似乎很常见，而更复杂的小句很少见。例如，Coussé & Bouma (2022) 对一个书面语与口语混合的荷兰语语料库报告的数字是：约 3% 的连贯域包含三个动词，但只有 0.1% 包含四个动词。]。

范围广泛的动词允许连贯组合。例如，对荷兰语而言，参考语法 Haeseryn (1997) 列出了 100 多个总是连贯组合的动词，另有 20 个可选地连贯组合。在这个清单中，我们可以找到助动词、示证动词、情态动词和体貌动词；但也有词汇贡献更明显的动词，如致使动词和知觉动词，以及例如对应于“帮助”“学习”“尝试”或“忘记”的动词。在理论句法工作中，组合行为通常被视为内嵌动词的一种非派生、词汇性的属性，但关于德语中连贯性的信息结构解释，可参见 Cook (2001)。

#subsubsec[交叉序列依存]

当我们有既连贯组合又引入自身宾语的动词时，最终会得到这样一个小句：中场中的一串宾语后面跟着动词簇中相应的一串动词。在德语或西弗里斯兰语等语言中，宾语的默认顺序是按内嵌层级递增的 O1O2…O𝑛，而动词的顺序则是按内嵌层级递减的 V𝑛…V2V1。这就在宾语与其动词之间产生了嵌套依存模式 (6)。

#ex(6)[
  #text(style: "italic")[标准德语]\
  #g1(
    ([…dass], [wir], [dem], [Hans], [das], [Haus], [streichen], [halfen]),
    ([comp], [we], [the.dat], [Hans], [the.acc], [house], [paint], [helped],)
  )\
  ‘……我们帮（V1）汉斯（O1）粉刷（V2）房子（O2）。’
]

然而，在荷兰语和瑞士德语中，宾语和动词都可以按内嵌层级递增排序：O1O2…O𝑛 和 V1V2…V𝑛。这就在宾语与动词之间造成交叉序列依存，如 (7) 所示。

#ex(7)[
  #text(style: "italic")[瑞士德语（Shieber 1985: §2，例 1）]\
  #g1(
    ([…das], [mer], [em], [Hans], [es], [huus], [hälfed], [aastriiche.]),
    ([comp], [we], [the.dat], [Hans], [the.acc], [house], [helped], [paint],)
  )\
  ‘……我们帮（V1）汉斯（O1）粉刷（V2）房子（O2）。’
]

交叉序列依存现象在文献中受到了充分关注，因为对它建模需要超过上下文无关的能力（Bresnan et al. 1982，Pullum & Gazdar 1982，Shieber 1985）。

#subsubsec[名词领域及其周边]

我们以简要讨论名词领域的主要特征来结束对 CWG 句法的概览，并更简略地讨论介词。这样做是为了对 CWG 语言中这些领域的样貌有一个总体认识。下文讨论的大部分内容与我们在北日耳曼语和英语中看到的情况相似。

CWG 的名词领域一般遵循“限定词—形容词—名词”模式，进一步的名词性修饰材料（关系从句、介词短语等）则在名词后实现。例 (8) 说明了这一点。

#ex(8)[
  #text(style: "italic")[荷兰语]\
  #g1(
    ([de], [mooiste], [plek], [van], [Europa]),
    ([the], [beautiful.superlative], [place], [of], [Europe],)
  )\
  ‘欧洲最美的地方’
]

现今的 CWG 语言至多有四个格（主格 nom、属格 gen、与格 dat 和宾格 acc；例如标准德语），但许多语言所作的格区分更少（关于德语变体的状况及参考文献，参见 Kasper 2014 的简要描述），还有几种语言只在代词范式中保留了主语—宾语的形式对立（例如南非荷兰语、荷兰语和西弗里斯兰语）#footnote[关于南非荷兰语、荷兰语和西弗里斯兰语的语言描述，参见 taalportaal.org。2022 年 9 月查阅。]。数有两个（单数 sg、复数 pl）。性可以出现三种（阳性 m、阴性 f 和中性 n；阿勒曼尼语#footnote[阿勒曼尼语（Alemannic，德语）包括阿尔萨斯德语、施瓦本语和瑞士德语等。]、低地萨克森语#footnote[一些作者把 Low Saxon 与 Low German 互换使用。我们这里使用 Low Saxon 一词，涵盖德国北部以及荷兰东部／东北部的区域语言。我们选择 Low Saxon 这一术语，部分原因是关于该语言的 LFG 工作使用这一术语：见第 3.2.1 节。]、标准德语、西弗拉芒语）、两种（通性 common 与中性 n；荷兰语、西弗里斯兰语）或不作区分（南非荷兰语）。性的一致区分只出现在单数中。不同语言在性方面的范式规模差异如 (9) 所示。注意定冠词中的形式对立。

#ex(9)[
  a. #text(style: "italic")[阿勒曼尼语]\
  #g1(
    ([d], [Frau], [dr], [Maa], [s], [Chind]),
    ([the.f.nom], [woman], [the.m.nom], [man], [the.n.nom], [child],)
  )\
  ‘这个女人　这个男人　这个孩子’
  #v(0.25em)
  b. #text(style: "italic")[西弗里斯兰语]\
  #g1(
    ([de], [frou], [de], [man], [it], [bern]),
    ([the.common], [woman], [the.common], [man], [the.n], [child],)
  )\
  ‘这个女人　这个男人　这个孩子’
  #v(0.25em)
  c. #text(style: "italic")[南非荷兰语]\
  #g1(
    ([die], [vrou], [die], [man], [die], [kind]),
    ([the], [woman], [the], [man], [the], [child],)
  )\
  ‘这个女人　这个男人　这个孩子’
]

形容词可以与多个屈折范式相关联——关于标准德语中这些变格类别的讨论，见第 3.2.2 节。即使在有更复杂范式的语言中，限定词、代词、形容词和名词在不同屈折维度上的形式之间通常也存在高度的同形合并（syncretism）。同形合并对语法建模的影响在第 3.2.4 节讨论。

介词压倒性地是前置词 (10a)，但也零星出现后置词 (10b) 和框式介词 (10c)。

#ex(10)[
  #text(style: "italic")[格罗宁斯语（低地萨克森语）]\
  a.\
  #g1(([op], [de], [grìns]), ([on], [the], [border],))\
  ‘在边界上’
  #v(0.25em)
  b.\
  #g1(([t], [haile], [joar], [deur]), ([the], [whole], [year], [through],))\
  ‘整整一年到头’
  #v(0.25em)
  c.\
  #g1(([om], [de], [provìnzie], [tou]), ([around], [the], [province], [around],))\
  ‘在省城周围’
]

#subsec[本章其余部分概览]

至此，我已经讨论了大陆西日耳曼语的地理分布和句法特征，以界定本章的范围，并为下文提供背景。

本章其余部分致力于 CWG 句法不同方面的 LFG 分析。第 2 节讨论小句和动词领域的 LFG 解释，第 3 节讨论名词领域的 LFG 研究。这两节的结构彼此平行：它们先分析各自领域的总体结构，然后按主题组织、继续讨论更具体的 LFG 解释。在关于 CWG 的 LFG 文献中，小句领域和动词领域受到关注远远最多，这意味着相应的一节在篇幅上主导了本章。

本章以第 4 节的结束语收尾，其中简要提及一些本章未作详细讨论的 LFG 及与 LFG 相关的工作，并给出进一步阅读的指引。

#sec[小句与动词领域的 LFG 分析]

本节处理小句层面的现象。我将在第 2.1 节开始讨论对小句总体形态进行建模的各种方式，主要从 c-结构角度着手；然后考察在关于 CWG 语言的 LFG 文献中较为突出的具体专题。这些专题分为若干主题小节：第 2.2 节和第 2.3 节分别讨论左边缘和右边缘的现象，第 2.4 节讨论涉及依存成分排序的研究，最后第 2.5 节介绍对 CWG 小句句法某些领域的基于映射（mapping）的分析。

#subsec[小句的总体形态]

关于小句总体形态的不同 LFG 构想的讨论，按拓扑场模型来组织。我首先在第 2.1.1 节考察小句的顶层（直接包含前场和左括号），然后在第 2.1.2 节考察小句的较低层级（中场和右括号）。后场在第 2.1.3 节讨论。

#subsubsec[前场与左括号]

Berman & Frank (1996)、Choi (1999)、Berman (2003) 和 Frank (2006) 把德语动词第二位小句建模为 CP。无论起始位置由陈述句的主语占据 (11a) 还是由其他成分占据（如 (11b) 中的宾语），限定动词都位于 C。限定动词与左括号中的补足语引导词之间的互补分布也随之得出：补足语引导词只能出现在 C，而当它实现时，限定动词必须出现在另一个更低的位置 (11c)。

#ex(11)[
  #text(style: "italic")[德语]\
  a.
  #ctreebox(ctree(spread: 1.25, (
    [CP],
    (nd([DP], [(↑subj)=↓]), (tw([Annie], [Annie]),)),
    (nd([C̄], [↑=↓]),
      (nd([C], [↑=↓]), (tw([hat], [has]),)),
      ([⋯], (tw([die Kinder gelobt.], [the children praised]),)),
    )
  )))\
  #pad(left: 1.5em)[‘安妮赞扬过孩子们。’]
  #v(0.3em)
  b.
  #ctreebox(ctree(spread: 1.25, (
    [CP],
    (nd([DP], [(↑df)=↓]), (tw([Die Kinder], [the children]),)),
    (nd([C̄], [↑=↓]),
      (nd([C], [↑=↓]), (tw([hat], [has]),)),
      ([⋯], (tw([Annie gelobt.], [Annie praised]),)),
    )
  )))\
  #pad(left: 1.5em)[‘孩子们，安妮赞扬过。’]
  #v(0.3em)
  c.
  #ctreebox(ctree(spread: 1.25, (
    [CP],
    (nd([C], [↑=↓]), (tw([dass], [comp]),)),
    ([⋯], (tw([Annie die Kinder gelobt hat.], [Annie the children praised has]),)),
  )))\
  #pad(left: 1.5em)[‘……安妮赞扬过孩子们。’]
]

不过，在这些作者之间，支配中场与右括号组合体的节点 Comp-CP 的性质有所不同；这将在下文讨论。Van der Beek (2005) 和 Jones (2020) 研究荷兰语，只考虑主句，并设定它们为 IP。

Zaenen & Kaplan (1995 论荷兰语；2002 论德语) 倾向于稍平的结构，例 (12) 所示。标签“S|VP”是所引论文中的约定，用来表明作者不愿在这些范畴之间作选择。

#ex(12)[
  #text(style: "italic")[荷兰语]\
  #ctreebox(ctree(spread: 1.35, (
    [S̄],
    (nd([DP], [(↑subj)=↓]), (tw([Annie], [Annie]),)),
    (nd([V], [↑=↓]), (tw([heeft], [has]),)),
    (nd([S|VP], [↑=↓]), (tw([de kinderen geprezen.], [the children praised]),))
  )))\
  #pad(left: 1.5em)[‘安妮赞扬过孩子们。’]
]

Zaenen & Kaplan 的从句与 (11c) 中的从句是同构的，但标记为 S 而不是 CP。

在 Clément et al. (2002) 讨论的计算语法片段中，出现了一种更平的结构；他们直接在 LFG 中对拓扑场图式建模。所有拓扑场都是 c-结构节点，并且是表示整个句子的 MD 节点（“主管域”，main domain）的直接子节点。例 (13) 给出了一棵稍微简化的树，使用我在第 1.1.1 节引入的拓扑场缩写。

#ex(13)[
  #text(style: "italic")[德语]\
  #ctreebox(ctree(spread: 1.25, (
    [MD],
    (nd([Vf], [↑=↓]),
      (nd([DP], [(↑subj)=↓]), (tw([Annie], [Annie]),))),
    (nd([lb], [↑=↓]),
      (nd([V], [↑=↓]), (tw([hat], [has]),))),
    (nd([Mf], [↑=↓]),
      (nd([DP], [(↑xcomp\* obj)=↓]), (tw([die Kinder], [the children]),))),
    (nd([rb], [↑=↓]),
      (nd([VC], [(↑xcomp)=↓]), (tw([gelobt], [praised]),)))
  )))\
  #pad(left: 1.5em)[‘安妮赞扬过孩子们。’]
]

Rohrer (1996) 中也可以找到一种非常相似的平结构#footnote[Rohrer (1996) 也写道：“Diese flache Struktur läßt sich problemlos in eine binäre rechtsverzweigende Struktur umwandeln. […] Wir behalten das flache Mittelfeld hier primär aus expositorischen Gründen bei”（第 96 页，注 3）。［这种平结构可以毫无问题地转换为二叉右分支结构。我们主要出于阐述原因而保留平的中场。］]。

#subsubsec[中场与右括号]

中场和右括号构成小句中较低的 c-结构层级。这就是 (11) 中无标签的 Comp-CP 以及 (12) 中的 S|VP 节点。所有作者都同意，树的这一部分不涉及 IP#footnote[事实上，在 LFG 中，在 CWG 的 c-结构任何位置假设 IP 都很少见。我们提到过 Van der Beek (2005) 和 Jones (2020) 对荷兰语的研究，他们把 IP 用作顶层范畴，覆盖整个 V2 陈述小句。这一选择在这些工作中没有进一步论证，而且对各自的讨论而言是边缘性的。Bresnan et al. (2016) 在其书中一个德语练习里设定 Comp-CP 包含 IP。然而，由于这是一本教科书，尚不清楚作者是在理论上承诺这一选择，还是出于其他原因（例如教学原因）而作出这一选择。]。这种反对中间 IP 的选择也见于乔姆斯基传统中的德语分析，例如 Haider (2010) 所概述的工作路线（关于论证的概览，见该书 §2.2）。

对这部分小句的分析中，一个显著问题是动词与论元的顺序，以及随之而来的嵌套依存与交叉序列依存的对比。我们将首先聚焦两个极端：动词按内嵌层级递增排序（交叉序列依存）和动词按内嵌层级递减排序（嵌套依存）。下面这一对例子（对前文 (6–7) 的变体）用动词簇中的三个动词说明了这一差异：

#ex(14)[
  a. #text(style: "italic")[标准德语]\
  #g1(
    ([…dass], [wir], [die], [Kinder], [dem], [Hans], [das], [Haus], [streichen], [helfen], [lassen]),
    ([comp], [we], [the.acc], [children], [the.dat], [Hans], [the.acc], [house], [paint], [help], [let],)
  )\
  ‘……我们让孩子们帮汉斯粉刷房子。’
  #v(0.25em)
  b. #text(style: "italic")[瑞士德语（Shieber 1985: §2，例 5）]\
  #g1(
    ([…das], [mer], [d’], [Chind], [em], [Hans], [es], [huus], [lönd], [hälfe], [aastriiche.]),
    ([comp], [we], [the.acc], [children], [the.dat], [Hans], [the.acc], [house], [let], [help], [paint.],)
  )\
  ‘……我们让孩子们帮汉斯粉刷房子。’
]

如引言所述，除这两个极端之外，动词性成分的顺序还有相当大的变异；而且中场中的名词性材料与右括号中的动词性材料保持分离的程度，在 CWG 语言之间和语言内部也存在变异。这一变异将在本小节末尾简要讨论。

#subsubsec[交叉序列依存]

对荷兰语交叉序列依存的一个早期 LFG 分析见于 Bresnan et al. (1982)，该文突出展示了 LFG 的形式体系如何具有对这类依存进行语言上有效分析所需的能力#footnote[这篇论文在关于自然语言句法是否上下文无关的讨论中发挥了核心作用。关于所涉问题及所考虑的证据类型，可参见例如 Pullum & Gazdar (1982) 和 Shieber (1985)。]。从 Evers (1975) 的提议出发，其示意如 (15a)，带有平的中场和右分支的动词簇；Bresnan et al. 论证，结构化的中场更为可取，如 (15b) 所示。

#ex(15)[
  a.
  #ctreebox(ctree(spread: 1.1, (
    [S],
    ([DP #linebreak() #text(size: 7.2pt)[(S)]]),
    ([DP #linebreak() #text(size: 7.2pt)[(O₁)]]),
    ([DP #linebreak() #text(size: 7.2pt)[(O₂)]]),
    ([DP #linebreak() #text(size: 7.2pt)[(O₃)]]),
    (nd([V̄], []),
      (nd([V], []), ([V₁],)),
      (nd([V̄], []),
        (nd([V], []), ([V₂],)),
        (nd([V̄], []), ([V₃],))))
  )))
  #grid(columns: (auto, 1fr, auto, 1fr), column-gutter: 0.35em, [
    #text(size: 7.4pt)[Mf]
  ], [
    #line(length: 100%, stroke: 0.5pt + luma(50))
  ], [
    #text(size: 7.4pt)[rb]
  ], [
    #line(length: 100%, stroke: 0.5pt + luma(50))
  ])
  #v(0.3em)
  b.
  #ctreebox(ctree(spread: 1.15, (
    [S],
    ([DP #linebreak() #text(size: 7.2pt)[(S)]]),
    (nd([VP], []),
      ([DP #linebreak() #text(size: 7.2pt)[(O₁)]]),
      (nd([VP], []),
        ([DP #linebreak() #text(size: 7.2pt)[(O₂)]]),
        (nd([VP], []),
          ([DP #linebreak() #text(size: 7.2pt)[(O₃)]]))),
      (nd([V̄], []),
        (nd([V], []), ([V₁],)),
        (nd([V̄], []),
          (nd([V], []), ([V₂],)),
          (nd([V̄], []), ([V₃],)))))
  )))
  #grid(columns: (auto, 1fr, auto, 1fr), column-gutter: 0.35em, [
    #text(size: 7.4pt)[Mf]
  ], [
    #line(length: 100%, stroke: 0.5pt + luma(50))
  ], [
    #text(size: 7.4pt)[rb]
  ], [
    #line(length: 100%, stroke: 0.5pt + luma(50))
  ])
]

(15b) 中的树包含两个平行的内嵌结构：一个针对中场中的宾语，一个针对右括号中的动词。这由 (16) 中的 c-结构定义所刻画。

#ex(16)[
  #grid(columns: (1.4em, auto), column-gutter: 0.5em, row-gutter: 0.6em, align: (left + top, left + top),
    [a.], [#box[$ "S" arrow.r "DP" _((↑"subj")=↓) quad "VP" _(↑=↓) $]],
    [b.], [#box[$ "VP" arrow.r ( "DP" _((↑"obj")=↓) ) quad ( "VP" _((↑"xcomp")=↓) ) quad ( V̄ _(↑=↓) ) $]],
    [c.], [#box[$ V̄ arrow.r "V" _(↑=↓) quad ( V̄ _((↑"xcomp")=↓) ) $]]
  )
]

对宾语而言，每一层 VP 内嵌都会在 f-结构上增加一层 xcomp 内嵌。对动词而言，每一层 V̄ 内嵌也做同样的事。于是，在树的两个部分都建立起兼容的 xcomp 堆叠。(16b) 中宾语 DP 的可选性，使那些不引入自身宾语的动词得以处理。对这类动词也必须在树的两个部分都引入一层 xcomp，以保持平行结构，这一点至关重要。

交叉序列结构中所涉及的带不定式的宾格动词（accusative with infinitive）被分析为提升到宾语（raising-to-object）动词。例如，屈折动词形式 zag‘看见’获得大致如 (17) 的词汇条目。

#ex(17)[
  #grid(columns: (auto, auto, auto), column-gutter: 1.2em, align: (left + top, left + top, left + top),
    [#text(style: "italic")[zag]],
    [V],
    grid(columns: (auto,), row-gutter: 0.25em, align: left,
      [#box[$(↑ "PRED") = "‘see〈SUBJ,XCOMP〉OBJ’"$]],
      [#box[$(↑ "XCOMP SUBJ") = (↑ "OBJ")$]],
      [#box[$(↑ "XCOMP FORM") = "INF"$]],
      [#box[$(↑ "SUBJ NUM") = "SG"$]],
      [#box[$(↑ "TENSE") = "PST"$]]
    )
  )
]

再补上 DP 规则和其他词汇条目，这一语法片段就给出了像 (18) 这样的分析。

#ex(18)[
  a. #text(style: "italic")[荷兰语]\
  #g1(
    ([…dat], [ik], [twee], [beren], [broodjes], [zag], [smeren.]),
    ([comp], [I], [two], [bears], [sandwiches], [saw], [spread],)
  )\
  ‘……我看见（V1）两头熊（O1）做（V2）三明治（O2）。’
  #v(0.3em)
  #block(width: 100%, breakable: false)[
  b.
  #align(center)[
    #grid(columns: (auto, auto), column-gutter: 1.4em, align: horizon,
      ctreebox(ctree(spread: 1.15,     ([S̄],
    (nd([C], []), ([dat])),
    ([S],
      ([DP], ([ik])),
      ([VP],
        ([DP], ([twee beren])),
            ([VP],
              ([DP], ([broodjes])),
              ([V], ([zag])),
              ([V], ([smeren]))))))
      )),
      fs(
        ("pred", "‘see〈subj,xcomp〉obj’"),
        ("tense", "pst"),
        ("subj", fs(("pred", "‘pro’"), ("num", "sg"))),
        ("obj", fs(("pred", "‘bear’"), ("spec", fs(("pred", "‘two’"))), ("num", "pl"))),
        ("xcomp", fs(
          ("pred", "‘spread〈subj,obj〉’"),
          ("form", "inf"),
          ("subj", ""),
          ("obj", fs(("pred", "‘sandwich’"), ("num", "pl")))
        ))
      )
    )
  ]
  ]
]

不过，尽管这一分析在刻画交叉序列依存方面很成功，如果更一般地把它当作荷兰语句子的模型，就会遇到描写上的问题。Zaenen & Kaplan (1995) 给出了例 (19)，其中涉及两个 V 的并列，而每个 V 都要求中场提供的宾语处于不同层次的 xcomp 内嵌。

#ex(19)[
  #text(style: "italic")[荷兰语（Zaenen & Kaplan 1995: §2.3，例 9）]\
  #g1(
    ([…dat], [Jan], [een], [liedje], [V schreef], [en], [V trachtte], [V te verkopen.]),
    ([comp], [Jan], [a], [song], [wrote], [and], [tried], [sell.teinf],)
  )\
  ‘……扬写了一首歌，并试图把它卖掉。’
]

由于宾语在不同层次的 xcomp 内嵌对应于 Bresnan et al. (1982) 模型中不同的 c-结构，如果使用 LFG 中标准的成分并列处理，例 (19) 就无法得到分析。这将要求共享材料同时获得两个不同的 c-结构。Zaenen & Kaplan (1995) 的替代方案依赖功能不确定性，把宾语连接到所需 xcomp 内嵌层级上的谓词；并依赖功能先序（functional precedence）规则，确保宾语的线性顺序反映其内嵌层级。他们把 (16) 的 VP 和 V 规则替换为 (20)。

#ex(20)[
  #grid(columns: (1.4em, auto), column-gutter: 0.5em, row-gutter: 0.55em, align: (left + top, left + top),
    [a.], [#box[$ "VP" arrow.r "DP"^*_((↑"xcomp"^* "obj")=↓) quad "V"_(↑=↓) $]],
    [b.], [#box[$ "V" arrow.r "V"_(↑=↓) quad ( "V" _((↑"xcomp")=↓) quad ¬((↑"xcomp"^+ "obj") <_f (↑"obj")) ) $]]
  )
]

这一分析放弃了 VP 的嵌套 c-结构，转而采用平结构，这又让我们回到 (15a) 的方向。(20a) 中宾语 DP 上的功能不确定性等式，允许把宾语连接到任意 xcomp 内嵌深度的谓词；而 f-结构连贯性和完整性的普遍原则确保每个宾语恰好与一个谓词匹配。

(20b) 中 V 节点上的功能先序约束，阻止内嵌更深的宾语先于内嵌较浅的宾语。合起来，这些 f-结构约束强制中场宾语与右括号动词之间形成与 Bresnan et al. 分析中 c-结构子树相同的关系。此外，功能不确定性与 LFG 处理成分并列的标准方法之间的相互作用，使我们能够正确处理像 (19) 这样的句子。

Zaenen & Kaplan (1995) 还把功能不确定性与功能先序的结合应用到了瑞士苏黎世德语，那里也观察到交叉序列依存。

#subsubsec[嵌套依存]

那些会产生始终嵌套依存的结构，其分析都来自关于标准德语的 LFG 工作。然而，在这一部分文献中，对不同内嵌层级上多个宾语的构式进行明确讨论的情况很少——也许是因为对这些依存的建模并不被视为特别成问题。因此，我们并不总是完全清楚相关的嵌套依存在这些 LFG 模型中是如何推导出来的。

一些作者假设嵌套的 VP，这相当自然地对应于宾语与动词之间的嵌套依存，即使这一后果并非核心关切。一个例子是 Netter (1988) 的语法片段，他给出了像 (21) 那样的带标注的 c-结构。

#ex(21)[
  a. #text(style: "italic")[德语（Netter 1988: §1，例 C4）]\
  #g1(
    ([…dass], [Leo], [sie], [zu kommen], [gebeten], [hat.]),
    ([comp], [Leo], [her], [come.zuinf], [asked], [has],)
  )\
  ‘……莱奥请她来。’
  #v(0.3em)
  #block(width: 100%, breakable: false)[
  b.
  #ctreebox(ctree(spread: 1.25, (
    [S],
    (nd([DP], [(↑subj)=↓]), (tw([Leo], [Leo]),)),
    (nd([VP], [(↑xcomp)=↓]),
      (nd([NP], [(↑obj)=↓]), (tw([sie], [her]),)),
      (nd([VP], [(↑xcomp)=↓]),
        (nd([V], [↑=↓]), (tw([zu kommen], [come.zuinf]),))),
      (nd([V], [↑=↓]), (tw([gebeten], [asked]),))),
    (nd([V], [↑=↓]), (tw([hat], [has]),))
  )))
  #v(-0.1em)
  #grid(columns: (auto, 1fr, auto, 1fr), column-gutter: 0.35em, [Mf], [#line(length: 100%, stroke: 0.5pt + luma(50))], [rb], [#line(length: 100%, stroke: 0.5pt + luma(50))])
  ]
]

在 Choi (1999) 中也可以看到嵌套的 VP；在那里，(22a) 从句的中场与动词簇组合体将获得 (22b) 给出的结构#footnote[Choi (1999) 没有为这个确切的句子提供树图，但展示了一个结构可比的更复杂例子。此外，Choi (1999) 从未明确论证 VP 中内嵌动词所对应的具体 c-结构。不过，我们可以从那里的例子和讨论推断出这里给出的结构。]。

#ex(22)[
  #text(style: "italic")[德语]\
  a.\
  #g1(
    ([…dass], [der], [Junge], [dem], [Mann], [geholfen], [hat.]),
    ([comp], [the.nom.sg], [boy], [the.dat.sg], [man], [helped], [has],)
  )\
  ‘……那个男孩帮助过那个男人。’
  #v(0.3em)
  #block(width: 100%, breakable: false)[
  b.
  #ctreebox(ctree(spread: 1.3, (
    [S],
    (nd([NP], []), (tw([der Junge], [the.nom.sg boy]),)),
    (nd([VP], []),
      (nd([VP], []),
        (nd([V̄], []),
          (nd([NP], []), (tw([dem Mann], [the.dat.sg man]),)),
          (nd([V], []), (tw([geholfen], [helped]),)))),
      (nd([V], []), (tw([hat], [has]),)))
  )))
  #v(-0.1em)
  #grid(columns: (auto, 1fr, auto, 1fr), column-gutter: 0.35em, [Mf], [#line(length: 100%, stroke: 0.5pt + luma(50))], [rb], [#line(length: 100%, stroke: 0.5pt + luma(50))])
  ]
]

除了嵌套的 VP 结构之外，(22b) 中的树还显示主语出现在 S 中，宾语出现在 VP 内部。任何偏离该结构所暗示的规范词序的情况，都通过把宾语可选地附加到更高位置来建模。Choi (1999) 通过如下对比来论证德语中这种部分构型化的结构：动词及其宾语可以一起在前场实现 (23a)，而动词及其主语似乎不能 (23b)。

#ex(23)[
  #text(style: "italic")[德语（Choi 1999: §2.1，例 12）]\
  a.\
  #g1(
    ([dem], [Mann], [geholfen], [hat], [der], [Junge.]),
    ([the.dat.sg], [man], [helped], [has], [the.nom.sg], [boy],)
  )\
  ‘帮了那个男人的，是那个男孩。’
  #v(0.25em)
  b. \*\
  #g1(
    ([Der], [Junge], [geholfen], [hat], [dem], [Mann.]),
    ([the.nom.sg], [boy], [helped], [has], [the.dat.sg], [man],)
  )\
  ‘帮了那个男人的，是那个男孩。’
]

在 Choi 的分析下，这一对比可以直接得出：假设 VP 与 S 不同，可以放入前场。

这些带有嵌套 VP 的分析原则上可以直接产生我们在德语中发现的嵌套依存模式，但它们没有一个只包含整个右括号、别无其他内容的单一节点。换句话说，它们并不把动词簇本身作为一个成分包含进来。这与上文所看到的交叉序列依存语言（荷兰语、苏黎世德语）的分析形成对比：在那里的分析中，动词簇恰好对应于一个 V 节点。

在 LFG 文献中确实存在为德里语提出的、具有对应于动词簇的 c-结构节点的方案。Berman (2003) 提出了一个突出的此类方案。她基于像 (24) 这样的数据，反对 Choi 关于德语 VP 包含宾语但排除主语的主张；与 (23b) 相反，(24) 是动词与其主语一起在前场实现的成功例子。

#ex(24)[
  #text(style: "italic")[德语（Berman 2003: §3.2.3.2，例 28a）]\
  #g1(
    ([Kinder], [gespielt], [haben], [hier], [noch], [nie.]),
    ([children], [played], [have], [here], [yet], [never],)
  )\
  ‘孩子们从未在这里玩过。’
]

Berman 不再假设主语和宾语分别在 S 和 VP 中有规范位置、只对移位（scrambling）的宾语进行附加，而是完全取消 S，并把中场论元总是附加到 VP 上。此外，Berman 设定动词簇中的动词通过中心词附加（head adjunction）组合。在这一模型下，(23a) 的结构就是 (25)。

#ex(25)[
  #text(style: "italic")[德语]\
  #ctreebox(ctree(spread: 1.25, (
    [VP],
    (nd([DP], []), (tw([der Junge], [the.nom.sg boy]),)),
    (nd([VP], []),
      (nd([DP], []), (tw([dem Mann], [the.dat.sg man]),)),
      (nd([VP], []),
        (nd([V⁰], []),
          (nd([V⁰], []), (tw([geholfen], [helped]),)),
          (nd([V⁰], []), (tw([hat], [has]),)))))
  )))
  #v(-0.1em)
  #grid(columns: (auto, 1fr, auto, 1fr), column-gutter: 0.35em, [Mf], [#line(length: 100%, stroke: 0.5pt + luma(50))], [rb], [#line(length: 100%, stroke: 0.5pt + luma(50))])
]

由于论元与谓词的关联不能再依赖基于位置的语法功能标注，Berman (2003) 论证说，在德语中是由格来负责这一关联。这使用标准条件表达式来建模，即把特定格与特定功能联系起来，例如 (↓case)=acc ⇒ (↑obj)=↓。然而，Berman 没有讨论如何扩展这一标准方法，以普遍允许连贯组合动词的内嵌宾语；也不清楚如何正确地把多个中场宾语投射到嵌在一层或多层 xcomp 之下的 f-结构，而不求助于嵌套的 VP 或功能不确定性#footnote[Berman (2003) 通过（默契地）假设助动词只添加特征而不产生 xcomp 内嵌，部分绕开了这个问题。这意味着，例如 lobte‘赞扬’和 hat gelobt‘赞扬过’的宾语都直接作为 obj 出现在包含它们的 f-结构中。然而，由于并非所有连贯组合的动词都能分析为助动词，而且有些明显有足够的词汇内容来拥有自己的 pred 值，这并没有完全解决问题。]。

我们已经看到，（理想化的）荷兰语模式和德语模式在动词簇中动词的顺序上是镜像。Zaenen & Kaplan (2002) 的方法利用了这一点：他们采用 (20b) 中荷兰语 V 规则的镜像，作为分析德语动词簇的基础 (26)。

#ex(26)[
  #align(center)[#box[$
    "V" arrow.r ( "V" #h(0.3em) (↑"xcomp")=↓ #h(0.3em) ¬((↑"xcomp"⁺ "obj") <_f (↑"obj")) ) #h(0.3em) "V" #h(0.2em) ↑=↓
  $]]
]

和之前荷兰语方案一样，最高的 V 节点直接对应于右括号，功能不确定性解决了中场材料与内嵌动词之间的关系，而无需假设嵌套的 VP。

#subsubsec[变异]

我在本小节开头已经提到，把语言刻画为具有交叉序列依存或嵌套依存是一种过度简化。例如，德语和荷兰语都允许动词簇中元素排序的进一步变异。此外，在苏黎世德语等 CWG 语言中，中场材料和右括号材料可以在一定程度上混合。

在德语中，*Oberfeldumstellung*（Bech 1955/1957: 第 I 卷，§62–§66；另一术语是“助动词翻转”，auxiliary flip）可以出现在三动词组合中，其中 V1 是完成体或被动助动词，V2 本身是一个选择不定式的连贯组合动词。在这一构式中，动词簇的顺序是 V1V3V2，并且对 V2 触发 IPP。比较“规则排序”的 (27a) 与 (27b) 中的 Oberfeldumstellung#footnote[Oberfeldumstellung 也出现在更长的动词簇中。此外，还有一种（可能是区域性的）称为 Zwischenstellung 的构式，其顺序为 V3V1V2。经验讨论与分析见 Cook (2001)。]。

#ex(27)[
  #text(style: "italic")[德语（Cook 2001: §1.4，例 1.31）]\
  a. …dass ich dich kommen gesehen habe.\
  #pad(left: 1.2em)[#g1(([…dass], [ich], [dich], [kommen], [gesehen], [habe.]), ([comp], [I], [you.acc.sg], [come.inf], [seen], [have.prs],))]\
  ‘……我看见你来了。’
  #v(0.25em)
  b. …dass ich dich habe kommen sehen.\
  #pad(left: 1.2em)[#g1(([…dass], [ich], [dich], [habe], [kommen], [sehen.]), ([comp], [I], [you.acc.sg], [have.prs], [come.inf], [see.inf],))]\
  ‘……我看见你来了。’
]

这种词序变体对上述嵌套 VP 模型（即 Netter 1988、Choi 1999）来说是个问题，因为位于动词簇开头的限定动词“打断”了内嵌 VP。在 c-结构节点对应于动词簇的模型中（即 Zaenen & Kaplan 2002、Berman 2003、Clément et al. 2002），捕捉这种变异要容易一些。关于这种变异的分析可见 Clément et al. (2002)（就 c-结构而言）和 Cook (2001)（就句法与信息结构的互动而言）。对瑞士德语方言中动词顺序的 OT-LFG 分析，在 Seiler (2007) 中有所概述。

荷兰语动词簇有所谓的分词爬升（participle climbing）和小品词爬升（particle climbing），指分词和小品词实现于按内嵌递增排序原则所预期的位置左侧。例 (28) 显示了小品词在三动词簇中可以占据的不同位置。

#ex(28)[
  #text(style: "italic")[荷兰语]\
  #g1(
    ([…dat], [Jan], [het liedje], [mee], [zal], [mee], [hebben], [mee-gezongen.]),
    ([comp], [Jan], [the song], [along], [will], [along], [have], [along-sung],)
  )\
  ‘……扬将会跟着这首歌一起唱。’
]

Kaplan & Zaenen (2003) 调整了他们早先的荷兰语中场与动词簇模型，以允许这些以及更多变体，并捕捉 IPP 效应。Poortvliet (2015) 是该模型的进一步发展。

苏黎世德语像荷兰语一样有交叉序列依存，但此外还允许名词性材料与动词性材料混合，如 (29) 所示。

#ex(29)[
  #text(style: "italic")[苏黎世德语]\
  #g1(
    ([…das], [er], [sini], [chind], [wil], [mediziin], [la], [schtudiere.]),
    ([comp], [he], [his], [children], [wants], [medicine], [let], [study],)
  )\
  ‘……他想让他的孩子们学医。’
]

Zaenen & Kaplan (1995) 使用为荷兰语发展的功能先序与功能不确定性的结合来捕捉这些数据。动词性与非动词性材料混合的另一个例子见于标准德语，它允许一种 Oberfeldumstellung 变体，其中 V1 先于 V3 的搭配性名词补足成分。关于这一构式的分析见 Cook (2001)。

#subsubsec[后场]

向上述不同小句 c-结构添加后场材料的两种方式是：1）附加到右边缘的任何节点；2）在相关 c-结构规则右侧包含一个或多个可选子节点。Berman (2003) 使用附加方式，她假设后场占据者（通常是 PP、VP 或 CP）在 VP 层面右向附加。Rohrer (1996)、Clément et al. (2002) 和 Van der Beek (2005) 把后场建模为覆盖整个小句的节点中的一个可选子节点。Zaenen & Kaplan (1995, 2002) 和 Kaplan & Zaenen (2003) 把可选子节点插入覆盖中场／右括号的节点中。

在荷兰语和德语中，不连贯组合动词的非限定补足语出现在后场。在荷兰语中，这类补足语的中场放置是不允许的 (30)，但在德语中是允许的（例如可参见 Rohrer 1996 的例子）。

#ex(30)[
  #text(style: "italic")[荷兰语]\
  #gl(
    cg([Vf], ([Hij],), ([he],)),
    cg([lb], ([had],), ([had],)),
    cg([Mf], ([\*geen auto te kopen],), ([no car buy.teinf],)),
    cg([rb], ([beloofd],), ([promised],)),
    cg([Nf], ([geen auto te kopen],), ([no car buy.teinf],)),
  )\
  ‘他承诺过不买汽车。’
]

为便于从词汇上规定动词是否连贯组合，以及表述对非限定动词补足语的放置限制，Rohrer (1996)、Zaenen & Kaplan (1995, 2002) 和 Kaplan & Zaenen (2003) 把连贯性同选择 xcomp 联系起来，把不连贯性同选择 comp 联系起来。Kaplan & Zaenen (2003) 中相关的 c-结构规则是 (20a) 的扩展，这里以稍微简化的形式作为 (31) 给出。

#ex(31)[
  #align(center)[#box[$
    "VP" arrow.r "DP"^*_"\,(↑ xcomp^* (comp) obj)=↓" quad "V̄" _(↑=↓) quad ( "VP" (↑"xcomp"^* "comp")=↓ )
  $]]
]

最右侧的可选子节点包含后场中的非限定补足语，被指派为 comp#footnote[comp 与 xcomp 的区别在于：补足语是否提供自己的主语（封闭补足语）或否（开放补足语）。由于非限定 comp 没有显性主语，因此它们必须有一个 f-结构主语 pred‘pro’，其解释通过回指控制（anaphoric control）与选择动词的某个论元等同。关于回指控制的讨论，见 Dalrymple (2001: 第 12 章，§3)。]。

规则 (31) 也允许所谓*第三构式*（third construction），这是荷兰语和德语中的一种标记构式：后场中不连贯组合的非限定补足语的依存成分，却在包含它的小句的中场中实现。就词序而言，这一构式因此混合了连贯组合与不连贯组合的属性。第三构式的例子见 (32)。注意 geprobeerd‘尝试’上没有 IPP 效应，这表明我们处理的是不连贯组合。

#ex(32)[
  #text(style: "italic")[荷兰语]\
  #g1(
    ([Hij], [had], [een], [auto], [geprobeerd], [te kopen.]),
    ([he], [had], [a], [car], [tried], [buy.teinf],)
  )\
  ‘他尝试过买汽车。’
]

c-结构规则 (31) 通过基于功能不确定性的中场 DP 语法功能指派来捕捉第三构式：路径中可选的 comp 使它能够触及不连贯组合的补足语#footnote[Kaplan & Zaenen (2003) 并不关注 CP 补足语——即限定补足语小句——但如果这些补足语也被指派为 comp，这里勾勒的第三构式分析就需要进一步约束，以防止把依存成分从限定从属小句中提升到中场。]。德语第三构式的 LFG 分析在 Rohrer (1996) 和 Kaplan & Zaenen (2003) 中有讨论。

#subsec[与左边缘相关的专题]

#subsubsec[话题化]

在动词第二位的 CWG 语言语境中，话题化（topicalization）指的是把材料——特别是并非默认放置在那里的材料——放到前场。粗略地说，话题化就是把任何非本地主语的东西放到前场。无论前场占据者是否为话题，都使用“话题化”这一术语。在德语和荷兰语中，前场都可以由句法范畴和语法功能范围都很广的成分占据。它也是从内嵌小句和短语中提取材料的目标位置。

Berman (2003: 第 6 章) 对德语区分了两种形式上的话题化：取决于前场成分是母小句本地的，还是涉及长距离依存。Berman 依据弱交叉（weak cross-over）的观察引入这一区分，这将在下文第 2.4.2 节讨论。无论哪种情况，前场都是 Spec-CP，其定义是 (33) 中直截了当的 c-结构规则的一部分。

#ex(33)[
  #align(center)[#box[$
    "CP" arrow.r "XP" _(↑ "df" = ↓) quad "C̄" _(↑=↓)
  $]]
]

当从 CP 投射的 f-结构本地材料被放入前场时，Berman 假设格和一致等信息驱动与语法功能的关联，就像在中场中一样——参见前面第 2.1.2 节关于 Berman 模型的讨论，即例 (25) 附近。对于长距离依存，Berman 设定提取位置存在一个语迹（trace），并用一个由内向外（inside-out）的功能不确定性等式标注，以把前场成分的 f-结构——按 (33)，它就是整个小句 f-结构的 df——并入提取位置的 f-结构#footnote[关于使用由内向外功能不确定性对长距离依存建模的更多信息，见 Kaplan 2023 [本卷]。]。

德语有带桥接动词的内嵌动词第二位小句，只要补足语引导词不出现，如 (34a) 所示。从这类内嵌小句中提取也是允许的，条件是在长距离依存所涉及的任何小句中都没有成分占据 Spec-CP（即没有中间小句有前场占据者）。这由 (34b,c) 的对比显示。

#ex(34)[
  #text(style: "italic")[德语（b,c 取自 Berman 2003: §6.2.4，例 23、24）]\
  a.\
  #g1(
    ([Ich], [glaube,], [(\*dass)], [der], [Hans], [sagte], [gestern,], [(\*dass)], [die], [Maria], [hat], [den], [Peter], [eingeladen.]),
    ([I], [believe], [comp], [the.nom], [Hans], [said], [yesterday,], [comp], [the.nom], [Maria], [has], [the.acc], [Peter], [invited],)
  )\
  ‘我认为汉斯昨天说过玛丽邀请了彼得。’
  #v(0.25em)
  b.\
  #g1(
    ([Den], [Peter], [glaube], [ich,], [sagte], [der], [Hans], [gestern,], [hat], [die], [Maria], [eingeladen.]),
    ([the.acc], [Peter], [think], [I,], [said], [the.nom], [Hans], [yesterday,], [has], [the.nom], [Maria], [invited],)
  )\
  ‘彼得，我认为汉斯昨天说过玛丽邀请了他。’
  #v(0.25em)
  c. \*\
  #g1(
    ([Den], [Peter], [glaube], [ich,], [gestern], [sagte], [der], [Hans,], [hat], [die], [Maria], [eingeladen.]),
    ([the.acc], [Peter], [think], [I,], [yesterday], [said], [the.nom], [Hans,], [has], [the.nom], [Maria], [invited],)
  )\
  ‘彼得，我认为汉斯昨天说过玛丽邀请了他。’
]

Berman 用提取的功能不确定性等式上的偏离路径约束（off-path constraint）¬(→df) 来捕捉这一限制。因为在 Berman 的模型中只有 Spec-CP 引入 df#footnote[为使这一点成立，我们需要把 df 理解为不包含 subj，因为主语也可以在小句的其他位置引入。确实，如例子所示，并不禁止主语出现在长距离依存的路径中的任何位置，只要它们不出现在前场。把 df 理解为不包含 subj 的一个不利副作用是，主语在前场的特殊特权（见第 2.2.2 节）将得不到建模。]，这实际上排除了像 (34c) 这样的例子#footnote[不过，考虑下列数据：
  #exu[(i)][
    a. Ich denke hier, Sie sollten etwas präziser sein.\
    #pad(left: 1em)[#g1(([Ich], [denke], [hier,], [Sie], [sollten], [etwas], [präziser], [sein.]), ([I], [think], [here], [you], [should], [somewhat], [precise.comparative], [be],))]\
    ‘我认为，在这里你们应该更精确一些。’
    #v(0.15em)
    b. Hier denke ich, Sie sollten etwas präziser sein.
    #exu[(ii)][
      a. Ich denke, Sie sollten hier etwas präziser sein.\
      ‘我认为，你们在这里应该更精确一些。’
      #v(0.15em)
      b. Hier denke ich, sollten Sie etwas präziser sein.
    ]
  ]
  尽管针对 df 的偏离路径约束排除了 (i b) 作为 (ii) 意义的实现，它并没有阻止 (ii b) 作为 (i) 意义的实现。换句话说，这一偏离路径约束本身并未解释为什么 (ii b) 的内嵌 V1 表明它参与了提取。针对这一批评的一种可能辩护是诉诸某种表达经济性（Economy of Expression）：内嵌 V1 是比内嵌 V2 稍复杂的结构，而这种复杂性对于 (i) 所表达的关系信息而言并不需要。]。

在非 LFG 工作中，Reis (1996) 论证说，像 (34b) 这样的句子只是表面上的提取，实际上涉及插入语构式。Fortmann (2006) 给出了对带桥接动词的德语插入语的 LFG 分析，尽管他没有考虑这里讨论的确切句子类型。

德语允许 VP 的话题化（如上文第 2.1.2.2 节例 23 所讨论），并且在连贯组合的情况下，允许部分 VP 的话题化。例如在 (35) 中，主要动词及其宾格宾语在前场实现，而与格宾语位于中场。

#ex(35)[
  #text(style: "italic")[德语（类似 Nerbonne 1994: 3a）]\
  #g1(
    ([Ein], [Märchen], [erzählen], [wird], [er], [ihr.]),
    ([a], [fairy tale], [tell.inf], [will], [he], [her.dat],)
  )\
  ‘他会给她讲一个童话。’
]

VP 话题化原则上可以用标准机制来建模。例如，在假设连贯组合的动词补足语是 xcomp 并使用由外向内（outside-in）功能不确定性的情况下，像 (36) 这样的 c-结构规则实现了连贯组合 VP 的话题化。

#ex(36)[
  #align(center)[#box[$
    "CP" arrow.r "VP" _(↑"topic"=↓) quad (↑"xcomp"⁺)=↓ quad "C̄" _(↑=↓)
  $]]
]

如果 VP 规则允许部分 VP，那么规则 (36) 对前移 VP 中必须出现哪些材料、哪些材料可以留在原位实现，所规定的并不多。因此，它有可能也捕捉了部分 VP 话题化。Zaenen & Kaplan (2002) 对这样一种直截了当的实现提出了两个问题。第一，在部分 VP 话题化的情况下，整个 VP 的结果 f-结构同时包含话题化材料和原位材料，因此在 f-结构上看不出 VP 的哪一部分被话题化了。这对把信息状态与 f-结构关联起来的信息结构进路来说是个问题。第二，这一进路会错误地允许像 (37) 这样的例子。

#ex(37)[
  #g1(
    ([\* Ihr], [ein], [Märchen], [wird], [er], [erzählen.]),
    ([her.dat], [a], [fairy tale], [will], [he], [tell.inf],)
  )\
  ‘他会给她讲一个童话。’
]

这里，动词前材料被分析为一个无中心词的 VP，而后者一般只允许出现在动词之后#footnote[我意识到这一主张过于宽泛。例如可参见 Müller et al. (2012)，他们在分析德语表面上的多重前场占据时使用了无中心词的前场 VP。不过，讨论这一规则的例外会使我们离这里的主要话题太远。]。

Zaenen & Kaplan (2002) 通过在 Spec-CP 的功能不确定性标注中把合一（unification）替换为包含（subsumption），沿着 (38) 的方向解决了这些问题。

#ex(38)[
  #align(center)[#box[$
    "CP" arrow.r "VP" _(↑"topic"=↓) quad ↓ ⊑ (↑"xcomp"⁺) quad "C̄" _(↑=↓)
  $]]
]

这直接解决了第一个问题，因为 topic 中的信息现在不再包含整个 VP 的 f-结构，而只包含从前场材料投射来的信息。它也解决了第二个问题，因为如 (39) 所示，(37) 这一例子在 topic 下的 f-结构现在不再满足 LFG 的连贯条件——它包含论元，却没有选择这些论元的谓词。

#ex(39)[
  #align(center)[
    #grid(columns: (auto, auto), column-gutter: 0.6em, align: horizon,
      fs(
        ("topic", fs(([obj#sub[θ]], fs(("pred", "‘pro’"))), ("obj", fs(("pred", "‘fairy tale’"))))),
        ("pred", "‘will〈xcomp〉subj’"),
        ("subj", fs(("pred", "‘pro’"))),
        ("xcomp", fs(
          ("pred", [‘tell〈subj,obj,obj#sub[θ]〉’]),
          ("subj", ""),
          ([obj#sub[θ]], fs(("pred", "‘pro’"))),
          ("obj", fs(("pred", "‘fairy tale’")))
        ))
      ),
      $⊑$
    )
  ]\
  #pad(left: 1.5em)[(37) 的 f-结构，违反连贯条件]
]

最后，对完整性条件作考虑包含关系的重述#footnote[“一个 f-结构 𝑔 是完整的，当且仅当它的每个从属 f-结构要么是局部完整的，要么包含 𝑔 的一个局部完整的从属 f-结构”（Zaenen & Kaplan 2002: [24]）。]，就允许了把部分 VP 话题化所产生的 f-结构，如 (40) 所说明。

#ex(40)[
  a.\
  #g1(
    ([Ein], [Märchen], [erzählen], [wird], [er], [ihr.]),
    ([a], [fairy tale], [tell.inf], [will], [he], [her.dat],)
  )\
  ‘他会给她讲一个童话。’
  #v(0.3em)
  b.
  #align(center)[
    #grid(columns: (auto, auto), column-gutter: 0.6em, align: horizon,
      fs(
        ("topic", fs(
          ("pred", [‘tell〈subj,obj,obj#sub[θ]〉’]),
          ("obj", fs(("pred", "‘fairy tale’")))
        )),
        ("pred", "‘will〈xcomp〉subj’"),
        ("subj", fs(("pred", "‘pro’"))),
        ("xcomp", fs(
          ("pred", [‘tell〈subj,obj,obj#sub[θ]〉’]),
          ("subj", ""),
          ([obj#sub[θ]], fs(("pred", "‘pro’"))),
          ("obj", fs(("pred", "‘fairy tale’")))
        ))
      ),
      $⊑$
    )
  ]
]

Berman (2003: §3.3) 通过诉诸 LFG 中表述的向心性（endocentricity）原则，解决了结构上类似 (37) 的例子的不合语法问题；这些原则包括每个词汇范畴都必须有扩展中心词这一约束（Bresnan et al. 2016: §7.2）。在 (37) 中，主要动词 erzählen 和助动词 wird 都不 c-统制前场 VP 中的材料，这使前移的 VP 没有扩展中心词。注意，这一解决方案可能与 Zaenen & Kaplan 的德语小句构想不兼容，因为他们并不假设德语 VP 必然是向心的#footnote[如上文第 2.1 节所述，Zaenen & Kaplan 用标签 S|VP 表示这一范畴。]。

#subsubsec[前场的主语—宾语不对称]

在德语和荷兰语中，主句主语在前场实现方面享有特权。在 LFG 工作中，这可以直接通过在 c-结构上显式地把前场位置标注为 (↑subj)=↓ 来建模（Theiler & Bouma 2012），也可以在假设语法化的话语功能包括主语的前提下，把它标注为 (↑df)=↓（Berman 2003: §3.2.1）#footnote[不过，请参看注 24 的评论，我在那里指出，所讨论的德语内嵌动词第二位小句分析依赖于一个相反的假设，即 subj 不是 df 的一部分。]。在 OT-LFG 框架中，Choi (2001) 设定了一个高排序的约束 Subject-Left，它倾向于主语尽早实现，包括在前场实现。

前场与主句主语之间这种特殊关系的一种体现，是如下对比：

#ex(41)[
  #text(style: "italic")[德语（Meinunger 2007）]\
  Wo ist das Geld?\
  ‘钱在哪里？’\
  a.\
  #g1(([Es], [liegt], [auf], [dem], [Tisch.]), ([it], [lies], [on], [the], [table],))\
  ‘它在桌子上。’
  #v(0.25em)
  b. \*\
  #g1(([Es], [hat], [Bernd], [auf], [den], [Tisch], [gelegt.]), ([it], [has], [Bernd], [on], [the], [table], [put],))\
  ‘贝尔恩德把它放在桌子上了。’
]

虽然弱代词 es 的指称对象在两种情况下具有相同的信息状态，但它似乎只能作为主语、而不能作为宾语出现在前场。这符合上面勾勒的任何一种进路：仅仅作为主语就足以允许出现在前场，但——显然——弱代词 es 与作为前场成分的其他任何信息结构功能都不相容。

然而，对宾语 es 出现在前场的禁令并非绝对。Meinunger (2007 及其中的参考文献) 给出了许多例子，并表明宾语 es 可以出现在前场的条件，与呈现构式（presentational construction）中使用的同形前场虚主语（expletive）的使用条件相吻合。尤其是，小句的主语不应是话题 (42)。

#ex(42)[
  a.\
  #g1(([Es], [hat], [{jemand / \*er}], [geklaut]), ([it], [has], [{someone / \*he}], [stolen],))\
  ‘有人／\*他偷了它。’
  #v(0.25em)
  b.\
  #g1(([Es], [hat], [{jemand / \*er}], [das], [Geld], [geklaut]), ([expl], [has], [{someone / \*he}], [the], [money], [stolen],))\
  ‘有人／\*他偷了钱。’
]

Theiler & Bouma (2012) 通过假设带前场宾语 es 的句子和带前场虚主语 es 的句子有共同来源——后者，即呈现构式——来捕捉这一行为。es 在前场的出现恰好表明主句主语不是话题。这一构式用一个显式提及第一个子节点形式的 c-结构规则来建模。

#ex(43)[
  #align(center)[#box[$
    "CP" arrow.r "NP" _((↓ "form") =_c "es") quad ((↑"subj") σ "df") ≠ "topic" quad ((↑"xcomp"^* "obj")=↓) quad "C̄" _(↑=↓)
  $]]
]

在小句连贯域内任意位置可选地指派给宾语，这正是允许宾语 es 在与呈现构式虚主语相同的情况下出现在前场的原因。虚主语 es 也会出现在其他情形中；见下文第 2.5.1 节。

#subsubsec[左移位]

到目前为止，我们还没有考虑前引场（lead），它在 (1) 的拓扑模型中位于前场之前，我们将其刻画为留给与小句本身联系更松散材料的场。我们可以区分若干以“前引”为目标的左移位现象#footnote[我们同样可以谈论位于尾随场的右移位材料，但由于我们不知道任何关于右移位的 LFG 讨论，本章将忽略这一现象。]。这种对小句的扩展视野提出了两个问题：1）左移位材料与小句的耦合有多紧？2）是否存在一些我们当作前场占据处理的现象，其实更适合分析为带空前场的左移位？

第一个问题在 Zaenen (1996) 中是核心，她研究荷兰语和冰岛语中的对比性左移位（contrastive left dislocation，44b），并追问它应被视为话题化 (44a) 还是悬置话题 (44c)。前者算作小句良好整合的一部分，后者与小句关系较松散。

#ex(44)[
  #text(style: "italic")[荷兰语]\
  a.\
  #g1(([Jan], [wil], [ik], [hier], [nooit], [meer], [zien.]), ([Jan], [want], [I], [here], [never], [again], [see],))\
  b.\
  #g1(([Jan], [die], [wil], [ik], [hier], [nooit], [meer], [zien.]), ([Jan], [dem], [want], [I], [here], [never], [again], [see],))\
  c.\
  #g1(([Jan,], [ik], [wil], [hem], [hier], [nooit], [meer], [zien.]), ([Jan,], [I], [want], [him], [here], [never], [again], [see],))\
  ‘扬，我再也不想在这里见到（他）了。’
]

基于对不同类型左移位材料的范畴约束以及基于约束数据，Zaenen 得出结论：在两种语言中，对比性左移位都与话题化模式相同。她提出一种分析，其中对比性左移位材料使用我们通常为前场话题化材料所假设的同一功能不确定性等式与小句连接。对比性左移位中前场的代词性成分被视为左移位材料的（f-结构）附加语，其本身不直接参与长距离依存。

第二个问题构成 Berman (2003: §7.4) 讨论的基础，其核心是 (45) 所说明的对比。

#ex(45)[
  #text(style: "italic")[德语（Berman 2003: §7.4，例 58–61）]\
  a.\
  #g1(([Dass], [die], [Erde], [rund], [ist,], [(das)], [hat], [ihn], [gewundert.]), ([comp], [the], [earth], [round], [is], [dem.nom], [has], [him.acc], [surprised],))\
  ‘地球是圆的（，那）让他很惊讶。’
  #v(0.2em)
  b.\
  #g1(([Dass], [die], [Erde], [rund], [ist,], [(das)], [hat], [er], [nicht], [gewusst.]), ([comp], [the], [earth], [round], [is], [dem.acc], [has], [he], [not], [known],))\
  ‘地球是圆的，他（那）不知道。’
  #v(0.2em)
  c.\
  #g1(([Dass], [die], [Erde], [rund], [ist,], [\*(dessen)], [war], [sie], [sich], [nicht], [bewusst.]), ([comp], [the], [earth], [round], [is], [dem.gen], [was], [she], [refl], [not], [aware],))\
  ‘地球是圆的，她并没有意识到（那）。’
  #v(0.2em)
  d.\
  #g1(([Dass], [die], [Erde], [rund], [ist,], [\*(darüber)], [hat], [sie], [sich], [gewundert.]), ([comp], [the], [earth], [round], [is], [about.dem], [has], [she], [refl], [surprised],))\
  ‘地球是圆的，她对此感到惊讶。’
]

在 (45a,b) 中，前移的 CP 似乎可以在左移位（带复指）和前场出现（不带复指）之间交替；而在 (45c,d) 中，前移的 CP 必须是左移位。Berman 对一种既有进路给出了 LFG 解释：在这一进路中，这种交替只是表面的，CP 总是左移位。在 (45a,b) 中，区别在于德语中主格和宾格话题可以从前场脱落。无论复指指示代词是否在 c-结构上实现，它的 f-结构存在始终不变，而正是它被指派语法功能。左移位的 CP 与复指代词之间通过回指联系。

#subsubsec[分裂 NP]

德语中的分裂 NP（split NP）构式涉及小句中不同位置上的多个 NP，它们共同描述一个论元。第一个 NP 出现在顶层小句的前场，另一个 NP 出现在更下面的某个位置，可能位于内嵌小句的中场。一个例子是 (46a)。

#ex(46)[
  #text(style: "italic")[德语（Kuhn 2001: §1）]\
  a.\
  #g1(([Ein], [Schwimmbad], [hat], [er], [sich], [noch], [keins], [gebaut.]), ([a], [swimming pool], [has], [he], [refl], [yet], [none], [built.],))\
  ‘他还没有建过游泳池。’
  #v(0.25em)
  b.\
  #g1(([Er], [hat], [sich], [noch], [kein], [Schwimmbad], [gebaut.]), ([he], [has], [refl], [yet], [no], [swimming pool], [built],))\
  ‘他还没有建过游泳池。’
]

两个 NP——ein Schwimmbad 和 keins——的一个显著特征是，它们都具有完整 NP 的形式：第一个 NP 包含中心可数名词的限定词，第二个 NP 使用独立形式 keins‘没有一个’，而不是在 NP 本身实现名词中心时使用的形式 kein‘没有’(46b)。

Kuhn (2001) 提出了一种基于带线性逻辑语义的 LFG 变体的解决方案。从语义上看，小句内部的 NP 是常规的省略 NP；前场 NP 的作用是提供作为先行词的属性。通过假设 NP 的形式完全由 c-结构决定、把两个 NP 视为 c-结构上独立但投射到同一个 f-结构，NP 与形式相关的特征就可以推导出来。

#subsubsec[不对称并列]

Frank (2006) 对德语中的不对称并列难题给出了分析，例如 (47a) 中带前移限定动词的主语空缺（subject gap with fronted finite verb，SGF）并列。

#ex(47)[
  #text(style: "italic")[德语（Frank 2006: §3.2）]\
  a.\
  #g1(([In], [den], [Wald], [ging], [der], [Jäger], [und], [fing], [einen], [Hasen]), ([in], [the.acc], [forest], [went], [the.nom], [hunter], [and], [caught], [a.acc], [hare],))\
  ‘猎人走进森林，抓到一只野兔。’
  #v(0.25em)
  b. \*\
  #g1(([In], [den], [Wald], [ging], [der], [Jäger], [und], [einen], [Hasen], [fing.]), ([in], [the.acc], [forest], [went], [the.nom], [hunter], [and], [a.acc], [hare], [caught.],))\
  ‘猎人走进森林，抓到一只野兔。’
]

乍看之下，这像是一般的主语对称 C 并列。然而事实并非如此，因为前场的 PP 明确是方向性 PP，与第二个并列项的动词不相容。此外，两个并列项之间共享的是第一个并列项中场中的主语，而它所处的 c-结构位置并不能让我们预期这种可能性。

Frank 使用对称 CP 并列规则上的一个可选标注来建模 SGF 并列；该标注把第一个并列项的（语法化）话语功能与整个并列共享，从而也与第二个并列项共享#footnote[这里，语法化的话语功能也包括主语。事实上，在这个构式中，被共享的材料总是会变成主语。]。

#ex(48)[
  #align(center)[#box[$
    "CP" arrow.r "CP" _(↑ ∈ ↓) quad ((↑ "gdf") = (↓ "gdf")) quad "Coord" _(↑=↓) quad "CP" _(↑ ∈ ↓)
  $]]
]

这一额外标注确保第二个并列项中的完整性要求可以得到满足。Frank 还表明，这一方法对 SGF 并列中量化主语的辖域解释作出了正确预测。然而，这一形式解释没有说明为什么第二个并列项不能有前移宾语，如不合语法的 (47b)。对此，Frank 诉诸 SGF 并列的话语结构：第二个并列项被概念化为第一个并列项话语功能域的一部分。如果第二个并列项有前场话题或焦点，那就表明它建立起了自己的话语功能域。

#subsec[与右边缘相关的专题]

#subsubsec[分裂句]

荷兰语的 it-分裂句构式涉及一个中性弱代词（通常是 het‘它’）、一个系词、聚焦材料，以及后场中一个背景化的限定小句。Van der Beek (2005: 第 2 章) 表明，有了这些要素，实际上存在两种不同的分裂构式：不及物分裂句（存在系词加外置补足语小句，49a）和及物分裂句（同一性系词加外置关系从句，49b）。

#ex(49)[
  #text(style: "italic")[荷兰语（Van der Beek 2005: 图 2.4 和 2.1）]\
  a.\
  #g1(([Het], [is], [aan], [hem], [dat], [ze], [denkt.]), ([expl], [is], [on], [him], [compl], [she], [thinks.],))\
  ‘她正在想的是他。’
  #v(0.25em)
  b.\
  #g1(([Het], [zijn], [jouw], [kinderen], [die], [huilen.]), ([it], [are], [your], [children], [rel], [cry],))\
  ‘正在哭的是你的孩子们。’
]

Van der Beek 表明，两种分裂句类型在以下方面还有差异：它们涉及虚主语还是指称性中性代词；它们是否允许 bleken‘似乎’之类的伪系词，还是只允许动词 zijn‘是’的形式；以及中性代词是否必须充当分裂句主语。

Van der Beek 用专门的 c-结构规则来建模两种分裂句类型，以捕捉背景化小句的固定位置，并引入构式特有的标注。例如，这确保了该小句必须位于后场，不能与代词或聚焦材料一起实现为一个成分。在不及物分裂句中，虚主语和补足语小句都投射到 subj 的 f-结构，聚焦材料则与 f-结构中的附加语或斜格位置关联（49a 中的 aan hem‘在他身上’）。在及物分裂句中，关系从句是指称性弱中性代词的附加语，该代词是构式的话题，并且根据聚焦材料的属性充当主语或宾语。两种构式的顶层 c-结构规则如 (50) 所示。

#ex(50)[
  #grid(columns: (1.6em, auto), column-gutter: 0.5em, row-gutter: 0.55em, align: (left + top, left + top),
    [a.], [#box[$ "IP" arrow.r "NP" _((↑"subj")=↓) quad "CP" _((↑"subj")=↓) quad ((↓"type") =_c "that") quad ((↑"focus") = (↑"xcomp"^* { "adj" ∈ | "obl"_θ })) $]\
    #text(size: 8.4pt)[不及物分裂句]],
    [b.], [#box[$ "IP" arrow.r "NP" _((↑"subj")=↓) quad "I" _(↑=↓) quad "CP" _((↓ ∈ (↑"topic adj"))) $]\
    #box[$ ((↑"topic prontype") = "cop") quad ((↓"type") =_c "rel") quad ((↑"focus") = (↑{"subj" | "obj"})) $]\
    #text(size: 8.4pt)[及物分裂句]]
  )
]

CP 投射的 f-结构上的 type 特征把关系从句与以 dat‘那个’引导的补足语小句区分开来。prontype=cop 限制挑出一类特殊的系词代词，它们在形式上是中性第三人称单数（n.3sg），但表现出更广泛的一致，其存在可以依据独立理由得到论证。

#subsubsec[关联代词 es 与外置 CP]

Berman et al. (1998) 和 Berman (2003: 第 8 章) 中讨论的构式也包含一个中性代词和后场中的一个限定小句。在这种情况下，代词和限定小句实现小句主要动词的一个命题性论元，它们可以单独出现 (51a,b)，也可以一起出现 (51c)；在后一种情况下，该代词被称为关联代词（correlative pronoun）。

#ex(51)[
  #text(style: "italic")[德语（Berman et al. 1998: §1，例 1 和 2）]\
  a.\
  #g1(([Hans], [hat], [bedauert,], [daß], [er], [gelogen], [hat.]), ([Hans], [has], [regretted], [that], [he], [lied], [has],))\
  ‘汉斯后悔自己撒了谎。’
  #v(0.2em)
  b.\
  #g1(([Hans], [hat], [es], [bedauert.]), ([Hans], [has], [it], [regretted],))\
  ‘汉斯对此感到后悔。’
  #v(0.2em)
  c.\
  #g1(([Hans], [hat], [es], [bedauert,], [daß], [er], [gelogen], [hat.]), ([Hans], [has], [it], [regretted], [that], [he], [lied], [has],))\
  ‘汉斯后悔自己撒了谎。’
]

两项分析所做的核心建模假设是：该代词是指称性的——无论它是单独出现，还是作为关联代词与限定小句一起出现；而当代词和限定小句单独出现时（51a,b），它们是 obj。然而在关联代词构式 (51c) 中，正是代词具有这一语法功能。限定小句要么被视为对该代词的解释提供进一步的语义限制（Berman et al. 1998；另见上文第 2.2.4 节），要么被视为代词的同位语（Berman 2003）。

Berman (2003) 还继续表明，关联代词 es 的数据范围很广，尽管表面相似，却需要不同的句法分析。例如，Berman 论证说，与上述数据相反，心理动词 stören‘打扰’在 (52) 的带关联代词 es 的情况下有不同的论元结构：当关联代词不出现时，它把限定小句作为主语；当关联代词出现时，它把 es 作为主语、限定小句作为宾语。

#ex(52)[
  #text(style: "italic")[德语（Berman 2003: §8.1，例 2d）]\
  #g1(([…weil], [(es)], [mich], [stört,], [dass], [sie], [den], [Hans], [liebt.]), ([because], [expl], [me], [bothers], [comp], [she], [the.acc], [Hans], [loves.],))\
  ‘……因为她爱汉斯这件事让我烦恼。’
]

#subsec[与依存成分排序相关的专题]

#subsubsec[移位]

中场中的材料可以在一定程度上重新排序。例如，荷兰语允许宾语和副词的不同顺序 (53)。

#ex(53)[
  #text(style: "italic")[荷兰语]\
  #g1(
    ([Anna], [heeft], [de was], [gisteren], [de was], [gedaan.]),
    ([Anna], [has], [the laundry], [yesterday], [the laundry], [done],)
  )\
  ‘安娜昨天洗了衣服。’
]

在德语中，论元本身的顺序也是自由的。例 (54) 展示了一个双及物动词论元的一种顺序，但其他五种可能的论元顺序也都合乎语法。

#ex(54)[
  #text(style: "italic")[德语（Haider & Rosengren 2003: §1，例 1）]\
  #g1(
    ([…dass], [das], [Objekt], [dem], [Subjekt], [den], [ersten], [Platz], [streitig macht.]),
    ([comp], [the.nom], [object], [the.dat], [subject], [the.acc], [first], [place], [competes.for],)
  )\
  ‘……宾语与主语争夺第一名。’
]

一般来说，无论是越过附加语的移位，还是论元之间的移位，都对信息结构效应敏感，并且——与此相关——也对所涉材料的指称形式等敏感。Choi (1999, 2001) 用 OT-LFG 模型解释德语移位和小句局部前移事实，其中规范语法功能排序的约束与信息结构诱发的排序约束相互冲突。Cook & Payne (2006) 给出了德语小句局部词序变异和量词辖域的信息结构解释。Cook (2006) 对一小类双及物动词中偏离默认词序的解释，将在下文第 2.5.2 节讨论。

就中场论元的顺序而言，荷兰语比德语受限得多。不过仍有一些变异。Van der Beek (2005) 给出了对荷兰语与格交替的 OT 解释，其中也涵盖直接宾语与间接宾语排序的变异。Zaenen (1989) 讨论荷兰语体验者动词和双及物动词被动式中宾语越过主语的移位，并论证主题角色（thematic role）的作用。

当宾语和动词分成两组，且二者都按内嵌层级以同样方式排序时，交叉序列依存模式就产生了。上文 (20) 给出的动词簇规则（Zaenen & Kaplan 1995）把内嵌动词排在包含它的动词之前，并通过 f-先序约束显式地把同样顺序强加给宾语。在她关于荷兰语宾语顺序的工作中，Van der Beek (2005: §3.8) 论证说，这一约束应被视为可违反的 OT 约束。一个可选地更高排序的约束偏好第三人称无生命代词在中场中尽早实现。这一约束解释了像 (55) 这样的例子，其中属于内嵌动词的宾语代词先于属于限定动词的宾语。

#ex(55)[
  #g1(
    ([Ik], [zag], [obj:1], [’t], [2], [Jo], [1], [doen], [obj:2.]),
    ([I], [saw], [it], [Jo], [do],)
  )\
  ‘我看见乔做了这件事。’
]

与所有移位一样，这类移位在德语中限制较少，也可以适用于完整 NP，甚至涉及内嵌宾语越过主句主语移位。不过，我不知道有任何与之相关的 LFG 工作#footnote[“内嵌宾语移位”（embedded object shift）是 Van der Beek 对这一类词序变异所用的术语。在关于德语的文献中，这一现象有时被作为长（距离）移位，即越过小句边界的移位来讨论，尽管认为内嵌宾语离开其小句的观点与把连贯组合视为小句合并的构想相冲突。事实上，在 Lee-Schoenfeld (2007) 中，这类移位被视为连贯性因而也是单小句性的标志之一。]。

#subsubsec[弱交叉]

在德语中，移位和话题化与论元之间的约束相互作用，产生像 (56) 这样的数据。注意，语法性判断是相对于例子中给出的同标（co-indexation）而言的。

#ex(56)[
  #text(style: "italic")[德语（Berman 2003, §5.2，例 10a、11b、10d、11d、27、31；下文例 a–d 最初来自 Choi 1995）]\
  a.\
  #g1(([…dass], [jeden#sub[𝑖]], [seine#sub[𝑖]], [Mutter], [mag.]), ([comp], [everyone.acc], [his], [mother], [likes],))\
  ‘……每个人的#sub[𝑖]母亲喜欢每个人#sub[𝑖]。’#footnote[英语似乎需要用被动式才能得到预期的约束。因此，(56a–d) 中的预期读法更自然地表达为“(that) everyone is liked by their own mother”。]
  #v(0.2em)
  b.\
  #g1(([Jeden#sub[𝑖]], [mag], [seine#sub[𝑖]], [Mutter.]), ([everyone.acc], [likes], [his], [mother],))\
  ‘他们的#sub[𝑖]母亲喜欢每个人#sub[𝑖]。’
  #v(0.2em)
  c. \* …dass seine#sub[𝑖] Mutter jeden#sub[𝑖] mag.\
  #pad(left: 1.2em)[#g1(([…dass], [seine#sub[𝑖]], [Mutter], [jeden#sub[𝑖]], [mag.]), ([comp], [his], [mother], [everyone.acc], [likes],))]
  #v(0.2em)
  d. \* Seine#sub[𝑖] Mutter mag jeden#sub[𝑖].\
  #pad(left: 1.2em)[#g1(([Seine#sub[𝑖]], [Mutter], [mag], [jeden#sub[𝑖].]), ([his], [mother], [likes], [everyone.acc],))]
  #v(0.2em)
  e.\
  #g1(([Jeden#sub[𝑖]], [sagte], [sie,], [habe], [seine#sub[𝑖]], [Mutter], [getröstet.]), ([everyone.acc], [said], [she], [has.sbjv], [his], [mother], [consoled],))\
  ‘每个人#sub[𝑖]，她说他们的#sub[𝑖]母亲安慰过（他）。’
  #v(0.2em)
  f. \*\
  #g1(([Jeden#sub[𝑖]], [sagte], [seine#sub[𝑖]], [Mutter,], [habe], [sie], [getröstet.]), ([everyone.acc], [said], [his], [mother], [has.sbjv], [she], [consoled],))\
  ‘每个人#sub[𝑖]，他们的#sub[𝑖]母亲说（她）安慰过（他）。’
]

在同一谓词的依存成分之间，宾语可以约束主语中的代词，只要它先于主语。它是在中场中先于主语 (56a)，还是通过移入前场而先于主语 (56b)，甚至是从内嵌小句中移出 (56e)，都无关紧要。然而，如 (56f) 所示，宾语不能约束上层主语中的代词，即使它先于该主语。

Berman (2003) 使用 Bresnan (1998) 的框架和 Choi (1995) 的观察，表明 (56a–d) 的数据可以这样直接解释：要约束一个代词，算子（operator）必须在语法功能上高于它——这些例子中都不是这种情况——或者在线性上先于它。线性先序约束在 (56a,b) 中得到满足，但在 (56c,d) 中没有。然而，例 (56f) 在这一简单解释下有问题，因为算子先于代词，却不能约束它。

因此，Berman 提议用一个个语迹来分析长距离依存，并把线性先序要求解释为仿佛它包含这个语迹。(56e,f) 中的句子于是如 (57) 所示#footnote[Berman (2003) 假设本地论元以任意顺序附加到 VP。这也适用于语迹——因此宾语语迹可以出现在同小句主语之前。在 (57) 的例子中，我们在 c-结构允许的范围内尽可能早地插入了语迹。]。

#ex(57)[
  a.\
  #g1(([Jeden#sub[𝑖]], [sagte], [sie,], [habe], [𝜖#sub[𝑖]], [seine#sub[𝑖]], [Mutter], [getröstet.]), ([everyone.acc], [said], [she], [has.sbjv], [his.nom], [mother], [consoled],))\
  b. \*\
  #g1(([Jeden#sub[𝑖]], [sagte], [seine#sub[𝑖]], [Mutter,], [habe], [𝜖#sub[𝑖]], [sie], [getröstet.]), ([everyone.acc], [said], [his.nom], [mother], [has.sbjv], [she], [consoled],))
]

在 (57a) 中，算子的语迹先于被约束的代词，因此满足线性顺序要求。然而在 (57b) 中，语迹跟在代词之后；按照 Berman 的定义，这意味着整个算子没有先于代词。这导致带下标读法不可得。

Bresnan et al. (2016: §9.5) 使用几乎相同的框架讨论同样的数据。尽管他们注意到了 (57a) 与 (57b) 之间被约束代词和算子语迹的线性顺序差异，但 (57b) 的不合语法最终是通过把算子的约束域视为谓词 getröstet‘安慰’的 f-结构来解释的，而与算子在母体 f-结构中的 df 角色无关#footnote[相反，Berman (2003: §5.2.6) 明确把算子的约束域视为“扩展到母小句”，因为“它在母小句中充当话语功能”（第 86 页）。]。因此，无需指涉语迹的位置来解释长距离依存数据。按照那一分析，似乎仅凭德语中的弱交叉并不足以成为假设长距离依存涉及语迹的理由。

Dalrymple et al. (2001)#footnote[这篇论文是对 Bresnan (1998) 和 Berman (2003) 基于语迹的提议的回应。后者也在更早的场合发表／流传过，这解释了表面上的时代错置。] 给出了对德语交叉数据的无语迹解释。他们不考察约束算子和被约束代词的线性顺序，而是考察同一谓词的两个依存 f-结构之间的 f-先序关系，其中一个包含算子，另一个包含代词。在 (56f) 中，这些 f-结构兄弟是 sagte 的 subj（包含代词）和 comp（包含算子）。由于后者并不 f-先于前者，约束的线性先序要求没有得到满足。

#subsec[与映射相关的专题]

#subsubsec[德语中“没有主语”的句子]

德语小句句法中的一个反复出现的争论，涉及真正的无主语句是否存在。Berman (2003: 第 4 章) 指出，鉴于以下三点，德语似乎有这种句子：1）在她的分析下，德语没有专门的主语位置；2）德语没有斜格主语（一种常见观点，例如遵循 Zaenen et al. 1985，但与后来的 Eythórsson & Barðdal 2005 相反）；3）存在没有主格的句子，如 (58)。

#ex(58)[
  #text(style: "italic")[德语（Berman 2003: §4.2，例 10a、16b、10d；虚主语的可选性标注由笔者给出）]\
  a.\
  #g1(([…weil], [(\*es)], [getanzt], [wurde.]), ([because], [expl], [danced], [was],))\
  ‘……因为人们在跳舞。’
  #v(0.2em)
  b.\
  #g1(([…weil], [(\*es)], [dem], [Mädchen], [geholfen], [wurde.]), ([because], [expl], [the.dat], [girl], [helped], [was],))\
  ‘……因为这个女孩得到了帮助。’
  #v(0.2em)
  c.\
  #g1(([…weil], [(es)], [mich], [friert.]), ([because], [expl], [me.acc], [freezes],))\
  ‘……因为我冷。’
]

注意，这些句子中的每一个都可以不带虚主语 es 出现，而前两个必须不带它。

Berman 用不含 subj 的论元结构来建模无主语小句，并表明这些情况可以用词汇映射理论（Lexical Mapping Theory，LMT）来分析#footnote[关于词汇映射理论的更多信息，见 Findlay et al. 2023 [本卷]。]。对于上述例子中涉及的谓词，我们有以下 LMT 推导：

#ex(59)[
  #grid(columns: (1.4em, auto), column-gutter: 0.4em, row-gutter: 0.45em, align: (left + top, left + top),
    [a.], [getanzt 　〈agent#sub[[−#text(style: "italic")[o]]] ∅〉　（字面义‘跳舞’，非人称被动）],
    [b.], [geholfen 　〈agent#sub[[−#text(style: "italic")[o]]] ∅, beneficiary#sub[[+#text(style: "italic")[o]]]／dat obj#sub[θ]〉　（‘帮助’，被动，词汇格）],
    [c.], [frieren 　〈experiencer#sub[[+#text(style: "italic")[o]]]／acc obj#sub[θ]〉　（‘感到冷’，主动不及物，词汇格）]
  )
]

那么问题仍然是：为什么 (58a,b) 中不允许虚主语，而 (58c) 中允许？Berman 采纳的分析是，德语动词一致形态足够独特，可以提供主语特征。因此，(58) 中句子的 f-结构都包含主语。这样，德语可以被分析为满足主语条件（Subject Condition），该条件规定每个有谓词的 f-结构都必须包含一个 subj#footnote[这里的主语条件表述针对 f-结构。在其他语境中，例如 Bresnan et al. (2016: §14.4)，主语条件被视为对论元结构的约束。显然，在 Berman 的观点下，这种约束对德语并不成立。]。插入虚主语于是会被排除，因为违反表达经济性。由此可知，像 (58c) 中的可选 es 是被选择的：像 frieren 这样的动词有像 (60) 那样的备选规定。

#ex(60)[
  #grid(columns: (auto, auto), column-gutter: 1.0em, align: (left + top, left + top),
    [#text(style: "italic")[frieren]],
    [#box[$(↑ "PRED") = "‘be-cold〈obj"#sub[θ]"〉subj’"$] #linebreak() #box[$(↑ "SUBJ FORM") =_c "es"$]]
  )
]

#subsubsec[变异的映射解释]

Zaenen (1993) 关注荷兰语中非宾格／非作格（unaccusative/unergative）区分的性质。刻画荷兰语非宾格性的一个挑战是，它不仅适用于不及物动词，也适用于一小类及物体验者动词。考虑 (61) 中的例子，它展示了两个不及物动词、两个体验者为宾语的及物动词，以及一个体验者为主语的及物动词。这里把选择 zijn‘是’而非 hebben‘有’作为完成体助动词，视为非宾格性的反映。

#ex(61)[
  #text(style: "italic")[荷兰语]\
  #grid(columns: (1.2em, auto, auto), column-gutter: 0.5em, row-gutter: 0.3em, align: (left + top, left + top, left + top),
    [a.], [Zij \*is／heeft gewerkt.], [#text(size: 8.2pt)[Zij she; \*is is／heeft has; gewerkt worked]],
    [b.], [Zij is／\*heeft gestorven.], [#text(size: 8.2pt)[Zij she; is is／\*heeft has; gestorven died]],
    [c.], [Zij \*zijn／hebben haar geïrriteerd.], [#text(size: 8.2pt)[Zij they; \*zijn are／hebben have; haar her; geïrriteerd irritated]],
    [d.], [Zij zijn／\*hebben haar bevallen.], [#text(size: 8.2pt)[Zij they; zijn are／\*hebben have; haar her; bevallen pleased]],
    [e.], [Zij \*is／heeft hen gevreesd.], [#text(size: 8.2pt)[Zij she; \*is is／heeft has; hen them; gevreesd feared]]
  )
]

Zaenen 表明，可以对非宾格性给出语义相关物，并讨论哪些现象可以直接与荷兰语的非宾格性关联（即助动词选择、完成分词的前置定语用法），哪些只是间接关联（非人称被动的不可能性）。她的分析以 LMT 的一个变体形式化，该变体不依赖主题角色来确定谓词论元的内在分类。相反，Zaenen 用以下简单规则把 Dowty (1991) 的原型角色（proto-roles）引入 LMT：一个参与者若具有的原型施事属性多于原型受事属性，就标记为 [−o]；否则该参与者标记为 [−r]。这一 LMT 备选方案被进一步展开，以允许为 (61) 中的数据推导出语法功能指派：使用 hebben‘有’的例 (61a,c,e) 中的主语来自内在的 [−o] 标记，而使用 zijn‘是’的 (61b,d) 中的主语来自内在的 [−r]。助动词的选择可以通过指涉主语的内在标记来正确建模。Kordoni (2003) 讨论用 Zaenen 的映射理论来分析德语处所交替（locative alternation）#footnote[应当注意，Dowty (1991) 用原型角色深入讨论了英语的处所交替。]。

另一种被表明由影响映射的词汇语义差异所驱动的变异，是德语中所谓“高”与“低”与格。虽然德语中场中的论元很容易移位，但仍存在一个无标记顺序；这可以通过研究信息结构和量词辖域属性来检测。在宾语之间，无标记顺序一般是 dat 先于 acc (62；“高与格”)。然而，少数动词显示 acc 先于 dat (63；“低与格”)，还有几个动词两种顺序似乎都无标记。在例子中，上标 M 标示标记变体。

#ex(62)[
  #text(style: "italic")[德语（Cook 2006: §1，例 1–2）]\
  a.\
  #g1(([Es], [hat], [ein], [Mann], [einem], [Kind], [ein], [Buch], [geschenkt.]), ([expl], [has], [a.nom], [man], [a.dat], [child], [a.acc], [book], [given],))\
  ‘一个男人送给一个孩子一本书（作为礼物）。’
  #v(0.2em)
  b. #super[M] Es hat ein Mann [ein Buch] [einem Kind] geschenkt.
]

#ex(63)[
  a. #super[M]\
  #g1(([Es], [hat], [ein], [Polizist], [einer], [Gefahr], [einen], [Zeugen], [ausgesetzt.]), ([expl], [has], [a.nom], [policeman], [a.dat], [danger], [a.acc], [witness], [exposed],))\
  ‘一名警察把一名证人暴露在危险之中。’
  #v(0.2em)
  b. Es hat ein Polizist [einen Zeugen] [einer Gefahr] ausgesetzt.\
  #pad(left: 1.2em)[‘一名警察把一名证人暴露在危险之中。’]
]

Cook (2006) 表明，不同的无标记顺序可以与词汇语义差异联系起来，而这些差异又引起主题交替。对于交替动词，她表明不同词序偏好不同的读法，这与一般的词汇语义观察一致。所有意义／词序都涉及一个施事和一个受事／客体，按照标准 LMT 假设，它们分别映射到 subj 和（宾格）obj。此外，dat-acc 顺序与一个受益／受损角色相关，它映射到一个（与格）obj#sub[θ]。而 acc-dat 顺序则涉及第三个参与者，它是一个目标或处所，映射到一个（与格）obl#sub[θ]。Cook 论证说，德语中场中补足语的无标记顺序是 obj#sub[θ]-obj-obl#sub[θ]。

因此，表面上的词序变异，从语法功能无标记顺序的角度看，其实是一种固定词序。Cook 把她的解释扩展到了不同与格与 kriegen 被动式的相容性：该被动式可用于一部分动词，以把与格论元提升为主语。

#subsubsec[反身动词的及物性]

德语和荷兰语中由词汇条件决定的反身动词出现在一系列情形中。德语中的简单反身词 sich 和荷兰语中的 zich，例如出现在有同指论元的及物动词小句中 (64a)/(65a)#footnote[梳理类动词（grooming verbs）属于一个更大的及物动词类别，这一类别例外地允许简单反身词。一般来说，复杂反身词 zichzelf／sich selbst 可用于在及物动词中实现反身宾语。这一例外正是把这些反身词视为词汇上规定的依据。]，出现在反使成（anticausative）(64b)/(65b) 中，以及出现在固有反身动词中 (64c)/(65c)。

#ex(64)[
  #text(style: "italic")[德语]\
  a. Max rasiert sich.　‘马克斯刮脸。’\
  #pad(left: 1.2em)[#g1(([Max], [rasiert], [sich.]), ([Max], [shaves], [refl],))]
  #v(0.15em)
  b. Die Tür öffnet sich.　‘门开了。’\
  #pad(left: 1.2em)[#g1(([Die], [Tür], [öffnet], [sich.]), ([the], [door], [opens], [refl],))]
  #v(0.15em)
  c. Max schämt sich.　‘马克斯感到羞愧。’\
  #pad(left: 1.2em)[#g1(([Max], [schämt], [sich.]), ([Max], [is.ashamed], [refl],))]
]

#ex(65)[
  #text(style: "italic")[荷兰语]\
  a. Max scheert zich.\
  #pad(left: 1.2em)[#g1(([Max], [scheert], [zich.]), ([Max], [shaves], [refl],))]
  #v(0.15em)
  b. De deur opent zich.\
  #pad(left: 1.2em)[#g1(([De], [deur], [opent], [zich.]), ([the], [door], [opens], [refl],))]
  #v(0.15em)
  c. Max schaamt zich.\
  #pad(left: 1.2em)[#g1(([Max], [schaamt], [zich.]), ([Max], [is.ashamed], [refl],))]
]

在一项关于反身化的对比研究中，Sells et al. (1987) 区分了三种及物性：1）c-结构及物性——反身词是独立成分；2）f-结构及物性——句法谓词选择一个 obj；3）语义及物性——论元的指称同一性是偶然的。有趣的是，德语和荷兰语的简单反身词得到不同分析：二者在 c-结构上都被视为及物的，在语义上都是不及物的；但 Sells et al. 把德语反身词分析为 f-结构上不及物，而把荷兰语反身词分析为 f-结构上及物。这基于 (66) 中的对比：德语反身词可以出现在非人称被动式中，而它的非反身对应形式则被排除。反身词因此与不及物动词模式一致。荷兰语对应形式不合语法，这似乎表明荷兰语反身词与及物动词模式一致。

#ex(66)[
  a. #text(style: "italic")[德语（Sells et al. 1987: §2.4，例 74）]\
  #g1(([Jetzt], [wird], [{sich / \*ihn}], [aber], [gewaschen!]), ([now], [is], [{refl / \*him}], [however], [washed!],))\
  ‘但现在该洗一洗你自己了！’　非：‘……洗他！’
  #v(0.25em)
  b. #text(style: "italic")[荷兰语]\
  #g1(([\* Nu], [wordt], [(er)], [{zich / hem}], [gewassen!]), ([now], [is], [(expl)], [{refl / him}], [washed!],))\
  ‘但现在该洗一洗你自己了！’
]

Sells et al. (1987) 用一个词汇规则来建模像 (64a)、(65a) 这样的反身词，该规则把及物动词（在上述三种意义上）映射为反身动词。对于德语，这涉及去除宾语位置，并用“一个特征 F”标记谓词，强制它们与反身成分组合#footnote[反身词本身带有约束等式来检查这个特征 F，以确保它只与经历了反身化的谓词组合。不过，文章中并未说明如何在技术上强制反身词的出现。一个解决方案是让动词和反身词作为共同中心词（co-heads），用约束等式检查彼此的存在。]。由此产生的不及物动词随后可以作为非人称被动式词汇规则的输入。对于荷兰语，反身化规则把主题宾语移到一个非主题的宾语位置，并标记为由简单反身词填充。

Sells et al. 的分析关键依赖于用词汇规则来处理映射。现代 LFG 工作会依赖 LMT 的一个变体。这样，(66) 中的数据也会获得不同的地位，因为 LMT 不把（非人称）被动式建模为一个施加于另一规则输出之上的规则。Alencar & Kelling (2005) 提出用 LMT 分析 (64a–c) 中的全部数据，并明确拒绝 (66) 中对比的重要性。相反，他们提供额外数据支持如下结论：德语反身词在 f-结构上是及物的。他们对上述 (64) 数据的 LMT 分析概括在 (67) 中。

#ex(67)[
  #grid(columns: (1.4em, auto), column-gutter: 0.4em, row-gutter: 0.45em, align: (left + top, left + top),
    [a.], [rasieren／öffnen　〈agent#sub[[−#text(style: "italic")[o]]] subj, theme#sub[[−#text(style: "italic")[r]]] obj〉　（‘刮脸’／‘打开’，及物）],
    [b.], [(sich) rasieren　〈agent#sub[𝑖]#sub[[−#text(style: "italic")[o]]] subj#sub[𝑖], theme#sub[𝑖]#sub[[−#text(style: "italic")[r]]] obj#sub[𝑖]#text("[refl]")〉　（‘刮脸’，及物的反身形式）],
    [c.], [(sich) öffnen　〈theme#sub[𝑖]#sub[[−#text(style: "italic")[r]]] subj#sub[𝑖]〉#sub[𝑖]#sub[[−#text(style: "italic")[r]]] obj#sub[𝑖]#text("[refl]")　（‘打开’，反使成）],
    [d.], [(sich) schämen　〈theme#sub[𝑖]#sub[[−#text(style: "italic")[r]]] subj#sub[𝑖]〉#sub[𝑖]#sub[[−#text(style: "italic")[r]]] obj#sub[𝑖]#text("[refl]")　（‘感到羞愧’，固有反身）]
  )
]

在后两种情况下，反身词是虚主语#footnote[用下标表示反身性的记法取自该论文。注意，由于它们也出现在虚主语上，这些下标不应解释为语义同指。]。

#sec[名词领域的 LFG 分析]

#subsec[名词成分的总体形态]

在 LFG 中，CWG 名词领域受到的关注比小句领域少得多。更详细地研究名词领域的作者都假设 DP 分析（Berman & Frank 1996, 第 I 部分第 3 章；Dipper 2003, 第 7 章；Strunk 2004, 2005）。名词成分的总体形态由 (68) 中熟悉的表示来刻画。

#ex(68)[
  #ctreebox(ctree(spread: 1.25, (
    [DP],
    ([…]),
    (nd([D], [↑=↓]),
      (nd([D], [↑=↓]),
        (nd([NP], [↑=↓]),
          ([…]),
          (nd([N], [↑=↓]),
            (nd([N], [↑=↓]), ([…]))))))
  )))
]

在 Spec-DP 中可以出现前限定词（荷兰语：al die mensen‘所有那些人’）、前位属格（即非代词性领属成分；德语：Karls Auto‘卡尔的车’）以及非属格的前位领属者（低地萨克森语：de’n Jung sien Vadder，字面义“那男孩他的父亲”）等成分。关于更复杂的例子，请参看下文第 3.2.1 节对领属成分的讨论。D 容纳限定词和代词，尽管 Dipper (2003) 把真正的代词（与类限定词代词相对）指派给范畴 Pron，它是 D 的唯一子节点。

NP 主要包含词汇材料。在 Dipper (2003: 第 7 章，理论讨论) 中，形容词性量词类（见下文第 3.2.2 节）出现在 Spec-NP，而其他定语形容词作为 N 的姐妹节点出现。不过，Berman & Frank (1996) 假设定语形容词左向附加到 NP（未在示意树中显示），而斜格补足语和小句补足语则位于右侧的 Comp-NP。

这一总体图景在 Dipper (2003: 第 8 章，计算实现) 和 Dipper (2005) 中略有不同，它们描述的是一个平的 DP/D；在这一分析下，前限定词、限定词、前位属格和形容词性量词（即上 (68) 中 Spec-DP、D 和 Spec-NP 中的材料）都作为 NP 的姐妹节点出现#footnote[这一分析有一个明确目标，即“作为稳健而高效实现的基础”（Dipper 2005: 101），但它作为理论主张的地位仍有点不清楚。在一个更偏理论的框架中是否会偏好更深／不同的分析，以及这种平结构是否主要应被看作一种更深结构在操作层面的实现，这些问题可惜都没有被讨论。]。

#subsec[名词短语句法专题]

#subsubsec[低地萨克森语的领属结构]

低地萨克森语除其他形式外，还有 (69–71) 所说明的一系列领属构式。

#ex(69)[
  #text(style: "italic")[低地萨克森语（Strunk 2004: §2.2，例 2.52 和 2.84）]\
  a. #g1(([sienen], [Weg]), ([his.m.sg.acc], [way],))　‘他的路’
  #v(0.2em)
  b. #g1(([jeedeen], [Oort], [kreeg], [sienen], […]), ([every], [kind], [got], [his.m.sg.acc], […],))\
  #pad(left: 1.2em)[‘每种都得到了它自己的，……。’]
]

#ex(70)[
  #text(style: "italic")[低地萨克森语（Strunk 2004: §2.3，例 2.112 和 2.177）]\
  a. #g1(([de’n], [Jung], [sien], [Vadder]), ([the.m.sg.acc], [boy], [his.m.sg.nom], [father],))　‘那男孩的父亲’
  #v(0.2em)
  b. #g1(([Korl], [sien]), ([Korl], [his.n.sg.nom],))　‘科尔的’
]

#ex(71)[
  #text(style: "italic")[低地萨克森语（Strunk 2005: §6，例 61）]\
  #g1(([Hinnerk=s], [Huss], [iss], [groote], [den], [Antje=s.]), ([Hinnerk=poss], [house], [is], [bigger], [than], [Antje=poss],))\
  ‘辛纳克的房子比安切的大。’
]

例 (69a) 包含一个领属代词，与表示领有物的名词组合。领属者以领属代词的指称对象形式回指给出。例 (70a) 是领属复现（possessive doubling）的情况：和前面一样，我们有一个领属代词和一个名词，但现在领属代词前面直接有一个宾格名词性成分，明确提供领属者。最后，(71) 中的第一个领属表达是带 -s 标记的名词性成分实现领属者，后跟无标记的领有物。(69b)、(70b) 以及 (71) 中的第二个领属表达表明，在每一种这类构式中，领有物都可以省略。

Strunk (2005)#footnote[Strunk (2004) 是这项工作的早期版本，包含大量关于低地萨克森语领属结构的材料。] 用一种统一的方式对三种构式建模，关键依赖于可选的 pred‘pro’ 值，以捕捉显性实现的指称信息量的差异。他假设领属代词的词条大致如 (72a)，领属附着词如 (72b)，以及 DP 的顶层规则 (72c)。

#ex(72)[
  #grid(columns: (auto, auto, auto), column-gutter: 1.0em, row-gutter: 0.55em, align: (left + top, left + top, left + top),
    [a.],
    [#text(style: "italic")[sien]],
    [#grid(columns: (auto,), row-gutter: 0.25em, align: left,
      [D],
      [#box[$((↑ "PRED") = "‘pro-of〈poss〉’")$]],
      [#box[$(↑ "AGR") = "m.sg"$]],
      [#box[$(↑ "CASE") = "nom"$]],
      [#box[$((↑ "POSS PRED") = "‘pro’")$]],
      [#box[$(↑ "POSS MARKING") = "+"$]],
      [#box[$(↑ "POSS AGR") = "m.3sg"$]],
      [#box[$(↑ "POSS CASE") = "acc"$]]
    )],
    [b.],
    [#text(style: "italic")[=s]],
    [#grid(columns: (auto,), row-gutter: 0.25em, align: left,
      [D],
      [#box[$((↑ "PRED") = "‘pro-of〈poss〉’")$]],
      [#box[$(↑ "POSS MARKING") = "+"$]]
    )],
    [c.],
    [DP],
    [#box[$"DP" arrow.r "DP" _((↑ "poss")=↓) quad (↑ "POSS MARKING") =_c "+" quad "D" _(↑=↓)$]]
  )
]

领属代词的词条约束两个“区域”：第一个约束它作为中心词的 DP（领有物）的 f-结构 ↑，第二个约束领属者的 f-结构 (↑poss)。两个区域都有一致约束，(↑) 来自屈折形态，(↑poss) 来自代词词根的选择。两个区域还各有一个可选的等式，把 pred 定义为代形式。满足这些约束的四种方式对应于 (69) 和 (70) 中的四种情况。最后，Strunk (2005) 把领属 -s 分析为一个也位于 D 的附着词。像领属代词一样，这个附着词可以带 NP 中的领有物或不带领有物实现。与代词不同的是，它必须由提供领属者的 DP 前置，这解释了该词条中为什么缺少可选的 (↑poss pred)=‘pro’。

Berman & Frank (1996) 和 Dipper (2003) 讨论标准德语的前位属格领属构式，例 (73a)。与上文为（也许只是表面上）类似的低地萨克森语领属 -s 给出的 D 中附着词分析相反，这些作者把前位材料完全放在 Spec-DP 中。Berman & Frank (1996) 还处理口语德语中的领属复现构式，它涉及前位与格#footnote[Kasper (2014: 58–59) 把前位与格领属称为“一种完全不见于标准德语、但几乎见于所有区域变体／方言的非标准德语［构式］”。Berman & Frank (1996) 把前位与格与前位属格一起讨论，并指出前者“不过更可能出现在口语中”（第 59 页）。]，见 (73b)。与上文为低地萨克森语对应形式提出的分析一样，（现在带与格标记的）领属者位于 Spec-DP，领属代词位于 D。

#ex(73)[
  #text(style: "italic")[德语（Berman & Frank 1996: §3.1.2，例 136、141）]\
  a. #g1(([Peters], [(\*das)], [Haus]), ([Peter’s], [the], [house],))　‘彼得的房子’
  #v(0.2em)
  b. #g1(([der], [Frau], [\*(ihr)], [Haus]), ([the.f.sg.acc], [woman], [her], [house],))　‘那女人的房子’
]

在 Berman & Frank 提出的分析中，德语前位属格与前位与格的主要结构差异在于：前者要求 D 为空 (73a)，而后者要求 D 被填充 (73b)。一个关于中心词实现的二元特征被用来控制这一点。

#subsubsec[变格与量词的地位]

在德语 DP 内部，限定词、形容词和名词在性、数和格上表现一致。变格（declension）是另一个一致维度，存在于限定词和形容词之间。限定词有内在的变格类别：它们可以归类为屈折的（强变格）、无屈折的或混合的。在后一种情况下，有些格子是屈折／强的，另一些则不是。另一方面，屈折形容词有强变格（形态更显著）和弱变格（形态较不显著）范式。形容词变格以如下方式与限定词的内在变格类别一致：

#ex(74)[
  #grid(columns: (auto,), row-gutter: 0.25em,
    [屈折（强）限定词：弱形容词],
    [无屈折或无（零）限定词：强形容词]
  )
]

这一现象由 (75–76) 说明。为便于阐述，我们明确标出屈折变化，并用零语素标记无屈折。注意 ein 是混合变格类的成员，既以屈折形式 (75b) 出现，也以无屈折形式 (76b) 出现。

#ex(75)[
  #text(style: "italic")[德语（数据来自 Dipper 2005: §3.2，呈现方式／注解有改动）]\
  a. #g1(([d-er], [süß-e], [rot-e], [Wein]), ([the-m.sg.nom], [sweet-weak.sg.nom], [red-weak.sg.nom], [wine(m)],))\
  b. #g1(([ein-em], [süß-en], [Wein]), ([a-m.sg.dat], [sweet-weak.sg.dat], [wine(m)],))
]

#ex(76)[
  a. #g1(([süß-er], [rot-er], [Wein]), ([sweet-strong.m.sg.nom], [red-strong.m.sg.nom], [wine(m)],))\
  b. #g1(([ein-∅], [süß-er], [Wein]), ([a-m.sg.nom], [sweet-strong.m.sg.nom], [wine(m)],))
]

完全不变格的限定词（例如 allerlei‘各种’，solcherlei‘诸如此类’）不属于强变格类；完全不变格的形容词（lila‘紫色’，rosa‘粉色’）在强／弱变格之间是有歧义的。

Dipper (2005) 用如下方式对变格事实建模：从 DP 投射的 f-结构有一个特征 decl，其值在强限定词中等同于 st-det，在强形容词中等同于 st-adj。这捕捉了二者从不同时出现这一事实。弱形容词通过 #box[$"decl" =_c "st-det"$] 约束包含它的 DP 的 f-结构，因此只与强限定词共现。无屈折的形容词和限定词则完全不约束 decl 特征。

如 (75a) 和 (76a) 所示，当 DP/NP 包含多个形容词时，它们显示相同的变格。Dipper (2005) 利用这一事实来处理像 alle‘所有’和 mehrere‘多个’这类量词的范畴地位问题——很难确定它们是限定词还是形容词。通过考察量词出现时形容词性材料的变格，Dipper 能够清楚地区分类限定词量词和类形容词量词。

#subsubsec[介词—限定词缩合]

德语有许多词汇性介词—限定词（P-D）缩合形式，如 zum‘到……（与格）’和 vom‘从……（与格）’，如 (77) 所示。

#ex(77)[
  a. #g1(([zum], [König]), ([to.the.m.sg.dat], [king],))　‘到国王那里’
  #v(0.2em)
  b. #g1(([vom], [Bürgermeister], [seinem], [Gehalt]), ([of.the.m.sg.dat], [mayor], [his.n.sg.dat], [salary],))\
  #pad(left: 1.2em)[‘市长的薪水（中的一部分）’]
]

在 Berman & Frank (1996) 中，P-D 缩合被处理为介词，它们不仅以类似 P 的方式约束其宾语 DP——它必须具有给定格——而且以类似 D 的方式约束它——它被标记为定指并具有一定的一致特征。最重要的是，宾语 DP 本身不能实现自己的 D。这使用在领属成分分析中也用过的二元中心词实现特征来强制实施，概述于上文第 3.2.1 节。

例 (77b) 表明这一图景过于简单：这里，类 D 属性并不约束宾语 DP，而是约束该 DP 的前位与格。正是在这个前位与格内部，D 未被实现，而不是在宾语 DP 本身中——该 DP 的 D 由 seinem 填充。因此，关于 P-D 缩合的正确概括必须包括：缩合中固有的 D 对应于宾语 DP 中最左侧的 D，而不必是宾语 DP 的中心词。Wescoat (2007) 用“词汇共享”（lexical sharing）给出了恰好处理这些要点的分析。在 Wescoat 的词汇共享模型中，一个词汇终端可以对应于多个相邻的前终端。对 (77b) 的稍微简化的分析见 (78)。

#ex(78)[
  #align(center)[
    #canvas(length: 1cm, {
      let edge(a, b) = draw.line(a, b, stroke: 0.6pt + luma(40))
      let node(x, y, body) = draw.content((x, y), text(size: 9.2pt, body), anchor: "north")
      let ann(x, y, body) = draw.content((x, y), box(fill: white, inset: (x: 0.06em, y: 0.02em))[#text(size: 6.8pt, align(center, body))], anchor: "center")
      let term(x, y, word, gloss) = {
        draw.content((x, y), text(size: 9.0pt, word), anchor: "north")
        draw.content((x, y - 0.4), text(size: 8.1pt, fill: luma(82), gloss), anchor: "north")
      }
      // 节点
      node(5.6, 9.2, [PP])
      node(1.8, 6.2, [P])
      node(7.6, 6.2, [DP])
      node(4.2, 4.6, [DP])
      node(4.0, 2.8, [D])
      node(5.5, 4.6, [NP])
      node(8.2, 4.6, [D])
      node(9.8, 4.6, [NP])
      // 树枝
      edge((5.6, 8.85), (1.8, 6.2))
      edge((5.6, 8.85), (7.6, 6.2))
      edge((7.6, 5.85), (4.2, 4.6))
      edge((7.6, 5.85), (8.2, 4.6))
      edge((7.6, 5.85), (9.8, 4.6))
      edge((4.2, 4.25), (4.0, 2.8))
      edge((4.2, 4.25), (5.5, 4.6))
      edge((1.8, 5.85), (1.8, 1.3))
      edge((4.0, 2.45), (1.8, 1.3))
      edge((8.2, 4.25), (8.2, 1.3))
      edge((9.8, 4.25), (9.8, 1.3))
      edge((5.5, 4.25), (5.5, 1.3))
      // 功能标注
      ann(3.25, 8.05, [↑=↓\ (↓ obj case)=dat\ (↓ pred)=‘von〈obj〉’])
      ann(6.85, 7.95, [(↑ obj)=↓])
      ann(5.75, 5.7, [(↑ poss)=↓])
      ann(8.2, 5.35, [↑=↓])
      ann(9.3, 5.45, [↑=↓])
      ann(4.75, 3.55, [↑=↓\ (↓ spec)=the\ (↓ case)=dat\ (↓ agr)=m.sg])
      ann(4.95, 5.0, [↑=↓])
      // 终端与逐词释义
      term(1.8, 1.3, [vom], [of.the.m.sg.dat])
      term(5.5, 1.3, [Bürgermeister], [mayor])
      term(8.2, 1.3, [seinem], [his.n.sg.dat])
      term(9.8, 1.3, [Gehalt], [salary])
    })
  ]\
  #pad(left: 1.5em)[‘市长的薪水（中的一部分）’]
]

由 vom 投射出的前终端必须相邻，这解决了上述问题：关于 P-D 缩合的概括需要指涉宾语 DP 的左边缘。在论文中，Wescoat 进一步描述了宾语 DP 内部所投射 D 的功能约束。

#subsubsec[格的不确定性]

德语名词屈折范式呈现普遍的同形合并。这些同形形式要么是有歧义的（ambiguous），要么是不确定的（indeterminate）。有歧义的形式可以用在不同语境中，但一次只能处于一个范式格子中。因此，(79) 中的 sie 在孤立时是复数“他们”和阴性单数“她”之间的歧义形式，可以按任一种方式使用 (79a,b)，但不能同时兼作二者 (79c)。不确定形式则可以好像同时处于不同格子中那样运作。例如，Papageien‘鹦鹉’在格上是不确定的，可以同时被选作宾格宾语和与格宾语 (80)。

#ex(79)[
  a. #g1(([Sie], [hilft], [Papageien.]), ([she], [helps], [parrots],))\
  #pad(left: 1.2em)[‘她帮助鹦鹉。’]
  #v(0.15em)
  b. #g1(([Sie], [helfen], [Papageien.]), ([they], [help], [parrots],))\
  #pad(left: 1.2em)[‘他们帮助鹦鹉。’]
  #v(0.15em)
  c. \* Sie hilft und helfen Papageien.
]

#ex(80)[
  a. #g1(([Sie], [hilft], [Papageien.]), ([she], [helps], [parrots.dat],))\
  b. #g1(([Sie], [findet], [Papageien.]), ([she], [finds], [parrots.acc],))\
  c. Sie findet und hilft Papageien.\
  #pad(left: 1.2em)[‘她找到并帮助鹦鹉。’]
]

虽然对特征的简单析取定义等式就足以处理有歧义的情况，但这不足以实现不确定性，因为析取并不改变特征一次只能有一个值这一事实。Dalrymple et al. (2009) 把不确定特征表示为二元特征的集合，范式维度中的每个值各有一个二元特征。与某个值的相容性表示为正向规定的析取，不相容性表示为负向规定。两个词条规定示例如 (81)。

#ex(81)[
  #grid(columns: (auto, auto), column-gutter: 1.0em, align: (left + top, left + top),
    [a.], [#text(style: "italic")[Papageien]　#box[$(↑ "case" { "nom" | "gen" | "dat" | "acc" }) = +$]],
    [b.], [#text(style: "italic")[Männer]　#box[$(↑ "case" { "nom" | "gen" | "acc" }) = +$] #linebreak() #h(5.2em) #box[$(↑ "case dat") = −$]]
  )
]

这些规定表明，Papageien 在格方面完全不确定 (81a)，而 Männer 是非与格的，但除此之外在格方面不确定 (81b)。

选择成分随后只用正向术语表达其格要求。(82) 中的词条说明了这一点。

#ex(82)[
  #grid(columns: (auto, auto), column-gutter: 1.0em, align: (left + top, left + top),
    [a.], [#text(style: "italic")[hilft]　#box[$(↑ "obj case dat") = +$]#footnote[我们这里遵循论文中的呈现，并忽略 helfen‘帮助’也许更适合分析为选择 obj#sub[θ] 而非 obj 这一事实；那会使并列的建模复杂化。]],
    [b.], [#text(style: "italic")[findet]　#box[$(↑ "obj case acc") = +$]]
  )
]

由于 (81a) 中为 Papageien 定义的格特征束可以同时满足这两项要求，我们就能捕捉 (80c) 的并列。Dalrymple et al. 表明，这一方法还能处理 DP 中进一步约束格值的额外材料（如形容词），以及自身对所选择论元的格要求不确定的动词。

#sec[结束语]

本章概述了词汇功能语法对大陆西日耳曼语语言的研究。这里讨论的大部分工作处理的是德语小句句法，其次是荷兰语小句句法。这反映了 LFG 领域整体的状况——名词领域比小句／动词领域受到的关注少，关于前者的 LFG 工作概览见 Börjars & Lowe 2023 [本卷]——但也反映了其他 CWG 语言（可能是，但不仅是少数族裔语言、区域语言和／或非标准化语言）在 LFG 文献中并不突出这一事实。我希望本章对两种“大”CWG 语言句法既有工作的讨论，能启发把 LFG 进一步应用于该语系的其他成员。

显然，本章并未提及每一项涉及 CWG 的 LFG 研究。这里我想指出一些较大的盲点。

#glist(
  [Bögel (2015) 发展了一个韵律—句法接口的 LFG 模型。近期论文包含了对施瓦本语（Bögel & Raach 2020，Bögel 2021）和标准德语（Bögel 2020）的应用。关于 LFG 中句法—韵律接口的讨论，另见 Bögel 2023 [本卷]。],
  [许多作者把 OT 与 LFG 结合使用，特别是在词序变异和信息结构领域。例子有 Choi (1999, 2001)、Cook (2001)、Cook & Payne (2006)、Van der Beek (2005) 和 Seiler (2007)。这些在正文中提到过，但没有详细讨论。OT-LFG 在 Kuhn 2023 [本卷] 中处理，信息结构在 Zaenen 2023 [本卷] 中处理。],
  [德语有幸拥有一个宽覆盖的 LFG 语法，它是在 ParGram 项目背景下实现的。该语法可以在交互式 XLE-WEB 界面中查询。德国 ParGram 项目的项目页面包含较早的参考文献。该项目及周边的研究活动产生了大量出版物，其中一些已在上文讨论。这里我列出少量对理论争论也有直接相关性的进一步论文：Forst & Rohrer (2009) 和 Kuhn et al. (2010) 讨论德语 VP 并列分析中的问题；Rehbein & van Genabith (2006) 和 Forst et al. (2010) 处理小品词动词的实现；Forst (2006) 是“语法编写者”对 comp 争论的贡献。ParGram 背景下对平行结构的追求，是 LFG 中“助动词作为特征”式句法分析背后的推动力之一。早期的贡献与实现可见 Butt et al. (1996)。本卷第五部分有几章讨论 LFG 的计算工作。#footnote[https://clarino.uib.no/iness/xle-web，2022 年 7 月查阅。]#footnote[https://www.ims.uni-stuttgart.de/en/research/projects/pargram，2022 年 7 月查阅。]]
)

把这些研究从正文中省略是一个有意的选择，目的是不引入过多概念机制和问题域，使本章保持可读。我作此选择时知道它们的主题会在其他章节中涉及。同时，我想强调它们的重要性，因为恰恰是它们跨越多个领域和方法这一事实，使它们成为 LFG 所提供之灵活性与精确性的极佳展示。

#sec[致谢]

我感谢 Bozhil Hristov 和两位匿名审稿人详细而宝贵的意见，它们极大地帮助改进了本章。此外，我感谢 Mary Dalrymple 编辑本卷、邀请我投稿，以及她在写作过程中非凡的耐心。

#sec[缩写]

除莱比锡标注 conventions 中的缩写外，本章还使用以下缩写。

#block(width: 100%, above: 0.6em, below: 0.8em)[
  #set text(size: 8.8pt)
  #grid(columns: (auto, 1fr, auto, 1fr), column-gutter: 1.0em, row-gutter: 0.3em, align: (left + top, left + top, left + top, left + top),
    [CWG], [Continental West Germanic（大陆西日耳曼语）], [expl], [expletive（虚主语）],
    [IPP], [infinitivus pro participio（替代不定式）], [lb], [left bracket（左括号）],
    [Mf], [Mittelfeld（中场）], [Nf], [Nachfeld（后场）],
    [OT], [Optimality Theory（最优性理论）], [rb], [right bracket（右括号）],
    [teinf], [(荷兰语) 带标记 te 的不定式], [Vf], [Vorfeld（前场）],
    [zuinf], [(德语) 带标记 zu 的不定式], [], []
  )
]

#refhead()

#refitem[Alencar, Leonel F. de & Carmen Kelling. 2005. Are reflexive constructions transitive or intransitive? Evidence from German and Romance. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’05 conference*, 1–20. Stanford: CSLI Publications.]
#refitem[Andersen, Christiane. 2016. Syntax in contact. Word order in a contact variety of German spoken in Eastern Siberia. *Journal of Language Contact* 9(2). 264–292. DOI: 10.1163/19552629-00902003.]
#refitem[Bech, Gunnar. 1955/1957. *Studien über das deutsche verbum infinitum*. Copenhagen: Det Kongelige Danske Videnskabernes Selskab.]
#refitem[Berman, Judith. 2003. *Clausal syntax of German*. Stanford: CSLI Publications.]
#refitem[Berman, Judith, Stefanie Dipper, Christian Fortmann & Jonas Kuhn. 1998. Argument clauses and correlative ‘es’ in German – Deriving discourse properties in a unification analysis. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’98 conference*. Stanford: CSLI Publications.]
#refitem[Berman, Judith & Anette Frank. 1996. *Deutsche und Französische Syntax im Formalismus der LFG* (Linguistische Arbeiten 344). Tübingen: Niemeyer. DOI: 10.1515/9783110955354.]
#refitem[Biberauer, Theresa. 2009. How “well-behaved” is Afrikaans? V2 in Modern Spoken Afrikaans. In Hans den Besten, Frans Hinskens & Jerzy Koch (eds.), *Afrikaans: Een drieluik*, 176–208. Amsterdam/Münster: Stichting Neerlandistiek VU/Nodus Publikationen.]
#refitem[Bögel, Tina. 2015. *The syntax-prosody interface in Lexical Functional Grammar*. Konstanz: University of Konstanz. (Doctoral dissertation).]
#refitem[Bögel, Tina. 2020. German case ambiguities at the interface: Production and comprehension. In Gerrit Kentner & Joost Kremers (eds.), *Prosody in syntactic encoding* (Linguistische Arbeiten 573), 51–84. Berlin: De Gruyter.]
#refitem[Bögel, Tina. 2021. Function words at the interface: A two-tier approach. *Languages* 6(4). DOI: 10.3390/languages6040197.]
#refitem[Bögel, Tina. 2023. Prosody and its interfaces. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 779–821. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185970.]
#refitem[Bögel, Tina & Lea Raach. 2020. Swabian ed and edda: Negation at the interfaces. In Miriam Butt & Ida Toivonen (eds.), *Proceedings of the LFG ’20 conference*, 47–67. Stanford: CSLI Publications.]
#refitem[Börjars, Kersti & John J. Lowe. 2023. Noun phrases in LFG. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 523–561. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185958.]
#refitem[Bresnan, Joan. 1998. Morphology competes with syntax: Explaining typological variation in weak crossover effects. In Pilar Barbosa, Danny Fox, Paul Hagstrom, Martha McGinnis & David Pesetsky (eds.), *Is the best good enough? Optimality and competition in syntax*, 59–92. Cambridge, MA: The MIT Press & MITWPL.]
#refitem[Bresnan, Joan, Ash Asudeh, Ida Toivonen & Stephen Wechsler. 2016. *Lexical-Functional Syntax*. 2nd edn. (Blackwell Textbooks in Linguistics 16). Malden, MA: Wiley-Blackwell.]
#refitem[Bresnan, Joan, Ronald M. Kaplan, Stanley Peters & Annie Zaenen. 1982. Cross-serial dependencies in Dutch. *Linguistic Inquiry* 13(4). 613–635. https://www.jstor.org/stable/4178298. Reprinted in Savitch, Bach, Marsh & Safran-Naveh (1987: 286–319).]
#refitem[Butt, Miriam, Christian Fortmann & Christian Rohrer. 1996. Syntactic analyses for parallel grammars: Auxiliaries and genitive NPs. In *COLING ’96: Proceedings of the 16th Conference on Computational Linguistics*, 182–187. Copenhagen: International Committee on Computational Linguistics. DOI: 10.3115/992628.992662.]
#refitem[Choi, Hye-Won. 1995. Weak crossover in scrambling languages: Precedence, rank and discourse. Paper delivered at the 69th Annual Meeting of the Linguistic Society of America, New Orleans, LA. https://www.linguisticsociety.org/sites/default/files/1995_searchable.pdf.]
#refitem[Choi, Hye-Won. 1999. *Optimizing structure in context: Scrambling and information structure*. Stanford: CSLI Publications.]
#refitem[Choi, Hye-Won. 2001. Phrase structure, information structure and resolution of mismatches. In Peter Sells (ed.), *Formal and empirical issues in Optimality Theoretic Syntax*, 17–62. Stanford: CSLI Publications.]
#refitem[Clément, Lionel, Kim Gerdes & Sylvain Kahane. 2002. An LFG-type grammar for German based on the topological model. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’02 conference*. Stanford: CSLI Publications.]
#refitem[Cook, Philippa. 2001. *Coherence in German: An information structure approach*. (Revised version). University of Manchester. (Doctoral dissertation).]
#refitem[Cook, Philippa. 2006. The datives that aren’t born equal: Beneficiaries and the dative passive. In Daniel Hole, André Meinunger & Werner Abraham (eds.), *Between argument structure and event structure* (Studies in Language Companion Series 75), 141–184. Amsterdam/Philadelphia: John Benjamins. DOI: 10.1075/slcs.75.08coo.]
#refitem[Cook, Philippa & John R. Payne. 2006. Information structure and scope in German. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’06 conference*, 124–144. Stanford: CSLI Publications.]
#refitem[Coussé, Evie & Gerlof Bouma. 2022. Semantic scope restrictions in complex verb constructions in Dutch. *Linguistics* 60(1). 123–176. DOI: 10.1515/ling-2021-0172.]
#refitem[Dalrymple, Mary. 2001. *Lexical Functional Grammar* (Syntax and Semantics 34). New York: Academic Press. DOI: 10.1163/9781849500104.]
#refitem[Dalrymple, Mary, Ronald M. Kaplan, John T. III Maxwell & Annie Zaenen (eds.). 1995. *Formal issues in Lexical-Functional Grammar*. Stanford: CSLI Publications.]
#refitem[Dalrymple, Mary, Ronald R. Kaplan & Tracy Holloway King. 2001. Weak crossover and the absence of traces. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’01 conference*. Stanford: CSLI Publications.]
#refitem[Dalrymple, Mary, Tracy Holloway King & Louisa Sadler. 2009. Indeterminacy by underspecification. *Journal of Linguistics* 45. 31–68. DOI: 10.1017/s0022226708005513.]
#refitem[Diesing, Molly. 1997. Yiddish VP order and the typology of object movement in Germanic. *Natural Language & Linguistic Theory* 15(2). 369–427. DOI: 10.1023/A:1005778326537.]
#refitem[Dipper, Stefanie. 2003. Implementing and documenting large-scale grammars – German LFG. *Arbeitspapiere des Instituts für Maschinelle Sprachverarbeitung (AIMS)* 9(1).]
#refitem[Dipper, Stefanie. 2005. German quantifiers: Determiners or adjectives? In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’05 conference*, 100–115. Stanford: CSLI Publications.]
#refitem[Dowty, David R. 1991. Thematic proto-roles and argument selection. *Language* 67. 547–619. DOI: 10.2307/415037.]
#refitem[Eberhard, David M., Gary F. Simons & Charles D. Fennig (eds.). 2019. *Ethnologue: Languages of the world*. 22nd edn. Dallas: SIL International.]
#refitem[Evers, Arnold. 1975. *The transformational cycle in Dutch and German*. Rijksuniversiteit Utrecht. (Doctoral dissertation).]
#refitem[Eythórsson, Thórhallur & Jóhanna Barðdal. 2005. Oblique subjects: A common Germanic inheritance. *Language* 81(4). 824–881.]
#refitem[Findlay, Jamie Y., Roxanne Taylor & Anna Kibort. 2023. Argument structure and mapping theory. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 699–778. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185966.]
#refitem[Forst, Martin. 2006. comp in (parallel) grammar writing. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’06 conference*, 222–239. Stanford: CSLI Publications.]
#refitem[Forst, Martin, Tracy Holloway King & Tibor Laczkó. 2010. Particle verbs in computational LFGs: Issues from English, German, and Hungarian. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’10 conference*, 228–248. Stanford: CSLI Publications.]
#refitem[Forst, Martin & Christian Rohrer. 2009. Problems of German VP coordination. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’09 conference*. Stanford: CSLI Publications.]
#refitem[Fortmann, Christian. 2006. The complement of verba dicendi parentheticals. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’06 conference*. Stanford: CSLI Publications.]
#refitem[Frank, Anette. 2006. A (discourse-)functional analysis of asymmetric coordination. In Miriam Butt, Mary Dalrymple & Tracy Holloway King (eds.), *Intelligent linguistic architectures: Variations on themes by Ronald M. Kaplan*, 259–286. Stanford: CSLI Publications.]
#refitem[Haeseryn, Walter (ed.). 1997. *Algemene Nederlandse spraakkunst*. 2nd edn. Groningen: Nijhoff.]
#refitem[Haider, Hubert. 2010. *The syntax of German* (Cambridge Syntax Guides). Cambridge, UK: Cambridge University Press. DOI: 10.1017/CBO9780511845314.]
#refitem[Haider, Hubert & Inger Rosengren. 2003. Scrambling: Nontriggered chain formation in OV languages. *Journal of Germanic Linguistics* 15(3). 203–267. DOI: 10.1017/S1470542703000291.]
#refitem[Hammarström, Harald, Robert Forkel & Martin Haspelmath (eds.). 2019. *Glottolog 4.1*. Jena: Max Planck Institute for the Science of Human History. DOI: 10.5281/zenodo.3554959. https://glottolog.org.]
#refitem[Jones, Stephen. 2020. Multifunctional Dutch ‘er’. In Miriam Butt & Ida Toivonen (eds.), *Proceedings of the LFG ’20 conference*. Stanford: CSLI Publications.]
#refitem[Kaplan, Ronald M. 2023. Unbounded dependencies. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 425–481. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185954.]
#refitem[Kaplan, Ronald M. & Annie Zaenen. 2003. West-Germanic verb clusters in LFG. In Pieter A. M. Seuren & Gerard Kempen (eds.), *Verb constructions in German and Dutch*, 127–150. Amsterdam: John Benjamins. DOI: 10.1075/cilt.242.05kap.]
#refitem[Kasper, Simon. 2014. Linking syntax and semantics of adnominal possession in the history of German. In Chiara Gianollo, Agnes Jäger & Doris Penka (eds.), *Language change at the syntax-semantics interface*, 57–100. Berlin, Munich, Boston: De Gruyter Mouton. DOI: 10.1515/9783110352306.57.]
#refitem[Kordoni, Valia. 2003. Valence alternations in German: An LMT analysis. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’03 conference*, 250–268. Stanford: CSLI Publications.]
#refitem[Kuhn, Jonas. 2001. Resource sensitivity in the syntax-semantics interface: Evidence from the German split NP construction. In W. Detmar Meurers & Tibor Kiss (eds.), *Constraint-based approaches to Germanic syntax* (Studies in Constraint-Based Lexicalism), 177–216. Stanford: CSLI Publications.]
#refitem[Kuhn, Jonas. 2023. LFG, Optimality Theory and learnability of languages. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 961–1032. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185980.]
#refitem[Kuhn, Jonas, Christian Rohrer & Sina Zarrieß. 2010. Right node raising in parsing and generation. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’10 conference*. Stanford: CSLI Publications.]
#refitem[Lee-Schoenfeld, Vera. 2007. *Beyond coherence: The syntax of opacity in German*, vol. 114 (Linguistik Aktuell). Amsterdam: John Benjamins. DOI: 10.1075/la.114.]
#refitem[Maling, Joan & Annie Zaenen (eds.). 1990. *Modern Icelandic syntax* (Syntax and Semantics 24). San Diego, CA: Academic Press. DOI: 10.1163/9789004373235.]
#refitem[Meinunger, André. 2007. About object ’es’ in the German Vorfeld. *Linguistic Inquiry* 38(3). 553–563. DOI: 10.1162/ling.2007.38.3.553.]
#refitem[Müller, Stefan, Felix Bildhauer & Philippa Cook. 2012. Beschränkungen für die scheinbar mehrfache Vorfeldbesetzung im Deutschen. In Colette Cortès (ed.), *Satzeröffnung. Formen, Funktionen, Strategien*, 113–128. Tübingen: Stauffenburg.]
#refitem[Nerbonne, John. 1994. Partial verb phrases and spurious ambiguities. In John Nerbonne, Klaus Netter & Carl Pollard (eds.), *German in Head-Driven Phrase Structure Grammar* (CSLI Lecture Notes 46), 109–150. Stanford, CA: CSLI Publications.]
#refitem[Netter, Klaus. 1988. Non-local dependencies and infinitival constructions in German. In Uwe Reyle & Christian Rohrer (eds.), *Natural language parsing and linguistic theories* (Studies in Linguistics and Philosophy 35), 356–411. Dordrecht: Reidel. DOI: 10.1007/978-94-009-1337-0_13.]
#refitem[Poortvliet, Marjolein. 2015. An LFG approach to nested dependencies in Dutch. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’15 conference*. Stanford: CSLI Publications.]
#refitem[Pullum, Geoffrey K. & Gerald Gazdar. 1982. Natural languages and context-free languages. *Linguistics and Philosophy* 4. 471–504. DOI: 10.1007/bf00360802.]
#refitem[Putnam, Michael (ed.). 2011. *Studies on German-language islands* (Studies in Language Companion 123). Amsterdam: John Benjamins. DOI: 10.1075/slcs.123.]
#refitem[Rehbein, Ines & Josef van Genabith. 2006. German particle verbs and pleonastic prepositions. In *Proceedings of the third ACL-SIGSEM workshop on prepositions*. DOI: 10.3115/1621431.1621440.]
#refitem[Reis, Marga. 1996. Extraction from verb-second clauses in German? In Uli Lutz & Jürgen Pafel (eds.), *On extraction and extraposition in German*, 45–88. Amsterdam: John Benjamins. DOI: 10.1075/la.11.03rei.]
#refitem[Rohrer, Christian. 1996. Fakultativ kohärente Infinitivkonstruktionen im Deutschen und deren Behandlung in der Lexikalisch Funktionalen Grammatik. In Gisela Harra & Manfred Bierwisch (eds.), *Wenn die Semantik arbeitet*, 89–108. Mouton de Gruyter. DOI: 10.1515/9783110919899.89.]
#refitem[Santorini, Beatrice. 1992. Variation and change in Yiddish subordinate clause word order. *Natural Language & Linguistic Theory* 10(4). 595–640. DOI: 10.1007/bf00133331.]
#refitem[Savitch, Walter J., Emmon W. Bach, William Marsh & Gila Safran-Naveh (eds.). 1987. *The formal complexity of natural language* (Studies in Linguistics and Philosophy). Dordrecht: Springer. DOI: 10.1007/978-94-009-3401-6.]
#refitem[Seiler, Guido. 2007. Microvariation in LFG and OT. In Annie Zaenen, Jane Simpson, Tracy Holloway King, Jane Grimshaw, Joan Maling & Chris Manning (eds.), *Architectures, rules, and preferences: Variations on themes by Joan W. Bresnan*, 529–547. Stanford: CSLI Publications.]
#refitem[Sells, Peter, Annie Zaenen & Draga Zec. 1987. Reflexivization variation: Relations between syntax, semantics, and lexical structure. In Masayo Iida, Stephen Wechsler & Draga Zec (eds.), *Working papers in grammatical theory and discourse structure, volume 1: Interactions of morphology, syntax, and discourse* (CSLI Lecture Notes 11), 169–238. Stanford: CSLI Publications.]
#refitem[Shieber, Stuart M. 1985. Evidence against the context-freeness of natural language. *Linguistics and Philosophy* 8(3). 333–343. DOI: 10.1007/978-94-009-3401-6_12.]
#refitem[Strunk, Jan. 2004. *Possessive constructions in Modern Low Saxon*. Stanford: Stanford University. (MA thesis).]
#refitem[Strunk, Jan. 2005. Pro-drop in nominal possessive constructions. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’05 conference*, 447–467. Stanford: CSLI Publications.]
#refitem[Theiler, Nadine & Gerlof Bouma. 2012. Two for the price of one: An LFG treatment of sentence initial object es in German. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’12 conference*. Stanford: CSLI Publications.]
#refitem[van der Beek, Leonoor. 2005. *Topics in corpus-based Dutch syntax*. University of Groningen. (Doctoral dissertation). https://research.rug.nl/nl/publications/topics-in-corpus-based-dutch-syntax.]
#refitem[Wescoat, Michael T. 2007. Preposition-determiner contractions: An analysis in Optimality-Theoretic Lexical-Functional Grammar with lexical sharing. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’07 conference*, 439–459. Stanford: CSLI Publications.]
#refitem[Wurmbrand, Susi. 2004. West Germanic verb clusters: The empirical domain. In Katalin É. Kiss & Henk van Riemsdijk (eds.), *Verb clusters: A study of Hungarian, German, and Dutch* (Linguistics Today 69), 43–85. Amsterdam: John Benjamins. DOI: 10.1075/la.69.05wur.]
#refitem[Zaenen, Annie. 1989. *The place of bevallen (please) in the syntax of Dutch*. Tech. rep. SSL-89-17. System Sciences Laboratory, Palo Alto Research Center. https://web.stanford.edu/~azaenen/publications/Bevallen.pdf.]
#refitem[Zaenen, Annie. 1993. Unaccusativity in Dutch: Integrating syntax and lexical semantics. In James Pustejovsky (ed.), *Semantics and the lexicon*, 129–161. Dordrecht: Kluwer Academic Publishers. DOI: 10.1007/978-94-011-1972-6_9.]
#refitem[Zaenen, Annie. 1996. Contrastive dislocation in Dutch and Icelandic. In Elena Anagnostpoulou, Henk van Riemsdijk & Frans Zwarts (eds.), *Materials on left dislocation*. Amsterdam: John Benjamins. DOI: 10.1075/la.14.09zae.]
#refitem[Zaenen, Annie. 2023. Information structure. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 823–853. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185972.]
#refitem[Zaenen, Annie & Ronald M. Kaplan. 1995. Formal devices for linguistic generalizations: West Germanic word order in LFG. In Jennifer S. Cole, Georgia M. Green & Jerry L. Morgan (eds.), *Linguistics and computation*, 3–27. Stanford: CSLI Publications. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 215–240).]
#refitem[Zaenen, Annie & Ronald M. Kaplan. 2002. Subsumption and equality: German partial fronting in LFG. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’02 conference*, 409–426. Stanford: CSLI Publications.]
#refitem[Zaenen, Annie, Joan Maling & Höskuldur Thráinsson. 1985. Case and grammatical functions: The Icelandic passive. *Natural Language & Linguistic Theory* 3(4). 441–483. DOI: 10.1007/bf00133285. Reprinted in Maling & Zaenen (1990: 95–136).]
#refitem[Zifonun, Gisela, Ludger Hoffmann & Bruno Strecker. 1997. *Grammatik der deutschen Sprache*, vol. 7 (Schriften des Instituts für deutsche Sprache). Berlin: Walter de Gruyter. DOI: 10.1515/9783110872163.]
#refitem[Zwart, Jan-Wouter. 2008. Continental West-Germanic languages. In Guglielmo Cinque & Richard S. Kayne (eds.), *The Oxford handbook of comparative syntax*. Oxford: Oxford University Press. DOI: 10.1093/oxfordhb/9780195136517.013.0021.]
