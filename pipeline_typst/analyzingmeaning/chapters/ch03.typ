#import "../template.typ": *
#import "../refs.typ": *

== 真与推理 <sec:3>
=== 真作为句子意义的指南 <sec:3.1>
任何英语说话人都会“理解”#exr("ex:3.1") 中的简单句子，即知道它“意味着”什么。但这种知识涉及的是哪一种知识？例如，我们假想的说话人能否告诉我们这个句子是否为真？

#ex[

#en[King Henry VIII snores].

]

事实证明，一个句子本身既不为真也不为假：它的真值只能相对于特定情境（或事态、论域）来确定。在我撰写本章时的现实世界（21 世纪初），这个句子显然是假的，因为亨利八世于公元 1547 年去世。这个句子在比如公元 1525 年很可能是真的；但大多数英语说话人大概并不知道它当时事实上是否为真，因为我们对当时世界的状况并没有完全的了解。

因此，知道一个句子的意义并不必然意味着我们知道它在特定情境中是否为真；但它确实意味着我们知道该句子会在哪类情境中为真。只要在某个论域中名为 #en[King Henry VIII] 的个体具有打鼾这一属性，句子 #exr("ex:3.1") 在该论域中就是真的。我们将采纳 #exr("ex:3.2") 中表达的关于句子意义的常见看法：

#ex[

“To know the meaning of a \[declarative\] sentence is to know what the world would have to be like for the sentence to be true.”#linebreak()#h(1fr)#cite(<DowtyEtAl1981>, supplement: [4])

]

简单陈述句的意义称为#sc[命题]。命题是关于世界的一种声称，它（一般而言）可能在某些情境中为真，在另一些情境中为假。有些学者认为，句子作为一个语法实体不能具有真值。当说话人使用一个句子实施某种类型的言语行为，即陈述（对世界作出声称）时，只要句子的意义（即涵义）与所作声称针对的情境相符，他就是在说真话。按照这种看法，当我们说句子为真或为假时，我们使用的是一种常见但不精确的说法。能够为真或为假的，是句子所表达的命题，而不是句子本身。

在第 #ref(<sec:3.2>, supplement: none) 节中，我们将考察各种类型的命题：有些必定总是为真，有些永远不可能为真，还有一些（“正常”情况）可能取决于情境而为真或为假。在第 #ref(<sec:3.3>, supplement: none) 节中，我们考察命题对之间可能存在的一些重要真值关系，其中也许最重要的是#sc[蕴涵]关系。蕴涵是一种推理。我们说命题 #en[p]“蕴涵”命题 #en[q]，是指 #en[p] 为真就必然使 #en[q] 也为真。最后，在第 #ref(<sec:3.4>, supplement: none) 节中，我们引入另一种称为#sc[预设]的推理。预设是一个复杂而有争议的主题，但在后面章节中十分重要。

=== 分析句、综合句与矛盾式 <sec:3.2>
我们说过，知道一个句子的意义使我们能够确定它所表达的命题会在哪类情境中为真。换句话说，句子意义决定其#sc[真值条件]。有些命题具有在所有情况下都为真的有趣属性；不存在使这类命题为假的情境。表达这类命题的句子被称为#sc[分析句]，或#sc[重言式]。#exr("ex:3.3") 给出了一些例子：

#ex[
#sublist[
#sub("a.", [
#en[Today is the first day of the rest of your life].#footnote[Attributed to Charles Dederich (1913–1997), founder of the Synanon drug rehabilitation program and religious movement.]#linebreak()
])
#sub("b.", [
#en[Que será será]. ‘What will be, will be.’#linebreak()
])
#sub("c.", [
Is this bill all that I want? Far from it. Is it all that it can be? Far from it. #en[But when history calls, history calls].#footnote[Sen.~Olympia Snowe explaining her vote in favor of the Baucus health care reform bill, Oct. 2009.]
])
]

]

因为分析句总是为真，所以它们不太提供信息。承诺这类句子为真的说话人并没有对世界状况作出任何声称，因为句子的真只取决于词的意义。但既然如此，为什么还会有人费心说这种话呢？重要的是要注意，重言式并不只限于政客和大众心理学导师使用——他们可能有职业动机去作出一些听起来深刻而毫无风险的陈述。事实上，我们所有人说这类话的频率可能都比我们意识到的要高。我们之所以说它们，是因为它们确实具有交际价值；但这种价值不可能来自话语的语义（或真值条件）内容。这些话语的交际价值完全来自它们所触发的语用推理。我们将在第 #ref(<sec:8>, supplement: none) 章更详细地讨论这些语用推理如何产生。

相反的情况也是可能的，即在每一种可以想象的情境中都为假的命题。#exr("ex:3.4") 给出了一个例子。这类命题称为#sc[矛盾式]。同样，说出这类句子的说话人并没有对世界状况作出真值条件方面的声称，因为不存在使该句子为真的条件。话语的交际价值必须通过语用推理得出。

