// 第 11 章 策略搜索
#import "template.typ": *

#pagebreak(weak: true)

= 第 11 章 策略搜索

在关于#link("trajopt.html#perching")[栖停飞行器]的案例研究中，我们解决了一个具有挑战性的控制问题，但我们的控制设计方法仅基于线性最优控制（围绕一条优化后的轨迹）。我们还讨论了一些可以推广到小型离散状态空间之外的非线性最优控制方法。这些方法基于估计代价函数，包括#link("dp.html#function_approximation")[使用函数逼近的价值迭代]，以及#link("lyapunov.html#adp")[将近似动态规划表述为线性规划或平方和规划]。

#quote(block: true)[
估计代价函数（也称价值函数）的方法有许多值得称道之处。代价函数将长期规划问题简化为单步规划问题；它包含了关于未来的全部相关信息（且仅包含这些信息）。HJB 为代价函数给出了最优性条件，为我们提供了强有力的算法处理手段。
]

本章我们将探讨另一个非常自然的想法：用若干决策变量对控制器进行参数化，然后直接在这些决策变量上进行搜索，以完成某项任务和/或优化性能目标函数。采用这种方法的一个具体动机是这样一个观察（诚然，这一观察多少带有轶事性质）：对于复杂的机器人以及可能复杂的代价函数，简单的策略往往能够表现得非常好。

我们将把这一大类方法统称为“策略搜索”；当使用优化方法时，有时也称其为“策略优化”。这一思想在控制领域受到的关注相对较少，大概是因为我们知道许多相对简单的情形，在这些情形中它的效果并不好。但最近，由于强化学习（RL）中“策略梯度”算法在实验中的成功，它再次变得非常流行。本章将讨论强化学习策略梯度算法的“基于模型”版本；我们将在#link("rl_policy_search.html")[后续章节]中介绍它们的“无模型”版本。

== 11.1 问题表述

考虑一个静态的全状态反馈策略，

#ueq($ upright(bold(u)) = bold(pi)_(bold(alpha)) \( upright(bold(x)) \) \, $)

其中 $bold(pi)$ 可能是一个非线性函数，而 $bold(alpha)$ 是描述控制器的参数向量。控制输入可以接收时间作为输入，甚至可以拥有自己的内部状态，但让我们先从这种简单形式开始。

利用我们针对可加代价的最优控制方法，可以从任意初始条件评估该控制器的性能，例如：

#ueq($ J_(bold(alpha)) \( upright(bold(x)) \) = & integral_0^oo ell \( upright(bold(x)) \( t \) \, upright(bold(u)) \( t \) \) d t \,\
upright("subject to") quad & dot(upright(bold(x))) = f \( upright(bold(x)) \, upright(bold(u)) \) \, quad upright(bold(u)) = bold(pi)_(bold(alpha)) \( upright(bold(x)) \) \, quad upright(bold(x)) \( 0 \) = upright(bold(x)) . $)

为了给每组策略参数 $bold(alpha)$ 提供一个标量代价，我们还需要一个要素：不同初始条件的相对重要性。

正如我们在讨论#link("robust.html")[随机最优控制]时将进一步阐述的那样，一个非常自然的选择------它能够保持 HJB 的递归结构------是在给定初始条件的某种分布下，优化代价的期望值：

#ueq($ min_(bold(alpha)) E_(upright(bold(x)) tilde.op cal(X)_0) \[ J_(bold(alpha)) \( upright(bold(x)) \) \] \, $)

其中 $cal(X)_0$ 是初始条件上的概率分布，$upright(bold(x)) \( 0 \) .$

== 11.2 线性二次型调节器

为了开始思考直接在策略参数中搜索的问题，从一个我们熟悉且能够深入理解的问题入手会很有帮助。对于线性时不变系统的 LQR 问题，我们知道最优策略是线性函数：$upright(bold(u)) = - upright(bold(K)) upright(bold(x)) .$ 到目前为止，我们总是间接地得到 $upright(bold(K))$------先求解黎卡提方程以找到代价函数，再反推出最优策略。这里，让我们研究将 $upright(bold(K))$ 的元素参数化为决策变量，并尝试直接优化期望代价函数的情形。

