#import "template.typ": *
#import "figures/cetz_figs.typ": *
= 第4章 干扰抑制与解耦

本章首先介绍两类受外部干扰影响的高阶全驱系统模型。对于具有确定性干扰的一类全驱系统，处理通过状态反馈实现干扰抑制的问题；而对于具有动态干扰的一类全驱系统，则考虑通过输出反馈实现渐近干扰解耦的问题。利用全驱系统的全驱特性，可以方便地为相应系统设计干扰抑制与解耦控制器，从而得到具有所设计干扰抑制性能的线性时不变（LTI）闭环系统。给出了两种控制器的参数化设计，并通过建立从干扰到输出的闭环传递函数的参数化形式来实现干扰抑制。干扰解耦控制器的参数化形式是基于一类广义西尔维斯特方程（GSEs）的完全参数化解推导得到的。作为参数化方法的结果，对闭环系统的附加性能要求也可以很容易地得到处理。一个示例说明了所提方法的有效性。

== 4.1 带干扰的全驱系统模型

本节在 Duan (2021b) 所引入的一类不确定性全驱系统模型的基础上，针对带干扰的动态系统提出两类全驱系统模型。

© 作者 2026 G.-R. Duan，《全驱系统方法》，https://doi.org/10.1007/978-981-96-8395-6_4

=== 4.1.1 不确定性 FAS 模型

考虑 Duan (2021b) 中引入的如下 FAS 模型：

#eqn("4.1", $ x^((n)) = f (x^((0 tilde.op n - 1)) \, zeta \, t) + Delta f (x^((0 tilde.op n - 1)) \, zeta \, t) + B (x^((0 tilde.op n - 1)) \, zeta \, t) u \, $)

其中 $n gt.eq 1$ 为整数，$x \,$$u in bb(R)^r$ 分别为状态向量和控制输入向量，$zeta in bb(R)^p$ 可表示参数向量、外部变量向量、时滞状态向量、未建模动态状态向量等；$f (x^((0 tilde.op n - 1)) \, zeta \, t) in bb(R)^r$ 是已知的充分光滑向量函数，而 $Delta f (x^((0 tilde.op n - 1)) \, zeta \, t) in bb(R)^r$ 是未知项，$B (x^((0 tilde.op n - 1)) \, zeta \, t) in bb(R)^(r times r)$ 是满足如下全驱条件的充分光滑矩阵函数：

*假设 4.1* $upright("det") B (X \, zeta \, t) eq.not 0$ 或 $oo \, thin thin forall X in bb(R)^(n r) \,$$zeta in bb(R)^p $ 且 $t gt.eq 0$。

从表面上看，上述假设 4.1 似乎很严格。而实际上，上述 FAS (4.1) 代表了“完全能控”系统的一类相当一般的模型，既可以通过物理建模得到，也可以通过从其他类型模型转换得到（Duan, 2020a, 2020b, 2021a, 2021b, 2021c, 2021d, 2021e）。

作为示范，我们再次指出，如下不确定性严格反馈系统（SFS）可以转换为 (4.1) 的形式：

#eqn("4.2", $ cases(dot(x)_1 = f_1 (x_1 \, zeta \, t) + Delta f_1 (x_1 \, zeta \, t) + G_1 x_2, dot(x)_2 = f_2 (x_1 \, x_2 \, zeta \, t) + Delta f_2 (x_1 \, x_2 \, zeta \, t) + G_2 x_3, med med med med dots.v, dot(x)_(n - 1) = f_(n - 1) (x_(1 tilde.op n - 1) \, zeta \, t) + Delta f_(n - 1) (x_(1 tilde.op n - 1) \, zeta \, t) + G_(n - 1) x_n, dot(x)_n = f_n (x_(1 tilde.op n) \, zeta \, t) + Delta f_n (x_(1 tilde.op n) \, zeta \, t) + G_n u) $)

其中 $x_i in bb(R)^r$，$i = 1 \, 2 \, dots.h \, n $ 为状态向量，$u in bb(R)^r$ 为控制输入，$f_i (x_(1 tilde.op i) \, zeta \, t)$ 和 $Delta f_i (x_(1 tilde.op i) \, zeta \, t) in bb(R)^r$，$i = 1 \, 2 \, dots.h \, n $ 为充分光滑向量函数，$G_i in bb(R)^(r times r)$，$i = 1 \, 2 \, dots.h \, n $ 为一组非奇异矩阵。根据 Duan (2021b) 中的定理 3.1 或 3.6，我们有如下简化结果。

*命题 4.1* 上述 SFS (4.2)，在 $G_i$，$i = 1 \, 2 \, dots.h \, n $ 非奇异的情况下，可以变换为如下形式

#eqn("4.3", $ z^((n)) = f (z^((0 tilde.op n - 1)) \, zeta \, t) + Delta f (z^((0 tilde.op n - 1)) \, zeta \, t) + L_n u \, $)

其中 $z = x_1$，且

#eqn("4.4", $ L_k = G_1 G_2 dots.h.c G_k \, thin k = 1 \, 2 \, dots.h \, n \, $)

#eqn("4.5", $ f \( z^(\( 0 tilde.op n - 1 \)) \, zeta \, t \) & = L_(0 tilde.op n - 1) mat(delim: "[", f_1^(\( n - 1 \)) \( z \, zeta \, t \); f_2^(\( n - 2 \)) \( z \, x_2 \, zeta \, t \); dots.v; dot(f)_(n - 1) \( x_(1 tilde.op n - 1) \, zeta \, t \); f_n \( x_(1 tilde.op n) \, zeta \, t \)) \,\
Delta f \( z^(\( 0 tilde.op n - 1 \)) \, zeta \, t \) & = L_(0 tilde.op n - 1) mat(delim: "[", Delta f_1^(\( n - 1 \)) \( z \, zeta \, t \); Delta f_2^(\( n - 2 \)) \( z \, x_2 \, zeta \, t \); dots.v; Delta dot(f)_(n - 1) \( x_(1 tilde.op n - 1) \, zeta \, t \); Delta f_n \( x_(1 tilde.op n) \, zeta \, t \)) \, $)

#eqn("4.6", $ f \( z^(\( 0 tilde.op n - 1 \)) \, zeta \, t \) & = L_(0 tilde.op n - 1) mat(delim: "[", f_1^(\( n - 1 \)) \( z \, zeta \, t \); f_2^(\( n - 2 \)) \( z \, x_2 \, zeta \, t \); dots.v; dot(f)_(n - 1) \( x_(1 tilde.op n - 1) \, zeta \, t \); f_n \( x_(1 tilde.op n) \, zeta \, t \)) \,\
Delta f \( z^(\( 0 tilde.op n - 1 \)) \, zeta \, t \) & = L_(0 tilde.op n - 1) mat(delim: "[", Delta f_1^(\( n - 1 \)) \( z \, zeta \, t \); Delta f_2^(\( n - 2 \)) \( z \, x_2 \, zeta \, t \); dots.v; Delta dot(f)_(n - 1) \( x_(1 tilde.op n - 1) \, zeta \, t \); Delta f_n \( x_(1 tilde.op n) \, zeta \, t \)) \, $)

其中 $L_0 = I $，并且在 (4.5)–(4.6) 中，$x_k \, #h(0em) k = 2 \, 3 \, dots.h \, n $ 及其导数均由某种变换给出或确定[见 Duan (2021b) 中的定理 3.1]。

类似地，通过 Duan (2021b) 中的定理 3.2、3.4 和 3.6 可以证明，Duan (2021b) 中提出的二阶及高阶 SFS，在适当加入不确定性后，也可以转换为 FAS (4.1) 的形式。

=== 4.1.2 具有确定性干扰的 FAS 模型

现在让我们考虑 $Delta f (x^((0 tilde.op n - 1)) \, zeta \, t)$ 是确定性外部扰动的情形。在这种情况下，我们可以假设

#eqn("4.7", $ Delta f (x^((0 tilde.op n - 1)) \, zeta \, t) = E d (t) \, $)

其中 $d (t) in bb(R)^p$ 是仅依赖于时间 $t$ 的外部扰动，$E in bb(R)^(r times p)$ 是已知常值分布矩阵。因此，不确定系统 (4.1) 变为如下具有确定性扰动的系统：

#eqn("4.8", $ x^((n)) = f (x^((0 tilde.op n - 1)) \, zeta \, t) + B (x^((0 tilde.op n - 1)) \, zeta \, t) u + E d (t) . $)

同样，上述 FAS (4.8) 既可以通过物理建模得到 [参见 Duan (2021b) 中的两个例子，以及第 4.4 节中的例子，也可以通过其他类型模型转换得到 (Duan, 2020a, 2020b, 2021a, 2021b)。

同时，取

#eq0($ Delta f_i (x_(1 tilde.op i) \, zeta \, t) = E_i d_i (t) \, quad i = 1 \, 2 \, dots.h \, n \, $)

在 (4.2) 中，其中 $d_i in bb(R)^p$ 和 $E_i in bb(R)^(r times p)$ 分别是外部扰动和常值分布矩阵，得到如下带扰动的 SFS：

#eqn("4.9", $ cases(dot(x)_1 = f_1 (x_1 \, zeta \, t) + G_1 x_2 + E_1 d_1, dot(x)_2 = f_2 (x_1 \, x_2 \, zeta \, t) + G_2 x_3 + E_2 d_2, med med med med dots.v, dot(x)_(n - 1) = f_(n - 1) (x_(1 tilde.op n - 1) \, zeta \, t) + G_(n - 1) x_n + E_(n - 1) d_(n - 1), dot(x)_n = f_n (x_(1 tilde.op n) \, zeta \, t) + G_n u + E_n d_n .) $)

按照命题 4.1，我们可以将上述 SFS 转换为如下形式的 FAS：

#eqn("4.10", $ z^((n)) = f (z^((0 tilde.op n - 1)) \, zeta \, t) + L_n u + d \, $)

其中 $L_n$ 和 $f (z^((0 tilde.op n - 1)) \, zeta \, t)$ 分别由 (4.4) 和 (4.5) 给出，且 $d (t)$ 由 (4.6) 确定为

#eqn("4.11", $ d (t) & = L_(0 tilde.op n - 1) mat(delim: "[", E_1 d ""_1^(\( n - 1 \)) \( t \); E_2 d_2^(\( n - 2 \)) \( t \); dots.v; E_(n - 1) dot(d)_(n - 1) \( t \); E_n d_n \( t \))\
 & = L_0 E_1 d_1^((n - 1)) + L_1 E_2 d_2^((n - 2)) + dots.h.c + L_(n - 1) E_n d_n . $)

