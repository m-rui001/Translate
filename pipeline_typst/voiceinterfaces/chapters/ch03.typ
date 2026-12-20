#import "../template.typ": *

#chaptertitle(3, [Voice−D])

#sec("3.1", [引言])

上一章我们看到希伯来语的一种形态形式如何与各种论元结构配置相关联：#emph[XaYaZ] 中的动词可能是非宾格、非作格、及物或双及物的，取决于词根。本书发展的理论把这种自由归因于（未指定）Voice 的行为：至少在希伯来语中，它对外部论元的存在与否未作指定。我们还看到施事性修饰成分如何影响动词的可能解读。在本章和下一章中，我们将考察合并 Voice 的不同取值的情形，它们对所得动词的句法、语义和音系产生特定后果。在形态方面，我们将……

本章为起非主动作用的中心语 Voice−D 提供动机。非正式地说，Voice−D 排除添加外部论元。在最简单的情形中，这一配置导致表 3.1 中的论元结构交替，其中反使役变体本质上带有非主动形态标记。本章探讨的两个模板是 #emph[niXYaZ] 和 #emph[hitXaY̯eZ]，即表中每一行的右侧。

#tablebox("3.1", [两对交替], [
#table(
  columns: 6,
  align: (left, center, left, left, left, left,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  [Templates], [词根], table.cell(colspan: 2)[使役], table.cell(colspan: 2)[反使役],
  [#emph[XaYaZ]~$∼$ #emph[niXYaZ]], [√ʃbr], [#emph[ʃavar]], [“打破”], [#emph[niʃbar]], [“被打破”],
  [], [√k̯r’], [#emph[kara]], [“撕开”], [#emph[nikra]], [“被撕开”],
  [], [√mtx], [#emph[matax]], [“拉伸”], [#emph[nimtax]], [“被拉伸”],
  [#emph[XiY̯eZ]~$∼$ #emph[hitXaY̯eZ]], [√prk̯], [#emph[pirek]], [“拆开”], [#emph[hitparek]], [“散开”],
  [], [√ptsts], [#emph[potsets]], [“引爆”], [#emph[hitpotsets]], [“爆炸”],
  [], [√bʃl], [#emph[biʃel]], [“煮”], [#emph[hitbaʃel]], [“被煮熟”],
  table.hline(stroke: 0.75pt),
)
], size: 9pt)

非主动标记追踪不及物形态这一想法当然并不新颖，而 Voice 的非主动变体这一技术性创新也非全新：Schäfer (2008) 和 Alexiadou et al. (2015) 最突出地论证了一种把 Voice 与非主动（“虚化”或“中动”）Voice 相对照的系统，我将在第 6 章回到与那种理论的直接比较。本章旨在实现若干相互关联的目标，正如前一章已实践的那样：提供对事实的彻底描写，为特定分析提供动机，并突出与既有工作的分歧点，为本书第二部分的讨论做准备。

本章是全书最长的一章，涵盖两个形态音系模板中的三种不同句法配置和至少四种语义解读可能。我给这些构式起的名称意在透明，并便于与其他语言的工作比较。考虑到这一点，系统的丰富性也可能令人困惑。从大局来看重要的是：迄今讨论的两种 vP（一种带 √ACTION，一种不带）都可以与起非主动作用的中心语 Voice−D 合并，而不仅像上一章那样与常规 Voice 合并。此外，这个中心语还有一个介词性对应项，即 p−D，它派生另一种构式——图形反身。

#tablebox("3.2", [带 \[−D\] 的动词], [
#table(
  columns: 4,
  align: (left, left, center, center,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  table.cell(colspan: 2)[Construction], [#emph[niXYaZ]], [#emph[hitXaY̯eZ]],
  [Non-active], [反使役], [Voice#text(size: 0.72em, baseline: -0.25em)[−D]], [√#smallcaps[ACTION], Voice#text(size: 0.72em, baseline: -0.25em)[−D]],
  [], [起始], [Voice#text(size: 0.72em, baseline: -0.25em)[−D]], [√#smallcaps[ACTION], Voice#text(size: 0.72em, baseline: -0.25em)[−D]],
  [], [被动], [Voice#text(size: 0.72em, baseline: -0.25em)[−D]], [—],
  [主动], [图形反身], [#emph[p]#text(size: 0.72em, baseline: -0.25em)[−D]], [√#smallcaps[ACTION], #emph[p]#text(size: 0.72em, baseline: -0.25em)[−D]],
  [反身], [Reflexive], [—], [√#smallcaps[ACTION], Voice#text(size: 0.72em, baseline: -0.25em)[−D]],
  table.hline(stroke: 0.75pt),
)
], size: 9pt)

这些构式探讨如下：第 3.2 节识别 #emph[niXYaZ] 的反使役、起始和图形反身（最后一组支撑一个新的概括）。第 3.3 节分析前两类，第 3.4 节分析图形反身。第 3.5 节简要总结 #emph[niXYaZ] 的图景。然后我在第 3.6 节转向表的右侧 #emph[hitXaY̯eZ]，并在第 3.7 节分析它：反使役、起始和反身在 3.7.1 节分析，图形反身在 3.7.2 节讨论。第 3.8 节回顾经验与分析图景。第 3.9 节随后把三价路径与文献中的其他处理进行比较，此时我进行盘点并预告下一章。

#sec("3.2", [#emph[niXYaZ]：描写性概括])

所谓“中动”模板 #emph[niXYaZ] 传统上被视为被动模板。这是一种错误刻画。虽然 #emph[niXYaZ] 中许多动词确实有被动解读，但这些动词常常是中被动的，与被动或反使役解读兼容。此外，#emph[niXYaZ] 中很大一类动词具有截然不同的句法和语义行为：它们是主动动词，用 Wood (2014) 的术语说是图形反身。我列出这两类动词以及用于分类它们的诊断。它们统一的形态将在第 3.3 和 3.4 节得到非统一的分析。

#subsec("3.2.1", [非主动动词])

#emph[niXYaZ] 中大多数动词有被动解读，即它们是 #emph[XaYaZ] 中主动动词的被动变体。这是 #emph[niXYaZ] 中的多数群体，大概也是该模板传统上被视为被动的原因。表 3.3 右侧给出几个例子。

#tablebox("3.3", [#emph[niXYaZ] 中的被动动词例子], [
#table(
  columns: 5,
  align: (center, left, left, left, left,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  [词根], table.cell(colspan: 2)[#emph[XaYaZ] 使役], table.cell(colspan: 2)[#emph[niXYaZ] 反使役],
  [√’mr], [amar], [“说”], [neemar], [“被说”],
  [√bxn], [baxan], [“检查”], [nivxan], [“被检查”],
  [√rtsx], [ratsax], [“谋杀”], [nirtsax], [“被谋杀”],
  [√k̯b’], [kava], [“设定、决定”], [nikba], [“被决定”],
  table.hline(stroke: 0.75pt),
)
], size: 9pt)

本节也关注 3.4 右侧那样的动词，我称之为反使役。直观上，这些动词表达的是 #emph[XaYaZ] 中既有主动或状态动词的非宾格变体。

#tablebox("3.4", [#emph[niXYaZ] 中的反使役动词例子], [
#table(
  columns: 5,
  align: (left, left, left, left, left,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  [Root], table.cell(colspan: 2)[#emph[XaYaZ] verb], table.cell(colspan: 2)[#emph[niXYaZ] Anticausative],
  [√gmr], [gamar], [“结束（及物）”], [nigmar], [“结束（不及物）”],
  [√dlk̯], [dalak], [“被点亮”], [nidlak], [“亮起来”],
  [√tk̯’], [taka], [“卡住（及物）”], [nitka], [“卡住（不及物）”],
  table.hline(stroke: 0.75pt),
)
], size: 9pt)

表 3.3 和 3.4 中的形式是无歧义的，例如 neemar“被说”不通过下文描述的反使役测试，只通过被动测试。然而，许多动词在两种解读之间有歧义，如表 3.5 中的动词。

#tablebox("3.5", [#emph[niXYaZ] 中反使役与被动歧义的例子], [
#table(
  columns: 5,
  align: (left, left, left, left, left,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  [Root], table.cell(colspan: 2)[#emph[XaYaZ] verb], table.cell(colspan: 2)[#emph[niXYaZ] Anticausative],
  [√ʃbr], [ʃavar], [“打破”], [niʃbar], [“打破/被打破”],
  [√sgr], [sagar], [“关闭”], [nisgar], [“关闭/被关闭”],
  [√m’k], [maax], [“压扁”], [nimax], [“压扁/被压扁”],
  table.hline(stroke: 0.75pt),
)
], size: 9pt)

但本节也关注表 3.6 右侧那样的动词。这些起始动词不与 #emph[XaYaZ] 中的变体交替。

#tablebox("3.6", [#emph[niXYaZ] 中的起始动词例子], [
#table(
  columns: 5,
  align: (left, left, left, left, left,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  [Root], table.cell(colspan: 2)[#emph[XaYaZ] Causative], table.cell(colspan: 2)[#emph[niXYaZ] Inchoative],
  [√rdm], table.cell(colspan: 2)[—], [nirdam], [“睡着了”],
  [√’lm], table.cell(colspan: 2)[—], [neelam], [“消失了”],
  [√kxd], table.cell(colspan: 2)[—], [nikxad], [“灭绝了”],
  table.hline(stroke: 0.75pt),
)
], size: 9pt)

在 Ahdout & Kastner (2019) 分类的 415 个 #emph[niXYaZ] 动词中，275 个只有被动解读，196 个只有反使役或起始解读，88 个有歧义（因此总计超过 415）。我将在第 3.2.3 节回到定量总结。

接下来，我应用第 2.2.2 节引入的诊断：与施事取向状语的兼容性（第 3.2.1.1 节）以及两个非宾格测试——VS 次序和领属与格（第 3.2.1.2 节）。我还使用专用于被动配置的诊断。所有测试都支持以下主张：分类为反使役和起始的动词没有施事，因而是非宾格的；分类为被动的动词有隐含施事（或显性 by-短语施事）。

#subsubsec("3.2.1.1", [状语修饰成分])

施事取向状语与反使役不相容 (1)，但在被动模板中的被动动词 (2a) 以及 #emph[niXYaZ] 中 (2b) 是可能的。

#exitem("1", [#sublist[#subitem("a", [\* #gloss((([ha-tsamid], [#emph[niʃbar]], [be-mejomanut]), ([the-bracelet], [broke.#smallcaps[MID]], [in-skill])), trans: [（字面义：“手镯被熟练地拆开了”）])])#subitem("b", [?? #gloss((([dana], [#emph[nirdem-a]], [be-xavana.]), ([Dana], [fell.asleep.#smallcaps[MID-F]], [on-purpose])), trans: [（字面义：“Dana 故意睡着了”）])])]])

#exitem("2", [#sublist[#subitem("a", [#gloss((([ha-ʃaon], [#emph[porak]], [be-zehirut.]), ([the-watch], [dismantled.#smallcaps[INTNS.PASS]], [in-caution])), trans: [“手表被小心地拆开了。”])])#subitem("b", [#gloss((([ha-hatsaa], [#emph[nivxen-a]], [be-xaʃaʃ.]), ([the-suggestion.#smallcaps[F]], [examined.#smallcaps[MID]-#smallcaps[F]], [in-fear])), trans: [“这个建议被谨慎地考虑过。”])])]])

反使役也不与 by-短语兼容，而 by-短语本应指涉施事 (3)。这些在被动中自然可能 (4)。

#exitem("3", [#sublist[#subitem("a", [\* #gloss((([ha-tsamid], [#emph[niʃbar]], [al-jedej], [ha-tsoref]), ([the-bracelet], [broke.#smallcaps[MID]], [by], [the-jeweler])), trans: [（字面义：“手镯被珠宝匠拆开了”）])])#subitem("b", [\* #gloss((([dana], [#emph[nirdem-a]], [al-jedej], [{ha-xom], [/], [ha-kosem-et}]), ([Dana], [fell.asleep.#smallcaps[MID-F]], [by], [the-heat], [], [the-magician-#smallcaps[F]])), trans: [（字面义：“Dana 因高温/因魔术师而晕倒/睡着了”）])])]])

#exitem("4", [#sublist[#subitem("a", [#gloss((([ha-ʃaon], [#emph[porak]], [al-jedej], [ha-tsoref.]), ([the-watch], [dismantled.#smallcaps[INTNS.PASS]], [by], [the-jeweler])), trans: [“手表被珠宝匠拆开了。”])])#subitem("b", [#gloss((([ha-mitmodedim], [#emph[nivxen-u]], [al-jedej], [ha-ʃofetet.]), ([the-contestants], [examined.#smallcaps[MID]-#smallcaps[PL]], [by], [the-referee])), trans: [“参赛者由裁判评判。”])])]])

“by itself”测试可以假定为诊断外部论元的不存在，无论外部论元是显性的（如及物动词中）还是隐含的（如被动中）。该测试对反使役和起始有效 (5)，但对及物动词的直接宾语 (6a) 或被动动词 (6b) 不成立。

#exitem("5", [#sublist[#subitem("a", [#gloss((([ha-kise], [#emph[niʃbar]], [me-atsmo.]), ([the-chair], [broke.#smallcaps[MID]], [from-itself])), trans: [“椅子（自行）散开了。”])])#subitem("b", [#gloss((([ha-klavlav], [#emph[nirdam]], [me-atsmo.]), ([the-puppy], [fell.asleep.#smallcaps[MID]], [from-itself])), trans: [“小狗自行睡着了。”])])]])

#exitem("6", [#sublist[#subitem("a", [\* #gloss((([miri], [#emph[ʃavr-a]], [et], [ha-kise], [me-atsmo.]), ([Miri], [broke.#smallcaps[SMPL]-#smallcaps[F]], [#smallcaps[ACC]], [the-chair], [from-itself])), trans: [（字面义：“Miri 自行打破了椅子”）])])#subitem("b", [\* #gloss((([moed], [ha-bxina], [#emph[nikba]], [me-atsmo.]), ([date.of], [the-exam], [decided.#smallcaps[MID]], [from-itself])), trans: [（字面义：“考试日期自行设定了”）])])]])

如预期，被动允许由隐含外部论元控制（关于该测试的限制参见 Williams 2015 与 Bhatt & Pancheva 2017）：

#exitem("7", [#gloss((([ha-delet], [#emph[nisger-a]], [kedej], [#strong[limnoa]], [me-ha-xatul], [lehikanes], [la-xeder.]), ([the-door], [closed.#smallcaps[MID]-#smallcaps[F.SG]], [in.order], [to.prevent], [from-the-cat], [to.enter.#smallcaps[MID]], [to.the-room])), trans: [“门被关上以防止猫进入房间。”])])

迄今的测试表明 #emph[niXYaZ] 中的反使役和起始没有外部论元，而被动有。

#subsubsec("3.2.1.2", [非宾格性诊断])

#emph[niXYaZ] 中的反使役和起始允许 VS 次序：

#exitem("8", [#sublist[#subitem("a", [#gloss((([#emph[nigmer-a]], [kol], [ha-bamba.]), ([ended.#smallcaps[MID]-#smallcaps[F]], [all], [the-bamba])), trans: [“Bamba 零食吃完了。”])])#subitem("b", [#gloss((([#emph[neelm-u]], [me-ha-sifrija], [ʃloʃa], [kraxim], [ʃel], [britanika.]), ([disappeared.#smallcaps[MID]-#smallcaps[3PL]], [from-the-library], [three], [volumes], [of], [Britannica])), trans: [“三卷《大英百科全书》从图书馆消失了。”（Shlonsky 1987: 142）])])]])

正如 Shlonsky (1987: 148) 所指出的，被动动词的 VS 次序一般没问题，但当施事被明确指定时较差。

#exitem("9", [#gloss((([#emph[neexal]], [le-ruti], [ha-kiwi], [(\*al-jedej], [ha-xatul).]), ([ate.#smallcaps[MID]], [to-Ruti], [the-kiwi], [by], [the-cat])), trans: [“Ruti 的猕猴桃被吃了。”])])

#emph[niXYaZ] 中的反使役和起始动词与领属与格兼容，因为后者大概同样指向内部论元。

#exitem("10", [#sublist[#subitem("a", [#gloss((([#emph[niʃbar]], [l-i], [ha-ʃaon.]), ([broke.#smallcaps[MID]], [to-me], [the-watch])), trans: [“我的手表坏了。”])])#subitem("b", [#gloss((([#emph[nirdam]], [l-i], [ha-kelev], [al], [ha-regel,], [ma], [laasot?]), ([fell.asleep.#smallcaps[MID]], [to-me], [the-dog], [on], [the-leg], [what], [to.do])), trans: [“我的狗在我腿上睡着了，我该怎么办？”])])]])

合起来，这些测试确立反使役和起始是非宾格的，而被动动词不是（因为后者不允许“by itself”）。希伯来语文献中的一个常见假设是该模板中的动词全是非主动的，但接下来我们将考察 #emph[niXYaZ] 中另一类动词——图形反身，它们在这些测试上表现不同。

#subsec("3.2.2", [图形反身])

人们通常假设 #emph[niXYaZ] 中的动词是中被动（非主动）的，但可以表明这个模板中还有另一类动词，其属性相当不同。这些动词确实有外部论元，并且以一个必选的介词短语作为补足语。典型的介词短语有图形和背景，大致相当于介词的主语和宾语（第 1.4.3 节）；而在这些动词中，图形并未作为独立论元被显性命名，但它与动词的施事同指。这类动词称为图形反身，这是 Wood (2014) 为冰岛语中类似现象创造的术语。这个名称意在唤起图形式的、反身的关系。

#emph[niXYaZ] 中的图形反身包括表 3.7 中的动词；它们都要求 PP 补足语。根据这里讨论的诊断，Ahdout & Kastner (2019) 发现 415 个 #emph[niXYaZ] 动词中有 74 个是图形反身，或在非主动与图形反身解读之间有歧义。其中一些动词相当晚近（如 nirʃam le-“报名参加”），表明我们面对的并非仅仅是一长串词汇化例外。不过据我所知，这类动词在 Kastner (2016) 之前未被识别。

#tablebox("3.7", [#emph[niXYaZ] 中的图形反身例子], [
#table(
  columns: 4,
  align: (left, left, left, left,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  [a.], [nixnas], [\*(#emph[le-])], [“进入”],
  [b.], [nidxaf], [\*(#emph[derex/le-])], [“挤进/挤过”],
  [c.], [nirʃam], [\*(#emph[le-])], [“报名参加”],
  [d.], [nilxam], [\*(#emph[be-])], [“与……斗争”],
  [e.], [neexaz], [\*(#emph[be-])], [“抓住”],
  table.hline(stroke: 0.75pt),
)
], size: 9pt)

在继续讨论动词的补足语之前，我会重复第 3.2.1.1 和 3.2.1.2 节的诊断——表明图形反身的表现与非主动动词相反。

#subsubsec("3.2.2.1", [状语修饰成分])

施事取向状语与图形反身相容：

#exitem("11", [#gloss((([dana], [#emph[nixnes-a]], [la-kita], [be-bitaxon.]), ([Dana], [entered.#smallcaps[MID]-#smallcaps[F]], [to.the-classroom], [in-confidence])), trans: [“Dana 自信地走进了教室。”])])

“By itself”与图形反身不相容：

#exitem("12", [\* #gloss((([dana], [#emph[nixnes-a]], [la-xeder], [me-atsma/me-atsmo]), ([Dana], [entered.#smallcaps[MID]-#smallcaps[F]], [to.the-room], [from-herself/itself])))])

当外部论元是显性时，by-短语是不相关的诊断。

#subsubsec("3.2.2.2", [非宾格性诊断])

与 #emph[niXYaZ] 中的非主动动词不同，图形反身不通过公认的非宾格诊断。VS 次序不可用，它合乎语法，但导致“修辞倒装”：

#exitem("13", [\# #gloss((([#emph[nixnes-u]], [ʃaloʃ], [xajal-ot], [la-kita.]), ([entered.#smallcaps[MID]-#smallcaps[3PL]], [three], [soldiers-#smallcaps[F.PL]], [to.the-classroom])), trans: [（字面义：“三名士兵走进了教室。”）])])

领属与格同样与图形反身不相容；(14) 在猫属于说话者的解读下不恰当。

#exitem("14", [\# #gloss((([ha-xatul], [#emph[nixnas]], [l-i], [la-xeder], [(kol], [ha-zman),], [ma], [laasot?]), ([the-cat], [enters.#smallcaps[MID]], [to-me], [to.the-room], [(all], [the-time)], [what], [to.do])), trans: [（字面义：“我的猫老是进我房间，我该怎么办？”）])])

Shlonsky (1987: 134) 给出了 (15) 中的对例，并在脚注中指出 lehikans“进入”不是非宾格的（他把这一观察归功于 Hagit Borer），但他没有进一步追究。

#exitem("15", [#sublist[#subitem("a", [\* #gloss((([be-emtsa], [ha-seret], [#emph[nixnes-u]], [li], [jeladim], [raaʃanim]), ([in-middle.of], [the-movie], [entered.#smallcaps[MID]-#smallcaps[F]], [to.me], [children], [noisy])), trans: [（字面义：“电影放映到一半时，（有）吵闹的孩子进来了，这让我很烦”）])])#subitem("b", [#gloss((([be-emtsa], [ha-seret], [#emph[nikre-u]], [li], [ha-mixnasaim.]), ([in.middle.of], [the-movie], [tore.#smallcaps[MID]-#smallcaps[F]], [to.me], [the-pants.#smallcaps[PL]])), trans: [“电影放映到一半时，我的裤子撕破了。”])])]])

这一系列简短的测试表明，图形反身的主语是真正的施事，与共享同一形态的非主动动词不同。#footnote[情节性复数与图形反身的兼容程度尚不清楚：（??）nixnas-im pitom la-ulam!（字面义：“人们突然涌进大厅！”）]

#subsubsec("3.2.2.3", [间接宾语])

新的观察是，图形反身带一个必选的介词短语，如表 3.7 所示。重要的是，这些动词的 PP 补足语不能省略。例如，从上面的 (11) 中省略 PP 就导致不合语法 (16a)。

#exitem("16", [图形反身的介词短语补足语（间接宾语）是必选的：
#sublist[#subitem("a", [#gloss((([dana], [#emph[nixnes-a]], [\*(la-kita).]), ([Dana], [entered.#smallcaps[MID]-#smallcaps[F]], [to.the-classroom])), trans: [“Dana 自信地走进了教室。”])])#subitem("b", [#gloss((([ahed], [#emph[nilxem-a]], [\*(be-avlot).]), ([Ahed], [fought.#smallcaps[MID]-#smallcaps[F]], [in-wrongs])), trans: [“Ahed 与恶行作斗争。”])])]])

据我所知，这一主张此前在传统语法或当代工作中都未提出过（最接近的是 Berman 1978: 87，她指出有些动词表现出“进入”，以及 Schwarzwald 2008，她注意到该模板中有些动词是主动的）。#footnote[关于荷兰语和英语中的 PP 补足语，参见 Neeleman (1997)。] Hagit Borer（p.c.）指出，(17) 没有显性补足语也没问题，尽管我主张 PP 是必选的：

#exitem("17", [#gloss((([#emph[tafsik]], [le-hidaxef!]), ([stop.#smallcaps[CAUS]], [to-push.#smallcaps[MID].#smallcaps[INF]])), trans: [“别推了！”])])

这个例子的主要动词是祈使式（更确切地说，是将来时形式，现代希伯来语大多数动词的祈使解读使用该形式；参 Bat-El 2002）。我猜想这是一般模式，因为英语中祈使句里也可以省略必选补足语：

#exitem("18", [#sublist[#subitem("a", [Itamar 唠叨了 \*(Archie)。])#subitem("b", [别唠叨了！])]])

所得概括是：#emph[niXYaZ] 中的外部论元可能出现，当且仅当要求一个介词短语。第 3.4 节说明这一概括如何从结构中推导出来。

#subsec("3.2.3", [阶段性小结：#emph[niXYaZ]])

#emph[niXYaZ] 中的动词可以根据其句法行为以及与其他动词的派生关系来分类。反使役、起始和被动是非主动的；图形反身是主动的。被动有隐含外部论元，而反使役和起始没有。在这两者之中，只有反使役与 #emph[XaYaZ] 中的动词构成交替。从结构上看，反使役和起始是非宾格的（无外部论元）；被动是被动的（隐含外部论元）；图形反身是非作格的（要求外部论元）。

基于上述诊断，Ahdout & Kastner (2019) 能够以很高确定性分类 415 个动词（总共 462 个），细分见表 3.8。例如从第一行可以看出，91 个 #emph[niXYaZ] 动词只有非宾格解读，如表 3.4。由于有些动词在若干解读之间有歧义（如表 3.5），具有非宾格解读的动词总数为 196（第一列）。这里给出这些数字并非为了任何定量主张，只是为了表明所有类别在该语言中都有充分实例（但未把词频等因素考虑在内）。

#tablebox("3.8", [#emph[niXYaZ] 中动词的解读], [
#table(
  columns: 6,
  align: (left, center, center, center, right, right,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  [], table.cell(colspan: 3)[Construction], [N], [%],
  [], [Unacc], [被动], [图形反身], [],
  [Only unaccusative], [+], [−], [−], [91], [21.9],
  [Only mediopassive], [+], [+], [−], [78], [18.8],
  [Only passive], [−], [+], [−], [172], [41.4],
  [仅图形反身], [−], [−], [+], [32], [7.7],
  [Ambiguous unacc/unerg], [+], [−], [+], [17], [4.1],
  [Ambiguous pass/unerg], [−], [+], [+], [15], [3.6],
  [Three-way ambiguous], [+], [+], [+], [10], [2.4],
  [Total per construction], [196], [275], [74], [],
  table.hline(stroke: 0.75pt),
)
], size: 9pt)

在结束 #emph[niXYaZ] 的经验阐述之前，应指出几个反例。据我所找到的，这是仅有的不能干净地归入上述类别的动词。有两个表现声音的动词 neenax 和 neenak，都意为“叹气、呻吟”。表现声音的动词在希伯来语中一般是非作格的（Siloni 2012; Gafter 2014），但这些动词不带 PP 补足语。两个动词 nizak 和 nexpaz“冲、急”带小句补足语，大概是 TP 而非 PP。简略讨论与推测见 Kastner (2016: 126)。动词 nexgar“系好安全带”似乎有纯反身解读，而非非主动或图形反身。

抛开这些待进一步研究的问题，关于 #emph[niXYaZ] 的概括如下。就与该模板相关联的构式而言，我们发现了各种非主动动词以及图形反身。我们在这个模板中从未发现由主语、动词和直接宾语构成的简单及物结构。也没有纯反身动词（这将与本章后面的 #emph[hitXaY̯eZ] 形成对比）。就交替而言，许多 #emph[XaYaZ] 中的主动（和状态）动词与 #emph[niXYaZ] 有非主动交替。这些要点的总结见 (19)。

#exitem("19", [关于 #emph[niXYaZ] 的概括
#sublist[#subitem("a", [配置：动词出现在非宾格、被动和图形反身结构中，但从不出现于简单及物配置。])#subitem("b", [交替：有些动词是 #emph[XaYaZ] 中动词的反使役或被动版本。])]])

非主动动词将在下一节第 3.3 节分析。图形反身将在第 3.4 节分析。

#sec("3.3", [Voice−D])

为了解释 #emph[niXYaZ] 中非主动动词的行为，我提出中心语 Voice−D。这个未指定 Voice 的非主动变体在 (20) 中简要定义。Voice−D 的句法与许多相关工作（Lidz 2001; Schäfer 2008; Alexiadou & Doron 2012; Alexiadou et al. 2015; Bruening 2013; Wood 2015; Myler 2016; Kastner & Zu 2017）中的“中动 Voice”“非主动 Voice”“虚化 Voice”或 Voice{} 相似，因为它不允准指示语。其语义不引入开放的 Agent 角色，而拼出它的词汇项表现为模板 #emph[niXYaZ] 而非 #emph[XaYaZ]。本节余下部分更直接地讨论这个元素的句法、语义和音系。在第 3.7.1 节中我将完善这一图景。

#exitem("20", [Voice−D
#sublist[#subitem("a", [带 \[−D\] 特征的 Voice 中心语，禁止任何带 \[D\] 特征的成分在其指示语中合并。正如对非宾格小 v 或非宾格 Voice 通常假设的那样，Voice−D 既不自己通过特征核查指派宾格（Chomsky 1995），也不通过计算依存格指派宾格（Marantz 1991）。])#subitem("b", [⟦Voice−D⟧ = $cases("λPλe∃x.Agent(x,e) & P(e)",   " / " "{√rtsx ‘murder’, √’mr ‘say’, …}", "λP"\_(⟨s,t⟩)".P")$])#subitem("c", [Voice−D ↔ #emph[niXYaZ]（其异形体 #emph[hitXaY̯eZ] 将在第 3.7.1 节讨论）])]])

句法中 Voice 与 Voice−D 的这一基本区分由此馈送到各接口：拼出不同、语义不同，所得构式的句法也不同。

#subsec("3.3.1", [句法])

Voice 和 Voice−D 的运作方式与上述文献所熟悉的方式相同。外部论元不在核心 vP 中被指涉；它们合并的位置（Spec,VoiceP）由句法中的 Voice 允准，它们的题元角色（Agent）由语义中的 Voice 引入。这意味着 vP 是事件的谓词（可能是及物事件），并不从句法固有地指涉 Agent 这一题元角色。

继续用上一章的例子，我们已经看到 #emph[XaYaZ] 中的动词 ʃavar“打破”由一个 vP（表示一组打破事件）和引入外部论元的中心语 Voice 构成，(21)。

#exitem("21", [#treebox[#emph[XaYaZ]，ʃavar“打破” #stree(([VoiceP], [DP], ([#h(0.6em) ], [Voice], ([vP], ([v], [√ʃbr], [v]), [DP]))))]])

合并 Voice−D 而非 Voice 应给我们同样的基本打破事件而没有外部论元，因为 Voice−D 不允许 DP 在其指示语中合并。这些正是反使役：与主动交替项相比只是没有引入外部论元的动词。继续我们的例子，语法可以像上面那样构建核心 vP（动词化成分、词根和内部论元）并合并 Voice−D。这一配置在 (22) 中给出 #emph[niXYaZ] 的 niʃbar“破了”。由于不能在 Voice−D 的指示语中合并外部论元，(22) 中的结构是非宾格的。划掉的指示语位置是用作明确标记的记法。

#exitem("22", [#treebox[#emph[niXYaZ]，niʃbar“被打破” #stree(([VoiceP], [—], ([#h(0.6em) ], [#strong[Voice#text(size: 0.72em, baseline: -0.25em)[−D]]#linebreak() #emph[ni-]], ([vP], ([v], [√ʃbr], [v]), [DP]))))]])

这个模板中的动词是 #emph[XaYaZ] 中动词的反使役变体这一想法并不新颖。然而明确的形态句法实现是新的（另见 Kastner 2017），为接下来对图形反身和反身的分析提供了必要背景。

同一结构也派生 #emph[niXYaZ] 中的被动。我赞同这样一种观点：被动的隐含外部论元根本不在句法中投射（Alexiadou et al. 2015；讨论见 Bhatt & Pancheva 2017）。对 #emph[niXYaZ] 的分析支持这一观点，否则 Voice−D 将需要有两个不同的句法规定（无指示语或隐含 Agent）。

在结构上，起始与反使役和被动相同。唯一区别是底层 vP 没有与 Voice 组合的解读，这是语义解释问题，接下来讨论。

这里应提两个简短要点。第一，Voice 上的相关特征通篇被刻画为 \[$±$D\]。这立即产生一个问题：PP 是否可能在 Spec,Voice−D 中出现。希伯来语没有斯拉夫语类型的 PP 主语，所以该问题无关紧要；如果结果表明需要使用不同的类 EPP 特征，理论也不会有太大变化。第二点是，在三价 Voice 理论中，Voice−D 禁止某物在其指示语中合并。这与上面提到的二元理论不同，后者中虚化 Voice 不投射指示语。这一概念差异及其带来的经验差异将在第 6 章讨论。

#subsec("3.3.2", [语义])

Voice−D 的指称如下：

#exitem("23", [⟦Voice−D⟧ =
#sublist[#subitem("a", [λPλe∃x.Agent(x,e) & P(e) / {√rtsx“谋杀”，√’mr“说”，……}])#subitem("b", [λP\_⟨s,t⟩.P])]])

有两个问题需要展开。第一是非宾格与被动之间的差异。第二涉及起始的组合。

(23) 中的 LF 规则展示了一个语境异义的案例：一个功能中心语在一个语境中有一个解释，在另一个语境中有另一个解释。具体而言，我假设 Voice−D 的默认功能是 (23b) 中的恒等函数：它例如接受一个打破事件，并不修改它。关键是，它不添加 Agent 角色。

某些词根（事实上很多）在与 #emph[niXYaZ] 组合时派生出被动动词。这种情况类似于希腊语，其中带非主动后缀的动词可能是非宾格或被动的。这样说时我大大简化了经验图景，但核心要点仍然是：非主动中心语在被动与非宾格解读方面是欠指定的。Alexiadou & Doron (2012) 为希伯来语和希腊语明确了这一点，Alexiadou et al. (2015) 为希腊语作了阐发。(23) 中的规则把这一直觉形式化。#footnote[然而，我没有在形式上富有洞见的方式来建模前面提到的歧义案例。或许 (23) 的两个子句都需要相对于词根列表进行语境化。]

Voice−D 语义中的第二个问题与起始的组合有关。下面我稍微深入考察起始，试图理解在这些没有交替主动动词、也没有显然可供 Voice−D 组合的 vP 的情况下，组合句法/语义如何运作，随后给出一些跨语言平行现象。对组合细节不感到困扰的读者可以直接跳到第 3.3.3 节，关于 Voice−D 的形态音系。

#subsubsec("3.3.2.1", [起始中的空异义])

回想 Voice−D 的相关语义：

#exitem("24", [⟦Voice−D⟧ = λP\_⟨s,t⟩.P])

当底层 vP 是打破玻璃杯的事件时，这运作得很好，就像我们的常用例子。原则上，我们期待 vP 描述一个事件，然后该事件可以接受 Agent（用 Voice）或不接受（用 Voice−D）。但如果不存在 \[Voice vP\] 结构，即 #emph[XaYaZ] 中没有主动动词，如 nirdam“睡着了”，该怎么办？它不是从使役动词 \*radam 派生的，因为没有这样的动词（据我所知，在语言史上也没有过）。

可以想到两种解决方案，尽管我不会在它们之间裁决。第一种假设 vP 确实存在并有其自身语义，但由于任意的原因不能与 Voice 组合。第二种假设是 Voice−D 选择词根的意义（而非 v）。

#subsubsubsec("3.3.2.1.1", [Voice 不被允准])

闪米特语形态学中一个反复出现的问题是：并非每个词根都能出现在每个可能的模板中。在某个层面上，词根必须列出它能与哪些功能中心语组合；我们不妨把这称为允准，而不承诺任何具体实现。例如，√ʃbr 允准 Voice（ʃavar“打破”）、√ACTION（ʃiber“打得粉碎”）和 Voice−D（niʃbar“被打破”），但不允准第 4 章的 Voice+D（\*heʃbir）。每个词根都必须列出这类信息；形态系统充满了这种任意的空缺。

那么可能的情况是，(25) 中的最小 vP 是合法的句法对象，等待 Voice 层的某个元素来满足某种良构条件（无论是形态的还是音系的；回想 Voice 层引入词干元音）。

#exitem("25", [#treebox[#stree(([vP], ([v], [√rdm], [v]), [DP]))]])

于是，√rdm 只是不允准未指定 Voice；因此没有动词 \*radam。但如果该词根确实允准 Voice−D，它仍然可以与 Voice−D 组合。上面的解释规则无需改变。代价是比以往更大程度地承认系统的特异性：为什么恰恰是这些词根不允准 Voice 却允准 Voice−D？是否有某种词汇—语义概括可作？我们能否找到核心 vP 嵌入另一范畴中心语下的案例？未指定 Voice 是否能在创新中出现？我把这些问题留作开放。

#subsubsubsec("3.3.2.1.2", [弱化 Arad/Marantz 假说])

像当前理论或 Alexiadou et al. (2015) 那样的 Voice 理论通常采纳所谓“Arad/Marantz 假说”（Anagnostopoulou & Samioti 2014），即与词根合并的第一个归类中心语选择词根的意义（Arad 2003; Marantz 2013）。对动词而言，这总是 v。我们反而可以假设，某些配置允许词根的解读由高位功能中心语（这里是 Voice−D）越过低位功能中心语（v）来条件化。所涉理论认为意义只在有语义内容的元素上计算，正如异形只在有音系内容（显性）的元素上计算（Embick 2010 等，但比较 Kastner & Moskal 2018）。

再次考虑反使役。在 (26a) 中，v 与 √ʃbr 的组合产生一个有内容的组合，即打破事件的谓词。词根可以有各种相关意义，但在推导的这一节点上其意义已经被选定。因此，任何更高材料原则上只能操纵这一意义（Arad 2003），而不能选择词根的另一个意义（这一点将在第 4.4 节展开）。Voice−D 有句法功能：它阻止 DP 在其指示语中合并。结果，VoiceP 将被解释为 vP 的去及物化版本，(26b)。

#exitem("26", [解释中的局部性：反使役。
#sublist[#subitem("a", [\[v √ʃbr\] = λxλe.break(e) & Theme(x,e)])#subitem("b", [\[Voice−D \[break\]\] = niʃbar“被打破”])]])

如果一个给定词根与 v 组合被动词化，v 可能引入事件变量，但在与该词根组合时不带额外语义内容。这种配置不产生动词 (27a)。结果，下一个功能中心语将有机会选择词根的解读，如 (27b) 中的 Voice−D。某种意义上，词根选择了一个特定的额外功能中心语。

#exitem("27", [解释中的局部性：起始。
#sublist[#subitem("a", [\[v √rdm\] = undefined（未定义）])#subitem("b", [\[Voice−D \[(v) √rdm\]\] = “睡着了”])]])

#subsubsec("3.3.2.2", [跨语言的空异义])

这些是这里讨论的起始，但类似构式可以在罗曼语族中找到。Burzio (1986) 观察到一种他称为“固有反身”的动词，要求非主动附着词 si（意大利语 SE）。注释是他的。

#exitem("28", [意大利语（Burzio 1986: 39）
#sublist[#subitem("a", [#gloss((([Giovanni], [#emph[si]], [sbaglia.]), ([Giovanni], [himself], [mistakes])), trans: [“Giovanni 弄错了。”])])#subitem("b", [\* #gloss((([Giovanni], [sbaglia], [Piero]), ([Giovanni], [mistakes], [Piero])), trans: [（字面义：“Giovanni 把 Piero 弄错了”）])])]])

#exitem("29", [#gloss((([Giovanni], [#emph[se]], [ne], [pentirá.]), ([Giovanni], [himself], [of.it], [will.repent])), trans: [“Giovanni 会为此感到抱歉。”])])

#exitem("30", [#gloss((([Giovanni], [ci], [#emph[si]], [é], [arrangiato.]), ([Giovanni], [there], [himself], [is], [managed])), trans: [“Giovanni 设法应付了它。”（Burzio 1986: 70）])])

没有 SE 就没有 sbaglia 和 pentirá 这些形式；有些动词就是要求 SE 或该语言中相应的非主动标记，无论其如何编码。#footnote[事实稍复杂：sbaglia“弄错”在某些语境中可行，但我相信关于 pentirsi“懊悔”的概括是稳健的（Burzio 1986: 40）。]

拉丁语中著名的异相动词案例类似：正如多位作者所讨论的（如 Xu et al. 2007），异相动词是有非主动形态但主动句法的动词。虽然它们带非主动后缀出现，动词本身却是非作格或及物的。异相动词 sequor“跟随”在句法上是及物的，但没有形态上主动的形式：

#exitem("31", [#sublist[#subitem("a", [常规拉丁语交替：amo-r“我被爱” < amō“我爱”])#subitem("b", [异相拉丁语动词：sequo-r“我跟随” ≮ \*sequō“我跟随”])]])

类似的模式已在多种印欧语言中被 Aronoff (1994)、Embick (2004)、Kallulli (2013)、Wood (2015)、Kastner & Zu (2017) 和 Grestenberger (2018) 等讨论。尽管分析不同，这些案例的共同点是：个体词根要求非主动形态。

转向与起始的另一种可能跨语言平行现象：已经有人指出，在某些语言中，动词化后缀在某些环境下不贡献事件语义。也就是说，它们在音系上显性但在语义上空，这跟我们的情况略有不同。Anagnostopoulou & Samioti (2013)、Anagnostopoulou & Samioti (2014) 记录了希腊语中的一种模式：某些形容词只有在先给词根加上动词化后缀时才能派生。关键是，没有事件语义（不像我们的起始）；(32) 不蕴含编织，(33) 不蕴含种植。作者提出 -tos 需要一个事件性 vP 作为基础，而对于像“编织”和“种植”这样的名词性词根不可能有。

#exitem("32", [if-an-tos weave-VBLZ-ADJ“编织的”])

#exitem("33", [fit-ef-tos plant-VBLZ-ADJ“种植的”（Anagnostopoulou & Samioti 2014: 97）])

事实上，由词根和动词化成分组成的结构部分甚至可能不产生可接受的动词（Anagnostopoulou & Samioti 2014: 100）：

#exitem("34", [kamban-a“铃” ∼ ??kamban-iz-o“响铃（动词）” ∼ kamban-is-tos“像铃一样响的”])

同样，Marantz (2013) 论证一个原子化个体不一定经历过原子化，并分析了日语“接续”形式中的类似现象，这些形式在被名词化之前必须先空洞地动词化（Volpe 2005）。Anagnostopoulou (2014) 把这种语义上空体现形式的想法扩展到 classifieds 中的 -ify- 等案例（但异议见 Borer 2014）。

总之，我们有证据表明 v 可以在语义上活跃而不选择词根的意义，从而允许更高的 Voice−D 中心语直接从词根而非从已有动词派生非主动动词。不过这里关键的是，小 v 仍然引入事件变量。

#subsec("3.3.3", [音系])

Voice−D 的基本词汇项可以用 (35) 中的简写给出。本节余下部分给出一些词汇项和图式推导，使 Voice−D 与 T 之间的形态分工更明确。

#exitem("35", [Voice−D ↔ #emph[niXYaZ]])

模板 #emph[niXYaZ] 的成分包括过去时前缀 ni-、将来时中随人称/数/性变化的条件异形体，以及某些词干元音。完整范式见表 3.9，类似范式也见于 Schwarzwald (2008)。文献中不常提到——我本人在 Kastner (2019) 中也未指出——的是 #emph[niXYaZ] 中也适用一个去擦音化过程，即在“未完成”形式（将来时、不定式、祈使式和名词化）中，第一个词根辅音不擦音化（X̯）。我不会对这个系统方面提供分析，但指出可以用浮动特征实现，停靠到第一个……



#tablebox("3.9", [#emph[niXYaZ] 的屈折范式], [
#table(
  columns: 7,
  align: (left, left, left, left, left, left, left,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  [], table.cell(colspan: 2)[过去时], table.cell(colspan: 2)[现在时], table.cell(colspan: 2)[将来时],
  [], [#smallcaps[M]], [#smallcaps[F]], [#smallcaps[M]], [#smallcaps[F]], [#smallcaps[M]], [#smallcaps[F]],
  [1#smallcaps[SG]], table.cell(colspan: 2)[niXYaZ-ti], [niXYaZ], [niXYeZ-et], table.cell(colspan: 2)[e-X̯aYeZ/ji-X̯aYeZ],
  [1#smallcaps[PL]], table.cell(colspan: 2)[niXYaZ-nu], [niXYaZ-im], [niXYaZ-ot], table.cell(colspan: 2)[ni-X̯aYeZ],
  [2#smallcaps[SG]], [niXYaZ-ta], [niXYaZ-t], [niXYaZ], [niXYeZ-et], [ti-X̯aYeZ], [ti-X̯aYZ-i],
  [2#smallcaps[PL]], [niXYaZ-tem], [niXYaZ-ten/tem], [niXYaZ-im], [niXYaZ-ot], table.cell(colspan: 2)[ti-X̯aYZ-u],
  [3#smallcaps[SG]], [niXYaZ], [niXYeZ-a], [niXYaZ], [niXYeZ-et], [ji-X̯aYeZ], [ti-X̯aYeZ],
  [3#smallcaps[PL]], table.cell(colspan: 2)[niXYeZ-u], [niXYaZ-im], [niXYaZ-ot], table.cell(colspan: 2)[ji-X̯aYZ-u],
  table.hline(stroke: 0.75pt),
)
], size: 8.3pt)



一般而言，词缀的形式由 T 上的时态和 phi 特征决定；见表 3.10。词干元音可以看作 -a-，在将来时形式和现在时阴性中有异形体 -e-。#footnote[自然也可以把 -e- 视为默认形式而 -a- 为语境变体。就这个问题在理论上是否有趣而言，人们需要考虑上面刚提到的“未完成”词干的地位。范式中其他 -e- 词干元音很可能是插音，如 Kastner (2019) 所述。]

#tablebox("3.10", [Voice−D 的拼出受 T 条件化。], [
#table(
  columns: 5,
  align: (left, left, left, left, left,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  [a.], [T\[Past,], [3#smallcaps[SG.M]\]], [#strong[ni]-gmar], [‘he ended’],
  [b.], [T\[Fut,], [3#smallcaps[SG.M]\]], [#strong[ji]-gam#strong[e]r], [‘he will end’],
  [c.], [T\[Past,], [2#smallcaps[SG.F]\]], [#strong[ni]-gmar-t], [‘you.#smallcaps[F] ended’],
  [d.], [T\[Fut,], [2#smallcaps[SG.F]\]], [#strong[ti]-gamr-i], [‘you.#smallcaps[F] will end’],
  [e.], [T\[Pres,], [#smallcaps[F]\]], [nigm#strong[e]r-et], [‘{I am / you are / she is} ending’],
  table.hline(stroke: 0.75pt),
)
], size: 9pt)

我们可以如下简要推导 jigamer“他将结束”和 tigamer“她将结束”。首先是词汇项。

#exitem("36", [√gmr ↔ gmr])

#exitem("37", [v ↔（隐性）])

#exitem("38", [Voice−D ↔ $cases("a. i,a,e" & "/ T\[Fut\] —", "b. i,a,e" & "/ T\[Pres, F\] —", "c. ni,a" & )$])

#exitem("39", [#sublist[#subitem("a", [3SG.M ↔ j / — T\[Fut\]])#subitem("b", [3SG.F ↔ t / — T\[Fut\]])]])

最后一组词汇项可能看起来复杂，但为了在跨模板中保持某些一致词缀的统一词汇项是必要的；见第 3.7.1 节。这是音系分析中的若干选择点之一，我不在此辩护，因为我的重点不是形态音系本身。

Kastner (2019) 讨论的韵律良构约束确保元音插入正确的“槽位”：jigamer 而非 \*jiaegmr 或 \*jigaemr。(40) 中给出音系推导的简化版本：

#exitem("40", [#sublist[#subitem("a", [j + /i,a,e-gmr/ → j + \[i.ga.mer\] → \[ji.ga.mer\]])#subitem("b", [t + /i,a,e-gmr/ → t + \[i.ga.mer\] → \[ti.ga.mer\]])]])

最后，Voice−D 在 √ACTION 语境中有异形体 #emph[hitXaY̯eZ]；见第 3.7.1 节。

#sec("3.4", [p−D])

上一节用中心语 Voice−D 分析了 #emph[niXYaZ] 的非主动动词。本节处理图形反身；回想这些是主动（施事性）动词，必选地带一个介词短语作为动词的补足语。我提出中心语 p−D 之于 Voice−D 如同 p 之于 Voice：它未能在句法上允准介词的外部论元。回想我假设一个分层的介词理论，其中 P 引入介词的“内部论元”背景，p 引入其“外部论元”图形。

这里的分析大多遵循 Wood (2015) 对冰岛语中类似构式的分析。基本内容如下：

#exitem("41", [p−D
#sublist[#subitem("a", [带 \[−D\] 特征的 p 中心语，禁止任何带 \[D\] 特征的成分在其指示语中合并。])#subitem("b", [⟦p−D⟧ = ⟦p⟧ = λxλs.Figure(x,s)])#subitem("c", [p−D ↔ #emph[niXYaZ]（其异形体 #emph[hitXaY̯eZ] 见第 3.7.2 节）])]])

下面我把句法和语义放在一起讨论。

#subsec("3.4.1", [句法与语义])

#subsubsec("3.4.1.1", [普通介词])

如上所述，我采纳介词短语的主语由独立功能中心语引入的观点，这一建议已由许多对介词短语结构感兴趣的研究者以各种形式提出（van Riemsdijk 1990; Rooryck 1996; Koopman 1997; Gehrke 2008; Den Dikken 2003; Den Dikken 2010）。特别是 Svenonius (2003)、Svenonius (2007)、Svenonius (2010) 使用功能中心语 p 实现了这一想法。借用 Talmy (1978) 及相关工作的术语，并把 pP 类比于 VoiceP，Wood (2014)、Wood (2015) 提出一种平行性：正如动词把 Theme 语义角色指派给其补足语，P 指派 Ground 语义角色；正如 Voice 指派……

(42) 中的虚线箭头表示这一系统中语义（题元）角色的指派。#footnote[我假定题元角色是语义函数，但传统意义上的 theta-角色并不存在（Schäfer 2008; Alexiadou et al. 2015; Wood 2014; Wood 2015; Wood & Marantz 2017; Myler 2016; Kastner 2017）；背景见第 1 章。]

#exitem("42", [#sublist[#subitem("a", [#treebox[#stree(([#emph[p]P], [DP#linebreak() #emph[the book]#linebreak() \tikz\node (Fig) #strong[#smallcaps[figure]];], ([#h(0.6em) ], [#emph[p]], ([PP], [P#linebreak() #emph[on]], [DP#linebreak() #emph[the table]#linebreak() \tikz\node (Ground) #strong[#smallcaps[ground]];]))))]])#subitem("b", [⟦Voice⟧ = λxλe.Agent(x,e)])#subitem("c", [⟦p⟧ = λxλs.Figure(x,s)])]])

希伯来语中一个普通介词短语见 (43)，用于 #emph[XaYaZ] 中的动词。如上一章所见，结构包括词根、v 和未指定 Voice。

#exitem("43", [#sublist[#subitem("a", [#gloss((([marsel], [#emph[sam]], [tsaatsua], [al], [ha-smixa.]), ([Marcel], [put], [toy], [on], [the-blanket])), trans: [“Marcel 把一个玩具放在毯子上。”])])#subitem("b", [#treebox[#stree(([VoiceP], [DP#linebreak() #emph[marsel]#linebreak() #smallcaps[agent]], ([#h(0.6em) ], [Voice], ([#h(0.6em) ], ([v], [√sjm], [v]), ([#emph[p]P], [DP#linebreak() #emph[tsaatsua]#linebreak() ‘toy’#linebreak() #smallcaps[figure]], ([#h(0.6em) ], [#emph[p]], ([PP], [P#linebreak() #emph[al]#linebreak() ‘on’], [DP#linebreak() #emph[ha-smixa]#linebreak() ‘the blanket’#linebreak() #smallcaps[ground]])))))))]])]])

#subsubsec("3.4.1.2", [图形反身])

遵循 Wood (2015)，我设定 p 的一个变体 p−D，它禁止 DP 在 Spec,pP 中合并，(44)。

#exitem("44", [p−D：
#sublist[#subitem("a", [带 \[−D\] 特征的 p 中心语，禁止任何带 \[D\] 特征的成分在其指示语中合并。])#subitem("b", [⟦p−D⟧ = ⟦p⟧ = λxλs.Figure(x,s)])]])

在当前系统中，一个给定中心语可能施加一个语义要求，如果对应的句法要求立即满足，该语义要求通常也会立即满足。例如 Voice 可能引入 Agent 角色并允准 Spec,VoiceP，使后者中的论元饱和前者。但语义谓词也可以在推导中较晚被满足，即延迟饱和。这类案例近来已在关于法语（Schäfer 2012）、冰岛语（Wood 2014; Wood 2015）、英语、克丘亚语（Myler 2016）、日语（Wood & Marantz 2017）和乔克托语（Tyler to appear）的工作中被识别（有时称为“延迟满足”），尽管谓词可以延迟饱和的想法本身并不新（Higginbotham…）。

首先考虑冰岛语的既有分析。该语言的图形反身可以出现在两种配置中，一种带附着词 -st（此处不涉及；Wood 2014），另一种不带，如 (45)：

#exitem("45", [冰岛语（Wood 2015: 168） #gloss((([Hann], [labbaði], [inn], [í], [herbergið.]), ([he.#smallcaps[NOM]], [strolled], [in], [to], [room.the.#smallcaps[ACC]])), trans: [“他漫步走进了房间。”])])

在 Wood (2015) 的分析中，图形角色在 pP 内部未被饱和，因为 Spec,p−DP 中不可能有 DP。相反，后来在 Spec,VoiceP 引入的论元饱和这个谓词。图 3.1 中的示意结构用虚线箭头展示题元角色的指派。

#figurebox("3.1", [pP 中的题元角色], [
#stree(([VoiceP], [DP#linebreak() #smallcaps[agent]#linebreak() #smallcaps[figure]], ([#h(0.6em) ], [Voice], ([#h(0.6em) ], [v], ([#emph[p]P], [—], ([#h(0.6em) ], [#emph[p]#text(size: 0.72em, baseline: -0.25em)[−D]], ([PP], [P], [DP#linebreak() #smallcaps[ground]])))))), grow: 1.55, spread: 0.62, size: 8.2pt)
])

(45) 的结构见图 3.2，改编自 Wood (2015: 170)。Wood 的洞见是没有论元填充 Spec,p−DP 来饱和 p−D 的图形角色。结构中随后合并的 DP hann“他”将同时饱和 Voice 的语义角色（Agent）和 p−D 引入的图形角色。针对冰岛语的多种诊断表明该动词是施事性的，DP hann 在 Spec,VoiceP 中合并，正如希伯来语的图形反身也是施事性的。

#figurebox("3.2", [(45) 的结构], [
#stree(([VoiceP], [DP#linebreak() #emph[hann]#linebreak() ‘he’#linebreak() #smallcaps[agent]#linebreak() #smallcaps[figure]], ([#h(0.6em) ], [Voice#linebreak() (assigns Agent)], ([#h(0.6em) ], ([v], [√#smallcaps[STROLL]], [v]), ([#emph[p]#text(size: 0.72em, baseline: -0.25em)[−D]], [#emph[p]#linebreak() (assigns Figure)], [PP#linebreak() #emph[inn] …])))), grow: 1.55, spread: 0.62, size: 8.2pt)
])

回到希伯来语，我们可以采纳这一提议，并为 #emph[niXYaZ] 中像 nixnas le-“进入”这样的动词给出 (46) 中的推导，其中 p−D 在语义上引入图形，但在句法上不引入论元。

#exitem("46", [#sublist[#subitem("a", [#gloss((([oren], [#emph[nixnas]], [la-xeder.]), ([Oren], [entered.#smallcaps[MID]], [to.the-room])), trans: [“Oren 走进了房间。”])])#subitem("b", [#treebox[#stree(([VoiceP#linebreak() λe∃s.#underline[Agent(Oren,e)] & #underline[Figure(Oren,s)] & in(s,room) & enter(e) & Causer(e,s)], [DP#linebreak() #emph[oren]], ([λxλe∃s.#underline[Agent(x,e)] & Figure(x,s) & in(s,room) & enter(e) & Causer(e,s)], [Voice#linebreak() λxλe.Agent(x,e)], ([vP#linebreak() λxλe∃s.#underline[Figure(x,s)] & #underline[in(s,room)] & enter(e) & Causer(e,s)], ([v#linebreak() λPλe∃s.P(s) & enter(e) & Causer(e,s)], [√kns], [v]), ([#emph[p]P#linebreak() λxλs.Figure(x,s) & #underline[in(s,room)]], [#emph[p]#text(size: 0.72em, baseline: -0.25em)[−D]#linebreak() λxλs.Figure(x,s)#linebreak() #emph[ni-]], [PP#linebreak() λs.in(s,room)])))))]])]])

在 (46) 中，pP 通过事件识别组合，vP 通过函数复合（参 Chung & Ladusaw 2004 的限制），VoiceP 再次通过事件识别组合。

这一配置的两个主要后果是：外部论元可以在 Spec,VoiceP 中合并，而必选的介词短语没有自己的主语。图形反身的概括现在可以推导出来：#emph[niXYaZ] 中的外部论元饱和一个本来无主语的介词的图形角色。在冰岛语中 Voice−D 有显性反映（Wood 2015: 第 3.2 节）而 p−D 无声；在希伯来语中两者都有形态支持。

有趣的是，尽管 p−D 禁止指示语，它仍然引入图形角色。在这一点上它类似于“自由变量”提议，即 Voice 在语义上引入 Agent 角色但在句法上没有指示语（Legate 2014; Akkus 2019）。

人们有理由想知道是否有其他论元可能在 vP 与 Voice 之间介入，从而饱和图形角色。高位应用词可能相关，但希伯来语被论证只有领属与格作为内部论元的低位应用词（Pylkkänen 2008: 46），这意味着 ApplP 太低，无法影响图形反身的推导。然而这些与格的受影响解读实际上暗示非作格动词的不同结构（Pylkkänen 2008: 59），其性质仍不清楚。一些想法见 Bar-Asher Siegal & Boneh (2015)、Bar-Asher Siegal & Boneh (2016)。

#subsec("3.4.2", [音系])

在希伯来语中，Voice−D 和 p−D 拼出相同：一个前缀（ni-）和相关词干元音，结果为 #emph[niXYaZ]。这不应该是偶然的。在第 3.5 节和第 7 章中我将回到这个想法：它们是同一个中心语 i\*，只是附着高度不同。

本节以关于线性化和中心语移位的扩展说明结束。我已论证 Voice−D 起始位置高，在 v 和词根之上，而 p−D 起始位置在它们之下。尽管附着位置不同，Voice−D 和 p−D 发音相同，都作为动词前缀并伴随某些元音调整。

#figurebox("3.3", [#emph[niXYaZ] 中带 Voice−D 的反使役], [
#stree(([TP], [T], ([VoiceP], [—], ([#h(0.6em) ], [Voice#text(size: 0.72em, baseline: -0.25em)[−D]#linebreak() #box(stroke: 0.5pt, inset: 2pt)[#emph[ni-]]], ([#h(0.6em) ], ([v], [√root], [v]), [DP])))), grow: 1.55, spread: 0.62, size: 8.2pt)
])

#figurebox("3.4", [#emph[niXYaZ] 中带 p−D 的图形反身], [
#stree(([TP], [DP], ([#h(0.6em) ], [T], ([VoiceP], [#strike[DP]], ([#h(0.6em) ], [Voice], ([#h(0.6em) ], ([v], [√root], [v]), ([#emph[p]P], [—], ([#h(0.6em) ], [#emph[p]#text(size: 0.72em, baseline: -0.25em)[−D]#linebreak() #box(stroke: 0.5pt, inset: 2pt)[#emph[ni-]]], ([PP], [P], [DP])))))))), grow: 1.55, spread: 0.62, size: 8.2pt)
])

图 3.3 中的词缀化不需要多说，因为结构可以直接线性化：一个形态音系循环把词根与 Voice 及相关元素组合，第二个循环附上前缀 T（第 2.3.3 节和 Kastner 2019）。由于语言的一般音系约束，T 上的音系材料最终可能成为后缀而非前缀（例如如果 T 纯粹是元音性的）。

这与 Shlonsky (1989) 和 Ritter (1995) 的理论不同，他们假设所有词缀化都来自动词的中心语移位，在沿句法树向上移动时“拾取”词缀（Pollock 1989），最终到达 T 上的时态词缀。

并非所有分析都假设希伯来语中 V 到达 T。根据 Borer (1995) 和 Landau (2006)，希伯来语 V 可能在省略和 VP 前置的情况下提升到 T，但在一般情况下不一定。对 Landau 而言，这种 V 到 T 的移位由 T 表达屈折特征的需要驱动，这些特征在希伯来语中出现于 T，但在其他语言中可能下移到 V 或通过英语的 do-支撑表达。使用 T 与 V 之间的一致关系实现词缀化，使 V 不必自己邻接到 T。

回到图 3.4，当我们试图把 p−D 线性化到词根与 T 之间时就会出现挑战。问题是 p−D 应当发音在与图 3.3 中 Voice−D 相同的位置。音系后果不止是一个体现形式需要放对位置：在 #emph[niXYaZ] 中前缀本身受 T 条件化；见表 3.11。

#tablebox("3.11", [p−D 的拼出受 T 条件化。], [
#table(
  columns: 5,
  align: (left, left, left, left, left,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  [a.], [T\[Past,], [3#smallcaps[SG.M]\]], [#strong[ni]-xnas], [‘he entered’],
  [b.], [T\[Fut,], [3#smallcaps[SG.M]\]], [#strong[ji]-kan#strong[e]s], [‘he will enter’],
  [c.], [T\[Past,], [2#smallcaps[SG.F]\]], [#strong[ni]-xnas-#strong[t]], [‘you.#smallcaps[F] entered’],
  [d.], [T\[Fut,], [2#smallcaps[SG.F]\]], [#strong[ti]-kans-#strong[i]], [‘you.#smallcaps[F] will enter’],
  table.hline(stroke: 0.75pt),
)
], size: 9pt)

在當前理论的假设下，p−D 需要与 T 局部相邻才能正确拼出其前缀并向词干添加元音。

标准中心语移位可以提升 p−D 并把它邻接到 v（或经由 v 到 Voice），得到正确的语素顺序。问题不是经验的而是概念的：三价理论中所有其他形态推导都不通过中心语移位，而是通过在显式音系约束下简单线性化结构来进行。这里我们将要求 p−D 提升（也许对 p 也是如此）。什么特征驱动这一移位？任何仅解释这一移位的特征都将是可疑的规定。但如果中心语移位更常见，那么复杂中心语是否会进一步提升到 Voice 再到 T？一个允许音系词直接从结构读取、同时也允许通过中心语移位构造音系词的理论……

推导中心语移位效应的尝试导致了各种提议，我在此无法比较。融合操作（Conflation，Hale & Keyser 2002; Harley 2013）只把补足语的音系邻接到其姐妹成分的音系上，类似于局部错位。这一操作可以视为纯粹音系的并入（Incorporation，Baker 1985; Baker 1988）。评价见 Rimell (2012: 第 2.5 节)。

另一个理论提议是把中心语移位视为剩余移位（Koopman & Szabolcsi 2000; Koopman 2005; Koopman 2015）。在这种路径中，所有词缀都是把其基础作为补足语的中心语。后缀被赋予 EPP 特征，把其补足语提升到 Spec，导致词缀拼出在词干右侧。要使这一提议成立，图 3.4 的结构需要改变，因为 p−D 作为前缀需要以 v+√root 作为补足语：\[p−D \[v \[v √root\] \[PP\]\]\]。但现在不清楚介词宾语 PP 出现在哪里。按假设 PP 是 p 的补足语；如果我们把它当作 v 的补足语，就会放弃小 p 假说，从而没有语素来拼出……

形态音系中对个体语素进行例外微调的另一种机制是局部错位（Local Dislocation，Embick & Noyer 2001）。该机制在拼出点交换两个相邻语素的线性顺序。假设局部错位在词汇插入之后适用；为阐述一致，我在 (47) 中保留句法标签。

#exitem("47", [#sublist[#subitem("a", [线性化结构：T-Voice-v-√root-p−D])#subitem("b", [局部错位：⇒ T-Voice-v-#emph[p−D-√root]])#subitem("c", [无声体现形式的剪除：⇒ T-p−D-√root])]])

归根结底，(47) 中的分析只是形式化了“p−D 是前缀”这一想法。

局部错位发生在词汇插入之后，因此 p−D 将无法被 T 正确条件化。相反，我可以假设 p−D 的实际词汇项是 i-，而 n- 前缀是 T 的部分体现形式；但一旦 √ACTION 像在 #emph[hitXaY̯eZ] 中那样介入两者之间，整个设置就陷入停滞：

#exitem("48", [T-Voice-√ACTION-v-p−D-√root])

这些替代方案都不特别令人满意。我假设中心语移位，暂止于此。

#sec("3.5", [插曲：从 #emph[niXYaZ] 到 #emph[hitXaY̯eZ]])

我们已经看到 #emph[niXYaZ] 中的动词形式原则上与内部和外部论元兼容，但不在同一个动词中（#emph[niXYaZ] 中没有及物动词）：

#exitem("49", [关于 #emph[niXYaZ] 的概括
#sublist[#subitem("a", [配置：动词出现在非宾格、被动和图形反身结构中，但从不出现于简单及物配置。])#subitem("b", [交替：有些动词是 #emph[XaYaZ] 中动词的反使役或被动版本。])]])

我提出存在两个不同的动词类别，它们共享同一形态。对于没有外部论元的非主动动词，我提出 Voice−D 阻止引入外部论元并触发 #emph[niXYaZ] 形态。对于带施事和必选 PP 补足语的图形反身，我主张 p−D 引入 PP 但不为介词提供自己的主语，同时触发 #emph[niXYaZ] 形态。这一分析属于一种论元结构观，它区分句法特征（如对指示语的要求）和语义角色（如对 Agent 或 Figure 的要求）。

按照 DM 的基本词根假说，没有任何推导是从 #emph[XaYaZ] 中的动词到 #emph[niXYaZ] 中的动词；三价提议比既有提议更具解释力（我相信如此，正如我在第 3.9 节具体主张的），这就支持这一假设。特别是，#emph[niXYaZ] 不是单一语素：它是一组相同的形态音系形式，掩盖着各种不同结构配置。

重要的是，特征 \[−D\] 既用于 Voice−D 也用于 p−D。我已经暗示过，#emph[niXYaZ] 中两个动词类别的唯一区别是 \[−D\] 特征的附着高度；换言之，Voice−D 和 p−D 是同一个中心语，只不过当它与 vP 组合时我们称之为 Voice−D，当它与 PP 组合时称之为 p−D。最近，Wood & Marantz (2017) 提出 Voice、Appl 和 p 等中心语确实是同一功能中心语的语境变体，他们称之为 i\*。在他们的观点中，“Voice”只是我们给以 vP 为补足语的 i\* 的名称，“高位 Appl”是我们给以 vP 为补足语且自身嵌入更高 i\* 的 i\* 的名称……

下一节重新引入上一章的施事性修饰成分 √ACTION，并探讨它与 Voice−D 的互动。其中一些互动更明显，如图形反身（√ACTION + p−D）；另一些需要我们略微调整对特定元素的理解，如反使役；还有一些更有趣，如反身动词。#emph[niXYaZ] 中没有反身动词。当前理论将为这些动词如何在 #emph[hitXaY̯eZ] 中出现提供“如何”的答案，也为为什么是 #emph[hitXaY̯eZ] 而不是 #emph[niXYaZ] 提供“为何”的答案：反身性要求一个客体（Voice−D），而它是施事性的（√ACTION）。总体上，一方面 #emph[XaYaZ] 与 #emph[heXYiZ] 之间、另一方面 #emph[XiY̯eZ] 与 #emph[hitXaY̯eZ] 之间存在平行性……

#sec("3.6", [#emph[hitXaY̯eZ]：描写性概括])

“强化中动”模板 #emph[hitXaY̯eZ] 传统上被视为反身模板。然而反身动词只占其中一小部分。我首先说明它如何像 #emph[niXYaZ] 一样容纳反使役和起始动词，但不容纳被动。然后我简要考察图形反身（出现在 #emph[niXYaZ] 和 #emph[hitXaY̯eZ] 两者中）以及真正的反身（只出现在这个模板中）。第 3.7 节把这些模式分析为第 2.5 节的修饰成分 √ACTION 与 Voice−D 或 p−D 的组合。

这个模板通常也被认为适合相互动词，但 Bar-Asher Siegal (2016) 表明相互化由与特定模板无关的策略允准；另见 Siloni (2012) 和 Poortman et al. (2018)。由于模板与相互动词之间的关系是间接的，我不在当前理论中讨论它们的地位。

#subsec("3.6.1", [非主动动词])

表 3.12 给出 #emph[hitXaY̯eZ] 中的几个非主动动词：a–c 行为反使役，d–f 行为起始。

#tablebox("3.12", [#emph[hitXaY̯eZ] 中非主动动词的例子], [
#table(
  columns: 6,
  align: (left, center, left, left, left, left,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  [], [词根], table.cell(colspan: 2)[#emph[XiY̯eZ] active], table.cell(colspan: 2)[#emph[hitXaY̯eZ] non-active],
  [a.], [√prk̯], [pirek], [“拆开”], [hitparek], [“散开”],
  [b.], [√ptsts], [potsets], [“引爆”], [hitpotsets], [“爆炸”],
  [c.], [√bʃl], [biʃel], [“煮”], [hitbaʃel], [“被煮熟”],
  [d.], [√’lf], table.cell(colspan: 2)[—], [hitalef], [“晕倒”],
  [e.], [√’tʃ], table.cell(colspan: 2)[—], [hitateʃ], [“打喷嚏”],
  [f.], [√’rk], table.cell(colspan: 2)[—], [hitarex], [“变长”],
  table.hline(stroke: 0.75pt),
)
], size: 9pt)

#emph[hitXaY̯eZ] 中的反使役与 #emph[XiY̯eZ] 中的使役交替：

#exitem("50", [#sublist[#subitem("a", [#gloss((([josi], [#emph[biʃel]], [marak.]), ([Yossi], [cooked.#smallcaps[INTNS]], [soup])), trans: [“Yossi 煮了一些汤。”])])#subitem("b", [#gloss((([ha-marak], [#emph[hitbaʃel]], [ba-ʃemeʃ.]), ([the-soup], [got.cooked.#smallcaps[INTNS.#smallcaps[MID]]], [in.the-sun])), trans: [“汤在阳光下煮好了。”])])]])

如预期，它们与施事取向状语和 by-短语不相容：

#exitem("51", [\* #gloss((([ha-tsamid], [#emph[hitparek]], [{~#strong[al-jedej]], [#strong[ha-tsoref]], [/], [#strong[be-mejomanut]~}]), ([the-bracelet], [dismantled.#smallcaps[INTNS.MID]], [by], [the-jeweler], [], [in-skill])), trans: [（字面义：“手镯被珠宝匠/熟练地拆开了”）])])

它们与“by itself”相容：

#exitem("52", [#gloss((([ha-tsamid], [#emph[hitparek]], [#strong[me-atsmo].]), ([the-bracelet], [dismantled.#smallcaps[INTNS.MID]], [from-itself])), trans: [“手镯自行散开了。”])])

如预期，它们也与前面引入的两个非宾格诊断相容：VS 次序 (53) 和领属与格 (54)。

#exitem("53", [#gloss((([#emph[hitpark-u]], [#strong[ʃloʃa]], [#strong[galgalim]], [be-ʃmone], [ba-boker.]), ([dismantled.#smallcaps[INTNS.MID]-#smallcaps[3PL]], [three], [wheels], [in-eight], [in.the-morning])), trans: [“早上八点有三个轮子散开了。”])])

#exitem("54", [#gloss((([#emph[hitparek]], [#strong[l-i]], [ha-ʃaon.]), ([dismantled.#smallcaps[INTNS.#smallcaps[MID]]], [to-me], [the-watch])), trans: [“我的手表坏了。”])])

在此语境下注意，把 #emph[hitXaY̯eZ] 中的反使役视为 #emph[XiY̯eZ] 中施事性及物动词的交替项，这一观点在以往论元结构研究中流行的一种构想下是出乎意料的。据称的概括是：去使役化只有在使役动词的外部论元在题元角色方面未指定时（即可以是致因）才可能发生（Levin & Rappaport Hovav 1995; Reinhart 2002）。如果 #emph[XiY̯eZ] 中的动词确实是施事性的，却仍能被去使役化为 #emph[hitXaY̯eZ] 中的反使役，那么这一概括就需要修正，但我在此不进行；相关工作和观点的综述见 Alexiadou et al. (2015: 52)。

继续到起始动词，它们的模式与反使役相同。它们与施事取向状语和 by-短语不相容：

#exitem("55", [#sublist[#subitem("a", [\* #gloss((([josi], [#emph[hitalef]], [#strong[al-jedej]], [#strong[ha-kosem]]), ([Yossi], [passed.out.#smallcaps[INTNS.#smallcaps[MID]]], [by], [the-magician])), trans: [（字面义：“Yossi 被魔术师晕倒”）])])#subitem("b", [?? #gloss((([josi], [#emph[hitalef]], [#strong[be-mejomanut]]), ([Yossi], [passed.out.#smallcaps[INTNS.#smallcaps[MID]]], [in-skill])), trans: [（字面义：“Yossi 熟练地晕倒”）])])]])

#exitem("56", [#sublist[#subitem("a", [#gloss((([sara], [#emph[hitatʃ-a]], [{#strong[me-ha-avak]], [/], [??#strong[be-xavana]}.]), ([Sarah], [sneezed.#smallcaps[INTNS.#smallcaps[MID]-F]], [#h(1em) from-the-dust], [], [#h(1em) on-purpose])), trans: [“Sarah 因为灰尘打了个喷嚏/??故意打了个喷嚏。”])])]])

它们与“by itself”相容，尽管对有生命论元这一点不那么明显：

#exitem("57", [#sublist[#subitem("a", [“我这次在以色列的访问原本应该比两周长一点，” #gloss((([aval], [#emph[hitarex]], [#strong[me-atsmo]], [od], [va-od.]), ([but], [lengthened.#smallcaps[INTNS.MID]], [from-itself], [more], [and-more])), trans: [“……但变得越来越长。”])])#subitem("b", [?? #gloss((([ha-kalb-a], [#emph[hitatʃ-a]], [#strong[me-atsma]]), ([the-dog-#smallcaps[F]], [sneezed.#smallcaps[INTNS.MID]-#smallcaps[F]], [from-herself])), trans: [（字面义：“那只狗无意中打了个喷嚏”）])])]])

它们通过非宾格诊断：

#exitem("58", [#gloss((([#emph[hitalf-u]], [#strong[ʃloʃa]], [#strong[xajalim]], [ba-hafgana.]), ([fainted.#smallcaps[INTNS.#smallcaps[MID]]-#smallcaps[3PL]], [three], [soldiers], [in.the-protest])), trans: [“抗议期间有三名士兵晕倒。”（Reinhart & Siloni 2005: 397）])])

#exitem("59", [#gloss((([#emph[hitarx-u]], [#strong[l-i]], [kol], [ha-bikurim.]), ([lengthened.#smallcaps[INTNS.MID]-#smallcaps[3PL]], [to-me], [all], [the-visits])), trans: [“我所有的访问都变长了。”])])

奇怪的是，#emph[hitXaY̯eZ] 中没有被动动词。没有动词可以带 by-短语获得被动解读，也无法得到与隐含施事相关的某些蕴含。#footnote[我怀疑用生造词做的 wug 测试也会显示这一点，但尚未尝试这种实验。Odelia Ahdout（p.c.）从她的综合数据库中注意到以下似乎确有被动解读的反例：hitstava“被命令”、hitbatsa/hitbatsea“被执行”、hitbakeʃ“被要求”、hitbaser“被告知”、hitkabel“被接收”，也许还有 hitbarex“被祝福”。如果这些是真正的反例，那么 #emph[hitXaY̯eZ] 中被动动词稀少也许没有结构性原因，尽管这一低比例仍应……]

#exitem("60", [\* #gloss((([ha-tsamid], [#emph[hitparek]], [kedej], [lekabel], [pitsuj], [me-ha-bituax]), ([the-bracelet], [dismantled.#smallcaps[INTNS.MID]], [in.order], [to.receive.#smallcaps[INTNS]], [compensation], [from-the-insurance])), trans: [（字面义：“手镯被拆开以领取保险金”）])])

基于贯穿本书使用的诊断，#emph[hitXaY̯eZ] 中的非主动动词可证明是非宾格的。

#subsec("3.6.2", [图形反身])

#emph[hitXaY̯eZ] 中的图形反身与施事取向状语相容。

#exitem("61", [#sublist[#subitem("a", [#gloss((([bjartur], [#emph[hiʃtaxel]], [(#strong[be-xavana])], [{~derex], [ha-kahal], [/], [la-xeder~}.]), ([Bjartur], [squeezed.#smallcaps[INTNS].#smallcaps[MID]], [in-purpose], [through], [the-crowd], [], [to.the-room])), trans: [“Bjartur 故意挤过人群/挤进房间。”])])#subitem("b", [#gloss((([ha-xatul], [#emph[hitnapel]], [al], [ha-regel], [ʃeli], [(#strong[be-zaam]).]), ([the-cat], [pounced.#smallcaps[INTNS].#smallcaps[MID]], [on], [the-foot], [mine], [in-wrath])), trans: [“猫生气地扑向我的脚。”])])]])

它们不通过非宾格诊断。

#exitem("62", [\# #gloss((([#emph[hitnapel]], [#strong[ha-xatul]], [al], [ha-regel], [ʃeli.]), ([pounced.#smallcaps[INTNS].#smallcaps[MID]], [the-cat], [on], [the-foot], [mine])), trans: [“一旦猫扑到我的脚上，然后……”（不表示：“猫生气地扑向我的脚。”）])])

#exitem("63", [\* #gloss((([ha-xatul], [#emph[hitnapel]], [#strong[la-mita]], [al], [ha-sadin]), ([the-cat], [pounced.#smallcaps[INTNS.MID]], [to.the-bed], [on], [the-sheet])), trans: [（字面义：“猫扑到床的床单上”）])])

与 #emph[niXYaZ] 中的图形反身一样，这些动词中许多表示有向运动事件 (64a)，但也有其他种类的活动，每一种都有其必选介词 (64b–c)。还必须承认，并非所有都具有真正施事性的意义 (64d)。#footnote[Siloni (2008) 声称 #emph[hitXaY̯eZ] 中存在简单非作格动词，但我对她所呈现的心理动词的看法是它们也要求 PP 补足语，例如 hitbajeʃ \*(me)-“对……害羞”。]

#exitem("64", [#sublist[#subitem("a", [#gloss((([bjartur], [#emph[hiʃtaxel]], [\*(derex], [ha-kahal], [/], [la-xeder).]), ([Bjartur], [squeezed.#smallcaps[INTNS].#smallcaps[MID]], [through], [the-crowd], [], [to.the-room])), trans: [“Bjartur 挤过人群/挤进房间。”])])#subitem("b", [#gloss((([ha-xatul], [#emph[hitnapel]], [\*(al], [ha-regel], [ʃeli).]), ([the-cat], [pounced.#smallcaps[INTNS].#smallcaps[MID]], [on], [the-foot], [mine])), trans: [“猫生气地扑向我的脚。”])])#subitem("c", [#gloss((([ahed], [#emph[hitmard-a]], [\*(neged], [ha-avlot).]), ([Ahed], [rebelled.#smallcaps[INTNS].#smallcaps[MID]-#smallcaps[F]], [against], [the-wrongs])), trans: [“Ahed 反抗恶行。”])])#subitem("d", [#gloss((([ha-melex], [#emph[hitmaker]], [\*(le-samim).]), ([the-king], [got.addicted.#smallcaps[INTNS.MID]], [to-drugs])), trans: [“国王染上了毒瘾。”])])]])

特别有趣的是，这些图形反身与真正的反身共享形态标记 #emph[hitXaY̯eZ]（后者在 #emph[niXYaZ] 中不存在）。接下来讨论这些。

#subsec("3.6.3", [反身动词])

我所说的反身动词是指 (65) 中的典型反身动词：

#exitem("65", [典型反身动词：(i) 一个单价动词，其 DP 内部论元 X 被同时解释为 Agent 和 Theme；(ii) 没有其他论元 Y（隐含或显性）能被解释为 Agent 或 Theme；(iii) 结构不涉及 himself 之类的代词性成分。])

(65) 中的定义把我们的讨论限制在带形态标记的反身，而非可以使用照应等其他策略的构式。如前所述，希伯来语中的反身动词只在 #emph[hitXaY̯eZ] 中 attest。(66) 中给出一些例子。

#exitem("66", [hitgaleax“给自己刮胡子”、hitraxets“给自己洗澡”、hitnagev“给自己擦干”、hitaper“给自己化妆”、hitnadev“自愿”。])

#emph[hitXaY̯eZ] 中的反身动词可能在 #emph[XiY̯eZ] 中有使役变体 (67)，也可能没有 (68)：

#exitem("67", [#sublist[#subitem("a", [#gloss((([jitsxak], [#emph[iper]], [et], [tomi.]), ([Yitzhak], [made.up.#smallcaps[INTNS]], [#smallcaps[ACC]], [Tommy])), trans: [“Yitzhak 给 Tommy 化妆。”])])#subitem("b", [#gloss((([tomi], [#emph[hitaper].]), ([Tommy], [made.up.#smallcaps[INTNS.#smallcaps[MID]]])), trans: [“Tommy 化了妆。”（\*“Tommy 被化了妆”）])])]])

#exitem("68", [#sublist[#subitem("a", [\*? #gloss((([jitsxak], [#emph[kileax]], [et], [tomi.]), ([Yitzhak], [√k̯lx.#smallcaps[INTNS]#(".")Past], [#smallcaps[ACC]], [Tommy])), trans: [（字面义：“Yitzhak 给 Tommy 洗了澡”）])])#subitem("b", [#gloss((([tomi], [#emph[hitkaleax].]), ([Tommy], [showered.#smallcaps[INTNS.#smallcaps[MID]]])), trans: [“Tommy 洗了澡。”（\*“Tommy 被洗了澡”）])])]])

在希伯来语中，(66) 那样的动词只可能在 #emph[hitXaY̯eZ] 中出现。反身动词在各种语言中常常造成谜题，因为这些情况下一个论元似乎承担两个题元角色：施事和受事。形态追踪这种配置的程度因语言而异。英语在 (69a–b) 之间没有形态差别，尽管解读明显不同。

#exitem("69", [#sublist[#subitem("a", [Dana 踢了。 ⇏ Dana 踢了自己。])#subitem("b", [Dana 刮了。 ⇒ Dana 刮了自己。])]])

虽然有些语言（如英语）在形态上不区分 shave 类动词和 kick 类动词，许多语言确实通过形态手段表达反身性。我将在第 3.7.1.2 节基于 Kastner (2017) 论证希伯来语的反身形态反映了施事性（√ACTION）与无独立外部论元（Voice−D）的内部组合。

跨语言来看，本章的 #emph[niXYaZ] 和 #emph[hitXaY̯eZ] 等模板让人想到罗曼语 SE、德语 sich、俄语 -sja 和希腊语非主动后缀 NACT 等非主动标记。跨语言工作表明这种标记常在反使役、起始、被动、中动、相互和反身之间同形（Geniušienẹ 1987; Klaiman 1991; Alexiadou & Doron 2012; Kastner & Zu 2017）。然而与法语等语言不同（se 可能在多种解读间有歧义），希伯来语中 #emph[hitXaY̯eZ] 对给定词根从不歧义。#footnote[一个可能反例见 Kastner (2017)：动词 hitnaka“清理干净”。]

#exitem("70", [#sublist[#subitem("a", [法语反身与相互动词，依 Labelle (2008: 839)：Les enfants se sont tous soigneusement lavés.（孩子们都仔细地互相洗了/给自己洗了。）【相互】“孩子们都仔细地互相洗了。”【反身】“孩子们都仔细地给自己洗了。”])#subitem("b", [法语中动（Labelle 2008: 835）：Cette robe se lave facilement.“这条裙子很容易洗。”])#subitem("c", [法语反使役（Labelle 2008: 835）：Le vase se brise.“花瓶碎了。”])#subitem("d", [希伯来语反身不是相互：luk ve-pjer hitlabʃ-u. (\*me-atsmam).“Luc 和 Pierre 穿好了衣服。”【仅反身】])]])

实施其余诊断，我们看到反身直接允许施事取向状语 (71)。

#exitem("71", [#gloss((([josi], [#emph[hitgaleax]], [{~#strong[be-mejomanut]], [/], [#strong[likrat]], [#strong[ha-reajon]~}.]), ([Yossi], [shaved.#smallcaps[INTNS].#smallcaps[MID]], [#h(1em) in-skill], [], [towards], [the-interview])), trans: [“Yossi 熟练地刮了胡子/为面试做准备。”])])

它们不允许“by itself”，对有生命论元这本来就已经降级，如我们在 (57b) 所见。

#exitem("72", [\* #gloss((([josi], [#emph[hitgaleax]], [#strong[me-atsmo]]), ([Yossi], [shaved.#smallcaps[INTNS].#smallcaps[MID]], [from-himself])), trans: [（字面义：“Yossi 的刮胡子发生在他身上”）])])

它们也不通过非宾格诊断。

#exitem("73", [VS 次序： \# #gloss((([#emph[hitkalx-u]], [#strong[ʃloʃa]], [#strong[xatulim]], [be-arba], [ba-boker.]), ([showered.#smallcaps[INTNS.#smallcaps[MID]]-#smallcaps[3PL]], [three], [cats], [in-four], [in.the-morning])), trans: [（字面义：“三只猫在凌晨四点给自己洗了澡。”）])])

#exitem("74", [领属与格： \# #gloss((([ʃloʃa], [xatulim], [#emph[hitkalx-u]], [#strong[l-i]], [be-arba], [ba-boker.]), ([three], [cats], [showered.#smallcaps[INTNS.#smallcaps[MID]]-#smallcaps[3PL]], [to-me], [in-four], [in.the-morning])), trans: [“三只猫在凌晨四点给自己洗了澡，我受到了不利影响。”（\#字面义：“我的三只猫在凌晨四点给自己洗了澡。”）])])

#exitem("75", [情节性复数： #gloss((([#emph[mitapr-im]], [ba-rexov,], [bo], [lirot!]), ([make.up.#smallcaps[INTNS.MID]-#smallcaps[PL.M]], [in.the-street], [come], [see])), trans: [“人们在街上化妆，快来看！”])])

总结 #emph[hitXaY̯eZ] 的经验概述，它在某些方面类似于 #emph[niXYaZ]，在另一些方面不同。它也造出反使役和起始（但没有被动）。它允许图形反身，也允许典型反身。我们从未看到——同样像 #emph[niXYaZ]——由主语、动词和直接宾语构成的简单及物构式：#footnote[一个显著反例是 hitstarex“需要”；见 Harves & Kayne (2012: 130fn16)。]

#exitem("76", [关于 #emph[hitXaY̯eZ] 的概括
#sublist[#subitem("a", [配置：动词出现在非宾格、图形反身和反身结构中，但不出现于简单及物配置。])#subitem("b", [交替：有些动词是 #emph[XiY̯eZ] 中动词的反使役或反身版本。])]])

一旦我们厘清 √ACTION 与 Voice−D 的组合，这一系列事实就可以得到解释。词根也起重要作用，如前所述，但数据的这一方面不在此深入讨论。

#sec("3.7", [向 \[−D\] 添加 √ACTION])

上述数据突显了反身动词的谜题：为什么它们在 #emph[hitXaY̯eZ] 中可能，而且只在 #emph[hitXaY̯eZ] 中可能？本节对上述现象提供分析，全都基于这样一个想法：这个模板在形态句法上（因而在形态音系上）最复杂。回顾 Kastner (2017) 的分析，我将提出反身和反使役共享非宾格结构，但词根以特定方式约束推导。反身动词被论证为非宾格句法（Voice−D）加上施事性修饰成分（√ACTION）以及特定的、自我取向的词汇语义的结果。对我们总体目的而言关键的一点是：反身解读来自 Voice……

第 3.7.1 节分析 √ACTION 与 Voice−D 的组合，产生非主动动词和反身。第 3.7.2 节通过图形反身的推导补全图景。

#subsec("3.7.1", [√ACTION + Voice−D])

#subsubsec("3.7.1.1", [非主动动词])

句法结构构建照常进行。我们通过推导 #emph[XiY̯eZ] 中的使役 pirek 与 #emph[hitXaY̯eZ] 中的反使役 hitparek 之间的交替来展示这一点。√ACTION 与 vP 的组合预测：由 \[√ACTION vP\] 表达的事件，如果合并 Voice 就可获得外部论元，如果合并 Voice−D 就没有。这正是我们所发现的；许多文献谈到 #emph[XiY̯eZ] 与 #emph[hitXaY̯eZ] 交替（Doron 2003、Arad 2005，以及许多先前工作和传统语法）。

#exitem("77", [#sublist[#subitem("a", [#treebox[核心 vP #stree(([vP], [√#smallcaps[ACTION]], ([vP], ([v], [√prk], [v]), [DP])))]])#subitem("b", [#treebox[pirek“拆开” #stree(([VoiceP], [DP\_2], ([#h(0.6em) ], [Voice], ([vP], [√#smallcaps[ACTION]], ([vP], ([v], [√prk], [v]), [DP\_1])))))]])#subitem("c", [#treebox[hitparek“散开” #stree(([VoiceP], [—], ([#h(0.6em) ], [Voice#text(size: 0.72em, baseline: -0.25em)[−D]], ([vP], [√#smallcaps[ACTION]], ([vP], ([v], [√prk], [v]), [DP])))))]])]])

与 √ACTION 相关的语义在 (78) 中重复：

#exitem("78", [⟦Voice⟧ =
#sublist[#subitem("a", [λP.P / — { √npl“√FALL”，√kpa“√FREEZE”，…… }])#subitem("b", [λxλe.Agent(x,e) 或 λxλe.Causer(x,e)])#subitem("c", [λxλe.Agent(x,e) / — √ACTION])]])

本节将看到 Voice−D 的两个异义项：一个是我们熟悉的恒等函数 (79c)，另一个是我们从 √ACTION 所预期的施事版本 (79a)。被动异义项 (79b) 为完整起见重列，但没有规则在 √ACTION 语境中调用它。

#exitem("79", [#sublist[#subitem("a", [⟦Voice−D⟧ ↔ λxλe.Agent(x,e) / — √ACTION])#subitem("b", [⟦Voice−D⟧ ↔ λPλe∃x.Agent(x,e) & P(e) / — {√rtsx“谋杀”，√’mr“说”，……}])#subitem("c", [⟦Voice−D⟧ ↔ λP\_⟨s,t⟩.P])]])

然而把各部分放在一起，我们发现并没有得到反使役（使役但非施事性）语义。(79) 中的解释不能是全部，因为 (79a) 直接蕴含 #emph[hitXaY̯eZ] 中动词的施事语义。

Kastner (2017) 提出 (80) 中的异义规则对像 √prk̯ 这样产生反使役的词根移除 √ACTION 的施事性要求。Kastner (2016)、Kastner (2017) 发展了一种词根观，根据它词根的词汇语义至少部分决定它是否会触发 (80) 中的规则。这一变化使所得动词 hitparek“散开”成为反使役，而不是像“把自己撕成碎片”这样的潜在反身。

#exitem("80", [⟦√ACTION⟧ → ∅ / Voice−D — {√XYZ | √XYZ ∈ √prk̯ ‘DISMANTLE’, √bʃl ‘COOK’, √ptsts ‘EXPLODE’, …}])

这一过程可以类比语义组件中的特征削减（ impoverishment，Bonet 1991; Noyer 1998；参 Nevins 2015）。

编码这一信息的另一种方式是直接把它写回 Voice 的指称中，如 (81)：

#exitem("81", [对 (79) 的补充（待弃）：⟦Voice−D⟧ = λP\_⟨s,t⟩.P / — √ACTION {√prk̯ ‘DISMANTLE’, √bʃl ‘COOK’, √ptsts ‘EXPLODE’, …}])

这里的问题是局部性：词根与 Voice−D 被 √ACTION 隔开。现有的语境异义理论坚持触发成分与异义项之间严格的线性邻接要求（Marantz 2013; Kastner 2016）。词根允准中心语这种远距离作用更像特征削减，而后者同样发生在距离之外。

非正式地总结：√ACTION 带来施事性要求，但它也离词根足够近，使得某些词根能够取消这一要求。这些词根与拆开、烹饪等他者取向事件有关可能并非偶然；关于这一点的进一步讨论见 Kastner (2017)。但无论形式分析如何，当前系统解释了为什么 #emph[hitXaY̯eZ] 中的反使役看起来像 #emph[XiY̯eZ] 中使役的去及物化版本：Voice−D 被加到常规 Voice 本应被加到的同一结构（vP）上。

反使役解释完后，除了第 3.3.2 节对 #emph[niXYaZ] 中起始的讨论之外，关于起始没有太多可说的。最后，被动也不会产生。这一行为由 (79) 中的规则捕捉，但并未被它们解释（我们完全可以写一条在 √ACTION 语境中生成 Voice−D 被动异义项的规则）。我目前没有更深入的解释。然而，回到 Voice−D 与 √ACTION 的简单组合，会引导我们理解反身。

#subsubsec("3.7.1.2", [反身])

反身分析背后的直觉如下：#emph[hitXaY̯eZ] 中的反身动词由带额外施事语义的非宾格结构组成。只有当内部论元被允许通过延迟饱和来饱和外部论元的语义函数时，这种组合才可能，正如这里形式化的那样。

图 3.5 中的结构和语义推导充实了 (82) 中反身动词的推导。

#exitem("82", [#gloss((([dani], [#emph[hitraxets].]), ([Danny], [washed.#smallcaps[INTNS.#smallcaps[MID]]])), trans: [“Danny 洗了（自己）。”])])

#figurebox("3.5", [(82) 的推导。†：T 的确切指称在此无关紧要。], [
#stree(([TP#linebreak() λe.#emph[wash] (e) & Theme(Danny,e) & #underline[Agent(Danny,e]) & Past(e)], [DP#linebreak() #emph[Dani]], ([λxλe.#emph[#emph[wash]] (e) & Theme(Danny,e) & Agent(x,e) & #underline[Past(e)]], [T#linebreak() λe.Past(e)#super[†]], ([VoiceP#linebreak() λxλe.#emph[wash] (e) & Theme(Danny,e) & Agent(x,e)], [—], ([λxλe.#emph[wash] (e) & Theme(Danny,e) & #underline[Agent(x,e)]], [Voice#text(size: 0.72em, baseline: -0.25em)[−D]#linebreak() λxλe.Agent(x,e)], ([#h(0.6em) ], [√#smallcaps[ACTION]], ([vP#linebreak() λe.#emph[wash] (e) & Theme(#underline[Danny],e)], ([v#linebreak() λxλe.#emph[wash] (e) & Theme(x,e)], [√rxts#linebreak() #smallcaps[WASH]], [v]), [DP])))))), grow: 1.55, spread: 0.62, size: 8.2pt)
])

论元 DP“Danny”起初是内部论元。在 Voice−D 的指示语中没有合并外部论元，结构照常构建。然而，由于句法要求（即 EPP），T 的指示语需要被填充。内部论元随后直接提升到 Spec,TP 以满足 EPP，核查句法特征，同时也通过延迟饱和满足 Voice−D 的 Agent 角色（第 3.4.1.2 节）。

这一推导的关键点是 VoiceP 节点和 Spec,TP：内部论元提升到 Spec,TP 后，推导就可以收敛。所得图景类似于 Spathas et al. (2015) 为希腊语某些反身动词所描绘的，其中施事性修饰成分 afto 与非主动 Voice 组合派生出反身解读；关于希腊语的更多细节见 Spathas et al. (2015) 或 Kastner (2017)。#footnote[√ACTION 不同于希腊语 afto，Voice−D 也不同于希腊语非主动 Voice，有若干方面我在此无法处理，留待以后参考。(i) 希腊语非主动在自然反身动词（wash）和自然分离动词（accuse/praise/destroy）中类似被动。(ii) afto 只在……]

与图形反身一样，人们有理由想知道 vP 与 TP 之间是否有其他材料介入、破坏这一推导。并且与图形反身一样，如果我们考虑应用词如何融入，就会发现领属与格的确切性质不清楚。如果我们把该构式当作及物的（因为有一个内部论元），领属与格是低位应用词，意味着 ApplP 太低而无法影响推导。无论如何，领有者 DP 从不提升出其应用词 PP 到 Spec,TP，否则会破坏这一推导。如果我们把该构式当作非作格的（一个带 Agent 角色的论元），那么与格的性质就不同……

比 TP 更小的小句呢？希伯来语的嵌入小句要么是带显性补足语（如 ʃe-“that”）的完整 CP，要么是不定式小句。希伯来语动词有不定式前缀 le-，大概拼出 T，表明 TP 层是完整的。

#exitem("83", [#gloss((([josi], [ratsa], [#emph[le-hitkaleax].]), ([Yossi], [wanted], [to-shower.#smallcaps[INTNS.MID]])), trans: [“Yossi 想洗个澡。”])])

这把我们留给了名词化。通常认为保留底层动词论元结构的名词化通过把名词化成分与动词性成分（这里是 VoiceP）合并而派生（如第 5.3 节所讨论）。在这种情况下确实没有嵌入的 T 层。

我可以想象两种情形，二者都有希望，但目前谁也不比谁更有说服力。第一种是如果 n 投射一个隐性 pro 作为外部论元，那么这个 DP 将能承担开放的 Agent 角色。#footnote[这是目前对名词化的标准假设，第 5.3 节会回顾。在 n 对 Agent 作存在封闭的理论中，根据关于 Spec,n 和组合语义的具体假设，推导仍可能成立。] 第二种只是一个预测：#emph[hitXaY̯eZ] 中的反身不应有有效的名词化。据我所知，这一主张此前未被提出，而根据几次非正式咨询，数据并不清楚：

#exitem("84", [#sublist[#subitem("a", [% #gloss((([#emph[hitgalxut-o]], [ʃel], [dani], [lemeʃex], [eser], [dakot], [hergiza], [otanu.]), ([shave.#smallcaps[INTNS.MID.NMLZ]-of], [of], [Danny], [during], [ten], [minutes], [annoyed.#smallcaps[CAUS]], [us])), trans: [（字面义：“Danny 洗十分钟澡让我们很烦”）])])#subitem("b", [% #gloss((([#emph[ha-histarkut]], [/], [#emph[ha-hitaprut]], [he-mejumenet], [ʃel], [ha-jeled.]), ([the-comb.#smallcaps[INTNS.MID.NMLZ]], [], [the-makeup.#smallcaps[INTNS.MID.NMLZ]], [the-skilled], [of], [the-boy])), trans: [（字面义：“男孩熟练的梳头/化妆”）])])]])

需要测试更大的一组动词才能完全理解这一模式。

另外，我一直把反身当作底层非宾格的，尽管它们通过施事性诊断而未通过非宾格诊断。问题是这些诊断到底诊断什么。假设施事性诊断本质上是语义的，与当前分析一致，因为 Agent 角色被饱和了（这就是被动通过这些测试的原因）。非宾格诊断更复杂：Kastner (2017) 总结的证据表明，领属与格的要求可能也是语义的，并进一步推测 VS 次序只在表层非宾格中获得（内部论元保持在低位；见 Levin & Rappaport Hovav 1995）。

总体而言，该分析展示了复杂结构（Voice−D 与 √ACTION）如何与复杂意义和复杂形态相关联。在意义方面，希伯来语中的反身并非来自专用的功能或词汇项。必须有某些因素的汇合才能派生反身解读。复杂结构由复杂形态追踪：#emph[hitXaY̯eZ] 中的动词有若干区别性形态音系属性，即前缀、不擦音化的词根中间辅音 Y̯，以及模板固有的词干元音。像 titnadev“她将自愿”这样的动词如下派生（见 Kastner 2019）：

#exitem("85", [#treebox[#stree(([TP], [#h(0.6em) ], ([#h(0.6em) ], ([T+Agr], [T#linebreak() \[Fut\]], [#smallcaps[3SG.F]#linebreak() #emph[t-]]), ([VoiceP], [—], ([#h(0.6em) ], [Voice#text(size: 0.72em, baseline: -0.25em)[−D]#linebreak() #emph[it-,a,e]], ([#h(0.6em) ], [√#smallcaps[ACTION]], ([#h(0.6em) ], ([v], [√ndv], [v]), [DP])))))))]])

#exitem("86", [词汇项：
#sublist[#subitem("a", [√ndv ↔ ndv])#subitem("b", [√ACTION ↔ \[−cont\]\_ACT / — { √XYZ | Y ∈ p, b, k }])#subitem("c", [Voice−D ↔ it,a,e / T\[Fut,3SG.F\] — √ACTION])#subitem("d", [3SG.F ↔ t / — T\[Fut\]])]])

#exitem("87", [音系：t + /it-a,e-ndv/ → t + \[it.na.dev\] → \[tit.na.dev\]])

#subsec("3.7.2", [√ACTION + p−D])

拼图的最后一块是 #emph[hitXaY̯eZ] 中的图形反身。至此很容易看出这一块放在哪里。图形反身 p−D 的语义由 √ACTION 的施事性要求增强。关于这些元素的语义和音系所说的一切仍然成立；图 3.6 给出例 (88) 的代表性推导。

#exitem("88", [#gloss((([bjartur], [#emph[hiʃtaxel]], [la-xeder.]), ([Bjartur], [squeezed.#smallcaps[INTNS.MID]], [to.the-room])), trans: [“Bjartur 挤进了房间。”])])

#figurebox("3.6", [(88) 的推导], [
#stree(([VoiceP#linebreak() λe∃s.#underline[Agent(Bjartur,e)] & #underline[Figure(Bjartur,s)] & in(s,room) & enter(e) & Causer(e,s)], [DP#linebreak() #emph[bjartur]], ([λxλe∃s.#underline[Agent(x,e)] & Figure(x,s) & in(s,room) & enter(e) & Causer(e,s)], [Voice#linebreak() λxλe.Agent(x,e)], ([vP], [√#smallcaps[ACTION]], ([vP#linebreak() λxλe∃s.#underline[Figure(x,s)] & #underline[in(s,room)] & enter(e) & Causer(e,s)], ([v#linebreak() λPλe∃s.P(s) & enter(e) & Causer(e,s)], [√ʃxl], [v]), ([#emph[p]P#linebreak() λxλs.Figure(x,s) & #underline[in(s,room)]], [#emph[p]#text(size: 0.72em, baseline: -0.25em)[−D]#linebreak() λxλs.Figure(x,s)#linebreak() #emph[ni-]], [PP#linebreak() λs.in(s,room)]))))), grow: 1.55, spread: 0.62, size: 8.2pt)
])

在结束本章分析部分后，我在第 3.8 节总结发现。第 3.9 节提及一些替代方案，随后给出更宏观的视角，说明这适合本书的何处。

#sec("3.8", [概括与主张总结])

关于 #emph[niXYaZ] 和 #emph[hitXaY̯eZ] 各自的概括在 (89–90) 中重复。

#exitem("89", [关于 #emph[niXYaZ] 的概括
#sublist[#subitem("a", [配置：动词出现在非宾格、被动和图形反身结构中，但从不出现于简单及物配置。])#subitem("b", [交替：有些动词是 #emph[XaYaZ] 中动词的反使役或被动版本。])]])

#exitem("90", [关于 #emph[hitXaY̯eZ] 的概括
#sublist[#subitem("a", [配置：动词出现在非宾格、图形反身和反身结构中，但不出现于简单及物配置。])#subitem("b", [交替：有些动词是 #emph[XiY̯eZ] 中动词的反使役或反身版本。])]])

然而记住，“模板”是对某些形态音系形式的描写性术语。传统观点认为模板是形态原语，具有自身统一的音系、句法和语义。本书的假设不同：动词在句法中构建，某些结构最终可能具有相似甚至相同的形态。但真正的区分在于句法结构（及其解释）。共享 #emph[niXYaZ] 模板的反使役和图形反身在句法上的关联不见得比共享后缀 -ed 的英语过去时动词和过去分词更多；也许那里有底层相似性，但需要论证。

总结表 3.13（重自导论部分）进行回顾。

#tablebox("3.13", [带 \[−D\] 的动词], [
#table(
  columns: 4,
  align: (left, left, center, center,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  table.cell(colspan: 2)[Construction], [#emph[niXYaZ]], [#emph[hitXaY̯eZ]],
  [Non-active], [反使役], [Voice−D], [√ACTION, Voice−D],
  [], [起始], [Voice−D], [√ACTION, Voice−D],
  [], [被动], [Voice−D], [—],
  [主动], [图形反身], [#emph[p]#text(size: 0.72em, baseline: -0.25em)[−D]], [√#smallcaps[ACTION], #emph[p]#text(size: 0.72em, baseline: -0.25em)[−D]],
  [反身], [反身], [—], [√ACTION, Voice−D],
  table.hline(stroke: 0.75pt),
)
], size: 9pt)

把 #emph[niXYaZ] 称为“被动”模板并不准确，把 #emph[hitXaY̯eZ] 称为“反身”模板也不准确。这些构式是可能的，但更重要的是产生它们的结构。此外，图形反身的存在已被记录和分析，为对表面相似的不及物形式作非统一分析提供了支持。

反身动词只出现在模板 #emph[hitXaY̯eZ] 中，这一事实此前没有得到任何形式分析。在本书提出的系统中，把 √ACTION 的施事性要求与 Voice−D 的单论元性结合起来就推导出这一模式。这一分析在形态中得到额外确认：√ACTION 和 Voice−D 的拼出都可见。

本章的分析对任何把模板视为独立语素的尝试以及其他分解性解释提出质疑。接下来挑战其中一些观点。

#sec("3.9", [讨论与展望])

三价 Voice 理论引导我们走向一种涌现的模板观：模板由功能中心语的组合产生。

闪米特语模板的传统处理是把它们视为独立的原子元素，即语素。这一脉络的当代工作涵盖差异极大的实现，包括 Arad (2003)、Arad (2005)，她把动词模板分解为 v 的风味、Voice 的拼出和变位类；Borer (2013)，对她而言不同模板是不同的“函项”；Aronoff (1994)、Aronoff (2007)，把模板等同于变位类；以及 Reinhart & Siloni (2005)、Schwarzwald (2008) 和 Laks (2011)、Laks (2014)，他们的词汇主义解释同样赋予动词模板语素地位。

就语素分析而言，一个总括性问题是：一个给定模板既没有确定性的句法，也没有确定性的语义。语素分析将不得不说 #emph[niXYaZ] 在非主动与图形反身解读之间有歧义，或者说 #emph[hitXaY̯eZ] 在反使役、图形反身和典型反身之间有三重歧义。由此产生两个关键问题：第一，这些模板中并非所有动词都有歧义；第二，现有解读是偶然的；模板本来完全可以像在及物和反身解读之间有歧义，但没有希伯来语模板具有这一属性。分解理论对……有原则性的解释。

下面用 #emph[XaYaZ] 中的及物动词、#emph[XiY̯eZ] 中的“强化”及物动词和 #emph[hitXaY̯eZ] 中的反使役动词之间的三元交替来例示这两种替代理论。相关数据如下：

#exitem("91", [#sublist[#subitem("a", [#gloss((([ha-martsa], [#emph[kav’]-a], [et], [moed], [ha-bxina.]), ([the-lecturer.#smallcaps[F]], [set.#smallcaps[SMPL]-#smallcaps[F]], [#smallcaps[ACC]], [date.of], [the-exam])), trans: [“讲师设定了考试日期。”])])#subitem("b", [#gloss((([eʃet], [roʃ], [ha-memʃala], [#emph[kib’]-a], [et], [maamad-a], [ba-xevra.]), ([wife.of], [head.of], [the-government], [set.#smallcaps[INTNS]-#smallcaps[F]], [#smallcaps[ACC]], [standing-hers], [in.the-society])), trans: [“总理的妻子巩固了她在社会上的地位。”])])#subitem("c", [#gloss((([maamad], [eʃet], [roʃ], [ha-memʃala], [#emph[hitkabea]], [ba-xevra.]), ([standing.of], [wife.of], [head.of], [the-government], [set.#smallcaps[INTNS.MID]], [in.the-society])), trans: [“总理妻子的社会地位被确立了。”])])]])

在三价理论中，这一三元交替建立在核心 vP 上。合并 Voice 得到简单及物动词 (92a)。把 √ACTION 附到 vP 上修改其语义 (92b)。合并 Voice−D 而非 Voice 得到反使役变体 (92c)。下面我用“EA”表示外部论元 DP，“IA”表示内部论元 DP，以避免歧义。

#exitem("92", [#sublist[#subitem("a", [#treebox[kava“设定”： #stree(([VoiceP], [EA], ([#h(0.6em) ], [Voice], ([vP], ([v], [√kb’], [v]), [IA]))))]])#subitem("b", [#treebox[kibea“巩固”： #stree(([VoiceP], [EA], ([#h(0.6em) ], [Voice], ([vP], [√#smallcaps[ACTION]], ([vP], ([v], [√kb’], [v]), [IA])))))]])#subitem("c", [#treebox[hitkabea“被巩固”： #stree(([VoiceP], [EA], ([#h(0.6em) ], [Voice#text(size: 0.72em, baseline: -0.25em)[−D]], ([vP], [√#smallcaps[ACTION]], ([vP], ([v], [√kb’], [v]), [IA])))))]])]])

#subsec("3.9.1", [分布式形态语义学（Doron 2003）])

在分解理论中，最明显的替代方案是 Doron (2003) 的形态语义系统，它是当前理论的直接前身。该系统首次识别出组合性地结合以构成希伯来语动词的基本非模板要素。例如，MIDDLE 中心语 μ 被用来派生“中动”模板 #emph[niXYaZ]，而我使用 Voice−D。

#subsubsec("3.9.1.1", [三元交替])

让我们看 (91) 中的交替如何派生。在这一理论中，词根提供基本语义并自己引入内部论元。小 v 引入外部论元和 Agent 角色（类似于我的 Voice）。这一组合产生 (93a)。中心语 intns 是 √ACTION 的灵感来源，修改事件并在尚无 Agent 角色时添加一个。这个中心语也拼出 #emph[XiY̯eZ]，如 (93b)。因此交替“发生”在很低的位置，即词根附着层面。用非主动中心语 mid 代替 v 移除了对 Agent 的要求，并与 intns 中心语一起拼出 #emph[hitXaY̯eZ] (93c)。注意内部论元现在合并得更晚。

#exitem("93", [#sublist[#subitem("a", [#treebox[kava“设定”： #stree(([#h(0.6em) ], [EA], ([#h(0.6em) ], [v], ([√kb’], [√kb’], [IA]))))]])#subitem("b", [#treebox[kibea“巩固”： #stree(([#h(0.6em) ], [EA], ([#h(0.6em) ], [v], ([#smallcaps[intns]], ([#h(0.6em) ], [#smallcaps[intns]], [√kb’]), [IA]))))]])#subitem("c", [#treebox[hitkabea“被巩固”： #stree(([#h(0.6em) ], [IA], ([#h(0.6em) ], [#smallcaps[mid]], ([#smallcaps[intns]], [#smallcaps[intns]], [√kb’]))))]])]])

重要的概念差异在于：我的元素是句法的，而 Doron (2003) 的元素可以刻画为形态语义的：每一个都有独特的语义角色，但什么调节论元的句法允准仍不清楚。Doron 式系统以语义为出发点，试图从功能中心语所表示的句法—语义原语到达模板。这样的系统遇到闪米特语形态学的基本问题：无法把音系直接映射到语义上。例如，使役动词没有唯一的形态音系体现形式。

#subsubsec("3.9.1.2", [额外问题])

在经验方面，更具体地说，形态语义理论没有直接处理图形反身，而是用 REFL 中心语派生所有反身解读。这是一个无用的形态句法构件，因为它本身无法区分图形反身、像“刮胡子”这样的反身动词和带照应词的构式“给自己刮胡子”。然而我们已经看到图形反身有特定的句法和语义特征，使它们区别于像 hitgaleax“他刮了胡子”这样的不及物反身（例如后者不要求甚至不允许介词短语补足语）。

当 Doron (2003: 60) 假设中心语 MID 为该词根指派 Agent 角色以派生 #emph[hitXaY̯eZ] 中的反身时，类似问题也出现了。这解释了为什么 histager“隐居”是施事性的，因而是反身的。然而，如果唯一相关的元素是 Voice−D 和词根，那么同一词根在 #emph[niXYaZ] 中的动词（那里我有 Voice−D 而 Doron 2003 有 MID）也被预测为施事性的。这一预期不正确：nisgar“关闭”是非宾格的。该分析几乎与这里呈现的分析互为镜像：我让 √ACTION 给带 Voice−D 的结构添加施事性，从而派生反身；形态语义解释则为某些词根调用添加的施事性，以绕过句法的方式导致错误预测。

虽然这个问题的每一部分都可以单独克服，但整个系统对 #emph[hitXaY̯eZ] 中动词的非宾格（反使役）和非作格（反身）特征说不出什么，因为它并不严格基于句法。因此我得出结论：“模板”是功能中心语以系统方式在句法中结合的副产品，这支持本书发展的一般系统。我们取得进展的地方在于把其中一个假设颠倒过来：原语具有严格的句法内容和灵活的语义内容，而不是严格的语义内容和不清楚的句法内容。

#subsec("3.9.2", [模板作为语素要素])

除 Doron (2003) 之外，与三价提议对比最明确的分析是 Arad (2003)、Arad (2005) 的基础性工作。与 Doron 的工作和当前提议不同，Arad (2005) 的工作试图收缩关于交替的一些结构承诺。

#subsubsec("3.9.2.1", [三元交替])

在句法上，Arad (2005) 的标准结构用词根、v 和 Voice 构建。动词化成分 v 另外有四种语义“风味”。模板在音系上分为 v 上的韵律骨架和 Voice 上的元音。为了容纳这些形态句法部件，需要若干额外假设。第一，词根选择它们出现的模板，因为给定词根可能特异性地只与某些模板出现（如当前理论）。第二，v 有四种句法风味：无标记、状态、起始和使役，以解释模板的论元结构相关特征。最后，为了指定哪些模板与哪些交替，Arad 必须规定变位类……

那么该理论所做的是使用两组附加符号指定拼出规则：给定风味的 v 拼出哪个模板，以及该变体参与哪个变位类。#footnote[Arad (2005: 227fn41) 声称附加符号在记法上等价于百科中的规则，允许它们解释大部分句法结构。] 下面重列一部分拼出规则，并突出与 (91) 中例子相关的规则（Arad 2005: 230–231）。每个块中先给出个体模板的规则，随后是变位类的规则。

#exitem("94", [Arad (2005) 中的分布式变位附加符号：])

使役 kava“设定”通过应用 (94a) 中的相关规则派生，该规则本质上允许词根出现在 #emph[XaYaZ] 中。#emph[XaYaZ] 与 #emph[XiY̯eZ] 之间的交替在该理论中被认为不够语法化而未被形式化，因此我们转向 kibea“巩固”与 hitkabea“被巩固”之间的交替。这是一种前者为使役、后者为反使役的交替，所以我们在 (94d) 中找到使役模板，在 (94b) 中找到反使役（“起始”）模板。二者在变位类 4 中配对。使用正确的 v 风味和正确的变位类确保只产生有据可查的模板解读。例如，#emph[XiY̯eZ] 或 #emph[hitXaY̯eZ] 中没有状态动词，因为状态 v 只有插入 #emph[XaYaZ] 的规则。

由于这项工作的目标是减少系统所编码的概括量，技术结果是恰当的。然而这确实意味着该理论最终得到的功能结构并不决定论元结构，而只是与它相关，不像当前路径。此外，大部分句法工作由 v 的风味承担，但它们没有独特拼出，这引出一个问题：除了解释变位类本身之外，它们是否有任何独立动机。几乎可以说，这种希伯来语理论按设计就不容易适应任何非闪米特语的形态。

#subsubsec("3.9.2.2", [额外问题])

句法解释和词汇主义解释都需要规定只有一部分词根（或词干）允准反身派生。这里的问题在于模板的地位。模板的语素路径的一般问题是：一个给定模板根本没有确定性的句法或语义，正如前两章反复看到的那样。甚至可以把 Arad (2005: 197) 和 Borer (2013: 564) 解读为在推测配置路径（如当前理论）可能比基于特征或函项的路径更可行。就反身的处理而言，语素解释最多只能规定 #emph[hitXaY̯eZ] 是反身动词的模板。

#subsec("3.9.3", [结论])

本章考察了希伯来语中一系列数据和构式，有些熟悉有些新，并基于“动词模板不是原子形态元素”这一前提提供分析。相反，三价 Voice 理论使我们能够区分未指定 Voice 与 Voice−D，以及它们与核心 vP 的关系。以中心语上的特征来思考使我们能够使用 p−D，而希伯来语和其他语言的数据表明存在一个部分词汇、部分功能的元素 √ACTION。

这里提出的问题类型如下：如果 #emph[hitXaY̯eZ] 只是形态原语（Reinhart & Siloni 2005），为什么它是唯一允许反身动词的模板？为什么它应有复杂形态？如果 #emph[niXYaZ] 是形态原语，它如何同时允许非主动和主动构式？这些事实在当前分解观下都能得到合理解释，其中功能中心语在句法中构建动词。于是某些关联可以得到解释：例如 #emph[hitXaY̯eZ] 在形态音系和语义上都复杂，或者反身和反使役似乎共享基础。这里发展的系统提供的答案基于语法其他地方也需要的功能中心语……

下一章我进一步发展该系统，以类似本章和前一章的方式考察“使役”模板 #emph[heXYiZ] 和 Voice 的最后一个取值 Voice+D。
