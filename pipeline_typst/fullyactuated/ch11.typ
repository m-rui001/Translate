#import "template.typ": *
#import "figures/cetz_figs.typ": *
= 第11章 基于观测器的控制

本章讨论全驱系统的基于观测器的输出反馈控制。同时考虑全阶观测器情形和降阶观测器情形。

针对一类满足 Lipschitz 假设的全驱系统，设计了基于全阶观测器的控制器，该控制器保证了增广闭环系统的一致指数稳定性，并通过热声不稳定系统的仿真验证了所提方法的效果。控制器待设计的参数采用参数化方法确定，该方法提供了丰富的设计自由度。

针对一类满足部分 Lipschitz 假设的全驱系统，基于降阶观测器的输出反馈镇定问题，设计了一种基于降阶观测器的动态输出控制器。基于线性矩阵不等式（LMI）技术和输入到状态稳定性理论，给出了相应闭环系统全局指数稳定的条件。讨论分为若干情形，并通过一个示例说明了所提方法的效果。

== 11.1 引言

=== 11.1.1 观测器与基于观测器的控制

一般非线性系统的基于观测器的控制设计相当困难，目前尚无通用而有效的方法。与线性情形不同，由于非线性系统的复杂结构，分离原理通常无法保证。现有结果大多是在一定假设下针对具有特殊形式的系统在局部意义下得到的（Sun et al., 2022b, 2022c; Katayama, 2019）。

由于非线性在实践中始终存在，且系统的状态变量并不总是可测的，因此非线性动态系统的基于观测器的控制

© 作者 2026 G.-R. Duan，Fully Actuated System Approach，https://doi.org/10.1007/978-981-96-8395-6_11

近几十年来吸引了众多研究者的关注，并产生了大量成果[见 Golubev et al. (2005) 及其中的参考文献]。在这些研究中，为了充分利用输出信息并降低状态观测器的维数，已在状态空间框架下开展了许多基于降阶观测器的控制研究[见，例如，Bartolini and Punta (2010)、Davari et al. (2012)、Liu and Zhang (2004)、Meng et al. (2024)]。对于状态空间表示下的一般非线性系统，基于降阶观测器的控制相当困难，许多现有结果都是针对单输入系统获得的（Hua et al., 2016; Oh & Choi, 2021; Ma & M a,2020; Sun et al., 2023; Zhang et al., 2010）。在 Sun et al. (2023) 中，考虑了一类非线性满足一定增长条件的系统，针对该类系统提出了一种自适应事件触发输出反馈控制方法，以确保跟踪误差收敛到任意小的残差集。为了实现全局指数镇定，在 Oh and Choi (2021) 中，针对一类具有扩展非线性结构的非线性系统，设计了一种带有增益缩放因子的基于降阶观测器的输出反馈控制器。此外，一些研究进一步考虑了某些时滞系统类别的基于观测器的控制。具体而言，Zhang et al. (2010) 考虑了时变时滞和干扰的影响，Hua et al. (2016) 考虑了具有未建模动态的时滞系统的输出反馈预设性能控制。与 Sun et al. (2023)、Oh and Choi (2021)、Zhang et al. (2010)、Hua et al. (2016) 中系统控制输入系数为 1 的要求不同，Ma and Ma (2020) 中所考虑的分数阶系统的控制输入系数允许为已知正常数。

针对多输入非线性系统的基于观测器的控制问题也已取得一些结果，其中大多数要求非线性项具有特殊结构或满足某些假设。例如，Ornelas-Tellez et al. (2019) 要求非线性项具有所谓的状态依赖系数分解形式，并为这类系统设计降阶观测器。此外，尽管 Kalsi et al. (2009) 所考虑的互联系统中的非线性项没有结构限制，但需要满足某些二次约束。另外，在一些研究中经常对非线性项施加单边Lipschitz条件 [见，例如，Dong et al. (2021), Shi et al. (2024)]。借助准单边Lipschitz条件，可以针对 Dong et al. (2021) 所研究的系统分别设计降阶观测器和反馈控制器。在一些研究进展中，为了获得更好的控制效果，有时需要额外满足对非线性部分的其他假设，例如二次内界条件 [见 Shi et al. (2024)]。

=== 11.1.2 用于基于观测器控制的全驱系统方法

最近，作为一般多变量非线性系统的一种统一控制方法，所谓的全驱系统方法已被提出，见 Duan (2020a, 2020b, 2020c, 2021a,

2021b, 2021c)。由于通用性，全驱系统方法已被用于处理许多控制问题 [见 Duan (2024e) 及其中的参考文献]，其中一类典型问题是基于观测器的控制。在全驱系统方法框架下，由于实际系统中干扰无处不在，基于干扰观测器的控制已产生丰富成果。例如，在 Zhang and Liu (2023a) 中，针对网络化高阶全驱系统开发了一种基于干扰观测器的预测控制方法，其中干扰观测器用于处理外部干扰。随后，一些研究人员进一步为实际系统开发了性能更好的干扰观测器，如固定时间干扰观测器 (Li et al., 2024f) 和预设时间干扰观测器 (Lu et al., 2024b)。此外，得益于全驱系统模型结构简单，关于基于干扰观测器的控制的丰富成果还可见于 Liu et al. (2022a)、Chen et al. (2023)、Ad鮣焭el and Yalçın (2022)、Cui and Duan (2023)。进一步地，另一类能够估计集总干扰和状态的观测器是扩张状态观测器 (ESO)，并且已产生许多针对全驱系统的基于 ESO 的控制成果。在 Zhao and Duan (2022a) 中，开发了一种基于 ESO 的控制方法，以实现对六自由度航天器运动的跟踪。与上述传统 ESO 不同，Cai et al. (2023b) 提出了一种结合包含符号函数的 ESO 的全驱容错控制技术，但抖振现象成为不可避免的问题。同年，类似结构的 ESO 被用于估计质子交换膜燃料电池空气供给系统的未知状态变量 (Li et al., 2023a)。此外，关于基于 ESO 的控制的许多其他成果可见于 Xiao and Chen (2024)、Jiang et al. (2024a, 2024b)。

除上述干扰观测器和扩张状态观测器（ESO）外，状态观测器作为一种非常典型和常见的观测器类型也受到了广泛关注，基于状态观测器的全驱系统控制已得到广泛研究。在 Zhao et al. (2023a) 中，提出了两种指数稳定全阶观测器的设计方法，并利用这些方法为全驱系统提出了一种基于这种指数稳定观测器的参数化控制方法，以保证闭环系统的指数稳定性。重要的是，还证明了分离原理对非线性时变全驱系统成立。在相同的 Lipschitz 条件下，Jiang and Duan (2023) 利用 LMI 技术提出了针对单阶全驱系统的广义比例积分观测器，并考虑了输出跟踪问题。随后，Chen et al. (2024b) 考虑了一类具有时变时滞的全驱系统的基于观测器的控制问题，并实现了闭环系统的一致指数稳定性。上述研究均集中于基于全阶状态观测器的控制问题，而全驱系统框架下关于降阶观测器的相关研究仍然非常有限。Jiang and Duan (2024) 为全驱系统设计了一种非线性降阶观测器，并在此基础上提出了输出跟踪控制方案，给出了跟踪误差指数收敛的条件。

本章下一节针对一类全驱系统提出一种基于观测器的控制方法。提出了全驱系统的模型，该模型代表一种复杂且一般的控制模型。给出了全驱系统的基于观测器的控制器，并且

增广系统也被推导出来。通过应用李雅普诺夫稳定性分析，严格证明了该增广系统的一致指数稳定性。最后，将所提方法应用于热声不稳定系统的控制，仿真结果表明了有效性。

本章第三节详细讨论了一类全驱系统的基于降阶观测器的输出反馈镇定。其贡献体现在以下三个方面：

#li([1.], [#set par(first-line-indent: 0pt); 对于非线性项与其第二个自变量无关的情形，给出了实现镇定控制的控制增益和观测器增益的解。结果表明，控制增益的解转化为一个特征结构配置（ESA）问题，并且还给出了观测器增益解存在的三个充分必要条件。])
#v(0.2em)
#li([2.], [#set par(first-line-indent: 0pt); 基于所获得的控制增益和观测器增益的解的结果，针对非线性项依赖其第二个参数的复杂情形，进一步给出了确保闭环系统全局指数稳定的 LMI 条件。])
#v(0.2em)
#li([3.], [#set par(first-line-indent: 0pt); 平行地给出了控制增益特别取为零情形下的相应结果，并进一步针对非线性项依赖其第二个参数的情形提供了一个更方便的结果。])
#v(0.2em)

== 11.2 基于全阶观测器的控制

=== 11.2.1 问题描述

考虑系统

#eqn("11.1", $ cases(x^((n)) = f (x^((0 tilde.op n - 1)) \, t) + B (y \, t) u, y = C_(0 tilde.op n - 1) x^((0 tilde.op n - 1))) $)

其中 $x in bb(R)^r$ 和 $u in bb(R)^r$ 分别是系统基本状态向量和系统输入向量，$y in med bb(R)^m$ 是输出向量，$C_(0 tilde.op n - 1) in bb(R)^(m times n r)$ 是已知常矩阵。此外，$f (x^((0 tilde.op n - 1)) \, t)$ 是非线性函数，$B (y \, t)$ 是满足以下假设的矩阵函数。

*假设 11.1* $det B (y \, t) eq.not 0$$upright("或") oo$，$upright("对所有") y in bb(R)^m $ 且 $t gt.eq 0 .$

*假设 11.2* 存在标量 $rho > 0$ 和包含原点的凸子集 $Omega subset.eq bb(R)^(n r)$，使得：

#eqn("11.2", $ ∥f (x_1^((0 tilde.op n - 1)) \, t) - f (x_2^((0 tilde.op n - 1)) \, t)∥ lt.eq rho ∥x_1^((0 tilde.op n - 1)) - x_2^((0 tilde.op n - 1))∥ \, $)

对所有 $x_1^((0 tilde.op n - 1)) \, x_2^((0 tilde.op n - 1)) in Omega .$ 成立。

系统 (11.1) 的基于观测器的动态输出控制器可设计为

#eqn("11.3", $ cases(u = - B^(- 1) (dot.op) (f (hat(x)^((0 tilde.op n - 1)) \, t) + A_(0 tilde.op n - 1) hat(x)^((0 tilde.op n - 1))), dot(hat(x))^((0 tilde.op n - 1)) = Phi (A_(0 tilde.op n - 1)) hat(x)^((0 tilde.op n - 1)) - L (y - C_(0 tilde.op n - 1) hat(x)^((0 tilde.op n - 1)))) $)

其中 $hat(x)^((0 tilde.op n - 1))$ 是 $x^((0 tilde.op n - 1)) $ 的估计，$A_(0 tilde.op n - 1) in bb(R)^(r times n r)$ 和 $L in bb(R)^(n r times m)$ 是待设计矩阵。

