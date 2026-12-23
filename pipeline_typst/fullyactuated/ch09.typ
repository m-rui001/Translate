#import "template.typ": *
#import "figures/cetz_figs.typ": *
= 第9章 鲁棒控制的高阶反步法

非线性严格反馈系统（SFS）的反步设计思想与技术确实非常精巧和巧妙。将所有层的虚拟控制器联系起来以保证所设计系统稳定性的技巧极为奇妙和卓越。幸运的是，该思想和技术可推广到二阶严格反馈系统 (6.18) 和混合阶严格反馈系统 (8.69)。具体而言，我们在 Duan (2021c) 中提出了针对具有动态不确定性的二阶和混合阶严格反馈系统的鲁棒高阶反步设计，并在 Duan (2021d) 中提出了针对具有未知参数向量的二阶和混合阶严格反馈系统的自适应高阶反步设计。

所提出的高阶反步法显然具有以下优点：

#li([1.], [#set par(first-line-indent: 0pt); 由于许多系统原本就是高阶严格反馈系统，因此高阶反步设计可直接应用，省去了将系统转换为一阶严格反馈系统的步骤。])
#v(0.2em)
#li([2.], [#set par(first-line-indent: 0pt); 典型的一阶反步设计存在“微分爆炸”问题，尤其是对于层数较多（子系统数量众多）的严格反馈系统。当高阶严格反馈系统被转换为一阶严格反馈系统时，其层数会增加数倍。应用高阶反步设计将大大减轻“微分爆炸”问题。])
#v(0.2em)

显然，高阶反步设计的提出正是源于高阶全驱系统方法。与第6章的主要结果一样，本章和下一章所产生的高阶反步技术不会在状态空间方法的框架内产生。

© The Author(s) 2026 G.-R. Duan, Fully Actuated System Approach, https://doi.org/10.1007/978-981-96-8395-6_9

== 9.1 不确定高阶严格反馈系统

=== 9.1.1 不确定二阶严格反馈系统

拉格朗日方程以及线动量与角动量定理等物理定律通常用于对物理系统建模。在此类应用中，所得到的子系统模型一般为二阶模型（Duan, 2020a, 2021a, 2021b）。基于这一事实，我们引入以下具有不确定性的二阶严格反馈非线性系统［另见 Duan (2021b)］：

#eqn("9.1", $ cases(dot.double(x)_1 = f_1 \( x_1 \, dot(x)_1 \) + Delta f_1 \( x_1 \, dot(x)_1 \) + G_1 \( x_1 \, dot(x)_1 \) x_2, dot.double(x)_2 = f_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) + Delta f_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) + G_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) x_3, quad #h(0em) quad #h(0em) quad #h(0em) dots.v, dot.double(x)_(n - 1) = f_(n - 1) \( x_(1 tilde.op n - 1)^(\( 0 tilde.op 1 \)) \) + Delta f_(n - 1) \( x_(1 tilde.op n - 1)^(\( 0 tilde.op 1 \)) \) + G_(n - 1) \( x_(1 tilde.op n - 1)^(\( 0 tilde.op 1 \)) \) x_n, dot.double(x)_n = f_n \( x_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \) + Delta f_n \( x_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \) + G_n \( x_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \) u) $)

其中 $x_i in bb(R)^r$,$i = 1 \, 2 \, dots.h \, n $ 是状态向量，$u in bb(R)^r$ 是控制输入向量，$f_i \( x_(1 tilde.op i)^(\( 0 tilde.op 1 \)) \) in bb(R)^r$,$i = 1 \, 2 \, dots.h \, n $ 是一组充分光滑的向量函数，而 $Delta f_i \( x_(1 tilde.op i)^(\( 0 tilde.op 1 \)) \) in bb(R)^r$, $i = 1 \, 2 \, dots.h \, n $ 是一组充分光滑的未知向量函数。系数矩阵 $G_i \( x_(1 tilde.op i)^(\( 0 tilde.op 1 \)) \) in bb(R)^(r times r)$, $i = 1 \, 2 \, dots.h \, n $ 是一组充分光滑的矩阵函数，满足以下全驱假设：

*假设 9.1* $det G_i \( x_(1 tilde.op i)^(\( 0 tilde.op 1 \)) \) eq.not 0 \, #h(0em) forall x_i in bb(R)^r \, #h(0em) i = 1 \, 2 \, dots.h \, n .$

在上述二阶严格反馈系统中不存在非线性不确定性的情况下，Duan (2021b) 已表明该模型可以等价地转换为 (5.1) 的形式。然而，当非线性不确定性确实存在时，在某些情况下，可能无法推导出形如 (5.2) 的等价单一全驱系统模型，换言之，所推导出的全驱系统模型可能过于保守，因为必须将过多的确定信息归入不确定项 $Delta f_i \( x_(1 tilde.op i)^(\( 0 tilde.op 1 \)) \)$，$i = 1 \, 2 \, dots.h \, n$ 中，这是由于有时难以将确定部分与不确定项分离。因此，在某些应用中，直接处理 (9.1) 中的模型集合可能更为有利，或者仅将 (9.1) 中的少数子系统转换为形如 (5.2) 的几个全驱系统模型。毕竟，当第 $x_(i + 1)$ 个子系统中的 $i$ 被视为控制变量时，(9.1) 中的所有子系统按其本身而言就是一组级联全驱子系统。

值得指出的是，上述二阶严格反馈系统 (9.1) 还具有如下伴随形式：

#eqn("9.2", $ cases(dot.double(x)_1 = f_1 \( x_1 \, dot(x)_1 \) + Delta f_1 \( x_1 \, dot(x)_1 \) + G_1 \( x_1 \, dot(x)_1 \) dot(x)_2, dot.double(x)_2 = f_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) + Delta f_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) + G_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) dot(x)_3, quad #h(0em) quad #h(0em) quad #h(0em) dots.v, dot.double(x)_(n - 1) = f_(n - 1) \( x_(1 tilde.op n - 1)^(\( 0 tilde.op 1 \)) \) + Delta f_(n - 1) \( x_(1 tilde.op n - 1)^(\( 0 tilde.op 1 \)) \) + G_(n - 1) \( x_(1 tilde.op n - 1)^(\( 0 tilde.op 1 \)) \) dot(x)_n, dot.double(x)_n = f_n \( x_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \) + Delta f_n \( x_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \) + G_n \( x_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \) u .) $)

事实上，每个子系统中的最后一项 $G_i \( x_(1 tilde.op i)^(\( 0 tilde.op 1 \)) \) dot(x)_(i + 1)$ 可以进一步推广为

#eq0($ G_(0 i) \( x_(1 tilde.op i)^(\( 0 tilde.op 1 \)) \) x_(i + 1) + G_(1 i) \( x_(1 tilde.op i)^(\( 0 tilde.op 1 \)) \) dot(x)_(i + 1) \, $)

其中 $[G_(0 i) \( x_(1 tilde.op i)^(\( 0 tilde.op 1 \)) \) quad G_(1 i) \( x_(1 tilde.op i)^(\( 0 tilde.op 1 \)) \)]$ 为满秩。

=== 9.1.2 不确定混合阶严格反馈系统

与不确定二阶严格反馈系统 (9.1) 相平行，我们引入如下具有未知非线性项的高阶（混合阶）严格反馈非线性系统：

#eqn("9.3", $ cases(x_1^(\( m_1 \)) = f_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \) + Delta f_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \) + G_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \) x_2, x_2^(\( m_2 \)) = f_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2) \) + Delta f_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2) \) + G_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2) \) x_3, quad #h(0em) quad #h(0em) quad #h(0em) dots.v, x_(n - 1)^(\( m_(n - 1) \)) = f_(n - 1) \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op n - 1) \), quad #h(0em) med med med med med med med med med med + Delta f_(n - 1) \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op n - 1) \) + G_(n - 1) \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op n - 1) \) x_n, x_n^(\( m_n \)) = f_n \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op n) \) + Delta f_n \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op n) \) + G_n \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op n) \) u) $)

其中 $m_i \, i = 1 \, 2 \, dots.h \, n $ 是一组正整数，$f_k \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op k) \)$，$Delta f_k \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op k) \) in bb(R)^r$，$k = 1 \, 2 \, dots.h \, n $ 是两组充分光滑的向量函数，$G_k \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op k) \) in bb(R)^(r times r)$，$k = 1 \, 2 \, dots.h \, n $ 是一组充分光滑的矩阵函数，满足如下全驱假设：

*假设 9.2* $det G_k \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op k) \) eq.not 0 \, #h(0em) forall x_i in bb(R)^r \, #h(0em) k = 1 \, 2 \, dots.h \, n .$

关于上述不确定混合阶严格反馈系统 (9.3) 的推导，我们作如下说明：

#li([•], [#set par(first-line-indent: 0pt); 在物理系统的建模中，我们经常使用拉格朗日方程和线性和角动量定理等物理定律。在这种情况下，所获得子系统的原始模型是二阶的。另一方面，也有一些子系统由其他物理定律建模，例如著名的哈密顿定理，所获得的原始模型是一阶的。这样的操作得到一个混合阶 SFS (9.3)，其中 $m_i \,$$i = 1 \, 2 \, dots.h \, n $ 取值为 1 或 2。])
#v(0.2em)
#li([•], [#set par(first-line-indent: 0pt); 上面已经指出，混合阶 SFS 可以通过将 (9.1) 中的某些子系统等价地转换为若干个形如 (5.2) 的 FAS 模型而从二阶 SFS 得到。同时，(9.1) 中的某些子系统也可以转换为若干个一阶方程。这两种操作都得到混合阶 SFS。])
#v(0.2em)

