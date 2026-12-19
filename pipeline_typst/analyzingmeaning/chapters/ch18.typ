#import "../template.typ": *
#import "../refs.typ": *

== 因为（#en[because]） <sec:18>
=== 引言 <sec:18.1>
本章通过追问连词 #en[because] 对句子意义作出什么贡献来探讨其意义。#en[Because] 用来连接两个命题，因此它对句子意义的贡献在于这两个命题之间的语义关系。

我们在第 #ref(<sec:18.2>, supplement: none) 节先把由 #en[because] 引导的原因从句与由 #en[when] 引导的时间从句作比较。时间从句起状语修饰语作用，但我们将论证 #en[because] 具有不同功能：它把两个命题组合成一个新命题，断言存在因果关系。支持这一分析的一个重要证据来自某些在 #en[because] 从句中出现而在时间从句中不出现的辖域歧义。

连词常常是多义的，#footnote[Aikhenvald #cite(<Aikhenvald2009>)。] 许多作者指出 #en[because] 可以有几种不同语义功能。然而，正如我们在第 #ref(<sec:18.3>, supplement: none) 节讨论的，有人论证这些不同功能并不代表不同涵义。相反，有人提出 #en[because] 只有一个涵义，可以在不同意义领域（例如命题意义与话语意义）中使用。#sc[语用歧义]这一术语被提出来描述这类情况。

在第 #ref(<sec:18.5>, supplement: none) 节中，我们讨论德语中两个不同的因果连词。其中一个引导从属原因从句并贡献核心的、真值条件的内容；另一个引导“并列”原因从句并贡献使用条件内容。在第 #ref(<sec:18.4>, supplement: none) 节中，我们论证英语中也存在类似情况。连词 #en[because] 可以引导两种不同类型的从句：从属与并列。前者贡献核心的真值条件内容，后者贡献使用条件内容。

=== #en[Because] 作为二位算子 <sec:18.2>
状语从句出现在复合句中，其中两个（或更多）命题被组合产生单个复合命题。然而并非所有状语从句具有相同语义属性。（#exr("ex:18.1")–#exr("ex:18.2")）中的例子说明了时间从句与原因从句之间的一些差异：

#ex[
#sublist[
#sub("a.", [
Prince Harry wore his medals when he visited the Pope.#linebreak()
])
#sub("b.", [
Prince Harry didn’t wear his medals when he visited the Pope.#linebreak()
])
#sub("c.", [
Did Prince Harry wear his medals when he visited the Pope?
])
]

]

#ex[
#sublist[
#sub("a.", [
Arthur married Susan because she is rich.#linebreak()
])
#sub("b.", [
Arthur didn’t marry Susan because she is rich.#linebreak()
])
#sub("c.", [
Did Arthur marry Susan because she is rich?
])
]

]

#exr("ex:18.1") 中的三个句子都暗示哈利拜访了教皇。正如我们在#ref(<sec:3>, supplement: none)中指出的，时间从句触发一个预设：它们所包含的命题为真。原因从句不触发这类预设。虽然句子（#exr("ex:18.2")a）暗示苏珊很富有，句子（#exr("ex:18.2")b–c）并不带有这一推理。一个不相信苏珊富有的人可以恰当地说出（#exr("ex:18.2")b）；一个不知道苏珊是否富有的人可以恰当地说出（#exr("ex:18.2")c）。

所以 #en[q because p] 并不预设 #en[p] 为真；但它蕴涵 #en[p] 和 #en[q] 都为真。这一蕴涵在 #exr("ex:18.3") 中得到证明。

#ex[
#sublist[
#sub("a.", [
George VI became King of England because Edward VIII abdicated;#linebreak()
  \#but George did not become king.#linebreak()
])
#sub("b.", [
George VI became King of England because Edward VIII abdicated;#linebreak()
  \#but Edward did not abdicate.
])
]

]

时间从句与原因从句之间的第二个差异涉及否定的效应。（#exr("ex:18.2")b）中的否定陈述有歧义。它既可以意味着“亚瑟没有娶苏珊，他不娶她的原因是因为她富有”；也可以意味着“亚瑟确实娶了苏珊，但他娶她的原因不是因为她富有”。句子（#exr("ex:18.1")b）中没有出现这样的歧义。

