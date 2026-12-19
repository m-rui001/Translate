// 第 20 章 无模型策略搜索
#import "template.typ": *

#pagebreak(weak: true)

= 第 20 章 无模型策略搜索

强化学习（Reinforcement Learning，RL）是一类用于求解我们在全书一直关注的最优控制问题的算法集合，但强化学习文献中真正的瑰宝，是那些对随机最优控制问题进行（近乎）#emph[黑盒优化]的算法。所谓算法只有通往优化问题的“黑盒”接口，是指它可以通过试错获得最优代价的（可能带噪声的）样本，但无法访问底层模型，也无法直接获得完整的梯度信息。

这是一个困难的问题！一般而言，我们不能指望强化学习算法像结构化程度更高的优化方法那样快速收敛，而且通常最多只能保证收敛到局部最优。但这一框架极其通用，因此可以应用于我们迄今考察过的任何其他算法都无法处理的问题。我最喜欢的强化学习例子是复杂流体动力学中的控制（例如 \[267\]）。这类系统往往非常难以建模，或者模型维度太高、过于复杂，以致无法用于控制设计。在这类问题中，通过物理实验进行试错优化反而可能更快。

在本章中，我们将考察强化学习的一种特定风格：它通过显式地参数化一族策略（例如用参数向量 $alpha$）来寻找好的控制器，然后直接搜索能够使长期代价最优的参数。对于我们惯用的加性形式目标函数的随机最优控制问题，这可以写成：

#ueqno($ min_alpha E \[ sum_(n = 0)^N ell \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \) \] $, "(20.1)")

其中随机变量取自如下概率密度

#ueq($ upright(bold(x)) \[ 0 \] tilde.op p_0 \( upright(bold(x)) \) \,\
upright(bold(x)) \[ n \] tilde.op p \( upright(bold(x)) \[ n \] \| upright(bold(x)) \[ n - 1 \] \, upright(bold(u)) \[ n - 1 \] \) \,\
upright(bold(u)) \[ n \] tilde.op p_alpha \( upright(bold(u)) \[ n \] \| upright(bold(x)) \[ n \] \) . $)

最后一个方程是控制策略的概率表示------在每个时间步，动作 $upright(bold(u))$ 从以当前状态 $upright(bold(x))$ 为条件的分布中抽取。

当然，控制学界也研究过类似的想法，例如在#emph[极值搜索控制]和#emph[迭代学习控制]的名目之下。我会尽可能建立它们之间的联系。

== 20.1 策略梯度方法

强化学习中策略搜索的一种标准做法是：通过评估若干条采样轨迹来估计期望长期代价关于策略参数的梯度，然后执行（随机）梯度下降。许多这类所谓的“策略梯度”算法都利用了一个被称为#emph[似然比方法]的推导，它可能最早出现在 \[268\] 中，随后因 REINFORCE 算法 \[269\] 而广为人知。该方法基于一个看起来像是利用对数的小技巧来估计梯度；我觉得这个技巧在讲解时常常被蒙上一层神秘色彩。让我们确保自己真正理解它。

=== 20.1.1 似然比方法（又称 REINFORCE）

让我们从一个更简单的、关于随机函数的优化问题开始：

#ueq($ min_alpha E \[ g \( upright(bold(x)) \) \] upright(" with ") upright(bold(x)) tilde.op p_alpha \( upright(bold(x)) \) $)

希望这个记号是清楚的？$upright(bold(x))$ 是一个随机向量，从分布 $p_alpha \( upright(bold(x)) \)$ 中抽取，下标表示该分布依赖于参数向量 $alpha$。这个函数的梯度是什么？REINFORCE 的推导如下：

#ueq($ frac(partial, partial alpha) E \[ g \( upright(bold(x)) \) \] = & frac(partial, partial alpha) integral d upright(bold(x)) med g \( upright(bold(x)) \) p_alpha \( upright(bold(x)) \)\
= & integral d upright(bold(x)) med g \( upright(bold(x)) \) frac(partial, partial alpha) p_alpha \( upright(bold(x)) \)\
= & integral d upright(bold(x)) med g \( upright(bold(x)) \) p_alpha \( upright(bold(x)) \) frac(partial, partial alpha) log p_alpha \( upright(bold(x)) \)\
= & E \[ g \( upright(bold(x)) \) frac(partial, partial alpha) log p_alpha \( upright(bold(x)) \) \] . $)

