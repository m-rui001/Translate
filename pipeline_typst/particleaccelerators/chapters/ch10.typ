#import "../template.typ": *

#heading(level: 1, outlined: true, bookmarked: true)[第 10 章　FFAG：标度型]

#abstract-box[
  #text(weight: "bold", fill: accent)[摘要]　本章介绍固定场交替梯度（FFAG）循环加速器。它首先简要提醒历史和技术背景，然后介绍模拟练习所需的理论材料。它依赖于前面的回旋加速器和同步加速器章节中介绍的带电粒子光学和加速概念。此外，它还解决了标度 FFAG、径向和螺旋扇形环中的束流动力学、同步加速器加速和各种其他加速技术的设计方面。

  扩展 FFAG 的设计方面，

  径向和螺旋扇形环中的束流动力学，

  同步加速器加速和各种其他加速技术。

  模拟引入了提供该领域分析模型的专用关键字：FFAG（径向扇形偶极子）和 FFAG-SPI（螺旋扇形）。他们还使用前几章中提到的光学元件：DIPOLE\[S\]、TOSCA、CAVITE、数据输入/输出关键字，例如 FAISCEAU、FAISTORE、SYSTEM 关键字等。束流动力学模拟包括通过多偶极 FFAG 单元的粒子轨迹、闭轨发现、多转射线追踪或使用 FIT、从射线导出辅助结果，例如使用 MATRIX 的传输矩阵、周期光学使用 TWISS 函数及其传输，找到动态孔径。

  通过多偶极 FFAG 单元的粒子轨迹，

  闭轨寻找，通过多圈射线追踪或使用 FIT，

  从射线导出辅助结果，例如使用 MATRIX 的传输矩阵、周期光学函数及其使用 TWISS 的传输，

  使用 MATRIX 传输矩阵，

  周期性光学函数及其使用 TWISS 的传输，

  寻找动态光圈。
]

#heading(level: 2, outlined: true, bookmarked: true)[10.1　引言]

固定场交替梯度 (FFAG) 概念是在 20 世纪 50 年代初提出的 \[1–6\]。静电加速器、回旋加速器、电子感应加速器、同步加速器是当时的景观的一部分，作为核物理研究、医疗和工业应用的仪器、X射线发生器等。更高的能量正在推动加速器技术的研发，而强聚焦、脉冲同步加速器级联和对撞机环即将取代。 FFAG 概念被探索为强聚焦的替代实施方式，由于其类似同步回旋加速器的固定磁场产生的非常快的循环能力，以及强聚焦零色品光学元件的大动量和几何可接受性，易于产生高强度束流。中西部大学研究协会在 1953 年至 1967 年期间建立并运行了三个电子模型（图 10.1）\[1\]。这些早期的 FFAG 研究为循环加速器磁体和射频系统中的束理论和束操纵做出了丰富的理论和计算贡献。

#fig("10.1", [MURA 的第三个 FFAG 电子模型，双向 50 MeV 电子环 \[5\]。 20 世纪 60 年代初期，该环以对撞机模式运行，具有两个反向旋转的束流], "figures/fig_10_0.jpg", width: 86%)

#fig("10.2", [PoP，第一个质子 FFAG，一个 500 keV 原理验证环，从 1999 年开始在 KEK 运行\[10\]。来自 50 kV $H^(+)$ 源（背景）的束流被引导穿过环形真空室到内半径注入轨道。在右侧的偶极子之间可以看到高梯度射频腔，其电源位于右侧], "figures/fig_10_1.jpg", width: 86%)

20 世纪 90 年代末，在高能物理研发项目和短寿命束流加速的背景下，人们对 FFAG 技术的兴趣重新燃起，潜在的副产品包括医疗和其他高功率质子和电子束加速器 \[7-9\]（图 10.2）。日本从 20 世纪 90 年代开始建造了几台质子和电子机器 \[7\]。这些进展包括 ADS 反应堆装置（2009 年在世界上首次进行了 ADS 基础研究实验）、内部目标实验等 \[11, 12\]。作为多束质子治疗环设计研究的一部分，原型 FFAG 螺旋扇形偶极子建于 2005 年 \[13\]（图 10.3）。

#fig("10.3", [专为质子治疗而设计的质子 FFAG 的螺旋扇形偶极子的全尺寸原型（左）和极点（右）\[13\]], "figures/fig_10_2.jpg", width: 86%)

在加速轨道在 FFAG 中螺旋上升，如回旋加速器和同步回旋加速器。 FFAG 光学元件是非等时的：径向场指数 k 是恒定的，以确保束流螺旋出时的恒定调谐（等时性需要$k prop gamma^2$、式（4.1）。FFAG 通常作为同步回旋加速器运行：RF 循环，电压频率在斜坡期间调制；使用当今的 RF 系统技术有可能实现数十 kHz 的重复率。功率和快速加速研发已经产生了替代加速和射频操纵技术，包括准等时光学和连续波加速\[14-18\]。

#heading(level: 2, outlined: true, bookmarked: true)[10.2　基本概念与公式]

考虑希尔方程

#eqn("10.1", $
cases(delim: "{", & frac(d^2 x, d theta^2) + R^2 / rho^2 ( 1 - n ) x = 0, & frac(d^2 y, d theta^2) + R^2 / rho^2 n y = 0)
$)

这些方程假设绕环的轨道扇形是边缘的，即准圆形闭合轨道\[19\]。在 FFAG 扇区中给定角度$theta$，恒定的径向和轴向聚焦相当于

#eqn("10.2", $
frac(d, d p) (( 1 - n ) R^2 / rho^2) #scale(x: 240%, y: 240%)[|]_theta = 0 quad upright("and") quad frac(d, d p) (n R^2 / rho^2) #scale(x: 240%, y: 240%)[|]_theta = 0
$)

式（10.2）的充分条件是

#eqn("10.3", $
frac(partial, partial p) (R / rho) #scale(x: 240%, y: 240%)[|]_theta = 0 #h(2em) upright("and") #h(2em) frac(partial n, partial p) #scale(x: 240%, y: 240%)[|]_theta = 0
$)

第一个条件产生恒定比例的粒子径向位置/局部曲率半径：几何标度性质，具有能量的不同动量标度的轨道，相似中心是环的中心。第二个条件产生与动量无关的局部聚焦指数：零色品特性。

几何相似性导致几何场索引恒定

#eqn("10.4", $
k = frac(R, B ( R )) thin frac(partial B ( R ), partial R) #scale(x: 180%, y: 180%)[|]_R approx - R / rho n = upright("italic")("constant")
$)

请注意，近似值 $k approx - R / rho n$ 来自圆形轨道的假设，忽略了轨道扇形\[19，式（8）\]。积分产生 FFAG 偶极子中场的 R 依赖性，

#eqn("10.5", $
B ( R ) = B_0 thin (R / R_0)^k thin quad k > 0
$)

来自$k = upright("italic")("constant")$（式（10.4），其结果是曲率半径$rho$反转了场指数n的符号。径向FFAG晶格结合了这种交替指数偶极子，图10.4和第 10.2.1 节。一种方法获得这种径向场分布是通过塑造偶极子间隙，根据

#eqn("10.6", $
g ( R ) approx g_0 (R_0 / R)^kappa thin thin thin thin thin thin thin upright("with") thin thin kappa approx k
$)

能量和半径越低（越大），间隙就越大（越低）（图 10.4）。另一种方法是沿着并联间隙偶极子的两极分布电流绕组\[1,20,21\]。更一般地，在由弯曲和无场部分组成的晶格中，沿中平面 ($y = 0$) 中的轨道的磁场满足

#eqn("10.7", $
B ( R thin theta ) = B_0 thin (R / R_0)^k thin cal(F) ( R thin theta )
$)

，其中$2 pi / N$周期性颤振因子$cal(F) ( R thin theta )$描述了沿轨道的场的方位角调制（与AVF回旋加速器的建模类似，参见第 4 章、式（4.4）、4.5和4.11）。

#fig("10.4", [聚焦和散焦 FFAG 部门], "figures/fig_10_3.jpg", width: 86%)

轨道

由标度场（式（10.5））得出，平均轨道半径和轨道长度分别满足动量依赖性，

#eqn("10.8", $
frac(R ( p ), R_0) = (frac(B rho, B rho_0))^(1 / ( k + 1 )) = (p / p_0)^(1 / ( k + 1 )) upright(" and ") quad cal(C) ( p ) = cal(C)_0 (p / p_0)^(frac(1, k + 1))
$)

$R$\- 和 $rho$\- 半径圆弧共用一条公共线（图 10.5），其中写道

#eqn("10.9", $
R sin ( A / 2 ) = rho sin ( pi / N )
$)

可以定义一个填充因子，

#eqn("10.10", $
p #h(-0.17em) f = upright(m a g n e t i c l e n g t h) / upright(o r b i t l e n g t h) = cal(L) / cal(C) = frac(N times A, 2 pi)
$)

#fig("10.5", [径向（直 EFB）或螺旋（虚线；螺旋角 $zeta$）FFAG 扇形偶极子的几何参数。 O 是环的中心，EFB 形成扇形角 A。$R$ 半径弧是一条恒定场线 (式（10.5）)。闭合轨道大约沿着 $rho$ 半径弧。两个弧共享相同的线], "figures/fig_10_4.jpg", width: 86%)

一般来说，必须对闭合轨道进行数值计算，寻找一段时间内动量相关的闭合解。它们在半径为$R ( p )$（式（10.8））的平均圆形路径附近具有小幅度扇形，因此数值搜索的初始半径值可以取为$R approx R ( p )$，而在正确选择原点的情况下，入射dR/ds为零。

从注入动量到提取动量的轨道偏移满足 (式（10.8）

#eqn("10.11", $
R_(x t r) - R_(i n j) = R_(x t r) (1 - (p_(i n j) / p_(x t r))^(frac(1, 1 + k)))
$)

聚焦

FFAG技术实现强聚焦有两种方式，

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [一种是交替的强横向梯度（大 |n|，式（10.4），这是通过交替正向和负向弯曲磁铁实现的 (第 10.2.1 节)，具有增加环周长和降低填充系数的不利影响 (式（10.10）；],
    [•], [第二种方法仅使用正弯，并依靠螺旋EFB和托马斯（AVF）聚焦：大螺旋角（强轴向聚焦，径向散焦）补偿大视场指数（强径向聚焦，轴向散焦）。对数螺旋边缘 \[3\] 具有确保恒定楔角的优点（参见第 10.2.2 节）。],
  )
]

边缘场可能对有效轴向聚焦有显着影响（参见第 14.4.1 节）： 式（14.20） 表示，在楔角恒定（螺旋标度偶极子）的情况下，边缘场范围的轴向聚焦校正$psi$ 是恒定的 iff $lambda prop R$，需要$lambda$（间隙高度的度量）随半径线性增加。在间隙成形方法（式（10.6））中，间隙反而随半径减小，从而导致轴向波数随能量增加：克服这种效应需要采取适当的对策，例如倒角和场夹的特定设计\[22\]。

波数

径向扇形晶格的波数可以通过平均方法导出，并通过\[19\]给出合理的精度，考虑到轨道扇形

#eqn("10.12", $
nu_R = [1 + k + (k + 3 / 2)^2 ⟨phi.alt^2⟩ + 9 / 8 N^2 ⟨phi.alt^2⟩^2]^(1 / 2)\
nu_y = [- k + ⟨phi.alt' ""^2⟩ + (k + 1 / 2)^2 ⟨phi.alt^2⟩]^(1 / 2)
$)

，其中 N 是周期数，$phi.alt ( theta )$ 是扇贝角（方位角 $s = R theta$ 处的局部角度，位于移动框架的径向轴和到环中心的半径之间 \[19，图 2\]），$phi.alt' = d phi.alt / d theta$，以及$< * >$表示闭合轨道上的平均值。

仅保留一阶项，并考虑螺旋聚焦，得出回旋加速器的近似值，即（第 4.2.1 节 和 4.2.2）

#eqn("10.13", $
nu_R approx sqrt(1 + k) thin nu_y approx sqrt(- k + F^2 ( 1 + 2 tan^2 zeta ))
$)

（在径向扇形的情况下，具有螺旋角$zeta = 0$）。后者低估了$nu_R$的价值，高估了$nu_y$的价值。然而，它们可能有助于评估颤振 F、几何场指数 k 或螺旋扇形情况下的螺旋角 $zeta$ 的微小变化的相对影响。

#heading(level: 3, outlined: true, bookmarked: true)[10.2.1　径向扇形]

图 10.6 \[23\] 显示了径向扇形标度 FFAG 设施：2000 年代初在 KEK 建造和运行的 150 MeV 环。该环由 12 个散焦-聚焦-散焦 (DFD) 偶极子三元组组成。由于间隙形状 式（10.6），D 和 F 扇区中磁场的径向相关性满足比例定律 式（10.5）。环的主要参数总结在表10.1中。

#fig("10.6", [左：KEK 150 MeV 12 单元标度 FFAG 环及其回旋加速器注入器 \[10\]。右图：其晶格单元磁体，DFD 偶极子三重态。间隙形状遵循式（10.6），从而确保标度场定律（式（10.5） \[23\]], "figures/fig_10_5.jpg", width: 86%)

#tabcap("10.1")[KEK 150 MeV 径向扇区 FFAG 参数 \[23\]]
#block(width: 100%, above: 0.3em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
  #set text(size: 8.2pt)
  #table(
    columns: (16fr, 3fr, 13fr,),
    align: left + top,
    inset: 3pt,
    stroke: none,
    table.hline(stroke: 0.7pt),
    [注入—提取能量（质子）], [MeV], [ 12–150 ],
    [注射—抽出半径], [米], [ 4.7–5.2 ],
    [格子], [], [DFD],
    [细胞数 N], [], [ 12 ],
    [最大 $beta_R wide beta_z$ 最大], [米], [ 3.8; 1.3 ],
    [波数，$nu_R wide nu_z$], [], [ 3.7; 1.2 ],
    table.cell(colspan: 3)[磁铁],
    [类型], [], [径向扇形 DFD 三元组],
    [扇形角 $A_D wide A_F$], [度], [ 3.43; 10.24 ],
    [注射—脱模间隙高度], [厘米], [ 20–4 ],
    [标度指数$k_D = k_F$], [], [ 7.6 ],
    [$B_D wide B_F$，位于 150 MeV 轨道], [T], [ $- 1.21745$; 1.69056 ],
    table.cell(colspan: 3)[加速],
    [摆频], [兆赫], [ 1.5–4.6 ],
    [谐波], [], [ 1 ],
    [电压，峰峰值], [kV], [ 19 ],
    [周期时间], [毫秒], [ 4 ],
    [最大重复率], [赫兹], [ 250 ],
    [等效 dB/dt], [T/s], [ 280 ],
    [同步加速器调谐$nu_s$], [], [ 0.039–0.012 ],
    table.hline(stroke: 0.7pt),
  )
]

