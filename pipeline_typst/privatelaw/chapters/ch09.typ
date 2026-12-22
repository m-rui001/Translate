#import "../template.typ": *

#ch-title[第 9 章　身体隐私与身体完整]
#chapinfo[吉万·哈里哈兰（Jeevan Hariharan）#h(0.15em)#super[∗]]
#block(width: 100%, above: 0.2em, below: 1.2em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  #set text(size: 8.8pt, fill: rgb("#444444"))
  ∗ 笔者感谢“私法理论的新方向”会议的组织者与参与者。尤其感谢担任笔者专场评论人的尼克·麦克布赖德，以及 Martin Fischer、Christopher Mills、Charles Mitchell、Prince Saprai、Ohad Somech、Anna Stelle 与 Beth Valentine 的敏锐评论。对于本文早期版本的反馈及相关观念的讨论，笔者感谢 Matthew Barry、Thomas Bennett、Isra Black、Conor Crummey、David Foster、Rory Kelly、George Letsas、Paul Mitchell、Aarushi Sahore 与 Yubo Wang。最后，本章受益于匿名评审人提出的许多有益评论与建议。
]

== 1. 引言

鉴于英国有那么多澳大拉西亚律师，再听一个澳大利亚人讲述那边制度如何运作的故事必定令人厌烦。当然，这从未阻止我发表意见。因此，本章从悉尼大学开始：那里的本科学位过去（现在仍然）在结构上与英国有所不同。在那里，侵权法是第一门实体法课程，靠近通常五到六年联合学位学习的开端。就像我现在在伦敦大学学院为更世故的二年级学生辅导的侵权法课程一样，学生先学习侵害人身，然后课程大部分时间花在过失及其他主题上。然而，至少对我而言，如此早学习侵害的整体效果是：直到最近我才批判性思考殴击、袭击与非法监禁。这些侵权就像莎士比亚的《仲夏夜之梦》；是受教育早期学习、当然未被遗忘的东西，但也没有像后来遇到的悲剧那样受到同等拷问。#super[1]

在本篇论文中，我想通过停下来更多思考侵害人身，特别是殴击侵权，来纠正这一缺陷。如我们所学的，殴击保护我们的一项根本利益：身体完整。#super[2] 此外，据说它以强有力的方式保护之，因为即使对某人身体最轻微的接触也足以触发该侵权。#super[3] 用戈夫（Goff）LJ 在 _Collins v Wilcock_ 案中引用的布莱克斯通的话说：“法律无法在不同程度的暴力之间划界，因此完全禁止其第一阶段也是最低阶段。”#super[4] 然而，几乎从未被质疑的是，为何身体干涉的“第一阶段也是最低阶段”必须涉及对某人身体的接触。#super[5] 笔者认为，我们未能问这个问题，是因为我们往往没有足够深入思考“身体完整”概念。当我们恰当地这样做时，正如笔者下文将解释的，身体完整呈现为一个超越“单纯接触”的丰富观念。事实上，以更审慎方式思考身体完整，对关于隐私概念以及我们隐私的某些方面应如何受法律保护的更广泛辩论具有重要意涵。

读者会知道，隐私近年来一直是英国侵权法最具活力的领域之一。该法域法院在《1998 年人权法》（HRA）影响下，著名地把泄露秘密发展为一个新的独立侵权：滥用私人信息（MOPI）。#super[6] 与传统泄露秘密及数据保护立法一起，英国法原则上如今保护个人对其个人信息的控制；这常被描述为“信息隐私”。#super[7] 然而仍然存在的一个重要问题是，英国法是否也充分保护个人隐私的其他方面——特别是“身体隐私”，它关涉对个人独处或个人空间的侵入。#super[8] 一种观点认为，MOPI 框架足够宽广，可以同时保护信息隐私与身体隐私。但正如笔者将在本章表明的，该观点没有恰当考虑身体隐私与信息隐私之间的概念差异。增强对身体完整的理解是理解这一差异的关键，也把我们指向新颖但更稳健的方向：身体隐私应通过侵入侵权来保护。

笔者讨论的其余部分分为三部分。第 2 节更详细解释笔者寻求解决的隐私法问题，即 MOPI 侵权在保护身体隐私方面的充分性。对该问题的讨论受到限制，因为没有充分关注身体隐私与信息隐私是否或在何种方式上具有不同规范基础。第 3 节是本章核心。在此笔者解构身体完整，论证恰当理解时，该概念的基础是我们作为个人而非任何其他人控制自己的身体。这种控制当然可能被未经授权的接触损害，但也可能被其他活动削弱，包括未经同意观看、聆听或感知个人。在第 4 节，笔者解释这种对身体完整的理解如何帮助我们领会身体隐私与信息隐私在概念上如何不同，并为通过侵入而非 MOPI 追求全面身体隐私保护的进一步工作奠定基础。

== 2. MOPI 与英国法中对身体隐私的保护

自其作为一种新泄露秘密形式诞生以来，MOPI 显然聚焦于关于主体的信息。#super[9] 在首次承认 MOPI 的奠基性判决 _Campbell v MGN_ 中，上议院所有法官似乎都接受该诉讼要求传播私人信息。#super[10] 这样做时，法院没有就英国法在多大程度上保护不涉及信息披露的隐私侵犯表明立场。尼科尔斯（Nicholls）勋爵在这一点上最清楚。在澄清 MOPI 保护隐私之程度的一个重要段落中，他说：

#quote-block[
  就个人而言，这一侵权无论标签如何，都提供对个人隐私某一方面的尊重。这是该诉因背后的价值。个人隐私可以以不涉及信息公布的方式被侵犯。裸身搜查就是一例。英国普通法迄今发展所保护的其他隐私侵犯形式的程度，不是本案出现的问题。它不出现，是因为尽管坎贝尔小姐的普通法请求被更宽泛地诉请，但在整个法庭上完全以泄露秘密为基础提出，即《镜报》对私人信息的不当公布。#super[11]
]

这一段所体现的核心观念——MOPI（至少在其最初表述中）只保护个人隐私的“一个方面”——立即引出进一步问题。个人隐私还有哪些方面？这些隐私方面如何（如果可能）受到保护？尼科尔斯勋爵也许可以理解地不愿超出提供一个不涉及信息披露的隐私侵犯例子（例如裸身搜查）之外。#super[12] 英国法是否全面保护隐私这一更广泛问题的答案并非解决坎贝尔请求所必需，而提供穷尽隐私定义的困难已有充分记录。#super[13]

然而，学术评论者尤其自 _Campbell_ 以来的岁月里，已寻求处理这些更根本问题。在英国语境中，最具影响力的解释来自妮可·莫勒姆（Nicole Moreham）。#super[14] 莫勒姆提供了一种全面的个人隐私理论，然后用该理论对隐私保护空白及如何填补提出主张。近来，保罗·拉格（Paul Wragg）批评了莫勒姆进路的某些核心信条，并转而提出自己对 MOPI 框架充分性的看法。#super[15] 在下文中，笔者考察这些进路，并解释为何需要更深入分析我们隐私不同方面为何重要。

=== 2.1 莫勒姆的隐私解释与英国法的充分性

在一系列重要著作中，莫勒姆发展了一种隐私解释，它（像许多其他隐私理论一样）有两个相互关联的维度：第一，定义维度，阐明隐私意味什么；第二，规范维度，解释隐私为何重要。

在定义维度上，莫勒姆的总括主张是隐私是一种“期望的‘不可接近’”（desired inaccess）状态。#super[16] 按此观点，当接近我们符合我们意愿时，我们便拥有隐私。对莫勒姆而言，有两种“接近”某人的方式，相应地有个人隐私的两个组成部分。#super[17] 第一是信息接近，包括收集、储存和传播关于某人的信息。#super[18] 当这种接近违背主体意愿发生时，就是对其“信息隐私”的侵犯。#super[19] 第二是身体接近，关涉对某人身体自我的感官接近。#super[20] 如果某人违背意愿被观看、聆听或以其他方式感知，就是对其“身体隐私”的侵犯。#super[21] 对莫勒姆而言，违背意愿拍摄/录制某人，或向他人传播此类照片/录音，也是身体隐私侵犯。#super[22]

至于规范维度，莫勒姆识别了个人拥有“期望的不可接近”所服务的各种价值。#super[23] 特别是，莫勒姆论证隐私建立在尊重以下价值之上：（1）尊严——侵犯某人隐私就是把人当作他人目的的手段；#super[24] 以及（2）自主——隐私使个人能够决定他人对自己的接近，给他们空间“做自己”并按照自己的原则与观念行动。#super[25]

采用这一理论框架，莫勒姆分析英国法当前的隐私保护。在她看来，信息隐私得到良好保护。#super[26] 英国法通过传统泄露秘密诉讼与 MOPI 涵盖不受欢迎的私人信息披露。此外，此类信息的获取与储存可通过近来对泄露秘密的扩展提起诉讼#super[27]（这些扩展也开始缓慢出现在 MOPI 语境中）。#super[28]

