#import "../template.typ": *

// 与 template.typ 中的 refitem 版式一致（兼容当前 Typst 对长度参数的要求）
#let refitem(body) = block(width: 100%, above: 0pt, below: 0.42em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.3em, justify: false, leading: 0.72em)
  #set text(size: 8.9pt)
  #body
]

// 让脚注标记保持行内（与已完成章节一致）
#let fn(body) = box(footnote(body))

// 例句内的小项（a. / b. / c.）
#let subex(label, body) = grid(
  columns: (1.35em, 1fr), column-gutter: 0.3em,
  align: (left + top, left + top),
  text(size: 9.4pt, fill: c-main-d)[#label], body
)

// 逐词对照（左对齐，避免长例句拥挤）
#let ipa(pairs, size: 9.0pt) = grid(
  columns: pairs.len(), column-gutter: 0.55em, align: left,
  ..pairs.map(p => text(size: size, p.at(0))).flatten(),
  ..pairs.map(p => text(size: size - 0.45pt, fill: luma(78), p.at(1))).flatten(),
)

#chap(4, [照应])
#byline[捷尔吉·拉科西（György Rákosi）]
#affil[德布勒森大学（University of Debrecen）]

#abstract[
LFG 的照应研究路径明确承认，照应成分的语法中存在大量可资证明的变异，并提供了一种能刻画这种多样性的词汇主义解释。本章概述这一路径的主要原则。我们讨论 LFG 如何刻画照应成分与先行词之间的显著度关系，以及决定约束域大小和先行词搜寻的众多进一步约束。本章还简要评述视角性成分（logophoric elements）以及照应依存本身在 LFG 解释中的表征方式，最后展望 LFG 文献中讨论的其他相关问题。
]

#block(width: 100%, above: 0em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #set text(size: 8.4pt, fill: luma(85))
  György Rákosi. 2023. Anaphora. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 165–192. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185940.
]

#sec[引言]

从广义上说，照应是一种介于先行词与照应成分之间的指称依存关系，后者依赖前者获得解释。例如，在 (1) 中，内嵌主语 he 原则上可以自由地指称任何与代词性别匹配的会话参与者；但假定主句与从句之间话题延续，最可能的解释是从句主语与主句主语建立照应联系。#fn[例 (1)、(2) 和 (4) 取自英国国家语料库（British National Corpus；Davies 2004）。]

#ex(1)[He thought that he would catch a train up to London.]

#ex(2)[My mother, she just entered a mysterious decline.]

在 (2) 中，主语代词 she 与左移位名词短语 my mother 之间的照应联系是强制性的。但这是该构式本身的性质（关于这类照应一致，见 Haug 2023 [本卷]），因为人称代词 she 在其他地方并不受限制、必须与一个语言上明示的先行词共现。事实上，人称代词可以通过指示性的指向姿态与话语参与者建立指称，正如 (3) 中的情况：

#ex(3)[Who did you mean? Him or her over there?]

因此，人称代词“生而自由”，即便在特定语言环境下它们常常最终被约束于先行词。

在这一点上，人称代词不同于相互代词或反身代词，后者通常确实需要语言上明示的先行词存在。在 (4) 这个小的话语世界中，主语代词 he 回指 Graham，宾语代词 them 回指 Slater 和 Sarah 这一群体。这是一个极可能的解释，但原则上并非强制性的。然而，相互代词 each other 必须与先行词处于严格的依存关系中；在 (4) 中，这个先行词是宾语代词 them。

#ex(4)[Graham didn’t mind Slater knowing about Sara – he had introduced them to each other, after all.]

同样，宾语反身代词 themselves 要求有一个局部先行词；在 (5) 中，这个先行词是主语 these animals。

#ex(5)[These animals protect themselves against being eaten by secreting poisonous substances.]

按照生成语法的通行惯例，我在本章中将反身代词和相互代词称为照应成分（anaphors）。术语“照应成分”（anaphoric element）在这里用作照应成分和作照应解释的人称代词的统称。

在这个狭义的、范畴性的意义上，照应成分是一种指称上依存的名词性表达，它不能作指示性使用，并且要求有一个语言上明示的先行词。本章的首要目的是概述在基于 LFG 的研究中哪些照应现象引起了关注，以及这些现象引发了哪些讨论。LFG 关于照应语法的标准路径有两条主要的描写原则。第一，依照 LFG 的词汇主义性质，支配照应成分语法的约束陈述在其词汇条目中。这些词汇约束是否足够全面、从而或多或少完整地规定照应成分的语法，还是需要由 Belyaev 2023 [本卷] 所谓的“全语法约束”（grammar-wide constraints）来补充，这是不同路径可能有所差异的问题。Dalrymple (1993, 2001) 和 Dalrymple et al. (2019) 假定词汇条目本身已足够丰富，而 Bresnan (2001) 和 Bresnan et al. (2016) 则强调构成语法普遍设计特征清单一部分的相关约束的作用。但这部分是视角和侧重的问题；在 LFG 架构的词汇主义性质下，一切都可以在词库中陈述（在需要捕捉概括的地方可以借助冗余规则或模板）。本章在呈现相关 LFG 研究时采取一种综合性的描写路径。

LFG 照应研究路径的第二条主要原则是承认照应成分与人称代词之间的区分未必十分明显：既没有经验理由，也没有一般理论关切，必然要求一种把照应成分和代词视为语法中两个完全相异且离散的范畴的路径。具体的 LFG 描写可能会使用一个 prontype 属性，其值为 personal、reflexive 或 reciprocal（以及与我们无关的其他代词类型），但这类特征在实际分析本身中往往只起相对较小的理论作用。因此，本章使用“照应成分”这一术语主要只是为了行文方便，并不附带特定的理论承诺。照应系统研究之所以成为许多研究者钟爱的课题，原因之一恰恰在于其多样的性质；本章的一个主要目标就是展示 LFG 架构如何能够被用来充分描写这一丰富的图景。

本章结构如下。在第 2 节和第 3 节中，我概述 LFG 理论关于照应成分约束的标准路径：首先讨论照应成分与其潜在先行词之间的显著度关系（第 2 节），然后讨论决定约束域和先行词搜寻的约束（第 3 节）。在第 4 节中，我简要讨论 LFG 对依赖语境的成分或视角性成分的处理。在第 5 节中，对照应解释以及照应依存本身在 LFG 解释中的表征方式作一些评论。第 6 节总结本章。

#sec[显著度关系与照应]

#subsec[句法等级]

照应依存的一个核心性质是，先行词在某个表征层面上需要比照应成分更显著。在乔姆斯基式生成路径中，照应成分被要求有一个 c-统制它的先行词。c-统制关系定义在以树形表示的层级结构之上，但 LFG 以 f-结构作为捕捉抽象句法关系概括的主要场所。#fn[关于 c-统制有若干定义；这里我们仅采用教科书中的标准版本。] 因此，句法显著度关系主要用 f-结构来描写。这使我们能够抽离于照应依存表层编码中已证实的变异，只要这类变异看起来与这些依存如何构造的语法相关差异并无关联。我用涉及相互照应成分的英、匈平行语料来说明 LFG 路径的动机。

三元谓词 introduce 投射到一个句法结构，其中相互照应成分可以承担两个句法功能：它要么是 obl 的 PP 论元 (6a)，要么是宾语 (6b)，而作主语则不合法 (6c)。在 (6a) 中，先行词既可以是宾语论元，也可以是主语论元；但如果相互代词是宾语，那么只有主语能作它的先行词 (6b)：

#ex(6)[
  #subex([a.], [They#sub[i] introduced the children#sub[k] to each other#sub[i/k].])
  #v(0.15em)
  #subex([b.], [They#sub[i] introduced each other#sub[i/∗k] to the children#sub[k].])
  #v(0.15em)
  #subex([c.], [\*Each other introduced them to the children.])
]

这里观察到的照应成分与先行词之间的句法不对称性，被描写为功能层级（Functional Hierarchy）所定义的句法等级差异；该层级在其他语法现象的描写中独立地需要用到：#fn[这一层级在 LFG 中发挥了重要作用，在其他框架中也有其前身和类似物；例如，参见 Keenan & Comrie (1977) 的可及性层级，或 Pollard & Sag (1992)。]

#ex(7)[
  #subex([a.], [功能层级（Functional Hierarchy；Bresnan et al. 2016: 229）\
    #box[$"subj" > "obj" > "obj"_theta > "obl"_theta > "comp", "xcomp" > "adj"$]])
  #v(0.15em)
  #subex([b.], [句法等级（Syntactic rank；Bresnan et al. 2016: 230）\
    若 A 与 B 属于同一 f-结构，且 A 在功能层级上比 B 更显著，则 A 局部优先于（locally outranks）B。若 A 局部优先于某个包含 B 的 C，则 A 优先于（outranks）B。])
]