平行地，上述混合阶 SFS (9.3) 也有一个伴随形式，其形式如下：

#eqn("9.4", $ cases(x_1^(\( m_1 \)) = f_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \) + Delta f_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \) + G_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \) dot(x)_2, x_2^(\( m_2 \)) = f_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2) \) + Delta f_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2) \) + G_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2) \) dot(x)_3, quad #h(0em) quad #h(0em) quad #h(0em) dots.v, x_(n - 1)^(\( m_(n - 1) \)) = f_(n - 1) \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op n - 1) \), upright("              ") + Delta f_(n - 1) \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op n - 1) \) + G_(n - 1) \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op n - 1) \) dot(x)_n, x_n^(\( m_n \)) = f_n \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op n) \) + Delta f_n \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op n) \) + G_n \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op n) \) u .) $)

回顾一下，这种形式通常可以通过降低子系统的阶数转换为 (9.3) 的形式。这样做的一个附带结果是系统中的方程数量将会增加。

== 9.2 二阶 SFS 的反步法

在进行之前，为方便起见，让我们引入以下新记号：

#eq0($ A_i^(0 tilde.op m) = [A_i]_(0 tilde.op m) \, i = 1 \, 2 \, dots.h \, n \, $)

其中 $A_i \, i = 1 \, 2 \, dots.h \, n $ 是一系列适当维数的矩阵。

基于定理 5.1，在本节中我们给出二阶 SFS (9.1) 的一种直接反步设计方法，而不将系统转换为传统的一阶 SFS。为此，我们需要做一些准备。

假设 $A_i^(0 tilde.op 1) in bb(R)^(1 times 2) \, i = 1 \, 2 \, dots.h \, n $ 是一组满足

#eqn("9.5", $ upright("Re") lambda_k (Phi (A_i^(0 tilde.op 1))) lt.eq - mu / 2 \, quad k = 1 \, 2 \, $)

其中 $mu$ 是任意给定的正数，且

#eqn("9.6", $ P_i (A_i^(0 tilde.op 1)) = [P_(i F) (A_i^(0 tilde.op 1)) quad P_(i L) (A_i^(0 tilde.op 1))] in bb(R)^(2 times 2) \, $)

是矩阵不等式的正定解

#eqn("9.7", $ Phi^(upright("T")) (A_i^(0 tilde.op 1)) P_i (A_i^(0 tilde.op 1)) + P_i (A_i^(0 tilde.op 1)) Phi (A_i^(0 tilde.op 1)) lt.eq - mu P_i (A_i^(0 tilde.op 1)) \, $)

对于 $i = 1 \, 2 \, dots.h \, n $ 和某个正数 $gamma$。进一步，对于 $i = 1 \, 2 \, dots.h \, n $，定义

#eq0($ tilde(P)_i (A_i^(0 tilde.op 1)) = I_2^(zws^compose) P_i (A_i^(0 tilde.op 1)) \, $)

并记

#eq0($ tilde(P)_i^(- 1) (A_i^(0 tilde.op 1)) & = mat(delim: "[", Q_(i 1) (A_i^(0 tilde.op 1)); Q_(i 2) (A_i^(0 tilde.op 1)))\
 & = mat(delim: "[", Q_(i 1) (A_i^(0 tilde.op 1)); Q_(i F) (A_i^(0 tilde.op 1)) quad quad Q_(i L) (A_i^(0 tilde.op 1))) \, $)

其中 $Q_(i F) (A_i^(0 tilde.op 1))$ 和 $Q_(i L) (A_i^(0 tilde.op 1))$ 是两个标量，并且容易证明

#eqn("9.8", $ Q_(i L) (A_i^(0 tilde.op 1)) eq.not 0 \, quad i = 1 \, 2 \, dots.h \, n . $)

值得指出的是，上述定义的所有变量都独立于系统 (9.1)，并且都可以事先容易地获得。

=== 9.2.1 第一步

令

#eqn("9.9", $ z_1^(\( 0 tilde.op 1 \)) = x_1^(\( 0 tilde.op 1 \)) \, $)

且

#eqn("9.10", $ tilde(P)_2 (A_2^(0 tilde.op 1)) z_2^(\( 0 tilde.op 1 \)) = x_2^(\( 0 tilde.op 1 \)) - mat(delim: "[", alpha_1; 0) . $)

鉴于 $P_2 (A_2^(0 tilde.op 1))$ 的对称性质，上述式 (9.10) 可等价分解为

#eqn("9.11", $ P_(2 L)^(upright(T)) (A_2^(0 tilde.op 1)) z_2^(\( 0 tilde.op 1 \)) = x_2 - alpha_1 \, $)

以及

#eqn("9.12", $ P_(2 F)^(upright(T)) (A_2^(0 tilde.op 1)) z_2^(\( 0 tilde.op 1 \)) = dot(x)_2 . $)

因此，利用 (9.9) 和 (9.11)，(9.1) 中的第一个方程被变换为

#eqn("9.13", $ dot.double(z)_1 = hat(f)_1 \( z_1 \, dot(z)_1 \) + Delta hat(f)_1 \( z_1 \, dot(z)_1 \) + L_1 \( z_1 \, dot(z)_1 \) (P_(2 L)^(upright(T)) (A_2^(0 tilde.op 1)) z_2^(\( 0 tilde.op 1 \)) + alpha_1) \, $)

其中

#eqn("9.14", $ cases(hat(f)_1 \( z_1 \, dot(z)_1 \) = f_1 \( z_1 \, dot(z)_1 \), Delta hat(f)_1 \( z_1 \, dot(z)_1 \) = Delta f_1 \( z_1 \, dot(z)_1 \), L_1 \( z_1 \, dot(z)_1 \) = G_1 \( z_1 \, dot(z)_1 \) .) $)

如果存在一个非负标量连续函数 $rho_1 \( z_1 \, dot(z)_1 \)$ 使得

#eq0($ lr(|Delta hat(f)_1 \( z_1 \, dot(z)_1 \)|) lt.eq rho_1 \( z_1 \, dot(z)_1 \) \, $)

那么，通过将定理 5.1 应用于上述系统 (9.13)，第一个虚拟控制律可设计为

#eqn("9.15", $ cases(alpha_1 = - L_1^(- 1) \( z_1 \, dot(z)_1 \) (A_1^(0 tilde.op 1) z_1^(\( 0 tilde.op 1 \)) + alpha_1^(*)), alpha_1^(*) = hat(f) ""_1 \( z_1 \, dot(z)_1 \) + frac(1, 4 epsilon) rho_1^2 \( z_1 \, dot(z)_1 \) P_(1 L)^(upright(T)) \( A_1^(0 tilde.op 1) \) z_1^(\( 0 tilde.op 1 \)) .) $)

由该控制律得到的闭环子系统为

#eqn("9.16", $ dot.double(z)_1 + A_1^(0 tilde.op 1) z_1^(\( 0 tilde.op 1 \)) = phi.alt_1 + w_1 \, $)

其中

#eqn("9.17", $ phi.alt_1 = - frac(1, 4 epsilon) rho_1^2 \( z_1^(\( 0 tilde.op 1 \)) \) P_(1 L)^(upright(T)) \( A_1^(0 tilde.op 1) \) z_1^(\( 0 tilde.op 1 \)) + Delta hat(f)_1 \( z_1^(\( 0 tilde.op 1 \)) \) \, $)

以及

#eqn("9.18", $ w_1 = L_1 \( z_1 \, dot(z)_1 \) P_(2 L)^(upright(T)) (A_2^(0 tilde.op 1)) z_2^(\( 0 tilde.op 1 \)) . $)

=== 9.2.2 第二步

由 (9.15) 给出的虚拟控制律 $alpha_1$ 是关于 $z_1$ 和 $dot(z)_1$ 的函数，即，

#eq0($ alpha_1 = alpha_1 (z_1 \, dot(z)_1) . $)

因此，再次利用 (9.1) 中的第一个方程，我们有，

#eqn("9.19", $ dot(alpha)_1 & = frac(partial alpha_1, partial z_1) dot(z)_1 + frac(partial alpha_1, partial dot(z)_1) dot.double(z) ""_1\
 & = h_1 \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) + Delta h_1 \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) \, $)

其中

#eq0($ h_1 & = & frac(partial alpha_1, partial z_1) dot(z)_1 + frac(partial alpha_1, partial dot(z)_1) (hat(f)_1 (z_1 \, dot(z)_1) + G_1 x_2) \,\
Delta h_1 & = & frac(partial alpha_1, partial dot(z)_1) Delta hat(f)_1 (z_1 \, dot(z)_1) . $)

另一方面，由 (9.10)，我们得到，

#eqn("9.20", $ z_2^(\( 0 tilde.op 1 \)) = tilde(P)_2^(- 1) (A_2^(0 tilde.op 1)) (x_2^(\( 0 tilde.op 1 \)) - mat(delim: "[", alpha_1; 0)) \, $)

这给出

#eq0($ dot(z)_2 & = Q_22 (A_2^(0 tilde.op 1)) (x_2^(\( 0 tilde.op 1 \)) - mat(delim: "[", alpha_1; 0))\
 & = Q_(2 F) (A_2^(0 tilde.op 1)) (x_2 - alpha_1) + Q_(2 L) (A_2^(0 tilde.op 1)) dot(x)_2 . $)

