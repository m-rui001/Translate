#import "../template.typ": *
#import "../refs.typ": *

== 使用条件意义 <sec:11>
=== 引言 <sec:11.1>
我们在#ref(<sec:2>, supplement: none)中提到的表达意义的一个特征性属性是独立性：表达意义“独立”于描述意义。例如，某人不同意某话语的表达内容却仍然同意说话人的陈述为真，并不会造成不一致。因此，除其他原因外，Potts #cite(<Potts2007c>) 把表达意义和描述意义说成属于规约意义的不同“维度”。

Grice #cite(<Grice1961>) 指出了这类独立性的另一个例子。在讨论（#exr("ex:11.1")a）这个基于维多利亚时代陈词滥调的例子时，格赖斯论证说，说出（#exr("ex:11.1")a）的说话人只#sc[断言]（#exr("ex:11.1")b）。如果（#exr("ex:11.1")b）为真，那么严格说来（#exr("ex:11.1")a）就不能被判定为假。

#ex[
#sublist[
#sub("a.", [
She is poor but she is honest.#linebreak()
])
#sub("b.", [
She is poor and she is honest. #cite(<Grice1961>, supplement: [127])
])
]

]

格赖斯主张 #en[and] 和 #en[but] 具有相同的真值条件意义。然而 #en[but] 一词提供了额外的“转折”意义成分，表明说话人相信贫穷与诚实之间存在潜在冲突或某种对比。这个额外的意义元素（隐含的对比或反预期）是 #en[but] 规约意义的一部分，不是从使用语境中派生的。然而在格赖斯看来，它不对陈述的真值条件有贡献。弗雷格在几十年前表达了非常相似的观点：

#quotebox[
#en[but] 一词与 #en[and] 的区别在于，用它就暗示随后的内容与从先前内容所预期的形成对比。言语中的这类暗示不影响思想\[即命题内容——PK\]。（#cite(<Frege1918>)）
]

然而，即使（#exr("ex:11.1")b）为真，有人像 #exr("ex:11.2") 中那样反对（#exr("ex:11.1")a）、声称 #en[but] 一词被误用，也完全自然。这种反对的核心不是（#exr("ex:11.1")a）中陈述的真，而是所选连词的恰当性。

#ex[

What do you mean “but”? There is no conflict between poverty and honesty!

]

这些论据表明，#en[but] 的转折意义不影响句子为真的条件，而是影响句子可以恰当使用的条件。处理这类情况时，区分#sc[真值条件意义]与#sc[使用条件意义]是有帮助的。#footnote[Gutzmann #cite(<Gutzmann2015>)。关于 #sc[使用条件]这一术语更早的用法，参见 Recanati #cite(<Recanati2004>)。] （#exr("ex:11.1")a）中断言的真值条件意义将等价于（#exr("ex:11.1")b）的意义，而转折含义来自 #en[but] 的使用条件意义。

本章将讨论真值条件意义与使用条件意义的差异，并说明各种类型的使用条件表达。我们在第 #ref(<sec:11.2>, supplement: none) 节基于 Christopher Potts 的工作讨论使用条件意义的定义和诊断属性，并用英语中某些似乎贡献使用条件而非真值条件意义的副词来说明这一讨论。本章其余部分考察其他语言中的一些使用条件表达：日语敬语（第 #ref(<sec:11.3>, supplement: none) 节）、韩语礼貌标记（第 #ref(<sec:11.4>, supplement: none) 节）、敬语代词和其他礼貌语域词汇选择（第 #ref(<sec:11.5>, supplement: none) 节），以及德语话语小品词（第 #ref(<sec:11.6>, supplement: none) 节）。

=== 识别使用条件意义 <sec:11.2>
除 #en[but] 外，格赖斯（1975）提出句子副词 #en[therefore] 是另一个规约意义不影响句子真值的词的例子：

#quotebox[
如果我说（得意地）#en[He is an Englishman; he is, therefore, brave]，那么凭借我词语的意义，我当然已经承诺他的勇敢是他身为英国人的结果（从之推出）。但虽然我说了他是个英国人，也说了他勇敢，我并不想说（在偏好的意义上\[即作为真值条件意义的一部分——PK\]）我说了他的勇敢从他是英国人推出……我并不想说，如果所讨论的后果不成立，我这句话严格说来就是假的。#h(1fr)#cite(<Grice1975>, supplement: [44])
]

格赖斯的意思是，副词 #en[therefore] 不像连词 #en[because] 或 #en[since]（见第 #ref(<sec:18>, supplement: none) 章）那样断言两个命题之间存在因果关系。相反，#en[therefore] 表明说话人对当前所断言命题的态度，即它是从先前内容作为逻辑后果推出的。副词 #en[nevertheless] 表明相反的态度，一种说话人方面的反预期感。但这些态度是被视为理所当然的，不是说话人所断言为真的内容的一部分。因此它们不能成为称说话人的话语为“假”的依据。

几十年前，弗雷格（1918）对 #en[still] 一词作过类似评论：

#quotebox[
用句子 #en[Alfred has still not come]，人们确实说了“阿尔弗雷德还没有来”，同时暗示他的到来是被期待的，但只是暗示。不能说因为阿尔弗雷德的到来未被期待，句子的涵义因此就是假的。#h(1fr)#cite(<Frege1918>)
]

