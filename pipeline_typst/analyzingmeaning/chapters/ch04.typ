#import "../template.typ": *
#import "../refs.typ": *

== 真的逻辑 <sec:4>
#quotebox[
#set par(first-line-indent: 0pt)
*逻辑*，名词。依照人类误解的局限与无能，严格地进行思考和推理的艺术。逻辑的基础是三段论，它由一个大前提、一个小前提和一个结论组成——如下：

#table(columns: (auto, 1fr), align: (left + top, left + top), column-gutter: 1em, row-gutter: 0.4em,
  [大前提：], [六十个人完成一项工作的速度可以是一个人的六十倍。],
  [小前提：], [一个人可以在六十秒内挖好一个柱坑；因此，],
  [结论：], [六十个人可以在一秒内挖好一个柱坑。],
)

这可以称为算术三段论：在其中，通过结合逻辑与数学，我们获得了双重确定性，并且蒙受双重祝福。

#h(1fr)\[条目出自安布罗斯·比尔斯《魔鬼词典》，1911 年\]
]











=== 逻辑能为你做什么 <sec:4.1>
在#ref(<sec:1>, supplement: none)中我们提到，语义学家常把形式逻辑用作元语言，来表征人类语言中句子和其他表达的意义。本书大体上更强调散文式描写而不是形式化；我们会在第 #ref(<unit:4>, supplement: none) 编中较多使用逻辑记号，而在其他部分只是偶尔使用。不过，熟悉这种记号会有帮助，不仅为了本书，也为了帮助你阅读其他关于语义学的书籍和论文。

本章将介绍标准逻辑的一些基本符号和推理规则。在开始之前，或许有必要回答许多读者可能已经在问、而另一些读者在讨论深入之前也很可能会问的一个问题：我们为什么要做这件事？把英语（或萨摩亚语、马拉地语）句子翻译成逻辑公式，如何帮助我们理解它们的意义？

用形式逻辑表征自然语言的复杂性绝非易事，但以下是许多学者认为采用这种方法所需的努力值得的一些理由。第一，每一种人类语言都以歧义、模糊、修辞格等为特征。这些特征对交际目的来说实际上可能是一种优势，但它们使人们难以用英语（或萨摩亚语、马拉地语）对词和句子的意义作出精确而无歧义的描述。使用形式逻辑作为元语言可以避免其中大部分问题。

第二，我们在#ref(<sec:3>, supplement: none)中指出，衡量一个语义分析成功与否或是否充分的一种方式，是看它能否解释或预测句子之间的各种意义关系，如蕴涵、释义或不相容。逻辑是推理的科学。如果两个句子的意义可以表述为逻辑公式，逻辑就提供了非常精确的规则和方法来判定一个是否作为另一个的逻辑后承而成立（蕴涵），是否彼此互为逻辑后承（释义），或者两者是否逻辑上不一致，即不能同时为真（不相容）。

第三，通过把关于句子意义的假设表述为逻辑形式，然后运用逻辑推理规则看会得出什么推论，常常是有用的。例如，假设我们的分析预测某个句子应当意指 #en[p]，并假设我们能证明如果一个人相信 #en[p]，他在逻辑上就承诺相信 #en[q]。现在假设该语言的母语者觉得，断言所讨论的句子同时否认 #en[q] 并无不一致。逻辑推理与说话人直觉之间的这种不匹配，可能使我们有理由认为 #en[p] 终究不是该句子的正确意义。我们将在后面章节看到这类推理的例子。

第四，形式逻辑已被证明是建模组合性的非常强大的工具，即解释句子意义如何从其所含词的意义以及用来组合这些词的句法结构中预测出来。正如我们在#ref(<sec:1>, supplement: none)中指出的，这是语义分析的基本目标之一。我们将在第 #ref(<unit:4>, supplement: none) 编中略见其做法。

最后，形式逻辑是一个递归系统。这意味着相对少量的符号和规则可以用来构成无限多个不同的公式。任何用来描述人类语言句子意义的充分元语言都必须具有这一属性，因为（正如我们在#ref(<sec:1>, supplement: none)中指出的）原则上任何人类语言中能够产生的不同有意义句子的数量都没有上限。

为了说明这个系统的递归性质，让我们引入逻辑否定算子 $¬$“非”。否定算子与单个命题结合形成一个新命题。例如，如果我们令 #en[p] 表示命题“正在下雨”，那么 $¬ p$（读作“非 $p$”）就表示命题“没有下雨”。这个命题又可以再次与否定算子结合，形成新命题 $¬ (¬ p)$“并非没有下雨”。原则上用这种方式可以产生无限多个公式，不过在实践上，纯粹的厌烦大概是限制因素。

我们在第 #ref(<sec:4.2>, supplement: none) 节先简要讨论#sc[推理]以及逻辑帮助我们区分有效与无效推理模式的某些方式。第 #ref(<sec:4.3>, supplement: none) 节讨论#sc[命题逻辑]，它规定了把简单命题组合成复杂命题的方式。命题逻辑这部分的一个important事实是：命题逻辑的推理只取决于所涉命题的真值，而不取决于它们的意义。第 #ref(<sec:4.4>, supplement: none) 节讨论#sc[谓词逻辑]，它提供了一种方式，把个别实词的意义纳入考虑，并陈述由于 #en[all]、#en[some]、#en[none] 等量词词项的意义而产生的推理。

=== 有效的推理模式 <sec:4.2>
如果有人说 #en[Either Joe is crazy or he is lying, and he is not crazy]，并且我们相信说话人诚实且消息灵通，我们自然会得出结论：乔在说谎。这是#sc[推理]的一个例子：知道某个事实或某组事实为真，为我们提供了得出另一个事实也为真的充分依据。

逻辑是推理的科学。逻辑的一个重要目标是为我们直觉上知道正确的那些推理提供系统的说明，例如上一段提到的例子。在思考这类例子时，把每个#sc[前提]（构成推理基础的事实）和#sc[结论]（被推出的事实）都列出来是有帮助的，如 #exr("ex:4.1") 所示。对于更长、更复杂的推理链，同样的格式可以用来列出推理的每一步，从而提供结论为真的#sc[证明]。

#ex[

Premise 1: #en[Either Joe is crazy or he is lying.]#linebreak()
Premise 2: #en[Joe is not crazy].#linebreak()
#linebreak()#line(length: 100%, stroke: 0.6pt)#linebreak()
Conclusion: #en[Therefore,] #en[Joe is lying.]

]

正如我们将看到的，#exr("ex:4.1") 所例示的那类推理并不取决于“实词”（名词、动词、形容词等）的意义，而只取决于逻辑词的意义，在此例中是 #en[or] 和 #en[not]。命题逻辑，即第 #ref(<sec:4.3>, supplement: none) 节的主题，处理的就是这类模式。我们直觉上认为正确的另一些推理如 #exr("ex:4.2") 所示：

