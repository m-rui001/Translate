#import "../template.typ": *

#ch-title[第 3 章　公正价格理论：回应怀疑论]
#chapinfo[华金·雷耶斯（Joaquín Reyes）#h(0.15em)#super[∗]]
#block(width: 100%, above: 0.2em, below: 1.2em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  #set text(size: 8.8pt, fill: rgb("#444444"))
  ∗ 笔者感谢 Amalia Amaya、Aditi Bagchi、Stephen Bogle、Martin Fischer、James Gordley、Jan Halberda、Mirthe Jiwa、Daniel Markovits、Ismael Martínez-Torres、Claudio Michelon、Christopher Mills、Nick Sage、Konstanze von Schuetz、Matthew Seligman、Prince Saprai、Ohad Somech、Beth Valentine、Neil Walker 与 Sally Zhu 对本文早期版本提出的有益评论与建议。也感谢爱丁堡大学、耶鲁大学与伦敦大学学院的听众。本文是一个更大项目的一部分，该项目旨在重新评估并重述公正价格理论。对公正价格理论的充分重述将包括：（1）否认对价格规范性的彻底摒弃——这已成为当代合同理论与经济价格分析的一个普遍特征；（2）否认经院哲学公正价格学说标准解释中隐含的价值一元论，该解释把交换正义视为公平定价的唯一规范标准；以及（3）在价格证成中认可价值多元论。简言之，拟议的公正价格理论重估包含三个阶段：从公正定价（经院哲学公正价格理论）到公正定价（我们当前的理论状况），再到得到证成的定价（所提出的理论）。本文主要处理主张（1），但并未为（2）与（3）提供完整辩护。尽管如此，笔者认为它至少也为支持（2）与（3）提供了初显理由。
]

== 1. 引言

“公正价格”（just price）一词与商业交换一样古老。在巴比伦国王汉谟拉比的时代，它就已经广为使用。#super[1] 后来它传入罗马法，此后一直被法学家与市场参与者使用。当然，今天它仍在使用。实际上，我们不仅会遇到许多情形，其中某种商品的价格显得“不对劲”——要么高得离谱，是“宰客”，要么低得可怜，是“捡便宜”；而且，根深蒂固的法律规则与制度仍然明确提及公正价格——针对重大损失（laesio enormis）的民法救济、显失公平学说、对价格欺诈的禁止、“公平租金”法律都提供了例子——而“公平定价”观念仍然处于许多关于药品与疫苗价格的讨论核心。世界卫生组织 2021 年主办的“公平定价论坛”，其目标是“通过公平定价改善药品与健康产品的可及性”，#super[2] 就是一个恰当的例子。

尽管无处不在，认为事物存在“公正”价格的想法在当代学术中已声名扫地。事实上，谈论公正价格带有“明显不合时宜”#super[3] 的腔调。这是因为公正价格概念在历史上与公正价格的“经院哲学学说”相关联：根据该学说，公正价格是交换正义所要求的价格，即在所交换之物之间维持价值平等的价格。经院哲学的公正价格学说——以及随之而来的公正价格理论——曾经处于经济思想的核心，如今几乎被普遍视为“一个早先时代冻结而无生命的遗物”。#super[4] 事实上，一些学者论证说，公正价格学说建立在“根深蒂固的谬误”#super[5] 之上，即认为价值是事物的客观品质，这一主张将依赖于已不可信的形而上学假定。另一些人则论证说，公正价格这一观念本身就是“术语矛盾”，#super[6] 而一个人应当为其货物得到何种回报的问题“完全没有意义”。#super[7] 此外，经济理论中的主流意见是：按定义，以高于某物价值的价格出售某物是不可能的，因为一物的价值由当事人同意交易的价格决定。#super[8] 但若如此，我们如何理解禁止以高于价值的价格买入或卖出某物的法律规则？我们是否应当把这些法律方案当作中世纪遗物抛弃，并彻底放弃公正价格理论？这些以及其他反对公正价格概念的异议究竟有多强？

在本章中，笔者评估这种对公正价格可能性本身持怀疑态度背后的若干理由。回应这些反对意见是让公正价格理论起步的第一步。如果这些反对公正价格的异议成立，那么，那些其可理解性依赖于确立一种使我们能够区分公正与不公正价格的规范标准的法律制度与日常实践——无论它们在各法域中多么普遍、在数百年间多么持久——就确实不可理解。在本章中，笔者论证情况并非如此：尽管存在这些异议，仍有理由认真对待公正价格理论——并由此认真对待依赖或有助于确立公平定价标准的制度安排。

本章考察并反驳一些反对事物存在公正价格这一观念的论证，笔者认为它们是最可能引发对公正价格观念本身之怀疑的论证。在处理这些异议时，笔者意图支持两个不同但相关的主张：第一，这些异议未能提供充分理由来彻底摒弃价格规范性；第二，其中一些异议最好被理解为提供了公正价格的替代构想——即替代基于交换正义的经院哲学公正价格构想——而非对其的彻底摒弃。声称其中一些异议实际上是公正价格的替代构想，意味着为经院哲学公正价格学说所代表的那类探究辩护，同时也以更趋多元主义的术语对该传统进行部分重述与修正。换言之，笔者想提出：公正价格理论不止是对交换正义的关切；除交换正义之外的其他证成性价值，如效率、自主或分配正义，也可以在证成价格以及决定合同法应采用何种规范标准作为价格差异之救济方面发挥作用。

本章分为四节。前三节处理对公正价格理论的不同类型异议。因此，第 2 节处理笔者称为“糟糕形而上学论证”的异议。根据这一异议，公正价格观念只有在假定某些如今已被普遍抛弃的关于价值的形而上学信念时才有意义。笔者论证这是一个谬误论证。第 3 节处理笔者称为“价值无涉经济学论证”的异议。根据这一论证，承认经济学是一门价值中立的科学，意味着摒弃公正价格理论所代表的对价格的价值承载进路。本节的具体靶子是 R. G. 科林伍德（RG Collingwood）著名的主张：公正价格观念本身是“术语矛盾”。#super[9] 跟随科学哲学家当前关于经济话语价值承载性质的共识——即将实证经济学与规范经济学联系起来的规范假定意味着经济学中的价格话语在规范上偏向效率与更高产出——笔者提出对科林伍德怀疑论的一种重新解释。笔者认为，科林伍德立场最好被描述为一种论证：支持基于底层制度安排正义性的公正价格替代构想——按此构想，公正价格将是在关于交换的公正制度安排下能够获得的价格——并反对将公正价格等同于市场价格。

第 4 节简要处理笔者称为“同意论证”的异议。根据这一论证——由霍布斯著名提出——“一切被订约之物的价值由订约人的欲望衡量，因此公正价值就是他们乐意给予的价值”。#super[10] 在此笔者论证，这一异议同样最好被理解为价格证成的一种替代版本，一种将同意与正义联系起来的版本。

第 5 节总结前几节的主要结论，并简要讨论哈耶克声称我们应当放弃“对公正价格徒劳的中世纪式追寻”的那段话。#super[11]

== 2. 糟糕形而上学论证

笔者先从“糟糕形而上学论证”开始。托马修斯（Thomasius）#super[12] 与巴贝拉克（Barbeyrac）#super[13] 等启蒙思想家认为，公正价格理论承诺了经济价值是事物“内在品质”的主张。例如，托马修斯声称，对经院哲学家而言，“事物的价格源自它们之间的自然比较，并且几乎是其内在品质”。#super[14]

认为公正价格理论蕴含一种关于经济价值作为事物内在属性的极不可信形而上学信念，这一想法是当代经济学家中许多否定该理论论说的基础。这一观点最好的例证或许见于奥地利经济学家路德维希·冯·米塞斯的著作。在其颇具影响力的《人的行动：经济学论文》中，米塞斯声称，对亚里士多德而言，“价值被视为客观的，是事物所固有的内在品质”。#super[15] 他进一步补充说，“这一谬误使亚里士多德处理经济问题的方法受挫，并且在近两千年里，也使所有以亚里士多德意见为权威者的推理受挫”。#super[16]

声称公正价格是存在于事物之中的“客观”或“内在品质”意味着什么？为何这一事实本身就会导致对公正价格的追寻注定失败？一种可能的解释是，拥有“内在价值”意味着事物的经济价值应当反映其本体论价值，完全独立于其对满足人类需要或欲望的有用性，或除其本体论尊严之外的任何其他考量。例如，公正价格理论家将承诺这样一种观念：生物的经济价值应当高于无生命物的价值，因为生物在本体论上优越于无生命物。由此将推出，在一场涉及老鼠与钻石的公正交换中，老鼠的价格应当定得高于钻石的价格。

诚然，经院哲学家确实相信本体论等级与本体论完善程度，建立在如此形而上学信念之上的公正价格理论似乎极不可信；但事实是，经济思想史上从未有人捍卫过这样的主张，未来也不太可能有人捍卫。换言之，这一版本的异议犯了稻草人谬误：一种非形式谬误，通过反驳另一个论证或同一论证的较弱版本来显得反驳了对手的论证。在此，谬误在于试图通过反驳“经济价值反映本体论价值”的主张来反驳公正价格理论。该主张固然是假的，但从未有公正价格理论家捍卫过它。事物的本体论价值与经济价值之间的区分由来已久，至少自柏拉图的《欧绪德谟》以来就存在于哲学话语中；在该对话中，苏格拉底断言：“欧绪德谟，稀有的东西才是珍贵的，而水最便宜，尽管正如品达所说，它是最好的。”#super[17] 奥古斯丁、托马斯·阿奎那、司各脱、科瓦鲁维亚斯、莫利纳、索托、卢戈、佛罗伦萨的安东尼努斯、锡耶纳的贝尔纳迪诺，事实上“每一个”在经院传统中处理公正价格的人都作过同样的区分。#super[18] 甚至有人说，晚期经院哲学家“似乎很喜欢指出，货物的公正价格并不对应其内在价值或有用性”。#super[19]

