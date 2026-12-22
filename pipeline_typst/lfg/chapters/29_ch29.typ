#import "../template.typ": *

// 与 template.typ 中的 refitem 版式一致（兼容当前 Typst 对长度参数的要求）
#let refitem(body) = block(width: 100%, above: 0pt, below: 0.42em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.3em, justify: false, leading: 0.72em)
  #set text(size: 8.9pt)
  #body
]

// 逐词对照网格：cols 为列数，cells 依次给出词形行与注释行
#let ig(cols, ..cells) = text(size: 8.6pt, grid(
  columns: cols, column-gutter: 0.52em, row-gutter: 0.12em,
  align: left, ..cells
))

// 子例（a. b. c. ...）排版
#let subitems(..items) = {
  let cells = items.pos().flatten().enumerate().map(((i, it)) =>
    if calc.odd(i) { block(breakable: false, width: 100%, it) } else { it }
  )
  grid(
    columns: (1.5em, 1fr), column-gutter: 0.35em, row-gutter: 0.42em,
    align: (left + top, left + top), ..cells
  )
}

#chap(29, [LFG 与凯尔特语])
#byline[詹妮·格雷弗（Jenny Graver）]
#affil[奥斯陆大学（University of Oslo）]

#sec[引言]

本章概述 LFG 对凯尔特语中两种语言——爱尔兰语和威尔士语——语法现象的研究。与在其他理论中相比，LFG 对凯尔特语的研究较少，但现有的研究触及了任何语言学理论或语言研究中的重要课题，例如语序、语法功能、一致关系以及存在动词。本章据此组织，讨论了诸如 VP 的有无、无人称与被动动词形式、关系从句与无界依存、动词一致，以及爱尔兰语系词（copula）句法等问题。凯尔特语是少数语言，本章的论述也围绕着研究处于这种境况的语言所固有的挑战展开。

#subsec[凯尔特语]

历史上，凯尔特语分为大陆凯尔特语和海岛凯尔特语。对于高卢语和凯尔特伊比利亚语等大陆凯尔特语，留存的材料非常少。海岛凯尔特语通常分为两个语支：包含爱尔兰语、苏格兰盖尔语和曼岛语的盖尔语支（Gaelic 或 Goidelic），以及由威尔士语、布列塔尼语和康沃尔语组成的布立吞语支（British 或 Brythonic）。盖尔语支和布立吞语支有时分别被称为 Q 凯尔特语和 P 凯尔特语，这反映了印欧语 \*/kw/ 在盖尔语支中演变为 /k/、在布立吞语支中演变为 /p/ 的情况（Schmidt 2002: 68）。

所有现代凯尔特语都是少数语言，受到英语或法语作为多数语言的强烈影响。尽管有复兴康沃尔语和曼岛语的运动，但这些语言已没有在世的传统母语者。

在这样一些少数语言中，第二语言学习者的人数可能多于母语者；因此，任何语言学领域的研究者都应当清楚自己正在研究的是该语言的哪一种变体。例如，据估计爱尔兰语有 141,000 名第一语言使用者，以及 1,030,000 名第二语言使用者（Eberhard et al. 2019）。这意味着实际上存在着两个爱尔兰语语言共同体：一是官方爱尔兰语区——盖尔塔赫特（Gaeltacht，复数 Gaeltachtaí）——的乡村共同体；二是城市中的第二语言学习者共同体，他们继续用自己的语言抚养子女，这似乎正在发展出该语言的新变体。McCloskey (2003) 描述了在这种境况下研究爱尔兰语所涉及的一些问题。正如 McCloskey 所指出的，即便只是为了理论句法的目的而选择研究哪一种变体，这个问题也充满了对相关语言使用者造成痛苦影响的可能。Kennard 关于布列塔尼语语序（Kennard 2014），以及关于布列塔尼语的一种无人称结构和首音变异#box[#footnote[见第 1.2 节。]]的研究（Kennard 2019），是另外一些很好的例子，展示了研究这类少数语言所涉及的复杂之处。

另一个需要注意的问题是这些语言口语变体与书面变体之间的差异；这种区分在威尔士语中尤为突出，但也与爱尔兰语相关。本章中不同变体发挥作用的地方包括爱尔兰语动词一致（方言、语域和历史演变，见第 4.2 节）以及爱尔兰语数词（“学校”语言与口语，见第 4.3 节）。

#subsec[关于本章的选题]

与其他理论相比，LFG 对凯尔特语的研究相对较少，而且现有的研究涉及非常不同的主题。我的目标是写出一章概述，展示这种广度。这意味着没有足够的篇幅来详细呈现所有相关理论或所有相关语言结构。本章提供了理论性和语法性资源的参考文献，包括本手册中的其他章节。我鼓励读者查阅所引用的文献。

本章介绍的研究往往是针对单一语言中单一语法现象的单独研究。这些研究对我们理解 LFG 和凯尔特语有什么贡献？该研究的理论背景是什么？我通过与其他理论框架中对凯尔特语研究的比较，以及通过介绍凯尔特语中 LFG 尚未解释的相关语法现象，指出 LFG 中仍有待完成的工作。我希望这能对今后的研究者有所帮助，他们或希望帮助填补我们以 LFG 理论理解凯尔特语族方面的空白，或希望以 LFG 为框架研究凯尔特语。

首音变异系统是凯尔特语中一个核心现象的显著例子，但它在 LFG 中很少受到关注。所有凯尔特语都有首音变异系统，其中词首音段的音系变化由词汇、形态句法或句法条件触发。以爱尔兰语为例，该语言有两种首音变异，称为弱化（lenition）和鼻化（eclipsis）。下面给出这些变异如何影响辅音的一些例子。在这些例子中，尖音符表示腭化辅音（相对于软腭化辅音），传统语法分别称之为“细音”和“粗音”。

#ex(1)[
  爱尔兰语中的一些首音变异：拼写与发音（Mac Eoin 2002: 109）\
  #align(center)[
    #table(columns: 3, align: center, stroke: none, inset: (x: 0.7em, y: 0.16em),
      table.hline(stroke: 0.8pt),
      table.header([*原形*], [*弱化*], [*鼻化*]),
      table.hline(stroke: 0.5pt),
      [c \ #text(size: 8.2pt)[/k/, /k′/]], [ch \ #text(size: 8.2pt)[/x/, /ç/]], [gc \ #text(size: 8.2pt)[/g/, /g′/]],
      [d \ #text(size: 8.2pt)[/d/, /d′/]], [dh \ #text(size: 8.2pt)[/ɤ/, /j/]], [nd \ #text(size: 8.2pt)[/N/, /N′/]],
      [f \ #text(size: 8.2pt)[/f/, /f′/]], [fh \ #text(size: 8.2pt)[（不发音）]], [bhf \ #text(size: 8.2pt)[/w/, /v′/]],
      [s \ #text(size: 8.2pt)[/s/, /s′/]], [sh \ #text(size: 8.2pt)[/h/, /ç/]], [N/A],
      table.hline(stroke: 0.8pt),
    )
  ]
]

首音变异也许是总体上传闻最广的凯尔特语现象之一（参见 Harlow 1989、Ball & Müller 1992、Tallerman 2006 等众多文献）。这或许是一个原因，说明为何很难找到超越计算方法（例如 Mittendorf & Sadler (2006) 使用 XLE 语法开发环境及相关有限状态与分词工具对威尔士语首音变异的分析）的 LFG 研究。然而，当首音变异与所讨论的语法现象发生互动时，它经常被提及，例如第 3.4 节讨论的爱尔兰语关系句。

#sec[语序]

#subsec[引言]

凯尔特语表现出基本的 VSO 语序。例如正如 Fife (2002: 16) 所指出的，凯尔特语不仅在基本语序上是 VSO 的——它们还表现出 Joseph Greenberg 所提出的基本 VSO 语序的蕴含特征：它们是介词性的；可以说它们通过非动词成分的前置而表现出 SVO 作为交替语序，或许更准确地应描写为 XVO；它们有句首疑问助词、动词前的 wh-词以及位于助动词之后的主要动词；并且作为主要规则，它们表现出中心词后修饰。

本节围绕 LFG 对小句层面基本 VSO 语序的分析展开，主要问题是凯尔特语中是否存在 VP。正如我们将看到的，Sadler (1997) 和 Bresnan (2001) 分析威尔士语的 VSO 语序，是为了发展和说明 LFG 的一些非常核心的概念。

#subsec[是否存在 VP？]

关于凯尔特语的一个核心理论讨论是 VP 的有无。在 LFG 之外的其他理论中，关于这个问题的早期研究包括 Sproat (1985) 对威尔士语、McCloskey (1983) 对爱尔兰语以及 Anderson & Chung (1977) 对布列塔尼语的研究。

如前所述，除了 VSO 之外，凯尔特语在不同类型的小句中还表现出各种表层语序。Tallerman (1998: 22–23) 区分了她所称的“凯尔特语限定小句中的两种主要语序模式”。第一种模式是限定词汇动词位于句首，其后是主语、宾语以及任何可选成分——换句话说，就是标准的 VSOX 语序，如 (2) 的威尔士语和 (3) 的爱尔兰语所示。

#ex(2)[
  威尔士语（Tallerman 1998: 23）\
  #ig(6,
    [Rhoddais], [i], [afal], [i’r], [bachgen], [ddoe.],
    [give.pst.1sg], [I], [apple], [to.def], [boy], [yesterday],
  )\
  ‘我昨天给了那个男孩一个苹果。’
]

#ex(3)[
  爱尔兰语（Ó Siadhail 1989: 205）\
  #ig(6,
    [Labhrann], [Mícheál], [Gaeilge], [le], [Cáit], [go minic.],
    [speak.prs], [Mícheál], [Irish], [to], [Cáit], [often],
  )\
  ‘米歇尔经常对凯特说爱尔兰语。’
]

Tallerman (1998: 22–23) 提到的另一种无标记语序是一种迂说（periphrastic）结构：句首是限定助动词，其后是主语以及一个非限定动词及其补足语，再后是任何可选成分。下面给出威尔士语 (4) 和爱尔兰语 (5) 的例子，二者都说明了进行体结构。

#ex(4)[
  威尔士语（Tallerman 1998: 23）\
  #ig(6,
    [Mae], [o’n], [adeiladu], [tai], [ym], [Mangor.],
    [be.prs], [he.prog], [build], [houses], [in], [Bangor],
  )\
  ‘他正在班戈建造房屋。’
]

#ex(5)[
  爱尔兰语（Mac Eoin 2002: 131）\
  #ig(5,
    [Tá], [mé], [ag], [baint], [fhéir.],
    [be.prs], [I], [prog], [cut], [grass.gen],
  )\
  ‘我正在割草。’
]

在这种结构中，可以用分裂结构（cleft construction）将非限定动词及其补足语前置，如 (6) 的威尔士语所示。正如我们将看到的，这被视为威尔士语中存在 VP 的一个证据。

#ex(6)[
  威尔士语（Bresnan 2001: 128）\
  #ig(7,
    [Adeiladu], [tai], [ym], [Mangor], [a], [wnaeth], [o.],
    [build], [houses], [in], [Bangor], [rel], [do.pst.3sg], [he],
  )\
  ‘他在班戈建造了房屋。’（VP 焦点）
]

