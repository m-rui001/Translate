#import "../template.typ": *

= 第 9 章　固体中的有限振幅波

#align(center)[#text(size: 9.5pt, fill: luma(90))[Andrew N. Norris] ]

== 9.1 引言

固体非线性声学需要引入流体中未使用的新变量：运动中的固体一般处于非静水应力状态，不能仅用压强表征；基本参量是局部应变状态，讨论非线性动力学须仔细定义应变。非线性有两个一般来源：与材料性质无关的运动（对流）非线性，以及由本构行为表征的固体固有物理非线性。与流体一样，两者都须计入，尽管对岩石等强非线性材料，几何非线性可能不重要。

本章关注弱非线性波运动，其小参量为动态位移与波长之比。首阶近似下弹性波等熵传播，但在金属中热流造成的热损耗至少可以主导衰减。内摩擦（类似流体黏性）是非金属材料的主要能量损失机制，已有适当黏弹性模型（Kolsky，1963）。对约 1 GHz 以下频率的线性正弦压缩波，首阶绝热近似令人满意（Bland，1969），除激波面等急剧变化区域外一般足够。激波分析与完全非线性运动方程（含有限热导率）的解可参见 Bland（1969）等。研究的重要分支涉及奇异面与加速度波的传播，它们是零厚度波前的形式精确解，源于 Hadamard（1903）以及 T. Y. Thomas、C. Truesdell 等人在 20 世纪 50、60 年代的工作（McCarthy，1975）。以非线性为重点的固体波综述见 Zarembo 与 Krasil'nikov（1971）以及 Thurston（1984）。

== 9.2 非线性弹性动力学方程

固体中的波动由如下动量平衡方程支配（代替式（3.2））：

#eqn("9.1")[$ rho (D bold(u))/(D t) = nabla dot bold(sigma) $]

其中 $rho$ 为质量密度，$bold(u)$ 为质点速度，$bold(sigma) = bold(sigma)^T$ 为应力张量（Cauchy 应力），$(nabla dot bold(sigma))_i = partial sigma_(i j)/partial x_j$。固体非线性弹性通常用 Lagrange（物质）描述，而流体通常用 Euler（空间）坐标。区别在于：质点当前坐标 $bold(x)$ 相对其初始或自然位置 $bold(a)$ 的位移为 $bold(U) = bold(x) - bold(a)$。实验室样品在无应力平衡态下描述最方便，对应物质坐标 $bold(a)$；因此固体中典型的非线性波实验测量波穿过给定材料长度样品的传播时间，提供的是物质坐标中的波速数据。

当前描述与物质描述通过变形梯度张量联系：

#eqn("9.2")[$ bold(F) = (partial bold(x))/(partial bold(a)) = bold(I) + (partial bold(U))/(partial bold(a)) $]

其中 $bold(I)$ 为二阶单位张量，$F_(i j) = partial x_i/partial a_j = delta_(i j) + partial U_i/partial a_j$。同一线元的长度满足 $dif x^2 - dif a^2 = 2 dif bold(a) dot (bold(E) dot dif bold(a))$，其中 $bold(E) = bold(E)^T$ 是 Lagrange（Green）应变张量：

#eqn("9.3")[$ bold(E) = 1/2 (bold(F)^T dot bold(F) - bold(I)), quad E_(i j) = 1/2 ((partial U_i)/(partial a_j) + (partial U_j)/(partial a_i) + (partial U_k)/(partial a_i) (partial U_k)/(partial a_j)) $]

质量守恒由 $rho dif V = rho_0 dif V_0$ 计入，$dif V$、$dif V_0$ 为当前与物质坐标中微元体积，$rho_0$ 为参考构型常密度。因 $dif V = ("det" bold(F)) dif V_0$，故

#eqn("9.4")[$ rho/rho_0 = 1/("det" bold(F)) $]

用应变不变量展开 $("det" bold(F))$ 可得式（9.5）。式（9.4）或（9.5）消去密度变量，还剩把应力表示为应变。