相比之下，身体隐私只得到部分保护。#super[29] 莫勒姆论证泄露秘密与 MOPI 充分保护免受不受欢迎的照片或其他录音披露。但在保护不涉及披露的身体隐私侵犯方面存在空白，即观看、聆听或以其他方式感知某人，或拍摄/录制某人但不传播图像的行为。对莫勒姆而言，这一空白可通过普通法发展 MOPI 填补。#super[30] 所需只是法院明确承认私人信息的获取与储存是可诉的 MOPI。#super[31] 对莫勒姆而言，法院最终“完全放弃信息语言”并塑造全面身体隐私侵权只再进一步。#super[32]

如下文将见，笔者本章最终采用的身体隐私解释深受莫勒姆定义影响，并与她进路有重要相似。然而她的理论留下重要开放问题，尤其关于身体隐私与信息隐私的区分。在讨论这些概念区别时，莫勒姆说身体隐私与信息隐私有时重叠，但两者关键区别在于并非所有隐私侵犯都可化约为信息术语。#super[33] 例如在某些情境中，租客淋浴时被房东通过隐藏摄像头观看，莫勒姆认为主体对行为人行为的反对“主要是身体性的”，而非关切任何获得的信息。#super[34]

莫勒姆关于主体“反对”在身体隐私与信息隐私侵犯中不同的主张引人注目，因为它提示（笔者认为正确地）存在某种规范上显著的东西划出两个概念。然而在解释隐私保护的理据时，莫勒姆本人似乎并未据此区分身体隐私与信息隐私。尽管设想了某些价值在特定案件中更强烈显现，#super[35] 却没有主张身体隐私与信息隐私因不同理由而重要，或身体与信息干涉以不同方式影响主体。相反，莫勒姆强调同样价值（尤其尊严与自主）牵涉于所有隐私侵犯。#super[36]

这种关于主体在身体与信息案件中的关切是否以及为何不同之不确定性，对莫勒姆关于英国法身体隐私保护的结论有重要后果。莫勒姆论证就披露而言身体隐私受到 MOPI 与泄露秘密充分保护，这与信息隐私和身体隐私是不同概念的观念有些不协调。如果涉及亲密图像披露的身体隐私侵犯在概念上不同于主体主要关切为信息性的图像披露，就很难看出以信息为基础的诉讼如何直接保护两者。也许更恰当、更符合莫勒姆理论框架的说法是：MOPI 与泄露秘密为涉及图像或录音披露的身体隐私侵犯提供某种“剩余”或“附带”保护。这些诉讼主要旨在补救未经授权的信息披露，但这样做时，它们在主体主要关切为感官性的某些案件中保护个人。

同样论点有力适用于不涉及披露的身体隐私侵犯，莫勒姆论证她所识别的空白可通过发展 MOPI 填补。身体隐私与信息隐私服务同样底层尊严与自主价值这一事实，被莫勒姆用来支持 MOPI 框架的适应性。#super[37] 然而同样很难看出此论证如何与身体隐私和信息隐私不同的核心主张互动。除非 MOPI 被完全掏空其信息约束——该约束对侵权发展方式如此核心以至于成为名称的一部分——它保护身体隐私的方式至多是附带的。

=== 2.2 拉格对身体/信息区分的批评与当前辩论的约束

在近期一篇文章中，拉格沿相当不同路线对莫勒姆模型提出引人入胜的批评。#super[38] 拉格更广泛地瞄准区分身体隐私与信息隐私的尝试，不仅在莫勒姆解释中，也在以类似方式划分隐私的各种其他模型中。这包括长期存在的美国法理，其中承认独立的隐私侵权，针对“公开披露关于原告的令人尴尬的私人事实”以及“侵入原告的独处或隐居，或侵入其私人事务”。#super[39]

拉格批评的关键在于身体隐私与信息隐私实际上并非不同。相反，据说身体隐私与信息隐私“概念上不可分离”#super[40] 或“占据相同概念空间”。#super[41] 在他看来，所有隐私侵犯中都存在身体与信息成分，这意味着认为“在身体隐私请求中信息隐私不受影响”是错误的。#super[42] 为说明，拉格回到房东通过隐藏摄像头观看租客淋浴的例子，莫勒姆将其识别为典型身体隐私案件，因为隐私侵犯不能化约为信息术语。#super[43] 在此情境中，拉格论证隐私侵犯有身体成分，但“对她信息隐私的攻击在背景中显得巨大”。#super[44] 这是因为侵入者获得关于租客的“感官数据”，至少在侵犯期间获得关于其身体尺寸与行为的信息。#super[45]

拉格通过强调两者服务相同价值来支持身体与信息隐私概念不可分离的主张。与莫勒姆解释的规范维度有些类似，拉格识别隐私一般所服务的一系列价值，包括人格、尊严、自由、控制、个体性，尤其自主。#super[46] 重要的是，在拉格看来，身体隐私与信息隐私以同样方式使自主显现。在每种情况下，隐私都使个人控制“关于其人格与身体外观何者被知晓和可被知晓，尤其涉及隐藏于一般视野之外的要素”。#super[47]

对拉格而言，身体与信息隐私不可分离的实际结果是，在英国法中实现全面隐私保护无需重大法律发展。#super[48] 相反，拉格论证成熟的 MOPI 法理足够动态以涵盖身体隐私（他称之为“仅侵入”）请求。正如拉格指出，英国法院在 MOPI 案件中日益纳入侵入概念。#super[49] 尽管诉讼仍有信息约束，法官考虑被告行为的侵入性质，尤其在 MOPI 分析初始阶段——涉及确定原告对所涉信息是否有合理隐私期待。#super[50] 在拉格看来，剩下只需法院承认现有 MOPI 框架适用于“侵入主导”的请求，即隐私侵犯有强烈身体而非信息维度。#super[51]

可以观察到，最终结果尽管拉格在身体与信息隐私划分上采取与莫勒姆不同理论立场，就英国法而言两者最终走到相似位置。对拉格与莫勒姆一样，MOPI 框架（伴随渐进司法发展）足够宽广以全面保护隐私。如果说有什么不同，拉格的论证表面看来似乎建立在更概念稳健基础上，因为身体与信息隐私并未被呈现为分析上不同的观念。对他而言，MOPI 框架保护两者的适应性来自整个身体与信息隐私区分是虚幻的。

尽管拉格解释挑衅且引人信服，他关于身体与信息隐私不可分割的核心理论主张最终不能令人信服。就目前目的而言，最应指出的要点是：拉格关于身体与信息隐私“概念上不可分离”#super[52] 的总括主张与其对这些观念的实际讨论之间存在不匹配。

在其分析中，拉格继续使用身体隐私（或侵入）与信息隐私术语。因此分析淋浴摄像头例子时，拉格说存在侵入但信息隐私“显得巨大”。#super[53] 另一处他说所有情况下都存在身体与信息隐私，但“只有焦点改变”。#super[54] 在阐释 MOPI 框架适应性时，拉格清楚区分“信息主导”、“侵入主导”和“混合侵入与信息”隐私请求。#super[55] 放在一起，拉格似乎在讨论中始终承认身体隐私与信息隐私实际上是不同东西，尽管他认为所有隐私干涉都涉及对两者的干涉。但如果如此，我们不应把拉格论证理解为身体与信息隐私在指同一概念意义上“概念上不可分离”。相反，他是在概念不可分离主张的伪装下提出不同主张：身体与信息隐私以某种方式成为每次隐私干涉的不同维度，同时受影响，且两者服务完全相同价值。

这留给我们的是：莫勒姆与拉格实际上都理解身体隐私与信息隐私是个人隐私的不同方面，它们在两者服务相同价值的意义上被连接起来。然而重要的是，在各自文章中，无论莫勒姆还是拉格都未深入探究身体隐私与信息隐私是否可能因根本不同理由而重要。笔者认为，正是因为我们缺乏关于身体隐私与信息隐私为何重要的强规范解释，我们才在阐明两者边界时遇到困难，并因此固定于 MOPI 框架。

在下文中，笔者论证身体完整概念是这一分析中缺失的拼图。更深入理解该观念使我们能领会身体隐私是什么，以及它如何不同于信息隐私。该分析也把我们在英国法方面指向一个新而迷人的方向。

== 3. 身体完整概念

=== 3.1 一个显著却分析不足的概念

身体完整，有时也称身体完好、身体安全或身体不可侵犯性，#super[56] 出现在哲学与法律话语各处。#super[57] 在道德与政治哲学中，身体完整被朱迪思·贾维斯·汤姆森等有影响力理论家用来解释为何外科医生未经同意杀死健康年轻人以将其器官移植给五名患者不可接受。汤姆森说，“因为年轻人有利益——特别是生命与身体完整的利益……外科医生不得手术”。#super[58] 对玛莎·努斯鲍姆而言，身体完整是体面政治制度必须保障的十项“核心能力”之一，以使人们“能够追求有尊严且最低限度繁荣的生活”。#super[59] 努斯鲍姆在此语境中把身体完整描述为“能够自由地从一地移动到另一地；免受暴力袭击，包括性侵犯与家庭暴力；有获得性满足的机会，并在生殖事务上有选择”。#super[60]

