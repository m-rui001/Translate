#import "../template.typ": *

#chap(12, [LFG 中的名词短语])
#byline[克斯蒂·伯亚斯（Kersti Börjars）、约翰·J. 洛（John J. Lowe）]
#affil[牛津大学（University of Oxford）]

// 与 template.typ 中的 refitem 版式一致
#let refitem(body) = block(width: 100%, above: 0pt, below: 0.42em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.3em, justify: false, leading: 0.72em)
  #set text(size: 8.9pt)
  #body
]

// 逐词对照（增加行距，避免上下两行贴近）
#let gloss(pairs) = grid(
  columns: pairs.len(), column-gutter: 0.45em, row-gutter: 0.22em,
  align: center,
  ..pairs.map(p => text(size: 9.2pt, p.at(0))).flatten(),
  ..pairs.map(p => text(size: 8.6pt, fill: luma(80), p.at(1))).flatten(),
)

// 带注释的树节点
#let tn(label, ann) = [#label #linebreak() #text(size: 7.2pt, fill: luma(35))[#ann]]


#block(width: 100%, above: 0em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #set text(size: 8.4pt, fill: luma(85))
  Kersti Börjars & John J. Lowe. 2023. Noun phrases in LFG. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 523–561. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185958.
]

在本章中，我们考察 LFG 中名词短语的分析。作为预备，第 1 节梳理一系列可用于区分名词短语与其他短语类型的标准。小句层面的构型性程度及其对 c-结构的影响，在 LFG 文献中是研究得相当充分的现象；第 2 节评估如何将针对小句结构得出的结论应用于名词短语。第 3 节回顾关于名词短语的功能结构与论元结构的不同处理路径。第 4 节简要探讨话语功能如何在名词短语内部表达。

#sec[定义名词短语]

在讨论名词短语的句法之前，先简要考虑这一范畴的定义或界定是有益的：我们如何知道什么属于、什么不属于名词短语？名词短语这一类别有哪些本质属性？

就大多数语言中的大多数相关现象而言，区分出我们称之为“名词”的一类词，并与动词以及形容词、副词、介词等其他范畴相对，并不困难。我们非正式地使用不同标准作出这些区分：词的核心意义和基本功能、它们的形态，以及它们所主导的短语的结构。然而，有些词和有些短语可能更具争议性：在某些方面与我们基本的名词范畴一致，在其他方面则不然。此外，如果我们想跨语言地讨论名词短语的性质和分析，就需要明确所使用的分类标准，并确保我们的分类标准可跨语言适用。

根据 Kornfilt & Whitman (2011: 1297–1298)，对短语和词进行分类的路径大体可分为两类：“分布主义”路径仅参照句法标准来定义范畴，而“本质主义”路径则使用非句法标准，如词汇语义。有些分类路径同时使用两类标准；例如 Baker (2003) 的句法范畴理论便是如此。

鉴于 LFG 架构中句法与语义的分离，“本质主义”标准在 LFG 的范畴定义中权重相对较小。正如 Lowe (2020) 所讨论的，在 Spencer (2015)、Bresnan et al. (2016) 等作者的工作中，LFG 常用三类“分布主义”标准来定义范畴；我们依次讨论这三类标准。

第一类标准是相关短语的内部句法，即哪些种类的词和短语可以与中心语一起出现在该短语内部。例如，我们可以说名词短语通常可以包含限定词（在有限定词的语言中）和形容词，而其他类型的短语不能包含这些成分。不同类型的短语在构型可能性上也可能存在差异。例如，在某些英语短语结构处理路径中，名词短语是唯一包含标示语的词汇短语类型（如 Dalrymple 2001）；而在另一些处理路径中（如 Falk 2001b），任何词汇短语都不能包含标示语，只有功能短语可以。我们将在第 2 节详细讨论名词短语的短语结构。

此外，不同范畴的短语在可与之共现的语法功能上也可能存在差异，即某一范畴的中心语可以或不可以次范畴化哪些语法功能。鉴于 LFG 的架构以及结构—功能映射原则的概念（Bresnan et al. 2016: 105, 117；另见第 3 节），这些问题与短语类型之间的构型差异相关，但并不完全由后者定义。例如，人们常常假定名词短语中的领属者具有语法功能 poss，并有时将其与 subj 相对照，从而认为 poss 可能是专与名词短语关联的语法功能，而 subj 是专与动词短语关联的语法功能。类似地，人们普遍假定名词和形容词至少通常不次范畴化 obj（不过关于形容词带 obj 可参见 Mittendorf & Sadler 2008、Al Sharifi & Sadler 2009 和 Vincent & Börjars 2010，进一步讨论见 Lowe 2017）。我们将在第 3 节详细讨论名词短语内部的语法功能，并在第 4 节讨论名词短语内部的话语功能。

LFG 中用于定义范畴的第二类标准是相关短语的外部句法（Lowe 2020 称之为“分布”）。这意味着，在其他类型的短语中存在某些特定位置可以让名词短语出现，而另一些位置则不能。例如，在英语中，名词短语可以出现在 IP 的标示语位置、VP 和 PP 的补足语位置，但不能出现在 AdjP 或 NP 的补足语位置（不过参见上文关于形容词带 obj 的文献）。

LFG 中用于定义范畴的第三类标准是短语中心语（或短语本身）的形态句法：通常，语言会显示出名词、形容词和动词等在形态句法属性上的差异。例如，在许多印欧语中，名词有格和数的屈折，而动词有体/时态、人称和数的屈折；形容词有格和数的屈折，但还带有性的屈折，而性是名词的固有属性。

这三类标准在 LFG 的分类路径中都得到了广泛使用。尽管每一类标准在具体个案中应用时都可能遇到问题，但在大多数情况下，三类标准会无矛盾地相互吻合，因而相对容易区分名词短语、形容词短语、动词短语等宽泛范畴。例如，虽然名词短语与动词短语在内部句法可能性上存在差异，但二者也有一定重叠：有些名词短语仅从内部句法来看可能与动词短语无法区分。然而在这种情况下，外部句法和形态句法标准或许有助于把名词短语与动词短语区分开来。

在极少数情况下，分类标准之间会出现严重的不匹配。这也许在名词—动词混合范畴的情形中最为常见：这类短语同时显示出名词和动词分类的属性。我们在本文中避免讨论此类混合范畴（讨论见 Lowe 2020），只限于那些根据上述标准可以（相当）明确地界定为纯名词短语的短语。

#sec[构型性与名词短语]

本节考察 LFG 中名词短语表层构型结构（即 c-结构）的分析。我们考虑针对小句层面构型性程度所发展出的概括如何应用于名词成分，以及这些概括如何在 c-结构上得到表征（参见 Andrews 2023 [本卷]）。

Abney (1987) 改变了主流生成句法路径分析名词短语的方式。在小句层面投射功能范畴的做法已经在导致 Chomsky (1986) 出版的工作中引入，而 Abney 的工作意在“为名词短语由功能成分（……）D 作中心语的假说辩护，D 与限定词等同。这样，名词短语的结构便与句子结构平行，后者由 Infl(ection)（屈折）作中心语”（Abney 1987: 3）。

在本章中，我们将对小句成分与名词成分进行比较，但目的并不是强调二者的平行性。在 LFG 内部，c-结构、f-结构和 a-结构的处理路径主要是基于小句结构发展起来的，我们将探讨由此得出的假设在多大程度上也可以应用于名词成分。我们这里的目的不是为任何语言提供完整分析，而是说明对某一数据集的一种特定解读如何在 LFG 中进行分析。

在 LFG 中，小句层面通常区分三个构型性层级：构型性（如 (1) 所示）、部分构型性（(3)）和非构型性（(5)），其中 S 是离心的小句层面范畴（Andrews 2023 [本卷]）。如果我们为名词短语假设一个对应的离心范畴 NOM，就可以建立 (2)、(4)、(6) 中平行的名词短语结构。不同语言可能由这些选项的不同组合得到动因；讨论见 Nordlinger (1998) 和 Bresnan et al. (2016: 118–9)。

功能投射的标示语被假定为要么具有句法显著性（这里以 subj 和 poss 为例），要么具有信息结构显著性（这里我们用 df 表示话语功能；见 Snijders 2015、Bresnan et al. 2016: 104–11 以及 Dalrymple et al. 2019: 121–6）。正如我们将在第 3 节看到的，subj 和 poss 这类功能在这方面可能具有双重角色。我们将在第 4 节回到 df 对名词短语可能意味着什么。在 (1)–(4) 中，我们只对标示语节点作了标注；关于标注及其运作方式的信息，见 Belyaev 2023c: 第 4.2 节 [本卷] 和 Belyaev 2023a: 第 4.1 节 [本卷]。

#ex(1)[
  #ctreebox(above: 0.2em, below: 0.2em, ctree((
    [IP],
    (tn([XP], [#box[$(arrow.t "subj") = arrow.b$]]),),
    ([I′], [I], [VP])
  )))
]

#ex(2)[
  #ctreebox(above: 0.2em, below: 0.2em, ctree((
    [DP],
    (tn([XP], [#box[$(arrow.t "poss") = arrow.b$]]),),
    ([D′], [D], [NP])
  )))
]

#ex(3)[
  #ctreebox(above: 0.2em, below: 0.2em, ctree(spread: 0.95, (
    [IP],
    (tn([XP], [#box[$(arrow.t "df") = arrow.b$]]),),
    ([I′], [I], ([S], [……], [X(P)], [X(P)], [X(P)], [……]))
  )))
]

#ex(4)[
  #ctreebox(above: 0.2em, below: 0.2em, ctree(spread: 0.95, (
    [DP],
    (tn([XP], [#box[$(arrow.t "df") = arrow.b$]]),),
    ([D′], [D], ([NOM], [……], [X(P)], [X(P)], [X(P)], [……]))
  )))
]

#ex(5)[
  #ctreebox(above: 0.2em, below: 0.2em, ctree(spread: 0.95, (
    ([S], [……], [X(P)], [X(P)], [X(P)], [……])
  )))
]

#ex(6)[
  #ctreebox(above: 0.2em, below: 0.2em, ctree(spread: 0.95, (
    ([NOM], [……], [X(P)], [X(P)], [X(P)], [……])
  )))
]

#subsec[构型性的程度]

通常用于判断字符串构型性程度的标准是：(i) 语序；(ii) 不连续性的容许度；(iii) 语法功能由结构决定还是非结构决定（关于论证的出色综述，见 Nordlinger 1998）。#box[#footnote[空指代（null anaphora）的概念也被相当广泛地用来为 Warlpiri 这类以语序自由为特征的语言的构型性分析辩护（例如见 Jelinek 1984、Hale 1993）。Austin & Bresnan (1996) 批评这一路径在考虑更广泛的语言时缺乏经验支持，我们在此不再进一步讨论。]]

英语是一种名词短语呈现严格语序且不连续性相对较少的语言。诸如 (7) 之类的例外一般不视为非构型性的证据，而被假定为由重量导致的外置这一更一般原则所致。英语中诸如 poss 的名词短语内部语法功能通常由结构位置标记（更详细的讨论见第 3 节）。

#ex(7)[
  A book was published last year on a new theory.
]

因此，英语名词短语可以被假定为完全构型性的，最好用像 (2) 那样的树来表示，不过我们将在第 2.2 节回到功能范畴的问题。

现在转向构型性连续统的另一端。对于若干乍看之下似乎具有非构型性名词短语的语言，有研究认为它们实际上根本没有名词短语（例如见 Blake 1983）。指称同一所指对象的一串成分——我们将之称为“名词串”（nominal string）——无论连续与否，在某些语言中最好分析为若干并置的独立名词成分。因此，要找到具有非构型性名词短语的语言，我们必须首先确保有理由假定该语言中存在名词短语。Louagie & Verstraete (2016) 在评估关于澳大利亚语言名词短语非构型性的主张时，提出了判断名词串是否构成名词短语的五条标准：(i) 邻接性；(ii) 语序；(iii) 诊断槽位；(iv) 短语层面的格标记；(v) 语调。

