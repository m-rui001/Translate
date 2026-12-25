#import "../template.typ": *

#heading(level: 1, outlined: true, bookmarked: true)[第 1 章　数值模拟]

以下章节中提出的一些数值模拟练习需要通过相关光学元件进行逐步射线追踪，原因多种多样，具体取决于问题：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [一些光学元件具有复杂的磁场或静电场，],
    [•], [有些由磁场和/或静电场图表示，],
    [•], [场可能与时间相关并且在遍历时发生变化，],
    [•], [一些过程需要场建模的准确性：例如自旋输运，或根据相对论粒子的坐标计算同步加速器辐射坡印廷矢量，],
    [•], [一些蒙特卡罗过程可能需要小的积分步骤才能保证准确性，例如飞行衰变、辐射的随机发射。],
  )
]

无论如何，练习所关注的运动方程的数值积分需要通过 3D 空间中定义的磁场和/或静电场（可能包括时间变化）进行逐步射线追踪，以确保模拟物理过程的忠实再现。

ZGOUBI \[1\]，但是其他众所周知的代码使用数值积分器在基于分析或场图的场模型中逐步推动粒子，并且可以用于各种练习，例如 RAYTRACE \[2\]、GEANT \[3\]，仅举两例。此外，一些练习涉及简单的光学组件，可以轻松地编写龙格-库塔积分。

各种练习都适合使用矩阵或其他映射传输技术来解决，但是这些技术依赖于场模型和运动方程解的近似，导致总是对其中之一或两者的有效性提出质疑。使用这些技术的选择留给读者，但这不是我们在这里的兴趣，并且没有提供这样的练习解答：在练习中，传输系数$T_(i j) thin T_(i j k) thin . . .$和传输矩阵$[ T_(i j) ] thin [ T_(i j k) ] thin . . .$将作为从粒子坐标导出的逐步射线追踪的子产品来解决，并且主要用于与有关近轴束流光学元件的理论期望进行比较放大倍率、光学像差、贝塔函数、波数。

#heading(level: 2, outlined: true, bookmarked: true)[1.1　ZGOUBI 半个世纪的带电粒子射线追踪]

截至本文发布时，即 2024 年，射线追踪代码 ZGOUBI 庆祝成立 52 周年，半个多世纪以来，它一直在加速器实验室中推动粒子。

ZGOUBI 的初始版本是由 CEA-Saclay 的 D. Garetta 和 J. C. Faivre 在 1970 年代初开发的，目的是设计和操作 3 GeV 极化离子同步加速器 SATURNE 2 上的磁谱仪 \[4, 5\]，使用磁场图，在设计方法 \[1, AIMANT 关键字\] 中在 ZGOUBI 中进行模拟并最终进行测量。该代码用于根据测量的磁场图评估同一时期正在建造的 SATURNE 2 环磁体的光学特性。

这些系列的作者在 20 世纪 80 年代初从当时正在完成 GANIL SPEG 谱仪设计的 Saby Valéro 和 André Tkatchenko \[7\] 那里继承了 SATURNE 的 ZGOUBI，用于谱仪设计和自旋动力学研究。在接下来的几年中，ZGOUBI 的多样化利用促进了加速器组件分析模型的发展，如今拥有超过 60 个光学元件和大约 50 个监控和命令关键字的库 \[1，参见关键字词汇表\]。

#fig("1.1", [ZGOUBI 在 SourceForge 中的下载量 \[8\]，2007 年至 2022 年期间下载量超过 4,500 次，来自美国、中国、法国、德国、印度等 67 个国家，到秘鲁、孟加拉国、越南], "figures/fig_1_0.svg", width: 86%)

2007 年 9 月，它在 SourceForge 上发布，https:\//SourceForge.net/projects/ZGOUBI/，自此以来，它已经从许多国家/地区获得了大量下载（图 1.1）。 SourceForge 软件包包括 ZGOUBI，以及辅助数据处理/图形伴侣 zpop（但有时会被放弃，转而使用 gnuplot 和 awk 工具）。 SourceForge 分支 https:\//SourceForge.net/p/ZGOUBI/code/HEAD/tree/branches/exemples/ 提供了大约 300 个模拟，涵盖了半个世纪的 ZGOUBI 使用情况：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [各种束流线和谱仪，],
    [•], [所有可能的环形加速器方法，],
    [•], [直线加速器，再循环 (RLA) 和能量回收直线加速器 (ERL)，],
    [•], [同步加速器辐射对束流和偏振的影响，],
    [•], [束流成像，],
    [•], [收集和加速短寿命束流，],
    [•], [等],
  )
]

