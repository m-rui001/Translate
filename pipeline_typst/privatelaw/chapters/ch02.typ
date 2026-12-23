#import "../template.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

#ch-title[第 2 章　私法的救济结构：原告的诉讼资格、被告的责任与法院命令]
#chapinfo[蒂莫西·廖（Timothy Liau）#h(0.15em)#super[∗]]
#block(width: 100%, above: 0.2em, below: 1.2em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  #set text(size: 8.8pt, fill: rgb("#444444"))
  \* 本章充实了笔者牛津大学博士论文中的一节，并与即将出版的 _Standing in Private Law_（OUP 2023）互补。初稿曾于 2020 年 6 月在全球私法理论研讨会上报告，较成熟的版本于 2021 年 11 月在“私法理论的新方向”会议上报告。笔者感谢所有参与者的讨论。尤其感谢 Kit Barker、Nico Cornell、Martin Fischer、John Goldberg、Andrew Halpin、Paul MacMahon、Ben McFarlane、Charles Mitchell、Stephen Pitel、Irit Samet、Duncan Sheehan、Paul Stanley、Sandy Steel、Rob Stevens、Lionel Smith、Steve Smith、Bill Swadling、Ben Zipursky 以及匿名评审人提出的书面意见与有益讨论。若有疏漏，敬请见谅。文责由笔者自负。
]

#quote-block[
  #set text(font: ("Times New Roman", "Noto Serif SC"))
  格伦道尔：我能从深渊深处召唤精灵。\
  霍茨珀：是啊，我也能，谁都能；\
  可你召唤时，它们会来吗？\
  #align(right)[——《亨利四世》上篇，第三幕第一场]
]

== 1. 引言

诉讼资格（standing）在公法中是一个得到广泛承认的观念。然而，对于从事债法研究的私法学者而言，它仍然是一个相对被忽视的概念。#super[1] 诉讼资格似乎失踪了。甚至有一种流俗之见认为，私法没有也不需要关于诉讼资格的规则。#super[2] 例如，彼得·凯恩（Peter Cane）曾指出：“诉讼资格要求只适用于针对公法过错的诉讼。其理由并不完全清楚。”#super[3] 正如笔者在其他地方所论证的，#super[4] 部分原因在于，作为债法学者，我们对诉讼资格的看法被各种含混且可能具有误导性的标签所遮蔽。在广泛的情境中，我们可能称之为“诉讼资格”的东西被称作“起诉权”（right to sue）、#super[5]“执行权”（right to enforce）#super[6] 或“诉权”（right of action）。#super[7] 本文聚焦于最后一个标签：诉讼资格如何被埋葬在“诉权”之中。

要把诉讼资格从相对默默无闻中拯救出来，首先需要将它与可能使其隐而不见的邻近相关概念区分开来。本章的目标仅在于处理其中一个概念。其核心主张是：诉讼资格——原告的一种权力——需要与法院发布命令的权力更好地区分开来。两种权力都很重要，两者都不应被化约为另一方。这对于为更深入理解诉讼资格在私法救济结构中的地位与意义开辟必要的概念空间至关重要。

这样做意义重大。私法理论近期一系列重要发展有可能模糊这两种权力之间的界限。因此，本章部分具有澄清性质，部分具有警示性质，提醒人们防范这一潜在危险。

为给这些主张提供语境，首先考虑一个简单的侵权场景：

#quote-block[
  *出拳*：迪伦（D）一拳打在科里的（C）鼻子上，对其实施了殴击（battery）。
]

科里可能希望从迪伦那里获得赔偿。为此，科里可能需要法院的协助，通过损害赔偿裁定迫使迪伦付款，并在判决后借助法院的强制机制予以执行。正是这一点促使民事追偿理论家与矫正正义理论家分道扬镳。针对法经济学将“责任规则”单方面施加于被告的图景，#super[8] 矫正正义理论家的一个关键洞见在于强调，义务人与权利人之间的人际关联——其“双边”、#super[9]“关系性”#super[10] 或“两极”#super[11] 结构——是私法关系的核心特征。

在约翰·戈德堡（John Goldberg）与本杰明·齐普尔斯基（Benjamin Zipursky）跨越二十年的重要而广阔的著述中，#super[12] 他们强调，这只是故事的一部分，并错误地归类了他们眼中需要解释的基本现象。#super[13] 对他们而言，需要应对的毋宁是：在过错发生之后，如何产生一个“法律关系三角”#super[14]——C、D 与法院都作为参与者介入到导向损害赔偿裁定的救济过程之中。这种三方参与被假定为需要以三方关系来加以解释。因此，他们论证说，过错产生“私诉权”（private rights of action），#super[15] 应被视为“三角性的”#super[16] 或“三方性的”，#super[17] 即“促使国家改变当事人之间法律关系的权力”。#super[18]

在阐发其理论时，戈德堡与齐普尔斯基在不同场合强调，“诉权”在他们的解释中是一种霍菲尔德式权力。#super[19] 然而，这一步骤带来了概念上的挑战：一种三角性的“诉权”看起来令人不安地非霍菲尔德化。霍菲尔德的框架在基础层面是双边的；他曾著称地认为，只有对他人所负的义务才能成为“最恰当地称为”权利的东西，#super[20] 并将其称为“请求权”（claim-rights）。#super[21] 笔者认为，这一特征解释了为何霍菲尔德式分析近来在私法学术中复兴，尤其是在那些希望介入或运用“权利本位”私法解释的学者中间。#super[22] 霍菲尔德的双方框架能否容纳这种三角现象？本章提出，它能够容纳，但无需诉诸一种复合的、三角性的“诉权”。

为推进上述主张，第 2 节与第 3 节指出，人们通常用“责任”（liability）一词指称私法被告在过错之后的规范地位，这种做法存在歧义；并说明为何更清晰地区分两种不同的霍菲尔德式责任十分要紧。这样做将揭示：简单地说被告在过错之后落入一种“责任”——句号——是一种危险却可理解的省略。第 4 节与第 5 节随后提出一种为方便起见可称为两权模型（two-power model）的框架，澄清被告的“责任”、原告的诉讼资格与法院发布判决命令的权力之间的关系——三者在私法救济实现之前的进程中均被牵涉。本章将表明，该模型如何把握 C 的诉讼资格在私法中的若干显著特征，从而解释：（a）为何法院（或任何国家机关）不是游走式调查委员会；（b）权利人控制——私法诉讼的标志性特征；（c）和解实践；（d）为何我们的“责任”受时间限制；并使我们能够解释（e）胜诉与（f）败诉之间的区别。第 6 节探讨该模型对过错之角色的进一步意涵，提出被告的过错并不创设其对法院强制权力的责任，也不创设其被受害之人起诉的责任；并更试探性地提出，过错（以及其他创设权利的事件）所做的是为法院对被告行使强制权力提供良好或可证成的基础。第 7 节总结本章与戈德堡、齐普尔斯基颇具影响力的“私诉权”框架之间的差异。

在继续之前，先作一点说明。实际上，私法裁判涉及一张法律关系之网，随着当事人在审前、审判中与审判后行使权力以及判决执行而不断变化。本章的目的并非详尽描绘所有关系、展示它们如何随每一事件的发生而变化。其目标远没有那么宏大：区分所辨识出的两种权力并解释其关系，从而更好地划出笔者所称的原告在私法中的诉讼资格的边界，以供进一步追问；这是任何关于该主题的更大研究计划的必要预备。#super[23]

== 2. 被告的责任：歧义

聚焦于 D 的地位，“责任”一词被用来试图更准确地刻画私法救济语境中所发生的事情。在阐发其民事追偿理论及配套的三角性“私诉权”解释时，戈德堡与齐普尔斯基一直是“仅责任”（liability-only）观点的主要倡导者。

这催生了一场“义务对责任”的辩论，吸引了许多学者的注意。#super[24] 正如他们所指出的，#super[25]“仅责任”观点得到了斯蒂芬·史密斯（Stephen Smith）在十年间关于私法救济结构的富有洞见的著述中最广泛的捍卫。#super[26] 尽管这场辩论主要围绕民事过错的法律效果展开，“仅责任”观点也被推广到私法的其他领域，超越侵权与违约而适用于不当得利。

辩论的实质在于：以“责任”这一替代概念取代违约后支付损害赔偿的次生义务是否合理。“仅责任”观点的倡导者论证说，过错只产生“责任”，而非支付损害赔偿的（次生）义务。这样做既对传统上认为此类义务存在的理解投下了怀疑，同时又主张这些“责任”与据称产生它们的民事过错之间存在关系。

更为传统的观点——义务与责任并存——得到了约翰·加德纳（John Gardner）最著名的捍卫，#super[27] 近来又得到桑迪·斯蒂尔（Sandy Steel）与罗伯特·史蒂文斯（Robert Stevens）的捍卫。#super[28] 霍菲尔德本人似乎认为义务与责任互补并存：#super[29]“如果 X 未履行其救济义务，A 从一开始就拥有通过向法院起诉对 X 启动强制程序的权力。在此点上，我们到达了作为 A 之权力相关项的 X 的责任……”

问题在于，“责任”并非一个没有自身困难的简单替代品。“责任”在日常语言中是一个含混的词。人们很容易无意间在霍菲尔德式与非霍菲尔德式责任的不同含义之间滑动。它并非霍菲尔德意义上的“一个人的法律地位可被他人自愿改变（无论变好变坏）的潜在可能”，而是在日常生活中始终被以非霍菲尔德意义使用，指经历某种形式之苦的潜在可能。#super[30]

因此，一位母亲可能在寒冷冬日对孩子说：“这种天气不穿外套出去，你容易感冒（liable to catch a cold）”，#super[31] 或者说：“要是不把松开的鞋带系好，你容易绊倒摔伤。”老师可能对学生说：“你最好打起精神、更加用功，否则你可能会考试不及格。”气象学家也可能说：“鉴于本季的天气模式，我们认为该地区容易发生地震和海啸，所以最好开始为这种可能做准备。”“责任（liability）”常被用来表示地平线上某种迫近之苦的可能，而这种苦未必由他人造成，完全可能是自然事件的产物。

再增加一层复杂性：“‘责任’一词常被松散地用作‘义务’或‘债务’的同义词……”，这一点霍菲尔德敏锐地意识到并加以警告。#super[32] 因此在会计用语中，“负债”（liabilities）在资产负债表上与“资产”相对。这里的“负债”意指对债权人负有的可强制执行的债务或金钱给付。

在此阶段，简要的入门介绍或许有用。霍菲尔德的分析框架将一切“权利”主张都归结为两个人之间的双边法律关系，使我们能够借助四种更基本的要素及其相关项，消除“权利”四种不同含义之间的歧义。#super[33] 每一要素都有一个相关项，因此每种法律关系都具有双边形式：

#tabcap(2.1)[霍菲尔德分析框架。由蒂莫西·廖绘制。]
#block(breakable: false, width: 100%, above: 0.2em, below: 0.6em)[
  #set par(first-line-indent: 0pt, leading: 0.7em)
  #set text(size: 9pt)
  #table(
    columns: (1.1fr, 1.1fr, 0.9fr, 0.9fr),
    align: center + horizon,
    stroke: 0.5pt + rgb("#444444"),
    inset: (x: 4pt, y: 5pt),
    table.cell(colspan: 2, fill: rgb("#eeeeee"))[*一阶关系*],
    table.cell(colspan: 2, fill: rgb("#dddddd"))[*二阶关系*],
    [请求权 [claim] \ ↓ \ 义务], [自由 [privilege] \ ↓ \ 无请求权 [no-claim]], [权力 \ ↓ \ 责任], [豁免 \ ↓ \ 无能力],
  )
]