采用上述控制器后，系统 (11.1) 变为

#eqn("11.4", $ x^((n)) = - A_(0 tilde.op n - 1) hat(x)^((0 tilde.op n - 1)) + Delta f (dot.op) \, $)

其中

#eqn("11.5", $ Delta f (dot.op) & eq.delta & Delta f (x^((0 tilde.op n - 1)) \, hat(x)^((0 tilde.op n - 1)) \, t)\
 & = f (x^((0 tilde.op n - 1)) \, t) - f (hat(x)^((0 tilde.op n - 1)) \, t) . $)

注意，(11.4) 的状态空间形式为

#eqn("11.6", $ dot(x) ""^((0 tilde.op n - 1)) = Phi (0_(0 tilde.op n - 1)) x ""^((0 tilde.op n - 1)) + B_c (Delta f (dot.op) - A_(0 tilde.op n - 1) hat(x)^((0 tilde.op n - 1))) . $)

显然，闭环系统由

#eqn("11.7", $ dot(hat(x))^((0 tilde.op n - 1)) = Phi (A_(0 tilde.op n - 1)) hat(x)^((0 tilde.op n - 1)) - L C_(0 tilde.op n - 1) (x^((0 tilde.op n - 1)) - hat(x) ""^((0 tilde.op n - 1))) \, $)

和

#eqn("11.8", $ dot(x) ""^((0 tilde.op n - 1)) = Phi (0_(0 tilde.op n - 1)) x ""^((0 tilde.op n - 1)) + B_c (Delta f (dot.op) - A_(0 tilde.op n - 1) hat(x)^((0 tilde.op n - 1))) . $)

然后，我们施加以下假设，该假设在后续稳定性分析中发挥作用。

*假设 11.3* 矩阵对 $(Phi (0_(0 tilde.op n - 1)) \, C_(0 tilde.op n - 1))$ 是可观测的。

基于上述准备，我们现在可以如下陈述本节要解决的问题。

*问题 11.1* 在假设 11.1–11.3 下，找到一个形如 (11.3) 的动态输出控制器，使得闭环系统 (11.7)–(11.8) 一致指数稳定。

=== 11.2.2 问题的求解

本节处理基于观测器的控制设计。首先，我们将闭环系统 (11.7)–(11.8) 转换以获得一个增广系统。然后我们讨论增广系统的稳定性。

为实现 FAS (11.1) 的基于观测器的控制，让我们引用第 5.1.1 节中的以下预备结果 [另见 Duan (2021c)]。

*引理 11.1* 令 $A in bb(R)^(n times n)$ 满足

#eqn("11.9", $ upright("Re") lambda_i (A) < - gamma / 2 \, med i = 1 \, 2 \, dots.h \, n \, $)

其中 $gamma > 0$，则存在一个正定矩阵 $P in med bb(R)^(n times n)$ 满足

#eqn("11.10", $ A^(upright(T)) P + P A lt.eq - gamma P . $)

*引理 11.2* 对任意 $mu_c > 0$，存在一组矩阵 $A_i in med bb(R)^(r times r) \,  i = 0 \, 1 \, dots.h \, n - 1 $ 满足

#eqn("11.11", $ upright("Re") lambda_i (Phi (A_(0 tilde.op n - 1))) < - mu_(upright(c)) / 2 \, i = 1 \, 2 \, dots.h \, n r . $)

由引理 11.1 可知，当 (11.11) 中的条件对某个 $mu_(upright(c)) > 0$ 成立时，存在一个正定矩阵 $P^(upright(c)) eq.delta P^(upright(c)) (A_(0 tilde.op n - 1))$ 满足

#eqn("11.12", $ Phi^(upright(T)) (A_(0 tilde.op n - 1)) P^(upright(c)) + P^(upright(c)) Phi (A_(0 tilde.op n - 1)) lt.eq - mu_(upright(c)) P^(upright(c)) . $)

类似地，由于假设 11.3，存在一个矩阵 $L in bb(R)^(n r times m)$ 满足

#eqn("11.13", $ upright("Re") lambda_i (Phi (0_(0 tilde.op n - 1)) + L C_(0 tilde.op n - 1)) < - mu_(upright(o)) / 2 \,  i = 1 \, 2 \, dots.h.c \, n r . $)

那么再次由引理 11.1 可知，存在一个正定矩阵 $P^(upright(o))$ 满足

#eqn("11.14", $ (Phi (0_(0 tilde.op n - 1)) + L C_(0 tilde.op n - 1))^(upright(T)) P^(upright(o)) + P^(upright(o)) (Phi (0_(0 tilde.op n - 1)) + L C_(0 tilde.op n - 1)) lt.eq - mu_(upright(o)) P^(upright(o)) . $)

==== 增广系统

定义观测误差向量

#eqn("11.15", $ tilde(x)^((0 tilde.op n - 1)) = x^((0 tilde.op n - 1)) - hat(x)^((0 tilde.op n - 1)) . $)

那么由假设 11.2，我们有

#eqn("11.16", $ ∥f (x^((0 tilde.op n - 1)) \, t) - f (hat(x)^((0 tilde.op n - 1)) \, t)∥ lt.eq rho ∥tilde(x)^((0 tilde.op n - 1))∥ \, $)

且 (11.3) 的第二个方程可写为

#eqn("11.17", $ dot(hat(x))^((0 tilde.op n - 1)) = Phi (A_(0 tilde.op n - 1)) hat(x)^((0 tilde.op n - 1)) - L C_(0 tilde.op n - 1) tilde(x)^((0 tilde.op n - 1)) . $)

#eqn("11.18", $ Phi (A_(0 tilde.op n - 1)) = Phi (0_(0 tilde.op n - 1)) - B_c A_(0 tilde.op n - 1) \, $)

观测器方程 (11.17) 可重写为

#eqn("11.19", $ dot(hat(x))^((0 tilde.op n - 1)) = Phi (0_(0 tilde.op n - 1)) hat(x)^((0 tilde.op n - 1)) - L C_(0 tilde.op n - 1) tilde(x)^((0 tilde.op n - 1)) - B_c A_(0 tilde.op n - 1) hat(x)^((0 tilde.op n - 1)) . $)

同时，由 (11.6) 和 (11.19) 可得

#eqn("11.20", $ dot(tilde(x))^((0 tilde.op n - 1)) = (Phi (0_(0 tilde.op n - 1)) + L C_(0 tilde.op n - 1)) tilde(x)^((0 tilde.op n - 1)) + B_c Delta f (dot.op) . $)

通过将上述方程与 (11.17) 结合，我们得到以下闭环系统：

#eqn("11.21", $ cases(dot(hat(x))^((0 tilde.op n - 1)) = Phi (A_(0 tilde.op n - 1)) hat(x)^((0 tilde.op n - 1)) - L C_(0 tilde.op n - 1) tilde(x)^((0 tilde.op n - 1)), dot(tilde(x))^((0 tilde.op n - 1)) = (Phi (0_(0 tilde.op n - 1)) + L C_(0 tilde.op n - 1)) tilde(x)^((0 tilde.op n - 1)) + B_c Delta f (dot.op) .) $)

定义

#eqn("11.22", $ X = mat(delim: "[", hat(x)^((0 tilde.op n - 1)); tilde(x) ""^((0 tilde.op n - 1))) \, $)

于是可得如下增广系统：

#eqn("11.23", $ dot(X) = mat(delim: "[", Phi (A_(0 tilde.op n - 1)), - L C_(0 tilde.op n - 1); 0, Phi (0_(0 tilde.op n - 1)) + L C_(0 tilde.op n - 1)) X + mat(delim: "[", 0; B_c Delta f (dot.op)) \, $)

其中 $Delta f (dot.op)$ 满足 (11.16)。

==== 一致指数稳定性

关于上述系统 (11.23) 的稳定性，有如下结果。

*定理 11.1* 假设假设 11.1–11.3 成立。令

#li([1.], [#set par(first-line-indent: 0pt); $mu_(upright(c))$ 和 $mu_(upright(o))$ 为两个正数；])
#v(0.2em)
#li([2.], [#set par(first-line-indent: 0pt); $A_(0 tilde.op n - 1) in bb(R)^(r times n r)$ 和 $L in bb(R)^(n r times m)$ 分别为满足 (11.11) 和 (11.13) 的两个矩阵；以及])
#v(0.2em)
#li([3.], [#set par(first-line-indent: 0pt); $P^(upright(c))$ 和 $P^(upright(o))$ 为满足 (11.12)、(11.14) 以及 #parbreak #eqn("11.24", $ cases(mu_(upright(c)) - lambda_max (P^(upright(c))) > 0, mu_(upright(o)) - frac(2 rho ∥P^(upright(o)) B_c∥, lambda_min (P^(upright(o)))) - frac(∥L C_(#h(-1em) #h(-1em) med 0 tilde.op n - 1)∥^2, lambda_min (P^(upright(o)))) > 0 .) $)])
#v(0.2em)

那么，基于观测器的控制器 (11.3) 保证系统 (11.23) 是一致指数稳定的。

上述结果的证明请参见附录 B。

*注 11.1* 如果假设 11.2 被假定为全局满足，则闭环系统是一致全局指数稳定的，这不同于文献中报道的各种意义上的有界性，例如半全局有界性 (Chen et al., 2016) 和全局最终一致有界性 (Cai et al., 2023b)。

== 11.3 基于降阶观测器的控制

=== 11.3.1 问题描述

考虑如下带有输出方程的全驱系统：

#eqn("11.25", $ cases(mat(delim: "[", x_1^(\( n_1 \)); x_2^(\( n_2 \))) = f \( x_1^(\( 0 tilde.op n_1 - 1 \)) \, x_2^(\( 0 tilde.op n_2 - 1 \)) \) + B \( x_1^(\( 0 tilde.op n_1 - 1 \)) \, t \) u, y = x_1^(\( 0 tilde.op n_1 - 1 \))) $)

其中 $x_1 in bb(R)^(r_1)$ 和 $x_2 in bb(R)^(r_2)$ 是状态，$u in bb(R)^(r_1 + r_2)$ 是输入，$y in bb(R)^(n_1 r_1)$ 是输出，$f \( dot.op \, dot.op \) : bb(R)^(n_1 r_1) times$$bb(R)^(n_2 r_2) arrow.r bb(R)^(r_1 + r_2)$ 是充分光滑的（向量）函数，$B \( dot.op \, t \) : bb(R)^(n_1 r_1) times \[ 0 \, oo \) arrow.r bb(R)^(\( r_1 + r_2 \) times \( r_1 + r_2 \))$ 是充分光滑的（矩阵）函数。假设全驱系统 (11.25) 满足如下假设。

