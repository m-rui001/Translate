#import "../template.typ": *

= 第 7 章　声流

#align(center)[#text(size: 9.5pt, fill: luma(90))[Wesley L. Nyborg] ]

== 7.1 引言

在存在声场的流体区域中，压强与速度随时间变化，但一般而言这些量的时间平均并不为零。速度的时间平均称为声流，正是本章的主题。这一声学现象的最早观察很可能来自对空气中振动平板的实验：Faraday（1831）发现空气流在平板上振动幅值最大处上升、在位移波节处下降。此后，人们在许多情形中观察并研究了声流特有的环流运动：有些涉及振动物体或声场与边界的相互作用，另一些涉及在广大空间中传播的声束（尤其是超声），或边界不太重要的其他情形。

本章旨在讨论理论的基本方面，并介绍过去数十年的进展。更全面的早期文献综述见 Nyborg（1965）；其他或较新的成果可参阅 Riley（1965）、Rudenko 与 Soluyan（1977）以及 Lighthill（1978a, 1978b）的综述。7.2 节讨论一般理论，包括有效力密度与 Reynolds 应力在驱动声流中的意义；7.3 节讨论声流方程的解，包括自由场条件下均匀介质中超声束产生的声流，以及壁面或其他固体表面边界层产生的声流；7.4 节简要介绍声流的应用。

== 7.2 一般考虑

=== 7.2.1 基本方程

设均匀各向同性流体中任意点的压强、密度与速度瞬时为 $P(bold(x), t)$、$rho(bold(x), t)$ 和 $bold(u)(bold(x), t)$。考虑流体微元 $dif v$，设作用其上的力只有流体的弹性与黏性表面应力，则流体微元的动力学方程为

#eqn("7.1")[$ bold(f) = rho [(partial bold(u))/(partial t) + (bold(u) dot nabla) bold(u)] $]

其中 $bold(f)$ 是应力产生的单位体积净力。对 Newton 黏性流体，

#eqn("7.2")[$ bold(f) = -nabla P + [mu_B + 4/3 mu] nabla (nabla dot bold(u)) - mu nabla times (nabla times bold(u)) $]

其中 $mu$ 与 $mu_B$ 分别是剪切黏度与体积黏度系数，这里假定二者与空间和时间无关（尽管已知 $mu_B$ 尤其可能强烈依赖频率）。结合连续性方程

#eqn("7.3")[$ (partial rho)/(partial t) + nabla dot (rho bold(u)) = 0 $]

与式（7.1）、（7.2），得

#eqn("7.4a")[$ (partial (rho bold(u)))/(partial t) - bold(F) = -nabla P + [mu_B + 4/3 mu] nabla (nabla dot bold(u)) - mu nabla times (nabla times bold(u)) $]

其中

#eqn("7.4b")[$ -bold(F) = rho (bold(u) dot nabla) bold(u) + bold(u) nabla dot (rho bold(u)) $]

Lighthill（1978a, 1978b）指出，$bold(F)$ 等于动量通量张量的负散度，即分量形式 $F_i = -(partial (rho u_i u_j))/(partial x_j)$。

=== 7.2.2 外力场产生的流动

在无声音时，黏性流体中由外力场产生的流动遵循与式（7.4a）类似的方程，只需把 $bold(F)$ 换成单位体积外力 $bold(F)_e$。令式（7.4a）中含 $partial/partial t$ 与 $nabla dot bold(u)$ 的项为零，得到

#eqn("7.5")[$ bold(F)_e = nabla P + mu nabla times (nabla times bold(u)) = nabla P - mu nabla^2 bold(u) $]

这是外力场产生的不可压缩黏性流体定常流动的控制方程，其解可直接用于管内与槽道中层流的教科书例題（Nyborg，1975）。无界流体中任意观察点 $(x, y, z)$ 处的定常速度可用体积分表示：

#eqn("7.6")[$ bold(u) = 1/(8 pi mu) integral [bold(F)_e/r + (bold(F)_e dot bold(r)) bold(r)/r^3] dif v $]

其中 $bold(F)_e$ 是体积元 $dif v$ 处的外力，$bold(r)$ 是观察点相对体积元的位置矢量。式（7.6）推广了 Lamb（1945）对“点力”给出的表达式（另见 Happel 与 Brenner，1991）。若外力只有 $x$ 分量 $F_(e x)$，且只存在于原点处单个体积元中，则任意位置的速度为式（7.7）；沿 $x$ 轴的分量为

#eqn("7.8")[$ u = (F_(e x) dif v)/(4 pi mu |x|) $]

表明在轴上 $u$ 恒正，在施力点无穷大，并随距该点距离单调减小。若把力分布在有限体积（如半径为 $a$、厚度为 $epsilon$ 的薄圆盘）上，则可避免 $x = 0$ 的奇异性，轴上的速度分量为

#eqn("7.9")[$ u = (epsilon F_(e x) a^2)/(4 mu r), quad r = (a^2 + x^2)^(1/2) $]

=== 7.2.3 式（7.4）中各项的解释

回到一般运动方程式（7.4）。由式（7.2），式（7.4a）右端等于作用于微元的单位体积净力：$-nabla P$ 给出弹性应力的表面力，其余项给出黏性应力的相应力。

=== 7.2.4 时间平均

为得到定常流动部分 $overline(bold(u))$，对式（7.4）各项作时间平均。由于 $(partial (rho bold(u)))/(partial t)$ 的时间平均必为零，式（7.4a）左端的时间平均化为 $overline(bold(F))$。为方便起见，记 $overline(bold(F))$ 为 $bold(F)$，于是由式（7.4b）

#eqn("7.10")[$ bold(F) = overline(rho (bold(u) dot nabla) bold(u) + bold(u) nabla dot (rho bold(u))) $]

所以 $bold(F)$ 是流体微元中单位体积动量增加率时间平均的负值。由前面的说明，式（7.10）的分量形式为 $F_i = -(partial overline(rho u_i u_j))/(partial x_j)$，其中 $overline(rho u_i u_j)$ 称为 Reynolds 应力（Lighthill，1978a, 1978b）。

