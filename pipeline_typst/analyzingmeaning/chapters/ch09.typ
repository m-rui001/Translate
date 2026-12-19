#import "../template.typ": *
#import "../refs.typ": *

== 格赖斯之后的语用推理 <sec:9>
=== 引言 <sec:9.1>
格赖斯关于隐涵的工作引发了语用学兴趣的爆发。在随后的几十年中，人们提出了对格赖斯理论的各种应用、扩展和修正。

理论讨论的一个焦点是格赖斯提出的准则和子准则集合中表面上的冗余。许多语用学家论证说，用更少的准则也能完成同样的工作。#footnote[关于这一问题上相互竞争立场的良好总结，参见 Birner #cite(<Birner20122013>, supplement: [ch. 3])。] 在极端情况下，关联理论的拥护者论证说只需要关联原则。

本章不直接聚焦于这类理论问题，而是讨论在格赖斯之后的语用学发展中具有核心重要性的一些分析问题。在第 #ref(<sec:9.2>, supplement: none) 节中，我们回到#ref(<sec:4>, supplement: none)中提出的问题：英语词 #en[and]、#en[or] 和 #en[if] 在多大程度上与相应的逻辑算子具有相同意义。格赖斯本人提出，这些词的一些表面不同的“涵义”可以被分析为一般化会话隐涵。第 #ref(<sec:9.3>, supplement: none) 节讨论一种似乎是为确定句子真值条件意义所必需的语用“充实”。

第 #ref(<sec:9.4>, supplement: none) 节讨论我们到目前为止一直假定的语义学与语用学之间相对清晰简单的区分，如何受到近来隐涵研究的挑战。20 世纪 60 和 70 年代写作的大多数学者假定，句子的语义内容包含且仅包含其真值条件意义。意义的其他方面属于语用学领域。Gazdar #cite(<Gazdar1979>, supplement: [2]) 用如下等式著名地总结了这一观点：“#sc[语用学] = #sc[意义] – #sc[真值条件]”。然而在本章中，我们将看到明显是语用的、却确实对句子真值条件意义有贡献的推理例子。

基于标度词项（例如 <#en[none, some, many, all]>）的一般化会话隐涵在这些问题的讨论中起了重要作用。第 #ref(<sec:9.4.1>, supplement: none) 节总结数词标度（1、2、3……等）不同于其他标度的一些方式，部分是因为数词的系 统歧义。由于这些差异，涉及数词标度的数据可能不能为标度隐涵的一般属性提供可靠证据。

=== 英语词的意义与逻辑算子 <sec:9.2>
正如我们在#ref(<sec:4>, supplement: none)中暗示的，逻辑算子 $∧$“且”、$∨$“或”和 $→$“如果……那么”似乎比相应的英语词具有不同且常常更窄的意义范围。许多作者主张英语词有歧义，逻辑算子只对应可能涵义之一。格赖斯论证说，每个英语词实际上只有单一涵义，它大致与相应逻辑算子的意义相同，而不同解释通过语用推理产生。在更详细地考察这些主张之前，我们先说明英语词的可变解释，以表明为什么这类问题首先会出现。

让我们从 #en[and] 开始。#footnote[这里我们聚焦于 #en[and] 连接两个分句（或动词短语）的用法，因为这最接近逻辑 $∧$ 的功能。本章不关心其他类别的并列。] #ref(<sec:4>, supplement: none) 中的真值表清楚表明逻辑 $∧$ 是可交换的；即 $p ∧ q$ 等价于 $q∧ p$。这对英语 #en[and] 的某些用法也成立，如 #exr("ex:9.1")。然而在其他情况下，如（#exr("ex:9.2")–#exr("ex:9.4")），颠倒分句顺序会产生非常不同的解释。

#ex[
#sublist[
#sub("a.", [
The Chinese invented the folding umbrella and the Egyptians invented the sailboat.#linebreak()
])
#sub("b.", [
The Egyptians invented the sailboat and the Chinese invented the folding umbrella.
])
]

]

#ex[
#sublist[
#sub("a.", [
She gave him the key and he opened the door.#linebreak()
])
#sub("b.", [
He opened the door and she gave him the key.
])
]

]

#ex[
#sublist[
#sub("a.", [
The Lone Ranger jumped onto his horse and rode into the sunset.#footnote[Kempson#cite(<Kempson1975>, supplement: [56]), cited in Gazdar#cite(<Gazdar1979>).]#linebreak()
])
#sub("b.", [
?The Lone Ranger rode into the sunset and jumped onto his horse.
])
]

]

#ex[
#sublist[
#sub("a.", [
The janitor left the door open and the prisoner escaped.#linebreak()
])
#sub("b.", [
?The prisoner escaped and the janitor left the door open.
])
]

]

