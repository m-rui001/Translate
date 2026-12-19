#import "../template.typ": *
#import "../refs.typ": *

== 词汇意义的构成成分 <sec:7>
=== 引言 <sec:7.1>
我们在#ref(<sec:6>, supplement: none)中讨论的为词写定义的传统模式，似乎假定词义在许多情况下可以分解为更小的意义元素。#footnote[Engelberg #cite(<Engelberg2011>, supplement: [126])。] 例如，我们把 #en[ewe] 定义为“成年的雌性绵羊”，这似乎暗示 #en[sheep]、#en[adult] 和 #en[female] 这些词的意义包含在 #en[ewe] 的意义之中。#footnote[Svensén #cite(label("Svensén2009"), supplement: [218]) 在其《词典学手册》（#en[Handbook of lexicography]）中把这种内涵定义称为“经典定义类型”。他用意义成分明确地定义内涵（即涵义）：“#sc[内涵]这一术语指概念的内容，它可以被定义为概念所包含的区别性特征的组合。”Svensén 似乎心中想的是把词义成分表示为二元区别性特征，即下面第 #ref(<sec:7.4>, supplement: none) 节所讨论的方法。] 事实上，如果短语“adult female sheep”确实是 #en[ewe] 的同义词，人们可以说 #en[ewe] 的意义就是 #en[sheep]、#en[adult] 和 #en[female] 意义的组合。表达这一直觉的另一种方式是：说 #en[sheep]、#en[adult] 和 #en[female] 的意义是 #en[ewe] 意义的#sc[构成成分]。

本章介绍关于如何识别和表示词的意義成分的一些基本思想。大多数意义成分可以被视为词对其所在句子意义所贡献的蕴涵或预设。我们在第 #ref(<sec:7.2>, supplement: none) 节讨论词汇蕴涵，在第 #ref(<sec:7.3>, supplement: none) 节讨论#sc[选择限制]。选择限制是对词组合的约束，它排除像 \##en[Assassinate that cockroach!] 或 \##en[This cabbage is nervous] 这样的搭配；我们将把它们当作一种预设。

在第 #ref(<sec:7.4>, supplement: none) 节中，我们概述一种曾很有影响的词义研究方法，其中意义成分被表示为二元区别性特征。我们将简要讨论这种方法（现已不再广泛使用）的优点和局限。在第 #ref(<sec:7.5>, supplement: none) 节中，我们介绍关于动词意义的一些奠基性工作。

出于前面章节讨论过的理由，我们对词义构成成分的研究将主要基于句子意义方面的证据。这里我们聚焦于描述意义。当然，词也可以传达各种表达（或#sc[情感]）意义，表示礼貌、亲密、正式、粗俗、说话人态度等的不同程度，但本章不打算处理这些问题。

=== 词汇蕴涵 <sec:7.2>
当人们谈论一个词（例如 #en[sheep]）的意义是另一个词（例如 #en[ewe]）的意义的“一部分”或“包含于其中”时，他们通常是在描述一种词汇蕴涵。当然，严格说来，蕴涵是命题或句子之间的意义关系，而不是词与词之间的关系。当我们谈论“词汇蕴涵”时，我们是指两个词之间的意义关系在含有这些词的句子之间造成蕴涵关系。这在（#exr("ex:7.1")–#exr("ex:7.4")）中得到说明。在每一对句子中，（a）句蕴涵（b）句，因为（b）句中斜体词的意义是（a）句中斜体词意义的一部分，或包含于其中。我们可以说 #en[ewe] 在词汇上蕴涵 #en[sheep]，#en[assassinate] 在词汇上蕴涵 #en[kill]，等等。

#ex[
#sublist[
#sub("a.", [
John #en[assassinated] the Mayor.#linebreak()
])
#sub("b.", [
John #en[killed] the Mayor.
])
]

]

#ex[
#sublist[
#sub("a.", [
John is a #en[bachelor].#linebreak()
])
#sub("b.", [
John is #en[unmarried].
])
] 
]

#ex[
#sublist[
#sub("a.", [
John #en[stole] my bicycle.#linebreak()
])
#sub("b.", [
John #en[took] my bicycle.
])
] 
]

#ex[
#sublist[
#sub("a.", [
Fido is a #en[dog].#linebreak()
])
#sub("b.", [
Fido is an #en[animal].
])
]

]

这些关于词汇蕴涵的直觉判断可以得到额外语言证据的支持。英语说话人觉得像 #exr("ex:7.5") 这样明确描述蕴涵关系的句子是自然的。然而，像 #exr("ex:7.6") 这样似乎对蕴涵关系表示怀疑的句子，则是不自然或不连贯的：#footnote[例子来自 Cruse #cite(<Cruse1986>, supplement: [14])。]

