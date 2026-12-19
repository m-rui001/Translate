#import "../template.typ": *

= 通过积分求微分
<chap:grad_est>

在本章中，我们研究如何对积分求微分，重点关注期望以及常微分方程（ODE）的解。

== 积分号下求微分
<grad_est:rem:swap_derivative_integration>
给定两个欧几里得空间 $Theta$ 和 $cal(Y)$，以及一个函数 $f : Theta times cal(Y) arrow.r bb(R)$， 我们常常希望对如下形式的积分求微分： $ F \( bold(theta) \) colon.eq integral_(cal(Y)) f \( bold(theta) \, bold(y) \) d bold(y) . $ 只要我们能够交换积分与微分的次序，就有 $ nabla F \( bold(theta) \) = integral_(cal(Y)) nabla_(bold(theta)) f \( bold(theta) \, bold(y) \) d bold(y) . $ 实现这一交换所需的条件最好在测度论的框架下加以考察。关于测度论课程，读者可参阅例如 @cohn2013measure；关于积分号下求微分的深入研究，可参阅 #cite(<flanders1973differentiation>, form: "prose")。 简言之，若 $Theta = cal(Y) = bb(R)$，则以下条件是充分的。

+ $f$ 关于其两个自变量均可测，且对几乎处处的固定 $theta in Theta$，$f \( theta \, dot.op \)$ 可积，

+ 对几乎所有的 $y in cal(Y)$，$f \( dot.op \, y \)$ 绝对连续，也就是说，存在可积函数 $g \( dot.op \, y \)$，使得 $f \( theta \, y \) = f \( theta_0 \, y \) + integral_(theta_0)^theta g \( tau \, y \) d tau$，

+ $partial_1 f \( theta \, y \)$（若 $f \( dot.op \, y \)$ 绝对连续，则它几乎处处存在）是局部可积的，也就是说，对任意闭区间 $\[ theta_0 \, theta_1 \]$，积分 $integral_(theta_0)^(theta_1) integral \| partial_1 f \( theta \, y \) \| d y d theta$ 有限。

任何可微函数 $f : Theta times cal(Y) arrow.r bb(R)$ 都是绝对连续的。然而，即使 $f$ 仅仅是绝对连续的，即 $f \( dot.op \, y \)$ 对几乎所有的 $y$ 可微，上述条件同样成立。 这一较弱的假设可用于平滑那些几乎处处可微的函数，例如 ReLU，正如我们将在 #link(<perturb:sec:blackbox>)[第 15.4 节] 中研究的那样。

== 对期望求微分
<grad_est:sec:diff_thru_expect>
对积分求微分的一个特例是对期望求微分。根据我们希望求微分的参数 $bold(theta)$ 是出现在分布中，还是出现在计算期望的函数中，可以区分两种情形。

=== 与参数无关的分布
<grad_est:sec:param_indepdent_expect>
我们首先考虑如下形式的期望： $ F \( bold(theta) \) colon.eq bb(E)_(Y tilde.op p) \[ g \( Y \, bold(theta) \) \] = integral_(cal(Y)) g \( bold(y) \, bold(theta) \) p \( bold(y) \) d bold(y) \, $ 其中随机变量 $Y in cal(Y) subset.eq bb(R)^M$ 服从分布 $p$，而 $g : cal(Y) times Theta arrow.r bb(R)$ 是一个函数。 重要的是，该分布与参数 $bold(theta)$ 无关。 在 #link(<grad_est:rem:swap_derivative_integration>)[第 12.1 节] 中回顾的温和条件下， 我们可以交换微分与积分的次序，得到 $ nabla F \( bold(theta) \) & = nabla_(bold(theta)) integral_(cal(Y)) g \( bold(y) \, bold(theta) \) p \( bold(y) \) d bold(y)\
 & = integral_(cal(Y)) nabla_(bold(theta)) g \( bold(y) \, bold(theta) \) p \( bold(y) \) d bold(y)\
 & = bb(E)_(Y tilde.op p) \[ nabla_(bold(theta)) g \( Y \, bold(theta) \) \] . $ 一般而言，该期望无法以闭式形式计算。 不过，只要我们能够从 $p$ 中采样， 就可以为如下数值定义一个蒙特卡洛估计器： $ hat(F)_N \( bold(theta) \) colon.eq 1 / N sum_(i = 1)^N g \( Y_i \, bold(theta) \) $ 以及为梯度定义

$ nabla hat(F)_N \( bold(theta) \) = 1 / N sum_(i = 1)^N nabla_(bold(theta)) g \( Y_i \, bold(theta) \) \, $ 其中 $Y_1 \, dots.h \, Y_N$ 是从 $p$ 中抽取的 $N$ 个独立同分布样本。 这些估计器是无偏的，即 $bb(E) \[ hat(F)_N \( bold(theta) \) \] = F \( bold(theta) \)$ 且 $bb(E) \[ nabla hat(F)_N \( bold(theta) \) \] = nabla F \( bold(theta) \)$， 并且当 $N arrow.r + oo$ 时它们收敛到真实的量。 这提示了一种在自动微分框架中近似 $nabla F \( bold(theta) \)$ 的简单实现方式：

+ 从 $p$ 中采样 $y_1 \, dots.h \, y_N$。

+ 计算 $hat(F)_N \( bold(theta) \) = 1 / N sum_(i = 1)^N g \( y_i \, bold(theta) \)$。

+ 通过自动微分计算梯度 $nabla hat(F)_N \( bold(theta) \)$。

计算更高阶导数也遵循同样的原则：要得到 $nabla^2 F \( bold(theta) \)$ 的近似，只需通过自动微分计算 $nabla^2 hat(F)_N \( bold(theta) \)$ 即可。因此，上述实现方式类似于对常微分方程（ODE）的解求微分时所采用的"先离散化再优化"方法（#link(<chap:ode>)[第 13.1 节]）：我们先实现目标函数的一个近似，然后直接对其调用自动微分。

=== 与参数相关的分布
<与参数相关的分布>
当分布依赖于参数 $bold(theta)$ 时，会出现更具挑战性的情形： $ E \( bold(theta) \) colon.eq bb(E)_(Y tilde.op p_(bold(theta))) \[ g \( Y \) \] = integral_(cal(Y)) g \( bold(y) \) p_(bold(theta)) \( bold(y) \) d bold(y) \, $ 其中 $Y in cal(Y) subset.eq bb(R)^M$ 是一个随机变量，服从由 $bold(theta) in Theta$ 参数化的分布 $p_(bold(theta))$，而 $g : cal(Y) arrow.r bb(R)$ 视具体情形而定，可能是一个黑盒函数（即我们无法访问其梯度）。 通常，$bold(theta) in Theta$ 可以是我们希望估计的参数，也可以间接地由 $bold(theta) = f \( bold(x) \, bold(w) \) in Theta$ 生成，其中 $f$ 是一个参数为 $bold(w) in cal(W)$ 的神经网络，而我们希望估计的是 $bold(w)$。 计算 $nabla E \( bold(theta) \)$ 的主要困难在于 $bold(theta)$ 是分布 $p_(bold(theta))$ 的参数。利用蒙特卡洛估计来估计期望 $E \( bold(theta) \) = bb(E)_(Y tilde.op p_(bold(theta))) \[ g \( Y \) \]$ 需要从 $p_(bold(theta))$ 中采样。然而，如果 $bold(theta)$ 参与了采样过程，就不清楚如何对 $E$ 关于 $bold(theta)$ 求微分。

==== 连续情形
<连续情形>
当 $cal(Y)$ 是一个连续集合（即 $p_(bold(theta)) \( bold(y) \)$ 是概率密度函数）时，我们可以将 $E \( bold(theta) \)$ 改写为 $ E \( bold(theta) \) = integral_(cal(Y)) p_(bold(theta)) \( bold(y) \) g \( bold(y) \) d bold(y) . $ 只要我们能够交换积分与微分的次序（见 #link(<grad_est:rem:swap_derivative_integration>)[第 12.1 节]），便有 $ nabla E \( bold(theta) \) & = nabla_(bold(theta)) integral_(cal(Y)) p_(bold(theta)) \( bold(y) \) g \( bold(y) \) d bold(y)\
 & = integral_(cal(Y)) nabla_(bold(theta)) p_(bold(theta)) \( bold(y) \) g \( bold(y) \) d bold(y) . $ 遗憾的是，这个积分并不是一个期望，因而一般情况下可能是难以处理的。

==== 离散情形
<离散情形>
当 $cal(Y)$ 是离散集合（即 $p_(bold(theta)) \( bold(y) \)$ 是概率质量函数）时，我们可以把 $E \( bold(theta) \)$ 改写为 $ E \( bold(theta) \) = sum_(bold(y) in cal(Y)) p_(bold(theta)) \( bold(y) \) g \( bold(y) \) . $ 于是我们得到 $ nabla E \( bold(theta) \) = sum_(bold(y) in cal(Y)) g \( bold(y) \) nabla_(bold(theta)) p_(bold(theta)) \( bold(y) \) . $ 同样地，$nabla E \( bold(theta) \)$ 不是一个期望。 因此我们无法用蒙特卡洛估计来 估计该梯度。 不过，我们可以用暴力方法计算它，即 对所有可能的 $bold(y) in cal(Y)$ 求和。 然而，显然只有当 $\| cal(Y) \|$ 较小， 或 $p_(bold(theta))$ 被设计成具有稀疏支撑（即集合 ${ bold(y) in cal(Y) : p_(bold(theta)) \( bold(y) \) eq.not 0 }$ 较小）时，这在计算上才是可行的。此外，即使这些条件成立， 若 $g \( bold(y) \)$ 的计算代价很高，对 $bold(y)$ 求和也可能有问题。因此，精确梯度在实践中很少使用。

在 #link(<grad_est:sec:sfe>)[第 12.3 节] 节和 #link(<grad_est:sec:pge>)[第 12.4 节] 节中，我们 回顾得分函数估计器与路径梯度估计器， 用于（近似地）计算 $nabla E \( bold(theta) \)$， 从而能够用基于梯度的算法优化 $bold(theta)$（或利用链式法则优化 $bold(w)$）。