义务、权利、自由与无请求权属于一阶关系。它们支配我们彼此所做之事：作为、不作为及其结果。它们是三位的（three-place）关系，将两个人与一项行为描述或事态联系起来。#super[34]

相比之下，霍菲尔德式权力是一种二阶关系。与“权利”“义务”或“自由”不同，它是一种元关系，支配着其他关系如何能通过他人的自愿控制而被改变。#super[35] 因此：

#block(width: 88%, above: 0.5em, below: 0.5em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 9.6pt)
  #grid(columns: (1fr, auto), column-gutter: 0.8em,
    [C 拥有权力，当且仅当 C 有能力改变其自身（C）或他人（D）的霍菲尔德式关系。等价地说，D 拥有一项相关责任，即其关系可被改变。],
    align(right + horizon)[霍菲尔德式权力与责任的相关性],
  )
]

霍菲尔德认为，“权力”最接近的同义词是改变法律关系的“能力”，而“责任”最接近的同义词是“服从”此种改变。#super[36] 作为一个快速检验，用“服从”或“易受改变影响”等其他同义词替代“责任”，或许是一个便利的启发式方法。

对辩论各方“责任”话语的简要抽样显示了各种不同的表述正在起作用。例如，戈德堡与齐普尔斯基曾论证：

#quote-block[
  侵权被告并不负有支付……的法律义务。相反，被告在法律上拥有的是支付……的责任。因医疗过失伤害某人并不产生向受害原告付款的义务。相反，它产生的是一种责任，即在原告能够证明其主张时，承受对其作出的损害赔偿判决。#super[37]
]

因此，实施侵权并不创设支付损害的积极法律义务；相反，它创设对原告的法律责任。责任概念描述的是一个在法律上易受他人某些行为影响的人。正如霍菲尔德所解释的，责任与另一人的权力相关。在侵权法中，被告对原告的责任与原告针对被告的权力相关。#super[38]

#quote-block[
  作为对侵权损害赔偿的解释，矫正正义理论……把责任/权力关系误认为义务/权利关系……诚然，实施侵权具有法律后果。但它并非创设侵权人对受害人所负的法律义务，而是创设一种法律权力，并随之产生一项相应责任。实施侵权就是使自己易受起诉，并易受法院认可该诉讼对损害赔偿的请求。#super[39]
]

同样，斯蒂芬·史密斯曾主张：

#quote-block[
  普通法并未施加支付损害赔偿的普通义务乃至初生义务，而仅仅施加支付损害赔偿的责任……损害赔偿裁定的最重要特征在于它们是裁定——即由法院发布。#super[40]
]

作者们常提及支付损害赔偿的“责任”，但几乎从未明确所讨论的责任究竟是落入支付损害赔偿实体义务的责任，还是被法院命令支付损害赔偿的责任。同样的观察也适用于返还命令，大多数救济法教科书也会讨论之。#super[41]

#quote-block[
  笔者捍卫一种自己曾认为异端的观点——即在被法院命令这样做之前，不存在支付损害赔偿或返还的义务。#super[42]
]

为便于举例，我们最初的例子“出拳”涉及侵权。但如前所述，“仅责任”观点已经经过相应调整，被适用并推广到私法的其他领域，包括不当得利返还法：

#quote-block[
  责任模型……假定错误付款的唯一法律后果是受领人落入一种责任，特别是一种受法院命令约束的责任。#super[43]
]

对比约翰·加德纳在不同场合对戈德堡、齐普尔斯基与斯蒂芬·史密斯的回应：

#quote-block[
  严格说来，不存在支付损害赔偿的责任这种东西。那是一种省略性表达。它是被要求支付（特定数额的）损害赔偿的责任。#super[44]
]

#quote-block[
  侵权人的主要责任不外乎是一种被法院课以支付一定数额修复性损害赔偿之义务的责任。#super[45]
]

== 3. 两种霍菲尔德式责任

“义务对责任”的辩论有可能使我们的焦点发生偏斜，遮蔽我们的视野。

通过倡导以“责任”作为违约后支付损害赔偿次生义务的替代概念，聚光灯落在了 D 的规范地位上。这种对 D 的单方面聚焦可能造成一种虚假表象：D 在过错之后所谓的“责任”在通往胜诉损害赔偿裁定的整个救济过程中是单一的、连续的。

然而，正如笔者将要论证的，真实情况是 D 至少处于两种分离且不同的责任之下，每种责任分别与不同的权力持有者相关。因此，为便于指称，笔者创造“两权模型”一词。

回想霍菲尔德框架教导我们，不能把责任视为自由漂浮的单方面实体。我们总需要问：“对谁负责？”这样做有助于我们辨识相关的权力持有者，D 的规范地位可能在该人手中被改变。

该模型得到霍菲尔德本人的支持，他曾暗示这一术语“指那种与赋予诉讼当事人及各类法院官员的权力（或权力复合体）相关的特定责任形式（或责任复合体）”。#super[46]

为更清楚地说明这一点，不妨设想一种仅聚焦于 D 在实施过错或承担某项义务之后“对法院命令的责任”的单责任模型的一个令人不安的蕴含。辩论中的某些表述与“责任”话语实例（上文已摘录若干示例）可能向不谨慎的读者暗示如下观点：

#quote-block[
  *以法院为中心的单责任模型*：如在“出拳”中，迪伦一拳打在科里鼻上之后，迪伦仅“负有”被法院命令支付损害赔偿的责任。这将意味着，在过错之后，D 立即受制于法院（相应）命令其支付损害赔偿的强制权力。
]

这固然是法律体系可能采取的一种配置，但它应当令私法学者感到惊讶，甚至深感有问题。这种模型过于偏向被告，几乎没有给科里的参与留下空间。

事实上，原告的角色似乎已被完全抹去。不妨称之为“失踪原告之谜”。

== 4. 原告的诉讼资格与法院发布命令的权力：两种权力，而非一种

笔者认为，解决这一谜题的关键在于对 D 处于“负有责任”状态的两种不同霍菲尔德式含义作出更清晰的概念区分——这一区分容易被忽视。私法学者与理论家对他们所诉诸的“责任”可能含混不清。

每种“责任”含义都指向一种不同的权力，赋予不同的权力持有者，而迪伦易受该权力的行使影响。一种权力赋予法院，另一种权力赋予原告科里。区分这两种权力，我们有：

+ D 在诉讼开始之前的 $t_1$ 时刻易受 C 起诉的责任。用相关权力来翻译，迪伦在 $t_1$ 受制于科里起诉她的权力（诉讼资格）#super[47] 的行使。
+ D 在诉讼开始之后的 $t_2$ 时刻易受法院命令的责任。只有在 C 决定起诉 D 之后，迪伦在 $t_2$ 受制于法院命令其向科里支付损害赔偿的责任才开始。用相关权力来翻译，此时迪伦受制于法院作出对其不利判决的权力（管辖权）的行使，从而将迪伦转化为判决债务人。

这两种权力各自与迪伦“负有责任”的不同含义相关，在概念上彼此不同。但这并不意味着它们毫无关联。它们的关系是什么？

在这一两权模型下，科里起诉的权力（即诉讼资格）在逻辑上先于、在时间上也先于法院对迪伦作出命令的权力（管辖权）。只有当科里决定行使其启动诉讼的权力时，迪伦才易受法院命令其支付损害赔偿或实际履行合同义务等责任。简言之，C 行使其起诉权，正是触发或激活 D 对法院权力（管辖权）之责任的机关。参见图 2.1。

#let fig-two-power = canvas({
  import draw: *
  // 顶部：法院命令权
  rect((-2.3, 1.55), (2.3, 2.55), fill: rgb("#555555"), stroke: none, radius: 0.02)
  content((0, 2.05), anchor: "center", text(size: 8.5pt, fill: white)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.7em)
    $T_2$：法院命令 D 例如\
    支付损害赔偿的权力
  ])
  // 双向箭头与右侧说明
  line((0, 1.55), (0, 1.15), mark: (end: "stealth", fill: luma(30)), stroke: 0.8pt + luma(30))
  line((0, 1.15), (0, 1.55), mark: (end: "stealth", fill: luma(30)), stroke: 0.8pt + luma(30))
  content((0.35, 1.32), anchor: "west", text(size: 7.6pt)[
    #set par(first-line-indent: 0pt, leading: 0.7em)
    $T_2$：仅在诉讼开始之后
  ])
  // 中下：D 的新责任
  rect((-2.3, -0.2), (2.3, 1.15), fill: rgb("#555555"), stroke: none, radius: 0.02)
  content((0, 0.48), anchor: "center", text(size: 8.5pt, fill: white)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.7em)
    $T_2$：D 受法院命令的新责任，\
    若特定条件成就，\
    例如 C 成功证明其主张
  ])
  // 底部左：C 的权力
  rect((-4.65, -1.25), (-2.1, -0.45), fill: rgb("#bdbdbd"), stroke: 0.6pt + luma(40), radius: 0.02)
  content((-3.375, -0.85), anchor: "center", text(size: 8.5pt)[$T_1$：C 起诉的权力])
  // 底部右：D 的责任
  rect((-1.6, -1.25), (2.3, -0.45), fill: rgb("#bdbdbd"), stroke: 0.6pt + luma(40), radius: 0.02)
  content((0.35, -0.85), anchor: "center", text(size: 8.5pt)[$T_1$：D 被 C 起诉的责任])
  // 底部双向箭头
  line((-2.1, -0.85), (-1.6, -0.85), mark: (both: "stealth", fill: luma(30)), stroke: 1.2pt + luma(30))
  // 左侧说明
  content((-4.9, -0.35), anchor: "west", text(size: 7.6pt)[$T_1$：诉讼开始之前])
})
#cetzfig(2.1, [两权模型。由作者创建。], w: 88%, max-scale: 1.4, fig-two-power)

回想霍菲尔德式权力在行使时会改变受其行使影响之人的规范地位（即法律关系）。科里起诉的权力——一种霍菲尔德式权力——的一个显著特征在于，它通过使迪伦如今暴露于法院的权力之下而改变其地位，而在此之前她并未如此暴露。#super[48] 换言之，她如今以一种此前未曾有过的方式对法院“负有责任”。

在科里起诉之前，法院对迪伦本无管辖权。即便急于纠正已发生的过错，法院也不能主动命令迪伦支付损害赔偿。#super[49] 作为例证，现在考虑我们在最初例子“出拳”上的一个变体：

#quote-block[
  *邻居法官*：迪伦（D）一拳打在科里（C）鼻子上，对其实施了殴击。恰巧他们的邻居是一位法官，目睹了这一幕。科里尚未决定怎么办。第二天，迪伦在信箱里发现一份命令其向科里支付损害赔偿的法院命令。迪伦不必遵守。
]

上述分析解释并澄清了为何在出拳之后，迪伦在某种意义上确实“负有责任”。这里要强调的一点是，她立即所承受的唯一责任是被科里起诉的责任。她尚未负有受法院命令约束的责任。后者完全取决于科里是否决定起诉，并且只有在诉讼启动之后才被触发或激活。