#ex[

And a woman who held a babe against her bosom said, “Speak to us of children.” And he said: “#en[Your children are not your children]. They are the sons and daughters of Life’s longing for itself…”#footnote[From “On Children”, in #en[The Prophet] (Kahlil Gibran, 1923).]

]

既不是矛盾式也不是分析句的命题称为#sc[综合命题]。这些命题可能在某些情境中为真，在另一些情境中为假，因此确定它们的真值不仅需要理解其意义，还需要了解世界当前状况或所讨论情境的某些信息。说话人在日常言语中产生的大多数（陈述）句都属于这一类。

我们期望一个充分的句子意义分析能够解释为什么某些句子是分析句，为什么另一些句子是矛盾式。因此，评价一个可能的语义分析相对优劣的一条标准，就是看它在这方面的成功程度。

=== 命题之间的意义关系 <sec:3.3>
考虑 #exr("ex:3.5") 中的那一对句子。这两个句子的意义以重要方式相互关联。具体地说，在任何使（#exr("ex:3.5")a）为真的情境中，（#exr("ex:3.5")b）也必定为真；在任何使（#exr("ex:3.5")b）为假的情境中，（#exr("ex:3.5")a）也必定为假。而且，这种关系直接来自两个句子的意义，而不取决于使用它们的处境或语境。

#ex[
#sublist[
#sub("a.", [
Edward VIII has abdicated the throne in order to marry Wallis Simpson.#linebreak()
])
#sub("b.", [
Edward VIII is no longer the King.
])
]

]

这种关系称为#sc[蕴涵]；句子（#exr("ex:3.5")a）#sc[蕴涵]句子（#exr("ex:3.5")b），更准确地说，（#exr("ex:3.5")a）所表达的命题蕴涵（#exr("ex:3.5")b）所表达的命题。蕴涵的定义性特征就是上一段所提到的那些。我们可以说，命题 #en[p] 蕴涵命题 #en[q]，当且仅当以下三件事为真：#footnote[Cruse #cite(<Cruse2000>, supplement: [29])。]

#xenum((
[只要 #en[p] 为真，逻辑上必然有 #en[q] 也为真；],
[只要 #en[q] 为假，逻辑上必然有 #en[p] 也为假；],
[这些关系直接来自 #en[p] 和 #en[q] 的意义，而不取决于话语的语境。],
), label: "(a)")

这个定义为检验蕴涵提供了一些方法。直观上似乎很清楚，（#exr("ex:3.6")a）所表达的命题蕴涵（#exr("ex:3.6")b）所表达的命题。我们可以通过以下观察来确认这一直觉：断言（#exr("ex:3.6")a）同时否定（#exr("ex:3.6")b），会导致矛盾（#exr("ex:3.6")c）。同样，断言（#exr("ex:3.6")a）同时对（#exr("ex:3.6")b）表示怀疑，会非常不自然，如（#exr("ex:3.6")d）所示。断言（#exr("ex:3.6")a）然后又把（#exr("ex:3.6")b）作为另一个断言说出来，会显得不自然地冗余；这在（#exr("ex:3.6")e）中得到说明。

#ex[
#sublist[
#sub("a.", [
I broke your Ming dynasty jar.#linebreak()
])
#sub("b.", [
Your Ming dynasty jar broke.#linebreak()
])
#sub("c.", [
\#I broke your Ming dynasty jar, but the jar didn’t break.#linebreak()
])
#sub("d.", [
\#I broke your Ming dynasty jar, but I’m not sure whether the jar broke.#linebreak()
])
#sub("e.", [
\#I broke your Ming dynasty jar, and the jar broke.
])
]

]

现在考虑 #exr("ex:3.7") 中的那一对句子。直观上似乎（#exr("ex:3.7")a）蕴涵（#exr("ex:3.7")b）；只要（#exr("ex:3.7")a）为真，（#exr("ex:3.7")b）也必定为真，只要（#exr("ex:3.7")b）为假，（#exr("ex:3.7")a）也必定为假。但请注意，（#exr("ex:3.7")b）也蕴涵（#exr("ex:3.7")a）。这两个句子所表达的命题相互蕴涵，如（#exr("ex:3.7")c–d）所示。相互蕴涵的两个句子被称为彼此#sc[同义]，或彼此的#sc[释义]。这意味着两个句子所表达的命题具有相同的真值条件，因此在任何可以想象的情境中都必定具有相同的真值（要么都真，要么都假）。

#ex[
#sublist[
#sub("a.", [
Hong Kong is warmer than Beijing (in December).#linebreak()
])
#sub("b.", [
Beijing is cooler than Hong Kong (in December).#linebreak()
])
#sub("c.", [
\#Hong Kong is warmer than Beijing, but Beijing is not cooler than Hong Kong.#linebreak()
])
#sub("d.", [
\#Beijing is cooler than Hong Kong, but Hong Kong is not warmer than Beijing.
])
]

]

