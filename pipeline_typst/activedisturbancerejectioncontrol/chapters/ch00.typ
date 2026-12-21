#import "../template.typ": *
#import "../figures.typ": *

// ================= 前置部分 =================
#h1[序言]

本书为实践者、学生和科研人员奉上一件强大的工具——自抗扰控制（Active Disturbance Rejection Control，ADRC）。其工作原理与随之而来的控制律都被阐述得完全可理解、易于执行。它面向的是复杂度高、不确定性大、物理约束无处不在的真实控制问题，而解决方案必须保持简单与透明。

在过去十年间，两位作者一直活跃在技术发展的最前沿，在把 ADRC 塑造为可服务于工程实践各领域的控制系统设计平台方面发挥了重要作用。他们怀着坚定的信念，致力于帮助读者找到一种可行的替代方案，以取代已有百年历史却仍占主导地位、依赖试错整定的 PID（比例—积分—微分）控制；本书使这一替代方案既有理论依据又切实可行。其成果是一本结构严谨的著作：它循循善诱地引导初学者掌握要领，同时为回头查阅的读者提供参考书与使用手册。

第 2 章从两个物理实例切入，正面抛出核心问题：为了控制这些动态系统，我们究竟需要了解它们多少？由此开启“初识 ADRC”之旅，并把 ADRC 呈现为自动控制领域的一次范式转变。此处叙述风格是“展示而非说教”，让具备一定大学物理与数学基础的读者能够跟随叙述拆解控制问题，并自然而然地抵达 ADRC 的核心设计原则。一旦读者读进去，便再难回头。

第 2 章之后，后续各章给出具体阐述：第 3 章把 ADRC 推广到 N 阶系统；第 4、5 章分别从时域和频域加以诠释与可视化；第 6 章对其加以扩展和修正，以表明“ADRC 并非一组固定方程”，而是“一个模块化、灵活的框架，可以针对具体应用量身定制”。

本书第一篇（原理）在第 7 章收束，该章概述这一活跃的研究领域，并引出第二篇（实践）。的确是要走向实践！第 8—10 章在不到 50 页的篇幅里，涵盖了把 ADRC 离散化（状态空间形式与传递函数形式）、安排控制器之间的无扰切换、处理执行器饱和、噪声与纯滞后等物理不完美因素，最终直接落到 MATLAB/Simulink 或 C 语言的软件实现。其关键在于自足性：一个使用者动手尝试 ADRC 并解决真实问题所需的一切，几乎都在这里，第 11 章即展示了这一点。

事实上，本书不必顺序阅读。例如，读者可以先跳到第二篇，用其中以 C 代码或 Simulink 模块实现的“配方式”流程做一些快速的概念验证，然后再回到第一篇更深入地理解其背后的原理。注意，这些流程在最后一章被整体汇总以便快速查阅，同时还有作者对 ADRC 作为未来首选工具的前景展望。

最后，我要亲自感谢两位作者为写就这样一本面向广泛读者的案头书所付出的奉献与无私。十多年来，能亲眼见证他们作为学者与实践者的职业成长——这种结合本身就很难得——是我莫大的荣幸。他们为控制工程领域做了一件大好事：提供了一本务实、自足的 ADRC 入门书，把原理与实践紧密相连。他们竭尽所能使本书对读者友好、人人可懂、开箱即用。在这本紧凑的基础读物中未及涵盖的内容（例如严格的数学分析），他们在第 7 章给出了领域概览和进一步阅读的文献。

让新时代开始吧！

#v(0.4em)
#align(right)[
  美国俄亥俄州克利夫兰\
  Zhiqiang Gao（高志强）\
  2024 年 7 月
]

#h1[前言]

自抗扰控制（ADRC）成为活跃的研究课题已近二十年。它见证了诸多理论上的成功，包括严格稳定性证明的推导，以及对各类自抗扰方案动态特性的理解。在此期间，该领域报道了若干成功的实际应用。最近几年，基于 ADRC 方法的商用控制器供应量增长惊人。

