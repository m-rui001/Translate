#import "../template.typ": *
#import "../refs.typ": *

== 格赖斯的隐涵理论 <sec:8>
=== 有时我们所说的多于我们明说的 <sec:8.1>
#exr("ex:8.1") 中的故事关于一位船长和他的大副（副手）：

#ex[

The Story of the Mate and the Captain (#cite(<Meibauer2005>), adapted from#cite(<Posner1980>))#linebreak()

#quotebox[

A captain and his mate have a long-term quarrel. The mate drinks more rum than is good for him, and the captain is determined not to tolerate this behaviour any longer. When the mate is drunk again, the captain writes in the logbook: “Today, 11th October, the mate is drunk.” When the mate reads this entry during his next watch, he gets angry. Then, after a short moment of reflection, he writes in the logbook: “Today, 14th October, the captain is not drunk.”

]

]

大副的航海日志条目通过说出某件好的、真的事情（船长今天没喝醉），传达了一件坏的、假的事情（即船长经常或习惯性喝醉）。它醒目地例示了#sc[句子意义]（句子的语义内容）可能与#sc[话语意义]相差多远。回想一下，我们把话语意义定义为“说话人通过说出话语所意图传达的全部内容”；#footnote[Cruse #cite(<Cruse2000>, supplement: [27])。] 因此话语意义包括语义内容加上句子在特定语境中使用所创造的任何语用意义。

本章和下一章将探讨这类依赖语境的意义如何产生。本章讨论将主要聚焦于哲学家 H. P. 格赖斯（H. Paul Grice）在这一主题上的开创性工作。格赖斯把 #exr("ex:8.1") 所例示的那类推理称为#sc[会话隐涵]，并提出这类推理出现在我们对会话如何运作的共享默认预期受到实际或表面违反的时候。

在第 #ref(<sec:8.2>, supplement: none) 节中，我们引入会话隐涵的概念；在第 #ref(<sec:8.3>, supplement: none) 节中，我们概述格赖斯提出的关于会话的默认预期，作为解释这些隐涵的一种方式。在第 #ref(<sec:8.4>, supplement: none) 节中，我们区分两种不同类型的会话隐涵，格赖斯称为#sc[特殊化]隐涵与#sc[一般化]隐涵。在第 #ref(<sec:8.5>, supplement: none) 节至第 #ref(<sec:8.6>, supplement: none) 节中，我们讨论会话隐涵的各种诊断属性，并讨论如何把它与蕴涵和预设区分开来。

=== 会话隐涵 <sec:8.2>
让我们先考虑 #exr("ex:8.2") 中的简单对话：

#ex[

#en[Arthur]: Can you tell me where the post office is?#linebreak()
#en[Bill]: I’m a stranger here myself.

]

作为对亚瑟问路请求的回答，比尔的陈述显然意在表示“不，我不能”。但比尔陈述的句子意义或语义内容并不包含或蕴涵这一预期意义。该陈述只在对那个特定问题的回答中才传达预期意义。在另一种语境中，如 #exr("ex:8.3") 中的语境，它可能意在传达非常不同的意义：愿意就更广泛的话题进行交谈，或至少对亚瑟的处境表示同情。

#ex[

#en[Arthur]: I’ve just moved to this town, and so far I’m finding it pretty tedious; I haven’t met a single person who is willing to talk about anything except next week’s local elections.#linebreak()
#en[Bill]: I’m a stranger here myself.

]

当同一个句子用于两个不同语境时，它们是两个不同的话语，可能具有不同的话语意义。但由于句子意义相同，话语意义的差异必定来自不同语境所诱发的语用推理。如上所述，格赖斯把这些例子所例示的那类语用推理称为#sc[会话隐涵]。（#exr("ex:8.2")–#exr("ex:8.3")）的例子说明了会话隐涵的下列特征：

#xenum((
[隐涵不同于字面的句子意义；用格赖斯的话说，所隐涵的东西不同于“所说内容”。],
[然而，说话人意图让听者同时理解句子意义和隐涵；并让听者意识到说话人意图如此。],
[会话隐涵是依赖语境的，如上所述。],
[会话隐涵常常明白无误，但它们不是“不可避免的”，即不是逻辑上必然的。例如在 #exr("ex:8.2") 的语境中，比尔的陈述显然意在作为否定回答；但如果比尔像 #exr("ex:8.4") 中那样继续说下去，也并不会造成逻辑上的不一致。用格赖斯的话说，我们说会话隐涵是#sc[可取消的]，意思是当提供额外信息时，它们可以被取消或阻断。],
))

#ex[

#en[Arthur]: Can you tell me where the post office is?#linebreak()
#en[Bill]: I’m a stranger here myself; but it happens that I have just come from the post office, so I think I can help you.

]

会话隐涵并不是什么奇怪而新奇的东西；事实证明它们在日常语言使用中极为常见。一旦我们意识到它们，就会开始到处发现它们。它们是我们用来相互交际的系统不可或缺的一部分。

=== 格赖斯的会话准则 <sec:8.3>
考虑到语境，所说内容与所隐涵内容之间的联系不能是任意的。它必须在相当程度上受规则支配，否则说话人就不能期望听者可靠地理解预期意义。