=== 在期望损失函数上的应用
<在期望损失函数上的应用>
对期望求微分 在处理如下形式的期望损失函数时尤为有用： $ L \( bold(theta) \; bold(y) \) colon.eq bb(E)_(hat(Y) tilde.op p_(bold(theta))) \[ ell \( hat(Y) \, bold(y) \) \] \, $ 其中 $bold(y)$ 是某个真值。 等价地，我们可以取 $ell = - r$，其中 $r$ 是#strong[奖励函数]。 正如我们将看到的，得分函数估计器支持离散的损失函数 $ell : cal(Y) times cal(Y) arrow.r bb(R)$，而路径梯度估计器 则要求 可微的损失函数 $ell : bb(R)^M times cal(Y) arrow.r bb(R)$。 直观地说，若 $p_(bold(theta))$ 给损失值 $ell \( hat(bold(y)) \, bold(y) \)$ 较低的预测 $hat(bold(y))$ 分配较高的概率， 则 $L \( bold(theta) \; bold(y) \)$ 会较低。

在分类设定中，$cal(Y) = \[ M \]$， $p_(bold(theta))$ 通常取为#strong[Gibbs 分布]，它是由 softargmax 诱导的分类分布： $ p_(bold(theta)) \( y \) colon.eq frac(exp \( theta_y \), sum_(i in \[ M \]) exp \( theta_i \)) = [upright(s o f t m a x) \( bold(theta) \)]_y in \( 0 \, 1 \) \, $ 其中 $theta_y colon.eq f \( bold(x) \, y \, bold(w) \) in bb(R)$ 是由神经网络 $f$ 产生的 logits。更一般地，在结构化预测设定中， $cal(Y) subset.eq bb(R)^M$ 但 $\| cal(Y) \| gt.double M$， 我们常使用如下分布： $ p_(bold(theta)) \( bold(y) \) colon.eq frac(exp \( chevron.l phi.alt \( bold(y) \) \, bold(theta) chevron.r \), sum_(bold(y)' in cal(Y)) exp \( chevron.l phi.alt \( bold(y)' \) \, bold(theta) chevron.r \)) \, $ 其中 $bold(theta) = f \( bold(x) \, bold(w) \) in bb(R)^M$。

给定 $cal(X) times cal(Y)$ 上的分布 $rho$， 我们希望最小化期望损失函数，也称为#strong[风险]： $ R \( bold(w) \) colon.eq bb(E)_(\( X \, Y \) tilde.op rho) \[ L \( f \( X \, bold(w) \) \; Y \) \] . $ 通常，最小化 $R \( bold(w) \)$ 通过某种形式的梯度下降完成， 这要求我们能够计算 $ nabla R \( bold(w) \) & = bb(E)_(\( X \, Y \) tilde.op rho) \[ nabla_(bold(w)) L \( f \( X \, bold(w) \) \; Y \) \]\
 & = bb(E)_(\( X \, Y \) tilde.op rho) \[ partial_2 f \( X \, bold(w) \)^(*) nabla L \( f \( X \, bold(w) \) \; Y \) \] . $ 因此，计算 $nabla R \( bold(w) \)$ 归结为计算 $L \( bold(theta) \; bold(y) \)$ 的梯度，即一个期望的梯度。

=== 在实验设计上的应用
<在实验设计上的应用>
在实验设计中，我们希望最小化一个函数 $g \( bold(lambda) \)$，并假设其求值代价高昂。举例来说，求值 $g \( bold(lambda) \)$ 可能 需要我们运行一个以 $bold(lambda) in bb(R)^Q$ 为参数的科学实验。 再举一例，在 超参数优化中，求值 $g \( bold(lambda) \)$ 需要我们以超参数 $bold(lambda) in bb(R)^Q$ 运行一个 学习算法。我们不直接求解问题 $"arg min"_(bold(lambda) in bb(R)^Q) g \( bold(lambda) \)$， 而是可以把该问题提升到概率分布层面，求解 $"arg min"_(bold(theta) in bb(R)^M) E \( bold(theta) \)$， 其中 $E \( bold(theta) \) = bb(E)_(bold(lambda) tilde.op p_(bold(theta))) \[ g \( bold(lambda) \) \]$。 这要求概率分布 $p_(bold(theta))$ 给取得较小 $g \( bold(lambda) \)$ 值的 $bold(lambda)$ 分配较高的概率。 用随机梯度下降求解该问题 要求我们能够计算 $nabla E \( bold(theta) \)$ 的估计。 例如可以用 #link(<grad_est:sec:sfe>)[第 12.3 节] 中解释的 SFE 来完成，它不需要 $g$ 的梯度， 这与 #link(<chap:imp_diff>)[第 11 章] 中解释的隐式微分不同。该方法 还要求我们选取一个 $bold(lambda)$ 上的分布 $p_(bold(theta))$。 对于连续超参数，一个自然的选择是正态分布 $bold(lambda) tilde.op upright(N o r m a l) \( bold(mu) \, bold(Sigma) \)$，并取 $bold(theta) = \( bold(mu) \, bold(Sigma) \)$。在通过最小化 $E \( bold(theta) \)$ 得到 $bold(theta)$ 之后， 我们还需要一种方式来恢复 $bold(lambda)$。 例如可以选取分布的众数，即 $"arg max"_(bold(lambda) in bb(R)^Q) p_(bold(theta)) \( bold(lambda) \)$，或分布的均值 $bb(E)_(bold(lambda) tilde.op p_(bold(theta)) \( bold(lambda) \)) \[ bold(lambda) \]$。当然， 在正态分布的情形下，二者重合。

== 得分函数估计器，REINFORCE
<grad_est:sec:sfe>
=== 标量值函数
<标量值函数>
#strong[得分函数估计器]（SFE）， 也称为 REINFORCE，其关键思想是把 $nabla E \( bold(theta) \)$ 改写为一个期望。 该估计器基于#strong[对数导数恒等式] $ nabla_(bold(theta)) log p_(bold(theta)) \( bold(y) \) = frac(nabla_(bold(theta)) p_(bold(theta)) \( bold(y) \), p_(bold(theta)) \( bold(y) \)) arrow.l.r.double nabla_(bold(theta)) p_(bold(theta)) \( bold(y) \) = p_(bold(theta)) \( bold(y) \) nabla_(bold(theta)) log p_(bold(theta)) \( bold(y) \) . $ 利用这一恒等式，我们得到 如下梯度估计器。

#thmbox("命题", "12.1")[
#strong[标量值函数的 SFE]#h(0.5em) 给定 $cal(Y)$ 上的一族分布 $p_(bold(theta))$，对 $theta in Theta$，定义 $ E \( bold(theta) \) colon.eq bb(E)_(Y tilde.op p_(bold(theta))) \[ g \( Y \) \] = integral_(cal(Y)) p_(bold(theta)) \( bold(y) \) g \( bold(y) \) d bold(y) \, $ 其中 $Y in cal(Y) subset.eq bb(R)^M$ 且 $g : cal(Y) arrow.r bb(R)$。 那么， $ nabla E \( bold(theta) \) = bb(E)_(Y tilde.op p_(bold(theta))) \[ g \( Y \) nabla_(bold(theta)) log p_(bold(theta)) \( Y \) \] . $
] <grad_est:prop:sfe>
#block[
#strong[证明.] $ nabla E \( bold(theta) \) & = integral_(cal(Y)) nabla_(bold(theta)) p_(bold(theta)) \( bold(y) \) g \( bold(y) \) d bold(y)\
 & = integral_(cal(Y)) p_(bold(theta)) \( bold(y) \) g \( bold(y) \) nabla_(bold(theta)) log p_(bold(theta)) \( bold(y) \) d bold(y)\
 & = bb(E)_(Y tilde.op p_(bold(theta))) \[ g \( Y \) nabla_(bold(theta)) log p_(bold(theta)) \( Y \) \] . $~◻

]
对数概率密度函数关于 $bold(theta)$ 的梯度 $nabla_(bold(theta)) log p_(bold(theta)) \( bold(y) \)$ 被称为#strong[得分函数]，估计器因此得名。 SFE 适用于满足两个要求的情形：从 $p_(bold(theta))$ 采样容易，且得分函数有闭式解。 由于 SFE 梯度是一个期望， 我们可以用蒙特卡洛估计来计算 $nabla E \( bold(theta) \)$ 的无偏估计器：

#eqblock("(12.1)", $ nabla E \( bold(theta) \) approx hat(bold(gamma))_N \( bold(theta) \) colon.eq 1 / N sum_(i = 1)^N g \( Y_i \) nabla_(bold(theta)) log p_(bold(theta)) \( Y_i \) \, $) <grad_est:eq:gamma_n_def>

其中 $Y_1 \, dots.h \, Y_N$ 从 $p_(bold(theta))$ 中采样。

有趣的是，这个估计器并不需要 $g$ 的梯度。因此，对 $g$ 没有可微性假设。这正是当 $g$ 是离散损失函数或更一般的黑盒函数时 SFE 有用的原因。

#thmbox("例", "12.1")[
#strong[语言模型中的 SFE]#h(0.5em) 在语言模型中，句子 $bold(y) = \( y_1 \, dots.h \, y_L \)$ 的概率通常利用概率的链式法则进行因子分解 （见 #link(<gm:sec:chain_rule_proba>)[第 10.1 节]） $ p_(bold(theta)) \( bold(y) \) colon.eq p_(bold(theta)) \( y_1 \) p_(bold(theta)) \( y_2 \| y_1 \) dots.h p_(bold(theta)) \( y_L \| y_1 \, dots.h \, y_(L - 1) \) \, $ 其中 $p_(bold(theta))$ 用 Transformer 或 RNN 建模。 注意这些概率在构造上就是归一化的，因此不需要显式的归一化常数。 得益于这一因子分解，很容易通过祖先采样从 $p_(bold(theta))$ 中采样 （见 #link(<gm:sec:ancestral_sampling>)[第 10.5.3 小节]）， 并且 对数概率具有简单的表达式 $ nabla_(bold(theta)) log p_(bold(theta)) \( bold(y) \) & = nabla_(bold(theta)) log p_(bold(theta)) \( y_1 \) + nabla_(bold(theta)) log p_(bold(theta)) \( y_2 \| y_1 \) + dots.h\
 & quad + nabla_(bold(theta)) log p_(bold(theta)) \( y_L \| y_1 \, dots.h \, y_(L - 1) \) . $ 这个梯度很容易计算，因为逐词元的分布 $p_(bold(theta)) \( y_j \| y_1 \, dots.h \, y_(j - 1) \)$ 通常用 softargmax 定义。 因此，我们可以利用 SFE 轻松计算 $p_(bold(theta))$ 下的 $nabla E \( bold(theta) \)$。 例如，这对于优化期望奖励很有用， 以便对语言模型进行微调或对齐 @ziegler_2019。
]
$nabla_(bold(theta)) p_(bold(theta)) \( bold(y) \)$ 具有闭式表达的另一个例子出现在强化学习的情境中，其中 $p_(bold(theta)) \( bold(y) \)$ 是马尔可夫决策过程（MDP），被称为策略。应用 SFE 便得到（朴素）策略梯度方法 @sutton_1999，进而可用于计算期望累积奖励的梯度。 然而，当与 Gibbs 分布一起使用时，SFE 会更有问题， 因为存在显式的归一化常数。