格赖斯创造了#sc[规约隐涵]这一术语来指这类推理：不影响句子真值的规约的、语言编码的意义。格赖斯的术语选择一直是许多混淆的来源。格赖斯使用“隐涵”一词是因为他相信（像当时许多其他学者一样）句子意义（“所说内容”）可以被等同于真值条件意义。在这种观点下，任何不对真值条件有贡献的内容在性质上必定是语用的；因此有了“隐涵”这个标签。正如我们在第 9 章看到的，这一假定使人难以说明语用推理似乎影响句子真值条件的情况。使用条件意义提出了相反类型的挑战：不影响真值条件的规约意义。

本书将在很大程度上避免“规约隐涵”这一术语，而是（遵循 Gutzmann 2015）称为#sc[使用条件意义]。使用条件意义的核心定义性属性是：它们不改变句子为真的条件，而是改变句子可以恰当使用的条件。

格赖斯实际上对“规约隐涵”谈得很少，从未发展出成熟的分析。Christopher Potts 和其他人的近期工作试图澄清格赖斯最初的直觉，并大大扩展了归入这一类的表达范围。例子包括：

#xenum((
[],
[经典的“规约隐涵”触发语：#en[but, therefore, even] 等。],
[表达词与称号语],
[补充成分（插入性评论、同位语、非限制性关系从句）],
[评价副词（例如 #en[fortunately, surprisingly]）],
[言语行为修饰语（例如 #en[frankly, confidentially]）],
[传信标记（信息来源）],
[共同背景指示语（新/旧信息、数量模糊限制、意外标记等）],
[管理社会关系的表达（礼貌、熟悉、敬语等）],
))

==== 使用条件意义的诊断属性 <sec:11.2.1>
基于格赖斯在第 #ref(<sec:11.2>, supplement: none) 节开头引用的关于 #en[therefore] 的评论，Potts 提出了“规约隐涵”（即使用条件意义）的定义，包括以下几点：（i）使用条件意义（通常）是说话人的信念（“我当然已经承诺了#sc[我自己]”），因此在某种意义上是“说话人取向的”；（ii）它们是给定表达或构式内在规约意义的一部分（“凭借我词语的意义”），因此不可取消；（iii）它们不对作为话语主要点的真值条件内容有贡献。#footnote[Potts #cite(<Potts2005>)、Potts #cite(<Potts2012>)，另见 Horn #cite(<Horn1997>, supplement: [39])。]

Potts 用#sc[核心内容]（at-issue content）这一术语来指话语的主要点：陈述中断言或问题中询问的核心信息。因此在句子 #en[He is an Englishman; he is, therefore, brave] 中，格赖斯指出断言的核心内容是 #en[He is English and brave]。#en[therefore] 贡献的使用条件意义，即这两个属性之间存在某种因果关系，不是核心内容的一部分。

基于上面概述的定义，Potts 列出以下诊断特征，使我们能够把使用条件意义与其他种类的意义区分开。使用条件意义是：#footnote[Potts #cite(<Potts2015>)；类似的列表在 Potts #cite(<Potts2007c>) 中针对表达词给出。]

#xbullets((
[#sc[规约的]，即在性质上是语义的而不是语用的（按我们在#ref(<sec:9>, supplement: none)中对这些术语的定义）。它们必须作为给定词或构式意义的一部分被学习，不能从语境计算。],
[#sc[独立的]：与核心内容分离并在逻辑上独立。],
[#sc[次要的]：它们不针对定义核心内容的当前“讨论中的问题”（QUD），而是用来提供额外澄清、语境信息、编辑评论、评价等。],
[#sc[“无辖域的”]：由于使用条件意义不是核心内容的一部分，它们通常不被解释为落入小句否定、疑问语气等的辖域之内。它们常常即使嵌入从句中也对整个句子取辖域。],
))

你可能已经注意到这些属性类似于我们在#ref(<sec:2>, supplement: none)中列出的表达意义的属性。这并非偶然，因为表达词提供了使用条件意义的清楚例子。例（#exr("ex:11.3")a）中的表达词 #en[jerk] 反映了对彼得森的负面态度，这种负面态度是说话人的信念。受话人不必根据话语语境计算这种负面态度；它直接来自 #en[jerk] 一词的规约意义。它不是句子核心内容的一部分，所以即使受话人不认同这种负面态度，通常也不会使他视（#exr("ex:11.3")a）为假陈述。即使句子被否定或提问（#exr("ex:11.3")b–c），负面态度仍然被表达。

#ex[
#sublist[
#sub("a.", [
That jerk Peterson is the only economist on this committee.#linebreak()
])
#sub("b.", [
That jerk Peterson isn’t the only economist on this committee.#linebreak()
])
#sub("c.", [
Is that jerk Peterson the only economist on this committee?#linebreak()
])
]

]

这些属性大多也为预设在#ref(<sec:3>, supplement: none)中所共有。预设与“规约隐涵”之间的区分（或缺乏区分）一直是一个争议很大的主题，超出本书范围。#footnote[例如参见 Karttunen & Peters #cite(<KarttunenPeters1979>)、Bach #cite(<Bach1999>) 关于这一问题的两种不同观点。] Potts #cite(<Potts2005>) 和 Gutzmann #cite(<Gutzmann2015>) 都论证说，我们应把使用条件意义（或“规约隐涵”）视为不同于预设的一个独立范畴。Potts 指出，例如补充成分显然不是被预设的。它们通常具有信息性，而且如果它们表达的内容已经是共同背景的一部分，通常听起来会不自然地冗余。但对许多其他类型的使用条件意义来说并非如此。例如，敬语编码的社会关系通常会被说话人和受话人双方识别和同意。如果说话人以出人意料的方式使用敬语，效果也许可以比作一种预设失败。#footnote[Schlenker #cite(<Schlenker2007>) 和 Lasersohn #cite(<Lasersohn2007>) 论证表达意义可以被视为一种预设。] 不过就目前目的而言，我们将把预设与使用条件意义之间的确切关系留作开放问题。

