#import "../template.typ": *
#import "../refs.typ": *

== 时态 <sec:21>
=== 引言 <sec:21.1>
正如我们在#ref(<sec:20>, supplement: none)中讨论的，时态标记常被描述为把情境相对于说话时间（或某个其他参照时间）定位在时间中。然而我们（追随 Klein 等人）论证时态实际上指示#sc[话题时间]（当前所讨论的时间跨度）的位置，而不是情境本身的时间。本章探讨时态标记可以表达的各种意义。

在第 #ref(<sec:21.2>, supplement: none) 节中，我们将比较 Klein 的时态理论与其他一些著名方法。在第 #ref(<sec:21.3>, supplement: none) 节中，我们较详细讨论英语一般现在时。结果表明这是一个有用的案例研究，因为它说明广泛用法如何可以用单一基本涵义加上由选择性限制等触发的强制效应来解释。

第 #ref(<sec:21.4>, supplement: none) 节讨论#sc[绝对时态]（相对于说话时间定义过去、现在或未来）与#sc[相对时态]（时态标记的参照点是说话时间以外的某个时间）之间的差异。一些语言还有#sc[复合时态]形式，结合绝对与相对时间指称。例如在句子 #exr("ex:21.1") 中，第一个分句规定一个相对于说话时间在过去的话题时间（下午 3:15）。那个时间成为第二分句时态标记的参照点，第二分句规定一个相对于该参照点在过去的新话题时间（下午 3:00）。#en[had left] 形式是复合时态的例子，即“过去的过去”。

#ex[

I managed to get to the station at 3:15 pm, but the train #en[had left] promptly at 3:00.

]

大多数有语法时态标记的语言只区分相对顺序：过去在说话时间之前，未来在说话时间之后。然而一些语言作出更精细的区分。第 #ref(<sec:21.5>, supplement: none) 节简要说明一些这类#sc[度量时态]系统，其中语法上区分不同程度过去或未来时间。

=== 时态分析的各种方法 <sec:21.2>
在#ref(<sec:20>, supplement: none)中我们引用了以下标准时态定义：

#ex[
#sublist[
#sub("a.", [
“#strong[#sc[tense]] is grammaticalised expression of location in time… \[T\]enses locate situations either at the same time as the present moment…, or prior to the present moment, or subsequent to the present moment.” (#cite(<Comrie1985>): 9, 14)
])
#sub("b.", [
“#strong[#sc[tense]] refers to the grammatical expression of the time of the situation described in the proposition, relative to some other time.” (#cite(<Bybee1992>))
])
] 
]

这些定义的一个重要特征是它们限于时间定位的“语法（化）表达”。每种语言都有各种实词可以用来规定事件时间。这些可以包括 NP（#en[last year, that week, the next day]）、PP（#en[in the morning, after the election]）、时间副词（#en[soon, later, then]）、状语从句（#en[While Hitler was in Vienna,] …）等。但并非所有语言都有时态标记。语言学中#sc[时态]这一术语的传统用法限于语法语素：屈折词缀、助动词、小品词等。

把情境在时间中的“位置”表示出来的一种方式是定义逻辑算子（例如 PAST 和 FUTURE），它们将时态信息加入基本命题。这些时态算子可以如 #exr("ex:21.3") 所示定义为对时间的存在量词。#footnote[Prior #cite(<Prior1957>)、Prior #cite(<Prior1967>)。] 这个定义说，$"PAST"(p)$ 在说话时间为真，当且仅当在说话时间之前有某个时间 $p$ 为真；$"FUTURE"(p)$ 类似。（字母 #en[t] 代表“时间”，此语境中的“$<$”意味着“先于”。TU 表示说话时间；这通常是评价陈述真值的时间。）

#ex[

$"PAST"(p)$ is true at TU  iff  $∃ t [t < "TU" ∧ (p " is true at time " t)]$#linebreak()
$"FUTURE"(p)$ is true at TU  iff  $∃ t ["TU" < t ∧ (p " is true at time " t)]$

]

这一系统在许多情况下相当有效，但 Partee #cite(<Partee1973>) 指出它会在像 #exr("ex:21.4") 这样的例子中导致问题：

#ex[

Wife to husband, as they drive away from their house: “#en[I didn’t turn off the stove].”

]

如果把肯定陈述 #en[I turned off the stove] 如（#exr("ex:21.5")a）所示解释，那么相应的否定陈述有两种可能解释，取决于否定辖域，如（#exr("ex:21.5")b）所示。第一个读法意味着说话人一生中从未关过炉子，而第二个读法意味着在她一生中至少有一个时刻她没有在关炉子。显然这两种都没有抓住意图意义。

#ex[
#sublist[
#sub("a.", [
#en[I turned off the stove]. #linebreak() 
$∃ t [t < "TU" ∧ ("TURN_OFF"("speaker", "stove")$ is true at $t$)\]
])
#sub("b.", [
#en[I didn’t turn off the stove]. #linebreak()
$¬∃ t [t < "TU" ∧ ("TURN_OFF"("speaker", "stove")$ is true at $t$)\]#linebreak()
  or:  $∃ t [t < "TU" ∧ (¬"TURN_OFF"("speaker", "stove")$ is true at $t$)\]
])
] 
]

在#ref(<sec:20>, supplement: none)中我们引入了 Klein 对时态的分析，它关键地把时态定义为指示话题时间的位置而非情境本身在时间中的位置。在 Klein 分析下，#exr("ex:21.4") #en[I didn’t turn off the stove] 中的过去时指示话题时间先于话语时间。话题时间由语境决定；在这个情境中，它是离开房子之前的那一刻。说话人断言在那个特定时间她没有关炉子。没有对其他时间作出断言。这一分析提供正确解释。

回顾一下，Klein 如 #exr("ex:21.6") 定义时态和体，其中 TT = 话题时间（说话人作出主张所关于的时间段）；TU = 话语时间（即说话时间）；TSit = 所描述事件或情境的时间。

