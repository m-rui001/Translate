#import "../template.typ": *
#import "../refs.typ": *

== 指称、所指与表达 <sec:2>
=== 谈论世界 <sec:2.1>
本章和下一章将思考说话人如何使用语言来谈论世界。指称某个特定个体——例如使用 #en[Abraham Lincoln] 或 #en[my father] 这样的表达——是我们谈论世界的一种重要方式。另一种重要方式是描述世界中的情境，即声称某种事态存在。如果我们的描述与实际世界状况相符，这些声称就被判定为真，否则为假。例如，如果我在一个没有下雨的时间和地点说 #en[It is raining]，我就是在作出一个假陈述。

下一章将聚焦于真，而本章主要关注与指称有关的问题。我们在第 #ref(<sec:2.2>, supplement: none) 节先非常简要地描述研究语言意义的两种方式。其中一种主要考察说话人的词语与他试图表达的思想或概念之间的关系。另一种方法主要考察说话人的词语与他试图描述的世界情境之间的关系。本书大部分内容将采用第二种方法。

在第 #ref(<sec:2.3>, supplement: none) 节中，我们将思考“指称”世界中的事物意味着什么，并讨论说话人可以用于指称事物的各种表达式。在第 #ref(<sec:2.4>, supplement: none) 节中，我们将看到，仅仅考察指称并不能说明意义，甚至不能说明指称本身。为了预览这一讨论，我们可以从这样一个观察开始：人们以两种不同的方式谈论词的“意义”，如 #exr("ex:2.1") 所示。在（#exr("ex:2.1")a）中，#en[meant] 一词用于指明某短语在特定场合被使用时的指称；而在（#exr("ex:2.1")b–c）中，#en[means] 一词用于指明我们可能会在词典中查寻的那类意义。

#ex[
#sublist[
#sub("a.", [
When Jones said that he was meeting “a close friend” for dinner, he meant his lawyer.#linebreak()
])
#sub("b.", [
#en[Salamat] means ‘thank you’ in Tagalog.#linebreak()
])
#sub("c.", [
#en[Usufruct] means ‘the right of one individual to use and enjoy the property of another.’#footnote[#link("http://legal-dictionary.thefreedictionary.com/usufruct")[http://legal-dictionary.thefreedictionary.com/usufruct]]
])
]

]

我们将引入#sc[涵义]这一术语，指称（#exr("ex:2.1")b–c）所说明的那类意义，即我们可能在词典中查寻的意义。涵义与所指之间的一个关键区别在于：所指取决于当前所讨论的情境或论域，而涵义则在不同情境中保持稳定。

在第 #ref(<sec:2.5>, supplement: none) 节中，我们讨论各种类型的#sc[歧义]，即一个词、短语或句子可以具有不止一种涵义的方式。歧义的存在是所有人类语言的一个重要事实，而说明歧义是语义分析的一个重要目标。

在第 #ref(<sec:2.6>, supplement: none) 节中，我们讨论一类似乎既不涉及对世界的指称、也不涉及对世界的客观声称的意义。#sc[表达意义]（例如 #en[ouch] 和 #en[oops] 这类词的意义）反映说话人在说话时的情感或态度。我们将列举表达意义区别于“正常”的#sc[描述意义]的若干方面。

=== 指称语义学与认知语义学 <sec:2.2>
让我们先讨论说话人的词语、世界中的情境以及与这些词相关联的思想或概念之间的关系。这些关系如图 #fr("ex:2.2") 所示，它是一张有时被称为“符号三角”的图的一个版本。

#figbox([
  // 符号三角：语言、心智与世界之间的三元关系
  #cetz.canvas(length: 1cm, {
    import cetz.draw: *
    let p-mind = (0, 2.45)
    let p-lang = (-1.85, 0)
    let p-world = (1.85, 0)
    line(p-mind, p-lang, p-world, close: true, stroke: 1pt + rgb("#233d5c"))
    content(p-mind, [心智], anchor: "south", padding: 3pt)
    content(p-lang, [语言], anchor: "north-east", padding: 3pt)
    content(p-world, [世界], anchor: "north-west", padding: 3pt)
  })
], [图 2.1：符号三角的一个版本])

符号学是研究符号与其意义之间关系的学科。本书关注某些符号系统——即人类语言——中形式与意义之间的关系。这张图说明了说话人如何使用语言来描述世界中的事物、事件和情境。正如我们在开始考察词义时将看到的，说话人实际描述的只是对情境的一种特定的#sc[识解]，即一种思考情境的方式。说话人的语言描述很少（如果有的话）包含他对情境所知或所信的一切，而且他对情境的信念可能与世界的实际状况不符。因此，说话人的心理表征与世界的实际情境之间，或者与用来描述该情境的语言表达之间，并不存在一一对应关系。不过，这些领域之间存在着很强的联系或关联。

本书采用的基本方法关注语言表达与世界之间的联系。这种方法常被称为#sc[指称语义学]。（我们将在下面第 #ref(<sec:2.4>, supplement: none) 节讨论#sc[所指]的含义。）一个重要的替代方法是#sc[认知语义学]，它关注语言表达与心理表征之间的联系。当然，两种方法都承认，在任何语言交际行为中，符号三角的三个角都参与其中。采用指称方法的一个动机来自这样一个事实：很难找到关于说话人头脑中究竟发生了什么 的直接证据。第二个动机是，这种方法在说明组合性（即复杂表达如句子的意义与其组成部分意义之间的关系）方面已被证明相当成功。