通常宜把时间平均速度 $overline(bold(u))$ 视为不可压缩流体的流动，从而近似有

#eqn("7.11")[$ nabla dot overline(bold(u)) = 0 $]

在此条件下，式（7.4a）的时间平均可写成与式（7.5）类似的形式，只需用 $overline(P)$ 与 $overline(bold(u))$ 替换 $P$、$bold(u)$：

#eqn("7.12")[$ bold(F) = nabla overline(P) + mu nabla times (nabla times overline(bold(u))) = nabla overline(P) - mu nabla^2 overline(bold(u)) $]

向量场 $bold(F)$ 对应式（7.5）中的 $bold(F)_e$，因此它与时间平均压强、速度场的关系类似于定常外力场。上述运算符号表示在空间固定点上的时间平均，即 Euler 平均。按操作定义，$overline(bold(u))$ 表示在点 $Q$ 处对一系列穿过 $Q$ 的无穷小“流体质点”的速度测量 $u_i$ 所作的平均。后面还会提到速度的 Lagrange 平均 $bold(U)$：它是在 $Q$ 处紧随流体质点经过 $Q$ 后短时间间隔内该质点速度的时间平均。把 $overline(bold(u))$ 变换为 $bold(U)$ 的近似式将在 7.3.1 节讨论。Rudenko 与 Soluyan（1977）定义单位质量力量 $rho bold(F)$，并导出与式（7.12）类似的方程，只是右端的流体速度为 $bold(U)$ 而非 $overline(bold(u))$。

=== 7.2.5 一般方程的其他形式

式（7.12）（$bold(F)$ 由式（7.10）给出）是确定 $overline(P)$ 与 $overline(bold(u))$ 的控制方程。对式（7.12）各项取旋度 $nabla times$，含 $nabla overline(P)$ 的项消失；记涡量 $bold(R) = nabla times overline(bold(u))$，得

#eqn("7.13")[$ mu nabla^2 bold(R) = -nabla times bold(F) $]

式（7.13）具有 Poisson 方程的形式，$nabla times bold(F)$ 称为“涡源强度”（Medwin 与 Rudnick，1953）。已证明（Nyborg，1965）绕球形流体微元中心的时间平均力矩为 $-(I/(2 rho)) nabla times bold(F)$，其中 $I$ 是微元绕其中心的惯性矩。由于 $overline(bold(u))$ 本质上是不可压缩流体的流动（$nabla dot overline(bold(u)) = 0$），在某些情形可用 Stokes 流函数表示，此时流线对应流函数为常数的路径。

== 7.3 解

=== 7.3.1 逐次近似法

对叠加在定常“声场”上的定常流动（无声时不存在），作适合的压强、密度与速度近似。为此，把任意点的超压 $P - P_0$、超额密度 $rho - rho_0$ 与流速 $bold(u)$ 展开为级数：

#eqn("7.14")[$ P - P_0 = p_1 + p_2 + dots.h, quad rho - rho_0 = rho_1 + rho_2 + dots.h, quad bold(u) = bold(u)_1 + bold(u)_2 + dots.h $]

其中 $p_1$、$rho_1$、$bold(u)_1$ 是定常压强、密度与速度的一阶近似，随时间以角频率 $omega$ 正弦变化，代表“声场”。二阶近似给出加到一阶量上的修正项，包含与时间无关的量以及频率为 $2 omega$ 的项；这里只处理与时间无关的项。本章余下部分用 $p_2$、$rho_2$、$bold(u)_2$ 仅表示相应二阶声学量的与时间无关部分，即 $overline(P)$、$overline(r)h o$、$overline(bold(u))$ 的二阶近似；特别地，$bold(u)_2$ 是声流速度的二阶近似，正是本章主题。

在逐次近似法中，把式（7.14）代入式（7.12）［其中 $bold(F)$ 由式（7.10）给出］，再按同阶项组成方程（另见 10.2 节）。$nabla p_n$ 型项为 $n$ 阶，$rho_l (bold(u)_m dot nabla) bold(u)_n$ 型项为 $l + m + n$ 阶。从零阶项开始，式（7.12）中只有一项 $nabla P_0$，零阶方程只是 $nabla P_0 = 0$，即 $P_0$ 为常数；这是合理的，因为已假定重力等外力不存在。

一阶项不给出方程，因为正弦变化量的长时间平均为零。由二阶项得到与本章主题特别相关的方程，它包含所求的声流速度近似 $bold(u)_2$，可写为

#eqn("7.15a")[$ bold(F)_2 = nabla p_2 - mu nabla^2 bold(u)_2 $]

其中

#eqn("7.15b")[$ bold(F)_2 = -rho_0 overline((bold(u)_1 dot nabla) bold(u)_1 + bold(u)_1 (nabla dot bold(u)_1)) $]

式（7.15a）与式（7.12）形式完全相同，只是 $bold(F)$、$overline(P)$、$overline(bold(u))$ 换成了它们的二阶近似 $bold(F)_2$、$p_2$、$bold(u)_2$。由式（7.15b）可见，只要已知一阶速度 $bold(u)_1$，便可算出“有效力密度” $bold(F)_2$。

