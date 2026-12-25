#import "../template.typ": *

#heading(level: 1, outlined: true, bookmarked: true)[第 5 章　电子感应加速器]

#abstract-box[
  #text(weight: "bold", fill: accent)[摘要]　本章介绍电子感应加速器固定轨道循环加速器。首先简要回顾历史背景，然后继续介绍 Widerøe 条件和电子感应加速器中固定轨道加速的原理。后者是“贝塔振荡”理论的起源——在第 1 章中进行了讨论。 3 和 8。ZGOUBI 中电子感应加速器的真实模拟需要模拟感应电场：这可以通过现有的偶极子模型（例如 DIPOLE\[S\]）实现，并且可以被视为有趣的代码开发练习。另一方面，更简单的方法只需要两个光学元件：DIPOLE 和 CAVITE。考虑同步辐射 (SR) 能量损失需要 SRLOSS。 Monte Carlo SR 监控可以使用 SRPRNT，它将数据记录在 ZGOUBI.res 中。 SRPRNT\[PRINT\] 另外将数据记录在 ZGOUBI.SRPRNT.Out 中。电子束监测需要前面章节介绍过的关键字，如FAISCEAU、FAISTORE。 SR 监控使用 SRPRNT。 INCLUDE 允许简化输入数据文件。图表是数据处理和模拟结果的一部分，它们是使用 zpop 或 gnuplot 生成的。
]

#heading(level: 2, outlined: true, bookmarked: true)[5.1　引言]

感应电场加速电子并保持在磁场中的恒定轨道上的概念可以追溯到 20 年代初期 \[1, 2\]。感应加速原理多年来一直在各种系统中使用，例如用于缓慢提取的同步加速器 \[3\]；在离子同步加速器中作为适当的加速系统\[4\]；在感应直线加速器中 \[5, 6\]；在固定场交替梯度加速器（FFAG）中\[7-9\]（图5.1）。电子感应加速器环就是基于这种加速技术的，它是一种感应加速器。对高能电子和 X 射线的需求促进了 20 年代初概念的发展，并于 1940 年取得了成功。早期的经典回旋加速器没有任何帮助，它只适用于低相对论性粒子，这对于电子来说意味着 keV。相位聚焦还需要五年时间才能彻底改变循环加速。

#fig("5.1", [MURA 180 keV 螺旋扇形 FFAG 电子模型（左）中的感应加速，大约 1957 年 \[7\]，以及（右）KURRI 150 MeV ADS FFAG 设施的 Ion Beta 2.5 MeV 螺旋扇形注入器中的感应加速，大约 2005 年 \[9\]。在这两种情况下，感应系统都表现为一个巨大的“电子感应加速器核心”（红色圆环，在 Ion Beta 中），围绕着环的弧形], "figures/fig_5_0.jpg", width: 86%)

#fig("5.2", [一个相当特殊的电子感应加速器：于 1940 年首次投入使用 \[10, 11\]，它也被用于同步加速器的首次演示 \[12, 13\]。 1946 年，在英国，配备了 RF 间隙，它可以将电子从 4 MeV 加速到电子感应加速器模式，利用固定轨道上的共振加速将电子加速到 8 MeV], "figures/fig_5_1.jpg", width: 86%)

恒定轨道上的 Betatron 加速需要 Widerøe 条件，该条件由后者在 1920 年代末建立\[1\]。横向限制还需要聚焦。电子感应加速器环的操作将这两个先决条件结合在一起，于 1940 年首次实现，电子加速到 2.3 MeV，在几个 100 Hz 磁场脉冲的上升斜率上 \[10, 11\]（图 5.2）。这是第一个循环加速器，也是第一个电子环。 20 世纪 40 年代末，芝加哥大学的 315 MeV 电子感应加速器使该技术的能量达到顶峰，其轨道半径为 1.2 m，引导场强接近 1 T，需要 350 吨的磁铁。在该能量下，同步加速器辐射开始造成显着的能量损失，这可以通过额外的射频功率在一定程度上减轻，但最终会危及维德罗的固定轨道条件。这是更高能量的限制。另一方面，电子感应加速器从低能加速离子的效率很低，因为加速脉冲允许的能量增益很小（在脉冲期间$v lt.double c$处的离子比$v approx c$处的电子执行的转数少得多）；更不用说这需要大磁铁了。

从历史的角度来看，电子感应加速器具有这样的特殊性，即它在 1946 年被用来演示纵向相位稳定性的概念\[12\]（不久之前是 37 英寸经典回旋加速器的同步回旋加速器操作\[14\]）。电子感应加速器的这种同步加速器操作模式开创了固定轨道上共振循环加速的原理。然而几年之内，后者取代了电子的加速，可能具有更高的能量，并且较小的磁铁被限制在电子轨道上。

电子感应加速器首次开发和生产时注定用于核物理、X 射线发生器、医疗和其他应用。直线加速器更加紧凑、轻便，易于安装在龙门系统中，允许更高的剂量，已在放射治疗和许多轻型紧凑型 X 射线源应用中占据主导地位。如今，3-10 MeV 范围内的电子感应加速器大多设计用作便携式、低剂量率 X 射线源；典型用途包括材料射线照相、货物检查\[15\]。

