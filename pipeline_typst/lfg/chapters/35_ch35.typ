#import "../template.typ": *

#chap(35, [LFG 与汉语族语言])
#byline[林素菁（Olivia S.-C. Lam）、何万顺（One-Soon Her）、陈静（Jing Chen）、李永明（Sophia Y.-M. Lee）]
#affil[香港大学；东海大学与国立政治大学；香港理工大学；香港理工大学]

// 与 template.typ 中的 refitem 版式一致（兼容当前 Typst 对长度参数的要求）
#let refitem(body) = block(width: 100%, above: 0pt, below: 0.42em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.3em, justify: false, leading: 0.72em)
  #set text(size: 8.9pt)
  #body
]

// 逐词对照例句辅助：rows 为若干行，每行是等长的单元格数组
#let ig(..args) = {
  let rows = args.pos()
  if rows.len() == 1 { rows = rows.at(0) }
  if type(rows.at(0)) != array { rows = rows.map(r => (r,)) }
  grid(
    columns: rows.at(0).len(),
    column-gutter: 0.34em,
    row-gutter: 0.13em,
    align: left,
    ..rows.flatten().map(c => text(size: 8.9pt, c))
  )
}

#abstract[
本章考察了 LFG 的假设在汉语族语言若干语法现象研究中的应用。本章概述了针对汉语两种变体——普通话与粤语——句法模式的部分研究，包括语法功能的表达与识别、把字句、被字句及相关结构、与格交替、复合词（动宾复合词与结果复合词）、处所倒装，以及量词与度量词。章末简要概述 LFG 在中文语言处理中的应用。
]

#block(width: 100%, above: 0em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #set text(size: 8.4pt, fill: luma(85))
  Olivia S.-C. Lam, One-Soon Her, Jing Chen & Sophia Y.-M. Lee. 2023. LFG and Sinitic languages. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 1703–1751. Berlin: Language Science Press. DOI: 10.5281/zenodo.10186026.
]

#sec[引言：汉语还是汉语族语言]

LFG 是一种以词库为驱动、以合一（unification）为基础的语言学理论，旨在解释人类语言中的变异与共性。汉语中形态句法标记的简洁（parsimony）众所周知，这给该理论带来了有趣的挑战，但同时也提供了展示 LFG 解释充分性的机会。在语言学文献中，“Chinese”一词常被“Sinitic languages”（汉语族语言）或“Chinese languages”（汉语语言）取代。这两个术语指一个在发生学上相关但常常互不通话的变体群（Handel 2015, Huang & Shi 2016）。Wurm & Liu (1987) 在《中国语言地图集》中于“Chinese”下列出 10 个变体，而 Ethnologue 列出 16 个（Eberhard et al. 2020）。较为显著的变体传统上称为方言（fangyan，字面义为“地域性言语”或“dialect”），并分为 7 个区：官话、湘、赣、吴、粤、客、闽。我们取材于普通话和粤语（一种粤方言），将用“汉语”泛指汉语族，而将“普通话”和“粤语”保留给这两个具体变体。

LFG 自 1985 年起被用于汉语研究。早期研究，如 Huang (1985, 1986, 1987, 1988, 1989b,a, 1990) 和 Huang & Mangione (1985)，用 LFG 分析了普通话中广泛的语法结构，包括 NP 的内部结构、次范畴化话题以及词汇不连续性。Her (1990) 考察普通话中的语法功能，而 Tan (1991) 聚焦普通话的主语。Bodomo & Luke (2003) 是 2001 年首届专门分析汉语语言的 LFG 工作坊的专著成果，包含关于普通话、粤语及其他汉语族语言的研究。

值得注意的是，尽管本章聚焦粤语和普通话，LFG 实际上已成功应用于中国境内广泛的变体。例如，Huang (1991) 对台湾闽南语的形容词重叠作出了解释。关于中国南方台语系语言壮语的研究包括 Pan (2010)、Bodomo (2011) 和 Burusphat & Qin (2012)。此外还有一批以中文写成的 LFG 文献，其中大多数是对该框架的介绍，包括 Huang (1988, 1989b)、Fu (1990a,b)、Fu (1993)、Feng (2004)、Gao & Li (2009) 和 Wei (2014)。

在以下各节中，我们首先从 LFG 视角概述汉语的主要语法性质（第 2 节）。第 3 节讨论汉语中语法功能的编码，第 4—10 节概述已在 LFG 中分析过的主要语法现象。第 11 节总结全章，强调 LFG 分析对理解汉语族语言的贡献，以及汉语族语言研究对 LFG 发展的贡献。

#sec[语法性质：LFG 视角]

本节从 LFG 视角介绍汉语的重要语法特征，包括语法功能的形态句法编码（2.1 节）、量词系统（2.2 节），以及规范语序与信息结构的作用（2.3 节）。关于汉语语言学问题更深入、更近期的讨论，参见 Huang et al. (2009)、Wang & Sun (2015)、Huang & Shi (2016) 和 Huang et al. (2022) 等。

#subsec[形态句法编码]

文献中常把汉语描写为“形态贫乏”（如 Packard 2000, Hsieh et al. 2022）。然而，这并不意味着没有形态句法编码。在 (1a) 中，时态没有编码在动词上，而在 (2) 中，体（aspect）则得到了编码。#footnote[除非与讨论相关，否则声调从略。]#footnote[粤语例句采用 LSHK (2002) 制定的罗马化方案。]

#ex(1)[
  a. 粤语\
  #ig((
    ([Zoengsaam], [kam jat/], [gam jat/], [ting jat], [faangung.]),
    ([Zoengsaam], [yesterday/], [today/], [tomorrow], [work])
  ))
  #excont[‘张三昨天/今天/明天上班。’]
  #v(0.2em)
  b. 普通话\
  #ig((
    ([Zhangsan], [zuotian/], [jintian/], [mingtian], [shangban.]),
    ([Zhangsan], [yesterday/], [today/], [tomorrow], [work.])
  ))
  #excont[‘张三昨天/今天/明天上班。’]
]

#ex(2)[
  a. 粤语\
  #ig((
    ([Zoengsaam], [tai-zo/], [-gan/], [-gwo], [bun], [syu.]),
    ([Zoengsaam], [read-pfv/], [-prog/], [-exp], [clf], [book])
  ))
  #excont[‘张三已经读过/正在读/读过这本书。’]
  #v(0.2em)
  b. 普通话\
  #ig((
    ([Zhangsan], [du-le/], [zhengzai], [du/], [du-guo], [(yi)], [ben], [shu.]),
    ([Zhangsan], [du-prf/], [zai], [read/], [read-exp], [(num)], [clf], [book.])
  ))
  #excont[‘张三读过/正在读/读过（一）本书。’#footnote[标记 -gwo 及其普通话对应形式 -guo 表达汉语中的“经历体”（experiential aspect）。]]
]

动词与其论元之间没有人称、数或性的一致关系。

#ex(3)[
  粤语\
  a. #ig(([Zoengsaam], [gin-dou], [keoidei.]), ([Zoengsaam], [see-dou], [3pl]))
  #excont[‘张三看见他们了。’]
  #v(0.15em)
  b. #ig(([ngo], [gin-dou], [Zoengsaam.]), ([I], [see-dou], [Zoengsaam]))
  #excont[‘我看见张三了。’]
]

注意，人称和数的变化不影响 (3) 中的动词形式。还应注意，-dou（到；普通话中为 -dao）不是时态标记——它标记完成，并且是动结式复合词的一部分。

汉语中没有格标记。代词也不带格标记：

#ex(4)[
  粤语\
  a. #ig(([ngo], [gin-dou], [keoi.]), ([1sg], [see-dou], [3sg]))
  #excont[‘我看见他/她了。’]
  #v(0.15em)
  b. #ig(([keoi], [gin-dou], [ngo.]), ([3sg], [see-dou], [1sg]))
  #excont[‘他/她看见我了。’]
]

#subsec[数的标记、量词与数量表达]

大多数名词没有数的标记。普通话中唯一编码数的标记是复数标记 -men（Hsieh et al. 2022）。然而，即使对人类名词，光杆名词也不指定数，允许单数和复数两种解读，如 (5) 所示。

#ex(5)[
  普通话\
  #ig((
    ([Gebi], [de], [xuesheng], [hen], [chao.]),
    ([next.door], [de], [student], [very], [noisy])
  ))
  #excont[‘隔壁的学生很吵。’]
]

量词是汉语族语言的一个重要特征。由于汉语不显式编码数，名词只有经量词个体化、处于 [num clf n] 结构中时才能被计数。一些学者认为，量词“用于凸显中心名词的本质或固有特征……并且不为中心名词增加额外意义”（Her 2012a；另见 Cheng & Sybesma 1999）。然而，另一些人（如 Huang & Ahrens 2003, Chen et al. 2022）认为，量词通过强制（coercion）对意义作出关键贡献。

#ex(6)[
  普通话\
  a. #ig(([san], [ben], [shu]), ([three], [clf], [book]))
  #excont[‘三本（卷/册）书’]
  #v(0.15em)
  b. #ig(([san], [xiang], [shu]), ([three], [clf], [book]))
  #excont[‘三箱书’]
]

与普通话不同，粤语以及汉语的其他一些变体允许省略数词“一”。“一”是否表达取决于信息结构以及名词的语法功能。结构 [clf n] 作主语时得到定指或语境可推知的解读；但作宾语时，定指或不定指解读都可能：

#ex(7)[
  粤语\
  a. [clf n] 作 SUBJ\
  （语境：那本书怎么了？）\
  #ig(([bun], [syu], [laan-zo.]), ([clf], [book], [damage-pfv]))
  #excont[‘那本书坏了。’]
  #v(0.2em)
  b. [clf n] 作 OBJ\
  #pad(left: 1.1em)[
    i. 定指解读\
    （语境：那本书在哪里？）\
    #ig(([ngo], [m], [gin-zo], [bun], [syu.]), ([1sg], [not], [see-pfv], [clf], [book]))
    #excont[‘我把那本书弄丢了。’]
    #v(0.15em)
    ii. 不定指解读\
    #ig(([ngo], [kam jat], [maai-zo], [bun], [syu.]), ([1sg], [yesterday], [buy-pfv], [clf], [book]))
    #excont[‘我昨天买了一本书。’]
  ]
]

#subsec[规范语序]

关于汉语族语言的规范语序，文献中存在不同看法。长期以来有一种传统，把汉语分析为具有规范 SVO 语序（如 Light 1979, Mei 1980, Sun & Givón 1985, Dryer 2005），但也有论证主张把 SOV 语序视为规范语序（例如见 Tai 1973, Li & Thompson 1974）。支持 SVO 和 SOV 两种分析的经验与理论论证分别见 Liu (2022) 和 Xu & Dong (2022)。在一些吴语变体中，还观察到 SOV 或 OSV 语序比 SVO 语序出现得更频繁，尤其是在 OBJ 表达受事角色的情况下（Yue 2003）。

尽管关于规范语序的争论仍在继续，人们普遍接受，汉语中的语序变异可以用信息结构来解释（Shyu 2016）。自 Li & Thompson (1976) 以来，汉语一直被确立为话题突显型语言。几乎承担任何语法功能的成分，只要是话题，就可以很容易地放在句首位置。Kroeger (2004) 清晰概述了汉语中可话题化的语法功能，包括领属者（Xu & Langendoen 1985）。因此，识别汉语中的语法功能远非直截了当——语法功能可能根据话语语境表达在不同句法位置，而且没有形态编码。宾语 pingguo 可以出现在规范宾语位置 (8a)，如果它是话题则可以出现在句首 (8b)，也可以出现在 SUBJ 与 V 之间，此时标记 ba 是可选的：#footnote[标记 ba 是否需要取决于移位 NP 的语义特征。移位的人类 NP 必须加标记：
  #v(0.15em)
  #grid(columns: (1.4em, auto, auto, auto, auto, auto), column-gutter: 0.45em, row-gutter: 0.15em, align: (left+top, left+top, left+top, left+top, left+top, left+top),
    text(size: 8.2pt)[(i)],
    text(size: 8.2pt)[_Ta_], text(size: 8.2pt)[\*(ba)], text(size: 8.2pt)[_laoshi_], text(size: 8.2pt)[_tuidao_], text(size: 8.2pt)[_le._],
    [], text(size: 8.2pt)[3sg.m], text(size: 8.2pt)[ba], text(size: 8.2pt)[teacher], text(size: 8.2pt)[push.over], text(size: 8.2pt)[pfv]
  )
  #v(0.15em)
  ‘他把老师推倒了。’（Yang & van Bergen 2007: 1622）
]

#ex(8)[
  普通话\
  a. #ig(([ta], [chi], [le], [\[pingguo\].]), ([3sg], [eat], [pfv], [apple]))
  #excont[‘他/她吃了苹果。’]
  #v(0.15em)
  b. #ig(([\[pingguo\]], [ta], [chi], [le.]), ([apple], [3sg], [eat], [pfv]))
  #excont[‘苹果他/她吃了。’]
  #v(0.15em)
  c. #ig(([ta], [(ba)], [\[pingguo\]], [chi], [le.]), ([3sg], [ba], [apple], [eat], [pfv]))
  #excont[‘他/她把苹果吃了。’（Yang & van Bergen 2007: 1622）]
]

汉语中还存在其他语序变异，将在第 4 节讨论。

汉语还以拥有“汉语式话题”（Chafe 1976）或“悬垂话题”（dangling topics）而闻名。这类话题的独特之处在于，它们不是评论部分谓词次范畴化的对象（Pan & Hu 2008）。在 (9) 中，评论部分的谓词是 lai ‘来’，它是不及物动词，只次范畴化一个主语 xiaofangdui ‘消防队’。话题 [nei chang huo] ‘那场火’与 lai ‘来’的谓词—论元结构无关，因此被视为“悬垂”话题。

#ex(9)[
  普通话\
  #ig((
    ([\[nei chang huo\]], [xingkui], [xiaofangdui], [lai], [de], [kuai.]),
    ([that], [clf], [fire], [fortunately], [fire-brigade], [come], [de], [quick])
  ))
  #excont[‘那场火，幸亏消防队来得快。’（Li & Thompson 1976）]
]