如 7.2.4 节所述，记号 $overline(q)$ 表示任一物理量 $q$ 的 Euler 平均：它是 $q(Q, t)$ 在合适时间间隔上的平均。当存在运动（如声场）时，一系列连续流体质点穿过 $Q$，$overline(q)$ 是这些质点的 $q$ 平均。对选定的质点，其位置 $Q'(t)$ 随时间变化但位于 $Q$ 附近，时间平均应为 $q(Q'(t), t)$ 的平均。由 Taylor 级数可近似写成 $q[Q'(t)] tilde.op q(Q, t) + [(bold(xi) dot nabla) q]_(Q, t)$，其中 $bold(xi)$ 是 $Q$ 到 $Q'$ 的瞬时距离。令 $q$ 为速度 $bold(u)$，逐项作时间平均并保留到二阶，得

#eqn("7.17")[$ bold(U) = bold(u)_2 + overline((integral bold(u)_1 dif t) dot nabla bold(u)_1) $]

这里 $bold(xi)_1 = integral bold(u)_1 dif t$。右端第二项称为速度变换或 Stokes 漂移，Westervelt（1953a, 1953b）对此有详尽讨论。在声流实验研究中，$bold(u)_2$ 与热线风速仪测量有关（Starritt 等，1989），$bold(U)$ 与跟随流体运动的小示踪粒子的观测运动有关；$bold(U)$ 也近似等于质量输运速度，其在表面上的积分等于 $M/rho_0$（$M$ 为穿过表面的时间平均质量流率；Nyborg，1965）。最后，$p_2$ 是 Euler 辐射压（第 6 章记作 $overline(P)^E$）；要计算 Lagrange 辐射压 $overline(P)^L$，只需在式（7.17）中把 $bold(U)$ 换成 $overline(P)^L$、$bold(u)_2$ 换成 $p_2$、$nabla bold(u)_1$ 换成 $nabla p_1$。

早期关于声流的许多理论工作都基于这一二阶近似：流型与一阶速度幅值 $A$ 无关，声流速度正比于 $A^2$。早期研究者认识到这些特征只在幅值及相应声流速度较低时成立；在较高值时，流型有时会发生显著变化（Ingard 与 Labate，1950；Andres 与 Ingard，1953；Raney 等，1954；Skavlem 与 Tjøtta，1955）。7.3.2.2 节将描述需要能处理更高声流速度的实验。

=== 7.3.2 超声束产生的力与流动

==== 7.3.2.1 大空间中的线性传播

Starritt 等（1989, 1991）报道了聚焦超声束穿过水槽时产生的声流实验结果。此时水槽尺寸通常远大于声强最高区域（焦区），因此该区域内的流动可能不太依赖边界，宜按无界介质中的流动建模。为简单起见，把焦区视为圆柱形（图 7.1），并首先假定该区域内声场为沿正 $x$ 方向传播的衰减平面波。一阶速度可写成矢量 $bold(i) u_1$ 的实部，其中

#eqn("7.18")[$ u_1 = u_a exp(j omega t), quad u_a = u_(a 0) exp[-(alpha + j k) x] $]

其中 $u_(a 0)$ 是 $x = 0$ 处的速度幅值，$alpha$ 是衰减系数，$k = omega/c_0$ 是（实的）传播常数。在式（7.15b）中把 $bold(u)_1$ 换成 $bold(i) u_1$，可得 $bold(F)_2 = bold(i) F_(2 x)$，其中 $F_(2 x) = -2 rho_0 overline(u_1 (partial u_1)/(partial x))$。计算得

#eqn("7.19")[$ F_(2 x) = alpha rho_0 u_(a 0)^2 e^(-2 alpha x) $]

对半径为 $a$ 的圆截面声束，时间平均传输声功率 $W$ 为 $pi a^2 rho_0 c_0 u_(a 0)^2 e^(-2 alpha x)/2$，故式（7.19）也可写为

#eqn("7.20")[$ F_(2 x)(x) = (2 alpha W(x))/(pi a^2 c_0) $]

为求 $bold(u)_2$，利用式（7.5）与（7.15a）的类比以及式（7.9）的结果，把 $F_(e x)$ 换成式（7.20）的 $F_(2 x)$，可得声束中某圆盘元在其轴向距离处产生的速度。设该“力圆盘”位于 $x_1$、厚度为 $dif x_1$（代替 $epsilon$），距圆盘距离为 $|x - x_1|$，则 $x$ 处轴向声流速度为

#eqn("7.21a")[$ u_2(x, x_1) = (G W(x_1) dif x_1)/(r_1) $]

#eqn("7.21b")[$ G = alpha/(2 pi mu c_0), quad r_1 = [a^2 + (x - x_1)^2]^(1/2) $]

式（7.21a）中乘积 $G W dif x_1$ 可写成 $Delta P/(4 pi mu c_0)$，其中 $Delta P = 2 alpha W(x_1) dif x_1$ 是圆盘吸收造成的声功率损失，于是

#eqn("7.22")[$ u_2(x) = (Delta P)/(4 pi mu c_0 r_1) $]

在圆盘内轴上点（$x_1 = x$，$r_1 = a$），速度化为

#eqn("7.23")[$ u_d = (G W(x) dif x_1)/a = frac(|Delta P|, 4 pi mu c_0 a) $]

式（7.23）右端与物体在黏性流体中受定常力运动的极限速度相似：$Delta P$ 是吸收声功率 $Delta P$ 的非反射物体所受声辐射力，而 $4 pi mu a$ 与半径 $a$ 的固体或流体球的阻力系数相当。

对医学诊断超声，以水和 3.5 MHz 为例计算 $G$ 与 $u_d$：由 Herzfeld 与 Litovitz（1959），20 °C 水在 3.5 MHz 时吸收系数 $alpha = 0.31 thin "Np/m"$；取 $mu = 10^(-3) thin "Pa" dot "s"$、$c_0 = 1500 thin "m/s"$，得 $G = 0.033 thin "N"^(-1)$。若 $a = 1 thin "mm"$、$dif x = 0.1 thin "mm"$、$W = 0.1 thin "W"$，则 $u_d = 0.33 thin "mm/s"$。

估计声束轴上的声流速度时，可把声束分成大量薄圆盘并在关注点叠加其贡献。在焦区中心，进一步简单假定贡献主要来自半径 $a$、长度 $l$ 的圆柱形区域。对式（7.21a）右端积分（取 $x = 0$）得

#eqn("7.24")[$ u_(2 x)(0) = integral_(-l/2)^(l/2) G W(x_1) (a^2 + x_1^2)^(-1/2) dif x_1 $]

若区域内衰减很小且与 $x$ 无关，可把 $G W$ 视为常数，总功率损失 $Delta P_c = 2 alpha l W$，则得

#eqn("7.25")[$ u_(2 x)(0) = u_(2 c) chi', quad u_(2 c) = (Delta P_c)/(4 pi mu a c_0), quad chi' = a/l ln((chi + 1)/(chi - 1)), quad chi = sqrt(1 + (2 a/l)^2) $]

当 $l$ 小（$l << a$）时，因子 $chi' -> 1$，$u_(2 x)(0) -> u_(2 c)$，与式（7.23）一致。随 $l$ 增大，$chi'$ 缓慢减小：当 $l/a$ 分别为 2、4、6、8、10 时，$chi'$ 分别为 0.82、0.72、0.61、0.52、0.46。因此对长度不超过直径十倍的力圆柱，其中心声流速度可用 $u_(2 c)$ 在约 2 倍因子内估计；当 $l >> a$ 时，$chi' -> (2 a/l) ln(l/a)$。

如前所述，$u_(2 x)$ 是速度的 Euler 平均；相应 Lagrange 平均 $U_x$ 由式（7.17）得到。在上述条件下速度变换约为 $0.014 thin "mm/s"$，故 $U_x$ 基本等于 $u_(2 x)$。若考虑声源换能器（或任何其他固体边界）附近的声流速度，则须计入该处（通常为无滑移）边界条件；Blake（1971）与 Lighthill（1978a, 1978b）说明了如何用镜像技巧处理。

由式（7.21b）可见 $G$ 正比于 $alpha/mu$。由经典线性声学理论（Rayleigh，1945），若衰减 $alpha_c$ 完全来自流体剪切黏性吸收，则该比值与 $mu$ 无关，由式（7.26）给出：

#eqn("7.26")[$ (alpha_c)/mu = (8 pi^2 f^2)/(3 rho_0 c_0^3) = (2 k^2)/(3 rho_0 c_0) $]

当衰减来自其他原因（如体积弛豫或散射）时，$alpha/mu$ 大于式（7.26）。例如水的 $alpha/mu$ 是式（7.26）预期值的三倍以上（Hall，1948），生物悬浮液的比值可更高（Carstensen 与 Schwan，1959；Dunn 等，1969；Duck，1990；NCRP，1992）。

#fig("7.1")[超声束的焦区（区域 R），在水中远离边界传播；在非线性传播条件下，假定波形畸变与能量耗散主要发生在此区域。]

==== 7.3.2.2 大空间中的非线性传播

Starritt 等（1989, 1991）表明，当传播波发生非线性畸变时，声流速度可大幅增大。图 7.2 给出聚焦超声束轴上声流速度的测量结果（水中热线风速仪测量）。使用 3.5 MHz、直径 19 mm、焦距 9.5 cm 的换能器，在 $50 times 20 times 15 thin "cm"$ 蒸馏水槽中产生声束。上面两条曲线为脉冲模式，下面一条为连续模式；总声功率均为 100 mW，但（空间与时间）峰值正压 $p_+$ 随模式而变：曲线 c 为 0.2 MPa，b 为 1.4 MPa，a 为 3.4 MPa。图 7.2 表明声流速度在换能器附近较小，在稍过焦距处升至相当宽的最大值；当波形畸变显著（$p_+$ 较大）时，声流速度大幅增加，这是因为非线性波形畸变把声能转移到高次谐波，而高次谐波衰减更快，从而增大了有效动量传递与力密度。

#fig("7.2")[聚焦超声束轴上的声流速度随距离的变化。曲线 a、b、c 分别对应不同峰值正压的脉冲/连续模式（据 Starritt 等，1989, 1991）。]

=== 7.3.3 边界层产生的力与流动

==== 7.3.3.1 引言

声流也产生于声波掠过固体表面以及在振动物体附近的情形。

==== 7.3.3.2 掠过壁面的平面行波的力密度

考虑式（7.18）的衰减平面波，但 $z = 0$ 平面存在刚性边界，给出无滑移条件，使速度两个分量在该处均为零。为得到满足此条件的一阶速度，回到式（7.3）、（7.4）并近似到一阶，再结合一阶状态方程 $p_1 = c_0^2 rho_1$，得到仅含 $u_1$ 的方程。当 $alpha << k$（通常如此）时，该方程可写为

#eqn("7.27")[$ 2 nabla(nabla dot bold(u)_1)/(k - j alpha)^2 + 2 bold(u)_1 = (j nabla times (nabla times bold(u)_1))/(kappa^2) $]

其中常数 $k$、$kappa$、$alpha'$、$b$ 由式（7.28）定义：

#eqn("7.28")[$ k = omega/c_0, quad kappa^2 = (omega rho_0)/(2 mu), quad alpha' = (b k^3)/(4 kappa^2), quad mu_b = mu_B + 4/3 mu $]

式（7.27）可由无旋矢量函数 $bold(u)_a$（满足式（7.29））或散度为零矢量函数 $bold(u)_b$（满足式（7.30））满足：

#eqn("7.29")[$ nabla(nabla dot bold(u)_a) = nabla^2 bold(u)_a = -(k - j alpha')^2 bold(u)_a $]

#eqn("7.30")[$ -nabla times (nabla times bold(u)_b) = 2 j kappa^2 bold(u)_b = m^2 bold(u)_b, quad m = (1 + j) kappa $]

对 $kappa >> k >> alpha'$，行波情形近似解 $bold(u)_s = bold(u)_a + bold(u)_b$ 的 $x$、$z$ 分量（略去时间因子）为

#eqn("7.31")[$ u_s = u_(a 0) e^(-(alpha + j k) x) (1 - e^(-m z)), quad w_s = -((alpha + j k)/m) u_s $]

在 $z = 0$ 处 $u_s = w_s = 0$，满足边界条件；距壁几个 $kappa^(-1)$ 处 $u_s$ 趋于式（7.18）的 $u_1$。距离 $kappa^(-1)$ 称为声边界层厚度，壁内紧邻壁面这一厚度的片状区域称为声边界层。

把 $u_s$ 代入式（7.15b）并作近似，得 $bold(F)_2$ 的 $x$ 分量远大于 $z$ 分量，且

#eqn("7.32a")[$ F_(2 x) = F_(2 x a) + F_(2 x b) $]

#eqn("7.32b")[$
  F_(2 x a) &= alpha rho_0 u_(a 0)^2 e^(-2 alpha x), quad F_(2 x b) = 1/2 F_(2 x a) k/alpha (f_1(n) + f_2(n)), \
  f_1(n) &= C + S - e^(-2 n), quad f_2(n) = e^(-2 n) - 3 C + S, \
  C &= e^(-n) cos n, quad S = e^(-n) sin n, quad n = kappa z
$]