==== 说话人取向副词 <sec:11.2.2>
本节我们将通过讨论英语中两类似乎贡献使用条件而非真值条件意义的句子副词来说明上面列出的诊断属性。#sc[评价副词]（例如 #en[(un)fortunately, oddly, sadly, surprisingly, inexplicably]）提供关于说话人对所表达命题的态度的信息。#sc[言语行为副词]（例如 #en[frankly]、#en[honestly]、#en[seriously]、#en[confidentially]）提供关于当前话语实施方式的信息。我们将使用#sc[说话人取向副词]这一术语作为包含这两类的统称。#footnote[#sc[评价副词]这一标签来自 Ernst #cite(<Ernst2009>)。Ernst 使用#sc[说话人取向副词]这一术语不仅包括评价副词和言语行为副词，还包括像 #en[probably] 这样的情态副词。Potts #cite(<Potts2005>) 用#sc[说话人取向副词]来指我称为#sc[评价副词]的类别。]

让我们考虑一些证据，支持这些说话人取向副词所贡献的核心意义具有使用条件意义所认定的属性：它们是规约的、独立的、次要的并且无辖域的。

==== 规约性

像 #en[surprisingly] 或 #en[confidentially] 这样的说话人取向副词所贡献的意义显然是规约的。它们就是这些词的词典条目中会列出的意义。它们不是可计算的，而必须一个词一个词地学习。

==== 独立性与次要性

由于说话人取向副词不对话语的核心内容有贡献，它们是不可#sc[质疑的]。换句话说，它们不能成为质疑断言为真的依据，如（#exr("ex:11.5")–#exr("ex:11.6")）所示。在两个例子中，B 的第一个回应质疑句子核心内容的某部分，这一质疑完全可以接受。第二个回应（标为 B$'$）质疑句子副词所贡献的内容，结果似乎有点不自然。

#ex[

#xbullets((
[#en[Curiously]/#en[fortunately] 市长从未问过所有这些钱是从哪里来的。],
[那不是真的；他上周才问过我。],
[\#那不是真的；他从未问过，但对此没有什么奇怪/幸运的。],
))

]

#ex[

#xbullets((
[#en[Frankly/confidentially]，琼斯不是这份工作最合格的候选人。],
[那不是真的；他是唯一拥有相关学位的候选人。],
[\#那不是真的；他不合格，但你说话并不坦率/并非私下说。],
))

]

当然，在回应这类陈述时，受话人很可能通过说类似 #en[I do not consider that to be curious/fortunate/…] 来表达对副词内容的不同意。关键问题是 #en[That’s not true] 这样的陈述在这些例子中是否恰当或适切。说话人之间对这些判断可能存在一些差异，但多数看法似乎是：误用说话人取向副词不足以作为宣布陈述为假的依据。

这些关于说话人取向副词的主张只适用于它们作句子副词的用法，即说话人用它们来描述自己的说话方式或对当前言语行为的态度。然而其中一些副词是多义的。许多言语行为副词还有第二个涵义，此时它们起方式副词的作用。在这种用法中，它们描述所报道言语行为的施事的方式。

英语句子副词最自由地出现在句首位置，如（#exr("ex:11.8")a）和（#exr("ex:11.9")a）；但其他位置也可能（通常副词通过停顿与句子其余部分隔开），如（#exr("ex:11.8")b–d）和（#exr("ex:11.9")b–d）所示。

#ex[
#sublist[
#sub("a.", [
#en[Curiously], the mayor never asked where all the money came from.
])
#sub("b.", [
The mayor, c#en[uriously], never asked where all the money came from.
])
#sub("c.", [
The mayor never asked, c#en[uriously], where all the money came from.
])
#sub("d.", [
The mayor never asked where all the money came from, c#en[uriously].
])
]

]

#ex[
#sublist[
#sub("a.", [
#en[Frankly/confidentially], Jones is not the best-qualified candidate for this job.
])
#sub("b.", [
Jones, #en[confidentially], is not the best-qualified candidate for this job.
])
#sub("c.", [
Jones is not, #en[frankly], the best-qualified candidate for this job.
])
#sub("d.", [
Jones is not the best-qualified candidate for this job, #en[frankly].
])
]

]

另一方面，方式副词通常出现在动词短语内，如（#exr("ex:11.10")A）所示，至少在基本（或中性）词序中如此。当像 #en[frankly] 或 #en[confidentially] 这样的副词形式用作方式副词时，它们确实对句子的核心内容有贡献。我们可以看到情况如此，因为如果这类副词被误用，断言的真就可以被质疑，如（#exr("ex:11.10")B）所示。

#ex[

#xbullets((
[琼斯向委员会#en[坦率地/私下]谈了他的犯罪记录。],
[那不是真的；他告诉了他们，但他说话并不坦率/并非私下说。],
))

]

许多评价副词在形态上与带命题补足语的形容词相关。在简单句中，副词和形容词可以互相释义，如（#exr("ex:11.13")–#exr("ex:11.15")）所示。

#ex[
#sublist[
#sub("a.", [
#en[Fortunately], Jones doesn’t realize how valuable this parchment is.#linebreak()
])
#sub("b.", [
It is #en[fortunate] that Jones doesn’t realize how valuable this parchment is.
])
]

]