（#exr("ex:18.1")a）中的时间从句起修饰语作用；它通过限制主句命题的时间指称，使主句所表达的命题更具体或精确。#en[Because] 从句似乎具有不同种类的语义功能。Johnston #cite(<Johnston1994>) 论证 #en[because] 最好被分析为算子 CAUSE，它通过断言两个命题之间的因果关系把两个命题组合成单个命题。#footnote[这个算子大概不同于形态使因中的因果算子，后者常被认为是个体与事件/情境之间的关系。] 我们可以如 #exr("ex:18.4") 所示定义这个算子：

#ex[

$"CAUSE"(p,q)$ is true iff $p$ is true, $q$ is true, and $p$ being true causes $q$ to be true.

]

例如，如果 #en[p] 和 #en[q] 是对过去事件的描述，$"CAUSE"(p,q)$ 将意味着 #en[p] 的发生导致 #en[q] 发生。CAUSE 的真值表看起来会很像 #en[and] 的真值表；但有一个关键额外意义元素不会出现在真值表中，即两个命题之间的因果关系。#footnote[因果性的定义是一个长期存在的哲学问题，我们在这里不处理。思考它的一种方式利用反事实条件句（见#ref(<sec:19>, supplement: none)）：$"CAUSE"(p,q)$ 意味着如果 #en[p] 没有发生，#en[q] 也不会发生。]

这一分析立即用否定辖域解释了句子（#exr("ex:18.2")b）的歧义：

#ex[
#sublist[
#sub("a.", [
$¬"CAUSE"("RICH"(s), "MARRY"(a,s))$#linebreak()
])
#sub("b.", [
$ "CAUSE"("RICH"(s), ¬"MARRY"(a,s))$
])
]

]

如果这一方法是正确的，我们会期望也发现涉及 #en[because] 从句的其他种类辖域歧义。这个预测结果是对的：在形如 #en[q because p] 的句子中，如果第一个分句含有带辖域的表达（如量词、情态词或命题态度动词），该表达可以被解释为对整个句子取辖域或仅对其直接分句取辖域。（#exr("ex:18.6")–#exr("ex:18.7")）给出了一些例子。

#ex[
#sublist[
#sub("a.", [
$"CAUSE"("JOIN"(c, a u b t w)$, \[few $x$: $"person"(x)$\] $"ADMIRE"(x,c))$#linebreak()
])
#sub("b.", [
\[few $x$: $"person"(x)$\] $"CAUSE"("JOIN"(c, a u b t w), "ADMIRE"(x,c))$
])
]

]

#ex[
#sublist[
#sub("a.", [
$"BELIEVE"(s, "CAUSE"("GULLIBLE"(s), "LOVE"(h,s))$#linebreak()
])
#sub("b.", [
$"CAUSE"("GULLIBLE"(s), "BELIEVE"(s, "LOVE"(h,s)))$#linebreak()
    \[$s$ = speaker; $h$ = hearer\]
])
]

]

句子 #exr("ex:18.6") 的一个在我们世界中显然为假的读法是：只有少数人钦佩丘吉尔，原因是他加入了 AUBTW。句子 #exr("ex:18.6") 的另一个读法在我们世界中很可能为真：只有少数人对丘吉尔的钦佩是由他加入 AUBTW 所驱动的；但许多其他人可能因其他原因钦佩他。（读者应推导出句子 #exr("ex:18.7") 的两种读法。）

=== #en[because] 的语义功能 <sec:18.3>
现在让我们考虑 #en[because] 的表面多义。Sweetser #cite(<Sweetser1990>, supplement: [76–78]) 提出 #en[because]（以及一些其他连词）可以以三种不同方式使用：

#quotebox[
连词可以被解释为适用于（至少）三个领域之一，其中对“正确”解释的选择不取决于形式，而取决于一种语用驱动的选择：把被连接的从句看作内容单位、逻辑实体还是言语行为。\[1990\]
]

#ex[
#sublist[
#sub("a.", [
John came back because he loved her.  #h(1fr)  \[#sc[content] domain\]#linebreak()
])
#sub("b.", [
John loved her, because he came back. #h(1fr)   \[#sc[epistemic] domain\]#linebreak()
])
#sub("c.", [
What are you doing tonight, because there’s a good movie on. #linebreak()
#h(1fr) \[#sc[speech act] domain\]
])
]

]

