#import "../template.typ": *
#import "../refs.typ": *

== 如果（#en[if]）：条件句 <sec:19>
条件句究竟意味着什么，以及它们如何获得其意义，是自然语言语义学中最古老的问题之一。据塞克斯都·恩披里柯记载，亚历山大里亚诗人卡利马科斯曾报告，希腊哲学家关于小词 #en[if] 语义学的辩论已经失去控制：“连屋顶上的乌鸦都在呱呱争论哪些条件句为真。”#linebreak()#h(1fr)#cite(<vonFintel2011>)。

=== 引言 <sec:19.1>
#sc[条件句]是形如 #en[if p (then) q] 的双小句结构。连词 #en[if] 似乎表明两个分句的意义之间持有某种关系。然而正如上面引文所示，这种关系的准确性质数千年来一直是争论的话题。

由 #sc[条件句] 这一名称所提示的对该构式的直观描述是：#en[if] 从句描述 #en[then] 从句被断言为真所依据的某种条件。例如 #exr("ex:19.1") 中的条件句断言命题 #en[you are my second cousin] 在某个条件下为真，即阿塔图尔克是你的曾祖父。

#ex[

If Atatürk was your great-grandfather, then you are my second cousin.

]

近年来关于条件构式意义的大量工作建立在条件句与情态词的相似性之上。我们在#ref(<sec:16>, supplement: none)中勾画的情态分析把情态算子视为对可能世界的量词：必然情态是全称量词，可能情态是存在量词。认识情态与道义情态或其他类型情态之间的差异，是把这种量化限制到特定种类世界的结果。例如，我们把认识 #en[must] 分析为大致意味着“在所有与我对现实世界所知一致的、并且遵循事件正常进程的世界中……”

条件句也可以用可能世界来分析。评价像 #exr("ex:19.1") 这样的条件陈述真值的一种方式是采用以下程序：#footnote[这是 Stalnaker #cite(<Stalnaker1968>) 的“拉姆齐测试”的一个版本。] 把 #en[if] 从句的内容加入当前关于现实世界所知的内容。在这些情况下， #en[then] 从句会为真吗？我们可以为句子 #exr("ex:19.1") 提出如下释义：“在所有与我对现实世界所知一致的、遵循事件正常进程的、并且阿塔图尔克是你的曾祖父的可能世界中，你是我的远房表亲。”

一个充分的分析不仅需要提供合理的释义，还需要解释这种意义如何组合地推导出来，回答如下问题：两个分句各自的意义对句子整体意义作出什么贡献？#en[If] 意味着什么？这些问题引出一些非常复杂的问题，本章只能提供简要介绍。

如果我们引入一些用于指称条件句各部分的标准术语，讨论条件句会更容易。我们把 #en[if] 从句称为#sc[前件]（也称#sc[protasis]）；把 #en[then] 从句称为#sc[后件]（或#sc[apodosis]）。#en[antecedent] 和 #en[consequent] 这两个名称反映这些分句最基本的顺序（#en[if p, q]），这不仅在英语中如此，而且（显然）在所有语言中都如此。#footnote[#cite(<Greenberg1963>, supplement: [84–85]) 和 #cite(<Comrie1986>, supplement: [83])。] 但在许多语言中相反顺序（#en[q if p]）也可能。无论特定句子中哪个在前，前件命名后件被断言为真所依据的条件。

使条件句分析如此具有挑战性的一个因素是，条件结构可以用于各种不同功能，不仅在英语中，而且在许多其他语言中。我们在第 #ref(<sec:19.2>, supplement: none) 节介绍其中最常见的功能。在第 #ref(<sec:19.3>, supplement: none) 节，我们聚焦“标准”条件句，即说话人断言后件的真在某种程度上取决于前件的真的条件句。在许多语言中，这些条件句可以用时态、语气或其他语法标志标记，以表明说话人对前件为真可能性的确信程度。

在第 #ref(<sec:19.4>, supplement: none) 节，我们将回到#ref(<sec:9>, supplement: none)提出的问题：英语 #en[if] 的意义是否可以用命题逻辑的实质蕴涵算子（$→$）充分表示或定义。我们将看到，由于若干原因，这似乎不可能。（当然，这并不意味着实质蕴涵算子对自然语言语义学无用；它是逻辑元语言不可或缺的一部分。它只意味着实质蕴涵并不为英语 #en[if] 提供简单的翻译等价物。）

我们在第 #ref(<sec:19.5>, supplement: none) 节继续讨论一种定义 #en[if] 意义的有影响力的方法，它把 #en[if] 视为情态词或其他类型量词的#sc[限制]标记。第 #ref(<sec:19.6>, supplement: none) 节讨论#sc[反事实]条件句提出的一些特殊挑战，其中前件被预设为假。最后，在第 #ref(<sec:19.7>, supplement: none) 节我们论证真值条件条件句与言语行为条件句之间的区分，并提供一些证据支持如下主张：言语行为条件句不是被断言、被质疑等的命题内容的一部分。

=== 条件句构式的功能 <sec:19.2>
本节介绍条件构式最常讨论的功能。让我们从比较 #exr("ex:19.60") 中的三个例子开始：

#ex[
#sublist[
#sub("a.", [
If they left the keys to the vehicle lying on a table, then his parents are responsible for the destruction that their son caused.#linebreak()
])
#sub("b.", [
If you want my opinion, his parents are responsible for the destruction that their son caused.#linebreak()
])
#sub("c.", [
Even if they did not give him permission to use the vehicle, his parents are responsible for the destruction that their son caused.
])
]

]

句子（#exr("ex:19.60")a）与另外两个句子之间有一个有趣的差异。句子（#exr("ex:19.60")b–c）似乎使说话人承诺相信后件（#en[his parents are responsible for the destruction that their son caused]）为真，无论前件为真还是假。另一方面，句子（#exr("ex:19.60")a）断言后件的真取决于前件的真。如上所述，这是#sc[标准]条件句的定义性属性。大多数作者把它当作 #en[if] 最基本的用法。#exr("ex:19.2") 提供了一些标准条件句的额外例子。

#ex[
#sublist[
#sub("a.", [
If it does not rain, we will eat outside.#linebreak()
])
#sub("b.", [
If the TV Guide is correct, there is a good documentary on PBS tonight.#linebreak()
])
#sub("c.", [
There are biscuits on the sideboard if Bill has not moved them.#linebreak()
])
#sub("d.", [
If you take another step, I’ll knock you down.#linebreak()
])
#sub("e.", [
If Mary’s husband forgets their anniversary (again!), she will never forgive him.#linebreak()
])
#sub("f.", [
If you see George, you should invite him to the party.
])
]

]

句子（#exr("ex:19.60")b）是#sc[言语行为条件句]的一个例子。#exr("ex:19.3") 提供了一些额外例子。这类条件句也称为#sc[关联条件句]，原因我们在第 #ref(<sec:19.7>, supplement: none) 节讨论。它们有时被称为“饼干条件句”，因为这里列为（#exr("ex:19.3")a）的著名例子。

#ex[
#sublist[
#sub("a.", [
There are biscuits on the sideboard if you want them.  (#cite(<Austin1956>))#linebreak()
])
#sub("b.", [
PBS will broadcast #en[Die Walküre] tonight, if you like Wagner.#footnote[Bennett#cite(<Bennett2003>).]#linebreak()
])
#sub("c.", [
If I may say so, you do not look well.#linebreak()
])
#sub("d.", [
He’s not the sharpest knife in the drawer, if you know what I mean.#linebreak()
])
#sub("e.", [
If you went to the office party, how did Susan look?
])
]

]

句子（#exr("ex:19.60")c）是#sc[让步条件句]的一个例子。#exr("ex:19.6") 提供了额外例子。（这里使用小型大写字母来表示语调峰值。）使用让步条件句的说话人断言无论发生什么，后件都为真，不管前件为真还是假。当（如常见情况）前件前面有 #en[even if] 时，这一点被明确表达。注意让步条件句的最基本顺序似乎与标准条件句相反，即后件在前。为了使前件先陈述，它必须由 #en[even]、焦点重音或某些其他特殊标记标记。

#ex[
#sublist[
#sub("a.", [
I wouldn’t marry you if you were the last man on #sc[earth]. #linebreak()
])
#sub("b.", [
(Even) if the bridge were #sc[standing] I wouldn’t cross. (#cite(<Bennett1982>))#linebreak()
])
#sub("c.", [
I’m going to finish this project (even) if it #sc[kills] me.
])
]

]