#fig("5.3", [电子感应环，原理。平衡轨道位于半径 R 处，其中场值为轨道所包围的平均场的一半。由变化的 B(t) 产生的感应电场与轨道相切。真空室区域中的磁场形状可提供弱聚焦], "figures/fig_5_2.svg", width: 86%)

#heading(level: 2, outlined: true, bookmarked: true)[5.2　基本概念与公式]

参见图 5.3 中的原理图：线圈中的电流是脉冲的（重复频率为数十到数百 Hz 的脉冲波形），从而产生时变磁场 B(t)，该磁场沿轨道感应加速方位角电动势，同时在加速期间将电子束保持在恒定半径轨道上。真空室由非导电材料（例如玻璃）制成，或包括非导电间隙。要使束流保持在围绕环的闭合轨道上，需要 Widerøe 条件：沿轨道的磁场必须是其外接的平均磁场的一半，这是 1927 年制定的规则 \[2\]。与经典回旋加速器 (第 3 章) 和即将到来的早期同步加速器 (第 8 章) 一样，真空室区域中的锥形间隙为围绕闭合轨道的稳定横向“贝塔振荡”\[16\] 提供了必要的弱聚焦，超过加速到最高能量所需的数十万圈。

当电子加速时，电子能量E、场B和固定轨道半径R由$B R = p / e = beta E thin / thin e c$相关，其中$beta arrow.r 1$。由此可见，所能达到的最大能量满足

#eqblock($
hat(E) / e = hat(B) R c
$)

例如，轨道半径为 $R approx 1$ m 且引导场循环高达 $hat(B) approx 1$ T 时，可以达到能量 $hat(E) approx 300$ MeV。

#heading(level: 3, outlined: true, bookmarked: true)[5.2.1　电子感应加速器条件与加速]

由变化的磁场$arrow(B) = bold("curl") arrow(A)$产生的感应电场$arrow(E)$满足$arrow(E) = - partial arrow(A) / partial t$。磁矢量势$arrow(A)$具有电流的对称性，因此$A_r = A_y = 0$和$arrow(A) equiv A_s arrow(s)$。因此磁场分量满足

#eqblock($
B_s = 0 thin B_r = - frac(partial A, partial y) thin B_y = 1 / r frac(partial r A, partial r)
$)

由$B_y$的表达式可得，通过半径为R的轨道外接区域的磁通量为

#eqn("5.1", $
phi.alt_a ( t ) = 2 pi integral_0^R B_y ( t ) thin r d r = 2 pi R A ( t )
$)

注$B_a equiv overline(B_y) = phi.alt_a / pi R^2$穿过轨道圈的垂直场分量的平均值。从$arrow(E)_s = - partial arrow(A)_s / partial t$得到表格下的加速场

#eqn("5.2", $
E_s ( t ) = R / 2 frac(d B_a ( t ), d t)
$)

与 $d p / d t = e E_s$，另一方面 $d p / d t = d ( e B R ) / d t$，通过对 $0 arrow.r t$ 的积分，获得电子感应加速器条件

#eqn("5.3", $
B ( t ) = frac(B_a ( t ), 2)
$)

沿轨道的引导场 B(t) 是通过轨道定义的区域的平均场的一半。磁场脉冲的实际形状并不重要，只要它能产生加速电动势即可。例如，野外骑行可以采取以下形式

#eqn("5.4", $
B ( t ) = 1 / 2 hat(B) thin ( 1 - cos omega t )
$)

使得$0 lt.eq B ( t ) lt.eq hat(B)$。当加速发生在 B(t) 周期的四分之一时，占空比可以接近 25%。通过 $[ - hat(upright("B")) thin hat(upright("B")) ]$ 上的脉冲，两束束流可以双向加速，其中一个为 B(t) 的正斜率，另一个为负斜率。如果它们击中共同的内部目标，则会以相反的方向、两倍的重复率$omega / 2 pi$发射两个 X 射线脉冲。

所有电子在加速过程中获得的能量都是相同的，无论它们沿轨道的横向偏移和方位角位置如何。由于没有纵向聚焦，束流在加速周期期间围绕电子感应加速器传播。#footnote[纵向聚焦是同步加速器加速的特性，参见第 7 章。];

#heading(level: 3, outlined: true, bookmarked: true)[5.2.2　横向运动]

电子感应加速器的理论建立了电子在加速过程中在闭合轨道附近旋转时在径向场指数的影响下所经历的同名振荡的稳定性\[16\]。 第 3 章（经典回旋加速器）和第 8 章（弱聚焦同步加速器）中介绍了理论要素。可以参考他们以获取更多详细信息。

