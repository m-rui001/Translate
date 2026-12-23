#import "../template.typ": *

#chaptertitle(6, [句法及物性与语义及物性])

#sec("6.1", [引言])

本书第一部分发展了一种 Voice 理论，它承认三个可能取值：Voice+D、Voice−D 和未指定 Voice。我们已经看到 Voice 的句法特征以本身富有启发的方式与语义解释相关联：Voice+D 引入一个题元外部论元，尽管这一要求可以在去形容词和去动词的起始动词中被取消，表明语义仍对句法结构敏感（第 4 章）；Voice−D 不引入句法外部论元，但可以触发对 Agent 的存在封闭，而 p−D 确实引入图形角色，表明题元解释对扩展的动词投射敏感（第 3 章）；而 Voice 的位置……

三价理论假设每个动词投射都包含 Voice。本章我想强调这一理论与与它最密切相关的理论——为简单起见我称之为分层路径（Schäfer 2008; Alexiadou et al. 2015）——之间的一些差异。第 6.2 节讨论分层背后的两个基本前提，第 6.3 节展示它们如何在当前理论中体现以及有何不同。差异将如下：凡能用分层表达的东西都能在当前路径中表达，但使役交替超出分层的范围，需要三价系统。此外，若干必要规定在三价理论中可以说更少规定性。

#sec("6.2", [分层])

近期许多基于句法的论元结构理论采纳两个核心假设，最突出地在 Schäfer (2008) 及其同事（Alexiadou et al. 2006; Alexiadou et al. 2015）的工作中得到辩护：使役与反使役交替项共享核心（第 6.2.1 节回顾），以及句法及物性与语义及物性的分离（第 6.2.2 节回顾）。

#subsec("6.2.1", [使役核心])

这一成分对当前路径至关重要，已在第 1.3.1.2 节回顾。主要部分在此总结。

在像 (1) 这样的论元结构交替中，认为及物变体从不及物变体派生并不准确，认为不及物变体从及物变体派生也不准确。

#exitem("1", [#sublist[#subitem("a", [Mary 打破了花瓶。])#subitem("b", [花瓶破了。])]])

Alexiadou et al. (2015) 提出两种变体共享同一基础：一个核心 vP (2a)，包含动词（已动词化词根）和内部论元。两种变体的区别在于及物变体 (2b) 随后由额外功能材料即 Voice 添加外部论元。

#exitem("2", [#treebox[#stree(([vP], [#emph[broke]], [#emph[the glass]])) #stree(([VoiceP], [#emph[Mary]], ([#h(0.6em) ], [Voice], ([vP], [#emph[broke]], [#emph[the glass]]))))]])

因此不存在被各语言形态标记出来的单一派生方向：有些语言标记及物变体，另一些标记不及物变体，有时同一语言中两种变体都有标记（如我们在希伯来语中已看到的）。

除形态学理由外，Alexiadou et al. (2015) 还提供一系列论证，表明 vP 的核心使役成分即使在反使役变体中也存在，如 (3) 中的反使役例子却有致因 PP。

#exitem("3", [#sublist[#subitem("a", [花枯萎了 {因为高温 / 因为园丁}。])#subitem("b", [窗户裂了 {因为压力 / 因为工人}。])]])

因此使役成分与外部论元分离，后者在额外结构层中引入。Voice 是使这一层成为可能的功能中心语，既在句法中允准 Spec,VoiceP，又在语义上打开谓词 Agent。这足以解释英语交替。

#subsec("6.2.2", [Voice 的及物性])

分层的第二信条来自其他语言的交替。像 (4) 中有标记反使役的存在提出了一个问题：它们的形态在句法中追踪什么？

#exitem("4", [#gloss((([Die], [Tür], [hat], [#emph[sich]], [geöffnet.]), ([the], [door], [has], [#smallcaps[SICH]], [opened])), trans: [“门开了。”（德语）])])

Alexiadou et al. (2015) 提出一个系统，其中 Voice 在句法和语义上都可以是及物的。在句法中，Voice 可能与指示语相关联，也可能不；在语义中，它可能引入题元 Agent 角色，也可能不。这一概念创新通过使用句法特征 \[D\]（Voice 上的一个 EPP 特征）实现。#footnote[与三价系统不同——在其中 \[D\] 是只需被核查的特征，或直观上某种过滤器——分层中的 \[D\] 特征是 Voice 固有的且是结构构建性的，是唯一能允准/投射指示语位置的东西；见第 6.5 节。]

重要后果是有五种可能配置。四种使用 Voice 派生，取决于它在句法上是否活跃以及语义上是否题元；第五种是完全没有 Voice，如对无标记反使役所建议。有了这一基本设置，分层能够处理诸如虚词不涉及题元角色的情况以及反使役变体在形态上有标记的情况，如下文所见。合起来，分层的两个主要成分提供了实质经验覆盖和理论洞见。