类似地，通过 Duan (2021b) 中的定理 3.2、3.4 和 3.6 可以表明，Duan (2021b) 中提出的二阶及高阶 SFS 在加入扰动后，也可以转换为 (4.8) 的形式。

*注 4.1* 从 (4.11) 可以清楚地看出，当使用 FAS 方法进行设计时，一些常值扰动、斜率扰动等可能会自动消失。因此，FAS 方法本身具有一定的“自然”抗扰动特性。在某些情况下，受扰动系统的控制问题可以转化为无扰动控制问题 [参见 Duan (2021b) 中的例子]。

=== 4.1.3 具有动态扰动的 FAS 模型

受 (4.11) 形式的启发，我们引入如下带扰动的 FAS 模型：

#eqn("4.12", $ x^((n)) = f (x^((0 tilde.op n - 1)) \, zeta \, t) + B (x^((0 tilde.op n - 1)) \, zeta \, t) u + E d^((0 tilde.op k - 1)) (t) \, $)

其中扰动 $d in bb(R)^p$ 由某个外源系统生成

#eqn("4.13", $ d^((k)) + S_(0 tilde.op k - 1) d^((0 tilde.op k - 1)) = 0 \, $)

该系统也可以表示为如下状态空间形式：

#eqn("4.14", $ dot(d)^((0 tilde.op k - 1)) = Phi (S_(0 tilde.op k - 1)) d^((0 tilde.op k - 1)) . $)

这里我们指出，通常假设 $Phi (S_(0 tilde.op k - 1))$ 不是 Hurwitz 的，因为否则扰动 $d^((0 tilde.op k - 1))$ 最终会自动消失。

*例 4.1* 让我们考虑扰动

#eq0($ d (t) = c sin omega t \, $)

其中 $c$ 和 $omega$ 是两个正标量。注意

#eq0($ dot(d) (t) = c omega cos omega t \, quad dot.double(d) (t) = - c omega^2 sin omega t \, $)

这一特定扰动可以建模为

#eq0($ dot.double(d) (t) = - omega^2 d (t) \, $)

其可以表示为

#eqn("4.15", $ dot.double(d) (t) = S_(0 tilde.op 1) d^(\( 0 tilde.op 1 \)) (t) \, $)

其中

#eqn("4.16", $ S_(0 tilde.op 1) = [- omega^2 quad quad 0] . $)

模型 (4.15)–(4.16) 也可以等价地表示为以下状态空间形式：

#eqn("4.17", $ dot(d)^(\( 0 tilde.op 1 \)) (t) = Phi (S_(0 tilde.op 1)) d^(\( 0 tilde.op 1 \)) (t) \, $)

其中

#eq0($ Phi (S_(0 tilde.op 1)) = mat(delim: "[", 0, 1; - omega^2, 0) . $)

请注意，由于 $d (t)$ 是干扰信号，动态模型 (4.15) 或 (4.17) 的初值通常假设为未知。在某些情况下，甚至参数 $omega$ 也假设为未知 $triangle.filled.small.l$

*注 4.2* 对于具有确定性干扰的全驱系统模型 (4.8) 和具有动态干扰的全驱系统模型 (4.12)–(4.13)，至少对于二阶系统情形存在许多实际例子。对于具有确定性干扰的全驱系统模型 (4.8)，由于不知道关于干扰的进一步信息，我们旨在考虑干扰抑制问题。对于具有动态干扰的全驱系统模型 (4.12)–(4.13)，我们可以基于干扰的动态模型实现渐近干扰解耦。

== 4.2 干扰抑制

给系统 (4.8) 添加一个输出方程，得到以下全驱系统模型：

#eqn("4.18", $ cases(x^((n)) = f (x^((0 tilde.op n - 1)) \, zeta \, t) + B (x^((0 tilde.op n - 1)) \, zeta \, t) u + E d (t), y = C x^((0 tilde.op n - 1))) $)

其中 $y in bb(R)^m$ 是系统输出，$C in bb(R)^(m times n r)$ 是常值测量矩阵。

在本节中，我们将考虑上述系统 (4.18) 的干扰抑制问题。

=== 4.2.1 问题描述

对于上述带有干扰 $d (t)$ 的高阶系统 (4.18)，如果我们设计以下控制律：

#eqn("4.19", $ cases(u = - B^(- 1) (x^((0 tilde.op n - 1)) \, zeta \, t) [f (x^((0 tilde.op n - 1)) \, zeta \, t) + u_0], u_0 = A_(0 tilde.op n - 1) x^((0 tilde.op n - 1)) - v) $)

那么容易验证闭环系统为

#eqn("4.20", $ cases(x^((n)) + A_(n - 1) x^((n - 1)) + dots.h.c + A_1 dot(x) + A_0 x = v + E d, y = C x^((0 tilde.op n - 1))) $)

它也可以更紧凑地改写为

#eqn("4.21", $ cases(x^((n)) + A_(0 tilde.op n - 1) x^((0 tilde.op n - 1)) = v + E d, y = C x^((0 tilde.op n - 1)) .) $)

进一步记

#eqn("4.22", $ B_c = mat(delim: "[", 0; I_r) in bb(R)^(n r times r) . $)

那么上述式 (4.21) 也可以等价地变换为以下状态空间形式：

#eqn("4.23", $ cases(dot(x)^((0 tilde.op n - 1)) = Phi (A_(0 tilde.op n - 1)) x^((0 tilde.op n - 1)) + B_c v + B_c E d, y = C x^((0 tilde.op n - 1)) .) $)

上述推导陈述了一个非常重要的事实：一旦非线性系统被表示为全驱系统模型，就可以利用全驱系统模型的全驱特性容易地为该系统设计控制器，并且闭环系统成为一个

受同一干扰的线性时不变系统。因此，非线性全驱系统的干扰抑制问题就转化为线性系统的干扰抑制问题。

基于上述准备，本节要考虑的干扰抑制问题是设计矩阵 $A_(0 tilde.op n - 1)$，使得上述线性系统 (4.23) 具有抗干扰性能。这可表述如下。

*问题 4.1* 对于给定的 FAS (4.18)，确定控制律 (4.19) 中的系数矩阵 $A_(0 tilde.op n - 1)$，使得

#eqn("4.24", $ J_(*) = ∥G_(d y) (s)∥_(*) \, upright(" ") * upright(" ") = 2 upright("或") oo \, $)

最小化，其中 $G_(d y) (s)$ 是由下式定义的从 $d$ 到 $y$ 的传递函数：

#eqn("4.25", $ G_(d y) (s) = C (s I - Phi (A_(0 tilde.op n - 1)))^(- 1) B_c E . $)

由于由 (4.24)–(4.25) 确定的问题是一个标准的线性系统 H $""_oo$ 或 H $""_2$ 问题，许多现有方法可以直接应用，例如 Riccati 方程方法 (Zhou et al., 1994; Doyle et al., 1994) 以及线性矩阵不等式 (LMI) 方法 [参见，例如，Duan and Yu (2013)]。在本节中，我们将给出 H $""_2$ 问题的一种完整参数化方法。其思路是首先建立 $A_(0 tilde.op n - 1)$ 的完整参数化解，然后基于 $∥G_(d y) (s)∥_2$ 的一般参数化解中存在的参数 $Z$ 和 $F$，给出 $A_(0 tilde.op n - 1)$ 的参数化表达式。

=== 4.2.2 预备知识

为推导我们的主要结果，需要三个预备结果。第一个关于下列 GSE 的解：

#eqn("4.26", $ Phi (0_(0 tilde.op n - 1)) V + B_c W = V F . $)

*引理 4.1* 对于任意选定的矩阵 $F in bb(R)^(q times q) $，满足上述方程 (4.26) 的所有矩阵 $W in bb(R)^(r times q)$ 和 $V in bb(R)^(n r times q)$ 均由下式给出：

#eqn("4.27", $ cases(V = V (Z \, F) = mat(delim: "[", Z; Z F; dots.v; Z F^(n - 1)), W = W (Z \, F) = Z F^n) $)

其中 $Z in bb(R)^(r times q)$ 是任意参数矩阵。

上述结果可通过使用 Duan (2015, p. 120) 中关于 GSE 的参数化解的定理 4.3 轻松证明。

第二个预备结果根据李雅普诺夫矩阵方程的解给出了传递函数 H $""_2$ 范数的解析表达式 [参见，例如，Duan and Yu (2013, p. 140) 中的引理 5.1]。

*引理 4.2* 设 $A in bb(R)^(n times n)$,$med B in bb(R)^(n times r)$,$C in bb(R)^(m times n)$ 且 $A$ 为 Hurwitz。则

#eq0($ ∥C (s I_n - A)^(- 1) B∥_2^2 = upright("trace") (C P_1 C^(upright(T))) = upright("trace") (B^(upright(T)) P_2 B) \, $)

其中 $P_1$ 和 $P_2$ 是李雅普诺夫方程

#eq0($ A P_1 + P_1 A^(upright(T)) = - B B^(upright(T)) \, $)

以及

#eq0($ A^(upright(T)) P_2 + P_2 A = - C^(upright(T)) C \, $)

的唯一正定解，分别为。

引入与方阵 $Phi in bb(R)^(n times n)$ 相关的下列记号：

#eq0($ upright("det") (s I_n + Phi) eq.delta sum_(i = 0)^n c_i^Phi s^i \, thin thin upright("adj") (s I_n + Phi^(upright(T))) eq.delta sum_(i = 0)^(n - 1) C_i^Phi s^i . $)

于是我们得到如下结果，它由 Duan (2015, p. 356) 中的定理 9.2 简化得到。

*引理 4.3* 若 $Phi in bb(R)^(n times n)$ 为 Hurwitz，则对于任意正定矩阵 $Q in bb(R)^(n times n) $，李雅普诺夫方程

#eq0($ Phi^(upright(T)) P + P Phi = - Q $)

有唯一解，由下式给出：

#eqn("4.28", $ P = - sum_(i = 0)^(n - 1) C_i^Phi Q P_0^(- 1) Phi^i \, $)

其中

#eqn("4.29", $ P_0 = sum_(i = 0)^n c_i^Phi Phi^i . $)

=== 4.2.3 参数化解

现在让我们转而考虑 H $""_2$ 问题的解。

$A_(0 tilde.op n - 1)$ 的显式解

为了推导控制器 (4.19) 中系数矩阵 $A_(0 tilde.op n - 1)$ 的参数化解，可以直接使用命题 1.1，其可简要重述如下。