#ex[
#sublist[
#sub("a.", [
Premise 1: #en[All men are mortal.]#linebreak()
Premise 2: #en[Socrates is a man].#linebreak()
#linebreak()#line(length: 100%, stroke: 0.6pt)#linebreak()
Conclusion: #en[Therefore,] #en[Socrates is mortal.]
])
#sub("b.", [
Premise 1: #en[Arthur is a lawyer.]#linebreak()
Premise 2: #en[Arthur is honest].#linebreak()
#linebreak()#line(length: 100%, stroke: 0.6pt)#linebreak()
Conclusion: #en[Therefore,] #en[some (= at least one) lawyer is honest.]
])
]

]

#exr("ex:4.2") 所例示的推理显然有效，并且已经被研究和讨论了两千多年。但这些模式不能仅用命题逻辑来解释。同样，这些推理并不取决于“实词”（#en[mortal]、#en[lawyer]、#en[honest] 等）的意义。在这些例子中，推理来自#sc[量词] #en[all] 和 #en[some] 的意义。谓词逻辑，即第 #ref(<sec:4.4>, supplement: none) 节的主题，提供了处理这类情况的方式。

现在考虑 #exr("ex:4.3") 中的推理：

#ex[

Premise: #en[John killed the wasp.#linebreak()
]#linebreak()#line(length: 100%, stroke: 0.6pt)#linebreak()
Conclusion: #en[Therefore,] #en[the wasp died.]

]

这个推理不是由逻辑词或量词的意义决定的，而只由动词 #en[kill] 和 #en[die] 的意义决定。命题逻辑和谓词逻辑实际上都不处理这类推理。逻辑处理的是推理的一般模式或形式，而不是个别词的意义。不过，谓词逻辑提供了一种记号，用来表示每个命题内实词的意义，从而为我们提供了一种表达词汇蕴涵的方式（例如 #en[kill] 蕴涵 #en[die]；参见第 #ref(<sec:7>, supplement: none) 章）。

重要的是要记住，一个有效的推理形式（本身）并不保证结论为真。例如，#exr("ex:4.4") 中的两个推理都使用了第 #ref(<sec:4.3.2>, supplement: none) 节讨论的一种有效模式，称为 #sc[modus tollens] “否定后件式”（method of rejecting/denying）：

#ex[
#sublist[
#sub("a.", [
Premise 1: #en[If dolphins are fish, they are cold-blooded.]#linebreak()
Premise 2: #en[Dolphins are not cold-blooded].#linebreak()
#linebreak()#line(length: 100%, stroke: 0.6pt)#linebreak()
Conclusion: #en[Dolphins are not fish].
])
#sub("b.", [
Premise 1: #en[If salmon are fish, they are cold-blooded.]#linebreak()
Premise 2: #en[Salmon are not cold-blooded].#linebreak()
#linebreak()#line(length: 100%, stroke: 0.6pt)#linebreak()
Conclusion: #en[Salmon are not fish].
])
]

]

尽管这两个例子使用同样的逻辑，结果却不同：（#exr("ex:4.4")a）得出真结论，而（#exr("ex:4.4")b）得出假结论。显然，这一差异与各自使用的前提密切相关：（#exr("ex:4.4")b）从一个假前提出发，即 #en[Salmon are not cold-blooded]。有效的推理如果前提为真就保证结论为真，但如果一个或多个前提为假，就没有保证。

例（#exr("ex:4.4")b）表明，假结论并不必然意味着推理无效。反过来，真结论也不必然意味着推理有效。#exr("ex:4.5") 中的例子都使用了一种称为“肯定前件”的无效推理形式。这实际上是一种常见的#sc[谬误]，即人们常常仍会试图用来支持论证的无效推理模式。现在，（#exr("ex:4.5")a）中的结论为真，但这个陈述（#en[Crocodiles are not warm-blooded]）的真并不表明推理有效。这仅仅是一个巧合：在我们的世界里，鳄鱼恰好是冷血的。很容易设想一个与我们的世界略有不同的世界，在那里鳄鱼和其他爬行动物是温血的。在那种语境中，同样的推理会导致假结论。这表明该结论并非对所有前提为真的语境都是必然真理。

#ex[
#sublist[
#sub("a.", [
Premise 1: #en[If crocodiles are mammals, they are warm-blooded.]#linebreak()
Premise 1: #en[Crocodiles are not mammals.]#linebreak()
#linebreak()#line(length: 100%, stroke: 0.6pt)#linebreak()
Conclusion: #en[Crocodiles are not warm-blooded.]
])
#sub("b.", [
Premise 1: #en[If bats are birds, then they have wings.]#linebreak()
Premise 2: #en[Bats are not birds.]#linebreak()
#linebreak()#line(length: 100%, stroke: 0.6pt)#linebreak()
Conclusion: #en[Bats do not have wings.]
])
] 
]

证明这种推理模式无效的另一种方法，是在保持相同逻辑结构的同时替换实词，如（#exr("ex:4.5")b）所示。在这个例子中，尽管两个前提都为真，结论却为假，表明该推理的逻辑结构无效。

我们说过，逻辑的一个重要目标是为我们直觉上知道正确的那些推理提供系统说明。此外，逻辑至少可以在两个重要方面帮助我们超越直觉。第一，它提供了一种分析非常复杂论证的方法，对这类论证我们的直觉无法给出可靠判断。第二，我们的直觉推理有时可能基于实际上无效的推理模式。逻辑提供了一种客观方法来区分有效与无效的推理模式，并提供了一种证明哪些模式属于哪一类型的方法。我们现在开始概览逻辑两个主要分支所使用的基本记号和概念，先从命题逻辑开始。

=== 命题逻辑 <sec:4.3>
==== 命题算子 <sec:4.3.1>
在第 #ref(<sec:4.1>, supplement: none) 节中，我们引入了逻辑否定算子“¬”。（它的另一个符号是波浪号“~”；因此在逻辑记号中，“非 $p$”可以写作 $¬ p$ 或 ~#en[p]。）逻辑否定被称为“一位”算子，因为它与单个命题结合形成一个新命题。命题逻辑的其他基本算子被称为“二位”算子，因为它们用来组合两个命题形成一个新复合命题。基本的二位算子包括 $∧$“且”、$∨$“或”，以及#sc[材料蕴涵]算子 $→$（一般读作“如果……那么……”）。如果 #en[p] 和 #en[q] 是合式命题，那么公式 $p ∧ q$“$p$ 且 $q$”、$p ∨ q$“$p$ 或 $q$”以及 $p → q$“如果 $p$，（那么）$q$”也都是合式命题。（这些公式中的 #en[p] 和 #en[q] 是代表命题的#sc[变项]。）

