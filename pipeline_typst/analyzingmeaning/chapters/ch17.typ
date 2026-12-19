#import "../template.typ": *
#import "../refs.typ": *

== 传信范畴 <sec:17>
=== 指示说话人信息来源的标记 <sec:17.1>
他加禄语小品词 #en[daw] ~ #en[raw] 用来表明说话人是从别人那里听到所传达的信息的，如例 #exr("ex:17.1") 所示。像这样的“传闻”标记是世界上语言中最常见的#sc[传信]标记类型之一。

#ex[

#table(columns: 3, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Mabuti], [#en[raw]], [ang=ani.], [good], [#sc[hearsay]], [#sc[nom]=harvest])#linebreak() ‘#en[They say that] the harvest is good.’   \[#cite(<SchachterOtanes1972>): 423\]

]

#en[evidential] 一词指指示说话人信息来源的语法标记。传信标记常被当作一种认识情态，但本章将论证这两个范畴是不同的。我们在第 #ref(<sec:17.2>, supplement: none) 节先简要概览跨语言发现的一些常见传信系统类型。在第 #ref(<sec:17.3>, supplement: none) 节中，我们对#sc[传信]这一术语给出更仔细的定义，并讨论传信性与认识情态的区分。在第 #ref(<sec:17.4>, supplement: none) 节中，我们讨论区分传信范畴与可能倾向于与传信性相关的其他范畴（如时态或情态）的一些方式。第 #ref(<sec:17.5>, supplement: none) 节回顾一种提出的两类传信标记之间的区分。在一些语言中，传信标记似乎起言外（言语行为）修饰语的作用；而在其他语言中，传信标记似乎对 话语的命题内容有贡献。用我们在#ref(<sec:11>, supplement: none)中作出的区分来说，前者可以被识别为贡献使用条件意义，后者贡献真值条件意义。

=== 一些常见类型的传信系统 <sec:17.2>
如上一节所述，传闻标记是跨语言最常见的传信标记类型之一。另一种常见的传信标记类型见于切罗基语等语言，它们区分#sc[直接]知识与#sc[间接]知识。切罗基语中的传信性由两种不同过去时形式之间的对比表示。#footnote[Pulte #cite(<Pulte1985>)；Pulte 使用“经历过去时”与“非经历过去时”这两个术语。] 切罗基语说话人用直接形式 #en[-ʌʔi] 表达他们亲身经历的事情，例如亲眼看到、听到、闻到、感觉到的东西。他们用间接形式 #en[-eʔi] 表达从别人那里听到的事情；或根据可观察证据推断的事情（例如看到水坑，人们可能会说“下过雨-#sc[间接]”）；或根据先前知识假定的事情。

许多有传信系统的语言只作两分，例如直接知识与间接知识之间，或传闻/报道信息与其他来源之间。然而更复杂的系统并不罕见。瓦亚加克丘亚语有三种对立传信范畴，由附着词小品词标记（在默认模式中附着于动词）：#footnote[如果句子中任何单个成分获得窄焦点，传信附着词就跟随被焦点化的成分。否则附着词占据动词后的默认位置。] #en[=mi] 标记“直接”知识（例如目击或个人经历）；#en[=shi] 标记传闻；#en[=chi] 标记推测和（或）推断。#footnote[Weber #cite(<Weber1989>)。] 下列句子提供了说明这些小 品词用法的最小对比。每个句子都包含相同的基本命题内容（#en[You also hit me]）；小品词的选择表明说话人如何开始相信这个命题。

