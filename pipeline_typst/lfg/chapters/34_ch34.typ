#import "../template.typ": *

// 与 template.typ 中的 refitem 版式一致（兼容当前 Typst 对长度参数的要求）
#let refitem(body) = block(width: 100%, above: 0pt, below: 0.42em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.3em, justify: false, leading: 0.72em)
  #set text(size: 8.9pt)
  #body
]

// 让脚注标记保持行内
#let fn(body) = box(footnote(body))

// 紧凑的逐词对照（自动列宽，避免长例句溢出）
#let gl(..pairs, size: 8.7pt, gsize: 7.8pt, gutter: 0.28em) = grid(
  columns: (auto,) * pairs.pos().len(),
  column-gutter: gutter,
  row-gutter: 0.5em,
  align: (center + bottom),
  ..pairs.pos().map(p => text(size: size, p.at(0))).flatten(),
  ..pairs.pos().map(p => text(size: gsize, fill: luma(78), p.at(1))).flatten(),
)

// 小号句法树（沿用 template.typ 的 CeTZ 画法）
#let cts(root, spread: 0.9, fs: 8.0pt, grow: 0.62) = {
  set text(size: fs)
  canvas(length: 1cm, {
    tree.tree(root, direction: "down", spread: spread, grow: grow,
      draw-edge: (parent, child) => {
        draw.line(parent.group-name, child.group-name, stroke: 0.5pt + luma(40))
      },
      draw-node: (node) => {
        draw.content((0, 0), text(size: fs, node.content))
      },
    )
  })
}

// 树节点下的句法标注
#let an(body) = text(size: 6.8pt, box(body))

// 树中终端的斜体词形
#let w(body) = text(style: "italic", body)
#let ex(num, body) = block(
  width: 100%, above: 0.55em, below: 0.55em, breakable: false,
  grid(columns: (2.1em, 1fr), column-gutter: 0.35em,
    align: (left + top, left + top),
    text(size: 9.6pt, fill: c-main-d)[(#num)],
    {
      set par(first-line-indent: 0pt, justify: false, leading: 0.72em, spacing: 0.42em)
      body
    }
  )
)

#chap(34, [LFG 与闪米特语])
#byline[路易莎·萨德勒（Louisa Sadler）]
#affil[埃塞克斯大学（University of Essex）]

#block(width: 100%, above: 0em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #set text(size: 8.4pt, fill: luma(85))
  Louisa Sadler. 2023. LFG and Semitic languages. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 1651–1702. Berlin: Language Science Press. DOI: 10.5281/zenodo.10186020.
]

#abstract[
本章综述闪米特语族中阿拉伯语、希伯来语和马耳他语的 LFG 研究。概述围绕若干主题展开，这些主题在一个或多个闪米特语中已有 LFG 研究工作。随后各节依次考察基本小句结构、动词补足语（包括时间与体貌助动词、阶段动词和知觉报告动词）、系词结构、构造状态名词短语、混合范畴、否定以及无界依存结构。
]

#sec[引言]

闪米特语族属于亚非语系（Afro-Asiatic family），该语族包括阿拉伯语、阿姆哈拉语、提格利尼亚语、希伯来语、提格雷语、马耳他语、迈赫里语（Mehri）和吉巴利语（Jibbali）等。其中，阿拉伯语（包括其众多现代方言，以及经过规范化的正式变体现代标准阿拉伯语（Modern Standard Arabic, MSA））分布在极为广阔的地理区域，母语使用者约有 2.5 亿至 3 亿；而阿姆哈拉语、提格利尼亚语、希伯来语和提格雷语的使用者均超过 100 万。该语族的 LFG 研究大多集中于（现代）希伯来语、阿拉伯语（现代标准语（MSA）及现代方言）和马耳他语（一种混合语言，包含马格里布/西西里-阿拉伯语底层）。Kifle (2007) 和 Kifle (2011) 分别研究提格利尼亚语（厄立特里亚和埃塞俄比亚的一种闪米特语）的差分宾语标记和适用式结构；关于提格利尼亚语的进一步讨论，见 Bodomo & Che 2023 [本卷]。#fn[本章例句取自多种不同来源。除长元音的记法经过统一规范外，各例均采用原作者自己的转写。另一方面，为提高清晰度，逐词对照（glossing）也作了一些统一。]

#sec[基本小句结构]

阿拉伯语的语序相对自由：通常认为 MSA 有两种基本语序（SVO 和 VSO），而口语方言中 SVO 结构占主导。在 LFG 之外，已有大量文献讨论 SVO 结构中的动词前位置究竟是真正的主语位置，还是移位或话题化的位置，尤其是针对 MSA——它在 SVO 语序中表现出完全一致，而在 VSO 语序中表现出一致关系的部分一致。尽管阿拉伯语的 LFG 研究没有一项以成分结构问题为主要焦点（与其他框架中相当多的理论研究不同），但阿拉伯语的基本小句结构在若干博士论文中得到了一定程度的讨论：Alsharif (2014)（MSA）、Alotaibi (2014)（希贾济阿拉伯语）、ElSadek (2016)（埃及阿拉伯语）、Alruwaili (2019)（图赖夫阿拉伯语）和 Camilleri (2016)（马耳他语）。这些研究普遍反映这样一种观点：阿拉伯语有两个结构主语位置，即 [Spec, IP] 和一个较低的位置，并把带时态的动词放在 I 中。

Alsharif (2014) 对 MSA 的两种基本语序采用 I+S（主语—谓语）分析，其中主语在每种语序中出现在不同位置，如 (2) 所示（Alsharif 2014: 49–50）#fn[Alsharif (2014) 声称，对 MSA 而言，位于 Spec,IP 的主语还关联着额外的语用信息，但未作进一步探讨。MSA 中 SVO 与 VSO 结构之间的一致性不对称——SVO 结构为完全一致，VSO 结构为部分一致（人称和性）——未作讨论，但可参见 Fassi Fehri (1988) 对这一问题的早期讨论。许多方言变体缺乏这种一致性不对称，但这里不宜讨论这一颇为复杂的问题。]；Alotaibi (2014) 对希贾济阿拉伯语的 VSO 和 SVO 结构采用了类似的立场。

#ex(1)[
  #text(size: 9.2pt)[现代标准阿拉伯语（Alsharif 2014: 49, 50）]\
  #grid(columns: (1.5em, 1fr), column-gutter: 0.3em, row-gutter: 0.35em, align: (left + top, left + top),
    [a.], [#gl(([ya-šrab-u], [3m-drink.ipfv-sg.ind]), ([Ali-un], [Ali-nom]), ([al-qahwat-a], [def-coffee-acc])) \ ‘阿里喝咖啡。’],
    [b.], [#gl(([Ali-un], [Ali-nom]), ([ya-šrab-u], [3m-drink.ipfv-sg.ind]), ([al-qahwat-a], [def-coffee-acc])) \ ‘阿里喝咖啡。’]
  )
]

#ex(2)[
  #grid(columns: (1fr, 1fr), column-gutter: 0.8em, align: (center + bottom, center + bottom),
    [#cts(spread: 0.8, (
      [IP],
      ([I′],
        ([I], [#w("yašrabu")]),
        ([S],
          ([NP #linebreak() #an[$arrow.t "subj" = arrow.b$]], [#w("Aliun")]),
          ([VP],
            ([NP #linebreak() #an[$arrow.t "obj" = arrow.b$]], [#w("alqahwata")])
          )
        )
      )
    ), fs: 7.6pt)],
    [#cts(spread: 0.8, (
      [IP],
      ([NP #linebreak() #an[$arrow.t "subj" = arrow.b$]], [#w("Aliun")]),
      ([I′],
        ([I], [#w("yašrabu")]),
        ([S],
          ([VP],
            ([NP #linebreak() #an[$arrow.t "obj" = arrow.b$]], [#w("alqahwata")])
          )
        )
      )
    ), fs: 7.6pt)]
  )
]

在一个略有不同的变体中，ElSadek (2016) 和 Alruwaili (2019) 分别对埃及阿拉伯语和图赖夫阿拉伯语的基本中性 SVO 语序假定 I+VP 结构。#fn[与许多其他方言变体一样，在图赖夫阿拉伯语中，VSO 是可能出现但较少见的变体。]

#ex(3)[
  #text(size: 9.2pt)[埃及阿拉伯语（ElSadek 2016: 90）]\
  #gl(([ʔel-walad], [def-boy]), ([katab], [write.pfv.3m.sg]), ([el-gawāb], [def-letter]))
  ‘男孩写了那封信。’
]

#ex(4)[
  #text(size: 9.2pt)[图赖夫阿拉伯语（Alruwaili 2019: 100）]\
  #gl(([ʕali], [Ali]), ([kitɛb], [write.pfv.3m.sg]), ([l-wāǧib], [def-homework]))
  ‘阿里写了作业。’
]

#ex(5)[
  #align(center)[#cts(spread: 0.9, fs: 8.2pt, (
    [IP],
    ([NP #linebreak() #an[$arrow.t "subj" = arrow.b$]], [#w("ʔel-walad")]),
    ([I′],
      ([I], [#w("katab")]),
      ([VP],
        ([NP #linebreak() #an[$arrow.t "obj" = arrow.b$]], [#w("el-gawāb")])
      )
    )
  ))]
  #v(0.2em)
  #align(right)[#text(size: 8.6pt)[（ElSadek 2016: 91）]]
]

在所有这些研究中，假定表达时态的动词位于 I 的一个重要动因是：当同样的（完成体和未完成体）形式出现在较低位置、即阿拉伯语的复合时态中时，它们表达体貌信息（例 (1a) 和 (6) 简单说明了这一性质）。若干 LFG 文献讨论了阿拉伯语的复合时态（涉及“be”动词形式作时间助动词），这些文献对各方言大体可比的数据既有采用助动词特征（Aux-feature）分析的，也有采用助动词谓词（Aux-pred）分析的。

Alsharif (2014) 对诸如 (6) 的 MSA 例子采用单层或助动词特征分析；Alsharif & Sadler (2009) 则对 MSA 复合时态形成的这一路径作了更充分的发展。#fn[在阿拉伯语的简单时态中，词汇动词的未完成体和完成体形式与时态相关联。阿拉伯语和马耳他语的复合时态由助动词“be”的未完成体和完成体形式（与时态相关联）与词汇动词的完成体和未完成体形式组合而成，后者此时与体貌相关联。注意，这些形式在其（嵌入的）体貌用法中仍然表现主语一致。]

#ex(6)[
  #text(size: 9.2pt)[现代标准阿拉伯语（Alsharif 2014: 52）]\
  #gl(([kāna], [be.pfv.3m.sg]), ([Ali-un], [Ali-nom]), ([ya-šrab-u], [3m-drink.ipfv-sg.ind]), ([al-qahwat-a], [def-coffee-acc]))
  ‘阿里当时正在喝咖啡。’
]

#ex(7)[
  #text(size: 9.2pt)[现代标准阿拉伯语（Alsharif & Sadler 2009: 18）]\
  #gl(([kun-tu], [be.pfv-1sg]), ([ʔaktub-u], [write-ipfv.1sg]), ([t-taqrīr-a], [the-report-acc]))
  ‘我当时正在写报告。’
]

#ex(8)[
  #align(center)[#fs(
    ("pred", "‘write〈subj,obj〉’"),
    ("asp", "prog"),
    ("tense", [$"past" #h(1em) +$]),
    ("subj", fs(("pers", "1"), ("num", "sg")))
  )]
  #v(0.2em)
  #align(right)[#text(size: 8.6pt)[（Alsharif & Sadler 2009: 18）]]
]

助动词特征分析也被 Alotaibi (2014) 用于希贾济（塔伊夫）阿拉伯语，被 Alruwaili (2019) 用于图赖夫阿拉伯语，并被 Camilleri (2016) 用于马耳他语。在 (10) 中，助动词成分 *kont* ‘be.pfv.1sg’ 和 *qed* 分别向谓词 *wash* 的 f-结构贡献 tense=past 和 aspect=prog。

#ex(9)[
  #text(size: 9.2pt)[希贾济（塔伊夫）阿拉伯语（Alotaibi 2014: 37）]\
  #gl(([ʔaħmad], [Ahmad]), ([kān], [be.pfv.3m.sg]), ([yiǧri], [run.ipfv.3m.sg]), ([fī], [in]), ([al-ħadīqah], [def-garden]), ([ʔams], [yesterday]))
  ‘艾哈迈德昨天在花园里跑步。’
]

#ex(10)[
  #text(size: 9.2pt)[马耳他语（Camilleri 2016: 19）]\
  #gl(([Kon-t], [be.pfv-1sg]), ([qed], [prog]), ([n-a-ħsel], [1-frm.vwl-wash.ipfv.sg]), ([il-karozza], [def-car]))
  ‘我正在洗车。’
]

另一方面，ElSadek (2016) 提出了一些支持埃及阿拉伯语采用 Aux-pred 分析的论证，其中时态—体貌助动词 *kān* 被视为一个提升动词，带 VP 的 xcomp 补足语。(11) 的 c-结构和 (13) 的 f-结构说明了这一路径。在对利比亚阿拉伯语体貌系统的研究中，Börjars et al. (2016) 也提出了支持对其所讨论事实采用 Aux-pred 分析的论证。

#ex(11)[
  #text(size: 9.2pt)[埃及阿拉伯语（ElSadek 2016: 91）]\
  #gl(([ʔaħmad], [Ahmed]), ([kān], [be.pfv.3m.sg]), ([bi-yẖattat], [bi-plan.ipfv.3m.sg]), ([el-hugūm], [def-attack]))
  ‘艾哈迈德当时正在策划袭击。’
]

#ex(12)[
  #align(center)[#cts(spread: 0.85, fs: 8.2pt, (
    [IP],
    ([NP #linebreak() #an[$arrow.t "subj" = arrow.b$]], [#w("ʔaħmad")]),
    ([I′],
      ([I], [#w("kān")]),
      ([VP #linebreak() #an[$arrow.t "xcomp" = arrow.b$]],
        ([V], [#w("bi-yẖattat")]),
        ([NP #linebreak() #an[$arrow.t "obj" = arrow.b$]], [#w("el-hugūm")])
      )
    )
  ))]
  #v(0.2em)
  #align(right)[#text(size: 8.6pt)[（ElSadek 2016: 91）]]
]

#ex(13)[
  #text(size: 9.2pt)[埃及阿拉伯语（ElSadek 2016: 90）]\
  #gl(([konna], [be.pfv.1pl]), ([ħa-nmūt], [fut-die.ipfv.1pl]))
  ‘我们当时快要死了。’
]

#ex(14)[
  #align(center)[#fs(
    ("pred", "‘be〈xcomp〉subj’"),
    ("tense", "past"),
    ("subj", fs(("pers", "1"), ("num", "pl"))),
    ("xcomp", [
      #fs(
        ("pred", "‘die〈subj〉’"),
        ("aspect", "prosp"),
        ("subj", "")
      )
    ])
  )]
  #v(0.2em)
  #align(right)[#text(size: 8.6pt)[（ElSadek 2016: 90）]]
]

#sec[动词补足语的若干方面]

LFG 文献还讨论了阿拉伯语方言中动词补足语的各种其他方面。Camilleri (2016) 对马耳他语的时间与体貌助动词化作了细致探讨，在 f-结构上为这一领域刻画了一组异常庞大的特征和值。她还探讨了伪动词 *għodd-* ‘几乎’、*il-* ‘到’ 和 *għad-* ‘仍然’ 作为表达完成体的体貌助动词的用法。*伪动词*（pseudo-verb）一词在阿拉伯语方言研究中用作描写性术语，指一种在句法中发挥限定动词作用、但由分词、介词或名词词干派生而来的形式；它通常保留许多反映其来源的形态句法实现特征，例如表现出非典型的主语一致形式。这些形式为分析带来了许多有趣的问题，尤其是关于它们共时的范畴身份。Camilleri 认为，马耳他语中的全称完成体和近过去完成体分别由伪动词 *il-* 和 *għad-* 在句法上表达（见 (15) 和 (16)），而 *għodd* 提供一种 avertive 结构。她运用一系列标准测试，主张对这些形式采用 Aux-pred 的提升分析，分别如 (18) 和 (19) 对 (16) 和 (17) 所示。注意，马耳他语和阿拉伯语一样缺乏不定式形式，并在这些非限定补足语中使用动词的未完成体形式。

#ex(15)[
  #text(size: 9.2pt)[马耳他语（Camilleri 2016: 205）]\
  #gl(([Il-ni], [to-1sg.acc]), ([n-i-kteb], [1-frm.vwl-write.ipfv.sg]), ([mis-7], [from.def-7]))
  ‘我从 7 点起就在写东西。’
]

