#import "../template.typ": *

#heading(level: 1, outlined: true, bookmarked: true)[第 12 章　束流线]

#abstract-box[
  #text(weight: "bold", fill: accent)[摘要]　本章介绍束流传输和束流线操作。它提供了模拟练习中使用的理论材料，依赖于前面章节中介绍的带电粒子光学和束流操纵概念。束流线的模拟和它们确保的特定功能需要新的光学元件，例如 WIENFILTER、EBMULT、高阶多极镜等。粒子监测采用前面章节中介绍的关键字，包括 FAISCEAU、FAISTORE、可能还有 PICKUPS 等。自旋运动计算和监测采用 SPNTRK、SPNPRT、FAISTORE。光学匹配和优化使用FIT\[2\]。有时会使用 INCLUDE，主要是为了模块化和/或简化输入数据文件。 SYSTEM 主要用于调用 gnuplot 脚本，以结束某些特定图形或动画的模拟。这些脚本从代码执行期间填充的输出文件中读取数据，例如 ZGOUBI.fai（由使用 FAISTORE 产生）、ZGOUBI.plt（由 IL $=$ 2 标志产生）或由 PRINT 命令产生的其他 ZGOUBI.\*.out 文件。
]

#heading(level: 2, outlined: true, bookmarked: true)[12.1　引言]

束流线确保多种功能，例如

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [加速器之间的束流传输，],
    [•], [注入加速器和从加速器中提取，],
    [•], [束流传输到实验区域、净化系统、质量分离器、],
    [•], [束流传输到碰撞点，],
    [•], [束流扩展和均匀化，],
    [•], [微探针、显微镜柱、],
    [•], [医用旋转龙门架，],
  )
]

等等。

此外，在设计大型加速器时，可以单独考虑具有特定功能的特定部分“光学模块”，并将其作为束线处理。这包括电弧、色散抑制器、极化电子存储环中的自旋旋转器、能量回收直线加速器中的循环回路等。

高斯近似中束线中的粒子输运可以使用基本定律来描述：抛物线、正弦或双曲。在一阶方法中，束流线的复杂性是由光学序列中这些定律的各种可能组合产生的：例如，粒子将描述圆弧，然后是抛物线，最后是正弦或双曲弧。这使得用更少数量的基本光学元件设计复杂的光学系统成为可能。

第 12.3 节 中提出的模拟练习使用逐步射线追踪，因为这可以提供对场和粒子运动的详细了解。逐步积分允许处理具有复杂几何形状和/或$bold("E")$和/或$bold("B")$场结构的光学元件，它允许以精确的方式实现大横向接受度、大动量偏移、强场非线性。

#heading(level: 2, outlined: true, bookmarked: true)[12.2　基本概念与公式]

在以下部分中，将讨论几种具有特定功能的不同类型的束流线。介绍了基础理论。相应的模拟练习完善了景观。

#heading(level: 3, outlined: true, bookmarked: true)[12.2.1　束流扩展器]

束束均匀化用于生物辐照 \[1\]、高功率中子靶标 \[2\]，预计可用于强子治疗 \[3\]、放射性废物处理和其他材料辐照 \[4, 5\]。根据应用，所需的横向束流尺寸可能在厘米（例如，放射生物学）到米范围（例如，核废料辐照）。横向均匀化是通过八极子（$B_y |_(y = 0) prop x^3$）实现的，并且可能通过添加更高的奇数阶分量来增强（$B_y |_(y = 0) prop x^5$：十二极子，...）\[6-8\]。该技术通常在所谓的扩束器中实施。

#fig("12.1", [扩束器，包括两个非线性透镜 OH 和 OV，用于横向束流均匀化。四极透镜 Q4–Q7 控制该矩形的大小。四极透镜 Q1–Q3 控制非线性透镜处的包络。该图显示线性束流包络 $sqrt(beta_x epsilon_x / pi)$ 和 $sqrt(beta_y epsilon_y / pi)$], "figures/fig_12_0.png", width: 86%)

一种专为核废料辐照设计的二维束流扩展器，如图 12.1 \[5\] 所示。它使 700 MeV 质子束的横向密度均匀化，发射度为 $0.6 thin mu$m，在典型的 $1 times 1 thin upright("m")^2$ 区域上。四极透镜 Q1–Q7 确保束流聚焦在位于 $s = 37$ m 处的照射目标上。目标处矩形束流横截面的束流均匀化需要 \[7, 8\]

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(i)], [非线性透镜OH（分别为OV），用于横向水平（分别为垂直）粒子密度分布的均匀化；],
    [(ii)], [分别位于水平和垂直透镜位置的平坦水平和垂直相空间束流椭圆；],
    [(iii)], [式（12.2） 中多项式的导数$d y / d y'_l$（参见图 12.2 和下面的符号）至少更改一次符号。],
  )
]

给定上述假设 (i)，均匀化可以在每个平面中独立调整。上述假设(ii)要求透镜处的$beta_l gamma_l$很大（透镜处的局部光学函数$beta_l thin alpha_l = - beta'_l / 2 thin gamma_l = ( 1 + alpha_l^2 ) / beta_l$）。这导致非线性透镜处的束流椭圆退化为直线，可以写成

#eqn("12.1", $
gamma_l ( s ) y^2 + 2 alpha_l ( s ) y y' + beta_l ( s ) y' ""^2 = epsilon_y / pi arrow.r^(beta_l gamma_l gt.double 1) y_l = r_l y'_l ( r_l = - beta_l / alpha_l )
$)

在这种情况下，透镜下游任意$s > s_l$处的粒子横向位置y(s)与其在透镜入口处的入射角$y'_l$通过多项式关系相关

#eqn("12.2", $
y ( s ) = sum_(p = 0)^n lambda_(2 p + 1) ( s ) thin y'_l^(2 p + 1) upright("with") {upright(n = 1 : o c t u p o l e) thin upright("alone")\
upright(n = 2 : o c t u p o l e + d o d e c a p o l e)\
upright(e t c .)
$)

，其中$lambda_1 ( s ) = r_l sqrt(beta ( s ) / beta_l) cos ( Delta phi.alt )$、$lambda_(2 p + 1) ( s ) = - K_(2 p + 1) L r_l^(2 p + 1) sqrt(beta ( s ) beta_l) sin ( Delta phi.alt )$、$Delta phi.alt = phi.alt ( s ) - phi.alt_l$是透镜的相位超前，$K_(2 p + 1) L ( p = 1 upright(" to ") n gt.eq 1 )$是透镜中存在的n个奇数阶非线性分量的综合强度。

#fig("12.2", [横向密度映射的几何表示，从透镜上游的高斯密度（底部）到沿线一定距离 s 处的均匀密度（右上角；式（12.3），通过 式（12.2） 映射（左上角；$y ( s ) = lambda_1 ( s ) thin y'_l + lambda_3 ( s ) thin y'_l^3 + lambda_5 ( s ) thin y'_l^5$ 此处）\[8\]], "figures/fig_12_1.png", width: 86%)

密度均匀

令$f ( y'_l )$ 为镜头处角度变量$y'_l$ 的概率密度。因此位置变量y在任意$s > s_l$的密度可以写成

#eqn("12.3", $
g ( y ( s ) ) = sum_(i = 1)^N frac(f (y'_l_i #scale(x: 120%, y: 120%)[(] y ( s ) #scale(x: 120%, y: 120%)[)]), lr(|sum_(p = 0)^n thin ( 2 p + 1 ) thin lambda_(2 p + 1) ( s ) thin y'_l_i^(2 p) #scale(x: 120%, y: 120%)[(] y ( s ) #scale(x: 120%, y: 120%)[)]|))
$)

其中 $y'_l_i$ $( i = 1 thin N )$ 是多项式 式（12.2） 的 $N lt.eq 2 n + 1$ 实根（针对八极透镜进行分析找到，n $=$ 1，八极杆$+$十二极杆及以上，$n gt.eq 2$）。

上述第三个假设(iii)保证了式（12.2）映射的y的图像g(y)呈现第一类不连续性（充分条件是$lambda_1 thin lambda_3 < 0$）。对于八极透镜，它发生在

#eqn("12.4", $
plus.minus y_M = plus.minus 2 / 3 lambda_1 (- frac(lambda_1, 3 lambda_3))^(1 / 2)
$)

，如果添加更高的阶次以提高均匀性，则位于紧邻的位置。

假设入束流流具有高斯密度

#eqn("12.5", $
f ( y'_l ) = frac(1, sigma_(y'_l) sqrt(2 pi)) thin exp (- frac(y'_l^2, 2 sigma_(y'_l)^2))
$)

接近均匀 g(y) 的附加条件是束流发散度 $sigma_(y'_l) = sqrt(gamma_(y thin l) epsilon_y / pi)$ 满足

#eqn("12.6", $
sigma_(y'_l) lt.tilde y'_l_M
$)

这确保了高斯投影束流密度的折叠发生在区域 $y' approx sigma_(y'_l)$（图 12.2）。

适当的多极透镜强度是

#eqn("12.7", $
upright("octupole:") K_3 L = frac(4, 27 thin y_M^2) frac(beta ( s ), beta_l^2) thin frac(cos^3 ( phi.alt ( s ) - phi.alt_l ), sin ( phi.alt ( s ) - phi.alt_l ))
$)

#eqn("12.8", $
upright("added dodecapole:") K_5 L = - frac(( K_3 L )^2, 4) thin beta_l thin tan ( phi.alt ( s ) - phi.alt_l )
$)

图 12.3 显示了在生产线下游端$s = 37$ m（图 12.1）获得的典型二维均匀束流横截面。

#fig("12.3", [二维均匀束流和投影密度], "figures/fig_12_2.png", width: 86%)

非线性束流包络

一阶束流光学处理光学函数传输方面的包络，无色散区域中的 rms 束流尺寸为 $sigma ( s ) = sqrt(beta ( s ) epsilon / pi)$。横向孔径（腔室、准直器等）通常根据 $k sigma$ 包络定义，其中 k 个单位取决于损耗容差。这方面值得关注的参数是损失率，或超出$k sigma$横向偏移边界$tau = 1 - upright("erf") ( k sigma )$的相对人口。在扩束器中，均匀化透镜引入的非线性非常强，以至于它不再与 $k sigma$ 包络的地址 $tau$ 相关，因为横向密度 g(y(s)) 离高斯太远。另一方面，与线性包络相比，非线性透镜可能会引起束流损耗边界的显着变化（图 12.4）。

给定一些损耗率$tau$（例如，高功率装置中的$10^(- 7) - 10^(- 9)$量级）\[5\]，扩束器中的$( 2 n + 1 )$阶非线性包络$Y_(2 n + 1) ( s )$通过求解获得$Y_(2 n + 1) ( s )$积分方程

#eqn("12.9", $
integral_0^(Y_(2 n + 1) ( s )) g ( y ) thin d y equiv sum_(i = 1)^N integral_(y'_l_i ( y = 0 ))^(y'_l_i ( y = Y_(2 n + 1) ( s ) )) f ( y'_l_i ) thin lr(|d y'_l_i|) = 1 - tau
$)

假设高斯入束流流密度（式（12.5），该表达式采用更简单的形式

#eqn("12.10", $
upright("sign") ( lambda_1 ) sum_(i = 1)^N ( - 1 )^i thin upright("erf") {y'_l_i [Y_(2 n + 1) ( s )]} = 1 - tau
$)

可以数值求解。如此获得的典型非线性包络如图 12.4 所示。

#fig("12.4", [该图显示了定义为$tau = 10^(- 7)$损耗边界的波束包络（式（12.10），水平\[x(s)，上曲线\]和垂直\[y(s)，下曲线\]。绘制了三种情况：线性包络（标记“1”）；八极杆在 OH 和 OV（“3”）的情况；八极+十二极在 OH 和 OV (“5”) \[8\]], "figures/fig_12_3.png", width: 86%)

以这种方式传输非线性包络的可能的数值过程如下：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [首先，计算式（12.2）的根$y'_l_i (y = Y_(2 n + 1) ( s ))$（在$2 n + 1 = 3$情况下进行分析，如果$2 n + 1 gt.eq 5$则进行数值计算），],
    [•], [，给定$tau$，式（12.10）针对$Y_(2 n + 1) ( s )$进行数值求解。],
  )
]

该过程还提供了沿束流线任意 s 处的局部横向密度 g(y(s))，如图 12.5 所示。

#fig("12.5", [横向水平束流密度分布 g(x)（使用 式（12.10） 在沿图 12.4 束流线的各种光学元件处使用式（12.10） 传输非线性包络的子产品，给定 OH 处的唯一八极分量 ($n = 1$) \[8\]], "figures/fig_12_4.png", width: 86%)

#heading(level: 3, outlined: true, bookmarked: true)[12.2.2　纳米探针终聚焦消色差系统]

磁静电四极透镜结合了叠加的电和磁四极透镜组件（图 12.6）\[9\]。

#fig("12.6", [磁静电组合四极透镜原理图。导电极尖（实心圆圈）与磁极尖成 45$""^compose$，并且具有相同的极尖半径，此处], "figures/fig_12_5.png", width: 86%)

#fig("12.7", [纳米探针离子束最终聚焦二阶消色差透镜原理图。它由一对 $bold("E") thin bold("B")$ 四极透镜（图 12.6）组成，经过调整以确保两个横向平面上的焦距相同], "figures/fig_12_6.png", width: 86%)

它具有以下性质：在非相对论性束流的情况下，只要电场强度和磁场强度满足，就可以使其消色差到二阶

#eqn("12.11", $
K_e = frac(phi.alt, a^2 thin W) upright("and") K_m = frac(B, a B rho)
$)

满足关系

#eqn("12.12", $
K_m = - 2 K_e
$)

其中，$phi.alt$ 是电极处的电势，a 是电极处和磁极处的内半径，$W = p^2 thin / thin 2 m$ 是质量为 m 且动量为 p 的粒子的动能，假设非相对论，B 是极尖处的磁场。二阶消色差的特性使得$bold("E") thin bold("B")$四极透镜的双透镜透镜成为纳米探针中终聚焦双透镜透镜的选择\[10\]（图12.7）。

#heading(level: 3, outlined: true, bookmarked: true)[12.2.3　μ 子收集通道]

中微子工厂加速器综合体 \[11\] 旨在产生基于 μ 子衰变的高通量中微子束

#eqblock($
mu^plus.minus arrow.r e^plus.minus + nu_e thin ( overline(nu_e) ) + overline(nu_mu) thin ( nu_mu )
$)

在赛道储物环中。 μ 子收集通道是中微子工厂设计的一部分 \[12, 13\]。 μ子束是π介子衰变的产物

#eqblock($
pi arrow.r mu + nu
$)

介子束是从达到生产目标的多兆瓦、GeV 范围质子束获得的。一组目标下游的漏斗光学系统将母介子束引导到一个公共轴上，进入一个长（几十米）的μ子收集通道，该通道可以是螺线管或FODO晶格（参见“中微子工厂μ子收集通道”部分）。沿着 μ 子收集通道，μ 子束被冷却，然后加速至多 GeV 能量，以便存储在跑道衰变环中。后者的长直部分之一将中微子束引向远处的探测器\[11\]。

在下面的第一部分中，我们将检查母介子束衰变时的动量和时间分布以及μ子束建立时的动量和时间分布。第二部分描述了中微子工厂 μ 子收集通道的漏斗$+$ FODO 晶格设计。

#heading(level: 4, outlined: true, bookmarked: true)[动量和能量谱]

飞行衰变如图 12.8 所示，其中还定义了散射角 $theta$ 和 $phi.alt$。下面的索引$pi$和$mu$分别表示π介子和μ介子粒子。上标“$""^(*)$”表示在二体衰变质心处获取的量。以下有用的数量包括：

#tabcap("")[]
#block(width: 100%, above: 0.3em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
  #set text(size: 8.2pt)
  #table(
    columns: (17fr, 3fr, 12fr,),
    align: left + top,
    inset: 3pt,
    stroke: none,
    table.hline(stroke: 0.7pt),
    [关于π介子：], [], [],
    [– 动量；活力;归一化速度], [], [ $p_pi$; $E_pi$; $beta_pi = p_pi / E_pi$ ],
    [– 一生的休息时间；对应的路径长度], [], [ $tau_pi$, $s_pi = beta_pi gamma_pi c tau_pi = p_pi / eta$ ],
    [– 衰变定律], [], [ $N ( s ) = N_0 e^(- eta s / p_pi)$ ($eta = m_pi thin / thin c tau_pi$) ],
    [关于μ介子：], [], [],
    [– 动量；活力;归一化速度], [], [ $p_mu$; $E_mu$; $beta_mu = p_mu / E_mu$ ],
    [– 质心能量], [], [ $E_mu^(*) = ( m_pi^2 + m_mu^2 ) / 2 m_pi$ ],
    [– 实验室能量], [], [ $E_mu = gamma_pi (E_mu^(*) + beta_pi p_mu^(*) cos theta_mu^(*))$ ],
    [– 实验室衰减角], [], [ $phi.alt_mu = phi.alt_mu^(*) thin tan theta_mu = 1 / gamma_pi thin frac(sin theta_mu^(*), beta_pi / beta_mu^(*) + cos theta_mu^(*))$ ],
    table.hline(stroke: 0.7pt),
  )
]

#fig("12.8", [粒子 1 在 $M ( x_1 thin y_1 thin z_1 )$ 处的飞行中衰变。粒子 2 以角度 $theta thin phi.alt$ 发射], "figures/fig_12_7.png", width: 86%)

父介子束

具有初始动量的幸存π介子的密度$p_pi$，作为飞行距离 s 的函数，写道

#eqn("12.13", $
g_(s | p_pi) ( s thin p_pi ) = ( eta / p_pi ) thin exp (- eta s / p_pi)
$)

给定$g_(p_pi) ( p_pi )$初始动量密度（在$s = 0$），可以得到任意$s > 0$的二维密度