指称语义学——即讨论语言表达如何与世界相关联——的两个基础概念是#sc[真]与#sc[指称]。正如我们在第 #ref(<sec:1>, supplement: none) 章提到的，如果一个句子的意义与它意图描述的世界实际情境相符，我们就说它为真。事实证明，母语者在判断某个句子在特定情境中是否为真方面相当擅长；这类判断为所有语义分析提供了重要的证据来源。真将是第 #ref(<sec:3>, supplement: none) 章关注的重点。本章接下来的几节则聚焦于与指称有关的问题。

=== 指称表达式的类型 <sec:2.3>
哲学家们一直难以就 #en[reference] 的精确界定达成一致，但直观上说，我们谈的是说话人使用词语来“指向”世界中的某物：即把听者的注意力引向某物，或使听者能够识别某物。假设有人告诉我们，巴西人过去把贝利“称作” #en[o rei]‘国王’。#footnote[当然，贝利成名远在巴西成为共和国之后，因此当时并没有国王统治这个国家。] 这意味着说话人使用 #en[o rei] 这个短语把听者的注意力引向一个特定个体，即 20 世纪最著名的足球运动员。同样，我们可能读到肌萎缩侧索硬化（ALS）常被“称为”卢·格里克病（Lou Gehrig’s Disease），以纪念死于该病的著名美国棒球运动员。这意味着人们使用 #en[Lou Gehrig’s Disease] 这个短语把听者的注意力引向那种特定的疾病。

#sc[指称表达式]是说话人用来指称某物的表达式（通常是某种名词短语）。对于不同种类的指称表达式，所指对象的身份以不同方式确定。像 #en[King Henry VIII]、#en[Abraham Lincoln] 或 #en[Mao Zedong] 这样的专名总是指称同一个个体。（这样说时，我们当然忽略了各种复杂因素，例如两个人可能同名。我们暂时关注使用专名的最常见或最基本的方式，即在它们具有单一明确所指对象的语境中使用。）因此，它们有时被称为#sc[严格指示词]。“自然类”词项，例如物种名称（#en[camel, octopus, durian]）或物质名称（#en[gold, salt, methane]），也与此类似。当它们被用来指整个物种或一般物质，而不是任何特定实例时，这些词项也是严格指示词：它们的所指不依赖于使用它们的语境。#exr("ex:2.3") 给出了这种用法的一些例子。

#ex[
#sublist[
#sub("a.", [
#en[The octopus] has eight tentacles and is quite intelligent.#linebreak()
])
#sub("b.", [
#en[Camels] can travel long distances without drinking.#linebreak()
])
#sub("c.", [
#en[Methane] is lighter than air and highly flammable.
])
]

]

对大多数其他指称表达式来说，指称确实取决于使用语境。#sc[指示]成分（有时称为#sc[索引词]）是指称言语情境本身中某物的词。例如，代词 #en[I] 指称当前说话人，而 #en[you] 指称当前受话人。#en[Here] 通常指言语事件发生的地点，而 #en[now] 通常指言语事件发生的时间。

第三人称代词可以用于指示指称，例如“Who is #en[he]?”（同时用手指）；但更常见的是用于回指。#sc[回指]成分是其指称取决于同一语篇中另一个名词短语的指称的成分。（这个另一个名词短语称为#sc[先行语]。）句子 #exr("ex:2.4") 中的代词 #en[he] 就是用于回指，以 #en[George] 为先行语。

#ex[

Susan refuses to marry George#subs[i] because he#subs[i] smokes.

]

代词可以与量词短语一起使用，例如句子（#exr("ex:2.5")a）中的代词 #en[his]；但在这种语境中，代词实际上并不指称任何特定个体。因此在这种语境中，该代词不是指称表达式。#footnote[这样使用的代词起着“约束变量”的作用，如第 #ref(<sec:4>, supplement: none) 章所述。] 同样，量词短语也不是指称表达式，如（#exr("ex:2.5")b）所示。（（#exr("ex:2.5")b）中的符号“\#”表示该句子语法上合格，但在语义或语用上不可接受。）

#ex[
#sublist[
#sub("a.", [
\[Every boy\]#subs[i] should respect his#subs[i] mother.#linebreak()
])
#sub("b.", [
\[Every American male\]#subs[i] loves football; \#he#subs[i] watched three games last weekend.
])
]

]

（#exr("ex:2.6")–#exr("ex:2.8")）给出了另外一些例子，用来说明为什么量化名词短语不能被视为指称表达式。正如例（#exr("ex:2.6")a）所示，反身代词通常被解释为与其先行语具有相同的指称；但当先行语是量化名词短语时，这一原则并不成立（#exr("ex:2.6")b）。

#ex[
#sublist[
#sub("a.", [
#en[John trusts himself]  is equivalent to:  #en[John trusts John].#linebreak()
])
#sub("b.", [
#en[Everyone trusts himself]  is not equivalent to:  #en[Everyone trusts everyone].
])
]

]

正如我们在第 #ref(<sec:3>, supplement: none) 章所讨论的，形如 #en[X is Estonian and X is not Estonian] 的句子是矛盾式；无论 X 指称一个个体如（#exr("ex:2.7")b）还是指称一个个体群体如（#exr("ex:2.7")c），它都永远不可能为真。然而，当 X 被某些量化名词短语替换时，例如以 #en[some] 或 #en[many] 开头的短语，句子就可能为真。这表明这些量化名词短语不能被解释为指称个体或个体群体。#footnote[Peters & Westerståhl #cite(label("PetersWesterståhl2006"), supplement: [49–52]) 给出了一个数学证明，表明量化名词短语不能被解释为指称个体集合。]

