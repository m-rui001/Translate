#import "../template.typ": *

#heading(level: 1, outlined: true, bookmarked: true)[第 11 章　FFAG：线性型]

#abstract-box[
  #text(weight: "bold", fill: accent)[摘要]　本章介绍线性固定场交替梯度（FFAG）循环加速器。它首先简要提醒历史和技术背景，然后介绍模拟练习所需的理论材料。它依赖于前面的同步加速器和标度 FFAG 章节中介绍的带电粒子光学和加速概念，并进一步解决线性 FFAG 的设计方面、线性 FFAG 光学的不同特性、环中的束流动力学、蛇形加速。

  线性 FFAG 的设计方面，

  线性 FFAG 光学元件的多种特性，

  环中的梁动力学，

  蛇形加速。

  模拟不需要特定的关键字，它们使用前几章中提到的光学元件，包括 MULTIPOL DIPOLE\[S\]、CAVITE、数据输入/输出关键字，如 FAISCEAU、FAISTORE、SYSTEM 关键字等。束流动力学模拟包括 – 光学参数的计算， – 通过单元或环的粒子轨迹， – 通过多圈射线追踪或坐标匹配寻找闭轨， –从射线导出辅助结果，例如使用 MATRIX 的 $bullet$ 传输矩阵、$bullet$ 周期光学函数及其使用 TWISS 的传输、 – 寻找动态孔径、 – 蛇形快速加速等等。

  光学参数计算，

  穿过细胞或环的粒子轨迹，

  闭轨寻找，通过多圈射线追踪或坐标匹配，

  从射线导出辅助结果，例如使用 MATRIX 的 $bullet$ 传输矩阵、$bullet$ 周期光学函数及其使用 TWISS 的传输，

  传输矩阵，

  周期性光学函数及其使用 TWISS 的传输，

  寻找动态光圈，

  蛇形快速加速等等。
]

#notation-box([文本中使用的符号])[
  #grid(columns: (auto, 1fr), column-gutter: 0.8em, row-gutter: 0.75em, align: (left + top, left + top),
    [a], [电子旋磁异常，$a = 1.15965 thin 10^(- 3)$],
    [$arrow(B)$; $B_(upright("x, y, s"))$; $B_0$], [场矢量；移动框架中的部件；参考$R_0$],
    [$B rho wide B rho_0$], [颗粒刚性：$B rho = p / q$；参考动力$p_0$],
    [$cal(C)$; $cal(C)_0$], [轨道长度：$cal(C) = integral.cont d s = 2 pi R$；参考动力$p_0$],
    [E], [粒子能量],
    [$f_(upright("rev"))$, $f_(upright("rf"))$], [旋转和加速电压频率],
    [$cal(H)$], [纵向哈密顿量],
    [h], [谐波数，整数，$h = f_(upright("rf")) / f_(upright("rev"))$],
    [米； $m_0$;中号], [粒子质量；静息质量；质量（以 $e V / c^2$ 为单位）],
    [N], [环中的单元数],
    [$p wide p_0 wide delta p wide Delta p$], [粒子动量；参考动量；偏移量],
    [q], [粒子电荷],
    [R], [平均轨道半径：$R = cal(C) thin / thin 2 pi$],
    [射频], [射频],
    [s], [路径变量],
    [v], [粒子速度],
    [V; $hat(V)$], [加速电压；峰值],
    [x, x’, y, y’], [运动坐标系中的粒子坐标 $[( * )' = d ( * ) / d s]$],
  )
]

#notation-box([希腊符号])[
  #grid(columns: (auto, 1fr), column-gutter: 0.8em, row-gutter: 0.3em, align: (left + top, left + top),
    [$alpha$], [动量压缩，或轨迹偏差],
    [$beta = v / c$; $beta_0$; $beta_s$], [归一化速度；参考;同步的],
    [$beta_u thin alpha_u thin gamma_u thin D_x$], [光学功能 ($u : x thin thin y thin thin l$)、色散],
    [$gamma$], [洛伦兹相对论因子：$gamma = E / m_0 c^2 = E [ e V ] / M$],
    [$delta$; $delta p / p$], [动量抵消；亲戚],
    [$epsilon_u$], [Courant-Snyder 不变量；束流发射率 ($u : x thin y thin l$)],
    [$eta wide eta_i$], [相滑系数； $delta$ (i $=$ 0, 1, 2,...) 中多项式的系数],
    [$theta$], [方位角],
    [$nu_(upright("u"))$], [波数，水平、垂直、同步加速器 ($u : x thin y thin l$)],
    [$omega_(upright("rf"))$], [角度射频，$omega_(upright("rf")) = 2 pi f_(upright("rf"))$],
    [$rho$], [曲率半径],
    [$phi.alt$], [射频相位],
  )
]

#heading(level: 2, outlined: true, bookmarked: true)[11.1　引言]

线性FFAG的概念是循环加速器的最新创新之一。它是在 20 世纪 90 年代末设计的，当时是在希格斯和其他中微子工厂的晶格研发和短寿命 μ 子束快速加速的背景下设计的。

#fig("11.1", [早期 1/2 F D 1/2 F 固定场 AG FODO 单元设计，用于 4-16 GeV 快速 μ 子加速器，用于注入 $mu^(+) - mu^(-)$ 希格斯工厂对撞机 \[2\]。这里是 4 GeV 光学元件的情况——当场固定时，光学函数随能量变化], "figures/fig_11_0.png", width: 86%)

快速加速的线性FFAG环靠

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [使用线性磁体：四极子和/或组合功能偶极子 \[1, 2\]（图 11.1）—与使用高度非线性 AG 偶极子第 10 章 的标度 FFAG 光学元件相比。与后者一样，加速期间磁场是固定的；],
    [•], [使用高梯度和固定 RF 的准等时加速。一种称为蛇形加速或沟槽加速的技术\[3\]，允许回旋加速器式连续波操作。],
  )
]

光源式色不变最小化允许最小化色散函数，从而最小化偶极子尺寸 \[4\]。

#fig("11.2", [中微子工厂示意图 \[5\]。 GeV 范围内的质子束以$tilde.op$50 Hz 重复率达到了π介子产生目标。介子在几十米内衰变成介子。它们分布在巨大的 6D 相空间中（参见束流线章节，图 12.17 和 12.18）。随后是聚束和冷却，然后是直线加速器中的 200 MeV 至 5 GeV 加速，以及 FFAG1 和 FFAG2 中高达 10-30 GeV 的加速。后者充满高梯度 200 MHz SCRF 腔], "figures/fig_11_1.png", width: 86%)

由于使用固定场线性磁铁，电子感应加速器的音调在加速过程中减弱。此外，可以在半整数范围内寻求大的细胞调谐变化，以便允许在加速范围内最大动量扫描。加速期间调谐变化的结果是必须交叉许多水平和垂直整数调谐值，这本质上限制了该光学元件在快速加速系统中的使用。

线性 AG 方法的两个结果是，线性晶格固有的大横向动态接受能力，以及由于色散函数小，与标度 FFAG 技术相比，磁体的横向范围小。

#fig("11.3", [左：EMMA FD 单元，1.3 GHz RF 腔体插入中心。右：42 单元、周长 16.57 m 的 EMMA 环 \[6\]。 19 个 1.3 GHz RF 腔允许 2 MV 的加速电压。除了专用于注射和提取系统的两个间隔外，它们每隔一个单元分布一次（左图）。 EMMA 设计用于在几圈内实现 10-20 MeV 电子加速], "figures/fig_11_2.jpg", width: 86%)

