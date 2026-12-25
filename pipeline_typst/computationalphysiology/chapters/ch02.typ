#import "../template.typ": *

#h1[第 2 章　有髓与无髓轴突束触突耦合的 EMI 建模]

#block(width: 100%, above: 0.3em, below: 0.7em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em, spacing: 0.3em)
  #align(center)[
    #text(size: 11.4pt, fill: luma(35))[Alessandro Gatti, Ramón Nartallo-Kaluarachchi, Abhinav Uppal, Pietro Benedusi]
  ]
  #v(0.35em)
  #align(center)[
    #set text(size: 8.5pt, fill: luma(75))
    #set par(leading: 0.68em, spacing: 0.25em)
    Alessandro Gatti：意大利特伦托大学数学系；Ramón Nartallo-Kaluarachchi：英国牛津大学数学研究所；\
    Abhinav Uppal：美国加州大学圣迭戈分校生物工程系；Pietro Benedusi：挪威 Simula 研究实验室数值分析与科学计算系。\
    通讯作者：Pietro Benedusi（#link("mailto:benedp@simula.no")[#text("benedp@simula.no")]）。
  ]
]

#block(width: 100%, fill: box-bg, stroke: (left: 2.4pt + accent2), inset: (left: 11pt, right: 10pt, top: 8pt, bottom: 8pt), radius: 2pt, above: 0.8em, below: 1.0em)[
  #set par(first-line-indent: 2em, justify: true, leading: 0.80em, spacing: 0.55em)
  #set text(size: 9.7pt)
  #text(weight: "bold", fill: accent)[摘要]　本报告考察用于沿三维轴突模拟动作电位的细胞外—膜—细胞内（EMI）框架，研究该模型中髓鞘化的作用以及触突耦合的可能性。此外，我们在带有制造解的简单几何上评估一系列 Runge–Kutta 时间步进算法的收敛性与稳定性。我们首先分析单根轴突以及髓鞘对动作电位速度的影响；随后使用由九根圆柱组成的三维几何表示轴突束，研究有髓与无髓两种情形下中央轴突中的诱导电位。最后，我们讨论触突耦合的生物学意义，以及三维建模对精确模拟脉冲神经元的重要性。
]

== 2.1　引言

Hodgkin 与 Huxley 在 1952 年的工作 [1] 是定量描述兴奋性神经元放电化学过程的开创性尝试。此后，人们发展了多种替代模型，例如 FitzHugh–Nagumo [2] 和 Hindmarsh–Rose [3] 的常微分方程模型，用于对可兴奋细胞建模。神经网络的出现进一步使人们将神经元建模为空间中的单个点，仅具有随时间变化的动力学。在本报告中，我们探讨两种必须考虑空间与时间动力学才能准确模拟动作电位传播与诱导的生物学情景。具体而言，我们研究髓鞘化 [4] 以及轴突束中的触突耦合 [5] 的影响。为此，我们使用近期的 EMI 模型，将空间动力学纳入偏微分方程（PDE）框架 [6]。

=== 2.1.1　髓鞘化

髓鞘是延展并发生修饰的质膜，以螺旋方式包裹在神经轴突周围 [7]。它来源于外周神经系统（PNS）中的施万细胞以及中枢神经系统（CNS）中的少突胶质细胞，并成为这些细胞的一部分。每个产生髓鞘的细胞只为轴突的一个节段提供髓鞘。郎飞结是轴突上未被覆盖的短小部分，对髓鞘的功能至关重要。髓鞘增加了轴突膜电阻，延长其电空间常数，从而促进信号沿轴突的传输。此外，髓鞘降低了轴突膜电容，因此去极化细胞所需的电荷（以 $"Na"^+$ 的形式）更少。这两种效应都提高了动作电位传播的速度。

=== 2.1.2　触突耦合

“触突（ephapse）”一词由 Arvanitaki 于 1941 年提出 [8]，用以描述相互接触或紧密相邻、但不通过解剖学上分化的突触相连的神经结构。Arvanitaki 当时研究的是一个实验制备：两根乌贼（Sepia officinalis）巨大轴突通过相互接触（在 4 至 5 cm 长的轴突上接触 5 mm）形成触突；此后，“触突耦合”一词被用来描述非连续性神经元膜之间的短程耦合 [9]，有时也被称为“电场效应” [10]。

正如单个神经元放电可以产生细胞外动作电位一样，网络水平的活动也能改变神经组织中的局部电环境。细胞外电位及其梯度电场的这种时空变化会反馈到同一网络中，从而诱导触突耦合 [5]。这种电学触突耦合可与离子型触突耦合相对照，后者是指细胞外离子浓度的局部变化改变 Nernst 电位 [11]。

尽管与化学突触或电突触相比，神经元之间的触突耦合可被视为一种弱效应（内源电场的测量值量级为几 $"mV"\/"mm"$，实验数据综述见 [12]），但它在健康和病理神经组织中仍可能具有网络层面的意义 [10]。例如，弱电场可以夹带慢速新皮层振荡 [13]。此外，轴突束中触突耦合的数学模型表明，它可以诱导放电活动的同步化 [14] 并调节传导延迟 [15]。

在病理情景中，触突夹带被认为与考虑受损神经元的神经退行性疾病模型有关 [16]。触突耦合还被假设参与由颅神经受压脱髓鞘导致的病理过程，例如经第五对脑神经的三叉神经痛（面部疼痛）[17] 以及第八对脑神经的前庭阵发症（短暂发作性眩晕）（[18, 19]）。

因此，研究触突耦合可以增进我们对健康与病理条件下网络层面反馈的理解。触突耦合的建模研究还具有转化价值：为外源性（经颅）刺激方案的设计提供评估框架 [12]。鉴于细胞外电位在触突耦合中的关键作用，我们在本文中扩展了先前使用 EMI 框架对轴突束建模的工作 [11]，在轴突束中对比无髓轴突与有髓轴突。

== 2.2　方法

=== 2.2.1　EMI 模型