进一步对上述方程取微分，并利用 (9.19) 和 (9.1) 中的第二个方程，得到

#eqn("9.21", $ dot.double(z)_2 &= Q_(2 F) (A_2^(0 tilde.op 1)) (dot(x)_2 - dot(alpha)_1) + Q_(2 L) (A_2^(0 tilde.op 1)) dot.double(x)_2\
 &= Q_(2 F) (A_2^(0 tilde.op 1)) (dot(x)_2 - h_1 \( z_1 \, dot(z)_1 \, z_2 \) - Delta h_1 \( z_1 \, dot(z)_1 \))\
 &quad + Q_(2 L) (A_2^(0 tilde.op 1)) (f_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) \
 &quad quad + Delta f_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) + G_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) x_3)\
 &= hat(f)_2 \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) + Delta hat(f) ""_2 \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) + L ""_2 \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) x_3 \, $)

其中

#eqn("9.22", $ cases(hat(f)_2 \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) = Q_(2 F) (A_2^(0 tilde.op 1)) (dot(x)_2 - h_1 \( z_1 \, dot(z)_1 \, z_2 \)) + Q_(2 L) (A_2^(0 tilde.op 1)) f_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \), Delta hat(f) ""_2 \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) = - Q_(2 F) (A_2^(0 tilde.op 1)) Delta h_1 \( z_1 \, dot(z)_1 \) + Q_(2 L) (A_2^(0 tilde.op 1)) Delta f_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \), L ""_2 \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) = Q_(2 L) (A_2^(0 tilde.op 1)) G_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) .) $)

进一步令

#eqn("9.23", $ tilde(P)_3 (A_3^(0 tilde.op 1)) z_3^(\( 0 tilde.op 1 \)) = x_3^(\( 0 tilde.op 1 \)) - mat(delim: "[", alpha_2; 0) \, $)

其可等价分解，再次考虑到 $P_3 (A_3^(0 tilde.op 1))$ 的对称性，为

#eqn("9.24", $ P_(3 L)^(upright(T)) (A_3^(0 tilde.op 1)) z_3^(\( 0 tilde.op 1 \)) = x_3 - alpha_2 \, $)

并且

#eqn("9.25", $ P_(3 F)^(upright(T)) (A_3^(0 tilde.op 1)) z_3^(\( 0 tilde.op 1 \)) = dot(x)_3 . $)

将 (9.24) 代入 (9.21) 得到

#eqn("9.26", $ dot.double(z)_2 = hat(f)_2 (z_(1 tilde.op 2)^(\( 0 tilde.op 1 \))) + Delta hat(f) ""_2 (z_(1 tilde.op 2)^(\( 0 tilde.op 1 \))) + L_2 \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) (P_(3 L)^(upright(T)) (A_3^(0 tilde.op 1)) z_3^(\( 0 tilde.op 1 \)) + alpha_2) . $)

由 (9.8) 可得 $L_2 \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) eq.not 0 \, forall z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) in bb(R)^4 .$ 如果存在连续函数 $rho_2 \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \)$ 满足

#eqn("9.27", $ lr(|Delta hat(f) ""_2 \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \)|) lt.eq rho_2 \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) \, $)

则将定理 5.1 应用于系统 (9.26) 得到系统的第二个虚拟控制律为

#eqn("9.28", $ cases(alpha_2 = - L_2^(- 1) \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) (A_2^(0 tilde.op 1) z_2^(\( 0 tilde.op 1 \)) + alpha_2^(*)) quad, alpha_2^(*) = frac(1, 4 epsilon) rho_2^2 \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) P_(2 L)^(upright(T)) \( A_2^(0 tilde.op 1) \) z_2^(\( 0 tilde.op 1 \)) thin + hat(f)_2^() \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) + v_1) $)

其中

#eqn("9.29", $ v_1 = L_1 \( z_1 \, dot(z)_1 \) P_(1 L)^(upright(T)) (A_1^(0 tilde.op 1)) z_1^(\( 0 tilde.op 1 \)) . $)

由该控制律得到的闭环子系统为

#eqn("9.30", $ dot.double(z)_2 + A_2^(0 tilde.op 1) z_2^(\( 0 tilde.op 1 \)) = phi.alt_2 + w_2 - v_1 \, $)

其中

#eqn("9.31", $ phi.alt_2 = - frac(1, 4 epsilon) rho_2^2 \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) P_(2 L)^(upright(T)) \( A_2^(0 tilde.op 1) \) z_2^(\( 0 tilde.op 1 \)) + Delta hat(f) ""_2 \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) \, $)

并且

#eqn("9.32", $ w_2 = L_2 \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) P_(3 L)^(upright(T)) (A_3^(0 tilde.op 1)) z_3^(\( 0 tilde.op 1 \)) . $)

=== 9.2.3 第三步

由 (9.28) 定义的函数 $alpha_2$ 是 $z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) $ 的函数，即

#eqn("9.33", $ alpha_2 = alpha_2 (z_1 \, dot(z)_1 \; z_2 \, dot(z)_2) . $)

与第二步类似，对上述方程求导，并进一步分离其确定部分和不确定部分，得到

#eqn("9.34", $ dot(alpha)_2 &= frac(partial alpha_2, partial z_(1 tilde.op 2)) dot(z)_(1 tilde.op 2) + frac(partial alpha_2, partial dot(z)_1) dot.double(z)_1 \
 &quad + frac(partial alpha_2, partial dot(z)_2) dot.double(z)_2\
 &= frac(partial alpha_2, partial z_(1 tilde.op 2)) dot(z)_(1 tilde.op 2) \
 &quad + frac(partial alpha_2, partial dot(z)_1) \( hat(f)_1 (z_1 \, dot(z)_1) + Delta hat(f)_1 (z_1 \, dot(z)_1) + G_1 x_2 \)\
 &quad + frac(partial alpha_2, partial dot(z)_2) (hat(f)_2 (z_(1 tilde.op 2)^(\( 0 tilde.op 1 \))) \
 &quad quad + Delta hat(f)_2 (z_(1 tilde.op 2)^(\( 0 tilde.op 1 \))) + L_2 x_3)\
 &= frac(partial alpha_2, partial z_(1 tilde.op 2)) dot(z)_(1 tilde.op 2) \
 &quad + frac(partial alpha_2, partial dot(z)_1) (hat(f)_1 (z_1 \, dot(z)_1) + G_1 x_2)\
 &quad + frac(partial alpha_2, partial dot(z)_2) (hat(f)_2 (z_(1 tilde.op 2)^(\( 0 tilde.op 1 \))) + L_2 x_3)\
 &quad + frac(partial alpha_2, partial dot(z)_1) Delta hat(f)_1 (z_1 \, dot(z)_1) \
 &quad + frac(partial alpha_2, partial dot(z)_2) Delta hat(f)_2 (z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)))\
 &= h_2 (z_(1 tilde.op 3)^((0 tilde.op 1))) + Delta h_2 (z_(1 tilde.op 3)^((0 tilde.op 1))) \, $)

其中

#eq0($ h_2 (z_(1 tilde.op 3)^((0 tilde.op 1))) & = frac(partial alpha_2, partial z_(1 tilde.op 2)) dot(z)_(1 tilde.op 2) + frac(partial alpha_2, partial dot(z)_1) (hat(f)_1 (z_1 \, dot(z)_1) + G_1 x_2)\
 &  & + frac(partial alpha_2, partial dot(z)_2) (hat(f)_2 (z_(1 tilde.op 2)^(\( 0 tilde.op 1 \))) + L_2 x_3) \,\
Delta h_2 (z_(1 tilde.op 3)^((0 tilde.op 1))) & = frac(partial alpha_2, partial dot(z)_1) Delta hat(f)_1 (z_1 \, dot(z)_1) + frac(partial alpha_2, partial dot(z)_2) Delta hat(f)_2 (z_(1 tilde.op 2)^(\( 0 tilde.op 1 \))) . $)

请注意，$Delta h_2 \( z_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \)$ 是直接与未建模项 $Delta f_1$ 和 $Delta f_2$ 相关的函数。

另一方面，由 (9.23) 可得，

#eqn("9.35", $ z_3^(\( 0 tilde.op 1 \)) = tilde(P)_3^(- 1) (A_3^(0 tilde.op 1)) (x_3^(\( 0 tilde.op 1 \)) - mat(delim: "[", alpha_2; 0)) \, $)

这给出

#eq0($ dot(z)_3 = Q_(3 F) (A_3^(0 tilde.op 1)) (x_3 - alpha_2) + Q_(3 L) (A_3^(0 tilde.op 1)) dot(x)_3 . $)

对上述方程取微分，并利用 (9.34) 和 (9.1) 中的第三个方程，得到

#eqn("9.36", $ dot.double(z)_3 = hat(f)_3 \( z_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \) + Delta hat(f)_3 \( z_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \) + L_3 \( z_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \) x_4 . $)

进一步，引入变换

#eq0($ tilde(P)_4 (A_4^(0 tilde.op 1)) z_4^(\( 0 tilde.op 1 \)) = x_4^(\( 0 tilde.op 1 \)) - mat(delim: "[", alpha_3; 0) \, $)

它可以分为