#ex[
#sublist[
#sub("a.", [
#en[Curiously], the mayor never asked where all the money came from.#linebreak()
])
#sub("b.", [
It is #en[curious] that the mayor never asked where all the money came from.
])
] 
]

#ex[
#sublist[
#sub("a.", [
#en[Oddly], Jones never got that parchment appraised before he put it up for auction.#linebreak()
])
#sub("b.", [
It is #en[odd] that Jones never got that parchment appraised before he put it up for auction.
])
]

]

然而，评价形容词与相应的评价副词不同，它们确实对话语的核心内容有贡献。它们可以为质疑陈述的真提供依据，如 #exr("ex:11.16") 所示。

#ex[

#xbullets((
[市长从未问过所有这些钱是从哪里来的，这很#en[奇怪/幸运]。#linebreak()],
[那不是真的；他从未问过这一事实\{一点也不奇怪/非常不幸\}。],
))

]

识别核心内容的另一个重要方式是：只有话语的核心内容才能用来回答当前的“讨论中的问题”。#footnote[Roberts #cite(<Roberts1996>)、Ginzburg #cite(<Ginzburg1996>)。] 如例（#exr("ex:11.30")–#exr("ex:11.31")）所示，评价形容词和方式副词可以用来回答当前讨论中的问题（A1），但相应的句子副词不能（A2）。

#ex[

#xbullets((
[你对所遵循的程序有何看法？#linebreak()],
[琼斯在把那张羊皮纸拿去拍卖之前从未请人鉴定过，这很#en[奇怪]。#linebreak()],
[\##en[Oddly]，琼斯在把那张羊皮纸拿去拍卖之前从未请人鉴定过。#linebreak()],
))

]

#ex[

#xbullets((
[这些问题与委员会讨论得有多公开？#linebreak()],
[琼斯向委员会#en[坦率地]谈了他的犯罪记录（但对他的医疗问题只是谨慎地谈）。#linebreak()],
[\##en[Frankly]，琼斯向委员会谈了他的犯罪记录。#linebreak()],
))

]

这类例子支持我们早先的结论：评价形容词和方式副词贡献真值条件意义，而说话人取向副词贡献使用条件意义。

==== 无辖域性

这些说话人取向副词不是话语核心内容的一部分，进一步证据来自它们在否定和提问下的行为。当含有评价或言语行为句子副词的句子被否定或提问时，副词本身不能被解释为被否定或被提问的内容的一部分。例如，（#exr("ex:11.7")a）不能意指“最好的队赢了并不幸运”，而只能意指“最好的队没有赢，这很幸运”。例（#exr("ex:11.7")b）不能意指“他那只眼睛失明是不是很不幸？”而只能意指“他那只眼睛失明了吗？如果是，那很不幸”。像（#exr("ex:11.7")c）这样问题中的言语行为副词不是被提问内容的一部分，而一般描述提问的方式，或说话人希望受话人回答该问题的方式。正如这些例子所示，评价副词和言语行为句子副词不被解释为处于句子否定或疑问语气的辖域之下。

#ex[
#sublist[
#sub("a.", [
… the best team #en[fortunately] didn’t win on this occasion.#footnote[#link("http://sportwitness.ning.com/forum/topics/nextgen")[http://sportwitness.ning.com/forum/topics/nextgen]] #linebreak()
])
#sub("b.", [
Was it ok or did he #en[unfortunately] lose the vision in that eye?#footnote[#link("https://www.inspire.com/groups/preemie/discussion/rop-after-2-ops-scarring-is-pulling-the-retina-away/")[https://www.inspire.com/groups/preemie/discussion/rop-after-2-ops-scarring-is-pulling-the-retina-away/]] #linebreak()
])
#sub("c.", [
Is he, #en[frankly], combative enough? (referring to a potential presidential candidate)#footnote[#link("http://www.wbur.org/2011/12/21/romney-nh-6")[www.wbur.org/2011/12/21/romney-nh-6]]
])
]

]

当言语行为副词用于方式副词涵义时，它们确实对句子的核心内容有贡献。因此，这些副词可以被解释为被否定（#exr("ex:11.11")a）或被提问（#exr("ex:11.12")a）的命题内容的一部分。这与同样形式用作句子副词时的行为形成对比，后者不被解释为包含在否定（#exr("ex:11.11")b）或提问（#exr("ex:11.12")b）之下。

#ex[
#sublist[
#sub("a.", [
Jones did not inform the committee #en[confidentially] about his criminal record; he told them in a public hearing.#linebreak()
])
#sub("b.", [
Jones, #en[confidentially], did not inform the committee about his criminal record.
])
]

]

#ex[
#sublist[
#sub("a.", [
Did Jones tell you this #en[confidentially], or can we inform the other members of the committee?#linebreak()
])
#sub("b.", [
#en[Confidentially], did Jones tell the committee about this?
])
]

]

同样，评价副词的形容词对应词也是可以被否定（#exr("ex:11.17")）或提问（#exr("ex:11.18")）的命题内容的一部分。这一事实证实了我们早先的主张：这些形容词确实对话语的核心内容有贡献。

#ex[

It is not #en[odd] that Jones asked for an appraisal before he bought that parchment; it seems natural under the circumstances.

]

#ex[

A: Was it #en[odd] that Jones did not ask for an appraisal?#linebreak()
B. No, I think it was fairly natural under the circumstances.

]