让我们看细节。假设 Voice 可能有也可能没有 \[D\] 特征，可能引入也可能不引入 Agent，Alexiadou et al. (2015: 109) 的四格类型学就出现在表 6.1 中。

#tablebox("6.1", [分层路径的类型学], [
#table(
  columns: 5,
  align: (center, left, left, left, left,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  [], table.cell(colspan: 2)[句法 D], table.cell(colspan: 2)[句法 ∅],
  [语义], [a.], [Thematic active], [b.], [Thematic non-active],
  [λx], [], [#stree(([VoiceP], [DP], ([VoiceP], [Voice{λx, D}], [vP])), size: 7.4pt, grow: 1.45, spread: 0.58)], [], [#stree(([VoiceP], [Voice{λx, ∅}#linebreak() #smallcaps[NACT]], [vP]), size: 7.4pt, grow: 1.45, spread: 0.58)],
  [], [], [], [], [],
  [Semantics], [c.], [Expletive active], [d.], [Expletive non-active],
  [∅], [], [#stree(([VoiceP], [DP#linebreak() #smallcaps[SE]], ([VoiceP], [Voice{∅, D}], [vP])), size: 7.4pt, grow: 1.45, spread: 0.58)], [], [#stree(([VoiceP], [Voice{∅, ∅}#linebreak() #smallcaps[NACT]], [vP]), size: 7.4pt, grow: 1.45, spread: 0.58)],
  table.hline(stroke: 0.75pt),
)
], size: 9pt)

这一类型学可以通过纳入无 Voice 的无标记反使役 vP 来扩展，得到表 6.2 的完整表格。

#tablebox("6.2", [分层下 Voice 的类型学], [
#table(
  columns: 7,
  align: (center, left, left, left, left, left, left,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  [], table.cell(colspan: 2)[Syntax D], table.cell(colspan: 2)[vP], table.cell(colspan: 2)[Syntax ∅],
  [Semantics], [a.], [], [b.], [], [c.], [],
  [λx], [], [#stree(([VoiceP], [DP], ([#h(0.6em) ], [Voice{λx, D}], [vP])), size: 7.4pt, grow: 1.45, spread: 0.58)], [], [—], [], [#stree(([VoiceP], [Voice{λx, ∅}#linebreak() #smallcaps[NACT]], [vP]), size: 7.4pt, grow: 1.45, spread: 0.58)],
  [Semantics], [d.], [], [e.], [], [f.], [],
  [∅], [], [#stree(([VoiceP], [DP#linebreak() #smallcaps[SE]], ([VoiceP], [Voice{∅, D}], [vP])), size: 7.4pt, grow: 1.45, spread: 0.58)], [], [#stree([vP], size: 7.4pt, grow: 1.45, spread: 0.58)], [], [#stree(([VoiceP], [Voice{∅, ∅}#linebreak() #smallcaps[NACT]], [vP]), size: 7.4pt, grow: 1.45, spread: 0.58)],
  table.hline(stroke: 0.75pt),
)
], size: 8.3pt)

我逐一考察表 6.2 的单元格。a 格的结构是直接的及物推导，至少自 Kratzer (1996) 和 Pylkkänen (2008) 以来如此。Voice 上的 \[D\] 特征允准其指示语中的 DP，Agent 角色在语义中引入（这里简记为 λx）。

表 6.2 的 f 格结构派生有标记反使役，类似于第 3.3 节的 #emph[niXYaZ]。没有 \[D\] 特征，因此不能在 Spec,Voice 中合并 DP。缺少指示语被拼出为非主动形态，简称 NACT，通过我们将在 (6) 中回到的规则。语义中不引入 Agent。结果是有标记反使役（非宾格）构式。无标记反使役在 e 格中通过完全不合并任何 Voice 中心语派生。由于结构中不存在 Voice 中心语，也没有施事语义，因此 b 格未定义。

特别有趣的是我们在句法特征取值与语义规定之间发现“错配”的情况，即 c–d 格。从 d 格开始，我们有这样一种情形：不引入施事语义，但 Voice 仍要求一个指示语。分层分析提出这就是罗曼语（法语、西班牙语）的虚化 SE 和德语 sich 的情形，它们出现在有标记反使役中但对语义毫无贡献。Wood (2014)、Wood (2015) 对冰岛语以及 Myler (2016) 对英语和克丘亚语的各种现象提出了类似分析。