#ex[
#sublist[
#sub("a.", [
#table(columns: 3, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Qam-pis], [maqa-ma-shka-nki], [#en[=mi].], [you-also], [hit-1#sc[.obj]-#sc[prf-2.subj]], [#sc[=direct]])#linebreak() ‘You also hit me (I saw and/or felt it).’
])
#sub("b.", [
#table(columns: 3, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Qam-pis], [maqa-ma-shka-nki], [#en[=shi].], [you-also], [hit-1#sc[.obj]-#sc[prf-2.subj]], [#sc[=hearsay]])#linebreak() ‘(Someone told me that) you also hit me (I was drunk and can’t remember).’
])
#sub("c.", [
#table(columns: 3, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Qam-pis], [maqa-ma-shka-nki], [#en[=chi].], [you-also], [hit-1#sc[.obj]-#sc[prf-2.subj]], [#sc[=conject]])#linebreak() ‘(I infer that) you also hit me.’#linebreak()
(I was attacked by a group of people, and I believe you were one of them).
])
] 
]

据报告有少数语言在语法上区分五甚至六种传信范畴。被广泛引用的五范畴系统例子是哥伦比亚的图卡诺语系语言图尤卡语。图尤卡语的传信性由融合后缀标记，这些后缀同时指示时态、主语一致以及传信范畴，并且在该语言每个限定小句中都是强制性的。#footnote[Barnes #cite(<Barnes1984>)。传信性在将来时中不标记。五种传信范畴在 过去时中全部区分，但在现在时中只有四种（传闻不用）。] #exr("ex:17.3") 中的最小对比说明了这五种传信范畴的用法。

#ex[
#sublist[
#sub("a.", [
#table(columns: 3, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [díiga], [apé], [-wi], [soccer], [play], [-#sc[visual]])#linebreak() ‘He played soccer.’ (I saw him play.)
])
#sub("b.", [
#table(columns: 3, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [díiga], [apé], [-ti], [soccer], [play], [-#sc[nonvisual]])#linebreak() ‘He played soccer.’ (I heard the game and him, but I didn’t see it or him.)
])
#sub("c.", [
#table(columns: 3, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [díiga], [apé], [-yi], [soccer], [play], [-#sc[inference]])#linebreak() ‘He played soccer.’ (I have seen evidence that he played: his distinctive shoe print on the playing field. But I did not see him play.)
])
#sub("d.", [
#table(columns: 3, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [díiga], [apé], [-yigi], [soccer], [play], [-#sc[hearsay]])#linebreak() ‘He played soccer.’ (I obtained the information from someone else.)
])
#sub("e.", [
#table(columns: 3, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [díiga], [apé], [-hĩyi], [soccer], [play], [-#sc[assumed]])#linebreak() ‘He played soccer.’ (It is reasonable to assume that he did.)
])
] 
]

#sc[视觉]范畴（#exr("ex:17.3")a）用于说话人实际看到的状态或事件、说话人执行的动作，以及社区共享的“永恒”知识。#sc[非视觉]范畴（#exr("ex:17.3")b）用于说话人通过看以外的某种感官直接感知的信息，即通过听、闻、触或尝。#sc[推断]范畴（#exr("ex:17.3")c），Barnes 标为“显然的”，用于说话人根据直接证据得出的结论。#sc[传闻]范畴（#exr("ex:17.3")d），Barnes 标为“二手 的”，用于说话人从别人那里听到的信息。#sc[假定]范畴（#exr("ex:17.3")e）用于说话人根据关于情境的背景知识所假定的信息。

=== 传信范畴与认识情态 <sec:17.3>
考察了传信系统中通常发现的那类区分的一些例子之后，让我们思考这些语法标记表达什么种类的意义。Aikhenvald #cite(<Aikhenvald2004>, supplement: [3]) 在其关于这个主题的非常重要的书中如下定义传信性：

#quotebox[
传信性是一个语言范畴，其主要意义是信息来源……这涵盖信息被获取的方式，而不必然涉及说话人对陈述的确定程度或它是否真实……要被看作传信标记，一个语素必须以“信息来源”为其核心意义；即无标记的或默认的解释。
]