式（9.1）写在 Euler 坐标中（$bold(u) = bold(u)(bold(x), t)$）。Lagrange 描述中取 $bold(U) = bold(U)(bold(a), t)$，于是 $bold(u) = partial bold(U)/partial t$。为把式（9.1）变换到 Lagrange 坐标，引入非对称张量 $bold(P) = (rho_0/rho) bold(sigma) dot (bold(F)^(-1))^T$，称为第一 Piola–Kirchhoff 应力张量（或 Lagrange 应力张量）。代入并利用 Euler–Piola–Jacobi 恒等式得

#eqn("9.6")[$ rho_0 (partial^2 bold(U))/(partial t^2) = nabla_a dot bold(P) $]

其中 $nabla_a$ 表示对物质坐标 $bold(a)$ 的梯度。式（9.6）也可由 Lagrange 密度 $L = 1/2 rho_0 u^2 - rho_0 W$ 导出，$W$ 是单位质量比应变能，$bold(P) = rho_0 partial W/partial bold(F)$。对多数材料，可假定应变能依赖局部伸长与体积变化，而它们完全由 Green 应变张量 $bold(E)$ 决定，故 $W = W(bold(E))$，从而

#eqn("9.7")[$ bold(P) = rho_0 bold(F) dot (partial W)/(partial bold(E)) i f f bold(sigma) = rho bold(F) dot (partial W)/(partial bold(E)) dot bold(F)^T $]

小应变时应变能展开为

#eqn("9.8")[$ rho_0 W = 1/(2!) C_(i j k l) E_(i j) E_(k l) + 1/(3!) C_(i j k l m n) E_(i j) E_(k l) E_(m n) + dots.h $]

由 $bold(E)$ 的对称性，二阶与三阶模量可用 Voigt 记号表示：$C_(i j k l) = c_(I J)$，$C_(i j k l m n) = c_(I J K)$（$I, J, K i n {1, 2, 3, 4, 5, 6}$，$i j = 11, 22, 33, 23, 31, 12 arrow.l e f t I = 1, dots, 6$）。由式（9.7）、（9.8）得

#eqn("9.9")[$ P_(i j) = C_(i j k l) (partial U_k)/(partial a_l) + 1/2 M_(i j k l m n) (partial U_k)/(partial a_l) (partial U_m)/(partial a_n) + 1/3 M_(i j k l m n p q) (partial U_k)/(partial a_l) (partial U_m)/(partial a_n) (partial U_p)/(partial a_q) + dots.h $]

其中

#eqn("9.10")[$ M_(i j k l m n) = C_(i j k l m n) + C_(i j l n) delta_(k m) + C_(j n k l) delta_(i m) + C_(j l m n) delta_(i k) $]

更高阶系数 $M_(i j k l m n p q)$ 见 Thurston（1984）。注意 $M_(i j k l m n) = M_(j i k l m n)$，表明 $bold(P)$ 的非对称性是二阶效应。

存在材料对称性时，二阶与三阶模量数（最多 21 与 56）大大减少。纯晶体具有分子排列对称性，人造材料具有织构对称性；弹性对称性的完整论述见 Cowin 与 Mehrabadi（1995）。我们关注各向同性固体，其应变能展开为

#eqn("9.11")[$ rho_0 W = lambda/2 ("tr" bold(E))^2 + mu "tr" bold(E)^2 + C/3 ("tr" bold(E))^3 + B("tr" bold(E)) "tr" bold(E)^2 + A/3 "tr" bold(E)^3 + dots.h $]

其中 $lambda$、$mu$ 为 Lamé 模量，三阶模量 $A, B, C$ 是 Landau 与 Lifshitz（1986）所用记号（其他记号及关系见表 9.1）。各向同性模量为式（9.12）、（9.13）。固体有正剪切模量 $mu > 0$ 与正体积模量 $K = lambda + 2/3 mu > 0$，但三阶模量符号不定。取 $mu = 0$、$lambda = A = rho_0 c_0^2$（$c_0$ 为流体小信号声速）并令 $A = 0$、$B = -A$、$C = (A - B)/2$，形式上得到无黏流体（Kostek 等，1993），其中 $B = rho_0^2 (partial^2 P/partial rho^2)_0$，$P$ 为压强［见式（2.2）—（2.4）与 2.5 节］。

