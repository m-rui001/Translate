#import "../template.typ": *
#import "../refs.typ": *

== 体 <sec:20>
=== 引言 <sec:20.1>
在本书最后一个单元中，我们考察标记时态和体的语法语素的意义。时态和体标记都贡献关于所描述事件或情境时间的信息。大体上说，时态标记告诉我们情境在时间中的位置，如 #exr("ex:20.1") 所示；而体标记告诉我们情境在时间中的分布，如 #exr("ex:20.2") 所示。

#ex[
#sublist[
#sub("a.", [
dirb-#en[au]#linebreak()work-#sc[1sg]#sc[.past]#linebreak() ‘I worked/ was working’
])
#sub("b.", [
dirb-#en[u]#linebreak()work-#sc[1sg]#sc[.present]#linebreak() ‘I work/ am working’
])
#sub("c.", [
dirb-#en[s]-iu#linebreak()work-#sc[future-]#sc[1sg]#linebreak() ‘I will work/ will be working’#linebreak()
])
]

]

#ex[
#sublist[
#sub("a.", [
When I got home from the hospital, my wife #en[wrote] a letter to my doctor.#linebreak()
])
#sub("b.", [
When I got home from the hospital, my wife #en[was writing] a letter to my doctor.
])
]

]

正如我们将看到的，我们在词语意义研究中遇到的许多相同问题也与时态和体标记研究相关：区分蕴涵与选择性限制及其他预设；隐涵和强制作为新意义的来源；多义与习语义的可能性；等等。

本章聚焦体，下一章考察时态。我们在第 #ref(<sec:20.2>, supplement: none) 节先讨论#sc[情境类型]，有时称为#sc[情境体]或 #en[Aktionsart]（德语“动作类型”）。结果表明，情境类型（例如事件与状态之间的差异）对时态和体标记的解释都有显著影响。

在第 #ref(<sec:20.3>, supplement: none) 节中，我们引入#sc[话题时间]这一概念，即所讨论的时间，它在我们处理时态和体的方法中将起重要作用。第 #ref(<sec:20.4>, supplement: none) 节讨论语法体，探究跨语言语法标记最常区分的那些体意义种类。第 #ref(<sec:20.5>, supplement: none) 节和第 #ref(<sec:20.6>, supplement: none) 节探讨情境类型（#en[Aktionsart]）与语法体相互作用的一些方式。

=== 情境类型 <sec:20.2>
在思考时态和体标记可以表达哪些种类意义之前，我们需要先思考说话人可能想描述哪些种类情境。我们可以把所有情境分成两个基本类别：#sc[状态]与#sc[事件]。（这就是为什么我们说“情境类型”而不是“事件类型”；我们需要一个既包括状态也包括事件的术语。#footnote[一些作者使用 #en[eventuality] 或 #en[actionality] 而不是 #en[situation]。]）非正式地，我们可以把事件定义为某物“发生”的情境，把状态定义为没有什么发生的情境。

粗略地说，如果你拍摄一段状态视频，它看起来会像快照，因为没有什么变化；但如果你拍摄一段事件视频，它就不会看起来像快照，因为某物会变化。更精确地说，我们可以把状态定义为随时间同质的情境：它被理解为在所描述时间跨度内每个瞬间都相同。描述状态性情境的句子例子包括：#en[this tea is cold]；#en[my puppy is playful]；#en[George is my brother]。当然，说状态是没有什么变化的情境并不意味着这些情境永远不会改变。茶可以重新加热，小狗会长大，等等。它只是意味着这种变化不是当前所描述情境的一部分。

相反，我们可以把#sc[事件]定义为随时间不同质的情境，即涉及某种变化的情境。用更技术性的术语说，事件被称为#sc[动态]的，或内部复杂的。描述事件性情境的句子例子包括：#en[my tea got cold]；#en[my puppy is playing]；#en[George hit my brother]；#en[Susan will write a letter]。

在把情境分类为各种类型时，我们感兴趣的是那些在语言上相关的区分，因此有语言证据支持我们所作区分很重要。#footnote[结果表明情境类型在句法以及语义中都起重要作用。] 人们已经识别出若干区分状态与事件的测试。例如，只有描述事件性情境的句子才能恰当地用来回答 #en[What happened?] 这一问题。#footnote[Jackendoff（1976：100，1983：179）。] 应用这一测试引导我们得出结论：句子（#exr("ex:20.3")a–d）描述事件性情境，而句子（#exr("ex:20.3")e–h）描述状态性情境。

#ex[
#sublist[
#sub("a.", [
\[\]Mary kissed the bishop.
])
#sub("b.", [
\[\]the sun set.
])
#sub("c.", [
\[\]Peter sang Cantonese folk songs.
])
#sub("d.", [
\[\]the grapes rotted on the vine.
])
#sub("e.", [
\[\*\]Sally was Irish.
])
#sub("f.", [
\[\*\]the grapes were rotten.
])
#sub("g.", [
\[\*\]William had three older brothers.
])
#sub("h.", [
\[\*\]George loved sauerkraut.
])
]

]

第二个测试是，只有事件性情境才能用动词的进行体（#en[be V-ing]）形式自然描述，虽然对某些状态，进行体可以用来强制一个标记性解释。这一测试表明句子（#exr("ex:20.4")a–c）描述事件性情境，而句子（#exr("ex:20.4")d–g）描述状态性情境。句子（#exr("ex:20.4")h–i）涉及根据其他证据我们会归类为状态性的情境。这里进行体只有在特殊强制解释下才可接受：（#exr("ex:20.4")h）被解释为意味着这一情境是暂时的且不太可能持续很久，而（#exr("ex:20.4")i）被解释为意味着 Arthur 以某种方式行为（事件性解释）。在某些语境中，（#exr("ex:20.4")e）可能以类似（#exr("ex:20.4")i）的强制解释而被接受。

#ex[
#sublist[
#sub("a.", [
\[\]Mary is kissing the bishop.
])
#sub("b.", [
\[\]The sun is setting.
])
#sub("c.", [
\[\]Peter is singing Cantonese folk songs.
])
#sub("d.", [
\[\*\]This room is being too warm.
])
#sub("e.", [
\[\*\]Sally is being Irish.
])
#sub("f.", [
\[\*\]William is having a headache.
])
#sub("g.", [
\[\*\]George is loving sauerkraut.
])
#sub("h.", [
\[\]George is loving all the attention he is getting this week.
])
#sub("i.", [
\[\]Arthur is being himself.
])
]

]

第三个测试是，在英语中，用一般现在时描述的事件性情境获得#sc[习惯]解释，而状态用一般现在时不会产生这样的解释。例如（#exr("ex:20.5")c）意味着 Peter 有唱粤语民歌的习惯；他定期这样做。相比之下，（#exr("ex:20.5")e）并不意味着 William 频繁或有规律地头痛；它只是关于现在时间（=说话时间）的陈述。这一测试表明句子（#exr("ex:20.5")a–c）描述事件性情境，而句子（#exr("ex:20.5")d–e）描述状态性情境。