这些例子大多数取自现实生活中的研发和教学活动，因此一直是实验室技术说明和其他出版物的主题。在进行模拟时参考后者可能会有所帮助，许多可以在 SourceForge 分支 https:\//SourceForge.net/p/ZGOUBI/code/HEAD/tree/branches/publications/ 中找到。

第一个用户指南可以追溯到 1988 年，在 CEA-Saclay \[9\]。考虑到进一步的发展，并且为了方便访问该程序，TRIUMF 于 1990 年编写了该手册的英文版本 \[10\]。该代码迄今为止一直用于在束流线和谱仪中推动粒子，并在 20 世纪 80 年代初被引入循环加速器领域，用于 SATURNE 的部分西伯利亚蛇设计研究 \[11\]。 20世纪90年代中期，同步辐射电磁脉冲和频谱的计算被引入，以研究并解决LEP微型摆动束流轮廓监测器的同步辐射干扰问题。与此同时，添加了一些新的光学元件，包括各种电磁和静电弯曲和透镜。近年来，ZGOUBI在高能加速器和存储环的设计和机器操作研究方面取得了广泛的发展，包括2000年代初期的中微子工厂FFAG环、布鲁克海文国家实验室25 GeV AGS的偏振束、3 GeV助推器、RHIC重离子对撞机以及BNL电子离子对撞机（EIC）复合体的电子环。所有这些都反映在本书提出的模拟练习中。

#heading(level: 2, outlined: true, bookmarked: true)[1.2　使用 ZGOUBI 进行射线追踪——求解练习]

ZGOUBI 是一个独立的系列 Fortran 文件，编译不需要任何特定的库。运行ZGOUBI不需要任何接口（多年来已经开发了各种接口，并且可用，请参见第 1.3 节）。

ZGOUBI 中的束流光学问题包含在 ASCII 输入数据文件中，其默认名称为 ZGOUBI.dat。该 ASCII 文件实际上可以根据需要分割为任意多个辅助文件，例如根据光学序列的模块化结构。

执行 ZGOUBI.dat 非常简单： \[pathTo\]/ZGOUBI-code/ZGOUBI/ZGOUBI 即输入可执行文件的地址。执行过程始终会生成一个输出 ASCII 列表 ZGOUBI.res。 ZGOUBI在执行过程中可能会根据用户的要求产生各种附加的输出文件。

必须记住，ZGOUBI 唯一知道做的就是推动粒子：从初始位置和速度开始，通过洛伦兹力运动微分方程的逐步积分，计算沿光学序列的粒子坐标。输入数据文件描述该光学序列；它还包括旨在提供辅助结果的各种命令，后者无论如何都源自粒子坐标。正如前面提到的，当粒子被推动时，实际上可能会发生一些事情：自旋运动、飞行中的衰变、同步加速器辐射、空间电荷扰动等。

ZGOUBI 中的光学序列是一系列关键字，其中大多数后面跟着一行或多行数值数据（例如，对于光学元件：长度、场值、积分步长、可能的边缘场参数等），如下所示：

#codefig("figures/fig_1_1.svg", width: 90%)

光学序列以标题行开始。进而：

OBJET：大多数情况下是第一个关键字，它定义了构成要传输的物体的粒子的坐标；这是强制性的，因为需要初始条件才能求解洛伦兹力方程。

光学元件和命令如下

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [DIPOLE：定义偶极磁铁；],
    [•], [EBMULT：E、B 组合多极；],
    [•], [ELCYLDEF：圆柱形静电偏转器； MULTIPOL：镜头；卡维特加速； TOSCA 处理场地图；维恩过滤器；等等],
  )
]

ZGOUBI 总共提供约 50 个磁性和/或静电光学元件 \[1、第 9 页、10 和 13、14\]。