我们需要区分让步条件从句与让步状语从句，#footnote[Thompson & Longacre 等 #cite(<ThompsonEtAl2007>)。] 后者可以由各种连词标记，包括 #en[if]。#exr("ex:19.7") 提供了一些让步状语从句的例子，#exr("ex:19.8") 提供了带 #en[if] 的让步状语从句的例子。#footnote[#exr("ex:19.8") 中的例子来自 LanguageLog：#link("http://itre.cis.upenn.edu/~myl/languagelog/archives/000408.html")[http://itre.cis.upenn.edu/~myl/languagelog/archives/000408.html]] 这种让步构式使说话人承诺相信前件和后件都为真。

#ex[
#sublist[
#sub("a.", [
Even though the bridge is still standing, I won’t cross it.#linebreak()
])
#sub("b.", [
Although she loves him, she does not plan to marry him.#linebreak()
])
#sub("c.", [
While no one has seen Bigfoot, few people here doubt its existence.
])
]

]

#ex[
#sublist[
#sub("a.", [
It’s all perfectly normal – if troublesome to varying degrees.#linebreak()
])
#sub("b.", [
Virtual colon dissection is promising, if flawed.#linebreak()
])
#sub("c.", [
It was fair and balanced if perhaps a little old.#linebreak()
])
#sub("d.", [
Today hashing is a global, if little known, pursuit.#linebreak()
])
#sub("e.", [
If Eskimos have dozens of words for snow, Germans have as many for#linebreak()
  bureaucracy. \[#en[The Economist], October 11th, 2003, p. 56, col. 2\]#linebreak()
])
#sub("f.", [
If Mozart was a life-long admirer of J. C. Bach, his views on Clementi were disparaging, to put it mildly. 
#linebreak() 
 \[OED, citing 1969 #en[Listener] 24 Apr. 585/1\]
])
]

]

上面提到的真值承诺对比在 #exr("ex:19.9") 中得到说明。（#exr("ex:19.9")a）中的标准（假设）条件句并不暗示说话人相信前件或后件为真，因此否认后件不会导致矛盾或怪异。（#exr("ex:19.9")b）中的让步条件句和（#exr("ex:19.9")c）中的关联条件句都暗示说话人相信后件为真，不管前件真假；因此否认后件是矛盾，如 \# 所示。

#ex[
#sublist[
#sub("a.", [
I wouldn’t marry Bill if he graduates in linguistics; but he promised to transfer to a field with better job prospects, so I might end up marrying him. #h(1fr) \[#sc[standard] #sc[conditional]\]#linebreak()
])
#sub("b.", [
I wouldn’t marry Bill if he were the last man on #sc[earth]; \#but I suppose I might end up marrying him. #h(1fr)  \[#sc[concessive conditional]\]#linebreak()
])
#sub("c.", [
If you really want to know, I would never marry Bill; \#but I suppose I might end up marrying him. #h(1fr)  \[#sc[relevance] #sc[conditional]\]
])
]

]

#exr("ex:19.5") 中的回答说明条件构式的另一种用法。#footnote[该例改编自 Bhatt & Pancheva #cite(<BhattPancheva2006>, supplement: [671])。] 这类句子有时称为#sc[事实]条件句。事实条件句通常用来质疑受话人或第三方已经断言或似乎相信的命题的真。该命题在前件中表达，而后件提出反论。这种构式不如上面提到的那些研究充分，也许最好被视为条件形式的一种习语用法。本章不会对此多作讨论。

#ex[

A. My boyfriend Joe is really smart.#linebreak()
B. Oh yeah? If he’s so smart why isn’t he rich?

]

在条件句及其意义研究的悠久历史中，人们识别并命名了各种额外功能和层次（常常同一功能有多个竞争名称，正如我们已经在“关联”或“饼干”条件句的情形中看到的）。下面第 #ref(<sec:19.7>, supplement: none) 节提供了一些证据，支持对条件形式的真值条件用法与言语行为用法作出区分。这当然是我们在上一章讨论因果关系时所得出的同一区分。我们将论证 #exr("ex:19.2") 中的标准条件句涉及真值条件用法，而 #exr("ex:19.3") 中的关联条件句起言语行为修饰语作用，贡献使用条件意义。（#exr("ex:19.6")）中的让步条件句稍难分类。

=== 标准条件句:假设性的程度 <sec:19.3>
标准条件句一个被广泛讨论的属性是，它们可以用来表达不同程度的假设性，#footnote[参见例如 Comrie #cite(<Comrie1986>)、Thompson & Longacre 等 #cite(<ThompsonEtAl2007>)。] 反映说话人对前件实际为真的可能性的判断。在动词有时态和/或语气屈折的语言中，动词形态常被用来表示这些区分。然而也发现其他种类标记，如下所示；在一些语言中这种区分根本没有语法标记，而是完全由语境线索决定。

正如许多作者指出的，跨语言有一种倾向：前件用过去时说比用现在时说被解释为更具假设性（更不确定）。然而时态标记也用于指示所描述事件的实际时间范围。（详见#ref(<sec:21>, supplement: none)对时态标记的讨论。）因此，时态与假设性程度之间通常没有一对一相关。（#exr("ex:19.10")–#exr("ex:19.12")）提供了一些英语例子。

#ex[
#sublist[
#sub("a.", [
If Bill #en[is] your uncle, then you must know his daughter Margaret.#linebreak()
])
#sub("b.", [
If David #en[was] your thesis advisor, then he knows your work pretty well.#linebreak()
])
#sub("c.", [
If Susan #en[wins] the election, she will become the mayor of Des Moines.#linebreak()
])
#sub("d.", [
Results have not yet been announced, but if Susan #en[won] the election,#linebreak()
  the current mayor will have to find a new job.#linebreak()
])
#sub("e.", [
“It would make it more important if that #en[be] the case,” he \[Ralph Nader\] said yesterday.#footnote[New York Daily News, 5  February 2007; cited in Gomes#cite(<Gomes2008>).]
])
]

]

在直陈语气中，当说话人有理由相信前件为真时，现在时或过去时都可以使用，如（#exr("ex:19.10")a–b）所示。这类例子有时称为#sc[现实]条件句。#footnote[Thompson & Longacre 等 #cite(<ThompsonEtAl2007>)。]（现实条件句中的 #en[if] 常可替换为 #en[since] 而意义没有显著差异。）现在时和过去时形式也可以用于#sc[假设]条件句，即说话人只是不知道前件是否真的条件句，如（#exr("ex:19.10")c–d）所示。在这些例子中，前件中动词的时态标记以正常方式起作用，指示该从句所描述情境在时间中的位置。虚拟语气也可以用于假设条件句，如（#exr("ex:19.10")e）所示。然而英语中虚拟语气并不总是容易识别。现代英语中过去直陈式与过去虚拟式只在动词 #en[to be] 上有区分，如（#exr("ex:19.11")a）所示。#footnote[现在虚拟式与光杆不定式形式相同。它在条件句中已古旧，虽然在正式语体中仍偶尔使用如（#exr("ex:19.10")e），但在其他用法中保留下来，包括祈愿（#en[God bless you]；#en[long live the King]）。]

#sc[反事实]条件句通常预设说话人相信前件为假，倾向于用虚拟语气表达，如（#exr("ex:19.11")–#exr("ex:19.12")）所示。例（#exr("ex:19.11")a）证明在反事实条件句中虚拟语气优先于过去直陈式，尽管许多说话人在随意的口语中会使用或至少接受过去直陈式。

#ex[
#sublist[
#sub("a.", [
If I #en[were/?was] you, I would apply for a different job.#linebreak()
])
#sub("b.", [
If I #en[had been] your thesis advisor, you would have been lucky to finish at all.
])
]

]

#ex[

“Sir, if you #en[were] my husband, I would poison your drink.”#linebreak()
“Madam, if you #en[were] my wife, I would drink it.”#footnote[This exchange is widely attributed to Lady Astor and Winston Churchill, but current Churchill scholars hold the view that this attribution is incorrect (Andrew Roberts, #en[Churchill: Walking With Destiny], p. 893; Richard Langworth, #en[Churchill By Himself: The Definitive Collection of Quotations], p. 578).]

]

Comrie #cite(<Comrie1986>) 论证与条件句相关的假设性程度不限于三个离散范畴，而是构成从最确定（现实条件句）到最可疑（反事实句）的连续统。#exr("ex:19.13") 中的例子至少对英语支持这一主张。这三个例子都可以解释为指称当前情境（即说话时世界状态）的假设条件句；它们都不要求说话人知道前件是否真的。然而（#exr("ex:19.13")b）中的过去直陈式似乎比（#exr("ex:19.13")a）中的现在直陈式更可疑，（#exr("ex:19.13")c）中的虚拟语气似乎比（#exr("ex:19.13")b）中的直陈式更可疑。#footnote[没有任何额外语境时，（#exr("ex:19.13")c）中的虚拟条件句最可能被解释为反事实句；但给定适当语境，假设读法当然也可能。] 同样，（#exr("ex:19.14")a）和（#exr("ex:19.14")b）都可以解释为假设条件句，但（#exr("ex:19.14")b）比（#exr("ex:19.14")a）表达更多怀疑。