人们常注意到，当 #en[and] 连接描述具体事件的分句时，如（#exr("ex:9.2")–#exr("ex:9.3")），有一种非常强烈的倾向把它解释为“然后”，即假定顺序解释。当第二个事件似乎依赖于或紧接着第一个事件时，如（#exr("ex:9.4")a），有一种倾向假定因果解释“因此”。要处理的问题是：这类例子是否证明英语 #en[and] 有歧义，具有两三种（或更多）不同涵义？

我们在#ref(<sec:4>, supplement: none)中指出，标准逻辑中的 $∨$ 是“相容的 #en[or]”，对应于英语 #en[and/or]。我们还指出，英语词 #en[or] 常用于“排斥”意义（XOR），意思是“要么……要么……不同时”。实际上两种解释都可能，取决于语境，如 #exr("ex:9.5") 所示。（读者应判断这些例子中哪个 #en[or] 最自然地按排斥读法解释，哪个按相容读法解释。）这种可变解释是否意味着英语 #en[or] 有歧义？

#ex[
#sublist[
#sub("a.", [
Every year the Foundation awards a scholarship to a student of Swedish or Norwegian ancestry.#linebreak()
])
#sub("b.", [
You can take the bus or the train and still arrive by 5 o’clock.#linebreak()
])
#sub("c.", [
If the site is in a particularly sensitive area, or there are safety considerations, we can refuse planning permission.#footnote[Saeed#cite(<Saeed2009>, supplement: [113]).]#linebreak()
])
#sub("d.", [
Stop or I’ll shoot!#footnote[Saeed#cite(<Saeed2009>, supplement: [113]).]
])
]

]

最后让我们简要考虑材料蕴涵（$→$）与英语 #en[if] 的意义比较。如果两者意思相同，那么根据#ref(<sec:4>, supplement: none)中材料蕴涵的真值表，#exr("ex:9.6") 中的句子除了一个之外都应为真。（读者可参考真值表来确定这些句子中哪个被预测为假。）然而，大多数英语说话人觉得所有这些句子都很古怪；许多说话人不愿意把它们中的任何一个称为真。

#ex[
#sublist[
#sub("a.", [
If Socrates was a woman then $1+1=3$. #linebreak()
])
#sub("b.", [
If 2 is odd then 2 is even.#footnote[#link("http://en.wikipedia.org/wiki/Material_conditional")[http://en.wikipedia.org/wiki/Material_conditional]]#linebreak()
])
#sub("c.", [
If a triangle has three sides then the moon is made of green cheese.#linebreak()
])
#sub("d.", [
If the Chinese invented gunpowder then Martin Luther was German.
])
]

]

同样，把 #exr("ex:9.7") 中的英语 #en[if] 分析为材料蕴涵，会根据#en[否定后件式]规则预测一些不太可能的推理。

#ex[
#sublist[
#sub("a.", [
If you’re hungry, there’s some pizza in the fridge.#linebreak()
  (predicted inference: \#If there’s no pizza in the fridge, then you’re not hungry.)#linebreak()
])
#sub("b.", [
If you really want to know, I think that dress is incredibly ugly.#linebreak()
  (predicted inference: \#If I don’t think that dress is ugly, then you don’t really want to know.)
])
]

]

#exr("ex:9.6") 中那些“真”句子的部分古怪之处，与材料蕴涵严格按真值定义这一事实有关；两个命题的意义之间不必有任何联系。另一方面，英语 #en[if] 通常只在两个命题确实有某种合理联系时才使用。这种偏好能否纯用语用学术语解释是一个有趣问题，同样有趣的是我们需要为英语 #en[if] 识别多少涵义，以及这些涵义中是否有任何一个等价于 $→$。我们将在#ref(<sec:19>, supplement: none)回到这些问题。本章聚焦于 #en[and] 和 #en[or] 的意义。

==== 论 #en[and] 的歧义 <sec:9.2.1>
在#ref(<sec:8>, supplement: none)中我们提到，英语 #en[and] 的顺序（“然后”）用法可以被分析为由方式准则驱动的一般化会话隐涵，假定其语义内容只是逻辑 #en[and]（$∧$）。如上所述，另一种分析主张英语 #en[and] 是多义的，逻辑 #en[and]（$∧$）与顺序“然后”是两个不同涵义。显然在适当语境中 #en[and] 的两种用法都可能；例（#exr("ex:9.8")a）（像上面的（#exr("ex:9.1")a））是逻辑 #en[and] 用法的实例，而（#exr("ex:9.8")b）（像上面的（#exr("ex:9.1")b–c））最自然地解释为涉及顺序“然后”用法。问题是我们是在处理语义歧义（两个不同涵义）还是语用推理（一个涵义加一个潜在会话隐涵）。我们如何在两种分析之间作出决定？

#ex[
#sublist[
#sub("a.", [
Hitler was Austrian and Stalin was Georgian.#linebreak()
])
#sub("b.", [
They got married and had a baby.
])
]

]

