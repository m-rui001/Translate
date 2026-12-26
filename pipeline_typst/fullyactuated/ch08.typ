#import "template.typ": *
#import "figures/cetz_figs.typ": *
= 第8章 非仿射严格反馈系统

本章通过全驱系统方法进一步研究一类广义形式的非仿射严格反馈系统 (SFS) 的控制综合问题。与第 6 章和第 7 章中所处理的通常考虑的仿射 SFS 相比，非仿射 SFS 的控制要困难得多。与前两章类似——其中一阶、二阶和高阶情形均被处理——本章首先通过全驱系统方法的处理，给出一阶非仿射 SFS 的递推解。特别地，研究了两个特殊情形，其递推结果直接由广义结果得到。然后，将一阶情形的结果推广到二阶和混合阶（高阶）情形。结果表明，在某些常见假设下，这些广义 SFS 可以等价地转化为高阶全驱系统模型，这在控制设计上具有巨大优势，因为全驱特性允许我们消去所有原始动态，从而实现具有任意指定特征结构的期望线性闭环系统。

== 8.1 一阶非仿射 SFS

将系统建模为一阶表示的一个关键问题是其全驱特性的丧失。在物理世界中，许多系统本质上具有全驱特性。这一特性允许完全抵消开环系统动态，无论其是线性还是非线性，同时建立全新的期望闭环动态。特别是对于非线性系统，可以设计期望的线性闭环系统。这些全驱系统被认为是系统的一小部分，而近期结果表明，通过将动力系统转化为高阶微分方程，它们可以具有普适性。然而，在现有状态空间框架中，它们被转化为一阶系统，并且在大多数情况下全驱特性丧失。

© 作者 2026 G.-R. Duan, Fully Actuated System Approach, https://doi.org/10.1007/978-981-96-8395-6_8

尽管如此，许多控制策略机械地将这些高阶系统转化为一阶表示，仅仅是为了应用传统的一阶控制理论。这种方法往往导致在求解原本直接的问题时产生不必要的复杂性。大多数实际系统由物理定律支配：牛顿定律、拉格朗日方程、线动量与角动量定理、基尔霍夫电流与电压定律等。当用这些物理定律建模时，首先得到一组二阶或高阶子系统。系统的全驱特性在其原始建模形式中或在转化为高阶微分方程表示时变得明显。基于这一见解，近年来提出了全驱系统方法（Duan, 2021a, 2021b, 2021c, 2021d, 2021e, 2021f, 2021g, 2022e, 2022d）。通过采用变量消去与阶次提升技术，可以获得高阶全驱模型。该方法表明，全驱系统并不局限于物理系统的一个子集，而是代表一种类似于状态空间表示的通用建模框架，作为一种专门为控制设计量身定制的系统描述（Cai et al., 2023a; Huang et al., 2024a; Ma et al., 2024b）。

反步控制是一种研究下三角形式非线性系统即严格反馈系统（SFSs）的系统化方法，并因其能够避免抵消某些有益非线性而受到极大关注。然而，反步控制具有显著缺点，包括过多的递归步骤使实现困难，以及“复杂性爆炸”问题。近期研究发现，一种递归方法可以将SFSs转化为FAS模型，从而能够使用FAS方法直接推导控制律（Duan, 2021b, 2021c, 2021d; Liu et al., 2024d, 2024e, 2023a; Hou et al., 2023）。

尽管仿射SFS已使用FAS方法得到深入研究，一类更特殊的非仿射SFS却鲜受关注。从数学建模角度看，与SFS相比，非仿射SFS是更一般的下三角非线性系统。然而，与已得到广泛研究的仿射严格反馈非线性系统相比，非仿射非线性系统的控制研究仍然相对有限。这主要是因为非仿射非线性系统中的控制变量或虚拟控制变量通常隐式嵌入非仿射函数中，使得大多数为严格反馈非线性系统设计的控制方法不适用于非仿射SFS非线性系统控制。近期，Zhang et al. (2025a) 通过FAS方法研究了一类伪纯反馈非线性系统，而我们将表明本节的结果是一个稍作推广的结果。

=== 8.1.1 问题描述

让我们考虑以下具有参数向量 $zeta in bb(R)^m$ 的时变一阶非仿射严格反馈非线性系统：

#eqn("8.1", $ cases(dot(x)_1 = f_1 \( x_1 \, zeta \, t \) + g ""_1 \( x_(1 tilde.op 2) \, zeta \, t \), dot(x)_2 = f_2 \( x_(1 tilde.op 2) \, zeta \, t \) + g ""_2 \( x_(1 tilde.op 3) \, zeta \, t \), quad #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) dots.v, dot(x)_(n - 1) = f_(n - 1) \( x_(1 tilde.op n - 1) \, zeta \, t \) + g ""_(n - 1) \( x_(1 tilde.op n) \, zeta \, t \), dot(x)_n = f_n \( x_(1 tilde.op n) \, zeta \, t \) + g ""_n \( x_(1 tilde.op n) \, u \, zeta \, t \)) $)

其中 $x_i in bb(R)^r$, $i = 1 \, 2 \, dots.h \, n $ 是状态向量，$u in bb(R)^r$ 是控制输入，$f_i \( x_(1 tilde.op i) \, zeta \, t \)$, $i = 1 \, 2 \, dots.h \, n \,$$g ""_i \( x_(1 tilde.op i + 1) \, zeta \, t \)$, $i = 1 \, 2 \, dots.h \, n - 1 $ 和 $g ""_n \( x_(1 tilde.op n) \, u \, zeta \, t \)$ 是充分光滑的 $r$ 维向量函数。

若满足以下假设，则上述系统 (8.1) 称为非仿射SFS：

*假设 8.1* 对于任意 $x_i in bb(R)^r \, #h(0em) i = 1 \, 2 \, dots.h \, n$，$zeta in bb(R)^m$ 和 $t gt.eq 0$，成立

#eqn("8.2", $ cases(det frac(partial, partial x_(i + 1)) g_i \( x_(1 tilde.op i + 1) \, zeta \, t \) eq.not 0 \, quad i = 1 \, 2 \, dots.h \, n - 1, det frac(partial, partial u) g_n \( x_(1 tilde.op n) \, u \, zeta \, t \) eq.not 0 .) $)

上述假设的含义在于以下事实：

#li([•], [#set par(first-line-indent: 0pt); 对每个 $i = 1 \, 2 \, dots.h \, n - 1 $，$g ""_i \( x_(1 tilde.op i + 1) \, zeta \, t \)$ 关于 $x_(i + 1)$ 的反函数对所有 $x_(1 tilde.op i) in bb(R)^(i r) \,$$zeta in bb(R)^m$ 和 $t gt.eq 0$ 存在；])
#v(0.2em)
#li([•], [#set par(first-line-indent: 0pt); $g ""_n \( x_(1 tilde.op n) \, u \, zeta \, t \)$ 关于 $u$ 的反函数对所有 $x_(1 tilde.op n) in bb(R)^(n r) \,$$zeta in bb(R)^m$ 和 $t gt.eq 0$ 存在；])
#v(0.2em)
#li([•], [#set par(first-line-indent: 0pt); 对于任意 $y_i in bb(R)^r \,$$i = 1 \, 2 \, dots.h \, n - 1 $，下列方程 #parbreak #eqn("8.3", $ g ""_i \( x_(1 tilde.op i + 1) \, zeta \, t \) = y_i \, upright(" ") i = 1 \, 2 \, dots.h \, n - 1 \, t gt.eq 0 \, $) #parbreak 关于 $x_(i + 1) in bb(R)^r \, #h(0em) i = 0 \, 1 \, dots.h \, n - 1 $ 有解，这些解也可以表示为 #parbreak #eqn("8.4", $ x_(i + 1) = g_i^(- 1) \( x_(1 tilde.op i) \, y_i \, zeta \, t \) \, upright(" ") i = 1 \, 2 \, dots.h \, n - 1 \; $)])
#v(0.2em)
#li([•], [#set par(first-line-indent: 0pt); 对于任意 $y_n in bb(R)^r $，下列方程 #parbreak #eqn("8.5", $ g ""_n \( x_(1 tilde.op n) \, u \, zeta \, t \) = y_n \, upright("  ") forall t gt.eq 0 \, $) #parbreak 关于 $u in bb(R)^r $ 有解，该解也可以表示为 #parbreak #eqn("8.6", $ u = g_n^(- 1) \( x_(1 tilde.op n) \, y_n \, zeta \, t \) . $)])
#v(0.2em)

在本节中，我们假设反函数可以显式获得。在某些高维情形下，上述假设 8.1 可能难以验证。建议在此类情形下考虑符号计算技术以提供帮助。

本节的目的在于找到一个同胚，使得上述非仿射严格反馈系统（8.1）在该同胚下等价地转换为一个非仿射全驱系统。

=== 8.1.2 递推求解

对于这一广义严格反馈系统（8.1），当 $r$ 和 $n$ 较大时，由于“微分爆炸”问题，一些现有控制方法（如反步法）可能变得极其困难甚至无法应用。然而，如果我们能将其转换为全驱系统模型，那么其控制问题便可轻松便捷地求解（Duan, 2020a）。

*定理 8.1* 设假设 8.1 满足，则在如下变换下：

#eqn("8.7", $ cases(x_1 = z, x_2 = g_1^(- 1) \( z \, y_1 \, zeta \, t \) \, y_1 = dot(z) - f_1 \( z \, zeta \, t \), x_(k + 1) = l_k^(- 1) \( z^(\( 0 tilde.op k - 1 \)) \, y_k \, zeta ""^(\( 0 tilde.op k - 2 \)) \, t \) \, y_k = z^(\( k \)) - h_k \( z^(\( 0 tilde.op k - 1 \)) \, zeta ""^(\( 0 tilde.op k - 1 \)) \, t \), quad quad quad quad quad quad quad quad k = 2 \, 3 \, dots.h \, n - 1) $)

广义严格反馈非线性系统 (8.1) 可以变换为如下全驱系统：

#eqn("8.8", $ z^(\( n \)) = h_n \( z^(\( 0 tilde.op n - 1 \)) \, zeta^(\( 0 tilde.op n - 1 \)) \, t \) + l_n \( z^(\( 0 tilde.op n - 1 \)) \, u \, zeta ""^(\( 0 tilde.op n - 2 \)) \, t \) \, $)

其中向量函数 $h_n \( z^(\( 0 tilde.op n - 1 \)) \, zeta^(\( 0 tilde.op n - 1 \)) \, t \)$ 和 $l_n \( z^(\( 0 tilde.op n - 1 \)) \, u \, zeta ""^(\( 0 tilde.op n - 2 \)) \, t \)$ 由下式递推给出

#eqn("8.9", $ cases(h_2 \( z^(\( 0 tilde.op 1 \)) \, zeta^(\( 0 tilde.op 1 \)) \, t \) = dot(h)_1 \( z \, zeta \, t \) + frac(partial l ""_1 \( z \, x_2 \, zeta \, t \), partial z) dot(z) + frac(partial l ""_1 \( z \, x_2 \, zeta \, t \), partial zeta) dot(zeta), quad quad quad quad quad quad quad quad quad #h(2em) #h(2em) + frac(partial l ""_1 \( z \, x_2 \, zeta \, t \), partial t) + frac(partial l ""_1 \( z \, x_2 \, zeta \, t \), partial x_2) f_2 \( x_(1 tilde.op 2) \, zeta \, t \), h_k \( z^(\( 0 tilde.op k - 1 \)) \, zeta^(\( 0 tilde.op k - 1 \)) \, t \) = dot(h)_(k - 1) \( z^(\( 0 tilde.op k - 2 \)) \, zeta ""^(\( 0 tilde.op k - 2 \)) \, t \), quad quad quad quad quad quad quad quad quad quad quad #h(2em) #h(2em) + frac(partial l ""_(k - 1) \( z^(\( 0 tilde.op k - 2 \)) \, x_k \, zeta^(\( 0 tilde.op k - 3 \)) \, t \), partial z^(\( 0 tilde.op k - 2 \))) dot(z)^(\( 0 tilde.op k - 2 \)), quad quad quad quad quad quad quad quad quad quad quad #h(2em) #h(2em) + frac(partial l ""_(k - 1) \( z^(\( 0 tilde.op k - 2 \)) \, x_k \, zeta^(\( 0 tilde.op k - 3 \)) \, t \), partial zeta^(\( 0 tilde.op k - 3 \))) dot(zeta)^(\( 0 tilde.op k - 3 \)) + frac(partial l ""_(k - 1) \( z^(\( 0 tilde.op k - 2 \)) \, x_k \, zeta^(\( 0 tilde.op k - 3 \)) \, t \), partial t), quad quad quad quad quad quad quad quad quad quad quad #h(2em) #h(2em) + frac(partial l ""_(k - 1) \( z^(\( 0 tilde.op k - 2 \)) \, x_k \, zeta^(\( 0 tilde.op k - 3 \)) \, t \), partial x_k) f_k \( x_(1 tilde.op k) \, zeta \, t \), quad quad quad quad quad quad quad quad quad quad quad #h(2em) #h(2em) med med med med med med med med med k = 3 \, 4 \, dots.h \, n) $)

以及

#eqn("8.10", $ cases(l ""_2 \( z^(\( 0 tilde.op 1 \)) \, x_3 \, zeta \, t \) = frac(partial l_1 \( z \, x_2 \, zeta \, t \), partial x_2) g ""_2 \( x_(1 tilde.op 3) \, zeta \, t \), l ""_k \( z^(\( 0 tilde.op k - 1 \)) \, x_(k + 1) \, zeta ""^(\( 0 tilde.op k - 2 \)) \, t \) = frac(partial l_(k - 1) \( z^(\( 0 tilde.op k - 2 \)) \, x_k \, zeta ""^(\( 0 tilde.op k - 3 \)) \, t \), partial x_k) g ""_k \( x_(1 tilde.op k + 1) \, zeta \, t \), quad quad quad quad quad quad quad quad quad quad quad med med med med med med k = 3 \, 4 \, dots.h \, n - 1, l ""_n \( z^(\( 0 tilde.op n - 1 \)) \, u \, zeta ""^(\( 0 tilde.op n - 2 \)) \, t \) = frac(partial l_(n - 1) \( z^(\( 0 tilde.op n - 2 \)) \, x_n \, zeta ""^(\( 0 tilde.op n - 3 \)) \, t \), partial x_n) g ""_n \( x_(1 tilde.op n) \, u \, t \)) $)

且初始值为

#eqn("8.11", $ h_1 \( z \, zeta \, t \) = f_1 \( x_1 \, zeta \, t \) \, thin l_1 \( z \, x_2 \, zeta \, t \) = g ""_1 \( x_(1 tilde.op 2) \, zeta \, t \) \, $)

并且在式 (8.9)–(8.10) 中，$x_i \, #h(0em) i = 1 \, 2 \, dots.h \, n $ 均由变换 (8.7) 给出或确定。

上述定理的证明请参见附录 B。

*注 8.1* 假设 8.1 是一个全局假设，因为它要求 (8.2) 对 $x_i in bb(R)^r \, #h(0em) i = 1 \, 2 \, dots.h \, n$ 成立。可以考虑将该假设放宽为局部假设。如果该假设仅在某个集合 $Omega subset bb(R)^(n r)$ 上成立，则所导出的高阶系统 (8.8) 是在某个由 $Omega'$ 经变换 (8.7) 确定的集合 $Omega$ 上的子全驱系统模型。

*注 8.2* 一旦获得全驱系统模型 (8.8)，系统的控制器便可简单地设计为 (Duan, 2020a, 2021a)

#eqn("8.12", $ cases(u = - l ""_n^(- 1) (z^(\( 0 tilde.op n - 1 \)) \, u^(*) \, zeta^(\( 0 tilde.op n - 2 \)) \, t), u^(*) = h_n \( z^(\( 0 tilde.op n - 1 \)) \, zeta \, t \) + A_(0 tilde.op n - 1) z^(\( 0 tilde.op n - 1 \)) - v) $)

这给出如下线性时不变闭环系统：

#eq0($ z^(\( n \)) + A_(0 tilde.op n - 1) z^(\( 0 tilde.op n - 1 \)) = v \, $)

其中 $v$ 是某个外部信号，而 $A_(0 tilde.op n - 1)$ 是使 $Phi \( A_(0 tilde.op n - 1) \)$ 稳定的任意矩阵。求解矩阵 $A_(0 tilde.op n - 1)$ 的完整参数化方法在 Duan (2020a) 中给出 [另见 Duan (2021a) 中的命题 2]。

通过上述定理的证明，我们可以观察到变换 ( 8.7) 实际上是如下变换的逆 $(x_(1 tilde.op n) mapsto z^(\( 0 tilde.op n - 1 \)))$：

#eqn("8.13", $ z^(\( 0 tilde.op n - 1 \)) = mat(delim: "[", x_1; h ""_1 (x_1 \, zeta \, t) + l_1 \( x_(1 tilde.op 2) \, zeta \, t \); h ""_2 \( x_(1 tilde.op 2) \, zeta ""^(\( 0 tilde.op 1 \)) \, t \) + l_2 \( x_(1 tilde.op 3) \, zeta \, t \); dots.v; h ""_(n - 1) \( x_(1 tilde.op n - 1) \, zeta ""^(\( 0 tilde.op n - 2 \)) \, t \) + l_(n - 1) \( x_(1 tilde.op n) \, zeta^(\( 0 tilde.op n - 3 \)) \, t \)) . $)

对于每个 $x_(1 tilde.op n)$，(8.13) 显然给出唯一的 $z^(\( 0 tilde.op n - 1 \))$。反过来，给定 $z^(\( 0 tilde.op n - 1 \))$，则我们得到 $x_(1 tilde.op n)$。因此，变换 (8.7) 或 (8.13) 是全局一一对应的。此外，从 (8.13) 可以清楚地看出，$x_(1 tilde.op n) = 0$ 蕴含 $z^(\( 0 tilde.op n - 1 \)) = 0$。因此，变换 (8.7) 或 (8.13) 也保持原点不变。

=== 8.1.3 特殊情况

==== $g ""_i (dot.op)$ 与 $x_(1 tilde.op i) $、$i = 1 \, 2 \, dots.h \, n$ 以及 $zeta$ 无关的情形

在本小节中，让我们考虑如下特殊情形：

#eqn("8.14", $ cases(g ""_i \( x_(1 tilde.op i + 1) \, zeta \, t \) = g_i (x_(i + 1) \, t) in bb(R)^r \, i = 1 \, 2 \, dots.h \, n - 1, g ""_n \( x_(1 tilde.op n) \, u \, zeta \, t \) = g_n (u \, t) .) $)