邻接性 (i) 是必要但不充分的标准：当各成分确实一起出现时，仍可以假定它们是并置关系，正如在不连续的例子中那样。就我们的目的而言，在已有其他证据表明某一名词串构成成分的情况下，其内部的（相对）语序自由 (ii) 将被视为平坦结构的证据。我们考虑的一些语言在小句层面有一个可辨认的位置 (iii)，其中只能出现单个成分；因此如果某个名词串可以出现在这个位置上，就可以假定它构成一个结构单位。类似地，如果格在某一名词串中只标记一次 (iv)，就可以假定该名词串构成一个成分。如果某一名词串具有单一语调曲线 (v)，就可以假定它构成一个名词短语（另见 Schultze-Berndt & Simard 2012）。Louagie & Verstraete 得出的结论是：关于澳大利亚语言缺乏名词短语成分的说法被夸大了，但这在一定程度上取决于他们如何应用这些标准。例如，虽然不连续性被视为反对成分性的证据，他们却说“不连续构式的存在并不总是反对 NP 成分性的论据”（2016: 28）。

关于 Warrongo（帕马—尼永干语系），Louagie & Verstraete (2016: 35) 总结道：“这确实是唯一一类灵活性构成反对成分性证据的语言。”这一结论基于 Tsunoda 的描写；Tsunoda 根据诸如 (8) 之类的证据论证说，“NP 成分的相对次序并不固定，很难对它作出概括”（2011: 347）。#box[#footnote[当例子来源未使用莱比锡标注规则时，我们也采用莱比锡标注规则。我们的来源中使用的一些标注在莱比锡标注规则中没有对应项，我们保留了原标注。这适用于以下标注：an 动作名词，dub 存疑，emph 强调，min 最小，pot 可能，only 限制，seq 顺序。]]

