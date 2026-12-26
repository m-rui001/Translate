#import "../template.typ": *

#heading(level: 1, outlined: true, bookmarked: true)[第 7 章　同步回旋加速器]

#abstract-box[
  #text(weight: "bold", fill: accent)[摘要]　本章介绍了同步加速相位聚焦的概念，以及证实了该原理的同步回旋加速器。还讨论了固定场交变梯度加速器（FFAG）中的同步回旋加速器类型的加速。模拟练习所需的理论材料本质上是关于相位稳定性的弱聚焦同步加速器第 8 章的理论材料，以及关于横向稳定性的经典回旋加速器第 3 章或FFAG光学元件第 10 章的理论材料。本章首先简要回顾历史背景，然后介绍同步回旋加速器光学和加速技术所依赖的理论材料。同步回旋加速器的模拟仅使用三个关键字即可实现：用于磁体的 DIPOLE，以及用于加速的 CAVITE 和 SCALING。 FFAG 偶极子有其特定的关键字 FFAG 和 FFAG-SPI (第 10 章)。粒子监测使用 FAISCEAU、FAISTORE 等。光学匹配和优化以及射频程序的设计都使用FIT\[2\]。尽管没有义务，但仍会使用 INCLUDE，主要是为了简化输入数据文件。对 gnuplot 脚本的 SYSTEM 调用允许使用各种图形结束模拟； gnuplot 从 ZGOUBI.fai（由 FAISTORE 生成）、ZGOUBI.plt（由 IL $=$ 2 生成）等输出文件以及由 PRINT 命令生成的文件 ZGOUBI.\*.out 中读取数据。
]

#heading(level: 2, outlined: true, bookmarked: true)[7.1　引言]

同步回旋加速器 (SC) 加速器是 1945 年相位聚焦同步加速概念的成果 \[1-3\]。后者的演示成功地使用了小型经典回旋加速器 \[4\]（严格遵循固定闭合轨道状态下的原理验证，使用电子感应加速器 \[5\]）。

同步加速开辟了通往最高能量的道路：这是当今高能对撞机的加速方法。当时的加速技术存在固有的能量限制：由于高电场下的绝缘击穿，静电发生器的能量约为几兆伏；经典回旋加速器，由于质量相对论性增加导致等时性损失，离子能量范围为几 MeV（电子为几 keV）（第 3 章）； GeV 范围内的大型等时离子回旋加速器与提取效率 (第 4 章) 的关系；由于同步加速器辐射 (第 5 章) 导致 Widerøe 条件丧失而导致电子感应加速器。

相位聚焦需要改变加速电压的频率，因为它要跟随旋转周期的增加（式（3.3） 随着加速束向外盘旋）。结果是加速必须循环，其速率由束从注入能量到提取能量所需的时间决定。RF 频率循环的重复率通常约为 $10^2 - 10^3$ Hz，由轨道大小、能量和射频电压决定，这比回旋加速器连续波状态（束重复频率通常为数十兆赫）低几个数量级，传递的平均电流也是如此。

上述37英寸回旋加速器的成功演示，将当时正在调试的伯克利184英寸回旋加速器（图3.3）改造为同步回旋加速器，并于1946年投入运行，可产生200MeV质子束和400MeVα粒子束。

#fig("7.1", [Gatchina 1 GeV 同步回旋加速器 \[6\]], "figures/fig_7_0.jpg", width: 86%)

#tabcap("7.1")[CERN 600 MeV SC 参数]
#block(width: 100%, above: 0.3em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
  #set text(size: 8.2pt)
  #table(
    columns: (4fr, 13fr,),
    align: left + top,
    inset: 3pt,
    stroke: none,
    table.hline(stroke: 0.7pt),
    [磁极直径], [5 m],
    [磁场], [1.9T],
    [峰值电压], [25 kV],
    [射频扫描], [29$arrow.r$ 16.5 MHz],
    [重复率], [50 赫兹],
    [平均电流], [1 $mu$A],
    table.hline(stroke: 0.7pt),
  )
]

