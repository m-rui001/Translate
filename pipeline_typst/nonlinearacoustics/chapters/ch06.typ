#import "../template.typ": *

= 第 6 章　辐射压力与声悬浮

#align(center)[#text(size: 9.5pt, fill: luma(90))[Taylor G. Wang、Chun P. Lee] ]

== 6.1 引言

声辐射压最早由 Lord Rayleigh（1902, 1905）作为电磁波所诱导压强的声学对应物加以研究。此后，许多研究者对这一课题进行了研究，得到了不同的结果（参见 Beyer, 1978 的综述）。之所以出现混淆，主要是因为该现象是一种非常微妙的非线性效应，有时必须非常仔细地提出问题才能得到唯一的答案。在本章中，我们将从基本原理出发来阐述这一课题（Lee and Wang, 1993）。我们将采用欧拉坐标，事实证明这比更传统的拉格朗日坐标要直接得多。

当声辐射压作用在一个小物体的表面上时，它对该物体施加一个净力，称为声辐射力。在实践中，与重力相比，这个力是非常微弱的。然而，近年来随着太空飞行所提供的微重力环境的可及性，人们对无需坩埚、从而避免污染的材料加工，即“无容器加工”，产生了浓厚的兴趣。声辐射力最适合这一用途。利用这种力对材料进行无容器操控称为“声悬浮”。

== 6.2 辐射压

=== 6.2.1 一般理论

==== 6.2.1.1 状态方程

我们首先引入流体的绝热状态方程模型：

#eqn("6.1")[$ P - P_0 = Q_0 ((rho)/(rho_0))^gamma - 1 , $]

其中 $P_0$ 是环境压强，$P = P_0 + p$ 是总压强，$p$ 是声压，$rho_0$ 是环境密度，$rho = rho_0 + rho'$，其中 $rho'$ 是超额密度，$gamma$ 是一个常数，且 $Q_0 = rho_0 c_0^2 / gamma$，其中 $c_0$ 是小信号声速。对于理想气体，$gamma$ 就是比热比，此时 $c_0^2 = gamma P_0 / rho_0$，$Q_0 = P_0$，且式（6.1）化为 $P/P_0 = (rho/rho_0)^gamma$。对于液体，$gamma$ 是一个经验参数，式（6.1）称为 Tait 方程［见式（2.12）］。对于水，$gamma approx 7$，且 $Q_0 approx 3000$ bar（Beyer, 1974）。

==== 6.2.1.2 声辐射应力张量

理想流体的运动方程是动量方程

#eqn("6.2")[$ rho (partial u_i)/(partial t) + u_j (partial u_i)/(partial x_j) = -(partial P)/(partial x_i) , $]

和连续性方程

#eqn("6.3")[$ (partial rho)/(partial t) + (partial (rho u_j))/(partial x_j) = 0 , $]

其中 $u_i$ 是质点速度场矢量的第 $i$ 个分量，$x_i$ 是位置矢量的一个分量。式（6.2）和（6.3）合并给出

#eqn("6.4")[$ (partial (rho u_i))/(partial t) + (partial (rho u_i u_j))/(partial x_j) = -(partial P)/(partial x_i) . $]

对于声振荡，我们可以定义一个周期上的时间平均，记为 $a n g l e.l$。对式（6.4）取平均后，在稳态下左端第一项消失，于是有

#eqn("6.5")[$ (partial S_(i j))/(partial x_j) = 0 , $]

其中

#eqn("6.6")[$ S_(i j) = overline(P delta_(i j) - rho u_i u_j) $]

称为声辐射应力张量，它最早由 Brillouin（1938, 1964）导出，$delta_(i j)$ 是 Kronecker $delta$。在式（6.5）中，把式（6.6）中的 $P$ 换成 $P - P_0$ 并无任何影响。由于 $u_i$ 是一阶量，且 $rho = rho_0 + rho'$，式（6.6）在二阶上变为

#eqn("6.7")[$ S_(i j) = overline(P - P_0) delta_(i j) - overline(rho_0 u_i u_j) . $]

==== 6.2.1.3 平均欧拉超额压强

式（6.7）中的量 $P - P_0$ 是一种“平均超额压强”，在有限振幅下它一般不为零。它是欧拉型的，因为它是在空间中固定点处求值的，这与拉格朗日压强不同。由于无粘流体中的声场是无旋的，我们可以写出 $bold(u) = nabla phi$，其中 $phi$ 是速度势。于是式（6.2）变为

#eqn("6.8")[$ nabla (partial phi)/(partial t) + 1/2 |nabla phi|^2 = -(nabla P)/(rho) . $]

若 $T$ 是温度，$s$ 和 $w$ 分别是流体的单位质量熵和单位质量焓，则有 $dif w = T dif s + dif P/rho$。对于绝热过程，$nabla w = nabla P/rho$，式（6.8）在空间中积分后变为

#eqn("6.9")[$ w = -(partial phi)/(partial t) - 1/2 |nabla phi|^2 + C $]

其中 $C$ 在空间中为常数，但可以依赖于时间。压强 $P$ 可以按 $w$ 展开为泰勒级数如下：

#eqn("6.10")[$ P = P_0 + ((partial P)/(partial w))_(s,0) w + 1/2 ((partial^2 P)/(partial w^2))_(s,0) w^2 + dots , $]

其中下标 $s,0$ 表示“在等熵和平衡态下求值”。由于 $(partial w/partial P)_s = 1/rho$，我们有 $(partial P/partial w)_s = rho$，且 $(partial^2 P/partial w^2)_s = (partial rho/partial w)_s = (partial rho/partial P)_s (partial P/partial w)_s = rho/c^2$，其中用到了基本关系 $(partial P/partial rho)_s = c^2$。现在我们令这些量各取其平衡值，则式（6.10）

#eqn("6.11")[$ P = P_0 + rho_0 (-(partial phi)/(partial t) - 1/2 |nabla phi|^2 + C') + 1/2 rho_0/c_0^2 (-(partial phi)/(partial t) - 1/2 |nabla phi|^2 + C')^2 + dots.h $]

在线性声学中 $C' = 0$，式（6.9）化为 $w = p/rho_0 = -(partial phi)/(partial t)$。在二阶，为使解满足约束有时需要有限值的 $C'$，故取 $C'$ 为二阶量。对式（6.11）作时间平均，在二阶得

#eqn("6.12")[$ overline(P) - P_0 = 1/2 (rho_0/c_0^2) overline((partial phi)/(partial t))^2 - 1/2 rho_0 overline(|nabla phi|^2) + C $]