#ex[
#sublist[
#sub("a.", [
If Alice #en[is] a spy, she probably carries a gun.#linebreak()
])
#sub("b.", [
If Alice #en[was] a spy, she would probably carry a gun.#linebreak()
])
#sub("c.", [
If Alice #en[were] a spy, she would probably carry a gun.
])
]

]

#ex[
#sublist[
#sub("a.", [
If Arthur still #en[loves] her, he will catch the first train home.#linebreak()
])
#sub("b.", [
If Arthur still #en[loved] her, he would catch the first train home.
])
]

]

这些例子表明，在英语条件从句中，时态和语气形态有部分重叠的功能。过去时和虚拟语气都可以使前件显得更不可能。类似模式也在其他语言中发现。

葡萄牙语条件句中的时态和语气用法在 #exr("ex:19.15") 中得到说明。#footnote[例子来自 Gomes #cite(<Gomes2008>)。] 例（#exr("ex:19.15")a）是我们所称的现实条件句，（#exr("ex:19.15")b）是假设条件句，（#exr("ex:19.15")c）是反事实条件句。注意假设条件句与反事实条件句之间的差异形式上是前件动词时态屈折的差异，而不是语气的差异。也注意（#exr("ex:19.15")c）后件中动词的“条件式语气”形式。一些罗曼语有这类形式，它们出现在反事实条件句的后件中，通常也有其他几个用法（例如“过去将来时”；见#ref(<sec:21>, supplement: none)）。

#ex[
#sublist[
#sub("a.", [
#table(columns: 7, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Se], [ela], [é], [italiana,], [ela], [é], [européia.], [if], [she], [is], [Italian], [she], [is], [European])#linebreak() ‘If/since she is Italian she is European.’ (I know that she is  Italian.)
])
#sub("b.", [
#table(columns: 7, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Se], [ela], [for], [italiana,], [ela], [é], [européia.], [if], [she], [be.3sg.#sc[fut.sbjv]], [Italian], [she], [is], [European])#linebreak() ‘If she be Italian she is European.’ (I do not know whether she is  Italian or not.)
])
#sub("c.", [
#table(columns: 7, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Se], [ela], [fosse], [italiana,], [ela], [seria], [européia.], [if], [she], [be.3sg.#sc[ipfv.sbjv]], [Italian], [she], [would.be.#sc[cond]], [European])#linebreak() ‘If she were Italian she would be European.’ (I know that she is not  Italian.)
])
] 
]

在俄语反事实条件句中，前件和后件都出现于虚拟-条件语气（#exr("ex:19.16")b），与假设条件句中使用的直陈语气形成对比（#exr("ex:19.16")a）：#footnote[这些例子来自 Chung & Timberlake #cite(<ChungTimberlake1985>, supplement: [251])，他们把我们所称的虚拟-条件语气称为#sc[非现实]语气。]

#ex[
#sublist[
#sub("a.", [
#table(columns: 9, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Esli], [ja], [pribudu], [na], [vokzal,], [menja], [posadjat], [v], [tjur’mu.], [if], [I], [arrive.#sc[ind]], [at], [station], [me], [put.#sc[ind]], [in], [prison])#linebreak() ‘If I arrive at the station, they will throw me in prison.’
])
#sub("b.", [
#table(columns: 11, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Esli], [by], [ja], [pribyl], [na], [vokzal,], [menja], [by], [posadili], [v], [tjur’mu.#h(1em)], [if], [#sc[cond]], [I], [arrive.#sc[cond]], [at], [station], [me], [#sc[cond]], [put.#sc[cond]], [in], [prison])#linebreak() ‘If I had shown up at the station, they would have thrown me in prison.’
])
] 
]

假设条件句与反事实条件句之间的对比也可以用其他方式标记。爱尔兰语有两个不同的表示“如果”的词：#en[dá] 用于反事实条件句（#exr("ex:19.17")a），而 #en[má] 用于假设条件句（#exr("ex:19.17")b）。#footnote[McCloskey #cite(<McCloskey2001>)。] 威尔士语和一些阿拉伯语方言也报告有类似情况。

#ex[
#sublist[
#sub("a.", [
#table(columns: 8, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Dá], [leanfadh], [sé], [dá], [chúrsa,], [bheadh], [deireadh], [leis.], [if], [follow.#sc[cond]], [he], [of.his], [course], [be.#sc[cond]], [end], [with.him])#linebreak() ‘If he had persisted in his course, he’d have been finished.’
])
#sub("b.", [
#table(columns: 9, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Má], [leanann], [tú], [de], [do], [chúrsa,], [beidh], [aithreachas], [ort.], [if], [follow.#sc[pres]], [you], [of], [your], [course], [be.#sc[fut]], [regret], [on.you])#linebreak() ‘If you persist in your (present) course, you’ll be sorry.’
])
] 
]

在 Tolkapaya（也称西雅瓦派语）这一北美尤曼语系语言中，反事实句通过附着于后件从句助动词的后缀 #en[-th] 与其他条件句区分（#cite(<HardyGordon1980>)）。在其他（非条件）语境中，这个后缀用于标记“非事实”命题，包括“失败的尝试、未实现的愿望、描述以前存在但不再存在的状态，以及一个事件的实现排除了另一个事件实现的情境”（#cite(<HardyGordon1980>)：191）。

在婆罗洲东北部使用的 Kimaragang Dusun 语中也发现非常类似的情况（#cite(<Kroeger2017>)）。沮丧小品词 #en[dara] 出现在表达失败尝试、未实现愿望或意图、不再成立的前状态以及徒劳所做之事的主句中。这同一个小品词出现在反事实条件句的后件从句中，如 #exr("ex:19.18") 所示，把反事实句与像 #exr("ex:19.19") 那样的其他类型条件句区分开。注意即使在未能实现的情境本应早于说话时间的情况下，反事实句后件仍使用非过去时，如（#exr("ex:19.18")b）所示。

#ex[
#sublist[
#sub("a.", [
#table(columns: 11, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Ong], [noguring], [no], [koniab], [ino,], [atanaman], [no], [do], [paray], [benoy], [#en[dara].], [if], [plowed.#sc[potent.pst]], [already], [yesterday], [that], [planted.#sc[potent.npst]], [already], [#sc[acc]], [rice], [today], [#sc[frus]])#linebreak() ‘If that (field) had been plowed yesterday, it could have been planted with rice today.’
])
#sub("b.", [
#table(columns: 10, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Amu], [#en[dara]], [agamit], [i], [kambing], [ong], [konoko], [ginipit], [sid], [susut.], [#sc[neg]], [#sc[frus]], [caught.#sc[potent.npst]], [#sc[nom]], [goat], [if], [not], [trapped#sc[.pst]], [#sc[loc]], [below])#linebreak() ‘The goat could not have been caught if we hadn’t trapped it under the house.’
])
] 
]

#ex[
#sublist[
#sub("a.", [
#table(columns: 10, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Ong], [amu], [nu], [ibaray], [ino], [siin], [dino,], [mangan], [tekaw], [posutay.], [if], [#sc[neg]], [you], [pay], [that], [money], [that], [#sc[aux]], [I.you], [cane])#linebreak() ‘If you don’t pay that money I’ll cane you.’
])
#sub("b.", [
#table(columns: 7, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Kaanak=i’], [dati], [yalo], [dilo’], [ong], [sumambat], [do=duktur.], [able.to.bear.child=#sc[emph]], [#sc[prob]], [#sc[3sg]], [that], [if], [meet], [#sc[acc]=doctor])#linebreak() ‘She could probably have children if she goes to the doctor.’
])
] 
]

一些语言根本不标记假设性程度，至少在其最常见的条件句模式中不标记。在这些语言中，单个句子可以在现实、假设和反事实条件读法之间有歧义；意图意义必须由语境决定。例如 #exr("ex:19.20") 中的日语句子既可以解释为假设条件句（表达一个儿子在行动中失踪的父亲的希望），也可以解释为反事实条件句（表达一个儿子已阵亡的父亲的悲伤）。Comrie #cite(<Comrie1986>) 提到汉语普通话和印度尼西亚语是类似歧义为常态的其他语言例子。

#ex[