最后，c 格配置也可能。这里 Voice 没有 \[D\] 特征且不投射指示语，但它确实引入题元角色。Alexiadou et al. (2015) 提出这是对希腊语被动词的正确分析，它们在形态上与反使役相同；该分析捕捉了 c 格和 f 格形态相同这一事实，因为两种情况下都不投射指示语。开放谓词想必必须在推导后期由存在封闭关闭。值得记住的是，无论与题元非主动 Voice 如何组合，每个词根仍必须说明 NACT 变体将是反使役、被动还是两者兼容。

#sec("6.3", [比较])

三价理论与分层在两个具体方面不同。第一，分层假设无标记非主动构式不投射 Voice 层。我假设 VoiceP 总是被投射，但其指示语可能不被填充。我们已在 #emph[XaYaZ] 中主动与非主动动词的差异（第 2 章）以及 Voice−D 与 Voice+D 的差异（第 3–4 章）中看到这一点。第 6.3.1 节简要突出这一差异的形态反映。第二个差异更实质，建立在第一个之上：\[D\] 特征有三个可能取值，与语义解释密切相关（第 6.3.2 节）。

#subsec("6.3.1", [非主动层])

有标记反使役在交替的反使役成员上显示一致的形态标记。(5) 中的拉丁语例子改编自 Kastner & Zu (2017) 引用的资料：

#exitem("5", [拉丁语（Kastner & Zu 2017: 662） #gloss((([vulnus], [#emph[claudi-t-ur].]), ([wound.#smallcaps[NOM]], [close-#smallcaps[3SG]-#smallcaps[NACT]])), trans: [“伤口愈合了。”])])

为解释有标记反使役中非主动形态的出现，分层遵循 Embick (2004) 提出了 (6) 中的词汇项：

#exitem("6", [Voice ↔ NACT / — 无指示语])

表 6.2 的 c 格和 f 格两种情况都可以用 (6) 中的规则解释，如果我们假设 Voice−D 实际上就是那些结构中的 Voice 中心语。允许 (6) 的词汇插入理论必须能够指涉诸如“缺少指示语”这样的句法语境。这并非不可能，但多少使理论复杂化。

我提出了不同主张：如 NACT 和 #emph[niXYaZ] 这样的非主动形态是 Voice−D 的拼出。换言之，被拼出为非主动形态的是 Voice 的风味，而不是没有指示语时的 Voice。回想这一偏好的理由：希伯来语中的未指定 Voice 无论有没有指示语都拼出为 #emph[XaYaZ]。因此 (7) 中的拼出规则跨语言更一致。

#exitem("7", [Voice−D ↔ NACT（总是无指示语）])

撇开这一技术差异，下面我讨论理论之间更实质的差异。

#subsec("6.3.2", [及物性的三值性])

两个系统最终看起来如表 6.3 和 6.4 所示。

#tablebox("6.3", [分层下 Voice 的类型学], [
#table(
  columns: 7,
  align: (center, left, left, left, left, left, left,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  [], table.cell(colspan: 2)[句法 D], table.cell(colspan: 2)[vP], table.cell(colspan: 2)[句法 ∅],
  [语义], [a.], [], [b.], [], [c.], [],
  [λx], [], [#stree(([VoiceP], [DP], ([#h(0.6em) ], [Voice{λx, D}], [vP])), size: 7.4pt, grow: 1.45, spread: 0.58)], [], [—], [], [#stree(([VoiceP], [Voice{λx, ∅}#linebreak() #smallcaps[NACT]], [vP]), size: 7.4pt, grow: 1.45, spread: 0.58)],
  [语义], [d.], [], [e.], [], [f.], [],
  [∅], [], [#stree(([VoiceP], [DP#linebreak() #smallcaps[SE]], ([VoiceP], [Voice{∅, D}], [vP])), size: 7.4pt, grow: 1.45, spread: 0.58)], [], [#stree([vP], size: 7.4pt, grow: 1.45, spread: 0.58)], [], [#stree(([VoiceP], [Voice{∅, ∅}#linebreak() #smallcaps[NACT]], [vP]), size: 7.4pt, grow: 1.45, spread: 0.58)],
  table.hline(stroke: 0.75pt),
)
], size: 8.3pt)