作为法律概念，身体完整出现在一系列领域，包括人权法、#super[61] 刑法、#super[62] 以及某些宪法语境。#super[63] 然而在英国法中，身体完整最显著地出现在侵权法中，#super[64] 笔者最感兴趣的是该领域对该术语的使用。如上文引言所暗示，该术语在侵权中的主要用法是描述殴击所保护的利益。在 _Parkinson v St James NHS Trust_ 案中，黑尔（Hale）LJ 观察到：“身体完整权是侵权法保护的第一项也是最重要的利益”。#super[65] 为此命题，她引用侵权法教科书《克拉克与林塞尔论侵权法》，其当前版本重申法律赋予精神上有能力的成年人“绝对的身体完整权”。#super[66] 还援引了 _Collins v Wilcock_ 案中关于殴击的经典陈述，戈夫 LJ 说：“根本原则，明白且无可争辩，是每个人的身体不可侵犯”，因此即使对他人“最轻微接触”也可能构成殴击。#super[67]

尽管在哲学与法律讨论中广泛使用，身体完整却显著地理论化不足，很难完整理解该概念。#super[68] 身体完整在汤姆森著作中没有具体定义，且它如何融入其更广泛权利理论存在不确定性。#super[69] 努斯鲍姆也没有提供身体完整本身的定义，而是提供一份尊重身体完整及为何有价值的例子清单。#super[70]

在法律语境中，尤其看侵权法，也有类似困难。在少数关于身体完整的详细法律讨论之一中，乔纳森·赫林与杰西·沃尔指出：“提及该概念的判例相互矛盾，很难找到该概念的任何确定法律定义。”#super[71] 反思上述常被重复的命题——殴击保护个人对身体完整的根本利益，以及即使最轻微接触某人身体也可能构成殴击——就能清楚看到这一点。这些陈述隐含如下观念：存在一个被广泛理解的身体完整概念，而且接触或触碰以某种方式界定对利益干涉的外围界限。但这没有给我们任何关于该概念是什么的感觉，也没有证成为何触碰不止是可能构成对身体完整干涉的一个例子。重要的是，还假定“触碰”身体本身是一个清晰观念。现代殴击法描绘更复杂图景，因为对于暴露于光或烟等物质是否足以触发侵权仍有不确定性。#super[72]

通过日常语言透镜接近身体完整在一定程度上能帮助我们把握底层概念，但这一策略也走不了太远。从“身体”一词开始，人们可能认为这是无争议观念，我们的身体容易识别为具有清晰边界的物理、个体化实体。#super[73] 困难在于，当身体完整被指为根本人类利益时，不清楚“身体”是否如此理解。如果一个人的助听器或轮椅被故意触碰或篡改，多数人会认为其身体完整受到干涉。#super[74] 但这很难与如下观念协调：在“身体完整”一词中，“身体”仅指被一个人的皮肤和肉体所包围之物。

“完整”一词增加进一步复杂性。词源上，“完整”（integrity）源自拉丁语 integritās，意为整体、完全、完备、纯净。#super[75]《牛津英语词典》把“完整”定义为“没有任何部分或要素被取走或缺失的状态；未分裂或未断裂的状态；物质上的整体、完备、整体”。#super[76] 采用这一定义，可能采取狭窄字面进路，论证一个人的身体“完整”指其身体实际上的整体或未断裂。#super[77] 按此观点，当身体一部分被切断、折断、穿孔或可能受伤时，个人身体完整受到干涉。但如果接受这一解释，说一个人身体完整可被“最轻微”触碰干涉便毫无意义。相反，当人们说身体完整被触碰干涉时，“完整”一词似乎明显以非字面、隐喻方式使用，根据这种方式，即使最微小身体接触也可使一个人的身体不那么“完备”、“整体”或“整合”。

这一关于身体完整概念通常用法的简短概述留下相当不满意的处境，尤其在试图弄清身体完整在侵权法中意味什么时。一方面，我们被告知身体完整是我们拥有的最重要利益之一，并受到殴击强有力保护。然而，除了提出其似乎受影响的例子外，很难定位身体完整意味什么。拆解构成该术语的成分，显然“身体”与“完整”都以精致、非字面方式指称。但最终，我们仍缺乏对身体完整意味什么完整感觉，或对其被牵涉情形的全面解释。

=== 3.2 身体完整作为身体控制

笔者认为有前进之路，灵感来自一个不太可能的来源。近年来出现一波康德传统侵权法学术，拒绝上述关于殴击的传统解释的一个重要方面，即正确理解该侵权是保护个人对身体完整的利益。这一立场最清晰呈现来自阿瑟·里普斯坦与艾伦·比弗，他们两人尽管方式略有不同，都批评侵权法是实现某些目的的工具观念，转而将其概念化为康德道德哲学的外化。#super[78] 笔者并不赞同里普斯坦或比弗解释中宏伟统一的侵权图景。#super[79] 然而笔者认为他们的工作产生一个重要洞见，能帮助我们阐明身体完整意味什么。

根据里普斯坦，所有侵权法背后的组织原则是基本“道德观念：没有人掌管另一个人”。#super[80] 由个人而非任何其他人决定其追求的目的。对里普斯坦而言，“你的身体和财产正是你决定追求什么目的时所使用的东西。你除了用身体什么也做不了；你能做或完成什么取决于你有权使用的其他东西。”#super[81] 由此推出没有其他人掌管你的身体或财产——除你之外无人能决定你的身体或财产用于追求什么目的。#super[82] 对针对身体或财产的故意侵权，里普斯坦解释为涉及被告未经授权使用原告身体或财产。#super[83] 因此在殴击案中，D 未经 C 授权触碰 C，涉及使用只有 C 掌管的某物（C 的身体）。#super[84]

比弗经由略不同路径就殴击得出类似结论。他把殴击定义为“对他人故意且未经同意的触碰”，并论证身体完整显然不是该侵权背后的核心概念。#super[85] 这是因为单纯触碰即可构成殴击，而在没有伤害的此类案件中，比弗认为说某人身体完整性受威胁是误导的。#super[86] 基于上述讨论，我们可以注意到已有理由怀疑比弗此处的论证——他对身体完整的否认建立在字面解释上，未考虑“完整”在此语境中以隐喻方式运作。#super[87] 尽管如此，基于此拒绝身体完整后，比弗说更好理解殴击是它保护“一个人控制使用自己身体的权利”。#super[88] 像里普斯坦一样，其背后观念是每个人的身体属于自己，只有个人拥有“选择其身体用于何种目的的权力”。#super[89]

这些康德式解释尽管因简洁而吸引人，却不能充分解释殴击侵权。正如斯科特·赫绍维茨有力论证的，尤其批评里普斯坦立场，核心困难在于侵权法观念认为未经授权使用某人身体（或至少任何触碰）即不法。#super[90] 赫绍维茨指出，有各种情境中某人身体未经授权被触碰，在侵权法中显然并非不法。这包括我们日常生活中（至少疫情前生活）所受的一系列接触，例如在拥挤公交车上推挤。

人们容易论证推挤及其他案件可通过我们说通过默示同意授权此接触而纳入里普斯坦与比弗解释。#super[91] 但同意，无论默示或明示，显然不能说明全部。用乔治·莱察斯提出的例子，拥挤公交车上举着“我不同意被触碰”牌子的乘客并不因此使所有推挤都不被允许。#super[92] 事实上，法院反复强调除同意外还有其他因素使某些触碰成为殴击——在一些案件中，法院聚焦被告行为的“敌意”；#super[93] 在另一些案件中，关键点是触碰在“日常生活通常行为”中是否不可接受。#super[94]

正如赫绍维茨解释的，里普斯坦进路不能解释殴击这些基本特征的原因（同样论点也适用于比弗立场）在于依赖如下观念：整个侵权可由“没有人掌管另一个人”这一宏大原则支持。采取这一进路，“里普斯坦明确拒绝如下观念：侵权法赋予我们的权利可由这些权利所服务的利益来解释。事实上，他否认侵权规则反映协调竞争利益的努力”。#super[95] 恰当理解，利益先于侵权法承认的制度性权利。#super[96] 在承认侵权时，法官正在决定我们的哪些利益值得保护，并正在从事将这些利益与他人（私人与公共）利益相权衡的复杂过程。#super[97]

因此，未经授权他人不得使用你身体的原则作为殴击侵权的单一概括并不令人信服。同时，里普斯坦与比弗围绕殴击的思考能以重要方式协助我们。笔者想提出——尽管这显然与他们更广泛解释不相容——比弗与里普斯坦的进路有助于阐明我们作为个人拥有的一项重要利益，即我们通常所称的“身体完整”。

按此观点，身体完整关乎我们掌管自己的身体；它是我们作为个人对使用我们身体的目的享有排他发言权的利益。#super[98] 反过来，身体完整受干涉，就是身体被用于他人目的。这一观念很好地把握了我们在哲学与法律话语中使用身体完整一词的方式。尤其，它击中“完整”在此语境中运作的隐喻方式，识别出医生未经同意移植某人器官以及人遭遇轻微不想要的接触时通常关涉什么。在这些及其他案件中，关切是个人对其身体的控制正被损害；其身体正被用于他人目的。