Horn #cite(<Horn2004>) 提到反对 #en[and] 词汇歧义分析的几个论据：

#xenum((
[#en[and] 的同样两种用法出现在大多数（如果不是所有）语言中。在语义歧义分析下，（几乎）每一种语言中的相应连词都会恰好以与英语相同的方式有歧义。],
[没有自然语言包含一个会在“并且也”与“并且更早”读法之间有歧义的连词 #en[shmand]，使得 #en[They had a baby shmand they got married] 可以被解释为非时间性的（逻辑 #en[and]），或被解释为“他们有了孩子，而在此之前他们结了婚”。],
[不仅时间不对称，而且因果不对称（“并且因此”，如（#exr("ex:9.4")a）所例示）都需要被当作一个不同涵义。并且各种其他用法（涉及连词的“更强”或更具体用法）在不同话语语境中出现。我们准备识别多少涵义？],
[当两个描述相关事件的分句只是并置时（#en[They had a baby. They got married.]），也会出现 #en[and] 所表现出的同样“歧义”。这表明顺序解释实际上不是由连词 #en[and] 贡献的。],
[顺序“然后”解释是可取消的，如 #exr("ex:9.9") 所示。这强烈表明我们正在处理的是会话隐涵而不是语义歧义。],
))

#ex[

They got married and had a baby, but not necessarily in that order.

]

总的来说，这些论据似乎相当有说服力。它们表明英语 #en[and] 不是多义的；其语义内容是逻辑 #en[and]（$∧$）。顺序“然后”用法可以被分析为一般化会话隐涵。

==== 论 #en[or] 的歧义 <sec:9.2.2>
正如#ref(<sec:4>, supplement: none)中指出的，关于 #en[or] 的意义也会出现类似问题。英语词 #en[or] 可以用于相容意义（$∨$）或排斥意义（XOR）。相容读法在（#exr("ex:9.10")a–b）中最可能，而排斥读法在（#exr("ex:9.10")c–d）中最可能。

#ex[
#sublist[
#sub("a.", [
Mary has a son or daughter.#footnote[Barbara Partee, 2004 lecture notes. #link("http://people.umass.edu/partee/RGGU_2004/RGGU047.pdf")[http://people.umass.edu/partee/RGGU_2004/RGGU047.pdf]] #linebreak()
])
#sub("b.", [
We would like to hire a sales manager who speaks  Chinese or  Korean.#linebreak()
])
#sub("c.", [
I can’t decide whether to order fried noodles or pizza.#linebreak()
])
#sub("d.", [
Stop or I’ll shoot!#footnote[Saeed#cite(<Saeed2009>, supplement: [113]).]
])
]

]

芭芭拉·帕蒂指出，像 #exr("ex:9.11") 这样的例子有时被引用为只有排斥读法才可能的句子；但实际上这类例子并不区分两种涵义。在这些情况下，我们对世界的了解清楚表明两个选项不可能同时为真。她说这类情况涉及“内在相互排斥的选项”。因为我们知道 $p ∧ q$ 在这类例子中不可能为真，$p∨ q$ 和 $p "XOR" q$ 无法区分；如果一个为真，另一个也必定为真。

#ex[
#sublist[
#sub("a.", [
Mary is in Prague or she is in Stuttgart.#footnote[Barbara Partee, 2004 lecture notes. #link("http://people.umass.edu/partee/RGGU_2004/RGGU047.pdf")[http://people.umass.edu/partee/RGGU_2004/RGGU047.pdf]] #linebreak()
])
#sub("b.", [
Christmas falls on a Friday or Saturday this year.
])
]

]

Grice #cite(<Grice1978>) 论证说，英语 #en[or] 像 #en[and] 一样不是多义的。相反，其语义内容是相容的 #en[or]（$∨$），排斥读法通过由数量准则驱动的会话隐涵产生。

事实上，使用 #en[or] 可以触发不止一个隐涵。如果说话人说 #en[p or q] 但实际上知道 #en[p] 为真或 #en[q] 为真，他就没有达到所要求或预期的信息量。因此陈述 #en[p or q] 触发隐涵：说话人不知道 #en[p] 为真或 #en[q] 为真。同样推理，它触发隐涵：说话人不知道 #en[p] 和 #en[q] 各自为假。现在如果 #en[p] 和 #en[q] 都为真，并且说话人知道这一点，那么说 #en[p and q] 会更有信息量（因而更符合预期）。如果他反而说 #en[p or q]，他就违反了数量准则。因此陈述 #en[p or q] 也触发隐涵：说话人没有立场断言 #en[p and q]。

