#import "../template.typ": *
#import "../refs.typ": *

== 内涵语境 <sec:15>
=== 引言 <sec:15.1>
在#ref(<sec:12>, supplement: none)中我们讨论了命题态度动词（#en[believe, expect, want] 等）补足语从句中组合性的表面失效。这种表面失效以几种方式可以观察到。第一，可替换原则在这些补足语从句中似乎不成立：把一个名词短语替换为具有相同所指对象的另一个名词短语可以改变整个句子所表达命题的真值。例如，即使假定句子（#exr("ex:15.1")a–b）为真，我们也不能应用可替换原则得出（#exr("ex:15.1")c）也必定为真。

#ex[
#sublist[
#sub("a.", [
Charles Dickens was the author of #en[Oliver Twist].#linebreak()
])
#sub("b.", [
George Cruikshank claimed to be the author of #en[Oliver Twist].#footnote[Actually, George Cruikshank only claimed that “the original ideas and characters … emanated from me.” (#link("http://www.bl.uk/collection-items/george-cruikshanks-claims-of-plagiarism-against-charles-Dickens")[http://www.bl.uk/collection-items/george-cruikshanks-claims-of-plagiarism-against-charles-Dickens])]#linebreak()
])
#sub("c.", [
George Cruikshank claimed to be Charles Dickens.
])
]

]

第二，如#ref(<sec:12>, supplement: none)所示，含有命题态度动词的句子即使其补足语从句含有一个没有所指的名词短语，也可能具有真值。这些补足语从句的第三个特殊属性是其中出现的名词短语可能表现出 #en[de re] 与 #en[de dicto] 歧义。

这三个属性是#sc[不透明]语境的特征，即复合表达的所指不能仅通过查看其组成部分的所指来组合或预测的语境；我们还必须查看涵义。在近期工作中这些语境常被称为#sc[内涵]语境，其原因将在第 #ref(<sec:15.2>, supplement: none) 节解释。

本章讨论几种类型的内涵语境。第 #ref(<sec:15.2>, supplement: none) 节回顾我们早先对命题态度动词的讨论，并解释#sc[内涵]这一术语。第 #ref(<sec:15.3>, supplement: none) 节讨论某些类型的形容词，它们与其修饰名词的组合不能被建模为简单的集合交集。这些形容词常被称为#sc[内涵形容词]。第 #ref(<sec:15.4>, supplement: none) 节简要讨论涉及时态、情态、反事实以及像 #en[want] 和 #en[seek] 这样的“内涵动词”的其他一些内涵语境。第 #ref(<sec:15.5>, supplement: none) 节提供一些语言的例子，其中虚拟语气被用作内涵性的语法标记。第 #ref(<sec:15.6>, supplement: none) 节简要讨论用于定义函数的 lambda 算子，以及它如何可以被用来把内涵表示为函数。

=== 可替换性失效之时 <sec:15.2>
说明可替换定律在命题态度动词补足语从句中表面失效的另一个例子在 #exr("ex:15.26") 中给出：

#ex[
#sublist[
#sub("a.", [
Jones does not believe that James Brooke is the White Rajah of Borneo.#linebreak()
])
#sub("b.", [
Jones does not believe that James Brooke is James Brooke.
])
]

]

詹姆斯·布鲁克是一个英国人，他通过军事成功与外交的结合，使自己成为砂拉越的国王（或 #en[Rajah]），砂拉越包括婆罗洲西北部的大部分。1842 至 1868 年间，短语 #en[James Brooke] 和 #en[the White Rajah of Borneo] 指称同一个体。现在假设句子（#exr("ex:15.26")a）是在 1850 年说出的。（也许琼斯先生是布鲁克在孟加拉军队的老战友之一。）即使（#exr("ex:15.26")a）在说话时为真，在同一时间关于同一个体（琼斯）说出的句子（#exr("ex:15.26")b）几乎肯定为假。

既然句子的所指是其真值，可替换定律预测我们可以把句子中的一个词或短语替换为具有相同所指的另一个词或短语，而不影响整个句子的真值。因此像 #exr("ex:15.26") 这样的例子似乎挑战了组合性原则，至少是它适用于所指的方面。

你们会记得，弗雷格对组合性这种表面失效的解决办法是提出，命题态度动词补足语从句的所指在作为独立小句评价时不是其真值，而是它们所表达的命题。本质上，弗雷格指出 #exr("ex:15.26") 中的说话人不是在声称詹姆斯·布鲁克的身份，而是在声称琼斯当前的信念。整个句子的真值不取决于詹姆斯·布鲁克实际是谁，而只取决于琼斯相信什么命题。

句子的所指是其真值，而它所表达的命题是其涵义。#en[sense] 的一个技术同义词是#sc[内涵]（intension）。弗雷格表明，含有命题态度动词的句子实际上是组合性的，但我们只能根据补足语从句的内涵（涵义）来计算其所指。因此这些句子是#sc[内涵语境]的一个例子，即复合表达的所指取决于其一个或多个组成成分的涵义（内涵）的语境。

#ref(<sec:12>, supplement: none)中讨论的命题态度动词的另一个特殊属性是 #en[de dicto] 与 #en[de re] 歧义的潜在性，如 #exr("ex:15.3") 所示。例如，（#exr("ex:15.3")a）中的说话人可能表达想见说话当下担任首相的个体（#en[de re]），也可能表达想见在指定时间担任该角色的个体（#en[de dicto]）。

#ex[
#sublist[
#sub("a.", [
I hope to meet with #en[the Prime Minister] next year.#linebreak()
])
#sub("b.", [
I think that #en[your husband] is a lucky man.#linebreak()
  (#en[de re]: because I saw him winning at the casino last night.)#linebreak()
  (#en[de dicto]: any man who is married to you would be considered fortunate.)
])
]

]