#ex[
#sublist[
#sub("a.", [
#sc[tense] indicates a temporal relation between TT and TU;#linebreak()
])
#sub("b.", [
#sc[aspect] indicates a temporal relation between TT and TSit.
])
]

]

所以，例如过去时可以定义为指示 TT 先于 TU 的语法标记。未来时可以定义为指示 TU 先于 TT。现在时可以定义为指示 TU 包含在 TT 之内。

Klein 的框架基于 Reichenbach #cite(<Reichenbach1947>) 非常有影响力的工作。Reichenbach 用三个时间基点定义时态范畴：#sc[言语时间]（S），话语时间；#sc[事件时间]（E），所描述事件或情境的时间；以及#sc[参照时间]（R）。S 和 E 分别对应 Klein 的 TU 和 TSit。Reichenbach 的“参照时间”可以看作类似于 Klein 的 TT，尽管关于 Reichenbach 实际用这个术语指什么存在一些分歧。在下面讨论中我们使用 Klein 的术语，但 Reichenbach 的术语（E、S、R）也被广泛使用，了解它们也有帮助。

因为时态（通常）相对于言语事件时间标记，时态标记被认为是直指成分。记住这一点有帮助：时态标记通常不完全规定话题时间的位置；相反，它们对该位置施加约束，如 TT $<$ TU（过去时）。更具体的时间指称可以通过使用时间副词、状语从句等实现。

Klein 把时态定义为标记 TT 与 TU 之间时间关系的定义，为分析具体时态标记的语义内容提供了基础。然而正如 Comrie #cite(<Comrie1985>, supplement: [26–29, 54–55]) 指出的，时态标记也可以与各种其他意义相关联，包括预设、隐涵、习语用法和多义涵义。这些因素常常结合起来，即使基本语义内容相对简单的时态标记也会产生复杂的使用范围。我们可以通过考察英语一般现在时来说明分析时态系统涉及的一些挑战。

=== 英语一般现在时 <sec:21.3>
英语一般现在时出了名地令人困惑，正如 Langacker #cite(<Langacker2001>) 所观察到的：

#quotebox[
英语现在时以其造成的描写问题而闻名。有些人甚至称它为“英语中所谓的现在时”，因为用现在时间来刻画它似乎完全不可行。一方面，它通常不能用于发生在说话时间的事件。要描述我现在正在做什么，我不能恰当地用一般现在时的句子 \[#exr("ex:21.7")a\]，而不得不求助于进行体，如 \[#exr("ex:21.7")b\]。另一方面，所谓现在时的许多用法根本不指现在时间，而是指未来 \[#exr("ex:21.8")a\]、过去 \[#exr("ex:21.8")b\]，或时间似乎无关的超验情境 \[#exr("ex:21.8")c\]。事实上看来现在时可以用于 #en[除了现在时间之外的任何时间]。
]

#ex[
#sublist[
#sub("a.", [
\[\*\]I #en[write] this paper right now.
])
#sub("b.", [
\[\]I am writing this paper right now.
])
]

]

#ex[
#sublist[
#sub("a.", [
My brother #en[leaves] for China next month.
])
#sub("b.", [
I’m eating dinner last night when the phone #en[rings]. I #en[answer] it but there’s no response. Then I #en[hear] this buzzing sound.
])
#sub("c.", [
The area of a circle #en[equals] pi times the square of its radius.
])
] 
]

我们在#ref(<sec:20>, supplement: none)引入的#sc[体的敏感性]概念（时态形式选择特定情境类型或 Aktionsart 的潜力）可以帮助解释其中至少一些困惑。#footnote[本节大部分讨论基于 Michaelis #cite(<Michaelis2006>)。] 假设英语一般现在时的基本意义事实上是现在时：它指示 TU 包含在 TT 之内。此外，假设一般现在时对所描述情境施加选择性限制：只有状态可以用这种动词形式描述。这将立即解释为什么在说话时间发生的事件性（非状态性）情境通常不能用一般现在时表达而需要进行体，如 #exr("ex:21.7") 所示。

当事件类谓词用一般现在时表达时会发生什么？进行体中的事件性谓词可以被解释为指发生在说话时间的特定事件，如（#exr("ex:21.9")a）和（#exr("ex:21.10")a）所示，但由于上一段描述的体的敏感性，这种解释对一般现在时不可用。因此，一般现在时中的事件类谓词常常获得习惯解释，如例（#exr("ex:21.9")b）和（#exr("ex:21.10")b）所示。#footnote[例（#exr("ex:21.9")b）和（#exr("ex:21.10")b）取自 Smith #cite(<Smith1997>, supplement: [185])。]

#ex[
#sublist[
#sub("a.", [
Mary is playing tennis.#linebreak()
])
#sub("b.", [
Mary #en[plays] tennis.
])
]

]

#ex[
#sublist[
#sub("a.", [
Sam is feeding the cat.#linebreak()
])
#sub("b.", [
Sam #en[feeds] the cat.
])
]

]

正如#ref(<sec:20>, supplement: none)所讨论的，习惯体描述重复发生的事件或正在持续的状态，它是某个时间段的特征属性。#footnote[Comrie #cite(<Comrie1976>, supplement: [27–28])。] 例（#exr("ex:21.9")b）和（#exr("ex:21.10")b）描述的不是 Mary 和 Sam 在说话时间正在做什么，而是 Mary 和 Sam 在当前人生阶段的特征属性；因此这些句子实际上指状态而非事件。这是强制的一个例子：由于一般现在时的体的敏感性阻挡了这些谓词的正常事件意义，它们在此语境中获得状态意义。习惯读法编码状态而非事件这一事实可以从（#exr("ex:21.9")b）和（#exr("ex:21.10")b）不能恰当地用来回答“What is happening?”这一问题看出。