总结起来，我们论证了英语中的评价副词和言语行为副词对它们所在的话语贡献使用条件意义而不是真值条件意义。我们论证的依据是它们反映说话人的信念和态度。它们独立于且次要于话语的核心命题内容。因此它们不能被否定或提问，也不影响陈述的真值。但显然这些副词贡献的意义是规约的：它必须被学习，而不是从使用语境中计算。

=== 日语敬语 <sec:11.3>
敬语是说话人用来对自认为社会地位高于自己的人表示尊重或敬意的语法标记。日语有两类主要的敬语。一类用来对句子中提及的人表示尊重，主语与非主语使用不同形式。我们把这类称为#sc[论元敬语]。另一类用来对受话人表示尊重，因此被视为礼貌言语的标记。这类常被称为“施为敬语”，因为它们表明关于当前言语事件语境的信息，特别是说话人与受话人之间的关系。我们将改称这第二类为#sc[受话人敬语]。#footnote[#en[论元敬语]这一术语改编自 Potts #cite(<Potts2005>)，他称这类为“论元取向敬语”。Harada #cite(<Harada1976>) 是英语中关于这些问题的首批详细讨论之一，称这类为“命题敬语”。Harada 是“施为敬语”这一术语的原始来源，用来指对受话人表示尊重的敬语，这一术语现在被广泛采用。]

使用论元敬语来表示说话人对句子中提及之人的尊重，如（#exr("ex:11.19")a）所示，它表示对主语名词短语所指对象（佐佐木教授）的尊重。使用受话人敬语来表示说话人对受话人的尊重，如（#exr("ex:11.19")b）所示。

#ex[
#sublist[
#sub("a.", [
#table(columns: 5, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Sasaki], [sensei=wa], [watasi=ni], [koo], [#strong[o]-hanasi.#strong[ni.nat]-ta.], [Sasaki], [teacher=#sc[top]], [1sg=#sc[dat]], [this.way], [speak.#sc[hon-past]])#linebreak() ‘Prof. Sasaki told me this way.’ #cite(<Harada1976>, supplement: [501])
])
#sub("b.", [
#table(columns: 5, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Watasi=wa], [sono], [hito=ni], [koo], [hanasi-#strong[masi]-ta.], [#sc[1sg]=#sc[top]], [that], [man=#sc[dat]], [this.way], [speak-#sc[hon-past]])#linebreak() ‘I told him (=that man) this way.’  (polite speech)  #cite(<Harada1976>, supplement: [502])
])
] 
]

论元敬语只允许用在提及社会地位高于说话人之人的句子中；句子（#exr("ex:11.20")a）不可接受，因为没有提及这样的人。但受话人敬语不受这一限制（#exr("ex:11.20")b）。

#ex[
#sublist[
#sub("a.", [
#table(columns: 2, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [\*Ame=ga], [#strong[o]-huri.#strong[ni.nat]-ta.], [rain=#sc[nom]], [fall.#sc[hon-past]])#linebreak() (intended: ‘It rained.’) #cite(<Harada1976>, supplement: [502])
])
#sub("b.", [
#table(columns: 2, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Ame=ga], [huri-#strong[masi]-ta.], [rain=#sc[nom]], [fall-#sc[hon-past]])#linebreak() ‘It rained.’  (polite speech)  #cite(<Harada1976>, supplement: [502])
])
] 
]

本节余下部分主要聚焦于受话人敬语。Potts #cite(<Potts2005>) 把受话人敬语分析为使用条件项，具体说是一种表达词。这意味着受话人敬语不对句子的真值条件核心内容有贡献。如果删除敬语标记，（#exr("ex:11.20")b）的真值条件不会改变。误用敬语（例如用来指社会地位较低的人），或在预期使用时省略敬语，不会使陈述为假，只会使其粗鲁和（或）不恰当。#footnote[感谢 Eric Shin Doi 对这些问题的非常有帮助的讨论，以及提供 #exr("ex:11.21") 中的例子。]

正如我们在 Potts 的提议下所预测的，敬语意义不能成为被否定或被提问的命题内容的一部分。（#exr("ex:11.21")a–b）感觉与（#exr("ex:11.20")b）一样礼貌；尊重的成分在（#exr("ex:11.21")a）中没有被否定，在（#exr("ex:11.21")b）中也没有被提问。

#ex[
#sublist[
#sub("a.", [
#table(columns: 3, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Ame=ga], [huri-#strong[mas-en]], [desi-ta.], [rain=#sc[nom]], [fall-#sc[hon-neg]], [#sc[cop-past]])#linebreak() ‘It didn’t rain.’  (polite speech)
])
#sub("b.", [
#table(columns: 2, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Ame=wa], [huri-#strong[masi]-ta-ka?], [rain=#sc[top]], [fall-#sc[hon-past-q]])#linebreak() ‘Did it rain?’  (polite speech)
])
] 
]

我们已经看到受话人敬语表达说话人的信念或态度。它们独立于且次要于话语的核心命题内容。它们不能被否定或提问，也不影响陈述的真值。因此它们清楚符合我们对使用条件意义的定义。