这里需要提醒一句。在读出逻辑公式时，为了方便，我们用 #en[not]、#en[and]、#en[or] 和 #en[if] 这些英语词来读逻辑算子；但我们不能假定这些英语词的意义与相应算子的意义完全相同。结果这成了一个有趣且有些争议的问题，我们将在第 #ref(<sec:9>, supplement: none) 章和第 #ref(<sec:19>, supplement: none) 章回到它。就本章而言，为了引入逻辑记号本身，我们把英语词用作逻辑算子的简单翻译对应词；但读者应当记住，这个问题还有更多可说的，我们将在后面章节中谈一些。

这四个算子决定了它们所构成的复合命题的“句法”。例如，它们规定 $¬ p$ 和 $p ∧ q$ 是合式公式，而 $p¬$ 和 $p q∧$ 不是。这些算子还决定了这些复合命题意义的某些方面，特别是它们的真值。例如，如果被告知命题 #en[p] 在给定情境中为真，我们就能确信其否定（$¬ p$）在该情境中为假。反过来，如果 #en[p] 在给定情境中为假，我们知道其否定（$¬ p$）在该情境中必定为真。我们不需要知道 #en[p] 实际意味着什么就能作出这些预测；我们只需要知道它的真值。

其他算子也仅根据与之结合的各命题的真值来规定它们所形成的复合命题的真值。因此，这些算子的意义（即它们对命题意义的贡献）可以完全用真值来规定。当我们说 #en[p] 和 $¬ p$ 在任何可能情境中都必须具有相反的真值时，我们就给出了否定算子的定义；不需要知道 #en[p] 的具体意义。表示这类定义的一种常见方式是使用#sc[真值表]，如 #exr("ex:4.6") 中的那样。该表说明：只要 #en[p] 为真（#text(font: ("Noto Sans SC", "Arial"))[T]），#en[not p] 就必定为假（#text(font: ("Noto Sans SC", "Arial"))[F]）；只要 #en[p] 为假，#en[not p] 就必定为真。

#ex[
 

#table(columns: 2, align: center + horizon, inset: (x: 5pt, y: 3.2pt), stroke: none, table.hline(stroke: 0.5pt), [p], [$¬$p], table.hline(stroke: 0.5pt), [T], [F], [F], [T])

]

同样，算子 $∧$“且”可以由 #exr("ex:4.7") 中的真值表来定义。该表说明：$p ∧ q$（有时也写作 #en[p]\&#en[q]）当且仅当 #en[p] 和 #en[q] 都为真时为真，在其他所有情况下为假。

#ex[
 

#table(columns: 3, align: center + horizon, inset: (x: 5pt, y: 3.2pt), stroke: none, table.hline(stroke: 0.5pt), [p], [q], [p $∧$ q], table.hline(stroke: 0.5pt), [ T], [ T], [ T], [ T], [ F], [ F], [ F], [ T], [ F], [ F], [ F], [ F])

]

同样，复合命题的真值不取决于其所含较简单命题的意义，而只取决于它们的真值以及 #en[$∧$] 的意义。不过，我们可以给变项赋予任意意义，以说明该算子的功能。例如，假设 #en[p] 表示命题“正在下雨”，#en[q] 表示命题“正在刮北风”。那么公式 $p ∧ q$ 就表示命题“正在下雨并且正在刮北风”。#exr("ex:4.7") 中的真值表预测：只有当说话时既有北风又伴有雨，这个命题才为真；如果天气在这两方面中任何一方面不同，它都为假。这一预测似乎与作为英语说话人的我们的直觉相符。我们可以想象有人对我们说 #en[It is raining and the north wind is blowing]。只要当时有北风伴有雨，我们就认为说话人说的是真话；否则就认为他说的是假话。

算子 $∨$“或”由 #exr("ex:4.8") 中的真值表定义。该表说明：#en[p]$∨$#en[q] 在 #en[p] 为真或 #en[q] 为真时为真；只有当 #en[p] 和 #en[q] 都为假时才为假。注意标准逻辑中的这个 #en[or] 是#sc[相容的] #en[or]，对应于英语短语 #en[and/or]，因为它包括 #en[p] 和 #en[q] 都为真的情况。例如，假设 #en[p] 表示命题“正在下雨”，#en[q] 表示命题“正在下雪”。想象一位气象学家看着雷达显示屏，根据所见说：“正在下雨或者正在下雪。”如果说话时正在下雨，或正在下雪，或两件事同时发生，这个陈述都为真。（最后一种可能性很少见，但并非不可能。）

#ex[
 

#table(columns: 3, align: center + horizon, inset: (x: 5pt, y: 3.2pt), stroke: none, table.hline(stroke: 0.5pt), [p], [q], [p $∨$ q], table.hline(stroke: 0.5pt), [ T], [ T], [ T], [ T], [ F], [ T], [ F], [ T], [ T], [ F], [ F], [ F])

]

在英语口语中，我们常用 #en[or] 表示“要么……要么……但不同时”。例如，当我们问“你想喝白葡萄酒还是红葡萄酒？”时，通常想表达的就是这种用法。表 #exr("ex:4.9") 说明了我们如何定义 #en[or] 的这个#sc[排斥]“意义”，这里缩写为 #en[XOR]。该表说明：#en[p XOR q] 在 #en[p] 或 #en[q] 之一为真但不同时为真时为真；只要 #en[p] 和 #en[q] 具有相同真值，它就为假。（我们将在第 #ref(<sec:9>, supplement: none) 章回到是否应该认为英语词 #en[or] 具有两个不同涵义的问题。）

#ex[
 

#table(columns: 3, align: center + horizon, inset: (x: 5pt, y: 3.2pt), stroke: none, table.hline(stroke: 0.5pt), [p], [q], [p #text(font: ("Noto Sans SC", "Arial"))[XOR] q], table.hline(stroke: 0.5pt), [ T], [ T], [ F], [ T], [ F], [ T], [ F], [ T], [ T], [ F], [ F], [ F])

]

#sc[材料蕴涵]算子（$→$）由 #exr("ex:4.10") 中的真值表定义。（公式 $p → q$ 可以读作 #en[if p (then) q]、#en[p only if q] 或 #en[q if p]。）真值表说明：$p → q$ 仅在 #en[p] 为真而 #en[q] 为假时为假；在其他所有情况下为真。

#ex[
 

#table(columns: 3, align: center + horizon, inset: (x: 5pt, y: 3.2pt), stroke: none, table.hline(stroke: 0.5pt), [p], [q], [p $→$ q], table.hline(stroke: 0.5pt), [ T], [ T], [ T], [ T], [ F], [ F], [ F], [ T], [ T], [ F], [ F], [ T])

]