这里是同一异议的另一种可能解释。对公正价格理论而言，决定事物价格的是事物实体所固有的属性。用亚里士多德术语说，这可能是“偶性”，例如事物的颜色、重量或其他类似特征；也可能是其“本质”，即它是什么种类的东西。例如，如果是猫，就是其“猫性”；如果是狗，就是其“狗性”。或者，即使不是其本质，至少也是同一事物的本质品质——亚里士多德术语中的“必然偶性”或“属性”，例如其为“理性的”或“有感觉的”。但由于实体、属性、本质以及其他类似事物的形而上学范畴建立在已不可信的亚里士多德形而上学之上，公正价格理论必定是错误的。尽管这一论证的某种版本很可能处于对公正价格理论持怀疑态度的核心，却很难找到对其的明确陈述。亚里士多德本质主义是错误的，如今被视为无争议，并且在许多关于法哲学的写作中通常被默认为隐含前提。#super[20] 然而，它也被明确当作拒绝建立在亚里士多德范畴之上的现代合同法解释的理由。一个恰当的例子是丹尼斯·帕特森（Dennis Patterson）对詹姆斯·戈德利（James Gordley）主张的回应：戈德利声称我们需要回到亚里士多德才能理解现代合同教义。帕特森这样反对戈德利对合同理论的总体进路：

#quote-block[
  你似乎遗憾当代合同理论家未能产生一种像亚里士多德那样的形而上学理论，一种能够回答哲学家对“一种新的、正确的合同理论”之要求的理论（James Gordley, _The Philosophical Origins of Modern Contract Doctrine_ 第 222 页）。如果怀旧确实是一种情绪，那么这种怀旧就有问题，即使不算错位。亚里士多德在本质上错了：你并不否认这一点。但如果亚里士多德在本质上错了，那么他就从未拥有过正确的合同理论。如果他从未拥有过正确的合同理论，那么我们的怀旧就是对一个虚幻对象的怀旧。如果我们怀旧的对象（一种形而上学上正确的合同理论）是虚幻的，那表明我们的怀旧本身可能同样空洞无物。#super[21]（着重号为笔者所加）
]

对公正价格的怀旧是否同样错位？我们能否把同样的论证适用于公正价格理论，声称如果亚里士多德在本质上错了，那么对正确公正价格理论的追寻就是虚幻的？答案显然是否定的。首先，从逻辑上说，并非如果某种哲学 x 蕴含某种理论 y，那么拒绝 x 就蕴含拒绝 y。事实上，重构该论证的一种方式如下：

+ 如果亚里士多德关于本质的看法正确，那么就可能有一种正确的公正价格理论。
+ 亚里士多德关于本质的看法并不正确。

因此：

+ 不可能有一种正确的公正价格理论。

如所述，该论证犯了否定前件谬误（一种形式谬误，即因为同一条件句的前件为假而断定其后件为假）。由于否定前件是形式谬误，如果该论证还有另一个并非形式上无效的看似合理版本，这样重构它就不够宽容。帕特森（或试图将其关于合同的原始论证适用于公正价格学说的其他人）可以回答说，这并非对其论证最宽容的重构。

也许以下重构会更好：

+ 如果亚里士多德关于本质的看法错误，那么正确的公正价格理论就不可能。
+ 亚里士多德关于本质的看法错误。

因此：

+ 正确的公正价格理论不可能。

这一论证形式上有效，但前提（1）为假。正确的公正价格理论并非只有在亚里士多德本质主义成立时才可能，即便对经院哲学的公正价格学说而言也是如此。事实上，至少按照阿奎那的观点——笔者认为他是经院传统最具代表性的作者#super[22]——决定价格的并非事物的本质或实体，而是其对买入或卖出目的的有用性。#super[23] 事物实体、数量或品质上的缺陷确实意味着降低其价格，#super[24] 但仅当该缺陷与出售该物的特定用途相关联、从而给买方造成损失机会时才是如此。#super[25] 因此，如果买方想要一匹马，她不能责怪卖方给她一匹瘸腿的马而非一匹快马，除非她明确要求一匹赛马。#super[26] 但如果她买了一匹赛马却收到一匹瘸腿的，卖方就必须通过调整价格来补偿该缺陷，因为所欠缺的品质对买方的目的具有重要意义。因此，所交换之物的个别特征——其实体、数量与品质——在价格中得到考虑，但只是作为实现当事人特定目的的手段，而非就其本身而言。

上述关于经济价值建立在事物对当事人特定目的之有用性之上的论述，使我们能够将经济价值与内在价值区分开来。事实上，它们表明，事物的经济价值可以取决于该物的非内在（关系性）属性，同时这些属性仍然是该物的属性。为进一步说明这一点，让笔者借用拉比诺维茨与伦诺-拉斯穆森的例子：戴安娜王妃的裙子。#super[27] 这条裙子之所以有价值，是因为它曾属于戴安娜王妃：裙子的价值来自裙子内在属性之外的某物的重要性。事实上，同一条裙子无论由谁穿过，都具有相同的内在特征，但若由他人穿过便几乎没有价值。戴安娜王妃裙子的价值取决于它曾属于戴安娜王妃这一非内在（关系性）属性。然而，曾属于戴安娜王妃仍然是那条裙子的一个属性。

现在，有人可能想把“糟糕形而上学论证”再推进一步。公正价格的怀疑者可能想声称：无论亚里士多德本质主义是否成立，公正价格理论很可能无法避免承诺关于价值的极不可信形而上学信念。#super[28] 事实上，如果存在公正价格这种东西，那么公正价格理论家就必须说明公正价格属于何种实体；一旦做到这一点，他或她就必须建立一种不预设任何不可信价值形而上学信念的公正价格解释。经济价值与道德价值之间的关系是价值理论中的主要问题之一，而这里提出的过度谦逊的价值形而上学进路似乎完全回避了这一重要哲学问题。

笔者承认这一异议很有道理。如何关联道德价值与经济价值是一个极其困难的问题；除非我们能解决它，任何公正价格理论都将是不完整的。#super[29] 然而，笔者认为，我们并非必须先解决关于价值的元伦理辩论才能推进公正价格理论；因此，把关于经济价值的形而上学辩论简单地括起来，并无问题。事实上，我们对其他概念一直都是这样做的。例如，我们讨论责任、正义、权利及相关概念，而无需先解决关于自由意志是否存在或决定论是否为真的长期争论。在笔者看来，这种括置策略毫无问题。正如 P. F. 斯特劳森著名地——尽管有争议地——论证的，我们道德实践的合理性并不取决于决定论的真假。#super[30] 出于同样理由，公正价格理论的合理性并不取决于道德实在论、亚里士多德本质主义或任何其他元伦理观点的真假。

此外，回应“糟糕形而上学论证”的目的并非表明公正价格理论对道德价值不作任何假定（毕竟它是公正价格理论），而是表明它并不预设一种关于经济价值的形而上学解释。笔者承认，将经济价值建立在事物内在属性之上是一种相当不可信的经济价值解释，会导致荒谬后果（例如上文所指出的老鼠可能比钻石更有价值的可能），但笔者否认这种经济价值解释对公正价格理论是必要的。相反，笔者提出，一种关系性的价值解释——基于事物有用性的解释——便已足够。

诚然，公正价格的怀疑者可能发现，关系性的经济价值解释——相对于内在或本体论解释——同样蕴含极不可信的形而上学假定。然而，笔者看不出为何会如此。笔者认为，举证责任在怀疑者一方。

总之：“糟糕形而上学论证”是谬误的。尽管回应它使我们看到，公正价格理论不必为了成功而建立在亚里士多德本质主义之上，但若想推进关于价格规范性的讨论，我们就必须超越这一论证，另寻他处。

== 3. 价值无涉经济学论证

对公正价格理论最具影响力且最明确的摒弃之一来自可称为“价值无涉经济学论证”的论证。#super[31]根据这一论证，公正价格观念的问题不在于其可疑的形而上学承诺，而在于公正价格理论所代表的那类探究：对经济活动的规范性探究。公正价格理论将是一种理论事业，它未能区分描述性与规范性，未能区分关于价格的事实命题与我们对这些价格的价值判断或规范态度。

英国哲学家 R. G. 科林伍德正是基于这些理由摒弃公正价格观念本身。他认为，经济学的科学性质逻辑上蕴含对价格规范性的摒弃。由此将得出如下结论：

#quote-block[
  因此，价格不可能通过参照正义观念或任何其他道德概念来确定。公正价格、公正工资、公正利率，都是术语矛盾。一个人应当为其货物与劳动得到何种回报的问题，是一个完全没有意义的问题。唯一有效的问题是，他能为其货物或劳动得到何种回报，以及他是否应当出售它们。#super[32]
]

令人惊讶的是，他也认为对公正价格或公正工资的要求是一种理性要求，值得仔细考虑：