#eqn("12.14", $
g_(s thin p_pi) ( s thin p_pi ) = g_(s | p_pi) times g_(p_pi) ( upright("and ") integral_(s = 0)^oo integral g_(s thin p_pi) ( s thin p_pi ) thin d s thin d p_pi = 1 )
$)

为了简单起见，可以考虑均匀的初始π介子动量密度，

#eqn("12.15", $
g_(p_pi) ( p_pi ) = bold("1")_(Delta p_pi) ( p_pi ) = {1 / ( p_(pi_2) - p_(pi_1) ) & & upright("if") p_pi i n [ p_(pi_1) thin p_(pi_2) ]\
0 & & upright("otherwise")
$)

$g_(s thin p_pi) ( s thin p_pi )$ 的最终形式如图 12.9 所示，假设在 $s = 0$ 发射的π介子束尺寸为零且$p_pi i n [ 100 thin 500 ] thin$MeV/c。对 s 积分 式（12.14） 得出距离 s 处衰变母介子的 $p_pi$ 密度，

#eqn("12.16", $
g_(p_pi) ( p_pi )|_s = integral_0^s g_(s thin p_pi) ( s thin p_pi ) thin d s = bold("1")_(Delta p_pi) ( p_pi ) thin [1 - exp (- frac(eta s, p_pi))]
$)

$p_pi$\-未衰变π介子种群的密度随之而来，

#eqn("12.17", $
tilde(g)_(p_pi) ( p_pi )|_s = ( g_(p_pi) ( p_pi ) - g_(p_pi) ( p_pi )|_s ) = bold("1")_(Delta p_pi) ( p_pi ) thin exp (- eta s / p_pi)
$)

#fig("12.9", [左：沿 30 m 衰变通道的 π 介子束动量密度（式（12.14），假设初始动量密度均匀超过 \[100, 500\] MeV/c（式（12.15））。右：前者的 s 截面，沿收集通道的不同距离], "figures/fig_12_8.png", width: 86%)

#fig("12.10", [π 介子束在 60 m 飞行距离内的平均动量（式（12.18）], "figures/fig_12_9.png", width: 86%)

π 介子束平均动量的 s 依赖性如下，即（图 12.10）

#eqn("12.18", $
macron(p)_pi ( s ) = frac(integral p tilde(g)_(p_pi) ( p ) |_s d p, integral tilde(g)_(p_pi) ( p ) |_s d p) = frac(sum_(i = 1 thin 2) thin ( - 1 )^i thin frac(p_(pi_i)^2 - eta thin s thin p_(pi_i) - eta^2 thin s^2 thin e^(frac(eta thin s, p_(pi_i))) thin upright("Ei") ( - frac(eta thin s, p_(pi_i)) ), 2 thin e^(eta thin s / p_(pi_i))), sum_(i = 1 thin 2) thin ( - 1 )^i thin frac(p_(pi_i) + eta thin s thin e^(frac(eta thin s, p_(pi_i))) thin upright("Ei") ( - frac(eta thin s, p_(pi_i)) ), e^(eta thin s / p_(pi_i))))
$)

介子束

给定固定的 μ 子动量 $p_mu i n [ gamma_pi ( beta_pi E_mu^(*) - p_mu^(*) ) thin gamma_pi ( beta_pi E_mu^(*) + p_mu^(*) ) ]$，衰变 μ 子动量（图 12.11）满足 $p_pi$ 条件密度，可写为

#eqn("12.19", $
g_(p_mu | p_pi) ( p_mu ) = g_(theta^(*)) ( theta_mu^(*) ) thin lr(|d theta_mu^(*) / d p_mu|) = frac(m_pi, 2 p_pi p_mu^(*)) thin p_mu / sqrt(p_mu^2 + m_mu^2) = frac(m_pi, 2 p_pi p_mu^(*)) thin beta_mu
$)

其中（图12.11-右）$g_(theta^(*)) ( theta_mu^(*) ) = sin theta_mu^(*) thin / 2$$( theta_mu^(*) i n [ 0 thin pi ] )$为衰减角密度。在$p_mu$区间$g_(p_mu | p_pi) ( p_mu ) equiv 0$之外。固定$p_pi$处的μ子能量密度写入

#fig("12.11", [左：密度 $g_(p_mu | p_pi) ( p_mu )$（式（12.19） 初始π介子动量 $p_pi = 100 thin 300$ 和 500 MeV/c。右：在变量变化中从 $g_(theta^(*)) ( theta_mu^(*) )$ 建立的几何表示$theta_mu^(*) arrow.r p_mu$], "figures/fig_12_10.png", width: 86%)

#eqn("12.20", $
g_(E_mu | p_pi) ( E_mu ) = frac(m_pi, 2 p_pi p_mu^(*)) upright("with ") E_mu i n [ gamma_pi ( E_mu^(*) - beta_pi p_mu^(*) ) thin gamma_pi ( E_mu^(*) + beta_pi p_mu^(*) ) ]
$)

#fig("12.12", [左：沿衰变通道的 μ 子动量密度（来自 式（12.21）\[13\] 中积分的分析基元）。右：前者的 s 截面，沿着收集通道的不同距离，来自积分的粗略数值计算], "figures/fig_12_11.png", width: 86%)

非零π介子束动量范围是通过将$p_pi$条件密度$g_(p_mu | p_pi) ( p_mu )$（式（12.19）乘以给定$p_pi$处的μ子密度， $g_(s thin p_pi) ( s thin p_pi )$ (式（12.14）。（为简单起见，下文中不考虑 μ 子衰变，这样做意味着考虑 s 相关的 μ 子生存附加因子。）这在积分形式下产生 s 处的 μ 子动量谱

#eqn("12.21", $
g_(p_mu) ( p_mu ) |_s = integral_(Delta p_pi) g_(p_mu | p_pi) d p_pi integral_0^s g_(s thin p_pi) ( s thin p_pi ) d s quad ( lim_(s arrow.r oo) g_(p_mu) ( p_mu ) |_s = 1 )
$)

$Delta p_pi$ 积分区间是$p_mu$ 的函数，遵循式（12.19） 中给出的依赖性（并非所有π介子都能产生动量μ子$p_mu$）。给定 $g_(E_mu | p_pi)$ (式（12.20）)，类似的积分也适用于能谱 $g_(E_mu) ( E_mu ) |_s$。

式（12.21）中的求和可以看作是图12.11的固定$p_pi$μ子谱的叠加，这就是图12.12所示μ子谱的数值计算方法。

μ子平均动量$macron(p)_mu ( s )$和能量$macron(E)_mu ( s )$的确定，以及混合束重心动量的计算与上面的π介子束类似，如图12.10所示。 π 介子和 μ 介子束的平均动量都是距离的递增函数，因为能量较低的母介子衰减得更快，而 $pi + mu$ 束的平均动量单调递减（图 12.10），这种行为可以解释为在调谐衰变通道时保持恒定的聚焦强度。

μ子束纵相空间

$p_pi$\-任意 s 处 μ 子的条件时间密度 $g_(t_mu | p_pi) ( p_mu )$ 由$g_(theta^(*)) ( theta_mu^(*) )$ 通过变量的变化导出

#eqblock($
theta_mu^(*) arrow.r t_mu = s_pi / c beta_pi + ( s - s_pi ) / c beta_mu
$)

#fig("12.13", [Mu子束时间动能密度（式（12.22），任意单位）在$s = 30$ m，在$p_pi i n [ 200 thin 400 ]$ MeV/c的情况下], "figures/fig_12_12.png", width: 86%)

由此得出积分形式下的时间-能量二维密度（图12.13）

#eqn("12.22", $
g_(t_mu thin E_mu) ( t_mu thin E_mu ) |_s = integral_(s_pi = 0)^s integral_(Delta p_pi) g_(t_mu | p_pi) ( t_mu ) g_(s thin p_pi) ( s_pi thin p_pi ) d p_pi d s_pi
$)

分布的时间边界，即

#eqn("12.23", $
c t_mu^plus.minus = ( s - s_pi ) frac(( E_2^(*) plus.minus beta_pi p_mu^(*) ), ( beta_pi E_2^(*) plus.minus p_mu^(*) ))
$)

分别对应于最快和最慢的π介子发射的最快和最慢的μ介子。可以计算$g_(t_mu) ( t_mu ) |_s$的前两个矩，从而得出捕获效率，就像对能谱所做的那样。

μ 子时间密度 $g_(t_mu) ( t_mu ) |_s$（式（12.22） 对 s 具有明确的依赖性。请注意，考虑到此处涉及的 π 介子能量，飞行距离 s 可以很好地近似为沿通道长度的位置。

任意 s 处的 μ 子布居也可以从 式（12.22） 重建：$( t_mu thin E_mu )$ 空间可以划分网格，$N_0 g_(t_mu thin E_mu) ( t_mu thin E_mu ) |_s Delta p_mu Delta E_mu$ 给出网格上的局部点数。沿漂移距离 s 处的纵向相空间的蒙特卡罗模拟证实了这些结果（参见 练习 12.10）。

#heading(level: 4, outlined: true, bookmarked: true)[中微子工厂 μ 子 收集通道]

中微子工厂的目标系统需要将入射质子驱动器MW束分布在多个目标上\[12\]。目标处产生的π介子束被喇叭系统聚焦到几米长的漏斗中，漏斗将它们沿着公共轴合并（图12.14）。接下来是一个直的π介子衰变/μ介子收集通道，它可以是FODO线或长螺线管。设计μ子收集通道的主要目标是最大化π介子和μ子传输。该漏斗$+$FODO 收集通道的总长度取决于 μ 子动量，$approx 30$ m 通常用于母介子束动量 $approx 200 tilde.op 400$ MeV/c（图 12.15）。

#fig("12.14", [多目标 pion 和 muon 收集通道上游部分的漏斗部分 \[12\]。在顶部概要图中，轴两侧的框代表四极子（向上聚焦或向下散焦），横跨轴的框代表弯曲偶极子。 π介子产生目标位于左端，右侧是一条长μ介子收集通道（图12.15）。该图显示了束流质心的离轴轨迹和光学函数。使用MAD程序获得的图表\[14\]], "figures/fig_12_13.png", width: 86%)

#fig("12.15", [μ子收集通道中的样本射线，包括上游 9 m 长的漏斗和下游 32 m 长的 FODO 线。左：父介子。右：衰变μ子。轨迹在粒子撞击真空管时结束。后者沿漏斗半径为 0.3 m，沿 FODO 线半径为 0.5 m], "figures/fig_12_14.png", width: 86%)

作为示例，图 12.15 显示了样本母介子和衰变 μ 介子轨迹，在漏斗 + FODO 通道调谐为 300 MeV/c 且初始介子束密度在 x 和 y 坐标上呈抛物线形的情况下，总发射度$epsilon_x / pi = epsilon_y / pi = 0.01$ m，初始介子动量分布$p i n [ 200 thin 400 ]$ MeV/c，均匀。这些假设中的跟踪试验表明，沿着 0.3 m 孔径半径漏斗通道，π 介子损失是微乎其微的，μ 介子损失沿着 0.5 m 孔径半径 FODO 线也是微乎其微的。束线孔径的影响如图 12.16 所示。

#fig("12.16", [π 介子、μ 介子或介子 + μ 介子束流的传输效率与沿 $pi + mu$ 收集通道的距离（相对于父介子总数，s=0 时），对于沿 FODO 线的 0.2、0.3、0.4 或 0.5 m 半径准直，并给定孔径半径$> 0.3$ m 沿着漏斗。 0.5 m 孔径半径 FODO 线在 s $=$ 30 m 处产生 85% 的透射率], "figures/fig_12_15.png", width: 86%)

后一个结果假设所有到达线末端 (s $=$ 30 m) 的 π 介子和 μ 子都被计数。实际上，下游线路（μ子聚束、加速器等）只允许这么多导纳，如图 12.17 所示：定义导纳，即 $epsilon_x / pi = 0.01 thin 0.02$，或 0.04 m，并计算最佳匹配椭圆，即施加椭圆表面 $epsilon_x$，波束参数$alpha_(x thin y)$和$beta_(x thin y)$是自由的，它们是通过与最佳传输的唯一标准匹配获得的，即椭圆边界内的最大计数。作为匹配过程的一部分，FODO 通道强度可以进行微调，以便匹配椭圆在线末端处于同轴状态。垂直相空间也受到类似的处理。

#fig("12.17", [0.5 m 半径准直 FODO 通道末端的水平相空间 (s $=$ 30 m)。椭圆与 $pi + mu$ 束流最匹配，并施加发射度，即 $epsilon_x / pi = 0.01 thin 0.02$ 或 0.04 m。 FODO 通道强度经过微调，使波束椭圆居中], "figures/fig_12_16.png", width: 86%)

μ子束纵向发射率（图 12.13）也可能受到边界的影响，以考虑下游线的纵向导纳：施加椭圆的表面$epsilon_l$，其中心和束流参数$alpha_l$和$beta_l$是自由的，约束为通过椭圆边界的最大计数（图 12.18）。

#fig("12.18", [FODO 通道末端的时间-能量相空间 (s $=$ 30 m)，以及四个不同导纳值 $epsilon_l = 0.1 thin 0.5 thin 1$ 和 $2 thin pi$eV.s 的最佳匹配椭圆], "figures/fig_12_17.png", width: 86%)

结果可如图 12.19 所示，其中显示了传输效率与线路末端纵向验收值 $epsilon_l / pi$ (s $=$ 30 m) 的函数关系，给定 $epsilon_x / pi = epsilon_y / pi = 0.01$ m 或 0.04 m，或无限横向验收值。母介子已推出，具有 $p i n [ 200 thin 400 ]$ MeV/c、uniform 和 $epsilon_x / pi = epsilon_y / pi = 0.01$ m。 AG 通道的 FODO 部分具有 0.5 m 半径准直，束流线调谐至 240 MeV/c 以实现最佳传输。

#fig("12.19", [s $=$ 30 m 处各种横向导纳的传输效率（相对于 s $=$ 0 处的母介子总数），作为 s 处纵向导纳 $epsilon_l / pi$ 的函数$=$ 30 m], "figures/fig_12_18.png", width: 86%)

#heading(level: 3, outlined: true, bookmarked: true)[12.2.4　低能自旋旋转器]

在偏振束流安装中，在注入下游级（例如直线加速器）之前，偏振通常需要相对于束流传播轴（从偏振电子源的纵向）进行定向（图 12.20）\[15, 16\]。

在电子装置中，维恩滤波器可用作偏振旋转设备的一部分。

洛伦兹方程与自旋运动方程类推，可得到距离L的自旋旋转表达式。即，从

#eqn("12.24", $
frac(d bold("v"), d s) = bold(" v") times frac(bold("B"), B rho) arrow.r.double upright("trajectory deviation ") = frac(B L, B rho)
$)

其中$bold("B")$是速度进动矢量，推论

#eqn("12.25", $
frac(d bold("S"), d s) = bold(" S") times frac(upright(bold(omega)), B rho) arrow.r.double theta_(s p) = frac(omega L, B rho)
$)

和 $upright(bold(omega))$ 自旋进动矢量。自旋角动量由两个扭矩产生：磁场和电场。各个进动向量可以表示为以下形式

#eqn("12.26", $
upright(bold(omega))_B = ( 1 + a ) bold(" B")_parallel + ( 1 + a gamma ) bold(" B")_perp\
upright(bold(omega))_E = gamma (frac(1, gamma + 1) + a) frac(bold(" E") times bold(" v"), c^2)
$)

与$bold(" B")_parallel$ $bold(" B")$ 在速度方向上的投影以及$bold(" B")_perp = bold(" B") - bold(" B")_parallel$ 垂直于后者。电子的反常磁矩为$a = 1.15965 times 10^(- 3)$。

#fig("12.20", [低能 ($tilde.op$150 keV) 束流线。光电枪下游的第一个维恩滤光片（VW，垂直）将偏振从纵向旋转为垂直。第二个维恩滤波器（HW，水平）在平面内旋转偏振以补偿 CEBAF 传输磁体的进动。螺线管 (SS) 确保额外的偏振旋转要求 \[15\]], "figures/fig_12_19.png", width: 86%)

#fig("12.21", [所用参考系和纯$bold(" E")$场（点，红色）或纯$bold(" B")$场（虚线，蓝色）中电子运动的草图。在两者的共轭效应下，$E_Y = v B_Z$，电子轨迹沿X轴（绿色）], "figures/fig_12_20.png", width: 86%)

考虑图12.21中定义的假设，取$bold(" E") upright("parallel") bold(" Y")$和$bold(" B") upright("parallel") bold(" Z")$。电子轨迹为直线的条件是

#eqn("12.27", $
E_Y = v thin B_Z
$)

在当前的 $bold(" E") thin bold(" B")$ 配置中，特别是 $bold(" B") upright("perp") bold(" v")$ 始终，有

#eqn("12.28", $
upright(bold(omega)) = upright(bold(omega))_B + upright(bold(omega))_E = ( 1 + a gamma ) bold(" B")_perp + gamma (frac(1, gamma + 1) + a) frac(bold(" E") times bold(" v"), c^2)
$)

沿 Z 取 $bold(" z")$ 酉向量，另外考虑$bold(" E") upright("perp") bold(" v")$，有

#eqn("12.29", $
bold(" B") = B_Z bold(" z") thin bold(" E") times bold(" v") = - v E_Y bold(" z") = - v^2 B_Z bold(" z") thin upright(bold(omega)) = omega thin bold(" z")
$)

使用这些成分$omega$ 可以替换为上面的 $theta_(s p)$ 表达式（式（12.25）），得到

#eqn("12.30", $
theta_(upright("sp,th")) = underbrace(( 1 + a gamma ) frac(B_Z L, B rho), upright("from")) bold(" B") - underbrace(gamma (frac(1, gamma + 1) + a) beta^2 frac(B_Z L, B rho), upright(f r o m bold(" E"))) = 30^compose
$)