力密度场 $F_(2 x a)$ 与无界平面行波相同（式（7.19）），与 $z$ 无关，且在 $2 alpha x$ 较小时与 $x$ 关系不大。相反，$F_(2 x b)$ 强烈依赖 $z$（图 7.3），集中在 $z = 0$ 附近区域，$n$ 大于约 5 时可忽略。当 $k >> alpha$（通常如此）时，$F_(2 x b)$ 中 $f_2(n)$ 可略去；因 $f_1(n)$ 最大值为 0.46，$F_(2 x b)$ 最大值与 $F_(2 x a)$ 之比为 $0.23 k/alpha$。对 20 °C 水、1 MHz，$k/alpha = 1.66 times 10^5$，可见边界层内 $F_(2 x)$ 几乎完全来自 $F_(2 x b)$。

#fig("7.3")[掠过边界的平面行波情形中 $f_1(n)$、$f_2(n)$、$f_3(n)$ 随无量纲量 $n = kappa z$ 的变化；$F_(2 x b)$ 正比于 $f_1(n)$ 与 $f_2(n)$ 的线性组合，声流速度分量 $u_(2 b)$ 正比于 $f_3(n)$（据式（7.32）与（7.34））。]

==== 7.3.3.3 两端开口槽道中平面行波产生的流动