#ex[
#sublist[
#sub("a.", [
\#X is Estonian and X is not Estonian.#linebreak()
])
#sub("b.", [
\#John is Estonian and John is not Estonian.#linebreak()
])
#sub("c.", [
\#My parents are Estonian and my parents are not Estonian.#linebreak()
])
#sub("d.", [
Some/many people are Estonian and some/many people are not Estonian.
])
]

]

作为最后一个例子，#exr("ex:2.8") 中的对比表明，无论是 #en[every student] 还是 #en[all students]，都不能被解释为指称所有学生的集合（例如某所学校的全体学生）。关于量词还有许多可以说的。我们将在第 #ref(<sec:4>, supplement: none) 章简要介绍这个主题，并在第 #ref(<sec:14>, supplement: none) 章更详细地讨论它们。

#ex[
#sublist[
#sub("a.", [
The student body outnumbers the faculty.#linebreak()
])
#sub("b.", [
\#Every student outnumbers the faculty.#linebreak()
])
#sub("c.", [
\#All students outnumber the faculty.
])
]

]

普通名词短语可能指称某物，也可能不指称任何东西。有定名词短语（有时称为#sc[有定描写]）如 #exr("ex:2.9") 中的那些，通常用于听者能够识别出唯一所指对象的语境。但有定描写也可以泛指地使用，而不指称任何特定个体，如 #exr("ex:2.10") 中的斜体短语。

#ex[
#sublist[
#sub("a.", [
this book#linebreak()
])
#sub("b.", [
the sixteenth President of the United States#linebreak()
])
#sub("c.", [
my eldest brother
])
]

]

#ex[

Life’s battles don’t always go#linebreak()
#h(1em)   To #en[the stronger or faster man],#linebreak()
But sooner or later #en[the man who wins]#linebreak()
#h(1em)   Is #en[the one who thinks he can].#footnote[From the poem “Thinking” by Walter D. Wintle, first published 1905(?). This poem is widely copied and often mis-attributed. Authors wrongly credited with the poem include Napoleon Hill, C.W. Longenecker, and the great American football coach Vince Lombardi.]

]

#sc[无定描写]可以用来指称一个特定个体，如（#exr("ex:2.11")a）中的宾语名词短语；也可以是非特定的，如（#exr("ex:2.11")b）中的宾语名词短语。特定无定表达是指称表达式，而非特定无定表达则不是。

#ex[
#sublist[
#sub("a.", [
My sister has just married #en[a cowboy].#linebreak()
])
#sub("b.", [
My sister would never marry #en[a cowboy].#linebreak()
])
#sub("c.", [
My sister wants to marry #en[a cowboy].
])
]

]

在某些语境中，如（#exr("ex:2.11")c），无定名词短语可能在特定解释与非特定解释之间产生歧义。在特定解释下，（#exr("ex:2.11")c）说的是我姐姐想嫁给某个特定的人，而此人恰好是个牛仔。在非特定解释下，（#exr("ex:2.11")c）说的是我姐姐希望她嫁的男人是个牛仔，但她心中还没有任何特定的人选。我们将在第 #ref(<sec:12>, supplement: none) 章更详细地讨论这类歧义。

=== 涵义与所指 <sec:2.4>
在第 #ref(<sec:2.1>, supplement: none) 节中我们指出，当人们谈论一个词或短语“意味着”什么时，他们心中所想的可能是它的词典定义，也可能是它在特定语境中的所指对象。德国逻辑学家戈特洛布·弗雷格（Gottlob Frege，1848–1925）是最早论证作出这一区分之重要性的人之一。他用德语词 #en[Sinn]（英语 #sc[sense]，涵义）来指那些不依赖于使用语境的意义方面，即我们可能在词典中查到的那类意义。

弗雷格用 #en[Bedeutung]（英语 #sc[denotation]，所指）#footnote[#en[Bedeutung] 一词常被译为英语 #en[reference]，但在处理不指称却仍有所谓对象的表达式时，这可能引起混淆。] 来指另一类意义，它确实依赖于语境。指称表达式（如专名或有定名词短语）的所指通常是它的所指对象。实词（例如形容词、动词或普通名词）的所指是当前论域中该词可以用来描述的所有事物构成的集合。例如，#en[yellow] 的所指是所有黄色事物构成的集合，#en[tree] 的所指是所有树构成的集合，不及物动词 #en[snore] 的所指是所有打鼾的生物构成的集合，等等。弗雷格提出，句子的所指就是它的真值。我们将在第 #ref(<sec:12>, supplement: none) 章讨论他提出这一主张的理由；本节关注词和短语的所指。

我们说过，所指依赖于语境。在专名的情况下这一点不太容易看出，因为它们总是指称同一个个体。然而，其他指称表达式在不同语境中会指称不同的个体或实体。例如，有定名词短语 #en[the Prime Minister] 通常可以用来识别一个特定个体。不过，究竟指称哪一个人，取决于时间和地点。这个短语 1975 年在新加坡的所指可能是李光耀；1975 年在英格兰可能是哈罗德·威尔逊；1989 年在英格兰则可能是玛格丽特·撒切尔。同样，像 #en[my favorite color] 或 #en[your father] 这类短语的所指将取决于说话人和（或）受话人的身份。