EMI 模型是一个 PDE 框架，近期被发展用于从第一性原理模拟神经元和心肌细胞等可兴奋细胞 [6]。它把细胞外空间、细胞膜和细胞内空间划分为不同的组成部分。当同时考虑空间与时间动力学时，它适用于模拟髓鞘化和触突耦合的影响。对于单个细胞（记为 $Omega_i$）被细胞外域 $Omega_e$ 包围的情形，EMI 模型由以下耦合 PDE–ODE 给出：

#eq("2.1", $ nabla dot.op (sigma_i nabla u_i) &= f, quad "in" quad Omega_i, \ nabla dot.op (sigma_e nabla u_e) &= g, quad "in" quad Omega_e, \ sigma_e nabla u_e dot.op bold(n)_e &= -sigma_i nabla u_i dot.op bold(n)_i equiv I_m, quad "at" quad Gamma, \ v &= u_i - u_e, quad "at" quad Gamma, \ (partial v)/(partial t) &= 1/C_m (I_m - I_"ion"), quad "at" quad Gamma, $)

其中 $u_i$、$u_e$ 和 $v$ 分别为细胞内、细胞外和膜电位，通常以 mV 为单位。此外，$sigma_i$ 与 $sigma_e$ 分别为细胞内和细胞外电导（通常以 mS/cm 为单位），$C_m$ 是膜电容（通常以 µF/cm² 为单位），$Gamma$ 表示细胞膜。$bold(n)_i$ 与 $bold(n)_e$ 表示向外指向的法向量。通过膜上通道、泵和交换体的离子电流记为 $I_"ion"$，通常以 µA/cm² 为单位。模型域的示意图见图 2.1。

我们假设外边界 $partial Omega_e$ 是绝缘的，这导致如下 Neumann 边界条件：

#eq("2.2", $sigma_e nabla u_e dot.op bold(n)_e = 0, quad "at" quad partial Omega_e.$)

#figblock("2.1", [EMI 模型域示意，包括细胞外域 $Omega_e$、细胞膜 $Gamma$ 和细胞内域 $Omega_i$。$bold(n)_e$、$bold(n)_i$ 表示法向量，$partial Omega_e$ 表示细胞外空间的边界。], {
  align(center, box(width: 64%, canvas({
    import draw: *
    // 细胞外域与细胞内域
    rect((-3.1, -1.7), (3.1, 1.7), fill: rgb("#d79a94"), stroke: 0.8pt + luma(60), radius: 1pt)
    rect((-1.9, -1.0), (1.3, -0.05), fill: rgb("#e9b37d"), stroke: 0.8pt + luma(60), radius: 1pt)
    content((-2.82, 1.32), text(size: 8.6pt, fill: rgb("#5a2f2b"))[细胞外域], anchor: "west")
    content((1.9, 1.08), text(size: 11pt, {[$Omega_e$]}))
    content((-1.62, -0.55), text(size: 11pt, {[$Omega_i$]}), anchor: "west")
    // 细胞膜标记：Gamma 标注在膜左侧，中文名称用引线指到膜边界
    content((-2.18, -0.55), text(size: 11pt, {[$Gamma$]}), anchor: "east")
    line((1.3, -0.55), (1.62, -0.55), stroke: 0.55pt + luma(70))
    content((1.72, -0.55), text(size: 8.4pt, fill: rgb("#5a2f2b"))[细胞膜], anchor: "west")
    // n_i：由细胞内指向胞外
    line((-0.75, -0.05), (-0.75, 0.86), stroke: 0.8pt + luma(30), mark: (end: "stealth", scale: 0.55))
    content((-0.48, 0.78), text(size: 10pt, {[$bold(n)_i$]}), anchor: "west")
    // n_e：细胞外域在膜处的向外法向（由膜指向细胞内）
    line((0.12, -0.05), (0.12, -0.78), stroke: 0.8pt + luma(30), mark: (end: "stealth", scale: 0.55))
    content((0.38, -0.46), text(size: 10pt, {[$bold(n)_e$]}), anchor: "west")
    // 外边界法向
    line((0.8, 1.7), (0.8, 2.55), stroke: 0.8pt + luma(30), mark: (end: "stealth", scale: 0.55))
    content((1.04, 2.28), text(size: 10pt, {[$bold(n)_e$]}), anchor: "west")
    content((1.85, 2.28), text(size: 10.5pt, {[$partial Omega_e$]}), anchor: "west")
  })))
})

=== 2.2.2　数值方法

==== 2.2.2.1　EMI 模型的多维原始形式

为了对 EMI 模型进行数值积分，我们导出其弱形式 [6]。特别地，我们采用多维原始形式，其表述如下：求 $u_i in V_i = H^1(Omega_i)$、$u_e in V_e = H^1(Omega_e)$、$I_m in Q^* = H^(-1/2)(Gamma)$，使得

#eq("2.3", $ integral_(Omega_i) sigma_i nabla u_i dot.op nabla v_i dif x - integral_Gamma I_m v_i dif s &= integral_(Omega_i) f v_i dif x, \ integral_(Omega_e) sigma_e nabla u_e dot.op nabla v_e dif x - integral_Gamma I_m v_e dif s &= integral_(Omega_i) g v_e dif x, \ integral_Gamma -u_e j_m dif s + integral_Gamma u_i j_m dif s - integral_Gamma Delta t C_m^(-1) I_m j_m dif s &= integral_Gamma h j_m dif s, $)

对所有检验函数 $v_i in V_i$、$v_e in V_e$ 和 $j_m in Q^*$ 成立 [6]。在该形式中，含时方程按隐式 Euler 格式离散。已知右端项 $h$ 将先前的跨膜电位解 $v_0$ 与离子电流 $I_"ion"$ 的取值组合为 $h equiv v_0 - C_m^(-1) Delta t I_"ion"$。不过，如下一节所讨论，最后一个方程可以根据任意时间离散格式加以修改。

==== 2.2.2.2　EMI 模型中的 Runge–Kutta 时间步进

如上所述，弱形式的推导需要选择一种时间离散。根据所选的时间步进算法，最终方程会有所不同。我们考虑研究充分的 Runge–Kutta（RK）方法，这是一族经典的 ODE 积分器 [20]。对于如下形式的齐次微分方程：

#eq("2.4", $(d y)/(d t) = f(y(t)),$)

