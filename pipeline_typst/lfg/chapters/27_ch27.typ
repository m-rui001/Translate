#import "../template.typ": *

#chap(27, [LFG 与澳大利亚语言])
#byline[蕾切尔·诺德林格（Rachel Nordlinger）]
#affil[墨尔本大学（University of Melbourne）]

#abstract[
澳大利亚语言展现出许多有趣的语法属性，自 LFG 框架诞生之初便一直是 LFG 相关研究的对象。在本章中，我综述澳大利亚语言中在 LFG 研究中最为突出的特征，并说明它们如何有力地支持 LFG 的并行架构，特别是支持将 f-结构中的功能关系与 c-结构中的短语成分性和线性顺序相分离。这些形态句法特征包括非构型性与灵活语序、形态在编码语法关系中的作用、格叠加、改变价的现象以及复合谓词。我将展示，LFG 的并行架构在 c-结构与 f-结构之间提供多对多映射、使二者相分离，由此带来的灵活性如何为澳大利亚语言的这些属性提供自然且具有解释力的分析。反过来，这些理论分析及其预测所引发的经验问题，也使我们对多种澳大利亚语言错综复杂的语法结构有了更深入的理解，并解释了 LFG 形式体系对从事澳大利亚语言记录的田野工作者为何具有吸引力。
]

#block(width: 100%, above: 0em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #set text(size: 8.4pt, fill: luma(85))
  Rachel Nordlinger. 2023. LFG and Australian languages. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 1253–1287. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185998.
]

// 逐词对照例句辅助函数
#let exgl-body(body) = block(width: 100%, body)
#let exgl(num, lang, rows, trans, cite: none, note: none, size: 8.6pt) = ex(num, {
  if lang != none {
    text(style: "italic", size: 8.8pt, lang)
    linebreak()
  }
  let n = calc.max(..rows.map(r => r.len()))
  grid(columns: n, column-gutter: 0.36em, row-gutter: 0.12em, align: left + top,
    ..rows.flatten().map(c => text(size: size, c)))
  parbreak()
  text(size: 9.3pt)[‘#trans’]
  if cite != none { text(size: 8.7pt)[（#cite）] }
  if note != none { note }
})

#sec[澳大利亚的语言]

在澳大利亚大陆上，分布着数百种原住民语言。文献通常提到 800 多个有名称的语言变体，它们可以归并为 250–300 种不同的语言（Koch & Nordlinger 2014b），但语言差异与方言差异并不总是容易区分，因此这些数字在一定程度上只是近似值。#footnote[需要注意的是，这 800 多个语言变体被原住民社区自身视为不同的语言，因此把它们归并为较少数的“不同语言”纯粹是一项语言学工作。] 在英语殖民者入侵澳大利亚之前，这些语言的使用人口总数可能约为 75 万至 100 万，这凸显了原住民澳大利亚巨大的语言多样性。在许多情况下，语言由非常小的人口群体维持（例如 40–50 人），而使用单一语言变体的最大人口群体可能不超过 4000 人。语言多样性在文化上备受重视，因为它与遗产、身份和群体成员资格之间存在索引关系（Evans 2007），而且它并不妨碍交流，因为高程度的多语制曾是（如今也常常仍是）澳大利亚原住民社会的常态：由于广泛存在被动多语制（receptive multilingualism）的实践，个人通常会说周边地区的 4–6 种语言，并且还能听懂其他语言（Singer 2018）。

语言学家普遍认为澳大利亚语言彼此都有亲缘关系，尽管确立这一点的详细比较工作仍在进行中。这类研究受到若干因素的困扰，其中最重要的是原住民在这块大陆上居住和迁徙的时间深度极为久远（可能长达 65,000 年），而在大约最近 200 年之前，几乎所有语言都没有任何书面记录，详细的描写直到更晚以后才出现，且数量很少。迄今为止的研究已经确定，澳大利亚语言可以归入约 25 个不同的语系。其中一个语系——帕马-纽根语系（Pama-Nyungan）——覆盖了大陆约 85% 的面积，从西澳大利亚西南部一直延伸到昆士兰远北的约克角半岛顶端。其他语系统称为非帕马-纽根语系，集中在西澳大利亚北部和北领地北半部，但这些非帕马-纽根语系之间更高层次的归组尚未得到明确确立。

这数百种语言及其社区的社会语言状况差异极大（DITRC et al. 2020）。有些语言仍然很有活力，被其社区用作日常交流语言，儿童也将其作为第一语言习得。许多其他语言只有社区中的年长者能够流利使用，年轻一代只有被动知识或不同程度的部分知识；还有许多语言——尤其是自 19 世纪以来非原住民人口最稠密地区的语言——已经完全没有第一语言使用者，社区成员正在根据（往往十分稀少的）历史材料重新学习和复兴它们。

澳大利亚语言在音系上相对相似（Fletcher & Butcher 2014），但在语法组织上表现出更大的变异。虽然所有澳大利亚语言在形态上都很复杂，但可以将它们分为两种宽泛的语法类型，我们不妨粗略地称为依存标记型（dependent-marking）和中心语标记型（head-marking）（Nichols 1986）（不过大多数中心语标记型语言也有一些依存标记，而一些依存标记型语言则有与动词论元交叉指称的粘着代词附着词）。帕马-纽根语言是依存标记型语言，语法关系主要通过格标记编码。这些语言通常是形态作格语言，拥有精细的格系统，涵盖一系列语法格和语义格功能。如下列例子所示。

#exgl(1, [吉瓦尔利语（Jiwarli）],
  (
    ([Ngatha], [tharla-laartu], [ngurru-martu-nha], [pirru-ngku.]),
    ([1sg.erg], [feed-usit], [old.man-group-acc], [meat-erg])
  ),
  [我过去常用肉喂那些老人。], cite: [Austin 2001a: 310])

#exgl(2, [吉瓦尔利语（Jiwarli）],
  (
    ([Wuru], [ngunha], [tharrpa-rninyja], [ngarti-ngka], [kajalpu-la...]),
    ([stick.acc], [that.acc], [insert-pst], [inside-loc], [emu-loc])
  ),
  [（他）把棍子插进了鸸鹋体内……], cite: [Austin 2001a: 315])

然而，另一些帕马-纽根语言在稳固的格标记系统之外，还结合了与动词论元交叉指称的粘着代词附着词，如下列例子所示：

#exgl(3, [比里纳拉语（Bilinarra）],
  (
    ([Liward-ba=nggu=lu], [garra], [nyununy], [gajirri-lu.]),
    ([wait-ep=2min.obj=3aug.sbj], [be.prs], [2min.dat], [woman-erg])
  ),
  [那些女人在等你。], cite: [Meakins & Nordlinger 2014: 121])

#exgl(4, [比里纳拉语（Bilinarra）],
  (
    ([Jamana-lu=rni=warla=rna=rla], [ma-ni], [warlagu=ma], [nyila=ma,], [garndi-murlung-gulu.]),
    ([foot-erg=only=foc=1min.sbj=3obl], [do-pst], [dog(acc)=top], [that(acc)=top,], [stick-priv-erg])
  ),
  [我只用脚踢了他的狗，没用棍子。], cite: [Meakins & Nordlinger 2014: 121],
  size: 8.2pt)

中心语标记型语言主要属于澳大利亚北部的非帕马-纽根语系，主要透过动词形态编码核心语法关系。其中一些语言被刻画为多式综合语（polysynthetic），因为动词的形态可以复杂到单独构成一个复合小句，甚至可能允许名词并入，如 (5) 所示。澳大利亚的多式综合、中心语标记型语言只有极少的语法格标记，不过许多语言仍用格来表达语义格功能。多式综合的澳大利亚语言包括比宁格-贡沃克语（Bininj Gun-wok，Evans 2003）和穆林帕塔语（Murrinhpatha，Blythe 2009, Nordlinger 2017, Mansfield 2019），如下列例子所示。

#exgl(5, [比宁格-贡沃克语（Bininj Gun-wok）],
  (
    ([Nga-ban-marne-yawoih-dulk-djobge-ng.],),
    ([1sg.sbj-3pl.obj-ben-again-tree-cut-pst.pfv],)
  ),
  [我又为他们砍了那棵树/木头，或者：我又为他们砍了另一棵树。], cite: [Evans & Sasse 2002: 2])

#exgl(6, [穆林帕塔语（Murrinhpatha）],
  (
    ([Puddan-wunku-rlarl-deyida-ngime=pumpanka.],),
    ([3du.sbj.shove.nfut-3du.obj-drop-in.turn-pc.f=3du.sbj.go.nfut],)
  ),
  [他们（双数，兄弟姐妹）一边走一边把它们（少量，阴性，非兄弟姐妹）一个接一个地放下。], cite: [Blythe 2009: 134],
  size: 8.2pt)

澳大利亚语言展现出许多有趣的语法属性，一直是大量理论和类型学讨论的焦点，包括灵活语序、句法作格与形态作格、精细的格系统和格标记、名词分类、复杂动词结构、多式综合、名词并入、亲属关系的语法化表达等等——更多细节见 Dixon (2002)、Koch & Nordlinger (2014a) 和 Bowern (2023) 的综述与讨论。我无法在此对所有工作都作出公正的呈现，因此本章聚焦于在 LFG 框架内研究最为突出的澳大利亚语言特征。

#sec[LFG 中澳大利亚语言研究概述]

自早期以来，澳大利亚语言就出现在 LFG 相关研究中，开端是 Jane Simpson 关于瓦尔皮里语的博士工作（Simpson 1983）。像瓦尔皮里语这样语言的非构型小句结构最早由 Hale (1981, 1982, 1983) 讨论，它有力地支持了 LFG 的并行架构，特别是支持将 f-结构中的功能关系与 c-结构中的短语成分性和线性顺序相分离。像瓦尔皮里语这样的语言为以下观点提供了明确支持：相同的 f-结构信息可以在不同语言中以迥然不同的 c-结构实现。比较图 1 与图 2（据 Bresnan et al. 2016: 3–4）即可说明这一点：我们看到同一个 f-结构既可以对应英语高度构型性的 c-结构，也可以对应瓦尔皮里语扁平的非构型 c-结构。瓦尔皮里语还允许 c-结构中出现多种不同的语序，它们都对应这同一个 f-结构。#footnote[只要 ka=pala 保持第二位，图 2 中所给 c-结构中词和范畴的任何顺序都是合乎语法且语义等价的。进一步例证见下文 (8)。]

