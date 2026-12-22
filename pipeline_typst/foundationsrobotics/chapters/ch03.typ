#import "../template.typ": *
#ch-title[第 3 章　设计思维：从共情到评估]
#chapinfo([Fanke Peng#super[1]], [(1)UniSA Creative，University of South Australia，澳大利亚堪培拉 \\ Fanke Peng 电子邮箱：Fanke.Peng\@unisa.edu.au])
#sec[3.1　学习目标]
本章介绍设计思维的方法与途径，将其作为培养识别特定情境中关键问题能力的主要驱动力。这种问题识别代表了对一系列可能场景与实际应用进行设计干预和创造性解决方案的机会。本章还培养学生对设计的理解，即设计是一个迭代过程，涉及同理心、构思和原型，以测试和评估针对各种已识别问题的概念与解决方案。

学完本章后，你将能够：

#blist([了解“设计师式思维方式”的历史，将其视为设计思维的起源], [理解什么是设计思维以及它为何如此重要], [通过同理心、协作和创造性思维反思以人为本的设计（HCD）过程], [选择并组合合适的设计思维模型与工具，用于自主学习和基于问题的学习。])

#sec[3.2　引言]
机器人学对设计思维的需求正日益成为数字化转型的催化剂（Automeme，n.d.）。设计思维的应用范围从工业机器人系统的起源，延伸到交互式机器人艺术以及持续进行的研究。它帮助设计师和非设计师产生同理心、学习、发展并交付创造性的可能性。要理解设计思维在机器人学中的重要性，我们首先需要理解什么是设计思维，以及它为何如此重要？

#subsec[3.2.1　什么是设计思维]
设计思维于20世纪60年代被引入“设计科学十年”（Cross，2001，62）。这些理论源于这样一种认识：棘手问题处于设计思维的核心。Buchanan（1992）关于设计中“棘手问题”的文章已成为设计思维及整个设计领域论述的基础性参考文献。Buchanan（1992）指出，当设计师参与设计过程时，他们面对的是棘手且不确定的问题。设计师不仅是在发现、揭示和解释所讨论的现象（该现象是不确定的），还在提出其他可能性，并创造和转化事物。Dewey（1938）将探究过程定义为从不确定问题开始的转化过程。探究是一个始于怀疑、终于知识以及一组足够具体、可据以行动（无论是公开行动还是在想象中行动）的信念的过程（Dewey，1938）。要参与这一过程，必须提出问题并寻求答案，以消除最初的怀疑。“这些复杂且多维的问题需要一种协作方法论，其中涉及对人进行深入理解”（Dam & Siang，2020，第7段）。尽管如此，这一设计过程的主要优势在于，它能够引入由关键利益相关者直接提供信息的新颖方法。

#subsec[3.2.2　设计思维模型（双钻模型、IDEO 设计思维与 d.school 方法）]
设计思维作为一种过程模型，为发散思维和收敛思维都奠定了坚实基础。各种设计思维模型将设计过程划分为不同阶段（见表 3.1）。根据 Kueh 和 Thom 的综述，共有 15 种设计思维模型。例如，英国设计委员会（British Design Council）提出的双钻设计框架将创造过程分为四个步骤——发现、定义、开发与交付（Design Council, n.d.）。同样，斯坦福 d.school 的 Hasso Plattner 设计学院倡导在完整的设计过程中进行共情、定义、构思、原型制作与测试。Ambrose 和 Harris（2009）将设计过程分为七个阶段：定义、研究、构思、原型制作、选择、实施与学习。作为设计思维方法领域的领军者，IDEO Education（2012）将设计过程分解为五个步骤：发现、解读、构思、实验与演进。Brown（2009）认为设计思维涵盖三个阶段：灵感——识别问题/机会；构思——构想总体概念与解决方案；实施——生产并推出最终解决方案（产品或服务）。Kueh 和 Thom（2018）梳理了最常用的设计过程，并总结出五个主要阶段：1. 情境或问题界定阶段；2. 构思生成阶段；3. 原型制作阶段；4. 实施阶段；5. 重构阶段。

#block(breakable: false, width: 100%)[
#tabcap("3.1", [设计思维模型比较（Kueh & Thom, 2018）])
#block(breakable: false, width: 100%, above: 0.4em, below: 0.9em)[#align(center)[#image("../figures/472420_1_En_3_Tab1_HTML.png", width: 84%)]]
]