*假设 11.4* $det B \( z \, t \) eq.not 0$ 或 $oo$，$forall z in bb(R)^(n_1 r_1)$ 且 $t gt.eq 0 .$。

不失一般性，函数 $f \( dot.op \, dot.op \)$ 总可以分解如下：

#eqn("11.26", $ f \( z_1 \, z_2 \) = F_D mat(delim: "[", z_1; z_2) + f_0 \( z_1 \, z_2 \) \, $)

其中 $f_0 \( dot.op \, dot.op \) : bb(R)^(n_1 r_1) times$$bb(R)^(n_2 r_2) arrow.r bb(R)^(r_1 + r_2)$ 是已知非线性函数，且

#eqn("11.27", $ F_D = mat(delim: "[", F_11, F_12; F_21, F_22) \, $)

其中 $F_11 in bb(R)^(r_1 times n_1 r_1)$、$F_12 in bb(R)^(r_1 times n_2 r_2)$、$F_21 in bb(R)^(r_2 times n_1 r_1)$、$F_22 in bb(R)^(r_2 times n_2 r_2)$ 为已知矩阵。在 $f_0 \( z_1 \, z_2 \) = 0 $ 的特殊情形下，系统 (11.25) 简化为

#eqn("11.28", $ cases(mat(delim: "[", x_1^(\( n_1 \)); x_2^(\( n_2 \))) = F_D mat(delim: "[", x_1^(\( 0 tilde.op n_1 - 1 \)); x_2^(\( 0 tilde.op n_2 - 1 \))) + B \( x_1^(\( 0 tilde.op n_1 - 1 \)) \, t \) u, y = x_1^(\( 0 tilde.op n_1 - 1 \)) .) $)

当 $x_1^(\( 0 tilde.op n_1 - 1 \))$ 和 $x_2^(\( 0 tilde.op n_2 - 1 \))$ 均可测时，我们可以为系统 (11.25) 设计如下状态反馈控制器：

#eqn("11.29", $ u = - B^(- 1) \( x_1^(\( 0 tilde.op n_1 - 1 \)) \, t \) (f_0 \( x_1^(\( 0 tilde.op n_1 - 1 \)) \, x_2^(\( 0 tilde.op n_2 - 1 \)) \) + A_F mat(delim: "[", x_1^(\( 0 tilde.op n_1 - 1 \)); x_2^(\( 0 tilde.op n_2 - 1 \)))) \, $)

其中

#eq0($ A_F = mat(delim: "[", A_11, A_12; A_21, A_22) $)

是反馈增益，其中 $A_11 in bb(R)^(r_1 times n_1 r_1)$、$A_12 in bb(R)^(r_1 times n_2 r_2)$、$A_21 in bb(R)^(r_2 times n_1 r_1)$ 和 $A_22 in bb(R)^(r_2 times n_2 r_2)$。在该控制器下，闭环系统由下式给出：

#eq0($ mat(delim: "[", x_1^(\( n_1 \)); x_2^(\( n_2 \))) = mat(delim: "[", F_11 - A_11, F_12 - A_12; F_21 - A_21, F_22 - A_22) mat(delim: "[", x_1^(\( 0 tilde.op n_1 - 1 \)); x_2^(\( 0 tilde.op n_2 - 1 \))) \, $)

其状态空间形式为

#eqn("11.30", $ mat(delim: "[", dot(x)_1^(\( 0 tilde.op n_1 - 1 \)); dot(x)_2^(\( 0 tilde.op n_2 - 1 \))) = Phi_(F A) mat(delim: "[", x_1^(\( 0 tilde.op n_1 - 1 \)); x_2^(\( 0 tilde.op n_2 - 1 \))) \, $)

其中

#eqn("11.31", $ cases(Phi_(F A) = mat(delim: "[", Phi_11, Phi_12; Phi_21, Phi_22), Phi_11 = Phi \( 0_(r_1 times n_1 r_1) \) + B_1 (F_11 - A_11), Phi_12 = B_1 \( F_12 - A_12 \), Phi_21 = B_2 \( F_21 - A_21 \), Phi_22 = Phi \( 0_(r_2 times n_2 r_2) \) + B_2 (F_22 - A_22)) $)

且

#eq0($ B_i = mat(delim: "[", 0, dots.h.c, 0, I_(r_i))^(upright(T)) in bb(R)^(n_i r_i times r_i) \, i = 1 \, 2 . $)

显然，控制器参数矩阵 $A_11$、$A_12$、$A_21$ 和 $A_22$ 被选择为使闭环系统 (11.30) 稳定。我们指出，这样的矩阵 $A_11$、$A_12$、$A_21$ 和 $A_22$ 总是存在。例如，我们可以令 $A_21 = F_21$，$A_12$ 为任意矩阵，并令 $A_11$ 和 $A_22$ 使得 $Phi_11$ 和 $Phi_22$ 为 Hurwitz。一般解在第 11.3.2 节给出。

然而，在仅有 $y = x_1^((0 tilde.op n_1 - 1))$ 可用于反馈的情形下，状态反馈控制器 (11.29) 不再可实现。在这种情况下，我们可以提出

一个观测器来构造状态 $x_2^((0 tilde.op n_2 - 1))$，该状态随后与 $x_1^((0 tilde.op n_1 - 1))$ 一起用于镇定系统。

回顾控制器 (11.29) 产生闭环系统 (11.30)，我们可以不针对非线性系统 (11.25) 设计观测器，而是针对线性系统 (11.30) 设计具有 (11.25) 中相同观测方程的观测器，即

#eqn("11.32", $ cases(mat(delim: "[", dot(x)_1^(\( 0 tilde.op n_1 - 1 \)); dot(x)_2^(\( 0 tilde.op n_2 - 1 \))) = mat(delim: "[", Phi_11, Phi_12; Phi_21, Phi_22) mat(delim: "[", x_1^(\( 0 tilde.op n_1 - 1 \)); x_2^(\( 0 tilde.op n_2 - 1 \))), y = x_1^(\( 0 tilde.op n_1 - 1 \)) .) $)

在使 $Phi_(F A)$ 稳定的情形下，上述系统显然是可检测的。

根据线性系统的标准降阶观测器设计，可以基于上述系统 (11.32) 设计相应观测器如下：

#eqn("11.33", $ cases(dot(z) = (Phi_22 + L Phi_12) z + (L Phi_11 - (Phi_22 + L Phi_12) L + Phi_21) y, hat(x)_2^(\( 0 tilde.op n_2 - 1 \)) = z - L y) $)

其中 $L in bb(R)^(n_2 r_2 times n_1 r_1)$ 是待确定的观测器增益。然后，通过将 (11.29) 中的 $x_2^((0 tilde.op n_2 - 1))$ 替换为 $hat(x)_2^((0 tilde.op n_2 - 1))$，我们可以设计输出反馈控制器如下：

#eqn("11.34", $ u = - B^(- 1) (x_1^(\( 0 tilde.op n_1 - 1 \)) \, t) (f_0 \( x_1^(\( 0 tilde.op n_1 - 1 \)) \, hat(x)_2^(\( 0 tilde.op n_2 - 1 \)) \) + A_F mat(delim: "[", x_1^(\( 0 tilde.op n_1 - 1 \)); hat(x)_2^(\( 0 tilde.op n_2 - 1 \)))) . $)

将该控制器应用于 FAS (11.25)，得到

#eqn("11.35", $ mat(delim: "[", x_1^(\( n_1 \)); x_2^(\( n_2 \))) & = mat(delim: "[", F_11 - A_11, F_12; F_21 - A_21, F_22) mat(delim: "[", x_1^(\( 0 tilde.op n_1 - 1 \)); x_2^(\( 0 tilde.op n_2 - 1 \)))\
 &  & + mat(delim: "[", - A_12 hat(x)_2^(\( 0 tilde.op n_2 - 1 \)); - A_22 hat(x)_2^(\( 0 tilde.op n_2 - 1 \))) + Delta f_0 \, $)

其中

#eqn("11.36", $ Delta f_0 eq.delta f_0 (x_1^(\( 0 tilde.op n_1 - 1 \)) \, x_2^(\( 0 tilde.op n_2 - 1 \))) - f_0 (x_1^(\( 0 tilde.op n_1 - 1 \)) \, hat(x)_2^(\( 0 tilde.op n_2 - 1 \))) . $)

基于上述描述，本节要解决的问题可以陈述如下：

*问题 11.2* 给定满足假设 11.4 的系统 (11.25)，求反馈控制器增益矩阵 $A_F$ 和观测器增益 $L $，使得由 (11.33) 和 (11.35) 构成的闭环系统全局指数稳定。

=== 11.3.2 $f_0 \( z_1 \, z_2 \)$ 与 $z_2$ 无关的情形

本节考虑非线性项 $f_0 \( z_1 \, z_2 \)$ 与 $z_2 $ 无关的情形，即

#eqn("11.37", $ f_0 \( z_1 \, z_2 \) = f_0 \( z_1 \) \, forall (z_1 \, z_2) in bb(R)^(n_1 r_1) times bb(R)^(n_2 r_2) . $)

==== 闭环系统

由 (11.36) 和 (11.37) 可得 $Delta f_0 equiv 0$。在这种情况下，关于闭环系统有如下结果。

*定理 11.2* 设条件 (11.37) 满足。则由系统 (11.25) 和基于降阶观测器的输出反馈 (11.33)–(11.34) 构成的闭环系统为

#eqn("11.38", $ mat(delim: "[", dot(x)_1^(\( 0 tilde.op n_1 - 1 \)); dot(x)_2^(\( 0 tilde.op n_2 - 1 \)); dot(e)) = A_C mat(delim: "[", x_1^(\( 0 tilde.op n_1 - 1 \)); x_2^(\( 0 tilde.op n_2 - 1 \)); e) \, $)

其中

#eqn("11.39", $ A_C = mat(delim: "[", Phi_11, Phi_12, B_1 A_12; Phi_21, Phi_22, B_2 A_22; 0, 0, Phi_33) \, $)

且

#eqn("11.40", $ e & = x_2^(\( 0 tilde.op n_2 - 1 \)) - hat(x)_2^(\( 0 tilde.op n_2 - 1 \)) \,\
Phi_33 & = Phi \( 0_(r_2 times n_2 r_2) \) + B_2 F_22 + L B_1 F_12 . $)

#eqn("11.41", $ e & = x_2^(\( 0 tilde.op n_2 - 1 \)) - hat(x)_2^(\( 0 tilde.op n_2 - 1 \)) \,\
Phi_33 & = Phi \( 0_(r_2 times n_2 r_2) \) + B_2 F_22 + L B_1 F_12 . $)

*证明* 由于 $Delta f_0 equiv 0$，式 (11.35) 简化为