命令（也是关键字）沿着光学序列添加到任何需要的位置，它们包括以下过程

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [FAISCEAU、FAISTORE：分别在 ZGOUBI.res 或辅助输出文件中记录局部粒子坐标；],
    [•], [IMAGE\[S\]：计算局部图像密度和尺寸等；],
    [•], [GOTO：将执行指针移动到序列中的某个任意位置（例如用于管理再循环直线加速器扩展器和组合器部分之间的波束传输）；],
    [•], [TWISS、MATRIX：计算光线的近轴量； SYSTEM：系统调用；],
    [•], [INCLUDE：包含辅助输入数据文件，递归命令。],
  )
]

关键字包含开关，例如请求

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [自旋跟踪：SPNTRK，其数值数据包括初始自旋，这是求解 Thomas-BMT 方程所需的初始条件的必要成分；],
    [•], [空间电荷扰动：SPACECHARGE；],
    [•], [飞行衰变：MCDESINT、同步辐射：SRLOSS 等],
  )
]

启动匹配程序采用FIT、FIT2关键字两种不同的匹配方式。

在练习中，光学元件和程序大部分时间都通过相应的关键字来引用，很少有额外的解释：有关其使用和功能的更多信息可以在练习解答不可或缺的配套资料《ZGOUBI 用户指南》中找到：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [A 部分描述了关键字的作用和作用，以及代码的物理内容，特别是光学元件。],
    [•], [B 部分详细介绍了大多数关键字后面的输入数据的格式（少数关键字不需要任何数据，例如 YMY、FAISCEAU、MARKER）。],
    [•], [可用关键字的完整列表可以在 A 部分和 B 部分开头的“关键字词汇表”部分中找到。],
    [•], [在“关键字词汇表”部分之后的“光学元件与关键字”部分中给出了使用 ZGOUBI 可以模拟哪些光学元件以及可以使用哪些关键字的快速概述。顺便请注意，大多数时候有多种方法来模拟一个特定的光学元件，或者出于历史原因，或者考虑到实际和/或现实生活中的微妙之处（例如，在梯度偶极子和偏移四极子之间；在加速射频系统的各种操作模式之间）。],
    [•], [ZGOUBI 用户指南末尾的索引是一个方便的关键词导航工具。],
  )
]

练习和解答中使用了简洁的记号KEYWORD\[ARGUMENT1, OPTION, ...\]：相信读者会很快熟悉这些快捷键，其主要目的是减轻文本负担。术语 KEYWORD\[ARGUMENT1, OPTION, ...\] 遵循用户指南 B 部分的术语。三个示例：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [OBJET\[KOBJ = 1\]代表关键字OBJET（生成粒子坐标），此处保留KOBJ = 1选项；],
    [•], [DIPOLE\[IL = 2, XPAS = 2.5\] 代表关键字 DIPOLE（磁偶极子）；将逐步粒子数据打印到ZGOUBI.plt（这就是“IL = 2”代表的意思！）；积分步长 XPAS = 2.5 cm；],
    [•], [OPTIONS\[CONSTY ON, WRITE OFF\]代表关键字OPTIONS（可以访问各种选项），这里保留两个选项，（i）CONSTY（通过光学元件逐步积分期间保持恒定的横向坐标），打开； (ii) 关闭 ZGOUBI.res 的大部分打印输出。],
    [•], [INCLUDE\[NBF = N,FNAME = fileName, LBL\_1A = from\_A,LBL\_1B = to\_B\] 在本地插入 N 次，从“fileName”文件复制的一段序列，由 LABEL1 类型标记“from\_A”和“to\_B”组成。],
  )
]

坐标命名法

在理论提示中，即后续章节中的第 1.3 节，粒子坐标均采用常规表示法，即

#eqblock($
underbrace(overbrace(x thin x', upright("radial")) thin overbrace(y thin y', upright("axial")), upright(t r a n s v e r s e c o o r d i n a t e s)) thin underbrace(delta s thin delta p / p, upright("longitudinal"))
$)

$delta p$ 和 $delta s$ 分别是与参考粒子相比的动量和路径长度偏移。这些坐标在 Serret-Frénet 坐标系或移动坐标系中定义，如图 1.2 所示。

