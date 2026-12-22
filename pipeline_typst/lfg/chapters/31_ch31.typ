#import "../template.typ": *

// 与 template.typ 中的 refitem 版式一致
#let refitem(body) = block(width: 100%, above: 0pt, below: 0.42em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.3em, justify: false, leading: 0.72em)
  #set text(size: 8.9pt)
  #body
]

// 逐词/逐行对照的小型网格辅助函数
#let gl(rows, size: 8.9pt, gutter: 0.4em) = grid(
  columns: calc.max(..rows.map(r => r.len())),
  column-gutter: gutter,
  row-gutter: 0.18em,
  align: left,
  ..rows.flatten().map(c => if type(c) == str { text(size: size, c) } else { c }),
)

#chap(31, [LFG 与芬兰-乌戈尔语])
#byline[蒂博尔·洛茨科（Tibor Laczkó）]
#affil[匈牙利归正会卡罗利·加斯帕尔大学（Károli Gáspár University of the Reformed Church in Hungary）]

本章讨论芬兰-乌戈尔语中多种（形态）句法现象的一些显著且有时相互竞争的 LFG 分析，并偶尔一瞥其他生成语法进路，以及属于乌拉尔语系另一大分支即萨莫耶德语的一些相关现象。我们聚焦于小句 c-结构的表征问题、动词修饰语、焦点成分、否定、系词结构、论元实现、主谓一致、差别宾语标记、示证性，以及与事件名词化有关的一组名词短语现象。本章论证，LFG 为对有原则地分析此处讨论的所有芬兰-乌戈尔语中的全部现象提供了适当且足够灵活的形式装置。此外，本章还表明，对其中一些现象的分析也可以反过来促进 LFG 内部的理论建设。

#sec[1　引言]

#subsec[1.1　关于芬兰-乌戈尔语的一般说明]

芬兰-乌戈尔语是乌拉尔语系的两大分支之一，另一分支是萨莫耶德语。图 1 展示了乌拉尔语系谱树的主要分支，以及本章讨论或至少提及的那些叶节点（语言）。该图与 Miestamo 等（2015）导论章中关于芬兰-乌戈尔语分支表征的一般说明一致。#box[#footnote[感谢 Anne Tamm 就某些谱系树问题给予的有益讨论。]]我们采用该卷中各语言名称的出现形式。#box[#footnote[图 1 中的若干语言在其他著作中也有别名，例如 Khanty = Ostyak、Mansi = Vogul、Udmurt = Votyak、Mari = Cheremis；例如参见 §7.1.2 对 Dalrymple & Nikolaeva (2011) 的讨论。引用作者时，我们保留他们所使用的语言名称版本。]]作者们指出，尽管对该分支存在若干不同的处理方式，但大多数都同意以下语言组是有效的谱系单位：萨莫耶德语、乌戈尔语、彼尔姆语、马里语、莫尔多万语、萨米语和芬兰语支。不过，某些语言之间关系的细节在这些相互竞争的进路之间有所不同。#box[#footnote[关于近期一份基本相似、标出所有语言（包括如今已灭绝的语言）的乌拉尔语谱系树表征，见 Maticsák (2020)。]]
#figblock(1, [乌拉尔语系（简化）谱系树], {
  set text(size: 7pt)
  canvas(length: 1cm, {
    let lbl(x, y, s, sz: 7pt) = draw.content((x, y), text(size: sz, s))
    let link(px, py, cx, cy) = {
      let my = (py + cy) / 2
      draw.line((px, py), (px, my), stroke: 0.5pt + luma(70))
      draw.line((px, my), (cx, my), stroke: 0.5pt + luma(70))
      draw.line((cx, my), (cx, cy), stroke: 0.5pt + luma(70))
    }
    // 根节点与两大分支
    lbl(6.2, 7.35, [乌拉尔语], sz: 8pt)
    lbl(1.9, 6.35, [萨莫耶德语], sz: 7.6pt)
    lbl(8.8, 6.35, [芬兰-乌戈尔语], sz: 7.6pt)
    link(6.2, 7.05, 1.9, 6.65)
    link(6.2, 7.05, 8.8, 6.65)
    // 萨莫耶德语分支
    lbl(1.1, 5.45, [北方], sz: 7.2pt)
    lbl(2.9, 5.45, [南方], sz: 7.2pt)
    link(1.9, 6.05, 1.1, 5.75)
    link(1.9, 6.05, 2.9, 5.75)
    lbl(1.1, 4.3, text(style: "italic", [苔原\ 涅涅茨语]), sz: 6.8pt)
    lbl(2.9, 4.3, text(style: "italic", [塞尔库普语]), sz: 6.8pt)
    link(1.1, 5.15, 1.1, 4.6)
    link(2.9, 5.15, 2.9, 4.6)
    // 芬兰-乌戈尔语分支
    lbl(4.9, 4.85, [芬兰-彼尔姆], sz: 7.2pt)
    lbl(12.6, 4.85, [乌戈尔], sz: 7.2pt)
    link(8.8, 6.05, 4.9, 5.15)
    link(8.8, 6.05, 12.6, 5.15)
    // 芬兰-彼尔姆
    lbl(2.7, 3.85, [彼尔姆], sz: 7.2pt)
    lbl(6.1, 3.85, [芬兰-伏尔加], sz: 7.2pt)
    link(4.9, 4.55, 2.7, 4.15)
    link(4.9, 4.55, 6.1, 4.15)
    lbl(2.5, 2.85, text(style: "italic", [乌德穆尔特语]), sz: 6.8pt)
    link(2.7, 3.55, 2.5, 3.15)
    // 芬兰-伏尔加：芬兰-萨米、马里、莫克沙莫尔多万
    lbl(4.1, 2.85, [芬兰-萨米], sz: 7.2pt)
    lbl(6.5, 2.85, text(style: "italic", [马里语]), sz: 6.8pt)
    lbl(8.5, 2.75, text(style: "italic", [莫克沙\ 莫尔多万语]), sz: 6.6pt)
    link(6.1, 3.55, 4.1, 3.15)
    link(6.1, 3.55, 6.5, 3.15)
    link(6.1, 3.55, 8.5, 3.15)
    // 芬兰-萨米
    lbl(3.1, 1.95, [萨米], sz: 7.2pt)
    lbl(5.3, 1.95, [芬兰语支], sz: 7.2pt)
    link(4.1, 2.55, 3.1, 2.25)
    link(4.1, 2.55, 5.3, 2.25)
    lbl(3.1, 0.85, text(style: "italic", [伊纳里\ 萨米语]), sz: 6.8pt)
    link(3.1, 1.65, 3.1, 1.15)
    lbl(4.4, 1.1, [北方], sz: 7.2pt)
    lbl(6.0, 1.1, [南方], sz: 7.2pt)
    link(5.3, 1.65, 4.4, 1.4)
    link(5.3, 1.65, 6.0, 1.4)
    lbl(4.4, 0.2, text(style: "italic", [芬兰语]), sz: 6.8pt)
    lbl(6.0, 0.2, text(style: "italic", [爱沙尼亚语]), sz: 6.8pt)
    link(4.4, 0.85, 4.4, 0.45)
    link(6.0, 0.85, 6.0, 0.45)
    // 乌戈尔：鄂毕-乌戈尔、匈牙利语
    lbl(11.7, 3.85, [鄂毕-乌戈尔], sz: 7.2pt)
    lbl(13.5, 3.85, text(style: "italic", [匈牙利语]), sz: 6.8pt)
    link(12.6, 4.55, 11.7, 4.15)
    link(12.6, 4.55, 13.5, 4.15)
    lbl(10.9, 2.85, text(style: "italic", [汉特语]), sz: 6.8pt)
    lbl(12.5, 2.85, text(style: "italic", [曼西语]), sz: 6.8pt)
    link(11.7, 3.55, 10.9, 3.15)
    link(11.7, 3.55, 12.5, 3.15)
  })
})

为了呈现完整的图景，我们也纳入了萨莫耶德语分支。在北支中有两个主要次分支：埃涅茨-涅涅茨和恩加纳桑。在埃涅茨-涅涅茨次分支中，将讨论苔原涅涅茨语，并在 §7.1.2 就差别宾语标记与一些芬兰-乌戈尔语进行比较。南支唯一存活的语言是塞尔库普语，也在 §7.1.2 提及。萨米语诸语言也有多种次分支。在这些语言中，将在讨论系词结构的 §5.2 和讨论主谓一致的 §7.1.1 中讨论伊纳里萨米语。

就图 1 所示语言的地理分布而言，爱沙尼亚语主要通行于爱沙尼亚，匈牙利语通行于匈牙利，芬兰语和伊纳里萨米语通行于芬兰，其余所有语言都通行于俄罗斯。

属于乌拉尔语系芬兰-乌戈尔语分支的若干语言拥有相当多的特性，这些特性促进了 LFG 中的语言学研究。一方面，这些现象为理论概括提供了经验或类型学证据。另一方面，它们展示了 LFG 非常适合发展有原则的分析的情形。此类现象包括但不限于：话语功能性、否定、wh-疑问、系词小句、小品词-动词构式、事件名词化、领属构式、语法功能的性质与清单、示证性、丰富的屈折形态、部分格、双数和复杂的一致模式。

在本章中，我们只能集中讨论芬兰-乌戈尔语中那些已在 LFG 框架内得到分析、且受篇幅限制概括该分析仍能服务于本章目的的现象，正如上一段所概述的那样。因此，这也决定了哪些语言出现在本章中。鉴于匈牙利语是 LFG 中研究最深入、最广泛的芬兰-乌戈尔语，#box[#footnote[关于匈牙利语中的 LFG 入门，见 Laczkó (1989) 和 Komlósy (2001)。以下著作也有 LFG 导论性章节：Szabó (2017)（匈牙利语）和 Tamm (2004a)（爱沙尼亚语）。]]对匈牙利语现象的 LFG 分析讨论多于其他芬兰-乌戈尔语现象的讨论。关于相关及额外现象以及其他乌拉尔语或芬兰-乌戈尔语的更多信息，有兴趣的读者可参阅以下综合性文献：Abondolo (1998)、Dryer & Haspelmath (2013)、Miestamo 等（2015）和 de Groot (2017)。#box[#footnote[在 §9 中，我们简要提及因篇幅限制无法在此讨论的关于乌拉尔语一般及芬兰-乌戈尔语特别的更多著作。]]在线期刊 *Finno-Ugric Languages and Linguistics*（http://full.btk.ppke.hu）经常刊载关于芬兰-乌戈尔语的生成语法论文。#box[#footnote[例如，见 Brattico (2019) 关于芬兰语语序、É. Kiss (2020) 关于鄂毕-乌戈尔语中的代词宾语，以及 Asztalos (2020) 关于乌德穆尔特语中的焦点。]]此外，Tamm & Vainikka (2018) 对芬兰语和爱沙尼亚语句法的生成语法研究作了综述。#box[#footnote[在其审稿意见中，Anne Tamm 慷慨提供了以下关于爱沙尼亚语句法研究史的信息。“自 20 世纪中叶以来的很长一段时间里，关于爱沙尼亚语句法的研究多于芬兰语句法研究。在 60、70 和 80 年代初紧跟西方主流语言学，催生了许多形式句法著作以及一种在精神上相当接近 LFG 进路的句法理解传统。例如，Rätsep (1978) 是对论元结构模式及其交替的词汇主义分析；该著作在乌拉尔语句法语境中无疑具有影响力。Tamm (2012c) 综述了这部著作及相关著作中对动词类别的处理，这些早期生成语法风格的词汇主义著作只有爱沙尼亚语版本……几乎所有关于爱沙尼亚语的 LFG 工作都以某种方式扩展了上述工作。”]]

就匈牙利语若干现象的综合性分析而言，Laczkó (2021) 综合了他早先对匈牙利语限定小句中以下现象的 LFG(-XLE)#box[#footnote[在他的 XLE 工作中，他进一步发展了 Laczkó & Rákosi (2008–2019) 已实现的匈牙利语语法。]]分析：句子结构、动词修饰语、算子、否定和系词结构。他在对这些现象的替代性 Chomsky 式进路和词汇主义进路进行批判性综述的背景下提出所有这些分析。Tamm (2004c) 则发展了一套关于爱沙尼亚语体、动词和格之间关系的综合性 LFG 进路。

以下关于乌拉尔语语言的数据库是其句法属性的有用资源：bedlan.net/data/uralic-language-typological-data-set 上的乌拉尔语语言类型学数据集、www.slm.uni-hamburg.de/inel 上的塞尔库普语和卡马斯语语料库，以及 en.utdb.nullpoint.info 上的乌戈尔语类型学数据库。

#subsec[1.2　本章结构]

与关于芬兰-乌戈尔语的 LFG 研究的范围相一致，本章明显更大的部分（第 2 节至第 7 节）集中于小句现象的考察，随后讨论一些名词短语现象的显著 LFG 分析（第 8 节）。在第 2 节中，我们通过聚焦于对匈牙利语的多种 LFG 进路来讨论小句 c-结构的表征问题。第 3 节集中讨论匈牙利语和爱沙尼亚语中的动词修饰语，特别是它们在这些语言中与焦点的截然不同的关系。第 4 节简要概述匈牙利语否定的 LFG-XLE 分析，同时指出它对跨语言否定现象处理的可能贡献。第 5 节讨论匈牙利语、伊纳里萨米语和芬兰语中系词结构的 LFG 分析。第 6 节处理芬兰语和爱沙尼亚语论元实现的若干方面的 LFG 处理。第 7 节集中讨论一组精选的形态语义现象：(i) 伊纳里萨米语和芬兰语中的主谓一致；(ii) 乌拉尔语中的差别宾语标记，特别关注芬兰-乌戈尔语；(iii) 乌德穆尔特语和爱沙尼亚语中示证性的语法化表达。第 8 节概括匈牙利语名词短语现象的多种 LFG 进路：(i) c-结构问题；(ii) 事件名词化；并增加一小节讨论芬兰语和匈牙利语领属名词短语的形态句法。第 9 节简要提及因篇幅限制未能讨论的关于芬兰-乌戈尔语的更多相关 LFG（及与 LFG 相关的）著作。第 10 节总结。

#sec[2　小句中的 c-结构表征]

de Groot (2017) 提供了一份非常有用的表格，比较了 21 种乌拉尔语语言的主要语序属性。在表 1 中，我们呈现其表格中与我们当前目的相关的部分。

如表所示，这些语言（埃涅茨语和涅涅茨语除外）的语序主要是自由的。两种主要模式是 SVO 和 SOV，频率大致相同。在七种语言中有一个指定的动词前焦点位置（其中科米语还有一个额外的动词后 Foc 位置）。在三种语言中，Foc 位置位于小句末尾。这是一般的语序图景。下面我们主要集中讨论匈牙利语，因为已经为该语言提出了若干替代性的 LFG c-结构分析。此外，我们还会对芬兰语和爱沙尼亚语作一些比较性评论。

#tableblock(1, [21 种乌拉尔语语言的语序属性（摘自 de Groot 2017: 548 表 11 的一部分）], table(
  columns: (auto, auto, auto, auto),
  stroke: none,
  inset: 4pt,
  align: (left + horizon, left + horizon, left + horizon, left + horizon),
  table.header(
    th([语言]), th([语序]), th([主要模式]), th([焦点位置]),
  ),
  tc[芬兰语], tc[自由], tc[SVO], tc[],
  tc[爱沙尼亚语], tc[自由], tc[SVO], tc[小句末],
  tc[沃德语], tc[自由], tc[SVO], tc[],
  tc[英格里亚语], tc[自由], tc[SVO], tc[小句末],
  tc[维普斯语], tc[自由], tc[SVO], tc[小句末],
  tc[卡累利阿语], tc[自由], tc[SVO], tc[],
  tc[南萨米语], tc[自由], tc[SOV/SVO], tc[],
  tc[北萨米语], tc[自由], tc[SVO], tc[],
  tc[斯科尔特萨米语], tc[自由], tc[SVO], tc[],
  tc[埃尔齐亚语], tc[自由], tc[SVO], tc[],
  tc[马里语], tc[自由], tc[SOV], tc[Foc V],
  tc[科米语], tc[自由], tc[SOV/SVO], tc[Foc V / V Foc],
  tc[乌德穆尔特语], tc[自由], tc[SOV], tc[Foc V],
  tc[匈牙利语], tc[自由], tc[SOV/SVO], tc[Foc V],
  tc[汉特语], tc[自由], tc[SOV], tc[Foc V],
  tc[曼西语], tc[自由], tc[SOV], tc[],
  tc[涅涅茨语], tc[不自由], tc[严格 SOV], tc[Foc V],
  tc[埃涅茨语], tc[不自由], tc[严格 SOV], tc[Foc V],
  tc[恩加纳桑语], tc[自由], tc[SOV], tc[],
  tc[塞尔库普语], tc[自由], tc[SOV], tc[],
  tc[卡马斯语], tc[自由], tc[], tc[],
))

匈牙利语是话语配置型语言的经典例子：例如见 É. Kiss (1995)。#box[#footnote[关于非 LFG 框架中芬兰语的句子结构和话语功能性，例如见 Vilkuna (1995) 和 Brattico (2019)。据 Vilkuna (1995)，芬兰语中有一个动词前 K（对比）位置以及一个 T（话题）位置。虽然原则上这两个位置在爱沙尼亚语中也有，但基于其实验和语料库考察，Sahkai & Tamm (2018b, 2019) 主张其他类型的成分也可以出现在动词前区域。匈牙利语表现出强话语配置性，而爱沙尼亚语只是弱话语配置性：见 Sahkai & Tamm (2018b: 416–417)。Hiietam (2003) 主张在该语言中话题应从语义上而非从配置上定义。此外，爱沙尼亚语是唯一具有 V2 的乌拉尔语语言，而且它的 V2 是韵律性的：见 Sahkai & Tamm (2018a)。Tael (1988) 主张爱沙尼亚语的焦点位置在小句末尾。]]关于匈牙利语句子结构的关键经验概括如下。基本的句子划分是话题—述谓（在许多进路中也被称为话题—评述）。在话题场中，话题和句子副词的顺序是自由的。在动词前区域，量词跟在话题场之后。在中性句#box[#footnote[中性句的标准描述是：它不含否定或焦点，不是 wh-疑问句，并且具有平缓语调。]]中，有一个指定紧邻动词前的位置，用于一种特殊的成分类型：“动词修饰语”（vm）。这是一个惯用的统称，涵盖一系列截然不同的范畴，它们共享占据这一指定动词前位置的句法属性。前动词（也称为动词小品词或 coverb）、#box[#footnote[其他鄂毕-乌戈尔语语言发展动词小品词的程度较低，见 Zsirai (1933)。关于乌拉尔语（体貌）动词前缀化和动词小品词的更多信息，见 Kiefer & Honti (2003)。关于爱沙尼亚语小句末小品词带焦点的分析，见 Tamm (2004c: 224–242)，在 §3.2 讨论。]]光杆名词、指定的 XP 论元等都被假定为 vm。基本上，动词后成分的语序也是自由的。在非中性句中，（重读的）焦点成分占据紧邻动词前的位置，因此 vm 必须出现在动词之后，也就是说 vm 与焦点呈互补分布。如何刻画这种互补性是一个关键的跨理论问题。两种显著的解决方案如下：(i) 只有一个指定的动词前位置，焦点成分和 vm 竞争该位置；(ii) 这两个元素有两个不同的位置：焦点和 vm。在后一种进路中，需要解释为什么这两个元素不能共现。