那么，为何我们容易认为被告在整个救济过程中只承受一种单一连续的责任？因为在胜诉的民事诉讼中，尽管被告落入两种不同的责任，但这些责任在时间上相继发生，一个接一个。但在任何给定时间，D 只处于其中一种责任之下，即只受制于另一个人权力的行使。先是原告的权力，只有在此之后才是法院的权力。要让 C 成功获得损害赔偿裁定，C 与法院必须相继决定对 D 行使其权力。

这两种不同责任之间的关系造成了一种可以理解的幻觉：D 在过错之后所谓的“责任”是单一的。澄清原告起诉的权力（诉讼资格）与法院对被告的独立权力（管辖权）之间的关系，便揭示并暴露了这一幻觉的虚假性。

== 5. 诉讼资格的优先性与意义

因此，两权模型开辟了必要的概念空间，以容纳诉讼资格在私法救济结构中的意义。它强调，在私法中，除非且直到原告表示同意，D 的“责任”绝非对法院的责任。在 D 与法院的强制权力之间插入了一个人：一个在法律上被赋予诉讼资格的人。

这一原告权力把握了我们在法律话语中使用“诉讼资格”一词的一个重要含义。我们可以将其定义为：

#quote-block[
  对他人享有的一项权力，使其在裁判机构（例如法院或裁判庭）面前承担责任，从而使该他人受制于该机构对其作出命令的权力（管辖权）。
]

承认诉讼资格作为一种原告权力的独特性——它在逻辑上和时间上优先于法院的公共权力——有助于解释私法救济结构的若干重要特征：

=== 5.1 法院不是游走式调查委员会

它解释了为何在私法中，法院不是游走式调查委员会，#super[50] 不具有单方面调查过错、执行权利并命令损害赔偿的主动权。正如英国最高法院近来在 _Test Claimants in the FII Group Litigation v Revenue and Customs Commissioners_ 案中所承认的：“首先，法院并非自行行动，而只在管辖权被援引时才行动：通常是通过提起诉讼。”#super[51]

在私法中，国家袖手旁观。法院把自己的角色理解为被动的。它必须被说服去做某事，并且对未提交其面前的事项不持立场。除非且直到一个拥有必要权力——诉讼资格——的私人启动，法院不会介入解决私人纠纷或撤销过错或不公。#super[52]

在私法中，拥有诉讼资格的不是法院或任何国家机关。#super[53] 法院不能单方面发布损害赔偿裁定，不顾科里的选择而命令迪伦向科里付款。只要法院能够绕过 C 关于是否行使其诉讼资格的自由裁量，就会削弱 C 对 D 所负义务的控制。在极端情形下，如果法院或国家机关简直就是一个游走式调查委员会，四处游走并主动单方面命令被告支付损害赔偿（无论基于自身调查还是应举报者之请），那么 C 便不再能说对义务的执行享有控制。两种权力将合而为一；违约后，D 将立即对法院负有责任。我们便再次回到“失踪原告之谜”。

对比刑法，受害人的角色要边缘得多。H.L.A. 哈特曾指出，在刑法中，拥有起诉被指控罪犯之诉讼资格的是国家机关——享有起诉裁量权的检察官：

#quote-block[
  关键区别……在于民法不同于刑法为个人提供保障的特殊方式：它承认或赋予个人在法律中一个相当不同于刑法所给予的立场或诉讼资格（locus standi）。#super[54]
]

事实上，与负有义务的公共官员检察官不同，#super[55] 约翰·加德纳近来论证说，私法权利持有人通常拥有“根本性的自由裁量权”：

#quote-block[
  从程序上说，私法的特殊之处在于，决定法院权力之最广泛的法律权力——最类似于刑事检察官权力者——掌握在声称受到侵害的人本人手中。她是原告，一个非官员，将从诉讼结果中个人获益（无论经济上还是其他方面）。事实上，如果她的请求成功，她本就应个人获益。#super[56]
]

=== 5.2 权利人控制

相关地，两权模型把握了私法诉讼的一个标志性特征：权利人排他性控制。#super[57] 在此，霍菲尔德的分析框架尤其具有启发性，它将其解释为赋予权利人排他性诉讼资格的效果，以及该资格如何与法院对被告的权力（管辖权）相关联。

笔者曾在其他地方论证说，一项隐含的一般诉讼资格规则适用于整个债法，因此只有权利人拥有诉讼资格。#super[58] 因此，根据这一规则，只有科里被赋予启动法律程序的权力，其目标是借助法院的协助，通过将迪伦转化为判决债务人而强制其向科里支付损害赔偿。这一权力可由原告行使，无需法院许可。

拥有排他性诉讼资格使科里对义务的执行享有排他性控制。只有她能启动私法的救济程序。她是通往迪伦对法院权力（管辖权）之责任的门户。她可以选择放弃执行，或与迪伦协议和解，而执行的威胁在背景中盘旋。一切取决于科里。这正是“在私法案件中，法院处理与解决纠纷的权威受制于原告的权威”这一命题中的真理所在。#super[59]

相比之下，尽管在公法中诉讼资格也关涉特定个人能否援引法院管辖权以获得各种命令（例如撤销令、强制令或禁止令），且两种权力之间也呈现出类似的逻辑与时间优先性，但仍存在一个重要差异。司法审查需要高等法院许可方可进行。#super[60] 此外，具体标准也不同，反映了一种更旨在控制公共权力滥用的公共利益模型。#super[61]

=== 5.3 和解

认识到迪伦在被打之后立即承担的“责任”是被科里起诉，而非被法院命令，能更好地解释和解协议的实践。#super[62] 要在私法中阻止或终止诉讼，迪伦必须与科里而非与法院谈判达成和解。同样，被指控犯罪者与享有起诉裁量权的检察官进行认罪协商，而非与法院协商。检察官决定追究哪些指控、不追究哪些指控。法院不能无视这一点，否则便僭越了检察官的诉讼资格与公共职能。

=== 5.4 时间性

该模型的另一个蕴含是：排他性地赋予 C 诉讼资格，意味着 C 控制着 D 对法院之责任何时开始。在私法中，我们被起诉的“责任”并不像达摩克利斯之剑那样始终且永久地悬在头顶。它们有开始日期与结束日期。

原告必须在时限内起诉方能有效。我们受特定原告起诉的责任在适用时效期间届满后消灭，这使先前可执行的义务不再可执行。#super[63] 只有当 C 及时起诉时，D 才开始受制于法院命令其支付损害赔偿的权力（管辖权）。#super[64] 若在期限内未作抗辩，则对 D 作出缺席判决。#super[65]

=== 5.5 胜诉

原告要成功获得损害赔偿裁定，必须行使两种不同的权力，而非一种。由身处公共司法职位者所持有的法院权力，应当与原告的诉讼资格更好地区分开来。每种权力行使时都会改变 D 的地位，但方式不同。

假设民事诉讼胜诉，即法院作出有利于 C 的裁判。法院在发布对 D 的判决命令时，行使的是其自身权力（而非原告的权力），从而改变 D 的规范地位。对迪伦作出判决将其转化为判决债务人，#super[66] 将任何既存的支付损害赔偿义务合并或转化为新的判决义务。#super[67] 新的、由法院命令产生的义务是一种不同的义务，因为不遵守会附带全新的后果，#super[68] 并且判决债权人可在执行中通过国家为执行判决债务所提供的整个强制机制直接强制执行，例如第三人债务令、押记令、停止令或扣押货物。#super[69]

这一解释与霍菲尔德本人的想法相容：“如果 A 提起损害赔偿之诉，裁判庭作出有利于他的宣示，A 与 X 之间的救济义务便因所产生的新的法律关系或法锁——判决义务——而被解除，或者用法律术语说，‘并入’其中。X 现在处于判决义务之下，而他的责任——‘法律的最后通牒’——如今变得更具威胁。”#super[70]

=== 5.6 败诉

败诉的民事诉讼确实会发生，这是一个经验事实。原告尽管竭尽全力、违背其最大愿望仍告败诉，司空见惯。在民事审判中，作为事实认定者与法律适用者的法院，只有在 C 通过证明其主张令人满意地确立其法律权利时，才应行使其权力，作出有利于 C 的损害赔偿或任何其他相关裁定。C 可能在任何一个障碍处失败。

在两权模型下，败诉容易解释。尽管 C 已行使其起诉 D 的权力，法院仍决定不行使其作出对 D 不利判决的权力。因此，可以说原告行使其“诉权”（诉讼资格），但最终并未对被告施加“责任”。相比之下，依赖单一三角关系的单权模型则难以容纳败诉。

== 6. 进一步意涵：过错的角色

在阐述两权模型之后，在此强调一点或许有用：接受该模型并不需要在“义务对责任”辩论中采取坚定立场。模型本身并不预设次生义务。它对其存在保持不可知，因此与两种观点都相容。

然而，前述分析对这场辩论有所回报，现在可以加以探讨。回想“仅责任”观点的倡导者如戈德堡、齐普尔斯基与斯蒂芬·史密斯，本质上是在主张两个相互关联的命题：第一，违约后支付损害赔偿的次生义务应被替代概念——“责任”——取代；第二，主张这些所谓的“责任”与产生它们的过错之间存在关系。

两权模型为我们提供了从不同角度审视这场辩论的概念工具，并进一步追问第二个争议点。它迫使人们更精确地澄清这些所谓“责任”的性质，以及它们与底层民事过错（即权利侵害）或任何其他创设权利的事件（例如不当得利或合同）之间假定的关系。

“仅责任”观点的倡导者说他们是在霍菲尔德意义上使用该词。#super[71] 然而，在澄清并区分了所涉两种概念上不同的责任含义之后，更仔细的考察揭示：D 对 C 的过错并未产生其中任何一种责任。

+ D 的过错并未在 D 身上创设第一种意义上的责任，即受法院命令其支付损害赔偿的权力（管辖权）约束的责任。
+ 它也并未在 D 身上创设第二种意义上的责任，即受原告（诉讼资格）起诉的权力约束的责任。

这可能使我们怀疑：是否真的由过错本身创设了任何新的“责任”——或相关地，创设了权力？民事追偿理论家近来最有力地捍卫这种关系，并将其追溯至威廉·布莱克斯通的《英格兰法释义》。#super[72]

=== 6.1 D 对法院强制权力的责任并不随 D 的过错而变化

D 的过错本身并未在 D 身上创设任何受法院命令其支付损害赔偿的强制权力（管辖权）约束的责任。

回想“出拳”。迪伦对法院权力的责任并不取决于迪伦是否打了科里的鼻子，而取决于科里是否决定起诉。这正是 C 拥有（排他性）诉讼资格的含义。这正是两权模型所表明的。

如果两人是朋友且迪伦道歉，科里很可能原谅她，那么迪伦对法院的责任根本不会产生。若作他想，便会忽视原告诉讼资格的优先性与意义，将两种不同权力合而为一，把我们带回原告角色被抹去的“失踪原告之谜”。

这种观点真有危险吗？我们不能低估它被采用的可能性，尤其是不谨慎者。此处意在警示。潜在错误的风险源于“义务对责任”辩论，源于一系列将私法与由国家机关而非受害人主导的刑事定罪相类比的误导性类比。

