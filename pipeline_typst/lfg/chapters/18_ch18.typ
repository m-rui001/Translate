#import "../template.typ": *

#chap(18, [信息结构])
#byline[安妮·扎嫩（Annie Zaenen）]
#affil[斯坦福大学（Stanford University）]

#abstract[
本章第一节概述信息结构（IS）中的概念讨论，第二节描述 LFG 在该领域的工作，第三节旨在对 LFG 关于 IS 的研究作穷尽性综述。
]

#block(width: 100%, above: 0em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #set text(size: 8.4pt, fill: luma(85))
  Annie Zaenen. 2023. Information structure. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 823–853. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185972.
]

#sec[引言]

在 LFG 中，对信息结构的关注催生了许多有趣的语言个案研究，但例如与句法领域不同，无论是所需作出的区分还是应采用的术语，都尚无普遍接受的看法。鉴于这种情况，我们首先对 IS 中的概念讨论作一般性的、非 LFG 特有的综述（第 2 节）。希望这能提醒读者检查自己所读的 LFG 文献究竟使用了话题、焦点或对比的哪一种含义。第 3 节描述 LFG 研究的大致思路，着重介绍常被援引的一些概念以及关于 IS 应如何纳入 LFG 架构的主要提议。第 4 节给出 LFG 在 IS 方面研究的穷尽性概览（缩略条目）。本章综述不包括历史研究；这些将由 Booth & Butt 2023 [本卷] 涵盖。

#sec[什么是信息结构？]

信息结构考察话语生产者如何向受众呈现语言编码的信息。它研究这种组织的句内方面，而语篇结构（Discourse Structure, DS）研究更大文本单位的整体组织。术语“信息结构”（IS）由 Halliday (1967) 提出；Chafe (1976) 引入了“信息包装”（information packaging）这一术语，Vallduví (1992) 也使用该术语。近来人们普遍接受，将 DS 与 IS 分开是可取的，但描述 IS 时往往不可能不对 DS 作某些假设：例如，句子话题与语篇话题的概念相互关联，且常常未被清楚区分。DS 和 IS 通常都被视为语用学的一部分，区别于主要关注信息内容的语义学，而 DS 和 IS 关注信息管理（参看 Krifka 2008）。但同样，信息内容与信息管理的某些方面紧密交织，例如辖域现象、述谓概念和代词解释（如见 Reinhart 1981 和 King & Zaenen 2004）。

IS 区分可以通过韵律、语序和/或形态实现。本节主要讨论语序和形态；韵律见 Bögel 2023 [本卷]。

IS 实体可以被说成是语言性质的，例如 NP、VP 等；也可以被视为心理性的。在多数情况下，我们能够接触和研究的只是心理状态的语言反射。这导致术语混乱。例如，话题是句子中的文本实体，还是话语生产者意图谈论的实体/事态，即指称？例如 Reinhart 的讨论很大程度上是在语言实体层面上进行的：句子中的所有 NP 都是可能的话题，新信息会被添加到该 NP 的文件卡上，或者按照 Heim (1982) 或 Kamp (1981) 的意义新建一张文件卡。

在讨论话题时，这种歧义往往为害不大。它在讨论焦点时造成更多混乱。考虑句子 John washed it 作为对 What happened to the car? 的回答。这里 John washed 被视为焦点，但在多数句法理论中，它在任何层级上都不是一个成分，例外是 Steedman 的范畴语法框架（如见 Steedman 2000）。

Lambrecht (1994) 和 Vallduví (1992) 明确表示他们把话题和焦点视为心理性的，而语言实体应称为话题表达和焦点表达。他们诉诸一种语用性的共同背景（common ground）概念#super[1]#box[#footnote(numbering: it => [])[1 这一概念源自 Stalnaker (1970)，他把共同背景定义为在说出句子的时刻对话者共有的语用预设集合。对 Stalnaker 来说，当一个命题的参与者“将其真值视为理所当然”，并“假定语境中涉及的其他人也这样做”时，该命题就是语用预设的。Lambrecht 是否持相同看法并不完全清楚。Lambrecht (1994: 44) 指出：“这里‘了解一个命题’应理解为‘对它的所指有心理意象’，而不是‘知道其真值’。”详见 Dryer 1995 的广泛讨论。]]，其中对话者的意图发挥作用。这与 IS 如何融入完备的文本形式表征这一问题相关，而后者往往相当模糊。最常见的隐喻是 IS 给出更新文件卡的指令。对 Lambrecht (1994) 而言，语用预设与断言是命题集合，话题—焦点结构则相对于这些集合来定义。这一切最终如何在人类心智中表征，肯定超出本综述的范围。为方便起见，我将假定对话者对其参与的语篇具有结构化表征，并将这一表征称为编码 IS 的语言实体的指称。

IS 作为语用学的一部分，假定信息传递依赖于对话者拥有一个共同背景，互动从中展开，话语生产者引入受众尚未知晓的信息。对话者处于特定的信息状态，并意图通过互动改变这一状态。于是，一个话语可以分为两部分：一部分将其与前述内容联系起来，另一部分引入新信息。在这种二分下，话题、主位或背景是将话语与前文语篇联系起来的部分，而述题、述位或焦点则通过提供新信息推进语篇。即便忽略语篇话题的概念和全焦点话语的存在，这两套概念仍然不清楚，且不同作者的定义各不相同。把握主要区分的一个有用途径是从 Dahl (1974) 的观察出发（另见 Jacobs 1984）：假定语境中正在讨论 John 喝什么，那么像 John drinks beer 这样的句子可以同时被分析为以 John 为话题、drinks beer 为述题，或者以 John drinks 为背景、beer 为（窄）焦点。句子是关于 John 的（话题），因此其余部分是述题；但新信息即焦点是 beer，因为我们已经知道 John 喝了点东西。关注焦点的研究者常把主要划分视为背景—焦点，而关注话题的研究者更常把它视为话题—述题。Vallduví 的三分提议把两种观点结合起来，他提出 link—focus—tail，其中 link 和 tail 共同构成 ground。

除了这些离散观点，还有把信息结构视为渐变的观点。例如，布拉格学派（如 Firbas 1975）把话题描述为“交际动力”（communicative dynamism）最低的材料，而交际动力由三个参数决定：线性顺序、语义考量（如动词类型）以及语境依赖程度。这些观点在 LFG 文献中不常被提及，但一些研究者提出了关于激活/显著性（如 Andréasson 2009 和 O’Connor 2006）或话题适宜性（Dalrymple & Nikolaeva 2011）的层级分析。

其他作者提出把话题和焦点等概念进一步分析为特征束，我们将在第 3.1 节讨论。这允许更精细的区分。

LFG 中没有被接受的信息结构观，但影响最大的观点是 Lambrecht (1994)、Vallduví（Vallduví 1992, Vallduví & Vilkuna 1998, Vallduví & Engdahl 1996）以及 Reinhart (1981)。只有少数 LFG 提议全面处理概念问题。

下文将更详细地考察一些 IS 概念，然后讨论 LFG 在该领域的工作。

#subsec[话题概念]

最有影响的提议之一是“关于性话题”（aboutness topic），这一名称由 Reinhart (1981) 提出，但该思想至少可追溯到 Kuno 早期的工作，后来出版为 Kuno (1987)（另见 Dahl 1974）。这里假定的与前文语篇的联系相当宽泛：话题的指称被预设为存在（基于 Strawson 1964）。Reinhart 追随 Kuno，使用“X 谈到 Y”“说起 X”“至于 X”等说法作为测试，以区分话题与句中其他 NP。人们认识到这些测试并不十分有效。例如，“说起 X”是出了名地用于转换话题的表达，因此不能用作延续话题的诊断标准。

Reinhart 使用文件卡隐喻（参看 Heim 1982）来解释话题的作用：它指示听者应把句子所含信息存储在哪里。该提议不区分延续话题和转换话题（见下文），并明确假定每个句子只有一个话题。例如，对于句子 All crows are black，所提供的信息被归类在 crows 之下，并被理解为关于所有乌鸦集合的断言。（因此，评估它的自然方式是检查乌鸦集合的成员，看是否有不是黑色的，而不是检查非黑色的东西，看是否有乌鸦。）这种看法似乎基于对文件卡过于字面的理解。对于像 What about John and Mary? They got married but he doesn’t love her（改编自 Lambrecht 1994）这样的语篇片段，似乎很难声称这些信息只存储在 John 之下而不是（也）存储在 Mary 之下。

单一话题的观点被 Lambrecht (1994) 明确拒绝，他把 Reinhart (1981) 对话题与非话题定指词的区分视为显著性差异。这一观点导致了区分主要话题与次要话题的提议（见下文）。Lambrecht 也拒绝 Reinhart 的语义预设概念。对 Reinhart 而言，追随 Strawson (1964)，话题被预设为存在。Lambrecht 的预设概念是语用性的，不要求这一点。对他而言，结构化意义最重要的语用分节是语用预设与语用断言（述题）之间的分节，其中语用预设是说话者假定听者也同样假定的内容，而语用断言是听者在听到句子之后被期望假定的内容。对 Lambrecht 来说，否定量词 nobody 可以作话题。然而，多数作者把话题概念限定为可由定指词或特指不定词表达的指称。不过并非所有人都同意：例如见 Endriss (2009) 和 Gécseg & Kiefer (2009)。

