#import "../template.typ": *

#pset(10)

#prob("10.1", "Goodfellow GAN 中的一个问题")[令]
#eq([$ Q_Y(z) = 1/m quad ("若" z in cal(Y)), quad Q_Y(z) = 0 quad ("若" z in.not cal(Y)); quad Q_(hat(Y))(hat(z)) = 1/m quad ("若" hat(z) in hat(cal(Y))), quad Q_(hat(Y))(hat(z)) = 0 quad ("若" hat(z) in.not hat(cal(Y))). $])
#pit([], [其中 $cal(Y) := \{y^((1)), ..., y^((m))\}$ 和 $hat(cal(Y)) := \{hat(y)^((1)), ..., hat(y)^((m))\}$ 分别表示真实样本和伪造样本集合。])
#li([(a)], [在 3.9 节中我们论证在许多实际设定中 $cal(Y) inter hat(cal(Y)) = emptyset$ (3.241)。解释原因。])
#li([(b)], [假设 (3.241) 成立，证明])
#eqs("3.242", $ "JSD"(Q_Y, Q_(hat(Y))) = log 2. $)
#li([(c)], [在 3.7 节中我们证明 Goodfellow 的原 GAN 在某个假设下可转化为基于 JSD 的优化问题。解释为什么尽管基于 JSD 的优化由于 (3.242) 不能保证良好性能，原 GAN 在实践中却效果良好。])

#prob("10.2", "Wasserstein GAN")[考虑一阶 Wasserstein 距离：]
#eqs("3.243", $ W(Q_Y, Q_(hat(Y))) := min_(Q_(Y, hat(Y))) EE[norm(Y - hat(Y))] $)
#pit([], [其中 $Q_Y$ 和 $Q_(hat(Y))$ 表示真实与伪造样本的经验分布，定义为：])
#eqs("3.244", $ Q_Y(z) = cases(1/m, & "若" z in cal(Y), 0, & "若" z in hat(cal(Y)) without cal(Y)), quad Q_(hat(Y))(hat(z)) = cases(1/m, & "若" hat(z) in hat(cal(Y)), 0, & "若" hat(z) in cal(Y) without hat(cal(Y)).) $)
#pit([], [这里 $Q_(Y, hat(Y))$ 应尊重 $Q_Y$ 和 $Q_(hat(Y))$ 的边际分布。令 $overline(cal(Y)) := cal(Y) union hat(cal(Y))$。])
#li([(a)], [证明 (3.243) 的对偶问题可推导为：])
#eqs("3.245", $ max_(nu, mu) [sum_(z in overline(cal(Y))) Q_Y(z) nu(z) + sum_(hat(z) in overline(cal(Y))) Q_(hat(Y))(hat(z)) mu(hat(z))] : quad nu(z) + mu(hat(z)) <= norm(z - hat(z)) quad forall z, hat(z) in overline(cal(Y)). $)
#li([(b)], [证明对偶问题 (3.245) 等价于如下优化：])
#eqs("3.246", $ max_psi [sum_(z in overline(cal(Y))) Q_Y(z) psi(z) - sum_(hat(z) in overline(cal(Y))) Q_(hat(Y))(hat(z)) psi(hat(z))] : quad |psi(z) - psi(hat(z))| <= norm(z - hat(z)) quad forall z, hat(z) in overline(cal(Y)). $)

#prob("10.3", "二阶 Wasserstein 距离")[考虑二阶 Wasserstein 距离，定义为：]
#eqs("3.247", $ W_2^2(Q_Y, Q_(hat(Y))) := min_(Q_(Y, hat(Y))) EE[norm(Y - hat(Y))^2] $)
#pit([], [其中 $Q_Y$ 和 $Q_(hat(Y))$ 表示真实与伪造样本的经验分布，如 (3.244) 所定义。这里 $Q_(Y, hat(Y))$ 应尊重 $Q_Y$ 和 $Q_(hat(Y))$ 的边际分布。令 $overline(cal(Y)) := cal(Y) union hat(cal(Y))$。])
#li([(a)], [证明])
#eqs("3.248", $ W_2^2(Q_Y, Q_(hat(Y))) = EE[norm(Y)^2] + EE[norm(hat(Y))^2] + 2 min_(Q_(Y, hat(Y))) EE[-hat(Y)^T Y]. $)
#li([(b)], [令])
#eqs("3.249", $ T(Q_Y, Q_(hat(Y))) := min_(Q_(Y, hat(Y))) EE[-hat(Y)^T Y]. $)
#pit([], [证明 (3.249) 的对偶问题可推导为：])
#eqs("3.250", $ d^* := max_(nu, mu) [sum_(z in overline(cal(Y))) Q_Y(z) nu(z) + sum_(hat(z) in overline(cal(Y))) Q_(hat(Y))(hat(z)) mu(hat(z))] : quad nu(z) + mu(hat(z)) <= -hat(z)^T z quad forall z, hat(z) in overline(cal(Y)). $)
#li([(c)], [证明对偶问题 (3.250) 等价于如下优化：])
#eqs("3.251", $ d^(**) := max_(psi(dot) : "凸") [-sum_(z in overline(cal(Y))) Q_Y(z) psi(z) - sum_(hat(z) in overline(cal(Y))) Q_(hat(Y))(hat(z)) hat(psi)(hat(z))] $)
#pit([], [其中])
#eqs("3.252", $ hat(psi)(hat(z)) := max_(z in overline(cal(Y))) \{-psi(z) + hat(z)^T z\} quad forall hat(z) in overline(cal(Y)). $)