贝塔振荡的特性是在假设“磁场绝热变化”的情况下得出的，即轨道上的磁场与贝塔振荡相比变化缓慢。让我们计算一下贝塔振荡和场脉冲各自的特征时间。具有圆柱对称和径向场指数$0 < n = - rho_0 / B_0 frac(partial B_y, partial x) < 1$的结构中的横向振荡频率写成（式（3.18）

#eqn("5.5", $
omega_R / omega_(upright("rev")) = nu_R = sqrt(1 - n) quad upright("and") quad omega_y / omega_(upright("rev")) = nu_y = sqrt(n)
$)

它们与电子感应加速器中的旋转周期相当，$nu_R approx nu_y approx 0.5$。以$R = 1$ m 为例，然后是$upright(T)_(upright("rev")) = 2 pi R / c = 21$ ns。另一方面，假设循环频率为 60 Hz，这意味着磁场和动量斜坡有几毫秒。这验证了绝热性假设，横向运动方程中与$arrow(B)$和$arrow(p)$相关的时变校正项可以忽略不计。在这个假设中，运动微分方程（参见“贝塔振荡运动”部分，式（8.10））需要求解简谐振动（参见“贝塔振荡运动”部分，式（8.21））

#eqn("5.6", $
cases(delim: "{",
  u ( s ) & approx sqrt(beta_(upright("u")) ( s ) epsilon_(upright("u")) / pi) thin cos (nu_(upright("u")) s / R + phi.alt),
  u' ( s ) & approx - sqrt(frac(epsilon_(upright("u")) / pi, beta_(upright("u")) ( s ))) thin sin (nu_(upright("u")) s / R + phi.alt) + alpha_(upright("u")) ( s ) thin cos (nu_(upright("u")) s / R + phi.alt)
)
$)

，其中 u(s) 代表 $x ( s ) = delta R ( s )$（到移动坐标系中参考半径 R 的距离），或代表 y(s)，以及“贝塔振荡运动”部分中定义的其他符号。

横向运动属性包括以下\[16\]：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [动量电子，其动量满足$p = e B R$，绕半径为R的参考轨道进行贝塔振荡；],
    [•], [动量偏移$delta p$的电子围绕半径为$R + D delta p / p$的参考轨道进行贝塔振荡，色散为$D = R / ( 1 - n )$，常数（式（3.20）；],
    [•], [这些振荡的幅度与$1 / sqrt(p)$成比例衰减，$beta gamma epsilon_u$是运动常数（式（8.31）.],
  )
]

束流注入是基于注入轨道经历贝塔振荡的特性，该振荡在加速过程中衰减，从而允许部分注入束流在连续转动中错过注入器。

#heading(level: 3, outlined: true, bookmarked: true)[5.2.3　同步辐射]

本章介绍了该主题，因为 SR 对束流动力学的影响（即轨道螺旋）首先是在电子感应加速器中体验到的。这些理论材料将在练习中使用。

考虑到电子感应加速器中电子达到的能量，SR 是可以预期的。带电粒子发射辐射大约在半个世纪前就已被确立\[18\]。无论正确与否，早期，当机器达到有意义的能量时，SR 就被用来操作机器，作为对观察到的一些不良束流动力学效应的可能解释。事实上，当时就指出了SR对电子感应加速器运行的有害影响\[19\]。对辐射特性进行了测量，这是一个漫长故事的开始，仍在进行中......

下面总结了 SR 的一些关键属性，特别是对随机过程和由此产生的能量损失的深入了解，因为它是 ZGOUBI 中模拟的基础。更多内容请参见第 9 章。

#heading(level: 4, outlined: true, bookmarked: true)[光子的随机发射]

SR 的详细理论及其属性可以在\[20\]中找到。同步加速器辐射的能量损失由三个随机过程组成，即\[21\]、

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [发射$k gt.eq 0$光子，其遵循泊松分布，在轨迹弧$Delta theta$上辐射的平均光子数。在这个表达式中，$r_0 = e^2 / thin 4 pi epsilon_0 m_0 c^2$是电子的经典半径（$r_0 = 2.818 dot.op 10^(- 15)$ m），e是它的电荷，$m_0 c^2$是它的静止能量，$epsilon_0 = 1 thin / thin 36 pi times 10^9$，$ℏ = h / 2 pi$，其中h是普朗克常数；],
    [•], [发射光子的能量$epsilon.alt$，遵循概率定律$K_(5 / 3)$修正贝塞尔函数和辐射的临界能量（临界波长）；],
    [•], [相对于电子动量矢量的光子发射角$xi$，电子动量矢量是导致后者散射的随机量。为了简单起见，可以假设圆柱对称高斯分布。为了简单起见，可以将 rms $sigma_xi approx 1 / gamma$ 视为独立于光子能量。无论如何，动量矢量的散射角都很小，通常被忽略。],
  )
]

#eqn("5.7", $
p ( k ) = frac(Lambda^k, k !) e^(- Lambda)
$)

#eqn("5.8", $
Lambda = < k > = < k^2 > = frac(5 e r_0, 2 ℏ sqrt(3)) B rho Delta theta
$)

