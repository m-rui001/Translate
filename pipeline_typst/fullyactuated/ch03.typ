#import "template.typ": *
#import "figures/cetz_figs.typ": *
= 第3章 全驱系统的控制

与状态空间模型不同，全驱系统模型具有一个巨大优势，即其全驱特性允许我们任意替换开环动态。本章首先解释这一特性。作为一个例子，考察有限时间镇定问题，该问题实际上是用一个允许闭环系统有限稳定的动态来替换开环动态的问题。

然而，比有限时间镇定更常见且更可取的问题是用期望的线性动态替换非线性开环动态。本章对此类问题进行较为详细的研究。首先，表明利用全驱系统模型的这一特性，许多非线性控制问题可以转化为相应的线性问题。其次，给出单阶和多阶全驱系统的标准线性化控制器。此外，提供解耦设计和耦合设计的参数化解。最后，给出一般设计方案并用例子加以演示。

== 3.1 闭环动态的任意配置

动力系统全驱系统模型的一个巨大优势在于，其全驱特性允许我们在闭环中完全用新动态替换开环动态。换言之，利用全驱特性，开环系统中的非线性项可以被完全抵消，同时可以将期望的项（无论线性还是非线性）配置给闭环系统。本节将较为详细地演示这一事实。

=== 3.1.1 单阶全驱系统

对于单阶全驱系统，动态表示为：

#eqn("3.1", $ x^((n)) = f \( x^((0 tilde.op n - 1)) \, t \) + B \( x^((0 tilde.op n - 1)) \, t \) u \, $)

© 作者 2026 G.-R. Duan, Fully Actuated System Approach, https://doi.org/10.1007/978-981-96-8395-6_3

其中 $n gt.eq 1$ 是整数，$x in bb(R)^r$ 是系统状态向量，$u in bb(R)^r$ 是控制输入向量，$f \( x^((0 tilde.op n - 1)) \, t \) in bb(R)^r$ 是分段连续向量函数，且 $B \( x^((0 tilde.op n - 1)) \, t \) in bb(R)^(r times r)$ 是满足假设 2.1 的控制分配矩阵。

一般地，开环系统 (3.1) 的动力学性质可能并不令人满意。我们的目标是设计一个控制器，使得闭环系统由下式给出

#eqn("3.2", $ x^((n)) = f_0^(*) \( x^((0 tilde.op n - 1)) \, t \) + v \, $)

其中 $f_0^(*) \( x^((0 tilde.op n - 1)) \, t \) in bb(R)^r$ 是一个期望函数，其意义在于保证系统 (3.2) 的某些期望性质。由于假设2.1，这样的控制器可以立即设计如下：

#eqn("3.3", $ u = - B^(- 1) \( x^((0 tilde.op n - 1)) \, t \) [f \( x^((0 tilde.op n - 1)) \, t \) - f_0^(*) \( x^((0 tilde.op n - 1)) \, t \) - v] . $)

对于非仿射单阶全驱系统：

#eqn("3.4", $ x^((n)) = f \( x^((0 tilde.op n - 1)) \, t \) + g \( x^((0 tilde.op n - 1)) \, u \, t \) \, $)

其中 $g \( x^((0 tilde.op n - 1)) \, u \, t \) in bb(R)^r$ 是满足假设2.2的分段连续函数。为实现相同目标，基于假设2.2，我们可以设计如下控制器：

#eqn("3.5", $ cases(u = - g^(- 1) \( x^((0 tilde.op n - 1)) \, u' \, t \), u' = f \( x^((0 tilde.op n - 1)) \) - f_0^(*) \( x^((0 tilde.op n - 1)) \, t \) - v .) $)

如果 $f_0^(*) \( x^((0 tilde.op n - 1)) \, t \)$ 是线性的，即，

#eq0($ f_0^(*) \( x^((0 tilde.op n - 1)) \, t \) = - A_(0 tilde.op n - 1) x^((0 tilde.op n - 1)) \, $)

控制器 (3.3) 和 (3.5) 简化为

#eqn("3.6", $ u = - B^(- 1) \( x^((0 tilde.op n - 1)) \, t \) [f \( x^((0 tilde.op n - 1)) \) + A_(0 tilde.op n - 1) x^((0 tilde.op n - 1)) - v] . $)

以及

#eqn("3.7", $ cases(u = - g^(- 1) \( x^((0 tilde.op n - 1)) \, u' \, t \), u' = f \( x^((0 tilde.op n - 1)) \) + A_(0 tilde.op n - 1) x^((0 tilde.op n - 1)) - v) $)

分别地，且系统 (3.2) 变为

#eqn("3.8", $ x^((n)) + A_(0 tilde.op n - 1) x^((0 tilde.op n - 1)) = v . $)

在这种情况下，我们称相应的控制器 (3.3) 或 (3.7) 为线性化控制器。

=== 3.1.2 多阶全驱系统

考虑由下式给出的多阶全驱系统

#eqn("3.9", $ mat(delim: "[", x_1^((mu_1)); x_2^((mu_2)); dots.v; x_eta^((mu_eta))) = mat(delim: "[", f_1 (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, t); f_2 (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, t); dots.v; f_eta (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, t)) + B (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, t) u \, $)

或者更紧凑地，由

#eq0($ x_k^((mu_k)) |_(k = 1 tilde.op eta) = f (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, t) + B (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, t) u \, $)

其中变量如第2章所述，$B (dot.op) in bb(R)^(r times r)$ 是满足假设2.3的分段连续矩阵函数。

类似地，通过应用全驱方法，我们可以设计控制器

#eqn("3.10", $ u = - B^(- 1) (dot.op) [f (dot.op) - f^(*) (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, t) - v] \, $)

使得系统动力学变为

#eqn("3.11", $ x_k^((mu_k)) |_(k = 1 tilde.op eta) = f^(*) (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, t) + v \, $)

其中 $f^(*) (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, t)$ 是期望的非线性向量函数。

对于非仿射多阶全驱系统

#eqn("3.12", $ x_k^((mu_k)) |_(k = 1 tilde.op eta) = f (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, t) + g (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, u \, t) \, $)

其中变量如第2章所述，$g (dot.op) in bb(R)^r$ 是满足假设2.4的分段连续向量函数，控制器可以设计为

#eqn("3.13", $ cases(u = - g^(- 1) (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, u' \, t), u' = f (dot.op) - f^(*) (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, t) - v) $)

这产生了相同的系统 (3.11)。

在如下情形下：

#eq0($ f^(*) (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, t) = mat(delim: "[", f_1^(*) (x_1^((0 tilde.op mu_1 - 1)) \, t); f_2^(*) (x_2^((0 tilde.op mu_2 - 1)) \, t); dots.v; f_eta^(*) (x_eta^((0 tilde.op mu_eta - 1)) \, t)) \, upright(" ") v = mat(delim: "[", v_1; v_2; dots.v; v_eta) \, $)

则控制器 (3.10) 产生一组独立的期望系统：

#eqn("3.14", $ x_k^((mu_k)) = f_k^(*) (x_k^((0 tilde.op mu_k - 1)) \, t) + v_k \, upright(" ") k = 1 \, 2 \, dots.h \, eta . $)

通过 FAS 方法，系统的非线性分量可以被灵活配置，而不局限于线性系统。这一一般性概念提供了更大的设计自由度，允许根据具体应用场景和性能要求选择最合适的非线性函数 $f^(*) \( dot.op \)$。

特别地，$f_k^(*) (x_k^((0 tilde.op mu_k - 1)) \, t) \,$$k = 1 \, 2 \, dots.h \, eta $ 为线性的情形将在下一节之后的章节中处理。

=== 3.1.3 有限时间镇定

正如上一节所指出的，FAS 方法的一个巨大优势在于，FAS 模型的全驱特性使我们能够消除任何不期望的系统动态，并直接为闭环系统指定任何期望的系统动态。通常的做法是，往往将期望的线性动态指定给闭环。然而，在某些情况下，也可以将非线性动态指定给闭环系统，以获得具有线性系统无法提供的某些期望特性的非线性闭环系统。

在本节中，我们展示这一点：将适当的非线性动态而非线性动态指定给闭环系统，以实现有限时间镇定。为使表述更简单，我们仅考虑单阶 FAS (3.1) 的控制。请注意，该过程可以很容易地推广到多阶 FAS。

使用我们的记号，上述 (3.2) 中的闭环系统等价于以下状态空间形式：

#eqn("3.15", $ dot(x)^((0 tilde.op n - 1)) = Phi (0_(0 tilde.op n - 1)) x^((0 tilde.op n - 1)) + B_c f^(*) (x^(\( 0 tilde.op n - 1 \)) \, t) \, $)

其中 $B_c = mat(delim: "[", 0, dots.h.c, 0, I_r)^(upright(T))$。展开后，上述系统 (3.15) 可以等价地转换为以下系统：

#eqn("3.16", $ cases(dot(x)_1 = x_2, dot(x)_2 = x_3, upright("    ") dots.v, dot(x)_(n - 1) = x_n, dot(x)_n = f^(*) (x_(1 tilde.op n) \, t)) $)

在微分同胚下

#eq0($ x_i = x^((i - 1)) \, upright(" ") i = 1 \, 2 \, dots.h \, n \, $)

这允许关系