#eq0($ mat(delim: "[", x_1^(\( n_1 \)); x_2^(\( n_2 \))) = mat(delim: "[", F_11 - A_11, F_12; F_21 - A_21, F_22) mat(delim: "[", x_1^(\( 0 tilde.op n_1 - 1 \)); x_2^(\( 0 tilde.op n_2 - 1 \))) + mat(delim: "[", - A_12 hat(x)_2^(\( 0 tilde.op n_2 - 1 \)); - A_22 hat(x)_2^(\( 0 tilde.op n_2 - 1 \))) \, $)

其状态空间形式为

#eqn("11.42", $ mat(delim: "[", dot(x)_1^(\( 0 tilde.op n_1 - 1 \)); dot(x)_2^(\( 0 tilde.op n_2 - 1 \))) & = Phi_(F A) mat(delim: "[", x_1^(\( 0 tilde.op n_1 - 1 \)); x_2^(\( 0 tilde.op n_2 - 1 \)))\
 &  & + mat(delim: "[", B_1 A_12 \( x_2^(\( 0 tilde.op n_2 - 1 \)) - hat(x)_2^(\( 0 tilde.op n_2 - 1 \)) \); B_2 A_22 \( x_2^(\( 0 tilde.op n_2 - 1 \)) - hat(x)_2^(\( 0 tilde.op n_2 - 1 \)) \)) . $)

根据 (11.33) 和 (11.42)，观测器误差 $e$ 的动态可得到为

#eqn("11.43", $ dot(e) &= dot(x)_2^(\( 0 tilde.op n_2 - 1 \)) - dot(hat(x))_2^(\( 0 tilde.op n_2 - 1 \))\
 &= dot(x)_2^(\( 0 tilde.op n_2 - 1 \)) - dot(z) + L dot(y)\
 &= Phi_21 x_1^(\( 0 tilde.op n_1 - 1 \)) + Phi_22 x_2^(\( 0 tilde.op n_2 - 1 \)) + B_2 A_22 (x_2^(\( 0 tilde.op n_2 - 1 \)) - hat(x)_2^(\( 0 tilde.op n_2 - 1 \)))\
 &quad - (Phi_22 + L Phi_12) (hat(x)_2^(\( 0 tilde.op n_2 - 1 \)) + L y)\
 &quad - (L Phi_11 - (Phi_22 + L Phi_12) L + Phi_21) y\
 &quad + L (Phi_11 x_1^(\( 0 tilde.op n_1 - 1 \)) + Phi_12 x_2^(\( 0 tilde.op n_2 - 1 \))\
 &quad quad + B_1 A_12 (x_2^(\( 0 tilde.op n_2 - 1 \)) - hat(x)_2^(\( 0 tilde.op n_2 - 1 \))))\
 &= Phi_22 x_2^(\( 0 tilde.op n_2 - 1 \)) + B_2 A_22 e - Phi_22 hat(x)_2^(\( 0 tilde.op n_2 - 1 \))\
 &quad - L Phi_12 hat(x)_2^(\( 0 tilde.op n_2 - 1 \)) + L Phi_12 x_2^(\( 0 tilde.op n_2 - 1 \)) + L B_1 A_12 e\
 &= Phi_22 e + B_2 A_22 e + L Phi_12 e + L B_1 A_12 e\
 &= (Phi \( 0_(r_2 times n_2 r_2) \) + B_2 F_22 - B_2 A_22) e\
 &quad + B_2 A_22 e + L B_1 (F_12 - A_12) e + L B_1 A_12 e\
 &= (Phi \( 0_(r_2 times n_2 r_2) \) + B_2 F_22 + L B_1 F_12) e\
 &= Phi_33 e . $)

结合 (11.42) 和 (11.43) 得到 (11.38)。证明完成 $quad square.stroked.tiny$

显然，由定理 11.2 可知，闭环系统 (11.38) 渐近稳定当且仅当 $A_C$ 是 Hurwitz 的。这等价于要求：

#li([•], [#set par(first-line-indent: 0pt); 矩阵 $Phi_(F A)$ 是 Hurwitz 的；且])
#v(0.2em)
#li([•], [#set par(first-line-indent: 0pt); 矩阵 $Phi_33 = Phi \( 0_(r_2 times n_2 r_2) \) + B_2 F_22 + L B_1 F_12$ 是 Hurwitz 的。])
#v(0.2em)

下面分别处理这两个子问题。

==== 矩阵 $A_F$ 的求解

定义

#eqn("11.44", $ Phi_F & eq.delta & mat(delim: "[", Phi_11^f, Phi_12^f; Phi_21^f, Phi_22^f)\
 & = mat(delim: "[", Phi \( 0_(r_1 times n_1 r_1) \) + B_1 F_11, B_1 F_12; B_2 F_21, Phi \( 0_(r_2 times n_2 r_2) \) + B_2 F_22) \,\
B_E & = mat(delim: "[", B_1, 0; 0, B_2) . $)

#eqn("11.45", $ Phi_F & eq.delta & mat(delim: "[", Phi_11^f, Phi_12^f; Phi_21^f, Phi_22^f)\
 & = mat(delim: "[", Phi \( 0_(r_1 times n_1 r_1) \) + B_1 F_11, B_1 F_12; B_2 F_21, Phi \( 0_(r_2 times n_2 r_2) \) + B_2 F_22) \,\
B_E & = mat(delim: "[", B_1, 0; 0, B_2) . $)

#eqn("11.46", $ Phi_F & eq.delta & mat(delim: "[", Phi_11^f, Phi_12^f; Phi_21^f, Phi_22^f)\
 & = mat(delim: "[", Phi \( 0_(r_1 times n_1 r_1) \) + B_1 F_11, B_1 F_12; B_2 F_21, Phi \( 0_(r_2 times n_2 r_2) \) + B_2 F_22) \,\
B_E & = mat(delim: "[", B_1, 0; 0, B_2) . $)

则以下结果给出了 $(Phi_F \, B_E) .$ 的能控性。

*定理 11.3* 由 (11.45)–(11.46) 定义的矩阵对 $(Phi_F \, B_E)$ 是能控的。

*证明* 观察

#eq0($ &  & upright("rank") mat(delim: "[", s I_(n_1 r_1 + n_2 r_2) - Phi_F, B_E)\
 & = upright("rank") mat(delim: "[", s I_(n_1 r_1) - Phi \( 0_(r_1 times n_1 r_1) \) - B_1 F_11, - B_1 F_12, B_1, 0; - B_2 F_21, s I_(n_2 r_2) - Phi \( 0_(r_2 times n_2 r_2) \) - B_2 F_22, 0, B_2)\
 & = upright("rank") mat(delim: "[", s I_(n_1 r_1) - Phi \( 0_(r_1 times n_1 r_1) \), - B_1 F_12, B_1, 0; - B_2 F_21, s I_(n_2 r_2) - Phi \( 0_(r_2 times n_2 r_2) \), 0, B_2)\
 & = upright("rank") mat(delim: "[", s I_(n_1 r_1) - Phi \( 0_(r_1 times n_1 r_1) \), 0, B_1, 0; 0, s I_(n_2 r_2) - Phi \( 0_(r_2 times n_2 r_2) \), 0, B_2)\
 & = upright("rank") mat(delim: "[", s I_(n_1 r_1) - Phi \( 0_(r_1 times n_1 r_1) \), B_1, 0, 0; 0, 0, s I_(n_2 r_2) - Phi \( 0_(r_2 times n_2 r_2) \), B_2) . $)

由于 $(Phi \( 0_(r_1 times n_1 r_1) \) \, B_1)$ 和 $(Phi \( 0_(r_2 times n_2 r_2) \) \, B_2)$ 均能控，因此我们有

#eq0($ upright("rank") mat(delim: "[", s I - Phi_F, B_E) = n_1 r_1 + n_2 r_2 . $)

因此，结论成立 $quad square.stroked.tiny$

鉴于

#eqn("11.47", $ Phi_(F A) & = mat(delim: "[", Phi \( 0_(r_1 times n_1 r_1) \) + B_1 F_11 - B_1 A_11, B_1 \( F_12 - A_12 \); B_2 \( F_21 - A_21 \), Phi \( 0_(r_2 times n_2 r_2) \) + B_2 F_22 - B_2 A_22)\
 & = Phi_F - B_E A_F \, $)

以及 $(Phi_F \, B_E)$ 能控这一事实，$A_F$ 的求解转化为一个 ESA 问题，而 $(Phi_F \, B_E)$ 的能控性保证了 $Phi_(F A)$ 的特征值可任意配置。

==== 观测器增益 $L$ 的求解

回顾 (11.44)–(11.45)，我们有

#eq0($ Phi_22^f & = Phi \( 0_(r_2 times n_2 r_2) \) + B_2 F_22 = mat(delim: "[", 0, I_(r_2), , ; dots.v, , dots.down, ; 0, dots.h.c, 0, I_(r_2); F_22, , , ) upright(",")\
Phi_12^f & = B_1 F_12 = mat(delim: "[", 0; dots.v; 0; F_12) . $)

进一步，定义

#eq0($ C_M eq.delta mat(delim: "[", I_(n_1 r_1), 0) . $)

然后，关于观测器增益 $L $ 的求解，我们有以下结果。

*定理 11.4* 存在观测器增益 $L$ 使得 $Phi_33$ 为 Hurwitz 当且仅当以下条件之一成立：

#li([1.], [#set par(first-line-indent: 0pt); 矩阵对 $(Phi_22^f \, Phi_12^f)$ 是可检测的；])
#v(0.2em)
#li([2.], [#set par(first-line-indent: 0pt); 矩阵对 $(Phi_F \, C_M)$ 是可检测的；以及])
#v(0.2em)
#li([3.], [#set par(first-line-indent: 0pt); 存在 #parbreak #eq0($ mat(delim: "[", F_12; F_22) = mat(delim: "[", F_12^(\[ 0 \]), F_12^(\[ 1 \]), dots.h.c, F_12^(\[ n_2 - 1 \]); F_22^(\[ 0 \]), F_22^(\[ 1 \]), dots.h.c, F_22^(\[ n_2 - 1 \])) \, $) #parbreak 其中 $F_12^(\[ i \]) in bb(R)^(r_1 times r_2)$，$F_22^(\[ i \]) in bb(R)^(r_2 times r_2) \,$$i = 1 \, 2 \, dots.h \, n_2 - 1$，满足 #parbreak #eqn("11.48", $ upright("rank") mat(delim: "[", - sum_(i = 0)^(n_2 - 1) s^i F_12^(\[ i \]);  s^(n_2) I_(r_2) - sum_(i = 0)^(n_2 - 1) s^i F_22^(\[ i \])) = r_2 \, forall s in.not bb(C)^(-) . $)])
#v(0.2em)

*证明* 首先，矩阵对 $(Phi_22^f \, Phi_12^f)$ 的可检测性显然由众所周知的线性系统理论得出。

其次，注意到

