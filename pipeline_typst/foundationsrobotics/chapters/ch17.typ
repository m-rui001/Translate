#import "../template.typ": *
#ch-title[第 17 章　六足机器人搭建实验]
#chapinfo([David Hinwood#super[1] 和 Damith Herath#super[1]], [(1) 堪培拉大学，Bruce，ACT 2617，澳大利亚 \\ David Hinwood（通信作者）电子邮箱：David.Hinwood\@canberra.edu.au \\ Damith Herath 电子邮箱：Damith.Herath\@Canberra.edu.au])
#sec[17.1　引言]
机器人学是一门实践性学科。正如本书前文所述，通过实践主动构建自己对这一学科的知识至关重要。本章给出的一系列项目建立在全书已建立的理论基础之上，并提示读者：当根据已学内容发现当前知识存在缺口时，需要进一步探索。这些项目拓展了第 12 章关于六足机器人的具身设计与原型设计概念。我们将为你提供一份实践指南，指导你基于“第一性原理”从零开始构建机器人。完成后，你将获得将数学概念落实到实际应用中以及与硬件通信的经验。请注意，本章会经常引用与本书相关的在线资源（https:\/\/foundations-of-robotics.org）。你将：

#blist([学习用于从六足机器人的腿部组件推导运动学方程的编程技术。这些方程包括末端执行器（EE）坐标系的直接运动学（DK）齐次变换方程和逆运动学（IK）方程。], [使用编程技术创建并操作几何雅可比矩阵，以分析机械腿的行为。], [理解并实现基于串行的通信，这是与机器人系统通信的一种标准方法。])

我们将讨论六足机器人单腿的开发，并在本章的前三个项目中开展运动学分析。我们强调用 Python 代码示例直观地描述机器人学中的数学概念。最后一个项目将使用 C++ 代码探讨串行通信，讨论按位操作，以高效地将数值数据发送给微控制器。相关在线资源提供的 Docker 配置可确保本章介绍的示例开箱即用。请使用 Python 3.6 或更高版本运行本章给出的代码段。

#sec[17.2　项目一：定义机器人系统]
#subsec[17.2.1　项目目标]
#blist([根据概念设计定义机械系统，并规划建模技术。], [调研并确定适合该任务的执行器。])

#subsec[17.2.2　项目描述]
我们首先总结六足系统的需求。如第 12 章所述，六足机器人有六条腿，每条腿包含四个执行器。六足机器人采用第 8 章讨论的三足步态运动。首先，我们驱动腿的基座做侧向运动。接着，三个旋转连杆对紧随第一个执行器之后，构成腿组件的其余部分，如图 17.1 所示。

#fig("figures/472420_1_En_17_Fig1_HTML.png", "17.1", [所提出六足平台单腿的渲染图。Bryce Cronin/CC BY-NC-ND 4.0。#link("http://www.cronin.cloud/hexapod")[www.cronin.cloud/hexapod]], w: 82%)

第 12 章所述原始案例研究中使用的执行器是旋转式 Dynamixel MX28r（Dynamixel，2021）执行器。每个 MX28r 都包含一个微控制器，该微控制器运行带编码器的底层 PID 控制回路。这些底层控制器使六足案例研究的原始开发人员能够下达执行器期望角度和速度的指令，并确信其行为会正确执行。

#subsec[17.2.3　项目任务]
#subsubsec[17.2.3.1　任务一：基本问题]
#blist([观察图 17.1 所示的机械腿，指出该腿属于哪种机械装置类型，即并联结构还是串联连杆机器人。], [参照第 10 章中的定义，列出对下列关系进行建模的合适技术。对于位置关系，机器人腿的足端/末端位置如何与执行器位置相关联？对于速度关系，机器人腿的足端/末端速度如何与执行器速度相关联？对于动力学关系，机器人足端/末端的期望运动、力和力矩如何与执行器施加的力矩相关联？])

#subsubsec[17.2.3.2　任务二：组件调研]
#blist([六足机器人最初的设计选用了前文所述的 MX28r 执行器。你认为在选择这些执行器时考虑了哪些设计因素？回答此问题时可以作出假设，并思考以下方面：六足机器人的重量及其在各腿上的分布；电池和电子设备等组件；执行器的重量与转矩容量。], [你可以在本书的配套网站上找到适合本项目的执行器列表。逐项查看该页面列出的执行器，并分析每个执行器的数据手册，同时记录其各项优点。然后，为六足机器人模型确定最优方案。请考虑位置/速度跟踪、行走时处理碰撞以及执行器强度等参数。])

#sec[17.3　项目二：位置运动学建模]
#subsec[17.3.1　项目目标]
#blist([使用 Python 实现六足机器人腿的 DH 参数。], [以编程方式计算正运动学齐次变换矩阵。], [建立机器人腿的逆运动学解。], [学习如何验证位置关系。])