#eq0($ f^(*) (x^(\( 0 tilde.op n - 1 \)) \, t) = f^(*) (x_(1 tilde.op n) \, t) . $)

在本小节的其余部分，让我们集中讨论有限时间镇定的具体问题 [见 Song et al. (2017) 和综述论文 Song et al. (2023)]。为便于表述，我们引入以下定义。

*定义 3.1* 函数 $f (x_(1 tilde.op n) \, t) in bb(R)^r$，其中 $x_(1 tilde.op n) in bb(R)^(n r) $，若它使系统 (3.16) 在某种意义下有限时间稳定，则称为允许有限时间稳定的函数。

因此，由上述可知，为了实现某种有限时间镇定，只需针对仿射系统 (3.1) 设计形如 (3.3) 的控制器，或针对非仿射系统 (3.4) 设计形如 (3.5) 的控制器，其中项 $f^(*) (x^(\( 0 tilde.op n - 1 \)) \, t)$ 使得相应的 $f^(*) (x_(1 tilde.op n) \, t)$ 是允许有限时间稳定的某种函数。

在文献中，有限时间镇定（包括预定时间镇定）已被广泛研究，并提出了多种不同类型的允许有限时间稳定的典型函数 (Song et al., 2023)。在 $r = 1$ 的情形下，例子包括以下三种类型：

#li([1.], [#set par(first-line-indent: 0pt); 允许有限时间稳定的函数 (Bhat & Bernstein, 2005)： #parbreak #eq0($ f^(*) (x) = - sum_(i = 1)^n k_i x_i^(alpha_i) \, $) #parbreak 其中 $k_i \,$$i = 1 \, 2 \, dots.h \, n $ 使多项式 $k_1 + k_2 s + dots.h.c + k_n s^(n - 1) + s^n$ 为 Hurwitz，且 $alpha_i \,$$i = 1 \, 2 \, dots.h \, n $ 由迭代公式给出。])
#v(0.2em)
#li([2.], [#set par(first-line-indent: 0pt); 允许以预定时间 $t_f$ 稳定的函数 (Ye & Song, 2022)： #parbreak #eq0($ f^(*) (x) = - sum_(i = 1)^n k_i gamma^(n + 1 - i) x_i \, thin thin gamma = frac(b, t_f - t) \, $) #parbreak 其中 $t_f > 0$ 表示期望的收敛时间，$b$ 是常数设计参数。])
#v(0.2em)
#li([3.], [#set par(first-line-indent: 0pt); 允许以预定时间 $t_f$ 稳定的函数 (Zhou & Shi, 2021)： #parbreak #eq0($ f^(*) \( x \) = - 1 / 2 B^(upright(T)) P \( gamma \) x \( t \) \, thin thin gamma = frac(b, t_f - t) \, $) #parbreak 其中 $t_f$ 和 $b$ 如上所述，$P \( gamma \)$ 是以下参数化李雅普诺夫方程的唯一正定解： #parbreak #eq0($ Phi (0_(0 tilde.op n - 1))^(upright(T)) P \( gamma \) + P \( gamma \) Phi (0_(0 tilde.op n - 1)) - P \( gamma \) B_c B_c^(upright(T)) P \( gamma \) = - gamma P \( gamma \) . $)])
#v(0.2em)

综上所述，若 $f^(*) (x_(1 tilde.op n) \, t)$ 是允许有限时间稳定的函数，则控制器 (3.3) 是全驱系统 (3.1) 的有限时间镇定控制器。在这种情况下，由 (3.2) 给出的相应闭环系统确实是有限时间稳定的。

最后，我们指出，按照本小节的思路，通过类似地定义允许某些其他性质的函数，我们可以考虑具有其他性质的单阶全驱系统 (3.1) 或多阶全驱系统 (3.9) 的控制。

== 3.2 将非线性问题转化为线性问题

FAS 模型的另一个巨大优势在于，它有助于将许多非线性控制问题转化为线性问题。在本节中，让我们通过几个主要的控制问题来强调 FAS 方法的这一特点，而基本镇定问题将在下一节中讨论。

=== 3.2.1 确定性系统

为方便起见，我们仅用单阶 FAS 来演示这一点。首先，让我们考虑确定性单阶 FAS (3.1)。

渐近跟踪

对于 FAS (3.1)，让我们引入输出方程

#eqn("3.17", $ y = C x^((0 tilde.op n - 1)) \, $)

以及给定的参考信号 $r (t) .$ 问题是让 $y (t)$ 跟踪 $r (t) .$

让我们将控制器 (3.6) 视为一种控制变换，其中 $v$ 是新的控制向量。在该控制变换下，跟踪问题被转化为

如下线性问题：

#eqn("3.18", $ cases(x^((n)) + A_(0 tilde.op n - 1) x^((0 tilde.op n - 1)) = v, y = C x^((0 tilde.op n - 1)), lim_(t arrow.r oo) (y (t) - r (t)) = 0 .) $)

现在，线性系统中跟踪控制的各种求解方法都可以应用。参考信号 $r (t)$ 可以是常值信号、时变信号或由参考模型生成的信号。在最后一种情况下，该问题实际上是一个模型参考跟踪问题 (Duan, 2022d)。

对于 FAS (3.1) 为子全驱系统的情况，该问题在 Duan (2026b) 中有较为详细的讨论。

最优控制

非线性最优控制一直是文献中的一个具有挑战性的问题。著名的庞特里亚金极大值原理给出了总体指导，但除了一些非常简单的系统外，在实际应用中很难实现。

这里让我们考虑系统 (3.1) 的一类特殊形式的指标：

#eqn("3.19", $ J = integral_0^oo (∥x^((0 tilde.op n - 1))∥_Q^2 + ∥x^((n))∥_R^2) upright(d) t \, $)

其中 $Q in bb(R)^(n r times n r)$ 是半正定的，且 $R in bb(R)^(r times r)$ 是正定的。

上述指标 (3.19) 的含义是使状态的导数尽可能小。这具有许多实际意义。例如，在卫星的稳态控制和消旋控制中，可能需要这样的指标。毕竟，当系统的所有状态导数都被最小化时，控制努力自然很小，因为整个系统不是剧烈动作，而是以节能模式工作。

同样，在控制变换 (3.6) 下，非线性最优控制问题被转化为以下著名的线性二次控制问题：

#eq0( $ cases(x^((n)) + A_(0 tilde.op n - 1) x^((0 tilde.op n - 1)) = v, min integral_0^oo (∥x^((0 tilde.op n - 1))∥_Q^2 + ∥x^((n))∥_R^2) upright(d) t .) $)

对于多阶子全驱系统，该问题同样在 Duan (2026b) 中有较为详细的讨论。

基于观测器的控制

考虑具有输出方程 (3.17) 的 FAS (3.1)。回顾一下，在控制变换 (3.6) 下，导出了线性系统 (3.8)。在此阶段，我们可以设计一个针对线性系统 (3.8) 的观测器，而不是针对原非线性系统的观测器。因此，基于观测器的控制器可给出为

#eqn("3.20", $ cases(u = - B^(- 1) \( dot.op \) (f (hat(x)^((0 tilde.op n - 1)) \, t) + A_(0 tilde.op n - 1) hat(x)^((0 tilde.op n - 1)) - v), dot(hat(x))^((0 tilde.op n - 1)) = Phi (A_(0 tilde.op n - 1)) hat(x)^((0 tilde.op n - 1)) + B_c v - L (y - C hat(x)^((0 tilde.op n - 1))) .) $)

显然，在以下情形下

#eq0($ B (x^((0 tilde.op n - 1)) \, t) = B (y \, t) \, $)

上述动态补偿器 (3.20) 是可实现的。当函数 $f (x^((0 tilde.op n - 1)) \, t)$ 满足某些适当的假设时，例如 Lipschitz 条件，可以建立闭环系统的渐近稳定性 (Duan, 2023a)。

这个问题将在第 11 章中作较为详细的讨论。

=== 3.2.2 不确定性系统

在本小节中，我们转而考虑如下不确定性系统：

#eqn("3.21", $ x^((n)) = f (x^((0 tilde.op n - 1)) \, t) + B (x^((0 tilde.op n - 1)) \, t) u + upright(U C T \,) $)

其中 UCT 表示“不确定项”，它可以是外部干扰或系统动态不确定性。通过控制变换 (3.6)，系统变为如下线性不确定性系统：

#eqn("3.22", $ x^((n)) + A_(0 tilde.op n - 1) x^((0 tilde.op n - 1)) = v + upright("UCT") . $)

当利用现有或新开发的针对不确定性线性系统的方法，设计出具有减小不确定项影响性质的适当控制器，如

#eqn("3.23", $ v = v_d (x^((0 tilde.op n - 1)) \, [upright("UCT")]) \, $)

其中 $[upright("UCT")]$ 表示不确定项的某些可能的粗略信息，则针对原非线性系统 (3.21) 的具有相同性质的控制器可给出如下：

#eq0( $ cases(u = - B^(- 1) (f (dot.op) + A_(0 tilde.op n - 1) x^((0 tilde.op n - 1)) - v), v = v_d (x^((0 tilde.op n - 1)) \, [upright("UCT")]) .) $)

干扰抑制与解耦

这对应于

#eqn("3.24", $ upright("UCT") = d (t) \, $)

