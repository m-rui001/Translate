#import "template.typ": *
#import "figures/cetz_figs.typ": *
= 第2章 全局 FAS 的模型

本章介绍 FAS 模型。首先，通过研究一些启发性例子，引入单阶 FAS 模型，它们是物理 FAS 模型的直接推广。其次，再次通过研究某些启发性例子，提出更一般的多阶仿射和非仿射 FAS 模型。

与状态空间模型一样，FAS 模型也普遍存在。作为基本展示，本章表明以下三种基本类型的系统都可以等价地转换为 FAS：

#li([1.], [#set par(first-line-indent: 0pt); 所有能控的线性时不变（LTI）系统；])
#v(0.2em)
#li([2.], [#set par(first-line-indent: 0pt); 所有词典序固定能控的线性时变（LTV）系统；以及])
#v(0.2em)
#li([3.], [#set par(first-line-indent: 0pt); 所有全局反馈可线性化的非线性系统。])
#v(0.2em)

应当指出，状态空间模型并非动力学系统的首选模型。事实上，利用物理定律对动力学系统进行建模往往产生非状态空间模型。此类模型通常可以直接转换为FAS模型，而非状态空间模型。

== 2.1 物理FAS

=== 2.1.1 物理FAS的典型模型

“全驱”最初是一个描述机械系统属性的物理概念。在物理上，若机械系统所受控制（执行器）的数量与其自由度数量相同，则称该系统为FAS。物理FAS通常可由如下拉格朗日方程建模：

#eqn("2.1", $ M (x \, dot(x) \, t) dot.double(x) + D (x \, dot(x) \, t) dot(x) + K (x \, dot(x) \, t) x = u \, $)

© 作者 2026 G.-R. Duan，全驱系统方法，https://doi.org/10.1007/978-981-96-8395-6_2

其中 $x \, u in bb(R)^r$ 分别为基本状态向量和控制向量，$M (dot.op)$、$D (dot.op)$ 和 $K (dot.op) in bb(R)^(r times r)$ 分别为广义质量矩阵、广义阻尼矩阵和广义刚度矩阵。这类系统描述了机器人控制、航天器控制（Duan, 2020d, 2020e）等领域中的多种实际系统，通常可由著名的拉格朗日方程建模。

在许多情况下，广义质量矩阵是非奇异的，即

#eq0($ det M (x \, y \, t) eq.not 0 \, thin forall x \, y in bb(R)^r \, med t gt.eq 0 . $)

在此条件下，系统(2.1)可转换为如下一般二阶系统：

#eqn("2.2", $ dot.double(x) = f (x \, dot(x) \, t) + B (x \, dot(x) \, t) u \, $)

其中

#eqn("2.3", $ f (x \, dot(x) \, t) & = - M^(- 1) (x \, dot(x) \, t) [D (x \, dot(x) \, t) dot(x) + K (x \, dot(x) \, t) x] \,\
B (x \, dot(x) \, t) & = M^(- 1) (x \, dot(x) \, t) . $)

#eqn("2.4", $ f (x \, dot(x) \, t) & = - M^(- 1) (x \, dot(x) \, t) [D (x \, dot(x) \, t) dot(x) + K (x \, dot(x) \, t) x] \,\
B (x \, dot(x) \, t) & = M^(- 1) (x \, dot(x) \, t) . $)

我们也将系统(2.2)–(2.4)称为FAS，因为 $B (dot.op)$ 满足如下全驱条件：

#eq0($ det B (x \, y \, t) eq.not 0 upright(" or ") oo \, med forall x \, y in bb(R)^r \, med t gt.eq 0 . $)

FAS的一个巨大优势在于其控制。事实上，将如下控制器

#eqn("2.5", $ u = - B^(- 1) (x \, dot(x) \, t) [f (x \, dot(x) \, t) + A_1 dot(x) + A_0 x - v] $)

应用于系统(2.2)可得到LTI闭环系统

#eqn("2.6", $ dot.double(x) + A_1 dot(x) + A_0 x = v \, $)

其中 $v in bb(R)^r$ 为参考输入，$A_0$ 和 $A_1$ 为使系统(2.6)稳定的两个 $r times r$ 矩阵。

我们指出，大量实际系统可如(2.1)那样由物理定律建模，并按上述方式处理。但也有一些系统原本由一阶微分方程表示，却可以转换为二阶FAS，如下一小节所示。

=== 2.1.2 航天器姿态控制

刚体航天器姿态系统的动力学方程由以下欧拉运动方程描述：

#eqn("2.7", $ {J_1 dot(omega)_1 = (J_2 - J_3) omega_2 omega_3 + u_1\
J_2 dot(omega)_2 = (J_3 - J_1) omega_3 omega_1 + u_2\
J_3 dot(omega)_3 = (J_1 - J_2) omega_1 omega_2 + u_3 \, $)

其中 $J_i \,$$i = 1 \, 2 \, 3$ 为主转动惯量，$omega_i \,$$i = 1 \, 2 \, 3 \,$ 为角速度，$u_i \,$$i = 1 \, 2 \, 3$ 为作用在航天器上的力矩输入。记

#eqn("2.8", $ omega = mat(delim: "[", omega_1; omega_2; omega_3) \, thin u = mat(delim: "[", u_1; u_2; u_3) \, $)

以及

#eqn("2.9", $ J = upright("diag") (J_1 \, J_2 \, J_3) \, thin S (omega) = mat(delim: "[", 0, omega_3, - omega_2; - omega_3, 0, omega_1; omega_2, - omega_1, 0) \, $)

则式 (2.7) 可紧凑地写为

#eqn("2.10", $ J dot(omega) = S (omega) J omega + u . $)

接下来，记

#eqn("2.11", $ theta = mat(delim: "[", theta_1; theta_2; theta_3) = mat(delim: "[", phi.alt; theta.alt; psi) \, $)

其中

#eq0($ theta_1 = phi.alt \, thin theta_2 = theta.alt \, thin theta_3 = psi \, $)

为欧拉角。那么航天器的运动学方程可表示为

#eqn("2.12", $ dot(theta) = T (theta_1 \, theta_2) omega \, $)

其中

#eqn("2.13", $ T (theta_1 \, theta_2) = mat(delim: "[", 1, sin theta_1 tan theta_2, cos theta_1 tan theta_2; 0, cos theta_1, - sin theta_1; 0, sin theta_1 sec theta_2, cos theta_1 sec theta_2) . $)

作为通常的要求，我们限制

#eq0($ - pi / 2 < theta_2 = theta.alt < pi / 2 . $)

于是我们有

#eqn("2.14", $ det T (theta_1 \, theta_2) = frac(1, cos theta_2) eq.not 0 . $)

因此 $T^(- 1) (theta_1 \, theta_2)$ 存在。

对 (2.12) 求导，并将 (2.10) 代入所得结果，得到

#eq0($ dot.double(theta) & = dot(T) (theta_1 \, theta_2) omega + T (theta_1 \, theta_2) dot(omega)\
 & = dot(T) (theta_1 \, theta_2) T^(- 1) (theta_1 \, theta_2) dot(theta) + T (theta_1 \, theta_2) J^(- 1) [S (omega) J omega + u]\
 & = dot(T) (theta_1 \, theta_2) T^(- 1) (theta_1 \, theta_2) dot(theta)\
 &  & + T (theta_1 \, theta_2) J^(- 1) S (T^(- 1) dot(theta)) J T^(- 1) dot(theta) + T (theta_1 \, theta_2) J^(- 1) u \, $)

这给出

#eqn("2.15", $ dot.double(theta) = f (theta \, dot(theta)) + B (theta_1 \, theta_2) u \, $)

其中

#eqn("2.16", $ f (theta \, dot(theta)) & = dot(T) (theta_1 \, theta_2) T^(- 1) (theta_1 \, theta_2) dot(theta)\
 &  & + T (theta_1 \, theta_2) J^(- 1) S (T^(- 1) dot(theta)) J T^(- 1) dot(theta) \,\
B (theta_1 \, theta_2) & = T (theta_1 \, theta_2) J^(- 1) . $)

#eqn("2.17", $ f (theta \, dot(theta)) & = dot(T) (theta_1 \, theta_2) T^(- 1) (theta_1 \, theta_2) dot(theta)\
 &  & + T (theta_1 \, theta_2) J^(- 1) S (T^(- 1) dot(theta)) J T^(- 1) dot(theta) \,\
B (theta_1 \, theta_2) & = T (theta_1 \, theta_2) J^(- 1) . $)

这就是刚体航天器姿态系统的 FAS 模型，因为由 (2.14) 可知 $det B (theta_1 \, theta_2) eq.not 0$。

应用以下控制器

#eqn("2.18", $ u = - B^(- 1) (theta_1 \, theta_2) [f (theta \, dot(theta)) + A_1 dot(theta) + A_0 theta - v] $)

于系统 (2.15)，得到 LTI 闭环系统

#eqn("2.19", $ dot.double(theta) + A_1 dot(theta) + A_0 theta = v \, $)

其中 $A_0$ 和 $A_1$ 是两个使系统 (2.19) 稳定的 $3 times 3$ 矩阵，$v$ 是某个参考信号，当仅考虑姿态镇定时将其选为零。

一旦通过 (2.19) 解出 $theta$ 和 $dot(theta)$，我们便可以得到

#eqn("2.20", $ omega = T^(- 1) (theta_1 \, theta_2) dot(theta) . $)

== 2.2 单阶全驱系统

在给出一般高阶全驱系统之前，我们先给出两个启发性例子。

=== 2.2.1 启发性例子

*例 2.1* 考虑如下系统：

#eqn("2.21", $ {dot.double(x) = upright("tg") theta \, quad lr(|theta|) < pi / 2\
dot.double(theta) = u \, $)

其中 $u$ 是标量输入。利用 (2.21) 中的第一个方程，我们得到

#eqn("2.22", $ theta = upright("arctg") (dot.double(x)) \, $)

由此我们可以容易地推导出

#eqn("2.23", $ dot(theta) = frac(1, 1 + dot.double(x)^2) accent(x, ⃛) \, $)

并且进一步

#eqn("2.24", $ dot.double(theta) & = (frac(1, 1 + dot.double(x)^2))' accent(x, ⃛) + frac(1, 1 + dot.double(x)^2) x^((4))\
 & = frac(1, 1 + dot.double(x)^2) x^((4)) - 2 / (1 + dot.double(x)^2)^2 dot.double(x) thin accent(x, ⃛)^2 . $)

将上述方程代入 (2.21) 中的第二个方程，得到

#eqn("2.25", $ x^((4)) - frac(2, 1 + dot.double(x)^2) dot.double(x) thin accent(x, ⃛)^2 = (1 + dot.double(x)^2) u . $)

这是系统 (2.21) 的全驱系统模型。由于 $1 + dot.double(x)^2 eq.not 0$，上述系统 (2.25) 称为全局全驱的。

为控制上述全驱系统 (2.25)，我们可以设计控制器

#eqn("2.26", $ u = - frac(1, 1 + dot.double(x)^2) (frac(2, 1 + dot.double(x)^2) dot.double(x) thin accent(x, ⃛)^2 + sum_(i = 0)^3 a_i x^((i)) - v) \, $)

其中 $a_i \, i = 0 \, 1 \, 2 \, 3 \,$ 是某些实标量，且 $v$ 是外部标量输入。则闭环系统为

#eqn("2.27", $ x^((4)) + sum_(i = 0)^3 a_i x^((i)) = v \, $)

其中 $a_i \, i = 0 \, 1 \, 2 \, 3 \,$ 可以适当选择，使得上述系统具有一组期望极点。因此，所有 $x^((i)) \, i = 0 \, 1 \, 2 \, 3 \,$ 可由上述系统确定，而 $theta \, dot(theta)$ 和 $dot.double(theta)$ 随后可由 (2.22)–(2.24) 确定，并受限于 $lr(|theta|) < pi / 2 . triangle.filled.small.l$

*例 2.2* 考虑如下伪严格反馈系统（SFS）：

#eqn("2.28", $ {dot(x)_1 = f_1 \( x_1 \, x_2 \)\
dot(x)_2 = f_2 \( x_1 \, x_2 \) + x_3\
dot(x)_3 = u \, $)

其中 $x_i in bb(R) \, med i = 1 \, 2 \, 3 \,$ 和 $u in bb(R)$ 分别是状态变量和控制输入，$f_1 \( x_1 \, x_2 \)$ 和 $f_2 \( x_1 \, x_2 \)$ 是两个可微函数，且 $f_1 \( x_1 \, x_2 \)$ 满足条件

#eqn("2.29", $ frac(partial f_1, partial x_2) eq.not 0 \, med forall x_1 \, x_2 in bb(R) . $)

按照我们的处理，通过对 (2.28) 中的第二个方程取微分，并将第三个方程代入所得结果，我们得到等价系统

#eqn("2.30", $ {dot(x)_1 = f_1 \( x_1 \, x_2 \)\
dot.double(x)_2 = dot(f)_2 \( x_1 \, x_2 \) + u . $)

对 (2.30) 中的第一个方程取微分，得到

#eqn("2.31", $ dot.double(x)_1 = frac(partial f_1, partial x_1) dot(x)_1 + frac(partial f_1, partial x_2) dot(x)_2 \, $)

这进一步给出