一般现在时一个非常类似的用法是用于#sc[格言性]（或普遍）陈述，如 #exr("ex:21.11") 中的那些；也见（#exr("ex:21.8")c）。再次，即使 #exr("ex:21.11") 中使用的动词是事件性的，这些句子也不指特定事件，而指一般属性。

#ex[
#sublist[
#sub("a.", [
Pandas #en[eat] bamboo shoots.#linebreak()
])
#sub("b.", [
Water #en[boils] at 100°C.#linebreak()
])
#sub("c.", [
Work #en[expands] to fill the time available.#linebreak()
])
#sub("d.", [
Absolute power #en[corrupts] absolutely.
])
]

]

正如 Langacker 在（#exr("ex:21.8")a）中说明的，一般现在时也可以用来指未来事件。#exr("ex:21.12") 提供了额外例子。这种“未来现在时”用法提出两个困惑。第一，我们需要解释时间指称的转移。第二，我们想说明上述体限制的表面违反：一般现在时可以用来指未来特定事件，而这通常对现在事件不可能。

#ex[
#sublist[
#sub("a.", [
The Foreign Minister #en[flies] to Paris on Tuesday (but you could see him on Monday).#linebreak()
])
#sub("b.", [
Brazil #en[hosts] the World Cup next year.#linebreak()
])
#sub("c.", [
This offer #en[ends] at midnight tonight, and will not be repeated.
])
]

]

Comrie #cite(<Comrie1976>, supplement: [47]) 指出“现在时用于未来指称有很强约束，即所指情境必须是已安排的”。他用 #exr("ex:21.13") 中的例子说明这一约束。Comrie 指出（#exr("ex:21.13")b）只有在上帝说话或人类发展出允许他们安排降雨的新技术时才可接受。

#ex[
#sublist[
#sub("a.", [
The train #en[departs] at five o’clock tomorrow morning.#linebreak()
])
#sub("b.", [
?\#It #en[rains] tomorrow.
])
]

]

也注意一般现在时的未来解释在条件状语从句或时间状语从句辖域内不可用，如（#exr("ex:21.14")b）所示，因为这些似乎阻挡了事件是独立安排的推理。

#ex[
#sublist[
#sub("a.", [
If/When you touch me, I #en[will scream]. #linebreak() 
#h(1fr)  (main clause refers to specific event)#linebreak()
])
#sub("b.", [
If/When you touch me, I #en[scream]. #linebreak() 
#h(1fr)  (only gnomic/universal interpretation is possible)
])
]

]

我们可以通过提出未来现在时不是对未来事件的描述，而是在说话时刻断言某特定事件“在日程上”来解释这些事实。它描述一种状态，具体说是事件的属性：被安排的属性。这代表另一种强制模式。上面讨论的习惯读法由于规定确定未来时间的状语表达而不可用。已安排未来读法使这些句子以不违反一般现在时的体的敏感性的方式得到解释。

然而一般现在时还有其他事件性用法不那么容易解释。（#exr("ex:21.8")b）中说明的“历史现在时”似乎主要允许用于特定语篇体裁，即非正式叙事。这种用法似乎涉及直指参照点的转移，从当前说话时间转向叙事时间线。我们需要认识到这种转移是可能的，以便处理像 #exr("ex:21.15") 这样的例子，它应该是矛盾但常在电话答录机上听到。

#ex[

I’m not here right now.

]

在这个例子中，说话人身份和言语事件地点以正常方式解释，但听者被期望把直指成分 #en[right now] 解释为指录音播放的时间，即听到的时间，而不是原来说话时间。需要更多研究来理解为什么历史现在时中类似的参照点转移可能允许表面违反上面讨论的体限制。

一般现在时其他事件性用法包括显性施为句、体育解说员的逐场报道、戏剧剧本中的舞台指示等。#footnote[关于现在时的其他特殊用法讨论参见 Klein #cite(<Klein2009>)。] 目前我们简单把这些视为一般规则的特异例外；即一般现在时形式的习语用法。

=== 绝对时态、相对时态与复合时态 <sec:21.4>
正如我们从 Comrie 和 Bybee 引用的定义所指出的，时态系统通常规定相对于当前话语时间（TU）的时间位置。这类时态标记称为#sc[绝对时态]。然而对某些时态标记，使用某个其他参照点，它必须由语境决定。这类时态标记称为#sc[相对时态]。因为绝对时态标记锚定于当前话语时间，绝对时态是直指成分；相对时态可能被认为是回指而非直指。（#exr("ex:21.16")a）呈现一个巴西葡萄牙语例子。#footnote[Comrie #cite(<Comrie1985>, supplement: [31])。一位审稿人指出该例的波斯语翻译会使用与葡萄牙语完全相同的时态。注意葡萄牙语将来虚拟式对大多数动词（包括 #en[chegar]）与不定式范式同音；但对某些不规则动词（包括 #en[ter]“有”、#en[haver]“有”、#en[ser]“是”、#en[estar]“是”、#en[querer]“想要”、#en[trazer]“带来”、#en[ver]“看见”、#en[vir]“来”）范式不同（Jeff Shrum，私人通信）。]

#ex[
#sublist[
#sub("a.", [
#table(columns: 6, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Quando], [você], [chegar,], [eu], [já], [saí.], [when], [#sc[2sg]], [arrive.#sc[fut.sbjv]], [#sc[1sg]], [already], [leave.#sc[past]])#linebreak() ‘When you arrive, I will already have left.’   \[Brazilian Portuguese\]
])
#sub("b.", [
\*When you arrive, I already left.
])
] 

]

一般过去时形式 #en[saí]“离开”通常会有过去指称，但在此语境中获得相对时态解释，指示主句所描述事件相对于状语从句所描述事件的时间位于过去。所以在此语境中标记过去时的动词可以指相对于言语事件时间（TU）实际在未来的事件。如（#exr("ex:21.16")b）所示，该句的字面英语翻译不合语法，因为英语一般过去时通常不允许这种相对时态解释。