=== 韩语语体标记 <sec:11.4>
韩语也有与日语相同的两类敬语：论元敬语与受话人敬语。#footnote[Kim & Sells #cite(<KimSells2007>)] 作为受话人敬语系统的一部分，韩语在语法上区分六个礼貌等级，常称为#sc[语体]：正式、半正式、礼貌、熟悉、亲密和普通。#footnote[Martin #cite(<Martin1992>)、Pak #cite(<Pak2008>)、Sohn #cite(<Sohn1999>)] 第七个等级“超礼貌”曾用于称呼国王和王后；现在被认为古旧，主要用于祈祷。语体标记的选择取决于“（i）说话人与受话人之间的#en[关系]（例如亲密、礼貌），以及（ii）情境的#en[正式性]”。#footnote[Pak & Portner 等 #cite(<PakEtAl2013>)] 这些语体的用法，如 Pak #cite(<Pak2008>, supplement: [120]) 所描述，总结在表 #tr("extab:11.22") 中。

#tbl(caption: [表 11.1：韩语语体的使用（据 #cite(<Pak2008>, supplement: [120])）], body: [
#table(columns: 2, align: center + horizon, inset: (x: 5pt, y: 3.2pt), stroke: none, table.hline(stroke: 0.5pt), [Speech style], [Contexts of use], table.hline(stroke: 0.5pt), [Formal], [used for speaking to someone to whom deference is due (e.g., one’s superior or employer, a professor, a high official, etc.); or on formal occasions such as oral news reports and public lectures], table.hline(stroke: 0.5pt), [Semiformal], [could be used by a husband speaking to his wife, or by a younger superior speaking to an older subordinate; gradually disappearing from daily usage], table.hline(stroke: 0.5pt), [Polite], [used by adults for speaking to adults who are not close friends or family members; to address a socially equal or superior person; or by children speaking to adults in a polite way], table.hline(stroke: 0.5pt), [Familiar], [mostly used by male adults, for speaking to male adult friends, an adolescent, or a son-in-law], table.hline(stroke: 0.5pt), [Intimate#footnote[(“half-talk”)]], [used for talking to family members or close friends], table.hline(stroke: 0.5pt), [Plain], [used by adults for speaking to children or younger siblings, and by children among themselves; also used in written texts and newspapers])
])

语体由称为“句尾词”的动词后缀在语法上标记。因为韩语是 SOV 语言，主句动词通常出现在句末并承载句尾词。句尾词实际上是一个融合后缀，编码三个不同的语法特征：（a）语体（即礼貌）；（b）“特殊语气”（这里不讨论）；以及（c）句子类型（即句子语气；言外之力的语法指示）。#footnote[Sohn #cite(<Sohn1999>)、Pak #cite(<Pak2008>)。] 韩语有异常丰富的句子语气范畴清单。确切数目是一个有争议的话题；Sohn #cite(<Sohn1999>) 列出四大句子类型（陈述、疑问、祈使和“提议”或劝告），加上若干次要类型，包括告诫（警告）、许诺、感叹和统觉（新信息或当前感知的信息？）。四个语体与两种句子类型（陈述和祈使）的组合在表 #tr("extab:11.23") 中说明；句尾词用斜体排出。#footnote[这些例子取自 Pak & Portner 等 #cite(<PakEtAl2013>)。]

#tbl(caption: [表 11.2：韩语的陈述句和祈使句], body: [
#table(columns: 3, align: center + horizon, inset: (x: 5pt, y: 3.2pt), stroke: none, table.hline(stroke: 0.5pt), [], [Declarative], [Imperative], table.hline(stroke: 0.5pt), [Formal], [#table(columns: 2, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Chayk=ul], [ilk-ess-#en[supnita].], [book=#sc[acc]], [read-#sc[past-decl.form]])#linebreak() ‘I read the book.’], [#table(columns: 2, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Chayk=ul], [ilk-#en[usipsio].], [book=#sc[acc]], [read-#sc[imp.form]])#linebreak() ‘Please read the book!’], table.hline(stroke: 0.5pt), [Polite], [#table(columns: 2, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Chayk=ul], [ilk-ess-#en[eyo].], [book=#sc[acc]], [read-#sc[past-decl.pol]])#linebreak() ‘I read the book.’ ], [#table(columns: 2, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Chayk=ul], [ilk-#en[useyyo.]], [book=#sc[acc]], [read-#sc[imp.pol]])#linebreak() ‘Please read the book.’], table.hline(stroke: 0.5pt), [Intimate], [#table(columns: 2, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Chayk=ul], [ilk-ess-#en[e].], [book=#sc[acc]], [read-#sc[past-decl.int]])#linebreak() ‘I read the book.’], [#table(columns: 2, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Chayk=ul], [ilk-#en[e].], [book=#sc[acc]], [read-#sc[imp.int]])#linebreak() ‘Read the book!’], table.hline(stroke: 0.5pt), [Plain], [#table(columns: 2, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Chayk=ul], [ilk-ess-#en[ta].], [book=#sc[acc]], [read-#sc[past-decl]])#linebreak() ‘I read the book.’], [#table(columns: 2, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Chayk=ul], [ilk-#en[ela].], [book=#sc[acc]], [read-#sc[imp]])#linebreak() ‘Read the book!’])
])

像日语敬语一样，韩语语体标记贡献关于当前言语行为的信息，特别是说话人与听者之间的关系，而不是对话语的核心命题内容有贡献。在特定情境中使用错误的语体标记不会使陈述被认为为假，但会感觉不恰当。犯这种错误的说话人大概很快就会被明确纠正。此外，语体标记贡献的信息不能被否定或提问。（#exr("ex:11.24")b）中的否定陈述和（#exr("ex:11.24")c）中的问题感觉与（#exr("ex:11.24")a）中相应的肯定陈述一样礼貌，并且会在相同范围的情境中恰当。#footnote[感谢 Shin-Ja Hwang 对这些问题的非常有帮助的讨论。]