(6) 展示了带有定助动词“do”的迂说结构；非限定动词“build”及其补足语被前置。爱尔兰语中也有类似的前置，如 (7) 中的迂说结构所示：

#ex(7)[
  爱尔兰语（引自 McCloskey 1983，转引自 Carnie 2005: 14）：
  #grid(
    columns: (auto, auto, auto, auto, auto, auto, auto, auto, auto, auto),
    column-gutter: 0.45em, row-gutter: 0.12em, align: left,
    text(size: 8.2pt)[Má’s], text(size: 8.2pt)[ag], text(size: 8.2pt)[cuartughadh], text(size: 8.2pt)[leanbh], text(size: 8.2pt)[do], text(size: 8.2pt)[dhearbhrathra], text(size: 8.2pt)[a], text(size: 8.2pt)[tá], text(size: 8.2pt)[tú], text(size: 8.2pt)[...],
    text(size: 8.0pt)[if.cop], text(size: 8.0pt)[prog], text(size: 8.0pt)[seek], text(size: 8.0pt)[child], text(size: 8.0pt)[your], text(size: 8.0pt)[brother], text(size: 8.0pt)[rel], text(size: 8.0pt)[be.prs], text(size: 8.0pt)[you], text(size: 8.0pt)[...],
  )\
  ‘如果你是在寻找你兄弟的孩子……’
]

另一个经常被提出来支持 VSO 语言中存在 VP 的论据，是诸如照应约束之类的结构依存的主语/宾语不对称（Carnie & Guilfoyle 2000: 5–6 及其中参考文献）。(8) 中的例子说明了威尔士语中的照应不对称：

#ex(8)[
  威尔士语（Borsley 2006: 476）#box[#footnote[在 Borsley (2006: 476) 中注释为 ‘m’。]]\
  #subitems(
    ([a.], [#ig(4,
      [Welodd], [Gwyn], [ei], [hun.],
      [see.prs.3sg], [Gwyn], [3sg.m], [self],
    ) \ ‘格温看见了他自己。’]),
    ([b.], [#ig(4,
      [\*Welodd], [ei], [hun], [Megan.],
      [see.prs.3sg], [3sg.f], [self], [Megan],
    ) \ 原意：‘梅根看见了她自己。’]),
  )
]

然而，如果像在 LFG 中那样，把约束条件视为 f-结构层面的问题（Rákosi 2023 [本卷]），那么上面的例子就不是支持 VSO 语言中存在 VP 的论据。

基于上面 (6) 和 (7) 这类例子，Bresnan (2001: 126–131) 与 Sadler (1997) 一致，主张威尔士语中存在 VP#box[#footnote[关于爱尔兰语系词小句作为这种 VSO 语言分析的可能反例，参见 Carnie (2005) 的讨论。]]，如 (9) 中的树所示。对 Bresnan (2001: 126ff) 而言，这一论证在于给出一个她所谓的“f-结构在 c-结构中非组合性”的例子，更具体地说，对于威尔士语和其他凯尔特语而言，限定 VP 可以是不连续的，并且其中心词可以出现于短语其余部分之外。关键在于，这把凯尔特语语序的分析置于 LFG 的核心概念和分析语境中，例如结构—功能映射、向心性以及扩展中心词（见 Belyaev 2023 [本卷]）。

#ex(9)[
  威尔士语语序\
  #subitems(
    ([a.], [‘约翰看见了一条龙。’（Broadwell 2005: 2） \
      #ctreebox(above: 0.2em, below: 0.2em, ctree(spread: 0.95, (
        [IP],
        ([I #linebreak() #text(size: 7.2pt)[#box[$arrow.t = arrow.b$]]], [gwelodd #linebreak() #text(size: 7.0pt)[see.3sg.pst]]),
        ([S #linebreak() #text(size: 7.2pt)[#box[$arrow.t = arrow.b$]]],
          ([NP #linebreak() #text(size: 7.2pt)[#box[$(arrow.t "subj") = arrow.b$]]], [Siôn #linebreak() #text(size: 7.0pt)[John]]),
          ([VP #linebreak() #text(size: 7.2pt)[#box[$arrow.t = arrow.b$]]],
            ([NP #linebreak() #text(size: 7.2pt)[#box[$(arrow.t "obj") = arrow.b$]]], [ddraig #linebreak() #text(size: 7.0pt)[dragon]])
          )
        )
      )))
    ]),
    ([b.], [‘约翰看见了一条龙。’（Bresnan 2001: 128） \
      #ctreebox(above: 0.2em, below: 0.2em, ctree(spread: 1.0, (
        [IP],
        ([I #linebreak() #text(size: 7.2pt)[#box[$arrow.t = arrow.b$]]], [gwnaeth #linebreak() #text(size: 7.0pt)[do.pst.3sg]]),
        ([S #linebreak() #text(size: 7.2pt)[#box[$arrow.t = arrow.b$]]],
          ([NP #linebreak() #text(size: 7.2pt)[#box[$(arrow.t "subj") = arrow.b$]]], [Siôn #linebreak() #text(size: 7.0pt)[John]]),
          ([VP #linebreak() #text(size: 7.2pt)[#box[$arrow.t = arrow.b$]]],
            ([V #linebreak() #text(size: 7.2pt)[#box[$arrow.t = arrow.b$]]], [weld #linebreak() #text(size: 7.0pt)[see]]),
            ([NP #linebreak() #text(size: 7.2pt)[#box[$(arrow.t "obj") = arrow.b$]]], [ddraig #linebreak() #text(size: 7.0pt)[dragon]])
          )
        )
      )))
    ]),
  )
]

在这一分析中，位于 I(nfl) 位置的 V 是 VP 的扩展中心词。(9)a 中的树展示了标准的 VSO 语序，而 (9)b 则展示了一个威尔士语迂说结构：限定助动词“do”位于句首，其后是主语、一个非限定动词及其补足语。

更广泛地说，这一分析涉及任何语言学理论中的几个非常核心的问题：VP 的地位是什么？是否宜于对一种语言中的不同结构维持统一的分析？例如可比较 Borsley (2006)，他反对对威尔士语限定、非迂说小句采用中心词提升/不连续 VP 的分析。Borsley 承认迂说结构中有可能出现 VP，但认为由此并不能推出限定、非迂说小句中也有 VP。

在凯尔特语语序方面，无论在一般语言学还是在 LFG 中，都还有更多工作要做，例如考虑到布列塔尼语显然表现出动词第二（verb-second）效应（Schafer 1995、Tallerman 1998: 22、Stephens 2002: 400），以及现代布列塔尼语中 SVO 与 V2 结构的发展（Timm 1989、Kennard 2014 等）。关于威尔士语成分结构的讨论，另见 Sadler (2006: 1779–1783)。

#subsec[其他一些语序模式]

在 LFG 中，到目前为止除小句的 VSO 结构之外，对凯尔特语语序的研究相对较少。一个重要的例外是 Sadler (1998) 的文章《没有中心词移位的威尔士语名词短语》（“Welsh NPs without head movement”），讨论威尔士语名词短语的结构。她的出发点是威尔士语中名词结构与动词结构的相似性，这种相似性导致了凯尔特语名词短语的中心词移位式分析，即中心词 N 提升到功能范畴位置，这与为 VSO 小句所描述的扩展中心词分析相平行。Sadler 从概念和经验两方面反对这种对威尔士语名词短语的分析。她转而提出一种分析：威尔士语名词没有补足语，看起来像名词补足语的成分其实是附加语。这就消除了对此类数据进行中心词提升分析的必要。

凯尔特语中 NP 与 VP 之间的这些相似之处是另一个值得进一步研究的领域。所提出的问题比凯尔特语更为广泛：正如 Sadler (1998: 2) 所指出的，对凯尔特语名词短语的中心词提升分析是仿照对闪米特语名词短语的分析而建立的，后者与凯尔特语结构显示出相似性。

在本节的引言中，我提到了一些与 VSO 语序相对应的凯尔特语显著类型学特征。其中之一是前置或分裂（clefting）。下面用爱尔兰语和威尔士语说明凯尔特语的前置模式（参见 Tallerman 1998: 31–34 等）。爱尔兰语分裂结构的基本结构是：系词 + 分裂短语 + 关系助词 + 句子剩余部分。这在 (10) 中通过 (a) 一个标准的 VSO 句子、(b) 主语前置、(c) 副词前置来说明：

#ex(10)[
  爱尔兰语（Sulger 2009: 571）：
  #subitems(
    ([a.], [#ig(5,
      [Léigh], [an], [múinteoir], [leabhar], [inné.],
      [read.pst], [def], [teacher], [book], [yesterday],
    ) \ ‘老师昨天读了一本书。’]),
    ([b.], [#ig(9,
      [Is], [é], [an], [múinteoir], [a], [léigh], [an], [leabhar], [inné.],
      [cop], [agr], [def], [teacher], [rel], [read.pst], [def], [book], [yesterday],
    ) \ ‘是老师昨天读了一本书。’]),
    ([c.], [#ig(8,
      [Is], [inné], [a], [léigh], [an], [múinteoir], [an], [leabhar.],
      [cop], [yesterday], [rel], [read.pst], [def], [teacher], [def], [book],
    ) \ ‘老师是在昨天读了一本书。’]),
  )
]

在威尔士语中，相应的结构没有系词，只留下关系助词作为分裂的唯一标记（Watkins 2002: 336–337）：

#ex(11)[
  威尔士语（Watkins 2002: 337）\
  #ig(6,
    [y], [bachgen], [a], [welodd], [y], [dyn],
    [def], [boy], [rel], [see.pst.3sg], [def], [man],
  )\
  ‘是那个男孩看见了那个男人。’
]

凯尔特语中的分裂结构#box[#footnote[另可比较 Borsley (2020)，这是 HPSG 中对 wh-疑问句、自由关系从句和分裂句的比较分析。Borsley 提出威尔士语分裂结构涉及同一性述谓（identity predication）。如前所述，今天的威尔士语分裂句中并不出现系词。这使 Borsley 提出，在现代威尔士语中同一性述谓与该结构相关联，而在中古威尔士语中系词确实出现，分裂句的同一性述谓则与系词相关联。]]在 LFG 中受到的关注相对较少，但可参见 Sulger (2009)，其分析建立在爱尔兰语系词分析的基础之上。

#sec[论元]

#subsec[引言]

本节首先分析现代爱尔兰语所谓的“自主”（autonomous）动词形式及其从被动动词发展而来的历史演变，然后将其与威尔士语无人称动词形式作简要对比。这些分析涉及任何语法理论中的一个关键课题，即动词语义与句法功能之间的映射。自主动词之后，将描述威尔士语中的一种模式：其中形容词短语据说选择宾语。相关作者认为，这一分析引发了关于如何最好地理解动词次范畴化之外领域的语法功能等更广泛的问题。最后，在 LFG 对无界依存的分析背景下简要讨论爱尔兰语关系从句。

#subsec[被动与无人称]

所有凯尔特语的动词范式都包含一种称为“自主”或“无人称”（Fife 2002: 14）的动词形式。有两篇博士论文在 LFG 框架内研究这种动词形式：Graver (2010) 研究爱尔兰语自主动词，Arman (2015) 研究威尔士语“无人称被动”以及另一种称为 get-被动的威尔士语被动。两篇论文都使用了经 Kibort (2007, 2014) 修订的词汇映射理论（LMT）（参见 Findlay et al. 2023 [本卷]）。

关于现代爱尔兰语自主动词的一些经典研究是 Stenson (1989) 和 McCloskey (2007)。它们的主要结论是：现代爱尔兰语自主动词是一个具有无人称主语的主动动词，其语义类似于法语的 on 等。在爱尔兰语中，这个主语在音系上是空的。基于这一结论，Graver (2010, 2011) 提出了对现代爱尔兰语自主动词及其历史演变的 LFG 分析。

(12) 给出了现代爱尔兰语自主动词的例子：

#ex(12)[
  爱尔兰语
  #subitems(
    ([a.], [#ig(9,
      [Tugadh], [an], [corp], [chun], [na], [reilige], [agus], [cuireadh], [é.],
      [bring.pst.aut], [def], [corpse], [to], [def], [graveyard], [and], [put.pst.aut], [it],
    ) \ ‘尸体被带到墓地，然后被埋葬了。’（Graver 2010: 4）]),
    ([b.], [#ig(7,
      [Deir], [siad], [go], [gcuirfear], [ar], [ath-chúirt], [é.],
      [say.prs], [they], [that], [put.fut.aut], [on], [re-court], [it],
    ) \ ‘他们说将会提起上诉。’（Graver 2010: 9）]),
  )
]