孤立偶极子三重态的霍尔探针测量结果如图 10.7 所示。环中的相互影响实际上会在两个三重态之间的漂移上产生 200 高斯的场。 图 10.7 显示了周期假设 \[24\] 中 OPERA 计算的场。

横向验收

标度 FFAG 光学元件具有较大的动态横向接受能力 \[25\]，请参见图 10.8 中 KEK FFAG 环的情况。

#fig("10.7", [左：测量的垂直磁场 $B_Z ( X )$，沿着 $upright("R") =$ 恒定弧跨越径向扇区偶极子三重态的一半 \[23\]。 X 坐标沿着垂直于三元组垂直对称平面（$upright("X") = 0$ 平面）的轴。高原上的场准确地遵循$R^k$标度定律（式（10.5），较低（较大）能量下的较低（较大）场，较大（较低）偶极间隙。右：不同能量（质子）下沿细胞周期轨道的场，来自 KEK FFAG 偶极三重态单元的 OPERA 场图 \[24\]], "figures/fig_10_6.jpg", width: 86%)

#fig("10.8", [各种能量下的径向运动 1,000 转稳定性极限。左侧 10 MeV 稳定性不变量内的小椭圆适用于注入能量下的标称 $epsilon_R = 0.04 pi$cm 束流。稳定极限（$nu_R$）和近轴（$nu_r$，括号之间）的单细胞径向波数给出了振幅失谐的概念\[24\]], "figures/fig_10_7.jpg", width: 86%)

#heading(level: 3, outlined: true, bookmarked: true)[10.2.2　螺旋扇形]

螺旋扇形FFAG由MURA小组设计，并于1957年运行了电子模型（图10.9）。与径向扇形相比，它具有紧凑的优点，因为聚焦依赖于扇形边缘而不是交替的梯度和曲率。

#fig("10.9", [FFAG 的第二个（三个中的）电子模型，由 MURA 小组设计的螺旋扇形，于 1957 年运行 \[5\]], "figures/fig_10_8.jpg", width: 86%)

#fig("10.10", [左：RACCAM 质子治疗标度 FFAG 环设计，包括可变能量 H$""^(-)$ 回旋加速器注射器。右图：其螺旋偶极子半磁轭的方案，显示了具有可变宽度倒角的间隙成形极片和 EFB 场夹，这两个特征导致准恒定轴向波数 \[26\]。 EFB 具有恒定的螺旋角 $zeta = 53.7^compose$], "figures/fig_10_9.jpg", width: 86%)

#tabcap("10.2")[RACCAM质子治疗螺旋扇形标度FFAG环的设计参数。一些参数值随不同的操作能量而变化：此处给出的值涉及提取能量范围 70 至 180 MeV]
#block(width: 100%, above: 0.3em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
  #set text(size: 8.2pt)
  #table(
    columns: (8fr, 3fr, 7fr, 10fr, 7fr,),
    align: left + top,
    inset: 3pt,
    stroke: none,
    table.hline(stroke: 0.7pt),
    [], [], [注射液], [], [萃取],
    [能量，可变], [MeV], [ $5.55 arrow.r 15$ ], [], [ $70 arrow.r 180$ ],
    [ $B rho$ ], [T.m], [ $0.341 arrow.r 0.562$ ], [], [ $1.231 arrow.r 2.030$ ],
    [ $B rho_(upright(e x t r .)) / B rho_(upright(i n j .))$ ], [], [], [ 3.612 ], [],
    [ $beta gamma$ ], [], [ $0.109 arrow.r 0.180$ ], [], [ $0.393 arrow.r 0.648$ ],
    [格子型], [], [], [螺旋、标度], [],
    [细胞数 N], [], [], [ 10 ], [],
    [包装系数$p #h(-0.17em) f$], [], [], [ 0.34 ], [],
    [漂移长度], [米], [ 1.15 ], [], [ 1.42 ],
    [轨道半径 $R$], [米], [ 2.794 ], [], [ 3.460 ],
    [轨道偏移 (式（10.11）], [米], [], [ 0.667 ], [],
    [波数$nu_R$； $nu_y$], [], [], [ 2.76; $1.55 arrow.r 1.60$ ], [],
    [过渡伽玛$gamma_(t r)$], [], [], [ 2.45 ], [],
    table.cell(colspan: 5)[磁铁],
    [型], [], [], [螺旋扇形], [],
    [扇形角A], [度], [], [ 12.24 ], [],
    [螺旋角 $zeta$], [度], [], [ 53.7 ], [],
    [标度指数 k], [], [], [ 5 ], [],
    table.hline(stroke: 0.7pt),
  )
]

质子螺旋扇形标度 FFAG 的典型设计如图 10.10 所示：可变能量和多重提取环，旨在癌症肿瘤治疗 \[26, 27\]。 表 10.2 总结了偶极磁体和环的参数。该环由 10 个螺旋扇形单元组成。螺旋偶极子中磁场的径向依赖性满足式（10.5），并且由遵循式（10.6）的间隙形状得出。偶极子可以在提取半径上操作高达 2 T，相当于 230 MeV 提取能量 \[22, 28\]。霍尔探针场测量结果如图 10.11 所示，以及来自 OPERA 计算的场，两者的一致性在几个百分点之内。

#fig("10.11", [左：测量的垂直磁场 $B_Z ( theta )$，沿 $upright("R") =$ 恒定弧穿过 RACCAM 螺旋扇形偶极子 \[28\]。高原上的场满足$R^k$标度定律（式（10.5），较低（较大）能量下的较低（较大）场，较大（较低）偶极子间隙。右：沿穿过偶极子的闭合轨道的场，来自 OPERA 场图计算], "figures/fig_10_10.jpg", width: 86%)

恒定楔角

螺旋 EFB 确保恒定的楔角，从而实现与 R 无关的聚焦，同时补偿强场指数的轴向散焦效应 (式（10.13）。螺旋扇形场边界定义为

#eqn("10.14", $
theta - tan zeta thin ln R / R_0 = upright("constant") thin thin thin thin thin thin thin upright("i.e.") thin thin thin thin thin thin R = R_0 exp (frac(theta, tan zeta))
$)

请注意，$R / R_0$\-同位性、$frac(2 pi, N)$\-旋转轨道相似性结果（其简化为径向晶格中的简单同位性，如$zeta = 0$）。螺旋扇区的中位平面场可以写成以下形式

#eqn("10.15", $
B ( R thin theta ) = B_0 thin (R / R_0)^k thin cal(F) (tan zeta thin ln R / R_0 - theta)
$)

，其中$cal(F) (tan zeta thin ln R / R_0 - theta)$是$theta$的$frac(2 pi, N)$周期函数。方位角调制的方便模型假设场具有正弦依赖性，

#eqn("10.16", $
cal(F) ( R thin theta ) = 1 thin + thin f thin sin (N thin ( tan zeta thin ln R / R_0 - thin theta ))
$)

横向验收

螺旋扇形标度 FFAG 光学元件具有较大的动态横向接受能力。作为该特性的说明，RACCAM 螺旋扇形 FFAG 环（图 10.10）的径向动力学承受能力如图 10.12 所示。后者是通过根据 EFB 几何结构和场的 $R^k$ 依赖性构建的理论场模型中的射线追踪获得的，而方位角依赖性是使用 式（10.7） 和 Enge 风格衰减（式（14.11） \[27\]）建模的。

#fig("10.12", [在不同能量下，螺旋扇区 FFAG 中的大稳定性极限（1,000 转）。左：径向运动；外部不变量是纯径向运动，它们是几个$10^3 thin pi$mm mrad，内部不变量是小幅度轴向运动存在时的稳定性极限，动态承受能力降低到$approx 10^3 thin pi$mm mrad，这是非线性耦合的影响。右：15 MeV 情况（内部，椭圆形分布）和 180 MeV 情况（外部分布）；动态接受度分别约为 $600 thin pi$mm mrad 和 $2000 thin pi$mm mrad], "figures/fig_10_11.jpg", width: 86%)

#heading(level: 3, outlined: true, bookmarked: true)[10.2.3　纵向运动与加速]

给定轨道长度（式（10.8），公转周期可写为

#eqn("10.17", $
T_(upright("rev")) = frac(cal(C), beta c) = T_(upright("rev,0")) (p / p_0)^(frac(1, k + 1)) beta_0 / beta = T_(upright("rev,0")) (p / p_0)^(frac(- k, k + 1)) E / E_0
$)

动量压缩和过渡$gamma$分别写，

#eqn("10.18", $
alpha = frac(Delta cal(C) / cal(C), Delta p / p) = frac(1, 1 + k) thin thin thin thin upright("and") thin thin thin thin thin thin thin gamma_(t r) = sqrt(1 / alpha) = sqrt(1 + k)
$)

同步加速器加速

标度 FFAG 中的纵向聚焦和同步加速与同步回旋加速器和同步加速器中一样进行，如第 9.2.4 节 中所述。

实用的注射到萃取循环包括单束或多圈注射、射频捕获、同步加速和单圈踢脚-隔膜萃取。固定场允许快速循环，只要提供适量的加速电压，重复率高达数百赫兹。

电子感应加速器阻尼

在存在加速（或减速）的情况下，横向运动方程写为 \[31\]

#eqn("10.19", $
cases(delim: "{", & x'' + frac(( gamma beta )', ( gamma beta )) x' + frac(1 - n, rho^2) x = 0, & y'' + frac(( gamma beta )', ( gamma beta )) y' + n / rho^2 y = 0)
$)

在绝热近似中（与贝塔振荡运动振荡相比，阻尼很慢），解可以写成

#eqn("10.20", $
x ( s )\
y ( s ) = 1 / sqrt(| h_(x\
y) |) 1 / sqrt(beta gamma) [A_(x\
y) exp (integral h_(x\
y) d s) + B_(x\
y) exp (- integral h_(x\
y) d s)]
$)

与

#eqn("10.21", $
h_x^2 ( s ) = - frac(1 - n, rho^2)\
h_y^2 ( s ) = - n / rho^2} + 1 / 2 frac(d, d s) [(gamma beta)' / (gamma beta)] + 1 / 4 [(gamma beta)' / (gamma beta)]^2
$)

和$A_(x y)$ 和$B_(x y)$ 常数取决于初始条件。考虑到$rho prop R$（式（10.4），假设稳定的周期运动，并去掉式（10.21）中的$( beta gamma )'$项（即h(s)缓慢变化），由式（10.20）得出横向粒子振荡满足

#eqn("10.22", $
x thin y prop sqrt(R) / sqrt(beta gamma) thin #h(2em) x' thin y' prop frac(1, sqrt(R) sqrt(beta gamma))
$)

因此贝塔振荡的阻尼与 R 相关。不变的整体平均结果，

#eqn("10.23", $
beta gamma thin epsilon_(r m s) = beta gamma thin [< x^2 > < x' ""^2 > - < x x' >^2]^(1 / 2) = upright("constant")
$)

即加速运动的横向发射率根据$epsilon_(r m s) prop 1 / beta gamma$ 衰减（如果减速则增加）。

#fig("10.13", [在标度 FFAG 中模拟质子束从 1.4 到 2.2 GeV 的蛇形加速（和减速）\[32\]], "figures/fig_10_12.jpg", width: 86%)

#fig("10.14", [μ子束的快速固定桶加速，从 10 GeV 到 20 GeV], "figures/fig_10_13.jpg", width: 86%)

加速快

除了同步加速器加速之外，还提出了替代方法来实现标度 FFAG 环的快速加速。它们的目标是短寿命粒子、高平均电流、纵向相位旋转。其中一些技术已经过原理验证，包括准同步蛇形加速\[15\]（图10.13）；铲斗加速度\[34\]（图10.14）；多束加速\[17\]；快速纵向相位旋转\[18\]；使用电子感应加速器核心进行感应加速\[20\]；混合电子感应加速器-同步加速器加速 \[29, 30\]；谐波跳跃\[16\]。

#heading(level: 2, outlined: true, bookmarked: true)[10.3　练习]

以下练习针对上面讨论的两种类型的标度 FFAG 晶格：径向扇区和螺旋扇区。由于标度光学偶极子具有较宽的间隙，因此边缘场范围和重叠可能是一个问题：第 14.3.3 节中描述的技术用于处理光学的这一方面。

注意：这些模拟的一些输入数据文件可在 ZGOUBI SourceForge 存储库中找到，网址为

\[路径\]/branches/examples/book/ZGOUBIMaterial/FFAG\_scaling/。

#heading(level: 3, outlined: true, bookmarked: true)[10.3.1　150 MeV 质子径向扇形 FFAG]

2000 年初在 KEK 运行的 150 MeV 径向扇区 FFAG（图 10.6）是这一系列演习的模拟对象。其参数在表 10.1 中给出，单元几何形状如图 10.15 所示，环几何形状和一些轨道（本练习的结果）如图 10.16 所示。

#fig("10.15", [$30^compose$ DFD 单元的几何形状。环的中心位于O。F和D是偶极子三重态的聚焦和散焦扇区，分别为$10.24^compose$和$3.43^compose$。阴影 $4.75^compose$“E”区域代表两个偶极子三重态之间间隔的一半，即 $approx 200$ G 杂散场区域 \[24, 35\]], "figures/fig_10_14.jpg", width: 86%)

#fig("10.16", [KEK 150 MeV FFAG 环的模拟，以及使用关键字 FFAG 获得的一些闭合轨道。使用gnuplot获得的图表：从ZGOUBI.dat获取的几何数据，从ZGOUBI.plt读取的轨道坐标\[31\]], "figures/fig_10_15.jpg", width: 86%)