其中 $d (t)$ 是外部干扰，它可以是多种类型的。在 Duan (2021f) 中，$d \( t \)$ 为直接外部干扰信号或由动态模型生成的信号的情形得到了有效解决。

值得指出的是，在 $d \( t \)$ 为随机白噪声信号的情形下，我们有可能将著名的 Kalman 滤波器应用于线性系统 (3.22)，以求解原线性系统中的滤波问题，并且基于这一思想，可进一步求解随机系统的某些最优控制问题。

这个问题将在第 4 章中作较为详细的讨论。

鲁棒控制

这对应于

#eq0($ upright("UCT") = Delta f \( x^(\( 0 tilde.op n - 1 \)) \, t \) upright(",") $)

其中 $Delta f$ 是动态不确定性。关于该问题的详细处理可参见 Duan (2021c)。同样，这个问题将在第 5 章第一节中作较为详细的讨论。

自适应控制

这对应于

#eq0($ upright("UCT") = H^(upright(T)) \( x^(\( 0 tilde.op n - 1 \)) \, t \) theta upright(",") $)

其中 $theta$ 是未知参数向量，而 $H^(upright(T)) \( dot.op \, t \)$ 是适当维数的矩阵函数。该问题在 Duan (2021d) 中处理。对于时变参数 $theta$，实现了闭环系统的最终有界性。当参数向量限制为常值时，获得闭环系统的全局渐近稳定性。

该问题在第 5 章第二节中作了较为详细的讨论。

鲁棒自适应控制

这对应于

#eq0($ upright("UCT") = Delta f \( x^(\( 0 tilde.op n - 1 \)) \, t \) + H^(upright(T)) \( x^(\( 0 tilde.op n - 1 \)) \, t \) theta upright(".") $)

该问题的详细处理可见 Duan (2021e)。同样，该问题在第 5 章第三节中作了较为详细的讨论。

*注 3.1* 为方便起见，在本节中，我们仅提及所考虑的确定性系统 (3.1) 和不确定性系统 (3.21) 为全局全驱系统的情况。事实上，所有处理均可推广到如下情形，其中

所考虑的确定性系统 (3.1) 和不确定性系统 (3.21) 是子全驱系统。更重要的是，正是后一种情形真正揭示了全驱方法的优势与威力。

*注 3.2* 我们指出，干扰解耦与抑制问题在第 4 章研究；鲁棒控制、自适应控制和鲁棒自适应控制问题在第 5 章研究；全驱系统的基于观测器的控制问题在第 11 章处理。请注意，渐近跟踪和次优控制问题是针对子全驱系统提出的，并在本书第二卷 (Duan, 2026b) 中讨论。

== 3.3 反馈线性化

=== 3.3.1 单阶全驱系统

关于全驱系统 (3.1) 控制的以下重要事实可见 Duan (2020a, 2021a)。

*定理 3.1* 令 $A_(0 tilde.op n - 1) in bb(R)^(r times n r)$ 为一组任意给定的矩阵。则以下控制器

#eqn("3.25", $ cases(u = - g^(- 1) (x^(\( 0 tilde.op n - 1 \)) \, u' \, t), u' = f (x^(\( 0 tilde.op n - 1 \)) \, t) + A_(0 tilde.op n - 1) x^(\( 0 tilde.op n - 1 \)) - v) $)

对于系统 (3.4)，其中 $v in bb(R)^r$ 为外部信号，产生线性时不变 (LTI) 闭环系统

#eqn("3.26", $ x^(\( n \)) + A_(0 tilde.op n - 1) x^(\( 0 tilde.op n - 1 \)) = v . $)

请注意，对于仿射单阶全驱系统 (3.1)，

#eq0($ g (x^(\( 0 tilde.op n - 1 \)) \, u \, t) = B (x^(\( 0 tilde.op n - 1 \)) \, t) u \, $)

上述控制器 (3.25) 简化为

#eqn("3.27", $ cases(u = - B^(- 1) (x^(\( 0 tilde.op n - 1 \)) \, t) (A_(0 tilde.op n - 1) x^(\( 0 tilde.op n - 1 \)) + u^(*)), u^(*) = f (x^(\( 0 tilde.op n - 1 \)) \, t) - v .) $)

应当注意，线性系统 (3.26) 等价于以下状态空间形式：

#eqn("3.28", $ dot(x)^((0 tilde.op n - 1)) = Phi (A_(0 tilde.op n - 1)) x^((0 tilde.op n - 1)) + B_c v \, $)

其中

#eqn("3.29", $ B_c = mat(delim: "[", 0, dots.h.c, 0, I_r)^(upright(T)) . $)

注意，(3.26)中的系数矩阵 $A_(0 tilde.op n - 1)$ 由设计者选择。上述结果表明，FAS 的控制器可以很容易地设计，从而得到一个具有任意期望特征结构的 LTI 闭环系统。

此外，容易观察到，当所有 $A_i$, $i = 0 \, 1 \, dots.h \, n - 1$ 都被选择为对角矩阵时，可立即得到 $r$ 个解耦系统。这一事实表明，系统解耦作为非线性控制领域中的一个难题，也可以很容易地用 FAS 方法解决。此外，我们指出，上述评论也适用于本书第二卷 (Duan, 2026b) 中讨论的子 FAS 控制情形。

=== 3.3.2 多阶 FAS 的解耦设计

如前所述，多阶 FAS 的控制有两种设计，即耦合设计和解耦设计 (Duan, 2021g)。前者产生一个全维的整体线性系统，后者产生 $eta$ 个维数较小的解耦线性系统。这里，我们仅给出如下结果所示的解耦设计。

*定理 3.2* 设 $A_(k \, 0 tilde.op mu_k - 1) in bb(R)^(r_k times mu_k r_k) \, med k = 1 \, 2 \, dots.h \, eta$ 为一组任意给定的矩阵。则以下控制器

#eqn("3.30", $ cases(u = - g^(- 1) (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, u' \, t), u' = f (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, t) + mat(delim: "[", A_(1 \, 0 tilde.op mu_1 - 1) x_1^((0 tilde.op mu_1 - 1)); A_(2 \, 0 tilde.op mu_2 - 1) x_2^((0 tilde.op mu_2 - 1)); dots.v; A_(eta \, 0 tilde.op mu_eta - 1) x_eta^((0 tilde.op mu_eta - 1))) - v) $)

用于非仿射 FAS (3.12)，其中

#eqn("3.31", $ v = mat(delim: "[", v_1^(upright(T)), v_2^(upright(T)), dots.h.c, v_eta^(upright(T)))^(upright(T)) \, quad v_k in bb(R)^(r_k) \, $)

为外部信号向量，产生以下一组解耦 LTI 闭环系统：

#eqn("3.32", $ x_k^((mu_k)) + A_(k \, 0 tilde.op mu_k - 1) x_k^((0 tilde.op mu_k - 1)) = v_k \, quad k = 1 \, 2 \, dots.h \, eta . $)

在以下情形下

#eqn("3.33", $ g (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, u \, t) = B (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, t) u \, $)

非仿射 FAS (3.12) 变为仿射 FAS (3.9)，且控制器 (3.30) 简化为

#eqn("3.34", $ cases(u = - B^(- 1) (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, t) (mat(delim: "[", A_(1 \, 0 tilde.op mu_1 - 1) x_1^((0 tilde.op mu_1 - 1)); A_(2 \, 0 tilde.op mu_2 - 1) x_2^((0 tilde.op mu_2 - 1)); dots.v; A_(eta \, 0 tilde.op mu_eta - 1) x_eta^((0 tilde.op mu_eta - 1))) + u^(*)), u^(*) = f (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, t) - v .) $)

请注意，(3.32) 中闭环系统的状态空间形式为

#eqn("3.35", $ dot(x)_k^((0 tilde.op mu_k - 1)) = Phi (A_(k \, 0 tilde.op mu_k - 1)) x_k^((0 tilde.op mu_k - 1)) + B_(c k) v_k \, quad k = 1 \, 2 \, dots.h \, eta \, $)

其中，再次按照我们的记号，

#eqn("3.36", $ Phi (A_(k \, 0 tilde.op mu_k - 1)) & = mat(delim: "[", 0, I_(r_k), dots.h.c, 0; 0, 0, dots.down, dots.v; dots.v, dots.v, dots.h.c, I_(r_k); - A_(k \, 0), - A_(k \, 1), dots.h.c, - A_(k \, mu_k - 1)) \, quad B_(c k) = mat(delim: "[", 0; dots.v; 0; I_(r_k)) \,\
k & = 1 \, 2 \, dots.h \, eta . $)

闭环系统的稳定性和性能可通过适当选择系数 $A_(k \, 0 tilde.op mu_k - 1) \, quad k = 1 \, 2 \, dots.h \, eta$ (Duan, 1992a, 1993a, 另见 3.4.1 节) 来实现。

=== 3.3.3 多阶 FAS 的耦合设计

对于多阶 FAS 的控制，有两种设计，即耦合设计和解耦设计 (Duan, 2021g)。前者产生一个全维的整体线性系统，后者产生 $eta$ 个维数较小的解耦线性系统。这里，我们仅给出如下结果所示的更复杂的耦合设计。

*定理 3.3* 设 $A_E in bb(R)^(r times 𝜘_0)$ 为任意给定的矩阵。则以下控制器

#eqn("3.37", $ cases(u = - g^(- 1) (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, u' \, t), u' = f (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, t) - A_E x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) - v) $)

