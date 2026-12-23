#import "../template.typ": *

#sec("3.10", "Wasserstein GAN II")

#lead("回顾")[上一节中，我们弄清 GAN 中存在一个关键问题：$"JSD"(Q_Y, Q_(hat(Y)))$ 与 $G(dot)$ 无关，这进而表明最优 $G^*$ 可以是任何东西——这绝不是我们想要的。为解决该问题，我们考虑了一阶 Wasserstein 距离，它没有这种不理想性质：]

#eqn("3.200", $ min_(G(dot)) W(Q_Y, Q_(hat(Y))) $)

#pit([], [其中 $Q_Y$ 和 $Q_(hat(Y))$ 分别表示真实样本 $Y in \{y^((1)), ..., y^((m))\} =: cal(Y)$ 和伪造样本 $hat(Y) in \{hat(y)^((1)), ..., hat(y)^((m))\} =: hat(cal(Y))$ 的经验分布。随后我们验证了 (3.200) 中的目标函数是 $G(dot)$ 的敏感函数。])

由于 (3.200) 中的内层优化涉及太多优化变量（数量按 $m^2$ 增长），因而计算上难以处理（在当前大数据时代常常如此），我们开始考虑对偶问题；由于 Kantorovich 对偶，它已知在计算上可处理。应用一系列对偶问题技巧，并引入 $(z, hat(z))$ 记号以及扩展集合 $overline(cal(Y)) := cal(Y) union hat(cal(Y))$，我们将对偶问题表示为：

#eqn("3.201", $ d^* := max_(nu, mu) [sum_(z in cal(Y) union hat(cal(Y))) Q_Y(z) nu(z) + sum_(hat(z) in cal(Y) union hat(cal(Y))) Q_(hat(Y))(hat(z)) mu(hat(z))] : quad nu(z) + mu(hat(z)) <= norm(z - hat(z)) quad forall z, hat(z) in cal(Y) union hat(cal(Y)) $)

#pit([], [其中 $nu(z)$ 和 $mu(z)$ 表示关于边际分布相关等式约束的拉格朗日乘子，一个对应 $Q_Y$，另一个对应 $Q_(hat(Y))$。])

在上一节末尾，我们声称上述问题等价于如下只含一个函数 $psi(dot)$ 的更简单优化问题：

#eqn("3.202", $ d^(**) := max_psi [sum_(z in cal(Y) union hat(cal(Y))) Q_Y(z) psi(z) - sum_(hat(z) in cal(Y) union hat(cal(Y))) Q_(hat(Y))(hat(z)) psi(hat(z))] : quad |psi(z) - psi(hat(z))| <= norm(z - hat(z)) quad forall z, hat(z) in cal(Y) union hat(cal(Y)). $)

#pit([], [我们还提到，这个更简单的优化导出 WGAN 优化。])

#lead("内容提要")[本节将证明上述论断，然后相应推导 WGAN 优化。我们将涵盖三方面：首先证明 $d^* = d^(**)$；然后用该论断推导 WGAN 的优化；最后讨论 Wasserstein 距离在基于散度度量的优化问题中的最优性。]

#lead2([证明 $d^* >= d^(**)$])[我们将证明以下两个不等式：$d^(**) <= d^*$ 和 $d^* <= d^(**)$。先证前者。考虑：]

#eqn("3.203", $ mat(delim: "(", d^(**) &:= max_psi [sum_(z in cal(Y) union hat(cal(Y))) Q_Y(z) psi(z) - sum_(hat(z) in cal(Y) union hat(cal(Y))) Q_(hat(Y))(hat(z)) psi(hat(z))]; &<= max_psi max_mu [sum_(z in cal(Y) union hat(cal(Y))) Q_Y(z) psi(z) + sum_(hat(z) in cal(Y) union hat(cal(Y))) Q_(hat(Y))(hat(z)) mu(hat(z))]; &= max_nu max_mu [sum_(z in cal(Y) union hat(cal(Y))) Q_Y(z) nu(z) + sum_(hat(z) in cal(Y) union hat(cal(Y))) Q_(hat(Y))(hat(z)) mu(hat(z))] ) $)

#pit([], [其中不等号来自如下事实：第一个等式中紧邻 $Q_(hat(Y))(hat(z))$ 的 $-psi(hat(z))$ 可以解释为 $mu(dot)$ 所表示的一般函数中的一个特定选择；最后一个等号来自记号变化：$psi(dot) -> nu(dot)$。])