一个 $s$ 阶 RK 格式是如下形式的一步法：

#eq("2.5", $y_(n+1) = y_n + h sum_(i=1)^s b_i k_i,$)

其中

#eq("2.6", $k_1 = f(y_n),$)
#eq("2.7", $k_s = f(y_n + h sum_(j=1)^s a_(s j) k_j).$)

因此，该方法由矩阵—向量对 $(bold(A), bold(b))$ 唯一确定，其中 $bold(A) = (a_(i j))$、$bold(b) = (b_1, dots, b_s)$。我们还可以定义向量 $bold(k) = (k_1, dots, k_s)$。为使该方法具有 $s$ 阶相容性，$bold(A)$、$bold(b)$ 必须满足一定条件，这限制了给定阶数的 RK 方法数量。当 $bold(A)$ 为对角元为零的下三角矩阵时，方法为显式；否则为隐式。我们考察广义 RK 格式下最终 EMI 方程的形式，包括被动电导动力学和 Hodgkin–Huxley 电导动力学。

==== 2.2.2.3　被动电导 EMI 模型

考虑 EMI 模型中具有被动电导的含时方程，对应 $I_"ion"(v) = v$ [6]：

#eq("2.8", $(d v)/(d t) = 1/C_m (I_m - v(t)).$)

考虑 $s$ 阶 RK 方法，我们对该方程离散化：

#eq("2.9", $v_(t+1) = v_t + h sum_(i=1)^s b_i k_i,$)
#eq("2.10", $= v_t + h bold(b)^T bold(k).$)

我们进一步注意到

#eq("2.11", $k_i = 1/C_m (I_m - v_t - h sum_(j=1)^s a_(i j) k_j),$)

将其写成向量记号为

#eq("2.12", $bold(k) = 1/C_m (I_m - v_t) bold(u) - h bold(A) bold(k),$)

其中 $bold(u)$ 是全 1 的 $s$ 维向量。定义 $beta = h/C_m$，并令 $bold(I)$ 为 $s$ 维单位矩阵，假设 $bold(I) + beta bold(A)$ 可逆，则可将 $bold(k)$ 显式地写为

#eq("2.13", $bold(k) = 1/C_m (I_m - v_t) (bold(I) + beta bold(A))^(-1) bold(u).$)

于是，我们的 RK 格式可以写为

#eq("2.14", $v_(t+1) = (1 - beta bold(b)^T (bold(I) + beta bold(A))^(-1) bold(u)) v_t + beta bold(b)^T (bold(I) + beta bold(A))^(-1) bold(u) I_m.$)

根据 EMI 模型的弱形式，这给出守恒律

#eq("2.15", $ integral_Gamma u_i dif s - integral_Gamma u_e dif s - beta bold(b)^T (bold(I) + beta bold(A))^(-1) bold(u) integral_Gamma I_m dif s = (1 - beta bold(b)^T (bold(I) + beta bold(A))^(-1) bold(u)) integral_Gamma v_t dif s. $)

给定 Butcher 表 $(bold(A), bold(b))$，可以利用该表述计算函数

#eq("2.16", $g_"RK"(beta) = beta bold(b)^T (bold(I) + beta bold(A))^(-1) bold(u),$)

进而可在 EMI 模型上实现任意 RK 格式。此外，我们注意到 $g_"RK"(beta)$ 与研究充分的 RK 族稳定性函数有关，后者定义为 [20]

#eq("2.17", $R(z) = 1 + z bold(b)^T (bold(I) - z bold(A))^(-1) bold(u),$)

即二者满足关系

#eq("2.18", $g_"RK"(beta) = 1 - R(-beta),$)

从而得到守恒律

#eq("2.19", $integral_Gamma u_i dif s - integral_Gamma u_e dif s + (R(-beta) + 1) integral_Gamma I_m dif s = R(-beta) integral_Gamma v_t dif s.$)

稳定性函数可以写为

#eq("2.20", $R(z) = (det(bold(I) - z bold(A) + z bold(u) bold(b)^T))/(det(bold(I) - z bold(A))),$)

其中对于显式格式，由于其下三角性，分母为 1。因此，对于显式格式，稳定性函数 $R$ 以及 $g_"RK"$ 是 $s$ 次多项式，记为 $p_s(beta)$，其形式为

#eq("2.21", $p_s(beta) = sum_(n=1)^s (-1)^(n+1) beta^n Theta(bold(A), bold(b), n),$)

其中

#eq("2.22", $Theta(bold(A), bold(b), n) = sum_(i_0 = n)^s b_(i_0) sum_(i_1 = n-1)^(i_0 - 1) a_(i_0, i_1) dots.c sum_(i_k = n-k)^(i_(k-1) - 1) a_(i_(k-1), i_k) dots.c sum_(i_(n-1) = 1)^(i_(n-2) - 1) a_(i_(n-2), i_(n-1)),$)

对 $n = 2, dots, s$ 成立，并推广到 $n = 1$：

#eq("2.23", $Theta(bold(A), bold(b), 1) = sum_(i_0 = 1)^s b_(i_0).$)

这给出守恒律

#eq("2.24", $integral_Gamma u_i dif s - integral_Gamma u_e dif s - p_s(beta) integral_Gamma I_m dif s = (1 - p_s(beta)) integral_Gamma v_t dif s.$)

按照这一过程，我们可以导出与一系列显式和隐式 RK 格式相关联的函数 $g_"RK"$。此外，我们注意到，对于 $p$ 阶显式 RK 格式，有如下逼近：

#eq("2.25", $R(z) = 1 + z + z^2/(2!) + z^3/(3!) + dots + z^p/(p!) + O(z^(p+1)),$)

因此 $R(z) = e^z + O(z^(p+1))$。利用这一性质，我们可以定义如下格式，它能够以 $p$ 阶逼近任意显式 $p$ 阶 RK 格式：

#eq("2.26", $integral_Gamma u_i dif s - integral_Gamma u_e dif s + (e^(-beta) + 1) integral_Gamma I_m dif s = e^(-beta) integral_Gamma v_t dif s,$)

表 2.1 中称之为“指数函数”（EF）。该格式表示线性含时方程的精确解。