我们将把相对时态标记的语境决定参照点称为#sc[视角时间]（PT）。#footnote[这一术语遵循 Kiparsky #cite(<Kiparsky2002>) 和 Bohnemeyer #cite(<Bohnemeyer2014>)。] 绝对时态约束 TT 与 TU 之间的关系，而相对时态约束 TT 与 PT 之间的关系。在例（#exr("ex:21.16")a）中，状语从句（“当你到达”）确立视角时间，它被理解为相对于说话时间在未来。主要动词 #en[saí]“离开”上的过去时在此语境获得相对时态解释，指示话题时间（即作出断言所关于的时间）相对于视角时间在过去。

（#exr("ex:21.16")a）最可能的解释在 #exr("ex:21.17") 中用图表表示。相对过去时施加约束 TT $<$ PT，但不规定 TT 在 TU 之前还是之后。TT 晚于 TU 这一事实是语用推理；如果说话人在说话时间之前已经离开，简单说“我已经离开了”会更自然、信息更丰富。（TT 与 TSit 之间的关系由简单过去时形式的完整体决定，如#ref(<sec:20>, supplement: none)所讨论的。）

#ex[

#table(columns: 3, align: center + horizon, inset: (x: 5pt, y: 3.2pt), stroke: none, [TU], [\[ #h(1em) TT #h(1em) \]], [PT], table.hline(stroke: 0.5pt), [], [| TSit: my departure  |], [(your arrival)])

]

在因巴布拉克丘亚语中，主句动词有绝对时态指称。#footnote[Cole #cite(<Cole1982>)、Comrie #cite(<Comrie1985>, supplement: [61])。] 大多数从句动词使用一套不同的时态词缀，获得相对时态解释。#footnote[关系从句中的动词使用主句时态标记，具有绝对时态指称。] 在下列例子中，从句动词“住”根据它是指主句动词所指情境之前、期间还是之后存在的情境（主句动词决定视角时间）而标记相对过去、现在或未来时。由于主句动词标记过去时，从句动词所指的实际时间可能在话语时间之前，即使它标记“未来”时，如（#exr("ex:21.18")c）所示：

#ex[
#sublist[
#sub("a.", [
#table(columns: 4, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [\[Marya], [Agatu-pi], [kawsa-j\]-ta], [kri-rka-ni.], [Mary], [Agato-in], [live-#sc[pres]-#sc[acc]], [believe-#sc[past]-#sc[1subj]])#linebreak() ‘I believed that Mary was living (at that time) in Agato.’
])
#sub("b.", [
#table(columns: 4, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [\[Marya], [Agatu-pi], [kawsa-shka\]-ta], [kri-rka-ni.], [Mary], [Agato-in], [live-#sc[past]-#sc[acc]], [believe-#sc[past]-#sc[1subj]])#linebreak() ‘I believed that Mary had lived (at some previous time) in Agato.’
])
#sub("c.", [
#table(columns: 4, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [\[Marya], [Agatu-pi], [kawsa-na\]-ta], [kri-rka-ni.], [Mary], [Agato-in], [live-#sc[fut]-#sc[acc]], [believe-#sc[past]-#sc[1subj]])#linebreak() ‘I believed that Mary would (some day) live in Agato.’
])
] 
]

相对过去时有时称为#sc[先时]，相对未来称为#sc[后时]，相对现在称为#sc[同时]时。相对时态在从句中最常见，但在一些语言的主句中也发现（例如古典阿拉伯语）。Comrie #cite(<Comrie1985>) 指出许多语言的分词（包括英语和拉丁语）获得相对时态解释。例 #exr("ex:21.19") 说明英语现在分词（#en[flying]）的同时意义。例 #exr("ex:21.20") 说明拉丁语将来分词的后时意义：过河事件被描述用于一个相对于主句定义的视角时间（他未能送过补给的时间）在未来的话题时间。例 #exr("ex:21.21") 说明拉丁语过去分词的先时意义：拖延事件被描述用于一个相对于主句定义的视角时间（他命令他们发出信号的时间）在过去的话题时间。

#ex[
#sublist[
#sub("a.", [
Last week passengers #en[flying] with Qantas were given free tickets.#linebreak()
])
#sub("b.", [
Next week passengers #en[flying] with Qantas will be given free tickets.
])
]

]

#ex[

#table(columns: 5, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Trāiectūrus], [Rhēnum], [commeātum], [nōn], [trānsmīsit.], [cross-#sc[fut.ptcp]], [Rhine], [provisions], [#sc[neg]], [send.over-#sc[past.pfv.3]sg])#linebreak() ‘Being about to cross the Rhine, he did not send over the provisions.’#footnote[Suetonius; cited in Comrie#cite(<Comrie1985>, supplement: [61]).] #linebreak()

]

#ex[

#table(columns: 5, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Paululum], [#en[commorātus],], [sīgna], [canere], [iubet.], [little.bit], [delay-#sc[pst.ptcp]], [signal.#sc[pl]], [to.sound], [order-#sc[pres.3]sg])#linebreak() ‘Having delayed a little while, he orders them to give the signal.’#footnote[Example #exr("ex:21.21") comes from Sallust, Catilina 59; cited in Allen & Greenough#cite(<AllenGreenough1903>, supplement: [§496]). The past participle in Latin, as in English, normally has a passive meaning; but the verb meaning ‘delay’ in Latin is a #sc[deponent] verb, meaning that passive morphology does not create a passive meaning.]#linebreak()

]

英语 #en[be] #en[going to] 构式有时被识别为标记后时时态。它可以表达相对于过去视角时间的未来时间，如（#exr("ex:21.22")a）所示，创造“过去中的未来”意义。它可以表达相对于某个类指或习惯视角时间的未来时间，该视角时间相对于说话时间可能是过去或现在，如（#exr("ex:21.22")b–c）所示。