这一类比由斯蒂芬·史密斯最有力地提出，#super[73] 不过戈德堡与齐普尔斯基似乎也在不同场合有所采纳：#super[74]

#quote-block[
  ……说我们对 X 负有责任，意味着 X 可以由另一个人或机构对我们施加或强加。法学家说罪犯负有受惩罚的责任——而非负有惩罚自己的义务——因为惩罚是由法院施加的。因此，将过错者描述为负有支付损害赔偿的责任，暗示他们没有作出这些付款的义务，而只是承受被命令支付的责任。#super[75]
]

#quote-block[
  按此理解，“基于过错的损害赔偿”大致相当于私法中的刑事惩罚。需要澄清的是，笔者并非暗示基于过错的损害赔偿是一种刑事惩罚或具有与刑事惩罚相同的目的。这里只是——但重要的是——表明基于过错的损害赔偿在结构上类似于刑事惩罚。具体而言，基于过错的损害赔偿与刑事惩罚共享四种结构相似性……#super[76]
]

必须强调，私法损害赔偿与刑事惩罚也共享重要的结构差异，不应忘记。除原告的诉讼资格外，或许可以顺便指出：与向国家缴纳的罚金不同，私法损害赔偿通常只应向原告支付。这里“无惩罚自己的义务”的表述具有误导性的单边性，意在类似于对自己所作的誓愿，而非对他人所作的承诺。一旦澄清，反对意见便失去大部分力量。就形式结构而言，惩罚性损害赔偿可以采取对相关权利人负有的义务形式，即向其支付一笔未清算的金钱数额，即使该数额并非参照其后果性损失（如补偿性损害赔偿那样）加以量化。#super[77]

此外，人们也可以怀疑罚金（例如交通违法罚金）是否真的具有史密斯所暗示的表达性、谴责性功能。最著名的是乔尔·范伯格（Joel Feinberg）曾主张，缺乏这一特征，它们就不是惩罚，而只是“刑罚”（penalties）。#super[78]

=== 6.2 D 被 C 起诉的责任并非由 D 的过错创设的新责任

或许有人会说，即使迪伦的拳头并未产生受法院权力约束的新责任，它也产生了某种其他新责任——她的过错在迪伦身上创设了受科里起诉权约束的新责任。

戈德堡与齐普尔斯基似乎持此观点，尽管更偏好“诉权”话语。对他们而言，侵权是“为其受害人产生私诉权：一种通过官方渠道向过错人寻求追偿的权利”的过错。#super[79]

在过错与“责任”之间规定如此紧密关系的问题在于：迪伦被科里起诉的责任并非由过错本身创设的新责任。事实上，科里起诉迪伦的权力先于过错而存在。因此，它的存在不能由过错来解释。为作说明，再考虑另一个例子：

#quote-block[
  *争吵*：科里与迪伦在 Twitter 上争吵。迪伦通过私人短信威胁科里，说明天要一拳打在她鼻子上。
]

即使在过错发生之前，如果过错的威胁迫在眉睫且极有可能发生，#super[80] 科里便有权起诉以执行其鼻子不被打伤的主要权利，在过错发生前从法院获得预防性禁制令（quia timet prohibitory injunction）以阻止过错发生。事实上，法院甚至可能决定判给科里替代禁制令的损害赔偿，#super[81] 尽管尚未实施任何过错。#super[82]

这是否意味着过错在规范上是惰性的？若过错的角色不是在没有责任（或相关权力）之处产生责任，那么它可能是什么？或者，任何创设权利的事件（例如合同，或使他人受损的不当得利）的角色又是什么？

在此可以更试探性地提出另一种观点：D 存在真实过错（对某些人而言，这产生支付损害赔偿的次生义务），#super[83] 这为法院对被告行使其强制权力提供了良好或可证成的基础。这源于法院基于角色的义务：将法律适用于其面前当事人之间的真实事实，从而尽可能只让有理由的请求胜诉。#super[84]

法院是一个公共机关。它并不拥有任意自由裁量权来随心所欲地行使其权力。#super[85] 它必须参照其被委任以确定和执行的法律权利与义务来行使权力。这些权力具有强制效果，而对私人个人施加强制力必须得到证成；当施加者不是私人而是公共机关、国家分支时，更是如此。#super[86]

== 7. 结论：分歧点，以及一个新方向？

本章已朝更深入理解诉讼资格在私法救济结构中的地位与意义迈出一步。在展开分析时，笔者建立在戈德堡与齐普尔斯基关于“私诉权”的开创性工作之上并与之对话。因此，在简短结语中向读者概要说明我们如何以及为何分歧，或许有用。这些可被视作一系列旨在进一步精细化的友好建议。

=== 7.1 法院不是 C 的“代理人”

笔者已辨识出至少两种不同的被告责任在起作用，并说明：尽管法院的公共权力可能与原告的私人权力相关，前者由后者触发或激活，但两者在分析上仍然不同。这样，笔者抵制了用一种复合的三角或三方关系来把握他们所构想的基本解释现象的需要。

相比之下，尽管 C 的诉讼资格在戈德堡与齐普尔斯基的分析中扮演关键角色，他们却以单一的三角法律关系——C 针对 D 的“私诉权”——来解释三个不同当事人的参与。在其“诉权”解释中，正是 C 通过国家行为，对 D 施加由法院命令支付损害赔偿的义务：

#quote-block[
  实施侵权赋予受害人一项特定法律权力；即要求并（若满足特定条件）从侵权人处获得回应的权力。法律责任是这类法律权力的霍菲尔德式另一面。实施侵权使侵权人易受由受害人发起并由国家权力支持的请求影响。由于这种易受影响性是指向受害人的，过错人的命运在很大程度上掌握在受害人手中。决定是否提出请求的是受害人而非政府官员，原则上也由受害人决定是否接受不经判决的请求解决方案。当然，如果请求成功，受害人可以借助国家之助，努力制止正在进行的不法行为，或要求过错人回应其所受过错。#super[87]
]

在这种“诉权”观点中，尽管有两种权力在起作用，D 却始终只处于一种责任之下，据称与 C 的权力相关。与上文讨论的以法院为中心的单责任模型相比，#super[88] 这或可称为以原告为中心的单责任模型。

有人援引代理法类比来容纳国家（准确说其实是法院）的权力。因此他们说，C 的权力是“中介性的而非直接的”，因为：

#quote-block[
  只有借助第三方——国家——的行为，法律关系才被改变。然而，拥有诉权的原告享有促使国家改变这些法律关系的法律权力。一旦原告被认定满足必要条件，国家几乎就像是原告的代理人。#super[89]
]

正如奥里·赫斯坦（Ori Herstein）所指出的，“中介权力”观念借用代理隐喻是“高度机械化的”，可能把法院贬低为单纯的“自动售货机”。#super[90] 笔者担心，这会将法院权力化约为 C 的诉讼资格，因此抵制这一步骤。此外，将两种权力合成一种单一复合关系还会带来一些后续困难，令笔者更加迟疑。

=== 7.2 时间性

第一点可以用他们自己近来将霍菲尔德式分析适用于货物买卖合同的一个例子来说明：

#quote-block[
  例如，卖方与买方之间的合同不仅在卖方与买方身上产生请求权，还产生某些权力，包括各方就合同违反而向法院提起诉讼的权力；若其主张被证明，则有权获得违约救济。与该法律权力相关的并没有法律义务：卖方或买方能够起诉并可能在违约请求中胜诉，并不意味着仅因违约，卖方或买方就负有提起诉讼或就违约补偿对方的法律义务。相反，与该权力相关的是法律责任。因此，说合同法赋予买方（附条件的）权力以追究并获得针对卖方违约的救济，就是说，若卖方违反合同，卖方将面临对买方的责任。#super[91]
]

如果 C 的“诉权”是一种“中介的”或“间接的”权力，那么可能会问：该权力究竟何时被行使？是在（i）审前，在提起诉讼（“提起诉讼申请”）之时，还是（ii）审判时，仅在判决之时？这两个事件之间可能隔着一场耗时甚久的民事审判。自买方提起诉讼申请以来或许已过去数年。如果“诉权”中的相关责任是让自己的法律关系被国家改变，那么该相关权力只有在判决之时——法官根据其事实认定与适用法律，实际作出对被告卖方发布命令的决定时——才能被成功行使。

要说在判决之时所行使的相关权力是原告买方的“诉权”，而不是法院自身的（公共）权力，似乎不那么可信。

=== 7.3 败诉

如上所述，单一三方关系难以容纳败诉——原告起诉但未能实现其目标：获得对被告的判决命令。这可能出于种种原因：C 未能在盖然性权衡上证明所称事实，适用法律不有利于 C，或者 D 可能拥有完全抗辩，等等。

有人说 C 的“诉权”是一种“附条件的权力”，#super[92] 因此权力的成功行使附有先决条件。若这些条件或障碍未获满足，该权力即未成功行使。因此：“改变法律关系是只有能够满足特定条件时才能做之事；通常是通过特定的程序门槛，并达到事实认定者满意的特定证据标准。”#super[93]

对权力行使施加条件的想法毫无困难。困难在于，所列条件似乎附着于法院权力的行使，而非原告的权力。提供证据证明自己诉状主张的负担，是 C 只有在诉讼开始之后，即 C 已通过“就合同违反而向法院提起诉讼申请”并向 D 送达而成功行使其起诉 D 的权力之后，才必须跨越的条件或障碍。因此它们不可能是附着于该权力的条件，因为该权力的成功行使以所有条件均已满足为前提。

相比之下，在两权模型上，C 与 D 的地位变为判决债权人与判决债务人，任何变化都归因于法院的权力。败诉之所以发生，是因为尽管原告付出努力和恳求，法院仍不为所动，最终拒绝行使其有利于 C 的对被告的权力；而不是因为 C 未能行使其自身的“诉权”。C 败诉，尽管她已成功使 D 受制于法院的公共权力。

在笔者看来，将败诉解释为原告未能成功行使其“诉权”的产物是反直觉的。如果需要类比：被指控犯罪者若检察官未能排除合理怀疑地证明其案件，最终可获无罪释放。但更好的解释是：无罪释放之所以发生，是因为尽管检察官成功行使其自身向法院起诉被告的权力，法院仍拒绝行使其独立定罪权力。检察官并未未能行使其“诉权”。

=== 7.4 司法上的法律错误

作为上述一点的一个子集，并加剧了所指出的困难：法院并不总是能正确把握适用法律。例如，由于某项既定法律问题的约束性先例未被引证给法院，因而判决属于因疏忽而作出（per incuriam）。

“法律权威即便在其判决错误时也有拘束力”，且“法院在解释法律时有时会犯错误”，这是“关于法律的老生常谈”。#super[94] 司法的可错性无论多么罕见，都可能意味着即使是有理由的原告（例如买方）确实受到了侵害，仍可能无法获得对被告（例如卖方）有利的裁决。

错误适用法律的法院可能挫败原告维护其合同权利的尝试，即使原告已竭尽全力，并满足了必要的证据与程序条件。

这种法院错误地作出不利于原告真实权利的裁判的概念可能性，只有在我们开始承认法院权力在分析上不同于原告权力时才能得到容纳。#super[95]

=== 7.5 救济裁量

