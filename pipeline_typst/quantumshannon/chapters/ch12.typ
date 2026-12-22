#import "../template.typ": *
== 第 12 章　量子熵不等式与可恢复性

上一章讨论的量子熵不等式是量子香农理论的核心，实际上也构成了一些重要物理原理的基础，例如不确定性原理（见第 11.9.3 节）。事实上，我们将使用这些熵不等式来证明本书后两部分中出现的每一个编码定理的逆部分。它们在量子香农理论和物理学其他领域中的重要性促使我们更详细地研究它们。在第 10 章中，我们深入探讨了许多经典熵不等式，并在此过程中建立了不等式饱和的必要与充分条件（第 10.7.1 节），同时也理解了熵不等式的近似饱和（第 10.8 节）。本章的目的是 对前一章中提出的所有量子熵不等式实施类似的程序。结果将是对量子相对熵单调性的证明（定理 11.8.1），并额外获得对该量子熵不等式饱和与近似饱和情况的理解。



=== 12.1　可恢复性定理



本章的主要定理可以非正式地概括如下：如果在一个量子通道作用后，两个量子态之间的量子相对熵的减少相对较小，那么就有可能执行一个恢复通道，从而可以完美地恢复一个量子态，同时近似地恢复另一个量子态。这可以解释为量化一个量子通道的作用可以被逆转的程度。在整个过程中，我们将$rho$、$sigma$和$cal(N)$按以下定义给出：


#thmbox("定义", "12.1.1", none)[ 设 $rho ∈ cal(D) \( cal(H) \)$ 并且设 $sigma ∈ cal(L) \( cal(H) \)$ 为半正定，使得 $"supp" \( rho \) subset.eq "supp" \( sigma \)$。设 $cal(N) : cal(L) \( cal(H) \) arrow.r cal(L) \( cal(H)' \)$ 为一个量子通道。 ]


定理的正式表述如下：


#thmbox("定理", "12.1.1", none)[ 给定 $rho$、$sigma$ 和 $cal(N)$，如定义 12.1.1 所示，存在一个恢复通道 $cal(R)_(sigma \, cal(N)) : cal(L) \( cal(H)' \) arrow.r cal(L) \( cal(H) \)$，仅依赖于 $sigma$ 和 $cal(N)$，使得 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$D \( rho bar.v.double sigma \) - D \( cal(N) \( rho \) bar.v.double cal(N) \( sigma \) \)$], [$gt.eq - log F \( rho \, \( cal(R)_(sigma \, cal(N)) compose cal(N) \) \( rho \) \) \, upright("and")$], text(size: 9.2pt)[(12.1)],
  [$\( cal(R)_(sigma \, cal(N)) compose cal(N) \) \( sigma \)$], [$= sigma .$], text(size: 9.2pt)[(12.2)]
)
]


]


鉴于量子保真度 $F$ 的取值在零和一之间，我们可以立即得出结论 
#eqn("12.3",[$ - log F \( rho \, \( cal(R)_(sigma \, cal(N)) compose cal(N) \) \( rho \) \) gt.eq 0 \, $])
，因此上述定理作为结果意味着量子相对熵的单调性（定理 11.8.1）。此外，满足（12.1）的恢复信道具有以下性质：它可以从 $cal(N) \( sigma \)$ 完美恢复 $sigma$（满足（12.2）），这一事实我们将在后文证明，这使得（12.1）中的不等式非平凡。

这里给出的定理 12.1.1 的证明依赖于复插值方法以及相对熵差的 Rényi 广义的概念。我们首先复习这一背景，然后再进行证明。定理 12.1.1 的一个结果是对上一章讨论的许多量子熵不等式提供物理上有意义的改进，例如强次可加性、量子相对熵的联合凸性以及条件量子熵的凹性。我们将在第 12.6 节中探讨这些结果。



=== 12.2　Schatten Norms and Complex Interpolation



这里给出的定理 12.1.1 的证明在我们深入之前需要一些数学背景。因此，我们首先定义 Schatten 范数及其若干性质。然后我们回顾一些复分析中的基本结果，这些结果引出一个称为 Stein–Hirschman 插值定理的复插值定理。



==== 12.2.1　Schatten 规范与对偶



这里给出的证明中的一个重要技术工具是算子$A$的Schatten $p$-范数#idxterm("阴影规范")，定义为
#eqn("12.4",[$ lr(bar.v.double A bar.v.double)_p ≡ ["Tr"{lr(|A|)^p}]^(1 \/ p) \, $])
，其中$A ∈ cal(L) \( cal(H) \)$、$\| A \| ≡ sqrt(A^dagger A)$和$p gt.eq 1$。我们已经研究了这种范数的两种特殊情况，当$p = 1$时是迹范数（第9.1.1节），当$p = 2$时是Hilbert–Schmidt范数（第9.6节）。沿着与命题9.1.1的证明相同的思路，可以证明$lr(bar.v.double A bar.v.double)_p$等于$A$的奇异值的$p$-范数。也就是说，如果$sigma_i \( A \)$是$A$的奇异值向量，那么
#eqn("12.5",[$ lr(bar.v.double A bar.v.double)_p = [∑_i sigma_i \( A \)^p]^(1 \/ p) . $])
。约定是将$lr(bar.v.double A bar.v.double)_oo$定义为$A$的最大奇异值，因为$lr(bar.v.double A bar.v.double)_p$在$p arrow.r oo$趋于极限时收敛于此。在定理12.1.1的证明中，我们反复使用$lr(bar.v.double A bar.v.double)_p$是酉不变的这一事实。 也就是说，$lr(bar.v.double A bar.v.double)_p$ 对线性等距变换是不变的，意思是 $lr(bar.v.double A bar.v.double)_p = lr(bar.v.double U A V^dagger bar.v.double)_p$，其中 $U \, V ∈ cal(L) \( cal(H) \, cal(H)' \)$ 是满足 $U^dagger U = I_(cal(H))$ 和 $V^dagger V = I_(cal(H))$ 的线性等距变换。等距不变性来源于（12.5），并且因为这些等距变换不会改变 $A$ 的奇异值。从这些范数中，可以定义与量子态和量子通道相关的信息度量，这里使用的主要度量被称为相对熵差的 Rényi 广义。

扩展柯西–施瓦兹不等式是一个重要的不等式，称为{Hölder inequality} 霍尔德不等式：
#eqn("12.6",[$ lr(|⟨A \, B⟩|) = lr(|"Tr"{ A^dagger B }|) lt.eq lr(bar.v.double A bar.v.double)_p lr(bar.v.double B bar.v.double)_q \, $])
 对 $p \, q ∈ [1 \, oo]$ 成立，使得 $1 / p + 1 / q = 1$ 和 $A \, B ∈ cal(L) \( cal(H) \)$。当 $p \, q ∈ [1 \, oo]$ 和 $1 / p + 1 / q = 1$ 时，$p$ 和 $q$ 称为彼此的霍尔德共轭。可以看到，通过选择 $p = q = 2$，柯西–施瓦兹是不等式的一个特例。观察在（12.6）中，如果 $A$ 和 $B$ 满足 $A^dagger = a lr(|B|)^(q \/ p) U^dagger$ 对某个常数 $a gt.eq 0$ 且 $U$ 是一个单位运算，使得 $B = U lr(|B|)$ 是 $B$ 的左极分解（见定理 A.0.1），则等号成立。霍尔德不等式及其充分等号条件足以使我们得出以下$p$范数在其霍尔德对偶 $q$-范数下的变分表达式：
#eqn("12.7",[$ lr(bar.v.double A bar.v.double)_p = max_(lr(bar.v.double B bar.v.double)_q lt.eq 1) "Tr"{ A^dagger B } . $])


这个表达式在计算中非常有用。


#exer("12.2.1")[ 证明 $lr(bar.v.double A B bar.v.double)_1 lt.eq lr(bar.v.double A bar.v.double)_p lr(bar.v.double B bar.v.double)_q$ 对于 $p \, q ∈ [1 \, oo]$ 成立，使得 $1 / p + 1 / q = 1$ 和 $A \, B ∈ cal(L) \( cal(H) \)$。 ]


在整个过程中，我们采用定义 3.3.1 的约定，并将 $f \( A \)$ 定义为对函数 $f$ 和正半定算子 $A$ 如下：$f \( A \) ≡ ∑_(i : lambda_i ∈ "Dom" \( f \)) f \( lambda_i \) \| i chevron.r chevron.l i \|$，其中 $A = ∑_i lambda_i \| i chevron.r chevron.l i \|$ 是 $A$ 的谱分解。我们将 $A$ 的支撑记作 $"supp" \( A \)$，并且我们记 $Pi_A$ 为到 $A$ 支撑的投影。



==== 12.2.2　复分析



我们现在回顾复分析中的一些概念。我们不会详细证明这些结果，而是旨在回忆它们，感兴趣的读者可以参考复分析相关书籍了解证明的细节。该发展的高潮是 Stein–Hirschman 复插值定理（定理 12.2.3）。

复值函数$f : bb(C) arrow.r bb(C)$在点$z_0 ∈ bb(C)$的导数按通常方式定义为
#eqn("12.8",[$ frac(d f \( z \), d z)\|_(z = z_0) = lim_(z arrow.r z_0) frac(f \( z \) - f \( z_0 \), z - z_0) . $])
。 为了这个极限存在，它必须对于在复平面上接近$z_0$的所有可能方向都是相同的，这一要求划分了实函数可微性与复函数可微性之间的实质性区别。复可微性与#idxterm("全纯函数")实可微性共享若干性质：它是线性的，并遵守乘法法则、除法法则和链式法则。如果$f$在开集$U$的每一点$z_0$都复可微，则我们说$f$在$U$上是_全纯的_。

There is a connection between real differentiability and complex #idxterm("柯西-黎曼方程") differentiability, given by the Cauchy–Riemann equations. Let $f \( x + i y \) = u \( x \, y \) + i v \( x \, y \)$ where $x \, y ∈ bb(R)$ and $u \, v : bb(R) arrow.r bb(R)$. If $f$ is holomorphic, then $u$ and $v$ have first partial derivatives with respect to $x$ and $y$ and satisfy the Cauchy–Riemann equations:
#eqn("12.9",[$ frac(partial u, partial x) = frac(partial v, partial y) \, frac(partial u, partial y) = - frac(partial v, partial x) . $])
 The converse is not always true. However, if the first partial derivatives of $u$ and $v$ are continuous and satisfy the Cauchy–Riemann equations, then $f$ is holomorphic. An important holomorphic function for our purposes is given in the following exercise:


#exer("12.2.2")[ 请核实$f \( z \) = a^z = e^([ln a] z)$， 其中 $a > 0$ 和 $z ∈ bb(C)$ 是 在 中处的全纯函数 复杂平面。（提示：使用那个$e^z = e^x [cos \( y \) + i sin \( y \)]$ 对 $z = x + i y$ 和 $x \, y ∈ bb(R)$ 的解释。） ]


全纯函数具有良好的封闭性。也就是说，全纯函数的和、积以及复合函数在复变微分是线性的并且满足乘法、除法和链式法则的情况下，也都是全纯的。注意，两个全纯函数的商在分母不为零的地方也是全纯的。

最大模原理 #idxterm("最大模原理") 是全纯函数所遵循的一个重要原理。形式上，它表述如下：设 $f : bb(C) arrow.r bb(C)$ 是在 $bb(C)$ 的某个连通、有界开子集 $U$ 上的全纯函数。如果 $z_0 ∈ U$ 满足 $lr(|f \( z_0 \)|) gt.eq lr(|f \( z \)|)$ 对于 $z_0$ 的邻域中的所有 $z$，那么函数 $f$ 在 $U$ 上是常数。由此可以得出一个结论：如果 $f$ 在 $bb(C)$ 的一个有界、连通、开子集 $U$ 上不是常数，那么它的最大值出现在 $U$ 的边界上。

最大模原理在$bb(C)$中对无界条带有一个扩展，我们称之为_条带上的最大模原理_。设$S$表示$bb(C)$中的标准条带，$overline(S)$为其闭包，$partial overline(S)$为其边界：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$S$], [$≡ {z ∈ bb(C) : 0 < "Re"{ z } < 1} \,$], text(size: 9.2pt)[(12.10)],
  [$overline(S)$], [$≡ {z ∈ bb(C) : 0 lt.eq "Re"{ z } lt.eq 1} \,$], text(size: 9.2pt)[(12.11)],
  [$partial overline(S)$], [$≡ {z ∈ bb(C) : "Re"{ z } = 0 or "Re"{ z } = 1} .$], text(size: 9.2pt)[(12.12)]
)
]
 设$f : overline(S) arrow.r bb(C)$在$overline(S)$上有界，在$S$上全纯，并且在$partial overline(S)$上连续。则$lr(|f|)$的上确界在$partial overline(S)$上取得。也就是说，$sup_(z ∈ overline(S)) lr(|f \( z \)|) = sup_(z ∈ partial overline(S)) lr(|f \( z \)|)$。