如图 12.22 所示，其中显示了$90^compose$ 自旋的 Y 旋转，从$bold(" S") upright("parallel") bold(" v")$ 到$bold(" S") upright("perp") bold(" v")$，沿着电子通过维恩滤波器$bold(" E") thin bold(" B")$ 的直线轨迹场。

#fig("12.22", [$bold(" B")^upright("perp")$ 平面（图 12.21 中的 (X,Y) 平面）在直线电子轨迹上的自旋运动，从 s=0 处的纵向到 s 处的横向 $=$ 1.5 m], "figures/fig_12_21.png", width: 86%)

#heading(level: 3, outlined: true, bookmarked: true)[12.2.5　同步辐射]

电子束以束线形式辐射，其中包括循环直线加速器的长束线。这会导致能量损失，从而影响束流动力学，例如弯曲螺旋和发射度增长。另一方面，可见辐射用于圆形加速器中的束诊断，在强子环的情况下处于高能量。这些环中的诊断系统可以基于主磁体边缘、一个或多个专用短偶极子、或短扭摆器等，并且可以作为独立的短束流线来处理。

SR 及其在这些束流线型系统中的模拟已在前面的章节中讨论过。下面总结了其中讨论的主题，以及与数值射线追踪模拟相关的更多附加材料，可能记录在 ZGOUBI SourceForge 存储库示例中。

#heading(level: 4, outlined: true, bookmarked: true)[SR 能量损失]

同步加速器辐射造成的能量损失已在第 5 章、第 5.2.3 节中引入，因为它的影响首次在电子感应加速器中被观察到并克服。线性 FFAG 束流线中的 SR 损耗及其对自旋运动的影响在第 11 章、第 11.2.3 节 中讨论。可以采用一阶扰动方法 \[17\] 来验证长束流线中的射线追踪结果，例如纵向和横向束流矩阵扰动，以及横向和纵向发射度增长。

250 GeV TESLA 线性对撞机测试设施（TTF）的 1.2 公里长终聚焦传输系统就是此类交叉检查的对象。一项临时技术。注释详细介绍了方法和结果\[18\]。 ZGOUBI 模拟文件也可用 \[19\]。

#heading(level: 4, outlined: true, bookmarked: true)[SR 坡印廷]

可见光 SR 及其在束流诊断中的应用已在第 8 章、第 8.2.3 节 中引入，因为首次观察发生在弱聚焦同步加速器上。读者可以参考一些出版物，报告 ZGOUBI 模拟和/或短环段中 SR 的分析建模。从SR电场脉冲及其频谱的角度来看，这些可以被处理和视为短束线段。已发表的材料包括：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [45 GeV 电子束诊断和 SR 干扰，1990 年代在 LEP，来自一系列四个短偶极子，第 9.2.6 节 和文献 \[20–22\]],
    [•], [LHC 诊断，使用来自偶极子边缘+摆动串的可见 SR \[23\]],
    [•], [SPS 上的 270 GeV 质子束诊断，使用边缘辐射，文献 \[24, 25\]，类似于 练习 9.6 双偶极配置的边缘观察案例],
    [•], [来自 SPS 波荡器的可见质子 SR \[26\]，这种情况可以使用 ZGOUBI 中的 UNDULATOR 元件进行模拟。],
  )
]

#heading(level: 2, outlined: true, bookmarked: true)[12.3　练习]

注意：这些模拟的一些输入数据文件（长文件！）可在 ZGOUBISourceForge 存储库中找到，网址为 https:\//SourceForge.net/p/ZGOUBI/code/HEAD/tree/branches/exemples/book/ZGOUBIMaterial/beamLines/

#heading(level: 3, outlined: true, bookmarked: true)[12.3.1　束流扩展器]

这项练习涉及计划在 GANIL 实验区 G4 线进行的光学测试（图 12.23）\[3\]，涉及强子治疗应用的束流均匀化 \[3\]。

首先建立了生产线的线性光学元件，包括水平和垂直非线性透镜的适当位置。然后为后者供电以使一个或两个平面中的横向束流密度均匀化。练习以探索均匀的丝带清扫技术结束。

#fig("12.23", [G4 束流线外壳\[28\]。束流从左下角到右上角。当前模拟序列中的前四个四极透镜（Q21–Q24，表 12.1）位于线路的上游部分，Q21 位于房间左下角的屏蔽旁边], "figures/fig_12_22.png", width: 69.3%)

#exer("12.1", [构建扩束器生产线])

解答 12.1。

#fig("12.24", [扩束器/束流均匀化线。沿线光学功能$beta_Y$和$beta_Z$，包括在目标处扫描$beta_Z$，距离为10至700 m。前四个四极透镜（轴上方或下方的框）是 GANIL G4 束流线的一部分。以下八个是扩展器系列延伸的一部分。最右边的两个扫描偶极子（跨轴的盒子）旨在允许均匀束斑扫过目标，位于 $s = 15.9$ m], "figures/fig_12_23.png", width: 86%)

考虑图 12.24。该生产线的扩束器部分位于 G4 的 Q21-Q24 四极透镜部分之后。光学元件设置为在水平均匀化八极杆 OH 处创建垂直腰部和大$beta_x$，并在垂直均匀化八极杆 OV 处创建水平腰部和大$beta_y$。 OV 下游的四个四极透镜经过调整，可在目标处提供所需的方形图像尺寸，包括 $alpha_x = alpha_y = 0$。

光序列的光学参数详见表12.1。

#tabcap("12.1")[G4 束流线并增加扩展器部分。四极场的半径为 10 厘米]
#block(width: 100%, above: 0.3em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
  #set text(size: 8.2pt)
  #table(
    columns: (17fr, 17fr, 17fr, 17fr, 5fr,),
    align: left + top,
    inset: 3pt,
    stroke: none,
    table.hline(stroke: 0.7pt),
    [元素], [姓名], [长度（厘米）], [场 (kG)], [],
    table.cell(colspan: 4)[GANIL G4 束流线最后一段：], [],
    [四元宝], [Q21], [ 30.4 ], [ –3.674189 ], [],
    [漂移], [DR12], [ 39.6 ], [], [],
    [四元宝], [Q22], [ 30.4 ], [ 2.067729 ], [],
    [漂移], [DR23], [ 187.5 ], [], [],
    [四元宝], [Q23], [ 30.4 ], [ 1 ], [],
    [漂移], [DR34], [ 39.6 ], [], [],
    [四元宝], [Q24], [ 30.4 ], [ –2.791886 ], [],
    [漂移], [SDP5], [ 50 ], [], [],
    table.cell(colspan: 4)[附加调音旋钮：], [],
    [四元宝], [Q25], [ 30.4 ], [ 1 ], [],
    [漂移], [SDP5], [ 50 ], [], [],
    [四元宝], [Q26], [ 30.4 ], [ –3 ], [],
    [漂移], [SDP5-4], [ 90 ], [], [],
    table.cell(colspan: 4)[扩展器/均匀化部分：], [],
    [多极], [哦], [ 10.000 ], [待定$""^(( * ))$], [卧式八极],
    [漂移], [SDP5], [ 50 ], [], [],
    [四元宝], [QV1], [ 35.000 ], [ 2.805048 ], [],
    [漂移], [SD1], [ 100 ], [], [],
    [四元宝], [QV], [ 35.000 ], [ –3.034423 ], [],
    [漂移], [SDP8], [ 80 ], [], [],
    [多极], [OV], [ 10.000 ], [待定$""^(( * ))$], [立式八极],
    [漂移], [SDP4], [ 40 ], [], [],
    [四元宝], [QPL3], [ 35.000 ], [ 1.896253 ], [],
    [漂移], [SDP5], [ 50 ], [], [],
    [四元宝], [QPL2], [ 35.000 ], [ 2.464301 ], [],
    [漂移], [SDP5], [ 50 ], [], [],
    [QUADRUPOQ], [QPL1], [ 35.000 ], [ –0.1375607 ], [],
    [漂移], [SDP5], [ 50 ], [], [],
    [四元宝], [QPL0], [ 35.000 ], [ –3.357716 ], [],
    [漂移], [SD1LB], [ 10 ], [], [],
    [H. 弯], [BH], [ 20 ], [ 0 ], [扫描偶极子],
    [V 弯], [BV], [ 20 ], [ 0 ], [],
    [漂移], [SD1LA], [ 250 ], [], [],
    [标记], [目标], [], [], [],
    table.hline(stroke: 0.7pt),
  )
]

(a) 解释束流均匀化线如何工作。

(b) 根据表 12.1 中的数据生成该扩展器的模拟输入数据文件。 QUADRUPO 可用于模拟四极透镜，也可使用 MULTIPOL；后者用于模拟八极子； BEND可以模拟最终的水平和垂直扫描偶极子。目前假设八极透镜和最终偶极子处于关闭状态。

(c) 产生从四极透镜 Q21 到 TARGET 的线路的三阶输运系数。 OBJET\[KOBJ $=$ 6.1\] 可用于生成 MATRIX 进行三阶矩阵计算的适当对象。

#exer("12.2", [扩展线光学元件])

解答 12.2。

GANIL G4 线 Q21 入口处的水平和垂直光学函数分别设置为

#eqn("12.31", $
alpha_Y = - 1.435 thin beta_Y = 3.00933 thin upright("m") thin epsilon_Y / pi = .05 times 10^(- 6) thin upright(m)\
alpha_Z = - 6.129 thin beta_Z = 44.3186 thin upright("m") thin epsilon_Z / pi = 10^(- 6) thin upright(m)
$)

(a) 给出在水平和垂直平面中穿过该线的几十条轨迹的图，在高斯分布中随机取初始坐标，梁参数在式（12.31）中给出。 MCOBJET\[KOBJ $=$ 3\] 可以用于此目的。

(b) 使用表 12.1 的$beta_Z ( upright("TARGET") ) = 10$ m 扩展器截面设置，计算并绘制沿束流线的光学函数。在目标处产生束流矩阵。

计算并绘制附加四种设置的光学函数，$beta_Z = 100 thin 300 thin 500 thin upright(" and ") 700$ m，表 12.2。检查 TARGET 处的 $beta_Z$ 值是否符合预期。

#tabcap("12.2")[目标处 $beta_Z$ 五个不同值的扩展器/均匀化部分四极透镜的强度。通过根据这些离散值对最终透镜以及线的 BH 和 BV 弯曲中的场进行插值，可以获得跨越目标的矩形光斑的连续扫描]
#block(width: 100%, above: 0.3em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
  #set text(size: 8.2pt)
  #table(
    columns: (5fr, 3fr, 10fr, 10fr, 10fr, 10fr, 10fr,),
    align: left + top,
    inset: 3pt,
    stroke: none,
    table.hline(stroke: 0.7pt),
    [], [], table.cell(colspan: 5)[$beta_z$ 目标 (米)],
    [], [], [ 10 ], [ 100 ], [ 300 ], [ 500 ], [ 700 ],
    [QV], [米$""^(- 2)$], [ −3.0342 ], [ −3.2068 ], [ −3.2996 ], [ −3.3529 ], [ −3.3933 ],
    [OV 八极], [m$""^(- 4)$], table.cell(colspan: 5)[待确定的优势],
    [QPL3], [米$""^(- 2)$], [ 1.8962 ], [ 2.884847 ], [ 3.207578 ], [ 3.230446 ], [ 3.211739 ],
    [QPL2], [米$""^(- 2)$], [ 2.4643 ], [ 2.3276 ], [ 2.0705 ], [ 2.1048 ], [ 2.1589 ],
    [QPL1], [米$""^(- 2)$], [ −0.13756 ], [ −1.4562 ], [ −1.1073 ], [ −1.1073 ], [ −1.1073 ],
    [QPL0], [米$""^(- 2)$], [ −3.3577 ], [ −1.1889 ], [ −1.0442 ], [ −0.95639 ], [ −0.91447 ],
    table.hline(stroke: 0.7pt),
  )
]

#exer("12.3", [横向均匀化；束流扫描])

解答 12.3。

考虑表 12.2 的扩展器/均匀化部分光学设置：它们对四极强度进行采样（垂直八极强度将作为练习的一部分确定），这是在图 12.25 中显示的目标处实现矩形束斑扫描所必需的。请注意，仅使用垂直八极，这里均匀化仅在垂直方向，水平密度仍然是 MCOBJET 定义的，即高斯。

(a) 在五种不同的 $beta_Z$ 情况下，确定目标处均匀垂直密度的 OV 八极场值。

确定扫描偶极子中的偶极子场值：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [对于 BH，在 1 号（最右边）、6 号和 20 号（最左边）的位置，],
    [•], [对于 BV，在 1 号（最右边）、6 号、12 号和 20 号（最左边）的位置，],
  )
]

正确定位矩形点，如图 12.25 所示，位于五个 $beta_Z upright(( T A R G E T) )$ 值处。

重现图 12.25，使用 REBELOTE\[NRBLT $=$ 19\] 进行迭代，并使用 SCALING 来改变扩展器/均匀化四极透镜设置、BH 和 BV 场以及垂直八极杆场，历经 20 次迭代。

#fig("12.25", [连续矩形扫描的模拟。这里显示了二十个步骤。矩形束流密度垂直方向均匀，水平方向高斯], "figures/fig_12_24.png", width: 86%)

(b) 使用问题 12.3(a) 的结果，在目标处产生 2D 均匀 $6 times 6 upright(thin) upright("cm")^2$ 束斑。给出横截面图。

(c) 以与图 12.5 类似的方式再现八极子下游的一些横向梁密度图案。可以使用 HISTO\[PRINT\]，它将直方图打印到 ZGOUBI.res 和 ZGOUBI.HISTO.out，然后可以绘制其内容（例如使用 gnuplot）。

#exer("12.4", [动画：均匀束流横向扫描])

解12.4

通过具有均匀垂直密度的 1,000 个粒子矩形生成横向扫描动画。

#heading(level: 3, outlined: true, bookmarked: true)[12.3.2　纳米探针 $bold("E") thin bold("B")$ 终聚焦双透镜消色差系统]

#exer("12.5", [构建终聚焦双人合体])

解答 12.5。

(a) 构建图 12.26 中描绘的光学序列的束流光学模型，首先使静电分量为零，设置 B 以提供图中所示的图像距离。无场截面可以使用 DRIFT，两个四极透镜可以使用 EBMULT 进行模拟。注意，只要E（分别是B）分量为零，就可以使用QUADRUPO（分别是ELMULT）来代替。

使用 MATRIX 和 OBJET\[KOBJ $=$ 6\] 从近轴轨迹跟踪生成该系统的一阶和二阶传输矩阵，以定义一组适当的近轴射线。检查二阶几何系数：它们预计为空\[29\]。检查二阶色品系数：非耦合系数预计为非零 \[29\]。

绘制用于计算传输系数的近轴轨迹的水平 Y(s) 和垂直 Z(s) 投影。

(b) 假设一个点物体在两个平面上具有 0.2 mrad rms 发散度，高斯分布，并采用$10^(- 3)$ rms 动量扩散，均匀。 MCOBJET\[KOBJ $=$ 1\] 可用于定义此初始坐标分布。

检查图像空间中垂直和水平腰部的位置。 IMAGE 和 IMAGEZ 可用于此目的。

使用 HISTO（可能是 HISTO\[PRINT\]）提供这些初始随机分布的直方图。

绘制最终 25 cm 漂移平面下游的束流横截面图、水平和垂直相空间图以及投影坐标直方图图。

(c) 使用静电双透镜透镜重复 (a) 和 (b)。这需要使用 ELMULT 或 EBMULT。

#fig("12.26", [纳米探针离子束QF-QD（聚焦-散焦）终聚焦二阶消色差透镜的原理方案。该方案包括练习中使用的设计长度和距离：从物体到第一个四极透镜入口 559 厘米，四极透镜之间 4.9 厘米，从第二个四极透镜出口到图像 25 厘米，四极透镜长度 10.2 厘米], "figures/fig_12_25.png", width: 86%)

#exer("12.6", [$arrow(E) thin arrow(B)$镜头，硬边型号])

解答 12.6。

(a) 给定练习 12.5条件，假设两个镜头的硬边建模，现在打开电子组件（这强制使用EBMULT），设置$phi.alt$和B以满足以下两个约束：

(i) 保持焦距，

(ii) 确保消除二阶色差。

生成二阶传输矩阵，与之前的 E=0 情况进行比较。

(b) 通过消色差透镜追踪 5,000 个粒子。假设一个点物体在两个平面上具有 0.2 mrad rms 发散度，高斯分布，并采用$10^(- 3)$ rms 动量扩散，均匀。

生成最终 25 厘米漂移下游的束流横截面（点扩散函数）、水平和垂直相空间以及投影坐标直方图。与练习 12.5的条件进行比较。 FAISTORE 或 FAISCNL 可用于在该位置存储粒子数据。

#exer("12.7", [$arrow(E) thin arrow(B)$带边缘场的镜头])

解答 12.7。

添加边缘场，考虑到极尖半径 5 厘米，不切实际（为了增强可能的不利影响）。保持相同的几何形状（图12.26）。

(a) 对于同一位置的近轴图像以及取消的色品系数，找到透镜的 E 和 B 分量的新值。 FIT 可用于该匹配。

产生二阶传输矩阵，与硬边情况进行比较。

(b) 绘制沿双峰直线经历的一些 $bold(" E") ( s )$ 和 $bold(" B") ( s )$ 场分量，例如 $Y = 1$ cm 或 $Z = 1$ cm。 EBMULT\[IL $=$ 2\] 可用于存储跨镜头的逐步射线追踪期间的粒子数据。还绘制一些一阶和二阶场导数。

#exer("12.8", [动画：点扩散函数的动态挤压])

解 12.8。

构建以下图形动画：通过缓慢切换 E、B 参数来动态挤压图像，同时保留最终四极双透镜透镜的焦距。 REBELOTE\[K $=$ 99, IOPT $=$ 1\] 可用于通过 EBMULT 参数变化的光序列重复传输，一次又一次地通过。