其中 $C = rho_0 C'$ 是空间与时间常数。在二阶，右端二次项中的 $phi$ 可代以线性关系。把 $bold(u) = nabla phi$ 与 $(partial phi)/(partial t) = -p/rho_0$ 代入式（6.12），得平均 Euler 超压

#eqn("6.13")[$ overline(P) - P_0 = overline(P)^E - P_0 = 1/(2 rho_0 c_0^2) overline(p^2) + 1/2 rho_0 overline(bold(u) dot bold(u)) + C = V + K + C $]

其中 $V = overline(p^2)/(2 rho_0 c_0^2)$ 与 $K = rho_0 overline(bold(u) dot bold(u))/2$ 分别为时间平均势能密度与动能密度，$overline(P)^E$ 强调这是 Euler 压强。

=== 6.2.1.4 平均 Lagrange 超压

与 Euler 对应量不同，平均 Lagrange 超压是流体质点在声振动过程中实际经历的压强。用上标 $L$ 表示 Lagrange 量。设 $bold(xi)$ 为流体质点偏离平衡位置 $bold(a)$ 的位移。只需 $bold(xi)$ 与流体质点速度之间的一阶关系，此时 Lagrange 速度与 Euler 速度无差别，故 $bold(u) = partial bold(xi) / partial t$。任意 Lagrange 量 $q^L (bold(a), t)$ 与相应 Euler 量 $q^E (bold(x), t)$ 在二阶满足 $q^L (bold(a), t) = [q^E (bold(x), t)]_(bold(x) = bold(a)) + bold(xi) dot [nabla q^E (bold(x), t)]_(bold(x) = bold(a))$。因此 $overline(P)^L = overline(P)^E + bold(xi) dot nabla overline(P)^E$，或

#eqn("6.14")[$ overline(P)^L - P_0 = overline(P)^E - P_0 + overline(bold(xi) dot nabla P^E) $]

右端最后一项可用一阶关系计算。式（6.2）的线性化形式为 $rho_0 (partial bold(u))/(partial t) = -nabla P^E$，即 $rho_0 (partial^2 bold(xi))/(partial t^2) = -nabla P^E$。分部积分给出 $overline(bold(xi) dot nabla P^E) = -rho_0 overline(bold(xi) dot (partial^2 bold(xi))/(partial t^2)) = rho_0 overline((partial bold(xi))/(partial t) dot (partial bold(xi))/(partial t)) = rho_0 overline(bold(u) dot bold(u))$，从而 $overline(bold(xi) dot nabla P^E) = 2 K$。把它与式（6.13）代入式（6.14），得平均 Lagrange 超压

#eqn("6.15")[$ overline(P)^L - P_0 = V + K + C + 2 K = E + C $]

其中 $E = V + K$ 是波的总平均能量密度。式（6.15）与（6.13）分别称为 Langevin 第一和第二关系（Beissner，1986）。

为理解 $overline(P)^L - P_0$ 的意义，考虑式（6.7）中应力张量的 $x$ 分量：$S_(x x) = -(overline(P)^E - P_0) - rho_0 overline(u^2)$，其中 $overline(P)^E - P_0$ 是平均 Euler 超压，$u$ 是 $x$ 方向声质点速度。记 $K_x = rho_0 overline(u^2)/2$、$K_y = rho_0 overline(v^2)/2$、$K_z = rho_0 overline(w^2)/2$，则 $-S_(x x) = V + K_y + K_z + K_x + C$。若运动仅沿 $x$ 方向，则 $K_y = K_z = 0$，且 $K_x = K$，与式（6.15）比较得 $-S_(x x) = overline(P)^L - P_0$。由式（6.5）的一维形式 $partial S_(x x) / partial x = 0$ 得 $partial(overline(P)^L - P_0) / partial x = 0$，故

#eqn("6.18")[$ overline(P)^L - P_0 = "constant" $]

式（6.18）在二维或三维情形一般不再成立。一维情形因简单而研究最多，具有历史意义；但实际中一维运动是严格限制，Beissner（1985, 1986）已指出其不足。例如平面波的斜反射乃至衍射声束的法向反射都无法用一维方程分析，因此式（6.18）的实用价值有限。

=== 6.2.1.5 Rayleigh 与 Langevin 辐射压

电磁学中辐射压是材料表面受光波照射时所经历的压强。声辐射压则是声场中材料表面所经历的平均超压。流体内处处可定义平均压强，而声辐射压仅在材料表面上定义。平均 Euler 与 Lagrange 超压是同一物理实体的不同表达；相反，Rayleigh 与 Langevin 辐射压则针对不同的物理情形定义。

Beyer（1950, 1974, 1978）把 Rayleigh 辐射压定义为：在存在声波时反射壁或吸收壁处的平均压强与假定流体静止于相同平均密度时会有的压强之差。他把 Langevin 辐射压定义为：反射壁或吸收壁处的平均压强与壁后未扰动流体压强之差，此时流体与壁两侧接触。前者把 Rayleigh 辐射压等同于固定平均体积流体中壁上的 $overline(P)^L - P_0$；后者把 Langevin 辐射压等同于与环境未扰动流体接触时壁上的 $overline(P)^L - P_0$。Gol'dberg（1971）把 Rayleigh 辐射压定义为依赖于流体弹性从而依赖于 $gamma$ 的壁上平均超压，而 Langevin 辐射压则无此依赖。对第一种定义，声场与未扰动介质不接触；对第二种定义，允许接触，从而令 $C = 0$ 以保证“无穷远处零扰动”。

多数情形下 Beyer 与 Gol'dberg 的定义等价。然而辐射压可能依赖 $gamma$，而受约束流体的平均体积未必固定（6.2.2.2 节）。因此 Gol'dberg 的定义更简单。但即使 $C = 0$，辐射压仍可能通过依赖 $c_0$ 而隐含依赖 $gamma$，此时 Gol'dberg 的定义略嫌模糊（6.2.2.3 节）。此外，只要存在约束，声波与未扰动介质的接触并不总导致 Gol'dberg 所预期的 $C = 0$（Lee 与 Wang，1993）。若约束与质量或体积守恒无关，则 $C$ 不必与 $gamma$ 相关。因此我们修正 Gol'dberg 的定义如下：若辐射压仅依赖于声波，则为 Langevin 型；若依赖于声波加上某种约束，则为 Rayleigh 型，此时需要有限 $C$ 以满足约束。等价地，$C != 0$ 时为 Rayleigh 型，$C = 0$ 时为 Langevin 型。一般三维情形应讨论声辐射应力张量；若表面刚性，仍可保留辐射压概念；若表面吸收，在质点速度近似垂直于表面的区域仍便于使用辐射压。

== 6.2.2 若干经典问题