照应成分要求有一个优先于它的先行词。将 (7) 应用于 (6) 中的数据，B 是照应成分 each other，A 是先行词：在 (6a) 中，它要么是主语 they，要么是宾语 the children；在 (6b) 中则只有前者。 (6c) 不合法，原因之一是相互照应成分 each other 作主语，而既然主语功能位于层级的最顶端，小句中就没有任何优先的先行词可用。#fn[这不一定意味着 each other 不能作 subj，因为在某些情况下它可以作从句的主语（相关讨论见 Lebeaux (1983: 724)）。下列例子取自英国国家语料库（Davies 2004）：\
  (i) We all read what each other had written, anyway.\
  (ii) One wonders how on earth they speak to each other, or if indeed they even know who each other is.\
  (iii) We all know how each other plays and that’s why things are ticking.\
  根据 (7)，在这些情况下主句先行词也优先于 each other，因为主句 subj 先行词局部优先于包含主语照应成分的 comp。]

以 f-结构为中心的 LFG 约束路径的优势，在我们把 (6) 中的英语数据与从句法不同的其他语言中的对应数据进行比较时尤其明显。匈牙利语就是这样一种语言。特别是，它允许主语 pro-脱落（在 LFG 中按代词并入处理，见 Toivonen 2023 [本卷]），并且具有非构型性的 VP。#fn[关于匈牙利语 VP 的非构型性质以及匈牙利语中的 pro-脱落现象，参见 Laczkó 2023 [本卷] 和 Laczkó 2021。] 因此，(6a) 的匈牙利语版本可以没有显性主语，并且在 VP 内部成分的线性次序也相对自由。(8a–8b) 代表两种语篇中性的配置，二者在先行词选择方面具有与英语 (6a) 相同的歧义。

#ex(8)[匈牙利语\
  #subex([a.], [
    #ipa((("Bemutat-ták", "introduce-pst.3pl"), ("a", "the"), ("gyerekek-et", "children-acc"), ("egymás-nak", "each.other-dat")))
    #v(0.15em)
    ‘他们#sub[i]把孩子们#sub[k]介绍给彼此#sub[i/k]。’
  ])
  #v(0.25em)
  #subex([b.], [
    #ipa((("Bemutat-ták", "introduce-pst.3pl"), ("egymás-nak", "each.other-dat"), ("a", "the"), ("gyerekek-et", "children-acc")))
    #v(0.15em)
    ‘他们#sub[i]把孩子们#sub[k]介绍给彼此#sub[i/k]。’
  ])
]

撇开与当前讨论目的无关的经验细节（例如匈牙利语在 oblique 照应成分上使用与格而非介词），(8) 中不同的英语和匈牙利语 c-结构都映射到 (9) 中的同一个 f-结构。#fn[在 (9) 的 f-结构 #box[$j$] 中，相互照应成分没有指定任何索引特征（pers 和 num）。我们在第 5 节概述 LFG 对照应成分特征内容的处理。]

#ex(9)[
  #align(center)[
    #grid(columns: (auto, auto), column-gutter: 0.35em, align: (left + bottom, left + bottom),
      box[$f$],
      fs(
        ("pred", [‘introduce〈subj, obj, obl#sub[to]〉’]),
        ("tense", "pst"),
        ("subj", $g #fs(("pred", [‘pro#sub[i]’]), ("prontype", "pers"), ("pers", "3"), ("num", "pl"))$),
        ("obj", $h #fs(("pred", [‘children#sub[k]’]), ("num", "pl"))$),
        ([obl#sub[to]], $j #fs(("pred", [‘pro#sub[i/k]’]), ("prontype", "recip"))$),
      )
    )
  ]
]

句法等级是一种用来描写在 f-结构层面陈述的句法显著度变异的机制，主要正是在这一层面上，人们才能对照应现象作出优雅且具有普遍相关性的概括。其中一个概括就是：照应成分需要一个按 (7) 的意义优先于它的先行词。#fn[注意，在 (9) 中先行词局部优先于照应成分，因为二者是同一 f-结构 #box[$f$] 的成员。按照 (7b)，这一关系不必是局部的；在我们于第 3 节讨论的其他类型照应成分的情况下，它也并非总是局部的。另见脚注 4。]

句法等级捕捉了 c-统制最突出的方面，即成分沿层级排列的方式。嵌套配置可能产生一些问题，其作用范围可能超出直接援引句法等级所能清楚解决的范围。例如，潜在先行词不能嵌入在照应成分的搜寻域中过深，因此 (10) 不合法。

#ex(10)[\*The children#sub[i]’s mother washed themselves#sub[i].]

#ex(11)[
  #align(center)[
    #grid(columns: (auto, auto), column-gutter: 0.35em, align: (left + bottom, left + bottom),
      box[$f$],
      fs(
        ("pred", "‘wash〈subj, obj〉’"),
        ("tense", "pst"),
        ("subj", $g #fs(("poss", $i #fs(("pred", "‘child’"), ("num", "pl"))$), ("pred", "‘mother’"), ("num", "sg"))$),
        ("obj", $j #fs(("pred", "‘pro’"), ("prontype", "refl"), ("index", $k #fs(("pers", "3"), ("num", "pl"))$))$),
      )
    )
  ]
]

复数反身照应成分 themselves 只能取复数先行词。复数领有者 the children 原则上可以充当先行词，但由于它恰当地包含在主语的领有结构之内（f-结构 #box[$i$] 位于 f-结构 #box[$g$] 中），它不能允准该照应成分，因此句子 (10) 不成立。LFG 采用 f-统制（f-command）的概念来约束这类情形。#fn[正如 Dalrymple et al. (2019: 239) 所讨论的，要涵盖涉及结构共享依存的构式，需要更复杂的 f-统制定义。那些问题与我们现在并不直接相关，(12) 足以满足我们的目的。]

#ex(12)[f-统制（F-command；Dalrymple et al. 2019: 238）\
  当且仅当 #box[$f$] 不包含 #box[$g$]，并且所有包含 #box[$f$] 的 f-结构也都包含 #box[$g$] 时，#box[$f$] f-统制 #box[$g$]。]

英语反身照应成分 themselves 需要一个既 f-统制它又优先于它的先行词。在 (11) 中，f-结构 #box[$g$] f-统制 f-结构 #box[$j$]，但由于 #box[$g$] 是单数名词短语，它与照应成分的 index 特征不匹配（见第 5 节）。f-结构 #box[$i$] 是复数，因此可以作为反身代词的一个潜在先行词，但它并不 f-统制它：包含 #box[$i$] 的一个 f-结构，即 f-结构 #box[$g$]，并不包含照应成分的 f-结构 #box[$j$]。因此，名词短语 the children 并不 f-统制反身照应成分 themselves，(10) 不合法。

虽然 f-统制是对照应成分允准的普遍要求，但一些语言中仍存在在某些情况下可以取非 f-统制先行词的照应成分。这里我们讨论两个反身代词来说明这一现象。例如，冰岛语反身代词 sig 或汉语普通话反身代词 ziji 的先行词，在合适的话语条件下可以是一个内嵌的人类领有者。冰岛语例子 (13a) 描写 Sigga 的看法，包含照应成分的从句在她的世界模型中得到解释。因此，照应成分被系于一个作为视角持有者的先行词，这挽救了该配置，即使 f-统制并未得到满足（并且即使先行词与照应成分不在同一小句中）。由于在 (13b) 的情况下内嵌领有者（Olaf）不是视角持有者，反身代词在那里不可接受。

#ex(13)[冰岛语（Maling 1984: 220–222）\
  #subex([a.], [
    #ipa((("Skoðun", "opinion"), ("Siggu", "Sigga’s"), ("er", "is"), ("að", "that"), ("sig", "self.acc"), ("vanti", "lacks.sbjv"), ("hæfileika", "talent")))
    #v(0.15em)
    ‘Sigga#sub[i] 的看法是，她#sub[i]缺乏才能。’
  ])
  #v(0.25em)
  #subex([b.], [
    #ipa((("\*Trú", "belief"), ("Ólafs", [Olaf#sub[i]’s]), ("á", "in"), ("guð", "god"), ("bjargaði", "saved"), ("sér", "self.dat")))
    #v(0.15em)
    ‘Olaf#sub[i] 对上帝的信仰拯救了他#sub[i]。’
  ])
]