#ex[
#sublist[
#sub("a.", [
Mary kisses the bishop (every Saturday).#linebreak()
])
#sub("b.", [
The sun sets in the west.#linebreak()
])
#sub("c.", [
Peter sings Cantonese folk songs.#linebreak()
])
#sub("d.", [
This room is too warm.#linebreak()
])
#sub("e.", [
William has a headache.
])
]

]

一些作者引用某些测试作为区分状态与事件的证据，而这些测试实际上是施事/意愿性与非施事/非意愿性情境的测试。例如，只有施事/意愿性情境通常才能用祈使句表达；被施事取向状语（如 #en[deliberately]）修饰；或作为控制谓词（#en[try, persuade, forbid] 等）的补足语出现。结果表明大多数状态是非施事的，但并非所有非施事谓词都是状态（例如 #en[die, melt, fall]、#en[bleed] 等）。此外，一些状态谓词可以出现在祈使句或控制补足语中（#en[Be careful! He is trying to be good. I persuaded her to be less formal.]），表明这些状态至少潜在地是意愿性的。对正确的问题使用正确的测试很重要。

第二个重要区分是#sc[有界]（telic）事件与#sc[无界]（atelic）事件之间的区分。有界事件是有自然终点的事件。例子包括死亡、到达、吃一个三明治、过河和建一座房子。在每种情况下，都容易知道事件何时结束：病人死了，三明治没了，房子建成了，等等。

许多有界事件（例如 #en[build]、#en[destroy]、#en[die] 等）涉及某个论元（一般是受事者或主题）的某种状态变化。这个论元“度量”事件，意思是结果状态一实现，事件就结束。#footnote[“度量”这一术语来自 Tenny #cite(<Tenny1987>)。Dowty #cite(<Dowty1991>) 使用“增量主题”这一术语指以渐进/增量阶段“度量”事件的论元，因此增量主题的状态直接反映事件的进展。] 一些有界事件由一个不经历任何状态变化的论元度量，例如 #en[read a novel]：当小说读了一半，事件也就过了一半，但小说不必然以任何方式变化。其他有界事件由通常完全不被表达为论元的某物度量或划定界限，例如 #en[run five miles]、#en[fly to Paris]、#en[drive from Calgary to Vancouver] 等。像这样的运动事件由所穿越的路径度量；主题沿路径的进展反映事件的进展。正如 Dowty #cite(<Dowty1991>) 指出的，对许多这样的谓词，路径可以可选地表达为句法论元：#en[swim the English channel, ford the river, hike the Annapurna Circuit, drive the Trans-Amazonian Highway] 等。

无界事件是没有自然终点的事件。例子包括唱歌、走、流血、发抖、看画、提手提箱等。这些事件没有构成其终点的自然部分。它们可以无限继续，直到行动者决定停止或某物介入结束事件。

Dowty #cite(<Dowty1979>) 识别出若干区分有界与无界事件的测试。最广泛使用的两个在（#exr("ex:20.6")–#exr("ex:20.7")）中得到说明。对无界事件的描述可以自然地由表达持续时间的短语修饰，如 #exr("ex:20.6")；这对有界事件不自然。相比之下，对有界事件的描述可以自然地由表达时间边界的短语修饰，如 #exr("ex:20.7")；这对无界事件不自然。

#ex[
#sublist[
#sub("a.", [
\[\]sang in Cantonese.
])
#sub("b.", [
\[\]chased his pet iguana.
])
#sub("c.", [
\[\]stared at the man sitting next to him.
])
#sub("d.", [
\[\*\]broke three teeth.
])
#sub("e.", [
\[\*\]recognized the man sitting next to him.
])
#sub("f.", [
\[\*\]found his pet iguana.
])
]

]

#ex[
#sublist[
#sub("a.", [
\[??\]sang in Cantonese.  (could only mean, ‘In ten minutes Peter began to sing…’)
])
#sub("b.", [
\[\*\]chased his pet iguana.
])
#sub("c.", [
\[\*\]stared at the man sitting next to him.
])
#sub("d.", [
\[\]broke three teeth.
])
#sub("e.", [
\[\]recognized the man sitting next to him.
])
#sub("f.", [
\[\]found his pet iguana.
])
]

]

情境体有时被称为“词汇体”，因为某些动词倾向于与特定情境类型相关联。例如 #en[die] 和 #en[break] 固有地有界，而 #en[chase] 和 #en[stare] 根本上是无界的。然而在许多句子中，整个 VP（有时整个小句）帮助确定所描述的情境类型。例如对许多及物动词，事件的有界性取决于宾语 NP 是否以某种方式被量化或限定：#en[eat ice cream] 是无界的，但 #en[eat a pint of ice cream] 是有界的；#en[sing folk songs] 是无界的，但 #en[sing “The Skye boat song”] 是有界的。同样，如上所述，运动事件的有界性可能取决于路径是否以某种方式被划定界限：#en[walk] 是无界的，但 #en[walk to the beach] 是有界的。

甚至存在主语 NP 属性可以决定事件有界性的情况。动词 #en[arrive] 通常描述有界事件，如（#exr("ex:20.40")a）所示；但带光杆复数主语时，这个动词也可以用来描述无界事件，如（#exr("ex:20.40")b–c）所示。所以一般而言不能只通过看谓词来预测有界性。

#ex[
#sublist[
#sub("a.", [
John arrived at the hotel in/\*for three hours.
])
#sub("b.", [
Tourists arrived at the hotel all night long.
])
#sub("c.", [
Refugees arrived at the border for weeks.
])
]

]

基于我们迄今讨论的两个区分，我们可以对情境类型作如下分类：

#ex[
#cetz.canvas(length: 1cm, {
  import cetz.draw: *
  content((0, 2.4), text(size: 9.5pt)[Types of situations/eventualities])
  content((-1.8, 1.1), text(size: 9.5pt)[Event])
  content((1.8, 1.1), text(size: 9.5pt)[State])
  content((-3.5, -0.2), text(size: 9.5pt)[Telic (bounded)])
  content((-0.3, -0.2), text(size: 9.5pt)[Atelic (unbounded)])
  line((0, 2.15), (-1.8, 1.3), stroke: 0.7pt + rgb("#233d5c"))
  line((0, 2.15), (1.8, 1.3), stroke: 0.7pt + rgb("#233d5c"))
  line((-1.8, 0.9), (-3.5, 0.0), stroke: 0.7pt + rgb("#233d5c"))
  line((-1.8, 0.9), (-0.3, 0.0), stroke: 0.7pt + rgb("#233d5c"))
})

]

第三个重要区分是#sc[持续]情境与#sc[非持续]（瞬时）情境之间的区分。持续情境是延伸于一个时间间隔之上的情境（唱歌、跳舞、读诗、爬山），而非持续情境是被理解为在一瞬间发生的情境（认出某人、到达终点线、打响指、窗子破裂）。帮助作出这一区分的一个测试是，用进行体描述的非持续情境（#en[He is tapping on the door/blinking his eyes] 等）通常需要迭代解释（某事反复发生、一遍又一遍）。持续情境（#en[He is reading your poem/climbing the mountain] 等）不是这样。