实词的所指取决于使用它的情境或论域。在我们的世界里，#en[talks] 的所指集合将包括大多数人、某些机械装置（计算机、GPS 系统等）以及（也许）一些鹦鹉。在刘易斯·卡罗尔所描写的仙境中，它将包括扑克牌、棋子、至少一只白兔、至少一只猫、一只渡渡鸟等。在 C. S. 刘易斯所描写的纳尼亚中，它将包括海狸、獾、狼、某些树，等等。

对于每一种情境，涵义都确定一个所指集合，而知道词的涵义就使说话人能够识别这个集合的成员。当爱丽丝第一次听到白兔说话时，她可能会感到惊讶。然而，她的反应不会是“那只兔子在做什么？”或“#en[talk] 的意义变了吗？”，而会是“那只兔子怎么会说话？”发生变化的不是语言，而是世界。涵义是关于语言的事实，所指则是关于所讨论的世界或情境的事实。

两个具有不同涵义的表达式在特定情境中仍可能具有相同的所指。例如，短语 #en[the largest land mammal] 和 #en[the African bush elephant] 在我们当前的世界（21 世纪初）中指称同一个有机体。但在一个虚构的论域中（例如电影 #en[King Kong]），或者在我们自己世界较早的时期（例如公元前 3000 万年，当时巨大的 #en[Paraceratherium]——估计体重约 20,000 公斤——行走在大地上），这两个短语可能具有不同的所指。

这类例子表明，具有不同涵义的两个表达式在某些情境中#sc[可能]具有相同的所指。然而，具有相同涵义的两个表达式（即#sc[同义]表达式）在任何可能情境中#sc[必定]具有相同的所指。例如，短语 #en[my mother-in-law] 和 #en[the mother of my spouse] 似乎是完全的同义词（即涵义相同）。如果这是真的，那么就不可能找到任何情境，使它们在同一（一夫一妻制的）说话人于完全相同条件下说出时指称不同的个体。如果两个表达式在任何语境中都可以具有不同的所指，它们就不具有相同的涵义。

因此，虽然我们说过将采用主要“指称的”语义学方法，但这并不意味着我们只对所指感兴趣，也不意味着我们相信所指就是意义的全部。如果意义仅仅是指所，那么像 #exr("ex:2.12") 中那些在我们目前世界中没有所指对象的短语，就都会要么意思相同，要么毫无意义。但显然它们并非毫无意义，也不都意思相同；它们只是没有指称对象而已。

#ex[
#sublist[
#sub("a.", [
the present King of France#linebreak()
])
#sub("b.", [
the largest prime number#linebreak()
])
#sub("c.", [
the diamond as big as the Ritz#linebreak()
])
#sub("d.", [
the unicorn in the garden
])
]

]

弗雷格的区分使我们看到，像 #exr("ex:2.12") 中那些不指称的表达式可以没有所指对象，但它们确实具有涵义，而且这种涵义是按语言的正常规则以可预测的方式派生出来的。

=== 歧义 <sec:2.5>
一个单词可能具有不止一种涵义。例如，#en[hand] 一词可以指我们手臂末端的身体部位；钟表表盘上的指针；一串香蕉；纸牌游戏中单个玩家手中的一组牌；或一名雇工。具有两种或更多涵义的词被称为#sc[有歧义的]（更准确地说，#sc[多义的]；参见第 #ref(<sec:5>, supplement: none) 章）。

像 #en[my father] 这样的指示表达式由不同说话人说出时会指称不同个体，但这并不使它有歧义。正如上文所强调的，一个词或短语在不同语境中可以具有不同所指，并不意味着它具有多种涵义，区分这两种情况很重要。我们将在第 #ref(<sec:5>, supplement: none) 章讨论作出这一区分的依据。

如果一个短语或句子含有一个有歧义的词，该短语或句子通常也会有歧义，如 #exr("ex:2.13") 所示。

#ex[
#sublist[
#sub("a.", [
A boiled egg is hard to #en[beat].#footnote[Of course the word #en[hard] is also ambiguous (‘difficult’ vs. ‘not soft’). But only the former sense is available here, because only that sense licenses the infinitival complement construction (“#en[tough]-movement”). In the phrase #en[hard to beat], #en[beat] would most naturally be interpreted to mean ‘defeat’ or ‘surpass’; but the reference to an egg activates a second sense, ‘to stir vigorously’.]#linebreak()
])
#sub("b.", [
The farmer allows walkers to cross the field for free, but the bull #en[charges].#linebreak()
])
#sub("c.", [
I just turned 51, but I have a nice new #en[organ] which I enjoy tremendously.#footnote[From e-mail newsletter, 2011.]
])
]

]

有歧义的句子是具有不止一种涵义（或“读法”）的句子。只有一个涵义的句子在不同语境中可能具有不同的真值，但在任何特定语境中总有一个一致的真值。然而对于有歧义的句子，必定至少存在一个可以设想的情境，其中两种涵义具有不同的真值。例如，如果田地里有一头好斗但在理财方面并不精明的公牛，那么（#exr("ex:2.13")b）的一种读法为真时，另一种读法同时为假。

除了 #exr("ex:2.13") 所说明的这类词汇歧义之外，句子还可能以各种其他方式产生歧义。其中之一被称为#sc[结构歧义]，如（#exr("ex:2.14")a–d）所示。在这类情况下，两种涵义（或读法）之所以产生，是因为语言的语法可以为同一串词赋予两种不同的结构，尽管这些词本身没有一个是歧义的。（#exr("ex:2.14")d）的两种不同结构由（#exr("ex:2.14")e）和（#exr("ex:2.14")f）中的括注表示：前者对应预期的读法，后者对应格劳乔·马克斯式的读法。当然，有些句子同时涉及结构歧义和词汇歧义，（#exr("ex:2.14")c）就是这样。