#fig("1.2", [沿参考线移动框架$( M_0 wide s thin x thin y )$。 $M_0$，距某个原点的路径距离 s 处，是参考粒子位置], "figures/fig_1_2.svg", width: 86%)

#fig("1.3", [ZGOUBI 中的 Y、T、Z、P 坐标\[1, 第 1.1 节\]。参考曲线：笛卡尔坐标系中定义的光学元件中的直轴；圆柱框架中定义的圆弧。 OX：运动方向，与参考点相切； OY：与OX正常； OZ：与（X，Y）平面正交； $bold("W")$：速度$bold("v")$在（X，Y）平面上的投影； T：$bold("W")$与X轴的夹角； P: $bold("W")$ 和 $bold("v")$ 之间的角度], "figures/fig_1_3.svg", width: 86%)

练习中改为使用ZGOUBI坐标，即

#eqblock($
underbrace(overbrace(Y thin T, upright("radial")) thin overbrace(Z thin P, upright("axial")), upright(t r a n s v e r s e c o o r d i n a t e s)) thin underbrace(S thin D, upright("longitudinal"))
$)

横坐标如图1.3所示。 S 是路径长度，D 是粒子的相对刚度，相对于 ZGOUBI 输入数据文件中指定为初始对象定义的一部分的参考刚度。事实上，为了让 ZGOUBI 求解粒子和自旋运动的微分方程，总是需要定义一个初始对象，即要进行射线追踪的粒子的初始坐标集，可能还有它们的自旋。

#fig("1.4", [位置向量$bold("R")$ 和归一化速度向量（$bold("u") = bold("v") / v$）。 $Delta s$ 推动将粒子从位置 $M_0$ 移动到位置 $M_1$], "figures/fig_1_4.svg", width: 86%)

一个重要的附加参数是积分步骤。 图1.4显示了ZGOUBI坐标系中粒子的位置和速度向量，以及从位置$M_0$到位置$M_1$的$Delta s$推动。该推送是使用 $Delta s$ \[1, 第 1.2 节\] 中的泰勒展开来执行的。当应用于洛伦兹力方程或 Thomas-BMT 自旋方程时，积分步长是对积分器精度的可用控制之一。它还控制事件模拟的准确性，例如光子发射、飞行衰变等。

传统坐标符号和 ZGOUBI 坐标符号有时可以同时使用，例如在练习中引用或诉诸正文中的方程时。这大概是在没有歧义的情况下。

#fig("1.5", [光学元件中的笛卡尔和圆柱参考系], "figures/fig_1_5.svg", width: 86%)

光学元件参考系

ZGOUBI 中的光学元件定义笛卡尔参考系中的场：例如 MULTIPOL、BEND、EBMULT 就是这种情况；或在圆柱形参考系中：例如 DIPOLE、ELCYLDEF 的情况。类似地，对于场地图处理关键字：CARTEMES、TOSCA\[MOD$lt.eq$19\]、BREVOL 使用笛卡尔网格划分，而 POLARMES、TOSCA\[MOD$gt.eq$20\] 使用极坐标或圆柱网格划分。参见图1.5：让一个粒子位置M(X,Y,Z)投影到m(X,Y)处(虚线表示投影轨迹)。对于以笛卡尔坐标定义的光学元件（图示为矩形框），ZGOUBI.plt 中的 X 和 Y（分别为第 22 列和第 10 列 \[1，第 8.3 节\]）表示沿固定参考系轴获取的坐标。对于在圆柱坐标系 (Y, X, Z) 中定义的光学元件（表示为具有某个参考半径 RM 的角扇区 AT），Y 是半径，X 是极角，顺时针正数，Z 是垂直坐标（第 12 列 \[1, 第 8.3 节\]）。

#heading(level: 2, outlined: true, bookmarked: true)[1.3　图形与数据处理：zpop、gnuplot、awk、python]

在 ZGOUBI 中执行束流光学问题总是会生成一个列表，ZGOUBI.res。然而，当运行问题时，用户经常请求在 ZGOUBI.fai（由 FAISTORE\[FNAME = ZGOUBI.fai 或 else\] 生成）和/或 ZGOUBI.plt（由 IL = 2 标志生成，例如 DIPOLE\[IL = 2\] 中生成）中记录执行数据。