不能同时为真的一对命题被称为#sc[不相容的]或#sc[不一致的]。传统上区分了两种不同的不相容类型。在所有情况下都必须具有相反真值的命题被称为#sc[矛盾命题]。例如，任何命题 #en[p] 在所有情况下都必须与其否定（#en[not p]）具有相反的真值。因此 #exr("ex:3.8") 中的那对句子是矛盾的：第一个为真时，第二个必定为假，反之亦然。

#ex[
#sublist[
#sub("a.", [
Ringo Starr is my grandfather.#linebreak()
])
#sub("b.", [
Ringo Starr is not my grandfather.
])
]

]

另一方面，两个命题可以不相容而不矛盾。这意味着它们不能同时为真，但在特定语境中可以同时为假。我们把这样的命题对称为#sc[反对命题]。（#exr("ex:3.9")a–b）提供了一个例子。这两个句子不能同时为真，所以（#exr("ex:3.9")c）是矛盾式。然而它们在给定情境中可以同时为假，所以（#exr("ex:3.9")d）不是矛盾式。

#ex[
#sublist[
#sub("a.", [
Al is taller than Bill.#linebreak()
])
#sub("b.", [
Bill is taller than Al.#linebreak()
])
#sub("c.", [
\#Al is taller than Bill and Bill is taller than Al.#linebreak()
])
#sub("d.", [
Al is no taller than Bill and Bill is no taller than Al.
])
]

]

最后，当两个句子既不相容也不同义，并且其中任何一个都不蕴涵另一个时，它们被称为#sc[独立的]。如果两个句子是独立的，两个命题之间就没有真值依赖关系；知道其中一个的真值不足以知道另一个的真值。

这些意义关系（不相容、同义和蕴涵）为评价一个可能的语义分析提供了额外的基准：它在预测或解释哪些句子对会同义、哪些句子对会不相容等方面有多成功？

=== 预设 <sec:3.4>
上一节讨论了如何由一个句子的意义蕴涵另一个句子的意义。蕴涵是一种非常强的推理。如果我们确信 #en[p] 为真，并且知道 #en[p] 蕴涵 #en[q]，那么我们同样可以确信 #en[q] 为真。本节考察另一种推理，即另一种意义关系：说出一个句子似乎暗示另一个句子为真。这类推理称为#sc[预设]，在日常言语中极为常见；它已被深入研究，但仍存在争议，并在某种程度上显得神秘。

作为初步近似，让我们把预设定义为：在话语说出时被语言编码为共同背景之一部分的信息。#sc[共同背景]这一术语指说话人和听者双方都知道或相信、并且知道彼此共同拥有的一切。这包括关于世界的知识，例如（在我们的世界里）只有一个太阳和一个月亮；在言语情境中可观察到的知识，例如说话人穿着或携带什么；或者在同一对话（或语篇）中早些时候提到过的事实。

说话人可以通过使用某些词或语法结构，选择表明某条信息是共同背景的一部分。考虑下面的例子：

#ex[

“Take some more tea,” the March Hare said to Alice, very earnestly.#linebreak()
“I’ve had nothing yet,” Alice replied in an offended tone, “so I can’t take more.”#footnote[Lewis Carroll, #en[Alice’s Adventures in Wonderland], Chapter 7: “A Mad Tea-Party”]

]

通过使用 #en[more] 一词（在此语境中最可能的意义，即作为 #en[additional] 的同义词），三月兔暗示爱丽丝已经喝过一些茶，并且这一知识在他们对话的当时是共同背景的一部分。表明预设存在的词或语法结构称为#sc[触发语]；因此在这个例子中，我们可以说 #en[more]“触发”了她已经喝过一些茶这一预设。然而在这个例子中，“预设的”内容实际上并不是共同背景的一部分，因为爱丽丝还没有喝过任何茶。这是一个#sc[预设失败]的例子，我们可以把它定义为：不恰当地使用预设触发语来标示一个在话语说出时实际上并不属于共同背景的预设。注意爱丽丝感到不快——不仅是因为主人们一开始没有给她上茶的失礼，也因为 #en[more] 一词使用不当。

==== 如何识别预设 <sec:3.4.1>
就所实施的言语行为的性质如何影响推理而言，蕴涵与预设之间存在一个重要区别。如果 #en[p] 蕴涵 #en[q]，那么任何断言 #en[p] 为真（例如 #en[I broke your jar]）的说话人都承诺相信 #en[q]（例如 #en[your jar broke]）也为真。然而，一个询问 #en[p] 是否为真（#en[Did I break your jar?]）或否认 #en[p] 为真（#en[I didn’t break your jar]）的说话人，对 #en[q] 的真值并没有作出承诺。与此相对，如果 #en[p] 预设 #en[q]，那么无论说话人断言、否定还是询问 #en[p] 是否为真，该推理都成立。请注意 #exr("ex:3.11") 中的三个句子都暗示副总统伪造了他的牙科记录。（这一预设由 #en[regret] 一词触发。）