#prob("10.4", "高斯线性生成器")[考虑高斯线性生成器设定，其中数据 $\{y^((i))\}\_(i=1)^m$ 服从高斯分布，比如：]
#eqs("3.253", $ y^((i)) tilde cal(N)(0, K_Y) quad "其中" K_Y = U Lambda U^T, $)
#pit([], [并且生成器受线性运算约束：])
#eqs("3.254", $ hat(y)^((i)) := G(x^((i))) = G x^((i)) quad "其中" G in RR^(n times k). $)
#pit([], [假设 $"rank"(K_Y) = n$；$k < n$；并且])
#eqs("3.255", $ x^((i)) tilde cal(N)(0, I). $)
#pit([], [还假设 $x^((i))$ 独立同分布（i.i.d.）；$y^((i))$ 也如此。])
#li([(a)], [证明 $hat(y)^((i))$ 的分布为：])
#eqs("3.256", $ hat(y)^((i)) tilde cal(N)(0, G G^T). $)
#li([(b)], [令 $K := G G^T$。利用特征值分解，将 $K$ 表示为：])
#eqs("3.257", $ K = V Sigma V^T $)
#pit([], [其中 $Sigma := "diag"(sigma_1, ..., sigma_k, 0, ..., 0)$，$V in RR^(n times n)$ 表示酉矩阵。这里 $sigma_i$ 是 $K$ 的特征值。令 $K^dagger := V Sigma^(-1) V^T$ 为 $K$ 的伪逆，其中 $Sigma^(-1)$ 定义为：])
#eqs("3.258", $ Sigma^(-1) := "diag"(sigma_1^(-1), ..., sigma_k^(-1), 0, ..., 0). $)
#pit([], [考虑定义在关于 $G$ 的投影空间上的密度函数])
#eqs("3.259", $ f_(hat(Y))(t) = 1/(sqrt((2 pi)^k |K|)) exp(-1/2 t^T K^dagger t) $)
#pit([], [其中 $t in RR^n$，$|K| := product_(i=1)^k sigma_i$。用样本协方差矩阵 $S := 1/m sum_(i=1)^m y^((i)) y^((i) T)$ 表达])
#eqs("3.260", $ log(product_(i=1)^m f_(hat(Y))(y^((i)))) $)
#li([(c)], [推导使对数似然函数 (3.260) 最大化的最优 $K^* = G^* G^(** T)$。])

#prob("10.5", "均匀线性生成器")[假设 $Y = [Y_1, Y_2]^T$ 是二维随机向量，其中 $Y_i$ 独立同分布（i.i.d.）$tilde "Unif"[0, 1]$，即概率密度函数 $f_(Y_i)(y) = 1$ 对 $y in [0, 1]$，$i in \{1, 2\}$。令 $X tilde "Unif"[0, 1]$，且与 $Y$ 独立。令 $hat(Y) = [g_1 X, g_2 X]^T$，其中 $g_1, g_2 in RR$。令 $f_(hat(Y))(dot)$ 为关于 $hat(Y)$ 的概率密度函数。某学生声称 $"JSD"(f_Y, f_(hat(Y)))$ 与我们如何选择 $(g_1, g_2)$ 无关。证明或反驳该说法。])

#prob("10.6", "判断题")[
#li([(a)], [令 $\{y^((i))\}\_(i=1)^m$ 和 $\{hat(y)^((i))\}\_(i=1)^m$ 为生成建模中的真实与伪造样本。令 $cal(Y) := \{y^((1)), ..., y^((m))\}$，$hat(cal(Y)) := \{hat(y)^((1)), ..., hat(y)^((m))\}$。假设 $|cal(Y)| = |hat(cal(Y))| = m$ 且 $cal(Y) inter hat(cal(Y)) = emptyset$。那么真实与伪造样本经验分布之间的 Jensen-Shannon 散度与生成器函数 $G(dot)$ 无关，即 $"JSD"(Q_Y, Q_(hat(Y)))$ 不随 $G(dot)$ 改变。])
#li([(b)], [考虑高斯线性生成器设定，其中数据 $\{y^((i))\}\_(i=1)^m$ 服从高斯分布，比如 $y^((i)) tilde cal(N)(0, K_Y)$，其中 $y^((i)) in RR^n$ 且 $K_Y$ 满秩；生成器受线性运算 $hat(y)^((i)) = G x^((i))$ 约束，其中 $G in RR^(n times k)$，$x^((i)) in RR^k$。假设 $k < n$ 且 $x^((i)) tilde cal(N)(0, I)$。还假设 $x^((i))$ i.i.d.；$y^((i))$ 也如此。考虑 $m -> infinity$ 的区间。那么在该设定下，Wasserstein GAN 可以产生最大化数据似然（概率密度函数）的最优 $G$。])
#li([(c)], [假设 $Y = [Y_1, Y_2]^T$ 是二维随机向量，其中 $Y_i$ i.i.d. $tilde "Unif"[0, 1]$，即 $f_(Y_i)(y) = 1$ 对 $y in [0, 1]$。令 $X tilde "Unif"[0, 1]$，与 $Y$ 独立。令 $tilde(Y) = [g_1 X, g_2 X]^T$，其中 $g_i in RR$。考虑 $"KLD"(f_Y, f_(tilde(Y)))$ 和 $"JSD"(f_Y, f_(tilde(Y)))$。二者都与 $(g_1, g_2)$ 的值无关。])]