#thmbox("例", "12.2")[
#strong[Gibbs 分布中的 SFE]#h(0.5em) 对于 $bold(theta) in bb(R)^(cal(Y))$，Gibbs 分布被参数化为 $ p_(bold(theta)) \( y \) colon.eq exp \( theta_y \/ gamma - A \( bold(theta) \) \) = exp \( theta_y \/ gamma \) \/ exp \( A \( bold(theta) \) \) $ 其中我们定义了对数配分函数 $ A \( bold(theta) \) colon.eq log sum_(y in cal(Y)) exp \( theta_y \/ gamma \) . $ 一种典型的参数化是 $theta_y = f \( bold(x) \, y \, bold(w) \)$，其中 $f$ 是参数为 $bold(w)$ 的网络在样本 $bold(x)$ 上的输出。于是我们有 $ log p_(bold(theta)) \( y \) = theta_y \/ gamma - A \( bold(theta) \) \, $ 从而 $ nabla_(bold(theta)) log p_(bold(theta)) \( y \) = bold(e)_y \/ gamma - nabla A \( bold(theta) \) . $ 因此我们看到，$nabla_(bold(theta)) log p_(bold(theta)) \( y \)$ 关键地依赖于 $nabla A \( bold(theta) \)$，即对数配分函数的梯度。该梯度 对于某些结构化集合 $cal(Y)$ 是可得的，参见例如~@mensch_2018，但一般情况下并不可得。
]
作为另一个例子，我们在 #link(<perturb:sec:blackbox>)[第 15.4 节] 中应用 SFE 来推导扰动函数的梯度。

#heading(level: 4, numbering: none)[对分布和函数同时求微分]
<对分布和函数同时求微分>
假设现在分布和函数都依赖于 $bold(theta)$。 当 $g$ 是标量值且关于 $bold(theta)$ 可微时， 我们想对 $ E \( bold(theta) \) colon.eq bb(E)_(Y tilde.op p_(bold(theta))) \[ g \( Y \, bold(theta) \) \] . $ 求微分。 利用乘积法则，我们得到 $ nabla E \( bold(theta) \) = bb(E)_(Y tilde.op p_(bold(theta))) \[ g \( Y \, bold(theta) \) nabla_(bold(theta)) log p_(bold(theta)) \( Y \) \] + bb(E)_(Y tilde.op p_(bold(theta))) \[ nabla_(bold(theta)) g \( Y \, bold(theta) \) \] . $

#heading(level: 4, numbering: none)[对联合分布求微分]
<对联合分布求微分>
假设我们现在想对 $ E \( bold(theta) \) colon.eq bb(E)_(Y_1 tilde.op p_(bold(theta)) \, Y_2 tilde.op q_(bold(theta))) \[ g \( Y_1 \, Y_2 \) \] . $ 求微分。 此时梯度由 $ nabla E \( bold(theta) \) = bb(E)_(Y_1 tilde.op p_(bold(theta)) \, Y_2 tilde.op q_(bold(theta))) \[ \( nabla_(bold(theta)) log p_(bold(theta)) \( Y_1 \) + nabla_(bold(theta)) log q_(bold(theta)) \( Y_2 \) \) g \( Y_1 \, Y_2 \) \] \, $ 给出，这可以通过对联合分布 $rho_(bold(theta)) colon.eq p_(bold(theta)) dot.op q_(bold(theta))$ 应用 #link(<grad_est:prop:sfe>)[命题 12.1] 轻易看出。 推广到多于两个变量的情形是直接的。

=== 方差缩减
<方差缩减>
我们在本节讨论降低 $nabla E \( bold(theta) \)$ 的估计器方差的各种技术，其中 $E \( bold(theta) \) colon.eq bb(E)_(Y tilde.op p_(bold(theta))) \[ g \( Y \) \]$。

#heading(level: 4, numbering: none)[偏差与方差]
<偏差与方差>
回顾 #link(<grad_est:eq:gamma_n_def>)[式 (12.1)] 中 $hat(bold(gamma))_N$ 的定义。 SFE 是一个#strong[无偏]估计器，即 $ nabla E \( bold(theta) \) = bb(E) \[ hat(bold(gamma))_N \( bold(theta) \) \] \, $ 其中期望是对抽取的 $N$ 个样本取的。 由于梯度是向量值的， 我们需要定义一个标量值的方差概念。 我们通过在通常的方差定义中使用欧几里得距离的平方来定义 $ bb(V) \[ hat(bold(gamma))_N \( bold(theta) \) \] & colon.eq bb(E) \[ parallel hat(bold(gamma))_N \( bold(theta) \) - nabla E \( bold(theta) \) parallel_2^2 \]\
 & = bb(E) \[ parallel hat(bold(gamma))_N \( bold(theta) \) parallel_2^2 \] - parallel nabla E \( bold(theta) \) parallel_2^2 . $ 当 $N arrow.r oo$ 时，方差自然趋于零。

#heading(level: 4, numbering: none)[基线]
<基线>
众所周知，SFE 存在 #strong[高方差]问题 @mohamed_2020。 这意味着该估计器在实践中可能需要从分布 $p_(bold(theta))$ 中抽取大量样本才能良好工作。 最简单的方差缩减技术之一 是用一个常数 $beta$（称为#strong[基线]）平移函数 $g$，得到 $ nabla E \( bold(theta) \) = bb(E)_(Y tilde.op p_(bold(theta))) \[ \( g \( Y \) - beta \) nabla_(bold(theta)) log p_(bold(theta)) \( Y \) \] . $ 这仍然是 $nabla E \( bold(theta) \)$ 的有效估计器的原因在于， 对任何有效的分布 $p_(bold(theta))$， $ bb(E)_(Y tilde.op p_(bold(theta))) \[ nabla_(bold(theta)) log p_(bold(theta)) \( Y \) \] & = bb(E)_(Y tilde.op p_(bold(theta))) [frac(nabla_(bold(theta)) p_(bold(theta)) \( Y \), p_(bold(theta)) \( Y \))]\
 & = nabla_(bold(theta)) bb(E)_(Y tilde.op p_(bold(theta))) \[ "𝟏" \]\
 & = nabla_(bold(theta)) "𝟏"\
 & = upright(bold(0)) . $ 基线 $beta$ 通常被设为函数 $g$ 过去取值的滑动平均，尽管这既不是最优的，也不能保证降低方差 @mohamed_2020。

#heading(level: 4, numbering: none)[REINFORCE 留一法（RLOO）]
<reinforce-留一法rloo>
降低方差的一种简单方法是 REINFORCE 留一法（RLOO） @kool2019buy@ahmadian2024back。其关键思想是从 $p_(bold(theta))$ 中抽取多个 独立样本 $Y_1 \, dots.h \, Y_N$，并对每个样本 $Y_i$，使用其余样本 $\( Y_j \)_(j eq.not i)$ 作为基线。RLOO 梯度估计器定义为 $ hat(Gamma)_N \( bold(theta) \) colon.eq 1 / N sum_(i = 1)^N #scale(x: 120%, y: 120%)[\(] g \( Y_i \) - frac(1, N - 1) sum_(j eq.not i) g \( Y_j \) #scale(x: 120%, y: 120%)[\)] nabla_(bold(theta)) log p_(bold(theta)) \( Y_i \) . $ 这是一个无偏估计器，即 $ nabla E \( bold(theta) \) = bb(E) \[ hat(Gamma)_N \( bold(theta) \) \] \, $ 其中期望是对 $Y_1 \, dots.h \, Y_N$ 取的。这源于当 $i eq.not j$ 时 $Y_i \, Y_j$ 的独立性，使得 $bb(E) \[ g \( Y_j \) nabla_(bold(theta)) log p_(bold(theta)) \( Y_i \) \] = bb(E) \[ g \( Y_j \) \] bb(E) \[ nabla_(bold(theta)) log p_(bold(theta)) \( Y_i \) \] = 0$，因为由 Bartlett 第一恒等式~#link(<grad_est:eq:bartlett_first>)[(12.2)] 有 $bb(E) \[ nabla_(bold(theta)) log p_(bold(theta)) \( Y_i \) \] = 0$。

可以验证，该估计器也可以等价地改写为 $ hat(Gamma)_N \( bold(theta) \) = frac(1, N - 1) sum_(i = 1)^N #scale(x: 120%, y: 120%)[\(] g \( Y_i \) - 1 / N sum_(j = 1)^N g \( Y_j \) #scale(x: 120%, y: 120%)[\)] nabla_(bold(theta)) log p_(bold(theta)) \( Y_i \) . $ 这种形式在实现上稍微更方便一些，因为我们可以把 $beta colon.eq 1 / N sum_(j = 1)^N g \( Y_j \)$ 作为跨样本共享的基线。