为此，我们利用了对数的导数：

#ueq($ y = log u\
frac(partial y, partial u) = 1 / u frac(partial u, partial x) $)

将其改写为

#ueq($ frac(partial, partial alpha) p_alpha \( upright(bold(x)) \) = p_alpha \( upright(bold(x)) \) frac(partial, partial alpha) log p_alpha \( upright(bold(x)) \) . $)

这提示了一种估计策略梯度的简单蒙特卡洛算法：抽取 $N$ 个随机样本 $upright(bold(x))_i$，然后估计梯度为

#ueq($ frac(partial, partial alpha) E \[ g \( upright(bold(x)) \) \] approx 1 / N sum_i g \( upright(bold(x))_i \) frac(partial, partial alpha) log p_alpha \( upright(bold(x))_i \) . $)

这个技巧在最优控制的情形下威力更大。对于有限时域问题，我们有

#ueq($ frac(partial, partial alpha) E \[ sum_(n = 0)^N ell \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \) \] = & integral d upright(bold(x)) \[ dot.op \] d upright(bold(u)) \[ dot.op \] \[ sum_(n = 0)^N ell \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \) \] frac(partial, partial alpha) p_alpha \( upright(bold(x)) \[ dot.op \] \, upright(bold(u)) \[ dot.op \] \)\
= & E \[ \( sum_(n = 0)^N ell \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \) \) frac(partial, partial alpha) log p_alpha \( upright(bold(x)) \[ dot.op \] \, upright(bold(u)) \[ dot.op \] \) \] \, $)

其中 $upright(bold(x)) \[ dot.op \]$ 是整条轨迹 $upright(bold(x)) \[ 0 \] \, . . . \, upright(bold(x)) \[ N \]$ 的简写，且

#ueq($ p_alpha \( upright(bold(x)) \[ dot.op \] \, upright(bold(u)) \[ dot.op \] \) = p_0 \( upright(bold(x)) \[ 0 \] \) \( product_(k = 1)^N p \( upright(bold(x)) \[ k \] divides upright(bold(x)) \[ k - 1 \] \, upright(bold(u)) \[ k - 1 \] \) \) \( product_(k = 0)^N p_alpha \( upright(bold(u)) \[ k \] divides upright(bold(x)) \[ k \] \) \) . $)

取 $log$，我们得到

#ueq($ log p_alpha \( upright(bold(x)) \[ dot.op \] \, upright(bold(u)) \[ dot.op \] \) = log p_0 \( upright(bold(x)) \[ 0 \] \) + sum_(k = 1)^N log p \( upright(bold(x)) \[ k \] divides upright(bold(x)) \[ k - 1 \] \, upright(bold(u)) \[ k - 1 \] \) + sum_(k = 0)^N log p_alpha \( upright(bold(u)) \[ k \] divides upright(bold(x)) \[ k \] \) . $)

只有最后几项依赖于 $alpha$，由此可得

#ueq($ frac(partial, partial alpha) E \[ sum_(n = 0)^N ell \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \) \] & = E \[ \( sum_(n = 0)^N ell \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \) \) \( sum_(k = 0)^N frac(partial, partial alpha) log p_alpha \( upright(bold(u)) \[ k \] divides upright(bold(x)) \[ k \] \) \) \]\
 & = E \[ sum_(n = 0)^N \( ell \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \) sum_(k = 0)^n frac(partial, partial alpha) log p_alpha \( upright(bold(u)) \[ k \] divides upright(bold(x)) \[ k \] \) \) \] \, $)

其中最后一步用到了对所有 $k > n$ 都有 $E \[ ell \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \) frac(partial, partial alpha) log p_alpha \( upright(bold(u)) \[ k \] divides upright(bold(x)) \[ k \] \) \] = 0$ 这一事实。

这个更新式应该会让你感到惊讶。它表明，我只需对策略求梯度……就能得到长期代价的梯度，而无需对被控对象求梯度，也无需对代价求梯度！其直观理解是：可以通过在闭环系统的若干条（随机）轨迹展开上评估策略、计算每条轨迹的代价，然后提高策略中与较低长期代价相关的动作的概率，从而获得梯度。