调频回旋加速器的最高束流能量是在 20 世纪 60 年代末在加特契纳（俄罗斯列宁格勒）实现的（图 7.1），以 40-60 Hz 的重复率产生 1 GeV 质子束。 600 MeV SC 是 CERN 的第一台加速器，自 1957 年起为粒子和核物理提供束流； 1964年才将粒子物理学留给CERN PS；从 1967 年开始向 ISOLDE 提供短寿命束流，直到 1990 年关闭。表 7.1 给出了其典型的高能 SC 参数；请注意小峰值加速电压，比等时回旋加速器所需的一个数量级高。 SC 技术至今仍然是热门话题，特别是在质子治疗应用中，因为使用超导磁体技术可以实现紧凑型设备（图 7.2）。

#fig("7.2", [230 MeV 超导 S2C2 \[7\]，一种用于质子治疗的 1 kHz 重复率紧凑型同步回旋加速器。参数：射频频率 60–90 MHz；磁场5T；总直径2.5 m；重量50吨], "figures/fig_7_1.jpg", width: 86%)

在这方面，一个典型的历史路线是 Orsay 同步回旋加速器（图 7.3，参数见表 7.2）：自 1991 年以来，它是法国医院环境中的两个质子治疗加速器之一 \[9\]（与尼斯的 MEDICYC \[10\]）。 157 MeV、450 Hz 重复率 SC 于 1957 年发射了第一束束流，这是典型的核物理研究装置；该设施于 1975 年关闭，以进化至 200 MeV； 1993 年，该装置被改建为强子治疗医院 IC-CPO（居里研究所奥赛质子治疗中心）。

一般来说，同步回旋加速器方法可以理解为在固定场环形加速器中应用相位聚焦技术。这是 FFAG 的一种操作方式（它们也可以使用感应加速 \[11, 12\]—第 10 章）。与经典回旋加速器相比，FFAG 使用高梯度径向或螺旋扇形偶极子，并具有强聚焦光学元件 (第 10 章)。

#fig("7.3", [Orsay 200 MeV 同步回旋加速器 \[8\] 的布局，这是一种使用旋转冷凝器进行射频循环的 450 Hz 重复率机器], "figures/fig_7_2.png", width: 86%)

#tabcap("7.2")[Orsay 200 MeV SC 的参数，最初是核物理仪器，后来转变为强子治疗]
#block(width: 100%, above: 0.3em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
  #set text(size: 8.2pt)
  #table(
    columns: (4fr, 11fr,),
    align: left + top,
    inset: 3pt,
    stroke: none,
    table.hline(stroke: 0.7pt),
    [磁极直径], [2.4 m],
    [磁场], [1.6T],
    [峰值电压], [25 kV],
    [射频扫描], [25$arrow.r$ 20 MHz],
    [重复率], [450 赫兹],
    [平均电流], [3 $mu$A],
    table.hline(stroke: 0.7pt),
  )
]

#heading(level: 2, outlined: true, bookmarked: true)[7.2　基本概念与公式]

经典回旋加速器提供了利用现有技术实现相位稳定性概念的机会。这进一步实现了离子能量的飞跃，达到 GeV 能量范围 \[6\]。

在用于演示的小型经典回旋加速器中，振荡电压施加在 dee 和面向它的扁平电极之间。电压可以很低，在千伏范围内，与回旋加速器中的等时条件所需的数百千伏相比，这是一种更容易的技术。因此，需要更多的匝数，与回旋加速器中的几百匝相比，数量级为$10^5$，但由于相位聚焦，大量匝数不再重要。

回旋加速器中同步加速的一个缺点是，由于飞行时间变化（随能量增加），射频系统以及束流传输必须循环。只有在加速间隙保持正确的射频相位（几度以内）的粒子才会被聚集在一起。不过，磁场是固定的（与也需要循环磁体的脉冲同步加速器相比），因此允许较大的重复率，但 $4 - 5$ 数量级低于回旋加速器 CW 状态，从而损害了平均电流。