Vallduví (1992) 的“链接”（link）概念接近话题概念，但它明确限制在首位元素。他把这一首位#super[2]#box[#footnote(numbering: it => [])[2 他允许两个话题，条件是它们位于句中所有其他元素之前。]]理解为要求此类元素充当地址指针，指示听者前往 Heim (1982) 意义上的某个地址或卡片。当句中元素不需要指向新地址的指针时，它们不是链接（话题），而是“尾”（tail）。尾大致对应于他人所称的次要话题或延续话题。Vallduví 的链接概念限于所谓的转换话题：即与上一句话题不同的话题#super[3]#box[#footnote(numbering: it => [])[3 Vallduví & Engdahl (1996) 第 5.1.1 节的讨论表明，转换话题与首位的对应并非对所有语言都成立。它还表明，把话题概念限制为转换话题颇为尴尬，因为瑞典语例子表明首位也可以是延续话题的位置。]]。

正如这段简短讨论所示，根据与前文语篇中某元素（话题与之有照应关系）的属性来区分话题是有用的。（讨论往往局限于考虑上一句中的元素。）先行语可以是话题，此时我们得到延续话题；也可以是焦点，此时我们得到转换话题（对应于 Vallduví 的链接）。有人声称某些构式明确标示转换话题#super[4]#box[#footnote(numbering: it => [])[4 例如 Vallduví (1992) 所分析的加泰罗尼亚语中的首位元素。]]。延续话题的概念接近语篇话题。两者或许可以这样区分：延续话题必须是紧邻的前一语篇单位（如句子）的话题，而语篇（或熟悉）话题可以更宽泛，但并非所有作者都作此区分。一些作者把“关于性话题”这一术语保留给转换话题，从而将其与延续话题区分开来（如见 Frascarelli & Hinterhölzl 2007，他们表明意大利语和德语中这些话题有不同的语言实现）。延续话题常常不显式表达（如在所谓 pro-drop 语言中）。一些作者认为这些句子无话题，另一些则假定理解到的话题是句子 IS 的一部分。

进一步区分涉及“对比话题”（contrastive topic）这一术语。对比最常针对焦点提及，该概念将在第 2.2.1 节进一步讨论。这里指出，话题表达可以包含既是新的又是旧的信息。例如，在简短语篇 What about cars? Which ones do you like? – Fast cars I like 中，cars 是话题性的，但 fast 是新信息。对比话题被视为暗示说话者心中有一组活跃的备选项。它们可以与 d-连接（d-linking, Pesetsky 2007）概念联系起来。按照 Büring (2003)，d-连接元素被定义为与当前讨论的问题（QUD）相关。这再次把语篇话题带入句子话题的讨论。

上面提到的话题类型通常表达为 NP，但有一种话题最常实现为 PP。它出现在所谓的“全焦点”句子中，如 In California, there are often forest fires。这里，句首元素限制了句子其余部分的适用范围。这类元素被 Erteschik-Shir (2007) 称为“场景话题”（stage topics），但更早也有讨论，如 Gundel (1974)。Erteschik-Shir 声称，在没有显式话题的全焦点句子中存在一个隐性场景话题。一些研究者似乎认为场景话题只出现在没有其他话题的句子中，但对另一些人来说，场景话题可以与关于性话题共现。Bentley & Cruschina (2018) 讨论了罗曼语中全焦点构式的具体词汇—语义限制。LFG 研究者尚未研究场景话题，但 Szűcs (2017) 讨论了英语副词，它们部分地可以归入此类。

#subsubsec[可达性层级]

除了 Reinhart 提出的关于性测试之外，IS 中的一些提议还诉诸诸如显著性（salience）或话题适宜性（topic-worthiness）之类的概念，以区分在新话语产生或听到的时刻被假定处于语篇参与者意识中的实体。追随提出这一思想的 Chafe (1987)，人们提出了各种层级或至少分类（如见 Givón 1983, Ariel 1988, Lambrecht 1994, Erteschik-Shir 2007）。在 LFG 中，被提及的是 Prince (1981) 的语篇旧/新、听者旧/新、唤起（evoked）和可推断（inferrable）等概念（另见 Ward & Birner 2001）以及 Gundel 的已知性层级（如 Gundel et al. 1993）。

Prince 的类别是关于实体的。如果实体已在语篇中被提及，它们就是语篇旧的；如果没有，就是语篇新的（或可推断的）。指称也可能相对于（说话者关于）听者信念的信念而是旧的/新的。在 LFG 的特征分解方法中，追随 Choi (1996)，+new 特征对应于 Prince 的语篇新概念。Lambrecht (1994) 提出了 Prince 的概念与话题之间的联系（他的话题可达性量表），但指出诸如生命度之类的固有语义因素也可能起作用。

Gundel et al. (1993) 的已知性层级提出六个有序的认知状态：焦点中（in focus）> 已激活（activated）> 熟悉（familiar）> 唯一可识别（uniquely identifiable）> 有指（referential）> 类型可识别（type identifiable）。这些状态决定指称表达的形式，并被假定对应于指称在语篇参与者记忆中的状态。例如，对英语而言：

#glist(
  [*类型可识别*（type identifiable）：任何名词性表达的恰当使用所必需；],
  [*有指*（referential）：说话者指称特定对象，听者需要知道所指；定指表达的恰当使用所必需；],
  [*唯一可识别*（uniquely identifiable）：定冠词 the 的恰当使用所必需；],
  [*熟悉*（familiar）：人称代词和定指指示代词的恰当使用所必需；],
  [*已激活*（activated）：所有代词形式所必需，且足以使用指示词 that 和重读人称代词；],
  [*焦点中*（in focus）：零代词和非重读代词的恰当使用所必需。]
)

尤其是量表上最后两项被用来论证并非被平等对待的元素之间的状态差异：认知可达性与实体在记忆中的突出程度有关。这本身并不决定它会成为话题还是焦点。可及元素都是话题适宜的，但根据它们在量表上的位置，它们将需要不同的语言表达。

#subsubsec[其他层级]

语篇元素的话题适宜性也被声称受指称层级（Silverstein 1976, Dixon 1994）中起作用的各种显著性特征影响，如人称、定指性和生命度。该层级在语法功能对齐研究中发挥了更重要的作用，但正如 Simpson (2012)（追随 Bickel 2012）所指出的，一端为代词、另一端为完整 NP 的层级必然与 IS 有关。

在近期文献中，人们普遍接受话题适宜性或可达性不足以保证话题地位，而关于性才是关键因素。然而，如何检测关于性并不清楚。决定构造一个关于特定句子话题的句子/话语，似乎是说话者/作者作出的决定，受前文语篇约束，但并非由它唯一决定。在某些语言中，这种选择必须始终清楚标示；而在另一些语言中则不然，特定标记可能缺失或可选。

#subsec[焦点及相关概念]

焦点是句子中信息上新的内容（或其中一部分），即在说出句子的时刻不被假定为听者与说话者之间共同背景的内容。一个常见提议是，可以通过考虑句子能回答什么问题来找到焦点。焦点就是替换问题中 wh-词项成分#super[5]#box[#footnote(numbering: it => [])[5 这一测试在一种语言对疑问句回答有特殊标记、从而将其与其他可争论的焦点区分开时会遇到问题。该测试另一个更一般的问题是，对 wh-问题的完整回答往往不自然。大部分话题性信息会是沉默的。然而，在用语序约束来探测时，这些版本相当缺乏信息量。]]。一组典型的问题—回答对如下：

#ex(1)[
  问：What did Mary do? \
  答：She \[washed the car\]. \
  #text(size: 8.8pt, fill: luma(70))[译：玛丽做了什么？——她洗了车。]
]

#ex(2)[
  问：What did Mary wash? \
  答：She washed \[the car\]. \
  #text(size: 8.8pt, fill: luma(70))[译：玛丽洗了什么？——她洗了那辆车。]
]

#ex(3)[
  问：Who washed the car? \
  答：\[Mary\] washed the car. \
  #text(size: 8.8pt, fill: luma(70))[译：谁洗了车？——玛丽洗了车。]
]

#ex(4)[
  问：What happened to the car? \
  答：\[Mary washed\] it. \
  #text(size: 8.8pt, fill: luma(70))[译：车怎么了？——玛丽洗了它。]
]

#ex(5)[
  问：What happened? \
  答：\[Mary washed the car\]. \
  #text(size: 8.8pt, fill: luma(70))[译：发生了什么？——玛丽洗了车。]
]

#ex(6)[
  问：What did Mary do with the car? \
  答：She \[washed\] it. \
  #text(size: 8.8pt, fill: luma(70))[译：玛丽对车做了什么？——她洗了它。]
]

每个回答的焦点是方括号内的材料。Lambrecht (1994) 区分了三种焦点结构概念：谓词焦点（(1)，大概还有 (4) 和 (6)）、论元焦点（(2) 和 (3)）以及句子焦点（(5)）。