内容领域与真实世界因果性有关；在（#exr("ex:18.8")a）中，约翰的爱导致他回来。认识领域（#exr("ex:18.8")b）与说话人作出主句所表达断言的理由有关：#en[because] 从句的内容（#en[he came back]）为相信该断言（#en[John loved her]）为真提供了证据。许多作者把这种用法称为 because 的#sc[传信]用法。

Sweetser 如下解释言语行为领域（#exr("ex:18.8")c）：

#quotebox[
#en[because] 从句给出主句所体现的#en[言语行为]的原因。读法大致是“我#en[问]你今晚做什么，因为我想建议我们去看这部好电影”。\[1990\]
]

我们可以（有点非形式地）如（#exr("ex:18.40")a–c）所示表达这三类原因从句所涉及的因果关系。

#ex[
#sublist[
#sub("a.", [
#en[John came back because he loved her.]  #h(1fr)  \[real-world causation\]
$"CAUSE"("LOVE"(j,m), "COME_BACK"(j))$  #h(1fr) (assuming #en[her] = Mary)#linebreak()
])
#sub("b.", [
#en[John loved her, because he came back.] #h(1fr)   \[evidential use\] 
$"CAUSE"("COME_BACK"(j)$, I have grounds to assert that $"LOVE"(j,m)$)#linebreak()
])
#sub("c.", [
#en[What are you doing tonight, because there’s a good movie on.]
#linebreak()
CAUSE(there’s a good movie on, I ask you what you are doing tonight) 
#h(1fr) \[speech act use\]
])
]

]

Sweetser 否认上述三种用法涉及 #en[because] 的不同涵义。相反，她论证 #en[because] 具有单一涵义，可以作用于三个不同层面或意义领域。她借用 Horn #cite(<Horn1985>) 的术语，把这种情况描述为#sc[语用歧义]的一个例子；换句话说，是用法歧义而不是涵义歧义。

这似乎是一个很合理的提议，但任何这样的提议都需要说明如下事实：#en[because] 的各种用法被许多真实差异（语义和结构上的）区分开。其中最明显的是两个分句之间停顿或“逗号语调”的出现。停顿在“内容领域”用法中似乎是可选的，如（#exr("ex:18.9")a）所示，但在其他用法中是强制性的。如果在（#exr("ex:18.9")b–c）中省略停顿，句子只能被解释为表达真实世界因果性，尽管这种解释有点古怪。（带停顿时，（#exr("ex:18.9")b）说明传信用法，而（#exr("ex:18.9")c）说明言语行为用法。）

#ex[
#sublist[
#sub("a.", [
Mary scolded her husband (,) because he forgot their anniversary.#linebreak()
])
#sub("b.", [
Arnold must have sold his Jaguar \#(,) because I saw him driving a 1995 minivan.#linebreak()
])
#sub("c.", [
Are you hungry \#(,) because there is some pizza in the fridge?
])
]

]

我们将在第 #ref(<sec:18.4>, supplement: none) 节提出，这些句子中停顿或语调断裂的有无是不同句法结构（从属与并列）的标志，而句法结构又决定潜在语义功能的范围。但首先我们考察德语中不同类型的原因从句，德语中句法从属有清楚标记。

=== 德语中两个表示“因为”的词 <sec:18.5>
德语有两个不同的词被翻译为“因为”。#footnote[许多其他语言也有两个表示“因为”的词，包括现代希腊语、荷兰语和法语（#cite(<Pit2003>)、#cite(<Kitis2006>)）。] 这两个词都可以用来描述真实世界因果性，如（#exr("ex:18.27")–#exr("ex:18.28")）所示。在每种情况下，a 句和 b 句具有相同英语翻译。#footnote[本节材料几乎完全基于 Tatjana Scheffler #cite(<Scheffler2005>)、Scheffler #cite(<Scheffler2008>) 的工作，凡未另行注明出处的例子都来自这些著作。]