在 FFAG 中，同步射频系统由模块化腔组成，提供一个或多个加速间隙，类似于同步加速器中的射频技术。偶极子之间的漂移部分提供了插入这些空腔 (第 10 章) 的空间。

#heading(level: 3, outlined: true, bookmarked: true)[7.2.1　相位稳定性]

两种加速器晶格种类（弱聚焦和强聚焦）的不同之处在于其跃迁伽马的能量范围，$gamma_(upright("tr")) = 1 / sqrt(alpha)$（$gamma_(upright("tr"))$ 在第 8.2.2 节 中定义），这是决定两种不同相聚焦和加速状态的晶格属性：低于跃迁或高于跃迁。

#fig("7.4", [同步回旋加速器中相位稳定性机制的草图。对于落在恒定同步相位$phi.alt_s$附近的粒子，在位置 B、B’、B” 处一圈又一圈地落下，会出现稳定性...], "figures/fig_7_3.png", width: 86%)

弱聚焦导致$gamma_(upright("tr")) approx nu_R$（式（8.34）），而由于旋转对称性$nu_R < 1$（式（3.19））。因此，在经典回旋加速器$gamma_(upright("tr")) < 1 < gamma$中，无论$gamma$，加速度始终高于转变，这实际上意味着加速波的负斜率，如图 7.4 所示：能量比同步粒子稍大的粒子需要更多时间绕环运行（式（3.3）（路径长度增加大于速度增加），它往往会较晚到达 RF 间隙（在$phi.alt > phi.alt_(upright("s"))$），因此，能量较低的粒子会经历较小的电压，从而使其速度更快并更早到达间隙，$phi.alt < phi.alt_(upright("s"))$，它会经历较大的电压，这会使其减速，在这两种情况下，非同步粒子都会被拉向同步相位，这会导致整体稳定的振荡运动。 $phi.alt_s$，粒子在同步相位附近保持成束状态。

在 FFAG $gamma_(upright("tr")) approx nu_R approx sqrt(1 + k) > 1$ 中（参见第 10.2 节、式（10.13） 和 10.18），其中 k 为场指数。一般来说 $gamma < gamma_(upright("tr"))$：粒子加速度低于转变（参见第 8.2.2 节，图 8.15）。

相位聚焦技术导致同步振荡，即纵向（动量、RF 相位）相空间中的粒子运动。这在第 8.2.2 节，弱聚焦同步加速器章节中得到解决。

#heading(level: 3, outlined: true, bookmarked: true)[7.2.2　横向稳定性]

经典回旋加速器的特点是基于小型$d B / d R < 0$的弱垂直聚焦和几何水平聚焦。这确保了周期性稳定性，该技术在第 3.2.2 节中得到解决。

FFAG 基于强聚焦光学元件，使用高横向梯度组合功能偶极子（通常，数 T/m 的 dB/dR 梯度，如强聚焦同步加速器 — 第 9.2.1 节）。 FFAG 晶格使用径向扇形磁体，产生“交替梯度”光学元件，该方法在第 10.2 节中介绍。他们还使用螺旋扇形偶极子，该方法在第 4.2.1 节和10.2.2中介绍。

JINR 相加速器，680 MeV，$approx 3$ m 半径，质子同步回旋加速器具有类似的结构，具有径向增加的平均磁场和螺旋方位角场变化以实现周期稳定性\[13\]。

#heading(level: 2, outlined: true, bookmarked: true)[7.3　练习]

#exer("7.1", [在同步回旋加速器模式下操作回旋加速器偶极子])

解答7.1

使用经典回旋加速器练习 (第 3.3 节) 中的偶极磁体模拟，添加 SCALING\[IOPT $= - 2$\] 和 CAVITE\[IOPT $=$ 6\] 以在同步回旋加速器模式下模拟加速循环。