所以在可以合理预期说话人知道 #en[p and q] 是否为真的语境中，陈述 #en[p or q] 将触发隐涵： #en[p and q] 不为真，从而产生排斥读法。当对说话人的知识不能作任何假定时，如何从格赖斯原则推导排斥读法就更难看出；人们提出了几种不同解释。但认为排斥读法通过会话隐涵产生的另一个理由是它可以被取消，例如 #en[I will order either fried noodles or pizza; in fact I might get both]。

Gazdar #cite(<Gazdar1979>, supplement: [81–82]) 提出了反对把英语 #en[or] 分析为多义的另一个论据。如果 #en[or] 在相容涵义与排斥涵义之间有歧义，那么当含有 #en[or] 的句子被否定时，结果也应 当有歧义，其涵义对应于 $¬(p ∨ q)$ 与 $¬ (p "XOR" q)$。关键区别在于：如果 $p ∧ q$ 为真，则 $¬(p "XOR" q)$ 为真而 $¬(p ∨ q)$ 为假。（读者应查阅#ref(<sec:4>, supplement: none)中的真值表以明白为什么如此。）例如，如果 #en[or] 有歧义，句子（#exr("ex:9.12")a）应当允许一种在玛丽既有儿子又有女儿时为真的读法，而（#exr("ex:9.12")b）应当允许一种我会允许女儿嫁给一个既抽烟又喝酒的男人的读法。然而对大多数英语说话人来说，（#exr("ex:9.12")a–b）的这些读法不可能，至少当句子以正常语调读出时。

#ex[
#sublist[
#sub("a.", [
Mary doesn’t have a son or daughter.#footnote[Barbara Partee, 2004 lecture notes. #link("http://people.umass.edu/partee/RGGU_2004/RGGU047.pdf")[http://people.umass.edu/partee/RGGU_2004/RGGU047.pdf]] #linebreak()
])
#sub("b.", [
The man who marries my daughter must not smoke or drink.
])
]

]

Grice #cite(<Grice1978>, supplement: [47]) 在讨论 #en[or] 意义的语境中提出了一条原则，他称为#en[修正的奥卡姆剃刀]：“涵义不应超出必要而被增殖。”这条原则会使我们倾向于把 #en[and] 和 #en[or] 这类词分析为只有一个涵义，其他用法通过语用推理派生，除非有明确证据支持多义。

=== 显明含义：弥合所说内容与所隐涵内容之间的鸿沟 <sec:9.3>
格赖斯模型似乎假定说话人意义（说话人意图传达的总意义）是句子意义（“所说内容”，即词本身语言编码的意义）加上隐涵之和。而且隐涵被假定不影响句子所表达命题的真值；真值被假定只取决于句子意义。#footnote[当然，隐涵本身也具有命题内容，即使字面句子意义为真，该内容也可能为真或为假/误导。]

然而在许多情况下，词本身语言编码的意义并不构成完整命题，因而不能被评价为真或假。格赖斯承认，像（#exr("ex:9.13")a）这样的句子所表达的命题是不完整的，其真值无法确定，直到代词和指示成分的所指被指定。大多数作者也假定，语言形式中的任何潜在歧义（如 #exr("ex:9.13")b 中的句法歧义和词汇歧义）都必须在句子的命题内容和真值条件能够确定之前得到解决。

#ex[
#sublist[
#sub("a.", [
She visited me here yesterday.#linebreak()
])
#sub("b.", [
Old men and women gathered at the bank.
])
]

]

确定指称和消歧都依赖语境，因而涉及有限种类的语用推理。然而事实证明，在许多情况下，需要更重要的语用推理才能确定句子的命题内容。Kent Bach（1994）识别出需要这种推理的两类情况：“如果句子在语义上#sc[欠确定]，就需要填补；如果说话人不能合理地被认为恰好意指句子所表达的意思，就需要充实。”

Bach 称为#sc[语义欠确定]的第一种类型，涉及即使在代词和指示成分的所指被确定、歧义被解决之后仍未能表达完整命题（某种能够为真或为假的东西）的句子；#exr("ex:9.14") 给出了一些例子。#footnote[例（#exr("ex:9.14")–#exr("ex:9.19")）改编自 Bach #cite(<Bach1994>)。]

#ex[
#sublist[
#sub("a.", [
Steel isn’t strong enough.#linebreak()
])
#sub("b.", [
Strom is too old.#linebreak()
])
#sub("c.", [
The princess is late.#linebreak()
])
#sub("d.", [
Tipper is ready.
])
]

]

在这些情况下，需要一种#sc[补全]（或“填补”缺失信息）的过程来产生完整命题。这涉及向命题意义添加未表达但隐含在原句子中的信息，如 #exr("ex:9.15") 所示。听者必须能够从语境和（或）关于世界的知识中提供这些信息。这些句子的真值只有在隐含成分被添加到明示表达的意义之后才能确定。