#ex[
#sublist[
#sub("a.", [
#table(columns: 10, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Ich], [habe], [den], [Bus], [verpasst,], [#en[weil]], [ich], [spät], [dran], [war.], [#sc[1sg]], [#sc[aux]], [the.#sc[acc]], [bus], [missed], [because], [#sc[1sg]], [late], [there], [was])#linebreak() ‘I missed the bus because I got there late.’ #linebreak()
])
#sub("b.", [
Ich habe den Bus verpasst, #en[denn] ich war spät dran. (same meaning)#footnote[#link("http://answers.yahoo.com")[http://answers.yahoo.com]]
])
] 
]

#ex[
#sublist[
#sub("a.", [
#table(columns: 9, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Die], [Straße], [ist], [ganz], [naß,], [#en[weil]], [es], [geregnet], [hat.], [the.#sc[nom]], [street], [is], [all], [wet], [because], [it], [rained], [#sc[aux]])#linebreak() ‘The street is wet because it rained.’ #linebreak()
])
#sub("b.", [
Die Straße ist ganz naß, #en[denn] es hat geregnet. (same meaning)#footnote[Scheffler#cite(<Scheffler2008>, supplement: [§3.1])]
])
] 
]

然而在其他语境中这两个词不能互换。正如 Scheffler #cite(<Scheffler2005>)、Scheffler #cite(<Scheffler2008>) 所证明的，只有 #en[denn] 可以用来翻译 Sweetser 的认识领域 #exr("ex:18.29") 和言语行为领域 #exr("ex:18.30") 中的原因从句；#en[weil] 在这些语境中不可能。

#ex[
#sublist[
#sub("a.", [
#table(columns: 9, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Es], [hat], [geregnet,], [#en[denn]], [die], [Straße], [ist], [ganz], [naß.], [it], [has], [rained], [because], [the.#sc[nom]], [street], [is], [all], [wet])#linebreak() ‘It was raining, because the street is wet.’ #linebreak()
])
#sub("b.", [
\*Es hat geregnet, #en[weil] die Straße ganz naß ist.
])
]

]

#ex[
#sublist[
#sub("a.", [
#table(columns: 7, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Ist], [vom], [Mittag], [noch], [etwas], [übrig?], [], [is], [from], [midday], [still], [anything], [left.over], [], [#linebreak()], [#en[Denn]], [ich], [habe], [schon], [wieder], [Hunger.], [because], [#sc[1sg]], [have], [already], [again], [hunger], [])#linebreak() ‘Is there anything left over from lunch? Because I’m already hungry again.’ #linebreak()
])
#sub("b.", [
?? Ist vom Mittag noch etwas übrig? #en[Weil] ich schon wieder Hunger habe.
])
] 
]

关于#ref(<sec:11>, supplement: none)讨论的真值条件（核心）意义与使用条件意义的对比，Scheffler 表明 #en[weil] 引导核心原因从句，而 #en[denn] 引导使用条件原因从句。我们这里简要总结支持这一主张的一些证据。第一，如 #exr("ex:18.34") 所示，#en[weil] 从句可以被解释在主句否定的辖域内，而 #en[denn] 从句不能。

#ex[
#sublist[
#sub("a.", [
#table(columns: 12, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Paul], [ist], [nicht], [zu], [spät], [gekommen,], [#en[weil]], [er], [den], [Bus], [verpaßt], [hat.], [Paul], [#sc[aux]], [#sc[neg]], [too], [late], [come], [because], [he], [the.#sc[acc]], [bus], [missed], [#sc[aux]], [#linebreak()], [\[Sondern], [er], [hatte], [noch], [zu], [tun.\]], [], [], [], [], [], [rather], [he], [had], [still], [to], [do], [], [], [], [], [], [])#linebreak() ‘Paul wasn’t late because he missed the bus. \[But rather, because he still had work to do.\]’ #linebreak()
])
#sub("b.", [
\#Paul ist nicht zu spät gekommen, #en[denn] er hat den Bus verpaßt. \[Sondern er hatte noch zu tun.\]
])
] 
]

同样，疑问句中的 #en[weil] 从句可以被解释为被提问内容的一部分，即在疑问力辖域内（#exr("ex:18.35")a）。#en[Denn] 从句不能以这种方式解释，如（#exr("ex:18.35")b）所示。