#exer("7.2", [在同步回旋加速器模式下操作 FFAG])

解7.2

使用从标度 FFAG 练习中获取的晶格模拟（径向，第 10.3.1 节，或螺旋，第 10.3.2 节），添加 SCALING\[IOPT $= - 2$\] 和 CAVITE\[IOPT $= 6$\] 来模拟加速周期，同步回旋加速器模式。

#heading(level: 2, outlined: true, bookmarked: true)[7.4　本章习题解答：同步回旋加速器]

#exer("7.1", [在同步回旋加速器模式下操作回旋加速器偶极子])

该问题需要经典的回旋偶极子模型。这可以冷漠地基于

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [TOSCA关键字\[14\]和场映射：该方法在练习 3.6中设计，解答3.6。可以使用表 3.16“FieldMapSectorIndex.inc”中给出的 ZGOUBI 输入数据文件，该文件采用带有索引的 180$""^compose$ 扇形偶极子的场映射；],
    [•], [或DIPOLE关键字\[14\]：该方法也在练习 3.6中设计（3.6（c））。具有表 3.18 中给出的索引的扇区 DIPOLE 的模拟“sectorWithIndex.inc”可以替代表 3.16 的输入数据文件中的 TOSCA。],
  )
]

#tabimg("7.3", [仿真输入数据文件orbit\_20to6000keV\_FIT.dat。它使用 REBELOTE 和 FIT 发现 30 个回旋加速器轨道，间隔均匀，从 200 keV 到 6 MeV。该文件还定义了 LABEL1 \#S\_halfDipole\_SC 和 \#S\_halfDipole\_SC 以在后续数据文件中使用], "figures/tab_7_2.png", width: 90%)

#fig("7.5", [左：半偶极子上的 30 个恒定能量闭合轨道，通过运行表 7.3 的输入数据文件获得。逐步积分数据从 ZGOUBI.plt 读取，根据 TOSCA 下的 IL $=$ 2 进行填充。右、右垂直轴（圆圈）：沿着这些半圆轨道的飞行时间与刚度；左纵轴（正方形）：轨道半径], "figures/fig_7_4.png", width: 86%)

加速

同步加速器。使用 CAVITE\[IOPT $= 6$\]，选项 IOPT $=$ 6 允许从辅助文件 ZGOUBI.freqLaw.In 中读取 RF 电压定律（频率、电压等），请参见下文。在径向 FFAG 晶格的同步回旋加速器操作的情况下解决了类似的问题，可以参考练习 10.5。这里重复相同的过程，它包括三个步骤，如下。

(i) 在关注的加速度范围内找到一组闭轨道，20 keV 到 6 MeV 左右，以及它们的公转周期（几十个闭轨道就可以了，不需要逐圈，ZGOUBI 会从 ZGOUBI.freqLaw. 内容中插值）。这可以使用 FIT 来执行，表 7.3 中给出了输入数据文件，其执行产生的轨道和飞行时间显示在图 7.5 中。这里感兴趣的输出文件是 Orbits.fai，它在步骤 (ii) 中需要。

(ii) 运行一个接口程序，本质上是一个读写过程：从 Orbits.fai 读取，以正确的格式写入 ZGOUBI.freqLaw.In（表 7.4）。

#tabimg("7.4", [ZGOUBI.freqLaw.In 的内容（顶部和底部部分），ZGOUBI 在使用 CAVITE\[IOPT $= 6$\] 时读取的内容。 ZGOUBI 实际上只使用第 1 列的转数（并将根据需要进行插值）和第 4 列的旋转时间（即跨单元格的累积飞行时间）], "figures/tab_7_3.png", width: 90%)

#tabimg("7.5", [回旋加速器偶极子同步加速的仿真输入数据文件，从 20 keV 到 $tilde.op$ 6 MeV，旋转 150 圈。], "figures/tab_7_4.png", width: 90%)