*定理 4.1* 对于任意选定的矩阵 $F in bb(R)^(n r times n r) $，所有矩阵 $A_(0 tilde.op n - 1)$ 和 $V in bb(R)^(n r times n r)$ 满足 $det V eq.not 0$ 和

#eqn("4.30", $ Phi (A_(0 tilde.op n - 1)) = V F V^(- 1) $)

由 (4.27) 和

#eqn("4.31", $ A_(0 tilde.op n - 1) = - Z F^n V^(- 1) (Z \, F) \, $)

其中 $Z in bb(R)^(r times n r)$ 是满足

#eqn("4.32", $ det V (Z \, F) eq.not 0 . $)

#eqn("4.33", $ Phi (A_(0 tilde.op n - 1)) V = V F . $)

进一步，引入变量

#eqn("4.34", $ W = - A_(0 tilde.op n - 1) V \, $)

并且鉴于

#eqn("4.35", $ Phi (A_(0 tilde.op n - 1)) = Phi (0_(0 tilde.op n - 1)) - B_c A_(0 tilde.op n - 1) \, $)

我们可以将上述式 (4.33) 等价地转换为 (4.26) 的形式。因此，由引理 4.1 可知，所有矩阵 $V$ 和 $W$ 均由 (4.27) 给出，而式 (4.31) 随后可由 (4.34) 进一步求解。

*注 4.3* 上述定理清晰地建立了控制器 (4.19) 的一般参数化解，其可任意配置闭环系统 (4.23) 的期望特征结构。它实际上是线性系统 $[Phi (0_(0 tilde.op n - 1)) \, B_c]$ 中特征结构配置 (ESA) 的一个结果，该问题在 Duan (2020a) 中被称为“基本问题”[另见 Duan(2020b)，或参见 Duan (2021b, 2021c)]，

$∥G_(d y) (s)∥_2$ 的参数化表达式

基于引理 4.2 和 4.3 以及定理 4.1，可以得到以下结果，它给出了传递函数 (4.25) 的 H $""_2$ 范数的参数化表达式。

*定理 4.2* 设 $F in bb(R)^(n r times n r)$ 为给定的 Hurwitz 矩阵，且 $f_i in bb(R)$ 和 $F_i in bb(R)^(n r times n r) \, i = 0 \, 1 \, 2 \, dots.h \, n r $ 由

#eqn("4.36", $ det (s I + F) = sum_(i = 0)^(n r) f_i s^i \, $)

和

#eqn("4.37", $ upright("adj") (s I + F) = sum_(i = 0)^(n r - 1) F_i s^i \, $)

分别。如果 FAS (4.18) 的控制律取为 (4.19)，且 $A_(0 tilde.op n - 1)$ 由 (4.31) 给出，则我们有

#eqn("4.38", $ ∥G_(d y) (s)∥_2^2 & = upright("trace") ((C V) P_1 (C V)^(upright(T)))\
 & = upright("trace") ((V^(- 1) B_c E)^(upright(T)) P_2 (V^(- 1) B_c E)) \, $)

其中 $V$ 由 (4.27) 给出，并且

#eqn("4.39", $ cases(P_1 = - sum_(i = 0)^(n r - 1) F_i (V^(- 1) B_c E) (V^(- 1) B_c E)^(upright(T)) P_10^(- 1) (F^(upright(T)))^i, P_2 = - sum_(i = 0)^(n r - 1) F_i^(upright(T)) (C V)^(upright(T)) (C V) P_20^(- 1) F^i) $)

其中

#eqn("4.40", $ P_10 = sum_(i = 0)^(n r) f_i (F^(upright(T)))^i \, med med P_20 = sum_(i = 0)^(n r) f_i F^i . $)

*证明* 当控制律 (4.19)（其中 $A_(0 tilde.op n - 1)$ 按 (4.31) 选取）应用于系统 (4.18) 时，可以得到闭环系统，并将其重写为状态空间形式 (4.23)。由定理 4.1 可知 (4.30) 成立。因此，将 (4.30) 代入 (4.25)，得到

#eqn("4.41", $ G_(d y) (s) = C V (s I - F)^(- 1) V^(- 1) B_c E . $)

考虑到矩阵 $F$ 为 Hurwitz，存在唯一的正定解 $P_1$ 和 $P_2$ 满足李雅普诺夫方程

#eqn("4.42", $ F P_1 + P_1 F^(upright(T)) = - V^(- 1) B_c E E^(upright(T)) B_c^(upright(T)) V^(- upright(T)) \, $)

以及

#eqn("4.43", $ F^(upright(T)) P_2 + P_2 F = - V^(upright(T)) C^(upright(T)) C V \, $)

分别。根据引理 4.3，由 (4.39)–(4.40) 给出的矩阵 $P_1$ 和 $P_2$ 分别是李雅普诺夫方程 (4.42) 和 (4.43) 的解。因此，由引理 4.2 可知，$∥G_(d y) (s)∥_2^2$ 由 (4.38)–(4.40) 给出。证明完成。

借助上述两个定理，可以通过优化设计参数 $F$ 和 $Z$ 以最小化 $∥G_(d y) (s)∥_2^2 .$，从而找到系统 (4.18) 中经由控制器 (4.19) 的干扰抑制问题的解。显然，参数化方法的一个优点是，容易将附加指标与这个 H $""_2$ 指标一起综合优化。

在应用中，只需选择 $F$ 为具有负对角元素的对角矩阵。在期望复特征值的情况下，我们可以有如下块

#eqn("4.44", $ mat(delim: "[", - a, - b; b, - a) \, $)

其中 $a$ 和 $b$ 是两个正标量，作为 $F .$ 中的一个对角块包含在内。

显然，在 $F $ 的选择中有相当多的自由度（DOFs），而另一方面，我们还有参数矩阵 $Z $，它提供 $r^2 n$ 个自由度。所有这些自由度都可以进一步利用来实现系统的附加性能（Duan, 1992a, 1993a; Duan et al., 2000; Duan & Zhao, 2020）。

== 4.3 渐近干扰解耦

向系统 (4.12) 添加两个输出方程，并将系统中的状态 $x^((0 tilde.op n - 1))$ 替换为测量输出 $y_m$，得到如下 FAS：

#eqn("4.45", $ cases(x^((n)) = f (y_m \, zeta \, t) + B (y_m \, zeta \, t) u + E d^((0 tilde.op k - 1)) (t), y_m = C_m x^((0 tilde.op n - 1)), y_r = C_r x^((0 tilde.op n - 1)) + E_r d^((0 tilde.op k - 1)) (t)) $)

其中 $y_m in bb(R)^(m_1)$ 是测量输出，$y_r in bb(R)^(m_2)$ 是被调节输出，$C_m \,$$C_r$ 和 $E_r$ 是适当维数的系数矩阵，且干扰 $d in bb(R)^p$ 由外源系统 (4.13) 生成，或等价地，由状态空间系统 (4.14) 生成。

在本节中，考虑通过动态输出反馈在上述系统 (4.45) 中实现渐近干扰解耦。目的是找到一种控制律，对具有由外源系统 (4.13) 生成的干扰 $y_m $ 的给定 FAS (4.45)，采用测量输出 $d$ 的反馈，使得以下渐近输出调节要求

#eqn("4.46", $ lim_(t arrow.r oo) y_r (t) = 0 $)

对任意初始值 $x^((0 tilde.op n - 1)) (0) \, med zeta (0)$ 和 $d^((0 tilde.op k - 1)) (0) .$ 均满足。

为解决该问题，我们还需要一些预备结果。

=== 4.3.1 预备结果

我们首先给出一个关于线性系统中干扰解耦的结果。

线性系统中的干扰解耦

考虑以下线性系统：

#eqn("4.47", $ cases(dot(x) = A x + B u + E_w w, y = C_y x, e = C_e x + D_(e w) w) $)

其中 $E_w$、$C_y$、$C_e$ 和 $D_(e w)$ 是适当维数的已知矩阵；$x in bb(R)^n$ 和 $med u in bb(R)^r$ 分别为状态和控制输入；$y in bb(R)^(m_1)$ 和 $e in bb(R)^(m_2)$ 分别为量测输出和被调输出；$w in bb(R)^p$ 是由外源系统产生的干扰

#eqn("4.48", $ dot(w) = S w \, $)

其中矩阵 $S$ 通常不是 Hurwitz 的，因为否则干扰 $w$ 会自行消失。此外，假设系统系数矩阵满足以下条件。

*假设 4.2* 矩阵对 $(A \, B)$ 是可镇定的。

*假设 4.3* 矩阵对 $\( tilde(A) \, tilde(C) \)$ 是可检测的，其中

#eq0($ tilde(A) = mat(delim: "[", A, quad E_w; 0, S) \, med tilde(C) = mat(delim: "[", C_y, quad 0) . $)

以下引理是 Saberi et al. (2012, p. 25) 中定理 2.4.1 的简化版本 [另见 Duan (2015, p. 51) 中的定理 2.6]，它给出了线性系统 (4.47) 的一个基本输出调节结果。

*引理 4.4* 假设系统 (4.47) 满足假设 4.2–4.3。设该系统的控制律设计为

#eqn("4.49", $ cases(mat(delim: "[", dot(hat(x)); dot(hat(w))) = mat(delim: "[", A, E_w; 0, S) mat(delim: "[", hat(x); hat(w)) + mat(delim: "[", B; 0) u + mat(delim: "[", K_A; K_S) (C_y hat(x) - y), u = mat(delim: "[", K thin thin, Gamma - K Pi) mat(delim: "[", hat(x); hat(w))) $)

其中 $K \, med K_A$ 和 $K_S$ 是任意矩阵，使得

#eqn("4.50", $ A + B K quad "和" quad mat(delim: "[", A + K_A C_y, E_w; K_S C_y, S) $)

两者均为 Hurwitz；$Gamma$ 和 $Pi$ 是以下矩阵方程的解：

#eqn("4.51", $ A Pi + B Gamma + E_w = Pi S \, $)

#eqn("4.52", $ C_e Pi + D_(e w) = 0 . $)

则，

#li([1.], [#set par(first-line-indent: 0pt); 闭环系统 #parbreak #eqn("4.53", $ mat(delim: "[", dot(x); dot(hat(x)); dot(hat(w))) = mat(delim: "[", A, B K, A_2; - K_A C_y quad, A_1, quad E_w + A_2; - K_S C_y quad, K_S C_y, S) mat(delim: "[", x; hat(x); hat(w)) \, $) #parbreak 是内部渐近稳定的，其中 #parbreak #eq0($ A_1 = A + K_A C_y + B K \, $) #parbreak 以及 #parbreak #eq0($ A_2 = B (Gamma - K Pi) \; $)])
#v(0.2em)
#li([2.], [#set par(first-line-indent: 0pt); 渐近输出调节要求 #parbreak #eqn("4.54", $ lim_(t arrow.r oo) e (t) = 0 $) #parbreak 对任意初值 $x (0) \, hat(x) (0) \,$$w (0) a n d thin hat(w) \( 0 \) .$ 成立。])
#v(0.2em)