在 #en[de re] 读法下，名词短语在相关语境中获得其正常所指，指称说话当下担任首相的特定个体（（#exr("ex:15.3")a）），或说话当下与受话人结婚的特定个体（（#exr("ex:15.3")b））。在 #en[de dicto] 读法下，名词短语的所指是对应其涵义的属性：在（#exr("ex:15.3")a）中担任首相的属性，在（#exr("ex:15.3")b）中与受话人结婚的属性。所以在 #en[de dicto] 读法下，整个命题的真值取决于特定组成成分的涵义而不是所指。

下一节我们考察某些对组合性提出类似挑战的形容词。

=== 非相交形容词 <sec:15.3>
我们关于形容词修饰语的典型例子一直是 #en[yellow] 一词。正如我们多次讨论的，短语 #en[yellow] #en[submarine] 以一种非常直接的方式是组合性的：其所指集合将是 $⟦$#en[yellow]$⟧$ 和 $⟦$#en[submarine]$⟧$ 所指集合的交集。这个交集对应于我们论域中所有既黄又是潜艇的东西的集合。

行为像 #en[yellow] 的形容词称为#sc[相交]形容词，因为它们遵守#ref(<sec:13>, supplement: none)中表述的解释规则：$⟦$Adj N$⟧$ = $⟦$Adj$⟧$ ${∩}$ $⟦$N$⟧$。#exr("ex:15.4") 给出了一些涉及其他相交形容词的名词短语例子。

#ex[
#sublist[
#sub("a.", [
Otacilio is a #en[Brazilian] poet.#linebreak()
])
#sub("b.", [
Marilyn was a #en[blonde] actress.#linebreak()
])
#sub("c.", [
Arnold is a #en[carnivorous] biped.
])
]

]

交集的定义保证，如果 #exr("ex:15.4") 中的一个句子为真，那么主语名词短语命名的个体必定既是中心名词所指集合的成员，也是形容词修饰语所指集合的成员。这意味着 #exr("ex:15.5") 中的推理将是有效的。

#ex[

#en[Arnold is a carnivorous biped.]#linebreak()
#en[Arnold is a mammal.#linebreak()
#linebreak()#line(length: 100%, stroke: 0.6pt)#linebreak()
Therefore, Arnold is a carnivorous mammal.]

]

然而还有其他形容词这种推理模式将不成立。例如考虑 #exr("ex:15.6") 中的三段论。一个理性的英语说话人可能相信两个前提而不相信结论，并不构成逻辑不一致。《绿野仙踪》（#en[The Wizard of Oz]）中类似例子在 #exr("ex:15.7") 中给出。这类例子迫使我们得出结论：像 #en[typical] 这样的形容词不是相交的。#footnote[对于 #en[bad] 在奥兹在短语 #en[bad Wizard] 中意图的涵义来说也是如此；但 #en[bad] 是一个棘手的词，其各种涵义大概并不都属于同一语义类型。当然，多义也是 #exr("ex:15.7") 中无效推理问题的一部分。]

#ex[

#en[Bill Clinton is a typical politician.]#linebreak()
#en[Bill Clinton is a Baptist.]#linebreak()#linebreak()#line(length: 100%, stroke: 0.6pt)#linebreak()
??#en[Therefore, Bill Clinton is a typical Baptist.] #h(1fr)  \[#sc[not valid]\]

]

#ex[
#sublist[
#sub("a.", [
Dorothy: #en[Oh – you’re a very bad man!]#linebreak()
Wizard: #en[Oh, no, my dear. I – I’m a very good man. I’m just a #linebreak()
#h(1em) very bad Wizard.]
])
#sub("b.", [
#en[Oz is a bad Wizard.]#linebreak()
#en[Oz is a man.#linebreak()
#linebreak()#line(length: 100%, stroke: 0.6pt)#linebreak()
??Therefore, Oz is a bad man.]  #h(1fr) \[#sc[not valid]\]
])
] 
]

芭芭拉·帕蒂 #cite(<Partee1995>) 提出如下说明：想象一个所有外科医生也都是小提琴手的情境。例如，假设某家医院想举办一场义演音乐会，所有工作人员都根据专业被分配演奏乐器：所有外科医生拉小提琴，麻醉师拉大提琴，护士演奏木管乐器，行政人员演奏铜管乐器等等。在这个论域内，#en[surgeon] 和 #en[violinist] 这两个词具有相同的所指集合；换句话说，$⟦$#en[surgeon]$⟧$ = $⟦$#en[violinist]$⟧$。然而短语 #en[skillful surgeon] 和 #en[skillful violinist] 不一定具有相同的所指集合，如下面推理的失败所示：

#ex[

#en[Francis is a skillful surgeon.]#linebreak()
#en[Francis is a violinist.]#linebreak()
#linebreak()#line(length: 100%, stroke: 0.6pt)#linebreak()
??#en[Therefore, Francis is a skillful violinist.]  #h(1fr) \[#sc[not valid]\]

]

这个例子提供了另一个具有相同所指的两个表达（#en[surgeon] 和 #en[violinist]）在保持真值条件不变时不能相互替换的实例。然而像 #en[typical politician] 和 #en[skillful surgeon] 这样的短语的意义仍然是组合性的，因为如果我们知道每个词的意义，我们就能预测短语的意义。诀窍在于：对于这些形容词，如同命题态度动词一样，我们需要组合涵义而不是所指。