人们通常识别五种主要情境类型，可以用上面讨论的三个特征来区分，如表 #tr("extab:20.9") 所示。#footnote[前四种类型由于 Dowty #cite(<Dowty1979>) 和 Vendler #cite(<Vendler1957>) 的工作而众所周知。半事件类由 Smith #cite(<Smith1997>) 基于 Comrie #cite(<Comrie1976>, supplement: [42]) 添加。] 活动（activities）是无界事件，如 #en[dance, sing, carry a sword, hold a sign] 等。达成（achievements）是被理解为瞬时的有界事件（通常涉及状态变化）：#en[break, die, recognize, arrive, find] 等。完成（accomplishments）是持续的有界事件，意味着它们需要一段时间才能达到终点。完成常涉及导致某种状态变化的过程。例子包括 #en[eat a pint of ice cream, build a house, run to the beach, clear a table] 等。半事件（semelfactives）是不涉及任何状态变化的瞬时事件：#en[blink, wink, tap, snap, clap, click] 等。虽然它们是非持续的，但由于不涉及状态变化且没有东西度量它们，它们被视为无界的。

#tbl(caption: [表 20.1：Aktionsart（情境类型）（#cite(<Smith1997>)：3）], body: [
#table(columns: 4, align: center + horizon, inset: (x: 5pt, y: 3.2pt), stroke: none, table.hline(stroke: 0.5pt), [Situations], [Static], [Durative], [Telic], table.hline(stroke: 0.5pt), [State], [+], [+], [–#footnote[Smith leaves the telicity of states unspecified, because it is not contrastive; here I follow Van Valin & LaPolla#cite(<VanValinLaPolla1997>, supplement: [93]) in specifying states as atelic.]], [Activity], [–], [+], [–#h(7.0em)], [Accomplishment], [–], [+], [+#h(7.0em)], [Achievement], [–], [–], [+#h(7.0em)], [Semelfactive], [–], [–], [–#h(7.0em)])
])

对某些目的来说，进一步区分两类状态是有帮助的：阶段层面（暂时）与个体层面（永久）。#footnote[Carlson #cite(<Carlson1977>)、Kratzer #cite(<Kratzer1995>)。] 我们在讨论时态和体标记意义时经常提到这些情境类型。但首先我们通过识别时间指称的三个“基点”来开始该讨论：说话时间、情境时间，以及“话题时间”。

=== 话题时间 <sec:20.3>
时态标记常被描述为把情境“定位”于时间中，如下面广泛引用的时态定义 #exr("ex:20.10") 所示：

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

这些定义说时态标记规定情境相对于某个其他时间（一般是“现在时刻”=说话时间）的时间。然而正如 Klein #cite(<Klein1994>) 指出的，如下例子似乎对“时态把情境定位在时间中”这一主张构成问题：

#ex[
#sublist[
#sub("a.", [
I took a cab back to the hotel. #en[The cab driver was Latvian].#footnote[Michaelis#cite(<Michaelis2006>).]
])
#sub("b.", [
They found John in the bathtub. #en[He was dead].#footnote[Klein#cite(<Klein1994>, supplement: [22]).]
])
#sub("c.", [
Tuesday morning we ate leftovers from Chili’s for breakfast and checked out of the Little America Hotel… #en[The Grand Canyon was enormous]. We walked along the rim taking pictures amazed at how beautiful and massive the canyon is.#footnote[#link("http://scottnmegan.blogspot.com/2009/04/arizona-part-2.html")[http://scottnmegan.blogspot.com/2009/04/arizona-part-2.html]]
])
] 
]

如果这些例子中斜体部分的过去时指示所描述情境位于说话时间之前，这是否意味着出租车司机在说话时不再是拉脱维亚人？或 John 在说话时不再死了？或大峡谷在说话时不再是巨大的了？鉴于这类例子，Klein 提出时态实际上定位或限制说话人的#sc[断言]，而不是定位情境本身。也就是说，时态指示说话人就哪个时间段作出主张的位置。

Klein 用#sc[话题时间]这一术语指说话人就其作出主张的时间段，或用他的话说，“在特定场合说话人主张所限于的时间跨度”（1994）。这一术语选择建立在广泛使用的“话题”定义（“我们谈论的东西”）之上。所以话题时间就是我们谈论的时间跨度。Klein 把话题时间（TT）与上面提到的另外两个重要时间区分开：TSit，正在描述的事件或情境的时间；以及 TU，话语时间（=说话时间）。#footnote[正如我们将在#ref(<sec:21>, supplement: none)讨论的，Klein 的框架基于 Reichenbach #cite(<Reichenbach1947>, supplement: [§51]) 的一个提议。]

话题时间可以由时间副词如 #en[yesterday] 或 #en[next year] 规定，或由时间状语从句规定，如上面例 #exr("ex:20.2") 所示（#en[When I got home from the hospital]）。它也可以由语境决定。例如在像（#exr("ex:20.11")c）这样的叙事序列中，话题时间部分由小句在序列中的位置决定。一般过去时中的事件类动词使话题时间前移，而一般过去时中的状态谓词从前面的主线事件继承话题时间。该例子的斜体部分只对叙事该阶段的话题时间作出断言；不对话语时间作出断言。

Klein #cite(<Klein1994>, supplement: [4]) 描述了一个法官和证人在法庭上想象中的微型对话。他指出证人回答的第二句不能恰当地用现在时表达，尽管所讨论的书在说话时大概仍是俄语的。这是因为法官的问题确立了一个先于当前言语事件时间的具体话题时间（#en[when you looked into the room]），任何恰当的回答都必须与同一话题时间相关。

#ex[

Judge: What did you notice when you looked into the room?#linebreak()
Witness: There was a book on the table. #en[It was/\#is in Russian].#footnote[#cite(<Klein1994>): 4.]

]

Klein 假定 TSit 和 TT 的值是时间间隔而非简单时间点，而 TU 可以被当作一个点。使用这三个概念，Klein 如下定义时态和体：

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

我们可以用 #exr("ex:20.2") 中的例子说明 Klein 对体的定义，这里重述为 #exr("ex:20.14")。如上所述，这些例子中的时间状语从句（#en[When I got home from the hospital]）规定话题时间的位置。这里话题时间的持续时间似乎有些模糊且依赖语境，部分受我们对写一封信需要多长时间的知识影响。（#exr("ex:20.14")a）中#sc[完整体]的使用表明写信完全发生在话题时间之内。在最自然的解释下，写信在说话人到家之后开始，并在其后不久完成。（#exr("ex:20.14")b）中#sc[未完成体]的使用表明写信延伸到话题时间界限之外。在最自然的解释下，写信在说话人到家之前开始，在说话时甚至可能尚未完成。#footnote[#sc[完整体]和#sc[未完成体]这些术语将在下面第 #ref(<sec:20.4>, supplement: none) 节更仔细定义。]

#ex[
#sublist[
#sub("a.", [
When I got home from the hospital, my wife #en[wrote] a letter to my doctor.#linebreak()
])
#sub("b.", [
When I got home from the hospital, my wife #en[was writing] a letter to my doctor.
])
]

]