=== 6.2.2.1 平面波垂直入射到全反射壁

这是 Rayleigh（1902, 1905）提出的原始问题。考虑沿 $x$ 方向传播的平面波在 $x = 0$ 的刚性平面壁处反射。入射波与反射波叠加形成驻波，其声压为

#eqn("6.19")[$ p = A cos k x sin omega t $]

质点速度为

#eqn("6.20")[$ u = -A/(rho_0 c_0) sin k x cos omega t $]

其中 $A$ 是声压幅值，$omega$ 是角频率，$k = omega/c_0$。代入式（6.13）得 $V = A^2 cos^2 k x/(4 rho_0 c_0^2)$、$K = A^2 sin^2 k x/(4 rho_0 c_0^2)$，从而

#eqn("6.21")[$ overline(P)^E - P_0 = (A^2)/(4 rho_0 c_0^2) cos 2 k x + C = E cos 2 k x + C = 2 E_i cos 2 k x + C $]

其中 $E = V + K = A^2/(4 rho_0 c_0^2)$ 是驻波能量密度，$E_i = E/2$ 是入射波或反射波的能量密度。质量守恒要求每个波长上的平均超额密度为零。Euler 超额密度为

#eqn("6.22")[$ rho^E - rho_0 = (partial rho)/(partial P)_(s,0) (overline(P)^E - P_0) + 1/2 ((partial^2 rho)/(partial P^2))_(s,0) (overline(P)^E - P_0)^2 $]

其中 $(partial rho)/(partial P)_(s,0) = 1/c_0^2$、$(partial^2 rho)/(partial P^2)_(s,0) = -(gamma - 1)/(rho_0 c_0^4)$（由式（6.1）），第一项中 $overline(P)^E - P_0$ 由式（6.21）给出，第二项中 $(overline(P)^E - P_0)^2 tilde.op overline(p^2) = (1/2) A^2 cos^2 k x$（由式（6.19））。把式（6.22）对 $x$ 在 $2 pi/k$ 上积分并令左端为零，得 $C = (gamma - 1) E/2$。式（6.21）成为

#eqn("6.23")[$ overline(P)^E - P_0 = ((gamma - 1)/2 + cos 2 k x) E = (gamma - 1 + 2 cos 2 k x) E_i $]

把 $C$ 代入式（6.15）得

#eqn("6.24")[$ overline(P)^L - P_0 = (gamma + 1)/2 E = (gamma + 1) E_i $]

注意式（6.23）的 $overline(P)^E - P_0$ 依赖于 $x$，而式（6.24）的 $overline(P)^L - P_0$ 为常数；但在 $x = 0$ 处二者相等，这是应当的，因为两种表示在无运动处必须一致。其共同值即壁所受到的辐射压 $P$，与 Rayleigh（1905）的结果一致：

#eqn("6.25")[$ P = (gamma + 1)/2 E = (gamma + 1) E_i $]

由于 $C != 0$，式（6.25）描述的是 Rayleigh 辐射压。由式（6.22）还可得

#eqn("6.26")[$ (rho^E - rho_0)/rho_0 = -((gamma - 3)/8) (A/(rho_0 c_0^2))^2 cos 2 k x $]

它在 $x$ 上为正弦且空间平均为零。Lagrange 对应量为 $rho^L = rho^E + bold(xi) dot partial rho^E / partial x$，其中 $bold(u) = partial bold(xi)/partial t$［见式（6.14）］。代入得

#eqn("6.27")[$ (rho^L - rho_0)/rho_0 = 1/4 (A/(rho_0 c_0^2))^2 - ((gamma - 1)/8) (A/(rho_0 c_0^2))^2 cos 2 k x $]

与 $(rho^E - rho_0)/rho_0$ 不同，$(rho^L - rho_0)/rho_0$ 具有非零空间平均 $(A/(2 rho_0 c_0^2))^2$。空间平均可非零，因为时间平均是跟随振荡质点进行的，因而受到振荡速度的偏置。同样，式（6.26）与（6.27）在无质点运动的 $x = 0$ 处一致。

=== 6.2.2.2 平面波入射到全吸收壁

该问题颇具争议，与 Rayleigh 原问题不同之处在于壁是全吸收的。系统为一端带换能器的闭管，换能器产生沿管传播到另一端吸收壁的平面波。设声压与质点速度为

#eqn("6.28")[$ p = A sin(k x - omega t) $]

#eqn("6.29")[$ u = A/(rho_0 c_0) sin(k x - omega t) $]

代入式（6.13）与（6.15）得

#eqn("6.30")[$ overline(P)^E - P_0 = C $]

#eqn("6.31")[$ overline(P)^L - P_0 = E_i + C $]

其中 $V = K = A^2/(4 rho_0 c_0^2) = E_i/2$。全吸收壁对其表面上的声质点速度不产生反作用。可进一步设壁被辐射压向后推了一点，并由反向弹簧力维持在平衡位置，这正是 Chu 与 Apfel（1984）对“全吸收”壁的定义。质量守恒仍适用，但必须允许流体体积变化。设无声波时管长为 $L$，有声波时壁位移为 $Delta L$。对纯行波无优先空间参考点，Euler 密度 $rho^E$ 应与 $x$ 无关。质量守恒要求 $rho_0 L = rho^E (L + Delta L)$，即

#eqn("6.32")[$ (rho^E - rho_0)/rho_0 = -Delta L/(L + Delta L) $]

代入式（6.22）整理得 $C$ 的表达式

#eqn("6.33")[$ C = (gamma - 1)/2 E_i + rho_0 c_0^2 Delta L/(L + Delta L) $]

设吸收壁背后由劲度系数 $kappa$ 的弹簧支撑，则 $Delta L$ 由式（6.31）的 $overline(P)^L - P_0$ 与弹簧力平衡决定：

#eqn("6.34")[$ (overline(P)^L - P_0) S = (C + E_i) S = kappa Delta L $]

其中 $S$ 为管截面积。联立式（6.33）与（6.34）消去 $Delta L$，保留至二阶，得

#eqn("6.35")[$ C = [(gamma + 1)/(2(1 + kappa_0/kappa)) - 1] E_i $]

其中 $kappa_0 = rho_0 c_0^2 S/L$ 是管内流体绝热压缩对应的有效弹簧常数。代入式（6.30）与（6.31）得

#eqn("6.36")[$ overline(P)^E - P_0 = [(gamma + 1)/(2(1 + kappa_0/kappa)) - 1] E_i $]

#eqn("6.37")[$ overline(P)^L - P_0 = ((gamma + 1)/(2(1 + kappa_0/kappa))) E_i $]