我们已经看到像 #en[typical] 和 #en[skillful] 这样的形容词的意义并不以两个所指集合的简单交集方式与它们所修饰名词的意义组合。换句话说，解释规则 $⟦$Adj N$⟧$ = $⟦$Adj$⟧$ ${∩}$ $⟦$N$⟧$ 对这些形容词不成立。然而对短语所指的如下约束确实成立：$⟦$Adj N$⟧$ ${⊆}$ $⟦$N$⟧$。换句话说，短语的所指集合将是中心名词所指集合的子集。这意味着任何典型政治家必定是政治家；任何熟练外科医生必定是外科医生。满足这一约束的形容词称为#sc[次相交]形容词。#footnote[当然，所有相交形容词也都是次相交的；但由于“相交”这一术语作出更强的主张，说某个形容词是次相交的会通过数量准则触发它不是相交的隐涵。]

次相交形容词是第 #ref(<sec:15.2>, supplement: none) 节所定义意义上的内涵形容词：它们与所修饰名词的涵义而不是所指组合。下面的 #en[skillful] 非形式定义暗示了表示这一点的一种方式：

#ex[

#en[skillful] combines with a common noun (N) to form a phrase which denotes a set of individuals. Any given individual within the universe of discourse will belong to the set of all “skillful Ns” just in case that individual belongs to the set of all Ns and is extremely good at the activity named by N.#linebreak()
\[#sc[selectional restriction]: #en[skillful] combines with nouns that denote the actor of a volitional activity.\]

]

某些类型的形容词结果既不是相交的也不是次相交的。#exr("ex:15.10") 给出了一些例子。

#ex[
#sublist[
#sub("a.", [
#en[former] Member of Parliament#linebreak()
])
#sub("b.", [
#en[alleged] terrorist
])
] 
]

形容词 #en[former] 不是次相交的，因为一位前国会议员不再是国会议员；因此任何可以被称作“前国会议员”的人都不会属于 #en[Member of Parliament] 的所指集合。这也证明 #en[former] 不是相交的。此外，并不清楚形容词 #en[former] 是否具有所指集合；我们如何识别所有“前”事物的集合？同样，一个所谓的恐怖分子可能实际上也是也可能不是恐怖分子；我们不能确定这样的人是否属于 #en[terrorist] 的所指集合。这意味着 #en[alleged] 不是次相交的。而且这个形容词本身似乎又一次没有所指集合；它必须成为所有“所谓”事物的集合，不管那是什么意思。所以 #en[alleged] 也不可能是相交的。

我们如何计算像 #exr("ex:15.10") 中那些短语的所指？虽然它们不能被定义为简单交集，这些短语仍然是组合性的；知道每个词的意义使我们能够预测短语的意义。诀窍在于，对于这些形容词，如同命题态度动词一样，我们需要组合涵义而不是所指。换句话说，这些形容词是内涵的：它们与所修饰名词的涵义组合。#exr("ex:15.11") 给出了 #en[former] 和 #en[alleged] 的非形式定义：

#ex[
#sublist[
#sub("a.", [
#en[former] combines with a common noun (N) to form a phrase which denotes a set of individuals. Any given individual within the universe of discourse will belong to the set of all “former Ns” just in case that individual has belonged to the set of all Ns at some time in the past, but no longer does.
])
#sub("b.", [
#en[alleged] combines with a common noun (N) to form a phrase which denotes a set of individuals. Any given individual (x) within the universe of discourse will belong to the set of all “alleged Ns” just in case there is some other individual who claims that x belongs to the set of all Ns.
])
] 
]

形容词 #en[former] 具有一个有趣的属性：“前 N”不能是所指集合 $⟦$N$⟧$ 的成员。换句话说，含有 #en[former] 一词的短语的所指集合受到如下约束：$⟦"Adj N"⟧ ∩ ⟦"N"⟧ = ∅$。满足这一约束的形容词称为#sc[剥夺]形容词。其他剥夺形容词包括：#en[counterfeit, spurious, imaginary, fictitious, fake, would-be, wannabe, past, fabricated]（在某个涵义上）。一些前缀具有类似语义，例如 #en[ex-, pseudo-, non-]。

正如我们已经看到的，形容词 #en[alleged] 不是次相交的；但它也不是剥夺的，因为所谓恐怖分子可能属于也可能不属于 #en[terrorist] 的所指集合。我们可以把这类形容词称为#sc[非次相交]形容词。其他非次相交形容词包括：#en[potential, possible, arguable, likely, predicted, putative, questionable]。

乍看之下，许多常见形容词如 #en[big]、#en[old] 等似乎也是内涵的。Partee #cite(<Partee1995>) 讨论了 #exr("ex:15.12") 中的无效推理，它似乎表明像 #en[tall] 这样的形容词是非相交的。关键点在于，对一个 14 岁男孩来说被认为是高的身高，对一个在篮球队打球的成年人来说大概不会被认为是高的。这种“高”标准的可变性可能导致我们得出结论：#en[tall] 并不单独定义一个所指集合，而是与它所修饰中心名词的涵义组合，方式与 #en[typical] 和 #en[skillful] 大致相同。

#ex[

#en[Win is a tall 14-year-old.]#linebreak()
#en[Win is a basketball player.#linebreak()
#linebreak()#line(length: 100%, stroke: 0.6pt)#linebreak()
??Therefore, Win is a tall basketball player.] #h(1fr)   \[#sc[not valid]\]

]

然而 Siegel #cite(<Siegel1976>) 论证说像 #en[tall]、#en[old] 等词实际上是相交的；但它们也依赖语境并且是模糊的。它们所指集合的边界由语境决定，包括（但不限于）它们所修饰的特定中心名词。一旦边界被确定，形容词的所指集合就可以被识别，名词短语的所指集合可以通过简单交集定义。