基于线性FFAG技术的用于μ子束快速加速的中微子工厂的设计于2000年代初完成（图11.2）\[5\]。在此背景下提出了线性 FFAG 环的实验电子模型 \[7\]，该模型于 2007 年至 2012 年期间在 Daresbury 实验室建成并投入使用 \[8, 9\]，图 11.3。

#fig("11.4", [直线加速器环对撞机的 eRHIC 21.2 GeV ERL 项目，具有两个线性 FFAG 再循环回路，分别为 1.3–5.3 GeV (FFAG1) 和 6.6–21.2 GeV (FFAG2)，以及 RHIC 离子环。 1.322 GeV SCRF 直线加速器位于 RHIC 相互作用区域 2，它通过其上游（分别是下游）端的合并（分别是扩展器）部分连接到 FFAG 环路], "figures/fig_11_3.png", width: 86%)

#fig("11.5", [CBETA ERL \[14\]。永磁体 8 通道线性 FFAG 回路将 42、78、114 和 150 MeV 束流在单个 2 英寸直径真空管中上下循环以进行能量回收], "figures/fig_11_4.png", width: 86%)

线性 FFAG 方法的进一步成果包括设计多通道能量回收直线加速器 eRHIC 的圆形返回弧，该直线加速器位于 RHIC 重离子对撞机隧道中，为布鲁克海文国家实验室的电子离子直线加速器环对撞机提供 21 GeV 电子束 \[10-12\]（图 11.4）。提出了 eRHIC FFAG ERL 返回环路的原型设计，并引发了 CBETA ERL 实验 \[13, 14\]（图 11.5）。 CBETA 由原理验证 8 遍（4 上、4 下）永磁体返回回路组成 \[15\]，于 2015 年至 2020 年期间建成并投入使用，旨在展示能量的 4 倍以及完全能量回收。

今天正在进行同样的研究，涉及将线性 FFAG 返回弧方法应用于 CEBAF 12 GeV RLA 的 24 GeV 能量升级 \[16\]。

#heading(level: 2, outlined: true, bookmarked: true)[11.2　基本概念与公式]

线性 FFAG 单元由四极子和/或组合功能偶极子组成，具有 T/m 范围内的交替场梯度 \[1, 2\]。这使其类似于交替梯度 (AG) 强聚焦光学系统。束流线和环的横向周期稳定性的理论材料是AG聚焦（第 9 章）。

环中的加速基于准等时蛇形方法 \[3\]，类似于回旋加速器中的固定频率、高梯度加速（第 3 章和第 4 章），但使用更高的 RF。

在以下部分中，将讨论线性 FFAG 中束流光学和加速度的一些特殊性。

#heading(level: 3, outlined: true, bookmarked: true)[11.2.1　线性 FFAG 单元]

线性 FFAG 单元通常由具有一定径向偏移的二重态（FODO、FD）或三重态（FDF、DFD）四极子和/或组合功能偶极子组成。漂移空间为仪器、射频系统等提供了空间。FFAG 单元的设计具有较大的动量接受能力，$p_(upright("max")) / p_(upright("min"))$ 高达 4 倍或更多。细胞动量接受范围内的任何周期轨道都会经历曲率$2 pi / N$，因此N个细胞组成一个环。根据动量的不同，轨道曲率在细胞磁体中可能具有相同的符号或相反的符号。动量增加的周期轨道几乎到处移动，从内径向偏移到外径向偏移。这些基本方面在图 11.6 中以中微子工厂 5$arrow.r$10 GeV FFAG 环的 FD 单元为例进行了说明 \[18\]。有关线性 FFAG 单元磁体设计的更多详细信息，包括作为光学参数优化一部分的 OPERA 场图中的射线追踪，可以在 \[17\] 中找到。

#fig("11.6", [中微子工厂 10 GeV FFAG 环的光学特性 \[18\]。穿过一对细胞的周期性轨道； b 它们在相空间中的坐标为$s = 0$； c 沿细胞周期轨道的磁场], "figures/fig_11_5.png", width: 86%)

#fig("11.7", [单元调谐 $( nu_x thin nu_y )$，随着束流能量的增加而减小], "figures/fig_11_6.png", width: 86%)

#fig("11.8", [飞行时间对能量的二次依赖性，中微子工厂$5 arrow.r 10$ GeV μ子环], "figures/fig_11_7.png", width: 86%)

设计单元时的两个主要约束是轨道偏移和准等时性：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [自然色品导致动量增加的轨道具有减少的近轴调谐值（式（9.18）和9.19）；这里的规则是尽量减少 \[0, 0.5\] 区间内的调谐偏移（图 11.7）；],
    [•], [在准等时假设中，飞行时间的动量依赖性被定制为大约对称的抛物线，以动量范围的中心为中心（图 11.8），具有最小化的时间偏移，从而最小化射频相位偏移。],
  )
]

其他设计约束包括轨道偏移、磁场值和梯度、磁体孔径；边缘场可能需要特别注意，因为通常在这些结构中，磁体的长度/孔径比可能偏小。有关线性 FFAG 单元设计方法的理论材料可以在 Neutrino Factory 技术报告 \[19\] 和 FFAG 研讨会 \[20\] 中找到。

#heading(level: 3, outlined: true, bookmarked: true)[11.2.2　准等时蛇形轨迹加速]

在回旋加速器中，等时性必须达到通常 0.01% 的水平，这意味着在注入到提取能量范围内旋转时间偏移 0.01%。 FFAG 中的准等时固定 RF 加速度基于大环中通常为 0.1% 水平的晶格等时性（图 11.8）或较小环中更高的水平（如 EMMA，请参阅练习 11.1）。

在准等时性假设中，相滑因子的表达式（式（8.33） 必须包含动量偏差中的高阶项\[21\]，即

#eqn("11.1", $
eta = eta_0 + eta_1 delta + eta_2 delta^2 + dots.h.c
$)

在这些条件下，式（9.27）采用以下形式

#eqn("11.2", $
frac(d phi.alt, d t) = frac(2 pi h, T_s) ( eta_0 delta + eta_1 delta^2 + eta_2 delta^3 + dots.h.c ) thin #h(2em) frac(d delta, d t) = frac(e hat(V), T_s beta_s^2 E_s) [ sin phi.alt - sin phi.alt_s ]
$)

由此可以推导出$delta$中的二阶哈密顿量，即

#eqn("11.3", $
cal(H) ( phi.alt thin delta thin t ) = 2 delta^2 / Delta^2 + 4 / 3 eta_1 / eta_0 delta^3 / Delta^2 + [ cos phi.alt - cos phi.alt_s + phi.alt sin phi.alt_s ]
$)

哪里

#eqn("11.4", $
Delta = (frac(2 e hat(V), pi h | eta | beta_s^2 E_s))^(1 / 2)
$)

由于飞行时间的二次相关性（图11.8），出现了两个新的纵向相空间不动点，即（图11.9），

#eqblock($
phi.alt_(upright(f p s_1)) = pi - phi.alt_s thin & delta_(upright(f p s_1)) = 0 & upright("stable fixed points")\
phi.alt_(upright(f p s_2)) = phi.alt_s thin & delta_(upright(f p s_2)) = - eta_0 / eta_1 & \
phi.alt_(upright(f p i_1)) = pi - phi.alt_s thin & delta_(upright(f p i_2)) = - eta_0 / eta_1 & upright("unstable fixed points")\
phi.alt_(upright(f p i_2)) = phi.alt_s thin & delta_(upright(f p i_1)) = 0 &
$)