#eqn("9.37", $ P_(4 L)^(upright(T)) (A_4^(0 tilde.op 1)) z_4^((0 tilde.op 1)) & = x_4 - alpha_3 \,\
P_(4 F)^(upright(T)) (A_4^(0 tilde.op 1)) z_4^((0 tilde.op 1)) & = dot(x)_4 . $)

#eqn("9.38", $ P_(4 L)^(upright(T)) (A_4^(0 tilde.op 1)) z_4^((0 tilde.op 1)) & = x_4 - alpha_3 \,\
P_(4 F)^(upright(T)) (A_4^(0 tilde.op 1)) z_4^((0 tilde.op 1)) & = dot(x)_4 . $)

因此，由(9.37)可得，

#eqn("9.39", $ x_4 = P_(4 L)^(upright(T)) (A_4^(0 tilde.op 1)) z_4^((0 tilde.op 1)) + alpha_3 . $)

将其代入(9.36)，得到

#eqn("9.40", $ dot.double(z)_3 = hat(f)_3 \( z_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \) + Delta hat(f)_3 \( z_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \) + L_3 \( z_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \) (P_(4 L)^(upright(T)) (A_4^(0 tilde.op 1)) z_4^(\( 0 tilde.op 1 \)) + alpha_3) . $)

假设存在一个非负连续函数 $rho_3 \( z_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \)$ 满足

#eqn("9.41", $ lr(|Delta hat(f) ""_3 \( z_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \)|) lt.eq rho_3 \( z_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \) \, $)

那么，通过将定理 5.1 应用于系统(9.40)，系统的第三个虚拟控制律可以设计为

#eqn("9.42", $ cases(alpha_3 = - L_3^(- 1) \( z_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \) (A_3^(0 tilde.op 1) z_3^(\( 0 tilde.op 1 \)) + alpha_3^(*)), alpha_3^(*) = frac(1, 4 epsilon) rho_3^2 \( x_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \) P_(3 L)^(upright(T)) \( A_3^(0 tilde.op 1) \) z_3^(\( 0 tilde.op 1 \)) + hat(f)_3^() (x_(1 tilde.op 3)^(\( 0 tilde.op 1 \))) + v_2) $)

其中

#eqn("9.43", $ v_2 = L_2 \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) P_(2 L)^(upright(T)) (A_2^(0 tilde.op 1)) z_2^(\( 0 tilde.op 1 \)) . $)

由该控制律得到的闭环子系统为

#eqn("9.44", $ dot.double(z)_3 + A_3^(0 tilde.op 1) z_3^(\( 0 tilde.op 1 \)) = phi.alt_3 + w_3 - v_2 \, $)

其中

#eqn("9.45", $ phi.alt_3 = - frac(1, 4 epsilon) rho_3^2 \( z_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \) P_(3 L)^(upright(T)) \( A_3^(0 tilde.op 1) \) z_3^(\( 0 tilde.op 1 \)) + Delta hat(f)_3 \( z_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \) \, $)

以及

#eqn("9.46", $ w_3 = L_3 \( z_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \) P_(4 L)^(upright(T)) (A_4^(0 tilde.op 1)) z_4^(\( 0 tilde.op 1 \)) . $)

=== 9.2.4 第 $n$ 步

继续上述过程，并假设 $alpha_(n - 1)$、$dot(alpha)_(n - 1)$、$h_(n - 1) \( z_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \)$ 和 $Delta h_(n - 1) \( z_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \)$ 的表达式均已得到。那么，类似于前面的处理，我们可以得到

#eqn("9.47", $ dot.double(z)_n = hat(f)_n \( z_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \) + Delta hat(f) ""_n \( z_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \) + L_n \( z_(1 tilde.op n - 1)^(\( 0 tilde.op 1 \)) \) u . $)

假设存在连续函数 $rho_i \( z_(1 tilde.op i)^(\( 0 tilde.op 1 \)) \) \, #h(0em) i = 1 \, 2 \, dots.h \, n $ 满足

#eqn("9.48", $ lr(|Delta hat(f) ""_i \( z_(1 tilde.op i)^(\( 0 tilde.op 1 \)) \)|) lt.eq rho_i \( z_(1 tilde.op i)^(\( 0 tilde.op 1 \)) \) \, #h(0em) i = 1 \, 2 \, dots.h \, n \, $)

那么，通过将定理 5.1 应用于系统(9.47)，系统(9.1)的控制律最终可以设计为

#eqn("9.49", $ cases(u = - L_n^(- 1) \( z_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \) (A_n^(0 tilde.op 1) z_n^(\( 0 tilde.op 1 \)) + u^(*)), u^(*) = frac(1, 4 epsilon) rho_n^2 \( z_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \) P_(n L)^(upright(T)) \( A_n^(0 tilde.op 1) \) z_n^(\( 0 tilde.op 1 \)) + hat(f)_n (z_(1 tilde.op n)^(\( 0 tilde.op 1 \))) + v_(n - 1)) $)

其中

#eqn("9.50", $ v_(n - 1) = L_(n - 1) \( z_(1 tilde.op n - 1)^(\( 0 tilde.op 1 \)) \) P_(n - 1 \, L)^(upright(T)) (A_(n - 1)^(0 tilde.op 1)) z_(n - 1)^(\( 0 tilde.op 1 \)) . $)

由该控制律得到的最后一个闭环子系统为

#eqn("9.51", $ dot.double(z)_n + A_n^(0 tilde.op 1) z_n^(\( 0 tilde.op 1 \)) = phi.alt_n - v_(n - 1) \, $)

其中

#eqn("9.52", $ phi.alt_n = - frac(1, 4 epsilon) rho_n^2 \( z_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \) P_(n L)^(upright(T)) \( A_n^(0 tilde.op 1) \) z_n^(\( 0 tilde.op 1 \)) + Delta hat(f) ""_n \( z_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \) . $)

=== 9.2.5 结论

上述过程定义了 $x_(1 tilde.op n)^((0 tilde.op 1))$ 与 $z_(1 tilde.op n)^((0 tilde.op 1))$ 之间的一个变换如下：

#eqn("9.53", $ cases(z_1^(\( 0 tilde.op 1 \)) = x_1^(\( 0 tilde.op 1 \)), tilde(P)_i (A_i^(0 tilde.op 1)) z_i^(\( 0 tilde.op 1 \)) = x_i^(\( 0 tilde.op 1 \)) - mat(delim: "[", alpha_(i - 1) \( x_(1 tilde.op i - 1) \); 0), #h(2em) #h(2em) #h(2em) #h(2em) #h(2em) i = 2 \, 3 \, dots.h \, n .) $)

为了证明上述控制律 (9.49) 镇定系统 (9.1)，我们定义如下李雅普诺夫函数：

#eqn("9.54", $ V = sum_(i = 1)^n V_i \, $)

其中

#eqn("9.55", $ V_i = (z_i^((0 tilde.op 1)))^(upright(T)) P_i \( A_i^(0 tilde.op 1) \) z_i^((0 tilde.op 1)) \, #h(0em) i = 1 \, 2 \, dots.h \, n . $)

按照定理 5.1 的证明，容易得到

#eqn("9.56", $ cases(dot(V)_1 lt.eq - mu V_1 + epsilon + 2 (z_1^((0 tilde.op 1)))^(upright(T)) P_(1 L)^() \( A_1^(0 tilde.op 1) \) w_1, dot(V)_2 lt.eq - mu V_2 + epsilon + 2 (z_2^((0 tilde.op 1)))^(upright(T)) P_(2 L)^() \( A_2^(0 tilde.op 1) \) (w_2 - v_1), upright("    ") dots.v quad, dot(V)_(n - 1) lt.eq - mu V_(n - 1) + epsilon + 2 (z_(n - 1)^((0 tilde.op 1)))^(upright(T)) P_(n - 1 \, L)^() \( A_(n - 1)^(0 tilde.op 1) \) (w_(n - 1) - v_(n - 2)), dot(V)_n lt.eq - mu V_n + epsilon + 2 (z_n^((0 tilde.op 1)))^(upright(T)) P_(n L)^() \( A_(n - 1)^(0 tilde.op 1) \) (- v_(n - 1)) .) $)

鉴于

#eqn("9.57", $ cases(v_i = L_i (z_i^(\( 0 tilde.op 1 \))) P_(i L)^(upright(T)) (A_i^(0 tilde.op 1)) z_i^(\( 0 tilde.op 1 \)) quad, w_i = L_i (z_i^(\( 0 tilde.op 1 \))) P_(i + 1 \, L)^(upright(T)) (A_(i + 1)^(0 tilde.op 1)) z_(i + 1)^(\( 0 tilde.op 1 \)) \, i = 1 \, 2 \, dots.h \, n - 1) $)

我们有

#eqn("9.58", $ &  & (z_i^((0 tilde.op 1)))^(upright(T)) P_(i L) \( A_i^((0 tilde.op 1)) \) w_i\
 & = (z_i^((0 tilde.op 1)))^(upright(T)) P_(i L) \( A_i^((0 tilde.op 1)) \) L_i (z_i^(\( 0 tilde.op 1 \))) P_(i + 1 \, L)^(upright(T)) (A_(i + 1)^(0 tilde.op 1)) z_(i + 1)^(\( 0 tilde.op 1 \))\
 & = (z_(i + 1)^(\( 0 tilde.op 1 \)))^(upright(T)) P_(i + 1 \, L) (A_(i + 1)^(0 tilde.op 1)) L_i (z_i^(\( 0 tilde.op 1 \))) P_(i L)^(upright(T)) \( A_i^((0 tilde.op 1)) \) z_i^((0 tilde.op 1))\
 & = (z_(i + 1)^((0 tilde.op 1)))^(upright(T)) P_(i + 1 \, L) \( A_(i + 1)^((0 tilde.op 1)) \) v_i \,\
 &  & #h(2em) #h(2em) #h(2em) #h(2em) i = 1 \, 2 \, dots.h \, n - 1 . $)

