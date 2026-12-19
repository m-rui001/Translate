#import "../template.typ": *
#import "../refs.typ": *

== 意义如何组合 <sec:12>
=== 引言 <sec:12.1>
语义学的核心目标之一是解释句子意义如何与其组成部分的意义相关联。在#ref(<sec:3>, supplement: none)中我们讨论了 #exr("ex:12.1") 中的简单句子，以及句子意义如何决定它为真的条件。

#ex[

#en[King Henry VIII snores].

]

现在让我们考虑这个句子的意义如何由其各部分的意义组合而成。哪些是组成部分，它们表达哪些种类的意义？对该句子的任何句法描写都会识别出两个直接成分：主语名词短语 #en[King Henry VIII] 和不及物动词（或动词短语）#en[snores]。这两个短语表达不同种类的意义。主语名词短语是一个指称表达式，具体说是专名，指称世界中的一个个体。不及物动词短语表达一种属性，在给定情境中它可能对某些个体为真而对另一些个体为假。组合它们的结果，即整个句子的意义，是一个#sc[命题]（或关于世界的声称），它在某些情境中可能为真，在另一些情境中可能为假。句子 #exr("ex:12.1") 表达一个断言：主语名词短语命名的个体（亨利八世）具有动词短语命名的属性（他打鼾）。把名词短语意义与动词短语意义组合起来的这一模式，出现在许多（也许是大多数）简单陈述句中。

同样的基本原则不仅适用于句子，也适用于任何由不止一个词构成的表达（习语除外）：整体的意义以可预测的方式由各部分的意义组合或构建而成。这正是使我们能够理解新创造句子的原因。表达这一原则的一种方式如下：

#ex[

#sc[principle of compositionality:]#linebreak()
The meaning of a complex expression is determined by the meanings of its constituent expressions and the way in which they are combined.

]

许多语义学家把这一原则的一个更强版本采纳为工作假说；该版本（大致）说，构建成分的句法规则与为这些成分提供解释的语义规则之间必须存在一一对应关系。采纳这一更强版本会对这些规则的书写方式施加重大约束。#footnote[Partee #cite(<Partee1995>, supplement: [322])。] 在#ref(<sec:13>, supplement: none)中我们将看到几个非常简单的例子，说明句法规则和语义规则如何能够相互关联。

本章为讨论 #exr("ex:12.2") 所表达的一般意义上的组合性奠定基础。我们试图理解如下主张涉及什么：短语和句子的意义可以根据其组成成分的意义以及这些成分被组合的方式预测出来。

我们在第 #ref(<sec:12.2>, supplement: none) 节先描述组合意义的两个非常简单例子：第一，主语名词短语与动词短语组合成简单小句（#en[Henry snores]）；第二，修饰形容词与普通名词组合（#en[yellow] #en[submarine]）。在#ref(<sec:13>, supplement: none)中我们将制定规则来说明这些模式等。

在第 #ref(<sec:12.3>, supplement: none) 节中，我们通过概述德国逻辑学家戈特洛布·弗雷格（1848–1925）的一些思想，为组合性研究提供一些历史背景。我们将概述弗雷格关于所指以及涵义都必须是组合性的这一主张的论证。但弗雷格也指出，有些语境中复合表达的所指不能完全从其组成成分的所指预测出来。我们在第 #ref(<sec:12.4>, supplement: none) 节讨论一个这样的语境，即 #en[think]、#en[believe]、#en[want] 等动词的补足语从句。在第 #ref(<sec:12.5>, supplement: none) 节中，我们讨论可以在这类语境中产生的一种特殊类型的歧义。

=== 两个简单例子 <sec:12.2>
现在让我们回到 #exr("ex:12.1") 中简单句子的意义如何由其各部分意义组合而成的问题。正如我们指出的，句子包含两个直接成分：主语名词短语 #en[King Henry VIII] 和不及物动词（或动词短语）#en[snores]。名词短语 #en[King Henry VIII] 是专名，一个“严格指示词”，因此总是指称同一个个体；其所指不依赖于情境。不及物动词短语 #en[snores] 表达一种属性，它可能在某个时间或情境中对某个个体为真，但在其他时间或情境中不为真；因此其所指确实取决于使用它的情境。我们把当前论域中所有打鼾的东西的集合称为谓词 #en[snores] 的#sc[所指集合]。把主语名词短语与不及物动词短语组合的结果是一个句子，其意义是一个命题；当且仅当名为 #en[King Henry VIII] 的个体是 #en[snores] 所指集合的成员，即在所描述的时间和情境中这位国王具有打鼾的属性时，该命题为真。