#fig("11.9", [纵向天沟运动的轮廓，$cal(H) ( phi.alt thin delta ) =$ 常数 \[18\]，以及稳定 ($upright("pfS")_(1 thin 2)$) 和不稳定 ($upright("pfI")_(1 thin 2)$) 固定点。这里的案例是$phi.alt_s = 0 thin Delta = 1$和$eta_1 / eta_0 = 1$], "figures/fig_11_8.png", width: 86%)

#fig("11.10", [纵向天沟运动的轮廓 ($phi.alt_s = 0 thin eta_1 / eta_0 = 1$)，从左到右，$Delta = 0.7 thin 1$ 和 1.3], "figures/fig_11_9.png", width: 86%)

这导致了两种加速一堆的可能性，即，

(i) 在桶内进行半同步振荡（如图10.14，第 10.2.3 节方式）；

(ii) 沿着铲斗之间的通道移动，这种方法称为沟槽加速，或蛇形加速。

由分色定义的通道宽度和能量范围取决于$Delta$（式（11.4）。图 11.10 显示了各种 $Delta$ 值的纵向相空间肖像。

在 EMMA 环（图 11.3）中进行的实验证明了线性 FFAG 中的蛇形加速，并且在高加速率（$> 1$ MV/转）快速交叉整数共振（从 10 到 20 MeV/c 的过程中交叉了 9 个）时不存在发射度增长。困难在于大色品，这会导致横向退相干，从而导致发射率增长\[8\]，以及飞行时间对横向幅度的显着依赖性，这可能导致纵向发射率增长\[22\]。

#heading(level: 3, outlined: true, bookmarked: true)[11.2.3　同步辐射]

沿弧线的 SR 能量损失已在第 5 章、Betatron、第 5.2.3 节 中引入，因为该效应首次在循环加速器中观察到。该理论材料适用于束流线，包括 FFAG 线。束流发射度扰动与能量扩散成正比（式（5.13）$sigma_E / E prop gamma^(5 / 2) / rho$），这可能导致高能量下发射度大幅增长。

假设一束沿线性 FFAG 晶格行进，例如 eRHIC ERL 返回环路 \[10\] 或 FFA\@CEBAF RLA 再循环弧 \[16\]。辐射将发生在沿轨迹的偶极场区域。为了简单起见，下面考虑 DF 双峰，这可以很容易地扩展到三重态。在目前的形式方法中，这些磁体可以是偏置四极子，也可以是组合功能偶极子。

在弧形 $Delta theta$ 上，曲率为 1/$rho$，假设为常数，能量损失 (式（5.12） 和能量扩散 (式（5.13）) 可以分别写成 \[11\]

#eqn("11.5", $
overline(Delta E) / E_(upright("ref")) = 1.9 times 10^(- 15) frac(gamma^3 Delta theta, rho) thin thin #h(2em) sigma_E / E_(upright("ref")) = 3.8 times 10^(- 14) frac(gamma^(5 / 2) sqrt(Delta theta), rho)
$)

分别取聚焦磁体（QF）和散焦磁体（BD）的平均半径，

#eqblock($
rho_(upright("BD")) approx frac(s_(upright("BD")), Delta theta_(upright("BD"))) thin thin #h(2em) rho_(upright("QF")) approx frac(s_(upright("QF")), Delta theta_(upright("QF")))
$)

与 $s_(upright("BD"))$ 和 $s_(upright("QF"))$ 弧长。另外考虑$l_(upright("BD"))$、$l_(upright("QF"))$磁铁长度，

#eqblock($
s_(upright("BD")) approx l_(upright("BD")) thin thin #h(2em) s_(upright("QF")) approx l_(upright("QF"))
$)

在一个单元上，这产生：

#eqn("11.6", $
overline(Delta E) [ M e V ] approx 0.96 times 10^(- 15) gamma^4 (l_(upright("BD")) / rho_(upright("BD"))^2 + l_(upright("QF")) / rho_(upright("QF"))^2)
$)

再加上$< ( 1 / rho )^2 > approx 1 / < rho^2 >$，能量扩散的估计为

#eqn("11.7", $
sigma_E approx 1.94 times 10^(- 14) gamma^(7 / 2) sqrt(frac(l_(upright("BD")), | rho_(upright("BD"))^3 |) + frac(l_(upright("QF")), | rho_(upright("QF"))^3 |))
$)

束在$[ s thin s_f ]$距离上的延长可以写成\[23\]

#eqblock($
sigma_l = (sigma_E / E) thin [1 / L_(upright("bend")) integral_s^(s_f) (D_x ( s ) T_51 ( s_f arrow.l s ) + D'_x ( s ) T_52 ( s_f arrow.l s ) - T_56)^2 thin d s]^(1 / 2)
$)

对弯道进行积分，$D_x$和$D'_x$色散函数及其导数，$T_(5 i)$一阶映射的轨迹延长系数（$i = 1 thin 2 thin 5 thin 6$分别代表x， $x'$、$delta l$、$delta p / p$坐标）。

#fig("11.11", [平均能量损失（左轴）和能量扩散（右轴）。实线：理论，分别为式（11.6）和11.7。标记：$E : thin 6.322 arrow.r 21.164 thin upright("step") 1.322$ GeV 再循环，来自 Monte Carlo SR 跟踪。下水平刻度：$a = 1.16 thin times 10^(- 3)$是电子旋磁异常], "figures/fig_11_10.png", width: 86%)

作为说明，图 11.11 显示了 3.8 公里长的 eRHIC ERL（能量回收直线加速器）返回回路的情况，该回路由 6 个弧组成，每弧 120 个单元，基于 练习 11.2 中研究的单元。十一条束流在环中循环，能量为 $E : thin 6.322 arrow.r 21.164 thin upright("step") 1.322$ GeV。能量损失的能量依赖性在 $a gamma = 30 - 35$ 区域显示出局部最小值，这与等磁晶格中经典的 $gamma^4$ 依赖性不同（式（5.14），因为曲率半径在 7.9 $arrow.r$ 21.2 GeV 能量范围内变化很大） （图11.11）。

#heading(level: 3, outlined: true, bookmarked: true)[11.2.4　极化]

磁场中的自旋动力学已在第 3.2.5 节中介绍。在长束流线和特定条件下，自旋运动可能会与贝塔振荡运动发生共振\[24\]（自旋共振运动在第 4.2.5 节、8.2.4和9.2.7中介绍）。然而，在束流线中通常不应出现这种情况，因此此处不予考虑。

电子自旋进动角度$a gamma alpha$（$a = 1.16 thin times 10^(- 3)$是电子旋磁异常）（图3.16）。环中最终的进动率为每转 $a gamma$ (式（3.33）。

考虑到前面提到的 eRHIC 线性 FFAG \[10\]，其中偏振方向位于弯曲平面中，束中的动量扩散是去偏振的原因之一。在径向和纵向场分量的作用下，垂直运动（轨道或电子感应加速器）导致自旋离开中平面，也导致去极化。光子的随机发射引起自旋扩散，这也有助于束流去偏振。该效果在第 9.2.7 节中介绍。就数值积分而言，自旋扩散是自旋运动逐步积分的子产物，解释了光子发射的蒙特卡罗模拟。 eRHIC 中自旋扩散的理论演化满足 \[25\]

#eqn("11.8", $
vec(overline(Delta E^2), overline(Delta E Delta phi.alt), overline(Delta phi.alt^2)) = mat(delim: "(", 1, 0, 0; alpha s, 1, 0; alpha^2 s^2, 2 alpha s, 1) vec(overline(Delta E^2), overline(Delta E Delta phi.alt), overline(Delta phi.alt^2))_(s = 0) + omega times vec(s, alpha s^2 / 2, alpha^2 s^3 / 3)
$)

，其中 s 是场内距离，$omega = C macron(lambda)_c r_e gamma^5 E^2 / rho^3 approx 1.44 times 10^(- 27) gamma^5 E^2 / rho^3$，$alpha = a thin / rho E_0 approx 2.27 / rho$（$macron(lambda)_c = ℏ / m_e c$ 电子康普顿波长，$C = 110 sqrt(3) / 144$，$E_0 = m_e c^2 / e$ 电子休息）质量）。

假设起始状态$vec(overline(Delta E^2), overline(Delta E Delta phi.alt), overline(Delta phi.alt^2))_(s = 0) = 0$（这是图 11.12 中每个能量的情况），产生 $sigma_E = overline(Delta E^2)^(1 / 2) = sqrt(omega s)$（顺便与熟悉的$sigma_E / E = 3.8 thin times 10^(- 14) gamma^(5 / 2) / rho^(3 / 2) sqrt(s)$ 等同），因此

#eqn("11.9", $
sigma_phi.alt = overline(Delta phi.alt^2)^(1 / 2) = sqrt(frac(omega alpha^2 s^3, 3)) = frac(alpha s, sqrt(3)) sigma_E thin\
upright(" or, given ") s = 2 pi rho thin quad sigma_phi.alt / sigma_E = 8.23 upright("[rad/GeV/turn]")
$)

