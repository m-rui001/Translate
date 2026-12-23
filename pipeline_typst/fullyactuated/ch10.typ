#import "template.typ": *
#import "figures/cetz_figs.typ": *
= 第10章 用于自适应控制的高阶反步法

本章介绍两类具有参数不确定性的高阶严格反馈系统（SFS）模型，即二阶和高阶 SFS 模型，它们具有共同的全驱结构。利用第 5 章提出的全驱系统模型自适应镇定控制器和自适应跟踪控制器的直接设计方法，还提出了用于设计具有参数不确定性的二阶和高阶 SFS 的自适应镇定控制器的直接二阶和高阶反步方法。这些方法不需要将高阶系统转化为一阶系统，因而更为直接和有效。此外，对于特定的二阶或更高阶 SFS，所提出的高阶反步方法的应用所需步骤少于通常的一阶反步方法，从而节省了大量设计和计算复杂度。

== 10.1 具有参数不确定性的高阶全驱系统

本节研究四类具有参数不确定性的高阶系统。

=== 10.1.1 二阶严格反馈系统

拉格朗日方程、线动量与角动量定理等是物理系统建模中的常用工具。在使用此类物理定律建模时，可得到一组二阶微分方程。由于这种现象，我们引入以下具有未知参数的二阶严格反馈非线性系统：

© The Author(s) 2026 G.-R. Duan, Fully Actuated System Approach, https://doi.org/10.1007/978-981-96-8395-6_10

#eqn("10.1", $ cases(dot.double(x)_1 = f_1 \( x_1 \, dot(x)_1 \) theta.alt_1 + g_1 \( x_1 \, dot(x)_1 \) x_2, dot.double(x)_2 = f_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) theta.alt_2 + g_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) x_3, quad #h(0em) quad #h(0em) quad #h(0em) dots.v, dot.double(x)_(n - 1) = f_(n - 1) \( x_(1 tilde.op n - 1)^(\( 0 tilde.op 1 \)) \) theta.alt_(n - 1) + g_(n - 1) \( x_(1 tilde.op n - 1)^(\( 0 tilde.op 1 \)) \) x_n, dot.double(x)_n = f_n \( x_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \) theta.alt_n + g_n \( x_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \) u) $)

其中 $x_i in bb(R)$，$i = 1 \, 2 \, dots.h \, n $ 是状态变量，$u in bb(R)$ 是控制输入，$theta.alt_i in bb(R)$，$i = 1 \, 2 \, dots.h \, n $ 是一组未知常标量参数，$f_i \( x_(1 tilde.op i)^(\( 0 tilde.op 1 \)) \) \,$$g_i \( x_(1 tilde.op i)^(\( 0 tilde.op 1 \)) \) in bb(R)$，$i = 1 \, 2 \, dots.h \, n $ 是两族充分光滑的标量函数，并且 $g_i \( x_(1 tilde.op i)^(\( 0 tilde.op 1 \)) \) in bb(R)$，$i = 1 \, 2 \, dots.h \, n $ 满足以下全驱条件：

*假设 10.1* $g_i \( x_(1 tilde.op i)^(\( 0 tilde.op 1 \)) \) eq.not 0 \, #h(0em) forall x_i \, dot(x)_i in bb(R) \, #h(0em) i = 1 \, 2 \, dots.h \, n .$

除物理建模外，许多传统的一阶严格反馈系统也可以转化为上述二阶形式 (10.1)。

显然，上述严格反馈系统 (10.1) 的伴随形式如下：

#eqn("10.2", $ cases(dot.double(x)_1 = f_1 \( x_1 \, dot(x)_1 \) theta.alt_1 + g_1 \( x_1 \, dot(x)_1 \) dot(x)_2, dot.double(x)_2 = f_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) theta.alt_2 + g_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) dot(x)_3, quad #h(0em) quad #h(0em) quad #h(0em) dots.v, dot.double(x)_(n - 1) = f_(n - 1) \( x_(1 tilde.op n - 1)^(\( 0 tilde.op 1 \)) \) theta.alt_(n - 1) + g_(n - 1) \( x_(1 tilde.op n - 1)^(\( 0 tilde.op 1 \)) \) dot(x)_n, dot.double(x)_n = f_n \( x_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \) theta.alt_n + g_n \( x_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \) u .) $)

=== 10.1.2 高阶严格反馈系统

上述二阶严格反馈系统 (10.1) 的直接推广是以下具有未知参数的高阶（混合阶）严格反馈非线性系统：

#eqn("10.3", $ cases(x_1^(\( m_1 \)) = f_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \) theta.alt_1 + g_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \) x_2, x_2^(\( m_2 \)) = f_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(thin i = 1 tilde.op 2) \) theta.alt_2 + g_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(#h(0em) i = 1 tilde.op 2) \) x_3, quad #h(0em) quad #h(0em) quad #h(0em) dots.v, x_(n - 1)^(\( m_(n - 1) \)) = f_(n - 1) \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(#h(0em) i = 1 tilde.op n - 1) \) theta.alt_(n - 1) + g_(n - 1) \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(#h(0em) i = 1 tilde.op n - 1) \) x_n, x_n^(\( m_n \)) = f_n \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(#h(0em) i = 1 tilde.op n) \) theta.alt_n + g_n \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(#h(0em) i = 1 tilde.op n) \) u) $)

其中 $m_i \, #h(0em) i = 1 \, 2 \, dots.h \, n $ 是一组正整数，且 $f_k \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(#h(0em))_(i = 1 tilde.op k) \)$, $g_k \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(#h(0em))_(i = 1 tilde.op k) \) in bb(R)$,$k = 1 \, 2 \, dots.h \, n $ 是两组充分光滑的标量函数，满足以下全驱条件：

*假设 10.2* $g_k \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(#h(0em))_(i = 1 tilde.op k) \) eq.not 0 \, #h(0em) forall x_i^(\( 0 tilde.op m_i - 1 \)) in bb(R)^(m_i) \, #h(0em) k = 1 \, 2 \, dots.h \, n .$

与 (10.2) 相对应，上述 SFS (10.3) 的伴随形式如下：

#eqn("10.4", $ cases(x_1^(\( m_1 \)) = f_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \) theta.alt_1 + g_1 \( x_1^(\( 0 tilde.op m_1 - 1 \)) \) dot(x)_2, x_2^(\( m_2 \)) = f_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(thin i = 1 tilde.op 2) \) theta.alt_2 + g_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(#h(0em) i = 1 tilde.op 2) \) dot(x)_3, quad #h(0em) quad #h(0em) quad #h(0em) dots.v, x_(n - 1)^(\( m_(n - 1) \)) = f_(n - 1) \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(#h(0em) i = 1 tilde.op n - 1) \) theta.alt_(n - 1) + g_(n - 1) \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(#h(0em) i = 1 tilde.op n - 1) \) dot(x)_n, x_n^(\( m_n \)) = f_n \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(#h(0em) i = 1 tilde.op n) \) theta.alt_n + g_n \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(#h(0em) i = 1 tilde.op n) \) u .) $)

在 Duan (2021c) 中，讨论了四类带有不确定性的高阶模型之间的关系，而上述四类带有未知参数的高阶模型具有类似的关系。

== 10.2 二阶 SFS 的反步法

在继续之前，为方便起见，我们引入以下新记号：

#eq0($ A_i^(0 tilde.op m) = [A_i]_(0 tilde.op m) \, thin i = 1 \, 2 \, dots.h \, n \, $)

其中 $A_i \, thin i = 1 \, 2 \, dots.h \, n $ 是一系列适当维数的矩阵。

基于定理 5.3，我们可以给出二阶 SFS (10.1) 的直接反步设计方法，而无需将系统转化为传统的一阶 SFS。为此，我们需要一些准备工作。

设 $A_i^(0 tilde.op 1) in bb(R)^(1 times 2) \, thin i = 1 \, 2 \, dots.h \, n $ 是一组矩阵，使得 $Phi (A_i^(0 tilde.op 1)) in bb(R)^(2 times 2) \, thin i = 1 \, 2 \, dots.h \, n $ 稳定，并且

#eq0($ P_i (A_i^(0 tilde.op 1)) = [P_(i F) (A_i^(0 tilde.op 1)) quad P_(i L) (A_i^(0 tilde.op 1))] in bb(R)^(2 times 2) \, $)

是李雅普诺夫方程的唯一正定解

#eqn("10.5", $ Phi^(upright(T)) (A_i^(0 tilde.op 1)) P_i (A_i^(0 tilde.op 1)) + P_i (A_i^(0 tilde.op 1)) Phi (A_i^(0 tilde.op 1)) = - I_2 \, $)

对于 $i = 1 \, 2 \, dots.h \, n .$ 进一步，对于 $i = 1 \, 2 \, dots.h \, n $ 定义

#eq0($ tilde(P)_i (A_i^(0 tilde.op 1)) = I_2^(zws^compose) P_i (A_i^(0 tilde.op 1)) \, $)

并记

#eq0($ tilde(P)_i^(- 1) (A_i^(0 tilde.op 1)) & = mat(delim: "[", Q_(i 1) (A_i^(0 tilde.op 1)); Q_(i 2) (A_i^(0 tilde.op 1)))\
 & = mat(delim: "[", Q_(i 1) (A_i^(0 tilde.op 1)); Q_(i F) (A_i^(0 tilde.op 1)) quad quad Q_(i L) (A_i^(0 tilde.op 1))) \, $)