#heading(level: 3, outlined: true, bookmarked: true)[12.3.3　$pi arrow.r mu + nu$ 飞行衰变与束团密度]

在以下模拟练习的第一部分中，飞行中π介子衰变导致介子和介子束分布的演变

#eqblock($
pi arrow.r mu + nu
$)

正在接受调查。使用蒙特卡罗方法来模拟该过程。除非另有说明，否则考虑由 $N_0 = 10^4$ 到 $10^6$ pions 组成的父束。该束在$s = 0$发射，横向发射度为零，长度为零，并且$p_pi i n [ 100 thin 500 ] thin$MeV/c（一组初始离散$p_pi$值，或某种随机分布）。 MCDESINT 定义子粒子并开启衰变过程。事先需要 PARTICUL，以便定义父粒子。

在第二部分中，模拟了μ子收集束流线\[11-13\]。研究了其光学特性和收集效率。

#exer("12.9", [父介子束])

解 12.9。

(a) 图 12.9 显示了沿 μ 子收集通道不同距离处的理论 π 动量密度（式（12.14），假设初始随机均匀$p_pi i n [ 100 thin 500 ]$ MeV/c。从蒙特卡罗模拟生成这些分布。

MCOBJET\[KOBJ $=$ 3\] 可用于生成初始束。一系列连续的 DRIFT 允许在距离增量上传输束流；可以使用 HISTO\[PRINT\]，可以从 PRINT 命令生成的 ZGOUBI.HISTO.out 中读取直方图。另一种可能性是使用 DRIFT\[split, IL $=$ 2\] 并根据 ZGOUBI.plt 中记录的粒子数据绘制直方图。

(b) 产生π介子束平均动量的距离依赖性（图12.10）。这可以使用 DRIFT\[split, IL $=$ 2\]

#exer("12.10", [介子束])

解答 12.10。

(a) 图 12.11 显示了 μ 介子动量密度图（式（12.19），对于三个不同的初始离散π介子动量值$p_pi = 100 thin 250 thin 500$ MeV/c。从蒙特卡罗模拟生成这些分布。

(b) 图 12.12 显示了沿 μ 子收集通道 (式（12.21）) 不同距离处的理论 μ 子动量密度。从蒙特卡罗模拟中重现这些分布。

(c) 产生μ子束的距离相关平均动量（图12.10）。

(d) 再现图 12.13 的最终纵向 μ 介子束相空间。 FAISTORE 可用于在生产线末端存储粒子数据。

#heading(level: 3, outlined: true, bookmarked: true)[12.3.4　π 介子漏斗与 μ 子 FODO 收集通道]

这里考虑“中微子工厂 μ 子收集通道”部分的中微子工厂 μ 子收集通道。漏斗部分从 s $=$ 0 开始（π 介子产生目标和聚焦喇叭系统的下游\[12\]，此处不关心）。轨道偏移和贝塔函数如图 12.14 所示。在此练习中，漏斗后面是 14 单元、$approx 20$ m 长的 FODO 通道。

束线顺序和标称参数详见表12.3。光学函数的初始值在表 12.4 中给出。使用射线追踪方法可以对束流穿过的大孔径光学元件中的磁场进行精确建模（漏斗中的一些上游光学元件的半径可达 1 m），另一方面可以基于逐步蒙特卡罗对飞行中 $pi arrow.r mu$ 衰减进行详细模拟。

#tabcap("12.3")[漏斗设计参数$+$FODO收集通道。场值假定参考π介子动量 p $=$ 300 MeV/c。 $B_0$是组合功能偶极子中的偶极子组件。四极场 $B_1$ 半径为 10 cm]
#block(width: 100%, above: 0.3em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
  #set text(size: 8.2pt)
  #table(
    columns: (7fr, 7fr, 10fr, 14fr, 14fr,),
    align: left + top,
    inset: 3pt,
    stroke: none,
    table.hline(stroke: 0.7pt),
    table.header([元素], [姓名], [长度（厘米）], [$B_0$ (公斤)], [$B_1$ (公斤)]),
    table.hline(stroke: 0.4pt),
    table.cell(colspan: 3)[漏斗], [], [],
    [漂移], [DRF1], [ 50 ], [], [],
    [多极], [DQ1], [ 100 ], [ −0.838529167 ], [ 0.291349611 ],
    [漂移], [DRF2], [ 40 ], [], [],
    [多极], [Q2], [ 100 ], [ 0 ], [ −0.617467029 ],
    [漂移], [DRF3], [ 65 ], [], [],
    [多极], [Q3], [ 100 ], [ −0.250226990 ], [ 0.81443677 ],
    [漂移], [DRF2], [ 40 ], [], [],
    [多极], [Q4], [ 100 ], [ 0 ], [ −0.73629954 ],
    [漂移], [DRF4], [ 40 ], [], [],
    [多极], [DIP], [ 40 ], [ 0 ], [ −1.35257476 ],
    [漂移], [DRFM1], [ 44 ], [], [],
    [多极], [QM1], [ 40 ], [ 0 ], [ 1.79773547 ],
    [漂移], [DRFM2], [ 107 ], [], [],
    [多极], [QM2], [ 40 ], [ 0 ], [ −2.40617729 ],
    [漂移], [DRFM3], [ 40 ], [], [],
    table.cell(colspan: 3)[FODO 单元], [], [],
    [漂移], [DRF], [ 18.66435 ], [], [],
    [多极], [QF], [ 40. ], [ 0 ], [ 3.00591 ],
    [漂移], [DRF], [ 37.3287 ], [], [],
    [多极], [QD], [ 40. ], [ 0 ], [ −3.00591 ],
    [漂移], [DRF], [ 18.66435 ], [], [],
    table.hline(stroke: 0.7pt),
  )
]

#tabcap("12.4")[漏斗入口处的参考轨迹坐标和光学函数 (s $=$ 0)]
#block(width: 100%, above: 0.3em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
  #set text(size: 8.2pt)
  #table(
    columns: (4fr, 4fr, 16fr,),
    align: left + top,
    inset: 3pt,
    stroke: none,
    table.hline(stroke: 0.7pt),
    table.header([ $x_(c o) / x'_(c o)$ ], [米/弧度], [ 0.3943/0.09036 ]),
    table.hline(stroke: 0.4pt),
    [ $D_x / D'_x$ ], [米/弧度], [ 0/0 ],
    [ $beta_x / beta_z$ ], [米], [ 4/4 ],
    [ $alpha_x / alpha_z$ ], [], [ 0/0 ],
    table.hline(stroke: 0.7pt),
  )
]

#exer("12.11", [束流线模拟])

解答 12.11。

参见表12.3给出的设计参数。

(a) 模拟该束流线，生成参考轨迹图。生成传输矩阵。

用于 MATRIX 计算的适当 13 粒子对象可以使用 OBJET\[KOBJ $=$ 5\] 定义。直线段的模拟使用DRIFT，漏斗中的偶极子和组合函数偶极子可以使用MULTIPOL。四极透镜可以使用 QUADRUPO 或 MULTIPOL（如果需要，后者将允许引入多极缺陷）。

(b) s $=$ 0 处的光学函数如表 12.4 所示，生成沿线的光学函数图。

给出漏斗末端和 FODO 通道末端的值。

OPTICS 可用于传输光学函数，其初始值使用 OBJET\[KOBJ $=$ 5.1\] 定义。

(c) 在 250、300 和 400 MeV/c 下，在通道开始和结束处生成近轴水平和垂直相空间不变量图，给定漏斗入口处的初始椭圆不变量值 $epsilon_x = epsilon_y = 2.5 thin pi$mm。

#exer("12.12", [束密度])

解答 12.12。

$10^4$π介子束，在漏斗入口处发射，其束流和发射度参数如表12.4中所定义。可以使用随机坐标生成器 MCOBJET\[KOBJ $=$ 3\] 来定义该束。

飞行衰变需要额外的关键字：它需要指定父粒子 π介子（这是使用 PARTICUL 完成的）以及子粒子 μ介子（这是蒙特卡罗飞行衰变开关 MCDESINT 的数据的一部分）。引入准直来阻止衰减μ子到达通道孔径，长准直可以使用CHAMBR，局部准直器可以使用COLLIMA。

(a) 以与图 12.15 类似的方式沿线绘制一些粒子的横坐标。

(b) 将通道延伸至100 m 距离，一路0.5 m 半径准直。取$epsilon_x / pi = epsilon_y / pi = 0.01$ cm初始π介子束发射度，以及$p i n [ 200 thin 400 ]$ MeV/c均匀。

分别绘制$pi$、$mu$ 和$pi + mu$ 梁的平均动量图。

以与图 12.9 类似的方式绘制起始、20 和 50 m 处的横向介子束密度，并以与图 12.12 类似的方式绘制 100 m 处的横向介子束密度。通过与这些理论密度进行比较来定性检查。

(c) 对于四个不同的纵向椭圆曲面：$epsilon_l = 0.1 thin 0.5 thin 1$ 和 $2 thin pi$eV s，确定与收集通道末端的最大接受度相对应的相空间椭圆参数（中心和形状），方法与图 12.18 类似。为此，可以使用 COLLIMA\[IFORM $=$ 11–16\] 的相空间准直。

(d) 指示如何使用 FIT 过程来优化收集信道设计参数以实现最大化传输。

#heading(level: 3, outlined: true, bookmarked: true)[12.3.5　低能自旋旋转器]

本练习系列讨论基于维恩滤波器的自旋旋转器中的电子自旋动力学。逐步射线追踪技术可以通过$bold(" E") thin bold(" B")$设备详细了解旋转运动的动力学。

分析建模 WIENFILTER（可以使用 TOSCA，如果有 $bold(" E") thin bold(" B")$ 现场地图可用）。首先对$bold(" E")$和$bold(" B")$场进行硬边缘处理，以便与理论进行紧密比较，然后添加边缘场，然后评估和补偿它们的效果。

练习中的参考系如图 12.21 所示，即纵轴 X、水平和垂直横轴 Y、Z。

所考虑的 WIENFILTER 由三个 0.5 m 长的片段组成，每个片段旋转$30^compose$。首先考虑硬边缘场模型，然后添加具有显着效果的边缘场。

#exer("12.13", [自旋旋转，自旋矩阵])

解答 12.13。

这里考虑硬边场模型 WIENFILTER 段。

(a) 通过理论计算，并通过射线追迹检查 0.5 m 长的维恩滤波器中电场和磁场分量的值，得到直线电子轨迹和$30^compose$ 自旋旋转。 FIT可用于获得所需的E和B值。

(b) 产生自旋旋转矩阵。为此，可以使用 OBJET\[KOBJ $=$ 2、IMAX $=$ 3\] 和 SPNPRT\[MATRIX\]。

#exer("12.14", [积分步长])

解答 12.14。

本练习讨论了积分步长对数值积分收敛的影响。在下面的两个模拟中，do-loop REBELOTE\[IOPT $=$ 1\] 可用于通过光学序列重复自旋传输，同时改变步长。

(a) 绘制维恩滤波器出口处的粒子位置和角度以及自旋旋转角度的变化图，作为积分步长的函数，其中 $E_Y$ 和 $B_Z$ 保持恒定（在其理论值）。

(b) 生成$E_Y$ 和$B_Z$（使用FIT 发现）所需的变化图，以恢复直线轨迹和$30^compose$ 自旋旋转，作为积分步长的函数。

#exer("12.15", [添加边缘场])

解答 12.15。

要模拟边缘场，请使用 Enge 边缘场系数值

#eqblock($
C_0 = 0.2401 thin C_1 = 1.8639 thin C_2 = - 0.5572 thin C_3 = 0.3904 thin C_4 = C_5 = 0
$)

(a) 首先，在50厘米路段的入口和出口处取$lambda_E = lambda_B = 5$厘米。

确定两端数值积分范围$X_E$ 和$X_S$ 的合适值。

确定积分步长。

(b) $lambda_E$ 和 $lambda_B$ 通常是不同的，特别是由于不同的间隙高度。结果是理论场值，特别是条件$E_Y = v thin B_Z$，不再确保直线轨迹。

计算$delta E_Y / E_Y$ 和$delta B_Z / B_Z$ 场调整（适合于恢复粒子轨迹和$30^compose$ 自旋旋转）对场衰减程度比$lambda_B / lambda_E$ 的依赖性。 FIT 可用于查找$E_Y$ 和$B_Z$，REBELOTE 可用于在$lambda_B$ 的先前更改的情况下重复序列。

针对不同的$lambda_B / lambda_E$ 值，生成沿维恩滤波器的样本参考轨迹 Y(X) 图表。根据 FIT 程序检查自旋旋转角度。

#exer("12.16", [6D 偏振束的传输])

解答 12.16。

通过维恩滤波器发射$10^4$ 电子束，其归一化均方根发射度$beta gamma epsilon_Y = beta gamma epsilon_Z = 10 pi mu$m，高斯横向密度截断为 4 sigma，动量在$[ - 10^(- 4) thin + 10^(- 4) ]$ 上均匀分布。 MCOBJET\[KOBJ=3\] 可用于生成这一堆。

跨 Wien 滤波器生成样本轨迹以及 $E_Y ( s )$ 和 $B_Z ( s )$ 场。

在完整的 3 段 1.5 m 维恩滤波器的下游端产生相空间和投影密度、自旋旋转和密度。

#heading(level: 3, outlined: true, bookmarked: true)[12.3.6　同步辐射]

#exer("12.17", [长 FFAG 束流线中的同步辐射])

请参阅“eRHIC 22 GeV ERL。同步辐射。偏振”，线性 FFAG 束流线，练习 11.2。

#heading(level: 2, outlined: true, bookmarked: true)[12.4　本章习题解答：束流线]

#heading(level: 3, outlined: true, bookmarked: true)[12.4.1　束流扩展器]

#exer("12.1", [构建扩束器生产线])

(a) 扩展线操作。

表 12.1 中描述的扩展器/均匀器生产线的操作方式如下（参见第 12.2.1 节）。

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [在线下游端（目标）：束流发散为零，横向尺寸为几毫米到厘米（图 12.25）。四个四极透镜 QPL3-0 经过调谐以调整四个变量：$alpha_(Y thin Z) thin beta_(Y thin Z)$。最后一个 3 m 长的部分 SD1LB-SD1LA 包括两个扫描偶极子：水平 (BH) 和垂直 (BV)。],
    [•], [目标处的束流均匀化：每个横向尺寸需要一个八极子，它们单独调谐；水平（分别是垂直）均匀化八极子位于大$beta_Y$（分别是水平腰和大$beta_Z$）区域中的垂直束腰处。],
    [•], [生产线上游端：包括GANIL G4 生产线的下游端，其作用是将GANIL 束流与下游扩展器/均匀器部分相匹配。为此，可使用六个四极透镜：G4 四极透镜 Q21–Q24 和另外两个四极透镜 Q25 和 Q26，以实现光学设置的灵活性。],
  )
]

(b) 光学序列的模拟

表 12.1 数据产生的光学序列在表 12.5 中给出。它从 OBJET\[KOBJ $=$ 6.1\] 开始，它创建一个 102 个粒子样本，用于通过 MATRIX 计算高达 3 阶的线的传输系数。后者可以在序列的末尾找到。参考刚度设置为 $B rho_(upright("ref")) equiv B O R O = 1000$ kG cm，因为梁的实际刚度在这里并不重要。采用 $B O R O = 1000$ kG cm 的一个优点是，以 $R_0 = 10$ cm 为四极透镜的参考半径，极点处的场与单元的强度一致：

#eqblock($
upright("Strength K") thin [ upright("m")^(- 2) ] = frac(B_(upright("pole")) [ upright("kG") ] / upright("R")_0 upright("[cm]"), upright("B") rho upright("[kG cm]"))
$)

#tabimg("12.5", [仿真输入数据文件：扩展器/均匀化束流线G4\_beamLine.inc。均匀化八极子和 BEND 在此阶段关闭。该输入数据文件定义了两个段（使用 LABEL1）：一方面是 S\_G4 到 OH\_dwn，另一方面是 S\_G4 到 Target，以便在后续练习中的 INCLUDE 中使用。请注意，此文件可在 ZGOUBI SourceForge 存储库中找到：https:\//SourceForge.net/p/ZGOUBI/code/HEAD/tree/branches/exemples/book/ZGOUBIMaterial/beamLines/expander/MATRIX\_O3/], "figures/tab_12_5.png", width: 90%)

(c) 运输系数。

传输系数可以在 ZGOUBI.res 执行列表中找到，位于文件底部的 MATRIX 下。表 12.6 给出了摘录。请注意，可以使用 OBJET\[KOBJ $=$ 6\] 获得高达二阶的传输系数，它生成一个临时 61 粒子样本以供 MATRIX 计算。 OBJET\[KOBJ $=$ 6.1\] 生成 102 个粒子样本，用于计算高达三阶的传输系数。

#exer("12.2", [扩展线光学元件])

(a) 从开始到结束的一些轨迹。

表 12.5 的模拟输入数据文件用于沿线进行光线追迹并绘制粒子坐标。唯一需要的更改是将 OBJET 替换为以下 MCOBJET：

#codefig("figures/fig_12_26.png", width: 90%)

为了在射线追踪期间将粒子坐标记录到 ZGOUBI.plt 中，使用全局命令 OPTIONS\[IOPT $=$ 1, NBOP=1, .plt IL$=$ 2\] 将所有镜头中的 IL 设置为 2。正是出于这个原因，使用 DRIFT\[split, IL $=$ 2\] 在一些漂移中添加了 split 命令。图 12.27 给出了在水平面和垂直面中穿过该线的 80 条轨迹图。

#tabimg("12.6", [表 12.5 的模拟文件结果。这些是 ZGOUBI.res 输出文件的摘录，因简短而被截断], "figures/tab_12_6.png", width: 90%)

