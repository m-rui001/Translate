#import "../template.typ": *

#chap(36, [LFG 与斯拉夫语])
#byline[博日尔·赫里斯托夫（Bozhil Hristov）]
#affil[索非亚大学（University of Sofia）]

#abstract[
本章综述 LFG 框架下的斯拉夫语研究。文章先简要介绍斯拉夫语族若干最突出的语法特征，继而概述 LFG 框架如何处理这些特征。所涉主题包括：词类及其语法特征、形态—句法接口、一致与支配、小句结构与信息包装、被动化、无主句与非人称构式、系词小句、附着词、否定、远距离分配性、照应控制以及并列。文中把各项 LFG 分析置于更广阔的背景中，既凸显这些分析如何增进了我们对斯拉夫语的理解，也说明斯拉夫语材料如何反过来促成 LFG 形式机制的修正。
]

#block(width: 100%, above: 0em, below: 0.6em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #set text(size: 8.4pt, fill: luma(85))
  Bozhil Hristov. 2023. LFG and Slavic languages. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 1753–1804. Berlin: Language Science Press. DOI: 10.5281/zenodo.10186030.
]

#align(center)[
  #block(width: 82%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #text(size: 9.2pt, style: "italic", fill: luma(60))[谨以此章纪念我的祖父梅托迪·亚历山德罗夫（Metodi Alexandrov），他的名字取自斯拉夫人的最早教师之一。]
  ]
]

#let gl(..pairs) = {
  let ps = pairs.pos()
  box(grid(
    columns: ps.len(),
    column-gutter: 0.38em,
    row-gutter: 0.1em,
    align: left,
    ..ps.map(p => p.at(0)),
    ..ps.map(p => text(size: 8.5pt, fill: luma(75), p.at(1)))
  ))
}

// ==================== 第 1 节 ====================
#sec[引言与背景]

#subsec[斯拉夫诸语]

今天，斯拉夫语（Slavic / Slavonic languages）通行于其中欧和东欧的核心地带，也分布在亚洲的大片地区以及世界各地的众多移民社区。它们都从共同的祖先——原始斯拉夫语（Proto-Slav(on)ic / Common Slav(on)ic）——演化而来；原始斯拉夫语本身又是原始印欧语的一个变体，人们可以依据有文献可征的各个女儿语的证据，并结合印欧语内部更广泛的比较材料将其构拟出来（参 Comrie & Corbett 1993, Schenker 1993, 1995, Sussex & Cubberley 2006, Berger et al. 2009）。依照公元第一个千年原始斯拉夫言语共同体解体之后发生的分化，斯拉夫诸语习惯上划分为三大支系：

#glist(
  [东支：俄语、白俄罗斯语（B(y)elorussian / Belarusian）、乌克兰语；],
  [西支：捷克语、斯洛伐克语（Slovak(ian)）、波兰语、卡舒比语（Kashubian / Cassubian）、†波拉布语、上索布语和下索布语；],
  [南支：†古教会斯拉夫语（古保加利亚语），文献见于公元 9 至 11 世纪，在很多方面接近共同斯拉夫语的祖语；保加利亚语、马其顿语、波斯尼亚/克罗地亚/塞尔维亚语（旧称塞尔维亚-克罗地亚语 Serbo-Croat(ian)）、斯洛文尼亚语（Slovene / Slovenian）。]
)

在其关于该语族的权威描写中，Comrie & Corbett (1993: 5) 指出：“在许多方面，斯拉夫诸语在印欧语系内部构成一个同质的群体。因此，它们是进行比较与类型学研究理想的领域。”大多数 LFG 研究是针对俄语、波兰语、保加利亚语以及波斯尼亚/克罗地亚/塞尔维亚语进行的。下文我先概述斯拉夫语族成员的一些显著语法特征，然后再探讨如何在词汇功能语法（Lexical Functional Grammar, LFG）框架中刻画和阐明这些特征。

#subsec[斯拉夫诸语的显著语法特征]

当代斯拉夫语言学（包括 LFG 研究）仍处于前沿的一些重大问题，在斯拉夫研究的基础性著作中已获得开创性的处理，其中尤以 Miklosich (1862–1875) 与 Vondrák (1906–1908) 为代表。这类主题包括格、数与性的屈折及其用法，成分顺序与信息包装，pro-drop（主语省略），以及附着词的句法位置。

#subsec[格、数与性的屈折]

斯拉夫诸语拥有非常丰富的形态，具备精巧的屈折系统，这使它们在更大的印欧语系中成为一个保守的群体。斯拉夫语中的形态句法范畴是印欧语中典型的那些范畴。它们主要由融合性词缀编码，即由一个语素同时标记若干语法范畴，例如格、数与性（参 Comrie & Corbett 1993: 6, 14–17, Sussex & Cubberley 2006: 第 5、6 章, Berger et al. 2009）。正如印欧语的典型情形，动词和名词分别归入变位类和变格类。

共同斯拉夫语从原始印欧语继承下来的格值包括：主格（用于主语和谓语性主语补足语/predlink）、宾格（典型地用于直接宾语，也用于介词宾语、时间状语等）、属格（用于领有及其他各种关系，并接管了印欧语夺格的功能）、与格（典型地用于间接宾语）、工具格（用于工具或伴随，包括与介词连用）、处所格（用于空间或时间中的位置，如今由各种介词要求），以及呼格（用于直接称呼）。大多数格在现代斯拉夫变体中或多或少完整地保留了下来，例外是保加利亚语和马其顿语，其中格几乎已被完全放弃。#footnote[Przepiórkowski & Patejuk (2011, 2012a,b, 2015)、Patejuk (2015) 以及 Patejuk & Przepiórkowski (2014a,b, 2018) 对波兰语的格提出了明确形式化的纲要，处理了各种具体问题，包括所谓的谓语工具格（参 Dalrymple et al. 2004: 192 关于俄语工具格谓语补足语的讨论）。关于当代俄语格的 LFG 处理，可参 Neidle (1988)、King (1995: 第 8 章) 以及 Bresnan et al. (2016: 422–425)。除了主要用法之外，个别格还可能具有更为特殊的含义/功能——例如，否定小句中的直接宾语可以出现属格而非宾格。本质相同的现象可能存在于不止一种斯拉夫语中，但这并不保证它在所有语言中都以同样方式运作：例如，现代俄语的“否定属格”事实与波兰语乃至早期俄语中的事实差别很大，而这一斯拉夫语法的典型特殊现象在捷克语中如今已几乎绝迹。]

原本单数、双数和复数三分的数对立，通常已简化为单数与复数之间的二元对立，不过在所有的斯拉夫语中都能找到双数的遗迹，只有斯洛文尼亚语和索布语仍把双数保留为一个独立的范畴。印欧语晚期的阳性、阴性和中性这三个标准性范畴在斯拉夫语中得到延续；此外，斯拉夫语还发展并扩散出一个（阳性）人称次性范畴，后来有时扩展为有生与无生之别（参 Browne 1993: 319, 363–364, Rothstein 1993: 696–698, Schenker 1993: 108, Timberlake 1993: 836 及以下, Kibort 2006: 第 2 节, Berger et al. 2009）。由于性是语法范畴，名词的语法性与其语义之间可能存在不一致——例如，指人的词（如“孩子”“男孩”或“女孩”）在语法上可以是中性，而人头牌则可以被当作有生名词处理。

上述形态句法范畴参与广泛的一致关系，包括主语—动词一致（通常体现在人称和数上，但某些完全由历史上分词形式构成的时态除外，这些形式按性和数一致，如下文例 (8) 所示；比较例 (24)，波兰语中的人称、数和性一致；另见 Sussex & Cubberley 2006: 279–280）。在名词短语内部，依存成分与中心名词之间也存在数、性以及格（在保留格的语言中）的一致关系。在 LFG 框架下，Dalrymple (2001: 146–148) 与 Dalrymple et al. (2019: 223–225) 讨论了俄语关系代词与其先行词之间在性和数上的一致，而 Neidle (1982, 1988) 与 Bresnan et al. (2016: 402) 则考察了俄语中所谓“第二谓语”的行为以及其他一致现象。屈折模式与形态句法特征同句法、语义之间的互动，有时会导致特征冲突和复杂的消解规则，这吸引了大量描写/类型学与理论方面的兴趣，包括来自 LFG 和 HPSG 等基于约束的框架的学者（见第 2.2–2.3 节，以及 Corbett 1983, Huntley 1993: 134–136, Rothstein 1993: 732–734, Timberlake 1993: 865–866）。

#subsec[成分顺序与信息包装]

在现代英语中，语序编码主语（位于动词之前）或宾语（典型地位于动词之后）之类的句法功能。改变成分顺序要么改变意义（Mary kissed John ≠ John kissed Mary，二者都是 SVO），要么导致不合语法（\*Mary John kissed，SOV）。相比之下，在斯拉夫语中，S、V、O 的所有排列都是允许的，甚至像保加利亚语这样已经失去名词格标记的语言也是如此：#footnote[Rudin (1985: 第 2 章)。较“自由”的语序是早期印欧语的典型特征，可以归因于原始印欧语；原始印欧语可能以 SOV 为基本模式，同时允许各种替代排列。Sussex & Cubberley (2006: 第 7 章) 以及 Berger et al. (2009) 中的一些章节概述了斯拉夫语的句子结构，包括被动式等特定现象。尽管保加利亚语语序自由，但 NP 等主要成分具有更严格的内部结构，不能被拆开。]

#ex(1)[
  [保加利亚语（笔者自省材料）]\
  #grid(columns: (1.3em, 1fr), column-gutter: 0.3em, row-gutter: 0.48em, align: (left + top, left + top),
    [a.], [
      #gl(([Marija], [Marija]), ([celuna], [kissed.3sg]), ([Ivan], [Ivan])) #h(0.5em) [SVO]\
      ‘Marija 吻了 Ivan。’（中性）
    ],
    [b.], [
      #gl(([Ivan], [Ivan]), ([(go)], [(him)]), ([celuna], [kissed.3sg]), ([Marija], [Marija])) #h(0.5em) [OVS]\
      ‘（至于 Ivan，）Ivan 被 Marija 吻了。’/‘是 Marija 吻了 Ivan。’/‘是 Ivan 被 Marija 吻了。’（确切解读取决于语境、重音/语调以及可选附着代词 go ‘他’ 是否出现）
    ],
    [c.], [
      #gl(([Marija], [Marija]), ([Ivan], [Ivan]), ([celuna], [kissed.3sg])) #h(0.5em) [SOV]\
      ‘是 Ivan 被 Marija 吻了（而不是别人）。’（一种可能的解读）
    ],
    [d.], [
      #gl(([Ivan], [Ivan]), ([Marija], [Marija]), ([(go)], [(him)]), ([celuna], [kissed.3sg])) #h(0.5em) [OSV]\
      ‘是 Marija 吻了 Ivan。’（一种可能的解读）
    ],
    [e.], [
      #gl(([Celuna], [kissed.3sg]), ([(go)], [(him)]), ([Marija], [Marija]), ([Ivan], [Ivan])) #h(0.5em) [VSO]\
      ‘Marija 确实吻了 Ivan。’
    ],
    [f.], [
      #gl(([Celuna], [kissed.3sg]), ([(go)], [(him)]), ([Ivan], [Ivan]), ([Marija], [Marija])) #h(0.5em) [VOS]\
      ‘Marija 确实吻了 Ivan。’
    ]
  )
]

请注意，在脱离语境时，如果既没有重叠/复指宾语附着代词，也没有适当的语调，其中大多数句子都会有歧义。在缺乏相反证据时，可以把 SVO 解读作为最中性的解读优先考虑。在保留名词格屈折的语言中，例如俄语、捷克语、波兰语或波斯尼亚/克罗地亚/塞尔维亚语，格会用来消解意义，除非某些变格中存在同形现象。保加利亚语和马其顿语虽然已经失去了原有的斯拉夫语名词格变格，却仍保留着代词上的格区别残余，这与英语或罗曼语的某些情形不无相似。有时，歧义可以通过主语—动词一致来消解，例如当主语和宾语在数和/或人称上不一致时（某些分词形式中还包括性）。

关键在于，(1a)–(1f) 中的句子在主语和施事（所有句子中都是 Marija）以及句法宾语/语义受事（Ivan）方面并无不同。因此，与英语不同，斯拉夫语的语序不编码语法关系。相反，语序服务于信息包装目的，即安排已知信息与新信息，或安排话语的话题与焦点（Comrie & Corbett 1993: 7, 12–14, King 1995）。#footnote[比较 Browne (1993: 343–344) 关于波斯尼亚/克罗地亚/塞尔维亚语、Huntley (1993: 164–165) 关于古教会斯拉夫语、Rothstein (1993: 723, 726–727) 关于波兰语、Scatton (1993: 222, 234–235)、Timberlake (1993: 858–860)、Bresnan et al. (2016: 199–207，附参考文献) 关于俄语、保加利亚语和马其顿语的讨论。] 这些洞见因布拉格学派语言学家关于捷克语信息包装的工作而引人注目，相关研究有“功能句子观”“交际动态性”或“话题—评述/主题—述题结构”等不同名称（参 Mathesius 1939, 1947, Hajičová et al. 1998，以及 Dalrymple et al. 2019: 369–370 所列布拉格学派的其他代表）。说话者和受话者共享的已知信息倾向于放在句首，而重要的新信息即焦点则倾向于放在句末；这一点在 (1b) 中有宾语附着词时尤其明显，此时 Ivan 被预设为旧的、熟悉的信息，其余信息可以“挂靠”在其上（大意近于“至于 Ivan，他是被 Marija 吻的”）。因此，Comrie & Corbett (1993: 13) 得出结论说：“从某种意义上说，大多数斯拉夫语的基本语序可以称为‘话题—X—焦点’，其中 X 代表话题和焦点之外的材料（非焦点评述材料）。”句首位置也可以与焦点成分相关联，正如上文某些例子/解读所示，包括 (1b) 的“是 Ivan 被 Marija 吻了”这一意义，此时不带宾语附着词，重音落在 Ivan 上（更精确的形式化见第 2.4 节）。由此可以概括说，话题—X—焦点是书面斯拉夫语陈述句的默认顺序，但在口语变体中，小句开头的重音可以充当焦点标记。

这意味着很难把各个斯拉夫语归入诸如 SVO、SOV 之类的类型。SVO 是输入频率最高、因而可以说是在整个语族中最基本的默认（表层）语序，不过 King (1995) 提出俄语——或许还有斯拉夫语的其余部分——的底层语序是 VSO。#footnote[关于保加利亚语可能具有平坦/离心的 S 结构（见第 2.4.2 节和第 3.3 节），或者可能是 VSO 语言的说法，可参 King (1995: 120 注 21, 127)；并参 Rudin (1985)。] 主语开头小句的高频率可能与主语常充当典型话题的频率有关（参 Jaeger & Gerassimova 2002: 210）。

#subsec[被动式与类被动构式]

与安排话语信息内容相关的是被动构式；斯拉夫语用被动分词与助动词“be”组合来构成被动式（某些变体中还有替代助动词）。此外还存在带反身标记（源于原始斯拉夫语 \*sę（< 印欧语 \*s(w)e-）的附着词或词缀）的反身构式，它们有时表示“中动”或被动意义，如例 (2) 所示（见下文第 2.5 节；参 Browne 1993: 333 关于波斯尼亚/克罗地亚/塞尔维亚语、Rothstein 1993: 712–714 与 Kibort 2006: 第 3 节关于波兰语的讨论）。

#ex(2)[
  [保加利亚语（笔者自省材料）]\
  #grid(columns: (1.3em, 1fr), column-gutter: 0.3em, row-gutter: 0.45em, align: (left + top, left + top),
    [a.], [#gl(([Ivan], [Ivan]), ([otvori], [opened]), ([vratata], [the.door]))\
      ‘Ivan 打开了门。’],
    [b.], [#gl(([Vratata], [the.door]), ([se], [refl]), ([otvori], [opened]))\
      ‘门开了。’/‘门被（弄）开了。’]
  )
]

Sussex & Cubberley (2006: 369) 指出，被动式在斯拉夫语中不如在英语中常见：在像英语这样句法上更为刚性的语言中，被动式的主要作用之一是在小句中重新安排旧/新信息，而在斯拉夫语中实现这一点的自然方式是使用 OV(S) 语序（比较 (1b) 及其英语被动翻译）。

#subsec[Pro-drop 与非人称小句]

由于限定动词表达主语的数和人称，非重读且非强调的主语代词常常省略，尽管各语言在多大程度上偏好所谓 pro-drop 或零照应上有所不同（Comrie & Corbett 1993: 7）。#footnote[参 Browne (1993: 365–366), Huntley (1993: 175), Rothstein (1993: 742), Scatton (1993: 234), Timberlake (1993: 871–872), King (1995: 17, 21–22, 69), Sussex & Cubberley (2006: 402)。] 主语代词可以为特殊的重音和强调而插入。

斯拉夫语还具有真正无主语/非人称的小句，它们中和了动词的人称和数（以及性）范畴，在没有主语（甚至没有隐含主语）时使用默认的第三人称单数（中性），如例 (3)–(4) 所示，其中体验者用宾格或与格表达（参 Scatton 1993: 222, 227, Schenker 1993: 107–108, King 1995: 134–135）。

#ex(3)[
  [俄语（引自 King 1995: 18）]\
  #gl(([Ann-u], [Anna-acc]), ([tošni-l-o.], [be.sick-pst-n.sg]))\
  ‘Anna 当时[觉得]不舒服。’
]