格赖斯不仅是第一位描写隐涵特征性属性的学者，也是第一位系统解释它们如何运作的学者。格赖斯 1967 年在哈佛大学的系列讲座阐述了他对隐涵的分析，引发了这一主题兴趣和研究的爆发。它有时被称为语用学作为一门独立研究领域的诞生日。当然，许多作者对格赖斯模型提出了修正和扩展，我们将在下一章简要考察其中一些；但他的模型仍然是当前大量工作的起点，也是本章将聚焦的模型。

格赖斯的基本洞见是：会话是一种合作活动。为了进行可理解的会话，每一方都必须假定另一方正试图以有意义的方式参与。即使所涉说话人在辩论或争吵，这也是真的；他们仍然试图进行对话。格赖斯提出，关于会话如何运作存在某些默认假定。他以一条一般性的#sc[合作原则]（#exr("ex:8.5")）和几条具体子原则（他称之为“准则”，#exr("ex:8.6")）的形式陈述了这些假定：

#ex[

#en[The Cooperative Principle]#cite(<Grice1975>, supplement: [45])#linebreak()
Make your conversational contribution such as is required, at the stage at which it occurs, by the accepted purpose or direction of the talk exchange in which you are engaged.

]

#ex[

#en[The Maxims of Conversation]#cite(<Grice1975>, supplement: [45--46])

#xbullets((
[尽量使你的贡献为真。

#xenum((
[不要说你认为假的话。],
[不要说你缺乏充分证据的话。],
))],
[#xenum((
[],
[使你的贡献尽可能信息充分（就当前交谈目的而言）。],
[不要使你的贡献超出所需的信息量。],
))],
[要相关。],
[要明晰。

#xenum((
[避免表达晦涩。],
[避免歧义。],
[要简短（避免不必要的冗长）。],
[要有条理。],
))],
))

]

重要的是要记住，格赖斯提出合作原则并不是作为一套行为准则，不是说者有道德义务遵守它。说话人可以通过遵守准则或违反准则来交际，只要听者能够识别正在采用哪种策略。合作原则是对理性会话默认预期的陈述。有意偏离这些预期可以用来传达额外的意义成分。使理性会话成为可能的必要条件，不是说话人奴隶般地遵循合作原则，而是说者和听者共同意识到它的存在。

我们可以拿无线电波作类比。无线电信号始于具有特定恒定频率和振幅的“载波”。信号的信息部分，例如代表正在广播的音乐、新闻报道或足球比赛的音频频率波，作为载波频率（调频）或振幅（调幅）的变化叠加在其上。由此产生的复合波形被传送到接收器，在那里通过“减去”载波来恢复预期信号。为了恢复正确信号，接收器必须知道载波的频率和振幅。此外，接收器必须假定偏离这一基础频率和振幅的变化是有意具有意义的，而不仅仅是闪电、太阳黑子或邻居电器造成的干扰。

语用推理中波形的类比物是句子意义，即话语的字面语义内容。合作原则和准则规定了载波的默认频率和振幅。当说话人似乎违反某条准则时，就产生了语用推理；但这只有在听者假定说话人实际上是在合作、因而表面违反是有意具有意义的时候才可能。

例如，在 #exr("ex:8.2") 中比尔对亚瑟问邮局怎么走的回答似乎违反了相关准则。亚瑟可能把回答解释如下：“比尔说他在这儿是陌生人的陈述与邮局的位置无关。比尔似乎违反了相关准则，但我假定他正试图参与理性会话；所以他必定实际上遵守会话准则，或至少遵守合作原则。我知道一个小镇上的陌生人通常不知道大多数东西在哪里。我相信比尔也知道这一点，并期望我理解他是陌生人这一点使他不太可能提供我所请求的信息。如果他的回答意在表示‘不，我不能’，那么它实际上就是相关的，没有违反。所以为了维持比尔遵守合作原则的假定，我必须假定这正是他意图传达的。”

当然，句子意义不只是触发隐涵的手段；它本身就是正在传达的意义的一部分。话语意义由句子意义加上特定使用语境所创造的任何语用推理组成。格赖斯模型意在解释意义中的语用部分。在例 #exr("ex:8.2") 中，对亚瑟字面是非问题的回答是通过语用推理传达的，而句子意义解释了这个回答的理由，因此感觉比直截了当的“不”更礼貌。

格赖斯描述了几种常常产生会话隐涵的具体推理模式。第一，存在表面违反但实际上没有违反任何准则的情况。我们对例 #exr("ex:8.2") 的分析就属于这种类型。比尔说 #en[I am a stranger here myself] 表面上违反了相关准则，但它触发的隐涵实际上是相关的；所以没有真正的违反。格赖斯这种类型的两个经典例子如（#exr("ex:8.7")–#exr("ex:8.8")）所示。在两个例子中，第二个说话人的回答都表面违反了相关准则，但触发了一个相关的隐涵（#exr("ex:8.7") 中的 #en[You can buy petrol there]，#exr("ex:8.8") 中的 #en[Maybe he has a girlfriend in New York]）。#footnote[例（#exr("ex:8.7")–#exr("ex:8.9")）来自 Grice #cite(<Grice1975>, supplement: [51])。]