支持这一分析的一个证据是：各种语境因素都可能有助于确定边界，而不仅仅是中心名词的意义。Partee 指出，适用于（#exr("ex:15.13")a）的“高”标准大概比适用于（#exr("ex:15.13")b）的标准矮得多，尽管两个例子中修饰的是同一个中心名词。

#ex[
#sublist[
#sub("a.", [
My two-year-old son built a really tall snowman yesterday.#linebreak()
])
#sub("b.", [
The fraternity brothers built a really tall snowman last weekend.
])
]

]

她补充说（1995: 331）：

#quotebox[
Siegel #cite(<Siegel1976>) 指出了真正非相交的次相交形容词（如 #en[skillful]）与相交但模糊且依赖语境的形容词（如 #en[tall]）之间差异的进一步证据：前者与 #en[as] 短语共现，如 #en[skillful as a surgeon]，而后者用 #en[for] 短语表示比较类：#en[tall for an East coast mountain]。
]

Bolinger #cite(<Bolinger1967>) 指出有些形容词在相交涵义与（非相交的）次相交涵义之间有歧义；例子在（#exr("ex:15.14")–#exr("ex:15.16")）中给出。#footnote[例子改编自 Morzycki #cite(<Morzycki2013>, supplement: [ch. 2])。上面提到的形容词 #en[bad] 大概也以这种方式有歧义。] （b）句可以具有非矛盾解释这一事实表明这是真正的词汇歧义；对比 \##en[Arnold is a carnivorous biped, but he is not carnivorous]。

#ex[
#sublist[
#sub("a.", [
#en[Marya is a beautiful dancer].  #h(1fr)  (#cite(<Siegel1976>))#linebreak()
intersective: Marya is beautiful and a dancer.#linebreak()
subsective: Marya dances beautifully.
])
#sub("b.", [
#en[Marya is not beautiful, but she is a beautiful dancer].
])
] 
]

#ex[
#sublist[
#sub("a.", [
#en[Floyd is an old friend]. #linebreak()
intersective: Floyd is old and a friend.#linebreak()
subsective: Floyd has been a friend for a long time.
])
#sub("b.", [
#en[Floyd is an old friend, but he is not old].
])
] 
]

#ex[
#sublist[
#sub("a.", [
#en[He is a poor liar].  #h(1fr) (cf.#cite(<Bolinger1967>))#linebreak()
intersective: Floyd is poor and a liar.#linebreak()
subsective: Floyd is not skillful in telling lies.
])
#sub("b.", [
#en[He is a poor liar, but he is not poor].
])
] 
]

到目前为止我们只考虑了出现在名词短语内作修饰语的形容词；但许多形容词也可以充当小句谓语，如 #exr("ex:15.17") 所示。为了以这种方式用作谓语，形容词必须具有所指集合。由于所有相交形容词都必须具有所指集合，它们一般（除少数特异例外）可以用作谓语，如 #exr("ex:15.18") 所示。

#ex[

John is happy/sick/rich/Australian.

]

#ex[
#sublist[
#sub("a.", [
Otacilio is a Brazilian poet; therefore he is Brazilian.#linebreak()
])
#sub("b.", [
Marilyn was a blonde actress; therefore she was blonde.#linebreak()
])
#sub("c.", [
Arnold is a carnivorous biped; therefore he is carnivorous.
])
]

]

当一个在相交涵义与次相交涵义之间有歧义的形容词用作小句谓语时，一般说来只有相交涵义可能。例如，#exr("ex:15.19") 中每个句子的第二个分句就是如此。然而这些句子的第一个分句都含有一个短语（#en[beautiful dancer]、#en[old friend]、#en[poor liar]），其中形容词的次相交涵义更突出。因为涉及两个不同涵义，在（#exr("ex:15.19")a–b）中使用 #en[therefore] 似乎不恰当，而（#exr("ex:15.19")c）最自然地解释为一个双关语，对世道作出有点愤世嫉俗的评论。

#ex[
#sublist[
#sub("a.", [
\[\#\]Marya is a beautiful dancer; therefore she is beautiful.#linebreak()
])
#sub("b.", [
\[\#\]Floyd is an old friend; therefore he is old.#linebreak()
])
#sub("c.", [
\[\]He is a poor liar; therefore he is poor.
])
]

]

我们已经指出形容词 #en[former] 和 #en[alleged] 似乎没有所指集合。正如所预测的，这些形容词不能用作谓语，许多其他非次相交形容词也是如此（#exr("ex:15.20")a）。然而给定正确语境，一些非次相交形容词可以用作谓语（#exr("ex:15.20")b、c）。在这种情况下，看来必须使用来自语境的信息来构造相关所指集合。此外，像（#exr("ex:15.20")c）这样的情况可能需要一种强制来创造 #en[money] 一词的新涵义，指看起来像钱的东西。正如 Partee 指出的，类似问题也出现在像 #en[stone lion] 和 #en[chocolate bunny] 这样的短语上。

#ex[
#sublist[
#sub("a.", [
\[\*\]That terrorist is former/alleged/potential/…#linebreak()
])
#sub("b.", [
\[\]His illness is imaginary.#linebreak()
])
#sub("c.", [
\[\]This money is counterfeit.#linebreak()
])
]

]

从这个形容词语义学简要介绍中得出的主要结论是：组合性不能总是仅通过查看所指来证明。我们讨论过的所有形容词在语义贡献上结果都是组合性的；但我们已经看到几类形容词的语义贡献不能用简单集合交集来定义。这些形容词称为#sc[内涵]形容词，因为它们的意义必须与所修饰中心名词的涵义（内涵）组合。