#ex(16)[
  #text(size: 9.2pt)[马耳他语（Camilleri 2016: 213）]\
  #gl(([Kon-t], [be.pfv-1sg]), ([għad-ni], [still-1sg.acc]), ([qed], [prog]), ([n-i-kteb], [1-frm.vwl-write.ipfv.sg]))
  ‘我当时还在写。’
]

#ex(17)[
  #text(size: 9.2pt)[马耳他语（Camilleri 2016: 213）]\
  #gl(([Kon-t], [be.pfv-1sg]), ([għodd-ni], [almost-1sg]), ([xtraj-t], [buy.pfv-1sg]), ([il-libsa], [def-dress]))
  ‘我当时差点买了那条裙子。’
]

#ex(18)[
  #align(center)[#fs(
    ("pred", "‘għadni〈xcomp〉subj’"),
    ("tense", "past"),
    ("aspect", "perfect"),
    ("subj", [
      #fs(("pred", "‘pro’"), ("pers", "1"), ("num", "sg"))
    ]),
    ("xcomp", [
      #fs(
        ("pred", "‘nikteb〈subj〉’"),
        ("subj", ""),
        ("aspect", "prog")
      )
    ])
  )]
  #v(0.2em)
  #align(right)[#text(size: 8.6pt)[（Camilleri 2016: 214）]]
]

#ex(19)[
  #align(center)[#fs(
    ("pred", "‘għoddni〈xcomp〉subj’"),
    ("cl-type", "avertive"),
    ("tense", "past"),
    ("subj", [
      #fs(("pred", "‘pro’"), ("pers", "1"), ("num", "sg"))
    ]),
    ("xcomp", [
      #fs(
        ("pred", "‘xtrajt〈subj,obj〉’"),
        ("subj", ""),
        ("aspect", "perfective"),
        ("obj", [
          #fs(("pred", "‘libsa’"), ("def", "+"))
        ])
      )
    ])
  )]
  #v(0.2em)
  #align(right)[#text(size: 8.6pt)[（Camilleri 2016: 214）]]
]

阶段动词（phasal verbs），即表示状态或事件的开始、持续、延续、完成或终止的动词（如 (20)），其在阿拉伯语方言中的句法与形态句法在 Alotaibi et al. (2013) 中得到了讨论（关于马耳他语和埃及阿拉伯语的更广泛讨论，另见 Camilleri 2016 和 ElSadek 2016）。这些动词带动词补足语（或，尤其在现代标准阿拉伯语中，带名词化的动词补足语），并且通常不允许在体貌动词与其动词补足语之间插入其他材料（其动词补足语一般没有补足语化助词）。体貌动词与嵌入动词具有相同的主语，该主语在下层小句中不以 NP 形式出现。嵌入动词表现主语一致，通常为未完成体形式（阿拉伯语缺乏不定式形式）。Alotaibi et al. (2013) 运用标准测试表明，在如下 (20) 和 (21) 的例子中，这些动词有理由采用提升分析。#fn[除了出现在提升结构中之外，部分阶段动词还出现在一种“无主语”变体中：阶段动词采用默认的 3m.sg 形式，主语在嵌入补足语内部表达；这种结构提供了提升结构的虚主语对应形式。]

#ex(20)[
  #text(size: 9.2pt)[埃及阿拉伯语（Alotaibi et al. 2013: 17）]\
  #grid(columns: (1.5em, 1fr), column-gutter: 0.3em, row-gutter: 0.35em, align: (left + top, left + top),
    [a.], [#gl(([el-walad], [def-boy]), ([ma-badaʔ-š], [neg-start.pfv.3m.sg.neg]), ([ya-kul], [3-eat.ipfv.m.sg])) \ ‘男孩没有开始吃。'],
    [b.], [#gl(([el-walad], [def-boy]), ([badaʔ], [start.pfv.3m.sg]), ([ma-ya-kul-š], [neg-3-eat.ipfv.3m.sg.neg])) \ ‘男孩开始不吃。']
  )
]

#ex(21)[
  #grid(columns: (1.5em, 1fr), column-gutter: 0.3em, row-gutter: 0.45em, align: (left + top, left + top),
    [a.], [#text(size: 9.2pt)[希贾济阿拉伯语（Alotaibi et al. 2013: 20）] \ #gl(([al-maḥṣūl], [def-harvest]), ([bada], [start.pfv.3m.sg]), ([ya-n-ğimʕ], [3-pass-gather.ipfv.m.sg])) \ ‘收成开始被收割。'],
    [b.], [#text(size: 9.2pt)[马耳他语（Alotaibi et al. 2013: 20）] \ #gl(([L-iltiema], [def-orphans]), ([bde-w], [begin.pfv.3-pl]), ([j-i-n-ġabr-u], [3-frm.vwl-pass-gather.ipfv-pl])) \ ‘孤儿们开始被（一起）收拢起来。']
  )
]

Camilleri et al. (2014b) 讨论了 MSA 和马耳他语中的知觉报告谓词。MSA 动词 *yabdū* ‘似乎、显得’ 出现在一种虚主语（或“无主语”）结构中，带一个由陈述补足语化助词 *ʔanna* 引出的补足语。虽然它不允许主语提升（ssr），他们论证它确实允许带补足语化助词 *kaʔanna* ‘仿佛’ 的拷贝提升（cr）。在 cr 结构中，拷贝代词不限于嵌入的 subj 角色，而可以出现在嵌入补足语中广泛的名词性语法功能位置上。

在马耳他语中，知觉报告谓词包括动词 *deher* ‘似乎/显得’ 以及伪动词 *donn+prn*（历时上为“相信/认为”的命令式）和 *qis+prn*，二者都表示“似乎/显得/尝起来/听起来像/仿佛”。(22) 例示了带动词 *deher* 的虚主语结构，其中动词采用默认的 3m.sg 形式，主语只在嵌入的 comp 中表达。在 (23) 中，主语位于主句，主句和嵌入动词都与它一致。Camilleri et al. (2014b) 论证，来自提升标准测试（习语块、被动化下意义保持、虚主语等）的证据表明 (23) 及类似例子属于 ssr。

#ex(22)[
  #text(size: 9.2pt)[马耳他语（Camilleri et al. 2014b: 191）]\
  #gl(([J-i-dher], [3-frm.vwl-appear.ipfv.m.sg]), ([t-tfal], [def-children]), ([sejr-in], [going.act.ptcp-pl]), ([tajjeb], [good.m.sg]))
  ‘看来孩子们过得不错。’
]

#ex(23)[
  #text(size: 9.2pt)[马耳他语（Camilleri et al. 2014b: 191）]\
  #gl(([It-tfal], [def-children]), ([dehr-u], [appear.pfv.3-pl]), ([qed], [prog]), ([j-ieħd-u], [3-take.ipfv-pl]), ([gost], [pleasure]))
  ‘孩子们看起来（仿佛）很享受（字面：正在获取快乐）。’
]

然而，马耳他语 *deher* 也出现在一种看起来像拷贝提升（cr）的结构中：一个与提升谓词 *deher* 的 subj 同指的代词性成分出现在嵌入补足语内部作论元。(24) 说明了这一点：形式 *weġġagħ-ha* ‘hurt.caus.pfv.3m.sg-3f.sg.acc’ 中的 obj 代词屈折成分 *-ha* 与（以屈折形式表达的）主句 subj 同指（(25) 中用虚线圈出回指词与先行词之间的关联）。

#ex(24)[
  #text(size: 9.2pt)[马耳他语（Camilleri et al. 2014b: 195）]\
  #gl(([Marija], [Mary]), ([t-i-dher], [3-frm.vwl-appears.f.sg]), ([weġġagħ-ha], [hurt.caus.pfv.3m.sg-3f.sg.acc]), ([sew,], [well]), ([Mario], [Mario]))
  ‘玛丽似乎被马里奥伤得很重。’
]

#ex(25)[
  #align(center)[#fs(
    ("pred", "‘seem〈comp〉subj’"),
    ("subj", [
      #fs(("pred", "‘Marija’"), ("num", "sg"), ("gend", "fem"), ("pers", "3"))
    ]),
    ("comp", [
      #fs(
        ("pred", "‘hurt〈subj,obj〉’"),
        ("subj", [$"pred" #h(1em) "‘mario’"$]),
        ("obj", [$"pred" #h(1em) "‘pro’"$])
      )
    ])
  )]
  #v(0.2em)
  #align(right)[#text(size: 8.6pt)[（Camilleri et al. 2014b: 196）]]
]

Camilleri et al. (2014b) 对这些知觉报告谓词的句法与语义所作的分析，建立在 Asudeh & Toivonen (2012) 对英语和瑞典语的研究之上。由于马耳他语（以及一般而言的阿拉伯语）既是 pro-drop 语言，又在非限定补足语小句中使用动词的未完成体形式（缺乏不定式形式），像 (23) 这样的例子原则上可能涉及提升，也可能涉及拷贝提升。他们论证，ssr 例子（如 (23)，其中事件性的任何方面都可以是知觉来源）与 cr 例子（如 (26)，其中必然是提升的 subj 本身成为个体知觉来源 psource）之间存在明显对比。在马耳他语的 cr 结构中，代词拷贝可以对应于范围非常广的嵌入功能。它也不限于紧邻的嵌入 comp；但在最顶层的嵌入 comp 内，它限于非主语功能。

#ex(26)[
  #text(size: 9.2pt)[马耳他语（Camilleri et al. 2014b: 192）]\
  #gl(([T-i-dher], [3-frm.vwl-seem.ipfv.f.sg]), ([ġa], [already]), ([ta-w-ha], [give.pfv.3-pl-3f.sg.acc]), ([xebgħa], [smacking]), ([xogħol], [work]), ([x’t-a-għmel!], [what.3-frm.vwl-do.ipfv.f.sg]))
  ‘她#sub[i]似乎已经被他们派了一大堆活儿要去做了！’
]

Camilleri et al. (2014b) 关注的是 MSA 和马耳他语中典型的动词性知觉报告谓词，而 ElSadek & Sadler (2015) 则考察埃及阿拉伯语中知觉报告的表达，使用主动分词 *bāyen* ‘显示、显得’，尤其是（由名词派生的）伪动词 *šakl*（>“形式、形状”）作为知觉报告谓词的用法。*bāyen* 可以出现在这样一种结构中：主动分词后接一个 PP，该 PP 表达（可见的）个体知觉来源，并带标准的句子补足语化成分 *ʔin*（对应 MSA 的补足语化成分 *ʔanna*）或“示证”补足语化成分 *kaʔin*（与 MSA 的 *kaʔanna* 同源）。主动分词必须采用默认形式，但时间助动词可以与 PP 中的名词性知觉来源一致，如 (27) 所示，这可能是一种寄生一致或异常一致的情况。

#ex(27)[
  #text(size: 9.2pt)[埃及阿拉伯语（ElSadek & Sadler 2015: 92）]\
  #gl(([konti], [be.pfv.2f.sg]), ([bāyen], [show.act.pctp.m.sg]), ([ʕalē-ki], [on-2f.sg]), ([ʔinn-ik], [that-2f.sg]), ([mabsūt-a], [happy.pass.ptcp.sg-f]))
  ‘你看起来很开心。’
]

使用 *šakl* 时，有更清楚的提升证据。(28) 例示了一种非常常见的知觉报告表达方式。它在形态句法上似乎是一个名词形式 *šakl* ‘形式、形状’，带一个依存的“领属者”，对应于报告所关涉的个体。注意在 (28) 中，正是这个依存的“领属者”（代词词缀）控制 act.ptcp 上的一致关系，在 (29) 这样的例子中也同样如此。在共时上，这一形式在这里似乎作为一个伪动词、出现在提升结构中运作。

#ex(28)[
  #text(size: 9.2pt)[埃及阿拉伯语（ElSadek & Sadler 2015: 95）]\
  #gl(([šakl-ohom], [form-3pl]), ([mestaney-īn], [wait.act.ptcp-pl]), ([ħāga], [thing]), ([mohemma], [important]))
  ‘他们似乎在等一件重要的事。’\
  ‘似乎他们在等一件重要的事。’
]

#ex(29)[
  #text(size: 9.2pt)[埃及阿拉伯语（ElSadek & Sadler 2015: 98）]\
  #gl(([šakl], [form]), ([el-welād], [def-boys]), ([kānu], [be.pfv.3pl]), ([biyitderbo], [beat.bi.ipfv.pass.3pl]))
  ‘男孩们似乎一直在挨打。’
]

在 (28) 和 (29) 这样的结构中，依存 NP 或代词并不必然被解读为个体知觉来源。在另一种结构中，如 (30) 所示，我们看到一个由补足语化助词 *kaʔin* 引出的句子补足语，不要求依存 NP/代词与（嵌入的）述谓的主语同指；这些结构关联着明确的个体知觉来源解读。

#ex(30)[
  #text(size: 9.2pt)[埃及阿拉伯语（ElSadek & Sadler 2015: 98）]\
  #gl(([šakl], [form]), ([el-welād], [def-boys]), ([kaʔenn-aha], [as.if-3f.sg]), ([darabet-hom], [beat.pfv.3f.sg-3pl]))
  ‘男孩们似乎被她打了。’
]

关于补足语的其他研究还包括以下内容。ElSadek (2016) 讨论了致使动词 *χalla* ‘使’，体貌/阶段动词和情态动词，并提出涉及功能控制和照应控制的分析。Alotaibi et al. (2013) 关注希贾济阿拉伯语、埃及阿拉伯语和马耳他语中体验者—宾语心理谓词（“使害怕”或“使高兴”类——eopvs）的描写与分析，并主张 eopvs 与体貌提升谓词的互动涉及拷贝提升（cr）。Börjars et al. (2016) 提供了对利比亚阿拉伯语体貌宾语标记的分析。在利比亚阿拉伯语中，未完成体形式的及物动词的直接宾语前出现介词 *fi*，会赋予小句持续或惯常的体貌值（见 (31)）；Börjars et al. (2016) 用小句特征 interior=+ 来建模。

#ex(31)[
  #text(size: 9.2pt)[利比亚阿拉伯语（Börjars et al. 2016: 126）]\
  #grid(columns: (1.5em, 1fr), column-gutter: 0.3em, row-gutter: 0.35em, align: (left + top, left + top),
    [a.], [#gl(([aħmed], [Ahmed]), ([kle], [eat.pst.3m.sg]), ([el-koski], [def-couscous])) \ ‘艾哈迈德吃了库斯库斯。'],
    [b.], [#gl(([aħmed], [Ahmed]), ([yākil], [eat.ipfv.3m.sg]), ([fi], [fi]), ([el-koski], [def-couscous])) \ ‘艾哈迈德吃/正在吃库斯库斯。’]
  )
]

#sec[系词句]

希伯来语和阿拉伯语都有不带显性系词中心语的系词句，也有带“代词系词”的系词句，以及标记各种存在结构的多种系词性成分。没有系词的谓语（系词）句获得现在时解读，而 *be* 的相应形式则标示其他时间解读。(32) 中的例子说明了希伯来语中形容词性、名词性和介词性谓语在“零”系词与显性系词之间的交替。

#ex(32)[
  #text(size: 9.2pt)[希伯来语（Falk 2004: 227）]\
  #grid(columns: (1.5em, 1fr), column-gutter: 0.3em, row-gutter: 0.35em, align: (left + top, left + top),
    [a.], [#gl(([Pnina], [Pnina]), ([nora], [awfully]), ([xamuda/], [cute.f/]), ([tinoket/], [baby.f/]), ([b-a-bayit], [in-def-house])) \ ‘普尼娜非常可爱/是个婴儿/在屋里。'],
    [b.], [#gl(([Pnina], [Pnina]), ([hayta], [be.pst.3f.sg]), ([nora], [awfully]), ([xamuda/], [cute.f/]), ([tinoket/], [baby.f]), ([b-a-bayit], [in-def-house])) \ ‘普尼娜当时非常可爱/是个婴儿/在屋里。’]
  )
]