#ex(8)[
  Warrongo
  #grid(columns: (1.2em, 1fr), column-gutter: 0.4em, row-gutter: 0.45em, align: (left + top, left + top),
    [a.], [#gloss((("yarro-∅", "this-acc"), ("gajarra-∅", "possum-acc"), ("ngali-ngo", "1du-gen"))) ‘我们的这只负鼠’（Tsunoda 2011: 348）],
    [b.], [#gloss((("yarro-∅", "this-acc"), ("ngaygo", "1sg.gen"), ("gajarra-∅", "possum-acc"))) ‘我的这只负鼠’（Tsunoda 2011: 348）],
    [c.], [#gloss((("yino", "2sg.gen"), ("gornggal-∅", "husband-acc"), ("ngona-∅", "that-acc"), ("nyon.gol-∅", "one-acc"), ("jarribarra-∅", "good-acc"))) ‘你那位唯一的好丈夫’（Tsunoda 2011: 347）],
    [d.], [#gloss((("ngaygo", "1sg.gen"), ("yarro-∅", "this-acc"), ("jarribara-∅", "good-acc"), ("wobirri-∅", "English.bee-acc"))) ‘我的这只漂亮的英国蜜蜂’（Tsunoda 2011: 347）]
  )
]

尽管 Warrongo 的名词串通常是连续的，但也有不连续的例子，如 (9) 所示。

#ex(9)[
  Warrongo
  #grid(columns: (1.2em, 1fr), column-gutter: 0.4em, row-gutter: 0.45em, align: (left + top, left + top),
    [a.], [#gloss((("yinda", "2sg.erg"), ("gagal-∅", "big-acc"), ("wajo-ya", "burn-imp"), ("bori-∅", "fire-acc"))) ‘生一堆大火。’（Tsunoda 2011: 349）],
    [b.], [#gloss((("gajarra-∅", "possum-acc"), ("nyola", "3sg.erg"), ("ganyji-n", "carry-nfut"), ("goman-∅", "another-acc"))) ‘她带回了另一只负鼠。’（Tsunoda 2011: 349）]
  )
]

(8) 和 (9) 中的例子表明，除属格领属者外，名词串中的每个成分都单独标格，无论该串是否连续。此外，除属格之外，各部分都可以各自构成独立的名词短语。Warrongo 在小句层面没有诊断槽位，而且我们关于韵律的信息不足以将其作为证据。因此，根据现有证据，我们可以假定 Warrongo 最好分析为这样一类语言：名词串的每一部分都构成独立的名词短语，即便在不连续时也是如此；所以在 (8) 和 (9) 中，各个词都作为平坦小句结构的女儿出现。虽然我们的目的不是详细分析 Warrongo 的小句结构，但我们的结论可以用 (10) 对 (9b) 作示意性说明：首尾成分上的格特征将确保它们都与相关 f-结构中的 obj 关联（比较 Blake 1983 对 Kalkatungu 的分析）。

#ex(10)[
  #ctreebox(above: 0.2em, below: 0.2em, ctree(spread: 0.9, (
    [S],
    (tn([NP], [#box[$"[" "acc" "]"$]]),),
    (tn([NP], [#box[$"[" "erg" "]"$]]),),
    (tn([V], [#box[$"[" "nfut" "]"$]]),),
    (tn([NP], [#box[$"[" "acc" "]"$]]),)
  )))
]

现在我们转向 Bilinarra（帕马—尼永干语系），依据 Meakins & Nordlinger (2014) 的描写。Bilinarra 中允许不连续名词短语，如 (11) 所示；对于这些情形，Meakins & Nordlinger (2014: 107–108) 假定每一部分构成结构上独立的成分，这与上文关于 Warrongo 得出的结论一致。

#ex(11)[
  Bilinarra（Meakins & Nordlinger 2014: 108）
  #gloss((("Ngurra-nggurra=rna=rla", "house-all=1min.s=3obl"), ("ga-nggu", "take-pot"), ("ngayiny-jirri", "1min.dat-all"), ("warrba=ma", "clothes=top")))
  ‘我要把它们带到那座房子里，带到我的（房子）里，我说的就是那些衣服。’
]

然而，Bilinarra 中也有证据表明连续的名词串确实构成成分，因而可以是 NP。诸如 (12) 中的代词附着词可以在小句中出现在不同位置，但最常见于第二位；当它们位于第二位时，前面可以有一个词或一个短语。当名词串出现在这个附着词前的位置时，如 (12a) 所示，可以假定它构成一个成分。这里还应补充的是，附着词也可能只被名词串中的一个词所前置，如 (12b) 所示；在这种情况下，Meakins & Nordlinger 将该串的所有成分分析为并置的独立名词短语。

#ex(12)[
  Bilinarra
  #grid(columns: (1.2em, 1fr), column-gutter: 0.4em, row-gutter: 0.45em, align: (left + top, left + top),
    [a.], [#gloss((("Ngayiny-ju=ma", "1min.dat-erg=top"), ("ngamayi-lu=ma=yi", "mother-erg=top=1min.obj"), ("wanyja-rni", "leave-pst"), ("yabagaru=rni", "small=only"))) ‘我母亲在我年幼时离开了我。’（Meakins & Nordlinger 2014: 102）],
    [b.], [#gloss((("Yalu-lu=yi", "that-erg=1min.obj"), ("ngumbid-du", "man-erg"), ("ba-ni", "hit-pst"), ("garndi-lu", "stick-erg"))) ‘那个人用棍子打了我。’（Meakins & Nordlinger 2014: 102）]
  )
]

Meakins & Nordlinger 还使用韵律标准来区分构成名词短语的字符串与由并置的独立成分部分构成的字符串。在 (13a) 中，nyanuny-jirri 与 munuwu-yirri 之间的逗号表示语调停顿，领属者与名词被假定为两个并置的短语。另一方面，在 (13b) 中，二者构成同一韵律单位的组成部分，可以假定像 (12a) 那样构成名词短语成分。由此产生的意义差异由相应的意译体现出来。

#ex(13)[
  Bilinarra（Meakins & Nordlinger 2014: 103）
  #grid(columns: (1.2em, 1fr), column-gutter: 0.4em, row-gutter: 0.45em, align: (left + top, left + top),
    [a.], [#gloss((("Jardila=ma", "tomorrow=top"), ("ya-n.gu=nga", "go-pot=dub"), ("na", "seq"), ("lurrbu", "return"), ("na", "seq"), ("nyanuny-jirri", "3min.dat-all"), ("munuwu-yirri", "home-all"))) ‘明天她可能会回到她的家，回到家里。’],
    [b.], [#gloss((("Jardila=ma", "tomorrow=top"), ("ya-n.gu=nga", "go-pot=dub"), ("na", "seq"), ("lurrbu", "return"), ("na", "seq"), ("nyanuny-jirri", "3min.dat-all"), ("munuwu-yirri", "home-all"))) ‘明天她可能会回到她自己的家。’]
  )
]

于是我们可以沿用 Meakins & Nordlinger 的处理，假定 Bilinarra 中名词串可以构成名词短语：当该串连续、未被代词附着词打断并且构成一个韵律单位时。假定 Bilinarra 中没有支持功能投射的证据（见第 2.2 节），我们可以认为 (6) 那样的树适合这些名词短语。关于其他需要对名词短语作（部分）平坦分析的语言例子，例如见 Simpson (1991) 关于 Warlpiri、Raza & Ahmed Khan (2011) 关于乌尔都语、Lowe (2015) 关于古英语、Börjars et al. (2016) 关于古冰岛语；关于拉丁语名词短语不连续性的限制，见 Snijders (2012)。

#subsec[名词短语的中心语属性]

早期文献中有建议认为名词短语实际上可能由限定词作中心语（例如见 Lyons 1977、Hudson 1984），Zwicky (1985) 与 Hudson (1987) 之间的争论曾试图确立可以解决这一问题的标准。然而这些标准并未导致明确无歧义的经验结论，相反，理论假设决定了选择。一般而言，在 Abney (1987) 之后，乔姆斯基式路径都假定所有名词短语（至少）是 DP，但近来在该架构内部也有建议认为，并非所有名词短语都需要假定 DP（Bošković 2008, 2012）。LFG 对功能范畴通常采取更为限制性的处理：只有当某一功能特征与特定结构位置关联时，才假定功能范畴（Kroeger 1993: 6、Börjars et al. 1999、Sadler 2000: 92, 108）。LFG 关于内中心结构—功能关联的普遍原则还指出，功能范畴的标示语承载 df（Bresnan et al. 2016: 105, 117；另见第 3 节），因此如果能够发现某一 df 与特定结构位置关联，就可以据此论证功能范畴的存在（进一步讨论见第 4 节）。名词短语内部通常只假定一个功能范畴，不过也有一些语言特有的例外，例如 Mittendorf & Sadler (2005) 对威尔士语以及 Börjars et al. (2018) 对汉语的分析；更多例子见 Dalrymple et al. (2019: 102–103)。#box[#footnote[Mittendorf & Sadler (2005) 明确说：“确定精确的 c-结构不是我们这里的主要关切。”]]

LFG 文献中关于名词短语中心语属性的讨论并不多。Bresnan et al. (2016) 假定英语名词短语是 DP，但未给出多少动因。Dalrymple (2001) 将其分析为 NP，限定词位于 NP 的标示语位置；Dalrymple et al. “为简便起见”维持了这一处理（2019: 101）。英语的 NP 分析还可见于 Chisarik & Payne (2003)、Arnold & Sadler (2014) 和 Lowe (2015)。#box[#footnote[不过在 Lowe (2015) 中，NP 内部的领属者是 DP，而 ’s 是结构共享的。]] Börjars et al. (2019) 简要讨论了这一问题，结论是就英语名词短语而言，两个方向都没有明确无歧义的证据，但他们基于定性特征与左边缘关联而将其分析为 DP。

Sadler (2000: 92) 基于缺乏 DP 的证据，明确论证了对威尔士语作 NP 分析。poss 与 subj 共有某些属性，因而是 df，在该分析中出现在 NP 的标示语位置。然而 Sadler 在脚注中指出“话语导向的功能典型地与功能范畴的标示语关联”（2000: 97），并提出了一种替代的 DP 分析，其中 poss 出现在 DP 的标示语位置。Charters (2014: 211) 也利用功能范畴标示语的作用来确定名词短语的中心语属性：“如今更普遍假定 DP 分析，它是内中心映射原则 [EMPs] 下的‘普遍默认’……”。我们将在第 3.4 节回到 Sadler 的分析。

有些语言中，定指性的标记可以提供更清晰的中心语属性证据。考虑 (14) 中来自 Kramer (2010: 197–199) 的阿姆哈拉语材料。

#ex(14)[
  Amharic
  #grid(columns: (1.2em, 1fr), column-gutter: 0.4em, row-gutter: 0.45em, align: (left + top, left + top),
    [a.], [#gloss((("bet=u", "house=def"),)) ‘那所房子’（Kramer 2010: 197）],
    [b.], [#gloss((("tɨllɨ=u", "big=def"), ("bet", "house"))) ‘那所大房子’（Kramer 2010: 198）],
    [c.], [#gloss((("bätam", "very"), ("tɨllɨ=u", "big=def"), ("bet", "house"))) ‘那所很大的房子’（Kramer 2010: 198）],
    [d.], [#gloss((("ɨʤʤɨg", "really"), ("bätam", "very"), ("tɨllɨ=u", "big=def"), ("bet", "house"))) ‘那所确实非常大的房子’（Kramer 2010: 198）],
    [e.], [#gloss((("lä-mist-u", "to-wife-his"), ("tammaññ=u", "faithful=def"), ("gäs’ä bahriy", "character"))) ‘那个对妻子忠贞的角色’（Kramer 2010: 199）],
    [f.], [#gloss((("ɨbab", "snake"), ("yä-gäddäl-ä=w", "comp-kill.pfv-3m.sg=def"), ("lɨʤ", "boy"))) ‘那个杀了一条蛇的男孩’（Kramer 2010: 199）]
  )
]

这里我们看到，定指标记附着在第一个成分上。定指标记的地位存在争议。#box[#footnote[Kramer 在其分布式形态学框架内提出分析，其中词缀与附着词之间的区分并不直接相关。在她的分析中，该元素位于 D 之下并标明为黏着形式，但这与其韵律和形态依赖的性质无关。]] 该标记附着在结束第一个成分的任何词上，包括名词 (14a)、形容词 (14b–e) 和限定动词 (14f)。按照 Lowe (2016: 161) 的论证，这种原则上可附着于任何词类的自由性提示它是一个附着词，Lyons (1999) 也持此分析，因此我们在标注中使用了 =。在这种情况下，定指标记最自然地解释为 D 中心语，其前面有一个标示语位置。根据结构—功能关联原则，标示语位置预期能够容纳 df，而在阿姆哈拉语中确实可以论证情况如此。在阿姆哈拉语中，可以论证具有话语功能属性的领属者（讨论见第 3.2 节）采取带介词 yä 的 PP 形式，如 (15) 所示，并出现在定指标记之前的位置。#box[#footnote[如前所述，定指标记的地位存在争议；除附着词地位的证据外，也有词缀地位的证据，包括多重定指标记的可能性：在修饰语多于一个的名词短语中，第一个修饰语必须标定指，之后的修饰语则可选标记（Kramer 2010: 202）。Beermann & Ephrem (2007) 在其 HPSG 分析中假定其为词缀。即使把定指标记视为词缀，它仍然明确标记了一个可承载 df 功能的成分的右边缘，因而代表一个标示语位置。def 的类似分布也可见于巴尔干语言，存在一系列分析，部分取决于对 def 形态句法地位的看法（如 Sadock 1991: 117–120、Halpern 1995: 153–157、Dimitrova-Vulchanova & Tomić 2009、Bermúdez-Otero & Payne 2011、Franks 2015）。我们将在第 3.4 节回到同时显示词缀和附着词属性的元素。]] 带标注的树见 (16)。

#ex(15)[
  Amharic
  #gloss((("yä=lɨʤ=u", "of=boy=def"), ("däbtär", "notebook")))
  ‘那个男孩的笔记本’（Kramer 2010: 202）
]

如果反过来应用基于自由语序与平坦结构之关系的论证，并假定语序缺乏灵活性表明层级结构，那么 (16) 中的树就适合阿姆哈拉语。这是 (2) 中骨架树的一个版本。然而，正如我们将在第 4 节看到的，即使在有证据支持平坦结构的语言中，语序也可能是固定的；这在 LFG 中分析起来并无问题。

#ex(16)[
  #ctreebox(above: 0.2em, below: 0.2em, ctree(spread: 0.95, (
    [DP],
    ([PP], (tn([yä-lɨʤ], [#box[$(arrow.t "poss") = arrow.b$]]),)),
    ([D′], ([D], [=u]), ([NP], [däbtär]))
  )))
]

对名词短语的 DP 分析也已被提出用于加泰罗尼亚语（Alsina 2010）、#box[#footnote[这是在词汇共享路径内的分析。]] 法罗语（Börjars et al. 2016）、德语（Dipper 2005）、#box[#footnote[注意 Dipper 在 D′ 之下采用平坦结构。]] 匈牙利语（Laczkó 2007, 2017）、#box[#footnote[Laczkó (2017: 250) 评论道：“当从 LFG 视角看不需要 DP 投射时，我使用 NP 最大投射。”]] 低地萨克森语（Strunk 2005）、古英语（Allen 2007）和威尔士语（Mittendorf & Sadler 2005）（比较 Charters 2004 对普通话的 deP 分析）。NP 分析已被提出用于阿拉伯语（Al Sharifi & Sadler 2009）、奇马内语（Ritchie 2016）、希伯来语（Falk 2001a, 2007、Spector 2009）、#box[#footnote[不过注意 Falk (2001a) 在该 NP 内部有一个 KP（格短语）。]] 印地语（Lee 2003）、匈牙利语（Chisarik & Payne 2001, 2003）、俄语（King 1995）、瑞典语（Sells 2001）、他加禄语（Kroeger 1993）、楚图希尔语（Duncan 2003）、乌尔都语（Bögel et al. 2008、Raza & Ahmed Khan 2011）、吠陀梵语（及其他早期印度—雅利安变体）（Lowe 2017）、威尔士语（Sadler 2003、Mittendorf & Sadler 2008），以及广泛用于澳大利亚语言（如 Simpson 1991、Austin & Bresnan 1996、Nordlinger 1998 等许多）。在这些出版物中，许多并未把确立名词短语的结构和范畴地位作为主要问题，因此对假定结构的承诺程度各不相同。

名词的补足语在 c-结构中一般被假定为 N 的姐妹节点，不过正如我们将在第 3.3.3 节看到的，有研究认为无法在补足语与附加语之间划出清晰的结构区分。我们将在第 3.3 节回到名词补足语的 f-结构特征。AP 等修饰成分或作修饰的 PP 具有功能 adjunct，可以假定它们在短语层面或 X′ 层面附加（见 Bresnan et al. 2016: 127、Butt et al. 1999: 105–114）。在 DP 分析中，它们既可以附着在 D 主干内，也可以附着在 N 主干内。它们的位置由经验确立，并且某一特定语言内部可能存在论证支持将不同类型的修饰语附着在名词短语内的不同层级。

#sec[名词短语、语法功能与论元结构]

本节回顾已经用于名词短语的不同语法功能，以及支持不同处理路径的论证。我们还考虑结构—功能关联原则的相关方面如何在名词短语内部应用。

尽管对于如何识别和定义动词短语和小句中的论元语法功能，总体上已有较好的理解和广泛共识（Belyaev 2023b [本卷]），但对于 LFG 中名词短语内部的论元，却存在各种相互对立的处理路径，而且几乎没有形成共识的迹象。我们首先考虑 Bresnan et al. (2016: 105, 117) 提出的内中心结构—功能关联普遍原则：#box[#footnote[在 Dalrymple et al. (2019) 中，其中一些原则略有修改。Dalrymple et al. 指出，根据 Laczkó (2014)，匈牙利语是 Bresnan 关于 subj 不能作为词汇范畴补足语这一主张的例外。Dalrymple et al. (2019: 121) 进一步“提出标示语位置由在句法上或信息结构上显著的短语填充。……在小句中可以出现在标示语位置的句法显著短语，是那些带有功能 subj 或引导长距离依存的覆盖功能 dis 的短语。信息结构上显著的短语也可以出现在标示语位置；如果它们在句法上不显著，则可以在本地小句内带有任何语法功能。”]]

#glist-enum(
  [c-结构中心语是 f-结构中心语；],
  [功能范畴的补足语是 f-结构共同中心语；],
  [功能范畴的标示语是语法话语功能；],
  [词汇范畴的补足语是非话语论元功能或 f-结构共同中心语；],
  [附加在短语成分上的成分可选地是非论元功能。]
)

这些原则从根本上基于动词短语和小句发展并以之为例证，但作为内中心结构—功能映射的普遍原则，它们隐含地应当也适用于名词短语。Sadler (2000: 94) 明确承认这些原则适用于名词短语；她指出，她为威尔士语 NP 提出的带标注 c-结构规则“完全符合 Bresnan (2000 [2001]) 所提出的构型语言的结构—功能映射原则”。

根据当前研究状况，名词短语在跨语言上似乎确实倾向于符合结构—功能关联原则（但也见第 4 节）。然而，这仍在名词短语内部语法功能如何分析方面留下了相当大的灵活性，本节余下部分将对此讨论。

#subsec[涉及领属者（最广义）的名词类型]

我们至少可以区分三大类名词：普通名词（如 dog“狗”、book“书”）、关系名词（如 sister“姐妹”、friend“朋友”），以及由动词派生的名词（如 arrival“到达”、destruction“毁灭”、playing“玩耍”等）。普通名词可以毫无问题地、并且通常确实不带任何依存论元或领属短语出现，当然它们也可以有领属者。关系名词的不同之处在于，它们似乎蕴含存在某个实体，该名词的所指与该实体具有相关关系；而这个实体通常在关系名词短语内部由领属短语表达。由动词派生的名词有不同类型，而且跨语言地区分这些类型并不总是容易（除其他文献外，见 Comrie 1976；Grimshaw 1990；Koptjevskaja-Tamm 1993, 2002）。

但以不同方式和不同程度，所有由动词派生的名词都必然与一个具有论元结构的词位（即动词）相关，因此可以或确实蕴含存在对应于基础动词论元的其他参与者，并且还可能继承基础动词的某些选择属性。

就由动词派生的名词而言，名词论元结构的问题与动词论元结构的问题相交汇，因此正是在这里，名词与动词论元结构之间相似性和/或差异的理论意涵最为重大（关于动词论元结构及其向 f-结构的映射，见 Findlay et al. 2023 [本卷]）。在 LFG 内部，这一问题最早由 Rappaport (2006 [1983]) 探讨。例如，在事件名词化中，名词短语可以包含两个承担语法关系的短语，其方式与相应小句密切平行：

#ex(17)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.3em, align: (left, left),
    [a.], [The sea water constantly hit the loose stones on the beach.],
    [b.], [the sea water’s constant hitting of the loose stones on the beach]
  )
]

然而，对于派生名词是否必然继承动词论元结构，存在各种各样的观点。在一个极端，Rappaport (2006 [1983]: 135) 假定“在无标记情形下，派生名词继承其相关动词的论元结构”。在另一个极端，Lowe (2017: 15) 论证说，像 destruction 这样的派生名词（如在 the destruction of the city by the invaders 中）没有句法或语义论元，介词依存语的施事和受事关系是“语用上可推断的”。在这两个立场之间，Butt et al. (1999: 46) 把 of the city 和 by the invaders 这样的短语处理为附加语（与 Lowe 一样），但假定在语义层面中心名词与其修饰语之间存在依存关系。

这场争论的一个关键要素是：与相应动词论元的强制性相比，派生名词所带的论元具有更大的可选性。但这里也存在跨语言变异：Laczkó (1995, 2000) 表明，匈牙利语复杂事件名词的论元实现是强制性的，因此他自然采用了一种分析，其中派生名词完全继承动词论元结构。

#subsec[用于主要论元的语法功能]

许多语言对我们将称为名词“主要论元”的成分有特殊标记；这通常是领属者，或者在由动词派生的名词情形中可能是题元论元。有些语言有不止一种标记名词论元的手段，但若有，通常其中一种手段更常见、更基本，因而在第二种意义上更是标记名词论元的主要手段。在英语中，这种主要标记就是所谓的属格或所有格 ’s 标记。下文讨论大部分基于英语所有格 ’s，但这些原则更广泛地适用于其他语言中名词论元的主要标记。

对于名词短语中由主要标记标示的领属者，主要有三种分析路径。最常见的假定是这类领属者填充语法功能 poss（如 Rappaport 2006 [1983]、Sadler 2000、Falk 2001b、Bresnan 2001、Bresnan et al. 2016、Laczkó 2000, 2007, 2017、Strunk 2005、Charters 2014、Lowe 2017、Dalrymple et al. 2019）。少数作者，包括 Williford (1998)、Butt et al. (1999) 和 Dalrymple (2001)，则把这些领属者处理为 spec。然而，功能 spec 也被广泛用于限定词和/或量化词的功能；正如 Sadler (2000) 和 Falk (2002) 所指出的，这对限定词与领属者（如罗马尼亚语）和/或量化词与领属者（如英语）可以共现的语言来说是有问题的。据此，Dalrymple et al. (2019: 83–84) 论证 spec 应限于量化词；他们改用 poss 表示领属者，并用 def、deixis 等特征表示冠词和指示词。#box[#footnote[这里应当指出，量化词尚未从 c-结构视角得到充分探讨。它们有时被假定主导 QP，但缺乏详细论证（如 Wescoat 2007、Bresnan et al. 2016: 211–212）。一位审稿人建议，量化词的形式与功能在 LFG 中未得到很好探讨的一个原因，可能是这种区分对这类元素来说要么无关紧要，要么存在问题。然而，Dipper (2005) 是说明如何作出区分的一个例子；她详细论证了德语中起量化词功能的元素实际上属于两个不同的 c-结构范畴，一些与形容词共有属性，一些与限定词共有属性。注意在 LFG 之外，Payne & Huddleston (2002) 确实区分了量化词所属的范畴“限定性成分”（determinative）与功能“限定词”（determiner）。量化词的语义在 LFG 中已得到充分探讨；见 Dalrymple et al. (2019: 302–312)。]]

Chisarik & Payne (2001, 2003) 论证主要领属者具有功能 subj。领属者与 subj 功能之间的密切关系在动词派生名词情形中很清楚（参看 17），并且也为一些把领属者处理为 poss 的学者所承认。例如，Sadler (2000: 106) 把 poss 定义为“主观的”功能；类似地，Laczkó (2007: 358) 提到“领属者的类主语性质”。与 subj 一样，poss 包含话语功能属性，并可能与话题性关联（Rosenbach 2002）；进一步见第 4 节。

在某种意义上，poss 可以视为 subj 的名词对应物——最基本、最常见、语义上最多变的动词论元功能。然而二者之间存在重要差异。例如，虚位词可以填充 subj，但在英语中不能作领属者：#box[#footnote[这些例子取自 Bresnan et al. (2016: 315)。一位审稿人指出，(18b) 和 (19b) 中围绕 appearing 构成的成分是否具有名词短语地位存在争议，并建议在 (18) 和 (19) 中使用 tend 和 tendency 会更有说服力。]]

#ex(18)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.3em, align: (left, left),
    [a.], [There appears to be a reindeer on the roof.],
    [b.], [\* There’s appearing to be a reindeer on the roof is an illusion.]
  )
]

#ex(19)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.3em, align: (left, left),
    [a.], [It appears that there’s a reindeer on the roof.],
    [b.], [? Its appearing that there’s a reindeer on the roof is an illusion.]
  )
]

subj 一般被假定与 IP 的标示语关联，或者在形态上被标记为 subj（或二者兼有）；poss 则被假定在跨语言上可关联广泛的位置。#box[#footnote[Charters (2014: 209) 总结道：“领属者被认为出现在 Spec NP（Sadler 2000、Charters 2004、Laczkó 2007、Lødrup 2011）、Spec DP/FP（Charters 2004、Strunk 2005）、附加于 NP（Chisarik & Payne 2001）、附加于 N（Lødrup 2011），以及 N 的补足语位置（Chisarik & Payne 2001）。”]] poss 与其领有物之间的语义关系比 subj 与其动词中心语之间的关系要灵活得多，而且例如似乎不存在主语条件（Subject Condition）的名词对应物（Findlay et al. 2023 [本卷]）。#box[#footnote[事实上，名词的论元很少是强制性的，英语中可能只有少数例外（如 behalf 和 sake）。为了解释匈牙利语复杂事件名词中论元的强制实现，Laczkó (1995) 提出了主语条件的名词对应物，即“poss 条件”。]] 因此，确实有理由把 subj 与领属者的语法功能区分开来。

subj 是可支配的语法功能，因而必须被次范畴化。poss 的地位则可商榷：有些作者把 poss 处理为论元功能，另一些处理为非论元功能，还有一些二者兼有。对 Sadler (2000: 97) 而言，poss 对普通名词是非论元功能，对动词派生名词是论元功能，如 (20) 所示。

#ex(20)[
  Welsh
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.4em, align: (left + top, left + top),
    [a.], [#grid(columns: (auto, auto), column-gutter: 0.8em, [llyfr], [N]) #linebreak() ‘book〈〉(↑poss)’（普通名词）],
    [b.], [#grid(columns: (auto, auto), column-gutter: 0.8em, [disgrifiad], [N]) #linebreak() ‘description〈(↑poss)〉’（动词派生名词）]
  )
]

Bresnan et al. (2016: 315–319) 假定一个词汇述谓模板，将名词（包括动词派生名词）转换为带可选 poss 论元的谓词：#box[#footnote[poss 与 subj 的相似性和差异被提及，但并未把 poss 就论元功能或话语功能作出分类。对于像 Mary’s frequently visiting Fred 这样的动词性动名词，poss 等同于 subj。]]

#ex(21)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.4em, align: (left + top, left + top),
    [a.], [#grid(columns: (auto, auto), column-gutter: 0.8em, [horse], [N]) #linebreak() #box[$(arrow.t "pred") = "‘horse〈〉’"$] #linebreak() ‘horse〈〉’ ⇒ ‘horse-of〈(↑poss)〉’],
    [b.], [#grid(columns: (auto, auto), column-gutter: 0.8em, [singing], [N]) #linebreak() #box[$(arrow.t "pred") = "‘singing〈(↑oblof)〉’"$] #linebreak() ‘singing〈(↑oblof)〉’ ⇒ ‘singing-of〈(↑poss) (↑oblof)〉’]
  )
]

Laczkó (2007) 提出了一条略有不同的词汇冗余规则，它将没有论元结构的名词转换为一位“提升”谓词，将关系名词转换为“等同”谓词：#box[#footnote[Bresnan 和 Laczkó 所用模板的效果都是添加一个可选论元。关于捕捉名词论元可选性的另一种方式，见 Lowe (2017: 293–294)，其参考 Asudeh & Giorgolo (2012)、Giorgolo & Asudeh (2012) 和 Asudeh et al. (2014)。]]

#ex(22)[
  Hungarian
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.45em, align: (left + top, left + top),
    [a.], [#grid(columns: (auto, auto), column-gutter: 0.8em, [kalap#sub[1]], [N]) #linebreak() ‘hat〈〉’ ⇒ #grid(columns: (auto, auto), column-gutter: 0.8em, [kalap#sub[2]], [N]) #linebreak() ‘hat〈(↑xcomp)〉(↑poss)’ #linebreak() #box[$(arrow.t "poss") = (arrow.t "xcomp" "poss")$]],
    [b.], [#grid(columns: (auto, auto), column-gutter: 0.8em, [húg#sub[1]], [N]) #linebreak() ‘younger-sister-of〈θ〉’ ⇒ #grid(columns: (auto, auto), column-gutter: 0.8em, [húg#sub[2]], [N]) #linebreak() ‘younger-sister-of〈(↑poss)(↑xcomp)〉’ #linebreak() #box[$(arrow.t "poss") = (arrow.t "xcomp" "poss")$]]
  )
]

Payne et al. (2013: 804–805) 论证无法在固有关系名词与非关系名词之间划出清晰区分；他们提议在语法上把所有名词都视为非关系性的，直到与一个依存语结合为止。

#subsec[次要论元标记]

在许多语言中，标记领属者或其他名词论元的主要手段只能标记一个这样的论元，而存在一种次要的论元标记手段，可以与主要标记并用，有时也可以替代主要标记。并非所有语言都是如此；例如在爱沙尼亚语中，属格是标记领属关系的主要手段，但一个名词的两个论元都可以用属格标记：

#ex(23)[
  Estonian（Koptjevskaja-Tamm 2002: 732）
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.45em, align: (left + top, left + top),
    [a.], [#gloss((("Jaan-i", "Jan-gen.sg"), ("Inglisma-a", "England-gen.sg"), ("kaart", "map.nom.sg"))) ‘扬的英格兰地图’],
    [b.], [#gloss((("Peetr-i", "Peter-gen.sg"), ("maja-de", "house-gen.pl"), ("ehita-mine", "build-an.nom.sg"))) ‘彼得的房屋建造（一事）’]
  )
]

相比之下，在英语中，如上述译文所示，名词的任何第二个论元都必须用介词短语表达，而且名词的单个论元也可能如此。这可以包括领属者，在英语中用 of 标记。

这类次要论元短语（如英语的 of 领属者）的语法功能同样存在争议。这类领属者有时被处理为 adj，如 Butt et al. (1999)、Sadler (2000) 和 Lowe (2017)；有时被处理为 obl#sub[of]，如 Rappaport (2006 [1983]) 和 Bresnan et al. (2016)。#box[#footnote[Laczkó (1995) 允许英语 of 领属者实现为 obl#sub[θ] 或 poss。]] 我们在以下各小节考虑与次要论元标记关联的主要语法功能。

#subsubsec[次要论元标记与 obj]

值得注意的是，虽然 poss 与 subj 之间的密切关系得到广泛承认，二者有时也被混同，但次要标记的领属短语与 obj 功能之间始终保持着清晰区分，尽管例如 of 领属者与宾语之间存在位置相似性（如 (17) 所示）。人们把它当作一条强有力的（若非定义性的）概括：名词不能带 obj（Bresnan & Kanerva 1989、Bresnan & Moshi 1990、Bresnan & Mugane 2006、Chisarik & Payne 2001, 2003、Lowe 2017, 2020）。Lowe (2017, 2020) 论证说，看似包含宾语依存语的名词短语实际上是混合投射，包含一个允准宾语的动词投射。

Chisarik & Payne (2001, 2003) 提出了一个专门的名词论元功能 ncomp/adnom，旨在捕捉次要领属功能与 obj 之间的相关相似性，同时保持二者区分。用论元结构的术语说，ncomp 与 subj 和 obj 一样，是无限制功能 [−r]。然而与 subj 一样、与 obj 不同，ncomp 也是 [−o]（关于这些特征的说明，见 Findlay et al. 2023 [本卷]）。

与 poss 和 subj 一样，次要标记的领属者在语义上的受限程度远低于任何相应的动词论元功能（包括 obj）。例如，次要标记的领属者与小句 obj 的不同之处在于，它们可以映射到施事：

#ex(24)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.3em, align: (left, left),
    [a.], [the love of a good woman],
    [b.], [the poor performance of the team]
  )
]

此外，主要领属者与次要领属者的无限制程度不同。Payne & Huddleston (2002: 473–478) 论证说，英语中 of 短语可以表达的语义关系集合是 ’s 短语可以表达的语义关系集合的真超集。例如，属格 poss 必须受影响：\*history’s knowledge 对比 knowledge of history。下面取自 Payne et al. (2013: 809) 的例子说明，在英语中，介词领属者与其中心语之间的关系可以（而且必须）在多么大的范围内被解读。

#ex(25)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.35em, align: (left + top, left + top),
    [a.], [David Peace’s Red Riding Quartet, which spins a fictional plot alongside the murders of the Yorkshire Ripper, is all the more potent for its true crime background.],
    [b.], [One of two sisters who bombed the Old Bailey in the 1970s is in custody today being questioned about the murders of two soldiers in Northern Ireland in March.],
    [c.], [Paul Temple is part of the era between the upper class murders of Agatha Christie and the gritty murders of today.],
    [d.], [The driving rhythms of London’s fiercely competitive cat-walks may seem a thousand miles away from the cosy cottage murders of Miss Marple, but they provide a perfect environment for the more chilling edge of Agatha Christie’s short stories.]
  )
]

#subsubsec[次要论元标记与 adj]

Sadler (2000: 94) 主张“有若干理由相信名词的 PP 依存语不映射到补足语功能”。她把威尔士语名词的 PP 依存语分析为 adj，因为它们彼此之间表现出相对自由的语序，但相对于领属者 DP/NP 则是固定的（2000: 94–97）。这一论证在一定程度上也适用于英语：在下列例子中，of 领属短语位于一个可选的 by 短语之后，即便后者很重，如 (26b) 所示。#box[#footnote[(26b) 中的例子取自 Flegel (2002: 1379)。]]

#ex(26)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.35em, align: (left + top, left + top),
    [a.], [the description by the victims of their attacker],
    [b.], [the description by the surgeon, Sir Zachary Cope, author of a highly regarded monograph on the early diagnosis of the acute abdomen, of his own experience with cholecystitis]
  )
]

