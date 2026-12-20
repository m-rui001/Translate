#import "template.typ": *
#import "figures/cetz_figs.typ": *
= 第12章 I 型系统的鲁棒镇定

全驱系统方法是一个用于控制系统设计的通用框架。它不仅处理全驱系统，而且还能解决不能完全转化为全驱系统的系统的控制问题。本章首先定义所谓的 I 型系统。每个 I 型系统由两个子系统组成：一个是代表系统中能控部分的全驱子系统，另一个是代表系统中不能控部分的孤立自治子系统。显然，要控制这样的系统，只需控制全驱子系统即可。然而，当全驱子系统受到涉及第二个子系统信息的不确定性影响时，对整个系统的控制便不能再通过控制全驱子系统来实现。

本章的主要任务是实现对一个一般时变非线性不确定系统的控制，该系统由两个子系统组成：一个是不确定全驱子系统，表示系统中的可控部分；另一个是孤立的全局一致渐近（GUA）稳定自治子系统，表示系统中的不可控部分。介绍了可控子系统的单阶 FAS 和多阶 FAS 两种表示。这种具有全状态反馈的复合系统的鲁棒镇定问题可以转化为全驱子系统的输入到状态 GUA 镇定问题，并且在对不确定扰动函数具有非常一般假设的情况下，对单阶和多阶 FAS 两种类型都得到了解决。在一定条件下，该解退化为具有部分状态反馈的鲁棒镇定解，并自然地退化为 FAS 的鲁棒镇定解。两个示例说明了所提出的鲁棒镇定方法的效果和应用步骤。

© 作者 2026 G.-R. Duan, Fully Actuated System Approach, https://doi.org/10.1007/978-981-96-8395-6_12

== 12.1 I 型系统

=== 12.1.1 线性情形

*例 12* 1（不可控 LTI 系统）众所周知，不可控线性系统具有能控性分解。更具体地说，状态空间表示下的不可控线性系统

#eqn("12.1", $ dot(x) = A x + B u \, $)

可以通过某种状态变换等价地变换为以下能控性分解形式：

#eqn("12.2", $ {dot(x)_1 = A_1 x_1 + A_12 x_2 + B_1 u\
dot(x)_2 = A_2 x_2 \, $)

其中第一个子系统是可控子系统，$(A_1 \, B_1)$ 能控，第二个是不可控子系统。这种分解形式属于本章将要讨论的所谓 I 型系统的格式。

此外，系统 (12.1) 称为可镇定的，当且仅当不可控子系统

#eqn("12.3", $ dot(x)_2 = A_2 x_2 $)

是稳定的。只有在这种情况下，系统 (12.1) 才能通过为以下系统设计镇定控制器来镇定

#eq0($ dot(x)_1 = A_1 x_1 + B_1 u \, $)

由于 $(A_1 \, B_1)$ 的能控性，该系统可以等价地转换为一个 LTI FAS。$triangle.filled.small.l$

*例 12.2* 考虑以下系统：

#eqn("12.4", $ {dot.double(x) = dot(x) + sin (x - y) + u\
dot.double(y) = dot(y) + u \, $)

其中 $u$ 是标量控制输入。引入变量变换

#eq0($ z = x - y \, $)

我们可以将系统 (12.4) 等价地转换为以下形式：

#eqn("12.5", $ {dot.double(x) = dot(x) + sin z + u\
dot.double(z) = dot(z) + sin z \, $)

这也属于 I 型系统，因为 (12.5) 中的第二个子系统是自治的（不受控制）。由于 (12.5) 中的不可控子系统可以很容易地证明是不稳定的，因此原系统 (12.4) 不可镇定 $triangle.filled.small.l$

=== 12.1.2 I 型系统

首先回顾以下多阶 FAS 形式：

#eqn("12.6", $ x_k^((mu_k)) |_(k = 1 tilde.op eta) = tilde(f) (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, t) + tilde(B) (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, t) u \, $)

其中 $u in bb(R)^r$ 是控制向量，$mu_k \,$$k = 1 \, 2 \, dots.h \, eta \,$ 是一组正整数，$x_k in bb(R)^(r_k) \,$$k = 1 \, 2 \, dots.h \, eta \,$ 是一组向量，且 $r_k \,$$k = 1 \, 2 \, dots.h \, eta \,$ 是一组正整数，满足

#eqn("12.7", $ r_1 + r_2 + dots.h.c + r_eta = r \, $)

$tilde(f)_k (dot.op) in bb(R)^(r_k) \,$$k = 1 \, 2 \, dots.h \, eta \,$ 是一组非线性向量函数，且 $tilde(B) (dot.op) in bb(R)^(r times r)$ 是满足以下全驱假设的矩阵函数。

*假设 12.1* $det tilde(B) (X \, t) eq.not 0 upright(" or ") oo \, upright(" for all ") X in bb(R)^(𝜘_0) \,$ 且 $t gt.eq 0$，其中

#eq0($ 𝜘_0 = sum_(i = 1)^eta mu_i r_i . $)

显然，上述一般 FAS (12.6) 的一个特例是以下单阶形式：

#eqn("12.8", $ x^((n)) = f (x^((0 tilde.op n - 1)) \, t) + B (x^((0 tilde.op n - 1)) \, t) u \, $)

上述假设 12.1 变为

*假设 12.2* $det B (X \, t) eq.not 0$$upright("or ") oo$,$upright("for all ") X in bb(R)^(n r)$，且 $t gt.eq 0$。

由线性系统理论可知，可镇定的线性系统可以分解为一个能控子系统和一个稳定的不可控子系统。类似的事实对非线性系统也成立。

根据 Duan (2021g)，不完全能控的非线性（仿射）系统通常分为两大类：一类是子可控系统或子全驱系统，其中全驱假设不是完全满足而是部分满足；另一类是以下形式的 I 型系统：

#eqn("12.9", $ x_k^((mu_k)) |_(k = 1 tilde.op eta) & = tilde(f) (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, z_k^((0 tilde.op gamma_k - 1)) |_(k = 1 tilde.op xi) \, t)\
 &  & + tilde(B) (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, z_k^((0 tilde.op gamma_k - 1)) |_(k = 1 tilde.op xi) \, t) u \,\
z_k^((gamma_k)) |_(k = 1 tilde.op xi) & = tilde(g) (z_k^((0 tilde.op gamma_k - 1)) |_(k = 1 tilde.op xi) \, t) \, $)

#eqn("12.10", $ x_k^((mu_k)) |_(k = 1 tilde.op eta) & = tilde(f) (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, z_k^((0 tilde.op gamma_k - 1)) |_(k = 1 tilde.op xi) \, t)\
 &  & + tilde(B) (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, z_k^((0 tilde.op gamma_k - 1)) |_(k = 1 tilde.op xi) \, t) u \,\
z_k^((gamma_k)) |_(k = 1 tilde.op xi) & = tilde(g) (z_k^((0 tilde.op gamma_k - 1)) |_(k = 1 tilde.op xi) \, t) \, $)

其中 $gamma_k \,$$k = 1 \, 2 \, dots.h \, xi \,$ 是一组正整数，$z_k in bb(R)^(l_k) \,$$k = 1 \, 2 \, dots.h \, xi \,$ 是一组适当维数的向量，$med tilde(f) (dot.op)$ 和 $tilde(g) (dot.op)$ 是两个非线性向量函数，而其他变量如前所述。要求 $z_k^((0 tilde.op gamma_k - 1)) |_(k = 1 tilde.op xi)$ 与 $x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta)$ 相互独立。在此要求下，额外子系统 (12.10) 显然是一个孤立无强迫的子系统。

子系统 (12.10) 在非线性时的稳定性是复杂的。注意形如 (12.10) 的系统总可以转化为状态空间形式。关于形如 (12.10) 的高阶系统的稳定性，我们作如下约定。

约定 I：若形如 (12.10) 的高阶非线性系统的状态空间形式是 GUA 稳定的，则称该系统是 GUA 稳定的。

不失一般性，本章提出如下稳定性假设：

*假设 12.3* 子系统 (12.10) 在原点处是 GUA 稳定的。

此外，还施加如下全驱假设。

*假设 12.4* 对所有 $det tilde(B) (X \, z_k^((0 tilde.op gamma_k - 1)) |_(k = 1 tilde.op xi) \, t) eq.not 0$$oo$ 和 $X in bb(R)^(𝜘_0) \,$，有 $t gt.eq 0 \,$ 或 $z_k^((0 tilde.op gamma_k - 1)) |_(k = 1 tilde.op xi) \,$，其中 $z_k^((0 tilde.op gamma_k - 1)) |_(k = 1 tilde.op xi)$ 是子系统 (12.10) 的解。

根据 Duan (2021g, 2023b)，在假设 12.4 下，另外，如果整个 I 型系统 (12.9)–(12.10) 不能再进一步转换为另一个 I 型系统，且其中全驱子系统的阶数高于 FAS (12.9) 的阶数，那么 (12.9) 中的 FAS 表示能控子系统，而 (12.10) 表示不能控子系统，变量 $z_k (t) \,$$k = 1 \, 2 \, dots.h \, xi \,$ 称为不能控变量。此外，如果不能控子系统 (12.10) 在同一意义下稳定，则整个系统 (12.9)–(12.10) 称为在某种意义下可镇定。请注意，在某些情况下，I 型系统可能仍然是完全能控的，也就是说，它仍然可以被进一步转换为一个 FAS。

