#import "../template.typ": *

#chaptertitle(1, [Voice 的配价])

本书旨在提出一种关于论元结构交替的新理论：它以句法为根基，同时与音系和语义之间存在系统的接口。在概念层面，我的目标是论证一个特定的形式系统；在经验层面，我的目标是提供迄今为止对希伯来语动词形态学最全面的描写与分析，并且其形式假设尽可能接近非闪米特语研究中的假设。我们首先来看希伯来语为何有趣（第 1.1 节），以及它为何持续挑战既有解释（第 1.2 节），然后再概述本书的提议——三价 Voice（第 1.3–1.4 节）。

#sec("1.1", [识别谜题])

在现代希伯来语的动词系统中，动词以七种形态#smallcaps[模板]之一出现。这些模板列于 (1) 中，是本书的主要研究对象。稍后我会详细说明确切的记法问题以及如何理解这些形式；目前只需知道：词根辅音可以替换占位符 X、Y 和 Z。传统上模板以引用形式给出：第三人称、阳性单数、过去时。

#exitem("1", [#sublist[#subitem("a", [#emph[XaYaZ]])#subitem("b", [#emph[niXYaZ]])#subitem("c", [#emph[XiY̯eZ]])#subitem("d", [#emph[hitXaY̯eZ]])#subitem("e", [#emph[heXYiZ]])#subitem("f", [#emph[XuYaZ]])#subitem("g", [#emph[huXYaZ]])]])

关于这些模板，最重要的一点是：它们很容易根据形态音系形式辨认出来（尽管我也提供了注释以防万一），而且它们#emph[往往]带有#emph[某种]意义。厘清“往往”和“某种”的本质，是我的主要分析任务。

#subsec("1.1.1", [闪米特语形态学的两个问题])

由于我们的理论兴趣在于论元结构交替，我们可以从那里开始。下面的例子展示了三个不同的动词，它们共享同一个词根，我将其记作 √ktb。总体而言，可以看出这些动词在某种意义上都与“书写”有关。第一个是 #emph[XaYaZ] 模板中的简单及物动词：

#exitem("2", [及物 #emph[XaYaZ] #gloss((([ha-talmidim], [#emph[katv-u]], [et], [ha-nosim.]), ([the-students], [wrote-#smallcaps[PL]], [#smallcaps[ACC]], [the-topics])), trans: [“学生们把题目写了下来。”])])

第二个是 #emph[niXYaZ] 中的非主动变体，即 (3)；我们用它来表达 (2) 的反使役或被动版本。

#exitem("3", [非主动（中被动）#emph[niXYaZ] #gloss((([ha-xiburim], [#emph[nixtev-u]], [(al-jedej], [ha-talmidim).]), ([the-essays], [were.written-#smallcaps[PL]], [by], [the-students])), trans: [“这些文章（被学生们）写好了。”])])

第三个是 #emph[heXYiZ] 中的使役版本，即 (4)。

#exitem("4", [使役 #emph[heXYiZ] #gloss((([ha-mora], [#emph[hextiv-a]], [(la-talmidim)], [et], [reʃimat], [ha-nosim.]), ([the-teacher], [dictated-#smallcaps[3SG.F]], [to.the-students], [#smallcaps[ACC]], [list.of], [the-topics])), trans: [“老师（向学生们）口述了题目清单。”])])

如果语言就是这个样子，那么这个系统就不会那么令人困惑了。当我们意识到 #emph[XaYaZ] 中的动词并不总是像 (2) 那样及物，#emph[niXYaZ] 中的动词并不总是像 (3) 那样非主动，而 #emph[heXYiZ] 中的动词也并不总是像 (4) 那样为使役时，分析上的问题就开始累积；反例见 (5)。

#exitem("5", [#sublist[#subitem("a", [#emph[XaYaZ] 中的非宾格动词： #gloss((([ha-bakbuk], [#emph[kafa]], [ba-makpi.]), ([the-bottle], [froze], [in.the-freezer])), trans: [“瓶子在冷冻室里冻住了。”])])#subitem("b", [#emph[niXYaZ] 中的非作格动词： #gloss((([josi], [#emph[nixnas]], [la-xeder], [be-bitaxon.]), ([Yossi], [entered], [to.the-room], [in-security])), trans: [“约西自信地走进了房间。”])])#subitem("c", [#emph[heXYiZ] 中的非作格动词： #gloss((([marsel], [#emph[heezin]], [be-savlanut.]), ([Marcel], [listened], [in-patience])), trans: [“马塞尔耐心地听着。”])])]])

尽管如此，重要的是这种疯狂之中也有某种规律。并非任何模板都可以与任何句法或语义构式相关联。某些配置——非宾格、及物、反身等等——只能与某些模板共现。这就是闪米特语形态学的#emph[第一个问题]：一个给定模板与哪些句法结构和语义解读相关联，为什么？

此外，我们有时可以观察到像 (2–4) 那样的交替。某些模板与一些模板交替，但不与另一些交替。因此，闪米特语形态学的#emph[第二个问题]是：一个给定模板与哪些模板交替，为什么？

诚然，还有第三个问题：我们如何判断哪个意义由哪个词根允准？那个问题值得单独写一部专著，不过我会在全书各处指出研究它的可能路径。

我相信，一旦我们放弃把“模板”视为某种形态原语的观点，这些问题的答案就能找到。我在此提议把模板分解为句法中的功能中心语，这种分解能够同时处理上述两个问题。这意味着我们需要认真面对“什么是交替”以及“论元结构如何产生”。

#subsec("1.1.2", [论元结构])

当代论元结构理论常常以“反使役交替”为出发点：及物动词（#smallcaps[使役]）与其不及物对应词（#smallcaps[反使役]）之间处于某种由形态介导的关系。在有些语言中，例如 (6) 中的英语，两个动词在形态标记上没有差别。在另一些语言中，占主导地位的情形是反使役变体中出现反身代词，如 (7) 中的德语。还有一些语言的反使役变体具有特定的非主动形态标记，例如 (8) 中的某些希腊语动词。其他语言则属于上述类型学类别中的一种或多种。

#exitem("6", [#sublist[#subitem("a", [Meg #emph[打开了]门。（使役）])#subitem("b", [门#emph[开了]。（反使役）])]])

#exitem("7", [德语
#sublist[#subitem("a", [#gloss((([Florian], [öffnete], [die], [Tür.]), ([Florian], [opened], [the], [door])), trans: [“Florian 打开了门。”], note: [（使役）])])#subitem("b", [#gloss((([Die], [Tür], [öffnete], [#emph[sich].]), ([the], [door], [opened], [#smallcaps[REFL]])), trans: [“门开了。”], note: [（反使役）])])]])

#exitem("8", [希腊语
#sublist[#subitem("a", [#gloss((([o], [Giorgos], [#emph[ekapse]], [ti], [supa.]), ([the], [Giorgos], [burned], [the], [soup])), trans: [“Giorgos 把汤烧糊了。”], note: [（使役）])])#subitem("b", [#gloss((([i], [supa], [#emph[kaike].]), ([the], [soup], [burned.#smallcaps[NACT]])), trans: [“汤烧糊了。”], note: [（反使役）])])]])

在其他语言中可以观察到“使役交替”，即使役变体带有标记。(9) 中的日语对例即是如此（转写与注释依 Oseki 2017: 3）。

#exitem("9", [日语
#sublist[#subitem("a", [#gloss((([John-ga], [ringo-o], [koor-#emph[as]-ta.]), ([John-#smallcaps[NOM]], [apple-#smallcaps[ACC]], [freeze-#smallcaps[CAUS]-#smallcaps[Past]])), trans: [“John 把苹果冻住了。”], note: [（使役）])])#subitem("b", [#gloss((([Ringo-ga], [koor-ta.]), ([apple-#smallcaps[NOM]], [freeze-#smallcaps[Past]])), trans: [“苹果冻上了。”], note: [（反使役）])])]])