#ex[

A: I am out of petrol \[=gasoline\].#linebreak()
B: There is a garage \[=service station\] around the corner.

]

#ex[

A: Smith doesn’t seem to have a girlfriend these days.#linebreak()
B: He has been paying a lot of visits to New York lately.

]

第二，格赖斯指出，表面违反某条准则可能是与另一条准则冲突的结果。他用 #exr("ex:8.9") 中的例子说明这种类型。

#ex[

A: Where does C live?#linebreak()
B: Somewhere in the South of France.

]

这里 B 的回答似乎违反了数量准则，特别是第一条子准则，因为它在此语境中没有达到应有的信息量。A 被期望能够推断：B 若要提供更多信息，就会说出他缺乏充分证据的话，从而违反质量准则（第二条子准则）。因此预期的隐涵是“我不知道 C 的确切住址”。

第三，格赖斯描述了某条准则被“公然违反”（flouted）的情况，他指的是有意且明显的违反，并意图被如此识别。他这种类型的两个例子在（#exr("ex:8.10")–#exr("ex:8.11")）中给出。

#ex[

A professor is writing a letter of reference for a student who is applying for a job as a philosophy teacher:#linebreak()
“Dear Sir, Mr. X’s command of English is excellent, and his attendance at tutorials has been regular. Yours, etc.”#footnote[Grice#cite(<Grice1975>, supplement: [52]).]

]

#ex[

Review of a vocal recital:#linebreak()
“Miss X produced a series of sounds that corresponded closely with the score of #en[Home sweet home].”#footnote[Grice#cite(<Grice1975>, supplement: [55]).]

]

#exr("ex:8.10") 中教授的推荐信公然违反了数量准则和相关准则，因为它不包含学术推荐信中应有的任何信息。#exr("ex:8.11") 中的评论公然违反了方式准则，因为本来有更简短、更清楚的方式来描述该事件，即“X 小姐唱了 #en[Home sweet home]”。

正如我们在前面一章指出的，说话人有时说出重言式或矛盾式的句子。在这类情况下，话语的交际价值主要来自所触发的语用推理；句子的语义（即真值条件）内容贡献很少或没有贡献。格赖斯观察到，像 #exr("ex:8.12") 中的重言式可以被视为公然违反数量准则，因为其语义内容不提供信息。像 #exr("ex:8.13") 中的隐喻、反讽和其他修辞格可以被视为公然违反质量准则，因为它们的字面语义内容显然不真实，并被意图如此识别。

#ex[
#sublist[
#sub("a.", [
War is war.#linebreak()
])
#sub("b.", [
Boys will be boys.
])
]

]

#ex[
#sublist[
#sub("a.", [
You are the cream in my coffee.#linebreak()
])
#sub("b.", [
Queen Victoria was made of iron. (#cite(<Levinson1983>): 110)#linebreak()
])
#sub("c.", [
A fine friend he turned out to be!
])
]

]

von Fintel & Matthewson #cite(<vonFintelMatthewson2008>) 考虑格赖斯的合作原则和准则是否适用于所有语言的问题。当然，文化差异、词汇区分等会导致所产生的具体隐涵有所不同，因为这些隐涵是根据说者和听者共同背景中的一切来计算的。#footnote[例如参见 Matsumoto #cite(<Matsumoto1995>)。] 他们注意到一个针对格赖斯模型的提议反例，来自马达加斯加语（#cite(<Keenan1974>)）；但他们赞同 Prince #cite(<Prince1982>) 的回应，后者指出基南例子中的说话人实际上确实遵守格赖斯原则，考虑到他们的文化价值观和假定。他们的结论与 Green #cite(<Green1990>, supplement: [419]) 的结论相呼应：

#quotebox[
\[I\]如果有文化中格赖斯的准则不被例行遵守、不被要求用于解释交际意图，并在其他条件相同的情况下被例行利用来创造隐涵，那会令我惊讶。
]

=== 一般化会话隐涵 <sec:8.4>
格赖斯区分了两种不同类型的会话隐涵。他把我们到目前为止所考虑的那些例子称为#sc[特殊化会话隐涵]，意思是预期推理依赖于话语特定语境的特殊特征。第二种类型他称为#sc[一般化会话隐涵]。这类推理不依赖于话语语境的特殊特征，而是在普通语境中由触发表达的任何使用通常所隐含。然而，这些隐涵与特殊化会话隐涵相似之处在于它们不是“不可避免的”，即不是逻辑上必然的。#exr("ex:8.14") 给出了一些例子。

#ex[
#sublist[
#sub("a.", [
She gave him the key and he opened the door.#linebreak()
#sc[implicature]: She gave him the key #en[and then] he opened the door.#linebreak()
])
#sub("b.", [
The water is warm.#linebreak()
#sc[implicature]: The water is not hot.#linebreak()
])
#sub("c.", [
It is possible that we are related.#linebreak()
#sc[implicature]: It is not certain that we are related.#linebreak()
])
#sub("d.", [
Some of the boys went to the rugby match.#linebreak()
#sc[implicature]: Not all of the boys went to the rugby match.#linebreak()
])
#sub("e.", [
John has most of the documents.#linebreak()
#sc[implicature]: John does not have all of the documents.#linebreak()
])
#sub("f.", [
That man is either Martha’s brother or her boyfriend.#linebreak()
#sc[implicature]: The speaker does not know whether the man is Martha’s brother or boyfriend.#linebreak()
])
] 
]

