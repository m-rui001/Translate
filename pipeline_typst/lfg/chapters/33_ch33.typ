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
#let gl(..pairs) = grid(
  columns: (auto,) * pairs.pos().len(),
  column-gutter: 0.22em,
  row-gutter: 0.6em,
  align: (center + bottom),
  ..pairs.pos().map(p => text(size: 8.0pt, p.at(0))).flatten(),
  ..pairs.pos().map(p => text(size: 7.3pt, fill: luma(78), p.at(1))).flatten(),
)

#chap(33, [LFG 与斯堪的纳维亚语])
#byline[赫尔格·勒德鲁普（Helge Lødrup）]
#affil[奥斯陆大学（University of Oslo）]

#block(width: 100%, above: 0em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #set text(size: 8.4pt, fill: luma(85))
  Helge Lødrup. 2023. LFG and Scandinavian languages. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 1597–1650. Berlin: Language Science Press. DOI: 10.5281/zenodo.10186018.
]

#sec[斯堪的纳维亚语简介]

北日耳曼语在英语中称为斯堪的纳维亚语（Scandinavian languages）。现代语言通常分为大陆斯堪的纳维亚语（Mainland Scandinavian）：丹麦语、瑞典语#fn[瑞典 Älvdalen 地区所说的变体，瑞典语称 älvdalska，英语称 Elfdalian 或 Övdalian，通常被视为一种独立的语言（Garbacz 2009）。它在 LFG 文献中几乎未被提及，本章也不讨论。]和挪威语，以及岛屿斯堪的纳维亚语（Insular Scandinavian）：冰岛语和法罗语。关于法罗语的文献有限，因此本章通常不得不让冰岛语代表岛屿斯堪的纳维亚语。

在丹麦语、瑞典语和挪威语中，skandinavisk 一词常以另一种方式使用，仅指丹麦语、瑞典语和挪威语。本章采用英语中的用法。

丹麦语、瑞典语和挪威语大体上可以互通。当丹麦人、瑞典人和挪威人彼此交谈时，各自使用自己的语言就能交流得很深入。丹麦语、瑞典语和挪威语在许多方面语法相似，但也存在一些或隐或显的差异。

大陆斯堪的纳维亚语与岛屿斯堪的纳维亚语不能互通。二者之间有许多语法差异。例如，名词的形态格和限定动词上的一致仅见于岛屿斯堪的纳维亚语，而不见于大陆斯堪的纳维亚语（除古方言中的残迹外）。

本章偶尔也会提及斯堪的纳维亚语较早的形式。在中世纪，最重要的分界线是东斯堪的纳维亚语（古丹麦语和古瑞典语）与西斯堪的纳维亚语（古挪威语和古冰岛语）之间的分界。后两者有时合称为古诺尔斯语（Old Norse）。

关于斯堪的纳维亚语各个话题，有颇为有趣的 LFG 文献。若需更一般的句法概览（不限于 LFG），可推荐：Faarlund (2004) 论古诺尔斯语，Thráinsson et al. (2004) 论法罗语，Thráinsson (2007) 论冰岛语，以及 Faarlund (2019) 论大陆斯堪的纳维亚语。

#sec[c-结构现象]

#subsec[基本句子结构：V2]

LFG 的架构为研究 c-结构提供了极佳的出发点。由于存在并行的表征层级，人们可以在不必牵涉那些可被论证为属于其他层级的现象分析的情况下，获得关于 c-结构的洞见。

斯堪的纳维亚语具有相对固定的语序，并遵循众所周知的 V2 要求：限定动词（助动词或主动词）必须位于主句的第二位#fn[关于限定性（finiteness）的概念，Sells (2007) 和 Heinat (2012) 作了讨论与细化。]。这是各种句法路径中的经典话题。

V2 的例子如 (1) 和 (2)#fn[例句来源在可查时予以标明。未标明来源的例句由作者提供。]。(1) 的主语位于句首，而 (2) 的句首是副词，主语位于限定动词之后。

#ex(1)[
  #text(size: 9.2pt)[瑞典语（Sells 2001: 34）]\
  #gl(([Anna], [Anna]), ([läste], [read]), ([bok-en.], [book-DEF]))  ‘安娜读了这本书。’
]

#ex(2)[
  #text(size: 9.2pt)[瑞典语（Sells 2001: 34，有修改）]\
  #gl(([Igår], [Yesterday]), ([läste], [read]), ([hon], [she]), ([bok-en.], [book-DEF]))  ‘昨天她读了这本书。’
]

在大陆斯堪的纳维亚语中，从句中没有 V2 要求。例如 (3)。

#ex(3)[
  #text(size: 9.2pt)[瑞典语]\
  #gl(([Om], [if]), ([Anna], [Anna]), ([inte], [not]), ([läser], [reads]), ([bok-en], [book-DEF]), ([…], [ ]))  ‘如果安娜不读这本书……’
]

冰岛语的从句通常有 V2（Thráinsson 2007: 58–64），而法罗语的从句正处于从 V2 向非 V2 变化的过程中（Heycock et al. 2012）。

V2 是 Paul Diderichsen 为丹麦语提出的场域语法（field grammar）的重要动因（Diderichsen 1946）。他的路径后来被 Ahrenberg (1992) 采纳，后者提出了一个类似 LFG 的系统，其中 c-结构以场域语法的格式给出。

功能范畴自 20 世纪 90 年代起被用于 LFG。它们受到原则与参数框架中工作的启发，但 LFG 的架构使得更有限的运用成为可能。原则与参数框架的一个常见假设是，斯堪的纳维亚语的所有主句都具有 CP–IP–VP 结构，其中 C 是指定的 V2 位置。

Sells (2001) 是 LFG 中关于瑞典语 c-结构的重要著作#fn[Sells (2001) 包含一个以最优性理论（Optimality Theory）表述的限制成分，正如一些提出其分析替代方案的工作（Börjars et al. 2003, Andréasson 2007, 2010）那样。为简便起见，这里将这些分析方面搁置不论。]。Sells 提出的解释基于以下一般原则：主语通常位于 SpecIP，与话语功能相关的成分通常位于 SpecCP。他假设主语居首的句子是 IP（当主语不具有话语功能时），而其他句子是 CP。这意味着不存在指定的 V2 位置——限定动词在主句中要么位于 I，要么位于 C。

这种分析似乎可能允许出现带有多个主动词的句子。但事实并非如此。CP 和 IP 是功能投射，它们对应于与 VP 相同的 f-结构，而这个 f-结构只能有一个 pred。

例 (1)–(2) 的 c-结构树取自 Sells (2001: 34)。注意 (1) 的树是 IP，限定动词位于 I；而 (2) 的树是 CP，限定动词位于 C。

#ex(4)[
  #ctreebox(above: 0.25em, below: 0.25em, ctree((
    [IP],
    ([NP], [Anna]),
    ([I′],
      ([I], [läste]),
      ([VP], ([NP], [boken]))
    )
  )))
]

#ex(5)[
  #ctreebox(above: 0.25em, below: 0.25em, ctree((
    [CP],
    ([AdvP], [igår]),
    ([C′],
      ([C], [läste]),
      ([IP],
        ([NP], [hon]),
        ([I′], ([VP], [boken]))
      )
    )
  )))
]

#subsec[宾语移位]

另一个经常被讨论的 c-结构现象是大陆斯堪的纳维亚语中的宾语移位（object shift）。例如 (6)–(7)。

#ex(6)[
  #text(size: 9.2pt)[瑞典语（Sells 2001: 54）]\
  #gl(([Anna], [Anna]), ([såg], [saw]), ([den], [it]), ([inte.], [not]))  ‘安娜没看见它。’
]

#ex(7)[
  #text(size: 9.2pt)[瑞典语（Sells 2001: 54）]\
  #gl(([Såg], [saw]), ([Anna], [Anna]), ([den], [it]), ([inte?], [not]))  ‘安娜没看见它吗？’
]

宾语移位意味着弱代词宾语不在 VP 内的常规宾语位置实现，而是在更靠近限定主动词的位置实现#fn[冰岛语也允许完整名词短语的宾语移位（Thráinsson 2007: 31–37）。这里不再进一步讨论。]。它于是可以位于句子副词之前，如 (6)–(7) 所示。宾语移位要求主动词不在 VP 内，而在更高的功能投射中。这通常被称为“Holmberg 概括”（Holmberg’s generalization；Holmberg 1999）。当非限定主动词位于 VP 内时，如 (8) 所示，宾语移位就不能适用。

#ex(8)[
  #text(size: 9.2pt)[瑞典语]\
  #gl(([Anna], [Anna]), ([har], [has]), ([inte], [not]), ([sett], [seen]), ([den.], [it]))  ‘安娜没有看见它。’
]

Sells (2001: 54–56) 假设弱代词在句法上不投射。他假设移位后的代词附接（adjoin）到 I 节点上。这种附接是句法性的，而不是形态或音系上的并入。

下面是 (6)–(7) 的 c-结构树，取自 Sells (2001: 62)。限定动词位于 I，如 (9)，或者位于更高的 C 位置，如 (10)。当动词位于 C 时，代词仍在 I 之下，位于动词后主语之后#fn[读者可能会觉得奇怪：当动词位于 C 时，如 (10)，代词竟然是 I 之下唯一的成分。这来自附接规则 X → X Y，再加上短语结构节点的可选性以及要求“剪枝”（tree pruning）的经济性原则。]。否定词和其他句子副词位于 I′ 之下#fn[否定总是在 VP 之外表达。一个有趣的结果是，带否定量词的论元不能位于 VP 之内，试比较 (i)–(ii)。这一点在 Sells (2000) 和 Sells (2001: 93–101) 中有讨论。\
  #v(0.25em)
  #grid(columns: (1.5em, 1fr), column-gutter: 0.3em, align: (left + top, left + top),
    [ (i) ], [
      瑞典语（Sells 2001: 93）\
      #gl(([Jag], [I]), ([såg], [saw]), ([ingen.], [nobody]))      ‘我谁也没看见。’
    ],
    [ (ii) ], [
      瑞典语（Sells 2001: 93）\
      #gl(([\*Jag], [\*I]), ([har], [have]), ([sett], [seen]), ([ingen.], [nobody]))      ‘\*我谁也没看见。’[原意]
    ]
  )]。

#ex(9)[
  #ctreebox(above: 0.25em, below: 0.25em, ctree((
    [IP],
    ([NP], [Anna]),
    ([I′],
      ([I], ([I], [såg]), ([PronWeak], [den])),
      ([Neg], [inte])
    )
  )))
]

#ex(10)[
  #ctreebox(above: 0.25em, below: 0.25em, ctree((
    [CP],
    ([C], [såg]),
    ([IP],
      ([NP], [Anna]),
      ([I′],
        ([I], ([PronWeak], [den])),
        ([Neg], [inte])
      )
    )
  )))
]

对宾语移位的限制已多次被讨论，参见例如 Andréasson (2008, 2010)、Ørsnes (2013) 以及 Engdahl & Zaenen (2020)。

#subsec[层级结构应当有多深？]

一些研究者认为，Sells 提出的 c-结构层级过多，超出了必要的程度，并且与表达经济性原则（Economy of expression；见 Bresnan et al. 2016: 90）不一致。他们提出一种基本句子结构，在 VP 之上只有一个功能范畴。这个功能范畴的中心位置就是 V2 位置。该范畴在 Dyvik (2000)（论挪威语）中称为 IP，在 Börjars et al. (2003) 和 Andréasson (2007, 2010)（论瑞典语）中称为 FP——限定短语（Finiteness Phrase）。他们提出的结构如 (11) 所示。

#ex(11)[
  #ctreebox(above: 0.25em, below: 0.25em, ctree((
    [FP],
    [XP],
    ([F′], [F], [YP\*], [VP])
  )))
]

F 是限定动词的位置。句首主语与句首非主语占据相同位置，即 SpecFP。在 F 与 VP 之间的中间场（middle field）中，可以有主语（当不在 SpecFP 时）、一个或多个句子副词以及代词宾语。

这种结构的一个动因是中间场中成分顺序的相对灵活性。句子副词可以位于主语之前或之后，这取决于辖域和信息结构。例 (12) 中主语辖域高于句子副词，例 (13) 中句子副词辖域高于主语。

#ex(12)[
  #text(size: 9.2pt)[瑞典语（Börjars et al. 2003: 54）]\
  #gl(([Då], [then]), ([skulle], [should]), ([alla], [all]), ([grod-or-na], [frog-PL-DEF]), ([antagligen], [probably]), ([dö.], [die]))  ‘那么所有青蛙大概都会死。’
]

#ex(13)[
  #text(size: 9.2pt)[瑞典语（Börjars et al. 2003: 54）]\
  #gl(([Då], [then]), ([skulle], [should]), ([antagligen], [probably]), ([alla], [all]), ([grod-or-na], [frog-PL-DEF]), ([dö.], [die]))  ‘那么所有青蛙大概都会死。’
]

例 (12) 中主语位于副词之前，要求话语中已经提到过青蛙。例 (13) 中副词位于主语之前，则没有这种要求。

采用 FP 分析，带宾语移位的句子如 (14) 将具有 c-结构树 (15)。

#ex(14)[
  #text(size: 9.2pt)[瑞典语（Sells 2001: 54）]\
  #gl(([Igår], [yesterday]), ([såg], [saw]), ([Anna], [Anna]), ([den], [it]), ([inte.], [not]))  ‘昨天，安娜没看见它。’
]

#ex(15)[
  #ctreebox(above: 0.25em, below: 0.25em, ctree((
    [FP],
    ([AdvP], [igår]),
    ([F′],
      ([F], [såg]),
      ([NP], [Anna]),
      ([PronWeak], [den]),
      ([Adv], [inte])
    )
  )))
]

#subsec[冰岛语有所不同吗？]

虽然大陆斯堪的纳维亚语的小句层级在 LFG 中已有讨论，但对岛屿斯堪的纳维亚语却未必有平行的讨论。所有较新的关于冰岛语的 LFG 工作似乎都假设一种在 VP 之上只有一个功能范畴的 c-结构，例如 Sells (2001: 190–92, 2003, 2005)、Booth et al. (2017)、Booth (2018)。Kristoffersen (1996: 69) 也为古诺尔斯语给出了这种分析。这样，冰岛语就具有与上文第 2.3 节所讨论工作中大陆斯堪的纳维亚语相同的基本结构（功能投射的名称除外）。

只有 Sells (2001: 190–92, 2003, 2005) 假设冰岛语的基本句子结构不同于大陆斯堪的纳维亚语。他的动因似乎是，冰岛语与大陆斯堪的纳维亚语不同，是一种带嵌入 V2 的“对称”V2 语言。Sells 在此遵循 Diesing (1990) 的思想，此处不作进一步讨论。

#subsec[虚主语]

斯堪的纳维亚语有若干涉及虚主语（expletive）的构式。然而，冰岛语的虚主语与大陆斯堪的纳维亚语的虚主语非常不同。大陆斯堪的纳维亚语的虚主语具有主语的 c-结构性质，在主句中位于限定动词之前或之后。例 (16)–(17) 展示虚主语位于限定动词之前和之后的情况。