#ex[
#sublist[
#sub("a.", [
Two cars were reported stolen by the Groveton police yesterday.#linebreak()
])
#sub("b.", [
The license fee for altered dogs with a certificate will be \$3 and for pets owned by senior citizens who have not been altered the fee will be \$1.50.#linebreak()
])
#sub("c.", [
For sale: mixing bowl set designed to please a cook with round bottom for efficient beating.#linebreak()
])
#sub("d.", [
One morning I shot an elephant in my pajamas. How he got into my pajamas I’ll never know.#footnote[Groucho Marx, in the movie #en[Animal Crackers].]#linebreak()
])
#sub("e.", [
One morning I \[shot an elephant\] \[in my pajamas\].#linebreak()
])
#sub("f.", [
One morning I shot \[an elephant in my pajamas\].
])
]

]

结构歧义向我们揭示了关于句子意义的一些重要事实，即这些意义不是赋予音系材料的字符串，而是赋予句法对象的。#footnote[Kennedy #cite(<Kennedy2011>, supplement: [514])。] 换句话说，句法结构对表达的意义有至关重要的贡献。（#exr("ex:2.14")d）的两种读法涉及同一串词，但不是同一个句法对象。

我们这里要提到的第三种歧义是#sc[指称歧义]。（我们将在后面章节讨论其他类型的歧义。）人们使用代词时允许不止一个可能先行语的情况相当常见，例如 #en[Adams wrote frequently to Jefferson while he was in Paris] 中的 #en[he]。这个句子中的 #en[he] 具有歧义指称；它既可以指约翰·亚当斯，也可以指托马斯·杰斐逊。其他类型的名词短语也可能具有歧义指称。例如，如果我在给一个 14 人的班级上课，并对院长说 #en[My student has won a Rhodes scholarship]，那么主语名词短语就有多个可能的所指对象。

指称歧义的一个著名例子出现在古希腊德尔斐神谕的一则预言中。吕底亚国王克罗伊斯问神谕他是否应该与波斯人开战。神谕的回答是：如果克罗伊斯对波斯人开战，他将摧毁一个强大的帝国。克罗伊斯把这当作肯定的答复，进攻由居鲁士大帝率领的波斯人。吕底亚人战败，克罗伊斯被俘；结果克罗伊斯摧毁的帝国竟是他自己的帝国。

=== 表达意义：#en[Ouch] 与 #en[oops] <sec:2.6>
像 #en[ouch] 和 #en[oops] 这样的词常被称为#sc[表达词]，它们对上面概述的“指称”方法提出了一个有趣的挑战。它们传达某种意义，却既不指称世界中的事物，也无助于确定句子为真的条件。事实上，很难说它们甚至构成了句子的一部分；它们似乎独立存在，像单词话语一样。这类词传达的意义称为#sc[表达意义]，Lyons #cite(<Lyons1995>, supplement: [44]) 把它定义为“说话人借以表达而非描述其信念、态度和情感的那类意义”。表达意义不同于#sc[描述意义]（也称为#sc[命题意义]或#sc[真值条件意义]），后者是决定指称和真值的“正常”意义类型。如果有人说 #en[I just felt a sudden sharp pain]，他是在描述自己的感受；但他说 #en[Ouch!] 时，则是在表达那种感受。

像 #en[ouch] 和 #en[oops] 这样的词只承载表达意义，在其他方面似乎也很独特。它们不一定是为了交际而发出的。如果我在独自工作时伤到自己，很可能会说 #en[ouch]（或某个意义相近的其他表达词），即使在场没有人听见。这类表达几乎像是非自愿的反应，尽管其具体形式是作为某种特定语言的一部分习得的。但重要的是要意识到表达意义与描述意义之间的区分，因为许多“正常”的词同时承载这两种意义。

例如，#en[garrulous] 一词与 #en[talkative] 的意思基本相同，但额外带有说话人对这种行为负面态度的信息。#footnote[Barker #cite(<Barker2002>)。] 还有许多其他成对的词似乎传达相同的描述意义，但在表达意义上有所不同：#en[father] 与 #en[dad]；#en[woman] 与 #en[broad]；#en[horse] 与 #en[nag]；#en[alcohol] 与 #en[booze]；等等。在每一对中，任一个词都可以用来指称世界中相同种类的事物；说话人选择使用哪个词，表明了不同程度的亲密、尊重、赞赏或认可、正式性，等等。

本节余下部分讨论区分表达意义与描述意义的一些属性。#footnote[本讨论的大部分内容基于 Cruse #cite(<Cruse1986>)、Cruse #cite(<Cruse2000>) 和 Potts #cite(<Potts2007c>)。] 当我们不确定正在处理的是哪类意义时，这些属性可以用作诊断标准。

==== 独立性 <sec:2.6.1>
表达意义独立于描述意义，其含义是：表达意义不影响名词短语的所指或句子的真值。例如，受话人可能同意 #exr("ex:2.15") 的描述意义，却不认同表达词 #en[jerk] 所表明的说话人的负面态度。同样，#exr("ex:2.16") 中的受话人可能同意句子的描述内容，却不认同贬义后缀 #en[-aco] 所表明的说话人的负面态度。

#ex[

That #en[jerk] Peterson is the only real economist on this committee.

]

#ex[