(iii) 构建适当的 ZGOUBI 输入数据文件以进行加速（表 7.5）。这需要以下内容。

上述 TOSCA 建模或 DIPOLE 建模文件之一可以用作起点，经过必要的修改，如下所示：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [PARTICUL\[PROTON\]是必要的，因为使用CAVITE：它允许将能量变化转化为刚性变化（ZGOUBI利用刚性推动颗粒），],
    [•], [SCALING\[IOPT $= - 2$\] 向 CAVITE 提供 RF 程序（通过从外部文件 ZGOUBI.freqLaw.In 读取）。这里的 RF 程序只是提供了转数时间的转数依赖性（表 7.4），],
    [•], [CAVITE\[IOPT $=$ 6\] 按照预定义的 RF 程序在每次通过时增强粒子，],
    [•], [REBELOTE 将执行指针发送回输入数据文件的顶部，以进行多轮跟踪。由加速间隙处的峰值电压$hat(V) = 40$ kV 和同步相位$phi.alt_s = 30^compose$ 可以得到每匝$2 times 20$ kV 的加速率。这决定了 0.02$arrow.r$6 MeV 循环的通过次数，即 $( 6 - 0.02 ) / 0.02 = 300$，或偶极子中的 150 圈，],
    [•], [FAISTORE 存储逐向粒子数据（到某些用户定义的文件，例如 ZGOUBI.fai）。],
  )
]

#fig("7.6", [左：同步粒子从 0.02 到 6 MeV 约 150 圈的螺旋轨迹，通过运行表 7.5 的输入数据文件获得。逐步积分数据从 ZGOUBI.plt 读取，根据 TOSCA 下的 IL $=$ 2 进行填充。右、右纵轴（圈）：增加能量，半圈半圈；左纵轴（正方形）：增加轨道半径], "figures/fig_7_5.png", width: 86%)

这些同步回旋加速器加速模拟的结果如图 7.6 所示。

#exer("7.2", [在同步回旋加速器模式下操作 FFAG])

除了感应加速之外，FFAG 中通常还使用同步加速，例如 MURA FFAG \[11\] 和 KURRI 研究所的 ion-Beta \[12\]。

当前问题被视为 FFAG 章练习、第 10.3.1 节 和 10.3.2 的一部分。它需要一个FFAG环晶格，无论是放射状还是螺旋状，都无所谓。

前一种情况：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [练习 10.1中设计了径向FFAG晶格，解见10.1；],
    [•], [同步加速器加速，求解10.5。],
  )
]

对于第二种晶格，螺旋扇形，在练习 10.13（解10.13）中进行了类似的同步加速模拟。他们采用分析场建模 FFAG-SPI 和 CAVITE\[IOPT $=$ 6\] 以及同步加速。

#block(width: 100%, above: 0.8em, below: 0.4em)[
  #set par(first-line-indent: 0pt, leading: 0.7em)
  #set text(size: 7.9pt, fill: luma(108))
  开放获取 本章根据知识共享署名 4.0 国际许可证 (http:\//creativecommons.org/licenses/by/4.0/) 的条款获得许可，该许可证允许以任何媒介或格式使用、共享、改编、分发和复制，只要您对原作者和来源给予适当的认可，提供知识共享许可证的链接并表明是否进行了更改。除非材料的出处另有说明，本章中的图像或其他第三方材料均包含在本章的知识共享许可中。如果材料未包含在本章的知识共享许可中，并且您的预期用途不受法律法规允许或超出了允许的用途，则您将需要直接获得版权所有者的许可。
]

#heading(level: 2, outlined: true, bookmarked: true)[参考文献]

#bibitem("1", [V. Veksler, A new method of acceleration of relativistic particles. J. Phys. USSR 9, 153–158 (1945)])

#bibitem("2", [E.M. McMillan, The synchrotron. Phys. Rev. 68, 143–144 (1945)ADShttps:\//doi.org/10.1103/PhysRev.68.143])