#eqn("2.32", $ accent(x, ⃛)_1 & = frac(upright(d), upright(d) t) [frac(partial f_1, partial x_1) dot(x)_1] + frac(upright(d), upright(d) t) [frac(partial f_1, partial x_2) dot(x)_2]\
 & = frac(upright(d), upright(d) t) [frac(partial f_1, partial x_1) dot(x)_1] + frac(upright(d), upright(d) t) [frac(partial f_1, partial x_2)] dot(x)_2 + frac(partial f_1, partial x_2) dot.double(x)_2\
 & = frac(upright(d), upright(d) t) [frac(partial f_1, partial x_1) dot(x)_1] + frac(upright(d), upright(d) t) [frac(partial f_1, partial x_2)] dot(x)_2 + frac(partial f_1, partial x_2) dot(f)_2 \( x_1 \, x_2 \) + frac(partial f_1, partial x_2) u\
 & = g \( x_1^(\( 0 tilde.op 2 \)) \, x_2 \, dot(x)_2 \) + frac(partial f_1, partial x_2) u \, $)

其中

#eqn("2.33", $ g \( x_1^(\( 0 tilde.op 2 \)) \, x_2 \, dot(x)_2 \) = frac(upright(d), upright(d) t) [frac(partial f_1, partial x_1) dot(x)_1] + frac(upright(d), upright(d) t) [frac(partial f_1, partial x_2)] dot(x)_2 + frac(partial f_1, partial x_2) dot(f)_2 \( x_1 \, x_2 \) . $)

根据(2.29)，由著名的反函数定理，状态变量$x_2$可以由(2.28)中的第一个方程显式且唯一地解出如下：

#eqn("2.34", $ x_2 = g_1 \( x_1 \, dot(x)_1 \) . $)

同时，由(2.31)并考虑到条件(2.29)，我们得到

#eqn("2.35", $ dot(x)_2 = [frac(partial f_1, partial x_2)]^(- 1) (dot.double(x)_1 - frac(partial f_1, partial x_1) dot(x)_1) . $)

借助上述关系(2.34)和(2.35)，我们可以将$g \( x_1^(\( 0 tilde.op 2 \)) \, x_2 \, dot(x)_2 \)$和$frac(partial f_1, partial x_2)$转化为仅关于$x_1^(\( 0 tilde.op 2 \))$的函数，即我们有

#eq0($ {f \( x_1^(\( 0 tilde.op 2 \)) \) eq.delta g \( x_1^(\( 0 tilde.op 2 \)) \, x_2 \, dot(x)_2 \)\
B \( x_1^(\( 0 tilde.op 1 \)) \) eq.delta frac(partial f_1 (x_1 \, x_2), partial x_2) . $)

因此，由(2.32)可知，原系统(2.28)等价地变换为以下三阶模型：

#eqn("2.36", $ accent(x, ⃛)_1 = f \( x_1^(\( 0 tilde.op 2 \)) \) + B \( x_1^(\( 0 tilde.op 1 \)) \) u . $)

若存在非空集合$bb(F)$使得

#eq0($ det B \( X \) eq.not 0 upright(" or ") oo \, thin forall X in bb(F) subset bb(R)^2 . $)

则这成为一个三阶子全驱系统[将在第二卷 Duan (2026b) 中考察]。特别地，若$bb(F) = bb(R)^2$，则它是一个三阶全局全驱系统，此时控制器可设计为

#eqn("2.37", $ u = - B^(- 1) \( x_1^(\( 0 tilde.op 1 \)) \) (a_(0 tilde.op 2) x_1^(\( 0 tilde.op 2 \)) + f \( x_1^(\( 0 tilde.op 2 \)) \) - v) \, $)

由此得到闭环系统

#eq0($ accent(x, ⃛)_1 + a_(0 tilde.op 2) x_1^(\( 0 tilde.op 2 \)) = v \, $)

其中$v$是标量外部信号，而参数向量

#eq0($ a_(0 tilde.op 2) = mat(delim: "[", a_0, a_1, a_2) $)

可以很容易地选取以使闭环系统稳定。

最后指出，上述控制器是可实现的，因为所需变量可通过下式获得

#eqn("2.38", $ {dot(x)_1 = f_1 \( x_1 \, x_2 \)\
dot.double(x)_1 = frac(partial f_1, partial x_1) dot(x)_1 + frac(partial f_1, partial x_2) (f_2 \( x_1 \, x_2 \) + x_3) \, $)

当原系统的状态可测时$triangle.filled.small.l$

*注 2.1* 本例系统不遵循严格反馈系统的三角结构，因此所提到的反步法一般不适用。此外，仅凭假设(2.29)，反馈线性化方法的条件也不满足。然而采用所提出的全驱系统方法，该问题得到了很好的解决，即获得了具有期望特征结构的线性时不变闭环系统。

=== 2.2.2 单阶全驱系统

仿射全驱系统

所谓单阶仿射全驱系统，最早由 Duan (2020a, 2021a) 引入，其形式如下：

#eqn("2.39", $ x^(\( n \)) = f \( x^(\( 0 tilde.op n - 1 \)) \, t \) + B \( x^(\( 0 tilde.op n - 1 \)) \, t \) u \, $)

其中$n gt.eq 1$为整数，$x in bb(R)^r$和$u in bb(R)^r$分别为状态向量和系统输入向量，$f \( x^(\( 0 tilde.op n - 1 \)) \, t \) in bb(R)^r$为分段连续向量函数，$B \( x^(\( 0 tilde.op n - 1 \)) \, t \) in bb(R)^(r times r)$为分段连续矩阵函数。

基于以下假设，上述系统(2.39)被称为全局全驱系统。

*假设 2.1* $upright("det") #h(0em) B (X \, t) eq.not 0$ 或 $oo \,$$forall X in bb(R)^(n r) \,$$t gt.eq 0 .$

当上述假设满足时，由 (2.39) 可得如下：

#eqn("2.40", $ u = B^(- 1) \( x^(\( 0 tilde.op n - 1 \)) \, t \) [x^(\( n \)) - f \( x^(\( 0 tilde.op n - 1 \)) \, t \)] . $)

这表明，从 FAS 模型可以显式求解控制向量。因此，FAS 模型便于处理控制问题也就不足为奇了。

当上述假设不满足时，我们可以得到一个子全驱系统，其在 Duan (2026b) 一书第二卷中处理。

非仿射全驱系统

所谓单阶非仿射全驱系统，首先在 Duan (2023b, 2023c) 中引入，具有如下形式：

#eqn("2.41", $ x^(\( n \)) = f \( x^(\( 0 tilde.op n - 1 \)) \, t \) + g \( x^(\( 0 tilde.op n - 1 \)) \, u \, t \) \, $)

其中 $x \,$$u$ 和 $f \( x^(\( 0 tilde.op n - 1 \)) \, t \)$ 如上所述，而 $g \( x^(\( 0 tilde.op n - 1 \)) \, u \, t \) in bb(R)^r$ 是分段连续向量函数。

由于以下假设，上述非仿射系统 (2.41) 被称为全局全驱系统。

*假设 2.2* 以下映射

#eqn("2.42", $ tilde(u) = g (X \, u \, t) $)

对所有 $u$ 和 $tilde(u)$，构成从 $X in bb(R)^(n r)$ 到 $t gt.eq 0$ 的同胚。

同样，当上述假设不满足时，我们可以得到一个非仿射子全驱系统，其在 Duan (2026b) 一书第二卷中处理。

传统处理

在相关研究的传统语境中，对于仿射全驱系统 (2.39)，由于假设 2.1，通常采用以下控制变换：

#eqn("2.43", $ hat(u) = f \( x^(\( 0 tilde.op n - 1 \)) \, t \) + B \( x^(\( 0 tilde.op n - 1 \)) \, t \) u . $)

类似地，对于非仿射全驱系统 (2.41)，由于假设 2.2，通常采用以下控制变换：

#eqn("2.44", $ hat(u) = f \( x^(\( 0 tilde.op n - 1 \)) \, t \) + g \( x^(\( 0 tilde.op n - 1 \)) \, u \, t \) . $)

基于上述两种控制变换，仿射全驱系统 (2.39) 和非仿射全驱系统 (2.41) 均被化为以下线性系统：

#eq0($ x^(\( n \)) = hat(u) . $)

*注 2.2* 在我们的 FAS 方法语境中，上述处理不被接受，原因如下：

#li([1.], [#set par(first-line-indent: 0pt); 更一般的形式 (2.39) 和 (2.41) 更容易处理一些更多的控制问题，例如通过简单地添加函数 $f \( x^(\( 0 tilde.op n - 1 \)) \, t \)$ 和 $B \( x^(\( 0 tilde.op n - 1 \)) \, t \)$ 或 $g \( x^(\( 0 tilde.op n - 1 \)) \, u \, t \)$ 的不确定项来进行鲁棒和自适应控制；])
#v(0.2em)
#li([2.], [#set par(first-line-indent: 0pt); 保持一般形式给出了一种 FAS 方法，它恰好是 Duan (2026b) 一书第二卷中所处理的子全驱系统方法的特例，也是 Duan (2027) 一书第三卷中所处理的单向连接全驱系统（UC-FASs）方法的特例；以及])
#v(0.2em)
#li([3.], [#set par(first-line-indent: 0pt); 更一般的形式 (2.39) 和 (2.41)，像状态空间模型一样，实际上表示动力系统的一般模型，特别是当上述两个假设不满足时。上述处理过早地偏离了发现当前用于控制的一般 FAS 方法。])
#v(0.2em)

=== 2.2.3 从物理到数学

一旦面对一个机理清晰的物理控制系统，为方便起见记为 $Sigma_(upright("physical"))$，为了建立该系统的模型，我们首先需要推导一组基本方程。

为了通过机理对物理系统建模，我们需要首先应用支配系统动力学的某些物理原理推导一组方程。这些原理包括但不限于牛顿定律、线动量与角动量定理、拉格朗日方程以及基尔霍夫电压或电流定律。通过应用这些定律得到的这组方程称为基本方程。为方便起见，令基本方程一般表示为

#eqn("2.45", $ alpha_i (z^((0 tilde.op n_1)) \, u^((0 tilde.op n_2)) \, t) = 0 \, quad i = 1 \, 2 \, dots.h \, kappa \, $)

其中 $alpha_i (dot.op)$，$i = 1 \, 2 \, dots.h \, kappa \,$ 是一组向量函数（通常是标量函数），$z$ 是系统中动力学变量的向量，而 $u$ 是控制变量的向量。我们特别指出，利用上述物理定律，所建立的 (2.45) 中的原始基本方程组大多数是二阶的，即 $n_1 = 2$，且 $n_2 lt.eq 2$[见 Duan (2020a)]。

当获得物理控制系统的一组基本方程后，我们可以通过重新整理该基本方程组进一步推导所需类型的模型。完成这一任务基本上有两种方法，即变量扩展法和变量消去法。前者产生控制系统的状态空间一阶模型，而后者给出高阶模型。

由于状态空间方法的流行，文献中几乎所有的物理控制系统模型最终都被转换为状态空间形式，这些形式本质上是一组一阶微分方程。由于 (2.45) 中的原始基本方程组大多数是二阶的，用于建模的状态空间方法本质上是一种变量扩展法。没有扩展变量，一组高阶微分方程根本无法等价地转化为一组一阶微分方程。

在半个多世纪的主导地位中，状态空间方法已被世界控制界完全接受。状态空间模型被视为普适的。控制科学家和工程师长期以来如此习惯于为遇到的任何理论或实际系统建立状态空间模型，尽管在大多数情况下，由物理定律最初建立的基本方程组 (2.45) 是二阶的，甚至可能已经是全驱的。

并不是说状态空间模型具有首要地位，尤其是在处理控制问题时。并不是说高阶模型必须从状态空间模型获得，许多这类模型首先应当直接从基本方程组获得。实际上，大多数 FAS 模型应当直接从建模过程中获得。

*注 2.3* 原始的物理 FAS 和欠驱动系统 (UASs) 都是二阶的。它们由执行器数量（或控制输入数量）与物理（通常是机械）系统中存在的自由度 (DOFs) 决定。因此，FAS 和 UAS 不能在数学上相互转化。然而，借助新定义的数学 FAS，许多 UAS 可以通过应用适当的微分同胚转化为 FAS。此外，广义意义上的 FAS 不再局限于二阶系统。它们在大多数情况下是高阶的，但在某些极端情况下，我们也可能有一阶 FAS。

== 2.3 多阶全局全驱系统

再次，让我们从一个例子开始。

=== 2.3.1 启发性示例

*例 2.3* 考虑以下动力系统：

#eqn("2.46", $ {dot(x)_1 = x_2 - 0.1 x_1 + u_1\
dot(x)_2 = x_3 - 0.01 x_2 - 0.5 x_2^3 - x_1 + u_2\
dot(x)_3 = - 0.3 x_3 + 0.1 tanh (x_3) - x_2 \, $)

该系统是通过舍弃输出方程和外部项 $epsilon (t)$ 从 Tréangle et al. (2019) 研究的一个系统得到的。

由 (2.46) 中的第三个方程，我们可以得到

#eqn("2.47", $ x_2 = - 0.3 x_3 + 0.1 tanh (x_3) - dot(x)_3 . $)

将其代入 (2.46) 中的第一个方程，产生

#eqn("2.48", $ dot(x)_1 = f_1 (x_1 \, x_3^((0 tilde.op 1))) + u_1 \, $)

其中

#eqn("2.49", $ f_1 (x_1 \, x_3^((0 tilde.op 1))) = - 0.3 x_3 + 0.1 tanh (x_3) - dot(x)_3 - 0.1 x_1 . $)