The maximum modulus principle on a strip implies a result known as the #idxterm("哈达玛三线定理") Hadamard three-lines theorem:


#thmbox("定理", "12.2.1", [Hadamard 三线定理])[设 $f : overline(S) arrow.r bb(C)$ 是一个在 $overline(S)$ 上有界、在 $S$ 上全纯且在边界 $partial overline(S)$ 上连续的函数。设 $theta ∈ (0 \, 1)$ 和 $M \( theta \) ≡ sup_(t ∈ bb(R)) lr(|f \( theta + i t \)|)$。 那么 $ln M \( theta \)$ 在 $[0 \, 1]$ 上是一个凸函数，这意味着 
#eqn("12.13",[$ ln M \( theta \) lt.eq (1 - theta) ln M \( 0 \) + theta ln M \( 1 \) . $])


]


Hirschman 提出了对 Hadamard 三线定理的一个加强版本，实际上它也蕴含了 Hadamard 三线定理：


#thmbox("定理", "12.2.2", [Hirschman])[#idxterm("赫希曼定理") 设$f \( z \) : overline(S) arrow.r bb(C)$是一个在$overline(S)$上有界、在$S$上全纯且在边界$partial overline(S)$上连续的函数。则对于$theta ∈ \( 0 \, 1 \)$，下列界成立
#eqn("12.14",[$ ln lr(|f \( theta \)|) lt.eq integral_(- oo)^oo d t (alpha_theta \( t \) ln [lr(|f \( i t \)|)^(1 - theta)] + beta_theta \( t \) ln [lr(|f \( 1 + i t \)|)^theta]) \, $])
，其中
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$alpha_theta \( t \)$], [$≡ frac(sin \( pi theta \), 2 \( 1 - theta \) [cosh \( pi t \) - cos \( pi theta \)]) \,$], text(size: 9.2pt)[(12.15)],
  [$beta_theta \( t \)$], [$≡ frac(sin \( pi theta \), 2 theta [cosh \( pi t \) + cos \( pi theta \)]) .$], text(size: 9.2pt)[(12.16)]
)
]


]


对于固定的$theta ∈ \( 0 \, 1 \)$，我们有$alpha_theta \( t \) \, beta_theta \( t \) gt.eq 0$适用于所有$t ∈ bb(R)$和
#eqn("12.17",[$ integral_(- oo)^oo d t alpha_theta \( t \) = integral_(- oo)^oo d t beta_theta \( t \) = 1 \, $])
（参见，例如，Grafakos（2008，练习 1.3.8）），因此$alpha_theta \( t \)$和$beta_theta \( t \)$可以被解释为概率密度函数。此外，我们有
#eqn("12.18",[$ lim_(theta arrow.br 0) beta_theta \( t \) = pi / 2 [cosh \( pi t \) + 1]^(- 1) ≡ beta_0 \( t \) \, $])
，其中$beta_0$也是$bb(R)$上的概率密度函数。通过这些观察，我们可以看到，Hirschman 定理推导出 Hadamard 三线定理，因为期望值永远不会超过上确界。



==== 12.2.3　Schatten 范数的复插值



我们可以将上述大部分发展扩展到算子值函数，这对于证明定理 12.1.1 是必要的。设 $G : bb(C) arrow.r cal(L) \( cal(H) \)$ 为一个算子值函数。#idxterm("全纯函数！算子值")我们说 $G \( z \)$ 是全纯的 如果每个将 $z$ 映射到矩阵条目的函数都是全纯的。为了接下来的目的，我们感兴趣的是形式为 $A^z$ 的算子值函数，其中 $A$ 是一个半正定算子。在这种情况下，我们采用定义 3.3.1 中的约定，并取 $A^z = ∑_(i : lambda_i eq.not 0) lambda_i^z \| i chevron.r chevron.l i \|$，其中 $A = ∑_i lambda_i \| i chevron.r chevron.l i \|$ 是 $A$ 的特征分解，且对所有 $i$ 有 $lambda_i gt.eq 0$。结合习题 12.2.2 的结果以及上述提到的全纯函数的闭包性质，我们可以得出结论，如果 $A$ 是半正定的，那么 $A^z$ 是全纯的。

我们现在可以建立一个适用于算子值函数的 Hirschman 定理版本，并允许对它们的 Schatten 范数进行界定。这是我们建立定理 12.1.1 所需的主要技术工具之一。


#thmbox("定理", "12.2.3", [Stein–Hirschman])[ #idxterm("斯坦因--赫希曼插值定理")设 $G : overline(S) arrow.r L \( cal(H) \)$ 为一个算子值函数，它在 $overline(S)$ 上有界，在 $S$ 上全纯，并且在边界 $partial overline(S)$ 上连续。设 $theta ∈ \( 0 \, 1 \)$ 并通过
#eqn("12.19",[$ 1 / p_theta = frac(1 - theta, p_0) + theta / p_1 \, $])
 定义 $p_theta$，其中 $p_0 \, p_1 ∈ [1 \, oo]$。则以下不等式成立
#eqn("12.20",[$ ln lr(bar.v.double G \( theta \) bar.v.double)_(p_theta) lt.eq integral_(- oo)^oo d t (alpha_theta \( t \) ln [lr(bar.v.double G \( i t \) bar.v.double)_(p_0)^(1 - theta)] + beta_theta \( t \) ln [lr(bar.v.double G \( 1 + i t \) bar.v.double)_(p_1)^theta]) \, $])
，其中 $alpha_theta \( t \)$ 和 $beta_theta \( t \)$ 在（12.15）–（12.16）中定义。 ]



#proofblock[对于固定的 $theta ∈ \( 0 \, 1 \)$，令 $q_theta$ 为 $p_theta$ 的 Hölder 共轭，由 
#eqn("12.21",[$ 1 / p_theta + 1 / q_theta = 1 . $])
 定义。类似地，令 $q_0$ 和 $q_1$ 分别为 $p_0$ 和 $p_1$ 的 Hölder 共轭。根据 Hölder 不等式的充分相等条件，我们可以找到一个算子 $X$ 使得 $lr(bar.v.double X bar.v.double)_(q_theta) = 1$ 和 $"Tr"{ X G \( theta \) } = lr(bar.v.double G \( theta \) bar.v.double)_(p_theta)$ 成立。我们可以将 $X$ 的奇异值分解写成 $X = U D^(1 \/ q_theta) V$ 的形式（意味着 $"Tr"{ D } = 1$）。对于 $z ∈ S$，定义 
#eqn("12.22",[$ X \( z \) ≡ U D^(frac(1 - z, q_0) + z / q_1) V . $])
。因此，$X \( z \)$ 在 $overline(S)$ 上是有界的，在 $S$ 上是全纯的，并且在边界 $partial overline(S)$ 上是连续的。同时，注意 $X \( theta \) = X$。那么下列函数满足应用定理 12.2.2 所需的条件：
#eqn("12.23",[$ g \( z \) ≡ "Tr"{ X \( z \) G \( z \) } . $])
。事实上，我们有 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$ln lr(bar.v.double G \( theta \) bar.v.double)_(p_theta)$], [$= ln lr(|g \( theta \)|)$], text(size: 9.2pt)[(12.24)],
  [$$], [$lt.eq integral_(- oo)^oo d t (alpha_theta \( t \) ln [lr(|g \( i t \)|)^(1 - theta)] + beta_theta \( t \) ln [lr(|g \( 1 + i t \)|)^theta]) .$], text(size: 9.2pt)[(12.25)]
)
]
。现在，应用 Hölder 不等式及 $lr(bar.v.double X \( i t \) bar.v.double)_(q_0) = 1 = lr(bar.v.double X \( 1 + i t \) bar.v.double)_(q_1)$ 这些事实，我们得到 
#eqn("12.26",[$ lr(|g \( i t \)|) = lr(|"Tr"{ X \( i t \) G \( i t \) }|) lt.eq lr(bar.v.double X \( i t \) bar.v.double)_(q_0) lr(bar.v.double G \( i t \) bar.v.double)_(p_0) = lr(bar.v.double G \( i t \) bar.v.double)_(p_0) \, $])
 和 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$lr(|g \( 1 + i t \)|)$], [$= lr(|"Tr"{ X \( 1 + i t \) G \( 1 + i t \) }|)$], text(size: 9.2pt)[(12.27)],
  [$$], [$lt.eq lr(bar.v.double X \( 1 + i t \) bar.v.double)_(q_1) lr(bar.v.double G \( 1 + i t \) bar.v.double)_(p_1)$], text(size: 9.2pt)[(12.28)],
  [$$], [$= lr(bar.v.double G \( 1 + i t \) bar.v.double)_(p_1) .$], text(size: 9.2pt)[(12.29)]
)
]
。 利用这些不等式从上方界定（12.25），就得到了（12.20）。]


上面的定理被称为复插值定理，因为它允许我们根据可能可用的其他范数来获得“中间”范数的估计。此外，我们是通过由$G \( z \)$给出的全纯算子族进行插值的。



=== 12.3　Petz恢复映射

 #idxterm("Petz 恢复地图")出现在定理12.1.1下界中的通道$$有一个明确的形式，并且是由一种被称为Petz恢复映射的映射构造的，我们定义如下：


#thmbox("定义", "12.3.1", none)[ 设 $sigma ∈ cal(L) \( cal(H) \)$ 为半正定，且设 $cal(N) : cal(L) \( cal(H) \) arrow.r cal(L) \( cal(H)' \)$ 为一个量子通道。Petz 恢复映射 $cal(P)_(sigma \, cal(N)) : cal(L) \( cal(H)' \) arrow.r cal(L) \( cal(H) \)$ 是一个完全正的、迹不增的线性映射，对 $Q ∈ cal(L) \( cal(H)' \)$ 的定义如下：
#eqn("12.30",[$ cal(P)_(sigma \, cal(N)) (Q) ≡ sigma^(1 \/ 2) cal(N)^dagger ([cal(N) \( sigma \)]^(- 1 \/ 2) Q [cal(N) \( sigma \)]^(- 1 \/ 2)) sigma^(1 \/ 2) . $])


]