#figblock(1, [英语中简单的 c-结构/f-结构对应], [
  #align(center)[
    #canvas(length: 1cm, {
      let node(x, y, body, size: 8.4pt) = draw.content((x, y), text(size: size, body), anchor: "center")
      let lab(x, y, body, size: 8.6pt) = draw.content((x, y), text(size: size, body), anchor: "center")
      let br(x1, y1, x2, y2) = draw.line((x1, y1), (x2, y2), stroke: 0.55pt + luma(40))
      let ar(pts) = draw.line(..pts, stroke: (paint: luma(45), thickness: 0.55pt), mark: (end: ">", scale: 0.5))
      // 英语 c-结构
      node(4.8, 6.65, [S])
      node(2.5, 5.85, [NP]); node(7.0, 5.85, [VP])
      node(5.9, 5.05, [Aux]); node(8.1, 5.05, [VP])
      node(7.1, 4.25, [V]); node(9.3, 4.25, [NP])
      lab(2.5, 5.42, [那两个小孩])
      lab(5.9, 4.65, [正在])
      lab(7.1, 3.85, [追])
      lab(9.3, 3.85, [那只狗])
      br(4.8, 6.47, 2.5, 6.04); br(4.8, 6.47, 7.0, 6.04)
      br(7.0, 5.67, 5.9, 5.24); br(7.0, 5.67, 8.1, 5.24)
      br(8.1, 4.87, 7.1, 4.44); br(8.1, 4.87, 9.3, 4.44)
      br(2.5, 5.67, 2.5, 5.58)
      br(5.9, 4.87, 5.9, 4.78)
      br(7.1, 4.07, 7.1, 3.98)
      br(9.3, 4.07, 9.3, 3.98)
      // f-结构
      draw.content((4.4, 2.35), scale(86%, fs(
        ("PRED", "‘CHASE〈SUBJ,OBJ〉’"),
        ("SUBJ", fs(("PRED", "‘CHILD’"), ("DEF", "+"), ("DEIXIS", "DIST"), ("ADJ", fset(fs(("PRED", "‘SMALL’")))))),
        ("OBJ", fs(("PRED", "‘DOG’")))
      )), anchor: "center")
      // 从 NP 到相应语法功能的对应箭头
      ar(((2.05, 5.25), (1.35, 4.55), (1.35, 2.47), (2.35, 2.47)))
      ar(((9.55, 3.65), (10.05, 3.15), (10.05, 1.88), (6.05, 1.88)))
    })
  ]
])

#figblock(2, [瓦尔皮里语中简单的 c-结构/f-结构对应], [
  #align(center)[
    #canvas(length: 1cm, {
      let node(x, y, body, size: 8.4pt) = draw.content((x, y), text(size: size, body), anchor: "center")
      let lab(x, y, body, size: 7.8pt) = draw.content((x, y), text(size: size, body), anchor: "center")
      let gl(x, y, body, size: 6.6pt) = draw.content((x, y), text(size: size, fill: luma(40), body), anchor: "center")
      let br(x1, y1, x2, y2) = draw.line((x1, y1), (x2, y2), stroke: 0.55pt + luma(40))
      let ar(pts) = draw.line(..pts, stroke: (paint: luma(45), thickness: 0.55pt), mark: (end: ">", scale: 0.5))
      // f-结构
      draw.content((4.9, 7.55), scale(86%, fs(
        ("PRED", "‘CHASE〈SUBJ,OBJ〉’"),
        ("SUBJ", fs(("PRED", "‘CHILD’"), ("DEF", "+"), ("DEIXIS", "DIST"), ("ADJ", fset(fs(("PRED", "‘SMALL’")))))),
        ("OBJ", fs(("PRED", "‘DOG’")))
      )), anchor: "center")
      // 扁平的瓦尔皮里语 c-结构
      node(8.0, 4.05, [S])
      let xs = (1.4, 3.9, 6.1, 8.3, 10.9, 13.4)
      let cats = ([NP], [Aux], [V], [NP], [NP], [NP])
      let words = ([wita-jarra-rlu], [ka=pala], [wajilipi-nyi], [yalumpu], [kurdu-jarra-rlu], [maliki])
      let glosses = ([small-du-erg], [prs-3du.sbj], [chase-npst], [that.abs], [child-du-erg], [dog.abs])
      for i in range(6) {
        node(xs.at(i), 3.25, cats.at(i))
        lab(xs.at(i), 2.75, words.at(i))
        gl(xs.at(i), 2.35, glosses.at(i))
        br(8.0, 3.87, xs.at(i), 3.43)
        br(xs.at(i), 3.07, xs.at(i), 2.93)
      }
      // 从 f-结构语法功能到不连续 NP 的对应箭头
      ar(((3.25, 7.45), (2.45, 6.9), (1.9, 5.8), (1.25, 4.8), (1.38, 3.62)))
      ar(((3.3, 7.3), (4.7, 6.3), (6.6, 5.5), (9.1, 5.1), (10.65, 4.35), (10.88, 3.62)))
      ar(((6.65, 6.9), (7.25, 6.0), (8.05, 5.05), (8.3, 3.62)))
      ar(((6.7, 6.8), (8.2, 6.25), (12.4, 5.8), (13.95, 4.7), (13.45, 3.62)))
    })
  ]
])

尽管 LFG 早期工作聚焦于瓦尔皮里语（Simpson 1983, Simpson & Bresnan 1983, Simpson 1991），但随后的工作引入了许多其他澳大利亚语言的经验数据，包括吉瓦尔利语（Austin & Bresnan 1996）、万巴亚语（Nordlinger & Bresnan 1996, Nordlinger 1998b）、迪尔巴尔语（Manning 1996）、瓦吉曼语（Wilson 1999）、卡亚迪尔德语（Evans & Nordlinger 2004）、乌布伊语（Baker & Nordlinger 2008, Baker et al. 2010）、阿宁迪利亚克瓦语（van Egmond 2008）、阿伦特语（Dras et al. 2012）和穆林帕塔语（Seiss & Nordlinger 2010, Seiss 2013）。在这一 LFG 文献中讨论和分析过的澳大利亚语言形态句法属性范围很广，从小句结构特别是非构型性（Simpson 1991, Austin & Bresnan 1996, Nordlinger & Bresnan 2011, Snijders 2015；另见 Andrews 2023a [本卷]），到形态在编码语法关系中的作用（Nordlinger & Bresnan 2011, Nordlinger 1998b），包括代词并入和动词一致（Austin & Bresnan 1996）以及格标记（Simpson 1991, Andrews 1996, Nordlinger 1998b, Andrews 2017），再到灵活的名词短语结构和不连续性（Simpson 1991, Sadler & Nordlinger 2006a, 2010, Snijders 2016），以及其他形态句法互动，例如 NP 上的时态/体/语气标记（Nordlinger & Sadler 2004a）、改变价的现象（Austin 1997, Seiss & Nordlinger 2010）和复合谓词（Wilson 1999, Andrews & Manning 1999）。这些将在第 3 节进一步讨论。

鉴于澳大利亚语言在形态上的复杂性——有些是中心语标记型甚至多式综合型，另一些则是重度依存标记型——LFG 对澳大利亚语言的研究主要聚焦于形态—句法接口。正是在这里，澳大利亚语言的数据对 LFG 理论的发展贡献最大，也正是在这里，LFG 并行架构所提供的灵活性——以多对多映射把 c-结构与 f-结构分开——使我们对澳大利亚语言形态句法的分析既自然又具解释力。这种灵活性的关键在于：词（因而形态）可以直接为 f-结构贡献信息，与来自 c-结构的 f-结构信息并列，或取而代之。这使框架能够捕捉一项跨语言概括：形态结构丰富的语言（如澳大利亚语言）往往较少利用短语结构——Bresnan (2001: 7) 用“形态与句法竞争”（morphology competes with syntax）这一口号加以概括——本质上，词和短语是编码相同语法关系的不同手段（Nordlinger & Bresnan 2011）。LFG 基于合一（unification）的架构允许来自不同结构来源的相容信息整合进单一的 f-结构。语法功能独立于 c-结构，加上表达经济性（允许 c-结构中心语可选）和离心 S 范畴等特征，共同促成了框架中对澳大利亚语言的分析，第 3 节将更详细讨论。反过来，这些理论分析及其预测所引发的经验问题，也使人们对多种澳大利亚语言错综复杂的语法结构有了更深入的理解，并解释了 LFG 形式体系对从事澳大利亚语言记录的田野工作者的吸引力。

#sec[在 LFG 中分析的现象]

#subsec[非构型小句结构]

Simpson (1983: 18) 指出：“瓦尔皮里语是澳大利亚中部使用的一种帕马-纽根语言，在它那里，表示谓词与论元之间关系的负担……是由形态而非句法承担的。”因此，在英语等语言中通常与成分结构相关联的许多属性，在瓦尔皮里语中反而与形态结构相关联，包括主语和宾语等语法关系的编码。在像英语这样的构型语言中，语法关系可以与层级成分结构中的位置相关联，如 (7b) 所示。