Börjars 等（1999）针对匈牙利语等语言，提出了一些反对功能性投射（如 TopP、FocP，依循 Government and Binding Theory 和最简方案）的一般性考虑，并暗示了一种可能的 LFG 替代方案：采用扩展的动词性投射，借助最优论理论（OT）风格的约束来捕捉语序规律。他们主张，假定话语功能不一定与功能投射的标示语位置相关联，可以允许这样的匈牙利语分析：量词短语和话题位于扩展的动词性投射内部，从而避免设定没有中心语的功能性投射。他们提出匈牙利语句子是 VP 投射，如例 (1) 所示，#box[#footnote[V1 和 V2 中的上标表示杠层级。]]并建议紧邻动词前出现焦点成分应通过 OT 约束来刻画。在这项工作中，没有讨论 vm 及其与焦点短语的互补性。

#ex(1)[
  #ctreebox(above: 0.2em, below: 0.2em, ctree(spread: 0.85, (
    [V2],
    ([XP #linebreak() #box[$(arrow.t "topic") = arrow.b$]]),
    ([V2],
      ([XP #linebreak() #box[$(arrow.t "topic") = arrow.b$]]),
      ([V1],
        ([XP #linebreak() #box[$+ "Q"$]]),
        ([V1],
          ([XP #linebreak() #box[$+ "Q"$]]),
          ([V1],
            ([XP #linebreak() #box[$(arrow.t "focus") = arrow.b$]]),
            ([V], [XP\*])
          )
        )
      )
    )
  )))
]

沿用 Börjars 等（1999）的基本表征假设和思想，Payne & Chisarik (2000) 在其 OT-LFG 框架中发展了对匈牙利语动词前句法现象的分析：疑问成分表达式、焦点成分、否定标记和动词修饰语的互补性。

Gazdik (2012) 在 Gazdik & Komlósy (2011) 的基础上，概述了一种主要由话语功能假设和考虑驱动的匈牙利语限定句子结构的 LFG 分析。她设定了两种句子结构类型，并假定两种结构都适用于中性（N）句和非中性（NN）句，后者通过不同的韵律行为来区分。例 (2) 展示了两种结构之一。在这里，紧邻动词前的 XP 在中性句中具有类似呈现焦点的功能，在非中性句中具有标准的识别焦点功能。另一种结构在一个重要方面不同：动词前成分是 vm，vm 和动词由 V′ 支配。vm 在中性句中接受通常的词首音节重音，在非中性句中接受焦点重音。

#ex(2)[
  #ctreebox(above: 0.2em, below: 0.2em, ctree(spread: 1.0, (
    [S],
    ([XP\* #linebreak() 话题场]),
    ([XP\* #linebreak() 量词]),
    ([XP], [V], ([XP\* #linebreak() 补足语或背景信息]))
  )))
]

Laczkó (2014b) 在对以往 LFG 进路进行详细批判性综述之后，设定了例 (3) 中的骨架构句结构。#box[#footnote[在 (3) 中，t 代表话题（位置），q 代表量词（位置），sp 代表标示语位置。S\* 和 VP\* 分别表示 XP(t) 和 XP(q) 向左附加到 S 和 VP 上的可能重复操作。]]他反对假定用 IP 来作匈牙利语句子的结构—范畴表征，并主张以 S 为核心范畴。#box[#footnote[在 LFG 中，IP 和 S 被视为普遍语法中的参数化选项。]]他提出 CP/S 替代方案，在精神上最接近 É. Kiss (1992) 的特殊 GB 进路。#box[#footnote[关于这些 GB 与 LFG 进路的比较，见 Laczkó (2020)。]]

#ex(3)[
  #ctreebox(above: 0.2em, below: 0.2em, ctree(spread: 0.95, (
    [CP],
    [C],
    ([S\*],
      ([XP(t)], [S],
        ([XP(t)], [VP\*],
          ([XP(q)], [VP],
            ([XP(sp)], [V′], ([V], [XP\*]))))))))
  )))
]

采用 É. Kiss (1992) 分析中最关键的一个方面，他假定 vm 和焦点成分都指向 Spec,VP 位置。他使用析取功能标注来刻画这种动词前互补性。#box[#footnote[关于细节以及其他哪些元素被假定为竞争 Spec,VP 位置的讨论，见 §3.1 和 §4。]]考虑以下概括：“S 的女儿可以是主语和谓语”（Bresnan 2001: 112）。Laczkó 在其分析中建议，这一概括应作如下修改。

#ex(4)[
  S 的女儿可以是主语/话题和谓语。
]

他指出，这一修改从 Bresnan & Mchombo (1987) 的以下规则中获得了独立支持。#box[#footnote[基于 (5)，主语和/或话题比 (4) 中的主语/话题更为恰当。]]

#ex(5)[
  #grid(columns: (auto, auto, auto), column-gutter: 0.8em, align: horizon,
    [S], [$arrow.r$], [$(#box["NP"] thin #box[$(arrow.t "subj") = arrow.b$]), (#box["NP"] thin #box[$(arrow.t "topic") = arrow.b$]), (#box["VP"] thin #box[$arrow.t = arrow.b$])$]
  )
]

Laczkó 论证说，如果 [S XP VP] 中的 XP 是话题，那么 VP 可以包含主语。这要求 VP 的所有其他出现形式都不含主语。在这种情况下，跨语言似乎出现以下三种参数化选项：(i) 严格 VP 外部主语，如英语；(ii) 位于指定位置的 VP 内部主语，如俄语#box[#footnote[例如见 King (1995)。]]；(iii) 没有指定位置的 VP 内部主语，见匈牙利语。

本节表明，LFG 提供了足够灵活的形式装置，借助它可以从话语功能配置性的角度，以有原则的方式描写类型学上不同语言的句子结构。

#sec[3　动词修饰语与焦点]

在本节中，我们讨论匈牙利语（§3.1）和爱沙尼亚语（§3.2）中动词修饰语的分析。

#subsec[3.1　匈牙利语]

正如 §2 所指出的，在匈牙利语中需要解决的关键（跨）理论问题是，如何解释焦点成分和动词修饰语的动词前互补性。比较例 (6) 中的例子。(6a) 是中性句，范畴上是前动词的 vm *oda*“到那里”紧邻动词之前。相比之下，(6b) 是非中性句，在其中 vm 既不能位于动词前区域的焦点成分（以小大写排版）之前，也不能位于其后。

#ex(6)[
  匈牙利语：#linebreak()
  #gl((
    ("a.", "János", "minden-t", "oda", "adott", "Mari-nak."),
    ("", "John.NOM", "everything-ACC", "vm", "gave", "Mary-DAT"),
  ))#linebreak()
  “约翰把一切都给了玛丽。”#linebreak()
  #gl((
    ("b.", "János", "minden-t", "(*oda)", "Mari-nak", "(*oda)", "adott", "oda."),
    ("", "John.NOM", "everything-ACC", "vm", "Mary-DAT", "vm", "gave", "vm"),
  ))#linebreak()
  “约翰把一切都给了玛丽。”
]

跨理论的问题是：我们应当假定这两个成分争夺同一个句法位置，还是占据两个不同的位置？除了 É. Kiss (1992, 1994) 这一显著例外，GB/MP 主流假定两个不同的位置，并采用各种原则来阻止成分在这些位置同时出现：例如见 Brody (1990) 和 É. Kiss (2004)，也见 Laczkó (2021) 对匈牙利语焦点成分与动词修饰语互补性的不同分析的比较性综述。

若干 LFG 进路持类似观点，见 Ackerman (1987, 1990)、Payne & Chisarik (2000)、Mycock (2006, 2010)，基本思想是 vm 在语义和形态上并入动词。#box[#footnote[乍看之下，前动词类型的 vm 与动词构成一个音系词，即只有（前动词的第一个音节）接受词首重音，这可以被视为一个支持性事实。然而，即使是 XP 类型的 vm 也遵循同样的模式（其后的动词失去词首重音）。]]在 §2 中我们还指出，Gazdik (2012) 有一个特殊的提议。她采用两种不同的句子结构，两者都有中性版本和非中性版本。这里的要点是，vm 与焦点的基本对比在两个不同的结构维度中得到处理。因此，这可以被看作假定两个元素不争夺同一句法位置的一个极端实例。

相比之下，Laczkó (2014b) 主张焦点成分（普通焦点、紧邻动词前的 wh-短语和否定成分）#box[#footnote[关于匈牙利语否定的细节，见 §4。]]和（各种类型的）vm 都指向同一个 Spec,VP 位置，因此它们互补。在 (7) 中，我们重复他在 §2 中展示的整体句子结构的相关部分。

#ex(7)[
  #ctreebox(above: 0.2em, below: 0.2em, ctree(spread: 1.0, (
    [VP], ([XP(sp)]), ([V′], [V], [XP\*])
  )))
]

Laczkó (2014b) 使用析取功能标注来刻画他假定竞争该位置的元素的互补性。

正如我们在 §2 所指出的，vm 有若干变体：前动词、习语片段、次级谓语、指定的缩减或完整论元。前动词是这一异质群体中最核心、理论上也最具挑战性的成员，因为它们与限定动词的组合——通常称为小品词-动词构式（pvc）——同时表现出词汇和句法属性（前者促成了并入分析）。它们最显著的词汇特征如下。前动词可以影响主动词的论元结构，pvc 往往是非组合性的，而且非组合性和组合性 pvc 都可以经历诸如事件名词化之类的能产派生过程。然而，在明确定义的情况下，前动词和主动词在句法上是严格可分离的。例如，如上面的 (6) 所示，焦点成分通常紧邻主动词之前，在这种情况下前动词必须出现在动词之后。

在若干近期的 LFG 进路中，例如 Forst 等（2010）、Laczkó & Rákosi (2011)、Rákosi & Laczkó (2011)、Laczkó (2013a) 和 Laczkó (2014b)，假定前动词和其他类型的 vm 统一占据一个不同的动词前句法位置（典型地是 Spec,VP），这与主要受 vm、焦点成分和 wh-成分的动词前互补性驱动的 vm 并入分析相对。

Forst 等（2010）提出了对英语、德语和匈牙利语中多种小品词-动词构式的 LFG-XLE 处理。他们的主要主张是，非组合性且非能产的 pvc 应与组合性且能产的 pvc 截然不同地处理。前者最好沿词汇主义路线借助 XLE 的拼接装置来分析。相比之下，作者们主张能产的 pvc 类型需要句法处理。这种鲜明区分的最重要动机之一是，能产 pvc 可以在句法中被“即时”分析，即自动而直接地分析，而无须事先在词汇中编码它们。他们的解决方案是在句法中应用 XLE 的限制算子（restriction operator）来形成复合谓语。#box[#footnote[关于形式细节，见 Forst 等（2010）。]]

Laczkó & Rákosi (2011) 和 Rákosi & Laczkó (2011) 通过各自发展对两种不同 pvc 类型的 LFG-XLE 分析，探索了 Forst 等（2010）所提进路的可行性和实现适用性。Laczkó & Rákosi (2013) 将该进路置于跨语言和跨理论的语境中。与以往的 LFG 分析不同，Laczkó (2013a) 主张组合性 pvc 也应以类似于处理非组合性 pvc 的方式在词汇中处理。他指出，这种统一词汇处理的一个优点是，至少在这一领域中，可以维持经典 LFG 关于语法中词汇成分与句法成分之间分工的观点。他还展示了涉及 pvc 的各种形态过程（常常连续发生）如何处理（例如使役化、名词化和前动词重叠），这些过程可能给组合性 pvc 的句法分析带来潜在问题。

Laczkó (2014b) 通过假定焦点成分和 vm 争夺同一个 Spec,VP 位置来刻画它们的动词前互补性。他通过将 (8) 中的析取标注集与该位置相关联来编码这一点。主析取的第一个析取项说，承载任何语法功能的成分都可以具有焦点话语功能。第二个析取项处理 vm。Laczkó 在这里使用了 XLE 的检查特征（check feature）装置。#box[#footnote[该装置的本质是检查特征成对出现：有一个定义等式和一个约束等式与之对应。这些检查特征对既可用于 c-结构表征也可用于词汇形式，能够确保两个元素在特定构型中共同出现，或确保某一特定元素出现在特定位置。(8) 中的检查特征属于后一种类型。]]

#ex(8)[
  #align(center)[
    $ { (arrow.t "gf") = arrow.b \ (arrow.t "focus") = arrow.b  mid (arrow.b "check_vm") =_c + { arrow.t = arrow.b mid (arrow.t "gf") = arrow.b } } $
  ]
]

(8) 中的检查特征用于所有类型的 vm。它要求 Spec,VP 中出现一个在词汇上标记有该特征定义对应项的元素。前动词本质上与这一特征相关联，即在它们的词汇形式中与 check_vm 特征对的定义成员相关联，并且它们接受功能（共）中心语标注，见第二个主析取项中的第一个析取项。所有其他类型的 vm 由各个动词规定为具有这一地位。动词是否选择一个 vm，以及如果是，哪个论元（承载任何次范畴化语法功能）被选出，取决于动词，见第二个主析取项中的第二个析取项。#box[#footnote[Laczkó 还假定 wh-短语（或在多重 wh-疑问句中紧邻动词前的 wh-短语）也争夺 Spec,VP 位置，因此他在 (8) 中增加另一个析取项来刻画这一点，使用额外的（疑问）检查特征：细节见 Laczkó (2014b)。此外，他假定否定成分也占据这一位置。而且，他假定在没有任何焦点成分的那种谓语否定中，否定标记也指向这一位置。因此他再增加两个析取项，见 §4。]]

Laczkó (2014a) 概述了对前动词之外的多种 vm 的 LFG 分析：光杆名词#box[#footnote[Viszket (2004) 对匈牙利语中一整系列光杆名词短语作了详细的经验描述。在中性句中，这些成分只能出现在紧邻动词前的位置，即 vm 位置。在她对光杆名词短语句法的 LFG 分析中，Viszket 采用 Laczkó (1995, 2000b) 的 [+vm] 特征，并引入了一个特殊的 [•vm] 特征。她的新特征与谓词的词汇形式相关联时，禁止光杆 NP 出现在 vm 位置；实际上，它阻止此类成分出现在中性句中。Viszket 确定了七大类需要在词汇形式中带有这一特征的谓词。例如，pvc 的动词、某些习语的谓词以及带结果性 xcomp 的某些谓词属于此类。这些类型也具有 [+vm] 特征。此外，还有不带 [+vm] 特征但也需要 [•vm] 的谓词。例如，名词性和形容词性谓语，以及总是需要词首重音的动词属于此类。关于爱沙尼亚语中对应于匈牙利语光杆名词性 vm 的部分格物质名词和复数 NP，见 Tamm (2007a,c)。]]、旁格 XP 论元、xcomp 论元和习语片段。这一分析的关键方面是，在采用其中任何一种 vm 类型的动词的词汇形式中规定：要么该动词出现在含有焦点成分的句子中，要么其指定补足语必须占据 Spec,VP 位置。#box[#footnote[在其审稿意见中，Anne Tamm 指出，Laczkó 对匈牙利语小品词动词的分析与用爱沙尼亚语写成的 Rätsep (1969) 中对爱沙尼亚语小品词动词和体的分析（Tamm 2012c: 62–63, 72–75 作了概括）或 Rätsep (1978) 对爱沙尼亚语复合动词支配结构的处理之间存在相似之处。]]

#subsec[3.2　爱沙尼亚语]

Tamm (2004c) 对爱沙尼亚语中的 pvc 作了详细描述，并概述了 LFG 分析。她指出，爱沙尼亚语的可分离小品词与匈牙利语的对应物基本可比，最重要的区别在于，体貌小品词典型地占据小句末尾的焦点位置。Tamm 区分了爱沙尼亚语小品词的三种基本用法，并讨论了可以执行全部三种功能的小品词 *ära*。考虑她的例子。

#ex(9)[
  爱沙尼亚语中 *ära* 的方向（指示）用法：#linebreak()
  #gl((
    ("ära", "veerema"),
    ("away", "roll"),
  ))#linebreak()
  “滚开”
]

Tamm 指出，在这一用法中与 *ära* 组合的动词有一个隐含的路径论元，该论元只选择性地显性实现。最接近的匈牙利语对应物是 *el*“离开”（如 *el-gurul*“滚开”）。

#ex(10)[
  爱沙尼亚语中 *ära* 的完成用法：#linebreak()
  #gl((
    ("Naaber", "suri", "ära."),
    ("neighbour", "die.PST.3SG", "ära"),
  ))#linebreak()
  “邻居死了。”
]

在这一用法中与 *ära* 组合的动词有一个题元或受事论元，强制性地实现为主语或宾语。最接近的匈牙利语对应物是 *meg*“pfv”（如 *meg-hal*“pfv-死”）和 *el*“离开”（如 *el-olvad*“away-变成融化”）。

#ex(11)[
  爱沙尼亚语中 *ära* 的界限用法：#linebreak()
  #gl((
    ("Ta", "suudles", "tüdruku", "ära."),
    ("s/he", "kiss.PST.3SG", "girl.GEN", "ära"),
  ))#linebreak()
  “他/她亲了那个女孩（把亲吻完成）。”
]

例如，这个句子适用于以下情境：某人打赌要亲吻一个女孩，当这一目标达成时，可以用这个 pvc 来报告结果。最接近的匈牙利语对应物是 *meg*“pfv”（*meg-ebédel*“吃/吃完午饭”）和 *ki*“出”（如 *ki-alussza magát* out-sleep oneself.ACC“睡够应睡的量”）。

Tamm 假定处于方向用法的 *ära* 有一个 pred 特征，并给出如下词汇表征（Tamm 2004c: 231）。

#ex(12)[
  #gl((
    ([*ära*], [P], [$(arrow.t "pred") = "‘away〈" (arrow.t "subj") "〉’"$]),
    ([], [], [${ (("xcomp" arrow.t) "b1") or (("xcomp" arrow.t) "b2") }$]),
  ), gutter: 1.0em)
]

这编码了该小品词充当词汇动词的 pred，并且有一个主语论元。此外，它对界限性（b）属性有析取存在约束。

Tamm 假定处于完成用法的 *ära* 也有一个 pred 特征，见她在 (13) 中的词汇形式（Tamm 2004c: 232）。

#ex(13)[
  #gl((
    ([*ära*], [P], [$(arrow.t "pred") = "‘up, completely〈" (arrow.t "subj") "〉’"$]),
    ([], [], [${ (("xcomp" arrow.t) "b1") = "max" or (("xcomp" arrow.t) "b2") }$]),
  ), gutter: 1.0em)
]

与前两种用法不同，Tamm 假定处于界限用法的 *ära* 没有 pred 特征，只编码 b 和焦点规定，见 (14)（Tamm 2004c: 229）。

#ex(14)[
  #gl((
    ([*ära*], [Prt], [$(arrow.t "b1") = "max"$]),
    ([], [], [$(arrow.t "b2") = "min"$]),
    ([], [], [$(arrow.t "focus" "b1") = "max"$]),
    ([], [], [$(arrow.t "focus" "b2") = "min"$]),
  ), gutter: 1.0em)
]