在这种情况下，非仿射严格反馈系统 (8.1) 变为

#eqn("8.15", $ cases(dot(x)_1 = f_1 \( x_1 \, zeta \, t \) + g ""_1 \( x_2 \, t \), dot(x)_2 = f_2 \( x_(1 tilde.op 2) \, zeta \, t \) + g ""_2 \( x_3 \, t \), quad #h(0em) quad #h(0em) dots.v, dot(x)_(n - 1) = f_(n - 1) \( x_(1 tilde.op n - 1) \, zeta \, t \) + g ""_(n - 1) \( x_n \, t \), dot(x)_n = f_n \( x_(1 tilde.op n) \, zeta \, t \) + g ""_n \( u \, t \) .) $)

*假设 8.1* 变为

*假设 8.2* 对任意 $x_i in bb(R)^r \, #h(0em) i = 1 \, 2 \, dots.h \, n$、$zeta in bb(R)^m$ 和 $t gt.eq 0$，有

#eqn("8.16", $ cases(det frac(partial, partial x_(i + 1)) g_i \( x_(i + 1) \, t \) eq.not 0 \, quad i = 1 \, 2 \, dots.h \, n - 1, det frac(partial, partial u) g_n \( u \, t \) eq.not 0 .) $)

由 (8.14)，我们有

#eq0($ dot(g) ""_i \( x_(1 tilde.op i + 1) \, zeta \, t \) = frac(partial g_i (x_(i + 1) \, t), partial x_(i + 1)) dot(x)_(i + 1) + frac(partial g_i (x_(i + 1) \, t), partial t) \, #h(0em) i = 1 \, 2 \, dots.h \, n - 1 . $)

对 $i = 1 \, 2 \, dots.h \, n$，令

#eq0($ frac(partial, partial x_(1 tilde.op i)) g_i \( x_(1 tilde.op i + 1) \, zeta \, t \) & = 0 \,\
frac(partial, partial zeta) g_i \( x_(1 tilde.op i + 1) \, zeta \, t \) & = 0 \, $)

以及

#eq0($ frac(partial g_i \( x_(1 tilde.op i + 1) \, zeta \, t \), partial x_(i + 1)) & = frac(partial g_i (x_(i + 1) \, t), partial x_(i + 1)) \,\
frac(partial g_i \( x_(1 tilde.op i + 1) \, zeta \, t \), partial t) & = frac(partial g_i (x_(i + 1) \, t), partial t) \, $)

其中 $x_(n + 1) = u$，立即得到以下推论。

*推论 8.1* 设假设 8.2 满足，则在以下变换下：

#eqn("8.17", $ cases(x_1 = z, x_2 = g_1^(- 1) (y_1 \, t) \, upright(" ") y_1 = dot(x)_1 - f_1 \( x_1 \, zeta \, t \), x_(k + 1) = l_k^(- 1) (z^(\( 0 tilde.op k - 1 \)) \, y_k \, zeta ""^(\( 0 tilde.op k - 2 \)) \, t) \, upright(" ") y_k = z^((k)) - h_k \( z^(\( 0 tilde.op k - 1 \)) \, zeta ""^(\( 0 tilde.op k - 1 \)) \, t \), quad quad quad quad quad quad quad quad k = 2 \, 3 \, dots.h \, n - 1) $)

广义严格反馈非线性系统 (8.15) 可以等价变换为以下 FAS 模型：

#eqn("8.18", $ z^(\( n \)) = h_n \( z^(\( 0 tilde.op n - 1 \)) \, zeta ""^(\( 0 tilde.op n - 1 \)) \, t \) + l ""_n \( z^(\( 0 tilde.op n - 1 \)) \, u \, zeta ""^(\( 0 tilde.op n - 2 \)) \, t \) \, $)

其中向量函数 $h_n \( z^(\( 0 tilde.op n - 1 \)) \, zeta ""^(\( 0 tilde.op n - 1 \)) \, t \)$ 和 $l ""_n \( z^(\( 0 tilde.op n - 1 \)) \, u \, zeta ""^(\( 0 tilde.op n - 2 \)) \, t \)$ 由以下递推给出

#eqn("8.19", $ cases(h_2 \( z^(\( 0 tilde.op 1 \)) \, zeta^(\( 0 tilde.op 1 \)) \, t \) = dot(h)_1 \( z \, zeta \, t \) + frac(partial l ""_1 \( z \, x_2 \, t \), partial z) dot(z) + frac(partial l ""_1 \( z \, x_2 \, t \), partial t), quad quad quad quad quad quad quad quad quad quad quad + frac(partial l ""_1 \( z \, x_2 \, t \), partial x_2) f_2 \( x_(1 tilde.op 2) \, zeta \, t \), h_k \( z^(\( 0 tilde.op k - 1 \)) \, zeta^(\( 0 tilde.op k - 1 \)) \, t \) = dot(h)_(k - 1) \( z^(\( 0 tilde.op k - 2 \)) \, zeta^(\( 0 tilde.op k - 2 \)) \, t \), quad quad quad quad quad quad quad quad quad quad quad + frac(partial l ""_(k - 1) \( z^(\( 0 tilde.op k - 2 \)) \, x_k \, zeta^(\( 0 tilde.op k - 3 \)) \, t \), partial z^(\( 0 tilde.op k - 2 \))) dot(z)^(\( 0 tilde.op k - 2 \)), quad quad quad quad quad quad quad quad quad quad quad + frac(partial l ""_(k - 1) \( z^(\( 0 tilde.op k - 2 \)) \, x_k \, zeta^(\( 0 tilde.op k - 3 \)) \, t \), partial zeta^(\( 0 tilde.op k - 2 \))) dot(zeta)^(\( 0 tilde.op k - 2 \)), quad quad quad quad quad quad quad quad quad quad quad + frac(partial l ""_(k - 1) \( z^(\( 0 tilde.op k - 2 \)) \, x_k \, zeta^(\( 0 tilde.op k - 3 \)) \, t \), partial t), quad quad quad quad quad quad quad quad quad quad quad + frac(partial l ""_(k - 1) \( z^(\( 0 tilde.op k - 2 \)) \, x_k \, zeta^(\( 0 tilde.op k - 3 \)) \, t \), partial x_k) f_k \( x_(1 tilde.op k) \, zeta \, t \), quad quad quad quad quad quad quad med med med med med med med quad quad quad quad k = 3 \, 4 \, dots.h \, n) $)

以及

#eqn("8.20", $ cases(l ""_k (z^(\( 0 tilde.op k - 1 \)) \, x_(k + 1) \, zeta ""^(\( 0 tilde.op k - 2 \)) \, t) = frac(partial g ""_1 \( x_2 \, t \), partial x_2) frac(partial g ""_2 \( x_3 \, t \), partial x_3) dots.h.c frac(partial g ""_(k - 1) \( x_k \, t \), partial x_k) g_k (x_(k + 1) \, t), upright("                                     ") k = 2 \, 3 \, dots.h \, n - 1, l ""_n \( z^(\( 0 tilde.op n - 1 \)) \, u \, zeta ""^(\( 0 tilde.op n - 2 \)) \, t \) = frac(partial l ""_(n - 1) \( z^(\( 0 tilde.op n - 2 \)) \, x_n \, zeta ""^(\( 0 tilde.op n - 3 \)) \, t \), partial x_n) g ""_n \( u \, t \)) $)

其中

#eq0($ h_1 \( z \, zeta \, t \) = f_1 \( x_1 \, zeta \, t \) \, thin l_1 \( z \, x_2 \, t \) = g ""_1 \( x_2 \, t \) \, $)

并且在 (8.19)–(8.20) 中，状态向量 $x_k \, #h(0em) k = 2 \, 3 \, dots.h \, n $ 均由变换 (8.17) 给出或确定。

*注 8.3* 处理特殊非仿射 SFS (8.15) 的另一种方式是将其转换为仿射 SFS。事实上，应用以下变换

#eqn("8.21", $ cases(hat(x)_1 = x_1, hat(x)_(i + 1) = g ""_i \( x_(i + 1) \, t \) \, #h(0em) k = 1 \, 2 \, dots.h \, n - 1, hat(u) = g ""_n \( u \, t \)) $)

用于 SFS (8.15) 会立即将其转换为以下 SFS：

#eqn("8.22", $ cases(dot(hat(x)) ""_1 = f_1 \( hat(x)_1 \, zeta \, t \) + hat(x)_2, dot(hat(x)) ""_2 = frac(partial g ""_1 \( x_2 \, t \), partial x_2) f_2 \( x_(1 tilde.op 2) \, zeta \, t \) + frac(partial g ""_1 \( x_2 \, t \), partial t) + G_2 (x_2 \, t) hat(x)_3, quad #h(0em) quad #h(0em) dots.v, dot(hat(x)) ""_(n - 1) = frac(partial g ""_(n - 2) \( x_(n - 1) \, t \), partial x_(n - 1)) f_(n - 1) \( x_(1 tilde.op n - 1) \, zeta \, t \) + frac(partial g ""_(n - 2) \( x_(n - 1) \, t \), partial t) + G_(n - 1) (x_(n - 1) \, t) hat(x)_n, dot(hat(x)) ""_n = frac(partial g ""_(n - 1) \( x_n \, t \), partial x_n) f_n \( x_(1 tilde.op n) \, zeta \, t \) + frac(partial g ""_(n - 1) \( x_n \, t \), partial t) + G_n (x_n \, t) hat(u)) $)

其中

#eq0($ G_i (x_i \, t) = frac(partial g ""_(i - 1) \( x_i \, t \), partial x_i) \, #h(0em) i = 2 \, 3 \, . . . \, n \, $)

这已在 Duan (2021b) 中处理。

==== $f_i \( x_(1 tilde.op i) \, zeta \, t \) = 0 \, #h(0em) i = 1 \, 2 \, . . . \, n$ 的情形

在这种情况下，非仿射 SFS (8.1) 变为以下新型非仿射 SFS：

#eqn("8.23", $ cases(dot(x)_1 = g ""_1 \( x_(1 tilde.op 2) \, zeta \, t \), dot(x)_2 = g ""_2 \( x_(1 tilde.op 3) \, zeta \, t \), quad #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) dots.v, dot(x)_(n - 1) = g ""_(n - 1) \( x_(1 tilde.op n) \, zeta \, t \), dot(x)_n = g ""_n \( x_(1 tilde.op n) \, u \, zeta \, t \) .) $)

上述系统类似于文献中已有的伪纯反馈系统（参见，例如，Zhang et al., 2025a）。

设定

#eq0($ f_i \( x_(1 tilde.op i) \, zeta \, t \) = 0 \, upright(" ") i = 1 \, 2 \, dots.h \, n $)

在定理 8.1 中给出如下推论。

*推论 8.2* 设假设 8.1 满足，则在下述变换下

#eqn("8.24", $ cases(x_1 = z, x_2 = g_1^(- 1) \( z \, y_1 \, zeta \, t \) \, upright(" ") y_1 = dot(z), x_(k + 1) = l_k^(- 1) \( z^(\( 0 tilde.op k - 1 \)) \, y_k \, zeta ""^(\( 0 tilde.op k - 2 \)) \, t \) \, upright(" ") y_k = z^(\( k \)) - h_k \( z^(\( 0 tilde.op k - 1 \)) \, zeta ""^(\( 0 tilde.op k - 1 \)) \, t \), quad quad quad k = 2 \, 3 \, dots.h \, n - 1) $)

广义严格反馈系统 (8.23) 可变换为如下全驱系统：

#eqn("8.25", $ z^(\( n \)) = h_n \( z^(\( 0 tilde.op n - 1 \)) \, zeta^(\( 0 tilde.op n - 1 \)) \, t \) + l_n \( z^(\( 0 tilde.op n - 1 \)) \, u \, zeta ""^(\( 0 tilde.op n - 2 \)) \, t \) \, $)

其中向量函数 $h_n \( z^(\( 0 tilde.op n - 1 \)) \, zeta^(\( 0 tilde.op n - 1 \)) \, t \)$ 和 $l_n \( z^(\( 0 tilde.op n - 1 \)) \, u \, zeta^(\( 0 tilde.op n - 2 \)) \, t \)$ 由下式递推给出

#eqn("8.26", $ cases(h_2 \( z^(\( 0 tilde.op 1 \)) \, zeta^(\( 0 tilde.op 1 \)) \, t \) = dot(h)_1 \( z \, zeta \, t \) + frac(partial l ""_1 \( z \, x_2 \, zeta \, t \), partial z) dot(z) + frac(partial l ""_1 \( z \, x_2 \, zeta \, t \), partial zeta) dot(zeta), quad quad quad quad quad quad quad quad quad #h(2em) #h(2em) + frac(partial l ""_1 \( z \, x_2 \, zeta \, t \), partial t), h_k \( z^(\( 0 tilde.op k - 1 \)) \, zeta^(\( 0 tilde.op k - 1 \)) \, t \) = dot(h)_(k - 1) \( z^(\( 0 tilde.op k - 2 \)) \, zeta ""^(\( 0 tilde.op k - 2 \)) \, t \), quad quad quad quad quad quad quad quad quad quad quad #h(2em) #h(2em) + frac(partial l ""_(k - 1) \( z^(\( 0 tilde.op k - 2 \)) \, x_k \, zeta ""^(\( 0 tilde.op k - 3 \)) \, t \), partial z^(\( 0 tilde.op k - 2 \))) dot(z)^(\( 0 tilde.op k - 2 \)), quad quad quad quad quad quad quad quad quad quad quad #h(2em) #h(2em) + frac(partial l ""_(k - 1) \( z^(\( 0 tilde.op k - 2 \)) \, x_k \, zeta ""^(\( 0 tilde.op k - 3 \)) \, t \), partial zeta^(\( 0 tilde.op k - 3 \))) dot(zeta)^(\( 0 tilde.op k - 3 \)) + frac(partial l ""_(k - 1) \( z^(\( 0 tilde.op k - 2 \)) \, x_k \, zeta ""^(\( 0 tilde.op k - 3 \)) \, t \), partial t), quad quad quad quad quad quad quad med med med med med med med quad quad quad quad quad quad quad quad #h(2em) #h(2em) k = 3 \, 4 \, dots.h \, n) $)

以及

#eqn("8.27", $ cases(l ""_2 \( z^(\( 0 tilde.op 1 \)) \, x_3 \, zeta \, t \) = frac(partial l_1 \( z \, x_2 \, zeta \, t \), partial x_2) g ""_2 \( x_(1 tilde.op 3) \, zeta \, t \), l ""_k \( z^(\( 0 tilde.op k - 1 \)) \, x_(k + 1) \, zeta \, t \) = frac(partial l_(k - 1) \( z^(\( 0 tilde.op k - 2 \)) \, x_k \, zeta ""^(\( 0 tilde.op k - 3 \)) \, t \), partial x_k) g ""_k \( x_(1 tilde.op k + 1) \, zeta \, t \), med med med med med med med med med med med med med med med med med med med med med med med med med med k = 3 \, 4 \, dots.h \, n - 1, l ""_n \( z^(\( 0 tilde.op n - 1 \)) \, u \, zeta \, t \) = frac(partial l_(n - 1) \( z^(\( 0 tilde.op n - 2 \)) \, x_n \, zeta ""^(\( 0 tilde.op n - 3 \)) \, t \), partial x_n) g ""_n \( x_(1 tilde.op n) \, u \, zeta \, t \)) $)

且初始值为

#eqn("8.28", $ h_1 \( z \, zeta \, t \) = 0 \, thin l_1 \( z \, x_2 \, zeta \, t \) = g ""_1 \( x_(1 tilde.op 2) \, zeta \, t \) \, $)

其中在 (8.26)–(8.27) 中，$x_i \, #h(0em) i = 2 \, 3 \, dots.h \, n $ 均由变换 (8.24) 给出或确定。

显然，这是 Zhang et al. (2025a) 中结果的略微推广。

== 8.2 二阶非仿射严格反馈系统

在许多工程应用中，非线性行为广泛存在，使得非线性系统的控制成为一个关键且具有挑战性的研究课题 (Krstic et al., 1995)。与线性系统不同，非线性系统具有更大的建模灵活性，能够刻画复杂的物理现象。然而，与线性系统相比，这显著增加了非线性系统控制器分析与设计的复杂性；迄今为止，对于一般非线性系统尚不存在统一框架。为应对这些挑战，研究人员关注具有特定结构性质的非线性系统，因为在这类系统中理论发展变得更易处理。其中，严格反馈系统类因其层次结构以及能够对广泛的物理系统进行建模而受到显著关注，包括机器人系统 (Khalil, 2002a)、导弹与卫星控制系统 (Kim et al., 2004)、船舶鳍减摇系统 (Yang et al., 2004) 等等。

严格反馈系统中设计控制器的一种典型递推方法是反步法，其最初由 Tsinias (1989)、Byrnes and Isidori (1989) 以及 Sontag and

Sussmann (1988)。该方法已成为非线性控制理论中应用最广泛的工具之一，并在过去几十年中取得了大量有意义的结果（Wen et al., 2018; Zuo & Wang, 2023; Wang et al., 2025a）。然而，随着对非线性系统研究的深入，反步法存在一个被称为“微分爆炸”的严重缺陷。具体而言，随着系统阶数的增加，递归设计需要对虚拟控制律进行反复求导，导致复杂度不断增加，难以实现，并可能在实际系统中引起数值不稳定。为缓解这一问题，研究人员提出了若干改进或增强方法。例如，动态面控制引入低通滤波器来近似虚拟控制导数，从而避免反复求导的需要（Swaroop et al., 2000）。类似地，基于指令滤波的反步法采用跟踪滤波器来简化控制律的实现（Dong et al., 2012）。尽管这些技术在一定程度上减轻了反复求导的负担，但它们仍然依赖于系统的一阶状态空间表示。这构成了一个显著局限，因为许多物理系统天然由二阶或高阶动力学形式建模（Duan, 2021a）。将反步法或其变体应用于此类系统通常需要将其转化为等价的一阶状态空间形式。这种转化不仅增加了建模复杂度，也使控制器设计更加困难，特别是由于需要在变换后的坐标中构造合适的李雅普诺夫函数，而对于一般的二阶或高阶非线性系统，这通常在解析上难以处理（Duan, 2021e）。