这个推导常被呈现为#strong[唯一]的策略梯度推导。这个恒等式无疑是正确的，但我更希望你把它看作获得策略梯度的一种方式而已。它特别巧妙之处在于，恰好利用了我们在强化学习中可获得的信息------我们能访问瞬时代价 $ell \( upright(bold(x)) \[ n \] \, upright(bold(u)) \[ n \] \)$ 和策略本身------因此可以对策略求梯度------却完全不需要对被控对象模型有任何了解。虽然巧妙，但它并不特别高效------期望值的蒙特卡洛近似方差很高，因此需要大量样本才能得到准确的估计。其他推导也是可能的，有的甚至更简单，还有的#strong[确实]会利用被控对象的梯度（如果你能获得的话），而这些方法在有限样本近似下的表现会各不相同。

在本节的剩余部分，我想深入探讨一下，尝试更好地理解这种随机更新的本质，以帮助你理解我的意思。

=== 20.1.2 样本效率

让我们退一步，更一般地思考如何在黑盒（无约束）优化中使用梯度下降。假设你有一个简单的优化问题：

#ueq($ min_alpha g \( alpha \) \, $)

并且你可以直接计算 $g \( \)$，但不能计算 $frac(partial g, partial alpha)$。那么你该如何执行梯度下降呢？

在缺乏解析梯度信息的情况下，估计梯度的一种标准技术是有限差分法\[270\]。有限差分法估计梯度的做法是：对输入参数在每一维上独立地施加同样的小扰动 $epsilon.alt$，然后利用：

#ueq($ frac(partial g, partial alpha_i) approx frac(g \( bold(alpha) + upright(bold(epsilon.alt))_i \) - g \( alpha \), epsilon.alt) \, $)

其中 $upright(bold(epsilon.alt))_i$ 是一个列向量，其第 $i$ 行为 $epsilon.alt$，其余元素均为零。有限差分法的计算代价可能非常高，每进行一步梯度更新需要对函数做 $n + 1$ 次求值，其中 $n$ 是输入向量的长度。

如果每次函数求值都很昂贵怎么办？也许这意味着每计算一次 $g \( \)$，就要把一台物理机器人搬出来运行 10 秒钟。这样一来，用尽可能少的 $g \( \)$ 求值次数来优化代价函数就变得至关重要。这正是强化学习的核心所在------通常被称为强化学习的#emph[样本复杂度]。我们能否用更少的求值次数来执行梯度下降？

=== 20.1.3 随机梯度下降

这就引出了近似梯度下降，即“随机”梯度下降的问题。把代价地形看作一个李雅普诺夫函数（注：#super[†] 李雅普诺夫函数 $V \( alpha \) = g \( alpha \) - g \( alpha^(*) \)$ 常用于优化算法的收敛性/稳定性分析。（待补：例如引用 Ben Recht？）），那么任何每一步都向下坡方向移动的更新最终都会到达最优点。更一般地，任何平均而言向下坡方向移动的更新最终都会到达某个极小值……而且，那些偶尔向上坡、但平均而言向下坡的“随机”梯度下降更新，有时甚至具有一些可取的性质，比如能跳出较小的局部极小值。下图给出了一些直观的图形解释；关于随机梯度方法的严格论述，可参见 \[271\]。

#ufig-box([#image("figures/weight_perturbation_quadratic_a.jpg", width: 90%)], caption: none)

=== 20.1.4 权重扰动算法

与其对每个维度独立采样，不如考虑对参数向量 $bold(alpha)$ 做一次小的随机改动 $bold(beta)$。现在考虑如下形式的更新：

#ueq($ Delta bold(alpha) = - eta \[ g \( bold(alpha) + bold(beta) \) - g \( bold(alpha) \) \] bold(beta) . $)

其直观含义是：如果 $g \( bold(alpha) + bold(beta) \) < g \( bold(alpha) \)$，那么 $bold(beta)$ 是一个好的改动，我们就朝 $bold(beta)$ 的方向移动；如果代价增大了，我们就朝相反的方向移动。假设函数是光滑的且 $bold(beta)$ 很小，那么我们总是在李雅普诺夫函数上向下坡方向移动。

更有意思的是，平均而言，这个更新实际上就是沿真实梯度的方向。为说明这一点，我们同样可以假设函数局部光滑且 $bold(beta)$ 很小，从而写出泰勒展开：