正如所预期，在这类例子中领有者不能是无生命名词短语，因为无生命实体没有心理状态。Charnavel & Huang (2018) 明确表明，在汉语普通话中，无生命领有者在 (14b) 这一构式中合格度下降，即便有人声称它们在其他地方能够作 ziji 的先行词（关于 ziji 取嵌入主语内部先行词的讨论和更多数据，见 Lam 2021）。但 (14a) 描写的是先行词 Zhangsan 的心理状态，这显然足以在缺乏 f-统制的情况下允准该照应成分。

#ex(14)[汉语普通话（a：Tang 1989: 100；b：Charnavel & Huang 2018: 140）\
  #subex([a.], [
    #ipa((("Zhangsan", "Zhangsan"), ("de", "de"), ("jiaoao", "pride"), ("hai-le", "hurt.asp"), ("ziji", "self")))
    #v(0.15em)
    ‘Zhangsan#sub[i] 的骄傲伤害了他#sub[i]。’
  ])
  #v(0.25em)
  #subex([b.], [
    #ipa((("\*Zhe", "this"), ("ke", "cl"), ("shu", "tree"), ("de", "de"), ("guoshi", "fruit"), ("ya", "press"), ("wan", "bent"), ("le", "asp"), ("ziji", "self")))
    #v(0.15em)
    ‘这棵树#sub[i]的果实压弯了它#sub[i]。’
  ])
]

我们在第 4 节讨论视点在特定类型照应允准中的作用。(13) 和 (14) 中的上述数据表明，在有些语言中，人类或有生领有者能够获得某种显著度，使得它们在先行词与照应成分之间并未满足 f-统制关系时也能允准照应成分。#fn[Bresnan et al. (2016: 268) 对 (13a) 中的冰岛语构式提出了一种 LFG 分析，其中假定了领有者与内嵌反身主语之间的 f-统制关系。关于汉语普通话数据的新近 LFG 路径，见 Lam (2021)。]

我在第 3 节讨论 LFG 对照应域限制的处理。但在转向那一点之前，我简要回顾一下照应数据，在这些数据中，我们此处所讨论的意义上的句法等级似乎并不是搜寻显著先行词的主导因素。

#subsec[题元显著度]

某些照应成分或照应依存受到至少部分独立于句法等级的因素约束。论元结构关系就是这样一个因素。例如，如果先行词和照应成分都是同一谓词的 oblique 论元，那么它们就 (7a) 中的功能层级而言是无法区分的。Dalrymple (1993: 154) 讨论了下面这组最小对立对，其中 to-PP 的补足语可以作 about-PP 补足语的先行词，反之则不行（另见 Pollard & Sag 1992: 266）：

#ex(15)[
  #subex([a.], [Mary talked to John#sub[i] about himself#sub[i].])
  #v(0.15em)
  #subex([b.], [\*Mary talked about John#sub[i] to himself#sub[i].])
]

这种约束不对称性可以参照论元角色之间的层级来描写，例如 Bresnan & Kanerva (1989) 的 (16) 题元层级（Thematic Hierarchy），其假定是在 (15) 中 to-PP 承载某种受事（recipient）角色，而 about-PP 是客体（theme）。

#ex(16)[题元层级（Thematic Hierarchy；Bresnan & Kanerva 1989）\
  #box[$"agent" > "benefactive" > "recipient/experiencer" > "instrument" > "theme/patient" > "locative"$]]

排除 (15b) 的原因是，先行词 PP about John 在题元上比照应 PP to himself 的显著度更低。这是因为 theme 在层级上低于 recipient。功能层级本身无法捕捉这一差异，因为两个 PP 在句子 f-结构中都是 oblique。

对这种理解 (15) 数据的一个潜在反驳是，否认 about-PP 的论元地位。如果它像 Reinhart & Reuland (1993: 715) 所主张的那样是附加语，那么句法等级就足以解释 (15b) 的不合法性，因为附加语 PP 在功能层级上比 oblique 显著度更低，因此前者不能作后者的先行词。对其他带两个 PP 依存成分的谓词也可能出现类似关切，因为人们常常能找到理由假定两个 PP 中有一个不那么像论元。#fn[Zaenen & Crouch (2009) 基于计算效率论证说，语义上标记的可选 PP 最好按附加语处理。]

但援引题元层级在其他地方可能仍然是必要的。Dalrymple (1993: 153) 讨论了下面的挪威语数据集（引自 Hellan 1988），将其作为一个相关案例。挪威语双及物动词允许其两个 VP 内部宾语中的任何一个在被动构式中成为主语。(17b) 展示了受事作被动主语的版本，(17c) 则让客体承担同一功能。

#ex(17)[挪威语（Hellan 1988: 162）\
  #subex([a.], [
    #ipa((("Vi", "we"), ("overlot", "gave"), ("Jon", "Jon"), ("pengene", "money")))
    #v(0.15em)
    ‘我们给了 Jon 钱。’
  ])
  #v(0.2em)
  #subex([b.], [
    #ipa((("Jon", "Jon"), ("ble", "was"), ("overlatt", "given"), ("pengene", "money")))
    #v(0.15em)
    ‘Jon 得到了那笔钱。’
  ])
  #v(0.2em)
  #subex([c.], [
    #ipa((("Pengene", "money"), ("ble", "was"), ("overlatt", "given"), ("Jon", "Jon")))
    #v(0.15em)
    ‘那笔钱被给了 Jon。’
  ])
]

挪威语有一个专用的反身领有者 sin。有趣的是，当宾语包含这个反身代词时，如 (18) 所示，被动句的两个潜在读法中只有一个可接受。可接受的是下面的读法 (i)，其中表示受损者的主语论元约束客体宾语中的反身代词。我们假定受损者（malefactive）和受益者（benefactive）在题元层级上占据同一位置。

#ex(18)[挪威语（Hellan 1988）\
  #ipa((("Barnet", "child"), ("ble", "was"), ("fratatt", "taken"), ("sine", "self"), ("foreldre", "parents")))
  (i) ‘孩子被夺走了自己的父母。’（malefactive > theme）\
  (ii) \*‘孩子从自己的父母那里被带走。’（theme > malefactive）]

读法 (ii) 会让客体主语约束进入受损者宾语，换言之，一个题元显著度较低的先行词约束进入一个更显著的成分。因此，这里必须援引题元层级，才能区分 (18) 的可接受读法与否。

#subsec[线性次序]

照应关系有时受线性次序约束，因为照应成分可能被要求有一个在线上先于它的先行词。因此，线性次序代表了描写约束现象时相关的另一个显著度维度。关于成分线性次序的事实是在 LFG 架构的 c-结构层面上捕捉的；鉴于 LFG 以 f-结构为中心的性质，这类事实需要单独处理。

为说明起见，考虑下面的匈牙利语数据集（É. Kiss 2008）。在匈牙利语中，共论元之间的约束主要受功能层级约束，因此宾语可以约束 oblique 论元 (19a)，但 oblique 不能约束宾语 (19b)。

#ex(19)[匈牙利语（É. Kiss 2008: 451）\
  #subex([a.], [
    #ipa((("Meg-kérdeztem", "pfv-asked.1sg"), ("a", "the"), ("fiúk-at", "boys-acc"), ("egymás-ról", "each.other-about")))
    #v(0.15em)
    ‘我问了那些男孩关于彼此的事。’
  ])
  #v(0.2em)
  #subex([b.], [
    #ipa((("\*Meg-kérdeztem", "pfv-asked.1sg"), ("a", "the"), ("fiúk-ról", "boys-about"), ("egymás-t", "each.other-acc")))
    #v(0.15em)
    ‘（我问了彼此#sub[i]关于那些男孩#sub[i]的事。）’
  ])
]

然而，É. Kiss 指出，在线性次序在非共论元约束的情况下起着重要作用：当先行词先于嵌入在动词另一论元中的照应成分时，照应成分的可接受性显著提高，即使先行词在功能层级上等级较低。在 (20a) 中，宾语局部优先于 oblique 先行词，因此嵌入宾语中的相互领有者不能被约束。但当 oblique 先行词在线性上先于宾语时，如 (20b–20d) 中的情况，句子就变得远不那么不合格（事实上，许多说话人认为这些例子完全可以接受）。