其中 $Q_(i F) (A_i^(0 tilde.op 1))$ 和 $Q_(i L) (A_i^(0 tilde.op 1))$ 是两个标量，则容易证明

#eqn("10.6", $ Q_(i L) (A_i^(0 tilde.op 1)) eq.not 0 \, quad i = 1 \, 2 \, dots.h \, n . $)

值得指出的是，上面引入的所有变量都与系统 (10.1) 无关，并且都可以事先容易地得到。

=== 10.2.1 第一步

令

#eqn("10.7", $ z_1^(\( 0 tilde.op 1 \)) = x_1^(\( 0 tilde.op 1 \)) \, $)

以及

#eqn("10.8", $ tilde(P)_2 (A_2^(0 tilde.op 1)) z_2^(\( 0 tilde.op 1 \)) = x_2^(\( 0 tilde.op 1 \)) - mat(delim: "[", alpha_1; 0) . $)

然后，鉴于 $P_2 (A_2^(0 tilde.op 1))$ 的对称性，上述方程可以等价地分解为

#eqn("10.9", $ P_(2 L)^(upright(T)) (A_2^(0 tilde.op 1)) z_2^(\( 0 tilde.op 1 \)) = x_2 - alpha_1 \, $)

并且

#eqn("10.10", $ P_(2 F)^(upright(T)) (A_2^(0 tilde.op 1)) z_2^(\( 0 tilde.op 1 \)) = dot(x)_2 . $)

因此，利用 (10.7) 和 (10.9)，(10.1) 中的第一个方程被变换为

#eqn("10.11", $ dot.double(z)_1 = H_1^(upright(T)) \( z_1 \, dot(z)_1 \) theta_1 + L_1 \( z_1 \, dot(z)_1 \) (P_(2 L)^(upright(T)) (A_2^(0 tilde.op 1)) z_2^(\( 0 tilde.op 1 \)) + alpha_1) \, $)

其中

#eqn("10.12", $ cases(theta_1 = theta.alt_1, H_1^(upright(T)) \( z_1 \, dot(z)_1 \) = f_1 \( z_1 \, dot(z)_1 \), L_1 \( z_1 \, dot(z)_1 \) = g_1 \( z_1 \, dot(z)_1 \) .) $)

将定理 5.3 应用于上述系统 (10.11)，得到第一个虚拟控制律为

#eqn("10.13", $ cases(dot(hat(theta))_1 = H_1 \( z_1 \, dot(z)_1 \) P_(1 L)^(upright(T)) (A_1^(0 tilde.op 1)) z_1^(\( 0 tilde.op 1 \)), alpha_1 = - L_1^(- 1) \( z_1 \, dot(z)_1 \) (A_1^(0 tilde.op 1) z_1^(\( 0 tilde.op 1 \)) + H_1^(upright(T)) \( z ""_1 \, dot(z) ""_1 \) hat(theta)_1)) $)

并且由该控制律产生的相应闭环子系统为

#eqn("10.14", $ dot.double(z)_1 + A_1^(0 tilde.op 1) z_1^(\( 0 tilde.op 1 \)) = H_1^(upright(T)) \( z_1 \, dot(z)_1 \) tilde(theta)_1 + w_1 \, $)

其中

#eqn("10.15", $ w_1 = L_1 \( z_1 \, dot(z)_1 \) P_(2 L)^(upright(T)) (A_2^(0 tilde.op 1)) z_2^(\( 0 tilde.op 1 \)) . $)

=== 10.2.2 第二步

虚拟控制 $alpha_1$ 是关于 $z_1 \, dot(z)_1$ 和 $hat(theta)_1$ 的函数，即

#eq0($ alpha_1 = alpha_1 \( z_1 \, dot(z)_1 \, hat(theta)_1 \) . $)

鉴于 (10.1) 中给出的 $dot.double(x)_1$ 表达式以及 (10.13) 中给出的 $dot(hat(theta))_1$ 表达式，我们可以得到

#eqn("10.16", $ dot(alpha)_1 & = frac(partial alpha_1, partial z_1) dot(z)_1 + frac(partial alpha_1, partial dot(z)_1) dot.double(z)_1 + frac(partial alpha_1, partial hat(theta)_1) dot(hat(theta))_1\
 & = frac(partial alpha_1, partial z_1) dot(z)_1 + frac(partial alpha_1, partial dot(z)_1) f_1 \( z ""_1 \, dot(z)_1 \) theta.alt_1 + frac(partial alpha_1, partial dot(z)_1) g_1 \( z_1 \, dot(z)_1 \) x_2\
 &  & + frac(partial alpha_1, partial hat(theta)_1) H_1 \( z_1 \, dot(z)_1 \) P_(1 L)^(upright(T)) (A_1^(0 tilde.op 1)) z_1^(\( 0 tilde.op 1 \))\
 & = h_1^(upright(T)) \( z_1^(\( 0 tilde.op 1 \)) \) theta.alt_1 + eta_1 \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) \, $)

其中

#eq0( $ cases(h_1^(upright(T)) \( z_1^(\( 0 tilde.op 1 \)) \) = frac(partial alpha_1, partial dot(z)_1) f_1 \( z_1 \, dot(z)_1 \), eta_1 \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) = frac(partial alpha_1, partial z_1) dot(z)_1 + frac(partial alpha_1, partial dot(z)_1) g_1 \( z_1 \, dot(z)_1 \) x_2 + frac(partial alpha_1, partial hat(theta)_1) H_1 \( z_1 \, dot(z)_1 \) P_(1 L)^(upright(T)) (A_1^(0 tilde.op 1)) z_1^(\( 0 tilde.op 1 \)) .) $)

另一方面，由 (10.8) 我们可以得到

#eqn("10.17", $ z_2^(\( 0 tilde.op 1 \)) = tilde(P)_2^(- 1) (A_2^(0 tilde.op 1)) (x_2^(\( 0 tilde.op 1 \)) - mat(delim: "[", alpha_1; 0)) \, $)

由此得到

#eq0($ dot(z)_2 & = Q_22 (A_2^(0 tilde.op 1)) (x_2^(\( 0 tilde.op 1 \)) - mat(delim: "[", alpha_1; 0))\
 & = Q_(2 F) (A_2^(0 tilde.op 1)) (x_2 - alpha_1) + Q_(2 L) (A_2^(0 tilde.op 1)) dot(x)_2^() . $)

对上述方程取微分，并利用 (10.16) 以及 (10.1) 中的第二个方程，得到

