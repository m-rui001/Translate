#import "../template.typ": *
#import "../refs.typ": *

== 情态 <sec:16>
=== 可能性与必然性 <sec:16.1>
Kai von Fintel #cite(<vonFintel2006>, supplement: [20]) 把#sc[情态]定义为“与可能性和必然性的表达有关的一类语言意义”。大多数（如果不是所有）语言都有表达这些概念的词汇手段，例如 #en[It is possible that…] 或 #en[It is necessary that…]，但本章将聚焦于可以语法地表达的那类情态，例如通过动词词缀、小品词或助动词。在英语中，情态主要由#sc[情态助动词]表达：#en[may, might, must, should, could, ought to] 等。（短语 #en[have to] 常被包含在英语情态词的讨论中，因为它是 #en[must] 的近义词；但它不具有英语真正助动词的独特句法分布，而且句法差异有时具有语义后果。）

在第 #ref(<sec:16.2>, supplement: none) 节中，我们沿两个基本维度概述情态意义的范围。第一个是力度或确定程度（例如 #en[must] 据说比 #en[might]“更强”）。第二个维度是所表达的确定性或不确定性类型，例如知识的确定性、权威的要求等。正如我们将在第 #ref(<sec:16.2.1>, supplement: none) 节看到的，许多语言有情态形式可用于两种或更多不同类型的情态。我们将看到一些证据表明这类形式是多义的，但也有一些理由挑战这一假定。

在第 #ref(<sec:16.3>, supplement: none) 节中，我们概述一种把情态算子分析为量词的非常有影响的分析，并说明这如何解释第 #ref(<sec:16.2.1>, supplement: none) 节讨论的一些令人困惑的观察。在第 #ref(<sec:16.4>, supplement: none) 节中，我们讨论语言之间在情态意义如何被包装方面的变异，并说明量化分析如何解释这些差异。在第 #ref(<sec:16.5>, supplement: none) 节中，我们聚焦于一种重要类型的情态，称为#sc[认识]情态，它表达依据说话人所知而产生的确定程度。一些作者声称认识情态不是话语命题内容的一部分；我们回顾几种支持相反结论的证据。

=== 情态意义的范围：力度与类型 <sec:16.2>
正如我们在#ref(<sec:14>, supplement: none)中指出的，情态可以被看作与基本命题（#en[p]）结合形成新命题（#en[It is possible that p] 或 #en[It is necessarily the case that p]）的算子。语法情态标记所能表达的意义范围沿两个基本语义维度变化。#footnote[Hacquard #cite(<Hacquard2011>)。] 第一，一些标记比其他标记“更强”。例如，（#exr("ex:16.1")a）中的陈述比（#exr("ex:16.1")b）表达说话人对基础命题（#en[Arthur is home by now]）为真更强的承诺，而（#exr("ex:16.1")b）又比（#exr("ex:16.1")c）表达更强的承诺。

#ex[
#sublist[
#sub("a.", [
Arthur #en[must/has to] be home by now.#linebreak()
])
#sub("b.", [
Arthur #en[should] be home by now.#linebreak()
])
#sub("c.", [
Arthur #en[might] be home by now.
])
]

]

第二，事实证明用于定义情态的“可能性”和“必然性”概念各包括各种子类型。换句话说，一个命题可以以几种不同方式成为可能为真或必然为真。讨论最广泛的两种类型，#sc[认识]情态与#sc[道义]情态，在（#exr("ex:16.2")–#exr("ex:16.3")）中说明。

#ex[
#sublist[
#sub("a.", [
John didn’t show up for work. He #en[must] be sick. #linebreak() #h(1fr) \[spoken by co-worker; Epistemic\]#linebreak()
])
#sub("b.", [
John didn’t show up for work. He #en[must] be fired.  #linebreak()  #h(1fr) \[spoken by boss; Deontic\]
])
]

]

#ex[
#sublist[
#sub("a.", [
The older students #en[may] leave school early (unless the teachers watch them carefully). #h(1fr) \[Epistemic\]#linebreak()
])
#sub("b.", [
The older students #en[may] leave school early (if they inform the headmaster first). #h(1fr) \[Deontic\]
])
]

]

认识情态相对于说话人对情境的知识指示可能性与必然性，即考虑到可用证据，命题是否可能或必然为真。道义情态相对于与当前情境相关的某个权威人物或行为准则指示可能性与必然性，即命题的真是否被相关权威要求或允许。例（#exr("ex:16.2")a）和（#exr("ex:16.3")a）说明认识子类型，其中 #en[He must be sick] 意味着“基于可用证据，我被迫得出结论：他病了”；#en[The older students may leave school early] 意味着“基于我对当前情境的了解，我不知道有任何事情会阻止高年级学生提前离校”。例（#exr("ex:16.2")b）和（#exr("ex:16.3")b）说道义子类型，其中 #en[He must be fired] 意味着“某个权威人士要求解雇他”；#en[The older students may leave school early] 意味着“高年级学生得到适当权威的许可提前离校”。

情态的力度（可能性与必然性）常被称为情态“力度”（force），情态类型（例如认识与道义）常被称为情态“味道”（flavor）。

=== 情态词是多义的吗？ <sec:16.2.1>
例（#exr("ex:16.2")–#exr("ex:16.3")）还说明了关于情态词的另一个重要事实：在英语中，如同在许多其他语言中，单一形式可以用来表达不止一种类型的情态。正如这些例子所示，#en[must] 和 #en[may] 都有两种不同用法，常被称为不同涵义：认识与道义。事实上，说话人可以创造玩弄这些不同涵义的双关语。一个这样的例子出现在下面这段出自英国作家 H. H. 芒罗（笔名“Saki”）的短篇小说《施瓦茨-梅特克卢姆方法》（1911）的文字中。故事中，一位英国年轻女子卡洛塔夫人在下车舒展腿脚时意外被留在一条乡间火车站台上。她被误认为是当天要到来教当地一家人孩子的新家庭教师：

#quotebox[
她\[卡洛塔夫人\]还没来得及想下一步该怎么做，就面对一位衣着威严的女士，后者似乎正在长时间地在心里盘算她的衣着和相貌。“#en[你必定是霍普小姐]，我要来接的家庭教师，”那幽灵般的人用几乎不容争辩的语调说。“好吧，#en[如果我必须，我就必须]，”卡洛塔夫人用危险的温顺自语道。
]

“危险的温顺”听起来像是言辞矛盾，但在这种情况下它是字面真相；卡洛塔夫人新颖的教学方法把整个家庭搅得天翻地覆。

正如#ref(<sec:5>, supplement: none)所讨论的，#en[must] 的认识涵义与道义涵义之间这种对立性强烈表明该词是多义的。类似的论证也可以用于 #en[may]、#en[should] 等。情态语法标记的这种表面多义是语义分析需要处理的核心问题之一。但尽管有支持不同涵义（词汇歧义）的有力证据，还有其他证据可能使我们质疑这些变体读法是否真的涉及多义。