#quote-block[
  一旦把任何道德动机引入经济问题，该问题就不再是经济问题，价格、工资或利率就变成了赠礼。但对公正价格或公正工资的要求并非仅仅是思想混乱……

  对公正工资——由法律或道德而非经济标准确定的工资——的要求是一种理性要求，值得给予尊重的关注，如果它基于这样一种信念：本不应存在的特殊情形，诱使某些挣工资者接受低于若消除这些情形时他们会接受的工资。如果此类情形存在，就应当予以消除，例如通过立法；而由于这种立法会提高某些人的工资，如此提高的工资或可松散地描述为法律确定的工资。但真正确定它们的是市场中的供求关系，法律在其中保障公平议价。总之，这一要求是合理的，只要它要求的是修正社会状况的立法，而非直接控制工资的立法——后者是不可能的，因为任何由非经济考量确定的工资都不再是工资。#super[33]
]

科林伍德怎么能一方面认为公正价格观念本身是“术语矛盾”，#super[34] 同时又声称对公正价格的要求是“理性要求”#super[35]？对某种“完全没有意义”#super[36] 之物的要求，怎么能也值得“尊重的关注”#super[37]？如果科林伍德关于由任何规范标准确定的价格都是矛盾或无意义的说法被按字面理解——哈耶克就是这样理解的#super[38]——那么这一主张似乎得不到科林伍德自身论证的支持。

真相似乎是：科林伍德并不真的相信公正价格观念是矛盾的，尽管他相信自己相信。套用 G. A. 科恩论马克思的话，可以说科林伍德误以为自己相信价格不可能不公正，因为他对经济学——以及由此对价格——的本性感到困惑。#super[39]

这一困惑的原因在于，科林伍德不清楚经济事实（价格、工资、利率等）能否部分地由规范考量确定。事实上，科林伍德的论证在以下两个主张之间含混不清：

+ 经济事实必然由经济理由确定，以及
+ 经济事实排他性地由经济理由确定。#super[40]

正是这种含混使他能够声称公正价格是术语矛盾（因为价格排他性地由经济理由确定），同时又承认对“法律保障公平议价的市场中由供求关系”#super[41] 确定的价格的要求仍然是理性要求（因为价格必然由经济理由确定，但并非排他性地：部分由规范理由确定的价格，只要也由经济理由确定，就仍然是价格）。科林伍德绝对否认的唯一一点——因为由（1）与（2）共同蕴含——是价格排他性地由非经济理由确定的观念。

尽管两个主张都可说是错误的，但只有（2）与引入使法律官员能够区分公正与不公正价格的规范标准不相容。事实上，法律若不把道德考量引入经济事实的确定，就无法保障公平议价。保护公平议价的法律根据道德与正义理由规制市场，使这些市场中的价格至少部分由法律与道德考量确定。

如果科林伍德承认——正如他明确承认的——价格对规制市场交易的规则与制度所引入的规范考量敏感，从而承认经济事实并非完全没有规范要素——换言之，如果我们把科林伍德的主张理解为：价格必然但非排他性地由经济理由确定——那么就会出现一种不那么论战化、笔者认为更宽容的科林伍德论证解读。这种解读表明，他关于公正价格的看法比其如今著名的言论所显得的更为明智（事实上也更符合他对此事的最终思考，即在他去世前一年出版的《新利维坦》中所表达的）。#super[42] 在下文中，笔者想提出：科林伍德对公正价格观念本身的摒弃，最好被理解为对一种特定公正价格构想的摒弃——即公正价格是由供求关系确定的价格——并支持另一种公正价格构想：嵌入价格中的公正性特征并非建立在市场规律之上，而是建立在交换的背景条件之上。

科林伍德有什么理由相信主张（2），即价格排他性地由经济考量确定？与许多同时代人一样，科林伍德相信价格不可能不公正，因为他相信这逻辑上蕴含于经济话语的价值无涉性质。#super[43] 根据这种观点，处于公正价格观念核心的描述性与规范性的纠缠会扭曲我们对价格的理解。价格将是关于世界的事实，由供求规律确定的事实，而价格分析因此将是对这些经济事实的研究。如果这是正确的，那么价格既非公正也非不公正，因为事实既非公正也非不公正。

然而，将经济学视为价值中立学科的图景并不准确。#super[44] 社会科学哲学家的当前共识是：一种不包含价值假定的纯粹描述性人类行动经济理论是不可能的。阿马蒂亚·森终身致力于这一观念，希拉里·普特南的《事实/价值二分法的崩溃》进一步为如下观念提供了分析支持：就经济学中的命题话语而言，事实与价值无法截然分开。#super[45] 正如拉塞尔·哈丁所言，不存在“没有实质价值的理性选择”。#super[46] 即便在经济学中也是如此。#super[47]

尽管如此，要点在于：指出价格是经济事实并不能推出主张（2）。因为即使价格是经济事实——由经济考量确定的事实——就主张（2）的目的而言，经济事实也是错误类型的事实。要使（2）成立，经济事实应当类似于原始事实或自然事实，因为这类事实不能被道德考量确定。然而，以这种方式看待经济事实——以及由此看待价格——似乎很奇怪。在下文中，笔者通过提出价格——代表商品交换价值的量——最好被设想为一种社会事实，即制度性事实，来阐发这一主张。

商品价格并非只是不管任何人意志如何都恰好如此的东西。在这个意义上，价格不同于风暴或洪水等纯自然事实，因为后者的存在不依赖于我们对它们拥有任何信念或其他命题态度。相反，社会种类部分由与它们打交道的人的信念与命题态度所构成。让笔者借用麦金太尔的以下例子来说明这一点：#super[48]

#quote-block[
  *脑损伤与粒子理论*。假设有一种广泛传播的疾病，导致局部脑损伤，使我们丧失关于原子与分子的全部信念与概念，从而在我们的语言或实践中不留此类概念与信念的痕迹。
]

在此情形中，毫无疑问，在我们的概念与信念丧失之后，原子与分子仍会存在。正如麦金太尔所指出的，“粒子理论中现在为真的事情没有一件会因此变为假”。#super[49] 但现在考虑以下情形：

#quote-block[
  *脑损伤与价格*。假设有一种广泛传播的疾病，导致局部脑损伤，使我们丧失关于货币与价格的全部信念与概念，#super[50] 从而在我们的语言或实践中不留此类概念与信念的痕迹。
]

在此情形中，结果是清楚的：在我们丧失关于价格与货币的信念之后，便不存在价格与货币这种东西。原因在于，价格并非原始事实或自然事实。它们与原子和分子不属于同一范畴。原因也很清楚：货币与价格的存在取决于我们对它们的信念与态度。#super[51]

但还有别的。至少在我们这样的复杂文明社会中，价格并非仅仅由孤立的个人——甚至并非由群体——依据自己的目的与任性来确定。#super[52] 价格是关于价格的制度安排的产物。规制价格的复杂法律规则与制度之网，就是我们所说的价格体系。没有价格体系，就不存在代表交换价值的货币量这种东西。事实上，一个社会中价格的存在需要共同交换媒介（货币）、私有所有权、合同，以及由社会与法律语境生成的其他事实。与货币、#super[53] 税收和私有所有权#super[54] 一样，价格是法律的造物。事实上，价格是制度性事实——即由制度语境生成的事实——最典型的例子之一，如果不是最典型的话。#super[55]

用塞尔的术语说，价格是由构成性规则而非仅仅是规制性规则所规制的事实。规制性规则规制预先存在的行为形式，而构成性规则不只是规制，“它们创造或定义新的行为形式”。#super[56] 它们具有“在语境 C 中，X 算作 Y”的形式。#super[57] 塞尔解释道：

#quote-block[
  当规则纯粹是规制性时，符合规则的行为无论规则是否存在，都可以被给予相同的描述或说明（对“他做了什么？”给出相同回答），只要该描述或说明没有明确提及规则。但当规则（或规则体系）是构成性时，符合规则的行为可以获得若规则不存在便无法获得的说明或描述。#super[58]
]

交换规则是构成性规则。它们并非只是承认并规制预先存在的价格。恰恰相反：它们赋予关于交换的前制度事实以新的意义。因此，只有当我们考虑由规制交换的规则所提供的背景社会与法律语境时，“A 给 B 两枚金属硬币”的原始事实才转化为（即可以被理解为）“A 从 B 处购买四分之一土豆”，或者用稍有不同的术语说，“A 向 B 支付四分之一土豆的价格”。#super[59]

如果构成性规则定义了何者算作 x 的价格，那么将某些事实而非其他事实认定为 x 的价格，便取决于塑造市场体系的、嵌入制度中的规范承诺。制度本身由特定政治共同体的规范承诺所塑造。因此，一个排他性地偏向更高产出的市场体系，往往会把“人们想要 x，无论 x 是什么”这一事实认定为给 x 定价的理由，并把“人们愿意为 x 支付高达 100 英镑”这一事实认定为将 100 英镑算作 x 之价格的理由。相比之下，一个并非排他性地关注更高产出的市场，会把买方支付意愿或能力之外的事实也算作认定商品价格的相关因素。例如，对满足基本需要的规范承诺将使得处方药价格不那么受人们愿意为其支付多少的影响。因此，将药品 x 的价格认定为 10 英镑，将不受某些人愿意为 x 支付 100 英镑这一事实的影响。

一旦承认价格的制度性质，从而纠正科林伍德关于价格话语纯粹描述性的错误，我们现在就可以稳妥地抛弃主张（2）——即经济事实排他性地由经济理由确定——并以符合这一承认的措辞重新表述科林伍德对公正价格观念本身的原始摒弃。尽管科林伍德自己的修辞如此，现在清楚的是，其主张的要点不可能是公正价格观念不可理解。他的要点是：排他性地由供求关系确定的价格既非公正也非不公正，因为供求关系不能充当正义的替身。#super[60]