=== 3.3 超出“触碰身体”的身体完整干涉

这一身体完整进路拥有把握更复杂情境的资源。讨论早先笔者指出，存在如篡改轮椅等情境，多数人会认为干涉身体完整，即使字面理解的“身体”未被触碰。这些不是里普斯坦或比弗在专门侵权法讨论中考虑的事实模式，但里普斯坦在其他关于康德《法权论》的工作中设想这一点。#super[99] 在那里，里普斯坦详述其对身体权利的理解，论证当你使用或实际占有身体之外的东西时，对这些东西的干涉可构成对身体干涉。#super[100] 对里普斯坦而言，这解释了为何触碰某人穿着的衣服是身体干涉，而未穿时则不是。他把类似逻辑适用于对假肢或轮椅的干涉。当它们在使用时，干涉肢体或轮椅就是干涉人本身。这些详述当被理解为阐明我们身体完整利益的性质时很有帮助。在此类情境中，一个人的身体是干涉对象——它正被用于他人目的，即使没有触碰肉体本身。

就目前目的而言，真正有趣之处在于我们思考完全不涉及触碰的情境时。违背意愿观看、聆听甚至嗅闻某人，在笔者看来显然是推动同一利益的案件。尽管这些干涉类型未被里普斯坦或比弗讨论，这些场景中的反对最终归结为同一点。#super[101] 当有人在淋浴时被窥视，其关切的根本理由是其身体正被用于他人目的。诚然，此干涉发生的手段不同于触碰，因为行为人使用其眼和耳。但应认识的重要点是：无论是否有接触，个人身体都是行为人干涉的对象。对个人身体的控制正被损害，因为其身体正被用于他人目的。

要明确，此主张当然不是说所有违背意愿观看或聆听某人的实例都必然不法。正如一个人在公交车上可被推挤而不构成侵权法承认的过错，可能存在许多情境，例如艺术家为路人画素描，#super[102] 一个人未经同意被观看或聆听但通常并非不法。#super[103] 这里“通常”限定词很重要，因为精确语境很重要。例如，在公共场合画成年人素描多数情况下可允许，但如果画的是年幼儿童的细致素描（或者艺术家在游泳池支起画架）则未必。评估各种情境时，关键是注意并非所有对人利益的干涉都必然代表过错。相反如上所述，侵权中对过错的承认是复杂过程，法院从事细致工作来确定我们哪些利益值得保护，并平衡我们的利益与他人利益。

== 4. 作为身体完整一方面的身体隐私：理论与法律意涵

=== 4.1 重访身体隐私与信息隐私概念

有了这种更丰富的身体完整理解，尤其是一个人的身体完整可由观看、聆听或以其他方式感知某人而牵涉的观念，我们可以回到身体隐私与信息隐私概念。记得莫勒姆以不想要的身体接近定义身体隐私。#super[104] 她说违背意愿观看、聆听或以其他方式感知某人是身体隐私干涉。#super[105] 违背意愿拍摄/录制某人，或向他人传播此类照片/录音，也是身体隐私干涉。另一方面，信息隐私关乎不想要的信息接近。#super[106] 对莫勒姆而言，这包括在人们不希望发生时收集、储存或传播关于某人的信息。#super[107]

基于上述分析，笔者提出身体隐私应被概念化为一个人身体完整利益的子集。具体而言，它指个人控制在何种情势下其身体被触碰、观看、聆听或以其他方式感知（包括通过技术辅助）的利益。笔者稍后将更多说明这里“子集”意味什么。然而关键要点是：如果一个人的身体未经授权被触碰、观看、聆听或以其他方式感知，就干涉这一利益。当这发生时，个人对其身体的控制被损害——其身体正被用于他人目的。相比之下，信息隐私是个人控制关于自身信息之使用的利益。这一利益可通过未经授权获取、储存或传播关于某人的信息而被干涉。在此类案件中，被用于他人目的是关于该人的信息，而非其身体。

将注意到，这些身体隐私与信息隐私定义与莫勒姆解释有重要相似。实际上，在多数案件中，何者算作身体与信息隐私干涉在莫勒姆理论与此处赞同的解释中会相同。然而关于笔者具体进路，有五点重要事项应指出。

第一点关于身体完整与身体隐私之间的联系。当笔者说身体隐私是身体完整的“子集”或“方面”，意思是控制自己身体的部分含义是控制在何种情势下身体被触碰、观看、聆听或以其他方式感知。这意味着对你身体隐私的任何干涉都是对你身体完整的干涉。但反过来不一定成立，即并非所有身体完整干涉都是身体隐私干涉。身体隐私案件中关键在于对身体干涉是感官性的。一个人的身体还可通过多种其他方式被用于他人目的。例如，如果有人被迫违背意志从事苦役，其身体显然被用于他人目的。但干涉并非通过感官发生，因此不是对主体身体隐私的干涉。因此身体隐私不只是可化约为身体完整。相反，身体隐私标出其一个方面。

第二点关于触碰某人是否如同观看、聆听或以其他手段感知某人一样是身体隐私干涉。应注意到，莫勒姆的解释在此问题上似乎随时间发展。在较早写作中，触碰被纳入莫勒姆身体隐私定义，#super[108] 但她后来工作未明确处理触碰。#super[109] 上述分析部分旨在表明触碰本身在标出我们利益范围方面并不重要。如果一个陌生人坐在你旁边剧院里未经同意用手指穿过你的头发，在笔者看来显然干涉你的身体隐私，正如他嗅你的头发而未触碰一样。因此触碰被纳入笔者身体隐私解释。

第三点关涉感知与某人密切关联的物品，例如某人外出时嗅其床单。同样，莫勒姆早期工作提示身体隐私侵扰可涉及感知与某人“密切关联”的物品，#super[110] 而她后来工作未明确处理此点。基于上述，应清楚对与某人关联物品的干涉通常不是对个人身体隐私的干涉，因为被用于他人目的是物品而非人的身体。#super[111] 例外是物品正在使用或与人的身体相连，例如上述篡改某人轮椅的例子。

第四点关于某人通过技术辅助被感知以及随后观看照片/录音的案件。这些活动是否算作对个人身体隐私的干涉是困难问题。一种观点可能论证，当利益以身体完整概念化时，此类行为不可能是身体隐私干涉。可以说，身体本身在这些案件中不成问题；相反，干涉关涉身体的图像或再现。笔者提出这种解释过于狭窄。尤其在数字时代，通过窥孔或网络摄像头观看某人之间没有原则性区别，录音以便日后观看也不构成区别。对一个人被感知之情势行使有意义控制的部分含义，是决定其被观看或聆听的条件，无论这何时或如何发生。

作为笔者理论解释的最后一点，应谈谈时间。非常常见身体隐私与信息隐私干涉在不同时间发生：未经授权观看某人会先于未经授权传播关于其信息。话虽如此，在笔者解释中与莫勒姆一样，某些情境下一个人身体与信息隐私利益可能同时受干涉。#super[112] 特别是，未经授权获取关于某人的信息可与未经授权感知同时发生。然而重要的是，我们不应因此混淆而认为两者界线模糊。就身体隐私而言，成问题的是人的身体及其被感知的情势。是否通过感知某人身体获得信息及该信息性质，与个人身体隐私是否受侵犯这一具体问题无关，正如袭击者一拳打在受害者脸上时获得的任何信息与我们对受害者身体干涉的评估无关。关于信息隐私，成问题的是关于某人的信息之使用。是否感知某人以使用信息，与个人信息隐私是否受干涉这一具体问题无关。

呈现的整体图景清楚说明了为何身体隐私与信息隐私不同。与拉格把身体与信息隐私视为某种概念上不可分离不同，上述讨论的关键洞见是：身体隐私不同于信息隐私，因为它建立在不同规范基础上：我们对身体完整的利益。干涉对象是某人的身体，而非关于其的信息。我们对身体隐私拥有利益的理由，源于我们更广泛的利益：不使我们的身体被用于他人目的。

=== 4.2 在侵权法中保护身体隐私：前进之路

这一讨论对侵权法有何意涵？在此只能作简短评述。笔者留待未来工作更全面发展这些教义主张。

第一也最重要的，理解身体隐私与信息隐私的概念差异使我们清楚看到 MOPI 是追求身体隐私法律保护的不足载体。该诉讼自诞生起就关涉私人信息的传播。随着时间推移，该侵权发展至信息获取似乎也在范围内。#super[113] 基于上述讨论，MOPI 继续朝此方向移动是合理的。个人信息隐私利益关涉控制关于自身信息的使用，这超越仅公布该信息。#super[114]

然而我们应摆脱的观念是：聚焦信息的诉因是保护非信息利益的正确途径。当然，信息隐私诉讼可能为身体隐私提供某种“附带”保护。特别是让被告对获取私人信息负责，将剩余地涵盖为获取该信息而使用的任何未经授权感知所涉身体隐私干涉。从理论视角看，困难在于任何此类附带或“后门”保护并不推动原告真正反对。事实上，其效果是把对人身体的干涉化约为对其信息的干涉。