为了直观理解这个定义的含义，假设一位母亲对孩子们说 #en[If it rains this afternoon, I will take you to a movie]。在什么情况下这位母亲会被认为说了假话？在应用真值表时，我们令 #en[p] 表示 #en[it rains this afternoon]，#en[q] 表示 #en[I will take you to a movie]。现在假设没有下雨。那么 #en[p] 为假，无论这家人是否去看电影，没有人会指责母亲说谎或违背诺言；这正是真值表所预测的。如果下雨了，那么 #en[p] 为真；如果母亲带孩子们去看电影，她就说了真话。只有当下雨了但母亲没有带孩子们去看电影时，她的陈述才会被认为是假的。这又正是真值表所预测的。（事实证明，标准逻辑的材料蕴涵算子并不总是符合我们对英语 #en[if] 的直觉，我们将在第 #ref(<sec:19>, supplement: none) 章对此作更多讨论。）

为方便起见，我们在这里再引入一个算子，称为#sc[双条件]算子（$↔$）。公式 $p↔ q$（读作“p 当且仅当 q”）是（$p→ q$）$∧$（$q→ p$）的简写或缩写。双条件算子由 #exr("ex:4.11") 中的真值表定义：

#ex[
 

#table(columns: 3, align: center + horizon, inset: (x: 5pt, y: 3.2pt), stroke: none, table.hline(stroke: 0.5pt), [p], [q], [p $↔ $ q], table.hline(stroke: 0.5pt), [ T], [ T], [ T], [ T], [ F], [ F], [ F], [ T], [ F], [ F], [ F], [ T])

]

该表说明：$p↔ q$ 当且仅当 #en[p] 和 #en[q] 具有相同真值时为真。假设前一个例子中的母亲说 #en[I will take you to a movie if and only if it rains this afternoon]。如果没有下雨但她还是带孩子们去看了电影，真值表说明她说了假话。这一预测在语言上似乎是正确的，尽管在这种情况下她的孩子们很可能会原谅她。

介绍了命题逻辑的基本算子之后，让我们看看如何用它们来识别某些类型的重言式和矛盾式，并说明命题之间的某些意义关系（蕴涵、释义和不相容），即那些仅由逻辑结构造成的关系。

==== 意义关系与推理规则 <sec:4.3.2>
除了用真值表定义逻辑算子之外，我们还可以用它们来评价更复杂的逻辑公式。先看一个非常简单的例子：公式 $p∨ (¬ p)$ 表示像 #en[Either you will graduate or you will not graduate] 这样的句子的逻辑结构。这类句子显然是重言式，我们可以用真值表来说明为什么。我们先把基本命题（#en[p]）放在左列顶端，把要证明的公式（$p∨ (¬ p)$）放在最后一列（最右列）顶端，如（#exr("ex:4.12")a）所示。我们还可以在左列中填入 #en[p] 的所有可能真值。

#ex[
#sublist[
#sub("a.", [
 
#table(columns: 3, align: center + horizon, inset: (x: 5pt, y: 3.2pt), stroke: none, table.hline(stroke: 0.5pt), [p], [], [p$∨$(¬p)], table.hline(stroke: 0.5pt), [ T], [], [], [ F], [], [])

])
] 
]

我们要证明的命题（$p∨ (¬ p)$）是一个 #en[or] 语句；也就是说，最高的算子是 $∨$。由 $∨$ 连接的两个命题是 #en[p] 和 $¬ p$。我们已经有一列表示 #en[p] 的真值，所以下一步是为 $¬ p$ 的相应真值创建一列，如（#exr("ex:4.12")b）所示。

#ex[

#sublist[
#sub("a.", [
#table(columns: 3, align: center + horizon, inset: (x: 5pt, y: 3.2pt), stroke: none, table.hline(stroke: 0.5pt), [p], [¬p], [p$∨$(¬p)], table.hline(stroke: 0.5pt), [ T], [ F], [], [ F], [ T], [])
])
]

]

证明的最后一步，是用定义 #en[$∨$] 算子的 #exr("ex:4.8") 中的真值表来计算命题 $p∨ (¬ p)$ 的可能真值。结果如（#exr("ex:4.12")c）所示。

#ex[

#sublist[
#sub("a.", [
#table(columns: 3, align: center + horizon, inset: (x: 5pt, y: 3.2pt), stroke: none, table.hline(stroke: 0.5pt), [p], [¬p], [p$∨$(¬p)], table.hline(stroke: 0.5pt), [ T], [ F], [ T], [ F], [ T], [ T])
])
]
 

]

注意最右列的两个单元格都包含 T。这意味着该公式在任何情况下都为真；换言之，它是一个重言式。这个重言式的真完全不取决于 #en[p] 的意义，而只取决于逻辑算子 $∨$ 和 ¬ 的定义。仅因其逻辑结构而必然为真的命题（无论其所含词的意义如何），有时被称为“逻辑真”。

假设我们把前一个例子中的 #en[or] 换成 #en[and]。这会产生公式 $p∧(¬ p)$，它对应于像 #en[You will graduate and you will not graduate] 这样的句子的逻辑结构。很难想象这样的句子会在什么语境中为真，利用 #exr("ex:4.13") 中的真值表我们可以说明为什么这不可能。这类句子是矛盾式；在任何可能情况下它们都不为真，这反映在最右列的两个单元格都包含 F。

#ex[
 

#table(columns: 4, align: center + horizon, inset: (x: 5pt, y: 3.2pt), stroke: none, table.hline(stroke: 0.5pt), [p], [¬p], [p$∧$(¬p)], [], table.hline(stroke: 0.5pt), [ T], [], [ F], [], [ F], [], [ F], [], [ T], [], [ F], [])

]

现在考虑一个稍微复杂的例子：$((p∨ q) ∧ (¬ p)) → q$。为了构造能评价这个公式的真值表，我们先在左侧各列（1 和 2）放入基本命题 #en[p] 和 #en[q]。把要证明的完整公式放在最右列（6）。我们为完整公式的每个组成部分引入一列，并从左到右为每个单元格计算真值，如 #exr("ex:4.14") 所示。首先，用第 1、2 列根据 $∨$ 的真值表构造第 3 列。接着，由第 1 列计算第 4 列。用第 3、4 列根据 $∧$ 的真值表构造第 5 列。最后，用第 2、5 列根据 $→$ 的真值表构造第 6 列。

#ex[

#table(columns: 6, align: center + horizon, inset: (x: 5pt, y: 3.2pt), stroke: none, table.hline(stroke: 0.5pt), [1], [2], [3], [4], [5], [6], [p], [q], [p$∨$q], [¬p], [(p$∨$q)$∧$¬p], [((p$∨$q)$∧$¬p) $→$ q], table.hline(stroke: 0.5pt), [ T], [ T], [ T], [ F], [ F], [ T], [ T], [ F], [ T], [ F], [ F], [ T], [ F], [ T], [ T], [ T], [ T], [ T], [ F], [ F], [ F], [ T], [ F], [ T])

]