一般化会话隐涵由上面讨论的同一组准则所驱动，但它们通常不涉及违反准则。相反，隐涵的产生恰恰是因为听者假定说话人遵守准则；如果隐涵的意义不为真，那就会存在违反。例如在（#exr("ex:8.14")a）中，假定英语 #en[and] 的语义内容仅仅是逻辑 #en[and]（$∧$），那么所隐涵的顺序意义（“然后”）由方式准则（子准则：要有条理）驱动。如果事件的实际顺序不是由并列分句的顺序顺序所示的那个顺序，说话人就会违反这条准则；因此，除非有相反证据，听者将假定顺序意义是预期的。（我们将在下一章回到这是否是对英语 #en[and] 意义的充分分析这一问题。）

讨论广泛的一类一般化会话隐涵涉及非最大程度修饰语，即指标度上中间点的词。（这类隐涵常被称为#sc[标度隐涵]。）例如，（#exr("ex:8.14")b）中的 #en[warm] 一词属于一组标识温度标度上不同点的词：#en[frigid, cold, cool, lukewarm, warm, hot, burning/sizzling/scalding] 等。选择 #en[warm] 一词根据数量准则隐涵“不是热的”。如果说话人知道水是热的却只说它是温的，他就没有达到大多数语境中应有的信息量；例如，一个踏进满浴缸的听者，如果水结果烫得令人疼痛而不只是温的，就有理由抱怨。这一推理不依赖于语境的特殊特征，而是通常由 #en[warm] 一词的任何使用触发，除非语境中有某种东西阻止它产生。同样的推理适用于（#exr("ex:8.14")c）中的 #en[possible]、（#exr("ex:8.14")d）中的 #en[some]，以及（#exr("ex:8.14")e）中的 #en[most]。

数量准则也驱动（#exr("ex:8.14")f）中的隐涵，因为如果说话人知道哪个选项正确却只作出一个 #en[or] 陈述，他就没有达到大多数语境中应有的信息量。同样，除非语境中有某种东西阻止它产生，这一推理通常由 #en[or] 一词的任何类似使用触发。

不定冠词可以触发关于无定名词短语领有者的 一般化会话隐涵，具体隐涵取决于中心名词是像（#exr("ex:8.15")a–b）中那样可让渡的，还是像（#exr("ex:8.15")c–d）中那样不可让渡的。#footnote[例（#exr("ex:8.15")a–b）改编自 Grice #cite(<Grice1975>, supplement: [56])。] 如何说明这一差异有些令人困惑。

#ex[
#sublist[
#sub("a.", [
I walked into a house.#linebreak()
#sc[implicature]: The house was not my house.
])
#sub("b.", [
Arthur is meeting a woman tonight.#linebreak()
#sc[implicature]: The woman is not Arthur’s wife or close relative.
])
#sub("c.", [
I broke a finger yesterday.#linebreak()
#sc[implicature]: The finger was my finger.
])
#sub("d.", [
#en[Lady Glossop]: How would you ever support a wife, Mr. Wooster?#linebreak()
#en[Bertie]: Well, it depends on whose wife it was. I would’ve said a gentle pressure beneath the left elbow when crossing a busy street normally fills the bill. 
\[#en[Jeeves and Wooster], Season 1, Episode 1; ITV1\]
])
]

]

=== 会话隐涵的区别性特征 <sec:8.5>
格赖斯对会话隐涵（特殊化和一般化）的分析意味着它们将具有某些属性，使我们能够把它们与其他种类的推理区分开。我们已经提到了其中最重要的一个，即它们是#sc[可取消的]这一事实。这个术语意思是，推理可以通过添加一个额外前提而被取消。例如，会话隐涵可以被明确否定或否认，而不会引起异常或矛盾，如 #exr("ex:8.17") 所示。这使它们与蕴涵大不相同，如 #exr("ex:8.18") 所示。

#ex[
#sublist[
#sub("a.", [
Dear Sir, Mr. X’s command of English is excellent, and his attendance at tutorials has been regular. #en[And, needless to say, he is highly competent in philosophy]. Yours, etc.
])
#sub("b.", [
He has been paying a lot of visits to New York lately, #en[but I don’t think he has a girlfriend there, either].
])
#sub("c.", [
John has most of the documents; #en[in fact, he has all of them].
])
] 
]

#ex[

John killed the wasp (\#but the wasp did not die).

]

一个密切相关的属性是会话隐涵是#sc[可悬置的]：#footnote[Horn #cite(<Horn1972>)、Sadock #cite(<Sadock1978>)。] 说话人可以明确选择不对推理的真假作出承诺，而不会引起异常或矛盾。（#exr("ex:8.19")a）说明了这一点。同样，蕴涵的情况相反，如（#exr("ex:8.19")b）所示。