上述理论忽略内部衰减。同时计入热耗散与黏弹性耗散可把式（9.6）中的 $bold(P)$ 换成 $bold(P) + bold(D)$，其中 $bold(D)$ 是类黏性应力张量（Landau 与 Lifshitz，1986）：

#eqn("9.14")[$ D_(i j) = 2 eta (dot(E)_(i j) - 1/3 delta_(i j) dot(E)_(k k)) + (zeta + chi) delta_(i j) dot(E)_(k k) $]

其中 $eta$ 为剪切黏度，$zeta$ 为体积黏度，$chi = kappa T_0 (alpha_T K/(c_l C_p))^2$，$kappa$ 为热导率，$T_0$ 为环境温度，$alpha_T$ 为热膨胀系数，$C_p$ 为定压单位体积比热；点表示时间导数。

#tab("9.1")[各向同性固体三阶弹性常数之间的关系。]

== 9.3 纵向与横向平面波

结合式（9.6）与（9.9），在无黏性时得到单一运动方程：

#eqn("9.15")[$ rho_0 (partial^2 U_i)/(partial t^2) = (partial^2 U_k)/(partial a_j partial a_l) [C_(i j k l) + M_(i j k l m n) (partial U_m)/(partial a_n) + M_(i j k l m n p q) (partial U_m)/(partial a_n) (partial U_p)/(partial a_q) + dots.h] $]

设 $bold(U) = (U, V, W)$ 只是 $a = a_1$ 与 $t$ 的函数，则式（9.15）给出（Goldberg，1961）

#eqn("9.16")[$ U_(t t) - c_l^2 U_(a a) = ((3 c_l^2 + c_111)/(rho_0)) U_a U_(a a) + ((c_l^2 + c_166)/(rho_0)) (V_a V_(a a) + W_a W_(a a)) + dots.h $]

#eqn("9.17")[$ V_(t t) - c_t^2 V_(a a) = ((c_l^2 + c_166)/(rho_0)) (U_a V_(a a) + V_a U_(a a)) + dots.h $]

#eqn("9.18")[$ W_(t t) - c_t^2 W_(a a) = ((c_l^2 + c_166)/(rho_0)) (U_a W_(a a) + W_a U_(a a)) + dots.h $]

其中 $c_l$ 与 $c_t$ 分别是线性化（小信号）压缩波与横向弹性波的传播速度：

#eqn("9.19")[$ c_l = sqrt((lambda + 2 mu)/rho_0), quad c_t = sqrt(mu/rho_0) $]

对纯纵向运动（$V = W = 0$），三式化为一式（Thurston，1984）：

#eqn("9.20")[$ (partial^2 U)/(partial t^2) = c_l^2 (partial^2 U)/(partial a^2) g((partial U)/(partial a)) $]

#eqn("9.21")[$ g(xi) = 1 + (3 + c_111/(rho_0 c_l^2)) xi + (3 + (3 c_111 + c_1111)/(rho_0 c_l^2)) (xi^2)/(2!) + dots.h $]

一维式（9.20）可沿特征线求解（如 3.3.1 节）。沿 $+x$ 方向传播的波有 Riemann 不变量 $1/2(lambda - u) = 0$（这里的 $lambda$ 不是 Lamé 常数！），其中

#eqn("9.22")[$ lambda = -c_l integral_0^((partial U)/(partial a)) g^(1/2)(xi) dif xi $]

相对参考构型的波速为 $c_("ref") = c_l g^(1/2)(partial U/partial a)$，实际空间中的速度为 $c + u$，其中 $c = c_("ref")(1 + partial U/partial a)$。用式（9.22）消去 $partial U/partial a$ 并令 $lambda = u$，得 $c + u = c_l + beta u + dots.h$，非线性系数为

#eqn("9.23")[$ beta = -3/2 + c_111/(2 rho_0 c_l^2) $]

利用表 9.1 中恒等式 $c_111 = 2 A + 6 B + 2 C$，此式与式（2.25）一致。

单频输入时波的非线性畸变伴随各阶谐波产生。对式（9.20）作简单摄动分析，源激励 $U(0, t) = U_0 sin omega t$（$V = W = 0$）产生传播的二次谐波为（Zarembo 与 Krasil'nikov，1971）