如上所示，在被动电导模型中使用高阶格式和隐式格式都可以通过直接计算实现，因此不会带来额外的计算成本。

#tab("2.1", [常用 Runge–Kutta 格式及其相应的函数 $g_"RK"(beta)$。], table(
  columns: (auto, auto, auto, auto, 1fr),
  stroke: 0.5pt + line-soft,
  inset: (x: 5pt, y: 2.8pt),
  align: (left + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
  fill: (x, y) => if y == 0 { luma(238) } else { none },
  table.header([*格式*], [*缩写*], [*阶数*], [*隐式/显式*], [$g_"RK"(beta)$]),
  [显式 Euler], [EE], [$1$], [E], [$beta$],
  [显式中点法], [EMP], [$2$], [E], [$beta - beta^2/2$],
  [Runge–Kutta 4], [RK4], [$4$], [E], [$beta - beta^2/2 + 1/6 beta^3 - 1/24 beta^4$],
  [隐式 Euler], [IE], [$1$], [I], [$beta/(1+beta)$],
  [梯形法则], [TPR], [$2$], [I], [$beta/2 + (beta - beta^2)/(2+beta)$],
  [指数函数], [EF], [$p in NN$], [E], [$1 - e^(-beta)$],
))

==== 2.2.2.4　RK 格式的数值收敛性

为了比较不同 RK 格式的收敛性与稳定性，我们考虑图 2.2 所示的简单正方形单位区域。

#figblock("2.2", [积分区域。$Omega_e$、$Omega_i$、$Gamma$ 分别表示细胞外空间、细胞内空间和细胞膜。], {
  align(center, box(width: 42%, canvas({
    import draw: *
    rect((0, 0), (4, 4), fill: rgb("#d79a94"), stroke: 0.8pt + luma(50))
    rect((1, 1), (3, 3), fill: rgb("#e9b37d"), stroke: 0.8pt + luma(50))
    content((3.45, 2.55), text(size: 10.5pt, {[$Omega_e$]}))
    content((2.0, 2.0), text(size: 10.5pt, {[$Omega_i$]}))
    content((-0.30, 0.25), text(size: 10pt, {[$Gamma$]}))
    line((-0.12, 0.40), (0.98, 0.98), stroke: 0.6pt + luma(40), mark: (end: "stealth", scale: 0.45))
    content((-0.32, -0.28), text(size: 8.6pt, {[$(0, 0)$]}))
    content((4.28, -0.28), text(size: 8.6pt, {[$(1, 0)$]}))
    content((4.28, 4.05), text(size: 8.6pt, {[$(1, 1)$]}))
    content((-0.32, 4.05), text(size: 8.6pt, {[$(0, 1)$]}))
    content((1.55, 0.62), text(size: 6.8pt, {[$(0.25, 0.25)$]}))
    content((3.05, 0.66), text(size: 6.8pt, {[$(0.75, 0.25)$]}))
    content((3.05, 3.32), text(size: 6.8pt, {[$(0.75, 0.75)$]}))
    content((0.95, 3.32), text(size: 6.8pt, {[$(0.25, 0.75)$]}))
  })))
})

采用制造解方法 [21]，我们定义源函数

#eq("2.27", $f = f(x, y, t) = -8 pi^2 sin(2 pi x) sin(2 pi y)(1 + e^(-t)),$)
#eq("2.28", $g = g(x, y, t) = -8 pi^2 sin(2 pi x) sin(2 pi y).$)

在这种情况下，精确解为

#eq("2.29", $u_i(x, y, t) = (1 + e^(-t)) sin(2 pi x) sin(2 pi y),$)
#eq("2.30", $u_e(x, y, t) = sin(2 pi x) sin(2 pi y),$)
#eq("2.31", $v(x, y, t) = e^(-t) sin(2 pi x) sin(2 pi y).$)

我们使用有限元方法（FEM）计算数值解 $tilde(u)_i^(N,Delta t)$、$tilde(u)_e^(N,Delta t)$、$tilde(v)^(N,Delta t)$ 与上述精确解之间的 $L^2$ 误差。我们给出两个误差项：

#eq("2.32", $e_u^(N,Delta t) = sqrt(||u_i - tilde(u)_i^(N,Delta t)||^2 + ||u_e - tilde(u)_e^(N,Delta t)||^2),$)
#eq("2.33", $e_v^(N,Delta t) = sqrt(||v - tilde(v)^(N,Delta t)||^2).$)

我们分别就时间和空间分辨率评估收敛性。对于空间收敛性测试，固定 $Delta t = 0.01 \/ 64$，改变网格分辨率参数 $N = 16, 32, dots, 256$，它等于区域空间离散每个方向上的区间数，如图 2.5 所示。对于时间分辨率，固定 $N = 512$ 并进行两项实验。首先，对 $n = 0.1, 0.5, 1, 2, 4, 8, 16, 32$ 取 $Delta t = 0.01 \/ n$，如图 2.6 所示。

==== 2.2.2.5　主动电导模型

对于具有主动电导的 EMI 模型，含时方程变为 [6]

#eq("2.34", $(d v)/(d t) = 1/C_m (I_m - I_"ion"(v(t))),$)

其中 $I_"ion"(v(t))$ 是非线性函数，例如 Hodgkin–Huxley 型。在这种情况下，应用 RK 格式时无法导出显式表达式。给定具有 Butcher 表 $(bold(A), bold(b))$ 的隐式 RK 格式，该格式仍为

#eq("2.35", $v_(t+1) = v_t + h sum_(i=1)^s b_i k_i,$)
#eq("2.36", $= v_t + h bold(b)^T bold(k).$)

然而，$k_i$ 的方程给出一个需要在每个时间步求解的非线性方程组：

#eq("2.37", $k_i = 1/C_m (I_m - I_"ion"(v_t + h sum_(j=1)^s a_(i j) k_j)),$)

将其写成向量记号为

#eq("2.38", $bold(k) = 1/C_m (I_m - bold(F)_"ion"(v_t, bold(A), bold(k))),$)

其中