#eq0($ dot.double(z)_2 & = Q_(2 F) (A_2^(0 tilde.op 1)) (dot(x)_2 - dot(alpha)_1) + Q_(2 L) (A_2^(0 tilde.op 1)) dot.double(x)_2\
 & = Q_(2 F) (A_2^(0 tilde.op 1)) (dot(x)_2 - h_1^(upright(T)) \( z_1^(\( 0 tilde.op 1 \)) \) theta.alt_1 - eta_1 \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \))\
 &  & + Q_(2 L) (A_2^(0 tilde.op 1)) (f_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) theta.alt_2 + g_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) x_3) \, $)

由此得到

#eqn("10.18", $ dot.double(z)_2 = H_2^(upright(T)) (z_(1 tilde.op 2)^(\( 0 tilde.op 1 \))) theta_2 + q_2 \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) + L ""_2 \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) x_3 \, $)

其中

#eqn("10.19", $ cases(theta_2 = mat(delim: "[", theta.alt_1 quad, theta.alt_2)^(upright(T)), H_2 \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) = mat(delim: "[", - Q_(2 F) (A_2^(0 tilde.op 1)) h_1^() \( z_1^(\( 0 tilde.op 1 \)) \); Q_(2 L) (A_2^(0 tilde.op 1)) f_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \)), L_2 \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) = Q_(2 L) (A_2^(0 tilde.op 1)) g_2 \( x_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \), q_2 \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) = Q_(2 F) (A_2^(0 tilde.op 1)) [dot(x)_2 - eta_1 \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \)] .) $)

进一步令

#eqn("10.20", $ tilde(P)_3 (A_3^(0 tilde.op 1)) z_3^(\( 0 tilde.op 1 \)) = x_3^(\( 0 tilde.op 1 \)) - mat(delim: "[", alpha_2; 0) \, $)

鉴于 $P_3 (A_3^(0 tilde.op 1))$ 的对称性质，这可等价分解为

#eqn("10.21", $ P_(3 L)^(upright(T)) (A_3^(0 tilde.op 1)) z_3^(\( 0 tilde.op 1 \)) = x_3 - alpha_2 \, $)

并且

#eqn("10.22", $ P_(3 F)^(upright(T)) (A_3^(0 tilde.op 1)) z_3^(\( 0 tilde.op 1 \)) = dot(x)_3 . $)

将(10.21)代入(10.18)可得

#eqn("10.23", $ dot.double(z)_2 = H_2^(upright(T)) (z_(1 tilde.op 2)^(\( 0 tilde.op 1 \))) theta_2 + q_2 \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) + L_2 \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) (P_(3 L)^(upright(T)) (A_3^(0 tilde.op 1)) z_3^(\( 0 tilde.op 1 \)) + alpha_2) . $)

将定理 5.3 应用于上述系统，得到系统的第二个虚拟控制律为

#eqn("10.24", $ cases(dot(hat(theta))_2 = H_2 \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) P_(2 L)^(upright(T)) \( A_2^(0 tilde.op 1) \) z_2^(\( 0 tilde.op 1 \)), alpha_2 = - L_2^(- 1) \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) [A_2^(0 tilde.op 1) z_2^(\( 0 tilde.op 1 \)) + alpha_2^(*)], alpha_2^(*) = H_2^(upright(T)) \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) hat(theta)_2 + q_2 \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) + v_1) $)

其中

#eqn("10.25", $ v_1 = L_1 \( z_1 \, dot(z)_1 \) P_(1 L)^(upright(T)) (A_1^(0 tilde.op 1)) z_1^(\( 0 tilde.op 1 \)) . $)

由该控制律产生的相应闭环子系统为

#eqn("10.26", $ dot.double(z)_2 + A_2^(0 tilde.op 1) z_2^(\( 0 tilde.op 1 \)) = H_2^(upright(T)) \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) tilde(theta)_2 + w_2 - v_1 \, $)

其中

#eqn("10.27", $ w_2 = L_2 \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) P_(3 L)^(upright(T)) (A_3^(0 tilde.op 1)) z_3^(\( 0 tilde.op 1 \)) . $)

=== 10.2.3 第三步

由(10.24)给出的变量 $alpha_2$ 是关于 $z_(1 tilde.op 2)^(\( 0 tilde.op 1 \))$ 和 $hat(theta)_2$ 的函数，即，

#eqn("10.28", $ alpha_2 = alpha_2 (z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \, hat(theta)_2) . $)

与第二步中 $dot(alpha)_1$ 的推导类似，对上述方程取微分，可得

#eqn("10.29", $ dot(alpha)_2 &= frac(partial alpha_2, partial z_(1 tilde.op 2)) dot(z)_(1 tilde.op 2) \
 &quad + frac(partial alpha_2, partial dot(z)_1) dot.double(z)_1 + frac(partial alpha_2, partial dot(z)_2) dot.double(z)_2 + frac(partial alpha_2, partial hat(theta)_2) dot(hat(theta))_2\
 &= frac(partial alpha_2, partial z_(1 tilde.op 2)) dot(z)_(1 tilde.op 2) + frac(partial alpha_2, partial dot(z)_1) (H_1^(upright(T)) (z_1 \, dot(z)_1) theta_1 \
 &quad + L_1 (z_1 \, dot(z)_1) (P_(2 L)^(upright(T)) (A_2^(0 tilde.op 1)) z_2^((0 tilde.op 1)) + alpha_1))\
 &quad + frac(partial alpha_2, partial dot(z)_2) (H_2^(upright(T)) (z_(1 tilde.op 2)^((0 tilde.op 1))) theta_2 \
 &quad quad + q_2 (z_(1 tilde.op 2)^((0 tilde.op 1))) + L_2 (z_(1 tilde.op 2)^((0 tilde.op 1))) x_3)\
 &quad + frac(partial alpha_2, partial hat(theta)_2) H_2 (z_(1 tilde.op 2)^((0 tilde.op 1))) P_(2 L)^(upright(T)) (A_2^(0 tilde.op 1)) z_2^((0 tilde.op 1))\
 &= frac(partial alpha_2, partial dot(z)_2) H_2^(upright(T)) (z_(1 tilde.op 2)^((0 tilde.op 1))) theta_2 \
 &quad + mat(delim: "[", frac(partial alpha_2, partial dot(z)_1) H_1^(upright(T)) (z_1 \, dot(z)_1), 0) theta_2 + frac(partial alpha_2, partial z_(1 tilde.op 2)) dot(z)_(1 tilde.op 2)\
 &quad + frac(partial alpha_2, partial dot(z)_1) L_1 (z_1 \, dot(z)_1) (P_(2 L)^(upright(T)) (A_2^(0 tilde.op 1)) z_2^((0 tilde.op 1)) + alpha_1)\
 &quad + frac(partial alpha_2, partial dot(z)_2) (q_2 (z_(1 tilde.op 2)^((0 tilde.op 1))) + L_2 (z_(1 tilde.op 2)^((0 tilde.op 1))) x_3)\
 &quad + frac(partial alpha_2, partial hat(theta)_2) H_2 (z_(1 tilde.op 2)^((0 tilde.op 1))) P_(2 L)^(upright(T)) (A_2^(0 tilde.op 1)) z_2^((0 tilde.op 1))\
 &= h_2^(upright(T)) (z_(1 tilde.op 3)^((0 tilde.op 1))) theta_2 + eta_2 (z_(1 tilde.op 3)^((0 tilde.op 1))) \, $)

其中

#eq0( $ cases(h_2^(upright(T)) (z_(1 tilde.op 3)^((0 tilde.op 1))) = frac(partial alpha_2, partial dot(z)_2) H_2^(upright(T)) (z_(1 tilde.op 2)^((0 tilde.op 1))) + mat(delim: "[", frac(partial alpha_2, partial dot(z)_1) H_1^(upright(T)) (z_1 \, dot(z)_1), 0), eta_2 (z_(1 tilde.op 3)^((0 tilde.op 1))) = frac(partial alpha_2, partial z_(1 tilde.op 2)) dot(z)_(1 tilde.op 2) + frac(partial alpha_2, partial dot(z)_1) L_1 (z_1 \, dot(z)_1) (P_(2 L)^(upright(T)) (A_2^(0 tilde.op 1)) z_2^((0 tilde.op 1)) + alpha_1), #h(2em) #h(2em) #h(2em) quad + frac(partial alpha_2, partial dot(z)_2) (q_2 (z_(1 tilde.op 2)^((0 tilde.op 1))) + L_2 (z_(1 tilde.op 2)^((0 tilde.op 1))) x_3), #h(2em) #h(2em) #h(2em) quad + frac(partial alpha_2, partial hat(theta)_2) H_2 (z_(1 tilde.op 2)^((0 tilde.op 1))) P_(2 L)^(upright(T)) (A_2^(0 tilde.op 1)) z_2^((0 tilde.op 1)) .) $)