#ex(4)[
  [俄语（同上）]\
  #gl(([Mne], [me.dat]), ([budet], [be.fut.3sg]), ([xolodn-o.], [cold-n.sg]))\
  ‘我会觉得冷。’
]

在 LFG 语境中，Dalrymple (2001: 19) 提出了句法证据，表明俄语与英语不同，确实存在真正的无主句。进一步的讨论（也凸显了有争议的问题和争论）见第 2.6 节。

#subsec[附着词]

斯拉夫语中可以区分出三类附着词——本质上非重读、不能独立成词的词：前附着词（proclitics）、后附着词（enclitics）以及可变附着词（variable clitics），后者依环境既可作前附着词也可作后附着词。前附着词位于其宿主（它们需要“依附”的词/短语）之前，而后附着词则跟随其宿主。附着词相对于其他词的位置是固定的，有时由复杂的规则调节；这些规则（毫不奇怪）在语族内各成员间各不相同，甚至同源项目所受的分布限制也彼此不同（详见第 2.8 节）。

上文材料中的附着词例子包括 (1b) 中的所谓“短”人称代词 go ‘他’（3sg.m.acc）（相对于较长的/完整的非附着形式 nego ‘他’），或者 (2b) 中的反身词 se。例如，保加利亚语的 go 属于可变附着词：当动词形式位于句首时，它充当重读动词形式的后附着词，如 (1e)；否则，go 是前附着词，位于其动词宿主之前，如 (1d)。相比之下，关系密切的波斯尼亚/克罗地亚/塞尔维亚语中的附着词则始终是后附着词，与它们前面的词构成一个重音单位（详见 Browne 1993: 345–346, Dimitrova-Vulchanova 1999, Bresnan et al. 2016: 427–429, Diesing & Zec 2016, Zec & Filipović Đurđević 2016）。

#subsec[其他现象]

除了上文概述的斯拉夫诸语最显著的语法现象之外，下文讨论还将涉及另外一些在 LFG 文献中引发争论的现象。其中之一是近似于否定一致/否定呼应（negative concord/agreement）的现象，如例 (5) 所示：动词上的否定小品词 ne 与其他否定形式共现（见第 2.9 节）：

#ex(5)[
  [波斯尼亚/克罗地亚/塞尔维亚语（引自 Browne 1993: 362）]\
  #gl(([Ni(t)ko], [nobody]), ([nigd(j)e], [nowhere]), ([ne], [neg]), ([vidi], [sees]), ([nikoga.], [nobody]))\
  ‘没有人看见任何人去任何地方。’
]

另一种俄语特有的特殊现象是现在时系词“be”的规律性省略，这将在第 2.7 节中得到更多关注（亦参 Timberlake 1993: 861–864, 869, 874）。最后，LFG 中对斯拉夫语体（aspect）的研究非常少，而体是整个语族动词的一个显著特征。斯拉夫语的体在很大程度上涉及语义（例如完成/未完成）、形态和句法，而这些在 LFG 中都是自足的模块，因此现有分析可以“整体”输入，正如一位匿名审稿人所指出的；不过，详细阐明 Glue 语义的细节或形态—句法接口仍将是一项有趣且非平凡的任务。这项工作将与转换语法的工作不同，后者通常把体的派生放在句法中处理。

重提本引言的主要脉络：第 2 节考察 LFG 对斯拉夫语主要语法现象的处理，从词这一单位开始，更具体地说从词类/词性（第 2.1 节）以及与之相关的形态句法特征（第 2.2 节）开始。第 2.3 节然后聚焦于一致与支配过程，而第 2.4 节概述 LFG 如何建模小句结构。接着简要论述特定构式，如被动（第 2.5 节）、无主语、非人称（第 2.6 节）和系词（第 2.7 节）小句，附着词及附着词位置（第 2.8 节），以及否定和否定一致（第 2.9 节）。最后几个小节专门讨论远距离分配性（第 2.10 节）、并列（第 2.11 节）和照应（第 2.12 节）。第 3 节把相关 LFG 研究置于其他框架的背景中，第 4 节总结 LFG 如何促进我们对斯拉夫语语法的理解和恰当描写。

// ==================== 第 2 节 ====================
#sec[主要语法现象的 LFG 分析]

#subsec[词类与形态—句法接口]

本节略窥章首概述的丰富斯拉夫语屈折系统，重点展示如何在 LFG 术语中刻画相关形态信息并使之与句法接口，尤其是在二者不一致的情形中。在本节及接下来两节中至少拼装出一部分词形的形态条目之后，我再说明它们如何接入句法；这一主题将在第 2.4 节中更详细地讨论。

在 Baerman et al. (2015) 与 Spencer (2013: 122–123) 的类型学工作基础上，Dalrymple et al. (2019: 451–453) 对俄语 stolovaja ‘餐厅、食堂’ 这样的混合词类提供了一个基于 LFG 的分析；这个词位兼具形容词和名词的性质。历史上它源于形容词，但共时上它表现得像一个带有一组形容词屈折的名词，如表 1 所示：其中把去形容词化的名词 stolovaja ‘餐厅’ 的范式与规则形容词 bol’š-oj ‘大的’（阴性形式以 -aja 结尾）以及规则阴性名词 lampa ‘灯’ 的范式并列列出。

#tableblock(1, [现代俄语中的名词与形容词变格（Spencer 2013: 123）], table(
  columns: (auto, auto, auto, auto),
  inset: 4pt,
  align: (left + horizon, center + horizon, center + horizon, center + horizon),
  stroke: none,
  table.hline(stroke: 0.8pt),
  table.hline(stroke: 0.8pt),
  [], th([名词\ ‘餐厅’]), th([形容词\ ‘大的’]), th([名词\ ‘灯’]),
  table.hline(stroke: 0.5pt),
  tc([nom]), tc([stolov-aja]), tc([bol’š-aja]), tc([lamp-a]),
  tc([acc]), tc([stolov-uju]), tc([bol’š-uju]), tc([lamp-u]),
  tc([gen]), tc([stolov-oj]), tc([bol’š-oj]), tc([lamp-y]),
  tc([dat]), tc([stolov-oj]), tc([bol’š-oj]), tc([lamp-e]),
  tc([ins]), tc([stolov-oj]), tc([bol’š-oj]), tc([lamp-oj]),
  tc([prepositional/loc]), tc([stolov-oj]), tc([bol’š-oj]), tc([lamp-e]),
  table.hline(stroke: 0.8pt),
  table.hline(stroke: 0.8pt),
))

按照 LFG 的记法，像 bol’šaja 这样的规则形容词形式会被赋予 m-cat:adj、m-class:regular，以及 m-case 值 nom。这些是它的一些重要形态属性。阴性名词 lampa 相应地属于 m-cat:noun、m-class:regular，并带有 m-case:nom。关键的是，混合词类 stolovaja 将有一个条目来承认它介于形容词与名词之间的中间地位：m-cat:adj（即在形态上像形容词一样变化的词）、m-class:mixed-a-n（即具有名词句法行为的混合范畴）、m-case:nom。这些所谓的 m（形态）条目随后被送入一条映射规则，该规则把带有 m-特征 m-class:mixed-a-n 的混合范畴词 stolovaja 指派到 c（成分）结构范畴 N（oun）——这是与句法相关的词类归属。该映射规则本质上会在 m-特征为 m-class:mixed-a-n 时把 m-cat:adj 映射为 c-结构范畴 N；如果该 m-特征规定为 m-class:regular，则映射为 A（djective）这一 c-结构范畴。根据映射结果，如此接口的词形又可以作为 N 或 A 终端节点插入 c-结构树，详见第 2.4 节。专业文献中也有类似的讨论：究竟把分词视为动词形式还是形容词，或者把去动词化名词视为名词还是动词形式。

#subsec[Concord 与 index 特征以及错配名词]

如第 1.2.1 节所述，斯拉夫语保留了大量印欧语形态遗产，包括精巧的变格模式。这促成了大量关于格、数与性一致的重要类型学工作，其中最著名的是 Corbett (1983, 1986, 2006) 等人的研究。此外，来自斯拉夫语的材料还彻底改变了人们思考 HPSG 和 LFG 这类非转换理论中一致现象的方式。从用 HPSG 框架分析波斯尼亚/克罗地亚/塞尔维亚语开始，Wechsler & Zlatić (2000, 2003) 提出，除了纯粹的语义特征之外，还存在两束句法一致特征，分别标为 concord（词形一致）与 index（语义索引）。早期 HPSG 工作同样承认 agr/index 特征，它们分别参与形态句法一致与索引一致（参 Czuba & Przepiórkowski 1995 及其参考文献，该文处理波兰语的一致与格指派；亦参 Haug 2023 [本卷]）。在 Wechsler & Zlatić 的模型中，concord 与 index 都属于句法，前者与形态变格关系更密切，后者更直接反映语义，而语义属性则构成一个单独的范畴。所有值都存于各个名词的词汇条目中，通常彼此匹配，但并非总是如此。提出三组彼此分离的属性的动因来自波斯尼亚/克罗地亚/塞尔维亚语中像 deca ‘孩子们’ 和 braća ‘兄弟们’ 这样的名词：据说它们控制阴单数的定语目标（concord 一致）、中复数的动词/分词和代词（index 一致），并可能控制阳复数的代词（语义/语用一致），如例 (6) 所示；其中我展示了主语 NP 内部的 concord 一致以及谓语中的 index 一致。#footnote[由于更接近变格，concord 束由格、数和性构成；而 index 束由于更接近语义，包括人称、数和性——注意，限定动词 su ‘是’ 上可见的主语—动词人称和数一致因此必须作用于 index 束（参 Dalrymple et al. 2019: 69–71）。这里我聚焦于性和数。把以 -a 结尾的分词分析为中复数而非阴单数，其理据见 Wechsler & Zlatić (2003, 2012)、Dalrymple & Hristov (2010)、Hristov (2012, 2013a)。虽然 (6) 未显示，但跨小句的照应可以涉及阳复数代词，例如 deca...oni ‘他们’/koji ‘谁’，不过 deca 也可以控制关系代词中的阴单数一致，尤其当该代词出现在主格以外的格时。]

#ex(6)[
  [波斯尼亚/克罗地亚/塞尔维亚语（引自 Wechsler & Zlatić 2003: 51）]\
  #gl(([Ta], [that.f.sg]), ([dobr-a], [good-f.sg]), ([deca], [children]), ([su], [aux.3pl]), ([doš-l-a.], [come-ptcp-n.pl]))\
  ‘那些好孩子来了。’
]

图 1 给出了 (6) 所涉特征的 LFG 表征，包括提供特征值和/或个别词形要求的词汇条目，以及表达各成分之间功能句法关系的 f（功能）结构矩阵。

#figblock(1, [带有错配 BCS 名词的小句的词汇条目与 f-结构（改编自 Dalrymple & Hristov 2010: 189）], [
  #align(center)[
    #grid(columns: (auto, auto), column-gutter: 1.8em, row-gutter: 0.5em, align: (left + top, left + top),
      [
        #set par(first-line-indent: 0pt, leading: 0.7em)
        *ta* ‘那个’：\
        $(s "concord" "gend") = "f"$\
        $(s "concord" "num") = "sg"$
      ],
      [
        #set par(first-line-indent: 0pt, leading: 0.7em)
        *dobra* ‘好的’：\
        $(s "concord" "gend") = "f"$\
        $(s "concord" "num") = "sg"$
      ],
      [
        #set par(first-line-indent: 0pt, leading: 0.7em)
        *deca* ‘孩子们’：\
        $(s "concord" "gend") = "f"$\
        $(s "concord" "num") = "sg"$\
        $(s "index" "gend") = "n"$\
        $(s "index" "num") = "pl"$
      ],
      [
        #set par(first-line-indent: 0pt, leading: 0.7em)
        *došla* ‘来’：\
        $(f "subj" "index" "gend") = "n"$\
        $(f "subj" "index" "num") = "pl"$
      ]
    )
    #v(0.5em)
    #box[$f$ #h(0.25em) #fs(
      ("PRED", "‘come〈SUBJ〉’"),
      ("SUBJ", box[$s$ #h(0.15em) #fs(
        ("PRED", "‘children’"),
        ("SPEC", "‘that’"),
        ("ADJ", $ { #fs(("PRED", "‘good’")) } $),
        ("CONCORD", fs(("GEND", "f"), ("NUM", "sg"))),
        ("INDEX", fs(("GEND", "n"), ("NUM", "pl")))
      )])
    )]
  ]
])

Hristov (2012, 2013a) 论证了这些区分在描写关系密切的保加利亚语时的用处：保加利亚语已失去变格，但某些名词仍表现出类似性的错配。这种特征几何在 LFG/HPSG 中得到进一步发展，并被应用于更多斯拉夫语材料，见 Dalrymple & Kaplan (2000)、Przepiórkowski et al. (2002)、King & Dalrymple (2004)、Dalrymple & Hristov (2010)、Hristov (2012, 2013a) 以及 Belyaev et al. (2015)。这些论著勾勒出并列与非并列环境中一致配置的形式化类型学，以及可能影响在两种模式之间作选择的因素。这类一致错配对于形成以下假设起到了重要作用：并列语境中特征的（非）分配性（即一项要求是否对每一个并列项都成立）、特征消解（即根据各成分的值计算并列短语的值），以及什么充当默认值。

总之，这种 concord、index 与语义三分法已被 LFG 和 HPSG 学界的多数学者广泛采纳，并且总体上证明富有成效；不过它仍有争议，对于是否真的有必要把句法特征二分为 concord 与 index 仍存在分歧（见 Alsina & Arsenijević 2012a,b,c, Wechsler & Zlatić 2012, Hristov 2013a）。未来研究要更确定地判明哪些特征倾向于分配、消解或二者兼有，以及它们的运作域，仍是一个悬而未决的问题。例如，Wechsler (2011) 提出，波斯尼亚/克罗地亚/塞尔维亚语中的谓语形容词可以表现 concord 而非仅仅 index 一致（比较 (6)）。例 (7) 中的谓语形容词显示复数（concord）一致，即使第二人称复数主语代词在正式用法中用于单个受话者。

#ex(7)[
  [波斯尼亚/克罗地亚/塞尔维亚语（Wechsler 2011，转引自 Dalrymple et al. 2019: 79）]\
  #gl(([Vi], [you.pl]), ([ste], [be.prs.2pl]), ([duhovit-i], [funny-m.pl]))\
  ‘（您[一位正式受话者]/你们[多位受话者]）很有趣。’
]

另一方面，在保加利亚语中，一些谓语分词可以在单数和复数之间游移，而谓语形容词在单个受话者的 Vie ‘you.pl’ 下通常会用单数（参 Sussex & Cubberley 2006: 567 关于整个斯拉夫语中的变异）。

#subsec[基于约束框架的一致与格指派]

如上一节所示，LFG 中的一致建模依赖各个词形的词汇条目，这些条目投射信息并随后传播到 f（功能）结构——LFG 中一致现象的发生场所（见图 1，以及 Haug 2023 [本卷]）。与转换语法的方法不同——后者通过把特征值从一个句法树节点复制到另一个节点，或移动项目以核查特征来处理一致——LFG 和 HPSG 这类非派生、基于约束的框架倾向于假定，参与一致关系的两个元素提供的是关于同一个语言对象的部分信息；这种观点相当于把一致看作控制者及其目标对兼容特征值的多重规定（参 Pollard & Sag 1988: 237, Pollard & Sag 1994: 第 2 章, Bresnan 2001: 第 8 章, Dalrymple 2001: 第 5 章, Corbett 2006: 115, Wechsler & Zlatić 2003, Dalrymple & Hristov 2010: 186, Hristov 2012: 24 及以下, 以及 Haug 2023 [本卷]）。

这对斯拉夫语材料非常适用，尤其在处理错配或欠规定（underspecified）的目标与控制器时。它同样非常适合像斯拉夫语这样的零主语语言中的 pro-drop：主语控制器常常并不出现，因此很难解释动词目标上的一致信息究竟是从哪里“复制”来的（除非设定“脱离形体”的特征或不可见的/底层的成分然后再将其删除）。这些考量促使 LFG 与 HPSG 学者拒绝把一致形式化为有方向的特性复制，转而赞成特征共同规定的观点（转换语法的特征核查更接近这一精神；见第 2.4.2 节例 (16) 中的条目，以及第 2.6 节）。

同样，LFG 中的格指派是通过词位的屈折条目、c（成分）结构构型以及 c-结构与 f-结构之间兼容特征的流动这三者的互动来建模的，如下图 1 和图 2 所示（参 Butt 2023 [本卷]）。本着基于约束的语法架构的精神，格的规定还可以进一步受语言特有约束的支配，第 2.4.3 节将以俄语为例说明。波兰语格指派的分析和 LFG 记法约定可见 Patejuk (2015)、Patejuk & Przepiórkowski (2014b) 以及 Patejuk & Przepiórkowski (2017: 337–339)；在这些著作中，作者除其他手段外还依赖析取规则来解释宾格宾语与属格宾语随否定出现/不出现而发生的变异。Przepiórkowski (1999, 2000)、Przepiórkowski & Patejuk (2011, 2012a,b)、Patejuk (2015) 与 Patejuk & Przepiórkowski (2014b, 2017, 2018) 讨论了波兰语中的一致、结构格指派和控制现象，尤其是在并列和空缺语境中。格在斯拉夫语中是一个重要而有趣的主题，LFG 在这一领域提供了许多新颖的观念和分析；读者可参上文所引的相关著作，以及 Neidle (1982, 1988) 的早期工作，或 Dalrymple et al. (2009) 关于不确定性（indeterminacy）的讨论（将在下文例 (32) 中再次提及）。