除了 (32) 谓语小句中的零实现之外，所谓的代词系词在希伯来语中也与谓语补足语同现，并与等式系词结构中的定指 NP 补足语同现，与 *be* 的形式形成聚合对立，后者给出非现在时的时间解读。#fn[阿拉伯语中零系词与代词系词策略的分布相似，但并不完全相同。例如，在希伯来语中，带谓语性名词和 PP 的例子在代词系词的补足语中是合乎语法的，但在（大多数）阿拉伯语方言中找不到这些结构。

  #block(breakable: false)[
  #grid(columns: (2.4em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [(i)], [#text(size: 9.2pt)[希伯来语（Sichel 1997: 296）] \ #gl(([Rina], [Rina]), ([hi], [pron.3f.sg]), ([talmid-a/xaxam-a/b-a-bayit], [student-f/intelligent-f/in-def-house]), size: 8.0pt, gsize: 7.2pt) \ ‘丽娜是学生/很聪明/在家。’]
  )]
]
#ex(33)[
  #text(size: 9.2pt)[希伯来语（Falk 2004: 227）]\
  #grid(columns: (1.5em, 1fr), column-gutter: 0.3em, row-gutter: 0.35em, align: (left + top, left + top),
    [a.], [#gl(([Pnina], [Pnina]), ([hi], [pron.3f.sg]), ([nora], [awfully]), ([xamuda/], [cute.f/]), ([ha-tinoket], [def-baby.f])) \ ‘普尼娜非常可爱/就是那个婴儿。'],
    [b.], [#gl(([Pnina], [Pnina]), ([hayta], [be.pst.3f.sg]), ([nora], [awfully]), ([xamuda/], [cute.f/]), ([ha-tinoket], [def-baby.f])) \ ‘普尼娜当时非常可爱/就是那个婴儿。’]
  )
]

希伯来语和阿拉伯语的代词系词形式在 LFG 之外受到了相当多的分析关注。在 LFG 内部，Falk (2004) 对希伯来语的代词系词 *hi* 及其屈折对应形式提出了混合范畴分析，认为它在范畴上是名词性的，但在功能上是动词性的。论证指出它具有范畴混合的性质：带“动词性”补足语（如宾格宾语），并且中心语所在成分具有小句分布，但它出现在 N 位置。#fn[在希伯来语中，句子否定词 *lo* 出现在动词之前，但位于代词系词与随后的谓语性成分之间；这被认为支持如下结论：代词系词在 c-结构中不是 V。] (34) 是 *hi* 的系词用法的词汇条目；(33) 的 c-结构和 f-结构分别见 (35) 和 (36)。#fn[注意，尽管这是混合范畴分析，由于 Falk (2004) 假定一个 NP 节点支配 N *hi*，根据扩展中心语的标准定义（Bresnan et al. 2016: 136），N 并不是 VP 和 AP 的扩展中心语。] (34) 的最后一行在范畴 VP 是映射到由 ↑ 表示的 f-结构的 c-结构节点集合的成员时得到满足。这一要求在 (35) 所示的 c-结构中满足。

#ex(34)[
  #grid(columns: (auto, auto, auto), column-gutter: 1.6em, align: (left + top, left + top, left + top),
    [#w("hi")], [N],
    [#box[$(arrow.t "pred") = "‘be〈subj,predlink〉’"$] \ #box[$(arrow.t "tense") = "pres"$] \ #box[$(arrow.t "subj" "gend") = "f"$] \ #box[$(arrow.t "subj" "num") = "sg"$] \ #box[$"VP" in "CAT"(arrow.t)$]]
  )
  #v(0.15em)
  #align(right)[#text(size: 8.6pt)[（Falk 2004: 233）]]
]

#ex(35)[
  #align(center)[#cts(spread: 0.85, fs: 8.0pt, (
    [S],
    ([NP], [#w("Pnina")]),
    ([NP],
      ([NP],
        ([N], [#w("hi")]),
        ([VP],
          ([AP], [#w("nora xamuda")])
        )
      )
    )
  ))]
]

#ex(36)[
  #align(center)[#fs(
    ("pred", "‘be〈subj, predlink〉’"),
    ("tense", "pres"),
    ("subj", [
      #fs(("pred", "‘Pnina’"), ("gend", "f"), ("num", "sg"))
    ]),
    ("predlink", [
      #fs(
        ("pred", "‘cute’"),
        ("adj", $#fset([“awfully”])$)
      )
    ])
  )]
  #v(0.2em)
  #align(right)[#text(size: 8.6pt)[（Falk 2004: 234）]]
]

代词系词被视为带 pred 的成分，带一个 predlink 补足语（见上面的 (34)），从而对这些系词句给出闭合的双层分析；而不用系词的句子则被视为简单的单层述谓（“这类句子最自然地分析为涉及一个离心 S，由非动词性成分直接述谓”（Falk 2004: 235））。对 (32a) 这样缺乏代词系词的例子的分析大致如 (37–38) 所示。在这种分析下，既出现在零系词结构又出现在代词系词结构中的非动词性述谓成分必须关联两个词汇条目：述谓性的（即次范畴化 subj 的）pred 值（用于零系词结构）是非述谓性 pred 值的词汇扩展（比较 (36) 和 (38) 中相应的 pred 值即可看出）。

#ex(37)[
  #align(center)[#cts(spread: 0.85, fs: 8.0pt, (
    [S],
    ([NP], [#w("Pnina")]),
    ([AP],
      ([AdvP],
        ([Adv], [#w("nora")]),
        ([AP], [#w("xamuda")])
      )
    )
  ))]
]

#ex(38)[
  #align(center)[#fs(
    ("tense", "pres"),
    ("subj", [
      #fs(("pred", "‘Pnina’"), ("gend", "f"), ("num", "sg"))
    ]),
    ("pred", "‘cute〈subj〉’"),
    ("adj", $#fset([“awfully”])$)
  )]
  #v(0.2em)
  #align(right)[#text(size: 8.6pt)[（Falk 2004: 235）]]
]

这一分析的一个有趣后果是，个体层面述谓与阶段层面述谓之间的区别反映在 f-结构上。个体层面述谓使用代词系词，因而关联双层分析；而阶段层面述谓（不用系词）则关联单一的简单 f-结构（Falk 2004: 236）。这种解读上的对比见 (39)。

#ex(39)[
  #text(size: 9.2pt)[希伯来语（Falk 2004: 236–237）]\
  #grid(columns: (1.5em, 1fr), column-gutter: 0.3em, row-gutter: 0.35em, align: (left + top, left + top),
    [a.], [#gl(([ha-dinozaur], [def-dinosaur]), ([hu], [pron.m.sg]), ([vsikor], [drunk.m.sg])) \ ‘那只恐龙是个酒鬼。’],
    [b.], [#gl(([ha-dinozaur], [def-dinosaur]), ([vsikor], [drunk.m.sg])) \ ‘那只恐龙喝醉了。’]
  )
]

带动词 *haya* ‘be’ 形式的系词小句在功能上等同于零系词和代词系词两种结构，如上文 (32b) 和 (33b) 所示。这意味着 *haya* 的词汇条目必须有一个可选的 pred 值（见 (40)）。因此，像 (41) 这样的句子将关联一个 c-结构和 (42)、(43) 所示的两个 f-结构分析，也就是被分析为功能歧义的。

#ex(40)[
  #grid(columns: (auto, auto, auto), column-gutter: 1.6em, align: (left + top, left + top, left + top),
    [#w("hayta")], [N],
    [#box[$((arrow.t "pred") = "‘be〈subj, predlink〉’")$] \ #box[$(arrow.t "tense") = "past"$] \ #box[$(arrow.t "subj" "gend") = "f"$] \ #box[$(arrow.t "subj" "num") = "sg"$]]
  )
  #v(0.15em)
]

#ex(41)[
  #text(size: 9.2pt)[希伯来语（Falk 2004: 227）]\
  #gl(([Pnina], [Pnina]), ([hayta], [be.pst.3f.sg]), ([nora], [awfully]), ([xamuda], [cute.f]))
  ‘普尼娜当时非常可爱。’
]

#ex(42)[
  #align(center)[#fs(
    ("tense", "past"),
    ("subj", [
      #fs(("pred", "‘Pnina’"), ("gend", "f"), ("num", "sg"))
    ]),
    ("pred", "‘cute〈subj〉’"),
    ("adj", $#fset([“awfully”])$)
  )]
  #v(0.2em)
  #align(right)[#text(size: 8.6pt)[（Falk 2004: 237）]]
]

#ex(43)[
  #align(center)[#fs(
    ("pred", "‘be〈subj, predlink〉’"),
    ("tense", "past"),
    ("subj", [
      #fs(("pred", "‘Pnina’"), ("gend", "f"), ("num", "sg"))
    ]),
    ("predlink", [
      #fs(
        ("pred", "‘cute’"),
        ("adj", $#fset([“awfully”])$)
      )
    ])
  )]
  #v(0.2em)
  #align(right)[#text(size: 8.6pt)[（Falk 2004: 237）]]
]

对于 MSA，Attia (2008) 讨论了缺乏显性系词形式的谓语性和处所系词句，并把 be 谓词与系词的缺失联系起来，将谓语补足语视为 predlink。他的观点是，形容词不能作中心语，因为主语和形容词都采用被认为是默认主格的格，而在显性系词出现时形容词将采用宾格。(44) 和 (45) 显示了这一对比。

#ex(44)[
  #text(size: 9.2pt)[现代标准阿拉伯语（Attia 2008: 94）]\
  #gl(([al-marʔat-u], [def-woman.f.sg-nom]), ([karīmat-un], [generous.f.sg-nom]))
  ‘这个女人很慷慨。’
]

#ex(45)[
  #text(size: 9.2pt)[现代标准阿拉伯语（Attia 2008: 100）]\
  #gl(([kāna], [was]), ([ar-raǧul-u], [def-man.m.sg-nom]), ([karīm-an], [generous.m.sg-acc]))
  ‘那个男人当时很慷慨。’
]

形容词与小句主语之间的一致关系，在带开放述谓补足语的双层分析（即类似提升谓词的 xcomp 分析）中，可以简单而透明地通过局部 subj 一致陈述来捕捉；但是这种机制在（闭合补足语的）predlink 分析中不可用，因为 predlink 不包含 subj。Attia (2008) 建议把一致规格关联到 c-结构规则上，如 (46) 所示，改编自 Attia (2008: 104)。

#ex(46)[
  #grid(columns: (auto, auto, auto, auto), column-gutter: 0.65em, align: (left + top, center + top, left + top, left + top),
    [#box[$"S" arrow.r$]],
    [#text(size: 7.6pt)[NP \ (↑subj)=↓]],
    [#text(size: 7.6pt)[\{ VCop \ ↑=↓ \ ε \ (↑pred)=‘null-be〈subj, predlink〉’ \ (↑tense)=pres \}]],
    [#text(size: 7.6pt)[\{ NP AP \} \ (↑predlink)=↓ \ (↓gend)=(↑subj gend) \ (↓num)=(↑subj num)]]
  )
]

在这种分析下，像 (47) 这样的简单谓语系词句的 f-结构是 (48)。

#ex(47)[
  #text(size: 9.2pt)[现代标准阿拉伯语（Attia 2008: 107）]\
  #gl(([huwa], [he]), ([ṭālib-un], [student.nom]))
  ‘他是学生。’
]

#ex(48)[
  #align(center)[#fs(
    ("pred", "‘null-be〈subj, predlink〉’"),
    ("tense", "pres"),
    ("subj", [$"pred" #h(1em) "‘he’"$]),
    ("predlink", [$"pred" #h(1em) "‘student’"$])
  )]
  #v(0.2em)
  #align(right)[#text(size: 8.6pt)[（Attia 2008: 107）]]
]

“null-be〈subj, predlink〉”分析并未在阿拉伯语系词句中被普遍采用。Alsharif (2014) 对 MSA 的无动词述谓采用单层分析，不设“null-be”pred；Alruwaili (2019) 对图赖夫阿拉伯语也是如此。在这些分析中，显性动词的缺失只与 tense=pres 相关联。Alruwaili (2019) 把等式句中的阿拉伯语代词系词（如 (49) 所示）视为 I 中的成分，其 pred 值为 ‘hi〈subj,obj〉’，但没有对这种分析选择作太多讨论。

#ex(49)[
  #text(size: 9.2pt)[图赖夫阿拉伯语（Alruwaili 2019: 109）]\
  #gl(([huda], [Huda]), ([hī], [cop.3f.sg]), ([l-mudīr-a], [def-director-f.sg]))
  ‘胡达是主任。’
]

#sec[构造状态名词短语]

关于现代希伯来语和阿拉伯语中构造状态名词（construct state nominal，或称 construct，简称 csn）的句法，已有相当多的理论文献；这一结构在这些语言的语法中具有核心重要性。这一结构如 (50)–(52) 所示，具有一系列显著特征：它是左中心语的；中心语不能有定指屈折，并可能以黏着形式（即构造状态）出现，视语言和屈折类别而定。在 MSA 中，依存语为属格。另一个关键特征是中心语—依存语结构不可被中断，因此中心语名词的任何形容词修饰语都跟随整个构造之后（包括非中心依存语本身的任何修饰语），如 (53) 所示。中心语与非中心语或依存语之间可以存在多种不同关系，包括领属、部分、亲属、同一、度量及构成等，不过该结构的范围因语言和方言而异。#fn[还存在带“种类”解读的修饰性构造，如 (i) 所示。LFG 文献中未对此作详细讨论。

  #block(breakable: false)[
  #grid(columns: (2.4em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [(i)], [#text(size: 9.2pt)[黎巴嫩阿拉伯语（Ouwayda 2012: 77）] \ #gl(([abbouʕet], [hat]), ([sherti], [cop]), size: 8.0pt, gsize: 7.2pt) \ ‘警察的那种帽子。’]
  )]
]
#ex(50)[
  #text(size: 9.2pt)[希伯来语（Falk 2007: 106）]\
  #gl(([mamlexet], [kingdom.constr]), ([norvegia], [Norway]))
  ‘挪威王国’
]

#ex(51)[
  #text(size: 9.2pt)[黎巴嫩阿拉伯语（Ouwayda 2012: 77）]\
  #gl(([sayyaret], [car.f.sg.constr]), ([l-estez], [def-teacher]))
  ‘老师的车’
]

#ex(52)[
  #text(size: 9.2pt)[叙利亚阿拉伯语（Hallman 2018: 258）]\
  #gl(([ʕamm], [uncle]), ([l-ʕrāus], [def-bride]))
  ‘新娘的叔叔’
]

#ex(53)[
  #text(size: 9.2pt)[希伯来语（Falk 2007: 106）]\
  #gl(([dodat], [aunt.constr]), ([ha-balšan], [def-linguist]), ([ha-generativi], [def-generative.m]), ([ha-zkena], [def-old.f]))
  ‘生成语言学家的老姑妈’
]

#ex(54)[
  #text(size: 9.2pt)[约旦阿拉伯语（Alhailawani 2018: 152）]\
  #gl(([bait], [mouse.m.sg]), ([il-mara], [def-woman.f.sg]), ([il-jdīd], [def-new.m.sg]))
  ‘那个女人的新房子’
]

除了 csn 之外，希伯来语和阿拉伯语方言还有分析型或自由状态属格结构，其分布与 csn 部分重叠。以下例子说明这一点（注意，各种阿拉伯语方言中有多种不同的“连接成分”）。

#ex(55)[
  #text(size: 9.2pt)[黎巴嫩阿拉伯语（Ouwayda 2012: 77）]\
  #gl(([l-sayyara], [def-car]), ([tabaʔ], [of]), ([l-estez], [def-teacher]))
  ‘老师的车’
]

#ex(56)[
  #text(size: 9.2pt)[希伯来语（Falk 2007: 104）]\
  #gl(([ha-doda], [def-aunt]), ([ha-zkena], [def-old]), ([šel], [of]), ([ha-balšan], [def-linguist]))
  ‘语言学家的老姑妈’
]

Falk (2001) 对希伯来语中包含构造的名词短语的成分结构作了细致考察，结论是：尽管 csn 具有紧密绑定的性质#fn[（中心语名词的）构造状态是一种形态音位形式，限于在该结构以及复合词中出现。]，N+领属者/依存语并不构成一个排除中心语修饰 AP 的成分；因此，为 (57) 提出的 c-结构是 (58)。#fn[Falk (2007) 假定中心语 N 的任何 PP 修饰语或论元都附加到 NP 上，并引用了 Sadler (2000) 为威尔士语 NP 结构提出的类似方案。]c-结构规则见 (59)：↓∈(↑adj) 标注用于上文脚注 9 提到的那类修饰性例子（这类例子也出现在希伯来语中，如 *bigdey yeladim* ‘clothing.constr children’（儿童服装）），与下文的讨论不直接相关。

#ex(57)[
  #text(size: 9.2pt)[希伯来语（Falk 2001: 85）]\
  #gl(([ginat], [garden(f).constr]), ([ha-more], [def-teacher(m)]), ([ha-metupax-at], [def-cared.for-f.sg]))
  ‘老师打理的花园’
]