#table(columns: 6, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Musuko=ga], [ikite], [i-tara,], [ii], [noni], [naa!], [son=#sc[nom]], [alive], [be-if], [good], [though], [#sc[exclam]])#linebreak() ‘If my son is alive, I’ll be so happy.’#linebreak()
or: ‘If my son were alive, I would be so happy.’#footnote[Akatsuka#cite(<Akatsuka1985>, supplement: [627]).]

]

总结起来，反事实条件句在许多语言中获得独特标记，但并非所有语言都如此。现在让我们回到第 #ref(<sec:19.1>, supplement: none) 节提出的根本问题：#en[if] 意味着什么？

=== 实质蕴涵的局限 <sec:19.4>
在#ref(<sec:9>, supplement: none)中，我们提出了支持 Grice 对英语 #en[and] 和 #en[or] 分析的证据。Grice 提出这些词的词汇语义内容实际上等价于其逻辑对应项（$∧$ 和 $∨$），而表面上的意义差异最好理解为会话隐涵。这一方法似乎对这两个词相当有效；类似方法对英语 #en[if] 有效吗？Grice 论证有效，特别提出英语 #en[if] 的词汇语义内容等价于实质蕴涵算子（$→$）。然而有许多理由相信这一方法对 #en[if] 不会有效。

第一，如果 #en[if] 真正意味实质蕴涵，那么实质蕴涵的真值表预测 #exr("ex:19.21") 中的句子都应为真。（回想 $p→ q$ 只在 $p$ 真且 $q$ 假时为假。）然而这与我们对这些句子的直觉不符；大多数英语说话人很不愿意说它们中任何一个为真。

#ex[
#sublist[
#sub("a.", [
If Socrates was a woman then $1+1=3$.#footnote[#link("http://en.wikipedia.org/wiki/Material_conditional")[http://en.wikipedia.org/wiki/Material_conditional]] #linebreak()
])
#sub("b.", [
If the Amazon flows through Paris then triangles have three sides.#linebreak()
])
#sub("c.", [
If the  Chinese invented gunpowder then Martin Luther was  German.
])
]

]

使这些句子显得如此古怪的是前件与后件之间没有关系。无论 #en[if] 意味着什么，它似乎要求存在某种这样的关系。Grice 论证这种前件与后件之间有关系的推理只是会话隐涵。另有几位作者也提出 #en[if] 的语义内容就是实质蕴涵，而两者之间的表面差异是语用的而非语义的。其他作者试图通过提出 #en[if p then q] 表达如下主张来说明前件与后件之间关系的要求：$p→ q$ 在所有可能世界中都为真，即在任何可想象的情境中都为真。#footnote[Lewis #cite(<Lewis1918>)，转引自 von Fintel #cite(<vonFintel2011>)。] 但任何从实质蕴涵推导 #en[if] 意义的尝试都必须处理若干问题。

正如#ref(<sec:4>, supplement: none)所讨论的，实质蕴涵算子的意义完全由其真值表定义。我们需要知道 #en[p] 和 #en[q] 两者的真值（而无其他）才能确定 $p→ q$ 的真值。但这与我们对英语条件句真假的判断不符。一个胜任的母语者在不知道两个分句各自是否表达真命题的情况下，完全可能相信句子 #exr("ex:19.22") 为真。#exr("ex:19.22") 所断言的不是特定的真值组合，而是分句意义之间的关系。#footnote[本段和下一段的材料基于 Podlesskaya #cite(<Podlesskaya2001>) 的观察。]

#ex[

If this test result is accurate, your son has TB.

]

这一点进一步由如下事实证明：除了陈述句，疑问句和祈使句也可以出现在条件句的后件从句中，如 #exr("ex:19.23") 所示。这很重要，因为疑问句和祈使句不能被赋予真值。

#ex[
#sublist[
#sub("a.", [
If you are offered a fellowship, will you accept it?#linebreak()
])
#sub("b.", [
If you want to pass phonetics, memorize the IPA chart!
])
]

]

最后，正如我们将在下面更详细论证的，像 #exr("ex:19.24") 这样的言语行为条件句中的前件并不规定后件为真的条件，而是规定后件所实施言语行为可能适切的条件。#footnote[为了在假设 #en[if] 等价于实质蕴涵算子的情况下说明这类例子，我们可以把它们解释为条件言语行为；那么（#exr("ex:19.24")c）将有一个大致如下的解释：“如果我被允许这么说，那么我在此断言你看起来气色不好。”但实际上说（#exr("ex:19.24")c）的人似乎在无条件地断言后件；只有断言的适切性是有条件的。]

#ex[
#sublist[
#sub("a.", [
If you have a pen, may I please borrow it?#linebreak()
])
#sub("b.", [
If you want my advice, don’t invite George to the party!#linebreak()
])
#sub("c.", [
If I may say so, you do not look well.
])
]

]

即使我们只聚焦真值，$→$ 的逻辑属性作出的预测似乎对英语 #en[if] 也不成立。例如，容易证明（由 $→$ 的真值表）$¬(p→ q)$ 在逻辑上蕴涵 $p$。所以如果 #en[if] 的语义值是实质蕴涵，任何相信（#exr("ex:19.25")a）为假的人都承诺相信（#exr("ex:19.25")b）为真。然而说话人相信两个陈述都为假似乎并不逻辑不一致。

#ex[
#sublist[
#sub("a.", [
If I win the National Lottery, I will be happy for the rest of my life.#linebreak()
])
#sub("b.", [
I will win the National Lottery.
])
]

]

反事实句给实质蕴涵分析提出若干特殊问题。我们这里仅提一个著名例子，如 #exr("ex:19.26") 所示。#footnote[该例来自 Lewis #cite(<Lewis1973a>)。] 容易证明 $p→ q$ 逻辑上蕴涵 $(p ∧ r) → q$。所以如果 #en[if] 的语义值是实质蕴涵，任何相信（#exr("ex:19.26")a）为真的人都应承诺相信（#exr("ex:19.26")b）为真。然而说话人相信第一个陈述为真而相信第二个为假似乎并不逻辑不一致。

#ex[
#sublist[
#sub("a.", [
If kangaroos had no tails, they would topple over.#linebreak()
])
#sub("b.", [
If kangaroos had no tails and they used crutches, they would topple over.
])
]

]

许多其他类似例子已被指出，人们提出了各种解决方案。#footnote[参见 von Fintel #cite(<vonFintel2011>) 的良好总结；也见 #cite(<Gazdar1979>, supplement: [83–87]) 和 #cite(<Bennett2003>, supplement: [ch2–3])。] 正如我们在上面第 #ref(<sec:19.1>, supplement: none) 节所指出的，即使实质蕴涵在逻辑上不等价于英语 #en[if]，这也不意味着它与自然语言语义学无关。它始终将是语义学家使用的逻辑元语言的重要部分。但鉴于实质蕴涵与英语 #en[if] 之间的许多显著差异，寻找某种其他方式把握 #en[if] 的意义看来是合理的。

=== #en[If] 作为量词限制语 <sec:19.5>
Kratzer #cite(<Kratzer1986>) 基于 Lewis #cite(<Lewis1975>) 的一个建议，提出了一种定义 #en[if] 意义的根本不同方法。正如我们在#ref(<sec:14>, supplement: none)中提到的，Lewis 把 #en[always]、#en[sometimes]、#en[usually]、#en[never] 这类副词分析为“非选择性量词”，因为它们可以对各种事物量化：时间（如 #exr("ex:19.27")，使用 #en[d] 作为天的变量）、个体（如 #exr("ex:19.28")）、情境等。

#ex[

If it is sunny, we #en[always/usually/rarely/sometimes/never] play soccer.#footnote[Lewis#cite(<Lewis1975>).]#linebreak()
#en[always]:  \[#en[all] $d$: $"SUNNY"(d)$\] we play soccer on $d$#linebreak()
#en[sometimes]: \[#en[some] $d$: $"SUNNY"(d)$\] we play soccer on $d$#linebreak()
#en[usually]: \[#en[most] $d$: $"SUNNY"(d)$\] we play soccer on $d$#linebreak()
#en[rarely]: \[#en[few] $d$: $"SUNNY"(d)$\] we play soccer on $d$#linebreak()
#en[never]: \[#en[no] $d$: $"SUNNY"(d)$\] we play soccer on $d$

]

#ex[