如第 4.2 节所示，现代爱尔兰语动词范式混合了所谓综合形式（表达人称和数）与分析形式（与独立代词连用）。因此，自主形式可以解释为一种表达无人称意义主语的综合形式，类似于第三人称单数主语等。

施事短语#box[#footnote[关于主张将施事短语分析为旁格而非附加语的论据，见 Graver (2010: 60–61 及其中参考文献)。]]与自主动词连用是不合语法的。这是支持主动、无人称分析而非被动分析的论据。假定把施事短语分析为旁格而非附加语，那么把自主动词分析为主动的综合形式就能预测这种不合语法性，因为动词的第一个论元映射到无人称主语，从而无法再映射到施事短语。(13) 说明了施事短语与自主动词连用的不合语法性。

#ex(13)[
  爱尔兰语（Stenson 1989: 382）\
  #ig(4,
    [\*buaileadh], [Ciarraí], [{ag, le}], [Gaillimh],
    [beat.pst.aut], [Kerry], [{by, with}], [Galway],
  )\
  原意：‘凯里被戈尔韦打败了。’[在板棍球比赛或类似比赛中]
]

支持同一结论的另一个论据是受事论元上的宾语标记（(13) 中的 é ‘it’）。Stenson 如下所示说明这一点，表明用主语代词 siad ‘they’ 代替宾语代词 iad 是不合语法的：

#ex(14)[
  爱尔兰语（Stenson (1989: 384)）\
  #ig(3,
    [buaileadh], [aríst], [iad/\*siad],
    [beat.pst.aut], [again], [them/\*they],
  )\
  ‘他们又被打败了。’
]

此外，自主动词可以或多或少与所有动词连用，包括不及物动词和非肇始动词（unaccusative verbs）。关于支持主动无人称分析的更多数据，请参见上述文献。

与经典 LMT 相比，Kibort (2007) 重新表述了论元与语法功能之间的映射原则，并提出了如下映射原则。

#ex(15)[
  映射原则（Kibort 2007: 16）\
  #block(inset: (left: 1.5em, right: 0.5em))[
    有序论元映射到标记性层级上与之相容的最高（即标记最少）的功能。[强调为原文所加]
  ]
]

(15) 中提到的标记性层级是 (16) 给出的经典层级，而它又基于 (17) 所示的 f-结构功能的特征分解：

#ex(16)[
  句法功能按标记性的偏序（Bresnan (2001: 309)）\
  #align(center)[$"subj" < "obj", quad "obl"_theta < "obj"_theta$]
]

#ex(17)[
  f-结构功能的特征分解（Bresnan 2001: 308）\
  #align(center)[
    #table(columns: 3, align: center, stroke: none, inset: (x: 0.5em, y: 0.16em),
      [], [$[-r]$], [$[+r]$],
      table.hline(stroke: 0.5pt),
      [$[-o]$], [subj], [$"obl"_theta$],
      [$[+o]$], [obj], [$"obj"_theta$],
    )
  ]
]

因此，对于一个及物自主动词，a-结构与 f-结构之间的映射就像下面这样，其中 impers 是“无人称”的缩写——这一映射类似于带有任何种类主语的常规主动及物动词。

#ex(18)[
  映射：及物自主动词（Graver 2010: 62）\
  #align(center)[
    #table(columns: 5, align: center, stroke: none, inset: (x: 0.42em, y: 0.12em),
      [verb [aut.trans.]], [$chevron.l$], [arg1], [arg2], [$chevron.r$],
      [], [], [$[-o]$], [$[-r]$], [],
      [], [], [$[-r]$], [$[+o]$], [],
      table.hline(start: 2, end: 4, stroke: 0.6pt),
      [], [], [$"subj"_"impers"$], [obj], [],
    )
  ]
]

可以表述三种不同的形态句法操作，以处理带施事短语和不带施事短语的被动化，以及第二个论元映射到主语功能（典型被动）或宾语功能（无人称被动）的情况。所有这些操作都产生被动动词，其映射与将自主动词分析为带有无人称主语的主动动词（如 (18) 所示）不相容。

当被动句中没有施事短语时，arg1 映射为零/∅（Bresnan 2001: 310）。当施事短语出现时，它映射到 $"obl"_theta$（Kibort 2007: 17–19）。在典型被动中，arg2 映射到 subj，作为标记最少的相容功能。在无人称被动中，一种称为宾语保留（object preservation）的操作把 arg2 映射到 obj，这导致映射的标记性增加。

根据 Graver (2010, 2011)，这些映射关系真正发挥作用的地方在于对现代爱尔兰语自主动词历史发展的分析。在古爱尔兰语中，就上述映射而言，自主动词的性质显得自相矛盾。Graver (2010: 179) 总结如下：

#ex(19)[
  古爱尔兰语自主动词的性质：
  #subitems(
    ([a.], [它出现在几乎所有动词的范式中，涵盖每一种时/体/语气范畴，包括不及物动词和非肇始动词，如实体动词（substantive verb，第 5.1 节）以及固有方向运动动词。（关于爱尔兰语自主动词语境下 LFG 中的被动化与非肇始性，见 Graver (2010: 62–63 及其中参考文献)。）]),
    ([b.], [第三人称受事被标记为主语：名词用主格，动词与其数一致，若受事为代词则通过动词本身标记。]),
    ([c.], [第一和第二人称受事带有宾语标记，使用中缀代词。]),
    ([d.], [及物动词允许出现施事短语。]),
  )
]

从上述情况到现代爱尔兰语主动无人称的演变，可以用 Kibort (2007) 理论中固有的标记性来概括：由于爱尔兰语形态系统的总体变化，古爱尔兰语“被动”动词的受事被重新分析为动词的宾语而不是主语。由此产生的无人称被动在理论上被预测为比原来的典型被动标记性更高，因为已经施加了一个额外的形态句法操作/标记性增加，即宾语保留。

由此产生的无主语无人称被动可以视为一个不稳定的范畴；例如 Blevins (2003: 480–481 及其中参考文献) 提出，无主语无人称被动往往具有不定的人类施事解释，因此无主语无人称被动实际上会与主动无人称难以区分，从而容易发生重新分析。当爱尔兰语中的自主动词被重新分析为包含一个无人称主动主语时，就不再需要形态句法上的标记性增加——但关于精确指出此类历史变化之原因的困难，见 Graver (2010: 200–203) 的讨论。

换句话说，就上面说明的形态句法操作以及由此产生的无人称与被动结构而言，古爱尔兰语自主动词的地位可以称为矛盾的或不清楚的。类似的情况似乎也适用于现代威尔士语：例如，威尔士语无人称动词形式既可以与施事短语连用，也可以与非肇始动词连用。Arman (2015) 从 LFG 角度分析了这一现象。Arman 并未断定威尔士语“无人称”动词实际上是被动还是主动，但提出 LFG，尤其是修订后的映射理论，足够灵活，可以解释威尔士语数据（Arman 2015: 第 7.3 段）。Arman 方法的优势在于数据量大、与该语言中其他被动的比较，尤其是对无人称动词形式与不同语义动词类别互动的详细分析（第 6 章）。对古爱尔兰语自主动词进行类似的 LFG 分析将会非常有意思。

#subsec[一种威尔士语形容词结构]

Mittendorf & Sadler (2008) 分析了一种包含名词短语作为成分的威尔士语形容词短语结构。他们称之为“in-respect-of”结构，(20) 说明了这一点：其中形容词 byr ‘short’（短）和 trwm ‘heavy’（重）后面分别跟着包含属格附着代词的名词短语，这里代词是 ei ‘her’（她的）：

#ex(20)[
  威尔士语（Mittendorf & Sadler 2008: 2）\
  #subitems(
    ([a.], [#ig(3,
      [byr], [ei], [thymer],
      [short], [her], [temper],
    ) \ ‘脾气急躁’]),
    ([b.], [#ig(3,
      [trwm], [ei], [chlyw],
      [heavy], [her], [hearing],
    ) \ ‘耳背’]),
  )
]

Mittendorf & Sadler (2008: 19–20) 提出，他们对这一威尔士语结构的分析的主要理论贡献，是呼吁对 LFG 的语法功能作更具体的描写，尤其是在动词次范畴化领域之外。

Mittendorf & Sadler 表明，该结构出现在与形容词短语相似的环境中，如 (21) 中分别说明的定语用法和述谓用法所示。

#ex(21)[
  威尔士语（Mittendorf & Sadler 2008: 9）\
  #subitems(
    ([a.], [#ig(4,
      [merch], [fyr], [ei], [thymer],
      [girl], [short], [her], [temper],
    ) \ ‘一个脾气急躁的女孩’]),
    ([b.], [#ig(6,
      [Mae’r], [ferch], [yn], [fyr], [ei], [thymer.],
      [be.prs.def], [girl], [pred], [short], [her], [temper],
    ) \ ‘这个女孩脾气急躁。’]),
  )
]

他们接着提供证据，依据显然是 Jones (2002) 未发表的工作，支持把形容词—NP 序列分析为一个成分，其中心词是形容词。支持这一分析的现象包括并列——序列中的 NP 可以并列，这表明它是一个次成分（Mittendorf & Sadler 2008: 3）——以及序列中的形容词可以如预期那样被常规副词和其他类型的程度修饰语修饰。

在威尔士语中，修饰阴性单数名词的形容词会发生首音变异。当 in-respect-of 结构修饰阴性单数名词时，它的表现与形容词的预期一致，如 (22) 所示：其中形容词 mawr ‘big’（大）发生弱化，在阴性单数名词 athrawes ‘（女）教师’之后变为 fawr：

#ex(22)[
  威尔士语（Mittendorf & Sadler 2008: 6）\
  #ig(4,
    [athrawes], [fawr], [ei], [pharch],
    [teacher], [big], [her], [respect],
  )\
  ‘一位备受尊敬的女教师’
]