问答方法倾向于把 IS 的焦点概念与语义学中使用的备选项集合联系起来，因为 wh-问题的意义可被视为可能回答的集合（Hamblin 1973），或者可以设想 Rooth (1992) 关于焦点和焦点助词的看法的备选项集合。诉诸这些语义概念的问题在于，人们可能陷入这些备选项必须有多明确的问题。显然，在某种意义上，每个断言都是在当时语篇中本可作出的所有其他可能断言的背景下作出的，但这并不意味着人们可以列出/定义一组备选项（见下文）。

人们常说，不同类型的焦点由备选项集合被明确化的程度来区分。在迄今讨论的例子中，句法平平无奇，重音模式与正常叙述文本中相同。这些例子中的焦点被称为信息焦点、补足焦点或识别焦点。它们通常以被认为是“中性”或“默认”的句法表达。在某些语言中，特定构式允许说话者标示她心中是否有特定的备选项集合，甚至是否想传达只有一种选项是可能的。这导致上述焦点与对比焦点和/或穷尽焦点之间的区分。此外，排他焦点可与穷尽焦点区分：排他焦点排除某些备选项，而穷尽焦点排除所有备选项。一些研究者提出了焦点的进一步细分。Dik et al. (2008) 区分补足焦点（非对比性的）与其他所有对比形式：平行、选择以及三种纠正焦点：扩展、限制和替换。这些子类型大多可视为规定备选项集合与焦点之间的关系#super[6]#box[#footnote(numbering: it => [])[6 并非所有研究者都清楚区分焦点域和焦点重音承载者。例如，在英语例子 (1)–(6) 中，焦点通常用音高重音标示。至少自 Jackendoff (1972) 以来已有讨论，核心重音规则把重音指派给焦点的最终成分，而焦点本身可以向上投射到任何更高成分，因此 (1)、(2) 和 (5) 的回答得到相同的重音指派但焦点不同。即便认识到焦点投射之类的现象，研究者也往往把注意力集中在焦点标记上，而对什么构成焦点域常常不甚清楚。对某些人来说，实际上是标记才配得上焦点这一术语。在本综述中，我假定概念范畴可以与它的实现区分开来。]]。

在连续文本中，问题是什么并不总是清楚。考虑例 (7)（改编自 Vallduví & Engdahl 1996）。

#ex(7)[
  #grid(columns: (1.2em, 1fr), column-gutter: 0.4em, row-gutter: 0.3em,
    [a.], [Mary bought a book yesterday morning.],
    [b.], [She read it in the afternoon.]
  )
  #text(size: 8.8pt, fill: luma(70))[译：a. 玛丽昨天早上买了一本书。b. 她下午读了它。]
]

句子 (7b) 既可视为对问题 What did she do then? 的回答，也可视为对问题 What did she do with the book? 的回答。在第一种情况下，VP（的指称）是焦点性的。在第二种情况下，she 和 it 都是话题，其余材料是焦点性的。书面材料，尤其是被缩减到最多两个句子的窗口时，容易产生语用歧义。通过把文本转化为一组问题与回答，就强加了一种解释，从而减少歧义。考察更大的文本片段也可能有助于弄清在特定语境中正确的问题是什么，但那会走向语篇分析，区别于信息结构。

#subsubsec[对比]

尽管焦点有许多细分，主要分界线似乎是非对比焦点与对比焦点之间。然而，一旦划出这条线，人们就会意识到对比不仅与焦点有关，也与话题有关。例如，考虑如下对话：

#ex(8)[
  #grid(columns: (1.2em, 1fr), column-gutter: 0.4em, row-gutter: 0.3em,
    [•], [Q: Which foreign languages do your children speak?],
    [•], [A: Anna speaks English and Maria speaks German.]
  )
  #text(size: 8.8pt, fill: luma(70))[译：问：你的孩子说哪些外语？——答：安娜说英语，玛丽亚说德语。]
]

在英语等语言中，Anna 和 Maria 以及 English 和 German 上都会有对比重音。一些研究者把这视为采用对比作为独立概念的理由，并提议区分 ±对比的话题与焦点。

这里，另一个令人困惑的因素是，对比可以用来指抽象范畴，也可以指语言信号，例如特定的重音模式。因此，对比焦点可以意味着焦点具有某种特殊重音或音高模式（Vallduví & Vilkuna 1998 称之为 Kontrast），也可以意味着焦点元素通过作为其他可填入句中同一位置元素的备选项而与这些元素形成对比。当被视为后者时，该概念与焦点概念一样令人困惑，事实上很难看出两者之间的区别。

Repp (2016) 讨论了各种对比概念。她区分：

#ex(9)[
  #grid(columns: (1.4em, 1fr), column-gutter: 0.4em, row-gutter: 0.3em,
    [a.], [受限的、语境上清楚可识别的备选项集合：在 John, Pete and Josie all offered help. I asked John. 这样的例子中，John 会被标为对比（É. Kiss 1998）。],
    [b.], [备选项必须在句子中。],
    [c.], [替换备选项必须产生假陈述（Neeleman & Vermeulen 2013）。],
    [d.], [备选项总是形成对比，仅仅因为彼此不同（备选语义学）（Vallduví & Vilkuna 1998，亦见 Krifka 2008）。],
    [e.], [对话者的信念系统：出乎意料、值得注意（Frey 2006）。]
  )
]

这些大体上是焦点讨论中提出的备选项集合概念。在极端处，我们发现诸如出乎意料、值得注意之类的概念，它们似乎依赖于说话者的心态而无法独立检测。此外，如上所见，对比不限于焦点：它也可以出现在话题上。一些研究者干脆接受对比为正确概念，例如 Kruijff-Korbayová & Steedman (2003)。在该观点下，话题内部的对比表明话题的一部分实际上是焦点性的（Krifka 2008, Erteschik-Shir 2007）。然而其他人把对比视为一种附加区分，LFG 中的许多工作采取这一路径。例如 Neeleman & Vermeulen (2013) 明确论证了这一观点，他们区分对比话题与非对比话题以及对比焦点与非对比焦点。他们用荷兰语的语序数据说明其方法，但声称在其他语言中可以通过韵律标记检测。如上所述，他们的对比概念依赖于一条概括：在对比语境中，替换备选项会导致假陈述。

#subsubsec[关系新信息性]

对于把对比视为可同时属于话题和焦点的特征的研究者来说，问题仍然是：区分焦点与话题的特征是什么？Choi (1996) 等人提出，焦点必须是 Prince (1981) 意义上的语篇新信息。然而这一观点受到例如 Lambrecht (1994) 和 Gundel (1974) 的反驳，他们提请注意 (10) 这样的例子（改编自 Lambrecht 1994）：

#ex(10)[
  #grid(columns: (1.2em, 1fr), column-gutter: 0.4em, row-gutter: 0.3em,
    [a.], [Last night Anne and Paul were bored.],
    [b.], [They hesitated between going to the neighborhood restaurant or going to the new movie at the Rex.],
    [c.], [Finally they went to the movie.]
  )
  #text(size: 8.8pt, fill: luma(70))[译：a. 昨晚安妮和保罗很无聊。b. 他们在去社区餐厅还是去雷克斯的新电影之间犹豫。c. 最后他们去了电影院。]
]

(10a) 中 last night（的指称）可视为场景话题，该句其余材料是焦点性的。在 (10b) 和 (10c) 中，关于性话题是 they（=Anne and Paul）的指称。(10b) 和 (10c)（以及 (10a)）在这些指称与句子其余部分之间建立了新关系。在 (10c) 中，the movie 甚至 going to the movie 与 they 一样都是旧信息。新的是元素之间的关系。NP 的指称在句子说出之前已经成为说话者与听者共同背景的一部分。它们在 Prince 的意义上不是语篇新的，在 Gundel 的术语中也不是指称新的。相反，它们在 Gundel 的术语中是关系新的。一旦确定话题是 they（的指称），在餐厅和电影之间的选择就是相关的关系新信息。因此，the movie（的指称）是被断言新关系的元素，标为 +new。它是相对于所有其他可能选择而被选中的备选项#super[7]#box[#footnote(numbering: it => [])[7 一些作者，最明确的是 Lambrecht (1994)，把关系本身视为新的，因而视为焦点。还有一些作者，如 Erteschik-Shir (2007)，把焦点视为可包含话题性材料的复杂结构。]]。

注意，在这种新信息观下，they（的指称）是话题这一点并不立即清楚：they（的指称）与句子其余部分（的指称）之间的关系也是新的。要确定焦点，必须已经知道话题是什么以及我们在为何者添加信息。这里我们假定 (10a) 引出问题 What were they going to do about being bored?，而 (10b) 引出 Where did they go?

一个句子可以在若干不同实体之间建立新关系。在 (11b) 中，给予关系涉及三个参与者。

#ex(11)[
  #grid(columns: (1.2em, 1fr), column-gutter: 0.4em, row-gutter: 0.3em,
    [a.], [Mary was wondering what she would give little Hansi: the candy bar or the chocolate chip cookie.],
    [b.], [She gave him the chocolate chip cookie.]
  )
  #text(size: 8.8pt, fill: luma(70))[译：a. 玛丽在想该给小汉西什么：棒棒糖还是巧克力曲奇。b. 她给了他巧克力曲奇。]
]