#table(columns: 8, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Los], [vecinos], [tienen], [un], [pajarr-#en[aco]], [como], [mascota.], [\[Spanish\]], [the], [neighbors], [have], [a], [bird-#sc[pejor]], [as], [pet], [])#linebreak() Descriptive: The neighbors have a pet bird.#linebreak()
Expressive: The speaker has a negative attitude towards the bird.#footnote[Fortin#cite(<Fortin2011>).]

]

==== 非移位性 <sec:2.6.2>
Hockett #cite(<Hockett1958>)、Hockett #cite(<Hockett1960>) 用#sc[移位性]这一术语来指这样一个事实：说话人可以用人类语言描述在空间和时间上与言语事件本身分离的事件和情境。Hockett 把这种能力列为人类语言的显著特征之一，例如它把人类语言与大多数种类的动物交际区分开来。

Cruse #cite(<Cruse1986>, supplement: [272]) 指出，这种移位能力只适用于描述意义，而不适用于表达意义。一个人可以描述自己过去或将来的感受，例如 #en[Last month I felt a sharp pain in my chest]，或 #en[I will probably feel a lot of pain when the dentist drills my tooth tomorrow]；也可以描述他人的感受，例如 #en[She was in a lot of pain]。但当一个人说 #en[Ouch!] 时，它通常必定表达说话人在说话当下所感受到的疼痛。

==== 免疫性 <sec:2.6.3>
描述意义可以被否定（#exr("ex:2.17")a）、被提问（#exr("ex:2.17")b）或被质疑（#exr("ex:2.17")c）。表达意义对所有这些都“免疫”，如 #exr("ex:2.18") 所示。正如我们将在后面章节看到的，否定、提问和质疑是识别真值条件意义的三种标准测试。表达意义不能被否定、提问或质疑这一事实表明，它不属于句子的真值条件意义。

#ex[
#sublist[
#sub("a.", [
I am not feeling any pain.#linebreak()
])
#sub("b.", [
Are you feeling any pain?#linebreak()
])
#sub("c.", [
#sc[patient]:  I just felt a sudden sharp pain.#linebreak()
  #sc[dentist]:  That’s a lie – I gave you a double dose of Novocain.#linebreak()
    (#cite(<Cruse1986>): 271)
])
]
                       
]

#ex[
#sublist[
#sub("a.", [
\*Not ouch.#linebreak()
])
#sub("b.", [
\*Ouch?  (can only be interpreted as an elliptical form of the question:#linebreak()
     #en[Did you say “Ouch”?])#linebreak()
])
#sub("c.", [
#sc[patient]:  Ouch!#linebreak()
  #sc[dentist]: \#That’s a lie.
])
]

]

==== 可分级性与可重复性 <sec:2.6.4>
表达意义可以通过重复（如下文表 #tr("ex:2.21") 的 g 行所示）或通过使用音高、时长或响度等语调特征来强化。描述意义通常可以用与个别词的词汇语义内容相对应的离散单位来表达。描述意义的重复往往产生冗余，不过我们应当注意，许多语言确实使用重叠来编码复数、重复动作等。

==== 描述不可言说性 <sec:2.6.5>
“可表达性”（effability）意为“可被表达的性质”。#sc[可表达性假说]主张“每一个命题都可以用任何自然语言中的某个句子来表达”；#footnote[Katz #cite(<Katz1978>, supplement: [209])。] 换言之，“凡能被意指的，都能被说出”。#footnote[Searle #cite(<Searle1969>, supplement: [18])；另见 Katz #cite(<Katz1972>) 第 18–24 页和 Carston #cite(<Carston2002>) 第 33 页。]

Potts #cite(<Potts2007c>) 用“描述不可言说性”这一说法来表明，表达意义常常无法用描述意义来充分陈述。基于描述意义的释义（例如用 #en[young dog] 解释 #en[puppy]）通常可以与原表达互换，如 #exr("ex:2.19") 所示。只要（#exr("ex:2.19")a）为真，（#exr("ex:2.19")b）也必定为真，反之亦然。此外，这种替换在疑问句、祈使句、否定句等中同样可行。表达词则不是这样，即使存在描述性释义也是如此，如上面（#exr("ex:2.17")–#exr("ex:2.18")）所示。

#ex[
#sublist[
#sub("a.", [
Yesterday my son brought home a puppy.#linebreak()
])
#sub("b.", [
Yesterday my son brought home a young dog.
])
]

]

许多表达词没有可用的描述性释义，说话人也常常觉得难以用描述性的词语解释表达形式的意义。例如，大多数词典并不试图释义 #en[oops] 的意义，而是通过描述它通常被使用的语境来“定义”它：

#ex[
#sublist[
#sub("a.", [
“used typically to express mild apology, surprise, or dismay”#footnote[#link("http://www.merriam-webster.com")[http://www.merriam-webster.com]]#linebreak()
])
#sub("b.", [
“an exclamation of surprise or of apology as when someone drops something or makes a mistake”#footnote[#en[Collins English Dictionary – Complete and Unabridged], ©HarperCollins Publishers 1991, 1994, 1998, 2000, 2003.] #linebreak()
])
]

]

这种有限的可表达性与有限的可翻译性相关。一种语言中句子所传达的描述意义通常也可以在其他语言中表达。（这是否总是如此——即可表达性假说的强形式所预测的那样——是一个有争议的问题。）然而，要找到表达意义的恰当翻译对应词往往很困难。一个著名的例子是古代阿拉姆语中的轻蔑语 #en[raka]，它出现在《马太福音》5:22 的希腊语文本中（也出现在许多英语译本中），大概是因为通用希腊语中没有恰当的翻译对应词。（有人提出过的一些英语对应词包括：#en[good-for-nothing]、#en[rascal]、#en[empty head]、#en[stupid]、#en[ignorant]。）公元 393 年，圣奥古斯丁作了如下解释：

