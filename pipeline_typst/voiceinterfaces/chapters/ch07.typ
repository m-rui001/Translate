#import "../template.typ": *

#chaptertitle(7, [Voice 的特征])

本书提出一种关于论元结构及其与形态关系的理论，其发展有两个目标：尽可能贴近非闪米特语既有分析（理论简约性），并解释现代希伯来语动词的模板系统（经验充分性）。我主张这一理论不仅应被视为希伯来语理论，也应被视为跨语言的论元结构理论。因此，当我们追问三价理论的跨语言有效性时，应区分两个问题：

#mylist(([每种语言的句法清单是否总是包含这些中心语（Voice、v 和 p）？], [每种语言是否都拥有像希伯来语那样在这些中心语上的特征，即 Voice+D、p−D 等？]), numbered: true)

本章总结全书的概括以及用来解释它们的手段（第 7.1 节）。然后讨论 Voice 理论中的一些相关问题，主要是这个中心语的身份（第 7.2 节，回应第一个问题）及其特征的身份（第 7.3 节，回应第二个问题）。第 7.4 节结束本章和本书，尽管它肯定不会是希伯来语形态学的最后定论（或最后模板）。

#sec("7.1", [三价路径总结])

我关于动词模板提出的两个问题如下：

#mylist(([一个给定模板可能有哪些解读（为什么）？], [一个给定模板与哪些模板交替（为什么）？]), numbered: false)

本工作总结分为充分的希伯来语形态理论必须派生的经验概括，以及我为此实现的形式系统。直接跳到本节的读者可能想查阅第 1.3 节的形式背景。

#subsec("7.1.1", [概括总结])

对希伯来语形态的每一种描述或讨论都从模板系统开始。本书也这样组织，逐个模板铺陈经验图景。下面列表回顾关于每个模板的概括。

#exitem("1", [关于 #emph[XaYaZ] 的概括
#sublist[#subitem("a", [配置：动词出现在所有可能的论元结构配置中。])#subitem("b", [交替：#emph[XaYaZ] 与其他模板参与交替。])]])

#exitem("2", [关于 #emph[XiY̯eZ] 的概括
#sublist[#subitem("a", [配置：动词出现在主动（及物/非作格）配置中。解读为弱施事性。])#subitem("b", [交替：当与 #emph[XaYaZ] 交替时，#emph[XiY̯eZ] 提供更“强化”或更具施事性的版本。])]])

#exitem("3", [关于 #emph[niXYaZ] 的概括
#sublist[#subitem("a", [配置：动词出现在非宾格、被动和图形反身结构中，但从不出现于简单及物配置。])#subitem("b", [交替：有些动词是 #emph[XaYaZ] 中动词的反使役或被动版本。])]])

#exitem("4", [关于 #emph[hitXaY̯eZ] 的概括
#sublist[#subitem("a", [配置：动词出现在非宾格、图形反身和反身结构中，但不出现于简单及物配置。])#subitem("b", [交替：有些动词是 #emph[XiY̯eZ] 中动词的反使役或反身版本。])]])

#exitem("5", [关于 #emph[heXYiZ] 的概括
#sublist[#subitem("a", [配置：动词出现在及物和非作格配置中；一小类动词构成非宾格程度达成动词。])#subitem("b", [交替：有些动词是其他模板中动词的使役或主动版本，尤其是 #emph[XaYaZ]。一小类动词在 #emph[heXYiZ] 内部形成可变交替。])]])

#exitem("6", [关于 #emph[XuYaZ] 和 #emph[huXYaZ] 的概括
#sublist[#subitem("a", [配置：动词只出现在被动配置中。])#subitem("b", [交替：#emph[XuYaZ] 中的动词总是 #emph[XiY̯eZ] 中主动动词的被动版本。#emph[huXYaZ] 中的动词总是 #emph[heXYiZ] 中主动动词的被动版本。])]])

这些概括中有些相当不自然。例如 #emph[niXYaZ] 既有非宾格又有非作格动词，但没有及物动词；形式分析应当如何解释？在承认非作格与非宾格动词有不同结构（非宾格假说）之后，当代理论几乎不能把“不及物性”当作理论原语。这些概括总结于表 7.1，其中对模板的朴素看法难以作经济描写——至少乍看如此。#footnote[该表不区分普通非作格与图形反身，正因为传统看法不作此区分。]