用于系统 (3.12)，其中 $v in bb(R)^r$ 为外部信号，产生以下闭环系统：

#eqn("3.38", $ x_k^((mu_k)) |_(k = 1 tilde.op eta) = A_E x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) + v . $)

当 (3.33) 成立时，上述控制器 (3.37) 简化为以下针对仿射全驱系统 (3.9) 的控制器：

#eqn("3.39", $ cases(u = - B^(- 1) (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, t) (- A_E x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) + u^(*)), u^(*) = f (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, t) - v .) $)

== 3.4 控制器参数的参数化解

本节进一步给出反馈线性化控制器中所涉及参数的参数化解。为节省篇幅，这里仅处理多阶情形。

=== 3.4.1 解耦设计

在第 3.3.2 节中，针对非仿射全驱系统 (3.12) 所提出的解耦控制器 (3.30)，或针对仿射全驱系统 (3.9) 的 (3.34)，涉及一系列参数矩阵 $A_(k \, 0 tilde.op mu_k - 1) \, quad k = 1 \, 2 \, dots.h \, eta .$ 这里我们给出这些参数的参数化解。

回顾闭环系统 (3.35) 中的矩阵 $Phi (A_(k \, 0 tilde.op mu_k - 1)) \, quad k = 1 \, 2 \, dots.h \, eta $ 由 (3.36) 给出。我们的目的是使这些矩阵具有期望的特征结构。

直接应用命题 1.1，我们立即得到以下结果。

*定理 3.4* 设 $k in 1 \, 2 \, dots.h.c \, eta$。则，对于任意矩阵 $F_k in bb(R)^(mu_k r_k times mu_k r_k) $，所有矩阵 $A_(k \, 0 tilde.op mu_k - 1)$ 与 $V_k in bb(R)^(mu_k r_k times mu_k r_k) $ 满足 $det V_k eq.not 0$ 以及

#eqn("3.40", $ Phi_k (A_(k \, 0 tilde.op mu_k - 1)) = V_k F_k V_k^(- 1) \, $)

由下式给出

#eqn("3.41", $ A_(k \, 0 tilde.op mu_k - 1) = - Z_k F_k^(mu_k) V_k^(- 1) (Z_k \, F_k) \, $)

以及

#eqn("3.42", $ V_k = V_k (Z_k \, F_k) = mat(delim: "[", Z_k; Z_k F_k; dots.v; Z_k F_k^(mu_k - 1)) \, $)

其中 $Z_k in bb(R)^(r_k times mu_k r_k)$ 为满足

#eqn("3.43", $ det V_k (Z_k \, F_k) eq.not 0 . $)

上述定理清楚地建立了控制器参数 $A_(k \, 0 tilde.op mu_k - 1) \,$$k = 1 \, 2 \, dots.h.c \, eta$ 的一般参数化解，这些参数可任意配置闭环系统 (3.35) 的期望特征结构。进一步，令

#eq0($ F & = upright("diag") (F_1 \, F_2 \, dots.h.c \, F_eta) \,\
V & = upright("diag") (V_1 \, V_2 \, dots.h.c \, V_eta) \, $)

整个闭环系统可表示为

#eqn("3.44", $ dot(x)_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) = (V F V^(- 1)) x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, $)

其具有清晰的、可任意配置的特征结构。特别地，闭环特征值（或极点）由矩阵 $F $ 的特征值给出，或等价地，由 $F_k \,$$k = 1 \, 2 \, dots.h \, eta$ 的特征值给出。整个设计中所提供的设计自由度 (DOFs) 由两部分组成，第一部分在于矩阵 $F $ 的选择，第二部分由 $Z_k in bb(R)^(r_k times mu_k r_k) \,$$k = 1 \, 2 \, dots.h \, eta$ 给出，其贡献为

#eqn("3.45", $ d_(upright("freedom"))^(upright("d")) = mu_1 r_1^2 + mu_2 r_2^2 + dots.h.c + mu_eta r_eta^2 . $)

这些自由度可被适当利用以实现附加的系统性能（参见，例如，Duan, 1992a, 1993a, 2002, 2024a, 2024b, 2025a）。

=== 3.4.2 耦合设计

在第 3.3.3 节中，针对非仿射全驱系统 (3.12) 所提出的耦合控制器 (3.37)，或针对仿射全驱系统 (3.9) 的 (3.39)，涉及一个参数矩阵 $A_E .$ 这里我们给出该参数矩阵的参数化解。

为实现这一点，我们分别将非仿射全驱系统 (3.12) 的耦合控制器 (3.37) 和仿射全驱系统 (3.9) 的控制器 (3.39) 等价地重写为

#eqn("3.46", $ cases(u = - g^(- 1) (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, u^(*) \, t), u^(*) = f (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, t) - u', u' = A_E x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) + v) $)

以及

#eqn("3.47", $ cases(u = - B^(- 1) (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, t) (f (x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) \, t) - u'), u' = A_E x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) + v .) $)

将上述控制器 (3.46) 应用于非仿射全驱系统 (3.12)，以及控制器 (3.47) 和仿射全驱系统 (3.9)，分别得到，首先，线性系统

#eqn("3.48", $ x_k^((mu_k)) |_(k = 1 tilde.op eta) = u' \, $)

其可分解为

#eqn("3.49", $ x_k^((mu_k)) = u'_k \, upright(" ") k = 1 \, 2 \, dots.h \, eta \, $)

其中

#eq0($ u' = mat(delim: "[", u'_1; u'_2; dots.v; u'_eta) \, u'_k in bb(R)^(r_k) . $)

接下来，将线性反馈控制器

#eqn("3.50", $ u' = A_E x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) + v $)

应用于系统 (3.48)，得到与 (3.38) 中相同的闭环系统。

显然，系统 (3.49) 可以写成状态空间形式：

#eqn("3.51", $ dot(x)_k^((0 tilde.op mu_k - 1)) = Phi (0_(0 tilde.op mu_k - 1)) x_k^((0 tilde.op mu_k - 1)) + B_(c k) u'_k \, upright(" ") k = 1 \, 2 \, dots.h \, eta \, $)

其中

#eq0($ Phi (0_(0 tilde.op mu_k - 1)) = mat(delim: "[", 0, I_(r_k), dots.h.c, 0; 0, 0, dots.down, dots.v; dots.v, dots.v, dots.h.c, I_(r_k); 0, 0, dots.h.c, 0) \, quad k = 1 \, 2 \, dots.h \, eta . $)

定义

#eq0($ A & = upright("diag") (Phi (0_(0 tilde.op mu_k - 1)) \, upright(" ") k = 1 \, 2 \, dots.h \, eta) \,\
B & = upright("diag") (B_(c k) \, upright(" ") k = 1 \, 2 \, dots.h \, eta) \, $)

则 (3.51) 中的系统集合可以更紧凑地写为

#eqn("3.52", $ dot(x)_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) = A x_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op eta) + B u' . $)

等价地，我们现在可以将控制器 (3.50) 应用于上述线性系统 (3.52)。基于定理 1.1，可以立即给出如下设计步骤。

#li([Step 1], [#set par(first-line-indent: 0pt); 选择 #parbreak #eqn("3.53", $ N_k (s) = mat(delim: "[", I_(r_k); I_(r_k) s; dots.v; I_(r_k) s^(mu_k - 1)) \, quad D_k (s) = I_(r_k) s^(mu_k) . $) #parbreak 显然，$N_k (s)$ 和 $D_k (s)$ 是右互质的，并满足右互质 #parbreak 分解（RCF） #parbreak #eq0($ [s I_(mu_k r_k) - Phi_k (0_(0 tilde.op mu_k - 1))]^(- 1) B_(c k) & = N_k (s) D_k^(- 1) (s) \,\
k & = 1 \, 2 \, dots.h \, eta . $)])
#v(0.2em)
#li([Step 2], [#set par(first-line-indent: 0pt); 定义 #parbreak #eqn("3.54", $ cases(N (s) = upright("blockdiag") (N_k (s) \, quad k = 1 \, 2 \, dots.h \, eta), D (s) = upright("blockdiag") (D_k (s) \, quad k = 1 \, 2 \, dots.h \, eta) .) $) #parbreak 可以验证 $N (s)$ 和 $D (s)$ 是右互质的，并满足 RCF (1.14)。])
#v(0.2em)
#li([Step 3], [#set par(first-line-indent: 0pt); 根据定理 1.1，通过下式求解参数矩阵 $A_E in bb(R)^(r times 𝜘_0)$ 的一般参数化表达式 #parbreak #eqn("3.55", $ cases(A_E = W V^(- 1), V = N_0 Z + N_1 Z F + dots.h.c + N_omega Z F^omega, W = D_0 Z + D_1 Z F + dots.h.c + D_omega Z F^omega) $) #parbreak 其中参数矩阵 $Z in bb(R)^(r times 𝜘_0)$ 需要满足形如 (1.17) 的约束，$F$ 是具有设计特征结构的矩阵。])
#v(0.2em)

尽管矩阵 $F$ 的选择存在自由度，但上述设计中存在的自由度由参数矩阵 $Z in bb(R)^(r times 𝜘_0) .$ 表示。鉴于参数矩阵 $Z $ 的维数，耦合设计提供的自由度为