#ex(58)[
  #align(center)[#cts(spread: 0.95, fs: 8.0pt, (
    [NP],
    ([N #linebreak() #an[$arrow.t = arrow.b$]], [#w("ginat")]),
    ([NP #linebreak() #an[$arrow.t "poss" = arrow.b$] #linebreak() #an[$arrow.t "dom" = arrow.b$]],
      ([N #linebreak() #an[$arrow.t = arrow.b$]], [#w("hamore")]),
      ([AP #linebreak() #an[$arrow.b in (arrow.t "adj")$]], [#w("hametupaxat")])
    )
  ))]
  #v(0.2em)
  #align(right)[#text(size: 8.6pt)[（Falk 2001: 85）]]
]

#ex(59)[
  #grid(columns: (auto, auto, auto, auto), column-gutter: 0.7em, align: (left + top, center + top, left + top, left + top),
    [#box[$"NP" arrow.r$]],
    [#text(size: 7.8pt)[N \ ↑=↓]],
    [#text(size: 7.8pt)[NP \ (↑dom)=↓ \ (↑poss)=↓ | ↓∈(↑adj)]],
    [#text(size: 7.8pt)[AP\* \ ↓∈(↑adj)]]
  )
  #v(0.15em)
  #align(right)[#text(size: 8.6pt)[（Falk 2001: 91）]]
]

c-结构规则标注表明：依存 NP 同时是 poss 功能和 dom 属性的值。名词被视为可选地次范畴化一个 poss，该 poss 既可以由 csn 中的依存 NP 表达，也可以由替代的自由属格结构表达。构造形式的基本性质是它与依存语形成的紧密纽带（反映在中心语名词特定变体形式的选择上）。Falk 的分析部分仿照 Wintner (2000) 在其 HPSG 分析中使用 dep 属性的做法，引入了一个与紧邻中心语之后的成分相关联的 dom 属性。因此，构造状态的中心语与依存 NP 之间的依存关系在 f-结构中得到捕捉——构造形式（且只有这种形式）选择一个 dom 属性，该属性同时还是 poss 特征的值（f-描写 (↑dom) 是一个存在约束，要求满足的 f-结构中存在 dom 属性）。构造形式不能出现在其他句法环境中。在 csn 中，整个结构的定指值从依存名词“继承”。这一点在 (60) 所示名词 *gina* ‘花园’ 的构造形式（即 *ginat*）的词汇条目中由 f-描写 (↑def)=(↑dom def) 捕捉。f-结构见 (61)。与构造形式的名词相反，自由形式名词被指定为 ¬(↑dom)。

#ex(60)[
  #grid(columns: (auto, auto, auto), column-gutter: 1.6em, align: (left + top, left + top, left + top),
    [#w("ginat")],
    [#box[$(arrow.t "pred") = "‘garden〈(poss)〉’"$] \ #box[$(arrow.t "num") = "sg"$] \ #box[$(arrow.t "gend") = "f"$] \ #box[$(arrow.t "dom")$] \ #box[$(arrow.t "def") = (arrow.t "dom" "def")$]]
  )
  #v(0.15em)
  #align(right)[#text(size: 8.6pt)[（Falk 2001: 92）]]
]

#ex(61)[
  #align(center)[#fs(
    ("pred", "‘garden〈poss〉’"),
    ("gend", "f"),
    ("num", "sg"),
    ("def", "+"),
    ("poss", [
      #fs(("case", "poss"), ("pred", "‘teacher’"), ("def", "+"), ("gend", "m"), ("num", "sg"))
    ]),
    ("dom", ""),
    ("adj", $#fset($#fs(("pred", "‘old’"))$)$)
  )]
  #v(0.2em)
  #align(right)[#text(size: 8.6pt)[（Falk 2001: 92）]]
]

希伯来语和阿拉伯语中的形容词修饰语表现出定指一致，此外还在更典型的一致特征（如 num 和 gend）上一致。在 csn 中，整个结构的定指值由 poss 或依存 NP 的定指值决定，如上文 (53)、(54) 和 (57) 所示。定指一致只需把相关的由内而外陈述（例如 ((adj ↑) def=+)）关联到定语形容词即可捕捉。

简言之，Falk (2001) 分析的核心在于词汇上区分名词的构造形式（指定为 (↑dom)）和自由形式（默认为 ¬(↑dom)），一条处理邻接要求的特殊 ps 规则，以及把依存 NP 关联到 poss 功能。注意 poss 功能的出现与构造形式的使用并不完全重合：如上所述，一些依存 NP 是 adj 而非 poss 功能，而一些 poss 功能由上文 (56) 所示的自由属格结构实现。正是由于这个原因，Falk 的说明把对依存语的要求（dom）与依存语的功能（通常为 poss）分离开来。

Falk (2007) 进一步发展了 Falk (2001) 提出的 csn 分析，更广泛地讨论了“短”领属结构（即 csn 内部的领属结构）与“长”领属结构（即 šel-PP，如上文 (56) 这样的例子）的分布。例如，虽然两种结构都可用于关系名词，但希伯来语中真正的领属通常用 *šel* 结构表达（csn 的使用限于更正式的语体）。相反，对于地点和时间段的命名，希伯来语只用短结构（见 (50)）。这里有两点主要理论发展，涉及语法功能的认定以及定指性和定指性继承的处理。

Falk (2001) 把依存 NP 的语法功能称为 poss，而 Falk (2007) 提供了一个更具细分的说明，用 ̂gf 取代这一功能。记法 ̂gf 表示 f-结构中最显著的论元（在小句 f-结构中通常是 subj）；Falk (2006) 引入这一记法，论证语法功能 subj 应分解为最显著功能（记作 ̂gf）和一个“叠加”功能 pivot——一种跨小句连接的功能。于是，在涉及关系名词的 (62) 这类例子中，依存语被视为 ̂gf（而非 poss），而叠加功能被论证为 def（取代早期说明中的 dom），如 (65) 所述通过（与 ̂gf 的）结构共享获得许可。如上所述，构造名词中的中心语名词本身不能有定指屈折，而是由领属者或 ̂gf 依存语决定整个结构的定指性。(59) 被 (63) 取代，但表达的基本上是相同的分析。#fn[(63) 中依存 NP 上的标注 (w(<∗) morphtype)=bnd 规定该 NP 的词结构的左姐妹是黏着形式。]

#ex(62)[
  #text(size: 9.2pt)[希伯来语（Falk 2007: 104）]\
  #gl(([dodat], [aunt.constr]), ([ha-balšan], [def-linguist]), ([ha-zkena], [def-old.f]))
  ‘语言学家的老姑妈’
]

#ex(63)[
  #grid(columns: (auto, auto, auto, auto), column-gutter: 0.7em, align: (left + top, center + top, left + top, left + top),
    [#box[$"NP" arrow.r$]],
    [#text(size: 7.8pt)[N \ ↑=↓]],
    [#text(size: 7.8pt)[NP \ (↑def)=↓ \ (w(<∗) morphtype)=bnd]],
    [#text(size: 7.8pt)[AP\* \ ↓∈(↑adj)]]
  )
  #v(0.15em)
  #align(right)[#text(size: 8.6pt)[（Falk 2007: 113）]]
]

#ex(64)[
  #align(center)[#fs(
    ("pred", "‘aunt〈̂gf〉’"),
    ("gend", "f"),
    ("num", "sg"),
    ("̂gf", [
      #fs(("pred", "‘teacher’"), ("def", "+"), ("num", "sg"))
    ]),
    ("adj", $#fset($#fs(("pred", "‘old’"))$)$)
  )]
  #v(0.2em)
  #align(right)[#text(size: 8.6pt)[（Falk 2001: 92）]]
]

#ex(65)[
  #align(center)[#box[$(arrow.t "def") = (arrow.t hat("gf")) thin "|" thin (arrow.t "oblcon") thin "|" thin (arrow.t "obltheme") thin "|" thin (arrow.t "oblname")$]]
  #v(0.2em)
  #align(right)[#text(size: 8.6pt)[（Falk 2007: 120）]]
]

(65) 所述的重入考虑了可以在 csn 内表达的功能范围（取代前一分析中的 poss）。像 (66) 这样的例子关联一个 oblcon 功能（同时是 def 的值）：在 csn 中可由依存名词表达的其他功能还有 oblname 和 obltheme——后者见于带主题论元的具体名词，如 (67)。

#ex(66)[
  #text(size: 9.2pt)[希伯来语（Falk 2007: 117）]\
  #gl(([kos], [cup]), ([kafe], [coffee]))
  ‘一杯咖啡’
]

#ex(67)[
  #text(size: 9.2pt)[希伯来语（Falk 2007: 122）]\
  #gl(([targumey], [translation.constr]), ([ha-odisea], [def-Odyssey]), ([šel], [of]), ([ha-sifriya], [def-library]))
  ‘图书馆对《奥德赛》的翻译’
]

#sec[混合范畴]

Falk (2001) 对希伯来语动作名词（以及更一般的 NP 结构）作了分析，并在 Falk (2007) 中进一步发展。这些论文把 (68) 这样的动作名词视为表现出通向论元的“动词性”映射，其标志是存在带 acc 标记的 obj；而其他动作名词则表现出纯名词性映射。在“动词性”动作名词中，施事论元在 csn 内（即作为“短”领属者）或在 šel-PP（“长”领属者）中实现。无论哪种情况，都论证动作名词的 c-结构是混合的。

#ex(68)[
  #text(size: 9.2pt)[希伯来语（Falk 2007: 117）]\
  #grid(columns: (1.5em, 1fr), column-gutter: 0.3em, row-gutter: 0.45em, align: (left + top, left + top),
    [a.], [#gl(([sgirat], [closure.constr]), ([ha-mankal], [def-director]), ([et], [acc]), ([ha-misrad], [def-office]), size: 8.1pt, gsize: 7.2pt) \ ‘主任关闭办公室’],
    [b.], [#gl(([ha-sgira], [def-closure]), ([šel], [of]), ([ha-mankal], [def-director]), ([et], [acc]), ([ha-misrad], [def-office]), size: 8.1pt, gsize: 7.2pt) \ ‘主任关闭办公室’]
  )
]

Falk (2001) 对 (68a) 这类例子的分析如下。该名词具有 (69) 所刻画的混合 c-结构，其中 λ 是标定范畴的函数。要满足这组约束，需要一个同时具有 NP 和 VP 投射的 c-结构，这促成了 (70) 中的 c-结构规则。与此并行的是如下假定：希伯来语动作名词具有规格 (↑poss)=(↑subj)，因此对于像 (68a) 这样的宾格希伯来语动作名词，产生 (71) 中的 f-结构（基于 Falk 2001 对 csn 内依存 NP 的处理）。“动词性”动作名词 f-结构的根本洞见在于：它们有动词性论元结构映射（例如映射到 subj 和 obj），但把 subj 实现为 poss。#fn[(68b) 的论元映射与此类似，只是不会有 dom 特征，因为 poss 不在 csn 内实现。]Falk 为“动词性”动作名词提出的 c-结构见 (72)。#fn[作为技术附注，注意尽管这是混合范畴分析，根据扩展中心语的标准定义（Bresnan et al. 2016: 136），N 并不是 VP 的扩展中心语，因为中间隔着支配 csn 的 NP 节点；Falk (2001, 2007) 未讨论这一问题。]

#ex(69)[
  #grid(columns: (auto,), row-gutter: 0.35em,
    [#box[$(arrow.t "pred") = "‘close〈〈x, y〉v〉n’"$]],
    [#box[$v: "VP" in lambda(phi^(-1)(arrow.t))$]],
    [#box[$n: "NP" in lambda(phi^(-1)(arrow.t))$]]
  )
  #v(0.15em)
  #align(right)[#text(size: 8.6pt)[（Falk 2001: 96）]]
]

#ex(70)[
  #grid(columns: (auto, auto, auto), column-gutter: 0.8em, align: (left + top, center + top, left + top),
    [#box[$"NP" arrow.r$]],
    [#text(size: 7.8pt)[NP \ ↑=↓]],
    [#text(size: 7.8pt)[VP \ ↑=↓]]
  )
  #v(0.15em)
  #align(right)[#text(size: 8.6pt)[（Falk 2001: 94）]]
]

#ex(71)[
  #align(center)[#fs(
    ("pred", "‘close〈〈x,y〉v〉n’"),
    ("gend", "f"),
    ("num", "sg"),
    ("def", "+"),
    ("dom", [
      #fs(("pred", "‘director’"), ("def", "+"), ("gend", "m"), ("num", "sg"))
    ]),
    ("poss", ""),
    ("subj", ""),
    ("obj", [$"pred" #h(1em) "‘office’"$])
  )]
  #v(0.2em)
  #align(right)[#text(size: 8.6pt)[（Falk 2001: 96）]]
]

#ex(72)[
  #align(center)[#cts(spread: 1.0, fs: 8.0pt, (
    [NP],
    ([NP],
      ([N], [#w("sgirat")]),
      ([NP], [#w("hamankal")])
    ),
    ([VP],
      ([KP],
        ([K], [#w("et")]),
        ([NP], [#w("hamisrad")])
      )
    )
  ))]
]

除了“动词性”映射（带 acc 标记的 obj）之外，希伯来语动作名词还可以如 (73) 那样实现其论元。在 (73a) 中，arg2 或主题是构造状态名词中的依存 NP，因此对应于 poss（依 Falk 2001 的分析）。这一变体具有纯名词性映射，其中另一个论元（如果出现）是 obl。因此 pred 值如 (74) 所示。

#ex(73)[
  #text(size: 9.2pt)[希伯来语（Falk 2001: 94, 118）]\
  #grid(columns: (1.5em, 1fr), column-gutter: 0.3em, row-gutter: 0.45em, align: (left + top, left + top),
    [a.], [#gl(([sgirat], [closure.constr]), ([ha-misrad], [def-office]), ([alyedey], [by]), ([ha-mankal], [det-director]), size: 8.1pt, gsize: 7.2pt)],
    [b.], [#gl(([ha-sgira], [def-closure]), ([šel], [of]), ([ha-misrad], [def-office]), ([alyedey], [by]), ([ha-mankal], [det-director]), size: 8.1pt, gsize: 7.2pt) \ ‘由主任关闭办公室’]
  )
]

#ex(74)[
  #align(center)[#box[$(arrow.t "pred") = "‘close〈(oblag), poss〉’"$]]
  #v(0.15em)
  #align(right)[#text(size: 8.6pt)[（Falk 2001: 97）]]
]

纯名词性变体同样具有混合 c-结构的证据来自由它能被 AdvP 以及 AP 修饰这一点，如 (75) 所示。#fn[虽然讨论较少，Falk (2001) 也提供了显示动词性变体（其 poss/subj 表达为 šel PP）可受 AP 修饰以及可受 AdvP 修饰的例子。]

#ex(75)[
  #text(size: 9.2pt)[希伯来语（Falk 2001: 98）]\
  #grid(columns: (1.5em, 1fr), column-gutter: 0.3em, row-gutter: 0.45em, align: (left + top, left + top),
    [a.], [#gl(([ibud], [processing]), ([ha-kolot], [def-votes]), ([yadanit], [manually]), ([alyedey], [by]), ([ha-mumxim], [def-experts]), size: 8.1pt, gsize: 7.2pt)],
    [b.], [#gl(([ibud], [processing]), ([ha-kolot], [def-votes]), ([ha-yadani], [def-manual]), ([alyedey], [by]), ([ha-mumxim], [def-experts]), size: 8.1pt, gsize: 7.2pt) \ ‘专家对选票的手工处理’]
  )
]

总之，Falk 论证希伯来语中的“动词性”和“名词性”动作名词都具有混合 c-结构。在 Falk (2001) 中，在 csn 名词内实现为依存语（或在“长”领属情况下实现为 šel 短语）的 NP 被分析为 poss，从而得到 (76) 所示的动作名词映射。Falk (2007) 对 csn 关联的语法功能范围发展了更细分的观点，如上一节所讨论，从而得到 (77) 所示动作名词的映射。

#ex(76)[
  #table(
    columns: (auto, auto, auto),
    stroke: (x, y) => (top: if y == 0 { 0.7pt } else if y == 1 { 0.5pt } else { 0pt }, bottom: if y == 0 { 0.5pt } else { 0pt }),
    inset: 5pt,
    align: left + horizon,
    text(size: 8.3pt, weight: "bold")[次范畴化], text(size: 8.3pt, weight: "bold")[附加功能（在 csn 中）], text(size: 8.3pt, weight: "bold")[词汇描写（来自 ps 规则）],
    text(size: 8.3pt)[动词性映射], text(size: 8.3pt)[〈subj, obj〉], text(size: 8.3pt)[poss=dom \ subj=poss],
    text(size: 8.3pt)[名词性映射], text(size: 8.3pt)[〈oblag, poss〉], text(size: 8.3pt)[poss=dom]
  )
]

#ex(77)[
  #table(
    columns: (auto, auto, auto),
    stroke: (x, y) => (top: if y == 0 { 0.7pt } else if y == 1 { 0.5pt } else { 0pt }, bottom: if y == 0 { 0.5pt } else { 0pt }),
    inset: 5pt,
    align: left + horizon,
    text(size: 8.3pt, weight: "bold")[次范畴化], text(size: 8.3pt, weight: "bold")[附加功能], text(size: 8.3pt, weight: "bold")[词汇描写（来自 ps 规则）],
    text(size: 8.3pt)[动词性映射], text(size: 8.3pt)[〈̂gf, obj〉], text(size: 8.3pt)[̂gf=def],
    text(size: 8.3pt)[名词性映射], text(size: 8.3pt)[〈oblag, ̂gf〉], text(size: 8.3pt)[̂gf=def]
  )
]

