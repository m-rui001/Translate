#import "../template.typ": *
#import "../cetz_figs.typ": *

// 前言、符号与约定

= 前言

对称性自科学诞生之日起就伴随着我们理解自然内部运行机制的尝试。自发对称破缺（SSB）这一强有力的概念，使人们能够把复杂的实验现象学与自然规律的简单性调和起来。因此，它几乎是每一部量子场论教材中必不可少的要素。然而，教科书层次的通常处理，只不过给出了这一学科在 20 世纪 60 年代早期发展阶段的简化版本。这很难公正地体现 SSB 的丰富性与美感。此外，过去二十年中该领域的发展，显著加深了我们对量子多体系统中 SSB 的理解。

本书试图填补文献中的这一空白，从有效场论（EFT）的视角给出 SSB 图景的最新综述。在写作本书时，我的目标读者是各个资历层次、熟悉量子场论基本概念的学习者。正文的风格和所需数学背景，大概最适合理论物理专业的研究生。不过，本书的入门部分对高年级本科生也可能是可以接受的。他们首先学习本书第一部分将会受益，该部分在初等层次上介绍 SSB 概念及其 EFT 描述。更有经验的读者可以直接进入第二部分。这部分以标准教科书层次概述 SSB 物理，但已经包含了许多在其他地方很难找到的、对学生友好的细节。SSB 的 EFT 核心技术则在第三、第四部分展开。这些部分对该学科作了全面阐述，从 20 世纪 60 年代的开创性工作一直讲到一些原本只散见于研究文献中的近期进展。

本书所纳入的最重要近期成果，在写作时已经有大约十年历史。这尤其适用于南部–戈尔德斯通（NG）玻色子的完整分类（第 6 章）、量子多体系统中自发破缺内部对称性的 EFT 形式体系（第 8 章），以及 EFT 在自发破缺时空对称性系统中的应用（第 13、14 章）。不过，书中所包含的某些材料也反映了在我已经开始写作之后才出现的新工作。这尤其体现在第 10 章关于 NG 玻色子散射的讨论中。最后，第 12 章提出了一套实现自发破缺时空对称性的新形式体系；据我所知，它此前尚未以这种形式出现。这显著影响了第 13、14 章关于破缺时空对称性 EFT 的叙述。我希望这一改变是向好的。

写作本书让我学到的一点是：对任何主题的理解都是一个永无止境的演化过程。因此，我想向一路帮助过我的人表达谢意。首先，我感谢 Angelo Esposito、Yoshimasa Hidaka 和 Jiří Novotný，他们批判性地阅读了部分手稿并给出了建设性反馈，帮助我在多个方面改进了正文。多年来与众多导师和合作者的交流塑造了我对本书主题以及一般有效场论的看法，其中包括 Jens O. Andersen、Christoph P. Hofmann、Jiří Hošek、Martin Mojahed、Sergej Moroz、Hitoshi Murayama、Jiří Novotný、Riccardo Penco、Aleksi Vuorinen、Haruki Watanabe 和 Naoki Yamamoto。最后但同样重要的是，我要感谢 Stefan Theisen 鼓励我撰写本书。

#block(width: 100%, above: 1.2em)[
  #set par(first-line-indent: 0em)
  #grid(columns: (1fr, auto), align(left)[挪威，斯塔万格], align(right)[Tomáš Brauner], align(left)[2023 年 9 月], align(right)[])
]

= 符号与约定

== 缩略语表

下表列出本书中出现的缩略语及其在固定搭配中的用法：

#booktable(columns: (auto, 1fr),
  table.header([*缩略语*], [*全称与含义*]),
  [ChPT], [手征微扰论（chiral perturbation theory）],
  [CS], [陈–西蒙斯（Chern–Simons，拉格朗日量、理论）],
  [DBI], [狄拉克–玻恩–英费尔德（Dirac–Born–Infeld，拉格朗日量、理论）],
  [DM], [贾洛申斯基–守谷（Dzyaloshinskii–Moriya，相互作用、项）],
  [EFT], [有效场论（effective field theory）],
  [EM], [能量–动量（张量）（energy–momentum ⊗）],
  [EoM], [运动方程（equation of motion）],
  [GW], [戈尔德斯通–维尔切克（Goldstone–Wilczek，流）],
  [IHC], [逆希格斯约束（inverse Higgs constraint）],
  [LC], [列维–奇维塔（Levi-Civita，联络、符号、张量）],
  [LO], [领头阶（leading order）],
  [MC], [毛雷尔–嘉当（Maurer–Cartan，方程、形式）],
  [NG], [南部–戈尔德斯通（Nambu–Goldstone，玻色子、场、模式）],
  [NLO], [次领头阶（next-to-leading order）],
  [QCD], [量子色动力学（quantum chromodynamics）],
  [SSB], [自发对称破缺（spontaneous symmetry breaking）],
  [VEV], [真空期望值（vacuum expectation value）],
  [VPD], [保体积微分同胚（volume-preserving diffeomorphism）],
  [WZ], [韦斯–朱米诺（Wess–Zumino，作用量、项）],
)

为方便读者，每个缩略语在某一章中首次出现时，正文中也会给出其定义。

== 数学约定

本书面向物理学不同领域的读者，因此要在不疏远某些读者的前提下保持记号一致，几乎是不可能的。我因而尽量采用尽可能贴近实际惯例的约定，代价是记号会带有一定的语境依赖性。

讨论动力学具有洛伦兹不变性的物理系统时，采用“相对论性”记号。除非（在少数例外情形下）另有说明，均假定平直闵可夫斯基时空。书中大部分内容对任意维数 $D >= 3$ 的时空都成立；这一限制的理由见 15.2 节。需要时默认采用类时闵可夫斯基度规

$ g_(mu nu) equiv "diag"(+1, -1, -1, ...) , $

时空矢量（在 $D = 4$ 维时即四维矢量）用斜体记号：$p, q, ...$。由闵可夫斯基度规诱导的时空矢量内积用点号表示：

$ p dot q equiv g_(mu nu) p^mu q^nu = p_mu q^mu = p^mu q_mu . $

这里对任意一对重复指标（一个协变、一个逆变）使用爱因斯坦求和约定。闵可夫斯基时空中的列维–奇维塔张量 $epsilon_(mu nu lambda ...)$ 归一化为 $epsilon_(012 ...) = 1$。最后，始终采用高能物理中的“自然单位制”，即光速 $c$ 与约化普朗克常数 $upright("ℏ")$ 均取为 1。于是，相对论性粒子的能量与动量分别等同于相应量子力学平面波的频率与波矢。此外，粒子能量–动量的闵可夫斯基平方为 $p^2 equiv p dot p = m^2$，其中 $m$ 为粒子的静止质量。

相反，在缺乏明显洛伦兹不变性的系统中（这常见于凝聚态物理应用），采用“非相对论性”记号。此时空间矢量用粗斜体表示：$bold(a), bold(b), ...$。仍使用爱因斯坦求和约定，但指标不再用闵可夫斯基度规升降；相反，上下指标只是为了视觉清晰而混用，并视为等价。形式上，这只相当于使用平直欧几里得度规 $g_(r s) equiv delta_(r s)$。两个空间矢量的点积于是可以写成若干等价形式，例如

$ bold(a) dot bold(b) = delta_(r s) a^r b^s = a_r b^r = a^r b_r = a^r b^r = a_r b_r . $

符号 $nabla$ 表示梯度算符，即分量为 $partial_r equiv partial \/ partial x^r$ 的空间矢量微分算符。凡是需要明确写出时，空间维数记作 $d equiv D - 1$。