广义 Sylvester 方程的求解

在本小节中，我们给出如下非齐次 GSE 的一般参数化解：

#eqn("4.55", $ Phi (0_(0 tilde.op n - 1)) Pi + B_c Gamma = Pi F + B_c R . $)

*引理 4.5* 设 $F in bb(C)^(q times q) \,$$R in bb(R)^(r times q)$。则所有满足式 (4.55) 的矩阵 $Pi in bb(C)^(n r times q)$ 和 $Gamma in bb(C)^(r times q)$ 由下式给出

#eqn("4.56", $ Pi = mat(delim: "[", Z; Z F; dots.v; Z F^(n - 1)) \, quad Gamma = R + Z F^n \, $)

其中 $Z in bb(R)^(r times q)$ 为任意参数矩阵。

*证明* 显然，上述 GSE (4.55) 的齐次方程为式 (4.26)。设 $(V \, W)$ 为齐次 GSE (4.26) 的一般解，$(Pi_0 \, Gamma_0)$ 为上述 GSE (4.55) 的一个特解，则易知上述非齐次方程 (4.55) 的一般解 $(Pi \, Gamma)$ 由下式给出

#eqn("4.57", $ Pi = Pi_0 + V \, quad Gamma = Gamma_0 + W . $)

由引理 4.1 可知，齐次 GSE (4.26) 的一般解由 (4.27) 给出。进一步，容易验证上述非齐次 GSE (4.55) 的一个特解由下式给出

#eqn("4.58", $ Pi_0 = 0 \, quad Gamma_0 = R . $)

因此，一般解 (4.56) 立即由 (4.27)、(4.57) 和 (4.58) 得出。

=== 4.3.2 参数化解

显然，$(Phi (0_(0 tilde.op n - 1)) \, B_c)$ 是能控的。进一步记

#eqn("4.59", $ Phi_E = mat(delim: "[", Phi (0_(0 tilde.op n - 1)), B_c E; 0, Phi (S_(0 tilde.op k - 1))) \, med C_E = mat(delim: "[", C_m thin, 0) \, $)

那么还需要如下假设：

*假设 4.4* 由 (4.59) 定义的矩阵对 $(Phi_E \, C_E)$ 是可检测的。

让我们为全驱系统 (4.45) 引入以下控制律：

#eqn("4.60", $ cases(mat(delim: "[", dot(hat(x))^((0 tilde.op n - 1)); dot(hat(d))^((0 tilde.op k - 1))) = mat(delim: "[", Phi (0_(0 tilde.op n - 1)), B_c E; 0, Phi (S_(0 tilde.op k - 1))) mat(delim: "[", hat(x)^((0 tilde.op n - 1)); hat(d)^((0 tilde.op k - 1))) + mat(delim: "[", B_c; 0) v, med med med med med med med med med med med med med med med med med med med med med med med med med med med med med + mat(delim: "[", L_x; L_d) (C_m hat(x)^((0 tilde.op n - 1)) - y_m), v = mat(delim: "[", - K_(0 tilde.op n - 1) quad, Gamma + K_(0 tilde.op n - 1) Pi) mat(delim: "[", hat(x)^((0 tilde.op n - 1)); hat(d)^((0 tilde.op k - 1))), u = - B^(- 1) (y_m \, zeta \, t) (f (y_m \, zeta \, t) - v)) $)

其中

#eqn("4.61", $ cases(K_(0 tilde.op n - 1) = - Z_1 F_1^n V^(- 1) (F_1 \, Z_1), V (F_1 \, Z_1) = mat(delim: "[", Z_1; Z_1 F_1; dots.v; Z_1 F_1^(n - 1))) $)

以及

#eqn("4.62", $ cases(Pi = mat(delim: "[", Z_2; Z_2 Phi (S_(0 tilde.op k - 1)); dots.v; Z_2 Phi^(k - 1) (S_(0 tilde.op k - 1))), Gamma = - E + Z_2 Phi^k (S_(0 tilde.op k - 1))) $)

其中 $F_1 in bb(C)^(n r times n r) \,$$Z_1 in bb(R)^(r times n r)$ 和 $Z_2 in bb(R)^(r times k p)$ 为某些参数矩阵。应用引理 4.1、4.4 和 4.5，可得以下结果。

*定理 4.3* 考虑全驱系统 (4.45)，其干扰 $d (t)$ 由 (4.13) 生成，并满足假设 4.1 和 4.4。若控制律取为 (4.60)–(4.62)，其中参数矩阵 $L_x$,$L_d \,$$F_1 \, med Z_1$ 和 $Z_2$ 满足以下条件：

#li([1.], [#set par(first-line-indent: 0pt); $L_x$ 和 $L_d$ 是任意矩阵，使得 #parbreak #eqn("4.63", $ A_(c e) = mat(delim: "[", Phi (0_(0 tilde.op n - 1)), B_c E; 0, Phi (S_(0 tilde.op k - 1))) + mat(delim: "[", L_x; L_d) mat(delim: "[", C_m, 0) $) #parbreak 稳定；])
#v(0.2em)
#li([2.], [#set par(first-line-indent: 0pt); 参数 $F_1$ 是 Hurwitz 的，并且与参数 $Z_1 $ 一起还满足条件 $det V (F_1 \, Z_1) eq.not 0$；以及])
#v(0.2em)
#li([3.], [#set par(first-line-indent: 0pt); 由 (4.62) 给出的 $Z_2$ 和 $Pi$ 表达式中的参数 $Gamma$ 满足 #parbreak #eqn("4.64", $ C_r mat(delim: "[", Z_2; Z_2 Phi (S_(0 tilde.op k - 1)); dots.v; Z_2 Phi^(k - 1) (S_(0 tilde.op k - 1))) + E_r = 0 . $) #parbreak 则以下闭环系统是内部渐近稳定的： #parbreak #eqn("4.65", $ mat(delim: "[", dot(x)^((0 tilde.op n - 1)); dot(hat(x))^((0 tilde.op n - 1)); dot(hat(d))^((0 tilde.op k - 1))) = mat(delim: "[", Phi (0_(0 tilde.op n - 1)), - B_c K_(0 tilde.op n - 1), A_(c 2); - L_x C_m, A_(c 1), B_c E + A_(c 2); - L_d C_m, L_d C_m, Phi (S_(0 tilde.op k - 1))) mat(delim: "[", x^((0 tilde.op n - 1)); hat(x)^((0 tilde.op n - 1)); hat(d)^((0 tilde.op k - 1))) \, $) #parbreak 其中 #parbreak #eq0($ A_(c 1) & = Phi (0_(0 tilde.op n - 1)) + L_x C_m - B_c K_(0 tilde.op n - 1) \,\
A_(c 2) & = B_c (Gamma + K_(0 tilde.op n - 1) Pi) . $) #parbreak 此外，对于任意初始值 $x^((0 tilde.op n - 1)) (0) \, med zeta (0)$ 和 $d^((0 tilde.op k - 1)) (0)$，以下渐近输出调节要求总是满足： #parbreak #eqn("4.66", $ lim_(t arrow.r oo) y_r (t) = 0 . $)])
#v(0.2em)

*证明* 若取以下控制律

#eqn("4.67", $ u = - B^(- 1) (y_m \, zeta \, t) (f (y_m \, zeta \, t) - v) \, $)

则相应的闭环系统由下式给出

#eqn("4.68", $ cases(x^((n)) = E d^((0 tilde.op k - 1)) + v, y_m = C_m x^((0 tilde.op n - 1)), y_r = C_r x^((0 tilde.op n - 1)) + E_r d^((0 tilde.op k - 1)) .) $)

上述式 (4.68) 也可等价地改写为以下状态空间形式：

#eqn("4.69", $ cases(dot(x)^((0 tilde.op n - 1)) = Phi (0_(0 tilde.op n - 1)) x^((0 tilde.op n - 1)) + B_c v + B_c E d^((0 tilde.op k - 1)), y_m = C_m x^((0 tilde.op n - 1)), y_r = C_r x^((0 tilde.op n - 1)) + E_r d^((0 tilde.op k - 1)) .) $)

注意到上述 (4.69) 现在是一个 LTI 系统。对上述系统 (4.69) 应用引理 4.4，我们可以设计以下控制器 $v$ 以满足渐近输出调节要求 (4.46)：

#eqn("4.70", $ cases(mat(delim: "[", dot(hat(x))^((0 tilde.op n - 1)); dot(hat(d))^((0 tilde.op k - 1))) = mat(delim: "[", Phi (0_(0 tilde.op n - 1)), B_c E; 0, Phi (S_(0 tilde.op k - 1))) mat(delim: "[", hat(x)^((0 tilde.op n - 1)); hat(d)^((0 tilde.op k - 1))) + mat(delim: "[", B_c; 0) v, med med med med med med med med med med med med med med med med med med med med med med med med med med med + mat(delim: "[", L_x; L_d) (C_m hat(x)^((0 tilde.op n - 1)) - y_m), v = mat(delim: "[", - K_(0 tilde.op n - 1) quad, Gamma + K_(0 tilde.op n - 1) Pi) mat(delim: "[", hat(x)^((0 tilde.op n - 1)); hat(d)^((0 tilde.op k - 1)))) $)

其中矩阵 $L_x$ 和 $L_d$ 满足定理中的第一个条件，$K_(0 tilde.op n - 1)$ 使矩阵 $Phi (K_(0 tilde.op k - 1))$ 稳定，而 $Pi$ 和 $Gamma$ 是两个满足方程的矩阵

#eqn("4.71", $ Phi (0_(0 tilde.op n - 1)) Pi + B_c Gamma = Pi Phi (S_(0 tilde.op k - 1)) - B_c E \, $)

以及

#eqn("4.72", $ C_r Pi + E_r = 0 . $)

将上述控制器 (4.70) 与 (4.67) 结合得到控制器 (4.60)。此外，容易看出以下三个事实成立：