同时，对 (2.46) 中的第三个方程求导，并将 (2.46) 中的第二个方程代入所得结果，得到

#eq0($ dot.double(x)_3 & = - 0.3 dot(x)_3 + 0.1 (1 - tanh^2 x_3) dot(x)_3 - dot(x)_2\
 & = - 0.3 dot(x)_3 + 0.1 (1 - tanh^2 x_3) dot(x)_3 - x_3 + 0.01 x_2 + 0.5 x_2^3 + x_1 - u_2 . $)

再次，将 (2.47) 代入上述方程，得到

#eqn("2.50", $ dot.double(x)_3 = f_2 (x_1 \, x_3^((0 tilde.op 1))) - u_2 \, $)

其中

#eqn("2.51", $ f_2 (x_1 \, x_3^((0 tilde.op 1))) = x_1 + 1 / 100 (f_21 (x_3) + f_22 (x_3^((0 tilde.op 1)))) \, $)

其中

#eqn("2.52", $ f_21 (x_3) & = 1.35 x_3^2 (tanh x_3 - x_3) + 0.05 tanh^3 x_3\
 &  & - (0.45 tanh^2 x_3 + 100.3) x_3 + 0.1 tanh x_3 \, $)

#eqn("2.53", $ f_22 (x_3^((0 tilde.op 1))) & = - 50 dot(x)_3^3 - 45 x_3 dot(x)_3^2 - (13.5 x_3^2 + 21) dot(x)_3\
 &  & + (9 x_3 + 15 dot(x)_3) dot(x)_3 tanh x_3 - 11.5 dot(x)_3 tanh^2 x_3 . $)

结合 (2.48) 和 (2.50)，得到

#eqn("2.54", $ mat(delim: "[", dot(x)_1; dot.double(x)_3) = mat(delim: "[", f_1 (x_1 \, x_3^((0 tilde.op 1))); f_2 (x_1 \, x_3^((0 tilde.op 1)))) + mat(delim: "[", 1, 0; 0, - 1) mat(delim: "[", u_1; u_2) . $)

应用以下控制器

#eqn("2.55", $ mat(delim: "[", u_1; u_2) = - mat(delim: "[", 1, 0; 0, - 1) (mat(delim: "[", f_1 (x_1 \, x_3^((0 tilde.op 1))); f_2 (x_1 \, x_3^((0 tilde.op 1)))) + mat(delim: "[", a_1 x_1; b_1 dot(x)_3 + b_0 x_3)) $)

应用于系统 (2.54)，得到线性闭环系统

#eqn("2.56", $ {dot(x)_1 + a_1 x_1 = 0\
dot.double(x)_3 + b_1 dot(x)_3 + b_0 x_3 = 0 \, $)

其中 $a_1$ 和 $b_0 \, b_1$ 均为正标量。一旦由 (2.56) 得到 $x_1$ 和 $x_3^((0 tilde.op 1))$，我们便可由 (2.47) 得到 $x_2$，由于 $x_1$ 和 $x_3^((0 tilde.op 1))$ 均收敛到零，$x_2$ 显然也收敛到零。$triangle.filled.small.l$

=== 2.3.2 多阶全驱系统

仿射多阶全驱系统

系统 (2.54) 称为系统 (2.46) 的多阶全驱系统模型。一般地，仿射多阶全驱系统首先由 Duan (2021g) 引入，具有如下形式：

#eqn("2.57", $ mat(delim: "[", x_1^((mu_1)); x_2^((mu_2)); dots.v; x_eta^((mu_eta))) = mat(delim: "[", f_1 (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, t); f_2 (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, t); dots.v; f_eta (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, t)) + B (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, t) u \, $)

其中 $mu_k \,$$k = 1 \, 2 \, dots.h \, eta \,$ 是一组整数，$x_k in bb(R)^(r_k) \,$$k = 1 \, 2 \, dots.h \, eta \,$ 是一组适当维数的向量，$r_k \,$$k = 1 \, 2 \, dots.h \, eta \,$ 是一组满足下式的互异整数

#eqn("2.58", $ r_1 + r_2 + dots.h.c + r_eta = r . $)

进一步，$f_k (dot.op) in bb(R)^(r_k) \,$$k = 1 \, 2 \, dots.h \, eta \,$ 是一组分段连续的非线性向量函数，$B (dot.op) in bb(R)^(r times r)$ 是一个分段连续的矩阵函数，二者均关于 $x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \,$ 和 $t gt.eq 0$。

若我们引入

#eq0($ 𝜘_0 = r_1 mu_1 + r_2 mu_2 + dots.h.c + r_eta mu_eta \, $)

则当如下假设满足时，上述系统 (2.57) 称为全局多阶全驱系统：

*假设 2.3* $upright("det") #h(0em) B (X \, t) eq.not 0$ 或 $oo$，对 $X in bb(R)^(𝜘_0) \,$ 和 $t gt.eq 0 .$。

若我们记

#eq0($ f (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, t) = mat(delim: "[", f_1 (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, t); f_2 (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, t); dots.v; f_eta (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, t)) \, $)

则系统 (2.57) 可紧凑地写为

#eqn("2.59", $ x_k^((mu_k)) |_(k = 1 tilde.op eta) = f (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, t) + B (dot.op) u . $)

显然，在 $eta = 1$ 的情形下，上述全驱系统模型 (2.57) 或 ( 2.59) 退化为 (2.39) 的形式。

当上述假设 2.3 满足时，可由 (2.59) 得到如下：

#eqn("2.60", $ u = B^(- 1) (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, t) [x_k^((mu_k)) |_(k = 1 tilde.op eta) - f (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, t)] . $)

再次说明，由全驱系统模型可以显式求解控制向量。这种能够显式求解控制向量的模型无疑便于处理控制问题。下一章将充分证明这一点。

当非线性不确定性、未知参数和干扰被加入到这些基本全驱系统中时，便产生了鲁棒控制、自适应控制以及干扰抑制控制问题，这些问题已在 Duan (2021c, 2021d, 2021e, 2021f) 中得到研究（另见第 4 章和第 5 章）。

非仿射多阶全驱系统

非仿射多阶全驱系统首先由 Duan (2023b, 2023c) 引入，具有如下形式：

#eqn("2.61", $ mat(delim: "[", x_1^((mu_1)); x_2^((mu_2)); dots.v; x_eta^((mu_eta))) = mat(delim: "[", f_1 (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, t); f_2 (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, t); dots.v; f_eta (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, t)) + g (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, u \, t) \, $)

其中 $g (dot.op) in bb(R)^r$ 是一个分段连续的非线性向量函数，而所有其他变量均如上所述。

如果作如下假设，则称该系统为全局非仿射多阶全驱系统：

*假设 2.4* 如下映射

#eqn("2.62", $ tilde(u) = g (X \, u \, t) \, $)

对所有 $u$ 和 $tilde(u)$，从 $X in bb(R)^(𝜘_0)$ 到 $t gt.eq 0$ 构成同胚。

类似地，非仿射全驱系统 (2.61) 也可以紧凑地写为

#eqn("2.63", $ x_k^((mu_k)) |_(k = 1 tilde.op eta) = f (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, t) + g (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, u \, t) . $)

显然，在 $eta = 1$ 的情形下，上述全驱系统模型 (2.61) 或 (2.63) 退化为 (2.41) 的形式。

我们还要指出，当上述假设 2.4 满足时，我们也可以从非仿射全驱系统 (2.63) 得到控制向量的显式表达式。一般来说，我们可以得出结论：全局全驱系统可以表示为

#eqn("2.64", $ h (x_k^((0 tilde.op mu_k)) |_(k = 1 tilde.op eta) \, t) = u \, $)

其中 $h (dot.op)$ 是与 $u$ 同维数的某个适当向量函数。

*注 2.4* 关于全驱系统的建模，一般有两种方式。一种是通过利用现有物理定律进行机理建模，例如牛顿第二定律、拉格朗日运动方程和基尔霍夫定律等。另一种是通过将状态空间模型转换为全驱系统模型。后者是全驱系统方法中的关键步骤，并将在本书中频繁展示。

== 2.4 线性时不变全驱系统

=== 2.4.1 全驱系统能控标准型

考虑如下状态空间形式的线性系统：

#eqn("2.65", $ dot(x) = A x + B u \, $)

其中 $x in bb(R)^n$ 和 $u in bb(R)^r$ 分别是状态向量和输入向量，且 $A in bb(R)^(n times n)$ 和 $B in bb(R)^(n times r)$ 是系数矩阵。

单输入情形

考虑如下形式的 LTI 单输入系统：

#eqn("2.66", $ dot(x) = A x + b u \, $)

其中 $x in bb(R)^n$ 和 $u in bb(R)$ 分别是系统状态向量和系统输入，且 $A in bb(R)^(n times n) \,$$b in bb(R)^n$ 是系统矩阵。记系统 (2.66) 的特征多项式

#eqn("2.67", $ det (s I - A) = alpha (s) = s^n + alpha_(n - 1) s^(n - 1) + dots.h.c + alpha_1 s + alpha_0 . $)

于是有如下基本结果。

*命题 2.1* 系统 (2.66) 能控当且仅当如下能控性矩阵

#eq0($ Q_c = mat(delim: "[", b, A b, dots.h.c, A^(n - 1) b) $)

可逆。进一步，定义

#eqn("2.68", $ P = Q_c mat(delim: "[", alpha_1, dots.h.c, alpha_(n - 1), 1; dots.v, dots.down, dots.down, ; alpha_(n - 1), thin dots.down, , ; 1, , , ) \, $)

则在坐标变换 $macron(x) = P^(- 1) x \,$ 下，系统(2.66)可转化为Luenberger能控标准型

#eqn("2.69", $ dot(macron(x)) = A_c macron(x) + b_c u \, $)

其中

#eqn("2.70", $ A_c = mat(delim: "[", 0, 1, , ; dots.v, , dots.down, ; 0, , , 1; - alpha_0, - alpha_1, dots.h.c, - alpha_(n - 1)) \, thin b_c = mat(delim: "[", 0; dots.v; 0; 1) . $)

基于上述命题，我们可以进一步得到以下结果，它揭示了系统(2.66)的能控性与其FAS表示之间的关系。

*定理 2.1* 系统(2.66)能控，当且仅当它可以等价地转化为以下线性FAS：

#eqn("2.71", $ z^((n)) + alpha_(n - 1) z^((n - 1)) + dots.h.c + alpha_1 dot(z) + alpha_0 z = u \, $)

其中 $alpha_i \,$，$i = 0 \, 1 \, dots.h \, n - 1 \,$ 由(2.67)给出。

*证明* 首先，根据命题2.1，系统(2.66)能控，当且仅当坐标变换 $x = P macron(x) \,$ 可逆，其中 $P$ 由(2.68)给出，并且在该变换下系统(2.66)化为Luenberger能控标准型(2.69)–(2.70)。

其次，将上述Luenberger能控标准型(2.69)–(2.70)改写为如下形式

#eqn("2.72", $ {dot(macron(x))_1 = macron(x)_2\
dot(macron(x))_2 = macron(x)_3\
#h(2em) dots.v\
dot(macron(x))_(n - 1) = macron(x)_n\
dot(macron(x))_n = - alpha_0 macron(x)_1 - alpha_1 macron(x)_2 - dots.h.c - alpha_(n - 1) macron(x)_n + u . $)

若记 $z = macron(x)_1 \,$，则(2.72)的前 $n - 1$ 个方程给出

#eqn("2.73", $ macron(x)_i = z^((i - 1)) \, thin i = 1 \, 2 \, dots.h \, n . $)

将(2.73)代入(2.72)的最后一个方程得到FAS(2.71)。最后，鉴于上述过程可逆，证明完成 $quad square.stroked.tiny$

上述结果表明，上述单阶FAS(2.71)可视为单输入LTI系统(2.66)的能控标准型。

多输入情形

让我们考虑LTI多输入系统

#eqn("2.74", $ dot(x) = A x + B u \, $)

其中 $x in bb(R)^n$ 和 $u in bb(R)^r$ 分别为状态向量和输入向量，且 $A in bb(R)^(n times n) \,$、$B in bb(R)^(n times r)$ 为系统矩阵。

与命题2.1类似，我们有以下结果。

*命题 2.2* 系统(2.74)能控，当且仅当存在可逆状态变换 $hat(x) = P x$，它将系统(2.74)转化为以下Luenberger能控标准型：

#eqn("2.75", $ dot(hat(x)) = hat(A)_c hat(x) + hat(B)_c u \, $)

其中

#eqn("2.76", $ hat(A)_c = mat(delim: "[", hat(A)_11, dots.h.c, hat(A)_(1 r); dots.v, dots.down, dots.v; hat(A)_(r 1), dots.h.c, hat(A)_(r r)) \, thin hat(B)_c = mat(delim: "[", hat(B)_1; hat(B)_2; dots.v; hat(B)_r) \, $)

其中

#eq0($ hat(A)_(i i) & = mat(delim: "[", 0, 1, , ; dots.v, , dots.down, ; 0, , , 1; - alpha_(i i)^0, - alpha_(i i)^1, dots.h.c, - alpha_(i i)^(mu_i - 1)) in bb(R)^(mu_i times mu_i) \,\
hat(A)_(i j) & = mat(delim: "[", 0, dots.h.c, 0; dots.v, , dots.v; 0, dots.h.c, 0; - alpha_(i j)^0, dots.h.c, - alpha_(i j)^(mu_j - 1)) in bb(R)^(mu_i times mu_j) \, thin i eq.not j \,\
hat(B)_i & = mat(delim: "[", 0, dots.h.c, 0, 0, 0, dots.h.c, 0; dots.v, , dots.v, dots.v, dots.v, , dots.v; 0, dots.h.c, 0, 0, 0, dots.h.c, 0; 0, , 0, 1, b_(i \, i + 1), dots.h.c, b_(i \, r)) in bb(R)^(mu_i times r) . $)