#heading(level: 4, numbering: none)[控制变量]
<控制变量>
另一种通用技术是#strong[控制变量]（control variates）。 我们把函数 $h : bb(R)^M arrow.r bb(R)$ 在分布 $p_(bold(theta))$ 下的期望记为 $ H \( bold(theta) \) colon.eq bb(E)_(Y tilde.op p_(bold(theta))) \[ h \( Y \) \] . $ 假设 $H \( bold(theta) \)$ 及其梯度 $nabla H \( bold(theta) \)$ 具有已知的闭式解。 那么，对任意 $gamma gt.eq 0$，显然有 $ E \( bold(theta) \) & = bb(E)_(Y tilde.op p_(bold(theta))) \[ g \( Y \) \]\
 & = bb(E)_(Y tilde.op p_(bold(theta))) \[ g \( Y \) - gamma \( h \( Y \) - H \( bold(theta) \) \) \]\
 & = bb(E)_(Y tilde.op p_(bold(theta))) \[ g \( Y \) - gamma h \( Y \) \] + gamma H \( bold(theta) \) $ 因此 $ nabla E \( bold(theta) \) & = nabla_(bold(theta)) bb(E)_(Y tilde.op p_(bold(theta))) \[ g \( Y \) - gamma h \( Y \) \] + gamma nabla H \( bold(theta) \) . $ 应用得分函数估计器，我们便得到 $ nabla E \( bold(theta) \) = bb(E)_(Y tilde.op p_(bold(theta))) \[ \( g \( Y \) - gamma h \( Y \) \) nabla_(bold(theta)) log p_(bold(theta)) \( Y \) \] + gamma nabla H \( bold(theta) \) . $ 函数 $h$ 的例子包括 $f$ 的一个上界或 $f$ 的二阶泰勒展开，前提是这些近似比 $f$ 更容易积分 @mohamed_2020。

=== 向量值函数
<向量值函数>
将得分函数估计器扩展到向量值函数是很直接的。

#thmbox("命题", "12.2")[
#strong[向量值函数的得分函数估计器]#h(0.5em) 给定 $cal(Y)$ 上的一族分布 $p_(bold(theta))$，对 $theta in Theta$，定义 $ E \( bold(theta) \) colon.eq bb(E)_(Y tilde.op p_(bold(theta))) \[ g \( Y \) \] = integral_(cal(Y)) p_(bold(theta)) \( bold(y) \) g \( bold(y) \) d bold(y) \, $ 其中 $Y in cal(Y)$， $g : cal(Y) arrow.r cal(G)$。 $E$ 在 $bold(theta) in Theta$ 处沿 $bold(v) in Theta$ 的雅可比-向量积（JVP）为 $ partial E \( bold(theta) \) bold(v) = bb(E)_(Y tilde.op p_(bold(theta))) \[ chevron.l nabla_(bold(theta)) log p_(bold(theta)) \( Y \) \, bold(v) chevron.r g \( Y \) \] in cal(G) $ 而 $E$ 在 $bold(theta) in Theta$ 处沿 $bold(u) in cal(G)$ 的向量-雅可比积（VJP）为 $ partial E \( bold(theta) \)^(*) bold(u) = bb(E)_(Y tilde.op p_(bold(theta))) \[ nabla_(bold(theta)) log p_(bold(theta)) \( Y \) chevron.l bold(u) \, g \( Y \) chevron.r \] in Theta . $ 于是，$E$ 在 $bold(theta) in Theta$ 处的雅可比矩阵可以写为 $ bold(partial) E \( bold(theta) \) = bb(E)_(Y tilde.op p_(bold(theta))) \[ g \( Y \) times.o nabla_(bold(theta)) log p_(bold(theta)) \( Y \) \] \, $ 其中 $times.o$ 表示外积。
] <grad_est:prop:jvp_sfe>
#block[
#strong[证明.] $E$ 在 $bold(theta) in Theta$ 处沿 $bold(u) in cal(G)$ 的向量-雅可比积（VJP）等价于计算标量函数 $ chevron.l E \( bold(theta) \) \, bold(u) chevron.r = bb(E)_(Y tilde.op p_(bold(theta))) \[ chevron.l g \( Y \) \, bold(u) chevron.r \] $ 的梯度。对被积的标量值函数 $chevron.l g \( Y \) \, bold(u) chevron.r$ 使用得分函数估计器，即得到该向量-雅可比积（VJP）的表达式。该 JVP 作为该 VJP 的伴随算子得到，雅可比矩阵也随之得出。~◻

]
#heading(level: 4, numbering: none)[同时对分布和函数求微分]
<同时对分布和函数求微分>
如果 $bold(theta)$ 现在同时影响分布和函数， $ E \( bold(theta) \) colon.eq bb(E)_(Y tilde.op p_(bold(theta))) \[ g \( Y \, bold(theta) \) \] \, $ 那么我们得到 $ partial E \( bold(theta) \) = bb(E)_(Y tilde.op p_(bold(theta))) \[ g \( Y \, bold(theta) \) times.o nabla_(bold(theta)) log p_(bold(theta)) \( Y \) \] + bb(E)_(Y tilde.op p_(bold(theta))) \[ partial_(bold(theta)) g \( Y \, bold(theta) \) \] . $

=== 二阶导数
<二阶导数>
将上一小节用于 $g \( bold(y) \, bold(theta) \) = g \( bold(y) \) nabla_(bold(theta)) log p_(bold(theta)) \( bold(theta) \)$， 我们便可以容易地得到海森矩阵的一个估计器。

#thmbox("命题", "12.3")[
#strong[海森矩阵的得分函数估计器]#h(0.5em) 定义标量值函数 $E \( bold(theta) \) colon.eq bb(E)_(Y tilde.op p_(bold(theta))) \[ g \( Y \) \]$。 那么， $ nabla^2 E \( bold(theta) \) = & bb(E)_(Y tilde.op p_(bold(theta))) \[ g \( Y \) nabla_(bold(theta)) log p_(bold(theta)) \( Y \) times.o nabla_(bold(theta)) log p_(bold(theta)) \( Y \) \] +\
 & bb(E)_(Y tilde.op p_(bold(theta))) \[ g \( Y \) nabla_(bold(theta))^2 log p_(bold(theta)) \( Y \) \] . $
] <grad_est:prop:sfe_hessian>
这也可以利用二阶对数导数 $ nabla_(bold(theta))^2 log p_(bold(theta)) \( bold(y) \) = frac(1, p_(bold(theta)) \( bold(y) \)) nabla_(bold(theta))^2 p_(bold(theta)) \( bold(y) \) - frac(1, p_(bold(theta)) \( bold(y) \)^2) nabla_(bold(theta)) p_(bold(theta)) \( bold(y) \) times.o nabla_(bold(theta)) p_(bold(theta)) \( bold(y) \) $ 推导出来，从而 $ nabla_(bold(theta))^2 p_(bold(theta)) \( bold(y) \) = p_(bold(theta)) \( bold(y) \) [nabla_(bold(theta))^2 log p_(bold(theta)) \( bold(y) \) + nabla_(bold(theta)) log p_(bold(theta)) \( bold(y) \) times.o nabla_(bold(theta)) log p_(bold(theta)) \( bold(y) \)] . $

#heading(level: 4, numbering: none)[与 Bartlett 恒等式的联系]
<与-bartlett-恒等式的联系>
Bartlett 恒等式是关于得分函数（对数似然函数的梯度）的矩的表达式。使用 #link(<grad_est:prop:sfe>)[命题 12.1]，取 $g \( bold(y) \) = 1$ 以及 $integral_(cal(Y)) p_(bold(theta)) \( bold(y) \) d bold(y) = 1$，我们得到

#eqblock("(12.2)", $ bb(E)_(Y tilde.op p_(bold(theta))) \[ nabla_(bold(theta)) log p_(bold(theta)) \( Y \) \] = upright(bold(0)) \, $) <grad_est:eq:bartlett_first>

这被称为 Bartlett 第一恒等式。类似地，使用 #link(<grad_est:prop:sfe_hessian>)[命题 12.3]，我们得到

#eqblock("(12.3)", $  & bb(E)_(Y tilde.op p_(bold(theta))) \[ nabla_(bold(theta))^2 log p_(bold(theta)) \( Y \) \] + bb(E)_(Y tilde.op p_(bold(theta))) \[ nabla_(bold(theta)) log p_(bold(theta)) \( Y \) times.o nabla_(bold(theta)) log p_(bold(theta)) \( Y \) \]\
= & bb(E)_(Y tilde.op p_(bold(theta))) \[ nabla_(bold(theta))^2 log p_(bold(theta)) \( Y \) \] + upright(c o v) \[ log p_(bold(theta)) \( Y \) \]\
= & upright(bold(0)) \, $) <grad_est:eq:bartlett_second>

这被称为 Bartlett 第二恒等式。

=== 对自动微分友好的实现
<对自动微分友好的实现>
到目前为止，我们推导了一阶和二阶导数的得分函数估计器的表达式。 从用户的角度来看，与其手动实现这些表达式，不如直接对某个函数调用自动微分并恢复得分函数估计器的正确表达式，这样会更方便。 这可以通过所谓的 #strong[magicbox 算子]来实现 @foerster2018dice。该算子定义为 $ cal(M) \( tau \) colon.eq exp \( tau - cal(S) \( tau \) \) \, $ 其中 $cal(S)$ 是#strong[停止梯度]（stop gradient）算子。

在程序求值期间，停止梯度算子的作用相当于恒等映射。而在自动微分期间，即在前向或反向模式自动微分期间，该算子会阻断任何导数的流动。换言之，尽管它求值时表现为恒等映射，但其雅可比矩阵在任何输入上都为零。这样的算子在数学上并不存在，但可以在自动微分框架中通过#strong[自定义求导规则]来定义。因此，涉及 $cal(S)$ 的程序的求值与求导，应首先依据自动微分框架及其自定义规则来理解。

回到 magicbox 算子，在自动微分框架下，对任意 $tau in cal(R)$，其求值及其导数为 $ cal(M) \( tau \) & = exp \( tau - tau \) = 1\
cal(M)' \( tau \) & = \( tau - cal(S) \( tau \) \)' cal(M) \( tau \) = 1 dot.op 1 = 1\
cal(M)'' \( tau \) & = dots.h = 1 $ 当我们把 magicbox 算子与另一个函数复合时，"魔法"就出现了。考虑一个（二阶）可微函数 $f : bb(R)^M arrow.r bb(R)$。我们有 $ \( cal(M) compose f \) \( bold(theta) \) & = 1\
nabla \( cal(M) compose f \) \( bold(theta) \) & = cal(M)' \( f \( bold(theta) \) \) nabla f \( bold(theta) \) = nabla f \( bold(theta) \)\
nabla^2 \( cal(M) compose f \) \( bold(theta) \) & = cal(M)'' \( f \( bold(theta) \) \) nabla f \( bold(theta) \) times.o nabla f \( bold(theta) \) + cal(M)' \( f \( bold(theta) \) \) nabla^2 f \( bold(theta) \)\
 & = nabla f \( bold(theta) \) times.o nabla f \( bold(theta) \) + nabla^2 f \( bold(theta) \) . $ 设 $Y$ 是从 $p_(bold(theta))$ 采样得到的一个样本，并定义 $f \( bold(theta) \) colon.eq log p_(bold(theta)) \( Y \)$。那么， $ \( cal(M) compose f \) \( bold(theta) \) & = 1\