另一方面，对函数作记号变化（$-psi(hat(z)) -> mu(hat(z))$ 和 $psi(z) -> nu(z)$），可以将 (3.202) 中的约束表示为：

#eqn("3.204", $ |nu(z) + mu(hat(z))| <= norm(z - hat(z)) quad forall z, hat(z) in cal(Y) union hat(cal(Y)). $)

由于上式中右端非负，该约束蕴涵：

#eqn("3.205", $ nu(z) + mu(hat(z)) <= norm(z - hat(z)) quad forall z, hat(z) in cal(Y) union hat(cal(Y)). $)

约束 (3.205) 显然给出比 (3.204) 更大的搜索空间，因为 (3.205) 不一定蕴涵 (3.204)。由于上述优化是最大化问题，更大的搜索空间给出：

#eqn("3.206", $ d^(**) <= max_(nu, mu) [sum_(z in overline(cal(Y))) Q_Y(z) nu(z) + sum_(hat(z) in overline(cal(Y))) Q_(hat(Y))(hat(z)) mu(hat(z))] : quad nu(z) + mu(hat(z)) <= norm(z - hat(z)) quad forall z, hat(z) in overline(cal(Y)). $)

#pit([], [注意上式的右端与最优值为 $d^*$ 的原对偶问题 (3.201) 完全相同。因此证明了：])

#eqn("3.207", $ d^(**) <= d^*. $)

#lead2([证明 $d^* <= d^(**)$])[从回顾原对偶问题 (3.201) 开始：]

#eqn("3.208", $ d^* := max_(nu, mu) [sum_(z in overline(cal(Y))) Q_Y(z) nu(z) + sum_(hat(z) in overline(cal(Y))) Q_(hat(Y))(hat(z)) mu(hat(z))] : quad nu(z) + mu(hat(z)) <= norm(z - hat(z)) quad forall z, hat(z) in overline(cal(Y)). $)

通过整理上述对偶问题中的约束，可以将其与转化后问题 (3.202) 中的约束联系起来。为看清这一点，首先把约束中的 $nu(z)$ 项移到右端，得到：

#eqn("3.209", $ mu(hat(z)) <= -nu(z) + norm(z - hat(z)). $)

由于这对所有 $z, hat(z) in overline(cal(Y))$ 成立，得到：

#eqn("3.210", $ mu(hat(z)) <= min_(z in overline(cal(Y))) \{-nu(z) + norm(z - hat(z))\}. $)

接下来把上式右端定义为 $-psi(hat(z))$：

#eqn("3.211", $ -psi(hat(z)) := min_(z in overline(cal(Y))) \{-nu(z) + norm(z - hat(z))\}. $)

#pit([], [该定义进而给出：])

#eqn("3.212", $ mu(hat(z)) <= -psi(hat(z)) quad forall hat(z) in overline(cal(Y)). $)

#pit([], [另一方面，在 (3.211) 中考虑 $z$ 的特定选择 $hat(z)$，得到：])

#eqn("3.213", $ -psi(hat(z)) <= -nu(hat(z)) quad forall hat(z) in overline(cal(Y)). $)

#pit([], [将上式中 $hat(z)$ 换成 $z$ 的记号变化，得到：])

#eqn("3.214", $ nu(z) <= psi(z) quad forall z in overline(cal(Y)). $)

#pit([], [将推导出的不等式 (3.214) 和 (3.212) 应用于原对偶问题 (3.208)，得到：])

#eqn("3.215", $ d^* <= max_psi [sum_(z in overline(cal(Y))) Q_Y(z) psi(z) - sum_(hat(z) in overline(cal(Y))) Q_(hat(Y))(hat(z)) psi(hat(z))]. $)

#pit([], [这与另一个感兴趣的优化 (3.202) 中的目标函数一致。])

接下来弄清转化后优化 (3.202) 中的约束 $|psi(z) - psi(hat(z))| <= norm(z - hat(z))$ 从何而来。事实证明，定义 (3.211) 蕴涵约束 $|psi(z) - psi(hat(z))| <= norm(z - hat(z))$，$forall z, hat(z) in overline(cal(Y))$。为看清这一点，考虑：

#eqn("3.216", $ mat(delim: "(", psi(z) &= max_(t in overline(cal(Y))) \{nu(t) - norm(t - z)\} quad forall z in overline(cal(Y)); -psi(hat(z)) &= min_(t' in overline(cal(Y))) \{-nu(t') + norm(t' - hat(z))\} quad forall hat(z) in overline(cal(Y)). ) $)