#ex(20)[匈牙利语（É. Kiss 2008: 452）\
  #subex([a.], [
    #ipa((("\*Meg-kérdeztem", "pfv-asked.1sg"), ("egymás", "each.other"), ("szülei-t", "parents.poss-acc"), ("a", "the"), ("fiúk-ról", "boys-about")))
    #v(0.15em)
    ‘（我问了彼此#sub[i]的父母关于那些男孩#sub[i]的事。）’
  ])
  #v(0.2em)
  #subex([b.], [
    #ipa((("?A", "the"), ("fiúk-ról", "boys-about"), ("egymás", "each.other"), ("szülei-t", "parents.poss-acc"), ("kérdeztem", "asked.1sg"), ("meg.", "pfv")))
    #v(0.15em)
    ‘关于那些男孩#sub[i]，我问了彼此#sub[i]的父母。’
  ])
  #v(0.2em)
  #subex([c.], [
    #ipa((("?A", "the"), ("fiúk-ról", "boys-about"), ("meg-kérdeztem", "pfv-asked.1sg"), ("egymás", "each.other"), ("szülei-t.", "parents.poss-acc")))
  ])
  #v(0.2em)
  #subex([d.], [
    #ipa((("?Meg-kérdeztem", "PFV-asked.1SG"), ("a", "the"), ("fiúk-ról", "boys-about"), ("egymás", "each.other"), ("szülei-t", "parents.poss-acc")))
  ])
]

因此，线性次序的变化挽救了这类约束依存。换言之，句法等级和线性次序在约束匈牙利语的非共论元约束中都起作用，但线性次序约束显然优先于强加于先行词的句法等级约束。#fn[此外，先行词也必须 f-统制照应成分。这一要求在每个 (20) 的例子中都得到满足。]

在 LFG 文献中，Bresnan et al. (2016) 全面讨论了线性先序在制约代词照应依存中的作用（另见 Belyaev 2023 [本卷]）。Mohanan (1982) 表明，在马拉雅拉姆语中显性代词不能先于其先行词；Kameyama (1985) 讨论了相关的日语数据。为了能够捕捉这些以及其他对线性次序敏感的现象，LFG 依赖 f-先序（f-precedence）概念，Kaplan & Zaenen (1989) 将其定义如下：

#ex(21)[当且仅当对所有 #box[$n_1 in phi^(-1)(f)$] 以及所有 #box[$n_2 in phi^(-1)(g)$]，#box[$n_1$] c-先于 #box[$n_2$] 时，#box[$f$] f-先于 #box[$g$]（#box[$f <_f g$]）。]

LFG 对应架构中通常的信息流是从 c-结构到 f-结构。关系 #box[$phi^(-1)$] 提供了从 f-结构到 c-结构的逆向对应：它把 f-结构与它们所对应的 c-结构节点联系起来。项 #box[$n_1 in phi^(-1)(f)$] 标识对应于 f-结构 #box[$f$] 的 c-结构节点集合。因此，(21) 的定义陈述的是：当且仅当对应于 #box[$f$] 的所有 c-结构节点都 c-先于对应于 #box[$g$] 的所有 c-结构节点时，f-结构 #box[$f$] f-先于 f-结构 #box[$g$]。c-先序关系可以定义如下：#fn[我感谢本文的一位匿名审稿人和 Mary Dalrymple 帮助构造 (22) 中的定义。这里的“先于”仅指在字符串中“位于左侧”。]

#ex(22)[c-先序（C-precedence）\
  当且仅当 #box[$n_1$] 不支配 #box[$n_2$]，#box[$n_2$] 不支配 #box[$n_1$]，并且 #box[$n_1$] 所支配的字符串（如果 #box[$n_1$] 本身是终结符，则为 #box[$n_1$]）先于 #box[$n_2$] 所支配的字符串（如果 #box[$n_2$] 本身是终结符，则为 #box[$n_2$]）时，c-结构节点 #box[$n_1$] c-先于节点 #box[$n_2$]。]

f-先序使我们能够在 f-结构层面上指称线性次序事实，而 f-结构正是 LFG 中约束依存主要受到约束的场所。它依赖从 f-结构到 c-结构的逆向对应概念，这作为语法模型中一个多少有些标记的特征被调用。但这只反映了这样一个事实：尽管用线性次序制约照应依存是语言中已有的一种模式，它却并不是允准照应成分的主导方式。

#sec[限定约束域]

对约束关系的全面描写包括若干组成部分，它们在 LFG 中用 f-结构性质来陈述。照应成分要求先行词在某个特定约束域内可用。先行词和照应成分需要有一致的性、数、人称等一致特征，并且先行词常常被限制为特定类型。例如，有些照应成分要求主语先行词，而另一些则可能需要一个作为视角持有者的先行词。并且，正如我们在第 2 节中所看到的，先行词必须比照应成分更显著；默认情况下，这意味着先行词既 f-统制照应成分，又在功能层级上优先于它。Dalrymple (1993) 提出，这些约束约束在照应成分的词库中得到指定，并且存在一个普遍可用的约束清单。Dalrymple (2001)、Dalrymple et al. (2019)、Bresnan (2001) 和 Bresnan et al. (2016) 等扩展了这一研究方向；我在本节简要概述该方向，并在第 4 节和第 5 节补充一些看法。

LFG 路径的核心在于：照应成分所占据的语法空间过于丰富，无法用经典原则 A 所代表的那类概括来描写。照应成分在跨语言之间、也可能在单一语言内部，沿上面总结的参数发生变化。任何对照应现象的充分描写都必须捕捉这种多样性。

核心的底层假定是：照应成分在指定域内寻找或搜寻先行词。由内向外功能不确定性（inside-out functional uncertainty）被用来模拟这种搜寻，因为它允许指称包围结构。#fn[关于由内向外函数应用和功能不确定性的概述讨论及相关 LFG 文献，见 Belyaev 2023 [本卷]。Strahan (2009, 2011) 提出了一种把搜寻方向倒转过来的方案：先行词使用由外向内功能不确定性来搜寻照应成分。] (23) 是约束依存的词汇描写中采用的一般公式：

#ex(23)[#box[$(( "gf"^* "gf"_"pro" ↑) "gf"_"ant")$]]

#box[$"gf"_"ant"$] 是先行词的语法功能，#box[$"gf"_"pro"$] 是照应成分的语法功能。#fn[(23) 实际上适用于任何照应成分，无论它是严格的反身照应成分或相互照应成分，还是作照应使用的人称代词。] 表达式 #box[$"gf"^* "gf"_"pro" ↑$] 定义了一条从照应成分的 f-结构到包含先行词的 f-结构的路径。#fn[这条路径可以仅由单个属性组成。] 用示意性的 f-结构来说，(23) 描写了如下场景：

#ex(24)[
  #align(center)[
    #grid(columns: (auto, auto), column-gutter: 0.4em, align: (left + bottom, left + bottom),
      box[$f$],
      fs(
        ([gf#sub[ant]], $g #fs(("", box[$"[ANTECEDENT]"$]))$),
        ([…gf#super[∗]…], $ #fs(([gf#sub[pro]], $j #fs(("", box[$"[ANAPHOR]"$]))$)) $),
      )
    )
  ]
]

这里 #box[$"gf"^* "gf"_"pro" ↑$] 定义了从 f-结构 #box[$j$] 到 f-结构 #box[$f$] 的路径，后者包含先行词（f-结构 #box[$g$]）。

(23) 要求先行词的 f-结构 f-统制照应成分（比较 (12) 和 (23)）。此外，还可以用先行词 f-结构上的旁路约束（off-path constraints）来陈述进一步的显著度关系。这些包括我们在第 2 节中考察过的显著度关系：定义在功能层级或题元层级上的关系，或线性次序约束。Dalrymple et al. (2019: 516–517) 讨论了这类约束如何实现；这里我只通过添加一个通用的显著度模板作为旁路约束来指出这一工具的可用性，该模板意在表示与某照应成分相关的不同类型显著度描写。

#ex(25)[
  #align(center)[
    $ (( "gf"^* "gf"_"pro" ↑) mat(delim: "(", "gf"_"ant"; "@prominent")) $
  ]
]

这样的旁路约束要求先行词在这里讨论的一个或多个维度上比照应成分更显著。

照应成分还可以对其先行词施加进一步的具体要求。例如，它们可能要求先行词是主语（相关讨论见 Bresnan et al. 2016 和 Dalrymple et al. 2019）。挪威语反身领有者 sin 只能被主语约束 (26a)，而不能被宾语约束 (26b)：

#ex(26)[挪威语（Dalrymple et al. 2019: 510，引自 Hellan 1988: 75）\
  #subex([a.], [
    #ipa((("Jon", "Jon"), ("ble", "was"), ("arrestert", "arrested"), ("i", "in"), ("sin", "self’s"), ("kjøkkenhave.", "kitchen.garden")))
    #v(0.15em)
    ‘Jon#sub[i] 在他的#sub[i]菜园里被捕。’
  ])
  #v(0.2em)
  #subex([b.], [
    #ipa((("\*Vi", "We"), ("arresterte", "arrested"), ("Jon", "Jon"), ("i", "in"), ("sin", "self’s"), ("kjøkkenhave.", "kitchen.garden")))
    #v(0.15em)
    ‘我们在 Jon#sub[i] 的#sub[i]菜园里逮捕了 Jon#sub[i]。’
  ])
]