#eqn("9.24")[$ U(a, tau) = U_0 sin omega tau + (beta/4) (omega U_0/c_l)^2 a cos 2 omega tau + dots.h $]

其中 $tau = t - a/c_l$。二次谐波幅值为 $a U_0^2/lambda_0^2$ 量级（$lambda_0$ 为基波波长），正比于传播距离增长。式（9.24）提供了确定 $beta$（进而确定三阶弹性常数 $c_111$）的实用方法；利用谐波产生技术测量立方晶体三阶弹性常数的理论与实验应用综述见 Breazeale 与 Philip（1984）。该方法优点之一是可将测量作为温度的连续函数进行；但它依赖绝对幅值测量，样品的固有衰减会加重困难。在实用关注的频率范围内，晶体中这不成问题，但对岩石等强衰减材料是严重限制。计入热黏性衰减后解为（Zarembo 与 Krasil'nikov，1971）

#eqn("9.25")[$ U(a, tau) = U_0 e^(-alpha a) sin omega tau + (beta)/(8 alpha) (omega U_0/c_l)^2 (e^(-2 alpha a) - e^(-4 alpha a)) cos 2 omega tau + dots.h $]

其中 $alpha = omega^2 (4/3 eta + zeta + chi)/(2 rho_0 c_l^3)$。此时二次谐波幅值有界，在距源 $(ln 2)/(2 alpha)$ 处达到最大值 $beta U_0^2 omega^2/(32 alpha c_l^2)$。式（9.24）的分析截断了精确本构方程，忽略了四阶及更高阶系数也可产生二次谐波；Thurston 与 Shapiro（1967）考虑所有高阶项，按源处声马赫数 $epsilon = omega U_0/c_l$ 幂展开，得到将实验数据与三阶系数联系起来的确定性结果，与四阶系数无关。

除纵向波外，各向同性弹性固体还支持横向（剪切）波，其位移极化垂直于传播方向。小信号横向波以速度 $c_t$ 传播，$c_t$ 总小于 $c_l$；对正 Poisson 比固体有 $c_t < c_l/sqrt(2)$（负 Poisson 比固体理论可能存在，如折纸结构，但对波动意义不大）。当源位移非纯纵向（如 $U(0, t) = U_0 sin omega t$、$V(0, t) = V_0 sin omega t$）时，式（9.16）中 $V_a V_(a a)$ 项对纵向二次谐波有附加贡献。波速为 $c_t$ 的剪切波产生波速为 $c_l$ 的纵向二次谐波是异步相互作用，使后者幅值以空间周期 $l = pi/(k_t - k_l)$ 拍频（$k_t = omega/c_t$、$k_l = omega/c_l$；类似过程测量见 5.5 节）。因波速差使 $l$ 约为一个波长，这种相互作用效率很低；在 $a >> l$ 时，式（9.24）、（9.25）所计及的共振二次谐波产生占主导。计入横向源位移的推广见 Polyakova（1964）。

式（9.16）—（9.18）不支持 $U = W = 0$ 形式的解耦横向波：一阶分量 $V$ 产生二阶分量 $U$，发生波混合；由摄动法解式（9.17）可知一阶分量 $V$ 不产生 $V$ 的二阶贡献，故横向波的二次非线性为零。横向谐波的缺失可简单理解为各向同性材料对称性禁止剪切变形的二次项（Norris，1991）。但波混合过程可产生有趣的三波相互作用，提供了测量三阶弹性常数组合的另一途径。Jones 与 Kobett（1963）计算了基于波矢匹配的斜弹性波相互作用共振条件，随后实验测量了两列基波相互作用产生的波幅（Rollins 等，1964）。例如，两列同频横向平面波产生纵向二次谐波的共振条件为 $|bold(k)_t^a + bold(k)_t^b| = 2 k_l$，其中横向波矢表示各自传播方向，$|bold(k)_t^a| = |bold(k)_t^b| = k_t$；当 $bold(k)_t^a$ 与 $bold(k)_t^b$ 夹角 $theta = 2 cos^(-1)(c_t/c_l)$ 时满足共振条件。Zarembo 与 Krasil'nikov（1971）讨论了三波相互作用过程并综述了晶体中横向谐波产生的实验结果。

