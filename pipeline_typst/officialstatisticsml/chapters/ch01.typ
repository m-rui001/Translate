#import "../template.typ": *

// ============================================================
//  第 1 章  机器学习与官方统计：一篇前言式的导论
// ============================================================

#chapter-head(1, [机器学习与官方统计：一篇前言式的导论], [Machine Learning in Official Statistics: A Preface-Like Introduction])

#block[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  #text(size: 9.6pt, fill: luma(60))[
    *弗洛里安·杜姆佩特*（Florian Dumpert）\
    德国联邦统计局，德国威斯巴登 \
    电子邮箱：florian.dumpert\@destatis.de
  ]
]

机器学习。这到底是个什么东西？我们需要它吗？这难道不是“上面那些人”听说了什么、现在也想要的东西吗？又或者，它其实是计算机极客们声称需要的东西，尽管只不过是个噱头？十年前到十五年前，当统计机构第一次尝试引入机器学习时，人们大概问的就是这些问题，或者类似的问题。早期的采用者当然不是先设计一套战略，再设立一个带有指导委员会和管控性正式矩阵结构的项目。至少以德国为例，联邦统计局有一些同事出于个人兴趣，捣鼓着“新玩意”，琢磨自己职责范围内的应用案例，然后直接上手试一试。当然，没有我们如今许多地方都习以为常的 IT 设备；当然，也没有考虑方法上的细节；当然，没有大规模预处理或高效调参。这些都不重要。重要的是识别出机器学习对统计机构工作的潜力。顺带说一句，早期采用者未必非得是方法部门或 IT 部门的同事，也未必非得是唯一摆弄这类“新玩意”的人。恰恰相反，如果最初的尝试与探索还能得到管理层的支持（而且管理层完全清楚这可能失败并产生沉没成本），那只会大有裨益。这些以及其他进展，一直到机器学习成为日常惯例，在各统计机构和研究所里的推进方式肯定各有不同。杜姆佩特（Dumpert 2024）追溯了德国的历程，布鲁诺等（Bruno et al. 2025）则讲述了意大利一条略有不同的道路。如今，人们普遍认为机器学习（ML）最终会变得“完全平常”，不再是什么特殊的东西。那么，机器学习究竟是什么？也许这是个徒劳的问题。该怎么回答呢？用最初的一个定义（Samuel 1959, p. 211）？

#qblock[
  #set par(first-line-indent: 0pt, leading: 0.8em)
  #set text(size: 9.6pt)
  这里报告的研究关注的是如何为数字计算机编程，使其行为在由人类或动物完成时会被描述为涉及学习过程。……给计算机编程使之从经验中学习，最终应当消除大部分这种繁复的编程工作。
]

还是用西蒙（Simon 1984, p. 28）对“机器应当进行的学习究竟是什么”这一问题的回答？

#qblock[
  #set par(first-line-indent: 0pt, leading: 0.8em)
  #set text(size: 9.6pt)
  学习是指系统中发生的变化，这些变化具有适应性，即它们使系统下一次能够更高效、更有效地完成同样的任务，或完成来自同一总体的多项任务。
]

人们其实并不真正清楚。或者，你是不是列举一些方法，然后说这些就是机器学习？这又会导致例如逻辑回归（无论是否正则化）有时被算作机器学习、有时又不算，取决于教科书。所以这也不是解决办法，而且每个人大概都有自己的理解。我没有答案，也许根本不需要定义。也许是因为并不需要把它与某个概念上的对应物——可能是所谓的“经典统计”——区分开来。如果考察各种文献（作者在此表明自己来自统计学领域），可以发现机器学习总是在反复出现的一些特征：

#bullet-list([
  机器学习常常（尽管并非总是）涉及非参数统计方法，目的在于识别模式与关系。
], [
  从历史上看——但当下正在变化#footnote[参见本书中 Dandl et al. (2025) 一章。]——至少在所谓的监督学习中，重点更多地放在预测上（而较少放在解释上）。
], [
  这些方法用于处理某些任务，而不需要被明确告知解答。
], [
  它们通常是数据驱动的，而不是模型驱动的。
], [
  这些方法的特点是：解空间（即假设空间）往往大到（近似地）包含所有模式与关系。
])