显然，$h_2 \( z_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \)$ 和 $eta_2 \( z_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \)$ 分别为二维向量函数和标量函数。

另一方面，由(10.20)可得，

#eqn("10.30", $ z_3^(\( 0 tilde.op 1 \)) = tilde(P)_3^(- 1) (A_3^(0 tilde.op 1)) (x_3^(\( 0 tilde.op 1 \)) - mat(delim: "[", alpha_2; 0)) \, $)

这给出

#eq0($ dot(z)_3 = Q_(3 F) (A_3^(0 tilde.op 1)) (x_3 - alpha_2) + Q_(3 L) (A_3^(0 tilde.op 1)) dot(x)_3 . $)

对上述方程取微分，并利用(10.29)和(10.1)中的第三个方程，可得

#eqn("10.31", $ dot.double(z)_3 = H_3^(upright(T)) \( z_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \) theta_3 + q_3 \( z_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \) + L_3 \( z_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \) x_4 \, $)

其中

#eqn("10.32", $ cases(theta_3 = [theta.alt_1^() #h(0em) theta.alt_2^() #h(0em) theta.alt_3^()]^(upright(T)), H_3 \( z_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \) = mat(delim: "[", - Q_(3 F) (A_3^(0 tilde.op 1)) h_2 \( z_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \); Q_(3 L) (A_3^(0 tilde.op 1)) f_3 \( x_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \)), L_3 \( z_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \) = Q_(3 L) (A_3^(0 tilde.op 1)) g_3 \( x_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \), q_3 \( z_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \) = Q_(3 F) (A_3^(0 tilde.op 1)) [dot(x)_3 - eta_2 \( z_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \)] .) $)

进一步，借助变换

#eq0($ tilde(P)_4 (A_4^(0 tilde.op 1)) z_4^(\( 0 tilde.op 1 \)) = x_4^(\( 0 tilde.op 1 \)) - mat(delim: "[", alpha_3; 0) \, $)

其可划分为

#eq0($ P_(4 L)^(upright(T)) (A_4^(0 tilde.op 1)) z_4^((0 tilde.op 1)) & = x_4 - alpha_3 \,\
P_(4 F)^(upright(T)) (A_4^(0 tilde.op 1)) z_4^((0 tilde.op 1)) & = dot(x)_4 \, $)

我们可以得到 $x_4 .$ 的表达式。将其代入系统(10.31)进一步得到

#eqn("10.33", $ dot.double(z)_3 = H_3^(upright(T)) \( z_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \) theta_3 + q_3 \( z_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \) + L_3 \( z_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \) (P_(4 L)^(upright(T)) (A_4^(0 tilde.op 1)) z_4^(\( 0 tilde.op 1 \)) + alpha_3) . $)

将定理 5.3 应用于上述系统，得到系统的第三个虚拟控制律为

#eqn("10.34", $ cases(dot(hat(theta))_3 = H_3 \( z_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \) P_(3 L)^(upright(T)) (A_3^(0 tilde.op 1)) z_3^(\( 0 tilde.op 1 \)), alpha_3 = - L_3^(- 1) \( z_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \) [A_3^(0 tilde.op 1) z_3^(\( 0 tilde.op 1 \)) + alpha_3^(*)], alpha_3^(*) = H_3^(upright(T)) (z_(1 tilde.op 3)^(\( 0 tilde.op 1 \))) hat(theta)_3 + q_3 (z_(1 tilde.op 3)^(\( 0 tilde.op 1 \))) + v_2) $)

其中

#eqn("10.35", $ v_2 = L_2 \( z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) \) P_(2 L)^(upright(T)) (A_2^(0 tilde.op 1)) z_2^(\( 0 tilde.op 1 \)) . $)

由该控制律得到的闭环子系统为

#eqn("10.36", $ dot.double(z)_3 + A_3^(0 tilde.op 1) z_3^(\( 0 tilde.op 1 \)) = H_3^(upright(T)) \( z_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \) tilde(theta)_3 + w_3 - v_2 \, $)

其中

#eqn("10.37", $ w_3 = L_3 \( z_(1 tilde.op 3)^(\( 0 tilde.op 1 \)) \) P_(4 L)^(upright(T)) (A_4^(0 tilde.op 1)) z_4^(\( 0 tilde.op 1 \)) . $)

=== 10.2.4 第 $n$ 步

假设 $alpha_(n - 1)$、$dot(alpha)_(n - 1)$、$h_(n - 1) \( z_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \)$ 和 $eta_(n - 1) \( z_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \)$ 的表达式均已获得。与之前的处理类似，我们最终可以得到

#eqn("10.38", $ dot.double(z)_n #h(0em) = H_n^(upright(T)) \( z_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \) theta_n + q_n \( z_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \) + L_n \( z_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \) u \, $)

其中

#eqn("10.39", $ cases(theta_n = mat(delim: "[", theta.alt_1, theta.alt_2, dots.h.c, theta.alt_n)^(upright(T)), H_n \( z_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \) = mat(delim: "[", - Q_(n F) (A_n^(0 tilde.op 1)) h_(n - 1) \( z_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \); Q_(n L) (A_n^(0 tilde.op 1)) f_n \( x_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \)), L_n \( z_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \) = Q_(n L) (A_n^(0 tilde.op 1)) g_n \( x_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \), q_n \( z_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \) = Q_(n F) (A_n^(0 tilde.op 1)) [dot(x)_n - eta_(n - 1) \( z_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \)] .) $)

因此，通过将定理 5.3 应用于上述系统 (10.38)，系统 (10.1) 的自适应控制律最终可设计为

#eqn("10.40", $ cases(dot(hat(theta))_n = H_n \( z_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \) P_(n L)^(upright(T)) (A_n^(0 tilde.op 1)) z_n^(\( 0 tilde.op 1 \)), u = - L_n^(- 1) \( z_(1 tilde.op n)^(\( 0 tilde.op 1 \)) \) (A_n^(0 tilde.op 1) z_n^(\( 0 tilde.op 1 \)) + u^(*)), u^(*) = H_n^(upright(T)) (z_(1 tilde.op n)^(\( 0 tilde.op 1 \))) hat(theta)_n + q_n (z_(1 tilde.op n)^(\( 0 tilde.op 1 \))) + v_(n - 1)) $)

其中

#eqn("10.41", $ v_(n - 1) = L_(n - 1) \( z_(1 tilde.op n - 1)^(\( 0 tilde.op 1 \)) \) P_(n - 1 \, L)^(upright(T)) (A_(n - 1)^(0 tilde.op 1)) z_(n - 1)^(\( 0 tilde.op 1 \)) . $)

由该控制律得到的闭环子系统为

#eqn("10.42", $ dot.double(z)_n + A_n^(0 tilde.op 1) z_n^(\( 0 tilde.op 1 \)) = H_n^(upright(T)) tilde(theta)_n - v_(n - 1) . $)

=== 10.2.5 结论

显然，上述设计过程定义了 $x_k^((0 tilde.op 1))$ 与 $z_k^((0 tilde.op 1)) \, #h(0em) i = 1 \, 2 \, 3 \, dots.h \, n$ 之间的一个变换，即