为何如此着重于 C 的权力？其动机似乎在于把握侵权受害人在寻求损害赔偿时拥有某种相当强固的东西，而又不必诉诸戈德堡与齐普尔斯基所拒绝的次生损害赔偿权利。#super[96] 在某种意义上，“原告有权获得对被告的判决”，#super[97] 对他们而言这（部分）由以下内容构成：

#quote-block[
  ……一种与被告责任相关的霍菲尔德式权力。这一权力——原告通过提起诉讼并证明其诉因而改变法律关系的能力——常被称为“诉权”。#super[98]
]

这一步骤赋予 C 在胜诉民事诉讼后促使 D 地位最终变为判决债务人方面更大程度的能动性。但它在概念上付出了代价，相应地削弱了法院的能动性。

这造成一个困难：如果原告寻求涉及任何程度司法裁量的法院命令——例如合同义务的实际履行、交付侵占人占有之物、#super[99] 或替代损害赔偿的禁制令#super[100]——就必须划出一条鲜明的概念界线，完全否认原告对该命令拥有任何“诉权”，一概而论。#super[101] 然而在这些案件中，我们可能仍想说原告拥有一种权力（诉讼资格），使被告受制于法院发布命令的权力。只是，或许法院并不负有发布该特定命令的义务。

因此，戈德堡与齐普尔斯基不得不承认，“衡平法上的诉讼与侵权诉讼根本不同”，#super[102] 因为“提起衡平法请求的个人严格说来并不拥有诉权。换言之，他们并非以主张救济权利的方式来到法院，而是以请愿者的方式请求救济。衡平法请求人并非对被告主张一种法院有义务认可的法定权力，而是请求法院为其利益行事”。#super[103]

笔者担心，这一让步朝另一方向走得太远。衡平法与普通法之间的界线并不清晰。今天或许并不存在这样的“根本差异”。虽然某些源于衡平法的救济通常被描述为“裁量性的”，但如今已广为接受（至少在英国法中），“英国法官行使裁量权所依据的原则……已相当稳固，并取决于若干具有非常普遍适用性的考量……”。#super[104]

此外，说某些衡平法救济依权利而可获得，并不牵强。例如，尽管源于衡平法，受无辜虚假陈述诱使而与虚假陈述者订立合同的受害人，拥有撤销合同的权力。#super[105] 若需要法院命令才能实现撤销，C 不只是“请求”或“请愿”。将 C 所拥有的称为“撤销权”是恰当的。若非如此，就没有必要制定法律削减 C 强有力的“权利”，赋予法院以损害赔偿替代撤销的裁量权。#super[106]