LFG 文献对相应的阿拉伯语 NP（以 *maṣdar* 为中心语）的详细讨论相对较少。MSA 例子 (78) 和 (79) 分别说明“动词性”和“名词性”映射。#fn[(78) 中宾格的出现通常被认为表明这一结构具有混合范畴地位，其中“带动词性标记”的依存语出现在 VP 节点内。]

#ex(78)[
  #text(size: 9.2pt)[现代标准阿拉伯语（Börjars et al. 2015: 49）]\
  #gl(([ʔakl-u], [eat.msd-nom]), ([l-walad-i], [def-boy-gen]), ([it-tufāhat-a], [def-apple-acc]))
  ‘男孩吃那个苹果’
]

#ex(79)[
  #text(size: 9.2pt)[现代标准阿拉伯语（Börjars et al. 2015: 55）]\
  #gl(([ʔakl-u], [eat.msd-nom]), ([l-walad-i], [def-boy-gen]), ([as-sarīʕ-u], [def-fast-nom]), ([li-t-tufāhat-i], [of-def-apple-gen]))
  ‘男孩快速地吃那个苹果’
]

在讨论 MSA 中以 *maṣdar* 为中心语的结构中的否定时，Alsharif (2014) 采用了 Falk (2001) 把 csn 依存语分析为 poss（与 dom 特征重入）的做法，并对中心语 N 为 *maṣdar* 的情况使用附加功能等式 poss=subj，以及混合范畴 c-结构（至少对“动词性”*maṣdar* 结构如此）。然而他主张一种把 csn 识别为成分、排除任何形容词修饰语的结构，如 (81) 所示（与上文 Falk 的 (59) 相反）。Börjars et al. (2015) 提供了来自 MSA 的一致关系数据支持同一结论。

#ex(80)[
  #text(size: 9.2pt)[现代标准阿拉伯语（Alsharif 2014: 291）]\
  #gl(([kitābat-u], [write.msd-nom]), ([l-walad-i], [def-boy-gen]), ([l-jamīlat-u], [def-beautiful-nom]))
  ‘男孩漂亮的书写’
]