事实上，寻找这种变换矩阵 $P$ 的步骤可给出如下。

*算法 2.1* 设 $mu_i \,$$i = 1 \, 2 \, dots.h \, r$ 为系统 (2.74) 的能控性指数。

#li([Step 1.], [#set par(first-line-indent: 0pt); 对能控性矩阵中的列重新排序 #parbreak #eqn("2.77", $ Q_c = mat(delim: "[", B, A B, dots.h.c, A^(n - 1) B) $) #parbreak 得到 #parbreak #eqn("2.78", $ {macron(Q)_c = mat(delim: "[", macron(Q)_(c 1), macron(Q)_(c 2), dots.h.c, macron(Q)_(c r))\
macron(Q)_(c i) = mat(delim: "[", b_i, A b_i, dots.h.c, A^(mu_i - 1) b_i) \, thin i = 1 \, 2 \, dots.h \, r \, $) #parbreak 其中 $b_i$ 是输入矩阵 $i$ 的第 $B$ 列。])
#v(0.2em)
#li([Step 2.], [#set par(first-line-indent: 0pt); 因此，由 (2.78) 给出的 $macron(Q)_c$ 是非奇异的。求 #parbreak #eqn("2.79", $ macron(Q)_c^(- 1) = mat(delim: "[", macron(q)_10^(upright(T)); dots.v; macron(q)_(1 \, mu_1 - 1)^(upright(T)); dots.v; macron(q)_(r 0)^(upright(T)); dots.v; macron(q)_(r \, mu_r - 1)^(upright(T))) \, $) #parbreak 其中 $macron(q)_(i j) in bb(R)^n \,$$i = 1 \, 2 \, dots.h \, r \,$$j = 0 \, 1 \, dots.h \, mu_i - 1 .$])
#v(0.2em)
#li([Step 3.], [#set par(first-line-indent: 0pt); 构造变换矩阵 $P$ 为 #parbreak #eqn("2.80", $ P = mat(delim: "[", macron(q)_(1 \, mu_1 - 1)^(upright(T)); macron(q)_(1 \, mu_1 - 1)^(upright(T)) A; dots.v; macron(q)_(1 \, mu_1 - 1)^(upright(T)) A^(mu_1 - 1); dots.v; macron(q)_(r \, mu_r - 1)^(upright(T)); macron(q)_(r \, mu_r - 1)^(upright(T)) A; dots.v; macron(q)_(r \, mu_r - 1)^(upright(T)) A^(mu_r - 1)) . $)])
#v(0.2em)

与定理 2.1 平行地，对于线性时不变多输入系统 (2.74)，我们也有以下结果。

*定理 2.2* 系统 (2.74) 是能控的，当且仅当它可以等价地转换为以下线性多阶全驱系统：

#eqn("2.81", $ z_k^((mu_k))|_(k = 1 tilde.op r) = tilde(L) z_k^((0 tilde.op mu_k - 1))|_(k = 1 tilde.op r) + tilde(B) u \, $)

其中 $mu_k \,$$k = 1 \, 2 \, dots.h \, r \,$ 是一组满足

#eq0($ mu_1 + mu_2 + dots.h.c + mu_r = n \, $)

$z = \[ z_1 \, z_2 \, dots.h.c \, z_r \]^(upright(T)) in bb(R)^r$ 是某个满足以下条件的向量

#eqn("2.82", $ x = T z_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op r) \, $)

对某个非奇异矩阵 $T in bb(R)^(n times n)$。此外，若系统 (2.74) 被化为 Luenberger 能控标准型 (2.75)–(2.76)，则

#eqn("2.83", $ tilde(L) & = mat(delim: "[", - alpha_11^0, dots.h.c, - alpha_11^(mu_1 - 1), dots.h.c, - alpha_(1 r)^0, dots.h.c, - alpha_(1 r)^(mu_r - 1); - alpha_21^0, dots.h.c, - alpha_21^(mu_1 - 1), dots.h.c, - alpha_(2 r)^0, dots.h.c, - alpha_(2 r)^(mu_r - 1); dots.v, , dots.v, , dots.v, dots.h.c, dots.v; - alpha_(r 1)^0, dots.h.c, - alpha_(r 1)^(mu_1 - 1), dots.h.c, - alpha_(r r)^0, dots.h.c, - alpha_(r r)^(mu_r - 1)) \,\
tilde(B) & = mat(delim: "[", 1, b_12, b_13, dots.h.c, b_(1 r); #none, 1, b_23, dots.h.c, b_(2 r); #none, , 1, dots.h.c, b_(3 r); #none, , , dots.down, dots.v; #none, , , , 1) \, $)

且状态变量 $z_k^((0 tilde.op mu_k - 1))|_(k = 1 tilde.op r)$ 由下式给出：

#eqn("2.84", $ z_k^((0 tilde.op mu_k - 1)) = hat(x)_(k \, 1 tilde.op mu_k) \, thin k = 1 \, 2 \, dots.h \, r . $)

*证明* 首先，根据命题 2.2，系统 (2.74) 能控当且仅当它可以等价地通过坐标变换 $x = P macron(x) \,$（其中 $P$ 由 (2.80) 给出且可逆）化为 Luenberger 能控标准型 (2.75)–(2.76)。

其次，根据标准型 (2.75)–(2.76)，状态向量 $hat(x)$ 和控制向量 $u$ 可划分为

#eq0($ hat(x) = mat(delim: "[", hat(x)_1; hat(x)_2; dots.v; hat(x)_r) \, thin u = mat(delim: "[", u_1; u_2; dots.v; u_r) \, $)

其中

#eq0($ hat(x)_i = mat(delim: "[", hat(x)_(i 1), hat(x)_(i 2), dots.h.c, hat(x)_(i mu_i))^(upright(T)) in bb(R)^(mu_i) $)

且 $mu_i$，$i = 1 \, 2 \, dots.h \, r \,$ 满足

#eq0($ mu_1 + mu_2 + dots.h.c + mu_r = n . $)

因此，我们可以将 (2.75)–(2.76) 改写为以下显式形式：

#eqn("2.85", $ {dot(hat(x))_(k 1) = hat(x)_(k 2)\
dot(hat(x))_(k 2) = hat(x)_(k 3)\
#h(2em) dots.v\
dot(hat(x))_(k \, mu_k - 1) = hat(x)_(k mu_k)\
dot(hat(x))_(k mu_k) = - sum_(i = 1)^(mu_k) alpha_(k k)^(i - 1) hat(x)_(k i) - sum_(i = 1 \, i eq.not k)^r sum_(j = 1)^(mu_i) alpha_(k i)^(j - 1) hat(x)_(i j)\
#h(2em) quad quad + u_k + sum_(l = k + 1)^r b_(k l) u_l \, thin k = 1 \, 2 \, dots.h \, r . $)

于是，由 (2.85) 的前 $mu_k - 1$ 个方程可得以下关系成立：

#eqn("2.86", $ {hat(x)_(k 2) = dot(hat(x))_(k 1)\
hat(x)_(k 3) = dot.double(hat(x))_(k 1)\
#h(2em) dots.v\
hat(x)_(k mu_k) = hat(x)_(k 1)^((mu_k - 1)) \, thin k = 1 \, 2 \, dots.h \, r \, $)

将上述结果代入 (2.85) 的最后一个方程，得到

#eqn("2.87", $ &  & hat(x)_(k 1)^((mu_k)) = - sum_(i = 1)^(mu_k) alpha_(k k)^(i - 1) hat(x)_(k 1)^((i - 1))\
 &  & quad #h(2em) quad - sum_(i = 1 \, i eq.not k)^r sum_(j = 1)^(mu_i) alpha_(k i)^(j - 1) hat(x)_(i 1)^((j - 1)) + u_k + sum_(l = k + 1)^r b_(k l) u_l \, thin k = 1 \, 2 \, dots.h \, r . $)

最后，定义

#eq0($ z_k = hat(x)_(k 1) \, thin k = 1 \, 2 \, dots.h \, r . $)

将其与 (2.86) 中的方程结合，得到变换 (2.84)，或者等价地，

#eqn("2.88", $ hat(x)_(k j) = z_k^((j - 1)) \, thin j = 1 \, 2 \, dots.h \, mu_k \, thin k = 1 \, 2 \, dots.h \, r . $)

将这些代入式 (2.87) 即产生多阶全驱系统 (2.81)。注意上述过程是可逆的。证明至此完成。$quad square.stroked.tiny$

假设在 $eta$$eta lt.eq r$ 中有 $mu_k \,$（$k = 1 \, 2 \, dots.h \, r \,$）个互不相同的整数，不失一般性，假设它们为 $mu_k \,$$k = 1 \, 2 \, dots.h \, eta .$ 通过将 (2.81) 中具有相同最高微分阶数的方程合并在一起，我们可以将线性 FAS (2.81) 写成以下多阶全局 FAS：

#eqn("2.89", $ z_k^((mu_k))|_(k = 1 tilde.op eta) = hat(L) z_k^((0 tilde.op mu_k - 1))|_(k = 1 tilde.op eta) + hat(B) u \, $)

其也可以更显式地写为

#eqn("2.90", $ mat(delim: "[", z_1^(\( mu_1 \)); z_2^(\( mu_2 \)); dots.v; z_eta^(\( mu_eta \))) = mat(delim: "[", hat(L)_1 z_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta); hat(L)_2 z_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta); dots.v; hat(L)_eta z_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta)) + hat(B) u \, $)

其中 $1 lt.eq eta lt.eq r$ 是整数，$mu_k \,$$k = 1 \, 2 \, dots.h \, eta \,$ 是一组互不相同的整数，$z_k in bb(R)^(r_k) \,$$k = 1 \, 2 \, dots.h \, eta \,$ 是一组状态向量，且 $r_k \,$$k = 1 \, 2 \, dots.h \, eta \,$ 是一组满足以下条件的互不相同的整数：

#eqn("2.91", $ r_1 + r_2 + dots.h.c + r_eta = r . $)

#eq0($ hat(L) = mat(delim: "[", hat(L)_1; hat(L)_2; dots.v; hat(L)_eta) \, thin hat(L)_k in bb(R)^(r_k times n) \, $)

且 $hat(B) in bb(R)^(r times r)$ 是常数非奇异矩阵。

上述结果表明，LTI FAS (2.81) 或 (2.89) 可视为多输入 LTI 系统 (2.74) 的能控标准型。

上述结果首先在 Duan (2020b) 中基于系统 (2.65) 的能控性形式得到证明。Duan and Zhou (2022) 给出了该证明的频域版本。Duan and Zhou (2022) 揭示，整数 $mu_k \,$$k = 1 \, 2 \, dots.h \, eta \,$ 实际上是系统 (2.65) 的能控性指数。上述结果的离散时间版本可见于 Duan (2022f)。

上述结果是线性系统理论的一项基础性贡献。其重要性体现在以下两个方面：

#li([1.], [#set par(first-line-indent: 0pt); 它实际上揭示出，全驱系统确实是一般多变量线性系统的一种标准能控性形式，而这种形式无法在状态空间框架内导出。])
#v(0.2em)
#li([2.], [#set par(first-line-indent: 0pt); 它提供了一种自然、极其简单且鲁棒的方式，通过极点配置来实现线性系统的控制。])
#v(0.2em)

为清楚说明上述第二点，让我们考虑基于所导出的全驱系统模型对线性时不变系统进行控制。

=== 2.4.2 特征结构配置

事实上，基于全驱系统模型 (2.89)，我们可以立即提出完全解耦控制器

#eq0($ {u = hat(B)^(- 1) (mat(delim: "[", u_1^(*); u_2^(*); dots.v; u_eta^(*)) - hat(L) z_k^((0 tilde.op mu_k - 1))|_(k = 1 tilde.op eta))\
u_k^(*) = - A_(k \, 0 tilde.op mu_k - 1) z_k^((0 tilde.op mu_k - 1)) \, thin k = 1 \, 2 \, dots.h \, eta \, $)

由此得到以下一组线性时不变闭环系统：

#eqn("2.92", $ z_k^((mu_k)) + A_(k \, 0 tilde.op mu_k - 1) z_k^((0 tilde.op mu_k - 1)) = 0 \, thin k = 1 \, 2 \, dots.h \, eta \, $)

其中 $A_(k \, 0 tilde.op mu_k - 1) \,$$k = 1 \, 2 \, dots.h \, eta \,$ 是一系列适当维数的矩阵，它们使 (2.92) 中的系统稳定。

一旦通过求解 (2.92) 中的线性时不变系统组得到子向量 $z_k^((0 tilde.op mu_k - 1)) \,$$k = 1 \, 2 \, dots.h \, eta \,$，或者等价地得到整体状态向量 $z_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta)$，则系统 $x$ 的原始状态向量可通过状态变换 $hat(x) = P x$ 和 (2.88) 给出为