这同一条基本解释规则适用于大量简单陈述句：整个句子所表达的命题为真，当且仅当主语名词短语的所指对象是动词短语所指集合的成员。当然，还有许多其他情况这条简单规则并不充分；但在本书中我们只会简要涉及它们。

组合性原则也适用于比句子小的复杂表达，包括名词短语。即使这些短语表达没有真值，它们确实具有以组合方式确定的所指。在#ref(<sec:1>, supplement: none)中我们简要讨论了短语 #en[yellow] #en[submarine] 的组合性。假设我们把 #en[yellow] 一词的所指集合（即我们论域中所有黄色东西的集合）称为 Y，把 #en[submarine] 一词的所指集合（即我们论域中所有潜艇的集合）称为 S。短语 #en[yellow] #en[submarine] 的意义可以从其个别词的意义及其组合方式预测出来。知道英语规则使说话人能够预测，该短语的所指集合将是所有既属于 Y 又属于 S 的东西的集合；换句话说，我们论域中所有既是黄色又是潜艇的东西的集合。

正如这些简单例子所示，我们对所指和真值的分析将用集合成员资格和集合之间的关系来陈述。因此我们将在#ref(<sec:13>, supplement: none)开头引入集合论的一些基本术语和概念。这些集合论要素对分析量词（如 #en[everyone]、#en[some people]、#en[most countries] 等词和短语）的意义也将至关重要。量词（#ref(<sec:14>, supplement: none)的焦点）本身就是一个有趣且重要的研究主题，但它们也重要，因为某些其他种类的表达实际上可以被分析为量词（例如参见#ref(<sec:16>, supplement: none)）。

但在更详细地讨论这些问题之前，回顾弗雷格的一些洞见会有帮助。

=== 弗雷格论组合性与可替换性 <sec:12.3>
真值条件语义学中的许多基础概念来自戈特洛布·弗雷格的工作，我们在#ref(<sec:2>, supplement: none)中讨论过他关于涵义与所指的区分。#exr("ex:12.2") 中的组合性原则常被称为“#sc[弗雷格原则]”。弗雷格本人从未用这些话表述该原则，而且关于他是否真的相信它存在一些分歧。#footnote[具体地说，关于弗雷格是否相信组合性既适用于所指也适用于涵义，存在争论 #cite(<Gamut1991b>, supplement: [12])。例如 Pelletier #cite(<Pelletier2001>) 论证他并不相信。许多现代学者反对组合性原则；参见 Goldberg #cite(<Goldberg2015>) 的总结。] 但在他几部作品的段落中似乎暗示或假定句子意义在这种意义上是组合性的，包括以下：

#quotebox[
语言所成就的事令人惊叹。用几个音节，它表达无数思想\[=命题\]，甚至对于一个人类首次把握的思想，它也提供一件外衣，使另一个对它完全陌生的人能够认出它。如果我们不能在思想中区分出与句子部分相对应的部分，使句子的构造可以被看作镜像思想的构造，这就不可能……现在的问题是，思想的构造如何进行，部分通过什么方式被放在一起，使整体成为比孤立部分更多的东西。#footnote[弗雷格（1923–1926），“Logische Untersuchungen. Dritter Teil: Gedankengefüge”，引自 Heim & Kratzer #cite(<HeimKratzer1998>, supplement: [2])。]
]

在这段话中，弗雷格论证了“思想”即命题的组合性；但同样类型的推理也要求较小表达（例如名词短语）的意义同样是组合性的。而且在许多情况下，不仅涵义，所指也是组合性的。看到这一点的一种方式是把一个表达替换为共指的另一个表达，即在该特定语境中具有相同所指的表达。