科林伍德在这一点上当然正确。排他性地由供求关系确定的价格，是在任意时间跨度上的价格总和，不具有任何规范牵引力。事实上，这些价格可能——而且通常是——一长串不公正价格的最终结果。为说明这一点，考虑以下例子：

#quote-block[
  *房价*。我在爱丁堡买了一套房子，被迫支付两倍于当前市场价格的价格。迫使我支付该价格的情形在整个爱丁堡重现了六个月。到该时期结束时，我房子的市场价格等于我为它支付的价格。#super[61]
]

“房价”说明了一种熟悉的经验，也揭示了将供求规律当作规范标准的问题性质。如果我为我房子支付的价格是不公正的，那么导致“房价”中新市场价格的所有价格也必定都是不公正的。但如果供求规律决定正义，那么新的市场价格——一系列不公正价格的总和—— nonetheless 将是公正的。这是一个非常奇特的结果，留下太多问题没有回答。最重要的，正如沃尔什与林奇正确指出的：“一系列不公正的定价实践，加总起来怎么能产生公正价格？”#super[62]

将当前市场价格当作正义标准的另一个问题，在于市场价格的含混与易变性质。人们可能认为，供求规律足以确定某一商品的所谓市场价格。但事实并非如此。例如，考虑确定市场价格的适当时间跨度。我们应当回溯多久来计算某一商品的市场价格？一个月、六个月、一年、十年？时间跨度的选择是一个会显著影响何者算作市场价格（从而算作公正价格）的决定，但供求规律并未提供任何规范指引来在不同时段之间选择。#super[63] 同样的情况适用于确定某一商品的相关市场。经济物品可以获得许多不同甚至不相容的描述。例如，一套房子既可以是消费品，也可以是金融资产。这使物品可以同时属于不止一个市场。此外，它们甚至可以根据给定描述的概括程度属于不同市场（例如，一瓶拉弗格威士忌可以属于“威士忌”市场，或“单一麦芽威士忌”市场，或“艾雷岛单一麦芽威士忌”市场，或“在苏格兰销售的艾雷岛单一麦芽威士忌”市场）。我们所偏好的描述将显著影响一件物品的相关市场应当是什么。相关市场的确定是一个先于何者算作供求关系的决定，而供求规律对此不提供任何指引。

最后，还有与需求观念本身相关的问题。#super[64]“需求”（demand）是一个伞形术语，暗示了两个相当不同概念之间的概念同一性：欲望（“偏好”）与需要。正如大卫·威金斯所指出的，职业经济学家通常把需要概念化为一种特殊的欲望，即一种人们不愿为之付费的欲望。#super[65] 然而，需要并非欲望的一种类型。区别在于：欲望与偏好或欲求一样，排他性地取决于主观状态；而需要还取决于世界中的客观状态，即某人或某物茁壮成长所必需的一切。威金斯如此解释：

#quote-block[
  如果我想拥有 x，且 x = y，那么我并不必然想拥有 y。如果我想吃一只牡蛎，而那只牡蛎就是会把我送入湮灭的牡蛎，那并不能推出我想吃那只将我送入湮灭的牡蛎。但需要则不同。我只有可能需要拥有 x，只要任何与 x 同一的东西都是我需要的。因此，与“欲求”或“想”不同，“需要”显然不是一个意向性动词。我所需要的并不取决于思想或我的心灵运作（或不仅取决于这些），而取决于世界的样子。再者，如果一个人因为某物是 F 而想要它，他相信或怀疑它是 F。但如果一个人因为某物是 F 而需要它，那么它就必须真的是 F，无论他是否相信如此。#super[66]
]

因此，与欲望不同，需要取决于世界中的客观状态。该客观状态在于某人或某物茁壮成长所必需的一切。#super[67] 需求概念并不具有这种与茁壮成长的必然联系。

此外，“需求”——如在“供求规律”一语中所使用的——意指在市场中得到记录的需求：有效需求。有效需求是有货币支持的需求：没有货币支持的需要与欲望不算作需求。这是不把由供求关系排他性地确定的价格观念当作在规范上适当的公正价格标准的又一个理由。如此理解，市场价格“排除了边缘化社区成员，他们的资源不足以负担需求曲线上的位置，从而阻止他们对通行价格（即市场价格）应当为何有发言权”。#super[68]

到此时也应当清楚，科林伍德关于对公正价格的要求就是要求消除不公正交换背景条件的主张也有其道理。因为除其他事项外，它就是对关于价格的公正制度安排的要求。#super[69] 价格体系的适当运作对整个社会极为重要。如果某些商品价格过高或过低，整个社会都会受影响。因此，价格计算不能完全留给某一个人。我不能随心所欲地定价，因为价格可以说也“属于”共同体，共同体将就某件物品的应付价格作出某些决定。在某种程度上，我作为共同体的代表而非孤立的个人进行买卖。这正是合同法首先存在的原因。因此，例如，在何种条件下（如果有的话）添附（accesio）、交付（traditio）或时效取得（usucapio）算作取得财产权的有效形式，某类物品是否根本可以成为私有财产，或者财产权实际包含什么，都以非常特定的方式界定了物品应当被交换的底层条件。#super[70]

这里不是展开“公正价格是在公正制度安排下能够获得的价格”这一观念的地方。笔者在此想指出的是，承认科林伍德将公正价格理解为源自公正交换背景条件的价格是正确的，也蕴含公正价格理论方面的另一平行承认。因为这一承认表明，至少概念上可能在不援引交换平等或交换正义作为道德标准的情况下谈论公正价格。换言之：如果没有前制度价格，那么也就没有前制度意义上公正的价格。#super[71] 正如经院神学家多明戈·巴涅斯（Domingo Bañez，1654）所说，“自然法中没有公正价格，只有实在法中有”。#super[72]

这一承认的结果是：为了推进公正价格理论，原始经院哲学公正价格学说需要部分修正，并以更趋多元主义的价格证成进路加以补充，从而能够容纳某些价格可由交换正义之外的准则得到规范证成这一事实。总之：尽管科林伍德的异议作为对公正价格理论的异议失败了，但它成功说明了价格证成可以与对交换平等（即交换正义）的关切分离的一种方式。

最后一点思考：价格的制度性质对主张（1）——即经济事实必然由经济理由确定——也有意涵。其意涵是：这一主张似乎只有在我们特设一个关于工资与价格的定义——一个不追踪我们在日常语言中使用这些概念的方式的定义——时才成立。让笔者用一个例子来说明这一点：

#quote-block[
  *固定价格*。P 生活在一个价格由“睿智共产主义者”确定的国家，他是该国长老之一，被认为拥有一种神圣天赋，使他在认识上能够通达一切事物的价值。睿智共产主义者把四分之一土豆的价格定为 2 英镑。P 去商店买四分之一土豆。杂货商告诉 P，四分之一土豆的价格是 2 英镑。P 为四分之一土豆支付了 2 英镑。
]

科林伍德必定声称，睿智共产主义者没有确定四分之一土豆的价格，杂货商没有告诉 P 四分之一土豆的价格，P 也没有为那些土豆支付价格。这似乎反直觉。说 P 为那些土豆支付了价格，与我们对“价格”一词的通常用法并无矛盾。诚然，科林伍德可以干脆硬着头皮违反我们关于“价格”一词用法的语言惯例。然而，笔者认为这口钉子太大，难以下咽。除了固守价格必然由供求关系确定这一定义性主张外，笔者看不出还有什么动机去否认 P 为那些土豆支付了价格。在笔者看来，科林伍德的立场就像一个人相信所有天鹅都是白的，而在看到一只黑天鹅后，否认黑天鹅是真正的天鹅。

注意，如果人们肯定排他性地由非经济考量确定的价格是错误的应付价格，或者 P 支付的价格是不公正的，这一异议便瓦解了。但这不是科林伍德的主张。他的主张是：这样的价格不再是价格。然而，如果我们按上文建议的方式重新解释他关于公正价格的立场——即支持公正价格是在公正交换背景条件下获得的价格——那么“固定价格”例子的问题就在于：那些价格将是不公正的（至少按科林伍德看）——因为它们由不公正的制度安排（用科林伍德的话说，不能保障公平议价的安排）所生成。

== 4. 同意论证

基于同意的合同义务解释中最具影响力者——以及随之对经院哲学公正价格学说的摒弃——是霍布斯将正义解释为同意。根据霍布斯，“不义的定義不外乎是不履行契约。凡不违反契约的，就是正义的”。#super[73] 此外，霍布斯声称，“一切被订约之物的价值由订约人的欲望衡量，因此公正价值就是他们乐意给予的价值”。#super[74]

霍布斯的公正价值观念是自由主义摒弃非选择性义务的一个典型例子；这种摒弃在十九世纪以所谓的合同“意思理论”在私法中凝结成形。#super[75] 塞缪尔·威利斯顿提出，类似现象也出现在经济理论中，在那里斯密、李嘉图、边沁与约翰·斯图亚特·密尔“相继坚持把议价自由作为进步的基本且不可或缺的条件”。#super[76]

同意理论是一种还原论理论。它贬低大多数法系赋予针对交换不平等之私法救济的角色，并把价格差异解释为不过是同意底层缺陷的征示——这一缺陷反过来解释了救济的必要。换言之，同意理论倾向于把公正价格理论的被解释项——受公正价格关切塑造的法律规则与制度——当作无关紧要而打发掉。它倾向于把被解释项解释掉。