#ex[
#sublist[
#sub("a.", [
The vice president regrets that he falsified his dental records.#linebreak()
])
#sub("b.", [
The vice president doesn’t regret that he falsified his dental records.#linebreak()
])
#sub("c.", [
Does the vice president regret that he falsified his dental records?
])
]

]

在大多数情况下，如果一个肯定陈述句如（#exr("ex:3.12")a）触发某个预设，那么该预设也会被一组相关的“句子家族”（基于相同命题内容的句子）所触发，包括否定断言、疑问句、#en[if] 从句以及某些情态。#footnote[Chierchia & McConnell-Ginet #cite(<ChierchiaMcConnell-Ginet1990>)。] 例如，（#exr("ex:3.12")a）预设苏珊一直在与一位阿尔巴尼亚僧侣约会；这一预设由 #en[stop] 一词触发。#exr("ex:3.12") 中的所有其他句子也如预测的那样触发同一预设。

#ex[
#sublist[
#sub("a.", [
Susan has stopped dating that Albanian monk.#linebreak()
])
#sub("b.", [
Susan has not stopped dating that Albanian monk.#linebreak()
])
#sub("c.", [
Has Susan stopped dating that Albanian monk?#linebreak()
])
#sub("d.", [
If Susan has stopped dating that Albanian monk, I might introduce her to my cousin.#linebreak()
])
#sub("e.", [
Susan may have stopped dating that Albanian monk.
])
]

]

除了上面提到的预设之外，（#exr("ex:3.12")a）还蕴涵苏珊目前没有在与那位阿尔巴尼亚僧侣约会；但这一蕴涵不为 #exr("ex:3.12") 中任何其他句子所共有。这一对比告诉我们，预设在否定、提问等之下得以保留，而蕴涵则不能。#footnote[一种更技术性的说法是：预设通过 #exr("ex:3.12") 所例示的算子#sc[投射]，而蕴涵不投射。] 因此，（#exr("ex:3.12")b–e）所例示的结构常被称为“取消蕴涵”环境。

“句子家族”测试是区分蕴涵与预设最常用的方法之一。再举一个例子，陈述 #en[The neighbor’s dog killed my cat] 预设说话人拥有一只猫，并蕴涵那只猫死了。如果该陈述被否定（#en[The neighbor’s dog didn’t kill my cat]）或被提问（#en[Did the neighbor’s dog kill my cat?]），预设仍然成立，但蕴涵不再成立。

von Fintel #cite(<vonFintel2004>) 以及 von Fintel & Matthewson #cite(<vonFintelMatthewson2008>) 描述了另一种识别预设的测试。他们指出，如果触发了一个实际上不属于共同背景的预设，听者可以恰当地提出异议，比如说类似“等等，我之前不知道！”这样的话。这种质疑对于仅仅被断言的信息是不恰当的，因为说话人通常不会断言他认为听者已经知道的东西：

#quotebox[
在话语说出时不处于共同背景中的预设，可以用“嘿，等等！”（或其他类似回应）来质疑。相反，不在共同背景中的断言不能以这种方式被质疑。这在 \[#exr("ex:3.13")\] 中得到了说明……“嘿，等等！”测试是我们在田野调查语境中检验预设所知道的最好方法。（#cite(<vonFintelMatthewson2008>)）
]

#ex[

#xbullets((
[证明哥德巴赫猜想的数学家是位女性。],
[嘿，等等。我一点都不知道有人证明了哥德巴赫猜想。],
[\#嘿，等等。我一点都不知道那是个女性。],
))

]

当然，我们可以出于任何理由说“嘿，等等！”。这一测试的关键部分是那句“我之前不知道！”的异议。如果预设的内容实际上不属于共同背景，并且不容易被调适，受话人提出异议就是完全自然且恰当的。对断言的蕴涵内容提出同样的异议则既不自然也不恰当，因为蕴涵的信息本来就是预期具有信息性的。

英语中已经识别出相当多的预设触发语；下面给出部分列表。其中许多在若干其他语言中的翻译对应词似乎也会触发类似预设，但很难确定这种普遍性有多高。非常需要对更广泛的语言样本中的预设进行更详细的研究。#footnote[这类研究的例子包括 Levinson & Annamalai #cite(<LevinsonAnnamalai1992>)、Matthewson #cite(<Matthewson2006>)，以及 Tonhauser & Beaver 等 #cite(<TonhauserEtAl2013>)。]