当 $eta = 1 \,$ 时，上述系统 (12.9)–(12.10) 显然简化为如下形式：

#eqn("12.11", $ x^((n)) & = f (x^((0 tilde.op n - 1)) \, z^((0 tilde.op m - 1)) \, t) + B (x^((0 tilde.op n - 1)) \, z^((0 tilde.op m - 1)) \, t) u \,\
z^((m)) & = g (z^((0 tilde.op m - 1)) \, t) . $)

#eqn("12.12", $ x^((n)) & = f (x^((0 tilde.op n - 1)) \, z^((0 tilde.op m - 1)) \, t) + B (x^((0 tilde.op n - 1)) \, z^((0 tilde.op m - 1)) \, t) u \,\
z^((m)) & = g (z^((0 tilde.op m - 1)) \, t) . $)

其中 $n$ 和 $m$ 是两个正整数。

在这种情况下，上述假设 12.3 和 12.4 分别变为

*假设 12.5* 子系统 (12.12) 在原点处是 GUA 稳定的。

*假设 12.6* 对所有 $det B (X \, z^((0 tilde.op m - 1)) \, t) eq.not 0$$oo$ 和 $X in bb(R)^(n r) \,$，有 $t gt.eq 0 \,$ 或 $z^((0 tilde.op m - 1))$，其中 $z^((0 tilde.op m - 1))$ 是子系统 (12.12) 的解。

当假设 12.4 满足时，我们可以仅基于 FAS (12.9) 为 I 型系统 (12.9)–(12.10) 设计如下控制器 [见 Duan (2021g, 2023b)]：

#eqn("12.13", $ {u = - tilde(B)^(- 1) (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, z_k^((0 tilde.op gamma_k - 1)) |_(k = 1 tilde.op xi) \, t) u'\
u' = tilde(f) (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, z_k^((0 tilde.op gamma_k - 1)) |_(k = 1 tilde.op xi) \, t) + u^(*)\
u^(*) = mat(delim: "[", u_1^(*); u_2^(*); dots.v; u_eta^(*)) \, med u_k^(*) = [A_k]_(0 tilde.op mu_k - 1) x_k^((0 tilde.op mu_k - 1)) \, $)

并得到如下闭环系统：

#eqn("12.14", $ {x_k^((mu_k)) + \[ A_k \]_(0 tilde.op mu_k - 1) x_k^((0 tilde.op mu_k - 1)) = 0 \, quad k = 1 \, 2 \, dots.h \, eta\
z_k^((gamma_k)) |_(k = 1 tilde.op xi) = tilde(g) (z_k^((0 tilde.op gamma_k - 1)) |_(k = 1 tilde.op xi) \, t) \, $)

如果系数矩阵 $\[ A_k \]_(0 tilde.op mu_k - 1) \, k = 1 \, 2 \, dots.h \, eta$ 被选择得使 (12.14) 中的线性系统渐近稳定，则其显然是 GUA 稳定的。然而，当 FAS (12.9) 受到不确定性影响时，该控制器 (12.13) 可能不起作用，因为在这种情况下，闭环系统 (12.14) 中所得到的第一子系统不再是一个独立的线性子系统，而可能受到 $z_k^((0 tilde.op gamma_k - 1))$ 的影响。这就引出了将在下一节中描述的鲁棒镇定问题。

== 12.2 鲁棒控制问题描述

在 Duan (2021g) 中，引入了所谓的 I 型系统，它由一个全驱子系统和一个无强迫稳定子系统组成。Duan (2021g) 表明，整个系统的镇定可以通过仅为一个全驱子系统寻找镇定控制器来实现。更重要的是，闭环系统由两个解耦子系统组成，其中第一个是时不变且线性的。然而，当第一个子系统，即 FAS，受到不确定性影响时，不再能够获得具有两个完全解耦子系统的闭环系统，并且通常闭环系统中的两个子系统都不能是线性的。这就引出了 FAS 框架下的鲁棒镇定问题。在不考虑时变项和时滞

项时，在状态空间表述中，相应问题是镇定以下系统：

#eqn("12.15", $ {dot(x) = f (x \, z) + Delta f (x \, z) + B (x \, z) u\
dot(z) = g (z) \, $)

其中 $x in bb(R)^(n_1)$ 和 $z in bb(R)^(n_2)$ 是系统状态向量，$u in bb(R)^r \,$$(r < n_1) \,$ 是系统输入向量。即使对于这样一个简化版本，我们也都知道，除非对函数 $f (x \, z) \,$$g (z)$ 和 $B (x \, z)$ 以及对扰动 $Delta f (x \, z)$ 施加一系列严格条件，否则该问题通常不可解。

在本章余下部分，进一步考虑利用全状态反馈对时变非线性不确定 I 型系统进行镇定。与 Duan (2021g) 中一样，所考虑的不确定 I 型系统也由一个能控子系统和一个不能控子系统组成，但能控子系统由具有不确定性的单阶或多阶时变非线性时滞 FAS 建模。不能控子系统，即无强迫子系统，被假设为 GUA 稳定。

首先，表明所提出的具有全状态反馈的不确定 Type I 系统的鲁棒 GUA 镇定可以转化为时变非线性不确定时滞全驱系统的鲁棒输入到状态镇定，其控制器包含一个全状态反馈项加上一个外部输入前馈项。更具体地说，这种针对该全驱系统的特定鲁棒输入到状态镇定控制器恰好就是原不确定 Type I 系统的全状态反馈 GUA 镇定控制器。

其次，基于第一个子系统的全驱特性以及在一些非常弱假设下的输入到状态稳定性结果，为不确定 Type I 系统设计镇定控制器。控制器中的一个参数矩阵可以通过使用参数化特征结构配置技术系统地求解，并且该参数矩阵解中存在的设计自由度可以进一步用于实现一些附加的系统性能。

得益于全驱系统模型的全驱特性，所提出的用于时变非线性不确定时变时滞系统鲁棒控制的方法通常更简单，并保证 GUA 稳定性。作为特殊情况，具有部分状态反馈的 Type I 系统的鲁棒镇定问题以及一般全驱系统的鲁棒镇定问题也得到了解决。两个示例展示了所提出方法的优势。

=== 12.2.1 摄动 Type I 系统

在建立问题之前，我们作如下约定，该约定将在本章其余部分中使用。

约定 II：在以下各节以及附录中，记号

#eq0($ (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, z_k^((0 tilde.op gamma_k - 1)) |_(k = 1 tilde.op xi) \, t) $)

和

#eq0($ (x^((0 tilde.op n - 1)) \, z^((0 tilde.op m - 1)) \, t) $)

均简记为 $(dot.op)$，因为在具体情形下两者都易于区分。

另外，作为预备知识，我们引用一些基本定义 (Khalil, 2002a)。

*定义 12.1* 若连续函数 $alpha : \[ 0 \, a \) arrow.r \[ 0 \, oo \)$ 严格递增且 $cal(K)$，则称其属于类 $alpha (0) = 0$。若 $cal(K)_oo$ 且当 $a = oo$ 时 $alpha (r) arrow.r oo$，则称其属于类 $r arrow.r oo$。

*定义 12.2* 若连续函数 $beta : \[ 0 \, a \) times \[ 0 \, oo \) arrow.r \[ 0 \, oo \)$ 对于每个固定的 $cal(K L)$，映射 $s$ 关于 $beta (r \, s)$ 属于类 $cal(K)$，并且对于每个固定的 $r$，映射 $r$ 关于 $beta (r \, s)$ 递减且当 $s$ 时 $beta (r \, s) arrow.r 0$，则称其属于类 $s arrow.r oo$。

*定义 12.3* 一个非线性函数 $h (z) :$$bb(R)^n arrow.r bb(R)^m$ 被称为 $cal(K)_oo$-有界函数，如果存在一个 $cal(K)_oo$ 函数 $kappa_h (dot.op)$ 使得

#eq0($ ∥h (z)∥ lt.eq kappa_h (∥z∥) . $)

考虑以下不确定 I 型系统的镇定：

#eqn("12.16", $ {x_k^((mu_k)) |_(k = 1 tilde.op eta) = tilde(f) (dot.op) + Delta tilde(f) (dot.op) + tilde(B) (dot.op) u + tilde(h) (z_k^((0 tilde.op gamma_k - 1)) |_(k = 1 tilde.op xi))\
z_k^((gamma_k)) |_(k = 1 tilde.op xi) = tilde(g) (z_k^((0 tilde.op gamma_k - 1)) |_(k = 1 tilde.op xi) \, t) \, $)

其中

#eqn("12.17", $ Delta tilde(f) (dot.op) = mat(delim: "[", Delta tilde(f)_1 (dot.op) ; Delta tilde(f)_2 (dot.op); dots.v; Delta tilde(f)_eta (dot.op)) \, thin Delta tilde(f)_i in bb(R)^(r_i) \, $)

是系统中的非线性不确定性，并且满足以下假设：

*假设 12.7* 存在两组非负函数 $tilde(rho)_i (dot.op)$ 和 $tilde(sigma)_i (dot.op) \,$$i = 1 \, 2 \, dots.h \, eta \,$，使得非线性不确定性 $Delta tilde(f)_i (dot.op) in bb(R)^(r_i)$ 满足