#fig("12.27", [通过扩展器束流线的轨迹。左：水平面；右：垂直平面。注意不同的垂直比例。水平均匀化八极杆（OH）位于水平偏移大、垂直偏移小的位置，垂直八极杆（OV）则相反。使用zpop获得的图表：菜单7； 1/1 打开ZGOUBI.plt； 2/\[6, 2\] 选择 Y 与距离（或 2/\[6, 4\] 选择 Z）； 7 绘制。选项 3/10/10 会将轨迹绘制为连续线，而当前默认的 3/10/9 绘制点，不连接逐步数据], "figures/fig_12_27.png", width: 86%)

(b) 光学功能。

可以采用不同的方法来计算光学函数。下面详细介绍两种可能性。

\- 第一种方法

OPTICS\[all, PRINT\] 允许传输光学函数的初始值。 OPTICS 的工作方式与 TWISS 类似，但 TWISS 假设序列是周期性结构，因此在序列开始时计算周期函数（使用式（14.49），而 OPTICS 没有做出该假设，因此需要提供这些信息。OBJET\[KOBJ $=$ 5.1\] 用于生成 13 个粒子示例，适用于 MATRIX 计算，因为 OPTICS 使用与 MATRIX 相同的 Fortran 例程来计算传输矩阵 OBJET\[KOBJ $=$ 5.1\] 还允许提供光学函数的初始值。 OPTICS\[all, PRINT\] 会导致在光学序列中的（几乎）所有关键字之后计算光学函数； ZGOUBI.OPTICS.out（与 TWISS 使光学函数记录在 ZGOUBI.TWISS.out 中的方式类似）表 12.7 中给出了该模拟的输入数据文件。

ZGOUBI 工具箱中的 gnuplot 脚本文件 gnuplot\_OPTICS.gnu \[31\]，可用于绘制 ZGOUBI.OPTICS.out 内容；使用 SYSTEM 命令调用该脚本（表 12.7）。 OPTICS 计算也是一个检查的机会

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [参考轨道的值，根据该值计算传输系数和所得光学函数，],
    [•], [运动数值积分的非辛程度，例如通过一阶映射行列式。],
  )
]

通过 SYSTEM 命令执行表 12.7 模拟文件所产生的图形如图 12.28 所示。

#tabimg("12.7", [模拟输入数据文件：使用 OPTICS 计算沿扩展器/均匀化束流线的光学函数。该输入数据文件包括表 12.5 的 G4\_beamLine.inc 文件中的段 SYSTEM 下的第一个 gnuplot 脚本绘制了从 ZGOUBI.OPTICS.out 读取的光学函数（图 12.28）；第二个gnuplot脚本（在ZGOUBI工具箱中找到）利用betaFromPlt来传输光学函数，并绘制后者（图12.29）], "figures/tab_12_7.png", width: 90%)

#fig("12.28", [左：沿扩展线的光学函数，目标处$beta_Z = 10$ m 的情况。右：一阶映射行列式与 1 仅有微弱差异 - 请注意，对 1 的差异的贡献是插值方法的有限精度 \[30，参见 1\]。 MATRIX\] 根据 13 个粒子样本的坐标计算传输系数], "figures/fig_12_28.png", width: 86%)

\- 第二种方法

输入模拟文件与第一种方法相同，表12.7。设置 OPTIONS\[.plt, IL $=$ 2\]，取消注释（如果有注释）拆分命令 DRIFT\[split, IL $=$ 2\] 在存在的各种漂移中，这将导致逐步数据记录在 ZGOUBI.plt 中。这允许使用 ZGOUBI 工具箱 \[32\] 中的后处理工具 betaFromPlt，从 ZGOUBI.plt 中读取的逐步数据计算光学函数。 SYSTEM 下的第二个 gnuplot 脚本（表 12.7）也在 ZGOUBI 工具箱 \[32\] 中找到，它执行两个任务，首先是对 betaFromPlt 的系统调用，然后绘制结果 betaFromPlt.out 的内容。结果图如图 12.29 所示。

#fig("12.29", [沿扩展线的光学功能。在 ZGOUBI.plt 中读取跨光学元件的逐步粒子坐标，它们允许计算从原点 $s_0$ 到 s 的传输矩阵 $[ T_(i j) ] ( s arrow.l s_0 )$，从而允许传输束流矩阵 $sigma ( s ) = [ T_(i j) ] ( s arrow.l s_0 ) sigma ( s_0 ) std.math.accent([ T_(i j) ], ̃) ( s arrow.l s_0 )$], "figures/fig_12_29.png", width: 86%)

目标处的束流矩阵

这是 OPTICS\[all\] 的结果：沿着束流线在所有光学元件处释放束流矩阵。目标处的波束矩阵位于 ZGOUBI.res 执行列表的底部：

#codefig("figures/fig_12_30.png", width: 90%)

垂直贝塔函数在目标处取值$beta_Z = 9.997$ m，这决定了存在垂直八极杆（式（12.2））时矩形的垂直尺寸。可以观察到$alpha_Y = alpha_Z = 0$，线性设置（八极杆关闭）的束流椭圆是直立的。

$beta_Z = 100 thin 300 thin 500$ 的光学功能和目标处 700 m

它们是使用表 12.7 的模拟输入文件如上生成的。扩展器/均匀化部分（表 12.5）的四极透镜中的场值在表 12.2 中给出。需要对目标处的每个$beta_Z$值重复进行仿真。结果如图 12.30 所示。

从 OPTICS\[all, PRINT\] 获得的波束矩阵记录在 ZGOUBI.OPTICS.out 中，它们在 TARGET 处的值可以在文件底部找到，也可以在 ZGOUBI.res 执行列表的底部找到，并与预期值进行检查，即，

#eqblock($
alpha_Y = alpha_Z = 0 wide beta_Y = 3 thin upright("m in all cases; ") beta_Z = 100 thin 300 thin 500 upright(" and ") 700 thin upright("m")
$)

#fig("12.30", [沿扩展器线的光学函数，对于$beta_Z = 100 thin 300 thin 500$ 和目标处 700 m，使用 ZGOUBI.plt 逐步射线追踪数据来计算束流矩阵传输 $sigma ( s ) = T ( s arrow.l s_0 ) sigma ( s_0 ) tilde(T) ( s arrow.l s_0 )$], "figures/fig_12_31.png", width: 86%)

#exer("12.3", [横向均匀化；束流扫描])

当水平八极杆关闭时，目标处的束流保持其高斯水平密度，均方根宽度$sigma_x = ( beta_x epsilon_x / pi )^(1 / 2) approx ( 3 times 0.05 times 10^(- 6) )^(1 / 2) = 0.4 times 10^(- 3)$ m ；由于垂直八极杆，垂直束流轮廓是均匀的，并且总范围$Delta Z$从毫米到几厘米范围取决于$beta_z$（式（12.4）.

(a) 垂直八极场值。

在目标处获得均匀垂直密度所需的 OV 八极积分强度通过以下公式确定

#eqblock($
K_3 L|_(upright("OV")) = frac(1, 12 epsilon_z beta_l^2) frac(cos^3 Delta phi.alt, sin Delta phi.alt)
$)

式（12.7） 的简化形式。在目标处$beta_Z$值的五种不同情况下（即光斑尺寸的五种不同情况），八极透镜处的电子感应加速器振幅值$beta_l$以及从八极到目标的垂直相位超前值$Delta phi.alt$取自光学函数值，如问题 (d) 中生成的 ZGOUBI.OPTICS.out 或 ZGOUBI.res 文件。如此确定的场值可以在 MULTIPOL\[LABEL1 $=$ OV\] 下找到，它们在表 12.8 中进行了概括；它们出现在仿真输入数据文件中的 SCALING\[MULTIPOL OV\] 下，表 12.9。

#tabcap("12.8")[补充表 12.2：束流均匀化的八极强度]
#block(width: 100%, above: 0.3em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
  #set text(size: 8.2pt)
  #table(
    columns: (3fr, 3fr, 9fr, 9fr, 10fr, 9fr, 9fr,),
    align: left + top,
    inset: 3pt,
    stroke: none,
    table.hline(stroke: 0.7pt),
    [], [], table.cell(colspan: 5)[$beta_z$ 目标 (米)],
    [], [], [ 10 ], [ 100 ], [ 300 ], [ 500 ], [ 700 ],
    [八极], [米$""^(- 4)$], [ 0.2 ], [ −3.8 ], [ −2.49539 ], [ −2.8696 ], [ −4.1106 ],
    table.hline(stroke: 0.7pt),
  )
]

扫描偶极子中的场值（表 12.5）由几何数据确定，图 12.25。这些值可在 SCALING 关键字下的 BEND/BH 和 BEND/BV 下找到。

表 12.9 中给出了该扫描模拟的输入数据文件。扫描结果图如图 12.25 所示。

#tabimg("12.9", [模拟输入数据文件：在目标上扫描的矩形光斑（图12.25）。引入 SCALING 是为了允许根据五个不同时间的磁场值对从第 1 遍到第 20 遍的磁体中的磁场进行插值。通过次数指定为 REBELOTE\[NRBLT $=$ 19\]。包含的段 \[S\_G4:OH\_dwn\] 是从 G4\_beamLine.inc 文件（表 12.5）中获取的。从 QV 开始的所有四极透镜中的场以及 MULTIPOL\[LABEL1 $=$ OV\] 中的 B3（八极）分量均设置为 1，并使用 SCALING 标度到适当的值：这允许在 19 遍中的每一遍中改变这些值，以获得适当的图像尺寸和均匀的垂直密度。请注意，此文件以及 练习 12.4 中动画的 gnuplot 脚本可在 ZGOUBI SourceForge 存储库中找到，网址为 https:\//SourceForge.net/p/ZGOUBI/code/HEAD/tree/branches/exemples/book/ZGOUBIMaterial/beamLines/expander/rectangleSweep/], "figures/tab_12_9.png", width: 90%)

(b) 二维均匀展开。

必须重新计算 QV 和 QPL3 到 QPL0 透镜的正确设置，以获得$6 times 6 upright(thin) upright("cm")^2$ 方形束流横截面。特别是水平面和垂直面都必须满足式（12.4）。八极强度源自式（12.7）。这样获得的场值可以在模拟数据文件的 SCALING 下找到（表 12.10）。

#tabimg("12.10", [仿真输入数据文件：目标处的均匀二维束流横截面（图 12.31）。标度用于设置各种磁铁的适当磁场值。包含的段 \[S\_G4:OH\_dwn\] 被抓取用于 G4\_beamLine.inc 文件（表 12.5）。 HISTO\[PRINT\] 命令将粒子密度直方图记录到 ZGOUBI.HISTO.out], "figures/tab_12_10.png", width: 90%)

#fig("12.31", [目标处的二维均匀束流横截面和投影直方图], "figures/fig_12_32.png", width: 86%)

(c) 沿线的直方图

使用 HISTO\[PRINT\] 获得沿线的横向束流密度图，这会将粒子密度直方图的日志记录到 ZGOUBI.HISTO.out。三个 HISTO 已插入到仿真数据文件中（表 12.10），使用 gnuplot 绘制它们的结果，作为仿真文件输入的一部分（SYSTEM 关键字），图 12.32。这些直方图也记录在 ZGOUBI.res 执行列表中，表 12.11。

#fig("12.32", [QPL1入口(1)、QPL0入口(2)和出口(3)的水平束流密度直方图], "figures/fig_12_33.png", width: 86%)

#tabimg("12.11", [HISTO 关键字的结果，在 ZGOUBI.res 执行列表中。 QPL0出口处的直方图，这里], "figures/tab_12_11.png", width: 90%)

#exer("12.4", [动画：均匀束流横向扫描])

图 12.25 中的冻结矩形扫描动画是通过绘制运行表 12.9 的扫描模拟生成的 ZGOUBI.fai 文件的内容获得的。一个可能的 gnuplot 脚本是：

#codefig("figures/fig_12_34.png", width: 90%)

#heading(level: 3, outlined: true, bookmarked: true)[12.4.2　纳米探针 $bold("E") thin bold("B")$ 终聚焦双透镜消色差系统]

#exer("12.5", [构建终聚焦双人合体])

(a) 光学序列。轨迹和传输矩阵。

仿真输入数据文件如表 12.12 所示，遵循图 12.26 所示的方案。请注意在 OBJET 中使用 KOBJ $=$ 6，它创建了 61 条光线，因此允许通过 MATRIX 将传输系数计算为坐标中的二阶（使用 KOBJ $=$ 6.1 将创建 102 条光线并允许额外计算三阶传输系数）。

#tabimg("12.12", [模拟输入数据文件：最终双透镜消色差透镜。 FIT 程序用于调整两个四极透镜中的场值，以确保 25 cm 的图像距离。一旦 FIT 完成，执行指针将按顺序继续执行，到达 MATRIX、DRIFT 以及随后可能出现的任何内容。请注意，此文件可在 ZGOUBI SourceForge 存储库中找到：https:\//SourceForge.net/p/ZGOUBI/code/HEAD/tree/branches/exemples/book/ZGOUBIMaterial/beamLines/nanoProbeAchromat/animation/], "figures/tab_12_12.png", width: 90%)

从 ZGOUBI.res 执行列表中，得到的一阶传输矩阵 $[ R_(i j) ]$ 如下：

#codefig("figures/fig_12_35.png", width: 90%)

可以验证$R_12 approx 0$和$R_34 approx 0$，位于四极双透镜峰下游25 cm处的图像的条件。这两个约束是通过 FIT 程序（表 12.12）通过改变四极子中的磁场来实现的。

二阶横向几何系数似乎全部为空。非耦合色品系数$T_(1 - 2 thin 1 - 2 thin 6)$、$T_(3 - 4 thin 3 - 4 thin 6)$和$T_(1 - 4 thin 6 thin 6)$非零，即在ZGOUBI.res中：

#codefig("figures/fig_12_36.png", width: 90%)

图 12.33 显示了 61 条近轴光线的投影坐标，用于计算整个光学系统的二阶传输系数。表 12.13 中给出了用于此目的的 gnuplot 脚本。

#fig("12.33", [用于计算二阶传输系数的 61 条近轴光线穿过光学系统从物体到像平面下游 20 厘米的投影坐标 Y(X) 和 Z(X)（X 是沿光轴的距离）。垂直条具体化了四极子和（最右边的条）近轴图像平面的位置], "figures/fig_12_37.png", width: 86%)

#tabimg("12.13", [获取图12.33的gnuplot脚本：沿光学系统的近轴光线的投影坐标], "figures/tab_12_13.png", width: 76.3%)

(b) 光学成像。腰部的位置。

表 12.14 给出了生成所需随机对象并执行跟踪的输入数据文件。

表 12.15 中给出的 gnuplot 脚本用于生成图 12.34，其中显示了由 MCOBJET 关键字产生的初始水平和垂直高斯角分布以及动量均匀分布。

IMAGE 和 IMAGEZ 关键字允许确认图像的位置，该位置似乎位于轴上 (Y $=$ Z $=$ 0)，并且分别对于水平和垂直图像，$Delta X = - 47 thin mu$m 和$Delta X = - 13 thin mu$m 位于设计位置上游，与距第二个四极透镜的预期 25 厘米距离相比存在微小差异。有关水平和垂直图像定位的其他信息可以分别在 ZGOUBI.res 执行列表中的 IMAGE 和 IMAGEZ 下找到，例如：

#codefig("figures/fig_12_38.png", width: 90%)

#tabimg("12.14", [模拟输入数据文件：规则磁性四极双峰的情况，从物体到图像的射线追踪，$5 times 10^3$ H+ 离子。图像处的坐标记录在 ZGOUBI.fai 中。表 12.12 中给出了包含的文件 Q12\_hardEdge.inc], "figures/tab_12_14.png", width: 90%)

图 12.35 显示了像平面上的水平和垂直相空间。由于束流动量分布，它们具有较宽的 Y 范围。

#tabimg("12.15", [用于获取图 12.34 的 gnuplot 脚本：初始水平和垂直高斯分布，以及均匀动量分布。数据从 ZGOUBI.HISTO.out 读取，由 HISTO 命令生成（表 12.14）], "figures/tab_12_15.png", width: 90%)

#fig("12.34", [从上到下：初始水平角和垂直角的高斯分布；根据表 12.14 中 MCOBJET\[KOBJ $=$ 1\] 定义的均匀动量分布], "figures/fig_12_39.png", width: 60.3%)

#fig("12.35", [像平面上的水平（左）和垂直（右）相空间。 V形大范围肖像：常规磁性四极双透镜透镜的情况。 S形人像：$bold(" E") thin bold(" B")$双透镜透镜的情况，二阶色差已被取消，仅保留四极子典型的三阶几何像差。使用zpop获得的图表：菜单7； 1/5 打开ZGOUBI.fai； 2/\[2,3\]选择$Y thin Y'$坐标，2\[4/5\]选择$Z thin Z'$坐标； 7 绘制], "figures/fig_12_40.png", width: 86%)

(c) 使用静电双透镜透镜。

练习可以使用表 12.12 的模拟输入数据文件，为 $bold(" E") thin bold(" B")$ 四极透镜中的场的 E 分量设置适当的值，而 B 设置为零。可以应用相同的程序来重现 (a) 和 (b) 练习及其结果。

#exer("12.6", [$arrow(E) thin arrow(B)$ 镜头，硬边型号])

(a) E 和 B 值。运输矩阵。

表 12.16 给出了 E 场和 B 场设置的束流光学模型，并遵循图 12.26 中给出的几何结构。

寻找 QF 和 QD 四极透镜的初始 ($phi.alt_F thin B_F )$, ($phi.alt_D thin B_D )$) 电势和磁场值，需要对两个四极透镜中的每一个求解 2 个具有 2 个未知数的方程，而练习 12.5 告诉我们所需的组合 E、B 聚焦强度，以获得图像平面的正确定位（下游 25 厘米）总之，根据 式（12.12），与 $phi.alt = 0$ 情况 (练习 12.5) 相比，B 基本上需要加倍。