然而，把被解释项解释为不过是同意的征示，其动机至少初看并不清楚。至少存在初显理由，按这些法律规则与制度本身的意义来对待它们，即把它们视为把实质正义标准引入合同法的规则与制度。此外，仅有同意似乎既不能解释法院处理严重差异案件的方式——法官似乎并非基于当事人是否真的同意了合同中的价格来裁判，而是基于合同中约定的价格是否根据某种规范标准得到证成#super[77]——也不能解释除诸如错误、虚假陈述、欺诈（dolus）、强迫或恐惧（metus）等传统合同同意瑕疵救济之外，为何还要有专门针对价格差异的救济。针对交换不平等的救济在大多数法系中如此普遍这一事实本身，就有理由相信我们的法律制度正试图把握一种特定类型的不公，而把交换差异框定为单纯的同意问题不足以把握它。把价格差异框定为同意问题，似乎是试图把每一种合同不公都化约为单一模式——缺乏同意。但这是以实际上扭曲法律中价格差异救济的含义以及传统合同同意瑕疵救济为代价的，后者如今被扩展以应对超出其原始适用范围的新情形。#super[78]

然而，如果同意理论家所声称的是真的，那么我们就有理由以同意来解释被解释项，并摒弃这样一种观念：关切公正定价的制度试图把不同于同意的实质正义标准纳入合同法。因此，相关问题是：能否在公正价格与同意的价格之间建立联系？我们能给出什么论证来认为同意的价格也是公正的？

艾伦·韦特海默（Alan Wertheimer）提供了同意论证的一个看似合理的重构。他的重构对我们的目的有帮助，因为它使我们能够解释同意、关于价值来源的经济学辩论以及自主在价格证成中的作用之间的关系。韦特海默对同意论证的重构如下：

+ 一项交易只有在 B 从交易中获得的价值低于按某种基准 B 应当获得的价值时才是不公平的。
+ 同一物品对不同人或在不同时间可以具有不同价值。
+ 物品对交易当事人的价值由他们准备进行交易的价格所显示。
+ 如果 B 自愿同意为一物品支付（或给予）X，这表明 B 就其所放弃的东西获得了充分补偿。#super[79]

在韦特海默自己对该论证的评估中，他接受主张（1），并视主张（2）为“显然为真”。#super[80] 笔者不想否认这些主张各自看来都无问题，也不想否认它们可以同时为真。然而，由于（2）涉及价值是主观且可变这一观念，而（1）诉诸一个客观基准来判断某人所得是否多于或少于其应得，人们可能疑惑这两个主张如何能结合。如果同一物品对不同人可以有不同价值，那么按定义，似乎不可能提供一个客观基准来判断该物品是以高于还是低于其公正价格买入或卖出的。若如此，公正价格观念本身便几乎没有意义。但这是真的吗？价值的主观性是否与肯定价格的客观规范标准不相容？

答案是否定的。肯定价值是主观的，只意味着在关于价值来源的辩论中采取立场。它是对“经济价值从何而来？”这一问题的看似合理的回答。肯定公平定价的客观标准是可能的，则是一个规范主张，它肯定价格可以受制于不依赖当事人主观评价的规范标准。它不是对价值来源问题的回答，而是对“什么证成价格？”这一问题的回答。例如，完全可能同时主张：（1）某种处方药的经济价值由 20 英镑的价格所代表，因为该价格最好地代表了某一时点产品的相对稀缺性；（2）从规范视角看，20 英镑的价格是不被证成的，因为该价格利用了买方的需要，从而违反了交换正义的要求。诚然，如果规制交换的规则旨在确定例如劳动与生产成本而非相对稀缺性，那么某些价格肯定将非常不同于现在。但价格证成问题仍需回答。事实上，没有任何东西阻止反映处方药生产成本的价格具有剥削性或在其他方面不公正。

此外，若不首先确定那个被某种规范标准视为不公正的价格本身，就不可能谈论不公正的价格。经济学中关于价值来源的辩论，是关于确定何者为一物价格的准则的辩论。公正价格辩论，则是关于能否根据规范标准评价如此确定之价格的辩论。声称经济价值的来源是主观的，并不蕴含评价经济价值的规范标准也应当是主观的。

主张（3）作为对当事人议价过程结果的描述似乎也为真。正如韦特海默所指出的，这一前提就其本身而言“只是确立当事人对所涉物品有各自的保留价格”。#super[81] 买方的保留价格是她愿意为物品支付的最高价格；对卖方而言，是她愿意接受的最低价格。因此，物品对当事人的价值将由他们同意交易的价格来代表。然而，该论证的问题在于（4），它似乎不能从（3）推出。韦特海默一语中的：“（主张 3）并不表明在他们的保留价格所确立的议价区间内的任何价格都是公平的。因此，即使（3）为真，也几乎不能推出（4）为真。”#super[82] 换言之：（4）只有在当事人可以同意的价格区间（各方的议价区间）与定价正义（对各方所放弃之物的充分补偿）之间存在必然联系时才成立。任何同意正义理论的核心挑战都在于找到正义与同意之间的必然联系。我们如何从同意走向正义？

确认正义与同意之间联系的一个有力候选是自主价值。笔者在此不分析自主是否真的能提供正义与同意之间的必然联系。笔者目前想指出的是：同意论证远非对公正价格概念的摒弃，而是涉及一种替代性的定价正义构想，一种基于正义与同意之间联系的构想。事实上，霍布斯并未说公正价格不存在。相反，他声称公正价格是订约当事人愿意同意的价格，“他们乐意给予的价值”。#super[83] 同意理论是一种正义理论，源于它的价格构想是关于价格应当为何的构想。根据这种公正价格构想，公正价格在于当事人在交换中约定的任何价格。

现在，有人可能试图抵制这一结论，提出该论证的一个版本，使其不受笔者“同意理论家实际上在提供自己的公正价格构想”这一主张的影响。#super[84] 因为（1）拥有一种合同正义构想与（2）拥有一种公正价格构想（甚至拥有一种价格构想）之间确实存在区别，肯定（1）并不必然蕴含也肯定（2）。你可以有（1）而没有（2）。同意理论是一种合同正义理论，但不必然是公正价格理论。

笔者当然同意这一点。笔者在此的论点非常谦逊，只适用于同时也是“价格”构想的合同正义构想，但这类构想可能想否认自己也是公正价格构想。也就是说，它只适用于这样的合同正义构想：它们声称，因为它们是基于同意的合同正义构想，所以不存在“公正价格”这种东西，因为价格也由同意决定。笔者论证说，更好的说法是，在这种合同正义构想内部嵌入了一种公正价格理论，即公正价格是当事人同意的价格。

这看来可能只是一个纯术语问题，但笔者认为它要紧，因为正如本文通篇所强调的，它使我们看到公正价格理论不止是排他性地承诺交换正义作为唯一能够证成价格的价值。也就是说，存在“经院哲学公正价格学说”之外的公正价格构想或理论。

== 5. 哈耶克式公正定价（兼结语）

本文第 2 节聚焦于“糟糕形而上学论证”（即认为公正价格理论与已失势的亚里士多德本质主义不可分割地联系在一起的观念），并表明无论怎样重构，该论证都是谬误的，没有为摒弃价格规范性的可能性提供根据。

第 3 节处理科林伍德对公正价格观念本身的著名异议。笔者将其论证称为“价值无涉经济学论证”。在指出科林伍德的异议建立在对经济话语纯粹描述性质的误解之上以后，笔者尝试把他反对公正价格观念本身的论证重构为：反对将定价正义等同于供求关系，并支持一种制度性的定价正义进路——根据该进路，公正价格是源自公正制度安排的价格。由于制度可以由不同规范承诺塑造，制度进路使我们能够对价格证成采取更趋多元主义的进路，这蕴含对经院哲学公正价格理论进路及其把交换正义作为唯一价格证成来源之承诺的部分改革。

第 4 节处理“同意论证”（即认为公正价格不外乎当事人决定进行交易的价格的论证）以及该论证在经济学中的结构类似版本，即对公正价格的“边际主义异议”。与前一个论证一样，笔者试图表明，同意论证并未给我们理由彻底摒弃公正价格观念。恰恰相反：它为我们提供了一种替代性的定价正义构想，一种将正义与同意联系起来的构想。不过笔者也论证说，正义与同意之间的联系存在问题，我们需要一个进一步的前提来把同意与正义联系起来。笔者提出，自主价值或许可以作为连接同意与正义的缺失前提。

笔者想以关于弗里德里希·哈耶克的一点简短评论结束本文；他是另一位著名摒弃公正价格观念的作者。

哈耶克著名地声称，放弃“对公正价格徒劳的中世纪式追寻”#super[85] 是经济增长的必要条件。对哈耶克而言，市场秩序只有在以下情况下才能发展：

#quote-block[
  当人们放弃了一千年来为发现实质公正的价格或工资所作的徒劳努力，晚期经院学者承认它们是空洞的公式，并转而教导说，由当事人在市场中的公正行为所确定的价格，即在没有欺诈、垄断与暴力的条件下达成的竞争价格，就是正义所要求的一切之时。#super[86]
]

哈耶克认为自己的论证是对公正价格概念的摒弃，但实际上他提出——并混淆了——不是一种也不是两种，而是三种公正价格的替代构想。第一种是基于同意的公正价格构想（在没有欺诈或暴力的情况下达成的价格）。第二种是作为由当事人公正行为获得的价格的公正价格（由当事人公正行为确定的价格就是正义所要求的一切）。第三种是作为竞争性市场价格的公正价格（在没有垄断的情况下达成的竞争价格）。