深度学习当然也属于机器学习；而“人工智能”（AI）这个神秘术语也常被当作机器学习的同义词使用。简言之，本书讨论的就是上述意义上的机器学习，也包括 AI/ML，以及深度学习。

== 1.1　官方统计中的机器学习

让我们再回顾一下机器学习在官方统计中（诚然仍然相当年轻）的历史：早期岁月以试错和熟悉课题为特征，也带来了一种文化转变；而今天，其他一些主题和问题正浮上台面。它们虽然都与机器学习高度相关，却是在另一个层面——元层面——上处理各种方面。这并不是说不再有应用案例；恰恰相反。但随着时间的推移，统计机构中也出现了当时无法回答的问题。这并非坏事，反而证明了机器学习在官方统计中的成熟过程。本书有助于记录这一成熟过程的阶段性成果，同时也揭示哪些地方需要采取行动。正如在元层面上很自然的那样，这种行动需求往往不会立刻显现，而是随着时间、从问题到元问题的递进才逐渐浮现。这些问题极其多样，有些还带有官方统计的典型特征（尽管并非官方统计所独有）。在下文对全书的概述中，也会再次评论这些问题。至迟在 2018 年，国际社会就开始探讨如何把机器学习与官方统计结合起来。例如，这促成了联合国欧洲经济委员会（UNECE）高级别小组现代化统计会议（HLG-MOS）机器学习项目，该项目于 2019 年和 2020 年实施。在克洛德·朱利安（Claude Julien）的领导下，项目围绕编码与分类、编辑与插补、图像分析等机器学习应用案例，以及质量和集成等主题展开。#footnote[#link("https://unece.org/sites/default/files/2022-09/ECECESSTAT20216.pdf")[https://unece.org/sites/default/files/2022-09/ECECESSTAT20216.pdf]] 随后几年，在 UNECE 和英国国家统计局（ONS）的领导下又开展了更多项目。#footnote[#link("https://statswiki.unece.org/spaces/ML/pages/266142512/Machine+Learning+for+Official+Statistics+Home")[https://statswiki.unece.org/spaces/ML/pages/266142512/Machine+Learning+for+Official+Statistics+Home]] 来自许多参与国和国际组织的同事讨论了“从想法到有效解决方案”“从有效解决方案到生产”“模型再训练”“基础设施”“训练数据质量”等主题以及众多应用案例。2023 年，在日内瓦举办了一场官方统计机器学习工作坊#footnote[#link("https://unece.org/statistics/events/ML2023")[https://unece.org/statistics/events/ML2023]]，同样讨论了应用案例，并就“官方统计中机器学习的质量方面”和“统计生产的全系统转型”等主题提供了交流与讨论的机会。此外，“应用数据科学与现代方法小组”正在围绕“统计生产中基于机器学习的数据编辑”等主题开展工作。#footnote[#link("https://w3.unece.org/stories/2024/09/mlops_wp/introduction.html")[https://w3.unece.org/stories/2024/09/mlops_wp/introduction.html]]