我们于 2010 年代初开始从事 ADRC 研究。如今，我们在 ADRC 的理论与实践两方面合计已有逾二十年的经验。在此期间，我们发表了大量相关成果，资历在网络上亦可广泛查证。通过本书，我们把在学术界和工业界积累的知识结合起来，为读者提供一条系统而平易的通往 ADRC 世界的路径。

我们为什么决定写一本关于 ADRC 的书，又为什么是现在？随着 ADRC 领域不断前进，我们希望提供一份全面且紧跟前沿的导论，确保新一代读者拥有可以立足并加以改进的坚实基础。我们希望这本书具有可读性、语言清晰、内容可复现。当前学术界与工业界对 ADRC 的兴趣骤增，新来者很容易被层出不穷的新成果淹没，却未能真正理解其基础。通过本书，我们想对 ADRC 这一主题作一次全新的呈现：发掘其基本原理，同时强调它与经典控制的联系。鉴于微处理器与多处理器技术的飞速进步使先进控制器的应用成为可能，这样的处理显得尤为及时。可以预见，ADRC 未来发展的限制很难来自计算能力，而更可能来自对其算法设计、评估与测试方法论缺乏基本理解。因此，我们力求让本书惠及真正需要入门的人。简言之：若想“说” ADRC，先得学会它的语言。

本书面向多样化的读者群体，面向所有怀有同一愿望的人：把东西落到实处！这一共同主题对我们很重要，因为我们自己喜欢把事情做成，所以想为那些想做出实际影响的人写一本书——他们可以把书中的东西拿来仿真、部署。本书的构造方式力求让每个人都有收获，也许只除了期待定理—证明式内容的读者。我们提供多样而平易的内容，契合本书副标题“从原理到实践”。依照读者的背景，我们在这条路上接引他们：对从零开始的人，我们从起点接起；对已有知识的人，我们在通往实践的中途接起；对回头再读的人，我们还准备了参考式的章节，可快速引向浓缩的公式，直接用于软件实现。基于以上考虑，本书可用作教科书、手册或参考书，学生、实践者与科研人员都能轻松上手。凡有可能，我们避免术语；不得不使用时，我们会把它拆解清楚。

在第 1 章中，我们将说明塑造本书写作的关键动机。它们深刻影响了本书的结构，并促使我们偏离某些（不成文的）惯例。阅读时，无论你何时觉得这本书可能有些与众不同，原因都在于此——一切只为一个目标：支持你把 ADRC 付诸实践。

#h3[致谢]
#strong[Gernot Herbst]：写一本 ADRC 入门书的想法在我脑中盘桓已久。它最终成为这样一本书，全靠与 Rafal Madonski 的联手。我想不出更好的合著者了！特别感谢 Arne-Jens Hempel 多年来的学术同行之谊，以及 Ringo Lehmann 对实验室的无私支持（不仅限于本书）。感谢我在德国开姆尼茨西门子股份公司电力电子研发部的前同事们——尤其是 Thomas Demuth、Frank Appelt 和 Jörg Weiß——与他们的许多富有成效的讨论磨砺了我对真实控制系统的看法。而最重要的是，没有家人，一切都无从谈起。

#strong[Rafal Madonski]：我要感谢 Hebertt Sira-Ramírez、Shihua Li、Jun Yang 三位教授以及我信赖的合著者 Gernot Herbst，他们是我在 ADRC 领域灵感的不竭源泉。还要感谢 Krzysztof Łakomy、Momir Stankovic、Mario Ramirez-Neria、Wenchao Xue、Sun Li 和 Jacek Czeczot 多年来的无私支持。最后，我把本书中的工作献给家人：献给母亲 Barbara 及其始终如一的鼓励，献给父亲 Zbigniew 这一坚实的依靠，献给妹妹 Justyna 及其品格，献给妻子 Magda——我们永远没准备好，但这从未阻止我们前行。

两位作者谨向高志强（Zhiqiang Gao）教授致以衷心的感谢。他不仅激发了我们对 ADRC 世界的兴趣，而且在控制领域那片迷雾重重的水域中始终是引导我们的明灯；通过极为慷慨的支持，他还促成了本书的开放获取出版。