If a man wins the lottery, he #en[always/usually/rarely/sometimes/never] dies happy.#linebreak()
#en[always]:  \[#en[all] $x$: $"MAN"(x) ∧ "WIN"(x,"lottery")$\] $"DIE_HAPPY"(x)$#linebreak()
#en[sometimes]:  \[#en[some] $x$: $"MAN"(x) ∧ "WIN"(x,"lottery")$\] $"DIE_HAPPY"(x)$#linebreak()
#en[usually]:  \[#en[most] $x$: $"MAN"(x) ∧ "WIN"(x,"lottery")$\]   $"DIE_HAPPY"(x)$#linebreak()
#en[rarely]:  \[#en[few] $x$: $"MAN"(x) ∧ "WIN"(x,"lottery")$\]     $"DIE_HAPPY"(x)$#linebreak()
#en[never]:  \[#en[no] $x$: $"MAN"(x) ∧ "WIN"(x,"lottery")$\]       $"DIE_HAPPY"(x)$

]

正如这些例子所示，条件从句可以用来规定对哪些情境、个体或时间单位进行量化。然而 Lewis 指出，很难准确说明 #en[if] 在这样的例子中意味着什么。条件从句的前件为量词的限制贡献材料，而后件规定量词辖域内的材料。但注意这些表达式中没有与词 #en[if] 对应的意义元素。Lewis 得出结论：在这一构式中，#en[if] “除了限制副词之外没有意义”。

Kratzer #cite(<Kratzer1986>) 提出 Lewis 的分析可以扩展到所有直陈（即非反事实）标准条件句。如果条件句在后件中含有类量词元素，词 #en[if] 仅起语法标记作用，引入对量词限制有贡献的材料。这在 #exr("ex:19.29") 中对普通量词短语得到说明，在 #exr("ex:19.30") 中对认识情态与道义情态得到说明。

#ex[
#sublist[
#sub("a.", [
#en[Every student will succeed if he works hard.]#linebreak()

  
\[#en[all] $x$: $"STUDENT"(x) ∧ "WORK_HARD"(x)$\] $"SUCCEED"(x)$
])
#sub("b.", [
#en[No student will succeed if he goofs off.]#linebreak()

  
\[#en[no] $x$: $"STUDENT"(x) ∧ "GOOF_OFF"(x)$\] $"SUCCEED"(x)$
])
] 
]

#ex[
#sublist[
#sub("a.", [
#en[ If John did not come to work, he must be sick.]  \[epistemic necessity\]#linebreak()
  

  \[#en[all] $w$: ($w$ is consistent with what I know about the actual world) $∧$#linebreak()
  (the normal course of events is followed as closely as possible in $w$) $∧$#linebreak()
  (John did not come to work in $w$)\] $"SICK"(j)$ in $w$
])
#sub("b.", [
#en[If John did not come to work, he must be fired.]  \[deontic necessity\]#linebreak()
  
  
  \[#en[all] $w$: (the relevant circumstances of the actual world are also true in $w$) $∧$
  (the relevant authority’s requirements are satisfied as completely as possible in $w$) $∧$
  (John did not come to work in $w$)\] $"FIRED"(j)$ in $w$
])
] 
]

Kratzer 提出，当条件句不含显性类量词元素时，#en[if] 的出现引导听者假定一个默认量词。在某些语境中，这个默认元素是认识必然性，如（#exr("ex:19.31")a）所示。在其他语境中，默认元素可以是类指频率，如（#exr("ex:19.31")b）所示。#footnote[例子来自 von Fintel #cite(<vonFintel2011>)。正如我们将在此#ref(<sec:21>, supplement: none)中看到的，英语一般现在时具有特殊属性，解释了像（#exr("ex:19.31")b）这样的例子的类指频率解释。]

#ex[
#sublist[
#sub("a.", [
#en[If John left at noon, he’s home by now].
#h(1fr)  \[implied: epistemic necessity\]#linebreak()
  
  
  \[#en[all] $w$: ($w$ is consistent with what I know about the actual world) $∧$#linebreak()
  (the normal course of events is followed as closely as possible in $w$) $∧$#linebreak()
  (John left at noon in $w$)\] $"HOME"(j)$ in $w$ (by time of speaking)
])
#sub("b.", [
#en[If John leaves work on time, he has dinner with his family].#linebreak()
#h(1fr) \[implied: generic frequency\]#linebreak()
  
  
  \[#en[all] $d$: ($d$ is a day) $∧$ (John leaves work on time in $d$)\] John has dinner with his family in $d$
])
] 
]

Kratzer #cite(<Kratzer1986>, supplement: [11]) 如下总结她的提议：

#quotebox[
条件句的历史是一个句法错误的故事。自然语言的逻辑形式中没有二位 #en[if] … #en[then] 连接词。#en[If] 从句是限制各种算子辖域的装置。每当没有显性算子时，我们必须设定一个。
]

她的要点是，条件意义，即前件与后件之间关系的感觉，并非由词 #en[if] 编码。相反，它来自量化本身的结构。#en[If] 的功能是把某些材料（前件）标记为属于量词的限制而非辖域。

#en[If]“不携带任何独特的条件意义”#footnote[von Fintel #cite(<vonFintel2011>)。] 这一提议可能得到如下观察的支持：条件读法可以在两个分句完全并置而没有任何标记的句子中出现，如（#exr("ex:19.31")–#exr("ex:19.33")）所示。

#ex[
#sublist[
#sub("a.", [
“Listen,” Renda said, “#en[we get to a phone we’re out of the country before morning].”
])
#sub("b.", [
“He could have been a little rusty early on, and then the inning he gave up four runs I think he kind of lost his composure a little bit,” Orioles manager Sam Perlozzo said. “#en[He just did a little damage control in that situation, we’re OK].”#footnote[#link("http://itre.cis.upenn.edu/~myl/languagelog/archives/004524.html")[http://itre.cis.upenn.edu/~myl/languagelog/archives/004524.html]]
])
] 
]

#ex[

INIGO: We’re really in a terrible rush.#linebreak()
MIRACLE MAX: Don’t rush me, sonny.#linebreak()
  #en[You rush a miracle man, you get rotten miracles].#footnote[From the 1987 movie #en[The Princess Bride].]

]

=== 反事实条件句 <sec:19.6>
Lewis–Kratzer 提议对理解条件句意义如何组合推导提供了很大帮助。然而为某些类型条件句确定正确意义仍是一个重大挑战。#footnote[本节大量借鉴 von Fintel #cite(<vonFintel2012>)。] 反事实句是特别有挑战性的情况。考虑（#exr("ex:19.34")a）中假设条件句与（#exr("ex:19.34")b）中反事实条件句之间的对比。#footnote[反事实条件句与假设条件句常分别称为“虚拟式”和“直陈式”条件句；但正如我们在第 #ref(<sec:19.3>, supplement: none) 节指出的，动词形态与假设性程度之间并不总是完美相关。]

#ex[
#sublist[
#sub("a.", [
If Shakespeare did not write #en[Hamlet], someone else did.#linebreak()
])
#sub("b.", [
If Shakespeare had not written #en[Hamlet], someone else would have.#footnote[These examples come from Morton#cite(<Morton2004>).]
])
]

]

大多数英语说话人可能同意（#exr("ex:19.34")a）中假设条件句为真，但可能判断（#exr("ex:19.34")b）中反事实条件句为假。这一对比表明必定有某种不同的解释规则适用于反事实条件句。我们说过反事实条件句预设前件为假；但这本身不足以使句子（#exr("ex:19.34")b）整体被视为假。注意即使相信（#exr("ex:19.34")a）中前件为假（即相信莎士比亚确实写了 #en[Hamlet]）的说话人，也可能判断整个句子为真。

理想情况下我们希望对两类条件句应用相同的 #en[if] 分析，但这会使解释 #exr("ex:19.34") 中两个结构上非常相似的句子为何有不同真值条件变得困难。使（#exr("ex:19.34")b）中反事实条件句如此古怪的是，它似乎暗示我们世界中有某种东西使 #en[Hamlet] 的写作成为不可避免的。（#exr("ex:19.34")a）中假设条件句不带这种推理。我们如何说明这一差异？

上一节我们勾勒了一个解释不含显性量词的条件句的程序。在许多语境中，必须假定一个认识必然情态词才能得到意图解释。句子的真值条件通过把前件内容加入关于现实世界所知的内容来计算，以推导出对可能世界集合的适当限制。这一程序为（#exr("ex:19.34")a）中的假设条件句产生大致如 #exr("ex:19.35") 的解释。直觉上这感觉是合理的解释。我们对世界所知的一部分是戏剧不会长在树上，所以如果像 #en[Hamlet] 这样的戏剧存在（关于现实世界所知的另一部分），那么必定有人写了它。

#ex[

\[#en[all] $w$: ($w$ is consistent with the available evidence) $∧$ (the normal course of events is followed as closely as possible in $w$) $∧$ (Shakespeare did not write #en[Hamlet] in $w$)\] someone else wrote #en[Hamlet] in $w$

]