注意最右列的每个单元格都包含 T。这意味着该公式在任何情况下都为真；换言之，它是一个重言式。此外，这个重言式的真完全不取决于 #en[p] 和 #en[q] 的意义，而只取决于逻辑算子的定义。这个重言式预测：只要形如 $((p∨ q) ∧ (¬ p))$ 的命题为真，命题 #en[q] 也必定为真。例如，它解释了为什么第 #ref(<sec:4.2>, supplement: none) 节开头引用的句子（#en[Either Joe is crazy or he is lying, and he is not crazy]）必定蕴涵 #en[Joe is lying]。对于任何具有相同逻辑结构的其他句子对，也会成立类似的蕴涵关系。

如上所述，通过把公式“翻译”成英语或其他人类语言（即用表达命题的句子替换变项 #en[p] 和 #en[q]），来检验逻辑形式体系的预测是否符合我们作为说话人的直觉，是有帮助的。我们在第 #ref(<sec:4.2>, supplement: none) 节开头指出，当我们听到句子 #en[Either Joe is crazy or he is lying, and he is not crazy] 时，似乎会自动而不费力地得出 #en[Joe is lying] 的结论。处理像 $((p∨ q) ∧ (¬ p))$ 这样的公式需要多费一点力气，但 #exr("ex:4.14") 中的表表明，这个公式的逻辑蕴涵符合我们对相应句子的直觉。

现在考虑双条件公式 $(p∨ q) ↔ ¬((¬ p) ∧ (¬ q))$。使用上面概述的程序，我们可以构造 #exr("ex:4.15") 中的真值表。首先，用第 1、2 列根据 #en[$∨$] 的真值表构造第 3 列。接着，用第 4、5 列根据 #en[$∧$] 的真值表构造第 6 列。第 7 列由第 6 列计算，最后用第 3、7 列根据 $↔$ 的真值表构造第 8 列。

#ex[

#table(columns: 8, align: center + horizon, inset: (x: 5pt, y: 3.2pt), stroke: none, table.hline(stroke: 0.5pt), [1], [2], [3], [4], [5], [6], [7], [8], [p], [q], [p$∨$q], [¬p], [¬q], [(¬p)$∧$(¬q)], [¬((¬p)$∧$(¬q))], [(p$∨$q) $↔ $ ¬((¬p) $∧$ (¬q))], table.hline(stroke: 0.5pt), [ T], [ T], [ T], [ F], [ F], [ F], [ T], [ T], [ T], [ F], [ T], [ F], [ T], [ F], [ T], [ T], [ F], [ T], [ T], [ T], [ F], [ F], [ T], [ T], [ F], [ F], [ F], [ T], [ T], [ T], [ F], [ T])

]

我们再次看到最右列的每个单元格都包含 T，这意味着该公式仅因其逻辑形式就必定总是为真。这个公式中的双条件算子表达相互蕴涵，即释义关系。这个公式解释了为什么句子 #en[Either he is crazy or he is lying] 必定总是与 #en[It is not the case that he is both not crazy and not lying] 具有相同真值。前一个句子是后一个句子的释义，仅仅是因为所涉及的逻辑结构。

正如我们在前面一章指出的，重言式不太提供信息，因为它们没有对世界作出任何声称。但正因如此，这些逻辑重言式可以非常有用，因为它们定义了逻辑上有效的推理规则。少数重言式作为推理规则如此著名，以至于被赋予了拉丁语名称。其中之一称为 #sc[modus ponens] “肯定前件式”（method of positing/affirming），也称为“affirming the antecedent”：$((p→ q) ∧ p) → q$。这个重言式的证明在 #exr("ex:4.16") 中给出。

#ex[
 

#table(columns: 5, align: center + horizon, inset: (x: 5pt, y: 3.2pt), stroke: none, table.hline(stroke: 0.5pt), [p], [q], [p $→$ q], [(p $→$ q) $∧$ p], [((p $→$ q) $∧$ p) $→$ q], table.hline(stroke: 0.5pt), [ T], [ T], [ T], [ T], [ T], [ T], [ F], [ F], [ F], [ T], [ F], [ T], [ T], [ F], [ T], [ F], [ F], [ T], [ F], [ T])

]

肯定前件式定义了从条件陈述中导出推理的有效方式之一。它说：如果我们知道 $p→ q$ 为真，并且还知道或假定 #en[p] 为真，那么推出 #en[q] 为真是有效的。这种推理模式的一个例示在 #exr("ex:4.17") 中作为#sc[三段论]给出。



#ex[

Premise 1: #en[If John is Estonian, he will like this book.]   #h(1fr) ($p→ q$)
Premise 2: #en[John is Estonian].    #h(1fr) ($p$)
#linebreak()#line(length: 100%, stroke: 0.6pt)#linebreak()
Conclusion: #en[He will like this book].   #h(1fr) ($q$)

]

正如我们在第 #ref(<sec:4.2>, supplement: none) 节指出的，肯定前件式保证推理有效，但不保证结论为真。结论的可靠程度只取决于我们开始时所持的前提。假设在这个例子中，事实是约翰是爱沙尼亚人但讨厌这本书。这并不反驳肯定前件式的规则；相反，它通过提供一个反例表明第一个前提是假的。

从条件陈述中导出推理的另一条有效规则是 #sc[modus tollens] “否定后件式”（method of rejecting/denying），也称为“denying the consequent”：$((p→ q) ∧ ¬ q) → ¬ p$。这条规则在上面的例（#exr("ex:4.4")a）中已作说明，这里重复为 #exr("ex:4.18")。它说：如果我们知道 $p→ q$ 为真，并且还知道或假定 #en[q] 为假，那么推出 #en[p] 也为假是有效的。



#ex[

Premise 1: #en[If dolphins are fish, they are cold-blooded.] #h(1fr) ($p→ q$)
Premise 2: #en[Dolphins are not cold-blooded].   #h(1fr) ($¬ q$)
#linebreak()#line(length: 100%, stroke: 0.6pt)#linebreak()
Conclusion: #en[Dolphins are not fish].   #h(1fr) ($¬ p$)

]

我们在 #exr("ex:4.14") 中证明的重言式称为#sc[析取三段论]：$((p∨ q) ∧ (¬ p)) → q$。#exr("ex:4.19") 提供了说明这种推理模式的另一个例子。

#ex[

Premise 1: #en[Dolphins are either fish or mammals].  #h(1fr) ($p∨ q$)
Premise 2: #en[Dolphins are not fish].  #h(1fr) ($¬ p$)
#linebreak()#line(length: 100%, stroke: 0.6pt)#linebreak()
Conclusion: #en[Dolphins are mammals].   #h(1fr) (q)

]