#exer("10.1", [径向扇形偶极子三重态中的场])

解答 10.1。

FFAG 关键字基于式（10.7）和 14.15，提供运动逐步积分期间粒子位置处 N 个相邻偶极子的组合场的分析模型。场颤振因子$cal(F)_i ( R thin theta )$（式（14.15）基于第 14.3.3 节（式（14.11）.

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(a)], [使用 FFAG 关键字，并考虑表 10.1 中的磁体和单元参数，生成用于单元模拟的输入数据文件。],
    [(b)], [生成偶极子三重态中的中位平面场$B_Z ( R thin theta )$ 的图。关键字 OBJET\[KOBJ$=$1\] 可用于在中位平面中生成一组密集的平行轨迹，而 OPTIONS\[CONSTY$=$ON\] 可用于在它们被推过偶极子时迫使它们具有恒定的半径。使用选项 FFAG\[IL$=$2\] 在 ZGOUBI.plt 中记录逐步轨迹数据。可以从后者读取现场数据，以生成现场的 2D 图表$B_Z ( R thin theta )$。],
    [(c)], [当我们在这里时...使用 (b) 中的过程，可以在均匀的 2D 网格划分上生成中平面场图，TOSCA 可以使用并跟踪该图。这需要 (i) 在射线追踪的轨迹弧之间对常量 $Delta R$ 进行适当的粒子采样，(ii) 适当的积分步长 FFAG\[XPAS\] 以均匀地覆盖$30^compose$ 角扇区。],
  )
]

随后可以从 ZGOUBI.plt 读取场数据，并以适当的格式将其重新写入场映射 ascii 文件中，以供 TOSCA 处理。

解决这个问题，然后重做问题 (b) 以检查射线追踪结果的一致性。

#exer("10.2", [轨道，扇形])

解答 10.2。

练习 10.1 的输入数据文件可以用作本练习的起点。

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(a)], [计算整个单元的周期轨道 $R ( theta )$ 的扫描，其中一些质子能量范围为 $12 lt.eq E lt.eq 200$ MeV。 REBELOTE\[IOP$=$1, N$=$1\] 可用于循环能量（通过更改 OBJET 下的相对粒子刚度 D），然后使用 FIT 来查找相关能量处的周期轨道。给出这些轨道 $R ( theta )$ 的图，并在单独的图上给出沿轨道的场 $B ( theta )$。这些数据可以从ZGOUBI.plt中读取，使用FFAG\[IL$=$2\]填充。],
    [(b)], [给出先前围绕环的轨道的图表。以图形方式显示这些轨道是相似的，检查相似比。],
    [(c)], [通过跟踪，证明轨道偏移能量范围$12 lt.eq E lt.eq 200$ MeV（平均半径从$R_(i n j)$到$R_(x t r)$）满足式（10.8），10.11。沿着环的某个方位角的粒子坐标可以使用 FAISCEAU 记录在 ZGOUBI.res 中（然后 Linux“grep”可以抓取它们进行绘图），或者使用 FAISTORE 记录在辅助 ZGOUBI.fai 文件中。],
    [(d)], [评估轨道扇形，即$| R ( theta ) - R | / R$的最大值。给出后者作为能量函数的图。],
  )
]

#exer("10.3", [零色品])

解答 10.3。

此练习研究波数的动量依赖性。

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(a)], [计算并给出 12 单元环中径向和轴向波数的动量依赖性图（图 10.6）。使用以下两种方法之一来获取波数值：（i）从细胞传输矩阵，使用 MATRIX\[IORD$=$1，IFOC$=$11\]。在这种情况下，可以使用 REBELOTE\[IOP$=$1, N$=$1\] 来重复动量值。 (ii) 小振幅运动的傅立叶分析。将结果与理论进行比较（式（10.13）.],
    [(b)], [可以观察到，径向波数随动量/轨道半径$R$恒定，这是根据比例定律（式（10.5））所预期的；然而，轴向波数是R相关的。在场模型中，使用FFAG\[$kappa$\] EFB参数，引入间隙高度的R相关性（式（10.6）：这相当于引入了边缘场范围的R依赖性，或者等效的场形状因子$cal(F) ( R thin theta )$（式（10.7），适当地改变轴向聚焦的$R$依赖性。找到的值$kappa$最小化了$nu_y$在能量区间$12 lt.eq E lt.eq 150$ MeV内的变化，提供了仿真来显示该方法的效率。],
    [(c)], [计算两个样本能量（12 和 150 MeV）下动量压缩和跃迁 $gamma_(t r)$ 的值。 TWISS 可以用于此目的，即 OBJET\[KOBJ$=$5\]。检查它们与径向波数的关系。],
  )
]

#exer("10.4", [梁包络；相空间])

解答 10.4。

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(a)], [生成 12 和 150 MeV 下束穿过单元的轨迹图。取初始坐标均匀分布在初始近轴不变量上。 OBJET\[KOBJ$=$8\] 可用于定义该组粒子。],
    [(b)], [使用 REBELOTE 进行多轮单粒子跟踪。分别考虑两种情况：近轴运动和大偏移运动。表明大偏移相空间运动具有非线性耦合的特征。],
  )
]

#exer("10.5", [加速。横向电子感应加速器阻尼])

解答 10.5。

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(a)], [在 12 单元环中的 $10 arrow.r 150$ MeV 加速循环中，对粒子的横向和纵向运动进行模拟，该运动采用小的初始不变量。假设以下 RF 参数：峰值电压$hat(V) = 40$ kVolts，同步相位$phi.alt_s = 20^compose$，谐波 h $=$ 1. 加速使用 CAVITE\[IOPT$=$6\]，它强制使用 PARTICUL 定义粒子类型；多圈是使用 REBELOTE 获得的。 SCALING\[IOPT$= -$2\] 用于从辅助文件（默认文件名 ZGOUBI.freqLaw.In）读取 CAVITE\[IOPT$=$6\] 的 RF 程序数据。],
    [(b)], [以图形方式显示横向贝塔振荡阻尼满足$R$\-依赖于式（10.22）。],
    [(c)], [加速一堆几十个粒子。检查式（10.23）的束流发射阻尼。],
  )
]

#heading(level: 3, outlined: true, bookmarked: true)[10.3.2　RACCAM 质子治疗螺旋扇形 FFAG]

本系列练习基于图 10.10 的 180 MeV 螺旋扇形 FFAG 设计。表 10.2 \[22, 26–28\] 给出了值得关注的参数。细胞几何形状如图 10.17 所示。

#fig("10.17", [RACCAM 螺旋扇形偶极子和$2 pi / 10$ 单元的草图。 O 是环的中心，EFB 形成扇形角 A。参考轨道不是圆形，沿着 $2 pi / N$ 弧上的轨迹，弯曲半径不是恒定的 - 恒定场线是圆弧，以 O 为中心], "figures/fig_10_16.jpg", width: 86%)

#fig("10.18", [RACCAM FFAG 环的模拟，包括一些轨道，使用关键字 FFAG-SPI。使用 gnuplot 获得的图表、从 ZGOUBI.dat 获取的几何数据以及从 ZGOUBI.plt 读取的粒子数据], "figures/fig_10_17.jpg", width: 86%)

#exer("10.6", [螺旋扇形偶极子中的场])

解答 10.6。

FFAG-SPI 关键字基于式（10.15），在粒子位置处的螺旋扇形偶极子（或 AT 角范围内并排的几个扇形\[33，FFAG-SPI\] 部分）生成磁场，同时运动穿过磁体。 FFAG-SPI 可以根据 第 14.3.3 节 中描述的方法（图 10.18）对方位形状因子 $cal(F)_i ( R thin theta )$ 以及相邻条纹衰减的重叠进行建模。

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(a)], [使用 FFAG-SPI 关键字，生成 RACCAM 螺旋扇形偶极子中的中位平面场$B_Z ( R thin theta )$ 的图形。 OBJET\[KOBJ$=$1\] 可用于生成轨迹样本，而 OPTIONS\[CONSTY$=$ON\] 可用于强制这些轨迹处于恒定半径上。选项FFAG-SPI\[IL$=$2\]将在ZGOUBI.plt中记录步进轨迹场数据；随后可以绘制后者。],
    [(b)], [当我们在这里时...使用 (a) 中的过程可以在均匀的 2D 网格划分上生成中平面场图，TOSCA\[$I Z > 1 thin thin M O D = 25$\] 可以使用并跟踪该图。这需要 (i) 在 OBJET 中进行适当的粒子采样，以在射线追踪的轨迹弧之间保持恒定的$Delta R$，(ii) 适当的积分步长大小 FFAG\[XPAS\] 以均匀地覆盖$36^compose$ 角扇区。随后可以从 ZGOUBI.plt 读取场数据，并使用 TOSCA\[$I Z > 1 thin thin M O D = 25$\] 的正确格式记录在场映射文件中，以处理 \[33，cf.托斯卡\]。解决这个问题，然后使用 TOSCA 重新做问题 (b)，以检查射线追踪结果与 FFAG-SPI 情况的一致性。],
    [(c)], [CYCLOTRON 关键字：与使用 FFAG-SPI 相比，它允许在场建模中实现一些复杂性，例如通过依赖于 R 的间隙形状索引来考虑几何场索引 k 的 R 依赖性（在练习 4.6 - 相对论回旋加速器章节中使用的功能，用于调整等时性）和边缘场范围$kappa ( R )$（式（10.6）。],
  )
]

将(a)的FFAG建模移至CYCLOTRON关键字。尝试 k 和条纹范围的一些径向依赖性，并在螺旋轨道径向偏移上保持恒定的径向和轴向调谐的约束。 FIT 可用于优化调谐稳定性。

#exer("10.7", [轨道，扇形])

解答 10.7。

表征晶格的聚焦特性（例如，在加速轨道的径向跨度上）首先需要找到周期轨道。然后可以找到光学函数的半径（或动量）依赖性（练习 10.9），以及进一步加速的飞行时间的半径依赖性（练习 10.13）等。

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(a)], [计算整个细胞周期轨道 $R ( theta )$ 的扫描，其中一些质子能量范围为 $15 lt.eq E lt.eq 180$ MeV。 REBELOTE\[IOPT$=$1\] 可用于循环能量（通过更改 OBJET 下的相对粒子刚度 D），然后使用 FIT 来查找相关能量处的周期轨道。给出这些轨道 $R ( theta )$ 的图，并在单独的图上给出沿轨道的场 $B ( theta )$。这些数据可以在射线追踪期间使用 FFAG-SPI\[IL$=$2\] 记录在 ZGOUBI.plt 中。],
    [(b)], [以图形方式显示轨道的同位旋转。],
    [(c)], [通过跟踪表明，轨道偏移能量范围$15 lt.eq E lt.eq 180$ MeV（平均半径从$R_(i n j)$到$R_(x t r)$）满足式（10.8）和10.11。],
  )
]

#exer("10.8", [零色品])

解答 10.8。

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(a)], [计算并给出 10 单元环中径向和轴向波数的动量依赖性图（图 10.10）。使用以下两种方法之一来获取波数值：(i) 从细胞传输矩阵，(ii) 从近轴运动的傅立叶分析。与预期相比（式（10.13）.],
    [(b)], [可以观察到，径向波数与动量恒定，或者等效于轨道半径$R$，这是从比例定律（式（10.5））中预期的。然而，轴向波数与R相关。请解释原因。],
    [(c)], [在场模型中，按照式（10.6）引入间隙高度的R依赖性：这相当于引入边缘场范围的R依赖性，或者等效地引入场形状因子$cal(F) ( R thin theta )$（式（10.7），适合改变$R$\-轴向聚焦的依赖性。使用FIT程序，计算$kappa$的值，该值最小化能量区间$15 < E < 180$MeV内的$nu_y$的变化。],
    [(d)], [计算 15 和 180 MeV 处动量压缩和跃迁 $gamma_(t r)$ 的值。检查它们与径向波数的关系。],
  )
]

#exer("10.9", [束流包络，光学功能])

解答 10.9。

通过单粒子多圈跟踪，生成 15 和 180 MeV 下穿过细胞的径向和轴向偏移图。从这些多圈数据中，得出贝塔函数幅度。

#exer("10.10", [周期稳定域])

解答 10.10。

改变螺旋偶极子的标度指数 k 和螺旋角 $zeta$，在 FFAG-SPI 中：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [生成二维$( nu_R thin nu_y )$ 波数扫描图，覆盖因 k 和$zeta$ 变化而产生的运动稳定区域。],
    [•], [产生对应的$( k thin zeta )$ 稳定极限图。],
  )
]

#exer("10.11", [运动稳定性极限])

解答 10.11。

跟踪 OPERA 场图中的单粒子径向运动会产生稳定极限下的相空间图，如图 10.12 \[26\] 所示。使用解析场模型 FFAG-SPI 在稳定极限下重新生成类似的相空间图。

#exer("10.12", [动态光圈])

解答 10.12。

扩展之前的稳定性极限搜索（练习 10.11）以产生（Y，Z）空间中的动态孔径，分别为15、57和180 MeV。

#exer("10.13", [加速。横向电子感应加速器阻尼])

解答 10.13。

对 RACCAM 环中的 $15 arrow.r 180$ MeV 加速循环进行模拟，针对具有近轴径向和轴向运动的单个粒子。每转加速度为 10 kV。加速使用 CAVITE\[IOPT$=$6\]，它强制使用 PARTICUL 定义粒子类型；多圈是使用 REBELOTE\[K$=$99\] 获得的。 SCALING\[NFAM=CAVITE\[NT$= -$2\]\] 负责从 ZGOUBI.freqLaw.In 读取 RF 程序。

以图形方式显示电子感应加速器阻尼，检查式（10.22），10.23。

#heading(level: 3, outlined: true, bookmarked: true)[10.3.3　FFAG 加速方法]

关于晶格，以下三个练习基于与第 10.3.1 节练习系列中详细研究的类似径向扇形三元组 FFAG。因此，早期的模拟输入数据文件可以在这里使用，并且只需要较小的修改。

关于梁加速度，可以使用练习 10.13、10.5中开发的输入数据文件和方法来设置当前的加速度模拟输入数据。