#v(0.4em)
#grid(columns: (1fr, 1fr), [
  #align(left)[
    德国茨维考\
    Gernot Herbst
  ]
], [
  #align(right)[
    波兰波兹南\
    Rafal Madonski
  ]
])
#v(0.2em)
#align(right)[2024 年 7 月]

#v(0.8em)
#block(width: 100%, fill: luma(246), inset: 8pt, radius: 1pt)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 8.8pt, fill: luma(60))
  原书版本已经修订。本书的勘误见 #link("https://doi.org/10.1007/978-3-031-72687-3")[https://doi.org/10.1007/978-3-031-72687-3]。
]

#h1[缩略语]
#let acr = (
  ("ADRC", "自抗扰控制（Active Disturbance Rejection Control）"),
  ("CL", "闭环（Closed Loop）"),
  ("CT", "连续时间（Continuous Time）"),
  ("DC", "直流（Direct Current）"),
  ("DT", "离散时间（Discrete Time）"),
  ("FB", "反馈（Feedback）"),
  ("FF", "前馈（Feedforward）"),
  ("ESO", "扩张状态观测器（Extended State Observer）"),
  ("ESR", "等效串联电阻（Equivalent Series Resistance）"),
  ("LADRC", "线性自抗扰控制（Linear Active Disturbance Rejection Control）"),
  ("LHP", "左半平面（Left Half Plane）"),
  ("MAD", "平均绝对偏差（Mean Absolute Deviation）"),
  ("MCU", "微控制器单元（Microcontroller Unit）"),
  ("MPC", "模型预测控制（Model Predictive Control）"),
  ("NADRC", "非线性自抗扰控制（Nonlinear Active Disturbance Rejection Control）"),
  ("NESO", "非线性扩张状态观测器（Nonlinear Extended State Observer）"),
  ("NLSEF", "非线性状态误差反馈（Nonlinear State Error Feedback）"),
  ("NR", "不可实现的（Non-realizable）"),
  ("PD", "比例—微分（Proportional Derivative）"),
  ("PLC", "可编程逻辑控制器（Programmable Logic Controller）"),
  ("PI", "比例—积分（Proportional Integral）"),
  ("PID", "比例—积分—微分（Proportional Integral Derivative）"),
  ("PF", "前置滤波器（Preﬁlter）"),
  ("PWM", "脉宽调制（Pulse Width Modulation）"),
  ("RHP", "右半平面（Right Half Plane）"),
  ("RMS", "均方根（Root Mean Square）"),
  ("SISO", "单输入单输出（Single Input, Single Output）"),
  ("TD", "跟踪微分器（Tracking Diﬀerentiator）"),
  ("TF", "传递函数（Transfer Function）"),
  ("ZOH", "零阶保持（Zero-Order Hold）"),
  ("2DOF", "二自由度（Two Degrees of Freedom）"),
)
#grid(
  columns: (auto, 1fr),
  column-gutter: 16pt,
  row-gutter: 0.48em,
  ..acr.map(((a, b)) => (text(font: ("Times New Roman", "Noto Serif SC"), weight: "bold", a), b)).flatten()
)

// ---------- 第一篇扉页 ----------
#pagebreak()
#page(margin: 3.2cm)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(3.2cm)
  #align(center)[
    #text(font: sans, size: 13pt, fill: accent2, tracking: 1pt)[PART I]
    #v(0.5cm)
    #text(font: sans, size: 30pt, weight: "bold", fill: accent)[第一篇　原理]
    #v(0.65cm)
    #text(font: sans, size: 14pt, fill: luma(70))[Foundations]
    #v(1.0cm)
    #line(length: 45%, stroke: 1pt + accent)
    #v(0.9cm)
    #block(width: 76%)[
      #set par(justify: true, leading: 0.85em)
      #set text(size: 10.2pt, fill: luma(50))
      本篇以教程的方式介绍 ADRC 的理论基础：从直观的物理实例出发，建立一阶与高阶线性 ADRC 的模型、控制律与扩张状态观测器，给出带宽参数化整定方法，从时域与频域加以诠释，并讨论其模块化的扩展与变体。
    ]
  ]
]