也许更重要的是，将有许多涉及身体隐私干涉但根本无关信息的事实情境，因此甚至没有提起 MOPI 请求的可能。只需看尼科尔斯勋爵在 _Campbell_ 案中的裸身搜查例子就明白。#super[115] 设想一名囚犯遭受未经授权裸身搜查，纯粹目的是羞辱他们，没有安全理由。在此类案件中，很难想象该行为会被概念化为使用私人信息。#super[116]

更好的推进是转向侵害人身以保护我们的身体隐私利益。#super[117] 在此，诉讼人似乎有两种方式在适当案件中塑造请求。第一种也是笔者认为理论上最稳健的方式，是论证殴击侵权可逐步发展以涵盖所有感官干涉形式，而不仅是有身体接触的情境。#super[118] 因此恰当理解，该诉讼在故意干涉原告身体隐私时可用，当然附有条件：除非被告行为在“日常生活通常行为”中具有“敌意”或不可接受，否则不构成殴击。

第二种替代方式，是论证应承认一种“新”的侵害人身形式，其干涉身体完整的手段通过触碰之外的感官发生。这里关于侵权法的总括观念也许是：不同侵害人身形式（殴击、袭击与非法监禁）都关涉原告利益：其身体不被用于他人目的。不同侵权只是原告身体被被告“直接”使用的不同方式：殴击是使用通过实际身体接触发生；非法监禁关涉通过阻止移动使用；袭击是原告被使预感到通过接触即将发生的身体使用。#super[119] 采取此立场，论证将是：通过观看或聆听使用某人身体是不同身体干涉方法，因此需要承认新侵害形式。

读者自然会想知道《欧洲人权公约》第 8 条在这一实定建议中的位置。自 HRA 颁布以来，关于 ECHR 对私主体间争议影响的精确程度（所谓“间接水平”效力）持续辩论。#super[120] 一种通常接受的观点是，ECHR 不创设新诉因，但如果存在相关诉因，法院有义务以符合 ECHR 的方式解释和适用法律。#super[121] 就身体隐私而言，这当然会支持殴击侵权涵盖不同感官干涉形式的论证。当前第 8 条进路纳入多种涉及未经授权观看或聆听的活动。#super[122] 这包括裸身搜查、#super[123] 在浴室偷偷拍摄某人、#super[124] 以及在牢房或探视区装窃听器。#super[125]

然而在笔者看来，未必需要第 8 条才能把殴击视为涵盖无触碰案件。基于笔者呈现的主要论证，主张是殴击保护身体隐私所有方面，因此恰当理解，可在涉及未经授权观看或聆听的事实情境中触发。这一逻辑与最高法院在 _R (Jalloh) v Home Secretary_ 案的推理相似，该案裁定非法监禁侵权不要求物理障碍或约束，因此在原告受内政大臣施加的非法宵禁、由电子脚镣支持的案件中可用。#super[126] 黑尔女男爵说：“监禁的本质是被另一人迫使停留在特定地点。可用于把人留在那里的方法多种多样。”#super[127] 在此法院诉诸侵权背后的利益（即“其本质”）并用它阐明诉讼的适当范围。无需诉诸 ECHR。#super[128]

最后应指出，HRA 前判例法包含提示：在某些情势下殴击是保护未经授权观看与聆听的方式。在上诉法院著名判决 _Kaye v Robertson_ 中，接受故意闪光摄影若相机闪光灯的效果是伤害某人、使其痛苦或以某种方式损害，可构成殴击。#super[129] 然而就事实而言，没有殴击，因为必要效果未获证明。#super[130] 恕我直言，这一推理有明显缺陷：殴击本身即可诉，意味着本不应要求证明损害。因此如果法院重新审视该事项，可以论证正确理解的 _Kaye_ 判例支持如下命题：闪光摄影足以触发侵权而不论效果。从该立场看，再裁定法律仅因闪光灯照到原告的光代表某种身体接触形式，就应把闪光摄影与其他监视形式不同对待，似乎奇怪。作如此任意区分似乎误解侵权背后利益的性质。

== 5. 结论

鉴于本章开头，笔者若不提及通过殴击保护身体隐私的建议途径在澳大利亚也可用，便失之疏漏。当然，进一步解构是另一天的任务，但那里隐私法发展也一直是长期辩论主题。#super[131] 事实上，在没有 HRA 叠加的澳大利亚进展甚至更慢，尚未发展出独立隐私侵权。从该透镜看，英国 MOPI 发展显著且值得欢迎。但正如本章所示，我们不应被哄骗认为信息性诉讼是所有隐私问题的万灵药。个人隐私至少有一个方面——我们的身体隐私——建立在身体完整之上，不能化约为信息术语。理解身体隐私与身体完整之间的联系是解开此点的关键，因为它表明发展全面隐私保护的部分答案一直从普通法中盯着我们。或者至少从我们最初几节侵权法课以来如此。