#ex[
#sublist[
#sub("a.", [
\[~\]The water must be warm by now, #en[if not boiling].
])
#sub("b.", [
\[\#\]The water must be warm by now, #en[if not cold].
])
]

]

会话隐涵是#sc[可计算的]，即能够在以下基础上推导出来：（i）话语的字面意义；（ii）合作原则及其准则；（iii）话语语境；（iv）背景知识；以及（v）这样一个假定：交谈双方都能获得（i）–（iv）并且都意识到这一点。然而会话隐涵也是#sc[不确定的]：有时对特定语境中的给 定话语，可能有多种解释。

因为会话隐涵不是语言表达规约意义的一部分，并且因为它们由所说内容的语义内容而不是其语言形式触发，所以用同义词替换词，或用句子的释义替换句子，如 #exr("ex:8.20") 所示，一般不会改变所产生的会话隐涵，假定语境相同。格赖斯用有点晦涩的术语#sc[不可分离的]来指这一属性。他明确指出涉及方式准则的隐涵是这一概括的例外，因为在那些情况下，恰恰是说话人对语言形式的选择触发了隐涵。#footnote[Grice #cite(<Grice1975>, supplement: [58])。]

#ex[

A: Smith doesn’t seem to have a girlfriend these days.#linebreak()
B1: He has been paying a lot of visits to New York lately.#linebreak()
B2: He travels to New York quite frequently, I have noticed.

]

Sadock #cite(<Sadock1978>, supplement: [294]) 指出了另一个有用的诊断属性，即会话隐涵是#sc[可加强的]。他用这个术语表示隐涵可以被公开陈述而不会造成异常冗余感（#exr("ex:8.21")a–b）。这是会话隐涵区别于蕴涵的又一个方面（#exr("ex:8.21")c）。

#ex[
#sublist[
#sub("a.", [
John is a capable fellow, #en[but I wouldn’t call him a genius].#linebreak()
])
#sub("b.", [
Some of the boys went to the soccer match, #en[but not all].#linebreak()
])
#sub("c.", [
?\*Some of the boys went to the soccer match, #en[but not none].
])
]

]

=== 如何区分不同种类的推理 <sec:8.6>
表 #tr("extab:8.22") 总结了蕴涵、会话隐涵和预设的一些特征性属性。#footnote[感谢 Seth Johnston 建议使用这种总结表。] 本节我们将演练一些例子，说明如何利用这些属性作为诊断工具，帮助我们确定在任何特定例子中正在处理的是哪种推理。

需要记住两点一般性评论。第一，在开始应用这些测试之前，重要的是问一问实际上是否存在要测试的语言推理。问题是这样的：如果我们相信诚实且消息灵通的说话人说出 #en[p]，这个话语本身是否给我们理由相信 #en[q]？如果是，我们就可以应用测试来确定从 #en[p] 到 #en[q] 的推理的性质。但如果不能，应用测试只会造成困惑。例如，如果我们诚实且消息灵通的说话人说 #en[My bank manager has just been murdered]，似乎可以合理假定银行很快会雇用一位新经理。#footnote[这个例子来自 Saeed #cite(<Saeed2009>, supplement: [54])。] 然而，这一预期基于我们对世界如何运作的知识，而不是句子本身的意义；这里不涉及语言推理。如果银行所有者决定让该职位空缺，甚至完全关闭那个分行，也不会使说话人的陈述为假或误导。

第二，任何单一测试在特定例子中都可能给出不可靠的结果，因为太多复杂因素对话语意义有贡献。因此，重要的是尽可能使用多个测试，并选择最能解释全部可用数据的分析。预设尤其棘手，部分因为它们不是一个统一的类别；不同种类在某些方面似乎表现不同。下面讨论关于预设的一些具体问题。

#block(breakable: false, width: 100%)[#tbl(caption: [表 8.1：区分会话隐涵与蕴涵和预设的标准], body: [
#table(columns: 5, align: center + horizon, inset: (x: 5pt, y: 3.2pt), stroke: none, table.hline(stroke: 0.5pt), [], [], [Entailment], [Conversational Implicature], [Presupposition], table.hline(stroke: 0.5pt), [a.], [Cancellable/ defeasible], [no], [yes], [sometimes#footnote[Some presuppositions seem to be cancellable, but only if the clause containing the trigger is negated. Presuppositions triggered by positive statements are generally not cancellable.]], [b.], [Suspendable], [no], [yes], [sometimes], [c.], [Reinforceable], [no], [yes], [no], [d.], [Preserved under negation and questioning], [no], [no], [yes])
])]

让我们从一些简单例子开始。如果我们诚实且消息灵通的说话人作出 #exr("ex:8.23") 中的陈述，我们肯定会推断黄蜂死了。我们可以测试这一推理是否可取消/可撤销，如（#exr("ex:8.23")a）所示；结果是矛盾。我们可以测试推理是否可悬置，如（#exr("ex:8.23")b）所示；结果相当不自然。我们可以测试推理是否可加强，如（#exr("ex:8.23")c）所示；结果是不自然的冗余。