Petz 恢复映射 $cal(P)_(sigma \, cal(N))$ 是线性的，并且它是完全正的，因为它等于三个完全正映射的串联：$Q arrow.r [cal(N) \( sigma \)]^(- 1 \/ 2) Q [cal(N) \( sigma \)]^(- 1 \/ 2)$、$Q arrow.r cal(N)^dagger \( Q \)$ 和 $M arrow.r sigma^(1 \/ 2) M sigma^(1 \/ 2)$ 对 $M ∈ cal(L) \( cal(H) \)$。它是迹不增加的，因为对正半定的 $Q$，以下成立：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Tr"{ cal(P)_(sigma \, cal(N)) (Q) }$], [$= "Tr"{sigma cal(N)^dagger ([cal(N) \( sigma \)]^(- 1 \/ 2) Q [cal(N) \( sigma \)]^(- 1 \/ 2))}$], text(size: 9.2pt)[(12.31)],
  [$$], [$= "Tr"{cal(N) \( sigma \) [cal(N) \( sigma \)]^(- 1 \/ 2) Q [cal(N) \( sigma \)]^(- 1 \/ 2)}$], text(size: 9.2pt)[(12.32)],
  [$$], [$= "Tr"{ Pi_(cal(N) \( sigma \)) Q } lt.eq "Tr"{ Q } .$], text(size: 9.2pt)[(12.33)]
)
]


Petz 恢复映射的一个重要特殊情况发生在 $sigma$ 和 $cal(N)$ 实质上是经典的情况下。也就是说，假设 $cal(N)$ 是一个从经典到经典的信道，其 Kraus 算子为 ${ sqrt(N \( y \| x \)) \| y chevron.r chevron.l x \| }$（参见第 4.6.4 节），其中 $N \( y \| x \)$ 是一个条件概率分布。进一步假设 $sigma = ∑_x q \( x \) \| x chevron.r chevron.l x \|$，且 $q \( x \) gt.eq 0$ 对所有 $x$ 成立。在这种情况下，可以检验到 Petz 恢复映射是一个从经典到经典的信道，其 Kraus 算子为 ${ sqrt(R \( x \| y \)) \| x chevron.r chevron.l y \| }$，其中 $R \( x \| y \)$ 是由贝叶斯定理给出的条件概率分布，满足 
#eqn("12.34",[$ R \( x \| y \) \( N q \) \( y \) = N \( y \| x \) q \( x \) \, $])
 对所有 $x$ 和 $y$ 成立，其中 $\( N q \) \( y \) = ∑_x N \( y \| x \) q \( x \)$。我们将此计算的详细过程留作读者练习，并指出该恢复信道出现在经典相对熵单调性细化中，来自定理 10.8.4。

我们还可以以以下方式定义一个部分等距映射 $cal(U)_(sigma \, t)$：
#eqn("12.35",[$ cal(U)_(sigma \, t) \( M \) ≡ sigma^(i t) M sigma^(- i t) . $])
 由于 $sigma^(i t) sigma^(- i t) = Pi_sigma$，我们可以得出结论 
#eqn("12.36",[$ cal(U)_(sigma \, t) \( sigma \) = sigma \, $])
， 因此当输入 $sigma$ 时，这个等距映射不会产生任何影响。在 $sigma$ 为正定的情况下，$cal(U)_(sigma \, t)$ 是一个酉通道。然后我们可以定义一个旋转或“旋转” Petz 映射，它在构造满足定理 12.1.1 下界的恢复通道中起着重要作用。


#thmbox("定义", "12.3.2", [旋转Petz映射])[设$sigma ∈ cal(L) \( cal(H) \)$为半正定，且设$cal(N) : cal(L) \( cal(H) \) arrow.r cal(L) \( cal(H)' \)$为量子通道。  #idxterm("Petz 恢复地图！已旋转")旋转Petz映射对$Q ∈ cal(L) \( cal(H)' \)$定义如下：
#eqn("12.37",[$ cal(R)_(sigma \, cal(N))^t (Q) ≡ \( cal(U)_(sigma \, - t) compose cal(P)_(sigma \, cal(N)) compose cal(U)_(cal(N) \( sigma \) \, t) \) \( Q \) . $])


]



#thmbox("命题", "12.3.1", [完美恢复])[ 设 $sigma ∈ cal(L) \( cal(H) \)$ 为半正定，设 $cal(N) : cal(L) \( cal(H) \) arrow.r cal(L) \( cal(H)' \)$ 为量子通道。旋转的 Petz 映射 $cal(R)_(sigma \, cal(N))^t$ 可以从 $cal(N) \( sigma \)$ 完美恢复 $sigma$:
#eqn("12.38",[$ cal(R)_(sigma \, cal(N))^t \( cal(N) \( sigma \) \) = sigma . $])


]



#proofblock[考虑到
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$cal(P)_(sigma \, cal(N)) \( cal(N) \( sigma \) \)$], [$= sigma^(1 \/ 2) cal(N)^dagger ([cal(N) \( sigma \)]^(- 1 \/ 2) cal(N) \( sigma \) [cal(N) \( sigma \)]^(- 1 \/ 2)) sigma^(1 \/ 2)$], text(size: 9.2pt)[(12.39)],
  [$$], [$= sigma^(1 \/ 2) cal(N)^dagger \( Pi_(cal(N) \( sigma \)) \) sigma^(1 \/ 2)$], text(size: 9.2pt)[(12.40)],
  [$$], [$lt.eq sigma^(1 \/ 2) cal(N)^dagger \( I \) sigma^(1 \/ 2) = sigma^(1 \/ 2) I sigma^(1 \/ 2) = sigma .$], text(size: 9.2pt)[(12.41)]
)
]
 该不等式成立是因为$Pi_(cal(N) \( sigma \)) lt.eq I$且$cal(N)^dagger$是一个完全正映射。倒数第二个等式成立是因为伴随算子是幺算子的。

现在我们证明另一个算子不等式 $cal(P)_(sigma \, cal(N)) \( cal(N) \( sigma \) \) gt.eq sigma$，这将使我们能够得出 $cal(P)_(sigma \, cal(N)) \( cal(N) \( sigma \) \) = sigma$。令 $U : cal(H) arrow.r cal(H)' ⊗ cal(H)_E$ 为通道 $cal(N)$ 的一个等距扩展。从引理 A.0.4，我们知道 $"supp"(U sigma U^dagger) subset.eq "supp"(cal(N) \( sigma \) ⊗ I_E)$，这意味着 $Pi_(U sigma U^dagger) lt.eq Pi_(cal(N) \( sigma \) ⊗ I_E) = Pi_(cal(N) \( sigma \)) ⊗ I_E$。然后对于任意向量 $\| psi chevron.r ∈ cal(H)$，我们有 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$chevron.l psi \| Pi_sigma \| psi chevron.r$], [$= chevron.l psi \| U^dagger Pi_(U sigma U^dagger) U \| psi chevron.r$], text(size: 9.2pt)[(12.42)],
  [$$], [$lt.eq chevron.l psi \| U^dagger (Pi_(cal(N) \( sigma \)) ⊗ I_E) U \| psi chevron.r$], text(size: 9.2pt)[(12.43)],
  [$$], [$= "Tr"{ U \| psi chevron.r chevron.l psi \| U^dagger (Pi_(cal(N) \( sigma \)) ⊗ I_E) }$], text(size: 9.2pt)[(12.44)],
  [$$], [$= "Tr"{ cal(N) \( \| psi chevron.r chevron.l psi \| \) Pi_(cal(N) \( sigma \)) }$], text(size: 9.2pt)[(12.45)],
  [$$], [$= "Tr"{ \| psi chevron.r chevron.l psi \| cal(N)^dagger \( Pi_(cal(N) \( sigma \)) \) }$], text(size: 9.2pt)[(12.46)],
  [$$], [$= chevron.l psi \| cal(N)^dagger \( Pi_(cal(N) \( sigma \)) \) \| psi chevron.r .$], text(size: 9.2pt)[(12.47)]
)
]
。由于 $\| psi chevron.r$ 是任意的，这就确立了 $Pi_sigma lt.eq cal(N)^dagger \( Pi_(cal(N) \( sigma \)) \)$。然后我们可以使用这个算子不等式来看 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$cal(P)_(sigma \, cal(N)) \( cal(N) \( sigma \) \)$], [$= sigma^(1 \/ 2) cal(N)^dagger \( Pi_(cal(N) \( sigma \)) \) sigma^(1 \/ 2)$], text(size: 9.2pt)[(12.48)],
  [$$], [$gt.eq sigma^(1 \/ 2) Pi_sigma sigma^(1 \/ 2) = sigma .$], text(size: 9.2pt)[(12.49)]
)
]
。最后，我们可以得出 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$cal(R)_(sigma \, cal(N))^t \( cal(N) \( sigma \) \)$], [$= \( cal(U)_(sigma \, - t) compose cal(P)_(sigma \, cal(N)) compose cal(U)_(cal(N) \( sigma \) \, t) \) \( cal(N) \( sigma \) \)$], text(size: 9.2pt)[(12.50)],
  [$$], [$= \( cal(U)_(sigma \, - t) compose cal(P)_(sigma \, cal(N)) \) \( cal(N) \( sigma \) \)$], text(size: 9.2pt)[(12.51)],
  [$$], [$= cal(U)_(sigma \, - t) \( sigma \) = sigma \,$], text(size: 9.2pt)[(12.52)]
)
]
，其中第二个和最后一个等号来自（12.36）。]



#exer("12.3.1")[ 验证旋转后的 Petz 映射是否满足 关注：
#eqn("12.53",[$ "Tr"{ cal(R)_(sigma \, cal(N))^t \( Q \) } = "Tr"{ Pi_(cal(N) \( sigma \)) Q } lt.eq "Tr"{ Q } \, $])
 对于正半定定 $Q ∈ cal(L) \( cal(H)' \)$，其中 意味着它是迹不递增的。 ]



#exer("12.3.2")[ 设 $omega$ 为半正定，并且设 $⟨A \, B⟩_omega ≡ "Tr"{ A^dagger omega^(1 \/ 2) B omega^(1 \/ 2) }$。 Petz 回收映射的伴随（关于希尔伯特–施密特内积）等于 
#eqn("12.54",[$ cal(P)_(sigma \, cal(N))^dagger \( M \) = [cal(N) \( sigma \)]^(- 1 \/ 2) cal(N) (sigma^(1 \/ 2) M sigma^(1 \/ 2)) [cal(N) \( sigma \)]^(- 1 \/ 2) \, $])
， 其中 $M ∈ cal(L) \( cal(H) \)$。证明 $cal(P)_(sigma \, cal(N))^dagger$ 是唯一的线性映射，其定义域为 $"supp" \( sigma \)$，值域为 $"supp" \( cal(N) \( sigma \) \)$，满足如下对所有 $M ∈ cal(L) \( cal(H) \)$ 和 $Q ∈ cal(L) \( cal(H)' \)$ 成立：
#eqn("12.55",[$ ⟨M \, cal(N)^dagger \( Q \)⟩_sigma = ⟨cal(P)_(sigma \, cal(N))^dagger \( M \) \, Q⟩_(cal(N) \( sigma \)) . $])
 (提示：考虑选择 $M = \| i chevron.r chevron.l j \|$ 和 $Q = \| k chevron.r chevron.l l \|$。) ]




=== 12.4　Rényi 信息度量



鉴于 $rho$、$sigma$ 和 $cal(N)$ 如定义 12.1.1 所示， {Rényi 相对熵差的推广} 我们定义一个 Rényi 信息量 $tilde(Delta)_alpha$，称为相对熵差的 Rényi 推广：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$tilde(Delta)_alpha \( rho \, sigma \, cal(N) \)$], [$≡ frac(1, alpha - 1) ln tilde(Q)_alpha \( rho \, sigma \, cal(N) \) \,$], text(size: 9.2pt)[(12.56)],
  [$tilde(Q)_alpha \( rho \, sigma \, cal(N) \)$], [$≡ lr(bar.v.double ([cal(N) \( rho \)]^(frac(1 - alpha, 2 alpha)) [cal(N) \( sigma \)]^(frac(alpha - 1, 2 alpha)) ⊗ I_E) U sigma^(frac(1 - alpha, 2 alpha)) rho^(1 \/ 2) bar.v.double)_(2 alpha)^(2 alpha) \,$], text(size: 9.2pt)[(12.57)]
)
]
 其中 $alpha ∈ \( 0 \, 1 \) ∪ \( 1 \, oo \)$ 和 $U : cal(H) arrow.r cal(H)' ⊗ cal(H)_E$ 是通道 $cal(N)$ 的等距扩展。也就是说，$U$ 是一个线性等距映射，满足 $"Tr"_E { U \( dot.op \) U^dagger } = cal(N) \( dot.op \)$ 和 $U^dagger U = I_(cal(H))$。回想所有通道的等距扩展都是通过作用于环境系统 $E$ 的等距映射相关，因此（12.56）中的定义在任何此类选择下都是不变的。回想命题 5.2.1 中指出，一个通道的伴随 $cal(N)^dagger$ 是通过等距扩展 $U$ 定义的，形式为 $cal(N)^dagger \( dot.op \) = U^dagger (\( dot.op \) ⊗ I_E) U$。