#ex[
#sublist[
#sub("a.", [
It can’t possibly be a dog and not an animal.#linebreak()
])
#sub("b.", [
It’s a dog and therefore it’s an animal.#linebreak()
])
#sub("c.", [
If it’s not an animal, then it follows that it’s not a dog.
])
]

]

#ex[
#sublist[
#sub("a.", [
\#It’s not an animal, but it’s just possible that it’s a dog.#linebreak()
])
#sub("b.", [
\#It’s a dog, so it might be an animal.
])
]

]

Cruse #cite(<Cruse1986>, supplement: [12]) 提到了几种可用于此处的额外蕴涵测试，包括以下：

#ex[
#sublist[
#sub("a.", [
\#John killed the Mayor but the Mayor did not die.#linebreak()
])
#sub("b.", [
\#It’s a dog but it’s not an animal.#linebreak()
])
#sub("c.", [
\#John is a bachelor but he is happily married.#linebreak()
])
#sub("d.", [
\#The child fell upwards.
])
]

]

#ex[
#sublist[
#sub("a.", [
\#It’s a dog and it’s an animal.#linebreak()
])
#sub("b.", [
??Kick it with one of your feet.  (#cite(<Cruse1986>): 12)#linebreak()
])
#sub("c.", [
??He was murdered illegally.  (#cite(<Cruse1986>): 12)
])
]

]

=== 选择限制 <sec:7.3>
除了词汇蕴涵之外，词义的另一个重要方面与对特定词组合的约束有关。这些约束称为#sc[选择限制]。#exr("ex:7.9") 中的句子似乎都相当古怪，除了当作一种笑话外并不真正可接受，因为它们违反了选择限制。

#ex[
#sublist[
#sub("a.", [
\#This sausage doesn’t appreciate Mozart.#linebreak()
])
#sub("b.", [
\#John drank his sandwich and took a big bite out of his coffee.#linebreak()
])
#sub("c.", [
\#Susan folded/perforated/caramelized her reputation.#linebreak()
])
#sub("d.", [
\#Your exam results are sleeping.#linebreak()
])
#sub("e.", [
\#The square root of oatmeal is Houston.#linebreak()
])
#sub("f.", [
#en[My Feet Are Smiling] (title of guitarist Leo Kottke’s sixth album)#linebreak()
])
#sub("g.", [
“They’ve a temper, some of them – particularly verbs: they’re the proudest…”
 #h(1fr) \[Humpty Dumpty, in #en[Through the Looking Glass]\]
])
]

]

正如我们在 #exr("ex:7.7") 中指出的，否认蕴涵会导致矛盾。相比之下，像 #exr("ex:7.9") 那样违反选择限制则导致不协调而不是矛盾。#footnote[这类违反有时被称为“范畴错误”或“类别错误”，尤其是在哲学文献中。] Chomsky #cite(<Chomsky1965>, supplement: [95]) 提出选择限制由词的句法属性触发，但 McCawley、Lakoff 和其他作者论证说它们来自词义。如果它们纯粹是句法的，它们就应当在像 #exr("ex:7.10") 这样的语境中也成立。这些句子可接受这一事实表明，这些约束在性质上是语义的而不是句法的。

#ex[
#sublist[
#sub("a.", [
He’s become irrational – he thinks his exam results are sleeping.#linebreak()
])
#sub("b.", [
You can’t say that John drank his sandwich.
])
]

]

出现在疑问句或否定陈述中的词的词汇蕴涵常常可以在不矛盾的情况下被否认，如 #exr("ex:7.11") 所示。相比之下，选择限制即使在疑问句、否定陈述和其他非断言环境中也成立（#exr("ex:7.12")）。这表明它们是预设的一种特殊类型，我们将假定情况确实如此。#footnote[把选择限制当作词汇预设的想法显然最早由 Charles Fillmore 提出，但首次发表是在 McCawley #cite(<McCawley1968>) 中。Pap #cite(<Pap1960>) 提出了非常相似的想法。另见 Cruse #cite(<Cruse1986>)。]

#ex[
#sublist[
#sub("a.", [
John didn’t kill the Mayor; the Mayor is not even dead.#linebreak()
])
#sub("b.", [
Is that a dog, or even an animal?#linebreak()
])
#sub("c.", [
John is not a bachelor, he is happily married.#linebreak()
])
#sub("d.", [
The snowflake did not fall, it floated upwards.
])
]

]