诚然，哈耶克把竞争性市场价格等同于由当事人公正行为获得的价格，而哈耶克解释中“公正行为”的要件既是最低限度的（无欺诈与暴力），又与同意相关，因此在某种意义上他仍可声称只支持同意理论的这一版本。然而，竞争性价格与当事人公正行为之间并无必然联系，同样，这两项准则中任何一项与同意之间也无必然联系。事实上，可以设想未经同意的竞争性价格，也可以设想非竞争性的经同意价格。

哈耶克在公正定价上的不一致观点——一方面声称支持彻底摒弃公正价格观念本身，另一方面实际上肯定公正价格理论的三种可能版本——是公正价格理论在当代学术中地位的一个症候。本文目标之一就是揭示这种不一致。如果前述考量说明了什么，那就是：尽管针对公正价格观念有种种严厉修辞——“术语矛盾”、#super[87]“完全没有意义的问题”、#super[88] 基于“根深蒂固的谬误”、#super[89]“徒劳的中世纪式追寻”、#super[90]“早先时代冻结而无生命的遗物”、#super[91]“由虔诚僧侣发明的模糊概念，他们对商业或经济学一无所知，对市场机制浑然不觉”#super[92]——许多现代对公正价格理论的异议都可以被理解为提供了公正价格的替代构想，而非提供了彻底摒弃公正价格概念本身的根据。以这种方式框定公正价格辩论，避免过分当真当代反经院修辞的诱惑，或许有助于在共同的意义框架内处理辩论各方的优势与局限，在其中每一方都可能对我们理解何谓公正价格有所贡献。