#subsec[17.3.2　项目描述]
由于我们的机器人腿采用标准的关节—连杆对结构，可以用 DH 参数定义该系统。表 17.1 给出了这些参数，其中假设世界坐标系与腿基座坐标系重合，即与六足机器人本体的连接点重合。这些参数还包括额外的 qlim 参数（用于保存每个执行器的位置限位）。最后，我们用图 17.2 所示的运动学简图对这些参数进行可视化。

#block(breakable: false, width: 100%)[
#tabcap("17.1", [机器人腿的 DH 参数])
#block(breakable: true, width: 100%, above: 0.3em, below: 0.5em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.35em)
  #set text(size: 9pt)
  #show table.cell: set align(left + top)
  #table(columns: (auto, 1fr, 1fr, 1fr, 1fr), inset: 4.5pt, stroke: 0.4pt + rgb("#8a8a8a"),
    table.header([#strong[#emph[i]]], [#strong[1]], [#strong[2]], [#strong[3]], [#strong[4]]),
    [#strong[#emph[a] #emph[i]]],
    [0.071],
    [0.104],
    [0.048],
    [0.041],
    [#strong[#emph[d] #emph[i]]],
    [0],
    [0],
    [0],
    [0],
    [#strong[#emph[α] #emph[i]]],
    [$pi / 2$],
    [0],
    [0],
    [$- pi / 2$],
    [#strong[#emph[qlim]]],
    [$- frac(2 pi, 9) \, frac(2 pi, 9)$],
    [$- pi / 2 \, pi / 2$],
    [$- pi / 2 \, pi / 2$],
    [$- pi / 2 \, pi / 2$])
]

]

#fig("figures/472420_1_En_17_Fig2_HTML.png", "17.2", [表 17.1 所示 DH 参数的可视化。我们用红色坐标系标出末端执行器（EE）位置，世界坐标系则显示为蓝色。注意，所示构型中四个关节处于任意角度。], w: 82%)

#subsec[17.3.3　项目任务]
#subsubsec[17.3.3.1　任务一：编写 DH 参数代码]
注：这些问题中提到的代码段位于第 3.4 节。

#blist([采用表 17.1 和图 17.2 中给出的 DH 参数。使用其中的数值（表 17.1），通过 Python 中的机器人工具箱（Robotics Toolbox）创建机器人腿的仿真版本。], [使用该工具箱创建机器人时，务必包含表 17.1 中的关节限位（#emph[qlim]）变量。作为本任务的起点，请参见代码段 2。])

#subsubsec[17.3.3.2　任务二：运动学]
#blist([使用 spatial math 库和表 17.1 中的数值，计算机器人腿的 DK 齐次变换。解决此问题时，可参见代码段 1 和 3。], [将计算结果与任务一中创建的机器人的 “fkine” 函数输出进行比较，以确认 DK 齐次变换计算。提示：解决此问题时，请查看代码段 2 和 3。本任务要求你研究机器人工具箱中的 “fkine” 函数。])

#subsubsec[17.3.3.3　任务三：进阶运动学]
#blist([修改代码段3，使用符号变量求取腿部末端执行器（EE）的#emph[x-]、#emph[y-]和#emph[z]位置。注意本步骤中齐次变换矩阵的结构。], [借助示意图手动推导位置方程，以验证你得到的方程。关于本步骤的指南，参见第3.4节。推导出的方程是否与之前计算得到的符号表达式一致？])

注：下面两项是供读者选做的拓展练习，本章未给出明确说明。不过，相关在线资源中提供了答案。

#blist([使用 Python 为我们的机械腿推导逆运动学算法。我们将本题作为开放式练习留给读者，读者可运用自身的运动学知识以及本书前文介绍的内容来解答。], [验证你的逆运动学算法。验证时，可遍历机械腿的工作空间，并比较正运动学解与逆运动学解的输出。])

#subsec[17.3.4　案例研究示例]
#subsubsec[17.3.4.1　用代码表示 DH 参数]
我们想简要回顾第10章中给出的 DH 参数数学表示。本章可能会采用一些略有不同的记号。第一个重要变化涉及$theta$的取值。此后，我们用#emph[q]表示$theta$的值，其中#emph[q]表示执行器的转角。我们表示齐次变换的方法也略有不同。齐次变换$A_(i - 1)^i$表示 DH 参数中的第#emph[i]个连杆—关节对。我们使用 spatial math Python 库来存储 DH 参数的各种变换和旋转。在代码中，这可能与前面给出的记号略有不同。假设采用标准 DH 约定，可以用表达式$A_(i - 1)^i = R_z (q_i) T_z (d_i) T_x (a_i) R_x (alpha_i)$表示$A_(i - 1)^i$的变换。此处，$R$和$T$表示由单次旋转或平移生成齐次变换矩阵的函数。下标表示该变换所沿的轴。对于我们的机械腿，请记住，在第#emph[i]个关节—连杆对中，变量$q_i$表示执行器的位置，而其他参数为常量。在 Python 代码中，$A_(i - 1)^i$的计算如代码段1所示。

#subsec[代码段 1. 用四个依次进行的变换表示单个关节—连杆对的示例]
#codeblock("python", "#import requirements – Note we are using python 3.6\n\nimport spatialmath as sm\n\n#A joint link pair of the DH parameters, assuming the variables\n#q_i, d_i, a_i and alpha_i already exist\nA_i = sm.SE3.Rz(q_i) * sm.SE3.Tz(d_i) * sm.SE3.Tx(a_i) * sm.SE3.Rx(alpha_i)")

此外，本章使用机器人工具箱（Robotics Toolbox），这是 Corke 和 Haviland 提出的一个 Python 库（Corke & Haviland，2021），可对诸如本文所提出的机械腿之类的串联连杆结构进行建模。下面给出机器人工具箱的一个示例，用于创建一个简单的两连杆机械臂。

#subsec[代码段 2. 使用机器人工具箱创建简单两连杆仿真机器人的示例。]
#codeblock("python", "#import requirements – Note we are using python 3.6\n\nimport roboticstoolbox as rtb\nimport math as rwm\nimport spatialmath as sm\nimport numpy as np\n\n#We declare link lengths for the a variables in this robot\na0 = 0.5\na1 = 0.5\n\n#We also include a base transform variable\nbase_transform = sm.SE3(np.identity(4))\n\n#base_transform = sm.SE3.Rx(rwm.pi/2)\n#base_transform = sm.SE3.Ry(rwm.pi/2) * sm.SE3.Tz(0.5)\n\n#Create the robot with the toolbox, note how theta is not present as the joint\n#position is not a constant\nlinkjoint_0 = rtb.RevoluteDH(d=0, alpha=0, a=a0, offset=0, qlim=None)\nlinkjoint_1 = rtb.RevoluteDH(d=0, alpha=0, a=a1, offset=0, qlim=None)\nexample_robot = rtb.DHRobot(\n    [linkjoint_0, linkjoint_1],\n    base=base_transform,\n    name='Simple_Example',\n)\nexample_robot.teach()")

请注意，代码段 2 中有若干附加参数，包括函数 DHRobot 中的 base 参数。此外，在每个由 RevoluteDH 定义的关节—连杆对中，都有 offset 和 qlim 两个参数。这些参数的作用如下：

#blist([偏移（#emph[offset] #emph[i] =）——为我们第 #emph[i] 个执行器的位置添加一个常量偏移。取代码段 2 并进行修改。将 #strong[linkjoint\_1] 的 #emph[offset] 参数（当前为 #emph[0]）改为 $pi \/ 2$（代码中为 rwm . pi/2）。观察这一更改如何影响生成的仿真。], [关节限位（#emph[qlim] i =）——设置我们第 #emph[ith] 个执行器的位置上下限。修改代码段 2 中 #strong[linkjoint\_0] 或 #strong[linkjoint\_1] 的 #emph[qlim] 变量。当前该变量为 #emph[None]。尝试将该变量改为 [-0.3, 0.3]。再次观察改变该变量如何影响生成的仿真。], [基座位置（#emph[base] =）——机械臂初始位置相对于世界坐标系的位姿。在本章后续内容中，开发系统时必须定义世界坐标系以及机器人相对所在的位置。在代码段 2 中，变量 #emph[base\_transform] 的若干替代定义位于被注释的代码行中。取消注释 #emph[base\_transform] 的不同变体，并观察其如何影响仿真。])

虽然这些参数不属于 DH 约定传统数学定义的一部分，但它们有助于将机器人定义到期望的零位构型，或在单一世界中实现多个串联连杆系统。

#subsubsec[17.3.4.2　推导正运动学]
机器人建模的下一步是定义正运动学，即估计 EE 相对于机器人基座的位置和旋转。我们在图 17.2 中突出展示了该问题。我们希望根据执行器位置，确定红色坐标系（EE，此前称为末端/足端）相对于蓝色坐标系（基座）的位置和姿态。我们将该问题分解为旋转和位置两个分量。首先讨论姿态问题。总体而言，我们希望利用 DH 参数和执行器位置来估计旋转矩阵。可以使用 Python 和 spatial math 库完成这一工作。因此，我们给出代码段 3，它从机器人腿的基座求出末端执行器的旋转矩阵。

#subsec[代码段 3。用于计算我们机器人腿旋转矩阵的 Python 代码。]
#codeblock("python", "\n#import requirements\n\nimport spatialmath as sm\n\nimport spatialmath.base as base\n\nimport numpy as np\n\n#Creates a set of symbolic variables\na_1, a_2, a_3, a_4 = base.sym.symbol('a_1, a_2, a_3, a_4')\nd_1, d_2, d_3, d_4 = base.sym.symbol('d_1, d_2, d_3, d_4')\nalpha_1, alpha_2, alpha_3, alpha_4 = base.sym.symbol('alpha_1, alpha_2, alpha_3, alpha_4')\nq_1, q_2, q_3, q_4 = base.sym.symbol('q_1, q_2, q_3, q_4')\n\n#Base transform, equivalent to an identity matrix since no base transform exists on this leg\nbase_transform=sm.SE3(np.identity(4))\n\n#A joint link pair of the DH parameters, remembering our leg contains no base transform\nleg_linkjoint_1 = sm.SE3.Rz(q_1) * sm.SE3.Tz(d_1) * sm.SE3.Tx(a_1) * sm.SE3.Rx(alpha_1)\nleg_linkjoint_2 = sm.SE3.Rz(q_2) * sm.SE3.Tz(d_2) * sm.SE3.Tx(a_2) * sm.SE3.Rx(alpha_2)\nleg_linkjoint_3 = sm.SE3.Rz(q_3) * sm.SE3.Tz(d_3) * sm.SE3.Tx(a_3) * sm.SE3.Rx(alpha_3)\nleg_linkjoint_4 = sm.SE3.Rz(q_4) * sm.SE3.Tz(d_4) * sm.SE3.Tx(a_4) * sm.SE3.Rx(alpha_4)\n\n#A joint link pair of the DH parameters\nDK_transform = base_transform * leg_linkjoint_1 * leg_linkjoint_2 * leg_linkjoint_3 * leg_linkjoint_4\n#Extract and print the rotation matrix component\nRotationMatrix = DK_transform.R\nprint(RotationMatrix)")

代码段 3 提供了一种利用 spatial math 库推导旋转矩阵的宝贵工具。但我们还需要知道从基座坐标系到 EE 坐标系的 #emph[x]、#emph[y] 和 #emph[z] 位移。可以用与代码段 3 类似的技术获取这些变量。不过，让我们手动推导这些方程。手动提取这些方程有若干原因，但主要动机是验证。尽管符号计算和机器人工具箱很有帮助，但将它们与我们自己手动推导的方程结合使用，可以强化我们对系统的理解。

因此，我们从图 3 和图 4 所示机器人系统的两幅图像开始。这两幅图像用于计算正运动学变换。图 17.3 显示了垂直于 Z 轴的俯视图，可观察 X 轴和 Y 轴以及机械臂 EE 在这些轴中的位置。或者，图 17.4 展示了机器人腿的侧视图，突出显示了最后三个执行器的位置。该图还突出显示了 EE 的 Z 位置。在两幅图像中，EE 位置都是腿末端的红色节点。这些图像还包含变量 mx，用于标示腿的伸展长度。请注意，两幅图的坐标轴均来自图 17.2 的基座/世界坐标系。

#fig("figures/472420_1_En_17_Fig3_HTML.png", "17.3", [从俯视图观察机器人腿，可突出显示我们末端执行器（EE）的 #emph[x-] 和 #emph[y] 位置], w: 82%)

#fig("figures/472420_1_En_17_Fig4_HTML.png", "17.4", [通过从侧视图观察我们的机械臂，我们显示最后三个执行器的位置，以及 mx 的长度和 #emph[z] 位移], w: 82%)

我们首先从图 17.4 估计 mx 和 z 的值。理解这些值的一种方法是：mx = a #emph[1] + w #emph[2] + w #emph[3] + w #emph[4]，z = h #emph[2] + h#emph[3] + h#emph[4]。下面的方程可以用标准三角函数明确表示这些变量。

#eqn(none, $m x = a_1 + a_2 cos (q_2) + a_3 cos (q_2 + q_3) + a_4 cos (q_2 + q_3 + q_4)$)
#eqn(none, $z = a_2 s i n (q_2) + a_3 s i n (q_2 + q_3) + a_4 s i n (q_2 + q_3 + q_4)$)
建立这些变量后，我们现在可以使用 mx 的长度来估计图 17.3 中的 x 和 y 位置。

#eqn(none, $x = m x cos (q_1)$)
#eqn(none, $y = m x sin (q_1)$)
#sec[17.4　项目三：用 Python 建立速度运动学模型]
#subsec[17.4.1　项目目标]
#blist([利用编程技术，推导串联连杆腿的几何雅可比矩阵，以关联执行器与 EE 坐标系的速度。], [利用编程技术处理几何雅可比矩阵，并求取行列式、逆和转置等性质。], [学习如何通过关联关节速度与 EE 速度参数来理解雅可比矩阵的作用。])

#subsec[17.4.2　项目描述]
如第 10 章所述，对腿的 EE 坐标系与执行器之间的速度关系进行建模，对于构建机器人系统至关重要。为简要回顾串联机器人的雅可比矩阵，它通常是一个 6 × N 大小的矩阵，其中 N 等于系统内执行器的数量。我们将雅可比矩阵拆分为位置和姿态分量来计算该矩阵。首先，讨论位置分量，以下称为 J #emph[P]#h(0em)\(q)。接下来，我们取正运动学，并按下面结构中每个执行器变量对每个方程求偏导。可以看出，该方程就是一个偏导数矩阵。

#eqn(none, $J_p (q) = mat(delim: "[", frac(partial x, partial q_1), frac(partial x, partial q_2), frac(partial x, partial q_3), frac(partial x, partial q_4); frac(partial y, partial q_1), frac(partial y, partial q_2), frac(partial y, partial q_3), frac(partial y, partial q_4); frac(partial z, partial q_1), frac(partial z, partial q_2), frac(partial z, partial q_3), frac(partial z, partial q_4); #none)$)
一旦知道了 J #emph[P]#h(0em)\(q) 的整个矩阵，就可以将其用于下面的方程，其中用雅可比矩阵乘以 $dot(q)$ 向量（执行器的速度），即可得到 EE 在 x、y 和 z 方向上的速度。

#eqn(none, $mat(delim: "[", dot(x); dot(y); dot(z); #none) = J_P (q) mat(delim: "[", dot(q)_1; dot(q)_2; dot(q)_3; dot(q)_4; #none)$)
姿态雅可比矩阵 J #emph[R]#h(0em)\(q) 需要与前面给出的平移分量略有不同的计算。一个经验法则是，$J_R (q)$ 和 $J_P (q)$ 应具有相同的大小。由于我们得到的是旋转矩阵，而没有可求导的显式方程，因此需要计算旋转矩阵的偏导数。建立姿态雅可比矩阵时，可遵循的总体规则是：第 i 列 $J_(R i)$ 等于前一个关节-连杆对的旋转矩阵乘以向量 [0, 0, 1]。如果将 R #emph[i]− 1 视为 $R_z (q_i)$ 之前的旋转矩阵，则下面的表达式表示第 i 列 $J_(R i)$。请注意，该方法专门适用于六足腿的约束条件，因为它使用标准 DH 约定，且仅包含旋转执行器。

#eqn(none, $J_(R i) = R_(i - 1) mat(delim: "[", 0; 0; 1; #none)$)
当我们组合该矩阵时，将姿态雅可比矩阵表示成下面的形式（其中 R 0 是基座变换的旋转矩阵）；

#eqn(none, $J_R (q) = mat(delim: "[", R_0 mat(delim: "[", 0; 0; 1; #none), R_1 mat(delim: "[", 0; 0; 1; #none), R_2 mat(delim: "[", 0; 0; 1; #none), R_3 mat(delim: "[", 0; 0; 1; #none); #none)$)
计算完成后，J #emph[R]#h(0em)\(q) 可以执行下面所示的矩阵乘法运算，其中 ω #emph[x]、ω #emph[y] 和 ω #emph[z] 是绕三个轴的角速度分量。

#eqn(none, $mat(delim: "[", omega_x; omega_y; omega_z; #none) = J_R (q) mat(delim: "[", dot(q)_0; dot(q)_1; dot(q)_2; dot(q)_3; #none)$)
在完成 J #emph[P]#h(0em)\(q) 和 J #emph[R]#h(0em)\(q) 的计算后，我们就可以构建所谓的几何雅可比矩阵 J(q)。几何雅可比矩阵的计算就是将 J #emph[P]#h(0em)\(q) 和 J #emph[R]#h(0em)\(q) 垂直拼接。它可以如下面的表达式所示计算 EE 自由度的速度。

#eqn(none, $mat(delim: "[", dot(x); dot(y); dot(z); omega_x; omega_y; omega_z; #none) = mat(delim: "[", J_P (q); J_R (q); #none) mat(delim: "[", dot(q)_0; dot(q)_1; dot(q)_2; dot(q)_3; #none) = J (q) dot(q)$)
#subsec[17.4.3　项目任务]
#subsubsec[17.4.3.1　任务一：计算并使用几何雅可比分量]
#blist([利用 DH 参数和正运动学方程，计算矩阵 $J_P (q)$。可参阅第 4.4 节中的代码段 4 以获取帮助。], [假设关节速度向量为 $dot(q) = [0.1 \, 0.5 \, 0.2 \, - 0.3]$，末端执行器（EE）在 #emph[x-]、#emph[y-] 和 #emph[z] 方向上的速度是多少？], [利用 DH 参数，计算矩阵 $J_R (q)$。可参阅第 4.4 节中的代码段 5 以获取帮助。], [假设关节速度向量为 $dot(q) = [0.1 \, 0.5 \, 0.2 \, - 0.3]$，对于 #emph[ω] #emph[x]、#emph[ω] #emph[y] 和 #emph[ω] #emph[z] 的值，末端执行器（EE）的角速度是多少？])

#subsubsec[17.4.3.2　任务二：补全并操作几何雅可比矩阵]
注：第 4.4 节中给出的案例研究仅涉及雅可比计算。请查阅在线资源，以获取关于下列步骤的更深入指南。

#blist([组合出完整的几何雅可比矩阵 $J (q)$。], [通过消去行，使 $J (q)$ 成为方阵。概述该操作如何影响你的雅可比矩阵，以及我们为何需要执行这一步。], [确定如今已为方阵的雅可比矩阵的以下性质：使用 Python 代码计算行列式。正如第 10 章前面提到的，行列式可用于发现奇异点。利用行列式，你能否找出任何可能的运动学奇异点？使用 Python 代码计算该方阵的逆矩阵。这个矩阵有什么作用？使用 Python 代码计算该方阵的转置矩阵。这个矩阵有什么作用？])

#subsec[17.4.4　案例研究示例]
我们再次使用 Python 和 sympy 库来求系统的雅可比矩阵。继续开展案例研究需要使用我们此前在项目二中计算的正运动学。Python 的 sympy 库通过内置微分功能计算 #emph[J] #emph[P]#h(0em)\(#emph[q])。在代码段 4 中，我们通过计算 #emph[J] #emph[P]#h(0em)\(#emph[q]) 的第一个元素——即 $frac(partial x, partial q_1)$ 项——给出了一个示例。

#subsec[代码段 4　计算位置雅可比 J#emph[P]#h(0em)\(q) 单个元素的示例]
#codeblock("python", "\n#import requirements – Note we are using python 3.6\n\nfrom sympy import *\n\nimport spatialmath.base as base\n\n#Create symbolic variables to use\na1, a2, a3, a4, q1, q2, q3, q4 = base.sym.symbol('a0,a1,a2,a3,q0,q1,q2,q3')\n\n#Rememeber our DK expression for x? If not check the forward kinematics derivation of the robot leg\nx = (a1 + a2 * cos(q2) + a3 * cos(q2 + q3) + a4 * cos(q2 + q3 + q4)) * cos(q1)\ndx_dq1 = diff(x, q1)\nprint(dx_dq1)")

代码段 5 展示了如何计算 #emph[J] #emph[R] #emph[(q)] 的前两列。请回想此前对 #emph[J] #emph[R] #emph[(q)] 的描述：每一列如何对应执行器运动前的一个旋转矩阵。

#subsec[代码段 5　计算姿态雅可比 J#emph[R]#h(0em)\(q) 前两列的 Python 代码]
#codeblock("python", "\n#import requirements – Note we are using python 3.6\n\nfrom sympy import *\n\nimport spatialmath.base as base\n\nimport spatialmath as sm\n\nimport numpy as np\na1, a2, a3, a4, q1, q2, q3, q4, Pi = base.sym.symbol('a0,a1,a2,a3,q0,q1,q2,q3,Pi')\n\n#The base transformation of the DH parameters, see how this is transformation before Rz(q_0)\nbaseTransformation = sm.SE3(np.identity(4))\n\n#The first joint link pair, see how this is transformation before Rz(q_1) of the DH parameters)\nlinkjoint_1 = sm.SE3.Rz(q1) * sm.SE3.Tz(0) * sm.SE3.Tx(a1) * sm.SE3.Rx(Pi / 2)\n\n#The second row of our DH parameters i.e. A1\nlinkjoint_2 = linkjoint_1 * sm.SE3.Rz(q2) * sm.SE3.Tz(0) * sm.SE3.Tx(a2) * sm.SE3.Rx(0)\n\n#Calculate the first column of the orientation jacobian\nC1Jac = Matrix(baseTransformation.R) * Matrix([0, 0, 1])\n\n#Calculate the second column of the orientation jacobian. See how we combine the first link-joint pair followed by the second\nC2Jac = Matrix(baseTransformation.R) * Matrix(linkjoint_1.R) * Matrix([0, 0, 1])")

#sec[17.5　项目四：构建通信协议]
#subsec[17.5.1　项目目标]
#blist([了解字节及不同类型的整型变量。], [通过实现 C++ 代码，学习基本的串行（TTL）通信。], [实现一个与 Arduino 微控制器通信的 ROS 功能包。])

#subsec[17.5.2　项目描述]
本期末项目讨论机器人与其宿主 PC 之间的通信协议。本节介绍原案例研究贡献者如何使用 ROS 控制机器人腿。所介绍的技术将对许多其他机器人项目有所帮助。开发机器人时，我们很少在命令系统移动到某一位置时直接向执行器发送弧度指令或十进制数值。相反，许多执行器只接受计数或步进值输入，通常是无符号 8 位或 16 位整数。最初使用的 MX28r 执行器接收 0 到 4095 的编码器值，以指示执行器的期望位置以及其他反馈或指令值。我们实现解决方案的方法是设计一种利用 TTL（即串行通信）的自定义消息协议。我们向串口写入自定义的 8 位整数数组。如果你不熟悉“无符号”或“8 位整数”这些术语，下面简要说明它们的含义。这些术语与二进制数制有关。二进制数是由 1 和 0 构成的序列，可用来表示整数。8 位数是含有八个 1 或 0 的二进制数。16 位数则有 16 个二进制位，依此类推。那么，由 1 和 0 构成的序列如何表示其他数呢？首先，我们把每个值视为 2#emph[i]，其中 i 的取值由其在序列中从右向左读取的位置决定。然后，将序列中为 1 的位置所对应的所有值相加。例如，我们会把二进制数 1011 视为 23 + 21 + 20 之和。注意，我们省略了 22，因为序列中的第三个数是 0（记住我们是从右向左读取）。因此，在二进制中，数 1011 等价于 11。这个例子也就是我们所说的无符号表示。无符号整数只是表示不考虑负值，并把序列中出现的所有值相加。因此，可以推断，无符号 8 位整数（也称为字节）的最大值为 255，即 11,111,111。所以，这对机器人系统并不是特别有用，尤其是我们的系统，其目标值和反馈值范围为 0–4095。因此，对于 8 位整数数组中的每个值，我们都被限制在 255 以内，且无法使用负数。我们先来解决负数问题。我们可以使用带符号整数，它利用一种数学运算来用二进制序列表示负数。有兴趣的读者可参阅“二进制补码”方法，以深入了解该运算。使用“二进制补码”后，带符号的 8 位二进制序列现在可以表示 −128 到 127 之间的值。我们可以将这一技术应用于任何二进制序列，包括 16 位和 32 位数。然而，串行通信的一个限制是我们传输的是字节（无符号 8 位整数）。因此，我们仍然面临一个问题：如何仅使用无符号 8 位值与微控制器通信。尤其是考虑到我们既要发送无符号整数，又要发送更大的值。因此，我们使用位移。例如，假设我们有一个值为 1058 的 #emph[带符号 16 位] 整数。在二进制中，使用“二进制补码”表示时，该值将是 00,000,100 00,100,010。这样的值在 8 位无符号整数数组中发送会很不方便。基本上，我们会编写一个函数，将 16 位整数一分为二，并表示为两个无符号 8 位数。下图展示了这一过程。可以看到，我们输入一个带符号的 16 位整数，返回两个 8 位无符号值。如有需要，我们随后可以重新组合这两个数。

现在来看代码中的位移操作。注意这里我们使用 C++ 而非 Python。代码段 6 演示了图 17.5 所示的操作，其中我们将单个有符号 16 位数拆分为两个无符号 8 位数，并且还执行了将这两个无符号 8 位整数重新合并的步骤。

#fig("figures/472420_1_En_17_Fig5_HTML.png", "17.5", [将有符号 16 位整数拆分为两个无符号 8 位整数], w: 82%)

#subsec[代码段 6. 一个简单的 C++ 示例，展示编码场景下的位移操作]
#codeblock("cpp", "#include <iostream>\n#include <string>\nusing namespace std;\n\n//Our functions for bit shifting and altering data\n#define UPPER_BYTE(b) (b >> 8)\n#define LOWER_BYTE(b) (b & 0xff)\n#define INT_JOIN_BYTE(u, l) (u << 8) | l\nint main()\n{\n     int16_t exampleNumber = 1058;\n\n     //Manipulates our 16-bit integer in a variety of methods\n     uint8_t upper = UPPER_BYTE(exampleNumber);//will be 4\n     uint8_t lower = LOWER_BYTE(exampleNumber);//will be 34\n     int16_t rejoined = INT_JOIN_BYTE(upper, lower);//will be 1058\n\n     //print the newly calculated variables\n     cout << \"input = \" << exampleNumber << endl;\n     cout << \"lower = \" << int(lower) << endl;\n     cout << \"upper = \" << int(upper) << endl;\n     cout << \"rejoined = \" << rejoined << endl;\n     return 0;\n}")

#subsec[17.5.3　项目任务]
#subsubsec[17.5.3.1　任务一：基本位移操作]
#blist([我们在代码段 6 中执行了一些基本的位移操作。通过查阅 C++ 和位运算相关资料，讨论函数 UPPER\_BYTE、LOWER\_BYTE 和 INT\_JOIN\_BYTE 对这些函数的输入做了什么操作。], [取一个用有符号 16 位整数表示的随机数，计算上述三个函数的输出（提示：可参考图 17.5 所示的过程以获取启发）。])

#subsubsec[17.5.3.2　任务二：一个串行通信的 ROS 示例]
#blist([就串行通信而言，在线资源提供了一个与 Arduino Uno 微控制器配合使用的 ROS1 软件包 [Arduino, 2021]。检查这两个代码仓库，并按照该 ROS 软件包 README.md 文件中的说明实现该 ROS 软件包。], [绘制一张示意图，说明数据如何流经该软件包的串行通信与 ROS 网络。附上截图，展示你如何输入数据以及如何在 ROS 网络内查看所发布的任何信息。], [该 ROS 与 Arduino 示例仅限于在串行通信模块中发送 16 位数值。修改 ROS 软件包和 Arduino 代码，改为接收有符号 32 位整数。], [描述你的方法以及必须修改哪些变量。附上截图，证明你能够成功将这些更大的整数发送给 Arduino 和 ROS 网络。])

#sec[17.6　几点总结]
本章讨论了第 12 章六足机器人案例研究相关的硬件与软件的实际实现。通过介绍基本概念和应用技术，我们希望读者能够掌握这些技能并应用于自己的机器人系统。请注意，用于开发机器人的软件包和库种类繁多。然而，理解核心概念将最大限度地提升你使用这些多种工具的能力与成效。

#oanote[#strong[开放获取] 本章依据知识共享署名—非商业性使用—禁止演绎 4.0 国际许可协议（#link("http://creativecommons.org/licenses/by-nc-nd/4.0/")[http:\/\/creativecommons.org/licenses/by-nc-nd/4.0/]）的条款授权，允许以任何媒介或格式进行任何非商业性使用、共享、分发和复制，前提是你适当地署名原作者和来源、提供知识共享许可协议的链接，并说明你是否修改了许可材料。根据该许可协议，你无权分享源自本章或其部分的改编材料。本章中的图像或其他第三方材料均包含在本章的知识共享许可协议范围内，除非在材料致谢行中另有说明。如果材料未包含在本章的知识共享许可协议范围内，且你的预期使用未获法定条例允许或超出了允许的使用范围，则需直接向版权持有人获得许可。]
#sec[参考文献]
#reflist([Arduino UNO & Genuino UNO. (2021). Retrieved December 19, 2021, from #link("https://www.arduino.cc/en/pmwiki.php?n=Main/arduinoBoardUno")[https:\/\/www.arduino.cc/en/pmwiki.php?n=Main/arduinoBoardUno]], [Corke, P., & Haviland, J. (2021). Not your grandmother’s toolbox—the Robotics Toolbox reinvented for Python. In #emph[IEEE International Conference on Robotics and Automation].], [Robotis e-Manual—MX-28AR, MX-28AT. (2021). Retrieved December 19, 2021, from #link("https://emanual.robotis.com/docs/en/dxl/mx/mx-28/")[https:\/\/emanual.robotis.com/docs/en/dxl/mx/mx-28/]])
#biohead()
#authorname[David Hinwood]
是澳大利亚堪培拉大学研究机器人操作手的博士研究生。他最初完成软件工程学士学位，随后在 Damith Herath 博士指导下进入机器人学领域。他的研究兴趣包括人机交互（HRI）领域以及类人机器人系统的设计。此前，他曾协助开展具身交互方面的人机交互研究，参与 Articulated Head 展项的工作。他还曾研究如何让人与公众进行井字棋对弈并绘制图像的交互活动，这些成果获得了国际社交机器人会议颁发的多个奖项。他当前的研究重点在于开发和学习灵巧技能，以实现对织物的稳健自主操作。

#authorname[Damith Herath]
是堪培拉大学机器人学与艺术副教授。他是一位屡获殊荣的创业者和机器人学家，拥有二十余年领导多学科研究团队开展复杂机器人集成、工业及研究项目的丰富经验。他于 2011 年创办了澳大利亚首家协作机器人初创企业，并于 2014 年被评为澳大利亚最具创新力的年轻科技公司之一。他领导的团队在 2015 年和 2016 年连续入围备受瞩目的亚马逊机器人挑战赛（面向机器人研究精英的产业竞赛）决赛，并在 2016 年获得该竞赛某一类别的前十名。此外，他还主持了多个关于机器人与艺术的国际研讨会，并担任《Robots and Art: Exploring an Unlikely Symbiosis》一书的主编——这是首部将顶尖机器人学家与艺术家同时汇聚于机器人艺术领域的重要著作。