#ex(16)[
  #text(size: 9.2pt)[挪威语]\
  #gl(([Det], [EXPL]), ([ble], [became]), ([danset], [danced]), ([til], [to]), ([midnatt.], [midnight]))  ‘人们一直跳到午夜。’
]

#ex(17)[
  #text(size: 9.2pt)[挪威语]\
  #gl(([Ble], [became]), ([det], [EXPL]), ([danset], [danced]), ([til], [to]), ([midnatt?], [midnight]))  ‘人们一直跳到午夜吗？’
]

一些大陆斯堪的纳维亚语变体区分虚主语 det ‘它’和 der ‘那里’，可比于英语中的虚主语 it 和 there（Larsson 2014）。丹麦语以及瑞典语和挪威语的一些方言就是如此。其他变体只使用 det ‘它’。

冰岛语也只有一个虚主语，即 það ‘它’（关于冰岛语虚主语的 LFG 分析，见 Booth 2018）。这个虚主语可以出现在小句的第一位，但不能跟在限定动词之后。例如 (18)–(19)。

#ex(18)[
  #text(size: 9.2pt)[冰岛语（Thráinsson 2007: 310）]\
  #gl(([það], [EXPL]), ([var], [was]), ([dansað], [danced]), ([til], [to]), ([miðnættis.], [midnight]))  ‘人们一直跳到午夜。’
]

#ex(19)[
  #text(size: 9.2pt)[冰岛语（Thráinsson 2007: 312）]\
  #gl(([Var], [was]), ([(\*það)], [(\*EXPL)]), ([dansað], [danced]), ([til], [to]), ([miðnættis?], [midnight]))  ‘人们一直跳到午夜吗？’
]

限定动词之后的位置应被视为斯堪的纳维亚语主句中的基本主语位置，其意义在于只有这个位置是为主语保留的。冰岛语虚主语不能出现在那里，这一事实促使人们（无论在 LFG 内外）普遍认为它不是主语。

Sells (2005) 给出了另一种分析，把虚主语当作主语。他表明冰岛语虚主语不限于主句的第一位；它可以出现在嵌入从句的第一位。一些说话者也允许它作为主语提升到宾语提升构式中的提升主语，如 (20)。

#ex(20)[
  #text(size: 9.2pt)[冰岛语（Thráinsson 1979: 481–2）]\
  #gl(([Jón], [Jón]), ([telur], [believes]), ([(það)], [(EXPL)]), ([vera], [be]), ([mýs], [mice]), ([í], [in]), ([baðker-inu.], [bathtub-DEF]))  ‘约恩认为浴缸里有老鼠。’
]

在 Sells 的分析中，虚主语是一个没有 pred 的主语。句子中还可以有另一个主语，如 (21)。

#ex(21)[
  #text(size: 9.2pt)[冰岛语（Thráinsson 2007: 327）]\
  #gl(([Það], [EXPL]), ([höfðu], [had]), ([einhverjir], [some]), ([stúdentar], [students]), ([stolið], [stolen]), ([smjör-inu.], [butter-DEF]))  ‘一些学生偷了黄油。’
]

于是虚主语和逻辑主语都映射到 f-结构中的主语，其中虚主语只由一个诸如 [expl +] 的特征来体现（另见第 3.4 节）。

#subsec[动词小品词]

斯堪的纳维亚语在动词小品词的位置上存在差异（Lundquist 2014d）。瑞典语中小品词位于宾语之前，而丹麦语中小品词位于宾语之后。挪威语和冰岛语两种语序都允许。瑞典语和丹麦语的例子如 (22) 和 (23)。

#ex(22)[
  #text(size: 9.2pt)[瑞典语（Toivonen 2003: 160）]\
  #gl(([Vi], [we]), ([släppte], [let]), ([ut], [out]), ([hund-en.], [dog-DEF]))  ‘我们把狗放出去了。’
]

#ex(23)[
  #text(size: 9.2pt)[丹麦语（Toivonen 2003: 160）]\
  #gl(([Vi], [we]), ([slap], [let]), ([hund-en], [dog-DEF]), ([ud.], [out]))  ‘我们把狗放出去了。’
]

Toivonen (2003) 讨论了瑞典语的动词小品词。如前所述，它们位于宾语之前。更准确地说，它们跟在动词之后，并位于所有其他 VP 内部成分之前。Toivonen 论证说，这些小品词在 c-结构中是非投射词（non-projecting words）。它们附接到 V，这解释了语序。于是 (22) 的 c-结构如 (24) 所示，其中 P 上的“帽子”表示它是非投射的（Toivonen 2003: 21–22）。注意 (24) 中限定动词位于 I。

#ex(24)[
  #ctreebox(above: 0.25em, below: 0.25em, ctree((
    [IP],
    ([NP], [vi]),
    ([I′],
      ([I], [släppte]),
      ([VP],
        ([V], ([P̂], [ut])),
        ([NP], [hunden])
      )
    )
  )))
]

上文已提到，其他斯堪的纳维亚语在小品词位置上有所不同。Toivonen 提出，丹麦语与瑞典语的差异在于，像‘出去’这样的词在丹麦语中具有不同的地位。它们是投射 PP 的介词，而 PP 通常跟在宾语之后。

在 Toivonen 的提议中，挪威语和冰岛语会更难解释，因为它们允许小品词位于宾语之前或之后。挪威语的情况在 Dyvik et al. (2019) 中得到了分析。他们把小品词视为一个 c-结构范畴，小品词可以位于宾语之前或之后。小品词动词的词汇条目把动词和小品词表示为一个 pred。例如，小品词动词 skrive opp ‘写下’具有 pred (25)。

#ex(25)[pred ‘skrive\*opp〈(↑ SUBJ) (↑ OBJ)〉’]

相关小品词的出现由小品词动词词汇条目中的一项要求来保证。一个约束等式（constraining equation）要求由相关小品词贡献的某个特征。这个等式与小品词在 c-结构中的位置无关。

#subsec[名词短语的结构]

现代斯堪的纳维亚语的名词短语具有固定的语序。古诺尔斯语则非常不同，名词短语中的语序是自由的。

Börjars et al. (2016) 研究了名词短语从古诺尔斯语到现代法罗语的发展。他们论证说，古诺尔斯语的名词短语是一个非构型 NP。语序没有句法约束，但第一位在信息结构上享有特权。短语的其余部分具有扁平结构。他们给出了示意性的 c-结构树 (26)（Börjars et al. 2016: e17）。

#ex(26)[
  #ctreebox(above: 0.25em, below: 0.25em, ctree(spread: 1.35, (
    [NP],
    [XP],
    ([NOM], [Dem], [N], [AP], [NP[GEN]])
  )))
]

在现代法罗语中——如同其他现代斯堪的纳维亚语一样——语序不再自由。有指名词短语的第一位包含一个标记其为 ±DEFINITE 的成分，例如不定冠词或定冠词、指示词，或者带有粘着定指标记的名词。

Börjars et al. (2016) 论证说，古诺尔斯语与现代法罗语之间发生的变化是发展出了范畴 D，它作为 DP 的中心语。现代法罗语 ein ungur maður ‘一个年轻人’的 c-结构树于是如 (27) 所示（Börjars et al. 2016: e25）。

#ex(27)[
  #ctreebox(above: 0.25em, below: 0.25em, ctree(spread: 1.25, (
    [DP],
    ([D′],
      ([D], [ein]),
      ([NP],
        ([AP], [ungur]),
        ([N′], ([N], [maður]))
      )
    )
  )))
]

这是从非构型名词短语向构型名词短语的变化。

#subsec[非投射的领属代词]

标准瑞典语和丹麦语在名词短语中只有一个领属代词位置，位于名词和 AP（如果有的话）之前。在其他斯堪的纳维亚变体中，领属代词还可以紧跟在名词之后。例如 (28)–(29)。

#ex(28)[
  #text(size: 9.2pt)[挪威语]\
  #gl(([min], [my]), ([ny-e], [new-DEF]), ([bil], [car]))  ‘我的新车’
]

#ex(29)[
  #text(size: 9.2pt)[挪威语]\
  #gl(([den], [the]), ([ny-e], [new-DEF]), ([bil-en], [car-DEF]), ([min], [my]))  ‘我的新车’
]

Lødrup (2011) 对挪威语中名词后领属代词给出了一种词汇主义分析，其要点是它们是非投射的弱代词。它们在句法上附接到 N，可比于 Sells 分析中附接到 I 的弱宾语代词（见第 2.2 节）。领属代词之前的名词总是具有定指形式。该名词要么位于 N 之下，如 (29)，要么位于更高的中心语位置 D，如 (30)（遵循 Hankamer & Mikkelsen 2002）。

#ex(30)[
  #text(size: 9.2pt)[挪威语]\
  #gl(([bil-en], [car-DEF]), ([min], [my]))  ‘我的车’
]

(29) 和 (30) 的 c-结构树分别如 (31) 和 (32) 所示。

#ex(31)[
  #ctreebox(above: 0.25em, below: 0.25em, ctree(spread: 1.25, (
    [DP],
    ([D], [den]),
    ([NP],
      ([AP], [nye]),
      ([NP],
        ([N],
          ([N], [bilen]),
          ([PronWeak], [min])
        )
      )
    )
  )))
]

#ex(32)[
  #ctreebox(above: 0.25em, below: 0.25em, ctree(spread: 1.2, (
    [DP],
    ([D], [bilen]),
    ([NP],
      ([N],
        ([PronWeak], [min])
      )
    )
  )))
]

#sec[f-结构现象]

#subsec[冰岛语中的斜格主语]

在一些语言中，形态格与句法功能之间的关系很复杂。冰岛语的情况一直是不同语法框架中令人感兴趣讨论的对象。尤其是许多动词带斜格（即非主格）主语这一事实，受到了大量关注。一些例子如 (33)–(36)。

#ex(33)[
  #text(size: 9.2pt)[冰岛语（Andrews 1982: 461）]\
  #gl(([Bát-inn], [boat-DEF.ACC]), ([rak], [drifted]), ([á], [to]), ([land.], [land.ACC]))  ‘船漂到了岸边。’
]

#ex(34)[
  #text(size: 9.2pt)[冰岛语（Andrews 1982: 461）]\
  #gl(([Dreng-ina], [boys-DEF.ACC]), ([vantar], [lack]), ([mat.], [food.ACC]))  ‘男孩们缺食物。’
]

#ex(35)[
  #text(size: 9.2pt)[冰岛语（Andrews 1982: 462）]\
  #gl(([Barn-inu], [child-DEF.DAT]), ([batnaði], [recovered.from]), ([veik-in.], [disease-DEF.NOM]))  ‘孩子从疾病中康复了。’
]

#ex(36)[
  #text(size: 9.2pt)[冰岛语（Zaenen et al. 1985: 100）]\
  #gl(([Henni], [she.DAT]), ([hefur], [has]), ([alltaf], [always]), ([þótt], [thought]), ([Ólaf-ur], [Ólaf-NOM]), ([leiðinleg-ur.], [boring-NOM]))  ‘她一直觉得奥拉夫很无聊。’
]

带斜格主语的动词都是非施事的。动词意义与主语格之间有某些关联倾向，但斜格主语这一选项必须被视为特异性的（idiosyncratic）。关于斜格主语的重要基础工作在 LFG 框架内完成。该现象最早的提及是在 Andrews (1976)；后来 Andrews (1982) 提出了 LFG 分析。他的提议是以类似于处理词汇上选择的介词的方式来处理斜格主语。它们的 f-结构中有一个额外的“层”，即例如与格主语是属性 dat 的值，而这个 f-结构又是 subj 的值。下面是 Andrews (1982: 472) 为例 (35) 给出的简化 f-结构。

#ex(37)[
  #align(center)[
    #fs(
      ("pred", "‘batna〈subj dat,obj〉’"),
      ("subj", fs(("dat", fs(("pred", "‘barn’"), ("case", "dat"), ("def", "+"))))),
      ("obj", fs(("pred", "‘veik’"), ("def", "+")))
    )
  ]
]

这种分析的一个论据是，斜格主语不像主格主语那样触发一致。常规一致被额外的层阻断。在没有主格论元的句子中，如上文 (33)–(34)，动词使用默认的第三人称单数形式。在有主格宾语的句子中，宾语可以与动词一致。例 (38) 是一个例子，其中斜格主语为单数，而触发一致的主格宾语为复数。

#ex(38)[
  #text(size: 9.2pt)[冰岛语（Thráinsson 2007: 156）]\
  #gl(([Mér], [me.DAT]), ([hafa], [have.PL]), ([alltaf], [always]), ([leiðst], [bored]), ([þessir], [these]), ([kjölturakk-ar.], [poodle-NOM.PL]))  ‘我一直觉得这些贵宾犬很无聊。’
]

另一篇关于非主格主语的经典文章是 Zaenen et al. (1985)，他们讨论了被动句中的格保留。考虑 (39)–(40)。

#ex(39)[
  #text(size: 9.2pt)[冰岛语（Zaenen et al. 1985: 96）]\
  #gl(([Ég], [I]), ([hjálpaði], [helped]), ([honum.], [him.DAT]))  ‘我帮了他。’
]

#ex(40)[
  #text(size: 9.2pt)[冰岛语（Zaenen et al. 1985: 98）]\
  #gl(([Honum], [him.DAT]), ([var], [was]), ([hjálpað.], [helped]))  ‘他得到了帮助。’
]

Zaenen et al. (1985) 展示了各种主语性（subjecthood）的句法标准如何为 (40) 这类被动句中的非主格主语提供证据。他们还把冰岛语与德语作了比较。德语有表面上相似的句子，但 Zaenen et al. (1985) 表明，其中所讨论的非主格论元并不显示主语性质。

Zaenen et al. (1985) 假设特异性格在 a-结构层面上指派给论元。这一假设的一个重要理由是，特异性格保留不变，独立于实现该论元位置的句法功能。它不受被动或提升等配价交替的影响，如 (40) 所示。

冰岛语斜格主语的历时演变在 Schätzle et al. (2015) 和 Booth et al. (2017) 中讨论。

#subsec[冰岛语中的控制与补足语化]

自 Bresnan (1982a) 以来，控制与补足语化（control and complementation）一直是 LFG 中的重要研究课题。这些课题在某些方面相互交织。LFG 区分两种主要的控制类型。一种是对 PRO 主语（具有代词性 pred 的 f-结构主语）的照应控制（anaphoric control）。另一种是功能控制（functional control），其中从句主语与支配动词的主语或宾语结构共享。功能控制在几个方面受到限制。它限于具有 xcomp 功能的补足语和具有 xadj 功能的附加语。这意味着，如果一个不定式可以被证明具有 xcomp 或 xadj 之外的句法功能，那么控制就必须是照应控制。

Andrews (1982) 假设冰岛语中的限定 that-从句和 wh-从句具有名词短语的外部句法性质，实现主语和宾语等名词句法功能（遵循 Thráinsson 1979）。Andrews 论证说，带不定式标记 að 的不定式从句也是如此。这种分析对这类不定式从句的主语如何被控制作出了预测。由于它们是主语或宾语，所以必须是对 PRO 主语的照应控制。