#pit([], [这直接来自定义 (3.211)。将上述两式相加，得到：])

#eqn("3.217")[$
  forall z, hat(z) in overline(cal(Y)), quad &psi(z) - psi(hat(z)) = max_(t in overline(cal(Y))) \{nu(t) - norm(t - z)\} \
  &quad + min_(t' in overline(cal(Y))) \{-nu(t') + norm(t' - hat(z))\}; \
  &<= max_(t in overline(cal(Y))) \{nu(t) - norm(t - z) - nu(t) + norm(t - hat(z))\}; \
  &<= norm(z - hat(z)).
$]

#pit([], [其中不等号 (a) 来自在极小化部分选择 $t' = t$；(b) 来自三角不等式：])

#eq([$ norm(t - hat(z)) <= norm(t - z) + norm(z - hat(z)). $])

交换 (3.217) 中 $z$ 与 $hat(z)$ 的角色，也可以得到：$forall z, hat(z) in overline(cal(Y))$，

#eqn("3.218", $ psi(hat(z)) - psi(z) <= norm(z - hat(z)). $)

结合 (3.217)，得到：

#eqn("3.219", $ |psi(hat(z)) - psi(z)| <= norm(z - hat(z)) quad forall z, hat(z) in overline(cal(Y)). $)

上述蕴涵的约束显然给出比定义 (3.211) 更大的搜索空间。将其应用于 (3.215)，得到：

#eqn("3.220", $ d^* <= max_psi [sum_(z in overline(cal(Y))) Q_Y(z) psi(z) - sum_(hat(z) in overline(cal(Y))) Q_(hat(Y))(hat(z)) psi(hat(z))] : quad |psi(hat(z)) - psi(z)| <= norm(z - hat(z)) quad forall z, hat(z) in overline(cal(Y)). $)

这完成了 $d^* <= d^(**)$ 的证明。

#lead2([1-Lipschitz 约束])[注意 (3.202) 中的约束。实际上这是数学和统计中非常著名的约束，称为 1-Lipschitz 约束。它来自 1-Lipschitz 函数的定义。称函数 $f(dot)$ 是 1-Lip 的，如果]

#eqn("3.221", $ |f(x_1) - f(x_2)| <= norm(x_1 - x_2) quad forall x_1, x_2. $)

1-Lip 函数的一个直觉是：只要两点间距离 $norm(x_1 - x_2)$ 很小，那么在 $x_1$ 和 $x_2$ 处求值的函数值差别不会太大，意味着函数随 $x$ 变化多少是平滑的。

利用该定义，可以说 (3.202) 中的函数 $psi(dot)$ 是 1-Lip 的。将其应用于 (3.202)，可以得到优化问题的更简单表达：

#eqn("3.222", $ max_(psi(dot) : "1-Lip") [sum_(z in overline(cal(Y))) Q_Y(z) psi(z) - sum_(hat(z) in overline(cal(Y))) Q_(hat(Y))(hat(z)) psi(hat(z))]. $)

#lead2([Wasserstein GAN])[回顾 $Q_Y$ 和 $Q_(hat(Y))$ 的定义：]

#eq([$ Q_Y(z) = cases(1/m, & "若" z in cal(Y), 0, & "若" z in hat(cal(Y)) \\ cal(Y)); quad quad Q_(hat(Y))(hat(z)) = cases(1/m, & "若" hat(z) in hat(cal(Y)), 0, & "若" hat(z) in cal(Y) \\ hat(cal(Y)).) $])

又在原优化 (3.200) 中有关于 $G(dot)$ 的外层最小化。综合考虑所有这些，可以把原基于 Wasserstein 距离的优化转化为：

#eqn("3.223", $ min_(G(dot)) max_(psi(dot) : "1-Lip") [1/m sum_(i=1)^m psi(y^((i))) - 1/m sum_(i=1)^m psi(hat(y)^((i)))]. $)

#pit([], [显然这是一个函数优化问题。因此，像 Goodfellow 一样，Bottou 采用神经网络表示 $G(dot)$ 和 $psi(dot)$，把优化问题 (3.223) 近似为：])