#v(0.6em)
#heading(level: 2, outlined: false)[注释]
#notes((
  [John W Baldwin, ‘The Medieval Theories of the Just Price: Romanists, Canonists, and Theologians in the Twelfth and Thirteenth Centuries’ (1959) 49 Transactions of the American Philosophical Society 1, 8。],
  [World Health Organization, ‘Fair Pricing Forum 2021’ www.who.int/news-room/events/detail/2021/04/13/default-calendar/fair-pricing-forum-2021，2022 年 9 月 23 日访问。],
  [Robert C Hockett and Roy Kreitner, ‘Just Prices’ (2018) 27 Cornell Journal of Law and Public Policy 771。],
  [Jacob Viner, _Religious Thought and Economic Society: Four Chapters of an Unfinished Work_ (Jacques Melitz and Donald Winch eds, Duke University Press 1978) 12。],
  [Ludwig Von Mises, _Human Action: A Treatise on Economics_ (3rd revised edn, 1966) 203。],
  [RG Collingwood, ‘Economics as a Philosophical Science’ (1926) 36 International Journal of Ethics 162, 174。],
  [Collingwood (n 6) 174；引用于 Friedrich A von (Friedrich August) Hayek, _The Constitution of Liberty_ (Routledge 1990) 442 并获赞同。],
  [这种经济价值解释甚至被研究剥削理论的学者共享。见 Alan Wertheimer, _Exploitation_ (Princeton University Press 1996)；Joel Feinberg, _The Moral Limits of the Criminal Law: Harmless Wrongdoing_, vol 4 (New York 1988)；Hillel Steiner, ‘A Liberal Theory of Exploitation’ (1984) 94 Ethics 225；Hillel Steiner, ‘Exploitation, Intentionality and Injustice’ (2018) 34 Economics & Philosophy 369。],
  [Collingwood (n 6) 174。],
  [Thomas Hobbes, _Leviathan: With Selected Variants from the Latin Edition of 1688_ (Edwin Curley ed, Hackett Publishing Company 1994) Part I, Chapter XV [14] [74–76] 94。],
  [Friedrich A (Friedrich August) von Hayek, _Law, Legislation and Liberty: A New Statement of the Liberal Principles of Justice and Political Economy_ (Routledge 1993) 237。],
  [C Thomasius, _De aequitate cerebrina_ II § 14，印作 _Dissertationum Academicorum varii imprimis iuridici argumenti_ III 43 中的 _Dissertatio LXXIII_。],
  [J Barbeyrac, _Le Droit de la nature et des gens, ou système general des principles le plus importants de la morale, de la jurisprudence, et de la politique par le baron de Pufendorf, traduit du latin par Jean Barbeyrac, . . . avec des notes du traducteur; et une préface, qui sert d’introduction à tout l’ouvrage_ (1734) notes 1 and 2 to III v 9。],
  [_De aequitate cerebrina_, II § 14。译文见 Andrea Perrone, ‘The Just Price Doctrine and Contemporary Contract Law: Some Introductory Remarks’ (2014) 122 Rivista Internazionale di Scienze Sociali 217, 6。],
  [Mises (n 5) 203。],
  [Mises (n 5) 203–4。],
  [Plato, _Euthydemus_, 304b，收于 Plato, _Complete Works_ (Hackett Publishing 1997) 743。],
  [Bernard W Dempsey, ‘Just Price in a Functional Economy’ (1935) 25 The American Economic Review 471, 475。],
  [James Gordley, _The Philosophical Origins of Modern Contract Doctrine_ (Clarendon Press 1991) 95。],
  [即使那些认为私法理论应当回归亚里士多德的人（如 James Gordley）也不愿为亚里士多德本质主义辩护。亚里士多德形而上学在多大程度上需要针对批评者加以捍卫，在此不涉及。关于本质主义的当代辩护，见 David S Oderberg, _Real Essentialism_ (Routledge 2007)。],
  [Dennis Patterson, ‘The Philosophical Origins of Modern Contract Doctrine: An Open Letter to Professor James Gordley’ (1991) 1991 Wisconsin Law Review 1432, 1435。],
  [在其《亚里士多德传统中的价格与价值》中，Odd Langholm 识别出经院传统内部的五种主要价值理论，全都源于 Robert Grosseteste 的 _Translatio Lincolniensis_（亚里士多德《尼各马可伦理学》首个完整拉丁译本）所给定的语境。然而，阿奎那对价值的处理虽自成一支，却影响了经院传统中的每一个人，包括那些对价值采取不同进路者。见 Odd Langholm, _Price and Value in the Aristotelian Tradition: A Study in Scholastic Economic Sources_ (Universitetsforlaget 1979) 18 及 passim。],
  [Aquinas, _Summa Theologiae_, II-II q 7 a. 2 ad tertium。],
  [Aquinas (n 23) in c。],
  [Aquinas (n 23) ad tertium。],
  [Aquinas (n 23) q 77 a 3 in c。],
  [Wlodek Rabinowicz and Toni Rønnow-Rasmussen, ‘A Distinction in Value: Intrinsic and for Its Own Sake’ (2000) 100 Proceedings of the Aristotelian Society 33, 41。],
  [笔者感谢 Ismael Martínez-Torres 就此点对笔者的追问。],
  [关于经济价值与道德价值的关系，一般见 Elizabeth Anderson, _Value in Ethics and Economics_ (Harvard University Press 1995)。],
  [PF Strawson, _Freedom and Resentment and Other Essays_ (Routledge 2008) 19。],
  [本节在若干修改后重述了 Joaquín Reyes, ‘Beyond Commutative Justice: Contract Law, Justice, and Just Prices’ (2021) 7 Latin American Legal Studies 143 中的一些论证。],
  [Collingwood (n 6) 174。],
  [Collingwood (n 6) 175–76（着重号为笔者所加）。],
  [Collingwood (n 6) 174。],
  [Collingwood (n 6) 175。],
  [Collingwood (n 6) 174。],
  [Collingwood (n 6) 175。],
  [Hayek (n 11) 243：“如果个体努力要相互匹配，市场经济中为不同种类劳动与其他生产要素所必须支付的价格，尽管会受到努力、勤勉、技能、需要等影响，却不能与这些量中的任何一个相符；而对一个不依赖任何人意志或愿望、而是依赖无人能总体知晓的情势所决定的量而言，正义考量根本说不通。”（着重号为笔者所加）“少数清楚看到这一点并直言不讳的现代哲学家之一，就是 RG 科林伍德。”Hayek (n 11) 332–33 脚注 29。],
  [GA Cohen, ‘Review of Karl Marx’ (1983) 92 Mind 440, 444：“马克思误以为自己不相信资本主义是不公正的，因为他对正义感到困惑。”],
  [Collingwood (n 6) 174：“因此，价格不可能通过参照正义观念或任何其他道德概念来确定”；以及 176：“一旦把任何道德动机引入经济问题，该问题就不再是经济问题。”],
  [Collingwood (n 6) 176。],
  [RG Collingwood, _The New Leviathan or Man, Society, Civilization and Barbarism_ (Clarendon Press 1942) 323 (38.65)：“公正价格概念逻辑上依赖于在交易或交换中行使的自由意志概念”；以及 324 (38.74)：“贫富对比的存在是对文明理想的冒犯；因为它涉及富人在与穷人的一切交往中持续使用一种力；经济力；其本质是迫使穷人在与富人的一切交往中接受或给予不公正价格。”],
  [见 Mises (n 5) 203：“[经济学]是一门理论科学，因此不作任何价值判断”；Hayek (n 11) 231（声称正义概念不适用于市场的自发秩序）及 237–38；Lionel Robbins, _An Essay on the Nature & Significance of Economic Science_ (2nd edn, revised and extended, 1949) vii：“[价值判断]超出实证科学的范围”；以及 148：“经济学处理可确定的事实；伦理学处理评价与义务。两个探究领域不在同一话语平面上。在实证研究与规范研究的概括之间，存在着任何独创性都无法掩饰、任何时空并置都无法跨越的逻辑鸿沟。”],
  [关于经济学中描述性与规范性的联系，见 Daniel M Hausman, ‘The Bond between Positive and Normative Economics’ (2018) 128 Revue d’economie politique 191；Daniel Hausman, _The Inexact and Separate Science of Economics_ (CUP 1992)；Daniel M Hausman, Michael S McPherson and Debra Satz, _Economic Analysis, Moral Philosophy, and Public Policy_ (3rd edn, CUP 2016)；Russell Hardin, ‘The Normative Core of Rational Choice Theory’ in Uskali Mäki (ed), _The Economic World View: Studies in the Ontology of Economics_ (CUP)。],
  [Hilary Putnam, _The Collapse of the Fact/Value Dichotomy and Other Essays_ (Harvard University Press 2002)。],
  [Hardin (n 44) 57。],
  [这些作者进一步发展了一个最初由 JL Austin 等日常语言哲学家在二十世纪五十与六十年代阐发的洞见，随后又被奎因推进一步。日常语言哲学家曾指出混合情形：我们在日常语言中使用的术语既非直截了当的事实性，也非评价性（例如“dainty”“dumpy”或“cruel”）。奎因对信念整体论的捍卫——即我们的信念构成一张每个信念都与其他信念相连的网——使他得以打破分析/综合的鲜明区分以及随之的事实/价值区分。奎因进路的结果是，根本没有办法准确区分评价性主张与描述性主张。这一观念深化了 Austin 发现的意义，因为像“dainty”“dumpy”或“cruel”这样的术语将不只是具有混合含义的例外情况。既然术语整体地与评价成分和事实成分相连，那么找到更多描述性与规范性构成性纠缠的情形就不应如此困难。社会科学与生物医学科学中对种族与性别范畴的分析就是此类纠缠的重要例子。从这个视角看，对公正价格理论批评者的回应因此将是：价格的经济分析也应当被加入种族与性别等混合范畴的清单。],
  [Alasdair MacIntyre, ‘Social Science Methodology as the Ideology of Bureaucratic Authority’ in MJ Falco (ed), _Through the Looking Glass: Epistemology and the Conduct of Enquiry_ (University Press of America 1979)；Alasdair MacIntyre, _The MacIntyre Reader_ (Kelvin Knight ed, Notre Dame Press 1998) 57。],
  [MacIntyre (n 48) 57。],
  [没有价格就没有货币，但反过来不一定成立。没有货币会有物物交换，并且可以说会有价格。],
  [这适用于种类，但不必然适用于每一个别标记。见 John R Searle, _The Construction of Social Reality_ (Penguin Books 1995) 32：“一张单独的美元钞票可能从印钞机落进地板缝里，从未被当作货币使用或想到，但它仍然是货币。在此情况下，一个特定标记实例会是货币，即使从未有人想过它是货币、想到它或使用它。类似地，流通中可能存在一张伪钞，即使从未有人知道它是伪钞，连伪造者也不知道。在此情况下，每个使用该特定标记的人都会以为它是货币，尽管事实上它不是货币。关于特定标记，人们有可能系统地犯错。”；Muhammad Ali Khalidi, ‘Three Kinds of Social Kinds’ (2015) 90 Philosophy and Phenomenological Research 96, 98。],
  [哈耶克认为仅此事实就使正义不适用于市场价格，因为没有人能为其负责。见 Hayek (n 14) 231ff；然而，这是明显的非推论。关于哈耶克市场价格洞见与实质正义构想的相容性，尤其见 Theodore A Burczak, _Socialism After Hayek_ (The University of Michigan Press 2006)；另见 Fernando Atria, ‘Socialismo Hayekiano’ [2010] Estudios Públicos 49。],
  [Christine Desan, ‘Money as a Legal Institution’ in David Fox and Wolfgang Ernst (eds), _Money in the Western Legal Tradition: Middle Ages to Bretton Woods_ (OUP 2016)；Andreas Rahmatian, ‘Money as a Legally Enforceable Debt’ (2018) 29 European Business Law Review 205。],
  [Liam Murphy and Thomas Nagel, _The Myth of Ownership: Taxes and Justice_ (OUP 2002)。],
  [当伊丽莎白·安斯康姆引入原始事实与制度性事实的区分时，她用合同买卖中土豆的价格来说明这一点。GEM Anscombe, ‘On Brute Facts’ (1958) 18 Analysis 69, 69。],
  [John R Searle, _Speech Acts: An Essay in the Philosophy of Language_ (CUP 1969) 33。],
  [Searle (n 56) 35。],
  [Searle (n 56) 35。],
  [关于制度性事实，尤其见 Anscombe (n 55) 69；另见 Searle (n 56)；Neil MacCormick, _An Institutional Theory of Law: New Approaches to Legal Positivism_ (Reidel 1986) 49–76；Neil MacCormick, _Institutions of Law: An Essay in Legal Theory_ (OUP 2007) 11–74。],
  [参 Joseph Heath, ‘On the Very Idea of a Just Wage’ (2018) 11 Erasmus Journal for Philosophy and Economics 1, 31：“市场有一项工作要做，而且做得很好。生产‘公正’工资并不是那项工作。”],
  [该例子经轻微修改取自 Adrian Walsh and Tony Lynch, _The Morality of Money: An Exploration in Analytic Philosophy_ (Palgrave Macmillan 2008) 135。],
  [Walsh and Lynch (n 61) 135。],
  [Walsh and Lynch (n 61) 135。],
  [本段见 David Wiggins, ‘Claims of Need’ in _Needs, Values, Truth_ (3rd edn, OUP 1987) passim，尤其 5–9, 25–26；Scott Meikle, _Aristotle’s Economic Thought_ (OUP 1995) 119–21。另见 Daryl Koehn and Barry Wilbratte, ‘A Defense of a Thomistic Concept of the Just Price’ (2012) 22 Business Ethics Quarterly 501, 506。],
  [Wiggins (n 64) 5。],
  [Wiggins (n 64) 6。],
  [GEM Anscombe, ‘Modern Moral Philosophy’ (1958) 33 Philosophy 1, 7：“说一个有机体需要那种环境，并不是说例如你想让它拥有那种环境，而是说除非它拥有，否则它不会茁壮成长。”],
  [Koehn and Wilbratte (n 64) 506。],
  [Nick Sage 善意地向笔者建议，人们可以构造一个科林伍德式论证的版本，抵制笔者关于它实际等于某种特定公正价格构想的主张。例如，人们可以主张（1）存在一种“价格”的经济学概念，根据该概念，价格是一个工具理性的自利行动者实际上能够从另一个此类行动者那里获得的货币量，作为做某事或提供某物的回报；（2）正义是关于共同体成员应如何对待彼此的道德标准（这些标准与工具理性无关）。按此观点，我可能接受甚至要求用“正义”考量来确定某些背景条件或制度安排，它们确立了两个工具理性当事人可以讨价还价得出“价格”的语境与约束。然而，如果我们声称通过援引“正义”考量来设定“价格”本身——从而不给工具性讨价还价留下任何运作空间——那么我们就不再拥有“价格”（按笔者此前定义“价格”的方式）。在此，我并非声称公正价格是源自公正交换背景条件的价格，而只是倡导公正的制度安排；同时坚持，只有在我们允许那些安排内部进行工具性讨价还价时，我们才仍拥有笔者所称的“价格”。

  我会反对这样一种观念：把价格视为工具性讨价还价之结果的构想不涉及公正价格构想。也就是说，我会反对有可能存在一种价值中立的价格解释。只要一个人需要为两个工具理性当事人可以在那些公正安排内讨价还价得出价格的体系提供规范证成——例如，一个人相信拥有这种工具性讨价还价体系有价值，因为它促进了一种形式平等主义的正义愿景（形式平等主义，因为它不关心当事人之间的实质平等，也因为它同等对待我们所有偏好，不论其内容）——并且把价格概念化为这种体系的经济结果，那么笔者就会主张，他也在提供一种公正价格理论。为什么？因为此时一个人只有在一物反映该制度所嵌入价值（在此即允许工具性讨价还价的形式平等主义价值）的范围内，才会把某物认定为某商品的“价格”。

  现在，有人可能想抵制这一主张：一个人需要为工具性讨价还价体系提供规范证成。该反对意见会说：通过仅仅描述某种制度安排，我并没有倡导或捍卫它。事实上，我可能对价格体系的存在完全无动于衷。但既然我们有这样的工具性讨价还价体系，那么价格就是这个样子。

  笔者承认，不提供价格的规范证成，并不承诺任何版本的公正价格。然而，由此并不能推出公正价格观念是无意义的。尽管你可能不想提供价格的规范证成，但这并不意味着此种理论不可能；而这就是本文所捍卫的主张。笔者感谢 Nick Sage 就此点对笔者的追问。],
  [例如，见 Joseph Raz, ‘The Rule of Law and its Virtue’ in _The Authority of Law: Essays on Law and Morality_ (OUP 1979)。],
  [Cf Claudio Michelon, ‘Virtuous Circularity: Positive Law and Particular Justice’ (2014) 27 Ratio Juris 271；Claudio Michelon, ‘What Has Private Law Ever Done for Justice?’ (2018) 22 Edinburgh Law Review 329。],
  [类似地，Andrew Lang, ‘Market Anti-Naturalisms’ in Justin Desautels-Stein and Christopher Tomlins (eds), _Searching for Contemporary Legal Thought_ (CUP 2017) 326：“就资产的市场价值是构成市场的法律秩序的函数而言……市场价格是否为‘正确’价格的问题……与市场所立足的法律秩序是否在规范上证成的问题无法区分。”],
  [D Bañez, _Decisiones de Iustitia et Iure_, tomus quartus (1654) II-II 77 1 272：“Nullum est pretium iustum lege naturali, sed solum lege positiva”。],
  [Hobbes (n 10) Part I, Chapter XV [2] [129–131] 89。],
  [Hobbes (n 10) Part I, Chapter XV [14] [74–76] 94。],
  [见 PS Atiyah, _The Rise and Fall of Freedom of Contract_ (OUP 1979) passim；Gordley (n 19) 161。],
  [Samuel Williston, ‘Freedom of Contract’ (1921) 6 Cornell Law Review 365, 366；另见 Gordley (n 19) 161 ff。],
  [关于此点，见 James Gordley, ‘Equality in Exchange’ (1981) 69 California Law Review 1587, 1645。],
  [哈特作过类似论述，以解释为适应法律“命令”理论而重铸不同法律规则：“这种转换对规则所施加的一致性掩盖了规则运作的方式，以及参与者如何使用规则引导有目的的活动，从而遮蔽了规则在合作性（尽管是竞争性的）社会事业即游戏中的功能。”HLA Hart, _The Concept of Law_ (3rd edn, OUP 2012)。],
  [Wertheimer (n 8) 250。],
  [Wertheimer (n 8) 250。],
  [Wertheimer (n 8) 250。],
  [Wertheimer (n 8) 250。],
  [Wertheimer (n 8) 250。],
  [笔者感谢 Nick Sage 就此点对笔者的追问。],
  [Hayek (n 11) 237。],
  [Hayek (n 11) 237。],
  [Collingwood (n 6) 174；Hayek (n 7) 442。],
  [Collingwood (n 6) 174。],
  [Mises (n 5) 203–204。],
  [Hayek (n 11) 238。],
  [Viner (n 4) 12。此语针对整个经院经济思想。],
  [Raymond de Roover, ‘The Concept of the Just Price: Theory and Economic Policy’ (1958) 18 The Journal of Economic History 418, 418。作者如此刻画现代经济学家关于公正价格学说的看法。],
))