#ex(7)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.4em, align: (left + top, left + top),
    [a.], [A child chased the dog.],
    [b.], [
      #ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 0.88, (
        [S],
        ([NP #linebreak() #text(size: 7.2pt)[(↑subj)=↓]],
          ([Det #linebreak() #text(size: 7.2pt)[↑=↓]], [a]),
          ([N #linebreak() #text(size: 7.2pt)[↑=↓]], [child])),
        ([VP #linebreak() #text(size: 7.2pt)[↑=↓]],
          ([V #linebreak() #text(size: 7.2pt)[↑=↓]], [chased]),
          ([NP #linebreak() #text(size: 7.2pt)[(↑obj)=↓]],
            ([Det #linebreak() #text(size: 7.2pt)[↑=↓]], [the]),
            ([N #linebreak() #text(size: 7.2pt)[↑=↓]], [dog])))
      )))
    ]
  )
]

在像瓦尔皮里语这样的语言中，成分结构在识别主语和宾语等语法关系方面不起作用，瓦尔皮里语 (8) 中的 NP 可以出现在小句的任何位置而不影响意义这一事实表明了这一点。相反，起编码语法关系信息作用的是格标记，即名词自身携带的形态信息。在 (8) 中，“孩子”上的作格和“狗”上的通格明确地把前者识别为主语 NP、后者识别为宾语 NP，无论它们在成分结构中处于什么位置。

#ex(8)[
  #text(style: "italic", size: 8.8pt)[瓦尔皮里语（Warlpiri）]\
  #grid(columns: 3, column-gutter: 0.5em, row-gutter: 0.12em, align: left,
    [Kurdu-ngku], [maliki], [wajilipu-ngu.],
    [child-erg], [dog.abs], [chase-pst])
  ‘一个孩子追了那只狗。’（Mary Laughren，个人交流）\
  #grid(columns: (auto,), row-gutter: 0.22em,
    [Maliki wajilipu-ngu kurdu-ngku],
    [Wajilipu-ngu kurdu-ngku maliki],
    [Maliki kurdu-ngku wajilipu-ngu],
    [Kurdu-ngku wajilipu-ngu maliki],
    [Wajilipu-ngu maliki kurdu-ngku.])
]

这种语法功能与层级成分结构的脱离称为“非构型性”（non-configurationality），关于瓦尔皮里语以及其他一些依存标记型澳大利亚语言如万巴亚语（Nordlinger 1998b）和吉瓦尔利语（Austin & Bresnan 1996, Austin 2001a）的讨论，一直是关于这类语言在句法上如何区别于更具构型性的语言、以及如何在形式句法理论中最好地表示这些差异的争论的核心。Hale (1983) 指出瓦尔皮里语句法的三个关键属性，认为它们是其非构型结构的特征：“自由语序”，如 (8) 所示；“使用句法上不连续的表达”，即与同一语法关系相关的成分可以在小句中不连续 (9)；以及“广泛使用零形回指”，允许自由省略论元 NP (10)。

#exgl(9, [瓦尔皮里语（Warlpiri）],
  (
    ([Wawirri], [kapi=rna], [panti-rni], [yalumpu]),
    ([kangaroo.abs], [aux=1.sg.sbj], [spear-npst], [that.abs])
  ),
  [我将用矛刺那只袋鼠。], cite: [Hale 1983: 6])

#exgl(10, [瓦尔皮里语（Warlpiri）],
  (
    ([Panti-rni], [ka.]),
    ([spear-npst], [aux])
  ),
  [他/她正在刺他/她/它。], cite: [Hale 1983: 7])

这些属性中的每一个都表明，瓦尔皮里语（以及其他类似的非构型语言）中的语法关系并不由相关论元 NP 的短语结构位置唯一决定。论元 NP 可以在小句中合乎语法地出现在任何位置，而且与同一语法功能相关的位置可以有多个且不连续，这一事实表明标准的 X′ 理论向心原则在这些语言中并不统一适用。论元 NP 的自由省略表明，关于语法关系的信息可以在小句的其他地方编码（例如作为动词词汇和/或形态内容的一部分），而不一定通过短语结构位置。Austin & Bresnan (1996) 表明，这三个属性彼此独立变化，例如一种语言可以是非构型的却不允许“不连续 NP”；相反，对非构型性具有定义意义的事实是：语法关系并不直接由短语结构位置定义。

Simpson (1983, 1991)（另见 Hale 1983, Austin & Bresnan 1996, Nordlinger 1998b）论证说，这种非构型性支持一种把短语结构成分性与功能关系分离的理论模型，如 LFG 那样（Austin & Bresnan 1996 称之为“双重结构”假设）。LFG 中 c-结构的原则除了 X′ 理论确定的标准范畴外，还包括一个非投射范畴 S，它与这些其他范畴的区别在于它不由与自身同类的成分充当中心语（离心）（Bresnan 2001；另见 Andrews 2023a [本卷]）。c-结构中这一范畴的可用性使语言可以拥有非层级、非构型的短语结构。由于该范畴是非投射且离心的，它可以拥有任何范畴的中心语；又由于它不受 X′ 理论约束，它可以支配多个并不具有向心结构中典型姐妹关系的成分。因此，S 可以定义一个完全扁平的短语结构，其中所有成分都是姐妹——都是小句的女儿——并且功能标注可以自由指派给所有成分，从而捕捉自由语序和不连续成分的可能性等属性。按照 Austin & Bresnan (1996) 对瓦尔皮里语 c-结构的分析，一个基本瓦尔皮里语句子的 c-结构可以如 (11) 所示：#footnote[注意，这个 c-结构比图 2 中所示的简化版本更精细，它捕捉了助词必须出现在第二位这一事实。更详细的讨论见 Austin & Bresnan (1996)。]

#ex(11)[
  #ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 0.95, (
    [IP],
    ([XP #linebreak() #text(size: 7.2pt)[(↑foc)=↓]]),
    ([I′ #linebreak() #text(size: 7.2pt)[↑=↓]],
      ([I #linebreak() #text(size: 7.2pt)[↑=↓]]),
      ([S #linebreak() #text(size: 7.2pt)[↑=↓]],
        ([C#super[+] #linebreak() #text(size: 7.2pt)[(↑(gf))=↓]])))
  )))
  #v(0.26em)
  其中 C = X#super[0]，或 NP
]

在这一结构中，非构型范畴 S 作为 I 的姐妹生成在 IP 内。#footnote[在一些非构型语言如吉瓦尔利语（Austin & Bresnan 1996）中，可能没有证据支持 IP，因此小句的顶层节点就是 S。] I 是助词的位置，IP 的（可选）标示语承载焦点这一语篇功能。与 S 的成分相关联的标注 (↑(gf)) = ↓ 表明，功能标注 ↑=↓（中心语关系）和 (↑gf) = ↓（其中 gf 代表所有可能语法功能的析取）在 S 内被自由指派（Simpson 1991, Austin & Bresnan 1996）。实际上这意味着在 S 内根本没有指派任何特定功能。相反，正是形态中编码的信息结合完整性（Completeness）和连贯性（Coherence）原则（见 Belyaev 2023 [本卷]）保证了合乎语法的 c-结构和 f-结构。

LFG 中的表达经济性原则（Economy of Expression，Bresnan 2001）规定，所有短语结构节点除非由独立原则要求，否则都是可选的。这允许零形回指的可能性，因为如果相关语法功能信息也由形态信息（或结构中其他东西）提供，论元 NP 就不是必需的。主语和宾语等语法关系在 f-结构上编码，而由于 LFG 中的词可以像句法短语一样向 f-结构贡献信息（Belyaev 2023 [本卷]），词可以直接向 f-结构贡献语法功能信息，而不需要这类信息也反映在短语结构中。这为不同语言在何处以及如何编码语法功能信息提供了极大的灵活性，甚至允许语言在短语句法和形态中冗余地表达它，只要信息在 f-结构的合一之下是相容的（详细讨论见 Nordlinger (1998b: 第 3 章)）。像吉瓦尔利语（Austin 2001a）这样的依存标记型非构型语言主要把语法功能信息编码在格标记形态中，而像比宁格-贡沃克语这样的中心语标记型非构型语言则通过动词形态做到这一点。瓦尔皮里语同时具有格标记和代词论元附着词，结合了这两种属性。这些选项及其在 LFG 中的处理如下所示（例子重复自上文 (1)、(5) 和 (9)）：

#block(breakable: false, width: 100%)[
#ex(12)[
  #exgl-body[
    #text(style: "italic", size: 8.8pt)[吉瓦尔利语（Jiwarli）]\
    #grid(columns: 3, column-gutter: 0.45em, row-gutter: 0.12em, align: left,
      [Ngatha], [tharla-laartu], [ngurru-martu-nha.],
      [1sg.erg], [feed-usit], [old.man-group-acc])
    ‘我过去常喂那些老人。’#footnote[本例改写自 Austin (2001a: 310)。为简化呈现结构，这里省略了附加语短语 pirru-ngku “用肉”。]
  ]
  #v(0.2em)
  #grid(columns: (1.15fr, 1fr), column-gutter: 1.0em, align: horizon,
    ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 0.9, (
      [S #linebreak() #text(size: 7.2pt)[↑=↓]],
      ([NP #linebreak() #text(size: 7.2pt)[(↑gf)=↓]],
        ([N #linebreak() #text(size: 7.2pt)[↑=↓]], [ngatha])),
      ([V #linebreak() #text(size: 7.2pt)[↑=↓]], [tharla-laartu]),
      ([NP #linebreak() #text(size: 7.2pt)[(↑gf)=↓]],
        ([N #linebreak() #text(size: 7.2pt)[↑=↓]], [ngurru-martu-nha]))
    ))),
    align(center)[
      #fs(
        ("PRED", "‘FEED〈SUBJ,OBJ〉’"),
        ("MOOD", "USIT"),
        ("SUBJ", fs(("PRED", "‘PRO’"), ("PERS", 1), ("NUM", "SG"), ("CASE", "ERG"))),
        ("OBJ", fs(("PRED", "‘OLD.MAN’"), ("NUM", "PAUCAL"), ("CASE", "ACC")))
      )
    ]
  )
]
]

#ex(13)[
  #exgl-body[
    #text(style: "italic", size: 8.8pt)[比宁格-贡沃克语（Bininj Gun-wok）]\
    #grid(columns: 1, column-gutter: 0.5em, row-gutter: 0.12em, align: left,
      [Nga-ban-marne-dulk-djobge-ng.],
      [1sg.sbj-3pl.obj-ben-tree-cut-pst.pfv])
    ‘我为他们砍了那棵树。’
  ]
  #v(0.2em)
  #grid(columns: (1fr, 1fr), column-gutter: 1.0em, align: horizon,
    ctreebox(above: 0.1em, below: 0.1em, ctree((
      [S #linebreak() #text(size: 7.2pt)[↑=↓]],
      ([V #linebreak() #text(size: 7.2pt)[↑=↓]], [nga-ban-marne-dulk-djobge-ng])
    ))),
    align(center)[
      #fs(
        ("PRED", [‘CUT-FOR〈SUBJ,OBJ,OBL#sub[BEN]〉’]),
        ("TENSE", "PST.PFV"),
        ("SUBJ", fs(("PRED", "‘PRO’"), ("PERS", 1), ("NUM", "SG"))),
        ("OBJ", fs(("PRED", "‘TREE’"))),
        ([OBL#sub[BEN]], fs(("PRED", "‘PRO’"), ("PERS", 3), ("NUM", "PL")))
      )
    ]
  )
]

#ex(14)[
  #exgl-body[
    #text(style: "italic", size: 8.8pt)[瓦尔皮里语（Warlpiri）]\
    #grid(columns: 4, column-gutter: 0.4em, row-gutter: 0.12em, align: left,
      [Wawirri], [kapi=rna], [panti-rni], [yalumpu],
      [kangaroo.abs], [aux=1.sg.sbj], [spear-npst], [that.abs])
    ‘我将用矛刺那只袋鼠。’
  ]
  #v(0.2em)
  #grid(columns: (1.1fr, 1fr), column-gutter: 1.0em, align: horizon,
    ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 0.88, (
      [IP],
      ([NP #linebreak() #text(size: 7.2pt)[(↑foc)=↓]],
        ([N #linebreak() #text(size: 7.2pt)[↑=↓]], [wawirri])),
      ([I′ #linebreak() #text(size: 7.2pt)[↑=↓]],
        ([I #linebreak() #text(size: 7.2pt)[↑=↓]], [kapi=rna]),
        ([S #linebreak() #text(size: 7.2pt)[↑=↓]],
          ([V #linebreak() #text(size: 7.2pt)[↑=↓]], [panti-rni]),
          ([NP #linebreak() #text(size: 7.2pt)[(↑obj)=↓]],
            ([N #linebreak() #text(size: 7.2pt)[↑=↓]], [yalumpu]))))
    ))),
    align(center)[
      #fs(
        ("PRED", "‘SPEAR〈SUBJ,OBJ〉’"),
        ("TENSE", "FUT"),
        ("FOC", text(size: 8.2pt)[与 OBJ 共享]),
        ("SUBJ", fs(("PRED", "‘PRO’"), ("PERS", 1), ("NUM", "SG"))),
        ("OBJ", fs(("PRED", "‘KANGAROO’"), ("DET", "+"), ("CASE", "ABS")))
      )
    ]
  )
]

在中心语标记型语言中，语法功能信息作为屈折动词词条的一部分被编码，以通常的方式与动词一致形态相关联（详见 Haug 2023 [本卷]，另见 Börjars et al. 2019: 第 4 章）。考虑如 (15) 所示的比宁格-贡沃克语动词，其词条如 (16) 所示。遵循 Bresnan & Mchombo (1987)，与动词形态相关的 pred 值是可选的，以捕捉动词可以选择性地与外部论元 NP 组合这一事实。当小句中没有共指 NP 时，完整性原则将确保 pred ‘pro’ 特征出现，否则所得的 f-结构将是不完整的，包含缺少 pred 特征的主语和宾语。然而，当存在共指 NP 时，如例 (15)，obj 的 pred 特征将被省略，因为它无法与外部宾语 NP 的 pred 值合一（关于唯一性原则和 pred 值的讨论见 Belyaev 2023 [本卷]）。这种灵活性捕捉了以下事实：这样的动词形态可以充当代词论元，也可以在外部 NP 存在时充当一致形态（见 Toivonen 2023 [本卷]）。

#exgl(15, [比宁格-贡沃克语（Bininj Gun-wok）],
  (
    ([Abanmani-na-ng], [bininj.]),
    ([1sg.sbj:3du.obj-see-pst.pfv], [man])
  ),
  [我看见了那两个男人。], cite: [Evans 2003: 417])

#ex(16)[
  #grid(columns: (auto, auto), column-gutter: 1.2em, row-gutter: 0.28em, align: (left + horizon, left + horizon),
    [abanmaninang], [#box[$"(↑pred)" = "‘see〈subj,obj〉’"$]],
    [], [#box[$"(↑tense)" = "pst.pfv"$]],
    [], [#box[$"((↑subj pred)" = "‘pro’")$]],
    [], [#box[$"(↑subj pers)" = 1$]],
    [], [#box[$"(↑subj num)" = "sg"$]],
    [], [#box[$"((↑obj pred)" = "‘pro’")$]],
    [], [#box[$"(↑obj pers)" = 3$]],
    [], [#box[$"(↑obj num)" = "du"$]]
  )
]

在依存标记型语言如吉瓦尔利语和瓦尔皮里语中，语法功能信息由格形态编码。LFG 中已有若干不同方法来捕捉这一点。Simpson (1983, 1991) 采用一种动词中介的方法，即动词在其词条中选择论元的格值。因此，像 panti- “刺” 这样的动词会在其词条中包含 (↑subj case)=erg 和 (↑obj case)=abs，这些必须与 f-结构中 NP 的格值合一，并受完整性和连贯性原则约束。Nordlinger & Bresnan (2011) 用 (17) 这类格条件句补充动词中介方法，从而捕捉格与语法功能编码之间存在直接关系这一概括。

#ex(17)[
  #align(center)[#box[$(↓ "case") = kappa => (↑ "gf") = ↓$]]
]

其思想是，每个格值（这里用 𝜅 表示）在语法中与一组语法功能相关联。例如，瓦尔皮里语作格的格条件句可能如 (18) 所示，它规定带有作格的成分要与主语语法功能相关联：

#ex(18)[
  #align(center)[#box[$(↓ "case") = "erg" => (↑ "subj") = ↓$]]
]

因此，凭借其格值，每个 NP 被指派一个语法功能（或一组可能的功能）。此外，动词和其他词汇谓词选择其论元的格特征。#footnote[在大多数情况下，这可以从动词的论元结构预测出来，因此可以用一条词汇规则覆盖。] NP 的可能功能与谓词要求之间的合一，结合唯一性、完整性和连贯性的一般原则，确保 c-结构中的 NP 在相应 f-结构中被关联到适当的语法功能。

例如，像 wajilipi- “追” 这样的及物动词词干要求其主语带作格、其宾语带通格，因此对应于如下 f-结构：

#ex(19)[
  #align(center)[
    #fs(
      ("PRED", "‘CHASE〈SUBJ,OBJ〉’"),
      ("SUBJ", fs(("CASE", "ERG"))),
      ("OBJ", fs(("CASE", "ABS")))
    )
  ]
]

以该动词词干为中心词的句子，满足完整性和连贯性的 f-结构只能是那些通格 NP 被识别为 obj 语法功能、作格 NP 被识别为 subj 语法功能的 f-结构。因此，(20a) 中句子的 f-结构就是 (20b) 所给出的结构。

#ex(20)[
  #grid(columns: (1.6em, 1fr), column-gutter: 0.4em, row-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #text(style: "italic", size: 8.8pt)[瓦尔皮里语（Warlpiri）]\
      #grid(columns: 3, column-gutter: 0.45em, row-gutter: 0.12em, align: left,
        [Kurdu-ngku], [maliki], [wajilipu-ngu.],
        [child-erg], [dog.abs], [chase-pst])
      ‘一个孩子追了那只狗。’
    ],
    [b.], [
      #align(center)[
        #fs(
          ("PRED", "‘CHASE〈SUBJ,OBJ〉’"),
          ("TENSE", "PST"),
          ("SUBJ", fs(("PRED", "‘CHILD’"), ("CASE", "ERG"))),
          ("OBJ", fs(("PRED", "‘DOG’"), ("CASE", "ABS")))
        )
      ]
    ]
  )
]

Nordlinger (1998b) 提供了第三种分析格形态及其在编码语法关系中作用的方法，称为“建构性格”（constructive case）。第 3.3 节将更详细地讨论。

近年来，对澳大利亚语言非构型性及其在 LFG 中处理的讨论已扩展到整合信息结构及其与不同语序可能性的互动。Simpson (2007) 聚焦瓦尔皮里语及其不同语序的语用约束；Austin (2001a) 也对吉瓦尔利语作了讨论。Snijders (2015) 在早期 LFG 工作基础上扩展，提出了一种把信息结构整合进分析的构型性类型学，并把讨论扩展到澳大利亚语言之外。

#subsec[灵活的 NP 结构]

许多澳大利亚语言的另一个共同特征——也是 LFG 中理论工作的主题——是 NP 结构的灵活性。#footnote[近年来更详细地研究澳大利亚语言这一方面的成果包括 Louagie & Verstraete (2016)、Louagie (2020) 和 Reinöhl (2020)。这些类型学研究的具体细节尚未在 LFG 分析中得到充分处理。] 尽管一些研究者（包括 Hale 1983）认为这一现象对非构型性问题至关重要，但事实上——正如 Austin & Bresnan (1996)、Nordlinger (1998b) 等人所论证的——这两个现象在逻辑上是不同的，当然它们可以在一种语言中共存，如在瓦尔皮里语（Hale 1983）、吉瓦尔利语（Austin 2001a）、万巴亚语（Nordlinger 1998b）以及许多其他澳大利亚语言中所见。然而，一种语言可以在小句层面是非构型的，同时拥有严格定义且不灵活的 NP。这正是我们在澳大利亚语言卡亚迪尔德语（Evans 1995）和穆林帕塔语（Mujkic 2013）中所看到的，例如，这两种语言都有清晰定义的 NP 成分，几乎没有或完全没有不连续性，同时在小句层面允许极大的语序自由，且语法关系与短语结构没有明确关联。因此，这类语言如第 3.1 节所讨论的那样是非构型的，尽管不允许不连续的名词短语。

（一些）澳大利亚语言中 NP 结构的灵活性在 LFG 文献中主要从两个不同方面加以处理。第一个是 NP 不连续性，其一般 LFG 处理方法已在上面第 3.1 节讨论（另见 Snijders 2016 和 Börjars & Lowe 2023 [本卷]）。第二个是名词并置（nominal juxtaposition）——即许多语义上不同的 NP 结构，包括并列，都通过在看似扁平的 NP 结构中简单并置名词来表达（Sadler & Nordlinger 2006a, 2010）。Sadler & Nordlinger (2010) 提供了以下说明性例子：

#ex(21)[
  #text(style: "italic", size: 8.8pt)[并列（Nyangumarta）]\
  #grid(columns: 9, column-gutter: 0.28em, row-gutter: 0.12em, align: left,
    [Pala-nga], [ngatu], [jarri-nya-pinti-ngi,], [mima-nikinyi-yi], [puluku,], [kujarra], [kangkuru-jirri], [waraja], [yalapara.],
    [that-loc], [stationary], [inch-nmlz-assoc-loc], [wait.for-ipfv-3pl.sbj], [3du.dat], [two], [kangaroo-du], [one], [goanna])
  ‘就在那里，在终点线上，那两只袋鼠和一只巨蜥在等那两个人。’（Sharp 2004: 315）
]

#exgl(22, [类指—特指（Yidiny）],
  (
    ([Gana], [mayi], [jimirr], [jula:lin.]),
    ([try], [vegetable(abs)], [yam(abs)], [dig.going.imp])
  ),
  [去试着挖些山药吧！], cite: [Dixon 1977: 247], note: [#footnote[这个伊迪尼语例子已改写为标准实用正字法，其中 “ny” 表示硬腭鼻音，“j” 表示硬腭塞音，“rr” 表示齿龈颤音。]])

#exgl(23, [同位语（Wambaya）],
  (
    ([Garidi-ni], [bungmanyi-ni], [gin-amany], [yanybi.]),
    ([husband-erg], [old.man-erg], [3sg.m.sbj-pst.twd], [get])
  ),
  [（她的）老伴儿丈夫过来接（她）了。], cite: [Nordlinger 1998a: 133])

#exgl(24, [包含式（Kayardild）],
  (
    ([Nga-rr-a], [kajakaja], [warra-ja], [thaa-th.]),
    ([1-du-nom], [daddy.nom], [go-act], [return-act])
  ),
  [爸爸和我将要去。（字面：我们两个，包括爸爸，要去）], cite: [Evans 1995: 249])

Sadler & Nordlinger (2010) 借鉴标准的 LFG 并列处理（Dalrymple & Kaplan 2000）来分析像 (21) 这样的无连接词并列结构。因此，并列结构由 (25) 中的 c-结构规则许可，其中 X 是取值范围覆盖 N 和 NP 的元变量，而并列所特有的 pers 和 num 特征的句法分解则由与每个并列项相关联的模板 \@np-cnjt 捕捉，其定义如 (26) 所示。(21) 中并列 NP 的所得 f-结构如 (27) 所示。

#ex(25)[
  #align(center)[
    #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.9em, row-gutter: 0.3em, align: center,
      [X], [$arrow.r$], [X], [,], [X],
      [], [], [#box[$↓ in ↑$]], [], [#box[$↓ in ↑$]],
      [], [], [\@np-cnjt] , [], [\@np-cnjt]
    )
  ]
]

#ex(26)[
  #grid(columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.22em, align: (left + top, left + top),
    [np-cnjt:], [
      #grid(columns: (auto,), row-gutter: 0.22em,
        [#box[$(↓ "ind pers") subset.eq (↑ "ind pers")$]],
        [#box[$(↓ "ind num") subset.eq (↑ "ind num")$]])
    ]
  )
]

#ex(27)[
  #align(center)[
    #fs(
      ("INDEX", fs(("PERS", 3), ("NUM", "PL"))),
      (fset(
        fs(("PRED", "‘GOANNA’"), ("INDEX", fs(("PERS", 3), ("NUM", "SG")))),
        fs(("PRED", "‘KANGAROO’"), ("INDEX", fs(("PERS", 3), ("NUM", "DU"))))
      ),)
    )
  ]
]

Sadler & Nordlinger (2010) 表明，通过结合上文第 3.1 节讨论的标准 LFG 不连续性和非构型性处理方法，这种并列分析方法也很自然地扩展到像 (28) 这样的不连续例子。由于表达经济性允许所有节点都是可选的，除非另有独立要求，每个不连续并列项都可以在 c-结构上表示为一个只有一个女儿在场的并列结构 (29)，对应于 (30) 中的 f-结构。

#exgl(28, [库克塔约雷语（Kuuk Thaayorre）],
  (
    ([Ngul], [ngay], [kirk], [kempthe], [kal-m], [thul=yuk.]),
    ([then], [1sg(erg)], [spear(acc)], [apart], [carry-pst.ipfv], [woomera(acc)=stuff])
  ),
  [我过去常把长矛和回旋镖分开携带。], cite: [Gaby 2006: 320])

#ex(29)[
  #ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 0.82, (
    [S],
    ([NP #linebreak() #text(size: 7.2pt)[(↑ SUBJ)=↓]],
      ([N #linebreak() #text(size: 7.2pt)[↑=↓]], [I])),
    ([NP #linebreak() #text(size: 7.2pt)[(↑ OBJ)=↓#sub[a]]],
      ([N #linebreak() #text(size: 7.2pt)[↓#sub[c] ∈ ↑]], [spears])),
    ([NP #linebreak() #text(size: 7.2pt)[↓ ∈ (↑ ADJ)]],
      ([N #linebreak() #text(size: 7.2pt)[↑=↓]], [apart])),
    ([V #linebreak() #text(size: 7.2pt)[↑=↓]], [carry]),
    ([NP #linebreak() #text(size: 7.2pt)[(↑ OBJ)=↓#sub[b]]],
      ([N #linebreak() #text(size: 7.2pt)[↓#sub[d] ∈ ↑]], [woomeras]))
  )))
]

#ex(30)[
  #align(center)[
    #fs(
      ("PRED", "‘CARRY〈SUBJ,OBJ〉’"),
      ("ADJ", fset(fs(("PRED", "‘APART’")))),
      ("SUBJ", fs(("PRED", "‘PRO’"), ("INDEX", fs(("PERS", 1), ("NUM", "SG"))))),
      ("OBJ", fs(
        (grid(columns: (auto, auto), column-gutter: 0.25em, align: (left + bottom, left + bottom),
          fset(
            fs(("PRED", "‘SPEAR’"), ("CASE", "ACC"), ("INDEX", fs(("PERS", 3), ("NUM", "PL")))),
            fs(("PRED", "‘WOOMERA’"), ("CASE", "ACC"), ("INDEX", fs(("PERS", 3), ("NUM", "PL"))))
          ),
          [#sub[a]#sub[b]]
        ),),
        ("INDEX", fs(("PERS", 3), ("NUM", "PL")))
      ))
    )
  ]
]

上面例示的所有其他名词并置实例也被假定具有相同的句法结构，它们之间的差异源于一致特征分布和语义的差异。例如，像 (23) 这样的同位语短语由 (31) 中的 c-结构规则生成，它与 (25) 中给出的并列 c-结构规则相同，区别只在于每个并列项关联的是同位语模板 \@np-appos 而非 \@np-cnjt。同位语模板管理一致特征的分布，如 (32) 所示。这确保并列结构具有与每个并列项相同的 index 特征，如 (33) 中的 f-结构所示。

#ex(31)[
  #align(center)[
    #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.9em, row-gutter: 0.3em, align: center,
      [X], [$arrow.r$], [X], [,], [X],
      [], [], [#box[$↓ in ↑$]], [], [#box[$↓ in ↑$]],
      [], [], [\@np-appos] , [], [\@np-appos]
    )
  ]
]

#ex(32)[
  #grid(columns: (auto, 1fr), column-gutter: 0.5em, align: (left + top, left + top),
    [np-appos:], [#box[$(↓ "ind") subset.eq (↑ "ind")$]]
  )
]

#ex(33)[
  #align(center)[
    #fs(
      ("INDEX", fs(("PERS", 3), ("NUM", "SG"), ("GEND", "MASC"))),
      (fset(
        fs(("PRED", "‘HUSBAND’"), ("INDEX", fs(("PERS", 3), ("NUM", "SG"), ("GEND", "MASC")))),
        fs(("PRED", "‘OLD.MAN’"), ("INDEX", fs(("PERS", 3), ("NUM", "SG"), ("GEND", "MASC"))))
      ),)
    )
  ]
]

Sadler & Nordlinger (2010) 表明，通过假定所有并置结构共享相同的句法结构（除上面例示的一致特征分布差异外），同时映射到不同的语义，可以在 LFG 中捕捉不同的并置结构。这样，LFG 的灵活架构为许多澳大利亚语言共有的一系列并置名词构式提供了统一的分析，同时通过已在并列分析中独立得到动机支持的混合结构（Dalrymple & Kaplan 2000），仍能说明它们的语义差异（另见 Patejuk 2023 [本卷]）。

#subsec[建构性格与格叠加]

上文第 3.1 节我们看到，非构型语言中的格标记可以编码语法关系，并看到在 LFG 中捕捉这一点的一种方法是使用格条件句。Nordlinger (1998b) 提供了另一种方法，称为建构性格，它使用由内向外函数应用（inside-out function application，见 Belyaev 2023 [本卷]）来捕捉以下事实：语法功能信息直接来自格形态本身。回到 (20a) 中讨论的瓦尔皮里语例子，在建构性格方法下，与 erg 格相关联的功能信息将如 (34) 所示：#footnote[为说明方便，这是一个稍微简化的表示。事实上 Nordlinger (1998b: 73) 建议，作格的语法功能信息应为 ((subj ↑) obj)，以捕捉它只用于及物主语（即同时包含 obj 语法功能的 f-结构的主语）这一事实。]

#ex(34)[
  #grid(columns: (auto,), row-gutter: 0.25em,
    [#box[$(↑ "case") = "erg"$]],
    [#box[$("subj" thin ↑)$]]
  )
]

这一功能描写中的第二行规定，与格形态相关联的 f-结构（即 ↑）是更高层 f-结构中 subj 函数的值。因此，屈折名词 kurdu-ngku “孩子-作格” 不仅编码该名词带作格屈折这一事实，还编码该名词充当更高小句的主语，这对应于 (35) 给出的 f-结构：

#ex(35)[
  #align(center)[
    #fs(
      ("SUBJ", fs(("PRED", "‘CHILD’"), ("CASE", "ERG")))
    )
  ]
]

这种方法的好处是，比第 3.1 节描述的动词中介方法更准确地捕捉依存标记的本质，因为带格屈折的名词自身携带有关它在更高小句 f-结构中所具有的语法功能的信息。进一步的益处（Nordlinger 1998b 详细讨论）是，它可以直截了当地捕捉依存标记型澳大利亚语言中发现的其他格行为，如格叠加（Dench & Evans 1988, Andrews 1996），以及用格形态标记时态/体/语气等小句信息。

格叠加源于丰富的格一致，即一个名词可以携带多个格标记，每个格标记都标示与更高层结构的关系。考虑以下例子：

#exgl(36, [瓦尔皮里语（Warlpiri）],
  (
    ([Karnta-ngku], [ka=rla], [kurdu-ku], [miyi], [yi-nyi], [parraja-rla-ku.]),
    ([woman-erg], [prs=3.dat], [baby-dat], [food.abs], [give-npst], [coolamon-loc-dat])
  ),
  [那个女人正在把食物给（躺在）摇篮里的婴儿。], cite: [Simpson 1991: 206],
  size: 8.0pt)

#exgl(37, [马图图尼拉语（Martuthunira）],
  (
    ([Ngayu], [nhuwa-lhala], [tharnta-a], [kupuyu-marta-a], [thara-ngka-marta-a.]),
    ([1.sg.nom], [spear-pst], [euro-acc], [little-prop-acc], [pouch-loc-prop-acc])
  ),
  [我刺中了一只长着幼崽（在育儿袋里）的岩袋鼠。], cite: [Dench & Evans 1988: 7],
  size: 8.0pt)

在 (36) 中，带位置格的名词 parraja-rla “摇篮” 携带一个额外的与它所修饰的与格名词 kurdu-ku “婴儿” 相一致的格标记。因此，“摇篮” 上的格标记规定了两种不同的结构关系：首先，位置格规定 “摇篮” 作为位置附加语的一部分；然后，与格规定这一位置附加语是更高层带与格斜格论元的一部分。在 (37) 中，嵌入最深的词项 thara “育儿袋” 带有三个格标记屈折，每个格标记规定依次更高的结构关系。因此，单个屈折名词 thara-ngka-marta-a 构造出 (38) 所示的 f-结构。

#ex(38)[
  #align(center)[
    #fs(
      ("OBJ", fs(
        ("CASE", "ACC"),
        ("ADJPROP", fset(fs(
          ("CASE", "PROP"),
          ("ADJLOC", fset(fs(("PRED", "‘POUCH’"), ("CASE", "LOC"))))
        )))
      ))
    )
  ]
]

Nordlinger (1998b) 表明，这种方法可以解释澳大利亚语言中的一系列格叠加结构，以及格叠加与数标记和领属的互动（见该书第 4、5 章）。Sadler & Nordlinger (2004, 2006b) 扩展并改进了 Nordlinger 的形式分析，提供了一种更好地整合进 LFG 形态—句法接口方法的分析（Sadler & Nordlinger 2004），并展示了如何用形态的 realizational 方法重新表述 Nordlinger 原先基于语素的分析（Sadler & Nordlinger 2006b）。在一些澳大利亚语言中，格形态还可以在复杂小句中用来编码跨小句指称和小句连接关系。关于如何在建构性格方法中解释这种格的用法，见 Nordlinger (2000) 和 Austin (2016)。

格形态向小句 f-结构提供信息（通过赋予其一个语法功能）这一事实，也允许格形态贡献其他类型的小句信息，如时态/体/语气。#footnote[格形态与小句之间另一种类型的互动出现在也可充当小句谓词的语义格中；见 Simpson (1991) 的讨论。] Nordlinger (1998b: 第 4 章) 表明，这也在一些澳大利亚语言中发现，并可以用建构性格方法直接解释。例如，在皮塔皮塔语（Blake 1987）中有两个作格语素，一个用于将来时，另一个用于非将来时。与它们各自相关联的信息可表示如下，其中每个词条中的第二个 f-描写规定带格标记的名词在其中具有语法功能的 f-结构（即小句 f-结构）具有特定的时态值。与格标记相关联的时态信息将与包含动词时态信息的小句 f-结构合一，从而贡献小句的整体时态值。

#ex(39)[
  #grid(columns: (auto, auto), column-gutter: 1.0em, row-gutter: 0.25em, align: (left + horizon, left + horizon),
    [-lu], [#box[$(↑ "case") = "erg"$]],
    [], [#box[$"((subj " ↑ ") tense)" != "fut"$]]
  )
]

#ex(40)[
  #grid(columns: (auto, auto), column-gutter: 1.0em, row-gutter: 0.25em, align: (left + horizon, left + horizon),
    [-ngu], [#box[$(↑ "case") = "erg"$]],
    [], [#box[$"((subj " ↑ ") tense)" = "fut"$]]
  )
]

虽然格这类名词形态贡献时态/体/语气这类小句层面信息在类型学上并不常见，但 Nordlinger & Sadler (2004a,b) 表明，它在世界语言中确实存在。关于 LFG 框架中格的更详细讨论，见 Butt 2023 [本卷]。

#subsec[复合谓词]

许多澳大利亚语言有由轻动词（light verb）和副动词（coverb）结构构成的复合谓词（更详细的讨论见 Andrews 2023b [本卷]；这里聚焦的构式类型相当于该章的 (1b) 型）。Schultze-Berndt (2000)、McGregor (2000) 和 Bowern (2014) 对澳大利亚语言中的这些构式有详细讨论。Schultze-Berndt 关于贾明琼语的讨论中的一个例子见 (41)。

#exgl(41, [贾明琼语（Jaminjung）],
  (
    ([walig], [gani-ma-m], [barrig.]),
    ([go.round], [3sg:3sg-hit-prs], [paddock])
  ),
  [他在栅栏周围（绕了一整圈）走。], cite: [Schultze-Berndt 2000: 4])

在这种构式中，小句谓词由一个有限的屈折动词（如 gani-ma-m）与一个副动词（如 walig）组合而成。该构式的两个成分属于不同的词汇类别，因此在形态和句法上都不同。有限动词带有时态/体/语气以及其他动词屈折范畴（如主语和宾语特征）的屈折。它们构成一个封闭类——在许多语言中局限于 10 到 30 个成员之间——并且往往具有更一般的语义（至少在该复合谓词内部是如此）。另一方面，副动词通常不带屈折，构成一个大的开放类，并贡献更具体的语义内容。这两个成分共同决定论元结构和事件语义，因此共同构造小句谓词。在发现这些构式的北澳大利亚语言中（见 Bowern 2014），大多数谓词都以这种方式是复合的。

Wilson (1999) 对瓦吉曼语中此类复合谓词提供了详细的 LFG 分析。Wilson 表明，瓦吉曼语中的有限动词和副动词都是吸收论元的谓词，因此各自有自己的 pred 值；然而复合谓词充当一个句法小句的中心语，而在 LFG 中这要求 f-结构上有一个单一的小句 pred。为了解释这一点，Wilson 发展了一种复合谓词形成的分析，使用一种谓词融合（predicate fusion），借助 Jackendoff (1990) 的词汇—概念结构（lexical-conceptual structures）建模，并借鉴了 Alsina (1993, 1996)、Butt (1995, 1997)、Mohanan (1994, 1997) 和 Andrews & Manning (1999) 较早的 LFG 工作。

Wilson 的分析遵循 Butt (1995, 1997) 使用词汇概念结构（lcss）来建模复合谓词形成，但遵循 Andrews & Manning (1999) 把这些放在 f-结构（而非 Butt 放在 a-结构）中，用更精细的 lcs 属性取代 pred 属性。Wilson 提出，副动词的 lcs 融合进有限动词 lcs 中任何能够与之合一的位置（Wilson 1999: 142）。作为说明性例子，考虑 (42) 中的复合谓词：

#exgl(42, [瓦吉曼语（Wagiman）],
  (
    ([guk-ga], [nge-ge-na], [gahan], [warri-buga?]),
    ([sleep-asp], [2sg-put-pst], [that], [child-pl])
  ),
  [你把孩子们哄睡了吗？], cite: [Wilson 1999: 136])

按照 Wilson 的分析，有限动词 nge-ge-na 的 lcs 如 (43) 所示，副动词 guk- 的 lcs如 (44) 所示。#footnote[在 lcss 和相关属性值矩阵（avms）中使用的缩写如下：带下标的 A 表示必须与语法功能相联系的位置——在 avms 中这些对应于值为 “yes” 的 A-MARK 属性；“Ident” 代表 Identificational，用于把原本空间性的函数（如 BE 或 AT）扩展到归属性（ascription）的语义场（因此 ATIdent 描写一种属性而非位置）；avms 中 FUNC 属性的值是扩展实体的函数（例如 GO、CAUSE 等）。“Thing” 实体不由函数扩展，但它们可以包含关于其指称的信息，这些信息存储在 CONTENT 属性中。]

#ex(43)[
  #box[[Event CAUSE([Thing ]#sub[A], [Event BECOME ([State BE([Thing ]#sub[A],[Place —])])])]]
]

#ex(44)[
  #box[[State BEIdent ([Thing ]#sub[A],[Place ATIdent ([Property asleep])])]]
]

它们可以分别表示为属性值矩阵，如 (45) 和 (46) 所示。

#ex(45)[
  #text(size: 8.4pt)[摘自 Wilson (1999: 145，例 (36))：]\
  #align(center)[
    #fs(
      ("TYPE", "Event"),
      ("FUNC", "CAUSE"),
      ("ARG1", fs(("TYPE", "Thing"), ("CONTENT", "∅"), ("A-MARK", "yes"))),
      ("ARG2", fs(
        ("TYPE", "Event"),
        ("FUNC", "BECOME"),
        ("ARG1", fs(
          ("TYPE", "State"),
          ("FUNC", "BE"),
          ("ARG1", fs(("TYPE", "Thing"), ("CONTENT", "∅"), ("A-MARK", "yes"))),
          ("ARG2", fs(("TYPE", "Place")))
        ))
      ))
    )
  ]
]

#ex(46)[
  #text(size: 8.4pt)[摘自 Wilson (1999: 147，例 (39))：]\
  #align(center)[
    #fs(
      ("TYPE", "State"),
      ("FUNC", "BE"),
      ("FIELD", "Ident"),
      ("ARG1", fs(("TYPE", "Thing"), ("CONTENT", "∅"), ("A-MARK", "yes"))),
      ("ARG2", fs(
        ("TYPE", "Place"),
        ("FUNC", "AT"),
        ("FIELD", "Ident"),
        ("ARG1", fs(("TYPE", "Property"), ("CONTENT", "asleep")))
      ))
    )
  ]
]