欧盟委员会和欧盟统计局（Eurostat）也认识到机器学习对官方统计生产的重要贡献，并通过为期四年的 AIML4OS（官方统计中的人工智能/机器学习）项目促进欧洲统计系统内的合作。#footnote[#link("https://cros.ec.europa.eu/dashboard/aiml4os")[https://cros.ec.europa.eu/dashboard/aiml4os]] 除了由应用领域引出的问题（地球观测与卫星影像、编辑、插补、分类与编码、企业层面供应链网络、大语言模型、合成数据）之外，项目还设有关于基础设施、标准、方法、知识转移和培训的总体工作包。共有 16 个国家参与该项目。项目的启动会议于 2024 年 4 月在威斯巴登举行，恰好赶在德国联邦统计局组织的“官方统计中机器学习的基础与进展”国际会议之前。#footnote[#link("https://www.destatis.de/EN/About-Us/Events/Machine-Learning/_node.html")[https://www.destatis.de/EN/About-Us/Events/Machine-Learning/_node.html]] 这次会议有来自 19 个国家的 150 名参会者和 40 多场报告，再次提供了深入交流与社区建设的机会。会议报告所用的幻灯片已公开。#footnote[#link("https://www.destatis.de/EN/About-Us/Events/Machine-Learning/program.html")[https://www.destatis.de/EN/About-Us/Events/Machine-Learning/program.html]] 与此同时，这次会议也为本书提供了绝佳契机。其目的是让会议参与者以及其他敬业的同事有机会总结自己的知识与经验，并以编著的形式向公众提供。这样一来，本书得以涵盖官方统计中与机器学习相关的多种多样主题。有些主题非常具体（例如限于某一特定应用），另一些则为统计机构的各项活动提供了宝贵洞见。与会议一样，本书真正具有综合性：讨论了许多领域，参与者中也有许多国家。这表明大家有着强烈的共同兴趣，即在推动官方统计中机器学习发展的同时，不忘记基础，也不忽视根本的（统计）问题——始终着眼于让官方统计顺应时代要求。当然，机器学习本身不是目的，而是服务于改进官方统计：无论是使更多数据源得以使用，还是部分自动化流程，抑或加速任务。改进流程与产品的质量，才是官方统计采用机器学习的目的；本书中也能找到这方面的一些例子，以及随之需要回答的问题。

== 1.2　第一部分：方法层面

本书第一部分讨论方法层面的问题。这是一个重要领域，对官方统计而言极其重要：决策正是以官方统计为依据作出的。同时，官方统计的数据状况与许多产业部门相当不同。这里有大量基于抽样的调查、行政数据，以及信用卡数据或遥感数据之类的数据。这些数据的收集、汇总与提供，为立法、行政和司法权力机关以及企业和个人提供了决策基础。从方法论角度看，抽样与统计保密在官方统计中早已扮演重要角色，而机器学习及其所有问题只是相对晚近才出现。因此，它还谈不上有悠久的方法开发史。在对其加以分类、找出并表述（或写成公式）正确问题之前，或许仍需为方法论问题建立一个概念框架。当然，它与抽样理论、统计保密以及插补等都有联系。然而，有些问题是伴随机器学习的应用才进入官方统计的。借用弗里德里希等（Friedrich et al. 2022）的说法：如果你不清楚这些问题（以及相应的答案），你可能会犯的错误简直不可思议。

普茨等（Puts et al. 2025）撰写的第 2 章，对于我们未来如何思考官方统计中机器学习工作、如何组织这些工作以及如何切入问题，具有开创性意义。就像通用统计业务流程模型（GSBPM）#footnote[通用统计业务流程模型，参见 #link("https://unece.org/statistics/documents/2019/01/standards/gsbpm-v51")[https://unece.org/statistics/documents/2019/01/standards/gsbpm-v51]] 一样，他们提出的总机器学习误差模型也可能发展成一种通用语言。普茨等人从总调查误差模型汲取灵感，把机器学习分解为在官方统计中创建和应用机器学习程序时出现的各个步骤。在此过程中，他们还讨论了有限总体与无限总体，二者在这里都发挥作用。当然，他们还不能回答所有问题。然而这并不是本章的目的。相反，本章意在整理我们的思路，并指出哪些地方需要进一步研究。遗憾的是，本章作者之一未能等到亲眼看到自己的劳动成果。本书的许多章节作者以及官方统计和学术界的更多同事，都认识皮特·达斯（Piet Daas）这位本领域专家和备受尊敬的同事。作为主编，能在本书中刊载皮特·达斯的文章，是极大的荣幸。