#eqn("12.18", $ ∥Delta tilde(f)_i (dot.op)∥ & lt.eq & tilde(rho)_i (dot.op) ∥x_i^((0 tilde.op mu_i - 1))∥ + tilde(sigma)_i (dot.op) kappa_i (∥z_k^((0 tilde.op gamma_k - 1)) |_(k = 1 tilde.op xi)∥) \,\
 &  & med med med med med med i = 1 \, 2 \, dots.h \, eta \, $)

其中 $kappa_i (dot.op) \,$$i = 1 \, 2 \, dots.h \, eta \,$ 是一组适当选择的 $cal(K)_oo$ 函数。

非线性函数

#eqn("12.19", $ tilde(h) (dot.op) = mat(delim: "[", tilde(h)_1 (dot.op) ; tilde(h)_2 (dot.op); dots.v; tilde(h)_eta (dot.op)) \, thin tilde(h)_i in bb(R)^(r_i) \, $)

在 (12.16) 中需要满足以下假设。

*假设 12.8* $tilde(h)_i (z_k^((0 tilde.op gamma_k - 1)) |_(k = 1 tilde.op xi)) \,$$i = 1 \, 2 \, dots.h \, eta \,$ 是一系列 $cal(K)_oo$-有界函数。

基于上述描述，本章要解决的主要问题可以描述如下。

*问题 12.1* 设假设 12.3–12.8 成立。求一个形式如下的全状态反馈控制器

#eqn("12.20", $ u = tilde(alpha) (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, z_k^((0 tilde.op gamma_k - 1)) |_(k = 1 tilde.op xi) \, t) \, $)

该控制器鲁棒地 GUA 镇定不确定 I 型系统 (12.16)。

显然，不确定 I 型系统 (12.16) 的一个极其特殊的形式如下：

#eqn("12.21", $ {x^((n)) = f (dot.op) + Delta f (dot.op) + B (dot.op) u + h (z^((0 tilde.op m - 1)))\
z^((m)) = g (z^((0 tilde.op m - 1)) \, t) \, $)

此时控制器 (12.20) 变为

#eqn("12.22", $ u = alpha (x^((0 tilde.op n - 1)) \, z^((0 tilde.op m - 1)) \, t) . $)

此外，在这种情况下，假设 12.7 和 12.8 变为

*假设 12.9* 存在两个非负函数 $rho (dot.op)$,$sigma (dot.op) \,$ 使得

#eq0($ ∥Delta f (dot.op)∥ lt.eq rho (dot.op) ∥x^((0 tilde.op n - 1))∥ + sigma (dot.op) kappa (∥z^((0 tilde.op m - 1))∥) \, $)

其中 $kappa (dot.op)$ 是一个 $cal(K)_oo$ 函数。

*假设 12.10* $h (z^((0 tilde.op m - 1)))$ 是一个 $cal(K)_oo$-有界函数。

此外，问题 12.1 可归结为如下问题。

*问题 12.2* 设假设 12.5–12.10 成立。求形如 (12.22) 的全状态反馈控制器，使得不确定的 I 型系统 (12.21) 被鲁棒地 GUA 镇定。

=== 12.2.2 输入到状态稳定性

考虑系统

#eqn("12.23", $ dot(x) = f (x \, u \, t) \, $)

其中 $x in bb(R)^n$ 和 $u in bb(R)^r$ 分别为状态向量和输入向量，且输入 $u (t)$ 是对所有 $t gt.eq 0 .$ 分段连续的有界函数。$f (x \, u \, t) in bb(R)^n$ 是关于 $t$ 的分段连续函数，且关于 $x$ 和 $u .$ 局部 Lipschitz。假设无强迫系统

#eqn("12.24", $ dot(x) = f (x \, 0 \, t) \, $)

在原点 $x = 0 .$ 处具有 GUA 稳定平衡点。于是有如下定义（Khalil, 2002a）。

*定义 12.4* 称系统 (12.23) 是输入到状态稳定的，如果存在一个 $cal(K L)$ 类函数 $beta (dot.op)$ 和一个 $cal(K)$ 类函数 $gamma (dot.op)$，使得对任意初始状态 $x \( t_0 \)$ 和任意有界输入 $u (t)$，解 $x \( t \)$ 对所有 $t gt.eq t_0$ 存在，并满足

#eqn("12.25", $ ∥x (t)∥ lt.eq beta (∥x (t_0)∥ \, t - t_0) + gamma (sup_(t_0 lt.eq tau lt.eq t) ∥u (tau)∥) . $)

显然，不等式 (12.25) 保证了对任意有界输入 $u (t)$，状态 $x (t)$ 是有界的。此外，随着 $t$ 增大，状态 $x (t)$ 最终将被 $cal(K)$ 的某个 $sup_(t gt.eq t_0) ∥u (t)∥$ 类函数所界定。

如下引理给出了输入到状态稳定性的一个充分条件（Sontag, 1990）。

*引理 12.1* 若存在连续可微标量函数 $V (t \, x)$ 使得

#eqn("12.26", $ alpha_1 (∥x∥) lt.eq V (t \, x) lt.eq alpha_2 (∥x∥) \, $)

#eqn("12.27", $ frac(partial V, partial t) + frac(partial V, partial x) f (x \, u \, t) lt.eq - alpha_3 (∥x∥) + alpha_4 (∥u∥) \, $)

对所有 $x in bb(R)^n$、$u in bb(R)^r$ 和 $t gt.eq 0 \,$ 成立，其中 $alpha_i \,$$i = 1 tilde.op 4 \,$ 为 $cal(K)_oo$ 类函数，则系统 (12.23) 是输入到状态稳定的。

输入到状态稳定性概念的一个有趣应用出现在级联系统

#eqn("12.28", $ dot(x) & = f_1 (x \, z \, t) \,\
dot(z) & = f_2 (z \, t) \, $)

#eqn("12.29", $ dot(x) & = f_1 (x \, z \, t) \,\
dot(z) & = f_2 (z \, t) \, $)

的稳定性分析中，其中 $f_1 (x \, z \, t) in bb(R)^n$ 和 $f_2 (z \, t) in bb(R)^m$ 是关于 $t$ 的分段连续函数，且关于 $x$ 和 $z .$ 局部 Lipschitz。假设

#eq0($ dot(x) = f_1 (x \, 0 \, t) $)

和 (12.29) 均在各自的原点处具有 GUA 稳定平衡点。在什么条件下复合系统 (12.28)– (12.29) 的原点 $(x \, z) = (0 \, 0)$ 具有同样的性质？Khalil (2002a) 中给出的下一个引理表明，若将 $z$ 视为输入时 (12.28) 是输入到状态稳定的，则情况正是如此。

*引理 12.2* 设 $f_1 (x \, z \, t) in bb(R)^n$ 和 $f_2 (z \, t) in bb(R)^m$ 关于 $t$ 分段连续，且关于 $x$ 和 $z .$ 局部 Lipschitz。若以 $z$ 为输入的系统 (12.28) 是输入到状态稳定的，且 (12.29) 的原点是 GUA 稳定的，则级联系统 (12.28)–(12.29) 的原点是 GUA 稳定的。

=== 12.2.3 问题转化

当将控制器 (12.20) 应用于不确定 I 型系统 (12.16) 时，闭环系统为

#eqn("12.30", $ {x_k^((mu_k)) |_(k = 1 tilde.op eta) = tilde(f) (dot.op) + Delta tilde(f) (dot.op) + tilde(B) (dot.op) tilde(alpha) (dot.op) + tilde(h) (z_k^((0 tilde.op gamma_k - 1)) |_(k = 1 tilde.op xi))\
z_k^((gamma_k)) |_(k = 1 tilde.op xi) = tilde(g) (z_k^((0 tilde.op gamma_k - 1)) |_(k = 1 tilde.op xi) \, t) . $)

然后，根据引理 12.2，并结合约定 I，我们立即得到关于不确定 I 型系统 (12.16) 的鲁棒可镇定性的以下结果。

*命题 12.1* 设假设 12.3–12.8 满足。则存在形式为 (12.20) 的控制器使不确定 I 型系统 (12.16) GUA 镇定，当且仅当存在形式为 (12.20) 的控制器使 (12.16) 中的不确定多阶全驱系统关于外部输入 $z_k^((0 tilde.op gamma_k - 1)) |_(k = 1 tilde.op xi) \,$ 鲁棒输入到状态镇定。

上述命题清楚地蕴含了对应于不确定单阶全驱系统 (12.21) 的以下推论。

*推论 12.1* 设假设 12.5–12.10 满足。则存在形式为 (12.22) 的控制器使不确定 I 型系统 (12.21) GUA 镇定，当且仅当存在形式为 (12.22) 的控制器使 (12.21) 中的不确定单阶全驱系统关于外部输入 $z^((0 tilde.op m - 1))$ 鲁棒输入到状态镇定。

由于上述命题 12.1，显然可以看出，不确定 I 型系统 (12.16) 的鲁棒 GUA 镇定控制器与 (12.16) 中不确定全驱系统的鲁棒输入到状态镇定控制器相同。因此，如果以下鲁棒输入到状态镇定问题得到解决，则问题 12.1 的解立即给出。

*问题 12.3* 设假设 12.4–12.8 满足。求形式为 (12.20) 的全状态反馈控制器，使得 I 型系统 (12.16) 中的不确定多阶全驱系统鲁棒输入到状态镇定。

与此同时，我们还有对应于问题 12.3 的以下问题。