#fig("11.12", [在每次通过时从弯曲平面旋转扩散（不累积）。 5,000 个电子束跟踪的情况（空心圆圈），来自 式（11.8）（虚线）], "figures/fig_11_11.png", width: 86%)

作为说明，图 11.12 显示了在上述 3.8 km 长的 eRHIC 返回环路中，自旋角度相对于弯曲平面的 rms 值$sigma_phi.alt$ 的演变。 $sigma_phi.alt$ 在每次通过时计算 12 种不同的能量 $E : thin 6.322 arrow.r 21.164 thin upright("step") 1.322$ GeV。这是练习 11.2的成果。

#heading(level: 2, outlined: true, bookmarked: true)[11.3　练习]

第一个练习涉及 EMMA 格子和环。最后通过 6D 束加速模拟得出结论。

第二个练习涉及第二个高能 eRHIC 21 GeV ERL 再循环回路 (FFAG2) 的 DF 单元。模拟包括同步加速器辐射和自旋扩散。

#exer("11.1", [EMMA 戒指])

解答11.1

在本练习中，构建了 EMMA 单元和 42 单元环（图 11.3）输入数据文件（在\[26, 27\]之后），并生成了它们的光学参数。安装加速间隙并模拟快速加速循环。

图 11.13 显示了 EMMA 环的概要，这是当前练习的结果。

#fig("11.13", [EMMA 环及其注入和提取踢隔系统，以及 15 MeV 轨道（四极透镜中的粗线，蓝色）。使用zpop获得的图表，菜单7：1/1打开ZGOUBI.plt； 2/\[42, 48\] 为 $X thin Y$ 实验室坐标； 7 绘制], "figures/fig_11_12.png", width: 86%)

(a) 构建 EMMA 单元。参数如表 11.1 所示。

考虑四极子的三种不同模拟：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [使用MULTIPOL和硬边模型；],
    [•], [对边缘场采用 MULTIPOL 核算，取 MULTIPOLE\[XE $=$ XS $=$ 5 cm, $lambda_E = lambda_S = 2$ cm\] ($X_(E thin S) gt.double lambda_(E thin S)$) 以保证与四极体中的场相比，衰减的末端（被截断的地方）可以忽略不计；],
    [•], [使用DIPOLES\[$R M approx 10^5$\]，两个四极子都包含在DIPOLES\[AT\]孔径内，以便允许重叠区域中边缘场的线性叠加（相加）。对于这三个不同的模型，重复以下操作：绘制能量 $E : 10 arrow.r 20 thin upright("MeV") thin upright("step") 1$ MeV 的演化，],
    [•], [实验室框架内的闭轨道；沿着后者的领域；],
    [•], [电子感应加速器的功能和沿细胞的分散；],
    [•], [曲调；],
    [•], [飞行时间。使用 REBELOTE\[IOPT $=$ 1\] do-loop 中嵌入的 FIT 进行闭轨能量扫描。在循环内添加 MATRIX\[IORD $=$ 1, IFOC $=$ 11\]（就在 REBELOTE 之前），以在每个循环处获取调谐和周期波束矩阵。],
  )
]

(b) 给出最大稳定振幅（水平和垂直）的相空间图。

#tabcap("11.1")[EMMA 环的参数，42 边多边形。池是直的，360/42 度多边形角位于长漂移和 QD 四极透镜之间的界面处]
#block(width: 100%, above: 0.3em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
  #set text(size: 8.2pt)
  #table(
    columns: (10fr, 8fr, 15fr,),
    align: left + top,
    inset: 3pt,
    stroke: none,
    table.hline(stroke: 0.7pt),
    [能量范围], [MeV], [ 10–20 ],
    [圈数], [], [ \<16 ],
    [周长], [米], [ 16.568 ],
    [格子], [], [D/F 双透镜体],
    [细胞数量], [], [ 42 ],
    [RF 频率和范围], [GHz；兆赫兹], [ 1.3; 5.6 ],
    [射频腔体数量], [], [ 19 ],
    [射频电压], [kV/腔], [ 20–120 ],
    table.cell(colspan: 3)[EMMA 细胞：],
    [– 长度], [厘米], [ 39.448 ],
    [– 漂移，短/长], [厘米], [ 5/21 ],
    [– 长度，QD/QF], [厘米], [ 7.57/5.878 ],
    [– 梯度，QD/QF], [吨/米], [ 4.704/6.695 ],
    [– QD/QF 偏移], [厘米], [ 3.4048/0.7514 ],
    table.hline(stroke: 0.7pt),
  )
]

(c) 蛇形加速。

构建EMMA环——此阶段可以制作图11.13。使用 CAVITE\[IOPT $=$ 7\]为每个细胞添加一个加速腔（请注意，EMMA 只有 19 个腔，因为注射系统采用两个系列的三个细胞：两个踢脚和一个隔膜，以及提取系统：一个隔膜和两个踢脚 \[26, 27\]）。从 第 11.2.2 节 计算出在 $tilde.op 15 - 20$ 圈中从 10 MeV 加速到 20 MeV 的适当射频电压。

模拟空心束团（即所有电子都在一个共同不变量上；OBJET\[KOBJ $=$ 8\] 可用于此目的）的加速循环至 20 MeV，然后减速至 10 MeV。生成逐向相空间轨迹。逐向数据的存储可以使用FAISTORE。

#exer("11.2", [eRHIC ERL FFAG2 循环。同步辐射。偏振])

解11.2

直线加速器环电子离子对撞机的 eRHIC 项目（图 11.4）基于现有的 RHIC，以及由 RHIC 环旁边的两个线性 FFAG 再循环回路（FFAG1 和 FFAG2）组成的电子 ERL。 ERL 将电子束通过 1.322 GeV 直线加速器，达到 21.164 GeV，然后回到 1.3 GeV 以进行能量回收 \[11, 12\]。

在此模拟练习中，考虑了 6.322–21.164 GeV FFAG2 再循环回路。产生四极双透镜态单元的光学特性，以及同步加速器辐射对电子动力学和偏振的影响。更多模拟及其结果可以在 \[11, 12\] 中找到。

与 RHIC 类似的周期性，电子 ERL 返回回路由 6 个六分仪组成，与 6 个长直线交错。每个六分仪由 120 个单元组成。其中一条直线包括一台 1.322 GeV 直线加速器。