一个有趣的问题是 PRO 主语可以具有什么格。如前文第 3.1 节所讨论，冰岛语动词可以带斜格主语。那么应当预期，当不定式动词要求时，PRO 可以是斜格。这一预期是正确的，从例 (41) 可以看出。

#ex(41)[
  #text(size: 9.2pt)[冰岛语（Andrews 1982: 474）]\
  #gl(([Ég], [I.NOM]), ([vonast], [hope]), ([til], [toward]), ([að], [to]), ([vanta], [lack]), ([ekki], [not]), ([ein-an], [alone-ACC]), ([í], [in]), ([tím-anum.], [class-DEF]))  ‘我希望不会是班里唯一缺席的人。’
]

主动词 vonast ‘希望’带常规主格主语，而不定式 vanta ‘缺少’要求宾格主语。在 (41) 中，PRO 的格可以从 einan ‘独自.ACC’的格看出来，后者是一个与主语一致的 xadj。如果 (41) 中的控制是功能控制，那么 vanta 的宾格主语就必须与 vonast ‘希望’的主格主语结构共享。然而这不可能，因为结构共享共享所有语法性质，而 CASE 的值会不相容。

#subsec[大陆斯堪的纳维亚语中的控制与补足语化]

补足语从句的功能和控制也曾在大陆斯堪的纳维亚语中讨论。Dalrymple & Lødrup (2000) 提出，限定补足语如果与名词宾语共享外部句法性质，就是宾语；如果不共享，就是 comp。（批评见 Alsina et al. 2005。）

冰岛语是一种限定补足语为宾语的语言（见第 3.2 节）。同时具有两类限定补足语的语言包括英语和瑞典语（Dalrymple & Lødrup 2000）。挪威语也显示这种区分，尽管宾语补足语是占主导的选项（Lødrup 2004）。例如，挪威语 bevise ‘证明’带一个与名词短语交替的补足语，并在被动中对应主语。于是其补足语被假定为宾语。另一方面，动词 anse ‘认为’带一个缺少这些性质的补足语，因此被假定为 comp。例 (42)–(45) 展示了这些差异。

#ex(42)[
  #text(size: 9.2pt)[挪威语（Lødrup 2004: 65）]\
  #gl(([Han], [he]), ([har], [has]), ([endelig], [finally]), ([bevist], [proved]), ([at], [that]), ([jord-en], [earth-DEF]), ([er], [is]), ([rund], [round]), ([／], [ ]), ([dette], [this]))  ‘他终于证明了地球是圆的／这一点。’
]

#ex(43)[
  #text(size: 9.2pt)[挪威语（Lødrup 2004: 65）]\
  #gl(([At], [that]), ([jord-en], [earth-DEF]), ([er], [is]), ([rund], [round]), ([er], [is]), ([endelig], [finally]), ([blitt], [become]), ([bevist.], [proved]))  ‘地球是圆的这一点终于得到了证明。’
]

#ex(44)[
  #text(size: 9.2pt)[挪威语]\
  #gl(([Komitee-en], [committee-DEF]), ([anser], [considers]), ([at], [that]), ([fordel-ene], [advantage-PL.DEF]), ([oppveier], [compensate]), ([ulemp-ene], [disadvantage-PL.DEF]), ([／], [ ]), ([\*dette], [\*this]))  ‘委员会认为优点弥补了缺点／\*这一点。’
]

#ex(45)[
  #text(size: 9.2pt)[挪威语]\
  #gl(([\*\[At], [\*that]), ([fordel-ene], [advantage-PL.DEF]), ([oppveier], [compensate]), ([ulemp-ene], [disadvantage-PL.DEF]), ([blir], [becomes]), ([ansett.], [considered]))  ‘\*[优点弥补了缺点]被认为。’
]

Lødrup (2004) 表明，挪威语中的不定式补足语也显示这种区分，宾语补足语同样是占主导的选项。例如，akseptere ‘接受’的不定式补足语与名词宾语交替，如 (46) 所示，并在被动中对应主语，如 (47) 所示。

#ex(46)[
  #text(size: 9.2pt)[挪威语（Lødrup 2004: 70，有修改）]\
  #gl(([De], [they]), ([har], [have]), ([akseptert], [accepted]), ([å], [to]), ([betale], [pay]), ([høyere], [higher]), ([skatt], [tax]), ([／], [ ]), ([dette], [this]))  ‘他们接受了缴纳更高的税／这一点。’
]

#ex(47)[
  #text(size: 9.2pt)[挪威语（Lødrup 2004: 71）]\
  #gl(([Å], [to]), ([betale], [pay]), ([høyere], [higher]), ([skatt], [tax]), ([er], [is]), ([blitt], [become]), ([akseptert.], [accepted]))  ‘缴纳更高的税得到了接受。’
]

与冰岛语一样（见第 3.2 节），宾语分析意味着不定式补足语具有 PRO 主语，而不是带结构共享的功能控制。在主动句 (46) 中，不定式主语的控制者是 akseptere ‘接受’的主语。而在被动句 (47) 中，不定式没有控制者。这种情况排除了功能控制，因为不定式主语没有什么可以与之结构共享。另一方面，PRO 可以在没有控制者的情况下存在，因此必须假定不定式具有 PRO 主语。Ørsnes (2006) 对丹麦语动词 forsøge ‘尝试’给出了相应分析。

#subsec[呈现句中的主语与宾语]

所有斯堪的纳维亚语都有一种可称为呈现构式（presentational construction）的结构，其中动词带一个虚主语和一个所谓的逻辑主语。例子如 (48) 和 (49)。

#ex(48)[
  #text(size: 9.2pt)[挪威语]\
  #gl(([Det], [EXPL]), ([kom], [came]), ([fire], [four]), ([studenter], [students]), ([på], [on]), ([forelesning-en], [class-DEF]), ([i], [in]), ([går.], [yesterday]))  ‘昨天有四名学生来上课。’
]

#ex(49)[
  #text(size: 9.2pt)[冰岛语（Thráinsson 2007: 310）]\
  #gl(([Það], [EXPL]), ([kom-u], [came-3PL]), ([fjór-ir], [four-NOM]), ([nemend-ur], [students-NOM.PL]), ([í], [in]), ([tím-ann], [class-DEF]), ([í], [in]), ([gær.], [yesterday]))  ‘昨天有四名学生来上课。’
]

呈现构式的语法性质在大陆斯堪的纳维亚语和冰岛语中相当不同，对其分析也有一些讨论。

对于冰岛语构式，似乎一致认为逻辑主语是语法主语。如第 2.5 节所述，冰岛语虚主语通常被假定不是主语。它们可以出现在第一位，但不能出现在限定动词之后的主语位置，如 (50) 所示。

#ex(50)[
  #text(size: 9.2pt)[冰岛语（Thráinsson 2007: 313）]\
  #gl(([Kom-u], [came-3PL]), ([(\*Það)], [(\*EXPL)]), ([fjór-ir], [four-NOM]), ([nemend-ur], [student-NOM.PL]), ([í], [in]), ([tím-ann], [class-DEF]), ([í], [in]), ([gær?], [yesterday]))  ‘昨天有四名学生来上课吗？’
]

然而，Sells (2005) 假设虚主语和逻辑主语都映射到 f-结构中的主语。虚主语没有 pred，也没有其他不能与逻辑主语的特征相统一的特征。它在 f-结构中唯一的体现于是就是一个诸如 [expl +] 的特征。

大陆斯堪的纳维亚语的呈现构式与冰岛语的相当不同。虚主语可以出现在 c-结构中的所有主语位置，包括限定动词之后的位置，如 (51) 所示。

#ex(51)[
  #text(size: 9.2pt)[挪威语]\
  #gl(([Kom], [came]), ([det], [EXPL]), ([fire], [four]), ([studenter], [students]), ([på], [on]), ([forelesning-en], [class-DEF]), ([i], [in]), ([går?], [yesterday]))  ‘昨天有四名学生来上课吗？’
]

逻辑主语与常规宾语具有相同的 c-结构位置。逻辑主语的语法地位已多次被讨论，无论在 LFG 内外。Lødrup (1999b, 2020) 遵循 Askedal (1982)、Platzack (1983) 等人，论证它是 f-结构中的宾语。这一观点受到 Börjars & Vincent (2005)、Zaenen et al. (2017) 以及 Hellan & Beermann (2020) 的批评。Börjars & Vincent (2005) 为瑞典语提出了与 Sells (2005) 为冰岛语所给分析相同类型的分析：虚主语和逻辑主语都对应于 f-结构中的主语。Zaenen et al. (2017) 对正确分析则更为中立。

对逻辑主语的主语分析和宾语分析都有论据。在大陆斯堪的纳维亚语中，呈现构式不能带一个句法上实现的宾语角色，如 (52) 所示。

#ex(52)[
  #text(size: 9.2pt)[挪威语]\
  #gl(([Det], [EXPL]), ([spiser], [eats]), ([mange], [many]), ([studenter], [students]), ([(\*pølser)], [(\*sausages)]), ([i], [in]), ([denne], [this]), ([kafe-en.], [cafeteria-DEF]))  ‘许多学生在这家食堂吃（香肠）。’
]

这为宾语分析提供了论据，该分析假设直接宾语功能（LFG 的 obj）由逻辑主语占据。另一方面，冰岛语允许及物动词，见上文例 (21)。

宾语分析的另一个论据来自主语到宾语提升。考虑 (53)。

#ex(53)[
  #text(size: 9.2pt)[瑞典语（Zaenen et al. 2017: 268）]\
  #gl(([Johan], [Johan]), ([anser], [considers]), ([det], [EXPL]), ([ha], [have]), ([varit], [been]), ([för], [too]), ([många], [many]), ([hästar], [horses]), ([på], [in]), ([kyrkogård-en.], [churchyard-DEF]))  ‘约翰认为墓地里有过太多的马。’
]

如 (53) 所示，主语到宾语提升使逻辑主语留在嵌入宾语位置。提升的是虚主语。这提供了一个论据，说明虚主语必须是‘已经有过’的 f-结构主语。

反身约束（reflexive binding）被用作逻辑主语是语法主语的论据。逻辑主语不仅允许，而且似乎要求指同形（co-referring proform）为反身形式。例 (54) 中，反身领属语 sin 可以接受，而非反身的 hans 不可以。

#ex(54)[
  #text(size: 9.2pt)[瑞典语（Börjars & Vincent 2005）]\
  #gl(([Det], [EXPL]), ([kom], [came]), ([en], [a]), ([man], [man]), ([med], [with]), ([sin / \*hans], [REFL.POSS / \*his]), ([fru.], [wife]))  ‘来了一个带着他（自己）妻子的男人。’
]

针对呈现句竞争性分析的各种论据在 Lødrup (2020) 中讨论，他得出结论：主语分析没有可接受的论据。

#subsec[助动词——动词还是功能中心语？]

助动词的分析经常被讨论，无论在 LFG 内外。在早期 LFG 中，它们被当作提升动词处理（Falk 1984）。在较新的 LFG 中，趋势是把它们视为没有 pred 的功能中心语。在这种分析下，它们只贡献语法特征（Butt et al. 2004, Frank & Zaenen 2002）。f-结构 (56) 和 (57) 展示了例 (55) 的两种不同分析，其中助动词表达将来时。

#ex(55)[
  #text(size: 9.2pt)[挪威语]\
  #gl(([Jeg], [I]), ([skal], [shall]), ([komme.], [come]))  ‘我会来。’
]

#ex(56)[
  #align(center)[
    #fs(
      ("pred", "‘skulle〈xcomp〉subj’"),
      ("subj", fs(("pred", "‘pro’"), ("pers", "1"), ("numb", "sg"), ("case", "nom"))),
      ("xcomp", fs(("pred", "‘komme〈subj〉’"), ("subj", " "), ("form", "infinitive"))),
      ("tense", "future")
    )
  ]
]

#ex(57)[
  #align(center)[
    #fs(
      ("pred", "‘komme〈subj〉’"),
      ("subj", fs(("pred", "‘pro’"), ("pers", "1"), ("numb", "sg"), ("case", "nom"))),
      ("tense", "future")
    )
  ]
]

助动词的分析引出了若干困难问题，而且并非所有传统上称为助动词的动词都应当得到相同的分析，这一点并不清楚（Falk 2008）。Dyvik (1999) 讨论了挪威语的情态动词，并批评了功能中心语分析。他的出发点是 f-结构作为语法表征层面的地位。他拒绝这样一种观点：语义可以为例如将来时的形态表达与迂说表达提供平行的 f-结构表征的论据。

如果接受功能中心语分析，那么有些现象必须以不同于传统 LFG 的方式加以解释。例如，助动词限制其从属动词的形式。当助动词选择一个 xcomp 时，它可以用等式 (↑ xcomp form) = infinitive 限制作为 xcomp 中心语的动词的形式。为了在功能中心语分析下解释这类现象，Butt et al. (2004) 提出了一个单独的形态投射，即 m-结构（另见 Frank & Zaenen 2002）。然而，Wedekind & Ørsnes (2003) 论证说，使用所谓的限制算子（restriction operator）可以得到更简单的描写。他们也在对 VP-话题化的解释中使用了限制算子（Wedekind & Ørsnes 2004）。

#subsec[斯堪的纳维亚语的“do-支持”]

斯堪的纳维亚语与英语不同，在疑问句和否定句中没有 do-支持。然而，有一种 do-支持用于三种语境：主动词 VP 被话题化时，如 (58)；被省略时，如 (59)；或者被代词化时，如 (60)。这些例子中的支持动词是（丹麦语）gøre ‘做’的现在时形式。

#ex(58)[
  #text(size: 9.2pt)[丹麦语（Ørsnes 2011: 410）]\
  #gl(([Venter], [waits]), ([gør], [does]), ([han], [he]), ([ikke.], [not]))  ‘他不等。’
]

#ex(59)[
  #text(size: 9.2pt)[丹麦语（Ørsnes 2011: 410）]\
  #gl(([Han], [he]), ([venter.], [waits]), ([Nej,], [no]), ([han], [he]), ([gør], [does]), ([ej.], [not]))  ‘他会等的。不，他不会。’
]

#ex(60)[
  #text(size: 9.2pt)[丹麦语（Ørsnes 2011: 410）]\
  #gl(([Han], [he]), ([venter.], [waits]), ([Nej,], [no]), ([det], [that]), ([gør], [does]), ([han], [he]), ([ikke.], [not]))  ‘他在等。不，他没有。’
]

VP 用代词 det ‘它／那’代词化（Lødrup 1994）。这一构式常对应于英语中的 VP 省略，而 VP 省略在斯堪的纳维亚语中是相当受限的选项。

Ørsnes (2011) 讨论了支持动词非限定形式的用法。当 VP 或 VP 照应词被话题化时，非限定支持动词是可选的。前一种情况的例子如 (61)。

#ex(61)[
  #text(size: 9.2pt)[丹麦语（Ørsnes 2011: 420）]\
  #gl(([Hørt], [listened]), ([efter], [particle]), ([har], [has]), ([han], [he]), ([aldrig], [never]), ([(gjort).], [(done)]))  ‘听好了！他从来没这么干过。’
]

Ørsnes (2011) 表明，丹麦语中的非限定支持动词在某些情况下与动词后的 VP 照应词连用时可以是强制性的，如 (62)（另见 Ørsnes 2013）。