#v(0.6em)
#heading(level: 2, outlined: false)[注释]
#notes((
  [值得注意的是本杰明·C. 齐普尔斯基，‘Rights, Wrongs, and Recourse in the Law of Torts’ (1998) 51 Vanderbilt Law Review 1；Benjamin C Zipursky, ‘Substantive Standing, Civil Recourse, and Corrective Justice’ (2011) 39 Florida State University Law Review 299, 340：他创造了“实质诉讼资格”的新观念，以区别于“律师通常使用的‘诉讼资格’的技术法律含义”。另注意在其后期著作中，“实质诉讼资格”似乎已被他们更偏好的“诉权”概念所取代。最新见 John CP Goldberg and Benjamin C Zipursky, _Recognizing Wrongs_ (Harvard University Press 2020) 198–201，尤其 201。],
  [例如 Peter Cane, _An Introduction to Administrative Law_ (2nd edn, OUP 1992) 44–45；James Goudkamp, _Tort Law Defences_ (Hart 2013) 30–31；James Goudkamp and Charles Mitchell, ‘Denials and Defences in the Law of Unjust Enrichment’ in Charles Mitchell and William Swadling (eds), _Restatement Third: Restitution and Unjust Enrichment_ (Hart 2013) 140–41。],
  [Cane (n 2) 44–45。],
  [Timothy Liau, ‘Standing in Private Law’ (DPhil thesis, University of Oxford 2020)；关于聚焦于合同相对性原理的相关论点，另见 Timothy Liau, ‘Privity: Rights, Standing, and the Road Not Taken’ (2021) 41 OJLS 803。],
  [例如 _Do Carmo v Ford Excavations Pty Ltd_ [1984] HCA 17; (1984) 154 CLR 234 (HCA) [13] (Wilson J)；_Beswick v Beswick_ [1968] AC 58 (HL) 73, 75 (Lord Reid), 80 (Lord Hodson), 87 (Lord Guest), 92–93 (Lord Pearce)；_Owners of Cargo Laden on Board the Albacruz v Owners of the Albazero (The Albazero)_ [1977] AC 774 (HL)；Carriage of Goods by Sea Act 1992 s 2(1)；Peter Kincaid, ‘Third Parties: Rationalising a Right to Sue’ (1989) 48 CLJ 243；Michael Tilbury, ‘Remedy as Right’ in _Structure and Justification in Private Law_ (Hart 2008) 425。],
  [例如 Contracts (Rights of Third Parties) Act 1999；Law Commission, _Privity of Contract_ (Report No 242, 1996) paras 3.30–32；Robert Nozick, _Anarchy, State and Utopia_ (Basic Books 2013) Ch 5, 80–81。],
  [例如 _Blake v Midland Railway_ (1852) 18 QB 93, 110 (Coleridge J)；_Seward v Vera Cruz_ (1884) 10 App Cas 59 (HL) 67, 70 (Lord Selborne LC)；_Lord Sudeley v Attorney General_ [1896] 1 QB 354 (CA) (Esher MR) 359–60；_Donoghue v Stevenson_ [1932] 1 AC 562 (HL) 609–10 (Lord Macmillan)；_Davies v Powell Duffryn Associated Collieries_ [1942] AC 601 (HL) 610 (Lord MacMillan), 614 (Lord Wright)；s 1 Fatal Accidents Act 1976。],
  [最著名者为 Guido Calabresi and Douglas Melamed, ‘Property Rules, Liability Rules, and Inalienability: One View of the Cathedral’ (1972) 1089 Harvard Law Review 85。],
  [Arthur Ripstein, _Private Wrongs_ (Harvard University Press 2016) 36；Arthur Ripstein, ‘Private Authority and the Role of Rights: A Reply’ (2016) 14 Jerusalem Review of Legal Studies 64, 75：“双边结构”；Robert Stevens, ‘The Unjust Enrichment Disaster’ (2018) 134 LQR 574, 581：“必要关系的双边性质”。],
  [Ripstein, ‘Private Authority’ (n 9) 75：“不可化约的关系性”；John Gardner, _From Personal Life to Private Law_ (OUP 2018) 20：“义务关系”。],
  [Ernest J Weinrib, _The Idea of Private Law_ (OUP 1995) 2：“责任的两极关系”；Ripstein, _Private Wrongs_ (n 9) 5：“纠纷及其解决都是两极的”。],
  [包括 Benjamin C Zipursky, ‘Rights, Wrongs, and Recourse in the Law of Torts’ (n 1)；Benjamin C Zipursky, ‘Civil Recourse, Not Corrective Justice’ (2003) 91 Georgetown Law Journal 695；Benjamin C Zipursky, ‘Philosophy of Private Law’ in Coleman, Kenneth and Shapiro (eds), _The Oxford Handbook of Jurisprudence and Philosophy of Law_ (OUP 2004)；John CP Goldberg, ‘The Constitutional Status of Tort Law: Due Process and the Right to a Law for the Redress of Wrongs’ (2005) 115 Yale LJ 524；John CP Goldberg and Benjamin C Zipursky, ‘Torts as Wrongs’ (2010) 88 Texas Law Review 917；Benjamin C Zipursky, ‘Substantive Standing, Civil Recourse, and Corrective Justice’ (n 1)；John CP Goldberg and Benjamin C Zipursky, ‘Civil Recourse Revisited’ (2011) 39 Florida State University Law Review 341；John CP Goldberg and Benjamin C Zipursky, ‘Civil Recourse Defended: A Reply to Posner, Calabresi, Rustad, Chamallas, and Robinette’ (2013) 88 Indiana Law Journal 569；John CP Goldberg and Benjamin C Zipursky, ‘From Riggs v Palmer to Shelley v Kraemer: Judicial Power and the Law–Equity Distinction’ in Klimchuk Dennis, Irit Samet and Henry Smith (eds), _Philosophical Foundations of the Law of Equity_ (OUP 2020)；Goldberg and Zipursky, _Recognizing Wrongs_ (n 1)；Benjamin C Zipursky, ‘Civil Recourse Theory’ in Andrew Gold, John CP Goldberg, Daniel Kelly, Emily Sherwin and Henry Smith (eds), _The Oxford Handbook of the New Private Law_ (OUP 2020)；John CP Goldberg and Benjamin C Zipursky, ‘Hohfeldian Analysis and the Separation of Rights and Powers’ in Shyam Balganesh, Ted Sichelman and Henry Smith (eds), _Wesley Hohfeld A Century Later_ (CUP 2022)。],
  [Zipursky, ‘Civil Recourse Theory’ (n 12) 55–58；_Recognizing Wrongs_ (n 12) 154。],
  [Zipursky, ‘Philosophy of Private Law’ (n 12) 636–37。],
  [Goldberg and Zipursky, ‘Torts as Wrongs’ (n 12) 918；Goldberg and Zipursky, ‘Civil Recourse Revisited’ (n 12) 363。],
  [关于“私诉权的三角性”，见 Zipursky, ‘Philosophy of Private Law’ (n 12) 636–37；Zipursky, ‘Civil Recourse, Not Corrective Justice’ (n 12) 733：“理解这组陈述的三角结构至关重要……”；参 Goldberg and Zipursky, _Recognizing Wrongs_ (n 12) 124：“‘民事追偿权’指一种特定类型的三角权利……”。],
  [讨论走向“三方性”的动向，见 Kit Barker, ‘Private law, analytical philosophy and the modern value of Wesley Newcomb Hohfeld’ (2018) 38 OJLS 585, 607–9。],
  [Zipursky, ‘Philosophy of Private Law’ (n 12) 633–37。],
  [Zipursky, ‘Philosophy of Private Law’ (n 12) 633；Goldberg and Zipursky, ‘Hohfeldian Analysis’ (n 12)；Goldberg and Zipursky, _Recognizing Wrongs_ (n 12) 98：“尽管在法律话语中耳熟能详，‘诉权’一语却难以捉摸……它是一种霍菲尔德式权力：提起诉讼并在证明请求后获得与被诉之人责任相对应的司法命令救济的权力”。],
  [Wesley Newcomb Hohfeld, ‘Some Fundamental Legal Conceptions as Applied in Judicial Reasoning’ (1913) 23 Yale Law Journal 16, 33。],
  [Hohfeld (n 20) 30–32。],
  [一般见 Donal Nolan and Andrew Robertson, ‘Rights and Private Law’ in Donal Nolan and Andrew Robertson (eds), _Rights and Private Law_ (Hart 2011)；Kit Barker (n 17) (2018) 38 OJLS 585。具体例子包括 Robert Stevens, _Torts and Rights_ (OUP 2007)；Ben McFarlane, _The Structure of Property Law_ (Hart 2008)；Robert Stevens and Ben McFarlane, ‘The Nature of Equitable Property’ (2010) 4 Journal of Equity 1。],
  [Timothy Liau, _Standing in Private Law_ (OUP 2023)（即将出版）。],
  [除第 38–45 注的例子外，另见 Nathan Oman, ‘Why There Is No Duty to Pay Damages: Powers, Duties, and Private Law’ (2011) 39 Florida State University Law Review 138；Sandy Steel and Robert Stevens, ‘The Secondary Legal Duty to Pay Damages’ (2020) 136 LQR 283；Kit Barker (n 17)；Nick McBride, _Humanity of Private Law_ (Hart 2019) 54–63；James Penner and Karluis Quek, ‘The Law’s Remedial Norms’ (2016) 28 Singapore Academy of Law Journal 768。],
  [Goldberg and Zipursky, _Recognizing Wrongs_ (n 12) 162 footnote 18；Zipursky, ‘Civil Recourse Theory’ (n 12) 56。],
  [Stephen A Smith, ‘Why Courts Make Orders (And What This Tells Us about Damages)’ (2011) 64 Current Legal Problems 51；Stephen A Smith, ‘Duties, Liabilities, and Damages’ (2012) 125 Harvard Law Review 1727；Stephen A Smith, ‘A Duty to Make Restitution’ (2013) 26 Canadian Journal of Law and Jurisprudence 157；Stephen A Smith, _Rights, Wrongs, and Injustices_ (OUP 2019)。],
  [John Gardner, ‘Torts and Other Wrongs’ (2011) 39 Florida State University Law Review 43；John Gardner, ‘Damages without Duty’ (2019) 69 University of Toronto Law Journal 412。],
  [Steel and Stevens, ‘The Secondary Legal Duty to Pay Damages’ (n 24)。],
  [Wesley Newcomb Hohfeld, ‘Nature of Stockholders’ Individual Liability for Corporation Debts’ (1909) IX Columbia Law Review 285, 293–94。],
  [Andrew Halpin, ‘Rights, Duties, Liabilities, and Hohfeld’ (2007) 13 Legal Theory 23。],
  [Halpin (n 30) 26。],
  [Hohfeld (n 20) 53。],
  [Hohfeld (n 20) 30。],
  [John Finnis, _Natural Law and Natural Rights_ (2nd edn, OUP 2011) 199；John Finnis, ‘Some Professorial Fallacies about Rights’ (1972) 4 Adelaide Law Review 377, 379–80。],
  [Hohfeld (n 20) 44。注意他人对霍菲尔德的定义增加了更多参数，理由是其定义过宽，可能包括某些产生法律变化却不恰当归因于权力行使的自愿行为（例如犯罪、民事过错、迁居至不同法域）。见 Joseph Raz, ‘Voluntary Obligations and Normative Powers’ (1972) 46 Proceedings of the Aristotelian Society, Supplementary Volumes 79；Joseph Raz, ‘Normative Powers (Revised)’ (2019) Oxford Legal Studies Research Paper No. 36/2019 https://ssrn.com/abstract=3379368；Andrew Halpin, ‘The Concept of a Legal Power’ (1996) 16 OJLS 129。这些精细化可以纳入。但就我们有限的目的而言，此种细节程度是不必要的干扰，故将其降入脚注。],
  [Hohfeld (n 20) 45, 54。],
  [Goldberg and Zipursky, ‘Civil Recourse Revisited’ (n 12) 363。],
  [Zipursky, ‘Civil Recourse, Not Corrective Justice’ (n 12) 720–21。],
  [Goldberg and Zipursky, _Recognizing Wrongs_ (n 12) 163。],
  [Smith, ‘Duties, Liabilities, and Damages’ (n 26) 1727–78。],
  [Smith, _Rights, Wrongs, and Injustices_ (n 26) vii。],
  [Smith (n 41) x。],
  [Smith, ‘A Duty to Make Restitution’ (n 26) 161。关于违约：Stephen A Smith, ‘Remedies for Breach of Contract: One Principle or Two?’ in G Klass, G Letsas and P Saprai (eds), _Philosophical Foundations of Contract Law_ (OUP 2014)。更一般地：Smith, _Rights, Wrongs, and Injustices_ (n 26)。],
  [致 Steve Smith：John Gardner, ‘Damages without Duty’ (n 27) 419–20。],
  [致 Goldberg 与 Zipursky：John Gardner, ‘Torts and Other Wrongs’ (n 27) 43, 57。],
  [Hohfeld (n 20) 54。],
  [见第 5 节。],
  [Ori Herstein 提出了类似分析：‘How Tort Law Empowers’ (2015) 65 University of Toronto Law Journal 99, 109。],
  [无管辖权而作出的命令无效，或至少可被撤销。可参照 _Sir Richard Newdigate v Davy_ (1701) 1 Lord Raymond 742; 91 ER 1397（依判决支付的款项可追回；判决因法院无管辖权而无效）。另见 _Farrow v Mayes_ (1852) 18 QB 516, 118 ER 195；_In Re Smith_ (1888) 20 QBD 321 (CA)；参 _O’Connor v Isaacs_ [1956] 2 QB 288 (CA)。参 _Isaacs v Robertson_ [1985] AC 97 (PC)（讨论“无限制管辖权”法院所作命令）。],
  [关于信托中类似效果的近期司法判词，见 _Carroll v Toronto-Dominion Bank_ 2021 ONCA 38 [18] (Paciocco JA)：“信托的执行不是通过授权法院充当调查其适当履行情况的游走式委员会来实现的，而是通过授权法院协助对信托享有利益者执行并强制履行信托。”比较 _Coulthard v Disco Mix Club Ltd_ [2000] 1 WLR 707 (Ch) 734；_Re Stevens_ [1897] 1 Ch 422；_In Re Wrightson_ [1908] 1 Ch 789, 799；_Bartlett v Barclays Bank (No 2)_ [1980] 2 WLR 430 (Ch) 452。一般见 Daniel Clarry, _The Supervisory Jurisdiction Over Trust Administration_ (OUP 2019)。信托提出尤其有趣的问题与谜题，值得单独处理。更充分的讨论宜留待另文。],
  [_Test Claimants in the FII Group Litigation v Revenue and Customs Commissioners_ [2020] UKSC 47, [2020] 3 WLR 1369 [178] (Lord Reed and Lord Hodge, Lord Lloyd-Jones and Lord Hamblen agreeing)。],
  [Ripstein, _Private Wrongs_ (n 9) 272。],
  [因此，例如在由公共官员总检察长执行的慈善信托案件中，事情开始带上更浓的公法色彩，从私法向公法或规制法律迈出一步。见 Kathryn Chan, _The Public-Private Nature of Charity Law_ (Hart 2016)，论证慈善法是公法与私法的“混合体”。],
  [HLA Hart, ‘Legal Rights’ in _Essays on Bentham_ (Clarendon Press 1982) 183。比较 Gardner, _Personal Life_ (n 10) 199–201。但注意 s 6 Prosecution of Offences Act 1985（私人起诉，受各种限制）。],
  [且其决定可能受到司法审查。],
  [Gardner, _Personal Life_ (n 10) 200。进一步讨论见 Larissa Katz and Matthew Shapiro, ‘The Role of Plaintiffs in Private Law Institutions’ in Harris Psarras and Sandy Steel (eds), _Private Law and Practical Reason: John Gardner’s Private Law Theory_ (forthcoming 2023)。感谢 Larissa 与 Matt 允许引用其草稿。],
  [Zipursky, ‘Philosophy of Private Law’ (n 12) 655。],
  [Timothy Liau, ‘Standing in Private Law’ (n 4)；Timothy Liau, ‘Privity: Rights, Standing, and the Road Not Taken’ (n 4) 809–11。更精确地说：只有那些自称权利持有人的人才拥有诉讼资格。起诉状必须说明请求性质、指明所寻求的救济，并由真实陈述声明核实：CPR 16.2(1), CPR 22.1(4)。这是一个必要的认识论限定，因为在审判前无法知道哪些会在审判中才被证明，同时也是为了容纳司法错误的可能性。],
  [Gardner, _Personal Life_ (n 10) 199。关于“权威”，比较 Ripstein, ‘Private Authority and the Role of Rights: A Reply’ (n 9) 与 John Gardner, ‘Private Authority in Ripstein’s Private Wrongs’ (2016) 14 Jerusalem Review of Legal Studies 52。],
  [CPR 54.4；s 31(3) Senior Courts Act 1981；在此之前：_R v Inland Revenue Commissioners, ex parte National Federation of Self-Employed and Small Businesses Ltd_ [1982] AC 617 (HL) 643–44 (Lord Diplock)。进一步见 Paul Craig, _Administrative Law_ (8th edn, Sweet & Maxwell 2016) [25–001]；Adrian Zuckerman, _Zuckerman on Civil Procedure: Principles of Practice_ (3rd edn, Sweet & Maxwell 2013) [4.69]–[4.80]。],
  [标准为“充分利益”：s 31(3) Senior Courts Act 1981。不过何谓“充分”可能因所寻求命令而异。Craig, _Administrative Law_ (n 60) [25–034]；Joanna Miles, ‘Standing in a multi-layered constitution’ in Bamford and Leyland (eds), _Public Law in a Multi-Layered Constitution_ (Hart 2003)。例如 _R v Somerset County Council and ARC Southern Limited_ [1998] Env LR 111, 121 (Sedley J)：“公法根本上不是关于权利的，尽管权力滥用可能且经常侵犯私权；它是关于过错的——即公共权力的滥用；法院始终意识到，一个对争议或结果没有特殊利害关系的人或组织，可以在绝非多管闲事的意义上，愿意并有能力提请法院注意公共权力的明显滥用。”],
  [CPR 1.4(f), CPR 26.4。],
  [Limitation Act 1980。类似地，衡平法上的迟延（laches）：参 s 36 Limitation Act。例如 _Letang v Cooper_ [1965] 1 QB 232 (CA) 245–46 (Diplock LJ)：“该法是时效法；它只涉及程序。它并未剥夺任何人法律承认的权利；它限制一个人因权利被侵害而从法院获得救济的期间。”；_Ronex Properties Ltd v John Laing Construction Ltd_ [1983] QB 398 (CA) 404：“英国时效法阻止的是救济而非权利，这是老生常谈”（Donaldson LJ）；_Iraqi Civilian Litigation v Ministry of Defence_ [2016] UKSC 25; [2016] 1 WLR 2001 (Lord Sumption) [1]：“时效剥夺诉讼人的法庭救济而不消灭其权利，因此英国法院将其归类为程序性的……其基础在于阻止救济与消灭权利之间的区分。”；_Moses v Macferlan_ (1760) 2 Burrow 1005; 97 ER 676 (Lord Mansfield)：“这种衡平法诉讼，为追回款项……不适用于原告支付的款项……例如清偿被时效法阻止的债务……因为在所有这些情况下，被告可以凭良心安稳地保有它，尽管依实在法他被阻止追回。”],
  [注意它一旦作出判决即结束，即“确定”（CPR 40.2, 40.3）。一般见 Zuckerman, _Civil Procedure_ (n 60) 1066–77。正义要求对法律纠纷造成的不确定性设限。诉讼的终局性要求一旦作出判决，争议事项即告终结，仅受上诉约束。判决一旦确定，法院管辖权即告用尽，除特定例外（例如笔误）外，法院不再有权变更或撤销判决：_Taylor v Lawrence_ [2002] EWCA Civ 90 [9]。不满一方适当的救济是上诉，否则便无终局性。],
  [CPR, Part 12。],
  [CPR 70.1。],
  [Wesley Hohfeld, ‘Nature of Stockholders’ Individual Liability for Corporation Debts’ (n 29) 294。比较 Rafal Zakrzewski, _Remedies Reclassified_ (OUP 2005) Ch 5；Smith, _Rights, Wrongs, and Injustices_ (n 26) 9–10, 96–104。],
  [CPR 70.2A(4), s 39 Senior Courts Act 1981。可能构成藐视法庭：CPR 81.4。不过未支付判决债务（对比实际履行命令或禁制令）通常可能不会导致藐视程序：ss 4–5 Debtors Act 1869。],
  [CPR 69, 72, 73。],
  [Hohfeld, ‘Nature’ (n 67) 285, 294。],
  [因此与权力相关：见 Zipursky, ‘Philosophy of Private Law’ (n 12) 632；Zipursky, ‘Civil Recourse, Not Corrective Justice’ (n 12) 720–21；Goldberg and Zipursky, ‘Hohfeldian Analysis’ (n 12)。],
  [Henry Winthrop Ballantine, _Blackstone’s Commentaries (Revised and Abridged)_ (Blackstone Institute 1915)。见 Goldberg, ‘The Constitutional Status of Tort Law’ (n 12) 545–59；Goldberg and Zipursky, _Recognizing Wrongs_ (n 12) 54–55；Smith, _Rights, Wrongs, and Injustices_ (n 26) 177。],
  [讨论见 Ripstein, _Private Wrongs_ (n 9) 276–85。],
  [Goldberg and Zipursky, ‘Civil Recourse Revisited’ (n 12) 363：“侵权责任在某些方面类似于刑事责任。实施持械抢劫并不产生入狱义务；它产生被送入监狱的责任，假定检方能够证明其案件。”；Zipursky, ‘Civil recourse, not corrective justice’ (n 12) 722：“……这种观点使我们承认侵权法与刑法之间的相似性，刑法领域中的法律规范包含严肃的规范力量。施加责任在某些方面类似于施加惩罚。”],
  [Smith, _Rights, Wrongs, and Injustices_ (n 26) 192，阐发其较早论证 Smith, ‘Duties, Liabilities, Damages’ (n 40) 1754：“……正如刑事惩罚所表明的——重要的是，为使法律的信息传达给具体受害人与过错人……”；私法中，损害赔偿可以发挥类似作用，或者至少如果作为责任而非义务施加，便可发挥此作用。],
  [Smith, _Rights, Wrongs, and Injustices_ (n 26) 202。见其 202–6 的论证。],
  [审判后、经审判清算后支付惩罚性损害赔偿的义务，其形式结构确实似乎如此。关于惩罚性损害赔偿见 _Rookes v Barnard_ [1964] AC 1129 (HL)；_Cassell v Broome_ [1972] AC 1027 (HL)；_Kuddus v Chief Constable of Leicesterchire Constabulary_ [2001] UKHL 29, [2002] 2 AC 122；_Whiten v Pilot Insurance_ [2002] 1 SCR 595 (Supreme Court of Canada)；参 _Harris v Digital Pulse Pty Ltd_ [2003] NSWCA 10, (2003) 197 ALR 626。],
  [J Feinberg, ‘The expressive function of punishment’ (1965) 49 The Monist 397。],
  [Goldberg and Zipursky, ‘Torts as Wrongs’ (n 12) 918。],
  [s 50 Senior Courts Act 1981。_Canada v Ritchie Contracting and Supply_ [1919] AC 999, 1005 (Lord Dunedin)；_Redland Bricks v Morris_ [1970] AC 652 (Lord Upjohn)。],
  [s 50 Senior Courts Act。更一般地见 _Shelfer v City of London Electric Lighting Co_ [1895] 1 Ch 287；_Coventry v Lawrence_ [2014] UKSC 13；_Morris-Garner v One Step_ [2018] UKSC 20。],
  [_Slack v Leeds Industrial Cooperative Society Ltd_ [1924] AC 851 (HL)；_Hasham v Zenab_ [1960] AC 316 (PC)；_Oakacre Ltd v Claire Cleaners (Holdings) Ltd_ [1982] Ch 197。],
  [Gardner (n 27)；Steel and Stevens (n 28)。],
  [例如 Joseph Raz, ‘The Rule of Law and its Virtue’ in _The Authority of Law: Essays on Law and Morality_ (OUP 1979)：“只有当法官正确适用法律时，诉讼人才能受法律指引；如果当事项提交裁判时法院不适用法律而基于其他理由行动，那么依据法律指引自己的行动便是徒劳的。人们将被迫猜测法院可能怎么做——但这些猜测将不基于法律，而基于其他考量。”],
  [例如 Peter Birks, ‘Rights, Wrongs, and Remedies’ (2000) 20 OJLS 1。],
  [因此需要约束国家权力，例如“损害原则”及其变体：见 John Stuart Mill, _On Liberty_ (Routledge 1991)；Joseph Raz, _Morality of Freedom_ (OUP 1986) 420–24；Ripstein, _Private Wrongs_ (n 9) 288–95。但在此进一步深入政治哲学将走得太远。],
  [Goldberg and Zipursky, ‘Civil Recourse Defended’ (n 12) 572。],
  [第 3 节：两种霍菲尔德式责任。],
  [Zipursky, ‘Philosophy of Private Law’ (n 12) 633。],
  [Herstein (n 48) 115–17。],
  [Goldberg and Zipursky, ‘Hohfeldian Analysis’ (n 12)。],
  [Zipursky, ‘Philosophy of Private Law’ (n 12) 633；Goldberg and Zipursky, ‘Hohfeldian Analysis’ (n 12)；Goldberg and Zipursky, _Recognizing Wrongs_ (n 12) 29, 98。],
  [Zipursky, ‘Philosophy of Private Law’ (n 12) 633；此点重申于 Goldberg and Zipursky, _Recognizing Wrongs_ (n 12) 29, 98。],
  [Scott Shapiro, _Legality_ (Harvard University Press 2011) 15。另见 HLA Hart, _The Concept of Law_ (2nd edn, OUP 1994) 141–7，区分终局性与可错性；Joseph Raz, _Practical Reasons and Norms_ (OUP 1999) 134–6：“法院有权对人们的法律状况作出权威性确定……法院能够作出有拘束力的决定并不意味着它不会犯错。它意味着其决定即使错误也有拘束力。作为规范的有拘束力适用，意味着即使错误、即使实际上是对规范的错误适用，也有拘束力。”一致地，一般规则是：只要法院命令存续，依该命令支付的款项便不可追回。错误判决在当事人之间具有终局性，直至被上诉法院纠正：_Philips v Bury_ (1694) Skin 447 at 485; 90 ER 198 at 215；_Marriot v Hampton_ (1797) 7 TR 269, 101 ER 969；参 _Moses v Macferlan_ (1760) 2 Burr 1005, 97 ER 676（区别）。讨论见 Charles Mitchell, Stephen Watterson and Paul Mitchell (eds), _Goff & Jones: The Law of Unjust Enrichment_ (9th edn, Sweet & Maxwell 2017) [2–31]–[2–40]。],
  [Herstein (n 48) 112–13。],
  [比较 John Gardner, ‘Torts and Other Wrongs’ (n 45) 58：“若侵权被证明，法院负有对她判给一定数额修复性损害赔偿的法律义务。该法律义务存在，是因为胜诉原告享有修复性（不包括名义上的修复性）损害赔偿的法律权利。原告的权利为法院对侵权人施加新法律义务提供了根据，该法律义务也同样（由法院与法律）以原告的权利为根据。”],
  [Goldberg and Zipursky, ‘Judicial Power and the Law-Equity Distinction’ (n 12) 293。],
  [同上。],
  [s 3(2) Torts (Interference with Goods) Act 1977 列出三种析取的“救济”选项，仅损害赔偿为其一。],
  [s 50 Senior Courts Act (n 81)。见 _Coventry v Lawrence_ (Neuberger MR) [120]：“法院以损害赔偿替代禁制令的权力涉及典型的裁量行使，原则上不应受束缚……”],
  [Goldberg and Zipursky, ‘Judicial Power and the Law-Equity Distinction’ (n 12) 303：“当法院命令实际履行土地买卖合同，或发出妨害禁制令时，严格说来它并非在履行向原告提供民事追偿途径的义务，而是在施行衡平法。”],
  [Goldberg and Zipursky, _Recognizing Wrongs_ (n 12) 59。],
  [Goldberg and Zipursky, ‘Judicial Power and the Law-Equity Distinction’ (n 12) 296；_Recognizing Wrongs_ (n 12) 58–60。],
  [_Co-operative Insurance Society Ltd v Argyll Stores (Holdings) Ltd_ [1998] AC 1 (HL) 9, 11 (Lord Hoffmann)，讨论实际履行。],
  [_Redgrave v Hurd_ (1881) 20 Ch D 1 (CA)。],
  [Section 2(2) Misrepresentation Act 1967。对于非欺诈性虚假陈述，若在考虑一系列因素后“衡平上适当”即可。],
))