#ex[
#sublist[
#sub("a.", [
\#Did John drink his sandwich?#linebreak()
])
#sub("b.", [
\#John didn’t drink his sandwich; maybe he doesn’t like liverwurst.#linebreak()
])
#sub("c.", [
\#Are your exam results sleeping?#linebreak()
])
#sub("d.", [
\#My feet aren’t smiling.
])
]

]

选择限制是特定词意义的一部分；也就是说，它们在性质上是语言的，而不是简单关于世界的事实。Cruse #cite(<Cruse1986>, supplement: [21]) 指出，听者听到一个鉴于我们对世界的了解而显得不太可能的陈述时，通常会表示惊讶或不信（#exr("ex:7.13")、#exr("ex:7.14")a）。这与听者对违反选择限制（如 #exr("ex:7.9")、#exr("ex:7.14")b 中那些）的反应大不相同。那些句子在语言上不可接受，听者更可能回答：“你不能那么说。”

#ex[

A: Our kitten drank a bottle of claret.#linebreak()
B: No! Really?  (#cite(<Cruse1986>): 21)

]

#ex[
#sublist[
#sub("a.", [
A: I know an old woman who swallowed a goat/cow/bulldozer.#linebreak()
B: That’s impossible!
])
#sub("b.", [
\#I know an old woman who swallowed a participle/prime number.
])
]

]

具有相同基本蕴涵的词在选择限制方面不同，这是相当常见的。德语有两个词对应英语词 #en[eat]：用于人的 #en[essen] 和用于动物的 #en[fressen]。（人们可能用 #en[fressen] 来侮辱或取笑某人——基本是说他们像动物一样吃东西。）在金马朗岸语#footnote[婆罗洲北部的一种南岛语。]版本的圣诞故事中，译者用 #en[paalansayad] 一词来翻译钦定版圣经中表达为 #en[great with child] 的短语。这个词正确表达了马利亚到达伯利恒时已处于怀孕晚期的意思；但当有人指出 #en[paalansayad] 通常只用于水牛和某些其他家畜时，就必须另找词了。

有时把选择限制（如上所述由特定词触发的一类预设）与#sc[搭配限制]区分开来是有帮助的。#footnote[这里我们沿用 Cruse #cite(<Cruse1986>, supplement: [107, 279–280]) 的术语。并非所有人都作这一区分。在一些翻译原则的著作中，例如 Beekman & Callow #cite(<BeekmanCallow1974>)，两种类型的违反都称为#sc[搭配冲突]。] 搭配限制是组合两个或更多词的规约化模式。它们反映语言共同体内部常见的说话方式或“正常”用法。#exr("ex:7.15") 给出了一些搭配限制的例子。

#ex[
#sublist[
#sub("a.", [
John died/passed away/kicked the bucket.#linebreak()
])
#sub("b.", [
My prize rose bush died/\#passed away/\#kicked the bucket.#linebreak()
])
#sub("c.", [
When we’re feeling under the weather, most of us welcome#linebreak()a big/\#large hug.#linebreak()
])
#sub("d.", [
He is (stark) raving mad/\#crazy.#footnote[Jim Roberts, p.c.]#linebreak()
])
#sub("e.", [
dirty/\#unclean joke#linebreak()
])
#sub("f.", [
unclean/\#dirty spirit
])
]

]

违反搭配限制会使人觉得古怪或不自然，但通常可以通过用同义词替换其中一个词来修复，这表明搭配限制严格说来并不是由词汇意义本身造成的。

=== 成分分析 <sec:7.4>
人们提出了许多不同的理论来表示词汇意义的构成成分。所有这些理论都旨在发展一种意义成分的形式表征，使我们能够说明词的语义属性，例如它们的涵义关系，也许还有某些句法属性。

20 世纪中叶一种非常有影响的方法是把词义当作区别性语义特征的束，其方式很像音位由区别性语音/音系特征来定义。#footnote[这种方法的一个早期例子见于 Nida #cite(<Nida1951>)。] 这种方法有时被称为意义的#sc[成分分析]。这种方法的一些动因可以从下面这个来自 Hjelmslev #cite(<Hjelmslev1953>) 的著名例子中看出。这个例子清楚表明，性别特征是区分某些语义领域内许多词项对的意义方面。如果我们忽略这一事实，只把每个词的意义当作一个#sc[原子]（即不可分析的单位），我们就会错过一个重要的概括。