*问题 12.4* 设假设 12.6–12.10 满足。求形式为 (12.22) 的全状态反馈控制器，使得 (12.21) 中的不确定单阶全驱系统鲁棒输入到状态镇定。

*注 12.1* 在函数 $tilde(f) (dot.op)$ 和 $tilde(B) (dot.op)$ 不依赖于 $z_k^((0 tilde.op gamma_k - 1)) |_(k = 1 tilde.op xi)$ 的特殊情形下，代替全状态反馈控制器 (12.20)，可以考虑以下部分状态反馈控制器：

#eqn("12.31", $ u = tilde(alpha) (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, t) . $)

类似地，在函数 $f (dot.op)$ 和 $B (dot.op)$ 不依赖于 $z^((0 tilde.op m - 1))$ 的特殊情形下，代替全状态反馈控制器 (12.22)，可以考虑以下部分状态反馈控制器：

#eqn("12.32", $ u = alpha (x^((0 tilde.op n - 1)) \, t) . $)

这两种情形将在 12.4.1 节中处理。

== 12.3 全状态反馈鲁棒镇定

本节的目的是解决问题 12.3 和 12.4。为简便起见，我们从单阶 FAS 情形开始。

=== 12.3.1 单阶 FAS 情形

为了给出本小节的主要结果，我们首先回顾引理 11.2：对于任意 $mu > 0$，存在一组矩阵 $A_i in med bb(R)^(r times r) \, thin i = 0 \, 1 \, dots.h \, n - 1 \,$ 满足

#eqn("12.33", $ upright("Re") lambda_i (Phi (A_(0 tilde.op n - 1))) < - mu / 2 \, thin i = 1 \, 2 \, dots.h \, n r . $)

下面定义从给定矩阵 $P_L \( A_(0 tilde.op n - 1) \)$ 获得矩阵 $A_(0 tilde.op n - 1) .$ 的过程。

由引理 11.1 可知，当条件 (12.33) 对某个 $mu > 0$ 成立时，存在正定矩阵 $P eq.delta P \( A_(0 tilde.op n - 1) \)$ 满足以下李雅普诺夫不等式：

#eqn("12.34", $ Phi^(upright(T)) \( A_(0 tilde.op n - 1) \) P + P Phi \( A_(0 tilde.op n - 1) \) lt.eq - mu P . $)

将 $P \( A_(0 tilde.op n - 1) \)$ 分块为

#eqn("12.35", $ P \( A_(0 tilde.op n - 1) \) = mat(delim: "[", P_1 thin, P_2, dots.h.c, P_n) \, thin P_i in bb(R)^(n r times r) . $)

我们还可以引入以下记号，这些记号将在后文中频繁使用：

#eqn("12.36", $ P_L \( A_(0 tilde.op n - 1) \) = P \( A_(0 tilde.op n - 1) \) mat(delim: "[", 0; I_r) = P_n . $)

基于上述准备，我们现在可以给出以下结果。

*定理 12.1* 设 $A_(0 tilde.op n - 1) in bb(R)^(r times n r)$ 是满足 (12.33) 的矩阵，且假设 12.6–12.10 成立。那么，将 $z^((0 tilde.op n - 1))$ 视为系统外部输入时，鲁棒输入到状态镇定 (12.21) 中不确定 FAS 的控制律由下式给出：

#eqn("12.37", $ u = - B^(- 1) (dot.op) (f (dot.op) + (A_(0 tilde.op n - 1) + Theta) x^((0 tilde.op n - 1))) \, $)

其中

#eqn("12.38", $ Theta = frac(1, epsilon sigma_min^2 (P_L)) [sigma_max (P_L) rho (dot.op) + 1 / 2 sigma^2 (dot.op)] P_L^(upright(T)) \, $)

其中 $epsilon in (0 \, 1)$ 是任意选择的数。

将控制律 (12.37) 代入 (12.21) 中的 FAS，得到闭环系统

#eqn("12.39", $ x^((n)) = - (A_(0 tilde.op n - 1) + Theta) x^((0 tilde.op n - 1)) + Delta f (dot.op) + h (z^((0 tilde.op m - 1))) \, $)

其具有以下等价状态空间形式：

#eqn("12.40", $ dot(x)^((0 tilde.op n - 1)) = Phi \( A_(0 tilde.op n - 1) + Theta \) x^((0 tilde.op n - 1)) + mat(delim: "[", 0_(\( n - 1 \) r); Delta f (dot.op) + h (z^((0 tilde.op m - 1)))) . $)

因此，上述定理 12.1 可直接由以下技术引理得到。

*引理 12.3* 设 $A_(0 tilde.op n - 1) in bb(R)^(r times n r)$ 是满足 (12.33) 的矩阵，且假设 12.9 和 12.10 成立。那么，若 $z^((0 tilde.op m - 1))$ 由 (12.38) 给出且 $Theta$，则系统 (12.39) 或 (12.40) 是输入到状态稳定的，其中将 $epsilon in (0 \, 1)$ 视为系统外部输入。

上述引理的证明见附录。

进一步，若 $rho (dot.op) = sigma (dot.op) equiv 0$，则 $Theta = 0 \,$ 且 $Delta f (dot.op)$ 消失。因此上述引理直接给出以下推论。

*推论 12.2* 令 $A_(0 tilde.op n - 1) in bb(R)^(r times n r)$ 为满足(12.33)的矩阵，且 $h (z^((0 tilde.op m - 1)))$ 是 $cal(K)_oo$-有界函数。则以下系统

#eq0($ x^((n)) = - A_(0 tilde.op n - 1) x^((0 tilde.op n - 1)) + h (z^((0 tilde.op m - 1))) $)

是输入到状态稳定的，其中 $z^((0 tilde.op m - 1))$ 被视为系统外部输入。

进一步应用推论 12.1，我们立即得到以下结果，它给出了问题 12.2 的解决方案。

*推论 12.3* 令 $A_(0 tilde.op n - 1) in bb(R)^(r times n r)$ 为满足(12.33)的矩阵，且假设 12.5–12.10 成立。此外，令 $epsilon in (0 \, 1)$ 为任意给定的数。则控制律 (12.37)–(12.38) 鲁棒地 GUA 镇定不确定系统 (12.21)。

=== 12.3.2 多阶全驱系统情形

令 $[A_i]_(0 tilde.op mu_i - 1) in bb(R)^(r_i times r_i mu_i) \, thin i = 1 \, 2 \, dots.h \, eta \,$ 为一组给定的矩阵，满足

#eqn("12.41", $ upright("Re") lambda_j (Phi ([A_i]_(0 tilde.op mu_i - 1))) lt.eq & - mu / 2 \, thin\
j = & 1 \, 2 \, dots.h \, mu_i r_i \, thin i = 1 \, 2 \, dots.h \, eta \, $)

对某个 $mu > 0 .$ 则由引理 11.1 再次可得，存在一组正定矩阵

#eq0($ P_i eq.delta P \( [A_i]_(0 tilde.op mu_i - 1) \) \, thin i = 1 \, 2 \, dots.h \, eta \, $)

满足

#eqn("12.42", $ Phi^(upright(T)) \( [A_i]_(0 tilde.op mu_i - 1) \) & P_i + P_i Phi \( [A_i]_(0 tilde.op mu_i - 1) \) lt.eq - mu P_i \,\
 & i = 1 \, 2 \, dots.h \, eta . $)

然后，按照第 12.3.1 节给出的步骤，我们可以定义矩阵

#eq0($ P_(L i) eq.delta P_L ([A_i]_(0 tilde.op mu_i - 1)) \, thin i = 1 \, 2 \, dots.h \, eta . $)

基于所定义的矩阵 $P_(L i) \, thin i = 1 \, 2 \, dots.h \, eta$，可为 (12.16) 中的不确定多阶全驱系统设计以下控制器：

#eqn("12.43", $ {u = - tilde(B)^(- 1) (dot.op) (tilde(f) (dot.op) + u^(*)) \
u^(*) = mat(delim: "[", u_1^(*); u_2^(*); dots.v; u_eta^(*)) \, thin u_i^(*) = ([A_i]_(0 tilde.op mu_i - 1) + Theta_i) x_i^((0 tilde.op mu_i - 1)) \, $)

其中

#eqn("12.44", $ Theta_i = frac(1, epsilon sigma_min^2 (P_(L i))) [sigma_max^2 (P_(L i)) tilde(rho)_i (dot.op) + 1 / 2 tilde(sigma)_i^2 (dot.op)] P_(L i)^(upright(T)) \,\
i = 1 \, 2 \, dots.h \, eta \, $)

其中 $epsilon$ 是小于 1 的正数。

将上述控制律 (12.43) 代入 (12.16) 中的全驱系统，得到以下闭环系统：

#eqn("12.45", $ x_i^((mu_i)) = - [A_i]_(0 tilde.op mu_i - 1) x_i^((0 tilde.op mu_i - 1)) + phi.alt_i (dot.op) + tilde(h)_i (dot.op) \, thin i = 1 \, 2 \, dots.h \, eta \, $)

其中

#eq0($ phi.alt_i (dot.op) = - Theta_i x_i^((0 tilde.op mu_i - 1)) + Delta tilde(f)_i (dot.op) \, thin i = 1 \, 2 \, dots.h \, eta . $)

闭环系统 (12.45) 可以写成以下状态空间形式：