=== 其他内涵语境 <sec:15.4>
除了命题态度动词和非相交形容词之外，一些其他语言特征也已知会创造内涵语境。这些包括时态、情态和反事实。我们将在后面章节更详细地讨论这些主题；这里只聚焦于组合性问题。

我们把内涵语境定义为不能仅从其组成部分的所指确定表达所指的语境。Portner #cite(<Portner2005>, supplement: [132]) 提出了思考内涵语境与外延语境区分的另一种方式。外延构式是其所指只依赖“局部”信息，即关于所讨论的特定世界或情境的信息的构式。内涵构式是非外延的构式。我们可以通过把情态词（可能性与必然性标记，它们是内涵的）与非内涵算子否定作比较来感受这意味着什么。

情态词在某些方面类似于否定：两者都与单个命题结合创造一个 新命题。关键区别在于：为了确定被否定命题的真值，我们只需要知道原命题的真值。例如，#exr("ex:15.21") 中的两个句子，如果在 2006 年说出，都会为假。因此我们可以确信，#exr("ex:15.22") 中的两个否定句如果在 2006 年说出，都会为真。

#ex[
#sublist[
#sub("a.", [
Barack Obama is the first black President of the United States. #h(1fr)  \[F\]#linebreak()
])
#sub("b.", [
Nelson Mandela is the first black President of the United States.  #h(1fr) \[F\]
])
]

]

#ex[
#sublist[
#sub("a.", [
Barack Obama is not the first black President of the United States. #h(1fr) \[T\]#linebreak()
])
#sub("b.", [
Nelson Mandela is not the first black President of the United States. #linebreak()  #h(1fr) \[T\]
])
]

]

用 Portner 的话说，评价 #exr("ex:15.22") 中的否定句只需要“局部”信息。如果我们对 #exr("ex:15.21") 中所描述事态了解足够多以在说话时（2006 年）把它们评价为假，同样的知识就会使我们在说话时把 #exr("ex:15.22") 中的否定句评价为真。

但对于像 #en[might]、#en[could]、#en[must] 等情态算子，局部信息（关于 2006 年世界状态的信息）不够。为了评价可能性情态陈述，我们需要知道世界在其他时间和情况下可能是什么样。即使 #exr("ex:15.21") 中的两个句子在 2006 年都具有相同真值，在 #exr("ex:15.23") 中加入情态词会创造出在当时具有不同真值的句子。#footnote[纳尔逊·曼德拉没有资格成为美国总统，因为他不是在美国出生的。] 因此与否定不同，知道原命题的真值不能使我们预测加入情态算子后该命题的真值。（我们将在#ref(<sec:16>, supplement: none)中较详细地讨论情态词的意义。）

#ex[
#sublist[
#sub("a.", [
Barack Obama could be the first black President of the United States.  #linebreak() #h(1fr)  \[T\]#linebreak()
])
#sub("b.", [
Nelson Mandela could be the first black President of the United States.  #h(1fr) \[F\]
])
]

]

时态是另一个与单个命题结合创造新命题的算子。与情态一样，知道原命题的真值并不能使我们确定带时态命题的真值。（#exr("ex:15.24")a–b）中两个现在时句子在 2014 年说出都为假；但（#exr("ex:15.24")c–d）中相应的过去时句子具有不同真值。

#ex[
#sublist[
#sub("a.", [
Hillary Clinton is the Secretary of State. #h(1fr)  \[F\]#linebreak()
])
#sub("b.", [
Lady Gaga is the Secretary of State. #h(1fr)  \[F\]#linebreak()
])
#sub("c.", [
Hillary Clinton was/has been the Secretary of State. #h(1fr)  \[T\]#linebreak()
])
#sub("d.", [
Lady Gaga was/has been the Secretary of State. #h(1fr)  \[F\]
])
]

]

同样，知道（#exr("ex:15.25")a）中的现在时句子为真并不能使我们确定相应将来时句子（#exr("ex:15.25")b）的真值。

#ex[
#sublist[
#sub("a.", [
Henry is Anne’s husband. #h(1fr) \[assume T\]#linebreak()
])
#sub("b.", [
In five years, Henry will (still) be Anne’s husband.  #h(1fr) \[?\]
])
]

]

正如我们已经看到的，内涵语境的标准诊断之一是可替换性失效：在内涵语境中，把一个表达替换为具有相同所指的另一个表达可能影响整个句子的真值。#exr("ex:15.27") 中的例子说明反事实陈述中可替换性失效。句子（#exr("ex:15.27")a）是理性的人可能相信的东西；至少它是一个可以辩论的声称。句子（#exr("ex:15.27")b）是通过把一个名词短语（#en[the first black President of the United States]）替换为另一个具有相同所指的名词短语（#en[Barack Obama]）而从（#exr("ex:15.27")a）派生的。显然句子（#exr("ex:15.27")b）不是理性的人可能相信的东西。

#ex[
#sublist[
#sub("a.", [
Martin Luther King might have become the first black President of the United States.#linebreak()
])
#sub("b.", [
Martin Luther King might have become Barack Obama.
])
]

]

#exr("ex:15.28") 中的例子也说明反事实中可替换性失效；但这次我们不是把一个名词短语替换为另一个，而是把一个分句替换为另一个。两个后件分句基于在我们世界中具有相同真值的命题：如果作为独立断言表达，两者都为假。但把一个分句替换为另一个改变了整个句子的真值：（#exr("ex:15.28")a）显然为真，而（#exr("ex:15.28")b）几乎肯定为假。

#ex[
#sublist[
#sub("a.", [
If Beethoven had died in childhood, we would never have heard his magnificent symphonies.#linebreak()
])
#sub("b.", [
If Beethoven had died in childhood, Columbus would never have discovered America.
])
]

]