用式（7.32）的 $F_(2 x)$ 处理平面波沿 $x$ 方向在两平行壁（$z = 0$ 与 $z = h$）之间槽道中传播的情形。在 $z = 0$ 壁附近力分布由式（7.32）给出；由对称性，$z = h$ 壁附近有类似边界层。若槽道两端开口，可取 $nabla p_2 = 0$，则 $nabla^2 bold(u)_2$ 只有一个非零分量。若关注区域 $alpha x$ 很小，$e^(-2 alpha x)$ 接近 1，$F_(2 x)$ 几乎与 $x$ 无关而仅是 $z$ 的函数。流动沿 $x$ 且速度只依赖 $z$，$ nabla ^2 u_2 = (partial^2 u_2)/(partial z^2)$，式（7.15a）化为

#eqn("7.33")[$ -mu (partial^2 u_2)/(partial z^2) = F_(2 x) = F_(2 x a) + F_(2 x b) $]

其中在 $0 < z < h/2$ 区域 $F_(2 x a)$、$F_(2 x b)$ 由式（7.32）给出，在 $h/2 < z < h$ 区域以 $h - z$ 代替 $z$ 得类似表达。分别求 $F_(2 x a)$ 与 $F_(2 x b)$ 产生的流动：由边界层产生的声流速度 $u_(2 b)$ 由式（7.33）令 $F_(2 x a) = 0$ 并代入 $F_(2 x b)$ 求得。设 $k >> alpha$、$e^(-2 alpha x) tilde.op 1$ 且槽道足够宽，得

#eqn("7.34")[$ u_(2 b)(z) = (u_(a 0)^2/(4 c_0)) f_3(n), quad f_3(n) = 1 + 2(S - C) + e^(-2 n), quad n = kappa z $]

其中 $C$、$S$ 同式（7.32）。$f_3(n)$ 的曲线见图 7.3：$u_(2 b)(0) = 0$，满足壁面无滑移条件；$kappa z$ 很大时 $f_3 -> 1$。由式（7.34），$u_(2 b)$ 的渐近值就是 $u_(a 0)^2/(4 c_0)$，与黏度系数及流体、声场其他性质（包括槽宽 $h$）无关。按 Qi 等（1995）的分析，该渐近值适用于热性质类似水的流体（边界层厚度远小于槽宽时），但一般须乘一因子；对空气该因子约为 1.7。

类似地，为求自由行波力密度产生的声流速度 $u_(2 a)$，把式（7.32）的 $F_(2 x a)$ 代入式（7.33）。设关注区域衰减很小（$e^(-2 alpha x) tilde.op 1$，$F_(2 x a)$ 近似常数），并假定声流速度在 $z = 0$ 与 $z = h$ 处满足无滑移条件，得

#eqn("7.35")[$ u_(2 a)(z) = C_1 n_1 (1 - n_1), quad n_1 = z/h, quad C_1 = (alpha rho_0 u_(a 0)^2 h^2)/(2 mu) $]

可见流型 $u_(2 a)(z)$ 为抛物线，最大速度 $C_1/4$ 在 $z = h/2$ 处。半槽（$0 < z < h/2$）中总声流速度是（1）与 $z = 0$ 边界层相联系的 $u_(2 b)$（式（7.34））与（2）与自由行波相联系的抛物线分布 $u_(2 a)$（式（7.35））的叠加：

#eqn("7.36")[$ u_2 = (u_(a 0)^2/(4 c_0)) f_3(n) + C_1 n_1 (1 - n_1) $]

由对称性，式（7.36）对从任一侧壁量起的 $z$ 都适用。

同样，$u_2$ 是速度的 Euler 平均；若要从 $u_2$ 得到 Lagrange 平均 $bold(U)$，则在式（7.17）中把 $bold(u)_1$ 换成式（7.31）的 $u_s$、$w_s$，得