#xenum((
[有定描写：使用有定单数名词短语，例如伯特兰·罗素的著名例子 #en[the King of France]，预设所讨论的情境中存在一个唯一可识别的个体符合该描写。同样，使用领属短语（例如 #en[my cat]）预设被领有物的存在（在此例中，即说话人拥有一只猫）。出现在有定名词短语内的限制性关系从句，如 #exr("ex:3.20") 所示，预设存在某个具有关系从句所述属性的个体。

#ex[

“I’m looking for the man who killed my father.”#footnote[Maddie Ross in the movie #en[True Grit].] #linebreak()
  (presupposes that some man killed the speaker’s father)

]],
[叙实谓词（例如 #en[regret, aware, realize, know, be sorry that]）是预设其补足语从句为真的谓词，如上面的 #exr("ex:3.11") 所示。#footnote[Kiparsky & Kiparsky #cite(<KiparskyKiparsky1970>)。]],
[蕴涵谓词：#en[manage to] 预设 #en[try]；#en[forget to] 预设 #en[intend to]；等等。],
[体谓词：#en[stop] 和 #en[continue] 都预设所讨论的事件已经持续了一段时间，如上面的 #exr("ex:3.12") 所示；#en[resume] 预设该事件曾经进行，但随后停止了一段时间；#en[begin] 预设该事件在此之前没有发生。],
[时间从句（#exr("ex:3.14")a–b）预设其从句为真，而反事实句（#exr("ex:3.14")c）预设其先行（#en[if]）从句为假（参见第 #ref(<sec:19>, supplement: none) 章）。像（#exr("ex:3.14")d）这样的比较句预设相关陈述对比较对象也成立。

#ex[
#sublist[
#sub("a.", [
Before I moved to Texas, I had never attended a rodeo.#linebreak()
  (presupposes that the speaker moved to Texas)
])
#sub("b.", [
While his wife was in the hospital, John worked a full 40 hour week.
  (presupposes that John’s wife was in the hospital)
])
#sub("c.", [
If you had not written that letter, I would not have to fire you.#linebreak()
  (presupposes that the hearer did write that letter)
])
#sub("d.", [
Jimmy isn’t as unpredictably gauche as Billy.#footnote[Levinson#cite(<Levinson1983>, supplement: [183]).]#linebreak()
  (presupposes that Billy is unpredictably gauche)
])
]
                       
]],
))

上述测试似乎适用于所有这些类型，但在其他方面，不同类型的预设似乎具有略微不同的属性。这是分析预设的主要挑战之一。我们将在第 #ref(<sec:8>, supplement: none) 章回到如何区分不同种类推理的问题。

==== 调适：一种修复策略 <sec:3.4.2>
回想一下，我们把预设定义为“在话语说出时被#sc[语言编码]为共同背景之一部分的信息”。关键在于，我们并不要求所暗示的信息实际上#sc[是]共同背景的一部分才算作预设。我们已经看到过使用不能准确反映话语说出时共同背景的预设触发语可能导致的一种结果，即预设失败（上面的 #exr("ex:3.10")）。#exr("ex:3.15") 提供了另一个预设失败的例子，取自 1939 年的电影《绿野仙踪》（#en[The Wizard of Oz]）：

#ex[

#table(columns: 2, align: center + horizon, inset: (x: 5pt, y: 3.2pt), stroke: none, [Glinda:], [Are you a good witch or a bad witch?], [Dorothy:], [Who, me?  I’m not a witch at all.  I’m Dorothy Gale, from Kansas.], [Glinda:], [Well, is that the witch?], [Dorothy:], [Who, Toto?  Toto’s my dog.], [Glinda:], [Well, I’m a little muddled. The Munchkins called me because a new witch has just dropped a house on the Wicked Witch of the East. And there’s the house, and here you are and that’s all that’s left of the Wicked Witch of the East. What the Munchkins want to know is, are you a good witch or a bad witch?])

]

格琳达的第一个问题预设多萝西符合两个指定选项（#en[good witch] 与 #en[bad witch]）之一，而这两个选项都蕴涵多萝西是个女巫。多萝西相当激烈地否认了这一预设。格琳达的第二个问题（#en[Is that the witch?]），尤其是她对定冠词的使用，预设对话语境中存在一个唯一可识别的女巫。这些错误推理是由疑问句触发的，这一事实有力地暗示它们是预设而不是蕴涵。

格琳达在这段话中的问题触发了多萝西所抗辩的预设，因为这些推理不是共同背景的一部分。然而，预设失败并不总是“灾难性的”；也就是说，它并不总会打断对话的进行。另一种可能是，听者面对预设触发语与当前共同背景之间的不匹配时，可能选择接受该预设，仿佛它是共同背景的一部分；实际上就是把它添加到共同背景中。如果预设的信息毫无争议，并且与所有已经属于共同背景的信息相一致，即如果说话人断言它，听者会立刻接受，这种情况最有可能发生。例如，假设我注意到你没睡好，你解释说 #en[My cat got stuck on the roof last night]；并且假设我此前并不知道你有一只猫。严格说来，领属短语 #en[my cat] 所触发的预设并不属于共同背景，但我极不可能提出异议或认为你的陈述有任何不恰当之处。相反，我会把“你有一只猫”这一事实添加进我对共同背景的模型。这个过程称为#sc[调适]。