#tablebox("6.4", [三价类型学], [
#table(
  columns: 7,
  align: (center, left, left, left, left, left, left,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  [], table.cell(colspan: 2)[Voice+D], table.cell(colspan: 2)[Voice], table.cell(colspan: 2)[Voice−D],
  [语义], [a.], [], [b.], [], [c.], [],
  [λx], [], [#stree(([VoiceP], [DP], ([#h(0.6em) ], [Voice#text(size: 0.72em, baseline: -0.25em)[+D]], [vP])), size: 7.4pt, grow: 1.45, spread: 0.58)], [], [#stree(([VoiceP], [DP], ([#h(0.6em) ], [Voice], [vP])), size: 7.4pt, grow: 1.45, spread: 0.58)], [], [（图形反身）],
  [语义], [d.], [], [e.], [], [f.], [],
  [∅/∃x], [], [（Voice+D 起始）], [], [#stree(([VoiceP], [(#smallcaps[SE])], ([#h(0.6em) ], [Voice], [vP])), size: 7.4pt, grow: 1.45, spread: 0.58)], [], [#stree(([VoiceP], [Voice#text(size: 0.72em, baseline: -0.25em)[−D]], [vP]), size: 7.4pt, grow: 1.45, spread: 0.58)],
  table.hline(stroke: 0.75pt),
)
], size: 8.3pt)

分层中单元格的语义是确定性的（除存在封闭外），而三价理论依赖 Voice 中心语的语境异义。#footnote[分层也可以用异义形式化，如 Schäfer (2017)。] 其语义大体如 (8)，总结前几章所见：

#exitem("8", [语义（略去 Agent ≠ Causer）：
#sublist[#subitem("a", [⟦Voice+D⟧ = λxλe.Agent(x,e)])#subitem("b", [⟦Voice⟧ = $cases("λxλe.Agent(x,e)" & "/ — {√eat, …} ", "λe.e" & "/ — {√fall, …} ") $])#subitem("c", [⟦Voice−D⟧ = $cases("λe∃x.Agent(x,e)" & "/ — {√write, …} ", "λe.e" & )$])]])

关于当前路径有多强大有两点可说：第一，它具有分层模式所需的全部经验覆盖。为维持分层应用于英语、德语和希腊语的覆盖几乎不需多说什么。例如，日耳曼语和罗曼语的虚词构式只需把虚词加到 Spec,VoiceP，如表 6.4 的 e 格。

第二，这种力量实际上来自一个与分层同样受约束（如果不是更受约束）的系统。在分层中所有特征可以自由组合，而在三价理论中语义解释追踪功能中心语上的句法特征：除例外情况外，主动中心语 Voice+D 有施事解读，非主动中心语 Voice−D 要么有非主动解读要么有被动解读。因此 Voice+D 没有直接的非主动异义项，Voice−D 是唯一有被动异义项的中心语。至少在这个意义上，这些中心语的解释是自然的。

我认为这一关联是受欢迎的结果，尽管我不会试图推导句法如何以这种方式馈送语义。不过考虑到这一点，人们仍可能想知道表 6.4 的 c 格和 e 格是否可能。事实上我们已经看到这些配置可能，但只在额外句法约束起作用时。

第 3.4 节分析 #emph[niXYaZ] 中的图形反身。那是一种 \[−D\] 中心语引入外部论元的情形，具体是 p−D 的图形角色。如第 3.5 节所述，p−D 和 Voice−D 可视为彼此的语境变体以及广义中心语 i\* 的语境变体；我在第 7 章回到这一点。不过，为什么 p−D 能引入题元角色？一个答案可见于 Wood (2015) 的工作。他提出一个中心语的异义敏感性取决于它在动词扩展投射中的位置。隐喻地说，由于 p−D“知道”它不是 VoiceP 中最后一个中心语，它可以引入图形角色并知道该角色可以在后来被饱和。重要的是，这不是前瞻：这一……

第二种情况是表 6.4 的 d 格：一个带使役标记的动词结果是起始的。如第 4.3 节所见，这并非假设。起始确实存在于 #emph[heXYiZ] 中，但只在特定句法配置中（当动词是去形容词或去名词时）。第 4 章 (18) 的异义规则明确说明了这一点。#footnote[一个跨语言对应可能是日语的逆境使役（Pylkkänen 2008; Wood & Marantz 2017），其中 Voice 中心语本身可能是 Voice+D（见第 7.2.1 节）但没有自己的施事语义，而是承接从树低位传上来的领有者角色。]

作为回到希伯来语之前的最后比较点，重要的是考虑分层如何允许语言在要组合的特征之间挑挑拣拣。例如，希腊语被动按表 6.3 派生，其中存在封闭作用于开放的 Agent 角色。Schäfer (2017) 后来采纳类似这里的立场，∃x 是 Voice 中心语的另一个可能语义值，从而消除对 λx 存在封闭的需要。

无论哪种方式，既然存在封闭可以像希腊语那样在某个层面适用，就产生一个问题：为什么在有显性 DP 出现的情况下它不适用？具体而言，没有什么阻止像德语 sich 这样的虚词成为表 6.3 的 a 格中的 DP。虚词没有语义角色可饱和，但 Agent 仍被蕴含。结果应当是一个带虚词的构式，其解读不是反使役而是被动。然而这在德语中不可能：