#ex[
#sublist[
#sub("a.", [
Steel isn’t strong enough \[to stop this kind of anti-tank missile\].#linebreak()
])
#sub("b.", [
Strom is too old \[to be an effective senator\].#linebreak()
])
#sub("c.", [
The princess is late \[for the party\].#linebreak()
])
#sub("d.", [
Tipper is ready \[to dance\].
])
]

]

#exr("ex:9.14") 中句子的欠确定性不是由于句法删除或省略；它们在语义上不完整，但在句法上并非不完整。（#exr("ex:9.16")–#exr("ex:9.17")）中的例子表明，出现在这类结构中的可能性可能是词汇上特定的，而且近义词在这方面可能不同。

#ex[
#sublist[
#sub("a.", [
\[\]The king has arrived \[at the palace\].
])
#sub("b.", [
\[\*\]The king has reached.
])
]

]

#ex[
#sublist[
#sub("a.", [
\[\]Al has finished \[speaking\].
])
#sub("b.", [
\[\*\]Al has completed.
])
]

]

Bach 讨论的第二种句子类型涉及那些“已经有一个完整命题，某种能够为真或为假的东西（假定语言上未指定的指称已被赋予，任何歧义已被解决），尽管它不是说话人所传达的那个命题”的句子。例如，想象一位母亲对因割破手指而大声哭泣的小儿子说（#exr("ex:9.18")a）。

#ex[
#sublist[
#sub("a.", [
You’re not going to die.#linebreak()
])
#sub("b.", [
You’re not going to die \[from this cut\].
])
]

]

显然她不是意图许诺长生不老，尽管她话语的字面意义似乎是这样说的。为了确定句子预期的命题内容，意义必须像（#exr("ex:9.18")b）所示那样被#sc[扩展]（或“充实”）。同样，听者必须能够从语境和（或）关于世界的知识中提供这一额外信息。这里需要的语用推理比给指示成分指派所指或解决词汇歧义所涉及的更为复杂。#exr("ex:9.19") 提供了进一步的例子，说明相同的句子结构如何根据关于世界的知识以不同方式扩展。

#ex[
#sublist[
#sub("a.", [
I have eaten breakfast \[today\].#linebreak()
])
#sub("b.", [
I have eaten caviar \[before\].#linebreak()
])
#sub("c.", [
I have nothing to wear \[nothing appropriate for a specific event\].#linebreak()
])
#sub("d.", [
I have nothing to repair \[nothing at all\].
])
]

]

Bach 用#sc[隐含补足]（impliciture）这一术语来指本节所例示的那类推理。这个标签的选择并不理想，因为 #en[impliciture] 和 #en[implicature] 这两个词看起来太相似。在关联理论中，一个非常相似的概念以#sc[显明含义]（explicature）的标签被讨论，#footnote[Sperber & Wilson #cite(<SperberWilson1986>)、Carston #cite(<Carston1988>)。] 表达这样的想法：句子明示表达的内容需要被阐明，以到达说话人意图的完整句子意义。在下面的讨论中，我们将采用#sc[显明含义]这一术语。#footnote[我们暂时忽略 Bach 的 impliciture 概念与关联理论的 explicature 概念之间相对较小的差异；参见 Bach #cite(<Bach2010>) 的讨论。]

Bach #cite(<Bach1994>, supplement: [11]) 如下描述“隐含补足”（=显明含义）与隐涵之间的区别：

#quotebox[
尽管隐含补足和隐涵都超出了话语中明示的内容，但它们以不同方式这样做。隐涵内容与所说内容是完全分离的，并从所说内容（更准确地说，从说出它的行为）推断出来。所说内容是一个命题，而除此之外所传达的是概念上独立的命题，一个也许与所说内容没有共同成分的命题……
]

#quotebox[
相比之下，隐含补足由话语的明示内容通过概念强化构建起来……它产生的是如果话语中包含适当的词汇材料就会被完全明示的内容。正如名称所示，隐含补足隐含于所说内容之中，而隐涵则由所说内容的（说出）所暗示。
]

换句话说，隐涵与句子意义不同。它们是在句子意义之外传达的，并具有独立的真值。一个真陈述可能触发假隐涵，反之亦然。显明含义则相当不同。在显明含义被添加到词的字面意义之前，句子的真值无法确定。

由于显明含义涉及语用推理，我们必须承认语用推理可以影响真值条件内容这一事实。支持同一结论的进一步证据将在下一节讨论。

=== 隐涵与语义学/语用学边界 <sec:9.4>
在#ref(<sec:1>, supplement: none)中，我们把表达的语义内容定义为与词本身相关联、独立于语境的意义。我们把语用意义定义为由表达在特定语境中使用方式产生的意义。我们初步把句子意义描述为确立句子的真值条件，这似乎暗示句子的语义内容包含且仅包含那些影响真值的元素。正如我们在本章引言中指出的，语用学早期工作大多作同样的假定，把“真值条件意义”用作“句子意义”的同义词。然而我们对显明含义的讨论表明这一观点过于简单：显明含义是有助于确定真值条件的语用推理。对 这一简单观点的进一步挑战来自一般化会话隐涵的研究。