我们将在#ref(<sec:21>, supplement: none)讨论 Klein 对时态的定义。在本章余下部分我们聚焦体。

=== 语法体 <sec:20.4>
情境类型（#en[Aktionsart]）是情境本身固有的属性。语法体是说话人对情境描述的特征，即对所讨论情境所作主张的一部分。语法体有时被称为#sc[视点体]，反映如下直觉：语法体标记指示说话人选择看待或描述情境的方式，而不是情境本身的某种属性。

这一直觉反映在一些广泛引用的体的定义中。例如 Comrie #cite(<Comrie1976>, supplement: [3]) 说：“体是看待情境内部时间构成的不同方式。”Smith #cite(<Smith1997>, supplement: [2–3]) 说：“体视点以特定视角或焦点呈现情境，很像相机镜头的焦点。视点给出所谈论情境的完整或部分视图。”使用 Smith 的相机镜头隐喻，我们可以把#sc[完整体]描述为广角视图：情境适合在说话人视角的时间框架内。#sc[未完成体]像缩放或特写视图，只聚焦所描述情境的一部分，而情境整体延伸超出说话人视角的边界。

这两个定义都有帮助，但它们可能倾向于掩盖一个关于语法体性质的重要点，即语法体标记对句子真值条件有贡献。例如句子（#exr("ex:20.15")a–b）只在其体上不同。两者都标记过去时，但（#exr("ex:20.15")b）标记#sc[未完成体]，而（#exr("ex:20.15")a）涉及#sc[完整体]。如果在 2010 年说出，（#exr("ex:20.15")b）（据报道）会为真而（#exr("ex:20.15")a）会为假，因为邻国的干预。所以不同体标记代表对世界的不同主张。

#ex[
#sublist[
#sub("a.", [
The Syrians #en[built] a nuclear weapon with North Korean technology.#linebreak()
])
#sub("b.", [
The Syrians #en[were building] a nuclear weapon with North Korean technology.
])
]

]

上一节提到的 Klein 对体的定义通过把情境的时间结构不与说话人视角关联，而与作出断言所关于的时间（话题时间）关联，反映了这一洞见：体指示 TT 与 TSit 之间的时间关系。作为初步近似，我们可以把#sc[完整体]定义为指示情境时间适合在话题时间之内（TSit ${⊆}$ TT）；把#sc[未完成体]定义为指示话题时间完全适合在情境时间之内（TT ${⊂}$ TSit）。这些是关于两个时间间隔之间关系的客观主张，在特定情境中可以被评价为真或假。

再举一例，（#exr("ex:20.16")a–b）中的时间状语从句为每个句子中的主句确立话题时间。（#exr("ex:20.16")a）中主句的未完成体形式表明话题时间完全包含在情境时间之内。换句话说，TSit（“挖隧道”这一事件）的边界（特别是终点）延伸超出 TT（守卫们在圣诞派对上的时间）的边界。因此（#exr("ex:20.16")a）中对事件的未完成体描述可能为真，即使隧道从未完成。相比之下，（#exr("ex:20.16")b）中主句的完整体形式表明情境时间包含在话题时间之内。这意味着整个“挖隧道”事件发生在守卫们参加派对的时间跨度内。

#ex[
#sublist[
#sub("a.", [
While the guards were at the Christmas party, the prisoners #en[were digging] a tunnel  under the fence (but they never finished it).#linebreak()
])
#sub("b.", [
While the guards were at the Christmas party, the prisoners #en[dug] a tunnel under the fence (\#but they never finished it).
])
]

]

挖隧道是有界情境，具体说是完成；所以它的终点或顶点是事件不可或缺的一部分。因此如果隧道没有完成，（#exr("ex:20.16")b）中对事件的完整体描述就不会为真。这个例子说明一个事件的未完成体描述可能在一个该事件完整体描述为假的情境中为真。#exr("ex:20.17") 中的图表表示例（#exr("ex:20.16")a–b）中话语时间、话题时间（守卫们在派对上的时间）和情境时间（囚犯们挖隧道）的相对位置。（时间线右端指向未来，而时间线左端指向过去。）

#ex[
#sublist[
#sub("a.", [
#table(columns: 4, align: center + horizon, inset: (x: 5pt, y: 3.2pt), stroke: none, [], [\[  TT  \]], [|], [\[#exr("ex:20.16")a; #sc[imperfective aspect]\]], table.hline(stroke: 0.5pt), [1-3], […===TSit===…], [TU], [])
])
#sub("b.", [
#table(columns: 4, align: center + horizon, inset: (x: 5pt, y: 3.2pt), stroke: none, [], [\[ #h(1em) TT #h(1em) \]], [|], [\[#exr("ex:20.16")b; #sc[perfective aspect]\]], table.hline(stroke: 0.5pt), [1-3], [|=TSit=|], [TU], [])
])
]

]

==== 完整体与未完成体 <sec:20.4.1>
Comrie #cite(<Comrie1976>) 按如下层级对最常标记的体范畴分类，从完整体与未完成体之间的对比开始。

#ex[
#cetz.canvas(length: 1cm, {
  import cetz.draw: *
  content((0, 2.6), text(size: 9.5pt)[#sc[aspects]])
  content((-2.1, 1.4), text(size: 9.5pt)[#sc[imperfective]])
  content((1.8, 1.4), text(size: 9.5pt)[#sc[perfective]])
  content((-2.9, 0.2), text(size: 9.5pt)[continuous])
  content((-0.7, 0.2), text(size: 9.5pt)[habitual])
  content((-3.9, -1.0), text(size: 9.5pt)[non-progressive])
  content((-1.6, -1.0), text(size: 9.5pt)[progressive])
  line((0, 2.35), (-2.1, 1.62), stroke: 0.7pt + rgb("#233d5c"))
  line((0, 2.35), (1.8, 1.62), stroke: 0.7pt + rgb("#233d5c"))
  line((-2.1, 1.2), (-2.9, 0.42), stroke: 0.7pt + rgb("#233d5c"))
  line((-2.1, 1.2), (-0.7, 0.42), stroke: 0.7pt + rgb("#233d5c"))
  line((-2.9, 0.0), (-3.9, -0.8), stroke: 0.7pt + rgb("#233d5c"))
  line((-2.9, 0.0), (-1.6, -0.8), stroke: 0.7pt + rgb("#233d5c"))
})

]

在许多语言中，完整体是描述过去事件的默认或未标记方式。它只是断言事件发生了。注意我们在例（#exr("ex:20.15")–#exr("ex:20.16")）中用英语一般过去时说明完整体；在没有任何显性体标记时，过去事件的默认解释通常假定完整体。然而体不同于时态。许多语言在未来（例如 #en[will eat] 与 #en[will be eating]）以及过去都区分完整体与未完成体。

在一些语言中语法上区分不同种类的未完成体意义。#sc[习惯]体描述重复发生的事件或正在持续的状态，它是某个时间段的特征属性。#footnote[Comrie #cite(<Comrie1976>, supplement: [27–28])。] 非习惯性的未完成体通常称为#sc[持续体]或#sc[进行体]。这两个范畴之间的差异在于它们的选择性限制，而不是蕴涵。术语#sc[进行体]一般用于只描述事件而不描述状态的非习惯性未完成体标记。Comrie 用#sc[持续体]指不以这种方式受限、可以同时用于状态和事件的非习惯性未完成体标记。然而在一些语言中，#sc[持续体]这一术语用于主要描述状态的体标记。

英语没有的一般未完成体标记。（#exr("ex:20.19")a）中说明的 #en[be + V-ing] 形式具体是进行体意义。习惯意义可以用一般现在时表达，如（#exr("ex:20.19")b），或用助动词 #en[used to]（用于过去的习惯），如（#exr("ex:20.19")c）。

#ex[
#sublist[
#sub("a.", [
Mary is playing tennis.#linebreak()
])
#sub("b.", [
Mary plays tennis.#linebreak()
])
#sub("c.", [
Mary used to play tennis.
])
]

]