#subsec[成分结构、语法功能的编码与信息结构]

#subsec[俄语]

第 1.2.2 节对比了两类语言：英语的语序编码句法功能，而斯拉夫语的语序服务于信息包装目的。这些不同的类型学偏好在 LFG 的并行架构中得到了自然的反映：LFG 依靠彼此分离的模块来表征成分性与语序（c-结构）、句法功能（f-结构）以及话语功能（i(nformation)-结构）。这些模块虽然彼此分离，却都适当地接口起来以相互制约，从而能够准确描写类型学上多样的语言系统（见 Belyaev 2023b,a [本卷]）。

传统上假定英语把 c-结构中的 IP 标示语与 f-结构中的 subj 功能关联起来，这与英语语序编码句法功能的概括一致。相比之下，King (1995) 表明，俄语中 IP 的标示语与话语功能 topic 或 focus 相关联，这与斯拉夫语语序编码话语功能而非句法功能的概括一致。例 (8) 是该分析的一个例子，形式化于图 2；此例引自 King (1995: 206)（Dalrymple 2001: 72 与 Bresnan et al. 2016: 203 亦引用，后者把 VP 换成了 S，详见下文）。

#ex(8)[
  [俄语]\
  #gl(([‘Evgenija Onegina’], [Eugene Onegin]), ([napisal], [wrote]), ([Puškin.], [Pushkin]))\
  ‘普希金写了《叶甫盖尼·奥涅金》。’[回答“谁写了《叶甫盖尼·奥涅金》？”这一问题]
]

#figblock(2, [带话题化宾语的俄语句子的 c-结构与 f-结构], [
  #align(center)[
    #canvas(length: 1cm, {
      let nd(x, y, body, size: 9pt) = draw.content((x, y), text(size: size, weight: "bold", body))
      let an(x, y, body, size: 7.2pt) = draw.content((x, y), text(size: size, fill: luma(35), body))
      let br(x1, y1, x2, y2) = draw.line((x1, y1), (x2, y2), stroke: 0.55pt + luma(35))
      // c-结构树
      nd(5.0, 6.2, [IP])
      nd(2.35, 5.15, [NP])
      nd(7.3, 5.15, [I′])
      nd(7.3, 4.05, [I])
      nd(9.0, 4.05, [VP])
      nd(9.0, 2.95, [NP])
      nd(9.0, 1.95, [N])
      br(5.0, 6.0, 2.35, 5.35); br(5.0, 6.0, 7.3, 5.35)
      br(7.3, 4.95, 7.3, 4.25); br(7.3, 4.95, 9.0, 4.25)
      br(9.0, 3.85, 9.0, 3.15)
      br(9.0, 2.75, 9.0, 2.15)
      an(2.35, 4.55, [$(arrow.b in (arrow.t "topic"))$]); an(2.35, 4.15, [$(arrow.t "gf") = arrow.b$])
      an(7.3, 4.55, [$arrow.t = arrow.b$]); an(9.0, 3.65, [$arrow.t = arrow.b$])
      an(9.0, 2.62, [$(arrow.t "gf") = arrow.b$]); an(9.0, 1.68, [$arrow.t = arrow.b$])
      // 词项
      an(2.35, 3.15, [*Evgenija Onegina*], size: 8.6pt)
      an(2.35, 2.68, [Eugene Onegin.acc], size: 7.4pt)
      an(2.35, 2.22, [$(arrow.t "pred") = "‘e.onegin’"$], size: 7.1pt)
      an(2.35, 1.80, [$(arrow.t "concord case") = "acc"$], size: 7.1pt)
      an(7.3, 3.12, [*napisal*], size: 8.6pt)
      an(7.3, 2.68, [pfv.write.pst.m.sg], size: 7.4pt)
      an(7.3, 2.22, [$(arrow.t "pred") = "‘write〈subj,obj〉’"$], size: 7.1pt)
      an(7.3, 1.80, [$(arrow.t "subj concord case") = "nom"$], size: 7.1pt)
      an(7.3, 1.40, [$(arrow.t "obj concord case") = "acc"$], size: 7.1pt)
      an(9.0, 1.10, [*Puškin*], size: 8.6pt)
      an(9.0, 0.66, [Pushkin.nom], size: 7.4pt)
      an(9.0, 0.22, [$(arrow.t "pred") = "‘Pushkin’"$], size: 7.1pt)
      an(9.0, -0.20, [$(arrow.t "concord case") = "nom"$], size: 7.1pt)
      // f-结构
      draw.content((13.0, 4.55), fs(
        ("PRED", "‘write〈subj,obj〉’"),
        ("TOPIC", $ { #fs(("PRED", "‘e.onegin’"), ("CONCORD", fs(("CASE", "acc")))) } $),
        ("SUBJ", fs(("PRED", "‘Pushkin’"), ("CONCORD", fs(("CASE", "nom"))))),
        ("OBJ", fs(("PRED", "‘e.onegin’"), ("CONCORD", fs(("CASE", "acc")))))
      ))
    })
  ]
])

在图 2 中，话题值被建模为一个集合（用花括号表示），因为话题可以不止一个；话题还进一步与小句内的一个语法功能相关联，因为话题同时是一个承担某种句法功能的成分。此外，话题被置于 f-结构之内，而其他作者可能更愿意赋予它一个单独的接口层级（i-结构；参 King 1995: 216–218, 250–251, King 1997, Dalrymple 2001: 182–183, Patejuk 2015: 22, Bresnan et al. 2016: 98–99, 106, Dalrymple et al. 2019: 121 及以下, 366–367, 374–394, Zaenen 2023 [本卷]）。#footnote[基于俄语材料，King (1997) 详细论证了为何有必要区分 f-结构与 i-结构。在例 (8) 中，焦点成分 Puškin 出现在小句末尾——在更具感情色彩、语调上/语用上更有标记的语境中，它可以位于小句开头，先于话题（详见 King 1995: 91–92, 153, 207 及以下）。关于俄语及更一般情形中韵律与成分结构的关系，见 King (1995: 128 及以下)、Dalrymple (2001: 50)、Dalrymple et al. (2019: 94–95, 400 及以下)；关于塞尔维亚/克罗地亚语，参 O’Connor (2006) 以及 Bögel 2023 [本卷]。]

此外还要注意，在俄语和许多其他语言中，所有限定动词都出现在 I 位置，而在英语中这个短语结构位置留给带时态的助动词，不带时态的词汇动词则排除在外。在俄语中只有非限定动词出现在 VP 之内，因此限定动词属于 I 范畴，非限定动词属于 V 范畴（King 1994, 1995, Dalrymple 2001: 53–54, 61–62, Bresnan et al. 2016: 102, 104, 109, 147–150, 199–209, Dalrymple et al. 2019: 99–100, 108 及以下, 119）。#footnote[King (1994)、King (1995: 尤其第 3 章)、Dalrymple (2001: 62–63)、Bresnan et al. (2016: 201–203) 以及 Dalrymple et al. (2019: 110) 提供了经验证据，证明俄语中存在彼此有别的 IP 与 VP 成分，包括并列和否定：否定的前附着词 ne 附加在 I 中的限定动词上，而不是 V 中的不定式上：

#ex([i], [
#gl(([Ja], [I]), ([ne], [neg]), ([bud-u], [will-1sg]), ([pisa-t’], [write-inf]), ([pisem], [letters.gen]), ([i], [and]), ([čita-t’], [read-inf]), ([knig], [books.gen]))\
  ‘我不写（信）也不读书。’[否定辖域覆盖两个并列 VP，并无问题地同时允许两个宾语上的“否定属格”]
])

#ex([ii], [
  #gl(([\*Ja], [I]), ([ne], [neg]), ([pisa-l-a], [write-pst-f.sg]), ([pisem], [letters.gen]), ([i], [and]), ([čita-l-a], [read-pst-f.sg]), ([knig], [books.gen]))\
  ‘我没有写信也没有读书。’[否定不能覆盖两个 I′；每个 I′ 都需要单独否定；引自 King 1995: 42–43, 184 及以下]
])

值得强调的是，像 (na)pisal(a) ‘写了’ 这样过去的 l-分词，在原本为迂回/分析式现在完成构式中失去系词助动词之后，已被重新分析为带时态的限定形式——在现代俄语中现在是一个综合的过去时。类似的 IP/VP 对立也存在于波斯尼亚/克罗地亚/塞尔维亚语及该语族其他地方（见 King 1995: 41, 注 31）。]

(8) 中的话题恰好是一个名词短语，但它本来可以是另一类成分。为了表明在俄语中几乎任何类型的短语都可以出现在 CP 或 IP 的标示语位置，King (1995: 171, 197–198) 在以下短语结构规则中使用了元范畴 XP（参 Dalrymple 2001: 94, 96–97, Dalrymple et al. 2019: 141–142, 144–145，其中包括标示语出现在中心语之前、补足语出现在中心语之后的形式表述）：

#ex(9)[
  [俄语的短语结构规则：]\
  #grid(columns: (auto, auto, auto), column-gutter: 0.5em, row-gutter: 0.25em, align: (left, center, left),
    [CP], [$arrow.r$], [XP, C′],
    [C′], [$arrow.r$], [C, IP],
    [IP], [$arrow.r$], [XP, I′]
  )
]

XP 依次展开如下：

#ex(10)[
  #box[$"XP" ≡ { "NP" | "PP" | "VP" | "AP" | "AdvP" }$]
]

在图 2 中，话题恰好是宾语，但一般而言话题可以与任意语法功能相等同。赋予话题成分的语法功能所具有的功能不确定性，可以通过把缩写符号 gf 定义为所有语法功能的析取来表示（Dalrymple 2001: 139–140, Dalrymple et al. 2019: 205–206）：

#ex(11)[
  #box[$"gf" ≡ { "subj" | "obj" | "obj"_theta | "comp" | "xcomp" | "obl" | "adj" | "xadj" }$]
]

因此，King (1995: 204) 为俄语 IP 提出了如下带标注的短语结构规则；它可以看作关于如何构建 c-结构树并把功能指派给各成分的指令：#footnote[注意该规则使用 GF（而不是 GF+ 或 GF#super[∗]），这意味着 TOPIC 必须在同一小句中承担某个语法功能，而不是在嵌入小句中（见 Dalrymple et al. 2019: 126）；参 Kaplan 2023 [本卷]，因为许多带功能不确定性的构式都允许长距离不确定性（GF#super[∗]），而不只是局部不确定性（GF）；亦见下文关于保加利亚语嵌入的讨论，以及 Dalrymple et al. (2019: 223–225) 关于俄语关系从句中嵌入的讨论。]

#ex(12)[
  #grid(columns: (auto, auto, auto), column-gutter: 0.8em, align: (left + horizon, center + horizon, left + horizon),
    [IP], [$arrow.r$],
    [#box[$( ( "XP" quad ↓∈(↑"topic") quad (↑"gf")=↓ ) quad ( "I′" quad ↑=↓ ) )$]]
  )
]

King (1994, 1995)、Bresnan et al. (2016: 70–71, 204–210) 与 Dalrymple et al. (2019: 113–114) 讨论了如何在俄语（和保加利亚语）中附加更多话题，以及错位、提取和功能指派原则运作域的复杂性。在如此呈现了俄语短语结构的基础之后，下一节概述保加利亚语的短语结构；它与俄语有许多共同之处，但也有一些重要的类型学差异。

#subsec[保加利亚语]

与上面的图 2 类似，由于 wh-短语是焦点成分、因而是话语上突出的元素，保加利亚语中的 wh-短语也会出现在 IP 的标示语位置（Rudin 1985, Izvorski 1993, Dalrymple 2001: 73）。#footnote[关于保加利亚语和俄语中多个 wh-成分带多个标示语的可能性，参 Rudin (1985: 94 及以下)、Dalrymple (2001: 57)、Jaeger & Gerassimova (2002: 209–210)、Dalrymple et al. (2019: 98, 677–678, 694–696)，这些文献也讨论了长距离依存。] 在这方面，俄语和保加利亚语（与英语不同）都是话语构型语言，并且共同之处在于 IP 的标示语专门留给具有某些（语法化的）话语功能（话题和/或焦点）的论元，而不论这些论元承担何种句法角色（主语、宾语等）。(13) 展示了一个带句首话题的 wh-疑问句，形式化于图 3。

#ex(13)[
  [保加利亚语（引自 Dalrymple 2001: 73, Dalrymple et al. 2019: 124）]\
  #gl(([Ivan], [Ivan]), ([kakvo], [what]), ([pravi?], [does]))\
  ‘Ivan 在做什么？’
]

与俄语似乎要求话题提取严格遵守例 (12) 规则的局部性不同，保加利亚语中的话语功能可以与嵌入从属小句中的论元相关联，如例 (14) 及随附的图 4 所示：

#ex(14)[
  [保加利亚语（引自 Dalrymple et al. 2019: 125）]\
  #gl(([Ivan], [Ivan]), ([kakvo], [what]), ([kaza,], [say.pst.2sg]), ([če], [comp]), ([pravi?], [does]))\
  ‘你说 Ivan 在做什么？’
]

#figblock(3, [带话题和焦点的保加利亚语句子的 c-结构与 f-结构], [
  #align(center)[
    #canvas(length: 1cm, {
      let nd(x, y, body, size: 9pt) = draw.content((x, y), text(size: size, weight: "bold", body))
      let an(x, y, body, size: 7.6pt) = draw.content((x, y), text(size: size, fill: luma(35), body))
      let br(x1, y1, x2, y2) = draw.line((x1, y1), (x2, y2), stroke: 0.55pt + luma(35))
      nd(4.6, 5.9, [CP])
      nd(2.2, 4.9, [NP]); nd(6.4, 4.9, [C′])
      nd(2.2, 3.9, [N]); nd(6.4, 4.0, [IP])
      nd(4.9, 3.1, [NP]); nd(7.7, 3.1, [I′])
      nd(4.9, 2.1, [N]); nd(7.7, 2.1, [I])
      br(4.6, 5.7, 2.2, 5.1); br(4.6, 5.7, 6.4, 5.1)
      br(2.2, 4.7, 2.2, 4.1); br(6.4, 4.7, 6.4, 4.2)
      br(6.4, 3.8, 4.9, 3.3); br(6.4, 3.8, 7.7, 3.3)
      br(4.9, 2.9, 4.9, 2.3); br(7.7, 2.9, 7.7, 2.3)
      an(2.2, 3.45, [*Ivan*], size: 8.8pt); an(2.2, 3.02, [Ivan], size: 7.6pt)
      an(4.9, 1.62, [*kakvo*], size: 8.8pt); an(4.9, 1.19, [what], size: 7.6pt)
      an(7.7, 1.62, [*pravi*], size: 8.8pt); an(7.7, 1.19, [does], size: 7.6pt)
      draw.content((12.0, 4.35), fs(
        ("PRED", "‘do〈subj,obj〉’"),
        ("TOPIC", fs(("PRED", "‘Ivan’"))),
        ("SUBJ", fs(("PRED", "‘Ivan’"))),
        ("FOCUS", fs(("PRED", "‘what’"))),
        ("OBJ", fs(("PRED", "‘what’")))
      ))
    })
  ]
])

#figblock(4, [带嵌入的保加利亚语句子的 c-结构与 f-结构], [
  #align(center)[
    #canvas(length: 1cm, {
      let nd(x, y, body, size: 9pt) = draw.content((x, y), text(size: size, weight: "bold", body))
      let an(x, y, body, size: 7.6pt) = draw.content((x, y), text(size: size, fill: luma(35), body))
      let br(x1, y1, x2, y2) = draw.line((x1, y1), (x2, y2), stroke: 0.55pt + luma(35))
      nd(4.2, 7.0, [CP])
      nd(1.85, 6.0, [NP]); nd(5.95, 6.0, [C′])
      nd(1.85, 5.0, [N]); nd(5.95, 5.1, [IP])
      nd(4.5, 4.25, [NP]); nd(7.25, 4.25, [I′])
      nd(4.5, 3.35, [N]); nd(6.35, 3.55, [I]); nd(8.2, 3.55, [VP#super[a]])
      nd(8.2, 2.75, [V′])
      nd(8.2, 1.95, [CP])
      nd(8.2, 1.15, [C′])
      nd(6.95, 0.45, [C]); nd(9.35, 0.45, [IP])
      br(4.2, 6.8, 1.85, 6.2); br(4.2, 6.8, 5.95, 6.2)
      br(1.85, 5.8, 1.85, 5.2); br(5.95, 5.8, 5.95, 5.3)
      br(5.95, 4.95, 4.5, 4.45); br(5.95, 4.95, 7.25, 4.45)
      br(4.5, 4.05, 4.5, 3.55); br(7.25, 4.05, 6.35, 3.75); br(7.25, 4.05, 8.2, 3.75)
      br(8.2, 3.35, 8.2, 2.95)
      br(8.2, 2.55, 8.2, 2.15)
      br(8.2, 1.75, 8.2, 1.35)
      br(8.2, 0.95, 6.95, 0.65); br(8.2, 0.95, 9.35, 0.65)
      an(1.85, 4.52, [*Ivan*], size: 8.8pt); an(1.85, 4.08, [Ivan], size: 7.4pt)
      an(4.5, 2.80, [*kakvo*], size: 8.8pt); an(4.5, 2.36, [what], size: 7.4pt)
      an(6.35, 2.90, [*kaza*], size: 8.8pt); an(6.35, 2.46, [say.pst.2sg], size: 7.2pt)
      an(6.95, -0.02, [*če*], size: 8.6pt); an(6.95, -0.45, [comp], size: 7.0pt)
      an(9.35, -0.02, [*pravi*], size: 8.6pt); an(9.35, -0.45, [does], size: 7.0pt)
      draw.content((13.1, 4.75), fs(
        ("PRED", "‘say〈subj,comp〉’"),
        ("TOPIC", fs(("PRED", "‘Ivan’"))),
        ("FOCUS", fs(("PRED", "‘what’"))),
        ("SUBJ", fs(("PRED", "‘pro’"), ("INDEX", fs(("PERS", "2"), ("NUM", "sg"))))),
        ("COMP", fs(("PRED", "‘do〈subj,obj〉’"), ("SUBJ", fs(("PRED", "‘Ivan’"))), ("OBJ", fs(("PRED", "‘what’")))))
      ))
    })
  ]
  #v(-0.15em)
  #align(center)[
    #block(width: 90%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
      #text(size: 7.6pt, fill: luma(70))[#super[a] VP 与 V′ 可以容纳迂回构式（如保加利亚语中可行的完成式 si kazal ‘已经说过’）中的非限定形式（关于限定性与 l-分词见注 8）。VP 和 V′ 节点连同其标签照录自原始文献，但读者还应参短语结构规则以及下文对（相当无害的）不一致的讨论。]
    ]
  ]
])