这一用法中的小品词贡献关于小句体貌特征的 f-结构信息，见前两个标注，并且它还编码这种界限性就是焦点信息，见后两个标注。

此外，动词谓语也可以在其词汇形式中携带体貌信息。例如，Tamm 假定 *suudlema*“亲吻”（例如见 (11)）有如下词汇表征。

#ex(15)[
  #gl((
    ([*suudlema*], [V], [$(arrow.t "pred") = "‘kiss〈" (arrow.t "subj") (arrow.t "obj") "〉’"$]),
    ([], [], [$(arrow.t "b2")$]),
  ), gutter: 1.0em)
]

这个动词对 b2 有一个存在约束，它可以与 (14) 中小品词 b2 的 min 值统一。最后，宾语论元上的部分格和总格格标记也编码体貌信息，因此爱沙尼亚语句子的整个体貌特征值集通过统一来自三个主要来源：动词、体貌小品词以及部分格/总格格标记。#box[#footnote[关于各种动词类型与部分格/总格在爱沙尼亚语中的体貌互动，见 §6.2 对 Tamm (2006) 分析的讨论。]]

#subsec[3.3　总结性评论]

在 §3 末尾，我们可以作出以下总结性评论。

匈牙利语 vm 现象在两个重要方面与跨理论视角和 LFG 特有视角都相关。

第一，焦点—vm 互补性是一个一般的生成语法理论问题。如前述讨论所示，LFG 甚至为性质显著不同的替代分析提供了灵活的形式平台，这可能是由于对 LFG 架构中相关成分持有部分不同的看法。

第二，代表 vm 主要类别的匈牙利语 pvc 的行为，在跨类型学不同语言的复合谓语领域中非常重要，一般见 Alsina 等（1997），特别是该卷中的 Ackerman & Lesourd (1997)。组合性能产 pvc 以及非组合性非能产 pvc 的混合词汇—形态和句法属性，对句法导向和词汇导向的生成语法理论（包括 LFG）都构成了重大挑战。从其完全词汇主义的视角出发，Ackerman 等（2011）对 LFG 和 HPSG 中处理复合谓语的多种进路作了分类学综述。他们指出，这两种理论的经典模型拒绝句法中改变论元结构的操作，包括复合谓语形成：见 Bresnan (1982) 和 Pollard & Sag (1987)。然而，两种理论的一些较新观点允许句法复合谓语形成：见 Alsina (1992, 1997)、Butt (2003) 和 Müller (2006)。相比之下，Ackerman 等（2011）在其基于实现的词汇主义（Realization-Based Lexicalism, RBL）模型中拒绝句法中的复合谓语形成，作为交换，他们允许词库中谓词的分析性（即多词）形式作为一种有标记选项。就匈牙利语 pvc 的处理而言，Ackerman (2003) 发展了一种 RBL 分析。Forst 等（2010）、Laczkó & Rákosi (2011)、Rákosi & Laczkó (2011) 和 Laczkó & Rákosi (2013) 在其 LFG-XLE 框架中借助限制算子在句法中处理能产类型。相比之下，Laczkó (2013a) 在同一框架中主张，能产和非能产 pvc 都需要词汇处理。

就爱沙尼亚语而言，Tamm (2004c) 的分析表明，LFG 也为刻画该语言话语功能性与复杂、多维的体貌系统之间的相互作用提供了适当的形式装置。

#sec[4　匈牙利语中的否定]

Miestamo 等（2015）以全面且系统比较的方式讨论了乌拉尔语中的否定。#box[#footnote[在 https://www.univie.ac.at/negation/index-en.html 有一个公开可访问的关于鄂毕-乌戈尔语和萨莫耶德语否定的数据库。]]他们表明，17 种乌拉尔语语言使用否定助动词。匈牙利语、汉特语、曼西语和爱沙尼亚语是例外，它们没有此类助动词。在所有这些语言中，我们只知道少数关于匈牙利语否定的 LFG 分析（其中大多数相当粗略，只覆盖否定现象的某些方面）。

Laczkó (2014c) 发展了对匈牙利语中以下六种主要类型的小句（即谓语）否定和成分否定的首个综合性 LFG-XLE 进路：(i) 普通成分否定（被否定的成分是焦点）；(ii) 不带（另一个）焦点元素的普遍量词否定（= 普通成分否定，即被否定的普遍量词是焦点）；(iii) 带焦点的普遍量词否定（= 被否定的普遍量词之后有一个动词前焦点成分）；(iv) 不带焦点的谓语否定，否定小品词位于动词之前；(v) 带焦点的谓语否定，否定小品词位于动词之前；(vi) 带焦点的谓语否定，否定小品词位于焦点之前。#box[#footnote[Payne & Chisarik (2000) 在其 OT-LFG 框架中也概述了对其中某些类型的分析。关于批判性综述，见 Laczkó (2014c)。]]他提出如下结构分析。#box[#footnote[在 (16) 中，NEG 代表否定小品词（的范畴），方括号中的缩写表示否定类型：[uqn] = 普遍量词否定，[epn] = (VP-)外部谓语否定，[cn] = 成分否定，[ipnph] = (VP-)内部谓语否定、短语附加，[ipnh] = (VP-)内部谓语否定、中心语附加。花括号表示 [cn] 与 [ipnph] 的互补性。]]

#ex(16)[
  #ctreebox(above: 0.2em, below: 0.2em, ctree(spread: 0.8, (
    [S],
    ([VP #linebreak() #box[[uqn]]],
      ([XP #linebreak() #box[(QP)]]),
      [NEG],
      ([XP #linebreak() #box[(QP)]]),
      [VP]),
    ([VP #linebreak() #box[[epn]]],
      [NEG],
      ([VP],
        ([{ [cn] XP (NEG XP)#linebreak() [ipnph] NEG }]),
        ([V′ #linebreak() #box[[ipnph]]],
          ([V0], [NEG], [V0]),
          [XP\*])
      ))
  )))
]

在 XLE 语法中，使用三种装置来编码否定：(i) 否定语素（无论粘着还是自由）可表征为附加语集合的成员；(ii) 它可以编码 [neg +] 特征值；(iii) 它可以编码 [pol neg] 特征值。Laczkó (2015) 指出，这些装置在各个语言的 XLE 语法中并未统一或一致地使用。他提出如下建议。类型 (i) 在语言使用自由语素即否定小品词表达否定时最合适。类型 (ii) 最适合粘着否定语素。类型 (iii) 对编码否定辖域最自然。在这一提议的系统中，他发展了对匈牙利语否定呼应项（negative concord items）的 LFG-XLE 分析。

在 Laczkó (2014c) 的进路中，被否定的成分也占据 Spec,VP 位置，见 (16) 中的 [cn]。此外，在小句否定的情况下，当 Spec,VP 没有焦点成分时，否定小品词也被假定位于 Spec,VP，见 [ipnph]。在他的规则中，Laczkó 假定否定小品词具有范畴 NEG，并为被否定成分使用一种特殊的 XLE 风格短语范畴标签：XPneg。他的 XPneg 规则见 (17)。

#ex(17)[
  #gl((
    ([XPneg], [$arrow.r$], [NEG], [XP]),
    ([], [], [#box[$(arrow.b in (arrow.t "adj"))$]], []),
  ), gutter: 1.4em)
]

基于这些假设和规则，他在 Spec,VP 中迄今建立的、处理焦点成分和 vm 的析取（见 §3.1 中的 (8)）中增加以下两个析取项。#box[#footnote[基于它们的韵律和语义行为，他假定两种否定元素都是焦点成分。]]

#ex(18)[
  #align(center)[
    $ { dots.h mid ("XPneg" quad (arrow.t "gf") = arrow.b quad (arrow.t "focus") = arrow.b) mid ("NEG" quad arrow.b in (arrow.t "adj") quad (arrow.t "focus") = arrow.b) } $
  ]
]

如本节所示，LFG 为分析匈牙利语等语言中的复杂否定现象提供了一套适当的形式装置清单。与此同时，对这些否定现象的处理也促使我们仔细考察相关形式装置的性质。

#sec[5　系词结构]

#subsec[5.1　匈牙利语]

跨语言处理系词结构（cc）的两种主要的一般 LFG 策略以 Butt 等（1999）和 Dalrymple 等（2004）为代表。在前一种进路中，cc 在功能上以统一方式处理。系词总被假定为二元谓语。它次范畴化一个主语（subj）论元（这在任何此类构式分析中都是无争议的），另一个成分则总被指派一个特殊的、指定的功能，用于谓语的第二个“系词后”论元：predlink。与这种进路相对，在 Dalrymple 等（2004）看来，subj & predlink 版本只是理论上可用的选项之一。此外，他们假定系词可以没有 pred 特征（因而没有论元结构），在这种用法中它只充当形式动词特征的纯载体：时态和一致。最后，它也可以用作一元“提升”谓语，将 xcomp 功能与其命题论元相关联，并指派一个非题元 subj 功能。当系词后成分具有 predlink 功能时，它是封闭的，意思是其主语论元从不在该成分之外实现。xcomp 和 predlink 类型涉及两个语义和功能层级：系词选择相关成分作为论元。相比之下，当系词只是形式成分时，两个元素处于同一层级：系词后成分是真正的谓语，系词只贡献形态句法特征。

在 LFG 的形式系统中，它们是功能共头。所有这些总结在表 2 中。

#tableblock(2, [三种系词构式类型，Dalrymple 等（2004）], table(
  columns: (auto, auto, auto),
  stroke: none,
  inset: 5pt,
  align: center + horizon,
  table.header(
    table.cell(colspan: 3)[后置成分的角色],
  ),
  table.cell(colspan: 2)[开放], th([封闭]),
  th([(A)]), th([(B)]), th([(C)]),
  [主动词 PRED；#linebreak() 系词为形式成分：#linebreak() 功能共头#linebreak()（单层）],
  [系词的 XCOMP；#linebreak() 系词为主动词：#linebreak() ‘be〈(↑ XCOMP)〉(↑ SUBJ)’#linebreak()（双层）],
  [系词的 PREDLINK；#linebreak() 系词为主动词：#linebreak() ‘be〈(↑ SUBJ)(↑ PREDLINK)〉’#linebreak()（双层）],
))

就系词结构的处理而言，Laczkó (2012) 发展了对匈牙利语以下五种最重要 cc 类型的首个综合性 LFG 分析：(i) 归属或分类；(ii) 同一；(iii) 处所；(iv) 存在；(v) 领有。他赞同 Dalrymple 等（2004）以及 Nordlinger & Sadler (2007) 等所倡导的观点：最佳的 LFG 策略是逐一考察所有 cc，并允许跨语言甚至语言内部的 c-结构和 f-结构表征具有多样性和系统性变异。这意味着他拒绝 Butt 等（1999）和 Attia (2008) 在 f-结构层面的统一 predlink 进路。表 3 总结了他分析中最重要的方面。#box[#footnote[表 3 中使用以下缩写：cop = 系词，attr/class = 归属/分类，pr3: cop = 现在时和第三人称范式槽位中是否存在系词？pr3: neg = 在 pr3 中如何表达否定？vm = 中性句中哪个元素（如果有）占据 vm 位置？S = subj，pl = predlink，interch = 两个论元的语法功能在第三人称中可以互换，spec = 特指，def = 定指，foc = 焦点，agr = 一致。]]

#tableblock(3, [Laczkó (2012) 对匈牙利语系词结构的分析], table(
  columns: (auto, auto, auto, auto, auto, auto),
  stroke: none,
  inset: 3.5pt,
  align: (left + horizon, left + horizon, left + horizon, left + horizon, left + horizon, left + horizon),
  table.header(
    th([cc 类型]), th([pr3（cop, neg）]), th([系词的功能]), th([论元结构]), th([vm]), th([其他特征]),
  ),
  tc[归属/分类], tc[#sym.minus nem], tc[形式成分], tc[–], tc[AP/NP], tc[np: -spec],
  tc[同一], tc[#sym.minus nem], tc[谓语], tc[〈S, PL〉], tc[SUBJ], tc[S: +spec，#linebreak() interch.],
  tc[处所], tc[#sym.plus nincs], tc[谓语], tc[〈S, OBL〉], tc[OBL], tc[S: +spec],
  tc[存在], tc[#sym.plus nincs], tc[谓语], tc[〈S, (OBL)〉], tc[–], tc[S: -spec；#linebreak() cop: FOC],
  tc[领有], tc[#sym.plus nincs], tc[谓语], tc[〈S, PL〉], tc[–], tc[S: -def；#linebreak() S&PL agr.；#linebreak() cop: FOC],
))

这里我们只能突出这一进路最关键的成分，集中在表中的“系词的功能”和“论元结构”两列。在归属/分类类型中，系词没有 pred 特征，因此没有论元结构，参见表 2 的 (A) 列。其他四种 cc 类型中的系词版本都是二元谓语。在同一和领有类型中，第二个论元被假定具有 predlink 功能，参见表 2 的 (C) 列；而在处所和存在 cc 中，它承载 oblloc 功能，这是表 2 的 (C) 列中系词后成分封闭类型的一个变体。因此，在 Laczkó (2012) 的分析中，系词有五个不同的词汇形式，它们编码表 3 中所示各自的一组属性。

#subsec[5.2　伊纳里萨米语与芬兰语]

Toivonen (2007) 分析了伊纳里萨米语的主谓一致现象，并简要比较了相应的芬兰语现象，见 §7.1.1。在其总体进路中，她还提出了对伊纳里萨米语领属构式的 LMT（词汇映射理论：Findlay 等 2023 [本卷]）分析，同样简要比较了芬兰语的对应形式。她出发所依据的、与此处相关的经验概括如下：(i) 被领有物是主语；(ii) 被领有物带主格；(iii) 领有者带处所格。考虑她在 (19) 中的一个例子，说明这些事实。

#ex(19)[
  伊纳里萨米语：#linebreak()
  #gl((
    ("Muste", "lah", "tun."),
    ("I.LOC", "are.2SG", "you.NOM.SG"),
  ))#linebreak()
  “我有你。”
]

Toivonen 假定这一功能中的伊纳里萨米语系词是二元谓语，有一个题元（被领有物）论元和一个处所（领有者）论元，分别接受 [−r] 和 [−o] 内在规定，并分别映射到 subj 和 obl：见 (20)。

#ex(20)[
  #align(center)[
    #gl((
      ([主题], [处所]),
      ([leδe], [〈x y〉]),
      ([#box[$[−r]$]], [#box[$[−o]$]]),
      ([subj], [obl]),
    ), gutter: 1.8em)
  ]
]

Toivonen 比较了伊纳里萨米语和芬兰语的领属构式。她从一致角度进行的比较见 §7.1.1。这里我们集中讨论两种语言领属系词论元的语法功能。将上面 Toivonen 的伊纳里萨米语例子 (19) 与她相应的芬兰语例子 (21) 比较。

#ex(21)[
  芬兰语：#linebreak()
  #gl((
    ("Minulla", "on", "sinut."),
    ("I.ADE", "is.3SG", "you.ACC.SG"),
  ))#linebreak()
  “我有你。”
]

她对芬兰语领属 cc 作出如下概括：被领有物要么带主格（普通名词短语），要么带宾格，见 (21)，并具有 obj 功能；领有者是带旁格的斜格名词短语，具有 subj 功能。

这两小节表明，匈牙利语、伊纳里萨米语和芬兰语中系词结构的行为表现出显著变异，尤其是在领有 cc 的情况下。我们可以作出以下总结性观察。一方面，LFG 框架在这里同样为这些构式类型的可行分析提供了适当的形式工具。另一方面，这些现象的复杂性可以用来为这一特定领域中 LFG 替代性形式装置清单里的特定进路辩护。

#sec[6　论元实现的若干方面]

#subsec[6.1　芬兰语]

Pylkkänen (1997) 发展了一种基于事件结构的芬兰语使役式连接（linking）进路。她声称其理论在两个意义上是最简的。一方面，在形式化事件参与者之间的关系时，它通过指称事件本身，最小化了对参与者题元角色属性（如施事、题元和原因）的指称。基本假定是，如果一个事件性导致另一个事件性，那么前者参与者的排序总高于后者参与者。另一方面，一个充分发展的推导显著性关系的系统消除了对论元结构（即在事件结构和语法功能之间起中介作用的表现层级）的需要。Pylkkänen 从词汇语义表征推导显著性的系统利用了 Parsons (1990) 提出的以下两个假定：(i) 题元角色是事件与个体之间的关系；(ii) 因果关系是事件之间的关系。因此，题元层级被处理为适用于个体事件的层面，而非谓词的层面。由此可知，一个谓词可以有不止一个题元层级：有多少事件就有多少题元层级。通过让各个题元层级相互排序，所有参与者都可以被组织成一个显著性层级。这种排序由 Parsons 的第二个假定即事件之间的因果关系来调节。本质上，如果 e1 导致 e2，那么 e1ΘH（e1 的题元层级）的排序高于 e2ΘH（e2 的题元层级）。考虑 Pylkkänen 在 (22) 和 (23) 中的两个层级。

#ex(22)[
  题元层级：#linebreak()
  agent/experiencer > other > theme
]

#ex(23)[
  事件层级：#linebreak()
  cause(e1,e2) → e1ΘH > e2ΘH
]

然后连接约束提供从 (22) 和 (23) 所得的显著性层级到以下语法功能层级的映射。

#ex(24)[
  subj > obj > objθ > obl
]

为了使连接约束可以统一，Pylkkänen 将 Parsons 的逻辑形式转换为属性—值矩阵。考虑她在 (26) 中对其例子之一 (25) 的 f-结构和事件结构表征。

#ex(25)[
  芬兰语：#linebreak()
  #gl((
    ("Matti", "kävel-yttä-ä", "koiraa."),
    ("Matti.NOM", "walk-CAUS-3SG", "dog.PAR"),
  ))#linebreak()
  “马蒂遛狗。”
]

在事件结构中有排序的参与者。ind 表示“索引”（index），即指向事件参与者的“指针”，rank 表示相关参与者的显著性。在 (25) 的情况下，rank1 参与者实现为主语，而 rank2 和 rank3 参与者实现为宾语。

#ex(26)[
  #align(center)[
    #fs(
      ("f-str", fs(
        ("subj", fs(("pred", "matti"), ("case", "nom"))),
        ("obj", fs(("pred", "dog"), ("case", "par")))
      )),
      ("eventstr", fs(
        ("e1", fs(
          ("θ_rels", fs(
            ("agent", fs(("ind", "matti"), ("rank", "1"))),
            ("theme", fs(("ind", "dog"), ("rank", "3")))
          ))
        )),
        ("e2", fs(
          ("θ_rels", fs(("agent", fs(("ind", "dog"), ("rank", "3"))))),
          ("sem_type", "walk")
        )),
        ("rel", "cause(e1,e2)")
      ))
    )
  ]
]

#subsec[6.2　爱沙尼亚语]

Tamm (2006) 发展了爱沙尼亚语中及物终结动词与体貌格相互作用的 LFG 分析。在该语言中，终结动词的宾语可以带部分格（par）或总格（tot）。部分格与总格之间的选择由句子的体貌特征调节，比较 Tamm 在 (27) 和 (28) 中的例子。#box[#footnote[编码体貌特征的爱沙尼亚语格标记的词汇条目被建模为语义格（Butt & King 2004）和构造性格（Nordlinger & Sadler 2004），它们为 Tamm 的分析提供了形式工具。关于芬兰语核心格术语，见 Tamm (2011a, 2012c)。关于芬兰语中的部分格，见 Vainikka & Maling (1996)。]]