这可以简单地在反身领有者 sin 的（部分）词汇指定中把先行词约束为 subj 来陈述：

#ex(27)[#box[$(( "gf"^* "gf"_"pro" ↑) "subj")$]]

汉语普通话照应成分 ziji 也被声称表现出主语取向，因此 (27) 是其词汇指定的一部分（更多细节见 Lam 2021）：#fn[此外，ziji 也可以被恰当地包含在主语内部的先行词约束，并且它对视角性敏感（见 Lam 2021，以及上面的例 (14)）。我们在第 4 节讨论视角性。]

#ex(28)[汉语普通话（Pollard & Xue 1998: 296）\
  #ipa((("Zhangsan", "Zhangsan"), ("gei-le", "give-asp"), ("Lisi", "Lisi"), ("yi-zhang", "one-cl"), ("ziji", "self"), ("de", "de"), ("xiangpian.", "picture")))
  #v(0.15em)
  ‘Zhangsan#sub[i] 给了 Lisi#sub[k] 一张他自己#sub[i/∗k]的照片。’]

相比之下，挪威语照应成分 ham selv 只能被非主语论元约束，比较 (29a) 与 (29b)。

#ex(29)[挪威语（Dalrymple 1993: 29–30）\
  #subex([a.], [
    #ipa((("Jeg", "I"), ("ga", "gave"), ("Jon", "Jon"), ("en", "a"), ("bok", "book"), ("om", "about"), ("ham", "him"), ("selv.", "self")))
    #v(0.15em)
    ‘我给了 Jon#sub[i] 一本关于他自己#sub[i]的书。’
  ])
  #v(0.2em)
  #subex([b.], [
    #ipa((("\*Jon", "Jon"), ("snakker", "talks"), ("om", "about"), ("ham", "him"), ("selv.", "self.")))
    #v(0.15em)
    ‘Jon#sub[i] 谈论他自己#sub[i]。’
  ])
]

ham selv 的反主语取向可以在该照应成分的词汇条目中表述为一个否定约束：先行词不能是 subj。

照应依存描写的最后一个组成部分，也是自 Dalrymple (1993) 开创性工作以来在 LFG 中受到最多关注的部分，是约束域的划定。在照应约束的描写中，已发现有四类这样的域是相关的，列于 (30)。这些域可以借助由内向外功能指称语和适当的旁路约束来定义，下面也在 (30) 中给出（Dalrymple et al. 2019: 507）。

#ex(30)[
  #subex([a.], [共论元域（Coargument Domain）：由 pred 及其所支配的语法功能定义的最小域\
    #align(center)[$ mat(delim: "(", "gf"^*, "gf"_"pro" ↑; not (→"pred"), "") $]])
  #v(0.15em)
  #subex([b.], [最小完整核心（Minimal Complete Nucleus）：含 subj 功能的最小域\
    #align(center)[$ mat(delim: "(", "gf"^*, "gf"_"pro" ↑; not (→"subj"), "") $]])
  #v(0.15em)
  #subex([c.], [最小限定域（Minimal Finite Domain）：含 tense 属性的最小域\
    #align(center)[$ mat(delim: "(", "gf"^*, "gf"_"pro" ↑; not (→"tense"), "") $]])
  #v(0.15em)
  #subex([d.], [根域（Root domain）：整个句子的 f-结构\
    #align(center)[$ ( "gf"^* "gf"_"pro" ↑ ) $]])
]

这些域指定在照应成分的词汇条目中陈述为肯定或否定约束要求。肯定约束要求要求照应成分与所描写域内的某个条目处于约束关系（受上面讨论的进一步约束制约），而否定约束要求陈述照应成分不得与那个域内的任何成分约束。肯定和否定约束要求采取以下一般形式：#fn[同一性陈述在先行词和照应成分的语义表征之间。σ-投射提供从 f-结构到 LFG 型 s（语义）结构的映射；更多内容见第 5 节。]

#ex(31)[
  #subex([a.], [肯定约束要求\
    #align(center)[$ (↑ "antecedent")_sigma = (( "gf"^* "gf"_"pro" ↑) "gf"_"ant")_sigma $]])
  #v(0.15em)
  #subex([b.], [否定约束要求\
    #align(center)[$ (↑ "antecedent")_sigma != (( "gf"^* "gf"_"pro" ↑) "gf"_"ant")_sigma $]])
]

在下面，我们讨论一些例子，展示这一词汇指定系统如何运作。进一步且更全面的讨论可参见 Dalrymple (1993)、Dalrymple et al. (2019) 和 Bresnan (2001)。

挪威语复杂照应成分 seg selv 在 Hellan (1988) 和 Dalrymple (1993) 中被描写为一个主语取向的照应成分，要求有共论元约束者。虽然 Lødrup 2023 [本卷] 表明说话人在某些情况下也可能接受宾语约束者，但共论元约束者要求似乎很强。下面两个例子之间的对比说明了这一点：

#ex(32)[挪威语（Dalrymple et al. 2019: 505–506，引自 Hellan 1988: 67, 69）\
  #subex([a.], [
    #ipa((("Jon", "Jon"), ("fortalte", "told"), ("meg", "me"), ("om", "about"), ("seg", "refl"), ("selv.", "self.")))
    #v(0.15em)
    ‘Jon#sub[i] 谈论他自己#sub[i]。’
  ])
  #v(0.2em)
  #subex([b.], [
    #ipa((("\*Hun", "she"), ("kastet", "threw"), ("meg", "me"), ("fra", "from"), ("seg", "refl"), ("selv.", "self.")))
    #v(0.15em)
    ‘她#sub[i]把我从她自己#sub[i]那里扔开。’
  ])
]

两个构式的区别在于：(32b) 包含一个带 pred 特征的语义介词，而 (32a) 中的 oblique PP 没有。

先考虑合语法的 (32a) 的 f-结构。共论元域约束 (30a) 要求一条从 f-结构 #box[$j$] 到包含 subj 先行词的 f-结构的路径。由于这是一条短路径，途中没有出现 pred 特征，因此旁路约束 #box[$not (→"pred")$] 得到满足。(33) 是 (32a) 的（简化）f-结构：

#ex(33)[#align(center)[
  #grid(columns: (auto, auto), column-gutter: 0.35em, align: (left + bottom, left + bottom),
    box[$f$],
    fs(
      ("pred", [‘tell〈subj, obj, obl#sub[about]〉’]),
      ("subj", $g #fs(("pred", [‘jon#sub[i]’]))$),
      ("obj", $fs(("pred", "‘pro’"))$),
      ([obl#sub[about]], $j #fs(("pred", [‘pro#sub[i]’]), ("prontype", "refl"))$),
    )
  )
]]

相比之下，(32b) 投射出一个更复杂的 f-结构，具有更复杂的域路径：#fn[PP fra seg selv ‘从自己’也可以分析为 obl，但在 adj 分析和 obl 分析之间的选择与当前关切基本正交。关于这个问题另见脚注 10。]

#ex(34)[#align(center)[
  #grid(columns: (auto, auto), column-gutter: 0.35em, align: (left + bottom, left + bottom),
    box[$f$],
    fs(
      ("pred", "‘throw〈subj, obj〉’"),
      ("subj", $g #fs(("pred", [‘pro#sub[i]’]))$),
      ("obj", $fs(("pred", "‘pro’"))$),
      ("adjunct", $ \{ #fs(("pred", "‘from〈obj〉’"), ("obj", $k #fs(("prontype", "refl"))$)) \} $),
    )
  )
]]

这里域路径从 f-结构 #box[$k$] 开始，为了到达先行词的 f-结构，我们需要经过 #box[$j$] 中的 pred 特征——而旁路约束 #box[$not (→"pred")$] 禁止这一移动。结果，(32b) 不合法。

匈牙利语的主要反身代词 maga 在非选择的处所 PP 中合法。事实上，它在标准匈牙利语中常常是唯一的选择，而且在 (32b) 匈牙利语版本的特定情况下，代词性 PP 不可接受（Rákosi 2010）。

#ex(35)[匈牙利语\
  #subex([a.], [
    #ipa((([János#sub[i]], "János"), ("el-tolt", "away-pushed.3sg"), ("engem", "me"), ([magá-tól#sub[i].], "himself-from")))
    #v(0.15em)
    ‘János#sub[i] 把我从他自己#sub[i] 那里推开。’
  ])
  #v(0.2em)
  #subex([b.], [
    #ipa((([\*János#sub[i]], "János"), ("el-tolt", "away-pushed.3sg"), ("engem", "me"), ([(ő#sub[i]-)től-e#sub[i].], "he-from-3sg")))
    #v(0.15em)
    ‘János#sub[i] 把我从他#sub[i] 那里推开。’
  ])
]