#ex[
#sublist[
#sub("a.", [
I was just #en[going to tell] you when you first came in, only you began about Castle Richmond.#footnote[Anthony  Trollope (1860), #en[Castle Richmond]; cited at: #link("http://grammar.about.com/od/fh/g/Future-In-The-Past.htm")[http://grammar.about.com/od/fh/g/Future-In-The-Past.htm]] #linebreak()
])
#sub("b.", [
John keeps saying that he is #en[going to visit] Paris some day.#linebreak()
])
#sub("c.", [
Dibber always did tell me Pat was #en[going to study] to be a doctor.#footnote[John Fante, “Horselaugh on Dibber Lannon”; cited at: #link("http://grammar.about.com/od/fh/g/Future-In-The-Past.htm")[http://grammar.about.com/od/fh/g/Future-In-The-Past.htm]] #linebreak()
])
#sub("d.", [
John #en[is going to visit] you very soon.
])
]

]

Comrie #cite(<Comrie1985>) 指出如果相对时态用于视角时间等同于说话时间的语境，那么其意义等价于相应的绝对时态。例如（#exr("ex:21.22")d）中后时时态的解释等价于简单将来时。英语没有完全自然的方式表示“未来中的未来”。Comrie 指出最接近的等价说法会使用 #en[about to] 构式，它标记近将来：#en[he will be about to X]。

==== 复合（“绝对-相对”）时态标记 <sec:21.4.1>
像上面讨论的相对时态标记的视角时间（PT）不是语法规定的，而是由语境特征决定的。然而 Comrie 指出一些语言确实有同时语法规定 PT 位置（相对 TU）和 TT 位置（相对 PT）的时态形式。Comrie 把这类情况称为“绝对-相对”时态标记；我们使用#sc[复合时态]这一术语。

英语过去完成体构式（#en[I had eaten]）可以用来表达“过去的过去”，如 #exr("ex:21.23") 所示。在例（#exr("ex:21.23")a）中，Sam 到达大本营的事件被断言在一个相对于过去视角时间（由前一小句定义，即说话人到达那里的时间）在过去的话题时间为真。在例（#exr("ex:21.23")b）中，Einstein 发表论文（1905 年）的事件被断言在一个相对于过去视角时间（即他获得诺贝尔奖的时间，1922 年）在过去的话题时间为真。

#ex[
#sublist[
#sub("a.", [
I reached the base camp Tuesday afternoon; Sam #en[had arrived] the previous evening.#linebreak()
])
#sub("b.", [
Einstein was awarded the Nobel prize in 1922, for a paper that he #en[had published] in 1905.
])
]

]

同样，将来完成体构式（#en[I will have eaten]）可以用来表达“未来中的过去”。在例（#exr("ex:21.24")a）中，Sam 到达大本营的事件被断言在一个相对于未来视角时间（说话人到达那里的时间）在过去的话题时间为真。另一个复合时态“过去中的未来”在（#exr("ex:21.24")b）中得到说明。这个句子断言 Einstein 获得诺贝尔奖（1922 年）的事件相对于过去视角时间（即他发表四篇开创性论文的年份，1905 年）在未来。

#ex[
#sublist[
#sub("a.", [
I expect to reach the base camp on Tuesday afternoon; Sam #en[will have arrived] the previous evening.#linebreak()
])
#sub("b.", [
Einstein published four ground-breaking papers in 1905, including the one for which he #en[would win] the Nobel prize in 1922.
])
]

]

例（#exr("ex:21.23")b）、（#exr("ex:21.24")a）和（#exr("ex:21.24")b）中斜体动词的 TT、PT 和 TU 相对位置显示在 #exr("ex:21.25") 的图表中。

#ex[

#sublist[
#sub("a.", [
#table(columns: 4, align: center + horizon, inset: (x: 5pt, y: 3.2pt), stroke: none, [\[ TT: 1905 \]], [PT], [TU], [“past in the past” (#exr("ex:21.23")b)], table.hline(stroke: 0.5pt), [1-3
| TSit |], [(1922)], [(now)], [])
])
#sub("b.", [
#table(columns: 4, align: center + horizon, inset: (x: 5pt, y: 3.2pt), stroke: none, [TU], [\[ TT: Mon. eve. \]], [PT], [“past in the future” (#exr("ex:21.24")a)], table.hline(stroke: 0.5pt), [1-3
  (now)], [| TSit |], [(Tues. pm)], [])
])
#sub("c.", [
#table(columns: 4, align: center + horizon, inset: (x: 5pt, y: 3.2pt), stroke: none, [PT], [\[ TT: 1922 \]], [TU], [“future in the past” (#exr("ex:21.24")b)], table.hline(stroke: 0.5pt), [1-3
  (1905)], [| TSit |], [(now)], [])
])
]

]

正如我们将在#ref(<sec:22>, supplement: none)看到的，过去完成体和将来完成体形式有歧义。除了（#exr("ex:21.23")–#exr("ex:21.24")）中说明的复合时态读法外，它们还可以用来指示完成体。本章只考虑它们的时态功能。#footnote[如#ref(<sec:22>, supplement: none)所讨论的，这里使用的时间副词确保只有复合时态读法可用。]

Comrie #cite(<Comrie1985>) 指出跨语言地看，大多数表达复合时态意义的形式在形态上是复合的；即它们涉及两个或更多语素的组合，像英语过去完成体和将来完成体构式。然而这一概括偶尔有例外，例如文学葡萄牙语中的单语素过去完成体 #en[ara]。

==== 间接引语中的时态序列 <sec:21.4.2>
直接引语与间接引语之间的差异在于直接引语声称是对说话人话语的精确引用，如（#exr("ex:21.26")a）所示，而间接引语不是（#exr("ex:21.26")b）。#footnote[大多数语言大概都区分直接引语与间接引语，但在一些语言中差异相当细微。据报道一些语言有一种中间形式“半直接引语”，其中一些但非全部直指成分（特别是代词和/或一致标记）转移其参照点。]