如上所述，官方统计与产业等许多其他领域的不同之处还在于：国家统计机构（NSI）主要处理样本数据（以及行政数据）。然而，来自样本的数据往往不是独立同分布的，而许多机器学习方法可能要求独立同分布。至少许多理论结果和现有实现是这样。因此，这些实现不能直接应用于样本数据；而且——可能更糟的是——程序的输出质量度量（如泛化误差）没有得到正确估计。最坏情况下，它们会过于乐观，让用户误以为机器学习程序的表现相当不错。在第 3 章中，舒尔茨—金佩尔等人（Schulz-Kümpel et al.）描述了基于重采样的性能估计中的一些挑战。他们首先讨论归在“泛化误差”一词下的各种概念，并描述估计这些泛化误差的不同方法。除了良好的点估计之外，泛化误差的置信区间也很重要——这对每位统计学家来说本应是理所当然的事。作者们就后者给出了建议。舒尔茨—金佩尔等（2025）的另一节还就非标准（尤其是非独立同分布）情形下的泛化误差估计给出了建议，这些情形在官方统计中很相关：聚类数据、空间数据、存在抽样概率的情形、概念漂移以及层次分类。

== 1.3　第二部分：法律、伦理与质量层面

本书第二部分讨论法律、伦理与质量层面，这些同样是官方统计中应用机器学习的元主题，其重要性毫不逊色。质量是官方统计的核心能力，同时也是其独特卖点。没有质量，就没有对官方统计的信任。归根结底，起决定作用的是质量。这一点同样——也许尤其——适用于把机器学习作为一种新技术引入官方统计。（至少从技术角度看，大规模使用机器学习的可能性是新的。）许多官方统计界的同事已经深入讨论过这一主题，例如容等（Yung et al. 2022）以及德国统计学会期刊 AStA 的两个专刊（Dumpert et al. 2023; Burgard et al. 2024）。本书延续了这一讨论。

赛达尼与杜姆佩特撰写的第 4 章探讨了在使用机器学习（或其他统计算法方法）进一步发展生产流程与产品时应当考虑的质量维度，并把它们具体化为针对每个质量维度的质量指南（要求按“满足/未满足”进行评估）。不过，机器学习应用的质量概念并非凭空而来，而是从现有质量概念与质量框架中推导出来的。推导出的质量维度包括准确性、稳健性、可解释性、可复现性、及时性与准时性，以及成本效益。MLOps 被列为另一个总体性的方面，这也是巴拉甘等（Barragán et al. 2025）所主张、并被本书阿武瓦克等（Avouac et al. 2025）所采纳的。同时，赛达尼与杜姆佩特（2025）已经为作为总体方面的公平性概念搭起了桥梁。

不过，首先由丹德尔等（Dandl et al. 2025）在第 5 章讨论可解释性这一质量维度，它当然与公平性概念并非完全分离。赛达尼与杜姆佩特（2025）在必要时要求把使用可解释方法作为一条质量指南，而丹德尔等人则展示了满足这一要求的可能方案。他们聚焦于事后解释方法，特别强调基于损失的特征重要性概念，以及反事实与半事实解释。此外，他们介绍了 mlr3summary——一个易于使用的 R 包，它推广了著名的 R 函数 summary，从而为已训练模型的可解释性提供了实用工具。官方统计领域的同事可以利用这个包来处理可解释性这一质量方面。

公平性概念（或各种公平性概念，因为该领域相当多元）在官方统计中的意义，由申克等人在第 6 章考察。官方统计这门学科通常处理的不是带有个人影响的自动化决策，而是机器学习在数据处理中的应用。然而，作者们强调，可能借助机器学习产生的官方统计产品，日后可能被用来训练自动化决策系统，因此 NSI 在实现公平性方面扮演着关键的上游角色。文献中的公平性考量常常围绕所谓的受保护属性展开，而官方统计中的公平性还涉及其他目标子总体（例如空间或时间上的子总体）。这凸显了它与质量的关系，申克等（2025）通过引用赛达尼与杜姆佩特（2025）提出的其他质量维度，阐述了公平性这一总体质量方面。