尽管保加利亚语与俄语之间有显而易见的亲缘相似性——这反映在它们的小句结构中——但仍有一些值得注意的细微差异。图 3 与图 4 表明，在保加利亚语中 CP 的标示语位置与 topic 功能相关联，聚焦的 wh-词出现在 IP 的 Spec 位置；而在英语和俄语中，wh-短语都出现在 CP 的标示语中（图 2 中俄语的话题则占用 IP 的 Spec 位置）。#footnote[关于证据与论证，见 Rudin (1985: 尤其 18 及以下)、King (1995: 尤其第 3、5、10 章)、Dalrymple (2001: 64, 73)、Jaeger & Gerassimova (2002: 205 及以下)、Dalrymple et al. (2019: 124–125)；比较上文 (1c)–(1d)，它们也非常契合话题—焦点—动词这一模板。然而，根据其他文献，保加利亚语中 C 或 CP 的 Spec 确实充当（某些）疑问词的“落脚点”（见 Rudin 1985: 83 及以下，以及 King 1995: 尤其 56–60, 120 及以下, 247–248，其中列举了大量方案，也讨论了一些其他斯拉夫变体）。同样仍悬而未决的是：应当如何最好地表征口语俄语中包含非句首 wh-词的句子，例如 Ivan čto skazal? ‘Ivan 说了什么？’，其表层顺序与 (13) 中保加利亚语疑问句相合（参上一节关于附加额外话题的评论）。] 因此，尽管俄语和保加利亚语的语序相当自由，学者们对这两个亲属语言各自的成分结构如何组织、如何与其他表征层级（尤其是话语结构）接口，得出了不同的结论。将这些结论置于进一步的經驗和理论审视之下，并把它们扩展到语族其余语言，仍有待未来工作。#footnote[关于波兰语小句结构的类似提案，尤其包括建议采用平坦的 IP，见 Patejuk (2015) 与 Patejuk & Przepiórkowski (2017: 329–330, 340–341)。]

另一个 LFG 特有的重要特征是 c-结构成分（包括中心语）的可选性。例如，图 2 中的 VP 不支配中心语 V 节点，因为俄语中的限定动词出现在 I；图 3 缺少 CP 的中心语，因为句子不含补足语化词。标示语在 LFG 中也是可选的，因此如果没有合适的话题化或焦点化成分，这些位置也会空着（见 King 1995: 171–172, Dalrymple 2001: 60, 63, Dalrymple et al. 2019: 107–108）。

如第 1.2.2 节所指出的，保加利亚语在跨语言上不同寻常：即使已经失去名词格屈折（只剩代词上的格形式残余），它仍允许自由的语序。这样，保加利亚语和马其顿语在斯拉夫语族成员乃至更广范围内在类型学上显得突出。相当常见的是，主语和宾语的句法功能可以借助主语—动词一致和/或附着词复指来识别。然而有些情况下，小句中的论元将承担什么功能没有任何形态句法线索——这时一个短语可以被赋予谓词所选择的任一语法功能，取决于语境和/或世界知识（Rudin 1985, Dalrymple 2001: 133–135, Dalrymple et al. 2019: 184–189）。

我现在先概述保加利亚语的一些一般短语结构规则，然后给出一个动词的示例条目——动词构成小句的核心并给其论元指派角色。接着说明在有或没有形态句法线索的情况下指派句法角色的三种可能情形。最后，把保加利亚语系统与语族中保留格变格的成员进行比较。

依照保加利亚语中 IP 标示语与焦点话语功能相关联的假设，Dalrymple (2001: 134) 提出了以下短语结构规则。IP 的 NP 女儿被赋予焦点话语功能，此外也在 f-结构上承担一个语法功能（gf）。与俄语一样，对这个语法功能具体是什么并无要求（比较关于 gf 与 gf#super[∗] 的讨论，在嵌入语境中可能需要后者；进一步见 Rudin 1985: 尤其第 7 章，以及 Dalrymple et al. 2019: 185 中略微更新的记法）。

#ex(15)[
  [保加利亚语的带标注短语结构规则]\
  #grid(columns: (auto, auto, auto), column-gutter: 0.8em, row-gutter: 0.45em, align: (left + horizon, center + horizon, left + horizon),
    [IP], [$arrow.r$],
    [#box[$( ( "NP" quad (↑"focus")=↓ quad (↑"gf")=↓ ) quad ( "I′" quad ↑=↓ ) )$]],
    [I′], [$arrow.r$],
    [#box[$( ( "I" quad ↑=↓ ) quad ( "S" quad ↑=↓ ) )$]],
    [I], [$arrow.r$],
    [#box[$( ( "Cl" quad (↑"obj")=↓ ) quad ( "I" quad ↑=↓ ) )$]],
    [S], [$arrow.r$],
    [#box[$( { "NP" quad (↑"gf")=↓ quad "V" quad ↑=↓ }^* )$]]
  )
]

本质上，这些带标注的规则与其他允许相对自由语序的语言（如瓦尔皮里语或拉丁语）中运作的规则相似（参 Nordlinger 2023 [本卷]）。当然，这些短语结构规则只是一个更完整语法的一个片段，需要进一步细化和微调，才能更全面地覆盖保加利亚语句法。本节的图解与短语结构标注表明，不同 LFG 出版物内部及彼此之间仍存在一些不一致，因此未来工作若能提高一致性将是可取的（比较图 4 中的 VP 与这里的 S，以及其他小细节，例如一些文献中把限定动词标为 V 而不是 I）。尽管如此，这仍是一个很好的起点，展示了保加利亚语小句骨架的样子。根据 (15) 中的规则，成分排列所期望的自由度是借助离心的 S 节点实现的；S 在这里取代了早先图解中的 VP，可以包含位于动词之前或之后、承担任意语法功能的 NP（参 Dalrymple 2001: 64–67, 77–78, Dalrymple et al. 2019: 112–114）。#footnote[S 规则允许任意数量、任意顺序的 NP 或 V，但出现超过一个词汇/主要/实义动词会导致 f-结构冲突（两个动词各自在同一小句中贡献不同的语义 pred；参第 3.1 节）。因此该短语结构规则会给出过多可能性（特别是会允许任意数量的动词），但它们会被 f-结构约束过滤掉（假定所有词汇动词都贡献一个语义 pred——该规则将允许两个动词，只要其中一个是助动词式的、只贡献语法特征，另一个贡献语义 pred）（M. Dalrymple，私人通信）。同样，NP 必须由动词次范畴化，从而防止 NP 任意增殖。如上所述，其他 LFG 工作提供了替代处理。例如，Jaeger & Gerassimova (2002: 201–202) 为保加利亚语假设了如下平坦、无序的 VP 短语结构规则（进一步见第 3.3 节）：

#ex([i], [
  #box[$"VP" arrow.r ( "XP" quad (↑"gf")=↓ ), ( "PP" quad (↑"obj"_2)=↓ ), "V′" quad ↑=↓$]
])]

转入小句的句法核心，下面是限定动词形式 celuna ‘（他/她）吻了’ 的词汇条目，它在树图中作为 I 终端节点出现：

#block(breakable: false)[
#ex(16)[
  [保加利亚语动词的词汇条目]\
  #grid(columns: (auto, auto), column-gutter: 0.8em, row-gutter: 0.15em, align: (left + top, left + top),
    [*celuna*], [#box[$"I"$]],
    [], [#grid(columns: (auto,), row-gutter: 0.16em, align: left,
      [$(arrow.t "pred") = "‘kiss〈subj,obj〉’"$],
      [$( (arrow.t "subj pred") = "‘pro’" )$],
      [$(arrow.t "subj index pers") = 3$],
      [$(arrow.t "subj index num") = "sg"$],
      [$(arrow.t "subj concord case") = "nom"$],
      [$(arrow.t "obj concord case") = "acc"$]
    )]
  )
]
]

除了陈述主语的人称、数和格属性外，该条目还包含一个可选等式，为动词主语的语义 pred 规定代词性值（‘pro’）。这是 LFG 捕捉 pro-drop 的方式——只有当没有显性主语、关于主语的信息完全来自动词上标记的特征时，该等式才起作用（参第 2.6 节；Bresnan et al. 2016: 59, 358, 440; Toivonen 2023 [本卷]）。然而，对于像 celuna ‘（他/她）吻了’ 这样的及物动词，要么必须出现显性宾语短语，要么必须出现宾语附着代词，因为动词的宾语没有规定 pred 值。

现在可以把该词汇条目与短语结构规则结合起来生成小句。在 (17) 中，人名 Ivan 和 Marija 没有格标记，因此二者都同时兼容主格或宾格规定。与前面一样，图 5 中的元变量 gf 代表任意语法功能——根据语境或语言外知识，这个元变量被任意地实例化为 Marija 的 subj 和 Ivan 的 obj（见 Rudin 1985: 尤其 15–16, Dalrymple 2001: 134, 136）。对于这样的句子，语言使用者不能借助短语结构位置、格标记或一致来消解两个论元的句法角色，尽管脱离语境时 SVO 可能被强烈偏好（比较 (22) 和第 1.2.2 节）。

#ex(17)[
  [保加利亚语]\
  #gl(([Ivan], [Ivan]), ([celuna], [kiss.pst.3sg]), ([Marija], [Marija]))\
  ‘是 Ivan 被 Marija 吻了。’
]

(18) 的情况不同，它提供了指派语法功能的形态句法线索。这里，小句开头的焦点 NP 是复数，因此主语必定是 Marija，因为动词显示出与其主语明确无误的第三人称单数一致（参 Rudin 1985: 15, Dalrymple 2001: 137）。

#ex(18)[
  [保加利亚语]\
  #gl(([Deca-ta], [children.pl-def]), ([celuna], [kiss.pst.3sg]), ([Marija], [Marija]))\
  ‘是那些孩子被 Marija 吻了。’
]

除了主语—动词一致之外，消解歧义还可以通过重叠/复指的宾语附着词实现，如例 (20) 所示；这依赖下面附着代词 go ‘他’ 的词汇条目：#footnote[关于语序、信息结构与（标记话题的）宾语附着词之间的互动，见 Rudin (1985: 17) 以及 Jaeger & Gerassimova (2002)。]

#block(breakable: false)[
#ex(19)[
  [保加利亚语宾语附着代词的词汇条目]\
  #grid(columns: (auto, auto), column-gutter: 0.8em, row-gutter: 0.15em, align: (left + top, left + top),
    [*go*], [#grid(columns: (auto,), row-gutter: 0.16em, align: left,
      [$( (arrow.t "pred") = "‘pro’" )$],
      [$(arrow.t "index pers") = 3$],
      [$(arrow.t "index gend") = "m"$],
      [$(arrow.t "index num") = "sg"$],
      [$(arrow.t "concord case") = "acc"$]
    )]
  )
]
]

如果没有完整的宾语 NP，宾语功能的语义 pred 值就由宾语附着词贡献。由于该附着词的 pred 是可选的（括在圆括号中），当宾语功能由像 Ivan 这样的阳性 NP 填充时，go 可以毫无问题地出现；但它不能与像 Marija 这样的阴性 NP 共现，因为在性上不兼容（见 Dalrymple 2001: 135, 138；参第 2.8 节和 Alsina 2023 [本卷]）。

#ex(20)[
  [保加利亚语]\
  #gl(([Marija], [Marija]), ([go], [him.obj.clitic]), ([celuna], [kiss.pst.3sg]), ([Ivan], [Ivan]))\
  ‘Marija 吻了 Ivan。’/‘是 Marija 吻了 Ivan。’（确切的强调取决于语境和韵律，因此 Marija 可以是焦点成分，也可以在信息结构中扮演其他角色）
]

注意，在无格标记的 Ivan 的 f-结构中出现了显性标记的 go ‘他’ 的格，这是因为两个 c-结构节点（附着词 go 和 N Ivan）对应同一个 f-结构，树图中每个节点的信息都汇入它们共享的 f-结构（参 Dalrymple 2001: 74–75, Bresnan et al. 2016: 48）。图 6 中的附着词无需提供单独的语义 pred 值（那会违背 LFG 的一致性条件），实际上就为其一致的無格名词提供了格值。

#figblock(5, [保加利亚语中有歧义句子的 c-结构与 f-结构], [
  #align(center)[
    #canvas(length: 1cm, {
      let nd(x, y, body, size: 9pt) = draw.content((x, y), text(size: size, weight: "bold", body))
      let an(x, y, body, size: 6.9pt) = draw.content((x, y), box(fill: white, inset: 0.6pt, text(size: size, fill: luma(30), body)))
      let br(x1, y1, x2, y2) = draw.line((x1, y1), (x2, y2), stroke: 0.55pt + luma(35))
      nd(4.8, 9.4, [IP])
      nd(2.8, 8.3, [NP]); nd(7.2, 8.3, [I′])
      nd(2.8, 6.9, [N]); nd(5.8, 6.9, [I]); nd(9.3, 6.9, [S])
      nd(9.3, 5.5, [NP]); nd(9.3, 4.4, [N])
      br(4.8, 9.2, 2.8, 8.5); br(4.8, 9.2, 7.2, 8.5)
      br(2.8, 8.1, 2.8, 7.1); br(7.2, 8.1, 5.8, 7.1); br(7.2, 8.1, 9.3, 7.1)
      br(2.8, 6.7, 2.8, 6.0); br(5.8, 6.7, 5.8, 6.0)
      br(9.3, 5.3, 9.3, 4.6); br(9.3, 4.2, 9.3, 3.8)
      an(2.8, 7.75, [$( (arrow.t "focus") = arrow.b )$]); an(2.8, 7.42, [$( (arrow.t "gf") = arrow.b )$])
      an(7.2, 7.75, [$arrow.t = arrow.b$])
      an(2.8, 6.55, [$arrow.t = arrow.b$]); an(5.8, 6.55, [$arrow.t = arrow.b$]); an(9.3, 6.55, [$arrow.t = arrow.b$])
      an(9.3, 5.25, [$( (arrow.t "gf") = arrow.b )$]); an(9.3, 4.10, [$arrow.t = arrow.b$])
      an(2.8, 5.90, [*Ivan*], size: 8.5pt); an(2.8, 5.53, [Ivan.m.sg], size: 6.7pt)
      an(2.8, 5.14, [$( (arrow.t "pred") = "‘Ivan’" )$], size: 6.7pt)
      an(2.8, 4.79, [$( (arrow.t "index gend") = "m" )$], size: 6.7pt)
      an(2.8, 4.44, [$( (arrow.t "index num") = "sg" )$], size: 6.7pt)
      an(5.8, 5.90, [*celuna*], size: 8.5pt); an(5.8, 5.53, [kiss.pst.3sg], size: 6.7pt)
      an(5.8, 5.14, [$( (arrow.t "pred") = "‘kiss〈subj,obj〉’" )$], size: 6.5pt)
      an(5.8, 4.79, [$( ( (arrow.t "subj pred") = "‘pro’" ) )$], size: 6.5pt)
      an(5.8, 4.44, [$( (arrow.t "subj index pers") = 3 )$], size: 6.5pt)
      an(5.8, 4.09, [$( (arrow.t "subj index num") = "sg" )$], size: 6.5pt)
      an(5.8, 3.74, [$( (arrow.t "subj concord case") = "nom" )$], size: 6.5pt)
      an(5.8, 3.39, [$( (arrow.t "obj concord case") = "acc" )$], size: 6.5pt)
      an(9.3, 3.45, [*Marija*], size: 8.5pt); an(9.3, 3.08, [Marija.f.sg], size: 6.7pt)
      an(9.3, 2.69, [$( (arrow.t "pred") = "‘Marija’" )$], size: 6.7pt)
      an(9.3, 2.34, [$( (arrow.t "index gend") = "f" )$], size: 6.7pt)
      an(9.3, 1.99, [$( (arrow.t "index num") = "sg" )$], size: 6.7pt)
      draw.content((13.4, 5.25), fs(
        ("PRED", "‘kiss〈subj,obj〉’"),
        ("SUBJ", fs(("PRED", "‘Marija’"), ("INDEX", fs(("GEND", "f"), ("NUM", "sg"))))),
        ("FOCUS", $g$ + h(0.15em) + fs(
          ("PRED", "‘Ivan’"),
          ("INDEX", fs(("GEND", "m"), ("NUM", "sg")))
        )),
        ("OBJ", $g$)
      ))
    })
  ]
])