对于（#exr("ex:19.34")b）中的反事实条件句，过程更复杂。我们不能简单地把前件内容加入关于现实世界所知的内容，因为前件被假定在现实世界中为假。

假设条件句与反事实条件句之间的两个基本差异似乎与此相关。第一，正如我们在第 #ref(<sec:19.5>, supplement: none) 节看到的，假设条件句可以用来表达简单（非情态）量化意义，如 #en[No student will succeed if he is lazy]。相比之下反事实条件句总是情态的。它们对世界可能如何不同的其他方式作出主张，即关于某些可能世界类别的概括。

第二，当假设条件句被解释为表达隐性情态时，如（#exr("ex:19.34")a），这种情态的意味通常是认识的。假设条件句选择前件为真的世界，并暗示现实世界可能是这些世界之一。这就是为什么 #exr("ex:19.35") 使用认识情态基，我们在第 #ref(<sec:16.3.2>, supplement: none) 节将其定义为“挑出与关于现实世界所知一致的、即与可用证据一致的世界”。换句话说，假设条件句选择“认识上可及”的世界。

反事实条件句不是这样。反事实条件句选择至少在某个方面不同于现实世界的世界，即前件（假定在现实世界中为假）为真。因此反事实条件句需要不同种类的 情态基，即#sc[情境]基，它挑出某些相关情境成立的世界。

例如，解释反事实条件句的一种方式可能是说它对那些前件为真、但在其他方面尽可能类似于现实世界的可能世界进行量化。粗略地说，（#exr("ex:19.34")b）可以释义如下：“在所有莎士比亚没有写 #en[Hamlet] 但在其他方面尽可能类似于现实世界的世界 w 中：其他某个人在 w 中写了 #en[Hamlet]。”

现在“尽可能类似”这个短语诚然模糊，人们自然怀疑用这一标准限制量化辖域是否对确定句子意义很有帮助。然而一些作者论证该术语的模糊性和语境依赖性实际上是有益的，因为反事实句本身有些模糊，正确解释严重依赖语境。#footnote[Lewis #cite(<Lewis1973a>, supplement: [91ff])、von Fintel #cite(<vonFintel2012>)。] 考虑 Quine #cite(<Quine1960>, supplement: [221]) 的下列例子：

#ex[
#sublist[
#sub("a.", [
If Caesar were in command, he would use the atom bomb.#linebreak()
])
#sub("b.", [
If Caesar were in command, he would use catapults.
])
]

]

现实世界的某个给定特征在确定两个世界之间的相对接近程度时可能被赋予或多或少的优先性，这取决于各种语境因素，包括说话人的目的。例如在（#exr("ex:19.37")a）中，恺撒的无情本性可能优先于他的历史背景，但在（#exr("ex:19.37")b）中他那个时代的技术资源被赋予更高优先性。说话人的目的在确定每种情况下应使用哪个排序来源方面起重要作用。Quine #cite(<Quine1960>, supplement: [221]) 如下表达这一原则：

#quotebox[
虚拟式\[即反事实；PK\]条件句……取决于一种戏剧性投射：我们假装相信前件，然后看我们觉得后件多有说服力。反事实前件的假装世界中现实世界的哪些特征应被假定保留，只能根据对寓言作者编织寓言的可能目的的同情性感受来猜测。
]

这种一般方法有助于解释为什么（#exr("ex:19.26")a–b）中的反事实条件句（这里重述为（#exr("ex:19.36")a–b））有不同的真值条件。句子（#exr("ex:19.36")a）把量化辖域限制到与现实世界尽可能相似、除了袋鼠没有尾巴这一规定之外的世界。在这些世界中袋鼠大概不使用拐杖，因为那会构成与现实世界相比额外的非被迫差异。然而句子（#exr("ex:19.36")b）添加了额外规定：袋鼠在所有相关世界中使用拐杖。因此，相对于评价（#exr("ex:19.36")a）相关的世界，袋鼠在评价（#exr("ex:19.36")b）相关的世界中更可能摔倒。

#ex[
#sublist[
#sub("a.", [
If kangaroos had no tails, they would topple over.#linebreak()
])
#sub("b.", [
If kangaroos had no tails and they used crutches, they would topple over.
])
]

]

上面 #exr("ex:19.34") 中的一对句子与 #exr("ex:19.38") 中的著名对句相当类似。同样，（#exr("ex:19.38")a）中的假设条件句似乎为真，而大多数人可能判断（#exr("ex:19.38")b）中的反事实条件句为假。然而这个案例中的历史事实仍有争议且认识不足，这使得很难决定哪些比较点对确定“最相似”的可能世界是相关的。

#ex[
#sublist[
#sub("a.", [
If Oswald didn’t kill Kennedy, someone else did. #linebreak()
])
#sub("b.", [
If Oswald hadn’t killed Kennedy, someone else would have.#footnote[These examples come from Adams#cite(<Adams1970>).]
])
]

]

相反，考虑 #exr("ex:19.39") 中的反事实条件句。虽然并非每个人都会认为这个句子为真，但它至少作出了历史学家可以当作严肃假说考虑的主张：

#ex[

If John Wilkes Booth hadn’t killed Abraham Lincoln, someone else would have.

]

#exr("ex:19.39") 作出什么主张？基于上面的讨论，这个句子大致可以释义如下：“对于所有 Booth 没有杀死 Lincoln 但在相关方面在其他方面尽可能类似于现实世界的世界 w：其他某个人在 w 中杀死了 Lincoln。”在此语境中，与 1865 年 4 月 14 日（Lincoln 被枪击的夜晚）现实世界相关的相似点可能包括以下各项：

#xbullets((
[进行中的内战：李将军的军队已于 1865 年 4 月 9 日在弗吉尼亚投降，但战斗在南部和西部又持续了几个月；],
[首都华盛顿特区的位置，位于一个邦联州（弗吉尼亚）和一个名义上的联邦州（马里兰）之间的边界上，马里兰许多居民（包括 Booth）支持奴隶制并同情邦联；],
[那个时代保护总统的松散规定；],
[1865 年 4 月 11 日 Abraham Lincoln 的演讲在奴隶制支持者中激起的愤怒，他在演讲中宣布打算把投票权扩展到至少一些非裔美国人，包括那些为联邦而战的人。],
))

通过断言 Lincoln 的暗杀将发生在与现实世界共有这些属性（也许还有其他属性）的#en[任何]世界中，句子 #exr("ex:19.39") 似乎暗示暗杀是不可避免的。

关于反事实句还有很多可说，但进一步讨论将超出本书范围。我们现在转向条件句模式的另一种用法，我们将论证它贡献使用条件意义而非真值条件意义。

=== 言语行为条件句 <sec:19.7>
关联条件句常被称为#sc[言语行为条件句]，在本节我们试图理解为什么这个标签是适当的。让我们从考虑关联条件句如何使用开始。正如我们在第 #ref(<sec:19.2>, supplement: none) 节指出的，像 #exr("ex:19.40") 中的关联条件句使说话人承诺相信后件为真；这引出一个问题：为什么相信 #en[q] 的说话人会选择说 #en[if p then q] 而不只是 #en[q]？

#ex[
#sublist[
#sub("a.", [
If you are hungry, there’s some pizza in the fridge.#linebreak()
])
#sub("b.", [
If you need anything, my name is Arnold.#linebreak()
])
#sub("c.", [
I am planning to watch Brazil vs. Argentina tonight, if you are interested.#linebreak()
])
#sub("d.", [
You look like you need to sit down, if you don’t mind my saying so.
])
]

]

在这种情况下 #en[if] 从句的一个重要功能是防止非意图隐涵产生和/或引导听者朝向意图隐涵。#footnote[DeRose & Grandy #cite(<DeRoseGrandy1999>)、Franke #cite(<Franke2007>)。] 如果（#exr("ex:19.40")a）中的说话人只是宣布 #en[There’s some pizza in the fridge]，而在语境中话题不是剩饭，这个评论会显得不相关。这可能导致假定说话人遵守关联准则（见#ref(<sec:8>, supplement: none)）的听者去寻找使该陈述相关的隐涵。但语境可能不足以让听者成功完成这种尝试。（我该清理冰箱吗？这冰箱只应该放生物医学用品吗？）条件从句首先起关联模糊限制语作用，警告听者如果某些条件不成立，后面的陈述可能不相关。条件从句也起引导听者朝向意图隐涵的作用：在这个例子中，陈述 #en[There’s some pizza in the fridge] 意图作为间接言语行为，特别是提供或邀请吃点什么。