最近，Duan 在 Duan (2021a, 2021e, 2021g) 中提出了一种新颖的 FAS 方法，该方法利用全驱特性，允许直接针对高阶系统进行控制器设计，从而避免了复杂状态变换的需要。凭借这一优势，FAS 方法为非线性控制理论开辟了新的探索方向，引起了学者们的广泛关注 (Duan, 2024e)。特别地，FAS 方法为处理 Duan (2021b) 中广义 SFS 的镇定问题提供了新视角，这与基于状态空间的框架完全不同。具体而言，在 Duan (2021b) 的工作中，首先引入了传统一阶、二阶和高阶 SFS 的广义形式，然后提出了将它们变换为等价 HOFAS 模型的递推解。在此基础上，越来越多的研究工作成功应用 HOFAS 框架来处理各种 SFS，展示了其在简化控制器设计和避免“微分爆炸”方面的有效性。例如，Duan (2021c, 2021d) 分别研究了具有未知参数的广义 SFS 的鲁棒控制和自适应控制问题。在 Meng et al. (2022) 中，HOFAS 框架与自适应事件触发控制相结合，以处理不确定 HOFAS。此外，Cai et al. (2023a) 提出了一种主动容错控制策略。另外，为进一步扩展 FAS 方法的适用性，Zhang et al. (2025a) 的近期工作分别针对一阶、二阶和混合阶伪纯反馈系统提供了一组微分同胚变换，从而推导出相应的 HOFAS 模型。

值得注意的是，上述大多数结果的一个共同特征在于它们依赖于控制输入的仿射结构，即输入在系统动力学中显式且线性地出现。然而，在许多实际系统中，控制输入可能以非仿射甚至高度非线性的方式进入系统。对于此类非线性非仿射 SFS，镇定问题仍然是一个具有挑战性且尚未解决的问题，因为即使是经典的反步工具也不再适用。受上述讨论启发，本节旨在 FAS 方法框架内研究一类广义二阶非仿射 SFS 的控制综合问题。通过构造一组新颖的微分同胚变换并采用升阶降维的思想，所考虑的广义非仿射二阶 SFS 被等价变换为 HOFAS 模型，从而实现可处理的控制器设计。

=== 8.2.1 问题描述

考虑如下具有参数向量 $zeta in bb(R)^m$ 的时变二阶非仿射严格反馈系统（SFS）：

#eqn("8.29", $ cases(dot.double(x)_1 = f_1 \( x_1^(\( 0 tilde.op 1 \)) \, zeta \, t \) + g ""_1 \( x_1^(\( 0 tilde.op 1 \)) \, x_2 \, zeta \, t \), dot.double(x)_2 = f_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \, zeta \, t \) + g ""_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \, x_3 \, zeta \, t \), quad #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) dots.v, dot.double(x)_(n - 1) = f_(n - 1) \( x_(1 tilde.op n - 1)^(\( 0 tilde.op 1 \)) \, zeta \, t \) + g ""_(n - 1) \( x_(1 tilde.op n - 1)^(\( 0 tilde.op 1 \)) \, x_n \, zeta \, t \), dot.double(x)_n = f_n \( x_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \, zeta \, t \) + g ""_n \( x_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \, u \, zeta \, t \)) $)

其中 $x_i in bb(R)^r$, $i = 1 \, 2 \, dots.h \, n $ 是状态向量，$u in bb(R)^r$ 是控制输入，$f_i \( x_(1 tilde.op i)^(\( 0 tilde.op 1 \)) \, zeta \, t \)$, $i = 1 \, 2 \, dots.h \, n \,$$g ""_i \( x_(1 tilde.op i)^(\( 0 tilde.op 1 \)) \, x_(i + 1) \, zeta \, t \)$, $i = 1 \, 2 \, dots.h \, n - 1 $ 以及 $g ""_n \( med x_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \, u \, zeta \, t \)$ 是充分光滑的 $r$ 维向量函数。

如果满足以下假设，则上述系统 (8.29) 称为非仿射 SFS：

*假设 8.3* 对任意 $x_i in bb(R)^r \, #h(0em) i = 1 \, 2 \, dots.h \, n$，$zeta in bb(R)^m$ 以及 $forall t gt.eq 0$，有

#eqn("8.30", $ cases(det frac(partial, partial x_(i + 1)) g_i \( x_(1 tilde.op i)^(\( 0 tilde.op 1 \)) \, x_(i + 1) \, zeta \, t \) eq.not 0 \, quad i = 1 \, 2 \, dots.h \, n - 1, det frac(partial, partial u) g_n \( x_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \, u \, zeta \, t \) eq.not 0 .) $)

上述假设的含义体现在以下事实中：

#li([•], [#set par(first-line-indent: 0pt); 对每个 $i = 1 \, 2 \, dots.h \, n - 1$，$g ""_i \( x_(1 tilde.op i)^(\( 0 tilde.op 1 \)) \, x_(i + 1) \, zeta \, t \)$ 关于 $x_(i + 1)$ 的反函数对所有 $x_(1 tilde.op i)^(\( 0 tilde.op 1 \)) in bb(R)^(2 i r) \,$$zeta in bb(R)^m$ 以及 $t gt.eq 0$ 存在；])
#v(0.2em)
#li([•], [#set par(first-line-indent: 0pt); $g ""_n \( x_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \, u \, zeta \, t \)$ 关于 $u$ 的反函数对所有 $x_(1 tilde.op n)^(\( 0 tilde.op 1 \)) in bb(R)^(2 n r) \,$$zeta in bb(R)^m$ 以及 $t gt.eq 0$ 存在；])
#v(0.2em)
#li([•], [#set par(first-line-indent: 0pt); 对任意 $y_i in bb(R)^r \,$$i = 1 \, 2 \, dots.h \, n - 1 $，以下方程 #parbreak #eqn("8.31", $ g ""_i \( x_(1 tilde.op i)^(\( 0 tilde.op 1 \)) \, x_(i + 1) \, zeta \, t \) = y_i \, upright(" ") t gt.eq 0 \, $) #parbreak 关于 $x_(i + 1) in bb(R)^r $ 有解，且该解也可表示为 #parbreak #eqn("8.32", $ x_(i + 1) = g_i^(- 1) \( x_(1 tilde.op i)^(\( 0 tilde.op 1 \)) \, y_i \, zeta \, t \) \; $)])
#v(0.2em)
#li([•], [#set par(first-line-indent: 0pt); 对任意 $y_n in bb(R)^r $，以下方程 #parbreak #eqn("8.33", $ g ""_n \( x_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \, u \, zeta \, t \) = y_n \, upright("  ") forall t gt.eq 0 \, $) #parbreak 关于 $u in bb(R)^r $ 有解，且该解也可表示为 #parbreak #eqn("8.34", $ u = g_n^(- 1) \( x_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \, y_n \, zeta \, t \) . $)])
#v(0.2em)

在某些高维情形下，上述假设 8.3 可能难以验证。建议在此类情形下考虑采用符号计算技术予以辅助。

本节的目的是找到一个同胚，使得上述非仿射严格反馈系统 (8.29) 在该同胚下等价地转换为一个非仿射全驱系统。

=== 8.2.2 递推求解

对于这一广义形式 (8.29)，当 $r$ 和 $n$ 较大时，一些现有的控制方法（如反步法）由于“微分爆炸”问题可能变得极其困难甚至无法应用。然而，如果我们能将其转换为全驱系统模型，则其控制问题便可以轻松方便地得到解决 (Duan, 2021a)。

*定理 8.2* 设假设 8.3 满足，则在如下变换下

#eqn("8.35", $ cases(x_1 = z, x_2 = g_1^(- 1) \( z^(\( 0 tilde.op 1 \)) \, y_1 \, zeta \, t \) \, upright(" ") y_1 = dot.double(z) - f_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \), x_(k + 1) = l_k^(- 1) \( z^(\( 0 tilde.op 2 k - 1 \)) \, y_k \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \) \, upright(" ") y_k = z^(\( 2 k \)) - h_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta^(\( 0 tilde.op 2 k - 2 \)) \, t \), quad quad quad quad quad quad quad quad k = 2 \, 3 \, dots.h \, n - 1) $)

以及

#eqn("8.36", $ cases(dot(x)_1 = dot(z), dot(x)_2 = frac(upright(d) g_1^(- 1) \( z^(\( 0 tilde.op 1 \)) \, y_1 \, zeta \, t \), upright(d) t), dot(x)_(k + 1) = frac(upright(d) l_k^(- 1) \( z^(\( 0 tilde.op 2 k - 1 \)) \, y_k \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \), upright(d) t) \, upright(" ") k = 2 \, 3 \, dots.h \, n - 1) $)

广义非仿射严格反馈非线性系统 (8.29) 可以转换为如下全驱系统：

#eqn("8.37", $ z^(\( 2 n \)) = h_n \( z^(\( 0 tilde.op 2 n - 1 \)) \, zeta^(\( 0 tilde.op 2 n - 2 \)) \, t \) + l_n \( z^(\( 0 tilde.op 2 n - 1 \)) \, u \, zeta^(\( 0 tilde.op 2 n - 4 \)) \, t \) \, $)

其中向量函数 $h_n \( z^(\( 0 tilde.op 2 n - 1 \)) \, zeta^(\( 0 tilde.op 2 n - 2 \)) \, t \)$ 和 $l_n \( z^(\( 0 tilde.op 2 n - 1 \)) \, u \, zeta^(\( 0 tilde.op 2 n - 4 \)) \, t \)$ 由下式递推给出

#eqn("8.38", $ & h_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta^(\( 0 tilde.op 2 k - 2 \)) \, t \)\
 & = dot(tilde(f))_(k - 1) \( z^(\( 0 tilde.op 2 k - 2 \)) \, zeta^(\( 0 tilde.op 2 k - 3 \)) \, t \)\
 & quad + dot(tilde(g))_(k - 1) \( z^(\( 0 tilde.op 2 k - 2 \)) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \) dot(x)_k\
 & quad + tilde(g) ""_(k - 1) \( z^(\( 0 tilde.op 2 k - 2 \)) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \) f_k \( x_(1 tilde.op k)^(\( 0 tilde.op 1 \)) \, zeta \, t \) \,\
 & l ""_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, x_(k + 1) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \)\
 & = tilde(g)_(k - 1) \( z^(\( 0 tilde.op 2 k - 2 \)) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \) g ""_k \( x_(1 tilde.op k)^(\( 0 tilde.op 1 \)) \, x_(k + 1) \, zeta \, t \) \, $)

#eqn("8.39", $ & h_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta^(\( 0 tilde.op 2 k - 2 \)) \, t \)\
 & = dot(tilde(f))_(k - 1) \( z^(\( 0 tilde.op 2 k - 2 \)) \, zeta^(\( 0 tilde.op 2 k - 3 \)) \, t \)\
 & quad + dot(tilde(g))_(k - 1) \( z^(\( 0 tilde.op 2 k - 2 \)) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \) dot(x)_k\
 & quad + tilde(g) ""_(k - 1) \( z^(\( 0 tilde.op 2 k - 2 \)) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \) f_k \( x_(1 tilde.op k)^(\( 0 tilde.op 1 \)) \, zeta \, t \) \,\
 & l ""_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, x_(k + 1) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \)\
 & = tilde(g)_(k - 1) \( z^(\( 0 tilde.op 2 k - 2 \)) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \) g ""_k \( x_(1 tilde.op k)^(\( 0 tilde.op 1 \)) \, x_(k + 1) \, zeta \, t \) \, $)

对 $k = 2 \, 3 \, dots.h \, n$，其中 $x_(n + 1) = u$，且

#eqn("8.40", $ &  & tilde(f)_1 \( z^(\( 0 tilde.op 2 \)) \, zeta^(\( 0 tilde.op 1 \)) \, t \)\
 & = dot(h)_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) + frac(partial l_1 \( z^(\( 0 tilde.op 1 \)) \, x_2 \, zeta \, t \), partial t)\
 &  & + frac(partial l_1 \( z^(\( 0 tilde.op 1 \)) \, x_2 \, zeta \, t \), partial z^(\( 0 tilde.op 1 \))) dot(z)^(\( 0 tilde.op 1 \)) + frac(partial l_1 \( z^(\( 0 tilde.op 1 \)) \, x_2 \, zeta \, t \), partial zeta) dot(zeta) \, $)

#eqn("8.41", $ tilde(g)_1 \( z^(\( 0 tilde.op 2 \)) \, zeta \, t \) = frac(partial l_1 \( z^(\( 0 tilde.op 1 \)) \, x_2 \, zeta \, t \), partial x_2) \, $)

以及

#eqn("8.42", $ tilde(f)_(k - 1) \( z^(\( 0 tilde.op 2 k - 2 \)) \, zeta^(\( 0 tilde.op 2 k - 3 \)) \, t \) \
 & = dot(h)_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \)\
 & quad + frac(partial l_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, x_k \, zeta^(\( 0 tilde.op 2 k - 6 \)) \, t \), partial t)\
 & quad + frac(partial l_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, x_k \, zeta^(\( 0 tilde.op 2 k - 6 \)) \, t \), partial z^(\( 0 tilde.op 2 k - 3 \))) dot(z)^(\( 0 tilde.op 2 k - 3 \))\
 & quad + frac(partial l_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, x_k \, zeta^(\( 0 tilde.op 2 k - 6 \)) \, t \), partial zeta^(\( 0 tilde.op 2 k - 6 \))) dot(zeta)^(\( 0 tilde.op 2 k - 6 \)) \,\
tilde(g)_(k - 1) \( z^(\( 0 tilde.op 2 k - 2 \)) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \) \
 & = frac(partial l_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, x_k \, zeta^(\( 0 tilde.op 2 k - 6 \)) \, t \), partial x_k) \, $)

#eqn("8.43", $ tilde(f)_(k - 1) \( z^(\( 0 tilde.op 2 k - 2 \)) \, zeta^(\( 0 tilde.op 2 k - 3 \)) \, t \) \
 & = dot(h)_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \)\
 & quad + frac(partial l_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, x_k \, zeta^(\( 0 tilde.op 2 k - 6 \)) \, t \), partial t)\
 & quad + frac(partial l_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, x_k \, zeta^(\( 0 tilde.op 2 k - 6 \)) \, t \), partial z^(\( 0 tilde.op 2 k - 3 \))) dot(z)^(\( 0 tilde.op 2 k - 3 \))\
 & quad + frac(partial l_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, x_k \, zeta^(\( 0 tilde.op 2 k - 6 \)) \, t \), partial zeta^(\( 0 tilde.op 2 k - 6 \))) dot(zeta)^(\( 0 tilde.op 2 k - 6 \)) \,\
tilde(g)_(k - 1) \( z^(\( 0 tilde.op 2 k - 2 \)) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \) &= frac(partial l_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, x_k \, zeta^(\( 0 tilde.op 2 k - 6 \)) \, t \), partial x_k) \, $)

对 $k = 3 \, 4 \, dots.h \, n$，初始值为

#eqn("8.44", $ cases(h_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) = f_1 \( x_1^(\( 0 tilde.op 1 \)) \, zeta \, t \), l_1 \( z^(\( 0 tilde.op 1 \)) \, x_2 \, zeta \, t \) = g_1 \( x_1^(\( 0 tilde.op 1 \)) \, x_2 \, zeta \, t \)) $)

而在 (8.38)–(8.39) 中，状态 $x_i^(\( 0 tilde.op 1 \)) \, #h(0em) i = 1 \, 2 \, dots.h \, n $ 均由变换 (8.35) 和 (8.36) 给出。

关于上述结果的证明，请参见附录 B。

严格反馈系统 (8.29) 显然具有如下伴随形式：

#eqn("8.45", $ cases(dot.double(x)_1 = f_1 \( x_1^(\( 0 tilde.op 1 \)) \, zeta \, t \) + g ""_1 \( med x_1^(\( 0 tilde.op 1 \)) \, dot(x)_2 \, zeta \, t \), dot.double(x)_2 = f_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \, zeta \, t \) + g ""_2 \( med x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \, dot(x)_3 \, zeta \, t \), quad #h(0em) quad #h(0em) quad #h(0em) dots.v, dot.double(x)_(n - 1) = f_(n - 1) \( x_(1 tilde.op n - 1)^(\( 0 tilde.op 1 \)) \, zeta \, t \) + g ""_(n - 1) \( x_(1 tilde.op n - 1)^(\( 0 tilde.op 1 \)) \, dot(x)_n \, zeta \, t \), dot.double(x)_n = f_n \( x_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \, zeta \, t \) + g ""_n \( x_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \, u \, zeta \, t \) .) $)

按照同样的步骤，上述严格反馈系统 (8.45) 也可以转换为全驱系统模型。我们指出，推导过程甚至更为简单，因为对于该伴随形式，每次更新仅需各子系统的一阶微分。此外，该伴随形式 (8.45) 表明，虽然 $dot(x)_(i + 1)$ 可以确定，但位置信号仍然不可获取。因此，对于伴随形式 (8.45)，整个系统仅在位置信号有界时才是稳定的。

*注 8.4* 一旦获得全驱系统模型 (8.37)，系统的控制器便可简单地设计为

#eqn("8.46", $ cases(u = - l ""_n^(- 1) (A_(0 tilde.op 2 n - 1) z^(\( 0 tilde.op 2 n - 1 \)) + u^(*)), u^(*) = h_n \( z^(\( 0 tilde.op 2 n - 1 \)) \, zeta^(\( 0 tilde.op 2 n - 2 \)) \, t \) - v) $)

从而得到以下 LTI 闭环系统：

#eq0($ z^(\( 2 n \)) + A_(0 tilde.op 2 n - 1) z^(\( 0 tilde.op 2 n - 1 \)) = v \, $)

其中 $v$ 是某个外部信号，而 $A_(0 tilde.op 2 n - 1)$ 是使 $Phi \( A_(0 tilde.op 2 n - 1) \)$ 稳定的任意矩阵。求解矩阵 $A_(0 tilde.op 2 n - 1)$ 的完整参数化方法在 Duan (2021a) 的命题 2 中给出。

通过上述定理的证明可以观察到，变换 (8.35) 和 (8.36) 在 $x_(1 tilde.op n)^(\( 0 tilde.op 1 \))$ 与 $z^(\( 0 tilde.op 2 n - 1 \))$ 之间构成一个同胚，其逆实际上由以下变换给出

#eqn("8.47", $ z^(\( 0 tilde.op 2 n - 1 \)) = mat(delim: "[", x_1^(\( 0 tilde.op 1 \)); h_1^(\( 0 tilde.op 1 \)) (x_1^(\( 0 tilde.op 1 \)) \, zeta \, t) + l_1^(\( 0 tilde.op 1 \)) (x_1^(\( 0 tilde.op 1 \)) \, x_2 \, zeta \, t); h_2^(\( 0 tilde.op 1 \)) \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \, zeta \, t \) + l ""_2^(\( 0 tilde.op 1 \)) \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \, x_3 \, zeta \, t \); dots.v; h_(n - 1)^(\( 0 tilde.op 1 \)) \( x_(1 tilde.op n - 1)^(\( 0 tilde.op 1 \)) \, zeta \, t \) + l ""_(n - 1)^(\( 0 tilde.op 1 \)) \( x_(1 tilde.op n - 1)^(\( 0 tilde.op 1 \)) \, x_n \, zeta \, t \)) . $)