#quotebox[
因此，下面这种看法更有可能，那是我从一位我曾请教过的希伯来人那里听来的；因为他说，这个词并不表示任何东西，而只是表达愤怒心灵的情感。语法学家把那些表达激动心灵之情感的小品词称为#sc[感叹词]；比如悲伤的人说“ Alas”，或愤怒的人说“Hah”。这些词在所有语言中都是专名，不容易翻译成另一种语言；正是这个原因迫使希腊语和拉丁语的译者都把该词原样保留下来，因为他们找不到翻译它的办法。#footnote[#en[On the Sermon on the Mount]，第一卷，第 9 章，§23；#link("http://www.newadvent.org/fathers/16011.htm")[http://www.newadvent.org/fathers/16011.htm]]
]

无论奥古斯丁认为 #en[raka] 是纯表达词的看法是否正确，他都出色地描述了这一类词以及把它们从一种语言翻译成另一种语言的困难。这段引文还表明，表达词所带来的挑战早已被认识到了。

一个类似的翻译问题在 1993 年引发了一场国际事件：马来西亚总理马哈蒂尔·穆罕默德博士拒绝了出席首届亚太经合组织（APEC）峰会的邀请。澳大利亚总理保罗·基廷被问及对此有何评论时回答说：“APEC 比我们所有人都大；澳大利亚、美国、马来西亚、马哈蒂尔博士以及任何其他桀骜不驯者（recalcitrants）。”两国关系严重紧张，马来西亚政府的政策以及马来西亚公众对澳大利亚的看法都在很长一段时间内受到负面影响。造成这种反应的一个重要因素是，#en[recalcitrant] 一词在马来西亚媒体中被翻译成马来语习语 #en[keras kepala]，字面意思是“硬脑袋”。这两个表达具有相似的描述意义范围（“固执、顽固、公然反抗权威”），但马来语习语带有表达意义，使侮辱和不敬的意味比英语原文强烈得多。#en[Keras kepala] 适合用来责骂孩子或下属，却不适合用来指政府首脑。

==== 个案研究：指小词的表达用法 <sec:2.6.6>
指小词是主要或字面意义表示小尺寸的语法标记；但指小词也常有次要用法，而这些用法常常涉及表达内容。安娜·维日比茨卡（Anna Wierzbicka）#cite(<Wierzbicka1985>) 描述了波兰语中指小词的一种常见用法：

#quotebox[
在波兰语中，热情的款待既通过“殷勤劝食”式的提供和建议来表达，也同样通过使用指小词来表达。典型的是，主人常以指小名称来指称提供给客人的食物。因此……在波兰语中，人们可能会说：#en[Wei jeszcze Sledzika! Koniecznie!]“再吃一点亲爱的指小鲱鱼（#sc[指小]）吧！你一定得吃！”指小词赞美食物的品质，同时把推到客人盘子里的分量说得很少。说话人暗示：“别推辞！我请你做的只是一件小事——而且是一件好事！”赞美的对象其实是模糊的：赞美似乎同时涵盖食物、客人以及主人期望客人所做的动作。指小词与祈使句携手合作，亲切而殷勤地劝客人多吃一些。
]

表达意义的标记常常有几种可能的意义，它们高度依赖语境，西班牙语指小后缀也是如此，如 #exr("ex:2.21") 所示。

请注意，同一个指小后缀在不同语境中（在某些情况下，甚至在不同方言中）可以具有几乎相反的意义（贬抑与赞赏；精确与近似；减弱与强化）。这些例子还说明了表达意义的“可分级性”，即它可以通过重复而强化，如 #en[chiqu-it-it-o] 中那样。

#ex[
#sublist[
#sub("a.", [
#en[Deprecation]#linebreak()
mujer-zuela#linebreak()woman#sc[-dim]#linebreak()  ‘disreputable woman’ + disdain/mockery
])
#sub("b.", [
#en[Appreciation]#linebreak()
niñ-ito#linebreak()boy-#sc[dim]#linebreak()  ‘boy’ + endearment/affection
])
#sub("c.", [
#en[Hypocorism (nick-name, pet name)]#linebreak()
Carol-ita#linebreak()Carol-#sc[dim]#linebreak() ‘Carol’ + endearment
])
#sub("d.", [
#en[Exactness]#linebreak()
igual-ito#linebreak()the.same-#sc[dim]#linebreak() ‘exactly the same’
])
#sub("e.", [
#en[Approximation]#linebreak()
floj-illo#linebreak()lazy-#sc[dim]#linebreak() ‘kind of lazy, lazy-ish’
])
#sub("f.", [
#en[Attenuation]#linebreak()
ahor-ita#linebreak()now-#sc[dim]#linebreak() ‘soon, in a little while’ (Caribbean Spanish)
])
#sub("g.", [
#sublist[
#sub("a.", [
ahor-ita#linebreak()now-#sc[dim]#linebreak() ‘immediately, right now’ (Latin American Spanish)
])
#sub("b.", [
chiqu-it-o#linebreak()small-#sc[dim-masc]#linebreak() ‘very small’
])
#sub("c.", [
chiqu-it-it-o#linebreak()small-#sc[dim-dim-masc]#linebreak() ‘very, very small/teeny-weeny’
])
#sub("d.", [
chiqu-it-it-…-it-o#linebreak()small-#sc[dim]-#sc[dim]-#sc[…]-#sc[dim]-#sc[masc]#linebreak() ‘very, very, …, very, small’
])
]
])
]

]

