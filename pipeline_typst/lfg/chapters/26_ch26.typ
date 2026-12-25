#import "../template.typ": *

// 本地辅助：带标注的树节点（同第 12 章写法）
#let tn(label, ann) = [#label #linebreak() #text(size: 7.2pt, fill: luma(35))[#ann]]

// 本地辅助：可调字号的逐词对照
#let gl(..pairs, ts: 8.9pt, gs: 8.1pt) = {
  let pairs = pairs.pos()
  grid(
    columns: pairs.len(), column-gutter: 0.3em, row-gutter: 0.42em, align: center,
    ..pairs.map(p => text(size: ts, p.at(0))).flatten(),
    ..pairs.map(p => text(size: gs, fill: luma(80), p.at(1))).flatten(),
  )
}

// 本地辅助：映射关系示意（上排为语义角色，下排为语法功能）
#let rolemap(header, rows) = align(center, grid(
  columns: header.len(), column-gutter: 0.9em, row-gutter: 0.24em, align: center,
  ..header.map(h => text(size: 8.6pt, h)),
  ..rows.map(r => text(size: 8.6pt, r)).flatten()
))

#chap(26, [LFG 与非洲语言])
#byline[亚当斯·博多莫（Adams Bodomo）、车德伟（Dewei Che）]
#affil[维也纳大学（University of Vienna）；哈尔滨工程大学（Harbin Engineering University）]

词汇功能语法（Lexical Functional Grammar, LFG）作为一种形式化的、基于约束的语法理论，自 20 世纪 70 年代以来就被用于分析世界各地的各种语言。这些分析包括语法描写、语法形式化，以及用 LFG 开发的语法的计算实现。非洲拥有 2000 多种语言，其中即便不到一半已有完善的书写系统，更不用说任何语言学框架下的描写语法，但相当多的非洲语言，尤其是许多班图语言，都已用 LFG 进行过分析。这份名单包括斯瓦希里语、齐切瓦语、奇绍纳语、基查加语、达加雷语、阿坎语、提格利尼亚语、沃洛夫语、索索语、万语、茨瓦纳语（Setswana）、Yąg Dii 语、马达加斯加语和恩德贝莱语等。在本章中，我们先概述非洲语言的主要显著特征，然后说明 LFG 如何被用来分析这些显著特征，涵盖词汇完整性原则、施用构式、宾语不对称、一致、相互标记、处所倒装、连动构式以及焦点标记现象等主题。在此过程中，本章的分析既指出了非洲语言对 LFG 发展的主要贡献，也指出了 LFG 对理解非洲语言现象的主要贡献。

#sec[引言]

自 20 世纪下半叶以来，非洲语言数据已被应用于现代语言学中许多描写性和形式化框架的发展——从音系学经形态句法学直到语义学和语用学。描写性框架如格林伯格式共性、韩礼德式系统功能语法、乔姆斯基式生成语法以及戈德史密斯式自主音段音系学等，都曾被用来分析非洲语言。这些主要框架之一就是 Bresnan & Kaplan (1982) 所发展的词汇功能语法（LFG）框架。

在本章中，我们聚焦于非洲语言与 LFG 之间的共生关系，展示非洲语言如何为发展和检验 LFG 提供了有用的数据，以及 LFG 如何被用来分析斯瓦希里语、齐切瓦语、达加雷语、阿坎语、提格利尼亚语、沃洛夫语和茨瓦纳语等非洲语言中一些复杂的语法结构与过程。

本章组织如下。本引言部分简要概述非洲的语言状况，说明非洲是一个高度多语的社会，其人民非常擅长多语。我们还扼要介绍非洲语言的主要特征。第 2 节是本章的主体，也是最长的一部分。我们简明地举例说明 LFG 如何被用于分析各种语法结构与现象，包括词汇完整性原则、施用构式、宾语对称与不对称、一致、相互标记、处所倒装、连动构式以及话语功能分析。第 3 节简要总结 LFG 对非洲语言现象分析的贡献。第 4 节则把本章各节中的诸多线索串联起来，对全章作结。

#subsec[非洲的语言状况]

非洲不仅是一个矿产资源丰富的大陆，也是一个语言资源丰富的大陆。非洲大陆上不仅语言众多，非洲人在多语社会中还展现出丰富的多语能力，许多非洲个人——尤其是在城市中心——平均每人会说四到五种语言。事实上，非洲在各大洲中语言数量位居第二。根据 Eberhard et al. (2020)，世界上至少有 7,102 种活语言，其中 2,138 种在非洲。#footnote[我们宽泛地使用“非洲语言”（African languages，或“非洲的语言”，Languages of Africa）这一术语来指非洲大陆的本土语言。该术语应与“非洲境内的语言”（Languages in Africa）相区别，后者包括本土语言以及非本土语言，包括英语、法语和葡萄牙语等前殖民语言，这些语言在许多非洲国家仍被用作“官方”语言。]

非洲语言属于多种不同的语系，主要包括尼日尔—刚果语系（分为尼日尔—刚果 A 和尼日尔—刚果 B，后者包含班图诸语言）、亚非语系和尼罗—撒哈拉语系，以及有争议的科伊桑语系的成员（Güldemann 2014）；见图 1。#footnote[正如一位审稿人所建议的，图 1 中也应当包括南岛诸语言，尤其是非洲以东岛屿（如马达加斯加）上的语言；关于南岛语言的更多内容见 Arka & Yeh 2023 [本卷]。此外，我们还应当承认，如今已没有多少人相信“科伊桑”语系在发生学上的统一性了。]

#figblock(1, [非洲的语言语系], [
  #align(center)[
    #image("../figures/ch26_map_zh.svg", width: 72%)
    #v(0.2em)
    #block(width: 86%)[
      #set par(first-line-indent: 0pt, justify: true, leading: 0.66em)
      #set text(size: 7.8pt, fill: luma(80))
      地图由 Sebastian Nordhoff 改编自 https://commons.wikimedia.org/wiki/File:African_language_families_en.svg（原始 PNG 版：(c) Mark Dingemanse；SVG 版：https://fr.wikipedia.org/wiki/Utilisateur:Pmx），CC BY-SA 3.0。
    ]
  ]
])

非洲大陆及其他地区如此大量的语言多样性，引起了那些相信有必要维护语言与文化多样性、因而有必要记录和保护这些语言及其相关文化的语言学家和其他学者的兴趣。这种多样性本身就是一把双刃剑（Bodomo 2017）。一方面，非洲这 2,138 种语言中的每一种都是丰富文化的基础，因为语言是我们表达和传递文化价值观的主要媒介。另一方面，非洲 55 个政体中每一个都拥有众多语言这一事实，意味着我们在语言政策制定和语言规划方面面临严峻的挑战和问题。简要提及语言状况之后，我们现在在第 1.2 节概述非洲语言的一些显著特征。

#subsec[非洲语言的显著语言学特征]

非洲语言在塑造分析世界语言的描写性和理论性框架方面贡献良多：

#block(width: 100%, above: 0.5em, below: 0.5em, inset: (left: 1.2em, right: 0.6em))[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.76em)
  #set text(size: 9.3pt)
  简言之，无论对共性的探求是沿着 Comrie 所建议的、建立在 Greenberg 等人工作之上的跨语言概括路线进行，还是被设想为决定人类语法形态、刻画负责认知结构之语言内容的生物学指定抽象原则，显然非洲语言都必将持续为生成语法的进步作出宝贵贡献。（Mchombo 1997: 202）
]

三十年前，Joan Bresnan 在第 20 届非洲语言学大会之际所作的报告《非洲语言与句法理论》中，指出了非洲语言在以下几个方面对句法理论的影响：逻各斯中心性（logophoricity）、话题／主语地位、一致、论元不对称以及动词的句法。但当时认为，与音系学的进展相比，这种影响还相当温和（Bresnan 1990）。随着时间的推移，Henderson (2011: 15) 断言，这一领域的重大发展“在于对非洲语言感兴趣的句法研究者人数呈指数级增长，以及他们产出的工作量之庞大”。

许多非洲语言复杂的形态一直引起语言学家的极大兴趣，这为很大程度上由班图语言主导的形态句法学研究提供了支持（Bresnan & Mchombo 1995，Mchombo 1980, 1997, 2002, 2003, 2004，Moshi 1995，Morimoto 2002，Matambirofa & Mabugu 2014）。班图语言中动词词干的句法派生体现了这些语言高度黏着性的本质，包括各种后缀（有时称为扩展）以及与否定、时态／体、情态、主语和宾语一致标记相关的前缀，如 (1) 所示。

#ex(1)[
  Swahili（Petzell 2004: 152–153）\
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, row-gutter: 0.4em, align: (left + top, left + top),
    [a.], [#gl(("si-ku-mw-on-a", "neg.sm-neg.t-om-see-fv"))
      ‘我没有看见他／她。’],
    [b.], [#gl(("Erik", "Eric"), ("a-li-pig-i-w-a", "sm-pst-ring-appl-pass-fv"), ("simu", "phone"), ("na", "by"), ("mwalimu.", "teacher"))
      ‘Eric 被老师打电话了。’]
  )
]

例 (1a) 涉及否定扩散现象，其中 si 既是否定标记又是主语标记。在这种情况下，语素 si 可以称为兼义语素（portmanteau morph），即一个语素表达两种意义。兼义语素和诸如否定扩散这样的特征扩散，据说是班图语言以及曼德语等非班图语言中常见的现象。在 (1b) 中，这些词缀表现出严格的顺序和某些组合限制。例如，在斯瓦希里语中，施用缀位于被动态之前。

总的来说，Creissels & Good (2018) 通过列出一系列关于该大陆语言形态句法类型学现状的概括，为讨论非洲语言提供了很好的背景。这些特征列在下面的 (2) 中（Creissels & Good 2018: 709–710）：

#ex(2)[
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, row-gutter: 0.36em, align: (left + top, left + top),
    [a.], [核心句法角色编码的作格类型在非洲语言中是例外。],
    [b.], [与全世界水平相比，带格标记的主语或宾语在非洲语言中不那么常见。],
    [c.], [所谓“标记主格”型的主宾语格对立在世界其他地区是例外，但在存在主宾语格对立的非洲语言中非常常见。],
    [d.], [及物动词与其宾语强制一致的现象在非洲语言中似乎未见记载。],
    [e.], [第二位置附着词在世界语言中相对常见，但在非洲语言中是例外。],
    [f.], [在相当高比例的非洲语言中，带“给予者—所给物—接受者”型论元框架的动词构式倾向于把接受者（而非所给物）同化为典型及物动词的受事，双宾语构式尤其常见。],
    [g.], [蕴含形态句法交替的焦点策略，特别是通过动词屈折进行焦点标记，在非洲尤其常见。],
    [h.], [在序列构式中使用特殊动词形式的现象在非洲语言中尤为普遍。],
    [i.], [施用构式在非洲尤为常见，相当高比例的非洲语言广泛使用强制性施用式和各类非典型施用式。],
    [j.], [量词／分类词系统在非洲语言中是例外。],
    [k.], [相对较少的非洲语言缺乏形态复数，或其形态复数仅限于位于生命度等级较高位置的一小部分名词。],
    [l.], [在非洲语言中，不用同一语素同时充当名词短语并列连词和伴随介词的语言相对罕见。],
    [m.], [具有句法上灵活成分顺序的语言比例，在非洲语言中远低于世界水平。],
    [n.], [SOVX 成分顺序在世界范围内相对罕见，但在非洲语言中相对常见。],
    [o.], [句末否定小词在非洲语言中出现的频率远高于世界其他地区。],
    [p.], [由否定引发的成分顺序变化在非洲语言中尤为常见。],
    [q.], [真正的关系代词在非洲语言中尤为罕见，而在名词后关系从句中使用依存动词形式这一在世界语言中相对罕见的现象，在非洲语言中却很常见。],
    [r.], [逻各斯中心性在非洲语言中尤为普遍。],
    [s.], [空间关系编码系统中，“位于／朝向／来自”的区分仅体现在动词上的系统，在非洲比在世界大多数其他地区更常见。]
  )
]

诚然，在 LFG 对非洲语言的分析中，由于 Sam Mchombo 和 Joan Bresnan 的开创性工作，很难不“以班图为中心”。然而近来，非班图语言的研究成果正在大大增加，我们也尽可能纳入了对这些非班图语言的分析。这些语言主要包括沃洛夫语、提格利尼亚语、索索语、万语、Yąg Dii 语、马达加斯加语、达加雷语和阿坎语。在第 2 节中，我们将举例说明对其中许多特征的分析。

#sec[LFG 分析的非洲语言主要语法现象]

在本节——全章最长的一节——中，我们从 LFG 视角对非洲语言的主要构式和语法现象作简要分析。我们先从词汇完整性原则开始，展示非洲语言的数据如何被用来例示 LFG 理论框架中最著名的原则之一。然后我们接着讨论论元结构与形态、一致、相互标记、处所倒装、连动动词以及话语功能。

#subsec[词汇完整性原则]

本小节从一条受非洲语言结构启发的语法架构约束开始。当我们遇到非洲语言中一串语素时，一个自然会问的问题是：究竟什么才算一个词？在词汇功能语法框架中，词汇完整性原则对于 c（范畴）结构和 f（功能）结构一直极为重要，它澄清了词的语素结构在成分和组合原则两方面都与短语的 c-结构不同。Bresnan & Mchombo (1995) 在其开创性论文中从班图语名词类别标记中引用了大量证据来支持词汇完整性原则。他们论证说：“班图语名词类别标记是研究词汇完整性特别富有成果的领域，因为它们横跨句法与形态之间以及屈折与派生之间的边界”（Bresnan & Mchombo 1995: 183）。