西班牙语既有的一般未完成体形式，也有更具体的进行体。未完成体形式在习惯意义与持续意义之间有歧义，如（#exr("ex:20.20")b）所示。#footnote[#cite(<Comrie1976>)：25。]

#ex[
#sublist[
#sub("a.", [
#en[Juan llegó].  ‘Juan arrived.’ #h(1fr)  \[#sc[perfective]\]#linebreak()
])
#sub("b.", [
#en[Juan llegaba].  ‘Juan was arriving/used to arrive.’ #h(1fr)  \[#sc[imperfective]\]#linebreak()
])
#sub("c.", [
#en[Juan estaba llegando].  ‘Juan was arriving.’ #h(1fr)  \[#sc[progressive]\]
])
]

]

==== 习惯体、持续体与进行体 <sec:20.4.2>
汉语普通话的未完成体标记 #en[zài]“进行”和 #en[zhe]“持续”常被引用为 Comrie 持续体与进行体区分的典范例子。这两个语素之间最重要的差异在于各自可以修饰的情境类型。#en[Zài] 只与事件共现（#exr("ex:20.21")a）；不能用来标记状态（#exr("ex:20.21")b）。在主句中，#en[zhe] 主要用于状态（#exr("ex:20.22")a–b），一般与事件不兼容（#exr("ex:20.22")c），尽管在这方面似乎有一些方言变异。#footnote[参见例如 Klein & Li 等 #cite(<KleinEtAl2000>, supplement: [738])，例 10。此外，Li & Thompson #cite(<LiThompson1981>) 指出 #en[zhe] 加句末助词 #en[ne] 的组合有独特意义且可以与事件共现。除非另行注明，（#exr("ex:20.21")–#exr("ex:20.24")）中的例子来自 Li & Thompson #cite(<LiThompson1981>, supplement: [220–222])。]

#ex[
#sublist[
#sub("a.", [
#table(columns: 3, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Zhāngsān], [zài], [tiào.], [Zhangsan], [#sc[prog]], [jump])#linebreak() ‘Zhangsan is jumping.’
])
#sub("b.", [
#table(columns: 4, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [\*Wo], [zài], [xǐhuān], [Měiguó.], [#sc[1sg]], [#sc[prog]], [like], [America])#linebreak() (intended: ‘I am liking America.’)  #footnote[Sun#cite(<Sun2011>, supplement: [90]).]
])
] 
]

#ex[
#sublist[
#sub("a.", [
#table(columns: 4, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Chēzi], [zài], [wàimian], [tíng-zhe.], [car], [at], [outside], [remain-#sc[cont]])#linebreak() ‘The car is parked outside.’
])
#sub("b.", [
#table(columns: 4, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Tā], [zài], [chuáng-shàng], [tǎng-zhe.], [#sc[3sg]], [at], [bed-on], [lie-#sc[cont]])#linebreak() ‘He is lying on the bed.’
])
#sub("c.", [
#table(columns: 2, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [\*Zhāngsān], [tiào-zhe.], [Zhangsan], [jump-#sc[cont]])#linebreak() (intended: ‘Zhangsan is jumping.’)
])
] 
]

一些动词同时允许状态和事件意义。例如 #en[chuān] 既可以表示“穿”又可以表示“穿上”；#en[ná] 既可以表示“拿着”又可以表示“拿起”。在这种情况下，#en[zài] 选择事件读法，而 #en[zhe] 选择状态读法。

#ex[
#sublist[
#sub("a.", [
#table(columns: 4, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Tā], [zài], [chuān], [pí-xié.], [#sc[3sg]], [#sc[prog]], [wear], [leather-shoe])#linebreak() ‘He is putting on leather shoes.’
])
#sub("b.", [
#table(columns: 3, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Tā], [chuān-zhe], [pí-xié.], [#sc[3sg]], [wear-#sc[cont]], [leather-shoe])#linebreak() ‘He is wearing leather shoes.’
])
] 
]

#ex[
#sublist[
#sub("a.", [
#table(columns: 4, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Tā], [zài], [ná], [bàozhǐ.], [#sc[3sg]], [#sc[prog]], [hold], [newspaper])#linebreak() ‘He is picking up a/the newspaper.’
])
#sub("b.", [
#table(columns: 3, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Tā], [ná-zhe], [bàozhǐ.], [#sc[3sg]], [hold-#sc[cont]], [newspaper])#linebreak() ‘He is holding a/the newspaper.’
])
] 
]

Yeh #cite(<Yeh1993>) 和许多后续作者指出只有阶段层面（暂时）状态可以用 #en[zhe] 标记；它一般不与个体层面（永久）状态兼容。#footnote[（#exr("ex:20.25")–#exr("ex:20.26")）中的例子来自 Smith #cite(<Smith1997>, supplement: [274])。除了不与阶段层面状态共现外，关于哪些状态谓词可以与 #en[zhe] 组合似乎还有一些特殊的词汇限制。]

#ex[

#table(columns: 2, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [\*Tā], [cōnghuì-zhe.], [#sc[3sg]], [intelligent-#sc[cont]])#linebreak() (for: ‘He is intelligent.’) 

]

虽然这些例子都被翻译成现在时，但现在时间指称不是任一标记意义的一部分，如 #exr("ex:20.26") 中的过去时间指称所示。

#ex[

#table(columns: 6, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Nǐ], [dāngshí], [mí-zhe], [Mǎkèsī,], [Ēngésī,], [Lièníng.], [#sc[2sg]], [then], [fascinate-#sc[cont]], [Marx], [Engels], [Lenin])#linebreak() ‘At that time you were fascinated by Marx, Engels and Lenin.’ 

]

迄今我们只考虑了这些标记的主句用法。在像 #exr("ex:20.27") 这样的状语从句中，#en[zhe] 可以自由地与状态和事件谓词共现。#footnote[（#exr("ex:20.27")）中的例子来自 Li & Thompson #cite(<LiThompson1981>, supplement: [223])。] 正如 Smith #cite(<Smith1997>, supplement: [275]) 指出的，在这个语境中 #en[zhe] 在语法上是强制性的；它不能被 #en[zai] 替换。这说明一个重要的一般要点：时态或体标记在从句中的功能可能相当不同于其在主句中的功能。当我们试图确定一个语素的语义属性时，可能有必要分别处理这两种用法。