由于式（6.37）与 $x$ 无关且 $C != 0$，它就是吸收表面所受到的 Rayleigh 辐射压：

#eqn("6.38")[$ P = ((gamma + 1)/(2(1 + kappa_0/kappa))) E_i $]

再由式（6.34）及 $kappa_0$ 定义得

#eqn("6.39")[$ Delta L/L = (gamma + 1)/2 (kappa_0/kappa)/(1 + kappa_0/kappa) E_i/(rho_0 c_0^2) $]

式（6.38）与（6.39）由 Chu 与 Apfel（1984）得到。即使流体平均密度发生变化，辐射压仍可为 Rayleigh 型。

现考虑两种极限。$kappa_0/kappa >> 1$（不可动吸收壁）时，

#eqn("6.40")[$ overline(P)^E - P_0 = 1/2 (gamma - 1) E_i, quad overline(P)^L - P_0 = 1/2 (gamma + 1) E_i $]

（Rooney 与 Nyborg，1972）。$kappa_0/kappa = 1$（真正全吸收壁，两侧弹簧常数相等）时，

#eqn("6.42")[$ overline(P)^E - P_0 = 1/4 (gamma - 3) E_i, quad overline(P)^L - P_0 = 1/4 (gamma + 1) E_i $]

（Westervelt，1950）。两组结果之差异说明辐射压对边界条件的微小变化很敏感；只要解释得当，两组结果都正确。

再考虑一种变化：若波存在于管中，上述结果不变；但若在侧壁开孔，则孔附近 $overline(P)^E - P_0 = 0$。由式（6.30）得 $C = 0$，从而对所有 $x$

#eqn("6.44")[$ overline(P)^E - P_0 = 0, quad overline(P)^L - P_0 = E_i $]

这是 Langevin 辐射压。也可用可自由移动的侧活塞代替孔，使内外压强平衡，得到相同结果（Beyer，1950, 1974, 1978）。

=== 6.2.2.3 声束入射到部分反射界面

考虑 $z = 0$ 处流体 1（$z < 0$）与流体 2（$z > 0$）之间的平面界面，密度分别为 $rho_1, rho_2$，声速为 $c_1, c_2$。设声束在介质 1 中垂直入射到界面，为简单起见用 Fourier–Bessel 级数表示中的单项描述：

#eqn("6.46")[$ p_i = A J_0(k_r r) exp[i(K_1 z - omega t)] $]

其中 $k_1 = omega/c_1$，$k_r$ 是声束特征宽度的倒数，$K_1 = (k_1^2 - k_r^2)^(1/2)$ 是 $z$ 方向有效波数，且 $K_1 >> k_r$。一般地，声束部分反射、部分透射。设反射声束为

#eqn("6.47")[$ p_r = B J_0(k_r r) exp[-i(K_1 z + omega t)] $]

透射声束为

#eqn("6.48")[$ p_t = D J_0(k_r r) exp[i(K_2 z - omega t)] $]

其中 $k_2 = omega/c_2$，$K_2 = (k_2^2 - k_r^2)^(1/2)$。相应的 $z$ 向质点速度为式（6.49）—（6.51），$r$ 向为式（6.52）—（6.54）。由界面两侧声压连续 $p_i + p_r = p_t$ 得 $A + B = D$；由 $z$ 向速度连续 $w_i + w_r = w_t$ 得 $A - B = Z D$，其中 $Z = rho_1 c_1/(rho_2 c_2)$，略去 $(k_r/k_1)^2$ 与 $(k_r/k_2)^2$ 量级项。于是

#eqn("6.55")[$ B = (1 - Z)/(1 + Z) A, quad D = 2/(1 + Z) A $]

介质 1 中总声压 $p_1 = p_i + p_r$，总速度 $bold(u)_1 = bold(u)_i + bold(u)_r$；介质 2 中 $p_2 = p_t$ 等。由于未扰动界面远处必满足 $C = 0$，取 $C = 0$ 后代入式（6.13）、（6.15），可得介质 1 中的式（6.57）、（6.58）与介质 2 中的式（6.59）、（6.60）。（这些式子当 $k_r r$ 很大时趋于零，符合声束特征。）

再考虑 $(k_r/k_1)^2 << 1$、$(k_r/k_2)^2 << 1$ 的极限：在 $k_r r < 1$ 区域扰动为平面波，在 $k_r r > 1$ 区域声场消失，近似于准直平面波束。利用式（6.55）、（6.56）得简化结果：介质 1 中

#eqn("6.61")[$ overline(P)_1^E - P_0 = 2 E_i (1 - Z)/(1 + Z) cos 2 K_1 z $]

#eqn("6.62")[$ overline(P)_1^L - P_0 = 2 E_i (1 + Z^2)/(1 + Z)^2 $]

介质 2 中

#eqn("6.63")[$ overline(P)_2^E - P_0 = 0 $]

#eqn("6.64")[$ overline(P)_2^L - P_0 = (4 Z n)/(1 + Z)^2 E_i $]

其中 $E_i = A^2/(2 rho_1 c_1^2)$ 是入射波能量密度，$n = c_1/c_2$。于是界面两侧平均 Lagrange 超压之差为

#eqn("6.65")[$ Delta P^L = P_1^L - P_2^L = (2 E_i)/(1 + Z)^2 (1 + Z^2 - 2 n Z) $]

Beyer（1974）与 Landau、Lifshitz（1987，第 66 节）得到相同结果。式（6.65）解释了“声喷泉”现象：声束从一种流体传入另一种流体时的辐射压使界面位移，从而形成射流（Hertz 与 Mende，1939；另见 Beyer，1974）。界面位移方向（进入介质 1 还是介质 2）取决于 $Z$ 与 $n$ 的组合。

== 6.3 声悬浮

=== 6.3.1 小球上的声辐射力

声场中作用在球面上的辐射应力产生声辐射力。考虑长波极限 $k R << 1$，其中 $R$ 为球半径。实际中通常 $R >> delta' = (nu/omega)^(1/2)$，$delta'$ 是声场黏性边界层厚度，$nu$ 是主体流体的运动黏度，故可忽略黏性。计算力时通常需指定球是刚性还是可压缩的。我们考虑三种实际情形：（1）气体介质中的固体或液体球；（2）液体介质中的液滴；（3）液体介质中的气泡。

==== 6.3.1.1 气体介质中的刚性球

液体或固体密度约为气体的 1000 倍，故可把球视为不可动质量；且球材料与气体的声阻抗严重失配，在 $k R << 1$ 极限下球内不可能发生声共振，故可视为刚性。King（1934）考虑了球与主体介质的任意密度，但未考虑球的可压缩性，故其理论仅适用于气体介质中的重刚性球。