#v(0.6em)
#heading(level: 2, outlined: false)[注释]
#notes((
  [我的经历并非独特。正如彼得·霍兰德所观察，该剧“如此常是儿童首次接触莎士比亚的途径”：William Shakespeare, _A Midsummer Night’s Dream_ (Peter Holland ed, OUP 2008) 1。],
  [Michael A Jones (ed), _Clerk & Lindsell on Torts_ (23rd edn, Sweet & Maxwell 2020) para 1–26；Ken Oliphant, Donal Nolan and Mark Lunney, _Tort Law: Text and Materials_ (6th edn, OUP 2017) 810；Tony Weir, _An Introduction to Tort Law_ (2nd edn, OUP 2006) 135–36。],
  [“愤怒中最轻微触碰他人即殴击”：_Cole v Turner_ (1704) 6 Mod 149 (Holt CJ)。另见 James Goudkamp and Donal Nolan, _Winfield and Jolowicz on Tort_ (20th edn, Sweet & Maxwell 2020) para 4-009；Jones (n 2) para 14–09。],
  [_Collins v Wilcock_ [1984] 1 WLR 1172, 1177。],
  [袭击是不要求身体接触的侵害人身形式。然而众所周知，袭击依附于殴击——只有原告害怕实际身体接触时才构成该侵权：例如见 Christian Witting, _Street on Torts_ (16th edn, OUP 2021) 266–67。笔者下文简要回到袭击——见脚注 119 及伴随正文。],
  [该侵权在以下情况可用：（1）原告对所涉信息有合理隐私期待；（2）按比例分析，该期待超过被告与自由表达相关的竞争权利：_ZXC v Bloomberg LP_ [2022] UKSC 5, [2022] 2 WLR 424 [47]。MOPI 在 _Vidal-Hall v Google Inc_ [2015] EWCA Civ 311, [2016] QB 1003 中被承认为独立侵权。],
  [见 NA Moreham, ‘Beyond Information: Physical Privacy in English Law’ (2014) 73 CLJ 350, 361。莫勒姆立场在第 2 节解构。],
  [Moreham, ‘Beyond Information’ (n 7)；Thomas DC Bennett, ‘Triangulating Intrusion in Privacy Law’ (2019) 39 OJLS 751, 752。],
  [MOPI 与信息的根本联系源自该侵权发展方式：它不是作为独立隐私侵权，而是作为泄露秘密的扩展以涵盖当事人之间起初不存在保密关系的情境。尽管 MOPI 现已被承认为独立侵权并发展出自身精致法理，信息仍是该诉讼核心。例如可见于提交最高法院的最新 MOPI 案件 _ZXC_ (n 6) [47] 对该侵权的表述。在那里，MOPI 两阶段测试的第一阶段被表述为探究“原告是否对相关信息有合理隐私期待”（着重号为笔者所加）。在后来的段落（如 [52]–[53]），法院反复提及通常被视为私人及通常不被视为私人的信息类型。],
  [_Campbell v MGN Ltd_ [2004] UKHL 22, [2004] 2 AC 457 [15], [21] (Lord Nicholls), [51] (Lord Hoffmann), [92] (Lord Hope), [134] (Baroness Hale), and [166] (Lord Carswell)。另见 Moreham, ‘Beyond Information’ (n 7) 359。在后来的案件中，尤其下文讨论的 _Gulati v MGN Ltd_ [2015] EWHC 1482 (Ch), [2016] FSR 12，有迹象表明 MOPI 不再要求传播，可仅通过获取信息确立。然而重要的是，这里没有提示 MOPI 已超越信息案件。关于此点见 Bennett (n 8) 752–53，他有力论证 MOPI 仍系于信息案件。],
  [_Campbell_ (n 10) [15]（原文着重）。],
  [鉴于仅在七个月前法院刚在 _Wainwright v Home Office_ [2003] UKHL 53, [2004] 2 AC 406 案作出判决，裸身搜查在 _Campbell_ 案法官心中会处于前列。在 _Wainwright_ 案中，原告（温赖特夫妇）进入监狱时被要求脱衣并接受搜查。尽管其中一名原告温赖特先生被触碰因而可提起殴击诉讼，上议院一致裁定英国法不承认一般性侵犯隐私侵权。因此，温赖特夫人没有可用诉因。],
  [当时一份有影响力的报告是 1990 年卡尔卡特委员会对英国隐私法的审查。委员会在考虑法定隐私侵权时提及定义隐私的重大问题。它说这些定义困难并非不可克服，但仅当侵权具体关涉个人信息公布时。然而委员会最终决定不建议新侵权：Home Office, _Report of the Committee on Privacy and Related Matters_ (Chairman: David Calcutt, Cm 1102, 1990) paras 12.5, 12.9–12.18。],
  [尤其见 NA Moreham, ‘Privacy in the Common Law: A Doctrinal and Theoretical Analysis’ (2005) 121 LQR 628；Moreham, ‘Beyond Information’ (n 7)；NA Moreham, ‘The Nature of the Privacy Interest’ in NA Moreham and others (eds), _Tugendhat and Christie: The Law of Privacy and The Media_ (3rd edn, OUP 2016)；NA Moreham, ‘Compensating for Loss of Dignity and Autonomy’ in Jason NE Varuhas and NA Moreham (eds), _Remedies for Breach of Privacy_ (Hart Publishing 2018)。莫勒姆进路的一个核心方面得到 Tugendhat J 在 _Goodwin v News Group Newspapers Ltd_ [2011] EWHC 1437 (QB), [2011] EMLR 27 [85] 的赞同，而后者又被最高法院在 _PJS v News Group Newspapers Ltd_ [2016] UKSC 26, [2016] AC 1081 [58] 引用。],
  [Paul Wragg, ‘Recognising a Privacy-Invasion Tort: The Conceptual Unity of Informational and Intrusion Claims’ (2019) 78 CLJ 409。],
  [Moreham, ‘Privacy in the Common Law’ (n 14) 636。],
  [Moreham, ‘Privacy in the Common Law’ (n 14) 639–41；Moreham, ‘The Nature of the Privacy Interest’ (n 14) para 2.10。],
  [Moreham, ‘Privacy in the Common Law’ (n 14) 640–43。],
  [Moreham, ‘Privacy in the Common Law’ (n 14) 641–43；Moreham, ‘Beyond Information’ (n 7) 354。],
  [Moreham, ‘Privacy in the Common Law’ (n 14) 640；Moreham, ‘The Nature of the Privacy Interest’ (n 14) paras 2.10, 2.29。],
  [Moreham, ‘Beyond Information’ (n 7) 354。],
  [Moreham, ‘Beyond Information’ (n 7) 354–55。],
  [Moreham, ‘The Nature of the Privacy Interest’ (n 14) paras 2.53–2.87。],
  [Moreham, ‘The Nature of the Privacy Interest’ (n 14) paras 2.55–2.64；Moreham, ‘Compensating for Loss of Dignity and Autonomy’ (n 14) 134–36。],
  [Moreham, ‘The Nature of the Privacy Interest’ (n 14) paras 2.65–2.69；Moreham, ‘Compensating for Loss of Dignity and Autonomy’ (n 14) 136–40。],
  [Moreham, ‘Beyond Information’ (n 7) 359–61。],
  [莫勒姆所依赖的传统泄露秘密的主要发展源自上诉法院 2010 年判决 _Imerman v Tchenguiz_ [2010] EWCA Civ 908, [2011] 2 WLR 592。该院裁定，信息可在无披露情况下仅通过获取即为泄露秘密目的被“滥用”。],
  [此方面最突出的 MOPI 案件是 _Gulati_ (n 10)，它在莫勒姆关于此问题的主要文章之后作出：Moreham, ‘Beyond Information’ (n 7)。在 _Gulati_（涉电话窃听）中，当事人共同承认 MOPI 不要求披露，可仅通过获得私人信息确立。鉴于该点无争议，可能需要进一步判决澄清。],
  [Moreham, ‘Beyond Information’ (n 7) 361–62。],
  [Moreham, ‘Beyond Information’ (n 7) 373–77。],
  [如上文（脚注 28 及伴随正文）所暗示，_Gulati_ 在莫勒姆主要文章之后作出，并基于私人信息获取可依 MOPI 起诉。然而该案没有提示 MOPI 已超越信息：见上文脚注 10，引用 Bennett (n 8) 752–53 对此点的重要分析。],
  [Moreham, ‘Beyond Information’ (n 7) 374–75。],
  [Moreham, ‘Beyond Information’ (n 7) 355。],
  [Moreham, ‘Beyond Information’ (n 7) 355；Moreham, ‘Privacy in the Common Law’ (n 14) 649–51。],
  [例如见 Moreham, ‘The Nature of the Privacy Interest’ (n 14) para 2.64。],
  [Moreham, ‘Beyond Information’ (n 7) 373–74；Moreham, ‘Compensating for Loss of Dignity and Autonomy’ (n 14) 131。],
  [Moreham, ‘Beyond Information’ (n 7) 373–74。],
  [Wragg (n 15)。],
  [这些是威廉·普罗瑟提出的四种隐私侵权的前两种：见 William L Prosser, ‘Privacy’ (1960) 48 California Law Review 383, 389。这些侵权通过纳入美国法学会《侵权法重述（第二次）》而实际上法典化于美国法。],
  [Wragg (n 15) 420。],
  [Wragg (n 15) 409。],
  [Wragg (n 15) 421。],
  [Moreham, ‘Beyond Information’ (n 7) 355。],
  [Wragg (n 15) 422。],
  [Wragg (n 15) 421–22。],
  [Wragg (n 15) 423–26。],
  [Wragg (n 15) 425。],
  [Wragg (n 15) 426–37。],
  [Wragg (n 15) 427–29。],
  [Wragg (n 15) 429，尤其引用 _Murray v Express Newspapers plc_ [2008] EWCA Civ 446, [2009] Ch 481 [36] 中确立的测试。],
  [Wragg (n 15) 434–36。],
  [Wragg (n 15) 420。],
  [Wragg (n 15) 422。],
  [Wragg (n 15) 411。],
  [Wragg (n 15) 434–35。],
  [另一个可说等价使用的术语是“身体自主”。如下文所述（见脚注 98），本章不处理“身体完整”与“身体自主”是否指同一概念。],
  [见 AM Viens, ‘Introduction’ in AM Viens (ed), _The Right to Bodily Integrity_ (Routledge 2016)。],
  [Judith Jarvis Thomson, _The Realm of Rights_ (Harvard University Press 1990) 222（省略着重）。],
  [Martha C Nussbaum, _Creating Capabilities: The Human Development Approach_ (Harvard University Press 2011) 33。],
  [Nussbaum (n 59) 33。],
  [有各种国际文书把身体完整尊为基本权利；例如《欧盟基本权利宪章》第 3(1) 条宣布“每个人都有权尊重其身体与精神完整”。],
  [众所周知，殴击既是犯罪也是侵权。尽管相关原则大体相似，本章焦点完全在侵权法。],
  [在美国等法域，这主要出现在关于拒绝医疗与死亡权的辩论语境中。见 Jeffrey M Shaman, _Equality and Liberty in the Golden Age of State Constitutional Law_ (OUP 2008) ch 8。],
  [David Feldman, _Civil Liberties and Human Rights in England and Wales_ (2nd edn, OUP 2002) 241。],
  [_Parkinson v St James and Seacroft University Hospital NHS Trust_ [2001] EWCA Civ 530, [2002] QB 266 [56]。],
  [Jones (n 2) paras 1–26。],
  [Collins (n 4) 1177。],
  [见 Jonathan Herring and Jesse Wall, ‘The Nature and Significance of the Right to Bodily Integrity’ (2017) 76 CLJ 566, 566。],
  [Richard J Mooney, ‘Review of The Realm of Rights by Judith Jarvis Thomson’ (1992) 90 Michigan Law Review 1569, 1574。],
  [见 AM Viens, ‘The Right to Bodily Integrity: Cutting Away Rhetoric in Favour of Substance’ in Andreas Von Arnauld, Kerstin Von Der Decken and Mart Susi (eds), _The Cambridge Handbook of New Human Rights: Recognition, Novelty, Rhetoric_ (CUP 2020) 368。],
  [Herring and Wall (n 68) 566。此讨论聚焦医疗语境中的身体完整。],
  [见 Goudkamp and Nolan (n 3) para 4-009。作者表达观点认为暴露于此类物质大概不充分，但指出立场不清楚。笔者在第 4 节讨论 _Kaye v Robertson_ [1991] FSR 62 时回到闪光摄影语境中暴露于光是否足以构成殴击的不确定性。],
  [这有时被称为身体的“自由主义观念”：见 Viens (n 70) 367。],
  [欧洲人权法院至少须考虑一个处理类似事实模式的案件，实际上完全不涉及触碰。在 _Price v UK_ (2002) 34 EHRR 53 中，格雷夫（Greve）法官（在单独意见中）说：“……阻止既无正常双腿也无双臂的申请人被送往监狱一周时携带轮椅电池充电器……在笔者看来是侵犯申请人身体完整权”。该案在 Herring and Wall (n 68) 574–75, 587 中讨论。],
  [‘Integrity, n.’, OED Online (OUP 2021) https://www.oed.com/view/Entry/97366，2022 年 8 月 23 日访问。],
  [‘Integrity, n.’ (n 75)。],
  [如下文讨论，这似乎是艾伦·比弗采取的立场。],
  [见 Nicholas J McBride, ‘Review of Private Wrongs by Arthur Ripstein and A Theory of Tort Liability by Allan Beever’ (2017) 76 CLJ 464, 464–65。正如麦克斯韦德指出，里普斯坦与比弗并非首次如此概念化侵权，但其解释最清晰呈现康德立场。],
  [本章不对是否存在解释整个侵权的宏伟或普遍图景作主张。但大体上，笔者怀疑以单一观念解释整个侵权的尝试。关于侵权宏大统一理论的困难，见 Scott Hershovitz, ‘The Search for a Grand Unified Theory of Tort Law (Review of Private Wrongs by Arthur Ripstein)’ (2017) 130 Harvard Law Review 942；James Goudkamp and John Murphy, ‘The Failure of Universal Theories of Tort Law’ (2015) 21 Legal Theory 47。],
  [Arthur Ripstein, _Private Wrongs_ (Harvard University Press 2016) 6。],
  [Ripstein (n 80) 30。],
  [Ripstein (n 80) 30, 39。],
  [Ripstein (n 80) 46。],
  [Ripstein (n 80) 46–47。],
  [Allan Beever, _A Theory of Tort Liability_ (Hart Publishing 2016) 49。],
  [Beever (n 85) 49。],
  [在其他地方，比弗明确这是他所采用的身体完整理解：Allan Beever, ‘What Does Tort Law Protect?’ (2015) 27 Singapore Academy of Law Journal 626, 632–34。应注意比弗（第 634 页）短暂考虑自己采取了过窄的身体完整解释。但即便如此，他所考虑的替代是身体完整作为免于道德败坏的自由，而非“完整”一词在隐喻意义上意味“整体”或“完备”。],
  [Beever (n 85) 50。],
  [Beever (n 85) 50。],
  [Hershovitz (n 79) 949–52。],
  [尽管里普斯坦在 _Private Wrongs_ 中未考虑此类例子，这是比弗采取的进路：见 Beever (n 85) 75–76。],
  [George Letsas, ‘Reclaiming Proportionality: A Reply to Arthur Ripstein’ (2017) 34 Journal of Applied Philosophy 24, 26。另见 Hershovitz (n 79) 950–52。],
  [_Wilson v Pringle_ [1987] QB 237, 252–53。另见 Goudkamp and Nolan (n 3) para 4-011。],
  [见 Collins (n 4) 1177–78。],
  [Hershovitz (n 79) 948（着重号为笔者所加）。类似路线批评见 Gregory C Keating, ‘Form and Substance in the “Private Law” of Torts’ (2021) 14 Journal of Tort Law 45, 60–69。],
  [Hershovitz (n 79) 957–63。],
  [Hershovitz (n 79) 960–61。],
  [本章未处理的问题是，如此理解的“身体完整”是否与“身体自主”相关或不同。简言之，笔者认为身体完整与身体自主基本等价。然而身体完整是更好标签，部分因为自主一词使用意义多变。],
  [见 Arthur Ripstein, ‘Embodied Free Beings under Public Law: A Reply’ in Sari Kisilevsky and Martin J Stone (eds), _Freedom and Force: Essays on Kant’s Legal Philosophy_ (Hart Publishing 2017)，回应 Japa Pallikkathayil, ‘Persons and Bodies’ in Sari Kisilevsky and Martin J Stone (eds), _Freedom and Force: Essays on Kant’s Legal Philosophy_ (Hart Publishing 2017) 的批评。],
  [Ripstein (n 99) 189–90。],
  [在其批评中，赫绍维茨把里普斯坦理论适用于美国侵入独处侵权，并设想观看某人显然可构成使用身体：见 Hershovitz (n 79) 953–54。他认为该立场会受笔者上文概述并赞同的同样批评。],
  [笔者感谢尼克·麦克布赖德提出此例。类似案件相关讨论见 Andrea Sangiovanni, ‘Rights and Interests in Ripstein’s Kant’ in Sari Kisilevsky and Martin J Stone (eds), _Freedom and Force: Essays on Kant’s Legal Philosophy_ (Hart Publishing 2017) 84ff。据桑乔瓦尼（论证里普斯坦康德观点因不诉诸利益而有缺陷），肖像艺术家未实施过错的原因是我们对控制谁在公共场合画我们并没有足够强利益。],
  [可能有人反对说公交推挤与艺术家画肖像不可比，因为推挤初显不法（但因“日常生活通常行为”中的触碰是抗辩而可允许），而艺术家行为未达到此程度。如上文所希望表明的，笔者拒绝这种区分（以及“日常生活通常行为”限定词是对初显不法行为之抗辩的观念）。在笔者看来，推挤与肖像案件结构相同。每种情况下都可能干涉个人利益，但相关行为起初并非不法。],
  [Moreham, ‘Privacy in the Common Law’ (n 14) 640–41, 649；Moreham, ‘Beyond Information’ (n 7) 354。],
  [Moreham, ‘Beyond Information’ (n 7) 354–55。],
  [Moreham, ‘Privacy in the Common Law’ (n 14) 640–41。],
  [Moreham, ‘Privacy in the Common Law’ (n 14) 640；Moreham, ‘Beyond Information’ (n 7) 354。],
  [Moreham, ‘Privacy in the Common Law’ (n 14) 640。],
  [例如见 Moreham, ‘Beyond Information’ (n 7) 354。],
  [Moreham, ‘Privacy in the Common Law’ (n 14) 640, 649。],
  [要明确，此主张不是说感知与某人密切关联的物品绝不可被视为隐私侵犯。要点只是这些活动通常不构成对个人身体隐私的干涉。此外与莫勒姆不同，笔者不赞同身体隐私与信息隐私共同必然穷尽个人隐私的观点。事实上，至少在本章，笔者不试图提供任何关于隐私一般的宏伟或总括理论。],
  [Moreham, ‘Beyond Information’ (n 7) 355。],
  [如上文脚注 28 所述，此效果的主要判决是 _Gulati_ (n 10)。],
  [这与澳大利亚法律改革委员会立场一致：见 Australian Law Reform Commission, ‘Serious Invasions of Privacy in the Digital Era: Final Report’ (2014) paras 5.37–5.39, 5.43–5.45。],
  [_Campbell_ (n 10) [15]。],
  [另一组难以设想 MOPI 请求的案件是存在严重身体隐私干涉但被告未获得“新”信息。此类场景在 Moreham, ‘Privacy in the Common Law’ (n 14) 649 中设想。在那里，莫勒姆考虑例如行为人把望远镜对准前伴侣卧室以便观看她换衣。正如莫勒姆指出，行为人在此类情境中获得很少“信息”——他确切知道前伴侣裸体什么样子、她有什么衣服等等。然而仍存在对原告身体隐私的严重干涉。],
  [这比通过妨害等财产侵权追求身体隐私保护的替代方案更好。上诉法院近来在涉及俯视的案件中拒绝此类进路：见 _Fearn v Board of Trustees of the Tate Gallery_ [2020] EWCA Civ 104, [2020] Ch 621。写作时该判决正受最高法院上诉。],
  [应注意，这种发展可论证并不比在 MOPI 中放弃信息约束更激进。如上所述，信息对 MOPI 发展与实践运作方式至关重要。此外，鉴于殴击始终具体关涉保护免受身体干涉，它是保护身体隐私的更优载体。],
  [乍看很难把袭击视为相关意义上“使用”身体的方法。也许在此结构内合理化该侵权的一种方式是：法律不仅关涉保护我们身体实际不受干涉的利益——它也寻求保护一种平行利益，即“被保证”我们不会遭受身体干涉。我们有此类利益由 TM 斯坎伦讨论，把此观念归于约翰·斯图亚特·密尔：见 TM Scanlon, ‘Rights and Interests’ in Kaushik Basu and Ravi Kanbur (eds), _Arguments for a Better World: Essays in Honor of Amartya Sen: Volume I: Ethics, Welfare, and Measurement_ (OUP 2008) 74。],
  [NA Moreham and Tanya Aplin, ‘Privacy in European, Civil and Common Law’ in NA Moreham and others (eds), _Tugendhat and Christie: The Law of Privacy and The Media_ (3rd edn, OUP 2016) paras 3.37–3.39。],
  [这是黑尔女男爵在 _Campbell_ (n 10) [132] 采取的立场，显然也是该案当事人共同立场。],
  [见 Moreham, ‘Beyond Information’ (n 7) 355–58；NA Moreham, ‘The Right to Respect for Private Life in the European Convention on Human Rights: A Re-Examination’ [2008] European Human Rights Law Review 44, 49–62。],
  [例如 _Wainwright v United Kingdom_ (2007) 44 EHRR 40。],
  [例如 _Söderman v Sweden_ (2014) 58 EHRR 36。],
  [例如 _Allan v United Kingdom_ (2003) 36 EHRR 12。],
  [_R (Jalloh) v Home Secretary_ [2020] UKSC 4, [2021] AC 262。],
  [_Jalloh_ (n 126) [24] (Lord Kerr, Lord Carnwath, Lord Briggs and Lord Sales agreeing)。],
  [在 _Jalloh_ 案中，内政大臣曾论证普通法监禁范围应参照第 5 条关于剥夺自由的判例加以限制。黑尔女男爵拒绝该论证，说“普通法能够发展以满足社会变化的需要”：_Jalloh_ (n 126) [33]。她接着引用图尔森（Toulson）勋爵在 _Kennedy v Information Commissioner_ [2014] UKSC 20, [2015] AC 455 [133] 的话：“人权法的目的并非使普通法变成藏骨堂”。],
  [_Kaye_ (n 72) 68 (Glidewell LJ (Bingham LJ and Leggatt LJ agreeing))。],
  [_Kaye_ (n 72) 69。],
  [关于解释澳大利亚立场并论证高等法院为隐私侵权发展留有余地的近期讨论，见 Jelena Gligorijevic, ‘A Common Law Tort of Interference with Privacy for Australia: Reaffirming ABC v Lenah Game Meats’ (2021) 44 UNSW Law Journal 673。],
))