#eqn("10.43", $ cases(z_1^(\( 0 tilde.op 1 \)) = x_1^(\( 0 tilde.op 1 \)), tilde(P)_i (A_i^(0 tilde.op 1)) z_i^(\( 0 tilde.op 1 \)) = x_i^(\( 0 tilde.op 1 \)) - mat(delim: "[", alpha_(i - 1) \( x_(1 tilde.op i - 1) \); 0), #h(2em) #h(2em) #h(2em) #h(2em) #h(2em) i = 2 \, 3 \, dots.h \, n .) $)

为了证明由上述过程所设计系统的稳定性，我们定义李雅普诺夫函数

#eqn("10.44", $ V = sum_(i = 1)^n V_i \, $)

其中

#eqn("10.45", $ V_i = (z_i^((0 tilde.op 1)))^(upright(T)) P_i \( A_i^(0 tilde.op 1) \) z_i^((0 tilde.op 1)) + tilde(theta)_i^(upright(T)) tilde(theta)_i . $)

仿照定理 5.3 的证明，容易得到

#eqn("10.46", $ cases(dot(V)_1 lt.eq - ∥z_1^((0 tilde.op 1))∥^2 + 2 (z_1^((0 tilde.op 1)))^(upright(T)) P_(1 L) \( A_1^(0 tilde.op 1) \) w_1, dot(V)_2 lt.eq - ∥z_2^((0 tilde.op 1))∥^2 + 2 (z_2^((0 tilde.op 1)))^(upright(T)) P_(2 L) \( A_2^(0 tilde.op 1) \) (w_2 - v_1), dot(V)_3 lt.eq - ∥z_3^((0 tilde.op 1))∥^2 + 2 (z_3^((0 tilde.op 1)))^(upright(T)) P_(3 L) \( A_3^(0 tilde.op 1) \) (w_3 - v_2), upright(med med med med med med med med med) dots.v, dot(V)_(n - 1) lt.eq - ∥z_(n - 1)^((0 tilde.op 1))∥^2 + 2 (z_(n - 1)^((0 tilde.op 1)))^(upright(T)) P_(n - 1 \, L) \( A_(n - 1)^(0 tilde.op 1) \) (w_(n - 1) - v_(n - 2)), dot(V)_n lt.eq - ∥z_n^((0 tilde.op 1))∥^2 + 2 (z_n^((0 tilde.op 1)))^(upright(T)) P_(n L) \( A_n^(0 tilde.op 1) \) (- v_(n - 1)) .) $)

鉴于

#eqn("10.47", $ cases(v_i = L_i \( z_(1 tilde.op i)^(\( 0 tilde.op 1 \)) \) P_(i L)^(upright(T)) (A_i^(0 tilde.op 1)) z_i^(\( 0 tilde.op 1 \)), w_i = L_i \( z_(1 tilde.op i)^(\( 0 tilde.op 1 \)) \) P_(i + 1 \, L)^(upright(T)) (A_(i + 1)^(0 tilde.op 1)) z_(i + 1)^(\( 0 tilde.op 1 \))) $)

容易验证

#eqn("10.48", $ (z_i^((0 tilde.op 1)))^(upright(T)) P_(i L)^() \( A_i^(0 tilde.op 1) \) w_i & = (z_(i + 1)^((0 tilde.op 1)))^(upright(T)) P_(i + 1 \, L)^() \( A_i^(0 tilde.op 1) \) v_i \,\
i & = 1 \, 2 \, dots.h \, n - 1 . $)

将 (10.46) 中的方程逐项相加，并利用 (10.48) 中的关系，可得

#eqn("10.49", $ dot(V) lt.eq - sum_(k = 1)^n ∥z_k^((0 tilde.op 1))∥^2 . $)

上述过程证明了以下结论。

*定理 10.1* 设假设 10.1 成立，且 $A_i^(0 tilde.op 1) in bb(R)^(1 times 2) \, #h(0em) i = 1 \, 2 \, dots.h \, n $ 是一组矩阵，使得 $Phi (A_i^(0 tilde.op 1)) in bb(R)^(2 times 2) \, #h(0em) i = 1 \, 2 \, dots.h \, n $ 是稳定的。那么，对于任意

一组未知常数参数 $theta.alt_i in bb(R) \, #h(0em) i = 1 \, 2 \, dots.h \, n$，针对二阶 SFS (10.1) 的自适应控制律 (10.40) 保证

#li([1.], [#set par(first-line-indent: 0pt); $z_i^(\( 0 tilde.op 1 \)) arrow.r 0 \, #h(0em) t arrow.r oo \, quad i = 1 \, 2 \, dots.h \, n$；])
#v(0.2em)
#li([2.], [#set par(first-line-indent: 0pt); $∥theta_i - hat(theta)_i∥$，$i = 1 \, 2 \, dots.h \, n$ 是有界的。])
#v(0.2em)

由上述定理可知 $x_1 arrow.r 0 \, #h(0em) t arrow.r oo$。然而，如果状态变换 (10.43) 是从 $x_(1 tilde.op n)$ 到 $z_(1 tilde.op n)$ 的微分同胚，且 $x_(1 tilde.op n) \( 0 \) = z_(1 tilde.op n) \( 0 \)$，或者等价地，$alpha_(i - 1) \( x_(1 tilde.op i) \( 0 \) \) = 0 \, #h(0em) i = 2 \, 3 \, dots.h \, n$，那么我们也有

#eq0($ x_i^(\( 0 tilde.op 1 \)) arrow.r 0 \, #h(0em) t arrow.r oo \, quad i = 1 \, 2 \, dots.h \, n . $)

*注 10.1* 上述提出的二阶反步方法可以很容易地修改以适用于另一种伴随 SFS (10.2)。事实上，对于 SFS (10.2)，我们只需取 $tilde(P)_i (A_i^(0 tilde.op 1)) = P_i (A_i^(0 tilde.op 1)) \,$$i = 1 \, 2 \, dots.h \, n $，在这种情况下，理论上我们也有 $Q_(i L) (A_i^(0 tilde.op 1)) eq.not 0 \,$$i = 1 \, 2 \, dots.h \, n $，这保证了 $L_i (z_(1 tilde.op i)^((0 tilde.op 1))) eq.not 0 \,$$i = 1 \, 2 \, dots.h \, n .$

== 10.3 高阶 SFS 的反步法

与上一节类似，我们也可以基于定理 5.3，为 SFS (10.3) 给出一种直接的混合阶反步方法，而无需将其转化为传统的一阶 SFS。为此，我们还需要一些准备工作。

假设 $A_i^(0 tilde.op m_i - 1) in bb(R)^(1 times m_i) \, thin i = 1 \, 2 \, dots.h \, n $ 是一组矩阵，使得 $Phi (A_i^(0 tilde.op m_i - 1)) in bb(R)^(m_i times m_i) \, thin i = 1 \, 2 \, dots.h \, n $ 是稳定的，且 $P_i (A_i^(0 tilde.op m_i - 1)) in bb(R)^(m_i times m_i)$ 是李雅普诺夫不等式的正定解

#eqn("10.50", $ Phi^(upright(T)) (A_i^(0 tilde.op m_i - 1)) P_i (A_i^(0 tilde.op m_i - 1)) + P_i (A_i^(0 tilde.op m_i - 1)) Phi (A_i^(0 tilde.op m_i - 1)) lt.eq - I_(m_i) \, $)

对于 $i = 1 \, 2 \, dots.h \, n .$ 记

#eq0($ P_i (A_i^(0 tilde.op m_i - 1)) = [P_(i F) (A_i^(0 tilde.op m_i - 1)) quad dots.h.c quad P_(i L) (A_i^(0 tilde.op m_i - 1))] in bb(R)^(m_i times m_i) \, $)

其中 $P_(i F) (A_i^(0 tilde.op m_i - 1))$ 和 $P_(i L) (A_i^(0 tilde.op m_i - 1))$ 分别为第一列和最后一列。进一步，定义，对于 $i = 1 \, 2 \, dots.h \, n \,$

#eq0($ tilde(P)_i (A_i^(0 tilde.op m_i - 1)) = I_(m_i)^(zws^compose) P_i (A_i^(0 tilde.op m_i - 1)) \, $)

并记