#tbl(caption: [表 7.1：性别作为共享意义成分的证据], body: [
#table(columns: 5, align: center + horizon, inset: (x: 5pt, y: 3.2pt), stroke: none, table.hline(stroke: 0.5pt), [], [horse], [human], [child], [sheep], table.hline(stroke: 0.5pt), [“he”], [stallion], [man], [boy], [ram], [“she”], [mare], [woman], [girl], [ewe])
])

性别和成年等特征是二元的，因此适合用树形或矩阵格式表示，如表 #tr("ex:7.17") 所示。注意，除了值 + 和 – 之外，特征也可以未作指定（在矩阵中用 ∅ 表示）。例如，#en[foal] 一词在性别方面未作指定，而 #en[horse] 一词在年龄和性别两方面都未作指定。

#tbl(caption: [表 7.2：马类词项的二元特征分析], body: [
#table(columns: 3, align: center + horizon, inset: (x: 5pt, y: 3.2pt), stroke: none, table.hline(stroke: 0.5pt), [], [\[adult\]], [\[male\]], table.hline(stroke: 0.5pt), [ horse], [∅], [∅], [ stallion], [+], [+], [ mare], [+], [–], [ foal], [–], [∅], [ colt], [–], [+], [ filly], [–], [–])
])

#tbl(caption: [表 7.3：人类词项的二元特征分析], body: [
#table(columns: 3, align: center + horizon, inset: (x: 5pt, y: 3.2pt), stroke: none, table.hline(stroke: 0.5pt), [], [\[adult\]], [\[male\]], table.hline(stroke: 0.5pt), [#en[man#subs[1]]#en[/human]], [∅], [∅], [#en[man#subs[2]]], [+], [+], [ woman], [+], [–], [ child], [–], [∅], [ boy], [–], [+], [ girl], [–], [–])
])

成分分析为某些涵义关系提供了简洁的解释。同义涵义可以表示为共享所有相同意义成分的词对。互补对可以完美地用二元特征建模：两个元素的区别仅在于一个特征的正负极性，例如 \[+/– 活着\]、\[+/– 醒着\]、\[+/– 可能\]、\[+/– 合法\] 等。上位词（例如 #en[child] \[+human, –adult\]）的语义成分是其下义词（例如 #en[boy] \[+human, –adult, +male\]；#en[girl] \[+human, –adult, –male\]）语义成分的真子集。换句话说，每个下义词都包含上位词的全部语义成分再加上至少一个额外成分；这些“额外”成分就是区分分类姐妹意义的东西。反向对也许可以用有些类似于互补对的方式处理；它们恰好在一个意义成分上不同，通常是一个方向，而运动的维度和方式以及参照点保持不变。

另一方面，用这种方式定义可分级反义词、逆反对或部分词并不那么容易。此外，虽然这种成分分析的许多优点也为其他方法所共有，但人们已经指出了一些特定于二元特征方法的问题。#footnote[以下讨论基于 Engelberg #cite(<Engelberg2011>, supplement: [129–130]) 和 Lyons #cite(<Lyons1977>, supplement: [317ff.])。]

第一，有许多词汇区分似乎不容易用二元特征来表达，至少不是以任何似乎合理的方式。例如，物种名称是这种方法众所周知的挑战。什么特征能把猫科成员（#en[lion, tiger, leopard, jaguar, cougar, wildcat, lynx, cheetah] 等）彼此区分开？颜色词、金属种类等也出现类似问题。为了处理这类情况，特征的数量似乎需要几乎和词项的数量一样多。

第二，如何用简单的二元特征来表示二位谓词（如 #en[recognize]、#en[offend]、#en[mother (of)]）的意义，并不清楚。#en[recognize] 一词蕴涵第一个论元的状态变化，而 #en[offend] 一词蕴涵第二个论元的状态变化。像上面那样的简单特征矩阵无法指定某个特征适用于哪个论元。

第三，有些词义不能被充分地表示为无序的特征束，无论特征是否二元。例如，关于各种语言亲属称谓的语义成分已有许多研究。这是一个成分需要以某种方式排序或结构化的领域；“母亲的兄弟的配偶”（英语 #en[aunt] 的一个涵义）在大多数语言中大概不会与“配偶的母亲的兄弟”（英语中没有对应词）用同一个词项称呼。动词意义似乎也需要结构化的成分。例如，“想要使……死”（#en[murderous] 意义的一部分）与“使……想要死”（类似于 #en[mortify] 的一个涵义）相当不同。

第四，我们需要问：描述单一语言整个词库需要多少特征？二元特征分析在某些受限的语义领域内可以非常高效，但当我们试图比较更广泛的词时，并不清楚特征清单是否能比词库本身小很多。