班图语名词类别标记在标记名词的数与性、规定限定词、修饰语和谓词的一致形式时，具有屈折与派生的混合性质。一方面，数类别触发句法一致，作为一个屈折过程；另一方面，性类别改变词干的语义类别，因为它们与生命度、构型、位置、大小、复数性或性质等语义属性相关联，这一过程被视为派生性的。标准的形态学分析受到 Doke (1929, 1935) 的强烈倡导，其中类别标记被分析为形态上黏着的语素。然而，这一立场也受到句法分析（如 Myers 1987）或词派生的中心词移位理论（如 Kinyalolo 1991，Carstens 1991）的挑战。Bresnan & Mchombo (1995) 投身于这场争论，通过把若干有效的词汇完整性测试应用于齐切瓦语及其他班图语言名词的类别标记，从班图语名词类别前缀的形态与句法中提取出支持词汇完整性原则的证据。四项主要测试构成了这一论证。

#subsubsec[测试 1：短语递归性]

短语递归性的核心观点是：句法短语修饰语的任意深度嵌入不允许出现在词内成分中。对 Bresnan 和 Mchombo 来说，这一方面结果不一，原因在于所谓的“交替一致”（alternative concord），即修饰语同时与同一个名词上的若干类别标记之一保持一致（Bresnan & Mchombo 1995: 195），如例 (3) 所示。

#ex(3)[
  Chishona（Myers 1987: 104）\
  #gl(("pa-mu-shá", "16-3-home"), ("uyo", "that.3"), ("p-ósé", "16-all"), ("pa-káchéna", "16-white"))
  ‘在那整座白色的房子里’
]

名词“家”前面有两个来自第 16 类和第 3 类的名词类别标记。有趣的是，紧随其后的第一个修饰语与内层的第 3 类标记一致，而后两个修饰语与外层的第 16 类标记一致。Myers (1987) 给出了如下句法表征：

#ex(4)[
  #ctreebox(above: 0.2em, below: 0.2em, ctree(spread: 1.15, (
    [NP],
    ([N′],
      ([N#sub[2] #linebreak() #text(size: 7.4pt)[pa / 第 16 类]]),
      ([NP],
        ([N′],
          ([N#sub[cl] #linebreak() #text(size: 7.4pt)[mu / 第 3 类]]),
          ([NP],
            ([N′],
              ([N #linebreak() #text(size: 7.4pt)[shá / 家]])
            )
          )
        ),
        ([Det], [uyo #linebreak() #text(size: 7.4pt)[that.3]])
      )
    ),
    ([Det], [pósé #linebreak() #text(size: 7.4pt)[16-all]])
  )))
]

这一表征分析也正确地解释了这样一个事实：内层一致的修饰语必须位于外层修饰语之前，正如 (5) 的不合语法性所示。

#ex(5)[
  Chishona\
  #gl(("\*pa-mu-shá", "16-3-home"), ("apo", "that.16"), ("w-ósé", "3-all"), ("pa-káchéna", "16-white"))
]

同样的情况也适用于齐切瓦语，如下面的 (6a)–(6d) 所示。

#ex(6)[
  Chicheŵa\
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, row-gutter: 0.42em, align: (left + top, left + top),
    [a.], [#gl(("pa", "16"), ("mu-dzi", "3-village"), ("p-áthú", "16-our"), ("p-ônse", "16-all"))
      ‘在我们整个村子里’],
    [b.], [#gl(("pa", "16"), ("mu-dzi", "3-village"), ("w-áthú", "3-our"), ("p-ônse", "16-all"))
      ‘在我们整个村子里’],
    [c.], [#gl(("pa", "16"), ("mu-dzi", "3-village"), ("w-áthú", "3-our"), ("w-ônse", "3-all"))
      ‘在我们整个村子里’],
    [d.], [#gl(("\*pa", "16"), ("mu-dzi", "3-village"), ("p-áthú", "16-our"), ("w-ônse", "3-all"))]
  )
]

但 Myers (1987) 的句法分析并不一定适用于所有类别标记。事实上，这些例子中的类别标记 16 属于由 16、17 和 18 组成的处所类别，而交替一致只可能出现在这些处所类别中。至于非处所类别标记，它们前缀于名词和名词词干，没有句法 NP 的递归结构，交替一致在其中不可能出现，如 (7) 所示。

#ex(7)[
  Chicheŵa\
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, row-gutter: 0.42em, align: (left + top, left + top),
    [a.], [#gl(("ka-mu-ndá", "12-3-field"), ("k-ánga", "12-my")) ‘我的小块田地’],
    [b.], [#gl(("\*ka-mu-ndá", "12-3-field"), ("w-ánga", "3-my"))]
  )
]

#subsubsec[测试 2：入向照应岛]

入向照应岛测试也能区分真正的句法短语和派生词。按照这一测试，代词的照应用法和指示用法应当出现在类别标记的短语性 NP 补足语内部。同样，这一点对处所类别标记成立，而对其他类别标记不成立，如 (8) 和 (9) 所示。

#ex(8)[
  Chicheŵa\
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, row-gutter: 0.42em, align: (left + top, left + top),
    [a.], [#gl(("mu", "18"), ("iyi", "9.this")) ‘在这个里面（例如房子里）’],
    [b.], [#gl(("pa", "16"), ("icho", "7.that")) ‘在那个上面（例如帽子上）’],
    [c.], [#gl(("ku", "17"), ("ǐwo", "6.them")) ‘向它们那里（例如南瓜那里）’]
  )
]

#ex(9)[
  Chicheŵa\
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, row-gutter: 0.42em, align: (left + top, left + top),
    [a.], [#gl(("\*chi", "7"), ("iyi", "9.this"))],
    [b.], [#gl(("\*ka", "12"), ("icho", "7.it"))],
    [c.], [#gl(("\*ti", "13"), ("ǐwo", "6.them"))]
  )
]

既然形态词是入向照应岛，(9) 中例子的不合语法性就只能通过这些前缀的形态学分析来解释，而不是 (8) 中所示的句法分析。

#subsubsec[测试 3：可并列性]

正如所预期的那样，处所类别通过可并列性测试。按照句法分析，两个 NP 补足语应当可以在单个类别标记下并列，如下面 (10) 所示。然而其他类别标记未能通过该测试，如 (11) 所示。

#ex(10)[
  Chicheŵa\
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, row-gutter: 0.42em, align: (left + top, left + top),
    [a.], [#gl(("Mu-ku-pít-á", "II.pl/hon.sbj-prog-go-ind"), ("ku", "17"), ("[m-sika", "3-market"), ("kapéná", "or"), ("m-zinda]?", "3-city"))
      ‘你是去市场还是城里？’],
    [b.], [#gl(("A-na-gw-ér-á", "1sbj-rec.pst-fall-appl-ind"), ("m", "18"), ("[chi-tsȋme", "7-well"), ("kapéná", "or"), ("chĭ-gwa]?", "7-valley"))
      ‘他掉进井里还是山谷里了？’],
    [c.], [#gl(("Mu-na-ík-á", "II.pl/hon.sbj-rec.pst-put-ind"), ("pa", "16"), ("[m-pando", "3-chair"), ("kapéná", "or"), ("m-tŏndo]?", "3-mortar"))
      ‘你把它放在椅子上还是臼上了？’]
  )
]

#ex(11)[
  Chicheŵa\
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, row-gutter: 0.42em, align: (left + top, left + top),
    [a.], [#gl(("\*Mu-na-chéz-á", "II.pl/hon.sbj-rec.pst-converse-ind"), ("ndí", "with"), ("m-", "1-"), ("[phunzitsi", "teacher"), ("kapéná", "or"), ("sangalatsi]?", "entertainer"))
      ‘你是与那位老师还是那位表演者交谈了？’],
    [b.], [#gl(("\*A-na-b-á", "1sbj-rec.pst-steal-ind"), ("ka-", "12"), ("[m-pando", "3-chair"), ("kapéná", "or"), ("m-tŏndo]?", "3-mortar"))
      ‘他偷了一把小椅子还是一把小臼？’]
  )
]

#subsubsec[测试 4：空缺]

按照这一测试，处所类别标记之后的名词可以出现空缺。相比之下，其他类别标记都不允许这种空缺，如 (12) 所示。

#ex(12)[
  Chicheŵa\
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, row-gutter: 0.42em, align: (left + top, left + top),
    [a.], [#gl(("A-nyamǎta", "2-boy"), ("a-na-vín-á", "2sbj-rec.pst-dance-ind"), ("njerero", "9.name.of.dance"), ("pa", "16"), ("bwaló", "5.courtyard"), ("lá", "5asc"), ("mfúmú", "9chief"), ("Kapanga", "K."), ("ndí", "and"), ("pá", "16"), ("(bwaló)", "5.courtyard"), ("lá", "5asc"), ("mfúmú", "9chief"), ("Kapatuka.", "K."))
      ‘男孩们在 Kapanga 酋长的院子里、也在 Kapatuka 酋长的（院子）里跳了 njerero 舞。’],
    [b.], [#gl(("\*Kodí", "Q"), ("áná", "2.child"), ("awa", "2this"), ("a-ku-fún-á", "2sbj-prog-want-ind"), ("m-pira", "3-ball"), ("w-á", "3-asc"), ("mphira", "9.rubber"), ("kapéná", "or"), ("m-\*(pira)", "3-(ball)"), ("w-á", "3-asc"), ("nsanza?", "10.rag"))
      ‘这些孩子想要一个橡胶球还是一个破布球？’]
  )
]

所有这些测试表明，处所类别标记在句法上是独立的，而其他所有类别标记都是形态前缀。Bresnan & Mchombo (1995) 对句法类别标记与形态类别标记之间的分化作了解释。按照 Greenberg (1977, 1978) 的假设，尼日尔—刚果语中的类别标记在历史上从句法 NP 成分演变为形态上黏着的词缀，成为前缀或后缀。沿着这一思路，对于原始班图语中大多数成为前缀的类别标记来说，这一历史变化过程可能已经完成，但少数如处所类别则保留了其作为名词成分的句法行为。

据 Bresnan & Mchombo (1995)，一致既在句法上又在形态上得到标记这一事实并不违反词汇完整性原则：

#block(width: 100%, above: 0.5em, below: 0.5em, inset: (left: 1.2em, right: 0.6em))[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.76em)
  #set text(size: 9.3pt)
  通过把 f-结构和 c-结构这些句法层级分离开来，我们便能自然地区分依赖结构的句法原则（如成分顺序）——它们遵守词汇完整性——与依赖功能的句法原则（如一致）——它们不遵守词汇完整性。（Bresnan & Mchombo 1995: 213）
]

在 LFG 框架中，结构形式与句法功能之间的对应一般是不完美的。以班图语名词类别标记为例。在这里，形式的变化可以部分独立于功能的变化。因此，这为词汇完整性原则提供了强有力的支持。通过这一对词汇完整性原则的例示，我们现在接着在 2.2 节讨论论元结构。

#subsec[论元结构与形态句法]

在这一小节中，我们先讨论两种主要构式——施用构式和宾语不对称，主要涉及班图语言——然后概述主要涉及非班图语言的一些近期研究。

#subsubsec[施用构式]

语法功能的讨论在 20 世纪 80 年代和 90 年代初成为焦点（Marantz 1984，Baker 1988a，Alsina 1992，Alsina & Mchombo 1990, 1993，Bresnan & Moshi 1990）。被动、施用、使役等配价变化操作引发了这样一个问题：语法功能（GF）应当被视为初始概念还是派生概念。班图语言对这场讨论贡献很大，因为这些语言以施用、使役和被动语素为特征（例如见 (1b)）。本节集中于 Alsina & Mchombo (1990) 对 Baker (1988b) 关于齐切瓦语施用构式的批评。Baker (1988b) 提出受益者与工具题元角色指派的不对称性。对 Baker 来说，工具题元角色作为与动词相邻的 NP 姐妹被指派，而受益者则是在动词的 PP 补足语中获得题元标记。换言之，受益者通过 PP 间接地从动词获得题元角色，而工具则直接由动词指派题元角色。据 Alsina 和 Mchombo，Baker 的理论在两个方面特别成功（Alsina & Mchombo 1990: 495）：

#ex(13)[
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, row-gutter: 0.36em, align: (left + top, left + top),
    [a.], [语序：在动词短语中，受益者 NP 必须位于客体／受事 NP 之前，而工具 NP 既可位于其前也可位于其后。],
    [b.], [宾语标记：在受益者施用式中，只有施用宾语可以用宾语标记表达；而在工具施用式中，施用宾语或受事／客体宾语都可以如此表达。]
  )
]

与此同时，他们也提出了三类反对 Baker 题元理论不对称性的证据。

#subsubsec[提取事实]

正如 Baker (1988b) 所观察到的，受事或客体在受益者施用式 (14a) 和工具施用式 (15a) 中都可以被提取，但相比之下，不能像提取工具 (15b) 那样提取受益者宾语 (14b)。

#ex(14)[
  Chicheŵa\
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, row-gutter: 0.42em, align: (left + top, left + top),
    [a.], [#gl(("Īyi", "9.this"), ("ndi", "be"), ("mphátso", "9.gift"), ("iméné", "9.rel"), ("chítsîru", "7.fool"), ("chí-ná-gúl-ír-a", "7sbj-pst-buy-appl-fv"), ("atsíkāna.", "2.girls"))
      ‘这就是那个傻子给女孩们买的礼物。’],
    [b.], [#gl(("\*Āwa", "2.these"), ("ndi", "be"), ("atsíkána", "2.girls"), ("améné", "2.rel"), ("chítsîru", "7.fool"), ("chí-ná-gúl-ír-a", "7sbj-pst-buy-appl-fv"), ("mphâtso.", "9.gift"))
      ‘这些就是那个傻子为她们买礼物的女孩们。’]
  )
]