将 (9.56) 中的方程逐项相加，并利用 (9.58) 中的关系，得到

#eqn("9.59", $ dot(V) lt.eq - mu V + n epsilon . $)

上述过程清楚地证明了以下结果。

*定理 9.1* 假设假设 9.1 成立。设 $mu$ 和 $epsilon$ 为任意给定的两个正数，$A_i^(0 tilde.op 1) \,$$P_i \( A_i^((0 tilde.op 1)) \)$ 和 $P_(i L) \( A_i^((0 tilde.op 1)) \) \, i = 1 \, 2 \, dots.h \, n - 1 $ 为如上所述的三组矩阵。假设存在一组非负连续标量函数 $rho_i \( x_(1 tilde.op i)^(\( 0 tilde.op 1 \)) \) \, #h(0em) i = 1 \, 2 \, dots.h \, n $ 满足 (9.48)。那么，对于不确定二阶严格反馈系统 (9.1)，控制器 (9.49) 保证变换后的状态 $z_(1 tilde.op n)^((0 tilde.op 1))$ 收敛到如下椭球：

#eq0($ {z_(1 tilde.op n)^((0 tilde.op 1)) |sum_(i = 1)^n [(z_i^((0 tilde.op 1)))^(upright(T)) P_i \( A_i^((0 tilde.op 1)) \) z_i^((0 tilde.op 1))] lt.eq frac(n epsilon, mu)} . $)

由上述定理可知，每个子系统的状态 $z_i^((0 tilde.op 1))$, $i = 1 \, 2 \, dots.h \, n $ 最终收敛到如下以原点为中心的椭球：

#eq0($ Theta_i^(mu \, epsilon) \( 0 \) = {z_i^((0 tilde.op 1)) |(z_i^((0 tilde.op 1)))^(upright(T)) P_i \( A_i^((0 tilde.op 1)) \) z_i^((0 tilde.op 1)) lt.eq frac(n epsilon, mu)} \, $)

这意味着原系统的状态 $x_1^((0 tilde.op 1))$ 也收敛到如下以原点为中心的椭球：

#eq0($ Theta_1^(mu \, epsilon) \( 0 \) = {x_1^((0 tilde.op 1)) |(x_1^((0 tilde.op 1)))^(upright(T)) P_1 \( A_1^((0 tilde.op 1)) \) x_1^((0 tilde.op 1)) lt.eq frac(n epsilon, mu)} . $)

*注 9.1* 上述提出的二阶反步法可以很容易地修改以适用于另一种伴随严格反馈系统 (9.2)。事实上，对于严格反馈系统 (9.2)，我们只需取 $tilde(P)_i (A_i^(0 tilde.op 1)) = P_i (A_i^(0 tilde.op 1)) \, quad i = 1 \, 2 \, dots.h \, n $，在这种情况下，我们在理论上也有 $Q_(i L) (A_i^(0 tilde.op 1)) eq.not 0 \, quad i = 1 \, 2 \, dots.h \, n $，这保证了 $L_i (z_(1 tilde.op i)^((0 tilde.op 1))) eq.not 0 \, quad i = 1 \, 2 \, dots.h \, n .$

== 9.3 混合阶严格反馈系统的反步法

与第 9.2 节类似，在本节中，我们同样基于定理 5.1，给出高阶严格反馈系统 (9.3) 的一种直接反步设计方法，而无需将其转化为传统的一阶严格反馈系统。与二阶情形平行，我们也作如下准备。

假设 $A_i^(0 tilde.op m_i - 1) in bb(R)^(1 times m_i) \, i = 1 \, 2 \, dots.h \, n $ 是一组满足

#eqn("9.60", $ upright("Re") lambda_k (Phi (A_i^(0 tilde.op m_i - 1))) lt.eq - mu / 2 \, quad k = 1 \, 2 . . . \, m_i \, $)

的矩阵，其中 $mu$ 是任意给定的正数，$P_i (A_i^(0 tilde.op m_i - 1))$ 是李雅普诺夫不等式

#eqn("9.61", $ Phi^(upright("T")) (A_i^(0 tilde.op m_i - 1)) P_i (A_i^(0 tilde.op m_i - 1)) + P_i (A_i^(0 tilde.op m_i - 1)) Phi (A_i^(0 tilde.op m_i - 1)) lt.eq - mu P_i (A_i^(0 tilde.op m_i - 1)) \, $)

的正定解，其中 $i = 1 \, 2 \, dots.h \, n $ 且 $mu .$ 为某个正数。令

#eq0($ P_i (A_i^(0 tilde.op m_i - 1)) = [P_(i F) (A_i^(0 tilde.op m_i - 1)) quad dots.h.c quad P_(i L) (A_i^(0 tilde.op m_i - 1))] in bb(R)^(m_i times m_i) \, $)

其中 $P_(i F) (A_i^(0 tilde.op m_i - 1))$ 和 $P_(i L) (A_i^(0 tilde.op m_i - 1))$ 分别是 $P_i (A_i^(0 tilde.op m_i - 1))$ 的第一列和最后一列。

进一步，定义

#eq0($ tilde(P)_i (A_i^(0 tilde.op m_i - 1)) = I_(m_i)^(zws^compose) P_i (A_i^(0 tilde.op m_i - 1)) \, $)

并记

#eq0($ tilde(P)_i^(- 1) (A_i^(0 tilde.op m_i - 1)) & = mat(delim: "[", Q_(i 1) (A_i^(0 tilde.op m_i - 1)); Q_(i 2) (A_i^(0 tilde.op m_i - 1)))\
 & = mat(delim: "[", Q_(i 1) (A_i^(0 tilde.op m_i - 1)); Q_(i F) (A_i^(0 tilde.op m_i - 1)) quad Q_(i M) (A_i^(0 tilde.op m_i - 1)) quad Q_(i L) (A_i^(0 tilde.op m_i - 1))) \, $)

其中 $Q_(i F) (A_i^(0 tilde.op m_i - 1))$ 和 $Q_(i L) (A_i^(0 tilde.op m_i - 1))$ 是两个标量。注意 $P_i (A_i^(0 tilde.op m_i - 1))$ 不是唯一的，可以找到适当的矩阵 $P_i (A_i^(0 tilde.op m_i - 1))$ 使得

#eqn("9.62", $ Q_(i L) (A_i^(0 tilde.op m_i - 1)) eq.not 0 \, quad i = 1 \, 2 \, dots.h \, n . $)

为简便起见，本节仅给出基本思想。

=== 9.3.1 第一步

令

#eqn("9.63", $ z_1^(\( 0 tilde.op m_1 - 1 \)) = x_1^(\( 0 tilde.op m_1 - 1 \)) \, $)

以及

#eqn("9.64", $ tilde(P)_2 z_2^(\( 0 tilde.op m_2 - 1 \)) = x_2^(\( 0 tilde.op m_2 - 1 \)) - mat(delim: "[", alpha_1; 0_(m_2 - 1)) \, $)

鉴于 $P_2 (A_2^(0 tilde.op m_2 - 1))$ 的对称性质，这意味着

#eqn("9.65", $ P_(2 L)^(upright(T)) (A_2^(0 tilde.op m_2 - 1)) z_2^(\( 0 tilde.op m_2 - 1 \)) = x_2 - alpha_1 . $)

因此 (9.3) 中的第一个方程可以转化为

#eqn("9.66", $ z_1^(\( m_1 \)) & = hat(f)_1 \( z_1^(\( 0 tilde.op m_1 - 1 \)) \) + Delta hat(f)_1 \( z_1^(\( 0 tilde.op m_1 - 1 \)) \)\
 &  & + L_1 \( z_1^(\( 0 tilde.op m_1 - 1 \)) \) (P_(2 L)^(upright(T)) (A_2^(0 tilde.op m_2 - 1)) z_2^(\( 0 tilde.op m_2 - 1 \)) + alpha_1) \, $)

其中

#eqn("9.67", $ cases(hat(f)_1 \( z_1^(\( 0 tilde.op m_1 - 1 \)) \) = f_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \), Delta hat(f)_1 \( z_1^(\( 0 tilde.op m_1 - 1 \)) \) = Delta f_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \), L_1 \( z_1^(\( 0 tilde.op m_1 - 1 \)) \) = G_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \) .) $)

假设存在一个非负连续标量函数 $rho_1 \( z_1^(\( 0 tilde.op m_1 - 1 \)) \)$ 满足

#eq0($ lr(|Delta hat(f)_1 \( z_1^(\( 0 tilde.op m_1 - 1 \)) \)|) lt.eq rho_1 \( z_1^(\( 0 tilde.op m_1 - 1 \)) \) \, $)

将定理 5.1 应用于系统 (9.66)，得到第一个虚拟控制律为