nabla \( cal(M) compose f \) \( bold(theta) \) & = nabla_(bold(theta)) log p_(bold(theta)) \( Y \)\
nabla^2 \( cal(M) compose f \) \( bold(theta) \) & = nabla_(bold(theta)) log p_(bold(theta)) \( Y \) times.o nabla_(bold(theta)) log p_(bold(theta)) \( Y \) + nabla_(bold(theta))^2 log p_(bold(theta)) \( Y \) \, $ 这正确地恢复了 #link(<grad_est:prop:sfe>)[命题 12.1] 中一阶导数的表达式以及 #link(<grad_est:prop:sfe_hessian>)[命题 12.3] 中二阶导数的表达式。让我们定义函数 $ E \( bold(theta) \) & colon.eq bb(E)_(Y tilde.op p_(bold(theta))) \[ g \( Y \) \]\
macron(E) \( bold(theta) \) & colon.eq bb(E)_(Y tilde.op cal(S) \( p_(bold(theta)) \)) \[ g \( Y \) cal(M) \( log p_(bold(theta)) \( Y \) \) \] . $ 于是，对任意 $bold(theta) in bb(R)^M$，我们都能正确地得到 $ E \( bold(theta) \) & = macron(E) \( bold(theta) \)\
nabla E \( bold(theta) \) & = nabla macron(E) \( bold(theta) \)\
nabla^2 E \( bold(theta) \) & = nabla^2 macron(E) \( bold(theta) \) . $ 关键的好处在于 $macron(E)$ 与自动微分框架兼容，而 $E$ 则不然。 在实践中，我们可以抽取 $N$ 个样本 $Y_1 \, dots.h \, Y_N$（不对采样过程求微分），并定义 $ macron(E)_N \( bold(theta) \) colon.eq 1 / N sum_(i = 1)^N g \( Y_i \) cal(M) \( log p_(bold(theta)) \( Y_i \) \) . $ 由蒙特卡洛估计，我们有 $ E \( bold(theta) \) & = bb(E) \[ macron(E)_N \( bold(theta) \) \]\
nabla E \( bold(theta) \) & = bb(E) \[ nabla macron(E)_N \( bold(theta) \) \]\
nabla^2 E \( bold(theta) \) & = bb(E) \[ nabla^2 macron(E)_N \( bold(theta) \) \] \, $ 其中期望是对 $Y_1 \, dots.h \, Y_N$ 取的。

== 路径梯度估计器与重参数化技巧
<grad_est:sec:pge>
如前所述，计算期望的梯度时，主要困难出现在参数 $bold(theta)$ 在被采样的分布 $p_(bold(theta))$ 中起作用的情况下。 路径梯度估计器（PGE），也称为重参数化技巧，其核心思想是通过#strong[变量替换]，将期望改写为参数从分布转移到函数中的形式。

=== 位置-尺度变换
<grad_est:sec:location_scale_transform>
路径梯度估计器的典型例子是对期望 $ E \( mu \, sigma \) colon.eq bb(E)_(U tilde.op upright(N o r m a l) \( mu \, sigma^2 \)) \[ g \( U \) \] $ 求微分，其中 $g : bb(R) arrow.r bb(R)$ 是一个可微函数。 若令 $Z tilde.op upright(N o r m a l) \( 0 \, 1 \)$， 容易验证 $U = mu + sigma Z$。 因此我们可以写成 $ E \( mu \, sigma \) = bb(E)_(Z tilde.op upright(N o r m a l) \( 0 \, 1 \)) \[ g \( mu + sigma Z \) \] . $ 关键的优势在于，由于参数 $mu$ 和 $sigma$ 从分布转移到了函数中，我们现在只需应用链式法则即可轻松计算导数： $ frac(partial, partial mu) E \( mu \, sigma \) & = bb(E)_(Z tilde.op upright(N o r m a l) \( 0 \, 1 \)) \[ g' \( mu + sigma Z \) \]\
frac(partial, partial sigma) E \( mu \, sigma \) & = bb(E)_(Z tilde.op upright(N o r m a l) \( 0 \, 1 \)) \[ Z dot.op g' \( mu + sigma Z \) \] . $ 变量替换

#eqblock("(12.4)", $ U colon.eq mu + sigma Z $) <grad_est:eq:loc_scale_transform>

称为#strong[位置-尺度变换]。这样的变换不仅对正态分布存在，对#strong[位置-尺度族]分布也存在，即由位置参数 $mu$ 和尺度参数 $sigma > 0$ 参数化的分布，使得 $U$ 所服从的分布与 $Z$ 所服从的分布属于同一族。除正态分布外，位置-尺度族分布的例子还包括 柯西分布、 均匀分布、 logistic 分布、 拉普拉斯分布 以及学生 $t$ 分布。

我们可以轻松地把 $Z$ 的累积分布函数（CDF）和概率密度函数（PDF）与 $U$ 的相互联系起来。

#thmbox("命题", "12.4")[
#strong[位置-尺度族分布的 CDF 与 PDF]#h(0.5em) 设 $F_Z \( z \) colon.eq bb(P) \( Z lt.eq z \)$ 且 $f_Z \( z \) colon.eq F'_Z \( z \)$。 若 $U colon.eq mu + sigma Z$，则 $ F_Z \( z \) & = F_U \( mu + sigma z \) arrow.l.r.double F_U \( u \) = F_Z (frac(u - mu, sigma))\
f_Z \( z \) & = sigma f_U \( mu + sigma z \) arrow.l.r.double f_U \( u \) = 1 / sigma f_Z (frac(u - mu, sigma)) . $
] <grad_est:prop:cdf_pdf_location_scale>
#block[
#strong[证明.] 我们有 $ F_Z \( z \) & = bb(P) \( Z lt.eq z \)\
 & = bb(P) (frac(U - mu, sigma) lt.eq z)\
 & = bb(P) \( U lt.eq mu + sigma z \)\
 & = F_U \( mu + sigma z \) $ 并且通过对 $F_Z \( z \)$ 求微分即可得到 $f_Z \( z \)$。~◻

]
=== 可微变换
<可微变换>
我们可以把路径梯度估计器（PGE）的思想推广到任意变量替换 $ U colon.eq T \( Z \, bold(theta) \) \, $ 其中 $T : bb(R)^M times bb(R)^Q arrow.r bb(R)^M$ 是一个可微变换。 例如，若把 $mu$ 和 $sigma$ 合并为 $bold(theta) colon.eq \( mu \, sigma \)$， 则位置-尺度变换可以写成 $ U = T \( Z \, bold(theta) \) = mu + sigma Z . $ 我们可以对任意这样的可微变换 $T$ 导出路径梯度估计器。

#thmbox("命题", "12.5")[
#strong[路径梯度估计器]#h(0.5em) 让我们定义 $ E \( bold(theta) \) colon.eq bb(E)_(U tilde.op p_(bold(theta))) \[ g \( U \) \] \, $ 其中 $U in cal(U) subset.eq bb(R)^M$ 且 $g : bb(R)^M arrow.r bb(R)$ 是可微的。 假设存在一个可微变换 $T : bb(R)^M times bb(R)^Q arrow.r bb(R)^M$，使得 若 $Z tilde.op p$（其中 $p$ 不依赖于 $bold(theta)$） 且 $U colon.eq T \( Z \, bold(theta) \)$， 则 $U tilde.op p_(bold(theta))$。 那么，我们有 $ E \( bold(theta) \) = bb(E)_(Z tilde.op p) \[ h \( Z \, bold(theta) \) \] = bb(E)_(Z tilde.op p) \[ g \( T \( Z \, bold(theta) \) \) \] \, $ 其中 $h \( bold(z) \, bold(theta) \) colon.eq g \( T \( bold(z) \, bold(theta) \) \)$。 这意味着 $ nabla E \( bold(theta) \) & = bb(E)_(Z tilde.op p) \[ nabla_2 h \( Z \, bold(theta) \) \]\
 & = bb(E)_(Z tilde.op p) \[ partial_2 T \( Z \, bold(theta) \)^(*) nabla g \( T \( Z \, bold(theta) \) \) \] . $
] <grad_est:prop:pge>
路径梯度估计器（又称重参数化技巧） 给出了 $nabla E \( bold(theta) \)$ 的一个#strong[无偏估计器]。 然而它有两个关键缺点。第一，它假设 $g$ 是#strong[可微的]（几乎处处），而这并不总是成立。第二，它假设 $g$ 在 $bb(R)^M$ 上有良好定义，而不是仅在 $cal(U)$ 上，这对某些离散损失函数可能成问题，例如 0-1 损失函数或排序损失函数。

作为可微变换的一个例子，在机器学习中，我们可以采样高斯噪声 $Z$，并让它通过一个带参数 $bold(w)$ 的神经网络来生成图像 $X colon.eq T \( Z \, bold(w) \)$。在统计学中，许多分布通过可微变换相互关联，如下文所述。

#thmbox("例", "12.3")[
#strong[统计学中的一些可微变换]#h(0.5em) 下面我们给出一个非穷尽的可微变换示例列表。

- 若 $X tilde.op upright(N o r m a l) \( mu \, sigma^2 \)$， 则 $exp \( X \) tilde.op upright(L o g n o r m a l) \( mu \, sigma^2 \)$。

- 若 $U tilde.op upright(U n i f o r m) \( 0 \, 1 \)$， 则 $- log \( U \) \/ lambda tilde.op upright(E x p o n e n t i a l) \( lambda \)$。

- 若 $X_1 \, dots.h \, X_N tilde.op upright(E x p o n e n t i a l) \( lambda \)$（独立同分布）， 则 $sum_(i = 1)^N X_i tilde.op upright(G a m m a) \( N \, lambda \)$。