在确定形容词—名词序列是以形容词为中心词的成分之后，Mittendorf & Sadler 的主要问题是：形容词短语中所含名词短语的正确 f-结构分析是什么？它的语法功能是什么？他们回顾并否定了把名词短语分析为 subj 和附加语的做法，并初步得出结论：名词短语是 obj。

他们为这一结构的定语用法和述谓用法给出了 (23) 中的 f-结构（Mittendorf & Sadler 2008: 12）：

#ex(23)[
  f-结构：in-respect-of 结构（Mittendorf & Sadler 2008: 12）\
  #subitems(
    ([a.], [定语用法： \
      #align(center)[#fs(
        ("pred", $"'girl'"_i$),
        ("adj", fset(fs(
          ("pred", "‘short〈OBJ〉’"),
          ("obj", fs(
            ("pred", "‘temper〈POSS〉’"),
            ("poss", fs(("pred", $"'pro'"_i$)))
          ))
        )))
      )]
    ]),
    ([b.], [述谓用法： \
      #align(center)[#fs(
        ("pred", "‘short〈SUBJ, OBJ〉’"),
        ("subj", fs(("pred", $"'girl'"_i$))),
        ("obj", fs(
          ("pred", "‘temper〈POSS〉’"),
          ("poss", fs(("pred", $"'pro'"_i$)))
        ))
      )]
    ]),
  )
]

Mittendorf & Sadler 提出，形容词选择宾语也许听起来令人惊讶，但鉴于 LFG 理论武库中的资源，以及来自瑞典语等语言的一些跨语言支持，他们认为这是一个合理的分析（Mittendorf & Sadler 2008: 18）。不过，他们支持把该结构中的名词分析为 obj 的主要论据，是与一种非常相似的威尔士语 tough 结构的比较，以及名词的强制出现。关于英语 tough 结构在长距离依存语境下的讨论，参见 Kaplan 2023: 第 6 节 [本卷]。威尔士语的 tough 结构如下所示：其中动词性名词作为形容词的 comp，下例中是“to digest”（消化）的动词性名词 treulio；名词的强制出现则反对附加语分析。

#ex(24)[
  威尔士语 tough 结构（Mittendorf & Sadler 2008: 14）\
  #ig(4,
    [bwyd], [anodd], [ei], [dreulio],
    [food], [difficult], [its], [digest],
  )\
  ‘难以消化的食物’
]

#subsec[无界依存——爱尔兰语关系从句]

当动词的一个论元通过关系化从其正常位置移出时会发生什么？爱尔兰语有两种符合可及性层级（Accessibility Hierarchy，Keenan & Comrie 1977）的关系化策略。对这些事实最早的描写之一是 McCloskey (1979)。关于更复杂的威尔士语数据的分析，参见例如 Tallerman (1990) 和 Borsley (2013)。

在传统语法中（如 The Christian Brothers 2002），爱尔兰语的两种关系化策略称为直接关系（direct relative）和间接关系（indirect relative）。直接关系是一种空缺策略，而间接关系使用复指代词。

当关系成分是主语或宾语时，使用直接关系#box[#footnote[弱化和鼻化是爱尔兰语的两种首音变异，如第 1.2 节所解释。它们在注释中分别记作 L（弱化）和 N（鼻化）；后者是对鼻化（eclipsis）的传统但不精确的术语。]]。它使用会引发弱化的关系助词。

#ex(25)[
  爱尔兰语：直接关系（McCloskey 1979: 5–6）
  #subitems(
    ([a.], [关系化主语 \
      #ig(6,
        [an], [fear], [a], [dhíol], [an], [domhan],
        [def], [man], [relL], [sell.pst], [def], [world],
      ) \ ‘出卖了世界的男人’]),
    ([b.], [关系化宾语 \
      #ig(6,
        [an], [scríbhneoir], [a], [mholann], [na], [mic léinn],
        [def], [writer], [relL], [praise.prs], [def], [students],
      ) \ ‘学生们所称赞的作家’]),
  )
]

直接关系在关系化主语时是强制性的，在关系化宾语时最为常见（McCloskey 1979: 6）。然而，由于 VSO 语序在像 (25)b 这样的例子中会造成潜在的歧义，在这些情况下也可以使用带复指代词的间接关系：

#ex(26)[
  爱尔兰语：带关系化宾语的间接关系（McCloskey 1979: 6）\
  #ig(7,
    [an], [scríbhneoir], [a], [molann], [na], [mic léinn], [é],
    [def], [writer], [relN], [praise.prs], [def], [students], [him],
  )\
  ‘学生们所称赞的那位作家’
]

沿着可及性层级继续往下，对于介词宾语和领有者，间接关系是强制性的：

#ex(27)[
  爱尔兰语：间接关系（McCloskey 1979: 6）
  #subitems(
    ([a.], [关系化的介词宾语 \
      #ig(8,
        [an], [fear], [a], [dtabharann], [tú], [an], [t-airgead], [dó],
        [def], [man], [relN], [give.prs], [you], [def], [money], [to.him],
      ) \ ‘你把钱交给的那个男人’]),
    ([b.], [关系化的领有者 \
      #ig(8,
        [an], [fear], [a], [bhfuil], [a], [mháthair], [san], [otharlann],
        [def], [man], [relN], [be.prs], [his], [mother], [in.def], [hospital],
      ) \ ‘母亲在医院的那个男人’]),
  )
]

这些核心的爱尔兰语事实，以及 McCloskey (2002) 描述的一些更边缘的模式，由 Asudeh 在其著作《代词复指的逻辑》（The Logic of Pronominal Resumption，Asudeh 2012: 第 7 章）中作了详细分析。本卷中关于长距离依存的章节（Kaplan 2023 [本卷]）在 LFG 对长距离依存域内 f-结构显式标记的分析发展背景下，简要描述了 Asudeh 的分析——不过应当注意，Kaplan 把自己限制在直接关系的例子，并将其与带有爱尔兰语补足语标记 goN ‘that’ 的句子作比较，后者引出的补足语不在长距离依存的域内。

#sec[一致]

#subsec[引言]

凯尔特语中有许多一致问题在 LFG 框架内仍未得到研究。在本节中，我先介绍爱尔兰语动词变位以及一种威尔士语单个合取项一致模式的分析，然后讨论威尔士语和爱尔兰语中基数词与数词之间的一致关系。所讨论的两种语言在这些领域有明显的相似之处，但也有一些有趣的差异尚缺乏充分的分析。

#subsec[动词一致的若干问题]

表 1#box[#footnote[威尔士语在这方面与爱尔兰语相当不同（见 Borsley et al. 2007: 9–10）。威尔士语显示出完整的综合动词形态范式。文学威尔士语允许空主语；口语威尔士语则不允许。]] 展示了爱尔兰语动词 mol ‘to praise’（赞美）标准变位的一部分。分析形式与综合形式之间存在变异：分析形式带独立代词（或名词）主语，综合形式（以粗体标出）则按人称和数进行变位。

#tableblock(1, [爱尔兰语变位（The Christian Brothers 2002: 95，强调为译者所加）], table(
  columns: 4, align: (left, left, left, left), stroke: none,
  inset: (x: 0.55em, y: 0.16em),
  table.hline(stroke: 0.8pt),
  table.header([], [*现在时*], [*过去时*], [*未完成时*]),
  table.hline(stroke: 0.5pt),
  [1sg], [*molaim*], [mhol mé], [*mholainn*],
  [2sg], [molann tú], [mhol tú], [*mholtá*],
  [3sg], [molann sé/sí], [mhol sé/sí], [mholadh sé/sí],
  [1pl], [*molaimid*], [*mholamar*], [*mholaimis*],
  [2pl], [molann sibh], [mhol sibh], [mholadh sibh],
  [3pl], [molann siad], [mhol siad], [*mholaidís*],
  table.hline(stroke: 0.8pt),
))

爱尔兰语总体上朝着更多分析形式的方向发展，但正如 Ó Siadhail (1989: 182–185) 等所指出的，所有方言中都混合着综合形式和分析形式，其趋势是南部综合形式最多，北部最少。

与爱尔兰语动词一致相关的两个重要描写性概括如下。第一，作为一般规则，综合形式与代词或名词主语不相容，如 (28) 所示。

#ex(28)[
  #ig(2,
    [\*molaim], [mé],
    [praise.prs.1sg], [I],
  )
]

第二，当范式中存在综合形式时，分析形式便不可用（但关于可能的例外见下文）。

Andrews (1990) 以这类爱尔兰语数据为基础，提出了形态阻断原则（Morphological Blocking Principle）。这一原则背后的主要直觉是：如果词库中有一个高度指定的形式，就不能使用指定程度较低的形式（Andrews 1990: 508）。

Andrews (1990) 首先表明，从一般 LFG 架构可以推出综合动词形式不能与名词短语或代词共现。综合动词形式被看作把主语 pred 的值指定为 ‘pro’。主语 NP 会向主语贡献不同的 pred 值，而这被唯一性条件排除（见 Belyaev 2023: 第 3.4.1 节 [本卷]）。

然而，正如 Andrews (1990: 516) 所指出的，唯一性条件不足以排除代词与综合动词形式共现，因为动词形式和代词都把主语的 pred 值指定为 ‘pro’，看起来并不矛盾。为解决这一问题，Andrews 援引了谓词索引原则（Predicate Indexing），他提出该原则“使词汇条目中引入的每个 pred 值获得一个唯一索引，从而将其与结构中的所有其他 pred 值区分开来”（Andrews 1990: 516）。这一原则使综合动词形式和代词主语互斥，因为综合动词形式和主语代词分别贡献的 ‘pro’ 值会带有不同的索引，这反过来又违反了唯一性条件。

最后，为了解释当存在可用的综合形式时分析动词形式与代词主语连用的不合语法性，Andrews (1990) 提出了形态阻断原则：

#block(width: 100%, above: 0.45em, below: 0.55em)[
  #set par(first-line-indent: 1.5em, justify: true, leading: 0.78em)
  假设结构 S 有一个前终结节点 P，由词汇条目 l1 占据；并且存在另一个词汇条目 l2，使得由 l1 的词汇条目确定的 f-结构真包含（properly subsumes）由 l2 的词汇条目确定的 f-结构，且 l2 的词汇条目包含（subsumes）S 中与 P 相关联的 f-结构（在所有合一完成之后的完整结构）。那么 S 被阻断。（Andrews 1990: 519）
]

在此基础上，Sulger (2010) 对爱尔兰语动词一致事实进行了计算 LFG 分析。作为其分析的一部分，Sulger (2010: 169–170) 从计算角度批评了形态阻断原则，指出这一原则的后果是：每当出现分析形式时，都需要在词库中检查是否存在相应的综合形式。如果存在综合形式，分析形式就被阻断。Sulger (2010: 170) 从计算语法的角度论证说，这种方法效率低下，而且对于更大规模的语法是否足够也值得怀疑。

McCloskey & Hale (1984: 491–492 及 §6) 指出，爱尔兰语范式中的变异比上面描述的更大（另见 Ó Siadhail 1989: 182–185），并且在某些情况下，同一个人称—数组合既可以由综合形式表达，也可以由分析形式表达。他们的一些例子列于 (29)：