#li([1.], [#set par(first-line-indent: 0pt); 根据定理 4.1，使 $K_(0 tilde.op n - 1)$ 稳定的矩阵 $Phi (K_(0 tilde.op k - 1))$ 由 (4.61) 给出，其中参数 $F_1$ 为 Hurwitz 的，且参数矩阵 $F_1$ 和 $Z_1$ 满足条件 $det V (F_1 \, Z_1) eq.not 0$；])
#v(0.2em)
#li([2.], [#set par(first-line-indent: 0pt); 应用引理 4.5，将 $F$ 和 $R$ 分别替换为 $Phi (S_(0 tilde.op k - 1))$ 和 $- E $，容易证明由 (4.62) 给出的矩阵 $Pi$ 和 $Gamma$ 满足上述非齐次 GSE (4.71)；并且])
#v(0.2em)
#li([3.], [#set par(first-line-indent: 0pt); 当矩阵 $Pi$ 和 $Gamma$ 由 (4.62) 给出时，矩阵方程 (4.72) 等价于条件 (4.64)。])
#v(0.2em)

由上述三个事实，立即得到定理的结论。

*注 4.4* 上述定理为 FAS (4.45) 中的干扰解耦问题提供了一种参数化方法。设计自由度由参数 $F_1 in bb(C)^(n r times n r) \,$$Z_1 in bb(R)^(r times n r)$ 和 $Z_2 in bb(R)^(r times k p) $ 显式给出，这些参数可进一步适当选取以满足闭环系统的附加性能要求。还应注意，满足上述定理 4.3 中第一个条件的 $L_x$ 和 $L_d$ 的显式参数化解，也可以利用线性系统的状态反馈 ESA 结果 (Duan, 1992b, 1993b, 1998, 2004, 2005) 容易地建立。我们指出，在满足定理中第一个条件的 $L_x$ 和 $L_d$ 的解中通常也存在某些自由度，而动态状态反馈的情形将在下一小节进一步讨论。

=== 4.3.3 动态状态反馈情形

在 $C_m = I_(n r) $ 的情形下，我们有 $y_m = x^((0 tilde.op n - 1))$，并且控制器 (4.60) 变为动态状态反馈控制器。在本小节中，我们旨在进一步给出在动态状态反馈情形下满足定理 4.3 中第一个条件的 $L_x$ 和 $L_d$ 设计的参数化解。

首先，让我们给出由以下定义的矩阵对 $(Phi_E \, C_I)$ 的能观性（能检测性）的一个充要条件。

#eqn("4.73", $ Phi_E = mat(delim: "[", Phi (0_(0 tilde.op n - 1)), B_c E; 0, Phi (S_(0 tilde.op k - 1))) \, med C_I = mat(delim: "[", I_(n r) thin, 0) . $)

*定理 4.4* 由 (4.73) 定义的矩阵对 $(Phi_E \, C_I)$ 是能观的（能检测的），当且仅当 $(Phi (S_(0 tilde.op k - 1)) \, E)$ 是能观的（能检测的）。

*证明* 鉴于 (4.22) 中给出的 $B_c$ 的表达式，我们有

#eqn("4.74", $ &  & upright("rank") mat(delim: "[", s I_(n r + k p) - Phi_E; C_I)\
 & = upright("rank") mat(delim: "[", s I_(n r) - Phi (0_(0 tilde.op n - 1)), - B_c E; 0, s I_(k p) - Phi (S_(0 tilde.op k - 1)); I_(n r) thin, 0)\
 & = upright("rank") mat(delim: "[", 0, B_c E; 0, s I_(k p) - Phi (S_(0 tilde.op k - 1)); I_(n r) thin, 0)\
 & = upright("rank") mat(delim: "[", 0, 0; 0, E; 0, s I_(k p) - Phi (S_(0 tilde.op k - 1)); I_(n r) thin, 0) \, forall s in bb(C) . $)

这意味着

#eqn("4.75", $ &  & upright("rank") mat(delim: "[", s I_(n r + k p) - Phi_E; C_I)\
 & = n r + upright("rank") mat(delim: "[", s I_(k p) - Phi (S_(0 tilde.op k - 1)); E) \, med forall s in bb(C) . $)

因此，根据著名的 PBH（Popov-Belevitch-Hautus）准则，结论成立。

若矩阵对 $(Phi (S_(0 tilde.op k - 1)) \, E)$ 是能观的，则由 Duan (2015) 可知，存在一对多项式矩阵 $N (s) in bb(R)^(k p times n r) [s]$ 和 $D (s) in bb(R)^(n r times n r) [s]$ 满足以下广义右互质分解（RCF）：

#eqn("4.76", $ [s I_(k p) - Phi^(upright(T)) (S_(0 tilde.op k - 1))] N (s) = E^(upright(T)) D (s) . $)

若记 $D (s) = [d_(i j) (s)]$ 且

#eqn("4.77", $ omega = max {deg (d_(i j) (s)) \, med i \, j = 1 \, 2 \, dots.h \, n r} \, $)

则 $N (s)$ 和 $D (s)$ 可写成如下形式

#eqn("4.78", $ cases(N (s) = sum_(i = 0)^omega N_i s^i \, med N_i in bb(R)^(k p times n r), D (s) = sum_(i = 0)^omega D_i s^i \, med D_i in bb(R)^(n r times n r) .) $)

有了上述准备，可以陈述以下结果。

*定理 4.5* 假设 $Phi_E$ 和 $C_I$ 由 (4.73) 给出，且 $(Phi (S_(0 tilde.op k - 1)) \, E)$ 是能观的。设 $N (s)$ 和 $D (s)$ 是形如 (4.78) 且满足 RCF (4.76) 的一对右互质多项式矩阵，$F_0 in R^((n r + k p) times (n r + k p))$ 为给定的 Hurwitz 矩阵。则满足 的所有增益矩阵 $L_x$ 和 $L_d$ 以及非奇异矩阵 $T$

#eqn("4.79", $ (Phi_E + mat(delim: "[", L_x; L_d) C_I)^(upright(T)) = T F_0 T^(- upright(1)) \, $)

可由下式给出

#eqn("4.80", $ cases(mat(delim: "[", L_x; L_d) = T^(- upright(T)) G^(upright(T)), T = sum_(i = 0)^omega mat(delim: "[", D_i; N_i) Z_0 F_0^i, G = sum_(i = 0)^(omega + 1) [D_(i - 1) - Phi^(upright(T)) (0_(0 tilde.op n - 1)) D_i] Z_0 F_0^i) $)

其中

#eqn("4.81", $ D_(omega + 1) = D_(- 1) = 0 \, $)

且 $Z_0 in bb(R)^(n r times (n r + k p))$ 是一个参数矩阵，满足

#eqn("4.82", $ det (sum_(i = 0)^omega mat(delim: "[", D_i; N_i) Z_0 F_0^i) eq.not 0 . $)

*证明* 若取

#eqn("4.83", $ hat(N) (s) = mat(delim: "[", D (s); N (s)) $)

且

#eqn("4.84", $ hat(D) (s) = [s I_(n r) - Phi^(upright(T)) (0_(0 tilde.op n - 1))] D (s) \, $)

则利用关系式 (4.76) 容易验证

#eqn("4.85", $ (s I_(n r + k p) - Phi_E^(upright(T))) hat(N) (s) = C_I^(upright(T)) hat(D) (s) . $)

进一步注意到

#eqn("4.86", $ mat(delim: "[", hat(N) (s); hat(D) (s)) = mat(delim: "[", D (s); N (s); (s I_(n r) - Phi^(upright(T)) (0_(0 tilde.op n - 1))) D (s)) \, $)

$hat(N) (s)$ 和 $hat(D) (s)$ 显然右互质，因为 $D (s)$ 和 $N (s)$ 右互质。因此上述 (4.85) 是矩阵对 $(Phi_E^(upright(T)) \, C_I^(upright(T))) .$ 的一个广义 RCF。

鉴于 (4.81)，$hat(N) (s)$ 和 $hat(D) (s)$ 显然可以改写为如下形式

#eqn("4.87", $ hat(N) (s) = sum_(i = 0)^omega mat(delim: "[", D_i; N_i) s^i \, $)

且

#eqn("4.88", $ hat(D) (s) & = [s I_(n r) - Phi^(upright(T)) (0_(0 tilde.op n - 1))] sum_(i = 0)^omega D_i s^i\
 & = sum_(i = 0)^(omega + 1) [D_(i - 1) - Phi^(upright(T)) (0_(0 tilde.op n - 1)) D_i] s^i \, $)

分别。因此由 Duan (2015) 中的定理 2.1 和 4.3 可知，所有满足 (4.79) 的矩阵 $L_x$ 和 $L_d$ 均可由 (4.80) 给出，其中 $Z_0 in bb(R)^(n r times (n r + k p))$ 是满足约束 (4.82) 的参数矩阵。至此证明完成。

*注 4.5* 注意，在 $C_m = I $ 的情况下，我们有

#eqn("4.89", $ A_(c e) & = mat(delim: "[", Phi (0_(0 tilde.op n - 1)), B_c E; 0, Phi (S_(0 tilde.op k - 1))) + mat(delim: "[", L_x; L_d) mat(delim: "[", C_m, 0)\
 & = Phi_E + mat(delim: "[", L_x; L_d) C_I . $)

在这种情况下，上述定理给出了一种参数化方法，用于设计满足定理 4.3 中第一个条件的增益 $L_x$ 和 $L_d$。结合定理 4.3 和 4.5，可得到通过动态状态反馈实现渐近干扰解耦的完整参数化方法。完整的显式 DOF 由参数 $F_0$ 和 $F_1 $ 以及 $Z_i \,$$i = 0 \, 1 \, 2$ 组成。这些 DOF 可进一步适当地用于实现附加的系统性能要求 (Duan, 1992a, 1993a; Duan et al., 2000; Duan & Zhao, 2020)。

*注 4.6* 整本书仅提供了全局 FAS 方法的一种示范，而子全驱系统的控制实际上是 FAS 方法更重要的研究课题。关于子全驱系统控制的一些思想已在作者的一些论文中讨论，例如 Duan (2021g, 2023b, 2023c, 2023e)，而关于子全驱系统方法更全面的介绍在本书第二卷 (Duan, 2026b) 中给出。最终，子全驱系统中的干扰抑制与解耦无疑是重要研究课题之一。

== 4.4 一个说明性示例

让我们考虑图 4.1 所示的粗-精跟踪系统。设计目标是衰减（或解耦）干扰 $d $ 的影响，并让最终角度 $theta_2$ 跟踪一个常值参考信号（不失一般性，可将其设为零）。粗系统的功能是捕获目标，并为精系统提供“良好”的输入。

#figcetz(fig41(), [图 4.1　粗-精跟踪系统])

=== 4.4.1 FAS 模型

根据图 4.1，粗跟踪子系统的原始模型可建立为