#ex[
#sublist[
#sub("a.", [
#table(columns: 10, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Wer], [kam], [zu], [spät,], [#en[weil]], [er], [den], [Bus], [verpaßt], [hat?], [who], [came], [too], [late], [because], [he], [the], [bus], [missed], [has])#linebreak() ‘Who was late because he missed the bus?’ #linebreak()
])
#sub("b.", [
?? Wer kam zu spät, #en[denn] er hat den Bus verpaßt?
])
]

]

#en[Weil] 从句可以用来回答 #en[why] 问题，其中因果关系是问题的焦点（#exr("ex:18.33")a）。#en[Denn] 从句不能这样使用（#exr("ex:18.33")b）。

#ex[
#sublist[
#sub("a.", [
#table(columns: 8, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Warum], [ist], [die], [Katze], [gesprungen?], [], [], [], [why], [#sc[aux]], [the.#sc[nom]], [cat], [jumped], [], [], [], [#linebreak()], [#linebreak()], [–], [#en[Weil]], [sie], [eine], [Maus], [sah.], [–], [because], [she], [a], [mouse], [saw], [], [])#linebreak() ‘Why did the cat jump? – Because it saw a mouse.’ #linebreak()
])
#sub("b.", [
–\*#en[Denn] sie sah eine Maus.
])
] 
]

#en[Denn] 从句不能嵌入从句，而 #en[weil] 从句可以。例 #exr("ex:18.36") 在补足语从句中说明这一对比，#exr("ex:18.37") 在条件从句中说明。

#ex[
#sublist[
#sub("a.", [
#table(columns: 12, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Ich], [glaube], [nicht,], [daß], [Peter], [nach], [Hause], [geht,], [#en[weil]], [er], [Kopfschmerzen], [hat.], [#sc[1sg]], [believe], [#sc[neg]], [#sc[comp]], [Peter], [to], [home], [goes], [because], [he], [headache], [has])#linebreak() ‘I don’t believe that Peter is going home because he has a headache.’ #linebreak()
])
#sub("b.", [
\#Ich glaube nicht, daß Peter nach Hause geht, #en[denn] er hat Kopfschmerzen.#footnote[This sentence cannot be used with the intended meaning, in which the speaker expresses disbelief that the headache was the reason for Peter’s going home. The #en[denn] clause would be grammatical as a parenthetical comment, but in this particular example that parenthetical reading seems semantically incoherent.]
])
] 

]

#ex[
#sublist[
#sub("a.", [
Wenn Peter zu spät kam, #en[weil] er den Bus verpaßt hat, war es seine eigene Schuld.#linebreak()
#linebreak() ‘If Peter was late because he missed the bus, it was his own fault.’ #linebreak()
])
#sub("b.", [
\#Wenn Peter zu spät kam, #en[denn] er hat den Bus verpaßt, war es seine eigene Schuld.
])
] 
]

跨语言看来，核心原因从句总是表达真实世界因果性。相比之下，使用条件原因从句通常可以表达 Sweetser 识别出的三种语义功能中的任何一种。德语 #en[weil] 与 #en[denn] 之间的差异提供了这一模式的非常清楚实例。

除了语义类型和功能差异之外，这两个连词之间也有结构差异：#en[weil] 是从属连词，而 #en[denn] 不是。我将把 #en[denn] 从句的结构称为#sc[并列]。#footnote[并列结构是插入性评论的特征。采用这一分析我不同于 Scheffler，她把 #en[denn] 从句的结构描述为一种特殊类型的并列。] 德语中从属与并列或并列结构之间的差异由于词序差异而清楚可见。在德语主句中，助动词（如果没有助动词则是带时态的主要动词）占据小句第二位置，如（#exr("ex:18.31")a）所示。这也是在并列和并列从句中观察到的词序。然而在从句中，助动词或带时态的主要动词占据小句最后位置，如（#exr("ex:18.31")b）所示。#footnote[这对由连词或补足语引导词引导的从句成立。如果从句开头没有连词或补足语引导词，助动词或带时态的主要动词占据第二位置。]