#ex(81)[
  #align(center)[#cts(spread: 0.85, fs: 8.2pt, (
    [N′],
    ([N′],
      ([N], [#w("kitābat-u")]),
      ([NP], [#w("l-walad-i")])
    ),
    ([AP], [#w("l-jamīlat-u")])
  ))]
]

与 Falk (2001, 2007) 对希伯来语动作名词发展的混合范畴分析不同，Börjars et al. (2015) 提出纯名词性的 c-结构，反映 *maṣdar* 具有名词性形态句法并可能具有 NP 的外部分布这一事实。及物“动词性”*maṣdar* 中的 gen 和 acc NP 都是 N 的姐妹——其思路本质上是：在“动词性”映射情况下把包含 cs 的成分扩展到包括 acc 宾语（本规则中所有右侧范畴均解释为可选）。#fn[Börjars et al. (2015) 未对构造状态名词的一般情况提供（来自属格依存语的）定指性继承分析。对于本文所关注的 MSA 以 *maṣdar* 为中心语的结构，他们在 *maṣdar* 的词汇条目中假定等式 (↑def)=(↑subj def)。] (79) 中的名词性结构层级更强：li-PP（对应动词“吃”的第二个论元）在结构中较高层的 NP 成分上作为 obl 附加，AP 也通过递归的 NP → NP XP 规则作为附加语获得许可。

#ex(82)[
  #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.6em, align: (left + top, center + top, left + top, left + top, left + top),
    [#box[$"NP" arrow.r$]],
    [#text(size: 7.4pt)[N \ ↑=↓]],
    [#text(size: 7.4pt)[NP \ (↓case)=gen \ (↑subj)=↓]],
    [#text(size: 7.4pt)[NP \ (↓case)=acc \ (↑obj)=↓]],
    [#text(size: 7.4pt)[NP \ (↓case)=acc \ (↑objθ)=↓]]
  )
  #v(0.15em)
  #align(right)[#text(size: 8.6pt)[（Börjars et al. 2015: 53）]]
]

Lowe (2020) 指出了这一分析在实证上的一些问题，尤其是关于确保名词性 *maṣdar* 结构中任何 AP 和 AdvP 修饰语的正确顺序，以及排除形容词修饰语出现在“动词性”*maṣdar* 结构中的问题；他还从理论层面提出异议。他主张一种混合范畴结构的路径，其中内部句法（而非形态句法或外部分布）被视为句法范畴化的充分标准。这导致对两种 *maṣdar* 结构都采用混合投射（VP 支配 NP）分析（VP 节点的动因是“动词性”映射下存在 obj，以及“名词性”和“动词性”映射下都可以有状语修饰语）。他提出的结构 (84) 和 (86) 以 VP 节点为根，尽管这些结构的外部分布具有名词性质。#fn[为解决这一问题，Lowe (2020: 333) 提出在短语结构规则中使用复杂范畴 V[msd] 和一个元范畴，以捕捉 NP 与以 *maṣdar* 为中心语的 VP 之间的分布相似性。回忆一下，元范畴标签本身并不在树表征中产生节点，只是一种缩写手段。

  #grid(columns: (2.4em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [(i)], [#box[$"NomP" equiv { "NP" thin "|" thin "VP"["msd"] }$] \ #text(size: 8.6pt)[（Lowe 2020: 333）]]
  )]

#ex(83)[
  #text(size: 9.2pt)[现代标准阿拉伯语（Börjars et al. 2015: 49）]\
  #gl(([tansīq-u], [arrange.msd-nom]), ([=hā], [her]), ([iz-zuhōr-a], [def-flowers-acc]), ([muʔaχχaran], [recently]), size: 8.1pt, gsize: 7.2pt)
  ‘她最近安排那些花’
]

#ex(84)[
  #align(center)[#cts(spread: 0.82, fs: 7.8pt, (
    [VP],
    ([VP #linebreak() #an[$arrow.t = arrow.b$]],
      ([NP #linebreak() #an[$arrow.t = arrow.b$]],
        ([N #linebreak() #an[$arrow.t = arrow.b$]], [#w("tansīqu")]),
        ([NP #linebreak() #an[$(arrow.t "subj") = arrow.b$]],
          ([pro #linebreak() #an[$arrow.t = arrow.b$]], [#w("hā")])
        )
      ),
      ([(V) #linebreak() #an[$arrow.t = arrow.b$]]),
      ([NP #linebreak() #an[$(arrow.t "obj") = arrow.b$]], [#w("iz-zuhōra")])
    ),
    ([AdvP #linebreak() #an[$arrow.b in (arrow.t "adj")$]], [#w("muʔaχχaran")])
  ))]
]

#ex(85)[
  #text(size: 9.2pt)[现代标准阿拉伯语（Börjars et al. 2015: 55）]\
  #gl(([tansīq-u], [arrange.msd-nom]), ([=hā], [her]), ([il-mutqan-u], [def-perfect-nom]), ([li-z-zuhōr-i], [of-def-flowers-gen]), ([muʔaχχaran], [recently]), size: 8.1pt, gsize: 7.2pt)
  ‘她最近完美地安排那些花’
]

#ex(86)[
  #align(center)[#cts(spread: 0.82, fs: 7.8pt, (
    [VP],
    ([VP #linebreak() #an[$arrow.t = arrow.b$]],
      ([NP #linebreak() #an[$arrow.t = arrow.b$]],
        ([N #linebreak() #an[$arrow.t = arrow.b$]], [#w("tansīqu")]),
        ([NP #linebreak() #an[$(arrow.t "subj") = arrow.b$]],
          ([pro #linebreak() #an[$arrow.t = arrow.b$]], [#w("hā")])
        ),
        ([AdjP #linebreak() #an[$arrow.b in (arrow.t "adj")$]], [#w("il-mutqanu")])
      ),
      ([(V) #linebreak() #an[$arrow.t = arrow.b$]]),
      ([PP #linebreak() #an[$(arrow.t "obl") = arrow.b$]], [#w("li-z-zuhōri")])
    ),
    ([AdvP #linebreak() #an[$arrow.b in (arrow.t "adj")$]], [#w("muʔaχχaran")])
  ))]
]

#sec[否定]

MSA 中的句子否定由助词 *mā*、*lā*、*lan*、*lam* 以及可屈折形式 *laysa* 表达，后者与动词性谓语和非动词性谓语同现（见 (87) 和 (88)）。*laysa*（及其屈折变体）给出现在时解读，在主语之前时表现部分一致，在主语之后时表现完全一致，是典型动词行为。据此，Alsharif & Sadler (2009) 把 *laysa* 视为 I 中的否定（现在时）时态动词性成分。

#ex(87)[
  #text(size: 9.2pt)[现代标准阿拉伯语（Alsharif & Sadler 2009: 10）]\
  #grid(columns: (1.5em, 1fr), column-gutter: 0.3em, row-gutter: 0.35em, align: (left + top, left + top),
    [a.], [#gl(([al-awlad-u], [the-boys-nom]), ([lays-ū], [neg-3m.pl]), ([ya-ktub-ūn], [3m-write.ipfv-3m.pl-ind])) \ ‘男孩们不写字。’],
    [b.], [#gl(([lays-a], [neg-3m.sg]), ([al-awlad-u], [the-boys-nom]), ([ya-ktub-ūn], [3m-write.ipfv-3m.pl-ind])) \ ‘男孩们不写字。’]
  )
]

#ex(88)[
  #text(size: 9.2pt)[现代标准阿拉伯语（Benmamoun 2000: 53）]\
  #gl(([laysa], [neg.3m.sg]), ([ʔah̬ii], [brother.my]), ([muʕallim-an.], [teacher-acc]))
  ‘我兄弟不是老师。’
]

助词 *lā*、*lam* 和 *lan* 严格与动词邻接，并且不与主语表现一致。*lā* 与直陈式未完成体动词同现，*lam* 与祈使式（jussive）未完成体同现表示过去否定，*lan* 与虚拟式未完成体同现表示将来否定：因此 *lam* 和 *lan* 是携带时间信息的否定助词。

#ex(89)[
  #text(size: 9.2pt)[现代标准阿拉伯语（Benmamoun 2000: 95）]\
  #grid(columns: (1.5em, 1fr), column-gutter: 0.3em, row-gutter: 0.35em, align: (left + top, left + top),
    [a.], [#gl(([ṭ-ṭullāb-u], [the-students]), ([laa], [neg]), ([ya-drus-uu-n], [3m-study.ipfv-3m.pl-ind]), size: 8.0pt, gsize: 7.2pt) \ ‘学生们不学习/不在学习。’],
    [b.], [#gl(([lan], [neg.fut]), ([ya-ḏhab-a], [3m-go.ipfv-m.sg.sbjv]), ([ṭ-ṭullāb-u], [the-students-nom])) \ ‘学生们将不去。’],
    [c.], [#gl(([ṭ-ṭullāb-u], [the-students-nom]), ([lam], [neg.pst]), ([ya-ḏhab-uu], [3m-go.ipfv-m.pl.juss])) \ ‘学生们没有去。’]
  )
]

Alsharif & Sadler (2009) 把这些否定助词分析为 Toivonen (2003) 意义上的 I 类非投射词（记作 ̂I），与紧随其后的动词性成分构成一个小结构。非投射词的概念捕捉了 Neg+V 序列不可中断的性质，但仍把否定标记和动词视为独立的形态词。助词 *lam* 和 *lan* 分别贡献 past 和 fut 时态值（并选择从属语气的（无时态）动词形式），而 *lā* 不能与过去时同现。否定助词 *lan* 也可以作为 V 下的非投射词出现，此时它贡献的不是 fut 而是 prosp 体貌。他们考察了这些否定助词与 MSA 中简单时态和复合时态的互动。#fn[这一路径采用带有布尔值属性 past 和 fut 的复杂时态特征，因为某些迂说动词形式具有组合性质。例如，将来时可以通过把未完成体直陈式（原本获得现在时解读）与动词前助词 *sawfa* 组合（如 (i)）迂说地构成，因此未完成体直陈式关联（欠指定的）tense past=−。

  #grid(columns: (2.4em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [(i)], [#text(size: 9.2pt)[现代标准阿拉伯语（Fassi Fehri 1993: 82）] \ #gl(([sawfa], [fut]), ([lā], [neg]), ([y-aḥdur-u], [3m-present.ipfv-3m.sg.ind]), size: 8.0pt, gsize: 7.2pt) \ ‘他不会来。’]
  )]

#ex(90)[
  #grid(columns: (auto, auto, auto), column-gutter: 0.7em, align: (left + top, center + top, left + top),
    [#box[Î →]],
    [#text(size: 7.8pt)[I \ ↑=↓]],
    [#text(size: 7.8pt)[I \ ↑=↓]]
  )
  #v(0.15em)
  #align(right)[#text(size: 8.6pt)[（Alsharif & Sadler 2009: 14）]]
]

#ex(91)[
  #grid(columns: (auto, auto, auto), column-gutter: 1.5em, align: (left + top, left + top, left + top),
    [#w("lam")], [#box[$hat("I")$]],
    [#box[$(arrow.t "tense" "past") = +$] \ #box[$(arrow.t "pol") = "neg"$] \ #box[(↑mood) =\_c ‘juss’]]
  )
  #v(0.15em)
  #align(right)[#text(size: 8.6pt)[（Alsharif & Sadler 2009: 16）]]
]

至于 MSA 的 *mā*，这个句子否定标记出现在动词性和非动词性谓语的句子中。它总是位于谓语之前，但不要求与谓语紧邻。Alsharif (2014) 论证它是一个否定补足语化成分（阿拉伯语有一系列相当丰富的补足语化助词），因此 (92) 关联 (94) 所示的 c-结构。

#ex(92)[
  #text(size: 9.2pt)[现代标准阿拉伯语（Alsharif 2014: 169）]\
  #gl(([mā], [neg]), ([qal-a], [say.pfv-3m]), ([maher-un], [Maher-nom]), ([l-ħaqq-a], [def-truth-acc]))
  ‘马希尔没有说真话。’
]

#ex(93)[
  #text(size: 9.2pt)[现代标准阿拉伯语（Alsharif 2014: 132）]\
  #gl(([mā], [neg]), ([mohammad-un], [Mohammad-nom]), ([kātib-un], [writer-nom]))
  ‘穆罕默德不是作家。’
]

#ex(94)[
  #align(center)[#cts(spread: 0.85, fs: 8.0pt, (
    [C′],
    ([C #linebreak() #an[$arrow.t = arrow.b$]], [#w("mā")]),
    ([IP #linebreak() #an[$arrow.t = arrow.b$]],
      ([I′],
        ([I], [#w("qala")]),
        ([S],
          ([NP #linebreak() #an[$(arrow.t "subj") = arrow.b$]], [#w("maher-un")]),
          ([VP],
            ([NP #linebreak() #an[$(arrow.t "obj") = arrow.b$]], [#w("l-ħaqq-a")])
          )
        )
      )
    )
  ))]
]

Alsharif (2014) 采纳这样一种看法：*mā* 除了标记否定外，还可能标记某种对比焦点（参见 Ouhalla 1993 和 Benmamoun 2000 等），并进一步论证在 (95) 这样的例子中，紧跟在否定补足语化成分之后的焦点成分位于 [Spec,IP]（在 (95) 中是 PP *bi-s-sikkīn-i*）（因此这一位置必须容纳各种话语功能，包括 subj）。

#ex(95)[
  #text(size: 9.2pt)[现代标准阿拉伯语（Alsharif 2014: 173）]\
  #gl(([mā], [neg]), ([bi-s-sikkīn-i], [p-def-knife-gen]), ([jaraħ-a], [wound.pfv-3m.sg]), ([χālid-un], [Khalid-nom]), ([bakr-an], [Bakr-acc]), size: 8.2pt, gsize: 7.3pt)
  ‘哈立德不是用刀伤到巴克尔。’
]

阿拉伯语方言通常在动词中心语小句中使用 *mā* 表示否定，并使用一组把 *m-* 与代词词缀组合的形式表示非动词句的句子否定。#fn[许多伪动词形式与动词否定同现，如 (i)，其中 *l-* 的字面介词意义为“到”，这表明它们从原有范畴重新分析为动词范畴的过程已经相当深入。

  #grid(columns: (2.4em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [(i)], [#text(size: 9.2pt)[图赖夫阿拉伯语（Alruwaili 2019: 121）] \ #gl(([ṭ-ṭullāb], [def-student.plm]), ([mā], [neg]), ([l-hum], [have-3m.pl.gen]), ([χaṣam], [discount]), size: 8.0pt, gsize: 7.2pt) \ ‘学生们没有折扣。’]
  )]

各地方言之间有一个重大分野（大致在东部与西部之间），即它们是使用单一否定成分还是二分否定：后者把一个 *m-* 形式与第二个标记 *-š/-x* 组合，该标记源于古典阿拉伯语中对应 *šayʔ* ‘东西’ 的较早形式的语法化。

(96) 所示的方言动词否定标记 *mā* 在 Alsharif (2014)（希贾济）和 Alruwaili (2019)（图赖夫阿拉伯语）中被视为非投射词，即严格邻接动词性成分出现的句法成分。#fn[显然，对某些其他方言来说，否定标记的词缀分析或许也是合适的。]

#ex(96)[
  #text(size: 9.2pt)[图赖夫阿拉伯语（Alruwaili 2019: 162）]\
  #gl(([ʕali], [Ali]), ([mā], [neg]), ([kitɛb], [write.pfv.3m.sg]), ([l-wāǧib], [def-homework]))
  ‘阿里没有写作业。’
]

#ex(97)[
  #grid(columns: (1fr, 1fr), column-gutter: 0.8em, align: (center + bottom, right + bottom),
    [#cts(spread: 0.8, fs: 8.2pt, (
      [Î],
      ([Neg #linebreak() #an[$arrow.t = arrow.b$]], [#w("mā")]),
      ([I #linebreak() #an[$arrow.t = arrow.b$]], [#w("kitɛb")])
    ))],
    [#text(size: 8.6pt)[图赖夫阿拉伯语（Alruwaili 2019: 162）]]
  )
]

Alruwaili (2019) 表明 *mā* 在复合时态中可以出现在助动词（*kān* ‘be.pfv’）或词汇动词之前（因此可以与 I 或 V 构成小结构），并论证支持三分支规则 (99)，因为否定词与 tense/aspect 助词 *rāħ* 同现时必须位于其前。作为句子否定标记，*mā* 指定 eneg=+（事件性否定，见 Przepiórkowski & Patejuk 2015）。

#ex(98)[
  #text(size: 9.2pt)[图赖夫阿拉伯语（Alruwaili 2019: 166）]\
  #gl(([huda], [Huda]), ([mā], [neg]), ([rāħ], [fut]), ([t-sāfar], [3f.sg-travel.ipfv]), ([bukra], [tomorrow]), size: 8.2pt, gsize: 7.3pt)
  ‘胡达明天不会出行。’
]

#ex(99)[
  #grid(columns: (auto, auto, auto, auto), column-gutter: 0.7em, align: (left + top, center + top, left + top, left + top),
    [#box[$"I′" arrow.r$]],
    [#text(size: 7.8pt)[Neg \ ↑=↓]],
    [#text(size: 7.8pt)[I \ ↑=↓]],
    [#text(size: 7.8pt)[I \ ↑=↓]]
  )
]


(100) 的例子说明了用于非动词性谓语（以及等式句）的句子否定标记。Alsharif (2014) 和 Alruwaili (2019) 都把这个标记（及其屈折变体）视为否定系词（(101) 的词汇条目取自 Alruwaili 2019: 170）。

#ex(100)[
  #text(size: 9.2pt)[图赖夫阿拉伯语（Alruwaili 2019: 169）]\
  #gl(([huda], [Huda]), ([mū/mahi], [neg.cop/neg.cop.3f.sg]), ([fi], [in]), ([l-bēt], [def-house]))
  ‘胡达不在屋里。’
]

#ex(101)[
  #grid(columns: (auto, auto, auto), column-gutter: 1.5em, align: (left + top, left + top, left + top),
    [#w("mū")], [I],
    [#box[$(arrow.t "eneg") = +$] \ #box[$"VP" in.not "CAT"(arrow.t)$] \ #box[$(arrow.t "tense") = "pres"$]]
  )
  #v(0.15em)
  #align(right)[#text(size: 8.6pt)[图赖夫阿拉伯语（Alruwaili 2019: 170）]]
]

Camilleri & Sadler (2017a) 考察马耳他语的句子否定以及一组否定敏感不定词项（n-词，nsi）在马耳他语中的句法行为。与许多阿拉伯语西部方言一样，马耳他语是一种二分否定语言，如 (102) 中双重标记 ma ...-x 所示。从共时角度看，他们论证在马耳他语中由 *m-/ma* 实现否定，而 *-x* 本质上属于某种 nsi。带动词性谓语和非动词性谓语（包括主动分词）的小句的句子否定策略分别如 (102) 和 (103) 所示。

#ex(102)[
  #text(size: 9.2pt)[马耳他语（Camilleri & Sadler 2017a: 147）]\
  #gl(([Ma], [neg]), ([qraj-t-x], [read.pfv-1sg-neg]), ([il-ktieb.], [def-book]))
  ‘我没有读那本书。’
]

#ex(103)[
  #text(size: 9.2pt)[马耳他语（Camilleri & Sadler 2017a: 147）]\
  #gl(([Mhux], [neg.3m.sg.neg]), ([∼], [∼]), ([mhumiex], [neg.3pl.neg]), ([sejr-in.], [go.act.ptcp-pl]))
  ‘他们不打算去。’
]

该文提出对出现在否定句中的 *xejn* ‘任何东西’ 系列否定不定词（包括 *ħadd* ‘无人’、*ebda* ‘无（一）’ 和 *imkien* ‘无处’）的分析。(104) 中的例子表明，无论 n-词相对于谓词的线性顺序如何，都需要否定标记 *ma* 来表达句子否定。这一行为以及这些 n-词可以提供否定片段回答的事实，支持如下观点：马耳他语是严格否定协和语言，这些不定词是简单的 nci。然而，尽管马耳他语使用二分（ma ...-x）否定策略（如上文 (102) 所示），*-x* 实际上在同一小句中与这些 n-词不相容，如 (105) 所示。

#ex(104)[
  #text(size: 9.2pt)[马耳他语（Camilleri & Sadler 2017a: 150）]\
  #grid(columns: (1.5em, 1fr), column-gutter: 0.3em, row-gutter: 0.35em, align: (left + top, left + top),
    [a.], [#gl(([Ilbieraħ], [yesterday]), ([ħadd], [no.one]), ([\*(ma)], [neg]), ([ġie.], [come.pfv.3m.sg])) \ ‘昨天没有人来。’],
    [b.], [#gl(([Ilbieraħ], [yesterday]), ([\*(ma)], [neg]), ([ġie], [come.pfv.3m.sg]), ([ħadd.], [no.one])) \ ‘昨天没有人来。’]
  )
]

#ex(105)[
  #text(size: 9.2pt)[马耳他语（Camilleri & Sadler 2017a: 151）]\
  #gl(([It-tifla], [def-girl]), ([ma], [neg]), ([ra-t(\*-x)], [see.pfv-3f.sg-x]), ([xejn.], [nothing]))
  ‘那个女孩什么都没看见。’
]

在马耳他语中，n-词的长距离允准是合规的（取决于从句的性质），如 (106) 所示，并且同样观察到与后缀 *-x* 的不相容。#fn[作为 (106) 的替代，二分否定加一个肯定代词形式（在 (106) 中把 *xejn* ‘任何东西’ 换成 *xi haǧa* ‘某物’）也是合乎语法的，且保持相同解读。]

#ex(106)[
  #text(size: 9.2pt)[马耳他语（Camilleri & Sadler 2017a: 153）]\
  #gl(([Ma], [neg]), ([smaj-t], [hear.pfv-1sg]), ([li], [comp]), ([qal-u], [say.pfv.3-pl]), ([li], [comp]), ([qal-t-i-l-hom], [say.pfv-3f.sg-epent.vwl-dat-3pl]), ([li], [comp]), ([għand-hom], [have-3pl.gen]), ([j-i-xtr-u], [3-frm.vwl-buy.ipfv-pl]), ([xejn.], [nothing]), size: 7.8pt, gsize: 6.9pt, gutter: 0.22em)
  ‘我没听说他们说，她告诉他们必须买任何东西。’
]

Camilleri & Sadler (2017a) 论证像 *xejn* 这样的 n-词代词形式实际上并不只是简单的 nci，而具有弱 npi 的更广分布；这一观点得到如下事实的支持：它们出现在一系列非真值性语境中，如 (107) 所示；而且与 nci 不同，它们不限于否定或反真值性语境。同样，二分否定的 *-x* 也具有 npi 的更广分布，出现在包括条件句、疑问句、反问句、嵌入疑问句和反事实句在内的一系列语境中。

#ex(107)[
  #text(size: 9.2pt)[马耳他语（Camilleri & Sadler 2017a: 154）]\
  #gl(([Kil-t], [eat.pfv-2sg]), ([xejn], [nothing]), ([ċikkulata?], [chocolate]))
  ‘你吃巧克力了吗？’
]

作为分析的一部分，他们提出了一种针对阿拉伯语方言中二分否定的路径（主要见于从黎凡特向西到摩洛哥的方言）。*ma* 和 *-x* 的分布既存在依存关系，也存在本质的不对称：*ma* 实现句子否定，但要求在适当域内存在 *-x* 或一个或多个 nci 项；而 *-x* 本身与同一域内（其他）nci 项不相容。遵循 Przepiórkowski & Patejuk (2015)，Camilleri & Sadler (2017a) 提出 *ma* 引入一个 eneg 特征。由于 *ma* 不能单独出现，它还引入一个约束等式，要求适当域内有一个带正值 nvm（非真值性标记）特征的成分；这可以由严格局部的 *-x* 满足，也可以由一定域内 N-系列中的 nci 项满足。#fn[由于 *-x* 和 N-系列代词形式都出现在更广的非真值性语境中，不能简单地把它们关联到一个限制其只出现在含 eneg=+ 语境中的由内而外陈述。]*ma* 的词汇条目见 (108)。第一行给出句子否定特征 eneg 的一个值，把 eneg 视为具有实例化值的特征，其后果是它必须被唯一贡献，即只表达一次。稍显复杂的不确定性陈述要求：要么局部 f-结构中有特征 nvm=+（由 *-x* 引入，见例 (102) 和 (109) 中 *-x* 的条目），要么由功能不确定性路径所指定的域中的某个依存语被指定为 nvm=+（例如 (104a)、(106)，其中 nvm=+ 与一个 n-词依存语相关联，见 (110) 中 *xejn* 的条目）。该路径排除了 *ma* 在从属否定域中由 nvm=+ 依存语满足其要求的可能，从而排除 (111)。非真值性词缀 *-x* 定义 nvm=+，并且与任何局部的或更深嵌入的依存语上的 nvm=+ 不相容（除非该依存语本身位于标为 eneg=+ 的 f-结构内），从而排除 (112)。N-系列词的条目只是在局部 f-结构中定义 nvm 特征，如 (110) 所示。

#ex(108)[
  #grid(columns: (auto, auto, auto), column-gutter: 1.4em, align: (left + top, left + top, left + top),
    [#w("ma")], [eneg],
    [#box[(↑eneg) = +\_] \ #box[(↑\{xcomp|comp|adj\}\* gf+ nvm) | (↑nvm) =\_c +] \ #box[¬(→eneg)]]
  )
  #v(0.15em)
  #align(right)[#text(size: 8.6pt)[（Camilleri & Sadler 2017a: 159）]]
]

#ex(109)[
  #grid(columns: (auto, auto, auto), column-gutter: 1.4em, align: (left + top, left + top, left + top),
    [#w("-x")], [],
    [#box[(↑nvm) = +] \ #box[¬(↑\{xcomp|comp|adj\}\* gf+ nvm) = +] \ #box[¬(→eneg)]]
  )
  #v(0.15em)
  #align(right)[#text(size: 8.6pt)[（Camilleri & Sadler 2017a: 159）]]
]

#ex(110)[
  #grid(columns: (auto, auto, auto), column-gutter: 1.4em, align: (left + top, left + top, left + top),
    [#w("xejn")], [n],
    [#box[(↑nvm) = +]]
  )
  #v(0.15em)
  #align(right)[#text(size: 8.6pt)[（Camilleri & Sadler 2017a: 159）]]
]

#ex(111)[
  #text(size: 9.2pt)[马耳他语（Camilleri & Sadler 2017a: 159）]\
  #gl(([\*Ma], [neg]), ([semma], [say.pfv.3m.sg]), ([li], [comp]), ([ma], [neg]), ([ra-x], [see.pfv.3m.sg-x]), ([li], [comp]), ([darb-u], [injure.pfv.3-pl]), ([lil], [acc]), ([ebda], [some]), ([raġel.], [man]), size: 8.0pt, gsize: 7.1pt)
  ‘他没说，他没看见他们伤了任何男人。’
]

#ex(112)[
  #text(size: 9.2pt)[马耳他语（Camilleri & Sadler 2017a: 159）]\
  #gl(([\*It-tifla], [def-girl]), ([ma], [neg]), ([ra-t-x], [see.pfv-3f.sg-x]), ([xejn.], [nothing]))
  意图解读：‘那个女孩什么都没看见。’
]

像 (106) 这样的例子将具有 (113) 所示意的 f-结构（Camilleri & Sadler 2017a: 161）。

#ex(113)[
  #align(center)[#fs(
    ("eneg", "+"),
    ("pred", "‘hear〈subj,comp〉’"),
    ("comp", $#fs(
      ("pred", "…"),
      ("comp", $#fs(
        ("pred", "‘buy〈subj,obj〉’"),
        ("obj", $#fs(("pred", "‘nothing’"), ("nvm", "+"))$)
      )$)
    )$)
  )]
]

Alruwaili & Sadler (2018) 考察沙特阿拉伯北部图赖夫方言阿拉伯语中一种类似英语 neither ... nor 结构的否定、n-词以及否定与并列的组合。图赖夫阿拉伯语不使用上文说明的马耳他语二分否定。与马耳他语不同，图赖夫阿拉伯语中可作片段回答的 n-词（包括否定代词形式 *māhad* ‘无人’ 和标量焦点助词 *wala* ‘甚至连一个也没有’）可以在（动词前）不带否定标记的情况下出现，产生否定解读，如 (114a) 所示。因此，动词前的 n-词与句子否定标记 *mā* 组合会导致双重否定解读，如 (115)。Alruwaili & Sadler (2018) 把这些否定论元处理为贡献 cneg，采纳 Przepiórkowski & Patejuk (2015) 引入的 eneg 与 cneg 之间的区分，并为 (115) 提出 (116) 的 f-结构。#fn[特征 sfoc 与标量焦点限定词 *wala* 相关联。]

#ex(114)[
  #text(size: 9.2pt)[图赖夫阿拉伯语（Alruwaili & Sadler 2018: 30）]\
  #grid(columns: (1.5em, 1fr), column-gutter: 0.3em, row-gutter: 0.35em, align: (left + top, left + top),
    [a.], [#gl(([māħad], [no.one]), ([ǧa], [come.pfv.3m.sg]), ([l-yōm], [def-today.m.sg])) \ ‘今天没有人来。’],
    [b.], [#gl(([mā], [neg]), ([ǧa], [come.pfv.3m.sg]), ([ʔaħad], [one]), ([l-yōm], [def-today])) \ ‘今天没有人来。’]
  )
]

#ex(115)[
  #text(size: 9.2pt)[图赖夫阿拉伯语（Alruwaili & Sadler 2018: 30）]\
  #gl(([wala], [neg.sfp]), ([ṭālib], [student.m.sg]), ([mā], [neg]), ([ǧ-a], [come.pfv-3m.sg]), ([l-yōm], [def-today]))
  ‘今天每个学生都来了。’（= 今天甚至连一个学生都没有没来。）
]

#ex(116)[
  #align(center)[#fs(
    ("pred", "‘come〈subj〉’"),
    ("eneg", "+"),
    ("subj", [
      #fs(("pred", "‘student’"), ("cneg", "+"), ("num", "sg"), ("sfoc", "+"))
    ]),
    ("adj", $#fset($#fs(("pred", "‘today’"))$)$)
  )]
  #v(0.2em)
  #align(right)[#text(size: 8.6pt)[（Alruwaili & Sadler 2018: 31）]]
]

该文的主要焦点是 (117b) 所示的两部分否定并列标记 *lā ... wala*（见于阿拉伯语的许多方言）。

#ex(117)[
  #text(size: 9.2pt)[图赖夫阿拉伯语（Alruwaili & Sadler 2018: 32–33）]\
  #grid(columns: (1.5em, 1fr), column-gutter: 0.3em, row-gutter: 0.45em, align: (left + top, left + top),
    [a.], [#gl(([mansōr], [Mansour]), ([mā], [neg]), ([gaʕad], [wake.pfv.3m.sg]), ([min], [from]), ([n-nōm,], [def-sleep,]), ([w], [conj]), ([ʕali], [Ali]), ([mā], [neg]), ([ǧa], [come.pfv.3m.sg]), ([min], [from]), ([d-dawām], [def-work]), size: 7.9pt, gsize: 7.1pt, gutter: 0.22em) \ ‘曼苏尔没有醒来，阿里也没有（从工作中）回来。’],
    [b.], [#gl(([lā], [neg]), ([mansōr], [Mansour]), ([gaʕad], [wake.pfv.3m.sg]), ([min], [from]), ([n-nōm,], [def-sleep,]), ([wala], [neg.conj]), ([ʕali], [Ali]), ([ǧa], [come.pfv.3m.sg]), ([min], [from]), ([d-dawām], [def-work]), size: 7.9pt, gsize: 7.1pt, gutter: 0.22em) \ ‘曼苏尔没有醒来，阿里也没有（从工作中）回来。’]
  )
]

Alruwaili & Sadler (2018) 把否定连词 *wala*（相当透明地由连词 *wa* 与一个否定构成成分组合而成）和否定标记 *lā* 都分析为附加到（并标记）并列项的成素，为 neither ... nor 并列设定专门的并列图式——规则 (118) 和 (119)（Alruwaili & Sadler 2018: 38）以句子并列为例说明。

#ex(118)[
  #align(center)[#block[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
    #text(size: 8.8pt, weight: "bold")[否定并列图式]\
    #grid(columns: (auto, auto, auto), column-gutter: 0.7em, align: (left + top, center + top, left + top),
      [#box[$"XP" arrow.r$]],
      [#text(size: 7.6pt)[XP \ ↓∈↑ \ (↓eneg) =\_c +\_ \ (↓conjform) ≠ wala]],
      [#text(size: 7.6pt)[XP+ \ ↓∈↑ \ (↓conjform) =\_c wala]]
    )
  ]]
]

#ex(119)[
  #grid(columns: (auto, auto, auto), column-gutter: 0.7em, align: (left + top, center + top, left + top),
    [#box[$"XP" arrow.r$]],
    [#text(size: 7.8pt)[Neg \ ↑=↓ \ (∈↑)]],
    [#text(size: 7.8pt)[XP \ ↑=↓]]
  )
]

#ex(120)[
  #grid(columns: (auto, auto, auto), column-gutter: 1.4em, align: (left + top, left + top, left + top),
    [#w("wala")], [Neg],
    [#box[(↑conjform) = wala] \ #box[(↑eneg) = +\_] \ #box[((∈↑) conjtype) = and]]
  )
  #v(0.15em)
  #align(right)[#text(size: 8.6pt)[（Alruwaili & Sadler 2018: 38）]]
]

#ex(121)[
  #grid(columns: (auto, auto, auto), column-gutter: 1.4em, align: (left + top, left + top, left + top),
    [#w("lā")], [Neg],
    [#box[(↑conjform) = lā] \ #box[(↑eneg) = +\_] \ #box[((∈↑) conjtype) = and]]
  )
  #v(0.15em)
  #align(right)[#text(size: 8.6pt)[（Alruwaili & Sadler 2018: 39）]]
]

在这种分析下，(122) 的 f-结构如 (123) 所示，取自 Alruwaili & Sadler (2018: 38)。

#ex(122)[
  #text(size: 9.2pt)[图赖夫阿拉伯语（Alruwaili & Sadler 2018: 32）]\
  #gl(([mansōr], [Mansour.m]), ([mā], [neg]), ([akal], [eat.pfv.3m.sg]), ([l-ruz], [def-rice]), ([wala], [neg.conj]), ([šarab], [drink.pfv.3m.sg]), ([l-gahwa], [def-coffee]), size: 8.2pt, gsize: 7.3pt)
  ‘曼苏尔既没吃米饭，也没喝咖啡。’
]

#ex(123)[
  #align(center)[#fs(
    ("conjtype", "and"),
    ($#fset(
      $#fs(("pred", "‘eat〈subj,obj〉’"), ("eneg", "+_"), ("subj", [$"pred" #h(1em) "‘Mansour’"$]),("obj", [$"pred" #h(1em) "‘rice’"$]))$,
      $#fs(("pred", "‘drink〈subj,obj〉’"), ("eneg", "+_"), ("conjform", "wala"), ("obj", [$"pred" #h(1em) "‘coffee’"$]), ("subj", ""))$
    )$)
  )]
]

neither ... nor 结构也可用于并列论元；此时它表现出上文针对 *maħad* ‘无人’ 和限定词 *wala* 等否定成分所指出的弱 nci 行为。也就是说，出现在动词前时它表达否定（因而可导致双重否定解读），而出现在动词后时它表现为 nci。

#ex(124)[
  #text(size: 9.2pt)[图赖夫阿拉伯语（Alruwaili & Sadler 2018: 34, 40）]\
  #grid(columns: (1.5em, 1fr), column-gutter: 0.3em, row-gutter: 0.4em, align: (left + top, left + top),
    [a.], [#gl(([lā], [neg]), ([ʔaħmad], [Ahmad]), ([wala], [neg.conj]), ([mhammad], [Mohamamd]), ([ǧ-aw], [come.pfv-3m.pl])) \ ‘艾哈迈德和穆罕默德都没来。’],
    [b.], [#gl(([lā], [neg]), ([ʔaħmad], [Ahmad]), ([wala], [neg.conj]), ([mhammad], [Mohammad]), ([mā], [neg]), ([ǧ-aw], [come.pfv-3m.pl])) \ ‘艾哈迈德和穆罕默德都来了。’],
    [c.], [#gl(([mā], [neg]), ([ǧ-aw], [come.pfv-3m.pl]), ([lā], [neg]), ([ʔaħmad], [Ahmad.m]), ([wala], [neg.conj]), ([ʕali], [Ali.m]), size: 8.0pt, gsize: 7.2pt) \ ‘艾哈迈德和阿里都没来。’]
  )
]

在先前的工作中，Przepiórkowski & Patejuk (2015) 把波兰语严格 nci *nikt* ‘没有人’ 关联到一个由内而外约束，要求适当的容器 f-结构中定义 eneg=+。在此基础上，Alruwaili & Sadler (2018) 给出一个复杂的词汇约束，以捕捉 cneg/nci 交替与 eneg 标记的存在及线性位置之间的依存关系。

#sec[无界依存结构]

希伯来语和阿拉伯语在无界依存结构中都大量使用复指策略和空位策略；对希伯来语复指策略的形式化是 Asudeh (2012) 的主要关切，也是本节最重要的参考文献（另见 Asudeh 2011）。Falk (2002) 也讨论了希伯来语 udc 的复指策略。Camilleri & Sadler (2011) 考察马耳他语限制性关系从句与复指（另见 Camilleri & Sadler 2012a），建立在 Asudeh 对复指的处理之上。马耳他语的进一步工作偏重描写（Camilleri & Sadler 2016, Sadler & Camilleri 2017）。

希伯来语复指代词出现在除最高主语位置之外的所有 NP 位置。(125) 例示一个可选的 obj 复指代词，(126) 例示复杂 NP 孤岛内的一个复指代词（注意这些希伯来语关系从句中没有 wh-成分）。

#ex(125)[
  #text(size: 9.2pt)[希伯来语（Borer 1984: 220）]\
  #gl(([raʔiti], [saw.1sg]), ([ʔet], [acc]), ([ha-yeled], [def-boy]), ([she/ʔasher], [comp]), ([rina], [Rina]), ([ʔohevet], [love.3f.sg]), ([(ʔoto)], [him]), size: 8.0pt, gsize: 7.1pt)
  ‘我看见了丽娜喜欢的那个男孩。’
]

#ex(126)[
  #text(size: 9.2pt)[希伯来语（Borer 1984: 221）]\
  #gl(([raʔiti], [saw-I]), ([ʔet], [acc]), ([ha-yeled], [def-boy]), ([she-/asher], [comp]), ([dalya], [Dalya]), ([makira], [knows]), ([ʔet], [acc]), ([ha-ʔisha], [def-woman]), ([she-ʔohevet], [comp-loves]), ([ʔoto], [him]), size: 7.7pt, gsize: 6.9pt, gutter: 0.2em)
  ‘我看见了达莉亚认识的那个爱着他的女人所爱的那个男孩。’
]