#eqn("7.37")[$ bold(U) = (3 u_(a 0)^2/(4 c_0)) f_4(n) + ((4 phi k^2 h^2)/9) n_1 (1 - n_1), quad f_4(n) = 1 - 2 C + e^(-2 n) $]

其中假定了 $k >> alpha$。式（7.37）中吸收系数 $alpha$ 取为 $phi alpha_c$，$alpha_c$（式（7.28）中令 $mu_B = 0$、$b = 4/3$）是仅由剪切黏性吸收时的经典结果（水的 $phi$ 为 3 或更大，某些液体与悬浮液更大，空气中兆赫兹频段略大于 1）。

==== 7.3.3.4 两端封闭槽道中平面行波产生的流动

上面讨论假定时间平均压强梯度 $partial p_2/partial x = 0$，对应槽道两端开口、两端时间平均压强相同。相反，若两端封闭（假定用声吸收材料或其他对声流为屏障但不显著扰动一阶场的结尾），则建立压强梯度。在本题假定下，行波横向充满整个槽道；压强梯度只有 $x$ 分量 $partial p_2/partial x$，式（7.15a）可写为

#eqn("7.38")[$ K - F_(x b) = mu (partial^2 u_(2 x))/(partial z^2) $]

其中力密度 $F_(x b)$ 由式（7.32b）给出，$K = partial p_2/partial x - F_(x a)$ 在关注区域近似常数。解式（7.38），并由任一横截面上净流量为零的条件

#eqn("7.39")[$ integral_0^(h/2) U_x(z) dif z = 0 $]

确定常数 $K$。

==== 7.3.3.5 边界层流动的其他例子

边界层声流发生在流体与边界之间存在相对振荡运动、且速度有切向分量的情形。平行壁间槽道中驻波产生的规则排列涡旋，其理论由 Rayleigh（1883, 1945）给出，这似乎是最早成功的声流分析；Raney 等（1954）进一步发展了该理论并给出修正。

相对于周围流体振动的固体圆柱附近产生的声流受到广泛关注（Ingard 与 Labate，1950；Andres 与 Ingard，1953；Skavlem 与 Tjøtta，1955；Holtsmark 等，1954；Raney 等，1954；Westervelt，1955）。在低幅值的最简形式中，流型与幅值无关，由四个对称环流组成；更一般地，流型依赖于振动幅值、圆柱半径与边界层厚度 $kappa^(-1)$。在较高幅值下，会出现从圆柱沿振动轴向外的射流状流动（Riley，1965；Stuart，1966；Davidson 与 Riley，1972；Bertelsen 等，1973）。

点声源声场中固体球附近的声流由 Wang（1982）理论上处理，表明流型随球与源距离显著变化，距离大时化为均匀场中球附近的流动。较高 Reynolds 数下球附近的声流由 Amin 与 Riley（1990）研究；Nyborg（1994）对文献中球附近声流理论的差异作了解释。Lee 与 Wang（1989, 1990；另见 6.3.1.4 节）研究了振荡场中固体球附近声流的其他方面，例如两列正交驻波场中小固体球周围的声流及作用于球的定常力矩。Davidson 与 Riley（1972）处理了振动椭圆柱附近的声流。

如 7.3.3.3 节例子所示，平行于边界的速度常从边界值迅速增加到“极限”值，然后再缓慢上升。有时可用简化方法计算极限速度。Longuet-Higgins（1953）证明，对满足一定条件的二维场，极限速度 $U_L$ 为

#eqn("7.40")[$ U_L = -3/(8 omega) (partial overline(u_(a 0)^2))/(partial x) $]

其中 $x$ 是关注区域中与边界相切的坐标（可为曲线坐标），$u_(a 0)$ 是沿 $x$ 方向一阶速度分量的幅值（按无黏性时取值）。例如在半径 $a$ 的振动圆柱上，$x$ 沿周界弧长度量（在垂直于轴的平面内），$u_(a 0) = A sin(x/a)$，则 $U_L = (3 A^2/(2 omega a)) sin(2 x/a)$，即 Schlichting（1932, 1955）的结果。

Longuet-Higgins 式（7.40）由 Nyborg（1958, 1965）推广，又由 Lee 与 Wang（1989）进一步推广。一个应用是固体平面边界上小半球声源（可代表位于边界上的振动气泡）产生的声流，其极限速度估计为

#eqn("7.41")[$ U_L = Q^2/(4 pi omega r^5) $]

其中 $Q$ 是经过半球源表面的体积流量在一个周期内的最大值，$r$ 是距源距离。

==== 7.3.3.6 特殊情形中的声流

Powell（1982）探讨了非线性黏弹性介质中声流理论的特点，Whitworth（1990）探讨了旋转流体中的声流特点。

== 7.4 应用

大量研究表明，若把声流作用于结构或过程，声（包括超声）可使其发生变化。本节简要介绍自 Nyborg（1965）综述以来报道的应用。

超声在液体中的应用常依赖于气–液界面的现象以及振动和/或空化气泡的活动。自 Elder（1959）对位于固体边界上的振动气泡产生的微声流作出基础研究以来，人们不断研究这类运动的后果。Gould（1966）证明振动气泡的存在可增强从固体表面向液体的传热；后来（Gould，1974）又表明，当气泡表面存在表面波时，振动气泡与周围液体之间的气体输运速率显著改变，显然与伴随的声流有关。声场中气泡附近声流由 Statnikov（1968）以及 Davidson 与 Riley（1971）作了理论研究；Kapustina 与 Statnikov（1968）、Davidson（1971）和 Church（1988）提出了其对质量输运影响的理论。