=== 动词的意义 <sec:7.5>
近来关于词汇语义学的大量研究聚焦于动词意义。对动词特别感兴趣的一个原因是，动词意义对句法结构有直接影响，因此句法证据可以用来补充传统的语义方法。

Charles Fillmore #cite(<Fillmore1970>) 的一篇经典论文区分了英语及物动词的两个类别：“表面接触”动词（例如 #en[hit, slap, strike, bump, stroke]）与“状态变化”动词（例如 #en[break, bend, fold, shatter, crack]）。Fillmore 表明，每个类别的成员共享某些句法和语义属性，把它们与另一类别的成员区分开。他进一步论证，这些句法属性与语义属性之间的相关性支持这样一种词汇语义观：动词意义由两类元素构成：（a）整个类别共享的系统意义成分；（b）特定于个别词根的特异成分。只有前者被假定具有句法效应。这一基本洞见已成为后来动词语义学领域大量工作的基础。

Fillmore 先从句法标准入手区分这两个类别，为方便起见我们称它们为 #en[hit] 类与 #en[break] 类。后续研究识别出了作出这一区分的额外标准。最著名的测试之一是#sc[使因—起动]交替。#footnote[Fillmore #cite(<Fillmore1970>, supplement: [122–123])。] #en[Break] 动词一般在及物涵义与不及物涵义之间表现出系统多义。不及物涵义具有#sc[起动]（状态变化）意义，而及物涵义具有使因意义（#exr("ex:7.19")）。如 #exr("ex:7.20") 所示，#en[hit] 动词不允许这种交替，并且常常完全缺少不及物涵义。

#ex[
#sublist[
#sub("a.", [
John broke the window (with a rock).#linebreak()
])
#sub("b.", [
The window broke.
])
]

]

#ex[
#sublist[
#sub("a.", [
\[\]John hit the tree (with a stick).
])
#sub("b.", [
\[\*\]The tree hit.
])
]

]

额外的测试包括“身体部位领有者提升”（#exr("ex:7.21")–#exr("ex:7.22")）、#footnote[Fillmore #cite(<Fillmore1970>, supplement: [126])。]#sc[意欲]交替（#exr("ex:7.23")–#exr("ex:7.24")）、#footnote[Guerssel & Hale 等 #cite(<GuersselEtAl1985>)、Levin #cite(<Levin1993>)。]以及#sc[中动]交替（#exr("ex:7.25")）。#footnote[Fillmore #cite(<Fillmore1977>)、Hale & Keyser #cite(<HaleKeyser1987>)、Levin #cite(<Levin1993>)。] 这些测试中的每一个都从施事和受事的潜在句法功能（主语、直接宾语、旁格论元或不表达）方面说明两个类别之间的差异。

#ex[
#sublist[
#sub("a.", [
I \{hit/slapped/struck\} his leg.#linebreak()
])
#sub("b.", [
I \{hit/slapped/struck\} him on the leg.
])
]

]

#ex[
#sublist[
#sub("a.", [
\[\]I \{broke/bent/shattered\} his leg.
])
#sub("b.", [
\[\*\]I \{broke/bent/shattered\} him on the leg.
])
]

]

#ex[
#sublist[
#sub("a.", [
Mary hit the piñata.#linebreak()
])
#sub("b.", [
Mary hit at the piñata.#linebreak()
])
#sub("c.", [
I slapped the mosquito.#linebreak()
])
#sub("d.", [
I slapped at the mosquito.
])
]

]

#ex[
#sublist[
#sub("a.", [
\[\]Mary broke the piñata.
])
#sub("b.", [
\[\*\]Mary broke at the piñata.
])
#sub("c.", [
\[\]I cracked the mirror.
])
#sub("d.", [
\[\*\]I cracked at the mirror.
])
]

]

#ex[
#sublist[
#sub("a.", [
\[\]This glass breaks easily.
])
#sub("b.", [
\[\*\]This fence hits easily.
])
]

]

这些不同的句法测试（以及这里未提到的其他测试）显示出高度的#sc[收敛]；也就是说，由任何一个测试识别出的 #en[break] 动词类别，与其他测试识别出的 #en[break] 动词类别非常吻合。这种收敛有力地支持如下主张：每个类别的成员共享某些共同属性。Fillmore #cite(<Fillmore1970>, supplement: [125]) 提出这些共享属性是语义成分：对 #en[break] 动词来说是“状态变化”，对 #en[hit] 动词来说是“表面接触”。关键的是，他为这一主张提供了独立的语义证据，特别是表明 #en[break] 动词蕴涵状态变化而 #en[hit] 动词不蕴涵状态变化的证据（#exr("ex:7.26")）。#footnote[Fillmore #cite(<Fillmore1970>, supplement: [125])。] 句子（#exr("ex:7.26")a）在语言上可接受，尽管根据我们对世界的了解会感到惊讶，而（#exr("ex:7.26")b）是矛盾式。例 #exr("ex:7.27") 为 #en[hit] 动词蕴涵“表面接触”提供了类似证据。