在此初步设置之后，FIT 然后负责对 ($phi.alt_F thin B_F )$ 和 ($phi.alt_D thin B_D )$) 进行微调，聚焦强度根据表 12.16 的假设计算，即质子，$B rho = 20.435$ T m ，因此$W = 20$ keV，极尖半径取为$a = 0.1$ m，则 FIT 过程产生电势 $phi.alt_(F thin D)$ 以及电势和场 $B_(F thin D)$，使得

#eqblock($
cases(delim: "{",
  phi.alt_F & = - 927.33 thin upright(V),
  B_F & = 0.18950 thin upright(T) arrow.r.double K_(F thin e) = frac(phi.alt_F, a W) = - 46.367 thin m^(- 2),
  K_(F thin m) & = frac(B_F, a B rho) = 92.732 thin m^(- 2) arrow.r.double K_(F thin m) = - 2 K_(F thin e)
)
$)

#eqblock($
cases(delim: "{",
  phi.alt_D & = 1378 thin upright(V),
  B_D & = - 0.28159 thin upright(T) arrow.r.double K_(D thin e) = frac(phi.alt_D, a W) = 68.9017 thin m^(- 2),
  K_(D thin m) & = frac(B_D, a B rho) = - 137.80 thin m^(- 2) arrow.r.double K_(D thin m) = - 2 K_(D thin e)
)
$)

从 ZGOUBI.res 执行列表中，得到的一阶传输矩阵 $[ R_(i j) ]$ 如下：

#codefig("figures/fig_12_41.png", width: 90%)

可以验证$R_12 = 0$和$R_34 = 0$，位于四极双透镜峰下游25cm处的图像的条件。

ZGOUBI.res 执行列表中的二阶矩阵显示所有色品系数现在为零，

#codefig("figures/fig_12_42.png", width: 90%)

#tabimg("12.16", [仿真输入数据文件：最终的$bold(" E") thin bold(" B")$ 双透镜消色差透镜，在硬边四极场模型中。 FIT 程序调整两个四极透镜中的 E 和 B 场值，以确保精确的 25 cm 图像距离和零二阶色品系数], "figures/tab_12_16.png", width: 90%)

(b) 点扩散函数。

现在通过消色差透镜跟踪 5,000 个粒子，目的是突出在束流中存在动量扩散的情况下消除二阶色差的效果。

输入数据文件与 练习 12.5 类似，但具有更新的 $phi.alt$ 和 $B$ 组件（表 12.17）。

#tabimg("12.17", [模拟输入数据文件：消色差四极双透镜透镜的情况，从物体到图像的射线追踪，$5 times 10^3$ H+ 离子。图像处的坐标记录在 ZGOUBI.fai 中。 Q1 和 Q2 四极透镜中电势和 B 场设置的详细信息在表底部给出], "figures/tab_12_17.png", width: 87.0%)

图 12.35 显示了像平面处的水平和垂直相空间，它们已与磁性四极双峰情况产生的相空间叠加以进行比较。由于组合 $bold(" E") thin bold(" B")$ 场消除了二阶色差，前者的 Y 范围要窄得多。 IMAGE 和 IMAGEZ 关键字详细说明了较小的图像尺寸，分别是水平和垂直：

#codefig("figures/fig_12_43.png", width: 90%)

#exer("12.7", [$arrow(E) thin arrow(B)$ 镜头，带边缘场])

添加边缘场，考虑到不切实际的大 5 厘米孔径，以增强可能的不利影响。否则，将保持相同的几何形状（图 12.26）。

(a) E 和 B 值；传输矩阵

对于同一位置的近轴图像以及取消的色品系数，查找透镜 E 和 B 分量的新值需要重新运行 FIT 程序。

对应的输入文件如表12.18所示。这里再次一次性执行完整的 FIT（近轴像平面的定位，同时消除二阶色差），从早期匹配的硬边缘模型中获取起始场值。

#tabimg("12.18", [模拟输入数据文件：最终双透镜消色差透镜，考虑 E 和 B 边缘场（$X_E = X_S = 9 thin upright("cm") thin lambda_E = lambda_S = 5$ cm，$E_2 = E_3 = 1$，对于 E 和 B 场，均为四极）。 FIT 过程调整四极透镜中的场值，同时确保 25 厘米图像距离和消除色差的约束 - 一旦 FIT 完成，就进行矩阵计算，以允许检查二阶色品系数，预期为空], "figures/tab_12_18.png", width: 64.7%)

图像中生成的一阶传输矩阵$[ R_(i j) ]$，可在 ZGOUBI.res 执行列表中的 MATRIX 下找到，如下所示：

#codefig("figures/fig_12_44.png", width: 90%)

可以验证$R_12 = 0$ 和$R_34 = 0$，位于四极双峰下游25 cm 处的图像的条件。

ZGOUBI.res 执行列表中的二阶矩阵显示所有色品系数均为零：

#codefig("figures/fig_12_45.png", width: 90%)

#fig("12.36", [场分量，使用 EBMULT 进行模拟，包括边缘场], "figures/fig_12_46.png", width: 53.2%)

(b) EBMULT 的场和衍生品

$bold(" E")_Z ( s )$ 和$bold(" B")_Z ( s )$ 场分量分别沿$( Y = 0 thin Z = 1 thin upright("cm") )$ 和$( Y = 1 thin upright("cm") thin Z = 0 )$ 线穿过双透镜峰，如图12.36 所示。出于这些图表的目的，使用 EBMULT\[IL = 2\] 将场记录在 ZGOUBI.plt 中。 （表 12.18）。为此跟踪两个粒子轨迹，使用 OPTIONS\[CONSTY ON\] 关键字强制直线：

#codefig("figures/fig_12_47.png", width: 90%)

请注意，强制直线轨迹通过光学元件的另一种方法是赋予粒子高刚性，例如 OBJET 下的$D approx 10^10$。

使用选项 EBMULT\[IL = 7\]，在运动的逐步积分过程中，跨磁性四极透镜双峰的场导数 $d^(i + j + k) bold(" E") / d X^i d Y^j d Z^k$ 和 $frac(d^(i + j + k) bold(B), d X^i d Y^j d Z^k)$ 会记录在 ZGOUBI.impdev.out 中。其中一些导数如图 12.37 所示，是使用表 12.19 中给出的 gnuplot 脚本生成的。

#fig("12.37", [场导数，使用 EBMULT 进行模拟，并包括边缘场。两个导数$partial B_Y / partial Z$和$partial B_Z / partial Y$在ZGOUBI中独立计算，它们确实叠加了，正如预期的那样；对于$partial E_Z / partial X$和$partial E_X / partial Z$，以及三个衍生物$partial^2 B_Z / partial X^2$、$partial^2 B_X / partial X d Z$和$partial^2 B_X / partial Z partial X$，也有相同的观察结果。标记之间的间隔是一个积分步骤], "figures/fig_12_48.png", width: 53.3%)

#exer("12.8", [动画：点扩散函数的动态挤压])

表 12.20 中的输入文件执行动量扩散的点对象图像的挤压（在 $d p / p i n [ - 10^(- 3) thin + 10^(- 3) ]$ 中一致）。挤压是通过缓慢打开四极透镜中的电气元件，同时缓慢减少磁性元件，以 30 个步骤达到最佳值来实现的（根据 REBELOTE\[NRBLT $=$ 30，IOPT $=$ 1\]）。 IOPT $=$ 1 选项允许 NPRM $=$ 4 相关参数发生变化，如 REBELOTE 下的四个“KEYWORD{LABEL1} 参数编号，范围”后续行所指定。

该动画的 gnuplot 脚本可以在表 12.20 的底部找到。它从 ZGOUBI.fai 读取数据。动画在一系列 31 个图像上循环播放。作为说明，第一幅图像（最大尺寸，E $=$ 0）和最终图像（最小尺寸，E 和 B 设置为消除色差）以及两个中间步骤如图 12.38 所示。

#heading(level: 3, outlined: true, bookmarked: true)[12.4.3　$pi arrow.r mu + nu$ 飞行衰变与束团密度]

#exer("12.9", [父介子束])

(a) 介子动量密度

表 12.21 给出了模拟沿线横梁密度的输入数据文件。这是图 12.9 的母介子束情况，初始随机均匀$p_pi i n [ 100 thin 500 ]$ MeV/c。数据列表包括一系列无场漂移，旨在生成π介子动量密度的$s$依赖性。

#tabimg("12.19", [生成图 12.37 的 gnuplot 脚本，$bold(" E") thin bold(" B")$ 四极双峰的场导数], "figures/tab_12_19.png", width: 90%)

#tabimg("12.20", [模拟输入数据文件：消色差四极双透镜透镜的情况，从物体到图像的射线追踪，$5 times 10^3$ H+ 离子。图像处的坐标记录在 ZGOUBI.fai 中。表底部给出了这些$bold(" E") thin bold(" B")$ Q1 和 Q2 四极透镜中电势和 B 场设置的详细信息。请注意，此文件及其扩展的 INCLUDE 以及动画的 gnuplot 脚本可在 ZGOUBI SourceForge 存储库中找到：https:\//SourceForge.net/p/ZGOUBI/code/HEAD/tree/branches/exemples/book/ZGOUBIMaterial/beamLines/nanoProbeAchromat/animation/], "figures/tab_12_20.png", width: 90%)

连续距离$s$ 处的非衰变π介子计数是从 HISTO\[PRINT\] 生成的 ZGOUBI.HISTO.out 文件中获得的，如图 12.39 所示。后者是使用表 12.22 中给出的 gnuplot 脚本生成的。 bin $[ p_pi thin p_pi + delta p_pi [$ 中的理论π介子计数写入 (式（12.17）

#eqn("12.32", $
delta N_(p_pi)|_s = bold("1")_(Delta p_pi) ( p_pi ) thin exp ( - eta s / p_pi ) thin N_0 thin delta p_pi
$)

并产生理论曲线$delta N_(p_pi) ( p_pi ) thin / thin N_0 delta p_pi$，叠加到图 12.39 中的跟踪结果。

顺便注意一下，$10^6$ pion Monte Carlo 模拟与随机均匀$p_pi i n [ 100 thin 500 ]$ MeV/c 的衰减距离为 $< s_pi > = 16.725$ m，因此满足理论期望

#eqblock($
< s_pi > = frac(integral_0^oo s thin d s integral_(p_(pi 1))^(p_(pi 2)) tilde(g)_(p_pi) ( p ) |_s d p, integral_0^oo d s integral_(p_(pi 1))^(p_(pi 2)) |_s d p)
$)

（与式（12.17）中的$tilde(g)_(p_pi) ( p ) |_s d p$。

#fig("12.38", [点物体图像的一系列四个连续视图，从 E $=$ 0 的最大尺寸压缩到最小尺寸的图像，无色差且具有优化的 E 和 B 值。这些快照取自动画的 30 系列（表 12.20）], "figures/fig_12_49.png", width: 86%)

#tabimg("12.21", [用于计算$tilde(g)_(p_pi) ( p_pi )|_s$密度的模拟输入数据文件（式（12.18）。轨道$10^4$超过40米的π介子。初始π介子动量分布是随机的，在$[ 100 thin 500 ]$ MeV/c中均匀分布], "figures/tab_12_21.png", width: 90%)

(b) 介子束动量

使用 REBELOTE\[NRBLT $=$ 11, IOPT $=$ 1\] 通过增加 $s$ 重复跟踪，获得蒙特卡罗模拟中超过 60 m 飞行距离的π介子束平均动量的演变。表 12.23 给出了该模拟的输入数据文件。结果如图 12.40 所示。

#exer("12.10", [介子束])

(a) 固定$p_(upright(pi))$ 时的μ子动量密度。再现图 12.11

表 12.24 给出了模拟 μ 子动量密度的输入数据文件。当 REBELOTE\[NRBLT, IOPT $=$ 1\] 重复时（NRBLT $=$ 2 个附加通道，总共三个不同的通道，即三个不同的初始π介子束动量），HISTO 逐个通道地累积粒子计数。

各种初始 $p_pi$ 值的 muon 计数是从 HISTO 关键字生成的 ZGOUBI.HISTO.out 文件中获得的，如图 12.41 所示（使用表 12.25 中给出的 gnuplot 脚本生成），与理论预期一致，图 12.11。

(b) μ子动量密度，$s$依赖性。再现图 12.12

用于模拟 μ 子衰减时沿线的 μ 子动量密度的输入数据文件源自练习 12.9，表 12.21，将 HISTO 下的“40 D 0 P”更改为“40 D 0 S”，以获得 S 次级粒子的直方图，而不是 P 初级粒子，并更改漂移长度。表 12.26 给出了生成的模拟文件。

不同距离处的μ介子计数$s$是从HISTO\[PRINT\]生成的ZGOUBI.HISTO.out文件中获得的。结果如图 12.42 所示，是使用表 12.26 的 gnuplot 脚本生成的，与图 12.12 一致。

#fig("12.39", [沿衰变通道连续 $s$ 的 π 介子 动量密度，来自叠加在理论曲线上的蒙特卡洛模拟（标记），式（12.32）（实线）。 $d p_pi = p_pi - p_(upright("ref"))$、$p_(upright("ref")) = 250$MeV/c], "figures/fig_12_50.png", width: 86%)

#tabimg("12.22", [$tilde(g)_(p_pi) ( p_pi )|_s$ pion 密度图的 gnuplot 脚本，从 ZGOUBI.HISTO.out 文件读取数据], "figures/tab_12_22.png", width: 90%)

#tabimg("12.23", [模拟输入数据文件：用于$macron(p)_pi ( s )$ 计算。跟踪 $10^3$ π介子随长度漂移的增加而变化。初始π介子动量分布是随机的，在 $[ 100 thin 500 ]$ MeV/c 中是均匀的], "figures/tab_12_23.png", width: 90%)

#fig("12.40", [蒙特卡罗模拟（标记）超过 60 m 飞行距离的π介子和介子束的平均动量。为了比较，叠加：来自式（12.18）的实线], "figures/fig_12_51.png", width: 86%)

#tabimg("12.24", [模拟输入数据文件：用于$g_(p_mu | p_pi) ( p_mu )$ 计算。在初始动量 $p_pi = 100 thin 250$ 和 $500$ MeV/c 的三种不同情况下，在一段距离 $s gt.double s_pi$ 上跟踪动量扩散为零的 $10^4$ 介子], "figures/tab_12_24.png", width: 90%)

#tabimg("12.25", [用于绘制 μ 子密度图的 Gnuplot 脚本，$g_(p_mu | p_pi) ( p_mu )$，母束动量为 100、250 或 500 MeV/c 的情况，从 ZGOUBI.HISTO.out 文件读取数据], "figures/tab_12_25.png", width: 90%)

#fig("12.41", [Mu 子动量密度 $g_(p_mu | p_pi) ( p_mu )$，对于 $p_pi = 100 thin 300$ 和 500 MeV/c，来自蒙特卡罗模拟], "figures/fig_12_52.png", width: 86%)

#tabimg("12.26", [用于计算$g_(p_mu) ( p_mu )|_s$的模拟输入数据文件。 $10^4$ 介子的衰变被追踪超过 80 米。初始π介子动量分布是随机的，在 $[ 100 thin 500 ]$ MeV/c 中是均匀的], "figures/tab_12_26.png", width: 90%)

#fig("12.42", [Mu 子动量密度。 $d p_mu = p_mu - p_(upright("ref"))$、$p_(upright("ref")) = 250 thin$MeV/c], "figures/fig_12_53.png", width: 86%)

(c) μ子束动量，平均

蒙特卡罗模拟中 μ 子束在 60 m 飞行距离内的平均动量演化如图 12.40 所示。

它是通过重复 s 距离跟踪而获得的，将 $s$ 增加到 60 m，使用表 12.23 中的 pion 案例数据文件，其中 HISTO 下的“40 D 0 P”（对于父粒子）更改为“40 D 0 S”（对于次级粒子）。

(d) 纵向μ子相空间。再现图 12.13

该模拟是使用表 12.26 中给出的输入数据文件（已作必要修改）执行的，如下所示：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [将父π介子初始动量区间更改为$p_pi i n [ 200 thin 400 ]$ MeV/c，],
    [•], [在 DRIFT\[LABEL1 $=$ s\_20m\] 之后引入和附加 20 m DRIFT，],
    [•], [后接 FAISCNL 或 FAISTORE\[FNAME $=$ ZGOUBI.fai\]，以便在 ZGOUBI.fai 中获取 s $=$ 40 m 处的粒子数据。],
  )
]

$s = 40$ m 处的纵向簇群$g_(t_mu thin E_mu) ( t_mu thin E_mu ) |_s$ 图如图 12.43 所示，与图 12.13 一致。

#fig("12.43", [μ 子 纵向相空间 $g_(t_mu thin E_mu) ( t_mu thin E_mu ) |_s$ 在 $s = 40$ m，来自蒙特卡洛模拟，以及沿轴的投影密度。 μ子束右侧的细弧是幸存的π介子束], "figures/fig_12_54.png", width: 86%)

#heading(level: 3, outlined: true, bookmarked: true)[12.4.4　π 介子漏斗与 μ 子 FODO 收集通道]

#exer("12.11", [束流线模拟])

(a) 参考轨迹、传输矩阵、相空间不变量。

完整收集通道、漏斗+FODO 线的模拟输入数据文件（如 12.3 中所述）如表 12.27 所示。数据包括 OBJET\[BORO $=$ 833.91, KOBJ $=$ 5\]，用于 MATRIX 计算传输系数。参考刚性BORO$=$833.91kG.cm对应于250MeVπ介子；然而，光轴（即漏斗中的偏心光轴，以及沿 FODO 通道中四极透镜中心的参考轴）对应于 $1.2 times 833.91$ kG.cm，或 300 MeV/c pion（因此，在 OBJET\[KOBJ 下，D=1.2 13 粒子组的相对动量） $=$ 5\]，表 12.27）。