公平性已经触及伦理领域，但需要指出的是，本书并未进一步讨论伦理问题。一方面，如果追求某种全面性，这未免遗憾。官方统计确实处理过“伦理与机器学习”这一主题，例如加拿大统计局的《负责任机器学习流程框架》#footnote[#link("https://www150.statcan.gc.ca/n1/en/pub/89-20-0006/892000062021001-eng.pdf")[https://www150.statcan.gc.ca/n1/en/pub/89-20-0006/892000062021001-eng.pdf]] 和英国统计管理局的《机器学习用于研究与统计的伦理考量》#footnote[#link("https://uksa.statisticsauthority.gov.uk/publication/ethical-considerations-in-the-use-of-machine-learning-for-research-and-statistics/pages/1/")[https://uksa.statisticsauthority.gov.uk/publication/ethical-considerations-in-the-use-of-machine-learning-for-research-and-statistics/pages/1/]]。另一方面，也可以认为，遵守法律与质量要求已经涵盖了许多伦理问题；参见杜姆佩特等（Dumpert et al. 2025a, 2025b）的两篇文章。#footnote[它们的英译本见 #link("https://www.destatis.de/EN/Methods/WISTAScientificJournal/_publikationen-articles-en.html")[https://www.destatis.de/EN/Methods/WISTAScientificJournal/_publikationen-articles-en.html]] 

当然，比质量考量更具约束力的是上文提到的法律要求。各国法律要求不尽相同#footnote[当然，一般质量框架也各有不同，尽管至少在东欧经委会（UNECE）成员国之间已经高度协调。]，不过例如欧洲至少通过《人工智能法案》为机器学习的应用提供了统一的法律框架。克勒格（Krög）的第 7 章结合法律要求——特别是数据保护和欧洲《人工智能法案》——对机器学习作了专门考察，并为本书第二部分（法律、伦理与质量层面）作结。该章聚焦德国的法律状况，但许多地方至少可以迁移到其他欧洲国家。例如，作者推论道（Krög 2025, 第 7.3.2 节）：

#qblock[
  #set par(first-line-indent: 0pt, leading: 0.8em)
  #set text(size: 9.6pt)
  官方统计中的机器学习受《人工智能法案》约束。不过，现有及计划中的应用都属于低风险人工智能方法。因此，它们并未被该条例禁止，条例对高风险人工智能规定的义务也不适用于它们。因此，对于作为人工智能系统提供者的联邦统计局而言，要求主要是在人工智能素养方面培训负责的员工。
]

== 1.4　第三部分：技术层面

第三部分专门讨论机器学习的技术层面。显然，机器学习方法也需要相应的硬件和软件。然而，这不仅仅是数量问题。同样重要的是高效、有效地管理资源，包括数据与模型的管理。例如（Bruno et al. 2025, 第 12.1.2 节）：

#qblock[
  #set par(first-line-indent: 0pt, leading: 0.8em)
  #set text(size: 9.6pt)
  意大利国家统计局建立了一个包含其常规数据采集与生产基础设施的综合生产系统，以促进智能统计生产。该系统整合了登记册综合系统、现时调查以及外部可管理的处理程序，采用商定的方法、算法和可靠的软件。实施这样一个系统需要多层级的数据处理工作流组织，并采用标准化的制造流程管理模型，例如通用统计业务流程模型（GSBPM）。
]

而巴拉甘等（Barragán et al. 2025, 第 13.4 节）在第四部分的章节中写道：

#qblock[
  #set par(first-line-indent: 0pt, leading: 0.8em)
  #set text(size: 9.6pt)
  机器学习是一种高度数据密集型的活动。因此，数据治理、数据管理和数据架构对于大规模实施这些方法至关重要。在我们为准备数据和计算回归变量（特征工程）的概念验证中，大量预处理任务如果能由一个具备完整元数据并在所有调查之间共享的数据架构来支撑，显然会受益匪浅。这将降低发现和开发新的基于机器学习的应用的成本。
]

完全正确。来自法国国家统计与经济研究所（INSEE）的阿武瓦克等撰写的第 8 章正是非常细致地审视了这一点，提出了一种可能的技术解决方案，并用实际例子证明其适用性。MLOps 主题也在该章得到广泛考察。通过 Onyxia，阿武瓦克等（2025）介绍了一个开源数据科学平台，使官方统计中能够以现代而灵活的方式处理数据与（机器学习）模型。可以看出，这反过来也促进了对第二部分所述质量方面的考虑以及对质量指南的遵循。

== 1.5　第四部分：应用案例与洞见