#eqn("5.9", $
cal(P) ( epsilon.alt / epsilon.alt_c ) = frac(3, 5 pi) integral_0^(epsilon.alt / epsilon.alt_c) frac(d epsilon.alt, epsilon.alt_c) integral_(epsilon.alt / epsilon.alt_c)^oo K_(5 / 3) ( x ) d x
$)

#eqn("5.10", $
epsilon.alt_c = frac(3 ℏ gamma^3 c, 2 rho) #h(2em) (upright("or") thin lambda_c = frac(2 rho, 3 gamma^3))
$)

#eqn("5.11", $
p ( xi ) = exp ( - frac(xi^2, 2 sigma_xi^2) )
$)

#heading(level: 4, outlined: true, bookmarked: true)[能量损失]

超相对论电子 ($beta = v / c approx 1$) 在均匀场 B 中轨迹弧$Delta theta$ 上的平均能量损失写道 \[20\]

#eqn("5.12", $
overline(Delta E) = 2 / 3 r_0 E_0 gamma^4 thin frac(Delta theta, rho) = 2 / 3 r_0 e c gamma^3 B Delta theta
$)

光子发射的随机性质导致能量扩散，平均为

#eqn("5.13", $
sigma_(Delta E / E) = frac(sqrt(110 sqrt(3) ℏ c / pi epsilon_0), 24 E_0 / e) thin gamma^(5 / 2) thin thin sqrt(Delta theta) / rho
$)

转一圈（式（5.12）中的$Delta theta = 2 pi$，能量损失写为

#eqn("5.14", $
U_s med_(upright([ M e V / t u r n ])) = cal(C)_gamma frac(E_s^4 med_(upright([ G e V ])), rho_(upright([ m ]))) thin #h(2em) cal(C)_gamma = frac(4 pi, 3) frac(r_0, ( m_0 c^2 / e )^3)
$)

对于电子，$cal(C)_gamma = 8.85852 thin times 10^(- 5) thin upright("m/GeV")^3$。

#heading(level: 2, outlined: true, bookmarked: true)[5.3　练习]

#exer("5.1", [在ZGOUBI中开发Betatron磁铁])

解答5.1

控制 DIPOLE 功能的子例程，dipi.f，可以用作模板：可以将其复制粘贴到不同的名称（例如 inddip.f）下，并根据需要进行修改。子程序 inddip.f 除了计算引导场之外，还必须考虑脉冲场、计算其所需的感应电场及其对电子坐标和动量的影响。

可以创建诸如 BETADIPOL 之类的关键字（BETATRON 已被使用！模拟电子感应加速器核心以进行缓慢提取）。需要在 LSTKEY.H 中添加一个新关键字，并且必须更新 ZGOUBI.f 来解释它。

通过接下来的练习来测试 BETADIPOL。

#exer("5.2", [315 MeV 电子感应加速器])

解答5.2

(a) 根据表 5.1 的参数列表，建立芝加哥 315 MeV 电子感应加速器磁体的输入数据文件。

#tabcap("5.1")[参数表（\[17\]之后）]
#block(width: 100%, above: 0.3em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
  #set text(size: 8.2pt)
  #table(
    columns: (6fr, 3fr, 6fr,),
    align: left + top,
    inset: 3pt,
    stroke: none,
    table.hline(stroke: 0.7pt),
    [顶级能量], [MeV], [ 315 ],
    [注入能量], [keV], [ 135 ],
    [轨道半径 R], [（米）], [ 1.22 ],
    [最大引导场值], [公斤], [ 9.2 ],
    [重复率], [赫兹], [ 6 ],
    [ $dot(B)$ ], [T/s], [待定],
    table.hline(stroke: 0.7pt),
  )
]

如果您没有执行练习 5.1，则按以下方式进行：

将 DIPOLE 拆分为$N = 72$ 磁扇区以模拟 360$""^compose$ 偶极子。在此预备步骤中没有加速。

检查闭合轨道，以及积分步长的影响。

使用 TWISS 检查周期稳定性和调谐。

(b) 为了简单起见，假设线性 B(t) 斜坡，模拟在闭合轨道上发射的电子的加速周期。

将分离的 DIPOLE 与 CAVITE\[IOPT $= 3$\] 交错以模拟加速度。请注意，这将假定纵向 $E_s$，而不依赖于横向坐标。

使用 FAISTORE 存储逐段电子数据。假设在此预备步骤中没有同步加速器辐射。检查加速轨道。

(c) 模拟 2 个电子的前一个加速周期，其中一个电子具有近轴水平偏移，另一个电子具有近轴垂直偏移。检查贝塔振荡的横向阻尼。

#exer("5.3", [315 MeV Betatron 中的辐射损失加速])

解答5.3

参考\[17\]，SR 在 315 MeV 电子感应加速器中造成 9% 的能量损失（通过来自单独系统的电压脉冲进行补偿）。在本练习中，我们检查 练习 5.2 电子感应加速器模型中的能量损失与该数字的一致性。 SR 开/关开关由 SRLOSS \[22，INDEX\] 提供。可以引入 SRPRNT\[PRINT\] 以在 ZGOUBI.res 中记录 SR 数据，并且，PRINT 命令的作用是在 ZGOUBI.SRPRNT.Out 中记录附加详细信息。