围绕这些看似简单的模式，产生了各种句法与语义问题，其中许多已在 Haspelmath (1993)、Levin & Rappaport Hovav (1995)、Schäfer (2008)、Koontz-Garboden (2009) 和 Alexiadou et al. (2015) 等有影响的研究中得到探讨：不同变体上出现什么样的形态标记？是否可以说其中一个由另一个派生而来，还是两者共享同一个基础？在跨语言上，哪些谓词被标记为使役或反使役？

语言内部和语言之间的变异程度都相当大。然而，大多数论元结构研究都是通过形态相对简单的黏着语来考察句法—语义接口的这一方面的。诚然，这些语言每一门都为我们理解论元结构贡献良多：英语的可变交替揭示了哪些谓词可能以何种方式被标记（Haspelmath 1993; Levin & Rappaport Hovav 1995; Koontz-Garboden 2009）；法语、德语和西班牙语的交替涉及附着化、约束和一致等诸多方面（Labelle 2008; Schäfer 2008; Cuervo 2014）；希腊语的交替显示至少一类谓词具有一致的形态标记（Alexiadou & Doron 2012; Alexiadou et al. 2015）；而近期关于冰岛语的工作进一步指出了论元结构交替与形态过程相关联的多种方式（Wood 2014; Wood 2015; Wood 2016）。但这一路研究有一个缺点：这些语言通常只表现出二元的形态区分，甚至没有区分：要么使役变体有标记，要么反使役变体有标记（或者两者都无标记，如可变交替）。三元标记则是一个即使在一些更大规模的类型学调查中也依然存在的挑战（Haspelmath 1993; Arad 2005）。

#subsec("1.1.3", [解决两个问题])

指导我分析的直觉来自 Schäfer (2008)、Alexiadou et al. (2015) 及相关工作：这些交替其实根本不是交替。语法并不是从起始形式派生出使役形式，也不是从及物形式派生出反使役形式。实际上发生的事情是：两种解读都由一个核心结构（技术上说是一个 vP）派生而来，该结构在语义上带有使役成分。如果我们添加一个外部论元，就得到及物/使役动词；如果不添加，我们只是保留基本事件，从而得到一个反使役动词。

本书提供了一种在希伯来语中实现同一思路的方式。当然，我绝不是第一个提出模板应当被分解的人。Maya Arad 和 Edit Doron 都对我们理解这些问题做出了开创性贡献。但 Arad (2005) 一方面需要承认系统的特异性，另一方面又需要编码交替，因而左右为难；结果，该理论不得不引入变位类才能充分描写存在哪些交替。Doron (2003) 通过为构成模板的成分提供组合语义学而绕开了这个问题，但结果是交替只能在其语义层面讨论，而无法在形态或句法层面讨论。我提出的则是一种从当代句法假设中直接得到交替的途径。

两个问题按如下方式处理。通过构建特定的句法结构，我们能够容易地解释一个给定结构会产生哪些句法配置和语义解读，以及该结构如何被拼出；这种拼出就是我们所说的模板。我不去理清形式与意义之间的多对多映射，而是把一个结构确定性地映射到形式和意义，从而解决第一个问题。通过采纳“核心 vP 携带动词基本意义”的观点，我们可以在其上叠加额外中心语，调控外部论元的引入。大部分工作由引入外部论元的 Voice 中心语完成。这解决了第二个问题。一个技术性创新在于 Voice 可能携带的句法特征 \[$±$D\]，这正是 Voice 的“配价”。不过我们很快就会谈到这一点。

本书第一部分由针对不同模板的个案研究组成，它们共同构成三价 Voice 理论。第二部分由两章组成，把该理论置于当代理论争论之中。

本章余下部分的安排如下：第 1.2 节概述希伯来语形态学，包括对传统观点的简要说明。第 1.3 节介绍我的理论的形式假设，第 1.4 节则概述理论本身。

#sec("1.2", [传统描写与基本概括])

#subsec("1.2.1", [初学者所需的希伯来语形态学])

关于希伯来语，首先要指出的是：并非所有形态都是非黏着的。例如，一致关系可以由前缀和后缀构成，同时还伴随词干的非黏着变化。#emph[XaYaZ] 中动词 katav“写”的将来时词形表见表 1.1。词干元音要么是 /o/，要么是 /e/，取决于动词是否带后缀；除此之外，所有一致信息都是词缀性的。