#v(0.8em)
#heading(level: 2, outlined: false)[参考文献]
#reflist(
  [Australian Law Reform Commission, ‘Serious Invasions of Privacy in the Digital Era: Final Report’ (2014)],
  [Beever A, ‘What Does Tort Law Protect?’ (2015) 27 Singapore Academy of Law Journal 626],
  [Beever A, _A Theory of Tort Liability_ (Hart Publishing 2016)],
  [Feldman D, _Civil Liberties and Human Rights in England and Wales_ (2nd edn, OUP 2002)],
  [Gligorijevic J, ‘A Common Law Tort of Interference with Privacy for Australia: Reaffirming ABC v Lenah Game Meats’ (2021) 44 UNSW Law Journal 673],
  [Goudkamp J and Murphy J, ‘The Failure of Universal Theories of Tort Law’ (2015) 21 Legal Theory 47],
  [Goudkamp J and Nolan D, _Winfield and Jolowicz on Tort_ (20th edn, Sweet & Maxwell 2020)],
  [Herring J and Wall J, ‘The Nature and Significance of the Right to Bodily Integrity’ (2017) 76 CLJ 566],
  [Hershovitz S, ‘The Search for a Grand Unified Theory of Tort Law (Review of Private Wrongs by Arthur Ripstein)’ (2017) 130 Harvard Law Review 942],
  [Home Office, _Report of the Committee on Privacy and Related Matters_ (Chairman: David Calcutt, Cm 1102, 1990)],
  [‘Integrity, n.’, OED Online (OUP 2021) https://www.oed.com/view/Entry/97366，2022 年 8 月 23 日访问],
  [Jones MA (ed), _Clerk & Lindsell on Torts_ (23rd edn, Sweet & Maxwell 2020)],
  [Keating GC, ‘Form and Substance in the “Private Law” of Torts’ (2021) 14 Journal of Tort Law 45],
  [Letsas G, ‘Reclaiming Proportionality: A Reply to Arthur Ripstein’ (2017) 34 Journal of Applied Philosophy 24],
  [McBride NJ, ‘Review of Private Wrongs by Arthur Ripstein and A Theory of Tort Liability by Allan Beever’ (2017) 76 CLJ 464],
  [Mooney RJ, ‘Review of The Realm of Rights by Judith Jarvis Thomson’ (1992) 90 Michigan Law Review 1569],
  [Moreham NA, ‘Privacy in the Common Law: A Doctrinal and Theoretical Analysis’ (2005) 121 LQR 628],
  [Moreham NA, ‘The Right to Respect for Private Life in the European Convention on Human Rights: A Re-Examination’ [2008] European Human Rights Law Review 44],
  [Moreham NA, ‘Beyond Information: Physical Privacy in English Law’ (2014) 73 CLJ 350],
  [Moreham NA, ‘The Nature of the Privacy Interest’ in NA Moreham and others (eds), _Tugendhat and Christie: The Law of Privacy and The Media_ (3rd edn, OUP 2016)],
  [Moreham NA, ‘Compensating for Loss of Dignity and Autonomy’ in Jason NE Varuhas and NA Moreham (eds), _Remedies for Breach of Privacy_ (Hart Publishing 2018)],
  [Moreham NA and Aplin T, ‘Privacy in European, Civil and Common Law’ in NA Moreham and others (eds), _Tugendhat and Christie: The Law of Privacy and The Media_ (3rd edn, OUP 2016)],
  [Nussbaum MC, _Creating Capabilities: The Human Development Approach_ (Harvard University Press 2011)],
  [Oliphant K, Nolan D and Lunney M, _Tort Law: Text and Materials_ (6th edn, OUP 2017)],
  [Pallikkathayil J, ‘Persons and Bodies’ in Sari Kisilevsky and Martin J Stone (eds), _Freedom and Force: Essays on Kant’s Legal Philosophy_ (Hart Publishing 2017)],
  [Prosser WL, ‘Privacy’ (1960) 48 California Law Review 383],
  [Ripstein A, _Private Wrongs_ (Harvard University Press 2016)],
  [Ripstein A, ‘Embodied Free Beings under Public Law: A Reply’ in Sari Kisilevsky and Martin J Stone (eds), _Freedom and Force: Essays on Kant’s Legal Philosophy_ (Hart Publishing 2017)],
  [Sangiovanni A, ‘Rights and Interests in Ripstein’s Kant’ in Sari Kisilevsky and Martin J Stone (eds), _Freedom and Force: Essays on Kant’s Legal Philosophy_ (Hart Publishing 2017)],
  [Scanlon TM, ‘Rights and Interests’ in Kaushik Basu and Ravi Kanbur (eds), _Arguments for a Better World: Essays in Honor of Amartya Sen: Volume I: Ethics, Welfare, and Measurement_ (OUP 2008)],
  [Shaman JM, _Equality and Liberty in the Golden Age of State Constitutional Law_ (OUP 2008)],
  [Thomson JJ, _The Realm of Rights_ (Harvard University Press 1990)],
  [Viens AM, ‘Introduction’ in AM Viens (ed), _The Right to Bodily Integrity_ (Routledge 2016)],
  [Viens AM, ‘The Right to Bodily Integrity: Cutting Away Rhetoric in Favour of Substance’ in Andreas Von Arnauld, Kerstin Von Der Decken and Mart Susi (eds), _The Cambridge Handbook of New Human Rights: Recognition, Novelty, Rhetoric_ (CUP 2020)],
  [Weir T, _An Introduction to Tort Law_ (2nd edn, OUP 2006)],
  [Witting C, _Street on Torts_ (16th edn, OUP 2021)],
  [Wragg P, ‘Recognising a Privacy-Invasion Tort: The Conceptual Unity of Informational and Intrusion Claims’ (2019) 78 CLJ 409],
)