== 9.4 声弹性：波速的应力依赖

测定三阶弹性常数最常用、最精确的方法是声弹性效应：对弹性体施加静态应力与应变会改变小信号波速。该效应相对较小（例如铝约 $10^(-5) thin "/MPa"$），需要高精度测量，如测量平板共振频率的“环绕”技术；它还引入双折射的可能性，即横向波简并解除，沿两个主方向极化的横向波速略有不同。声弹性也可用于测量现有应力状态，如残余应力（Pao 等，1984）。晶体三阶弹性常数实验数据汇总见 Thurston（1984）专著。

声弹性理论已很成熟，始于 Toupin 与 Bernstein（1961）的基础论文。须区分三个状态及其坐标：自然态 $bold(a)$、初始态 $bold(X)$ 与当前态 $bold(x)$。设初始应力与应变为均匀，由静态位移 $bold(U)^s$ 定义：$bold(X) = bold(a) + bold(U)^s$。声弹性响应由进一步“大上小”的动态位移 $bold(U)^d$ 测量：$bold(x) = bold(X) + bold(U)^d$。$bold(U)^d$ 的运动方程由式（9.6）、（9.9）在初始状态附近线性化得到；声弹性方程宜在初始坐标中表示（因 $bold(U)^d$ 无限小，与实验室坐标重合）。用链式法则作变量替换 $bold(a) -> bold(X)$，得

#eqn("9.26")[$ rho_0 (partial^2 U_i^d)/(partial t^2) = B_(i j k l) (partial^2 U_k^d)/(partial X_j partial X_l) $]

其中有效弹性刚度为

#eqn("9.27")[$ B_(i j k l) = C_(i j k l) + delta_(i k) C_(j l q r) (partial U_q^s)/(partial X_r) + C_(r j k l) (partial U_i^s)/(partial X_r) + C_(i r k l) (partial U_j^s)/(partial X_r) + C_(i j r l) (partial U_k^s)/(partial X_r) + C_(i j k r) (partial U_l^s)/(partial X_r) + C_(i j k l m n) (partial U_m^s)/(partial X_n) $]

这是式（9.6）、（9.9）的二阶近似；均匀初始应力应变假定意味着 $B_(i j k l)$ 为常数。

考虑沿单位矢量 $bold(n)$ 传播的平面波 $bold(U)^d = bold(U)^(d 0) sin omega(t - bold(n) dot bold(X)/v)$，常极化 $bold(U)^(d 0)$ 由式（9.27）满足

#eqn("9.28")[$ rho_0 v^2 U_i^(d 0) = B_(i j k l) n_j n_l U_k^(d 0) $]

若固体在未变形状态各向同性，特征值方程式（9.28）预言沿 $bold(n)$ 方向有一列准纵波与两列准横波。不失一般性，取坐标轴与静态应变 $e_(i j)^s = 1/2(partial U_i^s/partial X_j + partial U_j^s/partial X_i)$ 及静态应力 $sigma_(i j)^s = C_(i j k l) e_(k l)^s$ 的主轴重合。若传播方向沿某一轴，如 $bold(n) = bold(e)_1$，则纵向与横向模态为纯模态，极化沿坐标方向，相应传播速度为

#eqn("9.29")[$ rho_0 v_l^2 = rho_0 c_l^2 + sigma_11^s + (4 rho_0 c_l^2 + c_111) e_11^s + c_112 (e_22^s + e_33^s) $]

#eqn("9.30")[$ rho_0 v_(t 2)^2 = rho_0 c_t^2 + sigma_11^s + (2 rho_0 c_t^2 + c_166)(e_11^s + e_22^s) + c_144 e_33^s $]

#eqn("9.31")[$ rho_0 v_(t 3)^2 = rho_0 c_t^2 + sigma_11^s + (2 rho_0 c_t^2 + c_166)(e_11^s + e_33^s) + c_144 e_22^s $]