#eq0($ tilde(P)_i^(- 1) (A_i^(0 tilde.op m_i - 1)) & = mat(delim: "[", Q_(i 1) (A_i^(0 tilde.op m_i - 1)); Q_(i 2) (A_i^(0 tilde.op m_i - 1)))\
 & = mat(delim: "[", Q_(i 1) (A_i^(0 tilde.op m_i - 1)); Q_(i F) (A_i^(0 tilde.op m_i - 1)) quad Q_(i M) (A_i^(0 tilde.op m_i - 1)) quad Q_(i L) (A_i^(0 tilde.op m_i - 1))) \, $)

其中 $Q_(i F) (A_i^(0 tilde.op m_i - 1))$ 和 $Q_(i L) (A_i^(0 tilde.op m_i - 1))$ 是两个标量。由于由 (10.50) 给出的 $P_i (A_i^(0 tilde.op m_i - 1))$ 不是唯一的，我们可以适当地选择 $P_i (A_i^(0 tilde.op m_i - 1))$ 使得

#eqn("10.51", $ Q_(i L) (A_i^(0 tilde.op m_i - 1)) eq.not 0 \, quad i = 1 \, 2 \, dots.h \, n . $)

为简便起见，这里仅给出基本思想和步骤。

=== 10.3.1 第一步

令

#eqn("10.52", $ z_1^(\( 0 tilde.op m_1 - 1 \)) = x_1^(\( 0 tilde.op m_1 - 1 \)) \, $)

且

#eqn("10.53", $ tilde(P)_2 (A_2^(0 tilde.op m_2 - 1)) z_2^(\( 0 tilde.op m_2 - 1 \)) = x_2^(\( 0 tilde.op m_2 - 1 \)) - mat(delim: "[", alpha_1; 0) \, $)

考虑到 $P_2 (A_2^(0 tilde.op m_2 - 1))$ 的对称性质，这产生

#eqn("10.54", $ P_(2 L)^(upright(T)) (A_2^(0 tilde.op m_2 - 1)) z_2^(\( 0 tilde.op m_2 - 1 \)) = x_2 - alpha_1 . $)

因此，利用 (10.52) 和 (10.54)，(10.3) 中的第一个方程变为

#eqn("10.55", $ z_1^(\( m_1 \)) = H_1^(upright(T)) \( z_1^(\( 0 tilde.op m_1 - 1 \)) \) theta_1 + L_1 \( z_1^(\( 0 tilde.op m_1 - 1 \)) \) (P_(2 L)^(upright(T)) (A_2^(0 tilde.op m_2 - 1)) z_2^(\( 0 tilde.op m_2 - 1 \)) + alpha_1) \, $)

其中

#eqn("10.56", $ cases(theta_1 = theta.alt_1, H_1^(upright(T)) \( z_1^(\( 0 tilde.op m_1 - 1 \)) \) = f_1 \( z_1^(\( 0 tilde.op m_1 - 1 \)) \), L_1 \( z_1^(\( 0 tilde.op m_1 - 1 \)) \) = g_1 \( z_1^(\( 0 tilde.op m_1 - 1 \)) \)) $)

然后，将定理 5.3 应用于系统 (10.55)，第一个虚拟控制律可设计为

#eqn("10.57", $ cases(dot(hat(theta))_1 = H_1 \( z_1^(\( 0 tilde.op m_1 - 1 \)) \) P_(1 L)^(upright(T)) (A_1^(0 tilde.op m_1 - 1)) z_1^(\( 0 tilde.op m_1 - 1 \)), alpha_1 = - L_1^(- 1) \( z_1^(\( 0 tilde.op m_1 - 1 \)) \) (A_1^(0 tilde.op m_1 - 1) z_1^(\( 0 tilde.op m_1 - 1 \)) + H_1^(upright(T)) \( z_1^(\( 0 tilde.op m_1 - 1 \)) \) hat(theta)_1)) $)

并且由该控制律得到的闭环子系统为

#eqn("10.58", $ z_1^(\( m_1 \)) + A_1^(0 tilde.op m_1 - 1) z_1^(\( 0 tilde.op m_1 - 1 \)) = H_1^(upright(T)) \( z_1^(\( 0 tilde.op m_1 - 1 \)) \) tilde(theta)_1 + w_1 \, $)

其中

#eqn("10.59", $ w_1 = L_1 \( z_1^(\( 0 tilde.op m_1 - 1 \)) \) P_(2 L)^(upright(T)) (A_2^(0 tilde.op m_2 - 1)) z_2^(\( 0 tilde.op m_2 - 1 \)) . $)

=== 10.3.2 第二步

虚拟控制 $alpha_1$ 是关于 $z_1^(\( 0 tilde.op m_1 - 1 \))$ 和 $hat(theta)_1$ 的函数，即

#eq0($ alpha_1 = alpha_1 \( z_1^(\( 0 tilde.op m_1 - 1 \)) \, hat(theta)_1 \) . $)

利用 (10.3) 中给出的 $x_1^((m_1))$ 表达式以及 (10.57) 中给出的 $dot(hat(theta))_1$ 表达式，我们得到

#eqn("10.60", $ dot(alpha)_1 &= sum_(i = 0)^(m_1 - 2) frac(partial alpha_1, partial z_1^(\( i \))) z_1^(\( i + 1 \)) + frac(partial alpha_1, partial z_1^(\( m_1 - 1 \))) z_1^(\( m_1 \)) \
 &quad + frac(partial alpha_1, partial hat(theta)_1) dot(hat(theta))_1\
 &= sum_(i = 0)^(m_1 - 2) frac(partial alpha_1, partial z_1^(\( i \))) z_1^(\( i + 1 \)) \
 &quad + frac(partial alpha_1, partial z_1^(\( m_1 - 1 \))) f_1 \( z_1^(\( 0 tilde.op m_1 - 1 \)) \) theta.alt_1 \
 &quad + frac(partial alpha_1, partial z_1^(\( m_1 - 1 \))) g_1 \( z_1^(\( 0 tilde.op m_1 - 1 \)) \) x_2\
 &quad + frac(partial alpha_1, partial hat(theta)_1) H_1 \( z_1^(\( 0 tilde.op m_1 - 1 \)) \) P_(1 L)^(upright(T)) (A_1^(0 tilde.op m_1 - 1)) z_1^(\( 0 tilde.op m_1 - 1 \))\
 &= h_1^(upright(T)) \( z_1^(\( 0 tilde.op m_1 - 1 \)) \) theta.alt_1 + eta_1 \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(#h(0em))_(i = 1 tilde.op 2) \) \, $)

其中

#eq0( $ cases(h_1^(upright(T)) \( z_1^(\( 0 tilde.op m_1 - 1 \)) \) = frac(partial alpha_1, partial z_1^(\( m_1 - 1 \))) f_1 \( z_1^(\( 0 tilde.op m_1 - 1 \)) \), eta_1 \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(#h(0em) i = 1 tilde.op 2) \) = sum_(i = 0)^(m_1 - 2) frac(partial alpha_1, partial z_1^(\( i \))) z_1^(\( i + 1 \)) + frac(partial alpha_1, partial z_1^(\( m_1 - 1 \))) g_1 \( z_1^(\( 0 tilde.op m_1 - 1 \)) \) x_2, #h(2em) #h(2em) med med med med med #h(2em) #h(2em) #h(2em) + frac(partial alpha_1, partial hat(theta)_1) H_1 \( z_1^(\( 0 tilde.op m_1 - 1 \)) \) P_(1 L)^(upright(T)) (A_1^(0 tilde.op m_1 - 1)) z_1^(\( 0 tilde.op m_1 - 1 \)) .) $)

另一方面，由 (10.8) 我们可以得到

#eqn("10.61", $ z_2^(\( 0 tilde.op m_2 - 1 \)) = tilde(P)_2^(- 1) (A_2^(0 tilde.op m_2 - 1)) (x_2^(\( 0 tilde.op m_2 - 1 \)) - mat(delim: "[", alpha_1; 0)) \, $)

这给出

#eq0($ z_2^(\( m_2 - 1 \)) & = Q_22 (A_2^(0 tilde.op m_2 - 1)) (x_2^(\( 0 tilde.op m_2 - 1 \)) - mat(delim: "[", alpha_1; 0))\
 & = Q_(2 F) (A_2^(0 tilde.op m_2 - 1)) (x_2 - alpha_1)\
 &  & + Q_(2 M) (A_2^(0 tilde.op m_2 - 1)) x_2^(\( 1 tilde.op m_2 - 2 \)) + Q_(2 L) (A_2^(0 tilde.op m_2 - 1)) x_2^(\( m_2 - 1 \)) . $)