以下引理是我们说 $tilde(Delta)_alpha \( rho \, sigma \, cal(N) \)$ 是相对熵差的 Rényi 推广的主要原因之一。


#thmbox("引理", "12.4.1", none)[ 以下极限对于 $rho$、$sigma$ 和 $cal(N)$ 成立，如定义 12.1.1 所给: 
#eqn("12.58",[$ frac(1, ln 2) lim_(alpha arrow.r 1) tilde(Delta)_alpha \( rho \, sigma \, cal(N) \) = D \( rho bar.v.double sigma \) - D \( cal(N) \( rho \) bar.v.double cal(N) \( sigma \) \) . $])


]



#proofblock[令 $Pi_omega$ 表示对 $omega$ 支集的投影。由条件 $"supp" \( rho \) subset.eq "supp" \( sigma \)$，可得 $"supp" \( cal(N) \( rho \) \) subset.eq "supp"(cal(N) \( sigma \))$（参见引理 A.0.5）。于是我们可以得出 
#eqn("12.59",[$ Pi_sigma Pi_rho = Pi_rho \, Pi_(cal(N) \( rho \)) Pi_(cal(N) \( sigma \)) = Pi_(cal(N) \( rho \)) . $])
 我们还知道 $"supp" \( U rho U^dagger \) subset.eq "supp"(cal(N) \( rho \) ⊗ I_E)$（参见引理 A.0.4），因此 
#eqn("12.60",[$ (Pi_(cal(N) \( rho \)) ⊗ I_E) Pi_(U rho U^dagger) = Pi_(U rho U^dagger) . $])
 当 $alpha = 1$ 时，依据上述事实我们得到 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$tilde(Q)_1 \( rho \, sigma \, cal(N) \)$], [$= lr(bar.v.double (Pi_(cal(N) \( rho \)) Pi_(cal(N) \( sigma \)) ⊗ I_E) U Pi_sigma rho^(1 \/ 2) bar.v.double)_2^2$], text(size: 9.2pt)[(12.61)],
  [$$], [$= lr(bar.v.double (Pi_(cal(N) \( rho \)) ⊗ I_E) U Pi_rho rho^(1 \/ 2) bar.v.double)_2^2$], text(size: 9.2pt)[(12.62)],
  [$$], [$= lr(bar.v.double (Pi_(cal(N) \( rho \)) ⊗ I_E) Pi_(U rho U^dagger) U rho^(1 \/ 2) bar.v.double)_2^2$], text(size: 9.2pt)[(12.63)],
  [$$], [$= lr(bar.v.double Pi_(U rho U^dagger) U rho^(1 \/ 2) bar.v.double)_2^2 = lr(bar.v.double rho^(1 \/ 2) bar.v.double)_2^2 = 1 .$], text(size: 9.2pt)[(12.64)]
)
]
 因此根据导数的定义，这意味着 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$lim_(alpha arrow.r 1) tilde(Delta)_alpha \( rho \, sigma \, cal(N) \)$], [$= lim_(alpha arrow.r 1) frac(ln tilde(Q)_alpha \( rho \, sigma \, cal(N) \) - ln tilde(Q)_1 \( rho \, sigma \, cal(N) \), alpha - 1)$], text(size: 9.2pt)[(12.65)],
  [$$], [$= frac(d, d alpha) [ln tilde(Q)_alpha \( rho \, sigma \, cal(N) \)]\|_(alpha = 1)$], text(size: 9.2pt)[(12.66)],
  [$$], [$= frac(1, tilde(Q)_1 \( rho \, sigma \, cal(N) \)) frac(d, d alpha) [tilde(Q)_alpha \( rho \, sigma \, cal(N) \)]\|_(alpha = 1)$], text(size: 9.2pt)[(12.67)],
  [$$], [$= frac(d, d alpha) [tilde(Q)_alpha \( rho \, sigma \, cal(N) \)]\|_(alpha = 1) .$], text(size: 9.2pt)[(12.68)]
)
]
 令 $alpha' ≡ frac(alpha - 1, alpha)$。现在考虑 
#eqn("12.69",[$ tilde(Q)_alpha \( rho \, sigma \, cal(N) \) = "Tr"{[rho^(1 \/ 2) sigma^(- alpha' \/ 2) cal(N)^dagger (cal(N) \( sigma \)^(alpha' \/ 2) cal(N) \( rho \)^(- alpha') cal(N) \( sigma \)^(alpha' \/ 2)) sigma^(- alpha' \/ 2) rho^(1 \/ 2)]^alpha} . $])
 定义函数 
#eqn("12.70",[$ tilde(Q)_(alpha \, beta) \( rho \, sigma \, cal(N) \) ≡ "Tr"{[rho^(1 \/ 2) sigma^(- alpha' \/ 2) cal(N)^dagger (cal(N) \( sigma \)^(alpha' \/ 2) cal(N) \( rho \)^(- alpha') cal(N) \( sigma \)^(alpha' \/ 2)) sigma^(- alpha' \/ 2) rho^(1 \/ 2)]^beta} \, $])
 并考虑 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$frac(d, d alpha) [tilde(Q)_alpha \( rho \, sigma \, cal(N) \)]\|_(alpha = 1)$], [$= frac(d, d alpha) tilde(Q)_(alpha \, alpha) \( rho \, sigma \, cal(N) \)\|_(alpha = 1)$], text(size: 9.2pt)[(12.71)],
  [$$], [$= frac(d, d alpha) tilde(Q)_(alpha \, 1) \( rho \, sigma \, cal(N) \)\|_(alpha = 1) + frac(d, d beta) tilde(Q)_(1 \, beta) \( rho \, sigma \, cal(N) \)\|_(beta = 1) .$], text(size: 9.2pt)[(12.72)]
)
]
 我们首先计算 $tilde(Q)_(1 \, beta) \( rho \, sigma \, cal(N) \)$ 如下：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$tilde(Q)_(1 \, beta) \( rho \, sigma \, cal(N) \)$], [$= "Tr"{[rho^(1 \/ 2) Pi_sigma cal(N)^dagger \( Pi_(cal(N) \( sigma \)) Pi_(cal(N) \( rho \)) Pi_(cal(N) \( sigma \)) \) Pi_sigma rho^(1 \/ 2)]^beta}$], text(size: 9.2pt)[(12.73)],
  [$$], [$= "Tr"{[rho^(1 \/ 2) cal(N)^dagger \( Pi_(cal(N) \( rho \)) \) rho^(1 \/ 2)]^beta}$], text(size: 9.2pt)[(12.74)],
  [$$], [$= "Tr"{[rho^(1 \/ 2) U^dagger (Pi_(cal(N) \( rho \)) ⊗ I_E) U rho^(1 \/ 2)]^beta}$], text(size: 9.2pt)[(12.75)],
  [$$], [$= "Tr"{[(Pi_(cal(N) \( rho \)) ⊗ I_E) U rho U^dagger (Pi_(cal(N) \( rho \)) ⊗ I_E)]^beta}$], text(size: 9.2pt)[(12.76)],
  [$$], [$= "Tr"{[U rho U^dagger]^beta} = "Tr"{rho^beta} .$], text(size: 9.2pt)[(12.77)]
)
]
 因此 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$frac(d, d beta) tilde(Q)_(1 \, beta) \( rho \, sigma \, cal(N) \)\|_(beta = 1)$], [$= frac(d, d beta) "Tr"{rho^beta}\|_(beta = 1) = "Tr"{rho^beta ln rho}\|_(beta = 1)$], text(size: 9.2pt)[(12.78)],
  [$$], [$= "Tr"{rho ln rho} .$], text(size: 9.2pt)[(12.79)]
)
]
 现在我们转向另一个项 $frac(d, d alpha) tilde(Q)_(alpha \, 1) \( rho \, sigma \, cal(N) \)$。首先考虑 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$frac(d, d alpha) (- alpha')$], [$= frac(d, d alpha) (frac(1 - alpha, alpha)) = frac(d, d alpha) (1 / alpha - 1) = - 1 / alpha^2 \,$], text(size: 9.2pt)[(12.80)],
  [$tilde(Q)_(alpha \, 1) \( rho \, sigma \, cal(N) \)$], [$= "Tr"{rho sigma^(- alpha' \/ 2) cal(N)^dagger (cal(N) \( sigma \)^(alpha' \/ 2) cal(N) \( rho \)^(- alpha') cal(N) \( sigma \)^(alpha' \/ 2)) sigma^(- alpha' \/ 2)} .$], text(size: 9.2pt)[(12.81)]
)
]
 现在我们证明 $frac(d, d alpha) tilde(Q)_(alpha \, 1) \( rho \, sigma \, cal(N) \)$ 等于 
#eqmulti("12.82",[$ frac(d, d alpha) "Tr"{rho sigma^(- alpha' \/ 2) cal(N)^dagger (cal(N) \( sigma \)^(alpha' \/ 2) cal(N) \( rho \)^(- alpha') cal(N) \( sigma \)^(alpha' \/ 2)) sigma^(- alpha' \/ 2)}\
= "Tr"{rho [frac(d, d alpha) sigma^(- alpha' \/ 2)] cal(N)^dagger (cal(N) \( sigma \)^(alpha' \/ 2) cal(N) \( rho \)^(- alpha') cal(N) \( sigma \)^(alpha' \/ 2)) sigma^(- alpha' \/ 2)}\
+ "Tr"{rho sigma^(- alpha' \/ 2) cal(N)^dagger ([frac(d, d alpha) cal(N) \( sigma \)^(alpha' \/ 2)] cal(N) \( rho \)^(- alpha') cal(N) \( sigma \)^(alpha' \/ 2)) sigma^(- alpha' \/ 2)}\
+ "Tr"{rho sigma^(- alpha' \/ 2) cal(N)^dagger (cal(N) \( sigma \)^(alpha' \/ 2) [frac(d, d alpha) cal(N) \( rho \)^(- alpha')] cal(N) \( sigma \)^(alpha' \/ 2)) sigma^(- alpha' \/ 2)}\
+ "Tr"{rho sigma^(- alpha' \/ 2) cal(N)^dagger (cal(N) \( sigma \)^(alpha' \/ 2) cal(N) \( rho \)^(- alpha') [frac(d, d alpha) cal(N) \( sigma \)^(alpha' \/ 2)]) sigma^(- alpha' \/ 2)}\
+ "Tr"{rho sigma^(- alpha' \/ 2) cal(N)^dagger (cal(N) \( sigma \)^(alpha' \/ 2) cal(N) \( rho \)^(- alpha') cal(N) \( sigma \)^(alpha' \/ 2)) [frac(d, d alpha) sigma^(- alpha' \/ 2)]} $])
 
#eqmulti("12.83",[$ = 1 / alpha^2 #scale(x: 300%, y: 300%)[\[] - 1 / 2 "Tr"{rho [ln sigma] sigma^(- alpha' \/ 2) cal(N)^dagger (cal(N) \( sigma \)^(alpha' \/ 2) cal(N) \( rho \)^(- alpha') cal(N) \( sigma \)^(alpha' \/ 2)) sigma^(- alpha' \/ 2)}\
+ 1 / 2 "Tr"{rho sigma^(- alpha' \/ 2) cal(N)^dagger ([ln cal(N) \( sigma \)] cal(N) \( sigma \)^(alpha' \/ 2) cal(N) \( rho \)^(- alpha') cal(N) \( sigma \)^(alpha' \/ 2)) sigma^(- alpha' \/ 2)}\
- "Tr"{rho sigma^(- alpha' \/ 2) cal(N)^dagger (cal(N) \( sigma \)^(alpha' \/ 2) [ln cal(N) \( rho \)] cal(N) \( rho \)^(- alpha') cal(N) \( sigma \)^(alpha' \/ 2)) sigma^(- alpha' \/ 2)}\
+ 1 / 2 "Tr"{rho sigma^(- alpha' \/ 2) cal(N)^dagger (cal(N) \( sigma \)^(alpha' \/ 2) cal(N) \( rho \)^(- alpha') cal(N) \( sigma \)^(alpha' \/ 2) [ln cal(N) \( sigma \)]) sigma^(- alpha' \/ 2)}\
- 1 / 2 "Tr"{rho sigma^(- alpha' \/ 2) cal(N)^dagger (cal(N) \( sigma \)^(alpha' \/ 2) cal(N) \( rho \)^(- alpha') cal(N) \( sigma \)^(alpha' \/ 2)) sigma^(- alpha' \/ 2) [ln sigma]} #scale(x: 300%, y: 300%)[\]] . $])
 当 $alpha arrow.r 1$ 取极限时，得到 
#eqmulti("12.84",[$ frac(d, d alpha) tilde(Q)_(alpha \, 1) \( rho \, sigma \, cal(N) \)\|_(alpha = 1) = - 1 / 2 "Tr"{rho [ln sigma] Pi_sigma cal(N)^dagger (Pi_(cal(N) \( sigma \)) Pi_(cal(N) \( rho \)) Pi_(cal(N) \( sigma \))) Pi_sigma}\
+ 1 / 2 "Tr"{rho Pi_sigma cal(N)^dagger ([ln cal(N) \( sigma \)] Pi_(cal(N) \( sigma \)) Pi_(cal(N) \( rho \)) Pi_(cal(N) \( sigma \))) Pi_sigma}\
- "Tr"{rho Pi_sigma cal(N)^dagger (Pi_(cal(N) \( sigma \)) [ln cal(N) \( rho \)] Pi_(cal(N) \( rho \)) Pi_(cal(N) \( sigma \))) Pi_sigma}\
+ 1 / 2 "Tr"{rho Pi_sigma cal(N)^dagger (Pi_(cal(N) \( sigma \)) Pi_(cal(N) \( rho \)) Pi_(cal(N) \( sigma \)) [ln cal(N) \( sigma \)]) Pi_sigma}\
- 1 / 2 "Tr"{rho Pi_sigma cal(N)^dagger (Pi_(cal(N) \( sigma \)) Pi_(cal(N) \( rho \)) Pi_(cal(N) \( sigma \))) [ln sigma] Pi_sigma} . $])
 现在简化前面三个项，并注意最后两个项是前两个项的厄米共轭：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$#h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) "Tr"{rho [ln sigma] Pi_sigma cal(N)^dagger \( Pi_(cal(N) \( sigma \)) Pi_(cal(N) \( rho \)) Pi_(cal(N) \( sigma \)) \) Pi_sigma}$], text(size: 9.2pt)[],
  [$$], [$= "Tr"{rho [ln sigma] cal(N)^dagger \( Pi_(cal(N) \( rho \)) \)}$], text(size: 9.2pt)[(12.85)],
  [$$], [$= "Tr"{cal(N \() rho [ln sigma] \) (Pi_(cal(N) \( rho \)))}$], text(size: 9.2pt)[(12.86)],
  [$$], [$= "Tr"{U rho [ln sigma] U^dagger (Pi_(cal(N) \( rho \)) ⊗ I_E)}$], text(size: 9.2pt)[(12.87)],
  [$$], [$= "Tr"{Pi_(U rho U^dagger) U rho U^dagger U [ln sigma] U^dagger (Pi_(cal(N) \( rho \)) ⊗ I_E)}$], text(size: 9.2pt)[(12.88)],
  [$$], [$= "Tr"{U rho U^dagger U [ln sigma] U^dagger}$], text(size: 9.2pt)[(12.89)],
  [$$], [$= "Tr"{rho [ln sigma]} \,$], text(size: 9.2pt)[(12.90)]
)
]
 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$#h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) "Tr"{rho Pi_sigma cal(N)^dagger \( [ln cal(N) \( sigma \)] Pi_(cal(N) \( sigma \)) Pi_(cal(N) \( rho \)) Pi_(cal(N) \( sigma \)) \) Pi_sigma}$], text(size: 9.2pt)[],
  [$$], [$= "Tr"{rho cal(N)^dagger \( [ln cal(N) \( sigma \)] Pi_(cal(N) \( rho \)) \)}$], text(size: 9.2pt)[(12.91)],
  [$$], [$= "Tr"{cal(N) \( rho \) [ln cal(N) \( sigma \)] Pi_(cal(N) \( rho \))}$], text(size: 9.2pt)[(12.92)],
  [$$], [$= "Tr"{cal(N) \( rho \) [ln cal(N) \( sigma \)]} \,$], text(size: 9.2pt)[(12.93)]
)
]
 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$#h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) #h(-0.17em) "Tr"{rho Pi_sigma cal(N)^dagger \( Pi_(cal(N) \( sigma \)) [ln cal(N) \( rho \)] Pi_(cal(N) \( rho \)) Pi_(cal(N) \( sigma \)) \) Pi_sigma}$], text(size: 9.2pt)[],
  [$$], [$= "Tr"{rho cal(N)^dagger \( [ln cal(N) \( rho \)] Pi_(cal(N) \( rho \)) \)}$], text(size: 9.2pt)[(12.94)],
  [$$], [$= "Tr"{cal(N) \( rho \) ([ln cal(N) \( rho \)] Pi_(cal(N) \( rho \)))}$], text(size: 9.2pt)[(12.95)],
  [$$], [$= "Tr"{cal(N) \( rho \) [ln cal(N) \( rho \)]} .$], text(size: 9.2pt)[(12.96)]
)
]
 这就意味着以下等式成立