#ueq($ g \( bold(alpha) + bold(beta) \) approx g \( bold(alpha) \) + frac(partial g, partial bold(alpha)) bold(beta) . $)

于是我们有

#ueq($ Delta bold(alpha) approx & - eta \[ frac(partial g, partial alpha) bold(beta) \] bold(beta) = - eta bold(beta) bold(beta)^T frac(partial g, partial bold(alpha))^T\
E \[ Delta bold(alpha) \] approx & - eta E \[ bold(beta) bold(beta)^T \] frac(partial g, partial bold(alpha))^T $)

如果我们从均值为零、方差为 $sigma_beta^2$ 的分布中独立地选取 $bold(beta)$ 的每个元素，即 $E \[ beta_i \] = 0 \, E \[ beta_i beta_j \] = sigma_beta^2 delta_(i j)$，那么就有

#ueq($ E \[ Delta bold(alpha) \] approx - eta sigma_beta^2 frac(partial g, partial bold(alpha))^T . $)

注意，分布 $p_alpha \( upright(bold(x)) \)$ 不必是高斯分布，但正是该分布的方差决定了梯度的缩放比例。

=== 20.1.5 带估计基线的权重扰动

上面的权重扰动更新要求我们每更新一次参数就要对函数 $g$ 求值两次。与有限差分方法相比这已经很低了，但让我们看看能否做得更好。如果不用每次更新都对函数求值两次\[$g \( bold(alpha) + bold(beta) \)$ 和 $g \( bold(alpha) \)$\]，而是把对 $g \( bold(alpha) \)$ 的求值替换为由以往试验得到的估计量 $b = hat(g) \( bold(alpha) \)$，会怎样呢？换句话说，考虑如下形式的更新：

#ueqno($ Delta bold(alpha) = - eta / sigma_beta^2 \[ g \( bold(alpha) + bold(beta) \) - b \] bold(beta) $, "(20.2)")

估计器可以有多种形式，但最简单的也许是基于如下更新（在第 $n$ 次试验之后）：

#ueq($ b \[ n + 1 \] = gamma g \[ n \] + \( 1 - gamma \) b \[ n \] \, quad b \[ 0 \] = 0 \, 0 lt.eq gamma lt.eq 1 \, $)

其中 $gamma$ 参数化了滑动平均。让我们使用上面用过的同一泰勒展开来计算该更新的期望值：

#ueq($ E \[ Delta bold(alpha) \] = & - eta / sigma_beta^2 E \[ \[ g \( bold(alpha) \) + frac(partial g, partial bold(alpha)) bold(beta) - b \] bold(beta) \]\
= & - eta / sigma_beta^2 E \[ \[ g \( bold(alpha) \) - b \] bold(beta) \] - eta / sigma_beta^2 E \[ bold(beta) bold(beta)^T \] frac(partial g, partial bold(alpha))^T\
= & - eta frac(partial g, partial bold(alpha))^T $)

换句话说，基线并不影响我们的基本结论------期望更新是沿梯度方向的。注意，这一计算对任何与 $bold(beta)$ 不相关的基线估计器都成立，而如果该估计器是之前各次试验性能的函数，它理应满足这一条件。

尽管使用估计的基线不会影响平均更新，但它可能对算法的性能产生显著影响。正如我们将在后面一节中看到的，如果 $g$ 的评估是随机的，那么带基线估计器的更新实际上可以胜过直接使用函数评估值的更新。

#utodo[% 注：比较估计基线与完美基线的性能会非常有意思（前者方差更大，% 但在相同数量的函数评估下允许 2 倍的更新次数）。]

让我们考虑 $b = 0$ 的极端情形。这看起来是个非常糟糕的主意……在每一步我们都会沿每一个随机扰动的方向移动，但移动的幅度大小取决于评估得到的代价。平均而言，我们仍会沿真实梯度的方向移动，但这只是因为最终向下坡移动的量会多于向上坡移动的量。这感觉非常天真。

=== 20.1.6 带加性高斯噪声的 REINFORCE

现在让我们考虑 REINFORCE 更新的简单形式：