本书第四部分最终追踪各统计机构的发展，并详细讨论官方统计的典型应用案例。这类章节对（官方统计中的）机器学习进一步发展的贡献不应被低估。当然，它们起初“只不过”是例子。但这种看法失之片面。即便各统计机构的条件、数据集以及结果的进一步使用在各应用案例之间常常（有时甚至天差地别）不同，展示这些应用仍然发挥着重要功能：

#num-list(marker-fmt: (i) => [(#("i", "ii", "iii").at(i - 1))])[
  展示潜力：NSI 面临着进一步发展的压力。这往往伴随着需要以统计（机器学习）算法来支持那些过去纯粹手工完成或依靠硬编码程序完成的流程步骤。交流想法、可能性以及关于自身（成功与不成功）尝试的最佳实践论文，对于启发其他统计机构的同事十分重要。
][
  发现相似性：并非总是需要指出潜力。相反，若干 NSI 不约而同地提出了相同的想法，并为相同或非常相似的挑战开发了解决方案。他们都有自己的经验与观察，或许曾对模型表现不佳感到困惑，也发现了数据材料中的困难。围绕应用案例的交流使得发现和评估可能存在的相似之处成为可能。理想情况下，甚至还能在此基础上找出共同的原因。
][
  最后，把事情写下来往往有助于整理自己的思路，质疑那些看似清楚的做法或程序，并评估自己的工作。
]

第四部分不仅描述应用案例，还常常揭示底层的方法论、质量方面或技术问题。因此，许多章节原本也可以归入第一、第二或第三部分。

对以文本形式传递或出现在互联网上的信息进行自动化处理，对于提高官方统计效率具有巨大潜力。因此，前面提到的一些章节以及后面许多章节都包含这一领域的应用实例，也就不足为奇了。菲德勒等撰写的第 9 章描述了德国联邦就业局为分析招聘广告所作的研究。这里使用了 BERT 模型的变体。菲德勒等（2025）表明，如果已经有足够多的高质量数据，领域适应并非必需。

在第 10 章中，德语区的两个 NSI——奥地利统计局和德国联邦统计局——探讨了基于德语文本描述对经济活动（NACE）进行自动分类的可能性。贝乌特等人（Beuter et al.）讨论了这一自然语言处理问题，包括数据预处理、数据增强、特征选择以及各种分类器。他们还介绍了层次化性能度量，并讨论了相对于这些度量的分类结果。最后，贝乌特等（2025）还考察了使用大语言模型改进分类的可能性。作者在章末强调，NACE 分类似乎固有地存在一种倾向：在更深的层级上，准确分类变得困难；不过，这对人工分类同样如此，因为企业可能很复杂，并不总是容易归类。

金茨勒（Küntzler）在第 11 章处理了一个完全不同的应用。数据集成对于官方统计在分析与评估方面的进一步发展，以及在减轻受访者负担方面，都发挥着重要作用。如果要把数据集合并，即把两个不同数据集中的信息汇集在一起，同时又没有共同标识符（因为所观测的统计单元至少部分不同，或者标识符实际上不存在或被法律禁止使用），那么统计匹配往往是唯一的选择。这涉及比较统计单元的共同信息（例如由一组共同属性给出的信息）。如果相似性足够，就把一个数据集中缺失的属性从另一个数据集转移过来。必须对数据集中变量之间的关系进行适当建模，这是一个耗时的过程。金茨勒（2025）提供了一种基于机器学习的替代方案，并通过两个例子展示了其有用性。

第 12 章让我们对意大利国家统计局（Istat）在大数据与机器学习主题上的发展有了宝贵了解。布鲁诺等人（单看作者人数就足以说明这一主题多么重要）非常详细地描述了背景以及 Istat 的做法。他们还讨论了本书此前尚未如此明确提及的挑战，即统计机构的同事如今必须具备的、已经发生变化的技能。要恰当地处理大数据和机器学习，需要领域知识、统计学和计算机科学。统计机构还需要与学术界保持紧密联系，以便解决开放问题，而这些问题往往需要基础研究才能回答。布鲁诺等（2025）通过若干详细的应用案例展示了大数据与机器学习在官方统计中的相关性。