#ex[
#sublist[
#sub("a.", [
#table(columns: 5, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Ich], [#en[habe]], [dieses], [Buch], [gelesen.], [#sc[1sg].#sc[nom]], [have], [this.#sc[acc]], [book], [read.#sc[ptcp]])#linebreak() ‘I have read this book.’
])
#sub("b.", [
#table(columns: 8, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Sie], [sagt,], [daß], [er], [dieses], [Buch], [gelesen], [#en[hätte].], [#sc[3sg].#sc[f].#sc[nom]], [says], [that], [#sc[3sg].#sc[m].#sc[nom]], [this.#sc[acc]], [book], [read], [have.#sc[sbjv]])#linebreak() ‘She says that he has read this book.’
])
] 
]

回顾例（#exr("ex:18.27")–#exr("ex:18.28")），我们可以看到带时态的动词 #en[war]“是”和 #en[hat]“有”在 #en[denn] 后出现于第二位置，而在 #en[weil] 后出现于最后位置。这一对比清楚表明 #en[weil] 从句是从属的而 #en[denn] 从句不是。进一步证据来自如下事实：#en[weil] 从句可以前置而 #en[denn] 从句不能，如 #exr("ex:18.32") 所示。

#ex[
#sublist[
#sub("a.", [
#en[Weil] es geregnet hat, ist die Straße naß.#linebreak()
#linebreak() ‘Because it rained, the street is wet.’
])
#sub("b.", [
\*#en[Denn] es hat geregnet, ist die Straße naß.#linebreak()
])
] 
]

我们在德语中观察到的模式似乎跨语言成立，至少作为一种相当强的倾向：并列原因从句（如德语中用 #en[denn] 标记的）总是贡献使用条件意义。跨语言似乎也有相当强的偏好，认为从属原因从句贡献核心意义。#footnote[一些证据表明这第二个相关可能结果是一种语用推理，也许是 一般化会话隐涵。或者，我们可以把从属原因从句偶尔的传信或言语行为用法分析为强制效应。]

=== 英语中从属与并列的 #en[because] <sec:18.4>
英语 #en[because] 既有从属用法也有并列用法。两种用法由逗号语调区分：它在并列结构中强烈受偏好（如果不是强制性的），但在真正的从属结构中不可能。#footnote[并列 #en[because] 似乎在语义上等价于因果 #en[for]，并在现代英语口语中很大程度上取代了因果 #en[for]。] 并列 #en[because] 可以用来表达第 #ref(<sec:18.3>, supplement: none) 节讨论的全部三种语义功能：真实世界因果性（#exr("ex:18.41")a）、传信（#exr("ex:18.41")b）和言语行为（#exr("ex:18.41")c）。

#ex[
#sublist[
#sub("a.", [
Mary scolded her husband, because he forgot their anniversary.
])
#sub("b.", [
Arnold must have sold his Jaguar, because I saw him driving a 1995 minivan.
])
#sub("c.", [
The last train leaves at 6 PM, because you must be anxious to get home.
])
]

]

从属 #en[because] 只允许其中第一种（#exr("ex:18.42")a）。即使在传信（#exr("ex:18.42")b）或言语行为（#exr("ex:18.42")c）读法在语用上会合理得多的语境中，当作为单个语调单位读出时，只可能得到古怪的真实世界因果读法。

#ex[
#sublist[
#sub("a.", [
\[\]Mary scolded her husband because he forgot their anniversary.
])
#sub("b.", [
\[??\]Arnold must have sold his Jaguar because I saw him driving a 1995 minivan.
])
#sub("c.", [
\[??\]The last train leaves at 6 PM because you must be anxious to get home.
])
]

]

只有从属 #en[because] 从句可以前置。因此前置的 #en[because] 从句只允许真实世界因果读法：

#ex[
#sublist[
#sub("a.", [
\[\]Because it’s raining, we can’t go to the beach. #h(1fr) \[#sc[content]\]
])
#sub("b.", [
\[??\]Because I saw Arnold driving a 1995 minivan, he sold his Jaguar. #linebreak() #h(1fr) \[\*#sc[evidential]\]
])
#sub("c.", [
\[??\]Because you must be anxious to get home, the last train leaves at 6 PM.#footnote[These judgments are much stronger with causal #en[for], which is always paratactic: \*#en[The last train leaves at 6 PM for you must be anxious to get home]; \*#en[For you must be anxious to get home, the last train leaves at 6 PM].] #h(1fr) \[\*#sc[speech act]\]
])
]

]