#ex(62)[
  #text(size: 9.2pt)[丹麦语（Ørsnes 2011: 419）]\
  #gl(([Peter], [Peter]), ([plejer], [used]), ([aldrig], [never]), ([??/\*(at)], [??/\*(to)]), ([gøre)], [do)]), ([det.], [that]))  ‘彼得以前从不那样做。’
]

支持动词在 Lødrup (1990, 1994) 中被视为助动词。Ørsnes (2011) 反对助动词地位。与常规助动词的一个差异是，支持动词不能在其补足语位置带一个动词性补足语。另一个差异是，它不对补足语的形状施加限制。这可以从上文例 (58) 和 (61) 看出；被话题化的 VP 的中心语可以是不定式，也可以与支持动词形式相同（斯堪的纳维亚语内部有某些变异）。Ørsnes (2011) 把支持动词看作主动词——一个带宾语补足语的主语到主语提升动词。

#subsec[提升与控制的多样类型]

提升和控制一直是 LFG 中的重要研究课题。它们是相关现象，彼此之间的界线可能很细（参见例如 Lødrup 2008c）。本节将说明，与英语相比，斯堪的纳维亚语中的提升如何可能受到更多限制，并展示提升与控制的分析如何被应用于斯堪的纳维亚语的其他构式。注意，第 3.8 节对被动式的讨论也涵盖两种得到提升分析的构式：伪被动和复合被动。

#subsubsec[带 believe 类动词的宾语提升]

传统上假定挪威语没有 believe 类动词的宾语提升（有时称为 ECM 构式）。Lødrup (2008b) 表明，即使像 (63) 这样的句子是可能的，像 (64) 这样的句子却不行。

#ex(63)[
  #text(size: 9.2pt)[挪威语]\
  #gl(([Dette], [this]), ([antar], [assume]), ([jeg], [I]), ([å], [to]), ([være], [be]), ([en], [a]), ([menneskelig], [human]), ([forsvarsmekanisme.], [defense.mechanism]))  ‘我认为这是一种人类防御机制。’
]

#ex(64)[
  #text(size: 9.2pt)[挪威语]\
  #gl(([\*Jeg], [\*I]), ([antar], [assume]), ([dette], [this]), ([å], [to]), ([være], [be]), ([en], [a]), ([menneskelig], [human]), ([forsvarsmekanisme.], [defense.mechanism]))  ‘\*我认为这是一种人类防御机制。’[原意]
]

(63) 与 (64) 之间的相关差异在于，提升宾语在 (64) 中位于常规宾语位置，而在 (63) 中位于 SpecCP。挪威语要求提升宾语处于话题或焦点位置。这一限制在 Postal (1974) 中被称为派生宾语限制（Derived Object Constraint；另见 Kayne 1981）。在 Lødrup (2008b) 中，相关动词在词典中带有一个约束，规定提升宾语实现为话语功能。

丹麦语和瑞典语在 believe 类动词的宾语提升方面并不完全像挪威语。在丹麦语中，这似乎相当边缘（Brandt 1995: 26）。另一方面，在瑞典语中，这种提升似乎限制较少，至少在书面语中如此（Teleman et al. 1999: 576–78）。

带 believe 类动词的被动提升句，如 (65)，不受派生宾语限制的影响。

#ex(65)[
  #text(size: 9.2pt)[瑞典语（Ramhöj 2016: 583）]\
  #gl(([Hon], [she]), ([säg-s], [says-PASS]), ([vara], [be]), ([en], [a]), ([utpräglad], [specialized]), ([målskytt.], [goal-scorer]))  ‘据说她是一名出色的射手。’
]

然而，这些被动句也引发了一些问题。

首先，被动式的实现存在限制。大陆斯堪的纳维亚语有两种实现被动的方式——使用后缀，或使用助动词加分词。带 believe 类动词的被动提升句不同于其他被动式，它们不愿采用迂说被动，试比较 (66)。

#ex(66)[
  #text(size: 9.2pt)[瑞典语（Ramhöj 2016: 583）]\
  #gl(([\*Hon], [\*she]), ([blir], [becomes]), ([sagd], [said]), ([vara], [be]), ([en], [a]), ([utpräglad], [specialized]), ([målskytt.], [goal-scorer]))  ‘\*据说她是一名出色的射手。’
]

其次，有些带 believe 类动词的被动提升句没有对应的主动句，其意义在于不存在一个以被动主语为宾语的、可接受的等价主动句。(65) 就是一个例子。这些性质可以被认为表明，相关句子不应当被看作带 believe 类动词的提升句的被动形式。然而，Ramhöj (2016) 论证说它们应当如此。

#subsubsec[复制提升]

Asudeh & Toivonen (2012) 讨论了瑞典语和英语中所谓的复制提升（copy raising）。例如 (67)。

#ex(67)[
  #text(size: 9.2pt)[瑞典语（Asudeh & Toivonen 2012: 323）]\
  #gl(([Tina], [Tina]), ([verkar], [seems]), ([som], [as]), ([om], [if]), ([hon], [she]), ([har], [has]), ([hittat], [found]), ([choklad-en.], [chocolate-DEF]))  ‘蒂娜似乎找到了巧克力。’
]

复制提升不同于常规的主语到主语提升，因为有一个限定补足语从句，其中含有一个表示提升主语的代词形式。在 Asudeh & Toivonen (2012) 的分析中，som om ‘好像’补足语是一个 xcomp，其主语被提升。这个提升主语以照应方式约束补足语中的复制代词。

#subsubsec[作为控制的伪并列]

传统和现代斯堪的纳维亚语语法中一个受欢迎的话题是所谓的伪并列（pseudocoordination；参见例如 Lødrup 2019a 及其中的参考文献）。例如 (68)。

#ex(68)[
  #text(size: 9.2pt)[挪威语]\
  #gl(([Da], [then]), ([satt], [sat]), ([han], [he]), ([og], [and]), ([arbeidet.], [worked]))  ‘当时他坐着工作。’
]

伪并列包含两个具有相同屈折形式的动词，中间由连词 og ‘和’连接。第一个动词常为姿态动词，如 (68)，但其他类型的一些动词也可以。伪并列具有一些区别于两个动词或动词短语并列的语法性质（Lødrup 2019a）。两个重要性质如下：

两个动词不能一起出现在如 (69) 这样的句子的 V2 位置。

#ex(69)[
  #text(size: 9.2pt)[挪威语]\
  #gl(([\*Da], [\*then]), ([satt], [sat]), ([og], [and]), ([arbeidet], [worked]), ([han.], [he]))  ‘\*当时他坐着工作。’[原意]
]

伪并列中的第一个动词允许呈现构式而不涉及第二个动词，比较 (70)。

#ex(70)[
  #text(size: 9.2pt)[挪威语（Lødrup 2019a: 92）]\
  #gl(([Nå], [now]), ([sitter], [sits]), ([det], [EXPL]), ([en], [a]), ([mann], [man]), ([her], [here]), ([og], [and]), ([skriver], [writes]), ([om], [about]), ([en], [a]), ([ny], [new]), ([type], [type]), ([maskin.], [machine]))  ‘现在有一个男人坐在这里，写一种新型机器。’
]

Lødrup (2002) 讨论了伪并列的分析，论证大多数伪并列是以第二个动词为中心语的补足语构式，并带有对该补足语的功能控制。在 Lødrup (2017) 中，这一分析被修正为使用照应控制而非功能控制。当第二个动词作为动词补足语的中心语时，上文 (69) 和 (70) 所示的性质便随之成立。在真正的并列中，两个动词可以出现在 V2 位置；但在伪并列中，第一个动词不能“带着”第二个动词，因为第二个动词是其补足语的中心语。在 (70) 中，宾语 en mann ‘一个男人’可以被理解为第二个动词的主语，因为它是其 PRO 主语的控制者#fn[细心的读者会注意到，作者在这里对呈现构式的分析讨论表明了立场，把控制者称为宾语（见第 3.4 节）。]。在真正的并列中，仅涉及第一个动词的呈现构式则不可能。原因是前面的宾语不能被理解为第二个并列 VP 的主语——只有前面的主语才可以。

#subsubsec[介词 med ‘和’作为控制谓词]

介词 med ‘和’（以及在一定程度上 uten ‘没有’）具有有趣的控制性质。Lødrup (1999a) 表明，必须假定它在一种用法中选择一个主语。他的论据基于例 (71)，该例要求 med 的补足语中有一个主语来约束反身代词。

#ex(71)[
  #text(size: 9.2pt)[挪威语（Lødrup 1999a: 376）]\
  #gl(([En], [a]), ([dame], [lady]), ([med], [with]), ([en], [a]), ([hund], [dog]), ([foran], [in.front.of]), ([seg], [REFL]), ([kom], [came]), ([løpende.], [running]))  ‘一位带着一只狗（在身前）的女士跑来了。’
]

(71) 中的介词 med ‘和’带一个主语、一个非题元宾语和一个 xcomp。Haug (2009) 论证说，即使没有 xcomp，med 也可以带主语。其论据同样基于约束。Haug 给出例 (72)，其中宾语‘汽车’必须被理解为介词宾语‘油箱’的领有者。

#ex(72)[
  #text(size: 9.2pt)[挪威语（Haug 2009: 343）]\
  #gl(([Han], [he]), ([leverte], [returned]), ([bil-en], [car-DEF]), ([med], [with]), ([full], [full]), ([tank.], [tank]))  ‘他归还了油箱满的汽车。’
]

在挪威语中，这类空领有者通常像简单反身代词一样受约束（Lødrup 1999a, 2010，另见第 3.11 节）。这意味着它不能被宾语约束（Lødrup 2010: 95），因此必须假定 med 带一个主语。

med 的主语总是一个照应性约束的 PRO。控制者常常是主句动词的论元，但其他控制者也是可能的——甚至可以是动词名词所隐含的参与者，如例 (73)。

#ex(73)[
  #text(size: 9.2pt)[挪威语（Haug 2009: 340）]\
  #gl(([Fødsel-en], [birth-DEF]), ([foregår], [takes.place]), ([med], [with]), ([ski], [skis]), ([på], [on]), ([bein-a.], [legs-DEF]))  ‘分娩过程（母亲或婴儿）穿着滑雪板进行。’
]

Haug (2009) 使用 Glue 语义学对 med 给出了语义解释。

#subsubsec[“向后”领属者提升]

Lødrup (2009b, 2018) 讨论了挪威语中如 (74) 这样的句子，其中含有一个身体部位名词和一个带介词 på ‘在……上’的领属者。这一构式对应于与格外领属者构式（dative external possessor construction），后者见于法语和德语等语言，比较 (75)。

#ex(74)[
  #text(size: 9.2pt)[挪威语]\
  #gl(([Jeg], [I]), ([brekker], [break]), ([arm-en], [arm-DEF]), ([på], [on]), ([ham.], [him]))  ‘我打断了他的胳膊。’
]

#ex(75)[
  #text(size: 9.2pt)[法语]\
  #gl(([Je], [I]), ([lui], [him.DAT]), ([casse], [break]), ([le], [the]), ([bras.], [arm]))  ‘我打断了他的胳膊。’
]

在法语和德语的与格外领属者构式中，外领属者被理解为受动词动作的影响。然而，外领属者并不包含在动词的基本配价中。这意味着与格外领属者实现一个必须由词汇规则添加的“额外”题元角色。

与格外领属者构式常被视为领属者提升——与格 obj#sub[θ] 与身体部位名词短语中的领属者功能结构共享。或者，领属者与身体部位名词之间的关系也可以被视为约束，参见例如 Deal (2017)。

古诺尔斯语有与格外领属者构式。在现代挪威语中没有与格，领属者以 PP 表达。这一构式与与格外领属者构式相当相似，但有一个重要差异：由于重新分析，PP 可以成为身体部位名词短语的一部分（Lødrup 2009b, 2018）。例 (74) 可以把‘在他身上的胳膊’作为一个或两个成分。

当 PP 被视为 obj#sub[θ] 时，两个成分的构式可以按与格外领属者构式相同的方式分析。单成分构式则更具挑战性。Lødrup (2018) 提出，名词短语内部的领属者应当被视为所谓的显著内部领属者（prominent internal possessor；参见例如 Ritchie 2017）。该领属者与动词的 obj#sub[θ] 功能结构共享。这可以被视为一种“向后”领属者提升。它可以与共享主语在较低主语位置实现的提升和控制情形相比（Polinsky & Potsdam 2006），示意性地如 (76)。

#ex(76)[tried [John to leave]]

主动词上的结构共享等式同时解释向前提升和向后提升。例 (74) 中动词的词汇条目如 (77)。

#ex(77)[
  ‘break 〈(↑ subj) (↑ obj#sub[affected]) (↑ obj)〉’\
  (↑ obj#sub[affected]) = (↑ gf poss)，其中 gf 是局部功能
]

#subsubsec[非作格动词的领属者提升]

许多语言中及物动词和非宾格动词都可以发现另一种带身体部位名词的领属者提升。例如 (78)。

#ex(78)[
  #text(size: 9.2pt)[挪威语（Lødrup 2019b: 562）]\
  #gl(([Hun], [she]), ([vasket], [washed]), ([baby-en], [baby-DEF]), ([i], [in]), ([ansikt-et.], [face-DEF]))  ‘她洗了婴儿的脸。’
]

领属者从介词宾语提升，并在及物动词中实现为 obj，或在非宾格动词中实现为主语。这种领属者提升也可以被视为结构共享——obj 与介词宾语中的领属者功能结构共享。（如第 3.7.5 节所述，外领属者与身体部位名词之间的关系也可以被视为约束。参见例如 Deal 2017。）

Lødrup (2009c, 2019b) 表明，在挪威语中，表面上与 (78) 相似的句子也出现在非作格动词上。例如 (79)。

#ex(79)[
  #text(size: 9.2pt)[挪威语（Lødrup 2019b: 563）]\
  #gl(([Hun], [she]), ([spyttet], [spat]), ([ham], [him]), ([i], [in]), ([ansikt-et.], [face-DEF]))  ‘她往他脸上吐口水。’
]

这一选项完全能产。唯一的限制对及物动词和非作格动词相同：它们必须表示某种形式的身体接触。

Lødrup (2019b) 把非作格动词的提升论元视为题元宾语。它实现与上文 (74) 这类句子中带 på ‘在……上’的 PP 相同的角色。例 (79) 也可以替换使用这个 PP，比较 (80)。

#ex(80)[
  #text(size: 9.2pt)[挪威语（Lødrup 2019b: 563）]\
  #gl(([Hun], [she]), ([spyttet], [spat]), ([i], [in]), ([ansikt-et], [face-DEF]), ([på], [on]), ([ham.], [him]))  ‘她往他脸上吐口水。’
]