#eqn("3.224", $ min_(G(dot) in cal(N)) max_(psi(dot) in cal(N) : "1-Lip") [1/m sum_(i=1)^m psi(y^((i))) - 1/m sum_(i=1)^m psi(hat(y)^((i)))] $)

#pit([], [其中 $cal(N)$ 表示基于 DNN 的函数集合。这正是 WGAN 的优化问题。事实证明 WGAN 效果很好。因此截至目前它是最先进的方法——许多在某类应用中效果最好的 GAN 变体都基于 WGAN。])

#lead2([一个基本问题])[回顾通用基于散度的优化问题：]

#eq([$ min_(G(dot)) D(Q_Y, Q_(hat(Y))). $])

显然 WGAN 优化 (3.200) 属于上述通用问题。于是一个非常自然的问题出现了：Wasserstein 距离是 $D(dot, dot)$ 的最佳选择吗？换句话说，

#eqn("3.225", $ D^*(dot, dot) = W(dot, dot)? $)

#lead2([一个特殊情形])[为解决该问题，包括我们组在内的几个团队研究了一个最优生成器 $G^*$ 已知的特殊设定。该特殊设定称为高斯线性生成器设定，其中数据 $\{y^((i))\}\_(i=1)^m$ 服从高斯分布，比如：]

#eqn("3.226", $ y^((i)) tilde cal(N)(0, K_Y), quad "其中" K_Y = U Lambda U^T, $)

#pit([], [并且生成器受线性运算约束：])

#eqn("3.227", $ hat(y)^((i)) := G(x^((i))) = G x^((i)), quad "其中" G in RR^(n times k). $)

#pit([], [这里可以对 $x^((i))$ 的分布作出的一个自然假设是：])

#eqn("3.228", $ x^((i)) tilde cal(N)(0, I), $)

#pit([], [因为这样意味着伪造样本也是高斯的，与真实样本的分布类型一致：])

#eqn("3.229", $ hat(y)^((i)) tilde cal(N)(0, EE[(G x^((i)))(G x^((i)))^T]) = cal(N)(0, G G^T). $)

幸运的是，在上述高斯设定下，最优 $G^*$ 是已知的。这里“最优”的含义是在最大化数据似然的意义下，正如我们在 3.2 节讨论交叉熵损失最优性时所采用的那样。事实证明最优 $G^*$ 是执行主成分分析（PCA）的那个：

#eqn("3.230", $ EE[hat(y)^((i)) hat(y)^((i) T)] = G^* G^(** T) = U "diag"(lambda_1, ..., lambda_k, 0, ..., 0) U^T $)

#pit([], [其中 $(lambda_1, ..., lambda_k)$ 表示 $K_Y = U Lambda U^T$ 的 $k$ 个主（最大）特征值#footnote[当 $K_Y$ 未知时如何计算主特征值？现实中常常未知。此时最优方式是计算经验协方差矩阵 $S := 1/m sum_(i=1)^m y^((i)) y^((i) T)$，然后取 $S$ 的 $k$ 个最大特征值。]。])

在通常 $k < n$ 的设定下，PCA 解看起来是有道理的。$G G^T$ 的秩受 $k$ 限制，因此它可能无法完全表示 $K_Y$，因为 $K_Y$ 的秩可以是 $n$。此时能做的最好是使 $G G^T$ 尽可能接近 $K_Y$。一种自然方式是取 $K_Y$ 的 $k$ 个最大特征值构成协方差矩阵。事实证明这是最大化数据似然意义下的最佳方式。其证明将在题 10.4 中探索。

现在在高斯线性生成器特殊设定下，可以提出基本问题 (3.225)：

#eqn("3.231", $ G^* = G_"WGAN"^* = arg min_(G in RR^(n times k)) W(Q_Y, Q_(hat(Y)))? $)

事实证明答案是肯定的。实际上证明并不那么短，因此由于对其他话题的兴趣，这里不证明；如果你感兴趣，可以参阅论文（Cho and Suh, 2019）。

然而，该答案在高斯特殊设定下成立。因此你可能想知道，在数据分布任意的更一般设定下是否也如此。不幸的是，这仍未得到回答。我们相信这是基于 GAN 框架背景下基础而有趣的问题之一。

有人可能认为答案取决于我们考虑的数据分布。这也许是对的，但即便如此也尚未得到回答。因此任何进展都会很有趣。

#lead("展望")[过去两节中，我们推导了 WGAN 优化。下一节将研究如何通过 TensorFlow 实现该优化问题。]