与上一节描述的模式一致，从属 #en[because] 从句表达核心内容，而并列 #en[because] 从句表达使用条件意义。因此，从属 #en[because] 可以被否定、提问并嵌入条件句，而并列 #en[because] 这些都不行。

既然从属 #en[because] 可以被否定，像（#exr("ex:18.43")a）这样的例子就涉及辖域歧义。在此例中，更合理的读法（丈夫被责骂不是因为健忘，而是因为其他原因）需要否定对因果关系取辖域。这一读法在并列例子（#exr("ex:18.43")b）中不可用。该例子唯一可能的读法是因果对否定取辖域：因为他忘了，所以他没有被责骂（一个极不可能的情景）。

#ex[
#sublist[
#sub("a.", [
Mary didn’t scold her husband because he forgot their anniversary.
])
#sub("b.", [
Mary didn’t scold her husband, because he forgot their anniversary.
])
]

]

例（#exr("ex:18.44")a）说明用从属 #en[because] 可以质疑因果关系本身。这种问题对并列 #en[because] 不可能；在（#exr("ex:18.44")b）中原因从句通常会被解释为说话人提问的原因（言语行为功能）。

#ex[
#sublist[
#sub("a.", [
Did Mary scold her husband because he forgot their anniversary?
])
#sub("b.", [
Did Mary scold her husband? because he forgot their anniversary.
])
]

]

在疑问句中如同在陈述句中一样，当意图表达言语行为功能时，只可能用并列 #en[because]（#exr("ex:18.45")a、#exr("ex:18.46")a）。从属 #en[because] 会产生古怪读法，其中真实世界因果性被质疑，如（#exr("ex:18.45")b）和（#exr("ex:18.46")b）所示。

#ex[
#sublist[
#sub("a.", [
Did Arnold sell his Jaguar? because I just saw him driving a 1995 minivan.
])
#sub("b.", [
Did Arnold sell his Jaguar because I just saw him driving a 1995 minivan?
])
]

]

#ex[
#sublist[
#sub("a.", [
Are you hungry? because there is some pizza in the fridge.
])
#sub("b.", [
Are you hungry because there is some pizza in the fridge?
])
]

]

例（#exr("ex:18.12")a）说明从属 #en[because] 如何可以嵌入条件句，其中因果关系本身被理解为前件的一部分。然而正如我们的分析所预测的，这只有在真实世界因果读法下才可能。例（#exr("ex:18.47")a）之所以古怪，是因为它似乎涉及从属结构，但语用考虑强烈偏向传信读法。条件构式中的并列 #en[because]，如（#exr("ex:18.12")b、#exr("ex:18.47")b）所示，只能被解释为插入性旁注，而不是前件或后件的一部分。

#ex[
#sublist[
#sub("a.", [
\[\]If Mary scolded her husband because he forgot their anniversary, they will be back on speaking terms in a few days.
])
#sub("b.", [
\[\]If Mary scolded her husband, because he forgot their anniversary, they will be back on speaking terms in a few days.
])
] 

]

#ex[
#sublist[
#sub("a.", [
\[??\]If Arnold sold his Jaguar because I just saw him driving a 1995 minivan, he is  likely to regret it.
])
#sub("b.", [
\[\]If Arnold sold his Jaguar, because I just saw him driving a 1995 minivan, he is  likely to regret it.
])
] 
]

总结起来，我们提出由 #en[because] 引导的状语从句可以出现在两种不同结构配置中：并列或从属。并列 #en[because] 从句必须通过停顿或语调边界与主句分开，但在从属 #en[because] 从句之前（当它们跟在主句后时）不允许这样的边界。并列结构贡献使用条件意义，并与 Sweetser 的 #en[because] 三种功能中的任何一种相容。从属 #en[because] 从句对句子的核心（真值条件）意义有贡献，并总是描述真实世界因果性。

=== 结语 <sec:18.6>
本章区分了两类原因从句：真值条件与使用条件。这两类可以用熟悉的真值条件（核心）内容测试来区分。第一，当真值条件原因从句所在的整个句子被否定或提问时，它可以是被否定或被提问内容的一部分，但使用条件类型不是这样。第二，真值条件原因从句可以嵌入条件构式的前件从句中，但使用条件原因从句不能。#footnote[可质疑性在本章中没有讨论，但这个测试也可以用来确认我们这里所作区分。根据真值条件原因从句表达的因果关系可以恰当地质疑陈述的真，但根据使用条件原因从句表达的因果关系则不行。]