最后，称为#sc[假言三段论]的重言式在 #exr("ex:4.20") 中给出。

#ex[

$((p→ q) ∧ (q→ r)) → (p→ r)$#linebreak()
Premise 1: #en[If Mickey is a rodent, he is a mammal].  #h(1fr) ($p→ q$)
Premise 2: #en[If Mickey is a mammal, he is warm-blooded].  #h(1fr) ($q→ r$)
#linebreak()#line(length: 100%, stroke: 0.6pt)#linebreak()
Conclusion: #en[If Mickey is a rodent, he is warm-blooded].  #h(1fr) ($p→ r$)

]

本节概述的命题逻辑是语义分析逻辑元语言的重要部分，但它自身并不充分，因为它只关心真值。我们需要一种超越 #en[p] 和 #en[q] 的方式，来表示我们所处理的基本命题的实际意义。#sc[谓词逻辑]提供了一种把词义信息纳入逻辑表达的方式。

=== 谓词逻辑 <sec:4.4>
考虑 #exr("ex:4.22") 中的简单句子：

#ex[
#sublist[
#sub("a.", [
John is hungry.#linebreak()
])
#sub("b.", [
Mary snores.#linebreak()
])
#sub("c.", [
John loves Mary.#linebreak()
])
#sub("d.", [
Mary slapped John.
])
]

]

这些句子中的每一个都描述一种属性、事件或关系。决定正在描述何种属性、事件或关系的那部分意义称为#sc[谓词]。#en[hungry]、#en[snores]、#en[loves] 和 #en[slapped] 这些词表达了这些例子中的谓词。被声称具有该属性或关系的个体（这些例子中的 #en[John] 和 #en[Mary]）称为#sc[论元]。正如从例 #exr("ex:4.22") 中看到的，不同谓词需要不同数量的论元：#en[hungry] 和 #en[snore] 只需要一个，#en[love] 和 #en[slap] 需要两个。当一个谓词被断言对正确数量的论元为真时，结果就是一个合式命题，即关于世界的、原则上可以被赋予真值 T 或 F 的声称。

在我们的逻辑记号中，我们把谓词写成大写字母（以区别于普通英语词），并且不带屈折形态。我们遵循用首字母小写来表示专名的常见做法。对于需要两个论元的谓词，施事或经历者通常列在前面。因此简单句 #en[John is hungry] 会被翻译成逻辑元语言中的 $"HUNGRY"(j)$，而句子 #en[John loves Mary] 会被翻译成 $"LOVE"(j,m)$。#exr("ex:4.23") 给出了一些额外的例子。

#ex[

#table(columns: 3, align: center + horizon, inset: (x: 5pt, y: 3.2pt), stroke: none, [a.], [#en[Henry VIII snores.]], [$"SNORE"(h)$], [b.], [#en[Socrates is a man.]], [$"MAN"(s)$], [c.], [#en[Napoleon is near Paris.]], [$"NEAR"(n,p)$], [d.], [#en[Abraham Lincoln admired Queen Victoria.]], [$"ADMIRE"(a,v)$], [e.], [#en[Jocasta is Oedipus’ mother].], [$"MOTHER_OF"(j,o)$], [f.], [#en[Abraham Lincoln was tall and homely.]], [$"TALL"(a) ∧ "HOMELY"(a)$], [g.], [#en[Abraham Lincoln was a tall man.]], [$"TALL"(a) ∧ "MAN"(a)$], [h.], [#en[Joe is neither honest nor competent].], [$¬ ("HONEST"(j) ∨ "COMPETENT"(j))$])

]

正如这些例子所示，语义谓词在语法上可以由动词、形容词、普通名词甚至介词来表达。它们可以出现在动词短语中，也可以作为名词短语内的修饰语，如（#exr("ex:4.23")g）所示。#footnote[VP = 动词短语，即动词加上其非主语论元。NP = 名词短语。]

我们已经看到了一位谓词和二位谓词的例子；还有带三个论元的谓词，例如 #en[give]、#en[show]、#en[offer]、#en[send] 等。有些谓词，包括 #en[say]、#en[think]、#en[believe]、#en[wants] 等动词，可以带命题作为论元：

#ex[

#table(columns: 3, align: center + horizon, inset: (x: 5pt, y: 3.2pt), stroke: none, [a.], [#en[Henry thinks that Anne is beautiful.]], [$"THINK"(h, "BEAUTIFUL"(a))$], [b.], [#en[Susan wants to marry Ringo.]], [$"WANT"(s, "MARRY"(s,r))$])

]

==== 量词（初步介绍） <sec:4.4.1>
例（#exr("ex:4.22")–#exr("ex:4.24")）中的所有谓词都以专名作为论元。当然，我们还需要能够表示其他种类的论元。我们将在后面章节更详细地讨论这个问题，但作为简要介绍，让我们考虑 #exr("ex:4.25") 中的主语名词短语：

#ex[
#sublist[
#sub("a.", [
#en[All students] are weary.#linebreak()
])
#sub("b.", [
#en[Some men] snore.#linebreak()
])
#sub("c.", [
#en[No crocodile] is warm-blooded.
])
]

]

#exr("ex:4.25") 中的斜体短语是“量化”名词短语的例子；它们含有一种称为#sc[量词]的特殊限定词。句子（#exr("ex:4.25")a）作出全称概括。它说：如果你在论域中选取任何碰巧是学生的东西，那个东西也会疲倦。注意短语 #en[all students] 并不指称任何特定个体或个体集合；这就是为什么我们在第 #ref(<sec:2>, supplement: none) 章说量化名词短语通常不是指称表达式。相反，这个短语似乎表达了一种推理：如果某个给定的事物是学生，那么它也具有句子其余部分所表达的属性。

句子（#exr("ex:4.25")b）作出存在声称。它说：论域中至少存在一个东西既是男人又打鼾。实际上，这个句子说的是至少存在两个这样的东西，但这不是 #en[some] 意义的一部分；它来自名词 #en[men] 是复数这一事实。（我们可以通过比较（#exr("ex:4.26")a）与（#exr("ex:4.26")b）来说明这一点。）#en[Some] 仅仅意味着论域中存在某个具有两个所述属性的东西（例如是男人并且打鼾）。句子（#exr("ex:4.25")c）是一个否定存在陈述。它说：论域中不存在任何既是鳄鱼又是温血的东西。

#ex[
#sublist[
#sub("a.", [
#en[Some guy] in the back row was snoring.  (at least one)#linebreak()
])
#sub("b.", [
#en[Some guys] in the back row were snoring.  (at least two)
])
]

]