假定 Mary 是话题，(11b) 可以分析为对 What did Mary do? 的回答，此时整个 VP 的指称是焦点；也可以分析为对 What did she give to him?#super[8]#box[#footnote(numbering: it => [])[8 还有其他可能性，我们在此忽略。我们的要点不是对这段文本作穷尽分析。]] 的回答，此时 the chocolate chip cookie 的指称是焦点。第二个问题预设说话者和听者都已假定 Mary 给了 Hansi 某样东西，因此关系新信息是那是巧克力曲奇。在该分析下 him 的地位是什么？这里似乎有用的是记住引言中提到的术语歧义：焦点被看作述题的同义词，还是与背景相对立？当假定与背景相对立时，把 him 视为背景的一部分、并可能是背景的一个特殊部分——次要话题，是合理的。

述题也可以由不止焦点构成。考虑 (12) 中的问答对：

#ex(12)[
  #grid(columns: (1.2em, 1fr), column-gutter: 0.4em, row-gutter: 0.3em,
    [a.], [Q: Where was Mary?],
    [b.], [A: She was cooking potatoes in the kitchen.]
  )
  #text(size: 8.8pt, fill: luma(70))[译：问：玛丽在哪里？——答：她在厨房里煮土豆。]
]

这里 in the kitchen 是问题 (12a) 的答案，大概是焦点，但 cooking potatoes 也是新信息。它大概是述题的一部分，可视为补充信息或补足信息#super[9]#box[#footnote(numbering: it => [])[9 文献中被分析为焦点标记的东西非常异质。这导致一些研究者，最突出的是 Matić & Wedgwood (2013)，质疑文献中描述为标记焦点的语言过程是否确实具有统一功能这一假定。Hedberg (2006) 已经论证，关于英语中音高重音与 IS 关系的若干提议互不相容，关于日语 wa 或韩语 nun 的提议也是如此。Matić & Wedgwood (2013) 更进一步，试图表明许多援引各种语言中焦点标记的提议实际上分离出的标记其功能相当不同，它们对焦点的影响只是这些功能的副产品。]]。

#sec[LFG 的路径]

对 LFG 而言，与 IS 相关的主要问题有两个：(1) 需要作出哪些相关区分，它们如何编码？(2) IS 如何与 LFG 架构互动？我们依次讨论。

#subsec[特征分解]

上一节我们看到，话题和焦点概念虽然被普遍接受，但被认为不足以编码所有相关 IS 区分。就话题而言，似乎需要进一步区分对话语参与者可及的实体在显著性水平和/或话题适宜性上的不同层次。就焦点而言，似乎需要区分显式对比与非显式对比元素。此外，人们注意到某些话题性信息假定存在必须从中作出选择的子集。这导致许多研究者（包括许多 LFG 研究者）使用特征（最常见的是二元特征）来描述语言实体的 IS 行为并定义话题、焦点等概念。目前不存在此类特征的封闭集合。如果术语恒定且明确，这类描写性研究将为更理论性的考察提供良好基础。不幸的是情况并非如此。相同标签被用于不同概念，且常常没有给出清楚定义让读者弄清一个歧义术语意指的是哪个意义。不过，存在一些一般倾向：许多研究者追随 Choi (1996) 和 Butt & King (1996)，用两个二元特征分解话题和焦点概念。

根据前面的讨论，人们可能期望对比概念会在这些二分中得到体现。然而，在 Choi (1996) 和 Butt & King (1996) 的提议中并非如此。

Choi 提出特征 ±new 和 ±prom（表示“显著性”prominence），如表 1 所示。她的 new 概念是 Prince (1981) 的语篇新。上面我们看到，该概念基于语篇中提及的内容，因此对某些焦点分析成问题。Choi 的 prom 概念把对比焦点与补足焦点的区分以及 Vallduví 意义上 tail 与 link 的区分合并在一起。她没有明确讨论这种合并概念在直觉上对应什么。

#tableblock(1, [Choi 的特征], table(
  columns: (1.4fr, 0.9fr, 1.1fr, 0.7fr, 1.4fr),
  align: (left + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
  inset: (x: 5pt, y: 4pt),
  stroke: none,
  table.hline(stroke: 1.2pt + luma(30)),
  th[语篇功能], th[话题], th[对比焦点], th[尾], th[补足/呈现焦点],
  table.hline(stroke: 0.6pt + luma(90)),
  tc[prom], tc[+], tc[+], tc[−], tc[−],
  tc[new], tc[−], tc[+], tc[−], tc[+],
  table.hline(stroke: 1.2pt + luma(30)),
))

Butt & King (1996) 改编了 Choi 的提议，作出表 2 中的区分。Butt & King (1996) 没有用 prom 特征来区分对比焦点与非对比焦点，因为他们在文中只讨论他们所认为的非对比焦点情况。当然，这留下了需要作出哪些区分以解释被讨论为对比焦点与非对比焦点的情况这一问题。

#tableblock(2, [Butt 与 King 的特征], table(
  columns: (1.4fr, 0.9fr, 0.9fr, 1.1fr, 1.3fr),
  align: (left + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
  inset: (x: 5pt, y: 4pt),
  stroke: none,
  table.hline(stroke: 1.2pt + luma(30)),
  th[语篇功能], th[话题], th[焦点], th[背景], th[补足信息],
  table.hline(stroke: 0.6pt + luma(90)),
  tc[prom], tc[+], tc[+], tc[−], tc[−],
  tc[new], tc[−], tc[+], tc[−], tc[+],
  table.hline(stroke: 1.2pt + luma(30)),
))

两个特征系统之间的另一个差异似乎在于 IS 应是对句子中一切内容的完整表征，还是只表征某些重要部分。Choi 的特征版本暗示只表征句子的某些部分，而 Butt & King (1996) 的标注假定对句子的完整表征。后一观点也在更形式化的处理中得到支持（见第 3.2 节）。

该方案的另一个版本见于 Gazdik & Komlósy (2011)，他们用 Pesetsky (2007) 的 d-link 区分代替 ±new 特征，如表 3 所示。他们把延续话题视为背景，并讨论匈牙利语中 hocus 与 focus 的差异以及疑问词的地位。这一较新的提议考虑了上文综述文献中讨论的最重要区分。显著性概念似乎对应于对比概念，而 d-连接是区分更显著与较不显著元素的一种方式。然而该提议只针对匈牙利语作了详细展开。

#tableblock(3, [Gazdik 与 Komlósy 的特征], table(
  columns: (1.1fr, 1.5fr, 1.5fr, 0.9fr, 1.0fr),
  align: (left + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
  inset: (x: 5pt, y: 4pt),
  stroke: none,
  table.hline(stroke: 1.2pt + luma(30)),
  th[语篇功能], th[焦点、疑问词、\ hocus], th[对比话题、\ 疑问词], th[补足], th[背景],
  table.hline(stroke: 0.6pt + luma(90)),
  tc[prom], tc[+], tc[+], tc[−], tc[−],
  tc[d-linked], tc[−], tc[+], tc[−], tc[+],
  table.hline(stroke: 1.2pt + luma(30)),
))

Choi (1996) 与 Butt & King (1996) 之间解释的转换，以及 Gazdik & Komlósy (2011) 中解释的进一步转换表明，这些特征定义得不够清楚，无法无歧义地应用。或许正是这种模糊性使得其他若干 LFG 研究（如 Marfo & Bodomo 2005, Dalrymple & Nikolaeva 2011, Mycock 2013, Mycock & Lowe 2013, Otoguro & Snijders 2016）采用 Choi (1996)/Butt & King (1996) 的方法。

这些双特征方法所暗示的是，在抽象层面上，只需作出四种区分就能解释自然语言编码的 IS 区分，即便这些区分在所有语言中并不完全相同。这不一定是错的，但尚未有人详细论证。

就话题而言，我们常发现一种进一步的区分，尽管有些作者提出了更多细分。Bresnan & Mchombo (1987) 区分对比（新）话题与非对比话题。虽然他们主要提到 Lambrecht 的早期工作，他们的区分似乎基本上就是 Vallduví 的 link 与 tail 区分。Dalrymple & Nikolaeva (2011) 也援引 link 与 tail 的区分，认为它密切对应于他们主要话题与次要话题的区分。基于 Nikolaeva (2000) 更详细处理的分析与数据，Dalrymple & Nikolaeva (2005) 明确论证奥斯佳克语中主要话题与次要话题的区分：根据“那 X 呢？”测试，在该语言中主要话题必须是主语，但一致宾语是次要话题。它们是对 What did X (= primary topic) do to Y (= secondary topic)? 这类问题的典型回答。Dalrymple & Nikolaeva (2011) 在讨论差比宾语标记的背景下对若干其他语言进一步发展了这一分析。

Abubakari (2018) 的熟悉话题与对比话题（在 Kusaal 语中）似乎意在捕捉转换话题与延续话题的区分，但他似乎假定话题可以有不止两种。Mchombo et al. (2005) 使用特征 ±contrastive 在转换话题类别内部作区分；转换话题本身则与延续话题区分。Kifle (2011) 提出提格里尼亚语某些句子中有三种话题。Szűcs (2014) 认为对比话题与非对比话题（= −new 元素）的区分对英语的左位移位和“话题化”至关重要：话题位置可以由对比元素占据，无论它是话题还是焦点，而左位移位要求非对比的新元素。他的区分似乎与 Mchombo et al. (2005) 所作的区分相似，但相似与差异未被讨论。