#ex(15)[
  Chicheŵa\
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, row-gutter: 0.42em, align: (left + top, left + top),
    [a.], [#gl(("Īli", "5.this"), ("ndi", "be"), ("dengu", "5.basket"), ("liméné", "5.rel"), ("ányǎni", "2.baboons"), ("á-kú-phwány-ír-a", "2sbj-prog-break-appl-fv"), ("mwǎla.", "3.stone"))
      ‘这就是那些狒狒正用石头砸的篮子。’],
    [b.], [#gl(("Ūwu", "3.this"), ("ndi", "be"), ("mwalá", "3.stone"), ("úméné", "3.rel"), ("ányǎni", "2.baboons"), ("á-kú-phwány-ír-a", "2sbj-prog-break-appl-fv"), ("dēngu.", "5.basket"))
      ‘这就是那些狒狒正用它砸篮子的石头。’]
  )
]

Baker (1988b) 基于非斜格语迹过滤器（nonoblique-trace filter）来解释这些差异。遗憾的是，考虑到齐切瓦语被动句中存在受益者或目标提取的合语法实例（Alsina & Mchombo 1990: 498），整个分析便崩塌了：

#ex(16)[
  Chicheŵa\
  #gl(("Āwa", "2.these"), ("ndi", "be"), ("atsíkána", "2.girls"), ("améné", "2.rel"), ("á-ná-gúl-ír-ídw-á", "2sbj-pst-buy-appl-pass-fv"), ("mphâtso.", "9.gift"))
  ‘这些就是被买了一个礼物的女孩们。’
]

#subsubsec[及物性效应]

Baker 提出的受益者与工具之间的 D-结构区分预言，受益者施用式不能由不及物动词构成。然而 Alsina & Mchombo (1990) 再次证明这是不正确的，如 (17) 所示。

#ex(17)[
  Chicheŵa\
  #gl(("Yêsu", "1.Jesus"), ("a-ná-wá-f-er-a", "1sbj-pst-2obj-die-appl-fv"), ("(anthu).", "2.people"))
  ‘耶稣为他们（人们）死了。’
]

#subsubsec[处所施用式]

据 Alsina & Mchombo (1990: 503)，“处所施用式为评估 Baker (1988b) 的理论提供了关键证据来源”。在 Baker 的理论中，受益者和处所在概念上相似，因为二者都由动词通过介词指派题元。相反，事实表明，考虑到语序、宾语标记和关系化等方面，处所的行为像工具而不像受益者。

因此，鉴于齐切瓦语复杂的形态句法，在处理其施用构式时，经典的转换分析显得颇为困难。

#subsubsec[宾语对称／不对称]

到目前为止，我们简要讨论了一种不对称宾语类型：施用式。本小节将把这种构式与对称类型对照起来作更深入的考察。两类之间的区分与可被动化、宾语一致、与动词邻接等主要宾语句法属性相关。不对称宾语类型的语言意味着动词后 NP 中只有一个表现出主要宾语句法属性；而在对称宾语类型的语言中，有不止一个 NP 可以如此。#footnote[不对称类型包括斯瓦希里语、奇姆维尼语、希贝纳语和齐切瓦语等语言，对称类型包括卢旺达语、基哈亚语、基梅鲁语、马希语和卢希亚语（Luyia 或 Luhya）等语言。] Bresnan & Moshi (1990: 149–157) 根据对基查加语（对称）和齐切瓦语（不对称）的观察，识别了这些类型差异。#footnote[本章例子选自涵盖广泛非洲语言的各种论文。我们无法保证其正字法的一致性。我们能做的只是尽可能按原样转写。在声调方面，符号 ʼ̋ 表示超高调，´ 表示高调，ˇ 表示升调，^ 表示降调，\` 表示低调，ˉ 表示超低调。]

#ex(18)[
  Kichaga\
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, row-gutter: 0.42em, align: (left + top, left + top),
    [a.], [#gl(("N-a̋-ı̋-lyì-í-à", "foc-1sbj-prog-eat-appl-fv"), ("m̀-kà", "1-wife"), ("k-élyà.", "7-food"))
      #text(size: 7.8pt)[V NP#sub[ben] NP#sub[pt]]
      ‘他正为／在他妻子身上吃食物。'],
    [b.], [#gl(("M̀-kà", "1-wife"), ("n-a̋-ı̋-lyì-í-ò", "1sbj-prog-eat-appl-pass"), ("k-élyâ.", "7-food"))
      #text(size: 7.8pt)[NP#sub[ben] V#sub[pas] NP#sub[pt]]
      ‘妻子正因某人吃食物而受益／受害。'],
    [c.], [#gl(("K-èlyá", "7-food"), ("k-ı̋-lyì-í-ò", "7sbj-prog-eat-appl-pass"), ("m̀-kà.", "1-wife"))
      #text(size: 7.8pt)[NP#sub[pt] V#sub[pas] NP#sub[ben]]
      ‘食物正被吃，为／在妻子身上。']
  )
]

基查加语例子 (18b)–(18c) 表明，对称类型中的任何宾语都可以被被动化，但在齐切瓦语中，像 (18c) 这样的例子不合语法（Baker 1988b）。

另一个差异与宾语标记有关，如 (19) 所示。

#ex(19)[
  Kichaga\
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, row-gutter: 0.42em, align: (left + top, left + top),
    [a.], [#gl(("N-a̋-ı̋-m̀-lyì-í-à", "foc-1sbj-prog-1obj-eat-appl-fv"), ("k-èlyâ.", "7-food"))
      #text(size: 7.8pt)[OM#sub[ben]-V#sub[stem] NP#sub[pt]]
      ‘他／她正为／在他／她身上吃食物。'],
    [b.], [#gl(("N-a̋-ı̋-kì-lyí-í-à", "foc-1sbj-prog-7obj-eat-appl-fv"), ("m̀-kà.", "1-wife"))
      #text(size: 7.8pt)[OM#sub[pt]-V#sub[stem] NP#sub[ben]]
      ‘他／她正为／在妻子身上吃它。'],
    [c.], [#gl(("N-a̋-ı̋-kì-ḿ-lyì-ı̋-à.", "foc-1sbj-prog-7obj-1obj-eat-appl-fv"))
      #text(size: 7.8pt)[OM#sub[pt]-OM#sub[ben]-V#sub[stem]]
      ‘他／她正为／在他／她身上吃它。’]
  )
]

在基查加语中，宾语标记可以从多个宾语中的任意一个或全部放在动词上。同样，(19b) 和 (19c) 这样的情况在齐切瓦语中是不允许的。

Bresnan & Moshi (1990) 还从无定宾语删除、相互化和宾语属性互动的角度比较了这两种类型。他们接着讨论了数据对先前理论（Gary & Keenan 1977，Perlmutter & Postal 1983，Marantz 1984，Baker 1988b，Kiparsky 1988）提出的问题。沿着 Alsina & Mchombo (1988)、Bresnan & Kanerva (1989) 和 Alsina (1999) 的思路，Bresnan & Moshi (1990) 表明，LFG 的处理能够为对称和不对称宾语类型提供一个单一的变异参数，所有类型差异都可由此推出，而不必假定两类语言语法中有多个互不相关的差异。为此，他们把句法功能分解为两个关键属性：#box[$[−r]$] 和 #box[$[+o]$]，如 (20) 所示。

#ex(20)[
  #align(center, grid(columns: (auto, auto), column-gutter: 2.2em, row-gutter: 1.0em, align: (left + horizon, left + horizon),
    [#fs(("−r", "−o")) #h(0.4em) subj], [#fs(("+r", "−o")) #h(0.4em) obl#sub[θ]],
    [#fs(("−r", "+o")) #h(0.4em) obj], [#fs(("+r", "+o")) #h(0.4em) obj#sub[θ]]
  ))
]

然而，在施用构式和与格构式中有一个特殊之处。沿着 Alsina & Mchombo (1988)，Bresnan 和 Moshi 承认，对于施用受益者和接受者角色存在一个限制，即它们普遍缺乏 #box[$[+o]$] 分类并接受 #box[$[−r]$] 分类。因此提出了一个不对称宾语参数：

#ex(21)[
  #align(center)[
    #text(size: 8.8pt)[Asymmetrical Object Parameter (AOP)]\
    #v(0.35em)
    #grid(columns: (auto, auto, auto), column-gutter: 1.4em, row-gutter: 0.2em, align: center,
      [], [\*], [],
      [θ], [… ], [θ],
      [|], [], [|],
      $[−r]$, [], $[−r]$
    )
  ]
]

对于齐切瓦语的双及物构式（Mchombo & Firmino 1999），如果施用 NP 是受益者或接受者，它必须与动词邻接；否则，受事 NP 或施用 NP 都可以与动词邻接（Bresnan & Moshi 1990: 172）。作为变异参数，该参数表明只有一个角色可以在内在分类上被归为无受限的。这一思想在 (22) 中加以说明。

#ex(22)[
  #align(center)[
    #text(size: 8.8pt)[‘eat-for〈ag#sub[intr] ben#sub[appl] pt〉’]\
    #v(0.35em)
    #grid(columns: (7.2em, auto, auto, auto), column-gutter: 0.9em, row-gutter: 0.55em, align: (right + horizon, center + horizon, center + horizon, center + horizon),
      [AOP:], $[−o]$, $[−r]$, $[+o]$,
      [defaults:], $[−r]$, [], $[+r]$,
      [ ], [subj], [subj/obj], [obj#sub[θ]],
      [well-formedness:], [subj], [obj], [obj#sub[θ]]
    )
  ]
]

基于 Alsina & Mchombo (1988) 为解释施用构式和与格构式而扩展的内在分类体系，施用的受益者或接受者角色（传统上称为间接宾语）只能是 #box[$[−r]$]，而受事既可以是 #box[$[−r]$] 也可以是 #box[$[+o]$]。同样，在基查加语中，施用的受益者角色将总是 #box[$[−r]$]；然而，由于 AOP 不适用于对称类型，受事既可以是 #box[$[−r]$] 也可以是 #box[$[+o]$]，如 (23) 和 (24) 所示。(23) 的唯一问题在于，两个无受限角色将导致违反功能—论元双唯一性（Function-Argument Biuniqueness）这一最终良构条件，该条件规定每个被表达的词汇角色必须与一个唯一的功能相关联，反之亦然。因此，在主动式中受事角色只能取 #box[$[+o]$] 选项，如 (24) 所示。

#ex(23)[
  #align(center)[
    #text(size: 8.8pt)[‘eat-for〈ag#sub[intr] ben#sub[appl] pt〉’]
    #v(0.3em)
    #grid(columns: (7.2em, auto, auto, auto), column-gutter: 0.9em, row-gutter: 0.55em, align: (right + horizon, center + horizon, center + horizon, center + horizon),
      [], $[−o]$, $[−r]$, $[+o]$,
      [defaults:], $[−r]$, $[+r]$, $[+r]$,
      [], [subj], [subj/obj], [subj/obj],
      [well-formedness:], [subj], [obj], [\*]
    )
  ]
]

#ex(24)[
  #align(center)[
    #text(size: 8.8pt)[‘eat-for〈ag#sub[intr] ben#sub[appl] pt〉’]
    #v(0.3em)
    #grid(columns: (7.2em, auto, auto, auto), column-gutter: 0.9em, row-gutter: 0.55em, align: (right + horizon, center + horizon, center + horizon, center + horizon),
      [], $[−o]$, $[−r]$, $[−o]$,
      [defaults:], $[−r]$, [], $[+r]$,
      [], [subj], [subj/obj], [obj#sub[θ]],
      [well-formedness:], [subj], [obj], [obj#sub[θ]]
    )
  ]
]

这一分析也充分解释了为什么在齐切瓦语中，只有主动式中与动词邻接的宾语才能成为被动式的主语，如 (25) 所示；而在基查加语中，任一宾语都可以被被动化，因为当两个 #box[$[−r]$] 角色之一在被动构式中实现为主语时，另一个可以成为无受限宾语，如 (26) 所示。

#ex(25)[
  #align(center)[
    #text(size: 8.8pt)[‘eat-for〈ag#sub[intr] ben#sub[appl] pt〉’]
    #v(0.3em)
    #grid(columns: (7.2em, auto, auto, auto), column-gutter: 0.9em, row-gutter: 0.55em, align: (right + horizon, center + horizon, center + horizon, center + horizon),
      [AOP:], $[−o]$, $[−r]$, $[+o]$,
      [Passive:], [∅], [], [],
      [defaults:], [], [], $[+r]$,
      [], [], [subj/obj], [obj#sub[θ]],
      [well-formedness:], [subj], [], [obj#sub[θ]]
    )
  ]
]

#ex(26)[
  #align(center)[
    #text(size: 8.8pt)[‘eat-for〈ag#sub[intr] ben#sub[appl] pt〉’]
    #v(0.3em)
    #grid(columns: (7.2em, auto, auto, auto), column-gutter: 0.9em, row-gutter: 0.55em, align: (right + horizon, center + horizon, center + horizon, center + horizon),
      [], $[−o]$, $[−r]$, $[−r]$,
      [Passive:], [∅], [], [],
      [defaults:], [], [subj/obj], [subj/obj],
      [well-formedness:], [subj], [obj], [obj],
      [], [], [], [subj]
    )
  ]
]

LFG 下的单一变异参数同样很好地解释了其他类型差异，即在对称和不对称宾语类型之间观察到的宾语删除、相互化以及宾语属性的互动。