这个定义中有几个要点需要注意。第一，传信性是一个语法范畴。#footnote[参见 Aikhenvald #cite(<Aikhenvald2004>, supplement: [1])。] 所有语言都有表达信息来源的词汇手段（#en[I was told that p]；#en[I infer that p]；#en[apparently]；#en[it is said] 等），但#sc[传信标记]这一术语通常限于语法语素（词缀、小品词等）。第二，传信标记必须以信息来源为其核心意义。这很重要，因为传信性常与其他语义特征如确定程度相关。这种相关并不奇怪，因为说话人自然会对自己亲眼所见的东西比对道听途说的东西感到更确定。（我们下面会回到如何知道哪个因素代表标记的“核心意义”的问题。）

传信意义作为情态、时态等标记的次要功能出现并不罕见。例如，德语情态动词 #en[sollen]“应该”有作为传闻标记的次要用法，如 #exr("ex:17.4") 所示。这个形式常在传信性讨论中被引用；但按 Aikhenvald 对该术语的严格定义，它不会被归类为传信标记，因为其主要功能是标记情态。#footnote[Aikhenvald #cite(<Aikhenvald2004>, supplement: [1]) 估计世界上大约四分之一语言有传信性的语法标记。相比之下，de Haan #cite(<deHaan2013>) 指出传信标记存在于 WALS 样本的 57%（418 种语言中的 237 种）。但这个数字基于该术语更宽泛的定义：de Haan 包括像德语 #en[sollen] 这样情态或其他语法标记具有次要传信功能的情况。]

#ex[

#table(columns: 8, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Kim], [#en[soll]], [einen], [neuen], [Job], [angeboten], [bekommen], [haben.], [Kim], [should], [a], [new], [job], [offered], [get], [have])#linebreak() ‘Kim has supposedly been offered a new job.’  \[#cite(<vonFintel2006>)\]

]

Aikhenvald 定义中隐含的第三个主张是传信性不同于认识情态。她稍后明确陈述了这一点：

#quotebox[
传信标记可以获得次要意义——可靠性、概率和可能性（称为认识扩展），但它们不必如此……传信性是一个独立范畴，而不是任何情态的次范畴……传信标记可以具有与概率和说话人对信息可信度评价相关的语义扩展，这并不使传信性成为一种情态。\[#cite(<Aikhenvald2004>)：7–8\]
]

认识情态当然是其主要功能为指示说话人对所表达命题确定程度的语言范畴。正如我们刚才指出的，信息来源与确定程度之间存在密切关联，许多作者把传信性归类为一种情态。#footnote[Palmer #cite(<Palmer1986>)、Frawley #cite(<Frawley1992>)、Matthewson & Davis 等 #cite(<MatthewsonEtAl2007>)、Izvorski #cite(<Izvorski1997>)。] 但 Aikhenvald 坚持这两个范畴需要区分。

当然，传信性是否是一种认识情态，部分取决于如何定义 #en[modality]；但这不只是术语问题。我们在#ref(<sec:16>, supplement: none)中论证情态标记（包括认识情态词）对话语的命题内容有贡献。有良好证据表明一些语言中的传信标记不对命题内容有贡献，而起言外修饰语作用，因此必须区别于认识情态。但在回顾其中一些证据之前，思考我们如何识别标记的“主要功能”会有帮助。

=== 区分传信范畴与时态和情态 <sec:17.4>
从经验上区分传信标记与认识情态词并不总是容易。时态和体标记也可能造成问题，因为它们同样可以具有次要传信功能或联想。完成体尤其常带有间接传信含义，而间接证据标记常常由完成体标记发展而来。#footnote[Izvorski #cite(<Izvorski1997>)、Bybee & Perkins 等 #cite(<BybeeEtAl1994>)。] 例如，在伊朗阿塞拜疆语（与土耳其语密切相关）中，后缀 #en[-miş] 在较早的完成体涵义与较近的传信涵义之间有歧义。#footnote[Lee #cite(<Lee2008>)。] 我们可以看到这两个涵义在现代语言中是不同的，因为它们可以在同一个词中共现，如 #exr("ex:17.5") 所示。

#ex[

