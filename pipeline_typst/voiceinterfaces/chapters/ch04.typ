#import "../template.typ": *

#chaptertitle(4, [Voice+D])

#sec("4.1", [引言])

考察希伯来语动词系统时，我的目标是理解一个模板出现在哪些句法环境中，以及模板形态追踪哪些交替。迄今为止本书考察的交替从描写角度看都是反使役的：把 #emph[XaYaZ] 或 #emph[XiY̯eZ] 当作直观的基础形式，然后派生出 #emph[niXYaZ] 和 #emph[hitXaY̯eZ] 中的反使役版本。当然我也论证过，概念上实际发生的情况相当不同：核心 vP 始终存在，我们只是添加 Voice 或添加 Voice−D；前者给我们使役动词，后者给我们反使役动词。

本章把注意力转向可视为使役交替的现象。贯穿全书的以下基本观察一直在引导我们：希伯来语既显示出使役形式的形态标记，也显示出反使役形式的形态标记，此外还有一个“简单”动词形式，它本身既可以是使役的也可以是反使役的。特别见表 4.1 的中间列（重自第 1 章）。这种三元区分导致本书所辩护的三价 Voice 理论。

#tablebox("4.1", [希伯来语中的一些交替], [
#table(
  columns: 6,
  align: (left, left, left, left, left, left,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  table.cell(colspan: 2)[non-active], table.cell(colspan: 2)[unspecified], table.cell(colspan: 2)[active],
  table.cell(colspan: 2)[#emph[niXYaZ]], table.cell(colspan: 2)[#emph[XaYaZ]], table.cell(colspan: 2)[#emph[heXYiZ]],
  [#emph[neexal]], [“被吃”], [#emph[axal]], [“吃”], [#emph[heexil]], [“喂”],
  [#emph[nixtav]], [“被写下”], [#emph[katav]], [“写下”], [#emph[hextiv]], [“口述”],
  table.cell(colspan: 2)[— (idiosyncratic gap)], [#emph[nafal]], [“落下”], [#emph[hepil]], [“掉落”],
  table.hline(stroke: 0.75pt),
)
], size: 9pt)

关于及物性交替的形式文献在很大程度上集中于比较及物动词与其反使役对应项。这一文献大部分也基于欧洲语言，这也许并非偶然。本章深入考察 #emph[heXYiZ]，并提议把中心语 Voice+D 加入我们的工具箱——一个不同于普通 Voice 的功能中心语（因而是新的理论提议）。我首先在第 4.2 节描写 #emph[heXYiZ] 模板的一般属性。第 4.3 节随后给出使用 Voice+D 的分析。然后我们将更仔细地考察 #emph[XaYaZ] 中的动词与其在 #emph[niXYaZ] 和 #emph[heXYiZ] 中的交替项的关系……

#sec("4.2", [#emph[heXYiZ]：描写性概括])

#emph[heXYiZ] 模板传统上称为“使役”模板：在其中实例化的动词常常是 #emph[XaYaZ]（或 #emph[niXYaZ]；见 4.5.1）中动词的使役版本。实际上这些动词是主动的，即及物或非作格的。我非正式地使用“使役”一词，因为没有恰当的对该术语的句法实现。不过这是传统名称，在大多数及物用法中它直觉上说得通。

Ehrenfeld (2012) 和 Ahdout (in prep) 的数据库列出 500–600 个 #emph[heXYiZ] 动词，其中 500 多个是主动的，在第 4.2.1 节描述。还有一小群反使役动词，它们必定也在同一模板中与使役解读形成零交替，在 4.2.2 节呈现。

#subsec("4.2.1", [使役动词])

(1–2) 给出几个完整的使役例子，(3) 给出一个非作格例子。

#exitem("1", [#sublist[#subitem("a", [#gloss((([ha-orxim], [#emph[rakd-u]], [ba-mesiba]), ([the-guests], [danced-#smallcaps[PL]], [in.the-party])), trans: [“客人们在聚会上跳舞。”])])#subitem("b", [#gloss((([ha-zameret], [#emph[herkid-a]], [et], [ha-orxim]), ([the-singer.#smallcaps[F]], [made.dance-#smallcaps[F]], [#smallcaps[ACC]], [the-guests])), trans: [“歌手让客人们跳舞。”])])]])

#exitem("2", [#sublist[#subitem("a", [#gloss((([ema], [#emph[axl-a]], [uxmanjot]), ([Emma], [ate-#smallcaps[F]], [blueberries])), trans: [“Emma 吃了蓝莓。”])])#subitem("b", [#gloss((([ana], [#emph[heexil-a]], [et], [ema], [(uxmanjot)]), ([Anna], [fed#smallcaps[-F]], [#smallcaps[ACC]], [Emma], [blueberries])), trans: [“Anna 喂了 Emma（蓝莓）。”])])]])

#exitem("3", [#gloss((([ema], [#emph[hemtin-a]], [ad], [ʃe-ha-oxel], [haja], [muxan]), ([Emma], [waited-#smallcaps[F]], [until], [#smallcaps[COMP]-the-food], [was], [ready])), trans: [“Emma 一直等到食物做好。”])])

我不确定这个模板中是否有必选双及物动词（在 Ahdout in prep 的数据库中约有 80 个至少是非必选双及物的）。四个候选是 heʃil“借出”(4)、helva“借给”、heskir“出租”和 hezkir“提醒”。目标论元在当代口语中是否必选并不清楚，无论如何并不直接影响本章其余部分。

#exitem("4", [#gloss((([ha-safranit], [#emph[heʃil-a]], [(l-i)], [et], [ha-sefer]), ([the-librarian], [lent.#smallcaps[CAUS]-#smallcaps[F]], [to-me], [#smallcaps[ACC]], [the-book])), trans: [“图书管理员借给了我那本书。”])])

表 4.2 再给出几种 #emph[XaYaZ] 主动动词（及物或非核心及物）与 #emph[heXYiZ] 使役动词之间的交替。

#tablebox("4.2", [#emph[heXYiZ] 中的一些交替], [
#table(
  columns: 6,
  align: (left, left, left, left, left, left,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  [], [Root], table.cell(colspan: 2)[Active #emph[XaYaZ]], table.cell(colspan: 2)[Causative #emph[heXYiZ]],
  [a.], [√’kl], [#emph[axal]], [“吃”], [#emph[heexil (be-)]], [“喂（给）”],
  [b.], [√r’j], [#emph[raa]], [“看见”], [#emph[hera (le-)]], [“给……看”],
  [c.], [√ʃm’], [#emph[ʃama]], [“听见”], [#emph[heʃmia (le-)]], [“给……播放”],
  [d.], [√nʃm], [#emph[naʃam]], [“呼吸”], [#emph[henʃim]], [“使复苏”],
  table.hline(stroke: 0.75pt),
)
], size: 9pt)

非正式地刻画这些交替最常用的方式是说 #emph[heXYiZ] 是 #emph[XaYaZ] 的使役版本。但实际上我们看到的是 #emph[heXYiZ] 中的动词是主动的，无论它们是否与 #emph[XaYaZ] 中的非宾格动词、#emph[XaYaZ] 中的及物动词交替，还是在 #emph[XaYaZ] 中什么都没有对应。表 4.3a 给出该模板中使役交替的几个例子。许多动词也是使役的但没有交替（如“b”），另一些是非作格的（“c”）。

#tablebox("4.3", [#emph[heXYiZ] 中的交替与无交替], [
#table(
  columns: 7,
  align: (left, left, left, left, left, left, left,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  [], table.cell(colspan: 4)[anticausative/inchoative], table.cell(colspan: 2)[active],
  [], table.cell(colspan: 2)[#emph[niXYaZ]], table.cell(colspan: 2)[#emph[XaYaZ]], table.cell(colspan: 2)[#emph[heXYiZ]],
  [a.], [#emph[nixnas]], [“进入”], [], [], [#emph[hexnis]], [“插入”],
  [], [#emph[notar]], [“留下”], [], [], [#emph[hotir]], [“留下”],
  [], [#emph[nikxad]], [“灭绝”], [], [], [#emph[hekxid]], [“根除”],
  [], [#emph[nitsal]], [“被救”], [], [], [#emph[hetsil]], [“救”],
  [], [#emph[neetsav]], [“变悲伤”], [], [], [#emph[heetsiv]], [“使悲伤”],
  [], [#emph[nexlaʃ]], [“变弱”], [], [], [#emph[hexliʃ]], [“削弱”],
  [], [], [], [#emph[nafal]], [“落下”], [#emph[hepil]], [“掉落”],
  [], [], [], [#emph[kafa]], [“冻住”], [#emph[hekpi]], [“冻结”],
  [], [], [], [#emph[baar]], [“燃烧”], [#emph[hevir]], [“点燃”],
  [], [], [], [#emph[tava]], [“淹死”], [#emph[hetbia]], [“淹没”],
  [], [], [], [#emph[xazar]], [“返回”], [#emph[hexzir]], [“归还”],
  [], [], [], [#emph[jaʃav]], [“坐下”], [#emph[hoʃiv]], [“使坐下”],
  [], [], [], [#emph[paxad]], [“害怕”], [#emph[hefxid]], [“吓唬”],
  [], [], [], [#emph[rakad]], [“跳舞”], [#emph[herkid]], [“使跳舞”],
  [b.], [], [], [], [], [#emph[heʃmid]], [“摧毁”],
  [], [], [], [], [], [#emph[heir]], [“照亮”],
  [], [], [], [], [], [#emph[hevis]], [“击败”],
  [], [], [], [], [], [#emph[hegdir]], [“定义”],
  [], [], [], [], [], [#emph[hezmin]], [“邀请”],
  [], [], [], [], [], [#emph[heka]], [“打击”],
  [], [], [], [], [], [#emph[hesnif]], [“嗅”],
  [], [], [], [], [], [#emph[heflil]], [“使负罪”],
  [c.], [], [], [], [], [#emph[hedrim]], [“向南走”],
  [], [], [], [], [], [#emph[hegzim]], [“夸大”],
  [], [], [], [], [], [#emph[heflig]], [“启航”],
  [], [], [], [], [], [#emph[heria]], [“欢呼”],
  [], [], [], [], [], [#emph[heezin]], [“倾听”],
  [], [], [], [], [], [#emph[hemtin]], [“等待”],
  [], [], [], [], [], [#emph[heskim]], [“同意”],
  table.hline(stroke: 0.75pt),
)
], size: 8.3pt)

该模板主要是主动的，即有一个施事性的外部论元。这种“使役”的确切性质将在第 4.4.1 节勾勒（但不作决定性定义）。

#subsec("4.2.2", [可变交替])

#subsubsec("4.2.2.1", [模式])

希伯来语一般没有所谓可变（“零派生”或“转换”）交替（如英语及物与不及物的 break～break），但 #emph[heXYiZ] 中某些动词例外。其他模板中也有少数例子，包括 atsar“停止”（作为起始通常不如 neetsar 受偏好）、miher“赶快”和 ixer“延迟”，尽管后两个不在我自己的使役词汇中。在 #emph[heXYiZ] 的 550–600 个动词中，500 多个是主动的。本节考察 33 个非主动并经历可变交替的动词。

我再次把“起始”用作描写性术语：#emph[heXYiZ] 中的起始动词是其唯一论元经历了状态变化（或在某一尺度上变化）的动词。“使役”在本节同样是描写性术语，用法等同于“及物”：具有外部论元和内部论元（动词补足语）的结构。两类将在第 4.3 节得到不同分析。交替由 (5) 中的 hefʃir“解冻”示例。该模板中的起始动词都没有反身（施事性）解读。

#exitem("5", [#sublist[#subitem("a", [#gloss((([ha-jaxasim], [ben], [ʃtej], [ha-medinot], [#emph[hefʃir-u]], [axarej], [bikur], [roʃ], [ha-memʃala]), ([the-relations], [between], [both], [the-states], [thawed.#smallcaps[CAUS]-#smallcaps[3PL]], [after], [visit], [head.of], [the-government])), trans: [“总理访问后，两国关系解冻了。”])])#subitem("b", [#gloss((([bikur], [roʃ], [ha-memʃala], [#emph[hefʃir]], [et], [ha-jaxasim], [ben], [ʃtej], [ha-medinot]), ([visit], [head.of], [the-government], [thawed.#smallcaps[CAUS]], [#smallcaps[ACC]], [the-relations], [between], [both], [the-states])), trans: [“总理的访问解冻了两国关系。”])])]])

(6) 给出经历该交替的一些动词例子。即使在起始形式常见的案例中，也能较容易地设置使役语境。完整列表见本节后面。

#exitem("6", [#emph[heXYiZ] 中交替的非作格动词：
#sublist[#subitem("a", [完整交替：heits“加速”、heemik“加深”、heerix“加长”、hekʃiax“使变硬”、hefʃir“解冻”、heʃmin“使变胖”、herza“变瘦”……])#subitem("b", [非作格占优但有使役创新：hesriax“发臭”、hesmil“向左走”、hetsxin“发出刺鼻气味”、herkiv“腐烂”……])#subitem("c", [非宾格占优但有使役创新：heedim“变红”、helbin“变白”、heʃxir“变黑”、hevri“恢复健康”、hexvir“变苍白”、hertsin“变严肃”……])]])

如第 3.2.1.2 和 3.7.1.2 节所述，非宾格判断在希伯来语中可能不稳定：领属与格被 Gafter (2014) 和 Linzen (2014) 批评为诊断显著性而非内部论元身份；VS 次序（在本来是 SVO 的语言中动词—主语次序）也未必可靠地诊断深层非宾格性。不过可以找到在“by itself”和 VS 诊断上表现良好的 #emph[heXYiZ] 非宾格动词，如 (7–8) 所示。Borer (1991: 149) 同样认为 #emph[heXYiZ] 中的起始可以是未作格或非宾格的。因此我假设三种构式（及物、非作格、非宾格）原则上在这个模板中都可能。

#exitem("7", [#emph[heXYiZ] 起始动词与“by itself”。
#sublist[#subitem("a", [#gloss((([ha-glida], [#emph[hefʃira]], [#strong[me-atsma]]), ([the-ice.cream], [thawed.#smallcaps[CAUS]-#smallcaps[F]], [of-herself])), trans: [“冰淇淋自行解冻了。”])])#subitem("b", [#gloss((([ha-tnaim], [le-#emph[hafʃara]], [ba-jaxasim], [hevʃilu-u], [#strong[me-atsmam]]), ([the-conditions], [to-thawing], [in.the-relations], [ripened.#smallcaps[CAUS]-#smallcaps[3PL]], [of-themselves])), trans: [“条件自行成熟到足以让关系回暖。”])])]])

#exitem("8", [#emph[heXYiZ] 起始动词与 VS 次序。不可能有 by-短语。
#sublist[#subitem("a", [#gloss((([#emph[hefʃir-a]], [(#strong[l-i])], [#strong[kol]], [#strong[ha-glida]], [(\*al jedej], [ha-xom)]), ([thawed-#smallcaps[F]], [to-me], [all], [the-ice.cream], [#h(1em) by], [the-heat])), trans: [“（我的）冰淇淋全解冻了（\*因为高温）。”])])#subitem("b", [#gloss((([#emph[hevʃil-u]], [ha-tnaim], [le-hafʃara], [ba-jaxasim], [(\*al jedej], [ha-bikur)]), ([ripened-#smallcaps[3PL]], [the-conditions], [to-thawing], [in.the-relations], [#h(1em) by], [the-visit])), trans: [“条件成熟到足以让关系回暖（\*因为访问）。”])])]])

但像 (6) 中那 33 个词根有什么特殊之处使它们的动词可以交替，另一方面该形态模板又有什么特殊之处允许这些动词交替？令人满意的分析必须回答两个问题：为什么是这些词根，为什么是这个模板。下面提出关于词根的概括，模板的分析在第 4.3.1 节，总结 Kastner (2019) 中的主张。

#subsubsec("4.2.2.2", [起始作为程度达成动词])

在 #emph[hitXaY̯eZ] 中参与可变交替的动词不多。近期文献中有若干估计：Arad (2005) 在其语料库中数出 11 个，Laks (2011) 发现 34 个，Lev (2016) 在考虑许多自然出现但也许虚假的形式的调查中数出 81 个。我的 33 个交替动词细分如下：15 个交替非作格、18 个交替非宾格。我根据参与的交替对它们分类。除非进行可接受度调查，且鉴于我不知道有同等细粒度的可比列表，下面列表反映我自己的直觉。

我尝试在非正式层面识别哪些词根构成参与可变交替的动词，提出基于宽泛词汇语义类别的动词前理论分类，逐步走向“它们都是程度达成动词”这一主张。

表 4.4 列出 #emph[heXYiZ] 中的交替动词。前三行显示只有非作格起始的类别。下一行（颜色变化）显示只有非宾格起始的类别。其他类别中的动词可以是非作格或非宾格的，逐个动词决定。我还列出该模板中是否有词汇语义使其有资格成为该类成员的及物动词。

#tablebox("4.4", [#emph[heXYiZ] 中交替动词的词汇语义类别及及物对照], [
#table(
  columns: 4,
  align: (left, left, left, left,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  [], [非宾格], [非作格], [及物],
  [排放], [—], [hesriax“发臭”、heviʃ“腐烂”、hetsxin“发出刺鼻气味”], [—],
  [速度或方向变化], [—], [#emph[heits] ‘accelerated’, #emph[heet] ‘slowed down’, #emph[hesmil] ‘went left’], [#emph[heziz] ‘moved’, #emph[hotsi] ‘removed’, …],
  [声音变化], [—], [#emph[heriʃ] ‘made loud noise’, #emph[hexriʃ] ‘quieted down’], [#emph[heʃtik] ‘shut up’],
  [颜色变化], [#emph[heedim] ‘reddened’, #emph[helbin] ‘whitened’, #emph[hekxil] ‘became blue’, #emph[hetshiv] ‘yellowed’, #emph[heʃxir] ‘blackened’, #emph[hezhiv] ‘goldened’,], [—], [—],
  [身体功能、形状或外观变化], [#emph[heʃmin] ‘fattened’, #emph[herza] ‘thinned’, #emph[hezkin] ‘grew old’, #emph[hekriax] ‘became bald’, #emph[hevri] ‘became healthy’, #emph[hertsin] ‘became serious’, #emph[hexvir] ‘grew pale’], [#emph[heemik] ‘deepened’, #emph[heerix] ‘lengthened’, #emph[hetser] ‘narrowed’, #emph[hesmik] ‘blushed’], [#emph[hefʃit] ‘undressed’, #emph[henmix] ‘lowered’, #emph[hextim] ‘stained’, …],
  [稠度、味道或气味变化], [#emph[hekʃiax] ‘stiffened’, #emph[hefʃir] ‘thawed’, #emph[hevʃil] ‘ripened’, #emph[hekrim] ‘crusted’], [#emph[hexmits] ‘soured’, #emph[herkiv] ‘rotted’], [#emph[hetsis] ‘fermented’, #emph[heriax] ‘smelled’, #emph[hetpil] ‘desalinated’, #emph[heflir] ‘fluoridated’, …],
  [其他], [#emph[hexmir] ‘deteriorated’], [#emph[hektsin] ‘escalated’], [],
  table.hline(stroke: 0.75pt),
)
], size: 9pt)

从表 4.4 可以得出若干初步概括。例如，颜色变化显然允许起始动词（非宾格）。但存在很大程度的任意性：我们本来也可能期待 (9) 中的形式存在，但事实并非如此。仅凭语义标准不足以预测语言中所有词根的行为。

#exitem("9", [#sublist[#subitem("a", [速度变化：\*hemhir（≮ mahir“快”）。])#subitem("b", [颜色变化：\*hesgil（≮ sagol“紫色”）、\*hektim/\*hextim（≮ katom“橙色”）。])]])

上述类别中的任何词根也不一定派生 #emph[heXYiZ] 中的起始：heziz“移动”是方向变化，heʃtik“闭嘴”是声音变化，henmix“降低”是身体形状变化，但这三个动词（以及许多其他动词）只是使役的，从不是起始的。

近期 Lev (2016) 提出并得到 Kastner (2019) 赞同的一个有洞见的观点是：#emph[heXYiZ] 中的起始是程度达成动词（Dowty 1991; Hay et al. 1999; Rotstein & Winter 2004; Kennedy & Levin 2008; Bobaljik 2012; McNally 2017 等）。它们是像 widen 和 cool 这样从等级形容词派生的状态变化动词。因此它们具有导向可能端点的尺度语义。Lev 的主张是，这恰恰是希伯来语 #emph[heXYiZ] 中起始的统一因素，尽管这不是双向蕴含（并非所有可能的程度达成动词都是该模板中的起始），而且这一概括也不驱动他自己的分析。

它确实在我自己的句法分析中起作用，因为起始从底层形容词（或名词）派生。这一假说涵盖相当多的经验事实，我遵循 Lev (2016) 采纳它。

#subsec("4.2.3", [小结])

总结经验状况：#emph[heXYiZ] 中的动词几乎总是主动的，要么及物要么非作格。它们常常构成其他动词的使役版本。另有几十个动词是程度达成动词，即从底层形容词或名词派生的不及物状态变化动词。

#exitem("10", [关于 #emph[heXYiZ] 的概括
#sublist[#subitem("a", [配置：动词出现在及物和非作格配置中；一小类动词构成非宾格程度达成动词。])#subitem("b", [交替：有些动词是其他模板中动词的使役或主动版本，尤其是 #emph[XaYaZ]。一小类动词在 #emph[heXYiZ] 内部形成可变交替。])]])

#sec("4.3", [Voice+D：一个主动 Voice 中心语])

为了解释这组数据，我提出 Voice+D，它是 Voice 的一个变体，要求在其指示语中合并一个 DP，从而保证外部论元出现。它引入 Agent/Causer 角色，尽管在派生程度达成动词时非宾格也可能。#footnote[再次略去 Agent 与 Causer 的区别，关于后者见第 1.3 节。]

#exitem("11", [Voice+D：
#sublist[#subitem("a", [带 \[+D\] 特征的 Voice 中心语，要求某个元素在其指示语中核查 \[D\] 特征（通常通过合并）。])#subitem("b", [⟦Voice+D⟧ = $cases("λP.P" & "/" "— (v) a", "λP.P" & "/" "— (v) n", "λxλe.Agent(x,e) or λxλe.Causer(x,e)")$])#subitem("c", [Voice+D ↔ #emph[heXYiZ]])]])

#subsec("4.3.1", [句法与语义])

Voice+D 的句法如 (12)，这个中心语强制引入外部论元。在该 DP 合并到 Spec,Voice+D 就足以核查 \[D\] 特征，无论指示语—中心语关系如何形式化。注意我谨慎地说特征必须被核查，而不是某个元素必须合并到指示语中；这是因为接下来对起始的分析。

#exitem("12", [#treebox[#stree(([VoiceP], [DP], ([#h(0.6em) ], [Voice#text(size: 0.72em, baseline: -0.25em)[+D]#linebreak() #emph[he-]], ([vP], ([v], [√#smallcaps[ROOT]], [v]), [(DP)]))))]])

语义中的相关子句是 (11b) 的“别处”情形。由于 Voice+D 的拼出是 #emph[heXYiZ]（据假设），我们预测该模板中所有动词在句法和语义上都会有外部论元。

#exitem("13", [⟦Voice+D⟧ = λxλe.Agent(x,e) 或 λxλe.Causer(x,e)])

正如所见，这一提议足以描写大多数经验图景。它也如预期把 #emph[heXYiZ] 中的使役处理为单小句的“词汇”使役。

但它不足以解释起始，实际上这里出现两个问题：第一，我们必须如何改变对 Voice+D 的定义？第二，为什么独独是这个中心语导致语言中的可变交替？

本节余下部分关注两个问题中的第一个。接下来我提出使役与起始结构不同，呼应 Borer (1991) 的主张：使役从词根派生，而起始从既有形容词或名词派生。#footnote[从跨闪米特语视角看，阿拉伯语“第 9 式”iXYaZZ 动词与 #emph[heXYiZ] 有些平行，尽管阿拉伯语形式完全是非主动的。] 关于为何只有 #emph[heXYiZ] 有可变交替这一更一般的问题留待第 4.4.3 节。

#subsubsec("4.3.1.1", [起始：结构])

作为第一步，我假设 #emph[heXYiZ] 中的起始从不直接从词根派生，而是从底层形容词或名词派生。Borer (1991) 已提出类似主张：使役直接从词根派生，而这些起始从底层形容词派生。正如我在此指出的，起始也可以从底层名词派生：

#exitem("14", [#sublist[#subitem("a", [底层形容词：heedim < adom“红”，heʃmin < ʃamen“胖”。])#subitem("b", [底层名词：heki < ki“呕吐物”，hetsxin < tsaxana“恶臭”。])]])

结构如 (15)，涵盖非作格和非宾格。

#exitem("15", [#treebox[#stree(([VoiceP], [DP#sub[i]​ ], ([#h(0.6em) ], [Voice#text(size: 0.72em, baseline: -0.25em)[+D]#linebreak() #emph[he-]], ([vP], ([v], [v], ([a/n], [√#smallcaps[ROOT]], [a/n])), [(DP)#sub[i]​ ]))))]])

诚然，这一假设在某些情况下在形态音系上有点牵强。#footnote[感谢 Kastner (2019) 的 TLR 审稿人强调这一点。自该文发表以来我在此问题上没有进展。] 例如，动词 heits“加速”可以说并非从名词 teutsa“加速”派生，其词首 /t/ 并未保留。这表明也许应弱化该主张，使某些起始从形容词/名词派生而另一些从词根派生。不过跨范畴派生的强假设带来一些好处：它使我们能用显式统一的结构谈论不同构式；它还允许程度语义……

我的形态语义理论假设所谓 Arad/Marantz 假说，即第一个归类中心语选择词根的意义（见第 3.3.2 节）。如果 (15) 是起始的正确结构，那么我们预测对于参与交替的词根，使役可能有一种起始不共享的意义。这是因为在使役中 Voice+D 离词根足够近以选择特殊意义，而在起始中小 a 或小 n 已经选择了词根的意义。这一预测被涉及 helbin“变白”（隐喻义“洗钱”）的习语 (16) 和 heʃxir“变黑”（隐喻义“玷污”）的 (17) 证实。

#exitem("16", [#sublist[#subitem("a", [使役，字面义： #gloss((([ha-sid], [#emph[helbin]], [et], [ha-kir.]), ([the-lime.plaster], [whitened.#smallcaps[CAUS]], [#smallcaps[ACC]], [the-wall])), trans: [“石灰灰泥把墙刷白了。”])])#subitem("b", [使役，非透明义： #gloss((([sar], [ha-xuts], [#emph[helbin]], [ksafim.]), ([minister], [the-exterior], [whitened.#smallcaps[CAUS]], [moneys])), trans: [“外交部长参与了洗钱。”])])#subitem("c", [使役的被动，保留非透明义： #gloss((([nitan], [ʃe-ha-ksafim], [#emph[hulben-u]], [al jedej], [sar], [ha-xuts.]), ([was.claimed], [#smallcaps[COMP]-the-moneys], [whitened.#smallcaps[CAUS.PASS]-#smallcaps[3PL]], [by], [minister], [the-exterior])), trans: [“据称这些钱由外交部长洗白了。”])])#subitem("d", [起始，只有字面义： #gloss((([ha-ʃtarot], [#emph[helbin-u].]), ([the-bills], [whitened.#smallcaps[CAUS]-#smallcaps[3PL]])), trans: [“钞票变白了。”（不是：“钞票被洗钱了。”）])])]])

#exitem("17", [#sublist[#subitem("a", [使役，字面义： #gloss((([ha-piax], [#emph[heʃxir]], [et], [ha-avir.]), ([the-soot], [blackened.#smallcaps[CAUS]], [#smallcaps[ACC]], [the-air])), trans: [“空气被煤烟熏黑了。”])])#subitem("b", [使役，非透明义： #gloss((([son’e-j], [israel], [menas-im], [#emph[lehaʃxir]], [et], [pane-ha], [ʃel], [medina-t], [israel], [ba-zira], [ha-benleumit.]), ([haters-of], [Israel], [try.#smallcaps[PTCP]-#smallcaps[M.PL]], [to.blacken.#smallcaps[CAUS]], [#smallcaps[ACC]], [faces-#smallcaps[3F]], [of], [state-of], [Israel], [in.the-arena], [the-international])), trans: [“以色列的仇敌试图在国际舞台上让以色列国难堪。”])])#subitem("c", [起始，只有字面义： ?? #gloss((([pane-ha], [ʃel], [ha-medina], [#emph[heʃxir-u]], [axarej], [ha-ʃaarurija], [ha-axrona]), ([faces-#smallcaps[3F]], [of], [the-state], [blackened.#smallcaps[CAUS]-#smallcaps[3PL]], [after], [the-scandal], [the-last])), trans: [（字面义：“在最近的丑闻之后这个国家被弄难堪了”）])])]])

Borer (1991) 提供更多从形容词派生起始的论证，我在第 4.5.5 节审视。

于是 Voice+D 的完整语义如 (18)，在 (18a–b) 中不为起始事件引入致因。

#exitem("18", [⟦Voice+D⟧ =
#sublist[#subitem("a", [λP.P / — (v) a（v 不选择意义）])#subitem("b", [λP.P / — (v) n（v 不选择意义）])#subitem("c", [λxλe.Causer(x,e) 或 λxλe.Agent(x,e)])]])

这一表述仍有几个潜在问题，我在第 4.4.4 节处理。

#subsubsec("4.3.1.2", [起始：推导])

在 Spec,Voice+D 合并 DP 对起始来说不行，因为它们是非宾格的。让内部论元提升到指示语并在那里核查 \[D\] 特征也必须排除，因为 VS 诊断的结果表明至少在某些情况下内部论元必须被允许留在低位 (8)。

为解释这些情况，我改为假设 Voice+D 上的 \[D\] 特征要求在 Agree 下对 phi 特征赋值（Nie 2017; Schäfer 2017）。在指示语—中心语一致下这一赋值直接进行，如所见；但如果该语相中唯一论元是内部论元，就需要另作说明。此时我提出 \[D\] 可以由原地内部论元核查：Voice+D 向上探查其指示语，找不到目标，于是向下探查并由内部论元赋值。关于 Agree 方向的深入讨论见 Béjar & Rezac (2009)、Zeijlstra (2012)、Preminger (2013) 和 Deal (2015) 等。

当前提议对像 (19) 这样的起始例意味着什么、结构如图 4.1：Voice+D 探查其指示语，什么也没找到（图 4.1 ①），于是向下探查，与内部论元 ha-xatul“猫”核查其未赋值 phi 特征（图 4.1 ②）。解释如 (18a)：不引入 Causer。

#exitem("19", [#gloss((([ha-xatul], [#emph[heʃmin].]), ([the-cat], [fattened.#smallcaps[CAUS]])), trans: [“猫变胖了。”])])

#figurebox("4.1", [(19) 中的一致关系], [
#stree(([VoiceP], [①], ([#h(0.6em) ], [Voice#text(size: 0.72em, baseline: -0.25em)[+D]], ([vP], ([v], [v], ([a], [a], [√ʃmn])), [#emph[ha-xatul]#h(0.15em)②]))), grow: 1.55, spread: 0.62, size: 8.2pt, pad: 0.05)
])

因此像 (20) 这样的不合语法情况现在必须被排除。

#exitem("20", [#sublist[#subitem("a", [\* #gloss((([ha-xatul], [#emph[hexnis]]), ([the-cat], [inserted.#smallcaps[CAUS]])), trans: [（字面义：“猫被插入了”）])])#subitem("b", [\* #gloss((([ha-oto], [#emph[hemhir]]), ([the-car], [was.fast.#smallcaps[CAUS]])), trans: [（字面义：“车变快了”）])])#subitem("c", [\* #gloss((([ha-xatul], [#emph[hekpi]]), ([the-cat], [froze.#smallcaps[CAUS]])), trans: [（字面义：“猫冻住了”）])])]])

对 (20a)，没有可被动词化的形容词“inserted”，无法生成起始。在 (20b) 中形容词 mahir“快”确实存在，但由于某种任意空缺，一般不能在 #emph[heXYiZ] 中实例化，如第 4.2.2.2 节所述（或者至少，在没有更有原则的解释时我假设这是任意空缺）。

最后，(20c) 不是可能的起始，尽管存在底层形容词 kafu“冻住的”。这里可以追求若干可能解释。一种是 freeze 在希伯来语中不是程度达成动词，因此该形容词不是结构的可能输入。另一种解释沿着超语法的范式压力：一个（不交替的）起始冻结动词已存在于另一模板：#emph[XaYaZ] 中的 kafa“冻住”。在这方面我应注意，说话者确实会避开 #emph[heXYiZ] 来表示某些起始，把它们实例化在其他更典型的非主动模板中：#emph[hitXaY̯eZ] 中的 hitarex“变长”而不是 heerix，hizdaken“变老”在 #emph[hitXaY̯eZ] 中……

不用说，关于使役和起始采用不同派生策略的强主张有待更精细的语义分析。正如 Kastner (2019) 的一位审稿人指出的，在 (5) 中动词 hefʃir 意为“解冻”，即变暖，而底层形容词 poʃer 意为“微温”，即不暖。然而起始并不表示“变微温”。动词与形容词之间的另一不一致见 heʃmin“变胖”，它不蕴含其论元变成 ʃamen“胖”。关于相关尺度与蕴含的重要讨论见 Borer (1991)，我将在讨论替代方案时谈到。

形式分析就位后，在转向更一般讨论之前，我先充实本章的形态音系部分，包括为什么可变交替特别用 Voice+D 形成的问题。

#subsec("4.3.2", [音系])

(11) 中给出的基本词汇项如下：

#exitem("21", [Voice+D ↔ #emph[heXYiZ]])

用 #emph[heXYiZ] 作为拼出 Voice+D 的词汇项是对更细致形态音系的简写。这里从 Kastner (2019) 改编一个示例推导。我对比 3SG.M.Past 形式和带词缀及不同词干元音的 1SG.Past 形式。

#exitem("22", [#sublist[#subitem("a", [hevʃ#emph[il]“他成熟了”])#subitem("b", [hevʃ#emph[al-ti]“我成熟了”])]])

相关词汇项：

#exitem("23", [#sublist[#subitem("a", [√bʃl ↔ bʃl])#subitem("b", [Voice+D ↔ $cases("he,a" & "/ T\[1st\] —", "he,i")$])#subitem("c", [1SG ↔ ti / — Past])#subitem("d", [3SG ↔ ∅ / — Past])]])

循环推导：

#exitem("24", [#sublist[#subitem("a", [hevʃil“他成熟了”：\[T\[Past,3SG.M\] \[Voice+D \[v √bʃl\]\]\] 循环 1（VoiceP）：he-vʃil；循环 2（TP）：∅-hevʃil ⇒ hevʃil])#subitem("b", [hevʃ#emph[alti]“我成熟了”：\[T\[Past,1SG\] \[Voice+D \[v √bʃl\]\]\] 循环 1（VoiceP）：he-vʃal；循环 2（TP）：ti-hevʃal ⇒ hevʃalti])]])

关于各种额外的循环与异形预测见所引著作。

#sec("4.4", [使因与交替])

本节包含若干关于使役交替的一般要点。第 4.4.1 节讨论一般意义上的使因中的有标记性，特别是就 Voice 中心语而言。第 4.4.2 节指出 Voice+D 的能产性，第 4.4.3 节回到可变交替。第 4.4.4 节概述推广该解释的一种可能方式。关于希伯来语中使因的近期概念化方式，见 Bar-Asher Siegal & Boneh (2019)。

#subsec("4.4.1", [使因中的有标记性])

回想我们一直假设的反使役交替基础。（有标记的）反使役和（无标记的）使役共享一个共同基础，形式上是 vP。这个短语是事件性的谓词，Voice 可以向其添加外部论元（Schäfer 2008; Alexiadou et al. 2015）(25)。

#exitem("25", [#sublist[#subitem("a", [Mary Voice \[vP 打破了玻璃杯\]。])#subitem("b", [∅ Voice−D \[vP 玻璃杯破了\]。])]])

考虑三价提议，Voice+D 与未指定 Voice 应有何不同、为什么？如果 Voice 允许语法添加外部论元，那么额外装置 Voice+D 还剩下什么可做？设想 (26)。

#exitem("26", [Mary Voice+D \[vP 打破了玻璃杯\]。])

由于就允准指示语而言未指定 Voice 和 Voice+D 的句法行为相同，本节讨论所得使役动词的语义差异。具体而言，我提出 Voice-使役比 Voice+D-使役更透明，后者的形态有标记性反映某种语义有标记性或不透明性。Voice+D 使役就是 Fodor (1970)、Miyagawa (1998) 和 Harley (2008) 意义上的词汇使役：不是通过使役化既有动词而派生的及物动词。我们来看看把它们与“常规”使役或及物动词对比意味着什么。对希伯来语而言，这意味着把 #emph[XaYaZ] 中的使役与 #emph[heXYiZ] 中的使役对比。

#subsubsec("4.4.1.1", [基本交替与有标记交替])

为具体起见，我们给两种交替起表 4.5 中的名字。主张将是：有标记交替不仅在形态上有标记，在语义上也有标记——词汇使役，即不透明的使役。

#tablebox("4.5", [两种基本交替类型], [
#table(
  columns: 4,
  align: (left, center, center, center,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  [], [反使役], [使役], [使役],
  [Voice−D], [Voice], [Voice], [Voice+D],
  [Marked alternation], [—], [Voice], [Voice#text(size: 0.72em, baseline: -0.25em)[+D]],
  table.hline(stroke: 0.75pt),
)
], size: 9pt)

很少当代工作在一般论元结构交替理论中深入分析使役交替；这类工作通常借鉴像日语（Jacobsen 1992）这类类型上与印欧语不同的语言。Alexiadou et al. (2015: 62fn) 推测有标记使役应蕴含题元/主动 Voice（即使不是句法的也是语义的），但据我所知没有形式理论探讨过有标记反使役与有标记使役并存的含义。

第一个问题问这两种交替有多普遍。基本交替在第 3.3 节已详细讨论。有标记交替的各种例子已在表 4.2 和 4.3b 给出。在我数据库中 300 多对 #emph[XaYaZ]–#emph[heXYiZ] 交替里，有 64 个显示有标记交替。

第二个问题是两种交替的语义是否有差别，这里我相信基本交替更透明。问题是可预测性：给定反使役变体，我们能否预测使役变体的意义？在基本交替中答案通常是肯定的，就像英语中典型的 break-break 和 open-open 例子。上面已给几个例子，(27) 展开一个：

#exitem("27", [#sublist[#subitem("a", [nixtav“被写下”：某 DP 的书写事件，未指定 Causer；或有隐含 Agent 的被动解读。])#subitem("b", [katav“写下”：某 DP 的书写事件，外部论元在句法中指定并解释为 Agent。])]])

我提出基本交替的使役变体引入直接 Causer（Bittner 1999; Kratzer 2005），而有标记交替中的外部论元限制较少。#footnote[Doron (2003) 表达了类似直觉，其中关于模板意义的最强主张仅限于一个词根在两个模板间交替的情形。] 对有标记使役，(28) 中的非正式表述目前够用（下面我回到这些情况下是否甚至存在书写事件的问题）：

#exitem("28", [hextiv“口述”：某 DP 的书写事件，外部论元在句法中指定并理解为（间接）Causer。])

在句法方面，这些构式似乎没有差别。无标记使役有常规的单事件解读，不能被冲突的时间状语修饰，并有“again”的两种基本解读（Stechow 1996）。

#exitem("29", [学生们写下了题目清单（\#但不是他们自己写的）。
#sublist[#subitem("a", [可表示：学生们自己写了清单。])#subitem("b", [不能表示：付钱让某人在线替他们写清单。])]])

#exitem("30", [\* #gloss((([ha-talmidim], [#emph[katv-u]], [etmol], [et], [ha-nosim], [maxar]), ([the-students], [wrote-#smallcaps[3PL]], [yesterday], [#smallcaps[ACC]], [the-topics], [tomorrow])), trans: [（字面义：“学生们昨天写了东西，以便明天得到题目清单”）])])

#exitem("31", [学生们又写下了题目清单。
#sublist[#subitem("a", [可表示：学生们写下了一份已经存在的清单。])#subitem("b", [可表示：学生们在之前已写过一次之后又写下了清单。])#subitem("c", [不能表示：某人#sub[i]​ 已经写下了题目清单，现在学生们让某人#sub[i/j]​ 再写一次清单。])]])

有标记使役表现相同：单事件解读、无冲突时间状语、同样的“again”解读。

#exitem("32", [老师（向学生们）口述了题目清单（\#一言不发地）。
#sublist[#subitem("a", [可表示：老师念出清单，学生们写下来。])#subitem("b", [不能表示：他威胁地站在学生面前直到他们开始写。])]])

#exitem("33", [\* #gloss((([ha-more], [#emph[hextiv]], [etmol], [et], [ha-nosim], [(la-talmidim)], [maxar]), ([the-teacher], [dictated], [yesteday], [#smallcaps[ACC]], [the-topics], [to.the-students], [tomorrow])), trans: [（字面义：“老师昨天念出清单，好让学生们明天写下来”）])])

#exitem("34", [老师（向学生们）又口述了题目清单。
#sublist[#subitem("a", [可表示：老师口述/写了一份（别人）已经口述/写过的清单。])#subitem("b", [可表示：老师在之前已口述/写过一次后又口述/写了清单。])#subitem("c", [不能表示：某人#sub[i]​ 已经口述/写过清单，现在老师让某人#sub[i/j]​ 再写/口述一次。])]])

因此这些结构几乎相同，唯一差别是 Voice 上的特征（除了外部论元的身份）。

#exitem("35", [#sublist[#subitem("a", [#gloss((([ha-talmidim], [#emph[katv-u]], [et], [ha-nosim.]), ([the-students], [wrote-#smallcaps[3PL]], [#smallcaps[ACC]], [topics])), trans: [“学生们写下了题目清单。 ”\[students\] \[Voice \[√WROTE \[topics\]\]\]])])#subitem("b", [#gloss((([ha-more], [#emph[hextiv]], [et], [ha-nosim], [(la-talmidim).]), ([the-teacher], [dictated], [#smallcaps[ACC]], [topics], [to.the-students])), trans: [“老师（向学生们）口述了题目清单。”\[teacher\] \[Voice+D \[√WROTE \[topics\]\]\]])])]])

在基本交替中，给书写添加 Causer 会立即确定书写者。但添加有标记 Causer 会略微改变事件：严格说来老师并不引起书写发生，而是口述事件的 Causer，该事件本身导致题目被写下。

类似模式可见于 neexal“被吃”：基本变体 axal 意为“吃”，有标记变体 heexil (et) 意为“喂（某人某物）”。为什么是这个意义而不是“使某人吃”？不同种类的事件（喂食与使吃）也意味着吃者位置不同：基本变体中作主语，有标记变体中作宾语。

#exitem("36", [#sublist[#subitem("a", [#gloss((([beki], [#emph[axl-a]], [uxmanjot.]), ([Becky], [ate-#smallcaps[F]], [blueberries])), trans: [“Becky 吃了蓝莓。”\[#strong[Becky]\] \[Voice \[√ATE \[blueberries\]\]\]])])#subitem("b", [#gloss((([ima], [#emph[heexil-a]], [et], [beki], [(uxmanjot).]), ([mom], [fed#smallcaps[-F]], [#smallcaps[ACC]], [Becky], [blueberries])), trans: [“妈妈喂了 Becky（蓝莓）。”\[mom\] \[Voice+D \[√ATE \[#strong[Becky]\]\]\]])])]])

这一对比说明当前系统中句法的限度：它可以严格规定哪些元素去哪里，但结构本身并不由语义或词汇语义考虑驱动。

表 4.6 再给出有标记交替的几个例子，表明有标记变体的“使役”关系的确切类型并不统一。#footnote[词根的词汇语义可能对有标记交替中的使因类型有所影响，我把这个问题留作开放。关于以 #emph[XaYaZ] 形式是消费动词还是心理动词为基础的解释，见 Doron (2003: 44)，其建立在 Cole & Sridhar (1977) 之上。] 我们已经看到 a 行和 c 行的不同意义。

#tablebox("4.6", [#emph[heXYiZ] 中的交替类型], [
#table(
  columns: 9,
  align: (left, left, left, left, left, left, left, center, center,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  table.cell(colspan: 7)[], [Make O V], [Make O be V-ed],
  [a.], [#emph[neexal]], [“被吃”], [#emph[axal]], [“吃”], [#emph[heexil]], [“喂”], [✓], [✗],
  [b.], [#emph[nilbaʃ]], [“被穿”], [#emph[lavaʃ]], [“穿”], [#emph[helbiʃ]], [“打扮”], [✓], [✗],
  [c.], [#emph[nixtav]], [“被写下”], [#emph[katav]], [“写下”], [#emph[hextiv]], [“口述”], [✗], [✓],
  [d.], [#emph[nikra]], [“被读”], [#emph[kara]], [“读”], [#emph[hekri]], [“朗读”], [✗], [✓],
  [e.], [#emph[nidxak]], [“被推到一边”], [#emph[daxak]], [“推”], [#emph[hedxik]], [“压制”], [✗], [✓],
  [f.], [#emph[nilxats]], [“被压”], [#emph[laxats]], [“压”], [#emph[helxits]], [“施压”], [✗], [✓],
  [g.], [#emph[nextam]], [“被签署”], [#emph[xatam]], [“签署”], [#emph[hextim]], [“使签署”], [✓], [✓],
  [h.], [#emph[nidgam]], [“被抽样”], [#emph[dagam]], [“抽样”], [#emph[hedgim]], [“示范”], [✗], [✗],
  [i.], [#emph[niklat]], [“被接受”], [#emph[kalat]], [“接受”], [#emph[heklit]], [“记录”], [✗], [✓?],
  [j.], [#emph[nisgar]], [“关闭”], [#emph[sagar]], [“关闭”], [#emph[hesgir]], [“引渡”], [✗], [✓?],
  table.hline(stroke: 0.75pt),
)
], size: 8.3pt)

最后 h–j 行的例子特别能说明问题：“引渡某人”绝不是“关闭他们”的明显语义扩展。可以找到更多这类例子，其中基本交替项有可预测语义而有标记项没有。

在讨论这些差异的后果之前，应注意一个可能的反对意见。有标记使役的解读可能如此广泛地不同于基本变体，这可以被当作反对把它们视为共享同一抽象词根的论据。也就是说，我们凭什么认为“关闭”和“引渡”共享同一词根？这不是把其假定的共享语义拉得太薄了吗？我相信从本书以及更直接处理词根的工作中浮现的整体图景是：我们确实要假设抽象词根，但要更具体地说明它们的共享意义是什么以及在何种情况下可以变化。相关讨论另见 Kastner & Tucker (submitted)。

然而更具体地，我们可以从缺乏成对词来论证：#emph[niXYaZ] 中没有与 #emph[heXYiZ] 交替的额外动词。也就是说，假设 nikra“被读”和 kara“读”从 √krj1 派生，而 hekri“朗读”从同音词根 √krj2 派生；类似地假设 nisgar“关闭”和 sagar“关闭”从 √sgr1 派生，而 hesgir“引渡”从 √sgr2 派生，所有不可预测的使役变体皆如此。若是这样，我们应当假定 √krj2 和 √sgr2 也能与其他功能中心语一起实例化，例如与 Voice−D 一起在 #emph[niXYaZ] 中造出反使役。但事实并非如此：没有 \#nikra“被朗读”与 hekri 交替。

我初步得出结论：在常规（直接）使因已由 Voice 触发的那些情况下，Voice+D 调用某种间接的使因概念。但为什么会这样？

#subsubsec("4.4.1.2", [Voice 中心语中的有标记性])

迄今的观察把我们带到 (37) 中提出的使役标记概括。

#exitem("37", [及物性交替的使役概括：如果一种语言既有反使役标记又有使役标记：
#sublist[#subitem("a", [反使役交替是透明的。])#subitem("b", [使役交替不是（它是间接的、词根特异的）。])]])

如果更仔细考察其他语言发现类似模式，我不会惊讶。例如在法语中，前缀 a- 和 en- 常被描述为具有一般“及物化”或“使役”功能（Junker 1987）。在某些情况下，尤其是名词派生和形容词派生的情况，无前缀反使役动词与有前缀使役动词之间的交替是透明的 (38a)。但并不总是如此：在 (38b) 中无前缀动词是活动，有前缀动词是及物的（带必选反身标记），但严格说来并不表示“使自己飞”或“自己飞”。更引人注目的是 (38c)，有前缀版本……

#exitem("38", [法语（Junker 1987）
#sublist[#subitem("a", [faiblir“变弱” ∼ #strong[affaiblir]“削弱某人”])#subitem("b", [voler“飞” ∼ s’#strong[envoler]“起飞”])#subitem("c", [fermer“关闭” ∼ #strong[enfermer]“监禁、锁起来”])]])

把这些前缀分析为 Voice 中心语（甚至 Voice+D）很诱人，但这个想法超出当前工作范围。我们看到的是，有标记形式与无标记形式之间并不存在透明的“使因”关系，无论怎样定义。

使役标记的讨论将以考察 (37) 能否直接从我们的理论假设推导出来结束。我相信可以。具体而言，这一概括直接来自及物性交替的一般分层路径。如果核心 vP 已有使役成分，那么不添加外部论元的含义就很清楚：那就是反使役交替项。添加外部论元如上所述相当于引入最直接的 Causer。这就推导出 (37a)。

假设有一个使因事件 (39)：

#exitem("39", [#treebox[#stree(([vP], [v], [DP]))]])

不添加 Causer 很容易 (40)：

#exitem("40", [#treebox[#stree(([VoiceP], [Voice#text(size: 0.72em, baseline: -0.25em)[−D]], ([vP], [v], [DP])))]])

对 (37b)，我需要假设用不同 Voice 中心语派生的结构会有不同意义，也许通过某种经济原则。于是各种外部论元可以与不同使因事件相配：

#exitem("41", [#treebox[#stree(([VoiceP], [DP#sub[1]​], ([#h(0.6em) ], [Voice], ([vP], [v], [DP])))) #stree(([VoiceP], [DP#sub[2]​], ([#h(0.6em) ], [Voice#text(size: 0.72em, baseline: -0.25em)[+D]], ([vP], [v], [DP]))))]])

如果 Voice+D 是有标记的中心语，只有在一种语言已有未指定 Voice 后才出现在该语言清单中（另见第 6 章），这个结果就说得通。换言之，两个中心语处于蕴含关系，我们不期待发现一种有 Voice+D（和 Voice−D）却没有 Voice 的语言。

另一方面，不可能有各种不同的“缺乏外部论元”。这一点带给我们一个新预测：一种特定类型的论元结构三元组应当极为罕见，甚至不可能。

#exitem("42", [论元结构交替的三元组预测：如果一种语言既有反使役标记又有使役标记：
#sublist[#subitem("a", [这种形式的三元组可能：\[有标记#strong[非宾格] ∼ 无标记使役 ∼ 有标记使役\]])#subitem("b", [这种形式的三元组将不可能：\[有标记#strong[非宾格] ∼ 无标记非宾格 ∼ 有标记使役\]])]])

我们已在表 4.6 中看到 (42a) 预测存在的三元组例子。像 (42b) 那样的则难找得多。表 4.7 中的两个三元组可以说存在于希伯来语中。

#tablebox("4.7", [希伯来语中潜在的交替三元组], [
#table(
  columns: 5,
  align: (left, left, left, left, left,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  [], table.cell(colspan: 2)[√xrv], table.cell(colspan: 2)[√ʃlm],
  [#emph[niXYaZ]], [#emph[nexrav]], [“变成废墟”], [#emph[niʃlam]], [“得出结论”],
  [#emph[XaYaZ]], [??#emph[xarav]], [“变成废墟”], [??#emph[ʃalam]], [“变完整”],
  [#emph[heXYiZ]], [#emph[hexriv]], [“拆毁、变成废墟”], [#emph[heʃlim]], [“与某人和好”],
  table.hline(stroke: 0.75pt),
)
], size: 9pt)

两种情况下 #emph[XaYaZ] 形式都是古旧的，在当代口语中只存在于少数固定习语中（如果还存在的活）。说话者似乎更偏好 #emph[niXYaZ] 形式作反使役，与 (42) 一致。

在希伯来语之外，据报道亚齐语有无标记反使役和额外的有标记反使役（Ko 2009）。有趣的是，后一个有标记反使役看起来是从有标记使役派生的。因此我把 (37) 的概括和 (42) 的预测作为有待更仔细跨语言工作检验的主张提出。

#subsec("4.4.2", [能产性])

关于 Voice+D 语义灵活性的另一点涉及其能产性。#emph[heXYiZ] 是一个能产的使役模板，说话者可以即兴创新形式（Lev 2016）。例如动词 taka“卡住”在 #emph[XaYaZ] 中是普通及物动词，但 (43) 的在线评论在 #emph[heXYiZ] 中创新了 hetkia（大概为了文学或幽默效果）。文章讲的是一辆过山车在周六（规定的休息日）行驶中途卡住，把乘客困了将近一小时。

#exitem("43", [“你们怎么不明白，过山车也想守安息日，休息了 40 分钟……”（希伯来语例子见原文）])

更多例子见 Lev (2016)。

在这些情况下，对使因事件的种类没有强预测；我的预期是不同种类的使因都可能，正如表 4.6 的例子那样。这似乎是对的。来自 xaʃad“怀疑”的动词 hexʃid 在两种解读中都有 attest：(44) 的“被怀疑”“被变成嫌疑人”，以及 (45) 的“使 X 怀疑某事”。

#exitem("44", [使 O 被 V（变成嫌疑人）
#sublist[#subitem("a", [#gloss((([be-tviat-am], [toanim], [ha-ʃnaim], [ki], [gilboa], [#emph[hexʃid]], [et], [deri], [be-retsixat-a], [ʃel], [ester], [verderber]), ([in-lawsuit-theirs], [claim], [the-two], [that], [Gilboa], [suspect.#smallcaps[CAUS]], [#smallcaps[ACC]], [Deri], [in-murder-hers], [of], [Esther], [Verderber])), trans: [“二人在诉讼中声称 Gilboa 把 Deri 变成了 Esther Verderber 谋杀案的嫌疑人。”])])#subitem("b", [#gloss((([ha-seruv], [#emph[hexʃid]], [et], [netanjahu], [ve-sar-av], [ha-krovim], [ki], [retson-am], [litol], [le-atsmam], [samxut], [al], [jexudit,], [ve-lo], [linhog], [bi-ʃkifut.]), ([the-refusal], [suspect.#smallcaps[CAUS]], [#smallcaps[ACC]], [Netanyahu], [and-ministers-his], [the-close], [that], [will-theirs], [to.take], [to-themselves], [authority.of], [superior], [unique], [and-#smallcaps[NEG]], [to.behave], [in-transparency])), trans: [“这一拒绝让人怀疑 Netanyahu 及其最亲密的部长们希望利用独特权力，而不是透明行事。”])])]])

#exitem("45", [使 X 动词（使某人怀疑某事、使某人起疑）
#sublist[#subitem("a", [#gloss((([ʃalom], [lifnej], [beerex], [5], [elef], [hexlaf-ti], [galgalʃ], [kolel], [ʃarʃeret], [(z750], [2010)], [ve-ha-mexir], [ʃe-kibalti], [ktsat], [#emph[hexʃid]], [ot-i]), ([hello], [before], [about], [5], [thousand], [changed-#smallcaps[1]], [sprocket], [including], [chain], [(z750], [2010)], [and-the-price], [that-I.got], [a.little], [suspect.#smallcaps[CAUS]], [#smallcaps[ACC]-me])), trans: [“你好，我大约五年前换了齿轮和链条（z750 2010），得到的价格让我有点起疑。”])])#subitem("b", [#gloss((([galaj], [ha-mataxot], [lo], [hetria], [u-vexol zot], [ha-falestini], [#emph[hexʃid]], [et], [loxamej], [miʃmar ha-gvul]), ([detector], [the-metal], [#smallcaps[NEG]], [warn], [and-nevertheless], [the-Palestinian], [suspect.#smallcaps[CAUS]], [#smallcaps[ACC]], [warriors.of], [the Border Patrol])), trans: [“金属探测器没有发出任何警告，但尽管如此，那名巴勒斯坦人还是引起了边防巡逻士兵的怀疑。”])])]])

这些例子确认有标记使役交替存在清楚的组合差异：由 Voice/Voice−D 构建的形式是透明的，而由 Voice+D 构建的形式是有标记的。

#subsec("4.4.3", [可变交替])

Voice+D 的主要特征被假定为保证外部论元的可用性；换言之，如果事件有状态变化语义即内部论元，及物构式就是可能的。回顾可变交替，我尚未发现任何使役占优而起始是晚近创新的交替；也没有 #emph[heXYiZ] 中没有使役对应项的起始。我认为这些发现体现了 Voice+D 固有的使役意义：即使起始动词已经产生，当代用法绝大多数倾向于在这个模板中创造使役动词，而非其他种类动词（Laks 2014）。

让我们继续假设 #emph[heXYiZ] 中的起始形成过程是能产的，如 Lev (2016) 所论证，而不仅仅是例外清单（大多数文献隐含如此，Doron 2003 除外，将在第 4.5.3 节讨论）。那么当说话者为其形容词派生或名词派生动词选择构式时，他们可能选择 Voice+D，因为这个结构保证可以添加外部 Causer（应记住 #emph[hitXaY̯eZ] 是新颖派生形式更能产的模板，如 Laks 2011）。这也许就是为什么它是唯一与可变交替兼容的中心语。

整体分析的一个后果是，它允许我们形式地陈述使役与起始在论元分布上的差异。我提出一旦结构包含更深嵌入的 a/n 节点，v 离词根太远，无法陈述特定选择要求。这一想法得到英语 -en 行为的潜在佐证。#footnote[感谢 Jim Wood 指出这一观察。] 正如 Harley (2009) 指出的，英语动词化后缀如 -ify、-ize、-ate 可以派生一律非宾格（如 oscillate）、一律非作格（如 deteriorate）或可变的动词（如 activate），但 -en 动词总是可变的。

#subsec("4.4.4", [推广到 Pred/i\*])

在转向上述模式的替代解释之前，我想简要考虑上述解释的一个变体（Jim Wood 于 2019 年 11 月 p.c. 建议）。直觉是：#emph[heXYiZ] 中派生起始的中心语不是 Voice+D 本身，而是述谓中心语 Pred 的一个变体，Pred 本身是 i\* 的另一个标签（一个广义论元引入者，我将在第 7.2 节讨论）。

形式分析基于述谓中心语 Pred 的概念，它在文献中以各种方式被调用。由于细节对这段简短讨论不重要，我只指出 Bowers (1993)、Bowers (2001) 作为一个有影响的解释，Matushansky (2019) 作为近期回应。

按照 Pred 替代方案，至少这个模板中名词派生和形容词派生动词是用 Pred+D 派生的。使役将具有 (46) 的结构，非宾格具有 (47) 的结构：内部论元在 Spec,PredP 引入，PredP 随后嵌入 Voice 之下。

#exitem("46", [#treebox[#stree(([VoiceP], [DP], ([#h(0.6em) ], [Voice#text(size: 0.72em, baseline: -0.25em)[+D]], ([vP], [v], ([PredP], [DP], ([#h(0.6em) ], [Pred#text(size: 0.72em, baseline: -0.25em)[+D]], [#emph[aP]#linebreak() red]))))))]])

#exitem("47", [#treebox[#stree(([VoiceP], [Voice], ([vP], [v], ([PredP], [DP], ([#h(0.6em) ], [Pred#text(size: 0.72em, baseline: -0.25em)[+D]], [#emph[aP]#linebreak() red])))))]])

如果假设这一分析，我们就可以把 Pred+D 换成广义的 i\*#sub[\[+D\]]，其拼出应与 Voice+D 相同；同样见第 7.2 节。

有强烈理由采纳或拒绝这一提议吗？一方面，我们现在解释了为什么嵌入的 n 和嵌入的 a 都使 #emph[heXYiZ] 具有非主动语义；(11) 和 (18) 的表述使这看起来像偶然。Pred 分析还意味着 Voice+D 不再需要同时看见 v 和 (15) 中嵌入的 a/n，这在局部性约束方面是个成问题的状况。

另一方面，主要担忧是与额外中心语（此处是 Pred）相关的组合爆炸：未指定 Pred 和 Pred−D 呢？Pred−D 的证据难以建立，尽管 Jim Wood（p.c.）提出像 The wizard turned invisible to avoid being detected 或 The fish turned red to impress its mate 这样的构式可能是图形反身的形容词性对应项（第 3.2.2 节），至少在英语中如此。

此外，Pred+D 将需要在跨越介入的 Voice 中心语时受 T 的形态条件化。但这个问题对 p−D 已经出现，如第 3.4.2 节所讨论。因此这一分析可能值得追求。

#sec("4.5", [替代解释])

本节关注若干竞争性分析，旨在解释 #emph[heXYiZ] 中动词的行为，主要集中于起始交替。除此之外，Lev (2016) 勾勒了一种理论，其中可变动词比其他动词施事性更低，这一主张可以解释为什么 heet“减速”可能而 \*hemhir（来自“快”）不行。但这个想法无法扩展到解释仅最小差异的 heits“加速”的存在，因此搁置。

我从一个一般性问题开始：应当如何处理交替？这个问题在某种意义上把前三四章的线索联系起来，然后再谈关于 #emph[heXYiZ] 的更具体要点。

#subsec("4.5.1", [交替存在于何处？])

正如我试图阐明的，在当前提议下，不存在反使役动词从使役动词派生、或使役动词从起始动词派生的形式方式（Schäfer 2008）。只有不同的 Voice 中心语可以与核心 vP 合并。与这一路径相对，闪米特语（及其他语言）论元结构交替的传统观点假设一个模板中的动词从另一模板中的动词派生或可能派生。

Arad (2005) 的独特之处在于使这样的理论在形式上显式且内部一致。精确的表述使我们能看清这种路径的优缺点。其中一些已在第 3.9.2 节提到；其他见 Kastner & Tucker (submitted)。我将再次援引她的分析，以进一步解释交替——或被感知的交替——在不同理论中如何运作。

如第 3.9.2 节所述，Arad (2005) 假设交替发生在特定模板之间，如下列变位类（Arad 2005: 226）。与 #emph[heXYiZ] 相关的已突出。

#exitem("48", [#sublist[#subitem("a", [变位类 1：#emph[niXYaZ] → #emph[XaYaZ]])#subitem("b", [变位类 2：#emph[XaYaZ → heXYiZ]])#subitem("c", [变位类 3：#emph[niXYaZ → heXYiZ]])#subitem("d", [变位类 4：#emph[hitXaY̯eZ] → #emph[XiY̯eZ]])#subitem("e", [变位类 5：#emph[hitXaY̯eZ] → #emph[XiY̯eZ]])#subitem("f", [变位类 6：#emph[heXYiZ → heXYiZ]])]])

需要三个变位类，因为 #emph[heXYiZ] 表面上与另外三个模板交替：#emph[XaYaZ]、#emph[niXYaZ] 和 #emph[heXYiZ] 本身。例如 nirdam“睡着了”与 herdim“使某人入睡；麻醉”交替，实例化 (48c)。

与 #emph[heXYiZ] 相关的拼出规则在 (49) 中突出。用散文说：如果是类 2，起始是 #emph[XaYaZ]，使役是 #emph[heXYiZ]。如果是类 3，起始是 #emph[niXYaZ]，使役是 #emph[heXYiZ]。如果是类 6，起始是 #emph[heXYiZ]，使役也是 #emph[heXYiZ]。如果词根不参与交替，则 #emph[heXYiZ] 中的动词可以拼出无标记 v、起始 v 或使役 v（但不是状态 v）。

#exitem("49", [Arad (2005: 230) 中的分布式变位附加符号：])

在三价理论中这些机制都不需要。交替是描述一个给定核心 vP 与未指定 Voice 组合时相对于 Voice−D 和 Voice+D 发生什么的一种直觉方式。

重要的是，我并不是声称当前理论消除了 Arad 理论的所有特异性列举。如全书所强调的，所有理论都需要在某个层面上列出哪些词根能与哪些功能中心语/模板组合。但我希望清楚为什么三价理论更可取：除了我提出的经验论证之外，整体语法图景更精简、更少规定，也更符合我们对非闪米特语的理论。

使用变位类的理论需要指涉无声的 v 风味（而我提出的元素都是显性的）。它也可以编码几乎任何交替，这也许过于强大，但确实免除了理论担忧个体中心语组合的问题，就 Voice+D 的行为而言可能是相对三价理论的一个优点。具体而言，我的解释没有原则性的答案回答为什么 Voice+D 不能附着到 \[√ACTION vP\]——这是可能的，但我并不声称有任何模板实例化这一组合。一个可能答案是像 \[Voice+D \[√ACTION vP\]\] 这样的结构只蕴含施事解读，而 Voice……

#subsec("4.5.2", [增加的结构])

另一种替代观点可能反驳说 Voice+D 不存在。按此观点，#emph[heXYiZ] 中的动词不是用 Voice+D 派生，而是在常规主动 Voice 之上添加额外结构。

让我简要勾勒这样的分析会是什么样。该结构大概由某个更高的使役中心语组成，也许是另一层 Voice。#footnote[关于用 Voice-over-Voice 派生分析性使役的想法变体，见 Blanco (2011)、Harley (2013)、Harley (2017) 和 Nie (2020)。] 虽然这个想法有理论前景，但有几点理由使我认为它不适合希伯来语数据，涉及在音系和句法—语义上的错误预测。

第一，Voice+D 似乎与其他 Voice 中心语（未指定 Voice 和 Voice−D）一样融入形态音系系统。特别是 Kastner (2019) 的分析表明 Voice+D 的拼出受与 Voice 和 Voice−D 相同的局部性约束。把 Voice+D 拆成两层 Voice 会破坏这些局部性关系，从而在音系组件作出错误预测。

第二，这种路径会把 #emph[heXYiZ] 当作直接的“make”分析性使役。这对该模板中的非作格和非宾格动词显然错误，因为它忽略了该模板中的使役是“词汇的”这一事实，如第 4.4.1 节所讨论。

第三，假设另一个 Voice 中心语可以加到 VoiceP 会作出错误预测： #emph[XaYaZ] 中的及物动词和 #emph[heXYiZ] 中的使役动词将有相同的内部论元。这又不对，如第 4.4.1 节所见。

第四，在第 5.1 节我将讨论被动如何通过额外中心语 Pass 派生。如那里所解释，Pass 只能附着到 Voice+D 或 Voice+√ACTION，而不能附着到单独的 Voice。如果我们假设 Voice+D 实际上是 Voice+Voice，就需要对被动态化的配置作额外规定。最后一个问题并非不可克服，但会使理论复杂化。

#subsec("4.5.3", [caus 与存在封闭])

另一类替代分析主要关注第 4.2.2 节的起始。该分析会在 Spec,Voice+D 中设定一个无声的一般性 Causer。Doron (2003: 61) 的分析——在很多方面是本书理论的先驱——假设使役中心语 CAUS 产生 #emph[heXYiZ]。Doron (2003) 系统的问题是，如果这些动词用 CAUS 而非中动中心语 MID 派生，我们就无法解释它们的非宾格性。

结果，Doron (2003: 62) 必须得出结论：“x reddened 等价于 Something caused x to redden”，其中 CAUS 引入一个作存在量化的 Causer。这种解释更接近被动分析而非使役分析。#footnote[尽管 Doron 的形态语义中心语确实直接启发了当前的 Voice+D，正如她的 MID 和 INTNS 中心语为 Voice−D 和 √ACTION 铺路。]

为论证方便假设一个无声元素填充起始的 Spec,Voice+D。我们需要指定这个元素的确切特征构成，例如一个空主语 pro。结果将是一个及物结构，其中 pro 应被指派主格，而内部论元应被指派宾格。希伯来语中的定指宾格宾语带直接宾语标记 et，所以我们预测 et 出现在 #emph[heXYiZ] 起始之前。但这不对：一般性 Causer 不能是与内部论元处于及物关系的无声代词。

#exitem("50", [#sublist[#subitem("a", [\* #gloss((([heʃmin], [#emph[et]], [ha-xatul]), ([fattened.#smallcaps[CAUS]], [#smallcaps[ACC]], [the-cat])))])#subitem("b", [\* #gloss((([#emph[et]], [ha-xatul], [heʃmin]), ([#smallcaps[ACC]], [the-cat], [fattened.#smallcaps[CAUS]])), trans: [（字面义：“猫变胖了”）])])]])

另一种做法是说，代替 pro，无声外部论元是 Landau (2010) 意义上的弱隐含论元：一束不带 \[D\] 特征的 phi 特征（参 Legate 2014; Bhatt & Pancheva 2017），从而区别于像 pro 这样的强隐含论元。如果弱 EA 上没有 \[D\] 特征，它不参与格的演算，IA 将获得无标记格即主格。这种分析最终与当前提议非常相似：外部论元不参与任何相关句法过程，而 Voice+D 的任何要求仍需满足。此外，这束 phi 特征在句法中将没有可检测效应……

#subsec("4.5.4", [语境异形])

起始的另一种可能分析本质上是形态学的。按此解释，非宾格起始是真正用 Voice−D 派生的非宾格动词，只是 (51) 中的异形规则使 Voice−D 发音像 #emph[heXYiZ] 而不是 #emph[niXYaZ]。

#exitem("51", [#sublist[#subitem("a", [Voice−D ↔ #emph[heXYiZ] / — {√lbn, √’dm, √xlk̯, √xvr, √ʃmn, …}])#subitem("b", [Voice−D ↔ #emph[niXYaZ]])]])

产生的一个问题是，我们是否愿意为仅 30 多个词根的列表设定这条规则。此外，谜团仍然存在：为什么恰恰是 #emph[heXYiZ] 容纳起始？为什么 (51a) 中的规则不插入任何其他模板的形式，如 #emph[XaYaZ]、#emph[niXYaZ] 或 #emph[XiY̯eZ]？这个解决方案技术上可行但概念上无启发，并且设定了两个同音的 #emph[heXYiZ] 词汇项（一个拼出 Voice+D，一个拼出 Voice−D）。

话虽如此，它确实正确预测了该规则适用的词根不能在 #emph[niXYaZ] 中出现，只能在 #emph[hitXaY̯eZ] 中出现 (52)。原因是 #emph[niXYaZ] 中的形式用 Voice−D 生成，而 Voice−D 发音为 #emph[heXYiZ]。

#exitem("52", [#sublist[#subitem("a", [helbin ∼ \*nilban“变白”])#subitem("b", [heedim ∼ \*nidam“变红”])#subitem("c", [heʃmin ∼ \*niʃman“变胖”])]])

#subsec("4.5.5", [动词化词缀])

在最后一个替代方案中，Borer (1991) 以平行形态学（我将其翻译为当前理论中的可比术语）呈现了对 #emph[heXYiZ] 交替的分析。她的解释由两主要部分组成。第一，她论证起始形式从形容词派生而使役形式从词根/动词派生。第二，她给出分析说明为什么——在特定假设下——使役在词库中形成而起始在句法中形成。三价分析与她的相似之处在于为使役和起始采用不同结构，尽管论证不同。不过分析内容不同，因为对 Borer (1991) 而言……

这种方法把希伯来语 #emph[heXYiZ] 和英语 -en 视为选择形容词词干（无论是属性词根还是形容词）的动词化成分（Borer 1991: 136）。当在“词库”中通过动词化词根完成时，结果是使役动词：

#exitem("53", [\[v √wide -en\]])

当在句法中通过动词化形容词完成时，结果是起始动词：

#exitem("54", [\[v \[a √wide a\] -en\]])

对我们关键的是，该分析没有回答前面讨论起始时提出的问题：为什么是这个模板、为什么是这些词根。这里 #emph[heXYiZ] 被假定为去形容词的动词化成分，就像 -en 一样，没有讨论这个模板在语言整体形态句法中的作用。虽然规定 #emph[heXYiZ] 作为动词化成分选择形容词，但并非总是如此：如上所示，许多起始从底层名词派生。更重要的是，即使像 hexnis“插入”、heexil“喂”和 helbiʃ“给……穿衣服”这样的普通使役也不是从底层形容词派生。

使役 hexnis“插入”从 √kns 派生，但没有简单形容词 \*\[a √kns a\]。可以设定一个从未词汇化的抽象形容词，但不清楚这个不存在的形容词会是什么样或其音系形式会是什么（\*kanus？）。

#exitem("55", [#gloss((([ha-malka], [#emph[hexnis-a]], [et], [ha-sefer], [la-tik.]), ([the-queen], [inserted.#smallcaps[CAUS-F]], [#smallcaps[ACC]], [the-book], [to.the-bag])), trans: [“女王把书放进了包里。”])])

使役 heexil“喂”从 √’kl 派生，但大概不是从 axul“被消费的”派生，后者是 axal“吃”的罕见形容词性被动。

#exitem("56", [#sublist[#subitem("a", [#gloss((([ha-nasix], [#emph[heexil]], [et], [ha-kivsa.]), ([the-prince], [fed.#smallcaps[CAUS]], [#smallcaps[ACC]], [the-sheep])), trans: [“王子喂了羊。”])])#subitem("b", [$≠$ #gloss((([ha-nasix], [garam], [la-kivsa], [lihiot], [#emph[axula].]), ([the-prince], [caused], [to.the-sheep], [to.be], [consumed])), trans: [“王子使羊被吃掉。”])])]])

使役 helbiʃ“给……穿衣服”从 √lbʃ 派生，但大概不是从 lavuʃ“穿好衣服的”派生，后者是 lavaʃ“穿”的形容词性被动，似乎保留用于描述整套服装。

#exitem("57", [#sublist[#subitem("a", [#gloss((([ha-ima], [#emph[helbiʃ-a]], [et], [ha-jeled], [(be-)xalifa], [jafa.]), ([the-mom], [dressed.#smallcaps[CAUS]-#smallcaps[F.SG]], [#smallcaps[ACC]], [the-boy], [in-suit], [pretty])), trans: [“母亲给男孩穿上了那套漂亮西装。”])])#subitem("b", [“发现之后，天文学家在国际天文学大会上作了盛大的展示……”（《小王子》引文见原文）])]])

Borer (1991) 的分析没有试图寻找底层原因解释为什么 #emph[heXYiZ] 既用于使役又用于起始，也用于系统其余部分的一般使役化。尽管如此，它仍是我所知道的关于这一交替的唯一深入研究。作为本讨论的最后部分，回想该分析还假设了 #emph[heXYiZ] 使役 (53) 与起始 (54) 之间的结构差异。我接下来审视这一区分。

逻辑如下：如果形容词通过某些诊断，而起始通过而使役不通过，那么形容词必定嵌入在起始中（Borer 1991: 130）。从英语例子开始，形容词 wide 被认为允准 as/like 比较和比较级形式，而起始 widen 不允准。Borer 的主张是比较状语和比较级必须由形容词允准（对比是她的）。

#exitem("58", [#sublist[#subitem("a", [这条运河 {像河一样宽 / 比河宽}。])#subitem("b", [这条运河变宽了 {像河一样 / 比河更宽}。（字面义：“运河变得像河一样宽 / 变得比河宽”）])#subitem("c", [\* 洪水把运河拓宽了 {像河一样 / 比河更宽}。（字面义：“洪水使运河变得像河一样宽 / 使运河比河宽”）])]])

我怀疑 (58) 中话语的可接受度变异更大，而且状语解读通常压过尺度解读（“洪水像河拓宽运河那样拓宽了运河”）。我咨询的三位母语语言学家并不共享这些对比，但我更关心这一路径涉及的论证。

取形容词 ʃmen-a“胖-阴性单数”，据称它允准比较级 (59a)。起始也允准比较级 (59b)，但使役不 (59c)。判断如 Borer (1991)；例子 (59c) 在我看来并不像我非正式咨询的另一位说话者那样降级。

#exitem("59", [#sublist[#subitem("a", [形容词： #gloss((([ha-xatula], [#emph[ʃmena]], [{~kmo], [xazir], [/], [joter], [mi-xazir~}.]), ([the-cat], [fat], [like], [pig], [], [more], [than-pig])), trans: [“猫像猪一样胖 / 比猪还胖。”])])#subitem("b", [起始： #gloss((([#strong[ha-xatula]], [#emph[heʃmina]], [{~kmo], [xazir], [/], [joter], [mi-xazir~}.]), ([the-cat], [fattened], [like], [pig], [], [more], [than-pig])), trans: [“猫变得像猪一样胖 / 比猪还胖。”])])#subitem("c", [使役： \* #gloss((([#strong[ha-zrika]], [#emph[heʃmina]], [et], [ha-xatula], [{~\*kmo], [xazir], [/], [\*joter], [me-xazir~}]), ([the-injection], [fattened], [#smallcaps[OM]], [the-cat.#smallcaps[F]], [like], [pig], [], [more], [than-pig])), trans: [（字面义：“注射使猫像猪一样胖 / 比猪还胖。”）])])]])

类似地，某些副词（haxi ʃe-efʃar“尽可能”）必须由形容词允准，因此只与起始共现，不与使役共现。

在我看来这一诊断的成功很大程度上取决于所选的词汇项。例如使用反义词 herza“变瘦”，我的判断略有不同：

#exitem("60", [#sublist[#subitem("a", [形容词： #gloss((([ha-xatula], [#emph[raza]], [{~kmo], [makel], [/], [?joter], [mi-makel~}.]), ([the-cat], [thin], [like], [stick], [], [more], [than-stick])), trans: [“猫像栏杆一样瘦 / 比栏杆还瘦。”])])#subitem("b", [起始： ? #gloss((([#strong[ha-xatula]], [#emph[herzeta]], [{~kmo], [makel], [/], [??joter], [mi-makel~}.]), ([the-cat], [thinned], [like], [stick], [], [more], [than-stick])), trans: [（字面义：“猫变得像栏杆一样瘦 / 比栏杆还瘦。”）])])#subitem("c", [使役： ?? #gloss((([#strong[ha-zrika]], [#emph[herzeta]], [et], [ha-xatula], [{~??kmo], [makel], [/], [??joter], [mi-makel~}]), ([the-injection], [thinned], [#smallcaps[OM]], [the-cat], [like], [stick], [], [more], [than-stick])), trans: [（字面义：“注射使猫像栏杆一样瘦 / 比栏杆还瘦。”）])])]])

对 heet“减速”，我判断起始不可接受而使役稍好但仍降级。这些判断意在突显变异，而非对所有交替或所有说话者都作绝对判断。

#exitem("61", [#sublist[#subitem("a", [形容词： #gloss((([ha-mexonit], [ha-zo], [#emph[itit]], [{~kmo], [tsav], [/], [joter], [mi-tsav~}.]), ([the-car], [the-this], [slow], [like], [turtle], [], [more], [than-turtle])), trans: [“这辆车像乌龟一样慢 / 比乌龟还慢。”])])#subitem("b", [起始： \* #gloss((([#strong[ha-mexonit]], [ha-zo], [#emph[heeta]], [{~\*kmo], [tsav], [/], [\*joter], [mi-tsav~}]), ([the-car], [the-this], [slowed], [like], [turtle], [], [more], [than-turtle])), trans: [（字面义：“这辆车减速到乌龟速度 / 比乌龟还慢的速度。”）（在“车像乌龟减速那样减速了”解读上更可接受。）])])#subitem("c", [使役： ?? #gloss((([#strong[ha-baaja]], [#strong[ba-hiluxim]], [#emph[heeta]], [et], [ha-mexonit], [{~??kmo], [tsav], [/], [??joter], [mi-tsav~}]), ([the-problem], [in.the-gears], [slowed], [#smallcaps[ACC]], [the-car], [like], [turtle], [], [more], [than-turtle])), trans: [（字面义：“变速箱的问题使车减速到乌龟速度 / 比乌龟还慢的速度。”）])])]])

这一诊断究竟探测什么也留得模糊。例如在 (62) 中没有底层形容词“被爱的”，但话语完全可接受：#footnote[感谢 Idan Landau 向我指出这一点。]

#exitem("62", [#gloss((([ani], [#emph[ohev]], [otxa], [#strong[kmo]], [#strong[ax].]), ([I], [love.#smallcaps[SMPL].#smallcaps[PTCP]], [you.#smallcaps[M]], [like], [brother])), trans: [“我爱你像爱兄弟一样。”])])

由于我不确定比较级论证是否可推广，且没有为这一修饰提出显式句法或语义，我不赞同 Borer (1991) 为不同结构提出的论证。不过当前提议已用当代术语重铸了那个直觉并用不同论证支持它。希望这些足够明确，以便未来工作同样可以挑战。

#sec("4.6", [结论])

本章基于对 #emph[heXYiZ] 中各类动词的深入分析，发展了 Voice 中 \[+D\] 的理论。

该模板主要实例化主动动词，通常为使役。它也相当能产。然而若干词根在这个模板中派生起始动词。

#exitem("63", [关于 #emph[heXYiZ] 的概括
#sublist[#subitem("a", [配置：动词出现在及物和非作格配置中；一小类动词构成非宾格程度达成动词。])#subitem("b", [交替：有些动词是其他模板中动词的使役或主动版本，尤其是 #emph[XaYaZ]。一小类动词在 #emph[heXYiZ] 内部形成可变交替。])]])

这里提出的分析展示了如何在语法中容纳某类词根的影响，同时保持功能中心语的整体行为不变。无标记与有标记使役的存在是就不同词根在相似结构中的余地来讨论的。特征 \[+D\] 必须具有超出无标记使役的某种语义内容。

在一个本来不允许这种交替的语言中共同造成可变交替的两个因素是词根和句法结构。词根属于各种词汇语义类别，但似乎都从底层名词或形容词派生程度达成动词，如 Lev (2016) 所建议。促成这一派生的句法先形成名词或形容词，再将其动词化，然后与使役中心语 Voice+D 组合。这一理论路径使我们能提出更具体的问题：与词根相关的特异性信息如何与其嵌入的句法结构互动。

合起来，最后三章兑现了本书核心的三价 Voice 理论。下一章通过考察这些中心语与额外结构（被动化、形容词性被动和名词化）互动的案例，补全经验图景。