同样，（#exr("ex:19.40")b）中的 #en[if] 从句帮助听者正确地把后件中的断言解释为提供服务，而不是（例如）发起互相介绍。（#exr("ex:19.40")c）中的 #en[if] 从句帮助听者正确地把后件解释为邀请观看足球比赛。

#sc[关联条件句]这一术语反映了这一构式中 #en[if] 从句也许最常见的功能，即规定后件中的断言将相关的条件。关联性是作出断言的适切条件之一；因此说话人使用条件从句来避免作出不适切的断言。（#exr("ex:19.40")d）（#en[if you don’t mind my saying so]）中的 #en[if] 从句起礼貌模糊限制语作用，而不是关联模糊限制语；但基本功能再次是避免作出不适切的断言。

关联条件句的一个重要特征是后件完全不必是断言；其他言语行为也可能。下面的例子表明关联条件句的后件可以是命令（#exr("ex:19.41")a）或问题（#exr("ex:19.41")b–c）。

#ex[
#sublist[
#sub("a.", [
If you want my advice, ask her to marry you right away.#linebreak()
])
#sub("b.", [
If you have heard from Michael recently, how is he doing?#linebreak()
])
#sub("c.", [
What did you do with that left-over pizza, if you don’t mind my asking?
])
]

]

再次，这类例子中的 #en[if] 从句指实施后件所表达言语行为的适切条件。提问的适切条件之一是说话人相信听者能获得所请求的信息。（#exr("ex:19.41")b）中的 #en[if] 从句规定一个条件，在此条件下合理期望受话人会知道一些关于 Michael 当前情况的事情。（#exr("ex:19.41")a、c）中的 #en[if] 从句似乎分别处理命令和问题的准备条件，包括说话人与听者之间的关系，以及说话人在特定话题上感到可以自由建议或询问听者的程度。

鉴于这一构式可以用来模糊限制各种适切条件而不仅是关联性，更一般的术语#sc[言语行为条件句]似乎很适当。这个标签也暗示这些条件从句可以起言语行为修饰语作用，类似于我们在#ref(<sec:11>, supplement: none)讨论的言语行为状语。这一假说得到如下事实的支持：两个分句之间的条件关系可以用标准条件句来质疑，但用语行为条件句则不行。

包含问题的关联条件句如（#exr("ex:19.42")b）与“关于条件句的问题”如（#exr("ex:19.42")a）所示之间存在重要差异。#footnote[这一点由 van der Auwera #cite(<vanderAuwera1986>) 提出，该文也是 #exr("ex:19.42") 中例子的来源。]

#ex[
#sublist[
#sub("a.", [
Q: If you inherit, will you invest?#linebreak()
A: Yes, if I inherit, I will invest.
])
#sub("b.", [
Q: If you saw John, did you talk to him?#linebreak()
A: Yes, I talked to him.#linebreak()
A: \#Yes, if I saw John, I talked to him.
])
] 
]

在关于条件句的问题中（即疑问句中的标准条件句），条件意义是被质疑内容的一部分。因此把条件从句包括在回答中是自然且恰当的，如（#exr("ex:19.42")a）所示。然而在包含问题的言语行为条件句中，条件意义不是被质疑内容的一部分。相反，#en[if] 从句规定一个问题被恰当或适切提出的条件。因此把条件从句包括在回答中并不恰当，如（#exr("ex:19.42")b）所示，除非作为有点烦人的玩笑。这一对比表明言语行为条件句起言外修饰语作用，而不是句子核心命题内容的一部分。

有人注意到言语行为条件句与标准条件句之间的若干句法差异。#footnote[Bhatt & Pancheva #cite(<BhattPancheva2006>)。] 第一，言语行为条件句只能嵌入间接言语动词的补足语中，而不能在命题态度动词下 #exr("ex:19.43")。#footnote[例（#exr("ex:19.43")b）只允许独特读法：John 相信一个人的口渴导致啤酒出现在冰箱里。] 对标准条件句两种嵌入都可能 #exr("ex:19.44")。

#ex[
#sublist[
#sub("a.", [
\[\]John said that if you are thirsty there is beer in the fridge.
])
#sub("b.", [
\[\#\]John believes that if you are thirsty there is beer in the fridge.
])
]

]

#ex[
#sublist[
#sub("a.", [
John said that if he drinks too much wine he gets dizzy.#linebreak()
])
#sub("b.", [
John believes that if he drinks too much wine he gets dizzy.
])
]

]

第二，标准条件句允许后件由代词形式 #en[then] 引入 #exr("ex:19.45")，而言语行为条件句不允许 #exr("ex:19.46")。

#ex[
#sublist[
#sub("a.", [
If it does not rain, then we will eat outside.#linebreak()
])
#sub("b.", [
If I see him again, then I will invite him.
])
]

]

#ex[
#sublist[
#sub("a.", [
\#If I may be honest, then you are not looking good.#linebreak()
])
#sub("b.", [
\#If you want to know, then 4 isn’t a prime number.#linebreak()
])
#sub("c.", [
\#If you are thirsty, then there is beer in the fridge.
])
]

]

第三，荷兰语和德语的词序似乎表明标准条件句占据与言语行为条件句不同的结构位置。正如我们在#ref(<sec:18>, supplement: none)中提到的，荷兰语和德语是“动词第二位”（V2）语言。这意味着在主句中（更一般地，在不由补足语引导词引入的小句中），屈折动词或助动词必须紧接小句第一个成分。正如（#exr("ex:19.47")–#exr("ex:19.48")）中的荷兰语例子所示，#footnote[例（#exr("ex:19.47")–#exr("ex:19.48")）原来自 Iatridou #cite(<Iatridou1991>, supplement: [ch. 2])。] 标准条件句占据小句首位，导致屈折动词紧接条件从句。然而言语行为条件句不是这样。#exr("ex:19.48") 中主句主语必须位于动词之前这一事实表明条件从句完全不是主句的成分；它附着于句子中更高的节点。

#ex[
#sublist[
#sub("a.", [
#table(columns: 7, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [\[Als], [Jan], [weg-gaat\]], [ga], [ik], [ook], [weg.], [if], [John], [away-goes], [go], [I], [also], [away])#linebreak() ‘If John goes away, I will go away too.’ #h(1fr)    \[#sc[standard conditional]\]
])
#sub("b.", [
\*\[Als Jan weggaat\] ik ga ook weg.
])
] 
]

#ex[
#sublist[
#sub("a.", [
#table(columns: 10, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [\[Als], [je], [het], [wil], [weten\]], [4], [is], [geen], [priem], [getal.], [if], [you], [it], [want], [know], [4], [is], [no], [prime], [number])#linebreak() ‘If you want to know, 4 is not a prime number.’ #linebreak()
#h(1fr) \[#sc[speech act] #sc[conditional]\]
])
#sub("b.", [
\*\[Als je het wil weten\] is 4 geen priem getal.
])
] 
]

#exr("ex:19.49") 中的最小对显示词序如何在德语中区分标准条件句与言语行为条件句。#footnote[#exr("ex:19.49") 中的例子来自 Scheffler #cite(<Scheffler2013>, supplement: [102])。] （#exr("ex:19.49")a）中主句动词紧接条件从句，迫使它被解释为标准条件句：#en[I will stay home only if you need me]。相比之下，（#exr("ex:19.49")b）中主句动词跟随其主语 NP，迫使句子被解释为言语行为条件句：#en[I’ll be at home all day, and you can reach me there if you need me]。再次，词序事实表明标准条件句嵌入主句内，而言语行为条件句不是。

#ex[
#sublist[
#sub("a.", [
#table(columns: 12, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [], [\[Wenn], [du], [mich], [brauchst\],], [bleibe], [ich], [den], [ganzen], [Tag], [zu], [Hause.], [if], [you], [me], [need], [stay], [I], [the], [whole], [day], [at], [house], [])#linebreak() ‘\[If you need me\], (only then) I will stay at home all day.’ #linebreak()
#h(1fr) \[#sc[standard conditional]\]
])
#sub("b.", [
#table(columns: 12, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [], [\[Wenn], [du], [mich], [brauchst\],], [ich], [bleibe], [den], [ganzen], [Tag], [zu], [Hause.], [if], [you], [me], [need], [I], [stay], [the], [whole], [day], [at], [house], [])#linebreak() ‘\[If you need me\], I’ll be at home all day (anyway).’ #linebreak()
#h(1fr) \[#sc[speech act] #sc[conditional]\]
])
]

]