#eq("2.39", $bold(F)_"ion"(v_t, bold(A), bold(k)) = mat(delim: "(", I_"ion"(v_t + bold(e)_1^T bold(A) bold(k)); dots.v; I_"ion"(v_t + bold(e)_s^T bold(A) bold(k))),$)

这里 ${bold(e)_i}_(i=1)^s$ 是 $RR^s$ 中的标准基向量。

最常见的是 Hodgkin–Huxley 型主动电导 [1]：

#eq("2.40", $I_"ion"(v) = g_"Na"(v)(v - E_"Na") + g_"K"(v)(v - E_"K") + g_L(v)(v - E_L) + g(v)(v - E_"Na"),$)

其中每种离子的门控变量 $g_"ion"$ 是由 ODE 的解给出的 $v$ 的非线性函数。这种形式允许我们为该模型定义半隐式格式。在每个时间步，门控变量按照某种数值方法更新，通常采用 Rush–Larsen 方法 [22]。为定义半隐式格式，我们用膜电位 $v_t$ 而非 $v_t + h sum_(j=1)^s a_(i j) k_j$ 来更新门控变量。这样便得到关于 $k_i$ 的简化线性方程组：

#eq("2.41", $ k_i = 1/C_m [I_m - g_"Na"(v_t)(v_t + h sum_(j=1)^s a_(i j) k_j - E_"Na") - g_"K"(v_t)(v_t + h sum_(j=1)^s a_(i j) k_j - E_"K") \ - g_L(v_t)(v_t + h sum_(j=1)^s a_(i j) k_j - E_L) - g(v_t)(v_t + h sum_(j=1)^s a_(i j) k_j - E_"Na")], $)

它是线性的。用向量记号，方程组变为

#eq("2.42", $bold(k) = 1/C_m [I_m - I_"ion"(v_t)] bold(u) - beta G bold(A) bold(k),$)

其中 $G = g_"Na"(v_t) + g_"K"(v_t) + g_L(v_t) + g(v_t)$。其解为

#eq("2.43", $bold(k) = 1/C_m [I_m - I_"ion"(v_t)] (bold(I) + beta G bold(A))^(-1) bold(u).$)

因此，该格式变为

#eq("2.44", $v_(t+1) = v_t + beta bold(b)^T [I_m - I_"ion"(v_t)] (bold(I) + beta G bold(A))^(-1) bold(u).$)

在弱形式下，这给出守恒律

#eq("2.45", $ integral_Gamma u_i dif s - integral_Gamma u_e dif s - beta bold(b)^T (bold(I) + beta G bold(A))^(-1) bold(u) integral_Gamma I_m dif s = integral_Gamma (v_t - I_"ion"(v_t)) bold(b)^T (bold(I) + beta G bold(A))^(-1) bold(u) dif s. $)

然而，所需计算的逆矩阵相当于在每个时间步求解一个线性系统。

=== 2.2.3　模型设置与几何

我们采用多维 EMI 形式（式 2.1）与隐式 Euler 格式（式 2.4），并使用 Hodgkin–Huxley 主动电导模型 [1]，以 Rush–Larsen 格式 [22] 积分。式 2.1 中的源项 $f$ 和 $g$ 设为零 [6]。

模型参数按表 2.2 选取。无髓轴突的电导值对应枪乌贼巨大轴突 [1]。对于有髓轴突，我们按比例缩放相应的无髓电导，使两种轴突类型的离子通道总数相匹配。轴突长度、半径和结长度经过选取，使几何与结果更易于可视化。$I_"ion"$ 中的突触电导 $g(v_t)$ 表示施加于无髓和有髓轴突一侧边缘长度为 $l_"node"$ 的突触上的刺激电流。

==== 2.2.3.1　有髓与无髓单根轴突

图 2.3 展示了我们在仿真中采用的几何，用于比较单根轴突在无髓（a）和有髓（b）情景下动作电位的速度。表 2.2 包含轴突所用的参数。

#figblock("2.3", [（a）无髓单轴突与（b）有髓单轴突的几何示意（简化重绘）。图中标注了细胞外半径 $r_"ex"$、细胞内半径 $r_"in"$、轴突长度 $L$、结间段长度 $l_"myel"$ 与郎飞结长度 $l_"node"$；参数取自表 2.2。], {
  align(center, box(width: 98%, canvas({
    import draw: *
    // 上图：无髓轴突
    content((-6.2, 2.35), text(size: 8pt, weight: "bold", {[（a）无髓单轴突（纵切面）]}))
    rect((-6.0, 1.15), (6.0, 1.95), fill: rgb("#d79a94"), stroke: 0.7pt + luma(70))
    rect((-6.0, 1.42), (6.0, 1.68), fill: rgb("#e9b37d"), stroke: 0.7pt + luma(70))
    content((6.45, 1.86), text(size: 6.8pt, {[$Omega_e$]}))
    content((6.45, 1.30), text(size: 6.8pt, {[$Omega_i$]}))
    content((2.0, 1.72), text(size: 8.0pt, {[$Gamma$]}))
    content((0.0, 2.18), text(size: 8.4pt, {[$L$]}))
    line((-6.5, 1.9), (-6.0, 1.9), stroke: 0.5pt + luma(50))
    content((-6.85, 1.9), text(size: 6.5pt, {[$r_"ex"$]}))
    line((-6.5, 1.32), (-6.0, 1.32), stroke: 0.5pt + luma(50))
    content((-6.85, 1.32), text(size: 6.5pt, {[$r_"in"$]}))
    // 下图：有髓轴突
    content((-6.2, 0.15), text(size: 8pt, weight: "bold", {[（b）有髓单轴突（纵切面）]}))
    rect((-6.0, -1.25), (6.0, -0.25), fill: rgb("#d79a94"), stroke: 0.7pt + luma(70))
    // 髓鞘节段（灰色块）
    let xs = (-5.3, -4.3, -3.3, -2.3, -1.3, -0.3, 0.7, 1.7, 2.7, 3.7, 4.7)
    for x in xs {
      rect((x, -1.2), (x + 0.82, -0.3), fill: rgb("#d5d8db"), stroke: 0.5pt + luma(90))
    }
    // 郎飞结处裸露的轴突内部（连续显示）
    rect((-6.0, -1.0), (6.0, -0.5), fill: rgb("#e9b37d"), stroke: 0.5pt + luma(70))
    content((6.45, -0.42), text(size: 6.8pt, {[$Omega_e$]}))
    content((6.45, -1.08), text(size: 6.8pt, {[$Omega_i$]}))
    content((1.0, -0.78), text(size: 8pt, {[$Gamma$]}))
    // 标注
    content((-3.9, -0.08), text(size: 7.4pt, {[$l_"myel"$]}))
    content((-0.9, -1.48), text(size: 7.4pt, {[$l_"node"$]}))
    content((2.4, -0.08), text(size: 8.4pt, {[$L$]}))
  })))
})