#eqn("4.90", $ cases(c_1 \( d + mu dot(d) + u_1 \) = dot(tau)_1 + a_1 tau_1, dot.double(theta)_1 + D_1 \( theta_1 \, dot(theta)_1 \) dot(theta)_1 + K_1 (theta_1) = tau_1 .) $)

对 (4.90) 中的第二个方程取微分得到

#eqn("4.91", $ dot(tau)_1 & = frac(upright(d), upright(d) t) dot.double(theta)_1 + frac(upright(d), upright(d) t) (D_1 (theta_1 \, dot(theta)_1) dot(theta)_1) + frac(upright(d), upright(d) t) K_1 (theta_1)\
 & = accent(theta, ⃛)_1 + frac(upright(d), upright(d) t) (D_1 (theta_1 \, dot(theta)_1)) dot(theta)_1 + D_1 (theta_1 \, dot(theta)_1) dot.double(theta)_1 + frac(upright(d), upright(d) t) K_1 (theta_1)\
 & = accent(theta, ⃛)_1 + frac(partial D_1, partial theta_1) dot(theta)_1^2 + frac(partial D_1, partial dot(theta)_1) dot.double(theta)_1 dot(theta)_1 + D_1 (theta_1 \, dot(theta)_1) dot.double(theta)_1 + frac(upright(d) K_1, upright(d) theta_1) dot(theta)_1 . $)

将上述式 (4.91) 连同 (4.90) 中的第二个方程代入 (4.90) 中的第一个方程，得到

#eq0($ accent(theta, ⃛)_1 & = - frac(partial D_1, partial theta_1) dot(theta)_1^2 - frac(partial D_1, partial dot(theta)_1) dot.double(theta)_1 dot(theta)_1 - D_1 \( theta_1 \, dot(theta)_1 \) dot.double(theta) - frac(upright(d) K_1, upright(d) theta_1) dot(theta)_1\
 &  & + c_1 \( d + mu dot(d) + u_1 \) - a_1 tau_1\
 & = - frac(partial D_1, partial theta_1) dot(theta)_1^2 - frac(partial D_1, partial dot(theta)_1) dot.double(theta)_1 dot(theta)_1 - D_1 \( theta_1 \, dot(theta)_1 \) dot.double(theta)_1 - frac(upright(d) K_1, upright(d) theta_1) dot(theta)_1\
 &  & + c_1 \( d + mu dot(d) + u_1 \) - a_1 \( dot.double(theta)_1 + D_1 \( theta_1 \, dot(theta)_1 \) dot(theta)_1 + K_1 \( theta_1 \) \) \, $)

其可进一步整理为粗子系统的如下全驱系统模型：

#eqn("4.92", $ accent(theta, ⃛)_1 = f_1 (theta_1^((0 tilde.op 2))) + c_1 u_1 + c_1 d + c_1 mu dot(d) \, $)

其中

#eqn("4.93", $ f_1 (theta_1^((0 tilde.op 2))) & = - frac(partial D_1, partial theta_1) dot(theta)_1^2 - frac(partial D_1, partial dot(theta)_1) dot.double(theta)_1 dot(theta)_1 - D_1 (theta_1 \, dot(theta)_1) dot.double(theta)_1 - frac(upright(d) K_1, upright(d) theta_1) dot(theta)_1\
 &  & - a_1 dot.double(theta)_1 - a_1 D_1 (theta_1 \, dot(theta)_1) dot(theta)_1 - a_1 K_1 (theta_1) . $)

与此同时，精跟踪系统的原始模型为

#eqn("4.94", $ cases(c_2 u_2 - c_2 theta_1 = dot(tau)_2 + a_2 tau_2, M_2 (theta_2) dot.double(theta)_2 + D_2 (theta_2 \, dot(theta)_2) dot(theta)_2 + K_2 (theta_2) = tau_2 .) $)

通过类似过程，也可得到精子系统的全驱系统模型，即

#eqn("4.95", $ accent(theta, ⃛)_2 = f_2 (theta_2^((0 tilde.op 2))) - c_2 M_2^(- 1) (theta_2) theta_1 + c_2 M_2^(- 1) (theta_2) u_2 \, $)

其中

#eqn("4.96", $ f_2 (theta_2^((0 tilde.op 2))) = - M_2^(- 1) (theta_2) tilde(f)_2 (theta_2^((0 tilde.op 2))) \, $)

且

#eqn("4.97", $ tilde(f)_2 (theta_2^((0 tilde.op 2))) & = frac(partial M_2, partial theta_2) dot(theta)_2 dot.double(theta)_2 + frac(partial D_2, partial theta_2) dot(theta)_2^2 + frac(partial D_2, partial dot(theta)_2) dot.double(theta)_2 dot(theta)_2\
 &  & + D_2 (theta_2 \, dot(theta)_2) dot.double(theta)_2 + frac(upright(d) K_2, upright(d) theta_2) dot(theta)_2 + a_2 M_2 (theta_2) dot.double(theta)_2\
 &  & + a_2 D_2 (theta_2 \, dot(theta)_2) dot(theta)_2 + a_2 K_2 (theta_2) . $)

#eqn("4.98", $ theta = mat(delim: "[", theta_1; theta_2) \, med u = mat(delim: "[", u_1; u_2) \, $)

结合 (4.92) 和 (4.95)，得到整个系统的如下整体全驱系统模型：

#eqn("4.99", $ accent(theta, ⃛) = f (theta_(1 tilde.op 2)^((0 tilde.op 2))) + B (theta_2) u + E_0 d + E_1 dot(d) \, $)

其中

#eqn("4.100", $ f (theta_(1 tilde.op 2)^((0 tilde.op 2))) & = mat(delim: "[", f_1 (theta_1^((0 tilde.op 2))); f_2 (theta_2^((0 tilde.op 2))) - c_2 M_2^(- 1) (theta_2) theta_1) \,\
B (theta_2) & = mat(delim: "[", c_1, 0; 0, c_2 M_2^(- 1) (theta_2)) \, $)

#eqn("4.101", $ f (theta_(1 tilde.op 2)^((0 tilde.op 2))) & = mat(delim: "[", f_1 (theta_1^((0 tilde.op 2))); f_2 (theta_2^((0 tilde.op 2))) - c_2 M_2^(- 1) (theta_2) theta_1) \,\
B (theta_2) & = mat(delim: "[", c_1, 0; 0, c_2 M_2^(- 1) (theta_2)) \, $)

且

#eqn("4.102", $ E_0 = mat(delim: "[", c_1; 0) \, med E_1 = mat(delim: "[", c_1 mu; 0) . $)

在本节余下部分，假设

#eq0($ c_1 = c_2 = a_1 = a_2 = 1 \, med mu = 0.5 \, $)

且

#eqn("4.103", $ cases(D_1 (theta_1 \, dot(theta)_1) = 20 dot(theta)_1 sin theta_1, K_1 (theta_1) = 15 cos theta_1, M_2 (theta_2) = 2 + cos theta_2, D_2 (theta_2 \, dot(theta)_2) = dot(theta)_2 sin theta_2, K_2 (theta_2) = 2 cos theta_2 .) $)

=== 4.4.2 干扰抑制

在本小节中，要求扰动 $d$ 对角 $theta_2$ 的影响尽可能小，因此假设输出方程为

#eqn("4.104", $ y = theta_2 . $)

因此，所考虑的系统为

#eqn("4.105", $ cases(accent(theta, ⃛) = f (theta^((0 tilde.op 2))) + B (theta_2) u + E_0 d', y = theta_2) $)

其中 $E_0$ 由 (4.102) 给出，且

#eqn("4.106", $ d' = d + mu dot(d) . $)

系统 (4.105) 的控制律设计为

#eqn("4.107", $ u = - B^(- 1) (theta_2) [A_(0 tilde.op 2) theta^((0 tilde.op 2)) + f (theta^((0 tilde.op 2))) - v] \, $)

相应的闭环系统可写为

#eqn("4.108", $ cases(accent(theta, ⃛) + A_2 dot.double(theta) + A_1 dot(theta) + A_0 theta = v + E_0 d', y = theta_2) $)

也可以写成以下状态空间形式：

#eqn("4.109", $ cases(dot(theta)^((0 tilde.op 2)) = Phi (A_(0 tilde.op 2)) theta^((0 tilde.op 2)) + B_c v + B_c E_0 d', y = C theta^((0 tilde.op 2))) $)

其中

#eqn("4.110", $ C = mat(delim: "[", 0 quad, 1 quad, 0_(1 times 4)) \, quad B_c = mat(delim: "[", 0_(4 times 2); I_2) . $)

$A_(0 tilde.op 2)$ 的参数化

选取

#eqn("4.111", $ F = upright("diag") (- a_1 \, - a_2 \, - a_3 \, - a_4 \, mat(delim: "[", - alpha, beta; - beta, - alpha)) \, $)

其中 $alpha \, beta > 0$ 且 $a_i > 0 \, med i = 1 \, 2 \, 3 \, 4 .$ 那么由定理 4.1 可知，所有矩阵 $A_(0 tilde.op 2)$ 以及非奇异矩阵 $V in bb(R)^(6 times 6)$ 满足

#eqn("4.112", $ Phi (A_(0 tilde.op 2)) = V F V^(- 1) $)

由下式给出

#eqn("4.113", $ A_(0 tilde.op 2) & = - Z F^3 V^(- 1) (Z \, F) \,\
V (Z \, F) & = mat(delim: "[", Z; Z F; Z F^2) = mat(delim: "[", v_1, v_2, dots.h.c, v_6) \, $)

#eqn("4.114", $ A_(0 tilde.op 2) & = - Z F^3 V^(- 1) (Z \, F) \,\
V (Z \, F) & = mat(delim: "[", Z; Z F; Z F^2) = mat(delim: "[", v_1, v_2, dots.h.c, v_6) \, $)

其中

#eqn("4.115", $ v_i & = mat(delim: "[", z_(1 i); z_(2 i); - a_i z_(1 i); - a_i z_(2 i); a_i^2 z_(1 i); a_i^2 z_(2 i)) \, med i = 1 \, 2 \, 3 \, 4 \,\
v_5 & = mat(delim: "[", z_15; z_25; - beta z_16 - alpha z_15; - beta z_26 - alpha z_25; - z_15^2 beta^2 + 2 z_16 alpha beta + z_15 alpha^2; - z_25^2 beta^2 + 2 z_26 alpha beta + z_25 alpha^2) \,\
v_6 & = mat(delim: "[", z_16; z_26; beta z_15 - alpha z_16; beta z_25 - alpha z_26; - z_16 beta^2 - 2 z_15 beta + z_16 alpha^2; - z_26 beta^2 - 2 z_25 alpha beta + z_26 alpha^2) \, $)