#figblock(6, [保加利亚语中用附着词消解歧义], [
  #align(center)[
    #canvas(length: 1cm, {
      let nd(x, y, body, size: 9pt) = draw.content((x, y), text(size: size, weight: "bold", body))
      let an(x, y, body, size: 6.9pt) = draw.content((x, y), box(fill: white, inset: 0.6pt, text(size: size, fill: luma(30), body)))
      let br(x1, y1, x2, y2) = draw.line((x1, y1), (x2, y2), stroke: 0.55pt + luma(35))
      nd(5.2, 9.5, [IP])
      nd(2.2, 8.4, [NP]); nd(7.8, 8.4, [I′])
      nd(2.2, 7.0, [N]); nd(6.4, 7.0, [I]); nd(11.6, 7.0, [S])
      nd(4.8, 5.7, [Cl#super[a]]); nd(8.0, 5.7, [I])
      nd(11.6, 5.7, [NP]); nd(11.6, 4.6, [N])
      br(5.2, 9.3, 2.2, 8.6); br(5.2, 9.3, 7.8, 8.6)
      br(2.2, 8.2, 2.2, 7.2); br(2.2, 6.8, 2.2, 6.15); br(7.8, 8.2, 6.4, 7.2); br(7.8, 8.2, 11.6, 7.2)
      br(6.4, 6.8, 4.8, 5.9); br(6.4, 6.8, 8.0, 5.9)
      br(4.8, 5.5, 4.8, 4.3); br(8.0, 5.5, 8.0, 4.3)
      br(11.6, 5.5, 11.6, 4.8); br(11.6, 4.4, 11.6, 3.95)
      an(2.2, 7.85, [$( (arrow.t "focus") = arrow.b )$]); an(2.2, 7.52, [$( (arrow.t "gf") = arrow.b )$])
      an(7.8, 7.85, [$arrow.t = arrow.b$])
      an(2.2, 6.65, [$arrow.t = arrow.b$]); an(6.4, 6.65, [$arrow.t = arrow.b$]); an(11.6, 6.65, [$arrow.t = arrow.b$])
      an(4.8, 5.35, [$( (arrow.t "obj") = arrow.b )$]); an(8.0, 5.35, [$arrow.t = arrow.b$])
      an(11.6, 5.35, [$( (arrow.t "gf") = arrow.b )$]); an(11.6, 4.30, [$arrow.t = arrow.b$])
      an(2.2, 6.02, [*Marija*], size: 8.5pt); an(2.2, 5.65, [Marija.f.sg], size: 6.7pt)
      an(2.2, 5.26, [$( (arrow.t "pred") = "‘Marija’" )$], size: 6.6pt)
      an(2.2, 4.91, [$( (arrow.t "index gend") = "f" )$], size: 6.6pt)
      an(2.2, 4.56, [$( (arrow.t "index num") = "sg" )$], size: 6.6pt)
      an(4.8, 4.04, [*go*], size: 8.5pt); an(4.8, 3.67, [him.obj.clitic], size: 6.6pt)
      an(4.8, 3.28, [$( ( (arrow.t "pred") = "‘pro’" ) )$], size: 6.5pt)
      an(4.8, 2.93, [$( (arrow.t "index pers") = 3 )$], size: 6.5pt)
      an(4.8, 2.58, [$( (arrow.t "index gend") = "m" )$], size: 6.5pt)
      an(4.8, 2.23, [$( (arrow.t "index num") = "sg" )$], size: 6.5pt)
      an(4.8, 1.88, [$( (arrow.t "concord case") = "acc" )$], size: 6.5pt)
      an(8.0, 4.04, [*celuna*], size: 8.5pt); an(8.0, 3.67, [kiss.pst.3sg], size: 6.6pt)
      an(8.0, 3.28, [$( (arrow.t "pred") = "‘kiss〈subj,obj〉’" )$], size: 6.4pt)
      an(8.0, 2.93, [$( ( (arrow.t "subj pred") = "‘pro’" ) )$], size: 6.4pt)
      an(8.0, 2.58, [$( (arrow.t "subj index pers") = 3 )$], size: 6.4pt)
      an(8.0, 2.23, [$( (arrow.t "subj index num") = "sg" )$], size: 6.4pt)
      an(8.0, 1.88, [$( (arrow.t "subj concord case") = "nom" )$], size: 6.4pt)
      an(8.0, 1.53, [$( (arrow.t "obj concord case") = "acc" )$], size: 6.4pt)
      an(11.6, 3.64, [*Ivan*], size: 8.5pt); an(11.6, 3.27, [Ivan.m.sg], size: 6.7pt)
      an(11.6, 2.88, [$( (arrow.t "pred") = "‘Ivan’" )$], size: 6.6pt)
      an(11.6, 2.53, [$( (arrow.t "index gend") = "m" )$], size: 6.6pt)
      an(11.6, 2.18, [$( (arrow.t "index num") = "sg" )$], size: 6.6pt)
      draw.content((14.3, 5.3), fs(
        ("PRED", "‘kiss〈subj,obj〉’"),
        ("FOCUS", $g$ + h(0.15em) + fs(
          ("PRED", "‘Marija’"),
          ("INDEX", fs(("GEND", "f"), ("NUM", "sg")))
        )),
        ("SUBJ", $g$),
        ("OBJ", fs(("PRED", "‘Ivan’"), ("INDEX", fs(("GEND", "m"), ("NUM", "sg"))), ("CONCORD", fs(("CASE", "acc")))))
      ))
    })
  ]
  #v(-0.15em)
  #align(center)[
    #block(width: 90%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
      #text(size: 7.6pt, fill: luma(70))[#super[a] 宾语附着词也可以表示为一个非投射名词——见 Dalrymple et al. (2019: 188) 及第 2.8 节。]
    ]
  ]
])

#subsec[斯拉夫语整体]

像俄语、乌克兰语、捷克语、波兰语或波斯尼亚/克罗地亚/塞尔维亚语这样名词上健全保留格标记的斯拉夫语，情况与保加利亚语非常相似。保加利亚语和马其顿语通过附着词实现的东西，在语族其余语言中通过格屈折实现。#footnote[一个重要差异是：附着词可以说是在动词上做中心语标记，而格则是在动词的名词论元上做依存标记——见 Jaeger & Gerassimova (2002)、Bresnan et al. (2016: 113–115, 205–207)。] 各名词论元通常贡献的明确格值，可用来唯一确定该论元的句法功能，很像保加利亚语/马其顿语中的附着词（比较图 2 与图 6）。俄语中功能规定的格原则可以表述如下：

#ex(21)[
  [俄语中功能规定的格原则（引自 Bresnan et al. 2016: 70–71, 203–205）]\
  #grid(columns: (auto,), row-gutter: 0.25em,
    [$ (arrow.b "case") = "nom" arrow.r.r (arrow.t "subj") = arrow.b $],
    [$ (arrow.b "case") = "acc" arrow.r.r (arrow.t "obj") = arrow.b $]
  )
]

这些标注说明：如果一个节点的格是主格，它就将充当包含它的构式的主语；反过来，如果一个节点的格是宾格，它就将充当母构式的宾语。自然，对于格的其他功能/意义也需要类似的陈述。这些是独立于 c-结构位置的形态性功能规定手段（而在像英语这样的构型语言中，功能规定需要依赖 c-结构位置）。#footnote[关于俄语格的句法分布（从一般 LFG 视角出发，包括不同的格指派方法：构型、语法/功能、词汇和语义），参 Neidle (1988)、King (1995: 尤其第 8 章) 以及 Bloom (1999)。Przepiórkowski & Patejuk (2011, 2012a,b) 与 Patejuk (2015) 讨论了波兰语。关于英语，见 Hristov (2012, 2013b)。]

在同形现象的情形下，格区别合并且功能指派必然随机进行，或取决于更广的语境、世界知识和/或主语—动词一致，与保加利亚语/马其顿语大体相似。在 (22) 中，两个名词都不区分主格和宾格。

#ex(22)[
  [俄语（引自 Comrie & Corbett 1993: 14）]\
  #gl(([Mat’], [mother.nom/acc]), ([ljubit], [loves]), ([doč’], [daughter.nom/acc]))\
  ‘母亲爱女儿。’
]

尽管 (22) 在句法上像 (17) 一样有歧义，但脱离语境时 SVO 解读可能作为最中性的解读而被偏好（见 Jakobson 1936, Comrie & Corbett 1993: 14, King 1995: 2 注 2, Sussex & Cubberley 2006: 319, 406–407）。在口语中，语调通常会消除歧义，正如 Yanko (2001, 2008) 的开创性专著所指出的。LFG 的并行架构非常适合处理这类句法、形态与韵律之间互动并非简单一一对应的现象。

#subsec[被动式及相关构式]

LFG 不把被动视为一种句法转换，而是视为动词论元结构中的一种词汇操作/交替。论元结构本身是 LFG 架构中的一个独立模块，它映射到形态和句法——题元/语义角色、论元槽位与句法功能之间存在关联，如例 (23) 所示（参第 2.1 节；Kibort 2007；Bresnan et al. 2016: 第 3 章, 76–79；Dalrymple et al. 2019: 340–345；Findlay et al. 2023 [本卷]）。

#ex(23)[
  [波兰语及物动词的论元结构]\
  #align(center)[
    #grid(columns: (auto, auto, auto), column-gutter: 0.8em, row-gutter: 0.12em, align: center,
      [ ], [SUBJ], [OBJ],
      [], [$|$], [$|$],
      [*wylał* ‘spilled〈], [\_\_,\_, []\_〉’],
      [], [$|$], [$|$],
      [], [AGENT], [THEME]
    )
  ]
]

在被动式及某些相关构式中，题元上最高的论元（原本与主语这一句法功能对齐）在论元结构中被抑制或降级，因而无法在句法中与主语功能连接。于是，下一个与此类功能兼容的最高论元被映射/提升为 subj；这与关于被动化作用的一般描写直觉十分吻合。

除了严格意义上的被动式之外，Kibort (2001, 2004, 2006, 2007, 2012) 还讨论了类似的交替，它们表现出论元结构与句法组件之间的不同映射，如下面一对句子所示（参第 1.2.3 节）：

#ex(24)[
  [波兰语（引自 Kibort 2012: 例 14，亦转引自 Dalrymple et al. 2019: 343）]\
  #grid(columns: (1.3em, 1fr), column-gutter: 0.3em, row-gutter: 0.4em, align: (left + top, left + top),
    [a.], [#gl(([Tomek], [Tomek(m)[nom.sg]]), ([wylał], [spilled[3sg.m]]), ([zup-ę], [soup(f)-acc.sg]))\
      ‘Tomek 把汤洒了。’],
    [b.], [#gl(([Zup-a], [soup(f)-nom.sg]), ([wylał-a], [spilled-3sg.f]), ([się], [refl]))\
      ‘汤洒了。’]
  )
]

Kibort (2001, 2007, 2012) 断言，‘洒’ 的及物版本与反身版本基于不同的论元结构，是两个不同的词汇条目，尽管二者在题元上当然都蕴含一个洒出者施事和一个被洒出的受事/客体。及物版本有一个指派到主语角色的施事（Tomek）和一个实现为宾语的受事/客体（汤），如上文 (23) 所示。相反，反身 ‘洒’ 没有可以与施事关联的核心论元位置（因为它表达的是影响受事/客体的事件，而不指明原因），所以唯一的受事/客体论元被映射到主语角色：

#ex(25)[
  [波兰语中的反使役（基于 Kibort 2001: 例 43；Kibort 2012: 例 16）]\
  #align(center)[
    #grid(columns: (auto, auto, auto), column-gutter: 0.8em, row-gutter: 0.12em, align: center,
      [ ], [ ], [SUBJ],
      [ ], [ ], [$|$],
      [‘spilled 〈], [], [\_\_〉],
      [], [], [$|$],
      [AGENT], [], [THEME]
    )
  ]
]

如果施事被提及，它会作为次宾语/旁格宾语（一个非意愿性的人类参与者，或者也许是受损者）或作为可选附加语出现——前一种情形意味着降级，后一种情形意味着施事论元的抑制。尽管 Patejuk & Przepiórkowski (2015) 提出的形式方案有所不同，他们也同样指出，反身词 się 在这里并不是一个名副其实的反身代词，而只是表明动词已被去及物化（参 Schenker 1985；同样的观点也见早期关于保加利亚语的开创性生成语法论文 Walter 1963a,b，关于后者见 Venkova 2017，以及传统/转换语法的描写，例如 Bojadžiev et al. 1999: 604）。Kibort (2012) 把这类“反使役”操作称为词汇去及物化算子；据她之见，它们从配价框架中删除第一个核心论元（尽管并不抹去相应的语义参与者）。

Kibort (2007, 2012) 主张，严格意义上的被动式与这类反身反使役构式不同：它并不抑制/删除施事论元（从而只是把它降格为句法中的潜在附加语角色），而只改变施事的论元结构规定，使它连接到非主语的句法功能，例如旁格论元（不过这样一来就应当规定这类论元是可选的）。

与英语不同，在波兰语及斯拉夫语其他地方，甚至不及物动词也可以被动化，产生非人称构式（见 Kibort 2001, 2012）。对这类不及物非人称句也可以有基本相同的分析：主动句中的施事主语在论元规定上发生变化，以致在被动式中被迫映射到旁格（如果它出现的话）。结果，像 (26) 中的 palić 这样的被动化不及物动词的唯一（可选）论元并不实现为 subj，小句真正无主语——这就把我们带到下一节的主题。#footnote[或者，如果采纳被动化的抑制说而非降级说，也可以说施事可能以附加语而非旁格论元的身份浮现。这些施事的准确地位仍未确定，抑制与降级之间的微妙区别也未确定。更多细节（包括 LFG 词汇映射理论的总体原则和记法技术细节）见 Kibort (2001, 2007) 与 Findlay et al. 2023 [本卷]。Kibort (2012) 与 Patejuk & Przepiórkowski (2014a) 结合提升讨论了被动化，后者把助动词视为一个提升性主要谓词，以词汇动词的被动/结果态分词作为其补足语。]

#ex(26)[
  [波兰语（引自 Kibort 2006: 例 55；亦转引自 Dalrymple et al. 2019: 344）]\
  #gl(([Wchodzi-sz], [come.in-2sg]), ([i], [and]), ([czuje-sz,], [smell-2sg]), ([że], [that]), ([był-o], [was-3sg.n]), ([palon-e.], [smoke.ptcp-n.sg]))\
  ‘你进来，能闻到（这里）有人抽过烟。’
]

Kibort 对各种可能接口之间细致区分的划界，等于提出：像被动式这样的保义/形态句法操作只干扰论元到功能的映射，而其他改变意义的形态词汇和形态语义过程（例如反使役）还额外影响谓词的词汇和/或语义表征层级。这些源于 LFG 模块性的有趣预测，有助于更深入地描写斯拉夫语论元交替的性质；Kibort 的著作还讨论了更多交替。

#subsec[Pro-drop、无主句与非人称构式]

许多语言学理论都包含一项规定：所有谓词都必须有主语。这在 LFG 中称为主语条件（Subject Condition），在关系语法中称为最终 1 律（Final 1 Law），在 Chomsky (1981) 的生成框架中称为扩展投射原则（Extended Projection Principle）（见 Bresnan 2001: 311, Kibort 2001, Dalrymple et al. 2019: 21）。在 pro-drop 小句中，主语只是被省略了，但可以根据动词的一致形态恢复。如第 1.2.4 节所述，pro-drop 是斯拉夫语中广泛存在的现象。在句法功能由位置定义并与短语结构构型相等同的理论中，pro-drop 通常被视为一种短语结构操作——要么是代词的转换删除，要么是许可一个音系上空的成分在树图中表示代词论元。相比之下，在 LFG 的语法设计中，pro-drop 涉及中心语对代词论元的功能规定——在我们的情形中，小句的动词中心语为其主语论元规定代词性值，如 (16) 所示，这意味着短语结构中（可能）没有显性主语代词（见 Kibort 2006, Bresnan et al. 2016: 154 注 4, Toivonen 2023 [本卷]）。尽管如此，带 pro-drop 的句子仍有（隐性）主语，它在 LFG 更抽象的 f-结构中得到表征，如图 4 所示。因此，pro-drop 并不违反主语条件。#footnote[King (1997) 还展示了如何给为主语规定 PRO 值的动词词汇条目进一步标注此类省略成分典型的 TOPIC 话语地位。]

尽管主语条件在英语和许多其他语言中成立，但有人论证某些语言确实允许真正的无主句。Kibort (2006, 2012) 讨论了据她称真正无主语的波兰语构式。它们包括一小类固有非人称谓词（如下面 (27)），或经过被动化的不及物谓词（如上文 (26)）（参 Dalrymple et al. 2019: 22）。

#ex(27)[
  [波兰语（引自 Kibort 2006；亦转引自 Dalrymple et al. 2019: 22）]\
  #grid(columns: 3, column-gutter: 0.5em, align: left,
    gl(([Słychać], [hear]), ([ją], [her.acc])), [/], gl(([jakieś], [some.n.acc]), ([mruczenie], [murmuring.n.acc])))\
  ‘能听到她/某种低语。’
]