第一，正如我们在#ref(<sec:5>, supplement: none)中指出的，给定词形的不同涵义不太可能在另一种语言中具有相同翻译对应词。然而英语情态词的情况恰恰如此：像 #en[must] 和 #en[may] 这样的词的各种用法在许多其他语言中确实具有相同的翻译对应词。这一事实尤其引人注目，因为这些词不限于仅仅两种读法（认识与道义）；人们通常还识别出其他几种情态类型，它们可以用同样的情态助动词表达。例 #exr("ex:16.4") 说明情态词 #en[have to] 的一些用法；类似范围用法也可以为 #en[must]、#en[may] 等证明。（我们在下面第 #ref(<sec:16.3>, supplement: none) 节回到这些具体类型之间的差异。如下文所讨论，#sc[根]情态一词常被用作非认识类型的统称。）

#ex[
#sublist[
#sub("a.", [
It #en[has to] be raining. \[after observing people coming inside with wet umbrellas; #sc[epistemic] modality\]#linebreak()
])
#sub("b.", [
Visitors #en[have to] leave by six pm. \[hospital regulations; #sc[deontic]\]#linebreak()
])
#sub("c.", [
John #en[has to] work hard if he wants to retire at age 50. \[to attain desires; #sc[bouletic]\]#footnote[Example (#exr("ex:16.4")c) is adapted from Hacquard#cite(<Hacquard2011>). von Fintel#cite(<vonFintel2006>) offers the following definition: “#sc[Bouletic] modality, sometimes #sc[boulomaic] modality, concerns what is possible or necessary, given a person’s desires.”]#linebreak()
])
#sub("d.", [
I #en[have to] sneeze. \[given the current state of one’s nose; #sc[dynamic]\]#footnote[Von Fintel uses the term #sc[circumstantial] modality for what I have called #sc[dynamic] modality.    Huddleston & Pullum#cite(<HuddlestonPullum2002>, supplement: [178]) define dynamic modality as being “concerned with properties and dispositions of persons, etc., referred to in the clause, especially by the subject NP.” The most common examples of dynamic modality are expressions of ability with the modal #en[can].]#linebreak()
])
#sub("e.", [
To get home in time, you #en[have to] take a taxi. \[in order to achieve the stated purpose;   #sc[teleological]\]
])
] 
]

Hacquard #cite(<Hacquard2007>) 指出法语情态助动词也出现同样的用法范围：

#quotebox[
同样的情态词被用于表达各种类型的情态，这是一个稳健的跨语言概括。下面法语例子说明这一点。（#exr("ex:16.5")a）中的情态词获得认识解释（与所知、可用证据有关），而（#exr("ex:16.5")b–d）中的情态词获得“根”或“环境”解释（与基础世界的特定环境有关）：（#exr("ex:16.5")b）是道义情态（与许可/义务有关），（#exr("ex:16.5")c）是能力，（#exr("ex:16.5")d）是目标导向情态（与给定主语的特定目标相关的可能性/必然性）。

#ex[
#sublist[
#sub("a.", [
Il est 18 heures. Anne n’est pas au bureau. Elle #en[peut/doit] être chez elle.#linebreak()
#linebreak() ‘It’s 6:00pm. Anne is not in the office. She #en[may/must] be at home.’
])
#sub("b.", [
Le père de Anne lui impose un régime très strict. Elle #en[peut/doit] manger du brocoli.#linebreak()
#linebreak() ‘Anne’s father imposes on her a strict diet. She #en[can/must] eat broccoli.’
])
#sub("c.", [
Anne est très forte. Elle #en[peut] soulever cette table.#linebreak()
#linebreak() ‘Anne is very strong. She #en[can] lift this table.’
])
#sub("d.", [
Anne doit être à Paris à 17 heures. Elle #en[peut/doit] prendre le train pour aller à P.#linebreak()
#linebreak() ‘Anne must be in Paris at 5pm. She #en[can/must] take the train to go to P.’
])
] 
]

]

同一个词在两种语言中具有同样的多义模式有点不寻常。情态词的情况更令人惊讶：同一语义领域中的多个词形，每一个都有多种读法，却可以由不止一种、而是许多其他语言中的单一形式翻译。正常多义不是这样运作的。

英语情态助动词的第二个引人注目的事实是：上面按“力度”讨论的排序似乎在这些情态词的各种读法或用法中都成立。支持这一排序的语言证据来自（#exr("ex:16.6")–#exr("ex:16.7")）这样的例子。#footnote[例子来自 von Fintel #cite(<vonFintel2006>)。] 这些例子涉及道义读法；类似证据也可以为认识读法给出，如（#exr("ex:16.8")–#exr("ex:16.9")）所示。

#ex[
#sublist[
#sub("a.", [
You #en[should]/#en[ought] #en[to] call your mother, but of course you don’t #en[have to].#linebreak()
])
#sub("b.", [
\#You #en[have to] call your mother, but of course you #en[shouldn’t].
])
] 
]

#ex[
#sublist[
#sub("a.", [
I #en[should] go to confession, but I’m not going to.#linebreak()
])
#sub("b.", [
\#I #en[must] go to confession, but I’m not going to.
])
]

]

#ex[
#sublist[
#sub("a.", [
Arthur #en[should] be home by now, but he doesn’t #en[have to] be.#linebreak()
])
#sub("b.", [
\#Arthur #en[must/has to] be home by now, but he #en[shouldn’t] be.#linebreak()
  (bad on epistemic reading)#linebreak()
])
#sub("c.", [
Arthur #en[might] be home by now, but he doesn’t #en[have to] be.#linebreak()
])
#sub("d.", [
\#Arthur #en[must/has to] be home by now, but he #en[might] not be.#linebreak()
  (bad on epistemic reading)
])
]

]

#ex[
#sublist[
#sub("a.", [
\#Arthur #en[must/has to] be home by now, but I consider it unlikely.#linebreak()
  (bad on epistemic reading)#linebreak()
])
#sub("b.", [
\#Arthur #en[should] be home by now, but I consider it unlikely.#linebreak()
  (bad on epistemic reading)#linebreak()
])
#sub("c.", [
Arthur #en[might] be home by now, but I consider it unlikely.
])
]

]

这种证据会使我们为认识情态和道义情态定义如下层级。当然引人注目的是两个层级完全相同。这又不是我们在“正常”多义中预期发现的模式。

#ex[
#sublist[
#sub("a.", [
Epistemic modal strength hierarchy:#linebreak()
\[#sc[necessity]\] #h(1fr) \[#sc[possibility]\] #linebreak()
#h(1em) #en[must/have to] > #en[should/ought to] > #en[may/might/could]
])
#sub("b.", [
Deontic modal strength hierarchy:#linebreak()
\[#sc[obligation]\] #h(1fr)  \[#sc[permission]\]#linebreak()
#h(1em) #en[must/have to] > #en[should/ought to] > #en[may/might/could]
])
] 
]