#ex[
#sublist[
#sub("a.", [
#table(columns: 2, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Pi=ka], [w-ayo.], [rain=#sc[nom]], [come-#sc[decl.pol]])#linebreak() ‘It is raining.’ (polite)
])
#sub("b.", [
#table(columns: 2, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Pi=ka], [an-w-ayo.], [rain=#sc[nom]], [#sc[neg]-come-#sc[decl.pol]])#linebreak() ‘It is not raining.’ (polite)
])
#sub("c.", [
#table(columns: 2, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Pi=ka], [w-ayo?], [rain=#sc[nom]], [come-#sc[decl.pol]])#linebreak() ‘Is it raining?’ (polite)  \[#cite(<Sohn1999>): 269–270\]
])
]

]

=== 其他礼貌标记方式 <sec:11.5>
像前两节讨论的那类敬语标记和语体标记没有核心描述内容，只有使用条件的话语修饰功能。然而，许多语言中有一些词既表达正常描述内容，又作为礼貌标记具有使用条件功能。

跨语言表示对受话人尊重或礼貌的最常见方式之一，是区分第二人称代词的礼貌形式与熟悉形式，例如法语 #en[vous] 与 #en[tu]、德语 #en[Sie] 与 #en[du] 等。马来语有一个非常复杂的第一和第二人称代词系统。中性的第一人称单数形式是 #en[saya]；#en[aku] 被认为更亲密，用于朋友和家人。#en[Beta] 是王室使用的第一人称单数形式，#en[patik] 是平民对王室说话时使用的第一人称单数形式。马来语没有真正中性的本族第二人称单数代词；#en[kamu]、#en[awak] 和 #en[engkau] 都在不同程度上感觉非正式或亲密。#en[anda] 一词是作为马来语国语标准化的一部分为填补这一空白而创造的，但在会话言语中很少使用。对王室或其他极受尊敬的人说话时，第二人称代词往往通过使用头衔、亲属称谓等来避免。

作为敬语手段的词汇替换不限于代词。巴厘语和爪哇语以其语体等级或语域而闻名。在这些语言中，数千个词项有两种或更多形式，例如巴厘语 #en[makita]（高）与 #en[edot]（低）“想要”；#en[sanganan]（高）与 #en[jaja]（低）“蛋糕”。#footnote[Arka #cite(<Arka2005>)。] 选择哪种形式由说话人和受话人的相对社会地位、种姓等决定。韩语和日语也有一些词的异根形式，例如韩语 #en[pap]（普通）与 #en[cinci]（礼貌）“米饭、饭”。这类词贡献的主要意义是对句子的真值条件内容；它们的使用条件礼貌功能在某种意义上是次要的。

=== 德语话语小品词 <sec:11.6>
德语和荷兰语以其大量话语小品词而闻名。这些小品词已被深入研究，但其意义难以定义或释义。出现在“中域”（即 V2/助动词位置与句末动词位置之间）的那些传统上在德语中称为 #en[Modalpartikeln]“情态小品词”，尽管它们并不表达标准意义上的情态。#footnote[Palmer #cite(<Palmer1986>, supplement: [45–46])。这些小品词另一个也许更好的名称是 #en[Abtönungspartikel]，它似乎暗示小品词为句子意义增添细微差别或色调。] Zimmermann #cite(<Zimmermann2011>, supplement: [2013]) 的一些例子和描述在 #exr("ex:11.25") 中给出。

#ex[
#sublist[
#sub("a.", [
Max ist #en[ja] auf See.#linebreak()
])
#sub("b.", [
Max ist #en[doch] auf See.#linebreak()
])
#sub("c.", [
Max ist #en[wohl] auf See.#linebreak()
‘Max is #sc[prtcl] at sea.’
])
]

#quotebox[

The sentences in (#exr("ex:11.25")a–c) do not differ in propositional content: they all have the same truth conditions…  A difference in the choice of the particle (#en[ja], #en[doch], #en[wohl]) leads to a difference in felicity conditions, however, such that each sentence will be appropriate in a different context. As a first approximation, (#exr("ex:11.25")a) indicates that the speaker takes the hearer to be aware of the fact that Max is at sea. In contrast, (#exr("ex:11.25")b) signals that the speaker takes the hearer not to be aware of this fact at the time of utterance. (#exr("ex:11.25")c), finally, indicates a degree of speaker uncertainty concerning the truth of the proposition expressed. In each case, the discourse particle does not contribute to the descriptive, or propositional, content of the utterance, but to its expressive content.

]

]

大多数德语情态小品词与属于某个标准词类的重读变体同音。例如，重读的 #en[ja] 表示“是”，重读的 #en[wohl] 表示“大概”。然而，当用作小品词时，这些词不重读，并呈现多种意义，其中许多难以释义或翻译。#en[ja] 和 #en[doch] 的一些变体意义在（#exr("ex:11.26")–#exr("ex:11.27")）中说明。

#ex[
#sublist[
#sub("a.", [
Die Malerei war #en[ja] schon immer sein Hobby.#linebreak()
#linebreak() ‘<#en[As you know]>, painting has always been his hobby.’
])
#sub("b.", [
Dein Mantel ist #en[ja] ganz schmutzig.#linebreak()
#linebreak() ‘<#en[Hey]> your coat is all dirty.’ (not previously known to hearer)
])
#sub("c.", [
Fritz hat #en[ja] noch gar nicht bezahlt.#linebreak()
#linebreak() ‘<#en[Hey]> Fred has not paid yet.’ (newly discovered by speaker)
#footnote[Examples from#cite(label("König1991"))、#cite(label("KönigEtAl1990"))、#cite(<Waltereit2001>).]
])
] 
]