#exer("10.14", [混合加速FFAG，标度！练习！加速！混合电子感应加速器/同步])

解答 10.14。

在文献 \[29，幻灯片 17-18\] 中提出的 35 keV$arrow.r 7$ MeV、$upright("C")^(4 +)$、FFAG 注入器中进行混合加速模拟。建议按以下顺序进行分阶段模拟：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(a)], [为$k = 0.7$、径向扇区 DFD 单元构建输入数据文件，随后为 8 单元环构建输入数据文件。检查近轴参数，使用 OBJET\[KOBJ$=$5\] 和 MATRIX\[IORD$=$1, IFOC$=$11\] 或 TWISS，或 OBJET\[KOBJ$=$6\] 和矩阵\[IORD$=$2，IFOC$=$11\]。 第 10.3.1 节中的练习方法可用于构建单元。],
    [(b)], [添加加速度，使用单个 5 kV RF 腔，使用 CAVITE 进行模拟；],
    [(c)], [添加电子感应加速器式加速，使用 CAVITE\[IOPT\] — 待确定 IOPT 选项的正确选择。],
  )
]

#exer("10.15", [铲斗加速FFAG，标度！练习！加速！桶])

解答 10.15。

按照文献 \[16，第 4507 页–4508\]，对短寿命 μ 子束的桶加速进行模拟（参见图 10.14），从 3.6 GeV 到 12.6 GeV。建议按以下顺序进行分阶段模拟：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(a)], [设置 225 节单元、$k = 1390$、DFD 环。检查其参数。可以使用径向格练习（第 10.3.1 节）的方法来构建单元。检查近轴参数，使用 OBJET\[KOBJ$=$5\] 和 MATRIX\[IORD$=$1, IFOC$=$11\] 或 TWISS，或 OBJET\[KOBJ$=$6\] 和矩阵\[IORD$=$2，IFOC$=$11\]。],
    [(b)], [添加加速度，每转 1.8 GV，使用 225（每个单元一个）、8 MV、200 MHz 射频腔、谐波 $h = 675$。转载文献\[16，第4508页\]的图5、6。],
    [(c)], [添加蒙特卡罗飞行衰变（MCDESINT 关键字）：求加速周期内的 μ 子存活率。检查理论预期（参见第 12.2.3 节）。],
  )
]

#exer("10.16", [蛇形加速FFAG，标度！练习！加速！蛇纹石])

解答 10.16。

按照文献 \[32\] 中针对 MW 功率加速器驱动系统的假设，对 0.38–1.1 GeV 质子束蛇形加速进行 10 圈模拟。参数如表 10.3 所示。

#tabcap("10.3")[K. Yamakawa的1.1 GeV准等时标度FFAG环参数\[32\]]
#block(width: 100%, above: 0.3em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
  #set text(size: 8.2pt)
  #table(
    columns: (20fr, 10fr,),
    align: left + top,
    inset: 3pt,
    stroke: none,
    table.hline(stroke: 0.7pt),
    [格子], [FDF 三元组],
    [细胞数], [待定$""^(upright("a"))$],
    [k 值], [ 1.45 ],
    [跃迁能 \[MeV\]], [ 530 ],
    [200 MeV 时的等效平均半径 \[m\]], [ 3 ],
    [1 GeV 时的等效平均半径 \[m\]], [ 5.9 ],
    [跃迁以下的静止动能 \[MeV\]], [ 360 ],
    [射频电压 \[MV/转\]], [ 15 ($upright("h") = 1$) ],
    [射频频率 \[MHz\]], [ 9.6 ($upright("h") = 1$) ],
    table.hline(stroke: 0.7pt),
  )
]

建议按以下顺序进行分阶段模拟：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(a)], [根据表10.3参数设置环的数据文件。可以使用径向格练习（第 10.3.1 节）的方法来构建单元。检查与表10.3数据的一致性。使用 OBJET\[KOBJ$=$5\] 和 MATRIX\[IORD$=$1、IFOC$=$11\] 或 TWISS 或 OBJET\[KOBJ$=$6\] 生成近轴参数并矩阵\[IORD$=$2，IFOC$=$11\]。],
    [(b)], [使用单个 60 MV RF 腔、谐波$upright("h") = 10$ 添加加速度。可以使用CAVITE\[IOPT$=$7\]。生成加速循环的纵向相空间（类似于图 10.13）。],
  )
]

#heading(level: 2, outlined: true, bookmarked: true)[10.4　本章习题解答：FFAG（标度型）]

#heading(level: 3, outlined: true, bookmarked: true)[10.4.1　150 MeV 质子径向扇形 FFAG]

#exer("10.1", [径向扇形偶极子三重态中的场])

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(a)], [用于模拟 150 MeV 标度 FFAG 单元的输入数据文件。],
  )
]

表 10.4 中给出了输入数据文件，包括导引注释。 FFAG 下的几何和现场数据来自表 10.1，可能根据后续问题的目的略有不同。

#tabimg("10.4", [仿真输入数据文件 SFFAGCell.inc：150 MeV KEK FFAG 偶极三重晶胞，$30^compose$ 扇区。 FFAG 关键字允许在 $A T = 30^compose$ 角扇区中定义最多 5 个独立偶极子，目前的 DFD 三元组只需要三个。 OPTIONS\[CONSTY ON\] 允许对一组恒定半径上的轨迹进行射线追踪。该文件还定义了\#S\_SFFAG150Cell 到\#E\_SFFAG150Cell 段，以便在后续练习中的 INCLUDE 中使用。这里的步长值$X P A S = 3.0079078598$cm用于场图制作，更改为$tilde.op$1cm用于多圈跟踪注意：此文件可在ZGOUBI SourceForge存储库中找到https:\//SourceForge.net/p/ZGOUBI/code/HEAD/tree/branches/exemples/book/ZGOUBIMaterial/FFAG\_scaling/radialSectorTriplet\_KEK/accelerationCycle], "figures/tab_10_3.jpg", width: 90%)

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(b)], [$B_Z ( R thin theta ) |_(upright(Z = 0))$ 在径向扇区标度 FFAG 偶极子中的图。],
  )
]

为了从射线追踪结果生成中面场，启动了一组 25 个轨迹，其初始坐标为 $Y_0 thin T_0 thin Z_0 thin P_0$ 和相对动量为 $D_0 = p / p_(upright("ref"))$，使用 OBJET\[KOBJ=1\] 定义（表 10.4）。初始半径$Y_0$在有用场区域上均匀分布，即

#eqblock($
Y_0 : r_1 arrow.r r_25 thin upright("step") Delta r #h(2em) upright("with") r_1 = 446 thin upright("cm") thin r_25 = thin 518 upright("cm") thin Delta r = 3 thin upright("cm")
$)

这个$Y_0$范围由式（10.8）得出，给定$k = 7.6$（表10.1）和$R_0 = 540$cm（$R_0$的选择是任意的）。由于需要中平面场，因此轴向运动为零，$Z_0 = 0$ 和 $P_0 = 0$。通过选项\[CONSTY ON\]，每个粒子被迫在整个偶极子中保持恒定的半径。请注意，如果需要，可以通过添加 $Z_0$ 采样来生成矢量场的 3D 地图 $arrow(B) ( R thin theta thin Z )$，因为 CONSTY 还强制 Z 保持其初始值 $Z_0$。

沿参考弧$R_0$ 的积分步长为$Delta s = 3$ cm，结果超过 94 步

#eqblock($
theta : theta_1 arrow.r theta_95 thin upright("step") Delta theta = Delta s / R_0 thin quad upright("with") theta_1 = 0 thin theta_95 = 30^compose thin Delta theta = 0.31915^compose
$)

与$30^compose$ 三联体扇区开口，包括两侧的半漂移以组成一个单元（图 10.15）。以这种方式，在逐步光线跟踪过程中，在与 2D 网格划分的 $N_r times N_theta = 25 times 95$ 节点重合的粒子位置处计算中平面场$B_Z ( R thin theta )$。

注意：虽然就当前问题 (b) 而言不是必需的，但考虑到下一个问题，该网格划分已被定制为均匀的，并且完全覆盖$30^compose$ 扇区。

#fig("10.19", [使用 FFAG 关键字（式（10.7））提供的分析场模型，在由 OBJET\[$delta Y$\] 粒子采样和步长 FFAG\[XPAS\] 定义的均匀 2D 极网格划分（右）上生成 KEK 150 MeV DFD 偶极子三重态的 2D 中平面场（左） （$Delta theta$采样）], "figures/fig_10_18.jpg", width: 86%)

沿偶极子轨迹经历的磁场矢量是逐步积分过程中记录在 ZGOUBI.plt 中的粒子数据的一部分，这是标志 FFAG\[IL$=$2\]（表 10.4）的影响。从 ZGOUBI.plt 读取的$B_Z ( R thin theta )$数据图如图 10.19 所示。

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(c)], [生成 2D 中平面场图（TOSCA 可以处理）。],
  )
]

生成供 TOSCA 使用的场图的一种直接方法是使用适当的积分步长和粒子采样，从射线追踪中获取均匀 2D 网格上的场数据。

这已在上一个问题的输入数据文件中得到考虑，表 10.4：使用 OBJET\[KOBJ$=$1\] 将径向增量 $Delta R$ 定义为常量。根据定义，角度增量 $Delta theta = ( pi / 6 ) thin / 94 upright([ s t e p s ])$ ​​是恒定的；重要的是（b）中考虑的，确保最后一步（网格的下游边界）位于$30^compose$扇区的出口边界上：这可以确保采用积分步长$X P A S = R_0 upright([ 540 thin c m ]) times ( pi / 6 ) thin / 94 upright([ s t e p s ]) = 3.0079078598$cm。

由此，在射线追踪过程中得到均匀分布的$( R_(upright("i,j")) thin theta_(upright("i,j")) )$粒子位置； ZGOUBI.plt 中记录的逐步粒子数据包括坐标和场值$B_Z ( R_(upright("i,j")) thin theta_(upright("i,j")) thin Z = 0 )$，它们被读取并重新写入具有正确格式的 ASCII 文件中，以便 TOSCA 处理和跟踪。适当的格式可以在\[33，表1\]中找到。

#tabimg("10.5", [模拟数据文件，用于查找一系列不同动量的闭合轨道。 INCLUDE 获取表 10.4 中定义的 FFAG 偶极三重态段], "figures/tab_10_4.jpg", width: 90%)

问题 3.1、4.1 及其解答可用于解决本问题的细节。这个就留给读者了。

#exer("10.2", [轨道，扇形])

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(a)], [周期轨道。],
  )
]

基于 REBELOTE do-loop，表 10.5 中的输入数据文件连续产生 10 个闭合轨道（FIT 找到它们，一个接一个），范围在（相对于$p_(upright("ref")) = 551.345$ MeV/c，150 MeV 质子）范围内（REBELOTE 重复 10 个不同动量的序列）。 $p / p_(upright("ref")) : 0.2730426 arrow.r 1.168858$ (12–200 MeV)。

输入数据文件以 SYSTEM 命令结束，这会产生图 10.20 中显示的两个图表。

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(b)], [拟似轨道。],
  )
]

从 ZGOUBI.plt 中读取的上一个问题获得的围绕环的齐射轨道如图 10.21 所示。

从图 10.20 可以看出，高能闭轨道扇贝约为$0.2 / 5.4 approx 3.7$%，低能闭轨道扇贝约为$0.2 / 4.5 approx 4.4$%。

相似率$R / rho ( B rho )$预计将接近恒定，在几个%之内，因此证明了经常遇到的假设，即在所有方位角上，$R approx cal(C) / 2 pi$。可以针对这 10 种不同的刚度进行计算：从 ZGOUBI.plt 中记录的 $R ( theta )$、$B_Z ( theta )$ 数据中逐步读取$theta approx 15^compose$ 区域中的轨道半径 R 和场$B_Z$，后者产生$rho ( theta = 15^compose ) = B rho / B ( theta = 15^compose )$。结果如图 10.22 所示。

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(c)], [轨道偏移。],
  )
]

图10.23显示了平均轨道半径的数值和理论（式（10.8）值），它们看起来吻合得很好。由此可见式（10.11）是满足的，与$approx 1 %$相似。

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(d)], [轨道扇形],
  )
]

gnuplot 脚本可以绘制扇形$| R ( theta ) - R | / R$。 $R ( theta )$是从ZGOUBI.plt（其中第10列）读取的，如(b)所示。平均轨道半径$R = cal(C) / 2 pi$的值可以使用式（10.11）和$p = q B rho = q times D times B O R O$来制定，其中D和BORO均从ZGOUBI.plt中读取（分别为第2和40列\[33，第 8.3 节\]）。

#fig("10.20", [左：轨道扇形穿过 FFAG 关键字模拟中包含的 AT=30$""^compose$ 角范围，适用于 12-200 MeV 范围内的 10 种不同质子能量（从底部，半径较小，到顶部，半径较大）。右：沿着这些轨道经历的场，随着半径的增加而增加], "figures/fig_10_19.jpg", width: 86%)

#fig("10.21", [十个闭合轨道，从 12 到 200 MeV，围绕 12 单元径向扇区 FFAG 环。使用 gnuplot 获得的图表，所有必要的数据均从 ZGOUBI.plt 读取], "figures/fig_10_20.jpg", width: 86%)

#exer("10.3", [零色品])

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(a)], [曲调的动量依赖性。],
  )
]

MATRIX 用于计算波数，REBELOTE\[K$=$0;IOPT$=$1\] 用于以不同的动量重复，输入数据文件如表 10.6 所示。

#fig("10.22", [左：DFD三重态聚焦偶极子的曲率半径$rho ( theta )$，能量范围$12 < E < 200$ MeV内的十个闭合轨道。右：$R / rho ( theta )$位于聚焦偶极子的中心区域；变化是$approx plus.minus 0.1 / 4.75 approx plus.minus 2 %$], "figures/fig_10_21.jpg", width: 86%)