在 LFG 之外的文献中已充分确立：希伯来语的复指代词具有代词的解读性质，而不是空位的解读性质。区分“解读上与空位相同”与“语义上表现为代词”的诊断，包括在孤岛现象、弱跨越、全盘提取、寄生空位和重构方面的行为差异（McCloskey 2017: 106）。与这项工作一致，Asudeh (2011, 2012) 区分了两类真正的复指代词：他称之为句法活跃复指代词（sars）和句法不活跃复指代词（sirs）。两类复指代词在句法—语义接口上得到相同处理，即由管理资源（manager resource）移除。sars 在句法上不表现类似空位的性质，而只是句法上的照应约束代词：希伯来语的 rp 属于这种类型，如 (128) 所示。另一方面，sirs 在句法上类似空位（即由功能控制）：通过限制掉代词性 pred，把 rp 视为填充语—空位依存的最底端，从而在句法上 rp 等同于空位（这一分析在 Asudeh 2012 中针对瑞典语给出）。

按照 Asudeh 发展的观点，希伯来语复指代词在 f-结构上是代词，并在希伯来语的补足语化成分系统中获得许可。#fn[Falk (2002) 对复指代词持另一种观点：当代词在功能上与某个话语功能等同认同时，它可以缺少 pred 值；功能认同在词汇上（由代词本身）引入，并通过参照包含话语中指称成分的 p-投射来中介，如 (i) 所示。

  #grid(columns: (2.4em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [(i)], [#box[$f in p^(-1)(arrow.t p) and (upright("df") f) arrow.r.double arrow.t = f$] \ #text(size: 8.6pt)[（Falk 2002: 163）]]
  )]
也就是说，C 成分类的成员在词汇上关联 (127) 所示的可选信息。

#ex(127)[
  #grid(columns: (auto, auto, auto), column-gutter: 1.5em, align: (left + top, left + top, left + top),
    [C],
    [#box[$"%RP" = (arrow.t "gf"^+)$] \ #box[$(arrow.t "udf") sigma = ("%RP" sigma "antecedent")$] \ #box[$@ "MR"("%RP")$] \ #box[$@ "RELABEL"("%RP")$]]
  )
  #v(0.15em)
  #align(right)[#text(size: 8.6pt)[（Asudeh 2012: 221）]]
]

撇开许多技术细节，(127) 陈述了包含补足语化成分的 f-结构中某个话语功能（↑udf）的语义与结构中某个语法功能（通过局部名称 %RP 识别）的 antecedent 属性值之间的相等关系。第三行的模板调用引入语义资源，在语义组合过程中使用 Asudeh (2012) 发展的复指资源管理理论（Resource Management Theory of Resumption），移除多余的代词资源。

带复指代词的 (125) 例具有 (128) 中的 f-结构（Asudeh 2012: 227）。#fn[Asudeh 没有把次范畴化论元表示在 pred 值内部；该 pred 值是一个简单的、无论元的语义形式。]（标准）CP 规则见 (129)（Asudeh 2012: 224），其中 ε 不是 c-结构中的空节点，而是与所指定约束集合相关联的节点的缺席。

#ex(128)[
  #align(center)[#fs(
    ("pred", "‘boy’"),
    ("spec", [$"pred" #h(1em) "‘the’"$]),
    ("case", "acc"),
    ("adj", $#fset(
      $#fs(
        ("pred", "‘love’"),
        ("udf", $""_a #fs(("pred", "‘pro’"))$),
        ("subj", [$"pred" #h(1em) "‘Rina’"$]),
        ("obj", $""_p #fs(("pred", "‘pro’"), ("pers", "3"), ("num", "sg"), ("gend", "masc"))$)
      )$
    )$)
  )]
  #v(0.2em)
  #align(center)[#text(size: 8.4pt)[（其中 udf 的 pro（标记 a）与右下 antecedent 的 aσ 同指，obj 的 pro（标记 p）与 pσ 同指；Asudeh 2012: 227）]]
]

#ex(129)[
  #grid(columns: (auto, auto, auto), column-gutter: 0.8em, align: (left + top, center + top, left + top),
    [#box[$"CP" arrow.r$]],
    [#text(size: 7.6pt)[\{ XP | ε \} \ (↑udf)=↓ \ (↑udf pred)=‘pro’ \ (adjunct ∈↑) \ REL\_σ]],
    [#text(size: 7.8pt)[C′ \ ↑=↓]]
  )
  #v(0.15em)
  #align(right)[#text(size: 8.6pt)[（Asudeh 2012: 224）]]
]

Asudeh (2012) 详细论述了希伯来语 udc 句法的许多方面。例如，(130) 包含一个前置的复指代词且没有补足语化成分。前者被处理为附加到 C，后者通过一个零补足语化成分的词汇条目处理。*ʔašer* 是一个只能出现在关系从句中的补足语化成分，这一限制由词汇条目 (132) 中的由内而外约束捕捉。

#ex(130)[
  #text(size: 9.2pt)[希伯来语（Borer 1984: 220）]\
  #gl(([raʔiti], [saw.1sg]), ([ʔet], [acc]), ([ha-yeled], [def-boy]), ([ʔoto], [him]), ([rina], [Rina]), ([ʔohevet], [love.3f.sg]))
  ‘我看见了丽娜喜欢的那个男孩。’
]

#ex(131)[
  #grid(columns: (auto, auto, auto), column-gutter: 0.7em, align: (left + top, center + top, left + top),
    [#box[$"C" arrow.r$]],
    [#text(size: 7.8pt)[Ĉ \ ↑=↓]],
    [#text(size: 7.8pt)[D \ (↑gf)=↓]]
  )
  #v(0.15em)
  #align(right)[#text(size: 8.6pt)[（Asudeh 2012: 223）]]
]

#ex(132)[
  #grid(columns: (auto, auto, auto), column-gutter: 1.4em, align: (left + top, left + top, left + top),
    [#w("ʔasher")], [C],
    [#box[$("adjunct" in arrow.t)$]]
  )
  #v(0.15em)
  #align(right)[#text(size: 8.6pt)[（Asudeh 2012: 223）]]
]

Camilleri & Sadler (2011) 提供了对马耳他语限制性关系从句的分析。在马耳他语中，复指代词不允许出现在最高主语功能位置，也不允许出现在以定指或量化中心语构成的关系从句的最高宾语位置。他们认为，复指代词与空位的底层分布本质上是自由的，但受一些附加限制约束（例如，作介词的论元时只能用复指代词）。

#ex(133)[
  #text(size: 9.2pt)[马耳他语（Camilleri & Sadler 2011: 113）]\
  #gl(([Ir-raġel], [def-man]), ([li], [comp]), ([bgħatt-(lu)], [send.pfv.1sg.(-dat.3m.sg)]), ([l-ittra], [def-letter]), ([weġib-ni], [respond.pfv.3m.sg-1sg.acc]), size: 8.2pt, gsize: 7.3pt)
  ‘我给他寄了信的那个男人回应了。’
]

除了 (133) 这样由补足语化成分引导的关系从句之外，马耳他语还有 wh-关系从句，使用空位而非复指代词，不过这些受到相当严格的限制。(134) 是一个例子。

#ex(134)[
  #text(size: 9.2pt)[马耳他语（Camilleri & Sadler 2011: 114）]\
  #gl(([It-tifel], [def-boy]), ([’l min], [acc.who]), ([n(a)-ħseb], [1sg-think.ipfv]), ([j-għallem-\*u], [3-teach.ipfv.3m.sg-3sg.acc]), size: 8.2pt, gsize: 7.3pt)
  ‘我认为他教的那个男孩。’
]

建立在标准假定之上，Camilleri & Sadler (2011) 对补足语化成分关系从句和 wh-关系从句都给出了句法分析。带补足语化成分或 wh-成分的 (135) 例子关联 (136) 中的 f-结构（假定 *’l min* 的 pred 值为 ‘pro’）。