(a) 按照表 11.2 中给出的参数构建 DF 四极双联池输入数据文件。使用 MULTIPOL 和硬边模型来模拟两个四极透镜。

#tabcap("11.2")[eRHIC ERL FFAG2 返回环路的 DF 四极双联池参数 \[12，附录 A\]。 BD 和 QF 都是偏置四极子，这里视为组合功能偶极子]
#block(width: 100%, above: 0.3em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
  #set text(size: 8.2pt)
  #table(
    columns: (10fr, 10fr, 12fr,),
    align: left + top,
    inset: 3pt,
    stroke: none,
    table.hline(stroke: 0.7pt),
    [顶部再循环能量], [GeV], [ 21.164 ],
    [第一次再循环能量], [GeV], [ 6.622 ],
    [单元长度], [米], [ 3.3624 ],
    [每个六分仪的细胞数量], [], [ 120 ],
    table.cell(colspan: 3)[细胞结构，按顺序：],
    [上游漂流长度], [米], [ 0.09652479 ],
    table.cell(colspan: 3)[BD组合功能偶极子：],
    [– 长度], [米], [ 1.129301 ],
    [– 偶极场], [T], [ 0.00293364 ],
    [– 渐变], [T/m], [ −0.5225857 ],
    [中通道长度], [米], [ 0.19304957 ],
    table.cell(colspan: 3)[QF 四极透镜：],
    [– 长度], [米], [ 1.847002 ],
    [– 偶极场], [T], [ 0.00293364 ],
    [– 渐变], [T/m], [ 0.3728876 ],
    [下游漂流长度], [米], [ 0.09652479 ],
    table.hline(stroke: 0.7pt),
  )
]

(b) 考虑细胞。生成再循环能量 $E : 6.322 arrow.r 21.164 thin upright("GeV") thin upright("step ") 1.322$ GeV 的演化图，其中：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [周期轨道；],
    [•], [沿后者的场地；],
    [•], [飞行时间；],
    [•], [曲调和色品；],
    [•], [BD 和 QF 上的自旋弯曲平面分量（假设以 $arrow(S) = arrow(S)_l$ 进入单元）。],
  )
]

使用 REBELOTE\[K $=$ 0, IOPT $=$ 1\] do-loop 中嵌入的 FIT 进行闭轨能量扫描。在循环中添加 MATRIX 以获得曲调和周期束流矩阵。 MATRIX\[PRINT\] 可用于在 ZGOUBIMATRIX.out 中记录 MATRIX 计算结果。

生成 6.622 和 21.164 GeV 处的贝塔函数和沿着单元的色散图。

(c) 考虑 FFAG2 再循环回路，假设此处仅包含 6 个弧（无长直线），每个弧 120 个单元。引入同步辐射，其开关为SRLOSS\[KWRD $=$ MULTIPOL\]。

注意：此处不考虑第 9.2.5 节中讨论的场标度，该场标度使波束线强度适应上游SR损耗。原因是，(i) 目前的 FFAG 束流线包含 12 种不同的能量，(ii) 主要影响最高能量 21.164 GeV 的轨道螺旋效应在横向可接受范围内。

绘制再循环回路上每个粒子的能量损失以及辐射光子的均方根能量随能量变化的图表，从 6.322 GeV 到 21.164 GeV。

检查理论预期。

(d) 添加旋转，开始时纵向旋转 5,000 度。绘制从 6.322 GeV 到 21.164 GeV 的 12 次再循环期间垂直自旋角的平均值和均方根值随能量变化的图表。

检查理论预期。

给出水平和纵向发射率的能量演化。

#exer("11.3", [eRHIC 22 GeV ERL，从开始到结束])

解11.3

该模拟通过扩展器、组合器和直线加速器在单个线性 FFAG2 环路中将束流再循环 23 次。束流能量首先增加，从 6.622 GeV 增加到 21.164 GeV，然后减少，回到 6.622 GeV。这里参考\[12, 31\]是个好主意。

(a) eRHIC 从头到尾的模拟需要建造其 120 m、1.322 GeV 直线加速器。后者由 42 个模块组成。模块近似为 DRIFT\[L $=$ 53.249249 cm\]-CAVITE\[K $=$ 0, IOPT $=$ 10\]-DRIFT\[L $=$ 53.249249 厘米\]。 CAVITE\[K $=$ 0, IOPT $=$ 10\] 是一个点变换，但其数据包括长度，以便允许更新粒子的飞行距离和时间 \[28，参见.甲米特\]。参数如下：长度1.7749m；射频 422.26 兆赫；峰值电压31476190V；射频相位$pi / 2$；矩阵模型选项 +1 \[28\] 参见。 $upright("CAVITE") [ I O P T = 10 thin thin I O P = + 1 ]$\]。峰值电压为 31.47619 MVolts，同步相位为$pi / 2$，42 个模块总计 1.322 GeV。

在相同值的水平和垂直不变量$epsilon.alt_Y = epsilon.alt_Z = 25 thin pi mu$m 上分布几十个电子，已标准化。将腰部的不变量定向在直线加速器的两个平面的中间。可以使用MCOBJET\[KOBJ $=$ 3\]。通过直线加速器传输这些粒子，生成初始和最终不变量（水平和垂直）的图表。

(b) 此从头到尾的 eRHIC ERL 模拟使用之前练习的结果。设置后，它将束流从 6.622 GeV 提升到 21.164 GeV，然后再降低到 6.622 GeV。

模拟需要使用关键字

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [REBELOTE\[IOPT $=$ 1\] 结合 GOTO\[PASS\#\] 和 GOTO\[GOBACK\] 将波束切换到适当的子系统（返回环路、扩展器、组合器和直线加速器），],
    [•], [REBELOTE\[IOPT $=$ 1, LMNT $=$ DRIFT\[DltaPhase\]\] 在直线加速器入口处按 pi 翻转 RF 相位，以便从第 14 号通道开始进行能量回收，],
    [•], [包含丰富，因此允许再循环通道、扩展器、组合器和直线加速器使用单独的数据文件，这具有简化主输入数据文件的额外优点，],
    [•], [FINISH，结束作业，代替在此上下文中不能使用的 END。],
    [•], [AUTOREF 可能，用于在子系统入口处对束流进行精确居中。],
  )
]

此外，还必须设置扩展器和重组器输入数据文件。它们可以作为模块在 https:\//SourceForge.net/p/ZGOUBI/code/HEAD/tree/branches/exemples/didacticExercises/LR-eRHIC/upDown.dat 文件中找到。

#heading(level: 2, outlined: true, bookmarked: true)[11.4　本章习题解答：FFAG（线性型）]

#exer("11.1", [EMMA戒指])

(a) EMMA Cell 和光学参数。

$bullet$ 对于四极透镜的硬边模型：使用 MULTIPOL\[$X E = X S = 0$, $lambda_E = lambda_S = 0$\]。输入数据文件如表 11.3 所示。

$bullet$ 对于考虑边缘场的四极模型：使用 MULTIPOL\[$X E = X S = 5$ cm, $lambda_E = lambda_S = 2$ cm\]（边缘范围 $lambda_(upright("E,S"))$ 与四极透镜孔径）。因此，在表 11.3 中替换

#codefig("figures/fig_11_13.png", width: 90%)

作者：

#codefig("figures/fig_11_14.png", width: 90%)

$bullet$ 使用偶极子的单元模型\[$R M arrow.r oo$\]：输入数据文件可以在\[26，表3\]中找到，它产生的磁场可以在\[26，图5\]中找到。