#eqn("4.116", $ v_i & = mat(delim: "[", z_(1 i); z_(2 i); - a_i z_(1 i); - a_i z_(2 i); a_i^2 z_(1 i); a_i^2 z_(2 i)) \, med i = 1 \, 2 \, 3 \, 4 \,\
v_5 & = mat(delim: "[", z_15; z_25; - beta z_16 - alpha z_15; - beta z_26 - alpha z_25; - z_15^2 beta^2 + 2 z_16 alpha beta + z_15 alpha^2; - z_25^2 beta^2 + 2 z_26 alpha beta + z_25 alpha^2) \,\
v_6 & = mat(delim: "[", z_16; z_26; beta z_15 - alpha z_16; beta z_25 - alpha z_26; - z_16 beta^2 - 2 z_15 beta + z_16 alpha^2; - z_26 beta^2 - 2 z_25 alpha beta + z_26 alpha^2) \, $)

#eqn("4.117", $ v_i & = mat(delim: "[", z_(1 i); z_(2 i); - a_i z_(1 i); - a_i z_(2 i); a_i^2 z_(1 i); a_i^2 z_(2 i)) \, med i = 1 \, 2 \, 3 \, 4 \,\
v_5 & = mat(delim: "[", z_15; z_25; - beta z_16 - alpha z_15; - beta z_26 - alpha z_25; - z_15^2 beta^2 + 2 z_16 alpha beta + z_15 alpha^2; - z_25^2 beta^2 + 2 z_26 alpha beta + z_25 alpha^2) \,\
v_6 & = mat(delim: "[", z_16; z_26; beta z_15 - alpha z_16; beta z_25 - alpha z_26; - z_16 beta^2 - 2 z_15 beta + z_16 alpha^2; - z_26 beta^2 - 2 z_25 alpha beta + z_26 alpha^2) \, $)

且

#eqn("4.118", $ Z = mat(delim: "[", z_11, z_12, z_13, z_14, z_15, z_16; z_21, z_22, z_23, z_24, z_25, z_26) $)

是满足条件的参数矩阵

#eqn("4.119", $ det V (Z \, F) eq.not 0 . $)

参数优化

由定理 4.2 可知，传递函数的 H $""_2$ 范数

#eqn("4.120", $ G_(d' y) (s) = C (s I_6 - Phi (A_(0 tilde.op 2)))^(- 1) B_c E_0 $)

由下式给出

#eqn("4.121", $ tilde(J) (Z \, F) = ∥G_(d' y) (s)∥_2^2 = C V P_1^(*) V^(upright(T)) C^(upright(T)) \, $)

其中

#eqn("4.122", $ P_1^(*) = - sum_(i = 0)^5 F_i V^(- 1) B_c E_0 E_0^(upright(T)) B_c^(upright(T)) V^(- upright(T)) P_10^(- 1) (F^(upright(T)))^i \, $)

且

#eqn("4.123", $ P_10 = sum_(i = 0)^6 f_i (F^(upright(T)))^i \, $)

而变量 $f_i \,$$i = 0 tilde.op 6$ 和 $F_i \,$$i = 0 tilde.op 5$ 由下式确定

#eqn("4.124", $ det (s I_6 + F) & = sum_(i = 0)^6 f_i s^i \,\
upright("adj") (s I_6 + F) & = sum_(i = 0)^5 F_i s^i . $)

#eqn("4.125", $ det (s I_6 + F) & = sum_(i = 0)^6 f_i s^i \,\
upright("adj") (s I_6 + F) & = sum_(i = 0)^5 F_i s^i . $)

为了同时给出较小的控制输入，我们还将系数矩阵 $A_(0 tilde.op 2)$ 的范数纳入优化指标，从而得到以下指标：

#eqn("4.126", $ J (Z \, F) = alpha_1 tilde(J) (Z \, F) + alpha_2 ∥A_(0 tilde.op 2)∥ \, $)

其中 $alpha_1 = 10^9$ 和 $alpha_2 = 2 times 10^(- 6)$ 是选定的权重因子。求解以下优化问题

#eq0($ min & J (Z \, F)\
upright(s . t .) & det V (Z \, F) eq.not 0\
 & a_i^min lt.eq a_i lt.eq a_i^max \, upright(" ") i = 1 \, 2 \, 3 \, 4\
alpha_min lt.eq alpha lt.eq alpha_max\
beta_min lt.eq beta lt.eq beta_max \, $)

#eqn("4.127", $ min & J (Z \, F)\
upright(s . t .) & det V (Z \, F) eq.not 0\
 & a_i^min lt.eq a_i lt.eq a_i^max \, upright(" ") i = 1 \, 2 \, 3 \, 4\
alpha_min lt.eq alpha lt.eq alpha_max\
beta_min lt.eq beta lt.eq beta_max \, $)

其中

#eqn("4.128", $ cases(a_1^min = 1 \, med a_1^max = 1.5, a_2^min = 10 \, med a_2^max = 15, a_3^min = 25 \, med a_3^max = 35, a_4^min = 75 \, med a_4^max = 115, alpha_min^() = 120 \, med alpha_max^() = 180, beta_min = 550 \, med beta_max = 820) $)

我们得到如下次优解

#eqn("4.129", $ cases(Z = mat(delim: "[", Z_1, Z_2), Z_1 = mat(delim: "[", - 51.4807, 139.1198, 225.5578; 25.0825, 61.6422, 148.3187), Z_2 = mat(delim: "[", - 128.3527, - 132.9885, 2.4666; 107.6435, 12.7195, - 43.1168)) $)

以及

#eqn("4.130", $ cases(F = upright("diag") (- a_1 \, - a_2 \, - a_3 \, - a_4 \, mat(delim: "[", - alpha, beta; - beta, - alpha)), a_1 = 1.15987 \, med a_2 = 10.69849, a_3 = 24.98112 \, med a_4 = 96.37437, alpha = 132.58205 \, med beta = 550.26164 .) $)

对应于这些优化值，闭环极点为

#eqn("4.131", $ s_1 = - 1.15987 \, med s_2 = - 10.69849 \,\
s_3 = - 24.98112 \, med s_4 = - 96.37437 \,\
s_(5 \, 6) = - 132.58205 plus.minus 550.26164 thin upright(i) \, $)

以及

#eqn("4.132", $ ∥G_(d' y) (s)∥_2 = 3.1215 times 10^(- 5) . $)

对比仿真结果

设初始值取为

#eqn("4.133", $ theta_1 (0) & = 1 \, med theta_2 (0) = - 0.5 \,\
dot(theta)_1 (0) & = dot.double(theta)_1 (0) = dot(theta)_2 (0) = dot.double(theta)_2 (0) = 0 . $)

#eqn("4.134", $ theta_1 (0) & = 1 \, med theta_2 (0) = - 0.5 \,\
dot(theta)_1 (0) & = dot.double(theta)_1 (0) = dot(theta)_2 (0) = dot.double(theta)_2 (0) = 0 . $)

为了清楚地看出干扰抑制的效果，我们取了较大的干扰 $d$ 为

#eqn("4.135", $ d = 10^4 times (1 + 0.5 sin 2 t) . $)

然后对系统进行仿真，结果如图 4.2 和图 4.3 所示。

考虑到

#eqn("4.136", $ Phi (A_(0 tilde.op 2)) = Phi (0_(0 tilde.op 2)) - B_c A_(0 tilde.op 2) \, $)

极点配置方法也可用于设计控制律 (4.107) 中的系数矩阵 $A_(0 tilde.op 2)$。为了比较，我们还利用 place 函数得到了 $A_(0 tilde.op 2)$ 的另一个解。为了进行公平比较，闭环极点按 (4.131) 选取，并得到增益矩阵 $A_(0 tilde.op 2)$ 为

#eqn("4.137", $ cases(A_(0 tilde.op 2) = mat(delim: "[", A_0, A_1, A_2), A_0 = mat(delim: "[", 7.5039 times 10^4, 3.4648 times 10^5; - 1.0785 times 10^5, - 3.7044 times 10^5), A_1 = mat(delim: "[", 1.2860 times 10^4, 3.7057 times 10^4; - 3.6006 times 10^4, - 2.7607 times 10^4), A_2 = mat(delim: "[", - 1.6119 times 10^2, 7.4253 times 10^2; - 4.1287 times 10^2, - 2.3719 times 10^2) .) $)

对应于上述解的仿真也已进行，结果同样示于图 4.2 和图 4.3 以作比较。显然可以看出，所提方法在干扰抑制和控制能量消耗意义下更为有效。

=== 4.4.3 渐近干扰解耦

在本小节中，假设测量输出和被调输出为

#eqn("4.138", $ y_m = theta^((0 tilde.op 2)) \, $)

以及

#eqn("4.139", $ y_r = theta_2 + d + 0.1 dot(d) \, $)

分别。它们对应于

#eqn("4.140", $ C_m = I_6 \, med C_r = mat(delim: "[", 0, 1, 0_(1 times 4)) . $)

考虑上述两个输出方程，我们得到如下全驱系统：

#fig("figures/fig_4_2.svg", [图 4.2　被调角度])

#fig("figures/fig_4_3.svg", [图 4.3　控制输入])

#eqn("4.141", $ cases(accent(theta, ⃛) = f (theta^((0 tilde.op 2))) + B (theta_2) u + E_(0 tilde.op 1) d^((0 tilde.op 1)), y_r = C_r theta^((0 tilde.op 2)) + E_r d^((0 tilde.op 1)) (t), y_m = C_m theta^((0 tilde.op 2))) $)

其中

#eqn("4.142", $ E_(0 tilde.op 1) = mat(delim: "[", E_0, quad E_1) \, med E_r = mat(delim: "[", 1 thin, quad 0.1) . $)

假设干扰 $d$ 由以下外生系统生成

#eqn("4.143", $ dot.double(d) = - d = - S_(0 tilde.op 1) d^((0 tilde.op 1)) \, $)

其中

#eqn("4.144", $ S_(0 tilde.op 1) = mat(delim: "[", 1 thin, quad 0) . $)

$Pi$ 和 $Gamma$ 的设计

根据定理 4.3，控制律 (4.60) 中矩阵 $Pi$ 和 $Gamma$ 的参数化表达式可由下式给出

#eqn("4.145", $ cases(Pi = mat(delim: "[", Z; Z Phi (S_(0 tilde.op 1)); Z [Phi (S_(0 tilde.op 1))]^2), Gamma = - E_(0 tilde.op 1) + Z Phi^3 (S_(0 tilde.op 1))) $)