#tablebox("1.1", [希伯来语动词中的黏着词缀法], [
#table(
  columns: 3,
  align: (left, left, left,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  [人称/性], [#smallcaps[SG]], [#smallcaps[PL]],
  [1], [#strong[e-]xtov], [#strong[ni-]xtov],
  [2#smallcaps[M]], [#strong[ti-]xtov], [#strong[ti-]xtev#strong[-u]],
  [2#smallcaps[F]], [#strong[ti-]xtev#strong[-i]], [#strong[ti-]xtev#strong[-u]],
  [3#smallcaps[M]], [#strong[ji-]xtov], [#strong[ji-]xtev#strong[-u]],
  [3#smallcaps[F]], [#strong[ti-]xtov], [#strong[ji-]xtev#strong[-u]],
  table.hline(stroke: 0.75pt),
)
], size: 9pt)

我在这里不直接讨论这一区分，因为我的主要兴趣在题元领域内，即 VoiceP。总体而言，树中某一高度及其“以上”的句法材料以词缀而非非黏着方式拼出，这并不令人意外；关于这一跨闪米特语的问题，参见 Harbour (2008) 与 Kastner & Tucker (submitted) 的进一步讨论。

尽管如此，语言学家和非专业人士常常发现，要理解闪米特语围绕“词根”和“模式”构建的独特形态系统，往往令人挠头。现代希伯来语的许多早期使用者自己也曾如此：这门语言在 19 世纪末由一群大多并非闪米特语母语者的人复兴，但它仍然保留了其古典前身的闪米特语形态。鉴于本书研究的是希伯来语的动词系统，我将反复提到词根和模板（后者也称为“模式”“度量”“形式”和 binyanim），把它们作为动词的两个主要成分。我把“模板”一词保留给七种系统性的动词形式，而把“模式”用于名词和形容词形式。据我所知，只要希伯来语和其他闪米特语的动词系统有所记载，这些传统术语就一直被使用。Ussishkin (2000) 提到若干把词根和模板作为系统组成部分的希伯来语研究，包括 Gesenius (1813/1919)——也许是评价最高的圣经希伯来语语法——以及 Bopp (1826)、Ewald (1827)、Harris (1941) 和 Chomsky (1951)。对于阿拉伯语，他提到 de Sacy (1810) 作为众多直接指涉词根和模板的早期著作之一。

据 Borer (2013: 563fn) 所述（她本人引用 Owens 1988），早在 8 世纪，巴士拉和库法的传统阿拉伯语语法学家就已经在争论词根的性质。转向更晚近的著作，我们还可以加上 Rosén (1977)、Berman (1978)、Bolozky (1978)、Bolozky (1999) 和 Ravid (1990) 的基础性贡献，它们都依赖词根和模板作为描写性概念。我无法在这里充分公正地对待关于希伯来语的庞大现代文献，其中许多以希伯来语发表。感兴趣的读者可以参阅 Yehoshua Blau、Reuven Mirkin、Uzzi Ornan 和 Haim Rosén 等人的著作。

为了看清这个系统传统上如何被构想，我们先看形式，再看意义。(5) 中的动词都以第三人称阳性单数过去时——即引用形式——给出。一个给定形式在各时态和人称/数/性特征上的实际变位是完全可以预测的，表 1.2 对 #emph[XiY̯eZ] 模板的展示即是一例（Kastner 2019 考察的某些词汇特异性除外）。也就是说，尽管一个给定动词的意义不能一下子被完全猜出，其形态音系形式却是可预测的。再次注意，一致材料大多是词缀性的。

#tablebox("1.2", [#emph[XiY̯eZ] 中的时态与一致标记], [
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
  [1#smallcaps[SG]], table.cell(colspan: 2)[XiY̯aZ-ti], [me-XaY̯eZ], [me-XaY̯eZ-et], table.cell(colspan: 2)[je-XaY̯eZ],
  [1#smallcaps[PL]], table.cell(colspan: 2)[XiY̯aZ-nu], [me-XaY̯Z-im], [me-XaY̯Z-ot], table.cell(colspan: 2)[ne-XaY̯eZ],
  [2#smallcaps[SG]], [XiY̯aZ-ta], [XiY̯aZ-t], [me-XaY̯eZ], [me-XaY̯eZ-et], [te-XaY̯eZ], [te-XaY̯Z-i],
  [2#smallcaps[PL]], table.cell(colspan: 2)[XiY̯aZ-tem], [me-XaY̯Z-im], [me-XaY̯Z-ot], table.cell(colspan: 2)[te-XaY̯Z-u],
  [3#smallcaps[SG]], [XiY̯eZ], [XiY̯Z-a], [me-XaY̯eZ], [me-XaY̯eZ-et], [je-XaY̯eZ], [te-XaY̯eZ],
  [3#smallcaps[PL]], table.cell(colspan: 2)[XiY̯Z-u], [me-XaY̯Z-im], [me-XaY̯Z-ot], table.cell(colspan: 2)[je-XaY̯Z-u],
  table.hline(stroke: 0.75pt),
)
], size: 8.3pt)

至于意义，我们可以从 Schwarzwald (1981) 的论文以及表 1.3 对七个模板的传统分类开始。#footnote[七是经典数目，但关于设立新模板的理由，参见 Schwarzwald (2016)。]

#tablebox("1.3", [希伯来语模板的朴素分类（Schwarzwald 1981: 131）], [
#table(
  columns: 7,
  align: (left, center, center, left, left, left, left,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  [], [主动], [被动], [], [], [], [],
  [简单], [#emph[XaYaZ]], [#emph[niXYaZ]], [√sgr], [#emph[sagar]], [#emph[nisgar]], [“关闭”],
  [强化], [#emph[XiY̯eZ]], [#emph[XuYaZ]], [√tpl], [#emph[tipel]], [#emph[tupal]], [“处理”],
  [使役], [#emph[heXYiZ]], [#emph[huXYaZ]], [√kns], [#emph[hexnis]], [#emph[huxnas]], [“插入”],
  [Reflexive/recip.], table.cell(colspan: 2)[#emph[hitXaY̯eZ]], [√xbk̯], table.cell(colspan: 2)[#emph[hitxabek]], [“拥抱”],
  table.hline(stroke: 0.75pt),
)
], size: 8.3pt)

正如 Schwarzwald 本人立刻指出的那样，这种分类具有误导性。模板之间的关系（论元结构交替）并不总是可预测的，而且大多数模板都有表 1.3 所列之外的额外意义。例如，我们几乎无法预测与“写下”有关的词根 √rʃm 在某个给定模板中实例化时会是什么意思。在简单模板 #emph[XaYaZ] 中，我们把 √rʃm 的辅音代入 X、Y、Z，得到 raʃam“写下了”。在中模板 #emph[niXYaZ] 中，nirʃam le- 意为“报名参加”，这与表 1.3 把 #emph[niXYaZ] 描述为“简单被动”相抵触。在强化中模板 #emph[hitXaY̯eZ] 中，hitraʃem me- 意为“对……留下印象”，这与表 1.3 把 #emph[hitXaY̯eZ] 描述为“反身或相互”相抵触。

表中唯一完全可以预测的单元格是两个被动模板 #emph[XuYaZ]（强化被动）和 #emph[huXYaZ]（使役被动）。其他模板对可能意义的限制方式一直难以精确刻画。这又把我们带回到开头提到的两个必须处理的基本问题：

#mylist(([一个给定模板可能有哪些解读（为什么）？], [一个给定模板与哪些模板交替（为什么）？]), numbered: false)

在本书第一部分中，我们将看到，该系统的句法和语义仍然可以在一个受约束的形态句法理论内分析。我将明确说明每个模板的独特贡献是什么，以及这种贡献如何在句法中产生。然后我们就能够确定词根在为一个给定模板中的动词选择不同可能意义时所起的作用。

#subsec("1.2.2", [该系统的传统生成语法处理])

在进入本书正题之前，我想先回顾一些关于闪米特语形态学的早期生成语法工作。这也有助于为后面与替代性解释的直接比较铺路。我的目标不是提供一部观念史；关于那一点，参见 Kastner & Tucker (submitted)。

在一系列开创性著作中，John McCarthy 提出了一个纯粹音系学的闪米特语形态学解释，主要针对阿拉伯语（McCarthy 1979; McCarthy 1981; McCarthy 1989; McCarthy & Prince 1990）。他最初的贡献在于把闪米特语动词分为三个“平面”或“层级”：CV 骨架（辅音和元音槽位）、词根（辅音）和旋律（各个元音）。通过把元音置于一个独立层级，McCarthy 的理论使元音能够独立于词根或骨架被操作。这一理论之美在于，它允许把三个形态元素分离到三个音系层级上：词根（辅音的身份）、模板（CV 骨架的形式）以及额外的屈折或派生信息（元音的身份）。

当前的工作把焦点转向 CV 骨架和旋律的性质。McCarthy 的方法并未试图模拟不同模板语义之间的关系——即论元结构交替。要兼顾这些关系，就需要稍微改变视角。与 McCarthy (1981) 一样，我相信辅音词根位于词库的核心。但与那种理论不同，我不设定独立的 CV 骨架，也不把韵律本身赋予语素地位。骨架将是功能中心语如何发音并由语言的一般音系调节的副产品。例如，并不存在一个给出 takattab“被写下”的骨架 CVCVCCVC（阿拉伯语）（McCarthy 1981: 392）：会有一个前缀 ta-、若干拼出 Voice 的元音、拼出额外中心语的重叠，而这些不同音段的组织将以满足音系的方式推进，而无需诉诸骨架这类韵律原语。此外，每个语素都将有与之相关联的显式句法和语义。

还有若干捕捉到本书重要概括的研究值得提及。Berman (1978) 的开创性工作强调了模板的半可预测性质。特别是 Berman (1978: 第 3 章) 指出，词根与模板的组合既不完全规则，也不完全特异。相反，她提出了一条“词汇冗余”原则来调节该系统。根据这一理论，每个词根在某个模板中有一个“基本形式”，其他形式由之派生。然而该理论并未形式化模板之间的关系，而是对每个词根任意选取一个作为“基本形式”，其余作为派生形式。尽管如此，Berman 对希伯来语形态中规则性与不规则性的清晰描写，为 Doron (2003)、Arad (2005)、Borer (2013) 以及本书等后续工作奠定了基础。

除了分析词根和模板的句法与语义特征的工作之外，其他研究者关注的是该系统的形态音系属性。由 Bat-El (1989)、Bat-El (1994) 以及 Ussishkin (1999)、Ussishkin (2000)、Ussishkin (2005) 在一系列著作中发展出的研究纲领——Ussishkin (2000) 至少部分归功于 Horvath (1981)——否认词根作为独立语素的存在。相反，所有动词都是通过表面形式之间的音系操作彼此派生，而不是从底层词根派生。这一观点的句法—语义方面由 Reinhart & Siloni (2005) 和 Laks (2011)、Laks (2013)、Laks (2014)、Laks (2018) 发展。我把这一想法称为“基于词干的路径”，并在相关处简要批评它；如果不存在把模板视为形态句法原语的一贯方式，那么这种观点的立足点就很少。更尖锐的反驳见 Kastner (2017)、Kastner (2019)，更广阔的视角见 Kastner & Tucker (submitted)。

甚至在基于词干的路径成形之前，其他闪米特语学者就探索过一种偏离传统描写的闪米特语系统理念。Schwarzwald (1973) 怀疑词根和模板的生产力，早期提出了频率效应对不同模板解读的影响。按照这种观点，只有语言中的高频动词才表现出可靠的模板间交替。这些动词引导我们作为分析者去设定模板之间的关系，但当人们考察较低频的动词时，透明的交替就不太可能成立。与抛弃词根、依赖模板作为形态原语的基于词干假说不同，Schwarzwald (1973) 的提议保留了词根，却把模板降到形态音系的边缘：在语法中显著，但在句法中不起作用。虽然这种早期无模板构想颇为有趣，但面对 wug 研究——说话者用生造词在模板之间生成论元结构交替（Berman 1993; Moore-Cantwell 2013）——它无法维持。

在文献中占有特殊地位的是 Doron (2003)、Doron (2015) 和 Arad (2003)、Arad (2005)。前面我已经提到这些理论的某些特征，随着讨论推进，我们还会更深入地回到它们。

最后，从阿拉伯语研究（得益于 Ussishkin 2000 的有用综述）中挑出几项：Darden (1992) 提出了一个试图不用动词模板的埃及阿拉伯语分析；McOmber (1995) 发展了一个类似 McCarthy (1981) 的基于中缀的系统，其中关键地指涉语素边界；Ratcliffe (1997)、Ratcliffe (1998) 试图通过限制 CV 骨架并把更多现象处理为中缀化来改进 McCarthy & Prince (1990)。不过让我们回到当前的研究。

#subsec("1.2.3", [数据与记法])

我用变量 X、Y、Z 表示三辅音词根：√XYZ。本书很少讨论多于三个辅音的词根，但记法并不依赖这一点。Ehrenfeld (2012) 整理了希伯来语动词形式数据库，标注了词根与模板；考察该数据库中的词根可以发现，在总共 1,876 个词根中，有 311 个四辅音词根和三个五辅音词根#footnote[√xntrʃ“胡说”，√snxrn“同步”和 √flrtt“调情”。]。我改编了这个数据库以供自己使用，并在全书中引用它。Ahdout (in prep) 进一步为该数据库的部分内容标注了与论元结构相关的附加信息；她的部分发现也在本书中引用。其他数据，尤其是例子和生产性判断，依赖我自己的直觉、已发表文献和在线资源。

第 2.4 节将讨论，希伯来语有一个相当能产的元音后擦音化过程，作用于 /b/、/k/、/p/，分别把它们变为 \[v\]、\[x\]、\[f\]。这一过程在某些动词模板中受到阻断；为了标记这种阻断，我借用非音节化附加符号，把它放在词根中间辅音下方：Y̯。这一记法可见于 #emph[XiY̯eZ] 和 #emph[hitXaY̯eZ] 模板，在这两个模板中这种阻断成立。同样的记法也用于从不擦音化的音段：k̯。

转写使用国际音标，并作以下修改：

#mylist(([“e”表示 /ɛ/ 和 /ə/。], [“g”表示 /ɡ/。], [“o”表示 /ɔ/。], [“r”表示 /ʁ/。], [“x”表示 /χ/。], [撇号 ’ 表示喉塞音。]), numbered: false)

这些改动纯粹出于方便。句法文献常用“š”或“S”表示 /ʃ/，用“c”表示 /ts/。两种情况下我都更愿意保留 IPA 转写“ʃ”和“ts”。必要时用尖音符标记重音，如“á”。删除的元音用尖括号“〈〉”括住。

我的记法还包含一些偏离标准形式之处；这些大概只有已经熟悉该语言的读者才会感兴趣。

模板 #emph[heXYiZ] 在文献中通常写作 h#strong[iXYiZ]，带有 /i/-/i/ 元音模式。然而当代说话者使用 /ɛ/（Trachtman 2016），因此我通篇转写为“e”。反过来，词首 /h/ 在口语中通常脱落，但我保留它，理由有二：第一，一些年长说话者和某些社会语言群体（常是被边缘化的群体）仍发出 /h/（参 Schwarzwald 1981; Gafter 2014）；第二，词首 h- 应能帮助非闪米特语读者把这个模板与其他模板区分开来。

喉塞音在口语中常常脱落（Enguehard & Faust 2018）。我通常省略它们，但有时保留撇号，以区分原本同音的形式，例如 hefria“他打扰了”$∼$hefri#strong[’a]“她打扰了”。

在呈现动词词形表时，我包含两个次标准形式。第一人称单数将来时通常加前缀 a- 或 e-，例如 e-xtov“我将写”。然而当代用法把“第一人称单数将来时”与“第三人称阳性单数将来时”合并：je-daber“我/他将说话”。在给出词形表时我同时列出两种形式。最后，当代用法在过去时和将来时动词中不再区分阳性复数与阴性复数形式。传统的阴性复数词尾已被废弃，转而与阳性复数形式合并。

在希伯来语注释中，为了可读性，‘ACC’用于直接宾语标记 et，‘of’用于构成状态名词的中心语。在转引文献中的例子时，我为了保持一致而修改了原转写。

最后，我谨慎地把“构式”（construction）一词用作非正式、描写性或前理论的术语。例如，“使役构式”并不蕴含任何特定分析，而只是一个方便的标签。相反，我用“结构”或“配置”表示底层句法，例如非宾格配置。把这些杂务处理完后，我们回到理论路径。

#sec("1.3", [架构假设])

由于我的目标是解释该系统的句法、语义和音系行为，我必须明确说明自己在这三方面的假设。但由于重点是句法以及它如何在逻辑形式（LF）和音系形式（PF）上馈送解释，我在这里把概述分为句法和接口两部分。

#subsec("1.3.1", [句法])

我假设在最简方案框架（Chomsky 1995）内采用主流版本的分布式形态学（DM, Halle & Marantz 1993）。这意味着所有句法和形态对象都在句法中构建；没有独立的构词语法模块。词库的传统工作被分配给句法、语义和音系：句法根据句法限制、特征、机制等，通过语素的合并（Merge）构建二元结构。传统意义上的“词”在这里最少由一个不带句法语类的抽象词根，以及三个功能中心语之一构成：形容词用 a，名词用 n，动词用 v（Marantz 2001; Arad 2003）。因此动词短语的核心如下所示，其中词根修饰 v，内部论元是 v 的补足语。

#exitem("10", [#treebox[#stree(([vP], ([v], [√root], [v]), [DP]))]])

句法结构在拼出点（Spell-Out）被移交到接口，由两个组件分别解释。LF 计算意义，PF 计算（形态）音系。拼出是循环进行的，即在构建起一定规模的结构之后进行。三个归类中心语就是这样一个拼出域（Arad 2003; Embick 2010; Marantz 2013; Anagnostopoulou & Samioti 2014）。Voice 中心语（见下文）划出另一个域。

词汇信息存储在通常所说的百科（Encyclopedia）中，那是一个定义模糊的特异性信息仓库。就我们对百科的理解而言，我们假设它是按词根组织的（Harley 2014）。

这一架构意味着不存在（严格意义上的）词干、（严格意义上的）词形表或（严格意义上的）词。这些都不是系统的原语。有些是附带现象（如词形表），有些则可以更准确地被指定为音系/韵律词或形态词，取决于定义（Embick & Noyer 2001; Gouskova 2019）；无论如何，这个定义将依据句法或音系，而不是独立的形态学术语。

本书不会为这些假设中的任何一个辩护，但就结果具有说服力而言，它们为这些假设提供了自然支持，并反对基于词干（基于词）的理论。下面给出一些更细的细节。

#subsubsec("1.3.1.1", [什么是 Voice？])

在当前的新戴维森主义传统中，论元结构理论对句法中的内部论元和外部论元采取了一种特定的思考方式，这在很大程度上基于 Marantz (1984) 观察到、并由 Kratzer (1996) 讨论的解释不对称性。谓词的客体（theme）或受事（patient）在 vP 内部作为 v 的补足语生成。#footnote[当代分解理论没有“大 V”词汇动词 V，也没有词汇形容词 A 和名词 N。此外，内部论元是否最终如各种路径那样处于 Spec,VP/Spec,vP，在这里无关紧要（Johnson 1991; Alexiadou & Schäfer 2011）。] 施事在一个更高功能中心语的指示语中引入，该中心语以 vP 作为自己的补足语。自 Kratzer (1996) 以来，通常把这个中心语称为 Voice，并将它与宾格允准联系起来，从而把它等同于 Chomsky (1995) 的使役“小 v”。基本内容见 (11)，略微修改自 Kratzer (1996: 121)。这里调用的相关组合函数是功能应用（Functional Application）和事件识别（Event Identification）。本书后面还会用到谓词修饰（Predicate Modification）；可参见 Wood (2015) 的易懂介绍。我省略了论元的语义类型。

#exitem("11", [#sublist[#subitem("a", [Mittie 喂了狗。])#subitem("b", [#treebox[#stree(([VoiceP#linebreak() λe.Agent(Mittie, e) & feed(the dog, e)#linebreak() (by Functional Application)], [DP#linebreak() #emph[Mittie]], ([λxλe.Agent(x,e) & feed(the dog, e)#linebreak() (by Event Identification)], [Voice#linebreak() λxλe.Agent(x,e)], ([vP#linebreak() λe.feed(the dog, e)#linebreak() (by Functional Application)], ([v#linebreak() λxλe.feed(x,e)], [√#smallcaps[FEED]], [v]), [DP#linebreak() #emph[the dog]]))))]])]])

我想在这里强调两个要点，作为进入三价理论的引子。第一，这一最初表述并未就施事与致因（例如环境、无生命物体或自然力）之间的结构差异作出任何断言。虽然已有一些尝试在两者之间划出结构差异——至少对某些心理谓词而言（Belletti & Rizzi 1988; Harley & Stone 2013）——但我和论元结构研究的大多数一道，并不作这种程度的断言（Alexiadou et al. 2015: 7）。对我而言，施事是致因的一个子集，但这一差异是语义的，而非句法的。这意味着外部论元位置（Spec,VoiceP）应当同时兼容施事和致因，但某些额外成分可能只强制产生更窄的施事性解读。我们将在第 2.4.1 节看到这一点。当施事与致因的差异变得重要时，我会明确指出。无论如何，这一架构不把传统题元角色当作论元结构的原语。

第二点是，作为一个功能中心语，Voice 可能带有不同的特征。原则上，由于它在指示语中允准 DP，它应当带有 EPP 特征 \[D\]（Chomsky 1995）。一旦我们接受它带有该特征，就可以开始追问它还能有哪些别的特征，以及这些特征是否可能在推导过程中被核查。近期大量论元结构工作探讨了 Voice 上 \[$±$D\] 特征的可能取值，以及 \[$±$D\] 的理论刻画；这些问题将在本书理论深入展开后，于第 6 章和第 7.3 节直接讨论。有一种近期路径特别重要，我接下来介绍它。

#subsubsec("1.3.1.2", [分层])

论元结构讨论中一个反复出现的问题涉及（反）使役交替的派生方向。对于像 (12) 这样的交替，及物版本是由不及物版本通过使役化派生的，还是不及物变体由及物版本通过反使役化派生的？

#exitem("12", [#sublist[#subitem("a", [Mary 打破了花瓶。])#subitem("b", [花瓶破了。])]])

在针对及物性交替的分层路径中，Alexiadou et al. (2015) 总结了一系列理由，认为严格说来两个答案都不对。他们提出两种变体共享同一个基础：一个最小 vP（13a），包含动词（已动词化的词根）和内部论元。两种变体的差别在于：及物变体 (13b) 随后由额外的功能材料（Voice）添加外部论元。#footnote[有标记的反使役带有自己的 Voice 层，但仍具有反使役的句法和语义，这同样是因为核心 vP 才是事件的所在。我们将在第 3 章讨论这一点，并在第 6 章回顾分层路径的具体实现。]

#exitem("13", [#treebox[#stree(([vP], [#emph[broke]], [#emph[the vase]])) #stree(([VoiceP], [#emph[John]], ([#h(0.6em) ], [Voice], ([vP], [#emph[broke]], [#emph[the vase]]))))]])

这一观点解释了关于该交替的一系列事实，主要是：不存在由形态在各语言中标记出来的专属派生方向。也就是说，有些语言标记及物变体，另一些标记不及物变体，有时同一语言中两种变体都有标记（正如我们在希伯来语中已经看到的）。尽管关于哪些动词或词根以何种方式被标记还有很多可说的（Haspelmath 1993; Levin & Rappaport Hovav 1995; Arad 2005），但语法本身并不强制从一种词干类型派生另一种。

除了形态学上的理由，Alexiadou et al. (2015) 还提供了一系列论证，表明 vP 的核心使役成分即使在反使役变体中也存在。例如，使役与反使役在事件结构上没有差别，这表明施事和致因并不是在与状态变化分离的事件中引入的。此外，(14) 中的致因 PP 可与反使役共现，而施事则不能，这表明即使没有外部论元，致因也可以发生。重要的是，使役成分并不是简单地由介词 from 引入的（Alexiadou et al. 2006: 30; Alexiadou et al. 2006: 30; Alexiadou et al. 2015: 30）。

#exitem("14", [#sublist[#subitem("a", [花枯萎了 {因为高温 / 因为园丁}。])#subitem("b", [窗户裂了 {因为压力 / 因为工人}。])]])

总之，虽然存在一个使役核心，真正的致因论元只能由额外结构引入：要么在原因 PP 中，要么作为更高投射中的外部论元。可以说，这是一个额外的层。Voice 正是使这一层成为可能的功能中心语，既在句法上允准 Spec,VoiceP，又在语义上打开 Agent 函数。英语的使役交替用这些术语就可以很容易地解释。

#subsec("1.3.2", [接口])

当句法结构被拼出时，它在 LF（语义）和 PF（音系）上被解释。三价路径与其他当前工作共享一种关于所谓句法自主性的看法（Marantz 2013; Wood 2015; Wood & Marantz 2017; Myler 2017）。本质上，语法（句法）可以自由生成不同的句法结构，只要这些结构满足内在的句法要求（例如格允准或特征赋值）。然后句法对象仍必须在拼出点由接口解释，此时可以说接口既解释又“过滤”输出。在 LF 上语义组合可能收敛也可能不收敛，在 PF 上音系计算可能产生也可能不产生最优候选。两种情况下我们都可能预期某些跨语言变异。

组合语义学直接推进（主要操作是上文提到的功能应用和事件识别），线性化、韵律化及音系评估也是如此。关于语义组合的更多细节，参见 Wood (2015) 或 Myler (2016) 的导论章节。虽然我反复提到 Agent 这类语义角色，但我并不假设题元角色是系统的原语。音系计算可以用优选论（Prince & Smolensky 1993/2004）实现，正如 Kastner (2019) 所做的那样。以下是其他可能需要进一步说明的要点。

#subsubsec("1.3.2.1", [词根])

我根据音系来个体化词根（例如 √ktb 和 √arrive），但更准确地说，应把它们视为指向音系和语义信息的指针（Harley 2014; Faust 2016; Kastner 2019）。不过为方便起见，我将使用音系简写。

尽管词根在决定词义方面起着关键作用，我在这里无法提供一种词根意义理论。并非每个词根都能出现在每个模板中，这意味着词根必须以某种方式允准它所组合的功能中心语（Harley & Noyer 2000）。具体如何发生则留待模糊。大概这种允准应当类似于：英语中像 √murder 这样的词根需要 Voice，而像 √arrive 这样的词根则不允准 Voice。

词根挑出跨形式共享的意义这一想法同样不会被形式化。在交替情形下讨论共享意义，我会相对从容。在第 2.4 节和第 4.4 节中，我会讨论共享意义稍难确定的案例。这两点都不是希伯来语在 DM 这类基于词根的路径中所独有的（二者都要求更严肃地介入词汇语义学文献），但由于该形态系统的性质，它们在希伯来语中显得更为突出。

有必要更深入地考察“一个词根横跨若干模板”的想法。考虑 (15) 中的 √pk̯d。人们或许能在这个词根的用法中找到某种“计数”或“巡查”的一般语义概念，但这些交替绝非显而易见。

#exitem("15", [#sublist[#subitem("a", [#emph[XaYaZ]：pakad“命令”。])#subitem("b", [#emph[niXYaZ]：nifkad“缺席”。])#subitem("c", [#emph[XiY̯eZ]：piked“指挥”（另有被动形式 #emph[XuYaZ]）。])#subitem("d", [#emph[heXYiZ]：hefkid“存放”（另有被动形式 #emph[huXYaZ]）。])#subitem("e", [#emph[hitXaY̯eZ]：hitpaked“结盟”“应征入伍”。])]])

若把名词形式也考虑进来，问题会加剧：pakid“职员”、mifkada“总部”、pikadon“存款”。因此，除了被动模板之外，模板并不向我们提供从音系形式（模板）到语义（词根解读）的确定性映射。

所以问题在于，(15) 中的动词是否确实共享同一个词根。例如，可以论证 (15a,b,c,e) 以及名词“总部”共享一个与军事概念有关的词根，而 (15d) 以及名词“职员”和“存款”则来自一个与金融概念有关的同音词根。有若干理由可以反驳这一主张。第一，不存在“成对词”：如果我们面对的是两个词根，不妨称为 √pk̯d\_1 和 √pk̯d\_2，那么每一个都应当能够实例化任何模板。但 hefkid 只能表示“存放”，绝不能表示“安插进指挥系统”之类。该词根在该模板中的动词选择早已确定。第二，实验研究发现词根在其不同意义之间表现一致（Deutsch 2016; Deutsch et al. 2016; Deutsch & Kuperman 2018; Kastner et al. 2018），尽管这尚未成为共识（Moscoso del Prado Martín et al. 2005; Heller & Ben David 2015）。

#subsubsec("1.3.2.2", [语境异形])

语素是一个抽象元素，由一组句法特征构成（对词根而言，则由指向词汇信息的指针构成）。在 DM 中，语素在句法后的词汇插入（Vocabulary Insertion）过程中与其体现形式（exponent）即词汇项（Vocabulary Item）匹配。选择哪个体现形式取决于该语素所处的音系和句法环境（综述见 Bonet & Harbour 2012 与 Gouskova & Bobaljik submitted）。

一个语素可能有若干语境变体或异形体。例如，英语过去时标记有若干可能的体现形式，取决于它插入的音系环境。

#exitem("16", [#sublist[#subitem("a", [grade\[əd\]])#subitem("b", [jam\[d\]])#subitem("c", [jump\[t\]])]])

这可以形式化如下（无论默认形式是什么）：

#exitem("17", [T\[Past\] ↔ $cases("əd" & "/" "\[+cor –cont –son\]", "d" & "/" "\[+voice\]", "t" & )$])

英语定冠词也有两个由音系环境限定的语境异形体（但参 Gouskova et al. 2015; Pak 2016）。

#exitem("18", [#sublist[#subitem("a", [a dog])#subitem("b", [an apple])]])

类似地：

#exitem("19", [D\[−def\] ↔ $cases(#emph[ə] & "/" —  #"C", #emph[ən] & "/" —   #"V")$])

有些词根也会根据环境交替异形。这里的异形触发语境不是局部触发成分的音系特征，而是句法特征。

#exitem("20", [#sublist[#subitem("a", [go（今天）])#subitem("b", [went（昨天）])]])

#exitem("21", [go#footnote[这是出于说明目的的简化版本。要被拼出的元素应当类似 √go 加在动词化成分 v 的语境中，再加上 phi 特征。] ↔ $cases("go" & "/" — "\[PRS\]", "went" & "/" — "\[PAST\]")$])

形容词也是如此：

#exitem("22", [#sublist[#subitem("a", [good])#subitem("b", [better])#subitem("c", [best])]])

#exitem("23", [GOOD ↔ $cases("good" & "/" — "\[NORM\]", "better" & "/" — "\[CMPR\]", "best" & "/" — "\[SPRL\]")$])

当前许多理论家关注的问题是“—”的确切性质：它是线性邻接、句法邻接，还是别的什么？在以往工作中，我采纳了异形只能在显性元素的线性邻接下被触发的观点（Embick 2010; Marantz 2013）。这一假设有助于解释希伯来语中的一系列异形互动，正如我在 Kastner (2019) 中所论证的。其中一些观点会在后续章节提到——尤其是因为我认为当前分析作出了正确的预测——但讨论并不围绕它们展开。

在我的形式分析中，我将假设词干元音拼出 Voice，词缀拼出更高层的材料（这可视为循环拼出直接导致的镜像原则效应；Baker 1985; Muysken 1988; Wallace 2013; Zukoff 2017; Kastner 2019）。或者，我们也可以假设一个分离的 Theme 节点在句法后从 Voice 投射（“发芽”）（Oltra Massuet 1999; Embick 2010）；Agr（基于 phi 特征的一致后缀）同样如此，无论它位于 T 上还是从 T 发芽而来。但为简单起见，我将把词干元音表示为 Voice 的显性拼出，把一致表示为联合的 T+Agr 中心语的拼出。

#subsubsec("1.3.2.3", [语境异义])

语境异形现象已得到相当充分的理解，即便其确切机制仍有争论。一个只在近来才开始通行的类似概念是语境异义（contextual allosemy）。其想法相同：一个语素可能有若干种解释在 PF 上竞争插入，这就是异形；一个语素也可能有若干种解释在 LF 上竞争插入，这就是异义。近期讨论见 Wood & Marantz (2017) 和 Myler & Marantz (submitted)。

Kratzer (1996) 提出 Voice 为事件性引入 Agent 角色 (24)，而 Holder 为状态引入 Holder 角色 (25)。

#exitem("24", [喂狗：
#sublist[#subitem("a", [⟦喂狗⟧ = λe.feed(the dog,e)])#subitem("b", [⟦Voice⟧ = λxλe.Agent(x,e)])#subitem("c", [⟦Voice 喂狗⟧ = λxλe.Agent(x,e) & feed(the dog,e)])]])

#exitem("25", [拥有狗：
#sublist[#subitem("a", [⟦拥有狗⟧ = λs.own(the dog,e)])#subitem("b", [⟦Holder⟧ = λxλs.Holder(x,s)])#subitem("c", [⟦Holder 拥有狗⟧ = λxλs.Holder(x,s) & own(the dog,e)])]])

然而没有任何东西迫使 Voice 和 Holder 成为独立中心语；事实上，鉴于它们的句法和形态完全相同，那样反而会令人惊讶。正如 Wood (2015) 所解释的，我们完全可以假定 Voice 有两个语境异义项：一个在与动态事件组合时使用，另一个在与静态事件组合时使用，即 (26)。

#exitem("26", [⟦Voice⟧ ↔ $cases("λxλe.Agent(x,e)" & "/" — "(eventuality)", "λxλs.Holder(x,s)" & "/" — "(state)")$])

这里的语境纯粹是语义的，这正合宜，因为我们现在处于 LF。

我在本书中广泛使用这一形式系统来编码功能中心语的语义。也可以考虑另一种做法：存在大量与 Voice 和 Holder 类似的同音中心语。我看不出采纳这种视角的理由，尤其考虑到语境异义如此自然地契合三价框架。现在我们可以概述这一框架如何解决希伯来语的谜题。

#sec("1.4", [系统概览])

回顾需要解释的事实，所有模板都可以沿着两个轴来描述：它们兼容的解读范围，以及它们参与的典型交替。

我们已经看到，及物动词既存在于 #emph[XaYaZ] 也存在于 #emph[heXYiZ]，非宾格动词存在于 #emph[niXYaZ]。然而及物动词也存在于 #emph[XiY̯eZ]（27a），反使役动词也存在于 #emph[hitXaY̯eZ]（27b）。所以句法配置并不蕴含某个给定模板。

#exitem("27", [#sublist[#subitem("a", [#emph[XiY̯eZ] 中的及物动词：biʃel“煮”（而非 #emph[XaYaZ] 的 \*baʃal）])#subitem("b", [#emph[hitXaY̯eZ] 中的反使役动词：hitparek“散架”（而非 #emph[niXYaZ] 的 \*nifrak）])]])

反过来，一个给定模板也并不总是蕴含某个句法配置。甚至 #emph[niXYaZ] 也出现在某些非作格动词上（28a），而 #emph[hitXaY̯eZ] 不仅实例化 (27b) 中的反使役，还实例化 (28b) 中的反身动词。

#exitem("28", [#sublist[#subitem("a", [#emph[niXYaZ] 中的非作格动词：nilxam“战斗”（非反使役）])#subitem("b", [#emph[hitXaY̯eZ] 中的反身动词：hitgaleax“刮胡子”（非反使役）])]])

本节作为导论的收尾，简化地概述整个系统可以如何理解。分析的第一方面（一个给定模板有哪些解读）主要通过 Voice 上的特征实现；第二方面（哪些模板构成交替）则通过层级句法结构实现。

#subsec("1.4.1", [简单交替])

我们可以从一个相当直观的交替开始，即我们在 (2–4) 中已经看到的那个。在这个近最小三元组中，某个给定词根（√ktb）明显具有三种不同种类的形态标记，即模板。再次说明，本书中的“模板”是一个描写性术语，而非形式术语。

#exitem("29", [#sublist[#subitem("a", [#emph[heXYiZ] 中的使役动词： #gloss((([fabjen], [#emph[hextiv-a]], [(la-talmidim)], [et], [reʃimat], [ha-nosim.]), ([Fabienne], [dictated-#smallcaps[F]], [to.the-students], [#smallcaps[ACC]], [list.of], [the-topics])), trans: [“Fabienne（向学生们）口述了题目清单。”])])#subitem("b", [#emph[XaYaZ] 中的及物动词： #gloss((([ha-talmidim], [#emph[katv-u]], [et], [ha-nosim.]), ([the-students], [wrote-#smallcaps[PL]], [#smallcaps[ACC]], [the-topics])), trans: [“学生们把题目写了下来。”])])#subitem("c", [#emph[niXYaZ] 中的反使役/中被动动词： #gloss((([ha-xiburim], [#emph[nixtev-u]], [(al-jedej], [ha-talmidim).]), ([the-essays], [were.written-#smallcaps[PL]], [by], [the-students])), trans: [“文章（被学生们）写好了。”])])]])

借助“外部论元由功能中心语 Voice 引入”这一想法，我提出 Voice 可以带有句法特征，具体而言是特征 \[$±$D\]。

#exitem("30", [三价 Voice
#sublist[#subitem("a", [Voice 与一个 \[$±$D\] 特征相关联，这意味着它可以被赋值为 \[+D\]、\[−D\]，或在 \[D\] 方面未指定。#footnote[Harbour (2011) 也持类似看法，把二元特征视为三值。]])#subitem("b", [该特征表明 Voice 的指示语必须由 DP 填充（\[+D\]）、不能由 DP 填充（\[−D\]），还是对是否由 DP 填充不置可否（未指定）。])]])

带 Voice+D 的动词要求一个外部论元；带 Voice−D 的动词禁止外部论元；而如果合并的是未指定 Voice，则句法本身不设限，但词根会设限（刚性句法内部包含的词汇特异性）。

重要的是，这些 Voice 中心语在音系形式上各不相同。假设 Voice+D 拼出为 #emph[heXYiZ]，Voice−D 拼出为 #emph[niXYaZ]，未指定 Voice 拼出为 #emph[XaYaZ]，那么该理论按表 1.4 派生出 (29) 中看到的交替。

#tablebox("1.4", [希伯来语中的简单交替], [
#table(
  columns: 7,
  align: (left, left, left, left, left, left, left,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  [], table.cell(colspan: 2)[Voice+D], table.cell(colspan: 2)[Voice], table.cell(colspan: 2)[Voice−D],
  [], table.cell(colspan: 2)[使役], table.cell(colspan: 2)[及物], table.cell(colspan: 2)[反使役],
  [], table.cell(colspan: 2)[#emph[heXYiZ]], table.cell(colspan: 2)[#emph[XaYaZ]], table.cell(colspan: 2)[#emph[niXYaZ]],
  [√ktb], [#emph[hextiv]], [“口述”], [#emph[katav]], [“写下”], [#emph[nixtav]], [“被写下”],
  [√’xl], [#emph[heexil]], [“喂”], [#emph[axal]], [“吃”], [#emph[neexal]], [“被吃”],
  table.hline(stroke: 0.75pt),
)
], size: 8.3pt)

为完成这一初步概述，我们来逐步走过这些交替。遵循 Kratzer (1996) 和 Alexiadou et al. (2015)，人们已相当普遍地假设核心 vP 包含一个使役成分，它在语义上即使在反使役中也存在（第 1.3.1.2 节）。Voice 随后可以添加一个外部论元（施事），但除此之外 vP 已经具有基本意义。据此，我们可以组合词根 √ktb、动词化成分 v 和一个内部论元。这个 vP 给我们一个“写某物”的基本事件，其中 v 是无声的（据假设，在整个语言中如此）：

#exitem("31", [#treebox[#stree(([vP], ([v], [√ktb], [v]), [DP]))]])

现在组合变得简单。如果我们合并 Voice−D，不添加外部论元，就得到简单的反使役。为明确起见，我把对 Spec,VoiceP 中出现元素的禁令记作指示语位置上的“—”。

#exitem("32", [#treebox[#stree(([VoiceP], [—], ([#h(0.6em) ], [Voice#text(size: 0.72em, baseline: -0.25em)[−D]], ([vP], ([v], [√ktb], [v]), [DP]))))]])

如果我们合并 Voice，就添加一个外部论元，得到使役变体：一个“写某物”的事件，其中有一个施事实施书写。

#exitem("33", [#treebox[#stree(([VoiceP], [DP], ([#h(0.6em) ], [Voice], ([vP], ([v], [√ktb], [v]), [DP]))))]])

而如果我们合并 Voice+D，就需要指定另一种外部论元（具体如何发生将在第 4.4 节探讨）。

#exitem("34", [#treebox[#stree(([VoiceP], [DP], ([#h(0.6em) ], [Voice#text(size: 0.72em, baseline: -0.25em)[+D]], ([vP], ([v], [√ktb], [v]), [DP]))))]])

模板之间并不存在直接的交替，只有句法结构的组合性解释。

#subsec("1.4.2", [超越简单交替])

上面分析的三元区分很有启发性，但并非决定性的，因为一个给定句法配置并不总是蕴含某个给定模板，一个给定模板也并不总是蕴含某个给定句法配置。

重要的是，虽然 #emph[heXYiZ] 中的动词一般是主动的 (29a)，#emph[niXYaZ] 中的动词一般是非主动的 (29c)，但 #emph[XaYaZ] 中的动词在其论元结构方面是欠指定的，参 (29b)：对某些词根而言，动词可能是及物的；对另一些而言是非作格的；对还有一些而言则是非宾格的 (35)。

#exitem("35", [#sublist[#subitem("a", [#emph[XaYaZ] 中的及物动词： #gloss((([teo], [#emph[axal]], [et], [ha-laxmanja.]), ([Theo], [ate], [#smallcaps[ACC]], [the-bread.roll])), trans: [“Theo 吃了面包卷。”])])#subitem("b", [#emph[XaYaZ] 中的非作格动词： #gloss((([teo], [#emph[rakad]], [ve-rakad], [ve-rakad], [(kol], [ha-boker).]), ([Theo], [danced], [and-danced], [and-danced], [all], [the-morning])), trans: [“Theo 跳啊跳啊跳（整个上午）。”])])#subitem("c", [#emph[XaYaZ] 中的非宾格动词： #gloss((([#emph[nafal]], [le-teo], [ha-bakbuk.]), ([fell], [to-Theo], [the-bottle])), trans: [“Theo 的瓶子掉了下来。”])])]])

#emph[XaYaZ] 的这种“灵活性”可以得到解释，如果未指定 Voice 不对论元结构施加自身的任何限制。这样，像 (35a) 中的 √’xl 这样的词根确实要求外部论元；像 (35b) 中的 √rk̯d 这样的词根要求外部论元但不要求内部论元（同源宾语除外）；而像 (35c) 中的 √npl 这样的词根则不允许外部论元。表 1.4 的概括在表 1.5 中得到扩展。

#tablebox("1.5", [希伯来语中的基本交替（扩展）], [
#table(
  columns: 8,
  align: (left, left, left, left, left, left, left, left,),
  inset: (x: 4.0pt, y: 3.4pt),
  stroke: none,
  column-gutter: 0.55em,
  row-gutter: 0.42em,
  table.hline(stroke: 0.75pt),
  [], [], table.cell(colspan: 2)[Voice+D], table.cell(colspan: 2)[Voice], table.cell(colspan: 2)[Voice−D],
  [], [], table.cell(colspan: 2)[主动], table.cell(colspan: 2)[Unmarked], table.cell(colspan: 2)[Non-active],
  [], [], table.cell(colspan: 2)[#emph[heXYiZ]], table.cell(colspan: 2)[#emph[XaYaZ]], table.cell(colspan: 2)[#emph[niXYaZ]],
  [a.], [√ktb], [#emph[hextiv]], [“口述”], [#emph[katav]], [“写下”], [#emph[nixtav]], [“被写下”],
  [b.], [√’xl], [#emph[heexil]], [“喂”], [#emph[axal]], [“吃”], [#emph[neexal]], [“被吃”],
  [c.], [√rk̯d], [#emph[herkid]], [“使跳舞”], [#emph[rakad]], [“跳舞”], table.cell(colspan: 2)[—],
  [d.], [√nfl], [#emph[hepil]], [“掉落”], [#emph[nafal]], [“落下”], table.cell(colspan: 2)[—],
  [e.], [√ʃbr], table.cell(colspan: 2)[—], [#emph[ʃavar]], [“打破”], [#emph[niʃbar]], [“被打破”],
  table.hline(stroke: 0.75pt),
)
], size: 8.3pt)

按照这一解释，#emph[heXYiZ] 中的动词预期为及物或非作格，因为它们要求外部论元（第 4 章）；#emph[niXYaZ] 中的动词预期为中被动（反使役或被动），因为它们在句法上缺少外部论元（第 3 章）；而 #emph[XaYaZ] 中的动词可以两者皆可，取决于词根的特异性要求（第 2 章）。Voice 的三个取值对应于不同的形态标记，但得到例如反使役动词的方式不止一种（即通过未指定 Voice 或 Voice−D）。这种看待事物的方式消解了上述例子所提出的谜题：没有理由期待“及物”确定地映射到特定形态。任何出现的交替都是中心语之间差异的副产品，或者更具体地说，是禁止施事、要求施事和允许施事之间差异的副产品。

这部分已经处理了七个模板中的三个。另外两个模板容易解释：两个被动模板 #emph[XuYaZ] 和 #emph[huXYaZ] 总是从已有的主动动词派生而来，可以分析为拼出一个额外的被动中心语 Pass，合并在 VoiceP 之上（Doron 2003; Alexiadou & Doron 2012）。这一分析没有争议，我在第 5.1 节讨论。例如，看 huxtav“被口述”：

#exitem("36", [#treebox[#stree(([PassP], [Pass], ([VoiceP], [Voice#text(size: 0.72em, baseline: -0.25em)[+D]], ([vP], ([v], [√ktb], [v]), [DP]))))]])

我们还剩下两个模板，即 #emph[XiY̯eZ] 和 #emph[hitXaY̯eZ]。这里我提出，一个施事性修饰成分 √ACTION 与 vP 组合，创造一个新的核心 vP。这个 \[√ACTION vP\] 随后可以与未指定 Voice 合并，产生 #emph[XiY̯eZ]，或与 Voice−D 合并，产生 #emph[hitXaY̯eZ]，从而得到所预测的主动与反使役之间的交替。其运作方式将在第 3.7.1 节重点讨论。

#subsec("1.4.3", [从模板到功能中心语])

在深入数据之前，我们应当先盘点一下句法机制。功能中心语 v 引入事件变量，并把词根归为动词。更高的功能中心语 Voice 引入外部论元。施事性修饰成分 √ACTION 显性地引入施事语义，其刻画留待第 2.4 节。

我进一步假设功能中心语 p 引入介词的外部论元，也称为其图形（Figure）（Svenonius 2003; Svenonius 2007; Wood 2014）。Voice 和 p 中心语在其指示语中引入 DP。在常规的、无标记的主动小句中，默认（无声）Voice 引入外部论元。中心语 p 由 Svenonius (2003)、Svenonius (2007) 提出，作用类似于 Voice 或 Chomsky 的小 v：它在 PP 之上合并，引入介词的图形（主语）。我不打算为这一结构提供动机，而只是假设它；它意在捕捉两个 DP 之间的述谓关系，类似于 Bowers (1993)、Bowers (2001) 的 PredP 和 McCloskey (2014) 的 ann-XP。在 (37) 中，图形是 DP the book，背景（Ground，即介词的宾语）是 the table。虚线箭头表示语义角色的指派；见第 3.4 节。

#exitem("37", [#sublist[#subitem("a", [#treebox[#stree(([#emph[p]P], [DP#linebreak() #emph[the book]#linebreak() \tikz\node (Fig) #strong[#smallcaps[figure]];], ([#h(0.6em) ], [#emph[p]], ([PP], [P#linebreak() #emph[on]], [DP#linebreak() #emph[the table]#linebreak() \tikz\node (Ground) #strong[#smallcaps[ground]];]))))]])#subitem("b", [⟦p⟧ = λxλs.Figure(x,s)])]])

我在这些中心语之外加上两个非主动对应项：Voice−D 和 p−D。这两个中心语规定其指示语中不得合并任何成分。Voice−D 阻止引入外部论元，p−D 阻止 DP 在 pP 指示语中合并。不同种类的 Voice/p 只操纵句法：它们规定 DP 是否可以在其指示语中合并。Voice−D 和 p−D 都由 #emph[niXYaZ] 的形态音系拼出，后者添加一个前缀并触发某些元音的插入。Voice 还有一个强主动对应项 Voice+D。用最简单的定义说，这个中心语要求在其指示语中合并一个 DP，行为与 Voice−D 相反。为完整起见，我们也可以假设某些双及物动词中有一个隐性的 p+D，就像显性的 p 一样，尽管至少在希伯来语中没有经验动机去区分 p 与 p+D。

除了词汇词根和这些功能中心语之外，我还设定 √ACTION。在语义上，这个元素把事件类型化为施事、动作（Doron 2003）或“自驱动”（Folli & Harley 2008）。在音系上，√ACTION 拼出为一组可预测的元音，插入词根辅音之间。它还阻断一个本来会作用于词根中间辅音的擦音化过程。

这些中心语的拼出使模板作为附带现象产生。细节在相关章节提供。

表 1.6 概括了这些中心语的句法、语义和形态音系效应，以及这些奇妙生物出现在哪些章节。特殊的 Voice/p 中心语影响其指示语；在“句法”下看外部论元（EA），在“音系”下看前缀。特殊词根 √ACTION 的效应可在“语义”下看到，并在“音系”下表现为去擦音化。尤其要注意 #emph[hitXaY̯eZ] 模板在形态上是复杂的：它既有前缀（显性 Voice−D/p−D），又有去擦音化（√ACTION）。

#tablebox("1.6", [希伯来语动词中的功能中心语], [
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

如果概述的最后这部分讲得太快，接下来的章节会更平缓地引导我们穿越经验与理论的风景。

本书第一部分安排如下：我在第 2 章讨论 #emph[XaYaZ] 模板、未指定 Voice、#emph[XiY̯eZ] 模板与 √ACTION。第 3 章的主题是 #emph[niXYaZ] 和 #emph[hitXaY̯eZ] 模板及其特定的 Voice−D 中心语。第 4 章讨论 #emph[heXYiZ] 和 Voice+D。确立这一三价系统之后，第 5 章把这些结构嵌入被动化、形容词化和名词化中心语之下，提供一些跨范畴语境。

第二部分在第 6 章对三价理论与分层理论进行详细比较。第 7 章随后进行总结，并对 Voice 的性质作一般性思考。