#eq0($ &  & upright("rank") mat(delim: "[", s I_((n_1 r_1 + n_2 r_2)) - Phi_F; C_M)\
 & = upright("rank") mat(delim: "[", s I_(n_1 r_1) - Phi \( 0_(r_1 times n_1 r_1) \) - B_1 F_11, - B_1 F_12; - B_2 F_21, s I_(n_2 r_2) - Phi \( 0_(r_2 times n_2 r_2) \) - B_2 F_22; I_(n_1 r_1), 0)\
 & = upright("rank") mat(delim: "[", s I_(n_2 r_2) - Phi \( 0_(r_2 times n_2 r_2) \) - B_2 F_22; - B_1 F_12) + n_1 r_1\
 & = upright("rank") mat(delim: "[", s I_(n_2 r_2) - Phi_22^f; Phi_12^f) + n_1 r_1 \, $)

我们立即知道 $\( Phi_F \, C_M \)$ 的可检测性等价于 $\( Phi_22^f \, Phi_12^f \) .$ 的可检测性。

最后，由著名的 PBH 判据，最后一个条件可由

#eq0($ upright("rank") mat(delim: "[", s I_(n_2 r_2) - Phi_22^f; Phi_12^f) & = upright("rank") mat(delim: "[", s I_(r_2), - I_(r_2), , ; #none, dots.down, dots.down, ; #none, , s I_(r_2), - I_(r_2); - F_22^(\[ 0 \]), dots.h.c, - F_22^(\[ n_2 - 2 \]), s I_(r_2) - F_22^(\[ n_2 - 1 \]); 0_(\( n_1 - 1 \) r_1 times n_2 r_2), , , ; - F_12, , , )\
 & = upright("rank") mat(delim: "[", s I_(r_2), - I_(r_2), , ; #none, dots.down, dots.down, ; #none, , s I_(r_2), - I_(r_2); - F_12^(\[ 0 \]), dots.h.c, - F_12^(\[ n_2 - 2 \]), - F_12^(\[ n_2 - 1 \]); - F_22^(\[ 0 \]), dots.h.c, - F_22^(\[ n_2 - 2 \]), s I_(r_2) - F_22^(\[ n_2 - 1 \]))\
 & = upright("rank") mat(delim: "[", 0, - I_(r_2), , ; dots.v, , dots.down, ; 0, , , - I_(r_2); - sum_(i = 0)^(n_2 - 1) F_12^(\[ i \]) s^(n_i - i), *, dots.h.c, *; s^(n_2) I_(r_2) - sum_(i = 0)^(n_2 - 1) F_22^(\[ i \]) s^(n_i - i), *, dots.h.c, *) \, $)

其中我们使用了初等变换，并且 $*$ 符号表示一些不感兴趣的矩阵 $quad square.stroked.tiny$

=== 11.3.3 $f_0 \( z_1 \, z_2 \)$ 依赖于 $z_2$ 的情形

在 $f_0 \( z_1 \, z_2 \)$ 依赖于 $z_2$ 的情形下，我们施加如下假设。

*假设 11.5* 函数 $f_0 \( dot.op \, dot.op \) : bb(R)^(n_1 r_1) times$$bb(R)^(n_2 r_2) arrow.r bb(R)^(r_1 + r_2)$ 关于其第二个自变量是 $alpha$-Lipschitz 的，即存在标量 $alpha > 0$ 使得

#eq0($ ∥f_0 \( X \, Y_1 \) - f_0 \( X \, Y_2 \)∥ lt.eq alpha ∥Y_1 - Y_2∥ . $)

==== 闭环系统

在这种情况下，划分

#eqn("11.49", $ Delta f_0 & = f_0 (x_1^(\( 0 tilde.op n_1 - 1 \)) \, x_2^(\( 0 tilde.op n_2 - 1 \))) - f_0 (x_1^(\( 0 tilde.op n_1 - 1 \)) \, hat(x)_2^(\( 0 tilde.op n_2 - 1 \)))\
 & = mat(delim: "[", Delta f_1 (x_1^(\( 0 tilde.op n_1 - 1 \)) \, x_2^(\( 0 tilde.op n_2 - 1 \)) \, hat(x)_2^(\( 0 tilde.op n_2 - 1 \))); Delta f_2 (x_1^(\( 0 tilde.op n_1 - 1 \)) \, x_2^(\( 0 tilde.op n_2 - 1 \)) \, hat(x)_2^(\( 0 tilde.op n_2 - 1 \)))) \, $)

其中 $Delta f_1 : bb(R)^(n_1 r_1) times bb(R)^(n_2 r_2) arrow.r bb(R)^(r_1) \,$$Delta f_2 : bb(R)^(n_1 r_1) times bb(R)^(n_2 r_2) arrow.r bb(R)^(r_2)$。那么所有 $Delta f_0 \,$$Delta f_1$ 和 $Delta f_2$ 均存在，现在定理 11.2 变为如下。

*定理 11.5* 由系统 (11.25) 和基于降阶观测器的输出反馈 (11.33)–(11.34) 组成的闭环系统由下式给出

#eqn("11.50", $ mat(delim: "[", dot(x)_1^(\( 0 tilde.op n_1 - 1 \)); dot(x)_2^(\( 0 tilde.op n_2 - 1 \)); dot(e)) = A_C mat(delim: "[", x_1^(\( 0 tilde.op n_1 - 1 \)); x_2^(\( 0 tilde.op n_2 - 1 \)); e) + mat(delim: "[", B_1 Delta f_1; B_2 Delta f_2; L B_1 Delta f_1 + B_2 Delta f_2) \, $)

其中 $A_C$，$e $ 和 $Phi_33$ 由 (11.39)–(11.41) 给出。

*证明* 将 (11.35) 的状态空间形式写为

#eqn("11.51", $ mat(delim: "[", dot(x)_1^(\( 0 tilde.op n_1 - 1 \)); dot(x)_2^(\( 0 tilde.op n_2 - 1 \))) & = Phi_(F A) mat(delim: "[", x_1^(\( 0 tilde.op n_1 - 1 \)); x_2^(\( 0 tilde.op n_2 - 1 \)))\
 &quad + mat(delim: "[", B_1 A_12 \( x_2^(\( 0 tilde.op n_2 - 1 \)) - hat(x)_2^(\( 0 tilde.op n_2 - 1 \)) \); B_2 A_22 \( x_2^(\( 0 tilde.op n_2 - 1 \)) - hat(x)_2^(\( 0 tilde.op n_2 - 1 \)) \)) + mat(delim: "[", B_1 Delta f_1; B_2 Delta f_2) . $)

根据 (11.33) 和 (11.51)，观测器误差 $e$ 的动态可得为

#eqn("11.52", $ dot(e) &= dot(x)_2^(\( 0 tilde.op n_2 - 1 \)) - dot(hat(x))_2^(\( 0 tilde.op n_2 - 1 \))\
 &= dot(x)_2^(\( 0 tilde.op n_2 - 1 \)) - dot(z) + L dot(y)\
 &= Phi_21 x_1^(\( 0 tilde.op n_1 - 1 \)) + Phi_22 x_2^(\( 0 tilde.op n_2 - 1 \)) + B_2 A_22 (x_2^(\( 0 tilde.op n_2 - 1 \)) - hat(x)_2^(\( 0 tilde.op n_2 - 1 \))) + B_2 Delta f_2\
 &quad - (Phi_22 + L Phi_12) (hat(x)_2^(\( 0 tilde.op n_2 - 1 \)) + L y)\
 &quad - (L Phi_11 - (Phi_22 + L Phi_12) L + Phi_21) y\
 &quad + L (Phi_11 x_1^(\( 0 tilde.op n_1 - 1 \)) + Phi_12 x_2^(\( 0 tilde.op n_2 - 1 \))\
 &quad quad + B_1 A_12 (x_2^(\( 0 tilde.op n_2 - 1 \)) - hat(x)_2^(\( 0 tilde.op n_2 - 1 \))) + B_1 Delta f_1)\
 &= Phi_22 x_2^(\( 0 tilde.op n_2 - 1 \)) + B_2 A_22 e + B_2 Delta f_2\
 &quad - Phi_22 hat(x)_2^(\( 0 tilde.op n_2 - 1 \)) - L Phi_12 hat(x)_2^(\( 0 tilde.op n_2 - 1 \))\
 &quad + L Phi_12 x_2^(\( 0 tilde.op n_2 - 1 \)) + L B_1 A_12 e + L B_1 Delta f_1\
 &= Phi_22 e + B_2 A_22 e + B_2 Delta f_2 + L Phi_12 e + L B_1 A_12 e + L B_1 Delta f_1\
 &= (Phi \( 0_(r_2 times n_2 r_2) \) + B_2 F_22 - B_2 A_22) e + B_2 A_22 e\
 &quad + L B_1 (F_12 - A_12) e + L B_1 A_12 e + L B_1 Delta f_1 + B_2 Delta f_2\
 &= (Phi \( 0_(r_2 times n_2 r_2) \) + B_2 F_22 + L B_1 F_12) e\
 &quad + L B_1 Delta f_1 + B_2 Delta f_2\
 &= Phi_33 e + L B_1 Delta f_1 + B_2 Delta f_2 . $)

结合(11.51)和(11.52)得到(11.50)。证明完成 $quad square.stroked.tiny$

==== 鲁棒稳定性

现在研究整体非线性系统(11.50)的指数稳定性。记

#eq0($ n eq.delta n_1 r_1 + 2 n_2 r_2 \, r eq.delta r_1 + r_2 \, $)

以及

#eqn("11.53", $ xi eq.delta mat(delim: "[", x_1^(\( 0 tilde.op n_1 - 1 \)); x_2^(\( 0 tilde.op n_2 - 1 \)); e) in bb(R)^n \, B_C eq.delta mat(delim: "[", B_1, 0; 0, B_2; L B_1, B_2) in bb(R)^(n times r) . $)

则闭环系统(11.50)可以重写为如下紧凑形式：

#eqn("11.54", $ dot(xi) = A_C xi + B_C Delta f_0 \, $)

对此可以得到以下简单结果。

*定理 11.6* 设假设11.4和11.5成立，条件(11.48)满足，且反馈和观测器增益 $A_F$ 和 $L$ 设计使得 $A_C$ 是 Hurwitz。则若存在标量 $k > 0 \,$$epsilon > 0 $ 和正定矩阵 $P in bb(R)^(n times n)$ 使得以下 LMI

#eqn("11.55", $ mat(delim: "[", A_C^(upright(T)) P + P A_C + k alpha^2 I_n, P B_c; B_c^(upright(T)) P, - k I_r) < - epsilon I $)

成立，则闭环系统(11.54)是全局指数稳定的。

*证明* 定义候选李雅普诺夫函数为

#eq0($ V \( xi \) = xi^(upright(T)) P xi \, $)

其沿系统(11.54)轨迹的时间导数为