#tablebox("7.1", [模板的描写性看法], [
#table(
  columns: 8,
  align: (left, left, center, center, center, center, center, left,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  [], [模板], [Unacc], [Unerg], [及物], [反身], [Pass], [Alternations],
  [a.], [#emph[XaYaZ]], [✓], [✓], [✓], [✗], [✗], [b, c, e],
  [b.], [#emph[XiY̯eZ]], [✗], [✓], [✓], [✗], [✗], [a, d, f],
  [c.], [#emph[niXYaZ]], [✓], [✓], [✗], [✗], [✓], [a, e],
  [d.], [#emph[hitXaY̯eZ]], [✓], [✓], [✗], [✓], [✗], [b, g],
  [e.], [#emph[heXYiZ]], [✓], [✓], [✓], [✗], [✗], [a, c, e],
  [f.], [#emph[XuYaZ]], [✗], [✗], [✗], [✗], [✓], [b],
  [g.], [#emph[huXYaZ]], [✗], [✗], [✗], [✗], [✓], [g],
  table.hline(stroke: 0.75pt),
)
], size: 8.3pt)

表 7.1 清楚显示当试图在希伯来语中连接形态与句法/语义时出现的多对多映射问题（也许除两个被动模板之外，它们可能是希伯来语形态句法文献中唯一的共识话题）。#emph[hitXaY̯eZ] 中动词的解读是什么？答案不是决定性的：有时非宾格，有时非作格，有时反身。如果你想表达非宾格动词，选择什么形态？答案又不是决定性的：有时 #emph[XaYaZ]，有时 #emph[niXYaZ]，有时 #emph[hitXaY̯eZ]，有时 #emph[heXYiZ]。因此形式不能直接映射到意义，如果“形式”指模板的话。我在前几章对 Arad (2005) 的批评希望表明了这一点有多重要。

一旦你选择了一个模板，你怎么知道该在哪个模板中派生交替？你应该从 #emph[niXYaZ] 中的反使役走向 #emph[XaYaZ] 还是 #emph[heXYiZ]？我们已经看到两者都可能，如表 7.2 所示。

#tablebox("7.2", [使役与反使役交替], [
#table(
  columns: 7,
  align: (left, left, center, left, center, center, center,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  [], [], [], [], [反使役], table.cell(colspan: 2)[使役],
  [], [], [], [], [#emph[niXYaZ]], [#emph[XaYaZ]], [#emph[heXYiZ]],
  [√ʃbr], [broke], [$∼$], [broke], [#emph[niʃbar]], [#emph[ʃavar]], [—],
  [√kxd], [went extinct], [$∼$], [eradicated], [#emph[nikxad]], [—], [#emph[hekxid]],
  table.hline(stroke: 0.75pt),
)
], size: 8.3pt)

同样，一些模式存在，但把模板视为原语使人难以理解为什么恰恰出现这些模式，超出个体词根的特异性。

上面统计的一些概括是新的。希伯来语中图形反身的整个形式概念（Kastner 2016）以及在这个一般框架中都是晚近的（Wood 2012; Wood 2014）。把 #emph[heXYiZ] 中的非宾格刻画为程度达成动词也是晚近的，尽管不是我的（Lev 2016）。关于 #emph[heXYiZ] 不是使役模板而是一般主动模板、也可能有词汇使役的观察，据我所知是新的，至少在这些术语下如此。关于 #emph[hitXaY̯eZ] 中反使役与反身的区分反映词根词汇语义的想法也很晚近（Kastner 2017）。我识别出的异形互动也只是近来才被注意到。

#subsec("7.1.2", [解构模板的 D])

我提议不谈模板，而谈句法结构与循环推导。这通过使用 Voice 中心语并允许它取三个值之一来实现：\[+D\]、\[−D\] 或对 \[D\] 未指定。非正式定义见 (7)。

#exitem("7", [希伯来语中的显性 Voice 中心语
#sublist[#subitem("a", [Voice+D：要求其指示语中有 DP。])#subitem("b", [Voice−D：禁止其指示语中有 DP。])#subitem("c", [未指定 Voice：对其指示语不施加限制。])]])

承认存在一个语义难以确定但似乎在句法中不活跃的显性施事性修饰成分，把 √ACTION 加入工具箱。

#exitem("8", [√ACTION：一个显性修饰成分，为事件添加动作（施事）语义。实践中这常产生饱和 Agent 角色的要求。])

假设介词短语的派生类似动词，我们得到功能中心语 p 及其 \[−D\] 变体 p−D（更多见第 7.2.2 节）。

#exitem("9", [#sublist[#subitem("a", [p：Voice 的介词对应物；引入图形角色（介词的主语）。])#subitem("b", [p−D：禁止其指示语中有 DP。])]])

被动中心语 Pass 补全图景。

#exitem("10", [Pass：阻止论元在 Spec,VoiceP 中投射，并在语义中对 Agent 角色作存在封闭。])

当这些元素组合时，所得图景不是表 7.1 中令人困惑的图景，而是表 7.3 中有原则的图景。这些元素及其特征值解释了哪些结构产生哪些拼出，换言之，给定模板在哪些配置中可能。

#tablebox("7.3", [希伯来语动词中的功能中心语], [
#table(
  columns: 8,
  align: (left, left, left, left, center, center, left, left,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  table.cell(colspan: 4)[中心语], [句法], [语义], [音系], [节],
  [], [Voice], [], [], [], [], [#emph[XaYaZ]], [2.3],
  [], [Voice], [#text(fill: rgb("#b3261e"))[√#smallcaps[ACTION]]], [], [], [#text(fill: rgb("#b3261e"))[Action]], [#emph[X#text(fill: rgb("#b3261e"))[iY̯e]Z]], [2.5],
  [#text(fill: rgb("#0d7a6a"))[Pass]], [Voice], [#text(fill: rgb("#b3261e"))[√#smallcaps[ACTION]]], [], [被动], [#text(fill: rgb("#b3261e"))[Action]], [#emph[X#text(fill: rgb("#0d7a6a"))[u]#text(fill: rgb("#b3261e"))[Y̯]#text(fill: rgb("#0d7a6a"))[a]Z]], [5.1.3],
  [], [Voice+D], [], [], [#text(fill: rgb("#1f4e9c"))[EA]], [], [#emph[#text(fill: rgb("#1f4e9c"))[he]-XY#text(fill: rgb("#1f4e9c"))[i]Z]], [4.3],
  [#text(fill: rgb("#0d7a6a"))[Pass]], [Voice+D], [], [], [被动、EA], [], [#emph[#text(fill: rgb("#1f4e9c"))[h]#text(fill: rgb("#0d7a6a"))[u]-XY#text(fill: rgb("#0d7a6a"))[a]Z]], [5.1.3],
  [], [Voice−D], [], [], [#text(fill: rgb("#1f4e9c"))[No EA]], [], [#emph[#text(fill: rgb("#1f4e9c"))[ni]-XY#text(fill: rgb("#1f4e9c"))[a]Z]], [3.3],
  [], [Voice], [], [#text(fill: rgb("#1f4e9c"))[#emph[p]#text(size: 0.72em, baseline: -0.25em)[−D]]], [EA = 图形], [], [], [3.4],
  [], [Voice−D], [#text(fill: rgb("#b3261e"))[√#smallcaps[ACTION]]], [], [#text(fill: rgb("#1f4e9c"))[No EA]], [#text(fill: rgb("#b3261e"))[Action]], [#emph[#text(fill: rgb("#1f4e9c"))[hit]-X#text(fill: rgb("#b3261e"))[aY̯e]Z]], [3.7.1],
  [], [Voice], [#text(fill: rgb("#b3261e"))[√#smallcaps[ACTION]]], [#text(fill: rgb("#1f4e9c"))[#emph[p]#text(size: 0.72em, baseline: -0.25em)[−D]]], [EA = 图形], [#text(fill: rgb("#b3261e"))[Action]], [], [3.7.2],
  table.hline(stroke: 0.75pt),
)
], size: 8.3pt)

这些中心语的组合性——特别是未出现的组合——在各章中已讨论。总结见 Kastner (2016: 第 2.4.1.1 节)。

层级结构——即 Voice 位于 vP 之上的分层——解释了哪些交替可能。由于 Voice 合并在核心 vP 之上，Voice 的三个取值可在及物性交替中产生三个模板（#emph[XaYaZ]、#emph[niXYaZ] 和 #emph[heXYiZ]）。因为 √ACTION 与核心 vP 合并，#emph[XiY̯eZ] 与 #emph[XaYaZ] 的关系不那么透明但仍相当一致。并且鉴于带 √ACTION 的核心 vP 随后可与未指定 Voice 或 Voice−D 组合，我们派生出 #emph[XiY̯eZ] 与 #emph[hitXaY̯eZ] 之间的交替。最后的交替，即一方面主动 #emph[XiY̯eZ] 和 #emph[heXYiZ] 与另一方面被动 #emph[XuYaZ] 和 #emph[huXYaZ] 之间，来自 Pass 与主动 VoiceP 合并。因此交替不是外在列举的……

让我重申词根在这个理论以及任何闪米特语理论中的作用：在某个层面上必须列出哪些功能中心语由哪些词根允准。我没有试图形式化这一点。Arad (2005) 强力主张这一组合几乎完全任意的观点，即每个词根与模板的组合都必须列出。我不知道这是否必然正确，但目前没有更好的方式描写这个系统。如全书所强调的，无论语言或理论框架如何，同样问题都会出现。

这一分析力求简单：儿童只有在有证据时才设定基本元素的变体。希伯来语对表 7.3 中所有且仅有这些元素有音系（当然还有句法和语义）证据，从而无需额外的无声结构。下一节我试图从闪米特语后退一步，考虑句法中心语的概念和跨语言清单。

#sec("7.2", [Voice 中心语])

整个框架允许 Voice 中心语和 p 中心语，以及动词化成分（小 v、n 和 a）。我还假设应用词由中心语 Appl 引入，尽管我没有对希伯来语应用词作任何主张。这些中心语似乎都有经验必要性，但近期工作表明它们在理论上不必区分。接下来我回顾三价提议如何应用于一种无关语言日语（第 7.2.1 节），以及一个与当前提议很好衔接的近期理论提议（第 7.2.2 节），最后是三价 Voice 路径的跨语言前景（第 7.2.3 节）。

#subsec("7.2.1", [日语])

日语及物性交替的形态多年来受到大量关注（Suga 1980; Jacobsen 1992; Miyagawa 1998; Nishiyama 1998; Volpe 2005; Harley 2008）。最近，Oseki (2017) 提出了一个基于三价系统分析论元结构交替及其在日语形态中表达的分析。这里给出概述和简要评价。

一些像 hirak“打开”的动词有可变交替：

#exitem("11", [日语（Oseki 2017）
#sublist[#subitem("a", [#gloss((([John-ga], [doa-o], [#emph[hirak-∅-ta].]), ([John-#smallcaps[NOM]], [door-#smallcaps[ACC]], [open-∅-Past])), trans: [“John 打开了门。”])])#subitem("b", [#gloss((([Doa-ga], [#emph[hirak-∅-ta].]), ([door-#smallcaps[NOM]], [open-∅-Past])), trans: [“门开了。”])])]])

对许多其他动词，可以找到显性及物性标记：有标记及物用 -S-（及变体），有标记不及物用 -R-（及变体）：

#exitem("12", [#sublist[#subitem("a", [#gloss((([John-ga], [posutaa-o], [#emph[hag-as-ta].]), ([John-#smallcaps[NOM]], [poster-#smallcaps[ACC]], [peel-#smallcaps[S]-Past])), trans: [“John 取下一张海报。”])])#subitem("b", [#gloss((([Syatsu-ga], [#emph[chijim-ar-ta].]), ([shirt-#smallcaps[NOM]], [shrink-#smallcaps[R]-Past])), trans: [“一件衬衫缩水了。”])])]])

很能说明问题的是，日语有类似于促使当前希伯来语提议的“最小三元组”。Oseki (2017) 重制了 Suga (1980) 表 7.4 那样的数据。

#tablebox("7.4", [日语中的最小三元组], [
#table(
  columns: 4,
  align: (left, left, left, left,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  [], [Marked intransitive], [Unmarked intransitive], [Marked transitive],
  [√#smallcaps[PEEL]], [hag-er-u], [hag-∅-u], [hag-as-u],
  [√#smallcaps[CUT]], [kur-er-u], [kir-∅-u], [kir-as-u],
  table.hline(stroke: 0.75pt),
)
], size: 9pt)

如果我们为日语假设如下类似内容，这些模式就可以理解：

#exitem("13", [#sublist[#subitem("a", [Voice ↔ ∅])#subitem("b", [Voice−D ↔ -R-])#subitem("c", [Voice+D ↔ -S-])]])

Oseki (2017) 随后表明这一系统如何预测使役 -sase 应用词（作为 -s- 加在 -s- 之上，可能是 Voice+D 加在 Voice+D 之上）以及被动罕见形式（作为 -r- 加在 -r- 之上，可能是 Voice−D 加在 Voice−D 之上）的行为。#footnote[在希伯来语中不能考察这一特定组合，因为希伯来语没有“形态性”Appl 词缀；受益和受损论元用介词 le-“向”引入。ha-arje biʃel ʃuit (la-jeladim).“狮子（给孩子们）煮了豆子。”]

尽管对日语的这一分析很吸引人，我必须指出它与希伯来语三价提议分歧的两个方面。第一，带 S 标记的动词总是及物的。事实上 Nie (2017: 26) 指出，有标记与无标记及物之间的交替类似差异化宾语标记模式，对某些说话者与宾语标记 -o（注释为 ACC）的出现相关。有标记及物只在有 -o 时可能，但零标记无论如何都可能，不论宾语标记是否出现。然而希伯来语 Voice+D 不强制及物性，只强制外部论元。

#exitem("14", [#sublist[#subitem("a", [#gloss((([John-ga], [posutaa-#strong[o]], [#emph[hag-∅/as-ta].]), ([John-#smallcaps[NOM]], [poster-#smallcaps[ACC]], [peel-∅/#smallcaps[S]-Past])), trans: [“John 取下了（某张特定的）海报。”])])#subitem("b", [#gloss((([John-ga], [posutaa], [#emph[hag-∅/(\*as)-ta].]), ([John-#smallcaps[NOM]], [poster-#smallcaps[ACC]], [peel-∅/#smallcaps[S]-Past])), trans: [“John 取下了一张海报（某张海报）。”])])]])

第二，这些模式不一定是全部。Oseki (2017: 9) 还给出 Suga (1980) 表 7.5 中的模式，其中 -er- 现在是及物性标记，有标记不及物 -R- 形式是 -ar-。

#tablebox("7.5", [日语中的替代最小三元组], [
#table(
  columns: 4,
  align: (left, left, left, left,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  [], [Marked intransitive], [Unmarked transitive], [Marked transitive],
  [√#smallcaps[SHRINK]], [chijim-ar-u], [chijim-∅-u], [chijim-e-ru],
  [√#smallcaps[MOVE]], [tsutaw-ar-u], [tsutaw-∅-u], [tsutaw-e-ru],
  table.hline(stroke: 0.75pt),
)
], size: 9pt)

这些模式在多大程度上是音系可预测的、在多大程度上是偶然同形，是重要问题。但它们与当前保留意见关系不大，我的保留意见只是需要更多工作来理解日语及物性交替。因此三价系统为研究日语提供了良好起点，特别是如果它能对应用词和被动的形态提供新解释，并能解释类 DOM 模式（第 7.3.4 节）。

#subsec("7.2.2", [i\*])

在近期关于论元结构如何被派生和解释的理论中，Wood & Marantz (2017) 提议削减功能中心语的总清单。在类似框架内，他们提出非内部论元（由 Voice、Appl、p 和 P 引入的外部论元和应用论元）实际上由同一述谓中心语的语境变体引入。这个中心语称为 i\*。

如果 Wood & Marantz (2017) 正确，那么 p、Appl 和 Voice 之间的差别是幻觉：它们底层都是同一个述谓中心语，只是处于不同语境。Voice 只是与 vP 合并的 i\*。小 p 只是与 PP 合并的 i\*。而 P 本身是被（介词性）词根修饰的 i\*；详见所引工作。这一观点打开的分析可能性已在近期一系列工作中追求，包括德语心理谓词中的 Appl 和 Voice（Hirsch 2018），以及俄语与格中的 P 和 Appl（Boneh & Nash 2017）。

我在此的目标不是评价这一提议（它得到概念考虑以及对冰岛语图形反身、日语逆境使役和克丘亚语等语言拥有关系的经验研究的支持），而是强调 i\* 假说与我对希伯来语提议之间一个受欢迎的汇合点。在我列出的功能中心语清单中，Voice−D 和 p−D 明显相似：它们在句法中做类似工作，并且拼出相同。如果我们遵循 i\* 假说，两者应当相似：它们是同一功能中心语，只在语境上不同 (15)。

#exitem("15", [#sublist[#subitem("a", [#treebox[#emph[niXYaZ] 中的反使役 #stree(([#emph[i]\*P#linebreak() (VoiceP)], [—], ([#h(0.6em) ], [#emph[i]\*#sub["[−D]"] #linebreak() (Voice#text(size: 0.72em, baseline: -0.25em)[−D])#linebreak() #emph[ni-]], [vP])))]])#subitem("b", [#treebox[#emph[niXYaZ] 中的图形反身 #stree(([#emph[i]\*P#linebreak() (VoiceP)], [DP], ([#h(0.6em) ], [#emph[i\*]#linebreak() (Voice)], ([vP], [v], ([#emph[i\*]P#linebreak() (#emph[p]P)], [—], ([#h(0.6em) ], [#emph[i]\*#sub["[−D]"] #linebreak() (#emph[p]#text(size: 0.72em, baseline: -0.25em)[−D])#linebreak() #emph[ni-]], [PP]))))))]])]])

清楚地说，我不相信 i\* 假说必须为真三价解释才能成立。但如果这一假说方向正确，可以表述一个强版本：i\* 的所有体现形式（以及其变体 i\*#sub[\[−D\]] 和 i\*#sub[\[+D\]]）应彼此相同。这样一个假说将立即预测 Voice 与 p 之间的相似——无论默认还是无声——以及 Voice−D 与 p−D 之间的相似。

#subsec("7.2.3", [跨语言的三价 Voice/i\*])

本章开头问每种语言的句法清单是否总包含 Voice、v、p 以及可能的 Appl 等中心语。我的工作假设是答案是肯定的。我假设 Voice、v 和 p 是每种语言句法系统的固有部分。我对应用词中心语 Appl 不那么确定，尽管在 i\* 假说下 Appl 与 Voice 或 p 没有差别。

在卢旺达语中，使役和工具应用词后缀拼出相同（Jerro 2017）；在阿尔冈昆语佩诺布斯科特语中，许多“关系谓词”的使役和应用词形态相似甚至相同（Quinn 2006: 第 2.3.7.1 节）。i\* 假说将引导我们期待跨语言不同中心语之间类似关联。把上面概述的日语分析与 i\* 的基本内容结合，我们得到表 7.6 的图景。

#tablebox("7.6", [希伯来语和日语中 i\* 的风味], [
#table(
  columns: 3,
  align: (left, left, left,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  [Head], [希伯来语], [日语],
  [#emph[i\*]], [#emph[XaYaZ]], [-#emph[e]-],
  [#emph[i\*]#sub["[−D]"]], [#emph[niXYaZ]], [-#emph[r]-],
  [#emph[i\*]#sub["[+D]"]], [#emph[heXYiZ]], [-#emph[s]-],
  table.hline(stroke: 0.75pt),
)
], size: 9pt)

这个想法能延伸多远？在闪米特语内部，标准阿拉伯语和一些阿拉伯语方言可能有启发性。很少有当代工作深入考察闪米特语模板的形态句法（Kastner & Tucker submitted）：尽管相当多研究探索了阿姆哈拉语、梅赫里语和马耳他语等语言中的形态句法过程及其与音系体现的互动（如 Kramer 2014; Kramer 2016; Doron & Khan 2016; Faust 2016; Faust 2018; Faust 2019; Rood 2017; Winchester 2017; Winchester 2019; Akkus 2019; Kalin 2020），这些工作通常不讨论动词形态本身。

近期对闪米特语动词形态研究的一个贡献是 Al Kaabi & Ntelitheos (2019)，他们提出了对阿联酋阿拉伯语动词形态的形式解释。这一 DM 分析把 Doron (2003) 提出的中心语重新表述为 v 和 Voice 中心语上的特征。这种方法的一个缺点是，像 \[caus\] 和 \[appl\] 这样以类似三价解释的方式拼出为模板的特征没有可预测的句法或语义属性；使役特征并不一致地执行任何句法工作（如引入额外论元）或语义工作（如引入使役语义）。我相信这项具体工作展示了在许多其他闪米特语中很可能也是如此。

若是这样，三价分析将不合适，若干选项值得更仔细考察。也许 Arad 式分析更合适，其中必须列出变位类（除了也许保留一个 Passive 中心语和一个非主动 Voice 中心语）。有些工作也可以借助类似 √ACTION 的半词汇词根。或者 v 的“风味”终究可能必要（Wallace 2013），列出不同动词化成分而非作出句法承诺，就像 Al Kaabi & Ntelitheos 的特征那样。

推广到闪米特语之外，一个强观点把动词的结构构建限制在 v、Voice/i\* 和 Pass，这意味着没有空间容纳像反身（Ahn 2015，参 Spathas 2017; Spathas 2017）或相互（Bruening 2004）这样的专门中心语。还有语言为不同论元结构词缀设有专门“槽位”的问题，如班图语的 CARP 模板及类似现象（Hyman 2003; Paster 2005）。我相信探索这一强主张将带来新发现并反驳专门中心语路径（尽管说硬话容易），目标是受约束因而更最简的功能中心语清单。我乐观的一个理由是，以前以其他方式得到分析的数据……

因此把这一框架应用于更多语言并描绘哪些中心语和特征在哪种语言中实例化，似乎可能有用。中心语已在本节讨论；特征是下一节的主题，下一节也是本书结论前的最后一节。

#sec("7.3", [Voice 上的特征])

本章开头的第二个问题涉及可能存在于 i\*/Voice 上的特征清单。有趣的是，几乎所有关于 Voice 特征的工作都假设 \[D\] 特征和/或 phi 特征。

在希伯来语中，我已论证 Voice 可以是 \[+D\]（如 Voice+D）、\[−D\]（如 Voice−D）或非固有赋值（如未指定 Voice）。然而原则上，这一架构允许任何句法特征出现在 Voice 上。理论中没有任何东西禁止例如 Voice#sub[\[wh\]]，它会要求 Spec,VoiceP 中有 wh-短语。诚然，任何句法理论都必须以某种方式规定哪些特征可能出现在哪些功能元素上。限制理论的一种方式是只要求不可解释特征（Chomsky 1995）即纯句法特征存在于 Voice 上。EPP 特征 \[D\] 就是这样一个特征。这类解决方案将依赖关于哪些特征可解释哪些不可解释的某种观点……

我迄今尚未处理的另一个问题是 \[D\] 在多大程度上真的是 EPP 特征。尽管我顺带称它为 EPP 特征——见第 1.3.1.1、2.3.4 和 6.2.2 节——Chomsky (2000)、Chomsky (2001) 对 Voice 上 EPP 的最初刻画把它表述为强特征 v\*，为不被中心语自身选择的论元提供落点：Spec,v\* 中移位宾语的位置。那么在这个严格意义上，T 或当代 Voice 上的 EPP 与 Chomsky 式 v\* 上的 EPP 并不相同。当前利用 \[D\] 调节外部论元句法投射的理论对 v\*/Voice 上的 EPP 有不同概念，汇聚于 Adger 的强特征用法……

如果 \[D\] 是像其他特征一样的特征，或至少像 T 上常假设的 EPP 特征，那么我们会被引导期待 T 上以及也许其他中心语上照常出现三值 \[$±$D\]。是否存在这样的案例并不清楚，若是这样我们就有额外理由认为动词领域（即 VoiceP）在引入论元的方式上是特殊的（Grimshaw 2000; Wood & Marantz 2017）。\[−D\] 作为禁止合并的特征的存在也是理论创新，尽管 Harbour (2011)、Harbour (2014) 已从逻辑和经验理由论证 \[−α\] 特征的相关性。#footnote[特定中心语上禁止合并的特征的想法可能让人想起反局部性解释……]

理想地，关于论元引入中心语上特征的理论将是一般论元结构理论的一部分，馈送格指派等过程并规定 A-移位的触发条件。一些近期理论正是通过 \[D\] 和 phi 特征做到这一点。

#subsec("7.3.1", [分层])

在标准分层路径内，有两组特征与 Voice 相关联。第一组涉及句法和语义及物性，如第 6 章所讨论。第二组是 phi 特征集（Schäfer 2008; Schäfer 2012; Schäfer 2017）。它们主要用于解释像法语 se 或德语 sich 这样的反身/虚化代词的行为、格指派和一致。由于希伯来语没有这类虚词，我没有在 \[$±$D\] 之外调用 phi 特征。

#exitem("16", [分层下 Voice 的特征：
#sublist[#subitem("a", [\[D\] 调节 Spec,VoiceP。])#subitem("b", [λx/∃x/∅ 调节外部论元（如果有）的语义。])#subitem("c", [phi 特征调节格指派（主要与虚词一起）。])]])

在这个理论中，\[D\] 仍是调节大部分论元结构的特征；讨论主要基于日耳曼语和罗曼语数据。

#subsec("7.3.2", [限制])

Legate (2012)、Legate (2014) 提出不同理论，其中 Voice 上的 phi 特征用于限制与其相关联的论元。Restrict 既在直觉意义上也在 Chung & Ladusaw (2004) 的形式意义上使用：Voice 上的第三人称规定意味着第二人称论元将不可能。phi 特征束可以出现在 Voice 上或 Spec,VoiceP 中（代替常规外部论元）。宾语允准特征在 Voice 上生成并由 v 继承。

如果特征在 Voice 上，它们用于限制 Agent。这可以是主动小句的主语（在 Spec,VoiceP 中合并），也可以是被动小句的 Agent，无论它是隐含的还是显性出现在 by-短语中。#footnote[确切机制要求在没有 by-短语出现时对 Agent 角色作存在封闭，但这个问题出现在所有主流被动分析中；背景见 Williams (2015)。] 跨语言上，这些特征显性地表现为动词上表示人称和熟悉度的前缀（亚齐语）、被动前缀的专门形式随数交替（查莫罗语），或 3SG 被动动词的特定后缀（巴厘语）。

如果特征合并在 Spec,VoiceP 中，它们只能限制被动 by-短语中的 DP，并且是隐性的（乌克兰语和冰岛语新被动）。这是 Landau (2010) 术语中的一种弱隐含论元。

无人称构式被分析为 Spec,VoiceP 中无声代词同时带 \[D\] 特征和 phi 特征的结构；这本质上是 pro，或 Landau (2010) 的强隐含论元。

#exitem("17", [受亚齐语启发的限制理论下 Voice 的特征：
#sublist[#subitem("a", [λx 用于 Agent 语义。])#subitem("b", [phi 特征限制 Agent。])#subitem("c", [phi 特征可以直接合并在 Voice 上（显性）或在 Spec,VoiceP 中（隐性）。])]])

在这个理论中，phi 特征至少在相关构式中调节论元结构。数据来自三种南岛语（特征在 Voice 上）以及乌克兰语和冰岛语（特征在 Spec,VoiceP 中）。

#subsec("7.3.3", [重构])

另一种理论由 Wurmbrand & Shimamura (2017) 提出。对他们而言，Voice 有两组主要特征。Voice 特征调节小句是主动还是被动，并引入 Agent/Causer 语义。Voice 还携带可插入为已赋值或未赋值的 phi 特征。Voice 也负责宾语允准（ACC）。

在主动小句中，Voice 上未赋值的 phi 特征需由外部论元 DP 赋值。因此它的合并由 phi 特征触发，而非由特征 Voice\[Agent\] 触发。在被动小句中，Voice 携带已赋值 phi 特征（如 Legate 2014 所提议）和 Pass 特征。Voice 与 v/V 之间的特征核查在 V 上拼出适当的分词形态（英语中），并且 v/V 并入 Voice 导致词缀形态。

这是基本架构。当 Wurmbrand & Shimamura (2017) 提议把重构纳入其理论时，事情变得有趣。这发生在 Voice 对 Voice 特征未赋值时，即在另一种三值设置中不带 Agent 或 pass 特征合并。Voice 上未赋值的 phi 特征随后由更高 Agent/Voice 赋值。对这一分析重要的是，v 上还有一个需要赋值的 V 特征。完成这一赋值有两种可能，各自预测不同类型的重构语言（语音匹配语言和默认语态语言）。撇开经验细节，这项工作对 Voice 一般问题的主要贡献在于引入了来自……的考虑。

#exitem("18", [受重构启发理论下与 Voice 相关的特征：
#sublist[#subitem("a", [Voice 上的 agent/passive/∅。])#subitem("b", [Voice 上已赋值或未赋值的 phi 特征。])#subitem("c", [v 上的 V 特征。])]])

特征赋值调节论元结构。由于这项工作的重点在于解释亚齐语、查莫罗语、日语和 Mayrinax Atayal 等多样语言的重构模式，理论组合性未得到充分考察。

#subsec("7.3.4", [赋值])

这里要提及的最后一个理论是 Nie (2017) 发展的三价赋值理论。遵循近期所有这些工作（包括三价提议）的线索，Nie 提出 Voice 携带三值 \[D\] 特征和 phi 特征。借鉴 Wurmbrand & Shimamura 的思路，她假设特征可以是词汇性的（固有的，按原样合并）或派生的，即在推导过程中赋值。Nie 随后详细探索这一想法，论证词汇性 \[$±$D\] 特征调节外部论元，派生的 phi 特征通常由内部论元赋值但可能保持未赋值。这一组合首先使她能够把三价路径应用于更多语言。例如……

#exitem("19", [普悠玛语（Nie 2017）
#sublist[#subitem("a", [Voice+D 用中缀标记；外部论元必选。 #gloss((([s#emph[\<em\>]a-senay], [i], [baeli.]), ([\<AV\>-sing], [#smallcaps[NOM.SG]], [my.elder.sibling])), trans: [“我的姐姐在唱歌。”（Teng 2007: 68）])])#subitem("b", [无标记 Voice 由前缀拼出；外部论元可选。 #gloss((([#emph[mu]-atel], [la], [na], [ladru], [(dra], [balri).]), ([#smallcaps[MU]-fall], [#smallcaps[PERF]], [#smallcaps[NOM.DEF]], [mango], [#smallcaps[OBL.IND]], [wind])), trans: [“芒果掉了。/风使芒果掉下。”（Chen & Fukuda 2017: 5）])])#subitem("c", [Voice−D 在形态上无标记。 #gloss((([#emph[drua]], [nantu], [lalak.]), ([came], [her.#smallcaps[NOM]], [child])), trans: [“她的孩子来了。”（Teng 2007: 222）])])]])

第二，南岛语中传统所称的施事语态与受事语态之间的区分可以视为及物性差异，因而分析为 phi 特征差异。在这些语言中，枢纽获得特权标记：普悠玛语中的主格，如 (20)，或塔加洛语中的 ang。

#exitem("20", [#sublist[#subitem("a", [#gloss((([tr\<#emph[em]\>akaw], [dra], [paisu], [#strong[i]], [Isaw.]), ([\<#smallcaps[AV]\>steal], [#smallcaps[OBL.IND]], [money], [#smallcaps[NOM.SG]], [Isaw])), trans: [“Isaw 偷了钱。”])])#subitem("b", [#gloss((([tu=trakaw-#emph[aw]], [na], [paisu], [#strong[kan]], [Isaw.]), ([3.#smallcaps[GEN]=steal-#smallcaps[PV]], [#smallcaps[NOM.DEF]], [money], [#smallcaps[OBL.SG]], [Isaw])), trans: [“Isaw 偷了那笔钱。”])])]])

施事语态和受事语态都被假设为 Voice+D 的反映（关于其他“语态”细节见 Nie 2017）。然而两者之间的选择取决于内部论元的格和一致属性。如果内部论元给 v 上的 phi 特征赋值，那么它被标记为枢纽。这些 phi 特征随后从 v 转移到 Voice，给 Voice 赋值。这就是“受事语态”。如果内部论元不与 v 一致，那么 v 不把 phi 特征转移给 Voice。相反，Voice 由外部论元赋值，带来可预测后果：Voice 获得“施事语态”，主语被标记为枢纽。Nie (2017) 把这种互动等同于作格语言中的格和一致模式……

#exitem("21", [赋值理论下 Voice 的特征：
#sublist[#subitem("a", [\[D\] 调节外部论元的允准。])#subitem("b", [Voice 上的 phi 特征可以从下方（内部论元）或上方（外部论元）赋值。])]])

大体而言，\[D\] 调节论元结构，phi 特征调节格和一致标记。

#subsec("7.3.5", [走向统一清单])

近期理论的这种增殖把我们带到哪里？在我看来三价提议不太可能用不假设三价 Voice 的路径重新表述。当前路径的许多部分可以与 phi 特征翻译兼容，其他则不太兼容：Voice−D 强加的限制不容易用 Voice 上的 phi 特征捕捉，除非规定这些特征只能由内部论元赋值。类似地，未指定 Voice（或 #emph[XaYaZ]）不能是那些 phi 特征有时由外部论元赋值、有时未赋值（或由内部论元赋值）的配置的确定性拼出。

一般而言，所有这些与 Voice 相关现象的统一解释是否可能仍是开放问题（Wurmbrand & Shimamura 2017: 191fn12）。关于 Voice 内容的各种路径已汇聚于 \[D\] 和 phi 特征是句法中最重要的部分，并与格和一致有各种可能互动。各需要多少、可能相关 Voice 的其他哪些取值、我们期待哪些元素是显性的，这些问题很可能还会占据句法学家一段时间。

#sec("7.4", [结论])

本书旨在以形式显式、内部一致且容易转化为其他语言和现象解释的方式分析希伯来语动词系统。基本想法是核心 vP 可以被施事性修饰成分修改（或不修改），并与指定为 \[+D\]、指定为 \[−D\] 或对 \[D\] 未指定的 Voice 中心语组合。结果，希伯来语中看起来像模板以及模板间交替的东西，可以还原为语义和音系对理解良好的句法结构的解释（由与词汇词根相关的某些特异性馈送）。模板被解构了。

在我固有偏见的看法中，这些目标已经达到；第一部分的概括、分析和预测在本章开头已总结。在可能之处，与音系的联系也得到了阐述。第二部分铺陈了我如何看待这一理论在探究论元结构的理论图景中的位置。我将以一些开放研究问题结束，然后说几句最后的话。

#subsec("7.4.1", [开放问题])

当然，对希伯来语的研究不会随本书结束；即使我提出的一切都正确——它肯定不是——关于这门语言和整个闪米特语的研究仍会有许多开放问题，更不用说一般论元结构。以下是最迫切的。

第一，数据和概括。尽管我努力把概括建立在尽可能多的数据上，我并不总能定量考察希伯来语整个动词词库。在可能时，如第 3.2 节的 #emph[niXYaZ] 或第 4.2 节的 #emph[heXYiZ]，我给出了确切计数。但重要的是记住即使这些数字也不能视为权威，因为我对给定动词的分类可能不同于另一位分析者。Doron (2003) 和 Arad (2005) 的开创性工作清楚表明在不同词根之间可以发现多少变异；所以当我提出 #emph[hitXaY̯eZ] 中的动词在解读间无歧义而 #emph[niXYaZ] 中的动词可能关联不同解读时……

考虑到少数此类观察并非当前系统所预测，情况尤其如此。我对 #emph[hitXaY̯eZ] 与 #emph[niXYaZ] 之间的这一差异没有解释可提供。此外，#emph[niXYaZ] 动词允许被动解读，而 #emph[hitXaY̯eZ] 中的可能不。我可以在语义解释规则中编码这一差异，但没有提供显式分析。

再拉远来看，当前理论中被归入任意列举的系统的另一个主要成分是词根的作用。形式上，除在词汇项列表中编码共现外，我没有提供关于给定词根如何允准给定功能中心语（或反之）的显式理论。经验上，尽管历代作者强调闪米特语词根就是特异的，仍有许多可能进一步探索的途径。我在此处和那里注意到词根的词汇语义似乎影响其在形式本体中位置的地方，包括 #emph[XiY̯eZ] 的多次性事件、#emph[hitXaY̯eZ] 中反使役与反身的分野、程度达成动词以及……

类似地，词根意义的一般问题我们才刚开始触及表面。我在此不详述，因为它近来重新回到前台；好的起点见 Harley (2014)，现状概述见 Kastner & Tucker (submitted)。除形式工作外，计算建模可能为词根如何在抽象 n 维空间中聚类提供新洞见。

最后，超越理论分析，我们理想上想知道我们的形式解释在多大程度上让我们理解加工、神经生理行为与习得。所有情况下形式分析的细致程度都远超这些相关领域目前追踪的粒度。不过 Kastner et al. (2018) 尝试在一项希伯来语神经语言学实验中从此类分解路径生成预测，Frost et al. (1997)、Moscoso del Prado Martín et al. (2005)、Deutsch & Kuperman (2018) 及其同事的工作可促进进一步检验更具体词根理论的工作。希伯来语对发展文献也不陌生……

#subsec("7.4.2", [尾声：从模板到中心语])

像希伯来语模板系统这样的形态系统对形式分析提出直接谜题：形式与意义之间的映射不是一对一的，音系、形态、句法和语义以似乎难以解释的方式交织。传统上假设每个模板就是它自己的构式，而特定模板之间有时存在关系。这种每个模板实际上是自己语素的看法不令人满意，留下的问题多于答案。为什么给定模板有它有的意义而不是别的？为什么两个（或三个、四个）模板处于“交替”中？形态实际追踪什么？

于是新一波分析涌现，在我看来不亚于有远见。这些解释试图分解模板并看它们如何运作。Maya Arad 的希伯来语理论明确说明如何做到，但最终不令人满意，因为它不得不依赖外在列举语义原子之间的交替，而这些原子在形态中没有根基。Edit Doron 的理论明确了语义原语如何组合，但缺乏清楚的句法基础，而且并未完全承诺把这些元素映射到形态。因此，可以说我们需要现代希伯来语形态音系学。

在本书中，我提出了一种形式论元结构理论，解释为什么每个“模板”是它现在的样子，以及为什么模板处于某些相互关系中。所得解释看起来很像同一框架内对其他现象和语言的解释。人们能以更具体术语理解跨语言变异——例如线性化相同结构的音系约束在闪米特语中可能看起来不同于非闪米特语——在我看来是进步的明显标志。尽管我们仍需理解词汇信息如何精确嵌入刚性句法，所得图景却相当易于把握：句法生成，接口……