#v(0.8em)
#heading(level: 2, outlined: false)[参考文献]
#reflist(
  [Atiyah PS, _The Rise and Fall of Freedom of Contract_ (OUP 1979)],
  [Atria F, ‘Socialismo Hayekiano’ (2010) Estudios Públicos 49],
  [Anderson E, _Value in Ethics and Economics_ (Harvard University Press 1995)],
  [Anscombe GE, ‘Modern Moral Philosophy’ (1958) 33 Philosophy 1],
  [Anscombe GEM, ‘On Brute Facts’ (1958) 18 Analysis 69],
  [Baldwin JW, ‘The Medieval Theories of the Just Price: Romanists, Canonists, and Theologians in the Twelfth and Thirteenth Centuries’ (1959) 49 Transactions of the American Philosophical Society 1],
  [Burczak TA, _Socialism After Hayek_ (The University of Michigan Press 2006)],
  [Cohen GA, ‘Review of Karl Marx’ (1983) 92 Mind 440],
  [Collingwood RG, ‘Economics as a Philosophical Science’ (1926) 36 International Journal of Ethics 162],
  [Collingwood RG, _The New Leviathan or Man, Society, Civilization and Barbarism_ (Clarendon Press 1942) 323],
  [Dempsey BW, ‘Just Price in a Functional Economy’ (1935) 25 The American Economic Review 471],
  [Desan C, ‘Money as a Legal Institution’ in David Fox and Wolfgang Ernst (eds), _Money in the Western Legal Tradition: Middle Ages to Bretton Woods_ (OUP 2016)],
  [Feinberg J, _The Moral Limits of the Criminal Law: Harmless Wrongdoing_, vol 4 (New York 1988)],
  [Gordley J, ‘Equality in Exchange’ (1981) 69 California Law Review 1587],
  [Gordley J, _The Philosophical Origins of Modern Contract Doctrine_ (Clarendon Press 1991)],
  [Hardin R, ‘The Normative Core of Rational Choice Theory’ in Uskali Mäki (ed), _The Economic World View: Studies in the Ontology of Economics_ (CUP 2001)],
  [Hart HLA, _The Concept of Law_ (3rd edn, OUP 2012)],
  [Hausman DM, ‘The Bond between Positive and Normative Economics’ (2018) Vol 128 Revue d’economie politique 191],
  [Hausman DM, _The Inexact and Separate Science of Economics_ (CUP 1992)],
  [Hausman DM, McPherson MS and Satz D, _Economic Analysis, Moral Philosophy, and Public Policy_ (3rd edn, CUP 2016)],
  [Hayek FA, _Law, Legislation and Liberty: A New Statement of the Liberal Principles of Justice and Political Economy_ (Routledge 1993)],
  [Hobbes T, _Leviathan: With Selected Variants from the Latin Edition of 1688_ (Edwin Curley ed, Hackett Publishing Company 1994)],
  [Hockett RC and Kreitner R, ‘Just Prices’ (2018) 27 Cornell Journal of Law and Public Policy 771],
  [Khalidi MA, ‘Three Kinds of Social Kinds’ (2015) 90 Philosophy and Phenomenological Research 96],
  [Koehn D and Wilbratte B, ‘A Defense of a Thomistic Concept of the Just Price’ (2012) 22 Business Ethics Quarterly 501],
  [Lang A, ‘Market Anti-Naturalisms’ in Justin Desautels-Stein and Christopher Tomlins (eds), _Searching for Contemporary Legal Thought_ (CUP 2017)],
  [Langholm O, _Price and Value in the Aristotelian Tradition: A Study in Scholastic Economic Sources_ (Universitetsforlaget 1979)],
  [MacCormick N, _An Institutional Theory of Law: New Approaches to Legal Positivism_ (Reidel 1986)],
  [MacCormick N, _Institutions of Law: An Essay in Legal Theory_ (OUP 2007)],
  [MacIntyre A, ‘Social Science Methodology as the Ideology of Bureaucratic Authority’ in MJ Falco (ed), _Through the Looking Glass: Epistemology and the Conduct of Enquiry_ (University Press of America 1979)],
  [MacIntyre A, _The MacIntyre Reader_ (Kelvin Knight ed, Notre Dame Press 1998)],
  [Meikle S, _Aristotle’s Economic Thought_ (OUP 1995)],
  [Michelon C, ‘Virtuous Circularity: Positive Law and Particular Justice’ (2014) 27 Ratio Juris 271],
  [Michelon C, ‘What Has Private Law Ever Done for Justice?’ (2018) 22 Edinburgh Law Review 329],
  [Murphy L and Nagel T, _The Myth of Ownership: Taxes and Justice_ (OUP 2002)],
  [Oderberg DS, _Real Essentialism_ (Routledge 2007)],
  [Patterson D, ‘The Philosophical Origins of Modern Contract Doctrine: An Open Letter to Professor James Gordley’ (1991) 1991 Wisconsin Law Review 1432],
  [Perrone A, ‘The Just Price Doctrine and Contemporary Contract Law: Some Introductory Remarks’ (2014) 122 Rivista Internazionale di Scienze Sociali 217],
  [Plato, _Complete Works_ (Hackett Publishing 1997)],
  [Putnam H, _The Collapse of the Fact/Value Dichotomy and Other Essays_ (Harvard University Press 2002)],
  [Rabinowicz W and Rønnow-Rasmussen T, ‘A Distinction in Value: Intrinsic and for Its Own Sake’ (2000) 100 Proceedings of the Aristotelian Society 33],
  [Rahmatian A, ‘Money as a Legally Enforceable Debt’ (2018) 29 European Business Law Review 205],
  [Reyes J, ‘Beyond Commutative Justice: Contract Law, Justice, and Just Prices’ (2021) 7 Latin American Legal Studies 143],
  [Robbins L, _An Essay on the Nature & Significance of Economic Science_ (2nd edn, revised and extended, 1949)],
  [de Roover R, ‘The Concept of the Just Price: Theory and Economic Policy’ (1958) 18 The Journal of Economic History 418],
  [Searle JR, _Speech Acts: An Essay in the Philosophy of Language_ (CUP 1969)],
  [Steiner H, ‘A Liberal Theory of Exploitation’ (1984) 94 Ethics 225],
  [Steiner H, ‘Exploitation, Intentionality and Injustice’ (2018) 34 Economics & Philosophy 369],
  [Strawson PF, _Freedom and Resentment and Other Essays_ (Routledge 2008)],
  [Viner J, _Religious Thought and Economic Society: Four Chapters of an Unfinished Work_ (Jacques Melitz and Donald Winch eds, Duke University Press 1978)],
  [Von Mises L, _Human Action: A Treatise on Economics_ (3rd revised edn, 1966)],
  [Walsh A and Lynch T, _The Morality of Money: An Exploration in Analytic Philosophy_ (Palgrave Macmillan 2008)],
  [Wertheimer A, _Exploitation_ (Princeton University Press 1996)],
  [Wiggins D, ‘Claims of Need’ in _Needs, Values, Truth_ (3rd edn, OUP 1987)],
  [Williston S, ‘Freedom of Contract’ (1921) 6 Cornell Law Review 365],
  [World Health Organization, ‘Fair Pricing Forum 2021’ www.who.int/news-room/events/detail/2021/04/13/default-calendar/fair-pricing-forum-2021，2022 年 9 月 23 日访问],
)