对于每个 $x_(1 tilde.op n)^(\( 0 tilde.op 1 \))$，(8.47) 显然给出唯一的 $z^(\( 0 tilde.op 2 n - 1 \))$。反之，给定 $z^(\( 0 tilde.op 2 n - 1 \))$，则我们得到 $x_(1 tilde.op n)^(\( 0 tilde.op 1 \))$。因此，变换 (8.35)–(8.36) 或 (8.47) 是全局

一一对应的。此外，由 (8.47) 可以清楚地看出，$x_(1 tilde.op n)^(\( 0 tilde.op 1 \)) = 0$ 蕴含 $z^(\( 0 tilde.op 2 n - 1 \)) = 0$。因此，变换 (8.35)–(8.36) 或 (8.47) 也保持原点不变。

=== 8.2.3 特殊情形

==== $g ""_i (dot.op)$ 不依赖于 $x_(1 tilde.op i) $、$i = 1 \, 2 \, dots.h \, n $ 以及 $zeta$ 的情形

在本小节中，让我们考虑如下特殊情形：

#eqn("8.48", $ cases(g ""_i \( x_(1 tilde.op i)^(\( 0 tilde.op 1 \)) \, x_(i + 1) \, zeta \, t \) = g_i (x_(i + 1) \, t) in bb(R)^r \, upright(" ") i = 1 \, 2 \, dots.h \, n - 1, g ""_n \( x_(1 tilde.op n) \, u \, zeta \, t \) = g_n (u \, t) .) $)

在这种情况下，非仿射 SFS (8.29) 变为

#eqn("8.49", $ cases(dot.double(x)_1 = f_1 \( x_1^(\( 0 tilde.op 1 \)) \, zeta \, t \) + g ""_1 \( x_2 \, t \), dot.double(x)_2 = f_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \, zeta \, t \) + g ""_2 \( x_3 \, t \), quad #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) dots.v, dot.double(x)_(n - 1) = f_(n - 1) \( x_(1 tilde.op n - 1)^(\( 0 tilde.op 1 \)) \, zeta \, t \) + g ""_(n - 1) \( x_n \, t \), dot.double(x)_n = f_n \( x_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \, zeta \, t \) + g ""_n \( u \, t \)) $)

并且假设 8.3 变为

*假设 8.4* 对于任意 $x_i in bb(R)^r \, #h(0em) i = 1 \, 2 \, dots.h \, n$，以及 $forall t gt.eq 0$，有

#eqn("8.50", $ cases(det frac(partial, partial x_(i + 1)) g_i \( x_(i + 1) \, t \) eq.not 0 \, quad i = 1 \, 2 \, dots.h \, n - 1, det frac(partial, partial u) g_n \( u \, t \) eq.not 0 .) $)

由于 (8.48)，我们有

#eq0($ dot(g) ""_i \( x_(1 tilde.op i)^(\( 0 tilde.op 1 \)) \, x_(i + 1) \, zeta \, t \) & = dot(g) ""_i \( x_(i + 1) \, t \)\
 & = frac(partial, partial x_(i + 1)) g_i (x_(i + 1) \, t) dot(x)_(i + 1) + frac(partial, partial t) g_i (x_(i + 1) \, t) \, #h(0em) i = 1 \, 2 \, dots.h \, n - 1 . $)

因此，对 $i = 1 \, 2 \, dots.h \, n - 1$，令

#eq0($ & frac(partial, partial x_(1 tilde.op i)) g_i \( x_(1 tilde.op i)^(\( 0 tilde.op 1 \)) \, med x_(i + 1) \, zeta \, t \) = frac(partial, partial x_(1 tilde.op i)) g_i \( x_(i + 1) \, t \) = 0 \,\
 & frac(partial, partial zeta) g_i \( x_(1 tilde.op i)^(\( 0 tilde.op 1 \)) \, x_(i + 1) \, zeta \, t \) = frac(partial, partial zeta) g_i (x_(i + 1) \, t) = 0 \, $)

以及

#eq0($ & frac(partial, partial x_(i + 1)) g_i \( x_(1 tilde.op i)^(\( 0 tilde.op 1 \)) \, x_(i + 1) \, zeta \, t \) = frac(partial, partial x_(i + 1)) g_i (x_(i + 1) \, t) \,\
 & frac(partial, partial t) g_i \( x_(1 tilde.op i)^(\( 0 tilde.op 1 \)) \, x_(i + 1) \, zeta \, t \) = frac(partial, partial t) g_i (x_(i + 1) \, t) \, $)

在定理 8.2 中立即得到以下推论。

*推论 8.3* 设条件 (8.48) 和假设 8.4 满足，则在以下变换下

#eqn("8.51", $ cases(x_1 = z, x_2 = g_1^(- 1) (y_1 \, t) \, upright(" ") y_1 = dot.double(z) - f_1 \( med z^(\( 0 tilde.op 1 \)) \, zeta \, t \), x_(k + 1) = l_k^(- 1) (z^(\( 0 tilde.op 2 k - 1 \)) \, y_k \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t) \, upright(" ") y_k = z^(\( 2 k \)) - h_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta^(\( 0 tilde.op 2 k - 2 \)) \, t \), quad quad quad quad quad quad quad quad k = 2 \, 3 \, dots.h \, n - 1) $)

以及

#eqn("8.52", $ cases(dot(x)_1 = dot(z), dot(x)_2 = frac(upright(d) g_1^(- 1) \( y_1 \, t \), upright(d) t), dot(x)_(k + 1) = frac(upright(d) l_k^(- 1) \( z^(\( 0 tilde.op 2 k - 1 \)) \, y_k \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \), upright(d) t) \, upright(" ") k = 2 \, 3 \, dots.h \, n - 1) $)

广义严格反馈非线性系统 (8.29) 可以等价地变换为以下 FAS 模型：

#eqn("8.53", $ z^(\( 2 n \)) = h_n \( z^(\( 0 tilde.op 2 n - 1 \)) \, zeta^(\( 0 tilde.op 2 n - 2 \)) \, t \) + l ""_n \( med z^(\( 0 tilde.op 2 n - 1 \)) \, u \, zeta^(\( 0 tilde.op 2 n - 4 \)) \, t \) \, $)

其中对于 $k = 2 \, 3 \, dots.h \, n - 1$，

#eqn("8.54", $ cases(l ""_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, x_(k + 1) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \) = frac(partial g ""_1 \( x_2 \, t \), partial x_2) frac(partial g ""_2 \( x_3 \, t \), partial x_3) dots.h.c frac(partial g ""_(k - 1) \( x_k \, t \), partial x_k) g_k \( x_(k + 1) \, t \), l ""_n \( z^(\( 0 tilde.op 2 n - 1 \)) \, u \, zeta^(\( 0 tilde.op 2 n - 4 \)) \, t \) = frac(partial l ""_(n - 1) \( z^(\( 0 tilde.op 2 n - 3 \)) \, x_n \, zeta^(\( 0 tilde.op 2 n - 6 \)) \, t \), partial x_n) g ""_n \( u \, t \)) $)

并且对于 $k = 2 \, 3 \, dots.h \, n$，

#eqn("8.55", $ h_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta^(\( 0 tilde.op 2 k - 2 \)) \, t \) & = dot(tilde(f))_(k - 1) \( z^(\( 0 tilde.op 2 k - 2 \)) \, zeta^(\( 0 tilde.op 2 k - 3 \)) \, t \)\
 &  & + tilde(g) ""_(k - 1) \( z^(\( 0 tilde.op 2 k - 2 \)) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \) f_k \( x_(1 tilde.op k)^(\( 0 tilde.op 1 \)) \, zeta \, t \)\
 &  & + dot(tilde(g))_(k - 1) \( z^(\( 0 tilde.op 2 k - 2 \)) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \) dot(x)_k \, $)

其中

#eq0($ tilde(f)_1 \( z^(\( 0 tilde.op 2 \)) \, zeta^(\( 0 tilde.op 1 \)) \, t \) & = dot(h)_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) + frac(partial l_1 \( x_2 \, t \), partial t) \,\
tilde(g)_1 \( z^(\( 0 tilde.op 2 \)) \, zeta \, t \) & = frac(partial l_1 \( x_2 \, t \), partial x_2) \, $)

并且对于 $k = 3 \, 4 \, dots.h \, n$，

#eq0($ tilde(f)_(k - 1) \( z^(\( 0 tilde.op 2 k - 2 \)) \, zeta^(\( 0 tilde.op 2 k - 3 \)) \, t \) & = dot(h)_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \)\
 &  & + frac(partial l_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, x_k \, zeta^(\( 0 tilde.op 2 k - 6 \)) \, t \), partial t)\
 &  & + frac(partial l_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, x_k \, zeta^(\( 0 tilde.op 2 k - 6 \)) \, t \), partial z^(\( 0 tilde.op 2 k - 3 \))) dot(z)^(\( 0 tilde.op 2 k - 3 \))\
 &  & + frac(partial l_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, x_k \, zeta^(\( 0 tilde.op 2 k - 6 \)) \, t \), partial zeta^(\( 0 tilde.op 2 k - 6 \))) dot(zeta)^(\( 0 tilde.op 2 k - 6 \)) \,\
tilde(g)_(k - 1) \( z^(\( 0 tilde.op 2 k - 2 \)) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \) & = frac(partial l_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, x_k \, zeta^(\( 0 tilde.op 2 k - 6 \)) \, t \), partial x_k) \, $)

以及初始值

#eqn("8.56", $ h_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) = f_1 \( x_1^(\( 0 tilde.op 1 \)) \, zeta \, t \) \, #h(0em) l_1 \( z^(\( 0 tilde.op 1 \)) \, x_2 \, zeta \, t \) = g_1 \( x_2 \, t \) \, $)

并且在 (8.54)–(8.55) 中，状态向量 $x_k \, #h(0em) k = 2 \, 3 \, dots.h \, n $ 及其导数均由变换 (8.51) 和 (8.52) 给出。

*注 8.5* 处理特殊 SFS (8.49) 的另一种方式是将其转换为仿射 SFS。事实上，通过应用以下变换

#eqn("8.57", $ cases(hat(x)_1 = x_1, hat(x)_(k + 1) = g ""_k \( x_(k + 1) \, t \) \, #h(0em) k = 1 \, 2 \, dots.h \, n - 1, hat(u) = g ""_n \( u \, t \)) $)

作用于 SFS (8.49)，可以容易地推导出以下方程：

#eq0($ dot.double(hat(x))_1 & = dot.double(x)_1 = f_1 \( hat(x)_1^(\( 0 tilde.op 1 \)) \, zeta \, t \) + hat(x)_2 \,\
dot.double(hat(x))_k & = (frac(partial g_(k - 1) \( x_k \, t \), partial x_k) dot(x)_k + frac(partial g_(k - 1) \( x_k \, t \), partial t))'\
 & = frac(partial^2 g_(k - 1) \( x_k \, t \), partial x_k^2) \( dot(x)_k \)^2 + frac(partial g_(k - 1) \( x_k \, t \), partial x_k) dot.double(x)_k + 2 frac(partial^2 g_(k - 1) \( x_k \, t \), partial t partial x_k) dot(x)_k + frac(partial^2 g_(k - 1) \( x_k \, t \), partial t^2)\
 & = frac(partial^2 g_(k - 1) \( x_k \, t \), partial x_k^2) \( dot(x)_k \)^2 + frac(partial g_(k - 1) \( x_k \, t \), partial x_k) f_k \( x_(1 tilde.op k)^(\( 0 tilde.op 1 \)) \, zeta \, t \)\
 & #h(0em) #h(0em) #h(0em) #h(0em) + frac(partial g_(k - 1) \( x_k \, t \), partial x_k) hat(x)_(k + 1) + frac(partial^2 g_(k - 1) \( x_k \, t \), partial t^2) + 2 frac(partial^2 g_(k - 1) \( x_k \, t \), partial t partial x_k) dot(x)_k\
 & =^Delta h_k \( hat(x)_(1 tilde.op k)^(\( 0 tilde.op 1 \)) \, zeta \, t \) + l_k \( hat(x)_k \, t \) hat(x)_(k + 1) \, #h(0em) k = 2 \, 3 \, dots.h \, n \, $)

其中 $hat(x)_(n + 1)$ 表示 $hat(u)$，并且对于 $h_k \( hat(x)_(1 tilde.op k)^(\( 0 tilde.op 1 \)) \, zeta \, t \)$，向量函数 $l_k \( hat(x)_k \, t \)$ 和 $k = 2 \, 3 \, dots.h \, n$ 为

#eqn("8.58", $ h_k \( hat(x)_(1 tilde.op k)^(\( 0 tilde.op 1 \)) \, zeta \, t \) & = frac(partial^2 g_(k - 1) \( x_k \), partial x_k^2) \( dot(x)_k \)^2 + frac(partial g_(k - 1) \( x_k \), partial x_k) f_k \( x_(1 tilde.op k)^(\( 0 tilde.op 1 \)) \, zeta \, t \)\
 & #h(0em) #h(0em) #h(0em) #h(0em) + frac(partial^2 g_(k - 1) \( x_k \, t \), partial t^2) + 2 frac(partial^2 g_(k - 1) \( x_k \, t \), partial t partial x_k) dot(x)_k \,\
l_k \( hat(x)_k \, t \) & = frac(partial g_(k - 1) \( x_k \, t \), partial x_k) . #h(0em) $)

令 $h_1 \( hat(x)_1^(\( 0 tilde.op 1 \)) \, zeta \, t \) = f_1 \( x_1^(\( 0 tilde.op 1 \)) \, zeta \, t \)$。那么，在变换 (8.57) 下，系统 (8.49) 可以立即转换为以下 SFS：

#eqn("8.59", $ cases(dot.double(hat(x))_1 = h_1 \( hat(x)_1^(\( 0 tilde.op 1 \)) \, zeta \, t \) + hat(x)_2, dot.double(hat(x))_2 = h_2 \( hat(x)_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \, zeta \, t \) + l_2 \( hat(x)_2 \, t \) hat(x)_3, dot.double(hat(x))_3 = h_3 \( hat(x)_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \, zeta \, t \) + l_3 \( hat(x)_3 \, t \) hat(x)_4, quad #h(0em) quad #h(0em) quad #h(0em) dots.v, dot.double(hat(x))_(n - 1) = h_(n - 1) \( hat(x)_(1 tilde.op n - 1)^(\( 0 tilde.op 1 \)) \, zeta \, t \) + l ""_(n - 1) \( hat(x)_(n - 1) \, t \) hat(x)_n, dot.double(hat(x))_n = h_n \( hat(x)_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \, zeta \, t \) + l ""_n \( hat(x)_n \, t \) hat(u)) $)

这已在 Duan (2021b) 中处理过。

==== 情形 $f_i \( x_(1 tilde.op i)^(\( 0 tilde.op 1 \)) \, zeta \, t \) = 0 \, #h(0em) i = 1 \, 2 \, dots.h \, n$

在这种情况下，SFS (8.29) 变为以下非仿射 SFS：

#eqn("8.60", $ cases(dot.double(x)_1 = g ""_1 \( x_1^(\( 0 tilde.op 1 \)) \, x_2 \, zeta \, t \), dot.double(x)_2 = g ""_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \, x_3 \, zeta \, t \), quad #h(0em) #h(0em) #h(0em) #h(0em) #h(0em) dots.v, dot.double(x)_(n - 1) = g ""_(n - 1) \( x_(1 tilde.op n - 1)^(\( 0 tilde.op 1 \)) \, x_n \, zeta \, t \), dot.double(x)_n = g ""_n \( x_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \, u \, zeta \, t \) .) $)

上述系统在文献中也称为二阶伪 SFS (Zhang et al., 2025a)。

令

#eq0($ f_i \( x_(1 tilde.op i)^(\( 0 tilde.op 1 \)) \, zeta \, t \) = 0 \, #h(0em) i = 1 \, 2 \, dots.h \, n \, $)

在定理 8.2 中，得到以下推论。

*推论 8.4* 设假设 8.4 和条件 $f_i \( x_(1 tilde.op i)^(\( 0 tilde.op 1 \)) \, zeta \, t \) = 0 \, #h(0em) i = 1 \, 2 \, dots.h \, n$，满足，则在以下变换下：

#eqn("8.61", $ cases(x_1 = z, x_2 = g_1^(- 1) (y_1 \, t) \, #h(0em) y_1 = dot.double(z), x_(k + 1) = l_k^(- 1) (z^(\( 0 tilde.op 2 k - 1 \)) \, y_k \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t) \, #h(0em) y_k = z^(\( 2 k \)) - h_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta^(\( 0 tilde.op 2 k - 2 \)) \, t \), quad quad quad quad quad quad quad quad k = 2 \, 3 \, dots.h \, n - 1) $)

并且

#eqn("8.62", $ cases(dot(x)_1 = dot(z), dot(x)_2 = frac(upright(d) g_1^(- 1) \( y_1 \, t \), upright(d) t), dot(x)_(k + 1) = frac(upright(d) l_k^(- 1) \( z^(\( 0 tilde.op 2 k - 1 \)) \, y_k \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \), upright(d) t) \, k = 2 \, 3 \, dots.h \, n - 1) $)

广义严格反馈非线性系统 (8.29) 可以等价转化为以下全驱系统模型：

#eqn("8.63", $ z^(\( 2 n \)) = h_n \( z^(\( 0 tilde.op 2 n - 1 \)) \, zeta^(0 tilde.op 2 n - 2) \, t \) + l ""_n \( med z^(\( 0 tilde.op 2 n - 1 \)) \, u \, zeta^(\( 0 tilde.op 2 n - 4 \)) \, t \) \, $)

其中向量函数 $h_n \( z^(\( 0 tilde.op 2 n - 1 \)) \, zeta^(\( 0 tilde.op 2 n - 2 \)) \, t \)$ 和 $l_n \( z^(\( 0 tilde.op 2 n - 1 \)) \, u \, zeta^(\( 0 tilde.op 2 n - 4 \)) \, t \)$ 由下式递归给出：