#eq0($ d_(upright("freedom"))^(upright("c")) = sum_(k = 1)^eta r_k sum_(i = 1)^eta r_i mu_i . $)

*注 3.3* 解耦控制设计显然非常简单，而耦合设计的优势在于它提供了更多的自由度。这可以清楚地从下式看出

#eq0($ d_(upright("freedom"))^(upright("c")) - d_(upright("freedom"))^(upright("d")) & = sum_(k = 1)^eta (sum_(i = 1)^eta r_k r_i mu_i - r_k^2 mu_k)\
 & = sum_(k = 1)^eta sum_(i = 1\
i eq.not k)^eta r_k r_i mu_i . $)

当得到恰当利用时，这些额外的自由度可以使系统具有更好的性能。

=== 3.4.3 基本问题

从上述内容容易看出，控制增益 $A_(k \, 0 tilde.op mu_k - 1)$ 可以针对每个子系统分别设计。因此，全驱系统的控制最终归结为寻找一个参数矩阵 $A_(0 tilde.op n - 1)$，使得系统

#eqn("3.56", $ x^((n)) + A_(0 tilde.op n - 1) x^((0 tilde.op n - 1)) = 0 $)

是渐近稳定的。

为解决此问题，我们将系统 (3.56) 改写为状态空间形式

#eqn("3.57", $ dot(x)^((0 tilde.op n - 1)) = Phi (A_(0 tilde.op n - 1)) x^((0 tilde.op n - 1)) . $)

因此，我们只需找到适当的参数矩阵 $A_(0 tilde.op n - 1)$，使得 $Phi (A_(0 tilde.op n - 1))$ 是赫尔维茨的。由于一个矩阵是赫尔维茨的当且仅当它与同维数的赫尔维茨矩阵相似，并且

#eqn("3.58", $ Phi (A_(0 tilde.op n - 1)) = Phi (0_(0 tilde.op n - 1)) - B_c A_(0 tilde.op n - 1) \, $)

该问题最终转化为以下问题。

*问题 3* 1（基本问题） 对于任意选定的赫尔维茨矩阵 $F in bb(R)^(n r times n r)$，求参数矩阵 $A_(0 tilde.op n - 1)$，使得以下方程成立：

#eqn("3.59", $ Phi (0_(0 tilde.op n - 1)) - B_c A_(0 tilde.op n - 1) = V F V^(- 1) \, $)

其中 $V in bb(R)^(n r times n r)$ 是某个非奇异矩阵。

注意到，上述初等问题总是有解的（见命题 1.1），因为容易观察到 $(Phi (0_(0 tilde.op n - 1)) \, B_c)$ 是能控的。Duan et al. (2024) 对该问题进行了深入研究，其中提出了该一般问题的完整且显式的参数化解。此外，还提出了最常用特殊情形的完整且显式参数化解，这些特殊情形仅由整数对 $n$ 和 $r$ 的变化确定。这些解的集合可视为应用中的解数据库。

*注 3.4* 借助上述准备，容易理解，连续时间系统的控制，无论线性还是非线性，无论时变还是时不变，无论是否具有时滞，最终都归结为求解初等问题，即问题 3.1。对于离散时间系统（见 Duan, 2022f），也可得到类似结论，其中矩阵 $F$ 需要是 Schur 的而不是 Hurwitz 的。

*注 3.5* 在科学研究中，经常看到一类问题被转换为另一类问题，但上述特定转换在两个方面是特殊的：(1) 可转换问题的范围惊人地广泛，正如我们所看到的；(2) 最终转换得到的问题结果不是一个类，而是单个问题，即特定矩阵对 $(Phi (0_(0 tilde.op n - 1)) \, B_c)$ 的特征结构配置，它仅由两个参数 $n$ 和 $r .$ 确定。

== 3.5 说明性例子

在给出例子之前，让我们总结全局全驱系统方法的一般步骤。

=== 3.5.1 全局全驱系统方法的基本步骤

已经在上面的小节中看到了 FAS 模型在镇定中的优势，我们现在可以给出 FAS 方法的基本步骤（见图 3.1）。

假设我们已经获得了一个所谓的原始系统，其模型由某些物理定律导出。为了实现该系统的镇定，我们执行以下步骤：

#li([Step 1], [#set par(first-line-indent: 0pt); 找到一个同胚 $phi$，在该同胚下原始物理系统被 #parbreak 转换为全局全驱系统；])
#v(0.2em)
#li([Step 2], [#set par(first-line-indent: 0pt); 为所得到的 FAS 设计形式为 (3.25) 或 (3.30) 的标准控制器，并获得一个线性闭环系统；])
#v(0.2em)
#li([Step 3], [#set par(first-line-indent: 0pt); 基于步骤 2 中得到的控制器和同胚 $phi^(- 1)$，获得原始系统的控制器；])
#v(0.2em)
#li([Step 4], [#set par(first-line-indent: 0pt); 对于步骤 2 中得到的线性闭环系统，获得其响应的解析表达式；以及])
#v(0.2em)
#li([Step 5], [#set par(first-line-indent: 0pt); 基于步骤 4 中得到的响应以及同胚 $phi^(- 1)$， #parbreak 获得并分析对应于 #parbreak 原系统的闭环系统的响应。])
#v(0.2em)

关于上述过程，我们有以下陈述。

#figcetz(fig31(), [图 3.1　全局全驱系统方法的一般过程])

#li([•], [#set par(first-line-indent: 0pt); 原始物理系统不一定采用状态空间形式，而可以是按物理定律建模时最初采用的任何形式。它可能复杂到 #parbreak 具有时变特性和时滞。然而，这一基本过程不能直接应用于那些具有动态不确定性或未知参数的原始系统。为处理具有动态不确定性、未知参数、干扰和参考信号的系统，需要以某些方式对该过程进行修改。])
#v(0.2em)
#li([•], [#set par(first-line-indent: 0pt); 在某些复杂应用中，上述过程可反复应用于某些子系统，而不是整个原始物理系统（见第 12 章）。])
#v(0.2em)
#li([•], [#set par(first-line-indent: 0pt); 理论上保证，步骤 4 中得到的闭环响应总是指数收敛到零。然而，对应于原系统的闭环响应可能并非如此。它还取决于同胚 $phi^(- 1)$。通常，收敛到零是有保证的，但可能不是指数收敛。])
#v(0.2em)

上述过程的图示见图 3.1。带单箭头的虚线表示难以完成的路线，带双箭头的虚线表示无需执行的路线。

=== 3.5.2 例 1：单阶全驱系统

让我们考虑以下系统（Isidori, 1995, p. 358）：

#eqn("3.60", $ cases(dot(x)_1 = x_1 + x_1 x_4 + x_3 u_1 + u_2, dot(x)_2 = x_2 upright(e)^(x_3) + u_1, dot(x)_3 = x_2 + x_3^2, dot(x)_4 = x_1 + x_2 - x_4 + x_1 x_4 + (1 + x_3) u_1 + u_2) $)

其中 $x_i \,$$i = 1 \, 2 \, 3 \, 4 $ 是状态，$u_i \,$$i = 1 \, 2 $ 是输入。

一个等价的状态空间形式

将系统 (3.60) 写成如下形式：

#eq0($ dot(x)_(1 tilde.op 4) = f (x_(1 tilde.op 4)) + B (x_(1 tilde.op 4)) u_(1 tilde.op 2) \, $)

其中

#eq0($ f (x_(1 tilde.op 4)) = mat(delim: "[", x_1 + x_1 x_4; x_2 upright(e)^(x_3); x_2 + x_3^2; x_1 + x_2 - x_4 + x_1 x_4) \, med B (x_(1 tilde.op 4)) = mat(delim: "[", x_3, 1; 1, 0; 0, 0; 1 + x_3, 1) . $)

令

#eqn("3.61", $ Q = mat(delim: "[", - 1, - 1, quad 0, quad 1; 0, 0, quad 1, quad 0; 0, 1, quad 0, quad 0; 1, 0, quad 0, quad 0) \, $)

则容易验证

#eq0($ Q B (x_(1 tilde.op 4)) = mat(delim: "[", 0_(2 times 2); G (x_3)) \, $)

其中

#eq0($ G (x_3) = mat(delim: "[", 1, quad 0; x_3, quad 1) . $)

由变换

#eqn("3.62", $ y_(1 tilde.op 4) = Q x_(1 tilde.op 4) \, $)

即，

#eq0( $ cases(y_1 = - x_1 - x_2 + x_4, y_2 = x_3, y_3 = x_2, y_4 = x_1) $)

可得

#eq0($ dot(y)_1 & = - dot(x)_1 - dot(x)_2 + dot(x)_4\
 & = - x_1 - x_1 x_4 - x_3 u_1 - u_2 - x_2 upright(e)^(x_3) - u_1\
 &  & + x_1 + x_2 - x_4 + x_1 x_4 + \( 1 + x_3 \) u_1 + u_2\
 & = x_2 - x_4 - x_2 upright(e)^(x_3)\
 & = - y_1 - y_4 - y_3 upright(e)^(y_2) \,\
dot(y)_2 & = dot(x)_3\
 & = x_2 + x_3^2\
 & = y_3 + y_2^2 \,\
dot(y)_3 & = dot(x)_2\
 & = x_2 upright(e)^(x_3) + u_1\
 & = y_3 upright(e)^(y_2) + u_1 \,\