Rooney（1970, 1972）使用约 20 kHz 频率，证明单个共振气泡附近微声流产生的黏性剪切引起盐水中红细胞的溶血。Williams 等（1970）表明，振动金属丝（其尖端曲率与气泡表面相同）产生的微声流也以类似方式引起溶血。Williams（1983）综述了微声流对细胞效应的进一步研究，特别是较低超声频段。Miller（1987）综述了更高频率（延伸至 1–10 MHz）的相关研究，包括对植物叶片或其他植物组织（细胞内存在充气通道）的大量研究；另一些研究使用疏水性 Nuclepore 膜，浸入水溶液时孔中截留空气，形成直径与深度为几微米、尺寸相当均匀的近圆柱形气体体。把该膜条浸入颗粒（如生物细胞）悬浮液并在超声下用显微镜观察，可见每个充气孔附近出现微声流；其生物效应包括细胞破坏、血小板聚集以及红细胞释放 ATP。

Shiran 等（1990）引用研究表明气泡相关微声流影响固体表面发生的反应，并提供证据表明 Sarvazyan 超声场成像方法中出现的图案源于小气泡微声流增强反应速率。Dunn（1985）观察到 3 MHz 超声束在升高温度下辐照中国仓鼠 V79 细胞的失活，并归因于声流相关的黏性剪切。Pohl 等（1995）发现 2 MHz 或 10 MHz 超声束使人类红细胞凝集增加，并提出声流是其原因。Dunn 与 Pohl 等的上述实验均为体外细胞悬浮液实验；Frizzell 等（1986）则观察了活体小鼠组织中血管在 1 MHz 超声暴露下的情形，在通过外部小棒压凹血管壁故意形成的“障碍”附近观察到强烈的微小尺度声流，某些条件下持续超声暴露导致障碍附近血栓形成。

Davidson（1973）以及 Lee 与 Wang（1990）对作为热源的圆柱或球的热输运、以及振动该物体产生的声流增强热输运作了实验与理论研究。Boraker 等（1992）通过对免疫学中熟知的 ELISA 技术发生生化反应的表面施加低频微声流，显著提高了其灵敏度与反应时间。小尺度器件中材料输运的应用促使 Moroney 等（1990）研究薄膜中行波弯曲波在流体内产生的声流。Mitome（1993a）总结日本研究活动，介绍了声流在超声马达与超声清洗中的应用。Qi 与 Brereton（1995）讨论了利用聚焦超声在表面产生声流以去除表面微小杂质的机制。

Lee 与 Wang（1989）利用正交驻波通过球表面产生的声流对小球施加力矩，其应用之一是无重力环境中物体操控（6.3 节）。在听觉研究中，Békésy（1960）观察到接收声音时耳蜗中产生涡旋；Lighthill（1992）指出基底膜表面会形成边界层，因此预期耳蜗中存在声流，其某些方面类似 7.3 节的槽道流动，但因基底膜运动的性质而具有新特征。

若干近期文献描述了声流在医学应用中的作用。Wu 等（1994）表明，超声穿过液体后立即撞击骨组织时，液体中的声流会降低骨中产生的加热。Stavros 与 Dennis（1993）以及 Nightingale 等（1995）研究了在用超声乳腺成像评估病变时区分囊肿与实性肿块的技术，该技术依据的是超声检查充液囊肿时可观察到超声产生的声流运动。

== 参考文献

