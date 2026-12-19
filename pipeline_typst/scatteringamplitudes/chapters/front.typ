// ============================================================
//  前言、致谢与缩略语
// ============================================================
#heading(level: 1, numbering: none)[前言]

散射振幅被誉为“宇宙中最完美的微观结构”。#footnote[L. J. Dixon, “Scattering amplitudes: the most perfect microscopic structures in the universe,” J. Phys. A 44 (2011) 454001.] 散射振幅是量子场论中的基本构件，使我们能够预言粒子碰撞结果的概率。因此，它们是连接理论与实验的关键纽带。例如，借助它们可以把粒子物理标准模型的预言与 CERN 大型强子对撞机（LHC）上收集到的对撞机数据进行检验。

量子场论中散射振幅的研究有着悠久的历史，可以追溯到 20 世纪 60 年代的解析 S 矩阵纲领。现代意义上的这一领域可以追溯到 20 世纪 80 年代。当时，振幅计算的最前沿是树级（即微扰论最低阶）的五胶子散射。Parke 与 Taylor 著名地把原本长达数页的结果化简为一行优美的公式，这为规范理论中散射振幅背后隐藏的简洁性提供了最早的一批线索之一。时至今日，最前沿已经推进了若干个圈阶，也就是在耦合常数的微扰展开中达到了更高阶。这得益于许多概念上的进展。现代方法通常使用规范不变的构件，而不是传统的费曼图，来组织计算。微扰幺正性使得我们可以写出回收利用这些规范不变构件的关系式，实际上在粒子数目和圈阶两方面都导致递推关系。这与对散射振幅在圈级解析结构的更深刻理解密切相关。

本讲义为任何希望进一步了解这一迷人主题的读者提供入门介绍。它适合硕士或博士阶段的学生。我们特意选取了一些专题，使其可用于一学期的大学课程。这基于我们在柏林与都灵大学的硕士阶段以及世界各地博士暑期学校的教学经验。此外，对于希望在这一领域开展研究的研究生，它也可以作为一本有用的入门读物。本书各章涵盖必要的量子场论背景、树级与单圈散射振幅的在壳技术，以及用于计算费曼圈积分的专门技术。正文配有大量习题，我们给出了完整详细的解答，并提供了如何用计算机代数程序实现这些内容的例子。补充材料、MATHEMATICA 笔记本、勘误以及更多信息在以下专门网站上提供与维护：

#align(center)[#link("https://scattering-amplitudes.mpp.mpg.de/scattering-amplitudes-in-qft/")]

我们的目标是为读者提供一个有用的起点，使他们能够进入并贡献于这一蓬勃发展的研究领域。事实上，上述所有进展都极大地提升了粒子物理界为对撞机物理相关粒子散射过程作出更精确预言的能力。除此之外，近期的应用把多圈技术用于爱因斯坦引力理论，为黑洞与中子星相遇时发出的引力波波形提供高效、高精度的预言。因此，它们为当前与未来的引力波探测器的数据分析奠定了基础。此外，近期对量子场论中散射振幅的研究所揭示的一些性质——如隐藏对称性、对偶性以及概念上全新的方法——教会了我们思考量子场论的全新方式。这最终可能导向对理论的重新表述，其中费曼图不再扮演基础性的角色。自 2009 年以来，这一快速发展的理论物理领域每年举办“Amplitudes”会议，汇聚了对散射振幅的形式与现象学两方面都感兴趣的研究者，其应用范围从纯数学一直到对撞机物理与引力波物理。

现代散射振幅在壳方法的一些内容，在 Srednicki（《Quantum Field Theory》）、Zee（《Quantum Field Theory in a Nutshell》）与 Schwartz（《Quantum Field Theory and the Standard Model》）的量子场论教科书，以及 Mangano 与 Parke（《Multiparton Amplitudes in Gauge Theories》）和 Dixon（《Calculating Scattering Amplitudes Efficiently》）的专题综述中也有讨论。覆盖本讲义其他近期综述包括 Weinzierl 的《Tales of 1001 Gluons》与《Feynman Integrals》。这些综述提供了全面的介绍，对偏数学的读者尤其有趣。关于散射振幅的进阶专题，特别是超对称理论中的发展，我们强烈推荐 Elvang 与 Huang 的教科书《Scattering Amplitudes in Gauge Theory and Gravity》以及 Arkani-Hamed、Bourjaily、Cachazo、Goncharov、Postnikov 与 Trnka 的研究专著《Grassmannian Geometry of Scattering Amplitudes》。

#v(1.2em)
#align(right)[
  都灵，意大利　　Simon Badger\
  慕尼黑，德国　　Johannes M. Henn\
  柏林，德国　　　Jan C. Plefka\
  都灵，意大利　　Simone Zoia\
  2023 年 6 月
]

#pagebreak()
#heading(level: 1, numbering: none)[致谢]

我们感谢 Sorana Scholtes 的协调工作、Ryan Moodie 对网站的帮助，以及 Elena Mendoza 和 Ekta Chaubey 对手稿提出的有益意见。

本项目获得了欧盟“地平线 2020”研究与创新计划下欧洲研究理事会（ERC）的资助，项目为“Novel structures in scattering amplitudes”（资助协议编号 725110）和“High precision multi-jet dynamics at the LHC”（资助协议编号 772099）。

#pagebreak()
#heading(level: 1, numbering: none)[缩略语]

#set par(first-line-indent: 0pt)
#table(
  columns: (auto, 1fr),
  stroke: none,
  inset: (x: 0.5em, y: 0.28em),
  table.header([*缩略语*], [*全称 / 中文*]),
  [BCFW], [Britto, Cachazo, Feng, Witten],
  [BCJ], [Bern, Carrasco, Johansson],
  [CERN], [欧洲核子研究中心（Conseil européen pour la recherche nucléaire）],
  [DDM], [Del Duca, Dixon, Maltoni],
  [DE], [微分方程（Differential equation）],
  [EH], [Einstein, Hilbert],
  [IBP], [分部积分（Integration by parts）],
  [IR], [红外（Infrared）],
  [ISP], [不可约标量积（Irreducible scalar product）],
  [KLT], [Kawai, Lewellen, Tye],
  [LHC], [大型强子对撞机（Large hadron collider）],
  [LHS], [左边（Left-hand side）],
  [LO], [领头阶（Leading order）],
  [MHV], [最大螺旋度破坏（Maximally helicity violating）],
  [MI], [主积分（Master integral）],
  [NMHV], [次最大螺旋度破坏（Next-to maximally helicity violating）],
  [OPP], [Ossola, Papadopoulos, Pittau],
  [QCD], [量子色动力学（Quantum chromodynamics）],
  [QED], [量子电动力学（Quantum electrodynamics）],
  [QFT], [量子场论（Quantum field theory）],
  [RHS], [右边（Right-hand side）],
  [sYM], [超杨–米尔斯（super Yang-Mills）],
  [UV], [紫外（Ultraviolet）],
  [YM], [杨–米尔斯（Yang-Mills）],
)
#set par(first-line-indent: (amount: 2em, all: true))