#ex[
#sublist[
#sub("a.", [
\[\]I #en[hit] the window with a hammer; it didn’t faze the window,#linebreak()
  but the hammer shattered.
])
#sub("b.", [
\[\*\]I #en[broke] the window with a hammer; it didn’t faze the window,#linebreak()
  but the hammer shattered.
])
]

]

#ex[
#sublist[
#sub("a.", [
\[\*\]I #en[hit] the window without touching it.
])
#sub("b.", [
\[\]I #en[broke] the window without touching it.
])
]

]

如果没有这种直接的语义证据，就很有可能陷入循环论证，例如：#en[break] 动词允许使因—起动交替，因为它们含有“状态变化”成分；而我们知道它们含有“状态变化”成分，是因为它们允许使因—起动交替。正如许多语言学家痛切认识到的，陷入这种陷阱实在太容易了。

虽然 #en[break] 动词（例如 #en[break, bend, fold, shatter, crack]）都共享“状态变化”成分，但它们并不都意思相同。这些动词中的每一个都有区别于同类其他成员的意义方面，例如变化的具体性质以及对客体/受事的选择限制。Fillmore #cite(<Fillmore1970>, supplement: [131]) 提出，只有共享的意义成分具有句法后果；把一个 #en[break] 动词与另一个区分开的特异意义方面不影响论元的语法实现。

Levin #cite(<Levin1993>) 在 Fillmore 对英语动词类别研究的基础上加以扩展。在导论中，她把 #en[break] 和 #en[hit] 动词与另外两个类别——#en[touch] 动词（#en[touch, pat, stroke, tickle] 等）和 #en[cut] 动词（#en[cut, hack, saw, scratch, slash] 等）——进行比较。仅使用上面讨论的三个诊断测试，她就表明这些类别中的每一个都有独特的句法行为模式，如表 #tr("ex:7.28") 所总结。（#exr("ex:7.29")–#exr("ex:7.31")）中的例子说明了 #en[touch] 动词和 #en[cut] 动词的行为。#footnote[例子改编自 Levin #cite(<Levin1993>, supplement: [6–7])。]

#tbl(caption: [表 7.4：英语及物动词类别 #cite(<Levin1993>, supplement: [8])。], body: [
#table(columns: 5, align: center + horizon, inset: (x: 5pt, y: 3.2pt), stroke: none, table.hline(stroke: 0.5pt), [], [], [], [], [verb classes], [], [], [], [], [#en[touch]], [#en[hit]], [#en[cut]], [#en[break]], table.hline(stroke: 0.5pt), [body-part possessor ascension], [ yes], [ yes], [ yes], [ no], [conative alternation], [ no], [ yes], [ yes], [ no], [middle], [ no], [ no], [ yes], [ yes])
])

#ex[
#sublist[
#sub("a.", [
I touched Bill’s shoulder.#linebreak()
])
#sub("b.", [
I touched Bill on the shoulder.#linebreak()
])
#sub("c.", [
I cut Bill’s arm.#linebreak()
])
#sub("d.", [
I cut Bill on the arm.
])
]

]

#ex[
#sublist[
#sub("a.", [
\[\]Terry touched the cat.
])
#sub("b.", [
\[\*\]Terry touched at the cat.
])
#sub("c.", [
\[\]Margaret cut the rope.
])
#sub("d.", [
\[\]Margaret cut at the rope.
])
]

]

#ex[
#sublist[
#sub("a.", [
\[\]The bread cuts easily.
])
#sub("b.", [
\[\*\]Cats touch easily.
])
]

]

Levin 对上述观察提出如下解释：身体部位领有者提升只对共享表面接触意义成分的动词类别可行。意欲交替只对意义包含接触和运动的动词类别可行。中动结构只对意义包含使因状态变化的及物动词类别可行。这四个类别在这些测试上表现不同，因为四者各自具有一套独特的意义成分，如 #exr("ex:7.32") 所总结。

#ex[

Shared components of meaning#footnote[Adapted from Saeed#cite(<Saeed2009>, supplement: [268]).]#linebreak()
#en[touch] verbs  #sc[contact]#linebreak()
#en[hit] verbs  #sc[motion, contact]#linebreak()
#en[cut] verbs  #sc[motion, contact, change]#linebreak()
#en[break] verbs  #sc[change]

]