输出文件 ZGOUBI.fai 记录了 50 多个粒子数据（坐标、自旋等）\[1, 第 8.2 节\]，位于光学序列中关键字插入的位置。

输出文件 ZGOUBI.plt 记录了 50 多个粒子数据，逐步（坐标、场、步长等）\[1, 第 8.3 节\]，同时通过光学元件进行积分。

此外，多个关键字中可用的 PRINT 命令允许在光线跟踪期间进行特定的打印输出。例如，CAVITE\[PRINT\] 将导致粒子加速数据记录在 ZGOUBI.CAVITE.Out 中，然后可以从 gnuplot 脚本访问该数据，以生成图形、数据处理或提供调试帮助。在同一行中，可以从 HISTO\[PRINT\] 获得 ZGOUBI.HISTO.out，从 OPTICS\[PRINT\] 获得 ZGOUBI.OPTICS.out，从 PICKUPS\[PRINT\] 获得 ZGOUBI.PICKUP.out，从 SPNPRT\[PRINT\] 获得 ZGOUBI.SPNPRT.Out，等等 \[1, 第 8 节\]。

Zpop \[12\] 是 ZGOUBI 的旧配套后处理器，允许处理 ZGOUBI.fai 和 ZGOUBI.plt。它还允许对上述任何其他文件进行粗暴读取和绘图。 Zpop 是 SourceForge 软件包的一部分，可移植到任何 Linux 和 Mac 操作系统上。启动快速（在 xterm 窗口中），操作快速。经过多年的开发和使用，zpop 允许各种图形，以及各种后处理，从 ZGOUBI.plt 或 ZGOUBI.fai 记录中读取粒子坐标和其他数据。

Zpop 菜单 7 允许绘制进入逐步、逐个元素推动粒子过程的任何变量，与任何其他变量相对照。其中有60个量级：粒子坐标、$bold("E")$和$bold("B")$场分量、自旋分量、RF相位、步长、光学元件数量、匝数等，以及导数或组合\[1，PART D，第 1.3 节\]。根据经验，菜单 7 可以满足晶格研究和梁动力学模拟的大部分需求。

Zpop 菜单 8，允许对运行中从这些输出文件读取的数据进行进一步处理，例如绘制叠加轨迹的天气图、周期运动的傅立叶分析、Enge 边缘场系数的匹配等。

虽然本书不是zpop的使用指南，但模拟习题解答中找到的图经常使用后者。

当它们不是使用 zpop 生成时，解答中的数据分析和图形使用 gnuplot，这是一个非常简单但功能强大的工具，在添加 awk 命令时更是如此。根据经验，gnuplot 非常适合作为 ZGOUBI 输出数据文件的图形界面，awk 添加了强大的数据分析和处理工具，两者结合回答了任何需求。

还有更多关于Python的内容，请参见以下部分。

#heading(level: 2, outlined: true, bookmarked: true)[1.4　ZGOUBI 的接口？]

ZGOUBI无需接口软件即可运行，不需要。同样，所需要的只是 (i) 输入数据文件 ZGOUBI.dat，它以初始坐标的定义开始，然后是要进行射线追踪的光学序列的线性描述，以及一些散布的命令，以及 (ii) 以下命令：

#eqblock($
upright([ p a t h T o ] / z g o u b i)
$)

这是可执行文件的地址。执行结果记录在输出文件中，其中 ZGOUBI.res 是最小值。处理代码所需的任何内容都可以在 ZGOUBI 用户指南中找到，它是 SourceForge 包 \[1\] 的一部分。

蟒蛇 \[13\]

几年前初学者写的一个ZGOUBI用户快速启动\[14\]。这家初创公司推出了 pyZGOUBI，这是一个由 Sam Tygier 开发的基于 Python 的 ZGOUBI 界面，它有自己的网站 \[15\]，目前由 RAL 和 BNL 维护。是一个额外的 python 接口，由布鲁塞尔大学的一个小组开发，也可在互联网上使用 \[16\]。

严格来说不是Python，但无论如何，基于Radiasoft公司的Sirepo加速器模拟包也提供了ZGOUBI的接口\[17\]。