汉语句首也可以出现多个话题，而且完全自然，即“话题链结构”（topic-chain constructions）：

#ex(10)[
  普通话\
  #ig((
    ([\[zhei jian shi\]], [(Zhangsan)], [ta], [mei], [you], [cuo.]),
    ([this], [clf], [matter], [Zhangsan], [3sg], [not], [have], [fault])
  ))
  #excont[‘这件事，张三他没有错。’（Her 1990；glosses modified）]
]

我们将在第 3 节更详细地讨论作为语法功能的话题。

#sec[汉语中的语法功能与语序变异]

我们在本节及第 4—10 节概述汉语 LFG 研究的最新进展。首先讨论汉语语法功能编码这一根本问题。

由于缺乏语法功能的形态编码，且汉语语序相对自由，识别汉语中的语法功能可能颇具挑战。我们概述普通话（3.1 节）和粤语（3.2 节）的语法功能。

#subsec[普通话]

几乎所有早期汉语 LFG 研究都包含语法功能分类。有趣的是，尽管没有强制性的语法功能形态编码，人们对于汉语中可识别的语法功能仍有普遍共识。Huang (1989b, 1993a) 采用经典 LFG 的假设（Bresnan 1982b, Bresnan & Kanerva 1989），表明普通话中的语法功能可以通过其在表层无歧义的句法位置来识别，并可根据两个特征分为四类：[±𝑟estricted] 与 [±𝑜bjective]。Her (1990, 2008) 提出了普通话中一套扩展的语法功能，将 subj、obj、obj2、obl𝜃（斜格功能，包括子类型 obltheme（主题）、oblgoal（目标）、oblben（受益者）、oblloc（处所））以及 comp（补足语功能，包括子类型 xcomp、scomp 和 ncomp）识别为可次范畴化语法功能，而 topic、adjunct（附加语功能，有两个子类型 adj 和 xadj）以及 poss 被识别为不可次范畴化语法功能，如图 1 所示。应当注意，在当前的 LFG 文献中，受限制宾语功能 obj𝜃 已取代 obj2，而诸如 scomp 和 ncomp 这类指称 c-结构范畴的语法功能标签已不再采用。

#figblock(1, [普通话中的语法功能分类（Her 1990, 2008）], [
  #canvas(length: 1cm, {
    let lbl(x, y, body, size: 8.2pt, weight: "regular") = draw.content((x, y), text(size: size, weight: weight, body))
    let ln(x1, y1, x2, y2) = draw.line((x1, y1), (x2, y2), stroke: 0.5pt + luma(45))
    lbl(-0.2, 0, [语法功能], size: 8.6pt, weight: "bold")
    lbl(-4.3, -1.15, [可次范畴化])
    lbl(3.9, -1.15, [不可次范畴化])
    lbl(-5.9, -2.25, [语义无限制])
    lbl(-2.1, -2.25, [语义受限制])
    lbl(2.7, -2.25, [poss])
    lbl(3.8, -2.25, [topic])
    lbl(5.2, -2.25, [adjuncts])
    lbl(-6.7, -3.3, [subj])
    lbl(-5.3, -3.3, [obj])
    lbl(-3.3, -3.3, [obl𝜃])
    lbl(-2.3, -3.3, [obj2])
    lbl(-1.2, -3.3, [comp])
    ln(-0.2, -0.3, -4.3, -0.95)
    ln(-0.2, -0.3, 3.9, -0.95)
    ln(-4.3, -1.4, -5.9, -2.05)
    ln(-4.3, -1.4, -2.1, -2.05)
    ln(-5.9, -2.5, -6.7, -3.1)
    ln(-5.9, -2.5, -5.3, -3.1)
    ln(-2.1, -2.5, -3.3, -3.1)
    ln(-2.1, -2.5, -2.3, -3.1)
    ln(-2.1, -2.5, -1.2, -3.1)
    ln(3.9, -1.4, 2.7, -2.05)
    ln(3.9, -1.4, 3.8, -2.05)
    ln(3.9, -1.4, 5.2, -2.05)
  })
])

语法功能的句法编码同时通过 c-结构和谓词论元结构（AS）实现。以词汇动词 da ‘打’为例：它有一个谓词论元结构 〈agent, theme〉，并次范畴化 〈subj, obj〉，其中论元角色与语法功能之间的连接受词汇映射理论（LMT；Bresnan & Kanerva 1989）制约。

#ex(11)[
  普通话\
  #ig(([Lisi], [da], [Zhangsan.]), ([Lisi], [hit], [Zhangsan]))
  #excont[‘李四打张三。’]
  #v(0.2em)
  #grid(columns: (auto, auto, auto), column-gutter: 0.7em, align: (left, left, left),
    [_da_], [〈agent　patient〉], [← 谓词论元结构],
    [], [↓　　　　↓], [← 词汇映射理论],
    [_pred_], [〈subj　obj〉], [← 语义形式]
  )
  #v(0.15em)
  #align(center)[
    #ctreebox(above: 0.1em, below: 0.1em, ctree((
      [S],
      ([NP #linebreak() #text(size: 7.2pt)[(↑subj)=↓]], ([N], [Lisi])),
      ([VP],
        ([V], [da]),
        ([NP #linebreak() #text(size: 7.2pt)[(↑obj)=↓]], ([N], [Zhangsan])))
    )))
  ]
  #align(center)[#text(size: 8.4pt)[带标注的 c-结构：语法功能得到编码]]
]

上面对话题的处理触及与语法功能普遍性质相关的一个根本问题。回想一下，汉语是话题突显型语言（例如见 Tsai (2022) 对现象句法路径的讨论，以及 Tao (2022) 等对功能路径的讨论）。题元话题可以“前置”，而非题元话题可以留在原位。一组常用的所谓“伪及物结构”（Chang et al. 1988）对话题的语法地位提出了挑战，Huang (1989a) 对此作了详细处理。在这些结构中，一个明显是动词论元的 NP 只能出现在动词前的话题位置或某些 obl 位置，而绝不能出现在动词后的 obj 位置。下面两个例子取自 Huang (1989a)。

#ex(12)[
  普通话\
  a. #ig(([zeijian], [shi], [ni], [zuozhu.]), ([this], [matter], [2sg], [make.master]))
  #excont[‘这件事你作主。’]
  #v(0.15em)
  b. #ig(([\*2sg], [zuozhu], [zeijian], [shi.]), ([you], [make.master], [this], [matter]))
]

#ex(13)[
  普通话\
  a. #ig(([yuyanxue], [ta], [nashou.]), ([linguistics], [3sg], [take.hand]))
  #excont[‘他/她擅长语言学。’]
  #v(0.15em)
  b. #ig(([\*ta], [nashou], [yuyanxue.]), ([3sg], [take.hand], [linguistics]))
]

Huang (1989a) 作出如下观察：(i) 话题 NP 具有明显的可次范畴化语义角色；(ii) 这些结构涉及大量复合动词，其中包括在汉语中几乎全是双音节的某些 V+N 复合词，以及所有四音节复合词；(iii) 话题可以被视为受次范畴化的（Bresnan 1982a）。基于这三点观察，Huang 表明，最有效的解释是把话题 NP 当作受次范畴化的话题。Mo (1990) 提出了一个新的语法功能 stopic（s 表示“subcategorized”），以把它们与无题元话题区分开来。

根据 Huang (1989a)，可次范畴化的话题在词库编码和到 c-结构的映射方面达到简洁性，但这会给 LMT 带来复杂性。Her (1991, 2010) 基于相同的 LMT 考量，主张话题应被视为严格不可次范畴化的。为了处理伪及物动词不允许其规定的 obj 出现在规范 obj 位置这一事实，这类动词被指派一个特征—值对 [frame +]。特征 [frame +] 只能通过与话题合一而获得。(14b) 中带标注的 PSR 规定 topic 获得特征 [frame +]，并且必须与 f-结构中的某个语法功能相关联，以满足扩展连贯条件（Extended Coherence Condition）。

#ex(14)[
  Her (2010)：\
  a. #grid(columns: (auto, auto, 1fr), column-gutter: 1.2em, align: (left+top, left+top, left+top),
    [_nashou_], [V],
    [#grid(columns: (1fr,), row-gutter: 0.28em,
      [(↑pred) = ‘be-good-at〈subj obj〉’],
      [(↑obj frame) =#sub[𝑐]+]
    )]
  )
  #v(0.2em)
  b. #grid(columns: (auto, auto, auto, auto), column-gutter: 0.8em, align: (left+top, center+top, left+top, left+top),
    [S′], [⟶], [NP #linebreak() #text(size: 8.2pt)[(↑topic)=↓] #linebreak() #text(size: 8.2pt)[(↑frame)=+]], [S #linebreak() #text(size: 8.2pt)[↑=↓]]
  )
]

需要注意的是，两种解释都没有说明如何处理出现在其他非 obj 位置的 NP，例如 (15) 中的情况。

#ex(15)[
  普通话\
  #ig((
    ([\[Mali zui nashou de kemu\]], [shi], [shuxue.]),
    ([Mary], [most], [take.hand], [de], [subject], [be], [math])
  ))
  #excont[‘玛丽最擅长的主科是数学。’]
]

在 (15) 中，关系从句中的空位与中心名词相连接，然后再与动词 shi ‘是’的补足语相连接。在 Huang (1989a) 的解释中，受次范畴化的 subj 必须按照控制与补足语化的相同机制与其他语法功能相连接（Bresnan 1982a）。另一种解释见 Her (2010)。然而，在两种情况下，对于由此给 LMT 带来的复杂性都没有明确的解决办法，也没有回答为什么对于一个似乎只限于某特定语言中一组谓词的局部性事实，需要如此高层的解决方案。

总之，普通话中的伪及物动词——其类似 obj 的论元只能出现在话题位置——对 LFG 的语法功能编码理论构成了重大挑战。现有的两种提议（Huang 1989a 和 Her 2010）各有优劣。所涉及的动词中有一些正是目前正在经历及物性变化的动词（Jiang & Huang 2018），这一事实表明，最终的解决方案可能需要一种把涉及语法功能的历史变化纳入考虑的理论。

#subsec[粤语]

与上一节围绕问题展开的普通话语法功能讨论不同，本节综述粤语中的 subj（Lee 2003）、obj（Lam 2008）和补足语（Bodomo & Lee 2003, Lee 2002）。

#subsubsec[粤语的主语]

Lee (2003) 表明，两个句法性质对识别粤语主语特别相关。第一是反身代词 zigei ‘自己’在同一小句内与主语 Mary 的约束关系，或在包含本地小句的小句中与主语 John 的约束关系。这一点沿用 Tan (1991)，清楚地把主语与话题区分开来，因为二者都可以出现在动词前。

#ex(16)[
  粤语\
  #ig((
    ([John#sub[i]], [zi1], [Mary#sub[j]], [sik6-zo2], [keoi5-zi6gei2#sub[i/j]], [haap6], [faan6.]),
    ([John], [know], [Mary], [eat-pfv], [3sg-self], [clf], [rice])
  ))
  #excont[‘John 知道 Mary 吃了 his/her 的午饭。’（Lee 2003: 30）]
]

主语的第二个区别性性质是：主语的领属者可以很容易地用空位策略关系化 (17a)，而宾语的领属者不能以同样方式关系化 (17b)：

#ex(17)[
  粤语\
  a. #ig((
    ([#sym.underscore sing4zik1], [ji5ging1], [gung1bou3-zo2], [ge3], [hok6saang1]),
    ([grades], [already], [announce-pfv], [rel], [students])
  ))
  #excont[‘成绩已被公布的那些学生。’（Lee 2003: 37）]
  #v(0.15em)
  b. #ig((
    ([\*hok6haau6], [ji5ging1], [gung1bou3-zo2], [#sym.underscore sing4zik1], [ge3], [hok6saang1]),
    ([school], [already], [announce-pfv], [grades], [rel], [students])
  ))
  #excont[（本意：‘成绩已被学校公布的那个学生’）（Lee 2003: 38）]
]

Luke et al. (2001) 讨论了粤语中的主语条件（Subject Condition）。与汉语族语言总体一样，粤语即使没有一致形态或格标记也允许 pro-drop。这对在 f-结构层面识别语法功能提出了挑战。Luke et al. (2001) 表明，表面“无主语”的句子实际上确实有主语，但必须考虑话语—语用标准（如言语语境）才能找回主语。关于普通话 pro-drop 模式及 LFG 内的分析，另见 Liao (2010)。

#subsubsec[粤语的宾语]

Lam (2008) 考察粤语宾语的句法，特别是它们在双宾语结构（DOCs）中的句法行为。在没有形态标记的情况下，每个宾语的结构位置成为识别不同宾语功能的重要线索——在 (18) 中，接受者宾语紧接动词之后，主题宾语位于其后：

#ex(18)[
  粤语\
  a. Recipient-NP < Theme-NP\
  #ig(([ngo], [gaau], [siupangjau], [zungman.]), ([1sg], [teach], [children], [Chinese]))
  #excont[‘我教孩子们中文。’]
  #v(0.15em)
  b. \*Theme-NP < Recipient-NP\
  #ig(([\*ngo], [gaau], [zungman], [siupangjau.]), ([1sg], [teach], [Chinese], [children]))
  #excont[‘我教孩子们中文。’]
]

然而，这并不是动词 GIVE 的规范宾语顺序——主题宾语必须紧接动词之后。

#ex(19)[
  粤语\
  a. Theme-NP < Recipient-NP\
  #ig(([ngo], [bei-zo], [bun], [syu], [ngo], [gaaze.]), ([1sg], [give-pfv], [clf], [book], [1sg], [elder.sister]))
  #excont[‘我把那本书给了我姐姐。’]
  #v(0.15em)
  b. \*Recipient-NP < Theme-NP\
  #ig(([\*ngo], [bei-zo], [ngo5], [gaaze], [bun], [syu.]), ([1sg], [give-pfv], [1sg], [elder.sister], [clf], [book]))
]