在 LFG 文献中，关于茨瓦纳语的两项近期研究来自 Berg et al. (2013) 和 Pretorius & Berg (2019)。后者提出了一种基于 LFG 的分析，处理茨瓦纳语助动词的时态和体特征。在茨瓦纳语中，表示时态、体和时间的助动词可以在 VP 内并置出现，其顺序由与助动词相关的语义值决定。这里我们集中讨论 Berg et al. (2013)，它分析了带双宾语和双宾语一致语素的茨瓦纳语构式。

#ex(27)[
  Setswana\
  #gl(("Mosadi", "1.woman"), ("o-di-rek-el-a", "1-8-buy-appl-fv"), ("mosetsana.", "1.girl"))
  ‘那个女人给那女孩买它。’
]

#ex(28)[
  #block(breakable: false)[
  #grid(columns: (1fr, 1fr), column-gutter: 1.2em, align: (center + top, center + top),
    [
      #text(size: 8.6pt)[c-structure:] #v(0.2em)
      #ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 1.0, (
        [S],
        ([NP], ([N], [mosadi])),
        ([VP],
          ([V], [odirekela]),
          ([NP], ([N], [mosetsana]))
        )
      )))
    ],
    [
      #text(size: 8.6pt)[f-structure:] #v(0.2em)
      #fs(
        ("pred", "‘rek〈subj,objθ,obj〉’"),
        ("subj", fs(("pred", "‘sadi’"), ("nounclass", "1"))),
        ("objθ", fs(("pred", "‘setsana’"), ("nounclass", "1"))),
        ("obj", fs(("pred", "‘pro’"), ("nounclass", "8"))),
        ("ap", "+"),
        ("class", "1"),
        ("tense", "pres"),
        ("verbtype", "main")
      )
    ]
  )
]
]

最终，这些工作也使用 XLE 语法开发平台提供了这些现象的计算模型#footnote[对 XLE 实现感兴趣的读者可以在 Dione (2013b) 和 Berg et al. (2013) 中看到它们。]。关于论元结构与语法功能的其他 LFG 工作可见于 Zaenen (1984)、Mchombo (1980, 1999a, 2002, 2003, 2004)、Harford (1993) 和 Kioko (1995)。关于班图语言内这一主题的近期论文，可参考 Matambirofa (2010) 和 Matambirofa & Mabugu (2014)。

#subsubsec[非班图语言论元结构的近期研究]

众所周知——至少在 LFG 实践者中间——LFG 对非洲语言的研究一直由对班图语言的分析所开创和主导，正如前面的分析所示。在这一小节中，我们介绍几项涉及班图语族之外四种语言的近期研究：提格利尼亚语、沃洛夫语、索索语和万语，其中后两种属于曼德语族。#footnote[我们要特别感谢一位审稿人，他为我们总结了本节所包含的一些工作的部分内容。] 特别地，这四种语言中都涉及宾语属性的讨论。

#subsubsec[提格利尼亚语研究]

在前面的讨论中，我们已经看到，代词标记与被动类型学等属性之间的关联，在宾语不对称研究中被用作主要宾语地位的证据（Bresnan & Moshi 1990，Alsina & Mchombo 1993，Alsina 1996a）。Kifle (2007) 的分析揭示，提格利尼亚语在其双及物构式中表现出宾语的对称属性，而在其施用构式中表现出不对称属性。

#ex(29)[
  Tigrinya\
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, row-gutter: 0.42em, align: (left + top, left + top),
    [a.], [#gl(("ʔɨt-omɨ", "def-3m.pl"), ("tämäharo", "student.pl"), ("n-ät-i", "obj-def-3m.sg"), ("mäṣɨḥafɨ-ti", "book.pl"), ("tä-wahib-om-wo.", "pass-prf.give-sm.3m.pl-om1.3m.sg"))
      ‘学生们被给了书。’],
    [b.], [#gl(("ʔɨt-i", "def-3m.sg"), ("mäṣɨḥafɨ-ti", "book.pl"), ("nɨ-tämäharo", "obl-student.pl"), ("tä-wahib-u-womɨ.", "pass-prf.give-sm.3m.sg-om1.3m.pl"))
      ‘书被给了学生们。’]
  )
]

接受者 (29a) 和客体 (29b) 表现出主要宾语属性，即二者在被动化中都充当主语。然而可以观察到，在施用构式中，只有客体角色才能在被动化中充当主语，如 (30) 所示。提格利尼亚语中发现的不对称类型似乎是齐切瓦语等班图语言中发现的不对称的逆向版本。

#ex(30)[
  Tigrinya\
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, row-gutter: 0.42em, align: (left + top, left + top),
    [a.], [#gl(("ʔɨt-i", "def-3m.sg"), ("mäṣɨḥafɨ", "book.sg"), ("n-saba", "obl-Saba.f"), ("tä-gäzi-u-la.", "pass-prf.buy-sm.3m.sg-om2.3f.sg"))
      ‘这本书（为）Saba 被买了。’],
    [b.], [#gl(("\*saba", "Saba.F"), ("mäṣɨḥafɨ", "book.sg"), ("tä-gäzi-ʔa", "pass-prf.buy-sm.3f.sg"))]
  )
]

因此，在提格利尼亚语的双及物小句中，对称宾语具有归类为 obj 的 #box[$[−r]$] 特征，而施用构式中的施用宾语充当具有 #box[$[+r]$] 特征的 obj#sub[θ]，动词宾语则是具有 #box[$[−r]$] 特征的 obj。鉴于这些事实，提格利尼亚语数据对关于被动类型学与代词标记限制之间存在关联的主张构成了特殊挑战。当应用于提格利尼亚语时（Kifle 2011），通常用于区分对称宾语和不对称宾语的语法测试并没有汇聚为单一的主要宾语属性。在提格利尼亚语中，施用宾语经常表现出与词汇映射理论（LMT）所预测相反的性质。

#subsubsec[沃洛夫语研究]

在相对较近的研究中，LFG 分析了沃洛夫语形态句法中的多种现象，包括其分裂构式及其与系词构式的关系（Dione 2012）、沃洛夫语附着词与不同语法成分之间的互动（Dione 2013a），以及代词脱落和控制构式（Dione 2019）。此外，还有若干近期工作采取计算方法，在 LFG 框架内处理该语言的各个方面（Dione 2014a,b, 2017, 2020）。

在 Dione 关于沃洛夫语的大量工作中，Dione (2013b) 提出了一种基于 LFG 的分析，采用复杂谓词形成的谓词组合方法处理沃洛夫语中施用—使役的多义现象。他通过把多义后缀分析为携带自己的 PRED（ICATE）论元结构、并与同派生类型的其他后缀共享该结构，为每种派生（施用和使役）设定了一个 a-结构。他的工作重点是沃洛夫语的施用后缀和使役后缀。

#ex(31)[
  Wolof\
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, row-gutter: 0.42em, align: (left + top, left + top),
    [a.], [#gl(("Móodu", "Móodu"), ("la", "foc.3sg"), ("Faatu", "Faatu"), ("wax-al.", "talk-appl"))
      ‘Faatu 跟 MÓODU 说话了。’],
    [b.], [#grid(columns: (auto, auto, auto, auto), column-gutter: 0.7em, row-gutter: 0.22em, align: (center + bottom, center + bottom, center + bottom, left + bottom),
      [Faatu], [Móodu], [-al #text(size: 8.4pt)[comitative:]], [],
      [subj], [obj], [|], [],
      [], [#text(size: 8.0pt)[agt]], [|], [#text(size: 8.6pt)[‘ap〈‘wax〈\_〉’, arg〉’]],
      [], [], [#text(size: 8.0pt)[com]], []
    )]
  )
]

#ex(32)[
  Wolof\
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, row-gutter: 0.42em, align: (left + top, left + top),
    [a.], [#gl(("Faatu", "Faatu"), ("daw-al", "run-caus"), ("woto", "car"), ("bi.", "the"))
      ‘Faatu 让车跑了起来。’],
    [b.], [#grid(columns: (auto, auto, auto, auto), column-gutter: 0.7em, row-gutter: 0.22em, align: (center + bottom, center + bottom, center + bottom, left + bottom),
      [Faatu], [woto], [-al #text(size: 8.4pt)[causative:]], [],
      [subj], [obj], [|], [],
      [], [], [|], [#text(size: 8.6pt)[‘caus〈arg, ‘daw〈\_〉’〉’]],
      [], [#text(size: 8.0pt)[causer]], [], [#text(size: 8.0pt)[causee]]
    )]
  )
]

Dione 提出一个特殊的论元 arg 作为每种派生类型的基质论元。在施用小句 (31b) 中，他假定 arg 承载基质的第二个论元，并且在伴随角色方面欠指定；而在使役小句 (32b) 中，arg 占据主语位置并承载基质的第一个论元。

#subsubsec[曼德语研究]

Nikitina (2011a, 2019) 考察了曼德语言中一种极不寻常的基本语序模式：严格的 S-O-V-X 语序，即主语和宾语位于动词之前，而所有斜格论元和附加语都位于动词之后。例如：

#ex(33)[
  Soso，中曼德语\
  #grid(columns: (2.2em, 2.6em, 2.2em, 2.6em, 2.2em, 3.0em, 2.4em, 2.4em), column-gutter: 0.4em, row-gutter: 0.26em, align: center,
    [S], [O], [V], [], [], [PP], [],
    [ń], [nìngéé], [fíí-mà], [í], [], [má], [],
    [1sg], [cow], [give-FUT], [], [], [2sg], [to]
  )\
  ‘我会给你一头牛。’
]

曼德语言不被视为“真正的”动词末尾语言，因为动词的论元并不在同一动词短语内实现：宾语名词短语必须放在其动词旁边，但后置词论元出现在动词短语之外的位置。

#ex(34)[
  Wan，东南曼德语\
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, row-gutter: 0.42em, align: (left + top, left + top),
    [a.], [#gl(("è", "3sg"), ("[kúnà]VP", "climb"), ("ságlā", "started"), ("[yrɛ", "tree"), ("é", "def"), ("[gó]PP", "in"))
      ‘她开始爬到树上去。’],
    [b.], [#gl(("\*è", "3sg"), ("kúnà", "climb"), ("[yrɛ", "tree"), ("é", "def"), ("[gó]PP", "in"), ("ságlā", "started"))],
    [c.], [#gl(("\*è", "3sg"), ("[yrɛ", "tree"), ("é", "def"), ("[gó]PP", "in"), ("kúnà", "climb"), ("ságlā", "started"))]
  )
]

由于斜格论元 yrɛ é gó 并不与选择它的动词 kúnà 构成句法成分，它不能紧邻该动词出现，如 (34b) 和 (34c) 所示；只有 (34a) 是合语法的，其中动词 kúnà 嵌入在限定动词 ságlā 的非限定补足语中。Nikitina (2019) 用 PP 高附着的表层导向解释来说明后置词论元这种出人意料的放置。

#ex(35)[
  Wan，东南曼德语\
  #gl(("è", "3sg"), ("á", "prog"), ("bɛ̰nì", "fear"), ("lé", "prog"), ("sógò-mù-è", "horse-pl-def"), ("lé", "at"))
  ‘她怕马。’
]

(36) 中的短语结构规则允许 PP 附加到小句上（Nikitina 2008, 2011b）：

#ex(36)[
  #grid(columns: (auto, auto, auto), column-gutter: 1.2em, align: (left + horizon, center + horizon, left + horizon),
    [IP], [⟶], [IP #h(0.4em) PP],
    [], [], [#box[$↑=↓$] #h(1.2em) #box[$(↑ "gf"^* "obl") = ↓$]]
  )
]

Kleene 星号表示 PP 可以在任意嵌入层级贡献关于斜格论元的信息；但 c-结构上的歧义可以在 f-结构中解决，在 f-结构里 PP 与主要动词相关联以满足 f-结构的良构条件。于是，(35) 生成的结构如下所示：

#ex(37)[
  #block(breakable: false)[
  #grid(columns: (1fr, 1fr), column-gutter: 1.2em, align: (center + top, center + top),
    [
      #text(size: 8.6pt)[c-structure:] #v(0.2em)
      #ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 1.0, (
        [IP],
        ([IP],
          ([NP #linebreak() #text(size: 7.6pt)[(↑subj)=↓]], [è #linebreak() #text(size: 7.4pt)[she]]),
          ([I′ #linebreak() #text(size: 7.6pt)[↑=↓]],
            [á bɛ̰nì lé #linebreak() #text(size: 7.4pt)[is afraid]]
          )
        ),
        ([PP #linebreak() #text(size: 7.6pt)[(↑obl)=↓]], [sógò-mù-è lé #linebreak() #text(size: 7.4pt)[of the horses]])
      )))
    ],
    [
      #text(size: 8.6pt)[f-structure:] #v(0.2em)
      #fs(
        ("pred", "‘fear〈subj,obj〉’"),
        ("asp", "prog"),
        ("tense", "pres"),
        ("subj", fs(("pred", "‘pro’"), ("pers", "3"), ("num", "sg"))),
        ("obl", fs(("pred", "‘horse’"), ("num", "pl"), ("def", "+"), ("form", "le")))
      )
    ]
  )
]
]

#subsec[一致]

非洲语言展现出一种有趣的一致现象（Bresnan & Mchombo 1987，Culy 1996，Mchombo 2004，Nsoh 2011）。本节将特别关注代词。两篇专门讨论代词与一致的 LFG 论文是 Bresnan & Mchombo (1987) 和 Dalrymple (2015)。

与其他班图语言一样，齐切瓦语中的主语标记（sm）和宾语标记（om）在其动词形态中表示一致。对 Bresnan 和 Mchombo 来说，om 总是一个并入的代词，但主语 NP 有两种可能：一个与动词在语法上一致的真正主语，或者一个与动词中的主语代词在照应上一致的话题 NP，如 (38) 所示。