- 若 $X_i tilde.op upright(G a m m a) \( alpha_i \, theta \)$，其中 $i in \[ K \]$， 则 $(frac(X_1, sum_(i = 1)^K X_i) \, dots.h \, frac(X_K, sum_(i = 1)^K X_i)) tilde.op upright(D i r i c h l e t) \( alpha_1 \, dots.h \, alpha_K \)$。
]
=== 逆变换
<grad_est:sec:its>
逆变换方法可用于从概率分布中采样，前提是能够访问其对应的#strong[分位数函数]。回顾一下，与随机变量 $Y$ 相关联的累积分布函数（CDF）是函数 $F_Y : bb(R) arrow.r \[ 0 \, 1 \]$，其定义为 $ F_Y \( y \) colon.eq bb(P) \( Y lt.eq y \) . $ 分位数函数则是函数 $Q_Y : \[ 0 \, 1 \] arrow.r bb(R)$，满足当 $pi = F_Y \( y \)$ 时 $Q_Y \( pi \) = y$。假设 $F_Y$ 连续且严格递增，则 $Q_Y$ 就是#strong[逆 CDF]， $ Q_Y \( pi \) = F_Y^(- 1) \( pi \) . $ 在 CDF 不严格递增的一般情形下，分位数函数通常定义为 $ Q_Y \( pi \) colon.eq inf { y in bb(R) : pi lt.eq F_Y \( y \) } . $ 给定与分布 $p$ 相关联的分位数函数 $Q_Y \( pi \)$， 逆变换采样使我们能够从 $p$ 中采样：先从#strong[均匀分布]中抽取一个样本， 然后让该样本通过分位数函数。

#thmbox("命题", "12.6")[
#strong[逆变换采样]#h(0.5em) 设 $Y tilde.op p$， \
其中 $p$ 是分位数函数为 $Q_Y$ 的分布。若 $U tilde.op upright("Uniform") \( 0 \, 1 \)$，则 $Q_Y \( U \) tilde.op p$。
]
#block[
#strong[证明.] 若 $pi lt.eq F_Y \( t \)$，则由 $Q_Y$ 的定义可知 $Q_Y \( pi \) lt.eq t$。若 $pi gt.eq F_Y \( t \)$，则由 $Q_Y$ 的定义可知 $F_Y \( Q_Y \( pi \) \) gt.eq pi$，于是 $F_Y \( Q_Y \( pi \) \) gt.eq F_Y \( t \)$；又由于 CDF 总是非减的，故 $Q_Y \( pi \) gt.eq t$。因此我们有 $Q_Y \( pi \) lt.eq t arrow.l.r.double pi lt.eq F_Y \( t \)$，从而 $ bb(P) \( Q_Y \( U \) lt.eq t \) & = bb(P) \( U lt.eq F_Y \( t \) \)\
 & = F_Y \( t \) . $ $Q_Y \( U \)$ 与 $Y$ 的 CDF 相同，因此它们具有相同的分布。~◻

]
如果分位数函数是可微的，我们便可以将其作为#strong[重参数化技巧]中的#strong[变换]来使用。事实上，若 $Y tilde.op p_(bold(theta))$，其中 $p_(bold(theta))$ 是带参数 $bold(theta)$ 且分位数函数为 $Q_Y \( pi \, bold(theta) \)$ 的分布， 则我们有 $ E \( bold(theta) \) = bb(E)_(Y tilde.op p_(bold(theta))) \[ g \( Y \) \] = bb(E)_(pi tilde.op upright("Uniform") \( 0 \, 1 \)) \[ g \( Q_Y \( pi \, bold(theta) \) \) \] $ 因此，由重参数化技巧（#link(<grad_est:prop:pge>)[命题 12.5]）， $ nabla E \( bold(theta) \) = bb(E)_(pi tilde.op upright("Uniform") \( 0 \, 1 \)) \[ partial_2 Q_Y \( pi \, bold(theta) \)^(*) nabla g \( Q_Y \( pi \, bold(theta) \) \) \] . $

#thmbox("例", "12.4")[
#strong[分位数函数示例]#h(0.5em) 若 \
$Y tilde.op upright("Exponential") \( lambda \)$， 则 $Y$ 的 CDF 为 $pi = F_Y \( y \) = 1 - exp \( - lambda y \)$（$y gt.eq 0$）， 因此分位数函数为 $Q_Y \( pi \, lambda \) = - frac(log \( 1 - pi \), lambda)$。 若 $Y tilde.op upright("Normal") \( mu \, sigma^2 \)$， 则 CDF 为 $F_Y \( y \) = 1 / 2 [1 + upright("erf") (frac(y - mu, sigma sqrt(2)))]$，分位数函数为 $Q_Y \( pi \, bold(theta) \) = mu + sigma sqrt(2) dot.op upright(e r f)^(- 1) \( 2 pi - 1 \)$， 其中 $bold(theta) = \( mu \, sigma \)$。这因此定义了#link(<grad_est:eq:loc_scale_transform>)[式 (12.4)]中位置-尺度变换的一种替代变换。
]
注意，在上面的例子中，误差函数 $upright(e r f)$ 及其逆函数没有解析表达式，但自动微分软件包通常提供计算它们并对其求微分的数值例程。尽管如此，逆变换的一个缺点是它确实需要访问分位数函数（的近似）及其导数，而对于复杂的分布这可能很困难。

=== 推前算子
<grad_est:sec:push_forward>
#heading(level: 4, numbering: none)[推前分布]
<推前分布>
到目前为止我们看到，重参数化技巧基于变量替换，以便对分布的参数求期望的微分。 在本节中， 我们利用推前分布进一步将该方法形式化。

#thmbox("定义", "12.1")[
#strong[推前分布]#h(0.5em) 设 $Z tilde.op p$，其中 $p$ 是 $cal(Z)$ 上的分布。 给定连续映射 $T : cal(Z) arrow.r cal(U)$， $p$ 经过 $T$ 的推前分布是分布 $q$，$U colon.eq T \( Z \) in cal(U)$ 依其分布， 即 $U tilde.op q$。
]
尽管上面没有明说，变换 $T$ 可以依赖于某些可学习的参数，例如当 $T$ 是神经网络时。直观地说，推前分布是通过移动 $p$ 的支撑集中所有点的位置而得到的。下面我们给出几个例子。

- #link(<grad_est:sec:its>)[第 12.4.3 小节]中研究的逆变换采样可以看作是通过 $T = Q$ 对均匀分布做推前，其中 $Q$ 是分位数函数。

- #link(<pert:sec:gumbel_trick>)[第 15.5 节]中研究的 Gumbel 技巧可以看作是通过 $T = upright(a r g m a x)$（一个不连续函数）对 Gumbel 噪声做推前。

- Gumbel 噪声本身可以通过 $T = - log \( - log \( dot.op \) \)$ 对均匀分布做推前得到（#link(<pert:rem:gumbel_noise>)[注 15.4]）。

- 在生成式建模的设定中，如前所述， 我们使用通过参数化变换 $X = T \( Z \, bold(w) \)$（称为生成器，通常是神经网络）对高斯噪声做推前。

- 可以通过采样后投影来定义（稀疏）概率向量上的分布 @farinhas2021sparse。

推前分布 $q$ 的一个关键方面是它可以被#strong[隐式]定义，也就是说我们不一定需要知道相应 PDF 的显式形式。事实上，只要从 $p$ 中采样容易，从 $q$ 中#strong[采样]也很容易： $ U tilde.op q arrow.l.r.double Z tilde.op p \, U & colon.eq T \( Z \) . $ 这正是推前分布在#strong[生成式建模]中的用处。此外，若 $p$ 具有相应的 PDF $p_Z$，即使我们不知道 $q$ 的 PDF 的显式形式，我们也可以计算函数 $f$ 关于 $q$ 的期望： $ bb(E)_(U tilde.op q) \[ f \( U \) \] = bb(E)_(Z tilde.op p) \[ f \( T \( Z \) \) \] = integral_(cal(Z)) f \( T \( bold(z) \) \) p_Z \( bold(z) \) d bold(z) \, $

#heading(level: 4, numbering: none)[推前测度]
<推前测度>
更一般地，我们可以用测度的语言定义推前的概念。记 $cal(M) \( cal(Z) \)$ 为集合 $cal(Z)$ 上测度的集合。一个具有密度 $d alpha \( bold(z) \) colon.eq p_Z \( bold(z) \) d bold(z)$ 的#strong[测度] $alpha in cal(M) \( cal(Z) \)$ 可以与函数 $f$ 作如下积分： $ integral_(cal(Z)) f \( bold(z) \) d alpha \( bold(z) \) = integral_(cal(Z)) f \( bold(z) \) p_Z \( bold(z) \) d bold(z) . $ 如果一个测度 $alpha$ 是正的且满足 $alpha \( cal(Z) \) = integral_(cal(Z)) d alpha \( bold(z) \) = integral_(cal(Z)) p_Z \( bold(z) \) d bold(z) = 1$，则称其为概率测度。简明的介绍可参见 #cite(<peyre_2019>, form: "prose", supplement: [第 2 章])。

#thmbox("定义", "12.2")[
#strong[推前算子与推前测度]#h(0.5em) 给定连续映射 $T : cal(Z) arrow.r cal(U)$ 以及某个测度 $alpha in cal(M) \( cal(Z) \)$， 推前测度 $beta = T_sharp alpha in cal(M) \( cal(U) \)$ 满足：对所有连续函数 $f in cal(C) \( cal(U) \)$， $ integral_(cal(U)) f \( bold(u) \) d beta \( bold(u) \) = integral_(cal(Z)) f \( T \( bold(z) \) \) d alpha \( bold(z) \) . $ 等价地，对任意可测集 $cal(A) subset cal(U)$，我们有 $ beta \( cal(A) \) = alpha \( { bold(z) in cal(Z) : T \( bold(z) \) in cal(A) } \) = alpha \( T^(- 1) \( cal(A) \) \) \, $ 其中 $T^(- 1) \( cal(A) \) = { bold(z) in cal(Z) : T \( bold(z) \) in cal(A) }$。
]
重要的是，推前算子保持正性与总质量，因此若 $alpha$ 是概率测度，则 $T_sharp alpha$ 也是概率测度。 因此，概率测度的推前定义了一个推前分布（因为分布可以由概率测度参数化）。