然而，在 (79) 这类句子中，提升论元显示的是 obj 的句法性质，而不是 obj#sub[θ] 的性质（Lødrup 2019b）。于是我们看到，在非作格动词中，受影响角色既可以实现为 obj#sub[θ] PP，也可以实现为 obj DP/NP。obj 选项来自词汇映射理论（Lexical Mapping Theory）指派给论元的句法特征。受影响角色通常会被词汇映射理论视为次要的类受事角色。于是它获得句法特征 [+o]，并实现为 obj#sub[θ]。然而，对于非作格动词，受影响角色也可以被视为常规的类受事角色。于是它获得句法特征 [−r]，并实现为直接宾语。这一选项在非宾格动词或及物动词中不存在。原因是它们的主语是 [−r]，而一个动词在挪威语中只能带一个 [−r] 论元，如同在许多其他语言中一样（Bresnan & Moshi 1990）。

#subsec[被动式的多样类型]

被动式一直是词汇主义框架中受欢迎的话题。斯堪的纳维亚语拥有丰富而有趣的被动式变体。大陆斯堪的纳维亚语有两种实现被动的方式：带助动词和分词的迂说被动，或带后缀的形态被动（参见例如 Engdahl 2006）。冰岛语只有迂说被动（Thráinsson 2007: 10–11）。带斜格主语的冰岛语被动式已在第 3.1 节提及。

#subsubsec[双及物动词的不同被动式]

挪威语、瑞典语以及程度较轻的丹麦语允许双及物动词的两个内部论元都实现为被动主语，如 (81)–(83) 所示。

#ex(81)[
  #text(size: 9.2pt)[挪威语]\
  #gl(([De], [they]), ([overrakte], [presented]), ([ham], [him]), ([medalj-en.], [medal-DEF]))  ‘他们把奖章授予了他。’
]

#ex(82)[
  #text(size: 9.2pt)[挪威语]\
  #gl(([Han], [he]), ([ble], [became]), ([overrakt], [presented]), ([medalj-en.], [medal-DEF]))  ‘他获颁了奖章。’
]

#ex(83)[
  #text(size: 9.2pt)[挪威语]\
  #gl(([Medalj-en], [medal-DEF]), ([ble], [became]), ([overrakt], [presented]), ([ham.], [him]))  ‘奖章被授予了他。’
]

这些数据给被动式中论元映射的理论带来了问题。一般假定只有一个内部论元能对应于被动主语。词汇映射理论假设只有一个内部论元可以被分类为无限制功能，从而实现为被动主语。Bresnan & Moshi (1990) 表明，一些班图语是“对称”的，即任一宾语角色都可以对应于被动主语。Lødrup (1995) 论证说，他们的分析不能转移到大陆斯堪的纳维亚语，因为双及物动词的宾语在被动之外并不对称。然而，他并未给出问题的解决方案。

在双及物动词的被动化方面，冰岛语与挪威语和瑞典语既有相似也有不同（Zaenen et al. 1985）。核心的双及物动词组是那些带一个与格宾语和一个宾格宾语的动词，如 gefa ‘给’。它们允许两个内部论元都实现为被动主语，如 (84) 和 (85) 所示。当与格实现为主语时，如 (84)，宾语获得主格，并可触发动词上的一致（比较上文例 (38)）。

#ex(84)[
  #text(size: 9.2pt)[冰岛语（Zaenen et al. 1985: 460）]\
  #gl(([Konung-inum], [king-DEF.DAT]), ([voru], [were]), ([gef-nar], [given-PL]), ([ambátt-ir.], [female.slave-NOM.PL]))  ‘国王得到了女奴。’
]

#ex(85)[
  #text(size: 9.2pt)[冰岛语（Zaenen et al. 1985: 460）]\
  #gl(([Ambátt-in], [female.slave-DEF.NOM.SG]), ([var], [was]), ([gef-in], [given.SG]), ([konung-inum.], [king-DEF.DAT]))  ‘女奴被授予了国王。’
]

Zaenen et al. (1985) 论证说，这些动词的两个内部宾语都可以是宾语或第二宾语［即 obj 或 obj#sub[θ]］。成为宾语的选项使它们能够通过（当时通行的）被动词汇规则变成主语，该规则在动词词汇条目的角色与功能连接中把 obj 替换为 subj。

具有其他格框架的双及物动词只允许线性上第一个内部论元实现为主语。

#subsubsec[伪被动]

大陆斯堪的纳维亚语都有伪被动（pseudopassive），即主语对应于主动句中介词宾语的被动式；Engdahl & Laanemets (2015) 表明，相反的主张并不正确。例如 (86)。

#ex(86)[
  #text(size: 9.2pt)[挪威语]\
  #gl(([Skildringer], [depictions]), ([av], [of]), ([norsk], [Norwegian]), ([natur], [nature]), ([se-es], [see-PASS]), ([ofte], [often]), ([ned], [down]), ([på.], [on]))  ‘人们常常看不起对挪威自然的描绘。’
]

Bresnan (1982c) 指出，伪被动给被动的词汇处理带来了潜在问题。她提出一条规则，把动词和介词并入一个复合动词（Bresnan 1982c: 50–59）。这一分析解释了英语伪被动中动词和介词表现得像一个单位这一事实。介词必须与动词相邻，并且可以成为派生分词形容词的一部分。例子如 (87)–(88)。

#ex(87)[
  #text(size: 9.2pt)[英语（Bresnan 1982c: 54）]\
  \*Everything was paid twice for.\
  ‘\*一切都被付了两次钱。’
]

#ex(88)[
  #text(size: 9.2pt)[英语（Bresnan 1982c: 53）]\
  Each unpaid for item will be returned.\
  ‘每件未付款的物品都将被退回。’
]

斯堪的纳维亚语的伪被动不同于英语的伪被动。如 (86) 所示，介词不必与动词相邻，也不存在介词跟在动词之后的派生形容词。因此，斯堪的纳维亚语语法学家对介词并入一直持怀疑态度（参见例如 Christensen 1986）#fn[这些论据排除了把动词和介词视为一个词汇项的分析。然而，考虑到 LFG 后来的发展，可以设想另一种使动词和介词成为一个单位的分析。它们可以像由两个动词构成的复合谓语一样，在 f-结构中成为一个 pred（见下文例 (90) 后的讨论）。]。Lødrup (1991) 提出了主语提升分析，其中主语与介词宾语结构共享（另见 Alsina 2009）。

#subsubsec[复合被动]

所谓的复合被动（complex passive）的例子如 (89)。

#ex(89)[
  #text(size: 9.2pt)[丹麦语（Ørsnes 2006）]\
  #gl(([Bil-en], [car-DEF]), ([bed-es], [ask-PASS]), ([flyttet.], [moved]))  ‘请把您的车移走。’
]

这一构式有一个被动动词，后面跟着一个被动或非宾格分词。其有趣性质之一是，不存在直接对应的主动句。无法把客体论元 bilen ‘汽车.DEF’实现为主动动词 bede ‘请’的宾语。

复合被动在丹麦语和挪威语中只可能有少数几个第一个动词。它在瑞典语中更为边缘。Ørsnes (2006) 给出了一个 LFG 解释，其中复合被动是主语到主语提升构式。

#subsubsec[长被动]

另一种涉及两个动词的被动类型如 (90)。

#ex(90)[
  #text(size: 9.2pt)[挪威语]\
  #gl(([Dette], [this]), ([forsøk-es], [try-PASS]), ([å], [to]), ([gjør-e(-s).], [do-INF(-PASS)]))  ‘人们试图做这件事。’
]

这一构式见于挪威语、瑞典语和丹麦语，尽管说话者的直觉有所差异。第二个动词为被动形式时听起来最好（Lødrup 2014）。(90) 的主语实现第二个动词的内部论元。这是由两个动词构成的复合谓语的被动形式（Butt 1995, Alsina 1996, Sells 2004, Andrews 2023 [本卷]），即所谓的长被动（long passive；Lødrup 2014）。

复合谓语分析有独立的证据。带长被动的动词在主动式中也允许动词特征一致，即第二个动词采用前一个动词的形式，而不是预期的不定式。动词特征一致是复合谓语现象，原因在 Niño (1997) 和 Sells (2004) 中讨论。大陆斯堪的纳维亚语（在不同程度上）可以在祈使句和分词中出现这种一致，如 (91)–(92)（Havnelid 2015, Aagaard 2016）。

#ex(91)[
  #text(size: 9.2pt)[挪威语]\
  #gl(([Forsøk], [try.IMP]), ([å], [to]), ([gjør], [do.IMP]), ([ditt], [your]), ([beste.], [best]))  ‘试着尽你所能。’
]

#ex(92)[
  #text(size: 9.2pt)[挪威语]\
  #gl(([Hadde], [had]), ([forsøk-t], [try-PTCP]), ([å], [to]), ([gjor-t], [do-PTCP]), ([samtal-en], [conversation-DEF]), ([kort.], [short]))  ‘（我）本来会试着让谈话简短些。’
]

#subsubsec[新被动／非人称构式]

冰岛语有一种构式，被称为新被动构式（new passive construction）或新非人称构式（new impersonal construction；参见 Maling & Sigurjónsdóttir 2002）。例如 (93)。

#ex(93)[
  #text(size: 9.2pt)[冰岛语（Kibort & Maling 2015）]\
  #gl(([Loks], [finally]), ([var], [was]), ([fund-ið], [found-N.SG]), ([stelp-una], [girl.(F)-DEF.ACC]), ([eftir], [after]), ([mikla], [great]), ([leit.], [search]))  ‘他们经过长时间寻找终于找到了那个女孩。’
]

这一构式似乎具有被动形态。没有实现的主语。（第一位可以有虚主语，但通常不被视为主语，见第 2.5 节。）外部角色不能实现为主语，内部角色也没有“提升为主语”。

这一构式的分析已多次被讨论，但唯一的 LFG 讨论是在 Kibort & Maling (2015) 中。一些作者把它视为真正的被动（例如 Eythórsson 2008）。Maling 及其合作者论证说，尽管它有被动形态，该构式并不是被动。他们把它看作非人称主动构式，可比于爱尔兰语的自主形式（autonomous form）和波兰语的 -no/to 构式。这意味着动词形态引入一个具有未指定、通常为人类解释的 PRO 主语。据论证，这个 PRO 在句法上像其他主语一样运作。例如，它可以控制主语导向的附加语，如 (94) 所示。

#ex(94)[
  #text(size: 9.2pt)[冰岛语（Maling & Sigurjónsdóttir 2002: 125）]\
  #gl(([Það], [EXPL]), ([var], [was]), ([kom-ið], [come-N.SG]), ([skellihlæjandi], [laughing.out.loud]), ([í], [into]), ([tím-ann.], [class-DEF]))  ‘人们大笑着走进教室。’
]

#subsec[有向运动——规则还是构式]

Toivonen (2002) 和 Asudeh et al. (2013) 讨论了瑞典语的有向运动构式（directed motion construction），其中动词带一个反身代词和一个方向 PP。例如 (95)。

#ex(95)[
  #text(size: 9.2pt)[瑞典语（Asudeh et al. 2013: 13）]\
  #gl(([Sarah], [Sarah]), ([armbågade], [elbowed]), ([sig], [REFL]), ([genom], [through]), ([mängd-en.], [crowd-DEF]))  ‘萨拉用胳膊肘挤过人群。’
]

Toivonen (2002) 讨论了这类句子应当用构式还是用词汇规则来描写。使用构式的一个论据是“很难把它的意义固定在它的任何一个单独部分上”（Toivonen 2002: 342）。相关句子表示穿越，但动词不必是运动动词。没有专门与构式唯一关联的词或语素。

Asudeh et al. (2013) 进一步讨论了这一构式及类似表达。他们指出，假设一个有向运动构式会违反词汇完整性原则（Lexical Integrity Principle）：

#block(width: 90%, above: 0.5em, below: 0.6em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.75em)
  #pad(left: 1.2em)[#text(size: 9.4pt, fill: luma(40))[“‘形态完整的词是 c-结构树的叶节点，每个叶节点对应且仅对应一个 c-结构节点。’（Bresnan et al. 2016: 92）”]]
]

这一原则意味着，比词更小或更大的单位都不能插入 c-结构。Asudeh et al. (2013) 提出模板（templates），以分离出可由词或构式特定短语结构规则调用的语法信息。这使得捕捉构式效应成为可能，而不必放弃词汇完整性原则。

#subsec[定指性与代词]

#subsubsec[双重定指]

所谓的双重定指（double definiteness）见于挪威语、瑞典语和法罗语，但不见于丹麦语和冰岛语。例子如 (96)–(97)。

#ex(96)[
  #text(size: 9.2pt)[挪威语]\
  #gl(([denne], [this]), ([hest-en], [horse-DEF]), ([／], [ ]), ([??hest], [??horse]))  ‘这匹马’
]

#ex(97)[
  #text(size: 9.2pt)[挪威语]\
  #gl(([den], [the]), ([hvit-e], [white-DEF]), ([hest-en], [horse-DEF]), ([／], [ ]), ([??hest], [??horse]))  ‘那匹白马’
]

双重定指意味着名词短语的定指性由两个成分表达：限定词和名词上的定指后缀#fn[(98) 中形容词的定指（或“弱”）形式由名词短语的定指性决定。这里不再进一步讨论。]。在 (97) 中，形容词使限定词 den 成为强制性的。没有形容词时，像 hesten ‘马.DEF’这样的定指名词可以单独成为名词短语。

在口语中双重定指通常是强制性的。然而，带或不带双重定指在语义上可能存在某些选择差异，尤其是在文学文体中。一些研究者假设两个定指成分对短语作出不同的语义贡献（例如 Julien 2005: 35–44）。

LFG 形式体系很容易通过让两个定指成分都引入 [def +] 来解释双重定指。问题在于，如何在双重定指不合语法的语言（如丹麦语）中避免它。比较例 (98)。

#ex(98)[
  #text(size: 9.2pt)[丹麦语]\
  #gl(([den], [the]), ([hvid-e], [white-DEF]), ([hest], [horse]), ([／], [ ]), ([\*hest-en], [\*horse-DEF]))  ‘那匹白马’
]

解释丹麦语的一种方式是使用所谓的实例化值（instantiated values；Strahan 2008: 213–14）。丹麦语限定词 den ‘那’于是被指定为 \[↑ def = +\_\]，其中下划线表示该指定不能与任何其他东西统一。丹麦语定指名词 hesten ‘马.DEF’也具有这一指定，因此带定指名词的 (98) 被排除。

双重定指的另一种分析见于 Romero (2015)。他假设限定词是唯一以定指性为固有属性的成分，而名词只是与之保持一致。名词的定指形式于是带一个约束等式 \[↑ def = c+\]。这一分析给像 hesten ‘马.DEF’这样可用于所有论元位置的名词短语带来了问题。Romero 的解决办法是，hesten 实际上是 den hesten ‘那匹马.DEF’，其中各成分经历词汇共享（lexical sharing，按 Wescoat 2002 的意义）。

Börjars & Harries (2008) 讨论了双重定指的历史，并对其分析作出如下评论：

#block(width: 92%, above: 0.45em, below: 0.6em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.75em)
  #pad(left: 1.0em, right: 0.6em)[#text(size: 9.3pt, fill: luma(45))[“所有关于双重定指与单一单指差异的分析似乎都有些规定性［……］这也许是因为它是一个相对表层的现象，与深层语义属性无关，因此可能不存在任何根本性的原则性解释。”（Börjars & Harries 2008: 341）]]
]

#subsubsec[代词性指示词]