#subsubsec[次要论元标记与 obl]

Rappaport (2006 [1983]: 135–136) 不把英语名词后介词短语分析为 adj，而认为 obl#sub[θ] 是最佳分析，理由是名词后名词短语总是“作为反映其题元角色的介词的宾语出现”。所有格 of 短语被假定为 obl#sub[theme]，这解释了 of 短语与某些动词派生名词搭配时的限制：

#ex(27)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.3em, align: (left, left),
    [a.], [Randy instructed Deborah to meet him at two.],
    [b.], [\* Randy’s instruction of Deborah to meet him at two],
    [c.], [Randy’s instructions to Deborah to meet him at two]
  )
]

#ex(28)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.3em, align: (left, left),
    [a.], [John fled the city.],
    [b.], [\* John’s flight of the city],
    [c.], [John’s flight from the city]
  )
]

#ex(29)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, align: (left, left),
    [ ], [\* the destruction of the Romans（Romans 为施事）]
  )
]

支持 obl#sub[θ] 而非 adj 的另一论据是对像 put 这类同时次范畴化 obj 和 obl#sub[θ] 的动词的派生名词的处理。如果动词 put 要求 subj、obj 和 obl#sub[loc]，那么动名词 putting 是否要求 poss、obl#sub[loc] 和 adj？鉴于位置短语的语义限制在动词派生名词短语中仍然保留，obl#sub[loc] 似乎是合理的；但这样一来，假定动词的 obj 降格为 adj，并在语法功能层级上移动到 obl#sub[loc] 论元之下（Belyaev 2023b [本卷]），就显得奇怪。这将意味着在诸如 (30) 的例子中，adj 会自然地先于被次范畴化的 obl。#box[#footnote[(30a) 和 (30b) 中的例子分别取自 http://edition.cnn.com/TRANSCRIPTS/1702/06/nday.06.html（2021 年 7 月 6 日访问）和 https://www.goodreads.com/review/show/1326602940（2019 年 7 月 6 日访问）。]]