在我们的世界里，表达 #en[Abraham Lincoln] 和 #en[the 16#sups[th] #en[president of the United States]] 指称同一个个体。因此，如果我们像（#exr("ex:12.3")–#exr("ex:12.4")）所示那样把其中一个表达替换为另一个，较大短语的所指不受影响。

#ex[
#sublist[
#sub("a.", [
the wife of Abraham Lincoln#linebreak()
])
#sub("b.", [
the wife of the 16#sups[th] president of the United States
])
]

]

#ex[
#sublist[
#sub("a.", [
the man who killed Abraham Lincoln#linebreak()
])
#sub("b.", [
the man who killed the 16#sups[th] president of the United States
])
]

]

#exr("ex:12.3") 中的两个名词短语都指玛丽·托德·林肯；#exr("ex:12.4") 中的两个名词短语都指约翰·威尔克斯·布斯。如果较大短语的所指是组合性的，即从其组成部分的所指可预测，这正是我们所预期的：把其中一个部分替换为具有相同所指的另一个部分，不影响整体的所指。（这一原则称为#sc[可替换原则]。）

观察所指组合性的第二种方式出现在非指称表达作为较大表达的组成成分时。在一个不存在超人的世界里，即这个名字没有所指的世界里，含有 #en[Superman] 名字的短语（如 #exr("ex:12.5") 中的那些）也将没有所指，即无法指称。

#ex[
#sublist[
#sub("a.", [
the mother of Superman#linebreak()
])
#sub("b.", [
the man who Superman rescued
])
]

]

这些观察支持如下主张：复合表达的所指（通常）可以从其组成部分的所指预测出来。既然句子由具有所指的组成部分（词和短语）构成，这表明句子的所指也可能是组合性的。在其经典论文《论涵义与所指》（#en[Über Sinn und Bedeutung]）中，Frege #cite(<Frege1892>) 论证这是真的；但他承认，认为句子既有涵义又有所谓似乎很奇怪（至少乍看如此）。句子不是该术语正常意义上的“指称表达式”，那么它们所指的能是什么呢？

弗雷格考虑过句子的所指是它所表达命题的可能性。但当我们把一个共指表达替换为另一个时，这一假说会导致意外结果。塞缪尔·克莱门斯是一位美国作家，以笔名马克·吐温写作；所以这两个名字都指称同一个人。既然两个名字具有相同所指，我们期望把其中一个名字替换为另一个，如 #exr("ex:12.6") 所示，不会影响整个句子的所指。

#ex[
#sublist[
#sub("a.", [
#en[The Prince and the Pauper] was written by Mark Twain.#linebreak()
])
#sub("b.", [
#en[The Prince and the Pauper] was written by Samuel Clemens.
])
]

]

当然，得到的句子必须具有相同真值；碰巧两者都为真。然而，一个说英语但不太了解美国文学的人，可以毫无不一致地相信（#exr("ex:12.6")a）而不相信（#exr("ex:12.6")b）。对弗雷格来说，如果一个理性说话人可以同时相信一个句子为真而相信另一个为假，那么这两个句子就不能表达同一命题。

像 #exr("ex:12.7") 这样的例子导致同样结论。亚伯拉罕·林肯是美国第 16 任总统，所以把短语 #en[Abraham Lincoln] 替换为短语 #en[the 16#sups[th] #en[president of the United States]] 不应当改变整个句子的所指。但历史事实可能不同：亚伯拉罕·林肯可能幼年夭折，或在 1860 年落选，等等。在那些情况下，句子（#exr("ex:12.7")b）很可能为真而句子（#exr("ex:12.7")a）为假。这再次证明两个句子不表达同一命题，因为单个命题在任何单一情境中不能同时为真和为假。

#ex[
#sublist[
#sub("a.", [
Abraham Lincoln ended slavery in America.#linebreak()
])
#sub("b.", [
The 16#sups[th] president of the United States ended slavery in America.
])
]

]

弗雷格得出结论：（陈述）句子的所指不是它所表达的命题，而是它的真值。弗雷格把句子所表达的命题认定为其涵义。