为了对蒙特卡罗SR损耗进行收敛测试，发射了10,000个电子束，能量为315 MeV，沿闭合轨道旋转一圈。

DIPOLE 场必须设置为 315 MeV；如果使用上一个练习中的数据文件，其中 DIPOLE 设置为 135 keV，并使用全局命令 SCALING 更新场，则有可能出现这种情况。

(a) 得到每转的能量损失$U_s$，以及辐射光子的一些属性（临界能量等）。根据理论预期检查这些结果，“光子的随机发射”和“能量损失”部分。

(b) 对于在固定闭合轨道上发射的电子，模拟从 0.135 keV 到 315 MeV 能量区域的加速周期。检查轨道螺旋。检查同步加速器辐射能量损失的能量依赖性。检查前面提到的 9% 实验结果。

#heading(level: 2, outlined: true, bookmarked: true)[5.4　本章习题解答：电子感应加速器]

#exer("5.1", [在ZGOUBI中开发Betatron磁铁])

此代码开发练习及其基准测试留给读者完成。

DIPOLE Fortran 源子程序可以作为模板，即\[pathTo\]/ZGOUBI-code/ZGOUBI/dipi.f。该例程包括为 DIPOLE 仿真分配必要的偶极子参数，如 ZGOUBI.dat 中所指定。它还包括一个条目“ENTRY DIPF(...)”，它在逐步光线跟踪期间被调用（来自 chamc.f），并提供粒子位置处的磁场。

#exer("5.2", [315 MeV 电子感应加速器])

(a, b) 315 MeV 电子感应加速器输入数据文件。闭合轨道上的加速度。

实际模拟了高达 320 MeV 的加速度，以了解略高于 315 MeV 的情况。取动能（表 5.1）：$E_k : 0.135 arrow.r 320$ MeV，即 $B rho : 0.00131829454 arrow.r 1.069108254786$ T m 和引导场 $B ( t ) : 0.0010805693 arrow.r 0.876318241628$ T（与最大 9.2 kG 一致，表 5.1）。采用 6 Hz 重复率，假设像 $B_a ( t )$ 激励一样的对称锯齿波，因此在 1/12 秒内斜坡上升。结果是$dot(B) = ( 0.876318241628 - 0.0010805693 ) / ( 1 / 12 ) = 10.50285$ T/s。

从 式（5.2） 和 5.3 得到 $E_s = R dot(B) = 12.81$ V/m。一圈的能量增益为$W / e = integral.cont E_s d s = 2 pi R E_s = 2 pi R^2 dot(B) = 98.211$ eV/圈。环由 72 个感应模块组成，每个模块的角度为 5$""^compose$，这意味着$98.211 / 72 = 1.364188$ eV/模块。因此，使用 CAVITE\[IOPT $= 3$,$hat(V) = 1.364188$\] 作为感应模块。

从0.135 MeV到320 MeV的圈数为$( 320 - 0.135 ) times 10^6 / 98.211 = 3.2565 times 10^6$。因此，使用 REBELOTE\[NPASS $3.2565 times 10^6$, IOPT $= 99$\] 进行多圈光线跟踪。

表 5.2 中的顶层文件定义了 5$""^compose$ 感应模块。表 5.2 中的底部文件设置为创建 72 个感应扇区的序列，并请求在一个感应周期内加速。

#tabimg("5.2", [顶部输入数据文件：5$""^compose$“感应扇区”模块的模拟。底部输入数据文件：包括此模块，并跟踪从 135 keV 到 320 MeV 的电子（实际上是正电子，为了方便起见）], "figures/tab_5_1.svg", width: 68.8%)

追踪结果：

$bullet$ 检查闭合轨道和步长的影响。

使用表 5.2 的输入数据文件进行 1 圈跟踪，加速关闭（暂时设置 CAVITE\[IOPT $= 0$\]），结果在 ZGOUBI.res 底部如下，初始坐标位于左侧 OBJET，转弯后的最终坐标位于右侧：

#codefig("figures/fig_5_3.svg", width: 90%)

文件 \[b\_\]ZGOUBI.fai 具有更高精度的坐标，特别是绕环一圈后的最终半径 $Y = 1.2200000000000026$ m 和角度 $T = - 2.2846308178614549 times 10^(- 12)$ rad，分别与起始值 122 cm 和 0 rad 基本相同。接近 1 cm 的积分步长确保了如此精确的闭合轨道闭合。

经过$3.25656 times 10^6$ 转弯加速循环（能量增加如图 5.4 所示），ZGOUBI.res（文件底部）中的电子坐标如下：

#codefig("figures/fig_5_4.svg", width: 90%)