#ex(27)[
  爱沙尼亚语：#linebreak()
  #gl((
    ("Mari", "kirjutas", "raamatu", "ühe", "aastaga."),
    ("Mari.NOM", "write.PST.3SG", "book.TOT", "one.GEN", "year.COM"),
  ))#linebreak()
  “玛丽一年内写了一本书。”
]

#ex(28)[
  爱沙尼亚语：#linebreak()
  #gl((
    ("Mari", "kirjutas", "raamatut", "terve", "aasta."),
    ("Mari.NOM", "write.PST.3SG", "book.PAR", "whole.TOT", "year.TOT"),
  ))#linebreak()
  “玛丽写了一整年书。”
]

Tamm 表明 (27) 中宾语带总格的句子具有完整体解释，而 (28) 中宾语带部分格的句子是未完整的，这得到了其中附加语类型的支持：“一年内”与“一整年”。此外，Tamm 表明像 *võitma*“打败”这样的 Vendler 式达成动词在爱沙尼亚语中可与部分格宾语兼容，尽管它们所在的句子默认是完整体的，见她在 (29) 中的例子。

#ex(29)[
  爱沙尼亚语：#linebreak()
  #gl((
    ("Mari", "võitis", "Jürit."),
    ("Mari.NOM", "defeat.PST.3SG", "George.PAR"),
  ))#linebreak()
  “玛丽打败了乔治。”
]

在她的分析中，Tamm 引入了界限性体貌特征：b，具有两个值：min 和 max。她以如下方式将该特征既与上面看到的两种及物动词类型的词汇形式相关联，也与格标记的词汇表征相关联。她的基本概括是：“写”类动词是可界限化的（boundable），而“打败”类动词是有界限的（bounded）。在前者的词汇形式中，界限性被编码为存在约束；在后者的词汇形式中，它被编码为定义等式：b 特征具有 min 值，分别见 (30) 和 (31)。

#ex(30)[
  #gl((
    ([*kirjutama* ‘write’], [$(arrow.t b)$]),
  ))
]

#ex(31)[
  #gl((
    ([*võitma* ‘defeat’], [$(arrow.t b) = "min"$]),
  ))
]

就格而言，附着于宾语名词短语的总格标记为 b 引入 max 值，而部分格标记将 b 规定为 ≠max。这些值用由内而外的函数应用来编码，见 (32) 和 (33)。

#ex(32)[
  #gl((
    ([tot], [$(arrow.t "case") = "tot"$]),
    ([], [$(("obj" arrow.t) b) = "max"$]),
  ), gutter: 1.0em)
]

#ex(33)[
  #gl((
    ([par], [$(arrow.t "case") = "par"$]),
    ([], [$(("obj" arrow.t) b) != "max"$]),
  ), gutter: 1.0em)
]

在这一系统中，“写”类动词要求句子应被标记为有界限性，而其欠规定的 b 特征允许两种宾语格中的任何一种。例如，Tamm 对 (27) 中的动词和宾语给出如下词汇表征。

#ex(34)[
  #gl((
    ([*kirjutas*], [V], [$(arrow.t "pred") = "‘write〈" (arrow.t "subj") (arrow.t "obj") "〉’"$]),
    ([], [], [$(arrow.t "tense") = "pst"$]),
    ([], [], [$(arrow.t "pers") = 3$]),
    ([], [], [$(arrow.t "num") = "sg"$]),
    ([], [], [$(arrow.t b)$]),
  ), gutter: 1.0em)
]

#ex(35)[
  #gl((
    ([*raamatu*], [N], [$(arrow.t "pred") = "‘book’"$]),
    ([], [], [$(arrow.t "case") = "tot"$]),
    ([], [], [$(("obj" arrow.t) b) = "max"$]),
  ), gutter: 1.0em)
]

基于此，她对 (27) 的 f-结构表征如下。

#ex(36)[
  #align(center)[
    #fs(
      ("pred", "‘write〈subj, obj〉’"),
      ("b", "max"),
      ("tns", "pst"),
      ("num", "sg"),
      ("pers", "3"),
      ("subj", fs(("pred", "‘Mari’"), ("case", "nom"), ("…", ""))),
      ("obj", fs(("pred", "‘book’"), ("case", "tot"), ("num", "sg"), ("…", "")))
    )
  ]
]

显然，(28) 的 f-结构表征将在一个重要方面不同于 (36)：根据 (33)，b 的值将是 ≠max。

相比之下，“打败”类动词的 b 特征值为 min，鉴于总格编码相反的值 max，它只允许与部分格宾语兼容。Tamm 对 (29) 中的动词和宾语给出如下词汇表征，并指出在 b 特征方面不存在值冲突。

#ex(37)[
  #gl((
    ([*võitis*], [V], [$(arrow.t "pred") = "‘defeat〈" (arrow.t "subj") (arrow.t "obj") "〉’"$]),
    ([], [], [$(arrow.t "tns") = "pst"$]),
    ([], [], [$(arrow.t "pers") = 3$]),
    ([], [], [$(arrow.t "num") = "sg"$]),
    ([], [], [$(arrow.t b) = "min"$]),
  ), gutter: 1.0em)
]

#ex(38)[
  #gl((
    ([*Jürit*], [N], [$(arrow.t "pred") = "‘George’"$]),
    ([], [], [$(arrow.t "case") = "par"$]),
    ([], [], [$(("obj" arrow.t) b) != "max"$]),
  ), gutter: 1.0em)
]

作为另一个论元实现话题，Torn (2006) 讨论了爱沙尼亚语动词谓语的某些非核心论元和附加语的地位。她指出，对这些成分基本上有两种进路。一种将非核心论元视为带斜格的间接宾语，将其与附加语区分开；另一种将两组混同，统称为状语。Torn 赞同第一种进路。

作为说明，Torn 表明在该语言中，事件中受到间接影响的参与者由带相同“方位”格后缀的名词短语实现，这些后缀也用于表达空间状语从属成分：见她在 (39) 和 (40) 中的例子。

#ex(39)[
  状语向格，爱沙尼亚语：#linebreak()
  #gl((
    ("Mees", "istus", "diivanile."),
    ("man.NOM", "sat", "sofa.ALL"),
  ))#linebreak()
  “一个男人坐到沙发上。”
]

#ex(40)[
  斜格向格，爱沙尼亚语：#linebreak()
  #gl((
    ("Ema", "andis", "lapsele", "raha."),
    ("mother.NOM", "gave", "child.ALL", "money.PAR"),
  ))#linebreak()
  “母亲给孩子钱。”
]

Torn 说，*diivanile*“到沙发上”（一个带向格的名词短语）在 (39) 中是不受支配的状语成分，而 *lapsele*“给孩子”（此处同样是一个带向格的名词短语）在 (40) 中表达双及物动词 *andma*“给”的间接受影响论元。用她的术语，(39) 中的 *diivanile* 是状语修饰语，而 (40) 中的 *lapsele* 是宾语状语。

Torn 提出以下三个论据来区分宾语状语和状语修饰语。(i) 动词谓语为它的宾语状语选择某个特定的受支配格，而不是一组语义上兼容的格。(ii) 宾语状语成分可以在强制性控制构式中充当先行语。(iii) 一方面宾语状语，另一方面主语和宾语之间存在功能相似性：它们都可以参与系统性格交替。此类交替从不涉及状语修饰语。

Torn 采用 LFG 对可支配语法功能的 LMT 分类。在这一设定下，她假定带处所格的名词短语可以具有 obl 功能或附加语功能。

#sec[7　形态句法现象]

#subsec[7.1　一致]

#subsubsec[7.1.1　伊纳里萨米语和芬兰语中的主谓一致]

Toivonen (2007) 考察伊纳里萨米语的动词屈折形态。她通过集中讨论萨米语系词 *leδe*“是”来展开分析。在该语言中，如同若干北欧乌拉尔语语言一样，数特征有三个可能值：单数、双数和复数。该语言的另一个特殊属性是，主语和动词之间可以有一致或部分一致。有生且特指的主语触发前者，见 (41)，无生主语触发后者，见 (42)。

#ex(41)[
  伊纳里萨米语：#linebreak()
  #gl((
    ("Meecist", "lava", "uábbi", "já", "viljá."),
    ("forest.LOC", "are.3DU", "sister.NOM", "and", "brother.NOM"),
  ))#linebreak()
  “森林里有我的姐姐和弟弟。”
]

#ex(42)[
  伊纳里萨米语：#linebreak()
  #gl((
    ("Riddoost", "láá", "kyehti", "keeδgi."),
    ("beach.LOC", "are.3PL", "two", "rock"),
  ))#linebreak()
  “海滩上有两块石头。”
]

由非特指人类名词和动物名词充当中心语的主语名词短语可以触发完全一致或部分一致。(43) 说明了非特指人类的情况。

#ex(43)[
  伊纳里萨米语：#linebreak()
  #gl((
    ("Táálust", "lava/láá", "kyehti", "ulmuu."),
    ("house.LOC", "are.3DU/are.3PL", "two", "person"),
  ))#linebreak()
  “房子里有两个人。”
]

Toivonen 在表 4 中呈现了该三向数系统和双数一致系统中系词的范式。她发展了一种 LFG 分析，使用充分规定和欠规定的动词谓语词汇形式。考虑她在 (44–47) 中对系词四种形态形式的表征。

#tableblock(4, [“是”的一致范式], table(
  columns: (auto, auto, auto, auto),
  stroke: none,
  inset: 4pt,
  align: center + horizon,
  table.header(
    [], [], th([完全]), th([部分]),
  ),
  table.cell(rowspan: 3)[单数], tc[1], tc[lam], tc[lii],
  tc[2], tc[lah], tc[lii],
  tc[3], tc[lii], tc[lii],
  table.cell(rowspan: 3)[双数], tc[1], tc[láán], tc[láá],
  tc[2], tc[leppee], tc[láá],
  tc[3], tc[lava], tc[láá],
  table.cell(rowspan: 3)[复数], tc[1], tc[lep], tc[láá],
  tc[2], tc[leppeδ], tc[láá],
  tc[3], tc[láá], tc[láá],
))

#ex(44)[
  #gl((
    ([*lava*], [V], [$(arrow.t "pred") = "‘be’"$]),
    ([], [], [$(arrow.t "tense") = "prs"$]),
    ([], [], [$(arrow.t "mood") = "indicative"$]),
    ([], [], [$(arrow.t "subj num") = "du"$]),
    ([], [], [$(arrow.t "subj pers") = 3$]),
    ([], [], [$(arrow.t "subj hum") = +$]),
  ), gutter: 1.0em)
]

#ex(45)[
  #gl((
    ([*lam*], [V], [$(arrow.t "pred") = "‘be’"$]),
    ([], [], [$(arrow.t "tense") = "prs"$]),
    ([], [], [$(arrow.t "mood") = "indicative"$]),
    ([], [], [$(arrow.t "subj num") = "sg"$]),
    ([], [], [$(arrow.t "subj pers") = 1$]),
    ([], [], [$(arrow.t "subj hum") = +$]),
  ), gutter: 1.0em)
]

#ex(46)[
  #gl((
    ([*lii*], [V], [$(arrow.t "pred") = "‘be’"$]),
    ([], [], [$(arrow.t "tense") = "prs"$]),
    ([], [], [$(arrow.t "mood") = "indicative"$]),
    ([], [], [$(arrow.t "subj num") = "sg"$]),
  ), gutter: 1.0em)
]

#ex(47)[
  #gl((
    ([*láá*], [V], [$(arrow.t "pred") = "‘be’"$]),
    ([], [], [$(arrow.t "tense") = "prs"$]),
    ([], [], [$(arrow.t "mood") = "indicative"$]),
  ), gutter: 1.0em)
]

Toivonen 关键性地运用了 Andrews (1990) 发展的形态阻断原则。基本思想是，如果一个主语名词短语与不止一个动词形式兼容，它将选择展现出其自身特征值最多的那个变体。这解释了例如为什么人类主语不能自由地与 *láá* 共现，或者为什么单数主语不能与 *láá* 共现。第一个问题的答案是 *láá* 没有 [+human] 特征，见 (47)。第二个问题的答案是，系词有更具体的形式，因为它们还编码 [+singular] 特征，比较 (47) 与 (45) 和 (46)。

Toivonen 还简要比较了伊纳里萨米语一致系统与相应的芬兰语系统。她指出，芬兰语没有语法上的双数。此外，芬兰语不表现部分一致。而且，有生性在标准芬兰语中没有被语法化。另一个显著区别是，在伊纳里萨米语中动词一致总是由语法主语触发，而在芬兰语中必须同时满足若干独立条件才能发生一致。第一，在芬兰语以及爱沙尼亚语中，#box[#footnote[例如见 Hiietam (2003)。]]只有主格 NP 触发一致，比较 Toivonen 在 (48) 和 (49) 中的例子。

#ex(48)[
  芬兰语：#linebreak()
  #gl((
    ("Autot", "ajavat", "yleensä", "kovaa", "moottoriteillä."),
    ("cars.NOM", "drive.3PL", "generally", "hard", "motorways.ADE"),
  ))#linebreak()
  “汽车通常在高速公路上开得很快。”
]

#ex(49)[
  芬兰语：#linebreak()
  #gl((
    ("Linja-autoja", "kulkee", "nykyisin", "joka", "sunnuntai."),
    ("buses.PAR", "run.3SG", "nowadays", "every", "Sunday"),
  ))#linebreak()
  “如今公共汽车每个星期日运行。”
]

在 (48) 中主格主语触发一致，而在 (49) 中主语带部分格，动词采用 3sg 默认一致。

芬兰语动词在存在构式和领有构式中也采用默认一致。(50) 说明了后一种类型。

#ex(50)[
  芬兰语：#linebreak()
  #gl((
    ("Koulussa", "on", "uudet", "opettajat."),
    ("school.INE", "is.3SG", "new.NOM.PL", "teachers.NOM"),
  ))#linebreak()
  “学校有新老师。”
]

在这个例子中，尽管（动词后的）主语是主格，但它不在动词前的典范位置；因此，这里动词也显示 3sg 默认一致。

就领属构式而言，伊纳里萨米语和芬兰语在两个重要方面不同。一方面，在伊纳里萨米语领属构式中代词带主格，而在芬兰语中相应代词带宾格，比较 (51) 和 (52)。另一方面，在伊纳里萨米语中，被领有物总是带主格，具有主语功能，并且总是触发一致；而在芬兰语中，被领有物要么带主格（普通名词短语），要么带宾格，动词总是带 3sg 默认一致，比较 (53) 和 (54)。

#ex(51)[
  伊纳里萨米语：#linebreak()
  #gl((
    ("Muste", "lah", "tun."),
    ("I.LOC", "are.2SG", "you.NOM.SG"),
  ))#linebreak()
  “我有你。”
]

#ex(52)[
  芬兰语：#linebreak()
  #gl((
    ("Minulla", "on", "/", "*olen", "sinut."),
    ("I.ADE", "is.3SG", "/", "is.1SG", "you.ACC.SG"),
  ))#linebreak()
  “我有你。”
]

#ex(53)[
  伊纳里萨米语：#linebreak()
  #gl((
    ("Muste", "lava", "puásui", "já", "peenuv."),
    ("I.LOC", "are.3DU", "reindeer.NOM", "and", "dog.NOM"),
  ))#linebreak()
  “我有一头驯鹿和一只狗。”
]

#ex(54)[
  芬兰语：#linebreak()
  #gl((
    ("Minulla", "on", "/", "*olen", "poro", "ja", "koira."),
    ("I.ADE", "is.3SG", "/", "is.1SG", "reindeer.NOM", "and", "dog.NOM"),
  ))#linebreak()
  “我有一头驯鹿和一只狗。”
]

Toivonen 对芬兰语领属构式作出以下总结性概括：其中没有正常的一致，因为被领有物不是主语，也因为主语领有者不带主格。这就是为什么采用 3sg 默认一致。

Toivonen 在表 5 中对伊纳里萨米语和芬兰语的一致系统作了比较性概述。

#tableblock(5, [伊纳里萨米语与芬兰语中的一致], table(
  columns: (auto, auto, auto),
  stroke: none,
  inset: 4pt,
  align: (left + horizon, center + horizon, center + horizon),
  table.header(
    [], th([伊纳里萨米语]), th([芬兰语]),
  ),
  tc[部分一致], tc[✓], tc[],
  tc[默认一致], tc[], tc[✓],
  tc[有生性效应], tc[✓], tc[],
  tc[领属构式中的一致], tc[✓], tc[],
  tc[存在构式中的一致], tc[✓], tc[],
  tc[被领有名词带主格], tc[✓], tc[✓],
  tc[被领有代词带主格], tc[✓], tc[],
))

#subsubsec[7.1.2　乌拉尔语差别宾语标记的若干方面]

Coppock & Wechsler (2010) 指出，在萨莫耶德语族中的涅涅茨语、埃涅茨语、恩加纳桑语和塞尔库普语，以及芬兰-乌戈尔语族中的莫尔多万语（芬兰-伏尔加）、匈牙利语（乌戈尔）、奥斯佳克语和沃古尔语（均为鄂毕-乌戈尔）中存在宾语一致。这些语言在宾语一致的特征规定方面表现出显著变异。在匈牙利语和萨莫耶德语中有两种变位范式：主观变位和客观变位，后者用于定指宾语和第三人称宾语。在鄂毕-乌戈尔语中，有一种主观变位和三种客观变位范式，分别对应宾语每个可能的数值（单数、双数和复数）。在莫尔多万语中，动词和宾语之间在人称和数上都有真正的一致。Coppock & Wechsler (2010) 集中于北奥斯佳克语和东奥斯佳克语、匈牙利语和萨莫耶德语。#box[#footnote[关于匈牙利语也见 Coppock & Wechsler (2012)。]]

在北奥斯佳克语中，动词在数上而不在人称上与宾语一致：见 (55) 和 (56)。另一个因素是宾语必须是话题性的，否则使用主观变位。

#ex(55)[
  北奥斯佳克语：#linebreak()
  #gl((
    ("Ma", "täm", "kälang", "wel-sə-l-am."),
    ("I", "this", "reindeer", "kill-PST-PL.OBJ-1SG.SUBJ"),
  ))#linebreak()
  “我杀了这些驯鹿。”
]

#ex(56)[
  北奥斯佳克语：#linebreak()
  #gl((
    ("Xǔnśi", "näng", "mǔng-iluw", "xälśa", "want-lə-l-an?"),
    ("when", "you", "we-ACC", "where", "see-PRS-PL.OBJ-2SG.SUBJ"),
  ))#linebreak()
  “你什么时候在哪里看见我们的？”
]

Coppock & Wechsler (2010) 对这些问题设定了如下历时分析。

在第一阶段，第三人称代词被并入：#box[$(arrow.b "pred") = "‘pro’"$] 以及 #box[$(arrow.b "index pers") = 3$]，并带有三个数值 #box[$(arrow.b "index num") = n$]。这与话题性条件相结合：#box[$(arrow.b σ "df") = "topic"$]。