句子的真值与名词短语的所指之间存在清楚的平行关系。第一，两者都不能孤立地确定，而只能相对于特定情境或论域来确定。第二，两者在不同情境中可能具有不同值。第三，两者在替换共指表达下都得以保留。这一点已在（#exr("ex:12.3")–#exr("ex:12.4")）中对名词短语说明，在（#exr("ex:12.6")–#exr("ex:12.7")）中对句子说明。最后，我们指出含有非指称表达作为组成成分的名词短语，如 #exr("ex:12.5") 中的那些，也将无法指称，即没有所指。同样，弗雷格论证说含有非指称表达的句子将没有真值。他指出像 #exr("ex:12.8") 中的句子既不为真也不为假；它们不能被评价，因为其主语名词短语无法指称。这些平行关系为把句子的所指视为其真值提供了强有力动因。

#ex[
#sublist[
#sub("a.", [
Superman rescued the Governor’s daughter.#linebreak()
])
#sub("b.", [
The largest even number is divisible by 7.
])
]

]

然而，某些类型的句子，如 #exr("ex:12.9") 中的那些，含有非指称表达却仍然似乎具有真值。即使在一个没有圣诞老人也没有青春泉的世界里，也有可能确定这些句子是真还是假。这类句子被称为#sc[指称上不透明的]，意思是它们的所指不能从其组成部分的所指预测出来。在这些具体例子中，不透明性是由于 #en[believe] 和 #en[hope] 这类动词的特殊属性。（我们将在#ref(<sec:15>, supplement: none)中讨论其他类型的不透明性。）

#ex[
#sublist[
#sub("a.", [
The Governor still believes in Santa Claus.#linebreak()
])
#sub("b.", [
Ponce de León hoped to find the fountain of youth.
])
]

]

=== 命题态度 <sec:12.4>
#en[Believe] 和 #en[hope] 属于一大类通常称为#sc[命题态度动词]的动词，因为它们带一个命题论元（表达为补足语从句），并指称经历者对该命题的心理状态或态度。这一类中的其他动词包括 #en[think, expect, want, know] 等。正如我们刚才提到的，这些动词的补足语从句是指称上不透明的。#exr("ex:12.10") 给出了涉及这类动词的句子的更多例子。

#ex[
#sublist[
#sub("a.", [
John believes \[that the airplane was invented by an Irishman\].#linebreak()
])
#sub("b.", [
Henry wants \[to marry a Catholic\].#linebreak()
])
#sub("c.", [
Mary knows \[that Abraham Lincoln ended slavery in America\].
])
]

]

弗雷格指出，当我们在命题态度动词的补足语从句中把一个共指表达替换为另一个时，整个句子的真值可能受到影响。例如，既然 #en[Mark Twain] 和 #en[Samuel Clemens] 指称同一个人，可替换原则预测（#exr("ex:12.11")a）中的肯定陈述与其（#exr("ex:12.11")b）中相应的否定陈述应当具有相反真值。然而，两个句子显然可能同时为真（并且对同一个名为 #en[Mary] 的人而言）。同样，可替换原则预测（#exr("ex:12.11")c）和（#exr("ex:12.11")d）应具有相同真值。然而，很难想象一个有正常智力的人会使（#exr("ex:12.11")d）为真。

#ex[
#sublist[
#sub("a.", [
Mary knows \[that #en[The Prince and the Pauper] was written by Mark Twain\].#linebreak()
])
#sub("b.", [
Mary does not know \[that #en[The Prince and the Pauper] was written by#linebreak()
  Samuel Clemens\].#linebreak()
])
#sub("c.", [
Mary does not know \[that Samuel Clemens is Mark Twain\].#linebreak()
])
#sub("d.", [
?\#Mary does not know \[that Samuel Clemens is Samuel Clemens\].
])
]

]

如上所述，命题态度动词的这一属性称为#sc[指称不透明性]；命题态度动词的补足语是#sc[不透明语境]的一个例子，即所指似乎不是组合性的语境，因为可替换原则失效。弗雷格用下面这对例子进一步说明指称不透明性。#exr("ex:12.12") 中的两个补足语从句都是真陈述，但只有第一个是哥白尼实际相信的（他相信行星轨道是圆的）。既然陈述小句的所指是其真值，并且两个补足语从句单独考虑时具有相同真值，可替换原则将预测句子（#exr("ex:12.12")a）和（#exr("ex:12.12")b）作为整体应具有相同所指，即相同真值。但实际上（#exr("ex:12.12")a）为真而（#exr("ex:12.12")b）为假。