#bibitem("3", [L. Jones, F. Mills, A. Sessler et al., Innovation Was Not Enough (World Scientific, 2010)])

#bibitem("4", [J.R. Richardson, et al., Frequency modulated cyclotron. Phys. Rev. 69, 669 (1946); J.R. Richardson, et al., Development of the frequency modulated cyclotron. Phys. Rev. 73, 424 (1948). https:\//journals.aps.org/pr/abstract/10.1103/PhysRev.73.424 University of California, Berkeley, California, Lawrence Radiation Laboratory: The 184-inch synchrocyclotron. https:\//www.gutenberg.org/files/33397/33397-h/33397-h.htm\#THE\_184-INCH\_SYNCHROCYCLOTRON])

#bibitem("5", [F.K. Goward, D.E. Barnes, Experimental 8 MeV synchrotron for electron acceleration. Nature 158, 413 (1946)ADShttps:\//doi.org/10.1038/158413a0])

#bibitem("6", [O.A. Shcherbakov, et al., Spallation neutron source at the 1 GeV synchrocyclotron of PNPI, in Proceedings of the RuPAC-2016, Peterhof, St. Petersburg, 21–25 November, 2016. https:\//accelconf.web.cern.ch/rupac2016/talks/wezmh01\_talk.pdf Fig. 7.1: Copyrights under license CC-BY-3.0, https:\//creativecommons.org/licenses/by/3.0; no change to the material])

#bibitem("7", [S. Henrotin, et al., Commissioning and testing of the first IBA S2C2, in TUP07 Proceedings of Cyclotrons2016, Zurich, Switzerland. https:\//accelconf.web.cern.ch/cyclotrons2016/papers/tup07.pdf Fig. 7.2: Copyrights under license CC-BY-3.0, https:\//creativecommons.org/licenses/by/3.0; no change to the material])

#bibitem("8", [A. Laisné, et al., The Orsay 200 MeV Synchrocyclotron. https:\//accelconf.web.cern.ch/c78/papers/a-09.pdf Fig. 7.3: Copyrights under license CC-BY-3.0, https:\//creativecommons.org/licenses/by/3.0; no change to the material])

#bibitem("9", [S. Meyroneinc, et al., Beam quality for protontherapy at C.P.O, in Proceedings of the 15th International Conference on Cyclotrons and their Applications, Caen, France (1998). https:\//accelconf.web.cern.ch/c98/papers/a-04.pdf])

#bibitem("10", [P. Mandrillon, et al., Commissioning and implementation of the MEDICYC CYCLOTRON PROGRAMME, in Proceedings of the Twelfth International Conference on Cyclotrons and their Applications, Berlin, Germany. https:\//accelconf.web.cern.ch/c89/papers/e-05.pdf])

#bibitem("11", [F.T. Cole, O Camelot, a Memoir of the MURA Years. Cyclotron Conference, East Lansing, USA, May 13–17 (2001). https:\//accelconf.web.cern.ch/accelconf/c01/cyc2001/extra/Cole.pdf])

#bibitem("12", [M. Tanigaki, et al., Construction of FFAG accelerators in KURRI for ADS study, Proceedings of the EPAC 2004 Accelerator Conference, pp. 2676–2678 (2004). http:\//accelconf.web.cern.ch/accelconf/e04/PAPERS/THPLT078.PDF])

#bibitem("13", [L.M. Onischenko, JINR Phasotron, in Proceedings of the Pac 1987 Conference. https:\//accelconf.web.cern.ch/p87/PDF/PAC1987\_0878.pdf])

#bibitem("14", [F. Méot, Zgoubi Users’ Guide. https:\//www.osti.gov/biblio/1062013-zgoubi-users-guide. Sourceforge latest version: https:\//sourceforge.net/p/zgoubi/code/HEAD/tree/trunk/guide/Zgoubi.pdf])