语义分析的挑战在于以能够解释这些独特而令人惊讶属性的方式定义情态助动词的意义。下一节我们将描述一种非常有影响的分析，它在实现这一目标方面大有帮助。

=== 情态作为对可能世界的量化 <sec:16.3>
Angelika Kratzer #cite(<Kratzer1981>)、Kratzer #cite(<Kratzer1991>) 提出英语情态词实际上不是多义的。相反，她提出英语（像许多其他语言一样）只有一套情态算子，它们在情态类型（认识、道义等）方面欠指定（不确定）。情态的力度由词汇决定，个别情态词在语义上起一种对情境量化的量词作用。具体情态类型取决于语境所允许的情境范围。本节简要而通俗地介绍她的方法。

==== 一个简单的量化分析 <sec:16.3.1>
克拉策的分析建立在早先一个长期传统之上，该传统把情态助动词当作对可能世界量化的某种量词。（我们可以把可能世界想成可能情境或事态；换言之，“事物可能存在的各种方式”。）必然性标记起全称量词作用：它指示基础命题在所有可能事态中为真。可能性标记起存在量词作用：它指示至少存在一个基础命题为真的事态。

在#ref(<sec:14>, supplement: none)中我们引入了情态逻辑的两个符号：${◇}$ =“可能为真”；${□}$ =“必然为真”。#exr("ex:16.11") 中两个简单情态陈述的逻辑形式说明了这些符号的使用。

#ex[
#sublist[
#sub("a.", [
#en[Arthur must be at home]. #h(1fr) logical form: $□ "AT_HOME"(a)$#linebreak()
])
#sub("b.", [
#en[Arthur may be at home].    #h(1fr) logical form: $◇ "AT_HOME"(a)$
])
]

]

可能世界分析主张，#exr("ex:16.11") 中使用情态算子的逻辑形式表达与 #exr("ex:16.12") 中用标准逻辑量词陈述的形式相同的意义。#exr("ex:16.12") 中的 $w$ 是代表可能世界或事态的变项。因此在这种分析下，#en[Arthur must be home] 意味着命题 #en[Arthur is home] 在所有可能世界中为真，而 #en[Arthur might be home] 意味着它至少在一个可能世界中为真。

#ex[
#sublist[
#sub("a.", [
#en[Arthur must be at home]. #h(1fr) meaning: $∀ w ["AT_HOME"(a) " in " w]$#linebreak()
])
#sub("b.", [
#en[Arthur may be at home].                 #h(1fr) meaning: $∃ w ["AT_HOME"(a) " in " w]$
])
]

]

正如我们在第 #ref(<sec:16.2>, supplement: none) 节中指出的，像 #en[must] 和 #en[may] 这样的词允许认识和道义读法（以及其他读法）。这些不同类型（或“味道”）的情态可以通过对量化的不同限制来表示，即对被量化变项（$w$）可以指称的可能世界种类的不同限制。当 $w$ 可以遍历所有“认识上可及”的世界，即与说话人对实际情境所知一致的情境时，产生认识读法。当 $w$ 可以遍历所有“完全服从”世界，即相关权威的要求得到遵守的情境时，产生道义读法。这一分析在（#exr("ex:16.13")–#exr("ex:16.14")）中使用受限量词记号说明。

#ex[
#sublist[
#sub("a.", [
Epistemic: \[all $w$: $w$ is consistent with what I know about the actual world\] $"AT_HOME"(a) " in " w$#linebreak()
])
#sub("b.", [
Deontic: \[all $w$: $w$ is consistent with what the relevant authority requires\] $"AT_HOME"(a) " in " w$
])
]

]

#ex[
#sublist[
#sub("a.", [
Epistemic: \[some $w$: $w$ is consistent with what I know about the actual world\] $"AT_HOME"(a) " in " w$#linebreak()
])
#sub("b.", [
Deontic: \[some $w$: $w$ is consistent with what the relevant authority requires\] $"AT_HOME"(a) " in " w$
])
]

]

#exr("ex:16.12") 中的无限制量化表达逻辑可能性或必然性：声称命题 $p$ 在至少一个可想象情境中为真，或在每一个可想象情境中为真。这类陈述据说涉及#sc[真势]（alethic）情态。正如 von Fintel #cite(<vonFintel2006>) 指出的，“实际上很难在自然语言中找到令人信服的真势情态例子。”逻辑（或真势）可能性的一个例子可能是陈述“我可能从未出生”。我可以想象我不存在的事态（我父亲可能在战争中阵亡，我母亲可能选择上另一所学校等）；但这些事态中没有一个是认识上可能的，因为它们与我对现实世界的了解不一致。逻辑（真势）必然性的例子大概限于重言式、分析真陈述等；很难找到任何其他类型必须在每一个可想象情境中为真的陈述。

把情态词分析为量词说明了许多有趣事实。例如，#exr("ex:16.15") 中陈述的情态逻辑简单重言式表明两个情态算子中的任一个如何可以用另一个来定义。（#exr("ex:16.15")a）说，说 #en[p 可能为真] 等价于说 #en[p 为假并非必然]。（#exr("ex:16.15")b）说，说 #en[p 必然为真] 等价于说 #en[p 为假不可能]。

#ex[
#sublist[
#sub("a.", [
$(◇ p)  ↔ ¬ (□ ¬ p)$#linebreak()
])
#sub("b.", [
$(□  p)  ↔ ¬ (◇ ¬ p)$
])
]

]

事实证明标准逻辑的两个基本量词也可以以完全相同的方式相互定义，如 #exr("ex:16.16") 中的重言式所示。如果我们把必然性分析为全称量化、把可能性分析为存在量化，这种显著的平行性立即得到预测。

#ex[
#sublist[
#sub("a.", [
$∃ x [P(x)]   ↔ ¬ (∀ x [¬ P(x)])$#linebreak()
])
#sub("b.", [
$∀ x [P(x)]   ↔ ¬ (∃ x [¬ P(x)])$
])
]

]

我们在#ref(<sec:14>, supplement: none)中指出，在同一句子中组合量词和情态词常常导致辖域歧义。（#exr("ex:16.17")–#exr("ex:16.18")）中的例子从#ref(<sec:14>, supplement: none)重复。量化分析再次预测了这一事实：如果情态词真的是量词，那么（#exr("ex:16.17")–#exr("ex:16.18")）中的歧义就如预期那样来自两个量词的相互作用。

#ex[
#sublist[
#sub("a.", [
$∀ x["STUDENT"(x) → ◇ "FAIL"(x)]$#linebreak()
])
#sub("b.", [
$◇ ∀ x["STUDENT"(x) → "FAIL"(x)]$
])
]

]

#ex[
#sublist[
#sub("a.", [
$∃ x["SANCTION"(x) ∧ □  "BE-IMPOSED"(x)]$#linebreak()
])
#sub("b.", [
$□  ∃ x["SANCTION"(x) ∧ "BE-IMPOSED"(x)]$
])
]

]