#eqn("2.93", $ {x = P^(- 1) mat(delim: "[", hat(x)_1; hat(x)_2; dots.v; hat(x)_r) \, thin hat(x)_i in bb(R)^(mu_i)\
hat(x)_i = mat(delim: "[", hat(x)_(i 1), hat(x)_(i 2), dots.h.c, hat(x)_(i mu_i))^(upright(T))\
hat(x)_(i \, 1 tilde.op mu_i) = z_i^((0 tilde.op mu_i - 1)) \, thin i = 1 \, 2 \, dots.h \, r . $)

=== 2.4.3 例

考虑以下线性系统 [见 Chen (1995) 中的习题 8.13]：

#eqn("2.94", $ dot(x) = mat(delim: "[", 0, 1, 0, 0; 0, 0, 1, 0; - 3, 1, 2, 3; 2, 1, 0, 0) x + mat(delim: "[", 0, 0; 0, 0; 1, 2; 0, 2) u . $)

在确认系统 (2.94) 的能控性之后，发现能控性指数为 $mu_1 = 3$ 和 $mu_2 = 1 .$ 执行算法 2.1 中的前两步，我们得到

#eq0($ macron(Q)_c & = mat(delim: "[", b_1, A b_1, A^2 b_1, b_2) = mat(delim: "[", 0, 0, 1, 0; 0, 1, 2, 0; 1, 2, 5, 2; 0, 0, 1, 2) \,\
macron(Q)_c^(- 1) & = mat(delim: "[", 0, - 2, 1, - 1; - 2, 1, 0, 0; 1, 0, 0, 0; - 1 / 2, 0, 0, 1 / 2) = mat(delim: "[", macron(q)_10^(upright(T)); macron(q)_11^(upright(T)); macron(q)_12^(upright(T)); macron(q)_20^(upright(T))) . $)

完成算法 2.1 中的最后一步，得到变换矩阵为

#eqn("2.95", $ P = mat(delim: "[", macron(q)_12^(upright(T)); macron(q)_12^(upright(T)) A; macron(q)_12^(upright(T)) A^2; macron(q)_20^(upright(T))) = mat(delim: "[", 1, 0, 0, 0; 0, 1, 0, 0; 0, 0, 1, 0; - 1 / 2, 0, 0, 1 / 2) . $)

因此，通过状态变换 $hat(x) = P x \,$，系统 (2.94) 可以等价地转换为以下能控标准型：

#eq0($ dot(hat(x)) = mat(delim: "[", 0, 1, 0, 0; 0, 0, 1, 0; 0, 1, 2, 6; 1, 0, 0, 0) hat(x) + mat(delim: "[", 0, 0; 0, 0; 1, 2; 0, 1) u . $)

应用定理 2.2，我们得到系统 (2.94) 的全驱系统模型为

#eq0($ z_k^((mu_k))|_(k = 1 tilde.op 2) = L_z z_k^((0 tilde.op mu_k - 1))|_(k = 1 tilde.op 2) + B_z u \, $)

或

#eq0($ mat(delim: "[", accent(z, ⃛)_1; dot(z)_2) = L_z mat(delim: "[", z_1^((0 tilde.op 2)); z_2) + B_z u \, $)

其中

#eqn("2.96", $ mat(delim: "[", z_1^((0 tilde.op 2)); z_2) = mat(delim: "[", hat(x)_(1 tilde.op 3); hat(x)_4) \, $)

并且

#eq0($ L_z = mat(delim: "[", 0, 1, 2, 6; 1, 0, 0, 0) \, thin B_z = mat(delim: "[", 1, 2; 0, 1) . $)

于是，控制器可以很容易地设计为

#eq0($ u & = - B_z^(- 1) (L_z + mat(delim: "[", a_0, a_1, a_2, 0; 0, 0, 0, b_0)) mat(delim: "[", z_1^((0 tilde.op 2)); z_2)\
 & = - B_z^(- 1) (L_z + mat(delim: "[", a_0, a_1, a_2, 0; 0, 0, 0, b_0)) mat(delim: "[", hat(x)_(1 tilde.op 3); hat(x)_4) \, $)

由此得到如下一组闭环系统：

#eq0($ accent(z, ⃛)_1 + a_(0 tilde.op 2) z_1^((0 tilde.op 2)) & = 0 \,\
dot(z)_2 + b_0 z_2 & = 0 \, $)

其中 $a_0 \, a_1 \, a_2$ 和 $b_0$ 是一组任意数，选取它们使上述闭环系统稳定。

一旦获得 $z_1^((0 tilde.op 2))$ 和 $z_2$，便可通过变换 $x_(1 tilde.op 4)$ 和 (2.96) 获得 $x = P^(- 1) hat(x)$。

=== 2.4.4 替代解法

频域解法

本节上述处理是在时域中进行的。事实上，Duan and Zhou (2022) 也在频域中给出了平行的处理。

考虑线性系统在频域中的另一种内部描述，即多项式矩阵描述（PMD），其形式为

#eqn("2.97", $ P \( s \) Z \( s \) = Q \( s \) U \( s \) \, $)

其中 $Z \( s \)$ 是 $z \( t \) in bb(R)^q$ 的拉普拉斯变换，称为广义状态向量，而 $P \( s \) in bb(R)^(q times q) \( s \)$ 和 $Q \( s \) in bb(R)^(q times r) \( s \)$ 是某些多项式矩阵。一般地，我们有 $q gt.eq r .$ 首先给出如下定义。

*定义 2.1* 若 $q = r$ 且 $Q \( s \) = Q_0$ 为非奇异常数矩阵，则称 PMD (2.97) 是全驱的；若 $q > r$，或者 $q = r$ 但 $Q \( s \)$ 不是非奇异常数矩阵，则称其为欠驱的。

因此，频域中的全驱系统具有如下形式：

#eqn("2.98", $ P \( s \) Z \( s \) = Q_0 U \( s \) \, thin det Q_0 eq.not 0 . $)

若对 PMD (2.97) 施加状态反馈，则闭环系统为 $(P \( s \) - Q \( s \) K \( s \)) Z \( s \) = 0 \,$，其特征方程由下式给出：

#eq0($ gamma_(upright(c)) \( s \) eq.delta det (P \( s \) - Q \( s \) K \( s \)) = 0 . $)

一旦得到形如 (2.98) 的全驱 PMD，便可设计状态反馈控制器

#eqn("2.99", $ U \( s \) = Q_0^(- 1) (P \( s \) - P_(upright(c)) \( s \)) Z \( s \) \, $)

其中 $P_(upright(c)) \( s \)$ 是任意具有期望根的多项式矩阵。显然，将控制器 (2.99) 应用于全驱 PMD (2.98) 可得到如下闭环系统：

#eq0($ P_(upright(c)) \( s \) Z \( s \) = 0 . $)

因此，闭环系统的特征多项式

#eq0($ gamma_(upright(c)) \( s \) = det P_(upright(c)) \( s \) $)

可以任意配置。最终，对于全驱 PMD，极点配置变得极其容易。

对零初始条件下的状态空间模型 (2.65) 取拉普拉斯变换，可得

#eqn("2.100", $ (s I_n - A) X \( s \) = B U \( s \) \, $)

这正是 PMD (2.98) 的形式，其中

#eqn("2.101", $ (P \( s \) \, Q_0) = (s I_n - A \, B) . $)

类似地，对零初始条件下的高阶 FAS 模型 (2.81) 取拉普拉斯变换，我们立即得到定理 2.2 的如下解释。

*推论 2.1* 线性系统 (2.65) 是能控的，当且仅当存在非奇异矩阵 $T in bb(R)^(n times n)$，使得 $(Z \( s \) \, U \( s \))$（其中 $z in bb(R)^r$ 由 (2.82) 给出）满足全驱 PMD

#eqn("2.102", $ P \( s \) Z \( s \) = B_0 U \( s \) \, $)

其中 $P \( s \) in bb(R)^(r times r) \( s \)$ 是某个多项式矩阵，且 $B_0 in bb(R)^(r times r)$ 是方上三角矩阵，其对角元素均为 1。

一般而言，PMD (2.100) 是欠驱动的，因为 $Q \( s \) = B$ 一般不是方阵。平行地，我们关注如下问题。

*问题 2.1* 设欠驱动 PMD (2.100) 是能控的。求一个线性变换

#eqn("2.103", $ X \( s \) = R \( s \) Z \( s \) \, thin R \( s \) in bb(R)^(n times r) \( s \) \, $)

在该变换下，欠驱动 PMD (2.100) 等价地变换为形如 (2.102) 的全驱 PMD，且 $det B_0 eq.not 0$。

上述问题已由 Duan and Zhou (2022) 完全解决。具体而言，我们已证明，一个能控的一阶线性状态空间系统模型可以等价地变换为一个全驱 PMD 模型，其时域表达式正是高阶 FAS 模型。该结果是在 RCF 中的分母矩阵为列既约的条件下，利用系统传递函数矩阵的右互质分解（RCF）得到的。这一频率版本是对时域版本的补充，并揭示了一阶线性状态空间系统模型的能控性与其 PMD 模型的全驱性之间的联系。连续时间与离散时间线性系统均被考虑。还给出了一些数值例子，以说明所提出方法的有效性。

通过 Hessenberg 形式的求解

一个上 Hessenberg 形式的 LTI 系统如下所示 Duan (2001)：

#eqn("2.104", $ dot(x) = H_A x + H_B u \, $)

其中 $u in bb(R)^r$ 是控制向量，

#eq0($ x = mat(delim: "[", x_mu^(upright(T)), x_(mu - 1)^(upright(T)), dots.h.c, x_1^(upright(T)))^(upright(T)) in bb(R)^n $)

是状态向量，其中 $x_i in bb(R)^(n_i) \,$$i = 1 \, 2 \, dots.h \, mu \,$ 是一组向量。进一步，

#eqn("2.105", $ H_A & = mat(delim: "[", H_(mu \, mu), H_(mu \, mu - 1), dots.h.c, H_(mu \, 2), H_(mu \, 1); H_(mu - 1), H_(mu - 1 \, mu - 1), dots.h.c, H_(mu - 1 \, 2), H_(mu - 1 \, 1); 0, H_(mu - 2), dots.h.c, H_(mu - 2 \, 2), H_(mu - 2 \, 1); dots.v, dots.down, dots.down, dots.v, dots.v; 0, dots.h.c, 0, H_1, H_(1 \, 1)) in bb(R)^(n times n) \,\
H_B & = mat(delim: "[", H_mu^(upright(T)), 0, 0, dots.h.c, 0)^(upright(T)) in bb(R)^(n times r) \, $)

#eqn("2.106", $ H_A & = mat(delim: "[", H_(mu \, mu), H_(mu \, mu - 1), dots.h.c, H_(mu \, 2), H_(mu \, 1); H_(mu - 1), H_(mu - 1 \, mu - 1), dots.h.c, H_(mu - 1 \, 2), H_(mu - 1 \, 1); 0, H_(mu - 2), dots.h.c, H_(mu - 2 \, 2), H_(mu - 2 \, 1); dots.v, dots.down, dots.down, dots.v, dots.v; 0, dots.h.c, 0, H_1, H_(1 \, 1)) in bb(R)^(n times n) \,\
H_B & = mat(delim: "[", H_mu^(upright(T)), 0, 0, dots.h.c, 0)^(upright(T)) in bb(R)^(n times r) \, $)

其中 $H_(i \, j) in bb(R)^(n_i times n_j) \,$$i \, j = 1 \, 2 \, dots.h \, mu \,$ 是一组矩阵，且 $n_i \,$$i = 1 \, 2 \, dots.h \, mu \,$ 是一组满足下式的整数

#eqn("2.107", $ &  & n_1 lt.eq n_2 lt.eq dots.h.c lt.eq n_mu = upright("rank") (H_B) = r \,\
 &  & n_1 + n_2 + dots.h.c + n_mu = n \, $)

#eqn("2.108", $ &  & n_1 lt.eq n_2 lt.eq dots.h.c lt.eq n_mu = upright("rank") (H_B) = r \,\
 &  & n_1 + n_2 + dots.h.c + n_mu = n \, $)

且 $H_i in bb(R)^(n_i times n_(i + 1)) \,$$i = 1 \, 2 \, dots.h \, mu - 1 \,$ 和 $H_mu in bb(R)^(n_mu times r)$ 是行满秩上三角矩阵。

众所周知，任何能控的 LTI 系统 (2.65) 都可以通过某个正交相似变换转化为 Hessenberg 形式的系统。人们也公认这一变换过程在数值上是可靠的（Duan, 2001; Laub & Linnemann, 1986）。因此，为了推导出能控 LTI 系统 (2.65) 的数值稳定 FAS 实现，我们可以执行以下两个步骤：

#li([Step 1], [#set par(first-line-indent: 0pt); 将能控 LTI 系统 (2.65) 转化为上 Hessenberg 形式；])
#v(0.2em)
#li([Step 2], [#set par(first-line-indent: 0pt); 以直接且数值可靠的方式，为变换后的上 Hessenberg 形式获得等价的 FAS 模型。])
#v(0.2em)

从技术上讲，上 Hessenberg 形式是能控 LTI 系统的一种标准能控型。当然，上 Hessenberg 形式的 LTI 系统的等价 FAS 模型可以通过应用上述定理 2.2 获得。然而，对于某些大规模系统，出于数值方面的考虑，并不推荐这样做。幸运的是，Zhang and Duan (2025) 最近提出了一种针对上 Hessenberg 形式 LTI 系统的非常高效且数值可靠的 FAS 实现，它给出了直接的显式解。

== 2.5 线性时变全驱系统