说话人把新信息编码为预设并期望听者加以调适，这种情况并不少见。因此，那些说预设“必须为说话人和受话人相互知道或假定，话语才能在语境中被视为恰当”的定义有点误导性。#footnote[例如参见 #link("http://en.wikipedia.org/wiki/Presupposition")[http://en.wikipedia.org/wiki/Presupposition]。] 在关于预设的讨论中，这一事实早已得到承认，如下面的引文所示：

#quotebox[
一个我刚认识的人问我：“你去吃午饭吗？”我回答：“不，我得去接我妹妹。”在这里，我似乎预设我有一个妹妹，尽管我并不假定受话人知道这一点。#cite(<Stalnaker1974>, supplement: [202])
]

#quotebox[
很自然地可以对某人说……“我姑妈的堂兄去听了那场音乐会”，即使你完全清楚与你交谈的人很可能甚至不知道你有一个姑妈，更不用说知道你姑妈有一个堂兄了。所以，这个假定必定不是它属于共同知识，而是它没有争议，即它是你期望听者从你这里接受的东西（如果他尚不知道的话）。#cite(<Grice1981>, supplement: [190])
]

==== 预设的语用方面与语义方面 <sec:3.4.3>
到目前为止，我们主要把预设当作一个语用问题来处理。我们用特定说话人和听者在特定时刻之间的共同背景来定义它；这是一个语用概念，因为它高度依赖话语语境和言语行为参与者的身份。当调适不可能时，预设失败会使话语在语用上不恰当或#sc[不适切]。#footnote[我们将在第 #ref(<sec:10>, supplement: none) 章讨论言语行为时，对#sc[不适切]这一术语作出更精确的解释。] 相比之下，我们完全用语义术语定义蕴涵：两个句子之间的蕴涵关系必须直接来自句子的意义，而不取决于话语的语境。

事实证明，预设也可以具有语义效应。我们说过，知道一个句子的意义（即语义内容）使我们能够确定它在任何给定情境中的真值。现在假设说话人在我们这个没有法国国王的现代世界中说出（#exr("ex:3.16")a）；或者在一个个体约翰没有孩子的语境中说出（#exr("ex:3.16")b）；或者在一个约翰的妻子没有住过院的语境中说出（#exr("ex:3.16")c）。在那些情况下，这些句子显然不会为真；但我们会愿意说它们为假吗？如果它们为假，那么它们的否定就应当为真；但 #exr("ex:3.17") 中的否定陈述如果以正常语调读出，在我们刚才描述的情境中会与它们的肯定对应句一样“不真”。

#ex[
#sublist[
#sub("a.", [
The present King of France is bald.#footnote[Adapted from Russell#cite(<Russell1905>).] #linebreak()
])
#sub("b.", [
John’s children are very well-behaved.#linebreak()
])
#sub("c.", [
While his wife was in the hospital, John worked a full 40 hour week.
])
]

]

#ex[
#sublist[
#sub("a.", [
The present King of France is not bald.#linebreak()
])
#sub("b.", [
John’s children are not very well-behaved.#linebreak()
])
#sub("c.", [
While his wife was in the hospital, John did not work a full 40 hour week.
])
]

]

我们已经指出，这类陈述所触发的预设失败使它们在语用上不恰当；但（#exr("ex:3.16")–#exr("ex:3.17")）这样的例子表明，至少在某些情况下，预设失败也会使句子难以被赋予真值。一些最早的预设讨论用纯语义的、真值条件的方式来定义预设：#footnote[例如 Frege #cite(<Frege1892>)、Strawson #cite(<Strawson1950>)、Strawson #cite(<Strawson1952>)。]“一个句子#sc[预设]另一个句子，当且仅当后者必须为真，前者才具有真值。”#footnote[Stalnaker #cite(<Stalnaker1973>, supplement: [447]) 在总结斯特劳森和弗雷格的立场时这样说。斯塔尔内克本人主张语用分析。]

按照这个定义，预设失败会导致真值“空缺”或不确定。但在其他一些情况下，预设失败似乎没有这种效果。例如，如果（#exr("ex:3.18")a）是在副总统没有伪造牙科记录的语境中说出的，或者（#exr("ex:3.18")b）是在苏珊从未与阿尔巴尼亚僧侣约会过的语境中说出的，这些句子会因为预设失败而在语用上不恰当。但说它们为假似乎也是合理的（副总统不可能后悔他从未做过的事；苏珊不可能停止做她从未做过的事），而且 #exr("ex:3.19") 中的否定对应句至少有一种为真的读法（或涵义）。