虽然这一分析在许多方面运作良好，克拉策指出它在某些情况下作出错误预测。例如，假设亚瑟抢劫了一家银行，而抢银行违法。直观上我们会说（#exr("ex:16.19")a）在这个情境中为真。然而（#exr("ex:16.19")b）中所示的分析实际上预测相反，因为在与法律要求一致的所有可能世界中，没有人抢银行。特别是，亚瑟在那些世界中不抢银行（也不犯任何其他罪），因此不会进监狱。

#ex[
#sublist[
#sub("a.", [
#en[Arthur must go to prison]. #h(1fr) \[Deontic\]#linebreak()
])
#sub("b.", [
\[all $w$: $w$ is consistent with what the law requires\] $"GO_TO_PRISON"(a)$ in $w$
])
]

]

同样，该分析预测（#exr("ex:16.20")a）和（#exr("ex:16.20")b）都应为真，因为在与法律要求一致的所有可能世界中前件都将为假。（回想#ref(<sec:4>, supplement: none)，当 $p$ 为假时，$p→ q$ 总被认为是真。）

#ex[
#sublist[
#sub("a.", [
#en[If Arthur has robbed a bank, he must go to prison].#linebreak()
])
#sub("b.", [
#en[If Arthur has robbed a bank, he must not go to prison].
])
]

]

再举一个例子，假设当犯下严重罪行时，法律允许政府没收罪犯的房子、汽车和其他资产以补偿受害者；但政府不得没收任何未犯罪者的资产。如果亚瑟被判犯有严重罪行，法官可能如实说出（#exr("ex:16.21")a）中的句子。但（#exr("ex:16.21")b）中的分析再次预测这一陈述应为假，因为不存在既与法律要求一致又使亚瑟犯罪的顺序可能世界，因此不存在他的资产可被没收的这样的世界。

#ex[
#sublist[
#sub("a.", [
#en[The state may confiscate Arthur’s assets]. #h(1fr)  \[Deontic\]#linebreak()
])
#sub("b.", [
\[some $w$: $w$ is consistent with what the law requires\]#linebreak()
  the state confiscates Arthur’s assets in $w$
])
]

]

这类例子的问题在于我们从一个与法律要求不一致的实际情境开始。情态的正确解释反映了这样一个假定：接下来发生的事情，作为对这一非理想情境的回应，应当尽可能接近法律所要求的理想。

==== 克拉策的分析 <sec:16.3.2>
克拉策通过论证对情态量词可用的可能世界集合的限制必须用两个部分来陈述，从而解决这个问题。第一部分她称为#sc[情态基础]，指定有资格被考虑的世界类别，即可及世界。第二部分她称为#sc[排序来源]，指定可及世界之间的排序。它识别那些可及世界中“最好的”或排名最高的世界。情态词的量化域正好包含这些最优（排名最高）的可及世界。

让我们看看这一方法如何适用于例（#exr("ex:16.19")a）。道义情态像其他类型的“根”情态一样需要#sc[环境]情态基础，即挑选出实际世界中某些相关环境成立的世界。在此例中，实际世界的相关环境之一是亚瑟抢劫了银行这一事实。这个例子中的相关排序来源是法律的要求：最优世界将是那些在给定环境下尽可能完全遵守法律的世界。这个句子解释的非形式表述在（#exr("ex:16.22")b）中给出。限制中的第一个分句代表情态基础，限制中的第二个分句代表排序来源。

#ex[
#sublist[
#sub("a.", [
#en[Arthur must go to prison]. #h(1fr)  \[Deontic\]#linebreak()
])
#sub("b.", [
\[all $w$: (the relevant circumstances of the actual world are also true in $w$) and (the law is obeyed as completely as possible in $w$)\] $"GO_TO_PRISON"(a)$ in $w$
])
]

]

认识情态词需要不同种类的情态基础和排序来源。两类情态基础之间的根本差异由 Hacquard #cite(<Hacquard2011>, supplement: [1494]) 总结如下：

#quotebox[
环境情态考察导致或允许事件发生的物质条件；认识情态考察说话人的知识状态，看事件是否与各种可用信息来源相容。
]

#sc[认识]情态基础，对于像（#exr("ex:16.23")a）中的认识情态词是相关的，它挑选出与关于实际世界所知一致的世界，即与可用证据一致的世界。认识情态词常常唤起#sc[刻板]排序来源：最优世界是那些在给定已知事实下尽可能紧密遵循正常、预期事件进程的世界。（#exr("ex:16.23")a）解释的非形式表述在（#exr("ex:16.23")b）中给出。

#ex[
#sublist[
#sub("a.", [
#en[Arthur must be at home]. (=#exr("ex:16.13")a) #h(1fr) \[Epistemic\]  #linebreak()
])
#sub("b.", [
\[all $w$: ($w$ is consistent with the available evidence) and (the normal course of events is followed as closely as possible in $w$)\] $"AT_HOME"(a)$ in $w$
])
]

]

这种对认识 #en[must] 意义的表述比（#exr("ex:16.13")a）中对同一例子暗示的分析更准确。那个较早分析会让我们预测 #en[Arthur must be at home] 蕴涵 #en[Arthur is at home]，因为实际世界是与说话人对实际世界所知一致的世界之一。但这个预测显然错误；说 #en[Arthur is at home] 比 #en[Arthur must be at home] 作出更确定的声称。通过在这种语境中使用 #en[must]，说话人暗示：“我没有直接知识，但基于证据，我无法想象一个亚瑟不在家的现实情境。”（#exr("ex:16.23")b）中刻板排序来源的使用有助于说明认识 #en[must] 的这种推理特征。它帮助我们理解为什么认识必然性陈述通常用副词 #en[evidently] 释义比用 #en[necessarily] 更好。#footnote[克拉策指出她理论的另一个优势是它提供了处理“分级情态”的更好方式，即像 #en[ought] 或 #en[should] 这样的“弱必然性”中等力度情态，以及像 #en[very likely] 或 #en[barely possible] 这样的短语。本章不讨论分级情态。]

克拉策提议的另一个重要部分是如下主张：英语和法语等语言中的情态助动词实际上不是多义的。克拉策提出像 #en[must] 和 #en[may] 这样的词的词汇条目只指定情态力度（即量词算子的选择），而它们在情态类型或“味道”（认识与道义等）方面是不确定的。情态类型取决于情态基础和排序来源的选择，而这些由语境（语言语境或一般语境）决定。

支持这一主张的部分证据是如下观察：情态类型可以被句中的状语短语或其他成分公开指定，如 #exr("ex:16.24") 所示。#footnote[来自 Hacquard #cite(<Hacquard2011>)。] 注意这些状语短语不感觉冗余，如果情态助动词作为词汇蕴涵指定了特定情态类型，它们大概会感觉冗余。对于没有明确指示情态类型的句子，预期类型将根据话语语境推断。