#ueq($ frac(partial, partial alpha) E \[ g \( upright(bold(x)) \) \] = E \[ g \( upright(bold(x)) \) frac(partial, partial alpha) log p_alpha \( upright(bold(x)) \) \] . $)

事实证明，权重扰动就是一种 REINFORCE 算法。为看清这一点，取 $upright(bold(x)) = bold(alpha) + bold(beta)$、$bold(beta) in N \( 0 \, sigma^2 \)$，可得

#ueq($ p_(bold(alpha)) \( upright(bold(x)) \) = frac(1, \( 2 pi sigma^2 \)^N) e^(frac(- \( upright(bold(x)) - bold(alpha) \)^T \( upright(bold(x)) - bold(alpha) \), 2 sigma^2))\
log p_(bold(alpha)) \( upright(bold(x)) \) = frac(- \( upright(bold(x)) - bold(alpha) \)^T \( upright(bold(x)) - bold(alpha) \), 2 sigma^2) + upright("terms that don’t depend on ") bold(alpha)\
frac(partial, partial bold(alpha)) log p_(bold(alpha)) \( upright(bold(x)) \) = 1 / sigma^2 \( bold(alpha) - upright(bold(x)) \)^T = 1 / sigma^2 bold(beta)^T . $)

如果我们在每次蒙特卡洛评估中只使用单次试验，那么 REINFORCE 更新为

#ueq($ Delta bold(alpha) = - eta / sigma^2 g \( bold(alpha) + bold(beta) \) bold(beta) \, $)

这正是权重扰动更新（即上面讨论过的带 $b = 0$ 的那个“疯狂”版本）。虽然它平均而言会沿梯度方向移动，但可能非常低效。在实践中，人们会使用远多于一个的样本来估计策略梯度。

=== 20.1.7 小结

REINFORCE 中利用对数概率的策略梯度“技巧”提供了一种估计真实策略梯度的方法。但这并不是获得策略梯度的唯一途径……事实上，对于策略均值关于 $alpha$ 线性且协方差为固定对角阵的情形，平凡权重扰动更新（weight-perturbation update）也能得到相同的梯度。它的巧妙之处在于：它利用了我们确实拥有的信息（瞬时代价值以及策略的梯度），并且给出了梯度的无偏估计（注意，对一个只有轻微偏差的模型求梯度未必具有这一优点）。但它的低效之处在于可能具有非常高的方差。通过基线估计等手段降低策略梯度的方差，至今仍是一个活跃的研究领域。

#utodo[LTI 系统的 REINFORCE]

== 20.2 通过信噪比衡量采样性能。

=== 20.2.1 权重扰动的性能

REINFORCE / 权重扰动更新的简洁性让人很想把它们应用到任意复杂的问题上。但该算法的一个主要问题在于其性能------尽管我们已经证明该更新#emph[在平均意义上]指向真实梯度的方向，但要得到一个局部极小值，可能仍需要多得令人望而却步的计算量。

在本节中，我们将通过考察权重扰动算法的#emph[信噪比]（SNR）来研究其性能。这一思路在 \[267\] 中已有探讨------我在这里只是想让你略窥一二。信噪比是信号功率（此处指沿真实梯度方向的期望更新）与噪声功率（更新的其余分量，使得 $Delta bold(alpha) = - eta frac(partial g, partial bold(alpha))^T +$ 噪声）之比（注：#super[†] SNR 也可以定义为更新中沿信号方向的分量功率与正交于信号方向的分量功率之比（这样不会惩罚更新的幅值）：

#ueq($ frac(E \[ a^2 \], E \[ lr(|Delta bold(alpha) - a upright(bold(v))|)^2 \]) \, $)

其中 $upright(bold(v)) = frac(partial g, partial bold(alpha))^T / lr(|frac(partial g, partial bold(alpha))^T|) \,$ $a = Delta bold(alpha) dot.op upright(bold(v))$。这种形式可能是更好的定义，但更难于处理。）

#ueq($ upright("SNR") = frac(lr(|- eta frac(partial g, partial bold(alpha))^T|)^2, E \[ lr(|Delta bold(alpha) + eta frac(partial g, partial bold(alpha))^T|)^2 \]) . $)

在无偏更新的特殊情形下，该方程可化简为：