=== 变量替换定理
<grad_est:sec:change_of_var_theorem>
我们看到，与变量 $U$ 相关联的推前分布是通过变换 $U colon.eq T \( Z \)$ 隐式定义的，并且只要容易对 $Z$ 采样，就容易从该推前分布采样。然而，在某些应用中（例如密度估计），我们可能想知道与 $U$ 相关联的概率密度函数（PDF）。 假设变换 $T$ 是可逆的， 我们有 $Z = T^(- 1) \( U \)$，因此 对 $cal(A) subset.eq cal(U)$，有 $ bb(P) \( U in cal(A) \) = bb(P) \( Z in T^(- 1) \( cal(A) \) \) = integral_(T^(- 1) \( cal(A) \)) p_Z \( bold(z) \) d bold(z) . $ 利用多元微积分中的#strong[变量替换定理]，假设 $T^(- 1)$ 可得，我们可以给出推前分布 PDF 的显式公式，例如参见~@schwartz1954formula@taylor2002differential。

#thmbox("命题", "12.7")[
#strong[推前分布的 PDF]#h(0.5em) 设 \
$Z tilde.op p$，其中 $p$ 是 $cal(Z)$ 上的分布，其 PDF 为 $p_Z$。 给定一个#strong[微分同胚] $T : cal(Z) arrow.r cal(U)$（即可逆且可微的映射）， $p$ 经过 $T$ 的推前分布是分布 $q$， 使得 $U colon.eq T \( Z \) tilde.op q$，且其 PDF 为 $ q_U \( bold(u) \) = \| det \( partial T^(- 1) \( bold(u) \) \) \| p_Z \( T^(- 1) \( bold(u) \) \) \, $ 其中 $partial T^(- 1) \( bold(u) \)$ 是 $T^(- 1) : cal(U) arrow.r cal(Z)$ 的雅可比矩阵。
]
利用该公式，我们得到 $ bb(P) \( U in cal(A) \) & = integral_(cal(A)) p_U \( bold(u) \) d bold(u)\
 & = integral_(cal(A)) \| det \( partial T^(- 1) \( bold(u) \) \) \| p_Z \( T^(- 1) \( bold(u) \) \) d bold(u) . $ 再利用反函数定理（#link(<implicit:thm:inv_diff>)[定理 11.7]），我们有 $ partial T^(- 1) \( bold(u) \) = \( partial T \( T^(- 1) \( bold(u) \) \) \)^(- 1) \, $ 其假设是 $T \( bold(z) \)$ 连续可微且其雅可比矩阵 $partial T \( bold(z) \)$ 可逆。 #strong[归一化流]是经过设计的参数化变换 $T$，使得 $T^(- 1)$ 及其雅可比矩阵 $partial T^(- 1)$ 容易计算； 综述可参见例如 #cite(<kobyzev2019normalizing>, form: "prose")@papamakarios_2021。

== 随机程序
<随机程序>
随机程序是包含某种随机性的程序。因此，在随机程序中，最终输出以及中间变量都可能是随机变量。换言之，随机程序在程序输出以及执行轨迹上诱导出一个概率分布。

=== 随机计算图
<随机计算图>
随机程序可以表示为随机计算图，这一概念最初由 #cite(<schulman2015gradient>, form: "prose") 提出。 与该工作不同，我们的阐述显式支持两类中间操作：从#strong[条件分布]采样或对#strong[函数]求值。这些操作可以产生#strong[确定性]变量或#strong[随机]变量。

#heading(level: 4, numbering: none)[函数节点与分布节点]
<函数节点与分布节点>
形式上，我们将随机计算图定义为有向无环图 $cal(G) = \( cal(V) \, cal(E) \)$，其中 $cal(V) = cal(V)_f union cal(V)_p$， $cal(V)_f$ 是函数节点的集合，$cal(V)_p$ 是分布节点的集合。与 #link(<neural_nets:sec:comput_graphs>)[第 4.1.3 小节] 中回顾的计算图类似， 我们将节点编号为 $cal(V) = { 0 \, 1 \, dots.h \, K }$。 节点 $0$ 对应于输入 $bold(s)_0 in cal(S)_0$，我们假设它是确定性的。 它是我们希望对其求微分的变量。 节点 $K$ 对应于程序输出 $S_K in cal(S)_K$，我们假设它是一个随机变量。 节点 $k in { 1 \, dots.h \, K }$ 要么是#strong[函数节点] $k in cal(V)_f$，具有关联的函数 $f_k$， 要么是#strong[分布节点] $k in cal(V)_p$，具有关联的条件分布 $p_k$。 随机程序至少有一个分布节点，即随机性的来源。否则，它就是确定性程序。 与计算图一样，边集 $cal(E)$ 用于 表示节点之间的依赖关系。 我们将节点 $k$ 的父节点记为 $"pa" \( k \)$。

#heading(level: 4, numbering: none)[确定性变量与随机变量]
<确定性变量与随机变量>
我们区分两类中间变量： #strong[确定性]变量 $bold(s)_k$ 和#strong[随机]变量 $S_k$。 因此，分布 $p_k$ 或函数 $f_k$ 可以接收这两类变量作为#strong[条件]或#strong[输入]。 于是，将 $"pa" \( k \)$ 拆分为 $"pa" \( k \) = "determ" \( k \) union "random" \( k \)$ 会很方便， 其中我们定义了#strong[确定性父节点] $"determ" \( k \) colon.eq { i_1 \, dots.h \, i_(p_k) }$ 和#strong[随机父节点] $"random" \( k \) colon.eq { j_1 \, dots.h \, j_(q_k) }$。 因此， $bold(s)_(i_1) \, dots.h \, bold(s)_(i_(p_k))$ 是节点 $k$ 的确定性父变量， $S_(j_1) \, dots.h \, S_(j_(q_k))$ 是节点 $k$ 的随机父变量。

#heading(level: 4, numbering: none)[执行随机程序]
<执行随机程序>
我们假设节点 $0 \, 1 \, dots.h \, K$ 按拓扑序排列（若非如此，则需要执行拓扑排序）。 给定父变量 $bold(s)_(i_1) \, dots.h \, bold(s)_(i_(p_k))$ 和 $S_(j_1) \, dots.h \, S_(j_(q_k))$， 节点 $k in { 1 \, dots.h \, K }$ 按如下方式产生输出。

- 若 $k in cal(V)_p$（分布节点），则输出为 $  & S_k tilde.op p_k \( dot.op divides bold(s)_("determ" \( k \)) \, S_("random" \( k \)) \)\
  arrow.l.r.double & S_k tilde.op p_k \( dot.op divides bold(s)_(i_1) \, dots.h \, bold(s)_(i_(p_k)) \, S_(j_1) \, dots.h \, S_(j_(q_k)) \) $ 注意，严格来说 $p_k$ 是 $S_k$ 在其父节点条件下的分布，而不是 $S_k$ 的分布。 因此，原则上我们应写作 $S_k divides bold(s)_("determ" \( k \)) \, S_("random" \( k \)) tilde.op p_k \( dot.op divides bold(s)_("determ" \( k \)) \, S_("random" \( k \)) \)$。 为简洁起见，并与函数节点保持对称，我们避免使用这种记号。

  与函数节点不同，分布节点可以没有父节点。 也就是说，若 $k in cal(V)_p$，则可能出现 $"pa" \( k \) = nothing$。 一个典型的例子是无参数的噪声分布。

- 若 $k in cal(V)_f$（函数节点），则输出一般为 $ S_k & colon.eq f_k \( bold(s)_("determ" \( k \)) \, S_("random" \( k \)) \)\
   & colon.eq f_k \( bold(s)_(i_1) \, dots.h \, bold(s)_(i_(p_k)) \, S_(j_1) \, dots.h \, S_(j_(q_k)) \) $ 而在特殊情形 $q_k = \| "random" \( k \) \| = 0$ 下，输出为 $ bold(s)_k & colon.eq f_k \( bold(s)_("determ" \( k \)) \)\
   & colon.eq f_k \( bold(s)_(i_1) \, dots.h \, bold(s)_(i_(p_k)) \) . $

除非关联的条件分布 $p_k$ 是把全部概率质量集中在单点上的 delta 分布，否则分布节点 $k in cal(V)_p$ 的输出必然是随机变量 $S_k in cal(S)_k$。 对于函数节点 $k in cal(V)_f$，若 $k$ 的父节点中至少有一个产生随机变量，则函数 $f_k$ 的输出是随机变量 $S_k in cal(S)_k$。否则，若 $k$ 的所有父节点都产生确定性变量，则 $f_k$ 的输出是确定性变量 $bold(s)_k in cal(S)_k$。

整个流程总结于#link(<grad_est:algo:execute_sp>)[算法 12.1]。 我们强调 $S_K = f \( bold(s)_0 \) in cal(S)_K$ 是一个随机变量。 因此，一个随机程序（隐式地）在 $S_K$ 上诱导出一个分布，同样也在中间随机变量 $S_k$ 上诱导出分布。 执行该随机程序使我们能够从该分布中抽取样本。