#ex[
#sublist[
#sub("a.", [
#sc[epistemic:]#linebreak()
(In view of the available evidence,) John #en[must/may] be the murderer.#linebreak()
])
#sub("b.", [
#sc[deontic:]#linebreak()
(In view of his parents’ orders,) John #en[may] watch TV, but he #en[must] go to bed at 8pm.#linebreak()
])
#sub("c.", [
#sc[ability:]#linebreak()
(In view of his physical abilities,) John #en[can] lift 200 lbs.#linebreak()
])
#sub("d.", [
#sc[teleological:]#linebreak()
(In view of his goal to get a PhD,) John #en[must] write a dissertation.#linebreak()
])
#sub("e.", [
#sc[bouletic:]#linebreak()
(In view of his desire to retire at age 50,) John #en[should] work hard now.
])
]

]

另一方面，Viebahn & Vetter #cite(label("Viebahn&Vetter2016")) 提出许多论据支持英语情态词真正多义的立场。这一看法也得到不同味道之间明显对立性的支持，如第 #ref(<sec:16.2.1>, supplement: none) 节开头讨论的段落那样的双关例子所例示。#footnote[正如 Hacquard #cite(<Hacquard2011>) 指出的，第 #ref(<sec:16.5>, supplement: none) 节讨论的辖域不对称性也可以被论证支持系统多义分析。] 这个问题复杂且有点争议，但对本书目的并不关键。当显得更方便时，我将继续把英语等语言中的情态词说成是“多义的”。

虽然克拉策的分析为我们第 #ref(<sec:16.2>, supplement: none) 节讨论的不寻常系统多义模式提供了优雅解释，但并非所有语法情态标记都以这种方式多义。下一节我们讨论情态类型似乎由词汇指定的情态词例子。

=== 跨语言变异 <sec:16.4>
在第 #ref(<sec:16.2.1>, supplement: none) 节中我们指出，单一情态形式用于几种不同类型的情态很常见；但也有很多语言不发生这种情况。即使在英语中，也并非所有情态词都允许认识和道义用法。#en[Might] 几乎只用于认识可能性，至少在主句中如此。#footnote[在间接引语类补足语中，#en[might] 可以起 #en[may] 的过去时形式作用，例如 #en[Mary said that I might visit her]。在这类语境中道义读法可能。（关于间接引语补足语中的“时态呼应”，参见#ref(<sec:21>, supplement: none)的讨论。）] #en[Can] 几乎只用于根情态，尽管否定形式 #en[cannot] 和 #en[can’t] 确实允许认识用法。这些例子表明，即使在英语中，情态力度和类型两者都可以由词汇指定也是可能的。

Matthewson #cite(<Matthewson2010>) 表明在 St’át’imcets（利卢埃特萨利什语）中，附着词情态标记在词汇上指定了情态类型，而情态力度由语境决定；参见 #exr("ex:16.25") 中的例子。在这方面，St’át’imcets 是英语的镜像。

#ex[
#sublist[
#sub("a.", [
#table(columns: 4, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [wá7=#strong[k’a]], [s-t’al], [l=ti=tsítcw-s=a], [s=Philomena], [be=#strong[#sc[epis]]], [#sc[stat]-stop], [in=#sc[det]=house-3sg.#sc[poss]=#sc[exis]], [#sc[nom]=Philomena])#linebreak() ‘Philomena must/might be in her house.’ #h(1fr)  \[only epistemic\]
])
#sub("b.", [
#table(columns: 3, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [lán=lhkacw=#strong[ka]], [áts’x-en], [ti=kwtámts-sw=a], [already=2sg.#sc[subj]=#strong[#sc[deon]]], [see-#sc[dir]], [#sc[det]=husband-2sg.#sc[poss]=#sc[exis]])#linebreak() ‘You must/can/may see your husband now.’ #h(1fr)  \[only deontic\]
])
] 
]

St’át’imcets 数据可以大致按 #exr("ex:16.26") 暗示的思路分析：情态标记 #en[=k’a] 和 #en[=ka] 都用一个在力度方面欠指定的量词来定义，但它们在词汇上指定不同的情态类型（或味道）：

#ex[
#sublist[
#sub("a.", [
Epistemic = #en[k’a]:#linebreak()
‘Philomena must/might be in her house.’ (#exr("ex:16.25")a)#linebreak()
\[#sc[all/some] $w$: ($w$ is consistent with the available evidence) and (the normal course of events is followed as closely as possible in $w$)\] $"AT_HOME"(p)$ in $w$
])
#sub("b.", [
Deontic = #en[ka]:#linebreak()
‘You must/can/may see your husband now.’ (#exr("ex:16.25")b)#linebreak()
\[#sc[all/some] $w$: (the relevant circumstances of the actual world are also true in $w$) and (the requirements of the relevant authority are satisfied as completely as possible in $w$)\] hearer sees husband in $w$
])
] 
]

St’át’imcets 与英语之间的这一对比为如下结论提供了额外支持：情态力度或情态类型，或两者，都可以由词汇指定。两种模式都可能在单一语言中发现。马来语情态词 #en[mesti]“必须”像其英语对应词一样，既有认识用法也有道义用法。马来语情态词 #en[mungkin]“大概、可能”只有认识用法，但承诺的力度依赖语境，很像 St’át’imcets 中的附着词情态标记。

Van der Auwera & Ammann（2013）报告了一项对 207 种语言中情态标记的研究，聚焦于单一情态形式是否可用于表达认识和道义两种情态。他们报告在其样本中不到一半（102 种）语言中这是可能的：在 105 种语言中，所有情态标记都在词汇上指定为认识或道义/根，不可能有歧义。样本中只有 36 种语言像英语和法语那样，既有在认识与道义读法之间有歧义的可能性标记（#en[may]），也有必要性标记（#en[must]）。在其余 66 种语言中，有一种力度（可能性“可能”或必然性“必须”）的情态标记在认识与道义读法之间有歧义；但另一种力度没有。

同时具有可能性和必然性歧义标记的 36 种语言大多在欧洲使用，且大多数用助动词表达情态；但两种倾向都不是绝对的。西格陵兰语（爱斯基摩语）是用动词后缀表达情态的非欧洲成员。后缀 #en[-ssa]“必须”在（#exr("ex:16.27")a）中有道义/根必然性读法，在（#exr("ex:16.27")b）中有认识必然性读法。后缀 #en[-sinnaa]“能”在（#exr("ex:16.28")a）中有根可能性读法，在（#exr("ex:16.28")b）中有认识可能性读法。

#ex[
#sublist[
#sub("a.", [
Inna-jaa-#en[ssa]-atit.#linebreak()go.to.bed-early-#sc[nec-ind].2sg#linebreak() ‘You must go to bed early.’ #h(1fr)  \[#sc[deontic]\]
])
#sub("b.", [
Københavni-mii-#en[ssa]-aq.#linebreak()Copenhagen-be.in-#sc[nec-ind].3sg#linebreak() ‘She must be in Copenhagen.’ #h(1fr)  \[#sc[epistemic]\]
])
] 

]