挪威语和丹麦语可以在 (99)–(100) 这类句子中用代词作指示词。

#ex(99)[
  #text(size: 9.2pt)[挪威语（Strahan 2008: 193）]\
  #gl(([Se], [look]), ([på], [at]), ([at], [that]), ([han], [he.NOM]), ([mann-en!], [man-DEF]))  ‘看那个男人！’
]

#ex(100)[
  #text(size: 9.2pt)[丹麦语（Strahan 2008: 193）]\
  #gl(([Se], [look]), ([på], [at]), ([at], [that]), ([ham], [he.ACC]), ([mand-en!], [man-DEF]))  ‘看那个男人！’
]

Johannessen (2008) 说，这种指示词的用法与它所称的心理距离（psychological distance）相关，并称之为代词性心理指示词（pronominal psychological demonstrative）。代词的形式在每种语言中都是不变的，不取决于名词短语的功能。挪威语总是使用主格，而丹麦语使用宾格。引人注目的是，丹麦语在这一构式中可以出现名词的定指形式，而双重定指在其他情况下是不允许的。

带代词性指示词的名词短语总是具有有指性（specific reference），而常规的远指指示词 den 在这方面是中性的。Strahan (2008) 把代词性指示词的有指性与名词定指性之间的关系视为一种一致。

挪威语与丹麦语的一个差异是，当形容词位于名词之前时，丹麦语需要在代词性指示词之后加一个限定词，如 (101)。此时名词是不定的。挪威语的对应表达不能在代词性指示词之后带这个限定词，如 (102) 所示。

#ex(101)[
  #text(size: 9.2pt)[丹麦语（Strahan 2008: 213）]\
  #gl(([Det], [it]), ([er], [is]), ([ham], [he.ACC]), ([den], [the]), ([store], [big-DEF]), ([mand.], [man]))  ‘那是那个大个子男人。’
]

#ex(102)[
  #text(size: 9.2pt)[挪威语]\
  #gl(([Det], [it]), ([er], [is]), ([han], [he.NOM]), ([(\*den)], [(\*the)]), ([store], [big-DEF]), ([mann-en.], [man-DEF]))  ‘那是那个大个子男人。’
]

挪威语与丹麦语之间的这一差异表明，代词性指示词在两种语言的 c-结构中必须处于不同层级。Strahan (2008) 假设它在挪威语中位于 NP 之下，而在丹麦语中位于 DP 之下。

瑞典语的某些变体与丹麦语相似，也允许与 (101) 平行的句子。另一方面，瑞典语在代词使用主格形式这一点上又与挪威语相同。

#subsubsec[丹麦语代词的主格与宾格]

丹麦语的人称代词像英语一样，以宾格形式为默认形式，而主格保留给主语。Ørsnes (2002) 讨论了丹麦语的一个特殊特征：主格只用于本地主语，如 (103)。非本地主语以宾格形式实现，如 (104)。

#ex(103)[
  #text(size: 9.2pt)[丹麦语（Ørsnes 2002）]\
  #gl(([Peter], [Peter]), ([tror], [thinks]), ([han], [he.NOM]), ([vinder.], [wins]))  ‘彼得认为他会赢。’
]

#ex(104)[
  #text(size: 9.2pt)[丹麦语（Ørsnes 2002）]\
  #gl(([Ham], [he.ACC]), ([／], [ ]), ([\*han], [\*he.NOM]), ([tror], [thinks]), ([Peter], [Peter]), ([vinder.], [wins]))  ‘彼得认为他会赢。’
]

Ørsnes (2002) 对主格和宾格代词给出如下条件：

#glist(
  [主格：该 DP 是直接包含它的 f-结构的主语。],
  [宾格：该 DP 不是直接包含它的 f-结构的主语（但可能是嵌入 f-结构的主语）。]
)

建构格形式体系（constructive case formalism；Nordlinger 1998）使这些条件能够以简单方式陈述。Ørsnes (2002) 提出，宾格 ham 带有约束 (105)，主格 han 带有约束 (106)。

#ex(105)[
  ham　{¬ (subj ↑) ∨ ((comp#super[+] subj ↑) df) = ↑}
]

#ex(106)[
  #grid(columns: (auto, 1fr), column-gutter: 0.8em, row-gutter: 0.35em,
    [han], [(subj ↑)],
    [], [((comp#super[+] subj ↑) df) ≠ ↑]
  )
]

#subsec[反身约束]

#subsubsec[经典 LFG 路径]

关于反身代词约束的基本事实在大陆斯堪的纳维亚语中相当相似（但关于一些细微差别见 Lundquist 2014a）。

挪威语数据在 LFG 约束理论的发展中发挥了重要作用。Dalrymple (1993) 受到 Hellan (1988) 先驱工作的影响（另见 Hestvik 1991）。她的工作由 Bresnan et al. (2016: 227–85) 进一步推进。两本 LFG 的一般导论也讨论了挪威语和瑞典语中的约束：Falk (2001: 173–91) 和 Börjars et al. (2019: 152–175)。

挪威语中的照应成分很好地展示了不同类型的约束要求。其性质如表 1 所示（取自 Dalrymple 1993: 34）。核心（nucleus）是一个 pred 及其所选择的诸功能。完整核心（complete nucleus）是包含 subj 的核心。

#tableblock(1, [挪威语中的照应成分], table(
  columns: (auto, 1fr, 1fr),
  align: (left + top, left + top, left + top),
  inset: 6pt,
  stroke: 0.5pt + c-line,
  table.header(
    [#th[]], [#th[受约束于：]], [#th[与……相排斥：]]
  ),
  [seg selv], [共同论元域中的主语], [—],
  [ham selv], [最小完整核心中的论元], [最小完整核心中的主语],
  [seg], [最小限定域中的主语], [最小完整核心中的主语],
  [sin], [最小限定域中的主语], [—]
))

例子如 (107)–(110)。

#ex(107)[
  #text(size: 9.2pt)[挪威语（Dalrymple 1993: 29，引自 Hellan 1988: 67）]\
  #gl(([Jon], [Jon]), ([fortalte], [told]), ([meg], [me]), ([om], [about]), ([seg], [REFL]), ([selv.], [self]))  ‘约恩对我讲了他自己。’
]

#ex(108)[
  #text(size: 9.2pt)[挪威语（Dalrymple 1993: 29，引自 Hellan 1988: 104）]\
  #gl(([Vi], [We]), ([fortalte], [told]), ([Jon], [Jon]), ([om], [about]), ([ham], [him]), ([selv.], [self]))  ‘我们对约恩讲了他自己。’
]

#ex(109)[
  #text(size: 9.2pt)[挪威语（Dalrymple 1993: 31，引自 Hellan 1988: 73）]\
  #gl(([Jon], [Jon]), ([hørte], [heard]), ([oss], [us]), ([snakke], [talk]), ([om], [about]), ([seg.], [REFL]))  ‘约恩听见我们谈论他。’
]

#ex(110)[
  #text(size: 9.2pt)[挪威语（Dalrymple 1993: 33，引自 Hellan 1988: 75）]\
  #gl(([Jon], [Jon]), ([ble], [became]), ([arrestert], [arrested]), ([i], [in]), ([sin], [REFL.POSS]), ([kjøkkenhave.], [kitchen-garden]))  ‘约恩在自己的菜园里被捕了。’
]

Dalrymple 展示了如何在照应成分的词汇条目中为其配备约束要求。约束被描述为 f-结构中的由内向外（inside-out）现象。直观上，我们从照应成分出发向外寻找可能的约束者以进行同标（co-index）。向外的路径对不同成分以不同方式受到限制。例如，seg selv 受约束于其共同论元域中的主语，这意味着路径不能经过一个包含主语的 f-结构。领属语 sin 受约束于最小限定域中的主语，这意味着路径不能经过一个包含时态的 f-结构。

照应成分与约束者之间的关系可以是非局部的，如简单反身代词 seg 的长距离用法所示（例 (109)）。这是功能不确定性的一个例子。

#subsubsec[数据与解释的一些问题]

Dalrymple 使用的挪威语约束数据一直是不同框架中理论讨论的基础。然而，它们并非没有问题。Hellan/Dalrymple 的假设在 Lødrup (1999a, 2007, 2008a) 中受到批评。这里将提及 Hellan/Dalrymple 假设的三个问题：宾语约束者、简单反身代词 seg 的地位，以及进入限定从句的约束。

#subsubsec[宾语约束者]

Hellan 和 Dalrymple 假设只有主语才可能是约束者。这或许可被视为对数据的一种有些粗暴的理想化，因为说话者在某些情况下也接受宾语约束者，如 (111)（Lødrup 2008a）。

#ex(111)[
  #text(size: 9.2pt)[挪威语]\
  #gl(([Regl-ene], [rules-DEF]), ([er], [are]), ([til], [particle]), ([for], [for]), ([å], [to]), ([beskytte], [protect]), ([dem], [them]), ([mot], [against]), ([seg], [REFL]), ([selv.], [self]))  ‘这些规则的存在是为了保护他们免受自己伤害。’
]

#subsubsec[简单反身代词 seg 的地位]

Hellan 和 Dalrymple 假设简单反身代词 seg 不用于本地约束，只用于如例 (109) 那样的长距离约束。一个困难问题涉及简单反身代词在不受长距离约束时的地位。毫无争议的是它可以是非论元，例如与固有反身动词连用（如 skynde seg ‘赶快’）。问题涉及像 (112) 这样的句子，其中简单反身代词似乎是本地约束的。

#ex(112)[
  #text(size: 9.2pt)[挪威语]\
  #gl(([Jon], [Jon]), ([vasker], [washes]), ([seg.], [REFL]))  ‘约恩在洗自己。’
]

在 Hellan/Dalrymple 的路径中，必须说这不是论元反身代词，而是用于使动词去及物化的词汇反身代词。Lødrup (1999a, 2007) 论证说，在 (112) 这类句子中简单反身代词是题元宾语。他声称，本地受约束的简单反身代词在他所说的物理语境（physical contexts）中是可能的（另见 Bresnan et al. 2016: 279–282）。这意味着反身代词是表示指向主语身体的动作的动词的宾语，或者是处所介词的宾语。

物理语境也是允许身体部位名词和其他“个人领域”中的名词不带领属代词而以定指形式出现的语境，如 (113)（Lødrup 1999a, 2010）。此时主语被理解为领有者。定指形式的这种用法独立于常规的定指条件，如先前已知或已被提及。

#ex(113)[
  #text(size: 9.2pt)[挪威语]\
  #gl(([Jon], [Jon]), ([vasker], [washes]), ([ansikt-et.], [face-DEF]))  ‘约恩在洗脸。’
]

Lødrup 假设简单反身代词和相关的一组定指名词都可以在物理语境中受约束。在物理语境之外，则需要复合反身代词——而身体部位名词需要领属代词（或满足常规定指条件的定指形式）。这如 (114)–(115) 所示。

#ex(114)[
  #text(size: 9.2pt)[挪威语]\
  #gl(([Jon], [Jon]), ([elsker], [loves]), ([seg], [REFL]), ([\*(selv).], [\*(self)]))  ‘约恩爱自己。’
]

#ex(115)[
  #text(size: 9.2pt)[挪威语]\
  #gl(([Jon], [Jon]), ([elsker], [loves]), ([ansikt-et], [face-DEF]), ([\*(sitt).], [\*(REFL.POSS)]))  ‘约恩爱自己的脸。’
]

#subsubsec[进入限定从句的约束]

大陆斯堪的纳维亚语允许进入非限定从句的非局部约束，如上文例 (109)。大陆斯堪的纳维亚语的各种变体也在一定程度上允许进入限定从句的约束。Lødrup (2009a) 表明，当嵌入从句的主语显著度较低时（虚主语、非生命或无指），这可以是可接受的。例子如 (116)–(117)。注意 (117) 中使用了复合反身代词。

#ex(116)[
  #text(size: 9.2pt)[挪威语（Lødrup 2009b: 116）]\
  #gl(([Alle], [all]), ([kan], [can]), ([føle], [feel]), ([det], [it]), ([er], [is]), ([en], [a]), ([del], [part]), ([av], [of]), ([seg…], [REFL]))  ‘每个人都能感觉到这是他们自己的一部分……’
]

#ex(117)[
  #text(size: 9.2pt)[挪威语（Lundquist 2014b）]\
  #gl(([Folk], [people]), ([leser], [read]), ([vel], [presumably]), ([bare], [only]), ([de], [the]), ([brev-ene], [letters-DEF]), ([som], [that]), ([er], [are]), ([til], [to]), ([seg], [REFL]), ([selv.], [self]))  ‘人们大概只读那些写给他们自己的信。’
]

挪威语 (117) 被多数受试者接受，其瑞典语对应句也是如此（Lundquist 2014b）。

大陆斯堪的纳维亚语中进入限定从句的约束条件似乎很复杂，关于其性质也有一些讨论（Strahan 2009, 2011, Lødrup 2009a, Lundquist 2014b,c, Julien 2020）。

#subsubsec[岛屿斯堪的纳维亚语中的长距离约束]

当从句动词为虚拟式时，冰岛语允许进入限定从句的约束（Thráinsson 1976）。冰岛语长距离反身代词通常被认为是视角性的（logophoric；参见例如 Maling 1984）。例如 (118)。

#ex(118)[
  #text(size: 9.2pt)[冰岛语（Thráinsson 1976）]\
  #gl(([Jón], [Jón]), ([segir], [says]), ([að], [that]), ([María], [María]), ([elsk-i], [loves-SBJV]), ([sig.], [REFL]))  ‘约恩说玛丽亚爱他。’
]

与 (118) 对应的句子在法罗语中也是可能的（Strahan 2011），尽管该语言没有虚拟语气。

Strahan (2009, 2011) 比较了大陆斯堪的纳维亚语和岛屿斯堪的纳维亚语的长距离约束，并讨论了相关约束条件的形式化。一个原创性的想法是使用由外向内（outside-in，作为由内向外的补充）的功能不确定性，来解释约束者作为视角持有者（perspective-holder）的作用。

#subsec[分配性领属语的约束]

斯堪的纳维亚语可以使用名词前的分配性领属语来表达距离分配（distance distributivity）。例子如 (119)–(120)。

#ex(119)[
  #text(size: 9.2pt)[瑞典语]\
  #gl(([Vi], [we]), ([har], [have]), ([ätit], [eaten]), ([varsitt], [each.3.REFL.POSS.NEUT]), ([äpple.], [apple]))  ‘我们每人吃了一个苹果。’
]

#ex(120)[
  #text(size: 9.2pt)[挪威语东部方言]\
  #gl(([Vi], [we]), ([har], [have]), ([spist], [eaten]), ([hver-t], [each-NEUT]), ([vår-t], [1.REFL.POSS-NEUT]), ([eple.], [apple]))  ‘我们每人吃了一个苹果。’
]

这些分配性成分由分配量词和反身领属语构成（至少从历史角度看是如此）。Lødrup et al. (2019) 比较了标准瑞典语和挪威语东部方言中这些表达的语法，发现了若干差异。挪威语东部方言有标准瑞典语所缺少的一致：分配量词与后面的名词在数和性上一致，领属语与主语在人称和数上一致。另一个差异是，挪威语东部方言的表达遵循标准约束要求，而瑞典语中这并不总是必要的。