dot(y)_4 & = dot(x)_1\
 & = x_1 + x_1 x_4 + x_3 u_1 + u_2\
 & = y_4 + y_4 \( y_1 + y_3 + y_4 \) + y_2 u_1 + u_2 . $)

由这些，系统 (3.60) 可以等价地写成以下两个子系统：

#eqn("3.63", $ mat(delim: "[", dot(y)_1; dot(y)_2) & = mat(delim: "[", - y_1 - y_4 - y_3 e^(y_2); y_2^2 + y_3) \,\
mat(delim: "[", dot(y)_3; dot(y)_4) & = mat(delim: "[", y_3 e^(y_2); y_4 + y_4^2 + y_1 y_4 + y_3 y_4) + mat(delim: "[", 1, 0; y_2, 1) mat(delim: "[", u_1; u_2) . $)

#eqn("3.64", $ mat(delim: "[", dot(y)_1; dot(y)_2) & = mat(delim: "[", - y_1 - y_4 - y_3 e^(y_2); y_2^2 + y_3) \,\
mat(delim: "[", dot(y)_3; dot(y)_4) & = mat(delim: "[", y_3 e^(y_2); y_4 + y_4^2 + y_1 y_4 + y_3 y_4) + mat(delim: "[", 1, 0; y_2, 1) mat(delim: "[", u_1; u_2) . $)

全驱系统模型

由 (3.63)，可得

#eq0($ y_3 & = dot(y)_2 - y_2^2 \,\
y_4 & = - y_1 - dot(y)_1 - y_3 upright(e)^(y_2)\
 & = - y_1 - dot(y)_1 - (dot(y)_2 - y_2^2) upright(e)^(y_2) . $)

基于这些关系，我们引入以下微分同胚：

#eqn("3.65", $ cases(z_1 = y_1, z_2 = y_2, dot(z)_1 = - y_1 - y_4 - y_3 upright(e)^(y_2), dot(z)_2 = y_3 + y_2^2) $)

其逆为

#eqn("3.66", $ cases(y_1 = z_1, y_2 = z_2, y_3 = dot(z)_2 - z_2^2, y_4 = - z_1 - dot(z)_1 - (dot(z)_2 - z_2^2) upright(e)^(z_2) .) $)

对系统 (3.63) 取微分，给出

#eqn("3.67", $ mat(delim: "[", dot.double(y)_1; dot.double(y)_2) & = mat(delim: "[", - dot(y)_1 - dot(y)_4 - dot(y)_3 upright(e)^(y_2) - dot(y)_2 y_3 upright(e)^(y_2); 2 y_2 dot(y)_2 + dot(y)_3)\
 & = mat(delim: "[", - dot(y)_1 - dot(y)_2 y_3 upright(e)^(y_2); 2 y_2 dot(y)_2) + mat(delim: "[", - upright(e)^(y_2), - 1; 1, 0) mat(delim: "[", dot(y)_3; dot(y)_4) . $)

进一步，将 (3.64) 代入上述式子可得

#eqn("3.68", $ mat(delim: "[", dot.double(y)_1; dot.double(y)_2) & = mat(delim: "[", - dot(y)_1 - dot(y)_2 y_3 upright(e)^(y_2) - y_4 - y_4^2 - y_1 y_4 - y_3 y_4 - y_3 upright(e)^(2 y_2); y_3 upright(e)^(y_2) + 2 y_2 dot(y)_2)\
 &  & + mat(delim: "[", - y_2 - upright(e)^(y_2), quad - 1; 1, quad quad 0) mat(delim: "[", u_1; u_2) . $)

接下来，利用上述 (3.68) 以及变换 (3.65) 和 (3.66)，可得

#eq0($ dot.double(z)_1 & = dot.double(y)_1\
 & = - dot(y)_1 - dot(y)_2 y_3 upright(e)^(y_2) - y_3 upright(e)^(2 y_2)\
 & quad - \( 1 + y_1 + y_3 + y_4 \) y_4 - y_2 u_1 - upright(e)^(y_2) u_1 - u_2\
 & = - dot(z)_1 - dot(z)_2 \( z^dot.op_2 - z_2^2 \) upright(e)^(z_2)\
 & quad - \( dot(z)_2 - z_2^2 \) upright(e)^(2 z_2) - z_2 u_1 - upright(e)^(z_2) u_1 - u_2\
 & quad + \( 1 + z_1 + dot(z)_2 - z_2^2 - z_1 - dot(z)_1 - \( dot(z)_2 - z_2^2 \) upright(e)^(z_2) \)\
 & quad times \( z_1 + dot(z)_1 + \( dot(z)_2 - z_2^2 \) upright(e)^(z_2) \)\
 & = - dot(z)_1 - \( dot(z)_2 - z_2^2 \) \( dot(z)_2 upright(e)^(z_2) + upright(e)^(2 z_2) \)\
 & quad - z_2 u_1 - upright(e)^(z_2) u_1 - u_2\
 & quad + \( 1 + dot(z)_2 - z_2^2 - dot(z)_1 - \( dot(z)_2 - z_2^2 \) upright(e)^(z_2) \)\
 & quad times \( z_1 + dot(z)_1 + \( dot(z)_2 - z_2^2 \) upright(e)^(z_2) \) \,\
dot.double(z)_2 & = dot.double(y)_2\
 & = 2 y_2 dot(y)_2 + y_3 upright(e)^(y_2) + u_1\
 & = 2 z_2 dot(z)_2 + \( dot(z)_2 - z_2^2 \) upright(e)^(z_2) + u_1 \, $)

这给出系统的以下全驱系统模型：

#eqn("3.69", $ mat(delim: "[", dot.double(z)_1; dot.double(z)_2) = h (z_(1 tilde.op 2)^(\( 0 tilde.op 1 \))) + L (z_2) u \, $)

其中

#eqn("3.70", $ L (z_2) & = mat(delim: "[", - z_2 - upright(e)^(z_2), quad - 1; 1, quad quad 0) \,\
h (z_(1 tilde.op 2)^(\( 0 tilde.op 1 \))) & = mat(delim: "[", - dot(z)_1 + (1 - zeta + dot(z)_2 - z_2^2) (z_1 + zeta) - eta; (dot(z)_2 - z_2^2) upright(e)^(z_2) + 2 z_2 dot(z)_2) \, $)

#eqn("3.71", $ L (z_2) & = mat(delim: "[", - z_2 - upright(e)^(z_2), quad - 1; 1, quad quad 0) \,\
h (z_(1 tilde.op 2)^(\( 0 tilde.op 1 \))) & = mat(delim: "[", - dot(z)_1 + (1 - zeta + dot(z)_2 - z_2^2) (z_1 + zeta) - eta; (dot(z)_2 - z_2^2) upright(e)^(z_2) + 2 z_2 dot(z)_2) \, $)

具有

#eqn("3.72", $ zeta & = dot(z)_1 + (dot(z)_2 - z_2^2) upright(e)^(z_2) \,\
eta & = (dot(z)_2 - z_2^2) (e^(2 z_2) + dot(z)_2 upright(e)^(z_2)) . $)

#eqn("3.73", $ zeta & = dot(z)_1 + (dot(z)_2 - z_2^2) upright(e)^(z_2) \,\
eta & = (dot(z)_2 - z_2^2) (e^(2 z_2) + dot(z)_2 upright(e)^(z_2)) . $)

解耦设计

由前面关于解耦设计的定理 3.2 可知，该系统的控制器随后由下式给出：

#eqn("3.74", $ u = - L^(- 1) (z_2) (h (z_(1 tilde.op 2)^((0 tilde.op 1))) + mat(delim: "[", a_1 dot(z)_1 + a_0 z_1; b_1 dot(z)_2 + b_0 z_2)) \, $)

其中 $a_i$ 和 $b_i \,$$i = 0 \, 1 $ 均为正实标量。通过使用变换 (3.65)，该控制器可以立即转换为变量 $y_(1 tilde.op 4) $ 的反馈形式，并通过进一步使用变换 $x_(1 tilde.op 4)$ 转换为原始状态 $x_(1 tilde.op 4) = Q^(- 1) y_(1 tilde.op 4)$ 的反馈形式。

显然，将控制器 (3.74) 应用于所得到的全驱系统 (3.69) 得到以下闭环系统：

#eqn("3.75", $ cases(dot.double(z)_1 + a_1 dot(z)_1 + a_0 z_1 = 0, dot.double(z)_2 + b_1 dot(z)_2 + b_0 z_2 = 0 .) $)

在该仿真中，控制器参数选择为

#eq0($ a_1 = a_0 = 2 \, #h(0em) b_1 = 6 \, thin thin b_0 = 5 \, $)

其给出闭环特征值 $- 1 plus.minus upright(i)$，以及 $- 2$、$- 3$。一旦从闭环系统 (3.75) 得到 $z_(1 tilde.op 2)^((0 tilde.op 1))$，则可通过变换 (3.65) 得到 $y_(1 tilde.op 4)$，并进一步利用变换 $x_(1 tilde.op 4)$ 得到 $x_(1 tilde.op 4) = Q^(- 1) y_(1 tilde.op 4)$。

当闭环系统的初始值，即 $z_(1 tilde.op 2)^((0 tilde.op 1)) (0)$ 选为