这些动词类别在其他语言中也被发现具有语法相关性。Levin #cite(<Levin2015>) 引用了以下例子：DeLancey #cite(<DeLancey1995>)、DeLancey #cite(<DeLancey2000>) 关于拉萨藏语；Guerssel & Hale 等 #cite(<GuersselEtAl1985>) 关于柏柏尔语、瓦尔皮里语和温尼贝戈语；Kroeger #cite(<Kroeger2010>) 关于金马朗岸杜顺语；Vogel #cite(<Vogel2005>) 关于雅拉瓦拉语。

在书的其余部分，Levin #cite(<Levin1993>) 使用 79 种#sc[语态]交替（论元在句法上表达方式的变化）的诊断模式，识别出 192 类英语动词。她表明这些动词类别得到非常令人印象深刻的大量证据支持。然而，她指出建立这些类别只是达到目的的手段；真正的目标是理解意义成分：

#quotebox[
\[T\]在某种意义上，动词类别的概念是一个人为构造。动词类别之所以产生，是因为一组具有一个或多个共享意义成分的动词表现出相似的行为……重要的理论构造是意义成分的概念，而不是动词类别的概念。#footnote[Levin #cite(<Levin1993>, supplement: [9–10])。]
]

与 Fillmore 一样，Levin 论证说并非所有意义成分都具有语法相关性，只有那些定义类别成员资格的成分为然。在同一类别内把一个动词与另一个动词区分开的意义方面（例如 #en[punch] 与 #en[slap]）是特异的，不影响句法行为。来自语态交替的证据可以帮助我们确定系统的、定义类别的意义成分，但不能为特定动词意义的特异方面提供分析。

如上所述，动词意义不能被表示为无序的成分束，而必须以某种方式结构化。一种流行的方法称为#sc[词汇分解]，如 #exr("ex:7.33") 所示。这个公式由 Rappaport Hovav & Levin #cite(<RappaportHovavLevin1998>, supplement: [109]) 提出，作为 #en[break] 这类动词系统意义成分的部分表征。在这个公式中，#en[x] 表示施事，#en[y] 表示受事。特定动词词根的特异意义方面会与 STATE 谓词相关联（例如 #en[broken]、#en[split] 等）。

#ex[

\[\[$x$ ACT\] CAUSE \[BECOME \[$y$ <STATE> \]\]\]

]

=== 结语 <sec:7.6>
动词意义可能由两个不同部分组成——系统的、定义类别的部分与特异的、动词特有的部分——这一想法类似于针对一般实词提出的主张。Fillmore #cite(<Fillmore1970>, supplement: [131]) 指出，在 Katz & Fodor #cite(<KatzFodor1963>) 提出的一般词义理论中也可以发现非常相似的想法。这些作者提出，词义由系统意义成分（他们称为#sc[语义标记]）加上特异残余（他们称为#sc[区别成分]）构成。

这一主张有争议，但确实似乎有一些很好的理由区分意义的系统方面与特异方面。正如我们已经看到的，Fillmore 和 Levin 表明某些句法规则对某些意义成分敏感而对另一些不敏感，并且具有语法相关性的成分为整个动词类别所共享。作出这一区分的额外动因来自系统多义的存在。认为系统多义规则必须用意义的系统方面来陈述，似乎是合乎逻辑的。

然而，关于系统意义方面究竟是什么，或它们应当如何表示，还没有普遍共识。#footnote[关于一个有影响的提议，参见 Pustejovsky #cite(<Pustejovsky1995>)。] 一些学者甚至否认意义成分的存在，论证词义是第 #ref(<sec:7.4>, supplement: none) 节所定义意义上的#sc[原子]。#footnote[例如 Fodor #cite(<Fodor1975>) 及后续工作。] 在这种词义的“原子”观下，词汇蕴涵可以用如下#sc[意义公设]的形式来表达：

#ex[

$∀ x["STALLION"(x) → "MALE"(x)]$#linebreak()
$∀ x["BACHELOR"(x) → ¬"MARRIED"(x)]$

]

许多学者确实相信词义以某种方式由更小的意义元素构建而成。然而，在确定这些更小元素是什么以及它们如何组合方面，仍有大量工作要做。

#readingbox([延伸阅读], [
Engelberg #cite(<Engelberg2011>) 对词汇分解和成分分析的各种方法与争议作了很好的概述。Lyons #cite(<Lyons1977>, supplement: [317ff.]) 讨论了成分分析的二元特征方法的一些问题。Levin #cite(<Levin1993>) 的第一章很好地介绍了 Fillmore 式动词类别分析以及它们能告诉我们关于动词意义的什么，Levin #cite(<Levin2015>) 则提供了该主题的最新跨语言综述。
])