#ex[
#sublist[
#sub("a.", [
\[\#\]John killed the wasp, but the wasp did not die.
])
#sub("b.", [
\[\#\]John killed the wasp, but I’m not sure whether the wasp died.
])
#sub("c.", [
\[?\#\]John killed the wasp, and the wasp died.
])
#sub("d.", [
\[\]Did John kill the wasp?
])
#sub("e.", [
\[\]John did not kill the wasp (and the wasp did not die).
])
]

]

在应用最后一个测试时，我们问的是同一推理是否由一组相关句子产生，其中包括对原陈述的否定和提问。显然，如果有人问（#exr("ex:8.23")d）中的问题，那不会给我们任何理由相信黄蜂死了。同样，（#exr("ex:8.23")e）中的否定陈述也没有给我们理由相信黄蜂死了。我们可以通过表明在同一句子中断言黄蜂没有死不会造成矛盾来证明这一点；注意与（#exr("ex:8.23")a）的对比，后者是矛盾。我们已经看到这个例子中的四个测试都产生否定结果。这一模式符合蕴涵的特征；所以我们得出结论：#en[John killed the wasp] 蕴涵 #en[The wasp died]。

现在让我们把测试应用于格赖斯的例子 #exr("ex:8.24")；具体我们将测试由 B 的回答 #en[There is a garage around the corner] 产生的推理。（#exr("ex:8.24")a–c）中的句子表明这一推理是可撤销的（额外信息可以阻止推理产生）、可悬置的和可加强的。（#exr("ex:8.24")d）中的问题和（#exr("ex:8.24")e）中的否定陈述都不会给 A 任何理由相信他可以在拐角处买到汽油。（在（#exr("ex:8.24")e）中可以加上 #en[any more] 使否定陈述听起来更自然一点。在应用这些测试时，重要的是给测试一切成功的机会。由于自然是成功的重要标准，常常有助于根据需要调整测试句子使其更自然，只要关键的意义元素没有丢失或扭曲。）

#ex[
#sublist[
#sub("a.", [
There is a garage around the corner, but they aren’t selling petrol today.#linebreak()
])
#sub("b.", [
There is a garage around the corner, but I’m not sure whether they sell petrol.#linebreak()
])
#sub("c.", [
There is a garage around the corner, and you can buy petrol there.#linebreak()
])
#sub("d.", [
Is there a garage around the corner?#linebreak()
])
#sub("e.", [
There is no garage around the corner (any more).
])
]

]

在这个例子中，前三个测试产生肯定结果，而最后一个（“句子家族”测试）为否定。这一模式符合会话隐涵的特征；所以我们得出结论：#en[There is a garage around the corner]（在 A 陈述的语境中说出时）会话隐涵 #en[You can buy petrol there]。当然，根据前面的讨论我们已经知道这一点。我们在这里所做的是通过展示这些测试在相对简单、我们认为知道答案的情况下如何运作来说明和验证它们。这为我们期望这些测试也适用于更复杂情况提供了基础。

最后考虑 #exr("ex:8.25") 中所示的推理。（#exr("ex:8.25")a–c）中的句子表明这一推理不是可撤销的（#exr("ex:8.25")a）或可加强的（#exr("ex:8.25")c），但它是可悬置的（#exr("ex:8.25")b）。（#exr("ex:8.25")d）中的问题和（#exr("ex:8.25")e）中的否定陈述似乎都暗示约翰过去嚼槟榔。这些结果符合预设的特征，正如预期（#en[stopped chewing] 预设 #en[used to chew]）。

#ex[
#sublist[
#sub("a.", [
\[\#\]John has stopped chewing betel nut, and in fact he has never chewed it.
])
#sub("b.", [
\[\]John has stopped chewing betel nut, if he (ever/really) did chew it.
])
#sub("c.", [
\[?\#\]John has stopped chewing betel nut, and he used to chew it.
])
#sub("d.", [
\[\]Has John stopped chewing betel nut?
])
#sub("e.", [
\[\]John has not stopped chewing betel nut.
])
]

]

回想我们在#ref(<sec:3>, supplement: none)中提到另一个识别预设的测试，“嘿，等等”测试。#footnote[von Fintel #cite(<vonFintel2004>)。] 如果说话人的话语预设了实际上不属于共同背景的东西，听者以（#exr("ex:8.26")a）所示方式提出异议就相当恰当。然而，仅仅因为断言的主要点实际上不属于共同背景，听者以这种方式提出异议就不恰当（#exr("ex:8.26")b）。事实上，说话人断言已经属于共同背景的东西会是不自然的。

#ex[
#sublist[
#sub("a.", [
#sc[response 1]: ~~#en[Hey, wait a minute, I didn’t know that John used to chew betel nut]!#linebreak()
])
#sub("b.", [
#sc[response 2]: \#~#en[Hey, wait a minute, I didn’t know that John has stopped chewing betel nut]!
])
]
   
]