#ex(57)[
  #gl((
    ([#box[$V_ "aff"$]], [$(arrow.t "obj") = arrow.b$]),
    ([], [$(arrow.b "pred") = "‘pro’"$]),
    ([], [$(arrow.b σ "df") = "topic"$]),
    ([], [$(arrow.b "index pers") = 3$]),
    ([], [$(arrow.b "index num") = n$]),
  ), gutter: 1.0em)#linebreak()
  #block(above: 0.25em, below: 0.15em, width: 100%, align(center)[其中 #box[$n in { "sg", "du", "pl" }$]])
]

在第二阶段，pred ‘pro’ 被删去。

#ex(58)[
  #gl((
    ([#box[$V_ "aff"$]], [$(arrow.t "obj") = arrow.b$]),
    ([], [#strike[$(arrow.b "pred") = "‘pro’"$]]),
    ([], [$(arrow.b σ "df") = "topic"$]),
    ([], [$(arrow.b "index pers") = 3$]),
    ([], [$(arrow.b "index num") = n$]),
  ), gutter: 1.0em)#linebreak()
  #block(above: 0.25em, below: 0.15em, width: 100%, align(center)[其中 #box[$n in { "sg", "du", "pl" }$]])
]

作者们声称，有理由假定在这一阶段人称规定仍然存在，因为东奥斯佳克语仍表现这一阶段。

在第三阶段，人称规定在北奥斯佳克语中丢失，见 (59)，但在东奥斯佳克语中没有发生。

#ex(59)[
  #gl((
    ([#box[$V_ "aff"$]], [$(arrow.t "obj") = arrow.b$]),
    ([], [#strike[$(arrow.b "pred") = "‘pro’"$]]),
    ([], [$(arrow.b σ "df") = "topic"$]),
    ([], [#strike[$(arrow.b "index pers") = 3$]]),
    ([], [$(arrow.b "index num") = n$]),
  ), gutter: 1.0em)#linebreak()
  #block(above: 0.25em, below: 0.15em, width: 100%, align(center)[其中 #box[$n in { "sg", "du", "pl" }$]])
]

结果，这些客观变位后缀变得也可以用于第一和第二人称宾语。

Coppock & Wechsler (2010) 还通过以下例子表明，匈牙利语有两种由宾语定指性决定的变位。一般模式是，定指宾语触发客观一致类型，见 (60)，不定指宾语要求主观类型，见 (61)。

#ex(60)[
  匈牙利语：#linebreak()
  #gl((
    ("Lát-om", "a", "madar-at."),
    ("see-PRS.1SG.DEF", "the", "bird-ACC"),
  ))#linebreak()
  “我看见那只鸟。”
]

#ex(61)[
  匈牙利语：#linebreak()
  #gl((
    ("Lát-ok", "egy", "madar-at."),
    ("see-PRS.1SG.INDF", "a", "bird-ACC"),
  ))#linebreak()
  “我看见一只鸟。”
]

此外，客观一致类型对宾语的人称特征敏感：在代词领域只有第三人称代词触发它，见 (62)，而第一和第二人称代词要求主观变位，见 (63)。Coppock & Wechsler (2010) 将这一点称为该语言中的第三人称限制。

#ex(62)[
  匈牙利语：#linebreak()
  #gl((
    ("Lát-ják", "őt/őket."),
    ("see-PRS.3PL.DEF", "it/them"),
  ))#linebreak()
  “他们看见它/它们。”
]

#ex(63)[
  匈牙利语：#linebreak()
  #gl((
    ("Lát-nak", "engem/téged/minket."),
    ("see-PRS.3PL.INDF", "me/you/us"),
  ))#linebreak()
  “他们看见我/你/我们。”
]

匈牙利语宾语一致系统的另一个属性是，它不对宾语的数值敏感。

Coppock & Wechsler (2010) 提出如下历时分析。在第一阶段，正如北奥斯佳克语和东奥斯佳克语的情况一样，发生了第三人称代词并入，见上面的 (57)。第二阶段也相同：pred ‘pro’ 被删去，话题性条件保留，见 (58)。这就是当今东奥斯佳克语的系统。在第三阶段，数约束被删去，但人称限制保留，见 (64)，并比较刻画北奥斯佳克语的 (59)。

#ex(64)[
  #gl((
    ([#box[$V_ "aff"$]], [$(arrow.t "obj") = arrow.b$]),
    ([], [#strike[$(arrow.b "pred") = "‘pro’"$]]),
    ([], [$(arrow.b σ "df") = "topic"$]),
    ([], [$(arrow.b "index pers") = 3$]),
    ([], [#strike[$(arrow.b "index num") = n$]]),
  ), gutter: 1.0em)#linebreak()
  #block(above: 0.25em, below: 0.15em, width: 100%, align(center)[其中 #box[$n in { "sg", "du", "pl" }$]])
]

最后，在第四阶段，话题性约束被重新分析为定指性约束，见 (65)。

#ex(65)[
  #gl((
    ([#box[$V_ "aff"$]], [$(arrow.t "obj") = arrow.b$]),
    ([], [#strike[$(arrow.b "pred") = "‘pro’"$]]),
    ([], [#box[#strike[$(arrow.b σ "df") = "topic"$]] #h(0.4em) #box[$(arrow.t "obj def") =_c +$]]),
    ([], [$(arrow.b "index pers") = 3$]),
    ([], [#strike[$(arrow.b "index num") = n$]]),
  ), gutter: 1.0em)#linebreak()
  #block(above: 0.25em, below: 0.15em, width: 100%, align(center)[其中 #box[$n in { "sg", "du", "pl" }$]])
]

Dalrymple & Nikolaeva (2011) 通过考察大量发生学和类型学上不同语言中有标记宾语与无标记宾语之间的句法、语义和信息结构差异，研究差别宾语标记（DOM）。就乌拉尔语而言，他们集中于萨莫耶德次语族中的苔原涅涅茨语，以及芬兰-乌戈尔次语族中的奥斯佳克语（汉特语）、沃古尔语（曼西语）和匈牙利语。#box[#footnote[关于爱沙尼亚语中体貌性的 DOM，见 §6.2 对 Tamm (2006) 的讨论。]]

Dalrymple & Nikolaeva (2011) 发展了一种关于信息结构及其在 LFG 架构中位置的形式理论。在这一理论中，信息结构与语义结构密切相关。这一进路的一个有利方面是，它可以通过在论元的语义结构中提供一个 df 特征值来简单规定论元的信息结构地位。

在苔原涅涅茨语中只有一个宾语功能：obj。第一和第二人称（代词）宾语不与动词一致，正如匈牙利语的情况一样，见上面的 (63)。第三人称宾语选择性地与动词一致。如果有一致，宾语具有 topic 话语功能；如果没有一致，则没有这样的功能与它关联。Dalrymple & Nikolaeva (2011) 以如下方式对此建模。

#ex(66)[
  与第三人称话题宾语的一致：#linebreak()
  #gl((
    ([$(arrow.t "obj pers") = 3$],),
    ([$((arrow.t "obj") σ "df") = "topic"$],),
  ), gutter: 0.0em)
]

这一规定编码了由第三人称宾语贡献的语义结构与信息结构中的 topic 角色相关联。

Dalrymple & Nikolaeva (2011) 还区分了一种具有两个宾语功能的语言类型：obj 和 objθ。他们声称奥斯佳克语属于这一类型，此外还有蒙古语、恰蒂诺语和印地语等。这些语言中的 objθ 功能仅对受事/题元论元可用。Dalrymple & Nikolaeva (2011) 作出如下经验概括。尽管奥斯佳克语有两个宾语功能，但它们不能在同一句中共同出现，因为该语言没有双宾语构式。对于像“给”这样的动词，有以下两种可能：要么目标要么题元必须具有 obl 功能。当目标具有与格斜格功能时，题元有两个宾语选项。如果它是话题性的，则具有带一致标记的 obj 功能；如果它不是话题性的，则具有不带一致标记的 objtheme 功能。

Dalrymple & Nikolaeva (2011) 以如下方式比较涅涅茨语类型和奥斯佳克语类型的 DOM。

#ex(67)[
  具有第三人称宾语的涅涅茨语单及物动词：#linebreak()
  #ctreebox(above: 0.2em, below: 0.2em, ctree(spread: 1.0, (
    [patient/theme],
    ([topic], ([OBJ], [agreement])),
    ([nontopic], ([OBJ], [no agreement]))
  )))
]

#ex(68)[
  具有受事/题元宾语的奥斯佳克语单及物动词：#linebreak()
  #ctreebox(above: 0.2em, below: 0.2em, ctree(spread: 1.0, (
    [patient/theme],
    ([topic], ([OBJ], [agreement])),
    ([nontopic], ([OBJtheme], [no agreement]))
  )))
]

Dalrymple & Nikolaeva (2011) 还指出，在芬兰-乌戈尔语的鄂毕-乌戈尔分支中，沃古尔语遵循与奥斯佳克语相同的 DOM 模式：宾语标记由信息结构驱动，即通过宾语一致实现话题化。作者们假设这也适用于原始鄂毕-乌戈尔语。鄂毕-乌戈尔语中对应一致的宾语没有已证实的语义限制。如上所示，宾语一致在匈牙利语中运作方式不同。第一和第二人称代词从不触发一致，正如苔原涅涅茨语的情况一样，见上文。第三人称宾语一致不受信息结构调节：它由定指性触发。只有定指第三人称宾语触发一致，无论其话语功能地位如何。

作者们提出，早期匈牙利语更接近奥斯佳克语和沃古尔语，而在现代匈牙利语中，定指标记是在语法化定指范畴发展以及语法冠词出现之后的一项创新。他们对此相关语言历史过程的构拟如下。他们假定，完全基于信息结构的鄂毕-乌戈尔语 DOM 系统是最古老的原型，并且或许可以假设它适用于原始东乌拉尔语，即萨莫耶德语和乌戈尔语从中发展出来的原始乌拉尔语方言。在更晚阶段，由于第三人称频繁与次话题性相关联，一致在萨莫耶德语和原始匈牙利语中缩减为第三人称话题宾语。相比之下，第一和第二人称代词在话题价值（topic-worthiness）量表中占据最高位置。Dalrymple & Nikolaeva (2011) 提出，萨莫耶德语语言（涅涅茨语、塞尔库普语和恩加纳桑语）和古匈牙利语将第一和第二人称代词很可能是主要话题而不太可能是次话题这一倾向语法化了。因此，它们不能对应主要宾语，因为在这些语言中主要宾语往往与次话题强烈关联。对第三人称宾语没有这种限制。匈牙利语和（可能）塞尔库普语代表下一个历史阶段，在这一阶段，对第三人称话题宾语的语法标记被扩展到非话题的定指宾语。据 Dalrymple & Nikolaeva (2011)，这一变化表明语法标记扩展到了具有话题价值特征的非话题宾语，同时失去了与信息结构的相关性。#box[#footnote[Dalrymple & Nikolaeva 作出如下脚注评论：“Coppock & Wechsler (2010) 最近提出了另一种解释，他们声称原始乌拉尔语中的宾语一致最初仅限于第三人称话题宾语。后来它在北奥斯佳克语和沃古尔语中扩展到所有话题宾语，而萨莫耶德语语言保留了原初状况。这一建议为将特征丢失分析为历史变化的机制提供了优雅的分析：北奥斯佳克语丢失了将话题一致限制于第三人称宾语的规定（即带一致动词的 (↑obj pers)=3 规定）。然而，这一发展的因果机制仍不清楚：它预设了标记向不太可能的语境扩展”（Dalrymple & Nikolaeva 2011: 201）。]]

#subsec[7.2　示证性]

Asudeh & Toivonen (2017) 提出了一种处理示证性的模块化 LFG 进路。示证性在相当多的语言中是一种充分确立的形态句法范畴，例如塔里亚纳语、切罗基语、夏延语、克丘亚语和图尤卡语。这些语言使用完全语法化的示证形态，编码说话者知识的来源和可靠性。其他语言，如英语，没有这种示证标记，它们使用替代手段来表达证据来源或对证据的确定程度（显然、我看见……等）。为了描述语法化示证性，他们使用以下 f-结构特征：[direct ±]、[visual ±]、[reported ±]，这些特征也表达要在粘合语义学中作为事件修饰语捕捉的语义内容。在像英语这样（具有非语法化示证性的）语言中，像 *sound* 和 *seem* 这样的谓词选择性地为理论的语义组件编码示证信息。作者们论证，LFG 的模块化架构特别适合捕捉跨语言语法化和非语法化示证表达方式之间的系统性相似和差异。

Szabó (2021) 指出，在乌拉尔语系中两种示证系统都能找到。例如，芬兰语支、萨米语支和莫尔多万语诸语言以及匈牙利语没有语法化示证性。相比之下，爱沙尼亚语、利沃尼亚语、马里语、科米语、乌德穆尔特语以及整个鄂毕-乌戈尔和萨莫耶德分支都使用语法化示证性。

Szabó (2021) 概述了一种关于乌德穆尔特语语法化示证性的 LFG 进路。她表明该语言有两种过去时范式，第二过去时用于除其他形态句法方面之外表达信息来源。因此，这一动词形式具有多重歧义。Szabó (2021: 82) 通过提出第二过去时为句子的 f-结构贡献以下属性—值对来刻画这一点。#box[#footnote[其中 res = 结果性，pfv = 完整体，hear = 传闻，folk = 民间传说，mir = 意外性（mirative），infer = 推论，non-v = 非自愿。]]

#ex(69)[
  #fs(("source", "res ∨ pfv ∨ hear ∨ folk ∨ mir ∨ infer ∨ non-v"))
]

如 (69) 所示，在这一领域中 f-结构对 source 具有所有这些析取值而呈现多重歧义，假定基本上由语境来消歧。

Tamm (2008) 表明，在爱沙尼亚语中部分格标记要么具有认识情态用法，要么具有体貌用法。在前者中，它编码不完整证据（参看语法化示证标记）；在后者中，它把事件呈现为不完整。缺少部分格标记分别表示完整证据和完整事件。在该语言中动词和宾语论元都可以带部分格标记。Tamm 为宾语上的体貌部分格标记提出 (70) 中的词汇形式，并分别为动词上的非人称和人称示证标记提出 (71) 和 (72) 中的词汇形式。

#ex(70)[
  #gl((
    ([$(arrow.t "case") = "partitive"$],),
    ([$(("obj" arrow.t) "event") != "complete"$],),
  ), gutter: 0.0em)
]

#ex(71)[
  #gl((
    ([$[-"ta-vat"]$],),
    ([$(arrow.t "form") = "partitive evidential"$],),
    ([$(arrow.t "mode of communication") = "indirect"$],),
    ([$(arrow.t "evidence") != "complete"$],),
    ([$(arrow.t "voice") = "impersonal"$],),
  ), gutter: 0.0em)
]

#ex(72)[
  #gl((
    ([$[-"va-t"]$],),
    ([$(arrow.t "form") = "partitive evidential"$],),
    ([$(arrow.t "mode of communication") = "indirect"$],),
    ([$(arrow.t "evidence") != "complete"$],),
    ([$(arrow.t "voice") = "personal"$],),
  ), gutter: 0.0em)
]

Tamm 概述了一种与 f-结构表征相关联的、基于话语表征理论的语义描述。

关于示证性的进一步讨论和分析，见 Szabó (2017) 关于乌德穆尔特语，以及 Tamm (2004c, 2012a) 关于爱沙尼亚语。关于部分格，也见 Tamm (2012b)。

#sec[8　匈牙利语名词短语现象]

#subsec[8.1　c-结构问题]

如下文所示，在 LFG 进路中，匈牙利语名词短语被分析为 NP 或 DP。鉴于标准 LFG 的功能范畴清单包含 D（除 I 和 C 之外），两种观点在这一框架中都是完全合法的。#box[#footnote[在 LFG 中发现对同一构式类型的替代范畴分析并不罕见。例如，Bresnan (2001) 把不含助动词的英语限定句（如 *Mary opened the door*）处理为 S 范畴，而 Dalrymple (2001) 采用 IP 进路。]]该语言领属名词短语的一个关键属性是，领有者可以用主格或与格表达，而两个变体占据不同的句法位置。尽管如此，在任何单个领属名词短语中只能出现其中一个，即它们呈互补分布，这与英语中 ’s 领有者和 of 领有者可以共现相对。

Chisarik & Payne (2003: 189) 使用 NP 进路来表征匈牙利语和英语名词短语，他们为 (73) 和 (75)#box[#footnote[注意匈牙利语领属名词短语属于中心语标记类型。]]假定的结构分别见 (74) 和 (76)。

#ex(73)[
  匈牙利语：#linebreak()
  #gl((
    ("a", "király-nak", "a", "lány-a"),
    ("the", "king-DAT", "the", "daughter-POSS.3SG"),
  ))#linebreak()
  “国王的女儿”
]

#ex(74)[
  #ctreebox(above: 0.2em, below: 0.2em, ctree(spread: 0.9, (
    [NP],
    ([NP], ([D], [a]), ([N], [királynak])),
    ([NP], ([D], [a]), ([N], [lánya]))
  )))
]

#ex(75)[
  匈牙利语：#linebreak()
  #gl((
    ("a", "király", "lány-a"),
    ("the", "king.NOM", "daughter-POSS.3SG"),
  ))#linebreak()
  “国王的女儿”
]

#ex(76)[
  #ctreebox(above: 0.2em, below: 0.2em, ctree(spread: 0.9, (
    [NP],
    ([NP], ([D], [a]), ([N], [király])),
    ([N], [lánya])
  )))
]

他们为这些表征提供如下理由。一方面，与格领有者见 (74)，可以充当并列 NP 的前限定词，如他们在 (77) 中的例子所示。

#ex(77)[
  匈牙利语：#linebreak()
  #gl((
    ("a", "király-nak", "[NP [ a", "fi-a", "]", "és", "[ a", "lány-a", "]]"),
    ("the", "king-DAT", "", "son-POSS.3SG", "", "and", "", "daughter-POSS.3SG", ""),
  ))#linebreak()
  “国王的儿子和女儿”
]

另一方面，主格领有者与定冠词呈互补分布，就像英语中的 ’s 领有者一样。

关于这一进路可以作如下评论。第一，并列事实也可以在 DP 分析中捕捉，其中与格领有者位于 Spec,DP，而 Chisarik 和 Payne 的 NP 是一个 D′，其中定冠词是 D 中心语，另一个成分是 NP 的（中心语）。#box[#footnote[见下文 (80) 中 Laczkó (1995) 的 DP 结构。]]第二，假定一个词级功能范畴（D）与一个短语范畴（NP）呈互补分布，需要一些论证。#box[#footnote[另一个较小的复杂情况似乎是，功能范畴 D 以一种不寻常的方式使用：它并不充当中心语并投射一个 DP。]]第三，在代词性主格领有者的情况下，与定冠词没有互补分布；而且它们必须共现，比较 (78) 和 (79)。#box[#footnote[(78) 展示了这种构式类型在标准匈牙利语中的语法性属性。然而，Szabolcsi (1994) 记录了一种方言变体，其中甚至这种非代词性主格领有者构式也遵循 (79) 所示的模式。]]

#ex(78)[
  匈牙利语：#linebreak()
  #gl((
    ("(*a)", "János", "lány-a"),
    ("the", "John.NOM", "daughter-POSS.3SG"),
  ))#linebreak()
  “约翰的女儿”
]