#table(columns: 2, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [zefer], [qazan-miş-miş-am], [victory], [win-#sc[prf]-#sc[indirect-1sg]])#linebreak() ‘reportedly I have won’  \[Noah Lee, p.c.\]

]

那么，当我们遇到一个至少在某些语境中似乎指示信息来源、但也有其他功能的语法标记时，我们如何决定称它为什么？换句话说，我们如何确定其“主要功能”？关键是寻找预期相关性不成立的语境，使两种可能分析作出不同预测。

David Weber #cite(<Weber1989>, supplement: [421ff.]) 把他对瓦亚加克丘亚语传信附着词的分析与另一种把它们当作#sc[有效性]标记（即指示说话人对所表达命题真值承诺程度的标记）的分析进行比较。两种分析之间的选择不是一眼就能看出的，因为信息来源与说话人承诺程度之间存在相关。正如我们指出的，说话人对通过直接经验获得的知识可能比对通过传闻或推断获得的知识更确定。在许多语境中，直接传信标记 #en[=mi]（是可选的）可以用来指示确定性；听者有时可能把传闻传信标记 #en[=shi] 解释为指示说话人的不确定性。

然而，当信息来源与承诺程度之间存在冲突时，是信息来源决定附着词的选择。例如，如果有人说“我母亲的祖父名叫约翰”，直接传信标记 #en[=mi] 会极其不自然，无论说话人多坚定地相信他所说的话。必须改用传闻传信标记 #en[=shi]，因为在该文化中说话人极不可能实际见过他的曾祖父。同样，在描述说话人坚信但未亲身经历的文化习俗时（例如“嚼过古柯后，力量就来了”），传闻传信标记被强烈偏好。

一般原则是：当我们试图识别某个形式的意义，而有两个或更多语义因素似乎与该形式的存在相关时，我们需要找到或创造只有其中一个因素可能的情境，并检验该形式是否会在这些情境中出现。

=== 两类传信标记 <sec:17.5>
在第 #ref(<sec:17.3>, supplement: none) 节中我们提到一些语言中的传信标记不对命题内容有贡献，而起言外修饰语作用。这种类型文献记载最好的例子之一是 Martina Faller 所描述的库斯科克丘亚语。#footnote[Faller #cite(<Faller2002>)、Faller #cite(<Faller2003>)、Faller #cite(<Faller2006>)，等等。] Faller 把库斯科克丘亚语中的传信附着词分析为“言外修饰语，它们增加或修饰所适用行为的真诚条件”。她指出“它们不对所表达的主要命题有贡献，从不出现在否定等命题算子的辖域中，并且只能出现在带言外之力的环境中”。#footnote[Faller #cite(<Faller2002>, supplement: [v])。]

这里我们给出她的一些证据，说明传信附着词不对话语的命题内容有贡献，聚焦于报道附着词 #en[=si]。第一，传信标记总被解释为在否定辖域之外。在例 #exr("ex:17.6") 中，报道传信标记的贡献（“说话人被告知 #en[p]”）不能被解释为被否定内容的一部分；所以（ii）不是这个句子的可能解释。

#ex[

#table(columns: 5, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Ines-qa], [mana=s], [qaynunchaw], [ñaña-n-ta-chu], [watuku-rqa-n.], [Inés-#sc[top]], [not=#sc[report]], [yesterday], [sister-3-#sc[acc-neg]], [visit#sc[-past]#sc[#subs[1]]-3])#linebreak() #en[propositional content] = ‘Inés didn’t visit her sister yesterday.’#linebreak()
#en[evidential meaning]: (i) speaker was told that Inés did not visit her sister yesterday#linebreak()
  #en[not]:  (ii) \# speaker was not told that Inés visited her sister yesterday#linebreak()
\[#cite(<Faller2002>), §6.3.1\]

]