#eq0($ z_1 (0) = z_2 (0) = 0.1 \, thin thin dot(z)_1 (0) = 0.2 \, thin thin dot(z)_2 (0) = 0.2 \, $)

进行仿真，结果如图 3.2 和 3.3 所示。

耦合设计

全驱系统 (3.69)–(3.73) 的耦合控制器由下式给出：

#eqn("3.76", $ u = - L^(- 1) (z_2) (A_(0 tilde.op 1) z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) + h (z_(1 tilde.op 2)^(\( 0 tilde.op 1 \))) - v) \, $)

#fig("figures/fig_3_2.jpg", [图 3.2　例 1：状态响应和控制信号，解耦设计])

#fig("figures/fig_3_3.jpg", [图 3.3　例 1：原始状态响应，解耦设计])

这导致以下闭环系统：

#eqn("3.77", $ dot.double(z)_(1 tilde.op 2) + A_(0 tilde.op 1) z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) = v \, $)

其中 $v$ 是外部向量，$A_(0 tilde.op 1) in bb(R)^(2 times 4)$ 是参数矩阵。再次，利用变换 (3.65)，该控制器可以立即转换为变量 $y_(1 tilde.op 4) $ 的反馈形式，并进一步利用变换 $x_(1 tilde.op 4)$ 转换为原始状态 $x_(1 tilde.op 4) = Q^(- 1) y_(1 tilde.op 4)$ 的反馈形式。此外，一旦从闭环系统 (3.77) 得到 $z_(1 tilde.op 2)^((0 tilde.op 1))$，则可通过变换 (3.65) 得到 $y_(1 tilde.op 4)$，并进一步利用变换 $x_(1 tilde.op 4)$ 得到 $x_(1 tilde.op 4) = Q^(- 1) y_(1 tilde.op 4)$。

按照我们的约定，闭环系统 (3.77) 的状态空间形式为

#eq0($ dot(z)_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) = Phi (A_(0 tilde.op 1)) z_(1 tilde.op 2)^(\( 0 tilde.op 1 \)) + B_c v . $)

鉴于关系 $Phi (A_(0 tilde.op 1)) = Phi (0) + B_c A_(0 tilde.op 1) $ 和命题 1.1（另见 Duan et al., 2024），控制器参数 $A_(0 tilde.op 1)$ 可由下式给出：

#eq0($ A_(0 tilde.op 1) = Z F^2 V^(- 1) \, upright(" ") V = mat(delim: "[", Z; Z F) \, $)

其中 $F in bb(R)^(4 times 4)$ 是任意稳定（Hurwitz）矩阵，$Z in bb(R)^(2 times 4)$ 是使矩阵 $V$ 非奇异的任意参数矩阵。对于该示例系统，矩阵 $F$ 的一个典型选择可以是

#eq0($ F = mat(delim: "[", - a, - b, 0, 0; b, - a, 0, 0; 0, 0, - c, 0; 0, 0, 0, - d) \, $)

其中 $a \, b \, c$ 和 $d$ 是某些正标量。这对应于闭环特征值集合为

#eq0($ - a plus.minus b thin upright(i) \, thin thin - c \, thin thin - d . $)

具体选择

#eq0($ a = b = 1 \, thin thin c = 2 \, thin thin d = 3 . $)

我们得到

#eq0($ A_(0 tilde.op 1) = mat(delim: "[", 8 \/ 3, 2, 10 \/ 3, 2 \/ 3; - 10 \/ 3, 2, - 5 \/ 3, 11 \/ 3) . $)

与上述解耦设计一样，当闭环系统的初始值选为

#eq0($ z_1 (0) = z_2 (0) = 0.1 \, thin thin dot(z)_1 (0) = 0.2 \, thin thin dot(z)_2 (0) = 0.2 \, $)

进行了仿真，结果如图 3.4 和图 3.5 所示。

*注 3.6* 根据 Isidori (1995, p. 358)，对于所选输出，该示例系统具有定义在子流形上的零动态

#eq0($ Z^(*) = {x in bb(R)^4 : x_1 = x_2 = 0} \, $)

其表示在以 $(x_3 \, x_4)$ 为坐标的 $Z^(*)$ 中表达，a s

#eq0( $ cases(dot(x)_3 = x_3^2, dot(x)_4 = - x_4 .) $)

#fig("figures/fig_3_4.jpg", [图 3.4　例 1：状态响应与控制信号，耦合设计])

#fig("figures/fig_3_5.jpg", [图 3.5　例 1：原始状态响应，耦合设计])

因此，非交互控制方法失效。即使采用修改后的设计，仍存在稳定零动态。而在我们上述设计中，实现了系统的全局指数镇定。此外，得到一个线性时不变闭环系统，其四个极点均可任意配置。

=== 3.5.3 例 2：一个多阶全驱系统

考虑以下动力学系统：

#eqn("3.78", $ cases(dot(x)_1 = x_2 + x_3^2, dot(x)_2 = - x_1 + x_4 + x_4^2 + u_1, dot(x)_3 = x_1 + x_4, dot(x)_4 = - x_1^3 + x_5, dot(x)_5 = - x_3^2 + (1 + x_1^2) u_2) $)

其中 $x_1$、$x_2$、$x_3$、$x_4$ 和 $x_5$ 是系统的状态，$u_1$ 和 $u_2$ 是控制输入。该示例系统与 Duan (2023c) 中的系统类似，只是忽略了时滞项。

全驱系统

首先，基于 (3.78) 中的系统方程，我们引入以下微分同胚：

#eqn("3.79", $ cases(x_1 = y_1, x_2 = dot(y)_1 - y_2^2, x_3 = y_2, x_4 = dot(y)_2 - y_1, x_5 = dot.double(y)_2 - dot(y)_1 + y_1^3) $)

其逆可求得为

#eqn("3.80", $ cases(y_1 = x_1, dot(y)_1 = x_2 + y_2^2 = x_2 + x_3^2, y_2 = x_3, dot(y)_2 = x_4 + y_1 = x_1 + x_4, dot.double(y)_2 = x_5 + dot(y)_1 - y_1^3 = x_5 + x_2 + x_3^2 - x_1^3) $)

即，

#eqn("3.81", $ y_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op 2) = mat(delim: "[", x_1; x_2 + x_3^2; x_3; x_1 + x_4; x_5 + x_2 + x_3^2 - x_1^3) \, $)

其中 $mu_1 = 2$，且 $mu_2 = 3$。

对 (3.78) 中第一个方程求导，可得

#eq0($ dot.double(x)_1 = dot(x)_2 + 2 x_3 dot(x)_3 . $)

将 (3.78) 中的第二和第三个方程代入上述方程，得到

#eqn("3.82", $ dot.double(x)_1 & = - x_1 + x_4 + x_4^2 + u_1 + 2 x_3 (x_1 + x_4)\
 & = - x_1 + x_4 + x_4^2 + 2 x_1 x_3 + 2 x_3 x_4 + u_1 . $)

进一步，通过变换 (3.79)，上述方程可写为

#eqn("3.83", $ dot.double(y)_1 = f_1 (y_1 \, y_2^((0 tilde.op 2))) + u_1 \, $)

其中

#eqn("3.84", $ f_1 (dot.op) = - 2 y_1 + dot(y)_2 + (y_1 - dot(y)_2)^2 + 2 y_2 dot(y)_2 . $)

通过对 (3.78) 中第三个方程求导，并利用 (3.78) 中的第一个和第四个方程，我们可以得到

#eqn("3.85", $ dot.double(x)_3 & = dot(x)_4 + dot(x)_1\
 & = - x_1^3 + x_5 + x_2 + x_3^2 . $)

进一步，对上述方程 (3.85) 求导得到

#eq0($ accent(x, ⃛)_3 = - 3 x_1^2 dot(x)_1 + dot(x)_5 + dot(x)_2 + 2 x_3 dot(x)_3 \, $)

再次利用 (3.78)，可将其进一步转化为以下形式：

#eqn("3.86", $ accent(x, ⃛)_3 & = - x_1 + x_4 - x_3^2 + x_4^2\
 &  & + 2 x_3 (x_1 + x_4) - 3 x_1^2 (x_2 + x_3^2) + u_1 + (1 + x_1^2) u_2 . $)

接下来，再次使用变换 (3.79)，上述方程 (3.86) 可进一步转化为

#eq0($ accent(y, ⃛)_2 & = accent(x, ⃛)_3\
 & = - y_1 + dot(y)_2 - y_1 - y_2^2 + \( dot(y)_2 - y_1 \)^2 + 2 y_2 \( y_1 + dot(y)_2 - y_1 \)\
 &  & - 3 y_1^2 \( dot(y)_1 - y_2^2 + y_2^2 \) + u_1 + \( 1 + y_1^2 \) u_2 \, $)

其可进一步整理为以下 FAS：

#eqn("3.87", $ accent(y, ⃛)_2 = f_2 (y_1^((0 tilde.op 1)) \, y_2^((0 tilde.op 2))) + u_1 + (1 + y_1^2) u_2 \, $)

其中

#eqn("3.88", $ f_2 (dot.op) = - 2 y_1 + dot(y)_2 - y_2^2 + (y_1 - dot(y)_2)^2 + 2 y_2 dot(y)_2 - 3 y_1^2 dot(y)_1 . $)