与英语介词 from 对应的来源标记在匈牙利语中由夺格形态（-tól/-től）表达。反身代词在这方面表现得像词汇名词，它们如预期那样接夺格后缀 (35a)。然而，人称代词会在格标记上触发一致形态，并且代词本身通常 pro-脱落 (35b)。但无论这个代词是显性的还是 pro-脱落的，它都不能有同句先行词，导致 (35b) 不合法。

因此 (35a) 与 (32b) 形成直接对比。匈牙利语反身代词 maga 不同于挪威语 seg selv，它受最小完整核心约束：它必须在包含主语的域内得到约束。这在 (30b) 中借助旁路约束 #box[$not (→"subj")$] 得到捕捉。(35a) 的 f-结构与 (34) 类似；以那个 f-结构作说明，匈牙利语中的相关域路径会带我们从反身代词的 f-结构（#box[$k$]）到附加语 PP 的 f-结构 #box[$j$]，后者与主语先行词 #box[$g$] 一起包含在主句 f-结构 #box[$f$] 内。主语 #box[$g$] 可以充当反身代词的先行词。受最小核心约束意味着这一搜寻不能经过一个主语先行词，由此可知匈牙利语 maga 不能取另一小句中的先行词。

有趣的是，匈牙利语相互照应成分 egymás 比反身代词 maga 稍自由一些，因为它可以从最小限定域内取先行词。比较下面两个句子：

#ex(36)[匈牙利语（Laczkó & Rákosi 2019: 153）\
  #subex([a.], [
    #ipa((("A", "the"), ("fiúk", "boys"), ("látták", "saw.3pl"), ("a", "the"), ("lányok-kat", "girls-acc"), ("lerajzol-ni", "draw-inf"), ("maguk-at.", "themselves-acc")))
    #v(0.15em)
    ‘男孩们#sub[i]看见女孩们#sub[k]画（一幅）她们自己#sub[∗i/k]（的画像）。’
  ])
  #v(0.2em)
  #subex([b.], [
    #ipa((("A", "the"), ("fiúk", "boys"), ("látták", "saw.3pl"), ("a", "the"), ("lányok-kat", "girls-acc"), ("lerajzol-ni", "draw-inf"), ("egymás-t.", "each.other-acc")))
    #v(0.15em)
    ‘男孩们#sub[i]看见女孩们#sub[k]画（一幅）彼此#sub[i/k]（的画像）。’
  ])
]

不定式的反身宾语只能与不定式主语（由主句宾语控制）共指，但在 (36a) 中不能取主句主语作先行词。因此它不同于 (36b) 中的相互代词，后者可以取主句主语。

挪威语反身代词 seg selv、匈牙利语反身代词 maga 和匈牙利语相互代词 egymás 都是照应成分，然而适用于它们的约束约束各不相同。Seg selv 需要共论元域中的先行词，maga 从最小完整核心中取先行词，而 egymás 的先行词甚至可以位于其自身嵌入小句之外，只要搜寻限于最小限定域。事实上，本节讨论的约束约束创造了一个相对较大的空间，特定的词汇类型照应成分可以在其中变化；LFG 框架内的研究表明，这个空间确实被跨语言证实的丰富照应成分所占据。这个清单包括像 Ya̧g Dii 的 ìı 代词这样相对不典型的照应成分，它们必须在视角域内取长距离先行词（Dalrymple 2015）。我们在下面第 4 节讨论视角性和这些代词。

#sec[视角性]

照应成分，尤其是反身代词，有时可能在没有同句或同句先行词的情况下出现，甚至在完全没有语言上明示的先行词的情况下出现。下面的 BNC（Davies 2004）例子包含这类反身代词。

#ex(37)[
  #subex([a.], [And suddenly Briant felt better. These people were professionals, like himself.])
  #v(0.15em)
  #subex([b.], [I’ve not done this before and I wanted to try it out with a small group like yourselves to see how we go on with it.])
  #v(0.15em)
  #subex([c.], [Our group consisted of Stephen, David, Laura and myself, and we were aged twenty-two.])
  #v(0.15em)
  #subex([d.], [Lots of love to Birgitta and yourself, and to the boys when you see them.])
]

这类反身代词的一个标志是，它们或多或少可以自由地与人称代词互换。因此，例如 (37a) 中的 himself 可以替换为 him，二者在给定语境中都将指 Briant。

许多这类照应的实例被声称受话语因素制约（参见 Maling 1984、Sells 1987、Pollard & Sag 1992、Reinhart & Reuland 1993、Culy 1994 以及 Bresnan et al. 2016 等）。这些因素中最突出的是视角或视点，其意义是反身代词的话语先行词是一个视角持有者。例如，(37a) 中的反身代词出现在一个描写 Briant 感受的话语语境中；而 (37c) 投射说话人的视角，因此创造了一个语境，在其中反身代词 myself 在缺乏语言上明示的先行词时得到允准。从纯粹句法的视角看，这类照应数据常被当作例外处理（参见 Pollard & Sag 1992 中的术语“豁免照应”（exempt anaphora））。LFG 中的相关研究聚焦于那些不像英语反身代词那样、必须取一个作为视角持有者的语言上明示的先行词的照应成分。这样的照应成分称为视角代词（logophors）。#fn[在 LFG 内外，大多数相关研究都聚焦于反身代词；但正如 Pollard & Sag (1992) 所指出的，相互照应成分也可能是豁免的。Szűcs (2019) 讨论匈牙利语复杂事件名物化数据，表明嵌入这类名词短语中的匈牙利语相互代词可能缺乏语言先行词，此时作为视角代词得到允准。]

Bresnan et al. (2016) 对视角性进行了深入讨论，包括其与主观性的关系。视角代词“指称一个其言语、思想或感受在间接引语中得到再现的人，并从那个人自己的视点出发”（Bresnan 2016: 255）。他们把冰岛语反身代词 sig 当作视角成分处理（另见 Maling 1984 以及 Strahan (2009, 2011)）；Lam (2021) 对汉语普通话反身代词 ziji 以及粤语反身代词 jighei 提供了视角性的 LFG 分析（另见 Pollard & Xue 1998 关于 ziji 非句法用法的讨论）。Dalrymple (2015) 讨论了一种非常引人入胜的视角代词。Ya̧g Dii 语（尼日尔—刚果语系/阿达马瓦—乌班吉语族，喀麦隆）有一个复杂的代词系统，其中包括 ìı 代词。这些代词像规则照应成分一样不能作指示性使用，也不能取话语先行词。然而，“ìı 的先行词必须是一个至少相隔两个小句的小句的主语”（Dalrymple 2015: 1090）。在例 (38) 中，这个代词是嵌入小句 S3 的主语，并且必须与主句 S1 的主语共指。

#ex(38)[Ya̧g Dii（Dalrymple 2015: 1091）\
  #block(width: 100%, above: 0.2em, below: 0.15em)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.72em, spacing: 0.3em)
    #text(size: 8.7pt)[
      #box[$S_1$]\[ Àkàw ∅ ò̧ #box[$S_2$]\[ lig #box[$S_3$]\[ bà ìı lá hȩn lálí̵ páskà \] \
      #h(1em) #text(size: 8.0pt, fill: luma(75))[Teacher#sub[i] (he#sub[i]) say house that he.ìi#sub[i/∗j] eat thing eating Easter] \
      kan waa duulí bìì vʉ wʉlí̵ máa\] bà dɨ tɛ́lá?\] \
      #h(1em) #text(size: 8.0pt, fill: luma(75))[with child following his#sub[i] PL there when, that.it is.there where?]
    ]
  ]
  ‘#box[$S_1$]\[ 老师#sub[i]问，#box[$S_2$]\[ 那栋房子在哪里，#box[$S_3$]\[ 他.ìi#sub[i/∗j] 将在其中与他的#sub[i]门徒一起吃复活节餐\]\]？\]’]

先行词主语必须是视角持有者，而 #box[$S_2$] 中的中间主语可以与代词同指也可以不同指，只要它不引入独立的视角域。

现在撇开与我们目的无关的细节，对这个代词的约束约束可以陈述如下：

#ex(39)[ìı 的约束约束（Dalrymple 2015: 1117）\
  #align(center)[
    $ (↑_sigma "antecedent") = (( mat(delim: "(", "gf"_"log"; (→"log"), "") "gf"^*_((→"log")) ↑) "subj")_sigma $
  ]
]