#ex[
#sublist[
#sub("a.", [
The vice president regrets that he falsified his dental records.#linebreak()
])
#sub("b.", [
Susan has stopped dating that Albanian monk.
])
]
                       
]

#ex[
#sublist[
#sub("a.", [
The vice president doesn’t regret that he falsified his dental records.#linebreak()
])
#sub("b.", [
Susan has not stopped dating that Albanian monk.
])
]

]

然而，在像 #exr("ex:3.19") 这样的例子中，否定的解释方式存在各种复杂情况。例如，语调可以影响句子的解释。我们将在第 #ref(<sec:8>, supplement: none) 章回到这个问题。

=== 结语 <sec:3.5>
句子意义决定其真值条件（即句子所表达的命题会在哪类情境中为真）这一原则，是本书所讨论的大部分内容——包括词义——的基础。如果一个命题与所作声称针对的情境相符，它就被判定为真。

语义分析的一个主要目标是解释句子如何获得其意义，即为什么给定的形式具有它实际具有的特定意义。在本章中，我们提到了衡量成功的一些基准，即我们期望一个充分的句子意义分析能够为我们提供的东西。这些基准包括解释为什么某些句子是分析句（总是为真）或矛盾式（永不为真）；以及预测哪些句子对会同义（在每一种可能情境中总具有相同真值）、不相容（不能同时为真），等等。

本章介绍了两种非常重要的推理类型：蕴涵和预设，我们将在未来许多章节中提到它们。蕴涵严格来说是一种语义关系，而预设则涉及诸如管理共同背景和使用适切性之类的语用问题。不过，我们已经指出，预设失败有时也会阻碍真值的赋予。

#readingbox([延伸阅读], [
关于逻辑研究的良好基础导论，参见 Allwood & Andersson 等 #cite(<AllwoodEtAl1977>, supplement: [ch. 3]) 和 Gamut #cite(<Gamut1991a>, supplement: [ch. 1])。关于预设的文献极其丰富。有益的概述见 Levinson #cite(<Levinson1983>, supplement: [ch. 4])、Geurts & Beaver #cite(<GeurtsBeaver2011>)、Simons #cite(<Simons2013>)、Zimmermann & Sternefeld #cite(<ZimmermannSternefeld2013>, supplement: [ch. 9]) 和 Birner #cite(<Birner20122013>, supplement: [ch. 5])。Potts #cite(<Potts2015>) 也提供了很好的总结，其中包括预设与“规约隐涵”的比较（我们将在第 #ref(<sec:11>, supplement: none) 章讨论这类推理）。von Fintel & Matthewson #cite(<vonFintelMatthewson2008>, supplement: [§4.1]) 讨论了跨语言问题。
])

#readingbox([讨论练习], [
#para[A: Classifying propositions.]

说明下列句子所表达的命题是分析句、综合命题还是矛盾式：#linebreak()

#xenum((
[我姐姐是一个幸福已婚的单身汉。],
[偶数能被二整除。],
[所有的狗都是棕色的。],
[所有的狗都是动物。],
[地球绕着太阳转。],
[太阳在夜晚不可见。],
[CO#subs[2] 沸腾时变成固体。],
))

#para[B: Relationships between propositions.]

判断下列命题对之间的关系（#sc[蕴涵、释义、反对、矛盾、独立]）：

#ex[
#sublist[
#sub("a.", [
John killed the wasp.#linebreak()
])
#sub("b.", [
The wasp died.
])
]

]

#ex[
#sublist[
#sub("a.", [
John killed the wasp.#linebreak()
])
#sub("b.", [
The wasp did not die.
])
]

]

#ex[
#sublist[
#sub("a.", [
The wasp is alive.#linebreak()
])
#sub("b.", [
The wasp is dead.
])
]

]

#ex[
#sublist[
#sub("a.", [
The wasp is no longer alive.#linebreak()
])
#sub("b.", [
The wasp is dead.
])
]

]

#ex[
#sublist[
#sub("a.", [
Fido is a dog.#linebreak()
])
#sub("b.", [
Fido is a cat.
])
]

]

#ex[
#sublist[
#sub("a.", [
Fido is a dog.#linebreak()
])
#sub("b.", [
Fido has four legs.
])
]

]

#para[C: Presuppositions.]

指出下列例子中的预设与预设#linebreak()触发语：

#xenum((
[约翰的孩子们非常乖巧。],
[苏珊成了纯素食者。],
[比尔忘了给他叔叔打电话。],
[中了彩票之后，约翰不得不弄了个未公开的电话号码。],
[乔治对他打碎了你那只明代花瓶感到抱歉。],
))

#para[D: Presuppositions vs. entailments.]

说明如何利用否定和（或）疑问测试来判断（a）句#sc[蕴涵]还是#sc[预设]（b）句。把这两个句子当作同一说话人在同一时间地点说出 来评价。#footnote[改编自 Saeed #cite(<Saeed2009>, supplement: [114, ex. 4.8])。]