#eqn("9.68", $ cases(alpha_1 = - L_1^(- 1) \( z_1^(\( 0 tilde.op m_1 - 1 \)) \) (A_1^(0 tilde.op m_1 - 1) z_1^(\( 0 tilde.op m_1 - 1 \)) + alpha_1^(*)), alpha_1^(*) = frac(1, 4 epsilon) rho_1^2 \( z_1^(\( 0 tilde.op m_1 - 1 \)) \) P_(1 L)^(upright(T)) \( A_1^(0 tilde.op m_1 - 1) \) z_1^(\( 0 tilde.op m_1 - 1 \)) + hat(f) ""_1 \( z_1^(\( 0 tilde.op m_1 - 1 \)) \) .) $)

由该控制律得到的闭环子系统为

#eqn("9.69", $ z_1^(\( m_1 \)) + A_1^(0 tilde.op m_1 - 1) z_1^(\( 0 tilde.op m_1 - 1 \)) = phi.alt_1 + w_1 \, $)

其中

#eqn("9.70", $ phi.alt_1 = - frac(1, 4 epsilon) rho_1^2 \( z_1^(\( 0 tilde.op m_1 - 1 \)) \) P_(1 L)^(upright(T)) \( A_1^(0 tilde.op m_1 - 1) \) z_1^(\( 0 tilde.op m_1 - 1 \)) + Delta hat(f)_1 \( z_1^(\( 0 tilde.op m_1 - 1 \)) \) \, $)

以及

#eqn("9.71", $ w_1 = L_1 \( z_1^(\( 0 tilde.op m_1 - 1 \)) \) P_(2 L)^(upright(T)) (A_2^(0 tilde.op m_2 - 1)) z_2^(\( 0 tilde.op m_2 - 1 \)) . $)

=== 9.3.2 第二步

由 (9.68) 给出的虚拟控制律 $alpha_1$ 是关于 $z_1^(\( 0 tilde.op m_1 - 1 \))$ 的函数，即，

#eq0($ alpha_1 = alpha_1 (z_1^(\( 0 tilde.op m_1 - 1 \))) . $)

求微分，可得

#eqn("9.72", $ dot(alpha)_1 &= frac(partial alpha_1, partial z_1^(\( 0 tilde.op m_1 - 2 \))) z_1^(\( 1 tilde.op m_1 - 1 \)) + frac(partial alpha_1, partial z_1^((m_1 - 1))) z_1^((m_1))\
 &= frac(partial alpha_1, partial z_1^(\( 0 tilde.op m_1 - 2 \))) z_1^(\( 1 tilde.op m_1 - 1 \)) \
 &quad + frac(partial alpha_1, partial z_1^((m_1 - 1))) (hat(f)_1 \( z_1^(\( 0 tilde.op m_1 - 1 \)) \) + Delta hat(f)_1 (z_1^(\( 0 tilde.op m_1 - 1 \))))\
 &quad + frac(partial alpha_1, partial z_1^((m_1 - 1))) L_1 (z_1^(\( 0 tilde.op m_1 - 1 \))) \
 &quad quad times (P_(2 L)^(upright(T)) (A_2^(0 tilde.op m_2 - 1)) z_2^((0 tilde.op m_2 - 1)) + alpha_1)\
 &= h_1 (z_i^(\( 0 tilde.op m_i - 1 \)) |""_(i = 1 tilde.op 2)) + Delta h_1 (z_i^(\( 0 tilde.op m_i - 1 \)) |""_(i = 1 tilde.op 2)) \, $)

其中

#eq0($ h_1 (z_i^(\( 0 tilde.op m_i - 1 \)) |""_(i = 1 tilde.op 2)) & = frac(partial alpha_1, partial z_1^(\( 0 tilde.op m_1 - 2 \))) z_1^(\( 1 tilde.op m_1 - 1 \)) + frac(partial alpha_1, partial z_1^(\( m_1 - 1 \))) hat(f)_1 (z_1^(\( 0 tilde.op m_1 - 1 \)))\
 &  & + frac(partial alpha_1, partial z_1^(\( m_1 - 1 \))) L_1 (z_1^(\( 0 tilde.op m_1 - 1 \)))\
 &  & (P_(2 L)^(upright(T)) (A_2^(0 tilde.op m_2 - 1)) z_2^((0 tilde.op m_2 - 1)) + alpha_1) \,\
Delta h_1 (z_i^(\( 0 tilde.op m_i - 1 \)) |""_(i = 1 tilde.op 2)) & = frac(partial alpha_1, partial z_1^(\( m_1 - 1 \))) Delta hat(f)_1 (z_1^(\( 0 tilde.op m_1 - 1 \))) . $)

请注意，$h_1 \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2) \)$ 是已知函数，而 $Delta h_1 \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2) \)$ 与系统不确定性有关。

另一方面，由(9.64)可得，

#eqn("9.73", $ z_2^(\( 0 tilde.op m_2 - 1 \)) = tilde(P)_2^(- 1) (A_2^(0 tilde.op m_2 - 1)) (x_2^(\( 0 tilde.op m_2 - 1 \)) - mat(delim: "[", alpha_1; 0)) \, $)

得到

#eq0($ z_2^(\( m_2 - 1 \)) & = Q_22 (A_2^(0 tilde.op m_2 - 1)) (x_2^(\( 0 tilde.op m_2 - 1 \)) - mat(delim: "[", alpha_1; 0))\
 & = Q_(2 F) (A_2^(0 tilde.op m_2 - 1)) (x_2 - alpha_1)\
 &  & + Q_(2 M) (A_2^(0 tilde.op m_2 - 1)) x_2^(\( 1 tilde.op m_2 - 2 \)) + Q_(2 L) (A_2^(0 tilde.op m_2 - 1)) x_2^(\( m_2 - 1 \)) . $)

对上述方程求微分，并利用(9.72)和(9.3)中的第二个方程，得到

#eqn("9.74", $ z_2^(\( m_2 \)) & = Q_(2 F) (A_2^(0 tilde.op 1)) (dot(x)_2 - dot(alpha)_1) + Q_(2 M) (A_2^(0 tilde.op 1)) dot(x)_2^(\( 1 tilde.op m_2 - 2 \)) + Q_(2 L) (A_2^(0 tilde.op 1)) x_2^(\( m_2 \))\
 & = hat(f)_2 \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2) \) + Delta hat(f) ""_2 \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2) \)\
 &  & + L ""_2 \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2) \) x_3 . $)

进一步令

#eqn("9.75", $ tilde(P)_3 (A_3^(0 tilde.op m_3 - 1)) z_3^(\( 0 tilde.op m_3 - 1 \)) = x_3^(\( 0 tilde.op m_3 - 1 \)) - mat(delim: "[", alpha_2; 0) \, $)

鉴于 $P_3 (A_3^(0 tilde.op m_3 - 1))$ 的对称性质，这意味着

#eqn("9.76", $ P_(3 L)^(upright(T)) (A_3^(0 tilde.op m_3 - 1)) z_3^(\( 0 tilde.op m_3 - 1 \)) = x_3 - alpha_2 . $)

将(9.76)代入(9.74)可得

#eqn("9.77", $ z_2^(\( m_2 \)) &= hat(f)_2 (z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2)) + Delta hat(f) ""_2 (z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2))\
 &quad + L_2 \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2) \) \
 &quad quad times (P_(3 L)^(upright(T)) (A_3^(0 tilde.op m_3 - 1)) z_3^(\( 0 tilde.op m_3 - 1 \)) + alpha_2) . $)

假设存在连续函数 $rho_2 \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2) \)$ 满足

#eqn("9.78", $ lr(|Delta hat(f) ""_2 \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2) \)|) lt.eq rho_2 \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2) \) \, $)

将定理5.1应用于系统(9.77)，得到系统的第二个虚拟控制律为

#eqn("9.79", $ cases(alpha_2 = - L_2^(- 1) \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2) \) (A_2^(0 tilde.op m_2 - 1) z_2^(\( 0 tilde.op m_2 - 1 \)) + alpha_2^(*)) quad, alpha_2^(*) = frac(1, 4 epsilon) rho_2^2 \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2) \) P_(2 L)^(upright(T)) \( A_2^(0 tilde.op m_2 - 1) \) z_2^(\( 0 tilde.op m_2 - 1 \)) + hat(f)_2 \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2) \) + v_1) $)

其中

#eqn("9.80", $ v_1 = L_1 \( z_1^(\( 0 tilde.op m_1 - 1 \)) \) P_(1 L)^(upright(T)) (A_1^(0 tilde.op m_1 - 1)) z_1^(\( 0 tilde.op m_1 - 1 \)) . $)

该控制律得到的闭环子系统为

#eqn("9.81", $ z_2^(\( m_2 \)) + A_2^(0 tilde.op m_2 - 1) z_2^(\( 0 tilde.op m_2 - 1 \)) = phi.alt_2 + w_2 - v_1 \, $)

其中

#eqn("9.82", $ phi.alt_2 = - frac(1, 4 epsilon) rho_2^2 \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2) \) P_(2 L)^(upright(T)) \( A_2^(0 tilde.op m_2 - 1) \) z_2^(\( 0 tilde.op m_2 - 1 \)) + Delta hat(f) ""_2 \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2) \) \, $)

以及

#eqn("9.83", $ w_2 = L_2 \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2) \) P_(3 L)^(upright(T)) (A_3^(0 tilde.op m_3 - 1)) z_3^(\( 0 tilde.op m_3 - 1 \)) . $)

=== 9.3.3 第 $n$ 步

假设 $alpha_(n - 1)$、$dot(alpha)_(n - 1)$、$h_(n - 1) \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op n) \)$ 和 $triangle.stroked.t h_(n - 1) \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op n) \)$ 的表达式均已在第 $(n - 1)$ 步得到。与前文推导类似，可得