在形式上，(27) 中的动词与不定式相同，因此这个非限定形式没有一致形态，不能说它引进了主语特征（如 pro-drop 那样）。斯拉夫语的传统描写语法早已认识到，这类小句无法重构出主语。如 Kibort (2006: §4.1) 所指出的，这些缺陷动词甚至没有一个可以参与句法控制或反身约束的“隐性”主语。第 1.2.4 节中谓语带默认第三人称单数（中性）一致的非人称小句，传统上也被视为真正无主语的，即不能有显性主语的小句；因此，面对这些斯拉夫语材料，主语条件可能并非普遍成立。#footnote[然而，Kibort (2006) 把波兰语的天气构式以及涉及不利条件或生理/心理状态的按非人称处理的构式视为主语省略/pro-drop 的特殊实例，这与认为它们缺少主语的传统观点相反。读者可在 Kibort (2006) 中找到对无主语现象更细致的分类。在另一条研究脉络中，带有非主格论元的动词（如俄语 menja tošnit ‘我觉得恶心’）有时被分析为具有“非典型主语”，不过这同样有争议。“否定构式中的属格主语”的地位也是如此（见 Timberlake 1993: 868 及以下，附参考文献）。]

#subsec[系词构式]

英语和许多其他语言（包括斯拉夫语族成员）在系词小句中要求出现系词/联系动词。另一方面，俄语著名地拥有无显性系词的系词构式，如第 1.2.6 节所指出的，并在 (28) 中举例说明。俄语无动词小句的 c-结构可以表示如图 7，含一个无中心语的 IP（Dalrymple et al. 2019: 191；参第 2.4.2 节和第 3.1 节关于 LFG 中无中心语现象的讨论）。

#ex(28)[
  [俄语（引自 Dalrymple et al. 2004: 192）]\
  #gl(([On], [He]), ([student], [student]))\
  ‘他是学生。’
]

在这样的构式中，究竟什么贡献了小句的主要语义 pred 并不一目了然，而要使 f-结构完整且连贯，这个 pred 是必需的（见下文第 3.1 节；比较由 pro-drop 引起的类似问题）。按照一种分析，小句的主要 pred 由谓语性名词贡献；按照另一种分析，主要谓词 pred 由一条特殊的短语结构规则或短语结构构型贡献。对无动词小句和带显性联系动词的构式都提出了这些相互竞争的分析（Dalrymple et al. 2004, Nordlinger & Sadler 2007: 141–142, Dalrymple et al. 2019: 189 及以下）。#footnote[对于显性系词的情形，围绕该构式的争论在于系词是提供语义 pred 值，还是只提供时态、体、语气、数和人称特征。Patejuk & Przepiórkowski (2014a) 在分析波兰语被动构式中的 be 时也突出了类似问题。]

尤其是在没有动词时，可以论证小句的主要 pred 值由谓语性名词成分贡献，随后它会像普通动词一样选择论元。按照这种所谓的单层观（single-tier view），谓语性名词是小句的句法中心语；因此它的 f-结构将与整个小句的 f-结构相同，并由它贡献小句的 pred 值，如图 8 所示。因此，必须为名词 student 存在一个贡献小句主要 pred 值并选择主语的词汇条目，即 (↑pred) = ‘student〈subj〉’，同时为同一名词形式存在一个“正常”词汇条目，不要求主语（用于像 ‘He met a student’ 这样主语要求由动词施加的小句）。

相比之下，在所谓的双层观（double-tier approach）下，两个非动词成分都是论元（一个主语和一个谓语补足语/predlink）。选择这些论元的主要 pred 可以由显性系词或短语结构提供（在无动词小句的情形中）。这类分析可能依赖空节点规则或构型的构式属性来许可所需的 pred 值。重要的是，LFG 的规则标注可以在 f-结构中引入 pred 值，但通常不会在成分结构中产生任何空节点（其他理论可能会这样做）。由这种方法产生的一种可能 f-结构见图 9。

#figblock(7, [俄语中的无动词系词小句], [
  #align(center)[
    #ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 1.15, (
      [IP],
      ([NP], [On #linebreak() #text(size: 7.2pt)[he]]),
      ([I′], ([NP], [student #linebreak() #text(size: 7.2pt)[student]]))
    )))
  ]
])

#figblock(8, [On student 的单层分析（基于 Dalrymple et al. 2004: 192, Nordlinger & Sadler 2007: 141–142 以及 Dalrymple et al. 2019: 194）], [
  #align(center)[
    #fs(
      ("PRED", "‘student〈subj〉’"),
      ("SUBJ", fs(("PRED", "‘pro’"), ("INDEX", fs(("PERS", "3"), ("GEND", "m"), ("NUM", "sg")))))
    )
  ]
])

#figblock(9, [On student 的双层分析（基于 Dalrymple et al. 2004: 193, Nordlinger & Sadler 2007: 141–142 以及 Dalrymple et al. 2019: 194–195）], [
  #align(center)[
    #fs(
      ("PRED", "‘be〈subj,predlink〉’"),
      ("SUBJ", fs(("PRED", "‘pro’"), ("INDEX", fs(("PERS", "3"), ("GEND", "m"), ("NUM", "sg"))))),
      ("PREDLINK", fs(("PRED", "‘student’")))
    )
  ]
])

本着 LFG 的精神，有主张认为系词的出现与否只是表层 c-结构的变异，两类构式的“底层” f-结构应当相同；尤其考虑到两种构式可以共存于同一语言中，系词的出现或省略与包括时态在内的多种因素相关。#footnote[在俄语中，系词在现在时为阴性，但在过去时和将来时必须显性出现（Dalrymple et al. 2004: 191–192）。传统上这被用作支持现在时零系词的论据，但也可以论证系词句与无系词句之间存在结构差异。乌克兰语现在时允许零系词或显性系词。见第 1.2.6 节，以及 Patejuk & Przepiórkowski (2014a, 2018)，他们讨论了波兰语——另一种系词可选的斯拉夫语——中的某些系词构式；参 Dalrymple et al. (2019: 195–197)。] 双层观似乎在 LFG 文献中获得了更广泛的接受，尽管关于是否应当寻求统一方案以及若则选择哪一种的争论仍在继续。

#subsec[附着词与附着词位置]

在较晚近的 LFG 文献中，附着词被视为不投射自身短语的非投射词（按 X 阶图式）（见 Jaeger & Gerassimova 2002, Bresnan et al. 2016: 116–117；参图 6）。这种处理承认了它们介于独立词与黏着词缀之间的中间地位，主要关注附着词在 c-结构中的行为；c-结构行为还受到语言特有短语结构规则的调节，例如我们在 (15) 中看到的保加利亚语规则。其他现象则通过词汇条目与 f-结构的接口来建模。

涉及附着词的一个重要过程是附着词重叠/复指（clitic doubling/reduplication）。有些斯拉夫语允许它，另一些则不允许。例如，波斯尼亚/克罗地亚/塞尔维亚语就不允许——在这个南斯拉夫变体中，附着代词和完整代词不能用于同一句子。在基于约束的词汇主义框架 LFG 中，附着词重叠的不合语法性可以通过给两类代词（附着词和完整词）都赋予如下形式的语义形式（作为词汇条目的一部分）来说明：

#ex(29)[
  #box[$(arrow.t "pred") = "‘pro’"$]
]

如果完整代词和同指的附着词同时出现在同一小句中，就会因为同一个 f-结构对象的语义形式被多次规定而发生冲突，产生不合式、不一致的 f-结构（参第 3.1 节）。

相比之下，前面几节已经表明，在巴尔干地区使用的其他斯拉夫语中也发现了附着词重叠，包括保加利亚语和马其顿语，二者都是巴尔干语言联盟/语言区域（Balkan Sprachbund/Linguistic Area）的核心成员（见 Jaeger & Gerassimova 2002；关于西班牙语参 Alsina 2023 [本卷]）。LFG 通过让允许附着词重叠的语言中附着词的 pred 值变为可选来建模这一类型学参数。于是，只有当附着词是唯一的宾语时，它才贡献语义值；如果它复指一个完整 NP（包括非附着代词），由于 pred 可选，附着词不贡献自己的语义值，也就不会产生冲突（见上文 (19) 的条目和图 6，以及 Franks & King 2000, Dalrymple 2001: 105–106, Bresnan et al. 2016: 357–358, 440, Dalrymple et al. 2019: 130–131, 152–153）。#footnote[在允许附着词重叠的变体中，附着代词似乎正在经历重新分析，成为与其复指成分的形态句法特征相匹配的一致标记。进一步讨论见 Bresnan et al. (2016: 第 8 章) 与 Toivonen 2023 [本卷]，包括从一个阶段到下一阶段的历时发展，例如从强制语义 pred > 可选语义 pred > 无语义 pred（如一致词缀）的漂白，以及与 pro-drop、代词并入和一致词缀语法化的联系。]

当一个小句中出现多个附着词时，它们组成所谓的附着词丛（clitic cluster）。调节该附着词丛内部顺序以及附着词丛在小句中位置的规则也可能非常严格和复杂（见 Franks & King 2000: 234 及以下, Jaeger & Gerassimova 2002: 201, Bögel et al. 2010；参第 1.2.5 节）。

#subsec[否定与否定一致]

俄语否定词 ne 在第 2.4.1 节中被描述为前附着词，不过对于它在斯拉夫语其他地方的一些同源词以及俄语本身，这一地位一直有争议。LFG 文献中有论证认为，与捷克语一样，波兰语中对应的否定词实际上是一个前缀而非附着词，尽管在波兰语中该否定词写作独立的词，而捷克语正字法早已承认其黏着地位（见 Patejuk & Przepiórkowski 2014a, Przepiórkowski & Patejuk 2015；关于俄语的类似观点参 King 1995）。无论其地位是附着词还是前缀，斯拉夫语中的否定项都可以许可诸如否定属格和否定一致这样的形态句法现象，二者在前面的论述中都已出现（第 1.2.1、1.2.6、2.3、2.4.1 节）。#footnote[捷克语和索布语中否定标记的词缀地位在《世界语言结构地图集》（Dryer 2013）中得到承认，但波兰语 nie 的类似地位在那里被否认（参 Przepiórkowski & Patejuk 2015: 329, 注 10）。重要的是，关于波兰语标记也是词缀的主张只涉及动词否定。当同一形式 nie 否定一个特定的小句成分时，它并不是黏着语素，因为它可以与它所否定的成分分离，并且可以辖域覆盖并列结构等特征。此外，波兰语的成分否定不触发否定属格，也不在否定一致中许可其他否定词。]

按照否定一致的要求，带否定意义的否定词需要与动词否定共现。确实，斯拉夫语中有一些词只允许出现在相关辖域内有否定的地方。这类词被称为 n-词（n-words）或否定极性词，包括 (30) 中的波兰语 nikt ‘没有人’，以及 (5) 中波斯尼亚/克罗地亚/塞尔维亚语的相应词，等等（见 Patejuk & Przepiórkowski 2014a: §4.3.1）。这使斯拉夫语有别于标准现代英语，后者在规范上禁止这种多重否定（尽管在方言中仍很常见）。

#ex(30)[
  [波兰语（引自 Patejuk & Przepiórkowski 2014a: 例 22）]\
  #gl(([Nikt], [nobody.nom]), ([\*(nie)], [neg]), ([odszedł], [left]), ([głodny.], [hungry]))\
  ‘没有人饿着肚子离开。’
]

尽管 n-词本身在语法上是否定的，并且当然带有否定意义（例如表示 ‘没有人’ 的词即使单独说出也可以给问题一个否定回答），但当它们落在句子否定的辖域内时，并不贡献额外的否定。这基本上就是所谓否定一致的性质，一种类似于一致的現象，其中特征出于纯粹句法上的理由而需要匹配。#footnote[注意这里使用的是 concord 一词的另一种用法，与第 2.2 节讨论的 concord 特征束不同，尽管这两个概念都与更一般的一致观念有关。]

否定属格与否定一致也可以在从句嵌入的语境中运作（例如带所谓开放/不定式补足语小句，没有单独主语），不过嵌入项有时并不必然受影响，某些嵌入类型还会阻止否定敏感现象（例如带自身主语、对母句否定不敏感的限定完整/封闭/句子补足语）。正是在这里，LFG 对前一种（不定式）补足语用 xcomp、对后一种（限定）小句补足语用 comp 的区分，非常有助于区分这些自然类（见 Przepiórkowski 2000 与 Patejuk & Przepiórkowski 2014b）。一如 LFG 及相关理论的通常做法，极性（polarity）与否定属格、否定一致等极性敏感现象之间的互动是通过约束来建模的（见 Bond 2023 [本卷]）。这些限制在 f-结构设置中也有自然的表达。关于波兰语否定的进一步问题由 Przepiórkowski & Patejuk (2015) 讨论，他们为两种主要否定类型提出了不同的 f-结构表征：成分否定与事件性否定（又称谓词/句子否定）。在属性—值矩阵中，否定可以作为附加语特征引入，也可以作为二值的 neg 或 polarity 特征引入。附加可以方便地通过在附加语集合中设置多个否定元素来表示多重否定。

#subsec[远距离分配性]

远距离分配性（distance distributivity）见于英语句子 I gave the boys two apples each：each 附着在表示被分配数量的 NP（the apples）上，并到句子的其他地方寻找分配对象，这里是一组男孩。在斯拉夫语中，Przepiórkowski (2013, 2014, 2015) 以及 Przepiórkowski & Patejuk (2013) 针对波兰语讨论了远距离分配性。Przepiórkowski & Patejuk (2013) 主张，波兰语有许多表达远距离分配性的功能词，它们共享形式与语义贡献，但句法行为不同，即同一形式 po ‘每个’ 被实例化为不同的词项。虽然 po 乍看起来似乎是单一词项，但实际上可以归类为介词（支配严格介词性的处所格），也可以归类为与多种格兼容、因而对格要求透明的数词算子（adnumeral operator）。为了说明这种不一致的行为，Przepiórkowski & Patejuk 借助 LFG 的模板机制（一个主条目内包含子条目的复杂模板）和限制（restriction）机制，以及借自 HPSG 的弱中心语（weak head）概念。#footnote[弱中心语从其补足语继承形态句法属性，例如当 po 看起来对格要求透明、它所引导短语的格值由补足语决定时。] 这一问题在 Przepiórkowski (2013, 2014, 2015) 的著作中得到进一步探讨，他还额外使用了 Glue 语义（见 Asudeh 2023 [本卷]）。#footnote[关于用生成语言学框架对斯拉夫语中分配性 po 的比较，见 Franks (1995: §5.2.1)；参 Berger et al. (2009: 第 32 章) 以及 Sussex & Cubberley (2006: 467–468)，他们甚至提出 po 可能是一个前缀。]

#subsec[并列]

并列与 concord、index 特征的互动已在第 2.2 节讨论过，因此本节专门讨论并列结构分析中其他有问题的领域（关于更完整的论述参 Patejuk 2023 [本卷]）。Przepiórkowski & Patejuk (2012a)、Patejuk & Przepiórkowski (2012, 2014b, 2017: 338–339) 以及 Patejuk (2015) 讨论了波兰语中异类范畴的并列，这里是一个 NP 和一个小句，二者都充当同一谓词的论元（一个是 obj，另一个是 comp），具有相同的语义解读：

#ex(31)[
  [波兰语（引自 Patejuk & Przepiórkowski 2017: 338）]\
  #gl(([Lisa], [Lisa.nom]), ([chciała], [wanted]), ([książkę], [book.acc]), ([i], [and]), ([żeby], [that]), ([ktoś], [somebody.nom]), ([ją], [she.acc]), ([przytulił.], [hug]))\
  ‘Lisa 想要一本书，还想要有人抱抱她。’
]

其他异类并列策略可能涉及一个支配谓词（甚至不同中心语）带不同格和/或不同语法功能的并列名词论元。所有这些可能性都通过比如规定 (31) 中表示 ‘想要’ 的动词要求一个带格的宾格 NP 宾语或一个 that-小句来保证。此类情形中最大的挑战大概在于：确保不同备选方案能够在同一句子中同时实现（而不只是在不同场合实现），以及决定如何标注整个并列短语的功能。#footnote[进一步见 Patejuk & Przepiórkowski (2012)、Przepiórkowski & Patejuk (2012a)、Dalrymple et al. (2019: 225–230, 617 及以下, 650–651)，其中提到俄语和克罗地亚语中存在类似构式。Patejuk (2015: 54–55, 68 及以下) 除了嵌入问题外，还讨论了同时实现与标注问题。]

相反的情形涉及两个并列中心语对同一个共享依存成分施加不同限制。在同形现象的情形中，这些要求可以由单一成分同时满足，如 (32) 所示。

#ex(32)[
  [波兰语（引自 Dyła 1984: 例 2）]\
  #gl(([Kogo], [who.acc/gen]), ([Janek], [Janek]), ([lubi], [likes]), ([a], [and]), ([Jerzy], [Jerzy]), ([nienawidzi?], [hates]))\
  ‘Janek 喜欢谁而 Jerzy 恨谁？’
]

动词形式 lubi 要求其宾语带宾格，而 nienawidzi 要求带属格标记的宾语——kogo 在二者之间是同形的/不确定的，可以同时满足两项要求。因此，Dalrymple & Kaplan (2000) 为这一同形形式提出了集值（set-valued）的 case 属性，如 (33) 所示；Patejuk & Przepiórkowski (2014b) 与 Patejuk (2015: 41 及以下) 则细化了原提案。