#ex(79)[
  匈牙利语：#linebreak()
  #gl((
    ("*(az)", "ő", "lány-a"),
    ("the", "he.NOM", "daughter-POSS.3SG"),
  ))#linebreak()
  “他的女儿”
]

受 Szabolcsi (1994) 开创性 GB 分析的启发，Laczkó 在 Laczkó (1995) 及所有后续工作中采用 DP 进路。#box[#footnote[没有采用理论特有的细节，例如像 Szabolcsi (1994) 的 GB 分析那样将主格领有者从 Spec,NP 移到 Spec,DP 并在那里获得与格。]]他对 (73) 和 (75) 的结构表征的要点分别如 (80) 和 (81) 所示。

#ex(80)[
  #ctreebox(above: 0.2em, below: 0.2em, ctree(spread: 0.9, (
    [DP],
    ([DP], ([D′], ([D], [a]), ([NP], ([N], [királynak])))),
    ([D′], ([D], [a]), ([NP], ([N], [lánya])))
  )))
]

#ex(81)[
  #ctreebox(above: 0.2em, below: 0.2em, ctree(spread: 0.9, (
    [DP],
    ([NP],
      ([DP], ([D′], ([D], [a]), ([NP], ([N], [király])))),
      ([N′], ([N], [lánya])))
  )))
]

这一进路避免了与 Chisarik & Payne (2003) 的 NP 分析相关的复杂情况。

#subsec[8.2　事件名词化]

#subsubsec[8.2.1　论元结构继承]

遵循 Grimshaw (1990) 和 Szabolcsi (1994) 等，Laczkó 在 Laczkó (1995) 及所有相关后续工作中假定：由 -ás/-és 后缀（以下称 ás 后缀）派生的复杂事件名词（cen）继承输入动词的论元结构，与简单事件名词（sen）和结果名词（res）相对。匈牙利语 cen 最重要的属性如下；也见 Laczkó (2000b, 2003, 2009a)。

当一个 ás 名词既有简单形式又有包含完成化前动词的复杂形式时，后者总是 cen，而前者常常有歧义：cen 对 sen 和/或 res。比较 (82) 中的例子。

#ex(82)[
  匈牙利语：#linebreak()
  #gl((
    ("a.", "Anna", "vizsgáztat-ás-a"),
    ("", "Anne.NOM", "examine-ás-POSS.3SG"),
  ))#linebreak()
  “安娜的考试”#linebreak()
  cen：安娜 = 受事#linebreak()
  sen：安娜 = 考官或被试#linebreak()
  #gl((
    ("b.", "Anna", "le-vizsgáztat-ás-a", "(a", "professzor", "által)"),
    ("", "Anne.NOM", "pfv-examine-ás-POSS.3SG", "the", "professor", "by"),
  ))#linebreak()
  “（教授）对安娜的考试”#linebreak()
  cen：安娜 = 受事#linebreak()
  #gl((
    ("c.", "Anna", "vizsgá-ja"),
    ("", "Anne.NOM", "exam-POSS.3SG"),
  ))#linebreak()
  “安娜的考试”#linebreak()
  sen：安娜 = 考官或被试
]

(82a) 包含一个没有完成化前动词的派生名词，它可以作为带论元结构的 cen 或作为不带论元结构（只有词汇概念结构）的 sen 使用。在前一种用法中，安娜被解释为名词谓语的受事论元；在后一种用法中，她被解释为考试情境中的参与者，无论是考官还是被试。相比之下，在 (82b) 中派生名词包含完成化前动词，它只能被分析为带强制论元结构的 cen，并且安娜必须被解释为受事论元。在 (82c) 中中心语是非派生名词，它只能是 sen。

派生名词谓语的论元表达与输入动词的情况一样是强制性的。

#ex(83)[
  匈牙利语：#linebreak()
  #gl((
    ("A", "vizsgáztat-ás", "két", "órá-ig", "tart-ott."),
    ("the", "examine-ás-POSS.3SG", "two", "hour-for", "last-PST.3SG"),
  ))#linebreak()
  “考试持续了两个小时。”（sen）
]

#ex(84)[
  匈牙利语：#linebreak()
  #gl((
    ("*A", "le-vizsgáztat-ás", "két", "órá-ig", "tart-ott."),
    ("the", "pfv-examine-ás-POSS.3SG", "two", "hour-for", "last-PST.3SG"),
  ))#linebreak()
  “考试持续了两个小时。”（cen）
]

如 (83) 所示，当没有补足语出现时，一个本来有歧义（cen/sen）的名词必须被解释为 sen。(84) 表明，“只能是 cen”的名词不能在没有其强制内部论元的情况下出现。外部论元可以选择性地被抑制，见上面的 (82b)。

cen 不能复数化，见 (85)。

#ex(85)[
  匈牙利语：#linebreak()
  #gl((
    ("*Anna", "le-vizsgáztat-ás-a-i"),
    ("Anne.NOM", "pfv-examine-ás-POSS.3SG-PL"),
  ))#linebreak()
  “*安娜的那些考试*”（cen）
]

当以派生名词为中心语的 DP 中的附加语由后置词短语表达时，这个 PP 必须被“形容词化”：要么通过将其与一个形式成分即系词的现在分词形式之一 *való*“存在/处于”结合（标注为 való），要么通过将形容词化后缀 -i（标注为 aff）附着到后置词上。在这种情况下，való 版本只与本来有歧义的名词谓语的 cen 解读兼容，而 -i 变体保留歧义，比较 (86a) 和 (86b)。这就是 Szabolcsi (1994) 著名的、用于在匈牙利语中无歧义地识别 cen 的 való 测试。#box[#footnote[也见 Laczkó & Rákosi (2007)。]]

#ex(86)[
  匈牙利语：#linebreak()
  #gl((
    ("a.", "az", "ebéd", "után", "való", "beszélget-és"),
    ("", "the", "lunch", "after", "való", "converse-ás"),
  ))#linebreak()
  “午餐后的交谈”（cen）#linebreak()
  #gl((
    ("b.", "az", "ebéd", "után-i", "beszélget-és"),
    ("", "the", "lunch", "after-AFF", "converse-ás"),
  ))#linebreak()
  “午餐后的交谈”（cen）#linebreak()
  “午餐后的对话”（sen）
]

在若干关于匈牙利语的 LFG 进路中，cen 的核心论元可以接受多种 [−r] 语法功能，见 §8.2.2。非核心论元典型地由带格 DP 和后置词短语表达，并映射到 obl 功能。附加语也可以由带格 DP 和 PP 表达。此外，它们可以由 AP 实现，尤其是当输入动词会为同类修饰采用 AdvP 时，例如 *váratlan-ul*“意外地”（Adv）对 *váratlan*“意外的”（A）。关于 cen 构式中实现 obl 和附加语功能的主要（结构和范畴）方式以及 LFG 分析的经验概括，见 Laczkó (1995, 2003)。

上面呈现的匈牙利语事件名词化现象对生成语法一般理论以及特别是 LFG 中的理论建设具有相关性，原因如下。Grimshaw (1990) 有影响力的、实质区分 cen 与 sen 和 res 的提议基于英语数据，主要是 -tion 名词化。然而在该语言中，这些派生名词真正有歧义，因此往往难以用 Grimshaw 的诊断（例如（非）复数化）来明确区分 cen 和 sen 用法。由于这一事实，Grimshaw 的理论受到了来自各种理论视角的批评，见 Laczkó (2000b) 及其中参考文献。相比之下，在匈牙利语中有清晰的形态和句法指标，这些诊断可以可靠且无歧义地应用。这种情况促使一些 LFG 实践者彻底研究事件名词化，并且除其他事项外，发展了这一领域中论元实现的各种 LMT 分析，见 §8.2.2。

#subsubsec[8.2.2　功能问题]

已经提出了多种关于以 cen 为中心语的匈牙利语 DP 中语法功能的清单以及随之而来的多种 LMT 分析，见表 6。#box[#footnote[Charters (2014) 提出匈牙利语领属 DP 中一个新的 df：anchor。]]

#tableblock(6, [匈牙利语 DP 中的语法功能], table(
  columns: (auto, auto, auto, auto),
  stroke: none,
  inset: 4pt,
  align: (left + horizon, center + horizon, center + horizon, center + horizon),
  table.header(
    [], th([Laczkó (1995)]), th([Chisarik & Payne (2003)]), th([Laczkó (2004)]),
  ),
  tc[DP_DAT], tc[poss], tc[subj], tc[subj/poss],
  tc[DP_NOM], tc[poss], tc[ncomp], tc[subj/poss],
  tc[DP_OBL/PP], tc[obl], tc[obl], tc[obl],
))

Laczkó (1995) 使用名词短语中标准采用的语法功能（poss 和 obl）。假定 poss 是语义上不受限制的功能，他发展了一种 LMT 进路，其中有一个 poss 条件，它是动词领域 subj 条件在名词领域的对应物。subj 条件要求每个（动词）述谓都必须有一个主语，例如见 Bresnan (1990)。Laczkó (1995: 85) 的 poss 条件陈述为：“每个事件名词述谓都必须有一个领有者”。

在关于匈牙利语名词短语的生成语法文献中相当例外的是，Chisarik & Payne (2003) 假定两个领有者成分承载不同的语法功能，二者都被视为语义上不受限制。与格在名词领域实现 subj 功能，而主格表达一个新的、DP 特有的功能：ncomp。subj 被认为与话语相关，而 ncomp 则不是。

Laczkó (2004) 假定与格领有者和主格领有者都可以显性实现 subj 或 poss 语法功能，二者都被视为语义上不受限制。此外，subj 论元也可以由一个 LFG 风格的 pro 表达。鉴于这些语法功能的性质和分布，Laczkó 的 LMT 分析可以采用动词领域的 subj 条件。此外，他的进路可以用标准 LFG 机制形式化地处理匈牙利语领属 DP 中的（照应）控制，即使在由及物动词派生的 cen 的情况下也是如此，而 Laczkó (1995) 的系统无法做到这一点。考虑以下例子。

#ex(87)[
  匈牙利语：#linebreak()
  #gl((
    ("a.", "Péter", "elkezdte", "a", "kiabál-ás-t."),
    ("", "Peter.NOM", "started", "the", "shout-ás-ACC"),
  ))#linebreak()
  “彼得开始喊叫。”#linebreak()
  #gl((
    ("b.", "Péter", "elkezdte", "a", "dal", "énekl-és-é-t."),
    ("", "Peter.NOM", "started", "the", "song.NOM", "sing-ás-POSS.3SG-ACC"),
  ))#linebreak()
  “彼得开始唱那首歌。”
]

在 Laczkó (1995) 的系统中，(87a) 中 DP 的 f-结构包含一个 poss pro，它受主句主语照应控制；而在 (87b) 中，*dal*“那首歌”具有 poss 功能，并且（在施事控制对象没有其他可用语法功能的情况下）Laczkó 被迫假定控制发生在另一个维度。相比之下，在 Laczkó (2004) 的进路中，两种情况都有一个受控的 pro subj，而在 (87b) 中 *dal*“那首歌”具有 poss 功能。Laczkó (2004) 的 subj & poss 理论从 Laczkó & Rákosi (2019) 获得进一步的独立支持，他们论证这一语法功能清单对于充分用 LFG 处理匈牙利语 DP 中某些约束事实是必要的。Laczkó (2008b, 2009b) 回应 Kenesei (2005)，提出 t 分词构式和 cen 构式都应采用双重 pro & 抑制分析，以充分处理约束和控制现象。

#subsec[8.3　领属]

#subsubsec[8.3.1　芬兰语]

Toivonen (2000) 发展了对芬兰语领属名词短语形态句法的分析。该语言在第一和第二人称领有者的情况下有广泛证实的 poss pro-drop，见 (88) 中的 1sg 例子，Toivonen 对代词和领属后缀（标注为 poss）的词汇表征分别见 (89) 和 (90)。

#ex(88)[
  芬兰语：#linebreak()
  #gl((
    ("Pekka", "näkee", "(minun)", "ystävä-ni."),
    ("Pekka", "sees", "my", "friend-POSS.1SG"),
  ))#linebreak()
  “佩卡看见我的朋友。”
]

#ex(89)[
  #grid(columns: (auto, auto), column-gutter: 0.8em, align: (left + top, left + top),
    [*minun*:], fs(("poss", fs(("pred", "‘pro’"), ("pers", "1"), ("num", "sg")))))
]

#ex(90)[
  #grid(columns: (auto, auto), column-gutter: 0.8em, align: (left + top, left + top),
    [*-ni*:], fs(("poss", fs(("(pred ‘pro’)", ""), ("pers", "1"), ("num", "sg")))))
]

在第三人称中，当领属后缀提供 pred 特征时（即在 pro-drop 的情况下），领属代词与领属后缀之间存在有趣的分裂。领属代词不能被主句主语约束，而 poss-pro 必须被约束，比较 (91) 和 (92)。

#ex(91)[
  芬兰语：#linebreak()
  #gl((
    ("Pekka", "näkee", "hänen", "ystävä-nsä."),
    ("Pekka", "sees", "his/her", "friend-POSS.3SG"),
  ))#linebreak()
  “佩卡看见他/她#sub[i] 或 #sub[j] 的朋友。”
]

#ex(92)[
  芬兰语：#linebreak()
  #gl((
    ("Pekka", "näkee", "ystävä-nsä."),
    ("Pekka", "sees", "friend-POSS.3SG"),
  ))#linebreak()
  “佩卡看见他/她#sub[i]（非 #sub[j]）的朋友。”
]

此外，3sg.poss 后缀不能与非人类领有者一致：

#ex(93)[
  芬兰语：#linebreak()
  #gl((
    ("sen", "ruokaa(*-nsa)"),
    ("its", "food-POSS.3SG"),
  ))#linebreak()
  “它的食物”
]

Toivonen 通过以下词汇形式捕捉这些事实。#box[#footnote[sb 表示强制受主语约束。]]

#ex(94)[
  #grid(columns: (auto, auto), column-gutter: 0.8em, align: (left + top, left + top),
    [*hänen*:], fs(("poss", fs(("pred", "‘pro’"), ("pers", "3"), ("gend", "hum"), ("num", "sg"), ("sb", "−")))))
]

#ex(95)[
  #grid(columns: (auto, auto), column-gutter: 0.8em, align: (left + top, left + top),
    [代词 *-nsA*:], fs(("poss", fs(("pred", "‘pro’"), ("pers", "3"), ("sb", "+")))))
]

#ex(96)[
  #grid(columns: (auto, auto), column-gutter: 0.8em, align: (left + top, left + top),
    [一致 *-nsA*:], fs(("poss", fs(("pers", "3"))), ("gend", "=c hum")))
]

Toivonen 还比较了爱沙尼亚语和北萨米语中相应的领属名词短语构式。Toivonen (2001) 为她在 Toivonen (2000) 中的分析提供了历史语境，她还讨论了芬兰语中关于这些现象的方言变异。她的提议涉及 pred ‘pro’ 之外特征的侵蚀，这使其与 §7.1.2 中 Coppock & Wechsler (2010) 对奥斯佳克语和匈牙利语的分析非常相似。

#subsubsec[8.3.2　匈牙利语]

Laczkó (2001) 按照项目与配列（Item and Arrangement）形态学的精神，发展了对匈牙利语领属 DP 中屈折现象的 LFG 进路。#box[#footnote[相比之下，Laczkó (2018) 提出了词与范式（Word and Paradigm）进路，论证它具有相当大的实现优势。]]考虑以下例子。

#ex(97)[
  匈牙利语：#linebreak()
  #gl((
    ("a.", "a", "toll-a-i-nk"),
    ("", "the", "pen-POSS-PL-1PL"),
  ))#linebreak()
  “我们的笔”#linebreak()
  #gl((
    ("b.", "a", "toll-a-i"),
    ("", "the", "pen-POSS-PL.3SG"),
  ))#linebreak()
  “她的笔（复数）”#linebreak()
  #gl((
    ("c.", "a", "toll-a"),
    ("", "the", "pen-POSS.3SG"),
  ))#linebreak()
  “她的笔”#linebreak()
  #gl((
    ("d.", "a", "hajó-i"),
    ("", "the", "ship-POSS.PL.3SG"),
  ))#linebreak()
  “她的船（复数）”
]

Laczkó 在 -a 和 -i 的词汇形式中设定以下功能标注集，要点是同一个形态形式（形素）可以根据与它组合的其他形素编码更少或更多的特征，见 (98) 中的可选特征。