另一类创造内涵语境的动词是所谓的#sc[内涵动词]。这类动词的原型例子是寻找和欲望动词。这些动词在其直接宾语中容许 #en[de dicto] 与 #en[de re] 歧义，如 #exr("ex:15.29") 所示。句子（#exr("ex:15.29")a）可以意味着说话人在寻找一只特定的狗（#en[de re]），也许因为它丢了或跑掉了；也可以意味着说话人想获得一只符合该描写的狗，但心中没有特定的狗（#en[de dicto]）。句子（#exr("ex:15.29")b）可以意味着约翰恰好对与受话人同类型的工作感兴趣（#en[de re]）；或者意味着约翰想做受话人正在做的任何事（#en[de dicto]）。

#ex[
#sublist[
#sub("a.", [
I’m looking for #en[a black cocker spaniel].#linebreak()
])
#sub("b.", [
John wants #en[the same job as you].
])
]

]

这类动词的直接宾语是指称上不透明的，意思是替换共指名词短语可能影响句子的真值。假设洛伊丝·莱恩在寻找超人，并且她不知道克拉克·肯特真的是超人。在这些情况下，句子（#exr("ex:15.30")a）为真，但（#exr("ex:15.30")b）（可以说）为假。#footnote[这个例子来自 Forbes（2013）。Forbes 指出并非所有语义学家都同意对（#exr("ex:15.30")b）的这一判断。]

#ex[
#sublist[
#sub("a.", [
Lois Lane is looking for #en[Superman].#linebreak()
])
#sub("b.", [
Lois Lane is looking for #en[Clark Kent].
])
]

]

此外，如果内涵动词的直接宾语在特定情境中没有指称对象，仍然可能给句子赋予真值。#exr("ex:15.31") 中的两个句子都可能为真，即使每种情况下直接宾语的所指集合都是空的。所有这些属性都是内涵语境的特征。

#ex[
#sublist[
#sub("a.", [
Arthur is looking for #en[the fountain of youth].#linebreak()
])
#sub("b.", [
John wants #en[a unicorn] for Christmas.
])
]

]

=== 虚拟语气作为内涵性的标记 <sec:15.5>
在一些语言中，内涵语境可能需要特殊的语法标记。许多欧洲语言（以及其他语言）为此使用虚拟语气。让我们从一开始就指出，虚拟语气的分布是一个非常复杂的主题，即使关系密切的方言之间在这方面也可能存在重大差异。#footnote[例如参见 Marques #cite(<Marques2004>)。] 任何特定语言中虚拟语气的所有用法都仅基于内涵性来解释是不太可能的。但清楚的是，内涵性是决定虚拟语气使用的因素之一。

考虑 #exr("ex:15.32") 中的西班牙语句子，Partee #cite(<Partee2008>) 讨论了它们。#footnote[这一对比也被 Quine #cite(<Quine1956>) 和其他许多后续作者讨论过。] Partee 指出两个句子都不像英语翻译那样有歧义。直陈语气的关 系从句（（#exr("ex:15.32")a））只能指称一个特定个体，而虚拟语气的关 系从句（（#exr("ex:15.32")b））只能具有非特定解释。

#ex[
#sublist[
#sub("a.", [
#table(columns: 8, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [María], [busca], [a], [un], [profesor], [que], [enseñ-a], [griego.], [Maria], [looks.for], [to], [a], [professor], [who], [teaches-#sc[ind]], [Greek])#linebreak() ‘Maria is looking for a professor who teaches Greek.’  #h(1fr)   \[#en[de re]\] #linebreak()
])
#sub("b.", [
#table(columns: 8, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [María], [busca], [(a)], [un], [profesor], [que], [enseñ-e], [griego.], [Maria], [looks.for], [to], [a], [professor], [who], [teaches-#sc[sbjv]], [Greek])#linebreak() ‘Maria is looking for a professor who teaches Greek.’  #h(1fr)   \[#en[de dicto]\]
])
] 
]

现代希腊语的关系从句中也发现类似模式。现代希腊语中虚拟语气的标记是小品词 #en[na]。Giannakidou #cite(<Giannakidou2011>) 说（#exr("ex:15.33")a）中的直陈关系从句只能指称特定个体，而（#exr("ex:15.33")b）中的虚拟关系从句只能具有非特定解释。

#ex[
#sublist[
#sub("a.", [
#table(columns: 9, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Theloume], [na], [proslavoume], [mia], [gramatea], [\[pu], [gnorizi], [kala], [japonezika.\]], [want.#sc[1pl]], [#sc[sbjv]], [hire.#sc[1pl]], [a], [secretary], [#sc[rel]], [know.#sc[3sg]], [good], [Japanese])#linebreak() ‘We want to hire a secretary that has good knowledge of Japanese.’ (Her name is Jane Smith.) #h(1fr)  \[#en[de re]\] #linebreak()
])
#sub("b.", [
#table(columns: 10, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Theloume], [na], [proslavoume], [mia], [gramatea], [\[pu], [na], [gnorizi], [kala], [japonezika.\]], [want.#sc[1pl]], [#sc[sbjv]], [hire.#sc[1pl]], [a], [secretary], [#sc[rel]], [#sc[sbjv]], [know.#sc[3sg]], [good], [Japanese])#linebreak() ‘We want to hire a secretary that has good knowledge of Japanese.’ (But it is hard to find one, and we are not sure if we will be successful.) #h(1fr)  \[#en[de dicto]\]#linebreak()
])
] 
]

Giannakidou 指出，由于这一限制，有定名词短语不能包含虚拟关系从句（#exr("ex:15.34")）。此外，具有将来时间指称的创造动词的宾语不能包含直陈关系从句，因为它指称说话时不存在的东西（#exr("ex:15.35")）。