#block(breakable: false)[
#ex(33)[
  [波兰语 kogo 的部分词汇条目]\
  #grid(columns: (auto, auto), column-gutter: 0.8em, row-gutter: 0.15em, align: (left + top, left + top),
    [*kogo*], [#box[$"Pron"$]],
    [], [#grid(columns: (auto,), row-gutter: 0.16em, align: left,
      [$(arrow.t "pred") = "‘who’"$],
      [$(arrow.t "case") = { "acc", "gen" }$]
    )]
  )
]
]

#subsec[照应控制]

在强制性照应控制构式中，主/母小句的一个论元与从属补足语小句中所谓被控制的论元之间应当同指（见 Dalrymple et al. 2019: 561 及以下）。两个论元的同指在 LFG 中通过在 f-结构上共标（coindex）来表示（见 Rákosi 2023 [本卷], Kaplan 2023 [本卷], Vincent 2023 [本卷]）。关于塞尔维亚/克罗地亚语强制性照应控制的早期工作由 Zec (1987) 完成，而 Neidle (1982) 涵盖俄语控制（关于保加利亚语参 Bojadžiev et al. 1999: 607–610，他们依赖不同类型的空 “pro”）。波兰语控制由 Patejuk & Przepiórkowski (2018) 讨论。在 (34) 中，与格体验者充当方括号中不定式小句未表达主语的控制器：作者既被视为体验到困难的人，也被视为得到详细细节的人。#footnote[参第 2.5 节在波兰语被动语境中对提升的讨论，其中提升在 LFG 中被视为“功能性”（相对于照应性）控制。正如一位匿名审稿人所指出的，除上述被动的分析以及可能像 ‘开始’ 这样的动词之外，斯拉夫语中还没有无争议的功能控制/提升例子，尽管后者尚未在 LFG 中讨论过。]

#ex(34)[
  [波兰语（引自 Patejuk & Przepiórkowski 2018: 316）]\
  #gl(([Oczywiście], [obviously]), ([autorowi], [author.dat]), ([najtrudniej], [difficult.adv.superl]), ([był-o], [was-3sg.n]), ([uzyskać], [get.inf]), ([szczegóły], [details.acc]))\
  ‘显然，对作者来说，最难的是获得这些细节。’
]

// ==================== 第 3 节 ====================
#sec[其他框架背景下的 LFG 分析]

前面各节通过 LFG 的视角综述了广泛的语法现象，例证来自若干在类型学上并不总是等同的斯拉夫语。Bresnan et al. (2016: xi) 把 LFG 描述为“一种语法理论，拥有强大、灵活且在数学上定义良好的语法形式系统，专为类型学多样的语言而设计”。在 LFG 的语法观中，小句的表层形式与组织因语言而异。这反映在 c-结构中，c-结构不声称具有普遍性。范畴、成分类型及其表层排列都必须在逐个语言的基础上得到论证（参第 2.4.1 节的论证）。然而，小句的底层功能构成则被视为跨语言上更为一致，这体现在 LFG 更抽象的 f-结构中（参第 2.7 节的结语）。即使是保加利亚语和俄语这样的近亲，也被表明具有类型学上不同的小句结构，尽管二者都根据话语中的信息包装来组织小句（第 2.4 节）。

此外，LFG 采用基于约束的并行对应架构。与转换理论不同，LFG 不使用序列派生，也不设定作为句法操作输入的“深层”结构。LFG 与 HPSG 等理论共享这些原则（见 Przepiórkowski 2023 [本卷]；参 Berger et al. 2009 中的相关章节）。事实上，二者有大量共同基础并相互借鉴，许多观念借自 HPSG，最显著的是 Wechsler & Zlatić 关于波斯尼亚/克罗地亚/塞尔维亚语一致特征的基于 HPSG 的提案（第 2.2 节），或者 Przepiórkowski 与 Patejuk 关于波兰语的一般化——最初受 HPSG 启发或以 HPSG 术语表述，并已在上文多次引用。同样值得单独提及的是 Borsley & Przepiórkowski (1999) 主编的关于 HPSG 中斯拉夫语的论文集，它推动了一些开创性观念；或针对个别语言的 HPSG 工作，例如 Osenova (2001)、Venkova (2006) 以及 Osenova & Simov (2007) 对保加利亚语的分析等，不一而足。虽然 HPSG 与 LFG 分析高度兼容，且往往容易从一种形式系统转换为另一种，但 LFG 有一些设计特征使其在其他理论（尤其是占主导地位的转换理论）中脱颖而出。下文结合本章呈现的斯拉夫语材料简要概述这些特征。

#subsec[c-结构中心语的可选性以及无移位或其他转换]

c-结构中心语的可选性是 LFG 的一个独特属性（见 Lovestrand & Lowe 2017, Lowe & Lovestrand 2020），与之相伴的是没有移位操作，这一点 LFG 与其他非转换语法进路共享。在关于斯拉夫语短语结构的讨论中（第 2.4 节）已经显现，俄语及语族其他成员中的限定/带时态动词出现在 I 槽位，而 VP 可能不含 V 中心语。在 LFG 理论中，这样的例子无需特殊处理，也不认为动词“移动”到了它出现的 c-结构位置（参 Sells 2023 [本卷]）。由于具有限定形态，带时态的动词在 LFG 中直接假定为 I 范畴，而在转换框架中它需要从 V 旅行到 I 以接受或核查这些形态特征。

LFG 的总原则预测了这种非转换构型的可能性与合式性。第一，俄语限定动词被指派到短语结构范畴 I，因此它们出现在 I 而不是 VP 之内。有两个主要/实义/词汇动词（一个在 I，另一个在 VP）是不允许的，因为每个动词都会向 f-结构贡献一个 pred 值，而 LFG 的一致性条件不允许 f-结构具有两个不同语义形式作值的 pred 特征（参第 2.8 节对附着词重叠的分析）。第二，该理论排除完全没有动词的句子，因为那样主要 f-结构就没有 pred，违反连贯性条件（不过请比较关于无动词小句的讨论）。因此，必须恰好出现一个动词，并且它必须位于与其成分结构范畴相符的 c-结构位置。#footnote[见 King (1995: 第 10 章)，她还提供了不诉诸移位来分析俄语疑问句的方案；以及 Dalrymple (2001: 79, 104–106)、Dalrymple et al. (2019: 129–130)；关于保加利亚语语序、补足语化和 wh-构式的转换分析，参 Rudin (1985)。]

与流行的转换进路相比，非转换的 LFG 观点在处理类型学多样性上在经验上更具吸引力也更直观。非转换理论避免了这样一种有偏见的假定：语序和短语结构大不同于英语的语言（包括斯拉夫语族）实际上以一个可疑地类似英语的深层/底层结构开始，然后经历各种转换以获得所需的“错位”效果（见 Bresnan et al. 2016: 6 及以下；参 Rudin 1985，她在对保加利亚语语序的转换处理中假定“非构型基础”）。现代转换分析如今使用高度抽象的底层结构，尽管历史上源自英语模式，但即使在英语本身也需要大量派生才能产生句子的表层形式。然而，仍然受英语影响的是这样一个一般观念：(a) 成分结构是句法表征的主要层级，大多数语法现象都可以在其中建模；(b) 成分结构位置与特定的语法功能严格关联。相比之下，LFG 对斯拉夫语更适用，因为它的模块性给予关系句法（f-结构）、格形态等更多突出地位。#footnote[这一点由一位匿名审稿人提醒我注意，他补充说，在 Chomsky 之前，斯拉夫本土语言学传统（例如在俄国，或在布拉格学派结构主义中）中并不真正存在成分结构概念，这并非偶然：传统上使用的是一种非形式化的依存语法，而在结构主义时代则是各种基于依存的框架（Tesnière 的进路或 Mel’čuk 的意义—文本理论）。] LFG 仍然可以同样利落地捕捉成分结构现象，包括“约束”现象，如俄语 svoj ‘自己的’ 所例示的，或俄语中 VP 内部的不对称（参 Bailyn 2011: 140–151）。

#subsec[模块性（并行架构）]

第 2 节已经表明，LFG 的模块化并行架构非常适合处理斯拉夫语中的各种语法现象，尤其是灵活语序与话语信息流之间的相互依赖。诉诸 c-结构、f-结构、i-结构以及语义之间的互动，比仅仅依赖句法更令人满意，因为单靠句法不足以捕捉所有相关概括。语法功能与话语功能对成分结构的独立性，加上不同模块之间受约束的接口，旨在为不按位置编码语法功能的语言（如斯拉夫语族）提供良好适配。

根据这些洞见，第 2 节讨论的波兰语和俄语主格、宾格指派与语法功能相联，独立于承担该功能的论元的短语结构位置。然而，在 GB 或最简方案这样的理论中，功能按位置定义，因此“结构”格只能在某些 c-结构构型中赋予，然后相关成分再被重新排列以获得所需的“表层”语序。此类由理论动机产生的复杂化在 LFG 中并不出现。

LFG 通过接口实现的模块性作出相当有趣的经验预测的另一个领域是论元交替：其中一些可能影响论元结构与句法功能之间的对应，另一些还可能额外干扰事件的语义表征（第 2.5 节）。

此外，正如一位匿名审稿人所提到的，LFG 不仅不同于转换语法，也不同于把语言视为多层级等级体系的结构主义进路（这种观点也隐含在许多普通/描写语言学工作中）。在 LFG 中，各层级是并行的，这使得对它们之间互动的看法自然得多。

#subsec[离心 S]

最后，使用离心 S 节点（或等价物）——本质上是一个不遵循 X 阶图式的字符串——在捕捉斯拉夫语句法的灵活性方面也证明是便利的，类似于它如何确保了对其他非构型语言更好的描写（见本卷其他部分，以及 Bresnan et al. 2016: 112–116）。第 2.4 节曾提到，实际上有若干相互竞争但底层相似的提案——S、平坦 VP 或平坦 IP 都曾被提出用于斯拉夫语，包括俄语、保加利亚语和波兰语。LFG 接受所有这些方案，因为它不通过不惜一切代价要求严格二叉分支或 X 阶理论模板来约束句法结构规则（不过见 Bresnan et al. 2016: 第 6 章, Lovestrand & Lowe 2017）。无论研究者采纳哪种方案，都会带来更精确建模的理想结果——允许成分排列所需的表层自由度，而无需从经验上可能难以证成的深层结构进行错位转换。

#sec[结论]

贯穿本章，我的目标是凸显 LFG 对以富有理论启发性的方式理解和描写斯拉夫语的贡献，同时指出斯拉夫语材料如何反过来促成对 LFG 形式装置的调整与更新，例如扩充一致属性的集合。本章表明，LFG 的类型学灵活性非常适合斯拉夫语材料，并增进了我们对它的理解，尤其是在“自由”语序与信息结构、一致、格指派与否定现象之间的互动，动词论元结构的交替，以及 pro-drop 和无动词小句等过程之间。另一方面，斯拉夫语材料也对 LFG 的设计和原则提出了一些挑战，尤其是真正无主句的存在，这可能要求修改或放弃主语条件。许多争论仍在继续，并且很可能将进一步揭示实际语言材料的性质以及探索它的最佳理论工具。毫无疑问，为了更全面地覆盖斯拉夫语语法，仍有许多工作有待完成。

#sec[致谢]

本章写作过程中，Mary Dalrymple、Jan Fellerer、Steven Kaye、Mira Kovatcheva、Catherine Mary MacRobert、Adam Przepiórkowski、Andrew Spencer、Christo Stamenov、Tzvetomira Venkova 以及三位匿名审稿人给了我鼓励、帮助和反馈，谨致谢忱。

#refhead()