#ex(29)[
  爱尔兰语（McCloskey & Hale 1984: 491）
  #subitems(
    ([a.], [#ig(1, [chuirfidís], [put.cond.3pl])]),
    ([b.], [#ig(2, [chuirfeadh], [siad], [put.cond], [they])]),
  )
]

这一问题似乎既涉及方言和语域变异，也涉及历史发展，迄今在 LFG 框架内仍是一个研究不足的课题。McCloskey & Hale (1984: 531) 指出，形态阻断可能是今后最有成果的研究路线。

Sadler (1999) 讨论了威尔士语中的另一种一致现象#box[#footnote[关于 LFG 框架内对威尔士语其他并列模式的讨论，见 Sadler (2006)。]]，即 (30) 所说明的单个合取项一致模式：

#ex(30)[
  威尔士语（Sadler 1999: 2）
  #subitems(
    ([a.], [#ig(4,
      [Daeth], [Siôn], [a], [minnau.],
      [come.pst.3sg], [Siôn], [and], [1sg],
    ) \ ‘西恩和我来了。’]),
    ([b.], [#ig(4,
      [Daethost], [ti], [a], [minnau/Siôn.],
      [come.pst.2sg], [2sg], [and], [1sg/Siôn],
    ) \ ‘你和我/西恩来了。’]),
    ([c.], [#ig(6,
      [Roedd], [Mair], [a], [fi], [i], [briodi.],
      [be.pst.3sg], [Mair], [and], [1sg], [to], [marry],
    ) \ ‘梅尔和我将要结婚。’]),
    ([d.], [#ig(6,
      [Roeddwn], [i], [a], [Mair], [i], [briodi.],
      [be.pst.1sg], [1sg], [and], [Mair], [to], [marry],
    ) \ ‘我和梅尔将要结婚。’]),
  )
]

所有这些例子都有一个复数并列主语。当第一个合取项是代词时，动词在人称和数上与代词一致。当第一个合取项是非代词时，动词使用无标记的第三人称单数形式。相同的非对称一致模式既出现在包含领有短语的名词结构中，也出现在介词的宾语中。

Sadler (1999: 3–4) 根据 McCloskey (1986) 的数据提出，爱尔兰语中也存在类似的一致模式。McCloskey 的一些例子列于 (31)：

#ex(31)[
  爱尔兰语（McCloskey 1986: 248）
  #subitems(
    ([a.], [#ig(8,
      [Bhíos], [féin], [agus], [Tomás], [ag], [caint], [le], [chéile.],
      [be.pst.1sg], [self], [and], [Tomás], [prog], [talk], [with], [each.other],
    ) \ ‘托马什和我在互相交谈。’]),
    ([b.], [#ig(8,
      [Bhíos], [-sa], [agus], [Pádraig], [Ó], [Guithín], [le], [pósadh.],
      [be.pst.1sg], [-contr], [and], [Pádraig], [Ó], [Guithín], [to], [marry],
    ) \ ‘帕德莱格·奥·吉廷和我将要结婚。’]),
  )
]

注意这里的 féin 和 -sa#box[#footnote[关于这些及其他成分以及它们不是代词的论据的详尽讨论，见 McCloskey & Hale 1984: 493–496。]] 成分；它们是上述并列模式中强制出现的强调/对比成分。

Andrews (1990: 522–523) 提到了爱尔兰语的这种一致模式。他提出，这给 LFG 分析带来了重大困难，并在他关于形态阻断的论文中将其搁置一边。这类模式也不限于凯尔特语；例如在捷克语、拉丁语和巴勒斯坦阿拉伯语中似乎也有发现（Sadler 1999: 4 及其中参考文献）。

威尔士语数据中有趣的困难在于，正如 Sadler (1999: 15) 所说，“形态句法一致与语义一致在并列结构下分道扬镳”：上面说明的结构与其他并列结构之间的唯一差别在于第一个代词性合取项与动词之间的一致。另一方面，诸如述谓一致之类的数据似乎表明，语义特征消解在威尔士语中对并列结构起作用，而与并列结构是否包含代词无关。

Sadler (1999) 描述了经典 LFG 一致观的两个主要特征：person、number、gender 和 case 等一致特征是一种 f-结构现象，而一致是对同一结构的约束问题，而不是不同结构上特征之间的匹配（关于一致，见 Haug 2023 [本卷]）。那么关键的问题是：这种一致观能否与上面说明的单个合取项一致模式相协调？Sadler (1999) 论证说，这些数据表明，很难维持一种简单而同质的一致观。

#subsec[名词短语一致：数词]

Fife (2002: 21) 把基数词后使用单数形式（和/或特殊形式）列为“凯尔特语名词句法的一个共同特征”。Mittendorf & Sadler (2005) 利用索引/协调（index/concord）区分（参考 Wechsler & Zlatić (2000) 的 HPSG 分析和 LFG 中 King & Dalrymple (2004)）来解释威尔士语名词短语中由此产生的一致不匹配。

索引/协调区分描写两组名词一致特征：协调特征关乎名词与任何限定词或形容词之间的一致，而索引特征与名词的语义以及名词短语与约束代词之间的一致相关，通常也与动词一致相关（详见 Haug 2023: 第 3 节 [本卷]）。

在威尔士语中，数词要求名词使用单数形式，如下面“五只狗”和“三只猫”的例子所示，其中两种情况下名词都是单数形式：