- Amin, N., and Riley, N. (1990). Streaming from a sphere due to a pulsating force. J. Fluid Mech. 210, 459–473.
- Andres, J. M., and Ingard, U. (1953). Acoustic streaming at low Reynolds numbers. J. Acoust. Soc. Am. 25, 932–938.
- Békésy, G. von (1960). Experiments in Hearing (McGraw-Hill, New York).
- Bertelsen, A., Svardal, A., and Tjøtta, S. (1973). Nonlinear streaming effects associated with oscillating cylinders. J. Fluid Mech. 59, 493–511.
- Blake, J. R. (1971). A note on the image system for a stokeslet in a no-slip boundary. Proc. Cambridge Phil. Soc. 70, 303–310.
- Boraker, D. K., Bugbee, S. J., and Reed, B. A. (1992). Acoustic probe-based ELISA. J. Immunological Methods 155, 91–94.
- Carstensen, E. L., and Schwan, H. P. (1959). Acoustic properties of hemoglobin solutions. J. Acoust. Soc. Am. 31, 305–311.
- Church, C. C. (1988). A method to account for acoustic micro-streaming when predicting bubble growth rates produced by rectified diffusion. J. Acoust. Soc. Am. 84, 1758–1764.
- Davidson, B. J. (1971). Mass transfer due to cavitation microstreaming. J. Sound Vib. 17, 261–270.
- Davidson, B. J. (1973). Heat transfer from a vibrating cylinder. Int. J. Heat and Mass Transfer 16, 1703–1727.
- Davidson, B. J., and Riley, N. (1971). Cavitation microstreaming. J. Sound Vib. 15, 217–233.
- Davidson, B. J., and Riley, N. (1972). Jets induced by oscillatory motion. J. Fluid Mech. 53, 287–303.
- Duck, F. A. (1990). Physical Properties of Tissues (Academic Press, London).
- Dunn, F. (1985). Cellular inactivation by heat and shear. Radiation and Environmental Biophysics 24, 131–139.
- Dunn, F., Edmonds, P. D., and Fry, W. J. (1969). Absorption and dispersion of ultrasound in biological media. In Biological Engineering (McGraw-Hill, New York), pp. 205–332.
- Eckart, C. (1948). Vortices and streams caused by sound waves. Phys. Rev. 73, 68–76.
- Elder, S. A. (1959). Cavitation microstreaming. J. Acoust. Soc. Am. 31, 54–64.
- Faraday, M. (1831). On a peculiar class of acoustical figures. Phil. Trans. R. Soc. London 121, 299–327.
- Frizzell, L. A., Miller, D. L., and Nyborg, W. L. (1986). Ultrasonically induced intravascular streaming and thrombus formation adjacent to a pipette. Ultrasound Med. Biol. 12, 217–221.
- Gould, R. K. (1966). Heat transfer across a solid-liquid interface in the presence of acoustic streaming. J. Acoust. Soc. Am. 40, 219–225.
- Gould, R. K. (1974). Rectified diffusion in the presence of, and absence of, acoustic streaming. J. Acoust. Soc. Am. 54, 1740–1746.
- Hall, L. (1948). The origin of ultrasonic absorption in water. Phys. Rev. 73, 775–781.
- Happel, J., and Brenner, H. (1991). Low Reynolds Number Hydrodynamics (Kluwer, Dordrecht), Section 3.4.
- Herzfeld, K. F., and Litovitz, T. A. (1959). Absorption and Dispersion of Ultrasonic Waves (Academic Press, New York).
- Holtsmark, J., Johnsen, I., Sikkeland, T., and Skavlem, S. (1954). Boundary layer flow near a cylindrical obstacle in an oscillating, incompressible fluid. J. Acoust. Soc. Am. 26, 26–39.
- Ingard, U., and Labate, S. (1950). Acoustic circulation effects and the nonlinear impedance of orifices. J. Acoust. Soc. Am. 22, 211–218.
- Lighthill, J. (1978a). Acoustic streaming. J. Sound Vib. 61, 391–418.
- Lighthill, J. (1978b). Waves in Fluids (Cambridge University Press, Cambridge, U.K.).
- Lighthill, J. (1992). Acoustic streaming in the ear itself. J. Fluid Mech. 239, 551–606.
- Longuet-Higgins, M. S. (1953). Mass transport in water waves. Phil. Trans. R. Soc. A245, 535–581.
- Medwin, H., and Rudnick, I. (1953). Surface and volume sources of vorticity in acoustic fields. J. Acoust. Soc. Am. 25, 538–540.
- Miller, D. L. (1987). A review of the ultrasonic bioeffects of microsonation, gas-body activation, and related cavitation-like phenomena. Ultrasound Med. Biol. 13, 443–470.
- Nyborg, W. L. (1958). Acoustic streaming near a boundary. J. Acoust. Soc. Am. 30, 329–339.
- Nyborg, W. L. (1965). Acoustic streaming. In Physical Acoustics, Vol. IIB (Academic Press, New York), pp. 266–331.
- Nyborg, W. L. (1975). Intermediate Physics for Medicine and Biology (Wiley, New York).
- Nyborg, W. L. (1994). Streaming from a sphere due to a pulsating force (discussion). J. Acoust. Soc. Am. 96, 1140–1142.
- Powell, R. L. (1982). Acoustic streaming in a nonlinear viscoelastic medium. J. Acoust. Soc. Am. 72, 1349–1353.
- Qi, Q. (1993). The acoustic boundary layer and its role in acoustic streaming. Ph.D. dissertation, The University of Texas at Austin.
- Qi, Q., and Brereton, G. J. (1995). Mechanisms of removal of micron-sized particles by high-frequency ultrasonic waves. IEEE Trans. UFFC 42, 619–629.
- Qi, Q., Il’inskii, Yu. A., and Hamilton, M. F. (1995). Acoustic streaming in the boundary layer. J. Acoust. Soc. Am. 97, 3368(A).
- Raney, W. P., Corelli, W. T., and Westervelt, P. J. (1954). Acoustic streaming in the vicinity of a cylinder. J. Acoust. Soc. Am. 26, 144–145.
- Rayleigh, Lord (1883). On the circulation of air observed in Kundt's tubes. Phil. Trans. R. Soc. London 175, 1–21.
- Rayleigh, Lord (1945). Theory of Sound (Dover, New York).
- Riley, N. (1965). Oscillating viscous flows. Mathematika 12, 161–175.
- Rudenko, O. V., and Soluyan, S. I. (1977). Theoretical Foundations of Nonlinear Acoustics (Plenum, New York).
- Schlichting, H. (1932). Berechnung ebener periodischer Grenzschichtströmungen. Phys. Z. 33, 327–335.
- Schlichting, H. (1955). Boundary Layer Theory (McGraw-Hill, New York).
- Shiran, M. B., et al. (1990). Ultrasonic field mapping by bubble microstreaming (cited in text).
- Skavlem, S., and Tjøtta, S. (1955). Acoustic streaming near a cylinder. J. Acoust. Soc. Am. 27, 27–32.
- Starritt, H. C., Duck, F. A., and Humphrey, V. F. (1989). An experimental investigation of streaming in pulsed diagnostic ultrasound beams. Ultrasound Med. Biol. 15, 363–373.
- Starritt, H. C., Duck, F. A., and Humphrey, V. F. (1991). Streaming in focused ultrasound beams. Ultrasound Med. Biol. 17, 375–383.
- Statnikov, Y. G. (1968). Acoustic streaming near a gas bubble. Sov. Phys. Acoust. 13, 395–397.
- Stuart, J. T. (1966). Double boundary layers in oscillatory viscous flow. J. Fluid Mech. 24, 673–687.
- Wang, T. G. (1982). Acoustic streaming near a sphere in a point-source field. J. Acoust. Soc. Am. 72, 1339–1343.
- Westervelt, P. J. (1953a). The theory of steady rotational flow generated by a sound field. J. Acoust. Soc. Am. 25, 60–67.
- Westervelt, P. J. (1953b). Streaming in a sound field. J. Acoust. Soc. Am. 25, 418–420.
- Westervelt, P. J. (1955). Acoustic streaming near a cylinder. J. Acoust. Soc. Am. 27, 27–32.
- Whitworth, G. (1990). Acoustic streaming in a rotating fluid. J. Fluid Mech. 219, 409–426.
- Williams, A. R. (1983). Ultrasound: Biological Effects and Potential Hazards (Academic Press, London).
- Williams, A. R., Hughes, D. E., and Nyborg, W. L. (1970). Hemolysis near a vibrating wire. Science 169, 871–873.
- Wu, J., Du, G., Fang, S., and Bai, X. (1994). Acoustic streaming and heating in bone. Ultrasound Med. Biol. 20, 195–201.

#openaccess[本章根据知识共享署名 4.0 国际许可协议（http://creativecommons.org/licenses/by/4.0/）的条款开放获取。]