使用这三种不同模型中的任何一种：使用 REBELOTE do-loop 中嵌入的 FIT \[28，cf. REBELOTE\]，查找单元末端的周期性 Y、T 水平条件，适用于从 10 MeV 到 20 MeV 的 11 种不同能量。 MATRIX\[PRINT\]将矩阵计算结果堆叠在ZGOUBI.MATRIX.out中。

射线追踪结果如图 11.14、11.15、11.16 和 11.17 所示。光学函数，图 11.16，是使用 ZGOUBI 包 \[29\] 中的 \[pathTo\]/ZGOUBI-code/toolbox/betaFromPlt 工具计算的。

完成所有三个模型的结果由读者完成。类似的情况可以在 ZGOUBI SourceForge 存储库 https:\//SourceForge.net/p/ZGOUBI/code/HEAD/tree/branches/exemples/ 文件夹中的各种示例中找到。

#tabimg("11.3", [输入数据文件：EMMA 单元 EMMACell.inc。该文件定义了双单元段\#S\_cell 到\#E\_cell，以供进一步问题使用。按原样运行，它计算 11 个不同能量的一阶映射，从 10 到 20 MeV，步长 1 MeV], "figures/tab_11_2.png", width: 87.4%)

#fig("11.14", [沿着一对细胞的闭合轨道。使用zpop获得的图表：菜单7； 1/1 打开ZGOUBI.plt； 2/\[42,48\] $X_(upright("lab"))$ 与 $Y_(upright("lab"))$； 7 绘制], "figures/fig_11_15.png", width: 86%)

#fig("11.15", [边缘场模型中沿闭合轨道的场。使用zpop获得的图表：菜单7； 1/1 打开ZGOUBI.plt； BZ 与 s 为 2/\[6,32\]； 7 绘制], "figures/fig_11_16.png", width: 86%)

#fig("11.16", [贝塔函数和沿单元的色散（在重叠边缘场区域存在一些伪影）], "figures/fig_11_17.png", width: 86%)

#fig("11.17", [调谐和飞行时间抛物线作为粒子能量的函数], "figures/fig_11_18.png", width: 86%)

问题(c)中需要注入时的周期束流矩阵。 REBELOTE 扫描第一步的值是：

#codefig("figures/fig_11_19.png", width: 90%)

(b) 最大稳定振幅。

它们是使用 ZGOUBI 包 \[30\] 中的 \[pathTo\]/ZGOUBI-code/toolbox/searchStabLim 工具计算的。结果如图 11.18 和 11.19 所示。

#fig("11.18", [最大稳定水平振幅，在 10、13、15、17 和 20 MeV 处从内到外不变], "figures/fig_11_20.png", width: 86%)

#fig("11.19", [最大稳定垂直振幅，在 10、13、15、17 和 20 MeV 处从内到外不变], "figures/fig_11_21.png", width: 86%)

(c) 蛇形加减速循环。

#tabimg("11.4", [左输入数据文件，EMMA2Cells+CAV.inc：EMMA双单元和加速腔。该文件定义了单元段\#S\_2cells-withCAV 到\#E\_2cells-withCAV 包含在完整环的右侧文件中。右输入数据文件：EMMA环中加速-减速的300个电子束], "figures/tab_11_3.png", width: 90%)

表 11.4 中给出了该模拟的输入数据文件：以每腔 68 kV 的加速率在 17 圈内跟踪 300 个电子束。粒子数据依次记录在 ZGOUBI.fai 中。跟踪结果如图11.20所示。

#exer("11.2", [eRHIC ERL FFAG2 循环。同步辐射。偏振])

(a) eRHIC FFAG2 DF 单元的输入数据文件 \[12\]。

根据表 11.2 的参数构造的输入数据文件在表 11.5 中给出。通过细胞的轨道角是明确的，作为 MULTIPOL\[ALE\] 参数，因此 6 条弧的总偏差，即乘以 120 个细胞，为

#eqblock($
720 times 2 times ( thin underbrace(1.6564835 thin times 10^(- 3), upright("-ALE in BD")) + underbrace(2.7090305 thin times 10^(- 3), upright("-ALE in QF")) thin ) approx 2 pi upright(thin) r a d
$)

与目前的工作假设一致（实际的环设计略有不同，它由六个 102 单元弧、弧之间的色散抑制器 FFAG 部分组成 \[11\]，以及直线加速器末端的合并器和组合器部分）。最好先在 ZGOUBI.res 中检查运行此文件时获得的单元格长度。

#fig("11.20", [EMMA 环中$10 lt.eq E lt.eq 20$ MeV 范围内的加速-减速循环的纵向相空间。此处显示了超过 17 个回合的逐回合记录。使用zpop获得的图表：菜单7； 1/5 打开ZGOUBI.fai； 2/\[18, 19\] 用于 E 与 RF 相位； 7 绘制], "figures/fig_11_22.png", width: 86%)

#tabimg("11.5", [输入数据文件：eRHIC DF 四极双联池。事实上，它为 6.622 GeV 的 DF 单元生成传输矩阵和周期束流矩阵。该文件定义段 S\_eRHIC\_BDCell:E\_eRHIC\_BDCell 用于后续输入数据文件中的 INCLUDE], "figures/tab_11_4.png", width: 90%)

(b) DF 单元的光学参数。

#tabimg("11.6", [输入数据文件：MATRIX 计算的 do-loop 扫描。结果记录在 ZGOUBI.MATRIX.out 中（MATRIX\[PRINT\] 的结果）。该文件包括从表 11.5 的输入数据文件中抓取的 S\_eRHIC\_BDCell:E\_eRHIC\_BDCell 段], "figures/tab_11_5.png", width: 90%)

扫描负责为 12 次扫描中的每一次生成细胞参数。表 11.6 给出了一个典型的输入数据文件，它在 MATRIX 计算上循环，从而生成波数和其他参数的扫描，记录在 ZGOUBI.MATRIX.out 中。后者是使用 gnuplot 脚本读取并绘制的（表 11.6）。结果如图 11.21 所示。

#fig("11.21", [扫描细胞调谐$nu_Y$（方形标记）和$nu_Z$（圆形），以了解$6.622 arrow.r 21.164$ GeV eRHIC FFAG2 回路中的 12 个再循环能量。实线是为了引导眼睛], "figures/fig_11_23.png", width: 86%)

使用 OBJET\[KOBJ $=$ 6\] 和 MATRIX\[IORD $=$ 2, IFOC $=$ 11\] 添加色品计算。或者也可以使用 TWISS 命令，但它需要更长的时间，因为它比 MATRIX 执行更多操作。

周期轨道：OPTIONS\[.plt, 2\] (表 11.6) 导致 ZGOUBI.plt 中四极透镜上的逐步粒子数据的对数。这些数据包括周期性轨道坐标以及沿后者的磁场。要获取图表，可以使用 SourceForge 中 ZGOUBI 工具箱中的 gnuplot 脚本，该脚本位于文件夹 \[pathTo\]/ZGOUBI-code/toolbox/gnuplot\_Zplt 中。例如，$B_Z ( s )$使用gnuplot\_Zplt\_sBZ.gnu。轨迹使用 gnuplot\_Zplt\_sYZ.gnu。表 11.6 中再现了 gnuplot 命令。预期结果如图 11.22 所示。

#fig("11.22", [左红色曲线：12 个周期轨道穿过 FFAG 单元四极透镜的横向偏移（垂直为空）。右图：在硬边模型中沿着这 12 个轨道经历的磁场], "figures/fig_11_24.png", width: 86%)

#fig("11.23", [6.622 GeV（左）和 21.164 GeV（右）的光学函数，来自 FFAG2 单元的逐步射线追踪], "figures/fig_11_25.png", width: 86%)