#exitem("9", [#gloss((([Die], [Tür], [hat], [sich], [(\*absichtlich)], [geöffnet,], [(\*um], [das], [Zimmer], [zu], [lüften).]), ([the], [door], [has], [#smallcaps[SICH]], [#h(1em) on.purpose], [opened], [#h(1em) in.order], [the], [room], [to], [air.out])), trans: [（字面义：“门故意开了和/或为了给房间通风。”）])])

在这方面相关的是，希腊语和德语可能利用类型学的不同单元格。具体而言，可以论证德语没有 ∃x Voice 中心语（德语中被动化在 VoiceP 之上适用；参第 5.1 节）。Schäfer (2017) 深入讨论了类似的被动化案例，得出结论 ∃x 是 Voice 中心语必要的语义可能性（如上文已提到），并提供分析解释为什么法语和其他语言确实允许像 (9) 那样的被动，尽管没有 by-短语。

那么问题在于，例如法语可能有 Voice{∃x, D} 来表达这些被动，但没有 Voice{∃x, ∅}；从普遍特征库中选择特征显得任意。分层在转向使役标记时也出现类似问题：我们本应期待有使役标记的语言可以把它与虚词组合。这似乎不对，尽管我还没有做足够的跨语言工作来决定性地作此断言。

在三价理论中这些问题不出现，因为题元/虚化 Voice 的二分被放弃，语言只挑选特征子集在各格中实例化的想法也被放弃。相反，Voice 以同时受词根和特征 \[D\] 约束的方式异义。

#sec("6.4", [用分层分析希伯来语])

这里要处理的最后一个问题是三价理论是否是必要的发展。我们能否调整分层来解释本书分析的模式？

回想希伯来语有三元形态标记，而且关键的是 #emph[XaYaZ] 中的动词可能是非宾格或及物的（第 2 章）；见表 6.5。