一个相关问题是——这些宾语中哪一个是无限制宾语 obj，哪一个是受限制的 obj𝜃？在 LFG 中，双宾语结构中在语法上表现得像单及物宾语的宾语是 obj，而不像的是 obj𝜃。被动化通常被视为无限制宾语性的诊断标准，但在粤语中，如同在普通话中一样，被动化常常受到限制——被动常与不幸（adversity）意义相关。因此，并非所有动词，甚至单及物动词，都能参与被动化 (20)。所以它并不是检验无限制宾语的有用测试。我们将在第 4 节回到被动化的讨论。

#ex(20)[
  普通话\
  a. #ig(([Zhangsan], [gei], [ren], [du-si], [le.]), ([Zhangsan], [give], [people], [poison-die], [prt]))
  #excont[‘张三被人毒死了。’]
  #v(0.15em)
  b. #ig(([\*Zhangsan], [gei], [ren], [yi-hao], [le.]), ([Zhangsan], [give], [people], [cure], [prt]))
  #excont[‘张三被人治好了。’（Lefebvre 2011: 257）]
]

关系化和 pro-drop 的模式表明，行为像单及物宾语的是主题宾语。因此 Lam (2008) 得出结论：在粤语中主题宾语是无限制宾语，而接受者宾语是受限制宾语。

#subsubsec[粤语的补足语]

Lee (2002) 和 Bodomo & Lee (2003) 表明，粤语动词如 zidou ‘知道’既可以带 comp (21a)，也可以带 obj (21b)，而其他动词只次范畴化 comp (22a)，不次范畴化 obj (22b)：

#ex(21)[
  粤语\
  a. #ig(([ngo], [zi dou], [S[keoi], [hai], [hou], [jan].]), ([1sg], [know], [3sg], [be], [good], [person]))
  #excont[‘我知道他/她是个好人。’]
  #v(0.15em)
  b. #ig(([ngo], [zi dou], [DP[li], [gin], [si].]), ([1sg], [know], [this], [clf], [matter]))
  #excont[‘我知道这件事。’]
]

#ex(22)[
  粤语\
  a. #ig(([ngo], [hei mong], [S[keoi], [hai], [hou], [jan].]), ([1sg], [hope], [3sg], [be], [good], [person]))
  #excont[‘我希望他/她是个好人。’]
  #v(0.15em)
  b. #ig(([\*ngo], [hei mong], [DP[keoi].]), ([1sg], [hope], [3sg]))
  #excont[‘我希望他/她。’]
]

因此，他们论证说粤语是一种“混合语言”，与 Dalrymple & Lødrup (2000) 的思路一致。

#sec[把字句、被字句及相关结构]

#subsec[普通话]

文献中通常认为普通话的 bei 结构相当于英语的 by 被动式。对被字句的讨论常与把字句相比较，因为二者具有几乎相同的表层结构。注意在 (23) 中，施事 gemi ‘粉丝’是可选的，很像英语中的 by-施事短语。带施事短语的 bei 结构称为“长被动式”，省略施事短语的 bei 结构称为“短被动式”（Huang et al. 2009, Huang & Shi 2016）。

#ex(23)[
  普通话\
  #ig(([Amei], [bei], [(gemi)], [weizhu.]), ([Amei], [bei], [fans], [encircle]))
  #excont[‘阿美（被粉丝）围住了。’]
]

#ex(24)[
  普通话\
  #ig(([gemi], [ba], [\*(Amei)], [weizhu.]), ([fans], [ba], [Amei], [encircle]))
  #excont[‘粉丝把阿美围住了。’]
]

关于 bei 结构的被动分析，已经提出了若干重要且有争议的问题。第一个问题是 bei 是像英语 by 那样的介词（Huang 1982, Li 1990, Li & Thompson 1981, Lü 1980, McCawley 1992, Tsao 1996），还是动词（Bender 2000, Feng 1995, Her 1989, 2009, Hsueh 1989, Huang 1999）。目前占主导地位的看法把 bei 视为高位动词，这一看法由 Huang & Mangione (1985) 的形式语义解释所开创，并首先被 LFG 句法研究采用（如 Huang & Mangione 1985, Bender 2000）。

第二个问题是存在一种还是两种被动结构。占主导地位的 GB 分析认为普通话被动式“分裂”为两种不同结构：无施事的短被动式与带显性施事的长被动式。其动机是观察到长被动式允许的句法行为范围远广于短被动式。然而，Her (2009) 利用中央研究院语料库（Sinica Corpus, Chen et al. 1996）的语料数据表明，短被动式实际上表现出相同范围的句法行为，并主张二者应得到完全相同的分析，唯一区别仅在于施事是显性还是隐性。证据如下。首先，Her (2009) 表明短被动式 (26) 与长被动式 (25) 一样允许长距离空位：

#ex(25)[
  普通话\
  #ig(([bei], [ta], [qitu], [nuyi], [de], [ziyou], [renmin.]), ([bei], [3sg], [attempt], [enslave], [de], [free], [people]))
  #excont[‘被他“企图奴役”的自由人民’]
]

#ex(26)[
  普通话\
  a. #ig(([gongsi-de], [wanglu], [bei], [qitu], [ruqin.]), ([company-poss], [network], [bei], [attempt], [hack]))
  #excont[‘公司网络被“企图侵入”。’]
  #v(0.15em)
  b. #ig(([ziliao], [bei], [shefa], [kaobei], [le.]), ([document], [bei], [manage], [copy], [prf]))
  #excont[‘文件被“设法复制”了。’]
]

其次，文献中关于只有长被动式、而非短被动式允许复指代词填补空位的说法也不正确，如 (27) 和 (28) 所示。

#ex(27)[
  普通话\
  #ig(([Zhangsan#sub[i]], [bei], [wo], [piping-le], [tai], [yidun.]), ([John], [bei], [1sg], [criticize-pfv], [3sg], [once]))
  #excont[‘张三被我批评了一顿。’]
]

#ex(28)[
  普通话\
  #ig(([ta], [bai], [pa], [bei], [renwei], [tai], [wufa], [guanjiao], [haizi.]), ([3sg], [father], [afraid], [bei], [consider], [3sg], [fail], [discipline], [children]))
  #excont[‘他父亲怕被认为他没能管教好孩子。’]
]

第三，分裂观认为代词性助词 suo 只允许出现在长被动式中，如 (29)，而不能出现在短被动式中。(30) 的语料例表明 suo 也可见于短被动式：

#ex(29)[
  普通话\
  #ig(([ni], [hui], [bei], [ren], [suo], [chixiao.]), ([2sg], [will], [bei], [person], [suo], [sneer]))
  #excont[‘你近来对他的行为恐怕会被人耻笑。’]
]

#ex(30)[
  普通话\
  #ig(([ni], [nanmian], [bu], [bei], [suo], [pian.]), ([2sg], [unavoidably], [not], [bei], [suo], [trick]))
  #excont[‘你难免会被骗。’]
]

最后，分裂观认为只有长被动式允许附加语 PP，如 (31)，而短被动式不允许。这又被 (32) 的语料例证明是错误的。

#ex(31)[
  普通话\
  #ig(([Zhangsan], [bei], [Lisi], [zai], [xuexiao], [pian-zou], [le.]), ([John], [bei], [Lee], [at], [school], [abduct], [pfv]))
  #excont[‘张三在学校被李四拐走了。’]
]

#ex(32)[
  普通话\
  #ig(([yi], [zhi], [laoshu], [bei], [zai], [jiujing], [zhong], [jinpao-le], [yi], [nian.]), ([one], [clf], [mouse], [bei], [at], [alcohol], [inside], [soak-pfv], [one], [year]))
  #excont[‘一只老鼠在酒精里泡了一年。’]
]

Her (2009) 提出的分析把 bei 视为一个三位谓词，要求三个题元角色，分别映射到 subj、obj 和 xcomp，其意义近似于 (33)。包括词汇范畴、词形和控制关系在内的词条见 (34)。注意连接题元角色与语法功能的操作是 𝛾；因此 (34) 中的 𝛾(θ̂) 指与逻辑主语相连接的语法功能。(↑obj) = (↑xcomp 𝛾(θ̂)) 因而表示 obj 控制 xcomp 中与 θ̂ 相连接的语法功能。典型 bei 句的 f-结构如 (35) 所示。

#ex(33)[
  *bei* 〈x　y　z〉：x 受到 y 的不利影响，其方式由 z 描写
]

#ex(34)[
  #grid(columns: (auto, auto, 1fr), column-gutter: 1.2em, align: (left+top, left+top, left+top),
    [_bei_], [V],
    [#grid(columns: (1fr,), row-gutter: 0.28em,
      [(↑pred) = ‘bei〈subj obj xcomp〉’],
      [(↑subj) = (↑xcomp topic)],
      [(↑obj) = (↑xcomp 𝛾(θ̂))],
      [¬(↑obj) ⇒ (↑obj pred) = ‘pro’]
    )]
  )
]

#ex(35)[
  普通话\
  #ig(([na], [jian], [fangzi], [bei], [(Lisi)], [chai-le.]), ([that], [clf], [house], [bei], [Lee], [demolish-pfv]))
  #excont[‘那栋房子（被李四）拆了。’]
  #v(0.2em)
  #align(center)[
    #fs(
      ("pred", "‘bei〈subj obj xcomp〉’"),
      ("subj", [#fs(("pred", "‘house’"))]),
      ("obj", [‘Lee’ / [pred ‘pro’]]),
      ("xcomp", [#fs(
        ("topic", [□]),
        ("pred", "‘demolished〈subj〉’"),
        ("subj", [□])
      )])
    )
  ]
]

在 (35) 中，(↑obj)——要么是显性施事 Lee，要么是隐性代词——负责以 (↑xcomp) 所描写的方式不利地影响 (↑subj)（房子），即房子被拆毁。注意 (↑subj) 控制 xcomp 中的 topic，而 topic 与 subj 有照应联系，由虚线表示。矩阵主语“房子”也是嵌入小句的主语，该嵌入小句在性质上是被动的。下面给出一个非规范例子 (36)，同时展示其 c-结构和 f-结构。

#block(breakable: false)[
#ex(36)[
  普通话\
  #ig(([juzi], [bei], [(ta)], [bo-le], [pi.]), ([orange], [bei], [3sg], [peel-pfv], [peel]))
  #excont[‘橘子（被他）剥了皮。’]
  #v(0.2em)
  a. c-结构：\
  #align(center)[
    #ctreebox(above: 0.1em, below: 0.1em, ctree((
      [IP],
      ([NP], [juzi]),
      ([VP],
        ([V], [bei]),
        ([(NP)], [ta]),
        ([VP], ([V], [bo-le]), ([NP], [pi])))
    )))
  ]
  #v(0.15em)
  b. f-结构：\
  #align(center)[
    #fs(
      ("pred", "‘bei〈subj obj xcomp〉’"),
      ("subj", [#fs(("pred", "‘orange’"))]),
      ("obj", [3sg / [pred ‘pro’]]),
      ("xcomp", [#fs(
        ("topic", [□]),
        ("pred", "‘peel〈subj obj〉’"),
        ("subj", [□]),
        ("obj", [#fs(("pred", "‘peel’"))])
      )])
    )
  ]
  #align(center)[#text(size: 8.0pt)[控制：(↑subj) → topic，(↑obj) → subj；照应：topic ⇢ obj]]
]
]

在 (36) 中，(↑obj) 同样是显性或隐性的，负责以 (↑xcomp) 所描写的方式不利地影响 (↑subj)（橘子），即橘子被剥了皮。注意 (↑subj) 控制 xcomp 中的 topic，而 (↑obj) 控制 xcomp 中的 subj。在 xcomp 内部，topic 与 obj 有照应联系。

基于这一解释，Her (2009) 主张 bei 结构是把字句的被动对应结构，而不是规范主动句。因此，ba 同样是一个三位谓词，如 (37) 所示，其词条见 (38)。所以 (39) 的例子是被动式 (36) 的主动对应句。关于普通话把字句的 LFG 分析，另见 Bender (2000)。

#ex(37)[
  *ba* 〈x　y　z〉：x 以 z 所描写的方式影响 y
]

#ex(38)[
  #grid(columns: (auto, auto, 1fr), column-gutter: 1.2em, align: (left+top, left+top, left+top),
    [_ba_], [V],
    [#grid(columns: (1fr,), row-gutter: 0.28em,
      [(↑pred) = ‘ba〈subj obj xcomp〉’],
      [(↑obj) = (↑xcomp topic)],
      [(↑subj) = (↑xcomp 𝛾(θ̂))]
    )]
  )
]

#block(breakable: false)[
#ex(39)[
  普通话\
  #ig(([ta], [ba], [juzi], [bo-le], [pi.]), ([3sg], [ba], [orange], [peel-pfv], [peel]))
  #excont[‘他把橘子剥了皮。’]
  #v(0.2em)
  a. c-结构：\
  #align(center)[
    #ctreebox(above: 0.1em, below: 0.1em, ctree((
      [IP],
      ([NP], [ta]),
      ([VP],
        ([V], [ba]),
        ([NP], [juzi]),
        ([VP], ([V], [bo-le]), ([NP], [pi])))
    )))
  ]
  #v(0.15em)
  b. f-结构：\
  #align(center)[
    #fs(
      ("pred", "‘bei〈(↑subj),(↑obj),(↑xcomp)〉’"),
      ("subj", [#fs(("pred", "‘orange’"))]),
      ("obj", [3sg]),
      ("xcomp", [#fs(
        ("topic", [□]),
        ("pred", "‘peel〈subj obj〉’"),
        ("subj", [□]),
        ("obj", [#fs(("pred", "‘peel’"))])
      )])
    )
  ]
  #align(center)[#text(size: 8.0pt)[控制：(↑subj) → subj，(↑obj) → topic；照应：topic ⇢ obj]]
]
]

在 (39) 中，(↑subj)（他）负责以 (↑xcomp) 所描写的方式影响 (↑obj)（橘子），即他从橘子上剥了皮。注意 (↑subj) 控制 xcomp 中的 subj，而 (↑obj) 控制 xcomp 中的 topic，topic 又反过来与 obj 有照应联系。

总之，ba 和 bei 都被当作三位谓词。前者以致使者为 subj、受影响者为 obj、描写所导致事件的主动命题为 xcomp；后者以受影响者为 subj、致使者为 obj、描写所导致事件的被动命题为 xcomp。因此，在这个意义上，bei 结构是把字句的被动对应结构。