#fig("10.23", [平均闭轨道半径$R = cal(C) / 2 pi$ 对相对动量的依赖性，从 12 到 200 MeV。标记来自一圈射线追踪。实线来自理论，用于比较，在$k = 7.6$（表10.1）和参考动量$p_(upright("ref")) = 551.3$ MeV/c（150 MeV，半径$R_0 = 5.4$ m）采用式（10.8）之后。它们的区别仅在于$approx 1 %$], "figures/fig_10_22.jpg", width: 86%)

#tabimg("10.6", [模拟输入数据文件：计算 DFD 单元的一阶传输矩阵，用于一系列动量。在矩阵计算之前，通过 FIT 找到闭合轨道。接下来，REBELOTE 重复以获得新的动量值。 INCLUDE 获取表 10.4 的偶极子三重态段], "figures/tab_10_5.jpg", width: 90%)

OBJET\[KOBJ$=$5\] 通过 MATRIX 定义了一组 13 个粒子，具有用于矩阵计算的适当初始坐标采样。在矩阵计算之前，通过 FIT 找到动量相关的闭合轨道。 REBELOTE 然后改变 OBJET 中的相对动量 D，并重复该序列。命令 MATRIX\[PRINT\] 将传输系数与从周期性假设 (MATRIX\[IFOC$=$11\]) 获得的波束矩阵和调谐一起记录到 ZGOUBI.MATRIX.out 中，即通过识别 (第 14.5.2 节)

#eqblock($
[ T_(i j) ] = I thin cos mu + J thin sin mu
$)

结果如图 10.24 所示。径向调谐 $nu_R$ 是恒定的，正如由标度定律（动量无关指数，式（10.3））产生的零色品所预期的那样。轴向调谐 $nu_Z$ 的情况并非如此，这是由于边缘场范围对轴向聚焦的一阶效应（参见第 14.4.1 节）：条纹范围随轨道半径而变化，与“间隙成形”假设中的间隙高度相关（式（10.6）；半径越大/能量越大，间隙越小）。

#fig("10.24", [径向 ($nu_R$) 和轴向 ($nu_Z$) 调谐（左侧垂直刻度），作为相对动量的函数（$p / p_(upright("ref")) = 1$ 对于 150 MeV）。惩罚值（分散的方块，右侧垂直刻度）监控 FIT 运行：小的惩罚表示 FIT 的收敛。左：间隙高度随半径减小的情况（相当于边缘范围减小）：$g ( R ) = g_0 (R_0 / R)^3$。右：间隙高度随半径线性增加的情况（相当于条纹范围线性增加）：$g ( R ) = g_0 (R / R_0)$。 $nu_Z$ 现在在动量范围内大致恒定], "figures/fig_10_23.jpg", width: 86%)

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(b)], [动量相关的轴向调整。],
  )
]

轴向调谐随动量的变化，如（a）中观察到的，是由于边缘场范围随半径减小而引起的，其次是间隙高度引起标度场定律$B ( R ) prop R^k$（式（10.5）：事实上，当前径向扇形模型中的间隙形状指数值为$kappa = 3$（表10.4），产生间隙高度（式（10.4）

#eqblock($
g ( R ) = g_0 (R_0 / R)^3
$)

使用间隙定律可以使轴向调谐保持恒定（式（10.6）

#eqblock($
g ( R ) = g_0 (R / R_0) #h(2em) ( kappa = - 1 )
$)

即间隙高度与动量/R 成正比 \[22, 26\]。通过改变FFAG关键字下的关注线来获得模拟（表10.4），即

#eqblock($
upright("change") quad upright("“") 6.3 quad 3 . ! upright(E F B [ e t c . ]) upright("”") #h(2em) upright("to") #h(2em) upright("“") 6.3 quad - 1 . ! upright(E F B [ e t c . ]) upright("”")
$)

在 6 个 EFB。生成的曲调如图 10.24 所示：$nu_R$ 受到轻微影响，而 $nu_Z$ 现在基本保持不变。

可以进一步尝试 FIT 程序，以尝试和改进事情，按以下方式进行：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [变化 $kappa$],
    [•], [限制 $nu_Z =$ 在 12–150 MeV 范围内的一些能量处恒定。],
  )
]

然而，正如理论所料，发现$kappa = - 1$ 已经相当满足约束。

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(d)], [动量压缩与过渡 $gamma_(t r)$],
  )
]

TWISS 关键字与 OBJET\[KOBJ$=$5\] 同时使用，计算包括色品在内的各种一阶和二阶光学参数。 MATRIX\[IORD$=$2, IFOC$=$11\] 也可以与 OBJET\[KOBJ$=$6\] 同时使用。表 10.7 给出了典型的输入文件。结果如表 10.8 所示。

预计动量压缩满足 $alpha = frac(Delta cal(C), cal(C)) / frac(Delta p, p) = 1 / ( 1 + k )$ (式（10.18）。在本设计中，三重态的所有三个偶极子中$k = 7.6$ (表 10.4)，产生 $alpha = 0.11628$。该近似值在高时有效射线追踪产生$alpha = 0.11620$（表10.7）的能量，但数值积分产生$alpha = 0.42528$的低能情况并非如此。这种差异可能是由于较小轨道半径（与边缘场范围相比更短的磁体）的较大颤动造成的，进一步的研究留给读者。

#tabimg("10.7", [仿真输入数据文件：TWISS命令，获取束流矩阵、动量压缩、色品等。初始参考坐标在OBJET下为12 MeV； 150 MeV 的参考坐标（替代之前的坐标）已作为注释添加。 TWISS 是一个隐式 do-loop，它分 3 个阶段进行：首先计算动量粒子的调子，然后计算 $plus.minus delta p / p$ 非动量粒子；在每个阶段，FIT 确保参考粒子（11 组中的第一个粒子）位于闭合轨道上], "figures/tab_10_6.jpg", width: 90%)

#tabimg("10.8", [ZGOUBI.res 执行列表中 TWISS 计算的结果，包括波束矩阵、曲调、动量压缩、色品], "figures/tab_10_7.jpg", width: 90%)

#exer("10.4", [运动包络。])

梁包络；相空间

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(a)], [运动包络。],
  )
]

有多种可能性可以沿着单元获得束流包络。一种是利用椭圆上的初始坐标对一些粒子进行射线追踪。另一种方法跟踪单个粒子几十圈。第三种可能性包括使用 $sigma ( s ) = T ( s arrow.l s_0 ) sigma ( s_0 ) tilde(T) ( s arrow.l s_0 )$ (第 14.5.2 节) 推动初始束流矩阵 $sigma ( s_0 )$ 通过单元，通过从选项中的逐步粒子坐标计算 $T ( s arrow.l s_0 )$ OBJET\[KOBJ$=$5\]——推送$sigma ( s )$的工具，可以在ZGOUBI工具箱\[36\]中找到。

在任何情况下，具有最大偏移 $sqrt(() epsilon_Y / pi beta_Y ( s ) )$ 和 $sqrt(() epsilon_Z / pi beta_Z ( s ) )$ 的线性包络都需要近轴运动。

保留第一种方法，这里。在 FFAG 下设置 IL$=$2，以便在 ZGOUBI.plt 中逐步记录粒子数据。图 10.25 给出了 12 和 150 MeV 下束流穿过单元的轨迹图。

#fig("10.25", [穿过 FFAG 三重态单元的径向（左）和轴向（右）束流轨迹；顶行：12 MeV，底行：150 MeV。使用zpop获得的图表：菜单7； 1/1 打开ZGOUBI.plt； 2/\[8, 2\] 选择 Y（半径）与 X（方位角）\[或 2/\[8, 4\] 选择 Z（轴坐标）\]； 7 绘制], "figures/fig_10_24.jpg", width: 86%)

粒子轨迹由在径向和轴向平面上的小不变值（椭圆）上取得的初始坐标得出，即 $epsilon_Y / pi = epsilon_Z / pi = 0.1$ mm（表 10.9）。椭圆上初始坐标的定义使用关键字 OBJET\[KOBJ$=$8\]。椭圆参数$alpha_(Y thin Z)$、$beta_(Y thin Z)$取自之前练习的 TWISS 结果（表 10.8）。

#tabimg("10.9", [仿真输入数据文件：适当的OBJET，使用KOBJ$=$8，通过初始参考轨道坐标和库朗不变值定义束], "figures/tab_10_8.jpg", width: 90%)

请注意，相当大的初始不变量值（$0.1 pi$mm）导致两个运动轻微耦合（存在非零轴向运动），初始椭圆不变量在传播过程中并未严格保留，一些拖尾显示，请参见下一个问题。

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(b)], [多圈跟踪，相空间。],
  )
]

定义要跟踪的粒子的初始坐标，与前面的方法一样，使用关键字 OBJET\[KOBJ$=$8\]。然而，考虑到表 10.9 中的输入数据，

#eqblock($
upright("change  “30 30 1”  to  “1 1 1”")
$)

多圈跟踪表明，0.1 毫米的运动不变量足够大，以至于 (i) 它们因场非线性而扭曲（与近轴运动情况下的椭圆相比），以及 (ii) Y 和 Z 运动具有非线性耦合。如图 10.26 所示，它显示了在 $epsilon_Y / pi = epsilon_Z / pi = 0.1$ mm 椭圆和 $epsilon_Y / pi = epsilon_Z / pi = 1 thin mu$m 椭圆上获取初始坐标的两种情况下的相空间运动。在第一种情况下，运动不是椭圆形的，而在第二种情况下，近轴条件下，相空间肖像是椭圆形，没有可见的耦合（在两个平面上都是薄椭圆形）。

#fig("10.26", [多圈跟踪：径向（左）和轴向（右）相空间运动，在 FFAG 三联体单元的末端（漂移中间）观察到；顶行：12 MeV，底行：150 MeV。中心准椭圆运动为$epsilon_Y / pi = epsilon_Z / pi = 1 thin mu$m，外部运动（扭曲和耦合）为$epsilon_Y / pi = epsilon_Z / pi = 0.1$mm。使用zpop获得的图表：菜单7； 1/5 打开ZGOUBI.fai； 2/\[2, 3\] 选择 T 与 Y（或 2/\[4, 5\] 选择 P 与 Z）； 7 绘制], "figures/fig_10_25.jpg", width: 86%)

#exer("10.5", [FFAG 环中的加速循环，使用 RF 程序。])

加速。横向电子感应加速器阻尼

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(a)], [FFAG 环中的加速周期，使用 RF 程序。],
  )
]

典型的事先检查：最好首先通过生成和检查一些闭合轨道或一圈波束矩阵来验证用于加速的输入数据文件。表 10.10 给出了该目标的输入数据文件。表 10.11 给出了由此获得的 ZGOUBI.res 执行列表的摘录，它们显示了预期半径分别为 $Y_0 = 440.5$ cm (10 MeV) 和 $Y_0 = 526.9$ cm (200 MeV) 的周期轨道，以及预期束流矩阵（与表 10.8 相比）。

#tabimg("10.10", [模拟输入数据文件：检查加速设置的文件。该数据文件源自表 10.12 中的加速度输入文件，提供 10 MeV 和 200 MeV 的周期性矩阵计算，结合 OBJET\[KOBJ$=$5\]（以允许通过 MATRIX 进行计算）、FIT（查找轨道）和 REBELOTE（重复以获得额外动量）], "figures/tab_10_9.jpg", width: 90%)

经过这些初步检查，得出了 10 至 200 MeV 加速的输入数据文件集，表 10.12。请注意 INCLUDE 下的“12 \*”，表示 12 个单元格。该单元是一个两侧都有半漂移的偶极三重态，如表 10.4 所示，但要确保以下三个参数的值：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(i)], [IL 设置为 0，以禁止输出到 ZGOUBI.plt，因为这样可以节省计算时间 - 另一种可能性是使用 OPTIONS\[.plt 0\]],
    [(ii)], [积分步长设置为 $Delta s = 1$ cm，以确保 13,000 转加速周期内的精度],
    [(iii)], [FFAG 允许使用几种方法进行数值积分，表 10.4 中使用了 KIRD$=$0，而这里保留的方法（一个有趣的练习在于比较两种方法的结果）是 KIRD$=$2；结果在表 10.4 中，更改为（感叹号之外的注释无效）],
  )
]

#eqblock($
upright("0  2  !  Field computation analytic 2nd order (take KIRD = 2, 25 or 4 etc.)")
$)

#eqblock($
upright("2  10.  !  Field computation method: 3*3 flying grid, 2nd deg interpolation")
$)

结果是场和导数 \[33、第 1.2 节 和 1.2.1\] 使用$3 times 3$ 节点飞行网格技术计算（即“2”代表，“10”代表网格尺寸，取等于$Delta s / 10$），而在之前的练习中，给定KIRD$=$0，场和导数是根据（硬编码）分析表达式计算的 \[33，B 部分，FFAG\] \[35\]。

#tabimg("10.11", [输出文件：检查加速设置的文件。该表显示了 ZGOUBI.res 执行列表的摘录，遵循表 10.10 中的输入数据文件，即 10 MeV 的闭合轨道、矩阵和调谐（相对动量 D$=$0.2491，顶部）和 200 MeV（D$=$1.1689，底部）部分）。粒子 1 是用于计算传输矩阵的参考粒子，从中推导出束流矩阵], "figures/tab_10_10.jpg", width: 90%)

#tabimg("10.12", [模拟输入数据文件：使用 ZGOUBI.freqLaw.In RF 程序文件将质子从 10 MeV 加速到约 200 MeV。注意：在这种非线性场中，步长必须在厘米范围内才能实现多圈精度（确保将 INCLUDE 文件 SFFAGCell.inc，表 10.4 中的“1.”（cm）替换为“3.0079078598”）。注意：此文件及其所使用的所有 INCLUDE 文件均可在 ZGOUBI SourceForge 存储库中找到，网址为 https:\//SourceForge.net/p/ZGOUBI/code/HEAD/tree/branches/exemples/book/ZGOUBIMaterial/FFAG\_scaling/radialSectorTriplet\_KEK/accelerationCycle], "figures/tab_10_11.jpg", width: 90%)