#eqn("8.64", $ & h_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta^(\( 0 tilde.op 2 k - 2 \)) \, t \)\
 & = dot(tilde(f))_(k - 1) \( z^(\( 0 tilde.op 2 k - 2 \)) \, zeta^(\( 0 tilde.op 2 k - 3 \)) \, t \)\
 & quad + dot(tilde(g))_(k - 1) \( z^(\( 0 tilde.op 2 k - 2 \)) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \) dot(x)_k\
 & quad + tilde(g) ""_(k - 1) \( z^(\( 0 tilde.op 2 k - 2 \)) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \) f_k \( x_(1 tilde.op k)^(\( 0 tilde.op 1 \)) \, zeta \, t \) \,\
 & l ""_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, x_(k + 1) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \)\
 & = tilde(g)_(k - 1) \( z^(\( 0 tilde.op 2 k - 2 \)) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \) g ""_k \( x_(1 tilde.op k)^(\( 0 tilde.op 1 \)) \, x_(k + 1) \, zeta \, t \) \, $)

#eqn("8.65", $ & h_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, zeta^(\( 0 tilde.op 2 k - 2 \)) \, t \)\
 & = dot(tilde(f))_(k - 1) \( z^(\( 0 tilde.op 2 k - 2 \)) \, zeta^(\( 0 tilde.op 2 k - 3 \)) \, t \)\
 & quad + dot(tilde(g))_(k - 1) \( z^(\( 0 tilde.op 2 k - 2 \)) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \) dot(x)_k\
 & quad + tilde(g) ""_(k - 1) \( z^(\( 0 tilde.op 2 k - 2 \)) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \) f_k \( x_(1 tilde.op k)^(\( 0 tilde.op 1 \)) \, zeta \, t \) \,\
 & l ""_k \( z^(\( 0 tilde.op 2 k - 1 \)) \, x_(k + 1) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \)\
 & = tilde(g)_(k - 1) \( z^(\( 0 tilde.op 2 k - 2 \)) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \) g ""_k \( x_(1 tilde.op k)^(\( 0 tilde.op 1 \)) \, x_(k + 1) \, zeta \, t \) \, $)

对于 $k = 2 \, 3 \, dots.h \, n$，且 $x_(n + 1) = u$，以及

#eqn("8.66", $ tilde(f)_1 \( z^(\( 0 tilde.op 2 \)) \, zeta^(\( 0 tilde.op 1 \)) \, t \) & = frac(partial l_1 \( med z^(\( 0 tilde.op 1 \)) \, x_2 \, zeta \, t \), partial t)\
 &  & + frac(partial l_1 \( med z^(\( 0 tilde.op 1 \)) \, x_2 \, zeta \, t \), partial z^(\( 0 tilde.op 1 \))) dot(z)^(\( 0 tilde.op 1 \))\
 &  & + frac(partial l_1 \( med z^(\( 0 tilde.op 1 \)) \, x_2 \, zeta \, t \), partial zeta) dot(zeta) \,\
tilde(g)_1 \( z^(\( 0 tilde.op 2 \)) \, zeta \, t \) & = frac(partial l_1 \( med z^(\( 0 tilde.op 1 \)) \, x_2 \, zeta \, t \), partial x_2) \, #h(0em) $)

#eqn("8.67", $ tilde(f)_1 \( z^(\( 0 tilde.op 2 \)) \, zeta^(\( 0 tilde.op 1 \)) \, t \) & = frac(partial l_1 \( med z^(\( 0 tilde.op 1 \)) \, x_2 \, zeta \, t \), partial t)\
 &  & + frac(partial l_1 \( med z^(\( 0 tilde.op 1 \)) \, x_2 \, zeta \, t \), partial z^(\( 0 tilde.op 1 \))) dot(z)^(\( 0 tilde.op 1 \))\
 &  & + frac(partial l_1 \( med z^(\( 0 tilde.op 1 \)) \, x_2 \, zeta \, t \), partial zeta) dot(zeta) \,\
tilde(g)_1 \( z^(\( 0 tilde.op 2 \)) \, zeta \, t \) & = frac(partial l_1 \( med z^(\( 0 tilde.op 1 \)) \, x_2 \, zeta \, t \), partial x_2) \, #h(0em) $)

并且对于 $k = 3 \, 4 \, dots.h \, n$，

#eq0($ tilde(f)_(k - 1) \( z^(\( 0 tilde.op 2 k - 2 \)) \, zeta^(\( 0 tilde.op 2 k - 3 \)) \, t \) & = dot(h)_(k - 1) \( z^(\( 0 tilde.op 2 k - 3 \)) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \)\
 &  & + frac(partial l_(k - 1) \( med z^(\( 0 tilde.op 2 k - 3 \)) \, x_k \, zeta^(\( 0 tilde.op 2 k - 6 \)) \, t \), partial t)\
 &  & + frac(partial l_(k - 1) \( med z^(\( 0 tilde.op 2 k - 3 \)) \, x_k \, zeta^(\( 0 tilde.op 2 k - 6 \)) \, t \), partial z^(\( 0 tilde.op 2 k - 3 \))) dot(z)^(\( 0 tilde.op 2 k - 3 \))\
 &  & + frac(partial l_(k - 1) \( med z^(\( 0 tilde.op 2 k - 3 \)) \, x_k \, zeta^(\( 0 tilde.op 2 k - 6 \)) \, t \), partial zeta^(\( 0 tilde.op 2 k - 6 \))) dot(zeta)^(\( 0 tilde.op 2 k - 6 \)) \,\
tilde(g)_(k - 1) \( z^(\( 0 tilde.op 2 k - 2 \)) \, zeta^(\( 0 tilde.op 2 k - 4 \)) \, t \) & = frac(partial l_(k - 1) \( med z^(\( 0 tilde.op 2 k - 3 \)) \, x_k \, zeta^(\( 0 tilde.op 2 k - 6 \)) \, t \), partial x_k) \, #h(0em) $)

且初始值为

#eqn("8.68", $ h_1 \( z^(\( 0 tilde.op 1 \)) \, zeta \, t \) = 0 \, quad \
 l ""_1 \( z^(\( 0 tilde.op 1 \)) \, x_2 \, zeta \, t \) = g ""_1 \( x_1^(\( 0 tilde.op 1 \)) \, x_2 \, zeta \, t \) . $)

显然，这是 Zhang et al. (2025a) 中结果的略微推广。

== 8.3 混合阶非仿射严格反馈系统

在真实物理世界中，大多数实际系统本质上是非线性和复杂的。当对复杂物理系统建模时，有受牛顿定律、拉格朗日方程、动量定理等支配的系统，同时也可能有受其他物理或化学规律支配并产生一阶或高阶微分方程的子系统 (Duan, 2024e)。因此，可能存在一阶、二阶和高阶子系统。这些混合阶系统的控制非常困难且具有挑战性。

众所周知，严格反馈系统在非线性系统控制理论中起着至关重要的作用。在控制界，许多学者提出了大量处理严格反馈系统综合问题的解决方案，其中这些二阶或高阶严格反馈系统几乎总是被转化为一阶系统，并在一阶系统框架下进行控制系统分析与设计。这通常被称为一阶状态空间方法 (Zhang et al., 2025a)。然而，这些方法受到依赖状态空间模型的一阶状态空间方法的局限。虽然状态空间模型强调状态向量，可能是求解状态响应的最佳选择，但不是控制设计的最佳选择 (Duan, 2021a)。将二阶或高阶严格反馈系统转化为状态空间模型无疑使控制系统设计复杂得多，因为推导混合阶严格反馈系统的状态空间描述需要复杂的状态变换。此外，非线性

严格反馈系统在状态空间框架下的控制设计通常需要寻找合适的李雅普诺夫函数，而这往往可能很困难。

为克服一阶系统方法的困境，Duan 原创性地提出了一种新颖的全驱系统方法，作为动力系统的一般控制框架（Duan, 2021a, 2021b, 2021c, 2021d, 2021e, 2021f, 2021g, 2022e, 2022d）。它代表了控制系统理论中的一个精细前沿，将复杂动态与强大的控制能力连接起来。其核心思想是选择适当的状态变换，将原系统转化为全驱系统模型，从而能够建立控制输入与自由度之间的平衡比例，并确保针对期望系统响应采取更直接、更有效的控制策略。由于其在处理复杂非线性系统方面的巨大优势和能力，全驱系统方法自诞生起便立即在控制理论与应用领域引起了越来越多的关注。其有效性已通过航天器、四旋翼和机器人等诸多实际应用得到说明。

基于新颖的全驱系统方法框架，Duan (2021b) 首先提出了传统严格反馈系统的一种广义形式，并提出了一种递推解法，将广义严格反馈系统等价地转化为高阶全驱系统模型。继这项开创性工作之后，Liu et al. (2023d) 针对高阶严格反馈系统提出了基于全驱系统的自适应指令滤波反步法，该方法直接利用全驱特性设计控制器，而无需将原始的二阶和高阶严格反馈系统转化为一阶状态空间模型。这不仅减少了反步步骤，而且规避了因反复微分虚拟控制而产生的复杂性。此外，Xu and Duan (2024) 通过高阶全驱系统方法解决了维数递增的严格反馈系统的控制问题，其中所考虑严格反馈系统中的子系统被假设为具有递增的维数，并且已直接给出了指数镇定控制器。特别地，Zhang et al. (2025a) 利用高阶全驱系统方法解决了一类广义一阶、二阶和混合阶伪纯反馈非线性控制系统的综合问题，克服了传统反步设计方法在没有任何限制的情况下不适用于此类系统的问题。

本节通过高阶全驱系统方法研究一种更一般形式的混合阶非仿射严格反馈系统。与广义一阶和二阶情形类似，首先提出一种递推求解方法，在一定共同假设下将广义混合阶非仿射严格反馈系统等价转换为高阶全驱系统模型。利用全驱系统模型的特点，随后可以容易地实现对该系统的控制，并更好地求解以得到具有期望特征结构的常系数线性闭环系统。此外，研究两种特殊情形，并基于广义结果直接获得其递推结果。最后，采用一个三维混合阶非仿射严格反馈系统的例子来证明所提方法的有效性。

=== 8.3.1 问题描述

本节考虑如下高阶（混合阶）严格反馈系统：

#eqn("8.69", $ cases(x_1^(\( m_1 \)) = f_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) + g ""_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, x_2 \, zeta \, t \), x_2^(\( m_2 \)) = f_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 2) \, zeta \, t \) + g ""_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 2) \, x_3 \, zeta \, t \), quad #h(0em) quad #h(0em) dots.v, x_(n - 1)^(\( m_(n - 1) \)) = f_(n - 1) \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op n - 1) \, zeta \, t \) + g ""_(n - 1) \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op n - 1) \, x_n \, zeta \, t \), x_n^(\( m_n \)) = f_n \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op n) \, zeta \, t \) + g ""_n \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op n) \, u \, zeta \, t \)) $)

其中 $x_i in bb(R)^r \,$$i = 1 \, 2 \, dots.h \, n $ 是状态向量，$u in bb(R)^r$ 是控制输入向量，$zeta in bb(R)^m$ 是参数向量，$m_k \, k = 1 \, 2 \, dots.h \, n $ 是一组正整数，在实际应用中通常取值 1 和 2，$f_k \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op k) \, zeta \, t \) \,$$k = 1 \, 2 \, dots.h \, n$，$g ""_k \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op k) \, x_(k + 1) \, zeta \, t \) \,$$k = 1 \, 2 \, dots.h \, n - 1 $ 以及 $g ""_n \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op n) \, u \, zeta \, t \)$ 是一组充分光滑的 $r$ 维向量函数。为方便起见，我们将 $zeta$ 设为常参数向量，并进一步引入以下记号：

#eqn("8.70", $ cases(p_k = m_1 + m_2 + dots.h.c + m_k \, #h(0em) k = 1 \, 2 \, dots.h \, n, p = p_n .) $)

如果满足以下假设，则上述系统 (8.69) 称为混合阶非仿射严格反馈系统：

*假设 8.5* 对任意 $x_k in bb(R)^r \, #h(0em) k = 1 \, 2 \, dots.h \, n - 1$、$zeta in bb(R)^m$ 以及 $forall t gt.eq 0$，有

#eqn("8.71", $ cases(det frac(partial, partial x_(k + 1)) g_k \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op k) \, x_(k + 1) \, zeta \, t \) eq.not 0 \, quad k = 1 \, 2 \, dots.h \, n - 1, det frac(partial, partial u) g_n \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op n) \, u \, zeta \, t \) eq.not 0 .) $)

并且 $g ""_k \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op k) \, x_(k + 1) \, zeta \, t \)$ 关于 $x_(k + 1)$ 的反函数以及 $g ""_n \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op n) \, u \, zeta \, t \)$ 关于 $u$ 的反函数可以显式求解。

上述假设的意义在于以下事实：

#li([•], [#set par(first-line-indent: 0pt); 对每个 $k = 1 \, 2 \, dots.h \, n - 1$，$g ""_k \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op k) \, x_(k + 1) \, zeta \, t \)$ 关于 $x_(k + 1)$ 的反函数对所有 $x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op k) in bb(R)^(r p_k) \,$$zeta in bb(R)^m$ 以及 $t gt.eq 0$ 存在；])
#v(0.2em)
#li([•], [#set par(first-line-indent: 0pt); $g ""_n \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op n) \, u \, zeta \, t \)$ 关于 $u$ 的反函数对所有 $x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op n) in bb(R)^(r p) \,$$zeta in bb(R)^m$ 以及 $t gt.eq 0$ 存在；])
#v(0.2em)
#li([•], [#set par(first-line-indent: 0pt); 对任意 $y_k in bb(R)^r \,$$k = 1 \, 2 \, dots.h \, n - 1 $，下列方程 #parbreak #eqn("8.72", $ g ""_k \( x_i^(\( 0 tilde.op m_k - 1 \)) upright(|)_(i = 1 tilde.op k) \, x_(k + 1) \, zeta \, t \) = y_k \, upright(" ") k = 1 \, 2 \, dots.h \, n - 1 \, upright("  ") forall t gt.eq 0 \, $) #parbreak 关于 $x_(k + 1) in bb(R)^r \, #h(0em) k = 1 \, 2 \, dots.h \, n - 1 $ 有解，且该解也可表示为 #parbreak #eqn("8.73", $ x_(k + 1) = g_k^(- 1) \( x_i^(\( 0 tilde.op m_k - 1 \)) upright(|)_(i = 1 tilde.op k) \, y_k \, zeta \, t \) \, upright(" ") k = 1 \, 2 \, dots.h \, n - 1 \; $)])
#v(0.2em)
#li([•], [#set par(first-line-indent: 0pt); 对任意 $y_n in bb(R)^r $，下列方程 #parbreak #eqn("8.74", $ g ""_n \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op n) \, u \, zeta \, t \) = y_n \, upright("  ") forall t gt.eq 0 \, $) #parbreak 关于 $u in bb(R)^r $ 有解，且该解也可表示为 #parbreak #eqn("8.75", $ u = g_n^(- 1) \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op n) \, y_n \, zeta \, t \) . $)])
#v(0.2em)

在某些高维情形下，上述假设 8.5 可能难以验证。建议在此类情形下考虑采用符号计算技术予以辅助。

本节的目的是找到一个同胚，在此同胚下上述非仿射严格反馈系统 (8.69) 被等价地转换为一个非仿射全驱系统。此外，类似结果的离散时间版本可见于 Duan (2022f)，而将该结果推广到具有时变时滞的严格反馈系统的工作可见于 Duan (2023b, 2023c)。

=== 8.3.2 递推求解

与一阶和二阶情形类似，我们有如下结论。

*定理 8.3* 设假设 8.5 成立，则在变换

#eqn("8.76", $ cases(x_1 = z, x_2 = l_1^(- 1) \( z^(\( 0 tilde.op m_1 - 1 \)) \, y_1 \, zeta \, t \) \, y_1 = z^(\( m_1 \)) - h_1 \( z^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \), x_(k + 1) = l_k^(- 1) \( z^(\( 0 tilde.op p_k - 1 \)) \, y_k \, zeta \, t \) \, upright(" ") y_k = z^(\( p_k \)) - h_k \( z^(\( 0 tilde.op p_k - 1 \)) \, zeta \, t \), quad quad quad quad quad quad quad quad quad quad quad quad quad k = 2 \, 3 \, dots.h \, n - 1) $)

并且

#eqn("8.77", $ cases(x_1^(\( i \)) = z^(\( i \)) \, quad i = 1 \, 2 \, dots.h \, m_1 - 1, x_(k + 1)^(\( i \)) = frac(upright(d)^i, upright(d) t^i) l_k^(- 1) \( z^(\( 0 tilde.op p_k - 1 \)) \, y_k \, zeta \, t \) \, quad y_k = z^(\( p_k \)) - h_k \( z^(\( 0 tilde.op p_k - 1 \)) \, zeta \, t \), quad quad quad quad i = 1 \, 2 \, dots.h \, m_(k + 1) - 1 \, #h(0em) k = 1 \, 2 \, dots.h \, n - 1) $)

广义严格反馈系统 (8.69) 可以等价地转化为如下全驱系统：

#eqn("8.78", $ z^(\( p \)) = h_n \( z^(\( 0 tilde.op p - 1 \)) \, zeta \, t \) + l ""_n \( z^(\( 0 tilde.op p - 1 \)) \, u \, zeta \, t \) \, $)

其中向量函数 $h_n \( z^(\( 0 tilde.op p - 1 \)) \, zeta \, t \)$ 与 $l ""_n \( z^(\( 0 tilde.op p - 1 \)) \, u \, zeta \, t \)$ 由下式递推给出

#eqn("8.79", $ h_k \( z^(\( 0 tilde.op p_k - 1 \)) \, zeta \, t \) & = F_(k - 1)^((m_k - 1)) \( z^(\( 0 tilde.op p_(k - 1) \)) \, x_k \, zeta \, t \) + sum_(j = 0)^(m_k - 2) C \( j \, m_k - 1 \)\
 & quad times (frac(partial l ""_(k - 1) \( z^(\( 0 tilde.op p_(k - 1) - 1 \)) \, x_k \, zeta \, t \), partial x_k))^((m_k - 1 - j)) x_k^((j + 1))\
 & quad + frac(partial l ""_(k - 1) \( z^(\( 0 tilde.op p_(k - 1) - 1 \)) \, x_k \, zeta \, t \), partial x_k)\
 & quad times f_k \( x_i^(\( 0 tilde.op m_i \)) upright(|)_(i = 1 tilde.op k) \, zeta \, t \) \, quad k = 2 \, 3 \, dots.h \, n \, $)

并且