#eqmulti("12.97",[$ frac(d, d alpha) tilde(Q)_(alpha \, 1) \( rho \, sigma \, cal(N) \)\|_(alpha = 1) = - "Tr"{cal(N) (rho [ln sigma])}\
+ "Tr"{cal(N) \( rho \) [ln cal(N) \( sigma \)]} - "Tr"{cal(N) \( rho \) [ln cal(N) \( rho \)]} . $])
 将（12.68）、（12.72）、（12.79）和（12.97）结合起来，我们就可以得出定理的陈述。]


对于 $alpha = 1 \/ 2$，注意 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$tilde(Delta)_(1 \/ 2) \( rho \, sigma \, cal(N) \)$], [$= - ln lr(bar.v.double ([cal(N) \( rho \)]^(1 \/ 2) [cal(N) \( sigma \)]^(- 1 \/ 2) ⊗ I_E) U sigma^(1 \/ 2) rho^(1 \/ 2) bar.v.double)_1^2$], text(size: 9.2pt)[(12.98)],
  [$$], [$= - ln F \( rho \, cal(P)_(sigma \, cal(N)) \( cal(N) \( rho \) \) \) .$], text(size: 9.2pt)[(12.99)]
)
]
   其中 $F \( rho \, sigma \) ≡ lr(bar.v.double sqrt(rho) sqrt(sigma) bar.v.double)_1^2$ 是量子保真度。因此，如果 $tilde(Delta)_alpha \( rho \, sigma \, cal(N) \)$ 对 $alpha$ 是非递减单调的，我们就可以结合这些观察得出 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$D \( rho bar.v.double sigma \) - D \( cal(N) \( rho \) bar.v.double cal(N) \( sigma \) \)$], [$= frac(1, ln 2) tilde(Delta)_1 \( rho \, sigma \, cal(N) \)$], text(size: 9.2pt)[(12.100)],
  [$$], [$gt.eq^(?) frac(1, ln 2) tilde(Delta)_(1 \/ 2) \( rho \, sigma \, cal(N) \)$], text(size: 9.2pt)[(12.101)],
  [$$], [$= - log F (rho \, cal(P)_(sigma \, cal(N)) \( cal(N) \( rho \) \)) .$], text(size: 9.2pt)[(12.102)]
)
]
   如果这是真的，那么我们可以得出定理 12.1.1 对于恢复通道采用 Petz 恢复映射成立。然而，目前尚不清楚这是否是真的，我们将改为引用 Stein–Hirschman 定理，以得出旋转 Petz 映射的凸组合满足定理 12.1.1 所述的界。



=== 12.5　可恢复性定理证明



本节展示了定理 12.1.1 的证明。事实上，我们证明了一个更强的命题，它意味着定理 12.1.1 对于我们下面讨论的特定恢复通道成立。


#thmbox("定理", "12.5.1", none)[ 设 $rho$、$sigma$ 和 $cal(N)$ 如 定义 12.1.1 所给。则以下不等式成立
#eqn("12.103",[$ D \( rho bar.v.double sigma \) - D \( cal(N \() rho \) bar.v.double cal(N \() sigma \) \) gt.eq - integral_(- oo)^oo d t beta_0 \( t \) log [F (rho \, \( cal(R)_(sigma \, cal(N))^(t \/ 2) compose cal(N) \) \( rho \))] \, $])
 其中 $beta_0 \( t \) = pi / 2 [cosh \( pi t \) + 1]^(- 1)$ 是 $t ∈ bb(R)$ 的概率密度函数，$cal(R)_(sigma \, cal(N))^(t \/ 2)$ 是来自 定义 12.3.2 的旋转 Petz 恢复映射。 ]