#eqn("12.46", $ dot(x)_i^((0 tilde.op mu_i - 1)) & = Phi ([A_i]_(0 tilde.op mu_i - 1)) x_i^((0 tilde.op mu_i - 1)) + mat(delim: "[", 0_(\( mu_i - 1 \) r_i); phi.alt_i (dot.op) + tilde(h)_i (dot.op)) \,\
 &  & med med med med i = 1 \, 2 \, dots.h \, eta . $)

由于 $[A_i]_(0 tilde.op mu_i - 1) in bb(R)^(r_i times r_i mu_i) \, thin i = 1 \, 2 \, dots.h \, eta \,$ 满足条件 (12.41)，存在一组正定矩阵 $P_i \, thin i = 1 \, 2 \, dots.h \, eta \,$ 满足李雅普诺夫不等式 (12.42)。则可为 (12.45) 中的每个子系统选择以下李雅普诺夫函数：

#eq0($ V_i = 1 / 2 (x_i^((0 tilde.op mu_i - 1)))^(upright(T)) P_i x_i^((0 tilde.op mu_i - 1)) \, thin i = 1 \, 2 \, dots.h \, eta . $)

按照引理 12.3 证明中的相同步骤（见附录 B），我们可以证明 (12.45) 中的每个子系统关于外部输入 $z_k^((0 tilde.op gamma_k - 1)) |_(k = 1 tilde.op xi)$ 是输入到状态稳定的。总结起来，对于具有外部输入 $z_k^((0 tilde.op gamma_k - 1)) |_(k = 1 tilde.op xi)$ 的 (12.16) 中不确定全驱系统的鲁棒输入到状态镇定，我们得到以下结果。

*定理 12.2* 设 $[A_i]_(0 tilde.op mu_i - 1) in bb(R)^(r_i times r_i mu_i) \, thin i = 1 \, 2 \, dots.h \, eta \,$ 是一组满足 (12.41) 的矩阵，且假设 12.4–12.8 成立。那么，将 $z_k^((0 tilde.op gamma_k - 1)) |_(k = 1 tilde.op xi)$ 视为

被视为系统输入，由 (12.43)–(12.44) 给出，其中 $epsilon in (0 \, 1)$ 是任意给定的数。

根据命题 12.1，由上述结果立即得到以下推论，它给出了问题 12.1 的解。

*推论 12.4* 设 $[A_i]_(0 tilde.op mu_i - 1) in bb(R)^(r_i times r_i mu_i) \, thin i = 1 \, 2 \, dots.h \, eta \,$ 是一组满足 (12.41) 的矩阵，且假设 12.3–12.8 得到满足。进一步，设 $epsilon in (0 \, 1)$ 为任意给定的数。则控制律 (12.43)–(12.44) 鲁棒地 GUA 镇定不确定 I 型系统 (12.16)。

*注 12.2* 上述设计称为解耦设计，因为在闭环系统 (12.45) 中得到了 $eta$ 个（关于内部变量的）解耦子系统。第 3 章 [另见 Duan (2021g)] 也给出了非线性 FAS 控制器的耦合设计。我们指出，上述方法也可推广到耦合设计情形，在该情形中可导出具有外部输入 $z_k^((0 tilde.op gamma_k - 1)) |_(k = 1 tilde.op xi)$ 的整体耦合闭环系统 [另见 Duan (2022e, 2023c)]。

*注 12.3* 第 2 章 [另见 Duan (2020a, 2021c, 2021d, 2021e, 2021f, 2021g)] 还引入了非仿射形式的非线性 FAS，随后将其推广到离散时间情形 (Duan, 2022f)、离散时滞系统情形 (Duan, 2022b, 2022c) 以及连续时滞系统情形 (Duan, 2023b, 2023c)。我们指出，本章提出的不确定 I 型系统中的仿射 FAS 也可以由一般的非仿射 FAS 替代，相应的鲁棒镇定问题也可类似处理。

== 12.4 扩展与简化情形

=== 12.4.1 部分状态反馈的鲁棒镇定

在本小节中，我们进一步表明，在某些特殊情形下，控制器 (12.37)–(12.38) 和 (12.43)–(12.44) 会变为部分状态反馈控制器。这里我们仅以单阶 FAS 的情形来演示这一点。

让我们限制函数 $f (dot.op)$ 和矩阵 $B (dot.op)$ 与 $z^((0 tilde.op m - 1))$ 无关，于是系统 (12.21) 变为

#eqn("12.47", $ {x^((n)) = f (x^((0 tilde.op n - 1)) \, t) + Delta f (dot.op) + B (x^((0 tilde.op n - 1)) \, t) u + h (z^((0 tilde.op m - 1)))\
z^((m)) = g (z^((0 tilde.op m - 1)) \, t) \, $)

其中矩阵 $B (x^((0 tilde.op n - 1)) \, t)$ 满足全驱假设 12.2，函数 $g (z^((0 tilde.op m - 1)) \, t)$ 和 $h (z^((0 tilde.op m - 1)))$ 仍分别满足假设 12.5 和 12.10，而关于非线性不确定性 $Delta f (dot.op)$ 的假设 12.9 变为

*假设 12.11* 存在两个非负标量函数 $rho (x^((0 tilde.op n - 1)) \, t)$ 和 $sigma (x^((0 tilde.op n - 1)) \, t)$，使得非线性不确定性 $Delta f (dot.op) in bb(R)^r$ 满足

#eqn("12.48", $ ∥Delta f (dot.op)∥ lt.eq rho (x^((0 tilde.op n - 1)) \, t) ∥x^((0 tilde.op n - 1))∥ + sigma (x^((0 tilde.op n - 1)) \, t) kappa (∥z^((0 tilde.op m - 1))∥) \, $)

其中 $kappa (dot.op)$ 是 $cal(K)_oo$ 函数。

当假设 12.9 被假设 12.11 替代时，定理 12.1 变为如下。

*定理 12.3* 设 $A_(0 tilde.op n - 1) in bb(R)^(r times n r)$ 是满足 (12.33) 的矩阵，且假设 12.2、12.10 和 12.11 成立。则一个鲁棒输入到状态镇定不确定 FAS（12.47）的控制器由下式给出，其中 $z^((0 tilde.op m - 1))$ 被视为系统外部输入：

#eqn("12.49", $ {u = - B^(- 1) (x^((0 tilde.op n - 1)) \, t) (f (x^((0 tilde.op n - 1)) \, t) + u^(*))\
u^(*) = [A_(0 tilde.op n - 1) + Theta] x^((0 tilde.op n - 1)) \, $)

其中

#eqn("12.50", $ {Theta = frac(1, epsilon sigma_min^2 (P_L)) theta.alt P_L^(upright(T)) \( A_(0 tilde.op n - 1) \)\
theta.alt = sigma_max^2 (P_L) rho (x^((0 tilde.op n - 1)) \, t) + 1 / 2 sigma^2 (x^((0 tilde.op n - 1)) \, t) \, $)

其中 $epsilon in (0 \, 1)$ 是任意给定的数。

以下结果立即由上述定理 12.3 和推论 12.1 得出：

*推论 12.5* 设 $A_(0 tilde.op n - 1) in bb(R)^(r times n r)$ 是满足 (12.33) 的矩阵，且假设 12.2、12.5、12.10 和 12.11 满足。此外，设 $epsilon in (0 \, 1)$ 是任意给定的数。则控制器 (12.49)–(12.50) 鲁棒地 GUA 镇定不确定 I 型系统 (12.47)。

为了结束本小节，我们作如下重要注。

*注 12.4* 系统 (12.47) 中的函数 $Delta f (dot.op)$ 也可以视为满足条件 (12.48) 的已知函数。在这种情况下，上述系统 (12.47) 不再是不确定的，而是确定性的。问题变为利用输出反馈对确定性 I 型系统 (12.47) 的镇定问题，其中输出变量为部分状态 $x^((0 tilde.op n - 1))$。从上述结果可以清楚看出，只要 $Delta f (dot.op)$ 满足条件 (12.48)，该镇定问题就是可解的，该条件分离出用于反馈的关于 $x^((0 tilde.op n - 1))$ 的信息。

=== 12.4.2 受扰 $B (dot.op)$ 矩阵情形

为简单和篇幅限制，这里仅考虑单阶情形，其中受扰 FAS 由下式给出

#eqn("12.51", $ x^((n)) = f (dot.op) + Delta f (dot.op) + [B (dot.op) + Delta B (dot.op)] u + h (z^(0 tilde.op m - 1)) \, $)

其中矩阵 $B (dot.op)$ 和函数 $Delta f (dot.op)$ 仍满足假设 12.6 和 12.9，函数 $h (z^(0 tilde.op m - 1))$ 满足假设 12.10。此外，$Delta B (dot.op)$ 是满足以下两个假设的受扰矩阵。

*假设 12.12* 以下条件

#eqn("12.52", $ ∥Delta B (dot.op) B^(- 1) (dot.op)∥ lt.eq c < 1 \, $)

对所有变量 $x^((0 tilde.op n - 1)) \,$$z^((0 tilde.op m - 1)) \,$ 和 $t gt.eq 0$ 成立。

*假设 12.13* 存在两个非负函数 $rho_b (dot.op)$ 和 $sigma_b (dot.op) \,$ 使得