声弹性测量通常按单一参数 $p$ 改变施加的静态应力，如静水压 $bold(sigma)^s = -p bold(I)$ 或沿 $bold(m)$ 方向的单轴压缩 $bold(sigma)^s = -p bold(m) bold(m)$。上述公式的一些具体应用列于表 9.2，给出静水压与单轴压缩状态下无量纲导数 $rho_0 (dif v^2/dif p)_0$（下标 0 表示在 $p = 0$ 处求值）。典型实验中测量未变形状态厚度 $L_0$ 平板的共振频率 $f$，波沿法向传播，波速由 $v = 2 L f$ 确定（$L$ 为变形后长度）；实际中更简单的是测量“自然”波速（Thurston 与 Brugger，1964）$w = 2 L_0 f$。二者关系为 $v/w = L/L_0$，即

#eqn("9.32")[$ rho_0 ((dif v^2)/(dif p))_0 = rho_0 ((dif w^2)/(dif p))_0 + 2 rho_0 v^2 n_i n_j ((dif e_(i j)^s)/(dif p))_0 $]

多种材料的速度压力导数（表 9.2 中前两项）列于表 9.3。岩石（Berea 砂岩）的值明显大于其余材料，表明非线性程度高，但岩石测量值分散很大（Winkler 与 Liu，1996）。

沿 1 方向传播、沿 2 方向极化的横向波速为 $v_(t 2) -= v_12$；沿 2 方向传播、沿 1 方向极化的纯横向模态速度 $v_21$ 由式（9.30）给出，于是

#eqn("9.33")[$ rho_0 v_21^2 - rho_0 v_12^2 = sigma_22^s - sigma_11^s $]

对无应力但各向异性的固体，$rho_0 v_12^2 = C_2121$、$rho_0 v_21^2 = C_1212$，因弹性模量对称性二者相同。差值式（9.33）依赖主应力，提供了区分应力诱导效应与固有材料各向异性效应的途径；例如单轴受力的各向同性材料并不表现得像横向各向同性固体。

#tab("9.2")[各向同性固体中纵波与横波波速的应力导数（$K = lambda + 2/3 mu$，$E = 2 mu(1 + nu)$，$nu = lambda/(2(lambda + mu))$）。]

#tab("9.3")[某些常见材料声速对压强的无量纲依赖关系。]

== 9.5 固体中的声束

具有明确传播方向的初始扰动的演化，可用类似于热黏性流体有限振幅声束的 Kuznetsov–Zabolotskaya–Khokhlov 方程的非线性抛物方程描述（3.9 节）。对各向同性固体中的纵向波（Zabolotskaya，1986b）及各向异性固体中的波已导出 KZK 型方程。在各向同性固体中，横向运动在二阶近似下无畸变；Zabolotskaya（1986b）计入四阶弹性系数，发现三次非线性产生三次谐波，与基波混合产生横向二次谐波；对线极化高斯束的计算表明二次谐波极化方向垂直于基波。

以各向同性固体中纵向波运动的最简情形说明 KZK 型方程的推导。采用 3.9 节流体声束阶次排序步骤的推广：引入延迟时间 $tau = t - a_1/c_l$ 与缩放变量 $overline(a)_1 = epsilon a_1$、$(overline(a)_2, overline(a)_3) = epsilon^(1/2)(a_2, a_3)$，其中 $epsilon << 1$ 为特征声马赫数。计入内能损失，设阻尼很小并按 $(eta, zeta, chi) = epsilon(overline(eta), overline(zeta), overline(chi))$ 缩放。设位移、速度与应力的形式为 $(U_1, u_1, P_11, P_22, P_33) = epsilon(overline(U)_1, overline(u)_1, overline(P)_11, overline(P)_22, overline(P)_33)$，$(U_i, u_i, P_(1 i), P_(i 1)) = epsilon^(3/2)(overline(U)_i, overline(u)_i, overline(P)_(1 i), overline(P)_(i 1))$（$i = 2, 3$），$(P_23, P_32) = epsilon^2(overline(P)_23, overline(P)_32)$。运动方程式（9.6）可写为拟一阶系统：

#eqn("9.34")[$ (partial U_i)/(partial t) = u_i $]

#eqn("9.35")[$ rho_0 (partial u_i)/(partial t) = (partial P_(i j))/(partial a_j) + (partial D_(i j))/(partial a_j) $]