#tablebox("6.5", [本书提议的模板基本分析], [
#table(
  columns: 6,
  align: (left, left, left, left, left, left,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  table.cell(colspan: 2)[Voice+D], table.cell(colspan: 2)[Voice], table.cell(colspan: 2)[Voice−D],
  table.cell(colspan: 2)[#emph[heXYiZ]], table.cell(colspan: 2)[#emph[XaYaZ]], table.cell(colspan: 2)[#emph[niXYaZ]],
  [#emph[heexil]], [“喂”], [#emph[axal]], [“吃”], [#emph[neexal]], [“被吃”],
  [#emph[hextiv]], [“口述”], [#emph[katav]], [“写下”], [#emph[nixtav]], [“被写下”],
  [#emph[hepil]], [“掉落”], [#emph[nafal]], [“落下”], table.cell(colspan: 2)[—],
  table.hline(stroke: 0.75pt),
)
], size: 9pt)

试图用分层的机制分析希伯来语将要求我们把 #emph[XaYaZ] 当作 v 的拼出，而非像第 2 章那样当作 Voice。于是主动与非主动 Voice 的区分将派生出 #emph[XaYaZ] 中主动动词与 #emph[niXYaZ] 中动词的区分。为派生 #emph[heXYiZ] 中的主动动词，需要额外功能结构（因为分层下只有两个 Voice 中心语：常规/及物和非主动）。这一分析希伯来语的替代路径总结于表 6.6。

#tablebox("6.6", [分层式希伯来语分析（将被拒绝）], [
#table(
  columns: 5,
  align: (left, center, center, center, center,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  [], [unmarked anticausative], [unmarked transitive], [marked anticausative], [marked transitive],
  [Derivation], [#stree([vP], size: 7.4pt, grow: 1.45, spread: 0.58)], [#stree(([VoiceP], [DP], ([#h(0.6em) ], [Voice], [vP])), size: 7.4pt, grow: 1.45, spread: 0.58)], [#stree(([VoiceP], [Voice{∅, ∅}], [vP]), size: 7.4pt, grow: 1.45, spread: 0.58)], [#stree(([#smallcaps[CAUS]P], [#smallcaps[CAUS]], ([#h(0.6em) ], [DP], ([#h(0.6em) ], [Voice], [vP]))), size: 7.4pt, grow: 1.45, spread: 0.58)],
  [Spell-out], [#emph[XaYaZ]], [#emph[XaYaZ]], [#emph[niXYaZ]], [#emph[heXYiZ]],
  table.hline(stroke: 0.75pt),
)
], size: 9pt)

我可以识别这一路径的若干问题。第一，不能把 #emph[XaYaZ] 当作类似英语或希腊语的无标记交替，因为 #emph[XaYaZ] 没有零交替。如果 kafa“冻住”是不带 Voice 派生的非宾格动词，添加 Voice 应当直接给我们发音相同的及物“冻住”，但事实相反。诚然各种约束决定零派生在给定语言中是否可能，但引人注目的是希伯来语中这种交替不可能（撇开第 4.4.3 节的讨论）。这一版分层预测零交替应当相当普遍。注意这一点对维持当前观点至关重要。

第二，没有令人信服的论证为 #emph[heXYiZ] 设定额外结构（“词汇”使役，第 4.4.1 节）。这个模板似乎与其他任何模板一样融入形态系统，意味着 Voice+D 与其他中心语一样融入系统。在 Kastner (2019) 中我解释了当前系统如何正确派生若干异形互动。Voice+D 在异形局部性等约束方面的行为与 Voice−D 和 Voice 定性相同。为 #emph[heXYiZ] 添加结构将失去许多关于词根与功能结构相互作用的形态音系概括。

第三，不清楚额外中心语的相关功能会是什么。作为一个独特的使役中心语，它会是一种奇怪的使役化成分，因为它不一定添加任何论元；它会接管一个及物结构并把它变成另一个及物结构。如第 4.4 节所讨论，#emph[heXYiZ] 中的及物动词是词汇使役，不是分析性使役。

第四，名词化明显包含底层动词模板的形态（第 5.3 节）。但那样为什么动词派生名词要从 Voice 派生，而它们都可以从 v 派生呢？

我们也可以设想一种混合观点，其中我称为 Voice−D 的不是对 Spec,Voice 的句法要求而是语义要求：Voice−D 只是仅有非主动异义项，但本身并不禁止指示语中的 DP。这将意味着例如在第 3.7.1.2 节的反身推导中，Theme 提升到 Spec,Voice−D 而不是 Spec,TP。这样的观点也为内部论元经由 Spec,VoiceP 提升的推导打开大门，如已有人为某些作格语言提出（Deal 2019）。这种系统的问题在概念上：Voice−D 现在没有句法特征区别于未指定 Voice。鉴于未指定 Voice 有非主动异义项，不清楚这个语义……

最后一种替代方案将维持分层的基本内容，同时强调特征削减过程。下一节讨论这一可能。

#sec("6.5", [一种带特征削减的替代方案])

如已提到的，在三价系统中 \[D\] 充当需被核查的特征或某种“过滤器”，而非结构构建特征。分层传统的工作——最明确的是 Schäfer (2008) 和 Wood (2015)——区分带 {D}（必投射指示语）的 Voice 与带空 {}（不投射）的 Voice。近期与 Jim Wood（p.c. 2019 年 9–11 月）的讨论有助于厘清这一特定的 \[D\] 与合并观如何在希伯来语数据面前维持。我首先在第 6.5.1 节呈现这一替代方案，然后在第 6.5.2 节列出我拒绝它的理由。

由于许多讨论涉及三元组，让我们回顾经验图景。最复杂的情况是给定词根出现在 #emph[XaYaZ]、#emph[niXYaZ] 和 #emph[heXYiZ] 三个模板中。我认为这些在结构上最简单，因为它们不涉及 √ACTION 或 Pass。据我所知，没有关于希伯来语所有此类三元组的整理列表。搜索 Ehrenfeld (2012) 的数据库，我在总共 1,875 个词根中发现 147 个在三个模板中都实例化的词根。并非所有都构成清楚的三元组，因此我手工寻找好例子。表 6.7（原书第 6.7 页）列出我找到的十个最清楚案例，其中三个形式之间都保持语义关系且至少两个……

#tablebox("6.7", [希伯来语中的派生三元组], [
#table(
  columns: 8,
  align: (left, left, left, left, left, left, left, left,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  [], [词根], table.cell(colspan: 2)[#emph[XaYaZ]], table.cell(colspan: 2)[#emph[niXYaZ]], table.cell(colspan: 2)[#emph[heXYiZ]],
  [a.], [√axl], [axal], [‘ate’], [neexal], [‘was eaten’], [heexil], [‘fed’],
  [b.], [√xʃb], [xaʃav], [‘thought’], [nexʃav], [‘was considered’], [hexʃiv], [‘considered’],
  [c.], [√jd’], [jada], [‘knew’], [noda], [‘was known’], [hodia], [‘announced’],
  [d.], [√ktb], [katav], [‘wrote’], [nixtav], [‘was written’], [hextiv], [‘dictated’],
  [e.], [√mtsa], [matsa], [‘found’], [nimtsa], [‘was found’], [hemtsi], [‘invented’],
  [f.], [√sgr], [sagar], [‘closed’], [nisgar], [‘was closed’], [hesgir], [‘extradited’],
  [g.], [√ark], [arax], [‘edited’], [neerax], [‘was edited’], [heerix], [‘estimated’],
  [h.], [√pnj], [pana], [‘faced’], [nifna], [‘turned towards’], [hefna], [‘directed to’],
  [i.], [√krj], [kara], [‘read’], [nikra], [‘was read’], [hekri], [‘read out’],
  [j.], [√raj], [raa], [‘saw’], [nira], [‘was seen’], [hera], [‘showed’],
  table.hline(stroke: 0.75pt),
)
], size: 8.3pt)

#subsec("6.5.1", [一种带特征削减的希伯来语分层理论])

#subsubsec("6.5.1.1", [基础])

这一替代方案试图维持 \[D\] 的结构构建观，即没有未指定 Voice，只有投射指示语的 Voice{D} 和不投射的 Voice{}。\[D\] 特征像其他特征一样可以经历特征削减。

最基本的拼出规则（将立即修订）在 (10)。及物 Voice 中心语拼出为“使役”模板 #emph[heXYiZ]，非主动 Voice 中心语拼出为非主动模板（#emph[niXYaZ]）。

#exitem("10", [初始词汇项（将修订）
#sublist[#subitem("a", [Voice{D} ↔ #emph[heXYiZ]])#subitem("b", [Voice{} ↔ #emph[niXYaZ]])]])

我们也知道某些词根就是需要出现在特定模板中。特别是，一些施事性动词不出现在 #emph[heXYiZ] 而出现在 #emph[XaYaZ]（第 4 章），一些非宾格动词不出现在 #emph[niXYaZ] 而出现在 #emph[XaYaZ]（第 3 章）。暂且把它们称为 √Root1、√Root2 等，我们有 (11) 中的修订词汇项。#footnote[所列词根在每种情况下可以出现在有标记或无标记模板中；我这里给出有标记情况。]

#exitem("11", [修订词汇项（将进一步修订）
#sublist[#subitem("a", [Voice{D} ↔ $cases("heXYiZ" & "/ — √Root1, √Root2, …", "XaYaZ" & )$])#subitem("b", [Voice{} ↔ $cases("niXYaZ" & "/ — √Root3, √Root4, …", "XaYaZ" & )$])]])

#subsubsec("6.5.1.2", [Appl])

现在可以重新引入三元组提出的挑战。这里理论使用应用词中心语 Appl。直觉是当 #emph[XaYaZ] 与 #emph[heXYiZ] 之间存在交替时，后者可以通过使用 Appl 中心语派生。

由于我在第 4 章花了一些时间讨论 #emph[XaYaZ] 与 #emph[heXYiZ] 的关系，这里不重复细节；一些例子见表 4.6。这个想法确实得到表 6.7 的 a 行和 d 行那样成对例子的经验支持，其中“喂”和“口述”相比“吃”和“写”可以说多带一个论元。但对像表 4.6 的 e 行 daxak“推” ∼ hedxik“压制（情绪）”这样的案例就有点牵强。这种情况下后者必须涉及某种低位 Appl-INTO，而它作为应用论元的含义就远不清楚。

无论如何，如果我们接受这一前提，就会有 (12) 中的修订词汇项，仍不是最终提议。

#exitem("12", [修订词汇项（前最终版）
#sublist[#subitem("a", [Voice{D} ↔ $cases("heXYiZ" & "/ — Appl, √Root1, √Root2, …", "XaYaZ" & )$])#subitem("b", [Voice{} ↔ $cases("niXYaZ" & "/ — √Root3, √Root4, …", "XaYaZ" & )$])]])

#subsubsec("6.5.1.3", [额外附加符号])

最后我们需要解释无法用 Appl 处理的三元组。考虑像表 6.7 e 行那样的三元组，其中“发明”是“发现”的应用版本很可疑。由于该词根与两个模板一起出现，不能通过在两种情况下都列出 √Root5 来区分 Voice{D}。需要某种额外附加符号（或特征），就像 (13) 中那样简单称之为 F。

#exitem("13", [特征削减替代方案中的词汇项（最终版）
#sublist[#subitem("a", [Voice{D} ↔ $cases("heXYiZ" & "/ — F, Appl, √Root1, √Root2, …", "XaYaZ" & )$])#subitem("b", [Voice{} ↔ $cases("niXYaZ" & "/ — √Root3, √Root4, …", "XaYaZ" & )$])]])

#subsec("6.5.2", [讨论])

我已尽力明确展开这一替代方案以便评估其优劣。主要收获是理论内部的：如开头提到的，只有 Voice{D} 和 Voice{} 的理论保留了特定的合并概念化，而一旦未指定 Voice 进入三价系统，这种概念化就不再可用。另一个好处是与现存理论更接近，因为 Appl 可以类似方式使用。

在我看来这些优点被缺点压倒，缺点既有概念性的也有经验性的。从特征削减的使用开始，出现以下几点。第一，由于给定词根的模板选择有句法和语义效应，这意味着特征削减必须在句法本身而非通常假设的拼出早期适用（后者没有语义效应，如 Harbour 2003）。第二，特征削减需要由特定词根触发而非由有标记特征或特征组合触发。第三，这只会偶尔发生，因为许多词根可以出现在不止一个模板中，如在 #emph[heXYiZ] 和 #emph[XaYaZ] 中。最后一点也许可以忽略……

如已提到的，Appl 语义的定义可能被拉得相当薄，取决于它适用于哪些具体案例。此外，即使在应用语义较容易引发的情况下，应用句法也只是可选的。也就是说，即使在表 6.7 的 i 行——hekri“朗读”——目标论元也不必表达。这个问题可以通过假设一个虚化 Appl#sub[{}]​（Wood 2015; p.c.）可能且其指示语不引入论元来解决。

作为最后的概念点，整个系统指涉一个额外机制来整理三元组，即附加符号/特征 \[F\]。合起来，这一路径越来越让人想起 Arad (2005)，其中语法列出给定词根参与的变位类。还值得注意的是 Appl 和 \[F\] 以某种方式形成一个自然类。

最后还有一个重要的经验点：这一替代方案能够把 #emph[XaYaZ] 中的可变交替作为一般规则派生。设想一个 √Root5 不在 (13) 中 Voice{D} 或 Voice{} 的任何列表上。那么它会在 Voice{D} 下拼出为 #emph[XaYaZ]，在 Voice{} 下也拼出为 #emph[XaYaZ]。如第 4.2.2 节所述，除也许 atsar“停止”外，没有动词如此。

总之，尽管我已识别出怀疑用分层分析希伯来语的多种理由（无论是本节还是第 6.4 节那样实现），重要的是承认这里给出的解释并非都特别深刻。例如，我隐含假设所有希伯来语动词都需要 Voice，与英语、德语和希腊语某些动词的现有假设不同。这一假设提出一个问题：Voice 是否应当对所有语言的所有动词都是必选的？这一点引导我们进入这一比较的结束语。

#sec("6.6", [结论])

本章直接比较了本书发展的理论与我所称的分层路径——由 Schäfer (2008)、Schäfer (2017) 和 Alexiadou et al. (2015) 实施的流行基于句法的及物性交替理论。我识别出分层路径的若干弱点，并说明其可观解释力如何在三价路径中镜像。此外我识别出需要具体偏离分层特征的案例。

除这里讨论的具体弱点外，深层需要修订理论的主要经验差异在于：分层理论基于对反使役标记的探索，而非使役标记（见第 4 章讨论）。这一路径所基于的语言显示反使役标记，包括英语（Myler 2016）、德语（Schäfer 2017）和希腊语（Spathas et al. 2015），也包括阿尔巴尼亚语（Kallulli 2013）、冰岛语（Wood 2015）、拉丁语（Embick 2004; Kastner & Zu 2017）和西班牙语（Schäfer & Vivanco 2016）。

这里基于希伯来语发展的理论明确为容纳使役标记留出空间。当考虑显示这种标记反映的语言时，三价 Voice 观最有用，包括日语（Oseki 2017）和许多南岛语与波利尼西亚语（Nie 2017），如下一章所示。换言之，很清楚使役标记与反使役标记一样，对论元结构交替有很多启示，理想地应在像迄今提出的联合理论中处理。

最后，让我们把碎片拼起来并推测给定语言的 Voice 清单可能是什么。我看到三种可能。

一方面，所有语言都可能具有表 6.4 的三价系统。我们于是假设在英语、德语等中 Voice+D 与 Voice 同形。另一方面，可能只有形态音系上不同的 Voice 中心语才能被论证存在于给定语言中。这本质上是 Alexiadou et al. (2015) 的观点，他们提出英语学习者不会假设虚化 Voice 存在，因为没有形态证据。若是这样，有标记反使役和有标记使役的语言是三价语言，而只有有标记反使役的语言是分层语言。最后，也可以提出混合观点……

我不会明确为这些观点中的任何一个辩护，尽管我坚持三价理论同时是最受约束和最灵活的（这种灵活性是否意味着三价 Voice 应被硬编码进语法可争论）。此外，用 Voice 上的各种特征来处理及物性交替——扩展原初分层观——为更细致地看待这些特征可能是什么铺平道路。在第 4.4.1.2 节我推测如果某些前缀拼出 Voice+D，法语可以被视为三价语言。我不知道这一观点能否维持——大概不能——但它确实突出通过考察不同论元结构能获得什么新视角……