早期关于焦点的工作常区分对比焦点与呈现焦点（如 King 1995）。Abubakari (2018) 区分对比焦点与非对比焦点。Dahlstrom (2003) 援引 Lambrecht (1994) 对焦点的三分：谓词焦点、论元焦点和句子焦点。Gazdik & Komlósy (2011) 也区分匈牙利语中的 hocus 与 focus。

当四种区分被认为不够时，人们诉诸各种层级来引入进一步区分。已知性层级被用来在话题性和/或焦点性元素之间作区分：如见 O’Connor (2006) 和 Andréasson (2008, 2009, 2013)，他们援引 ±actv（已激活）概念。Andréasson 和 O’Connor 的分析基于 Gundel 层级，但类似思想也见于 Lambrecht (1994)。

Morimoto (2000) 在对主宾倒置的分析中援引生命度层级；追随 Bresnan (2001)，她把主语视为语法化的语篇功能，并表明生命度在班图语主语功能的确定中起作用。其他被提出的层级有 Silverstein 层级（如 Simpson 2012 及类似的话题适宜性层级：Dalrymple & Nikolaeva 2011），或如 Mayer (2006) 那样援引生命度、定指性和特指性。Mycock (2013) 为疑问句增加了一个可与其他所有特征共现的特征。O’Connor (2006) 增加特征 ±open 以捕捉带变量与不带变量的表征。据我所知，LFG 中最广泛的特征分类法由 Cook & Payne (2006) 提出（见第 4 节）。

总体而言，LFG 分析将从更多的交叉引用以及对各种提议之间相似与差异的更多讨论中受益。一个例外是 Dalrymple & Nikolaeva (2011)，他们采用 Butt & King (1996) 的双特征方案并讨论其主要话题与次要话题概念有何不同。对比特征 contrastive 被各种作者随意使用，但常常没有进一步定义。鉴于它如此成问题，它将受益于系统性的澄清。

总体而言，关于如何独立于句法、韵律或形态特征来识别话题或焦点的问题，关注不多。因此，人们并不总是清楚，被认为是 IS 单位标记的东西是否可能标记的是另一种区分。

#subsec[IS 在 LFG 中的表征]

#subsubsec[从 f-结构功能到独立的 IS 表征]

LFG 中最早提及 IS 概念可见于 Kaplan & Bresnan (1982) 和 Zaenen (1985) 对话题/焦点功能的讨论。这些功能沿袭自当时主流语法框架中对长距离依存的短语结构处理。关于这些语篇功能做什么的讨论仅限于观察到它们是“叠加”功能，需要扩展连贯性原则：话题或焦点不仅是话题或焦点，还具有诸如主语或宾语之类的论元功能。话题和焦点概念的实际内容未被讨论。语篇功能像其他功能一样在 f-结构中处理。九十年代初，若干斯坦福学位论文（如 Alsagoff 1992, Joshi 1993, Kroeger 1991）从句法角度研究亚洲语言中主语与话题的关系。

在最早把 IS 本身作为讨论对象的研究中，也使用了语法化语篇功能方法，例如 Bresnan & Mchombo (1987) 和 King (1995)，后者详细考察了解释俄语语篇关系构型编码所需的短语结构配置。

King (1997) 讨论了把 IS 概念整合进 c-结构和 f-结构的方法的缺点。她详细说明 f-结构单位与 IS 单位之间可能的不匹配，并提议把 IS 处理为独立投射。这是此后大多数研究者的做法。我们将把这个独立模块称为 i-结构。

如上所述，多数研究者从话题和焦点的双特征分析出发，多数情况下补上背景和补足角色。给出的表征一般是属性—值矩阵（avm），以角色作为属性。值的性质取决于 i-结构与其它投射的关系如何阐明。

#subsubsec[IS 如何与语法的其他组件关联？]

由于 IS 可以以多种方式标示，必须为从不同组件流向独立 i-结构的信息流建模。LFG 具有模块化结构，允许研究者在保持框架其他方面不变的同时试验各种方法。通常采用两种模型之一。一种由 Butt & King (1996) 和 King (1997) 的早期论文提出，并在 Butt & King (1997) 中进一步讨论；另一种较晚的不同模型由 Dalrymple & Nikolaeva (2011) 及 Glue 语义学中的进一步工作提出。

在 Butt & King (1996, 1997) 中，c-结构输入 i-结构。i-结构和 f-结构输入语义结构，且 i-结构与 f-结构相关，因为 f-结构中出现的每个 pred 都必须链接到某个语篇功能。Butt & King 的模型被 Sulger (2009)、Dione (2012) 和 Andréasson (2007) 采用，但尚未详细展开。

Dalrymple & Nikolaeva (2011) 发展了一种 von Stechow (1982) 和 Krifka (2006) 式的结构化意义方法。在他们看来，语义结构编码意义构造子如何相互关联。i-结构添加进一步结构，规定语用关系。句中的每个意义构造子都必须在 i-结构中有角色。这个角色是什么可以通过位置确定，通过 c-结构标注确定，或通过形态、韵律确定。输入关系是 c-结构到 f-结构到 s-结构到 i-结构。Dalrymple & Nikolaeva 的模型在 Dalrymple et al. (2019) 中有详细展开。关于韵律信息如何融入的讨论，见 Dalrymple & Mycock (2011)、Mycock & Lowe (2013)、Mycock (2013) 和 Bögel 2023 [本卷]。除了这两种提议之外，还有一些个别研究者的提议提请注意特定问题；例如 O’Connor (2006) 强调 i-结构（他的 d-结构）与韵律关系的重要性。对他而言，部分目标是把 i-结构（他的语篇结构）的 avm 表征与韵律的树表征联系起来。Otoguro (2003) 讨论与形态的关系。Dahlstrom (2003) 提请注意允许构式信息区分各种焦点类型（尤其是句子焦点）的必要性，并初步提出一种组织为命题集合的 i-结构。

若干研究者（如 O’Connor 2006, Choi 1996, Andréasson 2010）提出用最优论理论计算来确定什么话题或焦点，或什么以特定方式重新分析，但没有就这一 OT 部分如何与架构其余部分契合提出精确提议。

#sec[LFG 中的 IS 现象研究]

下面按时间顺序列出 LFG 在 IS 方面的贡献，并附简短评论，旨在告知读者该贡献中可找到哪些语言数据以及哪些问题最突出。

#strong[Bresnan & Mchombo (1987)] _Topic, pronoun, and agreement in Chicheŵa._ 这篇早期论文把 IS 概念处理为 f-结构的一部分。它主要讨论 Chicheŵa 语及一些其他班图语的语序以及主语和宾语概念。

#strong[King (1995)] _Configuring topic and focus in Russian._ 这是博士论文的修订版。讨论俄语、塞尔维亚—克罗地亚语和保加利亚语中的话题、对比焦点、呈现焦点和背景。IS 概念编码在 c-结构和 f-结构中，并讨论了其他可能的架构。

#strong[Choi (1996)] _Optimising structure in context: scrambling and information structure._ 这篇博士论文讨论德语和韩语中的乱序，并援引关于性话题以及对比焦点与呈现焦点概念。它通过引入特征分解 ±new 和 ±prom(inent) 以及使用最优论理论计算结果，影响了后来的研究。

#strong[Butt & King (1996)] _Structural topic and focus without movement._ 本文讨论乌尔都语和土耳其语的语序与语篇构型性，区分话题、焦点、背景和补足信息。它因以新方式使用特征 ±new、±prom 而具有影响。

#strong[King (1997)] _Focus domains and information-structure._ 本文基于俄语数据，明确讨论把 IS 表征在 c-结构和 f-结构中所产生的问题。它提出一个与 f-结构平行的 i-结构。

#strong[Sharma (1999)] _Nominal clitics and constructive morphology in Hindi._ 本文重点是通过由内向外不确定（inside-out uncertainty）表征印地语中的焦点附缀。

#strong[Broadwell (1999)] _The interaction of focus and constituent order in San Dionicio Zapotec._ 本文使用最优论理论来计算萨波特克语中焦点成分的正确语序。

#strong[Morimoto (2000)] _Discourse configurationality in Bantu morphosyntax_（另见 Morimoto 2009）。这篇学位论文考察基隆迪语和卢旺达语，讨论主宾倒置。追随 Bresnan (2001) 把主语分析为既是论元又是语篇功能，并使用 Choi (1996) 的特征，它论证班图语中有两种话题概念：外部话题和内部话题。这些区分编码在 f-结构中。

#strong[Butt & King (1997)] _Null elements in discourse structure._ 本文讨论印地语/乌尔都语的 pro-drop。它在 Butt & King (1996) 所作区分之外增加了转换话题与延续话题的区分。它使用一个主要由 c-结构投射的独立 i-结构。

#strong[Otoguro (2003)] _Focus clitics and discourse information spreading._ 本文研究日语中的焦点附缀，并论证一种架构：c-结构是 i-结构和 f-结构的输入，两者又都是形态的输入。它使用最优论理论来计算结果。

#strong[Dahlstrom (2003)] _Focus constructions in Meskwaki._ 本文从 Lambrecht (1994) 的三种焦点类型出发，讨论各种构式，并以 Meskwaki 语为例说明。追随 Lambrecht (1994)，它提出一种组织为命题集合的 i-结构。