巴拉甘等人的章节因其清晰洞见已被多次引用。作者们描述了他们在改进西班牙国家统计局（INE）流程方面的做法与经验。目标是提高准确性、成本效率、及时性、粒度、减轻应答负担以及频率。在第 13 章中，巴拉甘等（2025）讨论了基于设计的预测推断、选择性与宏观编辑、统计分类编码、插补、行政数据集成以及抽样设计的时间分解。然而，他们并非只是描述应用，而是用先进的统计方法论支撑其应用案例。

本书最后以另一个展示大语言模型用途的例子收尾。这个例子并不直接涉及官方统计的生产，而是涉及理解官方统计如何被使用。更具体地说，塞尔特曼等人在第 14 章中关注由统计机构、中央银行、其他国家主管机构（ONA）等的研究数据中心提供的数据集。为了优化所提供的数据，首先需要确定哪些数据集被用于研究、使用频率如何、与哪些其他数据集一起使用。塞尔特曼等（2025）使用基于 GPT-3.5 的检索增强生成管线，以避开这样一个问题：目前数据集引用几乎没有标准化，而标准化方法常常不为人知或由于其他原因未被采用。这使作者能够开发出一种成本低、同时有效的方法，根据出版物追踪数据集的使用情况。

== 1.6　几点结束语

此外，这样一本书始终是文献的重要来源，也是一份详尽的文献综述——这里涵盖不同国家、不同领域以及不同类型的官方统计与科学。作者们在各自章节中就上述多样主题引用了书籍、期刊论文、官方文件以及重要而有趣的网站。因此，相关章节的读者除了看到对各自（专门）主题的论述之外，还能获得广泛的其他信息与切入点。如果你想在自己的 NSI、中央银行、ONA 或类似机构中开展某个主题的工作，这会非常有用。据我们所知，本书首次以这种形式提供了关于官方统计中机器学习主题的一手与二手文献概览。为此，我要感谢各章作者：他们通过勤勉的工作为自己的贡献奠定基础，随后把洞见写成章节，提供给本书、也提供给公众，并且最后但同样重要的是，把自己的作品托付给主编汇编成书。这一切都并非理所当然。