在上面第 #ref(<sec:9.2>, supplement: none) 节中，我们提出了有说服力的证据，表明 #en[and] 的顺序“然后”用法不是由于词汇歧义（多义），而必定是语用推理。它常被引用为一般化会话隐涵的典型例子。然而，正如 Levinson #cite(<Levinson1995>)、Levinson #cite(<Levinson2000>) 等人所指出的，在（#exr("ex:9.20")–#exr("ex:9.21")）这样的例子中，这一推理确实影响句子的真值条件。句子（#exr("ex:9.20")a）可以在（#exr("ex:9.20")b）被判断为假的同一语境中被判断为真。这一差异只能是由于 #en[and] 的顺序解释；如果 #en[and] 只意味着 $∧$，那么两个句子逻辑等价。同样，如果 #en[and] 只意味着 $∧$，那么 #exr("ex:9.21") 应当是矛盾式；它实际上不是，只能是由于 #en[and] 的顺序解释。

#ex[
#sublist[
#sub("a.", [
If the old king has died of a heart attack and a republic has been declared, then Tom will be quite content.#footnote[Cohen#cite(<Cohen1971>, supplement: [58]).]
])
#sub("b.", [
If a republic has been declared and the old king has died of a heart attack, then Tom will be quite content.#footnote[Gazdar#cite(<Gazdar1979>, supplement: [69]).]
])
] 
]

#ex[

If he had three beers and drove home, he broke the law; but if he drove home and had three beers, he did not break the law.

]

这类例子已经被广泛辩论，人们提出了各种分析。例如，关联理论的拥护者论证说 #en[and] 的顺序“然后”用法是一种显明含义：一种对真值条件有贡献的语用推理。#footnote[Carston #cite(<Carston1988>)、Carston #cite(<Carston2004>)。] 对于格赖斯和“新格赖斯派”识别为一般化会话隐涵的大多数（如果不是所有）推理，也提出了类似分析：在关联理论中它们一般被当作显明含义。

这一争议太复杂，无法在这里详细处理，但我们可以顺带作一个观察。在#ref(<sec:8>, supplement: none)开头我们提供了一个例子（船长和大副的故事），说明如何用一个真陈述来隐涵假的东西。那个例子涉及特殊化会话隐涵，但用一般化会话隐涵也可以做同样的事。下面这个例子涉及标度隐涵。它取自一则关于毕加索著名壁画《格尔尼卡》在佛朗哥死后如何回到西班牙的新闻报道。在这个语境中，短语 #en[Not all of them] 根据数量准则隐涵 #en[not none]（即“我有其中一些”），因为 #en[none] 是比 #en[not all] 更强的（更有信息量的）词项。

#ex[

  To demonstrate that the  Spanish Government had in fact paid Picasso to paint the mural in 1937 for the Paris International Exhibition, Mr. Fernandez Quintanilla had to secure documents in the archives of the late Luis Araquistain, Spain’s Ambassador to France at the time. But Araquistain’s son, poor and opportunistic, demanded \$2 million for the archives, which Mr. Fernandez Quintanilla rejected as outrageous. He managed, however, to obtain from the son photocopies of the pertinent documents, which in 1979 he presented to Roland Dumas \[Picasso’s lawyer\]… #linebreak()
  “This changes everything,” a startled Mr. Dumas told the  Spanish envoy when he showed him the photocopies of the Araquistain documents. “You of course have the originals?” the lawyer asked casually. “#strong[#en[Not all of them]],” replied Mr. Fernandez Quintanilla, not lying but not telling the truth, either.#linebreak()
   \[#en[The New York Times], November 2, 1981; cited in Horn#cite(<Horn1992>)\]

]

费尔南德斯·金塔尼利亚先生没有说谎，因为他陈述的字面句子意义为真。但他也没有完全说真话，因为他的陈述触发了一个为假的隐涵（而且显然意在被触发）；事实上他一件原作都没有。

这类例子表明，一般化会话隐涵可以用来传达假信息，即使句子的字面意义为真。如果把这些一般化会话隐涵当作显明含义，就很难解释这一事实，因为显明含义没有独立于字面句子意义的真值。相反，显明含义代表确定句子真值所需的推理。

=== 为什么数词很特殊 <sec:9.4.1>
标度隐涵在近来的语用学文献中受到了极大关注。许多早期讨论严重依赖涉及基数词的例子，基数词似乎形成一个自然标度（1、2、3……）。然而，各种作者指出数字的行为不同于其他标度词项。