#ueq($ upright("SNR") = frac(E \[ Delta bold(alpha) \]^T E \[ Delta bold(alpha) \], E \[ \( Delta bold(alpha) \)^T \( Delta bold(alpha) \) \] - E \[ Delta bold(alpha) \]^T E \[ Delta bold(alpha) \]) . $)

对于权重扰动更新，我们有：

#ueq($ E \[ Delta bold(alpha) \]^T E \[ Delta bold(alpha) \] = eta^2 frac(partial g, partial bold(alpha)) frac(partial g, partial bold(alpha))^T = eta^2 sum_(i = 1)^N \( frac(partial g, partial alpha_i) \)^2 \, $)

#ueq($ E \[ \( Delta bold(alpha) \)^T \( Delta bold(alpha) \) \] = & eta^2 / sigma_beta^4 E \[ \[ g \( bold(alpha) + bold(beta) \) - g \( bold(alpha) \) \]^2 bold(beta)^T bold(beta) \]\
approx & eta^2 / sigma_beta^4 E \[ \[ frac(partial g, partial bold(alpha)) bold(beta) \]^2 bold(beta)^T bold(beta) \]\
= & eta^2 / sigma_beta^4 E \[ \( sum_i frac(partial g, partial alpha_i) beta_i \) \( sum_j frac(partial g, partial alpha_j) beta_j \) \( sum_k beta_k^2 \) \]\
= & eta^2 / sigma_beta^4 E \[ sum_i frac(partial g, partial alpha_i) beta_i sum_j frac(partial g, partial alpha_j) beta_j sum_k beta_k^2 \]\
= & eta^2 / sigma_beta^4 sum_(i \, j \, k) frac(partial g, partial alpha_i) frac(partial g, partial alpha_j) E \[ beta_i beta_j beta_k^2 \]\
E \[ beta_i beta_j beta_k^2 \] = cases(delim: "{", 0 & i eq.not j, sigma_beta^4 & i = j eq.not k, mu_4 \( beta \) & i = j = k) & \
= & eta^2 \( N - 1 \) sum_i \( frac(partial g, partial alpha_i) \)^2 + frac(eta^2 mu_4 \( z \), sigma_beta^4) sum_i \( frac(partial g, partial alpha_i) \)^2 $)

其中 $mu_n \( z \)$ 是 $z$ 的 $n$ 阶中心矩：

#ueq($ mu_n \( z \) = E \[ \( z - E \[ z \] \)^n \] . $)

综合起来，我们得到：

#ueq($ upright("SNR") = frac(1, N - 2 + frac(mu_4 \( beta_i \), sigma_beta^4)) . $)

#ubox("例", [加性高斯噪声下的信噪比])[
当 $beta_i$ 服从高斯分布时，我们有 $mu_1 = 0 \, mu_2 = sigma_beta^2 \, mu_3 = 0 \, mu_4 = 3 sigma_beta^4 \,$，从而将上式化简为：

#ueq($ upright("SNR") = frac(1, N + 1) . $)
]

#ubox("例", [加性均匀噪声的信噪比])[
对于从 \[-a,a\] 上的均匀分布中抽取的 $beta_i$，我们有 $mu_1 = 0 \, mu_2 = a^2 / 3 = sigma_beta^2 \, mu_3 = 0 \, mu_4 = a^4 / 5 = 9 / 5 sigma_beta^4 \,$，从而将上式简化为：

#ueq($ upright("SNR") = frac(1, N - 1 / 5) . $)
]

在实际中，利用信噪比进行性能计算可以用来设计算法的参数。例如，根据这些结果可以明显看出，当 $N$ 非常小时，通过均匀分布加入的噪声比高斯噪声情形能给出更好的梯度估计，但当 $N$ 较大时，这些差异可以忽略不计。

类似的计算可以为选取加性噪声的大小（按 $sigma_beta$ 缩放）提供洞见。本节中的计算似乎暗示，较大的 $sigma_beta$ 只能减小方差，从而克服基线估计器 $tilde(b)$ 中的误差或噪声；这是我们一阶泰勒展开的一个缺陷。如果代价函数关于参数不是线性的，那么考察高阶项就会发现，较大的 $sigma_beta$ 反而可能提高信噪比。基于二阶泰勒展开的推导留作习题。

#utodo[利用重要性采样改进基线]

#utodo[协方差矩阵自适应]

#utodo[基于路径积分的策略改进]