#eq0($ ∥Delta B (dot.op)∥ lt.eq rho_b (dot.op) ∥x^((0 tilde.op n - 1))∥ + sigma_b (dot.op) kappa_b (∥z^((0 tilde.op m - 1))∥) \, $)

其中 $kappa_b (dot.op)$ 是 $cal(K)_oo$ 函数。

仍然，如第 12.3.1 节那样，令控制器具有如下形式

#eqn("12.53", $ u = - B^(- 1) (dot.op) [f (dot.op) + (A_(0 tilde.op n - 1) + frac(1, epsilon sigma_min^2 (P_L)) theta.alt P_L^(upright(T))) x^((0 tilde.op n - 1))] . $)

则闭环系统为

#eqn("12.54", $ x^((n)) & = - (A_(0 tilde.op n - 1) + frac(1, epsilon sigma_min^2 (P_L)) theta.alt P_L^(upright(med T))) x^((0 tilde.op n - 1))\
 &  & + h (z^(0 tilde.op m - 1)) + Delta f (dot.op) + Delta f_b (dot.op) \, $)

其中

#eqn("12.55", $ Delta f_b (dot.op) & = - Delta B (dot.op) B^(- 1) (dot.op) (f (dot.op) + A_(0 tilde.op n - 1) x^((0 tilde.op n - 1)))\
 &  & - frac(1, epsilon sigma_min^2 (P_L)) theta.alt Delta B (dot.op) B^(- 1) (dot.op) P_L^(upright(T)) x^((0 tilde.op n - 1)) . $)

因此可以证明

#eqn("12.56", $ ∥Delta f_b (dot.op)∥ quad lt.eq quad & ∥Delta B \( dot.op \)∥ ∥B^(- 1) \( dot.op \) (f \( dot.op \) + A_(0 tilde.op n - 1) x^(\( 0 tilde.op n - 1 \)))∥\
quad & + frac(1, epsilon sigma_min^2 \( P_L \)) theta.alt ∥Delta B \( dot.op \) B^(- 1) \( dot.op \)∥ ∥P_L^(upright(T)) x^(\( 0 tilde.op n - 1 \))∥\
quad lt.eq quad & ∥B^(- 1) (dot.op) (f (dot.op) + A_(0 tilde.op n - 1) x^((0 tilde.op n - 1)))∥\
quad & times (rho_b (dot.op) ∥x^((0 tilde.op n - 1))∥ + sigma_b (dot.op) kappa_b (∥z^((0 tilde.op m - 1))∥))\
quad & + c / epsilon frac(1, sigma_min^2 (P_L)) theta.alt ∥P_L^(upright(T)) x^((0 tilde.op n - 1))∥ . $)

现在，令 $hat(sigma) (dot.op)$ 为正标量函数，并令 $hat(kappa) (∥z^((0 tilde.op m - 1))∥)$ 为满足下式的 $cal(K)_oo$-函数

#eqn("12.57", $ quad & ∥B^(- 1) (dot.op) (f (dot.op) + A_(0 tilde.op n - 1) x^((0 tilde.op n - 1)))∥ sigma_b (dot.op) kappa_b (∥z^((0 tilde.op m - 1))∥)\
quad & + sigma (dot.op) kappa (∥z^((0 tilde.op m - 1))∥)\
lt.eq quad & hat(sigma) (dot.op) hat(kappa) (∥z^((0 tilde.op m - 1))∥) \, $)

并定义

#eqn("12.58", $ hat(rho) (dot.op) = rho (dot.op) + ∥B^(- 1) (dot.op) (f (dot.op) + A_(0 tilde.op n - 1) x^((0 tilde.op n - 1)))∥ rho_b (dot.op) . $)

那么，作为对引理 12.3 的推广，我们有如下引理。

*引理 12.4* 设 $A_(0 tilde.op n - 1) in bb(R)^(r times n r)$ 为满足 (12.33) 的矩阵，且假设 12.6–12.13 满足。则，若 $epsilon in (0 \, 1 - c)$ 且

#eqn("12.59", $ theta.alt = sigma_max^2 (P_L) hat(rho) (dot.op) + 1 / 2 hat(sigma)^2 (dot.op) \, $)

$hat(sigma) (dot.op)$ 被视为系统外部输入，则系统 (12.54) 是输入到状态稳定的，其中 $hat(rho)$ 和 $(dot.op)$ 分别由 (12.57) 和 (12.58) 给出。

上述引理的证明也在附录 B 中给出。

借助上述引理，可立即推出如下结果。

*定理 12.4* 设 $A_(0 tilde.op n - 1) in bb(R)^(r times n r)$ 为满足 (12.33) 的矩阵，且假设 12.6–12.13 满足。则，一个鲁棒地输入到状态镇定不确定 FAS (12.51) 的控制律由 (12.53) 和 (12.59) 给出，其中 $z^((0 tilde.op m - 1))$ 被视为系统外部输入，且 $epsilon in (0 \, 1 - c)$ 为任意标量。

在本小节结束之际，我们指出上述结果也可以推广到多阶 FAS 情形。

=== 12.4.3 FAS 的鲁棒控制

这里我们同样仅以单阶 FAS 的情形进行说明。

当 (12.47) 中的第二个子系统不存在时，I 型系统 (12.47) 变为如下不确定 FAS：

#eqn("12.60", $ x^((n)) = f (x^((0 tilde.op n - 1)) \, t) + Delta f (x^((0 tilde.op n - 1)) \, t) + B (x^((0 tilde.op n - 1)) \, t) u \, $)

其中矩阵 $B (x^((0 tilde.op n - 1)) \, t)$ 仍满足全驱假设 12.2，而关于非线性不确定性 $Delta f (dot.op)$ 的假设 12.11 变为

*假设 12.14* 存在非负函数 $rho (x^((0 tilde.op n - 1)) \, t)$ 使得

#eq0($ ∥Delta f (dot.op)∥ lt.eq rho (x^((0 tilde.op n - 1)) \, t) ∥x^((0 tilde.op n - 1))∥ . $)

作为定理 12.3 的直接推论，以下结果成立。

*定理 12.5* 设 $A_(0 tilde.op n - 1) in bb(R)^(r times n r)$ 是满足 (12.33) 的矩阵，且假设 12.2 和 12.11 成立。则通过将 $sigma (x^((0 tilde.op n - 1)) \, t)$ 置为零，由 (12.49)–(12.50) 给出一个鲁棒全局镇定不确定全驱系统 (12.60) 的控制器。

容易注意到，在 $rho (x^((0 tilde.op n - 1)) \, t) equiv 0 \,$ 的情形下，不确定性 $Delta f (dot.op)$ 不存在，且全驱系统 (12.60) 变为以下确定性系统：

#eqn("12.61", $ x^((n)) = f (dot.op) + B (dot.op) u \, $)

而控制器则简化为

#eqn("12.62", $ u = - B^(- 1) (dot.op) (f (dot.op) + A_(0 tilde.op n - 1) x^((0 tilde.op n - 1))) . $)

因此，控制器 (12.62) 可作为上述全驱系统 (12.61) 的控制器。这显然是 Duan (2021g) 中命题 3.1 的直接推广，也是对 Duan (2023b) 中结果的重述。同时，由推论 12.1 可知，控制律 (12.62) GUA 镇定 I 型系统 (12.11)–(12.12)。这一事实清楚地解释了 Duan (2021g) 第 4.1 节中提出的可镇定性概念。

从以上各节可以看出，我们对所提出的鲁棒镇定问题的解决方案在很大程度上依赖于满足 (12.33) 的参数矩阵 $A_(0 tilde.op n - 1)$，或满足 (12.41) 的一系列参数矩阵 $[A_i]_(0 tilde.op mu_i - 1) in bb(R)^(r_i times r_i mu_i) \, thin i = 1 \, 2 \, dots.h \, eta \,$。现在在本小节中，让我们陈述这些参数矩阵的一个现有参数化解。

从上述结果可以看出，为满足条件 (12.33)，只需选择一个满足下式的矩阵 $F$

#eqn("12.63", $ upright("Re") lambda_i (F) lt.eq - mu / 2 \, thin i = 1 \, 2 \, dots.h \, n r . $)

显然，在 $F \,$ 的选择中存在相当多的自由度（DOFs），而另一方面我们还有参数矩阵 $Z \,$，它提供 $r^2 n$ 个自由度。所有这些自由度都可以进一步用于实现系统的附加性能 [参见，例如，Duan (1992a, 1993a)]。

== 12.5 两个说明性例子

=== 12.5.1 例 1：全状态反馈

考虑以下系统：

#eqn("12.64", $ {dot.double(x) = upright("tg") theta\
dot.double(theta) = h (z) + Delta (x \, dot(x) \, dot(theta) \, z \, dot(z)) + u\
dot.double(z) = - 5 dot(z) - 6 z \, $)

其中 $x$ 和 $theta$ 是标量变量，$theta$ 满足 $lr(|theta|) < pi / 2 \,$，$u$ 是标量输入。非线性函数 $Delta (x \, dot(x) \, z \, dot(z))$ 是一个不确定性，它实际上给定为

#eq0($ Delta (dot.op) = 10^(- 2) (delta_1 dot(theta) - (delta_2 - 2 delta_1) x^2 z + 3 delta_2 dot(x) dot(z)^2) \, $)

其中 $0 lt.eq delta_1 lt.eq 2 \,$，$- 1 lt.eq delta_2 lt.eq 2 .$