#eq0($ dot(V) \( xi \) = xi^(upright(T)) (A_C^(upright(T)) P + P A_C) xi + 2 xi^(upright(T)) P B_c Delta f_0 . $)

#eq0($ ∥Delta f_0∥ lt.eq alpha ∥x_2^(\( 0 tilde.op n_2 - 1 \)) - hat(x)_2^(\( 0 tilde.op n_2 - 1 \))∥ = alpha ∥e∥ lt.eq alpha ∥xi∥ \, $)

其等价于

#eqn("11.56", $ \( Delta f_0 \)^(upright(T)) Delta f_0 - alpha^2 xi^(upright(T)) xi lt.eq 0 . $)

因此，利用(11.55)和(11.56)，我们有如下：

#eq0($ dot(V) \( xi \) & lt.eq xi^(upright(T)) (A_C^(upright(T)) P + P A_C) xi + 2 xi^(upright(T)) P B_c Delta f_0 - k (\( Delta f_0 \)^(upright(T)) Delta f_0 - alpha^2 xi^(upright(T)) xi)\
 & = mat(delim: "[", xi; Delta f_0)^(upright(T)) mat(delim: "[", A_C^(upright(T)) P + P A_C + k alpha^2 I_n, P B_c; B_c^(upright(T)) P, - k I_r) mat(delim: "[", xi; Delta f_0)\
 & lt.eq - epsilon mat(delim: "[", xi; Delta f_0)^(upright(T)) mat(delim: "[", xi; Delta f_0)\
 & = - epsilon (∥xi∥^2 + ∥Delta f_0∥^2)\
 & lt.eq - epsilon ∥xi∥^2 . $)

这立即完成证明 $quad square.stroked.tiny$

我们指出，若观测器增益 $L$ 给定，则不等式(11.55)是线性的。然而，对于给定的 $L$，它可能不成立。实践中，可以采用试错法来寻找可行的 $L$。首先，我们选择观测器增益 $L$ 使得 $Phi_33$ 是 Hurwitz。接着，我们尝试求解 LMI (11.55)。若该 LMI 可解，则所选 $L$ 有效；否则，我们改进 $L$ 的选择并重复该过程。

=== 11.3.4 $A_F = 0$ 的情形

本节特别考虑 $A_F = 0 $ 的情形，或等价地，$A_(i j) = 0 \,$$i \, j = 1 \, 2 $ 的情形。在此情形下，系统(11.32)简化为以下系统：

#eqn("11.57", $ cases(mat(delim: "[", dot(x)_1^(\( 0 tilde.op n_1 - 1 \)); dot(x)_2^(\( 0 tilde.op n_2 - 1 \))) = Phi_F mat(delim: "[", x_1^(\( 0 tilde.op n_1 - 1 \)); x_2^(\( 0 tilde.op n_2 - 1 \))), y = x_1^(\( 0 tilde.op n_1 - 1 \))) $)

其中 $Phi_F$ 由(11.45)给出。同样，我们不必为非线性系统(11.25)设计观测器，而可以为线性系统(11.57)设计如下降阶观测器：

#eqn("11.58", $ cases(dot(z) = (Phi \( 0_(r_2 times n_2 r_2) \) + B_2 F_22 + L B_1 F_12) z, quad #h(2em) #h(-1em) #h(-1em) #h(-1em) + L (Phi \( 0_(r_1 times n_1 r_1) \) + B_1 F_11) y, quad #h(2em) #h(-1em) #h(-1em) #h(-1em) - [(Phi \( 0_(r_2 times n_2 r_2) \) + B_2 F_22 + L B_1 F_12) L - B_2 F_21] y, hat(x)_2^(\( 0 tilde.op n_2 - 1 \)) = z - L y) $)

其中 $L in bb(R)^(n_2 r_2 times n_1 r_1)$ 是待确定的观测器增益。然后，我们可以将输出反馈控制器设计为

#eqn("11.59", $ u = - B^(- 1) (x_1^(\( 0 tilde.op n_1 - 1 \)) \, t) f_0 \( x_1^(\( 0 tilde.op n_1 - 1 \)) \, hat(x)_2^(\( 0 tilde.op n_2 - 1 \)) \) . $)

将上述控制器 (11.59) 应用于 FAS (11.25)，可得

#eqn("11.60", $ mat(delim: "[", x_1^(\( n_1 \)); x_2^(\( n_2 \))) = F_D mat(delim: "[", x_1^(\( 0 tilde.op n_1 - 1 \)); x_2^(\( 0 tilde.op n_2 - 1 \))) + Delta f_0 \, $)

其中 $F_D$ 由 (11.27) 给出，$Delta f_0$ 由 (11.36) 给出。请注意，通过分解 (11.26) 选择 $F_D$ 有相当多的自由度。通过在一定程度上调整矩阵 $F_D$，可以保证闭环系统的稳定性。

基于上述描述，类似地，下面各小节考虑两种情形：$f_0 \( z_1 \, z_2 \)$ 与 $z_2$ 无关，以及 $f_0 \( z_1 \, z_2 \)$ 与 $z_2$ 有关。让我们从 $f_0 \( z_1 \, z_2 \)$ 与 $z_2$ 无关的简单情形开始。

==== 情形：$f_0 \( z_1 \, z_2 \)$ 与 $z_2$ 无关

在上述定理 11.2 中令 $A_(i j) = 0 \,$$i \, j = 1 \, 2$，立即得到以下结果。

*推论 11.1* 设条件 (11.37) 满足。则由系统 (11.25) 和基于降阶观测器的输出反馈 (11.58)–(11.59) 构成的闭环系统为

#eqn("11.61", $ mat(delim: "[", dot(x)_1^(\( 0 tilde.op n_1 - 1 \)); dot(x)_2^(\( 0 tilde.op n_2 - 1 \))) = Phi_F mat(delim: "[", x_1^(\( 0 tilde.op n_1 - 1 \)); x_2^(\( 0 tilde.op n_2 - 1 \))) \, $)

以及

#eqn("11.62", $ dot(e) = Phi_33 e \, $)

其中 $Phi_F$ 和 $Phi_33$ 分别由 (11.45) 和 (11.41) 给出。

上述结果表明，在这种情况下，闭环系统稳定当且仅当 $Phi_F$ 和 $Phi_33$ 均为 Hurwitz。

首先，关于矩阵 $Phi_F$ 为 Hurwitz 的要求，我们观察到

#eqn("11.63", $ Phi_F & = mat(delim: "[", Phi \( 0_(r_1 times n_1 r_1) \) + B_1 F_11, B_1 F_12; B_2 F_21, Phi \( 0_(r_2 times n_2 r_2) \) + B_2 F_22)\
 & = Phi_0 + B_E F_D \, $)

其中

#eq0($ Phi_0 = mat(delim: "[", Phi \( 0_(r_1 times n_1 r_1) \), 0; 0, Phi \( 0_(r_2 times n_2 r_2) \)) . $)

由于容易证明 $(Phi_0 \, B_E)$ 是能控的，因此我们总能找到矩阵 $F_D$，使得 $Phi_F$ 具有任意指定的特征值。因此，我们通常可以通过求解极点配置问题 (11.63) 并调整分解 (11.26) 来选择合适的 $F_D$ 矩阵。

其次，关于存在观测器增益 $L$ 使 $Phi_33$ 为 Hurwitz 的问题，已在第 11.3.2 节中完全解决。

==== 情形：$f_0 \( z_1 \, z_2 \)$ 与 $z_2$ 有关

在上述定理 11.5 中令 $A_(i j) = 0 \,$$i \, j = 1 \, 2$，立即得到以下结果。

*推论 11.2* 由系统 (11.25) 和基于降阶观测器的输出反馈 (11.58)–(11.59) 构成的闭环系统为

#eqn("11.64", $ mat(delim: "[", dot(x)_1^(\( 0 tilde.op n_1 - 1 \)); dot(x)_2^(\( 0 tilde.op n_2 - 1 \))) = Phi_F mat(delim: "[", x_1^(\( 0 tilde.op n_1 - 1 \)); x_2^(\( 0 tilde.op n_2 - 1 \))) + B_E Delta f_0 \, $)

以及

#eqn("11.65", $ dot(e) = Phi_33 e + B_L Delta f_0 \, $)

其中

#eqn("11.66", $ B_L = mat(delim: "[", L B_1, B_2) . $)

而 $Phi_F$ 和 $B_E$ 分别由 (11.45) 和 (11.46) 给出，且 $e \,$$Phi_33 $ 和 $Delta f_0$ 分别由 (11.40)、(11.41) 和 (11.36) 给出。

关于由 (11.64)–(11.65) 组成的闭环系统的指数稳定性，显然，定理 11.6 可以很容易地用于解决该问题，但需设置 $A_(i j) = 0 \,$$i \, j = 1 \, 2$。然而，在这种特殊情况下，可以提供更方便的结果。

*定理 11.7* 设假设 11.4 和 11.5 成立，条件 (11.48) 满足，且反馈和观测器增益 $A_F$ 和 $L$ 设计使得 $Phi_F$ 和 $Phi_33$ 为 Hurwitz。则闭环系统 (11.64)–(11.65) 全局指数稳定，如果存在正常数 $k$ 和 $epsilon$ 以及正定矩阵 $P in bb(R)^(m_0 times m_0) \,$$m_0 = n_2 r_2 $ 使得以下 LMI

#eqn("11.67", $ mat(delim: "[", Phi_33^(upright(T)) P + P Phi_33 + k alpha^2 I_n, P B_L; B_L^(upright(T)) P, - k I_r) < - epsilon I $)

成立。

上述结果的证明见附录 B。

请注意，使用上述结果只需检查一个阶数为 $n_2 r_2$ 的单个 LMI。

== 11.4 例：基于全阶观测器的控制

Zhao et al. (2023b) 中的热声不稳定系统用于说明所提出的基于观测器的控制器的有效性。考虑一个无时滞的 Rijke 管

#eqn("11.68", $ cases(dot.double(eta)_1 = f_1 (eta_(1 tilde.op 2)^((0 tilde.op 1)) (t)) + q_1 (eta_1^((0 tilde.op 1)) (t)) + u_1, dot.double(eta)_2 = f_2 (eta_(1 tilde.op 2)^((0 tilde.op 1)) (t)) + q_2 (eta_2^((0 tilde.op 1)) (t)) + u_2) $)

其中 $eta = mat(delim: "[", eta_1, eta_2)^(upright(T))$，$eta_i \, dot(eta)_i$ 分别表示第 $i$ 阶声学模态的速度和压力脉动幅值，$u_1 \, u_2$ 是控制输入，且

#eq0( $ cases(f_i (eta_(1 tilde.op 2)^((0 tilde.op 1)) (t)) = - 2 i pi (gamma - 1) dot(Q)_(s i) (t) sin (i pi x_f), q_i (eta_i^((0 tilde.op 1)) (t)) = - mat(delim: "[", (i pi)^2, epsilon.alt_i) eta_i^((0 tilde.op 1)) \, i = 1 \, 2) $)