#block(breakable: false, width: 100%, stroke: (bottom: 0.6pt + rgb("#888")), inset: (x: 0.4em, y: 0.6em), above: 1.0em, below: 1.1em)[
#grid(columns: (1.8em, 1fr), column-gutter: 0.7em, row-gutter: 0.42em,
    [], [*算法 12.1* #h(0.8em) 执行一个随机程序],
    grid.hline(stroke: 0.4pt + rgb("#aaa")),
    [], [#pad(left: 0.0em)[#strong[节点：] $1 \, dots.h \, K$ 按拓扑序排列， 其中节点 $k$ 要么是函数 $f_k$，要么是条件分布 $p_k$]],
    [], [#pad(left: 0.0em)[#strong[输入：] 输入 $bold(s)_0 in cal(S)_0$]],
    [1], [#pad(left: 0.0em)[*对于* $k colon.eq 1 \, dots.h \, K$ *执行：*]],
    [2], [#pad(left: 1.25em)[取得 $"pa" \( k \) = "determ" \( k \) union "random" \( k \)$]],
    [3], [#pad(left: 1.25em)[*如果* $k in cal(V)_p$ *则：* #h(0.8em) #text(size: 9pt)[▷ 分布节点]]],
    [4], [#pad(left: 2.5em)[$S_k tilde.op p_k \( dot.op \| bold(s)_("determ" \( k \)) \, S_("random" \( k \)) \)$ #h(0.8em) #text(size: 9pt)[▷ 函数节点]]],
    [5], [#pad(left: 2.5em)[*如果* $\| "random" \( k \) \| eq.not 0$ *则：*]],
    [6], [#pad(left: 3.75em)[$S_k colon.eq f_k \( bold(s)_("determ" \( k \)) \, S_("random" \( k \)) \)$ #h(0.8em) #text(size: 9pt)[▷ 输出是随机变量]]],
    [7], [#pad(left: 3.75em)[$bold(s)_k colon.eq f_k \( bold(s)_("determ" \( k \)) \)$ #h(0.8em) #text(size: 9pt)[▷ 输出是确定性的]]],
    [8], [#pad(left: 0.0em)[#strong[输出：] $f \( bold(s)_0 \) colon.eq S_K in cal(S)_K$]],
)
] <grad_est:algo:execute_sp>

#heading(level: 4, numbering: none)[特殊情形]
<特殊情形>
如果所有节点都是函数节点，我们就恢复了计算图，参见#link(<neural_nets:sec:comput_graphs>)[第 4.1.3 小节]中的回顾。 如果所有节点都是分布节点，我们就恢复了贝叶斯网络，参见#link(<gm:sec:bayesian_net>)[第 10.5 节]中的回顾。

=== 例子
<例子>
我们现在给出几个例子来说明我们的形式化框架。 在下面的图示中我们使用如下图例。

#block[
#box(image("/images/diff_thru_int/fig/stoch_graphs_legend.pdf", width: 70.0%))

]
- 例 1（SFE 估计器）：

  #block[
  #box(image("/images/diff_thru_int/fig/sfe.pdf", width: 45.0%))

  ]
  $ S_1 & tilde.op p_1 \( dot.op divides bold(s)_0 \)\
  S_2 & colon.eq f_2 \( S_1 \)\
  E \( bold(s)_0 \) & colon.eq bb(E) \[ S_2 \]\
  nabla E \( bold(s)_0 \) & = bb(E)_(S_1) \[ f_2 \( S_1 \) nabla_(bold(s)_0) log p_1 \( S_1 divides bold(s)_0 \) \] $

- 例 2（路径估计器）：

  #block[
  #box(image("/images/diff_thru_int/fig/pathwise.pdf", width: 30.0%))

  ]
  $ S_1 & tilde.op p_1\
  S_2 & colon.eq f_2 \( S_1 \, bold(s)_0 \)\
  E \( bold(s)_0 \) & colon.eq bb(E) \[ S_2 \]\
  nabla E \( bold(s)_0 \) & = bb(E)_(S_1) [nabla_(bold(s)_0) f_2 \( S_1 \, bold(s)_0 \)] $

- 例 3（SFE 估计器 + 链式法则）：

  #block[
  #box(image("/images/diff_thru_int/fig/sfe_chain_rule.pdf", width: 70.0%))

  ]
  $ bold(s)_1 & colon.eq f_1 \( bold(s)_0 \)\
  S_2 & tilde.op p_2 \( dot.op divides bold(s)_1 \)\
  S_3 & colon.eq f_3 \( S_2 \)\
  E \( bold(s)_0 \) & colon.eq bb(E) \[ S_3 \]\
  nabla E \( bold(s)_0 \) & = partial f \( bold(s)_0 \)^(*) bb(E)_(S_2) \[ f_3 \( S_2 \) nabla_(bold(s)_1) log p_2 \( S_2 divides bold(s)_1 \) \] $

- 例 4：

  #block[
  #box(image("/images/diff_thru_int/fig/double_sfe.pdf", width: 70.0%))

  ]
  $ bold(s)_1 & colon.eq f_1 \( bold(s)_0 \)\
  bold(s)_2 & colon.eq f_2 \( bold(s)_0 \)\
  S_3 & tilde.op p_3 \( dot.op divides bold(s)_1 \)\
  S_4 & tilde.op p_4 \( dot.op divides bold(s)_2 \, S_3 \)\
  S_5 & colon.eq f_5 \( S_4 \)\
  E \( bold(s)_0 \) & colon.eq bb(E) \[ S_5 \] = bb(E)_(S_3) [bb(E)_(S_4) \[ f_5 \( S_4 \) \]]\
  nabla E \( bold(s)_0 \) & = bb(E)_(S_3) [partial f_1 \( bold(s)_0 \)^(*) nabla_(bold(s)_1) log p \( S_3 divides bold(s)_1 \) bb(E)_(S_4) \[ f_5 \( S_4 \) \]]\
   & quad + bb(E)_(S_3) [bb(E)_(S_4) [partial f_2 \( bold(s)_0 \)^(*) nabla_(bold(s)_2) log p_4 \( S_4 \| bold(s)_2 \, S_3 \) f_5 \( S_4 \)]] $

可以看出，梯度表达式很快就会变得相当复杂，这体现了自动微分在随机计算图中的价值。

=== 无偏梯度估计器
<无偏梯度估计器>
随机程序的输出是一个随机变量 $ S_K colon.eq f \( bold(s)_0 \) . $ 它隐式地定义了一个概率分布 $p \( dot.op \| bold(s)_0 \)$，使得 $S_K tilde.op p \( dot.op \| bold(s)_0 \)$。 执行一次该随机程序就给我们一个来自 $p \( dot.op \| bold(s)_0 \)$ 的i.i.d.~样本。

由于导数是针对确定性变量定义的， 我们需要一种方法把随机变量转换为确定性变量。 一种方法是考虑期望值（另一种方法是考虑众数） $ E \( bold(s)_0 \) colon.eq bb(E) \[ S_K \] = bb(E) \[ f \( bold(s)_0 \) \] in "conv" \( cal(S)_K \) \, $ 其中期望是对 $S_K tilde.op p \( dot.op \| bold(s)_0 \)$ 取的，等价地是对中间随机变量 $S_k$ 取的 $ S_k tilde.op p_k \( dot.op \| bold(s)_("determ" \( k \)) \, S_("random" \( k \)) \) \, $ 其中 $k in cal(V)_p$（分布节点）。 然后我们希望计算 $E \( bold(s)_0 \)$ 的梯度，或更一般地计算其雅可比矩阵。

如果随机计算图中的所有节点都是函数节点，我们可以使用路径估计器，又称重参数化技巧（#link(<grad_est:sec:pge>)[第 12.4 节]），来估计 $E \( bold(s)_0 \)$ 的梯度。这正是 #cite(<kingma_2013>, form: "prose") 和 #cite(<rezende2014stochastic>, form: "prose") 所采用的方法。

如果随机计算图中的所有节点都是分布节点， 我们可以使用 SFE 估计器（#link(<grad_est:sec:sfe>)[第 12.3 节]）。 #cite(<schulman2015gradient>, form: "prose") 提出了一种代理损失，使得对该损失使用自动微分即可借助 SFE 估计器产生期望的无偏梯度。#cite(<foerster2018dice>, form: "prose") 将该方法扩展以支持高阶微分。#cite(<krieken2021storchastic>, form: "prose") 进一步扩展了该方法，支持在每个节点上使用不同的估计器，以及控制变量。

#heading(level: 4, numbering: none)[分布节点与函数节点的相互转换]
<分布节点与函数节点的相互转换>
我们的形式化框架使用两类节点：带有相关条件分布 $p_k$ 的分布节点，以及带有相关函数 $f_k$ 的函数节点。在节点类型之间进行转换通常是可行的。

把分布节点转换为函数节点，正是#link(<grad_est:sec:pge>)[第 12.4 节]中研究的重参数化技巧。 我们可以使用诸如位置-尺度变换或逆变换等变换。

把函数节点转换为分布节点，可以通过对推前分布使用#link(<grad_est:sec:change_of_var_theorem>)[第 12.4.5 小节]中研究的变量替换定理来实现。

由于路径梯度估计器的方差低于得分函数估计器（SFE），因此当 $f_k$ 函数可用时，它是首选方法。分布节点与函数节点之间的相互转换如 #link(<gm:fig:dist_vs_fun>)[图 12.1] 所示。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/diff_thru_int/fig/dist_vs_fun.pdf", width: 88%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 12.1* #h(0.4em) 有时可以通过适当的变换将分布节点转换为函数节点，反之亦然。]]
] <gm:fig:dist_vs_fun>

=== 局部期望与全局期望
<局部期望与全局期望>
随机计算图可以看作一个#strong[随机过程]，即由 $k$（拓扑序中的位置）索引的随机变量 $S_k$ 的集合。然而，随机变量与自动微分不兼容。用随机变量的期望来替代随机变量，可以看作是使其与自动微分兼容的一种方式。此时有两种策略可行。

正如我们在上一节所看到的，一种策略是考虑最后一个输出 $S_K$ 的期望。这一策略对应于#strong[全局平滑]。它的两个主要优点是：i) 我们无需假设 $f_(k + 1)$ 在 $"conv" \( cal(S)_k \)$ 上是良定义的；ii) 这会在程序执行上诱导出一个概率分布。例如，这对于计算程序的方差是有用的。程序期望值的梯度可以通过重参数化技巧或得分函数估计器（SFE）来估计，具体取决于所使用的节点类型。

第二种策略是将中间随机变量 $S_k in cal(S)_k$（其中 $k in { 1 \, dots.h \, K }$）替换为其期望 $bb(E) \[ S_k \] in "conv" \( cal(S)_k \)$。这一策略对应于#strong[局部平滑]。这种方法的一个潜在缺点是 $bb(E) \[ S_k \]$ 属于 $"conv" \( cal(S)_k \)$，即 $cal(S)_k$ 的凸包。因此，接收 $bb(E) \[ S_k \]$ 作为输入的函数 $f_(k + 1)$ 必须在 $"conv" \( cal(S)_k \)$ 上是良定义的，而这并不总是成立。在控制流的情形下，另一个缺点是计算上的。我们在 #link(<cf:sec:if_else>)[第 5.6 节] 和 #link(<cf:sec:else_if>)[第 5.7 节] 中看到，在条件语句中使用软比较算子会在二元或分类随机变量上诱导出一个分布，该分布对应于要选择的分支。于是，条件语句可以通过将随机变量替换为其期望来进行局部平滑，即所有分支的#strong[凸组合]。这意味着，除非该分布具有稀疏支撑，否则所有分支都必须被求值。