设置加速度，现在：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [PARTICUL\[PROTON\]是必要的，因为使用了CAVITE：它允许将能量变化转化为刚性变化（ZGOUBI利用刚性推动颗粒），],
    [•], [SCALING\[IOPT$=$\-2\]，类似于“电源架”，通过从辅助文件 ZGOUBI.freqLaw.In 中读取 RF 程序，向 CAVITE 提供 RF 程序，如下所示，],
    [•], [CAVITE\[IOPT$=$6\] 按照预定义的 RF 程序在每次通过时增强粒子，],
    [•], [REBELOTE 将执行指针发送回输入数据文件的顶部，以进行多轮跟踪。匝数由峰值电压 $hat(V) = 40$ kV 和同步相位 $20^compose$（表 10.12）得出，$( 200 - 10 ) times 10^3 / [ 40 times sin ( 20^compose ) ] approx 13900$ 匝数涵盖 10 至 200 MeV 加速范围。],
  )
]

为简单起见，RF 程序在当前情况下仅限于 RF 频率的匝数依赖性（峰值电压和同步相位保持恒定）。详细阐述 ZGOUBI.freqLaw.In（本质上是两列：射频频率与匝数）需要以下步骤：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(i)], [搜索 10-200 MeV 范围内几十个能量的闭合轨道。相应的数据文件如表10.13所示。飞行时间源自路径长度和粒子速度，是轨道计算结果的一部分，因为 PARTICUL 提供了该目标所需的粒子数据。这就产生了射频频率的匝数依赖性，即$f_(upright("RF")) = h times f_(upright("rev")) = v / cal(C)$（此处为$h = 1$）。详细信息如下。请注意，在没有轨道缺陷或其他定制凸块的情况下，可以更简单地从理论轨道长度$cal(C) ( p ) = cal(C)_0 ( p / p_0 )^(frac(1, k + 1))$（式（10.8）；],
    [(ii)], [将这些转频数据以正确的格式存储在 ZGOUBI.freqLaw.In（表 10.14）中。 ZGOUBI.freqLaw.In 不需要包含每个回合，ZGOUBI 将从提供的值集中进行插值。],
  )
]

#tabimg("10.13", [仿真输入数据文件：在10-200 MeV范围内搜索几十个能量的闭合轨道，用于制作ZGOUBI.freqLaw.In RF程序文件], "figures/tab_10_12.jpg", width: 90%)

#tabimg("10.14", [RF程序文件ZGOUBI.freqLaw.In的顶部和底部部分，由ZGOUBI在使用CAVITE\[IOPT$=$6\]时读取。 ZGOUBI 实际上只需要匝数（第 1 列）和旋转时间（根据单元格上的累积飞行时间计算得出）（第 4 列）], "figures/tab_10_13.jpg", width: 90%)

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(b)], [横向运动。],
  )
]

加速度仿真文件如表10.12。纵向和横向运动样本如图 10.27 所示。在这些模拟中，积分步长为$Delta s = 1$ cm。以 KIRD$=$0 代替（参见上面的注释），其余所有不变，将导致边际差异。

#fig("10.27", [加速度从 10 到 200 MeV。顶行：在加速周期内，RF 相位（左）和相对动量（右）与匝数的函数关系。底行：垂直偏移（左）和垂直角度（右）。运动阻尼由式（10.22）给出，即Z阻尼$prop sqrt(R / p)$、P阻尼$prop 1 / sqrt(R p)$和归一化不变量$p epsilon_Z =$常数], "figures/fig_10_26.jpg", width: 86%)

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(c)], [跟踪粒子束。],
  )
]

此处使用 MCOBJET\[KOBJ$=$3\]，用随机横坐标填充初始高斯分布。 MCOBJET 中所需的周期光学函数取自 10.11 中的 10 MeV 束流矩阵，即表 $alpha_x = alpha_y = 0$、$beta_x = 0.7268$ m、$beta_x = 4.4988$ m。这产生

#codefig("figures/fig_10_27.jpg", width: 90%)

替换表 10.12 中的 OBJET。

#heading(level: 3, outlined: true, bookmarked: true)[10.4.2　RACCAM 质子治疗螺旋扇形 FFAG]

这一系列练习涉及图 10.10 中所示的 180 MeV 螺旋扇形质子治疗 FFAG 设计，以及使用 FFAG-SPI 进行的模拟。表 10.2 \[22, 26–28\] 给出了环及其单元偶极子的设计参数。细胞几何形状如图 10.28 所示，穿过一对细胞的轨道如图 10.29 所示。请注意偶极子两侧都存在场钳，这些可以通过在主偶极子附近添加狭窄的负场螺旋扇区来在 FFAG-SPI 中进行模拟 \[27\]。

#fig("10.28", [RACCAM 螺旋扇形偶极子和$2 pi / 10$ 单元的草图。 O 是环的中心，EFB 形成扇形角 A。请注意，参考轨道不是严格的圆形，沿着 $2 pi / N$ 弧上的轨迹，弯曲半径不是恒定的（恒定场线是 R 半径弧，以 O 为中心）。可以看到场夹（虚线）位于偶极子的两侧], "figures/fig_10_28.jpg", width: 86%)

#fig("10.29", [ZGOUBI 中 RACCAM FFAG 环的一对单元的模拟，包括一些轨道，使用关键字 FFAG-SPI。仿真包括偶极子两侧的场钳], "figures/fig_10_29.jpg", width: 86%)

#exer("10.6", [生成二维场地图。使用托斯卡。])

螺旋扇形偶极子中的场

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(a, b)], [生成 2D 场地图。使用托斯卡。],
  )
]

中面磁场可由式（10.15） 生成，几何和场数据取自表 10.2。这是 FFAG-SPI 场模型，此处用于生成沿轨迹的场。它基于第 10.2.2 节中描述的现场建模技术。输入数据文件给出并注释在表10.15中，具体可参考。

中平面场数据$B_Z ( R thin theta )|_(upright(Z = 0))$ 以 2D 均匀网格划分的形式排列，这是为了允许通过 TOSCA 或 POLARMES 关键字进行可能的处理。为了从粒子射线追踪生成场图，启动了一组 29 个轨迹，初始坐标为 $Y_0 thin T_0 thin Z_0 thin P_0$，相对动量为 $D = p / p_(upright("ref"))$，使用 OBJET\[KOBJ$=$1\] 定义：它们都有初始入射角$T_0 = 0$，垂直于包含磁体的$A T = 45.83662^compose$角扇区，而初始半径$Y_0$在有用场区域上均匀分布，即

#eqblock($
Y_0 : r_1 arrow.r r_29 thin upright("step") Delta r #h(2em) upright("with") r_1 = 282 thin upright("cm") thin r_29 = thin 340 thin upright("cm") thin Delta r = 1 thin upright("cm")
$)

轴向运动取零，$Z_0 = 0$ 和 $P_0 = 0$。对于每个粒子，使用 OPTIONS\[CONSTY ON\] 强制运动在整个偶极子中保持恒定半径 $r i n { r_1 thin r_29 }$。积分步长为 $Delta s = 3.46$ cm，共 81 步

#eqblock($
theta : theta_1 arrow.r theta_81 thin upright("step") Delta theta = Delta s / R_0 thin thin #h(2em) upright("with") theta_1 = 0 thin theta_81 = A T thin Delta theta = 0.572906^compose
$)

，半径为 $R_0 = 346.031$ cm，扇形开口为 $A T = 45.83662^compose$。 AT 包括超出周期的 $36^compose$ 角范围的额外范围，以避免切断场尾部。在此过程中，FFAG-SPI KPOS 参数的角度 TE 和 TS 用于重新建立$36^compose$ 周期性。这会在$N_r times N_theta = 29 times 81$节点二维网格划分上生成中平面场$B_Z ( R thin theta )$，如图10.30所示。请注意，如果需要 3D 地图，则可以在 OBJET 中添加 $Z_0$ 采样，因为 CONSTY 还会强制 Z 为其初始值 $Z_0$。

#tabimg("10.15", [仿真输入数据文件 RACCAMCell.inc：RACCAM $36^compose$ 单元，由螺旋扇形偶极子组成。 FFAG-SPI 关键字允许在 AT 角扇区中定义最多 5 个独立偶极子；在本例中仅定义了一个，以便在单个偶极子中生成场（注意：由于 FFAG-SPI 可以容纳 5 个偶极子，因此可以通过在主偶极子的每一侧添加反向场窄扇区来模拟场钳）。 OPTIONS\[CONSTY ON\] 允许通过光线跟踪一组具有恒定半径的轨迹来生成场图。当前文件还定义了序列段\#S\_RACCAMCell 到\#E\_RACCAMCell，以供后续练习中的 INCLUDE 使用], "figures/tab_10_14.jpg", width: 90%)

#fig("10.30", [使用 FFAG-SPI 理论模型：实验室框架中 RACCAM 螺旋扇形偶极子中的中面磁场（$X = R cos theta$ 和 $Y = R sin theta$）。网格划分几何结构是通过对 29 个粒子进行射线追踪而获得的，这些粒子被迫在半径上均匀分布的圆形轨迹上，并具有恒定的角积分步长。 FFAG-SPI采用式（10.15）的螺旋扇形解析场模型], "figures/fig_10_30.jpg", width: 86%)

使用 TOSCA。

格式化 TOSCA\[$I Z > 1 thin thin M O D = 25$\] 的场图，并使用后者进行光线跟踪，留给读者。#footnote[请注意，作为导引，各种 TOSCA 模拟以及各种类型的数据格式（IZ、MOD 和 MOD2 选项）可以在 ZGOUBI SourceForge 存储库 https:\//SourceForge.net/p/ZGOUBI/code/HEAD/tree/branches/exemples/KEYWORDS/TOSCA/ 文件夹中找到。]; \[33，TOSCA\] 中的专用表解释了选择 \[$I Z > 1 thin thin M O D = 25$\]，以及极场图网格情况下可用的其他选项。另请参阅练习 3.1, 4.1 获取导引。

处理了类似的问题，提供了其输入数据文件和场映射，在ZGOUBI SourceForge存储库中，位于

https:\//SourceForge.net/p/ZGOUBI/code/HEAD/tree/branches/exemples/FFAG/KEK150MeV/OPERAMapModel

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(c)], [将模型移至 CYCLOTRON。],
  )
]

这个练习留给读者。参见练习 4.6和ZGOUBI用户指南\[33，参见CYCLOTRON\] 来完成这个模拟。

CYCLOTRON 模拟可以在 ZGOUBI SourceForge 存储库中找到，输入数据文件可用，位于

https:\//SourceForge.net/p/ZGOUBI/code/HEAD/tree/branches/exemples/cyclotron/PSI/usingCYCLOTRON。

#tabimg("10.16", [模拟输入数据文件：找到一组不同动量的闭合轨道。 INCLUDE 是表 10.15 中的 FFAG-SPI 螺旋偶极子段，位于 LABEL1 $\# S \_ R A C C A M C e l l$ 和 $\# E \_ R A C C A M C e l l$ 内。 REBELOTE do-loop 完成后，SYSTEM 将在临时文件夹 ./tempo 中启动后续的 ZGOUBI 作业，plotOrbits.dat], "figures/tab_10_15.jpg", width: 85.6%)

#exer("10.7", [周期轨道。])

轨道，扇形

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(a)], [周期轨道。],
  )
]

表 10.16 中的输入数据文件将为尽可能多的不同动量（REBELOTE 重复该序列）产生 10 个闭合轨道（由 FIT 逐一找到），范围在（相对于 $p_(upright("ref")) = 608.422$ MeV/c，180 MeV 质子）$p / p_(upright("ref")) = 0.2768526 : 1$ (15–180)兆伏）。对于每个闭合轨道，坐标存储在 Orbits.fai 文件中（在 MARKER 处，在 FIT 之后，在 REBELOTE 重复之前，在 MARKER 处使用 LABEL1$=$afterFIT）。

输入数据文件以 SYSTEM 命令结尾，一旦 ZGOUBI 完成查找/存储周期轨道，就会启动后续计算（“cd tempo; ./ZGOUBI -inplotOrbits.dat”命令），该计算执行以下操作：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [首先，从orbits.fai读取周期轨道坐标，],
    [•], [将它们推过磁铁，并将轨迹记录在ZGOUBI.plt中（FFAG下IL$=$2的效果）以进行进一步的后处理或绘图。],
  )
]

SYSTEM 下接下来的两个 gnuplot 命令启动绘图，结果如图 10.31 所示。

围绕环的轨道图可以从之前的射线追踪中获得，例如使用 gnuplot 中的循环以 $36^compose$ 为步长增加极角，从 ZGOUBI.plt 读取整个单元格的粒子数据；如图10.32所示。

#fig("10.31", [穿过 RACCAM FFAG 螺旋扇形偶极子的周期性轨道和场。左：FFAG-SPI 模拟中轨道扇形穿过 AT$=$45.83$""^compose$ 弧度范围（一个单元为 36$""^compose$），不同质子能量范围为 15–180 MeV。右：沿着这些轨道经历的场，随着能量的增加而增加], "figures/fig_10_31.jpg", width: 86%)

#fig("10.32", [围绕 10 单元螺旋扇形 RACCAM 环的 15 个闭合轨道，范围为 15 至 180 MeV], "figures/fig_10_32.jpg", width: 86%)

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(b)], [轨道的同位旋转。],
  )
]

轨道扇形在图 10.31 和 10.32 中很明显。可以从 ZGOUBI.plt 中提取逐步值，并显示扇形 $delta R / R$ 在 % 范围内。闭合轨道图案的旋转在图 10.31 和 10.32 中也很明显；旋转角度的半径依赖性满足式（10.14）。后者的预期值可以根据 ZGOUBI.plt 的闭合轨道数据进行检查。

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(c)], [图10.33比较了平均轨道半径$R = cal(C) / 2 pi$的数值与理论(式（10.8）值)，两者吻合良好。],
  )
]

#fig("10.33", [平均闭轨道半径$R = cal(C) / 2 pi$ 对相对动量的依赖性。标记来自一圈射线追踪。实线来自理论，用于比较，在对 $k = 5$（表 10.2）采用式（10.8）和参考动量$p_(upright("ref")) = 608.422$ MeV/c（180 MeV，半径$R_0 = 3.46031$ m）之后。它们的不同之处在于 $approx 1 %$], "figures/fig_10_33.jpg", width: 86%)

#exer("10.8", [曲调的动量依赖性。])

零色品

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(a)], [曲调的动量依赖性。],
  )
]