标准谓词逻辑使用两个量词符号：全称量词 ${∀}$ 和存在量词 ${∃}$。正如 #exr("ex:4.27") 中的数学例子所示，这些量词符号必须引入一个#sc[变项]，这个变项被称为被该量词#sc[约束]。字母 #en[x]、#en[y] 或 #en[z] 通常用作表示个体的变项。（我们可以把“$∀ x$”读作“对所有个体 $x$”，把“$∃ x$”读作“存在一个或多个个体 $x$”。）

#ex[
#sublist[
#sub("a.", [
Universal quantifier:#linebreak()
$∀ x[x+x = 2x]$
])
#sub("b.", [
Existential quantifier:#linebreak()
$∃ y[y+4 = y/3]$
])
] 
]

量词词项必须相对于当前论域来解释，即当前可供讨论的个体集合。例如，为了判定像 #en[All students are female] 或 #en[No student is wealthy] 这样的句子是否为真，我们需要知道当前相关的论域是什么。如果我们讨论的是一所为经济困难女生设立的中学，这两个陈述都为真。在其他语境中，这两个陈述中的一个或两个都可能为假。

同样，被逻辑量词符号之一约束的变项被假定为当前相关#sc[全集]的成员，即当前可供考虑的所有元素的集合。#footnote[#sc[全集]的概念将在#ref(<sec:13>, supplement: none)中进一步讨论。] 在数学语境中，全集常常是某一特定数类，例如整数或实数。为了评价涉及量词符号的命题，如 #exr("ex:4.27") 中的那些，必须指定全集或从语境中假定它。

被量词约束的变项并不指称特定个体或实体，而是允许在全集内任意选取任何个体或实体。一旦给某个变项赋予一个特定值，同一个赋值就被理解为在该量词的#sc[辖域]内该变项的所有出现处都成立。（量词的辖域是该量词起作用的范围。在 #exr("ex:4.27") 使用的格式中，这对应于方括号内的材料。）例如，如果我们假定 #exr("ex:4.27") 中的全集是所有实数的集合，那么（#exr("ex:4.27")a）可以解释为：“任取一个实数。如果你把这个数加到它自身上，其和将等于该数乘以二。”（#exr("ex:4.27")b）中的等式可以解释为：“存在某个实数，当它加上四时，将等于同一个数除以三的商。”

一个未受约束（或“自由”）的变项，即不是由量词引入的或出现在其量词辖域之外的变项，其值是不确定的。#exr("ex:4.28") 中的变项未受约束，因此它们所在的等式既不为真也不为假；在给每个变项赋值之前，它们没有对世界作出任何声称。（相比之下，变量受约束的 #exr("ex:4.27") 中的两个等式都可以证明为真。）当然，解 #exr("ex:4.28") 中的等式相当容易，即找出必须赋予每个变项以使等式为真的值。但在赋予某个值之前，无法确定这些等式的真值。

#ex[
#sublist[
#sub("a.", [
$x-7 = 4x$#linebreak()
])
#sub("b.", [
$y+2z = 51$
])
]

]

同样的道理也适用于出现在逻辑公式中的变项。含有未受约束变项的命题称为#sc[开放命题]。除非提供某种机制为未受约束变项赋值，否则这样的命题不能被赋予真值。

全称量词符号和存在量词符号使我们能够把 #exr("ex:4.25") 中的句子翻译成逻辑记号，如 #exr("ex:4.29") 所示。（我们暂时忽略 #en[some] 与单数名词和复数名词在解释上的差异。）

#ex[
#sublist[
#sub("a.", [
Universal quantifier: #en[All students are weary.]#linebreak()
$∀ x ["STUDENT"(x) → "WEARY"(x)]$
])
#sub("b.", [
Existential quantifier: #en[Some men snore.]#linebreak()
$∃ x["MAN"(x) ∧ "SNORE"(x)]$
])
#sub("c.", [
Negative Existential: #en[No crocodile is warm-blooded.]#linebreak()
$¬∃ x["CROCODILE"(x) ∧ "WARM-BLOODED"(x)]$
])
] 
]

注意 #en[all] 的翻译方式不同于 #en[some] 或 #en[no]。全称量词与材料蕴涵（$→$）配对，而存在量词引入一个 #en[and] 陈述。我们将在第 #ref(<unit:4>, supplement: none) 编更详细地讨论这一差异的原因，但根本问题在于：我们希望逻辑翻译与它所代表的英语句子具有相同的解释。我们可以把（#exr("ex:4.29")a）中的公式大致解释如下：“在论域中选取某个东西。我们暂时把那个东西称为‘$x$’。$x$ 是学生吗？如果是，那么 $x$ 也会疲倦。”这个冗长的释义似乎描述了与原句 #en[All students are weary] 相同的事态。然而，如果我们把 $→$ 换成 $∧$，就得到 #exr("ex:4.30") 中的公式，它的意思大不相同。

#ex[

$∀ x["STUDENT"(x) ∧ "WEARY"(x)]$#linebreak()
‘Everything in the universe of discourse is a student and is weary.’

]

到目前为止，我们只考虑了作为主语名词短语出现的量词短语，但当然它们也可以出现在其他句法位置。当我们把含有量化名词短语的句子翻译成逻辑记号时，量词总是位于它所管辖的命题的开头，即使量化名词短语充当直接宾语、旁格论元等。 #exr("ex:4.31") 给出了一些例子。注意不定名词短语常被翻译为存在量词，如（#exr("ex:4.31")b–c）所示。

#ex[
#sublist[
#sub("a.", [
#en[John loves all girls.]#linebreak()
  $∀ x["GIRL"(x) → "LOVE"(j,x)]$#linebreak()
])
#sub("b.", [
#en[Susan has married a cowboy.]#linebreak()
  $∃ x["COWBOY"(x) ∧ "MARRY"(s,x)]$#linebreak()
])
#sub("c.", [
#en[Ringo lives in a yellow submarine].#linebreak()
  $∃ x["YELLOW"(x) ∧ "SUBMARINE"(x) ∧ "LIVE_IN"(r,x)]$
])
]

]

上面例 #exr("ex:4.2") 中观察到的推理模式说明了支配量词使用的两条基本原则。第一条原则称为#sc[全称例示]，它指出：对某一类别的所有成员都为真的任何东西，对该类别的任何特定成员都为真。正是这条原则许可了（#exr("ex:4.2")a）中所示的推理，这里重复为（#exr("ex:4.32")a）。第二条原则称为#sc[存在概括]，它许可了（#exr("ex:4.2")b）中所示的推理，这里重复为（#exr("ex:4.32")b）。