#ex[
 
#table(columns: 12, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [I], [Roxani], [theli], [na], [pandrefti], [\{enan/\*ton\}], [andra], [\[pu], [na], [exi], [pola], [lefta\].], [the], [R.], [want.#sc[3sg]], [#sc[sbjv]], [marry.#sc[3sg]], [\{a/\*the\}], [man], [#sc[rel]], [#sc[sbjv]], [have], [much], [money])#linebreak() ‘Roxanne wants to marry a/\*the man who has a lot of money.’#linebreak()

]

#ex[

#table(columns: 13, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Prepi], [na], [grapso], [mia], [ergasia], [\[pu], [\*(na)], [], [ine], [pano], [apo], [15], [selidhes.\]], [must.#sc[3sg]], [#sc[sbjv]], [write.#sc[1sg]], [an], [essay], [#sc[rel]], [#sc[sbjv]], [is], [more], [than], [15], [pages], [])#linebreak() ‘I have to write an essay longer than 15 pages.’#linebreak()

]

这一记号表示虚拟标记是强制性的；也就是说，没有虚拟标记句子就不合语法。

从这些和其他例子中出现的模式是：当含有关系从句的名词短语指称一种属性而不是特定个体时，使用虚拟语气。

=== 通过 lambda 抽象定义函数 <sec:15.6>
在第 #ref(<sec:13>, supplement: none)–#ref(<sec:14>, supplement: none) 章对组合性的简要讨论中，我们主要聚焦于所指，并用集合成员资格表达句子的真值条件。因此，例如像 #en[yellow] 或 #en[snore] 这样的谓词在特定语境或论域中的所指，是该语境中黄色或打鼾的个体的集合。句子 #en[Henry snores] 在任何名为亨利的个体属于 #en[snore] 所指集合的模型中为真。

我们在#ref(<sec:13>, supplement: none)中指出，集合的成员资格总可以表达为一个函数，即其特征函数。因此，可以用函数而不是集合成员资格来重述句子的真值条件，并说明这些真值条件如何以组合方式推导出来。两种方法（集合与函数）本质上等价，但对许多构式来说，函数表示提供了一种更简单、更一般、更方便的方式来陈述解释规则。

我们不会在本书中详细探讨这种方法，但读者了解一种在形式语义学中广泛使用的定义函数的记号是有用的。在我们中学学到的标准函数—论元格式中，函数一般有名称。例如，（#exr("ex:15.36")）中定义的两个函数名为“$f_1$”和“$f_2$”。在这类定义中，函数取一个约束变项（x）作论元，并把值表达为含有该约束变项的公式。当函数应用于实际论元时，我们通过在该公式中把论元代入约束变项来计算值。例如 $f_1 (13) = 13 - 4 = 9$。

#ex[

Named functions:#linebreak()

#table(columns: 2, align: center + horizon, inset: (x: 5pt, y: 3.2pt), stroke: none, [$f_1(x) = x - 4$], [$f_1(13) = 9$], [$f_2(x) = 3x^2 + 1 $], [$f_2(3) = 28$])

]

使用希腊字母 lambda（λ）定义函数的另一种方式在 #exr("ex:15.45") 中说明。这两个函数与 $f_1$ 和 $f_2$ 相同，但以不同格式书写。同样，当函数应用于论元时，我们通过把论元代入由 λ 引入的约束变项来计算值。然而在这种格式中函数没有名称。用 λ 定义的函数有时被描述为“匿名函数”。

#ex[

Anonymous functions:#linebreak()

#table(columns: 2, align: center + horizon, inset: (x: 5pt, y: 3.2pt), stroke: none, [\[$"λ"x. x - 4$\]], [$["λ"x. x - 4](13) = 9$], [\[$"λ"x. 3x^2 + 1$\]], [$["λ"x. 3x^{2} + 1](3) = 28$])

]

我们还可以把 lambda（λ）看作一种算子，它通过用适当的约束变项替换命题中的某个元素，把命题变成谓词。例如，从命题 #en[Caesar loves Brutus] 我们可以通过把宾语名词短语替换为变项 $y$ 派生出“\[$"λ"y.$ Caesar loves $y$\]”。这个公式表示一个对应于被凯撒所爱这一属性的谓词。或者，我们可以通过把主语名词短语替换为变项 $x$ 派生出“\[$"λ"x.$ $x$ loves Brutus\]”。这个公式表示一个对应于爱布鲁图斯这一属性的谓词。

这个过程称为#sc[lambda 抽象]。同样，当我们把这些派生谓词应用于论元时，如（#exr("ex:15.37")）所示，结果通过用论元替换约束变项来计算。（第一个例子中的论元是 #en[b]，代表布鲁图斯；第二个例子中的论元是 #en[c]，代表凯撒；第三个例子中的论元是 #en[a]，代表马克·安东尼。）

#ex[

#table(
  columns: 3,
  align: (left + horizon, left + horizon, left + horizon),
  inset: (x: 6pt, y: 3pt),
  stroke: none,
  [(a)], [$["λ"y. "LOVE"(c,y)](b) = "LOVE"(c,b)$], [‘Caesar loves Brutus’],
  [(b)], [$["λ"x. "LOVE"(x,b)](c) = "LOVE"(c,b)$], [‘Caesar loves Brutus’],
  [(c)], [$["λ"x. "LOVE"(x,c) ∧ "HATE"(x,b)](a) = "LOVE"(a,c) ∧ "HATE"(a,b)$], [‘Antony loves Caesar and hates Brutus’],
)
]

通过 lambda 抽象派生的谓词可以被解释为相应所指集合的特征函数，如#ref(<sec:13>, supplement: none)所述：