动力学系统的全驱系统模型与其某种能控性密切相关，后者也对应于某种能控标准型。对于线性时变系统，所谓的相变量标准型，也称为 Frobenius 标准型，在控制界受到了大量关注（Lee & Choi, 2005; Mutoh & Nakada, 2009; Mutoh & Hara, 2011; Mutoh, 2011; Nguyen, 1986, 1987）。作为一项开创性工作，Silverman 证明了单输入线性时变系统能转化为相变量形式当且仅当其一致能控，这与 Luenberger 针对线性时不变情形所导出的结果几乎平行（Luenberger, 1967）。然而，与单输入情形不同，由于缺乏唯一性，多输入线性时变系统更为困难。具体而言，多输入线性时变系统的能控性指标可能不固定，即使它是一致能控的。这导致标准型的结构随时间变化。这迫使设计者从若干可能性中确定最佳形式。最直接地，只要线性时变系统是一致能控的且能控性指标固定，即字典序固定能控，则相应的标准型便可成功建立（Chai et al., 1991; Nguyen, 1987, 1986; Valášek & Olgac, 1995）。对于非字典序固定系统，关键思想是构造一个辅助系统，使得增广系统是字典序固定能控的，之后的处理就与字典序固定的情形相同（Mutoh & Kimura, 2011; Mutoh, 2013; Valášek & Olgac, 1999）。应当强调，我们只能获得增广系统的相变量标准型，而非原系统的相变量标准型。

考虑线性时变系统

#eqn("2.109", $ dot(x) = A (t) x + B (t) u \, thin t gt.eq t_0 \, $)

其中 $x in bb(R)^n$,$u in bb(R)^r$ 分别为状态与输入，$t_0$ 为初始时刻，$A (t) in bb(R)^(n times n)$,$B (t) in bb(R)^(n times r)$ 为矩阵函数。

对于线性时不变系统，系统等价关系是简单的。对于线性时变系统，系统等价定义如下（Chai et al., 1991）。

*定义 2.2* 系统

#eqn("2.110", $ dot(macron(x)) = macron(A) (t) macron(x) + macron(B) (t) u \, $)

称其在所关注的时域 $t in \[ t_0 \, oo \)$ 内与系统 (2.109) 等价，如果存在变换 $macron(x) = P (t) x$，其中 $P (t) in bb(R)^(n times n)$ 非奇异且连续可微 $\,$，使得

#eq0($ {macron(A) (t) = (P (t) A (t) + dot(P) (t)) P^(- 1) (t)\
macron(B) (t) = P (t) B (t) \, $)

且 $P (t) \,$$P^(- 1) (t)$ 与 $dot(P) (t)$ 在所关注的时域 $t in \[ t_0 \, oo \)$ 内为连续有界矩阵。

=== 2.5.1 预备知识

对于 LTV 系统，能控性问题比 LTI 系统复杂得多。让我们首先引入以下用于检验系统 (2.109) 能控性的 Silverman 判据 [见 Silverman and Meadows (1967) 中的定理 3]。

*引理 2.1* 设 $A (t) in bb(R)^(n times n)$ 和 $B (t) in bb(R)^(n times r)$ 在感兴趣的时间区间 $n$ 上至少 $J .$ 次连续可微。对于 $t_0 in J \,$，如果存在 $t_0 < t_1 in J$ 使得 $upright("rank") Q (t_1) = n$，其中能控性矩阵 $Q (t)$ 由下式定义

#eqn("2.111", $ Q (t) = mat(delim: "[", Q_1 (t), Q_2 (t), dots.h.c, Q_n (t)) \, $)

其中

#eq0($ Q_1 (t) & = B (t) \,\
Q_(i + 1) (t) & = A (t) Q_i (t) - dot(Q)_i (t) \, thin i = 1 \, 2 \, dots.h \, n - 1 \, $)

则系统 (2.109) 在区间 $J$ 上能控。此外，如果 $upright("rank") Q (t_1) = n$ 对任意 $t_1 in J \,$ 成立，则称系统 (2.109) 在区间 $J .$ 上一致能控。

在下文中，我们仅考虑一致能控情形。与 LTI 情形类似，由 (2.111) 给出的能控性矩阵 $Q (t)$ 可以重新排序为

#eqn("2.112", $ macron(Q) (t) & = mat(delim: "[", macron(Q)_1 (t), macron(Q)_2 (t), dots.h.c, macron(Q)_r (t)) \,\
macron(Q)_i (t) & = mat(delim: "[", macron(q)_1^i, macron(q)_2^i, dots.h.c, macron(q)_(mu_i)^i) \, thin i = 1 \, 2 \, dots.h \, r \, $)

#eqn("2.113", $ macron(Q) (t) & = mat(delim: "[", macron(Q)_1 (t), macron(Q)_2 (t), dots.h.c, macron(Q)_r (t)) \,\
macron(Q)_i (t) & = mat(delim: "[", macron(q)_1^i, macron(q)_2^i, dots.h.c, macron(q)_(mu_i)^i) \, thin i = 1 \, 2 \, dots.h \, r \, $)

其中

#eq0($ macron(q)_1^i & = b_i \,\
macron(q)_(j + 1)^i & = A (t) macron(q)_j^i - dot(macron(q))_j^i \, thin j = 1 \, 2 \, dots.h \, mu_i - 1 \, $)

其中 $b_i$ 是输入矩阵 $i$ 的第 $B (t)$ 列，$mu_i$ 是对应于 $b_i$ 的能控性指数。注意，与 LTI 系统不同，能控性指数 $mu_i \,$$i = 1 \, 2 \, dots.h \, r \,$ 依赖于时间 $t$，即它们可能并非对所有 $t gt.eq t_0$ 固定。然而，在 $mu_(i max)$ 上必定存在一个最大有限数 $t in \[ t_0 \, oo \)$，即，

#eqn("2.114", $ mu_(i max) = max_(t gt.eq t_0) mu_i (t) . $)

关于 LTV 系统 (2.109) 的能控性指数，我们有如下定义。

*定义 2.3* (Nguyen, 1986) 如果系统 (2.109) 的能控性指数 $mu_i \,$$i = 1 \, 2 \, dots.h \, r \,$ 在时间区间 $\[ t_0 \, oo \)$ 上固定并满足

#eq0($ sum_(i = 1)^r mu_i = n \, $)

则称系统 (2.109) 在 $\[ t_0 \, oo \) .$ 上是字典序固定能控的。

显然，对于 $sum_(i = 1)^eta mu_(i max) gt.eq n$ 的情形，系统 (2.109) 称为在 $\[ t_0 \, oo \)$ 上非字典序固定能控。为建立可解性条件，对系统 (2.109) 作如下假设。

*假设 2.5* LTV 系统 (2.109) 在 $t in \[ t_0 \, oo \)$ 上是字典序固定能控的。

*假设 2.6* 对 $forall t gt.eq t_0 \,$，$A (t)$ 和 $B (t)$ 的所有元素至少 $n$ 次连续可微。

*问题 2.2* 寻找由 $z_k^((0 tilde.op mu_k - 1))|_(k = 1 tilde.op eta) = P (t) x \,$ 描述的状态变换，其中 $P (t)$ 对 $forall t gt.eq t_0 \,$ 非奇异，使得在假设 2.5 和 2.6 下的系统 (2.109) 转换为如下形式的全驱系统：

#eqn("2.115", $ z_k^((mu_k))|_(k = 1 tilde.op eta) = L (t) z_k^((0 tilde.op mu_k - 1))|_(k = 1 tilde.op eta) + B_z (t) u \, $)

其中 $L (t) in bb(R)^(r times n)$ 和 $B_z (t) in bb(R)^(r times r)$ 是两个线性矩阵函数，且 $B_z (t)$ 对所有 $t gt.eq t_0 .$ 非奇异。

*问题 2.3* 基于 FAS 模型 (2.115) 设计一个控制器，使得原 LTV 系统 (2.109) 的所得闭环系统指数稳定。

=== 2.5.2 线性时变全驱系统

字典序固定情形

*假设 2.5* 成立，我们立即知道 $macron(Q) (t)$ 在 $t in \[ t_0 \, oo \)$ 上非奇异，则其逆可以分块为

#eqn("2.116", $ macron(Q)^(- 1) (t) = mat(delim: "[", macron(q)_10, dots.h.c, macron(q)_(1 \, mu_1 - 1), dots.h.c, macron(q)_(r 0), dots.h.c, macron(q)_(r \, mu_r - 1))^(upright(T)) \, $)

其中 $macron(q)_(i j) in bb(R)^n \,$$i = 1 \, 2 \, dots.h \, r \,$$j = 0 \, 1 \, dots.h \, mu_i - 1 .$ 记 $sigma_k = sum_(i = 1)^k mu_k \,$，我们取 (2.116) 的第 $sigma_k$ 行并如下构造状态变换矩阵：

#eqn("2.117", $ P (t) = mat(delim: "[", P_1; P_2; dots.v; P_r) \, thin P_i = mat(delim: "[", p_1^i, p_2^i, dots.h.c, p_(mu_i)^i)^(upright(T)) \, thin i = 1 \, 2 \, dots.h \, r \, $)

其中

#eqn("2.118", $ p_1^i & = macron(q)_(i \, mu_i - 1) \, thin i = 1 \, 2 \, dots.h \, r \,\
p_(j + 1)^i & = p_j^i A (t) + dot(p)_j^i \, thin j = 1 \, 2 \, dots.h \, mu_i - 1 . $)

#eqn("2.119", $ p_1^i & = macron(q)_(i \, mu_i - 1) \, thin i = 1 \, 2 \, dots.h \, r \,\
p_(j + 1)^i & = p_j^i A (t) + dot(p)_j^i \, thin j = 1 \, 2 \, dots.h \, mu_i - 1 . $)

基于上述，我们可以得到字典序固定情形的如下定理。

*定理 2.3* 设 LTV 系统 (2.109) 满足假设 2.5 和 2.6。在状态变换

#eq0($ z_k^((0 tilde.op mu_k - 1))|_(k = 1 tilde.op eta) = P (t) x \, $)

其中 $P (t)$ 由 (2.117) 给出，它可以等价地转换为如下形式的 FAS：

#eqn("2.120", $ z_k^((mu_k))|_(k = 1 tilde.op eta) = L (t) z_k^((0 tilde.op mu_k - 1))|_(k = 1 tilde.op eta) + B_z (t) u \, $)

其中 $L (t) in bb(R)^(r times n)$ 和 $B_z (t) in bb(R)^(r times r)$ 是两个线性矩阵函数，且 $B_z (t)$ 对所有 $t gt.eq t_0 .$ 非奇异。

*定理 2.3* 的证明请详细参见附录。

非字典序固定情形

与字典序固定情形相比，显著区别在于由 (2.112) 给出的重排能控性矩阵 $macron(Q) (t)$ 变为

#eqn("2.121", $ tilde(Q) (t) & = mat(delim: "[", tilde(Q)_1 (t), tilde(Q)_2 (t), dots.h.c, tilde(Q)_r (t)) \,\
tilde(Q)_i (t) & = mat(delim: "[", tilde(q)_1^i, tilde(q)_2^i, dots.h.c, tilde(q)_(mu_i max)^i) \, thin i = 1 \, 2 \, dots.h \, r \, $)

其中

#eq0($ tilde(q)_1^i & = b_i \, thin i = 1 \, 2 \, dots.h \, r \,\
tilde(q)_(j + 1)^i & = A (t) tilde(q)_j^i - dot(tilde(q))_j^i \, thin j = 1 \, 2 \, dots.h \, mu_(i max) - 1 \, $)

其中，$mu_(i max) \,$$i = 1 \, 2 \, dots.h \, r \,$ 由 (2.114) 给出。注意 $tilde(Q) (t)$ 显然不是方阵，这使得变换问题更加困难。然而，遵循 Valášek and Olgaç (1999)、Mutoh and Kimura (2011) 中的思想，我们可以构造一个辅助系统，使得增广系统是字典序固定能控的。

记

#eq0($ n_e = sum_(i = 1)^r mu_(i max) - n . $)

因此，我们用以下假设替换假设 2.5。

*假设 2.7* LTV 系统 (2.109) 在 $t in \[ t_0 \, oo \)$ 上一致能控但不是字典序固定能控，且所有能控性指数的最大值 $mu_(i max) \,$$i = 1 \, 2 \, dots.h \, r \,$ 已知。

考虑如下增广系统以代替 (2.109)

#eqn("2.122", $ dot(tilde(x)) = tilde(A) (t) tilde(x) + tilde(B) (t) u \, $)

其中

#eq0($ tilde(A) (t) = mat(delim: "[", A (t), 0_(n times n_e); A_(e 1) (t), A_(e 2) (t)) \, thin tilde(B) (t) = mat(delim: "[", B (t); B_e (t)) . $)

其中 $tilde(x) = mat(delim: "[", x^(upright(T)), x_e^(upright(T)))^(upright(T)) in bb(R)^(n + n_e)$ 为扩展状态向量，$A_(e 1) (t) in bb(R)^(n_e times n)$、$A_(e 2) (t) in bb(R)^(n_e times n_e)$ 和 $B_e (t) in bb(R)^(n_e times r)$ 为待确定的辅助系统矩阵。关于该增广系统，Valasek 和 Olgac 给出如下结果 (Valášek & Olgac, 1999)。

*引理 2.2* 考虑假设 2.6 和 2.7 下的 LTV 系统 (2.109)。存在如下形式的辅助系统