=== 11.2.1 策略评估

首先，让我们评估给定 $upright(bold(K))$ 时的目标函数。这一步称为“#emph[策略评估]”。如果我们使用均值为零、协方差为 $upright(bold(Omega))$ 的高斯分布作为初始条件上的分布，那么对于 LQR，有

#ueq($  & E \[ integral_0^oo \[ upright(bold(x))^T upright(bold(Q)) upright(bold(x)) + upright(bold(u))^T upright(bold(R)) upright(bold(u)) \] d t \] \,\
upright("subject to") quad & dot(upright(bold(x))) = upright(bold(A)) upright(bold(x)) + upright(bold(B)) upright(bold(u)) \, quad upright(bold(u)) = - upright(bold(K)) upright(bold(x)) \, quad upright(bold(x)) \( 0 \) tilde.op cal(N) \( 0 \, upright(bold(Omega)) \) . $)

这个问题也称为 $cal(H)_2$ 最优控制问题\[170\]，因为这里的期望代价函数就是线性系统从扰动输入（这里仅指产生初始条件的冲激）到性能输出（例如这里的 $upright(bold(z)) = mat(delim: "[", upright(bold(Q))^(1 / 2) upright(bold(x)); upright(bold(R))^(1 / 2) upright(bold(u))) \) .$）的 $cal(H)_2$ 范数

为了评估策略 $upright(bold(K))$，让我们先利用矩阵迹的性质，对代价函数稍作整理：

#ueq($ upright(bold(x))^T upright(bold(Q)) upright(bold(x)) + upright(bold(x))^T upright(bold(K))^T upright(bold(R)) upright(bold(K)) upright(bold(x)) = upright(bold(x))^T \( upright(bold(Q)) + upright(bold(K))^T upright(bold(R)) upright(bold(K)) \) upright(bold(x))^T = "tr" \( \( upright(bold(Q)) + upright(bold(K))^T upright(bold(R)) upright(bold(K)) \) upright(bold(x)) upright(bold(x))^T \) \, $)

再利用积分和期望值的线性性质：

#ueq($ E \[ integral_0^oo "tr" \( \( upright(bold(Q)) + upright(bold(K))^T upright(bold(R)) upright(bold(K)) \) upright(bold(x)) upright(bold(x))^T \) d t \] = "tr" \( \( upright(bold(Q)) + upright(bold(K))^T upright(bold(R)) upright(bold(K)) \) E \[ integral_0^oo upright(bold(x)) upright(bold(x))^T d t \] \) \, $)

对于任意给定的初始条件，闭环动力学的解由矩阵指数给出：

#ueq($ upright(bold(x)) \( t \) = e^(\( upright(bold(A)) - upright(bold(B)) upright(bold(K)) \) t) upright(bold(x)) \( 0 \) . $)

对于初始条件的分布，我们有

#ueq($ E \[ upright(bold(x)) \( t \) upright(bold(x)) \( t \)^T \] = e^(\( upright(bold(A)) - upright(bold(B)) upright(bold(K)) \) t) E \[ upright(bold(x)) \( 0 \) upright(bold(x)) \( 0 \)^T \] e^(\( upright(bold(A)) - upright(bold(B)) upright(bold(K)) \)^T t) = e^(\( upright(bold(A)) - upright(bold(B)) upright(bold(K)) \) t) upright(bold(Omega)) e^(\( upright(bold(A)) - upright(bold(B)) upright(bold(K)) \)^T t) \, $)

它只是 $t$ 的一个（对称）矩阵函数。将这个函数的积分记为 $upright(bold(X))$，它表示闭环响应的期望“能量”：

#ueq($ upright(bold(X)) = E \[ integral_0^oo upright(bold(x)) upright(bold(x))^T d t \] . $)

假设 $upright(bold(K))$ 是稳定的，那么 $upright(bold(X))$ 可以计算为李雅普诺夫方程的（唯一）解：