#eqn("9.84", $ z_n^(\( m_n \)) = hat(f)_n \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op n) \) + Delta hat(f) ""_n \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op n) \) + L_n \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op n) \) u . $)

假设存在一组非负连续标量函数 $rho_k \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op k) \) \, #h(0em) k = 1 \, 2 \, dots.h \, n $ 满足

#eqn("9.85", $ lr(|Delta hat(f) ""_k \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op k) \)|) lt.eq rho_k \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op k) \) \, #h(0em) k = 1 \, 2 \, dots.h \, n . $)

然后，通过将定理 5.1 应用于系统 (9.84)，系统 (9.3) 的控制律最终可设计为

#eqn("9.86", $ cases(u = - L_n^(- 1) \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op n) \) (A_n^(0 tilde.op m_n - 1) z_n^(\( 0 tilde.op m_n - 1 \)) + u^(*)), u^(*) = frac(1, 4 epsilon) rho_n^2 \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op n) \) P_(n L)^(upright(T)) \( A_n^(0 tilde.op m_n - 1) \) z_n^(\( 0 tilde.op m_n - 1 \)), upright("               ") + hat(f)_n (z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op n)) + v_(n - 1)) $)

其中

#eqn("9.87", $ v_(n - 1) = L_(n - 1) \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op n - 1) \) P_(n - 1 \, L)^(upright(T)) (A_(n - 1)^(0 tilde.op m_(n - 1) - 1)) z_(n - 1)^(\( 0 tilde.op m_(n - 1) - 1 \)) . $)

由该控制律得到的最后一个闭环子系统为

#eqn("9.88", $ z_n^(\( m_n \)) + A_n^(0 tilde.op m_n - 1) z_n^(\( 0 tilde.op m_n - 1 \)) = phi.alt_n - v_(n - 1) \, $)

其中

#eqn("9.89", $ phi.alt_n = - frac(1, 4 epsilon) rho_n^2 \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op n) \) P_(n L)^(upright(T)) \( A_n^(0 tilde.op m_n - 1) \) z_n^(\( 0 tilde.op m_n - 1 \)) + Delta hat(f) ""_n \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op n) \) . $)

=== 9.3.4 结论

应当指出，上述过程还定义了 $z_i^(\( 0 tilde.op m_i - 1 \))$ 与 $x_i^(\( 0 tilde.op m_i - 1 \)) \,$$i = 1 \, 2 \, dots.h \, n $ 之间的状态变换，其形式为

#eqn("9.90", $ cases(z_1^(\( 0 tilde.op m_1 - 1 \)) = x_1^(\( 0 tilde.op m_1 - 1 \)), tilde(P)_i (A_i^(0 tilde.op m_i - 1)) z_i^(\( 0 tilde.op m_i - 1 \)) = x_i^(\( 0 tilde.op m_i - 1 \)) - mat(delim: "[", alpha_(i - 1); 0), #h(2em) #h(2em) #h(2em) #h(2em) #h(2em) i = 2 \, 3 \, dots.h \, n) $)

其中 $alpha_(i - 1) = alpha_(i - 1) \( x_k^(\( 0 tilde.op m_k - 1 \)) |_(#h(0em) k = 1 tilde.op i - 1) \)$。类似于定理 9.1 的证明，我们也可以证明以下结论。

*定理 9.2* 假设假设 9.2 成立。设 $mu$ 和 $epsilon$ 为任意给定的两个正数，且 $A_i^(0 tilde.op m_i - 1) in bb(R)^(1 times m_i) \,$$i = 1 \, 2 \, dots.h \, n $ 为一组满足 (9.60) 的矩阵。假设存在一组非负连续标量函数 $rho_k \( z_i^((0 tilde.op m_i - 1)) |_(i = 1 tilde.op k) \) \,$$k = 1 \, 2 \, dots.h \, n $ 满足 (9.85)。则针对不确定高阶 SFS (9.3) 的控制器 (9.86) 保证变换后的状态 $z_i^((0 tilde.op m_i - 1)) \,$$i = 1 \, 2 \, dots.h \, n $ 最终收敛到以下椭球：

#eq0($ Theta_()^(mu \, epsilon) \( 0 \) = {z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op n) |sum_(i = 1)^n (z_i^(\( 0 tilde.op m_i - 1 \)))^(upright(T)) P_i z_i^(\( 0 tilde.op m_i - 1 \)) lt.eq frac(n epsilon, mu)} \, $)

其中 $P_i = P_i \( A_i^(0 tilde.op m_i - 1) \) .$

由上述定理可知，各子系统的状态 $z_i^(\( 0 tilde.op m_i - 1 \)) \,$$i = 1 \, 2 \, dots.h \, n $ 最终收敛到以下以原点为中心的椭球：

#eq0($ Theta_i^(mu \, epsilon) \( 0 \) = {z_i^(\( 0 tilde.op m_i - 1 \)) |(z_i^(\( 0 tilde.op m_i - 1 \)))^(upright(T)) P_i z_i^(\( 0 tilde.op m_i - 1 \)) lt.eq frac(n epsilon, mu)} . $)

由于 $z_1 = x_1$，状态 $x_1^((0 tilde.op m_1 - 1))$ 收敛到以下以原点为中心的椭球：

#eq0($ Theta_1^(mu \, epsilon) \( 0 \) = {x_1^(\( 0 tilde.op m_1 - 1 \)) |(x_1^(\( 0 tilde.op m_1 - 1 \)))^(upright(T)) P_1 x_1^(\( 0 tilde.op m_1 - 1 \)) lt.eq frac(n epsilon, mu)} . $)

本节最后，我们作几点注记。

*注 9.2* 上述提出的混合阶反步法也可以很容易地修改以适用于另一种伴随 SFS (9.4)。事实上，对于 SFS (9.4)，我们只需取

#eq0($ tilde(P)_i (A_i^(0 tilde.op m_i - 1)) = P_i (A_i^(0 tilde.op m_i - 1)) \, quad i = 1 \, 2 \, dots.h \, n \, $)

而在这种情况下，理论上我们同样有 $Q_(i L) (A_i^(0 tilde.op m_i - 1)) eq.not 0 \, quad i = 1 \, 2 \, dots.h \, n $，因为 $Q_(i L) (A_i^(0 tilde.op m_i - 1))$ 可以很容易地被证明是某个正定矩阵的对角元素。

*注 9.3* 前面一节和本节所讨论的二阶及高阶（混合阶）反步法都可以适当修改以处理信号跟踪的情形。具体而言，为了使 $x_1$ 跟踪给定的充分光滑信号 $x_1^(*) (t)$，我们只需将这些二阶及高阶反步法的第一步通过将 (9.9) 或 (9.63) 替换为

#eq0($ z_1^(\( 0 tilde.op 1 \)) = x_1^(\( 0 tilde.op 1 \)) - (x_1^(*))^(\( 0 tilde.op 1 \)) \, $)

或

#eq0($ z_1^(\( 0 tilde.op m_1 - 1 \)) = x_1^(\( 0 tilde.op m_1 - 1 \)) - (x_1^(*))^(\( 0 tilde.op m_1 - 1 \)) \, $)

然后在后续步骤中妥善处理与参考信号 $x_1^(*) (t)$ 相关的项。

*注 9.4* 上述针对高阶系统的高阶反步法在描述上显得更为复杂。应当指出，在许多具体工程应用中，$m_i \,$$i = 1 \, 2 \, dots.h \, n $ 通常取值为 1 和 2。因此事实是，在此类应用中，混合阶反步法甚至比二阶系统的方法更简单。

*注 9.5* 对于具体的高阶实际系统，直接应用高阶反步法通常比应用普通一阶反步法需要更少的步骤，因为转换后的

一阶 SFS。此外，应用高阶反步法还省去了将原本由物理建模得到的高阶子系统转换为一阶子系统的过程。因此，为解决具体的实际问题，高阶（或混合阶）反步法通常比普通一阶反步法更简单。

== 9.4 例

再次考虑例 5.1。

=== 9.4.1 虚拟控制器的设计

每一步的结果如下。

==== 第 1 步

对应于系统 (9.13) 的形式，我们有

#eqn("9.91", $ cases(hat(f)_1 \( z_1 \, dot(z)_1 \) = z_1^2, Delta hat(f)_1 \( z_1 \, dot(z)_1 \) = Delta f_1 \( z_1 \), L_1 \( z_1 \, dot(z)_1 \) = 1 .) $)

鉴于 (5.19)，我们可以取

#eq0($ rho_1 \( z_1 \, dot(z)_1 \) = sigma_1 z_1^2 \, $)

则由定理 5.1 可知，虚拟控制律可设计为

#eqn("9.92", $ alpha_1 = - A_1^(0 tilde.op 1) z_1^(\( 0 tilde.op 1 \)) - z_1^2 - frac(1, 4 epsilon) sigma_1^2 z_1^4 P_(1 L)^(upright(T)) \( A_1^(0 tilde.op 1) \) z_1^(\( 0 tilde.op 1 \)) . $)

==== 第 2 步

将 $P_(1 L)^() \( A_1^(0 tilde.op 1) \)$ 划分为

#eq0($ P_(1 L) \( A_1^(0 tilde.op 1) \) = mat(delim: "[", P_(1 L)^(upright(I)) \( A_1^(0 tilde.op 1) \); P_(1 L)^(upright("II")) \( A_1^(0 tilde.op 1) \)) \, $)

那么，由 (9.92) 可得，

#eqn("9.93", $ dot(alpha)_1 = h_1 (z_1 \, dot(z)_1 \, x_2) + Delta h_1 (z_1) \, $)

其中

#eqn("9.94", $ h_1 (z_1 \, dot(z)_1 \, x_2) & = - (A_1^0 dot(z)_1 + 2 z_1 dot(z)_1 + A_1^1 (z_1^2 + x_2))\
 &  & - 1 / epsilon sigma_1^2 z_1^3 dot(z)_1 P_(1 L)^(upright(T)) \( A_1^(0 tilde.op 1) \) z_1^(\( 0 tilde.op 1 \)) - frac(1, 4 epsilon) sigma_1^2 P_(1 L)^(upright(I)) \( A_1^(0 tilde.op 1) \) z_1^4 dot(z)_1\
 &  & - frac(1, 4 epsilon) sigma_1^2 P_(1 L)^(upright("II")) \( A_1^(0 tilde.op 1) \) (z_1^2 + x_2) z_1^4 \, $)

以及

#eqn("9.95", $ Delta h_1 (z_1) = - (A_1^1 + frac(1, 4 epsilon) sigma_1^2 z_1^4 P_(1 L)^(upright("II")) \( A_1^(0 tilde.op 1) \)) Delta f_1 \( z_1 \) . $)

由公式 (9.22)，我们可以得到

#eqn("9.96", $ dot.double(z)_2 = hat(f)_2 \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) + Delta hat(f) ""_2 \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) + Q_(2 L) (A_2^(0 tilde.op 1)) u \, $)

其中

#eqn("9.97", $ cases(hat(f)_2 \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) = Q_(2 F) (A_2^(0 tilde.op 1)) (dot(x)_2 - h_1 \( z_1 \, dot(z)_1 \, x_2 \)), Delta hat(f) ""_2 \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) = - Q_(2 F) (A_2^(0 tilde.op 1)) Delta h_1 \( z_1 \) + Q_(2 L) (A_2^(0 tilde.op 1)) Delta f_2 \( x_1 \, dot(x)_2 \) .) $)

注意到 (9.95)，我们有

#eqn("9.98", $ lr(|Delta h_1 \( z_1 \)|) & lt.eq & lr(|A_1^1 + frac(1, 4 epsilon) sigma_1^2 z_1^4 P_(1 L)^(upright("II")) \( A_1^(0 tilde.op 1) \)|) lr(|Delta f_1 \( z_1 \)|)\
 & lt.eq & sigma_1 (lr(|A_1^1|) + frac(1, 4 epsilon) sigma_1^2 z_1^4 lr(|P_(1 L)^(upright("II")) \( A_1^(0 tilde.op 1) \)|)) z_1^2\
 & eq.delta & delta (z_1) . $)