#v(0.8em)
#heading(level: 2, outlined: false)[参考文献]
#reflist(
  [Ballantine HW, _Blackstone’s Commentaries (Revised and Abridged)_ (Blackstone Institute 1915)],
  [Barker K, ‘Private Law, Analytical Philosophy and the Modern Value of Wesley Newcomb Hohfeld’ (2018) 38 OJLS 585],
  [Birks P, ‘Rights, Wrongs, and Remedies’ (2000) 20 OJLS 1],
  [Calabresi G and Melamed DA, ‘Property Rules, Liability Rules, and Inalienability: One View of the Cathedral’ (1972) 1089 Harvard Law Review 85],
  [Cane P, _An Introduction to Administrative Law_ (2nd edn, OUP 1992)],
  [Chan K, _The Public-Private Nature of Charity Law_ (Hart 2016)],
  [Clarry D, _The Supervisory Jurisdiction Over Trust Administration_ (OUP 2019)],
  [Craig P, _Administrative Law_ (8th edn, Sweet & Maxwell 2016)],
  [Feinberg J, ‘The Expressive Function of Punishment’ (1965) 49 The Monist 397],
  [Finnis J, ‘Some Professorial Fallacies about Rights’ (1972) 4 Adelaide Law Review 377],
  [Finnis J, _Natural Law and Natural Rights_ (2nd edn, OUP 2011) 199],
  [Gardner J, ‘Torts and Other Wrongs’ (2011) 39 Florida State University Law Review 43],
  [Gardner J, ‘Private Authority in Ripstein’s Private Wrongs’ (2016) 14 Jerusalem Review of Legal Studies 52],
  [Gardner J, _From Personal Life to Private Law_ (OUP 2018)],
  [Gardner J, ‘Damages without Duty’ (2019) 69 University of Toronto Law Journal 412],
  [Goldberg JCP, ‘The Constitutional Status of Tort Law: Due Process and the Right to a Law for the Redress of Wrongs’ (2005) 115 Yale LJ 524],
  [Goldberg JCP and Zipursky BC, ‘Torts as Wrongs’ (2010) 88 Texas Law Review 917],
  [Goldberg JCP and Zipursky BC, ‘Civil Recourse Revisited’ (2011) 39 Florida State University Law Review 341],
  [Goldberg JCP and Zipursky BC, ‘Civil Recourse Defended: A Reply to Posner, Calabresi, Rustad, Chamallas, and Robinette’ (2013) 88 Indiana Law Journal 569],
  [Goldberg JCP and Zipursky BC, ‘From Riggs v Palmer to Shelley v Kraemer: Judicial Power and the Law–Equity Distinction’ in Klimchuk Dennis, Irit Samet and Henry Smith (eds), _Philosophical Foundations of the Law of Equity_ (OUP 2020)],
  [Goldberg JCP and Zipursky BC, _Recognizing Wrongs_ (HUP 2020)],
  [Goldberg JCP and Zipursky BC, ‘Hohfeldian Analysis and the Separation of Rights and Powers’ in Shyam Balganesh, Ted Sichelman and Henry Smith (eds), _Wesley Hohfeld A Century Later_ (CUP 2022)],
  [Goudkamp J, _Tort Law Defences_ (Hart 2013)],
  [Goudkamp J and Mitchell C, ‘Denials and Defences in the Law of Unjust Enrichment’ in Charles Mitchell and William Swadling (eds), _Restatement Third: Restitution and Unjust Enrichment_ (Hart 2013)],
  [Halpin A, ‘The Concept of a Legal Power’ (1996) 16 OJLS 129],
  [Halpin A, ‘Rights, Duties, Liabilities, and Hohfeld’ (2007) 13 Legal Theory 23],
  [Hart HLA, ‘Legal Rights’ in _Essays on Bentham_ (Clarendon Press 1982)],
  [Hart HLA, _The Concept of Law_ (2nd edn, OUP 1994)],
  [Herstein O, ‘How Tort Law Empowers’ (2015) 65 University of Toronto Law Journal 99],
  [Hohfeld WN, ‘Nature of Stockholders’ Individual Liability for Corporation Debts’ (1909) IX Columbia Law Review 285],
  [Hohfeld WN, ‘Some Fundamental Legal Conceptions as Applied in Judicial Reasoning’ (1913) 23 Yale Law Journal 16],
  [Law Commission, _Privity of Contract_ (Report No 242, 1996)],
  [Liau T, ‘Standing in Private Law’ (DPhil thesis, University of Oxford 2020)],
  [Liau T, ‘Privity: Rights, Standing, and the Road Not Taken’ (2021) 41 OJLS 803],
  [Katz L and Shapiro M, ‘The Role of Plaintiffs in Private Law Institutions’ in Harris Psarras and Sandy Steel (eds), _Private Law and Practical Reason: John Gardner’s Private Law Theory_ (forthcoming 2023)],
  [Kincaid P, ‘Third Parties: Rationalising a Right to Sue’ (1989) 48 CLJ 243],
  [McBride N, _Humanity of Private Law_ (Hart 2019)],
  [McFarlane B, _The Structure of Property Law_ (Hart 2008)],
  [Miles J, ‘Standing in a Multi-Layered Constitution’ in N Bamforth and P Leyland (eds), _Public Law in a Multi-Layered Constitution_ (Hart 2003)],
  [Mill JS, _On Liberty_ (Routledge 1991)],
  [Mitchell C, Watterson S and Mitchell P (eds), _Goff & Jones: The Law of Unjust Enrichment_ (9th edn, Sweet & Maxwell 2017)],
  [Nolan D and Robertson A, ‘Rights and Private Law’ in Donal Nolan and Andrew Robertson (eds), _Rights and Private Law_ (Hart 2011)],
  [Nozick R, _Anarchy, State and Utopia_ (Basic Books 2013)],
  [Oman N, ‘Why there is no duty to pay damages: powers, duties, and private law’ (2011) 39 Florida State University Law Review 138],
  [Penner J and Quek K, ‘The Law’s Remedial Norms’ (2016) 28 Singapore Academy of Law Journal 768],
  [Raz J, ‘Voluntary Obligations and Normative Powers’ (1972) 46 Proceedings of the Aristotelian Society, Supplementary Volumes 79],
  [Raz J, ‘The Rule of Law and its Virtue’ in _The Authority of Law: Essays on Law and Morality_ (OUP 1979)],
  [Raz J, _Morality of Freedom_ (OUP 1986)],
  [Raz J, _Practical Reasons and Norms_ (OUP 1999)],
  [Raz J, ‘Normative Powers (Revised)’ (2019) Oxford Legal Studies Research Paper No. 36/2019 https://ssrn.com/abstract=3379368],
  [Ripstein A, _Private Wrongs_ (Harvard University Press 2016)],
  [Ripstein A, ‘Private Authority and the Role of Rights: A Reply’ (2016) 14 Jerusalem Review of Legal Studies 64],
  [Shapiro S, _Legality_ (Harvard University Press 2011)],
  [Smith SA, ‘Why courts make orders (and what this tells us about damages)’ (2011) 64 Current Legal Problems 51],
  [Smith SA, ‘Duties, Liabilities, and Damages’ (2012) 125 Harvard Law Review 1727],
  [Smith SA, ‘A Duty to Make Restitution’ (2013) 26 Canadian Journal of Law and Jurisprudence 157],
  [Smith SA, ‘Remedies for Breach of Contract: One Principle or Two?’ in G Klass, G Letsas and P Saprai (eds), _Philosophical Foundations of Contract Law_ (OUP 2014)],
  [Smith SA, _Rights, Wrongs, and Injustices_ (OUP 2019)],
  [Steel S and Stevens R, ‘The Secondary Legal Duty to Pay Damages’ (2020) 136 LQR 283],
  [Stevens R, _Torts and Rights_ (OUP 2007)],
  [Stevens R, ‘The Unjust Enrichment Disaster’ (2018) 134 LQR 574],
  [Stevens R and McFarlane B, ‘The Nature of Equitable Property’ (2010) 4 Journal of Equity 1],
  [Tilbury M, ‘Remedy as Right’ in _Structure and Justification in Private Law_ (Hart 2008) 425],
  [Weinrib EJ, _The Idea of Private Law_ (OUP 1995)],
  [Zakrzewski R, _Remedies Reclassified_ (OUP 2005)],
  [Zipursky BC, ‘Rights, Wrongs, and Recourse in the Law of Torts’ (1998) 51 Vanderbilt Law Review 1],
  [Zipursky BC, ‘Civil Recourse, Not Corrective Justice’ (2003) 91 Georgetown Law Journal 695],
  [Zipursky BC, ‘Philosophy of Private Law’ in Coleman, Kenneth and Shapiro (eds), _The Oxford Handbook of Jurisprudence and Philosophy of Law_ (OUP 2004)],
  [Zipursky BC, ‘Substantive Standing, Civil Recourse, and Corrective Justice’ (2011) 39 Florida State University Law Review 299],
  [Zipursky BC, ‘Civil Recourse Theory’ in Andrew Gold, John CP Goldberg, Daniel Kelly, Emily Sherwin and Henry Smith (eds), _The Oxford Handbook of the New Private Law_ (OUP 2020)],
  [Zuckerman A, _Zuckerman on Civil Procedure: Principles of Practice_ (3rd edn, Sweet & Maxwell 2013)],
)