#ueq($ \( upright(bold(A)) - upright(bold(B)) upright(bold(K)) \) upright(bold(X)) + upright(bold(X)) \( upright(bold(A)) - upright(bold(B)) upright(bold(K)) \)^T + upright(bold(Omega)) = 0 . $)

（你可以在这里看到一个密切相关的推导#link("https://en.wikipedia.org/wiki/Controllability_Gramian")[链接]）。最后，策略的总评估值由下式给出

#ueqno($ E_(upright(bold(x)) tilde.op cal(N) \( 0 \, upright(bold(Omega)) \)) \[ J_(upright(bold(K))) \( upright(bold(x)) \) \] = "tr" \( \( upright(bold(Q)) + upright(bold(K))^T upright(bold(R)) upright(bold(K)) \) upright(bold(X)) \) . $, "(11.1)")

=== 11.2.2 $upright(bold(K))$ 中的非凸目标函数

遗憾的是，李雅普诺夫方程表示一个非线性约束（作用于 $upright(bold(K))$、$upright(bold(X))$ 这一对参数）。事实上，众所周知，即使当状态变量为 3 个或更多时，能使线性系统稳定的控制器集合在参数 $upright(bold(K))$ 中也可能非凸\[171\]。

#ubox("例", [能使系统稳定的 $upright(bold(K))$ 集合可以是非凸的])[
下面的例子来自 \[171\]。考虑一个具有 $upright(bold(A)) = upright(bold(I))_(3 times 3) \, upright(bold(B)) = upright(bold(I))_(3 times 3)$ 的离散时间线性系统。由下式给出的控制器

#ueq($ upright(bold(K))_1 = mat(delim: "[", 1, 0, - 10; - 1, 1, 0; 0, 0, 1) quad upright("and") quad upright(bold(K))_2 = mat(delim: "[", 1, - 10, 0; 0, 1, 0; - 1, 0, 1) \, $)

都是该系统的稳定控制器（$upright(bold(A)) - upright(bold(B)) upright(bold(K))$ 的所有特征值都位于复平面的单位圆内）。然而，控制器 $hat(upright(bold(K))) = \( upright(bold(K))_1 + upright(bold(K))_2 \) \/ 2$ 有两个特征值位于单位圆外。
]

由于使总代价有限的控制器集合是非凸的，显然我们在这里考虑的代价函数也是非凸的。

顺便一提，对于这个问题，我们确实知道一种变量变换能使问题变为凸问题。引入一个新变量 $upright(bold(Y)) = upright(bold(K)) X .$。由于 $upright(bold(X))$ 是半正定的，我们可以反推出 $upright(bold(K)) = upright(bold(Y)) X^(- 1) .$。现在可以重写优化问题：

#ueq($ min_(upright(bold(X)) \, upright(bold(Y))) & quad "tr" upright(bold(Q))^(1 / 2) upright(bold(X)) upright(bold(Q))^(1 / 2) + "tr" upright(bold(R))^(1 / 2) upright(bold(Y)) upright(bold(X))^(- 1) upright(bold(Y))^T upright(bold(R))^(1 / 2)\
upright("subject to") & quad upright(bold(A)) upright(bold(X)) - upright(bold(B)) upright(bold(Y)) + upright(bold(X)) upright(bold(A))^T - upright(bold(Y))^T upright(bold(B))^T + upright(bold(Omega)) = 0 \,\
 & quad upright(bold(X)) succ 0 . $)

目标函数中的第二项看似非凸，但实际上是凸的。为了将其写成半正定规划（SDP），我们可以用一个额外的松弛变量 $upright(bold(Z))$ 和一个舒尔补\[172\]来精确替代它：

#ueq($ min_(upright(bold(X)) \, upright(bold(Y)) \, upright(bold(Z))) & quad "tr" upright(bold(Q))^(1 / 2) upright(bold(X)) upright(bold(Q))^(1 / 2) + "tr" upright(bold(Z))\
upright("subject to") & quad upright(bold(A)) upright(bold(X)) - upright(bold(B)) upright(bold(Y)) + upright(bold(X)) upright(bold(A))^T - upright(bold(Y))^T upright(bold(B))^T + upright(bold(Omega)) = 0 \,\
 & quad mat(delim: "[", upright(bold(Z)), upright(bold(R))^(1 / 2) upright(bold(Y)); upright(bold(Y))^T upright(bold(R))^(1 / 2), upright(bold(X))) succ.curly.eq 0 . $)