这些结果证实了闭合轨道的稳定性，并得出预期距离 $N times cal(C) = 3.25656 times 10^6 times 2 pi R = 24.9632 times 10^6$ m，以及飞行时间 $N times cal(C) / c = 0.0833$ s。

#fig("5.4", [电子感应加速器中动能与转动的关系，在 3256566 圈内从 0.135 MeV 到 320 MeV。使用zpop获得的图表：菜单7； 1/2 打开b\_ZGOUBI.fai； 2/\[39,20\] 对于 E 与回合； 7 绘制], "figures/fig_5_5.svg", width: 86%)

$bullet$ TWISS 计算：

#codefig("figures/fig_5_6.svg", width: 90%)

结果如下（ZGOUBI.res底部）：

#codefig("figures/fig_5_7.svg", width: 90%)

这些结果表明，闭合轨道如预期位于 R $=$ 1.22 m，并且晶格是周期性稳定的。

(c) 横向阻尼。

2 个电子的加速周期仿真，其中一个电子具有近轴水平偏移，另一个电子具有近轴垂直偏移，使用表 5.2 的底部文件和以下 OBJET\[KOBJ $=$ 2，IMAX $=$ 3\]：

#codefig("figures/fig_5_8.svg", width: 90%)

所得结果如图5.5所示。阻尼相当于

#eqblock($
sqrt(p_(upright("initial")) / p_(upright("final"))) = sqrt(frac(beta gamma_(upright("initial")), beta gamma_(upright("final")))) = 1 / sqrt(26.46) = 0.194
$)

因此，Y 和 Z 运动均从 135 keV 的 $Y_0 - 122 = Z_0 = 2$ cm 衰减到 320 MeV 的 $hat(Y) - 122 approx hat(Z) approx 0.39$ cm。

#fig("5.5", [横向偏移（标记）和 $( Y_0 - 1.22 ) times p_0 / p$（实线）与能量。使用zpop获得的图表：菜单7； 1/2 打开\[b\_\]ZGOUBI.fai； 2/\[20, 2\] 对于 Y 与 E； 7 绘图； $( Y_0 - 1.22 ) times p_0 / p$ 图使用选项 20 叠加], "figures/fig_5_9.svg", width: 86%)

检查收敛的另一种方法是在椭圆上发射一些粒子，并检查$epsilon_(Y thin upright("initial")) / epsilon_(Y thin upright("final")) = p_(upright("initial")) / p_(upright("final"))$。为此，将 OBJET\[KOBJ $= 2$ \] 更改为以下 OBJET\[KOBJ $= 8$\]：

#codefig("figures/fig_5_10.svg", width: 90%)

此 OBJET 中的光学函数值取自之前的 TWISS。

输入数据文件有两个 FAISCEAU（表 5.2）。第一个是在 OBJET 的对象定义之后，第二个是在跟踪结束时的 FAISCEAU。在结果列表 ZGOUBI.res 中，第一个 FAISCEAU 提供了以下浓度椭圆数据（参见第 14.5.1 节）：

#codefig("figures/fig_5_11.svg", width: 90%)

表示 30 个电子形成的初始水平椭圆以 R $=$ 1.22 m 为中心，其表面积是浓度椭圆表面积的两倍，即 $2 times 5.0000 E upright(- 07) = 10^(- 6)$ m rad，如 OBJET 中所述。在 ZGOUBI.res 中，第二个 FAISCEAU（文件底部）提供以下浓度椭圆数据：

#codefig("figures/fig_5_12.svg", width: 90%)

请注意，该最终浓度椭圆在 1.22002 m 处被 $20 thin mu$m 偏移（从 R $=$ 1.22 m 处的发射位置），这是一种具有各种可能原因的数值效应，例如需要更多电子来更好地定义匹配椭圆的位置，这项调查留给了读者。椭圆的表面积为 $2 times 1.9065 E upright(- 08)$ m rad。

水平相空间椭圆如图 5.6 所示，显示$epsilon_(Y thin upright("final")) / epsilon_(Y thin upright("initial")) = ( 2 times 1.9066 thin times 10^(- 8) )_([ m m . m r a d ]) / 10_([ m m . m r a d ])^(- 6) = 0.0381$，接近预期的$1 / 26.456 = 0.0378$。实际上，两者预计会更加接近。椭圆居中也是如此：根据图表底部的最小-最大水平数据，30 个粒子的椭圆中心粗略估计为 $( 1.21945 + 1.22171 ) / 2 = 1.22058$ m（左），与语句 OBJET\[$Y 0 = 122_([ c m ])$\] 和 $( 1.21980 + 1.22024 ) / 2 = 1.22002$ m（右）完全不同。 ZGOUBI射线追踪精度确实可以提供更好的精度；这需要更多的电子，以便正确定义它们所在的不变量，以及来自浓度椭圆的后者的参数。