#ex[
#sublist[
#sub("a.", [
Dave knows that Jim crashed the car.#linebreak()
])
#sub("b.", [
Jim crashed the car.#linebreak()

#readingbox([Model answer], [
陈述 #en[Dave knows that Jim crashed the car]、其否定 #en[Dave doesn’t know that Jim crashed the car]，以及相应的疑问句 #en[Does Dave know that Jim crashed the car?] 都引导听者推断吉姆撞了车。这表明该推理是预设。
])
])
] 

]

#ex[
#sublist[
#sub("a.", [
Zaire is bigger than Alaska.#linebreak()
])
#sub("b.", [
Alaska is smaller than Zaire.
])
] 
]

#ex[
#sublist[
#sub("a.", [
The minister blames her secretary for leaking the memo to the press.#linebreak()
])
#sub("b.", [
The memo was leaked to the press.
])
] 
]

#ex[
#sublist[
#sub("a.", [
Everyone passed the examination.#linebreak()
])
#sub("b.", [
No one failed the examination.
])
] 

]

#ex[
#sublist[
#sub("a.", [
Mr. Singleton has resumed his habit of drinking stout.#linebreak()
])
#sub("b.", [
Mr. Singleton had a habit of drinking stout.
])
] 
    
]

])

#readingbox([家庭作业], [
#para[A: Classifying propositions.]

把下列句子归类为分析句、综合命题或矛盾式。

#xenum((
[如果下雨，我们就会淋湿。

#readingbox([Model answer:], [
句子 1 是综合的，因为我们可以设想某些语境中该句子为真，而另一些语境中它为假（例如，如果我带着一把伞）。
])],
[如果那条蛇没有死，那么它还活着。],
[上海是中国的首都。],
[我的哥哥是独生子。],
[亚伯拉罕·林肯是美国第 16 任总统。],
))

#para[B: Relationships between propositions.]

判断下列命题对之间的关系（#sc[蕴涵、释义、反对、矛盾、独立]）：

#ex[
#sublist[
#sub("a.", [
Michael is my advisor.
])
#sub("b.", [
I am Michael’s advisee.
])
]

]

#ex[
#sublist[
#sub("a.", [
Stewball was a race horse.
])
#sub("b.", [
Stewball was a mammal.
])
]

]

#ex[
#sublist[
#sub("a.", [
Elvis died of cardiac arrhythmia.
])
#sub("b.", [
Elvis is alive.
])
]

]

#para[C: Identifying entailments.]

对每一对句子，判断（a）句是否#sc[蕴涵]（b）句。两个句子应当被当作同一说话人在同一时间地点说出 来评价；因此，例如重复出现的名称和有定名词短语指称同一个体。

#ex[
#sublist[
#sub("a.", [
Olivia passed her driving test.#linebreak()
])
#sub("b.", [
Olivia didn’t fail her driving test.

#readingbox([Model answer:], [
如果 a 为真，b 必定为真；如果 b 为假，a 必定为假；这来自句子的意义，而不取决于语境。所以 a 蕴涵 b。
])
])
]

]

#ex[
#sublist[
#sub("a.", [
Fido is a dog.#linebreak()
])
#sub("b.", [
Fido has four legs.
])
]

]

#ex[
#sublist[
#sub("a.", [
That boy is my son.#linebreak()
])
#sub("b.", [
I am that boy’s parent.
])
]

]

#ex[
#sublist[
#sub("a.", [
Not all of our students will graduate.#linebreak()
])
#sub("b.", [
Some of our students will graduate.
])
] 
]

#para[D: Presuppositions vs. entailments.]

说明如何利用否定测试来判断（a）句#sc[蕴涵]还是#sc[预设]（b）句。同样，把两个句子当作同一说话人在同一时间地点说出 来评价。

#ex[
#sublist[
#sub("a.", [
The boss realized that Jim was lying.#linebreak()
])
#sub("b.", [
Jim was lying.

#readingbox([Model answer:], [
#en[The boss realized that Jim was lying] 和 #en[The boss didn’t realize that Jim was lying] 都引导听者推断吉姆在说谎。这表明该推理是预设。
])
])
]

]

#ex[
#sublist[
#sub("a.", [
Singapore is south of Kuala Lumpur.#linebreak()
])
#sub("b.", [
Kuala Lumpur is north of Singapore.
])
]

]

#ex[
#sublist[
#sub("a.", [
I am sorry that Arthur was fired.#linebreak()
])
#sub("b.", [
Arthur was fired.
])
]

]

#ex[
#sublist[
#sub("a.", [
Nobody is perfect.#linebreak()
])
#sub("b.", [
Everybody is imperfect.
])
]

]

#ex[
#sublist[
#sub("a.", [
Leif Erikson returned to Greenland.#linebreak()
])
#sub("b.", [
Leif Erikson had previously visited Greenland.
])
]

]


])