上面我们提到尽可能使用多个测试很重要，因为任何单一测试在特定语境中都可能遇到意外复杂情况。例如，我们在第 #ref(<sec:8.4>, supplement: none) 节中的讨论会使我们相信 #en[most] 一词应触发一般化会话隐涵 #en[not all]。#exr("ex:8.27") 中的例子大体上与这一预测一致。它们表明该推理是可撤销的（#exr("ex:8.27")a）、可悬置的（#exr("ex:8.27")b）和可加强的（#exr("ex:8.27")c）。然而，“句子家族”测试产生不一致的结果。（#exr("ex:8.27")d）中的问题如预期没有触发该推理，但（#exr("ex:8.27")e）中的否定陈述似乎#en[蕴涵]（而不仅仅是隐涵）并非所有男孩都去看了足球赛。

#ex[
#sublist[
#sub("a.", [
Most of the boys went to the soccer match; in fact, I think all of them went.#linebreak()
])
#sub("b.", [
Most of the boys went to the soccer match, if not all of them.#linebreak()
])
#sub("c.", [
Most of the boys went to the soccer match, but not all of them.#linebreak()
])
#sub("d.", [
Did most of the boys go to the soccer match?#linebreak()
])
#sub("e.", [
Most of the boys didn’t go to the soccer match.#linebreak()
])
#sub("f.", [
If most of the boys went to the soccer match, dinner will probably be late this evening.
])
]

]

正如#ref(<sec:4>, supplement: none)中提到的，把小句否定与量化名词短语结合常常产生歧义；我们在这里看到它也可能引入其他复杂情况。这是否定下保留性不是可靠指标的一种情况。然而，“句子家族”的其他成员，包括问题（#exr("ex:8.27")d）和条件从句（#exr("ex:8.27")f）仍然可以使用，它们表明该推理未被保留。所以总体结果模式证实这是会话隐涵。

表 #tr("extab:8.22") 表明预设通常在否定下得以保留，这是许多人用来识别预设的第一个（而且常常是唯一的）测试。但正如我们已经看到的，否定一个句子可能引入新的复杂情况。在讨论 #exr("ex:8.25") 中的预设时我们指出，否定陈述（#exr("ex:8.25")e），这里重复为（#exr("ex:8.28")a），似乎暗示约翰过去嚼槟榔。如果句子以中性语调读出，这是真的；但如果它以 Jespersen #cite(<Jespersen1933>) 所称的“表示反驳的特殊语调”读出，如（#exr("ex:8.28")b）所示，就有可能明确否认该预设而不造成矛盾或异常。这是#sc[取消预设的否定]的一个实例。

#ex[
#sublist[
#sub("a.", [
John hasn’t stopped chewing betel nut.#linebreak()
])
#sub("b.", [
John hasn’t #sc[stopped] chewing betel nut, he never #sc[did] chew it.
])
]

]

Horn #cite(<Horn1985>)、Horn #cite(<Horn1989>) 论证说像（#exr("ex:8.28")b）这样的取消预设的否定涉及一种特殊的否定，他称为#sc[元语言否定]。元语言否定通常用来反驳受话人刚刚说过、暗示过或隐含接受的东西。#footnote[Karttunen & Peters #cite(<KarttunenPeters1979>, supplement: [46–47])。] 被否定的分句通常用上面提到的特殊语调模式说出，并通常随后跟着更正或“纠正”，如（#exr("ex:8.28")b）所示。

#exr("ex:8.29") 给出了元语言否定的一些额外例子。这些例子清楚表明元语言否定不同于用来否认命题真值的普通逻辑否定。如果这些例子中使用的否定只是否定命题内容，句子就会是矛盾的，因为 #en[horrible] 蕴涵 #en[bad]，#en[all] 蕴涵 #en[most] 等。Horn 主张在这类例子中被否定的不是命题内容而是会话隐涵：断言 #en[bad] 隐涵 #en[not horrible]；断言 #en[most] 隐涵 #en[not all]。元语言否定用来拒绝第一个分句中的陈述，认为它们不恰当或“不适切”，因为它们不够强。

#ex[
#sublist[
#sub("a.", [
That \[1983\] wasn’t a #sc[bad] year, it was #sc[horrible].#footnote[A quote from the famous baseball player Reggie Jackson, cited in Horn#cite(<Horn1989>, supplement: [382]).]#linebreak()
])
#sub("b.", [
I’m not #sc[hungry], I’m #sc[starving].#linebreak()
])
#sub("c.", [
#sc[Most] of the boys didn’t go to the soccer match, #sc[all] of them went.
])
]

]

就我们目前的目的而言，需要记住的是：在测试推理是否在否定下保留（“句子家族”测试之一）时，我们必须小心使用普通逻辑否定而不是元语言否定。

=== 结语 <sec:8.7>
会话隐涵是语用推理的典型例子：意义不是来自词本身，而是来自这些词在特定语境中的使用方式。它们是我们日常交际不可或缺的一部分。为了让听者正确解释说话人意图中未被词本身编码的那部分意义，这些隐涵必须以系统的方式、基于说者和听者都知道的原则推导出来。格赖斯对这些原则提出了相当简单的说明，从关于会话作为一种合作活动之性质的一些基本假定开始。对格赖斯理论的一些后来修正将在#ref(<sec:9>, supplement: none)中提到。