第二，报道传信标记的贡献不是可被质疑的内容的一部分。如果说话人作出（#exr("ex:17.7")a）中的陈述，听者可以根据所报道的事实质疑陈述的真，如（#exr("ex:17.7")b）所示；但根据信息来源质疑陈述的真则会不适切，如（#exr("ex:17.7")c）所示。（这一测试有时称为#sc[赞同/反对诊断]。#footnote[Papafragou #cite(<Papafragou2006>)。]）换句话说，传信标记的贡献似乎不是使陈述为真或为假的内容的一部分。

#ex[
#sublist[
#sub("a.", [
#table(columns: 4, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Ines-qa], [qaynunchay], [ñaña-n-ta=s], [watuku-sqa.], [Inés-#sc[top]], [yesterday], [sister-#sc[acc]=#sc[report]], [visit#sc[-past]#sc[#subs[2]]])#linebreak() #en[propositional content] = ‘Inés visited her sister yesterday.’#linebreak()
#en[evidential meaning]: speaker was told that Inés visited her sister yesterday
])
#sub("b.", [
#table(columns: 4, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Mana=n], [chiqaq-chu.], [Manta-n-ta-lla=n], [watuku-rqa-n.], [not=#sc[direct]], [true-#sc[neg]], [mother-3-#sc[acc]-#sc[limit]=#sc[direct]], [visit-#sc[past#subs[1]]-3])#linebreak() ‘That’s not true. She only visited her mother.’
])
#sub("c.", [
#table(columns: 5, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Mana=n], [chiqaq-chu.], [\#Mana=n], [chay-ta], [willa-rqa-sunki-chu.], [not=#sc[direct]], [true-#sc[neg]], [not=#sc[direct]], [this-#sc[acc]], [tell#sc[-past]#sc[#subs[1]]-3S.2O-#sc[neg]])#linebreak() ‘That’s not true. \#You were not told this.’  \[#cite(<Faller2002>), §5.3.3\]
])
] 
]

第三，Faller 关于传信附着词“只能出现在带言外之力的环境中”的陈述意味着它们限于主句或表达独立言语行为的小句。这是许多言外修饰语的特征。特别是，条件从句通常不是言外修饰语可以出现的环境。#footnote[Ernst #cite(<Ernst2009>)、Haegeman #cite(<Haegeman2010a>)。] Faller 指出传信附着词不能出现在条件从句内，如 #exr("ex:17.8") 所示。

#ex[

#table(columns: 4, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Mana(\*=si)], [para-sha-n-chu], [chayqa], [ri-sun-chis.], [not=#sc[report]], [rain-#sc[prog]-3-#sc[neg]], [then], [go-1#sc[.fut]-#sc[pl]])#linebreak() ‘If it is not raining we will go.’  \[#cite(<Faller2003>), ex. 8\]

]

德语助动词 #en[sollen]“应该”用作报道或传闻标记时，行为相当不同。例如，#en[sollen] 可以出现在条件从句内，如 #exr("ex:17.9") 所示。

#ex[

... wenn es nicht regnen #en[soll], gehen wir heute Nachmittag raus!#linebreak()
‘... if it is not #en[said] (=predicted) to rain, we will go outside in the afternoon.’#footnote[#link("https://www.urbia.de/archiv/forum/th-3559535/donnerstag-03-mai-was-kocht-ihr-heute.html")[https://www.urbia.de/archiv/forum/th-3559535/donnerstag-03-mai-was-kocht-ihr-heute.html], cited by Martina Faller (p.c.).]#linebreak()
  

]

赞同/反对诊断揭示了另一个差异。德语报道标记 #en[sollen] 像克丘亚语报道传信标记一样，允许听者质疑句子的基本命题内容。但此外，还可以根据信息来源质疑带 #en[sollen] 的陈述的真，如 #exr("ex:17.10") 所示。这对克丘亚语报道标记不可能。这两个差异都与如下假说一致：德语报道标记 #en[sollen] 是话语命题内容的一部分。

#ex[