#strong[Dalrymple & Nikolaeva (2005)] _Non-subject agreement and discourse roles._ 本文基于奥斯佳克语的一致事实论证次要话题概念。它假定一个独立的 i-结构。

#strong[Marfo & Bodomo (2005)] _Information structuring in Akan question word fronting and focus constructions._ 本文从阿坎语疑问词前置出发，研究焦点与背景的差异。它假定一个独立的 i-结构。

#strong[Mchombo et al. (2005)] _Partitioning discourse information: A case of Chicheŵa split constituents._ 本文论证 Chicheŵa 语的话题可以分裂为 −prom 部分和 +prom 部分。+prominent 部分可以位于句首或不在句首，并且可以是 ±contrastive。

#strong[Cook & Payne (2006)] _Information structure and scope in German._ 本文考察德语中语序与辖域的互动，并声称需要区分 ±topic、±new 和 ±contrastive。所讨论的事实与其他人所称的“焦点内话题”（topic-within-focus）有关。该分析使用独立的 i-结构、Glue 语义学和最优论理论。

#strong[Mayer (2006)] _Optional direct object clitic doubling in Limeño Spanish._ 本文讨论利马西班牙语中的附缀复制。它广泛讨论通常与差比宾语标记（dom）相关联的因素：生命度、定指性和特指性。它提出所讨论的某些宾语可能是次要话题。

#strong[O’Connor (2006)] _Information structure in lexical-functional grammar: The discourse-prosody correspondence._ 这篇学位论文讨论塞尔维亚—克罗地亚语的韵律和音高重音及其与 IS 概念的联系。它基于 Lambrecht (1994) 对预设与断言的区分以及主动与非主动指称的区分。在 O’Connor 的术语中，语篇结构对应于本文所称的 i-结构。O’Connor 把语篇结构表征为 avm，并讨论它应如何与表征为树的韵律结构联系起来。

#strong[Simpson (2007)] _Expressing pragmatic constraints on word order in Warlpiri._ 本文讨论瓦尔皮里语的语序，论证区分显著信息与非显著信息以及新信息与非新信息。助词标记从显著信息到较不显著信息的过渡。新信息位于动词之前。显著性和新信息性都被视为关系性概念。独立的 IS 旨在能够表征新信息性和显著性的层级。

#strong[Kifle (2007)] _Differential object marking and topicality in Tigrinya._ 另见 Kifle (2011)。讨论基于 Dalrymple & Nikolaeva (2005)，但声称提格里尼亚语需要进一步区分。在实现中，话题在 f-结构层面表征。

#strong[Andréasson (2007)] _The architecture of i-structure._ 本文论证一个区别于 ground、rheme 以及场景话题的“功能场景”（function scene）。数据来自斯堪的纳维亚语言，主要是瑞典语，其中场景位于 ground 与 rheme 之间。假定一个独立的 i-结构，但它与语法其余部分的关系并不清楚。

#strong[Andréasson (2008)] _Not all objects are born alike._

#strong[Andréasson (2009)] _Pronominal object shift — not just a matter of shifting or not._

#strong[Andréasson (2010)] _Object shift or object placement in general?_

#strong[Andréasson (2013)] _Object shift in Scandinavian languages: the impact of contrasted elements._ 这一系列论文研究影响斯堪的纳维亚语言（尤其是丹麦语和瑞典语）中宾语移位的不同因素。Andréasson (2008) 论证一种 Gundel et al. (1993) 式的可达性层级；Andréasson (2009) 论证当涉及小句先行语时事实性的重要性；Andréasson (2013) 探讨对比焦点的作用。它们假定一个独立的 i-结构，并讨论其与 c-结构的联系。

#strong[Sulger (2009)] _Irish clefting and information-structure._ 本文论证爱尔兰语分裂句中 ground 与焦点的区分。它假定一个由 c-结构投射的独立 i-结构。

#strong[Gazdik (2010)] _Multiple questions in French and in Hungarian: An LFG account._ 本文研究法语和匈牙利语的疑问句，使用独立 i-结构区分焦点、话题和背景。

#strong[Dalrymple & Nikolaeva (2011)] _Objects and information structure._ 这本专著从类型学和历史视角讨论若干语言（乌拉尔语系语言，包括奥斯佳克语、苔原涅涅茨语、沃古尔语；伊朗语族语言；印度—雅利安语族语言）中的（差比）宾语标记和一致。它主要讨论主要话题和次要话题，并把话题概念与话题适宜性概念区分开来，后者基于生命度、定指性和特指性等显著性特征。它使用 Lambrecht (1994) 的断言与预设概念。它提出独立的 i-结构，并提供由语义结构投射的话题和焦点的结构化意义表征。

#strong[Gazdik & Komlósy (2011)] _On the syntax-discourse interface in Hungarian._ 本文讨论匈牙利语动词前区的语序和韵律。它区分 hocus（突出一个本来寻常事件中不寻常特征的元素）与焦点，并援引 d-连接（Pesetsky 2007）概念，提出对 Butt & King (1996) 方案的修订。它使用独立的 i-结构。

#strong[Simpson (2012)] _Information structure, variation and the referential hierarchy._ 本文讨论瓦尔皮里语和阿伦特语的—致与语序，并指出 Silverstein 层级对解释数据的重要性。它不处理架构问题。

#strong[Dione (2012)] _An LFG approach to Wolof cleft constructions._ 本文主要讨论沃洛夫语的分裂句。它论证当 i-结构被句法化时可以成为 f-结构的一部分。

#strong[Mycock (2013)] _Discourse functions of question words._ 本文讨论英语和乌尔都语/印地语的疑问句。它追随 Butt & King (1996) 的提议，但为所有区分增加一个 Q 标记。它假定一个独立的 i-结构。

#strong[Mycock & Lowe (2013)] _The prosodic marking of discourse functions._ 本文讨论英语中宽焦点和窄焦点的韵律。IS 区分基于 Dalrymple & Nikolaeva (2011)。它处理 c-结构、i-结构和 p-结构之间的关系。

#strong[Butt (2014)] _Questions and information structure in Urdu/Hindi._ 本文发展 Butt & King (1996) 所作区分，提出更多细分以解释乌尔都语/印地语的疑问句。它假定一个独立的 i-结构，但不讨论各投射之间的关系。

#strong[Szűcs (2014)] _Information structure and the English left periphery._

#strong[Szűcs (2017)] _English left-peripheral constructions from an LFG perspective._ 这些论文基于 Prince (1981) 和 Ward & Birner (2001) 的洞见讨论英语左缘（left periphery）。它们论证区分 ±new 和 ±d-linked，后者进一步细分为 ±contrastive。IS 概念表征在 f-结构和 c-结构中。

#strong[Zymla et al. (2015)] _Modeling the common ground for discourse particles._ 本文在 pargram akr（抽象知识表征，Abstract Knowledge Representation）背景下讨论德语的语篇助词。

#strong[Otoguro & Snijders (2016)] _Focus clitics and discourse information spreading._ 本文讨论荷兰语、英语和日语中的量词浮动。基于 Butt & King (1996) 的区分，它论证量化 NP 是话题，浮动量词是焦点的一部分。

#strong[Belyaev (2017)] _Information structure conditions on agreement controller in Dargwa._ 本文论证 Falk (2006) 所定义的 pivot 概念对于解释达尔格瓦语一致的重要性。所使用的概念是句法编码的。

#strong[Abubakari (2018)] _Information structure and the Lexical-Functional framework._ 本文根据 Kusaal 语中焦点和话题的形态标记数据，论证把焦点细分为对比焦点和补足焦点。形态标记本身保留在 i-结构中。

#strong[Szűcs (2019)] _Left-dislocation in Hungarian._ 本文论证匈牙利语中话题左位移位与附缀话题化之间的区分。它主要讨论 f-结构和 c-结构。

#sec[致谢]

感谢三位匿名审稿人和 Tracy Holloway King 对早期版本提出的意见。不用说，任何遗留的错误或遗漏均由我负责。

#refhead()

#refitem[Abubakari, Hasiyatu. 2018. Information structure and the Lexical-Functional framework. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’18 conference, 4–24. Stanford: CSLI Publications.]

#refitem[Alsagoff, Lubna. 1992. Topic in Malay: The other subject. Stanford: Stanford University. (Doctoral dissertation).]

#refitem[Andréasson, Maia. 2007. The architecture of i-structure. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’07 conference, 26–43. Stanford: CSLI Publications. http://csli-publications.stanford.edu/LFG/12/papers/lfg07andreasson.pdf.]

#refitem[Andréasson, Maia. 2008. Not all objects are born alike. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’08 conference, 26–45. Stanford: CSLI Publications.]

#refitem[Andréasson, Maia. 2009. Pronominal object shift — Not just a matter of shifting or not. Working Papers in Scandinavian Syntax 84.]

#refitem[Andréasson, Maia. 2010. Object shift or object placement in general? In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’10 conference, 26–42. Stanford: CSLI Publications.]

#refitem[Andréasson, Maia. 2013. Object shift in Scandinavian languages: The impact of contrasted elements. Nordic Journal of Linguistics 36. DOI: 10.1017/s0332586513000231.]