按照 Duan (2021g) 中例 3.4 的处理步骤，我们可以从 (12.64) 的第一个方程得到

#eq0($ theta & = upright("arctg") \( dot.double(x) \) \,\
dot(theta) & = frac(1, 1 + dot.double(x)^2) accent(x, ⃛) \,\
dot.double(theta) & = (frac(1, 1 + dot.double(x)^2))^(""') accent(x, ⃛) + frac(1, 1 + dot.double(x)^2) x^(\( 4 \))\
 & = frac(1, 1 + dot.double(x)^2) x^(\( 4 \)) - 2 / (1 + dot.double(x)^2)^2 dot.double(x) accent(x, ⃛)^2 . $)

将上述 $dot.double(theta)$ 的表达式代入 (12.64) 的第二个方程，得到

#eq0($ x^(\( 4 \)) = 2 / (1 + dot.double(x)^2) dot.double(x) accent(x, ⃛)^2 + (1 + dot.double(x)^2) h \( z \) + (1 + dot.double(x)^2) Delta \( x \, dot(x) \, dot(theta) \, z \, dot(z) \) + (1 + dot.double(x)^2) u . $)

因此，我们可以等价地将系统 (12.64) 转换为以下不确定 I 型系统：

#eqn("12.65", $ {x^((4)) = f (dot.double(x) \, accent(x, ⃛) \, z) + Delta f (x \, z) + (1 + dot.double(x)^2) u\
dot.double(z) = - 5 dot(z) - 6 z \, $)

其中

#eq0($ f (dot.op) & = frac(2, 1 + dot.double(x)^2) dot.double(x) thin accent(x, ⃛)^2 + (1 + dot.double(x)^2) h (z) \,\
Delta f (dot.op) & = (1 + dot.double(x)^2) Delta (x \, dot(x) \, dot(theta) \, z \, dot(z)) . $)

利用命题 1.1，我们得到

#eqn("12.66", $ a_(0 tilde.op 3) = mat(delim: "[", 24 thin, 50 thin, 35 thin, 10) \, $)

这使得

#eq0($ upright("eig") [Phi (a_(0 tilde.op 3))] = {- 1 \, - 2 \, - 3 \, - 4} \, $)

其中 $upright("eig") (A)$ 表示矩阵 $A$ 的特征值集合。进一步，可以验证以下

#eq0($ P = mat(delim: "[", 195.14 quad, 206.39 quad, 69.75 quad, 7.34; 206.39 quad, 232.40 quad, 80.83 quad, 8.32; 69.75 quad, 80.83 quad, 31.28 quad, 3.13; 7.34 quad, 8.32 quad, 3.13 quad, 0.40) $)

满足李雅普诺夫不等式 (12.34)，其中 $mu = 1.8 .$ 因此，

#eqn("12.67", $ P_L^(upright(T)) (a_(0 tilde.op 3)) = [7.34 quad quad 8.32 quad quad 3.13 quad quad 0.40] . $)

进一步，注意到

#eqn("12.68", $ theta = upright("arctg") thin dot.double(x) \, med dot(theta) = frac(1, 1 + dot.double(x)^2) accent(x, ⃛) \, $)

我们有

#eq0($ Delta f \( dot.op \) & = 10^(- 2) (1 + dot.double(x)^2) (delta_1 dot(theta) - \( delta_2 - 2 delta_1 \) x^2 z + 3 delta_2 dot(x) dot(z)^2)\
 & = 10^(- 2) (1 + dot.double(x)^2) (delta_1 frac(1, 1 + dot.double(x)^2) accent(x, ⃛) - \( delta_2 - 2 delta_1 \) x^2 z + 3 delta_2 dot(x) dot(z)^2)\
 & = 10^(- 2) (1 + dot.double(x)^2) (3 delta_2 dot(x) dot(z)^2 - \( delta_2 - 2 delta_1 \) x^2 z) + 10^(- 2) delta_1 accent(x, ⃛)\
 & = 10^(- 2) mat(delim: "[", 0, 3 delta_2 (1 + dot.double(x)^2) dot(z)^2, 0, delta_1) x^(\( 0 tilde.op 3 \))\
 &  & - 10^(- 2) mat(delim: "[", \( delta_2 - 2 delta_1 \) (1 + dot.double(x)^2) x^2, 0) z^(\( 0 tilde.op 1 \)) . $)

因此，

#eq0($ ∥Delta f \( dot.op \)∥ quad lt.eq quad & 10^(- 2) ∥mat(delim: "[", 0, 3 delta_2 (1 + dot.double(x)^2) dot(z)^2, 0, delta_1)∥ ∥x^(\( 0 tilde.op 3 \))∥\
quad & + 10^(- 2) ∥mat(delim: "[", \( delta_2 - 2 delta_1 \) (1 + dot.double(x)^2) x^2, 0)∥ ∥z^(\( 0 tilde.op 1 \))∥\
quad = quad & 10^(- 2) [9 (delta_2 (1 + dot.double(x)^2) dot(z)^2)^2 + delta_1^2]^(1 / 2) ∥x^(\( 0 tilde.op 3 \))∥\
quad & + 10^(- 2) lr(|\( delta_2 - 2 delta_1 \) (1 + dot.double(x)^2) x^2|) ∥z^(\( 0 tilde.op 1 \))∥\
quad lt.eq quad & rho \( dot.double(x) \, dot(z) \) ∥x^(\( 0 tilde.op 3 \))∥ + sigma \( x \, dot.double(x) \) ∥z^(\( 0 tilde.op 1 \))∥ \,\
quad & 0 lt.eq delta_1 lt.eq 2 \, thin - 1 lt.eq delta_2 lt.eq 2 . $)

#fig("figures/fig_12_1.jpg", [图 12.1　例 12.1 的仿真结果])

其中

#eq0($ rho (dot.double(x) \, dot(z)) & = 2 times 10^(- 2) [9 (1 + dot.double(x)^2)^2 dot(z)^4 + 1]^(1 / 2) \,\
sigma (x \, dot.double(x)) & = 5 times 10^(- 2) (1 + dot.double(x)^2) x^2 . $)

因此，假设 12.9 成立，控制器可设计为

#eqn("12.69", $ {u = - frac(1, 1 + dot.double(x)^2) [f (dot.double(x) \, accent(x, ⃛) \, z) + (a_(0 tilde.op 3) + frac(1, epsilon sigma_min^2 (P_L)) theta.alt P_L^(upright(T)) \( a_(0 tilde.op 3) \)) x^((0 tilde.op 3))]\
theta.alt = sigma_max^2 (P_L) rho (dot.double(x) \, dot(z)) + 1 / 2 sigma^2 (x \, dot.double(x)) . $)

当 $epsilon = 0.96 \, med delta_1 = delta_2 = 1$，且 $h (z) = sin z$ 时，系统初始值选取为

#eq0($ mat(delim: "[", x (0); dot(x) (0); dot.double(x) (0); accent(x, ⃛) (0)) = mat(delim: "[", 1; - 1; - 2; 3) \, thin $)

#eq0($ z (0) = 1.5 upright(", ") dot(z) (0) = 2.5 \, $)

进行仿真，结果如图 12.1 所示。

据报道，对应于 $(delta_1 \, thin delta_2)$ 的以下极端选择：

#eq0($ (0 \, - 1) \, thin (2 \, 2) \, thin (2 \, - 1) \, thin (0 \, 2) \, $)

也进行了仿真，结果与图 12.1 中的结果非常相似。

=== 12.5.2 例 2：部分状态反馈

考虑以下系统，其对 Tréangle et al. (2019) 稍作修改：

#eqn("12.70", $ {dot(x)_1 = - 0.1 x_1 + x_3 + u_1 + u_2\
dot(x)_2 = - x_3 - 0.3 x_2 + 0.1 tanh x_2\
dot(x)_3 = - x_1 - 0.01 x_3 - 0.5 x_3^3 + x_2 + u_2 \, $)

其中 $x_i \,$$i = 1 \, 2 \, 3 \,$ 是状态变量，$u_i \,$$i = 1 \, 2 \,$ 是控制变量。

为推导系统的 FAS 模型，让我们重复 Duan (2023b) 中的过程。对 (12.70) 的第二个方程求微分，并将 (12.70) 的第三个方程代入所得结果，得到

#eqn("12.71", $ dot.double(x)_2 & = - dot(x)_3 - 0.3 dot(x)_2 + 0.1 \( 1 - tanh^2 x_2 \) dot(x)_2\
 & = x_1 + 0.01 x_3 + 0.5 x_3^3 - x_2 - u_2\
 &  & - 0.3 dot(x)_2 + 0.1 \( 1 - tanh^2 x_2 \) dot(x)_2 . $)

同时，由 (12.70) 的第二个方程可得

#eq0($ x_3 = - dot(x)_2 - 0.3 x_2 + 0.1 tanh x_2 . $)

将此式代入 (12.71)，得到仅用与 $dot.double(x)_2$ 和 $x_1$ 及其导数相关的项表示的 $x_2$ 的表达式。将此表达式与 (12.70) 的第一个方程结合，得到上述系统 (12.70) 的如下 FAS

#eqn("12.72", $ mat(delim: "[", dot(x)_1; dot.double(x)_2) = mat(delim: "[", f_1 (x_1 \, x_2^((0 tilde.op 1))); f_2 (x_1 \, x_2^((0 tilde.op 1)))) + B u \, $)