#readingbox([延伸阅读], [
Levinson #cite(<Levinson1983>, supplement: [ch. 3]) 和 Birner #cite(<Birner20122013>, supplement: [ch. 2]) 对格赖斯关于会话隐涵的处理作了良好介绍。格赖斯最著名的论文（例如 1975、1978、1981）也相当可读。（关于会话隐涵更近期工作的参考文献将在下一章提供。）
])

#readingbox([讨论练习], [
#para[A. Identifying types of inference.]

对（#exr("ex:8:exercise:1")–#exr("ex:8:exercise:4")）中的每个例子，判断该陈述所触发的推理是#sc[（A）] 特殊化会话隐涵、#sc[（B）] 一般化会话隐涵、#sc[（C）] 预设、（D）蕴涵，还是（E）以上都不是。

#ex[

          #sc[stated]: My mother is the mayor of Waxahachie.#linebreak()
#sc[inferred]: The mayor of Waxahachie is a woman.

]

#ex[

#sc[stated]: That man is either Martha’s brother or her boyfriend.#linebreak()
#sc[inferred]: The speaker does not know whether the man is Martha’s brother or boyfriend.

]

#ex[

#sc[stated]: My great-grandfather was arrested this morning for drag racing.#linebreak()
#sc[inferred]: I have a great-grandfather.

]

#ex[

#sc[stated]: That’s a great joke – Ham, Shem and Japheth couldn’t stop laughing when they heard it from Noah.#linebreak()
#sc[inferred]: The joke has lost some of its freshness.
    
]

对 #exr("ex:8:exercise:5") 中的每个句子，使用与上面相同的五个选项，判断该陈述最可能触发什么推理，以及它是什么种类的推理。

#ex[
#sublist[
#sub("a.", [
I didn’t realize that they are husband and wife.
])
#sub("b.", [
Charles continues to wear a cabbage on his head.
])
#sub("c.", [
It is possible that we are related.
])
#sub("d.", [
Who stole my durian smoothie?
])
#sub("e.", [
Q: Who is that guy over there?#linebreak()
A: That is the male offspring of my parents.#footnote[Kearns (2000).]
])
#sub("f.", [
Arthur is almost as unscrupulous as Susan.
])
]

]

#ex[

What kind of inference is involved in the following joke?#linebreak()
Q: How many months have 28 days? #linebreak()
A: All of them.    

]

])

#readingbox([家庭作业], [
#para[A. Conversational implicature.]

对每一对句子，（i）识别 B 的回答可能携带的隐涵；（ii）说明哪条准则在触发该隐涵时最重要；（iii）解释该隐涵如何推导出来。#footnote[改编自 Saeed #cite(<Saeed2009>, supplement: [226, ex. 7.6])。]

#ex[
  A: Are you coming out for a pint tonight?#linebreak()
  B: My in-laws are coming over for dinner.#linebreak() 

  #readingbox([Model answer:], [
这里最可能的隐涵是 B 不能与 A 一起出去。它由数量准则和相关准则触发：B 回答的字面意义没有提供所请求的信息（是或否），并且似乎不相关。通过假定 B 意图传达他有义务与岳父母吃饭，A 可以把 B 的陈述解释为既信息充分又相关。
])

]

#ex[
  A: Who is that couple?#linebreak()
  B: That is my mother and her husband.

]

#ex[
  A: Did you enjoy having your sister and her family come to visit?#linebreak()
  B: The children were perfect angels. We didn’t really want that antique table anyway, and I’m sure the cat likes to have its tail pulled.

]

#ex[
  A: Jones has just taken a second mortgage on his house.#linebreak()
  B: I think I saw him at the casino last weekend.

]

#ex[
  A: Did you make us a reservation for dinner tonight?#linebreak()
  B: I meant to.

]

#para[B. Presupposition, Entailment, Implicature.#footnote[Adapted from MIT course notes.]]

下列每个陈述与其后括号中的陈述之间（如果有的话）是什么关系？从以下四个答案中选择一个：预设；蕴涵；会话隐涵；无推理。

#ex[

          John is allegedly a good player.

\[John is a good player.\]
    
]

#ex[

          Oscar and Jenny are middle-aged.

\[Jenny is middle-aged.\]
    
]

#ex[
#sublist[
#sub("a.", [
\[Some  Italian is a radiologist.\]
])
#sub("b.", [
\[Maria is  Italian.\]
])
] 
]

#ex[

    Not everyone will get the correct answer.

\[Someone will get the correct answer.\]
    
]

#ex[

    Pete installed new cabinets after Hans painted the walls.

\[Hans painted the walls.\]
    
]

#ex[

          Dempsey and Tunney fought in Philadelphia in  September (1926).

\[Dempsey and Tunney fought each other.\]
    
]

#ex[

          John believes that pigs do not have wings.

\[Pigs do not have wings.\]
    
]

#ex[

          John realizes that pigs do not have wings.

\[Pigs do not have wings.\]
    
]

#ex[
#sublist[
#sub("a.", [
\[Don is at home.\]
])
#sub("b.", [
\[I don't know whether Don is at home or at work.\]
])
]
    
]

#ex[

          My older brother called.

\[I have an older brother.\]
    
]

#ex[
#sublist[
#sub("a.", [
\[Max does not jog now.\]
])
#sub("b.", [
\[Max used to jog.\]
])
]
    
]

])