关于普通话非人称被字句（impersonal BEI-passive）的讨论，另见 Yang (2020)。

#subsec[粤语]

Chow (2019) 讨论了粤语被动结构的若干方面。尽管粤语与普通话共享一个语音上相似的被动语素 bei（二者仅声调不同），但一个明显的形态句法差异是：普通话中 bei 后面的 NP 是可选的 (40a)，而粤语中则是必需的 (40b)。换言之，上一节讨论的“短被动式”在粤语中不允许。即使在无施事被动式中，NP jan ‘人’也必须跟在 bei 后面。

#ex(40)[
  a. 普通话\
  #ig(([Zhangsan], [bei], [(Lisi)], [daa-le.]), ([Zhangsan], [bei], [Lisi], [hit-pfv]))
  #excont[‘张三（被李四）打了。’]
  #v(0.15em)
  b. 粤语\
  #ig(([Siuming], [bei], [\*(jan)], [daa.]), ([Siuming], [pass], [people], [hit]))
  #excont[‘小明被人打了。’]
]

据此，Chow (2019) 论证说，粤语的被动化涉及主语与一个斜格宾语（非核心论元）相连接（Bresnan 1982c; Chow 2019: 232）。研究还表明，与 Kit (1998) 和 Her (2009) 对普通话 bei 的分析不同，粤语 bei 是一个“不取论元且非谓词性”的 coverb（Chow 2019: 186），它向 f-结构贡献一个 (↑voice)=pass 特征。

与 Her (2009) 类似，Chow (2019) 承认被动结构中的矩阵主语与 topic 角色相连接。事实上，同一命题内容可以由主动结构、 “直接”或规范被动结构 (41a)，或“间接”被动结构 (41b) 来表达，取决于要表达的信息结构。在规范被动结构中，整个主题 NP 被话题化——它表达为主语。然而，在“间接”被动结构中，被话题化的是主题 NP 的领属者——领属者与主语相连接。

#ex(41)[
  粤语\
  a. “直接”或规范被动式\
  #ig((
    ([\[Can saang gaa ce\]], [bei], [tungsi], [zong-laan], [zo.]),
    ([Mr. Chan], [clf], [car], [pass], [colleague], [crash-broken], [pfv])
  ))
  #excont[‘陈先生的车被同事撞坏了。’]
  #v(0.15em)
  b. “间接”被动式\
  #ig((
    ([\[Can saang\]], [bei], [tungsi], [zong-laan], [zo], [\[gaa ce\].]),
    ([Mr. Chan], [pass], [colleague], [crash-broken], [pfv], [clf], [car])
  ))
  #excont[‘陈先生的车被同事撞坏了（陈先生受了影响）。’]
]

从语义上说，主语必须受到不利影响，间接被动式才可接受。Chow (2018, 2019) 提出，要使间接被动结构 [np1 bei2 np2 v np3] 获得允准，必须向结构引入一个额外的不利角色（malefactive role），且该角色必须是话题。由于篇幅所限，我们在此结束讨论，请感兴趣的读者参阅这些研究。

#sec[与格交替]

与格交替以及双及物结构在汉语语言学文献中已有广泛讨论。除了其他语言中常见的语序变异和引入应用宾语的机制（如 Bresnan et al. 2007）之外，分析普通话与格交替的挑战还涉及词汇形式 gei ‘给’的位置和语法地位（如 Chao 1968, Zhu 1982）。本节讨论只聚焦普通话，因为粤语中没有与格交替（Lam 2008）。

#ex(42)[
  普通话中含 gei 的双及物结构（42a、42c 和 42d 取自 Huang & Ahrens 1999）\
  a. subj gei io v do\
  b. subj do v (gei) io\
  c. subj v (gei) io do\
  d. subj v do gei io
]

(42d) 的模式将被视为 gei ‘给’在语义上最透明的语序。不过应当注意，是否存在明显占优势的规范语序并不清楚（Yao & Liu 2010）。在双及物结构中，gei 引入 io 作为主题 do 所移向的目标。文献中对 gei 的语法地位有几种不同看法：gei 是 (i) 动词，与结构中的另一个动词构成连动结构；(ii) 副动词/介词，在结构中标记 io。动词/介词之争在汉语语言学文献中很常见，并已应用于若干分布相似的其他词项。两种解释一般都能充分描写 (42a) 和 (42d) 的模式。而 (42b) 和 (42c) 中 gei 可选、且可选性取决于 V 的模式，则引发了针对双及物结构的专门争论（如 Chao 1968, Li & Thompson 1981, Cheng & Huang 1988）。Huang & Ahrens (1999) 观察到，本身不含转移意义的动词（如 ti ‘踢’、bian ‘编织’）通常要求 gei 出现，而在含有固有转移意义的动词结构中，gei 可能是可选的（如 song ‘赠送、送’、zhu ‘借给’、mai ‘卖’和 gei ‘给’）。这表明紧跟在动词后的 gei 是一个词干，向动词的论元结构引入一个应用目标角色。这一解释已被纳入 Huang (1993a) 的普通话 LMT。复合词解释也被若干基于构式语法的解释采用（如 Ahrens 1995, Zhang 1999, Liu 2006）。Huang (1993a) 论证说，动词后的 gei 是复合谓词的一部分，涉及一条向论元结构引入额外目标角色的形态词汇规则。该研究还观察到，英语和汉语与格结构之间存在显著对立——在普通话被动结构中，主题可以成为 subj，但目标不可以。

#ex(43)[
  a. Mary gave John a book.\
  b. John was given a book by Mary.\
  c. A book was given to Mary by John.
]

#ex(44)[
  普通话（改编自 Huang 1993a: example 22）\
  a. #ig(([Zhangsan], [ti-\*(gei)], [Lisi], [yi], [ge], [qiu.]), ([Zhangsan], [kick-gei], [Lisi], [one], [clf], [ball]))
  #excont[‘张三踢给李四一个球。’]
  #v(0.15em)
  b. #ig(([\*Lisi], [(bei], [Zhangsan)], [ti-gei-le], [yi], [ge], [qiu.]), ([Lisi], [bei], [Zhangsan], [kick-gei-pfv], [one], [clf], [ball]))
  #v(0.15em)
  c. #ig(([nei], [ge], [qiu], [(bei], [Zhangsan)], [ti-gei-le], [Lisi.]), ([that], [clf], [ball], [bei], [Zhangsan], [kick-gei-pfv], [Lisi]))
  #excont[‘那个球被张三踢给了李四。’]
]

总之，这种把 V-gei 复合词分析为添加一个应用目标角色的解释，说明了目标角色在题元等级（Thematic Hierarchy）上较低的可及性，并预测目标角色在普通话被动结构中不能与 subj 相连接。

关于普通话与格交替的另一种分析，另见 Her (2006a)。

#sec[复合词]

复合构词在汉语中是能产的形态词汇过程（Hsieh et al. 2022）。普通话已知至少有以下几种可以引入新谓词—论元结构的复合词类型：(i) 主谓（SV）复合词；(ii) 动宾（VO）复合词；(iii) 动结（VR）复合词；(iv) 动动（VV）复合词。本节分别在 6.1—6.2 节和 6.3 节介绍 LFG 对结果复合词和动宾复合词的处理。

#subsec[早期普通话复合词的 LFG 研究]

Chao (1968) 已观察到，汉语的若干显著语法特征与复合词的普遍存在有关：(i) V+N 复合词往往不能直接再带一个宾语；(ii) 复合词中的名词即使是一个次词汇单位也常常可以分离（Chao 1968 称为“离子化” ionisation）；(iii) 可分离复合词允许一定程度的内部修饰，在某些情况下，宾语可以出现在非规范位置。LFG 文献中最早发表的普通话研究，如 Huang (1985, 1986, 1988, 1990)，旨在解释这些可分离复合词及其非规范宾语位置。

Huang (1990) 对普通话动宾复合词作出解释。一个特别值得注意的例子是成语组块 chi cu ‘吃醋’，由词汇动词 chi ‘吃’和名词 cu ‘醋’构成。该组块是一个非组合性复合词，因为只有 V 和 N 都出现在句子中时，整体意义才可获得。有趣且具挑战性的事实是，复合词中的 V 和 N 可以被下面的例子中的 de 分开：

#ex(45)[
  普通话\
  #ig(([Sanbai], [conglai], [bu], [chi], [Yunniang], [de], [cu.]), ([Sanbai], [ever], [neg], [eat], [Yunniang], [de], [vinegar]))
  #excont[‘三百从来不吃云娘的醋。’]
]

Huang (1990) 用词汇不连续性来解释可分离复合词——动词和可分离名词都对整体解释贡献信息。下标标记该形式作为成语成分的用法。注意 pred 与名词相关联，而约束等式确保非组合性意义只有在形式 chi 也出现在句子中时才可获得。

#ex(46)[
  a. #grid(columns: (auto, auto, 1fr), column-gutter: 1.0em, align: (left+top, left+top, left+top),
    [_chi₂_], [V],
    [(↑vmorf) = chi]
  )
  #v(0.15em)
  b. #grid(columns: (auto, auto, 1fr), column-gutter: 1.0em, align: (left+top, left+top, left+top),
    [_cu₂_], [N],
    [#grid(columns: (1fr,), row-gutter: 0.28em,
      [(↑pred) = ‘be.jealous〈subj obl〉’],
      [(↑vmorf) =#sub[𝑐] chi],
      [(↑cl) = de]
    )]
  )
]

Huang (1990) 进一步表明，这一提议成功解释了复合词出现于其中的各种结构，包括话题化。这个例子说明了如何用简单的词汇规则捕捉复杂结构。

#subsec[粤语中的动宾复合词]

粤语中也有动宾复合词。如上一节所讨论，并如 Bodomo et al. (2017) 等所观察到的，分析动宾复合词的挑战在于：它们看起来是词汇性的，因为其意义常常是非组合性的，依赖于某个 V 和某个特定 N 的共现；但与此同时，它们又看起来是短语性的，因为其他成分可以清楚地插入 V 和 N 之间：

#ex(47)[
  粤语\
  a. #ig(([jau-seoi]), ([swim-water]))
  #excont[‘游泳’]
  #v(0.15em)
  b. #ig(([ngo], [jau-zo], [zan], [seoi.]), ([1sg], [swim-pfv], [for.a.while], [water]))
  #excont[‘我游了一会儿泳。’（Bodomo et al. 2017: 389, ex. 18）]
]

Bodomo et al. (2017) 把 seoi ‘水’当作句法宾语，其形式是获得目标意义所强制要求的（因此下文中 obj 下的 form 特征），但它不是由 PRED 次范畴化的，因为动宾复合词 jau-seoi ‘游泳’在 a-结构上只要求一个施事论元，而 seoi ‘水’在复合词中是非题元的（Bodomo et al. 2017: 389）：

#ex(48)[
  #align(center)[
    #fs(
      ("pred", "‘swim〈subj obj〉’"),
      ("subj", [#fs(
        ("pred", "‘pro’"),
        ("num", "sg"),
        ("pers", "1")
      )]),
      ("asp", "pfv"),
      ("obj", [#fs(("form", "seoi"))]),
      ("adj", "{ [pred ‘zan’] }")
    )
  ]
]

Bodomo et al. (2017) 也把这一分析应用于普通话动宾复合词。Che & Bodomo (2018) 讨论普通话动宾复合词以及成语，并对动宾复合词采用复合谓词分析。

复合谓词路径也被提议用于分析汉语中常见的连动结构。关于粤语中涉及受益者角色的连动结构的句法与语义解释，见 Bodomo et al. (2003)。

#subsec[结果复合词]

汉语结果复合词涉及两个动词的并合及其谓词论元结构的合并。它们被称为结果复合词（VR），因为第一个动词表示动作，第二个动词通常指所导致的结果。先前研究发现，两个动词都对复合词的论元结构有贡献。Li (1990) 提出一种基于结构的解释，允许大多数可能的谓词—论元结构，但未能从其他可能性中选出正确解读。Huang & Lin (1992) 假设普通话 VV 复合词表示复合事件结构，复合谓词的形成可以通过基于原型论元模板的形态词汇映射来解决。Li (1995) 基于致使等级（causative hierarchy）提出另一种解释。Her (2004, 2007) 则通过整合 LMT 的统一映射原则提出 LFG 解释。

Her (2004, 2007) 的解释聚焦于第一个 V 有一个或两个论元、而第二个 V 只有一个论元的情况。此外，假设 VR 复合词有两个论元。因此，存在每个动词各贡献一个论元的情况，也存在更复杂的情况：来自第二个动词的论元可以与及物动词的第一个或第二个论元合并，如 (50) 中的 niu ‘拧’。两种论元合并情形见 (49)。

#ex(49)[
  V-V 结果复合\
  #grid(columns: (auto, auto, auto), column-gutter: 0.6em, align: (left, left, left),
    [V#sub[1]〈x　y〉 + V#sub[2]〈z〉 →], [(i)], [〈x　y-z〉],
    [], [(ii)], [〈x-z　y〉]
  )
]

鉴于结果复合词是及物的，因而是二位谓词，V2 的单个角色必须加入 V1 的两个角色之一，形成一个复合角色。从逻辑上可得 (49) 所示的两种可能性，但实际观察到三种论元—功能连接模式，如 (50)—(52) 所示。还应注意，除 (51) 外，都得到致使解读。

#ex(50)[
  普通话；致使\
  #ig(([Lisi], [niu-gan-le], [maojin.]), ([Lee], [wring-dry-pfv], [towel]))
  #excont[‘李四把毛巾拧干了。’]
  #v(0.15em)
  #grid(columns: (auto, auto), column-gutter: 1.4em, row-gutter: 0.08em, align: center,
    [x], [y-z],
    [↓], [↓],
    [subj], [obj],
    [Lee], [towel]
  )
]

#ex(51)[
  普通话；非致使\
  #ig(([Zhangsan], [chi-yan-le], [zhe], [zhong], [dongxi.]), ([John], [eat-tired.of-pfv], [this], [kind], [stuff]))
  #excont[‘张三吃腻了这种东西。’]
  #v(0.15em)
  #grid(columns: (auto, auto), column-gutter: 1.4em, row-gutter: 0.08em, align: center,
    [x-z], [y],
    [↓], [↓],
    [subj], [obj],
    [John], [stuff]
  )
]