#refitem[Alsina, Alex. 2023. LFG and Romance languages. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 1533–1596. Berlin: Language Science Press. DOI: 10.5281/zenodo.10186016.]
#refitem[Alsina, Alex & Boban Arsenijević. 2012a. Hierarchies and competing generalizations in Serbo-Croatian hybrid agreement. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’12 conference, 6–22. Stanford: CSLI Publications.]
#refitem[Alsina, Alex & Boban Arsenijević. 2012b. The two faces of agreement. Language 88(2). 369–379. DOI: 10.1353/lan.2012.0039.]
#refitem[Alsina, Alex & Boban Arsenijević. 2012c. There is no third face of agreement. Language 88(2). 388–389. DOI: 10.1353/lan.2012.0047.]
#refitem[Asudeh, Ash. 2023. Glue semantics. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 651–697. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185964.]
#refitem[Baerman, Matthew, Dunstan Brown & Greville G. Corbett. 2015. The syntax-morphology interface: A study of syncretism. Cambridge, UK: Cambridge University Press.]
#refitem[Bailyn, John Frederick. 2011. The syntax of Russian. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511984686.]
#refitem[Belyaev, Oleg. 2023a. Core concepts of LFG. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 23–96. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185936.]
#refitem[Belyaev, Oleg. 2023b. Introduction to LFG. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 3–22. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185934.]
#refitem[Belyaev, Oleg, Mary Dalrymple & John J. Lowe. 2015. Number mismatches in coordination. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’15 conference, 26–46. Stanford: CSLI Publications.]
#refitem[Berger, Tilman, Karl Gutschmidt, Sebastian Kempgen & Peter Kosta (eds.). 2009. Die slavischen Sprachen: Ein internationales Handbuch zu ihrer Geschichte, ihrer Struktur und ihrer Erforschung [The Slavic languages: An international handbook of their history, their structure and their investigation], vol. 1. Berlin: De Gruyter.]
#refitem[Bloom, Douglas B. 1999. Case syncretism and word order freezing in the Russian language. Stanford: Stanford University. (MA thesis).]
#refitem[Bögel, Tina. 2023. Prosody and its interfaces. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 779–821. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185970.]
#refitem[Bögel, Tina, Miriam Butt, Ronald M. Kaplan, Tracy Holloway King & John T. III Maxwell. 2010. Second position and the prosody-syntax interface. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’10 conference, 106–126. Stanford: CSLI Publications. http://csli-publications.stanford.edu/LFG/15/papers/lfg10boegeletal.pdf.]
#refitem[Bojadžiev, Todor, Ivan Kucarov & Jordan Penčev. 1999. Săvremenen bălgarski ezik: fonetika, leksikologija, slovoobrazuvane, morfologija, sintaksis [Modern Bulgarian: Phonetics, lexicology, word-formation, morphology, syntax]. Sofija: IK Petăr Beron.]
#refitem[Bond, Oliver. 2023. Negation. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 483–522. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185956.]
#refitem[Borsley, Robert D. & Adam Przepiórkowski (eds.). 1999. Slavic in Head-Driven Phrase Structure Grammar (Studies in Constraint-Based Lexicalism). Stanford: CSLI Publications.]
#refitem[Bresnan, Joan. 2001. Lexical-Functional Syntax. Oxford: Blackwell.]
#refitem[Bresnan, Joan, Ash Asudeh, Ida Toivonen & Stephen Wechsler. 2016. Lexical-Functional Syntax. 2nd edn. (Blackwell Textbooks in Linguistics 16). Malden, MA: Wiley-Blackwell.]
#refitem[Browne, Wayles. 1993. Serbo-Croat. In Bernard Comrie & Greville G. Corbett (eds.), The Slavonic languages, 306–387. London: Routledge.]
#refitem[Butt, Miriam. 2023. Case. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 219–266. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185944.]
#refitem[Chomsky, Noam. 1981. Lectures on government and binding. Dordrecht: Foris Publications. DOI: 10.1515/9783110884166.]
#refitem[Comrie, Bernard & Greville G. Corbett. 1993. Introduction. In Bernard Comrie & Greville G. Corbett (eds.), The Slavonic languages, 1–19. London: Routledge.]
#refitem[Corbett, Greville G. 1983. Hierarchies, targets, and controllers: Agreement patterns in Slavic. London: Croom Helm.]
#refitem[Corbett, Greville G. 1986. Agreement: A partial specification, based on Slavonic data. Linguistics 24. 995–1023. DOI: 10.1515/ling.1986.24.6.995.]
#refitem[Corbett, Greville G. 2006. Agreement. Cambridge, UK: Cambridge University Press.]
#refitem[Czuba, Krzysztof & Adam Przepiórkowski. 1995. Agreement and case assignment in Polish: An attempt at a unified account. Tech. rep. 783. Institute of Computer Science, Polish Academy of Sciences. http://nlp.ipipan.waw.pl/\~adamp/Papers/1995-agrcase/.]
#refitem[Dalrymple, Mary. 2001. Lexical Functional Grammar (Syntax and Semantics 34). New York: Academic Press. DOI: 10.1163/9781849500104.]
#refitem[Dalrymple, Mary, Helge Dyvik & Tracy Holloway King. 2004. Copular complements: Closed or open? In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’04 conference, 188–198. Stanford: CSLI Publications. http://csli-publications.stanford.edu/LFG/9/pdfs/lfg04ddk.pdf.]
#refitem[Dalrymple, Mary & Bozhil Hristov. 2010. Agreement patterns and coordination in Lexical Functional Grammar. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’10 conference, 186–206. Stanford: CSLI Publications.]
#refitem[Dalrymple, Mary & Ronald M. Kaplan. 2000. Feature indeterminacy and feature resolution. Language 76. 759–798. DOI: 10.2307/417199.]
#refitem[Dalrymple, Mary, Tracy Holloway King & Louisa Sadler. 2009. Indeterminacy by underspecification. Journal of Linguistics 45. 31–68. DOI: 10.1017/s0022226708005513.]
#refitem[Dalrymple, Mary, John J. Lowe & Louise Mycock. 2019. The Oxford reference guide to Lexical Functional Grammar. Oxford: Oxford University Press. DOI: 10.1093/oso/9780198733300.001.0001.]
#refitem[Diesing, Molly & Draga Zec. 2016. Uticaj sintakse i prozodije na mesto enklitika u rečenici [The impact of syntax and prosody on the sentential placement of enclitics]. In Boban Arsenijević & Sabina Halupka Rešetar (eds.), Srpski jezik u savremenoj lingvističkoj teoriji. Filozofski fakultet, Univerzitet u Nišu.]
#refitem[Dimitrova-Vulchanova, Mila. 1999. Clitics in the Slavic languages. In Henk van Riemsdijk (ed.), Clitics in the languages of Europe, 83–122. Berlin: Mouton de Gruyter. DOI: 10.1515/9783110804010.83.]
#refitem[Dryer, Matthew S. 2013. Negative morphemes. In Matthew S. Dryer & Martin Haspelmath (eds.), The World Atlas of Language Structures Online. Chapter 112. Leipzig: Max Planck Institute for Evolutionary Anthropology. DOI: 10.5281/zenodo.7385533.]
#refitem[Dyła, Stefan. 1984. Across-the-board dependencies and case in Polish. Linguistic Inquiry 15(4). 701–705.]
#refitem[Findlay, Jamie Y., Roxanne Taylor & Anna Kibort. 2023. Argument structure and mapping theory. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 699–778. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185966.]
#refitem[Franks, Steven. 1995. Parameters of Slavic morphosyntax. New York: Oxford University Press.]
#refitem[Franks, Steven & Tracy Holloway King. 2000. A handbook of Slavic clitics. Oxford: Oxford University Press.]
#refitem[Hajičová, Eva, Barbara H. Partee & Petr Sgall. 1998. Topic-focus articulation, tripartite structures, and semantic content. Dordrecht: Kluwer Academic Publishers.]
#refitem[Haug, Dag. 2023. Agreement. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 193–218. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185942.]
#refitem[Hristov, Bozhil. 2012. Agreement, case assignment, and nominal coordination. Oxford: University of Oxford. (D.Phil. Thesis). https://ora.ox.ac.uk/objects/uuid:36b5e5b9-884e-445a-b0cd-f7dfde9cebbe.]
#refitem[Hristov, Bozhil. 2013a. Defacing agreement. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’13 conference, 335–355. Stanford: CSLI Publications.]
#refitem[Hristov, Bozhil. 2013b. Pronominal case assignment in English. Journal of Linguistics 49(3). 567–611. DOI: 10.1017/s0022226713000029.]
#refitem[Huntley, David. 1993. Old Church Slavonic. In Bernard Comrie & Greville G. Corbett (eds.), The Slavonic languages, 125–187. London: Routledge.]
#refitem[Izvorski, Roumyana. 1993. On WH-movement and focus movement in Bulgarian. In Regine Eckhardt & Veerle van Geenhoven (eds.), Proceedings of ConSoLE II. Amsterdam: Sole Publications.]
#refitem[Jaeger, T. Florian & Veronica A. Gerassimova. 2002. Bulgarian word order and the role of the direct object clitic in LFG. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’02 conference, 197–219. Stanford: CSLI Publications.]
#refitem[Jakobson, Roman. 1936. Beiträge zur allgemeinen Kasuslehre: Gesamtbedeutungen der russischen Kasus. Travaux du Cercle Linguistique de Prague 6. 240–288. Reprinted in 1966 in Eric P. Hamp, Fred W. Householder and Robert Austerlitz (eds.), Readings in Linguistics II, 51–89. Chicago: The University of Chicago Press.]
#refitem[Kaplan, Ronald M. 2023. Unbounded dependencies. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 425–481. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185954.]
#refitem[Kibort, Anna. 2001. The Polish passive and impersonal in Lexical Mapping Theory. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’01 conference, 163–183. Stanford: CSLI Publications.]
#refitem[Kibort, Anna. 2004. Passive and passive-like constructions in English and Polish. Cambridge, UK: University of Cambridge. (Doctoral dissertation).]
#refitem[Kibort, Anna. 2006. On three different types of subjectlessness and how to model them in LFG. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’06 conference, 289–309. Stanford: CSLI Publications.]
#refitem[Kibort, Anna. 2007. Extending the applicability of Lexical Mapping Theory. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’07 conference, 250–270. Stanford: CSLI Publications.]
#refitem[Kibort, Anna. 2012. Participles, adjectives, and the role of argument structure. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’12 conference, 323–340. Stanford: CSLI Publications.]
#refitem[King, Tracy Holloway. 1994. Focus in Russian yes-no questions. Journal of Slavic Linguistics 2. 92–120.]
#refitem[King, Tracy Holloway. 1995. Configuring topic and focus in Russian. Stanford: CSLI Publications.]
#refitem[King, Tracy Holloway. 1997. Focus domains and information structure. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’97 conference, 2–13. Stanford: CSLI Publications. http://csli-publications.stanford.edu/LFG/LFG2-1997/lfg97king.pdf.]
#refitem[King, Tracy Holloway & Mary Dalrymple. 2004. Determiner agreement and noun conjunction. Journal of Linguistics 4(1). 69–104. DOI: 10.1017/s0022226703002330.]
#refitem[Lovestrand, Joseph & John J. Lowe. 2017. Minimal c-structure: Rethinking projection in phrase structure. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’17 conference, 285–305. Stanford: CSLI Publications.]
#refitem[Lowe, John J. & Joseph Lovestrand. 2020. Minimal phrase structure: A new formalized theory of phrase structure. Journal of Language Modelling 8(1). 1–51. DOI: 10.15398/jlm.v8i1.247.]
#refitem[Mathesius, Vilém. 1939. O tak zvaném aktuálním členění věty. Slovo a slovesnost 5. 171–174.]
#refitem[Mathesius, Vilém. 1947. Čeština a obecný jazykozpyt: Soubor statí. Prague: Melantrich.]
#refitem[Miklosich, Franz. 1862–1875. Vergleichende Grammatik der slavischen Sprachen. Vienna: Wilhelm Braumüller.]
#refitem[Neidle, Carol. 1982. Case agreement in Russian. In Joan Bresnan (ed.), The mental representation of grammatical relations, 391–426. Cambridge, MA: The MIT Press.]
#refitem[Neidle, Carol. 1988. The role of case in Russian syntax. Dordrecht: Kluwer Academic Publishers. DOI: 10.1007/978-94-009-2703-2.]
#refitem[Nordlinger, Rachel. 2023. LFG and Australian languages. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 1253–1287. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185998.]
#refitem[Nordlinger, Rachel & Louisa Sadler. 2007. Verbless clauses: Revealing the structure within. In Annie Zaenen, Jane Simpson, Tracy Holloway King, Jane Grimshaw, Joan Maling & Chris Manning (eds.), Architectures, rules, and preferences: Variations on themes by Joan W. Bresnan, 139–160. Stanford: CSLI Publications.]
#refitem[O’Connor, Robert. 2006. Information structure in Lexical-Functional Grammar: The discourse-prosody correspondence. Manchester: University of Manchester. (Doctoral dissertation).]
#refitem[Osenova, Petya. 2001. On subject-verb agreement in Bulgarian (An HPSG-based account). In Proceedings of the fourth European conference on Formal Description of Slavic Languages, 661–672. Potsdam.]
#refitem[Osenova, Petya & Kiril Simov. 2007. Formalna gramatika na bălgarskija ezik [A formal grammar of Bulgarian]. Sofija: BAN.]
#refitem[Patejuk, Agnieszka. 2015. Unlike coordination in Polish: An LFG account. Cracow: Institute of Polish Language, Polish Academy of Sciences. (Doctoral dissertation). http://nlp.ipipan.waw.pl/Bib/pat:15.pdf.]
#refitem[Patejuk, Agnieszka. 2023. Coordination. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 309–374. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185948.]
#refitem[Patejuk, Agnieszka & Adam Przepiórkowski. 2012. Lexico-semantic coordination in Polish. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’12 conference, 461–478. Stanford: CSLI Publications.]
#refitem[Patejuk, Agnieszka & Adam Przepiórkowski. 2014a. In favour of the raising analysis of passivisation. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’14 conference, 461–481. Stanford: CSLI Publications.]
#refitem[Patejuk, Agnieszka & Adam Przepiórkowski. 2014b. Structural case assignment to objects in Polish. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’14 conference, 429–447. Stanford: CSLI Publications.]
#refitem[Patejuk, Agnieszka & Adam Przepiórkowski. 2015. An LFG analysis of the so-called reflexive marker in Polish. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’15 conference, 270–288. Stanford: CSLI Publications.]
#refitem[Patejuk, Agnieszka & Adam Przepiórkowski. 2017. Filling the gap. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’17 conference, 327–347. Stanford: CSLI Publications.]
#refitem[Patejuk, Agnieszka & Adam Przepiórkowski. 2018. Predicative constructions with infinitival and clausal subjects in Polish. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’18 conference, 304–324. Stanford: CSLI Publications.]
#refitem[Pollard, Carl & Ivan A. Sag. 1988. An information-based theory of agreement. In Lynn MacLeod, Gary Larson & Diane Brentari (eds.), Papers from the 24th regional meeting of the Chicago Linguistic Society: Parasession on agreement in grammatical theory. Also published in slightly revised form as CSLI Report 88–132. Stanford: Center for the Study of Language and Information.]
#refitem[Pollard, Carl & Ivan A. Sag. 1994. Head-Driven Phrase Structure Grammar. Chicago: University of Chicago Press & CSLI Publications.]
#refitem[Przepiórkowski, Adam. 1999. Case assignment and the complement-adjunct dichotomy: A non-configurational constraint-based approach. Tübingen: Universität Tübingen. (Doctoral dissertation).]
#refitem[Przepiórkowski, Adam. 2000. Long distance genitive of negation in Polish. Journal of Slavic Linguistics 8. 151–189. http://nlp.ipipan.waw.pl/\~adamp/Papers/2000-jsl/.]
#refitem[Przepiórkowski, Adam. 2013. The syntax of distance distributivity in Polish: Preserving generalisations with weak heads. In Stefan Müller (ed.), Proceedings of the 20th international conference on Head-Driven Phrase Structure Grammar. Stanford: CSLI Publications.]
#refitem[Przepiórkowski, Adam. 2014. Distance distributivity in Polish: Towards a Glue Semantics approach. In Christopher Piñón (ed.), Empirical issues in syntax and semantics 10, 107–124.]
#refitem[Przepiórkowski, Adam. 2015. A weakly compositional analysis of distance distributivity in Polish. In Małgorzata Szajbel-Keck, Roslyn Burns & Darya Kavitskaya (eds.), Formal approaches to Slavic linguistics: The first Berkeley meeting, 262–281. Ann Arbor: Michigan Slavic Publications.]
#refitem[Przepiórkowski, Adam. 2023. LFG and HPSG. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 1861–1918. Berlin: Language Science Press. DOI: 10.5281/zenodo.10186042.]
#refitem[Przepiórkowski, Adam, Anna Kupść, Małgorzata Marciniak & Agnieszka Mykowiecka. 2002. Formalny opis języka polskiego: Teoria i implementacja. Warsaw: Akademicka Oficyna Wydawnicza EXIT.]
#refitem[Przepiórkowski, Adam & Agnieszka Patejuk. 2011. Przypadki strukturalne w polskiej gramatyce LFG. In Mirosław Bańko & Dorota Kopcińska (eds.), Różne formy, różne treści: Tom ofiarowany Profesorowi Markowi Świdzińskiemu, 183–193. Warsaw: Uniwersytet Warszawski, Wydział Polonistyki.]
#refitem[Przepiórkowski, Adam & Agnieszka Patejuk. 2012a. On case assignment and the coordination of unlikes: The limits of distributive features. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’12 conference, 479–489. Stanford: CSLI Publications.]
#refitem[Przepiórkowski, Adam & Agnieszka Patejuk. 2012b. The puzzle of case agreement between numeral phrases and predicative adjectives in Polish. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’12 conference, 490–502. Stanford: CSLI Publications.]
#refitem[Przepiórkowski, Adam & Agnieszka Patejuk. 2013. The syntax of distance distributivity in Polish: Weak heads in LFG via restriction. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’13 conference, 482–502. Stanford: CSLI Publications.]
#refitem[Przepiórkowski, Adam & Agnieszka Patejuk. 2015. Two representations of negation in LFG: Evidence from Polish. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’15 conference, 322–336. Stanford: CSLI Publications.]
#refitem[Rákosi, György. 2023. Anaphora. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 165–192. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185940.]
#refitem[Rothstein, Robert A. 1993. Polish. In Bernard Comrie & Greville G. Corbett (eds.), The Slavonic languages, 686–758. London: Routledge. DOI: 10.1016/b0-08-044854-2/02170-2.]
#refitem[Rudin, Catherine. 1985. Aspects of Bulgarian syntax: Complementizers and WH constructions. Columbus, OH: Slavica.]
#refitem[Scatton, Ernest A. 1993. Bulgarian. In Bernard Comrie & Greville G. Corbett (eds.), The Slavonic languages, 188–248. London: Routledge.]
#refitem[Schenker, Alexander M. 1985. W sprawie ‘się’ raz jeszcze. Język polski 65. 9–23.]
#refitem[Schenker, Alexander M. 1993. Proto-Slavonic. In Bernard Comrie & Greville G. Corbett (eds.), The Slavonic languages, 60–121. London: Routledge.]
#refitem[Schenker, Alexander M. 1995. The dawn of Slavic: An introduction to Slavic philology. New Haven & London: Yale University Press.]
#refitem[Sells, Peter. 2023. LFG and Minimalism. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 1919–1965. Berlin: Language Science Press. DOI: 10.5281/zenodo.10186044.]
#refitem[Spencer, Andrew. 2013. Lexical relatedness: A paradigm-based model. Oxford: Oxford University Press.]
#refitem[Sussex, Roland & Paul Cubberley. 2006. The Slavic languages. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511486807.]
#refitem[Timberlake, Alan. 1993. Russian. In Bernard Comrie & Greville G. Corbett (eds.), The Slavonic languages, 827–886. London: Routledge.]
#refitem[Toivonen, Ida. 2023. Pronoun incorporation. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 563–601. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185960.]
#refitem[Venkova, Tzvetomira. 2006. Unexpressed object alternations of Bulgarian verbs in HPSG. In Stefan Müller (ed.), Proceedings of the 13th international conference on Head-Driven Phrase Structure Grammar. Stanford: CSLI Publications.]
#refitem[Venkova, Tzvetomira. 2017. First contribution to Bulgarian generative syntax: Hilmar Walter. Proglas 29(2). 227–235.]
#refitem[Vincent, Nigel. 2023. Raising and control. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 603–647. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185962.]
#refitem[Vondrák, Václav. 1906–1908. Vergleichende slavische Grammatik. Göttingen: Vandenhoeck & Ruprecht.]
#refitem[Walter, Hilmar. 1963a. Die Struktur der reflexiven Verben in der modernen bulgarischen Literatursprache. Zeitschrift für Slawistik 5. 793–806. DOI: 10.1524/slaw.1963.8.1.793.]
#refitem[Walter, Hilmar. 1963b. Konstruktionen mit reflexiven Verben in der modernen bulgarischen Literatursprache. Wissenschaftliche Zeitschrift der Karl-Marx-Universität Leipzig. 623–644.]
#refitem[Wechsler, Stephen. 2011. Mixed agreement, the person feature, and the index/concord distinction. Natural Language & Linguistic Theory 29(4). 999–1031. DOI: 10.1007/s11049-011-9149-x.]
#refitem[Wechsler, Stephen & Larisa Zlatić. 2000. A theory of agreement and its application to Serbo-Croatian. Language 76(4). 799–832. DOI: 10.2307/417200.]
#refitem[Wechsler, Stephen & Larisa Zlatić. 2003. The many faces of agreement. Stanford: CSLI Publications.]
#refitem[Wechsler, Stephen & Larisa Zlatić. 2012. The wrong two faces. Language 88(2). 380–387. DOI: 10.1353/lan.2012.0043.]
#refitem[Yanko, Tatiana E. 2001. Kommunikativnye strategii russkoj reči [Communicative strategies of Russian speech]. Moscow: JaSK.]
#refitem[Yanko, Tatiana E. 2008. Intonacionnye strategii russkoj reči v sopostavitelʼnom aspekte [Intonation strategies of Russian speech in comparative perspective]. Moscow: JaSK.]
#refitem[Zaenen, Annie. 2023. Information structure. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 823–853. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185972.]
#refitem[Zec, Draga. 1987. On obligatory control in clausal complements. In Masayo Iida, Stephen Wechsler & Draga Zec (eds.), Working papers in grammatical theory and discourse structure, volume 1: Interactions of morphology, syntax, and discourse (CSLI Lecture Notes 11), 139–168. Stanford: CSLI Publications.]
#refitem[Zec, Draga & Dušica Filipović Đurđević. 2016. The role of prosody in clitic placement. In Vera Gribanova & Stephanie S. Shih (eds.), The morphosyntax-phonology connection: Locality and directionality at the interface, 171–196. Oxford: Oxford University Press. DOI: 10.1093/acprof:oso/9780190210304.003.0007.]