#v(0.4em)
#heading(level: 2, outlined: false)[判例]
#reflist(
  [_Allan v United Kingdom_ (2003) 36 EHRR 12],
  [_Campbell v MGN Ltd_ [2004] UKHL 22, [2004] 2 AC 457],
  [_Cole v Turner_ (1704) 6 Mod 149],
  [_Collins v Wilcock_ [1984] 1 WLR 1172],
  [_Fearn v Board of Trustees of the Tate Gallery_ [2020] EWCA Civ 104, [2020] Ch 621],
  [_Goodwin v News Group Newspapers Ltd_ [2011] EWHC 1437 (QB), [2011] EMLR 27],
  [_Gulati v MGN Ltd_ [2015] EWHC 1482 (Ch), [2016] FSR 12],
  [_Imerman v Tchenguiz_ [2010] EWCA Civ 908, [2011] 2 WLR 592],
  [_Kaye v Robertson_ [1991] FSR 62],
  [_Kennedy v Information Commissioner_ [2014] UKSC 20, [2015] AC 455],
  [_Murray v Express Newspapers plc_ [2008] EWCA Civ 446, [2009] Ch 481],
  [_Parkinson v St James and Seacroft University Hospital NHS Trust_ [2001] EWCA Civ 530, [2002] QB 266],
  [_PJS v News Group Newspapers Ltd_ [2016] UKSC 26, [2016] AC 1081],
  [_Price v UK_ (2002) 34 EHRR 53],
  [_R (Jalloh) v Home Secretary_ [2020] UKSC 4, [2021] AC 26],
  [_Söderman v Sweden_ (2014) 58 EHRR 36],
  [_Vidal-Hall v Google Inc_ [2015] EWCA Civ 311, [2016] QB 1003],
  [_Wainwright v Home Office_ [2003] UKHL 53, [2004] 2 AC 406],
  [_Wainwright v United Kingdom_ (2007) 44 EHRR 40],
  [_Wilson v Pringle_ [1987] QB 237],
  [_ZXC v Bloomberg LP_ [2022] UKSC 5, [2022] 2 WLR 424],
)