#fig("5.6", [分布在初始椭圆不变量上的几十个电子的水平相空间位置，以及匹配的浓度椭圆。左：135 keV；右：320 MeV。不变值是椭圆曲面的两倍，因此分别为 $10^(- 6)$ 和 $2 times 1.9066 thin times 10^(- 8)$。使用zpop获得的图表：菜单7； 1/2 打开b\_ZGOUBI.fai； 2/\[2, 3\] 对于 T 与 Y； 7 绘制], "figures/fig_5_13.svg", width: 86%)

检查感应元件尺寸（5$""^compose$ 扇区或更小）和步长大小的数值积分的收敛性：将模块化“感应偶极子”从 5$""^compose$ 扇区更改为 10 倍以下，0.5$""^compose$，以及相应的步长大小，不会改变这些结果。

#exer("5.3", [315 MeV Betatron 中的辐射损失加速])

(a) 一个回合中 SR 损失。

表 5.3 中给出了在 320 MeV 下跟踪 10,000 个电子（在 SR 损耗下转动一圈）的输入数据文件

可以在执行列表 ZGOUBI.res 的 DIPOLE 数据列表下检查，DIPOLE 场已标度至 320 MeV（其值设置为 135 keV）：

#codefig("figures/fig_5_14.svg", width: 90%)

SRPRNT 提供根据蒙特卡洛 SR 逐步计算得出的统计数据。结果如下（ZGOUBI.res 文件底部）：

#codefig("figures/fig_5_15.svg", width: 90%)

#codefig("figures/fig_5_16.svg", width: 90%)

将这些逐步的 Monte Carlo SR 结果与理论预期进行比较是一个有趣的练习，留给读者。例如：

#tabimg("5.3", [输入数据文件，用于跟踪一圈内的 10,000 个电子，有 SR 损失。 SCALING\[SCL $=$ 1.3182945462093764 \* 798.32335697\] 用于将 DIPOLE 场（设置为 135 keV）标度到当前参考刚性 OBJET\[BORO $=$ 1.3182945462093764 \* 798.32335697\]对应于320 MeV电子], "figures/tab_5_2.svg", width: 90%)

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [每个粒子每次通过的平均能量损失：0.7252923 keV，理论值为 0.7148976 keV（式（5.14）；],
    [•], [光子临界能量（平均）：5.7107747E-02 keV，理论值为0.0568316 keV（式（5.14）.],
  )
]

请注意，类似的 SR 模拟案例可以在 ZGOUBI SourceForge 存储库 https:\//SourceForge.net/p/ZGOUBI/code/HEAD/tree/branches/exemples/ 文件夹中的各种示例中找到。

(b) 高达 315 MeV 区域的加速循环，包括 SR。