#ex(32)[
  威尔士语（Mittendorf & Sadler 2005: 6）
  #subitems(
    ([a.], [#ig(2, [pum], [ci], [five], [dog.m.sg]) \ ‘五只狗’]),
    ([b.], [#ig(2, [tair], [cath], [three.f], [cat.f.sg]) \ ‘三只猫’]),
  )
]

此外，如果名词被有明确复数形式的形容词修饰，也使用单数形式。在 (33) 中，形容词 arall ‘other’（其他的）在短语“其他的狗”中使用复数形式 eraill，但在加上数词时使用单数形式 arall：

#ex(33)[
  威尔士语（Mittendorf & Sadler 2005: 6）
  #subitems(
    ([a.], [#ig(2, [cŵn], [eraill], [dog.m.pl], [other.pl]) \ ‘其他的狗’]),
    ([b.], [#ig(3, [pum], [ci], [arall], [five], [dog.m.sg], [other.sg]) \ ‘另外五只狗’]),
  )
]

另一方面，当涉及带有复数前修饰语的名词时，指示词总是复数。在下面的例子中，单数（阴性）形式 hon ‘this’ 用于短语“这只猫”，而复数的 hyn 用于“这三只猫”：

#ex(34)[
  威尔士语（Mittendorf & Sadler 2005: 6）
  #subitems(
    ([a.], [#ig(3, [y], [gath], [hon], [def], [cat.f.sg], [this.f.sg]) \ ‘这只猫’]),
    ([b.], [#ig(4, [y], [tair], [cath], [hyn], [def], [three], [cat.f.sg], [this.pl]) \ ‘这三只猫’]),
  )
]

与此同时，名词短语整体上表现为复数，如 (35) 所示，其中名词短语“那五个男人”控制一个代词性回指词：

#ex(35)[
  威尔士语（Mittendorf & Sadler 2005: 7）\
  #ig(11,
    [Roedd], [y], [pum], [dyn], [yn], [gweld], [eu], [hunain], [yn], [y], [drych.],
    [be.ipfv.3s], [def], [five], [man.m.sg], [prog], [see], [3pl], [self.pl], [in], [def], [mirror],
  )\
  ‘那五个男人在镜子里看到了自己。’
]

Mittendorf & Sadler (2005) 提出，这些区分可以最有效地描写为索引/协调不匹配：具体来说，数词贡献索引的 num 特征，该特征为复数。这解释了 (35) 中的例子，其中名词短语“那五个男人”控制复数回指词。此外，这也解释了复数指示词 hyn（如果威尔士语指示词表现为索引一致的话）。另一方面，数词后面的单数名词将贡献单数的协调 num 特征。这解释了修饰名词的形容词必须使用单数形式这一要求，因为形容词被认为表现出协调一致。

名词短语 tri dyn ‘三个男人’的 f-结构如 (36) 所示，以作说明：

#ex(36)[
  威尔士语（Mittendorf & Sadler 2005: 11）\
  #ig(2, [tri], [dyn], [three.m], [man.m.sg]) \
  ‘三个男人’
  #align(center)[#fs(
    ("pred", "‘man’"),
    ("index", fs(("num", "pl"))),
    ("concord", fs(("num", "sg"))),
    ("adj", fset(fs(("pred", "‘three’"))))
  )]
]

爱尔兰语数词表现出与威尔士语同类型的一致模式：数词作为一条主要规则（有一些下面描述的例外）后面跟单数名词。这一系统如何与形容词一致互动，在 LFG 中尚缺乏对爱尔兰语的分析。

Ó Siadhail (1982) 在描写他所谓“传统”系统时表明，爱尔兰语中的主要规则同样是基数词后使用无标记的名词单数形式：

#ex(37)[
  爱尔兰语
  #subitems(
    ([a.], [#ig(2, [trí], [chnoc], [three], [hill.m.sg]) \ ‘三座山’（Ó Siadhail 1982: 99）]),
    ([b.], [#ig(3, [dhá], [chnoc], [d(h)éag], [two], [hill.m.sg], [ten]) \ ‘十二座山’#box[#footnote[该形式是否经历变异（déag 与 dhéag）是方言变异的问题（见 Ó Siadhail 1989: 100）。]]（Ó Siadhail 1982: 100）]),
    ([c.], [#ig(3, [trí], [chnoc], [fhichead], [three], [hill.m.sg], [twenty.gen]) \ ‘二十三座山’（Ó Siadhail 1982: 101）]),
  )
]

上面提到的“传统”系统是一种基于二十倍数的系统：

#ex(38)[
  爱尔兰语
  #subitems(
    ([a.], [#ig(3, [deich], [lá], [fichead], [ten], [day], [twenty.gen]) \ ‘三十天’（Ó Siadhail 1982: 101）]),
    ([b.], [#ig(5, [naoi], [lá], [dhéag], [is], [fiche], [nine], [day], [ten], [and], [twenty]) \ ‘三十九天’（Ó Siadhail 1982: 101）]),
    ([c.], [#ig(4, [lá], [is], [dá], [fhichead], [day], [and], [two], [twenty.gen]) \ ‘四十一天’（Ó Siadhail 1982: 102）]),
  )
]

然而，正如 Ó Siadhail (1982: 101) 所指出的，他所谓的“学校系统”#box[#footnote[Ó Siadhail 在区分“传统”与“学校”系统时所使用的术语，突显了语言学家需要了解所研究语言的社会语言学细微差别，以便确定我们在某一时刻描述和分析的是哪一种语言系统。Mac Eoin (2002: 118–119) 提出，十进制系统实际上是文学语言的遗留，而二十进制系统则一直盛行于口语中。他接着指出，“过去七十年间学校对十进制系统的推广，并未减少二十进制系统在日常言语中的流行”（Mac Eoin 2002: 119）。]] 引入了十进制系统的数词，例如 tríocha ‘三十’、ceathracha ‘四十’等。后一系统今天被视为标准，并在 (39) 中以 Christian Brothers 的学校语法书《新爱尔兰语语法》（New Irish Grammar）中的例子加以说明：

#ex(39)[
  爱尔兰语（The Christian Brothers 2002: 76）
  #subitems(
    ([a.], [#ig(4, [trí], [chapall], [is], [tríocha], [three], [horse], [and], [thirty]) \ ‘三十三匹马’]),
    ([b.], [#ig(4, [seacht], [gcapall], [is], [caoga], [seven], [horse], [and], [fifty]) \ ‘五十七匹马’]),
  )
]

然而，数词三到十与某些名词连用时使用复数。这适用于两种计数系统。如上面的例子所示，数词短语中的“-teen”部分——无论是上面提到的二十的倍数还是学校系统的数词——都放在被修饰名词之后，而数字 1–10 则放在名词之前。因此，单数规则的例外涉及整个计数系统，而不仅仅是在数到十的时候。

与数词连用而使用复数的名词可以分为不同组别，包括表达度量单位的名词（Ó Siadhail 1982: 102–104）以及“计数系统固有的词”，如 ceann ‘头/一’ 与 trí cinn ‘三’（字面意义为“三个头”）（Ó Siadhail 1989: 167）。

换句话说，爱尔兰语数词系统存在显著的变异，这取决于你面对的是传统或标准书面语，还是带有许多方言的传统口语。我们或许还可以预期，在爱尔兰语的城市变体中，按照英语的模式，数词后名词使用单数形式的现象正在消失。

#sec[系词]

#subsec[引言]

所有凯尔特语都表现出或曾经表现出两种“be”动词之间的区分，通常分别称为实体动词（爱尔兰语：bí）和系词（爱尔兰语：is）（Fife 2002: 19–20 等）。在 LFG 中，主要研究的是爱尔兰语系词#box[#footnote[威尔士语有一个系词动词 bod，它似乎兼具爱尔兰语系词和爱尔兰语实体动词的某些性质（见 Borsley 2019）。对爱尔兰语和威尔士语系词系统进行比较的 LFG 分析将会很有意思。]]，因此这里将聚焦于爱尔兰语。这意味着爱尔兰语系词述谓尚未在 LFG 中得到完整研究。在理论术语上，爱尔兰语系词和爱尔兰语实体动词都是系词，但我将沿用传统标签。

对于爱尔兰语系词，传统语法习惯区分两类系词句：分类句（classificatory）和同一性句（identificatory）（例如 Ó Siadhail 1989: 224）。下面给出一些例子，作为随后理论讨论的背景：

#ex(40)[
  爱尔兰语（Ó Siadhail 1989: 224）
  #subitems(
    ([a.], [#ig(3, [Is], [scoláire], [mé.], [cop], [scholar], [I]) \ ‘我是一名学者。’]),
    ([b.], [#ig(4, [Is], [múinteoir], [í], [Cáit.], [cop], [teacher], [agr.3sg.f], [Cáit]) \ ‘凯特是一名教师。’]),
  )
]

#ex(41)[
  爱尔兰语（Ó Siadhail 1989: 227）
  #subitems(
    ([a.], [#ig(4, [Is], [mé], [an], [múinteoir.], [cop], [I], [def], [teacher]) \ ‘我是那位教师。’]),
    ([b.], [#ig(5, [Is], [é], [Seán], [an], [múinteoir.], [cop], [agr.3sg.m], [Seán], [def], [teacher]) \ ‘肖恩是那位教师。’]),
  )
]

在像 (40) 这样的分类句中，主语 mé ‘我’ 和 Cáit 被说成属于学者/教师这一类别。(41) 中的同一性句表达主语 mé ‘我’ 和 Seán 与“那位教师”之间的同一关系。

在本节中，我首先讨论爱尔兰语系词的句法。LFG 文献中对系词结构提出了两种主要类型的分析：一种是单层分析，其中句子的 pred 是非动词谓词；另一种是双层分析，根据非动词谓词所选论元功能的不同又分为两种变体。下面将表明，虽然 LFG 中关于爱尔兰语系词的工作倾向于双层的 predlink 分析，但也有关于该语言较早阶段的语文学工作表明，单层分析可能更适合爱尔兰语数据。接下来我将说明爱尔兰语系词在阶段层面与个体层面区分方面的表现。

#subsec[爱尔兰语系词的句法]

在 LFG 文献中（Dalrymple et al. 2004 及其中参考文献），针对跨语言的不同类型系词结构，提出了三类分析，如图 1 所示。

#figblock(1, [系词结构的类型（改编自 Sulger 2009: 564）], [
  #align(center)[
    #canvas(length: 1cm, {
      let nd(x, y, body, size: 9pt) = draw.content((x, y), text(size: size, body))
      let ln(x1, y1, x2, y2) = draw.line((x1, y1), (x2, y2), stroke: 0.6pt + luma(45))
      nd(3.6, 1.55, [系词结构], size: 9.4pt)
      nd(1.55, 0.75, [单层])
      nd(5.7, 0.75, [双层])
      nd(1.45, -0.25, [封闭补足语])
      nd(1.45, -0.78, [(PREDLINK)], size: 8.4pt)
      nd(5.85, -0.25, [开放补足语])
      nd(5.85, -0.78, [(XCOMP)], size: 8.4pt)
      ln(3.15, 1.35, 1.9, 0.98)
      ln(4.05, 1.35, 5.3, 0.98)
      ln(1.55, 0.55, 1.45, 0.0)
      ln(5.7, 0.55, 5.85, 0.0)
    })
  ]
])

Dalrymple et al. (2004) 提出，不同的 f-结构分析适用于不同的系词结构，不仅在不同语言之间如此，在同一语言内部也如此。另一方面，Attia (2008) 主张在 f-结构层面对系词结构作统一的、一般的分析，并提出形态一致、系词出现与否等被 Dalrymple 等人用作支持不同分析的论据的变异，并不构成功能变异的理由。

Sulger (2009) 在很大程度上遵循 Attia (2008)，主张 predlink 分析普遍适用于系词结构，因而也适用于爱尔兰语。下面我将说明爱尔兰语数据是如何置于这一讨论背景中的。我将简要勾勒三种系词分析，作为 Sulger (2009) 分析的背景，然后给出他支持对爱尔兰语系词作双层 predlink 分析的主要论据。

单层分析是指系词动词不是必需的或不被允许的，而系词谓词被看作选择一个主语。这在 (42) 的 f-结构中说明，该例是 Dalrymple et al. (2004: 191) 中一个意为“书是红色的”的日语句子的翻译。系词动词如果出现，可以贡献时态，如日语所示（Dalrymple et al. 2004）。

#ex(42)[
  单层分析（Dalrymple et al. 2004: 191）\
  #align(center)[#fs(
    ("pred", "‘red〈SUBJ〉’"),
    ("subj", fs(("pred", "‘book’")))
  )]
]

在双层分析中，系词提供小句的主要谓词，并选择开放的 xcomp 功能或封闭的 predlink 功能#box[#footnote[一位审稿人提供了威尔士语的例子，其中系词与一个据说由补足语要求的虚主语连用。这些例子似乎涉及情态语义。根据上述关于系词句法不同分析的讨论，应当如何分析这一事实还需更多工作。爱尔兰语有带系词的迂说情态谓词；对于爱尔兰语，我的直觉是，这些需要与本章讨论的常规系词述谓分开处理。关于爱尔兰语情态动词的概述及进一步阅读的参考，见 Graver (2010: 86–94)。]]（这里的“封闭”意指 predlink 不允许功能控制）。

#ex(43)[
  双层分析（Dalrymple et al. 2004: 189）
  #subitems(
    ([a.], [开放补足语 \
      #align(center)[#fs(
        ("pred", "‘be〈XCOMP〉SUBJ’"),
        ("subj", "[]"),
        ("xcomp", fs(
          ("pred", "‘...〈SUBJ〉’"),
          ("subj", "[]")
        ))
      )]
    ]),
    ([b.], [封闭补足语 \
      #align(center)[#fs(
        ("pred", "‘be〈SUBJ, PREDLINK〉’"),
        ("subj", "[]"),
        ("predlink", fs(("pred", "‘...’")))
      )]
    ]),
  )
]

Sulger (2009) 支持对爱尔兰语系词作双层、封闭补足语分析的论据有两个方面，分别涉及系词的出现与否，以及系词谓词与主语之间一致的出现与否。

Sulger (2009: 570) 提到 Dalrymple et al. (2004) 与 Attia (2008) 之间关于如何从系词的出现与否中得出结论的讨论。Ó Siadhail (1989: 244) 将爱尔兰语系词的一般规则表述如下：“（……）当系词带有语气、时态、否定、疑问标记或嵌入句子中时，通常不能删除。”这在 (44) 中说明：

#ex(44)[
  爱尔兰语（Ó Siadhail 1989: 244）
  #subitems(
    ([a.], [#ig(5, [Múinteoir], [é], [an], [fear], [sin.], [teacher], [agr.3sg.m], [def], [man], [that]) \ ‘那个男人是一名教师。’]),
    ([b.], [#ig(3, [Ba], [mhúinteoir], [é.], [cop.pst], [teacher], [he]) \ ‘他曾是一名教师。’]),
    ([c.], [#ig(6, [Deir], [siad], [gur], [duine], [deas], [é.], [say.prs], [they], [that.cop], [person], [nice], [he]) \ ‘他们说他是个好人。’]),
  )
]

基于这些事实，Sulger (2009: 570) 论证说，在可以省略系词的语境中，系词的缺省是一个风格变异问题，系词的出现与否并不导致语义差异。Sulger 提出，他的论证与 Dalrymple et al. (2004) 相左。Dalrymple et al. (2004: 190–191) 说明，日语系词在形容词谓词中可以省略，但在名词谓词中却是强制性的。他们依据句法标准论证说，谓词的范畴可能影响它能否许可主语，并对日语带形容词谓词的系词句提出单层分析，无论系词是否出现。对于日语带名词谓词的系词小句，他们提出某种双层分析。另一方面，Sulger 依据 Attia (2008) 论证说，无论系词出现与否，述谓都是相同的，因此统一分析是理想的。

对于像俄语这样系词的出现受时态支配的语言，Dalrymple et al. (2004: 191–193) 提出，理想的作法是统一分析，与系词出现与否无关。这里的关键在于，带系词的小句与不带系词的小句之间不应有任何句法或语义差异的证据。爱尔兰语很可能就是这种情况。这种统一分析可以采取两种形式：要么像日语那样作单层分析，由系词贡献时态特征；要么作双层分析，由系词充当小句的主要 pred，选择 xcomp 或 predlink。

Sulger 接着指出，Dalrymple et al. (2004) 把系词谓词与主语之间的一致作为支持 xcomp 分析的论据，因为他们认为“一致是主语与谓词之间存在控制关系的有力指示”（Sulger 2009: 566）。在爱尔兰语中，系词谓词与主语之间没有一致（关于形容词谓词与系词连用，见 Mac Eoin 2002: 115；关于名词，可比较 (45) 与上面的 (44)）。#box[#footnote[这些例子中有些带注释 agr 的代词性成分，是为了与主语一致而插入的，不能视为涉及主语与谓词之间的一致。见 Carnie (1997: 61) 和 Ó Siadhail (1989: 224)。]] 因此，Sulger (2009: 567) 论证说，一致在爱尔兰语中不是支持 xcomp 分析的论据。

#ex(45)[
  爱尔兰语（Ó Siadhail 1989: 224）\
  #ig(4,
    [Is], [múinteoir], [í], [Cáit],
    [cop], [teacher], [agr.3sg.f], [Cáit],
  )\
  ‘凯特是一名教师。’
]

并非其他理论中关于凯尔特语的所有语言学文献都同意这一分析。例如，Carnie & Harley (1994) 对爱尔兰语两种“be”动词的某些事实给出了原则与参数分析，其中他们把系词视为一个提供体和时态特征的补足语标记（关于基于系词在疑问句、否定句和从属助词句中行为的论据，见 Doherty 1996: 9–10；关于爱尔兰语动词前助词的一般分析，见 Asudeh 2002）。用 LFG 的术语说，这可能意味着单层分析。

古爱尔兰语的语文学研究和语法中有一些迹象表明，单层分析可能更适合爱尔兰语和苏格兰盖尔语的较早阶段，或许也适合威尔士语的较早阶段。例如，Ahlqvist (1971–1972: 271) 称系词为“造动词助词”（verb-making particle），Thurneysen (1998: 24–25) 和 McCone (1996: 211) 讨论了古爱尔兰语系词与动词前成分和冠词等前附着成分之间的相似性。Fife 在为编著《凯尔特语》（The Celtic Languages）所作的导论中写道（Fife 2002: 20）：“以前，在爱尔兰语和威尔士语中，系词及其谓词构成一个成分，主语向右移动到小句末尾。”另一点值得注意的是，古爱尔兰语在系词小句中表现出主语与形容词谓词之间的一致。换句话说，就系词小句而言，还有更多的爱尔兰语材料值得研究。

#subsec[阶段层面与个体层面述谓]

Sulger (2011) 分析了爱尔兰语和印地语/乌尔都语中表达领属的系词结构。对于爱尔兰语，他展示了系词和实体动词在阶段层面（stage level）与个体层面（individual level）述谓区分方面的表现。他论证说，这一对立通过词汇信息来表达。具体而言，他提出，实体动词在表达阶段层面述谓时可以提供一个情境论元（依据 Kratzer 1995）。情境论元的作用是把述谓所表达的属性嵌入某个情境之中。

如上一节所述，Sulger (2011: 19–20) 再次假定使用爱尔兰语系词 predlink 功能的句法分析。由于篇幅原因，他没有为其爱尔兰语数据提供任何 f-结构或词汇条目的例子。

下面我将以 Sulger (2011) 的数据为起点，说明系词和实体动词在阶段层面与个体层面区分方面的表现。

Sulger (2011: 12) 指出，关于爱尔兰语的语言学文献普遍假定系词表达个体层面述谓，而实体动词表达阶段层面述谓（例如见 Doherty 1996: 40）。这个意义上的“阶段层面”指在个体生命某一阶段所具有的属性，而“个体层面”指在个体所有阶段都所具有的属性。系词与个体层面述谓、实体动词与阶段层面述谓之间的对立，由 Mac Eoin 很好地说明了：

#ex(46)[
  爱尔兰语（Mac Eoin 2002: 136）
  #subitems(
    ([a.], [#ig(3, [Is], [dochtúir], [mise], [cop], [doctor], [I.emph]) \ ‘我是医生。’]),
    ([b.], [#ig(5, [Tá], [mise], [i], [mo], [dhocthúir], [be.prs], [I.emph], [in], [my], [doctor]) \ ‘我当医生。’]),
  )
]

(46)a 是带有系词动词 is 的句子。另一方面，(46)b 包含实体动词 tá，带有主语“我”以及一个由前置词“in”和领属助词“my”组成的介词短语。Mac Eoin (2002: 136) 如下描述这些例子之间的差异：“（……）Is dochtúir mise [带系词] 是对我是什么的绝对陈述，而 Tá mise i mo dhocthúir [带实体动词] 只是陈述我所扮演的角色。”他接着把上述例子与下面的例子作对比：

#ex(47)[
  爱尔兰语（Mac Eoin 2002: 137）
  #subitems(
    ([a.], [#ig(3, [Is], [gunna], [é seo], [cop], [gun], [this]) \ ‘这是一把枪。’]),
    ([b.], [#ig(4, [\*Tá], [sé seo], [ina], [ghunna], [be.prs], [this], [in.its], [gun]) \ 原意：‘这是一把枪。’]),
  )
]

在上面的后一个例子中，实体动词 + “in” + 领属助词的结构不能用于“枪”作主语，因为“是一把枪”是所指事物的绝对属性。

Sulger (2011) 通过与他印地语数据的比较，在某一类系词句上检验了“爱尔兰语系词表达个体层面述谓”这一主张。Sulger 把所讨论的结构称为领属系词结构，其中系词后跟一个带有介词 le ‘with’（与）的介词短语来表达领有者，并跟一个名词来表达被领有物。Sulger 接着应用了一些众所周知的阶段层面或个体层面述谓测试（Sulger 2011: 7 及其中参考文献）。例如，阶段层面谓词被认为允许时间副词，而个体层面谓词则不允许。这在 (48)a 中说明：据 Sulger 说，加上副词 inniu ‘today’（今天）后，母语者认为该系词句有问题。

Sulger 描述的另一个测试是改变句子的时态，这被认为会导致个体层面述谓中所涉及个体的被感知寿命发生变化，而阶段层面述谓则不会。这在 (48)b 的爱尔兰语例子中说明，该句现在暗示 Pádraig 或那辆车已经不存在了。

#ex(48)[
  爱尔兰语（Sulger 2011: 12, 14）
  #subitems(
    ([a.], [#ig(7,
      [Is], [le], [Pádraig], [an], [carr], [nua], [(?inniu).],
      [cop.prs], [with], [Pádraig], [def], [car], [new], [today],
    ) \ ‘帕德莱格今天有那辆新车。’]),
    ([b.], [#ig(6,
      [Ba], [le], [Pádraig], [an], [carr], [nua.],
      [cop.pst], [with], [Pádraig], [def], [car], [new],
    ) \ ‘帕德莱格曾拥有那辆新车。’]),
  )
]

另一方面，Sulger (2011: 15) 引用 Doherty (1996) 指出，对于实体动词，在与 (48) 类似的例子中改变时态，使用系词时会导致主语被感知为已死亡，而使用实体动词时，主语可能只是改变了职业。

Sulger (2011: 12–14) 接着表明，虽然系词仅限于个体层面述谓，但实体动词实际上既可以表达阶段层面也可以表达个体层面述谓。例如，在下面带实体动词的例子中，解读在所有权（个体层面）与暂时占有（阶段层面）之间是有歧义的：

#ex(49)[
  爱尔兰语（Sulger 2011: 12）\
  #ig(6,
    [Tá], [an], [carr], [nua], [ag], [Pádraig],
    [be.prs], [def], [car], [new], [at], [Pádraig],
  )\
  ‘帕德莱格有那辆新车’（他可能拥有它，也可能只是暂时占有）
]

#sec[结论]

我希望已经表明，LFG 中关于凯尔特语的工作虽然数量不算很多，但以各种方式对 LFG 理论以及对我们理解这些语言本身都作出了贡献。例如，像威尔士语这样的 VSO 语言中是否存在 VP 的问题，已经被引入 LFG 关于向心性和扩展中心词的讨论（第 2.2 节）；而爱尔兰语中的自主动词形式，则是在描述题元角色与句法功能之间关系的普遍、跨语言适用范畴的背景下得到分析的（第 3.2 节）。

与此同时，凯尔特语中还有大量材料有待感兴趣的研究者去研究。鉴于研究少数语言的挑战、母语者人数少以及教学材料相对缺乏，这是否特别需要非母语研究者付出额外的奉献？是的。但我仍然认为，这非常值得。

#sec[致谢]

我谨感谢三位匿名审稿人提出的详细而有趣的评论，它们极大地改进了本章；感谢 Helge Lødrup 阅读早期草稿；感谢 Mary Dalrymple 的耐心、同情与鼓励。任何剩余的错误都由我自己负责。

#sec[缩略语]

除莱比锡注释惯例（Leipzig Glossing Conventions）中的缩略语外，本章还使用以下缩略语。

#block(width: 100%, above: 0.4em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em, spacing: 0.35em)
  #grid(columns: (auto, 1fr), column-gutter: 1.2em, row-gutter: 0.25em,
    [*aut*], [自主动词形式（autonomous verb form）],
    [*contr*], [对比（contrastive）],
    [*emph*], [强调（emphatic）],
    [*impers*], [无人称（impersonal）],
    [*pred*], [述谓助词（predicative particle）],
  )
]