#ex[
 Timmi-#en[sinnaa]-vuq.#linebreak()fly-can-#sc[ind].3sg#linebreak() ‘It can fly.’ #h(1fr)  \[#sc[root]\]

]

#ex[
 #table(columns: 3, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Nuum-mut], [aalla-reer-#en[sinnaa]-galuar-poq], [...], [Nuuk-#sc[allative]], [leave-already-can-however-3sg.#sc[ind]], [])#linebreak() ‘He may well have left for Nuuk already, but...’ #h(1fr)  \[#sc[epistemic]\]

]

迄今为止大多情态研究聚焦于欧洲类型的语言。没有明显理由表明其他类型语言中的情态标记不应也被分析为对可能世界的量词，因为（正如我们已经看到的）情态标记的词汇条目可以指定力度、情态类型或两者。然而这是一个大概应当谨慎持有的假说，有待对较少研究语言的更详细调查。

=== 论认识情态的本质 <sec:16.5>
==== 认识情态与根情态的比较 <sec:16.5.1>
正如我们在第 #ref(<sec:16.2.1>, supplement: none) 节讨论情态类型时提到的，最基本的区分是认识情态与所有其他类型之间。Hacquard #cite(<Hacquard2011>, supplement: [1486]) 观察到：“认识情态处理从说话人知识推出的可能性，而根情态处理从主要事件及其参与者周围环境推出的可能性。”

认识情态常被称为“说话人取向的”，#footnote[例如参见 Hacquard #cite(<Hacquard2007>)。但其他作者，特别是 Bybee #cite(<Bybee1985>) 和 Bybee & Perkins 等 #cite(<BybeeEtAl1994>) 非常有影响的工作，把认识情态与说话人取向情态区分开，用后者指祈使、劝告或许可等句子语气。] 因为在主句中它编码依据说话人知识的可能性或必然性。在从句中，具体说在命题态度动词的补足语从句中，认识情态编码由态度持有者而非说话人判断的可能性或必然性。例如，（#exr("ex:16.29")）中的情态词 #en[might] 指示福尔摩斯认为可能的事情，而不是说话人认为可能的事情。

#ex[

Holmes believes that Moriarty might be the murderer, but I know that is not possible.#linebreak()

]

非认识情态标记反映所描述情境或事件周围环境的某个方面，例如权威人物或准则的要求（#sc[道义]）、施事的能力（#sc[动力]）、目标（#sc[目的]）或欲望（#sc[意愿]）。#footnote[这个列表包括最常被识别的情态类型；但正如 von Fintel #cite(<vonFintel2006>) 观察到的，“在关于情态的描写文献中，分类学的繁盛远远超出这些基本区分。”] van der Auwera & Ammann #cite(<vanderAuweraAmmann2013>) 用#sc[情境]一词作为非认识类型的统称，这似乎是非常恰当的选择；但#sc[根]一词在语言学用法中已牢固确立。

认识情态在与时间指称的相互作用方面不同于根情态。例如，道义情态倾向于面向未来，因为许可和义务都与未来行动有关。道义读法对过去事件常常不可能（#exr("ex:16.30")c、#exr("ex:16.31")c）。认识必然性（#en[must]）对将来事件通常不可能（#exr("ex:16.30")b），这并不奇怪，因为说话人一般对未来没有确定知识。然而认识可能性（#en[may]）对将来事件没问题（#exr("ex:16.31")b）。

#ex[
#sublist[
#sub("a.", [
Mary must attend Prof. Lewis’s lecture every week. #linebreak() #h(1fr) \[epistemic or deontic\]#linebreak()
])
#sub("b.", [
Mary must attend Prof. Lewis’s lecture tomorrow.                  #h(1fr) \[only deontic\]#linebreak()
])
#sub("c.", [
Mary must have attended Prof. Lewis’s lecture yesterday. #linebreak()  #h(1fr) \[only epistemic\]
])
]

]

#ex[
#sublist[
#sub("a.", [
Mary may attend Prof. Lewis’s lecture every week. #linebreak() #h(1fr) \[epistemic or deontic\]#linebreak()
])
#sub("b.", [
Mary may attend Prof. Lewis’s lecture tomorrow.  #linebreak()  #h(1fr) \[epistemic or deontic\]#linebreak()
])
#sub("c.", [
Mary may have attended Prof. Lewis’s lecture yesterday. #linebreak()  #h(1fr) \[only epistemic\]
])
]

]

当情态词本身带过去时屈折时，会出现更有趣的差异，例如 #exr("ex:16.32") 中的 #en[had to]。#footnote[这里使用 #en[have to]，因为英语真正的情态助动词不能带时态屈折。]

#ex[

Jones had to be in the office when his manager arrived. #linebreak() #h(1fr) \[epistemic or deontic\]

]

在这个例子中，认识读法或道义读法都可能，但在两种读法中评价情态必然性的时间不同。在道义读法下，时态对情态取辖域：施事以某种方式行事的义务是被描述为在过去某时（说话时间之前）成立的情境的一部分。在认识读法下，情态在过 去时态辖域之外：说话人现在的知识（在说话时）使他得出结论：某种情境（琼斯在办公室）必定在过去某时发生过。

在否定方面也观察到某些类似的辖域差异；这些将在下面简要讨论。另一个有趣的辖域不对称出现在两个情态词在同一小句中“堆叠”时，如（#exr("ex:16.45")）：

#ex[

Google may have to pay as much as £3.3bn as compensation to iPhone users in the UK.#linebreak()

]

即使 #en[may] 和 #en[have to] 在认识与道义用法之间都有歧义，在这个句子中两个情态词都没有歧义。该句子只能意味着谷歌可能有义务支付赔偿（认识上可能），而不是谷歌被许可支付赔偿是必然的。换句话说，认识情态对道义情态取辖域：#en[may] 获得认识读法，而 #en[have to] 获得道义读法。这种辖域关系（认识高于道义）在英语中每当两个情态助动词出现在同一小句中时似乎都成立。#footnote[正如 Hacquard #cite(<Hacquard2011>) 指出的，在其他语言中未必总是如此。]

==== 认识情态是真值条件的吗？ <sec:16.5.2>
Papafragou #cite(<Papafragou2006>, supplement: [1688]) 描述了据称存在于认识情态与“根”情态之间的另一种差异：

#quotebox[
语言学文献中常声称，认识情态不像其他种类情态那样对话语真值条件有贡献。相关地，几位评论者论证认识情态表达对句子其余部分所表达命题的评论……这一看法背后的直觉是，自然语言中的认识情态标记说话人对嵌入命题的承诺程度和（或）来源。
]

然而，一些针对真值条件（核心）内容的标准测试表明并非如此：两种类型的情态都可以是命题的一部分并对其真值条件有贡献。我们将提到三个测试，它们提供证据表明认识情态不只是表达对命题的评论或态度，而实际上是命题本身的一部分。第一，认识情态是可以被恰当地质疑的内容的一部分，如 #exr("ex:16.33") 所示。#footnote[参见 Papafragou #cite(<Papafragou2006>, supplement: [1698])。]