设入射波为 $p_i = p_(i 0) exp(-i omega t)$，其中 $p_(i 0) = A sin k z$，故 $z = 0$ 为声压波节位置。设球位于 $z$ 轴上的 $z = Z$。引入以球心为原点、$theta = 0$ 沿 $+z$ 方向的球坐标 $(r, theta)$。对点 $(r, theta)$，$z = Z + r cos theta$。利用恒等式

#eqn("6.67")[$ exp(i k r cos theta) = sum_(n = 0)^infinity (2 n + 1) i^n j_n(k r) P_n(cos theta) $]

得

#eqn("6.68")[$ p_(i 0) = sum_(n = 0)^infinity (2 n + 1) A_n j_n(k r) P_n(cos theta), quad A_n = A/2 i^n [e^(i k Z) - (-1)^n e^(-i k Z)] $]

其中 $j_n$ 为球 Bessel 函数，$P_n$ 为 Legendre 多项式。设球面 $S$ 的散射波为 $p_r = p_(r 0) exp(-i omega t)$，展开为

#eqn("6.70")[$ p_(r 0) = sum_(n = 0)^infinity B_n h_n^((1))(k r) P_n(cos theta) $]

其中 $h_n^((1))$ 为第一类球 Hankel 函数。总声压 $p_0 = p_(i 0) + p_(r 0)$ 在 $S$ 上的法向导数为零，故

#eqn("6.71")[$ ((partial p_(i 0))/(partial r))_(r = R) = -((partial p_(r 0))/(partial r))_(r = R) $]

代入式（6.68）、（6.70）并令同阶 $n$ 项相等，得

#eqn("6.72")[$ B_n = -(2 n + 1) (j_n'(k R))/(h_n^((1)p r i m e)(k R)) A_n $]

由此得 $r = R$ 处总声压，在 $k R << 1$ 极限下保留至 $(k R)^2$ 阶为

#eqn("6.74")[$ p_0 = [1 - (k R)^2/2] A sin k Z + 3/2 (k R) A cos k Z P_1(cos theta) - 5/9 (k R)^2 A sin k Z P_2(cos theta) $]

$r = R$ 处切向速度为式（6.75）。代入式（6.13）并取 $C = 0$（系统开放），得 $r = R$ 处的 $overline(P)^E - P_0$ 为式（6.76）。对式（6.7）法向应力在 $S$ 上积分得声辐射力。由轴对称性，力只有 $z$ 分量，由式（6.77）积分得

#eqn("6.78")[$ F_z = -(5 pi)/6 (A^2 k R^3)/(rho_0 c_0^2) sin 2 k Z $]

（King，1934）。该力把球推向 $Z = 0$ 的声压波节。对小 $k Z$，$sin 2 k Z tilde.op 2 k Z$，力如同把球维持在波节的弹簧。由 $F_z = -(dif U)/(dif Z)$ 定义的势阱为

#eqn("6.79")[$ U = -(5 pi)/12 (A^2 R^3)/(rho_0 c_0^2) cos 2 k Z $]

对于行波 $p_i = A exp(i(k z - omega t))$，力为

#eqn("6.80")[$ F_z = (11 pi)/18 (A^2 k^4 R^6)/(rho_0 c_0^2) $]

（King，1934），其量级为式（6.78）驻波力的 $(k R)^3$ 倍。行波中力来自入射波动量的偏折。Rudnick（1977）与 Leung 等（1981）对球上声辐射力的测量与 King 的驻波理论式（6.78）一致（图 6.1）。

用于悬浮时有时需要两列驻波。若频率不同，总力为两波独立作用力的矢量和，因为时间平均消除了它们之间的耦合；若频率相同，耦合有限，力会受影响。考虑两列声压波 $p_(i x) = p_(i x 0) e^(-i omega t)$ 与 $p_(i y) = p_(i y 0) e^(-i omega t)$，在 $x$ 与 $y$ 方向产生振动，其中 $p_(i x 0) = A_x sin k x$，$p_(i y 0) = A_y e^(i psi) sin k y$，$psi$ 为相位差。原点位于声压波节。令 $alpha = A_y/A_x$（$0 < alpha <= 1$），球心位于 $(X, Y)$。球预期维持在 $X = Y = 0$ 附近，则与力 $bold(F) = -nabla U$ 相关的势阱近似为（Lee 与 Wang，1988a）

#eqn("6.81")[$ U = (5 pi)/6 (A_x^2 k^2 R^3)/(rho_0 c_0^2) (X^2 + alpha^2 Y^2 + 4/5 alpha X Y cos psi) $]

若 $psi = pi/2$，势阱就是两波贡献之和；否则两波耦合。势阱等值线一般为椭圆，取向取决于 $alpha$ 与 $psi$。若球为液滴，会沿其长轴变扁；仅当 $psi = pi/2$ 且 $alpha = 1$ 时等值线为圆。

#fig("6.1")[平面驻波中球所受声辐射力与重量之比随球位置的变化（三种声压级），与 King 理论比较。声压级用固定在端壁（声压波腹处）的传声器测量（据 Leung 等，1981）。]

==== 6.3.1.2 不混溶液体介质中的液滴

Yosioka 与 Kawasima（1955）考虑了可压缩流体球在可压缩流体介质中的一般情形。对液体中的液滴，液滴的可压缩性与密度与介质相当，必须计入液滴的振动，故表面 $S$ 上的法向速度不必为零。力由式（6.7）的辐射应力张量法向分量在 $S$ 上积分得到；也可用积分动量方程推导（Westervelt，1957）。对 $S$ 与同心大球面 $S_0$ 之间的空间积分式（6.5），利用 Gauss 定理得 $S_i j n_j$ 在 $S + S_0$ 上的面积分为零。因 $-S_i j n_j$ 在 $S$ 上的积分为作用于球的力 $F_i$，利用式（6.7）有

#eqn("6.82")[$ F_i = integral_S [(overline(P)^E - P_0) delta_(i j) + rho_0 overline(u_i u_j)] n_j dif S = -integral_(S_0) [(overline(P)^E - P_0) delta_(i j) + rho_0 overline(u_i u_j)] n_j dif S $]

其中在 $S$ 上 $bold(n) = -bold(e)_r$，在 $S_0$ 上 $bold(n) = bold(e)_r$。现用远场关系计算力。设入射波速度势为 $phi_i = phi_(i 0) e^(-i omega t)$，总波速度势为 $phi = phi_0 e^(-i omega t)$。大 $k r$ 时 $phi_0 -> phi_(i 0) + (f(theta)/r) e^(i k r)$，其中 $f(theta)$ 由 $S$ 上边界条件确定。取 $C = 0$，可算得 $F_z$ 的表达式（6.84）。入射波由式（6.66）给出并按式（6.68）、（6.69）展开；散射波由式（6.70）给出；球内声波为 $p_t = p_(t 0) e^(-i omega t)$，