最后，结合 (3.83) 和 (3.87)，得到系统 (3.78) 的以下等价 FAS 模型：

#eqn("3.89", $ mat(delim: "[", dot.double(y)_1; accent(y, ⃛)_2) = f (y_1^((0 tilde.op 1)) \, y_2^((0 tilde.op 2))) + B (y_1) mat(delim: "[", u_1; u_2) \, $)

其中

#eqn("3.90", $ f (y_1^((0 tilde.op 1)) \, y_2^((0 tilde.op 2))) = mat(delim: "[", f_1 (y_1 \, y_2^((0 tilde.op 2))); f_2 (y_1^((0 tilde.op 1)) \, y_2^((0 tilde.op 2)))) \, upright(" ") B (y_1) = mat(delim: "[", 1, 0; 1, 1 + y_1^2) . $)

显然，我们有

#eq0($ det B (y_1) = 1 + y_1^2 > 0 . $)

因此，上述 FAS (3.89)–(3.90) 是一个全局 FAS。

解耦设计

由前面关于解耦设计的定理 3.2 可知，该系统的控制器由下式给出：

#eqn("3.91", $ u = - B^(- 1) (y_1) (mat(delim: "[", f_1 (y_1 \, y_2^((0 tilde.op 2))); f_2 (y_1^((0 tilde.op 1)) \, y_2^((0 tilde.op 2)))) + mat(delim: "[", A_(1 \, 0 tilde.op 1) y_1^((0 tilde.op 1)); A_(2 \, 0 tilde.op 2) y_2^((0 tilde.op 2)))) \, $)

其中 $A_(1 \, 0 tilde.op 1)$ 和 $A_(2 \, 0 tilde.op 2)$ 是待设计的实参数。将变换 (3.81) 代入上式，即可容易地得到原坐标下的控制器 (3.91)，$u = u (x_(1 tilde.op 5)) $。

控制器 (3.91) 作用下的闭环系统显然由下式给出：

#eqn("3.92", $ cases(dot.double(y)_1 + A_(1 \, 0 tilde.op 1) y_1^((0 tilde.op 1)) = 0, accent(y, ⃛)_2 + A_(2 \, 0 tilde.op 2) y_2^((0 tilde.op 2)) = 0 .) $)

在 (3.92) 中第一个子系统的特征值设为 $- 1$、$- 2$，且 (3.92) 中第二个子系统的特征值设为 $- 3$、$- 4$、$- 5$ 的情况下，相应的控制器参数为

#eq0($ A_(1 \, 0 tilde.op 1) = mat(delim: "[", 2, 3) \, #h(0em) A_(2 \, 0 tilde.op 2) = mat(delim: "[", 60, 47, 12) . $)

为进行仿真，闭环系统的初始值，即 $y_1^((0 tilde.op 1)) (0)$ 和 $y_2^((0 tilde.op 2)) (0) $ 取为

#eqn("3.93", $ y_1 (0) = y_2 (0) = 0.1 \, thin thin dot(y)_1 (0) = dot(y)_2 (0) = 0.2 \, thin thin dot.double(y)_2 (0) = 0.3 \, $)

#fig("figures/fig_3_6.jpg", [图 3.6　例 2：状态响应，解耦设计])

#fig("figures/fig_3_7.jpg", [图 3.7　例 2：原始状态响应，解耦设计])

相应的仿真结果如图 3.6、3.7 和 3.8 所示。

耦合设计

由关于耦合设计的定理 3.3 可知，该系统的控制器由下式给出

#eqn("3.94", $ u = - B^(- 1) (y_1) (A_E y_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op 2) + f (y_1^((0 tilde.op 1)) \, y_2^((0 tilde.op 2)))) \, $)

其中 $A_E in bb(R)^(2 times 5)$ 是参数矩阵。再次，通过将变换 (3.81) 代入上述 (3.94)，即可容易地得到原坐标下的控制器 $u = u (x_(1 tilde.op 5)) $。

控制器 (3.94) 下的闭环系统显然由下式给出

#eq0($ y_k^((mu_k)) |_(k = 1 tilde.op 2) = A_E y_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op 2) \, $)

#fig("figures/fig_3_8.jpg", [图 3.8　例 2：控制信号，解耦设计])

其可改写为如下状态空间形式：

#eqn("3.95", $ dot(y)_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op 2) = (Phi_E + B_(c E) A_E) y_k^((0 tilde.op mu_k - 1)) |_(k = 1 tilde.op 2) \, $)

其中

#eqn("3.96", $ Phi_E & = upright("diag") (mat(delim: "[", 0, 1; 0, 0) \, mat(delim: "[", 0, 1, 0; 0, 0, 1; 0, 0, 0)) \,\
B_(c E) & = upright("diag") (mat(delim: "[", 0; 1) \, mat(delim: "[", 0; 0; 1)) . $)

选择期望闭环特征值集合为 ${- 1 \, - 2 \, - 3 \, - 4 \, - 5} $，即

#eq0($ upright("eig") (Phi_E + B_(c E) A_E) = {- 1 \, - 2 \, - 3 \, - 4 \, - 5} . $)

然后，通过将 Duan et al. (2024) 中的完全参数化解应用于上述方程，可得

#eq0($ A_E = mat(delim: "[", - 13.4929, - 7.5428, 2.1753, 2.7877, 0.5713; 4.9263, 1.5856, - 9.6878, - 16.1647, - 7.4572) . $)

当闭环系统的初始值，即 $y_1^((0 tilde.op 1)) (0)$ 和 $y_2^((0 tilde.op 2)) (0)$ 取为与 (3.93) 中相同，对系统进行仿真，结果如图 3.9、3.10 和 3.11 所示。

#fig("figures/fig_3_9.jpg", [图 3.9　例 2：状态响应，耦合设计])

#fig("figures/fig_3_10.jpg", [图 3.10　例 2：原始状态响应，耦合设计])

#fig("figures/fig_3_11.jpg", [图 3.11　例 2：控制信号，耦合设计])

== 3.6 注记与参考文献

FAS 方法为非线性控制问题提供了一种通用且有效的方法。只要推导出高阶 FAS 模型，就可以通过直接抵消系统的非线性立即设计控制器，从而立即得到具有期望性能的闭环系统。特别地，可以得到具有可任意配置特征结构的线性时不变闭环系统。这一优势为系统控制提供了极大便利，并极大地促进了现代控制理论的发展。因此，FAS 方法已被证明在处理一般非线性动力学系统的鲁棒控制（Duan, 2021c）、自适应控制（Duan, 2021d）、最优控制（Duan, 2022e）、跟踪控制（Duan, 2022d）、干扰抑制与解耦（Duan, 2021f）方面非常简单且有效。

该方法也已推广到时变和时滞系统情形（Duan, 2023b, 2023c, 2022b, 2022c）。此外，一些长期存在的问题通过全驱系统方法得到了很好的解决。广泛熟知的 Brockett 第一个示例系统和 Brockett 第二个示例系统分别在 Duan (2022a, 2023a) 中得到了成功处理，并且在 Duan (2024c, 2024d, 2025e) 中均被推广并采用全驱系统方法求解。对于 Aeyels (1985) 首先提出的一个基准示例系统，Duan (2022g) 也采用全驱系统方法设计了一个状态反馈镇定控制器。这些与所谓非完整系统相关的研究在本书第二卷（Duan, 2026b）中讨论。

如本章所示（另见 Duan, 2021a），在完全消除系统的非线性之后，系统的镇定控制问题立即转化为某一矩阵对的一个特定特征结构配置（ESA）问题。这种转化无论开环系统是否为线性，也无论开环系统的结构多么复杂，均成立。此外，已经证明，当采用全驱系统方法时，这一被称为“基本问题”的特定 ESA 问题在许多其他控制问题中也发挥着重要作用，例如自适应控制（Duan, 2021d）、鲁棒控制（Duan, 2021c）、干扰抑制与解耦（Duan, 2021f）、跟踪控制（Duan, 2022d）以及最优控制（Duan, 2022e）。

再次指出，全驱系统方法于 2020–2021 年被提出，作为一个基于新发现的一类动力系统一般全驱模型的控制系统分析与设计通用框架。由于其在处理可能具有非完整特征的复杂非线性时变和时滞系统方面具有巨大优势和强大能力，它自诞生以来立即受到控制界的广泛关注。到目前为止，已经产生了大量用于各类复杂系统分析与控制的成果。这些涵盖自适应控制、鲁棒控制、预测控制

以及容错控制，并涉及时变和时滞系统、离散时间系统、随机系统甚至脉冲系统（见第1.3节给出的概述）。同时，也已开展大量应用。这些包括航天器控制、飞机和四旋翼控制、机器人控制、电力电子系统控制以及伺服系统（见第1.4节给出的概述）。

开放获取 本章依据知识共享署名 4.0 国际许可协议（http://creativecommons.org/licenses/by/4.0/）的条款授权，该许可允许以任何媒介或格式使用、共享、改编、分发和复制，前提是您需适当署名原作者与来源、提供知识共享许可协议的链接，并说明是否进行了修改。

本章中的图片或其他第三方材料均包含在本章的知识共享许可协议范围内，除非在材料的署名说明中另有指明。如果某材料未包含在本章的知识共享许可协议范围内，且您的预期使用不被法定法规允许或超出许可的使用范围，则您需要直接向版权持有人获得许可。