=== 结语 <sec:2.7>
本章从这样一个观察开始：说话人使用语言来谈论世界，例如指称事物或描述事态。我们引入了涵义与所指的区分，这一区分在后续所有内容中都具有根本的重要性。知道一个词的涵义，才使某种语言的说话人能够在特定使用语境中识别该词的所指。类似地，正如我们在第 #ref(<sec:3>, supplement: none) 章所讨论的，知道一个句子的涵义，才使某种语言的说话人能够判断该句子在特定使用语境中是否为真。歧义问题（单个词、短语或句子具有不止一种涵义）是我们在后续章节中会经常回到的问题。最后，我们说明了这类描述意义（谈论世界）区别于表达意义（表达说话人的情感或态度）的若干方式。在本书余下部分，我们将主要关注描述意义而不是表达意义；但要记住，许多（如果不是大多数）话语都涉及意义的这两个“维度”。

#readingbox([延伸阅读], [
Birner #cite(<Birner20122013>, supplement: [Ch. 4]) 对指称以及各种相关问题作了有益概述。Abbott #cite(<Abbott2010>, supplement: [Ch. 2]) 对弗雷格和其他哲学家关于涵义与所指区分的早期工作作了很好的总结；后面的章节则深入讨论了各种类型的指称表达式。关于表达意义的更多讨论，参见 Cruse #cite(<Cruse1986>)、Cruse #cite(<Cruse2000>)、Potts #cite(<Potts2007b>) 和 Kratzer #cite(<Kratzer1999>)。
])

#readingbox([讨论练习], [
#para[A: Sense vs. denotation.]

下列每对表达式中，哪些具有相同的涵义？哪些具有相同的所指？请解释你的答案。

#table(
  columns: (auto, 1fr, 1fr),
  align: (left + top, left + top, left + top),
  column-gutter: 0.8em,
  row-gutter: 0.45em,
  [a.], [#en[cordates]（=‘有心脏的动物’）], [#en[renates]（=‘有肾脏的动物’）#footnote[#en[cordate] 和 #en[renate] 这两个术语是哲学家 W. V. O. 蒯因（Quine）#cite(<Quine1970>) 创造的。]],
  [b.], [有鳃和鳞的动物], [鱼],
  [c.], [你的长子], [你最年长的男性子嗣],
  [d.], [罗纳德·里根], [加利福尼亚州州长],
  [e.], [我最年长的姐姐], [你的贝蒂姨妈],
  [f.], [我的学生], [我所教的学生],
  [g.], [发明留声机的人], [发明电灯泡的人],
)

#readingbox([Model answer for (a)], [
#quotebox[
在我们目前的世界中，所有有心脏的物种也都有肾脏；因此这两个词在我们目前的世界中具有相同的所指。然而它们并不具有相同的涵义，因为我们可以设想一个世界，其中某些物种有心脏而没有肾脏，或者有肾脏而没有心脏；所以这两个词并非在所有可能情境中都具有相同的所指。
]

])

#para[B: Referring expressions.]

下列名词短语中，哪些被用来#en[指称]某物？

#xenum((
[我从未许诺给你#en[一座玫瑰园]。],
[圣本笃，西方修道制度之父，在他早期位于罗马附近苏比亚科的修道院种了#en[一座玫瑰园]。#footnote[#link("http://www.scu.edu/stclaregarden/ethno/medievalgardens.cfm")[http://www.scu.edu/stclaregarden/ethno/medievalgardens.cfm]]],
[我姐姐想嫁给#en[一名警察]。],
[我姐姐嫁给#en[了一名警察]。],
[莱布尼茨寻找#en[该方程的解]。],
[莱布尼茨发现了#en[该方程的解]。],
[#en[没有猫]喜欢被洗澡。],
[#en[所有音乐家]都喜怒无常。],
))

])

#readingbox([家庭作业], [
#para[A: Idiomatic meaning.]

试着在英语以外的语言中找出一个短语习语（由两个或更多词构成的习语）；给出逐词翻译，并解释其习语意义。

#para[B: Expressive meaning.]

试着在英语以外的语言中找出一个纯粹具有表达意义的词，像 #en[oops] 和 #en[ouch] 那样；并解释它如何使用。

#para[C: Referring expressions.]

对下列每个句子，说明其中斜体的名词性表达是否被用来指称。

#xenum((
[亚伯拉罕·林肯与#en[他的继母]关系非常亲近。

#readingbox([Model answer], [
短语 #en[his step-mother] 用来指称一个特定的人，即莎拉·布什·林肯，因此它确实指称。
])],
[我饿得能吃下#en[一匹马]。],
[参议院多数党领袖、来自普罗沃的柯特·布兰布尔本周末又住进了医院，因为被#en[一匹马]踢伤了。#footnote[犹他州普罗沃《每日先驱报》（#en[Daily Herald]），2007 年 1 月 29 日。]],
[警察搜查了房子 6 个小时，但#en[没有发现毒品]。],
[爱德华希望他的在线婚介服务能帮他找到#en[他的梦中女孩]。],
[苏珊嫁给了#en[第一个向她求婚的男人]。],
[#en[每一座城市]都有污染问题。],
))

])