#ex[
#sublist[
#sub("a.", [
Yesterday Arthur told me, “I will meet you here again tomorrow.” #linebreak() 
#h(1fr)  \[#sc[direct]\]#linebreak()
])
#sub("b.", [
Yesterday Arthur told me that he would meet me there again today. #linebreak()
#h(1fr) \[#sc[indirect]\]
])
]

]

两种形式之间最重要的差异之一见于直指成分的使用。直接引语（#exr("ex:21.26")a）中的直指成分锚定于原说话人（Arthur）的视角以及原言语事件的时间和地点：#en[I] = Arthur；#en[you] = 原言语事件中的受话人，也就是当前报道事件中的说话人；#en[here] = 原言语事件地点；#en[tomorrow] = 原言语事件之后的第二天；等等。间接引语（#exr("ex:21.26")b）中的直指成分锚定于当前报道事件中说话人（=原言语事件中的受话人）的视角以及当前言语事件的时间和地点。所以 #en[I] 转为 #en[he]；#en[you] 转为 #en[me]；#en[here] 转为 #en[there]；#en[tomorrow] 转为 #en[today]，等等。

注意动词时态也转移：直接引语（#exr("ex:21.26")a）中的 #en[will meet] 在间接引语（#exr("ex:21.26")b）中变成 #en[would meet]。既然（绝对）时态是锚定于说话时间的直指范畴，这并不奇怪。自然可以假定这种时态转移自动跟随直指参照点的转移。在某些语言中这可能确实如此，但在英语和若干其他语言中，间接引语中时态的行为更复杂。（同样的问题也常出现在其他类型限定补足语中，例如除言语动词外还有思考和知道动词的补足语。）

Comrie #cite(<Comrie1985>) 呈现英语与俄语间接引语中时态用法之间的有趣对比。在俄语中，间接引语中动词的时态与直接引语中的时态相同，即原说话人在原言语行为中使用的时态。然而所有其他直指成分都转移到当前说话人的视角，正如英语中一样。#exr("ex:21.27") 呈现一个例子，报道 John 在过去某个未指明时间实施的一个言语行为：#footnote[数据来自 Comrie #cite(<Comrie1985>, supplement: [109])。这些例子中使用的非过去时在此语境中会被解释为未来指称。]

#ex[
#sublist[
#sub("a.", [
#table(columns: 5, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Džon], [skazal:], [“Ja], [ujdu], [zavtra.”], [John], [said], [#sc[1sg]], [will.leave], [tomorrow])#linebreak() ‘John said, “I will leave tomorrow”.’ #h(1fr)  \[#sc[direct]\]
])
#sub("b.", [
#table(columns: 8, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Džon], [skazal,], [čto], [on], [ujdet], [na], [sledujuščij], [den.], [John], [said], [#sc[comp]], [#sc[3sg]], [will.leave], [on], [next], [day])#linebreak() ‘John said that he would leave (lit: will leave) on the following day.’ #linebreak()
#h(1fr)  \[#sc[indirect]\]
])
] 
]

换句话说，俄语间接引语补足语（及其他限定补足语）中的动词获得相对时态标记：参照点不是当前说话时间，而是所报道言语事件的时间（或更一般地，主句的话题时间）。英语动词在这方面行为不同。例如在（#exr("ex:21.26")b）和（#exr("ex:21.27")b）的英语翻译中，原说话人使用简单将来时（#en[will leave]），间接引语中使用的形式是复合的“过去中的未来”时态（#en[would leave]）。如上所述，这是我们期望由于直指参照点从原言语事件时间转移到当前报道言语事件时间而发生的情况。然而还有其他语境中这种转移本身无法解释英语时态形式。

#exr("ex:21.28") 中的例子表明补足语动词的形式取决于母句（主句）动词的时态。假定 John 在（#exr("ex:21.28")a）和（#exr("ex:21.28")b）中的实际话语都使用现在进行体形式（#en[I am studying]）。当母句动词出现在将来时时，如（#exr("ex:21.28")b），英语似乎遵循与俄语相同的模式：间接引语中补足语动词的时态与原说话人会使用的时态相同。然而当母句动词出现在过去时时，这不总是成立：例如在（#exr("ex:21.28")a）中，我们看到过去进行体形式（#en[was studying]）而不是现在进行体（#en[is studying]）。

#ex[
#sublist[
#sub("a.", [
Yesterday I asked John what he was doing, and he said that he #en[was/\*is studying].#linebreak()
])
#sub("b.", [
If I ask him the same thing tomorrow, he will say that he #en[is/\*will be studying].
])
]

]

下面呈现说明这一对比的一些额外例子。出现的一个一般模式是，当补足语从句包含助动词时，如果母句动词出现在将来时（#exr("ex:21.28")b、#exr("ex:21.29")b、#exr("ex:21.30")b），该助动词保留其原时态形式。然而如果母句动词出现在过去时，助动词通常“后移”，即替换为相应的过去时形式，如（#exr("ex:21.28")a、#exr("ex:21.29")a、#exr("ex:21.31")b）所示。#footnote[本节余下部分的许多例子改编自 Declerck #cite(<Declerck1991>)。]

#ex[
#sublist[
#sub("a.", [
Yesterday I invited John to go out for pizza, but he said that he #en[had/\*has] just #en[eaten].#linebreak()
])
#sub("b.", [
If you invite him for pizza tomorrow, he will say that he #en[has/\*will~have] just #en[eaten].
])
]

]

#ex[
#sublist[
#sub("a.", [
In 2008 Ebenezer will say, “I #en[will] get tenure in 2011.”#linebreak()
])
#sub("b.", [
In 2008 Ebenezer will say that he #en[will] get tenure in 2011.
])
]

]

#ex[
#sublist[
#sub("a.", [
In 1987 Ebenezer said, “I #en[will] get tenure in 1992.”#linebreak()
])
#sub("b.", [
In 1987 Ebenezer said that he #en[would]/\*#en[will] get tenure in 1992.
])
]

]