构建仿真文件从表 5.2 开始。如表 5.3 所示添加 SRLOSS，并添加 REBELOTE\[NPASS $=$ 3256566\] 以获得完整的加速周期。将 OBJET 更改为单个粒子。确保 INCLUDE 抓住 CAVITE 的“感应”加速模拟以及 5$""^compose$ DIPOLE，即段 \[\#S\_Scaling:\#E\_CAVITE\]。生成的文件如下：

#codefig("figures/fig_5_17.svg", width: 90%)

模拟很简单，请参阅上面的初步 SR 损耗模拟以及 \[17\] 以了解跟踪结果的解释。

#block(width: 100%, above: 0.8em, below: 0.4em)[
  #set par(first-line-indent: 0pt, leading: 0.7em)
  #set text(size: 7.9pt, fill: luma(108))
  开放获取 本章根据知识共享署名 4.0 国际许可证 (http:\//creativecommons.org/licenses/by/4.0/) 的条款获得许可，该许可证允许以任何媒介或格式使用、共享、改编、分发和复制，只要您对原作者和来源给予适当的认可，提供知识共享许可证的链接并表明是否进行了更改。除非材料的出处另有说明，本章中的图像或其他第三方材料均包含在本章的知识共享许可中。如果材料未包含在本章的知识共享许可中，并且您的预期用途不受法律法规允许或超出了允许的用途，则您将需要直接获得版权所有者的许可。
]

#heading(level: 2, outlined: true, bookmarked: true)[参考文献]

#bibitem("1", [J.P. Slepian, ’X-Ray Tube’, US Patent No 1,645,304, Filed April 1, 1922, published Oct. 11, 1927. See Fig. 2 in F. Scarlat, E. Badita, E. Stancu, A. Scarisoreanu, Basic principles of conventional and laser driven therapy accelerators. Adv. Med. Imaging Health Inf. 2019(1), 1–23 (2019). https:\//kosmospublishers.com/basic-principles-of-conventional-and-laser-driven-therapy-accelerators/])

#bibitem("2", [R. Widerøe, A new principle for generation of high voltages. Thesis, Aachen, October 29, 1927. Archiv für Elektrotechnik 21, 387–406 (1928)])

#bibitem("3", [P.-A. Chamouard, Saturne 2: 20 years for physics (Sect. 7: The extracted beams of Saturne 2), in The 20 Years of the Synchrotron Saturne 2, ed. by A. Boudard, P.-A. Chamouard. (World Scientific, 2000)])

#bibitem("4", [K. Takayama, KEK digital accelerator and its beam commissioning, in Talk slides, IPAC 2011, September 4–9, 2011, San Sebastian. https:\//accelconf.web.cern.ch/IPAC2011/talks/weoba02\_talk.pdf])

#bibitem("5", [S. Nath, Linear induction accelerators at the Los Alamos National Laboratory DARHT facility, in TH304 Proceedings of Linear Accelerator Conference LINAC2010, Tsukuba, Japan. https:\//accelconf.web.cern.ch/LINAC2010/papers/th304.pdf])

#bibitem("6", [M.A. Green, S. Yu, Superconducting magnets for induction phase-rotation in a Neutrino Factory. Tech. Note LBNL-48445; SCMAG-749. https:\//www.osti.gov/servlets/purl/795332])

#bibitem("7", [The induction system is apparent in the photos of the MURA accelerators, Figs. 1, 2, 3 and 9, in K.R. Symon, MURA Days, in Proceedings of the 2003 Particle Accelerator Conference. https:\//accelconf.web.cern.ch/p03/PAPERS/WOPA003.PDF Fig. 5.1: Copyrights under license CC-BY-3.0, https:\//creativecommons.org/licenses/by/3.0; no change to the material])

#bibitem("8", [S. Boucher, et al., The Radiatron: a high average current betatron for industrial and security applications, in TUPP150 Proceedings of EPAC08, Genoa, Italy. https:\//accelconf.web.cern.ch/e08/papers/tupp150.pdf])

#bibitem("9", [K. Okabe, et al., Development of H- injection of proton-FFAG at kurri, in THPEB009 Proceedings of IPAC’10, Kyoto, Japan. https:\//accelconf.web.cern.ch/IPAC10/papers/thpeb009.pdf Fig. 5.1: Copyrights under license CC-BY-3.0, https:\//creativecommons.org/licenses/by/3.0; the photo has been trimmed to mostly leave the 2.5 MeV injector])

#bibitem("10", [A. Sessler, E. Wilson, A Century of Particle Accelerators (World Scientific, 2007)])

#bibitem("11", [D.W. Kerst, The acceleration of electrons by magnetic induction. Phys. Rev. 60, 47–53 (1941)ADShttps:\//doi.org/10.1103/PhysRev.60.47])

#bibitem("12", [F.K. Goward, D.E. Barnes, Experimental 8 MeV synchrotron for electron acceleration. Nature 158, 413 (1946)ADShttps:\//doi.org/10.1038/158413a0])

#bibitem("13", [E.J.N. Wilson, Fifty years of synchrotrons, in Proceedings of EPAC96. https:\//accelconf.web.cern.ch/e96/PAPERS/ORALS/FRX04A.PDF Fig. 5.2: Copyrights under license CC-BY-3.0, https:\//creativecommons.org/licenses/by/3.0])

#bibitem("14", [D. Bohm, L. Foldy: Theory of the synchrocyclotron. Phys. Rev. 72, 649–661 (1947). (Demonstration of phase stability using Berkeley 37-inch and 184-inch cyclotrons) https:\//journals.aps.org/pr/abstract/10.1103/PhysRev.72.649])

#bibitem("15", [V.A. Fomichev, Mobile accelerator based on ironless pulsed betatron for dynamic objects radiographing, in IPAC2019, Melbourne, Australia 019-THP. https:\//accelconf.web.cern.ch/ipac2019/papers/thpmp026.pdf])

#bibitem("16", [D.W. Kerst, R. Serber, Electronic orbits in the induction accelerator. Phys. Rev. 60, 53–58 (1941)ADShttps:\//doi.org/10.1103/PhysRev.60.53])

#bibitem("17", [D.W. Kerst et al., Operation of a 300 MeV betatron. Phys. Rev. 78, 297–1 (1950)])

#bibitem("18", [A. Liénard, Champ électrique et magnétique produit par une charge concentrée en un point et animée d’un mouvement quelconque. L’Éclairage Électrique. 16, 5 (1898)])

#bibitem("19", [D. Iwanenko, I. Pomeranchuk, On the maximal energy attainable in a Betatron. Phys. Rev. 65, 343–1 (1944)])

#bibitem("20", [A. Hofmann, The Physics of Synchrotron Radiation. Cambridge Monographs on Particle Physics, Nuclear Physics and Cosmology (20) (Cambridge University Press, 2004)])

#bibitem("21", [F. Méot, Simulation of radiation damping in rings, using stepwise ray-tracing methods, JINST 10 T06006 (2015). https:\//doi.org/10.1088/1748-0221/10/06/T06006. http:\//iopscience.iop.org/1748-0221/10/06/T06006])

#bibitem("22", [F. Méot: Zgoubi Users’ Guide. https:\//www.osti.gov/biblio/1062013-zgoubi-users-guide. Sourceforge latest version: https:\//sourceforge.net/p/zgoubi/code/HEAD/tree/trunk/guide/Zgoubi.pdf])

的

纵向聚焦是同步加速器加速的特性，参见第 7 章。