#refitem[Ariel, Miriam. 1988. Referring and accessibility. Journal of Linguistics 24(1). DOI: 10.1017/s0022226700011567.]

#refitem[Belyaev, Oleg. 2017. Information structure conditions on the agreement controller in Dargwa. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’17 conference, 66–82. Stanford: CSLI Publications.]

#refitem[Bentley, Delia & Silvio Cruschina. 2018. The silent argument of broad focus: Typology and predictions. Glossa: A Journal of General Linguistics 3. 1–17. DOI: 10.5334/gjgl.677.]

#refitem[Bickel, Balthasar. 2012. On the scope of the referential hierarchy in the typology of grammatical relations. In Greville G. Corbett & Michael Noonan (eds.), Case and grammatical relations: Studies in honor of Bernard Comrie, 191–210. Amsterdam: John Benjamins.]

#refitem[Bögel, Tina. 2023. Prosody and its interfaces. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 779–821. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185970.]

#refitem[Booth, Hannah & Miriam Butt. 2023. LFG and historical linguistics. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 905–960. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185978.]

#refitem[Bresnan, Joan. 2001. Lexical-Functional Syntax. Oxford: Blackwell.]

#refitem[Bresnan, Joan & Sam A. Mchombo. 1987. Topic, pronoun, and agreement in Chicheŵa. Language 63(4). 741–782. DOI: 10.2307/415717.]

#refitem[Broadwell, George Aaron. 1999. The interaction of focus and constituent order in San Dionicio Zapotec. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’99 conference. Stanford: CSLI Publications.]

#refitem[Büring, Daniel. 2003. On d-trees, beans and b-accents. Linguistics and Philosophy 26(5). 511–545.]

#refitem[Butt, Miriam. 2014. Questions and information structure in Urdu/Hindi. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’14 conference, 158–178. Stanford: CSLI Publications. http://csli-publications.stanford.edu/LFG/19/papers/lfg14butt.pdf.]

#refitem[Butt, Miriam & Tracy Holloway King. 1996. Structural topic and focus without movement. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’96 conference. Stanford: CSLI Publications. http://csli-publications.stanford.edu/LFG/LFG1-1996/lfg96butt.pdf.]

#refitem[Butt, Miriam & Tracy Holloway King. 1997. Null elements in discourse structure. Unpublished manuscript intended for publication in the Proceedings of the NULLS Seminar. http://ling.uni-konstanz.de/pages/home/butt/main/papers/nulls97.pdf.]

#refitem[Chafe, Wallace L. 1976. Givenness, contrastiveness, definiteness, subjects, topics, and point of view. In Charles N. Li (ed.), Subject and topic, 27–55. New York: Academic Press.]

#refitem[Chafe, Wallace L. 1987. Cognitive constraints on information flow. In Russell S. Tomlin (ed.), Coherence and grounding in discourse, 21–51. Amsterdam: John Benjamins.]

#refitem[Choi, Hye-Won. 1996. Optimising structure in context: Scrambling and information structure. Stanford: Stanford University. (Doctoral dissertation).]

#refitem[Cook, Philippa & John R. Payne. 2006. Information structure and scope in German. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’06 conference, 124–144. Stanford: CSLI Publications.]

#refitem[Dahl, Östen. 1974. Topic-comment structure revisited. In Östen Dahl (ed.), Topic and comment, contextual boundedness and focus (Papers in Text Linguistics 6). Hamburg: Helmut Buske.]

#refitem[Dahlstrom, Amy. 2003. Focus constructions in Meskwaki. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’03 conference, 144–163. Stanford: CSLI Publications.]

#refitem[Dalrymple, Mary, Ronald M. Kaplan, John T. III Maxwell & Annie Zaenen (eds.). 1995. Formal issues in Lexical-Functional Grammar. Stanford: CSLI Publications.]

#refitem[Dalrymple, Mary, John J. Lowe & Louise Mycock. 2019. The Oxford reference guide to Lexical Functional Grammar. Oxford: Oxford University Press. DOI: 10.1093/oso/9780198733300.001.0001.]

#refitem[Dalrymple, Mary & Louise Mycock. 2011. The prosody-semantics interface. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’11 conference, 173–193. Stanford: CSLI Publications.]

#refitem[Dalrymple, Mary & Irina Nikolaeva. 2005. Nonsubject agreement and discourse roles. In Anna McNay (ed.), Oxford Working Papers in Linguistics, Philology, and Phonetics. Oxford: Centre for Linguistics & Philology, University of Oxford.]

#refitem[Dalrymple, Mary & Irina Nikolaeva. 2011. Objects and information structure (Cambridge Studies in Linguistics). Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511993473.]

#refitem[Dik, Simon et al. 2008. On the typology of focus phenomena. In Teun Hoekstra, Harry van der Hulst & Michael Moortgat (eds.), Perspectives on functional grammar. Dordrecht: Foris Publications.]

#refitem[Dione, Cheikh M. Bamba. 2012. An LFG approach to Wolof cleft constructions. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’12 conference, 157–176. Stanford: CSLI Publications.]

#refitem[Dixon, R. M. W. 1994. Ergativity. Cambridge/New York: Cambridge University Press. DOI: 10.1017/cbo9780511611896.]

#refitem[Dryer, Matthew S. 1995. Focus, pragmatic presupposition and activated propositions. Journal of Pragmatics 26. DOI: 10.1016/0378-2166(95)00059-3.]

#refitem[Endriss, Cornelia. 2009. Quantificational topics: A scopal treatment of exceptional wide scope phenomena. Dordrecht: Springer. DOI: 10.1007/978-90-481-2303-2.]

#refitem[Erteschik-Shir, Nomi. 2007. Information structure: The syntax-discourse interface. Oxford: Oxford University Press.]

#refitem[Falk, Yehuda N. 2006. Subjects and universal grammar: An explanatory theory. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511486265.]

#refitem[Firbas, Jan. 1975. On the thematic and the non-thematic section of the sentence. In Håkan Ringbom (ed.), Style and text: Studies presented to Nils Erik Enkvist. Stockholm: Språkförlaget Skriptor.]

#refitem[Frascarelli, Mara & Roland Hinterhölzl. 2007. Types of topics in German and Italian. In Kerstin Schwabe & Susanne Winkler (eds.), On information structure, meaning and form, 87–116. Amsterdam: John Benjamins. DOI: 10.1075/la.100.07fra.]

#refitem[Frey, Werner. 2006. Contrast and movement to the German prefield. In Valéria Molnár & Susanne Winkler (eds.), The architecture of focus. Berlin: Mouton de Gruyter.]

#refitem[Gazdik, Anna. 2010. Multiple questions in French and in Hungarian: An LFG account. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’10 conference, 249–269. Stanford: CSLI Publications.]

#refitem[Gazdik, Anna & András Komlósy. 2011. On the syntax-discourse interface in Hungarian. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’11 conference, 215–235. Stanford: CSLI Publications.]

#refitem[Gécseg, Zsuzsanna & Ferenc Kiefer. 2009. A new look at information structure in Hungarian. Natural Language & Linguistic Theory 27. 583–622. DOI: 10.1007/s11049-009-9071-7.]

#refitem[Givón, Talmy. 1983. Introduction. In Talmy Givón (ed.), Topic continuity in discourse. Amsterdam: John Benjamins.]

#refitem[Gundel, Jeanette. 1974. The role of topic and comment in linguistic theory. Austin: University of Texas at Austin. (Doctoral dissertation).]

#refitem[Gundel, Jeanette, Nancy Hedberg & Ron Zacharski. 1993. Cognitive status and the form of referring expressions in discourse. Language 69(2). DOI: 10.2307/416535.]

#refitem[Halliday, M. A. K. 1967. Notes on transitivity and theme in English. Journal of Linguistics 3.]

#refitem[Hamblin, Charles. 1973. Questions in Montague grammar. Foundations of Language 10. 41–53.]

#refitem[Hedberg, Nancy. 2006. Topic-focus controversies. In Valéria Molnár & Susanne Winkler (eds.), The architecture of focus. Berlin: Mouton de Gruyter.]

#refitem[Heim, Irene. 1982. The semantics of definite and indefinite noun phrases. Amherst: University of Massachusetts, Amherst. (Doctoral dissertation).]

#refitem[Jackendoff, Ray. 1972. Semantic interpretation in generative grammar. Cambridge, MA: The MIT Press.]

#refitem[Jacobs, Joachim. 1984. Functionale Satzperspektive and Illukutionssemantik. Linguistische Berichte 91. 25–58.]

#refitem[Joshi, Smita. 1993. Selection of grammatical and logical functions in Marathi. Stanford: Stanford University. (Doctoral dissertation).]

#refitem[Kamp, Hans. 1981. A theory of truth and semantic representation. In Jeroen Groenendijk, Theo M. V. Janssen & Martin Stokhof (eds.), Formal methods in the study of language. Mathematics Center, Amsterdam. DOI: 10.1002/9780470758335.ch8.]

#refitem[Kaplan, Ronald M. & Joan Bresnan. 1982. Lexical-Functional Grammar: A formal system for grammatical representation. In Joan Bresnan (ed.), The mental representation of grammatical relations, 173–281. Cambridge, MA: The MIT Press. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 29–130).]