Horn #cite(<Horn2004>) 用（#exr("ex:9.23")–#exr("ex:9.25")）中的例子引出这一差异。在标度 <#en[none, some, many, all]> 上，#en[all] 是比 #en[many] 更强的（更有信息量的）词项。因此根据数量准则，A 在 #exr("ex:9.23") 中使用 #en[many] 蕴涵“（至少）许多”，并隐涵“不是全部”。#footnote[这里 #en[many] 按比例意义使用；参见#ref(<sec:14>, supplement: none)的讨论。] B 的回答说明该隐涵在当前情境中实际上不成立；但这并不使句子的命题内容为假。这就是为什么 B 以 #en[No] 开始回答（如 B1）会不自然。回答 B2 的可接受性来自隐涵是可取消的。

#ex[

A: Did many of the guests leave?#linebreak()
B1: ?No, all of them.#linebreak()
B2: Yes, (in fact) all of them.

]

如果数词以与其他标度词相同方式运作，我们会期望 A 在 #exr("ex:9.24") 中使用 #en[two] 蕴涵“至少两个”并隐涵“不多于两个”。然而，如果 B 实际上确实有两个以上的孩子，这里 B 用 #en[No] 而不是 #en[Yes] 回答似乎更自然。这表明 B 是在拒绝问题的字面命题内容，而不是拒绝隐涵。

#ex[

A: Do you have two children?#linebreak()
B1: No, three.#linebreak()
B2: ?Yes, (in fact) three.

]

这类例子表明像 #en[two] 这样的数词允许两种不同读法：“至少 2”读法与“恰好 2”读法，并且两者都不是作为隐涵从另一个派生出来的。A 在 #exr("ex:9.24") 中的问题最自然地解释为涉及“恰好”读法。然而存在某些语境（例如讨论面向有两个或更多孩子的家庭的政府补贴），其中“至少”读法会更受偏好，在这种语境中回答 B2 会更自然。

例（#exr("ex:9.25")a）在数词的“恰好 3”读法下可接受，按该读法，无论实际数字大于三还是小于三，#en[not three] 都被判断为真。（#exr("ex:9.25")b）不可接受这一事实表明 #en[like] 一词没有“恰好（或仅仅）喜欢”的读法。基于标度 <#en[hate, dislike, neutral, like, love/adore]>，使用 #en[like] 一词蕴涵“至少喜欢（=有正面感受）”，并隐涵“不多于喜欢（不是爱/非常喜欢）”。句子（#exr("ex:9.25")b）试图同时否定蕴涵和隐涵，结果不可接受。#footnote[当然，正如#ref(<sec:8>, supplement: none)末尾所指出的，给定适当语境并使用特殊标记语调，有时可以只否定隐涵，如：“She didn’t #sc[líke] the movie – she #sc[adóred] it.”]

#ex[
#sublist[
#sub("a.", [
\[\]Neither of us has three kids – she has two and I have four.
])
#sub("b.", [
\[\#\]Neither of us liked the movie – she adored it and I hated it.
])
]

]

Horn #cite(<Horn1992>) 指出另外几个把数词与其他标度词项区分开来的属性，这些属性也表明数词有两种不同读法：

#xenum((
[数学陈述不允许“至少”读法（#exr("ex:9.26")a）。此外，整数比非常精确的数字更可能允许“至少”读法（#exr("ex:9.26")b–c）。

#ex[
#sublist[
#sub("a.", [
\[\*\]$2+2=3$ (should be true under “at least 3” reading)
])
#sub("b.", [
\[\]I have \$200 in my bank account, if not more.
])
#sub("c.", [
\[\]I have \$201.37 in my bank account, \#if not more.
])
]

]],
[数词标度可能根据语境而颠倒（#exr("ex:9.27")–#exr("ex:9.28")）；这种颠倒在其他标度词项上不可能（#exr("ex:9.29")）。

#ex[
#sublist[
#sub("a.", [
That bowler is capable of breaking 100 (he might even score 150).#linebreak()
])
#sub("b.", [
That golfer is capable of breaking 100 (he might even score 90).
])
]

]

#ex[
#sublist[
#sub("a.", [
You can survive on 2000 calories per day (or more).#linebreak()
])
#sub("b.", [
You can lose weight on 2000 calories per day (or less).
])
]

]

#ex[
#sublist[
#sub("a.", [
He ate some of your mangoes, if not all/\*none of them.#linebreak()
])
#sub("b.", [
This classroom is always warm, if not hot/\*cool.
])
]

]],
[“至少”解释只在数词的分配读法下可能，在集合读法下不可能（#exr("ex:9.30")）；其他标度量词则不是这样（#exr("ex:9.31")）。

#ex[
#sublist[
#sub("a.", [
Four salesmen have called me today, if not more.#linebreak()
])
#sub("b.", [
Four students carried this sofa upstairs for me, \#if not more.
])
]

]