#ex(98)[
  #gl((
    ("a.", [*-a*], [#box[$(arrow.t "poss")$]], "[97a, 97b]"),
    ("", "", [#box[$(arrow.t "poss pers") = 3$]], "[97]"),
    ("", "", [#box[$(arrow.t "poss num") = "sg"$]], ""),
    ("", "", [#box[$((arrow.t "poss pred") = "‘pro’")$]], ""),
  ), gutter: 1.2em)#v(0.25em)
  #gl((
    ("b.", [*-i*], [#box[$(arrow.t "poss")$]], "[97a]"),
    ("", "", [#box[$(arrow.t "num")$]], ""),
    ("", "", [#box[$(arrow.t "poss pers") = 3$]], "[97b, 97d]"),
    ("", "", [#box[$(arrow.t "poss num") = "sg"$]], ""),
    ("", "", [#box[$((arrow.t "poss pred") = "‘pro’")$]], ""),
  ), gutter: 1.2em)
]

#sec[9　进一步阅读]

受篇幅限制，我们未能讨论芬兰-乌戈尔语中的更多现象及其分析。下面提供更多推荐给有兴趣读者的著作的文献信息。

关于匈牙利语中的谓词—论元关系，见 Komlósy (1992, 1994) 和 Rákosi (2008)。关于匈牙利语中的使役式，见 Komlósy (2000)。关于芬兰语和爱沙尼亚语中的论元实现交替，见 Ackerman & Moore (1999)，关于匈牙利语，见 Ackerman (1992) 和 Laczkó (2013b)。关于乌拉尔语变位类别以及动词对论元结构施加限制，见 Abondolo (1998)、Nikolaeva (2014) 和 Tamm & Vainikka (forthcoming)。关于匈牙利语中论元与（题元）附加语问题，见 Rákosi (2003, 2006a,b, 2012)。关于爱沙尼亚语完整体小品词的语法化，见 Tamm (2004b)。关于爱沙尼亚语中的标量动词类别、体以及部分格和总格的指派，见 Tamm (2012c)。关于芬兰语诸语言动词领域中形态格的语用学，见 Tamm (2011b)。关于爱沙尼亚语中运动动词的宾语和状语格标记，见 Tamm (2007b)。关于爱沙尼亚语中的格与体貌性，见 Tamm (2008, 2012b)。关于爱沙尼亚语中的提升和等同删略构式，见 Tamm (2004c, 2008)。关于匈牙利语 wh-疑问的多种分析，见 Mycock (2004, 2006, 2010, 2013)、Gazdik (2010) 和 Laczkó (2014b, 2021)。关于芬兰-乌戈尔语对 LFG 中 comp 之争的两项贡献，#box[#footnote[例如，关于支持 comp 的见 Dalrymple & Lødrup (2000) 和 Lødrup (2012)，反对 comp 的见 Alsina 等（2005）和 Patejuk & Przepiórkowski (2016)，以及这些论文中的参考文献。]]见 Belyaev 等（2017）基于莫克沙莫尔多万语现象支持 comp，以及 Szűcs (2018a) 基于匈牙利语事实反对 comp。关于匈牙利语中的“算子提升”，见 Coppock (2003) 和 Szűcs (2013, 2014, 2018b)。关于匈牙利语中照应语的约束和控制关系，见 Rákosi (2009, 2010)、Laczkó & Rákosi (2019)、Szűcs (2019) 和 Laczkó 等（2020）。关于乌拉尔语语言中的反身性和约束，见 Volkova (2014, forthcoming)。关于匈牙利语中的分词构式，见 Komlósy (1992, 1994) 和 Laczkó (1995, 2000a, 2005)。关于匈牙利语中派生关系和内在关系名词，见 Laczkó (2008a, 2009b)。关于匈牙利语中的省略名词短语，见 Laczkó (2007)。关于匈牙利语领属 DP 中（不）定指性和（类型学）变异的建模，见 Laczkó (2017)。关于北奥斯佳克语领属名词短语中一个特殊的人称和数标记系统，见 Ackerman & Nikolaeva (1997)。关于芬兰语名词短语中的自然并列和偶然并列，见 King & Dalrymple (2004) 和 Dalrymple & Nikolaeva (2006)。关于匈牙利语一个短语性形容词派生前缀的词汇分析，见 Laczkó (1997)。关于匈牙利语部分格 DP 的提取，见 Chisarik (2002)。

#sec[10　结论]

在本章中，我们讨论了芬兰-乌戈尔语中多种（形态）句法现象的一些显著且有时相互竞争的 LFG 分析，一方面偶尔一瞥替代性生成语法进路，另一方面一瞥属于乌拉尔语系另一大分支萨莫耶德语语言的一些相关现象。我们处理了小句 c-结构表征问题、动词修饰语、焦点成分、否定、系词结构、论元实现、主谓一致、差别宾语标记、示证性，以及与事件名词化相关的一组名词短语现象。

基于各节末尾的阶段性结论，我们可以在本章末尾作出以下总体结论性评论。一方面，LFG 为对有原则地分析此处讨论的所有芬兰-乌戈尔语中的全部现象提供了适当且足够灵活的形式装置。这些现象的范围相当广泛且多样，见上文，其中包含若干对生成语法整体构成严峻挑战的情况，例如复合谓语、否定、系词结构、话语功能、一致和事件名词化的处理。另一方面，对其中一些现象的分析也可以促进 LFG 内部的理论建设，例如，见涉及 pvc 的复合谓语和句子否定的 LFG 处理之间的选择。

#sec[致谢]

本章工作得到匈牙利归正会卡罗利·加斯帕尔大学人文与社会科学学院研究资助（语言学理论与实验研究，注册号 20736B800）的支持。我们感谢三位匿名审稿人，他们在稍后阶段表明自己是 Anne Tamm、Ida Toivonen 和 Péter Szűcs。所有审稿人的意见都极大地帮助改进了本章的内容和呈现。我们特别感谢 Anne Tamm，她慷慨地提供给我们大量关于若干乌拉尔语语言中与本章讨论的 LFG 分析现象可比的现象的信息，并让我们注意到许多额外的相关乌拉尔语著作。一如既往，所有剩余错误由我们独自负责。

#sec[缩写]

除莱比锡标注惯例（Leipzig Glossing Conventions）中的缩写外，本章还使用以下缩写。

#gl((
  ([ade], [adessive case（标记）]),
  ([ära], [爱沙尼亚语小品词]),
  ([ás], [匈牙利语事件名词化后缀]),
  ([ine], [inessive case（内格）]),
  ([par], [partitive case（部分格）]),
  ([tot], [total case（总格）]),
  ([való], [匈牙利语形容词化分词]),
  ([vm], [verbal modifier（动词修饰语）]),
), size: 9.0pt, gutter: 1.4em)

#refhead()

#refitem[Abondolo, Daniel (ed.). 1998. The Uralic languages (Routledge Language Family Descriptions). London/New York: Routledge.]
#refitem[Ackerman, Farrell. 1987. Miscreant morphemes: Phrasal predicates in Ugric. Berkeley: University of California, Berkeley. (Doctoral dissertation).]
#refitem[Ackerman, Farrell. 1990. The morphological blocking principle and oblique pronominal incorporation in Hungarian. In Katarzyna Dziwirek, Patrick M. Farrell & Errapel Mejías-Bikandi (eds.), Grammatical relations: A cross-theoretical perspective, 1–19. Stanford: CSLI Publications.]
#refitem[Ackerman, Farrell. 1992. Complex predicates and morpholexical relatedness: Locative alternation in Hungarian. In Ivan A. Sag & Anna Szabolcsi (eds.), Lexical matters (CSLI Lecture Notes), 55–83. Stanford: CSLI Publications.]
#refitem[Ackerman, Farrell. 2003. Lexeme derivation and multiword predicates in Hungarian. Acta Linguistica Hungarica 50. 7–32. DOI: 10.1556/aling.50.2003.1-2.2.]
#refitem[Ackerman, Farrell & Philip Lesourd. 1997. Toward a lexical representation of phrasal predicates. In Alex Alsina, Joan Bresnan & Peter Sells (eds.), Complex predicates, 67–106. Stanford: CSLI Publications.]
#refitem[Ackerman, Farrell & John Moore. 1999. Telic entity as a proto-property of lexical predicates. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’99 conference. Stanford: CSLI Publications.]
#refitem[Ackerman, Farrell & Irina Nikolaeva. 1997. Identity in form, difference in function: The person/number paradigm in W. Armenian and N. Ostyak. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’97 conference. Stanford: CSLI Publications.]
#refitem[Ackerman, Farrell, Gregory T. Stump & Gert Webelhuth. 2011. Lexicalism, periphrasis, and implicative morphology. In Robert D. Borsley & Kersti Börjars (eds.), Non-transformational syntax: Formal and explicit models of grammar, 325–358. Oxford: Wiley-Blackwell. DOI: 10.1002/9781444395037.ch9.]
#refitem[Alsina, Alex. 1992. On the argument structure of causatives. Linguistic Inquiry 23. 517–555.]
#refitem[Alsina, Alex. 1997. Causatives in Bantu and Romance. In Alex Alsina, Joan Bresnan & Peter Sells (eds.), Complex predicates, 203–246. Stanford: CSLI Publications.]
#refitem[Alsina, Alex, Joan Bresnan & Peter Sells (eds.). 1997. Complex predicates. Stanford: CSLI Publications.]
#refitem[Alsina, Alex, K. P. Mohanan & Tara Mohanan. 2005. How to get rid of the comp. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’05 conference, 21–41. Stanford: CSLI Publications.]
#refitem[Andrews, Avery D. 1990. Unification and morphological blocking. Natural Language & Linguistic Theory 8(4). 507–557. DOI: 10.1007/bf00133692.]
#refitem[Asudeh, Ash & Ida Toivonen. 2017. A modular approach to evidentiality. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’17 conference, 45–65. Stanford: CSLI Publications.]
#refitem[Asztalos, Erika. 2020. Focus in Udmurt: Positions, contrastivity, and exhaustivity. Finno-Ugric Languages and Linguistics 9. 14–57.]
#refitem[Attia, Mohammed. 2008. A unified analysis of copula constructions in LFG. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’08 conference, 89–108. Stanford: CSLI Publications.]
#refitem[Belyaev, Oleg, Anastasia Kozhemyakina & Natalia Serdobolskaya. 2017. In defense of comp: Complementation in Moksha Mordvin. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’17 conference, 83–103. Stanford: CSLI Publications.]
#refitem[Börjars, Kersti, Erika Chisarik & John Payne. 1999. On the justification for functional categories in LFG. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’99 conference. Stanford: CSLI Publications.]
#refitem[Brattico, Pauli. 2019. Word order in Finnish: Nonconfigurationality, movement or adjunction? Finno-Ugric Languages and Linguistics 8(2). 2–26.]
#refitem[Bresnan, Joan. 1982. The passive in lexical theory. In Joan Bresnan (ed.), The mental representation of grammatical relations, 3–86. Cambridge, MA: The MIT Press.]
#refitem[Bresnan, Joan. 1990. Monotonicity and the theory of relation-changes in LFG. Language Research 26(4). 637–652.]
#refitem[Bresnan, Joan. 2001. Lexical-Functional Syntax. Oxford: Blackwell.]
#refitem[Bresnan, Joan & Sam A. Mchombo. 1987. Topic, pronoun, and agreement in Chicheŵa. Language 63(4). 741–782. DOI: 10.2307/415717.]
#refitem[Brody, Michael. 1990. Remarks on the order of elements in the Hungarian focus field. In István Kenesei (ed.), Approaches to Hungarian, volume 3: Structures and arguments, 95–122. Szeged: JATE.]
#refitem[Butt, Miriam. 2003. The light verb jungle. In Conor Quinn, Claire Bowern & Gülşat Aygen (eds.), Papers from the Harvard/Dudley House light verb workshop (Harvard Working Papers in Linguistics 9), 1–49.]
#refitem[Butt, Miriam & Tracy Holloway King. 2004. The status of case. In Veneeta Dayal & Anoop Mahajan (eds.), Clause structure in South Asian languages. Berlin: Springer Verlag. DOI: 10.1007/978-1-4020-2719-2.]
#refitem[Butt, Miriam, Tracy Holloway King, María-Eugenia Niño & Frédérique Segond. 1999. A grammar writer’s cookbook. Stanford: CSLI Publications.]
#refitem[Charters, Helen. 2014. Anchor: A df in DP. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’14 conference, 200–220. Stanford: CSLI Publications.]
#refitem[Chisarik, Erika. 2002. Partitive noun phrases in Hungarian. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’02 conference, 96–115. Stanford: CSLI Publications.]
#refitem[Chisarik, Erika & John R. Payne. 2003. Modelling possessor constructions in LFG: English and Hungarian. In Miriam Butt & Tracy Holloway King (eds.), Nominals: Inside and out, 181–199. Stanford: CSLI Publications.]
#refitem[Coppock, Elizabeth. 2003. Sometimes it’s hard to be coherent. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’03 conference, 126–143. Stanford: CSLI Publications.]
#refitem[Coppock, Elizabeth & Stephen Wechsler. 2010. Less-travelled paths from pronoun to agreement: The case of the Uralic objective conjugations. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’10 conference, 165–185. Stanford: CSLI Publications.]
#refitem[Coppock, Elizabeth & Stephen Wechsler. 2012. The objective conjugation in Hungarian: Agreement without phi-features. Natural Language & Linguistic Theory 30(30). 699–740. DOI: 10.1007/s11049-012-9165-5.]
#refitem[Dalrymple, Mary. 2001. Lexical Functional Grammar (Syntax and Semantics 34). New York: Academic Press. DOI: 10.1163/9781849500104.]
#refitem[Dalrymple, Mary, Helge Dyvik & Tracy Holloway King. 2004. Copular complements: Closed or open? In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’04 conference, 188–198. Stanford: CSLI Publications. http://csli-publications.stanford.edu/LFG/9/pdfs/lfg04ddk.pdf.]
#refitem[Dalrymple, Mary & Helge Lødrup. 2000. The grammatical functions of complement clauses. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’00 conference, 104–121. Stanford: CSLI Publications.]
#refitem[Dalrymple, Mary & Irina Nikolaeva. 2006. Syntax of natural and accidental coordination: Evidence from agreement. Language 82(4). 824–849. DOI: 10.1353/lan.2006.0189.]
#refitem[Dalrymple, Mary & Irina Nikolaeva. 2011. Objects and information structure (Cambridge Studies in Linguistics). Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511993473.]
#refitem[de Groot, Casper. 2017. Uralic essive and the expression of impermanent state (Typological Studies in Language 119). Amsterdam: John Benjamins.]
#refitem[Dryer, Matthew S. & Martin Haspelmath (eds.). 2013. The World Atlas of Language Structures Online. Leipzig: Max Planck Institute for Evolutionary Anthropology. DOI: 10.5281/zenodo.7385533.]
#refitem[Findlay, Jamie Y., Roxanne Taylor & Anna Kibort. 2023. Argument structure and mapping theory. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 699–778. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185966.]
#refitem[Forst, Martin, Tracy Holloway King & Tibor Laczkó. 2010. Particle verbs in computational LFGs: Issues from English, German, and Hungarian. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’10 conference, 228–248. Stanford: CSLI Publications.]
#refitem[Gazdik, Anna. 2010. Multiple questions in French and in Hungarian: An LFG account. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’10 conference, 249–269. Stanford: CSLI Publications.]
#refitem[Gazdik, Anna. 2012. Towards an LFG analysis of discourse functions in Hungarian. In Ferenc Kiefer & Zoltán Bánréti (eds.), Twenty years of theoretical linguistics in Budapest, 59–92. Hungarian Academy of Sciences, Research Institute for Linguistics & Tinta Publishing House.]
#refitem[Gazdik, Anna & András Komlósy. 2011. On the syntax-discourse interface in Hungarian. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’11 conference, 215–235. Stanford: CSLI Publications.]
#refitem[Grimshaw, Jane. 1990. Argument structure. Cambridge, MA: The MIT Press.]
#refitem[Hiietam, Katrin. 2003. Definiteness and grammatical relations in Estonian. Manchester: University of Manchester. (Doctoral dissertation).]
#refitem[Kenesei, István. 2005. Nonfinite clauses in derived nominals. In Christopher Piñón & Péter Siptár (eds.), Approaches to Hungarian, volume 9: Papers from the Düsseldorf conference, 159–186. Budapest: Akadémiai Kiadó.]
#refitem[Kiefer, Ferenc & László Honti. 2003. Verbal “prefixation” in the Uralic languages. Acta Linguistica Hungarica 50. 137–153. DOI: 10.1556/aling.50.2003.1-2.8.]
#refitem[King, Tracy Holloway. 1995. Configuring topic and focus in Russian. Stanford: CSLI Publications.]
#refitem[King, Tracy Holloway & Mary Dalrymple. 2004. Determiner agreement and noun conjunction. Journal of Linguistics 4(1). 69–104. DOI: 10.1017/s0022226703002330.]
#refitem[É. Kiss, Katalin. 1992. Az egyszerű mondat szerkezete [The structure of the simple sentence]. In Ferenc Kiefer (ed.), Strukturális magyar nyelvtan 1: Mondattan [Structural Hungarian grammar 1: Syntax], 79–177. Budapest: Akadémiai Kiadó.]
#refitem[É. Kiss, Katalin. 1994. Sentence structure and word order. In Ferenc Kiefer & Katalin É. Kiss (eds.), The syntactic structure of Hungarian (Syntax and Semantics 27), 1–90. Academic Press.]
#refitem[É. Kiss, Katalin. 1995. Discourse configurational languages. Oxford: Oxford University Press.]
#refitem[É. Kiss, Katalin. 2004. Egy igekötőelmélet vázlata [Outlines of a theory of verbal particles]. Magyar Nyelv 50. 15–43.]
#refitem[É. Kiss, Katalin. 2020. Accusative or possessive? The suffix of pronominal objects in Ob-Ugric. Finno-Ugric Languages and Linguistics 9(1–2). 3–13.]
#refitem[Komlósy, András. 1992. Régensek és vonzatok [Predicates and complements]. In Ferenc Kiefer (ed.), Strukturális magyar nyelvtan 1: Mondattan [Structural Hungarian grammar 1: Syntax], 299–527. Budapest: Akadémiai Kiadó.]
#refitem[Komlósy, András. 1994. Complements and adjuncts. In Ferenc Kiefer & Katalin É. Kiss (eds.), The syntactic structure of Hungarian (Syntax and Semantics 27), 91–178. Academic Press.]
#refitem[Komlósy, András. 2000. A műveltetés [Causatives]. In Ferenc Kiefer (ed.), Strukturális magyar nyelvtan 3: Morfológia [Structural Hungarian grammar 3: Morphology], 215–292. Budapest: Akadémiai Kiadó.]
#refitem[Komlósy, András. 2001. A lexikai-funkcionális grammatika mondattanának alapfogalmai [Basic concepts of the syntax of lexical functional grammar]. Budapest: Tinta Kiadó.]
#refitem[Laczkó, Tibor. 1989. A lexikai-funkcionális grammatika főbb jellemzői [Major traits of lexical-functional grammar]. Általános Nyelvészeti Tanulmányok 17. 367–374.]
#refitem[Laczkó, Tibor. 1995. The syntax of Hungarian noun phrases – A lexical-functional approach (Metalinguistica 2). Frankfurt am Main: Peter Lang.]
#refitem[Laczkó, Tibor. 1997. An analysis of -ú/-ű adjectives in Hungarian: The case of another morphologically bound predicate. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’97 conference. Stanford: CSLI Publications.]
#refitem[Laczkó, Tibor. 2000a. A melléknévi és határozói igenévképzők [Adjectival and adverbial participles]. In Ferenc Kiefer (ed.), Strukturális magyar nyelvtan 3: Morfológia [Structural Hungarian grammar 3: Morphology], 409–452. Budapest: Akadémiai Kiadó.]
#refitem[Laczkó, Tibor. 2000b. Derived nominals, possessors, and lexical mapping theory in Hungarian DPs. In Miriam Butt & Tracy Holloway King (eds.), Argument realization, 189–227. Stanford: CSLI Publications.]
#refitem[Laczkó, Tibor. 2001. A magyar birtokos DP inflexiós morfológiájáról lexikai-funkcionális megközelítésben [Remarks on the inflectional morphology of Hungarian possessive DPs from a lexical-functional perspective]. In Marianne Bakró-Nagy, Zoltán Bánréti & Katalin É. Kiss (eds.), Újabb tanulmányok a strukturális magyar nyelvtan és a nyelvtörténet köréből. Kiefer Ferenc tiszteletére barátai és tanítványai [New studies on Hungarian structural grammar and historical linguistics. A festschrift for Ferenc Kiefer by his friends and students], 59–77. Budapest: Osiris Kiadó.]
#refitem[Laczkó, Tibor. 2003. On oblique arguments and adjuncts in Hungarian event nominals. In Miriam Butt & Tracy Holloway King (eds.), Nominals: Inside and out, 201–234. Stanford: CSLI Publications.]
#refitem[Laczkó, Tibor. 2004. Grammatical functions, LMT, and control in the Hungarian DP revisited. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’04 conference, 313–333. Stanford: CSLI Publications.]
#refitem[Laczkó, Tibor. 2005. Nominalization, participle-formation, typology and lexical mapping. In Christopher Piñón & Péter Siptár (eds.), Approaches to Hungarian, volume 9: Papers from the Düsseldorf conference, 205–230. Budapest: Akadémiai Kiadó.]
#refitem[Laczkó, Tibor. 2007. On elliptical noun phrases in Hungarian. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’07 conference, 323–342. Stanford: CSLI Publications.]
#refitem[Laczkó, Tibor. 2008a. A relációs főnevek [Relational nouns]. In Ferenc Kiefer (ed.), Strukturális magyar nyelvtan 4: A szótár szerkezete [Structural Hungarian grammar 4: The structure of the lexicon], 323–503. Budapest: Akadémiai Kiadó.]
#refitem[Laczkó, Tibor. 2008b. On binding, empty categories, and morphosyntactic processes in “passive” participial constructions. In Christopher Piñón & Szilárd Szentgyörgyi (eds.), Papers from the Veszprém conference: Approaches to Hungarian 10, 103–126. Budapest: Akadémiai Kiadó.]
#refitem[Laczkó, Tibor. 2009a. On the -Ás suffix: Word formation in the syntax? Acta Linguistica Hungarica 56(1). 23–114. DOI: 10.1556/aling.56.2009.1.2.]
#refitem[Laczkó, Tibor. 2009b. Relational nouns and argument structure: Evidence from Hungarian. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’09 conference, 399–419. Stanford: CSLI Publications.]
#refitem[Laczkó, Tibor. 2012. On the (un)bearable lightness of being an LFG style copula in Hungarian. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’12 conference, 341–361. Stanford: CSLI Publications.]
#refitem[Laczkó, Tibor. 2013a. Hungarian particle verbs revisited: Representational, derivational and implementational issues from an LFG perspective. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’13 conference, 377–397. Stanford: CSLI Publications.]
#refitem[Laczkó, Tibor. 2013b. On presenting something in English and Hungarian. In Tracy Holloway King & Valeria de Paiva (eds.), From quirky case to representing space: Papers in honor of Annie Zaenen, 181–194. Stanford: CSLI Publications.]
#refitem[Laczkó, Tibor. 2014a. An LFG analysis of verbal modifiers in Hungarian. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’14 conference, 346–366. Stanford: CSLI Publications.]
#refitem[Laczkó, Tibor. 2014b. Essentials of an LFG analysis of Hungarian finite sentences. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’14 conference, 325–345. Stanford: CSLI Publications.]
#refitem[Laczkó, Tibor. 2014c. Outlines of an LFG-XLE account of negation in Hungarian sentences. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’14 conference, 304–324. Stanford: CSLI Publications.]
#refitem[Laczkó, Tibor. 2015. On negative particles and negative polarity in Hungarian. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’15 conference, 166–186. Stanford: CSLI Publications.]
#refitem[Laczkó, Tibor. 2017. Modelling (in)definiteness, external possessors and (typological) variation in Hungarian possessive DPs. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’17 conference, 243–263. Stanford: CSLI Publications.]
#refitem[Laczkó, Tibor. 2018. Modelling possession and agreement in Hungarian DPs: A paradigmatic approach. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’18 conference, 227–247. Stanford: CSLI Publications.]
#refitem[Laczkó, Tibor. 2020. Egy unortodox GB-modell hatása egy ortodox LFG-modellre [The influence of an unorthodox GB model on an orthodox LFG model]. In Éva Dékány, Tamás Halm & Balázs Surányi (eds.), Általános Nyelvészeti Tanulmányok 32, 155–169. Budapest: Akadémiai Kiadó. https://mersz.hu/altalanos-nyelveszeti-tanulmanyok-xxxii.]
#refitem[Laczkó, Tibor. 2021. Lexicalizing clausal syntax: The interaction of syntax, the lexicon and information structure in Hungarian (Current Issues in Linguistic Theory 354). Amsterdam: John Benjamins. DOI: 10.1075/cilt.354.]
#refitem[Laczkó, Tibor & György Rákosi. 2007. Mire való? Egy lexikai-funkcionális esettanulmány [What is való for? A lexical-functional case study]. In Gábor Alberti & Ágota Fóris (eds.), A mai magyar formális nyelvtudomány műhelyei [Workshops of present day Hungarian formal linguistics], 13–34. Budapest: Nemzeti Tankönyvkiadó.]
#refitem[Laczkó, Tibor & György Rákosi. 2011. On particularly predicative particles in Hungarian. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’11 conference, 299–319. Stanford: CSLI Publications.]
#refitem[Laczkó, Tibor & György Rákosi. 2013. Remarks on a novel LFG approach to spatial particle verb constructions in Hungarian. In Johan Brandtler, Valéria Molnár & Christer Platzak (eds.), Approaches to Hungarian, volume 13: Papers from the 2011 Lund conference, 149–177. Amsterdam: John Benjamins. DOI: 10.1075/atoh.13.08lac.]
#refitem[Laczkó, Tibor & György Rákosi. 2019. Pronominal possessors and syntactic functions in the Hungarian possessive noun phrase. In Miriam Butt, Tracy Holloway King & Ida Toivonen (eds.), Proceedings of the LFG ’19 conference, 149–169. Stanford: CSLI Publications.]
#refitem[Laczkó, Tibor & György Rákosi. 2008–2019. HunGram: An XLE implementation. Tech. rep. Debrecen: University of Debrecen.]
#refitem[Laczkó, Tibor, György Rákosi & Péter Szűcs. 2020. On control and binding in Hungarian complex event nominals. In Miriam Butt & Ida Toivonen (eds.), Proceedings of the LFG ’20 conference, 211–231. Stanford: CSLI Publications.]
#refitem[Lødrup, Helge. 2012. In search of a nominal comp. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’12 conference, 383–404. Stanford: CSLI Publications.]
#refitem[Maticsák, Sándor. 2020. A magyar nyelv eredete és rokonsága [The origin and the kinship of the Hungarian language]. Budapest: Gondolat Kiadó.]
#refitem[Miestamo, Matti, Anne Tamm & Beáta Wagner-Nagy (eds.). 2015. Negation in Uralic languages (Typological Studies in Language 108). Amsterdam: John Benjamins.]
#refitem[Müller, Stefan. 2006. Phrasal or lexical constructions? Language 82. 850–883.]
#refitem[Mycock, Louise. 2004. The wh-expletive construction. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’04 conference, 370–390. Stanford: CSLI Publications.]
#refitem[Mycock, Louise. 2006. The typology of wh-questions. Manchester: University of Manchester. (Doctoral dissertation).]
#refitem[Mycock, Louise. 2010. Prominence in Hungarian: The prosody-syntax connection. Transactions of the Philological Society 108(3). 265–297. DOI: 10.1111/j.1467-968x.2010.01241.x.]
#refitem[Mycock, Louise. 2013. Discourse functions of question words. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’13 conference, 419–439. Stanford: CSLI Publications.]
#refitem[Nikolaeva, Irina. 2014. A grammar of Tundra Nenets. Berlin: Mouton de Gruyter. DOI: 10.1515/9783110320640.]
#refitem[Nordlinger, Rachel & Louisa Sadler. 2004. Tense beyond the verb: Encoding clausal tense/aspect/mood on nominal dependents. Natural Language & Linguistic Theory 22(3). 597–641. DOI: 10.1023/b:nala.0000027720.41506.fe.]
#refitem[Nordlinger, Rachel & Louisa Sadler. 2007. Verbless clauses: Revealing the structure within. In Annie Zaenen, Jane Simpson, Tracy Holloway King, Jane Grimshaw, Joan Maling & Chris Manning (eds.), Architectures, rules, and preferences: Variations on themes by Joan W. Bresnan, 139–160. Stanford: CSLI Publications.]
#refitem[Parsons, Terence. 1990. Events in the semantics of English: A study in subatomic semantics (Current Studies in Linguistics 19). Cambridge, MA: The MIT Press.]
#refitem[Patejuk, Agnieszka & Adam Przepiórkowski. 2016. Reducing grammatical functions in LFG. In Doug Arnold, Miriam Butt, Berthold Crysmann, Tracy Holloway King & Stefan Müller (eds.), Proceedings of the joint 2016 conference on Head-Driven Phrase Structure Grammar and Lexical Functional Grammar, 541–559. Stanford: CSLI Publications.]
#refitem[Payne, John R. & Erika Chisarik. 2000. Negation and focus in Hungarian: An optimality theory account. Transactions of the Philological Society 98. 185–230. DOI: 10.1111/1467-968x.00062.]
#refitem[Pollard, Carl & Ivan A. Sag. 1987. Information-based syntax and semantics. Stanford: CSLI Publications.]
#refitem[Pylkkänen, Liina. 1997. The linking of event structure and grammatical functions in Finnish. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’97 conference. Stanford: CSLI Publications.]
#refitem[Rákosi, György. 2003. Comitative arguments in Hungarian. In Willemijn Heeren, Dimitra Papangeli & Evangelia Vlachou (eds.), Uil-OTS yearbook 2003, 47–57. Utrecht Institute of Linguistics OTS.]
#refitem[Rákosi, György. 2006a. Dative experiencer predicates in Hungarian. Utrecht: University of Utrecht. (Doctoral dissertation). Published as volume 146 of the LOT series.]
#refitem[Rákosi, György. 2006b. On the need for a more refined approach to the argument-adjunct distinction: The case of dative experiencers in Hungarian. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’06 conference, 416–436. Stanford: CSLI Publications.]
#refitem[Rákosi, György. 2008. The inherently reflexive and the inherently reciprocal predicate in Hungarian: Each to their own argument structure. In Ekkehard König & Volker Gast (eds.), Reciprocals and reflexives: Theoretical and typological explorations, 411–450. Berlin: Mouton de Gruyter.]
#refitem[Rákosi, György. 2009. Beyond identity: The case of a complex Hungarian reflexive. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’09 conference, 459–479. Stanford: CSLI Publications.]
#refitem[Rákosi, György. 2010. On snakes and locative binding in Hungarian. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’10 conference, 395–415. Stanford: CSLI Publications.]
#refitem[Rákosi, György. 2012. Non-core participant PPs are adjuncts. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’12 conference, 524–543. Stanford: CSLI Publications.]
#refitem[Rákosi, György & Tibor Laczkó. 2011. Inflecting spatial particles and shadows of the past in Hungarian. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’11 conference, 440–460. Stanford: CSLI Publications.]
#refitem[Rätsep, Huno. 1969. Ühendverbide rektsioonistruktuuride iseärasustest eesti keeles [On the characteristic features of the government structures of complex verbs in Estonian]. Emakeele Seltsi Aastaraamat 14–15. 59–77.]
#refitem[Rätsep, Huno. 1978. Eesti keele lihtlausete tüübid [Types of Estonian simple sentences] (ENSV TA Emakeele Seltsi Toimetised 12). Tallinn: Valgus. https://dspace.ut.ee/handle/10062/28159.]
#refitem[Sahkai, Heete & Anne Tamm. 2018a. Estonian V2 is prosodic? Poster presentation at the LFG ’18 Conference.]
#refitem[Sahkai, Heete & Anne Tamm. 2018b. The syntax of contrastive topics in Estonian. In Marri Amon & Marie-Ange Julia (eds.), Oralité, information, typologie / Orality, information, typology: Hommage a M.M. Jocelyne Fernandez-Vest, 399–418. Paris: L’Harmattan.]
#refitem[Sahkai, Heete & Anne Tamm. 2019. Verb placement and accentuation: Does prosody constrain the Estonian V2? Open Linguistics 5(1). 729–753. DOI: 10.1515/opli-2019-0040.]
#refitem[Szabó, Ditta. 2017. Evidencialitás az udmurt nyelvben [Evidentiality in Udmurt]. Budapest: Eötvös Loránd University. (MA thesis).]
#refitem[Szabó, Ditta. 2021. On evidentiality marking in Udmurt and its representation in LFG. In Kata Kubínyi, Judit Nagy & Anne Tamm (eds.), In memoriam of Anne Vainikka. Conference contributions II, November 22-23, 2019, 60–97. Budapest: Károli Gáspár University.]
#refitem[Szabolcsi, Anna. 1994. The noun phrase. In Ferenc Kiefer & Katalin É. Kiss (eds.), The syntactic structure of Hungarian (Syntax and Semantics 27), 179–274. Academic Press.]
#refitem[Szűcs, Péter. 2013. A fókuszemelésről új adatok tükrében [On focus raising in the light of new data]. In Zsuzsanna Gécseg (ed.), Lingdok 13: Nyelvészdoktoranduszok dolgozatai, 257–278. Szeged: Szegedi Tudományegyetem Nyelvtudományi Doktori Iskola.]
#refitem[Szűcs, Péter. 2014. A magyar „operátoremelés” mint prolepszis [Hungarian operator raising as prolepsis]. In Zsuzsanna Gécseg (ed.), Lingdok 14: Nyelvészdoktoranduszok dolgozatai, 185–204. Szeged: Szegedi Tudományegyetem Nyelvtudományi Doktori Iskola.]
#refitem[Szűcs, Péter. 2018a. A comp-less approach to Hungarian complement clauses. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’18 conference, 325–342. Stanford: CSLI Publications.]
#refitem[Szűcs, Péter. 2018b. Operator fronting in Hungarian. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’18 conference, 343–363. Stanford: CSLI Publications.]
#refitem[Szűcs, Péter. 2019. Remarks on binding and control data in Hungarian complex event nominals. Argumentum 15. 650–664.]
#refitem[Tael, Kaja. 1988. Sõnajärjemallid eesti keeles (võrrelduna soome keelega) [Word order patterns in Estonian (compared to Finnish)]. Tallinn: Teaduste Akadeemia Keele ja Kirjanduse Instituut.]
#refitem[Tamm, Anne. 2004a. Eesti ja ungari keele verbiaspekti modelleerimise probleeme [Problems of modeling Estonian and Hungarian verbal aspect]. In Marju Ilves & János Pusztay (eds.), Folia estonica tomus xi. Észt-magyar összevetés [Estonian-Hungarian comparison], 128–147. Szombathely: Savaria University Press.]
#refitem[Tamm, Anne. 2004b. On the grammaticalization of the Estonian perfective particles. Acta Linguistica Hungarica 51(1–2). 143–169. DOI: 10.1556/aling.51.2004.1-2.6.]
#refitem[Tamm, Anne. 2004c. Relations between Estonian aspect, verbs, and case. Budapest: Eötvös Loránd University. (Doctoral dissertation).]
#refitem[Tamm, Anne. 2006. Estonian transitive verbs and object case. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’06 conference, 485–504. Stanford: CSLI Publications.]
#refitem[Tamm, Anne. 2007a. Aspect and the Estonian partitive objects: A review of arguments for analysing partitive NPs as instances of incorporation. In Daniele Monticelli & Anu Treikelder (eds.), Aspect in languages and theories: Similarities and differences. Studia romanica tartuensia 6, 205–26. Tartu: University of Tartu Press.]
#refitem[Tamm, Anne. 2007b. Estonian object and adverbial case with verbs of motion. In Márta Csepregi & Virpi Masonen (eds.), Grammatika és kontextus [Grammar and context] (Urálisztikai tanulmányok 17 [Uralistic Studies 17]), 319–330. Budapest: ELTE BTK Finnugor Tanszék.]
#refitem[Tamm, Anne. 2007c. Representing achievements from Estonian transitive sentences. In Magnus Sahlgren & Ola Knutsson (eds.), Proceedings of the workshop ‘Semantic Content Acquisition and Representation’ (SCAR), 28–35.]
#refitem[Tamm, Anne. 2008. Partitive morphosemantics across Estonian grammatical categories, and case variation with equi and raising. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’08 conference, 473–493. Stanford: CSLI Publications.]
#refitem[Tamm, Anne. 2011a. Cross-categorial spatial case in the Finnic non-finite system: Focus on the absentive TAM semantics and pragmatics of the Estonian inessive m-formative non-finites. Linguistics: An Interdisciplinary Journal of the Language Sciences 49(4). 835–944. DOI: 10.1515/ling.2011.025.]
#refitem[Tamm, Anne. 2011b. The case denoting “within” denotes locative relationships with more noun-like non-finites and aspectual relationships in more verb-like non-finites in Finnic. In Sándor Csúcs, Nóra Falk, Viktória Tóth & Gábor Zaicz (eds.), Proceedings of Congressus XI Internationalis Fenno-Ugristarum, 6, 242–249. Piliscsaba: Reguly Társaság.]
#refitem[Tamm, Anne. 2012a. Finnségi tárgyeset mint a kategóriákat áthidaló eset egyik altípusa: Az argumentumon megjelenő aspektusjelölő toldalék [Accusative in Finnic as a subtype of cases across categories: The aspect marker appearing on arguments]. In Gábor Alberti, Judit Kleiber & Judit Farkas (eds.), Vonzásban és változásban [In attraction and change], 181–207. Pécs: Pécsi Tudományegyetem Nyelvtudományi Doktori Iskola.]
#refitem[Tamm, Anne. 2012b. Intermoduláris megközelítések: Az észt ige, aspektus és eset kölcsönhatásai [Intermodular approaches: The interactions of the verb, aspect and case in Estonian]. In Kristiina Lutsar & János Pusztay (eds.), Észt-magyar összevetés VI [Estonian-Hungarian comparison VI]. Folia Estonica, 25–149. Szombathely: Savaria University Press.]
#refitem[Tamm, Anne. 2012c. Scalar verb classes: Scalarity, thematic roles, and arguments in the Estonian aspectual lexicon. Florence: University of Florence Press. DOI: 10.36253/978-88-6655-055-6.]
#refitem[Tamm, Anne & Anne Vainikka. 2018. An overview of generative works on Finnish and Estonian syntax. Finno-Ugric Languages and Linguistics 7(2). 80–89.]
#refitem[Tamm, Anne & Anne Vainikka (eds.). Forthcoming. Uralic syntax. Cambridge, UK: Cambridge University Press.]
#refitem[Toivonen, Ida. 2000. The morphosyntax of Finnish possessives. Natural Language & Linguistic Theory 18(3). 579–609. DOI: 10.1023/A:1006424127728.]
#refitem[Toivonen, Ida. 2001. Language change, lexical features and Finnish possessors. In Miriam Butt & Tracy Holloway King (eds.), Time over matter: Diachronic perspectives on morphosyntax, 209–225. Stanford: CSLI Publications.]
#refitem[Toivonen, Ida. 2007. Verbal agreement in Inari Saami. In Ida Toivonen & Diane Nelson (eds.), Saami linguistics (Current Issues in Linguistic Theory 288), 227–258. Amsterdam: John Benjamins. DOI: 10.1075/cilt.288.09toi.]
#refitem[Torn, Reeli. 2006. Oblique dependents in Estonian: An LFG perspective. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’06 conference, 504–515. Stanford: CSLI Publications.]
#refitem[Vainikka, Anne & Joan Maling. 1996. Is partitive case inherent or structural? In Jack Hoeksema (ed.), Partitives: Studies on the syntax and semantics of partitive and related constructions, 179–208. Amsterdam: Mouton de Gruyter. DOI: 10.1515/9783110908985.179.]
#refitem[Vilkuna, Maria. 1995. Discourse configurationality in Finnish. In Katalin É. Kiss (ed.), Discourse configurational languages, 244–268. Oxford: Oxford University Press.]
#refitem[Viszket, Anita. 2004. Argumentumstruktúra és lexikon. A puszta NP grammatikai sajátosságai a magyarban és ezek következményei a predikátumok lexikonbeli argumentumstruktúrájára [Argument structure and the lexicon. The grammatical properties of the bare NP in Hungarian and their impact on the argument structures of predicates in the lexicon]. Budapest: Eötvös Loránd University. (Doctoral dissertation).]
#refitem[Volkova, Anna A. 2014. Licensing reflexivity: Unity and variation among selected Uralic languages. Utrecht: University of Utrecth. (Doctoral dissertation).]
#refitem[Volkova, Anna A. Forthcoming. Reflexivity and binding in Uralic languages. In Anne Tamm & Anne Vainikka (eds.), Uralic syntax. Cambridge, UK: Cambridge University Press.]
#refitem[Zsirai, Miklós. 1933. Az obi-ugor igekötők [Ob-Ugric verbal particles]. Értekezések a Nyelv- és Széptudományi Osztály Köréből 25(3). 41–82.]