#ex[
#sublist[
#sub("a.", [
Copernicus believed \[that the earth revolves around the sun\].#linebreak()
])
#sub("b.", [
Copernicus believed \[that the planetary orbits are ellipses\].
])
]

]

命题态度动词对组合性原则构成重大挑战。弗雷格的解决办法是提出小句或名词短语的所指在不透明语境中发生“转移”，使得在这些语境中它们指称其惯常涵义而不是正常所指。例如，#exr("ex:12.12") 中补足语从句的所指，由于出现在不透明语境中，不是它们的真值而是它们所表达的命题（其惯常涵义）。这一转移解释了为什么具有不同涵义的名词短语或小句在这些语境中不能自由替换，即使它们似乎具有相同所指。

弗雷格的提议在某些方面类似于当一个词或短语被#sc[提及]而不是被#sc[使用]时发生的指称“转移”：如（#exr("ex:12.13")b）与（#exr("ex:12.13")a）的对比。在这类语境中，被引用的词或短语只指称其自身。当指称表达式被提及时，可替换性失效，如（#exr("ex:12.13")c–d）所示。即使两个名字在正常使用时都指称同一个人，这两个句子也不等价：（#exr("ex:12.13")c）为真，而（#exr("ex:12.13")d）为假。

#ex[
#sublist[
#sub("a.", [
Maria is a pretty girl.#linebreak()
])
#sub("b.", [
#en[Maria] is a pretty name.#linebreak()
])
#sub("c.", [
Samuel Clemens adopted the pen name #en[Mark Twain].#linebreak()
])
#sub("d.", [
Mark Twain adopted the pen name #en[Samuel Clemens].
])
]

]

我们现在可以理解为什么像 #exr("ex:12.14") 中那些含有非指称表达的句子仍然可以具有真值。#en[Hope] 和 #en[want] 是命题态度动词。因此其补足语从句的所指不是它们的真值而是它们所表达的命题。整个句子的所指（即真值）可以组合地推导出来，因为所有组成成分都有定义明确的所指。

#ex[
#sublist[
#sub("a.", [
Ponce de León hoped to find the fountain of youth.#linebreak()
])
#sub("b.", [
James Thurber wanted to see a unicorn.
])
]

]

=== #en[de dicto] 与 #en[de re] 歧义 <sec:12.5>
不透明语境（包括命题态度动词的补足语从句）的另一个有趣属性是，出现在这类语境中的有定名词短语有时可以接受两种不同解释。它们既可以用来指称一个特定个体，如（#exr("ex:12.15")a）所示，也可以用来识别一种个体类型或个体属性，如（#exr("ex:12.15")b）所示。

#ex[
#sublist[
#sub("a.", [
I hope to meet with #en[the Prime Minister] next year, (after he retires from office).#linebreak()
])
#sub("b.", [
I hope to meet with #en[the Prime Minister] next year; (we’ll have to wait for the October election before we know who that will be).
])
]

]

指称特定个体的前者读法称为 #en[de re]（“关于事物”）解释。名词短语识别个体属性的后者读法称为 #en[de dicto]（“关于词语”或“关于所说内容”）解释。#exr("ex:12.16") 说明了同样类型的歧义。

#ex[
#sublist[
#sub("a.", [
I wanted #en[my husband] to be a Catholic, (but he said he was too old to convert).#linebreak()
])
#sub("b.", [
I wanted #en[my husband] to be a Catholic, (but I ended up marrying a Sikh).
])
]

]

在 #en[de re] 解释下，有定名词短语指称一个特定个体：在（#exr("ex:12.15")a）中是说话时担任首相的人，在（#exr("ex:12.16")a）中是说话时与说话人结婚的人。在 #en[de dicto] 解释下，有定名词短语的语义贡献不是它所指称的东西而是它的涵义：一种属性（例如担任首相的属性，或与说话人结婚的属性）而不是特定个体。不透明语境中这种从所指到涵义的“转移”类似于上一节讨论的补足语从句的事实。类似的歧义也出现在无定名词短语上，如 #exr("ex:12.17") 所示。