#ex[
#sublist[
#sub("a.", [
#table(columns: 7, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Tā], [kū-zhe], [pǎo], [huí], [jiā], [qù], [le.], [#sc[3sg]], [cry-#sc[cont]], [run], [return], [house], [go], [#sc[cos]])#linebreak() ‘He ran home crying.’
])
#sub("b.", [
#table(columns: 6, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Xiǎo], [gǒu], [yáo-zhe], [wěiba], [pǎo], [le.], [small], [dog], [shake-#sc[cont]], [tail], [run], [#sc[cos]])#linebreak() ‘The little dog ran away wagging its tail.’
])
] 
]

==== 完成体、展望体与其他体 <sec:20.4.3>
使用 Klein 的术语，我们可以把#sc[完成体]（或#sc[回顾体]）定义为指示情境时间先于话题时间（TSit ${<}$ TT）；把#sc[展望体]定义为指示情境时间晚于话题时间（TT ${<}$ TSit）。英语中的完成体由助动词 #en[have] + 过去分词标记，例如 #en[has eaten]、#en[has arrived] 等。Comrie #cite(<Comrie1976>, supplement: [64]) 提出 #en[going to V] 构式（例如 #en[the ship is going to sail]）是表达英语展望体的一种方式。表达这一意义的其他方式包括 #en[the ship is about to sail] 和 #en[the ship is on the point of sailing]。

#sc[完成体]（perfect）和#sc[完整体]（perfective）这两个术语常被混淆，甚至一些语言学家也混淆，但清楚区分很重要。我们将在#ref(<sec:22>, supplement: none)较详细讨论完成体。

==== 次要体范畴 <sec:20.4.4>
许多语言有指称所描述情境“阶段”的体标记。例如一些语言有#sc[起始体]，指示情境的开始落在话题时间之内。这类标记常被翻译为 #en[begin to X]。（术语 #sc[inchoative] 有时用于这一意义，但更常见的是该术语限于状态变化或进入状态，例如 #en[to become fat, get old, get rich] 等。）一些语言有#sc[终结体]或#sc[完成体]，指示情境的结束落在话题时间之内。#sc[延续体]将意味着 #en[continue to X] 或 #en[keep on X-ing]。

#sc[迭代体]（或#sc[重复体]）用于指重复发生的事件。这类形式常被翻译成英语短语如 #en[over and over, more and more, here and there] 等。#sc[分配体]可以被视为迭代体的一个子类型；它指示动作由群体成员一个接一个地做或对群体成员一个接一个地做。#footnote[#link("http://www-01.sil.org/linguistics/GlossaryOflinguisticTerms/WhatIsDistributiveAspect.htm")[http://www-01.sil.org/linguistics/GlossaryOflinguisticTerms/WhatIsDistributiveAspect.htm]]

=== 体与情境类型 <sec:20.5>
我们采用的定义预测某些语法体对某些情境类型不可用。例如未完成体定义为指示 TT ${⊂}$ TSit，这意味着用未完成体表达的情境不能是严格非持续的；情境时间必须有一定持续时间。半事件被理解为瞬时；它没有持续时间。因此当半事件用未完成体描述时（例如 #en[he was tapping on the window]），它不能被解释为指单个实例，而必须获得迭代（=重复）解释。同样，瞬时状态变化不能用未完成体描述（例如 ??#en[He was recognizing his old classmate]），除非有某些非常不寻常的语境。对其他状态变化，使用未完成体（例如 #en[he was dying]）可能把指称从变化本身转移到导致变化的过程。这种转移可以被视为一种强制。

同样的限制适用于汉语普通话中的半事件。在汉语中如同英语中，用未完成体描述的半事件不能被解释为指单个实例，而必须获得迭代解释 #exr("ex:20.28")。正如我们会预测的，这只有在进行体 #en[zai] 下才可能，而在持续体 #en[zhe] 下不可能。

#ex[

#table(columns: 4, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Zhāngsān], [zài], [qiāo], [mén.], [Zhangsan], [#sc[prog]], [knock], [door])#linebreak() ‘Zhangsan is knocking on the door.’  (#cite(<Smith1997>): 272)

]

同样，完整体定义为指示 TSit ${⊆}$ TT 对可以恰当用完整体表达的情境种类作出预测。当状态用完整体描述时，所断言的是该状态在话题时间期间为真，如上所述。当事件用完整体描述时，所断言的是整个事件发生在话题时间之内。对没有固有终点的活动，过去时的完整体描述可以被解释为描述一段有界的活动时期，如（#exr("ex:20.29")）所示。

#ex[

I played tennis yesterday.#linebreak()
(interpretation: ‘Yesterday I played tennis #en[for a while].’)

]

对有界事件（特别是完成），终点或顶点是事件固有的一部分；所以如果顶点实际上没有达到，该事件的完整体描述就应为假。这一预测对英语成立，如上面例（#exr("ex:20.16")b）所示，对许多其他语言也成立。然而人们识别出一些语言，其中对用完整体表达的完成，这种顶点只是隐涵而非蕴涵。例如在他加禄语中，说“我除去了污渍，但肥皂用完了，所以我没能除去它”并不矛盾。#footnote[Dell #cite(<Dell1983>, supplement: [186])。] 其他可能出现这种“非顶点完成”的语言包括印地语、汉语普通话、泰语、若干藏缅语族语言、各种菲律宾型语言，以及至少两种萨利什语。#footnote[参考文献：印地语（#cite(<Singh1991>)、#cite(<Singh1998>)），汉语普通话（#cite(<SohKuo2005>)、#cite(<KoenigChief2008>)），泰语（#cite(<KoenigMuansuwan2000>)），萨利什语（#cite(<Bar-elEtAl2005>)），藏缅语（Larin Adams，私人通信）。]

非顶点完成可以出现的准确条件因语言而异，但这类情况的存在可能表明我们需要以某种方式修改对#sc[完整体]的定义。我们可能考虑的另一个替代方案始于如下认识：完成由两个“阶段”组成：第一阶段是导致第二阶段（状态变化）的过程或活动。#footnote[Klein & Li 等 #cite(<KleinEtAl2000>)。] 例如在建房子时，第一阶段是做建造工作，第二阶段是一座完成的房子开始存在。我们可以通过认识到对后一类语言（如汉语或他加禄语），在某些条件下通常描述完成的 VP 可以用来仅指事件的第一阶段，即过程或活动，来说明英语类语言与汉语或他加禄语类语言之间的差异。

这种两阶段分析也给我们一种方式思考关于英语完成谓词的一个令人困惑的事实，Dowty #cite(<Dowty1979>) 称之为“未完成体悖论”。Dowty 基于 Vendler #cite(<Vendler1957>) 对这些事实的讨论指出，对状态和活动谓词，未完成体陈述（#exr("ex:20.30")a、#exr("ex:20.31")a）蕴涵相应的完整体陈述（#exr("ex:20.30")b、#exr("ex:20.31")b）。然而对完成谓词，这一蕴涵不成立（#exr("ex:20.32")–#exr("ex:20.33")）。

