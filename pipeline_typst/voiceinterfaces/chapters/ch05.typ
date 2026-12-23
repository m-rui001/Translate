#import "../template.typ": *

#chaptertitle(5, [被动与名词化])

前三章引入了一个 Voice 中心语系统，目前只为希伯来语的论元结构交替提出过（接下来两章考察其他语言是否应作类似分析）。回顾第 2–4 章，动词形式共有七种不同可能性（五个非被动模板），总结于表 5.1。

#tablebox("5.1", [迄今功能中心语的七种组合], [
#table(
  columns: 4,
  align: (left, left, left, left,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  [Voice？], [√#smallcaps[ACTION]?], [#emph[p]#text(size: 0.72em, baseline: -0.25em)[−D]?], [模板],
  [Voice], [], [], [#emph[XaYaZ]],
  [Voice], [√#smallcaps[ACTION]], [], [#emph[XiY̯eZ]],
  [Voice−D], [], [], [#emph[niXYaZ]],
  [Voice−D], [√#smallcaps[ACTION]], [], [#emph[hitXaY̯eZ]],
  [Voice+D], [], [], [#emph[heXYiZ]],
  [Voice], [], [#emph[p]#text(size: 0.72em, baseline: -0.25em)[−D]], [#emph[niXYaZ]],
  [Voice], [√#smallcaps[ACTION]], [#emph[p]#text(size: 0.72em, baseline: -0.25em)[−D]], [#emph[hitXaY̯eZ]],
  table.hline(stroke: 0.75pt),
)
], size: 9pt)

但论元结构不只存在于动词领域：一些名词和形容词也有论元，尤其在希伯来语中，某些派生形式的形态历史显然来自动词。这里要考察的问题是：三价理论对派生形式行为的预测有多好？

本章考察三种行为通常得到很好理解的构式：动词性被动、形容词性被动和名词化。我说“很好理解”，但当然各种实现不同，一些理论观点也不同。本章范围有限：我采纳迄今发展的理论，基本上看当不同 VoiceP 嵌入额外结构时会发生什么。凡我认为结果确实涉及当前争论之处，我会强调；否则重点在于表明，一旦非黏着语言的“异域”VoiceP 被构建起来，更高材料在句法、语义和音系上以相当透明的方式组合。

换言之，我把本章构式的底层结构视为普遍的。因此，本章各节会与前面略有不同。第 5.1 节考察被动动词（中心语 Pass），第 5.2 节形容词性被动（中心语 a），第 5.3 节名词化（中心语 n），第 5.4 节结论并讨论名词派生动词。每种情况我都从该领域现状的一般背景开始，然后引入希伯来语数据，接着是形式分析（把一般共识与希伯来语数据结合）。重要的是，不同模板与这些嵌入中心语的互动方式不同，所以我们会花些时间分析……

#sec("5.1", [被动化])

#subsec("5.1.1", [背景])

我对被动词的定义见 (1)。它无意引起争议；关于各种相关问题的综述见 Williams (2015)。

#exitem("1", [#sublist[#subitem("a", [被动词是一个不及物动词，它在常规主语位置没有显性外部论元，但有一个 Agent，该 Agent 要么 (a) 是隐含的并作存在封闭，要么 (b) 在 by-短语中显性化。])#subitem("b", [形式上，Spec,VoiceP（或 Spec,TP）中没有外部论元，但语义中有 Agent 角色。])]])

我想从一开始就澄清：描写上常说的“被动”不一定是我形式定义所指。人们常读到罗曼语（如法语 se）、希腊语或其他语言和语系中的“被动”。但这个术语是前理论地为方便而用：法语 se、希腊语非主动形态、卡纳达语非主动后缀（Lidz 2001）等所追踪的元素是非主动 Voice 中心语。正如 Alexiadou & Doron (2012) 和 Alexiadou et al. (2015: 123) 所论证、Spathas et al. (2015) 与 Kastner & Zu (2017) 再次强调的，有两种结构可以产生被动解读：一种是带非主动 Voice 的 VoiceP……

文献提出被动的一些特征可用作诊断（Baker et al. 1989; Sichel 2009; Spathas et al. 2015），其中一些已在第 3.2.1 节使用。被动动词/小句可以带指定 Agent 的 by-短语 (2)、允许施事取向状语 (3)、允许控制进入附加语小句 (4)，并显示分离指称效应 (5)，即 Agent 与 Theme 不能同指。隐含 Agent 的存在绑定意味着它本身不能被控制或约束 (6)。

#exitem("2", [船被（Bill）弄沉了。])

#exitem("3", [船被故意弄沉了。])

#exitem("4", [EA#sub[i]​ 船被弄沉以便 PRO#sub[i]​ 领取保险金。])

#exitem("5", [EA#sub[i]​ 孩子#sub[\*i/j]​ 被梳了头。])

#exitem("6", [#sublist[#subitem("a", [Mary#sub[i]​ 想让 John 被看见（\*被 Mary#sub[i]​）。])#subitem("b", [每位记者#sub[i]​ 都想让总统被采访（被某人#sub[\*i/j]​）。])]])

综合现有关于被动中心语的文献（Bruening 2013; Alexiadou et al. 2015），我把 Pass 形式化如下。在句法中，Pass 合并在 Voice 之上，它与紧邻其下的 Spec,VoiceP 中 DP 的合并不相容。Bruening (2013) 把这一约束实现为对与被动中心语组合的 VoiceP 大小的选择要求。

在语义中，Pass 同样对隐含外部论元作存在封闭 (7)。有两种形式化方式。我采纳的是 Bruening (2013) 的方式：Pass 把 VoiceP 作为论元并封闭 Agent 角色：

#exitem("7", [⟦Pass⟧ = λPλe∃x.Agent(x,e) & P(e)])

这一指称与我在第 3.3.2 节为 Voice−D 的被动异义项所提出的相同 (8)。

#exitem("8", [⟦Voice−D⟧ =
#sublist[#subitem("a", [λPλe∃x.Agent(x,e) & P(e) / {√rtsx“谋杀”，√’mr“说”，……}])#subitem("b", [λP#sub[⟨s,t⟩]​.P])]])

另一种语义是迫使 Voice 在 Pass 语境中选择无 Agent 的异义项，然后让 Pass 自己引入（存在封闭的）Agent。为完整起见我指出这一可能。

#exitem("9", [⟦Voice⟧ = λP.P / Pass —])

#exitem("10", [⟦Pass⟧ = λPλe∃x.P(e) & Agent(x,e)])

Pass 的音系是语言特异的。在英语中它拼出助动词 be，在德语中拼出 werden，而在希伯来语中我将在下文主张它覆盖其所合并的词干 VoiceP 的元音。

#subsec("5.1.2", [描写性概括])

希伯来语有两个专属被动模板：#emph[XuYaZ] 和 #emph[huXYaZ]。我还没有描述这些模板。(11) 给出 #emph[XuYaZ] 的主动—被动例子对。

#exitem("11", [#sublist[#subitem("a", [#gloss((([ha-jeled], [#emph[sider]], [et], [ha-xeder.]), ([the-boy], [organized.#smallcaps[INTNS]], [#smallcaps[ACC]], [the-room])), trans: [“男孩整理了他的房间。”])])#subitem("b", [#gloss((([ha-xeder], [#emph[sudar]], [(al-jedej], [ha-jeled).]), ([the-room], [organized.#smallcaps[INTNS.PASS]], [by], [the-boy])), trans: [“房间被（男孩）整理好了。”])])]])

我在此互换使用 #emph[XuYaZ] 和 #emph[huXYaZ]，因为除了它们从不同模板派生之外，似乎没有差别。

希伯来语被动通过上述标准测试。by-短语见 (11)，其余如下：施事取向状语 (12)、控制进入附加语小句 (13)、分离指称效应 (14)、隐含 Agent 的存在绑定 (15)。

#exitem("12", [#gloss((([ha-sfina], [#emph[hutbea]], [#strong[be-jodin].]), ([the-ship], [sank.#smallcaps[CAUS.PASS]], [in-cognizance])), trans: [“船被故意弄沉了。”])])

#exitem("13", [#gloss((([EA#sub[i]​ ], [ha-sfina], [#emph[hutbea]], [kedej], [PRO#sub[i]​ ], [lekabel], [et], [ha-bituax.]), ([], [the-ship], [sank.#smallcaps[CAUS.PASS]], [in.order.to], [], [to.receive], [#smallcaps[ACC]], [the-insurance])), trans: [“船被弄沉以领取保险金。”])])

#exitem("14", [#gloss((([EA#sub[i]​ ], [ha-jeled#sub[\*i/j]​ ], [#emph[sorak].]), ([], [the-boy], [combed.#smallcaps[INTNS.PASS]])), trans: [“男孩被梳了头。”])])

#exitem("15", [#sublist[#subitem("a", [#gloss((([dana#sub[i]​ ], [rotsa], [ʃe-ha-jeled], [#emph[jesorak]], [(\*al-jedej], [dana#sub[i]​ ).]), ([Dana], [wants], [that-the-boy], [will.comb.#smallcaps[INTNS.PASS]], [by], [Dana])), trans: [“Dana 想让男孩被梳头（\*被 Dana#sub[i]​）。”])])#subitem("b", [#gloss((([kol], [hore#sub[i]​ ], [rotse], [ʃe-roʃ], [ha-memʃala], [#emph[jesorak]], [(al-jedej], [miʃeu#sub[\*i/j]​ ).]), ([every], [parent], [wants], [that-head.of], [the-government], [will.comb.#smallcaps[INTNS.PASS]], [by], [someone])), trans: [“每位家长都想让总理被梳头（被别人）。”])])]])

人们普遍接受希伯来语的动词性被动通过某种句法被动化操作从主动对应项派生，无论框架是句法的（Doron 2003; Alexiadou & Doron 2012; Borer 2013）还是词汇主义的（Reinhart & Siloni 2005; Ussishkin 2005; Laks 2011）。被动中动词的意义是组合性的、透明的，非被动模板则不然。例如，“强化被动” #emph[XuYaZ] 中的动词总是“强化” #emph[XiY̯eZ] 中主动动词的被动化版本（表 5.2a），“使役被动” #emph[huXYaZ] 中的动词总是“使役” #emph[heXYiZ] 中主动动词的被动化版本（b 行）。

#tablebox("5.2", [被动模板中可预测的交替], [
#table(
  columns: 6,
  align: (left, left, left, left, left, left,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  [], [], table.cell(colspan: 2)[主动], table.cell(colspan: 2)[被动],
  [a.], [#emph[XiY̯eZ] $∼$ #emph[XuYaZ]], [#emph[biʃel]], [“煮”], [#emph[buʃal]], [“被煮”],
  [b.], [#emph[heXYiZ] $∼$ #emph[huXYaZ]], [#emph[heʃmid]], [“摧毁”], [#emph[huʃmad]], [“被摧毁”],
  table.hline(stroke: 0.75pt),
)
], size: 9pt)

“句法中的”派生观——既有主动动词被动化为被动词——解释了希伯来语被动的两个重要事实：第一，不存在没有从其派生的主动基础的被动词（即 #emph[XuYaZ] 和 #emph[huXYaZ] 中的动词）；第二，被动词只能表示主动形式的被动化，其中被动化按上述定义指外部论元的抑制。

在形态音系上，两个被动模板中的动词有两个重要特征。第一，如前所述，它们形成可预测的交替。#emph[XuYaZ] 中的动词从 #emph[XiY̯eZ] 中的主动动词派生，#emph[huXYaZ] 中的动词从 #emph[heXYiZ] 中的主动动词派生。第二个特征在 Kastner (2019) 之前没有被明确讨论过，尽管若干工作注意到了某些方面（Ussishkin 2005; Borer 2013）：无论底层主动模板、词根、时态或任何其他变量如何，词干形式统一有元音 u-a。这可以从表 5.3–5.4 的完整范式中看到，并与全书中看到的主动形式形成鲜明对比。

#tablebox("5.3", [被动 gudal“被抚养”和 hugdal“被扩大”的过去时], [
#table(
  columns: 5,
  align: (left, left, left, left, left,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  [], table.cell(colspan: 2)[#emph[XuYaZ]~√gdl], table.cell(colspan: 2)[#emph[huXYaZ]~√gdl],
  [], [#smallcaps[SG]], [#smallcaps[PL]], [#smallcaps[SG]], [#smallcaps[PL]],
  [1], [g#strong[u]d#strong[a]l-ti], [g#strong[u]d#strong[a]l-nu], [h#strong[u]gd#strong[a]l-ti], [h#strong[u]gd#strong[a]l-nu],
  [2M], [g#strong[u]d#strong[a]l-ta], [g#strong[u]d#strong[a]l-tem], [h#strong[u]gd#strong[a]l-ta], [h#strong[u]gd#strong[a]l-tem],
  [2F], [g#strong[u]d#strong[a]l-t], [g#strong[u]d#strong[a]l-tem], [h#strong[u]gd#strong[a]l-t], [h#strong[u]gd#strong[a]l-tem],
  [3M], [g#strong[u]d#strong[a]l], [g#strong[u]d⟨#strong[a]⟩l-u], [h#strong[u]gd#strong[a]l], [h#strong[u]gd⟨#strong[a]⟩el-u],
  [3F], [g#strong[u]d⟨#strong[a]⟩l-a], [g#strong[u]d⟨#strong[a]⟩l-u], [h#strong[u]gd⟨#strong[a]⟩el-a], [h#strong[u]gd⟨#strong[a]⟩el-u],
  table.hline(stroke: 0.75pt),
)
], size: 9pt)

#tablebox("5.4", [被动 jegudal“将被抚养”和 jugdal“将被扩大”的将来时], [
#table(
  columns: 5,
  align: (left, left, left, left, left,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  [], table.cell(colspan: 2)[#emph[XuYaZ]~√gdl], table.cell(colspan: 2)[#emph[huXYaZ]~√gdl],
  [], [#smallcaps[SG]], [#smallcaps[PL]], [#smallcaps[SG]], [#smallcaps[PL]],
  [1], [j-e-g#strong[u]d#strong[a]l], [n-e-g#strong[u]d#strong[a]l], [j-#strong[u]gd#strong[a]l], [n-#strong[u]gd#strong[a]l],
  [2M], [t-e-g#strong[u]d#strong[a]l], [t-e-g#strong[u]d⟨#strong[a]⟩l-u], [t-#strong[u]gd#strong[a]l], [t-#strong[u]gd⟨#strong[a]⟩el-u],
  [2F], [t-e-g#strong[u]d⟨#strong[a]⟩l-i], [t-e-g#strong[u]d⟨#strong[a]⟩l-u], [t-#strong[u]gd⟨#strong[a]⟩el-i], [t-#strong[u]gd⟨#strong[a]⟩el-u],
  [3M], [j-e-g#strong[u]d#strong[a]l], [j-e-g#strong[u]d⟨#strong[a]⟩l-u], [j-#strong[u]gd#strong[a]l], [j-#strong[u]gd⟨#strong[a]⟩el-u],
  [3F], [t-e-g#strong[u]d#strong[a]l], [j-e-g#strong[u]d⟨#strong[a]⟩l-u], [t-#strong[u]gd#strong[a]l], [j-#strong[u]gd⟨#strong[a]⟩el-u],
  table.hline(stroke: 0.75pt),
)
], size: 9pt)

这是我们作为动词模板讨论的最后两个，因此这里总结它们（相同的）行为。

#exitem("16", [关于 #emph[XuYaZ] 和 #emph[huXYaZ] 的概括
#sublist[#subitem("a", [配置：动词只出现在被动配置中。])#subitem("b", [交替：#emph[XuYaZ] 中的动词总是 #emph[XiY̯eZ] 中主动动词的被动版本。#emph[huXYaZ] 中的动词总是 #emph[heXYiZ] 中主动动词的被动版本。])]])

#subsec("5.1.3", [希伯来语中的 Pass 中心语])

遵循 Doron (2003) 和 Alexiadou & Doron (2012) 关于独立 Pass 的论证，我论证了在希伯来语中 Pass 以相当无趣的方式与 VoiceP 组合，尽管结果的某些方面富有启发（Kastner & Zu 2017; Kastner 2019）。我在此总结发现。

既有 VoiceP 可以被 Pass 被动化。为精确起见，主动 hegdil“扩大”的结构见 (17a)，被动 hugdal“被扩大”的结构见 (17b)。

#exitem("17", [#sublist[#subitem("a", [#treebox[#stree(([TP], [DP#sub[2]​], ([#h(0.6em) ], [T], ([VoiceP], [#strike[DP#sub[2]​]], ([#h(0.6em) ], [Voice#text(size: 0.72em, baseline: -0.25em)[+D]#linebreak() #emph[he-,i]], ([#h(0.6em) ], ([v], [√gdl], [v]), [DP#sub[1]​]))))))]])#subitem("b", [#treebox[#stree(([TP], [DP], ([#h(0.6em) ], [T], ([PassP], [Pass#linebreak() #emph[-u-]], ([#h(0.6em) ], [Voice#text(size: 0.72em, baseline: -0.25em)[+D]#linebreak() #emph[he-,a]], ([#h(0.6em) ], ([v], [√gdl], [v]), [#strike[DP]]))))))]])]])

这些结构推导出句法和语义概括，被动词直接从两个特定模板中的主动动词派生。

Kastner (2019) 详细表明这一结构配置如何也正确预测异形互动。对上面的例子，Voice+D 在结构上与 T 相邻，因此其词干元音可由时态值或 T 上的 phi 特征条件化。一旦 Pass 介入，Voice+D 的这种语境条件化就不可能，导致统一的 u-a 模式。#emph[XuYaZ] 同样如此。

#exitem("18", [#treebox[#stree(([TP], [T+Agr], ([#h(0.6em) ], [#strong[Pass]#linebreak() #strong[#emph[u]]], ([#h(0.6em) ], [Voice#text(size: 0.72em, baseline: -0.25em)[+D]#linebreak() #emph[he,a]], [vP]))))]])

#exitem("19", [#sublist[#subitem("a", [√gdl ↔ gdl])#subitem("b", [Voice+D ↔ $cases("he,a" & "/" "Pass —", "he,i" & "/" "—")$])#subitem("c", [Pass ↔ \[+high +round\]#sub[Pass]​])]])

#exitem("20", [#sublist[#subitem("a", [循环 1（VoiceP）：/he,a/ + /gdl/ ⇒ hegdal])#subitem("b", [循环 2（PassP）：/u/ + hegdal ⇒ hugdal])]])

接下来考虑为什么不能为希伯来语设定额外的被动态 Voice 变体（额外非主动 Voice 中心语）。如果 #emph[heXYiZ] 如假设用 Voice+D 派生，那么透明被动化不能通过改变 Voice 中心语实现：我们会得到完全不同的构式，失去与 Voice+D/#emph[heXYiZ] 的一切（语义和音系）联系。我得出结论：被动词确实通过在 Voice 之上、T 之下使用 Pass 中心语派生，并且把 Pass 分析与本书系统结合正确预测希伯来语被动词的句法、语义和音系行为。

尚待讨论的是 Pass 与不同 VoiceP 的组合性。应考虑表 5.5 中的组合。

#tablebox("5.5", [Pass 与 VoiceP 的组合], [
#table(
  columns: 5,
  align: (left, left, left, left, center,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  [], [], [], [], [Attested?],
  [a.], [Pass], [Voice], [], [✗],
  [b.], [Pass], [Voice], [√#smallcaps[ACTION]], [#emph[XuYaZ]],
  [c.], [Pass], [Voice#text(size: 0.72em, baseline: -0.25em)[−D]], [], [✗],
  [d.], [Pass], [Voice#text(size: 0.72em, baseline: -0.25em)[−D]], [√#smallcaps[ACTION]], [✗],
  [e.], [Pass], [Voice#text(size: 0.72em, baseline: -0.25em)[+D]], [], [#emph[huXYaZ]],
  table.hline(stroke: 0.75pt),
)
], size: 9pt)

没有显性形态证据表明 Pass 与未指定 Voice 组合。据我所知这是历史偶然：古典希伯来语有一个编码“#emph[XaYaZ] 的被动”的模板，即 \[Pass VoiceP\]。Kastner (2016: 120) 推测在现代希伯来语中 Pass 只能与“保证”外部论元的结构组合；这些是表 5.5 的 b 行和 e 行，而非其他。

也可以提出我称为 Voice−D 被动异义项的实际上是 \[Pass Voice\] 的拼出。但 Ahdout & Kastner (2019) 提出若干论据反对这一可能。第一，Pass-被动（在 #emph[XuYaZ] 和 #emph[heXYiZ] 中）绝不能经历名词化或形成不定式和祈使式（Kastner & Zu 2017），而 Voice−D-被动可以。第二，Pass 具有上述可预测形态属性，而 Voice−D 在形态上与其他形式无关。

#sec("5.2", [形容词性被动])

#subsec("5.2.1", [背景])

动词性被动与形容词性被动的区分在文献中已确立，尽管关于界线划在哪里有不同解释（Wasow 1977; Levin & Rappaport 1986; Borer & Wexler 1987; Embick 2004; Alexiadou et al. 2014; Alexiadou et al. 2015; Bruening 2014）。无论如何诊断和分析，动词性被动被视为动词系统的一部分，形容词性被动在分布上与形容词一致。

我想强调的是 Voice 在形容词性被动中的位置，这一点需要对这些构式相关不同解读有更多背景。现在已经普遍假设蕴含先前事件的形容词性被动与这些事件的至少某些 Agent 兼容。主要洞见如下。

形容词可以根据它们描述实体的静态特征还是由先前事件导致的状态来区分；这是 Embick (2004) 的静态/结果区分，他以静态 open 和结果 opened 为例提出以下诊断。

#exitem("21", [事件取向副词：结果式只允许像 (a) 中的施事取向副词；(b) 中其他副词的解读有歧义。
#sublist[#subitem("a", [包裹保持 #strong[小心地 ✗开着/✓被打开]。])#subitem("b", [#strong[最近开着的门]。\[它最近开着\] #strong[最近被打开的门]。\[歧义：门最近开着或门最近正被打开\]])]])

#exitem("22", [创造类动词（仅静态）。门 {#strong[建造/创造/制作] ✓开着/✗被打开}。])

#exitem("23", [次级谓词（仅静态）。Mary #strong[踢门 ✓开着/✗被打开]。])

#exitem("24", [加 -un 前缀（大多结果式）。✗ #strong[unopen] / ✓ #strong[unopened]])

在某些情况下形态表明某形式是静态还是结果式：open 和 molten 是静态，而 opened 和 melted 是结果式。然而许多情况下形式有歧义：closed、fractured 等。上述测试区分“简单”形容词和嵌入事件的形容词。在 Embick 的分析中，前者通过形容词化词根派生，后者通过形容词化事件（vP/VoiceP）派生。因此 Embick 的结果式兼含“目标状态”和“结果状态”形容词性被动，这一语义区分可通过形容词性被动能否被“still”修饰来诊断（Kratzer 2000; Alexiadou et al. 2014）。

后续工作考察了可附加到形容词性被动的修饰语种类（Meltzer-Asscher 2011; McIntyre 2013; Alexiadou et al. 2014; Bruening 2014; Gehrke & Marco 2014）。至少在英语、德语、希伯来语和西班牙语中，以下构式对（结果式）形容词性被动可用。Agent 蕴含不可能：

#exitem("25", [#sublist[#subitem("a", [门被打开了，但没有人打开过它。])#subitem("b", [德语（Alexiadou et al. 2014: 124） \* #gloss((([Die], [Münze], [ist], [schon], [lange], [#emph[versunken]], [\*aber], [keiner], [hat], [sie], [je], [versenkt]), ([the], [coin], [is], [already], [long], [sunk.Adj], [but], [nobody], [has], [she], [ever], [sunk.#smallcaps[PASS.PTCP]])), trans: [“硬币已经被沉了一段时间，但没有人把它沉下去。”（德语）])])]])

by-短语只有在其对 Agent 从而对事件的修饰能通过检查终态辨别时才可能。可以看出一位编辑做了好工作，但看不出编辑感到无聊：

#exitem("26", [#gloss((([ha-sefer], [#emph[arux]], [al-jedej], [orex], [{~✓#strong[metsujan]], [/], [✗#strong[meʃoamam]~}.]), ([the-book], [edited.Adj], [by], [editor], [#h(1em) excellent], [], [#h(1em) bored])), trans: [“这本书由一位优秀/\*无聊的编辑编辑过。”（Meltzer-Asscher 2011: 823）])])

类似地，工具只有在其对事件的修饰能通过检查终态辨别时才可能。蓝铅笔的字迹与其他铅笔的字迹可区分，但漂亮铅笔的字迹不可（不过参 McIntyre 2013 与 Bruening 2014）：

#exitem("27", [#gloss((([ha-mixtav], [#emph[katuv]], [be-iparon], [{~✓#strong[kaxol]], [/], [✗#strong[jafe]~}.]), ([the-letter], [written.Adj], [in-pencil], [#h(1em) blue], [], [#h(1em) pretty])), trans: [“这封信是用一支蓝色/\*漂亮铅笔写的。”（Meltzer-Asscher 2011: 825，归于 Julia Horvath）])])

确切的句法结构是 Alexiadou et al. (2014)、Alexiadou et al. (2015) 基于英语与希腊语细微差异从跨语言视角讨论的问题。我从他们的讨论和现有文献中取用的是 (28) 中的基本结构，意在无争议：

#exitem("28", [#sublist[#subitem("a", [形容词（静态）：\[√Root a\]])#subitem("b", [形容词性被动（结果式）：\[\[a \[Voice \[√Root v\]\]\]])]])

我不承诺形容词或形容词性被动在任何解读下的特定语义，但可以从 Kratzer (2000) 提出的结果状态形容词语义开始：

#exitem("29", [⟦Adj⟧ = λRλt∃e,y.R(e)(y) & $τ$(e) $≤$ t])

#subsec("5.2.2", [描写性概括])

本节考察希伯来语中若干已确立的诊断。形容词性被动出现在两种被动分词形式 meXuYaZ 和 muXYaZ（分别为 #emph[XuYaZ] 和 #emph[huXYaZ] 的分词），或与 #emph[XaYaZ] 相关的 #emph[XaYuZ] 形式中。

希伯来语分词既用作现在时动词形式，也用作罗曼语式分词，即混合的名词—形容词范畴。希伯来语分词一般在形式上介于动词与形容词或名词之间有歧义（Boneh 2013; Doron 2013）。在 #emph[XaYaZ] 中主动分词可以是动词或名词。在其他模板中（以及 #emph[XaYuZ] 被动分词中），形容词解读也可用，如 (30b) 中的 metsujan“优秀的”。

#exitem("30", [#sublist[#subitem("a", [#gloss((([ha-ʃelet], [#emph[more]], [al], [ha-derex], [la-park.]), ([the-sign], [indicates.#smallcaps[PTCP.SMPL]], [on], [the-road], [to.the-park])), trans: [“标志牌指示着通往公园的路。”])])#subitem("b", [#gloss((([josi], [#emph[more]], [#strong[metsujan].]), ([Yossi], [teacher.#smallcaps[PTCP.SMPL]], [excellent.#smallcaps[INTNS.PASS.Prs]])), trans: [“Yossi 是一位优秀的教师。”])])]])

形式 meXuYaZ 和 muXYaZ 介于动词形式和形容词形式之间有歧义，正如英语 closed 一样。Doron (2000) 确立了区分动词性被动与形容词性被动的十项诊断（事实上许多区分动词与形容词总体）。这里给出这些差异的几个例子。重要的是，只有有界事件（状态变化和起始）可以作为形容词性被动的输入（后者是结果式的）。

在主动形式中，限定动词常与系词加分词形成对比。看将来时动词 (31a) 和将来时分词 (31b)。

#exitem("31", [#sublist[#subitem("a", [将来时动词： #gloss((([maxar], [ani], [{#emph[oxal]], [#emph[/]], [#emph[aklit]}.]), ([tomorrow], [I], [will.eat.#smallcaps[SMPL]], [], [will.record.#smallcaps[CAUS]])), trans: [“明天我将吃/录制一些东西。”])])#subitem("b", [将来时系词加分词： \# #gloss((([maxar], [ani], [#strong[eheje]], [{#emph[oxél]], [#emph[/]], [#emph[maklit]}.]), ([tomorrow], [I], [will.be.#smallcaps[SMPL]], [eat.#smallcaps[SMPL.PRS]], [], [record.#smallcaps[SMPL.CAUS]])), trans: [（字面义：“明天我将正在吃/录制。”）])])]])

Doron (2000) 表明系词后不允许动词，所以 (31b) 中的形式必须是形容词或名词。当分词在泛称语境中用作名词时可用，如“吃害虫者”(32a) 或“录制东西者”(32b)。如果 (32) 中系词的补足语是分词，这正是预期的。

#exitem("32", [#sublist[#subitem("a", [#emph[XaYaZ] 的分词：“那就说吧！怎么，你想让我成为这里唯一吃害虫和其他犹太人忌食肉类的人吗？;-)”#footnote[链接（2014 年 11 月检索）。该例出现在论坛对话中，参与者讨论在挪威吃虾的经历。ʃratsim“害虫”是非犹太洁食如海鲜的常用词。]])#subitem("b", [#emph[heXYiZ] 的分词：“看来我将是录制这个的人/这个的固定录制者。”])]])

因此可以区分希伯来语中的动词性被动和形容词性被动，并拆解分词的不同解读。回想对英语，Embick (2004) 证明如果门是关着的，它可能是被造出来时就关着（形容词性被动，静态），也可能是从开着状态被关上（动词性被动，事件性）。同样的逻辑适用于希伯来语中 record 和 cover 这类动词。(33a) 中隐含的现在时有歧义：动词（进行）解读与形容词（静态）解读。然而在希伯来语中将来时系词诊断形容词性被动形式（Doron 2000）。因此 (33b) 中的将来时明确是形容词性的（Doron 2000; Horvath & Siloni 2008; Meltzer-Asscher 2011）。

#exitem("33", [#sublist[#subitem("a", [#gloss((([ha-kontsert], [#emph[muklat].]), ([the-concert], [record.#smallcaps[CAUS.PASS.PRS]])), trans: [“音乐会正在录制。”/“音乐会已经被录制。”])])#subitem("b", [#gloss((([ha-kontsert], [#emph[jihie]], [#strong[muklat].]), ([the-concert], [will.be.#smallcaps[SMPL]], [record.#smallcaps[CAUS.PASS.PRS]])), trans: [“音乐会将（已经）被录制。”])])]])

#exitem("34", [#sublist[#subitem("a", [#gloss((([ha-sir], [#emph[mexuse].]), ([the-pot], [cover.#smallcaps[INTNS.PASS.PRS]])), trans: [“有人在盖锅。”（动词性）“锅被盖着。”（形容词性）])])#subitem("b", [#gloss((([ha-sir], [#emph[jihie]], [#strong[mexuse].]), ([the-pot], [will.be.#smallcaps[SMPL]], [cover.#smallcaps[INTNS.PASS.PRS]])), trans: [“锅将被盖着。”（仅形容词性）])])]])

文献中还提到动词性被动与形容词性被动的另外两点差异（Horvath & Siloni 2008; Horvath & Siloni 2009; Meltzer-Asscher 2011; Kastner & Zu 2017）。第一，形容词形式可以有习语解读 (35a)，而被动词 (35b) 总是组合性的。

#exitem("35", [#sublist[#subitem("a", [#gloss((([ze], [#emph[jihie]], [#strong[muvan]], [#strong[me-elav].]), ([this], [will.be.#smallcaps[SMPL]], [understand.#smallcaps[CAUS].#smallcaps[PASS.PRS]], [from-to.him])), trans: [“这将是不言而喻的。”])])#subitem("b", [\# #gloss((([ze], [#emph[juvan]], [#strong[me-elav]]), ([this], [understand.#smallcaps[CAUS].#smallcaps[PASS]#(".")Fut], [from-to.him])), trans: [（没有直接清楚的意义）])])]])

被动分词作为形容词性被动，无论其模板如何都可以有习语解读。“简单” matsats“吸”的被动分词可以有习语解读 (36a)，而中被动“中动” nimtsats 只能字面理解 (36b)。

#exitem("36", [#sublist[#subitem("a", [#gloss((([ze], [#emph[haja]], [#strong[matsuts]], [#strong[me-ha-etsba].]), ([this], [was.#smallcaps[SMPL]], [sucked.#smallcaps[SMPL]], [from-the-finger])), trans: [“这完全是编造的。”])])#subitem("b", [#gloss((([ze], [#emph[nimtsats]], [#strong[me-ha-etsba].]), ([this], [sucked.#smallcaps[MID]], [from-the-finger])), trans: [“这是从手指上吸来的。”（无习语解读）])])]])

第二，综合被动迫使分离解读：外部论元与内部论元不能指同一实体（Baker et al. 1989）。带分词的形容词形式 (37a) 允准同指，而动词形式 (37b) 不允准（Sichel 2009: 720）：

#exitem("37", [#sublist[#subitem("a", [#gloss((([ha-jalda], [#emph[hajta]], [#strong[mesorek-et].]), ([the-girl], [was], [comb.#smallcaps[INTNS.PASS.PRS]-#smallcaps[F]])), trans: [“女孩被梳了头。”（Agent =/≠ Theme）], note: [（Agent =/≠ Theme）])])#subitem("b", [#gloss((([ha-jalda], [#emph[sork-a].]), ([the-girl], [comb.#smallcaps[INTNS].#smallcaps[PASS]#(".")Past-#smallcaps[F]])), trans: [“女孩被梳了头。”], note: [（Agent ≠ Theme）])])]])

最后，有清楚理由认为形容词性被动与动词性被动的分野确实是动词与形容词差异的结果。希伯来语直接宾语标记 et 由动词允准 (38a)，但在希伯来语分析形式中当它们有静态解读时从不出现 (38b)，这里以主动形式展示（主动形式允准宾格）。

#exitem("38", [#sublist[#subitem("a", [#gloss((([ha-arafel], [texef], [#emph[jexase]], [et], [kol], [ha-rexov.]), ([the-fog], [soon], [will.cover.#smallcaps[INTNS]], [#smallcaps[ACC]], [all], [the-street])), trans: [“雾即将覆盖整条街。”])])#subitem("b", [?? #gloss((([ha-arafel], [ha-kaved], [#emph[jihie]], [#strong[mexase]], [et], [kol], [ha-rexov]), ([the-fog], [the-heavy], [will.be.#smallcaps[SMPL]], [cover.#smallcaps[INTNS.PRS]], [#smallcaps[ACC]], [all], [the-street])), trans: [（字面义：“浓雾将覆盖整条街）])])]])

Horvath & Siloni (2008) 给出额外理由把两种形式归入两个词汇范畴。

因此希伯来语的图景与文献中讨论的罗曼语和日耳曼语相当相似。希伯来语的差异在于模板之间的差别，我将在第 5.2.3.3 节谈到。

#subsec("5.2.3", [希伯来语中的形容词化成分 a])

在 DM 中，已普遍假设简单（静态）形容词通过把形容词化中心语 a 与词根合并派生。我假设同一个中心语派生所有种类的形容词，无论静态还是被动——唯一重要的是嵌入该中心语之下的结构。但这意味着我需要先就希伯来语形容词的形态说几句。我最终将设定音系上不同的 a 中心语用于静态形容词，而形容词性被动是 a 中心语与 VoiceP 合并的结果。第 5.3.3 节将对名词化提出同类说明。

#subsubsec("5.2.3.1", [静态形容词])

静态（普通）形容词没有事件蕴含或内部结构。我假设在希伯来语中，如其他语言的大多数基线分析一样，形容词通过把形容词化中心语（这里是小 a）与词根合并派生（Embick 2004）：

#exitem("39", [#treebox[a. open #stree(([a], [√#smallcaps[open]], [a])) b. closed（静态解读） #stree(([a], [√#smallcaps[close]], [a#linebreak() #emph[-ed]]))]])

形容词可以出现在各种形态音系模式中，每一种都列为小 a 的可能体现形式。#footnote[如第 1 章所述，我用“模式”指形容词或名词领域中的一种形态音系形式。原则上不同模式数量无限，但动词模板只有七个。]

#exitem("40", [#treebox[a. barur“清楚的”（#emph[XaYuZ]） #stree(([a], [√brr], [a#sub["XaYuZ"]​ ])) b. katan“小的”（#emph[XaYaZ]） #stree(([a], [√k̯tn], [a#sub["XaYaZ"]​ ])) c. ʃamen“胖的”（#emph[XaYeZ]） #stree(([a], [√ʃmn], [a#sub["XaYeZ"]​ ]))]])

这些模式中有两个与现在时（分词）动词被动 meXuYaZ 和 muXYaZ 同音。因此我被迫假设存在两个独立的形容词中心语，即 a#sub[INTNS]​ 和 a#sub[CAUS]​，以及其他可能模式，就像英语显示形容词性 -ed（wingéd, learnéd）与动词性 -ed 并存。给定词根通常有一个基本形容词形式，如 (40) 中的形式。因此形容词可能以这种形式或类似分词的形式出现，意义有细微 (41a–b) 或实质 (42a–b) 差异。

#exitem("41", [#treebox[a. kaur“丑的”（#emph[XaYuZ]） #stree(([a], [√k’r], [a#sub["XaYuZ"]​ ])) b. mexoar“丑的” #stree(([a#sub["INTNS"]​ ], [√k’r], [a#sub["INTNS"]​ ]))]])

#exitem("42", [#treebox[a. parua“野的”（#emph[XaYuZ]） #stree(([a], [√pr’], [a#sub["XaYuZ"]​ ])) b. mufra“疯狂的” #stree(([a#sub["CAUS"]​ ], [√pr’], [a#sub["CAUS"]​ ]))]])

另一种可能是假设即使这些静态形容词也有底层动词结构，只是该结构不被解释。这一路径让人想起第 3.3.2 节提到的起始和希腊语事实。也许上述希伯来语情况中只有一个形容词化中心语 a，它接一个不被解释的动词结构。我没有特别理由支持哪一种观点，因此坚持 (41–42) 中的分析，只因为它们涉及较少结构。下节复杂事件名词也可以作同样说明。但注意这一替代方案随后应扩展到英语 (39b) 等情况：什么阻止我们假设 closed 中有底层动词结构呢……

#subsubsec("5.2.3.2", [形容词性被动])

静态形容词与形容词性被动的区别在于后者嵌入 VoiceP。Bruening (2014: 386) 论证形容词性被动的内部论元是一个 Operator，由被解释为该论元的名词绑定。对希伯来语实现这一分析得到如下结构（系词的确切性质无关紧要）。如同动词中的词干元音，我假设词干元音起源于 Voice，并受嵌入的 a 中心语条件化。

#exitem("43", [#emph[XaYuZ] 中的形容词性被动（来自 #emph[XaYaZ]）：
#sublist[#subitem("a", [#gloss((([ha-sefer], [#emph[jihie]], [#strong[katuv]], [be-et], [kaxol.]), ([the-book], [will.be.#smallcaps[SMPL]], [written], [in-pen], [blue])), trans: [“这本书将（已经）用蓝墨水写下。”])])#subitem("b", [#treebox[#stree(([TP], [DP#sub[i]​ #linebreak() #emph[ha-sefer]#linebreak() #emph[the book]], ([#h(0.6em) ], [T#sub["[Fut]"] #linebreak() #emph[ji-]], ([#h(0.6em) ], [Voice], ([vP], [v#linebreak() #emph[-hie]], ([aP], [#h(1em) Op#sub[i]​ #h(1em) ], ([aP], [a], ([VoiceP], ([VoiceP], [Voice#linebreak() #emph[a,u]], ([vP], ([v], [√ktv], [v]), [#strike[Op#sub[i]​ ]])), [#emph[p]P#linebreak() #emph[be-et kaxol]#linebreak() #emph[in blue ink]]))))))))]])]])

#exitem("44", [meXuYaZ 中的形容词性被动（来自 #emph[XiY̯eZ]）：
#sublist[#subitem("a", [#gloss((([dani], [#emph[jihie]], [#strong[mesorak].]), ([Danny], [will.be.#smallcaps[SMPL]], [combed.#smallcaps[INTNS.PASS.PRS]])), trans: [“Danny 将（已经）被梳好头。”])])#subitem("b", [#treebox[#stree(([TP], [DP#sub[i]​ #linebreak() #emph[dani]], ([#h(0.6em) ], [T#sub["[Fut]"] #linebreak() #emph[ji-]], ([#h(0.6em) ], [Voice], ([vP], [v#linebreak() #emph[hie]], ([DP#sub[i]​ ], [D], ([NP], [N#linebreak() #strike[#emph[dani]]], ([aP], [a], ([VoiceP], [Voice#linebreak() #emph[me-,o,a]], ([vP], [√#smallcaps[ACTION]], ([vP], ([v], [√srk̯], [v]), [Op#sub[i]​ ])))))))))))]])]])

本节的推导类似于 Doron (2014)，但我因若干理由偏离她的具体实现。第一，如前几章所讨论，Doron 使用的功能中心语是语义原语，驱动语义但不能像句法中心语通常那样直接转化为形态音系，其确切句法职责也不清楚。此外，更具体到形容词性被动，Doron (2014) 使用一个主动 Voice 中心语引入与 EA 相关的中心语 v，后者再引入外部论元。为了产生主动语态动词，她的系统需要一个要求主动 Voice 的较低中心语——即 CAUS——以便 CAUS 引入主动……

#subsubsec("5.2.3.3", [模板])

就希伯来语不同 VoiceP 的组合而言，图景与动词性被动相似，只是表 5.6 的 a 行是可能的。

#tablebox("5.6", [小 a 与 VoiceP 的组合], [
#table(
  columns: 5,
  align: (left, left, left, left, center,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  [], [], [], [], [Attested?],
  [a.], [a], [Voice], [], [#emph[XaYuZ]],
  [b.], [a], [Voice], [√#smallcaps[ACTION]], [#emph[meXuYaZ]],
  [c.], [a], [Voice#text(size: 0.72em, baseline: -0.25em)[−D]], [], [✗],
  [d.], [a], [Voice#text(size: 0.72em, baseline: -0.25em)[−D]], [√#smallcaps[ACTION]], [✗],
  [e.], [a], [Voice#text(size: 0.72em, baseline: -0.25em)[+D]], [], [#emph[muXYaZ]],
  table.hline(stroke: 0.75pt),
)
], size: 9pt)

Voice−D 与形容词性被动不相容。非正式地说，形容词性被动表示事件的结果而不明确命名原因，尽管假定有原因；在这个意义上它们类似于动词性被动。Alexiadou et al. (2014) 和 Bruening (2014) 通过允许 Adj（和 Pass）只选择需要填充指示语的 Voice 来实现这一点。Voice−D 不是这样的 Voice 中心语（尽管 Embick 2004 确实允许他的非主动 Voice 派生英语非宾格形容词性被动）：因为没有对外部论元的期待，就没有形容词性被动。

剩下要看其他 \[D\] 取值（或 √ACTION）与小 a 组合产生什么特殊互动。首先，回想 Doron (2000) 的主张：状态变化词根比非终结事件更适合作为形容词性被动的输入。如前所述，三种模板形式都与静态形容词和形容词性被动兼容。Doron (2014: 170) 表明静态形容词与事件修饰或事件解读不相容。其中一些甚至没有对应的底层动词：

#exitem("45", [#sublist[#subitem("a", [#gloss((([ti’un], [#emph[barur]], [(\*bekfida)]), ([argument], [clear], [#h(1em) carefully])), trans: [“一个清晰的论证”])])#subitem("b", [#gloss((([beged], [#emph[mexoar]], [(\*beriʃul)]), ([garment], [ugly.#smallcaps[INTNS]], [#h(1em) carelessly])), trans: [“一件丑陋的衣服”])])#subitem("c", [#gloss((([pirxax], [#emph[mufra]], [(\*bexipazon)]), ([brat], [deranged.#smallcaps[CAUS]], [#h(1em) hastily])), trans: [“一个疯癫的小鬼”])])]])

虽然三种形容词性被动形式都与外部论元兼容，Doron (2014: 175) 观察到“使役” muXYaZ 中的（结果式）形容词性被动要求被解释一个隐含 Causer，即使它是隐含的且未显性表示。因此，meXuYaZ 中的形容词性被动不蕴含 Causer 的存在 (46a)，而 muXYaZ 中每个形容词性被动都蕴含 (46b)。在一个有说明力的近最小对中，(46a) 中的运动员可能自己训练，但 (46b) 中的运动员必定通过某种有组织的计划训练。

#exitem("46", [#sublist[#subitem("a", [#gloss((([sportaim], [#emph[meuman-im]], [bekfida]), ([athletes], [trained.#smallcaps[INTNS.PASS]-#smallcaps[PL]], [carefully])), trans: [“训练有素的运动员”（meXuYaZ）], note: [（#emph[meXuYaZ]）])])#subitem("b", [#gloss((([sportaim], [#emph[muxʃar-im]], [bekfida]), ([athletes], [prepared.#smallcaps[CAUS.PASS]-#smallcaps[PL]], [carefully])), trans: [“训练有素的运动员”（muXYaZ）], note: [（#emph[muXYaZ]）])])]])

Doron (2014) 把这一差异归因于她认为构成 #emph[heXYiZ] 基础的使役中心语 CAUS 的行为。我使用 Voice+D 的分析也沿同一思路。注意隐含 EA 不在句法上表示；例如它不能创造新的语篇指称。

#exitem("47", [\* #gloss((([nadia], [komanetʃi], [#emph[haj-ta]], [sportait], [#strong[(EA#sub[i]​ )]], [#emph[muxʃer-et]], [bekfida.], [#strong[hu#sub[i]​ ]], [asa], [avoda], [tova], [aval], [safag], [harbe], [bikoret]), ([Nadia], [Com\uaneci], [was.#smallcaps[SMPL]-#smallcaps[F]], [athlete.#smallcaps[F]], [], [prepared.#smallcaps[CAUS.PASS]-#smallcaps[F]], [carefully], [he], [did.#smallcaps[SMPL]], [job], [good], [but], [absorbed.#smallcaps[SMPL]], [much], [criticism])), trans: [（字面义：“Nadia Comăneci 是一位训练有素的运动员。他（=Béla Károlyi）干得不错却受到严厉批评。”）])])

最后我按模板汇集额外观察，主要借鉴 Doron (2000)、Doron (2014) 和 Meltzer-Asscher (2011)。

#subsubsubsec("5.2.3.3.1", [#emph[XaYaZ]（形容词形式 #emph[XaYuZ]）])

#emph[XaYaZ] 没有动词性被动，但静态和结果式形容词都可能。

Doron (2000) 论证在这个模板中只有状态变化词根可以作为形容词的输入。例如，未出现的 \*karu/\*karuj（字面义“读”）不作为静态形容词或形容词性被动存在：

#exitem("48", [#gloss((([ha-mixtav], [#strong[katuv]], [#emph[/]], [\*#strong[karuj].]), ([the-letter], [written], [], [read])), trans: [“信是写好的（\*是读过的）。”])])

对能构成形容词的词根，主要区别在派生 #emph[XaYaZ] 不及物动词的词根与派生及物动词的词根之间。前者导致静态形容词，后者导致形容词性被动（词汇主义解释见 Meltzer-Asscher 2011）。

#exitem("49", [#sublist[#subitem("a", [来自不及物动词的静态形容词：kafu“冻住的” < kafa“冻住”；davuk“粘住的” < davak“粘附”。])#subitem("b", [状态变化词根可以有形容词性被动：ʃavur“破的” < ʃavar“打破”；sagur“关着的” < sagar“关闭”；saruf“烧焦的” < saraf“烧”。])#subitem("c", [无对应 #emph[XaYaZ] 动词的静态形容词：paʃut“简单的”、savux“复杂的”、pazur“散落的”、ʃaluv“交织的”、akum“弯曲的”、tarud“心事重重的”。])]])

(49c) 的底层词根不在 #emph[XaYaZ] 中作动词出现，意味着它们不能与 v 和 Voice 组合。若是这样，它们不能形成形容词性被动所需的底层 VoiceP，只能作为静态形容词的输入。对 (49a) 的词根，其对应 #emph[XaYaZ] 动词是不及物的。这意味着例如 \[Voice \[v √dbk̯\]\] 的解释是非宾格的。若是这样，就不能允准隐含 Agent。

#subsubsubsec("5.2.3.3.2", [#emph[XiY̯eZ]（形容词形式 meXuYaZ）])

这个模板可以作为动词性被动和形容词性被动的输入。Laks & Cohen (2016) 论证（并提供实验证据支持该主张）中间词干元音在动词和形容词中发音可能不同，进一步支持两者的分野（这一分野无论理论框架如何都可编码）。

在形容词中，有两种静态形容词：没有对应动词的 (50a)，以及与形容词性被动同音、如英语 closed 那样既有静态又有结果式解读的 (50b)。

#exitem("50", [#sublist[#subitem("a", [无对应动词：meguʃam“笨拙的”（≮ \*giʃem）、meunax“垂直的”（≮ \*inex）、memuʃma“守纪律的”（≮ \*miʃmea）、metupaʃ“傻的”（≮ \*tipeʃ）。])#subitem("b", [结果式与静态之间有歧义：megune“淫秽的”、mekubal“被接受的”、mefuzar“散乱的”、meluxlax“脏的”、megulgal“卷起的”、mekulkal“失序的”。])]])

(50b) 的底层动词以及任何不属于 (50a) 的动词可以构成形容词性被动。对 (50b) 的形式，静态解读更显著，且常与组合性的形容词性被动解读不同。例如形容词性被动 megune“淫秽的”字面意为“被谴责的”。

#subsubsubsec("5.2.3.3.3", [#emph[heXYiZ]（形容词形式 muXYaZ）])

这个模板可以作为动词性被动和形容词性被动的输入。

静态形容词只可能来自在 #emph[heXYiZ] 中没有对应动词的词根 (51a)。也可能存在与结果式有歧义的形式，其意义不同，如 muʃlam“完美的（静态形容词）”/“被完成的（形容词性被动）”。

#exitem("51", [#sublist[#subitem("a", [无对应动词：muda“意识到的”、muʃlag“下雪的”、mugaz“碳酸的”。])#subitem("b", [结果式与静态之间有歧义：muʃlam“完美的”、mufʃat“抽象的”。])]])

作为创新，动词可能从 (51a) 那样的形容词逆构，或从相关名词派生。例如非标准动词 heʃlig“下雪”在诗人 Bialik 的作品中有 attest，也可在网上找到用法。

形容词性被动对所有在 #emph[heXYiZ] 中有动词的词根可用。如上所讨论，这些构式蕴含一个隐含 EA。

#subsec("5.2.4", [形容词性被动总结])

我现在已经解释了关于在每种模板中何种被动（动词性或形容词性）和何种形容词（静态或结果式）能与何种词根共现的既有概括。表 5.7 的总结结束了本节。

#tablebox("5.7", [不同配置下的小 a 中心语], [
#table(
  columns: 6,
  align: (center, center, left, center, left, left,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  [], [解释], [Heads/structure], [EA?], [Form], [(template)],
  [Adjectives], [stative], [\[√root a#sub["SMPL"]​ \]], [✗], [#emph[XaYuZ]], [(#emph[XaYaZ])],
  [], [], [\[√root a#sub["INTNS"]​ \]], [✗], [#emph[meXuYaZ]], [(#emph[XiY̯eZ])],
  [], [], [\[√root a#sub["CAUS"]​ \]], [✗], [#emph[muXYaZ]], [(#emph[heXYiZ])],
  [Adjectival passives], [resultative], [\[a \[Voice \[√root v\]\]\]], [✓/✗], [#emph[XaYuZ]], [(#emph[XaYaZ])],
  [], [], [\[a \[Voice \[√#smallcaps[ACTION] \[√root v\]\]\]\]], [✓/✗], [#emph[meXuYaZ]], [(#emph[XiY̯eZ])],
  [], [], [\[a \[Voice#text(size: 0.72em, baseline: -0.25em)[+D] \[√root v\]\]\]], [✓], [#emph[muXYaZ]], [(#emph[heXYiZ])],
  table.hline(stroke: 0.75pt),
)
], size: 9pt)

对希伯来语的分析为形容词性被动中的事件层提供了进一步证据。希伯来语也支持同一形态音系形式既可拼出静态也可拼出形容词性被动的说法。

最后值得指出，形容词性被动仍能产，尤其因为被动被刻画为在希伯来语中不再能产，而对像 meturgat“有针对性的”这样的形容词性被动新形式这一主张似乎太强：

#exitem("52", [“不知为何，在与 Google 完全开放多年、我对所有数据和信息完全开放之后，看起来他们唯一知道的关于我的事就是我是一个男人。够了！我厌倦了剃须、汽车、保险和古龙水的广告！……” #gloss((([ex], [ani], [#emph[jaxol]], [ligrom], [le-gugel], [latet], [l-i], [pirsom-ot], [ʃe-beemet], [#strong[meturgat-ot]], [el-aj?!]), ([how], [I], [can.#smallcaps[PTCP.SMPL]], [to.cause], [to-Google], [to.give], [to-me], [ad-#smallcaps[F.PL]], [#smallcaps[COMP]-really], [targeted.#smallcaps[INTNS.PASS.Prs]-#smallcaps[F.PL]], [to-me])), trans: [“我怎样才能让 Google 给我真正针对我的广告？”])])

#sec("5.3", [名词化])

本节讨论希伯来语中的动词派生名词化，又称动名词、动形词、动作名词和 masdar。我要建立的主张类似于第 5.2 节对形容词性被动的主张：名词形式可以通过两种方式产生。一种是使用具有特定形态音系形式的名词化成分对词根进行名词化，这种形式可能与事件性名词化的形式相似或不相似。另一种是对既有动词形式（VoiceP）进行名词化，此时名词化成分是小 n，结果是一个带内部动词结构的名词。

#subsec("5.3.1", [背景])

首先需要回顾一般文献中的一些基本观察和提议。著名地，Grimshaw (1990) 提出存在三种不同名词化 (53)。大量文献讨论这些类别是否真的互斥，以及诊断属于某类的最佳方式是什么（Alexiadou 2001; Alexiadou 2009; Alexiadou 2010; Alexiadou 2017; Borer 2013; Borer 2014）。这个问题本质上与这些类别如何不同的形式提议相关（Chomsky 1970; Marantz 1997; Harley 2009; Bruening 2013; Wood 2019）。

#exitem("53", [#sublist[#subitem("a", [简单名词表现为单语素的。])#subitem("b", [结果名词是有名词化但没有论元结构，其语义确实带有完成事件的蕴含（即使不是蕴含）。它们通常表现为多语素的，并常与 CEN（见下）同音。])#subitem("c", [复杂事件名词化是动词形式的名词化。它们有内部论元结构。])]])

结果名词是否是一个独立类别一直有争论。我不进入该争论，代之以请读者参阅 Ahdout (2019)、Ahdout (in prep) 对希伯来语名词化的深入研究（包括对结果名词的一些引人注目的发现，如它们在不同模板中的可接受度差异）。我改为关注两个最简单的情况：无争议的简单名词和无争议的 CEN，为当前目的把所谓结果名词当作简单名词处理。

像 book 这样的简单名词没有内部结构：“书性”没有论元。

#exitem("54", [敌人的书（\*城市的）（\*不到一天）])

CEN 可以用各种方式诊断，全都收敛于以下结论：名词包含一个动词及其内部论元，以及可能的修饰语。

#exitem("55", [城市的破坏 \*（城市的）（不到一天）])

CEN 的意义总是与底层动词的意义透明相关。

另外两个争论点是被隐含外部论元的地位，以及多语素简单名词的内部结构。关于隐含外部论元，观点正收敛于它作为 pro 在句法中被投射到小 n 的指示语（尽管实现仍有差异；Bruening 2013; Alexiadou et al. 2015）。对于像 nominal-#strong[iz-ation]、exam-#strong[in-ation]，也许甚至 trans-#strong[miss-ion] 这样的名词，某个显性动词化成分似乎嵌入在简单名词中。问题是名词是否确实涉及某种被化解的内部结构，还是这些名词仍直接从词根加某个复杂后缀派生（Alexiadou 2001; Alexiadou 2008; Alexi…）。

#subsec("5.3.2", [描写性概括])

大多数模板有专属名词形式，见表 5.8。例外是 #emph[XaYaZ]，它有多种形式（随词根变化；Borer 2013; Ahdout in prep），以及被动模板 #emph[XuYaZ] 和 #emph[huXYaZ]，它们没有自己的名词化（Kastner & Zu 2017）。

#tablebox("5.8", [希伯来语中的动词派生名词], [
#table(
  columns: 2,
  align: (left, left,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  [动词形式], [派生名词形式],
  [#emph[XiY̯eZ]], [#emph[XiY̯uZ]],
  [#emph[heXYiZ]], [#emph[haXYaZa]],
  [#emph[niXYaZ]], [#emph[hiX̯aYZut]],
  [#emph[hitXaY̯eZ]], [#emph[hitXaY̯Zut]],
  table.hline(stroke: 0.75pt),
)
], size: 9pt)

希伯来语 CEN 行为如预期，在可能论元和副词方面类似英语对应项。

#exitem("56", [#sublist[#subitem("a", [#gloss((([ha-ojev], [#emph[heʃmid]], [et], [ha-ir], [(tox], [jom).]), ([the-enemy], [destroyed.#smallcaps[CAUS]], [#smallcaps[ACC]], [the-city], [within], [day])), trans: [“敌人（在一天内）摧毁了城市。”])])#subitem("b", [#gloss((([#emph[haʃmada-t]], [ha-ojev], [et], [ha-ir], [(tox], [jom)]), ([destruction.#smallcaps[CAUS]-of], [the-enemy], [#smallcaps[ACC]], [the-city], [within], [day])), trans: [“敌人对城市的摧毁（在一天内）”])])]])

#exitem("57", [#sublist[#subitem("a", [#gloss((([ha-mitnadvim], [#emph[ʃikmu]], [et], [ha-jaar], [(be-zrizut).]), ([the-volunteers], [rehabilitated.#smallcaps[INTNS]], [#smallcaps[ACC]], [the-forest], [in-quickness])), trans: [“志愿者们（迅速）修复了森林。”])])#subitem("b", [#gloss((([#emph[ha-ʃikum]], [(ha-zariz)], [ʃel], [ha-jaar], [(al-jedej], [ha-mitnadvim)]), ([the-rehabilitation.#smallcaps[INTNS]], [the-quick], [of], [the-forst], [by], [the-volunteers])), trans: [“森林的（迅速）修复（由志愿者们）”])])]])

#subsec("5.3.3", [希伯来语中的 n 中心语])

简单名词在希伯来语中以各种模式存在。我假设这些模式拼出名词化成分小 n 的各变体；可能有几十种。假设分解为词根和名词化成分，简单名词的示例结构如下：

#exitem("58", [#treebox[a. kelev“狗” #stree(([n], [√klb], [n#sub[XeYeZ]​])) b. telefon“电话” #stree(([n], [√tlfn], [n#sub[XeYeZoW]​]))]])

在希伯来语中如其他语言一样，派生 CEN 只需在既有 VoiceP 结构之上添加小 n（Hazout 1995; Engelhardt 2000）。由于我的主要兴趣在形态以及它如何反映句法和语义，我不讨论论元在哪里生成的问题（如同在 vP 内作完整 DP，或作为运算符基础生成而完整 DP 附加到名词上，如形容词性被动的内部论元那样）。#footnote[对某些构式名词化成分 n 可能附着得更高，如 \[n TP\]（Alexiadou 2017）。我这里不探讨那样更大的结构；关于该问题的近期综述与综合见 Wood (2020)，关于希伯来语整个小句的名词化见 Kastner (2015)，以及 Kastner & Zu…]

#exitem("59", [#treebox[haʃmada“摧毁” #stree(([n], [n#linebreak() #emph[-a]], ([#h(0.6em) ], [Voice#text(size: 0.72em, baseline: -0.25em)[+D]#linebreak() #emph[ha-,a]], ([#h(0.6em) ], ([v], [√ʃmd], [v]), [DP]))))]])

似乎合理假设名词化成分拼出为（阴性单数）-a，同时条件化 Voice+D 上元音的异形，但我在此不展开详细形态音系分析。关于动词所说的大部分也应移用于名词。

众所周知，有些形式在简单解读与 CEN 解读之间有歧义；英语 transmission 和 examination 是著名例子，希伯来语 kibuts 既可指“聚集”（CEN）也可指 kibbutz（简单名词）。我在此勾勒的分析最终是说，在希伯来语中该形式在动词 kibets“聚集”的 CEN (60a) 与直接从词根派生的名词 (60b) 之间有歧义。

#exitem("60", [#sublist[#subitem("a", [#treebox[“以色列国将向犹太移民开放，并接纳流散者的回归。”（《以色列独立宣言》） #stree(([n], [n], ([VoiceP], [Voice], ([#h(0.6em) ], [√#smallcaps[ACTION]], ([vP], ([v], [√k̯bts], [v]), [DP])))))]])#subitem("b", [“据他作证，在 60 年代初，在他于美国开始政治生涯之前，……” #gloss((([#emph[ʃaha]], [sanderz], [kama], [xodaʃim], [be-israel], [ve-#emph[hitnadev]], [be-#strong[kibuts]]), ([stayed.#smallcaps[SMPL]], [Sanders], [a.few], [months], [in-Israel], [and-volunteered.#smallcaps[INTNS.MID]], [in-kibbutz])), trans: [“……Sanders 在以色列待了几个月，在一个基布兹做志愿者。”（链接 2016 年 4 月检索）n \[√k̯bts\] \[n#sub[INTNS]​\]])])]])

这一观点与 Arad (2003) 提出的闪米特语形态句法路径中的词根论证相符，她表明名词可以从词根或既有名词派生。在三价提议语境中，动词模板是特殊的：动词领域中的每个功能中心语都有确定性拼出，只有语境异形修正。相反，名词和形容词可以用一系列名词模式派生，也许因为其论元结构没有什么需要标示。数据似乎支持这一点：主动动词模板有五个，而名词模式有几十个（尤其如果我们希望假设像 entsiklopedja“百科全书”这样的借词实例化某个模式）。

另一个考虑指向这一结论（Kastner 2019）：如果没有底层动词，简单名词甚至可能没有任何对应的动作名词。名词 kibuʃ“占领”不是从 #emph[XiY̯eZ] 中的底层动词派生，这意味着形态音系名词模式 INTNS 必须独立于形态相似的动词而存在。

#exitem("61", [#sublist[#subitem("a", [#gloss((([daj], [la-#emph[kibuʃ]!]), ([enough], [to.the-occupation])), trans: [“打倒占领！”])])#subitem("b", [\* kibeʃ])]])

不过希伯来语数据确实表明 CEN 包含 Voice 层，因为 Voice 层形态是显性的。这一点与既有关于 CEN 中嵌入 Voice 的分析一致，其中许多对 Voice 在 Voice 为隐性语言中是否嵌入 n 之下持不可知论（Alexiadou 2017; Wood 2019）。

注意到模板间很少有差异，涉及 #emph[XaYaZ] 内部变异（Borer 2013）以及 #emph[niXYaZ] 中一个空缺（Siloni & Preminger 2009; Ahdout & Kastner 2019）；同样，关于提出的一些区分见 Ahdout (2019)、Ahdout (in prep)。对名词系统的进一步讨论超出本书范围，但可参见 Faust & Hever (2010) 和 Laks (2015)。Borer (2013: 534fn13, 555) 勾勒了一种理论，其中模板特异的的名词化成分合并在模板性动词化成分之上。这些名词形式的意义与底层动词相似，但不必相同。在该系统中，从动词派生的名词仍可与动词意义不同；三价系统坚持更严格的局部性观……

#sec("5.4", [结论])

本章分析了前几章呈现的既有结构被嵌入文献中提出的被动、形容词和名词中心语之下的案例。架构上的底线是 VoiceP 可以作为进一步派生的输入。如果 Pass、小 a 或小 n 合并在它之上，结果完全可以预测：被动词、形容词性被动或 CEN。形容词和名词化迫使我们使理论稍弱，因为存在看起来像既有模板的独立形容词化成分和名词化成分。例如，我们已看到名词化成分 n#sub[INTNS]​ 的证据，其输出与名词化既有动词相同 \[n XiY̯e…

这似乎是一个受欢迎的结果，因为我们不会期待希伯来语在架构上与其他语言有根本不同。一旦基本动词构建起来，不同功能中心语可以以可预测结果合并，而且这些派生过程在希伯来语和其他语言中看起来基本相同，这一事实是支持一般路径的有力论据。关于名词系统的相关探索见 Ahdout (in prep)。

在结束之前，最后应就名词派生动词说一句，即从底层名词派生的动词。在这些情况下，动词似乎从另一个词而不是词根派生（Bat-El 1994; Ussishkin 1999; Ussishkin 2005; Arad 2003）。在希伯来语中，这一现象明显表现为动词携带在动词化之前附着在“基础”名词上的词缀材料，如 (62)。粗体词缀可以说只附着于名词，除非动词本身是名词派生的，否则它们在相应动词中的出现无法解释。

#exitem("62", [名词派生动词包含名词词缀：
#sublist[#subitem("a", [kamts#strong[-an]“吝啬的人” → hitkamtse#strong[n]“吝啬”])#subitem("b", [kits#strong[-on-i]“极端” → hektsi#strong[n]“使走向极端”])#subitem("c", [#strong[ta-xzuk-a]“维护” → #strong[tixzek]“维护”])#subitem("d", [#strong[mi-spar]“数字” → #strong[misper]“列举”])]])

正如 Arad (2003) 指出的，这些名词派生动词具有组合语义，因为与底层名词相比它们有可预测的意义。Kastner & Tucker (submitted) 指出 Arad 如何注意到这些事实表明非黏着形态存在一个基于循环拼出的派生“不归点”。#footnote[Omer Preminger（p.c.）指出 izker“纪念、提及”与 azkara“纪念仪式”这对词，其中名词似乎有底层动词没有的意义。撇开纪念仪式是否算纪念的问题，这个案例特别有趣是因为动词是四辅音的（Schwarzwald 2016）。会不会是四辅音词根 √’zkr 被创新……]

大量工作认为名词派生动词对当前这类以词根为中心的闪米特语形态观构成问题。Bat-El (1994)、Bat-El (2003)、Bat-El (2017) 为这些动词建议名词派生，这在只能从词根派生动词的理论中不可能。论点是希伯来语中某些构词过程需要以允许类似词的输入进入后续构词的方式来分析，因此所有构词都基于词（或词干）而非词根。但这观点有两个问题。第一，没有基于词的分析表明基于词根的分析在允许基于词派生时无法捕捉相同模式，而基于词根的分析……

有了这个结论——希伯来语毕竟与其他语言没有那么大差别——我们转向本书第二部分：一般的跨语言考虑。