#eqn("8.80", $ cases(l ""_k \( z^(\( 0 tilde.op p_k - 1 \)) \, x_(k + 1) \, zeta \, t \) = frac(partial l ""_(k - 1) \( z^(\( 0 tilde.op p_(k - 1) - 1 \)) \, x_k \, zeta \, t \), partial x_k) g ""_k \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op k) \, x_(k + 1) \, zeta \, t \), quad quad quad quad quad quad quad quad quad med quad med med med med med med med med med med med med med med med med med med med med upright("  ") k = 2 \, 3 \, dots.h \, n - 1, l ""_n \( z^(\( 0 tilde.op p - 1 \)) \, u \, zeta \, t \) = frac(partial l ""_(n - 1) \( z^(\( 0 tilde.op p_(k - 1) - 1 \)) \, x_n \, zeta \, t \), partial x_n) g ""_n \( u \, zeta \, t \)) $)

其中

#eqn("8.81", $ F_(k - 1) \( z^(\( 0 tilde.op p_(k - 1) \)) \, zeta \, t \) = & #h(0em) dot(h)_(k - 1) \( z^(\( 0 tilde.op p_(k - 1) - 1 \)) \, zeta \, t \)\
 & + frac(partial l ""_(k - 1) \( z^(\( 0 tilde.op p_(k - 1) - 1 \)) \, x_k \, zeta \, t \), partial t)\
 & + frac(partial l ""_(k - 1) \( z^(\( 0 tilde.op p_(k - 1) - 1 \)) \, x_k \, zeta \, t \), partial z^(\( 0 tilde.op p_(k - 1) - 1 \))) z^(\( 1 tilde.op p_(k - 1) \)) \, quad\
k & = 2 \, 3 \, dots.h \, n \, $)

以及初始值

#eqn("8.82", $ cases(h_1 \( z^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) = f_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \), l ""_1 \( z^(\( 0 tilde.op m_1 - 1 \)) \, x_2 \, zeta \, t \) = g ""_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, x_2 \, zeta \, t \) \, thin) $)

并且在 (8.79)–(8.82) 中，状态 $x_k^((0 tilde.op m_k - 1)) \, #h(0em) k = 1 \, 2 \, dots.h \, n $ 由变换 (8.76) 和 (8.77) 给出。

上述结果的证明可在附录 B 中找到。

与二阶严格反馈系统类似，混合阶严格反馈系统 (8.69) 也具有如下广义形式：

#eqn("8.83", $ cases(x_1^(\( m_1 \)) = f_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) + g ""_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, x_2^(\( m_1^compose \)) \, zeta \, t \), x_2^(\( m_2 \)) = f_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 2) \, zeta \, t \) + g ""_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 2) \, x_3^(\( m_2^compose \)) \, zeta \, t \), #h(0em) quad #h(0em) quad #h(0em) dots.v, x_(n - 1)^(\( m_(n - 1) \)) = f_(n - 1) \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op n - 1) \, zeta \, t \), quad quad quad quad + g ""_(n - 1) \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op n - 1) \, x_n^(\( m_(n - 1)^compose \)) \, zeta \, t \), x_n^(\( m_n \)) = f_n \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op n) \, zeta \, t \) + g ""_n \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op n) \, u \, zeta \, t \)) $)

其中 $m_i^compose < m_i \,$$i = 1 \, 2$$\, dots.h \,$$n - 1 $ 是另一组整数。按照定理 8.3 的证明中所示的相同步骤，上述混合阶严格反馈系统也可以转化为全驱系统模型。

*注 8.6* 所提出的全驱系统方法通常比反步法更有效，原因有以下两点：

#li([•], [#set par(first-line-indent: 0pt); 全驱系统方法总能产生线性时不变闭环系统，而反步法则不能。])
#v(0.2em)
#li([•], [#set par(first-line-indent: 0pt); 由于“微分爆炸”问题，反步法通常不适用于具有超过 3 个或 4 个子系统的严格反馈系统，而全驱系统方法则适用，注意到所提出的递推解易于实现。])
#v(0.2em)

*注 8.7* 尽管一阶和二阶严格反馈系统显然是高阶严格反馈系统 (8.69) 的特殊情形，但很难指出这些系统转化得到的高阶系统的结果之间存在类似关系。

*注 8.8* 一旦得到全驱系统模型 (8.78)，该系统的控制器便可简单地设计为

#eqn("8.84", $ cases(u = - l_n^(- 1) (z^(\( 0 tilde.op p - 1 \)) \, u^(*) \, zeta \, t), u^(*) = h_n \( z^(\( 0 tilde.op p - 1 \)) \, zeta \, t \) - v) $)

由此得到如下线性时不变闭环系统：

#eq0($ z^(\( p \)) + A_(0 tilde.op p - 1) z^(\( 0 tilde.op p - 1 \)) = v \, $)

其中 $v$ 是某个外部信号，而 $A_(0 tilde.op p - 1)$ 是使 $Phi \( A_(0 tilde.op p - 1) \)$ 稳定的任意矩阵。求解矩阵 $A_(0 tilde.op p - 1)$ 的完整参数化方法在 Duan (2020a) 中给出 [另见 Duan (2021a) 中的命题 2]。

*注 8.9* 通过上述定理的证明可以看出，事实上，两个变换 (8.76) 和 (8.77) 构成了 $x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op n)$ 与 $z^(\( 0 tilde.op p - 1 \))$ 之间的同胚，而其逆实际上如下：

#eqn("8.85", $ z^(\( 0 tilde.op p - 1 \)) = mat(delim: "[", x_1^((0 tilde.op m_1 - 1)); h_1^((0 tilde.op m_2 - 1)) \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) + l_1^((0 tilde.op m_2 - 1)) \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, x_2 \, zeta \, t \); h_2^((0 tilde.op m_3 - 1)) \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 2) \, zeta \, t \) + l_2^((0 tilde.op m_3 - 1)) \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 2) \, x_3 \, zeta \, t \); dots.v; h_(n - 1)^((0 tilde.op m_n - 1)) \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op n - 1) \, zeta \, t \) + l_(n - 1)^((0 tilde.op m_n - 1)) \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op n - 1) \, x_n \, zeta \, t \)) . $)

此外，从 (8.85) 可以清楚地看出，$x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op n) = 0$ 蕴含 $z^(\( 0 tilde.op p - 1 \)) = 0$。因此，变换 (8.76)–(8.77)，或 (8.85)，也保持原点不变。

=== 8.3.3 特殊情形

==== $g_k (dot.op)$ 与 $x_(1 tilde.op k) $ 无关的情形，$k = 1 \, 2 \, dots.h \, n$

在本小节中，我们考虑如下特殊情形：

#eqn("8.86", $ cases(g ""_k \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op k) \, x_(k + 1) \, zeta \, t \) = g ""_k \( x_(k + 1) \, zeta \, t \) in bb(R)^r \, quad k = 1 \, 2 \, dots.h \, n - 1, g ""_n \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op n) \, u \, zeta \, t \) = g ""_n \( u \, zeta \, t \) in bb(R)^r .) $)

在这种情况下，非仿射 SFS (8.69) 变为

#eqn("8.87", $ cases(x_1^(\( m_1 \)) = f_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) + g ""_1 \( x_2 \, zeta \, t \), x_2^(\( m_2 \)) = f_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 2) \, zeta \, t \) + g ""_2 \( x_3 \, zeta \, t \), #h(0em) quad #h(0em) quad #h(0em) dots.v, x_(n - 1)^(\( m_(n - 1) \)) = f_(n - 1) \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op n - 1) \, zeta \, t \) + g ""_(n - 1) \( x_n \, zeta \, t \), x_n^(\( m_n \)) = f_n \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op n) \, zeta \, t \) + g ""_n \( u \, zeta \, t \) .) $)

*假设 8.5* 变为

*假设 8.6* 对于任意 $x_k in bb(R)^r \, #h(0em) k = 1 \, 2 \, dots.h \, n$，$zeta in bb(R)^m $ 和 $t gt.eq 0$，有

#eqn("8.88", $ cases(det frac(partial, partial x_(k + 1)) g_k \( x_(k + 1) \, zeta \, t \) eq.not 0 \, quad k = 1 \, 2 \, dots.h \, n - 1, det frac(partial, partial u) g_n \( u \, zeta \, t \) eq.not 0 .) $)

由 (8.86)，我们有

#eq0($ dot(g) ""_k \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op k) \, x_(k + 1) \, zeta \, t \) & = dot(g) ""_k \( x_(k + 1) \, zeta \, t \)\
 & = frac(partial g_k (x_(k + 1) \, zeta \, t) dot(x)_(k + 1), partial x_(k + 1)) + frac(partial g_k (x_(k + 1) \, zeta \, t), partial t) \,\
k & = 1 \, 2 \, dots.h \, n - 1 . $)

因此，对于 $k = 1 \, 2 \, dots.h \, n - 1$，令

#eq0($ frac(partial g ""_k \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op k) \, x_(k + 1) \, zeta \, t \), partial x_(1 tilde.op k)) = 0 \, $)

以及

#eq0( $ cases(frac(partial g ""_k \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op k) \, x_(k + 1) \, zeta \, t \), partial x_(k + 1)) = frac(partial g_k \( x_(k + 1) \, zeta \, t \), partial x_(k + 1)), frac(partial g ""_k \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op k) \, x_(k + 1) \, zeta \, t \), partial t) = frac(partial g_k \( x_(k + 1) \, zeta \, t \), partial t)) $)

在定理 8.3 中立即给出以下推论。

*推论 8.5* 假设 8.6 满足，则在以下变换下

#eqn("8.89", $ cases(x_1 = z, x_2 = l_1^(- 1) \( z^(\( 0 tilde.op m_1 - 1 \)) \, y_1 \, zeta \, t \) \, upright(" ") y_1 = z^(\( m_1 \)) - h_1 \( z^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \), x_(k + 1) = l_k^(- 1) \( z^(\( 0 tilde.op p_k - 1 \)) \, y_k \, zeta \, t \) \, upright(" ") y_k = z^(\( p_k \)) - h_k \( z^(\( 0 tilde.op p_k - 1 \)) \, zeta \, t \), quad quad quad k = 2 \, 3 \, dots.h \, n - 1) $)

以及

#eqn("8.90", $ cases(x_1^(\( i \)) = z^(\( i \)) \, quad i = 1 \, 2 \, dots.h \, m_1 - 1, x_(k + 1)^(\( i \)) = frac(upright(d)^i, upright(d) t^i) l_k^(- 1) \( z^(\( 0 tilde.op p_k - 1 \)) \, y_k \, zeta \, t \) \, quad y_k = z^(\( p_k \)) - h_k \( z^(\( 0 tilde.op p_k - 1 \)) \, zeta \, t \), quad quad quad quad quad quad i = 1 \, 2 \, dots.h \, m_(k + 1) - 1 \, #h(0em) k = 1 \, 2 \, dots.h \, n - 1) $)

广义非线性 SFS (8.87) 可等价变换为以下 FAS 模型：

#eqn("8.91", $ z^(\( p \)) = h_n \( z^(\( 0 tilde.op p - 1 \)) \, zeta \, t \) + l ""_n \( z^(\( 0 tilde.op p - 1 \)) \, u \, zeta \, t \) \, $)

其中向量函数 $h_n \( z^(\( 0 tilde.op p - 1 \)) \, zeta \, t \)$ 和 $l ""_n \( z^(\( 0 tilde.op p - 1 \)) \, u \, zeta \, t \)$ 由下式递推给出

#eqn("8.92", $ &  & h_k \( z^(\( 0 tilde.op p_k - 1 \)) \, zeta \, t \)\
 & = F_(k - 1)^((m_k - 1)) \( z^(\( 0 tilde.op p_(k - 1) \)) \, x_k \, zeta \, t \)\
 &  & + sum_(j = 0)^(m_k - 2) C \( j \, m_k - 1 \) (frac(partial, partial x_k) l ""_(k - 1) \( z^(\( 0 tilde.op p_(k - 1) - 1 \)) \, x_k \, zeta \, t \))^((m_k - 1 - j)) x_k^((j + 1))\
 &  & + frac(partial l ""_(k - 1) \( z^(\( 0 tilde.op p_(k - 1) - 1 \)) \, x_k \, zeta \, t \), partial x_k) f_k \( x_i^(\( 0 tilde.op m_i \)) upright(|)_(i = 1 tilde.op k) \, zeta \, t \) \,\
 &  & upright("                            ") k = 2 \, 3 \, dots.h \, n \, $)

以及

#eqn("8.93", $ cases(l ""_k (z^(\( 0 tilde.op p_k - 1 \)) \, x_k \, zeta \, t) = frac(partial g ""_1 \( x_2 \, zeta \, t \), partial x_2) frac(partial g ""_2 \( x_3 \, zeta \, t \), partial x_3) dots.h.c frac(partial g ""_(k - 1) \( x_k \, zeta \, t \), partial x_k), quad quad quad quad quad med med med med med med med med quad quad quad times g_k (x_(k + 1) \, zeta \, t) \, quad k = 2 \, dots.h \, n - 1, l ""_n \( z^(\( 0 tilde.op p_n - 1 \)) \, u \, zeta \, t \) = frac(partial l ""_(n - 1) \( z^(\( 0 tilde.op p_n - 1 \)) \, x_n \, zeta \, t \), partial x_n) g ""_n \( u \, zeta \, t \)) $)

其中

#eqn("8.94", $ F_(k - 1) \( z^(\( 0 tilde.op p_(k - 1) \)) \, zeta \, t \) = thin & dot(h)_(k - 1) \( z^(\( 0 tilde.op p_(k - 1) - 1 \)) \, zeta \, t \) + frac(partial l ""_(k - 1) \( z^(\( 0 tilde.op p_(k - 1) - 1 \)) \, x_k \, zeta \, t \), partial t)\
 & + frac(partial l ""_(k - 1) \( z^(\( 0 tilde.op p_(k - 1) - 1 \)) \, x_k \, u \, zeta \, t \), partial z^(\( 0 tilde.op p_(k - 1) - 1 \))) z^(\( 1 tilde.op p_(k - 1) \)) \, quad\
 & upright("          ") k = 2 \, 3 \, dots.h \, n \, $)

以及初始值

#eq0($ h_1 \( z^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) & = f_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) \,\
l_1 \( z^(\( 0 tilde.op m_1 - 1 \)) \, x_2 \, zeta \, t \) & = g ""_1 \( x_2 \, zeta \, t \) \, $)

并且在(8.92)–(8.94)中，状态 $x_k^((0 tilde.op m_k - 1)) \, #h(0em) k = 1 \, 2 \, dots.h \, n $ 均由变换(8.89)–(8.90)给出。

*注 8.10* 处理特殊SFS (8.87)的另一种方法是将其转换为仿射SFS。事实上，应用变换

#eqn("8.95", $ cases(hat(x)_1 = x_1, hat(x)_(k + 1) = g ""_k \( x_(k + 1) \, zeta \, t \) \, med med k = 1 \, 2 \, dots.h \, n - 1, hat(u) = g ""_n \( u \, zeta \, t \)) $)

到SFS (8.87)立即将其转换为以下SFS：

#eqn("8.96", $ cases(hat(x)_1^(\( m_1 \)) = hat(f)_1 \( hat(x)_1^(\( 0 tilde.op p_1 - 1 \)) \, zeta \, t \) + hat(x)_2, hat(x)_2^(\( m_2 \)) = hat(f)_2 \( hat(x)_1^(\( 0 tilde.op p_2 - 1 \)) \, zeta \, t \) + G_2 \( hat(x)_2 \, zeta \, t \) hat(x)_3, #h(0em) quad #h(0em) quad #h(0em) dots.v, hat(x)_(n - 1)^(\( m_(n - 1) \)) = hat(f)_(n - 1) \( hat(x)_1^(\( 0 tilde.op p_(k - 1) - 1 \)) \, zeta \, t \) + G_(n - 1) \( hat(x)_(n - 1) \, zeta \, t \) hat(x)_n, hat(x)_n^(\( m_n \)) = hat(f)_n \( hat(x)_1^(\( 0 tilde.op p - 1 \)) \, zeta \, t \) + G_n \( hat(x)_n \, zeta \, t \) hat(u)) $)

其中

#eq0($ hat(f)_1 \( hat(x)_1^(\( 0 tilde.op p_1 - 1 \)) \, zeta \, t \) & = f_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) \,\
hat(f)_k \( hat(x)_1^(\( 0 tilde.op p_k - 1 \)) \, zeta \, t \) & = frac(partial g ""_(k - 1) \( x_k \), partial x_k) f_k \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op k) \, zeta \, t \)\
 &  & + (frac(partial g ""_(k - 1) \( x_k \, zeta \, t \), partial t))^((m_k - 1))\
 &  & + sum_(j = 0)^(m_k - 2) C \( j \, m_k - 1 \)\
 &  & times (frac(partial g ""_(k - 1) \( x_k \, zeta \, t \), partial x_k))^((m_k - 1 - j)) x_k^((j + 1)) \,\
 &  & upright("       ") k = 2 \, 3 \, dots.h \, n \, $)

以及

#eq0($ G_k \( hat(x)_k \, zeta \, t \) = frac(partial g ""_(k - 1) \( x_k \, zeta \, t \), partial x_k) \, k = 2 \, 3 \, dots.h \, n \, $)

其已在 Duan (2021b) 中处理。

$f_k \( dot.op \) = 0 \,$$k = 1 \, 2 \, dots.h \, n$ 的情形

在本小节中，让我们考虑如下特殊情形：

#eqn("8.97", $ cases(x_1^(\( m_1 \)) = g ""_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, x_2 \, zeta \, t \), x_2^(\( m_2 \)) = g ""_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op 2) \, x_3 \, zeta \, t \), #h(0em) quad #h(0em) quad #h(0em) dots.v, x_(n - 1)^(\( m_(n - 1) \)) = g ""_(n - 1) \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op n - 1) \, x_n \, zeta \, t \), x_n^(\( m_n \)) = g ""_n \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op n) \, u \, zeta \, t \) .) $)

#eq0($ f_k \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op k) \, zeta \, t \) = 0 \, med k = 1 \, 2 \, dots.h \, n \, $)

在定理 8.3 中立即给出以下推论。

*推论 8.6* 设假设 8.5 满足，则在以下变换下：

#eqn("8.98", $ cases(x_1 = z, x_2 = l_1^(- 1) \( z^(\( 0 tilde.op m_1 - 1 \)) \, y_1 \, zeta \, t \) \, upright(" ") y_1 = z^(\( m_1 \)) - h_1 \( z^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \), x_(k + 1) = l_k^(- 1) \( z^(\( 0 tilde.op p_k - 1 \)) \, y_k \, zeta \, t \) \, upright(" ") y_k = z^(\( p_k \)) - h_k \( z^(\( 0 tilde.op p_k - 1 \)) \, zeta \, t \), quad quad quad k = 2 \, 3 \, dots.h \, n - 1) $)