其中 $gamma$ 是介质的比热比，$x_f$ 是热源位置，$epsilon.alt_i \,$$i = 1 \, 2$ 表示阻尼系数。我们假设系统 (11.68) 的输出为

#eq0( $ cases(y = C_(0 tilde.op 1) eta^((0 tilde.op 1)), C_(0 tilde.op 1) = mat(delim: "[", 1, 0, 0, 0; 0, 1, 0, 0) .) $)

此外，$dot(Q)_(s i) (t) \,$$i = 1 \, 2 $ 是以下形式的无量纲放热率：

#eqn("11.69", $ dot(Q)_(s i) (t) = frac(2 L_omega (T_omega - macron(T)_0), sqrt(3 upsilon_0) gamma P_0 S) sqrt(pi lambda C_upsilon rho_0 d_omega / 2) (sqrt(lr(|1 / 3 + upsilon_(f i)|)) - sqrt(1 / 3)) \, $)

其中 $upsilon_(f i) = eta_i cos (pi x_f)$，$L_omega$、$d_omega$ 和 $T_omega$ 分别是加热线圈的无量纲长度、直径和温度，$macron(T)_0$ 是周围空气的平均温度，$upsilon_0 \, P_0$ 是速度和压力的平均值，$C_upsilon$ 是比热容，$S$ 表示管的横截面积，$rho_0$ 表示气体的平均密度，$lambda$ 是空气的热导率。容易验证矩阵对 $(Phi (0_(0 tilde.op 1)) \, C_(0 tilde.op 1))$ 是能观的，且假设 11.2 也成立。

在仿真中，考虑下面列出的物理参数（Zhao et al., 2022）：

#eq0($ L_omega & = 2.5 upright(m) \, S = 0.00156 upright(m)^2 \, d_omega = 0.0005 upright(m) \, T_omega = 1680 upright(K) \,\
rho_0 & = 1.225 upright(k g \/ m) \, C_v = 719 upright(J \/) (upright(k g dot.op K)) \, lambda = 0.0328 upright(W \/) (upright(m dot.op K)) \,\
x_f & = 0.25 upright(m) \, T_0 = 295 upright(K) \, v_0 = 0.3 upright(m \/ s) \, P_0 = 86900 upright("Pa") \,\
epsilon.alt_1 & = 0.044 \, epsilon.alt_2 = 0.1657 \, gamma = 1.4 . $)

应用定理 11.1，我们选择以下控制参数：

#eq0($ A_(0 tilde.op 1) & = mat(delim: "[", 3, 0, 4, 0; 0, 8, 0, 6) \,\
L & = mat(delim: "[", - 17, 0, - 70, 0; 0, - 8, 0, - 15)^(upright(T)) . $)

此外，初始值选取为

#eq0($ eta^((0 tilde.op 1)) (0) & = mat(delim: "[", 0.5, 0.2, 0.05, - 0.1)^(upright(T)) \,\
hat(eta)^((0 tilde.op 1)) (0) & = mat(delim: "[", 0, 0, 0, 0)^(upright(T)) . $)

结果如图 11.1、11.2 和 11.3 所示。图 11.1 和 11.2 描绘了速度幅值和压力幅值的时间响应，其中 $hat(eta)^((0 tilde.op 1))$ 是 $eta^((0 tilde.op 1)) .$ 的估计。与上述分析相符，所提出的

#fig("figures/fig_11_1.jpg", [图 11.1　$eta$ 和 $hat(eta)$ 的响应])

#fig("figures/fig_11_2.jpg", [图 11.2　$dot(eta)$ 和 $dot(hat(eta))$ 的响应])

#fig("figures/fig_11_3.jpg", [图 11.3　控制输入])

基于观测器的控制器确保 $hat(eta)^((0 tilde.op 1))$ 跟踪实际状态，并且 $eta^((0 tilde.op 1))$ 在约 5 s 内收敛到零。此外，从图 11.3 可以看出，所需的控制幅值仍在合理范围内。

== 11.5 例：基于降阶观测器的控制

考虑以下全驱系统：

#eqn("11.70", $ cases(mat(delim: "[", x_1^((3)); dot.double(x)_2) = f \( x_1^(\( 0 tilde.op 2 \)) \, x_2^(\( 0 tilde.op 1 \)) \) + B \( x_1^(\( 0 tilde.op 2 \)) \, t \) u, y = x_1^(\( 0 tilde.op 2 \))) $)

其中

#eq0($ x_1 = mat(delim: "[", x_11; x_12) in bb(R)^2 \, x_2 in bb(R) $)

是状态，且

#eq0($ u = mat(delim: "[", u_1; u_2; u_3) in bb(R)^3 $)

是输入，$y in bb(R)^6$ 是输出。此外，函数 $f (dot.op)$ 具有以下分解：

#eqn("11.71", $ f \( x_1^(\( 0 tilde.op 2 \)) \, x_2^(\( 0 tilde.op 1 \)) \) = mat(delim: "[", F_11, F_12; F_21, F_22) mat(delim: "[", x_1^(\( 0 tilde.op 2 \)); x_2^(\( 0 tilde.op 1 \))) + f_0 \( x_1^(\( 0 tilde.op 2 \)) \, x_2^(\( 0 tilde.op 1 \)) \) \, $)

其中

#eqn("11.72", $ f_0 \( x_1^(\( 0 tilde.op 2 \)) \, x_2^(\( 0 tilde.op 1 \)) \) & = 1 / 10 mat(delim: "[", cos (x_1^(upright(T)) dot(x)_1), 0; 0, 1; sin (x_1^(upright(T)) dot.double(x)_1), 0) x_2^(\( 0 tilde.op 1 \)) \,\
F_11 & = mat(delim: "[", 0, 0, - 1, 0, 0, 0; 0, 0, 0, 2, 0, 0) \,\
F_12 & = mat(delim: "[", 1, 0; 0, 0) \,\
F_21 & = 0_(1 times 6) \,\
F_22 & = mat(delim: "[", 1, - 2) \, $)

#eqn("11.73", $ f_0 \( x_1^(\( 0 tilde.op 2 \)) \, x_2^(\( 0 tilde.op 1 \)) \) & = 1 / 10 mat(delim: "[", cos (x_1^(upright(T)) dot(x)_1), 0; 0, 1; sin (x_1^(upright(T)) dot.double(x)_1), 0) x_2^(\( 0 tilde.op 1 \)) \,\
F_11 & = mat(delim: "[", 0, 0, - 1, 0, 0, 0; 0, 0, 0, 2, 0, 0) \,\
F_12 & = mat(delim: "[", 1, 0; 0, 0) \,\
F_21 & = 0_(1 times 6) \,\
F_22 & = mat(delim: "[", 1, - 2) \, $)

#eqn("11.74", $ f_0 \( x_1^(\( 0 tilde.op 2 \)) \, x_2^(\( 0 tilde.op 1 \)) \) & = 1 / 10 mat(delim: "[", cos (x_1^(upright(T)) dot(x)_1), 0; 0, 1; sin (x_1^(upright(T)) dot.double(x)_1), 0) x_2^(\( 0 tilde.op 1 \)) \,\
F_11 & = mat(delim: "[", 0, 0, - 1, 0, 0, 0; 0, 0, 0, 2, 0, 0) \,\
F_12 & = mat(delim: "[", 1, 0; 0, 0) \,\
F_21 & = 0_(1 times 6) \,\
F_22 & = mat(delim: "[", 1, - 2) \, $)

#eqn("11.75", $ f_0 \( x_1^(\( 0 tilde.op 2 \)) \, x_2^(\( 0 tilde.op 1 \)) \) & = 1 / 10 mat(delim: "[", cos (x_1^(upright(T)) dot(x)_1), 0; 0, 1; sin (x_1^(upright(T)) dot.double(x)_1), 0) x_2^(\( 0 tilde.op 1 \)) \,\
F_11 & = mat(delim: "[", 0, 0, - 1, 0, 0, 0; 0, 0, 0, 2, 0, 0) \,\
F_12 & = mat(delim: "[", 1, 0; 0, 0) \,\
F_21 & = 0_(1 times 6) \,\
F_22 & = mat(delim: "[", 1, - 2) \, $)

#eqn("11.76", $ f_0 \( x_1^(\( 0 tilde.op 2 \)) \, x_2^(\( 0 tilde.op 1 \)) \) & = 1 / 10 mat(delim: "[", cos (x_1^(upright(T)) dot(x)_1), 0; 0, 1; sin (x_1^(upright(T)) dot.double(x)_1), 0) x_2^(\( 0 tilde.op 1 \)) \,\
F_11 & = mat(delim: "[", 0, 0, - 1, 0, 0, 0; 0, 0, 0, 2, 0, 0) \,\
F_12 & = mat(delim: "[", 1, 0; 0, 0) \,\
F_21 & = 0_(1 times 6) \,\
F_22 & = mat(delim: "[", 1, - 2) \, $)

且

#eqn("11.77", $ B \( x_1^(\( 0 tilde.op 2 \)) \, t \) = mat(delim: "[", 1, 0, dot(x)_1^(upright(T)) dot.double(x)_1; 0, - 1, sin t; 0, 0, 1) . $)

#li([•], [#set par(first-line-indent: 0pt); 验证假设 11.4 和 11.5 以及条件 (11.48)])
#v(0.2em)

显然，系统 (11.70)–(11.77) 具有 (11.25)–(11.26) 的形式。具体地，我们有 $r_1 = 2 \,$$r_2 = 1 \,$$n_1 = 3 $ 和 $n_2 = 2 .$ 注意到 (11.77)，我们有

#eq0($ det B \( x_1^(\( 0 tilde.op 2 \)) \, t \) = - 1 . $)

因此假设 11.4 成立。

记 $Y = x_2^(\( 0 tilde.op 1 \))$。那么根据 (11.72) 中所示的向量函数 $f_0 \( x_1^(\( 0 tilde.op 2 \)) \, x_2^(\( 0 tilde.op 1 \)) \)$，我们可以容易地推导出

#eq0($ &  & ∥f_0 \( x_1^(\( 0 tilde.op 2 \)) \, Y_1 \) - f_0 \( x_1^(\( 0 tilde.op 2 \)) \, Y_2 \)∥\
 &  & = ∥1 / 10 mat(delim: "[", cos (x_1^(upright(T)) dot(x)_1), 0; 0, 1; sin (x_1^(upright(T)) dot.double(x)_1), 0) Y_1 - 1 / 10 mat(delim: "[", cos (x_1^(upright(T)) dot(x)_1), 0; 0, 1; sin (x_1^(upright(T)) dot.double(x)_1), 0) Y_2∥\
 &  & lt.eq ∥1 / 10 mat(delim: "[", cos (x_1^(upright(T)) dot(x)_1), 0; 0, 1; sin (x_1^(upright(T)) dot.double(x)_1), 0)∥_(upright(F)) ∥Y_1 - Y_2∥\
 &  & = 1 / 10 sqrt(cos^2 (x_1^(upright(T)) dot(x)_1) + 1 + sin^2 (x_1^(upright(T)) dot.double(x)_1)) ∥Y_1 - Y_2∥\
 &  & lt.eq sqrt(3) / 10 ∥Y_1 - Y_2∥ . $)