#v(0.5em)
#heading(level: 2, outlined: false)[判例]
#reflist(
  [_Bartlett v Barclays Bank (No 2)_ [1980] 2 WLR 430 (Ch) 452],
  [_Beswick v Beswick_ [1968] AC 58 (HL) 73],
  [_Blake v Midland Railway_ (1852) 18 QB 93],
  [_Canada v Ritchie Contracting and Supply_ [1919] AC 999],
  [_Carroll v Toronto-Dominion Bank_ 2021 ONCA 38],
  [_Co-operative Insurance Society Ltd v Argyll Stores (Holdings) Ltd_ [1998] AC 1 (HL) 9],
  [_Coulthard v Disco Mix Club Ltd_ [2000] 1 WLR 707 (Ch) 734],
  [_Coventry v Lawrence_ [2014] UKSC 13],
  [_Davies v Powell Duffryn Associated Collieries_ [1942] AC 601 (HL)],
  [_Do Carmo v Ford Excavations Pty Ltd_ [1984] HCA 17; (1984) 154 CLR 234 (HCA)],
  [_Donoghue v Stevenson_ [1932] 1 AC 562 (HL)],
  [_Farrow v Mayes_ (1852) 18 QB 516, 118 ER 195; _In Re Smith_ (1888) 20 QBD 321 (CA)],
  [_Harris v Digital Pulse Pty Ltd_ [2003] NSWCA 10, (2003) 197 ALR 626],
  [_Hasham v Zenab_ [1960] AC 316 (PC); _Oakacre Ltd v Claire Cleaners (Holdings) Ltd_ [1982] Ch 197],
  [_In Re Wrightson_ [1908] 1 Ch 789],
  [_Iraqi Civilian Litigation v Ministry of Defence_ [2016] UKSC 25; [2016] 1 WLR 2001],
  [_Kuddus v Chief Constable of Leicesterchire Constabulary_ [2001] UKHL 29, [2002] 2 AC 122],
  [_Letang v Cooper_ [1965] 1 QB 232 (CA)],
  [_Lord Sudeley v Attorney General_ [1896] 1 QB 354 (CA)],
  [_Marriot v Hampton_ (1797) 7 TR 269],
  [_Morris-Garner v One Step_ [2018] UKSC 20],
  [_Moses v Macferlan_ (1760) 2 Burrow 1005; 97 ER 676],
  [_O’Connor v Isaacs_ [1956] 2 QB 288 (CA). Cf _Isaacs v Robertson_ [1985] AC 97 (PC)],
  [_Owners of Cargo Laden on Board the Albacruz v Owners of the Albazero (The Albazero)_ [1977] AC 774 (HL)],
  [_Philips v Bury_ (1694) Skin 447 at 485; 90 ER 198],
  [_R v Inland Revenue Commissioners, ex parte National Federation of Self-Employed and Small Businesses Ltd_ [1982] AC 617 (HL)],
  [_R v Somerset County Council and ARC Southern Limited_ [1998] Env LR 111],
  [_Re Stevens_ [1897] 1 Ch 422 (Ch) 432],
  [_Redgrave v Hurd_ (1881) 20 Ch D 1 (CA)],
  [_Redland Bricks v Morris_ [1970] AC 652],
  [_Ronex Properties Ltd v John Laing Construction Ltd_ [1983] QB 398 (CA)],
  [_Rookes v Barnard_ [1964] AC 1129 (HL); _Cassell v Broome_ [1972] AC 1027 (HL)],
  [_Seward v Vera Cruz_ (1884) 10 App Cas 59 (HL)],
  [_Shelfer v City of London Electric Lighting Co_ [1895] 1 Ch 287],
  [_Sir Richard Newdigate v Davy_ (1701) 1 Lord Raymond 742; 91 ER 1397],
  [_Slack v Leeds Industrial Cooperative Society Ltd_ [1924] AC 851 (HL)],
  [_Taylor v Lawrence_ [2002] EWCA Civ 90],
  [_Test Claimants in the FII Group Litigation v Revenue and Customs Commissioners_ [2020] UKSC 47, [2020] 3 WLR 1369],
  [_Whiten v Pilot Insurance_ [2002] 1 SCR 595 (Supreme Court of Canada)],
  [_Wilson v Ray_ (1839) 10 Ad & El 82, 113 ER 32],
)