#ex(30)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.35em, align: (left + top, left + top),
    [a.], [All right, Republicans are denouncing President Donald Trump because of his apparent defense of Russian President Vladimir Putin and his putting of the United States and Putin’s Kremlin on moral equivalent grounds.],
    [b.], [her constant placing of the Hills on a pedestal]
  )
]

另一方面，Payne et al. (2013: 795) 论证说“经验事实表明名词的补足语与修饰语之间的区分是没有根据的。没有合理的方式为二者之间作区分提供动因……我们假定对从前被归类为补足语或附加语的短语不作结构区分：所有名词在语法上都视为非关系性的，直到与一个依存语结合”。Payne et al. 的分析并未在 LFG 中形式化，但与 Przepiórkowski (2016, 2017) 近来的 LFG 工作相关；后者论证反对论元与附加语的区分。如果接受这一观点，那么就名词短语依存语而言，obl#sub[θ] 与 adj 的问题便无关紧要了。

在一些语言中，主要论元标记与次要论元标记的分布不同于上文英语中看到的模式。正如 Laczkó (1995, 2000；另见 Laczkó 2007, 2017) 所表明的，匈牙利语中的事件名词化要求客体论元表达为与格领属者或主格领属者，而施事必须处理为形容词化的后置词修饰语。因此匈牙利语中没有与英语 Edith’s smashing of the vase 中所涉映射相当的映射。

对 Laczkó (2000) 而言，匈牙利语事件名词的联结模式本质上是作格性的：不及物事件名词的 subj 和及物事件名词的 obj 映射到 poss，而及物事件名词的 subj 映射到 by 短语。

#subsec[示例分析]

从第 3.2 节和第 3.3 节已经可以清楚看到，对于名词短语内部有哪些语法功能可用以及它们在 c-结构中的位置，存在不同观点。这里我们将用基于不同假设的两个英语名词短语分析，以及一个显示出有趣差异的威尔士语分析来加以说明。

基于关于 c-结构和名词短语内部语法功能的一些假设，我们为 (31) 中的名词短语得到 (32) 中的带标注树，以及 (33) 中相关的 f-结构；其中我们简化了 obl#sub[of] 和 adj 的 pred 值。

#ex(31)[
  the commission’s discussion of the issue last week
]