#eq0($ dot(x)_e = A_(e 1) (t) x + A_(e 2) (t) x_e + B_e (t) u \, $)

使得增广系统 (2.122) 在 $t in \[ t_0 \, oo \)$ 上按字典序固定能控。

$A_(e 1) (t) \,$、$A_(e 2) (t) \,$ 和 $B_e (t)$ 的具体表达式可见 Valášek and Olgaç (1999)。应用引理 2.2 和定理 2.3，不难直接得到如下推论。

*推论 2.2* 对于满足假设 2.6 和 2.7 的 LTV 系统 (2.109)，仍存在如下形式的增广系统 (2.122) 的 FAS 模型

#eqn("2.123", $ z_k^((mu_k))|_(k = 1 tilde.op eta) = L (t) z_k^((0 tilde.op mu_k - 1))|_(k = 1 tilde.op eta) + B_z (t) u \, $)

其中 $L (t) in bb(R)^(r times (n + n_e))$ 和 $B_z (t) in bb(R)^(r times r)$ 是两个线性矩阵函数，且 $B_z (t)$ 对所有 $t gt.eq t_0 \,$ 非奇异，$mu_k \,$，$k = 1 \, 2 \, dots.h \, eta \,$ 是一组互异整数，且 $z_k in bb(R)^(r_k)$，其中 $r_k$ 满足

#eq0($ r_1 + r_2 + dots.h.c + r_eta = r . $)

=== 2.5.3 控制器设计

对于 FAS (2.120) 的控制，可容易地设计如下控制器

#eqn("2.124", $ u = - B_z^(- 1) (t) (L (t) z_k^((0 tilde.op mu_k - 1))|_(k = 1 tilde.op eta) + mat(delim: "[", [A_1]_(0 tilde.op mu_1 - 1) z_1^((0 tilde.op mu_1 - 1)); [A_2]_(0 tilde.op mu_2 - 1) z_2^((0 tilde.op mu_2 - 1)); dots.v; [A_eta]_(0 tilde.op mu_eta - 1) z_eta^((0 tilde.op mu_eta - 1)))) \, $)

其产生如下一组 LTI 闭环系统：

#eqn("2.125", $ z_k^((mu_k)) + [A_k]_(0 tilde.op mu_k - 1) z_k^((0 tilde.op mu_k - 1)) = 0 \, thin k = 1 \, 2 \, dots.h \, eta \, $)

其中 $[A_k]_(0 tilde.op mu_k - 1) in bb(R)^(r_k times mu_k r_k) \,$，$k = 1 \, 2 \, dots.h \, eta \,$ 是一系列任意给定的矩阵。特别地，通过适当选择这些矩阵，可任意配置闭环特征值。FAS 的这种性质完全揭示了动态控制系统能控性的含义，即可以找到一个控制器，使得闭环系统为具有任意期望特征值的 LTI 系统。

本节的主要结果如下。

*定理 2.4* 设假设 2.5 和 2.6 满足，$[A_k]_(0 tilde.op mu_k - 1) \,$，$k = 1 \, 2 \, dots.h \, eta$ 是一系列给定矩阵，且状态变换

#eqn("2.126", $ z_k^((0 tilde.op mu_k - 1))|_(k = 1 tilde.op eta) = P (t) x $)

按 (2.117) 定义。基于 FAS 模型 (2.120) 的控制器 (2.124) 使得闭环子系统 (2.125) 的特征值可任意配置，且原 LTV 系统 (2.109) 的状态响应由

#eqn("2.127", $ x (t) = P^(- 1) (t) exp (Phi_0 t) Z_0 \, $)

其中 $Z_0 = z_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) (0)$ 且

#eq0($ Phi_0 = upright("diag") (Phi ([A_i]_(0 tilde.op mu_i - 1)) \, thin i = 1 \, 2 \, dots.h \, eta) . $)

*注 2.5* 根据定义 2.2，只要变换 (2.126) 在李雅普诺夫意义下，即 $P (t) \,$$P^(- 1) (t)$ 和 $dot(P) (t)$ 是连续且有界的矩阵，则系统 (2.109) 在控制器 (2.124) 作用下是指数稳定的。于是，我们可以很容易地得出结论：控制器 (2.124) 是有效且高效的，它消除了系统矩阵中的时变元素，并通过状态反馈任意配置闭环子系统 (2.125) 的特征值。问题 2.3 得到了妥善处理。另一方面，$P (t)$ 不一定必须是李雅普诺夫矩阵。理论上，如果 $z_k^((0 tilde.op mu_k - 1))|_(k = 1 tilde.op eta)$ 足够快地收敛到零，则由控制器 (2.124) 驱动的原始状态轨迹在非零初始条件下仍可能收敛到零。此外，设计有限时间或预定时间镇定控制器 [例如见 Zhou (2020)、Zhou and Shi (2021)] 可能是解决全驱系统模型 (2.120) 此类问题的一种可行途径。

=== 2.5.4 例

*例 2.4* 让我们考虑 Mutoh and Nakada (2009) 中的以下例子：

#eqn("2.128", $ dot(x) = mat(delim: "[", 0, 1, 0; cos t, sin t, 1 + upright(e)^(- t); 1, sin t, 1) x + mat(delim: "[", 0, 1 + 0.2 sin t; 0, 1; 1, 0) u \, thin t gt.eq 0 \, $)

其能控性矩阵由下式给出

#eqn("2.129", $ Q (t) = mat(delim: "[", 0, 0.2 sin t + 1, 0, 1 - 0.5 cos t, upright(e)^(- t) + 1, alpha_3; 0, 1, upright(e)^(- t) + 1, alpha_1, alpha_2, alpha_4; 1, 0, 1, 1.2 sin t + 1, (upright(e)^(- t) + 1) sin t + 1, alpha_5) \, $)

其中

#eq0($ alpha_1 & = sin t + (0.2 sin t + 1) cos t \,\
alpha_2 & = 2 upright(e)^(- t) + (upright(e)^(- t) + 1) sin t + 1 \,\
alpha_3 & = 0.8 sin t + (0.2 sin t + 1) cos t \,\
alpha_4 & = upright(e)^(- t) + 0.2 cos t + 2.2 sin t + sin t cos t\
 &  & - 1.6 cos^2 t - 0.2 cos^3 t + 1.2 upright(e)^(- t) sin t + 2.2 \,\
alpha_5 & = 1.2 sin t - 1.4 cos t + sin t (sin t + (0.2 sin t + 1) cos t) + 2 . $)

根据能控性矩阵 (2.129)，我们可以推导出系统 (2.128) 是一致能控的，其固定的能控性指数为 $mu_1 = 2$ 和 $mu_2 = 1 .$ 那么，$Q (t)$ 可重新排序为

#eq0($ macron(Q) (t) & = mat(delim: "[", b_1, A (t) b_1 - dot(b)_1, b_2)\
 & = mat(delim: "[", 0, 0, 0.2 sin t + 1; 0, upright(e)^(- t) + 1, 1; 1, 1, 0) \, $)

它对所有 $t gt.eq 0 .$ 均非奇异。$macron(Q) (t)$ 的逆由下式给出

#eq0($ macron(Q)^(- 1) (t) = 1 / epsilon mat(delim: "[", 5 upright(e)^t, - upright(e)^t (sin t + 5), epsilon; - 5 upright(e)^t, upright(e)^t (sin t + 5), 0; 5 (upright(e)^t + 1), 0, 0) \, $)

其中 $epsilon = (upright(e)^t + 1) (sin t + 5) .$

基于定理 2.3，构造如下状态变换矩阵：

#eqn("2.130", $ P (t) = 1 / epsilon mat(delim: "[", - 5 upright(e)^t, upright(e)^t (sin t + 5), 0; beta_1 / epsilon, beta_2, epsilon; 5 (upright(e)^t + 1), 0, 0) \, $)

其中

#eq0($ beta_1 & = upright(e)^t (5 sin 2 t + 31 cos t - 5 sin t + 31 upright(e)^t cos t - (1 + upright(e)^t) cos^3 t + 5 upright(e)^t sin 2 t - 25) \,\
beta_2 & = frac(upright(e)^t, upright(e)^t + 1) (6 sin t - 5 upright(e)^t + 5 upright(e)^t sin t + sin^2 t + upright(e)^t sin^2 t) . $)

在确认由 (2.130) 给出的 $P (t)$ 是李雅普诺夫矩阵后，我们得到系统 (2.128) 的全驱系统模型如下：

#eq0($ z_k^((mu_k))|_(k = 1 tilde.op 2) = L (t) z_k^((0 tilde.op mu_k - 1))|_(k = 1 tilde.op 2) + B_z (t) u \, $)

其中

#eq0($ L (t) = mat(delim: "[", l_10^1, l_11^1, l_20^1; l_10^2, 0, l_20^2) \, thin B_z (t) = mat(delim: "[", 1, frac(X_12, 5 epsilon); 0, 1) \, $)

其中

#eq0($ l_10^2 & = frac(5 (upright(e)^(- t) + 1), sin t + 5) \,\
l_11^1 & = 1 / epsilon (7 sin t + 6 upright(e)^t sin t + (1 + upright(e)^t) sin^2 t + 5) \,\
l_10^1 & = - upright(e)^(- t) / epsilon^2 hat(l)_10^1 \,\
hat(l)_10^1 & = (5 + 12 upright(e)^t) cos 2 t + 41 upright(e)^(2 t) - 2.5 upright(e)^(3 t) + 13 upright(e)^t\
 &  & + (0.25 + 0.5 upright(e)^t + 0.25 upright(e)^(2 t)) sin 3 t + 0.5 upright(e)^t cos 3 t\
 &  & - (25.75 + 71.5 upright(e)^t + 65.75 upright(e)^(2 t) + 30 upright(e)^(3 t)) sin t\
 &  & - (60.5 upright(e)^t + 121 upright(e)^(2 t) + 60.5 upright(e)^(3 t)) cos t\
 &  & - (10 upright(e)^t + 20 upright(e)^(2 t) + 10 upright(e)^(3 t)) sin 2 t + (9 upright(e)^(2 t) + 2.5 upright(e)^(3 t)) cos 2 t\
 &  & + (upright(e)^(2 t) + 0.5 upright(e)^(3 t)) cos 3 t - 5 \,\
l_20^1 & = frac(1, 40 epsilon^2) hat(l)_20^1 \,\
hat(l)_20^1 & = 797 upright(e)^(2 t) + 1257 upright(e)^t + (1636 + 2982 upright(e)^t + 516 upright(e)^(2 t)) sin t\
 &  & + (2610 upright(e)^t + 1380 upright(e)^(2 t)) cos t\
 &  & + (6 upright(e)^t + 28 upright(e)^(2 t) - 12) sin 3 t + (124 upright(e)^(2 t) - 260 - 336 upright(e)^t) cos 2 t\
 &  & + (20 upright(e)^(2 t) - 10 upright(e)^t) cos 3 t + upright(e)^(2 t) sin 4 t - (upright(e)^t + upright(e)^(2 t)) cos 4 t\
 &  & + (300 upright(e)^t - 22 upright(e)^(2 t)) sin 2 t + 1260 \,\
l_20^2 & = frac(5 - cos t, sin t + 5) \,\
X_12 & = upright(e)^t (31 cos t + 25 sin t + 10 sin t cos t - 5 cos^2 t - cos^3 t - 20) . $)

利用定理 2.4，我们设计如下形式的控制器

#eqn("2.131", $ u = - B_z^(- 1) (t) (L (t) z_k^((0 tilde.op mu_k - 1))|_(k = 1 tilde.op 2) + mat(delim: "[", [A_1]_(0 tilde.op mu_1 - 1) z_1^((0 tilde.op mu_1 - 1)); [A_2]_(0 tilde.op mu_2 - 1) z_2^((0 tilde.op mu_2 - 1)))) . $)

选择初始条件

#eq0($ x_0 = mat(delim: "[", 3, - 2, 1)^(upright(T)) \, $)

以及设计参数

#eq0($ [A_1]_(0 tilde.op mu_1 - 1) = mat(delim: "[", 6, 5) \, thin [A_2]_(0 tilde.op mu_2 - 1) = 1 . $)

#fig("figures/fig_2_1.jpg", [图 2.1　例 2.4 的仿真结果])

相应的仿真结果如图 2.1 所示。从该图可以看出，实现了李雅普诺夫意义下的严格等价。所建立的控制器确保了指指数稳定性，这与定理 2.4 一致。得益于 FAS 理论的框架，闭环系统成为 LTI 系统，其特征值为 $- 2$、$- 3$ 和 $- 1 . triangle.filled.small.l$

== 2.6 反馈线性化系统

=== 2.6.1 仿射系统

考虑仿射非线性系统

#eqn("2.132", $ dot(x) = f (x) + g (x) u \, $)

其中 $x in bb(R)^n$ 和 $u in bb(R)^r$ 分别为状态向量和输入向量，$f (x) in bb(R)^n$ 和 $g (x) in bb(R)^(n times r)$ 为充分光滑的函数。

我们感兴趣的问题是，系统 (2.132) 何时可以通过状态反馈等价地转化为一个能控线性系统。具体地，反馈线性化的定义可以给出如下 [见 Khalil (2002b) 中的定义 13.1]。

*定义 2.4* 非线性系统 (2.132) 被称为是反馈线性化的，如果存在定义在 $hat(x) = T (x)$ 上的微分同胚 $bb(R)^n$，以及一个控制变换

#eqn("2.133", $ u = alpha (x) + beta (x) v \, $)