#ex[

A: Jones is the only person who stood to gain from the old man’s death;#linebreak()
#h(1em) he must be the murderer.#linebreak()
B: That’s not true; he could be the murderer, but he doesn’t have to be.

]

在这段微型对话中，说话人 B 明确否认 A 陈述的真，但只质疑其情态。换句话说，B 否认 $□ p$ 而不否认 $p$。在这方面认识情态词与我们#ref(<sec:11>, supplement: none)讨论的说话人取向副词相当不同。那些副词不能以同样方式被恰当地质疑，因为（正如我们论证的）它们不是被断言的真值条件（核心）内容的一部分。

第二，认识情态可以成为是非疑问句的焦点，如（#exr("ex:16.34")–#exr("ex:16.35")）所示。在这些问题中，请求的信息涉及受话人的确定程度，而不仅仅是凶手的身份。选择错误的情态词可以触发“不”的回答，如（#exr("ex:16.34")–#exr("ex:16.35")）所示，表明情态对句子的真值条件有贡献。相比之下，当把不恰当的说话人取向副词加入是非疑问句时，不会导致回答从“是”变为“否”（#exr("ex:16.36")）。

#ex[

A: Must Jones be the murderer?#linebreak()
B: Yes, he must/\#is.  or: No, but I think it is very likely.

]

#ex[

A: Might Jones be the murderer?#linebreak()
B: Yes, he might/\#is.  or: No, that is impossible.

]

#ex[

A: Was Jones unfortunately arrested for embezzling?#linebreak()
B: Yes/\#No; he was arrested for embezzling, but that is not unfortunate.

]

第三，认识情态可以被普通小句否定否定，尽管这一点有时被否认。确实，一些英语情态词在这方面在认识和道义用法之间表现出差异。例如对 #en[may]，在道义读法中否定对情态取辖域，而在认识读法中不如此（#exr("ex:16.37")）。另一方面，情态词 #en[must] 在这两种读法中都对否定取辖域（#exr("ex:16.38")）。

#ex[

Smith may not be the candidate.  #h(1fr) \[epistemic: possible that not $p$\]#linebreak()
                                 #h(1fr) \[deontic: not permitted that $p$\]

]

#ex[

Smith must not be the candidate.  #h(1fr) \[epistemic: evident that not $p$\]#linebreak()
                                  #h(1fr) \[deontic: required that not $p$\]

]

然而，虽然大多数英语情态词（包括我们刚才看到的 #en[must] 和 #en[may]）在认识读法中对否定取辖域，但有少数反例。这在（#exr("ex:16.39")–#exr("ex:16.40")）中说明，其中否定对认识情态取辖域。（在这些例子中同样的辖域对“根”读法也成立。）

#ex[

Smith cannot be the candidate. #h(1fr) \[epistemic: not possible that $p$\]

]

#ex[

Jones doesn’t have to be the murderer. #h(1fr) \[epistemic: not necessary that $p$\]

]

这类例子表明，即使在英语中，认识情态有时也可以被普通小句否定否定。Hacquard #cite(<Hacquard2011>, supplement: [sec. 5.3]) 如下总结情况：

#quotebox[
我们最多发现如下弱的但富有暗示性的概括（R. Bhatt 和 A. Rubinstein，私人通信）：当一个情态词在根解释与认识解释之间有歧义时，从不会出现该情态词在获得道义解释时对否定取宽辖域、而在获得认识解释时对否定取窄辖域的情况……
]

认识情态在其他语言中也可以出现在否定辖域内。#exr("ex:16.41") 中的例子说明德语 #en[müssen]“必须”在认识和道义两种读法中都处于否定辖域之下（与英语 #en[must] 相对）。

#ex[
#sublist[
#sub("a.", [
#table(columns: 6, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Er], [#en[muss]], [#en[nicht]], [zu], [hause], [bleiben.], [he], [must], [not], [at], [home], [remain])#linebreak() ‘He doesn’t have to stay home.’
#linebreak() \[deontic: not required that $p$; von Fintel#cite(<vonFintel2006>)\]
])
#sub("b.", [
#table(columns: 12, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Er], [#en[muss]], [#en[nicht]], [zu], [Hause], [geblieben], [sein.], [Er], [kann], [auch], [weggegangen], [sein.], [he], [must], [not], [at], [home], [remained], [be], [he], [can], [also], [away.gone], [be])#linebreak() ‘It doesn’t have to be the case that he stayed home (or: He didn’t necessarily stay home). He may also have gone away.’#linebreak()
\[epistemic: not necessary that $p$; Susi Wurmbrand, p.c.\]
])
] 
]

Idris #cite(<Idris1980>) 指出马来语情态词 #en[mesti]“必须”与否定的相互作用很像其英语对应词，特别是否定不能对情态的认识用法取辖域。现在马来语的助动词辖域与词序密切相关。当情态词先于小句否定词 #en[tidak]“不”并对其取辖域时，如（#exr("ex:16.42")a）所示，认识和道义读法都可能。当顺序颠倒时，如（#exr("ex:16.42")b）所示，Idris 指出只有道义读法可能。

#ex[
#sublist[
#sub("a.", [
#table(columns: 4, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Dia], [#en[mesti]], [#en[tidak]], [belajar.], [#sc[3sg]], [must], [#sc[neg]], [study])#linebreak() ‘He must not study.’  #h(1fr) \[epistemic: evident that not $p$\] #linebreak()
#h(1em) (i.e., ‘I am certain that he does not study.’) #linebreak()
‘He is obliged not to study.’  #h(1fr) \[deontic: required that not $p$\]
])
#sub("b.", [
#table(columns: 4, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Dia], [#en[tidak]], [#en[mesti]], [belajar.], [#sc[3sg]], [#sc[neg]], [must], [study])#linebreak() ‘He is not obliged to study.’ #h(1fr) \[deontic: not required that $p$\]
])
] 
]

许多作者引用这些例子支持认识情态总是对小句否定取辖域的 主张。#footnote[例如参见 de Haan #cite(<deHaan1997>)、Drubig #cite(<Drubig2001>)。] 然而像 #exr("ex:16.43") 中的语料库例子表明 #en[mesti] 的认识用法实际上可以在小句否定辖域内。