A: Laut Polizei #en[soll] die Gärtnerin die Juwelen gestohlen haben.#linebreak()
#linebreak()   ‘According to the police, the gardener #en[is said] to have stolen the jewels.’#linebreak()
B: Nein, das stimmt nicht. Das ist die Presse, die das behauptet.#linebreak()
#linebreak()    ‘No, that’s not true. It is the press who is claiming this.’  (#cite(<Faller2006>))

]

许多语言的传信标记行为很像库斯科克丘亚语的。然而还有其他语言中传信标记似乎对 话语命题内容有贡献，像德语报道标记 #en[sollen]。Murray #cite(<Murray2010>) 提出我们需要识别两种不同类型的传信标记，我们称为#sc[言外传信标记]和#sc[命题传信标记]。#footnote[Murray 使用#sc[言外传信标记]与#sc[认识传信标记]这两个术语。] 言外传信标记起言外算子作用；例子见于克丘亚语、卡拉利苏特语和夏延语。命题传信标记是话语命题内容的一部分；例子见于德语、土耳其语、保加利亚语、St’át’imcets（利卢埃特萨利什语）和日语。

这两类传信标记共有若干属性，但 Murray 识别出几个区分两类 的测试。例如，言外传信标记不能嵌入条件从句（#exr("ex:17.8")），而命题传信标记可以（#exr("ex:17.9")）。第二，使用言外类型传闻或报道传信标记作出陈述的说话人并不承诺相信话语的命题内容可能为真。因此，说话人断言某事为传闻然后否认自己相信它，并不矛盾，也不适切，如 #exr("ex:17.11") 所示。

#ex[
#sublist[
#sub("a.", [
#table(columns: 4, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Para-sha-n=si,], [ichaqa], [mana], [crei-ni-chu.], [rain-#sc[prog]-3=#sc[report]], [but], [not], [believe-1-#sc[neg]])#linebreak() ‘It is raining (someone says), but I don’t believe it.’ #linebreak()  \[Cuzco Quechua; Faller#cite(<Faller2002>, supplement: [194])\]
])
#sub("b.", [
#table(columns: 4, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [É-hoo'kȯhó-nėse], [naa], [oha], [ná-sáa-oné'séomátséstó-he-∅.], [3-rain-#sc[report].#sc[inan.sg]], [and], [#sc[contr]], [1-#sc[neg]-believe#subs[INAN]-#sc[mod#subs[A]]#subs[NIM]-#sc[dir]])#linebreak() ‘It’s raining, they say, but I don’t believe it.’ #linebreak()  \[Cheyenne;#cite(<Murray2010>): 58\]
])
] 
]

然而，命题类型的传闻或报道传信标记使说话人承诺相信所表达命题至少可能为真。因此 #exr("ex:17.12") 中的 St’át’imcets 例子不适切。

#ex[

(Context: You had done some work for a company and they said they put your pay, \$200, in your bank account; but actually, they didn’t pay you at all.)#linebreak()
#table(columns: 12, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [\*Um’-en-tsal-itás], [ku7], [i], [án’was-a], [xetspqíqen’kst], [táola,], [t’u7], [aoz], [kw], [s-7um’-en-tsál-itas], [ku], [stam’.], [give-#sc[dir]-1sg.#sc[obj]-3pl.#sc[erg]], [#sc[report]], [#sc[det.pl]], [two-#sc[det]], [hundred], [dollar], [but], [#sc[neg]], [#sc[det]], [#sc[nom]-give-#sc[dir]-1sg.#sc[obj]-3pl.#sc[erg]], [#sc[det]], [what])#linebreak() ‘They gave me \$200 \[I was told\], but they didn’t give me anything.’#linebreak()
   \[#cite(<MatthewsonEtAl2007>)\]

]

第三，言外传信标记总是说话人取向的。这意味着它们指示说话人的信息来源，不能用来指示其他参与者的信息来源。这在 #exr("ex:17.13") 中的克丘亚语例子中说明。

#ex[