#eqn("6.85")[$ p_(t 0) = sum_(n = 0)^infinity D_n j_n(k_1 r) P_n(cos theta) $]

其中 $k_1 = omega/c_1$。$r = R$ 处声压连续的边界条件给出式（6.86）；速度连续条件给出式（6.87），其中 $lambda = rho_1/rho_0$、$sigma = c_1/c_0$。当球与介质均为液体时，预期 $lambda tilde.op 1$、$sigma tilde.op 1$，于是 $k R tilde.op k_1 R << 1$。解得 $B_n$ 为式（6.88），$D_n$ 为式（6.89）（利用 Wronskian 关系）。在 $k R << 1$ 下展开 $B_n$，得 $f(theta)$ 的式（6.91），代入式（6.84）得

#eqn("6.92")[$ F_z = -pi (A^2 k R^3)/(rho_0 c_0^2) [(lambda + 2)/(3(lambda - 1)) - 1/(3 lambda sigma^2)] sin 2 k Z $]

其花括号中第一项来自入射波与偶极散射场的相互作用，第二项来自与单极散射场的相互作用，后者依赖于球的压缩性。$lambda -> infinity$ 时式（6.92）化为 King 公式（6.78）。在 $sigma$–$lambda$ 平面中，曲线 $sigma(lambda)$ 从 $lambda = 0$ 处的无穷大单调降至 $lambda -> infinity$ 处的零，中间经过点 $(1, 1)$。与 King 公式不同，式（6.92）预言的力可指向声压波节或波腹，取决于点 $(lambda, sigma)$ 位于该曲线上方还是下方（Yosioka 与 Kawasima，1955）。Crum（1971）测量了将不同小液滴维持在不混溶液体介质中不同位置所需的声压，与式（6.92）吻合（图 6.2）。对行波，力为

#eqn("6.93")[$ F_z = (2 pi A^2 k^4 R^6)/(rho_0 c_0^2 (1 + 2 lambda)^2) [(lambda - 1 + (2 lambda)/(3 lambda sigma^2))^2 + 2/9 (1 - lambda)^2] $]

它化为 $lambda -> infinity$ 时的 King 结果式（6.80）。式（6.93）的量级为驻波对应式（6.92）的 $(k R)^3$ 倍，方向总沿波传播方向。

Gor'kov（1962）用局部入射波计算力，其公式对除行平面波外的任意波成立；对行平面波的单独结果与式（6.93）一致。对其他波，令

#eqn("6.94")[$ f_1 = 1 - 1/(lambda sigma^2), quad f_2 = 2(lambda - 1)/(2 lambda + 1) $]

则力为 $bold(F) = -nabla U$，其中

#eqn("6.96")[$ U = 2 pi R^3 [f_1/(3 rho_0 c_0^2) overline(p_i^2) - (f_2 rho_0)/2 overline(bold(u)_i dot bold(u)_i)] $]

$p_i$ 与 $bold(u)_i$ 是球心处入射声压与质点速度。对平面驻波，式（6.96）与式（6.92）一致。Marston（1980）表明，可用调幅波在不混溶液体主体中使液滴悬浮、变形并激发振荡。

#fig("6.2")[水中三聚乙醛液滴位置与声压幅值的关系。实线为 $lambda = 0.994$、$sigma = 0.776$、$k = 0.81 thin "cm"^(-1)$ 时的理论预言，液滴位置为距左侧声压波腹的位移；MTP 表示最小俘获声压（据 Crum，1971）。]

==== 6.3.1.3 液体介质中的气泡

气泡单极振荡与声波之间可能发生的共振，比气泡压缩性更为重要（Yosioka 与 Kawasima，1955；Eller，1968）。气体密度远小于液体，但气体中的声速只比液体小几倍，故 $lambda << 1$ 而 $sigma tilde.op 1$。入射波由式（6.66）给出，分析从式（6.82）—（6.90）开始。把式（6.88）中的 $B_n$ 按 $k R$ 最低阶展开。$B_0$ 分母中的条件 $(k R)^2 = 3 lambda sigma^2$ 对应单极振荡共振。于是 $B_0$ 为 $O(A)$ 量级，而 $n > 1$ 时 $B_n tilde.op (k R)^(2 n + 1) A$ 可忽略。由此得 $f(theta)$ 的式（6.97），代入式（6.84）得

#eqn("6.98")[$ F_z = pi (A^2 k R^3)/(rho_0 c_0^2) [1/sigma^2 (3 lambda - (k R/sigma)^2) / (sigma^2 (k R/sigma)^6 + (3 lambda - (k R/sigma)^2)^2)] sin 2 k Z $]