以及

#eqn("8.99", $ cases(x_1^(\( i \)) = z^(\( i \)) \, quad i = 1 \, 2 \, dots.h \, m_1 - 1, x_(k + 1)^(\( i \)) = frac(upright(d)^i, upright(d) t^i) l_k^(- 1) \( z^(\( 0 tilde.op p_k - 1 \)) \, y_k \, zeta \, t \) \, quad y_k = z^(\( p_k \)) - h_k \( z^(\( 0 tilde.op p_k - 1 \)) \, zeta \, t \), quad quad quad quad quad quad i = 1 \, 2 \, dots.h \, m_(k + 1) - 1 \, #h(0em) k = 1 \, 2 \, dots.h \, n - 1) $)

广义非线性SFS (8.97)可以等价地变换为以下FAS模型：

#eqn("8.100", $ z^(\( p \)) = h_n \( z^(\( 0 tilde.op p - 1 \)) \, zeta \, t \) + l ""_n \( z^(\( 0 tilde.op p - 1 \)) \, u \, zeta \, t \) \, $)

其中向量函数 $h_n \( z^(\( 0 tilde.op p - 1 \)) \, zeta \, t \)$ 和 $l ""_n \( z^(\( 0 tilde.op p - 1 \)) \, zeta \, u \, t \)$ 由下式递推给出：

#eqn("8.101", $ & h_k \( z^(\( 0 tilde.op p_k - 1 \)) \, zeta \, t \)\
= & F_(k - 1)^((m_k - 1)) \( z^(\( 0 tilde.op p_(k - 1) \)) \, x_k \, t \)\
 & + sum_(j = 0)^(m_k - 2) C \( j \, m_k - 1 \) (frac(partial, partial x_k) l ""_(k - 1) \( z^(\( 0 tilde.op p_(k - 1) - 1 \)) \, x_k \, t \))^((m_k - 1 - j)) x_k^((j + 1)) \,\
 & upright("                   ") k = 2 \, 3 \, dots.h \, n \, $)

以及

#eqn("8.102", $ cases(l ""_k \( z^(\( 0 tilde.op p_k - 1 \)) \, x_(k + 1) \, zeta \, t \) = frac(partial l ""_(k - 1) \( z^(\( 0 tilde.op p_(k - 1) - 1 \)) \, x_k \, zeta \, t \), partial x_k), quad quad quad quad quad quad quad quad med quad med quad times g ""_k \( x_i^(\( 0 tilde.op m_i - 1 \)) upright(|)_(i = 1 tilde.op k) \, x_(k + 1) \, zeta \, t \) \, med k = 2 \, dots.h \, n - 1, l ""_n \( z^(\( 0 tilde.op p - 1 \)) \, u \, zeta \, t \) = frac(partial l ""_(n - 1) \( z^(\( 0 tilde.op p_(k - 1) - 1 \)) \, x_n \, zeta \, t \), partial x_n) g ""_n \( u \, zeta \, t \)) $)

其中

#eqn("8.103", $ F_(k - 1) \( z^(\( 0 tilde.op p_(k - 1) \)) \, zeta \, t \) &= dot(h)_(k - 1) \( z^(\( 0 tilde.op p_(k - 1) - 1 \)) \, zeta \, t \) \
 & quad + frac(partial l ""_(k - 1) \( z^(\( 0 tilde.op p_(k - 1) - 1 \)) \, x_k \, t \), partial t)\
 & quad + frac(partial l ""_(k - 1) \( z^(\( 0 tilde.op p_(k - 1) - 1 \)) \, x_k \, t \), partial z^(\( 0 tilde.op p_(k - 1) - 1 \))) z^(\( 1 tilde.op p_(k - 1) \)) \,\
 & quad upright("           ") k = 2 \, 3 \, dots.h \, n \, $)

以及初始值

#eq0($ h_1 \( z^(\( 0 tilde.op m_1 - 1 \)) \, zeta \, t \) & = 0 \, #h(0em)\
l ""_1 \( z^(\( 0 tilde.op m_1 - 1 \)) \, x_2 \, zeta \, t \) & = g ""_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \, x_2 \, zeta \, t \) \, $)

并且在(8.101)–(8.103)中，$x_k^((0 tilde.op m_k - 1)) \, #h(0em) k = 1 \, 2 \, dots.h \, n $ 均由变换(8.98)和(8.99)给出。

*注 8.11* 显然，非仿射严格反馈非线性系统(8.97)是 Zhang et al. (2025a) 中处理的混合阶伪纯反馈非线性系统的一种更一般形式。因此，推论 8.6 中的结果是 Zhang et al. (2025a) 中结果的更一般结果。

== 8.4 例

=== 8.4.1 一阶例

考虑如下非仿射 SFS，该 SFS 先前已在 Zhang and Ge (2008) 中考虑：

#eqn("8.104", $ cases(dot(x)_1 = x_1 + x_2 + x_2^3 / 5, dot(x)_2 = x_3 + x_3^3 / 2, dot(x)_3 = x_1 x_2 x_3 + (1 + 0.1 sin (0.5 x_1 x_2 x_3)) u + u^3 / 7 .) $)

利用定理 8.1，(8.104) 的第一个方程的变换给出为

#eqn("8.105", $ cases(z = x_1, y_1 = dot(x)_1 - x_1, g_1 = x_2 + x_2^3 / 5 .) $)

基于 (8.105) 的第三个方程，可得到 $x_2$：

#eqn("8.106", $ x_2 & = g_1^(- 1) (z^((0 tilde.op 1)))\
 & = root(3, 5 / 2 (dot(z) - z) + sqrt(25 / 4 (dot(z) - z)^2 + 125 / 27)) - frac(5, 3 root(3, 5 / 2 (dot(z) - z) + sqrt(25 / 4 (dot(z) - z)^2 + 125 / 27)))\
 & = hat(y)^(1 / 3) - 5 / 3 hat(y)^(- 1 / 3) \, $)

其中

#eq0($ hat(y) (z^((0 tilde.op 1))) = 5 / 2 (dot(z) - z) + (25 / 4 (dot(z) - z)^2 + 125 / 27)^(1 / 2) . $)

首先，对 (8.104) 中第一个方程的两边求导，得到

#eqn("8.107", $ dot.double(x)_1 & = dot(x)_1 + dot(x)_2 + frac(3 x_2^2, 5) dot(x)_2\
 & = x_1 + x_2 + x_2^3 / 5 + (1 + frac(3 x_2^2, 5)) (x_3 + x_3^3 / 2) . $)

利用变换 (8.105)，上述方程可重新表示为

#eqn("8.108", $ dot.double(z) = h_2 (z^((0 tilde.op 1)) \, t) + l_2 (z^((0 tilde.op 1)) \, x_3 \, t) \, $)

其中

#eq0($ h_2 (z^((0 tilde.op 1)) \, t) & = z + hat(y)^(1 / 3) - frac(5, 3 hat(y)^(1 / 3)) + 1 / 5 (hat(y)^(1 / 3) - frac(5, 3 hat(y)^(1 / 3)))^3 \,\
l_2 (z^((0 tilde.op 1)) \, x_3 \, t) & = (1 + 3 / 5 (hat(y)^(1 / 3) - 5 / 3 hat(y)^(- 1 / 3))^2) (x_3 + x_3^3 / 2) . $)

借助 (8.108)，系统 (8.104) 可改写为

#eqn("8.109", $ cases(dot.double(z) = h_2 (z^((0 tilde.op 1)) \, t) + l_2 (z^((0 tilde.op 1)) \, x_3 \, t), dot(x)_3 = x_1 x_2 x_3 + (1 + 0.1 sin (0.5 x_1 x_2 x_3)) u + u^3 / 7 .) $)

通过引入函数 $y_2$ 并将其代入 (8.109) 第一个方程中的函数 $l_2$，可得

#eqn("8.110", $ x_3 = l_2^(- 1) (z^((0 tilde.op 1)) \, y_2 \, t) \, med y_2 = dot.double(z) - h_2 (z^((0 tilde.op 1)) \, t) \, $)

并且 $x_3$ 可进一步给出为

#eq0($ x_3 & = l_2^(- 1) (z^((0 tilde.op 1)) \, y_2 \, t)\
 & = (dot.double(z) - h_2 + ((dot.double(z) - h_2)^2 + 8 / 27)^(1 / 2))^(1 / 3) - 2 / 3 (dot.double(z) - h_2 + ((dot.double(z) - h_2)^2 + 8 / 27)^(1 / 2))^(- 1 / 3)\
 & = tilde(y)^(1 / 3) - 2 / 3 tilde(y)^(- 1 / 3) \, $)

其中

#eq0($ tilde(y) = dot.double(z) - h_2 + ((dot.double(z) - h_2)^2 + 8 / 27)^(1 / 2) . $)

然后，对 (8.109) 的第一个子方程求导，得到

#eqn("8.111", $ accent(z, ⃛) &= dot(h)_2 (z^((0 tilde.op 1)) \, t) \
 & quad + frac(partial l_2 (z^((0 tilde.op 1)) \, x_3 \, t), partial z^((0 tilde.op 1))) dot(z)^((0 tilde.op 1))\
 & quad + frac(partial l_2 (z^((0 tilde.op 1)) \, x_3 \, t), partial x_3) dot(x)_3 + frac(partial l_2 (z^((0 tilde.op 1)) \, x_3 \, t), partial t)\
 &= dot(h)_2 (z^((0 tilde.op 1)) \, t) \
 & quad + frac(partial l_2 (z^((0 tilde.op 1)) \, x_3 \, t), partial z^((0 tilde.op 1))) dot(z)^((0 tilde.op 1))\
 & quad + (1 + 3 / 5 (hat(y)^(1 / 3) - 5 / 3 hat(y)^(- 1 / 3))^2) (1 + frac(3 x_3^2, 2)) dot(x)_3\
 &= dot(h)_2 (z^((0 tilde.op 1)) \, t) \
 & quad + frac(partial l_2 (z^((0 tilde.op 1)) \, x_3 \, t), partial z^((0 tilde.op 1))) dot(z)^((0 tilde.op 1))\
 & quad + (1 + 3 / 5 (hat(y)^(1 / 3) - 5 / 3 hat(y)^(- 1 / 3))^2) (1 + frac(3 x_3^2, 2))\
 & quad quad times (x_1 x_2 x_3 + (1 + 0.1 sin (0.5 x_1 x_2 x_3)) u + u^3 / 7) . $)

为使以下表述清晰，我们定义

#eqn("8.112", $ z_x & = x_1 x_2 x_3\
 & = z (hat(y)^(1 / 3) - 5 / 3 hat(y)^(- 1 / 3)) (tilde(y)^(1 / 3) - 2 / 3 tilde(y)^(- 1 / 3)) . $)

最后，借助 (8.112)，式 (8.111) 可进一步重新表示为：

#eq0($ accent(z, ⃛) = h_3 (z^((0 tilde.op 2)) \, t) + l_3 (z^((0 tilde.op 2)) \, u \, t) \, $)

其中

#eq0($ h_3 (z^((0 tilde.op 2)) \, t) & = dot(h)_2 (z^((0 tilde.op 1)) \, t) \
 & quad + frac(partial l_2 (z^((0 tilde.op 1)) \, x_3 \, t), partial z^((0 tilde.op 1))) dot(z)^((0 tilde.op 1))\
 & quad + (1 + 3 / 5 (hat(y)^(1 / 3) - 5 / 3 hat(y)^(- 1 / 3))^2) \
 & quad quad times (1 + frac(3 x_3^2, 2)) z_x \,\
l_3 (z^((0 tilde.op 2)) \, u \, t) & = (1 + 3 / 5 (hat(y)^(1 / 3) - 5 / 3 hat(y)^(- 1 / 3))^2) \
 & quad times (1 + 3 / 2 (tilde(y)^(1 / 3) - 2 / 3 tilde(y)^(- 1 / 3))^2) hat(u) \, $)

带有

#eq0($ hat(u) = (1 + 0.1 sin (0.5 z_x)) u + u^3 / 7 . $)

控制律设计为

#eq0($ hat(u) (z^(0 tilde.op 2)) = - tilde(l)_3^(- 1) (h_3 (z^((0 tilde.op 2)) \, t) + A_(0 tilde.op 2) mat(delim: "[", z; dot(z); dot.double(z))) \, $)

其中

#eq0($ tilde(l)_3 = (1 + 3 / 5 (hat(y)^(1 / 3) - 5 / 3 hat(y)^(- 1 / 3))^2) (1 + 3 / 2 (tilde(y)^(1 / 3) - 2 / 3 tilde(y)^(- 1 / 3))^2) . $)

值得注意的是，$u$ 可以通过 $hat(u)$ 的反函数求得，并且给出

#fig("figures/fig_8_1.jpg", [图 8.1　状态响应与控制信号])

#eq0($ u (z^(0 tilde.op 2)) = hat(m)^(1 / 3) + hat(m)^(- 1 / 3) (0.233 thin 33 sin (0.5 z_x) + 2.333 thin 3) \, $)

其中

#eq0($ hat(m) & = 12.25 hat(u)^2 + 1.270 thin 4 times 10^(- 2) sin^3 (0.5 z_x) + 0.381 thin 11 sin^2 (0.5 z_x)\
 &  & + 3.811 thin 1 sin (0.5 z_x) + 12.704 . $)

仿真参数设置为 $A_(0 tilde.op 2) = mat(delim: "[", 6, 11, 6)$，且相关特征值为 $- 1$、$- 2$ 和 $- 3$。仿真的初始条件给定为

#eq0($ z (0) = dot(z) (0) = 0.1 \, dot.double(z) (0) = 0.01 . $)

仿真结果如图 8.1 所示，结果表明，在所设计控制器的作用下，所有变换后的状态 $z^((0 tilde.op 2))$ 和原系统状态 $x_(1 tilde.op 3)$ 均收敛到原点。

=== 8.4.2 二阶示例

考虑如下二阶非仿射严格反馈系统：

#eqn("8.113", $ cases(dot.double(x)_1 = - 1 / 3 dot(x)_1 - x_1^2 + sinh \( x_2 \), dot.double(x)_2 = dot(x)_2 + x_1 x_2 + \( 1 + x_1^2 \) x_3, dot.double(x)_3 = x_1^2 + dot(x)_2 x_3 + u + u^3) $)

其中 $x_i$，$i = 1 \, 2 \, 3$，为系统状态，$u$ 表示系统输入变量。令

#eq0($ f_1 \( x_1^(\( 0 tilde.op 1 \)) \) = & - 1 / 3 dot(x)_1 - x_1^2 \,\
f_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) = & dot(x)_2 + x_1 x_2 \,\
f_3 \( x_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \) = & x_1^2 + dot(x)_2 x_3 \,\
g_1 \( x_2 \) = & sinh \( x_2 \) \,\
g_2 \( x_1 \, x_3 \) = & \( 1 + x_1^2 \) x_3 \,\
g_3 \( u \) = & u + u^3 \, $)

则系统 (8.113) 显然是形如 (8.29) 的非仿射严格反馈系统，其对应于 $n = 3$ 的情形。因此，定理 8.2 可直接应用于解决该问题。

注意到

#eq0($ frac(partial g_1 \( x_2 \), partial x_2) = \[ sinh \( x_2 \) \]' = cosh \( x_2 \) \, med med frac(partial^2 g_1 \( x_2 \), partial x_2^2) = \[ sinh \( x_2 \) \]^('') = sinh \( x_2 \) . $)

对 (8.113) 中第一个方程的两边求二阶导数，得到

#eqn("8.114", $ x_1^(\( 4 \)) = & dot.double(f)_1 \( x_1^(\( 0 tilde.op 1 \)) \) + frac(partial^2 g_1 \( x_2 \), partial x_2^2) \( dot(x)_2 \)^2 + frac(partial g_1 \( x_2 \), partial x_2) dot.double(x)_2\
= & dot.double(f)_1 \( x_1^(\( 0 tilde.op 1 \)) \) + sinh \( x_2 \) \( dot(x)_2 \)^2 + cosh \( x_2 \) dot.double(x)_2 . $)

引入变换 $z = x_1$。根据 (8.113) 中的第一个方程，状态 $x_2$ 可解为

#eqn("8.115", $ x_2 = g_1^(- 1) \( z^(\( 0 tilde.op 2 \)) \, y_1 \) = ln (y_1 + sqrt(y_1^2 + 1)) \, med y_1 = dot.double(z) - f_1 \( z^(\( 0 tilde.op 1 \)) \) \, $)

进一步给出

#eqn("8.116", $ dot(x)_2 = dot(y)_1 / sqrt(1 + y_1^2) \, $)

其中

#eq0($ dot(y)_1 = z^(\( 3 \)) - dot(f)_1 \( z^(0 tilde.op 1) \) . $)

将 (8.115) 和 (8.116) 代入 (8.113) 中的第二个方程，得到

#eqn("8.117", $ dot.double(x)_2 = dot(y)_1 / sqrt(1 + y_1^2) + z ln (y_1 + sqrt(y_1^2 + 1)) + \( 1 + z^2 \) x_3 . $)

进一步，应用 $sinh \( x_2 \) = y_1$，并将上述公式 (8.116) 和 (8.117) 代入 (8.114)，得到如下四阶全驱系统：

#eqn("8.118", $ z^(\( 4 \)) &= dot.double(f)_1 \( z^(\( 0 tilde.op 1 \)) \) + frac(y_1 dot(y)_1^2, 1 + y_1^2)\
 & quad + cosh (g_1^(- 1) \( z^(\( 0 tilde.op 2 \)) \, y_1 \)) \
 & quad quad times (dot(y)_1 / sqrt(1 + y_1^2) + z ln (y_1 + sqrt(y_1^2 + 1)) + \( 1 + z^2 \) x_3)\
 &= h_2 \( z^(\( 0 tilde.op 3 \)) \) + l_2 \( z^(\( 0 tilde.op 3 \)) \) x_3 \, $)

其中

#eq0($ h_2 \( z^(\( 0 tilde.op 3 \)) \) & = dot.double(f)_1 \( z^(\( 0 tilde.op 1 \)) \) + frac(y_1 dot(y)_1^2, 1 + y_1^2)\
 &  & + cosh (g_1^(- 1) \( z^(\( 0 tilde.op 2 \)) \, y_1 \)) (dot(y)_1 / sqrt(1 + y_1^2) + z ln (y_1 + sqrt(y_1^2 + 1))) \,\