#tab("2.2", [有髓与无髓单根轴突仿真所用参数。], table(
  columns: (1fr, auto, auto),
  stroke: 0.5pt + line-soft,
  inset: (x: 5pt, y: 2.8pt),
  align: (left + horizon, center + horizon, center + horizon),
  fill: (x, y) => if y == 0 or y == 1 { luma(238) } else { none },
  table.header([*参数*], [*取值：无髓*], [*取值：有髓*]),
  [轴突长度 $L$（mm）], [$10$], [$10$],
  [细胞内半径 $r_"in"$（mm）], [$0.2$], [$0.2$],
  [细胞外半径 $r_"ex"$（mm）], [$1$], [$1$],
  [髓鞘厚度 $t_"myel"$（mm）], [—], [$0.2$],
  [郎飞结数目], [—], [$10$],
  [结长度 $l_"node"$（mm）], [—], [$0.1$],
  [结间距离 $l_"myel"$（mm）], [—], [$1$],
  [$overline(g)_L$（mS/cm²）], [$0.3$], [$3$],
  [$overline(g)_"Na"$（mS/cm²）], [$120$], [$1200$],
  [$overline(g)_"K"$（mS/cm²）], [$36$], [$360$],
  [$E_L$（mV）], [$-54.38$], [$-54.38$],
  [$E_"Na"$（mV）], [$54.8$], [$54.8$],
  [$E_"K"$（mV）], [$-88.98$], [$-88.98$],
))

==== 2.2.3.2　轴突束

对于考虑无髓轴突束的仿真，我们将九根轴突排布成 $3 times 3$ 网格。图 2.4 给出了这一空间排布的横截面。轴突束中的每根轴突都采用与前述单根轴突仿真相同的参数和几何。同样的排布与参数匹配方式也应用于 $3 times 3$ 的有髓轴突束。

对于无髓和有髓轴突束，外围的八根轴突均使用长度为 $l_"node"$ 的突触进行刺激（与单根轴突仿真相同），而轴突束中央的轴突不施加外部刺激。我们检查中央轴突的膜电压变化，以寻找触突耦合的证据。

#figblock("2.4", [九根轴突组成轴突束的排布。$Omega_i$ 表示每根轴突的细胞内空间，$Omega_e$ 表示细胞外空间，$Gamma$ 表示膜。], {
  align(center, box(width: 46%, canvas({
    import draw: *
    rect((-2.05, -2.05), (2.05, 2.05), fill: rgb("#e3f0f6"), stroke: 0.8pt + rgb("#3d6f8a"), radius: 3pt)
    for i in range(3) {
      for j in range(3) {
        let cx = -1.2 + i * 1.2
        let cy = -1.2 + j * 1.2
        circle((cx, cy), radius: 0.45, fill: rgb("#e9b37d"), stroke: 0.7pt + luma(55))
        content((cx, cy), text(size: 6.8pt, {[$Omega_i$]}))
      }
    }
    content((1.62, 1.62), text(size: 8pt, fill: rgb("#27536b"), {[$Omega_e$]}))
    content((-1.75, 1.68), text(size: 8pt, {[$Gamma$]}))
    line((-1.5, 1.58), (-1.43, 1.28), stroke: 0.5pt + luma(40), mark: (end: "stealth", scale: 0.4))
  })))
})

== 2.3　结果

=== 2.3.1　收敛性

#figblock("2.5", [固定时间步长下关于网格尺寸的收敛性。左：$e_u$；右：$e_v$。], {
  grid(
    columns: (1fr, 1fr),
    column-gutter: 10pt,
    panel("figures/ch2_fig2_5_left.svg", sub: [左：电势误差 $e_u$。]),
    panel("figures/ch2_fig2_5_right.svg", sub: [右：膜电位误差 $e_v$。]),
  )
})

#figblock("2.6", [小时间步长与固定网格尺寸下关于时间分辨率的收敛性。左：$e_u$；右：$e_v$。], {
  grid(
    columns: (1fr, 1fr),
    column-gutter: 10pt,
    panel("figures/ch2_fig2_6_left.svg", sub: [左：电势误差 $e_u$。]),
    panel("figures/ch2_fig2_6_right.svg", sub: [右：膜电位误差 $e_v$。]),
  )
})

首先，我们考虑前述方形套方形、被动电导、制造解问题的收敛结果。我们使用 FEniCS 以及表 2.1 所列的 RK 格式积分该系统。图 2.5 展示了一系列递增的空间（网格）分辨率下，细胞内—细胞外电势和膜电位的误差。如图所示，所有方法在网格分辨率方面收敛性相当，因为它们只调整时间步进误差。接下来，我们考虑一系列递减的时间步长。从图 2.6 可以看出，高阶方法受空间离散限制，但所有方法似乎都收敛到精确解。显然，高阶方法 EMP、RK4 和 TPR 的误差低于一阶方法 EE 和 IE。对于这些高阶方法，为了评估其收敛性和稳定性，我们找出它们获得相似误差值的时间步长。通过大幅增大时间步长，可以限制空间离散误差的影响，从而更有效地比较这些方法。如表 2.3 所示，高阶方法中最不稳定的是 EMP，其次是 RK4，最后是隐式格式 TPR。重要的是，高阶显式格式的误差要低得多，但稳定性较差。这意味着，取决于具体问题的约束，应选择隐式格式以获得更好的稳定性，或选择显式格式以获得更高的精度。