#ex(38)[
  #block(breakable: false)[
  #grid(columns: (1fr, 1fr), column-gutter: 1.0em, row-gutter: 1.0em, align: (center + top, center + top),
    [
      #text(size: 8.6pt)[c-structure:] #v(0.2em)
      #ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 0.95, (
        [S],
        ([NP #linebreak() #text(size: 7.4pt)[(↑subj)=↓]], []),
        ([VP #linebreak() #text(size: 7.4pt)[↑=↓]],
          ([V #linebreak() #text(size: 7.2pt)[(↑subj)=↓ #linebreak() (↑pers)=3 #linebreak() (↑gend)=x #linebreak() (↑pred)=‘L〈(↑subj)〉’]]))
      )))
    ],
    [
      #text(size: 8.6pt)[f-structure:] #v(0.2em)
      #fs(
        ("subj", fs(("pers", "3"), ("num", "sg"), ("gend", "x"))),
        ("pred", "‘L〈_〉’")
      )
    ]
  )
  #v(0.6em)
  #grid(columns: (1fr, 1fr), column-gutter: 1.0em, row-gutter: 1.0em, align: (center + top, center + top),
    [
      #text(size: 8.6pt)[c-structure:] #v(0.2em)
      #ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 0.95, (
        [S],
        ([NP #linebreak() #text(size: 7.4pt)[(↑topic)=↓]], []),
        ([VP #linebreak() #text(size: 7.4pt)[↑=↓]],
          ([V #linebreak() #text(size: 7.2pt)[(↑subj)=↓ #linebreak() (↑pred)=‘PRO’ #linebreak() (↑pers)=3 #linebreak() (↑gend)=x #linebreak() (↑pred)=‘L〈(↑subj)〉’]]))
      )))
    ],
    [
      #text(size: 8.6pt)[f-structure:] #v(0.2em)
      #fs(
        ("topic", "[…]"),
        ("subj", fs(("pers", "3"), ("num", "sg"), ("gend", "x"))),
        ("pred", "‘L〈_〉’")
      )
    ]
  )
]
]

在近期一篇论文中，Dalrymple (2015) 对 Yąg Dii 复杂的代词系统进行了深入调查。据她所说，Yąg Dii 为“语言不具有专属于非局部的语法依存关系”这一普遍假设提供了反证。关于 Yąg Dii 四类代词的分布，有以下观察（Dalrymple 2015: 1113）：

#ex(39)[
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, row-gutter: 0.36em, align: (left + top, left + top),
    [a.], [MÍ：可以承担任何语法功能，唯独不能作 Ą̀Ǹ 小句的主语；在 BI 域中是反逻各斯的],
    [b.], [Ą̀Ǹ：必须出现为 Ą̀Ǹ 小句的主语；在 BI 域中是反逻各斯的],
    [c.], [BI：只出现在 BI 域中；可以承担任何语法功能（BI 域内某些从句主语位置除外）；与逻各斯先行语同指],
    [d.], [ÌI：只出现为逻各斯域内的从句主语；与逻各斯先行语同指]
  )
]

以 BI 代词为例（Bohnhoff 1986: 118）：

#ex(40)[
  Yąg Dii\
  #gl(("Nà’á", "Motherᵢ"), ("Ø", "(sheᵢ)"), ("’ǫd", "tells"), ("bà’á", "Father"), ("[Múúsà", "Mosesⱼ"), ("bà", "that"), ("Ø", "(heⱼ)"), ("’ǫ", "says"), ("[bà", "that"), ("biǹ", "he.BIⱼ,∗ᵢ"), ("hį́į́", "wants"), ("lààlɨ", "to.go"), ("kaalɨ]].", "town.to"))
  ‘母亲#sub[i] 告诉父亲，Moses#sub[j] 说，\*她#sub[i]／他#sub[j] 想去城里。’
]

#ex(41)[
  Yąg Dii\
  #gl(("\*Nà’á", "Motherᵢ"), ("Ø", "(sheᵢ)"), ("’ǫd", "tells"), ("bà’á", "Father"), ("[bà", "that"), ("mí", "I"), ("’ǫ", "say"), ("[bà", "that"), ("biǹ", "she.BIᵢ"), ("hį́į́", "wants"), ("lààlɨ", "to.go"), ("kaalɨ]].", "town.to"))
  ‘母亲#sub[i] 告诉父亲，我说她#sub[i] 想去城里。’
]

该分析建立在 LFG 的约束理论之上，其模式如 (42) 所示（Dalrymple 2015: 1114）。

#ex(42)[
  #align(center)[
    #box($(↑ σ "ant") = (("gf"^* "gf"^"pro" ↑) "gf"^"ant") σ$)\
    #v(0.3em)
    #grid(columns: (auto, auto, auto), column-gutter: 1.2em, row-gutter: 0.25em, align: center,
      [限定约束域], [代词的语法功能], [先行语的语法功能])\
    #v(0.55em)
    #box($ "f-structure: " "[" "gf"^"ant" "[" "antecedent" "]" "…" "gf"^* "…" "gf"^"pro" "[" "pronoun" "]" "]" $)
  ]
]

该等式规定，先行语必须位于约束域（gf\* gf#super[pro] ↑）之内。为了约束四类代词的分布，Dalrymple (2015) 受 Bresnan (2001)、Adesola (2006)、Asudeh (2009) 以及 Strahan (2009, 2011) 的启发，把 log 特征加入约束域中普遍可得的特征清单。

Dalrymple 为 BI 提出的约束条件如下：

#ex(43)[
  #align(center)[
    #box($(↑ σ "antecedent") = (("gf"^"log" "gf"^* ↑) "subj") σ$)\
    #v(0.25em)
    #grid(columns: (auto, auto, auto), column-gutter: 1.6em, row-gutter: 0.22em, align: center,
      [1], [2], [3],
      [(→ log)], [¬(→ log)], [])
  ]
]

逻各斯代词必须出现在逻各斯域内，该域是 gf#super[log] 特征的 f-结构值。数字出现在约束等式各元素之下，标示施加约束的位置。例如，数字 2 表明 BI 代词可以嵌入逻各斯域内任意深度，但必须由最近的逻各斯约束者约束：例 (40)–(41) 显示了必须选择最小 BI 域的证据（详见 Dalrymple 2015: 1116）。

#subsec[相互标记]

非洲语言也为 LFG 框架下相互性的分析提供了丰富的语言数据（Mchombo & Ngunga 1994，Dalrymple et al. 1998，Mchombo 1999b）。Hurst (2012) 基于 Hurst (2006, 2010) 考察了冰岛语（日耳曼语）、马达加斯加语（南岛语）和斯瓦希里语（班图语）中的相互构式。

据 Hurst (2006)，马达加斯加语的相互构式通过给动词加前缀 -if- 或 -ifamp- 构成，如 (44) 所示。

#ex(44)[
  Malagasy\
  #gl(("N-ifamp-i-laza", "pst-recp-act-say"), ("ho", "comp"), ("namboly", "pst.cultivate"), ("vary", "rice"), ("Rasoa", "Rasoa"), ("sy", "and"), ("Ravelo.", "Ravelo"))
  ‘Rasoa 和 Ravelo 彼此说对方种了稻子。’
]

Hurst (2006) 提出，动词的配价在 f-结构层面保持不变，相互语素创造了一个由动词选择为内部论元的相互代词。因此，(44) 的词汇条目如下：

#ex(45)[
  #grid(columns: (auto, auto), column-gutter: 1.0em, row-gutter: 0.6em, align: (left + top, left + top),
    [n-ifamp-i-laza #linebreak() #text(size: 8.2pt)[V]],
    [#grid(columns: (auto,), row-gutter: 0.22em, align: left,
      [(↑pred) = ‘say〈(↑subj) (↑xcomp)〉(↑obj)’],
      [(↑xcomp subj) = (↑obj)],
      [(↑obj pred) = ‘pro#sub[rec]’（来自 -ifamp-）],
      [(↑voice) = active],
      [(↑tense) = past]
    )],
    [namboly #linebreak() #text(size: 8.2pt)[V]],
    [#grid(columns: (auto,), row-gutter: 0.22em, align: left,
      [(↑pred) = ‘cultivate〈(↑subj) (↑obj)〉’],
      [(↑voice) = active],
      [(↑tense) = past]
    )],
    [vary #linebreak() #text(size: 8.2pt)[N]],
    [(↑pred) = ‘rice’]
  )
]

此外，Hurst (2010) 考察了斯瓦希里语中的两种相互构式：一种是把参与者并入主语 NP 同时失去一个宾语 NP 的一元构式，另一种是在主语 NP 和伴随短语中分别有两个参与者的二元构式。按照他的 LFG 分析，相互构式的句法（以及较小程度上的语义）行为源于更基本的相互化策略，即通过这种策略使不对称谓词描写对称情境，而不是源于结构特征，即可能涉及附着词和词缀的形成过程。Khumalo (2014) 也使用词汇映射理论（LMT）讨论了恩德贝莱语中类似的（一元和二元）构式。与大多数班图语言一样，恩德贝莱语的相互标记由动词后缀 -an- 标记，如 (46) 所示。

#ex(46)[
  Ndebele\
  #gl(("Aba-ntwana", "2-children"), ("ba-ya-thand-an-a.", "2sm-prs-love-recp-fv"))
  ‘孩子们彼此相爱。’
]

一元构式似乎违反 LMT 中的映射原则，因为每个语义角色都被指派给一个语法功能，反之亦然。根据相互式的语义解释，(46) 中唯一的参与者 abantwana#footnote[关于加泰罗尼亚语相互表达形成的类似分析，见 Alsina (1996b: 260–263)。] 同时充当施事和受益者，如 (47) 所示。

#ex(47)[
  #align(center, grid(columns: (auto, auto), column-gutter: 1.0em, row-gutter: 0.5em, align: (right + horizon, left + horizon),
    [A-structure:], [thanda　〈Agent, Beneficiary〉],
    [F-structure:], [thandana　〈subj〉]
  ))
]

沿着 Hurst (2006, 2010)，Khumalo (2014) 尝试通过提出如下分析来解决这一难题：

#ex(48)[
  #block(breakable: false)[
    #grid(columns: (1fr, 1fr), column-gutter: 1.0em, align: (center + top, center + top),
      [
        #text(size: 8.6pt)[c-structure:] #v(0.2em)
        #ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 1.1, (
          [IP],
          ([VP #linebreak() #text(size: 7.4pt)[↑=↓]],
            ([V #linebreak() #text(size: 7.4pt)[↑=↓]], [-thand-an-a])
          ),
          ([NP #linebreak() #text(size: 7.4pt)[(↑subj)=↓]], [abantwana])
        )))
        #v(0.35em)
        #block(width: 100%)[
          #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
          #text(size: 8.0pt)[V 的标注：(↑pred)=‘love.each.other〈(↑subj),(↑obj)〉’；(↑tense)=prs；(↑voice)=active；(↑obj pred)=‘pro#sub[rec]’。]
        ]
      ],
      [
        #text(size: 8.6pt)[f-structure:] #v(0.2em)
        #fs(
          ("subj", "[“abantwana”]"),
          ("obj", fs(("pred", "‘prorec’"))),
          ("pred", "‘-thandana〈(↑subj), (↑obj)〉’"),
          ("voice", "active"),
          ("tense", "prs")
        )
      ]
    )
  ]
]

在这一分析中，相互代词由相互语素通过定义 -an-：(↑obj pred) = ‘pro#sub[rec]’ 许可。至于二元构式，Hurst (2010) 提出，伴随 NP 应被视为论元—附加语，它不能获得题元角色，但关键地在 a-结构中得到许可。

#subsec[处所倒装]

非洲语言中处所成分的讨论也引起了相当大的关注（Bresnan & Kanerva 1989，Bresnan 1991, 1994，Moshi 1995，Morapedi 2010）。有趣的是，与英语中的 PP 处所不同，处所成分具有 NP 结构，可以自由出现在主语和宾语位置。处所短语在 (49a) 中是主语，在 (49b) 中是宾语。例 (49c) 是 (49a) 的被动化版本，其中处所是介词“by”的宾语。如 (49) 所示，处所主语也可见强制性的主谓一致。

#ex(49)[
  Chicheŵa（Bresnan 1991: 58）\
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, row-gutter: 0.42em, align: (left + top, left + top),
    [a.], [#gl(("Ku", "17"), ("San", "San"), ("José", "Jose"), ("kú-ma-ndi-sangalâts-a.", "17-sbj-prs.hab-I.sg.obj-please-ind"))
      ‘（待在）San Jose 让我很开心。’],
    [b.], [#gl(("Ndí-ma-kónd-á", "I.sg.sbj-prs.hab-love-ind"), ("ku", "17"), ("San", "San"), ("Josê.", "Jose"))
      ‘我喜欢待在 San Jose。’],
    [c.], [#gl(("Ndí-ma-sangalats-ídw-á", "I.sg.sbj-prs.hab-please-pass-ind"), ("ndí", "by"), ("ku", "17"), ("San", "San"), ("Josê.", "Jose"))
      ‘我因（待在）San Jose 而感到开心。’]
  )
]

处所成分的另一个显著特征体现在处所倒装构式中。

#ex(50)[
  Chicheŵa（Bresnan 1991: 60）\
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, row-gutter: 0.42em, align: (left + top, left + top),
    [a.], [#gl(("A-lendô-wo", "2-visitor-2those"), ("a-na-bwér-á", "2sbj-rec.pst-come-ind"), ("ku-mu-dzi.", "17-3-village"))
      ‘那些访客来到了村里。’],
    [b.], [#gl(("Ku-mu-dzi", "17-3-village"), ("ku-na-bwér-á", "17sbj-rec.pst-come-ind"), ("a-lendô-wo.", "2-visitor-2those"))
      ‘来到村里的是那些访客。’]
  )
]