其中

#eqn("12.73", $ f_1 (dot.op) & = - 0.1 x_1 - 0.3 x_2 + 0.1 tanh x_2 - dot(x)_2 \,\
f_2 (dot.op) & = - (0.2 + 0.1 tanh^2 x_2) dot(x)_2 + 0.01 (- 0.3 x_2 + 0.1 tanh x_2 - dot(x)_2)\
 &  & + 0.5 (- 0.3 x_2 + 0.1 tanh x_2 - dot(x)_2)^3 + x_1 - x_2 \, $)

#eqn("12.74", $ f_1 (dot.op) & = - 0.1 x_1 - 0.3 x_2 + 0.1 tanh x_2 - dot(x)_2 \,\
f_2 (dot.op) & = - (0.2 + 0.1 tanh^2 x_2) dot(x)_2 + 0.01 (- 0.3 x_2 + 0.1 tanh x_2 - dot(x)_2)\
 &  & + 0.5 (- 0.3 x_2 + 0.1 tanh x_2 - dot(x)_2)^3 + x_1 - x_2 \, $)

以及

#eqn("12.75", $ B = mat(delim: "[", 1, 1; 0, - 1) \, thin u = mat(delim: "[", u_1; u_2) . $)

在上述 FAS (12.72) 中加入一个不确定性项和一个外系统，得到如下不确定 I 型系统：

#eqn("12.76", $ {mat(delim: "[", dot(x)_1; dot.double(x)_2) = f (dot.op) + Delta f (dot.op) + B u\
dot(z) = - z \, $)

其中

#eq0($ f (dot.op) = mat(delim: "[", f_1 (dot.op); f_2 (dot.op)) \, thin Delta f (dot.op) = mat(delim: "[", x_1; x_1^2 + x_2) z . $)

因此，我们可以取 $rho_i (dot.op) = 0 \,$$i = 1 \, 2$，以及

#eq0($ sigma_1 = lr(|x_1|) \, thin sigma_2 = lr(|x_1^2 + x_2|) . $)

将定理 12.2 应用于上述不确定 I 型系统 (12.76)，得到如下控制器

#eqn("12.77", $ {u = - B^(- 1) (mat(delim: "[", f_1 (dot.op); f_2 (dot.op)) + mat(delim: "[", u_1^(*); u_2^(*)))\
u_1^(*) = a x_1 + frac(1, 2 epsilon sigma_min^2 (P_(L 1))) sigma_1^2 P_(L 1)^(upright(T)) x_1\
u_2^(*) = a_0 x_2 + a_1 dot(x)_2 + frac(1, 2 epsilon sigma_min^2 (P_(L 2))) sigma_2^2 P_(L 2)^(upright(T)) x_2^((0 tilde.op 1)) \, $)

其中 $a_0 \,$$a_1$ 和 $a$ 为负标量。特别地，选择 $a = a_0 = a_1 = - 1$，我们可以容易地得到

#eq0($ P_1 = P_(L 1) = 1 . thin $)

进一步，取 $mu = 0.8 \,$ 我们得到

#eq0($ P_2 = mat(delim: "[", 6.9737, 3.2895; 3.2895, 6.3158) \, thin P_(L 2) = mat(delim: "[", 3.2895; 6.3158) . $)

当系统初值取为

#eq0($ x_1 (0) = 2 \, thin x_2 (0) = 1 \, thin dot(x)_2 (0) = - 3 \, thin z (0) = - 1.5 \, $)

系统的仿真得以进行，结果示于图 12.2。

#fig("figures/fig_12_2.jpg", [图 12.2　例 12.2 的仿真结果])

== 12.6 注记与参考文献

与本 chapter 密切相关的两篇参考文献是 Duan (2021g, 2023d)。I 型系统的概念在 Duan (2021g) 中提出，而一类不确定 I 型系统的鲁棒镇定在 Duan (2023d) 中进行了研究。

=== 12.6.1 对结果的评述

结果表明，Duan (2021g) 中引入的 I 型系统可以推广到一种复杂得多的系统，它由两个子系统组成，第一个是同时具有两种不确定性的时变非线性 FAS，第二个是孤立无强迫的时变非线性系统。在所提出的 I 型系统中使用了 FAS 的两种表述，即单阶 FAS 与多阶 FAS。

利用全状态反馈和部分状态反馈，有效地解决了整个系统的鲁棒镇定问题。首先证明该问题与所考虑的类型 I 系统中非线性 FAS 的鲁棒输入到状态镇定具有相同的解。然后利用级联系统的输入到状态稳定性判据以及 FAS 的全驱假设求解。因此，提出了简单的 GUA 镇定控制器。

我们强调，非线性系统的鲁棒镇定问题在状态空间方法中通常很困难，而时变非线性系统的鲁棒镇定问题则难以想象地困难。本章结果展示了所提出的 FAS 方法的巨大优势。

子全驱系统代表一类系统，其中全驱假设并非完全满足，而只是部分满足。若 FAS

在所考虑的类型 I 系统中被替换为子全驱系统，这将是一个巨大挑战。此类问题将在未来进一步研究。

=== 12.6.2 相关参考文献

动力系统的稳定性和镇定是控制系统理论中的关键问题，并在过去一个世纪中受到了极大关注。Chen and Huang (2015) 讨论了非线性控制理论及应用中的镇定与输出调节问题，并特别强调了不确定非线性控制系统的全局鲁棒镇定问题；Yang et al. (2014) 综述了具有不稳定模态的切换非线性系统镇定方面的一些进展。

关于非线性系统镇定这一整体课题的研究主要是在状态空间框架下进行的，因此，所获得的大多数结果仅给出所考虑系统的局部稳定性（例如，Mazenc & Mal-isoff, 2014; Lu et al., 2020）。具体而言，Mazenc & Malisoff (2014) 采用降阶模型方法，利用可能是非线性的反馈，证明了闭环输入时滞系统的局部渐近稳定性；Lu et al. (2020) 则在非线性参数变化框架下研究了吸引域和局部镇定问题。

非线性系统镇定问题本质上非常困难。Brockett (1983) 揭示，许多非完整和欠驱动系统不能由连续可微、时不变的状态反馈控制律镇定。Brockett (1999) 提出的具有 LTV 反馈的 LTI 系统静态输出镇定问题的挑战已得到充分认识，并激发了许多进一步研究。

在状态空间框架下，非线性系统的全局镇定通常很难实现。正如 (Li & Muldowney, 1996) 所述，与全局镇定问题相关的困难在很大程度上是由于缺乏实用工具。李雅普诺夫函数方法几乎是唯一的方法，但其应用常常受到以下事实的阻碍：在许多情况下，全局李雅普诺夫函数难以构造，而且实际上没有构造此类函数的通用方法。一般而言，在状态空间方法中，全局镇定只能对某些特殊类型的非线性系统或满足某些严格条件的系统实现，例如，下三角形式的系统 (Ma & Zhao, 2010; Karafyllis & Jiang, 2010)、不确定前馈非线性系统 (Mazenc & Malisoff, 2010; Lu et al., 2000)，以及满足适当输入到状态稳定性条件的非线性级联系统 (Jankovic et al., 1996; Sussmann & Kokotovic, 1991; Lin & Polycarpou,2003)。对于一般非线性系统，全局镇定问题在文献中已经是一个长期存在的难以解决的问题，更不用说对于更复杂的时变非线性系统了。

对于非线性系统的性能控制，通常必须设计更复杂类型的控制器，例如自适应模糊控制 (Yin et al., 2016)、

切换控制 (Li et al., 2022a)、基于观测器的控制 (Liu et al., 2023c, 2019)，以及有限时间命令滤波反步控制 (Yu et al., 2018, 2021)。

事实上，状态空间模型并非处理控制问题的最佳模型。它们便于求解状态向量（响应），却不便于求解控制向量；而毫无疑问，能够显式求解出控制向量的模型将最有利于控制器设计。幸运的是，这样一种系统模型最近已被发现，它恰好就是所谓 FAS 模型这一类，其动机强烈地来自机械工程中的物理背景。该方法的一大优势在于，对于确定性 FAS，可以很容易地设计控制器，使得所得到的线性闭环系统具有可任意配置的特征结构。在上述两个系列论文中，若干非线性控制问题已得到很好的解决，包括鲁棒控制、自适应控制、干扰抑制、最优控制和跟踪控制。与状态空间方法不同，这些采用 FAS 方法的设计中所导出的闭环系统大多在非常温和的条件下被化为全局指数稳定或一致渐近稳定。此外，FAS 方法还被推广到时变时滞的离散时间和连续时间非线性时变系统（Duan, 2022b, 2022c, 2023b, 2023c），并且已在非线性控制文献中一些长期存在的微妙问题上得到很好的检验（Duan, 2022g, 2022a, 2023a）。

开放获取 本章依据知识共享署名 4.0 国际许可协议（http://creativecommons.org/licenses/by/4.0/）的条款授权，该协议允许以任何媒介或格式使用、共享、改编、分发和复制，只要您适当注明原作者和来源，提供知识共享许可协议的链接，并说明是否进行了修改。

本章中的图像或其他第三方材料均包含在本章的知识共享许可协议范围内，除非在材料的署名行中另有说明。如果某材料未包含在本章的知识共享许可协议范围内，且您的预期使用未获法定法规许可或超出许可的使用范围，则您需要直接向版权持有人获得许可。