在 (42) 中创建复合谓词的 c-结构规则包含功能标注，通过这些 lcss 的合一许可并约束谓词融合。这如 (47) 所示，其中 C 是范畴 “副动词”（coverb）（Wilson 1999: 144）。

#ex(47)[
  #align(center)[
    #grid(columns: (auto, auto, auto, auto), column-gutter: 0.7em, align: (left + horizon, center + horizon, left + horizon, left + horizon),
      [#box[$overline("V")$]], [#box[$arrow.r$]],
      [#box[(　C　)]],
      [#box[,　V　↑=↓]])
    #v(0.15em)
    #text(size: 8pt)[C 上的标注：↑#sub[LCS] = ↓#sub[LCS]；(↑lcs sf\*) = (↓lcs)]
  ]
]

有限动词标注为 ↑=↓，以便其时态、体等屈折特征以及关于主语和宾语的信息贡献给复合谓词最终也贡献给小句的 f-结构。与副动词相关的标注确保：(i) 除 lcs 之外与副动词相关的所有信息（例如任何体信息）都贡献给复合谓词的 f-结构；(ii) 副动词的 lcs 融合进有限动词的 lcs：(↑lcs sf\*) = (↓lcs)。这里 sf 代表“语义函数”（semantic function），定义为可包含在如 (45) 和 (46) 这类 lcss 中的属性集合（例如 type、func、arg1、arg2）。功能不确定性的使用允许副动词的 lcs——(↓lcs)——与有限动词 lcs 的任何部分合一（路径由任意 sfs 序列组成，包括空序列）。因此，只有当 sf\* 的扩展在有限动词 lcs 中选出能够与副动词 lcs 合一的位置时，f-结构才是合法的。对于 (42) 中给定的复合谓词，基于 (45) 和 (46) 中的 lcss，该路径必须是 (↑lcs arg2 arg1)，因为副动词 guk “睡” 是 State 类型，而有限动词 lcs 中只有一处可以与之合一。因此，复合谓词 guk-ge- “使睡着” 的融合 lcs 如 (48) 所示：

#ex(48)[
  #text(size: 8.4pt)[摘自 Wilson (1999: 147，例 (39))：]\
  #align(center)[
    #fs(
      ("TYPE", "Event"),
      ("FUNC", "CAUSE"),
      ("ARG1", fs(("TYPE", "Thing"), ("CONTENT", "∅"), ("A-MARK", "yes"))),
      ("ARG2", fs(
        ("TYPE", "Event"),
        ("FUNC", "BECOME"),
        ("ARG1", fs(
          ("TYPE", "State"),
          ("FUNC", "BE"),
          ("FIELD", "Ident"),
          ("ARG1", fs(("TYPE", "Thing"), ("CONTENT", "∅"), ("A-MARK", "yes"))),
          ("ARG2", fs(
            ("TYPE", "Place"),
            ("FUNC", "AT"),
            ("FIELD", "Ident"),
            ("ARG1", fs(("TYPE", "Property"), ("CONTENT", "asleep")))
          ))
        ))
      ))
    )
  ]
]