#refhead()

#refitem[Ahlqvist, Anders. 1971–1972. Some aspects of the copula in Irish. Éigse 14. 269–274.]

#refitem[Anderson, Stephen R. & Sandra Chung. 1977. On grammatical relations and clause structure in verb-initial languages. In Peter Cole & Jerrold M. Sadock (eds.), Grammatical relations (Syntax and Semantics 8), 1–25. New York: Academic Press.]

#refitem[Andrews, Avery D. 1990. Unification and morphological blocking. Natural Language & Linguistic Theory 8(4). 507–557. DOI: 10.1007/bf00133692.]

#refitem[Arman, Laura. 2015. The Welsh impersonal construction. Manchester: University of Manchester. (Doctoral dissertation).]

#refitem[Asudeh, Ash. 2002. The syntax of preverbal particles and adjunction in Irish. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’02 conference. Stanford: CSLI Publications.]

#refitem[Asudeh, Ash. 2012. The logic of pronominal resumption (Oxford Studies in Theoretical Linguistics). Oxford: Oxford University Press. DOI: 10.1093/acprof:oso/9780199206421.001.0001.]

#refitem[Attia, Mohammed. 2008. A unified analysis of copula constructions in LFG. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’08 conference, 89–108. Stanford: CSLI Publications.]

#refitem[Ball, Martin J. & Nicole Müller. 1992. Mutation in Welsh. London/New York: Routledge. DOI: 10.4324/9780203192764.]

#refitem[Belyaev, Oleg. 2023. Core concepts of LFG. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 23–96. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185936.]

#refitem[Blevins, James P. 2003. Passives and impersonals. Journal of Linguistics 39. 473–520. DOI: 10.1016/b0-08-044854-2/00292-3.]

#refitem[Borsley, Robert D. 2006. On the nature of Welsh VSO clauses. Lingua 116(4). 462–490. DOI: 10.1016/j.lingua.2005.02.004.]

#refitem[Borsley, Robert D. 2013. On the nature of Welsh unbounded dependencies. Lingua 133. 1–29. DOI: 10.1016/j.lingua.2013.03.005.]

#refitem[Borsley, Robert D. 2019. The complexities of the Welsh copula. In Stefan Müller & Petya Osanova (eds.), Proceedings of the 26th international conference on Head-Driven Phrase Structure Grammar, 5–25. Stanford: CSLI Publications.]

#refitem[Borsley, Robert D. 2020. On a family of Welsh constructions. In Stefan Müller & Anke Holler (eds.), Proceedings of the 27th international conference on Head-Driven Phrase Structure Grammar, 26–46. Stanford: CSLI Publications. DOI: 10.21248/hpsg.2020.2.]

#refitem[Borsley, Robert D., Maggie Tallerman & David Willis. 2007. The syntax of Welsh. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511486227.]