#tabimg("12.27", [束流线的模拟输入数据文件，包括上游π介子漏斗部分和下游μ子FODO收集通道。该序列包括 FODO 通道基本单元的 14 个副本，取自文件 FODOCell\_piCollect.inc（表 12.28），其中段 \[\#S\_muonFODOCell:\#E\_muonFODOCell\] 使用 LABEL1 定义。该文件在后续的 INCLUDE 中以opticalSequence.inc 的名称使用。对于可能的进一步数据分析或图表，请使用 OPTIONS\[.plt, IL $=$ 2\] 和/或 DRFIT\[split, IL $=$ 2\] 在 ZGOUBI.plt 中记录粒子数据，随着数值积分的进行逐步进行。请注意，此文件可在 ZGOUBI SourceForge 存储库中找到：https:\//SourceForge.net/p/ZGOUBI/code/HEAD/tree/branches/exemples/book/ZGOUBIMaterial/beamLines/muonCollectChannel/], "figures/tab_12_27.png", width: 90%)

#fig("12.44", [沿 μ 子收集通道漏斗部分的参考 300 MeV/c（π 介子）轨迹。使用zpop获得的图表：菜单7； 1/1 打开ZGOUBI.plt； 2/\[6, 2\] 选择 $Y$ 与距离], "figures/fig_12_55.png", width: 86%)

#tabimg("12.28", [14 单元 μ 子收集通道的一个单元的模拟输入数据文件。这是表 12.27 中包含的 FODO 单元段 \[\#S\_muonFODOCell:\#E\_muonFODOCell\]], "figures/tab_12_28.png", width: 76.3%)

图12.44 显示了沿着漏斗部分的参考轨迹，它是零之外，沿着FODO 通道。从 ZGOUBI.res 执行列表中，行尾处生成的一阶传输矩阵 $[ R_(i j) ]$ (s $=$ 31.1291475 m) 如下：

#codefig("figures/fig_12_56.png", width: 90%)

(b) 光学函数，

#tabimg("12.29", [沿漏斗+FODO 通道传输光学功能的模拟输入数据文件。该序列包括从 LABEL1 $=$ S\_NF\_Funnel 出现到 LABEL1 $=$ E\_NF\_FODO 出现的段，如表 12.27 中所定义。 SYSTEM 命令生成沿线的光学函数图（图 12.45）], "figures/tab_12_29.png", width: 90%)

#fig("12.45", [沿 μ 子收集通道的光学函数，参考刚度 833.91 kG.cm（300 MeV/c pions）。使用 gnuplot\_OPTICS.gnu 获得的图表 \[31\]], "figures/fig_12_57.png", width: 86%)

由表12.29的模拟数据文件计算并记录在ZGOUBI.OPTICS.out中。图 12.45 给出了一个图表，它求助于 gnuplot\_OPTICS.gnu，这是 ZGOUBI 工具箱 \[31\] 中的一个脚本。在从粒子轨迹推导传输系数和光学函数时，最好关注从 s=0 到当前 $s$ 的一阶传输矩阵 $T ( s arrow.l 0 )$ 的决定因素；正如预期的那样，它们如图 12.46 所示，与 1 略有不同。请注意，一阶系数是通过多项式插值计算的，其贡献于偏离值 1。

漏斗末端和FODO 通道末端的光学函数值如表12.30 所示。

#fig("12.46", [一阶传输矩阵 $T ( s arrow.l 0 )$ 的水平和垂直行列式的演化，从 s=0 沿线到当前横坐标 $s$。它们由 OPTICS 根据 OBJET\[KOBJ $=$ 5.1\] 生成的 13 个轨迹计算得出], "figures/fig_12_58.png", width: 86%)

#tabimg("12.30", [ZGOUBI.res 执行列表中生产线起点、漏斗终点和 FODO 通道终点的光学功能], "figures/tab_12_30.png", width: 90%)

(c) 相空间椭圆。如果粒子运动是近轴运动，则运动不变量仍为椭圆。然而，这里考虑较大的初始不变值：$epsilon_Y / pi = epsilon_Z / pi = 2.5$ mm，以及较大的动量偏移（跟踪 250 和 400 MeV/c，参考 300 MeV/c）。椭圆不变量沿线的扭曲是预期的。

#tabimg("12.31", [模拟输入数据文件，用于沿漏斗 + FODO 通道传输一组 300 个水平或垂直不变量（在 OBJET 下）的粒子，由 $epsilon_Y / pi = epsilon_Z / pi = 2.5$ mm 和（表 12.4, 12.30）$alpha_Y = alpha_Z = 0$， $beta_Y = beta_Z = 4$米。该序列包括从 LABEL1 $=$ S\_NF\_Funnel 出现到 LABEL1 $=$ E\_NF\_FODO 出现的段，如表 12.27 中所定义。], "figures/tab_12_31.png", width: 90%)

OBJET\[KOBJ $=$ 8\] 用于生成适当的对象，即$epsilon_Y = 2.5 thin pi$ mm 不变量上的 300 个粒子。除了第一次通过 250 MeV/c 外，REBELOTE 还用于重复跟踪两次，分别为 D $=$ 1.2 和 1.6（300 和 400 MeV/c）。表 12.31 给出了模拟输入数据文件，μ 子收集通道末端的不变量结果如图 12.47 所示。

#exer("12.12", [束密度])

$10^4$ p 介子束及其子体衰变 μ 子沿漏斗+FODO 通道传输的模拟输入数据文件取自表 12.27（使用 INCLUDE），只需将蒙特卡洛对象定义 MCOBJET\[KOBJ=3\] 替换为之前的 OBJET\[KOBJ $=$ 5\]，而文件末尾的 MATRIX 可以被删除。表 12.32 给出了生成的仿真数据文件。

(a) 介子和介子轨迹样本。

沿线的 π 介子和 μ 介子轨迹样本如图 12.48 所示。

#fig("12.47", [FODO 通道末端的 100 个粒子在 250、300 和 400 MeV/c 处的扭曲不变量上。使用zpop获得的图表：菜单7； 1/5 打开ZGOUBI.fai； 2/\[2, 3\] 选择  相空间或 2/\[4, 5\] 选择 $( Z thin P )$ 相空间], "figures/fig_12_59.png", width: 86%)

#tabimg("12.32", [模拟输入数据文件，用于沿漏斗传输一堆 100 个 π 介子和衰变 μ 子，后面是 108 m FODO 通道。父粒子和子粒子分别在 PARTICUL 和 MCDESINT 下指定。 CHAMBR 定义了真空管开口。文件底部的 SYSTEM 命令使用 ZGOUBI 工具箱 \[33\] 中的 gnuplot 脚本 gnuplot\_Zplt\_sYZ.gnu 生成粒子沿线的 Y 和 Z 坐标图。], "figures/tab_12_32.png", width: 90%)

(b) 束密度。

使用表 12.32 的模拟输入数据文件进行跟踪。 MCOBJET下的π介子数改为$10^4$，横向发射度为高斯，截止为1-$sigma$，动量密度均匀，单位为$[ 200 thin 400 ]$ MeV/c。在此文件中，沿着漏斗，

INCLUDE\[5 \*opticalSequence.inc\[S\_NF\_FODO:E\_NF\_FODO\]\] 定义了一个 108 m FODO 通道。

$pi$、$mu$和$pi + mu$梁的平均动量演化如图12.49所示；理论曲线（在π介子密度的s依赖性的式（12.13）之后，针对μ介子密度的式（12.21））叠加进行比较。射线追踪平均动量较高，是由于 CHAMBR 定义的壁中低能 μ 子的损失。

起始、20 和 50 m 处的横向π介子束密度，以及 100m 处的横向介子束密度如图 12.50 所示。将理论密度叠加以进行比较。

#fig("12.48", [$pi$ 和 $mu$ 粒子沿收集通道的水平和垂直轨迹。当粒子衰变或撞击真空管时，π介子轨道就会停止，真空管的横向孔径由 CHAMBR 定义。当粒子撞击管道时，μ子轨道停止], "figures/fig_12_60.png", width: 86%)

#fig("12.49", [$pi$、$mu$ 和 $pi + mu$ 束流的平均束流动量（相对于 250 MeV/c）。点代表光学元件出口处幸存的介子。平滑曲线来自理论，假设无损耗传播。直方图（虚线）来自射线追踪，使用 zpop 获得，zpop 读取光学元件出口处的粒子数据，来自 ZGOUBI.fai], "figures/fig_12_61.png", width: 86%)

#fig("12.50", [漏斗入口处、20 和 50 m 处的 π 介子动量直方图，以及 100 m 处（三角形分布）μ 介子束的动量直方图。平滑曲线来自理论。直方图（虚线）来自射线追踪，使用 zpop：菜单 7 获得； 1/5 打开ZGOUBI.fai； 2/\[1,28\] 表示$p / p_(r e f)$的直方图； 7 绘制], "figures/fig_12_62.png", width: 86%)

(c) 相空间准直。

与收集通道末端的最大接受度相对应的相空间椭圆参数（居中和形状）可以使用 COLLIMA\[IFORM $=$ 14–16\] 确定。在时间-能量相空间和椭圆表面 $epsilon_l = 0.5 thin pi$eV s（截止于 $1 sigma$）的情况下，COLLIMA 的形式为

#codefig("figures/fig_12_63.png", width: 90%)

它位于表 12.32 光学序列的末尾。 图 12.51 显示了如此确定的四个不同的椭圆，其表面为 $epsilon_l = 0.1 thin 0.5 thin 1$ 和 $2 thin pi$eV s。

#fig("12.51", [时间-能量相空间中的最佳椭圆形状和定位，以实现 μ 子收集通道末端的最大接受度，适用于四种发射情况 $epsilon_l = 0.1 thin 0.5 thin 1$ 和 $2 thin pi$eV s], "figures/fig_12_64.png", width: 86%)

(d) 传输最大化。

它可以使用 FIT\[IC $=$ 5, I $=$ 4–6\]，它计算与出束流流匹配的均方根椭圆，以及通过它的传输，同时椭圆表面保持自由（其值是均方根匹配的结果）。传输最大化也可以使用 FIT\[IC $=$ 5, I $=$ 1–3\]；在这种情况下，FIT 仍然提供椭圆参数 $alpha_(Y thin Z thin s)$ 和 $beta_(Y thin Z thin s)$，但椭圆的表面是约束的一部分。

#heading(level: 3, outlined: true, bookmarked: true)[12.4.5　低能自旋旋转器]

#exer("12.13", [自旋旋转、自旋矩阵])

(a) E 和 B 设置。

0.5 m 长的 WIENFILT 设置适当的磁电 E 和 B 场值，以确保电子轨迹笔直和$theta_(upright("sp")) = 30^compose$ 自旋 Y 旋转。 E 和 B 由 式（12.27）（直线轨迹）和 式（12.30） 确定，产生以下贡献

#eqn("12.33", $
theta_(upright("sp")) = underbrace(( 1 + a gamma ) frac(B_Z L, B rho), 50.588^o upright("from") B_Z t o r q u e) - underbrace(gamma (frac(1, gamma + 1) + a) beta^2 frac(B_Z L, B rho), 20.588^o upright("from") E_Y t o r q u e) = 30^compose
$)

给定场值

#eqn("12.34", $
& B_Z = frac(B rho thin theta_(upright("sp")), L) thin #scale(x: 120%, y: 120%)[/] thin [1 + a gamma - gamma (frac(1, gamma + 1) + a) beta^2] = 0.00407378 thin upright("T")\
 & E_Y = v B_Z = 982939 thin upright("V/m")
$)

模拟输入文件如表 12.33 所示。它包括一个 FIT 程序，旨在第一个练习中，使用硬边场模型来确认理论 E 和 B 值。

#tabimg("12.33", [仿真输入数据文件 WFSegment\_FIT.inc：$350$ keV 电子直线轨迹，连同$30^compose$ 自旋旋转，穿过 3 段维恩滤波器的一个 0.5 m 段。初始E和B值可以取自式（12.34），这里将它们大约加倍，其唯一目的是突出FIT程序的效果。该文件包括 FIT 之后的自旋矩阵计算，因此仅在 FIT 完成时发生。该文件定义了光学序列段\#S\_WFSegment 到\#E\_WFSegment，以便在后续练习中包含。注意 Enge 边缘场模型 \[30，WIENFILT\] 中的 $C_0 - C_5$ Enge 系数值，设置为后续练习中使用的值。由于衰减参数值$X_E = lambda_(E_E) = lambda_(B_E) = 0$和$X_S = lambda_(E_S) = lambda_(B_S) = 0$，场模型在这里是锋利的], "figures/tab_12_33.png", width: 90%)

FIT过程的结果在ZGOUBI.res执行列表中如下：

#codefig("figures/fig_12_65.png", width: 90%)

生成的“变量状态：最终”场值

$E = - 982938$ V/m 和 $B = 0.00407378$ T 与理论值一致（式（12.34） 正如本硬降角模型中所预期的那样。$30^compose$ 自旋 Z 轴旋转图$bold(" B")^upright("perp")$ 平面沿$50$ cm 维恩滤波器段，如图 12.52 所示

#fig("12.52", [在 $bold(" B")^upright("perp")$ 平面内的旋转运动，从 s $=$ 0 处的纵向到 $30^compose$ 到 s $=$ 50 cm 处的 X 轴。当场值约为最佳值的两倍时，细向量系列（红色）出现在任何 FIT 之前。粗向量系列（蓝色）位于 FIT 过程的最后一遍，此时场具有匹配值 E $=$ –982939 V/m 和 B $=$ 0.00407378 T。垂直条具体化了三个维恩滤波器段，此处仅跟踪第一个。], "figures/fig_12_66.png", width: 86%)

(b) 自旋矩阵。

表 12.33 的模拟数据文件包括自旋矩阵计算。 SPNPRT\[MATRIX\] 需要三个电子才能运行。这三个粒子具有相同的初始坐标和刚度，并且它们的自旋（在 SPNTRK 下定义）必须形成直接三元组，即对于电子 1、2、3 分别为$bold(" S")_0 ( 1 ) equiv bold(" S")_X$、$bold(" S")_0 ( 2 ) equiv bold(" S")_Y$、$bold(" S")_0 ( 3 ) equiv bold(" S")_Z$。

这样得到的维恩滤波器段末尾的自旋、自旋矩阵（如预期的 Z 旋转）和旋转进动角（$30^compose$，如预期）在 ZGOUBI.res 执行列表中如下：

#codefig("figures/fig_12_67.png", width: 90%)

#exer("12.14", [积分步长])

如果积分步长太大，粒子和自旋运动的数值收敛可能会受到不可忽略的影响。另一方面，如果要重复进行数千次电子试验（例如出于统计目的），则步长应尽可能大，以节省计算时间。

(a) 出口坐标的扰动。

#tabimg("12.34", [仿真输入数据文件：使用 REBELOTE\[IOPT=1\] 进行积分步长扫描。这里的重点是一方面步长对电子最终位置和角度值的影响，另一方面对自旋旋转角度的影响。场设置为其理论值，$E_Y = - 982938.94$ V/m 和 $B_Z = 0.00407378127$ T], "figures/tab_12_34.png", width: 90%)

#fig("12.53", [最终电子位置（方形标记）和角度（空心圆圈），左侧垂直轴，以及相对自旋旋转角度误差，右侧垂直轴，作为步长的函数。 $E_Y$ 和 $B_Z$ 保持恒定的理论值], "figures/fig_12_68.png", width: 86%)

#tabimg("12.35", [用于$delta E / E$ 和$delta B / B$ 步长扫描的仿真输入数据文件。该文件使用表 12.33 中定义的光学序列段 \[WFSegment\_FIT\_S:\#E\_WFSegment\]。添加 REBELOTE\[IOPT=1\]，并更改 WIENFILT 中的步长值，NRBLT=20 步，范围为 $0.01 lt.eq Delta s lt.eq 10$ cm。对外部 gnuplot 脚本的 SYSTEM 调用会生成此扫描结果的图表], "figures/tab_12_35.png", width: 90%)

用于探索步长对维恩滤波器出口处电子和自旋坐标的影响（保持场值不变）的输入数据文件如表 12.34 所示。 图12.53显示，对于$E_Y$和$B_Z$保持恒定（在其理论值），将步长变化到10 cm仅对维恩滤波器段出口处的电子位置和角度影响很小，而自旋旋转的相对误差$theta_s$仍然低于$10^(- 3)$ 如果步长保持在 8 厘米以下。

因此，电子可以在 20 步内快速通过维恩滤波器。

(b) 恢复正确的坐标、步长

用于探索步长对场值的影响、恢复空电子坐标和$30^compose$ 自旋旋转的输入数据文件如表 12.35 所示。

对图 12.54 中所示步长的扫描表明，它可能是几厘米，对标称 E 或 B 场振幅影响较小：与理论值相比，需要对这些步长进行小于 $10^(- 3)$（相对）的调整，以便恢复 30$""^compose$ 自旋旋转和直线轨迹。

#exer("12.15", [添加边缘场])

(a) 边缘场范围；现场概况；步长$Delta s$。

WIENFILT 两端的积分区域范围可固定为$X E = X S = 20$ cm。在距有效场边界如此大的距离下，考虑到边缘场范围，$lambda_E$和$lambda_B$几厘米，指数Enge衰减模型中的场降至可以忽略不计的幅度：场积分的损失很重要，并且在这些条件下可以忽略不计。使用 WIENFILT\[IL $=$ 2\] 获得沿 Wien 滤波器的样本场剖面，该剖面在 ZGOUBI.plt 中逐步记录粒子数据，如图 12.55 所示。