处所成分 ku-mu-dzi 是不及物动词（或被动词）的斜格补足语，并发生如 (50b) 所示的处所倒装。按照 Bresnan 和 Kanerva 的分析，“倒装主语是题元主语、句法宾语，并且是话语中的呈现焦点”（1989: 38），这可以通过把特殊主语默认值推广为焦点主语默认值来解释：#footnote[特征 [f] 指呈现焦点属性，expl 表示可以替代 loc 分类的虚位主语。]

#ex(51)[
  #align(center)[
    #grid(columns: (auto, auto), column-gutter: 1.0em, row-gutter: 0.15em, align: center,
      [$[f]$], [loc / expl],
      [], [|],
      [], [$[−r]$]
    )
  ]
]

关于焦点特征 [f]#footnote[Bresnan & Kanerva (1989) 是另一篇又长又复杂的论文。为简洁起见，我们无法在此纳入所有细节，但我们鼓励对分析感兴趣的读者阅读全文。] 在齐切瓦语中的分布有一条约束：只有客体论元可以携带有 [f] 特征，而且只有它是被表达的最高角色时才可以。

Morapedi (2010) 论证说，茨瓦纳语的动词前处所 NP 不是主语，而是为主题开启场景的话题，因为动词前处所 NP 不能通过主属性测试，而动词后 NP 则表现出非宾语的特征。

#subsec[连动动词与复杂谓词]

复杂谓词可以定义为由不止一个语法元素（语素或词）组成的谓词，其中每个元素都为复杂谓词的信息贡献非平凡的一部分（Alsina et al. 1997）。在 LFG 框架内，开创性工作由 Alsina (1993, 1994)、Butt (1995, 1998)、Frank (1996)、Bodomo (1996, 1997) 和 Mohanan (1997) 完成。

Bodomo (1996) 对达加雷语和阿坎语中两类（使役和受益）连动构式提出了一系列句法和语义测试，论证各种动词确实作为一个单位、以复杂谓词的形式起作用。

#ex(52)[
  Dagaare\
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, row-gutter: 0.42em, align: (left + top, left + top),
    [a.], [#gl(("Báyúó", "Bayuo"), ("dà", "pst"), ("ngmɛ-ø", "beat-prf"), ("lá", "foc"), ("Áyúó", "Ayuo"), ("lɔɔ-ø.", "caus+fall-prf"))
      ‘Bayuo 把 Ayuo 打倒了。'],
    [b.], [#gl(("Ò", "he"), ("dà", "pst"), ("dé", "take"), ("lá", "foc"), ("à", "def"), ("bíé", "child"), ("zèglè", "seat"), ("bàrè.", "leave"))
      ‘他让孩子坐下了。’]
  )
]

#ex(53)[
  Akan\
  #gl(("Kofi", "Kofi"), ("fa-a", "take-prf"), ("ntoma", "cloth"), ("ma-a", "give-prf"), ("me.", "me"))
  ‘Kofi 给我拿了一块布。’
]

Bodomo 采纳并扩展了 Alsina (1994) 的谓词组合思想，以许可把连动构式的 pred 特征组合成单一的谓词链特征，标记为 predchain。由于在标准 LFG 中不能与 pred 值进行合一，Alsina 用标注 ↑=H↓ 替换中心词上的标注 ↑=↓，从而允许 pred 值被组合而不是被合一，表示如下：

#ex(54)[
  #align(center)[
    #grid(columns: (auto, auto), column-gutter: 0.8em, row-gutter: 0.3em, align: (left + horizon, left + top),
      [#box[$↑= H↓$]], [#box[$equiv_"def"$] #box[$(↑ \\ "pred") = (↓ \\ "pred")$]],
      [], [#box[$(↑ "pred") = F((↓ "pred"), (→H "pred"))$]]
    )
  ]
]

这一定义说的是：如果一个 c-结构节点带有中心词等式，那么它的特征与母节点 M 的特征相同，唯 pred 除外；它的 pred 特征与其中心词姐妹节点的 pred 特征组合，产生 M 的 pred 特征。据 Bodomo，Alsina 对经典 LFG 记法的扩展建立在一个假设之上：参与组合的 preds 之一必须是不完整的。然而，很难认为达加雷语和阿坎语连动构式数据中的任何动词比其他动词更不完整。一个解决办法是像 Baker (1989) 那样，把中心词概念区分为次级中心词和主要中心词。连动构式中的一些谓词在中心性方面于是可以成为其他谓词的次级谓词。正是这些“次级谓词”相当于 Alsina 所用意义上的不完整谓词。这样，连动构式就可以进行谓词组合，从而许可 predchain 的存在，如 (55) 所示。

#ex(55)[
  #block(breakable: false)[
  #grid(columns: (1fr, 1fr), column-gutter: 1.0em, align: (center + top, center + top),
    [
      #text(size: 8.6pt)[c-structure:] #v(0.2em)
      #ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 0.8, (
        [IP],
        ([NP], ([N], [Báyúó])),
        ([I′],
          ([I], [past #linebreak() dà]),
          ([VP],
            ([V′],
              ([V #linebreak() #text(size: 7.4pt)[↑=H↓]], [ngmɛ lá]),
              ([NP], ([N′], ([N], [Áyúó]))),
              ([V′],
                ([V #linebreak() #text(size: 7.4pt)[↑=H↓]], [lɔɔ])
              )
            )
          )
        )
      )))
    ],
    [
      #text(size: 8.6pt)[f-structure:] #v(0.2em)
      #fs(
        ("predchain", "‘ngmɛ lá〈f1, f2〉’"),
        ("tense", "pst"),
        ("aspect", "prf"),
        ("subj", fs(("pred", "‘Báyúó’"), ("num", "sg"), ("gend", "masc"))),
        ("obj", fs(("pred", "‘Áyúó’"), ("num", "sg"), ("gend", "masc")))
      )
    ]
  )
]
]

关于非洲语言连动构式的 LFG 分析的更多近期工作可见于 Nyampong (2015) 和 Lovestrand (2018)。

#subsec[话语功能]

话语功能构成了非洲语言学中另一个主题。主要的 LFG 工作包括 Kanerva (1990)、Bresnan (1995)、Mchombo (2003)、Marfo & Bodomo (2005)、Mchombo & Morimoto (2009) 和 Abubakari (2018)。其中，Marfo & Bodomo (2005) 在处理阿坎语的 wh-疑问词前置和焦点构式时，尝试了一种基于约束的分析——最优性理论 LFG（OT-LFG），因而尤为突出。研究表明，wh-疑问词前置和焦点构式在 c-结构和 f-结构上本质上共享共同表征，但二者在信息（i-）结构上存在差异。阿坎语的 Q 词前置是指，通过使用一个称为焦点标记（focus）的附着语素 na 置于前置 Q 词的右缘，把 Q 词移位到句外位置的左边缘，如 (56) 所示。

#ex(56)[
  Akan\
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, row-gutter: 0.42em, align: (left + top, left + top),
    [a.], [#gl(("[IP Pàpá", "Father"), ("rè-sèré", "prog-laugh"), ("hwáí]", "who"))
      ‘父亲在笑谁？’],
    [b.], [#gl(("Hwáíᵢ", "who"), ("nà", "foc"), ("[IP Pàpá", "father"), ("ré-séré", "prog-laugh"), ("nóᵢ]", "3sg"))
      ‘父亲在笑谁？’]
  )
]

(56a) 和 (56b) 都是阿坎语中合法的疑问形式。另一方面，在阿坎语的焦点构式中，为了强调而有意使用对比信息（确定性信息），如 (57) 所示。Q 词前置和焦点构式本质上共享一个共同的有标记范畴配置，即 [FOCP XP na [IP …]]。

#ex(57)[
  Akan\
  #gl(("[FOCP ɛmóóᵢ", "rice"), ("nà", "foc"), ("[IP ɔbáá", "lady"), ("nó", "def"), ("[VP nóá", "cook.hab"), ("[NP Øᵢ]]]", ""), ("e", ""))
  ‘那位女士煮的是米饭。’
]

沿着 Boadi (1990)，Marfo & Bodomo (2005) 论证说，Q 词前置缺乏语义对比，因为 Q 词实际上本身就固有地带有焦点标记。因此，二者在焦点类型（f-type）方面的 i-结构存在差异：

#ex(58)[
  #grid(columns: (1fr, 1fr), column-gutter: 1.0em, align: (left + top, left + top),
    [
      #text(size: 8.8pt)[a. Q 词前置：] #v(0.2em)
      #fs(
        ("focus", fs(("f-type", "neutral"), ("i-pred", "‘hwai’"))),
        ("bck", "[Pàpá réséré nó]")
      )
    ],
    [
      #text(size: 8.8pt)[b. 焦点：] #v(0.2em)
      #fs(
        ("focus", fs(("f-type", "contrastive"), ("i-pred", "‘ɛmóó’"))),
        ("bck", "[ɔbáá nó nóá]")
      )
    ]
  )
]

这两个构式之间的语义区分在 OT-LFG 框架中通过给以下 i-／c-结构对应／对齐约束排序而进一步显示出来（Choi 2001）：

#ex(59)[
  #grid(columns: (1.5em, 1fr), column-gutter: 0.4em, row-gutter: 0.36em, align: (left + top, left + top),
    [a.], [NEW-L：[+new] 在出现的构式中向左对齐。],
    [b.], [PROM-L：[+prom] 在出现的构式中向左对齐。],
    [c.], [NEUT-L：[+neut] 在出现的构式中向左对齐。],
    [d.], [CONST-L：[+const] 在出现的构式中向左对齐。]
  )
]