#proofblock[我们可以通过利用定理 12.2.3 来证明这个结果。我们首先建立（12.103）中的不等式。设 $U : cal(H) arrow.r cal(H)' ⊗ cal(H)_E$ 为信道 $cal(N)$ 的等距扩展。选择 
#eqn("12.104",[$ G \( z \) ≡ ([cal(N) \( rho \)]^(z \/ 2) [cal(N) \( sigma \)]^(- z \/ 2) ⊗ I_E) U sigma^(z \/ 2) rho^(1 \/ 2) \, $])
 对于 $z ∈ overline(S)$、$p_0 = 2$、$p_1 = 1$ 和 $theta ∈ (0 \, 1)$，其固定 $p_theta = frac(2, 1 + theta)$。算子值函数 $G \( z \)$ 满足应用定理 12.2.3 所需的条件。对于上述选择，我们得到 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$lr(bar.v.double G \( theta \) bar.v.double)_(2 \/ (1 + theta))$], [$= lr(bar.v.double ([cal(N) \( rho \)]^(theta \/ 2) [cal(N) \( sigma \)]^(- theta \/ 2) ⊗ I_E) U sigma^(theta \/ 2) rho^(1 \/ 2) bar.v.double)_(2 \/ (1 + theta)) \,$], text(size: 9.2pt)[(12.105)],
  [$lr(bar.v.double G (i t) bar.v.double)_2$], [$= lr(bar.v.double ([cal(N) \( rho \)]^(i t \/ 2) [cal(N) \( sigma \)]^(- i t \/ 2) ⊗ I_E) U sigma^(i t) rho^(1 \/ 2) bar.v.double)_2$], text(size: 9.2pt)[],
  [$$], [$lt.eq lr(bar.v.double rho^(1 \/ 2) bar.v.double)_2$], text(size: 9.2pt)[],
  [$$], [$= 1 \,$], text(size: 9.2pt)[(12.106)],
  [$lr(bar.v.double G (1 + i t) bar.v.double)_1$], [$= lr(bar.v.double ([cal(N) \( rho \)]^(\( 1 + i t \) \/ 2) [cal(N) \( sigma \)]^(- (1 + i t) \/ 2) ⊗ I_E) U sigma^((1 + i t) \/ 2) rho^(1 \/ 2) bar.v.double)_1$], text(size: 9.2pt)[],
  [$$], [$= lr(bar.v.double ([cal(N) \( rho \)]^(frac(i t, 2)) [cal(N) \( rho \)]^(1 / 2) [cal(N) \( sigma \)]^(- frac(i t, 2)) [cal(N) \( sigma \)]^(- 1 / 2) ⊗ I_E) U sigma^(1 / 2) sigma^(frac(i t, 2)) rho^(1 / 2) bar.v.double)_1$], text(size: 9.2pt)[],
  [$$], [$= lr(bar.v.double ([cal(N) \( rho \)]^(1 \/ 2) [cal(N) \( sigma \)]^(- i t \/ 2) [cal(N) \( sigma \)]^(- 1 \/ 2) ⊗ I_E) U sigma^(1 \/ 2) sigma^(i t \/ 2) rho^(1 \/ 2) bar.v.double)_1$], text(size: 9.2pt)[],
  [$$], [$= sqrt(F) (rho \, (cal(U)_(sigma \, - t \/ 2) compose cal(P)_(sigma \, cal(N)) compose cal(U)_(cal(N) \( sigma \) \, t \/ 2)) \( cal(N) \( rho \) \))$], text(size: 9.2pt)[],
  [$$], [$= sqrt(F) \( rho \, \( cal(R)_(sigma \, cal(N))^(t \/ 2) compose cal(N) \) \( rho \) \) .$], text(size: 9.2pt)[(12.107)]
)
]
。 然后我们可以应用定理 12.2.3 得出 
#eqmulti("12.108",[$ ln lr(bar.v.double ([cal(N \() rho \)]^(theta \/ 2) [cal(N \() sigma \)]^(- theta \/ 2) ⊗ I_E) U sigma^(theta \/ 2) rho^(1 \/ 2) bar.v.double)_(2 \/ (1 + theta))\
lt.eq integral_(- oo)^oo d t beta_theta \( t \) ln [F (rho \, \( cal(R)_(sigma \, cal(N))^(t \/ 2) compose cal(N) \) \( rho \))^(theta \/ 2)] . $])
。 这意味着 
#eqmulti("12.109",[$ - 2 / theta ln lr(bar.v.double ([cal(N \() rho \)]^(theta \/ 2) [cal(N \() sigma \)]^(- theta \/ 2) ⊗ I_E) U sigma^(theta \/ 2) rho^(1 \/ 2) bar.v.double)_(2 \/ (1 + theta))\
gt.eq - integral_(- oo)^oo d t beta_theta \( t \) ln [F (rho \, \( cal(R)_(sigma \, cal(N))^(t \/ 2) compose cal(N) \) \( rho \))] . $])
。 令 $theta = (1 - alpha) \/ alpha$，我们看到这与 
#eqn("12.110",[$ tilde(Delta)_alpha \( rho \, sigma \, cal(N) \) gt.eq - integral_(- oo)^oo d t beta_((1 - alpha) \/ alpha) \( t \) ln [F (rho \, \( cal(R)_(sigma \, cal(N))^(t \/ 2) compose cal(N) \) \( rho \))] . $])
 相同。 由于（12.109）中的不等式对所有 $theta ∈ (0 \, 1)$ 都成立，因此（12.110）对所有 $alpha ∈ (1 \/ 2 \, 1)$ 都成立，我们可以取 $alpha arrow.tr 1$ 的极限，并应用（12.58）及统治收敛定理得出（12.103）成立。 ]


有了上面的定理，通过将 $cal(R)_(sigma \, cal(N))$ 取为以下恢复信道 
#eqn("12.111",[$ cal(R)_(sigma \, cal(N)) \( Q \) ≡ integral_(- oo)^oo d t beta_0 \( t \) cal(R)_(sigma \, cal(N))^(t \/ 2) \( Q \) + "Tr"{ \( I - Pi_(cal(N \() sigma \)) \) Q } omega \, $])
，定理 12.1.1 随之得出作为一个推论，其中 $Q ∈ cal(L) \( cal(H)' \)$ 和 $omega ∈ cal(D) \( cal(H) \)$。这是因为 
#eqmulti("12.112",[$ - integral_(- oo)^oo d t beta_0 \( t \) log [F (rho \, \( cal(R)_(sigma \, cal(N))^(t \/ 2) compose cal(N) \) \( rho \))]\
gt.eq - log [F (rho \, (integral_(- oo)^oo d t beta_0 \( t \) cal(R)_(sigma \, cal(N))^(t \/ 2) compose cal(N)) \( rho \))]\
gt.eq - log [F \( rho \, \( cal(R)_(sigma \, cal(N)) compose cal(N) \) \( rho \) \)] \, $])
，其中第一个不等式是由于对数和保真度的凹性，第二个不等式则是根据 $"supp" \( rho \) subset.eq "supp" \( sigma \)$ 的假设以及类似于命题 11.8.2 证明中的推理得出的（也可以从平方根函数的算子单调性来论证最后这一步）。

额外的项 $"Tr"{ \( I - Pi_(cal(N \() sigma \)) \) Q } omega$ 是必要的，以确保 $cal(R)_(sigma \, cal(N))$ 除了完全正外，还保持迹不变。$cal(R)_(sigma \, cal(N))$ 的迹保持性是因为 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$"Tr"{ cal(R)_(sigma \, cal(N)) \( Q \) }$], [$= integral_(- oo)^oo d t beta_0 \( t \) "Tr"{ cal(R)_(sigma \, cal(N))^(t \/ 2) \( Q \) } + "Tr"{ \( I - Pi_(cal(N \() sigma \)) \) Q }$], text(size: 9.2pt)[(12.113)],
  [$$], [$= integral_(- oo)^oo d t beta_0 \( t \) "Tr"{ Pi_(cal(N \() sigma \)) Q } + "Tr"{ \( I - Pi_(cal(N \() sigma \)) \) Q }$], text(size: 9.2pt)[(12.114)],
  [$$], [$= "Tr"{ Pi_(cal(N \() sigma \)) Q } + "Tr"{ \( I - Pi_(cal(N \() sigma \)) \) Q } = "Tr"{ Q } \,$], text(size: 9.2pt)[(12.115)]
)
]
，其中第二个等式来自习题 12.3.1。注意，这个恢复通道具有（12.2）中提到的“$sigma$ 的完美恢复”特性，这来自命题 12.3.1 和（12.111）中的特定形式。

作为定理 12.5.1 的推论，我们得到量子相对熵单调性的等式条件：


#thmbox("推论", "12.5.1", none)[ 【等式条件】设 $rho$、$sigma$ 和 $cal(N)$ 如定义 12.1.1 所给。则 
#eqn("12.116",[$ D \( rho bar.v.double sigma \) = D \( cal(N) \( rho \) bar.v.double cal(N) \( sigma \) \) $])
 当且仅当所有旋转 Petz 恢复映射能从 $cal(N) \( rho \)$ 完美恢复 $rho$：
#eqn("12.117",[$ ∀ t ∈ bb(R) : \( cal(R)_(sigma \, cal(N))^t compose cal(N) \) \( rho \) = rho . $])


]



#proofblock[回想命题 12.3.1，独立于推论陈述中的条件，我们总是有 $\( cal(R)_(sigma \, cal(N))^t compose cal(N) \) \( sigma \) = sigma$ 对于 所有 $t ∈ bb(R)$。

我们从证明“只有当”部分开始。假设 $∀ t ∈ bb(R) : \( cal(R)_(sigma \, cal(N))^t compose cal(N) \) \( rho \) = rho$。那么对于一个特定的 $t ∈ bb(R)$，量子相对熵的单调性意味着 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$D \( rho bar.v.double sigma \)$], [$gt.eq D \( cal(N \() rho \) bar.v.double cal(N \() sigma \) \)$], text(size: 9.2pt)[(12.118)],
  [$D \( cal(N \() rho \) bar.v.double cal(N \() sigma \) \)$], [$gt.eq D \( \( cal(R)_(sigma \, cal(N))^t compose cal(N) \) \( rho \) bar.v.double \( cal(R)_(sigma \, cal(N))^t compose cal(N) \) \( sigma \) \)$], text(size: 9.2pt)[(12.119)],
  [$$], [$= D \( rho bar.v.double sigma \) \,$], text(size: 9.2pt)[(12.120)]
)
]
，这又进一步意味着 $D \( rho bar.v.double sigma \) = D \( cal(N) \( rho \) bar.v.double cal(N) \( sigma \) \)$。

我们现在证明定理的“如果部分”。 假设 $D \( rho bar.v.double sigma \) = D \( cal(N) \( rho \) bar.v.double cal(N) \( sigma \) \)$。根据定理 12.5.1，我们可以得出 
#eqn("12.121",[$ integral_(- oo)^oo d t beta_0 \( t \) [- log [F (rho \, \( cal(R)_(sigma \, cal(N))^(t \/ 2) compose cal(N) \) \( rho \))]] = 0 . $])
。 由于 $beta_0 \( t \)$ 对所有 $t ∈ bb(R)$ 都是正定函数，$- log F gt.eq 0$，恢复映射 $cal(R)_(sigma \, cal(N))^(t \/ 2)$ 在 $t$ 上是连续的，保真度也是如此，我们可以得出 
#eqn("12.122",[$ - log [F (rho \, \( cal(R)_(sigma \, cal(N))^(t \/ 2) compose cal(N) \) \( rho \))] = 0 $])
 对所有 $t ∈ bb(R)$ 成立，这与 $F \( rho \, \( cal(R)_(sigma \, cal(N))^(t \/ 2) compose cal(N) \) \( rho \) \) = 1$ 对所有 $t ∈ bb(R)$ 一样。然后我们可以得出（12.117）成立，因为两个状态之间的保真度等于一当且仅当状态相同。 ]




=== 12.6　量子熵不等式的细化



定理 12.1.1 导致了许多量子熵不等式的强化，包括量子熵的强子可加性、条件熵的凹性、相对熵的联合凸性、量子不和谐性的非负性以及霍列沃界。我们将这些列为推论，并在以下小节中给出简要证明。



==== 12.6.1　强次可加性

 #idxterm("强次可加性")回忆一个三部分量子态的条件量子互信息 $rho_(A B C)$:
#eqn("12.123",[$ I \( A \; B \| C \)_rho ≡ H \( A C \)_rho + H \( B C \)_rho - H \( C \)_rho - H \( A B C \)_rho . $])
 强次可加性是指对于所有三部分量子态 $I \( A \; B \| C \)_rho gt.eq 0$ $rho_(A B C)$ 这一陈述。