#tab("2.3", [高阶 RK 格式在大时间步长下的误差。], table(
  columns: (auto, auto, auto, auto, auto, auto, auto, auto, auto),
  stroke: 0.5pt + line-soft,
  inset: (x: 3.4pt, y: 2.6pt),
  align: center + horizon,
  fill: (x, y) => if y == 0 or y == 1 { luma(238) } else { none },
  table.header([$Delta t$], [RK4 $e_u$], [RK4 $e_v$], [$Delta t$], [EMP $e_u$], [EMP $e_v$], [$Delta t$], [TPR $e_u$], [TPR $e_v$]),
  [$2.5$], [$1.03 times 10^(-5)$], [$5.62 times 10^(-6)$], [$1.6$], [$1.03 times 10^(-5)$], [$2.15 times 10^(-4)$], [$3.0$], [$1.60 times 10^(-5)$], [$2.50 times 10^(-4)$],
  [$2.6$], [$2.99 times 10^(-5)$], [$4.70 times 10^(-4)$], [$1.8$], [$1.64 times 10^(-5)$], [$2.15 times 10^(-4)$], [$3.2$], [$1.30 times 10^(-4)$], [$2.17 times 10^(-3)$],
  [$2.7$], [$1.74 times 10^(-3)$], [$2.90 times 10^(-2)$], [$2.0$], [$1.65 times 10^(-1)$], [$2.78$], [$3.4$], [$1.12 times 10^(-3)$], [$1.87 times 10^(-2)$],
), size: 7.7pt)

=== 2.3.2　单根轴突中动作电位的传播速度

我们进行了一项仿真，比较有髓轴突与无髓轴突中动作电位的传播速度。图 2.7 显示了在膜上单一点及轴突末端记录到的两种情形下的膜电位。两种情形下的动作电位波形相似。关键区别在于，有髓轴突中的电位传播更快，因此更早到达轴突末端，如图 2.7 所示。

#figimg("2.7", [在轴突膜末端结处测得的有髓与无髓轴突电位随时间的变化。], "figures/ch2_fig2_7.svg", width: 56%)

我们的仿真支持这样一种生物学理论：髓鞘化使动作电位传播更快 [23]。这也进一步验证了通过调节郎飞结处电导值来对髓鞘化建模的方法。

=== 2.3.3　无髓与有髓轴突束中的触突耦合

接下来，我们模拟由九根圆柱组成的有髓与无髓轴突束，仅刺激外围的八根轴突，然后测量未受刺激的中央轴突中诱导出的活动。

#figblock("2.8", [两种情形下中央轴突中诱导出的动作电位，并与（选取的）周围轴突对比。], {
  grid(
    columns: (1fr, 1fr),
    column-gutter: 10pt,
    row-gutter: 6pt,
    panel("figures/ch2_fig2_8_a.svg", sub: [(a) 无髓情形下中央轴突与周围轴突动作电位的比较。]),
    panel("figures/ch2_fig2_8_b.svg", sub: [(b) 有髓情形下中央轴突与周围轴突动作电位的比较。]),
  )
  v(0.35em)
  align(center, box(width: 50%)[
    #panel("figures/ch2_fig2_8_c.svg", sub: [(c) 无髓与有髓情形下中央轴突动作电位的比较。])
  ])
})

在图 2.8（子图 2.8a）中，我们展示在无髓情形下确实发生了触突耦合，因为中央轴突中诱导出了动作电位。周围轴突与中央轴突的脉冲之间存在明显的时间滞后。在有髓情形下（图 2.8 子图 2.8b），也发生了触突耦合，中央轴突中出现了诱导电位。不过，有髓轴突的情形中没有这种时间滞后。图 2.8（子图 2.8c）并排展示了无髓与有髓中央轴突，突出了两种情形下诱导动作电位波形的差异。

#figblock("2.9", [无髓轴突束中央轴突在不同时刻诱导出的动作电位。箭头表示诱导电位分裂为向前和向后传播的冲动。], {
  grid(
    columns: (1fr, 1fr),
    column-gutter: 10pt,
    row-gutter: 6pt,
    panel("figures/ch2_fig2_9_a.svg", sub: [(a) $T = 4.76$ ms]),
    panel("figures/ch2_fig2_9_b.svg", sub: [(b) $T = 5.34$ ms]),
    panel("figures/ch2_fig2_9_c.svg", sub: [(c) $T = 5.82$ ms]),
    panel("figures/ch2_fig2_9_d.svg", sub: [(d) $T = 6.53$ ms]),
  )
})

有趣的是，在我们的仿真中，我们观察到中央无髓轴突存在反向传播现象，如图 2.9 所示。

我们的仿真表明，在 EMI 模型中，无论对于有髓还是无髓轴突，触突耦合都是可能的。此外，我们证明，在直接刺激和间接诱导下，髓鞘化都会大幅提高动作电位的传播速度。

== 2.4　讨论

在本报告中，我们提出了一种使用 EMI 框架 [6] 对轴突的髓鞘化和触突耦合进行建模的计算方法。作为该分析的一部分，我们研究了被动电导模型和 Hodgkin–Huxley 电导模型的一系列时间步进算法，得到了广义 RK 格式弱形式的解析表达式。因此，我们可以用任意 RK 格式对 EMI 模型进行积分。我们得出结论：高阶格式在稳定性和精度方面均具有优势，其中显式方法精度更高，隐式方法稳定性更好。我们的计算仿真还验证了髓鞘化加快动作电位传播的假设。最后，我们证明在 EMI 模型中，有髓和无髓轴突中都可以发生触突耦合，且髓鞘化加速了诱导动作电位的传播。

我们的工作进一步支持了这样一种观点：可兴奋细胞的生物物理模型应当考虑空间几何与动力学，以模拟更具特异性的生物学现象。髓鞘化和触突耦合都是神经元功能的重要特征，并在疾病中表现出病理改变，例如多发性硬化中的髓鞘丧失 [24] 或神经退行性条件下的触突夹带减弱 [16]。因此，本报告是迈向可兴奋细胞及其可能出现的现象之完整模型的重要一步。