Betatron 功能：上一个练习中处理了类似的问题（参见图 11.16），这里应用相同的方法。预期结果如图 11.23 所示。

自旋组件：在 OBJET 后添加 PARTICUL\[POSITRON\] 和 SPNTRK\[KSO $=$ 1\]，定义初始自旋坐标。他们将被跟踪并记录在 ZGOUBI.plt 中。 $S_X thin S_Y$和$S_Z$分别是第33、34和35列\[28，第 8.3 节\]。

(c) SR 能量损失。

表 11.7 中给出了该模拟的输入数据文件。它的工作原理：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [MCOBJET\[KOBJ $=$ 3\] 定义了一个 6D 束，由 5,000 个电子组成，此处 6D 发射率为空。由于 REBELOTE\[K $=$ 0\]，MCOBJET 在每次新传递开始时生成一组新的初始坐标（即新 D 值的周期轨道坐标 Y 和 T）],
    [•], [定义 PARTICUL 是必要的，因为计算 SR 以及自旋运动的积分需要质量和电荷],
    [•], [单元被包含 720 次，组成了环],
    [•], [REBELOTE 循环 12 次，处理 12 遍（最低能恰好被处理两次，不是问题 - REBELOTE 也可以从第二个能量开始 11 遍）],
    [•], [在启动下一个通道之前，REBELOTE\[NPRM $=$ 45, 40, 41\] 相应地更改粒子的相对参考动量（D 参数，MCOBJET 下的编号 45）和周期坐标（Y 和 T，MCOBJET 下的编号 40 和 41）。后者取自问题（b）的结果。],
  )
]

感兴趣的信息恰好在 ZGOUBI.res 中——不需要任何其他日志文件。即，在 SRPRNT 下发现的“每次通过的每个粒子的平均能量损失”和“辐射光子的平均能量”。图 11.24 显示了一个图表，该图表是使用表 11.7 中给出的 gnuplot 脚本获得的。对照理论预期进行检查的工作留给读者。

#tabimg("11.7", [输入数据文件：传输 5000 个电子束，考虑 SR 能量损失。初始 6D 发射率为空。环由 720 个单元组成（无长直道）], "figures/tab_11_6.png", width: 83.7%)

#fig("11.24", [FFAG2 再循环回路上 12 个再循环能量下的平均能量损失（左轴，实心方块）和辐射光子的均方根能量（右轴，空心圆圈）的能量依赖性。实线是为了引导眼睛], "figures/fig_11_26.png", width: 86%)

FAISCEAU 计算此处 5,000 个粒子的浓度椭圆。因此，同步加速器辐射引起的发射度增长图可以通过与 SR 损耗图类似的方式获得（参见 gnuplot 脚本，表 11.7），通过在 ZGOUBI.res 的 FAISCEAU 下找到的“(Y, T)”、“(Z, P)”和“(t, K)”的 grep 来获得，例如（最后的情况，21.164 GeV 再循环）：

#codefig("figures/fig_11_27.png", width: 90%)

(d) 添加旋转。

SPNTRK\[KSO $=$ 1\]（沿 X 轴的初始旋转，纵向）包含在表 11.7 (c) 中使用的输入数据文件中。运行它还可以跟踪旋转。作为 FAISTORE 命令的结果，粒子和自旋数据记录在 ZGOUBI.fai 中。

因此，只需根据之前的问题结果生成一个图表即可。有多种方法可以根据循环末端的 5000 个电子样本计算 rms 自旋角。可以使用辅助程序，gnuplot 脚本中的 awk 命令是另一种可能性。结果如图 11.25 所示，其中还显示了 3 个不同通道（第 6、8 和 11）处的纵向旋转分量的直方图，说明了初始垂直抖动。

#fig("11.25", [左：由于能量扩散、跟踪（标记）和式（11.9）（虚线）导致的偏振损耗。右图：在存在初始 $delta Z = 0.1$ mm 垂直束流抖动的情况下，第 6、8 和 11 遍的垂直旋转角直方图], "figures/fig_11_28.png", width: 86%)

#exer("11.3", [eRHIC 22 GeV ERL，从开始到结束])

这里是一个好主意，参考\[11, 12\]。

(a) eRHIC 直线加速器。

eRHIC 120 m, 1.322 GeV 直线加速器本质上基于 CAVITE。 CAVITE\[IOPT $=$ 10\] 使用 Chambers 矩阵传输粒子 \[28，参见甲米特\]。使用 $I O P = plus.minus 1 thin plus.minus 2$ 标志可以考虑或不考虑横向阻尼。

eRHIC 直线加速器仿真输入数据文件如表 11.8 所示。跟踪结果如图11.26所示。

#tabimg("11.8", [输入数据文件。左：linacModule.inc，定义了 eRHIC 直线加速器的模块。右：linac.INC.dat，定义 42 模块，120 m 长 1.322 GeV 直线加速器], "figures/tab_11_7.png", width: 90%)

#fig("11.26", [初始 1000 个粒子束，所有横向粒子坐标均取给定不变量$gamma u^2 + 2 alpha u u' + beta u' ""^2 = epsilon.alt_u / pi$，从直线加速器的入口到出口进行跟踪（u 代表 Y 或 Z；$epsilon.alt_Y = epsilon.alt_Z = 25 thin pi mu$m，归一化，此处为 6.622 GeV）。该图显示了直线加速器入口（会聚椭圆）和出口（发散椭圆）处的水平（左图）和垂直（右图）相空间], "figures/fig_11_29.png", width: 86%)

(b) eRHIC，从开始到结束。

设置输入数据文件的指南可以在 https:\//SourceForge.net/p/ZGOUBI/code/HEAD/tree/branches/exemples/didacticExercises/LR-eRHIC/ 文件夹中的现有完整再循环直线加速器模拟、能量回收直线加速器 (ERL)、12 次向上 11 次向下找到。该 ERL 模拟基于以下关键字：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [REBELOTE\[IOPT $=$ 1\] 与 GOTO\[PASS\#\] 和 GOTO\[GOBACK\] 结合将波束切换到适当的子系统（返回环路、扩展器、组合器和直线加速器），],
    [•], [REBELOTE\[IOPT $=$ 1, LMNT $=$ DRIFT\[DltaPhase\]\] 在直线加速器入口处按 pi 翻转 RF 相位，以便从第 14 号通道开始进行能量回收，],
    [•], [大量使用 INCLUDE，以便允许再循环通道、扩展器、组合器和直线加速器使用单独的数据文件，这具有简化主输入数据文件的额外优点，],
    [•], [FINISH，结束作业，代替在此上下文中不能使用的 END。],
  )
]

#block(width: 100%, above: 0.8em, below: 0.4em)[
  #set par(first-line-indent: 0pt, leading: 0.7em)
  #set text(size: 7.9pt, fill: luma(108))
  开放获取 本章根据知识共享署名 4.0 国际许可证 (http:\//creativecommons.org/licenses/by/4.0/) 的条款获得许可，该许可证允许以任何媒介或格式使用、共享、改编、分发和复制，只要您对原作者和来源给予适当的认可，提供知识共享许可证的链接并表明是否进行了更改。除非材料的出处另有说明，本章中的图像或其他第三方材料均包含在本章的知识共享许可中。如果材料未包含在本章的知识共享许可中，并且您的预期用途不受法律法规允许或超出了允许的用途，则您将需要直接获得版权所有者的许可。
]

#heading(level: 2, outlined: true, bookmarked: true)[参考文献]

#bibitem("1", [F.E. Mills, C. Johnstone, Proceedings of the 4th International Conference on Physics Potential & Development of$mu^(+) - mu^(-)$Colliders, San Francisco, CA (UCLA, Los Angeles, CA, 1999), pp. 693–698])