以下的推论 12.6.1 给出了强子可加性的改进。这是定理 12.1.1 的直接结果，在选择
#eqn("12.124",[$ rho = rho_(A B C) \, sigma = rho_(A C) ⊗ I_B \, cal(N) = "Tr"_A \, $])
以使得
#eqn("12.125",[$ cal(N) \( rho \) = rho_(B C) \, cal(N) \( sigma \) = rho_C ⊗ I_B \, cal(N)^dagger \( dot.op \) = \( dot.op \) ⊗ I_A \, $])
和
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$D \( rho bar.v.double sigma \) - D \( cal(N) \( rho \) bar.v.double cal(N) \( sigma \) \)$], [$= D \( rho_(A B C) bar.v.double rho_(A C) ⊗ I_B \) - D \( rho_(B C) bar.v.double rho_C ⊗ I_B \)$], text(size: 9.2pt)[],
  [$$], [$= I \( A \; B \| C \)_rho \,$], text(size: 9.2pt)[(12.126)],
  [$cal(P)_(sigma \, cal(N)) \( dot.op \)$], [$= sigma^(1 \/ 2) cal(N)^dagger ([cal(N) \( sigma \)]^(- 1 \/ 2) \( dot.op \) [cal(N) \( sigma \)]^(- 1 \/ 2)) sigma^(1 \/ 2)$], text(size: 9.2pt)[],
  [$$], [$= rho_(A C)^(1 \/ 2) [rho_C^(- 1 \/ 2) \( dot.op \) rho_C^(- 1 \/ 2) ⊗ I_A] rho_(A C)^(1 \/ 2) .$], text(size: 9.2pt)[(12.127)]
)
]
后得出。


#thmbox("推论", "12.6.1", none)[ 设 $rho_(A B C) ∈ cal(D) \( cal(H)_A ⊗ cal(H)_B ⊗ cal(H)_C \)$。则下列不等式成立
#eqn("12.128",[$ I \( A \; B \| C \)_rho gt.eq - log [F \( rho_(A B C) \, cal(R)_(C arrow.r A C) \( rho_(B C) \) \)] \, $])
 其中恢复通道 $cal(R)_(C arrow.r A C) = integral_(- oo)^oo d t beta_0 \( t \) cal(R)_(rho_(A C) \, "Tr"_A)^(t \/ 2)$ 能够完美地从 $rho_C$ 恢复 $rho_(A C)$。 ]




==== 12.6.2　条件量子熵的凹性



设 $cal(E) ≡ {p_X \( x \) \, rho_(A B)^x}$ 为一个具有期望值 $overline(rho)_(A B) ≡ ∑_x p_X \( x \) rho_(A B)^x$ 的双量子态集。条件熵的凹性是指 
#eqn("12.129",[$ H \( A \| B \)_(overline(rho)) gt.eq ∑_x p_X \( x \) H \( A \| B \)_(rho^x) . $])


#idxterm("冯·诺依曼熵！条件！凹性") 设 $omega_(X A B)$ 表示以下经典-量子态，其中我们编码了集合 $med cal(E)$：
#eqn("12.130",[$ omega_(X A B) ≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ rho_(A B)^x . $])
 我们可以重写 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$H \( A \| B \)_(overline(rho)) - ∑_x p_X \( x \) H \( A \| B \)_(rho^x)$], [$= H \( A \| B \)_omega - H \( A \| B X \)_omega$], text(size: 9.2pt)[(12.131)],
  [$$], [$= I \( A \; X \| B \)_omega$], text(size: 9.2pt)[(12.132)],
  [$$], [$= H \( X \| B \)_omega - H (X \| A B)_omega$], text(size: 9.2pt)[(12.133)],
  [$$], [$= D \( omega_(X A B) bar.v.double I_X ⊗ omega_(A B) \) - D \( omega_(X B) bar.v.double I_X ⊗ omega_B \) .$], text(size: 9.2pt)[(12.134)]
)
]
 通过选择 $rho = omega_(X A B)$、$sigma = I_X ⊗ omega_(A B)$ 和 $cal(N) = "Tr"_A$，我们可以将上面的最后一行视为相对熵差（如（12.58）右边所定义的）。

应用定理 12.1.1 和习题 9.2.10，我们得到条件熵凹性的以下改进：


#thmbox("推论", "12.6.2", none)[ 设一个系综 $cal(E)$ 如上所示。则以下不等式成立
#eqn("12.135",[$ H \( A \| B \)_(overline(rho)) - ∑_x p_X \( x \) H \( A \| B \)_(rho^x) gt.eq - 2 log ∑_x p_X \( x \) sqrt(F) \( rho_(A B)^x \, cal(R)_(B arrow.r A B) \( rho_B^x \) \) \, $])
 其中恢复映射 $cal(R)_(B arrow.r A B) ≡ integral_(- oo)^oo d t beta_0 \( t \) cal(R)_(overline(rho)_(A B) \, "Tr"_A)^(t \/ 2)$ 能够从 $overline(rho)_B$ 完全恢复 $overline(rho)_(A B)$。 ]




==== 12.6.3　量子相对熵的联合凸性



设 ${p_X \( x \) \, rho_x}$ 为一组密度算符，${p_X \( x \) \, sigma_x}$ 为一组正半定算符，使得 $"supp"(rho_x) subset.eq "supp" \( sigma_x \)$ 对所有 $x$ 成立，并且期望值为 $overline(rho) ≡ ∑_x p_X \( x \) rho_x$ 和 $overline(sigma) ≡ ∑_x p_X \( x \) sigma_x$。量子相对熵的联合凸性 #idxterm("量子相对熵！联合凸性") 是指在丢失经典标签的情况下，这些组合的可区分性不会增加：
#eqn("12.136",[$ ∑_x p_X \( x \) D \( rho_x bar.v.double sigma_x \) gt.eq D \( overline(rho) bar.v.double overline(sigma) \) . $])
 通过选择 
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$rho$], [$= rho_(X B) ≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ rho_x \,$], text(size: 9.2pt)[(12.137)],
  [$sigma$], [$= sigma_(X B) ≡ ∑_x p_X \( x \) \| x chevron.r chevron.l x \|_X ⊗ sigma_x \,$], text(size: 9.2pt)[(12.138)],
  [$cal(N)$], [$= "Tr"_X \,$], text(size: 9.2pt)[(12.139)]
)
]
 并应用定理 12.1.1，我们得到量子相对熵联合凸性的以下改进：


#thmbox("推论", "12.6.3", none)[ 设集合如上所示。那么如下 不等式成立
#eqn("12.140",[$ ∑_x p_X \( x \) D \( rho_x bar.v.double sigma_x \) - D \( overline(rho) bar.v.double overline(sigma) \) gt.eq - log F \( rho_(X B) \, cal(R)_(sigma_(X B) \, "Tr"_X) \( overline(rho) \) \) \, $])
 其中恢复映射 $cal(R)_(sigma_(X B) \, "Tr"_X) = integral_(- oo)^oo d t beta_0 \( t \) cal(R)_(sigma_(X B) \, "Tr"_X)^(t \/ 2)$ 完美地从 $sigma_(X B)$ 恢复 $sigma_B$。 ]




==== 12.6.4　量子不和的非负性



设 $rho_(A B)$ 为一个二分密度算符，${\| phi_x chevron.r chevron.l phi_x \|_A}$ 为系统 $A$ 上的一个秩一量子测量（即向量 $\| phi_x chevron.r_A$ 满足 $∑_x \| phi_x chevron.r chevron.l phi_x \|_A = I_A$）。在这里讨论 #idxterm("量子不和谐") 时，考虑秩一测量即可，因为每个量子测量都可以被细化为秩一形式，从而向观察装置的实验者提供更多的经典信息。然后，（未优化的）量子不和谐定义为以下互信息的差值：
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$I \( A \; B \)_rho$], [$- I \( X \; B \)_omega \, upright(" where ")$], text(size: 9.2pt)[(12.141)],
  [$omega_(X B)$], [$≡ cal(M)_(A arrow.r X) \( rho_(A B) \) \,$], text(size: 9.2pt)[(12.142)],
  [$cal(M)_(A arrow.r X) \( dot.op \)$], [$≡ ∑_x chevron.l phi_x \|_A \( dot.op \) \| phi_x chevron.r_A \| x chevron.r chevron.l x \|_X .$], text(size: 9.2pt)[(12.143)]
)
]
。量子信道 $cal(M)_(A arrow.r X)$ 是一个测量信道，因此状态 $omega_(X B)$ 是测量产生的经典-量子态。集合 ${\| x chevron.r_X}$ 是一个正交归一基，使得 $X$ 是一个经典系统。量子不和谐是非负的， 并通过应用定理 12.1.1，我们发现该熵不等式的以下改进：


#thmbox("推论", "12.6.4", none)[ 设 $rho_(A B)$ 和 $cal(M)_(A arrow.r X)$ 如上所示。则以下不等式成立
#eqn("12.144",[$ I \( A \; B \)_rho - I \( X \; B \)_omega gt.eq - log F \( rho_(A B) \, cal(E)_A \( rho_(A B) \) \) \, $])
，其中
#eqn("12.145",[$ cal(E)_A ≡ integral_(- oo)^oo d t beta_0 \( t \) \( cal(U)_(rho_A \, t) compose cal(P)_(rho_A \, cal(M)_(A arrow.r X)) compose cal(M)_(A arrow.r X) \) $])
 是一个#idxterm("纠缠破坏信道")纠缠破坏映射，$cal(P)_(rho_A \, cal(M)_(A arrow.r X)) compose cal(M)_(A arrow.r X)$ 是一个纠缠破坏映射
#eqn("12.146",[$ \( cal(P)_(rho_A \, cal(M)_(A arrow.r X)) compose cal(M)_(A arrow.r X) \) \( dot.op \) = ∑_x chevron.l phi_x \|_A \( dot.op \) \| phi_x chevron.r_A frac(rho_A^(1 \/ 2) \| phi_x chevron.r chevron.l phi_x \|_A rho_A^(1 \/ 2), chevron.l phi_x \|_A rho_A \| phi_x chevron.r_A) \, $])
；偏等距映射 $cal(U)_(rho_A \, t)$ 定义自（12.35）。恢复映射 $integral_(- oo)^oo d t beta_0 \( t \) \( cal(U)_(rho_A \, t) compose cal(P)_(rho_A \, cal(M)_(A arrow.r X)) \)$ 完全从 $cal(M)_(A arrow.r X) \( rho_A \)$ 恢复 $rho_A$。 ]



#proofblock[我们从重写
#eqn("12.147",[$ I \( A \; B \)_rho - I \( X \; B \)_omega = D (rho_(A B) bar.v.double rho_A ⊗ I_B) - D (omega_(X B) bar.v.double omega_X ⊗ I_B) \, $])
开始，接着选择$rho = rho_(A B)$、$sigma = rho_A ⊗ I_B$以及$cal(N) = cal(M)_(A arrow.r X)$，并应用定理12.1.1。这随后展示了一个形式为$integral_(- oo)^oo d t beta_0 \( t \) cal(R)_(rho_A \, cal(M)_(A arrow.r X))^(t \/ 2)$的恢复映射的推论。

频道 $cal(R)_(rho_A \, cal(M)_(A arrow.r X))^t compose cal(M)_(A arrow.r X)$ 是 #idxterm("纠缠破坏信道")缠结断开，因为它包含一个测量通道 $cal(M)_(A arrow.r X)$ 随后进行准备。我们现在计算 恢复映射（12.144）的形式。考虑以下情况 $cal(M)_(A arrow.r X) (rho_A) = ∑_x chevron.l phi_x \|_A rho_A \| phi_x chevron.r_A \| x chevron.r chevron.l x \|_X$，所以 that
#eqmulti("12.148",[$ cal(U)_(cal(M)_(A arrow.r X) \( rho_A \) \, - t) \( dot.op \) =\
[∑_x [chevron.l phi_x \|_A rho_A \| phi_x chevron.r_A]^(- i t) \| x chevron.r chevron.l x \|_X] \( dot.op \) [∑_(x') [⟨phi_(x')\|_A rho_A \| phi_(x') chevron.r_A]^(i t) \|x'⟩ chevron.l x' \|_X] . $])
 因此，当将$cal(M)_(A arrow.r X)$与$cal(U)_(cal(M)_(A arrow.r X) \( rho_A \) \, - t)$合成时，相位相互抵消，得到 以下关系：$cal(U)_(cal(M)_(A arrow.r X) \( rho_A \) \, - t) (cal(M)_(A arrow.r X) \( dot.op \)) = cal(M)_(A arrow.r X) \( dot.op \)$。由此可以推算出
#block(width: 100%, breakable: false, above: 0.5em, below: 0.5em)[
#set par(first-line-indent: 0pt)
#grid(columns: (auto, 1fr, 3.4em), column-gutter: 0.4em, row-gutter: 0.35em, align: (right + horizon, left + horizon, right + horizon),
  [$$], [$\( cal(P)_(rho_A \, cal(M)_(A arrow.r X)) compose cal(M)_(A arrow.r X) \) \( dot.op \)$], text(size: 9.2pt)[],
  [$$], [$= rho_A^(1 \/ 2) cal(M)^dagger ([cal(M)_(A arrow.r X) (rho_A)]^(- 1 \/ 2) cal(M)_(A arrow.r X) \( dot.op \) [cal(M)_(A arrow.r X) \( rho_A \)]^(- 1 \/ 2)) rho_A^(1 \/ 2)$], text(size: 9.2pt)[(12.149)],
  [$$], [$= ∑_x chevron.l phi_x \|_A \( dot.op \) \| phi_x chevron.r_A frac(rho_A^(1 \/ 2) \| phi_x chevron.r chevron.l phi_x \|_A rho_A^(1 \/ 2), chevron.l phi_x \|_A rho_A \| phi_x chevron.r_A) \,$], text(size: 9.2pt)[(12.150)]
)
]
 完成证据。 ]