#refitem[Bresnan, Joan. 2001. Lexical-Functional Syntax. Oxford: Blackwell.]

#refitem[Broadwell, George Aaron. 2005. It ain’t necessarily S(V)O: Two kinds of VSO languages. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’05 conference, 73–83. Stanford: CSLI Publications.]

#refitem[Carnie, Andrew. 1997. Two types of non-verbal predication in Modern Irish. Canadian Journal of Linguistics 42(1–2). 57–73. DOI: 10.1017/s0008413100016820.]

#refitem[Carnie, Andrew. 2005. Flat structure, phrasal variability and VSO. Journal of Celtic Linguistics 9. 13–31.]

#refitem[Carnie, Andrew & Eithne Guilfoyle. 2000. Introduction. In Andrew Carnie & Eithne Guilfoyle (eds.), The syntax of verb initial languages, 3–11. Oxford: Oxford University Press. DOI: 10.1075/la.62.03car.]

#refitem[Carnie, Andrew & Heidi Harley. 1994. Nominally phrasal copular constructions. In Vida Samiian & Jeanette Schaeffer (eds.), Proceedings of the 24th Western Conference on Linguistics, 30–43. Fresno: California State University.]

#refitem[Dalrymple, Mary, Helge Dyvik & Tracy Holloway King. 2004. Copular complements: Closed or open? In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’04 conference, 188–198. Stanford: CSLI Publications. http://csli-publications.stanford.edu/LFG/9/pdfs/lfg04ddk.pdf.]

#refitem[Doherty, Cathal. 1996. Clausal structure and the Modern Irish copula. Natural Language & Linguistic Theory 14. 1–46. DOI: 10.1007/bf00133402.]

#refitem[Eberhard, David M., Gary F. Simons & Charles D. Fennig (eds.). 2019. Ethnologue: Languages of the world. 22nd edn. Dallas: SIL International.]

#refitem[Fife, James. 2002. Introduction. In Martin J. Ball & James Fife (eds.), The Celtic languages. London/New York: Routledge. First paperback edition.]

#refitem[Findlay, Jamie Y., Roxanne Taylor & Anna Kibort. 2023. Argument structure and mapping theory. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 699–778. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185966.]

#refitem[Graver, Jenny. 2010. Passives and impersonals: A diachronic study of the Irish autonomous verb in the framework of Lexical Functional Grammar. Oslo: University of Oslo. (Doctoral dissertation).]

#refitem[Graver, Jenny. 2011. The syntax and development of the Old Irish autonomous verb. In Andrew Carnie (ed.), Formal approaches to Celtic linguistics, 41–63. Newcastle upon Tyne: Cambridge Scholars Publishing.]

#refitem[Harlow, Steve. 1989. The syntax of Welsh soft mutation. Natural Language & Linguistic Theory 7. 289–316. DOI: 10.1007/bf00208099.]

#refitem[Haug, Dag. 2023. Agreement. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 193–218. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185942.]

#refitem[Jones, Bob Morris. 2002. The ‘genitive of respect’ revisited. Abstract of paper presented at the Ninth Welsh Syntax Seminar, Plas Gregynog. https://users.aber.ac.uk/bmj/Wss/Sae/wss9.html.]

#refitem[Kaplan, Ronald M. 2023. Unbounded dependencies. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 425–481. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185954.]

#refitem[Keenan, Edward L. & Bernard Comrie. 1977. Noun phrase accessibility and universal grammar. Linguistic Inquiry 8(1). 63–99.]

#refitem[Kennard, Holly J. 2014. The persistence of verb second in negative utterances in Breton. Journal of Historical Linguistics 4(1). 1–39. DOI: 10.1075/jhl.4.1.01ken.]

#refitem[Kennard, Holly J. 2019. Morphosyntactic and morphophonological variation in Breton: A cross-generational perspective. Journal of French Language Studies 29. 235–263. DOI: 10.1017/s0959269519000115.]

#refitem[Kibort, Anna. 2007. Extending the applicability of Lexical Mapping Theory. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’07 conference, 250–270. Stanford: CSLI Publications.]

#refitem[Kibort, Anna. 2014. Mapping out a construction inventory with (Lexical) Mapping Theory. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’14 conference, 262–282. Stanford: CSLI Publications.]

#refitem[King, Tracy Holloway & Mary Dalrymple. 2004. Determiner agreement and noun conjunction. Journal of Linguistics 4(1). 69–104. DOI: 10.1017/s0022226703002330.]

#refitem[Kratzer, Angelika. 1995. Stage-level and individual-level predicates. In Gregory N. Carlson & Francis Jeffry Pelletier (eds.), The generic book, 125–175. Chicago: University of Chicago Press.]

#refitem[Mac Eoin, Gearóid. 2002. Irish. In Martin J. Ball & James Fife (eds.), The Celtic languages. London/New York: Routledge. First paperback edition.]

#refitem[McCloskey, James. 1979. Transformational syntax and model theoretic semantics: A case-study in Modern Irish. Dordrecht: Reidel.]

#refitem[McCloskey, James. 1983. A VP in a VSO language? In Gerald Gazdar, Ewan Klein & Geoffrey K. Pullum (eds.), Order, concord and constituency, 9–55. Dordrecht: Foris Publications. DOI: 10.1515/9783110876734-003.]

#refitem[McCloskey, James. 1986. Inflection and conjunction in Modern Irish. Natural Language & Linguistic Theory 4. 245–281. DOI: 10.1007/bf00133846.]

#refitem[McCloskey, James. 2002. Resumption, successive cyclicity, and the locality of operations. In Samuel David Epstein & T. Daniel Seely (eds.), Derivation and explanation in the minimalist program, 184–226. Malden: Blackwell. DOI: 10.1002/9780470755662.ch9.]

#refitem[McCloskey, James. 2003. Working on Irish. GLOT 73. 63–72. https://people.ucsc.edu/~mcclosk/PDF/glot.pdf.]

#refitem[McCloskey, James. 2007. The grammar of autonomy in Irish. Natural Language & Linguistic Theory 25. 825–857. DOI: 10.1007/s11049-007-9028-7.]

#refitem[McCloskey, James & Kenneth Hale. 1984. On the syntax of person-number inflection in Modern Irish. Natural Language & Linguistic Theory 1. 487–533.]

#refitem[McCone, Kim. 1996. An tSéan-Ghaeilge agus a réamhstair. In Kim McCone, Damian McManus, Cathal Ó Háinle, Nicholas Williams & Liam Breatnach (eds.), Stair na Gaeilge. In ómós do Pádraig ó Fiannachta. Maigh Nuad: Roinn na Sean-Ghaeilge, Coláiste Phádraig.]

#refitem[Mittendorf, Ingo & Louisa Sadler. 2005. Numerals, nouns and number in Welsh NPs. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’05 conference, 294–312. Stanford: CSLI Publications.]

#refitem[Mittendorf, Ingo & Louisa Sadler. 2006. A treatment of Welsh initial mutation. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’06 conference, 343–364. Stanford: CSLI Publications.]

#refitem[Mittendorf, Ingo & Louisa Sadler. 2008. NP would like to meet GF: A Welsh adjectival construction. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’08 conference, 373–393. Stanford: CSLI Publications.]

#refitem[Ó Siadhail, Mícheál. 1982. Cardinal numbers in Modern Irish. Ériu 33. 99–107.]

#refitem[Ó Siadhail, Mícheál. 1989. Modern Irish: Grammatical structure and dialectal variation. Cambridge/New York/Melbourne: Cambridge University Press.]

#refitem[Rákosi, György. 2023. Anaphora. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 165–192. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185940.]

#refitem[Sadler, Louisa. 1997. Clitics and the structure-function mapping. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’97 conference. Stanford: CSLI Publications.]

#refitem[Sadler, Louisa. 1998. Welsh NPs without head movement. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’98 conference. Stanford: CSLI Publications.]

#refitem[Sadler, Louisa. 1999. Non-distributive features in Welsh coordination. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’99 conference. Stanford: CSLI Publications.]

#refitem[Sadler, Louisa. 2006. Function spreading in coordinate structures. Lingua 116(11). 1777–1806. DOI: 10.1016/j.lingua.2004.09.005.]

#refitem[Schafer, Robin. 1995. Negation and verb second in Breton. Natural Language & Linguistic Theory 13. 135–172. DOI: 10.1007/bf00992780.]

#refitem[Schmidt, Karl Horst. 2002. Insular Celtic: P and Q Celtic. In Martin J. Ball & James Fife (eds.), The Celtic languages. London/New York: Routledge. First paperback edition.]

#refitem[Sproat, Richard. 1985. Welsh syntax and VSO structure. Natural Language & Linguistic Theory 3. 173–216. DOI: 10.1007/bf00133840.]

#refitem[Stenson, Nancy. 1989. Irish autonomous impersonals. Natural Language & Linguistic Theory 7. 379–406. DOI: 10.1007/bf00208102.]

#refitem[Stephens, Janig. 2002. Breton. In Martin J. Ball & James Fife (eds.), The Celtic languages. London/New York: Routledge. First paperback edition.]

#refitem[Sulger, Sebastian. 2009. Irish clefting and information-structure. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’09 conference, 562–582. Stanford: CSLI Publications.]

#refitem[Sulger, Sebastian. 2010. Analytic and synthetic verb forms in Irish – an agreement-based implementation in LFG. In Manfred Pinkal, Ines Rehbein, Sabine Schulte im Walde & Angelika Storrer (eds.), Semantic approaches in natural language processing: Proceedings of the Conference on Natural Language Processing 2010, 169–174. Saarbrücken: Saarland University Press.]

#refitem[Sulger, Sebastian. 2011. A parallel analysis of two have-type copular constructions in two have-less Indo-European languages. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’11 conference, 503–523. Stanford: CSLI Publications.]

#refitem[Tallerman, Maggie. 1990. Relativization strategies: NP accessibility in Welsh. Journal of Linguistics 26(2). 291–314. DOI: 10.1017/s0022226700014687.]

#refitem[Tallerman, Maggie. 1998. Word order in Celtic. In Anna Siewierska (ed.), Constituent order in the languages of Europe, 21–46. Berlin/New York: Mouton de Gruyter. DOI: 10.1515/9783110812206.21.]

#refitem[Tallerman, Maggie. 2006. The syntax of Welsh “direct object mutation” revisited. Lingua 116(11). 1750–1776. DOI: 10.1016/j.lingua.2004.10.004.]

#refitem[The Christian Brothers. 2002. New Irish grammar. Dublin: C. J. Fallon. Originally published in 1962.]

#refitem[Thurneysen, Rudolf. 1998. A grammar of Old Irish. Dublin Institute for Advanced Studies.]

#refitem[Timm, Leonora A. 1989. Word order in 20th century Breton. Natural Language & Linguistic Theory 7. 361–378. DOI: 10.1007/bf00208101.]

#refitem[Watkins, T. Arwyn. 2002. Welsh. In Martin J. Ball & James Fife (eds.), The Celtic languages. London/New York: Routledge. First paperback edition.]

#refitem[Wechsler, Stephen & Larisa Zlatić. 2000. A theory of agreement and its application to Serbo-Croatian. Language 76(4). 799–832. DOI: 10.2307/417200.]