其中 $alpha (x) in bb(R)^r \,$ 和 $beta (x) in bb(R)^(r times r)$ 对所有 $x in bb(R)^n \,$ 均非奇异，利用该控制变换可将系统 (2.132) 转化为如下形式

#eqn("2.134", $ dot(hat(x)) = A hat(x) + B v \, $)

其中 $A in bb(R)^(n x n) \,$$B in bb(R)^(n times r)$，且 $(A \, B)$ 能控。

以下结果表明，反馈线性化系统可以等价地转化为全局全驱系统。

*定理 2.5* 设系统 (2.132) 通过 (2.133) 是反馈线性化的。则系统 (2.132) 等价于如下全局全驱系统：

#eqn("2.135", $ z_k^((mu_k))|_(k = 1 tilde.op eta) = f_z (z_k^((0 tilde.op mu_k - 1))|_(k = 1 tilde.op eta)) + B_z (z_k^((0 tilde.op mu_k - 1))|_(k = 1 tilde.op eta)) u \, $)

其中

#eqn("2.136", $ B_z (z_k^((0 tilde.op mu_k - 1))|_(k = 1 tilde.op eta)) = hat(B) beta^(- 1) [T (P^(- 1) z_k^((0 tilde.op mu_k - 1))|_(k = 1 tilde.op eta))] \, $)

$mu_k \,$$k = 1 \, 2 \, dots.h \, eta$$(1 lt.eq eta lt.eq r) \,$ 是一组互不相同的整数，$z_k in bb(R)^(r_k) \,$$k = 1 \, 2 \, dots.h \, eta \,$ 是一组状态向量，其中 $r_k \,$$k = 1 \, 2 \, dots.h \, eta \,$ 是一组满足 (2.91) 的互不相同的整数，$f_z (dot.op) in bb(R)^r$ 是一个函数，$hat(B) in bb(R)^(r times r)$ 是一个非奇异矩阵。

*证明* 假设在 $hat(x) = T^(- 1) (x)$ 和 (2.133) 下，系统 (2.132) 可以转化为 $(A \, B)$ 能控的 LTI 系统 (2.134)。那么，由定理 2.2，我们进一步知道存在如下形式的状态同胚变换：

#eqn("2.137", $ z_k^((0 tilde.op mu_k - 1))|_(k = 1 tilde.op eta) = P hat(x) \, $)

其中 $P$ 是一个可逆矩阵，在该变换下，能控 LTI 系统 (2.134) 可以等价地转化为如下形式的全局全驱系统

#eqn("2.138", $ z_k^((mu_k))|_(k = 1 tilde.op eta) = hat(L) z_k^((0 tilde.op mu_k - 1))|_(k = 1 tilde.op eta) + hat(B) v \, $)

其中 $hat(L) in bb(R)^(r times n)$ 和 $hat(B) in bb(R)^(r times r)$ 是两个常矩阵，但 $hat(B)$ 非奇异。

注意到

#eqn("2.139", $ z_k^((0 tilde.op mu_k - 1))|_(k = 1 tilde.op eta) = P T^(- 1) (x) \, $)

我们有

#eq0($ x = T (P^(- 1) z_k^((0 tilde.op mu_k - 1))|_(k = 1 tilde.op eta)) \, $)

以及

#eqn("2.140", $ v & = beta^(- 1) (x) u - beta^(- 1) (x) alpha (x)\
 & = beta^(- 1) (T (P^(- 1) z_k^((0 tilde.op mu_k - 1))|_(k = 1 tilde.op eta)))\
 &  & times [u - alpha (T (P^(- 1) z_k^((0 tilde.op mu_k - 1))|_(k = 1 tilde.op eta)))] . $)

因此，系统 (2.132) 可以通过 (2.133) 和变量变换 (2.139) 等价地转换为 (2.135)，其中

#eq0($ &  & f_z (z_k^((0 tilde.op mu_k - 1))|_(k = 1 tilde.op eta))\
 & = hat(L) z_k^((0 tilde.op mu_k - 1))|_(k = 1 tilde.op eta)\
 &  & - beta^(- 1) (T (P^(- 1) z_k^((0 tilde.op mu_k - 1))|_(k = 1 tilde.op eta))) alpha (T (P^(- 1) z_k^((0 tilde.op mu_k - 1))|_(k = 1 tilde.op eta))) \, $)

且 $B_z (dot.op)$ 由 (2.136) 给出。

最后，注意到 $T (dot.op)$ 和 $beta (dot.op) \,$ 的一一对应性质以及 $P \,$ 的非奇异性，我们可以立即得出结论：$B_z (x)$ 对所有 $x in bb(R)^n .$ 都是可逆的。因此 (2.135) 是一个全局 FAS。证明完成 $quad square.stroked.tiny$

=== 2.6.2 非仿射系统

考虑非线性系统

#eqn("2.141", $ dot(x) = f (x \, u) \, $)

其中 $x in bb(R)^n$ 和 $med u in bb(R)^r$ 分别是状态向量和输入向量，$med f (dot.op) in bb(R)^n$ 是满足初始条件 $f (x_0 \, u_0) = dot(x)_0 .$ 的充分光滑函数。关于系统 (2.141) 何时局部等价于一个能控线性系统，我们引入如下定义（Van Der Schaft, 1984）。

*定义 2.5* 非线性系统 (2.141) 称为（全局）反馈可线性化的，如果通过可微反馈

#eqn("2.142", $ u = xi (x \, v) \, thin xi (0 \, 0) = 0 \, $)

满足

#eqn("2.143", $ upright("rank") frac(partial, partial v) xi (x \, v)|_(v = 0) = r \, thin forall x in bb(R)^n \, $)

如果状态空间中存在一个充分可微的坐标变换

#eqn("2.144", $ x = T (hat(x)) \, thin T (0) = 0 \, thin upright("rank") frac(partial, partial hat(x)) T (hat(x))|_(hat(x) = 0) = n \, $)

使得系统 (2.141) 在控制变换 (2.142) 和状态变换 (2.144) 下等价地转换为如下形式

#eqn("2.145", $ dot(hat(x)) = A hat(x) + B v \, $)

其中 $A in bb(R)^(n x n)$ 和 $B in bb(R)^(n times r)$，且 $(A \, B)$ 能控。

以下结果表明，反馈可线性化系统可以等价地变换为 FAS。

*定理 2.6* 如果系统 (2.141) 是全局反馈可线性化的，则它等价于如下形式的全局非仿射 FAS

#eqn("2.146", $ z_k^((mu_k))|_(k = 1 tilde.op eta) = f_z (z_k^((0 tilde.op mu_k - 1))|_(k = 1 tilde.op eta)) + g_z (z_k^((0 tilde.op mu_k - 1))|_(k = 1 tilde.op eta) \, u) \, $)

其中 $f_z (dot.op) in bb(R)^r$ 是一个函数，且对于所有 $g_z (z \, u)$ 和 $u$，$z in bb(R)^n$ 关于 $u in bb(R)^r$ 是一一对应的。

我们再次指出，从反馈可线性化系统到 FAS 的转换的本质是找到一个同胚，在该同胚下系统可以变换为 FAS，反之亦然。这实际上可以从上述定理 2.5 的证明以及 Duan (2026b) 中给出的上述定理 2.6 的证明中看出。

*注 2.6* 一些尚不熟悉 FAS 方法的读者可能会误以为 FAS 方法只不过是反馈线性化。上述结果只能说明反馈线性化是 FAS 方法的一个特例，反之则不然。一方面，FAS 方法也处理非状态空间形式的系统；另一方面，已有研究表明，FAS 方法能够解决已被证明不可反馈线性化的系统的镇定问题。事实上，正如我们在本卷中所看到的，FAS 方法确实远远超出了反馈线性化技术。

== 2.7 注释与参考文献

为结束本章，让我们进一步评述动力系统的两类模型。

=== 2.7.1 状态空间模型

状态空间模型并非描述动力学控制系统的原始形式。物理动力系统的原始模型以一组基本方程的形式出现，这些方程可以是微分方程、差分方程或混合方程。它们基于系统的机理或某些物理定律建立，通常表现为高阶微分方程。著名的一阶状态空间模型正是从这些基本方程中导出的，主要通过变量扩展的方法。状态空间模型是极端的情形：它们具有最低的微分阶数，但包含最大数量的标量方程。

状态空间模型对线性系统是高效的，但在处理非线性、时变特性、时滞、系统约束以及非线性系统的能控性问题时则相当吃力。早在 1982 年，Casti (1982) 在一篇综述论文中就描述道：“寻求一个完全一般的非线性系统理论多少类似于寻找圣杯：一项相对无害的活动，充满许多令人愉快的惊喜和轻微的失望，但最终是徒劳无益的”。Alberto Isidori 在韩国的一次公开演讲中也声称：“从 20 世纪 90 年代中期开始，MIMO 非线性系统反馈设计问题的研究陷入了（几乎完全的）停滞”。他随后问道：“为什么会这样？这些问题的研究无关紧要吗？还是太难了？”最终，这些观察在过去的几十年中已得到广泛认可，许多控制理论家已转向应用课题。

为什么会这样？Isidori 的问题确实值得认真思考。

事实上，原因在于状态空间模型尽管数百年来在现代控制理论中占据主导地位，却未必最适合控制任务。这个原因可能难以接受，尤其是对那些经常使用状态空间模型的人而言。确实，状态空间模型在解决直接与状态相关的问题方面表现良好。这一点从线性状态空间模型的应用中可以看出——该模型最早由 Euler 在 18 世纪 50 年代初提出，用于求解高阶线性微分方程（给出状态响应）；也可以从非线性模型的应用中看出——Lyapunov 在 1892 年使用非线性模型分析状态的极限行为。它们最初并不是为求解控制问题而提出的。状态空间模型确实在控制线性系统方面取得了成功，但这很大程度上是因为线性系统易于处理。

如果状态空间模型不是理想选择，那么是否存在更好的模型来处理控制任务？

=== 2.7.2 FAS 模型

毫无疑问，一个允许显式求解控制向量的模型将为其控制器设计提供极大便利，同时优化控制性能。这样的模型存在吗？确实存在，它们很普遍，但常常被忽视，被状态空间模型的存在以及我们对状态空间方法的严重依赖所掩盖。

在某些实际应用中，存在被称为 FAS 的物理系统。这些系统通常被建模为拉格朗日系统（一类二阶微分方程），广泛存在于机械、电气和航空航天领域，它们允许显式求解控制向量，因此本质上更易于控制。通常，基于此类模型的控制系统设计可以得到时不变线性闭环系统。事实上，许多最初由物理定律（如牛顿定律或拉格朗日方程）建模的系统都属于这类 FAS。

然而，物理 FAS 的范围非常有限。那么，对于大量 UAS 以及那些既不是 FAS 也不是 UAS 的系统的控制呢？另一种方法由 Duan (2020a, 2021a, 2021g) 提出，该方法将动力系统的模型转化为数学上广义的 FAS，而不是状态空间模型。与物理 FAS 类似，对于这个转换后的数学模型，控制器也可以容易地设计，并且可以获得具有任意可配置特征结构的线性闭环系统。

提出将 FAS 模型作为动力系统控制的通用模型的思想首次在 Duan (2020a, 2020b, 2021a, 2021b, 2021g) 中给出。具体而言，单阶 FAS 模型首先在 Duan (2020a, 2021a, 2021b) 中提出，而多阶 FAS 模型首先在 Duan (2020b, 2021g) 中提出。后来，离散时间 FAS 模型在 Duan (2022f) 中提出，而具有时滞的连续时间 FAS 模型和具有时滞的离散时间 FAS 模型分别在 Duan (2022b, 2022c, 2023b, 2023c) 中提出。具有时滞的时变系统的 FAS 模型均在 Duan (2022b, 2022c, 2023b, 2023c, 2023d, 2023e) 中提出。

本章表明，能控的 LTI 和 LTV 系统以及反馈可线性化系统，都可以等价地变换为 FAS。让我们再次强调，FAS 模型是动力系统控制的通用模型。正如我们将在第二卷 Duan (2026b) 中看到的，推导平坦系统的标准技术和动力系统相对阶理论实际上都可以视为推导非线性系统 FAS 模型的方法。

FAS 方法由于其显著优势，自出现以来便引起了广泛且迅速增长的关注。迄今为止，该领域已产生大量文献（参见第 1.3 节和第 1.4 节的概述）。

事实上，FAS 方法在解决许多非线性控制问题方面发挥了重要作用，涵盖鲁棒控制、自适应控制、干扰抑制、最优控制和跟踪控制等领域。若干用状态空间方法难以克服或处理不充分的问题，已通过 FAS 方法得到有效

且令人满意地解决。通过 FAS 方法设计的闭环系统常常被化为线性且稳定，或全局指数稳定或次稳定。此外，该方法已推广到包括离散时间系统、时滞系统、随机系统和脉冲系统在内的多个领域。

开放获取 本章依据知识共享署名 4.0 国际许可协议（http://creativecommons.org/licenses/by/4.0/）的条款授权，该协议允许以任何媒介或格式使用、共享、改编、分发和复制，只要您适当注明原作者和来源、提供知识共享许可协议链接，并说明是否作了修改。

本章中的图像或其他第三方材料均包含在本章的 Creative Commons 许可范围内，除非在材料的署名行中另有说明。如果材料未包含在本章的 Creative Commons 许可范围内，且您的预期使用不被法定法规允许或超出允许的使用范围，您需要直接向版权持有人获得许可。