#ex(52)[
  普通话；致使\
  #ig(([zhe], [zhong], [dongxi], [hui], [chi-si], [ni.]), ([this], [kind], [stuff], [will], [eat-dead], [2sg]))
  #excont[‘这种东西会把你吃死。’]
  #v(0.15em)
  #grid(columns: (auto, auto), column-gutter: 1.4em, row-gutter: 0.08em, align: center,
    [x-z], [y],
    [↘], [↙],
    [subj], [obj],
    [stuff], [you]
  )
]

Her (2007) 的结果复合词规则见 (53)。

#ex(53)[
  V-V 结果复合\
  #grid(columns: (auto, auto), column-gutter: 0.6em, row-gutter: 0.2em, align: (left+top, left+top),
    [V#sub[caus]〈x　y〉 + V#sub[res]〈z〉 → V#sub[caus]V#sub[res]〈𝛼𝛽〉], [其中 〈𝛼𝛽〉#super[∗] =],
    [(i)], [〈x　y-z〉],
    [(ii)], [〈x#sub[\[caus\]]　y　-z#sub[\[af\]]〉],
    [(iii)], [〈x-z　y〉],
    [(iv)], [〈x　-z#sub[\[af\]]　y#sub[\[caus\]]〉]
  )
  #v(0.15em)
  #text(size: 8.4pt)[\* 未被抑制的 z 与另一个未被抑制的角色分别获得 [af] 和 [caus]。]
]

借助这些规则以及一个修改版的 LMT，可以解释 V〈x y〉 与 V〈x〉 组合的结果复合词的所有可能解读。详见 Her (2007)。

#sec[词汇映射理论与处所倒装]

LFG 关键地坚持激进词汇主义（radical lexicalism；Karttunen 1989），把语法操作视为心理表征的词汇信息的投射与合一（Bresnan 1982b）。语序变异和交替不由转换规则解释，而由概念结构信息到 c-结构的心理表征的投射与合一解释。关于 LFG 架构的讨论，见 Belyaev 2023a [本卷] 和 Belyaev 2023b [本卷]。

将词汇映射理论（LMT）引入 LFG，以语法功能推导词汇化论元结构，对于该理论解释概念驱动的词汇化至关重要。它还提供了一种优雅的方式来解释语序和其他类型学变异。LMT 制定规则，捕捉概念化事件结构如何被词汇化为论元结构，以中介到功能结构的映射（Bresnan & Kanerva 1989, Alsina 1993）。Huang (1993a) 提出了一个适用于普通话的调整版 LMT，沿用先前的假设：映射由题元等级决定，并采用语法功能的固有分类与默认分类理论。这些调整既考虑了纳入 Dowty (1991) 的原型角色（Proto-role）属性的理论关切，也考虑到了捕捉普通话中若干非典型论元实现模式的需要。这些模式包括范围/度量 NP 的实现 (54a)，以及在呈现句中用时间/处所 NP 而非虚代词充当主语 (54b)。

#ex(54)[
  普通话\
  a. #ig(([Ta], [ti-le], [wo], [yi], [jiao.]), ([3sg], [kick-pfv], [1sg], [one], [foot]))
  #excont[‘他踢了我一脚。’]
  #v(0.15em)
  b. #ig(([Qiangshang], [gua-le], [ji], [fu], [hua.]), ([wall.top], [hang-pfv], [several], [clf], [painting]))
  #excont[‘墙上挂着几幅画。’]
]

Huang 还提供证据表明，在词汇化复合词、成语组块和双及物动词中，GOAL 角色在题元等级上低于 THEME 角色。因此，普通话的题元等级被修订为 (55) 所示。语法功能的固有分类与默认分类 (57a) 也稍作修改，以简化特征指派，并容纳普通话的处所倒装结构。

#ex(55)[
  普通话的题元等级（Huang 1993a）\
  ag > ben/mal > instr > th/pat > exp/goal > loc/dom
]

Huang & Her (1998) 和 Her (2010) 提出了一个简化的 LMT。该提议保留普遍题元等级，并假设形态词汇操作可以取代主语条件。注意两个提议采用不同途径来容纳普通话数据。Huang (1993a) 修订了题元等级，但保留了语法功能的固有分类与默认分类；而 Her (2010) 保留了题元等级 (56)，但调整了 ±𝑟(estricted) 和 ±𝑜(bjective) 规定的标准。这些不同提议旨在解释汉语中若干重要概括，其中一些将在下文讨论。

#ex(56)[
  普通话的题元等级（Her 2010）\
  ag > ben > go/exp > inst > pt/th > loc
]

就分类而言，[−] 值被认为比 [+] 值标记性更低，因而在等级上被赋予更高位置。Her (2010) 还假设 [−𝑟]（无限制）比 [−𝑜]（非宾语性）标记性更低，因为 [−𝑟] 语法功能不限于特定论元角色；Huang (1993a) 没有作出同样假设。

#ex(57)[
  语法功能的标记性等级：\
  a. subj ([−𝑟, −𝑜]) > obj ([−𝑟, +𝑜]) / obl𝜃 ([+𝑟, −𝑜]) > obj𝜃 ([+𝑟, +𝑜])（Huang 1993b）\
  b. subj ([−𝑟, −𝑜]) > obj ([−𝑟, +𝑜]) > obl𝜃 ([+𝑟, −𝑜]) > obj𝜃 ([+𝑟, +𝑜])（Her 2010）
]

关于发表于中文期刊的 LMT 介绍，另见 Fu (1993) 和 Pan (1997)。

处所倒装深受信息结构考量的影响（Bresnan 1989; Dalrymple 2001: 209）。它也被称为呈现句或存现句。Gu (1992, 1997) 假设普通话中可能参与处所倒装的大多数动词都源自及物动词。Pan (1996, 1997) 论证说，有必要根据动词上体标记 -le pfv 或 -zhe dur 的出现与否区分两类处所倒装。Huang et al. (1999) 表明，与处所倒装及呈现句相关的不同意义范围可以通过考虑构式意义与词汇意义的互动来解释。Cui & Yuan (2020) 提出存现句表现出作格性特征。

处所倒装给 LFG、特别是 LMT 带来的挑战是：如何把在题元等级上排名很低的处所角色映射到最显著的语法功能 subj。Bresnan & Kanerva (1989) 基于 Chicheŵa 数据，为呈现焦点结构提出了一条特殊默认规则。该规则假设处所短语带有焦点特征，并确保出现一个处所 [−𝑟] 论元。Bresnan (1994) 将该解释扩展到英语。然而，Huang & Her (1998) 表明，该提议不能解释普通话的处所倒装，特别是在涉及三位谓词（如 fang ‘放’）的结构中：

#ex(58)[
  普通话\
  a. #ig(([Lisi], [fang-qian], [zai], [zhuo-shang.]), ([Lisi], [place-money], [at], [table-top]))
  #excont[‘李四把钱放在桌上。’]
  #v(0.15em)
  b. #ig(([qian], [(Lisi)], [fang], [zai], [zhuo-shang.]), ([money], [Lisi], [placed], [at], [table-top]))
  #excont[‘钱（被李四）放在桌上。’]
  #v(0.15em)
  c. #ig(([zhuo-shang], [(Lisi)], [fang-le], [qian.]), ([table-top], [Lisi], [place-pfv], [money]))
  #excont[‘桌上（李四）放了钱。’]
]

关键在于，(58b) 和 (58c) 都被当作处所倒装结构。然而，有证据表明 (58b) 实际上涉及话题化，而不是处所倒装。第一，qian ‘钱’不是处所短语。第二，与公认的普通话处所倒装结构中的动词不同，(58b) 的动词不要求体标记 -zhe dur 或 -le prf 出现。因此，(58b) 中前置的 NP 可以被当作常规话题化短语，无需进一步规定。关于粤语处所倒装的讨论，另见 Lui (2020)。

#sec[量词与度量词]

普通话是数词量词语言的教科书式例子。作为一个词汇范畴，数词量词有两个次范畴：个体量词（sortal classifiers，C，又称 classifiers）与度量量词（mensural classifiers，M，又称 measure words）（Huang & Shi 2016）。C 和 M 的例子分别见 (59) 和 (60)（Her 2012b）。

#ex(59)[
  普通话\
  a. #ig(([san], [gen], [xiangjiao]), ([3], [clf], [banana]))
  #excont[‘3 根香蕉’]
  #v(0.12em)
  b. #ig(([yibai], [ben], [shu]), ([100], [clf], [book]))
  #excont[‘100 本书’]
  #v(0.12em)
  c. #ig(([shi], [pi], [ma]), ([10], [clf], [horse]))
  #excont[‘10 匹马’]
]

#ex(60)[
  普通话\
  a. #ig(([san], [da], [xiangjiao]), ([3], [m-dozen], [banana]))
  #excont[‘3 打香蕉’]
  #v(0.12em)
  b. #ig(([yibai], [xiang], [shu]), ([100], [m-box], [book]))
  #excont[‘100 箱书’]
  #v(0.12em)
  c. #ig(([shi], [qun], [ma]), ([10], [m-herd], [horse]))
  #excont[‘10 群马’]
]

C 和 M 一致地出现在数词（Num）之后、名词（N）之前，并且在这一位置上互相排斥，因为只能使用一个 C/M。汉语语言学文献中近乎一致的共识是给它们指派相同的短语结构。这个句法位置通常称为量词位置。关于汉语量词系统句法路径的综述，见 Jiang et al. (2022)；语义路径的综述见 Chen et al. (2022)。

然而，C 和 M 确实表现出一些差异（Chao 1968, Her 2017；另见 Huang 2015 的本体论解释）。在修饰方面，形容词无论出现在 C 之前还是之后，都修饰中心名词 N。因此 (61a) 和 (61b) 意义相同。然而，在含有 M 的名词结构中，形容词修饰紧邻其后的成分。因此在 (62a) 中，da ‘大’修饰 xiang ‘箱’，得到“一大箱苹果”的意义；而在 (62b) 中，da ‘大’修饰 pingguo ‘苹果’，得到“一箱大苹果”的意义（Her 2012b）：

#ex(61)[
  普通话个体量词\
  a. #ig(([yi], [da], [ke], [pingguo]), ([1], [big], [clf], [apple]))
  #v(0.12em)
  b. #ig(([yi], [ke], [da], [pingguo]), ([1], [clf], [big], [apple]))
  #excont[‘一个大苹果’]
]

#ex(62)[
  普通话度量量词\
  a. #ig(([yi], [da], [xiang], [pingguo]), ([1], [big], [m-box], [apple]))
  #excont[‘一大箱苹果’]
  #v(0.12em)
  b. #ig(([yi], [xiang], [da], [pingguo]), ([1], [m-box], [big], [apple]))
  #excont[‘一箱大苹果’]
]

C 与 M 的另一个差异是，前者具有固定数值，恰为 1，而 M 可以是除 1 以外的任何数值（数值的或非数值的），如 (63) 所示。在 (63) 中，K 是 C 或 M，k 是 K 的数学值。

#ex(63)[
  数学值中的 C/M 区分\
  [Num K̲ N] = [NUM × 𝑘 N]，其中当且仅当 𝑘 = 1 时 K = C，否则 K = M。
]

Her (2012b) 提供的 LFG 解释为 C/M 指派左分支 c-结构，如 (64) 所示，这与传统路径一致，而不同于近期推导句法所偏好的占主导地位的右分支结构。关于类型学及普通话内部视角的论证，见 Her (2017) 和 Her & Tsai (2020)。N、Num、C 和 M 的示例词条见 (65)。