当原报道话语包含一般过去时动词时，如果母句动词出现在将来时，原时态形式再次保留 #exr("ex:21.32")。这可能导致用过去时形式描述相对于当前说话时间在未来的事件，如（#exr("ex:21.32")b）所示。当母句动词出现在过去时时，一般过去时形式的后移常常是可选的，如 #exr("ex:21.33")。

#ex[
#sublist[
#sub("a.", [
In 2008 Ebenezer will say, “I #en[got] tenure in 2004.”#linebreak()
])
#sub("b.", [
In 2008 Ebenezer will say that he #en[got]/\*#en[will get] tenure in 2004.
])
]

]

#ex[
#sublist[
#sub("a.", [
In 1987 Ebenezer said, “I #en[got] tenure in 1982.”#linebreak()
])
#sub("b.", [
In 1987 Ebenezer said that he #en[got]/#en[had gotten] tenure in 1982.
])
]

]

还有其他某些语境中后移似乎也是可选的。例如，如果母句动词出现在过去时且补足语从句描述在说话时仍然为真的情境，补足语动词常常可以用过去时或现在时代替原说话人使用的现在时 #exr("ex:21.34")。然而即使在此语境中后移有时也是强制性的，如 #exr("ex:21.35") 所示。

#ex[
#sublist[
#sub("a.", [
Yesterday the mayor revealed that he #en[is/was] terminally ill.#linebreak()
])
#sub("b.", [
Last week John told me that he #en[likes/liked] you.#linebreak()
])
#sub("c.", [
The ancient Babylonians did not know that the earth #en[circles]/#en[circled] the sun.
])
]

]

#ex[
#sublist[
#sub("a.", [
I #sc[knew] you #en[liked]/\*#en[like] her.#linebreak()
])
#sub("b.", [
This is John’s wife.#linebreak()
  – Yes, I #sc[thought] he #en[was]/\*#en[is] married.
])
]

]

决定间接引语补足语时态形式的那套规则传统上称为“时态序列”。对英语时态序列的充分讨论超出本章范围。学者们对英语时态序列是否可以基于语义理由解释存在分歧。一些（如 #cite(<Comrie1985>)）论证这些规则纯粹是语法的，不能从时态形式的语义内容预测。另一些（如 #cite(<Declerck1991>)）论证语义分析是可能的，尽管规则需要相当复杂。

本节目的是表明间接引语补足语中的动词形式可能需要特殊处理：这些动词可能不表现出同一语言其他类型从句中发现的同种相对时态标记，而且直指参照点的正常转移可能无法解释时态的用法。最后，这是一个即使密切相关的语言之间也可能表现出显著差异的领域。

=== 度量时态与时间遥远性 <sec:21.5>
在形态上标记时态的语言中，最常见的时态系统涉及二分：过去对非过去，或未来对非未来。#footnote[Chung & Timberlake #cite(<ChungTimberlake1985>)。] 三分的形态区分，如#ref(<sec:20>, supplement: none)提到的立陶宛语过去对现在对未来范式（这里重述为 #exr("ex:21.36")）实际上有些不寻常。

#ex[
#sublist[
#sub("a.", [
dirb-#en[au]#linebreak()work-#sc[1sg]#sc[.past]#linebreak() ‘I worked/ was working’
])
#sub("b.", [
dirb-#en[u]#linebreak()work-#sc[1sg]#sc[.present]#linebreak() ‘I work/ am working’#linebreak()
])
#sub("c.", [
dirb-#en[s]-iu#linebreak()work-#sc[future]-#sc[1sg]#linebreak() ‘I will work/ will be working’
])
]

]

然而许多语言有动词词缀区分过去和/或未来时间指称的一个以上程度，例如“刚刚过去”对“近过去”对“远过去”。这类系统在班图语中特别著名。例 #exr("ex:21.37") 呈现班图语 ChiBemba 的一个范式，它有（除这里未显示的现在时外）对称的一组四个过去和四个未来时间标记。

#ex[
#sublist[
#sub("a.", [
remote past#linebreak()
    ba-#en[àlí]-bomb-#en[ele]   #linebreak()
#linebreak()‘they worked (before yesterday)’
])
#sub("b.", [
removed past#linebreak()
     ba-#en[àlíí]-bomba   #linebreak()
#linebreak()‘they worked (yesterday)’
])
#sub("c.", [
near past #linebreak()
    ba-#en[àcí]-bomba   #linebreak()
#linebreak()‘they worked (today)’
])
#sub("d.", [
immediate past #linebreak()
   ba-#en[á]-bomba   #linebreak()
#linebreak()‘they worked (within the last 3 hours)’
])
#sub("e.", [
immediate future   #linebreak()
 ba-#en[áláá]-bomba #linebreak()  
#linebreak()‘they’ll work (within the next 3 hours)’
])
#sub("f.", [
near future  #linebreak()
  ba-#en[léé] -bomba   
#linebreak()‘they’ll work (later today)’
])
#sub("g.", [
removed future  #linebreak()
 ba-#en[kà]-bomba  #linebreak() 
#linebreak()‘they’ll work (tomorrow)’
])
#sub("h.", [
remote future   #linebreak()
ba-#en[ká] -bomba   #linebreak()
#linebreak() ‘they’ll work (after tomorrow)’
])
]

]

在 Grebo 语（尼日尔-科尔多凡语系）中发现一个稍不那么复杂的系统，如 #exr("ex:21.38") 所示：

#ex[
#sublist[
#sub("a.", [
remote past #linebreak()
ne du-#en[da] bla #linebreak() 
#linebreak()‘I pounded rice (before yesterday)’
])
#sub("b.", [
yesterday past#linebreak()
ne du-#en[də] bla#linebreak()
#linebreak() ‘I pounded rice (yesterday)’
])
#sub("c.", [
today (past or future) #linebreak()
ne du-#en[e] bla #linebreak() 
#linebreak()‘I pounded/will pound rice (today)’
])
#sub("d.", [
tomorrow future #linebreak()
ne du-#en[a] bla #linebreak()
#linebreak()‘I will pound rice (tomorrow)’
])
#sub("e.", [
remote future #linebreak()
ne du-#en[də#subs[2]] bla #linebreak() 
#linebreak()‘I will pound rice (after tomorrow)’
])
]

]