#ex[
#sublist[
#sub("a.", [
Arnold was wearing a wig.#linebreak()
])
#sub("b.", [
Arnold wore a wig. #h(1fr) \[a entails b\]
])
]

]

#ex[
#sublist[
#sub("a.", [
George was speaking Etruscan.#linebreak()
])
#sub("b.", [
George spoke Etruscan. #h(1fr) \[a entails b\]
])
]

]

#ex[
#sublist[
#sub("a.", [
Felix was writing a letter.#linebreak()
])
#sub("b.", [
Felix wrote a letter. #h(1fr) \[a does not entail b\]
])
]

]

#ex[
#sublist[
#sub("a.", [
Sarah was running to the library.#linebreak()
])
#sub("b.", [
Sarah ran to the library. #h(1fr) \[a does not entail b\]
])
]

]

Dowty 接着问：鉴于完成总是有自然终点这一事实，如果那个终点从未达到，事件的未完成体描述如何可以被视为真？#footnote[Dowty 的解决方案是提出进行体不仅编码体而且编码情态，即对某类可能世界的量化。他把相关可能世界类别称为#sc[惯性世界]，并如下定义：惯性世界是一个与所讨论现实世界直到并包括话题时间完全相同的可能世界，“并且在此时间之后事件的未来进程以最与过去事件进程相容的方式发展”（#cite(<Dowty1979>, supplement: [148])）。换句话说，惯性世界是给定情境的预期结果实际实现的可能世界。Dowty 随后提出进行体的新定义，说 #en[John was X-ing] 在就时间间隔 I 断言时为真，当且仅当（i）有某个更长的时间间隔 I$'$ 包含 I 并延伸超出 I 的终点；且（ii）就时间间隔 I$'$ 断言时，#en[John X-ed] 在所有惯性世界中为真。] 看来英语像汉语和他加禄语一样允许意义转移，使通常描述完成的 VP 可以用来仅指事件的第一阶段。然而在英语中，这种转移似乎只有在未完成体中才可能。

=== 体的敏感性 <sec:20.6>
通常描述一种情境类型的谓词有时可以被语境因素强制成不同情境类型（Aktionsart）。de Swart #cite(<deSwart1998>, supplement: [360]) 如下描述这一过程：

#quotebox[
通常，当事件性描述的体特征\[即 Aktionsart；PK\]与语境中某个其他元素的体约束之间存在冲突时，强制被触发。体重新解释的适切性强烈依赖语言语境和世界知识。
]

例如在例（#exr("ex:20.34")a）中，一个基本上状态性的谓词（#en[know the answer]）被副词 #en[suddenly] 强制成状态变化（达成）解释，该副词强调状态的起点。#footnote[#exr("ex:20.34") 中的例子改编自 de Swart #cite(<deSwart1998>, supplement: [359])。]

#ex[
#sublist[
#sub("a.", [
Suddenly I knew the answer.#linebreak()
])
#sub("b.", [
I read #en[The Lord of the Rings] for a few minutes.#linebreak()
])
#sub("c.", [
John played the sonata for about eight hours.#linebreak()
])
#sub("d.", [
For months, the train arrived late.
])
]

]

例（#exr("ex:20.34")b–c）都涉及通常描述有界事件（特别是完成）的谓词：#en[read] #en[The Lord of the Rings] 和 #en[play the sonata]。在两种情况下活动读法由规定事件持续的状语 PP 强制。在（#exr("ex:20.34")b）中，规定的时间跨度（#en[a few minutes]）对于完成读 #en[The Lord of the Rings] 的整个事件来说太短。结果我们把该陈述解释为说话人进行了某种活动，即读 #en[The Lord of the Rings] 的一些部分，持续几分钟。在（#exr("ex:20.34")c）中，规定的时间跨度（#en[for about eight hours]）比通常演奏一首奏鸣曲所需的时间长得多。最自然的解释是 John 在约八小时内一遍又一遍地演奏这首奏鸣曲。这一迭代解释描述一种活动，因为它没有自然终点。

例（#exr("ex:20.34")d）涉及一个既有界又瞬时（即达成）的谓词（#en[arrive]）。基本意义的瞬时性质与状语短语（#en[for months]）规定的长持续时间冲突，导致习惯解释：在那几个月里，火车无论何时运行总是或通常晚点。如上所述，习惯情境可以被视为一种状态。

de Swart #cite(<deSwart1998>) 指出强制效应常由与某些时态和体标记相关的一种选择性限制触发。在上面第 #ref(<sec:20.2>, supplement: none) 节和 #ref(<sec:20.4.2>, supplement: none) 节中，我们讨论了只能通常用于描述事件而不用于状态的语法语素例子（英语和汉语普通话中的进行体标记）。类似限制也在许多其他语言中发现：某些时态或体标记可能选择特定情境类型（Aktionsart）。de Swart #cite(<deSwart1998>) 把这类选择性限制称为#sc[体的敏感性]。

在第 #ref(<sec:20.2>, supplement: none) 节中，我们用像（#exr("ex:20.35")a–c）这样的例子说明了状态谓词通常不能用进行体表达这一原则。然而我们在那里指出，某些这类例子在特定语境中带有强制解释时可能可接受。例如（#exr("ex:20.35")d）中的进行体暗示所描述状态是暂时的且可能只持续很短时间。（#exr("ex:20.35")e）的进行体形式似乎把一个在一般现在时中会是同义反复的基本状态命题（#en[he is himself]）强制成事件性（活动）解释，大致是“以典型于他的方式行为”。

#ex[
#sublist[
#sub("a.", [
\[\*\]This room is being too warm.
])
#sub("b.", [
\[\*\]I am knowing the answer.
])
#sub("c.", [
\[\*\]George is loving sauerkraut.
])
#sub("d.", [
\[\]George is loving all the attention he is getting this week.
])
#sub("e.", [
\[\]Arthur is being himself.
])
]

]

De Swart 讨论法语中两种过去时形式：#en[passé simple]（简单过去时）与 #en[imparfait]（未完成过去时）。她提出它们主要在其体的敏感性上不同：#en[passé simple] 只与有界情境共现，而 #en[imparfait] 只与无界情境共现。表达过去为真的状态的正常方式是用 #en[imparfait]，如（#exr("ex:20.36")a）所示，因为状态自然不是有界的。当 #en[passé simple] 用于状态谓词时，如（#exr("ex:20.36")b）所示，句子必须通过某种强制效应获得有界解释。取决于语境，它可以通过指称状态的开始（起始读法）或有界化，或通过描述只在有限时期成立的状态而有界化。

#ex[
#sublist[
#sub("a.", [
#table(columns: 3, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Anne], [#en[était]], [triste.], [Anne], [was(#sc[imp])], [sad])#linebreak() ‘Anne was sad.’
])
#sub("b.", [
#table(columns: 3, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Anne], [#en[fut]], [triste.], [Anne], [was(#sc[ps])], [sad])#linebreak() ‘Anne became sad.’ or: ‘Anne was sad for a while.’
])
] 
]