#readingbox([讨论练习], [
#para[A.  Componential analysis of meaning.]

为下列每组词构造一个用二元特征表示的语义成分表：

#xenum((
[bachelor, spinster, widow, widower, husband, wife, boy, girl],
[walk, run, march, limp, stroll],
[cup, glass, mug, tumbler, chalice, goblet, stein],
))

#para[B. Locative-alternation (“spray-load”) verbs.#footnote[Adapted from Saeed#cite(<Saeed2009>), ch. 9.]]

根据下列例子，填写下表，说明哪些动词允许目标或处所论元表达为直接宾语，哪些动词允许位移客体论元表达为直接宾语。试着用意义成分提出一种分析，以说明你在数据中发现的模式。

#ex[
#sublist[
#sub("a.", [
Jack sprayed paint on the wall.#linebreak()
])
#sub("b.", [
Jack sprayed the wall with paint.
])
]

]

#ex[
#sublist[
#sub("a.", [
Bill loaded the cart with apples.#linebreak()
])
#sub("b.", [
Bill loaded the apples onto the cart.
])
]

]

#ex[
#sublist[
#sub("a.", [
\[\]William filled his mug with guava juice.
])
#sub("b.", [
\[\*\]William filled guava juice into his mug.
])
]

]

#ex[
#sublist[
#sub("a.", [
\*William poured his mug with guava juice.#linebreak()
])
#sub("b.", [
William poured guava juice into his mug.
])
]

]

#ex[
#sublist[
#sub("a.", [
Ailbhe pushed the bicycle into the shed.#linebreak()
])
#sub("b.", [
\#Ailbhe pushed the shed with the bicycle.  \[different meaning\]
])
]

]

#ex[
#sublist[
#sub("a.", [
Harvey pulled me onto the stage.#linebreak()
])
#sub("b.", [
\#Harvey pulled the stage with me.   \[different meaning\]
])
]

]

#ex[
#sublist[
#sub("a.", [
Libby coated the chicken with oil.#linebreak()
])
#sub("b.", [
?\*Libby coated the oil onto the chicken.
])
]

]

#ex[
#sublist[
#sub("a.", [
\[\]Mike covered the ceiling with paint.
])
#sub("b.", [
\[\*\]Mike covered the paint onto the ceiling.
])
]

]

#table(columns: 3, align: center + horizon, inset: (x: 5pt, y: 3.2pt), stroke: none, table.hline(stroke: 0.5pt), [ verb], [ theme = object], [ location = object], table.hline(stroke: 0.5pt), [ fill], [no], [yes], table.hline(stroke: 0.5pt), [ load], [], [], table.hline(stroke: 0.5pt), [ spray], [], [], table.hline(stroke: 0.5pt), [ cover], [], [], table.hline(stroke: 0.5pt), [ coat], [], [], table.hline(stroke: 0.5pt), [ pour], [], [], table.hline(stroke: 0.5pt), [ push], [], [], table.hline(stroke: 0.5pt), [ pull], [], [])

])

#readingbox([家庭作业], [
#para[Causative/inchoative alternation.#footnote[Adapted from Saeed#cite(<Saeed2009>, supplement: [298]), ex. 9.3.]]

Levin & Rappaport Hovav #cite(<LevinRappaportHovav1995>, supplement: [102–105]) 对为什么某些状态变化动词参与#sc[使因/起动]交替（#en[John broke the window] 与 #en[the window broke]）而另一些不参与，提出了语义解释。他们提出，命名必须涉及有生命、有意愿且自愿的施事的那些事件的动词，从不以不及物形式出现。这一假说预测，只有（但不一定是所有）允许无生命外力作主语的动词才应参与该交替，如（a–b）所示。你的任务：（i）为下列动词构造像（a–b）中的例子来检验这一预测，并解释你的例子向我们说明了关于该假说的什么：#en[melt, write, shrink, destroy]；（ii）用 Levin & Rappaport Hovav 的假说来解释句子（c–d）中的对比。

#xenum((
[一名恐怖分子/\*一场龙卷风暗杀了州长。#linebreak() \*州长暗杀了。],
[暴风雨打破了我办公室的所有窗户。#linebreak() 我办公室的所有窗户都打破了。],
[天空/\*桌子放晴了。],
[保罗的窗户/\*合同/\*承诺破了。],
))

])