这些系统有时称为“度量时态”或“分级时态”系统。然而近期一些研究论证至少在一些语言中，这些标记指示情境时间（TSit）相对于说话时间的位置，而不是话题时间（TT）的位置。#footnote[Cable #cite(<Cable2013>)、LaCross #cite(<LaCross2016>)。] 如果这是对的，那么这些标记将不符合 Klein 的时态定义。广泛使用的#sc[时间遥远性]这一标签足够一般，也可以包括这一类型。

正如例（#exr("ex:21.37")–#exr("ex:21.38")）所示，时间遥远性系统常常作出诸如“今天”对“昨天”、“昨天”对“前天”等区分。在这类系统中，“今天”范畴有时称为#sc[hodiernal]，“昨天过去”范畴有时称为#sc[hesternal]，基于拉丁语中表示“今天”和“昨天”的词。在一些语言中，时间遥远性用其他时间单位衡量，例如月或年；在一些语言中，单位选择可能根据哪个单位在语境上最相关而转移。一些语言作出其他种类区分，例如记得的过去对不记得的过去。#footnote[Botne #cite(<Botne2012>)。]

上面说明的 ChiBemba 和 Grebo 系统都是对称的，过去和未来范畴数量相等。对有 时间遥远性标记的语言来说，过去区分多于未来区分也相当常见。Nurse #cite(<Nurse2008>) 报告在他 210 种班图语样本中，约一半只有一个未来范畴，而 80\% 有不止一个程度的过去时间标记。

当语言确实有多个对比性未来标记时，其中一个或多个获得与确定程度相关的次要意义（遥远未来标记较低确定性）并不罕见。这类次要意义在一些语言中也与过去时间标记相关，遥远性指示降低的确定性。#footnote[Botne #cite(<Botne2012>)、Nurse #cite(<Nurse2008>)。]

=== 结语 <sec:21.6>
我们采用 Klein 的（绝对）时态定义，即指示 TT 与 TU 之间的时间关系；体指示 TT 与 TSit 之间的时间关系。我们进一步假定相对时态指示 TT 与某个语境决定的视角时间（PT）之间的时间关系。重要的是记住时态-体标记的观察到的用法不仅取决于这些语素的语义内容。当我们试图分析这些标记的意义时，还需要考虑以下额外因素：

#xbullets((
[#en[体的敏感性]（限于特定 aktionsart/情境类型）；],
[在不同情境类型中具有不同语义功能的潜力；],
[强制效应；],
[在主句与从句中具有不同用法的潜力；],
[标记触发的预设；],
[可能增加额外意义的隐涵；],
[潜在的多义和/或习语涵义。],
))

这些点中有几个在我们讨论英语一般现在时时得到说明。

#readingbox([延伸阅读], [
Comrie #cite(<Comrie1985>, supplement: [ch. 1]) 提供了时态研究的良好介绍，并在（§1.8）对区分意义与用法的重要性作了良好讨论，特别是对时态标记。Michaelis #cite(<Michaelis2006>) 是另一个有帮助的介绍，主要聚焦英语。Botne #cite(<Botne2012>) 总结我们对“度量时态”系统所知。
])

#readingbox([讨论练习], [
#para[A: Draw time-line diagrams and provide an appropriate label for the italicized verb in the following sentences:]

~

#readingbox([Model answer], [
我设法在下午 3:15 到达车站，但火车在 3:00 整 #en[已经开走]。

#table(columns: 4, align: center + horizon, inset: (x: 5pt, y: 3.2pt), stroke: none, [\[  TT: 3:00  \]], [PT], [TU], [“past in the past”], table.hline(stroke: 0.5pt), [1-3
     | TSit |], [(3:15)], [], [])

])

#xenum((
[当我从医院回到家时，我妻子 #en[写了] 一封信给我的医生。],
[当我从医院回到家时，我妻子 #en[正在写] 一封信给我的医生。],
[我在 1976 年逃离红色高棉；我兄弟两年后 #en[将逃出]。],
[我可以在下午 5:00 前到达车站，但火车将在下午 3:00 #en[已经出发]。],
[今天早上总统撤销了一道他仅 12 小时前 #en[发布] 的行政命令。],
))

])

#readingbox([家庭作业], [
#para[A: Draw time-line diagrams for the clauses which contain the italicized verb forms, and name the tense/aspect expressed by those forms:]

~

#readingbox([Model answer], [
爱因斯坦在 1905 年发表了四篇开创性论文，包括他 1922 年 #en[将因此获得] 诺贝尔奖的那一篇。

#table(columns: 4, align: center + horizon, inset: (x: 5pt, y: 3.2pt), stroke: none, [PT], [\[  TT: 1922  \]], [TU], [“future in the past”], table.hline(stroke: 0.5pt), [1-3
  (1905)], [| TSit |], [(2016)], [])

])

#xenum((
[当我旅行回来时，一家流浪猫 #en[住] 在我的车库里。],
[新总统将于 1 月 20 日搬入白宫；前任总统及其家人将于 1 月 19 日 #en[已经腾空] 住所。],
[吉卜林五岁时被送回英国；十一年后他 #en[将回到] 印度做记者。],
[通往德里昂堡的道路对美国第三集团军来说始于 1944 年 8 月 5 日下午 3 点在犹他滩登陆。第三集团军四天前已在英格兰由小乔治·S·巴顿中将指挥下 #en[被激活]。#footnote[#link("http://warfarehistorynetwork.com/daily/wwii/general-george-s-pattons-lost-battle/")[http://warfarehistorynetwork.com/daily/wwii/general-george-s-pattons-lost-battle/]]],
))

])