这一词汇指定要求该代词从一个指定了视角域的 f-结构中取主语先行词，并且域路径需要包含一个不引入独立视角域的中间 f-结构。形式上，log 特征出现在与视角域相对应的 f-结构内部：

#ex(40)[#align(center)[
  #grid(columns: (auto, auto), column-gutter: 0.35em, align: (left + bottom, left + bottom),
    box[$S_1$],
    fs(
      ("subj", box[$"[LOGOPHORIC ANTECEDENT]"$]),
      ([gf#sub[log]], $S_2 #fs(("log", "+"), ("", $S_3 #fs(box[$"[…ìı…]"$])$))$),
    )
  )
]]

因此，Ya̧g Dii 有一个代词系统，其中视角性是一个语法化的概念，并且必须在确定约束域时作为一个 f-结构特征 log 来使用。在视角代词 ìı 的特定情况下，这个域必须异常大，因为它必须在宿主先行词的小句与宿主视角代词的小句之间包含一个额外小句。

#sec[论指称依存的表征]

照应依存可以通过指称索引来表征。索引可以用在 f-结构本身之中，本章一直采用这一做法。然而，索引本身并不构成形式系统的有机组成部分；它们只是有助于直观呈现依存的助记手段。我们在第 3 节中引入的机制使我们能够以更优雅的方式表征这类依存。沿袭 Dalrymple (1993) 传统的记法陈述：先行词和照应成分的语义结构是等价的。下面是根据 Asudeh (2019) 对约束约束的缩写，其中 #box[$f$] 是照应成分的 f-结构，#box[$f_sigma$] 是其语义结构（关于 LFG 中的语义结构，见 Asudeh 2023 [本卷]）。

#ex(41)[#box[$(f_"antecedent")_sigma = f_sigma$]]

正如 Asudeh (2019) 所论证的，这种记法相对于指称索引记法有几个理论优势。首先也是最重要的，它把注意力转向语义结构，而语义结构是表征指称依存的恰当场所。

假定照应成分与先行词之间语义等价，抽离了这样一个问题：两者之间常常并不要求严格的指称同一性。例如，在 (42) 中，照应成分代表 Kate 在镜中的影像，而先行词名词短语指称现实的个体本人。

#ex(42)[Kate saw herself in the mirror.]

Rákosi (2009) 论证说，匈牙利语复杂照应成分 önmaga 特别适合这类指称转换的语境。事实上，它甚至可以带限制性形容词或分词修饰语，如下面的 (43)。

#ex(43)[匈牙利语\
  #grid(columns: (auto, 1fr), column-gutter: 0.7em, align: (left, left),
    [#ipa((("a", "the"), ("tükör-ben", "mirror-in"), ("lát-ott", "see-ptcp"), ("önmagam", "myself")))],
    [‘我在镜中看见的自我/影像’]
  )]

(43) 唤起了一个说话人感到与自己影像疏离的语境。这种照应解释中的变异在多大程度上构成照应语法研究的有机部分，部分是一个视角问题（关于这一问题的总体讨论另见 Jackendoff 1992）。无论如何，如果它确实构成其中一部分，语义结构就是处理这个问题的自然场所。

照应成分与先行词之间语义同一性的陈述本身，并不能解释复数反身代词与相互照应成分之间的语义差异，后者在解释上显然不同。此外，相互解释会从相对强的读法 (44a) 到相对弱的读法 (44b) 发生变化。

#ex(44)[
  #subex([a.], [The students like each other.])
  #v(0.15em)
  #subex([b.], [The students followed each other into the classroom.])
]

这些问题以及相互代词的总体语义在 Dalrymple et al. (1998) 和 Haug & Dalrymple (2020) 中有详细讨论。Dalrymple et al. (2018) 在动态语义学框架内发展了一种基于 LFG 的、细粒度且全面的照应依存语义结构表征，为我们在这里简要讨论的问题提供了解决方案（另见 Dalrymple et al. 2019）。在句法方面，即在 f-结构层面上，必须陈述的是照应成分与先行词必须具有匹配的一致特征这一要求。这在 LFG 中通过 index 特征集实现，详见 Haug 2023 [本卷]。#fn[Rákosi (2022) 基于匈牙利语数据论证说，至少某些类型的照应成分可能只约束其先行词的 index 特征，而它们自身并没有 index 特征。]

#sec[小结]

我们已经看到，LFG 与其他生成框架的不同之处在于，它明确承认这样一个经验事实：照应成分在语言内部和跨语言之间都受到大量变异的影响，没有任何单一的语法规则或原则本身能够捕捉这种多样性。约束关系是具有若干参数的复杂依存，所有这些参数都可以在照应成分的词汇条目中陈述，这与 LFG 语法的词汇主义性质一致。

LFG 传统内的研究还处理了照应语法中我们未聚焦的其他方面。包括代词在内的共指关系约束在 Bresnan et al. (2016) 中得到讨论，而 Dalrymple et al. (2018) 和 Dalrymple et al. (2019) 深入介绍了照应的语义组合，包括由人称代词以及我们在本章未触及的其他类型代词编码的话语照应关系。

正如其他框架中一样，LFG 研究主要聚焦于反身照应成分的语法，但相互代词也受到了关注，尤其参见 Hurst (2006, 2010, 2012) 以及 Hurst & Nordlinger (2021)。形态句法变异在不同类型照应成分之间总体上很重要；鉴于 LFG 以 f-结构为中心的研究路径，这往往不是调查的主要焦点。尽管如此，许多 LFG 工作处理了这种变异，从班图语中句法上活跃的附着照应词素（见 Bodomo & Che 2023 [本卷]），到日耳曼语、罗曼语和斯拉夫语中既可作照应成分又可作去及物化标记的单词素标记（参见 Sells et al. 1987、Alencar & Kelling 2005、Alsina 2023 [本卷] 和 Hristov 2023 [本卷] 等）。复杂反身代词可能有更为复杂的变体，其有趣的句法和语义后果在 Rákosi (2009) 中讨论。Bresnan et al. (2016) 概述了照应形态类型变异及其句法相关物中的一些问题。

#sec[致谢]

我深深感谢 Mary Dalrymple 的编辑帮助和不尽的耐心。我也感谢三位匿名审稿人，他们的评论和建议对改进本文至关重要。任何残余错误均由本人负责。

我感谢匈牙利科学院 János Bolyai 研究奖学金的资助，以及创新与技术部 ÚNKP-22-5 新国家卓越计划由匈牙利国家研究、开发与创新基金提供的资助。

#sec[缩略语]

除莱比锡标注约定（Leipzig Glossing Conventions）中的缩略语外，本章还使用以下缩略语。