数值积分的收敛性可以使用表 12.35 的模拟数据文件进行检查，并在 WIENFILT 下使用适当的边缘场参数。后者包含在表 12.33 中，因此$X_E = 20$ cm、$lambda_(E_E) = 5$ cm、$lambda_(B_E) = 5$ cm 必须替换为$X_E = lambda_(E_E) = lambda_(B_E) = 0$，并且$X_S = 20$厘米，$lambda_(E_S) = 5$厘米，$lambda_(B_S) = 5$厘米至$X_S = lambda_(E_S) = lambda_(B_S) = 0$。积分步长$Delta s$必须足够小，以确保边缘场区域运动方程数值积分的精度，即$Delta s < upright("min") [ lambda_E thin lambda_B ]$（在场均匀的维恩滤波器体中可以使用更大的$Delta s$值，参见\[30，第 7.10 节\]）。因此，do-loop REBELOTE\[IOPT=1\]下的变化范围被限制为$0.1 lt.eq Delta s lt.eq 2.5$ cm。

结果如图 12.56 所示：如果积分步长$Delta s$取一厘米及以下，恢复维恩滤波器末端的零轨迹坐标，以及精确的 30$""^compose$ 自旋旋转，需要将 E 和 B 调整小于$approx 10^(- 4)$，相对。

$Delta s$可以快速计算，方便统计试验：使用$Delta s = 1$cm，在3 GHz CPU上将10,000个电子推过3段、1.5 m长的维恩滤波器大约需要20秒。

(b) 衰减程度不均。

静电电容和磁偶极间隙的不同值会导致不同的边缘场范围$lambda_E$ 和$lambda_B$，从而危害维恩滤波器规则$E_Y = v B_Z$。然而，在这种情况下，使用两个旋钮$delta E_Y$和$delta B_Z$，可以同时恢复维恩滤波器两端的零轨迹坐标和精确的30$""^compose$旋转。表 12.36 给出了模拟此过程的输入数据文件：它执行 $lambda_B / lambda_E$ 比率扫描，并使用 FIT 找到正确的重新调整场值。在此模拟中，$lambda_E = 5$ cm 是固定的，而$lambda_B$ 在 3 到 7 cm 之间变化。

#fig("12.54", [积分步长扫描。该图显示，作为步长的函数，$E_Y$ 和 $B_Z$ 场相对于其理论值所需的变化，以获得精确的 30$""^compose$ 自旋旋转和直线轨迹], "figures/fig_12_69.png", width: 86%)

#fig("12.55", [50 cm 维恩滤波器段上的场形状，同轴。对于此处的 $E_Y$ 和 $B_Z$ 组件来说也是如此，通过 $lambda_E = lambda_B = 5$ cm 获得。使用zpop获得的图表：菜单7； 1/1 打开ZGOUBI.plt； 2/\[6,35\] 选择$E_Y$ 与距离，2/\[6, 32\] 选择$B_Z$ 与距离； 7 绘制], "figures/fig_12_70.png", width: 86%)

#fig("12.56", [存在边缘场时的积分步长扫描。该图显示，作为步长的函数，$E_Y$ 和 $B_Z$ 场相对于其理论值所需的变化，以获得精确的 30$""^compose$ 自旋旋转和直线轨迹。在本例中，Enge 模型标准化系数相等，$lambda_E = lambda_B = 5$ cm], "figures/fig_12_71.png", width: 86%)

该扫描的结果如图 12.57 所示，其中 $E_Y$ 和 $B_Z$ 所需的调整被绘制为比率 $lambda_B / lambda_E$ 的函数。 “惩罚”值监控 FIT 收敛，根据要求，结果为$< 10^(- 15) thin forall lambda_B / lambda_E$。

不相等的 E 场和 B 场衰减范围，$lambda_E eq.not lambda_B$，导致维恩滤波器内的参考轨迹发生偏移。无论如何，参考轨迹坐标在设备出口处归零，同时通过如上所述调整 E 和 B 幅度来维持$theta_s = 30^compose$。如图 12.58 所示，此类样本参考轨迹是 12.36 模拟文件的子产品，因为由于选项 WIENFILT\[IL=2\]，逐步粒子数据被记录在 ZGOUBI.plt 中。

在执行过程中，自旋数据一方面被记录到 ZGOUBI.res 列表中，另一方面作为命令的效果被记录到 ZGOUBI.SPNPRT.Out 中（表 12.36）

#codefig("figures/fig_12_72.png", width: 90%)

检查旋转角度的方法有多种。其中一个包含来自 ZGOUBI.res 执行列表的 Linux ‘grep’，即 SPNPRT 下的一行，它显示 $S_X$ 自旋坐标的自旋旋转角度（在 s $=$ 0 处，用自旋向量标识：$bold(" S") ( s = 0 ) equiv bold(" S")_X ( s = 0 )$），如下所示：

#codefig("figures/fig_12_73.png", width: 90%)

#tabimg("12.36", [模拟输入数据文件：$lambda_B / lambda_E$ 边缘场范围比的扫描。 FIT 找到 $E_Y$ 和 $B_Z$ 值，这些值恢复维恩滤波器两端的空轨迹坐标，以及 $30^compose$ 自旋旋转。解的准确性通过惩罚来量化，要求为$< 10^(- 15)$。此输入数据文件定义（使用 LABEL1）光学段 \#S\_WFSegment\_FF 到 \#S\_WFSegment\_FF，以便在后续练习中的 INCLUDE 命令中使用], "figures/tab_12_36.png", width: 87.0%)

#fig("12.57", [$E_Y$ 和 $B_Z$ 场的变化（相对于其硬边模型值），当 $lambda_B / lambda_E$ 比率变化时，需要恢复 (i) 精确的 30$""^compose$ 自旋旋转，(ii) 直线轨迹（此处，B 边缘场范围发生变化，而 E 边缘场范围保持恒定）。拟合“惩罚”量化了到这两个约束的距离，这里一直很小], "figures/fig_12_74.png", width: 86%)

#fig("12.58", [对维恩滤波器上动量参考轨迹的扫描，具有不同的比率$lambda_B / lambda_E$。根据假设，前者在入口处的坐标为零，而由于 E 和 B 幅度的拟合结果，在出口处（与 $theta_s equiv 30^compose$ 一起）坐标为零。使用zpop获得的图表：菜单7； 1/1打开ZGOUBI.plt； 2/\[8, 2\] 选择 $Y$ 与 X； 7 绘制], "figures/fig_12_75.png", width: 86%)

结果是以下 38 行序列（根据 REBELOTE\[NRBLT $=$ 37\]，表 12.36）：

#codefig("figures/fig_12_76.png", width: 90%)

这些行中的第一个数字是 ZGOUBI.res 执行列表中的行号。自旋的旋转角度，从$bold(" S") ( s = 0 )$到$bold(" S") ( s = 50 thin upright("cm") )$是每行中的第13个数据，$30^compose$与FIT每次迭代的惩罚$< 10^(- 15)$的预期一致（图12.57）。第二种可能性是使用 ZGOUBI.SPNPRT.Out 数据，它们包括旋转坐标，可以从中计算旋转角度。实际上存在第三种可能性，即在数据文件中添加 FAISTORE\[FNAME=ZGOUBI.fai\]，代替 REBELOTE 之前的 SPNPRT：这会将粒子数据记录在 ZGOUBI.fai 中，其中包括自旋坐标。

#tabimg("12.37", [模拟输入数据文件：通过维恩滤波器发射$10^4$ 电子束。包括边缘场], "figures/tab_12_37.png", width: 90%)

#exer("12.16", [6D 偏振束的传输])

A $10^4$电子束，均方根发射度$beta gamma epsilon_Y = beta gamma epsilon_Z = 10 pi mu$m，高斯横向密度截断为4 sigma，动量在$[ - 10^(- 4) thin + 10^(- 4) ]$上均匀分布。

维恩滤波器模型包括边缘场以及 E 和 B 衰减范围之间的 $lambda_E / lambda_B = 7 / 5$ 比率。将场调整为 $E_Y = - 979009.12$ V/m 和 $B_Z = 0.00406037568$ T（这实际上是表 12.36 的模拟文件的第一种情况，这些更新值取自其中）可确保出口处的参考轨迹坐标为零、平行于维恩滤波器主体中的 X 轴的直线轨迹以及 90$""^o$ 自旋旋转1.9 m 距离（考虑维恩滤波器有效长度 1.5 m 以及入口和出口场积分范围$X E = X S = 0.2$ m）（表 12.37）。

#fig("12.59", [沿维恩滤波器采样垂直轨迹以及 $E_Y$ 和 $B_Z$ 场。使用zpop获得的图表：菜单7； 1/1打开ZGOUBI.plt； 2/\[6,4\] 选择 $Z$ 与距离（或 2/\[6,35\] 对于 $E_Y$ 与距离，或 2/\[6,32\] 选择 $B_Z$ 与距离）； 7 绘制], "figures/fig_12_77.png", width: 56.7%)

使用 zpop 获得的样本轨迹和场如图 12.59 所示。 3 段维恩滤波器下游端的相空间和投影密度（包括自旋）如图 12.60 所示。

#fig("12.60", [3 段维恩滤波器出口处的水平相空间（顶部）和自旋角直方图（中），6D 束的情况，均方根发射度$beta gamma epsilon_Y = beta gamma epsilon_Z = 10 pi mu$m，高斯横向密度截断为 4 sigma，$plus.minus 10^(- 4)$ 中动量分布均匀。自旋角扩展（底部）源于水平发射度：在$10^(- 4)$动量扩展的影响下，自旋角扩展，以及$epsilon_Y = epsilon_Z = 0$，总计为$approx plus.minus 0.01$度], "figures/fig_12_78.png", width: 55.6%)

#block(width: 100%, above: 0.8em, below: 0.4em)[
  #set par(first-line-indent: 0pt, leading: 0.7em)
  #set text(size: 7.9pt, fill: luma(108))
  开放获取 本章根据知识共享署名 4.0 国际许可证 (http:\//creativecommons.org/licenses/by/4.0/) 的条款获得许可，该许可证允许以任何媒介或格式使用、共享、改编、分发和复制，只要您对原作者和来源给予适当的认可，提供知识共享许可证的链接并表明是否进行了更改。除非材料的出处另有说明，本章中的图像或其他第三方材料均包含在本章的知识共享许可中。如果材料未包含在本章的知识共享许可中，并且您的预期用途不受法律法规允许或超出了允许的用途，则您将需要直接获得版权所有者的许可。
]

#heading(level: 2, outlined: true, bookmarked: true)[参考文献]

#bibitem("1", [N. Tsoupas, et al., Results from the commissioning of the NSRL beam line at BNL, in Proceedings of the EPAC 2004 Conference, Lucerne, Switzerland])

#bibitem("2", [S. Meigo, et al., High power target instrumentation at J-PARC for neutron and muon source, in Proceedings of HB2016 (WEPM2X01) (Malm\_o, Sweden), pp. 391–396])

#bibitem("3", [F. Méot, Uniform, variable size rectangle beam scanning. Application to hadrontherapy. Nucl. Instrum. Methods Phys. Res. A 564, 108–114 (2006)])

#bibitem("4", [B. Blind, Generation of a rectangular beam distribution. Report MS H811, LANL, Los Alamos, NM 87545])

#bibitem("5", [F. Méot, T. Aniel, Non-linear tuning and halo transport in beam expanders, in Proceedings of EPAC 1996, Sitges, Spain. http:\//accelconf.web.cern.ch/e96/PAPERS/MOPL/MOP074L.PDF])

#bibitem("6", [C.H. Johnson, A ring lens for focusing ion beams to uniform densities. NIM 127, 163–171 (1975); P.F. Meads, IEEE Trans. Nucl. Sci. NS-30 (1983); B. Kashy, B. Sherrill, A method for the uniform charged particle irradiation of large targets. Nucl. Instr. Meth. B 26(4), 610–613 (1987)])

#bibitem("7", [F. Méot, T. Aniel, Principles of the non-linear tuning of beam expanders. Nucl. Instrum. Methods Phys. Res. A 379, 196–205 (1996)ADShttps:\//doi.org/10.1016/0168-9002(96)00539-6])

#bibitem("8", [F. Méot, T. Aniel, Calculation of non-linear envelopes in beam expanders. Phys. Rev. Spec. Top. - Accel. Beams 3, 103501 (2000)])

#bibitem("9", [S.Y. Yavor, et al., Achromatic quadrupole lenses. Nucl. Instrum. Methods 26, 13–17 (1964)])

#bibitem("10", [F. Méot, Generalization of the Zgoubi method for ray-tracing to include electric fields. NIM A 340, 594–604 (1994)ADShttps:\//doi.org/10.1016/0168-9002(94)90143-0])

#bibitem("11", [Study of a European Neutrino Factory Complex, CERN NUFACT Note 122 (2002). https:\//cds.cern.ch/record/610249/files/ps-2002-080.pdf])

#bibitem("12", [B. Autin, F. Méot, A. Verdier, efficiency of an alternating gradient muon collection channel CERN NUFACT Note 128 (2003). https:\//cds.cern.ch/collection/Neutrino20Factory20Notes])

#bibitem("13", [B. Autin, F. Méot, Time-energy densities in $pi arrow.r mu$ decay. CERN NUFACT Note 136 (2004). https:\//cds.cern.ch/record/703869/files/nufact-note-136.pdf])

#bibitem("14", [C. Iselin, H. Grote, The MAD Program. http:\//mad8.web.cern.ch/mad8/])

#bibitem("15", [J. Grames, et al., Two Wien filter spin flipper, in TUP025, Proceedings of 2011 Particle Accelerator Conference, New York, NY, USA. http:\//accelconf.web.cern.ch/PAC2011/papers/tup025.pdf Figure 12.20: Copyrights under license CC-BY-3.0, https:\//creativecommons.org/licenses/by/3.0; No change to the material])

#bibitem("16", [F. Méot, Spin simulations in eRHIC Wien filter. Tech. Note BNL-212123-2019-TECH, EIC/68 (2019). https:\//www.osti.gov/servlets/purl/1566292])

#bibitem("17", [G. Leleux, et al., Synchrotron radiation perturbations in long transport lines, in Proceedings of the PAC 1991 Accelerator Conference. https:\//accelconf.web.cern.ch/p91/PDF/PAC1991\_0517.PDF])

#bibitem("18", [F. Méot, J. Payet, Numerical tools for the simulation of synchrotron radiation loss and induced dynamical effects in high energy transport lines. Internal report CEA DSM DAPNIA/SEA-00-01 (CEA Saclay, 2000). https:\//sourceforge.net/p/zgoubi/code/HEAD/tree/branches/publications/SR/TESLA\_BDS/])

#bibitem("19", [The input data file for the simulation of the 1.2 km long TESLA BDS is available at https:\//sourceforge.net/p/zgoubi/code/HEAD/tree/branches/exemples/TESLA\_BDS/SRalongBDS])

#bibitem("20", [Méot, F., Synchrotron radiation interferences at the LEP miniwiggler, CERN SL/94-22 (AP) (1994)])

#bibitem("21", [F. Méot, L. Ponce, N. Ponthieu, Low frequency interference between short SR sources. PRST-AB 4, 062801 (2001)])

#bibitem("22", [F. Méot, A theory of low frequency far-field synchrotron radiation. Part. Accel. 62, 215–239 (1999)])

#bibitem("23", [L. Ponce, R. Jung, F. Méot, LHC proton beam diagnostics using synchrotron radiation. Yellow Report CERN-2004-007])

#bibitem("24", [R. Bossart et al., Observation of visible synchrotron radiation emitted by a high-energy proton beam at the edge of a magnetic field. NIM 164(2), 375–380 (1979)https:\//doi.org/10.1016/0029-554X(79)90258-1])

#bibitem("25", [R. Coïsson, Angular-spectral distribution and polarization of synchrotron radiation from a “short” magnet. Phys. Rev. A 20, 524 (Published 1 Aug 1979); R. Coïsson, On synchrotron radiation in non-uniform magnetic fields. Opt. Commun. 22(2), 135–137 (1977)])

#bibitem("26", [F. Méot, Mesure de profil par rayonnement ondulateur des faisceaux de protons et antiprotons. Ph.D. Thesis. Report CERN/SPS 81-21 (ABM) 30 Oct 1981])

#bibitem("27", [Lookup https:\//sourceforge.net/p/zgoubi/code/HEAD/tree/branches/exemples/SRDiagnostics/SPS\_undulator])

#bibitem("28", [G4 beam line enclosure in GANIL experimental areas. Private communication (Bernard Bru, GANIL, 2002)])

#bibitem("29", [K. Brown, A first- and second-order matrix theory for the design of beam transport systems and charged particle spectrometers. SLAC Report-75 (1982). https:\//cds.cern.ch/record/283218/files/SLAC-75.pdf])

#bibitem("30", [F. Méot, Zgoubi Users’ Guide. https:\//www.osti.gov/biblio/1062013-zgoubi-users-guide. Sourceforge latest version: https:\//sourceforge.net/p/zgoubi/code/HEAD/tree/trunk/guide/Zgoubi.pdf])

#bibitem("31", [gnuplot\_OPTICS.gnu: a gnuplot script which plots optical functions, as read from zgoubi.OPTICS.out. https:\//sourceforge.net/p/zgoubi/code/HEAD/tree/trunk/toolbox/gnuplotFiles/ gnuplot\_OPTICS/gnuplot\_OPTICS.gnu])

#bibitem("32", [betaFromPlt: a post-processing Fortran tool to transport betatron functions step-by-step, using stepwise raytracing data logged in zgoubi.plt; outputs are logged in betaFromPlt.out. A gnuplot\_betaFromPlt.gnu script, found therein as well, plots the content of betaFromPlt.out. https:\//sourceforge.net/p/zgoubi/code/HEAD/tree/trunk/toolbox/betaFromPlt/])

#bibitem("33", [gnuplot\_Zplt\_sYZ.gnu a gnuplot script which plots particle coordinates, etc., as read from zgoubi.plt. https:\//sourceforge.net/p/zgoubi/code/HEAD/tree/trunk/toolbox/gnuplotFiles/gnuplot\_Zplt/ gnuplot\_Zplt\_sYZ.gnu])