尽管 EMI 框架是一个详细且具有生物物理真实性的模型，但使用更详细的 KNP-EMI 模型 [11] 开展进一步工作，将有助于更全面地分析调节诱导动作电位出现的参数，例如轴突束中轴突之间的距离。还可以考虑在脱髓鞘轴突中测得的参数值，用于对病理条件下的触突耦合建模 [25]。

此外，本报告是一个概念验证，表明在该模型中可以对触突耦合与髓鞘化建模，但并未声称能重现生物学实验中所见的精确动力学。进一步研究可以确认模型输出与理论预测（例如来自电缆方程 [26] 的预测）或实验结果是否一致。

== 参考文献

#reflist((
  [Alan Lloyd Hodgkin and Andrew Fielding Huxley. A quantitative description of membrane current and its application to conduction and excitation in nerve. *Journal of Physiology*, 117(4), 1952.],
  [Richard FitzHugh. Mathematical models of threshold phenomena in the nerve membrane. *The Bulletin of Mathematical Biophysics*, 17:257–278, 1955.],
  [J. L. Hindmarsh and R.M. Rose. A model of neuronal bursting using three coupled first order differential equations. *Proceedings of the Royal Society of London. Series B. Biological Sciences*, 221(1222):87–102, 1984.],
  [Daniel K Hartline. What is myelin? *Neuron Glia Biology*, 4(2):153–63, 2008.],
  [Costas A Anastassiou, Rodrigo Perin, Henry Markram, and Christof Koch. Ephaptic coupling of cortical neurons. *Nature Neuroscience*, 14(2):217–23, 2011.],
  [Aslak Tvieto, Kent-Andre Mardal, and Marie E Rognes. *Modeling Excitable Tissue: The EMI Framework*. Springer, 2021.],
  [Pierre Morell and Richard H Quarles. *Basic Neurochemistry: Molecular, Cellular and Medical Aspects*. Lippincott-Raven, 6th edition, 1999.],
  [A. Arvanitaki. Effects evoked in an axon by the activity of a contiguous one. *Journal of Neurophysiology*, 5(2):89–108, March 1942. Publisher: American Physiological Society.],
  [J. G. Jefferys. Nonsynaptic modulation of neuronal activity in the brain: electric currents and extracellular ions. *Physiological Reviews*, 75(4):689–723, October 1995. Publisher: American Physiological Society.],
  [Costas A. Anastassiou and Christof Koch. Ephaptic coupling to endogenous electric field activity: why bother? *Current opinion in neurobiology*, 31:95–103, 2015.],
  [Ada J. Ellingsrud, Andreas Solbrå, Gaute T. Einevoll, Geir Halnes, and Marie E. Rognes. Finite element simulation of ionic electrodiffusion in cellular geometries. *Frontiers in Neuroinformatics*, 14(11), 2020.],
  [Giulio Ruffini, Ricardo Salvador, Ehsan Tadayon, Roser Sanchez-Todo, Alvaro Pascual-Leone, and Emiliano Santarnecchi. Realistic modeling of mesoscopic ephaptic coupling in the human brain. *PLOS Computational Biology*, 16(6):e1007923, June 2020. Publisher: Public Library of Science.],
  [Flavio Fröhlich and David A. McCormick. Endogenous Electric Fields May Guide Neocortical Network Activity. *Neuron*, 67(1):129–143, July 2010.],
  [S. Binczak, J. C. Eilbeck, and A. C. Scott. Ephaptic coupling of myelinated nerve fibers. *Physica D: Nonlinear Phenomena*, 148(1):159–174, January 2001.],
  [Helmut Schmidt, Gerald Hahn, Gustavo Deco, and Thomas R. Knösche. Ephaptic coupling in white matter fibre bundles modulates axonal transmission delays. *PLOS Computational Biology*, 17(2):e1007858, February 2021. Publisher: Public Library of Science.],
  [Gabriel Moreno Cunha, Gilberto Corso, Marcelo M. S. Lima, and Gustavo Zampier dos Santos Lima. Electrophysiological damage to neuronal membrane alters ephaptic entrainment. *Scientific Reports*, 13(11974), 2023.],
  [Giovanni Grasso, Alessandro Landi, and Concetta Alafaci. A Novel Pathophysiological Mechanism Contributing to Trigeminal Neuralgia. *Molecular Medicine*, 22(1):452–454, January 2016. Number: 1 Publisher: BioMed Central.],
  [Thomas Brandt, Michael Strupp, and Marianne Dieterich. Vestibular paroxysmia: a treatable neurovascular cross-compression syndrome. *Journal of Neurology*, 263(1):90–96, April 2016.],
  [Emilie Kierig, Johannes Gerb, Rainer Boegle, Birgit Ertl-Wagner, Marianne Dieterich, and Valerie Kirsch. Vestibular paroxysmia entails vestibular nerve function, microstructure and endolymphatic space changes linked to root-entry zone neurovascular compression. *Journal of Neurology*, 270(1):82–100, January 2023.],
  [Ernst Hairer and Gerhard Wanner. *Solving Ordinary Differential Equations II: Stiff and Differential-Algebraic Problems*. Springer, 1996.],
  [Aslak Tvieto, Karoline Jaeger, Miroslav Kuchta, Kent-Andre Mardal, and Marie E Rognes. A cell-based framework for numerical modeling of electrical conduction in cardiac tissue. *Frontiers in Physics*, 5(48), 2017.],
  [S Rusch and H Larsen. A practical algorithm for solving dynamic membrane equations. *IEEE Transactions on Biomedical Engineering*, 25:389–392, 1978.],
  [D Purves, GJ Augustine, and D Fitzpatrick. *Neuroscience*. Sunderland, 2001.],
  [Maria Podbielska, Naren L Banik, Ewa Kurowska, and Edward L. Hogan. Myelin recovery in multiple sclerosis: The challenge of remyelination. *Brain Sciences*, 3(3):1282–1324, 2013.],
  [Michael Hines and Peter Shrager. A computational test of the requirements for conduction in demyelinated axons. *Restorative Neurology and Neuroscience*, 3(2):81–93, 1991.],
  [H Bokil, N Laaris, K Blinder, M Ennis, and A Keller. Ephaptic interactions in the mammalian olfactory system. *Journal of Neuroscience*, 21(20), 2001.],
))