值得指出的是，没有一种设计思维模型代表线性过程。设计思维模型中总会加入“循环图标”（见图 3.1），这意味着可以在这些状态之间来回切换，产生新内容、加以分析、再切换，且常常重新开始整个过程。我们的思维模式在设计阶段与心理状态之间转换：发散思维与收敛思维，以及分析与综合（Brown, 2008, 2009）。无论设计实践采用哪种模型，设计过程中的每一步都通向一个创造性解决方案，用以应对已知的或未知的问题。本章以双钻模型（图 3.1）为例，展示从信息提取到决策制定的过程。

#fig("figures/472420_1_En_3_Fig1_HTML.png", "3.1", [双钻模型（Design Council, 2019）], w: 82%)

#subsec[3.2.3　设计 1.0–4.0 及其与机器人学的契合]
一种面向学习的设计方法与心态，鼓励理解给定情境的复杂性。根据 Jones（2013, 23–28）以及 Jones 和 VanPatter（2009）的观点，设计方法分为四个层次，与问题的复杂性层次相对应：

#blist([#strong[设计 1.0 传统“形式赋予”设计]：该方法侧重于以网站、标志和海报的形式创建设计方案。它主要处理可用明显方案解决的离散问题。它与机器人学中的具身设计以及机器人产品设计相契合。], [#strong[设计 2.0 服务与产品设计]：该方法寻求通过产品和服务探索与人类体验相关的复杂问题。设计师常与利益相关者协作，探索创新体验的可能性。设计 2.0 同样与机器人学中的具身设计和机器人产品设计相契合。], [#strong[设计 3.0：组织转型设计]：设计者通常面对复杂的组织挑战，参与诸如为组织和商业系统协同设计变革流程等活动。设计者在此面临的挑战受限于系统与战略。共创是实现组织变革过程的核心。], [#strong[设计 4.0：社会转型设计]：这一设计方法聚焦于定义不清的棘手问题，往往难以解决。设计活动包括对干预原型进行迭代、观察其对社区的影响，并重新界定设计问题。该阶段的项目涉及难以界定的社会性与系统性挑战。设计 3.0 与 4.0 似乎与更广泛的问题相呼应：机器人在工业环境之外改变人类生活，例如护理机器人和医院机器人——这些社交机器人可能取代人类工作者。这有助于在更广泛的语境中理解自动化——自动化的影响与就业流失、设计中的伦理问题，以及广泛的接受度。])

关注复杂性层级的设计方法与思维方式，使人们能够培养质疑棘手情境、并尝试把握机会的态度。这种态度不同于适用于产品制造的“问题解决”思维。根据 Medley 与 Kueh（2015）的观点，“问题解决”方法聚焦于简单而离散的问题，使设计者脱离利益相关者的需求；而“实验性方法”则让设计者侧重于共情式、反思性的探索，从而有助于应对设计 3.0 和 4.0 层级中更复杂的问题。因此，实验性设计范式是一种鼓励学生以整体方式理解复杂性的方法。实验性设计思维鼓励学生将结果视为应用于更大系统中的干预措施。

#subsec[行业视角]
#strong[Alexandre Picard] #strong[机械设计师，高级] Kinova Inc. 我拥有复合材料转化技术学位和机械工程学士学位。我进入机器人行业纯属巧合。职业生涯最初几年，我在一家设计公司担任产品设计师，接触过从飞机零部件到家居用品的各种产品。后来转向医疗行业的病人模拟器（又名人体模型）设计。大约三年后，随着孩子即将出生，我厌倦了每天堵车三个小时，于是决定该换个新环境了。我开始寻找一个既能满足我全部职业兴趣、又无需忍受通勤之苦的机会。很幸运，我偶然看到一家小型机器人公司的招聘启事：高科技设计、充满活力的团队、免费咖啡，还有机器人！为什么不呢？于是我得到了这份工作，并且一直干到现在……简而言之，我之所以与机器人结缘，是因为一个孩子和堵车。我认为，设计机器人——或许设计任何产品都是如此——最具挑战性的部分，是各方之间持续进行的“妥协谈判”。它总是始于一个想法：产品功能无所不能，价格却要低廉；而出于财务原因，该产品又必须在固定时间范围内完成并售出。在一长串愿望与需求中，最刚性的那些往往与资金和/或时间挂钩。设计时你只能接受这一点，设法以令人满意的方式满足需求，而无法保留最初设想的所有花哨功能与精致细节。在我的职业生涯中，我认为最明显的例子是：我们设计的一款机器人必须比竞争对手的产品便宜得多，同时还要达到专业品质等级。当然，最初的草稿和需求看起来并不容易实现，但“妥协谈判”最终促成了我认为是第一台结构完全由塑料制成的专业机器人，甚至还有一体式铰接手指！据我观察，随着设计与原型制作工具的不断扩展，迭代各种想法与概念会变得容易得多，尤其是对那些需要复杂或昂贵生产工艺的零件而言。现在已可以在投资模具之前用 3D 打印机制作塑料零件进行测试；在某些情况下，如果零件保持打印制造，反而更具成本效益。此外，近年来我们一直在使用金属激光烧结（金属 3D 打印），用铝材打印整个机器人，作为功能完备的原型。我想象，随着这些技术不断演进、可选材料不断扩展，我们最终将能够用机器人来打印机器人。