#block(width: 100%, above: 0.8em, below: 0.4em)[
  #set par(first-line-indent: 0pt, leading: 0.7em)
  #set text(size: 7.9pt, fill: luma(108))
  开放获取 本章根据知识共享署名 4.0 国际许可证 (http:\//creativecommons.org/licenses/by/4.0/) 的条款获得许可，该许可证允许以任何媒介或格式使用、共享、改编、分发和复制，只要您对原作者和来源给予适当的认可，提供知识共享许可证的链接并表明是否进行了更改。除非材料的出处另有说明，本章中的图像或其他第三方材料均包含在本章的知识共享许可中。如果材料未包含在本章的知识共享许可中，并且您的预期用途不受法律法规允许或超出了允许的用途，则您将需要直接获得版权所有者的许可。
]

#heading(level: 2, outlined: true, bookmarked: true)[参考文献]

#bibitem("1", [F. Méot, Zgoubi Users’ Guide. https:\//www.osti.gov/biblio/1062013-zgoubi-users-guide The latest version of the guide, on Sourceforge: https:\//sourceforge.net/p/zgoubi/code/HEAD/tree/trunk/guide/Zgoubi.pdf])

#bibitem("2", [S. Kowalski, H.A. Enge, RAYTRACE. Laboratory For Nuclear Science (MIT, Cambridge, MA, USA, 1986). http:\//aea.web.psi.ch/Urs\_Rohrer/MyFtp/RAYTRACE/raytrace1.pdf])

#bibitem("3", [S. Agostinelli et al., GEANT4—A simulation toolkit. NIM A 506(3), 250–303 (2003). https:\//geant4.web.cern.ch/])

#bibitem("4", [J. Thirion, P. Birien, LE SPECTROMETRE II. (Rapport Interne DPhN/ME, CEA Saclay, 1975)])

#bibitem("5", [H. Catz, LE SPECTROMETRE SPES II (Rapport Interne DPhN/ME, CEA Saclay, 1980)])

#bibitem("6", [P. Birien, S. Valéro, Projet de spectromt̀re magnétique à haute résolution pour ions lourds. Note CEA-N-2215 (CEA-Saclay, 1981)])

#bibitem("7", [A. Tkatchenko, F. Méot, Calculs optiques pour le spectromètre à kaons de GSI (Rapport Interne CEA/LNS/GT/88-07, Saclay, 1988)])

#bibitem("8", [Zgoubi downloads on sourceforge: https:\//sourceforge.net/projects/zgoubi/files/stats/map?dates=2007-09-01 to 2023-01-01&period=monthly])

#bibitem("9", [F. Méot, S. Valéro, Manuel d’utilisation de Zgoubi (Rapport IRF/LNS/88-13, CEA Saclay, 1988)])

#bibitem("10", [F. Méot, S. Valéro, in collaboration with J. Doornbos, P. Stewart, Zgoubi users’ guide, Int. Rep. CEA/DSM/LNS/GT/90-05, CEA Saclay (1990) & TRIUMF report TRI/CD/90-02 (1990)])

#bibitem("11", [F. Méot, A numerical method for combined spin tracking and raytracing of charged particles. NIM A313, 492, Proc. EPAC 1992, 747 (1992)])

#bibitem("12", [Zgoubi’s data treatment software zpop comes, and compiles independently, as part of the zgoubi package \[8\], when downloaded from sourceforge. It is available, including source files, at https:\//sourceforge.net/p/zgoubi/code/HEAD/tree/trunk/zpop/])

#bibitem("13", [https:\//www.python.org/])

#bibitem("14", [A. Pressman, K. Hock, Zgoubi. A Startup Guide for the Complete Beginner (2014). https:\//sourceforge.net/p/zgoubi/code/HEAD/tree/trunk/guide/aGuide4Beginner/arxiv.org\_abs\_1405.4921.pdf])

#bibitem("15", [S. Tygier, D. Kelliher, Developers: pyZgoubi. https:\//github.com/pyZgoubi/pyZgoubi])

#bibitem("16", [C. Hernalsteens, R. Tesse, M. Vanwelde, Zgoubidoo. https:\//ulb-metronu.github.io/zgoubidoo/])

#bibitem("17", [https:\//www.sirepo.com/en/apps/particle-accelerators/])