表 10.17 中的输入数据文件计算一系列不同动量的单元$[ T_(i j) ] ( p )$ 的动量相关传输矩阵。

#tabimg("10.17", [模拟输入数据文件：计算一系列动量的单元一阶传输矩阵。在矩阵计算之前，通过 FIT 或 FIT2 找到闭合轨道。 INCLUDE 是表 10.15 中的 FFAG-SPI 螺旋偶极子段，位于 LABEL1 $\# S \_ R A C C A M C e l l$ 和 $\# E \_ R A C C A M C e l l$ 内], "figures/tab_10_16.jpg", width: 90%)

#fig("10.34", [径向 ($nu_R$) 和轴向 ($nu_Z$) 调谐，作为相对动量的函数（$p / p_(upright("ref")) = 1$ 对于 180 MeV）。惩罚值（分散的方块，右侧垂直刻度）监控 FIT 运行，它们必须很小才能确认 FIT 的收敛。左：随着半径缓慢增加间隙高度（从而增加边缘范围）的情况：$g ( R ) = g_0 (R_0 / R)^(- 0.52)$。右：间隙高度随半径线性增加（因此条纹范围线性增加）的情况：$g ( R ) = g_0 (R / R_0)$，$nu_Z$ 现在是常数], "figures/fig_10_34.jpg", width: 86%)

OBJET\[KOBJ$=$5\] 通过 MATRIX 定义了一组具有适当初始坐标的 13 个粒子，用于矩阵计算。在矩阵计算之前，通过 FIT 找到动量相关的闭合轨道。 REBELOTE 改变 OBJET 中的相对动量 D，并重复该过程。 MATRIX\[PRINT\]将传输系数与从周期性假设（通过MATRIX\[IFOC$=$10+1 period\]指定）获得的波束矩阵和调谐一起记录到ZGOUBI.MATRIX.out，即从识别（第 14.5.2 节）

#eqblock($
[ T_(i j) ] = I thin cos mu + J thin sin mu
$)

然后读取并绘制这些数据（图 10.34）。径向调谐 $nu_R$ 是恒定的（除了朝向较低动量的轻微凹陷，其中偶极子宽度由于螺旋形状而减小），正如标度定律所产生的零色品所预期的那样（动量无关指数，式（10.3）。轴向调谐$nu_Z$的情况并非如此。

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(b)], [轴向调整的 R 依赖性。],
  )
]

轴向调谐随动量的变化，如（a）中观察到的，是由于边缘场范围随半径增加得不够快。实际上，当前螺旋扇形模型中的间隙形状指数为$kappa = - 0.52$（参见表 10.15 中的模拟输入数据文件），在 FFAG-SPI 建模中产生间隙高度

#eqblock($
g ( R ) = g_0 (R_0 / R)^(- 0.52)
$)

而恒定楔角聚焦要求边缘场范围与 R 成正比，即 $kappa = - 1$，产生

#eqblock($
g ( R ) = g_0 (R / R_0)
$)

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(c)], [恒定轴向调整。],
  )
]

如果间隙高度与 R \[22, 26\] 成正比，则轴向调谐恒定。通过改变FFAG-SPI关键字输入数据列表（表10.15）中的相关行来获得仿真，即

#eqblock($
upright("change  “8.95 -0.52 ! EFB [etc.]”  to  “8.95 -1. ! EFB [etc.]”")
$)

在 2 个 EFB。对于这个 $g ( R ) prop R$ 间隙形状，所得的曲调如图 10.34 所示。

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(d)], [动量压缩和过渡 $gamma_(t r)$],
  )
]

TWISS 关键字与 OBJET\[KOBJ$=$5\] 同时使用，计算包括色品在内的各种一阶和二阶光学参数。 MATRIX\[IORD$=$2, IFOC$=$11\] 也可以与 OBJET\[KOBJ$=$6\] 同时使用。表 10.18 给出了典型的输入文件。结果如表 10.19 所示。

动量压缩预计满足$alpha = frac(Delta cal(C), cal(C)) / frac(Delta p, p) = 1 / ( 1 + k )$。在当前设计$k = 5$中，产生$alpha = 0.1666$。这种近似在高能量下是可以接受的，计算出$alpha = 0.1666$（表10.19），相当接近$1 / ( 1 + k )$，但是在低能下数值积分产生$alpha = 0.60$则不可接受。这种差异可能是由于较小轨道半径（与边缘场范围相比磁体较短）处较大的颤振造成的，进一步的研究留给读者。

#tabimg("10.18", [仿真输入数据文件：TWISS 命令，获取周期束流矩阵、动量压缩、色品等。OBJET 下的初始参考坐标为 15 MeV。 TWISS 分 3 个阶段进行：首先计算动量粒子的音调，然后计算 $plus.minus delta p / p$ 非动量粒子；在每个阶段，FIT 确保参考粒子（11 组中的第一个粒子）位于闭合轨道上。 INCLUDE 使用表 10.15 中定义的 \#S\_RACCAMCell 到 \#E\_RACCAMCell 段], "figures/tab_10_17.jpg", width: 90%)

#tabimg("10.19", [ZGOUBI.res 执行列表中 TWISS 计算的结果，包括束流矩阵、曲调、动量压缩因子和近零色品], "figures/tab_10_18.jpg", width: 90%)

#exer("10.9", [束流包络，光学功能])

束流包络可以通过单粒子射线追踪数十次穿过单元来获得。表 10.20 给出了一个合适的数据文件，它使用 OBJET\[KOBJ$=$2\] 来定义粒子。

多圈射线追踪结果如图 10.35 所示，其中还显示了横向粒子偏移的平方，归一化为运动不变量，以产生贝塔函数振幅，即 $beta_Y = Y^2 / epsilon_Y / pi$ 和 $beta_Z = Z^2 / epsilon_Z / pi$。

获得整个单元的光学函数的另一种技术是从原点传输束流矩阵 ($s_0$)

#eqblock($
sigma ( s ) = T ( s arrow.l s_0 ) thin sigma ( s_0 ) thin tilde(T) ( s arrow.l s_0 )
$)

传输矩阵$T ( s arrow.l s_0 )$可以在射线追踪过程中从ZGOUBI.plt中存储的粒子坐标逐步计算出来。 ZGOUBI 工具箱中的一个工具 betaFromPlt \[36\] 就可以做到这一点，它需要使用 13 粒子 OBJET\[KOBJ$=$5\]，并使用 FFAG-SPI\[IL$=$2\] 或等效的 OPTIONS\[.plt 2\] 在 ZGOUBI.plt 中记录逐步粒子数据。这个方法在其他各种练习中都有使用，可以参考。

#tabimg("10.20", [模拟输入数据文件：射线追踪两个具有不同动量的粒子穿过一个单元，超过 110 次。初始径向和轴向坐标取于 $epsilon_(Y thin Z) / pi = 10^(- 8)$ m 不变量。 INCLUDE 使用表 10.15 中定义的段 \[\#S\_RACCAMCell:\#E\_RACCAMCell\]], "figures/tab_10_19.jpg", width: 90%)

#fig("10.35", [左：两个粒子的轴向偏移 Z(s)，一个为 15 MeV，另一个为 180 MeV，超过 110 个穿过 45.83$""^compose$ 弧（FFAG-SPI 中场区域 AT 的范围，而周期为 36$""^compose$）。两个粒子均采用轴向不变量 $epsilon_Z / pi = 10^(- 8)$ m。该多通道图生成束流包络：粒子偏移的极值。右：$Z ( s )^2 / epsilon_Z$的图表，其极值代表贝塔函数幅度$beta_Z ( s )$。使用zpop获得的图表，左：菜单7； 1/1 打开ZGOUBI.plt； 2/\[8,4\] 选择 Z 与 X（方位角）； 7 绘图；右：菜单7：3/14 将轴坐标更改为$Z^2 "/"$constant], "figures/fig_10_35.jpg", width: 86%)

#exer("10.10", [周期稳定域])

调谐图中的稳定域以及相应的 $( k thin zeta )$ 域是通过针对某些任意动量执行的 $( k thin zeta )$ 扫描获得的，例如注入和顶部能量之间的中间。使用与表 10.17 类似的模拟输入数据文件。流程如下：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(1)], [FIT 和 MATRIX 序列找到闭合轨道和相关调谐，],
    [(2)], [REBELOTE 然后改变 k 并重复 FIT & MATRIX 序列 (1)，],
    [(3)], [产生一系列$( nu_R thin nu_Z )$对，对应于固定螺旋角$zeta$的一系列$( k thin zeta )$对。],
  )
]

对于一系列 $zeta$ 值重复此 (1)–(3) 序列 — 外部程序可用于在 $zeta$ 上执行该迭代。

得到$( k thin zeta )$ 和$( nu_R thin nu_Z )$ 稳定性图，如图 10.36 所示。相关性主要是$nu_R$随k增加以及$nu_Z$随$zeta$增加，然而这两个量并未完全解耦，增加k（分别为$zeta$）对$nu_Z$（分别为$nu_R$）。

#fig("10.36", [k 和$zeta$ 的扫描。左：$( k thin zeta )$稳定域，右：对应的$( nu_R thin nu_Z )$稳定域。在这两个图中，都显示了一个特定的工作点$( k thin zeta ) = ( 4.415 thin 50.36 )$以供说明（与这些练习中的工作点$( k thin zeta ) = ( 5 thin 53.7 )$不同）。这次扫描还使用了矩阵代码，结果明显不同，此处显示它们以供比较], "figures/fig_10_36.jpg", width: 86%)

#exer("10.11", [运动稳定性极限])

表10.21中的输入数据文件可用于：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [射线追踪（即，对于\[15 MeV，180 MeV\]中获取的特定能量），],
    [•], [REBELOTE 执行多圈射线追踪。],
  )
]

然后将初始坐标（径向稳定极限为$Y_0$，轴向为$Z_0$），直至稳定极限。 ZGOUBI 工具箱中提供的外部程序 searchStabLim 可以用于此目的 \[37\]。

这将产生如图 10.12 所示的水平和垂直相空间肖像。

#tabimg("10.21", [模拟输入数据文件：跟踪一个粒子，1000 圈。向上推 $Y_0$ 可找到稳定性极限。如果需要，使用完整的环（10 个单元）可以引入非系统错误（例如，使用 ERRORS 关键字的随机场或定位错误）。如果仅对系统误差或非线性感兴趣，则使用单个单元], "figures/tab_10_20.jpg", width: 90%)

#exer("10.12", [动态孔径扫描])

DA 扫描是通过重复之前的（练习 10.11）稳定性极限搜索获得的：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [首先，求在准零轴向不变条件下稳定水平运动的最大径向范围$[ x_(upright("min")) thin x_(upright("max")) ]$，],
    [•], [其次，寻找不同值$x i n [ x_(upright("min")) thin x_(upright("max")) ]$ 下的最大稳定轴向振幅。],
  )
]

ZGOUBI 工具箱中可用的外部程序 searchDA \[38\] 可以做到这一点。练习结果如图 10.37 所示。

#fig("10.37", [(Y,Z) 空间中的动态孔径，分别为 15、57 和 180 MeV。这里的原点 x $=$ 0 位于关注动量的闭合轨道上], "figures/fig_10_37.jpg", width: 86%)

#exer("10.13", [加速度，横向 Betatron 阻尼])

径向FFAG也解决了类似的问题，除了下面的导引之外，还可以参考（练习 10.5）。

设置加速度需要满足以下条件：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [PARTICUL\[PROTON\]是必要的，因为使用了CAVITE：它允许将能量变化转化为刚性变化（ZGOUBI利用刚性推动颗粒），],
    [•], [SCALING\[IOPT$=$\-2\] 向 CAVITE 提供 RF 程序（通过从外部文件 ZGOUBI.freqLaw.In 读取），],
    [•], [CAVITE\[IOPT$=$6\] 按照预定义的 RF 程序在每次通过时增强粒子，],
    [•], [REBELOTE do-loop 将执行指针发送回输入数据文件的顶部，以进行多圈跟踪。由恒定峰值电压$hat(V) = 20$kV和同步相位$phi.alt_s = 30^compose$可以得到每转10kV的加速率，这决定了15$arrow.r$180MeV周期的通过次数，即$( 180 - 15 ) / 0.01 = 16500$，因此重复次数REBELOTE\[NPASS$=$16499\],],
    [•], [FAISTORE\[FNAME$=$ZGOUBI.fai, IP$=$1\] 每回合将逐回合粒子数据存储在 ZGOUBI.fai 中。],
  )
]

为简单起见，RF 程序可能仅限于 RF 频率的匝数依赖性（峰值电压和同步相位保持恒定）。详细阐述ZGOUBI.freqLaw.In（这里本质上是确定旋转周期与圈数）需要以下步骤（也可以参考练习 10.5，参见表10.14中的ZGOUBI.freqLaw.In文件格式和示例内容）：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(i)], [搜索 15 到 180 MeV 范围内几十个能量的闭合轨道。飞行时间源自路径长度和粒子速度，是轨道计算结果的一部分，因为 PARTICUL 提供了该目标所需的粒子数据。这就产生了旋转周期的匝数依赖性，即$f_(upright("RF")) = h times f_(upright("rev")) = v / cal(C)$（假设射频谐波$upright("h") = 1$）。请注意，在没有轨道缺陷或其他特制颠簸的情况下，可以从理论轨道长度$cal(C) ( p ) = cal(C)_0 ( p / p_0 )^(frac(1, k + 1))$（式（10.8）；],
    [(ii)], [在 ZGOUBI.freqLaw.In 中重新写入这些飞行时间数据，并正确格式化（参见表 10.14）。请注意，ZGOUBI.freqLaw.In 不需要包含所有匝数，ZGOUBI 将进行插值。],
  )
]

生成的径向和轴向相空间如图 10.38 所示。电子感应加速器阻尼满足式（10.22）、10.23。几何标度的同位旋转在轴向相空间图中很明显。

#fig("10.38", [加速度从 15 到 180 MeV。径向和轴向相空间。使用zpop获得的图表：菜单7； 1/5 打开ZGOUBI.fai； 2/\[2, 3\] 选择 T（角度）与 Y（半径）\[或 2/\[4, 5\]，选择 P 与 Z\]； 7 绘制], "figures/fig_10_38.jpg", width: 86%)