#ex(32)[
  #ctreebox(above: 0.2em, below: 0.2em, ctree(spread: 0.88, (
    [DP],
    (tn([DP], [#box[$(arrow.t "poss") = arrow.b$]]), [the commission’s]),
    (tn([D′], [#box[$(arrow.t) = arrow.b$]]),
      (tn([NP], [#box[$(arrow.t) = arrow.b$]]),
        (tn([NP], [#box[$(arrow.t) = arrow.b$]]),
          (tn([N], [#box[$(arrow.t) = arrow.b$]]), [discussion]),
          (tn([PP], [#box[$(arrow.t "obl" theta) = arrow.b$]]), [of the issue])
        ),
        (tn([DP], [#box[$(arrow.b in (arrow.t "adj"))$]]), [last week])
      )
    )
  )))
]

#ex(33)[
  #align(center)[
    #fs(
      ("pred", "‘discussion〈(poss), oblof〉’"),
      ("oblof", fs(("pred", "‘issue’"))),
      ("poss", fs(("pred", "‘commission’"), ("def", "+"))),
      ("adj", ${\, #fs(("pred", "‘last week’")) \,}$)
    )
  ]
]

在 (32) 和 (33) 中，我们选择用 poss 和 obl#sub[θ] 分别表示主要论元和次要论元，并假定它们是 discussion 的可选论元。就 c-结构而言，我们假定可以区分 of the issue 作为补足语的附着与 last week 作为附加语的附着，尽管我们承认支持这一区分的论证绝非毫无歧义。该分析中没有限定词元素出现，因此 DP 的中心语由通常所称的经济性原则（Principle of Economy of Expression）消除（综述见 Belyaev 2023a [本卷]；不同版本见 Bresnan et al. 2016: 90–2 和 Toivonen 2003；批判性讨论见 Dalrymple et al. 2015）。另一种可能，如果把 ’s 分析为附着词，则可假定它填充 D 位置（参看 (16) 中对阿姆哈拉语定指标记的类似假设），这样也可以解释限定词与 poss 之间的互补分布。然而 Lowe (2016) 提出了反对这类分析的论证，转而给出一种词汇共享分析，其中 ’s 既可分析为词缀也可分析为附着词。词汇共享分析利用表示词串的维度，即 s-串，它映射到层级 c-结构。在某些情况下，s-串中的一个元素可以与 c-结构中的两个节点关联；在本例中，’s 同时映射到领属者的 N 和 D 中心语。在这一分析中，虽然领属者是 DP 范畴，但非领属者名词短语被假定为 NP 范畴，其标示语位置可以由非投射 D（在 LFG 中表示为 D̂，见 Belyaev 2023a: 第 2.1 节 [本卷]）填充，也可以由领属者 DP 填充，从而解释领属者与限定词的互补性。

最好用一个能证明词缀地位的例子来展示这一分析，例如 ’s 因其所附着短语的末词具有某种属性而未被显式表达的情形，如 (34) 所示，其中 species 采用不规则“所有格”形式 species’。体现词汇共享分析的带标注树见 (35)。

#ex(34)[
  the species’ immunity
]

#ex(35)[
  #align(center)[
    #canvas(length: 1cm, {
      let nd(x, y, body, ann: none) = {
        draw.content((x, y), text(size: 9pt, body))
        if ann != none {
          draw.content((x, y - 0.33), text(size: 7.0pt, fill: luma(35), ann))
        }
      }
      let ln(x1, y1, x2, y2) = draw.line((x1, y1), (x2, y2), stroke: 0.6pt + luma(40))
      // 根节点
      nd(0, 0, [NP])
      // 左支：DP
      nd(-1.55, -0.9, [DP], ann: [#box[$(arrow.t "poss") = arrow.b$]])
      nd(-2.45, -1.85, [NP], ann: [#box[$(arrow.t) = arrow.b$]])
      nd(-0.8, -1.85, [D], ann: [#box[$(arrow.t) = arrow.b$]])
      nd(-3.0, -2.95, [D], ann: [#box[$(arrow.t "spec") = arrow.b$]])
      nd(-1.9, -2.95, [N′], ann: [#box[$(arrow.t) = arrow.b$]])
      nd(-1.9, -3.85, [N], ann: [#box[$(arrow.t) = arrow.b$]])
      nd(-1.9, -4.85, [species’])
      nd(-3.0, -3.85, [the])
      // 右支：N′ → N → immunity
      nd(1.75, -0.9, [N′], ann: [#box[$(arrow.t) = arrow.b$]])
      nd(1.75, -1.8, [N], ann: [#box[$(arrow.t) = arrow.b$]])
      nd(1.75, -2.75, [immunity])
      // 边（带注释的节点从注释下方起线）
      ln(0, -0.2, -1.55, -0.85)
      ln(0, -0.2, 1.75, -0.85)
      ln(-1.55, -1.35, -2.45, -1.8)
      ln(-1.55, -1.35, -0.8, -1.8)
      ln(-2.45, -2.3, -3.0, -2.9)
      ln(-2.45, -2.3, -1.9, -2.9)
      ln(-1.9, -3.4, -1.9, -3.8)
      ln(-3.0, -3.4, -3.0, -3.8)
      ln(-1.9, -4.3, -1.9, -4.8)
      ln(-0.8, -2.3, -0.8, -4.85)
      ln(-0.8, -4.85, -1.35, -4.85)
      ln(1.75, -1.35, 1.75, -1.75)
      ln(1.75, -2.25, 1.75, -2.7)
    })
  ]
]

Sadler (2000) 提出了一个威尔士语名词短语的 LFG 分析，并将其与 Rouveret (1994) 提出的中心语移位分析相对照。Sadler 假定 NP 结构，功能 poss 位于 NP 的标示语位置。#box[#footnote[注意 Sadler (2000: 97, 注 17) 指出，如果接受诸如 poss 之类的话语导向功能出现在功能范畴标示语中的主张，那么 DP 分析就适合威尔士语名词短语；但她指出，文中发展的分析可以重新表述为 DP 结构。]] 这一分析捕捉了领属者与定指限定词的互补性——这也是威尔士语的一种属性——并且解释了整个名词短语的定指性。包含领属者的名词短语的定指性由领属者内部定冠词 y(r) 的出现决定；如果有嵌套领属者，则由最深层嵌入的领属者内部决定。这种互补性被假定为定冠词的属性。(36) 中词汇条目的第一个等式捕捉互补性，第二个捕捉定指特征。

#ex(36)[
  #grid(columns: (auto, auto), column-gutter: 1.2em, align: (left + top, left + top),
    [y(r) ‘the’],
    [#grid(columns: (auto,), row-gutter: 0.25em,
      [#box[$not (arrow.t "poss")$]],
      [#box[$(arrow.t "def") = +$]]
    )]
  )
]

考虑 (37) 中的名词短语，其中有三个层叠的领属者（注意英语 bank manager 中的 ‘bank’ 在威尔士语中实现为领属者）。

#ex(37)[
  Welsh
  #gloss((("cath", "cat"), ("merch", "daughter"), ("rheolwr", "manager"), ("y", "the"), ("banc", "bank")))
  ‘银行经理的女儿的猫’
]

Sadler (2000: 101) 假定的带标注 c-结构树及相关 f-结构见 (38) 和 (39)。这里我们看到领属者如何被标注为与其女儿共享 def 特征，从而确保最深层嵌入的领属者的定指性决定整个名词短语的定指性。在 (39) 中，我们还看到 poss 在普通名词（cat 和 manager）与关系名词（daughter）之间论元地位的差异，这类似 (20) 中对普通名词和动词派生名词的说明。

#ex(38)[
  #ctreebox(above: 0.2em, below: 0.2em, ctree(spread: 0.86, (
    [NP],
    (tn([N′], [#box[$(arrow.t) = arrow.b$]]),
      (tn([N], [#box[$(arrow.t) = arrow.b$]]), [cath])
    ),
    (tn([NP], [#box[$(arrow.t "poss") = arrow.b$] #linebreak() #box[$(arrow.t "def") = (arrow.b "def")$]]),
      (tn([N′], [#box[$(arrow.t) = arrow.b$]]),
        (tn([N], [#box[$(arrow.t) = arrow.b$]]), [merch])
      ),
      (tn([NP], [#box[$(arrow.t "poss") = arrow.b$] #linebreak() #box[$(arrow.t "def") = (arrow.b "def")$]]),
        (tn([N′], [#box[$(arrow.t) = arrow.b$]]),
          (tn([N], [#box[$(arrow.t) = arrow.b$]]), [rheolwr])
        ),
        (tn([DP], [#box[$(arrow.t "poss") = arrow.b$] #linebreak() #box[$(arrow.t "def") = (arrow.b "def")$]]),
          (tn([D], [#box[$(arrow.t) = arrow.b$]]),
            [y #linebreak() #text(size: 7.0pt)[#box[$(arrow.t "def") = +$]]]
          ),
          (tn([NP], [#box[$(arrow.t) = arrow.b$]]), [banc])
        )
      )
    )
  )))
]

#ex(39)[
  #align(center)[
    #fs(
      ("pred", "‘cat〈〉(↑poss)’"),
      ("def", "+"),
      ("poss", fs(
        ("pred", "‘daughter〈(↑poss)〉’"),
        ("def", "+"),
        ("poss", fs(
          ("pred", "‘manager〈〉(↑poss)’"),
          ("def", "+"),
          ("poss", fs(("pred", "‘bank’"), ("def", "+")))
        ))
      ))
    )
  ]
]

#sec[名词短语与“话语功能”]

在第 3 节中，我们提到了结构—功能关联原则，它规定功能范畴的标示语承载话语功能。当然，这并不意味着这是 df 唯一可以出现的位置（例如见 Laczkó 2014，他为匈牙利语提供了 df 出现在 VP 标示语位置的证据）。尽管名词短语不太可能允许与小句成分相同范围的话语功能，语言仍可能在名词短语内部保留用于强调或对比焦点的位置；在下文中，我们将以最广义的方式使用 df，指任何在信息结构上标记的位置（Zaenen 2023 [本卷]）。

Babungo（贝努埃—刚果语系草地区）具有激进的中心语前置名词短语。(40) 中的例子说明了这一点，涵盖了一系列元素。#box[#footnote[pst2 和 pst4 指不同的过去时标记。]]

#ex(40)[
  Babungo
  #grid(columns: (1.2em, 1fr), column-gutter: 0.4em, row-gutter: 0.45em, align: (left + top, left + top),
    [a.], [#gloss((("ká", "money"), ("wî", "that"))) ‘那笔钱’（Schaub 1985: 73）],
    [b.], [#gloss((("yílwáŋ", "hammers"), ("têe", "five"))) ‘五把锤子’（Schaub 1985: 74）],
    [c.], [#gloss((("ŋgá", "antelope"), ("kwàlə̀", "big"))) ‘一只大羚羊’（Schaub 1985: 72）],
    [d.], [#gloss((("tə́sàw", "pipes"), ("tə̄́", "your"))) ‘你的管子’（Schaub 1985: 72）],
    [e.], [#gloss((("ghɨ́", "loaf"), ("!wée", "child"))) ‘那孩子的面包’（Schaub 1985: 76）],
    [f.], [#gloss((("wěembwā", "child"), ("fáŋ", "who"), ("tǐi", "father"), ("wi", "his"), ("sɨ́", "pst2"), ("sáŋ", "beat.pfv"), ("(ŋwə́)", "him"))) ‘一个被他父亲打过的孩子’（Schaub 1985: 34）],
    [g.], [#gloss((("shúu", "mouth"), ("ŋìi", "house"), ("wúumbǎ", "friend"), ("wī", "his"))) ‘他朋友家的门’（Schaub 1985: 76）]
  )
]

Babungo 有若干表示强调的元素。可以像 (41) 那样与名词短语关联的元素 ŋkèe 和 shèˈ 被描写为强调副词。然而，由于它们也可以修饰 PP、A(P) 和 Adv(P)，我们可以假定它们位于名词短语外部。

#ex(41)[
  Babungo
  #grid(columns: (1.2em, 1fr), column-gutter: 0.4em, row-gutter: 0.45em, align: (left + top, left + top),
    [a.], [#gloss((("ŋkèe", "very"), ("ŋkáw", "chair"), ("kāŋ", "my"))) ‘我自己的椅子’（Schaub 1985: 74）],
    [b.], [#gloss((("shèˈ", "only"), ("ŋkáw", "chair"), ("kə́bwə̄", "bad"))) ‘只是一把坏椅子’（Schaub 1985: 74）]
  )
]

与我们考察名词短语内 df 更相关的是领属者和指示词的强调形式，它们位于名词之前，如 (42) 所示。#box[#footnote[强调指示词也可以位于名词之后（Schaub 1985: 73）。]]

#ex(42)[
  Babungo
  #grid(columns: (1.2em, 1fr), column-gutter: 0.4em, row-gutter: 0.45em, align: (left + top, left + top),
    [a.], [#gloss((("yíŋkíi", "that.emph"), ("tɨ̄", "tree"))) ‘那棵特定的树’（Schaub 1985: 73）],
    [b.], [#gloss((("ntɨ̌ɨ", "your.emph"), ("tə́sáw", "pipes"))) ‘你自己的管子’（Schaub 1985: 73）]
  )
]

还有一个否定焦点元素 tǔu，它可以像 (43) 那样位于中心名词之前。

#ex(43)[
  Babungo
  #grid(columns: (1.2em, 1fr), column-gutter: 0.4em, row-gutter: 0.45em, align: (left + top, left + top),
    [a.], [#gloss((("tǔu", "even"), ("wə̀", "person"), ("mùˈ", "one"), ("(nè", "pst4"), ("kée", "neg"), ("lùu", "be"), ("shɔ́", "there"), ("mē)", "neg"))) ‘甚至没有一个人在那里。’（Schaub 1985: 75）],
    [b.], [#gloss((("(ŋwə́", "he"), ("nə̀", "pst4"), ("kée", "neg"), ("kɔ̀)", "give.pfv"), ("tǔu", "even"), ("fá", "thing"), ("(shée", "to.me"), ("mē)", "neg"))) ‘他什么也没给我。’（Schaub 1985: 75）]
  )
]

如 (44) 所示，我们假定位于名词短语外部的强调副词可以与强调领属者和指示词共现。

#ex(44)[
  Babungo
  #grid(columns: (1.2em, 1fr), column-gutter: 0.4em, row-gutter: 0.45em, align: (left + top, left + top),
    [a.], [#gloss((("shèˈ", "only"), ("yíŋkíi", "that.emph"), ("ŋkáw", "chair"))) ‘只是那把特定的椅子’（Schaub 1985: 77）],
    [b.], [#gloss((("shèˈ", "only"), ("ŋkǎŋ", "my.emph"), ("ŋkáw", "chair"), ("kî", "that"))) ‘只是那把属于我的椅子’（Schaub 1985: 77）]
  )
]

非焦点指示词与非焦点领属者可以共现 (45a)，焦点所有格与非焦点指示词也可以共现 (45b)。

#ex(45)[
  Babungo
  #grid(columns: (1.2em, 1fr), column-gutter: 0.4em, row-gutter: 0.45em, align: (left + top, left + top),
    [a.], [#gloss((("ŋkáw", "chair"), ("kāŋ", "my"), ("kî", "that"))) ‘我的那把椅子’（Schaub 1985: 77）],
    [b.], [#gloss((("ŋkǎŋ", "my.emph"), ("ŋkáw", "chair"), ("kî", "that"))) ‘那把属于我的椅子’（Schaub 1985: 77）]
  )
]

然而，强调指示词与强调所有格不能共现。#box[#footnote[强调指示词不能与任何领属者共现。]] 类似地，强调否定词 tǔu 也不能与强调指示词或强调所有格共现。(44) 中的例子表明，对两个强调元素与同一名词短语关联并无普遍限制，因此我们可以假定，排除强调指示词与强调所有格或 tǔu 共现的约束是一条名词短语内部结构约束。换言之，名词短语内部似乎存在一个唯一专属的、在信息结构上享有特权的位置。根据结构—功能映射，我们可能期望这是某个功能投射的标示语，因而 (2) 或 (4) 中的树是合适的。然而，没有其他明显证据支持功能投射的存在。Babungo 没有冠词；有一种所谓“回指指示形容词”（Schaub 1985: 97），但其位置不会被当作它作为投射性 D 的证据。Babungo 名词短语内部有严格次序：中心名词 > A > Poss > Nom > Dem > Q > PP > RelC（Schaub 1985: 77），但没有层级结构的证据。#box[#footnote[唯一的例外涉及强制性领属（不可让渡与亲属关系），它们出现在中心名词与 A 之间。]] 由于语序自由通常被当作支持平坦结构的证据之一，我们在第 2.2 节提到过反向使用该标准的可能性，即假定严格语序可能表明层级结构。然而，我们这里为 Babungo 数据所论证的解读表明，即使没有其他层级结构的证据，语序仍可以是严格的。这种非层级性的次序限制可以在 LFG 中通过线性优先规则来刻画（Dalrymple et al. 2019: 144–145）。不过，这在 LFG 文献中尚未得到广泛探讨。有趣的是，与 Babungo（中心语前置，并可论证具有一个位于首位、信息结构上享有特权的位置）相比，Ingush（东北高加索语）始终是中心语后置名词短语，并且有一个位于名词之后、信息结构上享有特权的位置（Nichols 2011），因此在某种意义上提供了 Babungo 的镜像。

于是我们看到证据表明，不同语言中的名词短语可能包含专门与话语功能标记关联的位置。然而，这些位置不必是功能投射的标示语，而可能是词汇投射的标示语（平行于 Laczkó 在匈牙利语中提出的 VP 的 DF 标示语）。不过，关于名词短语内部话语功能标记的研究相对较少，还需要更多工作来确立跨语言的模式和限制。#box[#footnote[确实考虑名词短语内部话语结构维度的作者包括 Charters (2014) 和 Chisarik & Payne (2001, 2003)。]]

#sec[结论]

在本章中，我们探讨了 LFG 中名词短语分析的若干方面。LFG 内部关于名词短语 c-结构的研究相对较少，不过有一些值得注意的例外，我们在本章中已经提及。然而，小句层面的构型性程度及其分析方法一直是许多 LFG 工作的焦点。因此，在第 2 节中，我们考虑了这些分析如何能够转移到名词短语。我们论证说，可以找到严格构型性、部分构型性和非构型性名词短语的例子，因而在小句层面发展出的三个整体构型性层级的 c-结构分析可以移用到名词短语。在第 2.2 节中，我们还根据 LFG 中对功能范畴通常采取的限制性处理，考虑了功能范畴在名词短语中的使用。

另一方面，论元结构和语法功能在名词短语中的作用在 LFG 中得到了充分研究。然而，对于哪些语法功能在名词短语内部相关，或者名词的论元如何与动词的论元相关联，尚无共识。在第 3 节中，我们回顾并评估了文献中的若干提议。我们还考虑了内中心结构—功能关联原则（Bresnan et al. 2016: 105, 117）如何应用于名词短语中语法功能与结构之间的关系。

尽管名词短语不太可能涉及与小句相同范围的信息结构概念，但强调和对比等基本概念确实适用。在第 4 节中，我们论证说，有些语言在名词短语内部有一个位置用于基本语法化的话语功能。在我们考虑的语言中，这是位于名词短语边缘的位置：在中心语前置语言（Babungo）中位于中心语之前，在中心语后置语言（Ingush）中位于中心语之后。然而，我们的考察相对浅显，这些语言的名词短语值得进一步研究。

#sec[致谢]

本文的一部分曾作为在堪培拉澳大利亚国立大学举行的 LFG 2019 会议上的报告内容，Börjars 感谢会上收到的评论。我们感谢三位审稿人，他们的意见帮助澄清了许多问题。

#refhead()

#refitem[Abney, Steven. 1987. The English noun phrase in its sentential aspect. Cambridge, MA: Massachusetts Institute of Technology. (Doctoral dissertation).]

#refitem[Al Sharifi, Budour & Louisa Sadler. 2009. The adjectival construct in Arabic. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’09 conference, 26–43. Stanford: CSLI Publications.]

#refitem[Allen, Cynthia L. 2007. Variation in the NP/DP in Old English. In Annie Zaenen, Jane Simpson, Tracy Holloway King, Jane Grimshaw, Joan Maling & Chris Manning (eds.), Architectures, rules, and preferences: Variations on themes by Joan W. Bresnan, 3–20. Stanford: CSLI Publications.]

#refitem[Alsina, Alex. 2010. The Catalan definite article as lexical sharing. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’10 conference, 5–25. Stanford: CSLI Publications.]

#refitem[Andrews, Avery D. 2023. Clause structure and configurationality. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 375–424. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185952.]

#refitem[Arnold, Doug & Louisa Sadler. 2014. The big mess construction. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’14 conference, 47–67. Stanford: CSLI Publications.]

#refitem[Asudeh, Ash & Gianluca Giorgolo. 2012. Flexible composition for optional and derived arguments. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’12 conference, 64–84. Stanford: CSLI Publications.]

#refitem[Asudeh, Ash, Gianluca Giorgolo & Ida Toivonen. 2014. Meaning and valency. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’14 conference, 68–88. Stanford: CSLI Publications.]

#refitem[Austin, Peter K. & Joan Bresnan. 1996. Non-configurationality in Australian aboriginal languages. Natural Language & Linguistic Theory 14(2). 215–268. DOI: 10.1007/bf00133684.]

#refitem[Baker, Mark C. 2003. Lexical categories: Verbs, nouns, and adjectives. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511615047.]

#refitem[Beermann, Dorothee & Binyam Ephrem. 2007. The definite article and possessive marking in Amharic. In Frederick Hoyt, Nikki Seifert, Alexandra Teodorescu, Jessica White & Stephen Wechsler (eds.), Texas Linguistics Society 9: Morphosyntax of underrepresented languages, 21–32. Stanford: CSLI Publications.]

#refitem[Belyaev, Oleg. 2023a. Core concepts of LFG. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 23–96. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185936.]

#refitem[Belyaev, Oleg. 2023b. Grammatical functions in LFG. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 97–161. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185938.]

#refitem[Belyaev, Oleg. 2023c. Introduction to LFG. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 3–22. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185934.]

#refitem[Bermúdez-Otero, Ricardo & John R. Payne. 2011. There are no special clitics. In Alexandra Galani, Glyn Hicks & George Tsoulas (eds.), Morphology and its interfaces, 57–96. Amsterdam: John Benjamins. DOI: 10.1075/la.178.06ber.]

#refitem[Blake, Barry J. 1983. Structure and word order in Kalkatungu: The anatomy of a flat language. Australian Journal of Linguistics 3. 143–176. DOI: 10.1080/07268608308599307.]

#refitem[Bögel, Tina, Miriam Butt & Sebastian Sulger. 2008. Urdu Ezafe and the morphology-syntax interface. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’08 conference, 129–149. Stanford: CSLI Publications.]

#refitem[Börjars, Kersti, Erika Chisarik & John Payne. 1999. On the justification for functional categories in LFG. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’99 conference. Stanford: CSLI Publications.]

#refitem[Börjars, Kersti, Pauline Harries & Nigel Vincent. 2016. Growing syntax: The development of a DP in Northern Germanic. Language 92. e1–37. DOI: 10.1353/lan.2016.0002.]

#refitem[Börjars, Kersti, Christopher Hicks & John Payne. 2018. Interdependencies in Chinese noun phrases. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’18 conference, 109–128. Stanford: CSLI Publications.]

#refitem[Börjars, Kersti, Rachel Nordlinger & Louisa Sadler. 2019. Lexical-Functional Grammar: An introduction. Cambridge, UK: Cambridge University Press. DOI: 10.1017/9781316756584.]

#refitem[Bošković, Željko. 2008. What will you have, DP or NP? In Emily Elfner & Martin Walkow (eds.), Proceedings of the 37th annual meeting of the North Eastern Linguistic Society, vol. 1, 101–114. Amherst: GLSA.]

#refitem[Bošković, Željko. 2012. On NPs and clauses. In Günther Grewendorf & Thomas Ede Zimmermann (eds.), Discourse and grammar: From sentence types to lexical categories, 179–246. Berlin: De Gruyter Mouton.]

#refitem[Bresnan, Joan. 2001. Lexical-Functional Syntax. Oxford: Blackwell.]

#refitem[Bresnan, Joan, Ash Asudeh, Ida Toivonen & Stephen Wechsler. 2016. Lexical-Functional Syntax. 2nd edn. (Blackwell Textbooks in Linguistics 16). Malden, MA: Wiley-Blackwell.]

#refitem[Bresnan, Joan & Jonni M. Kanerva. 1989. Locative inversion in Chicheŵa: A case study of factorization in grammar. Linguistic Inquiry 20(1). 1–50.]

#refitem[Bresnan, Joan & Lioba Moshi. 1990. Object asymmetries in comparative Bantu syntax. Linguistic Inquiry 21. 147–186.]

#refitem[Bresnan, Joan & John Mugane. 2006. Agentive nominalizations in Gĩkũyũ and the theory of mixed categories. In Miriam Butt, Mary Dalrymple & Tracy Holloway King (eds.), Intelligent linguistic architectures: Variations on themes by Ronald M. Kaplan, 201–234. Stanford: CSLI Publications.]

#refitem[Butt, Miriam, Tracy Holloway King, María-Eugenia Niño & Frédérique Segond. 1999. A grammar writer’s cookbook. Stanford: CSLI Publications.]

#refitem[Charters, Helen. 2004. Functional uncertainty in the Mandarin nominal: A unified analysis of relative clauses and locative structures. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’04 conference, 149–166. Stanford: CSLI Publications.]

#refitem[Charters, Helen. 2014. Anchor: A df in DP. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’14 conference, 200–220. Stanford: CSLI Publications.]

#refitem[Chisarik, Erika & John R. Payne. 2001. Modelling possessor constructions in LFG: English and Hungarian. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’01 conference, 33–46. Stanford: CSLI Publications.]

#refitem[Chisarik, Erika & John R. Payne. 2003. Modelling possessor constructions in LFG: English and Hungarian. In Miriam Butt & Tracy Holloway King (eds.), Nominals: Inside and out, 181–199. Stanford: CSLI Publications.]

#refitem[Chomsky, Noam. 1986. Barriers. Cambridge, MA: The MIT Press.]

#refitem[Comrie, Bernard. 1976. The syntax of action nominals: A cross-linguistic study. Lingua 40. 177–201.]

#refitem[Dalrymple, Mary. 2001. Lexical Functional Grammar (Syntax and Semantics 34). New York: Academic Press. DOI: 10.1163/9781849500104.]

#refitem[Dalrymple, Mary, Ronald M. Kaplan & Tracy Holloway King. 2015. Economy of Expression as a principle of syntax. Journal of Language Modelling 3(2). 377–412. DOI: 10.15398/jlm.v3i2.82.]

#refitem[Dalrymple, Mary, John J. Lowe & Louise Mycock. 2019. The Oxford reference guide to Lexical Functional Grammar. Oxford: Oxford University Press. DOI: 10.1093/oso/9780198733300.001.0001.]

#refitem[Dimitrova-Vulchanova, Mila & Olga Mišeska Tomić. 2009. Introduction. In Mila Dimitrova-Vulchanova & Olga Mišeska Tomić (eds.), Investigations in the Bulgarian and Macedonian nominal expression. Trondheim: Tapir Academic Press.]

#refitem[Dipper, Stefanie. 2005. German quantifiers: Determiners or adjectives? In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’05 conference, 100–115. Stanford: CSLI Publications.]

#refitem[Duncan, Lachlan. 2003. The syntactic structure of Tz’utujil Maya. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’03 conference, 164–183. Stanford: CSLI Publications.]

#refitem[Falk, Yehuda N. 2001a. Constituent structure and grammatical functions in the Hebrew action nominal. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’01 conference, 83–103. Stanford: CSLI Publications.]

#refitem[Falk, Yehuda N. 2001b. Lexical-Functional Grammar: An introduction to parallel constraint-based syntax. Stanford: CSLI Publications.]

#refitem[Falk, Yehuda N. 2002. The place of possessors in a theory of grammatical functions. Unpublished manuscript, Department of English, The Hebrew University of Jerusalem. http://pluto.mscc.huji.ac.il/~msyfalk/POSS.pdf.]

#refitem[Falk, Yehuda N. 2007. Constituent structure and gfs in the Hebrew nominal phrase. In Annie Zaenen, Jane Simpson, Tracy Holloway King, Jane Grimshaw, Joan Maling & Chris Manning (eds.), Architectures, rules, and preferences: Variations on themes by Joan W. Bresnan, 103–126. Stanford: CSLI Publications.]

#refitem[Findlay, Jamie Y., Roxanne Taylor & Anna Kibort. 2023. Argument structure and mapping theory. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 699–778. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185966.]

#refitem[Flegel, Kenneth M. 2002. Subacute bacterial endocarditis observed: The illness of Alfred S. Reinhart. Canadian Medical Association Journal 167(12). 1379–1383.]

#refitem[Franks, Steven. 2015. Speculations on DP structure: Macedonian vs. Bulgarian. In Małgorzata Szajbel-Keck, Roslyn Burns & Darya Kavitskaya (eds.), Formal approaches to Slavic linguistics: The first Berkeley meeting, 56–76. Ann Arbor: Michigan Slavic Publications.]

#refitem[Giorgolo, Gianluca & Ash Asudeh. 2012. Missing resources in a resource-sensitive semantics. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’12 conference, 219–239. Stanford: CSLI Publications.]

#refitem[Grimshaw, Jane. 1990. Argument structure. Cambridge, MA: The MIT Press.]

#refitem[Hale, Ken. 1993. Core structures and adjunctions in Warlpiri syntax. In Norbert Corver & Henk van Riemsdijk (eds.), Studies on scrambling: Movement and non-movement approaches to free word-order phenomena, 185–219. Berlin: Mouton de Gruyter.]

#refitem[Halpern, Aaron. 1995. On the placement and morphology of clitics. Stanford: CSLI Publications.]

#refitem[Hudson, Richard. 1984. Word Grammar. Oxford: Blackwell.]

#refitem[Hudson, Richard. 1987. Zwicky on heads. Journal of Linguistics 23. 109–132. DOI: 10.1017/s0022226700011051.]

#refitem[Jelinek, Eloise. 1984. Empty categories and non-configurational languages. Natural Language & Linguistic Theory 2. 39–76. DOI: 10.1007/BF00233713.]

#refitem[King, Tracy Holloway. 1995. Configuring topic and focus in Russian. Stanford: CSLI Publications.]

#refitem[Koptjevskaja-Tamm, Maria. 1993. Nominalizations. London: Routledge. DOI: 10.4324/9780203214640.]

#refitem[Koptjevskaja-Tamm, Maria. 2002. Action nominal constructions in the languages of Europe. In Frans Plank (ed.), Noun phrase structure in the languages of Europe, 723–759. Berlin: De Gruyter.]

#refitem[Kornfilt, Jaklin & John Whitman. 2011. Afterword: Nominalizations in syntactic theory. Lingua 121. 1297–1313. DOI: 10.1016/j.lingua.2011.01.008.]

#refitem[Kramer, Ruth. 2010. The Amharic definite marker and the syntax–morphology interface. Syntax 13(3). 196–240. DOI: 10.1111/j.1467-9612.2010.00139.x.]

#refitem[Kroeger, Paul R. 1993. Phrase structure and grammatical relations in Tagalog. Stanford: CSLI Publications.]

#refitem[Laczkó, Tibor. 1995. The syntax of Hungarian noun phrases – A lexical-functional approach (Metalinguistica 2). Frankfurt am Main: Peter Lang.]

#refitem[Laczkó, Tibor. 2000. Derived nominals, possessors, and lexical mapping theory in Hungarian DPs. In Miriam Butt & Tracy Holloway King (eds.), Argument realization, 189–227. Stanford: CSLI Publications.]

#refitem[Laczkó, Tibor. 2007. Revisiting possessors in Hungarian DPs: A new perspective. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’07 conference, 343–362. Stanford: CSLI Publications.]

#refitem[Laczkó, Tibor. 2014. Essentials of an LFG analysis of Hungarian finite sentences. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’14 conference, 325–345. Stanford: CSLI Publications.]

#refitem[Laczkó, Tibor. 2017. Modelling (in)definiteness, external possessors and (typological) variation in Hungarian possessive DPs. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’17 conference, 243–263. Stanford: CSLI Publications.]

#refitem[Lee, Hanjung. 2003. Parallel optimization in case systems. In Miriam Butt & Tracy Holloway King (eds.), Nominals: Inside and out, 15–58. Stanford: CSLI Publications.]

#refitem[Levin, Lori S., Malka Rappaport & Annie Zaenen (eds.). 1983. Papers in Lexical-Functional Grammar. Bloomington, IN: Indiana University Linguistics Club.]

#refitem[Lødrup, Helge. 2011. Norwegian possessive pronouns: Phrases, words or suffixes? In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’11 conference, 339–359. Stanford: CSLI Publications.]

#refitem[Louagie, Dana & Jean-Christophe Verstraete. 2016. Noun phrase constituency in Australian languages: A typological study. Linguistic Typology 20(1). 25–80. DOI: 10.1515/lingty-2016-0002.]

#refitem[Lowe, John J. 2015. Degrees of degrammaticalization: A lexical sharing approach to the English possessive. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’15 conference, 208–228. Stanford: CSLI Publications.]

#refitem[Lowe, John J. 2016. English possessive ’s: Clitic and affix. Natural Language & Linguistic Theory 34. 157–195. DOI: 10.1007/s11049-015-9300-1.]

#refitem[Lowe, John J. 2017. Transitive nouns and adjectives: Evidence from Early Indo-Aryan. Oxford: Oxford University Press.]

#refitem[Lowe, John J. 2020. Mixed projections and syntactic categories. Journal of Linguistics 56(2). 315–357. DOI: 10.1017/S0022226719000100.]

#refitem[Lyons, Christopher. 1999. Definiteness. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511605789.]

#refitem[Lyons, John. 1977. Semantics, vol. II. Cambridge, UK: Cambridge University Press. DOI: 10.1017/CBO9780511620614.]

#refitem[Meakins, Felicity & Rachel Nordlinger. 2014. A grammar of Bilinarra: An Australian aboriginal language of the Northern Territory. Berlin: De Gruyter Mouton. DOI: 10.1515/9781614512745.]

#refitem[Mittendorf, Ingo & Louisa Sadler. 2005. Numerals, nouns and number in Welsh NPs. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’05 conference, 294–312. Stanford: CSLI Publications.]

#refitem[Mittendorf, Ingo & Louisa Sadler. 2008. NP would like to meet GF: A Welsh adjectival construction. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’08 conference, 373–393. Stanford: CSLI Publications.]

#refitem[Nichols, Johanna. 2011. Inguish grammar. Berkeley: University of California Press.]

#refitem[Nordlinger, Rachel. 1998. Constructive case: Evidence from Australian languages. Stanford: CSLI Publications.]

#refitem[Payne, John R. & Rodney Huddleston. 2002. The noun phrase. In Rodney Huddleston & Geoffrey K. Pullum (eds.), The Cambridge grammar of the English language, 323–523. Cambridge, UK: Cambridge University Press.]

#refitem[Payne, John R., Geoffrey K. Pullum, Barbara C. Scholz & Eva Berlage. 2013. Anaphoric one and its implications. Language 89(4). 794–829. DOI: 10.1353/lan.2013.0071.]

#refitem[Przepiórkowski, Adam. 2016. How not to distinguish arguments from adjuncts in LFG. In Doug Arnold, Miriam Butt, Berthold Crysmann, Tracy Holloway King & Stefan Müller (eds.), Proceedings of the joint 2016 conference on Head-Driven Phrase Structure Grammar and Lexical Functional Grammar, 560–580. Stanford: CSLI Publications.]

#refitem[Przepiórkowski, Adam. 2017. Hierarchical lexicon and the argument/adjunct distinction. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’17 conference, 348–367. Stanford: CSLI Publications.]

#refitem[Rappaport, Malka. 2006 [1983]. On the nature of derived nominals. In Miriam Butt & Tracy Holloway King (eds.), Lexical semantics in LFG, 121–148. Stanford: CSLI Publications. Originally published as Levin, Rappaport & Zaenen (1983: 113–142).]

#refitem[Raza, Ghulam & Tafseer Ahmed Khan. 2011. Argument scrambling within Urdu NPs. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’11 conference, 461–481. Stanford: CSLI Publications.]

#refitem[Ritchie, Sandy. 2016. Two cases of prominent internal possessor constructions. In Doug Arnold, Miriam Butt, Berthold Crysmann, Tracy Holloway King & Stefan Müller (eds.), Proceedings of the joint 2016 conference on Head-Driven Phrase Structure Grammar and Lexical Functional Grammar, 620–640. Stanford: CSLI Publications.]

#refitem[Rosenbach, Anette. 2002. Genitive variation in English: Conceptual factors in synchronic and diachronic studies. Berlin: De Gruyter Mouton. DOI: 10.1515/9783110899818.]

#refitem[Rouveret, Alain. 1994. Le syntaxe du gallois. Paris: Editions CNRS.]

#refitem[Sadler, Louisa. 2000. Noun phrase structure in Welsh. In Miriam Butt & Tracy Holloway King (eds.), Argument realization, 73–109. Stanford: CSLI Publications.]

#refitem[Sadler, Louisa. 2003. Coordination and asymmetric agreement in Welsh. In Miriam Butt & Tracy Holloway King (eds.), Nominals: Inside and out, 85–118. Stanford: CSLI Publications.]

#refitem[Sadock, Jerrold M. 1991. Autolexical Syntax: A theory of parallel grammatical representations. Chicago: University of Chicago Press.]

#refitem[Schaub, Willi. 1985. Babungo. London: Croom Helm.]

#refitem[Schultze-Berndt, Eva & Candide Simard. 2012. Constraints on noun phrase discontinuity in an Australian language: The role of prosody and information structure. Linguistics 50. 1015–1058. DOI: 10.1515/ling-2012-0032.]

#refitem[Sells, Peter. 2001. Structure, alignment and optimality in Swedish. Stanford: CSLI Publications.]

#refitem[Simpson, Jane. 1991. Warlpiri morpho-syntax: A lexicalist approach. Dordrecht: Kluwer Academic Publishers.]

#refitem[Snijders, Liselotte. 2012. Issues concerning constraints on discontinuous NPs in Latin. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’12 conference, 565–581. Stanford: CSLI Publications.]

#refitem[Snijders, Liselotte. 2015. The nature of configurationality in LFG. Oxford: University of Oxford. (D.Phil. Thesis).]

#refitem[Spector, Ilona. 2009. Hebrew floating quantifiers. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’09 conference, 520–540. Stanford: CSLI Publications.]

#refitem[Spencer, Andrew. 2015. Participial relatives in LFG. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’15 conference, 378–398. Stanford: CSLI Publications.]

#refitem[Strunk, Jan. 2005. Pro-drop in nominal possessive constructions. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’05 conference, 447–467. Stanford: CSLI Publications.]

#refitem[Toivonen, Ida. 2003. The phrase structure of non-projecting words: A case study of Swedish particles (Studies in Natural Language and Linguistic Theory 58). Dordrecht: Kluwer Academic Publishers.]

#refitem[Tsunoda, Tasaku. 2011. A grammar of Warrongo. Berlin: De Gruyter. DOI: 10.1515/9783110238778.]

#refitem[Vincent, Nigel & Kersti Börjars. 2010. Complements of adjectives: A diachronic approach. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’10 conference, 458–478. Stanford: CSLI Publications.]

#refitem[Wescoat, Michael T. 2007. Preposition-determiner contractions: An analysis in Optimality-Theoretic Lexical-Functional Grammar with lexical sharing. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’07 conference, 439–459. Stanford: CSLI Publications.]

#refitem[Williford, Sean. 1998. Two issues in the syntax of Welsh noun phrases: An LFG approach. Unpublished manuscript, Stanford University.]

#refitem[Zaenen, Annie. 2023. Information structure. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 823–853. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185972.]

#refitem[Zwicky, Arnold M. 1985. Heads. Journal of Linguistics 21. 1–29. DOI: 10.1017/s0022226700010008.]