#ex(135)[
  #text(size: 9.2pt)[马耳他语（Camilleri & Sadler 2011: 116）]\
  #gl(([Rajt], [see.pfv.1sg]), ([lit-tifel], [acc.def-boy]), ([li], [comp]), ([/’l min], [/who]), ([j-af], [3m.sg-know.ipfv]), ([Pawlu], [Paul]))
  ‘我看见了保罗认识的那个男孩。’
]

#ex(136)[
  #align(center)[#fs(
    ("pred", "‘boy’"),
    ("def", "+"),
    ("adj", $#fset(
      $#fs(
        ("pred", "‘know〈subj,obj〉’"),
        ("compform", "decl"),
        ("subj", $#fs(("pred", "‘Paul’"), ("pers", "3"), ("num", "sg"), ("gend", "masc"))$),
        ("topic", [$"pred" #h(1em) "‘pro’"$]),
        ("obj", "")
      )$
    )$)
  )]
  #v(0.2em)
  #align(center)[#text(size: 8.6pt)[其中 obj 与 topic 共享同一个 `[pred ‘pro’]` 值（Camilleri & Sadler 2011: 116）。]]
]

Camilleri & Sadler (2011) 表明马耳他语也有真正的复指代词（相对于侵入性代词），并且现有测试表明（用 Asudeh 2012 的术语）它们是 sars，因而是句法上照应约束的代词。例如，它们可以合法地用于会引发弱跨越违反的环境中。在 (137) 中，先行词（*ir-raġel*）（或 topic）与 rp 之间的依存关系“跨越”了 *martu*（‘他的妻子’）中的领属成分，但句子完全合乎语法；而相应的带空位的句子则不合语法，尽管马耳他语 wh-关系从句通常排除 rp。注意 poss 功能不能通过 wh-策略关系化，因此很清楚 (137) 涉及的是对 obj 的关系化，因而构成跨越案例。(138) 提供了一个类似例子，使用限制较少的补足语化成分关系化策略。

#ex(137)[
  #text(size: 9.2pt)[马耳他语（Camilleri & Sadler 2011: 19）]\
  #gl(([Ir-raġel], [def-man]), ([’l min], [acc.who]), ([n-af], [1sg-know.ipfv]), ([li], [comp]), ([t-elq-it-u], [3f.sg-leave.pfv-3m.sg.acc]), ([l-mara/mart-\*(u)], [def-woman/woman-3m.sg.acc]), size: 7.9pt, gsize: 7.0pt, gutter: 0.22em)
  ‘我知道他妻子离开他的那个男人。’
]

#ex(138)[
  #text(size: 9.2pt)[马耳他语（Camilleri & Sadler 2011: 19）]\
  #gl(([Ir-raġel], [def-man]), ([li], [comp]), ([n-af], [1sg-know.ipfv]), ([li], [comp]), ([ħallie-t-u], [leave.pfv-3f.sg-3m.sg.acc]), ([mart-\*(u)], [wife-3m.sg.acc]), ([baqa’], [stay.pfv.3m.sg]), ([ma], [neg]), ([hariġ-x], [go out.3m.sg-neg]), ([mid-dar], [from.def-house]), size: 7.7pt, gsize: 6.9pt, gutter: 0.2em)
  ‘我知道他妻子离开他的那个男人，从那以后就没离开过家。’
]

(139) 例示复杂名词短语限制（Complex Noun Phrase Constraint）：通过关系化在一个 cnp 内再建立（第二个）关系依存；尽管被关系化的位置通常可以通过空位策略到达，但这里复指代词是必需的，因为空位会导致句法约束违反。#fn[马耳他语复指代词的分布确实提出了一些可能令人困惑的问题。Camilleri & Sadler (2011) 表明，从全盘（across-the-board）结构中空位和 rp 的分布来看，可能有证据表明马耳他语也有句法不活跃复指代词（sirs）（功能控制的 rp 或“可听见的”空位），因为空位和复指代词在全盘结构中同现；但简单假定马耳他语（以及更广的阿拉伯语）的全盘结构涉及 sirs 而非 sars 也有问题。]

#ex(139)[
  #text(size: 9.2pt)[马耳他语（Camilleri & Sadler 2011: 120）]\
  #gl(([Raj-t], [see.pfv-1sg]), ([ir-raġel], [def-man]), ([li], [comp]), ([n-af], [1sg-know.ipfv]), ([mara], [woman]), ([li], [comp]), ([t-af-u], [3f.sg-know.ipfv-3m.sg.acc]), ([u], [and]), ([għid-t-l-u], [tell.pfv-1sg-dat-3m.sg]), ([j-selli-l-i], [3m.sg-send regards.ipfv-dat-1sg]), ([għali-ha], [for-3f.sg.acc]), size: 7.6pt, gsize: 6.8pt, gutter: 0.19em)
  ‘我看见了我认识的一个女人认识他、并且我让他代我向她问好的那个男人。’
]

#sec[其他研究]

Alotaibi (2014) 考察希贾济阿拉伯语中的条件句，并给出这些结构句法的 LFG 分析。Camilleri et al. (2014a) 讨论希贾济阿拉伯语、埃及阿拉伯语（eca）和马耳他语中的与格交替，并运用 Kibort (2008) 的映射路径发展出通向语法功能的映射说明。Camilleri & Sadler (2012b) 考察马耳他语中的非选择与格。Alzaidi (2010) 研究希贾济（塔伊夫）阿拉伯语中的空缺结构。Sadler (2019) 对 MSA 形容词性关系从句中的混合一致关系作了分析。Falk (2004) 讨论了希伯来语的小句领属。关于 MSA 一致关系的早期讨论见 Fassi Fehri (1988)。Camilleri & Sadler (2017b) 讨论阿拉伯语方言中由姿态动词 act.ptcp 语法化而来的进行结构，并给出进行结构的共时说明。Camilleri & Sadler (2018) 关注全称完成体（另见 Camilleri 2016）和进行体在阿拉伯语中的语法化。

#sec[致谢]

感谢审稿人对本章早期版本提出的非常有益的评论。

#sec[缩写]

除《莱比锡逐词对照规范》（Leipzig Glossing Conventions）中的缩写外，本章还使用以下缩写。

#grid(columns: (auto, 1fr), column-gutter: 1.4em, row-gutter: 0.28em,
  [conj], [连词],
  [constr], [构造形式],
  [epent.vwl], [增音元音],
  [frm.vwl], [构成元音],
  [juss], [祈使式],
  [msd], [maṣdar（马斯达尔）],
  [prn], [代词],
  [sfp], [标量焦点助词],
)

#refhead()

#refitem[Alhailawani, Mohammad. 2018. Nominal structure and ellipsis in Jordanian Arabic. London: Queen Mary University of London. (Doctoral dissertation).]
#refitem[Alotaibi, Yasir. 2014. Conditional sentences in Modern Standard Arabic and the Taif dialect. Colchester, UK: University of Essex. (Doctoral dissertation).]
#refitem[Alotaibi, Yasir, Muhammad Alzaidi, Maris Camilleri, Shaimaa ElSadek & Louisa Sadler. 2013. Psychological predicates and verbal complementation in Arabic. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’13 conference, 6–26. Stanford: CSLI Publications.]
#refitem[Alruwaili, Shatha. 2019. Negation in Turaif Arabic: Not the last word. Colchester, UK: University of Essex. (Doctoral dissertation).]
#refitem[Alruwaili, Shatha & Louisa Sadler. 2018. Negative coordination in (Turaif) Arabic. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’18 conference, 25–45. Stanford: CSLI Publications.]
#refitem[Alsharif, Ahmad. 2014. Negation in Arabic. Colchester, UK: University of Essex. (Doctoral dissertation).]
#refitem[Alsharif, Ahmad & Louisa Sadler. 2009. Negation in Modern Standard Arabic: An LFG approach. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’09 conference, 5–25. Stanford: CSLI Publications.]
#refitem[Alzaidi, Muhammad. 2010. Gapping and right node raising: An LFG approach. Colchester, UK: University of Essex. (MA thesis).]
#refitem[Asudeh, Ash. 2011. Towards a unified theory of resumption. In Alain Rouveret (ed.), Resumptive pronouns at the interfaces. Amsterdam: John Benjamins. DOI: 10.1075/lfab.5.03asu.]
#refitem[Asudeh, Ash. 2012. The logic of pronominal resumption (Oxford Studies in Theoretical Linguistics). Oxford: Oxford University Press. DOI: 10.1093/acprof:oso/9780199206421.001.0001.]
#refitem[Asudeh, Ash & Ida Toivonen. 2012. Copy raising and perception. Natural Language & Linguistic Theory 30(2). 321–380. DOI: 10.1007/s11049-012-9168-2.]
#refitem[Attia, Mohammed. 2008. A unified analysis of copula constructions in LFG. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’08 conference, 89–108. Stanford: CSLI Publications.]
#refitem[Benmamoun, Elabbas. 2000. The feature structure of functional categories: A comparative study of Arabic dialects. Oxford: Oxford University Press.]
#refitem[Bodomo, Adams & Dewei Che. 2023. LFG and African languages. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 1209–1252. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185994.]
#refitem[Borer, Hagit. 1984. Restrictive relatives in Modern Hebrew. Natural Language & Linguistic Theory 2. 219–260. DOI: 10.1007/bf00133282.]
#refitem[Börjars, Kersti, Khawla Ghadgoud & John Payne. 2016. Aspectual object marking in Libyan Arabic. In Doug Arnold, Miriam Butt, Berthold Crysmann, Tracy Holloway King & Stefan Müller (eds.), Proceedings of the joint 2016 conference on Head-Driven Phrase Structure Grammar and Lexical Functional Grammar, 125–139. Stanford: CSLI Publications.]
#refitem[Börjars, Kersti, Safiah Madkhali & John Payne. 2015. Masdars and mixed category constructions. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’15 conference, 289–303. Stanford: CSLI Publications.]
#refitem[Bresnan, Joan, Ash Asudeh, Ida Toivonen & Stephen Wechsler. 2016. Lexical-Functional Syntax. 2nd edn. (Blackwell Textbooks in Linguistics 16). Malden, MA: Wiley-Blackwell.]
#refitem[Camilleri, Maris. 2016. Temporal and aspectual auxiliaries in Maltese. Colchester, UK: University of Essex. (Doctoral dissertation).]
#refitem[Camilleri, Maris, Shaimaa ElSadek & Louisa Sadler. 2014a. A cross dialectal view of the Arabic dative alternation. Acta Linguistica Hungarica 61(1). 3–44. DOI: 10.1556/aling.61.2014.1.1.]
#refitem[Camilleri, Maris, Shaimaa ElSadek & Louisa Sadler. 2014b. Perceptual reports in (dialects of) Arabic. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’14 conference, 179–199. Stanford: CSLI Publications.]
#refitem[Camilleri, Maris & Louisa Sadler. 2011. Restrictive relative clauses in Maltese and resumption. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’11 conference, 110–130. Stanford: CSLI Publications.]
#refitem[Camilleri, Maris & Louisa Sadler. 2012a. An LFG approach to non-restrictive relative clauses in Maltese. Research Reports in Linguistics 6. Colchester, UK: University of Essex.]
#refitem[Camilleri, Maris & Louisa Sadler. 2012b. On the analysis of non-selected datives in Maltese. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’12 conference, 118–138. Stanford: CSLI Publications.]
#refitem[Camilleri, Maris & Louisa Sadler. 2016. Relativisation in Maltese. Transactions of the Philological Society 114(1). 117–145. DOI: 10.1111/1467-968X.12070.]
#refitem[Camilleri, Maris & Louisa Sadler. 2017a. Negative sensitive indefinites in Maltese. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’17 conference, 146–166. Stanford: CSLI Publications.]
#refitem[Camilleri, Maris & Louisa Sadler. 2017b. Posture verbs and aspect: A view from Vernacular Arabic. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’17 conference, 167–187. Stanford: CSLI Publications.]
#refitem[Camilleri, Maris & Louisa Sadler. 2018. Schematising (morpho)syntactic change in LFG: Insights from grammaticalisation in Arabic. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’18 conference, 129–149. Stanford: CSLI Publications.]
#refitem[ElSadek, Shaimaa. 2016. Verbal complementation in Egyptian Colloquial Arabic: An LFG account. Colchester, UK: University of Essex. (Doctoral dissertation).]
#refitem[ElSadek, Shaimaa & Louisa Sadler. 2015. Egyptian Arabic perceptual reports. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’15 conference, 84–102. Stanford: CSLI Publications.]
#refitem[Falk, Yehuda N. 2001. Constituent structure and grammatical functions in the Hebrew action nominal. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’01 conference, 83–103. Stanford: CSLI Publications.]
#refitem[Falk, Yehuda N. 2002. Resumptive pronouns in LFG. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’02 conference, 154–173. Stanford: CSLI Publications.]
#refitem[Falk, Yehuda N. 2004. The Hebrew present tense copula as a mixed category. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’04 conference, 226–246. Stanford: CSLI Publications.]
#refitem[Falk, Yehuda N. 2006. Subjects and universal grammar: An explanatory theory. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511486265.]
#refitem[Falk, Yehuda N. 2007. Constituent structure and gfs in the Hebrew nominal phrase. In Annie Zaenen, Jane Simpson, Tracy Holloway King, Jane Grimshaw, Joan Maling & Chris Manning (eds.), Architectures, rules, and preferences: Variations on themes by Joan W. Bresnan, 103–126. Stanford: CSLI Publications.]
#refitem[Fassi Fehri, Abdelkader. 1988. Agreement in Arabic, binding and coherence. In Michael Barlow & Charles A. Ferguson (eds.), Agreement in natural language, 107–158. Stanford: CSLI Publications.]
#refitem[Fassi Fehri, Abdelkader. 1993. Issues in the structure of Arabic clauses and words. Dordrecht: Kluwer Academic Publishers. DOI: 10.1007/978-94-017-1986-5.]
#refitem[Hallman, Peter. 2018. Double-object constructions in Syrian Arabic. Syntax 21(3). 238–274. DOI: 10.1111/synt.12157.]
#refitem[Kibort, Anna. 2008. On the syntax of ditransitive constructions. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’08 conference, 312–332. Stanford: CSLI Publications.]
#refitem[Kifle, Nazareth Amlesom. 2007. Differential object marking and topicality in Tigrinya. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’07 conference, 5–25. Stanford: CSLI Publications.]
#refitem[Kifle, Nazareth Amlesom. 2011. Tigrinya applicatives in Lexical-Functional Grammar. Bergen: University of Bergen. (Doctoral dissertation).]
#refitem[Lowe, John J. 2020. Mixed projections and syntactic categories. Journal of Linguistics 56(2). 315–357. DOI: 10.1017/S0022226719000100.]
#refitem[McCloskey, James. 2017. Resumption. In Martin Everaert & Henk van Riemsdijk (eds.), The Wiley Blackwell companion to syntax, 2nd edn. Hoboken: John Wiley & Sons. DOI: 10.1002/9781118358733.wbsyncom105.]
#refitem[Ouhalla, Jamal. 1993. Negation, focus and tense: The Arabic maa and laa. Rivista di Linguistica 5(2). 275–300.]
#refitem[Ouwayda, Sarah. 2012. On construct state nominals: Evidence for a predicate approach. In Ghil’ad Zuckermann (ed.), Burning issues in Afro-Asiatic linguistics, 75–90. Newcastle upon Tyne: Cambridge Scholars Publishing.]
#refitem[Przepiórkowski, Adam & Agnieszka Patejuk. 2015. Two representations of negation in LFG: Evidence from Polish. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’15 conference, 322–336. Stanford: CSLI Publications.]
#refitem[Sadler, Louisa. 2000. Noun phrase structure in Welsh. In Miriam Butt & Tracy Holloway King (eds.), Argument realization, 73–109. Stanford: CSLI Publications.]
#refitem[Sadler, Louisa. 2019. Multiple controllers in nominal modification. Argumentum 15. 617–638.]
#refitem[Sadler, Louisa & Maris Camilleri. 2017. Free relatives in Maltese. Brill’s Journal of Afroasiatic Languages and Linguistics 10. 115–159. DOI: 10.1163/18766633-00901001.]
#refitem[Sichel, Ivy. 1997. Two pronominal copulas and the syntax of Hebrew nonverbal sentences. In Ralph C. Blight & Michelle Moosally (eds.), Proceedings of the 1997 Texas Linguistics Society Conference, 295–306.]
#refitem[Toivonen, Ida. 2003. The phrase structure of non-projecting words: A case study of Swedish particles (Studies in Natural Language and Linguistic Theory 58). Dordrecht: Kluwer Academic Publishers.]
#refitem[Wintner, Shuly. 2000. Definiteness in the Hebrew noun phrase. Journal of Linguistics 36. 319–363. DOI: 10.1017/s0022226700008173.]