#ex[
 
#table(
  columns: 3,
  align: (left + horizon, center + horizon, left + horizon),
  inset: (x: 6pt, y: 2.5pt),
  stroke: none,
  [(n)], [$["λ"y. "LOVE"(c,y)](n)$], [1 iff Caesar loves $n$],
  [], [], [0 otherwise],
  [], [$["λ"x. "LOVE"(x,b)](n)$], [1 iff $n$ loves Brutus],
  [], [], [0 otherwise],
  [], [$["λ"x. "LOVE"(x,c) ∧ "HATE"(x,b)](n)$], [1 iff $n$ loves Caesar and hates Brutus],
  [], [], [0 otherwise],
)
]

这意味着像 #en[snore] 这样的不及物谓词的语义值可以表示为一个取单个论元的函数：$ "λ" x. "SNORE"(x) $。句子 #en[Henry snores] 的语义值可以通过把这个函数应用于主语名词短语的语义值来派生，如 #exr("ex:15.39") 所示：

#ex[

#table(
  columns: 2,
  align: (left + horizon, left + horizon),
  inset: (x: 6pt, y: 2.5pt),
  stroke: none,
  [(h)], [$["λ"x. "SNORE"(x)](h) = "SNORE"(h)$],
  [], [$= 1$ iff Henry snores],
  [], [$0$ otherwise],
)
]

像 #en[love] 这样的及物谓词的语义值可以表示为一个取两个论元的函数：$ "λ" y. "λ" x. "LOVE"(x, y) $。在计算像 #en[Caesar loves Brutus] 这样的句子的真值条件时，动词命名的函数首先应用于宾语名词短语的语义值，如（#exr("ex:15.40")a）所示，以派生动词短语的语义值。然后动词短语命名的函数应用于主语名词短语的语义值，如（#exr("ex:15.40")b）所示，以派生整个句子的语义值。

#ex[
#sublist[
#sub("a.", [
\[$"λ"y$. \[$"λ"x$. $"LOVE"(x,y)]](b) = ["λ"x$. $"LOVE"(x,b)]$#linebreak()
#h(1fr)  ‘is someone who loves Brutus’
])
#sub("b.", [
\[$"λ"x$. $"LOVE"(x,b)](c) =  "LOVE"(c,b)$ #h(1fr) ‘Caesar loves Brutus’
])
] 
]

在形式语义学中，内涵（涵义）常被定义为从可能世界到所指的函数。（大致说来，“可能世界”是宇宙在不改变所研究语言结构的情况下可以设想存在的任何方式。）这一分析背后的直觉是，正如#ref(<sec:2>, supplement: none)所讨论的，正是知道像 #en[yellow] 或 #en[speak] 这样的词的涵义，才使我们能够识别任何特定语境中所有黄色或说话的东西的集合。所以我们可以把这些词的内涵看作从每个可能世界到该表达在该世界中之所指的映射或函数。

使用 lambda 抽象算子，我们可以把 #en[speak] 的内涵表示为：“\[$"λ"w.$ \[$"λ"x.$ $"SPEAK"(x)$ in $w$\]\]”。同样，#en[yellow] 的内涵可以表示为：“\[$"λ"w.$ \[$"λ"x.$ $"YELLOW"(x)$ in $w$\]\]”。这些公式中的 #en[w] 是可能世界域上的变项。这些函数取一个可能世界作论元，并返回该世界中所有黄色（或说话）的东西的集合作为值。

=== 结语 <sec:15.7>
在第 #ref(<sec:13>, supplement: none) 章和第 #ref(<sec:14>, supplement: none) 章中，我们演练了一些简单例子，说明在特定时间和情境中说出句子的真值如何根据句子组成成分在同一时间和情境中的所指来计算。本章讨论了各种使这种计算更复杂的语言特征。对于许多这类不透明（或内涵）语境，我们只有知道某组成成分在某个其他情境中的所指是什么，才能计算句子在给定情境中的真值。#footnote[参见 Chierchia & McConnell-Ginet #cite(<ChierchiaMcConnell-Ginet1990>, supplement: [204–208])。] 例如，过去或将来时态中的陈述，如例（#exr("ex:15.24")–#exr("ex:15.25")），需要关于说话时间以外某个时间之所指的知识。可能性陈述（#exr("ex:15.23")）和反事实（#exr("ex:15.27")–#exr("ex:15.28")）需要关于世界可能是什么样子的判断，即其他可能情境或“可能世界”。一些非相交形容词，如 #en[former] 和 #en[potential]，具有类似效果。

正如我们在#ref(<sec:2>, supplement: none)中指出的，正是知道表达的涵义才使说话人能够识别该表达在各种情境中的所指。本章讨论的所有现象的共同点是：某个复合表达的所指（例如句子的真值）不能仅从其组成部分的所指以组合方式确定；我们还必须参照涵义。

#readingbox([延伸阅读], [
Kearns #cite(<Kearns2011>, supplement: [ch. 7]) 对指称不透明性作了很好的概述，Zimmermann & Sternefeld #cite(<ZimmermannSternefeld2013>, supplement: [ch. 8]) 对把内涵分析为可能世界上的函数作了很好的介绍。van Benthem #cite(<vanBenthem1988>) 和 Gamut #cite(<Gamut1991b>) 对内涵逻辑及其应用作了更详细的讨论。Partee #cite(<Partee1995>) 结合组合性讨论了非相交形容词（以及其他问题）。关于 lambda 抽象的入门，参见 Kearns #cite(<Kearns2011>, supplement: [62–75]) 和 Heim & Kratzer #cite(<HeimKratzer1998>, supplement: [34ff.])。
])