#ex[
#sublist[
#sub("a.", [
Most of the students have long hair, perhaps all of them.#linebreak()
])
#sub("b.", [
Most of the students surrounded the stadium, perhaps all of them.
])
]

]],
[当数词是疑问句的焦点时，“至少”解释不受偏好（#exr("ex:9.32")），但其他标度量词不是这样（#exr("ex:9.33")）：

#ex[

Q: Do you have two children?#linebreak()
A1: No, three.#linebreak()
A2: ?Yes, in fact three.

]

#ex[

Q: Are many of your friends linguists?#linebreak()
A1: ??No, all of them.#linebreak()
A2: Yes, in fact all of them.

]],
))

一种可能的分析是把“至少 #en[n]”读法与“恰好 #en[n]”读法之间的交替当作一种系统多义。支持这种看法的证据来自以下观察：像 #exr("ex:9.34") 这样的句子在给定情境中可以具有不同真值，取决于选择数词的哪种读法：

#ex[

If Mrs. Smith has three children, there will be enough seatbelts for the whole family to ride together.

]

如果所讨论的汽车恰好只有五个安全带，这个句子在“恰好 #en[n]”读法下很可能为真，但在“至少 #en[n]”读法下为假。额外支持来自这些涵义之间潜在的对立性，如下面的谜语所示：

#ex[

Q: How many months have 28 days?#linebreak()
A: All of them.

]

问题的最显著解释涉及“恰好 #en[n]”涵义，但答案迫使我们用“至少 #en[n]”涵义重新解释问题。

然而，大多数语用学家似乎更愿意把数词当作在两种读法之间欠指定或不确定，给定语境中的预期读法由显明含义确定。#footnote[例如参见 Horn #cite(<Horn1992>) 和 Carston #cite(<Carston1998>)。]

=== 结语 <sec:9.5>
探索格赖斯理论含义的大量工作迫使我们承认，格赖斯关于语义学与语用学边界的相对简单看法并不站得住脚。语用学早期工作常假定语用推理不影响话语的真值条件内容，除了消歧、给代词指派所指等所需有限数量的语境信息。按照这种观点，语义内容等价于真值条件意义。

本章讨论了语用推理确实对真值条件内容有贡献的各种方式。我们看到一些（至少）一般化会话隐涵影响真值条件，也看到其他类型的语用推理——我们称为显明含义——是确定句子真值所需的。在#ref(<sec:11>, supplement: none)中我们讨论相反类型的挑战，即规约意义（语义内容）不对句子真值条件意义有贡献的情况。但首先，在#ref(<sec:10>, supplement: none)中，我们讨论一种称为#sc[间接言语行为]的特殊类型会话隐涵。

#readingbox([延伸阅读], [
Birner #cite(<Birner20122013>, supplement: [ch. 3]) 对这里讨论的问题作了良好概述，包括关联理论与 Levinson 和 Horn 的“新格赖斯”方法的非常有用的比较。Horn #cite(<Horn2004>) 和 Carston #cite(<Carston2004>) 对隐涵近期工作提供了有益综述，Horn 从新格赖斯视角，Carston 从关联理论视角。Bach #cite(<Bach2010>) 讨论了他的“隐含补足”概念与关联理论“显明含义”概念的差异。Geurts #cite(<Geurts2011>) 对标度隐涵和数量隐涵作了良好介绍和详细分析。
])

#readingbox([讨论练习], [
#para[A. Explicature.]

指出为评价下列每个例子的真值所必需的显明含义：#footnote[例（3–5）取自 Carston & Hall #cite(<CarstonHall2012>)。]

#xenum((
[他到银行太早了。],
[所有学生都必须通过语音学。],
[再没有人去那里了。],
[要在伦敦买房子你需要钱。],
[\[Max: 派对怎么样？进行得顺利吗？\]#linebreak() Amy：饮料不够，而且大家都早早走了。],
))

#para[B. Pragmatics in the lexicon.]

Horn #cite(<Horn1972>)、Horn #cite(<Horn2004>) 观察到许多语言都有表达肯定量化的词项，包括存在量化（#en[some, somebody, sometimes] 等）和全称量化（#en[all, everybody, always] 等）。表达存在量词否定的词项也相当常见，例如 #en[no] =“不是+一些/不是任何”；#en[nobody] =“不是+某人/不是任何人”；#en[never] =“不是+某个时候/从不是任何时候”；等等。然而，很少有（如果有的话）语言有充当全称量词否定对应词 的词项：\*#en[nall]“不是全部”；\*#en[neverybody]“不是每个人”；\*#en[nalways]“不是总是”；等等。在大多数语言中表达这些概念至少需要两个词。试着为这一词汇不对称提出一种语用解释。（#en[提示]：想想各种类型的量化词可能触发哪些种类的隐涵。）
])