#table(columns: 4, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Pilar-qa], [yacha-sha-n], [Marya-q], [hamu-sqa-n-ta\{=n/=s/=chá\}.], [Pilar-#sc[top]], [know-#sc[prog]-3], [Marya-#sc[gen]], [come-#sc[past.ptcp]-3-#sc[acc\{=dir]/=#sc[report]/=#sc[conject\}]])#linebreak() #en[propositional content] = ‘Pilar knows that Marya came.’#linebreak()
#en[evidential meaning]: (i) speaker has direct/reportative/conjectural evidence that Pilar knows that Marya came.#linebreak()
#en[not]: (ii) \#Pilar has direct/reportative/conjectural evidence that Marya came. 
     \[#cite(<Faller2002>), ex. 184\]

]

相比之下，命题传信标记可以用来指示说话人以外某个参与者的信息来源。例如在 #exr("ex:17.14") 中的 St’át’imcets 例子里，报道传信标记被解释为标记 Lémya7 的信息来源。它表明 Lémya7 的陈述基于传闻证据。#exr("ex:17.14") 中的说话人在从 Lémya7 那里听到之前就已经拥有关于这一信息的直接证据。

#ex[

#table(columns: 16, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Tsut], [s-Lémya7], [kw], [sqwemémn’ek], [ku7], [s-Mary,], [t’u7], [plán-lhkan], [ti7], [zwát-en], [—], [áts’x-en-lhkan], [s-Mary], [áta7], [tecwp-álhcw-a], [inátcwas.], [say], [#sc[nom]-name], [#sc[det]], [pregnant], [#sc[report]], [#sc[nom]-name], [but], [already-1sg.#sc[subj]], [#sc[dem]], [know-#sc[dir]], [—], [see-#sc[dir]-1sg.#sc[subj]], [#sc[nom]-name], [#sc[deic]], [buy-place-#sc[det]], [yesterday])#linebreak() ‘Lémya7 said that \[she was told that\] Mary is pregnant, but I already knew that – I had seen Mary at the store yesterday.’#footnote[Matthewson & Davis et al.#cite(<MatthewsonEtAl2007>).]

]

Murray 证明的第四个差异是时态或情态标记从不对言外传信标记取语义辖域，而对命题传信标记则可以。#footnote[例子参见 Murray #cite(<Murray2010>, supplement: [§3.4.2])。]

似乎有一种强烈倾向：言外传信标记是 Aikhenvald 意义上的“真正传信标记”，即其主要功能为标记信息来源的语法语素；而命题传信标记是主要功能为其他东西的语素的传信用法/涵义：土耳其语和保加利亚语中的完成体；德语和 St’át’imcets 中的情态。用我们在#ref(<sec:11>, supplement: none)中所作区分来说，言外传信标记似乎贡献使用条件意义，而命题传信标记似乎贡献真值条件意义。

=== 结语 <sec:17.6>
我们提出单一类型的意义（信息来源）可以在两个不同层面或维度上贡献：真值条件与使用条件。在#ref(<sec:18>, supplement: none)中我们将论证在状语原因从句中也观察到类似模式。连词 #en[because] 表达因果关系，但这种因果关系既可以被断言为句子真值条件命题内容的一部分，也可以起一种言外修饰语的作用。

关于传信标记还有很多可说，但我们不能在这里进一步探讨这个主题。除了上面（过于简短地）引入的语义问题外，语法传信标记的使用还与语篇体裁、世界观、第一和第二语言习得、语言接触和翻译等以有趣方式相互作用，仅举几例。

#readingbox([延伸阅读], [
Aikhenvald #cite(<Aikhenvald2004>) 是关于传信标记意义与功能的类型学和描写细节、以及本章最后一句提到的其他问题讨论的主要来源。de Haan #cite(<deHaan2012>) 对该主题作了有益概述，而 de Haan #cite(<deHaan1999>)、de Haan #cite(<deHaan2005>) 讨论传信性与认识情态的关系。Peterson & Sauerland #cite(label("Peterson&Sauerland2010")) 呈现了一部关于各种语言传信标记的近期论文集。
])