#refs((
  [R. Avouac, T. Faria, F. Comte, A cloud-native data science platform for official statistics, in _Foundations and Advances of Machine Learning in Official Statistics_, ed. by F. Dumpert, Chap. 8 (Springer, Berlin, 2025)],
  [S. Barragán, A. Pérez-Bote, C. Sáez, D. Salgado, L. Sanguiao-Sande, Streamlining business functions in official statistical production with machine learning, in _Foundations and Advances of Machine Learning in Official Statistics_, ed. by F. Dumpert, Chap. 13 (Springer, Berlin, 2025)],
  [F. Beuter, J. Gussenbauer, E. Minther, V. Szabo, S. Wegner, Approaches to automated NACE coding of German business activity descriptions, in _Foundations and Advances of Machine Learning in Official Statistics_, ed. by F. Dumpert, Chap. 10 (Springer, Berlin, 2025)],
  [M. Bruno, E. Catanese, E. Cerasti, M. De Cubellis, F. De Fausti, M. Di Zio, G. Grippo, G. Lancioni, G. Massacci, S. Mugnoli, F. Ortame, A. Pappagallo, F. Pugliese, A. Righi, A. Sabbi, F. Sisti, D. Summa, L. Valentino, Big data and machine learning at Istat, in _Foundations and Advances of Machine Learning in Official Statistics_, ed. by F. Dumpert, Chap. 12 (Springer, Berlin, 2025)],
  [J.P. Burgard, M. Zwick, F. Dumpert, S. Wichert, T. Augustin, N. Storfinger, Vorwort der Herausgeber. AStA Wirtschafts- und Sozialstatistisches Archiv 18(2), 127–130 (2024)],
  [S. Dandl, B. Bischl, L. Bothmann, Interpretable machine learning for official statistics, in _Foundations and Advances of Machine Learning in Official Statistics_, ed. by F. Dumpert, Chap. 5 (Springer, Berlin, 2025)],
  [F. Dumpert, Maschinelles Lernen im Statistischen Bundesamt – Ein Überblick über die Historie seit 2015 und aktuelle Entwicklungen. WISTA Wirtschaft und Statistik 76(4), 17–28 (2024)],
  [F. Dumpert, S. Wichert, T. Augustin, N. Storfinger, Editorial issue 3+4, 2023. AStA Wirtschafts- und Sozialstatistisches Archiv 17(3), 191–194 (2023)],
  [F. Dumpert, J. Reichel, E. Oertel, H. Leerhoff, C. Salwiczek, Ethische Fragen beim Einsatz von KI/ML in der Produktion amtlicher Statistiken – Teil 1: Identifikation. WISTA Wirtschaft und Statistik 77(1), 15–24 (2025a)],
  [F. Dumpert, J. Reichel, E. Oertel, H. Leerhoff, C. Salwiczek, Ethische Fragen beim Einsatz von KI/ML in der Produktion amtlicher Statistiken – Teil 2: Auseinandersetzung. WISTA Wirtschaft und Statistik 77(1), 25–36 (2025b)],
  [L. Fiedler, B. Hofmann, K. Loogman, T. Scherl, Domain adaptation of a BERT model for analyzing job advertisements at the German Federal Employment Agency, in _Foundations and Advances of Machine Learning in Official Statistics_, ed. by F. Dumpert, Chap. 9 (Springer, Berlin, 2025)],
  [S. Friedrich, G. Antes, S. Behr, H. Binder, W. Brannath, F. Dumpert, K. Ickstadt, H. A. Kestler, J. Lederer, H. Leitgöb, M. Pauly, A. Steland, A. Wilhelm, T. Friede, Is there a role for statistics in artificial intelligence? Adv. Data Anal. Classif. 16(4), 823–846 (2022)],
  [L. Krög, Legal implications for the use of machine learning in official statistics, in _Foundations and Advances of Machine Learning in Official Statistics_, ed. by F. Dumpert, Chap. 7 (Springer, Berlin, 2025)],
  [T. Küntzler, An automated machine learning pipeline for statistical matching, in _Foundations and Advances of Machine Learning in Official Statistics_, ed. by F. Dumpert, Chap. 11 (Springer, Berlin, 2025)],
  [M. Puts, D. Salgado, P. Daas, Leveraging machine learning for official statistics, in _Foundations and Advances of Machine Learning in Official Statistics_, ed. by F. Dumpert, Chap. 2 (Springer, Berlin, 2025)],
  [Y. Saidani, F. Dumpert, Quality dimensions and quality guidelines for machine learning in official statistics, in _Foundations and Advances of Machine Learning in Official Statistics_, ed. by F. Dumpert, Chap. 4 (Springer, Berlin, 2025)],
  [A.L. Samuel, Some studies in machine learning using the game of checkers. IBM J. Res. Develop. 3(3), 211–229 (1959)],
  [P.O. Schenk, C. Kern, F. Kreuter, Fairness in machine learning for national statistical organizations, in _Foundations and Advances of Machine Learning in Official Statistics_, ed. by F. Dumpert, Chap. 6 (Springer, Berlin, 2025)],
  [H. Schulz-Kümpel, A.-L. Boulesteix, S. Fischer, R. Hornung, Challenges in resampling based performance estimation, in _Foundations and Advances of Machine Learning in Official Statistics_, ed. by F. Dumpert, Chap. 3 (Springer, Berlin, 2025)],
  [S. Seltmann, E. Kormanyos, H.C. Doll, Building a retrieval-augmented generation pipeline to trace administrative data use in academic papers, in _Foundations and Advances of Machine Learning in Official Statistics_, ed. by F. Dumpert, Chap. 14 (Springer, Berlin, 2025)],
  [H.A. Simon, Why should machines learn? in _Machine Learning – An Artificial Intelligence Approach_, ed. by R.S. Michalski, J.G. Carbonell, T.M. Mitchell (Springer, Berlin, 1984), pp. 25–37],
  [W. Yung, S.-M. Tam, B. Buelens, H. Chipman, F. Dumpert, G. Ascari, F. Rocci, J. Burger, I. Choi, A quality framework for statistical algorithms. Stat. J. IAOS 38(1), 291–308 (2022)],
))