#eqn("9.36")[$ (partial P_(i j))/(partial t) = (partial P_(i j))/(partial F_(k l)) (partial u_k)/(partial a_l) $]

代入缩放变量后式（9.34）简化为 $partial overline(U)_i/partial tau = overline(u)_i$；三个方向的力平衡等给出相应的 KZK 型抛物方程（含衍射、吸收与三次非线性项），用于描述固体有限振幅定向声束的演化。

== 参考文献

- Bland, D. R. (1969). Nonlinear Dynamic Elasticity (Blaisdell, Waltham, MA).
- Breazeale, M. A., and Philip, J. (1984). Determination of third-order elastic constants from ultrasonic harmonic generation measurements. In Physical Acoustics, Vol. 17 (Academic Press, New York).
- Cowin, S. C., and Mehrabadi, M. M. (1995). On the identification of material symmetry for anisotropic elastic materials. Proc. R. Soc. Lond. A 451, 479–493.
- Eringen, A. C., and Suhubi, E. S. (1974). Elastodynamics, Vol. I (Academic Press, New York).
- Goldberg, Z. A. (1961). Interaction of plane longitudinal and transverse elastic waves. Sov. Phys. Acoust. 6, 306–310.
- Hadamard, J. (1903). Leçons sur la propagation des ondes (Hermann, Paris).
- Jones, G. L., and Kobett, D. R. (1963). Interaction of elastic waves in an isotropic solid. J. Acoust. Soc. Am. 35, 5–10.
- Kolsky, H. (1963). Stress Waves in Solids (Dover, New York).
- Kostek, S., Sinha, B. K., and Norris, A. N. (1993). Third-order elastic constants for an inviscid fluid. J. Acoust. Soc. Am. 94, 3014–3017.
- Landau, L. D., and Lifshitz, E. M. (1986). Theory of Elasticity, 3rd ed. (Pergamon, New York).
- McCarthy, M. F. (1975). Singular surfaces and waves. In Continuum Physics, Vol. II (Academic Press, New York).
- Norris, A. N. (1991). Quadratic nonlinearity of transverse waves in isotropic solids. J. Acoust. Soc. Am. 90, 2192–2193.
- Pao, Y.-H., Sachse, W., and Fukuoka, H. (1984). Acoustoelasticity and ultrasonic measurements of residual stresses. In Physical Acoustics, Vol. 17 (Academic Press, New York).
- Polyakova, A. L. (1964). Nonlinear properties of solids. Sov. Phys. Acoust. 10, 243–253.
- Rollins, F. R., Taylor, L. H., and Todd, P. H. (1964). Interaction of ultrasonic waves in solid media. Phys. Rev. 136, A597–A601.
- Thurston, R. N. (1984). Waves in solids. In Mechanics of Solids, Vol. IV (Springer, Berlin).
- Thurston, R. N., and Brugger, K. (1964). Third-order elastic constants and the velocity of small amplitude elastic waves in homogeneously stressed media. Phys. Rev. 133, A1604–A1610.
- Thurston, R. N., and Shapiro, M. J. (1967). Interpretation of ultrasonic experiments on finite-amplitude waves. J. Acoust. Soc. Am. 41, 1112–1125.
- Toupin, R. A., and Bernstein, B. (1961). Sound waves in deformed perfectly elastic materials. Acoustoelastic effect. J. Acoust. Soc. Am. 33, 216–225.
- Truesdell, C., and Toupin, R. (1960). The classical field theories. In Handbuch der Physik, $V o l. I I I/1 (S p r i n g e r$, Berlin).
- Winkler, K. W., and Liu, X. (1996). Nonlinear acoustics of rocks. J. Acoust. Soc. Am. 100, 2655(A).
- Zabolotskaya, E. A. (1986b). Nonlinear propagation of beams in solids. Sov. Phys. Acoust. 32, 315–317.
- Zarembo, L. K., and Krasil'nikov, V. A. (1971). Nonlinear phenomena in the propagation of elastic waves in solids. Sov. Phys. Usp. 13, 778–797.

#openaccess[本章根据知识共享署名 4.0 国际许可协议（http://creativecommons.org/licenses/by/4.0/）的条款开放获取。]