l_2 \( z^(\( 0 tilde.op 3 \)) \) & = cosh (g_1^(- 1) \( z^(\( 0 tilde.op 2 \)) \, y_1 \)) \( 1 + z^2 \) . $)

因此，根据上述变换过程，系统 (8.113) 可以表示为

#eqn("8.119", $ cases(z^(\( 4 \)) = h_2 \( z^(\( 0 tilde.op 3 \)) \) + l_2 \( z^(\( 0 tilde.op 3 \)) \) x_3, dot.double(x)_3 = z^2 + dot(x)_2 x_3 + u + u^3 .) $)

接下来，由 (8.119) 中的第一个方程可知，状态 $x_3$ 可通过下式求解：

#eqn("8.120", $ x_3 = frac(1, l_2 \( z^(\( 0 tilde.op 3 \)) \)) y_2 \, med med y_2 = z^(\( 4 \)) - h_2 \( z^(\( 0 tilde.op 3 \)) \) \, $)

这进一步给出

#eqn("8.121", $ dot(x)_3 = frac(dot(y)_2 l_2 \( z^(\( 0 tilde.op 3 \)) \) - dot(l)_2 \( z^(\( 0 tilde.op 3 \)) \) y_2, l_2^2 \( z^(\( 0 tilde.op 3 \)) \)) \, $)

其中

#eq0($ dot(y)_2 = z^(\( 5 \)) - dot(h)_2 \( z^(\( 0 tilde.op 3 \)) \) . $)

对 (8.121) 中第一个方程两边取二阶导数，可得

#eqn("8.122", $ z^(\( 6 \)) = dot.double(h)_2 \( z^(\( 0 tilde.op 3 \)) \) + dot.double(l)_2 \( z^(\( 0 tilde.op 3 \)) \) x_3 + 2 dot(l)_2 \( z^(\( 0 tilde.op 3 \)) \) dot(x)_3 + l_2 \( z^(\( 0 tilde.op 3 \)) \) dot.double(x)_3 . $)

然后，结合式 (8.116)、(8.121) 以及 (8.119) 中的第二个方程，我们可以得到以下六阶全驱系统：

#eqn("8.123", $ z^(\( 6 \)) = med & dot.double(h)_2 \( z^(\( 0 tilde.op 3 \)) \) + frac(dot.double(l)_2 \( z^(\( 0 tilde.op 3 \)) \), l_2 \( z^(\( 0 tilde.op 3 \)) \)) y_2 + 2 dot(l)_2 \( z^(\( 0 tilde.op 3 \)) \) frac(dot(y)_2 l_2 \( z^(\( 0 tilde.op 3 \)) \) - dot(l)_2 \( z^(\( 0 tilde.op 3 \)) \) y_2, l_2^2 \( z^(\( 0 tilde.op 3 \)) \))\
 & med + l_2 \( z^(\( 0 tilde.op 3 \)) \) (z^2 + dot(y)_1 / sqrt(1 + y_1^2) frac(y_2, l_2 \( z^(\( 0 tilde.op 3 \)) \)) + u + u^3) . $)

基于上述推导，式 (8.123) 显然是一个仅依赖于 $z$ 及其导数的高阶全驱模型。令

#eq0($ h_3 \( z^(\( 0 tilde.op 5 \)) \) & = dot.double(h)_2 \( z^(\( 0 tilde.op 3 \)) \) + frac(dot.double(l)_2 \( z^(\( 0 tilde.op 3 \)) \), l_2 \( z^(\( 0 tilde.op 3 \)) \)) y_2\
 &  & + 2 dot(l)_2 \( z^(\( 0 tilde.op 3 \)) \) frac(dot(y)_2 l_2 \( z^(\( 0 tilde.op 3 \)) \) - dot(l)_2 \( z^(\( 0 tilde.op 3 \)) \) y_2, l_2^2 \( z^(\( 0 tilde.op 3 \)) \))\
 &  & + l_2 \( z^(\( 0 tilde.op 3 \)) \) (z^2 + dot(y)_1 / sqrt(1 + y_1^2) frac(y_2, l_2 \( z^(\( 0 tilde.op 3 \)) \))) . $)

则六阶全驱系统 (8.123) 可以改写为以下简化形式：

#eqn("8.124", $ z^(\( 6 \)) = h_3 \( z^(\( 0 tilde.op 5 \)) \) + l_2 \( z^(\( 0 tilde.op 3 \)) \) \( u + u^3 \) . $)

接下来，令

#eq0($ hat(u) = u + u^3 \, $)

并设计

#eqn("8.125", $ hat(u) = frac(1, l_2 \( z^(\( 0 tilde.op 3 \)) \)) (- h_3 \( z^(\( 0 tilde.op 5 \)) \) - sum_(i = 0)^5 a_i z^(\( i \)) + v) \, $)

其中 $a_i$,$i = 0 tilde.op 5$ 是一组参数，$v$ 是参考输入。然后，将上述式 (8.125) 代入系统 (8.124)，可以得到以下线性闭环系统：

#eqn("8.126", $ z^(\( 6 \)) + sum_(i = 0)^5 a_i z^(\( i \)) = v . $)

#fig("figures/fig_8_2.jpg", [图 8.2　状态响应和控制信号])

根据 Cardano 方程，控制输入 $u$ 可通过下式求解：

#eqn("8.127", $ u = (hat(u) / 2 + sqrt(hat(u)^2 / 4 + 1 / 27))^(1 / 3) + (hat(u) / 2 - sqrt(hat(u)^2 / 4 + 1 / 27))^(1 / 3) . $)

因此，状态反馈控制律可由 (8.127) 设计，使系统 (8.124) 成为线性系统。

在仿真中，我们将 LTI 系统 (8.126) 的期望极点设计为

#eq0($ \[ s_1 #h(0em) #h(0em) s_2 #h(0em) #h(0em) s_3 #h(0em) #h(0em) s_4 #h(0em) #h(0em) s_5 #h(0em) #h(0em) s_6 \] = - \[ 1 #h(0em) #h(0em) 2 #h(0em) #h(0em) 3 #h(0em) #h(0em) 1 #h(0em) #h(0em) 3 #h(0em) #h(0em) 3 \] \, $)

由此得到参数向量 $A_(0 tilde.op 5)$ 为

#eq0($ A_(0 tilde.op 5) = \[ 54 #h(0em) #h(0em) 189 #h(0em) #h(0em) 261 #h(0em) #h(0em) 182 #h(0em) #h(0em) 68 #h(0em) #h(0em) 13 \] . $)

使用控制律 (8.127) 并选择初始值 $z \( 0 \) = z^(\( 3 \)) \( 0 \) = z^(\( 5 \)) \( 0 \) = 0.1$ 以及 $dot(z) \( 0 \) = dot.double(z) \( 0 \) = z^(\( 4 \)) \( 0 \) = 0.2$，我们进行了仿真，结果如图 8.2 所示。显然，图 8.2 表明所有变换后的系统状态 $z^(\( 0 tilde.op 5 \))$ 和原系统状态 $x_(1 tilde.op 3)$ 都收敛到原点，这表明本节提出的控制算法是有效的。

=== 8.4.3 混合阶例子

考虑如下混合阶非仿射非线性严格反馈系统：

#eqn("8.128", $ cases(accent(x, ⃛)_1 = - 1 / 3 dot.double(x)_1 + dot(x)_1 + (1 + zeta x_1^2) x_2, dot.double(x)_2 = sin (x_1) + x_2^2 + sinh (x_3) + upright(e)^(- t), dot(x)_3 = x_1 x_2 x_3 + (1 + 0.1 sin (0.5 x_1 x_2 x_3)) u) $)

其中 $x_i in bb(R) \,$$i = 1 \, 2 \, 3 $ 为系统状态，$u in bb(R)$ 为控制输入，$zeta$ 为正参数。

为获得系统 (8.128) 的高阶全驱系统，我们采用如下状态变换：

#eqn("8.129", $ cases(x_1 = z, x_2 = frac(y_1, 1 + zeta z^2) \, upright(" ") y_1 = accent(z, ⃛) + 1 / 3 dot.double(z) - dot(z), x_3 = ln (y_2 + sqrt(y_2^2 + 1)) \, y_2 = dot.double(x)_2 (z) - sin (z) - x_2^2 (z) - upright(e)^(- t) .) $)

对 (8.128) 中第一个方程取一阶和二阶导数，可得

#eqn("8.130", $ cases(x_1^((4)) = - 1 / 3 accent(x, ⃛)_1 + dot.double(x)_1 + 2 zeta x_1 dot(x)_1 x_2 + (1 + zeta x_1^2) dot(x)_2, x_1^((5)) = - 1 / 3 x_1^((4)) + accent(x, ⃛)_1 + 2 zeta (dot(x)_1^2 + x_1 dot.double(x)_1) x_2 + 4 zeta x_1 dot(x)_1 dot(x)_2 + (1 + zeta x_1^2) dot.double(x)_2 .) $)

将 (8.128) 的第二个方程代入结果，并利用 $x_1 = z$，得到

#eqn("8.131", $ z^((5)) = H_2 (z^((0 tilde.op 4)) \, zeta \, t) + L_2 (z \, zeta) sinh (x_3) \, $)

其中

#eqn("8.132", $ H_2 (z^((0 tilde.op 4)) \, zeta \, t) & = - 1 / 3 z^((4)) + accent(z, ⃛) + 2 zeta (z^2 + z dot.double(z)) x_2 + 4 zeta z dot(z) dot(x)_2\
 &  & + (1 + zeta z^2) (sin (z) + x_2^2 + upright(e)^(- t)) \,\
L_2 (z \, zeta) & = (1 + zeta z^2) . $)

#eqn("8.133", $ H_2 (z^((0 tilde.op 4)) \, zeta \, t) & = - 1 / 3 z^((4)) + accent(z, ⃛) + 2 zeta (z^2 + z dot.double(z)) x_2 + 4 zeta z dot(z) dot(x)_2\
 &  & + (1 + zeta z^2) (sin (z) + x_2^2 + upright(e)^(- t)) \,\
L_2 (z \, zeta) & = (1 + zeta z^2) . $)

对 (8.131) 取一阶导数可得

#eqn("8.134", $ z^((6)) = dot(H)_2 (z^((0 tilde.op 4)) \, zeta \, t) + dot(L)_2 (z \, zeta) sinh (x_3) + L_2 (z \, zeta) cosh (x_3) dot(x)_3 . $)

将 (8.128) 的第三个方程代入系统 (8.134) 可得

#eqn("8.135", $ z^((6)) = H_3 (z^((0 tilde.op 5)) \, zeta \, t) + L_3 (z^((0 tilde.op 5)) \, zeta) (1 + 0.1 sin (0.5 x_1 x_2 x_3)) u \, $)

其中

#eq0($ H_3 (z^((0 tilde.op 5)) \, zeta \, t) & = - 1 / 3 z^((5)) + z^((4)) + 2 zeta (3 dot(z) dot.double(z) + z accent(z, ⃛)) x_2\
 &  & + 2 zeta (dot(z)^2 + z dot.double(z)) dot(x)_2 + 4 zeta (dot(z)^2 dot(x)_2 + z dot.double(z) dot(x)_2 + z dot(z) dot.double(x)_2)\
 &  & + 2 zeta x_1 dot(z) (sin (z) + x_2^2 + sinh (x_3) + upright(e)^(- t))\
 &  & + (1 + zeta z^2) (cos (z) dot(z) + 2 x_2 dot(x)_2 - upright(e)^(- t))\
 &  & + (1 + zeta z^2) cosh (x_3) z x_2 x_3 \,\
L_3 (z^((0 tilde.op 5)) \, zeta) & = (1 + zeta z^2) cosh (x_3) \, $)

其中 $x_2 \, x_3$ 及其导数均由变换 (8.129) 给出或确定。

一旦获得高阶全驱系统模型 (8.135)，系统的控制器便可简单地设计为

#eqn("8.136", $ u & = - frac(1, L_3 (z^((0 tilde.op 5)) \, zeta) (1 + 0.1 sin (0.5 z x_2 x_3)))\
 &  & times (A_(0 tilde.op 5) z^(\( 0 tilde.op 5 \)) + H_3 (z^((0 tilde.op 5)) \, zeta \, t) - v) $)

由此得到如下线性时不变闭环系统：

#eqn("8.137", $ z^(\( 6 \)) + A_(0 tilde.op 5) z^(\( 0 tilde.op 5 \)) = v \, $)

其中 $v$ 为某个外部信号，而 $A_(0 tilde.op 5)$ 是使 $Phi \( A_(0 tilde.op 5) \)$ 稳定的任意参数向量，$z^(\( i \)) \,$$i = 0 tilde.op 5$，可由变换 (8.129) 得到为

#eqn("8.138", $ cases(z = x_1, dot(z) = dot(x)_1, dot.double(z) = dot.double(x)_1, accent(z, ⃛) = - 1 / 3 dot.double(x)_1 + dot(x)_1 + (1 + zeta x_1^2) x_2, z^(\( 4 \)) = - 1 / 3 accent(x, ⃛)_1 + dot.double(x)_1 + 2 zeta x_1 dot(x)_1 x_2 + (1 + zeta x_1^2) dot(x)_2, z^(\( 5 \)) = H_2 (x_1^((0 tilde.op 4)) \, x_2^((0 tilde.op 1)) \, zeta \, t) + L_2 (x_1 \, zeta) sinh (x_3)) $)

其中 $H_2 (x_1^((0 tilde.op 4)) \, x_2^((0 tilde.op 1)) \, zeta \, t)$ 和 $L_2 (x_1 \, zeta)$ 分别由 (8.132) 和 (8.133) 给出。

在仿真测试中，我们设置 $zeta = 0.5$，并将线性时不变系统 (8.137) 的期望极点设计为

#eq0($ \[ s_1 #h(0em) #h(0em) s_2 #h(0em) #h(0em) s_3 #h(0em) #h(0em) s_4 #h(0em) #h(0em) s_5 #h(0em) #h(0em) s_6 \] = - \[ 1.2 #h(0em) #h(0em) 1.5 #h(0em) #h(0em) 2.0 #h(0em) #h(0em) 0.8 #h(0em) #h(0em) 0.5 #h(0em) #h(0em) 1.0 \] \, $)

由此得到参数向量 $A_(0 tilde.op 5)$ 为

#eq0($ A_(0 tilde.op 5) = \[ 1.44 #h(0em) #h(0em) 9 #h(0em) #h(0em) 22.4 #h(0em) #h(0em) 28.55 #h(0em) #h(0em) 19.71 #h(0em) #h(0em) 7 \] . $)

#fig("figures/fig_8_3.jpg", [图 8.3　状态响应与控制信号])

选择原系统 (8.128) 的初始状态值为

#eq0($ \[ x_1 \( 0 \) #h(0em) #h(0em) dot(x)_1 \( 0 \) #h(0em) #h(0em) dot.double(x)_1 \( 0 \) #h(0em) #h(0em) x_2 \( 0 \) #h(0em) #h(0em) dot(x)_2 \( 0 \) #h(0em) #h(0em) x_3 \( 0 \) \] = \[ 1.0 #h(0em) #h(0em) 0 #h(0em) #h(0em) 0 #h(0em) #h(0em) 0.5 #h(0em) #h(0em) 0 #h(0em) #h(0em) 0.8 \] \, $)

在 (8.136) 中的显式控制律下的状态响应和控制输入如图8.3所示。结果表明，所有系统状态 $x_i \,$$i = 1 \, 2 \, 3 \,$$z^((i)) \,$$i = 0 tilde.op 5 $ 以及控制输入 $u$ 均收敛到零，这证明了所提方法的有效性。

== 8.5 注记与参考文献

=== 8.5.1 一阶非仿射严格反馈系统

本章第一节针对一类非仿射严格反馈系统的镇定控制提出了一种新颖的方案。所提方案引入了一种递推求解方法，该方法定义一个中间函数，确定其逆，然后将非仿射严格反馈系统转化为等价的全程驱动系统模型。此外，还考虑了两种特殊情况。首先，当第 $i$ 个控制向量函数仅依赖于第 $\( i + 1 \)$ 个状态时，非仿射严格反馈系统既可以利用递推求解方法直接转化为全程驱动系统模型，也可以先转化为仿射严格反馈系统，然后应用已有结果获得等价的全程驱动系统模型。其次，当非线性项消失时，非仿射严格反馈系统退化为所谓的伪纯反馈系统，对此也提供了相应的全程驱动系统模型转化。

全程驱动系统方法能够对转化后的系统直接进行控制律设计，与传统的反步法相比具有更高的有效性，同时缓解了反步法中棘手的“复杂性爆炸”问题。未来的研究将把该框架扩展到更复杂的场景，例如具有动态或参数不确定性的非仿射严格反馈系统。

=== 8.5.2 二阶非仿射严格反馈系统

本章第二节在全程驱动系统方法框架下研究了广义非仿射二阶严格反馈系统的综合问题。为避免状态空间方法带来的控制器设计复杂性，提供了一组适当的微分同胚变换，并在此基础上提出了一种递推设计方案，将广义非仿射严格反馈系统等价地转化为高阶全程驱动系统。通过为转化后的高阶全程驱动系统设计控制器，还获得了一个具有期望特征结构的线性稳态系统。该方案避免了经典反步法通常引起的“微分爆炸”问题。

=== 8.5.3 混合阶非仿射严格反馈系统

在本章第三节中，研究了一类混合阶非仿射严格反馈系统的综合问题。结果表明，非仿射严格反馈系统可以进一步推广到混合阶以及状态向量的导数情形，并且存在一种递推解，可将广义形式的严格反馈系统等价地转换为高阶全驱系统模型。通过使用全驱系统方法，可以消除原系统中的非线性特性，并获得具有期望特征结构的线性时不变系统。给出了一个仿真例子以证明所提方法的有效性。本系列论文中提出的概念和方法可以自然地推广到时滞系统和离散时间系统。特别是，非仿射非线性严格反馈系统的子镇定将在另文中讨论。所提出的全驱系统方法必将为处理更复杂动力系统的镇定与控制提供强有力的工具。

开放获取 本章依据 Creative Commons Attribution 4.0 International License（http://creativecommons.org/licenses/by/4.0/）的条款授权，该许可允许以任何介质或格式使用、共享、改编、分发和复制，只要您适当署名原作者和来源、提供 Creative Commons 许可的链接，并说明是否进行了修改。

本章中的图片或其他第三方材料均包含在本章的 Creative Commons 许可中，除非在材料的署名行中另有说明。如果材料未包含在本章的 Creative Commons 许可中，且您的预期使用未获法定法规许可或超出许可范围，则您需要直接向版权持有人获得许可。