（#exr("ex:20.37")a）第二句中 #en[passé simple] 的使用使通常状态性的谓词被解释为发生在叙事中前一个事件之后的事件（状态变化）。（#exr("ex:20.37")b）中 #en[imparfait] 的使用被解释为描述与前一句所描述事件重叠的状态。

#ex[
#sublist[
#sub("a.", [
#table(columns: 7, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Georges], [annonça], [sa], [résignation.#h(1em)], [Anne], [#en[fut]], [triste.], [George], [announced], [his], [resignation.#h(1em)], [Anne], [was(#sc[ps])], [sad])#linebreak() ‘George announced his resignation. Anne became sad (as a result).’
])
#sub("b.", [
#table(columns: 7, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Georges], [annonça], [sa], [résignation.#h(1em)], [Anne], [#en[était]], [triste.], [George], [announced], [his], [resignation.#h(1em)], [Anne], [was(#sc[imp])], [sad])#linebreak() ‘George announced his resignation. Anne was sad (during that time).’
])
] 
]

类似对比在 #exr("ex:20.38") 中得到说明。（#exr("ex:20.38")a）第二分句中 #en[passé simple] 的使用使“过街”被解释为发生在上一分句事件之后的有界事件（完成）。（#exr("ex:20.38")b）中 #en[imparfait] 的使用被解释为描述与上一分句所描述事件重叠的无界事件（活动）。

#ex[
#sublist[
#sub("a.", [
#table(columns: 8, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Quand], [elle], [vit], [Georges,], [Anne], [#en[traversa]], [la], [rue.], [when], [she], [saw], [George], [Anne], [crossed(#sc[ps])], [the], [street])#linebreak() ‘When/after she saw George, Anne crossed the street.’
])
#sub("b.", [
#table(columns: 8, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Quand], [elle], [vit], [Georges,], [Anne], [#en[traversait]], [la], [rue.], [when], [she], [saw], [George], [Anne], [crossed(#sc[imp])], [the], [street])#linebreak() ‘When she saw George, Anne was crossing the street.’
])
] 
]

#exr("ex:20.39") 中的状语短语“for two hours”给本来无界的活动（弹钢琴）强加边界。在这个语境中，对过去事件最自然的描述会使用 #en[passé simple]，如（#exr("ex:20.39")a）所示。De Swart 指出（#exr("ex:20.39")b）中 #en[imparfait] 的使用不能描述 Anne 弹两小时钢琴的单个事件，但可以获得习惯解释：每当她弹钢琴时，她过去常弹两小时。

#ex[
#sublist[
#sub("a.", [
#table(columns: 7, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Anne], [#en[joua]], [du], [piano], [pendant], [deux], [heures.], [Anne], [played(#sc[ps])], [the], [piano], [for], [two], [hours])#linebreak() ‘Anne played the piano for two hours.’
])
#sub("b.", [
#table(columns: 7, align: left, inset: (x: 3pt, y: 1.5pt), stroke: none, [Anne], [#en[jouait]], [du], [piano], [pendant], [deux], [heures.], [Anne], [played(#sc[imp])], [the], [piano], [for], [two], [hours])#linebreak() ‘Anne used to play the piano for two hours.’
])
] 
]

我们将在接下来两章看到更多由体的敏感性产生的强制效应例子。

=== 结语 <sec:20.7>
#en[Aktionsart]（情境体）是基于情境的时间轮廓即其“运行时间”形状对情境（事件和状态）分类的方式。状态是随时间同质的情境（在所描述时间跨度内没有变化），而事件涉及某种变化。用于区分不同事件类别的主要特征是持续性和有界性。

语法体（或“视点体”）是说话人在描述情境时作出的选择，是对所讨论情境所作主张的一部分。它由语法语素表达，这些语素指示情境运行时间与“话题时间”（即作出主张所关于的时间）之间的关系。最基本的区分是完整体（指示情境时间包含在话题时间之内）与未完成体（指示情境时间延伸超出话题时间边界）之间的区分。

一些时态和体标记对它们可以用来描述的情境类型强加选择性限制。de Swart #cite(<deSwart1998>) 把这类选择性限制称为#sc[体的敏感性]。当所描述情境的预期时间轮廓与描述中使用的时态或体标记的体的敏感性冲突，或与小句中某个其他元素（如状语短语）冲突时，可能强制出一个涉及不同 #en[aktionsart] 的新解释。这种强制是解释时态和体标记的基本意义（已确立的涵义）如何说明其观察到的用法范围的重要因素。

#readingbox([延伸阅读], [
Comrie #cite(<Comrie1976>) 仍然是关于语法体类型学的极好资源。Smith #cite(<Smith1997>) 是关于语法（或“视点”）体和 #en[aktionsart]（情境体）的另一部奠基性著作。Binnick #cite(<Binnick2006>) 对这些主题作了有益概述，Klein #cite(<Klein2009>) 对他的时态和体理论作了有益介绍。Dowty #cite(<Dowty1979>) 对 #en[aktionsart] 范畴作了很好的描述，并总结了一些用于识别和区分它们的有用测试。
])

#readingbox([讨论练习], [
#para[A: (Patterned after#cite(<Kearns2000>).) Identify the most likely situation type (#en[aktionsart]) for the following predicates (possible answers: #sc[state, activity, achievement, accomplishment, semelfactive]):]

#xenum((
[#en[swim]],
[#en[be happy]],
[#en[wake up]],
[#en[snap your fingers]],
[#en[compose a sonnet]],
[#en[swim the English channel]],
[#en[drink coffee]],
[#en[drink two cups of coffee]],
[#en[expire]（例如签证、护照等）],
[#en[own]（例如 #en[John owns a parrot]）],
))

])

#readingbox([家庭作业], [
#para[A: (Adapted from#cite(<Saeed2009>).) Some English verbs are polysemous between a stative sense and a dynamic (eventive) sense. Show how the progressive aspect can be used to distinguish these two senses for each of the following five verbs: #en[weigh, extend, surround, smell], #en[apply] (e.g. #en[that law doesn’t apply] vs. #en[apply for a job]).]

~

#readingbox([Model answer: #en[have]], [

#xenum((
[#sc[状态性]：She has/\#is having four grown children.],
[#sc[动态]：She is having a baby.],
))

])

#para[B: Show how you would use time adverbials (e.g. #en[for an hour] vs. #en[in an hour]) to determine whether each of the following situations is telic or atelic:]

#xenum((
[Walter laughed.],
[Susan realized her mistake.],
[Horace played piano sonatas.],
[Horace played Beethoven’s #en[Pathétique] sonata.],
[Martha resented George’s comment.],
))

#para[C: Describe the coercion effects in the following examples:]

#xenum((
[As I walked through his door, #en[I was instantly aware] of the quiet strength of mind Buzz possesses.#footnote[#link("http://www.vvoice.org/?module=displaystory&story_id=3725&format=html")[http://www.vvoice.org/?module=displaystory&story_id=3725&format=html]]],
[William recited the #en[Iliad] for a few minutes.],
[John knocked on the door for ten minutes.],
[四川阿土勒尔村的孩子们多年来一直用藤梯攀爬 800 米高的悬崖去上学。],
))

])