#ex(60)[
  #align(center)[
    #text(size: 8.8pt)[NEW-L » PROM-L » CONST-L » NEUT-L]\
    #v(0.25em)
    #table(
      columns: (2.0em, 1fr, auto, auto, auto, auto),
      column-gutter: 5pt,
      stroke: 0.45pt + luma(135),
      inset: (x: 4pt, y: 3.2pt),
      align: (left + horizon, left + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
      [], [#box($ "[" "FOCP" " " "NP"_i " " "na" " " "[" "IP" " " "Pro"_i " " "[" "VP" " " "V" " " "NP" "]" "]" "]" $)#footnote[这一最优候选在论文较早的一节中通过 OT 对 Q 词前置和焦点构式二者都生成为 [FOCP NP#sub[i] na [IP Pro#sub[i] [VP V NP]]]。我们鼓励感兴趣的读者阅读全文。]],
      [#rotate(-90deg, reflow: true)[#text(size: 8.0pt)[NEW-L]]], [#rotate(-90deg, reflow: true)[#text(size: 8.0pt)[PROM-L]]], [#rotate(-90deg, reflow: true)[#text(size: 8.0pt)[CONST-L]]], [#rotate(-90deg, reflow: true)[#text(size: 8.0pt)[NEUT-L]]],
      [a.], [#box($ "[" "FOCP" " " "ɛmóó"^("+CONST,+NEW,+PROM") " " "nà" " " "[" "IP" " " "Pro"_i " " "[" "VP" " " "V" " " "NP" "]" "]" "]" $)], [], [], [], [\*],
      [b.], [#box($ "[" "FOCP" " " "Hwáí"^("+NEUT,+NEW,+PROM") " " "nà" " " "[" "IP" " " "na" " " "[" "IP" " " "Pro"_i " " "[" "VP" " " "V" " " "NP" "]" "]" "]" "]" $)], [], [], [\*!], [],
    )
  ]
]

(60) 中的表格说明了几个问题。第一，由于 Q 词和焦点成分在 i-结构中都标为“[+prom] [+new]”，并且二者都位于 Spec-FOCP，显然 ((59a)–(59b)) 中的 i-／c-结构对应约束在两个构式中都会得到满足。然而，Q 词前置和焦点构式通过投射的 i-结构（见 58）在语义上被分别区分成“话语中性”和“话语对比”。Q 词前置和焦点这两种不同的语义取向在约束术语 ((59c)–(59d)) 中得到表达。第二，当需要建立焦点构式中的 i-／c-结构和谐对齐（即焦点成分与 Spec-FOCP 位置之间的对应，相对于前置 Q 词与 Spec-FOCP 位置之间的和谐对齐）时，CONST-L 必须关键地高于 NEUT-L。第三，CONST-L 与 NEW-L／PROM-L 之间的排序几乎无关紧要，因为前置 Q 词和焦点成分都位于 Spec-FOCP 并且都指定了 [+new]/[+prom]。第四，焦点构式胜过前置 Q 词构式这一事实并不意味着 Q 词前置构式不合语法，因为 CONST-L 和 NEUT-L 只是由各自语义内容所激发的必要约束，用以引起对 Q 词前置和焦点构式之间语义区分的注意。它只说明，与焦点构式不同，Q 词前置构式中没有实现语义对比。

本章这一主体部分记录了非洲语言一组多样的特征，并展示了它们在 LFG 框架中如何得到分析。在第 3 节中，我们将总结 LFG 在分析非洲语言方面所发挥的重要作用。

#sec[LFG 对理解非洲语言现象的贡献]

总的来说，许多非洲语言以丰富的形态句法属性、叠置的屈折语素以及同一语素的派生与屈折混合用法为特征，这些特征给句法移位方法带来了严峻挑战（Mchombo 1980，Mchombo & Mtenje 1983，Bresnan 1994）。LFG 在 20 世纪 70 年代的出现为这种情况提供了一个重要的替代方案。Petzell (2004) 在处理班图语言某些现象时比较了 LFG 与转换理论，得出结论：LFG 更适合对班图语言的句法和形态问题进行表层导向的词汇分析。事实上，在 LFG 这样的基于约束的语法理论下所做的非洲语言研究显示，多层并行的结构分析有助于借助合一在不同语法层面上理解一个现象，正如我们已在第 2 节所展示的那样。Bresnan & Kanerva (1989) 对此作了准确的表述：

#block(width: 100%, above: 0.5em, below: 0.5em, inset: (left: 1.2em, right: 0.6em))[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.76em)
  #set text(size: 9.3pt)
  生成语法的架构一直主要是通过同一种句法句子结构的配置来表征相互独立的语法组织层级；然而，限制句法表征之间派生关系的需要，与所表征内容实际上的分歧相冲突。尽管把题元关系、结构关系和功能关系叠加到同一个句法表征上是可能的，但只有对语法进行自然的分解，才能使我们发现语言更深层的原则。（Bresnan & Kanerva 1989: 38）
]

毫无疑问，非洲语言与 LFG 彼此都很有价值。一方面，非洲语言为检验 LFG 框架的充分性提供了一个特别丰富的经验领域；另一方面，LFG 为考察这些语言的本质提供了一种资源丰富的理论工具（Kroeger 2007）。

#sec[结论]

在本章中，我们在第 1 节首先简要概述了非洲的语言状况以及非洲语言主要特征的快照。接着在第 2 节中，我们说明了 LFG 如何被用来分析其中一些显著特征，涵盖词汇完整性原则、施用构式、宾语不对称、一致、相互标记、处所倒装、连动动词与复杂谓词以及话语功能等主题。在完成所有这些工作的过程中，本章的分析既指出了非洲语言对 LFG 发展的主要贡献，也反过来指出了 LFG 对理解非洲语言现象的主要贡献，如第 3 节所示。

当然，为了使本章保持足够简洁，还有一些主题我们未能在此充分讨论。这些主题包括使役（Alsina 1992）、与格与被动（Mchombo 1980）、比较级（Beermann et al. 2005）、否定（Bond 2016）、范畴错配／混合范畴（Bresnan 1995，Bresnan & Mugane 2006，Morimoto 2002）等等。看来大部分工作#footnote[正如我们的一位审稿人所指出的，班图语中许多关键的 LFG 论文来自 20 世纪 90 年代，而近来相关工作相对较少。与此同时，在 LFG 之外，特别是在 GB/MP 以及包括处所倒装、施用式、一致等在内的变异比较研究中，出现了一股班图热。然而，非洲语言学的这些当前趋势尚未在 LFG 共同体中得到充分处理。另一方面，LFG 的近期趋势也尚未专门与非洲语言联系起来。这包括部分一致（Sadler 2016）和信息结构效应。关于这些非洲语言现象的更多讨论可见 Downing & Marten (2019) 和 Agwuele & Bodomo (2018)。] 都是在班图语言内部完成的，尽管近年来其他语言的研究成果也日益增多。我们完全同意 Henderson (2011) 的看法：未来对非洲语言的研究需要更多的比较工作。这样的工作不仅将影响 LFG，也将以更深刻的方式影响整个句法理论。

#sec[致谢]

我们要感谢许多人在撰写本章时给予的帮助。首先，我们感谢编辑 Mary Dalrymple 把这项重要的任务——概述 LFG 对非洲语言的研究——交给我们。我们感谢 Tatiana Nikitina 和四位匿名审稿人提出批评性和富有洞见的意见，这些意见使本章得以改进。我们愿把本章献给非洲语言 LFG 分析的开创者们。在这方面，Sam Mchombo 教授尤其值得提及，因为他与 Joan Bresnan、Alex Alsina 等杰出 LFG 学者合作做出了数量与质量俱佳的贡献。

#sec[缩略语]

除莱比锡标注规则中的缩略语外，本章还使用以下缩略语。

#align(center)[
  #table(
    columns: (auto, 1fr, auto, 1fr),
    column-gutter: (1.2em, 0.4em, 1.2em),
    stroke: 0.35pt + luma(160),
    inset: (x: 5pt, y: 3pt),
    align: (left + horizon, left + horizon, left + horizon, left + horizon),
    table.header(table.cell(colspan: 4, align: center, text(weight: "bold")[缩略语])),
    [9-、3- 等], [（名词）第 9 类、第 3 类等], [appl], [施用式],
    [asc], [结合态], [fv], [词尾元音],
    [hab], [惯常体], [hon], [敬称],
    [om], [宾语标记], [pl], [复数（也用于对个人的敬称）],
    [rec.pst], [近过去时], [sm], [主语标记],
    [t], [时态], [], []
  )
]

#refhead()