然而，我们最初的问题是在原始参数化 $upright(bold(K))$ 中直接进行搜索。如果目标函数在这些参数中非凸，那么我们应该如何进行搜索？

=== 11.2.3 没有局部极小值

尽管凸性足以保证优化景观中不存在任何局部极小值，但它实际上并非必要条件。\[171\] 表明，对于这个 LQR 目标函数，所有局部最优解实际上都是全局最优解。\[173\] 扩展了这一分析，给出了更简单的分析并包含了收敛速率。

如何证明优化景观没有局部极小值（即使它可能是非凸的）？最常用的工具之一是借助著名的 #emph[Polyak-Lojasiewicz（PL）不等式] \[174\] 来证明#emph[梯度支配]。对于一个优化问题

#ueq($ min_(upright(bold(x)) in bb(R)^d) f \( upright(bold(x)) \) $)

我们首先假设函数 $f$ 是 $L$-光滑的（#link("https://en.wikipedia.org/wiki/Lipschitz_continuity")[Lipschitz] 梯度）：

#ueq($ forall upright(bold(x)) \, upright(bold(x))' \, quad parallel nabla f \( upright(bold(x))' \) - nabla f \( upright(bold(x)) \) parallel_2 lt.eq L parallel upright(bold(x))' - upright(bold(x)) parallel_2 . $)

然后，如果对于某个 $mu > 0$ 下列条件成立，我们就说该函数满足 PL 不等式：

#ueq($ forall upright(bold(x)) \, quad 1 / 2 parallel nabla f \( upright(bold(x)) \) parallel_F^2 gt.eq mu \( f \( upright(bold(x)) \) - f^(*) \) \, $)

其中 $f^(*)$ 是在最优点处取得的值。用文字来说，目标函数的梯度增长必须快于二次函数的梯度。但请注意，这里的距离是在 $f \( upright(bold(x)) \)$ 中度量的，而不是在 $upright(bold(x))$ 中度量的；我们并不要求（也不意味着）最优解是唯一的。这显然意味着，对于任何极小值点，若 $upright(bold(x))'$ 且 $nabla f \( x' \) = 0$，由于左边为零，右边也必须为零，因此 $x'$ 也是一个全局最优点：$f \( x' \) = f^(*)$。

#ubox("例", [没有局部极小值的非凸函数])[
考虑函数

#ueq($ f \( x \) = x^2 + 3 sin^2 \( x \) . $)

#ufig-box([#image("data/shot_pl_inequality.png", width: 78%)], caption: [函数 $f(x) = x^2 + 3 sin^2 x$ 的图像。])

通过观察到对于 $a = pi / 4$、$b = frac(3 pi, 4)$，有

#ueq($ f \( frac(a + b, 2) \) = pi^2 / 4 + 3 approx 5.47 > frac(f \( a \) + f \( b \), 2) = frac(5 pi^2, 16) + 3 / 2 approx 4.58 . $)

我们可以利用梯度建立 PL 条件

#ueq($ nabla f \( x \) = 2 x + 6 sin \( x \) cos \( x \) . $)

我们可以通过以下方式证明该函数是 $L$-光滑的，且 $L = 8$

#ueq($ parallel nabla f \( b \) - nabla f \( a \) parallel_2 = \| 2 b - 2 a + 6 sin \( b - a \) \| lt.eq 8 \| b - a \| \, $)

因为 $sin \( x \) lt.eq x .$ 最后，由 PL 不等式可得梯度占优：

#ueq($ 1 / 2 \( 2 x + 6 sin \( x \) cos \( x \) \)^2 gt.eq mu \( x^2 + 3 sin^2 \( x \) \) \, $)