#glist(
  [#box[$"asp"$]　体标记（aspectual marker）；],
  [#box[$"cl"$]　量词/分类词（classifier）。]
)

#refhead()

#refitem[Alencar, Leonel F. de & Carmen Kelling. 2005. Are reflexive constructions transitive or intransitive? Evidence from German and Romance. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’05 conference, 1–20. Stanford: CSLI Publications.]

#refitem[Alsina, Alex. 2023. LFG and Romance languages. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 1533–1596. Berlin: Language Science Press. DOI: 10.5281/zenodo.10186016.]

#refitem[Asudeh, Ash. 2019. On binding relations. In Beáta Gyuris, Katalin Mády & Gábor Recski (eds.), K + K = 120: Papers dedicated to L. Kálmán & A. Kornai on the occasion of their 60th birthdays, 19–24. Budapest: Research Institute for Linguistics at the Hungarian Academy of Sciences.]

#refitem[Asudeh, Ash. 2023. Glue semantics. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 651–697. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185964.]

#refitem[Belyaev, Oleg. 2023. Core concepts of LFG. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 23–96. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185936.]

#refitem[Bodomo, Adams & Dewei Che. 2023. LFG and African languages. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 1209–1252. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185994.]

#refitem[Bresnan, Joan. 2001. Lexical-Functional Syntax. Oxford: Blackwell.]

#refitem[Bresnan, Joan, Ash Asudeh, Ida Toivonen & Stephen Wechsler. 2016. Lexical-Functional Syntax. 2nd edn. (Blackwell Textbooks in Linguistics 16). Malden, MA: Wiley-Blackwell.]

#refitem[Bresnan, Joan & Jonni M. Kanerva. 1989. Locative inversion in Chicheŵa: A case study of factorization in grammar. Linguistic Inquiry 20(1). 1–50.]

#refitem[Charnavel, Isabelle & Yujing Huang. 2018. Inanimate ziji and condition A in Mandarin. In William G. Bennett (ed.), Proceedings of the 35th West Coast Conference on Formal Linguistics, 132–141. Somerville, MA: Cascadilla Proceedings Project.]

#refitem[Culy, Christopher D. 1994. Aspects of logophoric marking. Linguistics 32(6). 1055–1094. DOI: 10.1515/ling.1994.32.6.1055.]

#refitem[Dalrymple, Mary. 1993. The syntax of anaphoric binding. Stanford: CSLI Publications.]

#refitem[Dalrymple, Mary. 2001. Lexical Functional Grammar (Syntax and Semantics 34). New York: Academic Press. DOI: 10.1163/9781849500104.]

#refitem[Dalrymple, Mary. 2015. Obligatory nonlocal binding: An exclusively long distance anaphor in Ya̧g Dii. Natural Language & Linguistic Theory 33. 1089–1120. DOI: 10.1007/s11049-015-9282-z.]

#refitem[Dalrymple, Mary, Dag T. Haug & John J. Lowe. 2018. Integrating LFG’s binding theory with PCDRT. Journal of Language Modelling 6(1). 87–129. DOI: 10.15398/jlm.v6i1.204.]

#refitem[Dalrymple, Mary, Makoto Kanazawa, Yookyung Kim, Sam A. Mchombo & Stanley Peters. 1998. Reciprocal expressions and the concept of reciprocity. Linguistics and Philosophy 21(2). 159–210.]

#refitem[Dalrymple, Mary, John J. Lowe & Louise Mycock. 2019. The Oxford reference guide to Lexical Functional Grammar. Oxford: Oxford University Press. DOI: 10.1093/oso/9780198733300.001.0001.]

#refitem[Davies, Mark. 2004. British National Corpus (from Oxford University Press). Accessed: 2022-4-19. https://www.english-corpora.org/bnc/.]

#refitem[Haug, Dag. 2023. Agreement. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 193–218. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185942.]

#refitem[Haug, Dag & Mary Dalrymple. 2020. Reciprocity: Anaphora, scope, and quantification. Semantics and Pragmatics 13(10). DOI: 10.3765/sp.13.10.]

#refitem[Hellan, Lars. 1988. Anaphora in Norwegian and the theory of grammar. Dordrecht: Walter de Gruyter. DOI: 10.1515/9783110849134.]

#refitem[Hristov, Bozhil. 2023. LFG and Slavic languages. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 1753–1804. Berlin: Language Science Press. DOI: 10.5281/zenodo.10186030.]

#refitem[Hurst, Peter. 2006. The syntax of the Malagasy reciprocal construction: An LFG account. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’06 conference, 256–274. Stanford: CSLI Publications.]

#refitem[Hurst, Peter. 2010. The syntax of lexical reciprocal constructions. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’10 conference, 290–310. Stanford: CSLI Publications.]

#refitem[Hurst, Peter. 2012. Reciprocation strategies and the syntax of reciprocal constructions. Melbourne: University of Melbourne. (Doctoral dissertation).]

#refitem[Hurst, Peter & Rachel Nordlinger. 2021. An LFG approach to Icelandic reciprocal constructions. In I Wayan Arka, Ash Asudeh & Tracy Holloway King (eds.), Modular design of grammar: Linguistics on the edge, 103–124. Oxford: Oxford University Press. DOI: 10.1093/oso/9780192844842.003.0007.]

#refitem[Jackendoff, Ray. 1992. Mme. Tussaud meets the binding theory. Natural Language & Linguistic Theory 10(1). 1–31. DOI: 10.1007/bf00135357.]

#refitem[Kameyama, Megumi. 1985. Zero anaphora: The case of Japanese. Stanford: Stanford University. (Doctoral dissertation).]

#refitem[Kaplan, Ronald M. & Annie Zaenen. 1989. Functional precedence and constituent structure. In Chu-Ren Huang & Keh-Jiann Chen (eds.), Proceedings of ROCLING II, 19–40. Taipei.]

#refitem[Keenan, Edward L. & Bernard Comrie. 1977. Noun phrase accessibility and universal grammar. Linguistic Inquiry 8(1). 63–99.]

#refitem[É. Kiss, Katalin. 2008. Free word order, (non)configurationality, and phases. Linguistic Inquiry 39(3). 441–475. DOI: 10.1162/ling.2008.39.3.441.]

#refitem[Laczkó, Tibor. 2021. Lexicalizing clausal syntax: The interaction of syntax, the lexicon and information structure in Hungarian (Current Issues in Linguistic Theory 354). Amsterdam: John Benjamins. DOI: 10.1075/cilt.354.]

#refitem[Laczkó, Tibor. 2023. LFG and Finno-Ugric languages. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 1469–1532. Berlin: Language Science Press. DOI: 10.5281/zenodo.10186012.]

#refitem[Laczkó, Tibor & György Rákosi. 2019. Pronominal possessors and syntactic functions in the Hungarian possessive noun phrase. In Miriam Butt, Tracy Holloway King & Ida Toivonen (eds.), Proceedings of the LFG ’19 conference, 149–169. Stanford: CSLI Publications.]

#refitem[Lam, Chit Fung. 2021. A constraint-based approach to anaphoric and logophoric binding in Mandarin Chinese and Cantonese. In Miriam Butt, Jamie Y. Findlay & Ida Toivonen (eds.), Proceedings of the LFG ’21 conference, 202–222. Stanford: CSLI Publications.]

#refitem[Lebeaux, David. 1983. A distributional difference between reciprocals and reflexives. Linguistic Inquiry 14(4). 723–730.]

#refitem[Lødrup, Helge. 2023. LFG and Scandinavian languages. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 1597–1650. Berlin: Language Science Press. DOI: 10.5281/zenodo.10186018.]

#refitem[Maling, Joan. 1984. Non-clause-bounded reflexives in Modern Icelandic. Linguistics and Philosophy 7(3). 211–241. DOI: 10.1007/bf00627706.]

#refitem[Mohanan, K. P. 1982. Grammatical relations and clause structure in Malayalam. In Joan Bresnan (ed.), The mental representation of grammatical relations, 504–589. Cambridge, MA: The MIT Press.]

#refitem[Pollard, Carl & Ivan A. Sag. 1992. Anaphors in English and the scope of binding theory. Linguistic Inquiry 23(2). 261–303.]

#refitem[Pollard, Carl & Ping Xue. 1998. Chinese reflexive Ziji: Syntactic reflexives vs. non-syntactic reflexives. Journal of East Asian Linguistics 7(4). 287–318.]

#refitem[Rákosi, György. 2009. Beyond identity: The case of a complex Hungarian reflexive. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’09 conference, 459–479. Stanford: CSLI Publications.]

#refitem[Rákosi, György. 2010. On snakes and locative binding in Hungarian. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’10 conference, 395–415. Stanford: CSLI Publications.]

#refitem[Rákosi, György. 2022. Some notes on the contribution of Hungarian anaphors. In Miriam Butt, Jamie Y. Findlay & Ida Toivonen (eds.), Proceedings of the LFG ’22 conference. Stanford: CSLI Publications.]

#refitem[Reinhart, Tanya & Eric Reuland. 1993. Reflexivity. Linguistic Inquiry 24(4). 657–720.]

#refitem[Sells, Peter. 1987. Aspects of logophoricity. Linguistic Inquiry 18(3). 445–479.]

#refitem[Sells, Peter, Annie Zaenen & Draga Zec. 1987. Reflexivization variation: Relations between syntax, semantics, and lexical structure. In Masayo Iida, Stephen Wechsler & Draga Zec (eds.), Working papers in grammatical theory and discourse structure, volume 1: Interactions of morphology, syntax, and discourse (CSLI Lecture Notes 11), 169–238. Stanford: CSLI Publications.]

#refitem[Strahan, Tania E. 2009. Outside-in binding of reflexives in Insular Scandinavian. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’09 conference, 541–561. Stanford: CSLI Publications.]

#refitem[Strahan, Tania E. 2011. Antecedent-based approach to binding in Icelandic and Faroese. Nordlyd 37. 151–166. DOI: 10.7557/12.2027.]

#refitem[Szűcs, Péter. 2019. Remarks on binding and control data in Hungarian complex event nominals. Argumentum 15. 650–664.]

#refitem[Tang, Chih-Chen Jane. 1989. Chinese reflexives. Natural Language & Linguistic Theory 7(1). 93–121. DOI: 10.1007/bf00141348.]

#refitem[Toivonen, Ida. 2023. Pronoun incorporation. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 563–601. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185960.]

#refitem[Zaenen, Annie & Richard Crouch. 2009. OBLs hobble computations. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’09 conference, 644–654. Stanford: CSLI Publications.]