#sec[3.3　设计思维过程：发现、定义、开发与交付]
可以采用多种设计方法并将其应用于设计思维过程，以支撑这一迭代过程。本节将逐一阐述每个设计阶段的概念与定义。在各种设计思维模型中，我们选择双钻模型（Double Diamond model）作为框架，来展示设计思维的关键概念与方法。我们还将为设计思维过程的每个阶段介绍实用的设计方法。你应当了解这些模型和阶段是什么、为何有用，以及如何在每个阶段实施这些方法。

#subsec[3.3.1　何谓发现模式、为何共情以及如何共情]
按照双钻模型（Double Diamond model），发现（discover）模式是设计思维过程的第一步。这一步帮助设计师与非设计师理解并共情真正的问题所在，而不是简单地假定问题是什么（Design Council，n.d.）。共情是发现阶段的基础，也是以人为本的设计（human-centred design，HCD）过程的核心。HCD 是一种系统化的问题解决方法，它聚焦于共情，鼓励实践者探索并理解关键利益相关者的情感、需求与愿望，并针对这些为利益相关者开发解决方案（Matheson et al.，2015）。要进行共情，你可以观察、接触和沉浸（d.school，n.d.）。

#blist([观察：观察你的用户，理解他们在日常生活情境中的行为。], [接触：通过有安排的、简短的“拦截式”会面与用户互动，例如访谈、焦点小组和协同设计工作坊。], [沉浸：设身处地站在用户的立场上，获得对用户所经历之事的“沉浸式”体验。])

为了面向用户进行设计，以人为本的设计师需要理解用户是谁、什么对他们重要，并对此建立共情。设计工具有助于消除设计过程中的偏见，帮助团队建立对用户的共同理解。HCD 意味着所涉及的专业人员在设计产品时要考虑用户的需求。HCD 是一种创新形式：先积累关于人的知识，再专门为他们创造产品，并由设计师推动整个过程（Desmet & Pohlmeyer，2013）。此外，已有大量证据表明 HCD 为机器人学提供了扎实的方法。良好的 HCD 源于对人行为的深刻洞察，以及对用户信念与价值观的充分理解。然而，学会识别这些洞察、信念与价值观并不容易。部分原因在于，我们的大脑会以我们甚至意识不到的方式自动过滤掉大量信息（d.school，n.d.）。要达到这种“启蒙”，你需要学会设身处地站在用户的立场上，以“全新的眼光”看待事物。共情设计工具与以人为本的思维方式一起，能帮助你用这种全新的眼光应对问题（d.school）。

通过发现与共情，你可以让他人参与到以下工作中：

#blist([发掘人们自身可能意识到、也可能并未意识到的需求], [引导创新工作], [确定合适的设计对象用户], [发现驱动行为的情绪。])

随着你对用户及其需求了解得越来越多，各种想法或可能的解决方案也会随之浮现。你将这些想法记录下来，使过程更加具体可见，并与用户及利益相关者就解决方案展开对话（DHW Lab，2017）。

#subsubsec[3.3.1.1　发现模式的设计工具与方法：把想法转化为行动]
正如“设计思维过程中的设计工具与方法”（表 3.2）框架所述，在发现阶段有许多设计工具可以引导创新思维，包括共情地图（Empathy Mapping）、人物角色（Personas）、文化探针（Cultural Probes）、反馈站（Feedback Stations）和照片板（Photo Boards）。鉴于本章篇幅，我们在这一节选取了两种基本的设计工具与方法：1. 可视化的共情；2. 人物角色。