因此，假设 11.5 成立，且

#eq0($ alpha = sqrt(3) / 10 . $)

进一步，注意到

#eq0($ F_12^(\[ 0 \]) = mat(delim: "[", 1; 0) \, F_12^(\[ 1 \]) = mat(delim: "[", 0; 0) \, F_22^(\[ 0 \]) = 1 \, F_22^(\[ 1 \]) = - 2 \, $)

我们得到

#eq0($ upright("rank") mat(delim: "[", - F_12^(\[ 1 \]) s - F_12^(\[ 0 \]); s^2 - F_22^(\[ 1 \]) s - F_22^(\[ 0 \])) & = upright("rank") mat(delim: "[", - 1; 0; s^2 + 2 s - 1)\
 & = 1 \, forall s in.not bb(C)^(-) \, $)

这意味着条件 (11.48) 成立。

上述假设和条件允许如下基于降阶观测器的控制器：

#eq0( $ cases(dot(z) = (Phi_22 + L Phi_12) z + (L Phi_11 - (Phi_22 + L Phi_12) L + Phi_21) y, hat(x)_2^(\( 0 tilde.op 1 \)) = z - L y, u = - B^(- 1) \( x_1^(\( 0 tilde.op 2 \)) \) (f_0 \( x_1^(\( 0 tilde.op 2 \)) \, hat(x)_2^(\( 0 tilde.op 1 \)) \) + mat(delim: "[", A_11, A_12; A_21, A_22) mat(delim: "[", x_1^(\( 0 tilde.op 2 \)); hat(x)_2^(\( 0 tilde.op 1 \))))) $)

其中参数矩阵 $Phi_(i j) \,$$i = 1 \, 2 \,$$j = 1 \, 2 $ 和反馈增益矩阵 $A_(i j) \,$$i = 1 \, 2 \,$$j = 1 \, 2 $ 以及增益矩阵 $L$ 将在下面指定。

#li([•], [#set par(first-line-indent: 0pt); 设计反馈和观测器增益 $A_11$,$A_12$,$A_21$,$A_22$ 和 $L$])
#v(0.2em)

为了使矩阵 $Phi_(F A)$ 为 Hurwitz，为简单起见，我们令

#eq0($ Phi_12 = 0 \, Phi_21 = 0 \, $)

这显然给出

#eqn("11.78", $ A_21 = F_21 = 0_(1 times 6) \, A_12 = F_12 = mat(delim: "[", 1, 0; 0, 0) . $)

在这种情况下，$Phi_(F A)$ 为 Hurwitz 当且仅当 $Phi_11$ 和 $Phi_22$ 为 Hurwitz。当矩阵的特征值集合

#eq0($ Phi_11 = Phi (0_(2 times 6)) - B_1 (A_11 - F_11) $)

通过某种极点配置技术被指定为 ${- 1 plus.minus j \, - 2 plus.minus 2 j \, - 3 plus.minus 3 j} $ 时，得到一个解为

#eq0($ A_11 - F_11 = mat(delim: "[", - 12, - 12, 0, - 22, 6, - 6; 12, - 12, 22, 0, 6, 6) \, $)

这给出

#eqn("11.79", $ A_11 = mat(delim: "[", - 12, - 12, - 1, - 22, 6, - 6; 12, - 12, 22, 2, 6, 6) . $)

同时，选择矩阵的特征值集合

#eq0($ Phi_22 = Phi (0_(1 times 2)) - B_2 (A_22 - F_22) $)

为 ${- 5 plus.minus 5 j}$ 得到以下唯一解：

#eq0($ A_22 - F_22 = mat(delim: "[", 50, 10) \, $)

这给出

#eqn("11.80", $ A_22 = mat(delim: "[", 51, 8) . $)

类似地，选择矩阵的特征值集合

#eq0($ Phi_33 = Phi (0_(1 times 2)) + B_2 F_22 + L B_1 F_12 $)

为 ${- 1 plus.minus 1 j}$。然后，通过极点配置技术，得到一个 $L$ 矩阵为

#eqn("11.81", $ L = mat(delim: "[", 0, 0, 0, 0, 0, 0; 0, 0, 0, 0, - 3, 0) . $)

#li([•], [#set par(first-line-indent: 0pt); 验证闭环稳定性])
#v(0.2em)

求解不等式 (11.55)，我们得到 $k = 2.6938 \,$$epsilon = 0.0387 $ 以及正定矩阵

#eq0($ P = mat(delim: "[", P_1, P_2) \, $)

其中

#eq0($ P_1 = mat(delim: "[", 4.3027, - 0.0027, 1.5814, 1.6222, 0.2217; - 0.0027, 4.3148, - 1.6292, 1.5834, - 0.3028; 1.5814, - 1.6292, 2.3413, - 0.0022, 0.3065; 1.6222, 1.5834, - 0.0022, 2.3378, - 0.1264; 0.2217, - 0.3028, 0.3065, - 0.1264, 0.1044; 0.3020, 0.2227, 0.1258, 0.3066, 0; - 0.0226, 0.0685, - 0.0716, 0.0559, - 0.0067; - 0.0047, 0.0015, - 0.0057, - 0.0006, - 0.0023; 0.0627, - 0.1048, 0.0742, - 0.0401, 0.0077; 0.0413, - 0.0739, 0.0538, - 0.0247, 0.0033) \, $)

并且

#eq0($ P_2 = mat(delim: "[", 0.3020, - 0.0226, - 0.0047, 0.0627, 0.0413; 0.2227, 0.0685, 0.0015, - 0.1048, - 0.0739; 0.1258, - 0.0716, - 0.0057, 0.0742, 0.0538; 0.3066, 0.0559, - 0.0006, - 0.0401, - 0.0247; 0, - 0.0067, - 0.0023, 0.0077, 0.0033; 0.1045, 0.0123, - 0.0007, - 0.0026, - 0.0061; 0.0123, 1.9010, 0.0134, - 1.8239, - 0.0339; - 0.0007, 0.0134, 0.0384, - 0.0072, - 0.0347; - 0.0026, - 1.8239, - 0.0072, 2.7871, 0.2393; - 0.0061, - 0.0339, - 0.0347, 0.2393, 0.5614) . $)

因此，根据定理 11.6，所设计的控制器是一个全局指数镇定控制器。

#li([•], [#set par(first-line-indent: 0pt); 进行仿真并分析结果])
#v(0.2em)

选择以下初始值：

#eq0($ x_1^(\( 0 tilde.op 2 \)) (0) = mat(delim: "[", 0.5; 0.5; 0; - 0.5; - 2; 0) \, x_2^(\( 0 tilde.op 1 \)) (0) = mat(delim: "[", 0.5; - 0.5) \, z (0) = mat(delim: "[", 1.5; - 1.5) . $)

对所设计的系统进行仿真，结果如图 11.4、11.5 和 11.6 所示。

如图 11.4、11.5 和 11.6 所示，状态 $x_1^(\( 0 tilde.op 2 \))$ 和 $x_2^(\( 0 tilde.op 1 \))$ 以及观测误差 $e = mat(delim: "[", e_1, e_2)^(upright(T))$ 平滑地收敛到原点，调节时间约为 8 s，这表明了所提方法的有效性。此外，控制输入的绝对值始终小于 17，相对较小且处于可接受范围内。

== 11.6 进一步讨论

本章针对全驱系统提出了两种基于观测器的控制方法，即基于全阶观测器的控制和基于降阶观测器的控制。

首先，针对一类具有外部干扰的全局全驱系统，提出了基于全阶观测器的控制方案。该方案由利用输出信息的观测器方程和具有全驱动特性的反馈控制器组成。参数化方法的应用为控制参数的选择提供了丰富的设计自由度。通过李雅普诺夫稳定性分析，严格证明了闭环系统增广系统的一致指数稳定性。最后，

#fig("figures/fig_11_4.jpg", [图 11.4　状态向量$x_1^((0 tilde.op 2))$的响应])

#fig("figures/fig_11_5.jpg", [图 11.5　状态向量$x_2^((0 tilde.op 1))$和观测器误差$e$的响应])

采用热声不稳定性系统的算例来表明所提方法的有效性。

我们指出，相应的结果可以推广到多阶全驱系统，甚至子全驱系统，后者仅部分满足全驱动条件。

其次，针对一类全驱系统提出了基于降阶观测器的输出反馈镇定控制器。处理了两种情况：

#fig("figures/fig_11_6.jpg", [图 11.6　控制输入$u$])

#li([1.], [#set par(first-line-indent: 0pt); 在系统非线性 $f_0 \( z_1 \, z_2 \)$ 与 $z_2 $ 无关的情况下，通过给出控制增益和观测器增益的解，使得矩阵 $Phi_(F A)$ 和 $Phi_33$ 为 Hurwitz 矩阵，从而解决了所考虑的镇定问题。控制增益 $A_(i j)$, $i \, j = 1 \, 2 $ 的解被证明可转化为一个 ESA 问题，并且还给出了 $L$ 的解存在的三个充分必要条件。])
#v(0.2em)
#li([2.], [#set par(first-line-indent: 0pt); 在 $f_0 \( z_1 \, z_2 \)$ 依赖于 $z_2$ 的情况下，对 $f_0 \( z_1 \, z_2 \)$ 施加部分 Lipschitz 条件，给出了闭环系统全局指数稳定的条件。随后，考虑了控制增益矩阵 $A_F$ 取为零矩阵这一特殊情形，并给出了与之平行的结果。通过一个示例说明了所提方法的有效性。])
#v(0.2em)

我们还指出，基于降阶观测器的控制可以推广到更一般的全驱系统，例如具有时变时滞的全驱系统或不确定全驱系统。

开放获取 本章根据知识共享署名 4.0 国际许可协议（http://creativecommons.org/licenses/by/4.0/）的条款获得许可，该许可允许以任何媒介或格式使用、共享、改编、分发和复制，只要您适当注明原作者和来源，提供知识共享许可协议的链接，并指出是否进行了修改。

本章中的图像或其他第三方材料均包含在本章的知识共享许可协议范围内，除非在材料的署名说明中另有指示。如果材料未包含在本章的知识共享许可协议范围内，且您的预期使用未获法定法规允许或超出许可使用范围，则您需要直接向版权持有人获得许可。