#bibitem("2", [C. Johnstone, et al., Fixed field circular accelerator designs, in Proceedings of the 1999 Particle Accelerator Conference, New York (1999). https:\//accelconf.web.cern.ch/p99/PAPERS/THP50.PDF. Fig. 11.1: Copyrights under license CC-BY-3.0, https:\//creativecommons.org/licenses/by/3.0; no change to the material])

#bibitem("3", [S. Koscielniak, C. Johnstone, Longitudinal dynamics in an FFAG accelerator under conditions of rapid acceleration and fixed, high RF, in Proceedings of the 2003 Particle Accelerator Conference. https:\//accelconf.web.cern.ch/p03/PAPERS/TPPG009.PDF])

#bibitem("4", [D. Trbojevic, et al., Fixed field alternating gradient lattice design without opposite bend, in Proceedings of EPAC 2002, Paris, France. https:\//accelconf.web.cern.ch/e02/PAPERS/WEPLE051.pdf])

#bibitem("5", [J.S. Berg, et al., Cost-effective design for a neutrino factory. Phys. Rev. Spec. Topics - Accel. Beams 9, 011001 (2006). https:\//journals.aps.org/prab/pdf/10.1103/PhysRevSTAB.9.011001])

#bibitem("6", [S. Machida, et al., What we learned from EMMA, in MO2PB01 Proceedings of Cyclotrons 2013, Vancouver, BC, Canada])

#bibitem("7", [R. Edgecock, EMMA - the world’s first non-scaling FFAG, in THOBAB01 Proceedings of PAC07, Albuquerque, New Mexico, USA])

#bibitem("8", [S. Machida, et al., Acceleration in the linear non-scaling fixed-field alternating-gradient accelerator EMMA. Nat. Phys. 8, 243–247 (2012). https:\//www.nature.com/articles/nphys2179])

#bibitem("9", [J.S. Berg, The EMMA lattice NIM A 596, 276–284 (2008)])

#bibitem("10", [D. Trbojevic, et al., ERL with non-scaling fixed field alternating gradient lattice for eRHIC, in IPAC2015, Richmond, VA, USA. https:\//accelconf.web.cern.ch/IPAC2015/papers/tupty047.pdf])

#bibitem("11", [F. Méot, et al., Tracking studies in eRHIC energy-recovery recirculator. Tech Note C-A/eRHIC/45, BNL C-AD, Upton, LI, NY 11973 (2015). https:\//www.osti.gov/biblio/1210189])

#bibitem("12", [F. Méot, et al., eRHIC ERL modeling in zgoubi. Tech Note C-A/eRHIC/49, BNL C-AD, Upton, LI, NY 11973 (2016). https:\//technotes.bnl.gov/PDF?publicationId=38865. https:\//www.osti.gov/biblio/1335396])

#bibitem("13", [D. Trbojevic, CBETA Technical Report. Tech Note BNL-211697-2019-TECHCBETA/031 (2018). https:\//www.osti.gov/servlets/purl/1515414])

#bibitem("14", [C. Mayes, CBETA Multipass lattice design, in Proceedings of the ERL Workshop, CERN, June 20 (2017). https:\//accelconf.web.cern.ch/erl2017/talks/tuidcc003\_talk.pdf. Fig. 11.5: Copyrights under license CC-BY-3.0, https:\//creativecommons.org/licenses/by/3.0; no change to the material])

#bibitem("15", [F. Méot, et al., Simulation of the CBETA 4-pass FFAG ERL using field-maps - exclusively. Tech Note BNL-211811-2019-JAAM, BNL (2019). https:\//www.osti.gov/servlets/purl/1529889])

#bibitem("16", [S.A. Bogacz, et al., 20-24 GeV FFA CEBAF energy upgrade, in 12th International Particle Accelerator Conference IPAC2021, Campinas, SP, Brazil. https:\//accelconf.web.cern.ch/ipac2021/papers/mopab216.pdf])

#bibitem("17", [F. Méot, N. Tsoupas, S. Brooks, D. Trbojevic, Beam dynamics validation of the halbach technology FFAG cell for cornell-BNL energy recovery Linac. Nuclear Inst. Methods Phys. Res. A 896, 60–67 (2018)])

#bibitem("18", [F. Lemuet, Collection and muon acceleration in the neutrino factory project. Ph.D. Thesis dissertation, CEA and CERN, Paris-Saclay University (2007). https:\//inis.iaea.org/collection/NCLCollectionStore/\_Public/42/013/42013892.pdf])

#bibitem("19", [https:\//cds.cern.ch/collection/Neutrino%20Factory%20Notes?as=1&ln=ru])

#bibitem("20", [https:\//www.bnl.gov/ffaworkshop/events/])

#bibitem("21", [E. Keil, A.M. Sessler, Muon acceleration in FFAG rings. CERN-NUFACT-note-139, CERN-AB-2004-033 (ABP) (2004). https:\//cds.cern.ch/record/784564/files/nufact-note-139.pdf])

#bibitem("22", [J.S. Berg, Amplitude dependence of time of flight and its connection to chromaticity. NIMA 570(1), 15–21 (2007)ADShttps:\//doi.org/10.1016/j.nima.2006.09.099])

#bibitem("23", [G. Leleux, et al., Synchrotron radiation perturbations in long transport lines, in Proceeding of the PAC 1991 Accelerator Conference. https:\//accelconf.web.cern.ch/p91/PDF/PAC1991\_0517.PDF])

#bibitem("24", [F. Méot, V. Litvinenko, T. Roser, Polarization transport in the ERL-ERL FCC e+ e- Collider. Tech Note C-A/AP/684 BNL C-AD (2022)])

#bibitem("25", [V. Ptitsyn, Electron polarization dynamics in eRHIC, in EIC’14 Workshop. http:\//appora.fnal.gov/pls/eic14/agenda.full])

#bibitem("26", [F. Méot, Y. Giboudot, et al.: Beam dynamics simulations regarding the experimental FFAG EMMA, using the on-line code. THPD023, Proceedings of IPAC’10, Kyoto, Japan. https:\//accelconf.web.cern.ch/IPAC10/papers/thpd023.pdf])

#bibitem("27", [F. Méot, The ray-tracing code Zgoubi - status. Nuclear Instrum. Methods Phys. Res. A 767, 112–125 (2014)ADShttps:\//doi.org/10.1016/j.nima.2014.07.022])

#bibitem("28", [F. Méot, Zgoubi users’ guide. https:\//www.osti.gov/biblio/1062013-zgoubi-users-guide An up-to-date version of the guide: https:\//sourceforge.net/p/zgoubi/code/HEAD/tree/trunk/guide/Zgoubi.pdf])

#bibitem("29", [From zgoubi toolbox, part of the sourceforge package: a Fortran tool to compute optical functions from a zgoubi.plt output file, and some related gnuplot scripts, see the README and example, there: https:\//sourceforge.net/p/zgoubi/code/HEAD/tree/trunk/toolbox/betaFromPlt/])

#bibitem("30", [From zgoubi toolbox, part of the sourceforge package: a Fortran tool to perform a dynamic aperture scan, and some related gnuplot scripts, see the README and example, there: https:\//sourceforge.net/p/zgoubi/code/HEAD/tree/trunk/toolbox/searchStabLim/])

#bibitem("31", [F. Méot, et al., Tracking studies in eRHIC energy-recovery recirculator. Tech Note C-A/eRHIC/45, BNL C-AD, Upton, LI, NY 11973 (2015). https:\//www.osti.gov/biblio/1210189])