其中 $mu = 0.175$。（我用一个简短的 #link("https://dreal.github.io/")[dReal] #link("policy_search/pl_inequality.py")[程序] 验证了这一点。）
]

\[174\] 给出了在 PL 条件下#link("https://en.wikipedia.org/wiki/Gradient_descent")[梯度下降]收敛到最优点的收敛速率。\[173\] 表明，我们这里考察的 LQR 代价关于 $upright(bold(K))$ 的梯度，在代价函数的任何子水平集上都满足 PL 条件。

=== 11.2.4 真正的梯度下降

上述结果表明，可以利用梯度下降求得 LQR 的最优控制器 $upright(bold(K))^(*)$。对于我们目前见过的各种变体（其中我们已知模型），我绝对建议求解黎卡提方程，因为它是好得多的算法：速度更快、鲁棒性更强，而且没有步长这类需要调节的参数。但当把梯度下降看作一种不那么完美的算法的模型时，例如被控对象模型未知、梯度由含噪样本估计时，梯度下降就变得更有意思，也更切实可行。

由于我们能够对线性被控对象/控制器、二次代价和高斯初始分布进行积分，我们得以在 (11.1) 中精确计算价值函数。这是一种难得的优厚条件。我们也可以计算真正的梯度------这是我们的方法应当追求的精确性巅峰，但此后很少能够再次达到。梯度由下式给出

#ueq($ frac(partial E \[ J_(upright(bold(K))) \( upright(bold(x)) \) \], partial upright(bold(K))) = 2 \( upright(bold(R)) upright(bold(K)) - upright(bold(B))^T upright(bold(P)) \) upright(bold(X)) \, $)

其中 $upright(bold(P))$ 满足另一个李雅普诺夫方程：

#ueq($ \( upright(bold(A)) - upright(bold(B)) upright(bold(K)) \)^T upright(bold(P)) + upright(bold(P)) \( upright(bold(A)) - upright(bold(B)) upright(bold(K)) \) + upright(bold(Q)) + upright(bold(K))^T upright(bold(R)) upright(bold(K)) = 0 . $)

#utodo[如果我们发表草稿，请引用 Jack]

需要注意的是，强化学习中所说的#emph[策略梯度]通常指的是我上面隐约提到的一类略有不同的算法。在这类算法中，我们使用策略的真实梯度（仅此而已），但通过采样来估计梯度中的其余项。这些方法通常需要大量样本才能估计出我们这里计算的梯度，因此理应只比本章中的算法更弱（效率更低）。研究 LQR 梯度下降收敛性的论文也已开始探索这些情形。我们很快就会研究这些所谓的#link("rl_policy_search.html")[“无模型”策略搜索]算法。

== 11.3 更多收敛性结果与反例

LQR / $cal(H)_2$ 控制是一个有利情形：我们知道，对于直接以 $upright(bold(K))$ 参数化的目标函数，所有局部最优解都是全局最优解。\[175\] 将这一结果推广到了混合 $cal(H)_2 \/ cal(H)_oo$ 控制。\[176\] 给出了表格型（有限）MDP 情形的最新论述。

对于 LQR，我们还知道控制器的其他参数化方式，它们能使目标函数真正成为凸函数，包括 #link("lqr.html#lmi")[LMI 表述] 和 #link("lqr.html#sls")[Youla 参数化]。\[177\] 最初研究了它们在策略搜索中的应用价值。

遗憾的是，我们无法指望这些优良性质在一般情况下成立。附近有一类问题已知在原始参数下是非凸的，而且不存在能通过光滑变量变换使其变为凸函数的情形。#link("output_feedback.html#static")[静态输出反馈就是一个重要例子。还有许多其他已知的反例。\[178\] 给出了一个特别简单的双状态 MDP 反例。一个重大的未决问题是，深度网络参数化是否属于有利情形。]

== 11.4 基于轨迹的策略搜索

尽管我们无法指望梯度下降一般能收敛到全局极小值，但尝试用梯度下降为更复杂的非线性控制问题寻找策略仍然非常合理。在一般形式下，这意味着优化的第一步是估计