#ex[
#sublist[
#sub("a.", [
#table(columns: 6, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Inflasi], [#en[tidak]], [#en[mesti]], [ber-punca], [dari], [pemerintah…], [inflation], [#sc[neg]], [must], [#sc[mid]-source], [from], [government])#linebreak() ‘Inflation does not have to have the government as its source…’#linebreak()
(… it can arise due to other reasons as well) #linebreak() #h(1fr)  \[epistemic: not necessary that $p$\]#footnote[#link("http://wargamarhaen.blogspot.com/2011/09/jangan-dok-rasa-pilihanraya-lambat-lagi.html")[http://wargamarhaen.blogspot.com/2011/09/jangan-dok-rasa-pilihanraya-lambat-lagi.html]]
])
#sub("b.", [
#table(columns: 11, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Hiburan], [itu], [#en[tidak]], [#en[mesti]], [mem-bahagia-kan,], [tapi], [kebahagiaan], [itu], [sudah], [pasti], [meng-hibur-kan.], [entertainment], [that], [#sc[neg]], [must], [bless/make.happy], [but], [happiness], [that], [already], [certain], [comfort/entertain])#linebreak() ‘Entertainment does not necessarily bring happiness, but happiness will definitely bring comfort.’ #h(1fr)  \[epistemic: not necessary that $p$\]#footnote[#link("http://skbbs-tfauzi.zoom-a.com/katahikmat.html")[http://skbbs-tfauzi.zoom-a.com/katahikmat.html]]
])
]

]

所以我们已经看到证据表明认识情态在马来语、德语甚至英语中都可以被普通小句否定否定。再次，这对评价副词或言语行为副词不成立：它们从不在小句否定辖域内被解释，正如我们在#ref(<sec:11>, supplement: none)中说明的。总起来说，我们回顾的这三类证据为如下结论提供了强力支持：认识情态是话语命题内容的一部分并对真值条件有贡献。

=== 结语 <sec:16.6>
本章勾画了一种把情态词当作对可能世界量词的分析。这一分析有助于解释为什么情态词在某些方面类似于量词，例如当它们与其他量词结合时产生的辖域歧义。

该分析还有助于解释英语情态词中观察到的不寻常系统多义模式，以及同样模式出现在许多其他语言中的事实。多义通常不是这样运作的。克拉策论证英语情态词实际上不是多义的，而是在情态类型方面不确定。情态的力度（必然与可能）由词汇蕴涵，而情态类型（认识与道义等）由语境决定。即使对把认识情态与根情态对比视为一种系统多义的作者来说，各种根情态类型不必被当作不同涵义、而可由语境决定，似乎也相当合理。

法语和许多其他语言中的情态词运作方式与英语情态词大致相同；但这当然并非所有语言都如此，也许甚至不是大多数语言如此。然而量化分析也可以说明这些其他语言。情态力度在量词算子中表示，而情态类型在对可能世界类别的限制中表示。这两者中的任一个或两者都可以在特定语言中或任何语言的特定形式中由词汇指定。

认识情态在某些方面不同于所有其他类型（统称#sc[根]情态）。一些作者声称认识情态不是话语真值条件内容的一部分。我们基于如下事实论证这是错误的：认识情态可以被提问和质疑，并且（至少在一些语言中）也可以被否定。我们将在下一章回到这些问题，那里讨论认识情态标记与#sc[传信]标记（信息来源）之间的差异。

#readingbox([延伸阅读], [
von Fintel（2006）和 Hacquard #cite(<Hacquard2011>) 对情态的语义分析作了非常有用的概述，并提供了该主题大量近期工作的参考文献。Hacquard 尤其很好地介绍了克拉策对情态词的处理。Matthewson #cite(<Matthewson2016>) 作了介绍和概述，频繁引用萨利什语及其他情态词与英语大不相同的语言。de Haan（2006）对情态作了有益的类型学研究。情态逻辑的简要介绍见 Garson #cite(<Garson2016>)；该主题的近期教材包括 Blackburn & Rijke 等 #cite(<BlackburnEtAl2008>) 和 van Benthem #cite(<vanBenthem2010>)。
])

#readingbox([讨论练习], [
#para[A: Deontic vs. epistemic modality.]

识别下列陈述中的情态类型：#linebreak()

#xenum((
[你明天必须离开。],
[你一定非常严重地冒犯了首相。],
[你一定很有耐心。],
[你必须使用 Mac。],
[你一定正在使用 Mac。],
))

#para[B: Ambiguous type of modality.]

用受限量词记号为下列句子表达两种可能的情态类型（道义与认识）：

#xenum((
[阿诺德必定信任你。（假定“$h$”=听者）#linebreak()

#readingbox([Model answer], [
#strong[认识]：\[所有 $w$：（$w$ 与可用证据一致）$∧$（在 $w$ 中尽可能紧密遵循正常事件进程）\] $w$ 中 $"TRUST"(a,h)$#linebreak() #strong[道义]：\[所有 $w$：（实际世界的相关环境在 $w$ 中也成立）$∧$（在 $w$ 中相关权威的要求被尽可能完全满足）\] $w$ 中 $"TRUST"(a,h)$
])

],
[你可以惹恼罗斯福先生。],
[你一定很有耐心。],
))

#para[C: Scope ambiguities.]

用受限量词记号表达下列句子所示读法的两种可能辖域关系：

#xenum((
[任何恐怖分子都不得进入白宫。\[道义\]#linebreak()

#readingbox([Model answer], [

#xbullets((
[\[所有 $w$：（实际世界的相关环境在 $w$ 中也成立）$∧$（在 $w$ 中相关权威的要求被尽可能完全满足）\]（\[没有 $x$：$"TERRORIST"(x)$\] $w$ 中 $"ENTER"(x,"白宫")$）#linebreak()],
[\[没有 $x$：$"TERRORIST"(x)$\]（\[所有 $w$：（实际世界的相关环境在 $w$ 中也成立）$∧$（在 $w$ 中相关权威的要求被尽可能完全满足）\] $w$ 中 $"ENTER"(x,"白宫")$）],
))

])],
[许多囚犯必须被释放。\[道义\]],
[每个候选人都可能被取消资格。\[认识\]],
))

])

#readingbox([家庭作业], [
#para[A: Epistemic vs. deontic modality.]

对下列每个句子，描述两个语境：一个语境中情态词最可能有认识读法，另一个语境中情态词最可能有道义读法：

#xenum((
[阿诺德一定没有认出我。],
[亨利现在应当在他办公室了。],
[巴克斯特可能支持苏哈托。],
[乔治今晚应该工作到很晚。],
[你必须会开车。],
))

#para[B: Restricted quantifier representation.]

用受限量词记号表达下列句子的两种情态类型（认识与道义）。为方便起见，你可以用缩写“h”指受话人。

#xenum((
[苏珊必须定期锻炼。],
[你一定不是认真的。],
[里克可能不会留在卡萨布兰卡。],
))

#para[C: Scope ambiguities.]

#ex[
#sublist[
#sub("a.", [
$¬∃ x["PROFESSOR"(x) ∧ □ "FIRED"(x)]$#linebreak()
])
#sub("b.", [
$□ ¬∃ x["PROFESSOR"(x) ∧ "FIRED"(x)]$
])
]

]

#ex[
#sublist[
#sub("a.", [
Every student could graduate.#linebreak()
])
#sub("b.", [
Some of the suspects must be guilty.
])
]

]

])