Lødrup et al. (2019) 给出了一个基于 Vangsnes (2002) 想法的分析：瑞典语 varsitt ‘each.3.REFL.POSS.NEUT’是一个单一词汇单位，而其挪威语东部方言对应形式在句法上是复合的。他们还给出了一个语义分析，其中分配性领属语具有斯科伦化选择函数（Skolemized Choice Function）的语义。

#sec[计算工作]

本章不涵盖斯堪的纳维亚语语法的计算方法。不过可以提到，卑尔根大学若干计算语言学项目中对挪威语 LFG 语法进行了开创性工作。NorGram 是一个广覆盖的挪威语 LFG 语法，在 XLE 平台上实现（Dyvik 2000，另见 Forst & King 2023 [本卷]）。NorGram 的大量在线文档涵盖基本小句结构、词汇范畴、短语结构范畴和 f-结构特征等#fn[https://clarino.uib.no/iness/page?page-id=norgram_documentation]。NorGram 被用于构建 LFG 树库 NorGramBank（Dyvik et al. 2016，另见 Rosén 2023 [本卷]）。该树库有详细的（挪威语）文档，说明如何搜索各种语法现象；它不仅提供 c-结构和 f-结构，还提供对分析的评论#fn[https://clarino.uib.no/iness/page?page-id=norgram-soek]。

#sec[结语]

关于斯堪的纳维亚语各个方面有丰富的 LFG 文献，本章不可能全部兼顾。斯堪的纳维亚语数据在 LFG 的发展中发挥了作用，例如在约束条件和功能范畴方面。乔姆斯基式路径在斯堪的纳维亚语句法中占据主导地位，而 LFG 研究提供了替代视角，并产生了对斯堪的纳维亚语言学和国际语言学都很重要的成果。

#sec[致谢]

我想感谢三位匿名审稿人、编辑以及 Nigel Vincent 提出的详尽而富有建设性的意见。也感谢 Victoria Rosén。

#refhead()

#refitem[Aagaard, Teodor Ekblad. 2016. Doble partisipper i norsk: Verbal trekkongruens og restrukturering. Oslo: University of Oslo. (MA thesis).]

#refitem[Ahrenberg, Lars. 1992. The formalization of Field Grammar. In Jonna Louis-Jensen & Jóhan Hendrik W Poulsen (eds.), The Nordic languages and modern linguistics, 119–130. Tórshavn: Føroya Fróðskaparfelag.]

#refitem[Alsina, Alex. 1996. The role of argument structure in grammar: Evidence from Romance (CSLI Lecture Notes). Stanford: CSLI Publications.]

#refitem[Alsina, Alex. 2009. The prepositional passive as structure-sharing. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’09 conference, 44–64. Stanford: CSLI Publications.]

#refitem[Alsina, Alex, K. P. Mohanan & Tara Mohanan. 2005. How to get rid of the comp. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’05 conference, 21–41. Stanford: CSLI Publications.]

#refitem[Andréasson, Maia. 2007. Satsadverbial, ledföljd och informationsdynamik i svenskan. Gothenburg: University of Gothenburg. (Doctoral dissertation).]

#refitem[Andréasson, Maia. 2008. Not all objects are born alike. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’08 conference, 26–45. Stanford: CSLI Publications.]

#refitem[Andréasson, Maia. 2010. Object shift or object placement in general? In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’10 conference, 26–42. Stanford: CSLI Publications.]

#refitem[Andrews, Avery D. 1976. The VP-complement analysis in Modern Icelandic. In Alan Ford, John Reighard & Rajendra Singh (eds.), Proceedings of the 6th annual meeting of the North Eastern Linguistic Society, 165–185. Reprinted with revisions in Maling & Zaenen (1990).]

#refitem[Andrews, Avery D. 1982. The representation of case in Modern Icelandic. In Joan Bresnan (ed.), The mental representation of grammatical relations, 427–503. Cambridge, MA: The MIT Press.]

#refitem[Andrews, Avery D. 2023. Complex predicates. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 267–308. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185946.]

#refitem[Askedal, John Ole. 1982. On the syntactic representation of so-called “existential-presentative sentences” in Norwegian and German: A contrastive analysis. In Thorstein Fretheim & Lars Hellan (eds.), Papers from the Sixth Scandinavian Conference of Linguistics, 1–25. Trondheim: Tapir.]

#refitem[Asudeh, Ash, Mary Dalrymple & Ida Toivonen. 2013. Constructions with Lexical Integrity. Journal of Language Modelling 1(1). 1–54. DOI: 10.15398/jlm.v1i1.56.]

#refitem[Asudeh, Ash & Ida Toivonen. 2012. Copy raising and perception. Natural Language & Linguistic Theory 30(2). 321–380. DOI: 10.1007/s11049-012-9168-2.]

#refitem[Booth, Hannah. 2018. Expletives and clause structure: Syntactic change in Icelandic. Manchester: University of Manchester. (Doctoral dissertation).]

#refitem[Booth, Hannah, Christin Schätzle, Kersti Börjars & Miriam Butt. 2017. Dative subjects and the rise of positional licensing in Icelandic. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’17 conference, 104–112. Stanford: CSLI Publications.]

#refitem[Börjars, Kersti, Elisabet Engdahl & Maia Andréasson. 2003. Subject and object positions in Swedish. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’03 conference, 43–58. Stanford: CSLI Publications.]

#refitem[Börjars, Kersti & Pauline Harries. 2008. The clitic-affix distinction, historical change, and Scandinavian bound definiteness marking. Journal of Germanic Linguistics 20(4). 289–350. DOI: 10.1017/S1470542708000068.]

#refitem[Börjars, Kersti, Pauline Harries & Nigel Vincent. 2016. Growing syntax: The development of a DP in Northern Germanic. Language 92. e1–37. DOI: 10.1353/lan.2016.0002.]

#refitem[Börjars, Kersti, Rachel Nordlinger & Louisa Sadler. 2019. Lexical-Functional Grammar: An introduction. Cambridge, UK: Cambridge University Press. DOI: 10.1017/9781316756584.]

#refitem[Börjars, Kersti & Nigel Vincent. 2005. Position vs. function in Scandinavian presentational constructions. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’05 conference, 54–72. Stanford: CSLI Publications.]

#refitem[Brandt, Søren. 1995. Infinitive control in Danish. Copenhagen: Munksgaard.]

#refitem[Bresnan, Joan. 1982a. Control and complementation. Linguistic Inquiry 13(3). Reprinted in Bresnan 1982b, 343–434.]

#refitem[Bresnan, Joan (ed.). 1982b. The mental representation of grammatical relations. Cambridge, MA: The MIT Press.]

#refitem[Bresnan, Joan. 1982c. The passive in lexical theory. In Joan Bresnan (ed.), The mental representation of grammatical relations, 3–86. Cambridge, MA: The MIT Press.]

#refitem[Bresnan, Joan, Ash Asudeh, Ida Toivonen & Stephen Wechsler. 2016. Lexical-Functional Syntax. 2nd edn. (Blackwell Textbooks in Linguistics 16). Malden, MA: Wiley-Blackwell.]

#refitem[Bresnan, Joan & Lioba Moshi. 1990. Object asymmetries in comparative Bantu syntax. Linguistic Inquiry 21. 147–186.]

#refitem[Butt, Miriam. 1995. The structure of complex predicates in Urdu (Dissertations in Linguistics). Stanford: CSLI Publications.]

#refitem[Butt, Miriam, María-Eugenia Niño & Frédérique Segond. 2004. Multilingual processing of auxiliaries within LFG. In Louisa Sadler & Andrew Spencer (eds.), Projecting morphology. Stanford: CSLI Publications. Previously published as Butt, Niño & Segond (1996).]

#refitem[Butt, Miriam, María-Eugenia Niño & Frederique Segond. 1996. Multilingual processing of auxiliaries in LFG. In D. Gibbon (ed.), Natural language processing and speech technology: Results of the 3rd KONVENS conference, 111–122. Berlin: Mouton de Gruyter.]

#refitem[Christensen, Kirsti Koch. 1986. Complex passives, reanalysis and word formation. Nordic Journal of Linguistics 9(2). 135–162. DOI: 10.1017/s0332586500001475.]

#refitem[Dalrymple, Mary. 1993. The syntax of anaphoric binding. Stanford: CSLI Publications.]

#refitem[Dalrymple, Mary & Helge Lødrup. 2000. The grammatical functions of complement clauses. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’00 conference, 104–121. Stanford: CSLI Publications.]

#refitem[Deal, Amy Rose. 2017. External possession and possessor raising. In Martin Everaert & Henk van Riemsdijk (eds.), The Wiley Blackwell companion to syntax, 2nd edn., 1509–1540. Hoboken: John Wiley & Sons. DOI: 10.1002/9781118358733.wbsyncom047.]

#refitem[Diderichsen, Paul. 1946. Elementær dansk grammatik. København: Gyldendal.]

#refitem[Diesing, Molly. 1990. Verb movement and the subject position in Yiddish. Natural Language & Linguistic Theory 8(1). 41–79. DOI: 10.1007/bf00205531.]

#refitem[Dyvik, Helge. 1999. The universality of f-structure: Discovery or stipulation? The case of modals. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’99 conference, 1–11. Stanford: CSLI Publications.]

#refitem[Dyvik, Helge. 2000. Nødvendige noder i norsk: Grunntrekk i en leksikalsk-funksjonell beskrivelse av norsk syntaks. In Øivin Andersen, Kjersti Fløttum & Torodd Kinn (eds.), Menneske, språk og felleskap, 25–45. Oslo: Novus.]

#refitem[Dyvik, Helge, Gyri Smørdal Losnegaard & Victoria Rosén. 2019. Multiword expressions in an LFG grammar for Norwegian. In Yannick Parmentier & Jakub Waszczuk (eds.), Representation and parsing of multiword expressions. Berlin: Language Science Press. DOI: 10.5281/zenodo.2579037.]

#refitem[Dyvik, Helge, Paul Meurer, Victoria Rosén, Koenraad De Smedt, Petter Haugereid, Gyri Smørdal Losnegaard, Gunn Inger Lyse & Martha Thunes. 2016. NorGramBank: A ‘deep’ treebank for Norwegian. In Nicoletta Calzolari, Khalid Choukri, Thierry Declerck, Marko Grobelnik, Bente Maegaard, Joseph Mariani, Asunción Moreno, Jan Odijk & Stelios Piperidis (eds.), Proceedings of the 10th International Conference on Language Resources and Evaluation (LREC’16), 3555–3562. Portorož. http://www.lrec-conf.org/proceedings/lrec2016/summaries/943.html.]

#refitem[Engdahl, Elisabet. 2006. Semantic and syntactic patterns in Swedish passives. In Benjamin Lyngfelt & Torgrim Solstad (eds.), Demoting the agent: Passive, middle and other voice phenomena, 21–45. Amsterdam: John Benjamins. DOI: 10.1075/la.96.04eng.]

#refitem[Engdahl, Elisabet & Anu Laanemets. 2015. Prepositional passives in Danish, Norwegian and Swedish: A corpus analysis. Nordic Journal of Linguistics 38(3). 285–337.]

#refitem[Engdahl, Elisabet & Annie Zaenen. 2020. Grammatical function selection in Swedish object shift. In Miriam Butt & Ida Toivonen (eds.), Proceedings of the LFG ’20 conference, 109–126. Stanford: CSLI Publications.]

#refitem[Eythórsson, Thórhallur. 2008. The new passive in Icelandic really is a passive. In Thórhallur Eythórsson (ed.), Grammatical change and linguistic theory: The Rosendal papers, 173–219. Amsterdam: John Benjamins. DOI: 10.1075/la.113.07eyt.]

#refitem[Faarlund, Jan Terje. 2004. The syntax of Old Norse. Oxford: Oxford University Press. DOI: 10.1093/acprof:oso/9780199235599.001.0001.]

#refitem[Faarlund, Jan Terje. 2019. The syntax of Mainland Scandinavian. Oxford: Oxford University Press. DOI: 10.1093/oso/9780198817918.001.0001.]

#refitem[Falk, Yehuda N. 1984. The English auxiliary system: A lexical-functional analysis. Language 60(3). 483–509. DOI: 10.2307/413988.]

#refitem[Falk, Yehuda N. 2001. Lexical-Functional Grammar: An introduction to parallel constraint-based syntax. Stanford: CSLI Publications.]

#refitem[Falk, Yehuda N. 2008. Functional relations in the English auxiliary system. Linguistics 46(5). 861–889. DOI: 10.1515/ling.2008.028.]

#refitem[Forst, Martin & Tracy Holloway King. 2023. Computational implementations and applications. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 1083–1123. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185986.]

#refitem[Frank, Anette & Annie Zaenen. 2002. Tense in LFG: Syntax and morphology. In Hans Kamp & Uwe Reyle (eds.), How we say WHEN it happens: Contributions to the theory of temporal reference in natural language. Reprinted in Sadler & Spencer (2004: 23-66). Tübingen: Niemeyer. DOI: 10.1515/9783110923537.]

#refitem[Garbacz, Piotr. 2009. Issues in Övdalian syntax: Structural properties and the role of inflection in a Scandinavian vernacular. Lund: Lund University. (Doctoral dissertation).]

#refitem[Hankamer, Jorge & Line Mikkelsen. 2002. A morphological analysis of definite nouns in Danish. Journal of Germanic Linguistics 14(2). 137–175. DOI: 10.1017/s1470542702000077.]

#refitem[Haug, Dag. 2009. ‘med’ – The syntax and semantics of concomitance in Norwegian. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’09 conference, 338–356. Stanford: CSLI Publications.]

#refitem[Havnelid, Inga Margrethe. 2015. “Prøv å fakk skurken som gjemmer seg på Manhattan”: Om dobbel imperativ i norsk. Oslo: University of Oslo. (MA thesis).]

#refitem[Heinat, Fredrik. 2012. Finiteness in Swedish. Working Papers in Scandinavian Syntax 90. 81–110.]

#refitem[Hellan, Lars. 1988. Anaphora in Norwegian and the theory of grammar. Dordrecht: Walter de Gruyter. DOI: 10.1515/9783110849134.]

#refitem[Hellan, Lars & Dorothee Beermann. 2020. Presentational and related constructions in Norwegian with reference to German. In Werner Abraham, Elisabeth Leiss & Yasuhiro Fujinawa (eds.), Thetics and categoricals, 70–104. Amsterdam: John Benjamins. DOI: 10.1075/la.262.03hel.]

#refitem[Hestvik, Arild. 1991. Subjectless binding domains. Natural Language & Linguistic Theory 9(3). 455–496. DOI: 10.1007/bf00135355.]

#refitem[Heycock, Caroline, Antonella Sorace, Zakaris Svabo Hansen, Frances Wilson & Sten Vikner. 2012. Detecting the late stages of syntactic change: The loss of V-to-T in Faroese. Language 88(3). 558–600. DOI: 10.1353/lan.2012.0053.]

#refitem[Holmberg, Anders. 1999. Remarks on Holmberg’s generalization. Studia Linguistica 53(1). 1–39. DOI: 10.1111/1467-9582.00038.]