我们说明了使用条件原因从句可以用来表达各种因果关系。其中最突出的三种是（a）真实世界因果性；（b）断言主句内容的传信依据；或（c）实施主句所包含言语行为的原因。另一方面，真值条件原因从句总是表达真实世界因果性。

我们还识别出可以用来表达原因从句的两种不同结构配置：从属与并列。德语中两种结构由不同连词引导：#en[weil] 用于从属原因从句，#en[denn] 用于并列原因从句。英语因果连词 #en[because] 可以出现在任一结构中。语调提供区分两种用法的标准之一：并列 #en[because] 从句通常通过停顿（或“逗号语调”）与主句分开，但丛属 #en[because] 从句之前不允许这种停顿。区分两种结构的其他一些诊断标准（英语和德语中）包括：（i）从属原因从句可以前置，并列原因从句不能。（ii）涉及否定、量词、情态词或命题态度动词的辖域歧义对从属原因从句可能，对并列原因从句不可能。

我们对英语和德语都论证了从属原因从句总是表达真值条件意义，而并列原因从句表达使用条件意义。同样的概括似乎也适用于若干其他欧洲语言。（从属原因从句表达使用条件功能的罕见情况也许应被分析为通过一种强制产生的。）需要更多研究来看这一概括是否在非欧洲语言中同样强地成立。

#readingbox([延伸阅读], [
Sæbø #cite(label("Sæbø1991")) 和（2011：§3.3）对 #en[because] 这类因果连接词的语义学以及与其他类型状语连接词的比较作了良好概述。Lewis #cite(<Lewis1973b>) 和（2000）阐述了他对因果性的反事实分析的两种不同版本。Scheffler #cite(<Scheffler2013>, supplement: [ch. 4]) 详细讨论了德语中两个表示“因为”的连词的句法与语义。
])

#readingbox([讨论练习], [
#para[A: Explain the scopal ambiguity of the following sentences, and state the two readings in logical notation: #linebreak()]

#xenum((
[亚瑟没有娶苏珊是因为她富有。

#readingbox([Model answer], [

#xenum((
[$¬"CAUSE"("RICH"(s), "MARRY"(a,s))$],
[$"CAUSE"("RICH"(s), ¬"MARRY"(a,s))$],
))

])],
[撒切尔夫人不会赢，因为她是个女人。#linebreak()（1979 年说出）],
[游客很少访问德里，因为食物太辣。],
[我怀疑彼得幸福是因为他被解雇了。],
))

#para[B: Show how you could use some of the tests discussed in this chapter to determine whether the #en[because] clauses in the following examples contribute truth-conditional or use-conditional meaning:]

#xenum((
[亚瑟为国务院工作，因为他有一个 #raw("state.gov") 电子邮件地址。],
[油价在上涨，因为欧佩克已同意削减产量。],
))

])

#readingbox([家庭作业], [
在第 #ref(<sec:18.2>, supplement: none) 节中，我们对句子（#exr("ex:18.2")b）的辖域歧义提出如下分析：#en[Arthur didn’t marry Susan because she is rich.]#linebreak()

#xbullets((
[$¬"CAUSE"("RICH"(s), "MARRY"(a,s))$#linebreak()],
[$"CAUSE"("RICH"(s), ¬"MARRY"(a,s))$],
))

为下列每个句子提供类似分析，显示两种可能读法。如果你愿意，可以用散文写出分句而不是使用形式逻辑记号，例如：$¬"CAUSE"("Susan is rich", "Arthur marry Susan")$。

#xenum((
[史蒂夫·乔布斯创办苹果不是因为他热爱技术。#footnote[#link("https://www.fastcompany.com/3001441/do-steve-jobs-did-dont-follow-your-passion")[https://www.fastcompany.com/3001441/do-steve-jobs-did-dont-follow-your-passion]]],
[阿诺德必定卖了他的捷豹，因为我看见他开一辆小型货车。],
[很少有得克萨斯人投罗姆尼的票，因为他是摩门教徒。],
[苏珊相信 A. G. 贝尔富有，因为他发明了电话。],
))

])