#refitem[Kifle, Nazareth Amlesom. 2007. Differential object marking and topicality in Tigrinya. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’07 conference, 5–25. Stanford: CSLI Publications.]

#refitem[Kifle, Nazareth Amlesom. 2011. Tigrinya applicatives in Lexical-Functional Grammar. University of Bergen.]

#refitem[King, Tracy Holloway. 1995. Configuring topic and focus in Russian. Stanford: CSLI Publications.]

#refitem[King, Tracy Holloway. 1997. Focus domains and information structure. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’97 conference, 2–13. Stanford: CSLI Publications. http://csli-publications.stanford.edu/LFG/LFG2-1997/lfg97king.pdf.]

#refitem[King, Tracy Holloway & Annie Zaenen. 2004. F-structures, information structure, and discourse structure. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’04 conference. Stanford: CSLI Publications.]

#refitem[É. Kiss, Katalin. 1998. Identificational focus versus information focus. Language 74(2). DOI: 10.2307/417867.]

#refitem[Krifka, Manfred. 2006. Association with focus phrases. In Valéria Molnár & Susanne Winkler (eds.), The architecture of focus. Berlin: Mouton de Gruyter.]

#refitem[Krifka, Manfred. 2008. Basic notions of information structure. Acta Linguistica Hungarica 55(3–4). 243–276. DOI: 10.1556/aling.55.2008.3-4.2.]

#refitem[Kroeger, Paul R. 1991. Phrase structure and grammatical relations in Tagalog. Stanford: Stanford University. (Doctoral dissertation).]

#refitem[Kruijff-Korbayová, Ivana & Mark Steedman. 2003. Discourse and information structure. Journal of Logic, Language, and Information 12(3). 249–259.]

#refitem[Kuno, Susumu. 1987. Functional syntax: Anaphora, discourse, and empathy. Chicago: University of Chicago Press.]

#refitem[Lambrecht, Knud. 1994. Information structure and sentence form: Topic, focus, and the mental representation of discourse. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511620607.]

#refitem[Marfo, Charles O. & Adams Bodomo. 2005. Information structuring in Akan question-word fronting and focus constructions. Studies in African Linguistics 34. DOI: 10.32473/sal.v34i2.107330.]

#refitem[Matić, Dejan & Daniel Wedgwood. 2013. The meanings of focus: The significance of an interpretation-based category in cross-linguistic analysis. Journal of Linguistics 49. DOI: 10.1017/S0022226712000345.]

#refitem[Mayer, Elisabeth. 2006. Optional direct object clitic doubling in Limeño Spanish. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’06 conference, 310–327. Stanford: CSLI Publications.]

#refitem[Mchombo, Sam A., Yukiko Morimoto & Caroline Féry. 2005. Partitioning discourse information: A case of Chicheŵa split constituents. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’05 conference, 271–293. Stanford: CSLI Publications.]

#refitem[Morimoto, Yukiko. 2000. Discourse configurationality in Bantu morphosyntax. Stanford: Stanford University. (Doctoral dissertation).]

#refitem[Morimoto, Yukiko. 2009. From topic to subject marking: Implications for a typology of subject marking. In Helen de Hoop & Peter de Swart (eds.), Differential subject marking. Dordrecht: Springer. DOI: 10.1007/978-1-4020-6497-5_9.]

#refitem[Mycock, Louise. 2013. Discourse functions of question words. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’13 conference, 419–439. Stanford: CSLI Publications.]

#refitem[Mycock, Louise & John J. Lowe. 2013. The prosodic marking of discourse functions. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’13 conference, 440–460. Stanford: CSLI Publications.]

#refitem[Neeleman, Ad & Reiko Vermeulen. 2013. The syntactic expression of information structure. In Ad Neeleman & Reiko Vermeulen (eds.), Syntax of topic, focus and contrast. Berlin: De Gruyter.]

#refitem[Nikolaeva, Irina. 2000. Secondary topic as a relation in information structure. Linguistics 39(1). 1–49. DOI: 10.1515/ling.2001.006.]

#refitem[O’Connor, Robert. 2006. Information structure in Lexical-Functional Grammar: The discourse-prosody correspondence. Manchester: University of Manchester. (Doctoral dissertation).]

#refitem[Otoguro, Ryo. 2003. Focus clitics and discourse information spreading. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’03 conference, 367–386. Stanford: CSLI Publications.]

#refitem[Otoguro, Ryo & Liselotte Snijders. 2016. Syntactic, semantic and information structures of floating quantifiers. In Doug Arnold, Miriam Butt, Berthold Crysmann, Tracy Holloway King & Stefan Müller (eds.), Proceedings of the joint 2016 conference on Head-Driven Phrase Structure Grammar and Lexical Functional Grammar. Stanford: CSLI Publications.]

#refitem[Pesetsky, David. 2007. Wh-in-situ: Movement and unselective binding. In Eric J. Reuland & Alice G. B. ter Meulen (eds.), The representation of (in)definiteness. Cambridge, MA: The MIT Press.]

#refitem[Prince, Ellen. 1981. Toward a taxonomy of given/new information. In Peter Cole (ed.), Radical pragmatics, 223–255. Academic Press.]

#refitem[Reinhart, Tanya. 1981. Pragmatics and linguistics: An analysis of sentence topics. Philosophica 27(1). 53–94. DOI: 10.21825/philosophica.82606.]

#refitem[Repp, Sophie. 2016. Contrast: Dissecting an elusive information-structural notion and its role in grammar. In Caroline Féry & Shinichiro Ishihara (eds.), The Oxford handbook of information structure. Oxford: Oxford University Press.]

#refitem[Rooth, Mats. 1992. A theory of focus interpretation. Natural Language Semantics 1. 75–116. DOI: 10.1007/bf02342617.]

#refitem[Sharma, Devyani. 1999. Nominal clitics and constructive morphology in Hindi. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’99 conference. Stanford: CSLI Publications.]

#refitem[Silverstein, Michael. 1976. Hierarchy of features and ergativity. In R. M. W. Dixon (ed.), Grammatical categories in Australian languages. Australian Institute of Aboriginal Studies.]

#refitem[Simpson, Jane. 2007. Expressing pragmatic constraints on word order in Warlpiri. In Annie Zaenen, Jane Simpson, Tracy Holloway King, Jane Grimshaw, Joan Maling & Chris Manning (eds.), Architectures, rules, and preferences: Variations on themes by Joan W. Bresnan. Stanford: CSLI Publications.]

#refitem[Simpson, Jane. 2012. Information structure, variation and the referential hierarchy. In Frank Seifart, Geoffrey Haig, Nikolaus P. Himmelmann, Dagmar Jung, Anna Margetts & Paul Trilsbeek (eds.), Potentials of language documentation: Methods, analyses, and utilization, 83–89. Honolulu: University of Hawai‘i Press.]

#refitem[Stalnaker, Robert. 1970. Pragmatics. Synthese 22. DOI: 10.1007/978-94-010-2557-7_11.]

#refitem[Steedman, Mark. 2000. Information structure and the syntax-phonology interface. Linguistic Inquiry 31(4). 649–689. DOI: 10.1162/002438900554505.]

#refitem[Strawson, Peter. 1964. Identifying reference and truth values. Theoria 30. 96–118. DOI: 10.1111/j.1755-2567.1964.tb00404.x.]

#refitem[Sulger, Sebastian. 2009. Irish clefting and information-structure. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’09 conference, 562–582. Stanford: CSLI Publications.]

#refitem[Szűcs, Péter. 2014. Information structure and the English left periphery. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’14 conference, 525–565. Stanford: CSLI Publications.]

#refitem[Szűcs, Péter. 2017. English left-peripheral constructions from an LFG perspective. Linguistica Brunensia 65.]

#refitem[Szűcs, Péter. 2019. Left dislocation in Hungarian. In Miriam Butt, Tracy Holloway King & Ida Toivonen (eds.), Proceedings of the LFG ’19 conference, 293–313. Stanford: CSLI Publications.]

#refitem[Vallduví, Enric. 1992. The informational component. New York: Garland.]

#refitem[Vallduví, Enric & Elisabet Engdahl. 1996. The linguistic realization of information packaging. Linguistics 34. DOI: 10.1515/ling.1996.34.3.459.]

#refitem[Vallduví, Enric & Maria Vilkuna. 1998. On rheme and kontrast. In Peter Culicover & Louise McNally (eds.), The limits of syntax (Syntax and Semantics 29). Academic Press. DOI: 10.1163/9789004373167_005.]

#refitem[von Stechow, Arnim. 1982. Structured propositions. Tech. rep. 59. Sonderforschungsbereich 99. Konstanz: Universität Konstanz.]

#refitem[Ward, Gregory & Betty Birner. 2001. Discourse and information structure. In Deborah Tannen, Heidi E. Hamilton & Deborah Schiffrin (eds.), The handbook of discourse analysis. Oxford: Blackwell. DOI: 10.1002/9780470753460.ch7.]

#refitem[Zaenen, Annie. 1985. Extraction rules in Icelandic. New York: Garland.]

#refitem[Zymla, Mark-Matthias, Maike Müller & Miriam Butt. 2015. Modeling the common ground for discourse particles. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’15 conference, 420–440. Stanford: CSLI Publications.]