#refitem[Abubakari, Hasiyatu. 2018. Aspects of Kusaal grammar: The syntax-information structure interface. Vienna: University of Vienna. (Doctoral dissertation).]
#refitem[Adesola, Oluseye Peter. 2006. A-bar dependencies in the Yoruba reference-tracking system. Lingua 116. 2068–2106. DOI: 10.1016/j.lingua.2005.06.001.]
#refitem[Agwuele, Augustine & Adams Bodomo. 2018. The Routledge handbook of African linguistics. Abingdon/New York: Routledge.]
#refitem[Alsina, Alex. 1992. On the argument structure of causatives. Linguistic Inquiry 23. 517–555.]
#refitem[Alsina, Alex. 1993. Predicate composition: A theory of syntactic function alternations. Stanford: Stanford University. (Doctoral dissertation).]
#refitem[Alsina, Alex. 1994. A theory of complex predicates: Evidence from causatives in Bantu and Romance. Draft, later published as Alsina (1997).]
#refitem[Alsina, Alex. 1996a. Passive types and the theory of object asymmetries. Natural Language & Linguistic Theory 14. 673–723. DOI: 10.1007/bf00133361.]
#refitem[Alsina, Alex. 1996b. The role of argument structure in grammar: Evidence from Romance (CSLI Lecture Notes). Stanford: CSLI Publications.]
#refitem[Alsina, Alex. 1997. Causatives in Bantu and Romance. In Alex Alsina, Joan Bresnan & Peter Sells (eds.), Complex predicates, 203–246. Stanford: CSLI Publications.]
#refitem[Alsina, Alex. 1999. Where’s the mirror principle? The Linguistic Review 16. 1–42. DOI: 10.1515/tlir.1999.16.1.1.]
#refitem[Alsina, Alex, Joan Bresnan & Peter Sells (eds.). 1997. Complex predicates. Stanford: CSLI Publications.]
#refitem[Alsina, Alex & Sam A. Mchombo. 1988. Lexical mapping in the Chicheŵa applicative construction. Unpublished manuscript, Stanford University and University of California, Berkeley.]
#refitem[Alsina, Alex & Sam A. Mchombo. 1990. The syntax of applicatives in Chicheŵa: Problems for a theta theoretic asymmetry. Natural Language & Linguistic Theory 8(4). 493–506. DOI: 10.1007/bf00133691.]
#refitem[Alsina, Alex & Sam A. Mchombo. 1993. Object asymmetries and the Chicheŵa applicative construction. In Sam A. Mchombo (ed.), Theoretical aspects of Bantu grammar 1, 17–45. Stanford: CSLI Publications.]
#refitem[Arka, I Wayan & Li-Chen Yeh. 2023. LFG and Austronesian languages. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 1289–1367. Berlin: Language Science Press. DOI: 10.5281/zenodo.10186000.]
#refitem[Asudeh, Ash. 2009. Reflexives in the correspondence architecture. Slides of a talk presented at the University of Iceland.]
#refitem[Baker, Mark C. 1988a. Incorporation: A theory of grammatical function changing. Chicago: University of Chicago Press.]
#refitem[Baker, Mark C. 1988b. Theta theory and the syntax of applicatives in Chicheŵa. Natural Language & Linguistic Theory 6. 353–389. DOI: 10.1007/bf00133903.]
#refitem[Baker, Mark C. 1989. Object sharing and projection in serial verb constructions. Linguistic Inquiry 20. 513–553.]
#refitem[Beermann, Dorothee, Jonathan Brindle, Lars Hellan, Solomon Tedla, Janicke Furberg, Florence Bayiga, Yvonne Otoo & Mary Esther Kropp Dakubu. 2005. A comparison of comparatives. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’05 conference, 42–53. Stanford: CSLI Publications.]
#refitem[Berg, Ansu, Rigardt Pretorius & Laurette Pretorius. 2013. The representation of Setswana double objects in LFG. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’13 conference, 398–418. Stanford: CSLI Publications.]
#refitem[Boadi, Lawrence A. 1990. Questions in Akan. Frankfurter Afrikanistische Blätter 2. 70–92.]
#refitem[Bodomo, Adams. 1996. Complex predicates: The case of serial verbs in Dagaare and Akan. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’96 conference. Stanford: CSLI Publications.]
#refitem[Bodomo, Adams. 1997. Paths and pathfinders: Exploring the syntax and semantics of complex verbal predicates in Dagaare and other languages. Trondheim: Norwegian University of Science & Technology. (Doctoral dissertation).]
#refitem[Bodomo, Adams. 2017. African languages, linguistics, and literatures: Exploring global interdisciplinary research trends in the humanities (Inaugural Lecture Monographs Series 1). Berlin: Galda Verlag.]
#refitem[Bohnhoff, Lee E. 1986. Ya̧g Dii (Duru) pronouns. In Ursula Wiesemann (ed.), Pronominal systems, 103–129. Tübingen: Gunter Narr Verlag.]
#refitem[Bond, Oliver. 2016. Negation through reduplication and tone: Implications for the lexical functional grammar/paradigm function morphology interface. Journal of Linguistics 52. 277–310.]
#refitem[Bresnan, Joan. 1990. African languages and syntactic theories. Studies in the Linguistic Sciences 20. 35–48.]
#refitem[Bresnan, Joan. 1991. Locative case vs. locative gender. In Proceedings of the 17th annual meeting of the Berkeley linguistics society: General session and parasession on the grammar of event structure, 53–68. DOI: 10.3765/bls.v17i0.1615.]
#refitem[Bresnan, Joan. 1994. Locative inversion and the architecture of Universal Grammar. Language 70(1). 72–131. DOI: 10.2307/416741.]
#refitem[Bresnan, Joan. 1995. Category mismatches. In Akinbiyi Akinlabi (ed.), Theoretical approaches to African linguistics, 19–46. Trenton, NJ: Africa World Press.]
#refitem[Bresnan, Joan. 2001. Lexical-Functional Syntax. Oxford: Blackwell.]
#refitem[Bresnan, Joan & Jonni M. Kanerva. 1989. Locative inversion in Chicheŵa: A case study of factorization in grammar. Linguistic Inquiry 20(1). 1–50.]
#refitem[Bresnan, Joan & Ronald M. Kaplan. 1982. Introduction: Grammars as mental representations of language. In Joan Bresnan (ed.), The mental representation of grammatical relations, xvii–lii. Cambridge, MA: The MIT Press.]
#refitem[Bresnan, Joan & Sam A. Mchombo. 1987. Topic, pronoun, and agreement in Chicheŵa. Language 63(4). 741–782. DOI: 10.2307/415717.]
#refitem[Bresnan, Joan & Sam A. Mchombo. 1995. The lexical integrity principle: Evidence from Bantu. Natural Language & Linguistic Theory 13(2). 181–254. DOI: 10.1007/bf00992782.]
#refitem[Bresnan, Joan & Lioba Moshi. 1990. Object asymmetries in comparative Bantu syntax. Linguistic Inquiry 21. 147–186.]
#refitem[Bresnan, Joan & John Mugane. 2006. Agentive nominalizations in Gĩkũyũ and the theory of mixed categories. In Miriam Butt, Mary Dalrymple & Tracy Holloway King (eds.), Intelligent linguistic architectures: Variations on themes by Ronald M. Kaplan, 201–234. Stanford: CSLI Publications.]
#refitem[Butt, Miriam. 1995. The structure of complex predicates in Urdu (Dissertations in Linguistics). Stanford: CSLI Publications.]
#refitem[Butt, Miriam. 1998. Constraining argument merger through aspect. In Erhard Hinrichs, Andreas Kathol & Tsuneko Nakazawa (eds.), Complex predicates in nonderivational syntax, 73–113. Leiden: Brill.]
#refitem[Carstens, Vicki. 1991. The morphology and syntax of determiner phrases in Kiswahili. Los Angeles: University of California, Los Angeles. (Doctoral dissertation).]
#refitem[Choi, Hye-Won. 2001. Phrase structure, information structure and resolution of mismatches. In Peter Sells (ed.), Formal and empirical issues in Optimality Theoretic Syntax, 17–62. Stanford: CSLI Publications.]
#refitem[Creissels, Denis & Jeff Good. 2018. Current issues in African morphosyntax. In Tom Güldemann (ed.), The languages and linguistics of Africa, 709–788. Berlin/Boston: De Gruyter Mouton. DOI: 10.1515/9783110421668-007.]
#refitem[Culy, Christopher D. 1996. Agreement and Fula pronouns. Studies in African Linguistics 25(1). 1–27. DOI: 10.32473/sal.v25i1.107402.]
#refitem[Dalrymple, Mary. 2015. Obligatory nonlocal binding: An exclusively long distance anaphor in Ya̧g Dii. Natural Language & Linguistic Theory 33. 1089–1120. DOI: 10.1007/s11049-015-9282-z.]
#refitem[Dalrymple, Mary, Makoto Kanazawa, Yookyung Kim, Sam A. Mchombo & Stanley Peters. 1998. Reciprocal expressions and the concept of reciprocity. Linguistics and Philosophy 21(2). 159–210.]
#refitem[Dione, Cheikh M. Bamba. 2012. An LFG approach to Wolof cleft constructions. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’12 conference, 157–176. Stanford: CSLI Publications.]
#refitem[Dione, Cheikh M. Bamba. 2013a. Handling Wolof clitics in LFG. In Christine Meklenborg Salvesen & Hans Petter Helland (eds.), Challenging clitics, 87–118. Amsterdam: John Benjamins. DOI: 10.1075/la.206.04dio.]
#refitem[Dione, Cheikh M. Bamba. 2013b. Valency change and complex predicates in Wolof: An LFG account. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’13 conference, 232–252. Stanford: CSLI Publications.]
#refitem[Dione, Cheikh M. Bamba. 2014a. LFG parse disambiguation for Wolof. Journal of Language Modelling 2(1). 105–165. DOI: 10.15398/jlm.v2i1.81.]
#refitem[Dione, Cheikh M. Bamba. 2014b. Pruning the search space of the Wolof LFG grammar using a probabilistic and a constraint grammar parser. In Proceedings of the 9th International Conference on Language Resources and Evaluation (LREC’14), 2863–2870. European Language Resources Association (ELRA).]
#refitem[Dione, Cheikh M. Bamba. 2017. Finite-state tokenization for a deep Wolof LFG grammar. In Victoria Rosén & Koenraad De Smedt (eds.), The very model of a modern linguist – In honor of Helge Dyvik, vol. 8. Bergen: Bergen Language & Linguistics Studies (BeLLS). DOI: 10.15845/bells.v8i1.1340.]
#refitem[Dione, Cheikh M. Bamba. 2019. Clause structure, pro-drop and control in Wolof: An LFG/XLE perspective. Nordic Journal of African Studies 28(3). 1–26.]
#refitem[Dione, Cheikh M. Bamba. 2020. Implementation and evaluation of an LFG-based parser for Wolof. In Proceedings of the 12th International Conference on Language Resources and Evaluation (LREC’20), 5128–5136. European Language Resources Association (ELRA).]
#refitem[Doke, Clement M. 1929. The problem of word-division in Bantu, with special reference to the languages of Mashonaland. Occasional Paper No.2, Department of Native Development, South Rhodesia.]
#refitem[Doke, Clement M. 1935. Bantu linguistic terminology. London: Longmans, Green & Co.]
#refitem[Downing, Laura J. & Lutz Marten. 2019. Clausal morphosyntax and information structure. In Mark van de Velde, Koen Bostoen, Derek Nurse & Gérard Philippson (eds.), The Bantu languages, 2nd edn., 270–307. London: Routledge. DOI: 10.4324/9781315755946-9.]
#refitem[Eberhard, David M., Gary F. Simons & Charles D. Fennig (eds.). 2020. Ethnologue: Languages of the world. 23rd edn. Dallas: SIL International.]
#refitem[Frank, Anette. 1996. A note on complex predicate formation: Evidence from auxiliary selection, reflexivization, passivization and past participle agreement in French and Italian. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’96 conference. Stanford: CSLI Publications.]
#refitem[Gary, Judith Olmsted & Edward L. Keenan. 1977. On collapsing grammatical relations in universal grammar. In Peter Cole & Jerrold M. Sadock (eds.), Grammatical relations (Syntax and Semantics 8), 83–120. New York: Academic Press.]
#refitem[Greenberg, Joseph H. 1977. Niger-Congo class markers: Prefixes, suffixes, both or neither? Studies in African Linguistics, Supplement 7. 97–104.]
#refitem[Greenberg, Joseph H. 1978. How does a language acquire gender markers? In Joseph H. Greenberg, Charles A. Ferguson & Edith A. Moravcsik (eds.), Universals of human language, vol. 3, 48–82. Stanford: Stanford University Press.]
#refitem[Güldemann, Tom. 2014. ‘Khoisan’ linguistic classification today. In Tom Güldemann & Anne-Maria Fehn (eds.), Beyond ‘Khoisan’: Historical relations in the Kalahari Basin, 1–40. Amsterdam: John Benjamins. DOI: 10.1075/cilt.330.01gul.]
#refitem[Harford, Carolyn. 1993. The applicative in Chishona and lexical mapping theory. In Sam A. Mchombo (ed.), Theoretical aspects of Bantu grammar 1, 93–111. Stanford: CSLI Publications.]
#refitem[Henderson, Brent. 2011. African languages and syntactic theory: Impacts and directions. In Eyamba G. Bokamba, Ryan K. Shosted & Bezza Tesfaw Ayalew (eds.), Selected proceedings of the 40th annual conference on African linguistics, 15–25. Somerville, MA: Cascadilla Proceedings Project.]
#refitem[Hurst, Peter. 2006. The syntax of the Malagasy reciprocal construction: An LFG account. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’06 conference, 256–274. Stanford: CSLI Publications.]
#refitem[Hurst, Peter. 2010. The syntax of lexical reciprocal constructions. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’10 conference, 290–310. Stanford: CSLI Publications.]
#refitem[Hurst, Peter. 2012. Reciprocation strategies and the syntax of reciprocal constructions. Melbourne: University of Melbourne. (Doctoral dissertation).]
#refitem[Kanerva, Jonni M. 1990. Focus and phrasing in Chicheŵa phonology. New York: Garland.]
#refitem[Khumalo, Langa. 2014. On the reciprocal in Ndebele. Nordic Journal of African Studies 23(3). 140–161.]
#refitem[Kifle, Nazareth Amlesom. 2007. Differential object marking and topicality in Tigrinya. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’07 conference, 5–25. Stanford: CSLI Publications.]
#refitem[Kifle, Nazareth Amlesom. 2011. Tigrinya applicatives in Lexical-Functional Grammar. University of Bergen.]
#refitem[Kinyalolo, Kasangati. 1991. Syntactic dependencies and the SPEC-head agreement hypothesis in Kilega. Los Angeles: University of California, Los Angeles. (Doctoral dissertation).]
#refitem[Kioko, Angelina N. 1995. The Kikamba multiple applicative: A problem for the Lexical Functional Grammar analysis. South African Journal of African Languages 15(4). 210–216. DOI: 10.1080/02572117.1995.10587081.]
#refitem[Kiparsky, Paul. 1988. Agreement and linking theory. Unpublished manuscript, Stanford University.]
#refitem[Kroeger, Paul R. 2007. LFG as a framework for descriptive grammar. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’07 conference, 293–301. Stanford: CSLI Publications.]
#refitem[Lovestrand, Joseph. 2018. Serial verb constructions in Barayin: Typology, description and Lexical Functional Grammar. Oxford: University of Oxford. (D.Phil. Thesis). https://ora.ox.ac.uk/objects/uuid:39406562-02d3-46f5-abf3-180d22225925.]
#refitem[Marantz, Alec. 1984. On the nature of grammatical relations. Cambridge, MA: The MIT Press.]
#refitem[Marfo, Charles O. & Adams Bodomo. 2005. Information structuring in Akan question-word fronting and focus constructions. Studies in African Linguistics 34. DOI: 10.32473/sal.v34i2.107330.]
#refitem[Matambirofa, Francis. 2010. The syntax of applicative and causative constructions in Shona: An LFG/LMT account. Saarbrücken: LAP LAMBERT Academic Publishing.]
#refitem[Matambirofa, Francis & Patricia Mabugu. 2014. Aspects of causative morphosyntax in Bantu: A brief lexicalist description. In Langa Khumalo (ed.), African languages and linguistic theory: A festschrift in honor of Professor Herbert Chimhundu. Cape Town: CASAS.]
#refitem[Mchombo, Sam A. 1980. Dative and passive in Chicheŵa: An argument for surface grammar. Linguistic Analysis 6. 97–113.]
#refitem[Mchombo, Sam A. 1997. Contributions of African languages to generative grammar. In Robert K. Herbert (ed.), African linguistics at the crossroads: Papers from Kwaluseni, 179–206. Köln: Rudiger Koppe Verlag.]
#refitem[Mchombo, Sam A. 1999a. Argument structure and verbal morphology in Chicheŵa. Malilime: Malawian Journal of Linguistics 1. 57–75.]
#refitem[Mchombo, Sam A. 1999b. Quantification and verb morphology: The case of reciprocals in African languages. Linguistic Analysis 29. 182–221.]
#refitem[Mchombo, Sam A. 2002. Argument structure, functional structure and the split morphology hypothesis. In Zarina Estrada Fernandez & Rosa Maria Ortiz Ciscomani (eds.), VI Encuentro Internacional de Linguistica en el Noroeste, 29–53. University of Sonora, Hermosillo, Sonora, Mexico.]
#refitem[Mchombo, Sam A. 2003. Choppin’ up Chicheŵa: Theoretical approaches to parsing an agglutinative language. Malilime: Malawian Journal of Linguistics 3. 15–34.]
#refitem[Mchombo, Sam A. 2004. The syntax of Chicheŵa. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511486302.]
#refitem[Mchombo, Sam A. & Gregorio Firmino. 1999. Double object constructions in Chicheŵa and Gitonga: A comparative analysis. Linguistic Analysis 29. 214–233.]
#refitem[Mchombo, Sam A. & Yukiko Morimoto. 2009. Information structuring inside constituents: The case of Chicheŵa split NPs. In Benjamin Shaer, Claudia Maienborn, Philippa Cook & Werner Frey (eds.), Dislocated elements in discourse: Syntactic, semantic, and pragmatic perspectives, 263–291. New York: Routledge.]
#refitem[Mchombo, Sam A. & Al Mtenje. 1983. Noncyclic grammar. Linguistic Analysis 11. 219–236.]
#refitem[Mchombo, Sam A. & Armindo Ngunga. 1994. The syntax and semantics of the reciprocal construction in Ciyao. Linguistic Analysis 24. 3–31.]
#refitem[Mohanan, Tara. 1997. Multidimensionality of representations: NV complex predicates in Hindi. In Alex Alsina, Joan Bresnan & Peter Sells (eds.), Complex predicates, 431–472. Stanford: CSLI Publications.]
#refitem[Morapedi, Setumile. 2010. Syntax of locative inversion and related constructions in Setswana: An approach to information structure in Lexical Functional Grammar. Saarbrücken: LAP LAMBERT Academic Publishing.]
#refitem[Morimoto, Yukiko. 2002. Prominence mismatches and differential object marking in Bantu. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’02 conference, 292–314. Stanford: CSLI Publications.]
#refitem[Moshi, Lioba. 1995. Locatives in KiVunjo-Chaga. In Akinbiyi Akinlabi (ed.), Theoretical approaches to African linguistics, 129–146. Trenton, NJ: Africa World Press.]
#refitem[Myers, Scott. 1987. Tone and the structure of words in Shona. Amherst: University of Massachusetts, Amherst. (Doctoral dissertation).]
#refitem[Nikitina, Tatiana. 2008. The mixing of syntactic properties and language change. Stanford: Stanford University. (Doctoral dissertation).]
#refitem[Nikitina, Tatiana. 2011a. Categorial reanalysis and the origin of the S-O-V-X word order in Mande. Journal of African Languages and Linguistics 32(2). 251–273. DOI: 10.1515/jall.2011.009.]
#refitem[Nikitina, Tatiana. 2011b. On lexical and syntactic licensing of category mixing. In Oliver Teuber & Andreas Nolda (eds.), Syntax and morphology multidimensional, 217–238. Berlin: Mouton de Gruyter. DOI: 10.1515/9783110238754.217.]
#refitem[Nikitina, Tatiana. 2019. Verb phrase external arguments in Mande: New evidence for obligatory extraposition. Natural Language & Linguistic Theory 37. 693–734. DOI: 10.1007/s11049-018-9417-0.]
#refitem[Nsoh, Avea. 2011. A lexical-functional syntax of the adjective in the Farefari language. Accra: University of Ghana. (Doctoral dissertation).]
#refitem[Nyampong, Beatrice Owusua. 2015. Serial verb constructions in Krio and Akan. Trondheim: Norwegian University of Science & Technology. (MA thesis).]
#refitem[Perlmutter, David M. & Paul M. Postal. 1983. Some proposed laws of basic clause structure. In David M. Perlmutter (ed.), Studies in Relational Grammar 1, 81–128. Chicago: University of Chicago Press.]
#refitem[Petzell, Malin. 2004. LFG vs transformational theories: A comparison of certain phenomena in Bantu languages. Africa & Asia 4. 151–162.]
#refitem[Pretorius, Rigardt & Ansu Berg. 2019. An LFG analysis of Setswana auxiliary verb phrases indicating tense. In Miriam Butt, Tracy Holloway King & Ida Toivonen (eds.), Proceedings of the LFG ’19 conference, 233–250. Stanford: CSLI Publications.]
#refitem[Sadler, Louisa. 2016. Agreement in Archi: An LFG perspective. In Oliver Bond, Greville G. Corbett, Marina Chumakina & Dunstan Brown (eds.), Archi: Complexities of agreement in cross-theoretical perspective, 150–183. Oxford: Oxford University Press. DOI: 10.1093/acprof:oso/9780198747291.003.0006.]
#refitem[Strahan, Tania E. 2009. Outside-in binding of reflexives in Insular Scandinavian. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’09 conference, 541–561. Stanford: CSLI Publications.]
#refitem[Strahan, Tania E. 2011. Antecedent-based approach to binding in Icelandic and Faroese. Nordlyd 37. 151–166. DOI: 10.7557/12.2027.]
#refitem[Zaenen, Annie. 1984. Double objects in Kikuyu? In Cornell working papers in linguistics, 199–206. Department of Modern Languages & Linguistics, Cornell University.]