对上述方程取微分，并利用 (10.60) 和 (10.3) 中的第二个方程，得到

#eqn("10.62", $ z_2^(\( m_2 \)) &= Q_(2 F) (A_2^(0 tilde.op m_2 - 1)) (dot(x)_2 - dot(alpha)_1) \
 &quad + Q_(2 M) (A_2^(0 tilde.op m_2 - 1)) dot(x)_2^(\( 1 tilde.op m_2 - 2 \)) + Q_(2 L) (A_2^(0 tilde.op m_2 - 1)) x_2^(\( m_2 \))\
 &= - Q_(2 F) (A_2^(0 tilde.op m_2 - 1)) h_1^(upright(T)) \( z_1^(\( 0 tilde.op m_1 - 1 \)) \) theta.alt_1\
 &quad + Q_(2 L) (A_2^(0 tilde.op m_2 - 1)) f_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(thin i = 1 tilde.op 2) \) theta.alt_2\
 &quad + Q_(2 F) (A_2^(0 tilde.op m_2 - 1)) (dot(x)_2 - eta_1 \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2) \))\
 &quad + Q_(2 M) (A_2^(0 tilde.op m_2 - 1)) dot(x)_2^(\( 1 tilde.op m_2 - 2 \)) \
 &quad + Q_(2 L) (A_2^(0 tilde.op m_2 - 1)) g_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2) \) x_3\
 &= H_2^(upright(T)) (z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2)) theta_2 \
 &quad + q_2 \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2) \)\
 &quad + L ""_2 \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2) \) x_3 \, $)

其中

#eqn("10.63", $ cases(theta_2 = mat(delim: "[", theta.alt_1 quad, theta.alt_2)^(upright(T)), H_2 \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2) \) = mat(delim: "[", - Q_(2 F) (A_2^(0 tilde.op m_2 - 1)) h_1 \( z_1^(\( 0 tilde.op m_1 - 1 \)) \); Q_(2 L) (A_2^(0 tilde.op m_2 - 1)) f_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(thin i = 1 tilde.op 2) \)), L_2 \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2) \) = Q_(2 L) (A_2^(0 tilde.op m_2 - 1)) g_2 \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2) \), q_2 \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2) \) = Q_(2 F) (A_2^(0 tilde.op m_2 - 1)) (dot(x)_2 - eta_1 \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2) \)), #h(2em) #h(2em) #h(2em) #h(2em) #h(2em) quad + Q_(2 M) (A_2^(0 tilde.op m_2 - 1)) dot(x)_2^(\( 1 tilde.op m_2 - 2 \)) .) $)

进一步令

#eqn("10.64", $ tilde(P)_3 (A_3^(0 tilde.op m_3 - 1)) z_3^(\( 0 tilde.op m_3 - 1 \)) = x_3^(\( 0 tilde.op m_3 - 1 \)) - mat(delim: "[", alpha_2; 0) \, $)

那么，鉴于 $P_3 (A_3^(0 tilde.op m_3 - 1))$ 的对称性质，我们有

#eqn("10.65", $ P_(3 L)^(upright(T)) (A_3^(0 tilde.op m_3 - 1)) z_3^(\( 0 tilde.op m_3 - 1 \)) = x_3 - alpha_2 . $)

将上述 (10.65) 代入 (10.62) 得到

#eqn("10.66", $ z_2^(\( m_2 \)) &= H_2^(upright(T)) (z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2)) theta_2 \
 &quad + q_2 \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2) \)\
 &quad + L ""_2 \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2) \) \
 &quad quad times (P_(3 L)^(upright(T)) (A_3^(0 tilde.op m_3 - 1)) z_3^(\( 0 tilde.op m_3 - 1 \)) + alpha_2) . $)

通过将定理 5.3 应用于上述系统，该系统的第二个虚拟控制律可设计为

#eqn("10.67", $ cases(dot(hat(theta))_2 = H_2 \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2) \) P_(2 L)^(upright(T)) \( A_2^(0 tilde.op m_2 - 1) \) z_2^(\( 0 tilde.op m_2 - 1 \)), alpha_2 = - L_2^(- 1) \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2) \) [A_2^(0 tilde.op m_2 - 1) z_2^(\( 0 tilde.op m_2 - 1 \)) + alpha_2^(*)], alpha_2^(*) = H_2^(upright(T)) \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2) \) hat(theta)_2 + q_2 \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2) \) + v_1) $)

其中

#eqn("10.68", $ v_1 = L_1 \( z_1^(\( 0 tilde.op m_1 - 1 \)) \) P_(1 L)^(upright(T)) (A_1^(0 tilde.op m_1 - 1)) z_1^(\( 0 tilde.op m_1 - 1 \)) . $)

由该控制律得到的相应闭环子系统为

#eqn("10.69", $ z_2^(\( m_2 \)) + A_2^(0 tilde.op m_2 - 1) z_2^(\( 0 tilde.op m_2 - 1 \)) = H_2^(upright(T)) \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2) \) tilde(theta)_2 + w_2 - v_1 \, $)

其中

#eqn("10.70", $ w_2 = L_2 \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(i = 1 tilde.op 2) \) P_(3 L)^(upright(T)) (A_3^(0 tilde.op m_3 - 1)) z_3^(\( 0 tilde.op m_3 - 1 \)) . $)

=== 10.3.3 第 $n$ 步