#ueq($ min_(bold(alpha)) E_(upright(bold(x)) tilde.op cal(X)_0) \[ J_(bold(alpha)) \( upright(bold(x)) \) \] \, $)

即估计

#ueq($ frac(partial, partial bold(alpha)) E_(upright(bold(x)) tilde.op cal(X)_0) \[ J_(bold(alpha)) \( upright(bold(x)) \) \] . $)

在 LQR 问题中，我们能够精确计算这些项；其中最大的简化来自于这样一个事实：#link("stochastic.html#linear_gaussian")[线性系统在高斯初始条件下的响应仍保持高斯分布]。对于更一般的非线性系统，这一事实并不成立。那么我们该怎么办呢？

最常见也最通用的技术（尽管效率并不高），是使用大量样本 $N$，通过采样（蒙特卡洛）近似来估计期望代价函数：

#ueq($ E_(upright(bold(x)) tilde.op cal(X)_0) \[ J_(bold(alpha)) \( upright(bold(x)) \) \] approx 1 / N sum_(i = 0)^(N - 1) J_(bold(alpha)) \( upright(bold(x))_i \) \, quad upright(bold(x))_i tilde.op cal(X)_0 . $)

梯度很容易求得：

#ueq($ frac(partial, partial bold(alpha)) E_(upright(bold(x)) tilde.op cal(X)_0) \[ J_(bold(alpha)) \( upright(bold(x)) \) \] approx 1 / N sum_(i = 0)^(N - 1) frac(partial J_(bold(alpha)) \( upright(bold(x))_i \), partial bold(alpha)) \, quad upright(bold(x))_i tilde.op cal(X)_0 . $)

随着我们增大 $N$，对该估计准确性的信心也会提高；关于置信区间的详细内容，例如参见 \[179\] 的第 4.2 节。我们中最乐观的人会说，只有梯度的噪声估计也完全没问题------这会引出随机梯度下降，而它可能具有一些非常理想的性质。但这确实会使算法更难分析和调试。

使用蒙特卡洛估计器时，总梯度更新就是对各个初始条件对应的梯度求和，$frac(partial J_(bold(alpha)) \( upright(bold(x))_i \), partial bold(alpha)) .$ 但对于有限时域目标函数，这些正是我们此前在轨迹优化背景下已经研究过的梯度。它们可以通过伴随法高效计算。区别在于，这里我们将 $bold(alpha)$ 视为反馈控制器的参数，而此前将其视为轨迹的参数，但这对链式法则没有影响。

#ubox("例", [LQR：真实梯度与近似梯度])[

]

#ubox("例", [摆的起摆与平衡])[
#ufig-box([#image("data/trajectory_gradient_descent_diagram.svg", width: 80%)], caption: [轨迹梯度下降框图：plant、策略 $pi$、运行代价与积分器构成优化回路。])

#link("https://colab.research.google.com/github/RussTedrake/underactuated/blob/master/book/policy_search/policy_search.ipynb")[在 Colab 中打开笔记本]
]

#utodo[参考引导策略搜索等（参见 Robert V 的综述）；PILCO 和 PIPPS（Doya 的 arXiv 论文）。]

=== 11.4.1 无限时域目标函数

#utodo[通过加入一个近似的代价函数作为终端代价。]

=== 11.4.2 全局优化的搜索策略

应对局部极小值……进化策略，……

#utodo[带梯度的进化策略？]

#utodo[贝叶斯优化？其他方法？]

== 11.5 策略迭代

在李雅普诺夫分析一章中，我们还探讨了若干技术#link("lyapunov.html#control")[用于控制设计]。#link("lyapunov.html#control_alternations")[其中一种]甚至直接将控制器参数化（表示为多项式反馈），并通过交替切换进行策略评估和策略优化。\[Another\]（lyapunov.html\#adp）给出了最优代价函数的下界。

即将推出……

#utodo[DK 迭代]

#utodo[LSPI（例如采用线性函数逼近）、Zhouran 等。]

#utodo[Shen 的工作？]