#refitem[Johannessen, Janne Bondi. 2008. Pronominal psychological demonstratives in Scandinavian: Their syntax, semantics and pragmatics. Nordic Journal of Linguistics 31(2). 161–192.]

#refitem[Julien, Marit. 2005. Nominal phrases from a Scandinavian perspective. Amsterdam: John Benjamins. DOI: 10.1075/la.87.]

#refitem[Julien, Marit. 2020. Langdistansebinding i norsk er logoforisk. Norsk lingvistisk tidsskrift 1. 27–58.]

#refitem[Kayne, Richard. 1981. On certain differences between French and English. Linguistic Inquiry 12(3). 349–371.]

#refitem[Kibort, Anna & Joan Maling. 2015. Modelling the syntactic ambiguity of the active vs. passive impersonal in LFG. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’15 conference, 145–165. Stanford: CSLI Publications.]

#refitem[Kristoffersen, Kristian Emil. 1996. Infinitival phrases in Old Norse: Aspects of their syntax and semantics. Oslo: University of Oslo. (Doctoral dissertation).]

#refitem[Larsson, Ida. 2014. Choice of non-referential subject in existential constructions and with weather-verbs. Nordic Atlas of Language Structures Journal 1. 1. http://www.tekstlab.uio.no/nals.]

#refitem[Lødrup, Helge. 1990. VP-topicalization and the verb gjøre in Norwegian. Working Papers in Scandinavian Syntax 45. 3–12.]

#refitem[Lødrup, Helge. 1991. The Norwegian pseudopassive in lexical theory. Working Papers in Scandinavian Syntax 47. 118–129.]

#refitem[Lødrup, Helge. 1994. “Surface proforms” in Norwegian and the Definiteness Effect. In Proceedings of the 24th annual meeting of the North Eastern Linguistic Society, 303–315. Amherst: GLSA.]

#refitem[Lødrup, Helge. 1995. The realization of benefactives in Norwegian. In Audra Dainora, Rachel Hemphill, Barbara Luka, Barbara Need & Sheri Pargman (eds.), Papers from the 31st regional meeting of the Chicago Linguistic Society, 317–328.]

#refitem[Lødrup, Helge. 1999a. Inalienables in Norwegian and binding theory. Linguistics 37(3). 365–388. DOI: 10.1515/ling.37.3.365.]

#refitem[Lødrup, Helge. 1999b. Linking and optimality in the Norwegian presentational focus construction. Nordic Journal of Linguistics 22(2). 205–229. DOI: 10.1080/03325860050179254.]

#refitem[Lødrup, Helge. 2002. The syntactic structures of Norwegian pseudocoordinations. Studia Linguistica 56(2). 121–143. DOI: 10.1111/1467-9582.00090.]

#refitem[Lødrup, Helge. 2004. Clausal complementation in Norwegian. Nordic Journal of Linguistics 27(1). 61–95. DOI: 10.1017/s0332586504001155.]

#refitem[Lødrup, Helge. 2007. A new account of simple and complex reflexives. Journal of Comparative Germanic Linguistics 10(3). 183–201.]

#refitem[Lødrup, Helge. 2008a. Objects binding reflexives in Norwegian. Norsk lingvistisk tidsskrift 26(2). 136–160.]

#refitem[Lødrup, Helge. 2008b. Raising to object in Norwegian and the derived object constraint. Studia Linguistica 62(2). 155–181. DOI: 10.1111/j.1467-9582.2008.00147.x.]

#refitem[Lødrup, Helge. 2008c. The diversity and unity of the accusative with infinitive construction: A Norwegian perspective. Linguistics 46(5). 891–916. DOI: 10.1515/ling.2008.029.]

#refitem[Lødrup, Helge. 2009a. Animacy and long distance binding in Norwegian. Nordic Journal of Linguistics 32(1). 111–136. DOI: 10.1017/s0332586509002054.]

#refitem[Lødrup, Helge. 2009b. External and internal possessors with body part nouns: The case of Norwegian. SKY Journal of Linguistics 22. 221–250.]

#refitem[Lødrup, Helge. 2009c. Looking possessor raising in the mouth: Norwegian possessor raising with unergatives. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’09 conference, 420–440. Stanford: CSLI Publications.]

#refitem[Lødrup, Helge. 2010. Implicit possessives and reflexive binding in Norwegian. Transactions of the Philological Society 108(2). 89–109. DOI: 10.1111/j.1467-968x.2010.01235.x.]

#refitem[Lødrup, Helge. 2011. Norwegian possessive pronouns: Phrases, words or suffixes? In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’11 conference, 339–359. Stanford: CSLI Publications.]

#refitem[Lødrup, Helge. 2014. Long passives in Norwegian: Evidence for complex predicates. Nordic Journal of Linguistics 37. 367–391. DOI: 10.1017/s0332586514000262.]

#refitem[Lødrup, Helge. 2017. Norwegian pseudocoordination with the verb drive ‘carry on’: Control, raising, grammaticalization. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’17 conference, 264–284. Stanford: CSLI Publications.]

#refitem[Lødrup, Helge. 2018. Prominent internal possessors and backward possessor raising: Norwegian ryggen på ham ‘the back on him’. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’18 conference, 248–267. Stanford: CSLI Publications.]

#refitem[Lødrup, Helge. 2019a. Pseudocoordination with posture verbs in Mainland Scandinavian – a grammaticalized progressive construction? Nordic Journal of Linguistics 42(1). 87–110. DOI: 10.1017/s0332586519000027.]

#refitem[Lødrup, Helge. 2019b. The accusative external possessor with Norwegian unergatives. Argumentum 15(2019). (↑topic num) = 60: Special issue in honour of Tibor Laczkó on the occasion of his 60th birthday, 561–574.]

#refitem[Lødrup, Helge. 2020. Are there arguments for the subject analysis of Mainland Scandinavian presentational sentences? In Miriam Butt & Ida Toivonen (eds.), Proceedings of the LFG ’20 conference, 190–210. Stanford: CSLI Publications.]

#refitem[Lødrup, Helge, Raj Singh & Ida Toivonen. 2019. Distributive possessors in Swedish and Norwegian: Binding, agreement, and quantification. In Miriam Butt, Tracy Holloway King & Ida Toivonen (eds.), Proceedings of the LFG ’19 conference, 170–190. Stanford: CSLI Publications.]

#refitem[Lundquist, Björn. 2014a. Binding and co-reference. Nordic Atlas of Language Structures Journal 1. 1. DOI: 10.5617/nals.5418.]

#refitem[Lundquist, Björn. 2014b. Long distance binding 1: Complement clauses. Nordic Atlas of Language Structures Journal 1. 1. DOI: 10.5617/nals.5419.]

#refitem[Lundquist, Björn. 2014c. Long distance binding 2: Relative clauses. Nordic Atlas of Language Structures Journal 1. 1. DOI: 10.5617/nals.5420.]

#refitem[Lundquist, Björn. 2014d. Verb-particles: Active verbs. Nordic Atlas of Language Structures Journal 1. 1. DOI: 10.5617/nals.5372.]

#refitem[Maling, Joan. 1984. Non-clause-bounded reflexives in Modern Icelandic. Linguistics and Philosophy 7(3). 211–241. DOI: 10.1007/bf00627706.]

#refitem[Maling, Joan & Sigrídur Sigurjónsdóttir. 2002. The new impersonal construction in Icelandic. Journal of Comparative Germanic Linguistics 5(1–3). 97–142.]

#refitem[Maling, Joan & Annie Zaenen (eds.). 1990. Modern Icelandic syntax (Syntax and Semantics 24). San Diego, CA: Academic Press. DOI: 10.1163/9789004373235.]

#refitem[Niño, María-Eugenia. 1997. The multiple expression of inflectional information and grammatical architecture. In Francis Corblin, Danièle Godard & Jean-Marie Marandin (eds.), Empirical issues in syntax and semantics 1, 127–147. Bern: Peter Lang.]

#refitem[Nordlinger, Rachel. 1998. Constructive case: Evidence from Australian languages. Stanford: CSLI Publications.]

#refitem[Ørsnes, Bjarne. 2002. Case marking and subject extraction in Danish. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’02 conference, 333–353. Stanford: CSLI Publications.]

#refitem[Ørsnes, Bjarne. 2006. Creating raising verbs: An LFG-analysis of the complex passive in Danish. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’06 conference, 386–405. Stanford: CSLI Publications.]

#refitem[Ørsnes, Bjarne. 2011. Nonfinite do-support in Danish. In Olivier Bonami & Patricia Cabredo Hofherr (eds.), Empirical issues in syntax and semantics 8, 409–434.]

#refitem[Ørsnes, Bjarne. 2013. VP anaphors and Object Shift: What do VP anaphors reveal about the licensing conditions for Object Shift in Danish? Nordic Journal of Linguistics 36(2). 245–274. DOI: 10.1017/s0332586513000255.]

#refitem[Platzack, Christer. 1983. Existential sentences in English, German, Icelandic and Swedish. In Fred Karlsson (ed.), Papers from the Seventh Scandinavian Conference of Linguistics, 80–100. University of Helsinki.]

#refitem[Polinsky, Maria & Eric Potsdam. 2006. Expanding the scope of control and raising. Syntax 9. 171–192. DOI: 10.1111/j.1467-9612.2006.00090.x.]

#refitem[Postal, Paul M. 1974. On raising: One rule of English grammar and its theoretical implications. Cambridge, MA: The MIT Press.]

#refitem[Ramhöj, Rickard. 2016. On the argument structure of raising-to-subject with passive predicates in Swedish. In Doug Arnold, Miriam Butt, Berthold Crysmann, Tracy Holloway King & Stefan Müller (eds.), Proceedings of the joint 2016 conference on Head-Driven Phrase Structure Grammar and Lexical Functional Grammar. Stanford: CSLI Publications.]

#refitem[Ritchie, Sandy. 2017. Agreement with the internal possessor in Chimane: A mediated locality approach. Studies in Language 41(3). 660–716. DOI: 10.1075/sl.41.3.05rit.]

#refitem[Romero, Julio Marcelo. 2015. An LFG analysis of Swedish double definiteness expressions. Barcelona: Pompeu Fabra University. (MA thesis).]

#refitem[Rosén, Victoria. 2023. LFG treebanks. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 1169–1206. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185992.]

#refitem[Sadler, Louisa & Andrew Spencer (eds.). 2004. Projecting morphology. Stanford: CSLI Publications.]

#refitem[Schätzle, Christin, Miriam Butt & Kristina Kotcheva. 2015. The diachrony of dative subjects and the middle in Icelandic: A corpus study. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’15 conference, 357–377. Stanford: CSLI Publications.]

#refitem[Sells, Peter. 2000. Negation in Swedish: Where it’s not at. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’00 conference, 1–19. Stanford: CSLI Publications.]

#refitem[Sells, Peter. 2001. Structure, alignment and optimality in Swedish. Stanford: CSLI Publications.]

#refitem[Sells, Peter. 2003. Stylistic fronting in Icelandic. Gengo Kenkyu (Journal of the Linguistic Society of Japan) 123. 257–297.]

#refitem[Sells, Peter. 2004. Syntactic information and its morphological expression. In Louisa Sadler & Andrew Spencer (eds.), Projecting morphology, 187–225. Stanford: CSLI Publications.]

#refitem[Sells, Peter. 2005. The peripherality of the Icelandic expletive. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’05 conference, 408–428. Stanford: CSLI Publications.]

#refitem[Sells, Peter. 2007. Finiteness in non-transformational syntactic frameworks. In Irina Nikolaeva (ed.), Finiteness: Theoretical and empirical foundations, 59–88. Oxford: Oxford University Press.]

#refitem[Strahan, Tania E. 2008. Sjå på han mannen! On the definiteness and specificity of Scandinavian pronoun demonstratives. Nordic Journal of Linguistics 31(2). 193–226.]

#refitem[Strahan, Tania E. 2009. Outside-in binding of reflexives in Insular Scandinavian. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’09 conference, 541–561. Stanford: CSLI Publications.]

#refitem[Strahan, Tania E. 2011. A typology of non-local reflexives in the Scandinavian languages. Nordic Journal of Linguistics 34(2). 157–178. DOI: 10.1017/s0332586511000151.]

#refitem[Teleman, Ulf, Staffan Hellberg & Erik Andersson. 1999. Svenska akademiens grammatik, vol. 3. Stockholm: Svenska Akademien.]

#refitem[Thráinsson, Höskuldur. 1976. Reflexives and subjunctives in Icelandic. In Alan Ford, John Reighard & Rajendra Singh (eds.), Proceedings of the 6th annual meeting of the North Eastern Linguistic Society, 225–239. Montréal.]

#refitem[Thráinsson, Höskuldur. 1979. On complementation in Icelandic. New York: Garland.]

#refitem[Thráinsson, Höskuldur. 2007. The syntax of Icelandic. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511619441.]

#refitem[Thráinsson, Höskuldur, Hjalmar P. Petersen, Jógvan í Lon Jacobsen & Zakaris Svabo Hansen. 2004. Faroese: An overview and reference grammar. Tórshavn: Føroya Fróðskaparfelag.]

#refitem[Toivonen, Ida. 2002. The directed motion construction in Swedish. Journal of Linguistics 38(2). 313–345. DOI: 10.1017/s002222670200141x.]

#refitem[Toivonen, Ida. 2003. The phrase structure of non-projecting words: A case study of Swedish particles (Studies in Natural Language and Linguistic Theory 58). Dordrecht: Kluwer Academic Publishers.]

#refitem[Vangsnes, Øystein. 2002. Distributiv possessiv – en binominal konstruksjon. In Inger Moen, Hanne Gram Simonsen, Arne Torp & Kjell Ivar Vannebo (eds.), Utvalgte artikler fra det niende møtet om norsk språk i Oslo 2001, 230–243. Oslo: Novus.]

#refitem[Wedekind, Jürgen & Bjarne Ørsnes. 2003. Restriction and verbal complexes in LFG – A case study for Danish. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’03 conference, 424–450. Stanford: CSLI Publications.]

#refitem[Wedekind, Jürgen & Bjarne Ørsnes. 2004. An LFG account of the Danish verbal complex and its topicalization. Acta Linguistica Hafniensia 36(1). 35–64. DOI: 10.1080/03740463.2004.10415469.]

#refitem[Wescoat, Michael T. 2002. On lexical sharing. Stanford: Stanford University. (Doctoral dissertation).]

#refitem[Zaenen, Annie, Elisabet Engdahl & Joan Maling. 2017. Subject properties in presentational sentences in Icelandic and Swedish. In Victoria Rosén & Koenraad De Smedt (eds.), The very model of a modern linguist – In honor of Helge Dyvik, vol. 8. Bergen: Bergen Language & Linguistics Studies (BeLLS). DOI: 10.15845/bells.v8i1.1335.]

#refitem[Zaenen, Annie, Joan Maling & Höskuldur Thráinsson. 1985. Case and grammatical functions: The Icelandic passive. Natural Language & Linguistic Theory 3(4). 441–483. DOI: 10.1007/bf00133285. Reprinted in Maling & Zaenen (1990: 95–136).]