假设 $alpha_(n - 1)$、$dot(alpha)_(n - 1)$、$h_(n - 1) \( x_i^(\( 0 tilde.op m_i - 1 \)) | ""_(#h(0em))_(i = 1 tilde.op n) \)$ 和 $eta_(n - 1) \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(#h(0em) i = 1 tilde.op n) \)$ 的表达式均已获得。与前面的操作类似，我们可以得到

#eqn("10.71", $ z_n^(\( m_n \)) = H_n^(upright(T)) \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(#h(0em) i = 1 tilde.op n) \) theta_n + q_n \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(#h(0em) i = 1 tilde.op n) \) + L_n \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(#h(0em) i = 1 tilde.op n) \) u \, $)

其中

#eqn("10.72", $ cases(theta_n = mat(delim: "[", theta.alt_1, theta.alt_2, dots.h.c, theta.alt_n)^(upright(T)), H_n \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(#h(0em) i = 1 tilde.op n) \) = mat(delim: "[", - Q_(n F) (A_n^(0 tilde.op m_n - 1)) h_(n - 1) \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(#h(0em) i = 1 tilde.op n) \); Q_(n L) (A_n^(0 tilde.op m_n - 1)) f_n \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(#h(0em) i = 1 tilde.op n) \)), L_n \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(#h(0em) i = 1 tilde.op n) \) = Q_(n L) (A_n^(0 tilde.op m_n - 1)) g_n \( x_i^(\( 0 tilde.op m_i - 1 \)) |_(#h(0em) i = 1 tilde.op n) \), q_n \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(#h(0em) i = 1 tilde.op n) \) = Q_(n F) (A_n^(0 tilde.op m_n - 1)) (dot(x)_n - eta_(n - 1) \( z_i^(\( 0 tilde.op m_i - 1 \)) |_(#h(0em) i = 1 tilde.op n) \)), #h(2em) #h(2em) #h(2em) #h(2em) #h(2em) #h(2em) + Q_(n M) (A_n^(0 tilde.op m_n - 1)) dot(x)_n^(\( 1 tilde.op m_n - 2 \)) .) $)

因此，通过将定理 5.3 应用于系统 (10.71)，该系统的控制律最终可设计为

#eqn("10.73", $ cases(dot(hat(theta))_n = H_n P_(n L)^(upright(T)) (A_n^(0 tilde.op m_n - 1)) z_n^(\( 0 tilde.op m_n - 1 \)), u = - L_n^(- 1) (A_n^(0 tilde.op m_n - 1) z_n^(\( 0 tilde.op m_n - 1 \)) + u^(*)), u^(*) = H_n^(upright(T)) hat(theta)_n + q_n + v_(n - 1)) $)

其中

#eqn("10.74", $ v_(n - 1) = L_(n - 1) P_(n - 1 \, L)^(upright(T)) (A_(n - 1)^(0 tilde.op m_(n - 1) - 1)) z_(n - 1)^(\( 0 tilde.op m_(n - 1) - 1 \)) . $)

由该控制律得到的闭环子系统为

#eqn("10.75", $ z_n^(\( m_n \)) + A_n^(0 tilde.op m_n - 1) z_n^(\( 0 tilde.op m_n - 1 \)) = H_n^(upright(T)) tilde(theta)_n - v_(n - 1) . $)

=== 10.3.4 结论

应当注意，上述过程还定义了 $z_i^(\( 0 tilde.op m_i - 1 \))$ 与 $x_i^(\( 0 tilde.op m_i - 1 \))$ 之间的状态变换，其形式为

#eqn("10.76", $ cases(z_1^(\( 0 tilde.op m_1 - 1 \)) = x_1^(\( 0 tilde.op m_1 - 1 \)), tilde(P)_i (A_i^(0 tilde.op m_i - 1)) z_i^(\( 0 tilde.op m_i - 1 \)) = x_i^(\( 0 tilde.op m_i - 1 \)) - mat(delim: "[", alpha_(i - 1); 0), #h(2em) #h(2em) #h(2em) #h(2em) #h(2em) i = 2 \, 3 \, dots.h \, n) $)

其中 $alpha_(i - 1) = alpha_(i - 1) \( x_k^(\( 0 tilde.op m_k - 1 \)) |_(k = 1 tilde.op i - 1) \, hat(theta)_(i - 1) \)$。与定理 10.1 的证明类似，我们还可以得到以下结论，该结论给出了变换后状态 $z_i^(\( 0 tilde.op m_i - 1 \)) \, #h(0em) i = 1 \, 2 \, dots.h \, n$ 的一个性质。

*定理 10.2* 设假设 10.2 成立，且 $A_i^(0 tilde.op m_i - 1) in bb(R) ""^(1 times m_i) \, #h(0em) i = 1 \, 2 \, dots.h \, n $ 是一组使 $Phi (A_i^(0 tilde.op m_i - 1)) \, #h(0em) i = 1 \, 2 \, dots.h \, n $ 稳定的矩阵。那么，对于任意一组未知常参数 $theta.alt_i in bb(R) \, #h(0em) i = 1 \, 2 \, dots.h \, n$，系统 (10.3) 的自适应控制律 (10.73) 保证

#li([1.], [#set par(first-line-indent: 0pt); $z_i^(\( 0 tilde.op m_i - 1 \)) arrow.r 0$,$#h(0em) t arrow.r oo$,$quad i = 1 \, 2 \, dots.h \, n$;])
#v(0.2em)
#li([2.], [#set par(first-line-indent: 0pt); $∥theta_i - hat(theta)_i∥$，$i = 1 \, 2 \, dots.h \, n $ 有界。])
#v(0.2em)

由于 $z_1 = x_1$，我们有

#eq0($ x_1^(\( 0 tilde.op m_1 - 1 \)) arrow.r 0 \, #h(0em) t arrow.r oo . $)

为了使 $x_1 (t)$ 渐近跟踪某个充分光滑的参考信号 $x_1^(upright(*)) \( t \)$，只需在二阶或高阶反步法中，将方程 (10.7) 或 (10.52) 替换为

#eq0($ z_1^(\( 0 tilde.op 1 \)) = x_1^(\( 0 tilde.op 1 \)) - (x_1^(*))^(\( 0 tilde.op 1 \)) \, $)

或

#eq0($ z_1^(\( 0 tilde.op m_1 - 1 \)) = x_1^(\( 0 tilde.op m_1 - 1 \)) - (x_1^(*))^(\( 0 tilde.op m_1 - 1 \)) \, $)

然后在逐步处理过程中妥善处理与参考信号 $x_1^(*) \( t \)$ 相关的项。

从描述上看，上述高阶系统的反步法显得复杂得多。然而应当注意，在许多具体工程应用中，$m_i$,$i = 1 \, 2 \, dots.h \, n $ 通常取值为 $1$ 和 $2$，而在这些应用中，混合阶反步法实际上比二阶反步法更简单。

*注 10.2* 上述提出的混合阶反步法也可以很容易地修改以适用于另一个伴随 SFS (10.4)。事实上，对于 SFS (10.4)，我们只需取

#eq0($ tilde(P)_i (A_i^(0 tilde.op m_i - 1)) = P_i (A_i^(0 tilde.op m_i - 1)) \, quad i = 1 \, 2 \, dots.h \, n \, $)

并且在这种情况下，理论上我们也有 $Q_(i L) (A_i^(0 tilde.op m_i - 1)) eq.not 0 \, quad i = 1 \, 2 \, dots.h \, n $，因为现在可以证明 $Q_(i L) (A_i^(0 tilde.op m_i - 1))$ 是正定矩阵的一个对角元素。

*注 10.3* 众所周知，由于著名的“微分爆炸”问题，反步法很难适用于具有许多子系统的 SFS。当然，这样的问题也适用于新提出的二阶和高阶反步法。与上一章相对应，对于例如由拉格朗日方程进行物理建模的特定系统，二阶反步法只需一阶反步法所需步数的一半。此外，它还省去了将二阶系统转换为一阶系统的过程，因此比通常的一阶反步法更易于应用。因此，高阶（或混合阶）反步法通常比通常的一阶反步法更简单。

== 10.4 注释与参考文献

本章与 Duan (2021d) 密切相关。它提出了一种用于具有未知参数的非线性系统自适应控制的 FAS 方法，并已表明以下内容：

#li([•], [#set par(first-line-indent: 0pt); 许多具有未知参数向量的非线性系统可以用具有未知参数的二阶和/或高阶 SFS 表示。与著名的具有未知参数的一阶 SFS 一样，新提出的具有未知参数的二阶和高阶不确定 SFS 也是与非线性系统的不确定 FAS 模型密切相关的系统模型，因为它们的每个子系统都遵循全驱结构。])
#v(0.2em)
#li([•], [#set par(first-line-indent: 0pt); 对于具有未知参数的二阶和高阶严格反馈系统，所提出的设计相应地成为二阶和高阶严格反馈系统反步法的广义二阶和高阶方法。])
#v(0.2em)
#li([•], [#set par(first-line-indent: 0pt); 所提出的针对二阶和高阶严格反馈系统的二阶和高阶反步法可以进一步推广到 $x_i$ 与 $theta.alt_i \,$$i = 1 \, 2 \, dots.h \, n $ 均为向量的情形。])
#v(0.2em)

本章所讨论的具有未知参数的二阶和混合阶严格反馈系统也可以从多个方面加以推广。首先，它们可以推广到维数递增的二阶和混合阶严格反馈系统。其次，它们还可以推广到二阶和混合阶非仿射严格反馈系统。相应地，针对所有这些推广情形的鲁棒高阶反步方案也可以导出。

开放获取 本章依据知识共享署名 4.0 国际许可协议（http://creativecommons.org/licenses/by/4.0/）的条款授权，该许可允许以任何媒介或格式使用、共享、改编、分发和复制，只要您给予原作者和来源适当署名，提供知识共享许可协议的链接，并指明是否作出了修改。

本章中的图像或其他第三方材料均包含在本章的知识共享许可协议之内，除非在材料的署名行中另有说明。如果材料未包含在本章的知识共享许可协议之内，且您的预期使用未获法定法规许可或超出许可使用范围，则您需要直接向版权持有人获得许可。