（Wu 与 Du，1990；Löfstedt 与 Putterman，1991）。Yosioka 与 Kawasima（1955）的相应结果因代数错误差因子 $sigma^2/(k R)^2$。式（6.98）与 Eller（1968）更简单的理论一致，只是后者在单极共振处奇异。利用 $rho_1 c_1^2 = 3 alpha' P_0$（绝热气泡 $alpha' = gamma$，等温气泡 $alpha' = 1$），条件 $(k R)^2 = 3 lambda sigma^2$ 给出单极频率 $omega_0 = (3 alpha' P_0/(rho_0 R^2))^(1/2)$［见式（5.47）］。对给定气泡，$omega < omega_0$ 时力指向声压波腹，$omega > omega_0$ 时指向波节；等价地，对给定频率 $omega$，$R < R_0$ 时气泡移向波腹，$R > R_0$ 时移向波节，$R_0 = (3 alpha' P_0/(rho_0 omega^2))^(1/2)$。低于共振激发时气泡与声同相振荡：压强升高时气泡被压缩并被推向波节，压强降低时反之；由于相同单位体积力下气泡体积更大，后半周期更重要，故平均而言气泡被推向波腹。高于共振激发时气泡与声相差 $180 d e g r e e$，情况相反。对行平面波，

#eqn("6.99")[$ F_z = (2 pi A^2 k^4 R^6)/(rho_0 c_0^2 sigma^4) [(sigma^2 (k R/sigma)^6 + (3 lambda - (k R/sigma)^2)^2)]^(-1) $]

它恒为正，且在单极共振处不为零。

=== 6.3.1.4 气体介质中具有温度分布球的受力

非均匀温度研究源于无容器加工中加热与冷却样品的需要。可用非均匀温度腔体（Trinh 等，1986；Robey 等，1987；Collas 与 Barmatz，1987），也可用强聚焦光束在室温腔体中加热样品；后一方案中，力受球周围温度分布扰动（Lee 与 Wang，1984, 1988b）。无温度分布时，球阻止其体积内的空气振荡，同时球受到力，这种阻碍与力相关。若球周围空气被加热，较轻的热空气比环境空气振动更剧烈，减小阻碍从而减小力；加热甚至可使力反向，把球推向壁。极区（$theta = 0, pi$）附近的热空气处于振动驻点而无法运动，只有赤道（$theta = pi/2$）附近的空气能影响力。但声流（Nyborg，1965；Lee 与 Wang，1990；另见第 7 章）倾向于把热空气从赤道驱向两极（Oran 等，1979；Leung 与 Wang，1985）。若声流足够强，把热空气从赤道清走，则热效应对力的影响可忽略（Lee 与 Wang，1988b）。强声流的另一效应是增强样品传热（Lee 与 Wang，1988b；Gopinath 与 Mills，1993）。Leung 与 Wang（1985）观察到，对这样的球，高声压级下力的百分比变化可忽略；由图 6.3 的观测剖面，大部分热空气已被声流从赤道推向两极。若球周围突然出现热空气（例如样品冷却至凝固点时释放潜热），声流不能立即将热空气从赤道清走，力可被削弱甚至反向。

#fig("6.3")[水平声振动中处于声压波节平衡态的热球在不同声压级下的全息图（据 Leung 与 Wang，1985）。]

=== 6.3.2 声黏性力矩

Rayleigh 力矩是辐射应力对非对称物体的力矩（Rayleigh，1882）。两列同频率、沿互相垂直方向振动的声波可在轴对称物体上产生另一种力矩。流体质点在合成波场中沿圆轨道运动。简化的齿轮模型假定：若流体质点逆时针运动，则物体被诱导顺时针旋转，像齿轮一样（Wang 等，1977；Wang 与 Kanber，1978）。考虑两列声压幅值均为 $A$ 的波，产生圆形但无旋的质点速度，幅值 $u_a tilde.op A/(rho_0 c_0)$。在球面黏性边界层（厚度 $delta' = (nu/omega)^(1/2)$）内，速度场受无滑移边界条件作用而变为有旋。边界层内流体质点沿近似闭合回路旋转，在靠近表面的回路一侧产生量级为 $rho nu u_a/delta'$ 的切向应力，在远离表面的另一侧产生乘以 $R/(R + a)$（$a tilde.op u_a/omega$ 为旋转半径）的反向应力。两者相加产生量级为 $mu u_a^2/(delta' omega R)$ 的净应力，从而物体上力矩量级为 $pi R^2 delta' A^2/(rho_0 c_0^2)$，与 Busse 与 Wang（1981）更严格分析的预言一致：

#eqn("6.100")[$ T = 3 sqrt(2) pi R^2 delta' (A_x A_y)/(rho_0 c_0^2) sin psi $]

$psi = 0$ 时力矩为零，$psi = pi/2$ 时最大。这一简化模型提供了捷径；但更严格的理论与实验观测均表明，球实际上与流体质点同向旋转，与齿轮模型相反，因为边界层内的声流与外部相反（Lee 与 Wang，1989）。更一般的理论在圆盘情形得到检验，与实验吻合良好（图 6.4、6.5）。

#fig("6.4")[圆盘上的声力矩与声能的关系。点为实验数据，实线为归一化模型 $T = 2^(1/2) delta' S (A_x A_y/(2 rho_0 c_0^2)) sin omega t$（$S$ 为圆盘面积），虚线为严格理论（据 Busse 与 Wang，1981）。]

#fig("6.5")[圆盘上的声力矩与声场 $x$、$y$ 分量相位差的关系。点为实验数据，曲线为归一化模型值（据 Busse 与 Wang，1981）。]

=== 6.3.3 共振频率偏移

即使把很小的样品放入共振腔，也会使共振频率发生偏移（Leung 等，1982；Barmatz 等，1983）。声功率下降及相应的力减小，再加上声场有限的响应时间，可导致位置不稳定，使样品从势阱中丢失（Rudnick 与 Barmatz，1990）。该偏移是线性效应：样品减小腔体体积，对应共振频率升高；同时迫使声传播更远距离，对应共振频率降低。对体积 $V$、$z$ 方向长度 $L$ 的腔体，设入射声波为 $p_i = A sin(n pi z/L) e^(-i omega t)$。球位于 $z = Z$ 时，共振频率偏移为（Leung 等，1982）

#eqn("6.101")[$ (delta omega)/omega_n = (4 pi R^3/3)/V {[5/4 - 229/360 (k_n R)^2] cos 2 k_n Z - [1/4 + 67/360 (k_n R)^2]} $]

其中 $k_n = n pi/L$，$omega_n = k_n c_0$ 是空腔的共振频率。共振频率偏移的测量与式（6.101）的比较见图 6.6。

#fig("6.6")[半径 0.5 英寸球的共振频率偏移随位置的变化。圆点为测量值，曲线为理论值（据 Leung 等，1982）。]

== 参考文献

- Abramowitz, M., and Stegun, I. A., eds. (1965). Handbook of Mathematical Functions (Dover, New York).
- Barmatz, M., Allen, J. L., and Gasper, M. (1983). Experimental investigation of the scattering effects of a sphere in a cylindrical resonant chamber. J. Acoust. Soc. Am. 73, 725–732.
- Beissner, K. (1985). On the time-average acoustic pressure. Acustica 51, 1–4.
- Beissner, K. (1986). Two concepts of acoustic radiation pressure. J. Acoust. Soc. Am. 79, 1610–1612.
- Beyer, R. T. (1950). Radiation pressure in a sound wave. Am. J. Phys. 18, 25–29.
- Beyer, R. T. (1974). Nonlinear Acoustics. Naval Ship Systems Command, Department of the Navy.
- Beyer, R. T. (1978). Radiation pressure—the history of a mislabeled tensor. J. Acoust. Soc. Am. 63, 1025–1030.
- Brillouin, L. (1938). Les Tenseurs en Mécanique et en Elasticité (Masson et Cie, Paris).
- Busse, F. H., and Wang, T. G. (1981). Torque generated by orthogonal acoustic waves—theory. J. Acoust. Soc. Am. 69, 1634–1638.
- Chu, B. T., and Apfel, R. E. (1982). Acoustic radiation pressure produced by a beam of sound. J. Acoust. Soc. Am. 72, 1673–1687.
- Chu, B. T., and Apfel, R. E. (1984). Response to the comments of Nyborg and Rooney. J. Acoust. Soc. Am. 75, 1003–1004.
- Collas, P., and Barmatz, M. (1987). Acoustic radiation force on a particle in a temperature gradient. J. Acoust. Soc. Am. 81, 1327–1330.
- Crum, L. A. (1971). Acoustic force on a liquid droplet in an acoustic stationary wave. J. Acoust. Soc. Am. 50, 157–163.
- Eller, A. (1968). Force on a bubble in a standing acoustic wave. J. Acoust. Soc. Am. 43, 170–171.
- Gol’dberg, Z. A. (1971). Acoustic radiation pressure. In High-Intensity Ultrasonic Fields (L. D. Rozenberg, ed.) (Plenum Press, New York), pp. 75–133.
- Gopinath, A., and Mills, A. F. (1993). Convective heat transfer from a sphere due to acoustic streaming. J. Heat Transfer 115, 332–341.
- Gor’kov, L. P. (1962). On the forces acting on a small particle in an acoustical field in an ideal fluid. Sov. Phys.–Dokl. 6, 773–775.
- Hertz, G., and Mende, H. (1939). Der Schallstrahlungsdruck in Flüssigkeiten. Z. Physik 114, 354–367.
- King, L. V. (1934). On the acoustic radiation pressure on spheres. Proc. Roy. Soc. (London) A147, 212–240.
- Landau, L. D., and Lifshitz, E. M. (1987). Fluid Mechanics, 2nd ed. (Pergamon Press, New York).
- Lee, C. P., and Wang, T. G. (1984). The acoustic radiation force on a heated (or cooled) rigid sphere—theory. J. Acoust. Soc. Am. 75, 88–96.
- Lee, C. P., and Wang, T. G. (1988a). Acoustic radiation potential on a small sphere due to two orthogonal standing waves. J. Acoust. Soc. Am. 83, 2459–2461.
- Lee, C. P., and Wang, T. G. (1988b). Acoustic radiation force on a heated sphere including effects of heat transfer and acoustic streaming. J. Acoust. Soc. Am. 83, 1324–1331.
- Lee, C. P., and Wang, T. G. (1989). Near-boundary streaming around a small sphere due to two orthogonal standing waves. J. Acoust. Soc. Am. 85, 1081–1088.
- Lee, C. P., and Wang, T. G. (1990). Outer acoustic streaming. J. Acoust. Soc. Am. 88, 2367–2375.
- Lee, C. P., and Wang, T. G. (1993). Acoustic radiation pressure. J. Acoust. Soc. Am. 94, 1099–1109.
- Leung, E., Jacobi, N., and Wang, T. (1981). Acoustic radiation force on a rigid sphere in a resonance chamber. J. Acoust. Soc. Am. 70, 1762–1767.
- Leung, E., Lee, C. P., Jacobi, N., and Wang, T. G. (1982). Resonance frequency shift of an acoustic chamber containing a rigid sphere. J. Acoust. Soc. Am. 72, 615–620.
- Leung, E., and Wang, T. (1985). Force on a heated sphere in a horizontal plane acoustic standing wave field. J. Acoust. Soc. Am. 77, 1686–1691.
- Löfstedt, R., and Putterman, S. (1991). Theory of long wavelength acoustic radiation pressure. J. Acoust. Soc. Am. 90, 2027–2033.
- Marston, P. L. (1980). Shape oscillation and static deformation of drops and bubbles driven by modulated radiation stresses—theory. J. Acoust. Soc. Am. 67, 15–26.
- Nyborg, W. L. (1965). Acoustic streaming. In Physical Acoustics, Vol. IIB (Academic Press, New York), pp. 266–331.
- Nyborg, W. L., and Rooney, J. A. (1984). Comments on “Acoustic radiation pressure produced by a beam of sound”. J. Acoust. Soc. Am. 75, 263–264.
- Oran, W. A., Witherow, W. K., Ross, B. B., and Rush, J. E. (1979). Some limitations on processing materials in acoustic levitation devices. In Ultrasonics Symposium Proceedings (IEEE, New York), pp. 482–486.
- Prosperetti, A. (1986). Physics of acoustic cavitation. In Frontiers in Physical Acoustics (North-Holland, New York), pp. 145–188.
- Rayleigh, Lord (1882). On an instrument capable of measuring the intensity of aerial vibrations. Phil. Mag. 14, 186.
- Rayleigh, Lord (1902). On the pressure of vibrations. Phil. Mag. 3, 338–346.
- Rayleigh, Lord (1905). On the momentum and pressure of gaseous vibrations, and on the connexion with the virial theorem. Phil. Mag. 10, 364–374.
- Robey, J. L., Trinh, E. H., and Wang, T. G. (1987). Acoustic force measurement in a dual-temperature resonant chamber. J. Acoust. Soc. Am. 82, 1039–1044.
- Rooney, J. A., and Nyborg, W. L. (1972). Acoustic radiation pressure in a traveling plane wave. Am. J. Phys. 40, 1825–1830.
- Rudnick, I. (1977). Measurements of the acoustic radiation pressure on a sphere in a standing wave field. J. Acoust. Soc. Am. 62, 20–22.
- Rudnick, J., and Barmatz, M. (1990). Oscillational instabilities in single-mode acoustic levitators. J. Acoust. Soc. Am. 87, 81–92.
- Trinh, E., Robey, J., Jacobi, N., and Wang, T. G. (1986). Dual-temperature acoustic levitation and sample transport apparatus. J. Acoust. Soc. Am. 79, 604–612.
- Wang, T. G., and Kanber, H. (1978). Nonlinear acoustic torque in intense sound field. J. Acoust. Soc. Am. 64, Suppl. 1, S14–S15.
- Wang, T. G., Kanber, H., and Rudnick, I. (1977). First order torques and solid body spinning velocities in intense sound fields. Phys. Rev. Lett. 38, 128–130.
- Westervelt, P. J. (1950). The mean pressure and velocity in a plane acoustic wave in a gas. J. Acoust. Soc. Am. 22, 319–327.
- Westervelt, P. J. (1957). Acoustic radiation pressure. J. Acoust. Soc. Am. 29, 26–29.
- Wu, J., and Du, G. (1990). Acoustic radiation force on a small compressible sphere in a focused beam. J. Acoust. Soc. Am. 87, 997–1003.
- Yosioka, K., and Kawasima, Y. (1955). Acoustic radiation pressure on a compressible sphere. Acustica 5, 167–173.

#openaccess[本章根据知识共享署名 4.0 国际许可协议（http://creativecommons.org/licenses/by/4.0/）的条款开放获取。]