#heading(level: 3, outlined: true, bookmarked: true)[10.4.3　FFAG 加速方法]

在以下三个练习中，解答基于 第 10.3.1 节 练习系列中制定的输入数据文件，并进行了细微的调整。关于梁加速，使用作为练习 10.5、10.13的一部分开发的输入数据文件。

#exer("10.14", [混合加速FFAG，标度！练习！加速！混合电子感应加速器/同步])

请参阅\[29, 30\]，其中可以找到有关工作假设和部分结果（包括数值模拟）的所有必要细节。

练习 11.1\-c 也可以用作导引，它模拟线性 FFAG 环 EMMA 中的蛇形加速度。

#exer("10.15", [铲斗加速FFAG，标度！练习！加速！桶])

请参阅\[39\]，其中可以找到有关工作假设和部分结果（包括数值模拟）的所有必要细节。

关于飞行衰变方法和结果，请参考第 12.3.3 节、12.3.4中的练习。

#exer("10.16", [蛇形加速FFAG，标度！练习！加速！蛇纹石])

请参阅\[40, 41\]，其中可以找到有关工作假设和部分结果（包括数值模拟）的所有必要细节。

#block(width: 100%, above: 0.8em, below: 0.4em)[
  #set par(first-line-indent: 0pt, leading: 0.7em)
  #set text(size: 7.9pt, fill: luma(108))
  开放获取 本章根据知识共享署名 4.0 国际许可证 (http:\//creativecommons.org/licenses/by/4.0/) 的条款获得许可，该许可证允许以任何媒介或格式使用、共享、改编、分发和复制，只要您对原作者和来源给予适当的认可，提供知识共享许可证的链接并表明是否进行了更改。除非材料的出处另有说明，本章中的图像或其他第三方材料均包含在本章的知识共享许可中。如果材料未包含在本章的知识共享许可中，并且您的预期用途不受法律法规允许或超出了允许的用途，则您将需要直接获得版权所有者的许可。
]

#heading(level: 2, outlined: true, bookmarked: true)[参考文献]

#bibitem("1", [F.T. Cole, O Camelot, a Memoir of the MURA Years. Cyclotron Conference, East Lansing, USA, May 13–17, 2001. https:\//accelconf.web.cern.ch/accelconf/c01/cyc2001/extra/Cole.pdf])

#bibitem("2", [A.A. Kolomensky, et al., Some questions of the theory of cyclic accelerators. Ed. AN SSR, 1955, p. 7, PTE, No 2, 26 (1956)])

#bibitem("3", [K.R. Symon et al., Fixed-field alternating-gradient particle accelerators. Phys. Rev. 103, 1837 (1956)ADShttps:\//doi.org/10.1103/PhysRev.103.1837])

#bibitem("4", [T. Ohkawa, Two-beam fixed field alternating gradient accelerator. Rev. Sci. Instrum. 29, 108 (1958); A concept presented at a meeting of the Physical Society of Japan in 1953 (1967)])

#bibitem("5", [K.R. Symon, MURA days, in Proceedings of the 2003 Particle Accelerator Conference. https:\//accelconf.web.cern.ch/p03/PAPERS/WOPA003.PDF Figs. 10.1 and 10.9: Copyrights under license CC-BY-3.0, https:\//creativecommons.org/licenses/by/3.0; no change to the material])

#bibitem("6", [L. Jones, F. Mills, A. Sessler, K. Symon, D. Young, Innovation Was Not Enough; A History of the Midwestern University Research Association (MURA) (World Scientific, 2010)])

#bibitem("7", [Y. Mori, Developments of FFAG accelerator, in 17th International Conference on Cyclotrons and Their Applications 2004, Tokyo (Japan), 18–22 October 2004. https:\//www.osti.gov/etdeweb/biblio/20676358])

#bibitem("8", [M. Craddock, The rebirth of the FFAG. CERN Courrier (27 July 2004). https:\//cerncourier.com/a/the-rebirth-of-the-ffag/])

#bibitem("9", [J. Collot, The rise of the FFAG. CERN Courrier (19 August 2008). https:\//cerncourier.com/a/the-rise-of-the-ffag/])

#bibitem("10", [S. Machida, Muon (FFAG) accelerators. THYAB01 talk; PAC 2007 Accelerator Conference, June 25–29, 2007, Albuquerque, NM, USA. https:\//accelconf.web.cern.ch/p07/TALKS/THYAB01\_TALK.PDF. Figures 10.2, 10.6: Copyrights under license CC-BY-3.0, https:\//creativecommons.org/licenses/by/3.0; no change to the material])

#bibitem("11", [Y. Ishi, Status of KURRI facility, in Proceedings of the FFAG 2016 Workshop, Imperial College, London (2016). https:\//indico.cern.ch/event/543264/contributions/2295846/attachments/1333675/2005286/FFAG16\_LONDON\_ishi.pdf])

#bibitem("12", [C.H. Pyeon et al., First injection of spallation neutrons generated by high-energy protons into the Kyoto University critical assembly. J. Nucl. Sci. Technol. 46, 1091 (2009)https:\//doi.org/10.1080/18811248.2009.9711620])

#bibitem("13", [F. Méot, A multiple-room, continuous beam delivery, hadron-therapy installation. Phys. Procedia 66, 361–369 (2015). https:\//www.sciencedirect.com/science/article/pii/S1875389215001984])

#bibitem("14", [E. Yamakawa, et al., High intensity proton FFAG ring with serpentine acceleration for ADS, in MOP209 Proceedings of HB2012, Beijing, China. https:\//accelconf.web.cern.ch/HB2012/papers/mop209.pdf])

#bibitem("15", [E. Yamakawa et al., Serpentine acceleration in zero-chromatic FFAG accelerators. Nucl. Instrum. Methods Phys. Res., Sect. A 716(11), 46–53 (2013). (July)ADShttps:\//doi.org/10.1016/j.nima.2013.03.061])

#bibitem("16", [T. Planche, et al., New approaches to Muon acceleration with zero-chromatic FFAGs, in THPD093, Proceedings of IPAC’10, Kyoto, Japan (2010). http:\//accelconf.web.cern.ch/AccelConf/IPAC10/papers/thpd093.pdf])

#bibitem("17", [Y. Mori, et al., Multi-beam acceleration in FFAG synchrotron, in Proceedings of the PAC 2001 Accelerator Conference, pp. 588–590 (2001). http:\//accelconf.web.cern.ch/AccelConf/p01/PAPERS/ROPA010.PDF])

#bibitem("18", [A. Sato, et al., FFAG as phase rotator for the PRISM project, in Proceedings of the EPAC 2004 Accelerator Conference, pp. 713–715 (2004). http:\//accelconf.web.cern.ch/AccelConf/e04/PAPERS/MOPLT070.PDF])

#bibitem("19", [M. Haj Tahar, F. Méot, Tune compensation in nearly scaling fixed field alternating gradient accelerators. Phys. Rev. Accel. Beams 23, 054003 (2020). https:\//journals.aps.org/prab/abstract/10.1103/PhysRevAccelBeams.23.054003])

#bibitem("20", [K. Okabe, et al., Development of H- injection of proton-FFAG at Kurri, in THPEB009 Proceedings of IPAC’10, Kyoto, Japan. https:\//accelconf.web.cern.ch/IPAC10/papers/thpeb009.pdf Fig. 5.1: Copyrights under license CC-BY-3.0, https:\//creativecommons.org/licenses/by/3.0; the photo has been trimmed to mostly leave the 2.5 MeV injector])

#bibitem("21", [D. Neuvéglise, F. Méot, An alternative design for the RACCAM magnet with distributed conductor, in FR5REP095, Proceedings of the PAC09 Conference, pp. 5002–5004, Vancouver, BC, Canada (2009). https:\//accelconf.web.cern.ch/PAC2009/papers/fr5rep095.pdf])

#bibitem("22", [T. Planche et al., Design of a prototype gap shaping spiral dipole for a variable energy proton therapy FFAG. NIMA 604, 435–442 (2009)ADShttps:\//doi.org/10.1016/j.nima.2009.02.026])

#bibitem("23", [M. Aiba, et al., Development of 150-MeV FFAG at KEK, in FFAG03 Workshop, KEK, Japan, July 7–12, 2003. https:\//ffag.pp.rl.ac.uk/FFAG/FFAG03\_HP/index.html])

#bibitem("24", [M. Aiba, F. Méot, Determination of KEK 150 MeV FFAG parameters from ray-tracing in TOSCA field maps, CERN-NUFACT-NOTE-140; CARE-Note-2004-030-BENE; CEA-DAPNIA-2004-188-2004. http:\//cds.cern.ch/record/806545/files/note-2004-030-BENE.pdf])

#bibitem("25", [M. Aiba, Tracking study for FFAG, in FFAG Accelerator Workshop; FFAG02, KEK, Tsukuba February 13–15, 2002. https:\//ffag.pp.rl.ac.uk/FFAG/FFAG02\_HP/2002\_02\_13/20020213\_M.Aiba.pdf])

#bibitem("26", [S. Antoine et al., Principle design of a proton therapy, rapid-cycling, variable energy spiral FFAG. NIM A 602, 293–305 (2009)ADShttps:\//doi.org/10.1016/j.nima.2009.01.025])

#bibitem("27", [J. Fourrier, F. Martinache, F. Méot, J. Pasternak, Spiral FFAG lattice design tools, application to 6-D tracking in a proton-therapy class lattice. NIM A 589, 133–142 (2008)ADShttps:\//doi.org/10.1016/j.nima.2008.01.082])

#bibitem("28", [F. Méot, RACCAM: a status including magnet prototyping and magnetic measurements, in International conference on FFAGs, Fermilab, 21–25 September 2009. https:\//indico.fnal.gov/event/2672/contributions/77834/attachments/48652/58457/FMeot1-090921.pdf])

#bibitem("29", [H. Tanaka, Feasibility study of hybrid accelerator and superconducting FFAG, in FFAG04 Accelerator Workshop, KEK, Tsukuba (October 13–16, 2004). http:\//130.246.92.181/FFAG/FFAG04\_HP/index.html])

#bibitem("30", [H. Tanaka, et al., Hybrid accelerator using an FFAG injection scheme, in Cyclotrons 2004 Conference, Tokyo, Japan (October 18–22, 2004). http:\//accelconf.web.cern.ch/AccelConf/c04/data/CYC2004\_papers/19C6.pdf])

#bibitem("31", [M. Haj Tahar, High Power Ring Methods and Accelerator Driven Subcritical Reactor Application. Ph.D. thesis dissertation, BNL and University Grenoble-Alpes (January 2017). https:\//www.bnl.gov/isd/documents/94721.pdf. https:\//www.osti.gov/biblio/1351800])

#bibitem("32", [E. Yamakawa, et al., Serpentine acceleration in scaling FFAG, in Proceedings of FFAG12 workshop, Osaka, 2012. https:\//indico.cern.ch/event/194713/contributions/1473080/attachments/282693/395230/FFAG12Slides.pdf Additional details in: https:\//repository.kulib.kyoto-u.ac.jp/dspace/bitstream/2433/174929/2/D\_Yamakawa\_Emi.pdf])

#bibitem("33", [F. Méot, Zgoubi Users’ Guide. https:\//www.osti.gov/biblio/1062013-zgoubi-users-guide. An up-to-date version of the guide can be found at: https:\//sourceforge.net/p/zgoubi/code/HEAD/tree/trunk/guide/Zgoubi.pdf])

#bibitem("34", [F. Lemuet, Collection and Muon Acceleration in the Neutrino Factory Project. Ph.D. Thesis dissertation, CEA and CERN, Paris-Saclay University, April 2007. https:\//inis.iaea.org/collection/NCLCollectionStore/\_Public/42/013/42013892.pdf])

#bibitem("35", [F. Méot, F. Lemuet, Developments in the ray-tracing code Zgoubi for 6-D multiturn tracking in FFAG rings. NIM A 547, 638–651 (2005)ADShttps:\//doi.org/10.1016/j.nima.2005.03.156])

#bibitem("36", [From Zgoubi toolbox, part of the sourceforge package: a Fortran tool to compute optical functions from a zgoubi.plt output file, and some related gnuplot scripts: https:\//sourceforge.net/p/zgoubi/code/HEAD/tree/trunk/toolbox/betaFromPlt/])

#bibitem("37", [From Zgoubi toolbox, part of the sourceforge package: a Fortran tool to perform a dynamic aperture scan, and some related gnuplot scripts: https:\//sourceforge.net/p/zgoubi/code/HEAD/tree/trunk/toolbox/searchStabLim/])

#bibitem("38", [From Zgoubi toolbox, part of the sourceforge package: a Fortran tool to perform a dynamic aperture scan, and some related gnuplot scripts: https:\//sourceforge.net/p/zgoubi/code/HEAD/tree/trunk/toolbox/searchDA/])

#bibitem("39", [T. Planche, et al., New approaches to muon acceleration with zero-chromatic FFAGs, in THPD093, Proceedings of IPAC’10, Kyoto, Japan (2010). http:\//accelconf.web.cern.ch/AccelConf/IPAC10/papers/thpd093.pdf])

#bibitem("40", [E. Yamakawa, Serpentine acceleration in zero-chromatic FFAG with long straight section, in International Workshop on FFAG Accelerator (FFAG’10), Kyoto University Research Reactor Institute, Osaka, Japan (28–31 October 2010). http:\//130.246.92.181/FFAG/FFAG10\_HP/slides/Sat/Sat14Yamakawa.pdf])

#bibitem("41", [E. Yamakawa et al., Serpentine acceleration in zero-chromatic FFAG accelerators. Nucl. Instrum. Methods Phys. Res., Sect. A 716(11), 46–53 (2013). (July)ADShttps:\//doi.org/10.1016/j.nima.2013.03.061])

请注意，作为导引，各种 TOSCA 模拟以及各种类型的数据格式（IZ、MOD 和 MOD2 选项）可以在 ZGOUBI SourceForge 存储库 https:\//SourceForge.net/p/ZGOUBI/code/HEAD/tree/branches/exemples/KEYWORDS/TOSCA/ 文件夹中找到。