进一步利用 (9.97) 和 (5.19)，我们有

#eq0($ lr(|Delta hat(f) ""_2 \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \)|) & lt.eq & lr(|Q_(2 F) (A_2^(0 tilde.op 1))|) lr(|Delta h_1 \( z_1 \)|) + lr(|Q_(2 L) (A_2^(0 tilde.op 1))|) lr(|Delta f_2 \( x_1 \, dot(x)_2 \)|)\
 & lt.eq & lr(|Q_(2 F) (A_2^(0 tilde.op 1))|) delta (z_1) + sigma_2 lr(|Q_(2 L) (A_2^(0 tilde.op 1))|) lr(|x_1 dot(x)_2|) . $)

因此我们可以选择

#eq0($ rho_2 (z_(1 tilde.op 2)^(\( 0 tilde.op 1 \))) = lr(|Q_(2 F) (A_2^(0 tilde.op 1))|) delta (z_1) + sigma_2 lr(|Q_(2 L) (A_2^(0 tilde.op 1))|) lr(|x_1 dot(x)_2|) . $)

将定理 5.1 应用于系统 (9.96)，得到系统的鲁棒镇定控制律为

#eqn("9.99", $ cases(u = - Q_(2 L)^(- 1) (A_2^(0 tilde.op 1)) (A_2^(0 tilde.op 1) z_2^(\( 0 tilde.op 1 \)) + hat(f)_2^() \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) + alpha_2^(*) + v_1) quad, alpha_2^(*) = frac(1, 4 epsilon) rho_2^2 (z_(1 tilde.op 2)^(\( 0 tilde.op 1 \))) P_(2 L)^(upright(T)) \( A_2^(0 tilde.op 1) \) z_2^(\( 0 tilde.op 1 \)), v_1 = P_(1 L)^(upright(T)) (A_1^(0 tilde.op 1)) z_1^(\( 0 tilde.op 1 \))) $)

其中 $A_i^(0 tilde.op 1) = \[ A_i^0 A_i^1 \] in bb(R)^(1 times 2) \, i = 1 \, 2 $ 取为满足

#eqn("9.100", $ upright("Re") lambda_i (Phi (A_k^(0 tilde.op 1))) < - mu / 2 \, i \, k = 1 \, 2 \, $)

并且 $P_(i L)^() \( A_i^(0 tilde.op 1) \) \,$$i = 1 \, 2 $ 由 (9.6)–(9.7) 确定。

=== 9.4.2 闭环系统

由第 9.2 节所述二阶反步法的步骤可知，该鲁棒控制律所得闭环系统为

#eqn("9.101", $ cases(dot.double(z)_1 + A_1^(0 tilde.op 1) z_1^(\( 0 tilde.op 1 \)) = phi.alt_1 + w_1, dot.double(z)_2 + A_2^(0 tilde.op 1) z_2^(\( 0 tilde.op 1 \)) = phi.alt_2 - v_1) $)

其中

#eqn("9.102", $ cases(phi.alt_1 = - frac(1, 4 epsilon) sigma_1^2 z_1^4 P_(1 L)^(upright(T)) \( A_1^(0 tilde.op 1) \) z_1^(\( 0 tilde.op 1 \)) + Delta f_1 \( z_1^() \), phi.alt_2 = - frac(1, 4 epsilon) rho_2^2 \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) P_(2 L)^(upright(T)) \( A_2^(0 tilde.op 1) \) z_2^(\( 0 tilde.op 1 \)) + Delta hat(f)_2 \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \)) $)

并且

#eqn("9.103", $ w_1 = P_(2 L)^(upright(T)) (A_2^(0 tilde.op 1)) z_2^(\( 0 tilde.op 1 \)) . $)

由定理 9.1 可知，变换后的状态 $z_(1 tilde.op 2)^((0 tilde.op 1))$ 收敛到如下椭球：

#eq0($ Theta_()^(mu \, epsilon) \( 0 \) = {z_(1 tilde.op 2)^((0 tilde.op 1)) |sum_(i = 1)^2 [(z_i^((0 tilde.op 1)))^(upright(T)) P_i \( A_i^(0 tilde.op 1) \) z_i^((0 tilde.op 1))] lt.eq frac(2 epsilon, mu)} . $)

特别地，原系统的状态 $x_1^((0 tilde.op 1))$ 收敛到如下以原点为中心的椭球：

#eq0($ Theta_1^(mu \, epsilon) \( 0 \) = {x_1^((0 tilde.op 1)) |(x_1^((0 tilde.op 1)))^(upright(T)) P_1 \( A_1^((0 tilde.op 1)) \) x_1^((0 tilde.op 1)) lt.eq frac(2 epsilon, mu)} . $)

*注 9.6* 若将系统 (5.18) 转换为一级状态空间模型，则转换后的模型由四个子系统组成，最终需要四步反步法来解决问题。常规一阶

反步设计的经验告诉我们，转换后的一阶系统采用四步反步法的设计过程肯定比上述过程复杂得多。

== 9.5 注记与参考文献

与本章密切相关的文献是 Duan (2021c)，该文献首次提出了高阶严格反馈系统及相应的高阶反步法。

针对新提出的二阶及高阶不确定严格反馈系统，提出了非线性系统鲁棒控制器的有效设计，这些设计成为二阶及高阶严格反馈系统的广义二阶及高阶反步法。

众所周知，由于著名的“微分爆炸”问题，反步法很难适用于具有多个子系统的严格反馈系统。当然，这一问题也同样适用于新提出的二阶和高阶反步法。然而，对于通过例如拉格朗日方程进行物理建模的特定系统，二阶反步法只需一阶反步法一半的步骤，并且省去了将二阶系统转化为一阶系统的过程，因此比通常的一阶反步法应用起来要简单得多。

本章讨论的具有动态不确定性的二阶和混合阶严格反馈系统也可以通过多种方式进行推广。首先，这些可以推广到维数递增的二阶和混合阶严格反馈系统。其次，它们也可以推广到二阶和混合阶非仿射严格反馈系统。相应地，针对所有这些推广情形，也可以推导出鲁棒高阶反步方案。

开放获取 本章根据知识共享署名 4.0 国际许可协议（http://creativecommons.org/licenses/by/4.0/）的条款授权，该许可允许以任何介质或格式使用、共享、改编、分发和复制，只要您适当地注明原作者和来源、提供知识共享许可协议的链接，并说明是否作出了修改。

本章中的图片或其他第三方材料均包含在本章的知识共享许可协议范围内，除非在材料的署名说明中另有指示。如果材料未包含在本章的知识共享许可协议范围内，且您的预期使用不受法定法规允许或超出许可范围，则您需要直接向版权持有人获得许可。