#ex(64)[
  量词结构的统一左分支 c-结构\
  #align(center)[
    #ctreebox(above: 0.1em, below: 0.1em, ctree((
      [ ],
      ([Num], [#emph("san") #linebreak() #text(size: 7.6pt)[3]]),
      ([C/M], [\_ben/xiang\_ #linebreak() #text(size: 7.6pt)[C/M-box]]),
      ([N], [#emph("shu") #linebreak() #text(size: 7.6pt)[book]])
    )))
  ]
]

#ex(65)[
  示例词条\
  #grid(columns: (auto, auto, 1fr), column-gutter: 1.0em, row-gutter: 0.35em, align: (left+top, left+top, left+top),
    [a.], [_shu_], [N #linebreak() (↑pred) = ‘book’ #linebreak() (↑profilable) = {ben 本, ce 冊}],
    [b.], [_san_], [Num #linebreak() (↑card) = 3],
    [c.], [_ben_], [C/M #linebreak() (↑profiled) = ben 本],
    [d.], [_xiang_], [C/M #linebreak() (↑pred) = ‘box’]
  )
]

C 和 M 是单个词汇范畴 C/M 的两个次范畴。它们的差异位于 f-结构中。(65c) 中的 clf 没有 PRED，而 (65d) 中的 M 有 PRED；不过，C 具有特征 profiled，其值是每个 clf 所凸显或强调的本质属性。一个名词只能有一个或多个本质特征得到凸显，因此可以与多于一个 C 共现，但作为形式要求，一次只能出现一个。例如在 (65a) 中，shu ‘书’通常搭配量词 ben，但 ce 也是一个选项，这由特征 profilable 解释，该特征以一个集合 {BEN, CE} 作为值。相关的带标注短语结构规则见 (66)。

#ex(66)[
  量词结构的带标注短语结构规则\
  #grid(columns: (1.2em, 1fr), column-gutter: 0.25em, row-gutter: 0.3em, align: (left+top, left+top),
    [a.], [NP ⟶ ... C/MP ... N #linebreak() #h(1.4em) (↓pred) ⇒ (↑quantifier)=↓ #linebreak() #h(1.4em) ¬(↓pred) ⇒ {↑=↓, (↓profiled) ∈#sub[𝑐] (↑profilable)} #linebreak() #h(1.4em) N #linebreak() #h(1.4em) ↑=↓],
    [b.], [C/MP ⟶ ... Num ... C/M #linebreak() #h(1.4em) Num #linebreak() #h(1.4em) ↑=↓ #linebreak() #h(1.4em) C/M #linebreak() #h(1.4em) ↑=↓ #linebreak() #h(1.4em) ((↑card)=1)]
  )
]

(66) 中的记号“A ⇒ B”表示“如果 A，则 B”。因此，在一个 C/MP 中，如果它有 pred，表明它是 M，那么该信息进入量词功能；如果它没有 pred，表明它是 C，那么它作为与 N 共同的中心词（co-head），其 profiled 值必须是 N 的 profilable 值集合的成员。含一个 clf 和一个 M 的两个名词短语的 c-结构和 f-结构分别见 (67) 和 (68)。

#block(breakable: false)[
#ex(67)[
  普通话\
  #ig(([zhongzhong-de], [san], [da], [ben], [hou], [shu]), ([heavy-de], [3], [big], [clf], [thick], [book]))
  #excont[‘三本又重又大又厚的书’]
  #v(0.2em)
  #align(center)[
    #ctreebox(above: 0.1em, below: 0.1em, ctree((
      [ ],
      ([CMP #linebreak() #text(size: 7.2pt)[↑=↓]],
        ([MOD], [#emph("zhongzhongde") #linebreak() #text(size: 7.6pt)[heavy]]),
        ([Num], [#emph("san") #linebreak() #text(size: 7.6pt)[three]]),
        ([MOD], [#emph("da") #linebreak() #text(size: 7.6pt)[big]]),
        ([CM], [#emph("ben") #linebreak() #text(size: 7.6pt)[C]])
      ),
      ([NP #linebreak() #text(size: 7.2pt)[↑=↓]],
        ([MOD], [#emph("hou") #linebreak() #text(size: 7.6pt)[thick]]),
        ([N], [#emph("shu") #linebreak() #text(size: 7.6pt)[book]])
      )
    )))
  ]
  #v(1.0em)
  #align(center)[
    #fs(
      ("pred", "book"),
      ("profiled", "ben 本"),
      ("profilable", "{ben 本, ce 冊}"),
      ("card", "3"),
      ("adjuncts", "{ ‘heavy’, ‘big’, ‘thick’ }")
    )
  ]
]
]

#block(breakable: false)[
#ex(68)[
  普通话\
  #ig(([zhongzhong-de], [san], [da], [xiang], [hou], [shu]), ([heavy-de], [3], [big], [m-box], [thick], [book]))
  #excont[‘三大箱又重又厚的书’]
  #v(0.2em)
  #align(center)[
    #ctreebox(above: 0.1em, below: 0.1em, ctree((
      [ ],
      ([CMP #linebreak() #text(size: 7.2pt)[(↑quantifier)=↓]],
        ([MOD], [#emph("zhongzhongde") #linebreak() #text(size: 7.6pt)[heavy]]),
        ([Num], [#emph("san") #linebreak() #text(size: 7.6pt)[three]]),
        ([MOD], [#emph("da") #linebreak() #text(size: 7.6pt)[big]]),
        ([CM], [#emph("xiang") #linebreak() #text(size: 7.6pt)[M-box]])
      ),
      ([NP #linebreak() #text(size: 7.2pt)[↑=↓]],
        ([MOD], [#emph("hou") #linebreak() #text(size: 7.6pt)[thick]]),
        ([N], [#emph("shu") #linebreak() #text(size: 7.6pt)[book]])
      )
    )))
  ]
  #v(1.0em)
  #align(center)[
    #fs(
      ("pred", "book"),
      ("adjuncts", "{ ‘thick’ }"),
      ("profilable", "{ben 本, ce 冊}"),
      ("card", "3"),
      ("quantifier", [#fs(
        ("pred", "‘box’"),
        ("card", "3"),
        ("adjuncts", "{ ‘heavy’, ‘big’ }")
      )])
    )
  ]
]
]

c-结构与 f-结构的并行架构允许 C 和 M 属于同一句法范畴，因此 (67) 和 (68) 共享相同的 c-结构；而它们的差异则在 f-结构中得到捕捉：clf 作为名词性构式的共同中心词，M 作为量词短语的中心词。

关于含量词和度量词的普通话名词短语的 c-结构与 f-结构的不同提议，见 Börjars et al. (2018)；关于普通话中的种类量词和事件量词的讨论，见 Huang & Ahrens (2000)。

#sec[其他性质与现象]

汉语中还有许多其他显著的性质与现象，在汉语分析的大量 LFG 文献中也有相关研究。然而，由于篇幅和范围所限，本章无法详细讨论所有这些内容。本节希望能为其中一些研究提供线索。普通话疑问句的句法在 Shiu & Huang (1989) 和 Huang (1993b) 中得到研究。普通话中的关系化与话题化现象在 Huang (1992) 中得到研究，作者提出了功能不确定性分析（Kaplan & Zaenen 1989）。Huang (1988) 分析普通话的“领属主语”，而 Huang (1990) 对普通话的领属宾语结构给出 LFG 解释，表明这些结构如何表现出词汇不连续性。Chief (1996) 探讨普通话反身动词的 LFG 解释。Dong (2016) 提供普通代人词的 LFG 分析。Lam (2020) 考察普通话中的照应控制与功能控制。Che (2014) 是对普通话小品词的研究。

#sec[LFG 在中文自然语言处理中的应用]

LFG 在中文自然语言处理的发展中发挥了重要作用。1989 年，在中国计算语言学发端之际，Joan Bresnan、Ronald Kaplan、Lauri Karttunen 和 Annie Zaenen 访问台湾，产生了持久影响（Bresnan 1989）。直接成果之一是基于信息格语法（Information-based Case Grammar, ICG, Chen & Huang 1990），这是第一部综合了 LFG 与 HPSG 特征的汉语综合语法。Her et al. (1991) 和 Her (1995) 描述了一个基于规则的英汉商业机器翻译系统，其分析、转换和生成都基于 LFG。该系统后来被 Apptek（https://www.apptek.com/）收购，并扩展到多语言对及许多其他自然语言处理应用。Kit (1992, 1993a,b) 和 Kit & Webster (1992) 也是最早将 LFG 假设应用于汉语分析的研究之一。Webster & Kit (1995) 描述了使用“汉语词汇功能语法（C-LFG）”分析器分析文本中的简单句。Sun (2001) 概述了 LFG 在汉语中的计算实现。Fang & King (2007) 提供一个供机器使用的普通话 LFG 语法。Guo et al. (2008) 描述基于 LFG 的汉语生成，而 Burke et al. (2004) 和 Guo (2009) 描述基于 LFG 的汉语树库。Chief et al. (2000) 提出一种基于语料库的汉语同义词分析方法。Jiang et al. (2018) 按照 PARSEME 的范式标注汉语轻动词构式，PARSEME 是一个基于 LFG 及其他理论框架构建的平台。

#sec[结语：LFG 与汉语语言学]

自 Huang (1985) 以来，LFG 的假设已被应用于汉语族语言中若干语法现象的研究。许多基于 LFG 的汉语研究对汉语语言学产生了重要影响。Huang & Mangione (1985) 是最早的汉语 LFG 论文之一，启发了 Huang (1988) 对普通话结果动词构式中 V1 与 V2 地位的处理，并引发了长期争论。有趣的是，最初由 Huang & Mangione (1985) 提出的“V2 作矩阵动词”分析，正逐渐成为可能的共识。同样，LFG 的功能不确定性使得无需抽象层级和移位即可透明地解释普通话长距离依存（Huang 1992）。Huang (1993a) 首次把“应用结构”（applicatives）这一概念引入普通话，并在过去 20 年中引发了汉语语言学中许多有趣的讨论。LFG 对汉语话题与主语功能的研究（Huang 1989a, Tan 1991, Her 1991）为汉语中持续进行的话题/主语之争作出了贡献。LFG 研究也为理解汉语中的 ba 和 bei 结构提供了关键洞见（如 Her 1989, Bender 2000, Her 2009），特别是在把 ba 和 bei 当作主要谓词方面。汉语复合词表现出词汇非组合性与短语组合性（如可分离复合词）这一看似两难的问题，可以通过采用 LFG 的假设直接处理。这也许是汉语 LFG 文献中受到关注最多的主题之一，包括但不限于 Huang (1990)、Huang & Lin (1992)、Her (1996, 1997) 和 Bodomo et al. (2017)。

对汉语族语言的解释也为 LFG 框架的发展作出了贡献。Shiu & Huang (1989) 是最早对句子附着词（如普通话疑问助词）作出 LFG 解释的著作之一。Huang (1992, 1993b) 应用功能不确定性概念解释普通话数据。Her (2006b) 将互动与最优性概念引入 LMT。Her (2012a,b) 提供了量词系统的完整解释。最后，Bodomo (2001) 及其同事对粤语和壮语的研究增加了 LFG 研究的类型学多样性。

#sec[致谢]

我们感谢审稿人提出的建设性意见，这些意见在很多方面帮助改进了本章。所有剩余错误由我们负责。

#sec[缩写]

除《莱比锡标注规范》（Leipzig Glossing Conventions）中的缩写外，本章还使用以下缩写。

#grid(columns: (auto, 1fr), column-gutter: 1.0em, row-gutter: 0.34em, align: (left+top, left+top),
  [exp], [experiential（经历体）],
  [m], [measure word（度量词）],
  [prt], [particle（小品词）],
  [zai], [marker meaning ‘now’ or ‘at the moment’（表示“现在”或“此刻”的标记）]
)

#refhead()

#refitem[Ahrens, Kathleen. 1995. The meaning of the double object construction in Mandarin. In Jose Camacho & Lina Choueiri (eds.), Proceedings of the Sixth North American Conference on Chinese Linguistics, vol. 1, 1–10. Los Angeles: GSIL, University of Southern California.]

#refitem[Alsina, Alex. 1993. Predicate composition: A theory of syntactic function alternations. Stanford: Stanford University. (Doctoral dissertation).]

#refitem[Belyaev, Oleg. 2023a. Core concepts of LFG. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 23–96. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185936.]

#refitem[Belyaev, Oleg. 2023b. Introduction to LFG. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 3–22. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185934.]

#refitem[Bender, Emily M. 2000. The syntax of Mandarin Bă: Reconsidering the verbal analysis. Journal of East Asian Linguistics 9(2). 105–145.]

#refitem[Bodomo, Adams. 2001. LFG and the analysis of Chinese: Introduction to the workshop. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’01 conference, 353–358. Stanford: CSLI Publications.]

#refitem[Bodomo, Adams. 2011. Reflexivity without apparent marking: The case of Mashan Zhuang. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’11 conference, 68–88. Stanford: CSLI Publications.]

#refitem[Bodomo, Adams, Olivia S.-C. Lam & Natalie S. S. Yu. 2003. Double object and serial verb benefactive constructions in Cantonese. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’03 conference, 59–74. Stanford: CSLI Publications.]

#refitem[Bodomo, Adams & Sophia Yat-Mei Lee. 2003. On the function COMP in Cantonese. Journal of Chinese Linguistics Monograph Series 19. 96–116.]

#refitem[Bodomo, Adams & Kang Kwong Luke. 2003. Lexical-functional grammar analysis of Chinese. Journal of Chinese Linguistics 19.]

#refitem[Bodomo, Adams, So-sum Yu & Dewei Che. 2017. Verb-object compounds and idioms in Chinese. In Ruslan Mitkov (ed.), Europhras 2017: Computational and corpus-based phraseology, 383–396. Dordrecht: Springer. DOI: 10.1007/978-3-319-69805-2_27.]

#refitem[Börjars, Kersti, Christopher Hicks & John Payne. 2018. Interdependencies in Chinese noun phrases. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’18 conference, 109–128. Stanford: CSLI Publications.]

#refitem[Bresnan, Joan. 1982a. Control and complementation. Linguistic Inquiry 13(3). Reprinted in Bresnan 1982b, 343–434.]

#refitem[Bresnan, Joan (ed.). 1982b. The mental representation of grammatical relations. Cambridge, MA: The MIT Press.]

#refitem[Bresnan, Joan. 1982c. The passive in lexical theory. In Joan Bresnan (ed.), The mental representation of grammatical relations, 3–86. Cambridge, MA: The MIT Press.]

#refitem[Bresnan, Joan. 1989. The syntactic projection problem and the comparative syntax of locative inversion. In Chu-Ren Huang & Keh-Jiann Chen (eds.), Proceedings of ROCLING 1989, 375–396. http://www.aclclp.org.tw/rocling/1989/M14.pdf.]

#refitem[Bresnan, Joan. 1994. Locative inversion and the architecture of Universal Grammar. Language 70(1). 72–131. DOI: 10.2307/416741.]

#refitem[Bresnan, Joan, Anna Cueni, Tatiana Nikitina & R. Harald Baayen. 2007. Predicting the dative alternation. In Gerlof Bouma, Irene Krämer & Joost Zwarts (eds.), Cognitive foundations of interpretation, 69–94. KNAW.]

#refitem[Bresnan, Joan & Jonni M. Kanerva. 1989. Locative inversion in Chicheŵa: A case study of factorization in grammar. Linguistic Inquiry 20(1). 1–50.]

#refitem[Burke, Michael, Olivia S.-C. Lam, Aoife Cahill, Rowena Chan, Ruth O’Donovan, Adams Bodomo, Josef van Genabith & Andy Way. 2004. Treebank-based acquisition of a Chinese lexical-functional grammar. In Proceedings of the 18th Pacific Asia Conference on Language, Information and Computation, 161–172. Tokyo.]

#refitem[Burusphat, Somsonge & Xiaohang Qin. 2012. Zhuang word structure. Journal of Chinese Linguistics 40(1). 56–83.]

#refitem[Chafe, Wallace L. 1976. Givenness, contrastiveness, definiteness, subjects, topics, and point of view. In Charles N. Li (ed.), Subject and topic, 27–55. New York: Academic Press.]

#refitem[Chang, Li-Ping, Chu-Ren Huang & Keh-Jiann Chen. 1988. 中文類及物動詞的現象 [Pseudo-transitive verbs in Mandarin Chinese]. In Proceedings of the Second International Conference on the Teaching of Chinese as a Second Language.]

#refitem[Chao, Yuen-Ren. 1968. A grammar of spoken Chinese. Berkeley/Los Angeles: University of California Press.]

#refitem[Che, Dewei. 2014. The syntax of particles in Mandarin Chinese. Hong Kong: University of Hong Kong. (Doctoral dissertation).]

#refitem[Che, Dewei & Adams Bodomo. 2018. A constraint-based analysis of the objects of VO verbal compounds in Mandarin Chinese. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’18 conference, 171–190. Stanford: CSLI Publications.]

#refitem[Chen, I-Hsuan, Kathleen Ahrens & Chu-Ren Huang. 2022. The Chinese classifier system as a lexical-semantic system. In Chu-Ren Huang, Yen-Hwei Lin, I-Hsuan Chen & Yu-Yin Hsu (eds.), Cambridge Handbook of Chinese Linguistics. Cambridge, UK: Cambridge University Press.]

#refitem[Chen, Keh-Jiann & Chu-Ren Huang. 1990. Information-based case grammar. In COLING ’90 volume 2: Proceedings of the 13th International Conference on Computational Linguistics. DOI: 10.3115/997939.997949.]

#refitem[Chen, Keh-Jiann, Chu-Ren Huang, Liping Chang & Hui-Li Hsu. 1996. SINICA CORPUS: Design methodology for balanced corpora. In Proceedings of the 11th Pacific Asia Conference on Language, Information and Computation (PACLIC11), 167–176.]

#refitem[Cheng, Lisa Lai Shen & Rint Sybesma. 1999. Bare and not-so-bare nouns and the structure of NP. Linguistic Inquiry 30(4). 509–542. DOI: 10.1162/002438999554192.]

#refitem[Cheng, Y. H. & Chu-Ren Huang. 1988. Guoyu zhong de shuangbin dongci. [Double object verbs in Mandarin]. The World of Chinese Language 48. 34–48.]

#refitem[Chief, Lian-Cheng. 1996. An LFG account of Mandarin reflexive verbs. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’96 conference. Stanford: CSLI Publications.]

#refitem[Chief, Lian-Cheng, Chu-Ren Huang, Keh-Jiann Chen, Mei-Chih Tsai & Li-Li Chang. 2000. What can near synonyms tell us? International Journal of Computational Linguistics & Chinese Language Processing 5(1). 47–59.]

#refitem[Chow, Pui-Lun. 2018. The malefactive topic role in Cantonese indirect passives. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’18 conference, 191–207. Stanford: CSLI Publications.]

#refitem[Chow, Pui-Lun. 2019. Passive and permissive constructions in Cantonese: An LFG account. Hong Kong: University of Hong Kong. (Doctoral dissertation).]

#refitem[Cui, Can & Yulin Yuan. 2020. 物動詞施事的隱現問題研究[A study on the emergent problems of transitive verb agents in existential sentences]. 當代語言學 Contemporary Linguistics 3. 381–394.]

#refitem[Dalrymple, Mary. 2001. Lexical Functional Grammar (Syntax and Semantics 34). New York: Academic Press. DOI: 10.1163/9781849500104.]

#refitem[Dalrymple, Mary, Ronald M. Kaplan, John T. III Maxwell & Annie Zaenen (eds.). 1995. Formal issues in Lexical-Functional Grammar. Stanford: CSLI Publications.]

#refitem[Dalrymple, Mary & Helge Lødrup. 2000. The grammatical functions of complement clauses. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’00 conference, 104–121. Stanford: CSLI Publications.]

#refitem[Dong, Hongyuan. 2016. An LFG analysis of pronominal binding in Mandarin Chinese. In Proceedings of the Linguistic Society of America, vol. 1. DOI: 10.3765/plsa.v1i0.3646.]

#refitem[Dowty, David R. 1991. Thematic proto-roles and argument selection. Language 67. 547–619. DOI: 10.2307/415037.]

#refitem[Dryer, Matthew S. 2005. Order of subject, object, and verb. In Martin Haspelmath, Matthew S. Dryer, David Gil & Bernard Comrie (eds.), The world atlas of language structures. Oxford: Oxford University Press.]

#refitem[Eberhard, David M., Gary F. Simons & Charles D. Fennig (eds.). 2020. Ethnologue: Languages of the world. 23rd edn. Dallas: SIL International.]

#refitem[Fang, Ji & Tracy Holloway King. 2007. An LFG Chinese grammar for machine use. In Tracy Holloway King & Emily M. Bender (eds.), Proceedings of the GEAF07 workshop, 144–160. Stanford: CSLI Publications. http://csli-publications.stanford.edu/GEAF/2007/geaf07-toc.html.]

#refitem[Feng, Shengli. 1995. Guanyue lilun yu hanyu de beidong ju [GB theory and passive sentences in Chinese]. Zhongguo Yuyanxue Luncong [Studies in Chinese Linguistics] 1. 1–28.]

#refitem[Feng, Zhiwei. 2004. LFG 中從詞彙結構到功能結構的轉換[Transfer from c-structure to f-structure in LFG]. 語言文字應用 Applied Linguistics 4. 105–112.]

#refitem[Fu, Cheng-de. 1993. 詞匯映射理論[A review on Lexical Mapping Theory]. 當代語言學 Contemporary Linguistics 1. 18–25.]

#refitem[Fu, Ai-Ping. 1990a. 詞匯功能語法(上) [Lexical Functional Grammar I]. 當代語言學 Contemporary Linguistics 1. 39–44.]

#refitem[Fu, Ai-Ping. 1990b. 詞匯功能語法(下) [Lexical Functional Grammar II]. 當代語言學 Contemporary Linguistics 2. 32–39.]

#refitem[Gao, Ming-Le & Fang Li. 2009. 詞匯功能語法(LFG)解析[Analysis of Lexical Functional Grammar]. 語文學刊 Journal of Language and Literature Studies 1. 1–6.]

#refitem[Gu, Yang. 1992. On the locative existential construction in Chinese. In Dawn Bates (ed.), Proceedings of the 10th West Coast Conference on Formal Linguistics, 183–195. Stanford: CSLI Publications.]

#refitem[Gu, Yang. 1997. 關於存現結構的理論探討[Theoretical discussion on the existential construction]. 現代外語 Linguistics and Applied Linguistics 3.]

#refitem[Guo, Yuqing. 2009. Treebank-based acquisition of Chinese LFG resources for parsing and generation. Dublin: School of Computing, Dublin City University. (Doctoral dissertation).]

#refitem[Guo, Yuqing, Haifeng Wang & Josef van Genabith. 2008. Accurate and robust LFG-based generation for Chinese. In Proceedings of the Fifth International Natural Language Generation Conference, 86–94. DOI: 10.3115/1708322.1708339.]

#refitem[Handel, Zev. 2015. The classification of Chinese: Sinitic (The Chinese language family). In William S-Y. Wang & Chaofen Sun (eds.), The Oxford handbook of Chinese linguistics, 34–44. Oxford: Oxford University Press.]

#refitem[Her, One-Soon. 1989. An LFG account for Chinese BEI sentences. Journal of the Chinese Language Teachers Association 24(3). 67–89.]

#refitem[Her, One-Soon. 1990. Grammatical functions and verb subcategorization in Mandarin. Mānoa: University of Hawaii. (Doctoral dissertation).]

#refitem[Her, One-Soon. 1991. Topic as a grammatical function in Chinese. Lingua 84(1). 1–23. DOI: 10.1016/0024-3841(91)90011-s.]

#refitem[Her, One-Soon. 1995. Generating function words in machine translation. Journal of the National Chengchi University 70. 25–46.]

#refitem[Her, One-Soon. 1996. Variation of the VO construction in Chinese: A synchronic account. Linguistics 34. 733–751. DOI: 10.1515/ling.1996.34.4.733.]

#refitem[Her, One-Soon. 1997. Interaction and explanation: The case of variation in Chinese VO construction. Journal of Chinese Linguistics 25. 146–157, 159–165.]

#refitem[Her, One-Soon. 2004. Argument-function linking in resultatives. Concentric: Studies in Linguistics 20(2). 1–34.]

#refitem[Her, One-Soon. 2006a. Justifying part-of-speech assignments for Mandarin gei. Lingua 116. 1274–1302.]

#refitem[Her, One-Soon. 2006b. Optimality-theoretic Lexical Mapping Theory: A case study of locative inversion. International Journal of Technology and Human Interaction (Special Issue: Human Language Technology in Multilingual Perspectives) 2(1). 67–94. DOI: 10.4018/978-1-87828-991-9.ch166.]

#refitem[Her, One-Soon. 2007. Argument-function mismatches in Mandarin resultatives: A lexical mapping account. Lingua 117(1). 221–246. DOI: 10.1016/j.lingua.2006.01.002.]

#refitem[Her, One-Soon. 2008. Grammatical functions and verb subcategorization in Mandarin Chinese. Revised. Taipei: Crane Publishing.]

#refitem[Her, One-Soon. 2009. Unifying the long passive and the short passive: On the Bei construction in Taiwan Mandarin. Language and Linguistics 10(3). 421–470.]

#refitem[Her, One-Soon. 2010. Interaction and variation in the Chinese VO construction. Revised. Taipei: Crane Publishing.]

#refitem[Her, One-Soon. 2012a. Distinguishing classifiers and measure words: A mathematical perspective and implications. Lingua 122(14). 1688–1691. DOI: 10.1016/j.lingua.2012.08.012.]

#refitem[Her, One-Soon. 2012b. Structure of classifiers and measure words: A Lexical Functional account. Language and Linguistics 3(6). 2–25.]

#refitem[Her, One-Soon. 2017. Deriving classifier word order typology, or Greenberg’s Universal 20a and Universal 20. Linguistics 55(2). 265–303. DOI: 10.1515/ling-2016-0044.]

#refitem[Her, One-Soon, Dan Higinbotham & Joseph Pentheroudakis. 1991. An LFG-based machine translation system. Computer Processing of Chinese and Oriental Languages 5(3–4). 285–297.]

#refitem[Her, One-Soon & Hui-Chin Tsai. 2020. Left is right, right is not: On the constituency of the classifier phrase in Chinese. Language and Linguistics 21(1). 1–32.]

#refitem[Hsieh, Shu-Kai, Jia-Fei Hong & Chu-Ren Huang. 2022. The extreme poverty of affixation in Chinese: Rarely derivational and hardly affixational. In Chu-Ren Huang, Yen-Hwei Lin, I-Hsuan Chen & Yu-Yin Hsu (eds.), Cambridge Handbook of Chinese Linguistics. Cambridge, UK: Cambridge University Press.]

#refitem[Hsueh, Frank F. S. 1989. The structural meaning of Ba and Bei constructions in Mandarin Chinese. In Frank F. S. Hsueh & Timothy Light (eds.), Functionalism and Chinese grammar, 95–125. Chinese Language & Teachers Association.]

#refitem[Huang, C.-T. James. 1982. Logical relations in Chinese and the theory of grammar. Cambridge, MA: Massachusetts Institute of Technology. (Doctoral dissertation).]

#refitem[Huang, C.-T. James. 1999. Chinese passives in comparative perspective. Tsing Hua Journal of Chinese Studies 29(4). 423–509.]

#refitem[Huang, C.-T. James, Yen-hui Audrey Li & Yafei Li. 2009. The syntax of Chinese. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9781139166935.]

#refitem[Huang, Chu-Ren. 1985. On pseudo-possessive NPs in Mandarin Chinese. In Wayne Harbert & Sarah Fagan (eds.), Cornell working papers in linguistics, 129–148. Department of Modern Languages & Linguistics, Cornell University.]

#refitem[Huang, Chu-Ren. 1986. Possessive objects — A case for explicit reference of grammatical relations. In The second biennial conference on Relational Grammar and grammatical relations. Ohio State University.]

#refitem[Huang, Chu-Ren. 1987. Mandarin Chinese NP de: A comparative study of current grammatical theories. Ithaca: Cornell University. (Doctoral dissertation).]

#refitem[Huang, Chu-Ren. 1988. 再析國語「領屬主語」結構—概化詞組結構語法(GPSG)及詞彙功能語法(LFG)之比較研究[A reanalysis of Mandarin Chinese ‘possessive subjects’—a comparative study of GPSG and LFG]. 漢學研究 Chinese Studies 6(2). 109–134.]

#refitem[Huang, Chu-Ren. 1989a. Subcategorized TOPICs in Mandarin Chinese. Presented at the 1989 CLTA Annual Meeting, Boston, MA.]

#refitem[Huang, Chu-Ren. 1989b. 詞彙功能語法簡介[Introduction to Lexical Functional Grammar]. In Proceedings of ROCLING II, 73–94.]

#refitem[Huang, Chu-Ren. 1990. A unification-based LFG analysis of lexical discontinuity. Linguistics 28(2). 263–307. DOI: 10.1515/ling.1990.28.2.263.]

#refitem[Huang, Chu-Ren. 1991. Adjectival reduplication in Southern Min – A study of morpholexical rules with syntactic effects. In Chinese languages and linguistics, Volume I: Chinese dialects, 407–422. Taipei: Academia Sinica.]

#refitem[Huang, Chu-Ren. 1992. Certainty in functional uncertainty. Journal of Chinese Linguistics 20(2). 247–287.]

#refitem[Huang, Chu-Ren. 1993a. Mandarin Chinese and the Lexical Mapping theory: A study of the interaction of morphology and argument changing. Bulletin of the Institute of History and Philology 62(2). 337–388.]

#refitem[Huang, Chu-Ren. 1993b. Reverse long-distance dependency and functional uncertainty: The interpretation of Mandarin questions. In Chungmin Lee & Boemmo Kang (eds.), Language, information, and computation, 111–120. Seoul: Thaehaksa.]

#refitem[Huang, Chu-Ren. 2015. Notes on Chinese grammar and ontology: The endurant/perdurant dichotomy and Mandarin DM compounds. Lingua Sinica 1(1). DOI: 10.1186/s40655-015-0004-6.]

#refitem[Huang, Chu-Ren & Kathleen Ahrens. 1999. The function and category of gei in Mandarin ditransitive constructions. Journal of Chinese Linguistics 27(2). 1–26.]

#refitem[Huang, Chu-Ren & Kathleen Ahrens. 2000. The module-attribute representation of verbal semantics. In Proceedings of the 14th Pacific Asia Conference on Language, Information and Computation, 109–120.]

#refitem[Huang, Chu-Ren & Kathleen Ahrens. 2003. Individuals, kinds and events: Classifier coercion of nouns. Language Sciences 25(4). 353–373. DOI: 10.1016/S0388-0001(02)00021-9.]

#refitem[Huang, Chu-Ren, Li-Ping Chang, Kathleen Ahrens & Chao-Ran Chen. 1999. 詞彙語意和句式語意的互動關係. [The interaction of lexical semantics and constructional meaning]. In Yuen-Mei Yin, I-li Yang & Hui-chen Chan (eds.), Chinese language and linguistics V: Interactions in language, 413–438. Taipei: Academia Sinica.]

#refitem[Huang, Chu-Ren & Fu-Wen Lin. 1992. Composite event structures and complex predicates: A template-based approach to argument selection. In Laurel S. Stvan et al. (eds.), FLSM III: Papers from the third annual meeting of the Formal Linguistics Society of Mid-America, 90–101. Bloomington, IN: IULC Publications.]

#refitem[Huang, Chu-Ren, Yen-Hwei Lin, I-Hsuan Chen & Yu-Yin Hsu (eds.). 2022. Cambridge handbook of Chinese linguistics. Cambridge, UK: Cambridge University Press.]

#refitem[Huang, Chu-Ren & Louis Mangione. 1985. A reanalysis of de: Adjuncts and subordinate clauses. In Jeffrey Goldberg, Susannah MacKaye & Michael Wescoat (eds.), Proceedings of the 4th West Coast Conference on Formal Linguistics, 80–91. Stanford: Stanford Linguistics Association.]

#refitem[Huang, Chu-Ren & Dingxu Shi (eds.). 2016. A reference grammar of Chinese. Cambridge, UK: Cambridge University Press.]

#refitem[Huang, Hui-Ting & One-Soon Her. 1998. Mandarin locative inversion and relation-changing rules. In Shuan-fan Huang (ed.), Selected papers from the second international symposium on languages in Taiwan, 287–304. Taipei: Crane Publishing.]

#refitem[Jiang, Li, Peter Jenks & Jing Jin. 2022. The syntax of classifiers in Mandarin Chinese. In Chu-Ren Huang, Yen-Hwei Lin, I-Hsuan Chen & Yu-Yin Hsu (eds.), Cambridge Handbook of Chinese Linguistics. Cambridge, UK: Cambridge University Press.]

#refitem[Jiang, Menghan & Chu-Ren Huang. 2018. Transitivity variations in Mandarin VO compounds: A comparable corpus-based approach. In Yunfang Wu, Jia-Fei Hong & Qi Su (eds.), Workshop on Chinese lexical semantics, 564–575.]

#refitem[Jiang, Menghan, Nayalia Klyueva, Hongzhi Xu & Chu-Ren Huang. 2018. Annotating Chinese light verb constructions according to PARSEME guidelines. In Nicoletta Calzolari, Khalid Choukri, Christopher Cieri, Thierry Declerck, Sara Goggi, Koiti Hasida, Hitoshi Isahara, Bente Maegaard, Joseph Mariani, Hélène Mazo, Asuncion Moreno, Jan Odijk, Stelios Piperidis & Takenobu Tokunaga (eds.), Proceedings of the 11th International Conference on Language Resources and Evaluation (LREC 2018), 2482–2486. European Language Resources Association (ELRA).]

#refitem[Kaplan, Ronald M. & Annie Zaenen. 1989. Long-distance dependencies, constituent structure, and functional uncertainty. In Mark Baltin & Anthony Kroch (eds.), Alternative conceptions of phrase structure, 17–42. Chicago: University of Chicago Press. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 137–165).]

#refitem[Karttunen, Lauri. 1989. Radical lexicalism. In Mark Baltin & Anthony Kroch (eds.), Alternative conceptions of phrase structure, 43–65. Chicago: University of Chicago Press.]

#refitem[Kit, Chunyu. 1992. Parsing Chinese Ba3 and Bei4 constructions – An LFG approach. In Proceedings of 3rd International Conference on Chinese Information Processing. Beijing.]

#refitem[Kit, Chunyu. 1993a. A Chinese Lexical-Functional Grammar for sentence parsing. Hong Kong: City Polytechnic of Hong Kong. (MA thesis).]

#refitem[Kit, Chunyu. 1993b. Description of Chinese intransitive verbs and adjuncts within the LFG formalism. In Chu-Ren Huang (ed.), Proceedings of the 1st Pacific Asia conference on Formal and Computational Linguistics (PACFoCol I).]

#refitem[Kit, Chunyu. 1998. Ba and Bei as multi-valence prepositions in Chinese – an LFG perspective. Studia Linguistica Sinica 1. 1–21.]

#refitem[Kit, Chunyu & Jonathan J. Webster. 1992. Parsing Chinese pivotal constructions in an LFG approach. In Proceedings of 1992 International Conference on Computer Processing of Chinese and Oriental Languages. Florida.]

#refitem[Kroeger, Paul R. 2004. Analyzing syntax: A lexical-functional approach. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511801693.]

#refitem[Lam, Chit Fung. 2020. Functional and anaphoric control in Mandarin Chinese. In Miriam Butt & Ida Toivonen (eds.), Proceedings of the LFG ’20 conference. Stanford: CSLI Publications.]

#refitem[Lam, Olivia S.-C. 2008. Object functions and the syntax of double object constructions in Lexical Functional Grammar. Oxford: University of Oxford. (D.Phil. Thesis).]

#refitem[Lee, On-Man. 2003. The subject function in Cantonese. Hong Kong: University of Hong Kong. (M.Phil. Thesis).]

#refitem[Lee, Yat-Mei. 2002. Complement functions in Cantonese: A Lexical-Functional Grammar approach. Hong Kong: University of Hong Kong. (M.Phil. Thesis).]

#refitem[Lefebvre, Claire. 2011. Creoles, their substrates, and language typology. Amsterdam: John Benjamins.]

#refitem[Li, Charles N. & Sandra A. Thompson. 1974. Historical change of word order: A case study of Chinese and its implications. In John M. Anderson & Charles Jones (eds.), Historical linguistics I: Syntax, 199–218. Amsterdam: North Holland Publishing Company.]

#refitem[Li, Charles N. & Sandra A. Thompson. 1976. Subject and topic: A new typology. In Charles N. Li (ed.), Subject and topic, 457–489. New York: Academic Press.]

#refitem[Li, Charles N. & Sandra A. Thompson. 1981. Mandarin Chinese: A functional reference grammar. Berkeley/Los Angeles: University of California Press.]

#refitem[Li, Yafei. 1990. On V-V compounds in Chinese. Natural Language & Linguistic Theory 8. 177–207. DOI: 10.1007/bf00208523.]

#refitem[Li, Yafei. 1995. The thematic hierarchy and causativity. Natural Language & Linguistic Theory 13(2). 255–282. DOI: 10.1007/bf00992783.]

#refitem[Liao, Wei-tai Gwen. 2010. An LFG account of empty pronouns in Mandarin Chinese. Oxford: University of Oxford. (D.Phil. Thesis).]

#refitem[Light, Timothy. 1979. Word order and word order change in Mandarin Chinese. Journal of Chinese Linguistics 7. 149–180. http://www.jstor.org/stable/23752920.]

#refitem[Liu, Feng-hsi. 2006. Dative constructions in Chinese. Language and Linguistics 7(4). 863–904.]

#refitem[Liu, Feng-hsi. 2022. SVO as the canonical word order in modern Chinese. In Chu-Ren Huang, Yen-Hwei Lin, I-Hsuan Chen & Yu-Yin Hsu (eds.), Cambridge Handbook of Chinese Linguistics. Cambridge, UK: Cambridge University Press.]

#refitem[LSHK. 2002. 粤語拼音字表 [Guide to LSHK Cantonese romanization of Chinese characters]. 2nd edn. Hong Kong: Linguistic Society of Hong Kong.]

#refitem[Lü, Shuxiang. 1980. 現代漢語八百詞 [Eight hundred words of modern Chinese language]. Beijing: 商務印書館 [The Commercial Press].]

#refitem[Lui, Wilson. 2020. Locative inversion in Cantonese. In Miriam Butt & Ida Toivonen (eds.), Proceedings of the LFG ’20 conference, 250–267. Stanford: CSLI Publications.]

#refitem[Luke, Kang Kwong, Adams Bodomo & Owen Nancarrow. 2001. The subject condition in Cantonese. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’01 conference, 359–379. Stanford: CSLI Publications.]

#refitem[McCawley, James D. 1992. Justifying part-of-speech assignments in Mandarin Chinese. Journal of Chinese Linguistics 20(2). 211–246.]

#refitem[Mei, Kuang. 1980. Is modern Chinese really a SOV language? Cahiers de linguistique-Asie Orientale 7. 23–45. DOI: 10.3406/clao.1980.1071.]

#refitem[Mo, R. 1990. On Chinese subcategorized topics. Fu-jen Catholic University. (MA thesis).]

#refitem[Packard, Jerome. 2000. The morphology of Chinese: A linguistic and cognitive approach. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511486821.]

#refitem[Pan, Haihua. 1996. Imperfective aspect zhe, agent deletion, and locative inversion in Mandarin Chinese. Natural Language & Linguistic Theory 14(2). 409–432. DOI: 10.1007/bf00133688.]

#refitem[Pan, Haihua. 1997. 詞彙映射理論在漢語句法研究的應用 [Lexical mapping theory and its application in Chinese]. Modern Foreign Languages 4. 3–18.]

#refitem[Pan, Haihua & Jianhua Hu. 2008. A semantic-pragmatic interface account of (dangling) topics in Mandarin Chinese. Journal of Pragmatics 40(11). 1966–1981. DOI: 10.1016/j.pragma.2008.03.005.]

#refitem[Pan, Yanhong. 2010. On the verb phrase in Qinzhou Zhuang: An LFG analysis of serial verb constructions. Hong Kong: University of Hong Kong. (Doctoral dissertation).]

#refitem[Shiu, Yu-Ling & Chu-Ren Huang. 1989. A unification-based approach to Mandarin questions. Journal of Information Science and Engineering 5(4). 395–420.]

#refitem[Shyu, Shu-Ing. 2016. Information structure. In Chu-Ren Huang & Dingxu Shi (eds.), A reference grammar of Chinese, 518–576. Cambridge, UK: Cambridge University Press.]

#refitem[Sun, Chaofen & Talmy Givón. 1985. On the so-called SOV word order in Mandarin Chinese: A quantified text study and its implications. Language 61. 329–351. DOI: 10.2307/414148.]

#refitem[Sun, Maosong. 2001. LFG for Chinese: Issues of representation and computation. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’01 conference, 394–404. Stanford: CSLI Publications.]

#refitem[Tai, James. 1973. Chinese as a SOV language. In Papers from the 9th regional meeting of the Chicago Linguistic Society, 659–671.]

#refitem[Tan, Fu. 1991. Notion of subject in Chinese. Stanford: Stanford University. (Doctoral dissertation).]

#refitem[Tao, Hongyin. 2022. Scalar pseudo-cleft constructions in Mandarin conversation: A multimodal approach. Lingua 266. DOI: 10.1016/j.lingua.2021.103202.]

#refitem[Tsai, Wei-Tien Dylan. 2022. Topicalization defined by syntax. In Chu-Ren Huang, Yen-Hwei Lin, I-Hsuan Chen & Yu-Yin Hsu (eds.), Cambridge handbook of Chinese linguistics, 616–634. Cambridge, UK: Cambridge University Press.]

#refitem[Tsao, Feng-fu. 1996. On verb classification in Chinese. Journal of Chinese Linguistics 24(1). 138–191.]

#refitem[Wang, William S.-Y. & Chaofen Sun. 2015. The Oxford handbook of Chinese linguistics. Oxford: Oxford University Press.]

#refitem[Webster, Jonathan J. & Chunyu Kit. 1995. Computational analysis of Chinese and English texts with the functional semantic processor and the C-LFG parser. Literary and Linguistic Computing 10(3). 203–211. DOI: 10.1093/llc/10.3.203.]

#refitem[Wei, Ai-yun. 2014. 國內外詞彙功能語法研究述評[A review of domestic and international research on LFG]. 廣西師範大學學報: 哲學社會科學版 Journal of Guangxi Normal University (Philosophy and Social Science Edition) 3. 187–194.]

#refitem[Wurm, Stephen A. & Yongquan Liu (eds.). 1987. 中國語言地圖集 [Language atlas of China]. Hong Kong: Longman Group.]

#refitem[Xu, Jie & Sicong Dong. 2022. SOV as the canonical word order in modern Chinese. In Chu-Ren Huang, Yen-Hwei Lin, I-Hsuan Chen & Yu-Yin Hsu (eds.), Cambridge Handbook of Chinese Linguistics. Cambridge, UK: Cambridge University Press.]

#refitem[Xu, Liejiong & D. Terence Langendoen. 1985. Topic structures in Chinese. Language 61(1). 1–27. DOI: 10.2307/413419.]

#refitem[Yang, Fengrong. 2020. BEI-passive revisited: A constraint-based approach. In Miriam Butt & Ida Toivonen (eds.), Proceedings of the LFG ’20 conference, 363–383. Stanford: CSLI Publications.]

#refitem[Yang, Ning & Geertje van Bergen. 2007. Scrambled objects and case marking in Mandarin Chinese. Lingua 117(9). 1617–1635. DOI: 10.1016/j.lingua.2006.06.009.]

#refitem[Yao, Yao & Feng-hsi Liu. 2010. A working report on modeling dative variation in Mandarin Chinese. In COLING 2010: The 23rd International Conference on Computational Linguistics, 1236–1244. Association for Computational Linguistics.]

#refitem[Yue, Anne O. 2003. Chinese dialects: Grammar. In Graham Thurgood & Randy J. LaPolla (eds.), The Sino-Tibetan languages, 84–124. London: Routledge.]

#refitem[Zhang, Bojiang. 1999. 現代漢語的雙及物結構式[The ditransitive construction in modern Mandarin]. 中國語文 Zhongguoyuwen 270. 175–184.]

#refitem[Zhu, De-xi. 1982. 語法講義[Lecture notes on grammar]. Beijing: Commercial Press.]