#ex[
#sublist[
#sub("a.", [
#en[All men are mortal.]  #h(1fr) $∀ x["MAN"(x) → "MORTAL"(x)]$
#en[Socrates is a man].        #h(1fr) $"MAN"(s)$
#linebreak()#line(length: 100%, stroke: 0.6pt)#linebreak()
#en[Therefore, Socrates is mortal.]  #h(1fr) $"MORTAL"(s)$
])
#sub("b.", [
#en[Arthur is a lawyer.]                #h(1fr) $"LAWYER"(a)$
#en[Arthur is honest].                        #h(1fr) $"HONEST"(a)$
#linebreak()#line(length: 100%, stroke: 0.6pt)#linebreak()
#en[Therefore, some (= at least one)]  #h(1fr) $∃ x["LAWYER"(x) ∧ "HONEST"(x)]$
#h(1em) #en[lawyer is honest.]
])
] 
]

==== 辖域歧义 <sec:4.4.2>
当一个量词与另一个量词、否定或其他各种成分（将在第 #ref(<sec:14>, supplement: none) 章讨论）结合时，可以产生辖域歧义。例如在（#exr("ex:4.33")a）中，一个量词必须出现在另一个量词的辖域内，因此该句子有两种可能的#sc[读法]。

#ex[
#sublist[
#sub("a.", [
#en[Some man loves every woman.]#linebreak()
  
#sublist[

]
])
#sub("b.", [
$∃ x["MAN"(x) ∧ (∀ y["WOMAN"(y) → "LOVE"(x,y)])]$#linebreak()
])
#sub("c.", [
$∀ y["WOMAN"(y) → (∃ x["MAN"(x) ∧ "LOVE"(x,y)])]$
])
#sub("d.", [
#en[All that glitters is not gold.]#linebreak()
  
#sublist[

]
])
#sub("e.", [
$∀ x["GLITTER"(x) → ¬"GOLD"(x)]$#linebreak()
])
#sub("f.", [
$¬ ∀ x["GLITTER"(x) → "GOLD"(x)]$
])
] 
]

在公式中最靠左出现的量词得到#sc[宽辖域]解释，意味着它具有逻辑优先性；嵌入在第一个量词辖域内的量词得到#sc[窄辖域]解释。因此，（#exr("ex:4.33")a）的第一种读法说：存在某个特定的男人，他爱所有女人。（#exr("ex:4.33")a）的第二种读法说：对于你在论域中选取的任何女人，都存在某个爱她的男人。试着为（#exr("ex:4.33")b）的两种读法提供类似的释义。然后试着为每个句子找出语境，使一种读法为真而另一种为假，以验证这些句子涉及真正的歧义。

=== 结语 <sec:4.5>
本章提到了把形式逻辑用作语义元语言的一些动机。我们讨论了有效推理的概念，并说明有效的推理模式只有在前提为真时才保证真结论。然后我们说明了命题逻辑如何解释某些种类的推理，即那些由逻辑算子“且”、“或”、“非”和“如果”的意义决定的推理。这样，命题逻辑有助于解释某些种类的重言式和矛盾式，以及句子之间的某些类型意义关系（蕴涵、释义等），即那些由所涉句子的逻辑结构产生的关系。最后，我们简要介绍了谓词逻辑，它使我们能够表示命题的意义；并更简要地介绍了量词的使用，这将是第 #ref(<sec:14>, supplement: none) 章的主题。

本章的重点是把英语（或其他对象语言）的句子翻译成逻辑记号。在第 #ref(<unit:4>, supplement: none) 编中，我们将讨论如何用集合论为这些命题提供解释，以及这如何帮助我们理解句子意义的组合性质。

#readingbox([延伸阅读], [
关于命题逻辑和谓词逻辑的良好简要导论，见 Allwood & Andersson 等 #cite(<AllwoodEtAl1977>, supplement: [chapters 4–5]) 和 Kearns #cite(<Kearns2000>, supplement: [chapter 2])。更详细的导论见 Martin #cite(<Martin1987>) 和 Gamut #cite(<Gamut1991a>)。#footnote[L. T. F. Gamut 是荷兰逻辑学家 Johan van Benthem、Jeroen Groenendijk、Dick de Jongh、Martin Stokhof 和 Henk Verkuyl 的集体笔名。]
])

#readingbox([讨论练习], [
#para[A. Create a truth table to prove each of the following tautologies:]

#xenum((
[双重否定律：$¬ (¬ p) ↔ p$],
[矛盾律：$¬ (p ∧ ¬ p)$],
[否定后件式：$[(p → q) ∧ ¬ q] → ¬ p$],
))

#para[B. Construct syllogisms, using English sentences, to illustrate each of the following patterns of inference:]

#xenum((
[肯定前件式：$[(p → q) ∧ p] → q$],
[否定后件式：$[(p → q) ∧ ¬ q] → ¬ p$],
[假言三段论：$[(p → q) ∧ (q → r)] → (p → r)$],
[析取三段论：$[(p ∨ q) ∧ ¬ p] → q$],
))

#para[C.  Translate the following sentences into logical notation:]

#xenum((
[所有独角兽都是食草动物。],
[没有哲学家钦佩尼采。],
[有些青苹果是可以吃的。],
[比尔喂养所有流浪猫。],
))

])

#readingbox([家庭作业], [
#para[A. Using truth tables.]

亚瑟被选为一起引起当地广泛关注的案件的陪审员。他被要求承诺在审判结束前不读报纸也不看电视。他可以用两种不同的方式作出这一承诺：

#ex[
#sublist[
#sub("a.", [
I will not read the newspaper or watch television until the trial is finished.
])
#sub("b.", [
I will not read the newspaper and I will not watch television until the trial is finished.
])
]

]

为这两个句子构造真值表，说明它们为什么在逻辑上等价。你可以从表中省略状语从句（#en[until the trial is finished]）。（#en[Hint]：令 $p$ 代表 #en[I will read the newspaper]，$q$ 代表 #en[I will watch television]。假定句子（a）的翻译为：$¬ (p ∨ q)$。为这个命题构造真值表，再为句子（b）构造第二个真值表。如果两个表的最右列相同，就意味着这两个命题在任何情况下都必定具有相同真值。）

#ex[
#sublist[
#sub("a.", [
#table(columns: 4, align: center + horizon, inset: (x: 6pt, y: 3pt), stroke: none,
  [p], [q], [$p ∨ q$], [$¬ (p ∨ q)$],
  [T], [T], [], [],
  [T], [F], [], [],
  [F], [T], [], [],
  [F], [F], [], [],
)
])
#sub("b.", [
#table(columns: 5, align: center + horizon, inset: (x: 6pt, y: 3pt), stroke: none,
  [p], [q], [], [], [],
  [T], [T], [], [], [],
  [T], [F], [], [], [],
  [F], [T], [], [], [],
  [F], [F], [], [], [],
)
])
]
]

#para[B. Translate the following sentences into logical notation:]

#xenum((
[所有著名语言学家都引用乔姆斯基。],
[大卫辅导一些学习困难的学生。],
[没有总统是佛教徒或印度教徒。],
[爱丽丝和贝蒂分别嫁给了查理和大卫。],
))

])