==== 12.6.5　Holevo Bound



霍列沃界是量子不和谐非负性的一个特例，其中 $rho_(A B)$ 是一个量子-经典态，我们将其明确写为 
#eqn("12.151",[$ rho_(A B) = ∑_y p_Y \( y \) rho_A^y ⊗ \| y chevron.r chevron.l y \|_Y \, $])
，其中每个 $rho_A^y$ 是一个密度算符，因此 $rho_A = ∑_y p_Y \( y \) rho_A^y$。霍列沃界指出，状态 $rho_(A B)$ 在（12.151）中的互信息不小于系统 $A$ 被测量后的互信息。通过应用推论 12.6.4 和（9.146），我们得到以下改进：


#thmbox("推论", "12.6.5", [Holevo Bound])[设$rho_(A B)$为 （12.151），并设⟦M07162和$omega_(X B)$分别如第12.6.4节所示。则 以下不等式成立
#eqn("12.152",[$ I \( A \; B \)_rho - I \( X \; B \)_omega gt.eq - 2 log ∑_y p_Y \( y \) sqrt(F) (rho_A^y \, cal(E)_A (rho_A^y)) \, $])
 其中 $cal(E)_A$ 是 #idxterm("纠缠破坏信道")纠缠破解映射 （12.146） 中的形式及部分映射 等距映射 $cal(U)_(rho_A \, t)$ 由 （12.35） 定义。 ]




=== 12.7　历史与延伸阅读



第 11.11 节回顾了量子信息中许多量子熵不等式的历史。在这里，我们详细介绍了这些改进的历程。Petz（1986）；Petz（1988）考虑了量子相对熵单调性的不等式成立的等号条件，定义了现在称为 Petz 恢复映射的概念（当时称为“转置通道”），并给出了许多此类等号条件，其中之一是 $D \( rho bar.v.double sigma \) = D \( cal(N) \( rho \) bar.v.double cal(N) \( sigma \) \)$ 当且仅当 Petz 恢复映射能够完美地从 $cal(N) \( rho \)$ 恢复 $rho$：$\( cal(P)_(sigma \, cal(N)) compose cal(N) \) \( rho \) = rho$。后来，Hayden 等人（2004a）Hayden、Jozsa、Petz 和 Winter（）引用 Petz 的结果阐明了在量子熵强次可加性达到等号时三方态的结构。Mosonyi 和 Petz（2004）随后引用 Petz 的结果建立了三元组 $\( rho \, sigma \, cal(N) \)$ 的结构，其中 量子相对熵的单调性在等式下达到饱和（参见（Mosonyi, 2005））。转置通道是在 Petz 的工作之后多年，由 Barnum 和 Knill（2002）在近似量子错误纠正的背景下独立发现的。

量子熵不等式近饱和的话题是一个较新的发展。Brandao 等人（2011）建立了关于条件互信息的下界，这与两个无条件系统相对于 1-LOCC 范数的纠缠程度有关。随后人们的兴趣转向了以迹范数为基础的下界的获得。最近的许多工作都受到 Winter 和 Li（2012）的论文以及 Kim（2013）的报告的启发。Winter 和 Li（2012）的主要猜想（迄今未被证明）是，对于某个恢复通道 $cal(R)_(sigma \, cal(N))$，存在 
#eqn("12.153",[$ D \( rho bar.v.double sigma \) - D \( cal(N \() rho \) bar.v.double cal(N \() sigma \) \) gt.eq D \( rho bar.v.double \( cal(R)_(sigma \, cal(N)) compose cal(N) \) \( rho \) \) \, $])
，该通道仅依赖于 $sigma$ 和 $cal(N)$，并且满足 $\( cal(R)_(sigma \, cal(N)) compose cal(N) \) \( sigma \) = sigma$。随后 Carlen 和 Lieb（2014）建立了关于量子相对熵相对于部分迹的单调性的一个有趣下界，这直接导出了一个相关的下界。 条件量子互信息，如张（2014）指出的，通过利用众所周知的关系 $I \( A \; B \| C \)_rho = D \( rho_(A B C) bar.v.double I_B ⊗ rho_(A C) \) - D \( rho_(B C) bar.v.double I_B ⊗ rho_C \)$。受到这些发展的启发，Berta 等（2015b）Berta、Seshadreesan 和 Wilde（）定义了条件互信息的 Rényi 广义。这一概念以及已知的 Rényi 熵的性质使他们提出了 $I \( A \; B \| C \)_rho gt.eq - log F \( rho_(A B C) \, cal(P)_(rho_(A C) \, "Tr"_A) \( rho_(B C) \) \)$ 的猜想，该猜想至今仍未被证明。不久之后，Seshadreesan 等（2015a）Seshadreesan、Berta 和 Wilde（）提出了相对熵差的 Rényi 广义的概念，这是证明定理 12.1.1 的主要工具之一。

Fawzi和Renner（2015）建立了如下结论：
#eqn("12.154",[$ I \( A \; B \| C \)_rho gt.eq - log F \( rho_(A B C) \, cal(R)_(C arrow.r A C) \( rho_(B C) \) \) \, $])
 其中$cal(R)_(C arrow.r A C)$是一个恢复通道，由作用于$C$的某个幺正算子组成，其后是Petz恢复映射$cal(P)_(rho_(A C) \, "Tr"_A)$，然后是作用于$A C$的某个幺正算子。由于他们的论证使用了概率方法，因此无法提供上述幺正算子更多信息。与此同时，Seshadreesan和Wilde（2015）将“恢复保真度”
#eqn("12.155",[$ F \( A \; B \| C \)_rho ≡ sup_(cal(R)_(C arrow.r A C)) F \( rho_(A B C) \, cal(R)_(C arrow.r A C) \( rho_(B C) \) \) $])
定义为一种类似于条件互信息的信息度量，并证明了它的许多性质。Li和Winter（2014），基于Winter和Li（2012）的早期论证，利用Fawzi和Renner（2015）的结果建立了一种称为挤压纠缠的纠缠度量的下界，并进一步阐述了（12.153）中的猜想。Brandao等人（2014） 通过调用量子态重分配证明了界 $I \( A \; B \| C \)_rho gt.eq - log F \( A \; B \| C \)_rho$，但他们的方法提供的关于恢复通道结构的信息较少。Wilde（2014）展示了如何应用（12.154）中的界来给出多方信息度量的下界，这在局部可恢复性方面有解释。Berta 等人（2015a）使用 Fawzi 和 Renner（2015）的方法建立了相对熵差的非平凡下界。Datta 和 Wilde（2015）证明了对于所有 $alpha ∈ \( 1 \/ 2 \, 1 \) ∪ \( 1 \, oo \)$，界 $tilde(Delta)_alpha \( rho \, sigma \, cal(N) \) gt.eq 0$ 成立，并提出了其他相关论述。Berta 和 Tomamichel（2016）证明了恢复保真度对于张量积态是可乘的，从而简化了界 $I \( A \; B \| C \)_rho gt.eq - log F \( A \; B \| C \)_rho$ 的证明过程。 Sutter 等人（2016a）Sutter、Fawzi 和 Renner（），显示了（12.154）中的恢复映射具有一种普遍性质，即 $cal(R)_(C arrow.r A C)$ 可以仅依赖于边缘态 $rho_(A C)$。他们的论证也得出结论，即这些幺正算符可以与 $rho_C$ 和 $rho_(A C)$ 对易。

Wilde（2015）引用了Hadamard三线定理以及相对熵差的Rényi推广的概念，以建立以下界：
#eqn("12.156",[$ D \( rho bar.v.double sigma \) - D \( cal(N \() rho \) bar.v.double cal(N \() sigma \) \) gt.eq - log [sup_(t ∈ bb(R)) F \( rho \, \( cal(R)_(sigma \, cal(N))^t compose cal(N) \) \( rho \) \)] \, $])
，其中$\( cal(R)_(sigma \, cal(N))^t compose cal(N) \) \( sigma \) = sigma$。请注意，上述恢复映射不是通用的，因为最优的$t$可能依赖于$rho$。Wilde（2015）还对$D \( rho bar.v.double sigma \) - D \( cal(N \() rho \) bar.v.double cal(N \() sigma \) \)$建立了上界，在某些情况下这可以从可恢复性的角度进行解释。随后，Dupuis和Wilde（2016）定义了“旋转Rényi熵”，试图解决（Berta et al. (2015b)Berta, Seshadreesan, and Wilde; Seshadreesan et al. (2015a)Seshadreesan, Berta, and Wilde）提出的一些未解问题。这项工作的一个成果是对$D \( rho bar.v.double sigma \) - D \( cal(N \() rho \) bar.v.double cal(N \() sigma \) \)$建立进一步的下界和上界。 Sutter 等人（2016b）Sutter、Tomamichel 和 Harrow（）随后通过一种不同的证明方法，即“压缩 Petz 恢复”方法，展示了以下下界：
#eqn("12.157",[$ D \( rho bar.v.double sigma \) - D \( cal(N \() rho \) bar.v.double cal(N \() sigma \) \) gt.eq D_M \( rho bar.v.double \( cal(R)_(rho \, sigma \, cal(N)) compose cal(N) \) \( rho \) \) \, $])
，其中 $\( cal(R)_(rho \, sigma \, cal(N)) compose cal(N) \) \( sigma \) = sigma$ 和 $cal(R)_(rho \, sigma \, cal(N))$ 是旋转 Petz 映射的一些凸组合，$D_M$ 是“测量相对熵”，满足 $D_M gt.eq - log F$。Junge 等人（2015）引用了 Hirschman（1952）对 Hadamard 三线定理的改进以及（Wilde, 2015）中的证明方法，建立了定理 12.1.1，其结果是存在一个显式恢复通道 $cal(R)_(sigma \, cal(N))$，该通道仅依赖于 $sigma$ 和 $cal(N)$ 并满足 $\( cal(R)_(sigma \, cal(N)) compose cal(N) \) \( sigma \) = sigma$。这种方法也直接恢复了 Petz（1986）；Petz（1988）中的等式条件。

关于复插值理论的更多信息可参见 Bergh 和 Löfström（1976）；Reed 和 Simon（1975）。Grafakos（2008）对 Hirschman 定理提供了极好的综述。Stein（1956）证明了 Stein–Hirschman 插值定理，这对于定理 12.1.1 的证明至关重要。Zurek（2000）以及 Ollivier 和 Zurek（2001）定义了量子不和谐。Jencova（2012）证明了 $t = 0$ 的命题 12.3.1。