#block(breakable: false, width: 100%)[
#tabcap("3.2", [设计思维过程中的设计工具与方法（双钻模型）])
#block(breakable: true, width: 100%, above: 0.3em, below: 0.5em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.35em)
  #set text(size: 9pt)
  #show table.cell: set align(left + top)
  #table(columns: (auto, 1fr, 1fr, 1fr), inset: 4.5pt, stroke: 0.4pt + rgb("#8a8a8a"),
    table.header([#strong[发现]], [#strong[定义]], [#strong[开发]], [#strong[交付]]),
    [#strong[项目概要]],
    [我们可以如何……？],
    [未来叙事],
    [决策矩阵],
    [#strong[共情映射]],
    [主题化与编码],
    [科幻原型],
    [小批量生产],
    [#strong[人物角色]],
    [设计原则],
    [低保真原型],
    [反馈站],
    [#strong[视觉探针]],
    [旅程映射],
    [高保真原型],
    [Beta 测试],
    [#strong[文化探针]],
    [用户目标],
    [角色扮演],
    [定量评估],
    [#strong[反馈站]],
    [玫瑰、花蕾、荆棘],
    [CAD 模型],
    [全尺寸测试],
    [#strong[照片板]],
    [对照笔记],
    [评审调查],
    [角色扮演])
]

]

#strong[共情可视化]

Brown（2009）和 Vianna 等（2012）指出，设计的一个关键要素是对受问题影响者抱有同理心并理解他们。为了应对复杂挑战，设计师必须识别、理解、反思、挑战并可能改变自己的参照框架和思维习惯。有多种共情映射画布可供使用，例如 d.school 的四象限布局“说、做、想、感”（d.school，n.d.）以及 Grey 的“共情映射模板”（Gray，2017）（表 3.3）。

#block(breakable: false, width: 100%)[
#tabcap("3.3", [传统共情映射工具（改编自 d.school，n.d.）])
#block(breakable: true, width: 100%, above: 0.3em, below: 0.5em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.35em)
  #set text(size: 9pt)
  #show table.cell: set align(left + top)
  #table(columns: (auto, 1fr), inset: 4.5pt, stroke: 0.4pt + rgb("#8a8a8a"),
    table.header([#strong[#emph[说]用户说过哪些引语和界定性词语？]], [#emph[做]你注意到了哪些动作和行为？]),
    [#strong[#emph[感]用户可能在想什么？这揭示了其信念的哪些方面？]],
    [#emph[想]研究对象可能感受到哪些情绪？])
]

]

简单的“传统”共情地图采用四象限布局（说、做、感、想）。表 3.1 详细解释了这四个方面。它也是一种分析工具，可用于审视来自用户工作坊、访谈和实地调研的一手数据（图 3.2）。

#fig("figures/472420_1_En_3_Fig2_HTML.png", "3.2", [共情地图示例（设计策略硕士课程学生 Boon Khun Ooi 的课程作业）], w: 82%)

#strong[人物角色：复合角色画像]

通过共情映射收集的信息将有助于创建人物角色。什么是人物角色？人物角色是代表某一用户子群的参考模型。从技术上讲，当它们专注于捕捉不同行为（例如“有意识的选择者”），而不表达明确的人格或社会人口学特征时，可称为行为原型。原型越具有真实感（例如姓名、年龄、家庭构成等），就越接近真正的人物角色，能够充分表达特定用户群体的需求、愿望、习惯和文化背景。创建人物角色有助于设计师从其具体生活和挑战中获得启发（sdt，2021）（图 3.3）。

#fig("figures/472420_1_En_3_Fig3_HTML.png", "3.3", [人物角色示例（设计策略硕士课程学生 Boon Khun Ooi 的课程作业）], w: 44%)

测验：此阶段反思型设计师应提出的关键问题

#blist([你要解决什么问题？目前已经有哪些解决方案？], [你对这个问题有哪些假设？], [你在为谁设计？涉及哪些类型的用户？], [该项目有哪些约束条件？], [可能涉及哪些利益相关者？], [不同用户的需求、痛点和期望分别是什么？], [这个想法可以如何解决不同用户的问题或痛点？])

#subsec[3.3.2　什么是定义模式、为何构思以及如何构思]
在发现阶段通过研究和调查收集的数据，有助于我们更清晰地描绘问题。设计团队对定性和定量发现进行分组、提炼主题并加以归纳，形成能够指导设计方案开发的洞见。定义模式是“收敛思维”，不是“发散思维”。定义模式有两个目标：1. 深入理解用户和设计空间；2. 基于对人类行为的深刻洞察以及对其信念和价值观的扎实理解，形成可付诸行动的问题陈述。问题陈述聚焦于目标用户、洞见以及在发现模式中揭示的需求。在这一模式下，你要明白“为什么”是应对“棘手问题”的关键，并提供可在设计概念中利用的洞见，从而形成通向成功解决方案的“如何”。

#subsubsec[3.3.2.1　定义阶段的设计工具与方法：将想法转化为行动]
这一阶段可能采用的设计工具包括：设计原则、用户旅程图、主题化与编码；“我们如何才能……”；卡片分类；假设生成。#strong[设计原则]

设计原则是解决设计挑战所依据的基本法则、指导方针和策略，不依赖某一具体解决方案（d.school，n.d.）。你可以明确阐述这些原则，把研究发现转化为设计指引，例如需求和洞见。这些原则凝聚了设计及相关学科积累的智慧与知识，包括行为科学、社会学、物理学、作业治疗和人机工程学。许多成熟的设计原则对于界定基于问题的学习至关重要。从简单到复杂，《设计与全球健康的共同原则》（Design for Health，n.d.）提出了一系列原则，比尔及梅琳达·盖茨基金会试图借助这些原则，在设计者和全球健康实践者之间建立共同理解、共同语言和共同目标意识。这组简明陈述中，有些更偏向愿景，展示了设计者对长期全球健康原则与价值的认同和承诺。该资源概述了全球健康设计的一套实践准则（图 3.4）。

#fig("figures/472420_1_En_3_Fig4_HTML.png", "3.4", [设计与全球健康的共同原则（Design for Health，n.d.）], w: 82%)

#strong[用户旅程图]

旅程图是一种综合性的表征，逐步描述用户如何与服务交互。该过程从用户视角出发进行映射，描述交互各阶段发生了什么、涉及哪些接触点，以及用户可能遇到哪些障碍和壁垒。旅程图通常还叠加其他图层，用以表示整个交互过程中体验到的积极或消极情绪的程度（sdt，2021）（图 3.5）。

#fig("figures/472420_1_En_3_Fig5_HTML.png", "3.5", [接触点图是用户如何与服务交互的图形化表示（Jordan Mckibbin 的设计策略硕士课程作业）], w: 82%)

回顾：本阶段反思性实践者应提出的关键问题

#blist([用户有哪些共同需求或痛点？], [这些需求或痛点是在用户旅程的哪个环节被体验到或期望的？], [用户或利益相关者对提出的想法有何反应？], [哪些人能从这些理念中获得最大收益？])

#subsec[3.3.3　什么是开发模式、为何要进行构思与原型制作，以及如何开展]
一旦确定了洞察并找出了可改善用户体验的方面，你就开始开发在发现模式中探索过的设计概念，或针对我们的洞察生成更多想法。开发模式包含两个关键概念：1. 构思，2. 原型制作。构思是一种发散性思维模式，而非收敛性思维。构思旨在产生激进的设计想法、概念和备选方案。构思的目标是探索大量想法并确保这些想法具有多样性（d.school）。

为了进一步深化构思阶段产生的大量多样化想法，原型被构建出来，以便从这一庞大的想法储备中挑选内容与用户进行测试。原型是“设计理念的任何表现形式，无论采用何种媒介”（Houde & Hill, 1997, 369）。原型制作是“将粗略概念构建、可视化并转化为集体可理解、明确且有说服力的想法”的过程（Kocsis, 2020, 61）。原型从设计初始阶段（发现与定义）的低保真表现形式，过渡到设计成果接近定稿时（开发与交付）的高保真实现形式；其形式可以包括触觉的、口头的、数字的、空间的、虚拟的、视觉的、图形的，以及通过艺术、舞蹈和表演等具身化交流表现形式实现的超出纯技术功能范畴的模式。（Kocsis, 2020, 61）

原型制作促成一种迭代的、交互式的沟通过程。原型检验各部分是否协同工作以实现预期设计。这有助于进一步探索风险与机会，并将迭代中的原型细化到下一阶段（交付）。“实践在创造与反馈之间来回摆动：创造性假设催生原型，原型引出开放性问题，问题引出对失败的观察，失败又引出新的想法，如此循环”（Dow et al., 2009, 26）。

#subsubsec[3.3.3.1　开发模式的设计工具与方法：将想法转化为行动]
这一阶段有各种原型制作工具，包括低保真原型、高保真原型、桌面走查、角色扮演、科幻原型和 3D 打印原型。（第 2.7 节“具身设计”部分将更详细地讨论 3D 打印原型与 CAD。）#strong[角色扮演]

角色扮演是一种常用于协同设计环节的表现工具；它通过演绎一个示例性场景来阐释某项服务或产品理念。角色扮演可应用于设计思维过程的不同阶段，并不局限于开发模式。角色扮演是在发现模式中建立共情、在开发模式中展示用户体验的常用技巧。它通常需要定义一些角色或人物原型（例如图 3.3 中的 Max 和 Emelia、服务提供者等），并准备粗略原型（如纸质原型）或其他有助于表演的材料。当团队按照给定的场景演绎他们的故事时，其余参与者了解该理念，理解所需的高层行动顺序，并获得对实际用户体验的沉浸式体验（sdt, 2021 以及 Stickdorn & Schneider 2011）（图 3.6）。

#fig("figures/472420_1_En_3_Fig6_HTML.jpg", "3.6", [2019 年南洋理工学院健康老龄化协同设计工作坊中的角色扮演], w: 58%)

回顾：反思性实践者在现阶段要提出的关键问题

#blist([用户对解决方案如何反应或与解决方案互动？], [用户觉得我们的解决方案哪些方面容易、哪些方面困难？], [我们可以做些什么来改进原型？])

#subsec[3.3.4　什么是交付模式，为何需要以及如何开展]
最后一个阶段是交付设计方案。经过设计开发与原型制作、概念测试和评审会议，潜在方案会依据评估标准逐步筛选收敛。“设计、制作和测试的过程会不断迭代，直到得到最终解决方案”（Automeme，无日期）。原型测试与反馈循环也保持了流程的连贯性，从而在 HCD 中形成无缝推进的路径。交付的最终解决方案（例如机器人）应当能够切合客户的需求与关切。验证与评估过程至关重要，因此组织会投入大量时间，对照业务目标和指标测试原型。在完成详细设计与生产后，已实现的解决方案将根据项目类型，以实体安装或数字化部署的方式落地到业务环境中。

#subsubsec[3.3.4.1　交付模式的设计工具与方法：把想法转化为行动]
此步骤可能采用的设计工具与方法包括：决策矩阵、全尺寸测试、系统图和反馈站。#strong[决策矩阵] 决策矩阵是一种分析工具，用于比较和评估不同选项，从而选出最佳选项。在开发模式中，你已开发出若干设计原型，并有多个因素需要考虑。决策矩阵可以帮助你在多个选项之间作出最终决定。

你可以采用多种格式和样式。以示例决策矩阵为例，可在表格左列列出你要据以评估的各项标准/指标。然后将可选方案依次放入表格顶行。评分体系可以自行选择。表 3.4 采用 1–5 分制，5 分表示良好，1 分表示很差。在底行中，可将每个选项的所有得分求和，供决策使用。

#block(breakable: false, width: 100%)[
#tabcap("3.4", [简易决策矩阵])
#block(breakable: true, width: 100%, above: 0.3em, below: 0.5em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.35em)
  #set text(size: 9pt)
  #show table.cell: set align(left + top)
  #table(columns: (auto, 1fr, 1fr, 1fr), inset: 4.5pt, stroke: 0.4pt + rgb("#8a8a8a"),
    table.header([table.cell(rowspan: 2)[#strong[标准]]], [table.cell(colspan: 3)[#strong[选项]]]),
    [#strong[选项 1]],
    [#strong[选项 2]],
    [#strong[选项 3]],
    [#strong[标准 1]],
    [x],
    [x],
    [x],
    [#strong[标准 2]],
    [x],
    [x],
    [x],
    [#strong[标准 3]],
    [x],
    [x],
    [x],
    [#strong[标准 4]],
    [x],
    [x],
    [x],
    [#strong[标准 5]],
    [x],
    [x],
    [x],
    [#strong[合计]],
    [x],
    [x],
    [x])
]

]

回顾：此阶段反思型实践者应提出的关键问题

#blist([制作高保真原型需要多少成本？], [交付该设计可能还需要哪些额外能力？], [可以利用哪些现有渠道来实施我们的解决方案？], [实施我们的解决方案需要怎样的变革管理？], [你依据哪些标准进行评估？], [衡量该解决方案成功与否的最佳方式是什么？])

#sec[3.4　结论]
本章为有意在项目中应用设计思维的人提供了关于设计思维模型与工具的有价值且实用的指导。设计思维是一个迭代过程，它鼓励人们共情、协作并进行原型制作。这样做有助于生成以用户为中心的设计，以应对社会中的棘手问题。本章梳理了“设计师式思维方式”的历史，以介绍设计思维的起源。设计 1.0–4.0 的发展与机器人领域的发展相对照，有助于为过去、现在和未来提供背景。随后，本章将设计思维过程拆解为不同阶段，为来自非设计背景的人提供一套实用的工具集。许多现有设计方法可用于设计思维过程的不同阶段。其中一些方法会贯穿始终，例如服务蓝图和原型制作。由于本章篇幅所限，我们无法纳入所有现有设计方法。不过，本章介绍的关键设计方法为设计思维入门提供了坚实的基础。机器人学中的设计思维让实践者和研究人员能够寻找机会，借此发现、定义、开发并向利益相关者交付价值，同时让他们参与其中，并激起变革的涟漪。

#sec[3.5　测验]
#blist([发散思维与收敛思维有什么区别？], [设计思维过程有哪些关键阶段？], [列举一些用于实现设计思维迭代过程的设计工具。], [在发现阶段，你可以采用哪些设计方法来增强你的共情能力？], [在第二个菱形阶段，你可以采用哪些方法来检验你的概念？])

#oanote[#strong[开放获取] 本章依据知识共享署名—非商业性使用—禁止演绎 4.0 国际许可协议（#link("http://creativecommons.org/licenses/by-nc-nd/4.0/")[http:\/\/creativecommons.org/licenses/by-nc-nd/4.0/]）授权，允许以任何媒介或格式进行任何非商业性使用、共享、分发和复制，只要您适当署名原作者和来源、提供知识共享许可协议的链接，并说明是否修改了许可材料。根据本许可协议，您无权分享由本章或其部分内容改编的材料。本章中的图片或其他第三方材料均纳入本章的知识共享许可协议范围，除非在材料的署名说明中另有注明。如果材料未纳入本章的知识共享许可协议，且您的预期使用未获法定条例允许或超出许可使用范围，则您需要直接向版权持有人取得许可。]
#sec[参考文献]
#reflist([Ambrose, G., & Harris, P. (2009). #emph[Basic design: Design thinking]. Fairchild Books AVA.], [Automeme. (n.d.). Why is design thinking important in robotics automation? Retrieved November 9, 2021, from #link("https://autome.me/why-is-design-thinking-important-in-robotics-automation/#:~:text=The%20impending%20need%20for%20Design,learn%20and%20develop%20amiable%20personalities")[https:\/\/autome.me/why-is-design-thinking-important-in-robotics-automation/\#:\~:text=The%20impending%20need%20for%20Design,learn%20and%20develop%20amiable%20personalities]], [Brown, T. (2008). Design thinking. #emph[Harvard Business Review,] #emph[86]#h(0em)\(6), 84–92.], [Brown, T. (2009). #emph[Change by design]. Harper Collins.], [Buchanan, R. (1992). Wicked problems in design thinking. #emph[Design Issues,] #emph[8]#h(0em)\(2), 5–21.MathSciNethttps:\/\/doi.org/10.2307/1511637], [Cross, N. (2001). Designerly ways of knowing: Design discipline versus design science. #emph[Design Issues,] #emph[17]#h(0em)\(3), 49–55.https:\/\/doi.org/10.1162/074793601750357196], [Dam, R., & Siang, T. (2020). What is design thinking and why is it so popular? Retrieved June 9, 2020, from #link("https://www.interaction-design.org/literature/article/what-is-design-thinking-and-why-is-it-so-popular")[https:\/\/www.interaction-design.org/literature/article/what-is-design-thinking-and-why-is-it-so-popular]], [Design Council. (n.d.). #emph[What is the framework for innovation?] Design Council’s evolved Double Diamond (online). Retrieved November 9, 2021, from #link("https://www.designcouncil.org.uk/news-opinion/what-framework-innovation-design-councils-evolved-double-diamond")[https:\/\/www.designcouncil.org.uk/news-opinion/what-framework-innovation-design-councils-evolved-double-diamond]], [Design Council. (2019). Double Diamond model. Retrieved May 9, 2022, from https:\/\/​www.​designcouncil.​org.​uk/​our-work/​news-opinion/​double-diamond-15-years/​], [Design for Health. (n.d.). #emph[Common principles of design & global health]. Bill & Melinda Gates foundation.], [Desmet, P. M. A., & Pohlmeyer, A. E. (2013). Positive design: An introduction to design for subjective well-being. #emph[International Journal of Design,] #emph[7]#h(0em)\(3), 5–19.], [Dewey, J. (1938). #emph[Logic: The theory of inquiry]. Holt, Rinehart and Winston.], [DHW Lab. (2017). #emph[How we design: Better healthcare experiences at Auckland City Hospital]. Design for Health & Wellbeing Lab.], [Dow, S. P., Heddleston, K., & Klemmer, R. S. (2009). The efficacy of prototyping under time constraints. In #emph[Proceedings of the Seventh ACM Conference on Creativity and Cognition].], [d.school. (n.d.). #emph[Bootcamp bootleg]. Institute of Design at Stanford.], [Frog. (2013). Frog collective action toolkit. Retrieved June 20, 2016, from #link("http://www.frogdesign.com/work/frog-collective-action-toolkit.html")[http:\/\/www.frogdesign.com/work/frog-collective-action-toolkit.html]], [Gray, D. (2017). Empathy map (online). Retrieved November 9, 2021, from Xplane.com], [Houde, S., & Hill, C. (1997). What do prototypes prototype? In #emph[Handbook of human-computer interaction] (pp. 367–381). North-Holland.], [IDEO Education. (2012). #emph[Design thinking for educators]. IDEO.], [Johnson, B. D. (2011). Science fiction prototyping: Designing the future with science fiction. #emph[Synthesis Lectures on Computer Science,] #emph[3]#h(0em)\(1), 1–190.https:\/\/doi.org/10.1007/978-3-031-01796-4], [Jones, P. H. (2013). #emph[Design for care: Innovating healthcare experience]. Rosenfeld.], [Jones, P. H., & VanPatter, G. K. (2009). Design 1.0, 2.0, 3.0, 4.0: The rise of visual sensemaking. NextDesign Leadership Institute.], [Kocsis, A. (2020). Prototyping: The journey and the ripple effect of knowledgeability. #emph[Fusion Journal] (18).], [Kueh, C., & Thom, R. (2018). Visualising empathy: A framework to teach user-based innovation in design. In S. Griffith, K. Carruthers, & M. Bliemel (Eds.), #emph[Visual tools for developing student capacity for cross-disciplinary collaboration, innovation and entrepreneurship]. Common Ground Publishing.], [Liedtka, J., & Ogilvie, T. (2011). #emph[Designing for growth: A design thinking tool kit for managers]. Columbia Business School Pub., Columbia University Press.], [Matheson, G. O., Pacione, C., Shultz, R. K., & Klügl, M. (2015). Leveraging human-centred design in chronic disease prevention. #emph[American Journal of Preventive Medicine,] #emph[48]#h(0em)\(4), 472–479. #link("https://doi.org/10.1016/j.amepre.2014.10.014")[https:\/\/doi.org/10.1016/j.amepre.2014.10.014]], [Medley, S., & Kueh, C. (2015). #emph[Beyond problem solving: A framework to teach design as an experiment in the university environment]. Paper presented at the Ministry of Design: From Cottage Industry to State Enterprise, St Augustine.], [Myerson, J. (2001). #emph[Ideo: Masters of innovation]. Laurence King.], [Osterwalder, A., Pigneur, Y., & Clark, T. (2010). #emph[Business model generation]. Wiley.], [sdt. (2021). Journey map: Describe how the user interact with the service, throughout its touchpoints. Retrieved November 15, 2021, from #link("https://servicedesigntools.org/tools/journey-map")[https:\/\/servicedesigntools.org/tools/journey-map]], [Stickdorn, M., & Schneider, J. (2011). #emph[This is service design thinking]. Wiley.], [Vianna, M., Vianna, Y., Adler, I., Lucena, B., & Russo, B. (2012). #emph[Design thinking business innovation]. MJV Press.])
#biohead()
#authorname[Fanke Peng]
是 University of South Australia 的副教授兼 Enterprise Fellow。她是一位屡获殊荣的教育者、设计师和研究者，研究领域包括设计驱动的创新、健康设计、数字时尚与跨文化设计。她深入参与了英国和澳大利亚的多个大型研究项目，包括 Australian Council for the Arts 的 Home Economix 项目、ACT Government Seniors Grants Programme 的 ACT Intergenerational Pen Pal Service 项目、Economic and Social Research Council（ESRC）的 E-Size 项目、Technology Strategy Board（TSB）的 Monetising Fashion Metadata and Fashioning Metadata Production Tools 项目、Engineering and Physical Science Research Council（EPSRC）的 Body Shape Recognition for Online Fashion 项目，以及 Arts & Humanities Research Council（AHRC）的 Past Present and Future Craft Practice 项目。Fanke 对设计驱动的创新以及健康与福祉设计充满热情。为了与学生分享这份热情并激励他们，她开发了新课程和教学单元，建立了创新的工作整合学习机会以及国际教师主导项目（FLP）。2020 年，她获评高等教育学会高级会士（Senior Fellow of the Higher Education Academy，SFHEA）。