Wilson 表明，这种对瓦吉曼语复合谓词的处理可以解释该语言中发现的各种不同复合谓词，而无需对 LFG 形式体系作超出其他复合谓词分析（如 Alsina 1993, 1996; Butt 1995, 1997; Mohanan 1994, 1997; Andrews & Manning 1999）已提出的激进扩展。这种对澳大利亚语言复合谓词形成的形式分析的一般方法也被 Bowern (2004) 用于巴尔迪语，以及 Nordlinger (2010) 用于万巴亚语中的关联运动与运动连动构式。Dras et al. (2012) 则提出一种使用 Andrews & Manning (1999) 所建议的胶水语义（glue semantics）的替代方法，用于分析澳大利亚中部语言阿伦特语中的类似复合谓词。

Seiss (2013) 对穆林帕塔语的复合谓词系统作了全面分析，它建立在上面讨论的基于 lcs 的方法之上，但把 lcss 与关系性的词汇语义方法结合起来，用选择限制层级来建模。然后使用这些层级以 Seiss 所称的 lcs 蓝图（lcs blueprints，基于模板思想，例如 Dalrymple et al. 2004）的形式推导复合谓词的论元结构。对于 (49) 和 (50) 这类使役复合谓词，蓝图 lcs 定义如 (51) 所示。lcs 蓝图规定，该复合谓词表达的意义是：某物或某人（α）借助某种特定工具使某物（β）变成某种结果状态。在穆林帕塔语中，复合谓词形成一个单一的形态词，并把位于动词第一位置的分类词干与位于模板中后续位置的词汇词干（这里是 lerrkperrk）组合起来。在使役复合谓词中，结果状态由词汇词干提供，而工具由分类词干提供。例如，词汇词干 lerrkperrk “压碎” 贡献结果状态 “压碎”，而分类词干 “用手做” 和 “用脚做” 分别贡献工具 “手” 和 “脚”。