我们这里要提到的最后一个差异涉及代词作为受约束变量起作用的能力。出现在标准条件句前件从句中的代词可以被解释为受后件从句中量词短语约束。这在上面例 #exr("ex:19.29") 中看到过，这里重述为 #exr("ex:19.50")。然而这种解释在言语行为条件句中不可用，如 #exr("ex:19.51") 所示。这一对比提供额外证据，表明标准条件句的前件从句比言语行为条件句的前件从句更紧密地整合进主句句法中。#footnote[德语中类似例子参见 Ebert & Endriss 等 #cite(<EbertEtAl2008>)。]

#ex[
#sublist[
#sub("a.", [
\[Every student\]#subs[i] will succeed if he#subs[i] works hard.#linebreak()
])
#sub("b.", [
\[No student\]#subs[i] will succeed if he#subs[i] goofs off.
])
]

]

#ex[
#sublist[
#sub("a.", [
\#\[Every student\]#subs[i] should study trigonometry, if he#subs[i] wants my opinion.#linebreak()
])
#sub("b.", [
\#\[No student\]#subs[i] gave a very impressive speech, if he#subs[i] doesn’t mind my saying so.
])
]

]

让步条件句与关联条件句共有其中一些属性。例如，当后件包含 #en[then] 时让步意义丧失（#exr("ex:19.52")a），或当条件句嵌入命题态度动词的补足语时（#exr("ex:19.52")b）。但让步条件句的语义功能似乎相当不同于关联条件句的语义功能。

#ex[
#sublist[
#sub("a.", [
\#If you were the last man on earth, then I would not marry you.#linebreak()
])
#sub("b.", [
\#Mary believes that if John were the last man on earth, she would not marry him.
])
]

]

让步条件句与关联条件句之间的一些相似性似乎与如下事实有关：在两类中说话人都无条件地断言后件为真。这限制了可以触发的推理种类。例如，形如 #en[if] #en[p then q] 的标准条件句常产生一种会话隐涵：#en[p if and only if q]。各种作者试图用 Grice 的数量准则解释这一推理（常称为“条件强化”或“条件完善”），但该推理的性质仍有争议。#footnote[近期讨论参见 Horn #cite(<Horn2000>)、von Fintel #cite(<vonFintel2001>)。] 就我们当前目的而言，重要的是该推理只由标准条件句触发，如（#exr("ex:19.53")a）所示，而不由关联或让步条件句触发（#exr("ex:19.53")b–c）。

#ex[
#sublist[
#sub("a.", [
If you take another step, I’ll knock you down.#linebreak()
  (implicature: If you do not take another step, I will not knock you down.)#linebreak()
])
#sub("b.", [
If you are hungry, there is some pizza in the fridge.#linebreak()
  (does not implicate: If you are not hungry, there is no pizza in the fridge.)#linebreak()
])
#sub("c.", [
I wouldn’t marry you if you were the last man on earth.#linebreak()
  (does not implicate: I would marry you if you were not the last man on earth.)
])
]

]

我们在#ref(<sec:9>, supplement: none)提到了一个相关事实，即#en[modus tollens]（否定后件）规则对英语词 #en[if] 的所有用法并不成立。我们现在可以看到该规则对标准条件句成立（#exr("ex:19.54")a），但对关联或让步条件句不成立（#exr("ex:19.54")b–c）。

#ex[
#sublist[
#sub("a.", [
Mother said that if her meeting was cancelled, she would come home; but she’s not home, so I guess her meeting was not cancelled.#linebreak()
])
#sub("b.", [
Mother says that if we are hungry, there’s some pizza in the fridge; but there’s no pizza in the fridge, \#so I guess we are not hungry.#linebreak()
])
#sub("c.", [
I wouldn’t marry that man (even) if he became a millionaire; \#so if I end up marrying him, you will know that he did not become a millionaire.
])
]

]

人们自然要问，我们在第 #ref(<sec:19.5>, supplement: none) 节为 标准条件句勾勒的分析是否可以扩展来说明言语行为条件句。在#ref(<sec:18>, supplement: none)中，我们把 #en[because] 的真值条件用法与言语行为用法之间的对比分析为语用歧义的情况：单一涵义以两种不同方式使用。在真值条件用法中（#exr("ex:19.55")a），#en[because] 指示两个命题之间的因果关系。在言语行为用法中，#en[because] 指示命题真值与实施言语行为之间的因果关系。我们可以把（#exr("ex:19.55")b）释义为大致意味：“因为我想来看你，我在此问你今晚是否出门。”

#ex[
#sublist[
#sub("a.", [
Mary scolded her husband because he forgot their anniversary again.#linebreak()
])
#sub("b.", [
Are you going out tonight, because I would like to come and visit you.
])
]

]

对言语行为条件句可以采取某种平行方法。本节开头的讨论表明，言语行为条件句的前件规定后件所实施言语行为将适切的条件，而标准条件句中的前件规定后件所表达命题为真的条件。

=== 结语 <sec:19.8>
我们从如下直觉开始：在条件句 #en[if p]（#en[then) q] 中，#en[if] 从句描述 #en[then] 从句将为真的某种条件。我们注意到情态词有某种类似功能，因为情态算子（特别是必然情态标记）规定基本命题将为真的可能世界集合。在#ref(<sec:16>, supplement: none)中，我们把情态词分析为对可能世界的量词，而类似方法也可能适用于条件句。

条件句的量词分析进一步得到如下观察的支持：当条件句的后件从句含有量词类表达（例如 #en[all]、#en[usually]、#en[may] 等）时，词 #en[if] 似乎没有独立意义。相反，条件句的前件被加入量词的限制，如上面（#exr("ex:19.27")–#exr("ex:19.30")）所示。当后件中没有显性量词时，条件句的意义通常可以用认识必然性（或给定后件动词适当时态标记时，类指频率）很好地释义。

这种条件句量词分析似乎对假设条件句很有效，但条件形式的其他用法提出额外挑战。在反事实句的情况下，似乎需要更精细的手段来限制相关可能世界集合。在言语行为条件句的情况下，问题似乎不是后件的真，而是相关言语行为的适切性或恰当性。#en[if] 的所有各种用法能否统一在单一涵义下，仍是一个开放且讨论很多的问题。

#readingbox([延伸阅读], [
Von Fintel（2011）提供了条件句研究的良好介绍，包括该主题近期工作的总结。Comrie #cite(<Comrie1986>) 提供了该构式的有益类型学研究。Kratzer #cite(<Kratzer1986>) 为她自己的限制语分析提供了非常清楚可读的论证。Kearns #cite(<Kearns2000>, supplement: [61–64]) 提供了反事实条件句分析的简要而有帮助的介绍，von Fintel #cite(<vonFintel2012>) 提供了该主题的极好概述。Bhatt & Pancheva #cite(<BhattPancheva2006>) 讨论条件句的句法结构以及结构如何与意义相关。他们还对 #en[if] 的各种用法作了良好讨论。
])

#readingbox([讨论练习], [
#para[A: Types of conditionals.]

识别下列每个句子所表达的条件句类型。使用以下标签之一：#sc[标准、关联、让步]或#sc[事实]；对标准条件句，再加上以下之一：#sc[现实、假设、反事实]。

#xenum((
[即使你付我钱，我也不会吃那炖菜。],
[如果你现在下订单，我将免费附送电池。],
[如果你没有钱，你从哪里得到所有这些电子设备？],
[如果愿望是马，乞丐就会骑马。],
[我刚告诉你我今晚和客户有会面。而且如果我和客户有会面，我根本不可能和你去看比赛。],
[如果你喜欢海鲜，港口那边有一家很棒的餐厅。],
[如果你等了我，我就会嫁给你。],
[如果你保证不告诉任何人，我就给你看议程。],
))

#para[B: Restrictor analysis.]

用限制量词记号表达下列句子的解释，省略括号中的词：

#xenum((
[拳击手如果输了，很少有人出名。],
[字幕如果翻译错了，常常很搞笑。],
[如果 John 放弃希伯来语，他必须通过希腊语。],
[如果主教在布道，我们过去常常（星期天晚餐）迟到。],
))

])

#readingbox([家庭作业], [
#para[A: Types of conditionals.]

说明你如何使用#ref(<sec:19>, supplement: none)讨论的一些测试来确定下列例子中的条件从句是#sc[标准]条件句还是#sc[言语行为]条件句。

#ex[
 If you want my advice, I will do some research and send you an e-mail.

]

#ex[
 If you want my advice, Arnold is not the right man for you.
]

#para[B: Restrictor analysis.]

#ex[
#sublist[
#sub("a.", [
Most students are happy if they pass.
])
#sub("b.", [
If the light is on, Arthur must be at home.
])
#sub("c.", [
If it rains, I drive to work.
])
]

]

#ex[
 Use the restricted quantifier notation to express the two possible interpretations for the following sentence:#linebreak()
#en[Arthur may not visit Betty if she insults him.]

]

])