其中实参数矩阵

#eqn("4.146", $ Z = mat(delim: "[", z_11, z_12; z_21, z_22) $)

满足

#eqn("4.147", $ C_r mat(delim: "[", Z; Z Phi (S_(0 tilde.op 1)); Z [Phi (S_(0 tilde.op 1))]^2) + E_r = 0 . $)

求解上述约束 (4.147) 得到

#eqn("4.148", $ z_21 = z_22 = 0 \, $)

因此 $Z$ 可取为

#eqn("4.149", $ Z = mat(delim: "[", 1 thin, 2; 0 thin, 0) . $)

将 (4.149) 代入 (4.145)，得到

#eqn("4.150", $ Pi = mat(delim: "[", 1, 2; 0, 0; - 2, 1; 0, 0; - 1, - 2; 0, 0) \, quad Gamma = mat(delim: "[", 1, - 1.5; 0, 0) . $)

其他参数

矩阵 $K_(0 tilde.op 2)$ 的一般参数化解由 (4.61) 给出。为简单起见，这里仅给出一个特解，如下

#eqn("4.151", $ K_(0 tilde.op 2) = mat(delim: "[", K_(0 tilde.op 2)^1, K_(0 tilde.op 2)^2) \, $)

其中

#eqn("4.152", $ K_(0 tilde.op 2)^1 & = mat(delim: "[", 30.4907, - 17.2697, 33.0225; - 15.6643, 32.4859, - 10.0397) \,\
K_(0 tilde.op 2)^2 & = mat(delim: "[", - 10.9311, 10.4463, - 1.5547; 33.9725, - 1.4422, 10.5537) . $)

#eqn("4.153", $ K_(0 tilde.op 2)^1 & = mat(delim: "[", 30.4907, - 17.2697, 33.0225; - 15.6643, 32.4859, - 10.0397) \,\
K_(0 tilde.op 2)^2 & = mat(delim: "[", - 10.9311, 10.4463, - 1.5547; 33.9725, - 1.4422, 10.5537) . $)

相应的特征值集合为

#eqn("4.154", $ upright("eig") (Phi (K_(0 tilde.op 2))) = {- 1 \, - 2 \, dots.h \, - 6} . $)

增益矩阵 $L_x$ 和 $L_d$ 的参数化解可利用定理 4.5 获得。同样，为简单起见，下面仅给出一对特解：

#eqn("4.155", $ L_x & = mat(delim: "[", - 12, 0, - 1, 0, 0, 0; 0, - 13, 0, - 1, 0, 0; 0, 0, - 14, 0, - 1, 0; 0, 0, 0, - 11, 0, - 1; 0, 0, 0, 0, - 25, 0; 0, 0, 0, 0, 0, - 9) \,\
L_d & = mat(delim: "[", 0, 0, 0, 0, 50, 0; 0, 0, 0, 0, - 510, 0) . $)

#eqn("4.156", $ L_x & = mat(delim: "[", - 12, 0, - 1, 0, 0, 0; 0, - 13, 0, - 1, 0, 0; 0, 0, - 14, 0, - 1, 0; 0, 0, 0, - 11, 0, - 1; 0, 0, 0, 0, - 25, 0; 0, 0, 0, 0, 0, - 9) \,\
L_d & = mat(delim: "[", 0, 0, 0, 0, 50, 0; 0, 0, 0, 0, - 510, 0) . $)

在这种情况下，$A_(c e)$ 的特征值集合为

#eqn("4.157", $ upright("eig") (A_(c e)) = {- 7 \, - 8 \, dots.h \, - 14} . $)

仿真结果

根据定理 4.3，控制律最终设计为

#fig("figures/fig_4_4.svg", [图 4.4　调节后的角度])

#eqn("4.158", $ cases(mat(delim: "[", dot(hat(theta))^((0 tilde.op 2)); dot(hat(d))^((0 tilde.op 1))) = mat(delim: "[", Phi (0_(0 tilde.op 2)), B_c E_(0 tilde.op 1); 0, Phi (S_(0 tilde.op 1))) mat(delim: "[", hat(theta)^((0 tilde.op 2)); hat(d)^((0 tilde.op 1))) + mat(delim: "[", B_c; 0) v, med med med med med med med med med med med med med med med med med med med med med med med med med + mat(delim: "[", L_x; L_d) (hat(theta)^((0 tilde.op 2)) - theta^((0 tilde.op 2))), v = mat(delim: "[", - K_(0 tilde.op 2) thin, Gamma + K_(0 tilde.op 2) Pi) mat(delim: "[", hat(theta)^((0 tilde.op 2)); hat(d)^((0 tilde.op 1))), u = - B^(- 1) (theta_2) (f (theta^((0 tilde.op 2))) - v)) $)

其中 $Pi$ 和 $Gamma$ 由 (4.150) 给出，$K_(0 tilde.op 2)$ 由 (4.151)–(4.153) 给出，$L_x$ 和 $L_d$ 分别由 (4.155) 和 (4.156) 给出。

当角度的初始值取为

#eqn("4.159", $ theta_1 (0) = 1 \, med theta_2 (0) = - 0.5 \, $)

其他系统初始值取为零，对系统进行仿真，结果如图 4.4 和 4.5 所示。可以清楚地看到，尽管存在较大的正弦扰动，$theta_2 (t)$ 仍以相当高的精度趋近于零。控制输入的幅值相对较大，因为它们需要承担补偿系统中强非线性的负担。

#fig("figures/fig_4_5.svg", [图 4.5　控制输入])

== 4.5 注记与参考文献

=== 4.5.1 干扰抑制

历史上关于干扰抑制已有许多优秀成果。在 Huang (1995) 中，针对一类不确定非线性系统提出了一种鲁棒控制律，该控制律能够在存在某些对象不确定性的情况下实现局部渐近跟踪和干扰抑制。Jayawardhana and Weiss (2008) 也对全驱无源机械系统的类似问题进行了考虑。

H $""_oo$ 和 H $""_2$ 技术是解决干扰抑制问题的两种主流方法。在 Zhou et al. (1994) 和 Doyle et al. (1994) 的著名工作中，线性系统的混合 H $""_2$ 和 H $""_oo$ 性能控制被转化为求解一类 Riccati 方程的问题。另一类求解方法是 LMI 方法。事实上，许多学者通过求解一组 LMI 来处理 H $""_oo$ 和 H $""_2$ 控制问题，并获得了大量系统性成果[见 Duan and Yu (2013) 及其中的参考文献]。对于非线性系统，Isidori and Astolfi (1992)、Ball et al. (1993) 考虑了测量输出反馈情形下的 H $""_oo$ 控制问题。Wang et al. (2009, 2012) 分别针对一类具有缺失测量的非线性离散时滞随机系统开发了鲁棒 H $""_oo$ 控制器和量化 H $""_oo$ 控制器。

线性系统中干扰抑制的另一类方法是所谓的参数化方法。这些包括模型参考跟踪情形（Huang et al., 2006）和动态补偿器情形（Duan et al., 2000）。

自抗扰控制是解决干扰抑制问题的另一种有效途径，过去几十年中已获得许多有价值的成果[见综述论文 Huang and Xue (2014) 及其中的参考文献]。

=== 4.5.2 干扰解耦

关于干扰解耦，也有许多已报道的结果。对于线性系统，专著 (Saberi et al., 2012) 中提出了一系列系统化的方法。对于非线性系统，干扰解耦问题可能最初是在 Huijberts et al. (1992) 中通过与动态输入输出解耦问题作类比而提出并研究的，并在所考虑系统可逆的情况下获得了该问题的局部解。输出反馈的情形分别在 Andiarti and Moog (1996) 和 Kaldmae et al. (2013) 中针对连续时间和离散时间非线性系统作了进一步考虑。此外，针对干扰解耦也提出了参数化方法。例如，Duan et al. (1997) 针对干扰解耦问题提出了一种参数化设计方法，并同时将其应用于故障诊断。

众所周知，对于许多非线性系统，采用常用的动力学系统状态空间模型很少能够实现全局镇定，而干扰抑制与解耦通常依赖于系统的镇定。因此，许多针对非线性控制系统的干扰抑制与解耦结果，如 Huang (1995)、Isidori and Astolfi (1992) 和 Ran et al. (2020)，只能在局部意义下获得。

=== 4.5.3 进一步评述

从广义上讲，自动控制问题在很大程度上就是实现干扰抑制。干扰抑制一直是控制系统设计中长期存在的困难问题。

前几章已经表明，许多动力学控制系统可以用 FAS 模型表示。本章证明，利用所提出的 FAS 方法，非线性系统中的干扰抑制与解耦问题可以方便地转化为线性系统中的相应问题。基于这一重要特性，很容易提出非线性系统中干扰抑制与解耦的参数化方法。本章内容与 Duan (2021f) 密切相关。

对于干扰抑制，证明了存在一个参数化状态反馈控制器，利用该控制器还可以建立并进而最小化闭环系统干扰到输出传递函数的 H $""_2$ 范数。对于渐近干扰解耦，证明了可以利用一类齐次和非齐次 GSE 的完全参数化解很好地

建立参数化解。

所提出的结果和方法可以在若干方向上进一步推广。特别是，基于干扰估计器的干扰补偿也值得研究，离散时间系统和时滞系统的干扰消除问题可以类似处理。与 Duan (2021c, 2021d) 中的处理类似，也可以针对具有干扰的高阶严格反馈系统提出高阶反步法。此外，子全驱系统中的干扰消除无疑仍然是一个非常重要的未来研究课题。

干扰抑制与解耦是控制理论领域的重要问题，已受到控制科学家和工程师的广泛关注。正如 Gao (2014) 所声称的，“自动控制问题本质上是干扰消除问题”。在许多应用中，我们会遇到具有完全未知干扰的系统。在这类应用中，希望抑制干扰对系统输出的影响。

作为本章的总结，我们指出，全驱系统方法还具有一种自然的抗干扰特性，该特性在第 6.6.3 节中予以说明。

开放获取 本章根据知识共享署名 4.0 国际许可协议（http://creativecommons.org/licenses/by/4.0/）的条款授权，该协议允许以任何媒介或格式使用、共享、改编、分发和复制，只要您适当注明原作者和来源，提供知识共享许可协议的链接，并说明是否作出了修改。

本章中的图片或其他第三方材料均包含在本章的知识共享许可协议中，除非材料的版权说明中另有说明。如果材料未包含在本章的知识共享许可协议中，且您的预期使用不被法规允许或超出许可使用范围，则需要直接向版权持有人获得许可。