#exgl(49, [穆林帕塔语（Murrinhpatha）],
  (
    ([ku], [tumtum], [mam-lerrkperrk]),
    ([clf:anim], [egg], [1sg.sbj.hands.nfut-crush])
  ),
  [我用手把鸡蛋捏碎了。], cite: [Seiss 2013: 127])

#exgl(50, [穆林帕塔语（Murrinhpatha）],
  (
    ([ngunungam-lerrkperrk],),
    ([1sg.sbj.feet.nfut-crush],)
  ),
  [我用脚把鸡蛋踩碎了。], cite: [Seiss 2013: 127])

#ex(51)[
  #align(center)[
    #fs(
      ([CAUSE([Thing ]#super[α]#sub[A], [BECOME ([BE([Thing ]#super[β]#sub[A],[RESULT])])])],),
      ([BY [CAUSE([Thing ]#super[α]#sub[A], [AFF⁻([INSTRUMENT],[Thing ]#super[α]#sub[A])])]],)
    )
  ]
]

按照这种观点，分类词干和词汇词干各自并不带来完整的 lcs，而只是带来一个特定工具（分类词干）或一个特定结果状态（词汇词干）。lcs 的其余部分由 lcs 蓝图提供。因此，分类词干和词汇词干的词条只由这些信息组成，如 (52) 所示。

#ex(52)[
  #grid(columns: (auto, auto), column-gutter: 1.4em, row-gutter: 0.28em, align: (left, left),
    [do with HANDS:], [instrument = hand],
    [do with FEET:], [instrument = foot],
    [#emph("lerrkperrk"):], [result = crushed]
  )
]

特定组合所使用的 lcs 蓝图由分类词干和词汇词干共同决定，它们的相容性由选择限制层级建模；更多细节请读者参考 Seiss (2013) 的全面讨论。Seiss 在这一主题上工作的一个显著方面是，除了对穆林帕塔语复合谓词组合提供全面分析外，Seiss 还给出了使用 Xerox 有限状态技术工具 xfst 和 lexc（Beesley & Karttunen 2003）的穆林帕塔语形态实现，以及使用 xle 语法开发平台（Crouch et al. 2011）的穆林帕塔语句法某些部分的实现。

改变价的构式，如适用式和使役式，在许多语言中也被分析为复合谓词，其中 Austin (1997) 借鉴 Alsina（如 1997）的复合谓词方法，分析了若干澳大利亚语言中的使役式和适用式（关于 Austin 的分析在 LFG 复合谓词方法背景下的进一步讨论，见 Andrews 2023b [本卷]）。

#sec[结论]

在本章中，我涵盖了 LFG 研究中得到详细分析的主要澳大利亚语言现象，特别聚焦于形态—句法接口，因为澳大利亚语言的形态复杂性对理论争论和发展作出了最显著的贡献。澳大利亚语言还有其他一些领域已有一定研究，但这里没有篇幅讨论，包括瓦尔皮里语中的控制与避免（obviation）构式（Simpson & Bresnan 1983）、零形回指（Austin 2001b）和名词并入（Nordlinger & Sadler 2008, Baker & Nordlinger 2008, van Egmond 2008, Baker et al. 2010）。LFG 框架内对澳大利亚语言的工作还促进了跨语言语法关系的讨论和分析，涉及句法作格与形态作格（Manning 1996）、信息结构及其在格标记模式中的作用（Simpson 2012）、句法格与语义格的区别（Andrews 2017），以及带与格标记的 NP 作为核心论元或附加语的作用（Simpson 1991）。大多数研究澳大利亚语言的 LFG 研究者同时也是从事田野工作和语言记录的描写语言学家。这种交叉确保了由 LFG 分析产生的理论问题和启示被反馈到语言描写工作中，从而发现关于这些语言及其结构的新成果，并确保这项研究既有助于 LFG 框架的发展，也有助于我们对这些迷人语言的理解和描写。

#sec[致谢]

首先，我要感谢所有原住民语言知识持有者，他们多年来慷慨地与我以及许多其他语言学家合作，分享他们的知识并教我们了解他们的语言。没有他们的慷慨和洞见，本章所讨论的任何内容都不可能存在。就本章各方面的意见和协助，我要感谢 Peter Austin、Mary Laughren、Stephen Wilson、两位匿名审稿人，尤其是杰出的编辑 Mary Dalrymple，她简直是一位 LaTeX 高手，没有她本章将只有文字而已！我的研究多年来得到澳大利亚研究理事会（Australian Research Council）的资助，最近通过语言动态性 ARC 卓越中心（CE140100041），我衷心感谢他们的支持。

#sec[缩写]

本章释义中的缩写尽可能遵循莱比锡释义规则（Leipzig Glossing Rules）。使用的非标准缩写如下：

#grid(columns: (auto, 1fr), column-gutter: 1.6em, row-gutter: 0.24em, align: (left + top, left + top),
  [act], [现实语气（actual mood）],
  [anim], [有生命（animate）],
  [asp], [体后缀（aspectual suffix）],
  [assoc], [随同格（associative case）],
  [aug], [扩充数（augmented number）],
  [ep], [增音语素（epenthetic morph）],
  [inch], [起始（inchoative）],
  [pc], [少量数（paucal number）],
  [priv], [缺省格（privative case）],
  [prop], [具有格（proprietive case）],
  [min], [最小数（minimal number）],
  [twd], [朝向（direction towards）],
  [usit], [惯常语气（usitative mood）]
)

#refhead()

#refitem[Alsina, Alex. 1993. *Predicate composition: A theory of syntactic function alternations*. Stanford: Stanford University. (Doctoral dissertation).]
#refitem[Alsina, Alex. 1996. *The role of argument structure in grammar: Evidence from Romance* (CSLI Lecture Notes). Stanford: CSLI Publications.]
#refitem[Alsina, Alex. 1997. Causatives in Bantu and Romance. In Alex Alsina, Joan Bresnan & Peter Sells (eds.), *Complex predicates*, 203–246. Stanford: CSLI Publications.]
#refitem[Andrews, Avery D. 1996. Semantic case-stacking and inside-out unification. *Australian Journal of Linguistics* 16(1). 1–55. DOI: 10.1080/07268609608599530.]
#refitem[Andrews, Avery D. 2017. Case: Oblique, inherent, semantic, quirky. In Martin Everaert & Henk van Riemsdijk (eds.), *The Wiley Blackwell companion to syntax*, 2nd edn., 1–36. Hoboken: John Wiley & Sons. DOI: 10.1002/9781118358733.wbsyncom086.]
#refitem[Andrews, Avery D. 2023a. Clause structure and configurationality. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 375–424. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185952.]
#refitem[Andrews, Avery D. 2023b. Complex predicates. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 267–308. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185946.]
#refitem[Andrews, Avery D. & Christopher D. Manning. 1999. *Complex predicates and information spreading in LFG*. Stanford: CSLI Publications.]
#refitem[Austin, Peter K. 1997. Causatives and applicatives in Australian Aboriginal languages. In Kazuto Matsumura & Tooru Hayasi (eds.), *The dative and related phenomena*, 165–225. Tokyo: Hituzi Syobo.]
#refitem[Austin, Peter K. 2001a. Word order in a free word order language: The case of Jiwarli. In Jane Simpson, David Nash, Mary Laughren, Peter K. Austin & Barry Alpher (eds.), *Forty years on: Ken Hale and Australian languages*, 305–323. Canberra: Pacific Linguistics. DOI: 10.15144/PL-512.]
#refitem[Austin, Peter K. 2001b. Zero arguments in Jiwarli, Western Australia. *Australian Journal of Linguistics* 20(2). DOI: 10.1080/07268600120042471.]
#refitem[Austin, Peter K. 2016. Constructive morphology beyond case marking. Presentation at SE-LFG19 Workshop, SOAS.]
#refitem[Austin, Peter K. & Joan Bresnan. 1996. Non-configurationality in Australian aboriginal languages. *Natural Language & Linguistic Theory* 14(2). 215–268. DOI: 10.1007/bf00133684.]
#refitem[Baker, Brett, Kate Horrack, Rachel Nordlinger & Louisa Sadler. 2010. Putting it all together: Agreement, incorporation, coordination and external possession in Wubuy (Australia). In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’10 conference*, 65–84. Stanford: CSLI Publications.]
#refitem[Baker, Brett & Rachel Nordlinger. 2008. Noun-adjective compounds in Gunwinyguan languages. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’08 conference*, 109–128. Stanford: CSLI Publications.]
#refitem[Beesley, Kenneth R. & Lauri Karttunen. 2003. *Finite state morphology*. Stanford: CSLI Publications.]
#refitem[Belyaev, Oleg. 2023. Core concepts of LFG. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 23–96. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185936.]
#refitem[Blake, Barry J. 1987. *Australian Aboriginal grammar*. London: Croom Helm.]
#refitem[Blythe, Joe. 2009. *Doing referring in Murriny Patha conversation*. Sydney: University of Sydney. (Doctoral dissertation).]
#refitem[Börjars, Kersti & John J. Lowe. 2023. Noun phrases in LFG. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 523–561. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185958.]
#refitem[Börjars, Kersti, Rachel Nordlinger & Louisa Sadler. 2019. *Lexical-Functional Grammar: An introduction*. Cambridge, UK: Cambridge University Press. DOI: 10.1017/9781316756584.]
#refitem[Bowern, Claire. 2004. *Bardi verb morphology in historical perspective*. Canberra: Australian National University. (Doctoral dissertation). https://scholarship.rice.edu/bitstream/handle/1911/8322/Bowern_BVM.pdf.]
#refitem[Bowern, Claire. 2014. Complex predicates in Australian languages. In Harold Koch & Rachel Nordlinger (eds.), *The languages and linguistics of Australia: A comprehensive guide*, 263–294. Berlin: De Gruyter.]
#refitem[Bowern, Claire (ed.). 2023. *The Oxford guide to Australian languages*. Oxford: Oxford University Press.]
#refitem[Bresnan, Joan. 2001. *Lexical-Functional Syntax*. Oxford: Blackwell.]
#refitem[Bresnan, Joan, Ash Asudeh, Ida Toivonen & Stephen Wechsler. 2016. *Lexical-Functional Syntax*. 2nd edn. (Blackwell Textbooks in Linguistics 16). Malden, MA: Wiley-Blackwell.]
#refitem[Bresnan, Joan & Sam A. Mchombo. 1987. Topic, pronoun, and agreement in Chicheŵa. *Language* 63(4). 741–782. DOI: 10.2307/415717.]
#refitem[Butt, Miriam. 1995. *The structure of complex predicates in Urdu* (Dissertations in Linguistics). Stanford: CSLI Publications.]
#refitem[Butt, Miriam. 1997. Complex predicates in Urdu. In Alex Alsina, Joan Bresnan & Peter Sells (eds.), *Complex predicates*, 107–150. Stanford: CSLI Publications.]
#refitem[Butt, Miriam. 2023. Case. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 219–266. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185944.]
#refitem[Crouch, Richard, Mary Dalrymple, Ronald M. Kaplan, Tracy Holloway King, John T. III Maxwell & Paula S. Newman. 2011. *XLE Documentation*. Xerox Palo Alto Research Center. Palo Alto, CA. https://ling.sprachwiss.uni-konstanz.de/pages/xle/doc/xle_toc.html.]
#refitem[Dalrymple, Mary & Ronald M. Kaplan. 2000. Feature indeterminacy and feature resolution. *Language* 76. 759–798. DOI: 10.2307/417199.]
#refitem[Dalrymple, Mary, Ronald M. Kaplan & Tracy Holloway King. 2004. Linguistic generalizations over descriptions. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’04 conference*, 199–208. Stanford: CSLI Publications.]
#refitem[Dench, Alan & Nicholas Evans. 1988. Multiple case-marking in Australian languages. *Australian Journal of Linguistics* 8(1). 1–47. DOI: 10.1080/07268608808599390.]
#refitem[DITRC, Australian Institute of Aboriginal and Torres Strait Islander Studies, Jacqueline Battin, Jason Lee, Douglas Marmion, Rhonda Smith, Tandee Wang, Australian National University, Yonatan Dinku, Janet Hunt, Francis Markham, Denise Angelo, Emma Browne, Inge Kral, Carmel O’Shannessy, Jane Simpson & Hilary Smith. 2020. *National indigenous languages report*. Tech. rep. Canberra: Department of Infrastructure, Transport, Regional Development, Communications, formerly the Department of Communications & the Arts. http://www.arts.gov.au/what-we-do/indigenous-arts-and-languages/national-indigenous-languages-report.]
#refitem[Dixon, R. M. W. 1977. *A grammar of Yidiny*. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9781139085045.]
#refitem[Dixon, R. M. W. 2002. *Australian languages: Their nature and development*. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511486869.]
#refitem[Dras, Mark, Benjamin Borschinger, Yasaman Motazedi, Myfany Turpin, François Lareau, Robert Dale, Owen Rambow & Morgan Ulinski. 2012. Complex predicates in Arrernte. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’12 conference*, 177–197. Stanford: CSLI Publications.]
#refitem[Evans, Nicholas. 1995. *A grammar of Kayardild: with historical-comparative notes on Tangkic*. Berlin: Mouton de Gruyter. DOI: 10.1515/9783110873733.]
#refitem[Evans, Nicholas. 2003. *Bininj Gun-wok: A pan-dialectal grammar of Mayali, Kunwinjku and Kune*. Canberra: Pacific Linguistics. http://hdl.handle.net/1885/53188.]
#refitem[Evans, Nicholas. 2007. Warramurrungunji undone: Australian languages in the 51st millennium. In Matthias Brenzinger (ed.), *Language diversity endangered*, 343–373. Berlin: Mouton de Gruyter.]
#refitem[Evans, Nicholas & Rachel Nordlinger. 2004. Extreme morphological shift: Verbal case in Kayardild. Presented at the LFG ’04 Conference.]
#refitem[Evans, Nicholas & Hans-Jürgen Sasse. 2002. Introduction: Problems of polysynthesis. In Nicholas Evans & Hans-Jürgen Sasse (eds.), *Problems of polysynthesis*, 1–13. Berlin: Akademie Verlag.]
#refitem[Fletcher, Janet & Andrew Butcher. 2014. Sound patterns of Australian languages. In Harold Koch & Rachel Nordlinger (eds.), *The languages and linguistics of Australia: A comprehensive guide*, 91–138. Berlin: De Gruyter.]
#refitem[Gaby, Alice. 2006. *A grammar of Kuuk Thaayorre*. Melbourne: University of Melbourne. (Doctoral dissertation). http://repository.unimelb.edu.au/10187/392.]
#refitem[Hale, Ken. 1981. *On the position of Warlpiri in a typology of the base*. Bloomington, IN: Indiana University Linguistics Club. Distributed by Indiana University Linguistics Club, Bloomington.]
#refitem[Hale, Ken. 1982. Preliminary remarks on configurationality. In James Pustejovsky & Peter Sells (eds.), *Proceedings of the 12th annual meeting of the North Eastern Linguistic Society*, 86–96. Amherst: GLSA.]
#refitem[Hale, Ken. 1983. Warlpiri and the grammar of non-configurational languages. *Natural Language & Linguistic Theory* 1. 5–47. DOI: 10.1007/bf00210374.]
#refitem[Haug, Dag. 2023. Agreement. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 193–218. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185942.]
#refitem[Jackendoff, Ray. 1990. *Semantic structures*. Cambridge, MA: The MIT Press.]
#refitem[Koch, Harold & Rachel Nordlinger (eds.). 2014a. *The languages and linguistics of Australia: A comprehensive guide*. Berlin: De Gruyter. DOI: 10.1515/9783110279771.]
#refitem[Koch, Harold & Rachel Nordlinger. 2014b. The languages of Australia in linguistic research: context and issues. In Harold Koch & Rachel Nordlinger (eds.), *The languages and linguistics of Australia: A comprehensive guide*, 3–21. Berlin: De Gruyter.]
#refitem[Louagie, Dana. 2020. *Noun phrases in Australian languages*. Berlin: De Gruyter.]
#refitem[Louagie, Dana & Jean-Christophe Verstraete. 2016. Noun phrase constituency in Australian languages: A typological study. *Linguistic Typology* 20(1). 25–80. DOI: 10.1515/lingty-2016-0002.]
#refitem[Manning, Christopher D. 1996. *Ergativity: Argument structure and grammatical relations* (Dissertations in Linguistics). Stanford: CSLI Publications.]
#refitem[Mansfield, John. 2019. *Murrinhpatha morphology and phonology*. Berlin: Mouton de Gruyter. DOI: 10.1515/9781501503306.]
#refitem[McGregor, William B. 2000. *Verb classification in Australian languages*. Berlin: Mouton de Gruyter. DOI: 10.1515/9783110870879.]
#refitem[Meakins, Felicity & Rachel Nordlinger. 2014. *A grammar of Bilinarra: An Australian aboriginal language of the Northern Territory*. Berlin: De Gruyter Mouton. DOI: 10.1515/9781614512745.]
#refitem[Mohanan, Tara. 1994. *Argument structure in Hindi* (Dissertations in Linguistics). Stanford: CSLI Publications.]
#refitem[Mohanan, Tara. 1997. Multidimensionality of representations: NV complex predicates in Hindi. In Alex Alsina, Joan Bresnan & Peter Sells (eds.), *Complex predicates*, 431–472. Stanford: CSLI Publications.]
#refitem[Mujkic, Elena. 2013. *Murrinh-Patha syntax: Clausal structure and the noun phrase*. Melbourne: University of Melbourne. (Honours thesis).]
#refitem[Nichols, Johanna. 1986. Head-marking and dependent-marking grammar. *Language* 62(1). 56–119. DOI: 10.1353/lan.1986.0014.]
#refitem[Nordlinger, Rachel. 1998a. *A grammar of Wambaya, Northern Australia*. Canberra: Pacific Linguistics.]
#refitem[Nordlinger, Rachel. 1998b. *Constructive case: Evidence from Australian languages*. Stanford: CSLI Publications.]
#refitem[Nordlinger, Rachel. 2000. Australian case systems: Towards a constructive solution. In Miriam Butt & Tracy Holloway King (eds.), *Argument realization*, 41–72. Stanford: CSLI Publications.]
#refitem[Nordlinger, Rachel. 2010. Complex predicates in Wambaya: Detaching predicate composition from syntactic structure. In Mengistu Amberber, Brett Baker & Mark Harvey (eds.), *Complex predicates: Cross-linguistic perspectives on event Structure*, 237–258. Cambridge, UK: Cambridge University Press.]
#refitem[Nordlinger, Rachel. 2017. The languages of the Daly River region (Northern Australia). In Michael Fortescue, Marianne Mithun & Nicholas Evans (eds.), *The Oxford handbook of polysynthesis*, 782–807. Oxford: Oxford University Press. DOI: 10.1093/oxfordhb/9780199683208.013.44.]
#refitem[Nordlinger, Rachel & Joan Bresnan. 1996. Nonconfigurational tense in Wambaya. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’96 conference*, 338–352. Stanford: CSLI Publications.]
#refitem[Nordlinger, Rachel & Joan Bresnan. 2011. Lexical-functional grammar: Interactions between morphology and syntax. In Robert D. Borsley & Kersti Börjars (eds.), *Non-transformational syntax: Formal and explicit models of grammar*, 112–140. Oxford: Wiley-Blackwell. DOI: 10.1002/9781444395037.ch3.]
#refitem[Nordlinger, Rachel & Louisa Sadler. 2004a. Nominal tense in cross-linguistic perspective. *Language* 80(4). 776–806. DOI: 10.1353/lan.2004.0219.]
#refitem[Nordlinger, Rachel & Louisa Sadler. 2004b. Tense beyond the verb: Encoding clausal tense/aspect/mood on nominal dependents. *Natural Language & Linguistic Theory* 22(3). 597–641. DOI: 10.1023/b:nala.0000027720.41506.fe.]
#refitem[Nordlinger, Rachel & Louisa Sadler. 2008. From juxtaposition to incorporation: An approach to generic-specific constructions. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’08 conference*, 394–412. Stanford: CSLI Publications.]
#refitem[Patejuk, Agnieszka. 2023. Coordination. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 309–374. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185948.]
#refitem[Reinöhl, Uta. 2020. Continuous and discontinuous nominal expressions in flexible (or “free”) word order languages. *Linguistic Typology* 24. 71–111.]
#refitem[Sadler, Louisa & Rachel Nordlinger. 2004. Relating morphology to syntax. In Louisa Sadler & Andrew Spencer (eds.), *Projecting morphology*, 159–186. Stanford: CSLI Publications.]
#refitem[Sadler, Louisa & Rachel Nordlinger. 2006a. Apposition as coordination: Evidence from Australian languages. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’06 conference*, 437–454. Stanford: CSLI Publications.]
#refitem[Sadler, Louisa & Rachel Nordlinger. 2006b. Case stacking in realizational morphology. *Linguistics* 44(3). 459–487. DOI: 10.1515/ling.2006.016.]
#refitem[Sadler, Louisa & Rachel Nordlinger. 2010. Nominal juxtaposition in Australian languages: An LFG analysis. *Journal of Linguistics* 46(2). 415–452.]
#refitem[Schultze-Berndt, Eva. 2000. *Simple and complex verbs in Jaminjung: A study of event categorization in an Australian language*. Nijmegen: Katholieke Universiteit Nijmegen & Max Planck Institute for Psycholinguistics. (Doctoral dissertation).]
#refitem[Seiss, Melanie. 2013. *Murrinh-Patha complex verbs: Syntactic theory and computational implementation*. Konstanz: University of Konstanz. (Doctoral dissertation). http://nbn-resolving.de/urn:nbn:de:bsz:352-0-308493.]
#refitem[Seiss, Melanie & Rachel Nordlinger. 2010. Applicativizing complex predicates: A case study from Murrinh-Patha. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’10 conference*, 416–436. Stanford: CSLI Publications.]
#refitem[Sharp, Janet. 2004. *Nyangumarta: A language of the Pilbara region of Western Australia*. Canberra: Pacific Linguistics. http://hdl.handle.net/1885/146175.]
#refitem[Simpson, Jane. 1983. *Aspects of Warlpiri morphology and syntax*. Cambridge, MA: Massachusetts Institute of Technology. (Doctoral dissertation). https://dspace.mit.edu/handle/1721.1/15468. Published in revised form as Simpson (1991).]
#refitem[Simpson, Jane. 1991. *Warlpiri morpho-syntax: A lexicalist approach*. Dordrecht: Kluwer Academic Publishers.]
#refitem[Simpson, Jane. 2007. Expressing pragmatic constraints on word order in Warlpiri. In Annie Zaenen, Jane Simpson, Tracy Holloway King, Jane Grimshaw, Joan Maling & Chris Manning (eds.), *Architectures, rules, and preferences: Variations on themes by Joan W. Bresnan*. Stanford: CSLI Publications.]
#refitem[Simpson, Jane. 2012. Information structure, variation and the referential hierarchy. In Frank Seifart, Geoffrey Haig, Nikolaus P. Himmelmann, Dagmar Jung, Anna Margetts & Paul Trilsbeek (eds.), *Potentials of language documentation: Methods, analyses, and utilization*, 83–89. Honolulu: University of Hawai‘i Press.]
#refitem[Simpson, Jane & Joan Bresnan. 1983. Control and obviation in Warlpiri. *Natural Language & Linguistic Theory* 1(1). 49–64. DOI: 10.1007/bf00210375.]
#refitem[Singer, Ruth. 2018. A small speech community with many small languages: The role of receptive multilingualism in supporting linguistic diversity at Warruwi Community (Australia). *Language & Communication* 62. 102–118. DOI: 10.1016/j.langcom.2018.05.002.]
#refitem[Snijders, Liselotte. 2015. *The nature of configurationality in LFG*. Oxford: University of Oxford. (D.Phil. Thesis).]
#refitem[Snijders, Liselotte. 2016. An LFG account of discontinuous nominal expressions. In *Proceedings of DiscoNLP*, 1–11. DOI: 10.18653/v1/w16-0901.]
#refitem[Toivonen, Ida. 2023. Pronoun incorporation. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 563–601. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185960.]
#refitem[van Egmond, Marie-Elaine. 2008. Incorporated adjunct classifiers in Anindilyakwa: An empirical challenge to LFG. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’08 conference*, 235–251. Stanford: CSLI Publications.]
#refitem[Wilson, Stephen. 1999. *Coverbs and complex predicates in Wagiman*. Stanford: CSLI Publications.]