#ex[
#sublist[
#sub("a.", [
A: Maria kommt mit. ‘Maria is coming with me.’#linebreak()
    B: Sie ist #en[doch] verreist. ‘She has left, <#en[hasn’t she]>?’
])
#sub("b.", [
Das ist #en[doch] der Hans! Was macht der hier?#linebreak()
‘That’s Hans over there <#en[surprise]>! What is he doing here?’
])
#sub("c.", [
Ich war #en[doch] letztes Jahr schon dort.#linebreak()
‘<#en[Did you forget?]> I was here last year.’#footnote[Examples from Karagjosova#cite(<Karagjosova2000>)、Grosz#cite(<Grosz2010>), #link("http://en.wikipedia.org/wiki/German_modal_particle")[http://en.wikipedia.org/wiki/German_modal_particle].]
])
] 
]

在上面引用的段落中，Zimmermann #cite(<Zimmermann2011>) 指出这些小 品词对 话语的表达内容而不是描述（核心）内容有贡献；它们影响话语的适切条件，而不是真值条件。因此，例如，如果马克斯说话时确实在海上，#exr("ex:11.25") 中的所有句子都会为真。使用错误的小品词会使话语不适切，但不会使其为假。其他作者也得出类似结论。Waltereit #cite(<Waltereit2001>) 指出：

#quotebox[
\[情态小品词\]修饰准备条件，因为它们唤起一种言语情境，在其中所期望的准备条件得到满足……准备条件描述言语行为如何融入说话人和受话人的社会关系，并描述他们各自的利益如何被该行为关涉。#footnote[参见 Searle #cite(<Searle1969>)。]
]

Karagjosova #cite(<Karagjosova2000>) 指出，“\[情态小品词\]表明对话中传入的信息是否以及如何被对话者处理，即是否与对话者已有的信息或信念一致。”例如，情态小品词可以表明一个命题是否成功成为#sc[有根据的]，即成为说话人和听者共享假定（#sc[共同背景]）的一部分。她接着说：

#quotebox[
\[情态小品词\]的意义似乎确实不是命题的一部分，因此不是它们所在句子真值条件的一部分。……\[我\]们得出结论：#en[doch] 不对句子意义有贡献，而对话语意义有贡献，因此在语义上代表话语修饰语而不是句子修饰语。
]

德语情态小品词充当话语修饰语、不对真值条件内容有贡献这一假说，得到它们不能被否定这一事实的支持，如 #exr("ex:11.28") 所示。此外，它们不能被提问，也不能充当问题的回答。#footnote[这一点在大多数德语情态小品词的描写中都提到，包括 Bross #cite(<Bross2012>) 和 Gutzmann #cite(<Gutzmann2015>)。]

#ex[

Hein ist #en[ja] nicht zuhause.#linebreak()
#linebreak() ‘#en[As you know], Hein is not at home.’  \[#cite(<Gutzmann2015>), sec. 7.2.2.2\]#linebreak()
(cannot mean: ‘You do not know that Hein is at home.’)

]

=== 结语 <sec:11.7>
本章考察了各种语言中几类似乎贡献使用条件而非真值条件意义的表达。这类表达的特征性属性就是 Potts 在其“规约隐涵”工作中识别出的那些。它们往往是说话人取向的；独立于且次要于话语的核心真值条件内容；并且对否定和提问免疫。

我们指出英语中的言语行为副词（例如 #en[frankly]、#en[confidentially]）既可以充当具有使用条件意义的句子副词，也可以充当具有真值条件意义的方式副词。在后 面章节中我们将看到，类似的歧义也出现在某些连词上，特别是 #en[because]（#ref(<sec:18>, supplement: none)）和 #en[if]（#ref(<sec:19>, supplement: none)）。我们将论证，至少对 #en[because] 来说，此类歧义不必当作多义（不同涵义），而可以被视为一种语用歧义：单一涵义可以在两个层面上起作用，修饰句子意义或话语意义。在第一种情况下，它贡献真值条件意义，而在第二种情况下，它贡献使用条件意义。

#readingbox([延伸阅读], [
Potts #cite(<Potts2007b>)、Potts #cite(<Potts2007a>) 和（2012）对其规约隐涵分析作了简明介绍。Potts #cite(<Potts2007c>) 更具体地聚焦于表达词。Scheffler #cite(<Scheffler2013>) 把这一分析应用于英语和德语的句子副词。Gutzmann #cite(<Gutzmann2015>) 第 2 章介绍了使用条件意义的思想，第 7 章分析了德语“情态小品词”。Brown #cite(<Brown2015>) 对韩语敬语和礼貌言语作了很好的概述。
])

#readingbox([讨论练习], [
#para[A. Use the kinds of evidence discussed in this chapter to determine whether the italicized expressions in the following examples contribute truth-conditional or use-conditional meaning:]

~

#xenum((
[理查德·惠廷顿爵士，#en[一位中世纪布商]，曾四度出任伦敦市长。],
[威尔玛#en[大概]喜欢酸菜。],
[#en[甚至]普里西拉也喜欢酸菜。],
[娜塔莎·格里格斯夫人，#en[曾任达尔文选区议员六年]，是一位癌症幸存者。],
[巴克斯特#en[据报道]支持过苏哈托。],
))

])