#ex[
#sublist[
#sub("a.", [
The opposition party wants to nominate #en[a retired movie star] for President.#linebreak()
])
#sub("b.", [
The Dean believes that I am collaborating with #en[a famous linguist].
])
]

]

对无定短语来说，两种读法常称为#sc[特定]与#sc[非特定]；但我们也可以把 #en[de dicto] 与 #en[de re] 这对术语应用于这些情况。#footnote[我们遵循 von Heusinger #cite(<vonHeusinger2011>) 这样使用这些术语。] 在特定（#en[de re]）读法下，（#exr("ex:12.17")a）中的短语 #en[a retired movie star] 指称一个特定个体，例如罗纳德·里根或约瑟夫·埃斯特拉达（菲律宾前总统）；因此在这种读法下，句子（#exr("ex:12.17")a）意味着反对党心中有某个特定候选人，此人恰好是一位退休演员（无论党派领导人是否意识到这一点）。在非特定（#en[de dicto]）读法下，该短语指称一种属性或类型，而不是特定个体。在这种读法下，句子（#exr("ex:12.17")a）意味着反对党心中没有特定候选人，但知道他们想要什么样的人；而曾是退休演员是他们寻找的资格之一。

这些 #en[de dicto]–#en[de r(e)] 歧义涉及真正的语义歧义，因为两种读法具有不同真值条件。例如，假设我正在与诺姆·乔姆斯基合编一本政治论文集。院长知道这一合作，但只通过政治著作了解乔姆斯基，没有意识到他还是一位著名语言学家。在这种情况下，句子（#exr("ex:12.17")b）在 #en[de re] 读法下为真，而在 #en[de dicto] 读法下为假。

正如我们将在量词讨论（#ref(<sec:14>, supplement: none)）中看到的，#en[de dicto]–#en[de re] 歧义常常可以被解释或分析为#sc[辖域歧义]的实例。然而，无定名词短语的特定与非特定歧义即使在不涉及辖域效应的语境中也会出现。#footnote[Fodor & Sag #cite(<FodorSag1982>)。]

=== 结语 <sec:12.6>
第 #ref(<sec:12.3>, supplement: none) 节开头引用的弗雷格段落描述了人类语言令人惊叹的力量：“甚至对于一个人类首次把握的思想，它也提供一件外衣，使另一个对它完全陌生的人能够认出它。”正是这种能产性，即传达新颖思想的能力，是我们在试图说明句子意义的组合性时所寻求理解的。

在接下来的两章中，我们非常简要地介绍一种广泛使用的方法，用于建模复杂表达的意义如何由其组成成分的意义组合而成。基于弗雷格的直觉（上 面第 #ref(<sec:12.3>, supplement: none) 节已讨论），即句子的所指是其真值，我们描述一种组合词和短语的所指以推导句子所表达命题真值条件的方法。然后在#ref(<sec:15>, supplement: none)中我们讨论更多语境，在其中（如同上面第 #ref(<sec:12.4>, supplement: none) 节讨论的命题态度动词那样）纯粹指称的处理是不充分的。

#readingbox([延伸阅读], [
Abbott #cite(<Abbott2010>, supplement: [§2.1.]) 对弗雷格关于涵义与所指的著名论文作了很好的总结。Goldberg #cite(<Goldberg2015>) 和 Pagin & Westerståhl #cite(label("PaginWesterståhl2010")) 讨论了对组合性原则的一些挑战。Zalta #cite(<Zalta2017>) 概述了弗雷格的生平与工作。
])

#readingbox([讨论练习], [
#para[A. Discuss the validity of the following inference (assuming that (a) and (b) are true):]

#xenum((
[俄狄浦斯想娶伊俄卡斯忒。],
[伊俄卡斯忒是俄狄浦斯的母亲。#linebreak()#line(length: 100%, stroke: 0.6pt)#linebreak()],
[因此，俄狄浦斯想娶他的母亲。],
))

])
