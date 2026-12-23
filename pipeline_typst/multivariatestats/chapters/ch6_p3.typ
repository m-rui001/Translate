#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 3, outlined: true, bookmarked: true)[6.3.4　$Sigma$ 未知时检验 $mu_1 = dots.c = mu_p$：实 Gaussian 情形]

设 $p times 1$ 向量 $X_j ~ N_p (mu, Sigma)$，$Sigma > O$，$j = 1, dots, n$，$X_j$ 相互独立分布。将全 1 向量记为 $J$，$J' = (1, dots, 1)$，并令 $A$ 为与 $J$ 正交的向量，使得 $A' J = 0$。例如，当 $p$ 为偶数时可取
#ceq($ A = mat(1; -1; dots.v; 1; -1), quad "当" p "为偶数"; quad A = mat(1; -1; dots.v; 1; -2; 1) quad "或" quad A = mat(1; -1; dots.v; -1; 0) quad "当" p "为奇数". $)
若 $A$ 的最后一个分量为零，则忽略 $X_j$ 的最后一个分量。令 $y_j = A' X_j$，$j = 1, dots, n$，且 $y_j$ 相互独立分布。则 $y_j ~ N_1 (A' mu, A' Sigma A)$，$A' Sigma A > O$，是均值 $A' mu$、方差 $A' Sigma A$ 的一元正态变量。考虑由 $X_j$ 构成的 $p times n$ 样本矩阵，即 $X = (X_1, dots, X_n)$。设 $X_j$ 的样本平均为 $overline(X) = 1/n (X_1 + dots.c + X_n)$，$overline(X) = (overline(X), dots, overline(X))$。则样本乘积和矩阵 $S = (X - overline(X))(X - overline(X))'$。考虑 $1 times n$ 向量 $Y = (y_1, dots, y_n) = (A' X_1, dots, A' X_n) = A' X$，$overline(y) = 1/n (y_1 + dots.c + y_n) = A' overline(X)$，$sum_(j=1)^n (y_j - overline(y))^2 = A' (X - overline(X))(X - overline(X))' A = A' S A$。设原假设为
#ceq($ H_o : mu_1 = dots.c = mu_p = nu, quad nu "未知", mu = (mu_1, dots, mu_p)'. $)
于是 $H_o$ 即 $A' mu = nu A' J = 0$。$y_1, dots, y_n$ 的联合密度（记为 $L$）为
#ceq($ L = product_(j=1)^n e^(-(y_j - A' mu)^2/(2 A' Sigma A))/((2 pi)^(1/2) [A' Sigma A]^(1/2)) = e^(-1/(2 A' Sigma A) sum_(j=1)^n (y_j - A' mu)^2)/((2 pi)^(n/2) [A' Sigma A]^(n/2)) $)
#ceq($ = e^(-1/(2 A' Sigma A) {A' S A + n A' (overline(X) - mu)(overline(X) - mu)' A})/((2 pi)^(n p/2) [A' Sigma A]^(n/2)), quad "(i)" $)
其中使用了 $sum_(j=1)^n (y_j - A' mu)^2 = sum_(j=1)^n (y_j - overline(y) + overline(y) - A' mu)^2 = sum_(j=1)^n (y_j - overline(y))^2 + n (overline(y) - A' mu)^2 = sum_(j=1)^n A' (X_j - overline(X))(X_j - overline(X))' A + n A' (overline(X) - mu)(overline(X) - mu)' A = A' S A + n A' (overline(X) - mu)(overline(X) - mu)' A$。下面确定 $mu$ 与 $Sigma$ 的 MLE。我们有
#ceq($ ln L = -n/2 ln(2 pi) - n/2 ln(A' Sigma A) - 1/(2 A' Sigma A) [A' S A + n A' (overline(X) - mu)(overline(X) - mu)' A]. $)
对 $mu_1$ 求 $ln L$ 的导数并令其等于零，得
#ceq($ partial/(partial mu_1) ln L = 0 => n A' [partial/(partial mu_1) {overline(X) overline(X)' - overline(X) mu' - mu overline(X)' + mu mu'}] A = O $)
#ceq($ => n A' [-overline(X) mat(1, 0, dots.c, 0) - mat(1; 0; dots.v; 0) overline(X)' + mat(1; 0; dots.v; 0) mu' + mu mat(1, 0, dots.c, 0)] A = O $)
#ceq($ => 2 a_1 A' (overline(X) - mu) = 0 => hat(mu) = overline(X), quad "(ii)" $)
因为该方程对每个 $mu_j$，$j = 1, dots, p$ 成立，且 $A = (a_1, dots, a_p)'$，$a_j != 0$，$j = 1, dots, p$，$A$ 固定。另外 $(overline(X) - mu)(overline(X) - mu)' = overline(X) overline(X)' - overline(X) mu' - mu overline(X)' + mu mu'$。现在考虑在 $hat(mu) = overline(X)$ 处对 $Sigma$ 的某个元素（比如 $sigma_11$）求 $ln L$ 的导数：
#ceq($ partial/(partial sigma_11) ln L = 0 => - (2 n a_1^2 sigma_11)/(2 A' Sigma A) + (A' S A)/(2 (A' Sigma A)^2) (2 a_1^2 sigma_11) = 0 => A' hat(Sigma) A = (A' S A)/n $)
对 $Sigma$ 中每个元素均成立，因此 $hat(Sigma) = 1/n S$。于是
#ceq($ max_Omega L = (e^(-n/2) n^(n/2))/((A' S A)^(n/2)). quad "(iii)" $)
在 $H_o$ 下 $A' mu = 0$，因而 $H_o$ 下的最大值为
#ceq($ max_(H_o) L = (e^(-n/2) n^(n/2))/([A' (S + n overline(X) overline(X)') A]^(n/2)). quad "(iv)" $)
相应地，$lambda$ 准则为
#eqn("6.3.10", $ lambda = frac((A' S A)^(n/2), [A' (S + n overline(X) overline(X)') A]^(n/2)) = frac(1, [1 + n (A' overline(X) overline(X)' A)/(A' S A)]^(n/2)). $)
我们对 $lambda$ 的小值或对 $u equiv n (A' overline(X) overline(X)' A)/(A' S A)$ 的大值拒绝 $H_o$，其中 $overline(X)$ 与 $S$ 独立分布。注意到 $S ~ W_p (n - 1, Sigma)$，$Sigma > O$，$overline(X) ~ N_p (mu, 1/n Sigma)$，$Sigma > O$，我们有
#ceq($ n/(A' Sigma A) A' overline(X) overline(X)' A ~ chi_1^2, quad (A' S A)/(A' Sigma A) ~ chi_(n - 1)^2. $)
因此 $(n - 1) u$ 是自由度为 1 与 $n - 1$ 的 $F$ 统计量，只要
#eqn("6.3.11", $ v equiv n (n - 1) (A' overline(X) overline(X)' A)/(A' S A) >= F_(1, n - 1, alpha), quad P r{F_(1, n - 1) >= F_(1, n - 1, alpha)} = alpha, $)
就应拒绝原假设。

#exmp("6.3.4")[考虑实二元 Gaussian 总体 $N_2 (mu, Sigma)$，其中 $Sigma > O$ 未知。我们想检验假设 $H_o : mu_1 = mu_2$，$mu = (mu_1, mu_2)'$，即在该原假设下 $mu_1 - mu_2 = 0$。设样本如例 6.3.3 所指定的 $X_1, X_2, X_3, X_4$。令 $A' = (1, -1)$，则在 $H_o$ 下 $A' mu = 0$。使用与例 6.3.3 第一个样本相同的观测向量，$A' X_1 = (1)$，$A' X_2 = (-2)$，$A' X_3 = (-1)$，$A' X_4 = (0)$。令 $y_j = A' X_j$，则 $y_j$ 的观测为 $(1, -2, -1, 0)$，即 $A' X = A' [X_1, X_2, X_3, X_4] = [1, -2, -1, 0]$。如例 6.3.3 第一部分所计算的样本乘积和矩阵为
#ceq($ S_1 = 1/16 mat(64, 32; 32, 80) => A' S_1 A = 1/16 mat(1, -1) mat(64, 32; 32, 80) vec(1, -1) = 80/16 = 5. $)
我们的检验统计量为
#ceq($ v = n (n - 1) (A' overline(X) overline(X)' A)/(A' S_1 A) ~ F_(1, n - 1), quad n = 4. $)
设显著性水平 $alpha = 0.05$。$A' overline(X) overline(X)' A$、$A' S_1 A$、$v$ 的观测值以及 $F_(1, n - 1, alpha)$ 的表列临界值如下：
#ceq($ A' overline(X) overline(X)' A = 1/4; quad A' S_1 A = 80/16 = 5; quad v = 4(3) frac(1/4, 5) = 0.6; quad F_(1, n - 1, alpha) = F_(1, 3, 0.05) = 10.13. $)
由于 $0.6 < 10.13$，不拒绝 $H_o$。]

#heading(level: 3, outlined: true, bookmarked: true)[6.3.5　$Sigma$ 未知时检验 $H_o : mu_1 = dots.c = mu_p$ 的似然比检验]

在 $N_p (mu, Sigma)$ 总体的整个参数空间中，$mu$ 由样本平均 $overline(X)$ 估计，且如前所确定，似然函数的最大值为
#ceq($ max_Omega L = (e^(-n p/2) n^(n p/2))/((2 pi)^(n p/2) |S|^(n/2)), quad "(i)" $)
其中 $S$ 为样本乘积和矩阵，$n$ 为样本容量。在假设 $H_o : mu_1 = dots.c = mu_p = nu$（$nu$ 未知）下，$nu$ 由 $hat(nu) = 1/(n p) sum_(i, j) x_(i j) = 1/p J' overline(X)$ 估计，$J' = (1, dots, 1)$，$p times 1$ 样本向量 $X_j = (x_(1 j), dots, x_(p j))'$，$j = 1, dots, n$，相互独立分布。因此在原假设 $H_o$ 下，总体协方差矩阵由 $1/n (S + n (overline(X) - hat(mu))(overline(X) - hat(mu))')$ 估计，并且按推导 (6.3.3) 的方式，$lambda$ 准则化为
#eqn("6.3.12", $ lambda = frac(|S|^(n/2), |S + n (overline(X) - hat(mu))(overline(X) - hat(mu))'|^(n/2)), $)
#eqn("6.3.13", $ = frac(1, (1 + u)^(n/2)), quad u = n (overline(X) - hat(mu))' S^(-1) (overline(X) - hat(mu)). $)
鉴于 (6.3.13) 中 $u$ 的结构，如 6.3.1 节所解释，可将 Gaussian 总体协方差矩阵 $Sigma$ 取为单位矩阵 $I$。注意
#ceq($ (overline(X) - hat(mu)) = (overline(X) - 1/p J J' overline(X)) = (I - 1/p J J') overline(X), quad "(ii)" $)
其中 $I - 1/p J J'$ 是秩为 $p - 1$ 的幂等矩阵；因此存在正交矩阵 $P$，$P' P = I$，$P P' = I$，使得
#ceq($ I - 1/p J J' = P' mat(I_(p - 1), O; O, 0) P => sqrt(n) (overline(X) - hat(mu)) = sqrt(n) (I - 1/p J J') overline(X) = P' mat(I_(p - 1), O; O, 0) sqrt(n) P overline(X) = P' vec(V_1, 0), $)
其中 $V_1$ 是相关向量的前 $p - 1$ 个分量。则作为检验统计量的二次型 $u$ 化为
#ceq($ u = n (overline(X) - hat(mu))' S^(-1) (overline(X) - hat(mu)) = [V_1', 0] S^(-1) vec(V_1, 0) = V_1' S^(11) V_1, quad S^(-1) = mat(S^(11), S^(12); S^(21), S^(22)). $)
注意到检验统计量 $u$ 与定理 6.3.1 中的 $u$ 具有相同结构，只是 $p$ 换成了 $p - 1$。因此 $u = n (overline(X) - hat(mu))' S^(-1) (overline(X) - hat(mu))$ 分布为参数是 $((p - 1))/2$ 与 $(n - (p - 1))/2$ 的实标量 2 型 beta 变量，从而 $(n - p + 1)/(p - 1) u ~ F_(p - 1, n - p + 1)$。因此检验准则为
#eqn("6.3.14", $ "拒绝" H_o "，若" frac(n - p + 1, p - 1) u "的观测值" >= F_(p - 1, n - p + 1, alpha), quad P r{F_(p - 1, n - p + 1) >= F_(p - 1, n - p + 1, alpha)} = alpha. $)

#exmp("6.3.5")[设总体为 $N_2 (mu, Sigma)$，$Sigma > O$，$mu = (mu_1, mu_2)'$，原假设为 $H_o : mu_1 = mu_2 = nu$，其中 $nu$ 与 $Sigma$ 未知。如例 6.3.3 所指定的样本值为
#ceq($ X_1 = vec(1, 0), quad X_2 = vec(-1, 1), quad X_3 = vec(1, 2), quad X_4 = vec(-1, -1) => overline(X) = 1/4 vec(0, 2). $)
$H_o$ 下 $mu$ 的极大似然估计为
#ceq($ hat(mu) = 1/p J J' overline(X), quad J = vec(1, 1), $)
且
#ceq($ (overline(X) - hat(mu)) = (I - 1/p J J') overline(X) = (I - 1/2 mat(1, 1; 1, 1)) vec(0, 1/2) = 1/4 vec(-1, 1). $)
如前所计算，样本乘积和矩阵为
#ceq($ S_1 = 1/4^2 mat(64, 32; 32, 80) => S_1^(-1) = 16/4096 mat(80, -32; -32, 64) = 1/256 mat(80, -32; -32, 64); quad n = 4, p = 2. $)
检验统计量 $v$ 及其观测值为
#ceq($ v = (n - p + 1)/(p - 1) n (overline(X) - hat(mu))' S_1^(-1) (overline(X) - hat(mu)) ~ F_(p - 1, n - p + 1) = F_(1, 3) $)
#ceq($ = ((4 - 2 + 1))/((2 - 1)) (4) 1/4^2 mat(-1, 1) 1/256 mat(80, -32; -32, 64) vec(-1, 1) &= ((3)(4))/(4^2 (256)) [(-1)^2 (80) + (1)^2 (64) - 2(32)(-1)(1)] \
    &= 0.61. $)
在显著性水平 $alpha = 0.05$ 下，表列临界值 $F_(1, 3, 0.05)$ 为 $10.13$，由于观测值 $0.61$ 小于 $10.13$，不拒绝 $H_o$。]

#heading(level: 2, outlined: true, bookmarked: true)[6.4　总体协方差矩阵的假设检验]

设 $p times 1$ 独立向量 $X_j$，$j = 1, dots, n$，具有 $p$ 元实非奇异 $N_p (mu, Sigma)$ 分布，$p times n$ 矩阵 $X = (X_1, dots, X_n)$ 为样本矩阵。将样本平均记为 $overline(X) = 1/n (X_1 + dots.c + X_n)$，令 $overline(X) = (overline(X), dots, overline(X))$，其每个列向量都等于 $overline(X)$，样本乘积和矩阵为 $S = (X - overline(X))(X - overline(X))'$。我们已经建立 $S$ 服从自由度为 $m = n - 1$ 的 Wishart 分布，即 $S ~ W_p (m, Sigma)$，$Sigma > O$。令 $S_mu = (X - M)(X - M)'$，其中 $M = (mu, dots, mu)$，其每个列都是 $p times 1$ 向量 $mu$，则 $S_mu ~ W_p (n, Sigma)$，$Sigma > O$，其自由度数为 $n$ 本身，而 $S$ 的自由度数为 $m = n - 1$。考虑假设 $H_o : Sigma = Sigma_o$，其中 $Sigma_o$ 是给定已知矩阵，$mu$ 未指定。则整个参数空间中 $mu$ 与 $Sigma$ 的 MLE 为 $hat(mu) = overline(X)$ 与 $hat(Sigma) = 1/n S$，样本值 $X_1, dots, X_n$ 的联合密度（记为 $L$）为
#eqn("6.4.1", $ L = e^(-1/2 "tr"(Sigma^(-1) S) - n/2 (overline(X) - mu)' Sigma^(-1) (overline(X) - mu))/((2 pi)^(n p/2) |Sigma|^(n/2)). $)
因此，如前所确定，$L$ 在参数空间 ${(mu, Sigma) | Sigma > O}$ 中的最大值为
#ceq($ max_Omega L = (n^(n p/2) e^(-n p/2))/((2 pi)^(n p/2) |S|^(n/2)), quad "(i)" $)
而原假设 $H_o : Sigma = Sigma_o$ 下 $L$ 的最大值由
#ceq($ max_(H_o) L = e^(-1/2 "tr"(Sigma_o^(-1) S))/((2 pi)^(n p/2) |Sigma_o|^(n/2)) quad "(ii)" $)
给出。于是 $lambda$ 准则为
#eqn("6.4.2", $ lambda = e^(n p/2)/n^(n p/2) |Sigma_o^(-1) S|^(n/2) e^(-1/2 "tr"(Sigma_o^(-1) S)). $)
令 $u = lambda^(2/n)$，
#eqn("6.4.3", $ u = e^p/n^p |Sigma_o^(-1) S| e^(-1/n "tr"(Sigma_o^(-1) S)), $)
我们会对 $u$ 的小值拒绝 $H_o$，因为它是 $lambda$ 的单调递增函数；这意味着当 $"tr"(Sigma_o^(-1) S)$ 取大值时应当拒绝原假设，因为当自变量大时指数函数支配多项式函数。下面确定 $w = "tr"(Sigma_o^(-1) S)$ 的分布，其参数为 $s$ 的 Laplace 变换为
#ceq($ L_w (s) = EE[e^(-s w)] = EE[e^(-s "tr"(Sigma_o^(-1) S))]. quad "(iii)" $)
这可通过对 $S$ 的密度积分来计算；当 $mu$ 由估计量代替时，$S$ 具有自由度 $m = n - 1$ 的 Wishart 分布：
#ceq($ L_w (s) = 1/(2^(m p/2) Gamma_p (m/2) |Sigma|^(m/2)) integral_(S > O) |S|^(m/2 - (p + 1)/2) e^(-1/2 "tr"(Sigma^(-1) S) - s "tr"(Sigma_o^(-1) S)) d S. quad "(iv)" $)
指数部分为 $-1/2 "tr"(Sigma^(-1) S) - s "tr"(Sigma_o^(-1) S) = -1/2 "tr"[(Sigma^(-1/2) S Sigma^(-1/2))(I + 2 s Sigma^(1/2) Sigma_o^(-1) Sigma^(1/2))]$，因此
#eqn("6.4.4", $ L_w (s) = |I + 2 s Sigma^(1/2) Sigma_o^(-1) Sigma^(1/2)|^(-m/2). $)
#heading(level: 4, outlined: true, bookmarked: true)[零假设情形 $Sigma = Sigma_o$]
此情形下 $Sigma^(1/2) Sigma_o^(-1) Sigma^(1/2) = I$，于是
#eqn("6.4.5", $ L_w (s) = |I + 2 s I|^(-m/2) = (1 + 2 s)^(-m p/2) => w ~ chi_(m p)^2. $)
因此检验准则为
#eqn("6.4.6", $ "拒绝" H_o "，若" w >= chi_(m p, alpha)^2, quad P r{chi_(m p)^2 >= chi_(m p, alpha)^2} = alpha. $)
当 $mu$ 已知时，用它代替其 MLE 来确定 $S_mu$，所得准则为：只要观测值 $w_mu = "tr"(Sigma_o^(-1) S_mu) >= chi_(n p, alpha)^2$ 即拒绝 $H_o$，其中 $n$ 为样本容量。这些结果总结为如下定理。

#thm("6.4.1")[设原假设为 $H_o : Sigma = Sigma_o$（给定），$w = "tr"(Sigma_o^(-1) S)$，其中 $S$ 为样本乘积和矩阵。则当使用 $mu$ 的估计 $hat(mu) = overline(X)$ 计算 $S$ 时，$w = "tr"(Sigma_o^(-1) S)$ 的零分布为自由度 $(n - 1) p$ 的实标量卡方分布；当 $mu$ 已指定时，$w$ 服从自由度 $n p$ 的卡方分布，其中 $n$ 为样本容量。]

#heading(level: 4, outlined: true, bookmarked: true)[$w$ 的非零密度]
$w$ 的非零密度可由 (6.4.4) 得到。设 $lambda_1, dots, lambda_p$ 为 $Sigma^(1/2) Sigma_o^(-1) Sigma^(1/2)$ 的特征值。则 (6.4.4) 中的 $L_w (s)$ 可重新表达为
#eqn("6.4.7", $ L_w (s) = product_(j=1)^p (1 + 2 lambda_j s)^(-m/2). $)
这是形如 $w = lambda_1 w_1 + dots.c + lambda_p w_p$ 的变量的 Laplace 变换，其中 $w_1, dots, w_p$ 是相互独立分布的实标量卡方随机变量，每个具有 $m = n - 1$ 个自由度，$lambda_j > 0$，$j = 1, dots, p$。卡方随机变量的线性组合的分布对应于二次型的分布；关于其密度函数的显式表示，读者可参考 Mathai 与 Provost (1992)。

#note("6.4.1")[若总体均值 $mu$ 已知，则可用 $mu$ 代替样本平均来确定 $S_mu$，此时在上述讨论中应使用样本容量 $n$ 代替 $m = n - 1$。]

#heading(level: 3, outlined: true, bookmarked: true)[6.4.1　$lambda$ 的任意矩]

由 (6.4.2)，实非奇异 $N_p (mu, Sigma)$ 总体中检验 $H_o : Sigma = Sigma_o$（给定）的 $lambda$ 准则的 $h$ 阶矩如下求得：
#ceq($ lambda^h = e^(n p h/2)/n^(n p h/2) |Sigma_o^(-1)|^(n h/2) |S|^(n h/2) e^(-h/2 "tr"(Sigma_o^(-1) S)) => $)
#ceq($ EE[lambda^h] = e^(n p h/2)/(n^(n p h/2) 2^((n - 1) p/2) |Sigma_o|^(n h/2) |Sigma|^((n - 1)/2) Gamma_p ((n - 1)/2)) integral_(S > O) |S|^(n h/2 + (n - 1)/2 - (p + 1)/2) e^(-1/2 "tr"(Sigma^(-1) S) - h/2 "tr"(Sigma_o^(-1) S)) d S $)
#ceq($ = (e^(n p h/2) 2^(p (n h/2 + (n - 1)/2)) Gamma_p (n h/2 + (n - 1)/2))/(n^(n p h/2) 2^((n - 1) p/2) |Sigma_o|^(n h/2) |Sigma|^((n - 1)/2) Gamma_p ((n - 1)/2)) |Sigma^(-1) + h Sigma_o^(-1)|^(-(n h/2 + (n - 1)/2)) $)
#eqn("6.4.8", $ = e^(n p h/2) 2/n^(n p h/2) |Sigma|^(n h/2)/|Sigma_o|^(n h/2) (Gamma_p (n h/2 + (n - 1)/2))/(Gamma_p ((n - 1)/2)) |I + h Sigma Sigma_o^(-1)|^(-(n h/2 + (n - 1)/2)) $)
对 $"Re"(n h/2 + (n - 1)/2) > (p - 1)/2$，$I + h Sigma Sigma_o^(-1) > O$。在 $H_o : Sigma = Sigma_o$ 下，有 $|I + h Sigma Sigma_o^(-1)|^(-(n h/2 + (n - 1)/2)) = (1 + h)^(-p (n h/2 + (n - 1)/2))$。因此 $h$ 阶零矩为
#eqn("6.4.9", $ EE[lambda^h | H_o] = e^(n p h/2) 2/n^(n p h/2) (Gamma_p ((n h + n - 1)/2))/(Gamma_p ((n - 1)/2)) (1 + h)^(-p (n h/2 + (n - 1)/2)) $)
对 $"Re"(n h/2 + (n - 1)/2) > (p - 1)/2$ 成立。

#heading(level: 3, outlined: true, bookmarked: true)[6.4.2　检验 $H_o : Sigma = Sigma_o$ 时 $-2 ln lambda$ 的渐近分布]

我们来确定 $-2 ln lambda$ 的渐近分布，其中 $lambda$ 是实非奇异 $N_p (mu, Sigma)$ 总体中检验 $H_o : Sigma = Sigma_o$（指定）的似然比统计量，$n -> infinity$，$n$ 为样本容量。该分布可通过展开 (6.4.9) 中出现的两个实矩阵变量 gamma 函数，并应用 (6.5.14) 给出的 Stirling 近似公式来确定：令分子 gamma 函数中的 $n/2 (1 + h) -> infinity$，分母 gamma 函数中的 $n/2 -> infinity$。于是有
#ceq($ (Gamma_p (n h/2 + (n - 1)/2))/(Gamma_p ((n - 1)/2)) = product_(j=1)^p (Gamma (n/2 (1 + h) - 1/2 - (j - 1)/2))/(Gamma (n/2 - 1/2 - (j - 1)/2)) $)
#ceq($ -> product_(j=1)^p [((2 pi)^(1/2) [n/2 (1 + h)]^(n/2 (1 + h) - 1/2 - j/2) e^(-n/2 (1 + h)))/((2 pi)^(1/2) [n/2]^(n/2 - 1/2 - j/2) e^(-n/2))] $)
#ceq($ = (n/2)^(n p h/2) e^(-n p h/2) (1 + h)^(n p/2 (1 + h) - p/2 - p(p + 1)/4). $)
因此，由 (6.4.9)
#eqn("6.4.10", $ EE[lambda^h | H_o] -> (1 + h)^(-p(p + 1)/4) quad (n -> infinity), $)
其中 $(1 + h)^(-p(p + 1)/4)$ 是 $y ~ chi_(p(p + 1)/2)^2$ 时 $e^(-y/2)$ 分布的 $h$ 阶矩。因此在 $H_o$ 下，当 $n -> infinity$ 时 $-2 ln lambda -> chi_(p(p + 1)/2)^2$。关于导致渐近正态性的一般程序，见 Mathai (1982)。

#thm("6.4.2")[设 $lambda$ 为实非奇异 $N_p (mu, Sigma)$ 分布协方差矩阵上检验 $H_o : Sigma = Sigma_o$（给定）的似然比统计量，则 $-2 ln lambda$ 的零分布当样本容量趋于 $infinity$ 时渐近为自由度 $p(p + 1)/2$ 的实标量卡方随机变量分布，其中 $n$ 表示样本容量。该自由度个数也等于原假设所约束的参数个数。]

#note("6.4.2")[Sugiura 与 Nagao (1968) 证明了基于 (6.4.2) 所指定统计量 $lambda$ 的检验是有偏的，而将 (6.4.2) 中的样本容量 $n$ 替换为自由度 $n - 1$ 后则变为无偏。相应地，随后对 $-2 ln lambda_1$ 计算百分位点，其中 $lambda_1$ 是 (6.4.2) 中给出的统计量 $lambda$ 以 $n - 1$ 代替 $n$ 所得的统计量。Korin (1968)、Davis (1971) 以及 Nagarsenker 与 Pillai (1973) 计算了该检验统计量的 5% 与 1% 百分位点。Davis 与 Field (1971) 给出了 $p = 2(1)10$ 与 $n = 6(1)30(5)50, 60, 120$ 的百分位点，Korin (1968) 给出了 $p = 2(1)10$ 的百分位点。]

#exmp("6.4.1")[取与例 6.3.1 相同的三元实 Gaussian 总体 $N_3 (mu, Sigma)$，$Sigma > O$ 与相同的数据，以便利用中间计算。样本容量为 5，样本值如下：
#ceq($ X_1 = mat(1; 1; 1), quad X_2 = mat(1; 0; -1), quad X_3 = mat(-1; 1; 2), quad X_4 = mat(-2; 1; 2), quad X_5 = mat(2; -1; 0), $)
样本平均与样本乘积和矩阵为
#ceq($ overline(X) = 1/5 mat(1; 2; 4), quad S = 1/5^2 mat(270, -110, -170; -110, 80, 85; -170, 85, 170). $)
考虑假设 $Sigma = Sigma_o$，其中
#ceq($ Sigma_o = mat(2, 0, 0; 0, 3, -1; 0, -1, 2) => |Sigma_o| = 10, quad "Cof"(Sigma_o) = mat(5, 0, 0; 0, 4, 2; 0, 2, 6); $)
#ceq($ Sigma_o^(-1) = ("Cof"(Sigma_o))/|Sigma_o| = 1/10 mat(5, 0, 0; 0, 4, 2; 0, 2, 6); $)
#ceq($ "tr"(Sigma_o^(-1) S) = 1/((10)(5^2)) "tr" {mat(5, 0, 0; 0, 4, 2; 0, 2, 6) mat(270, -110, -170; -110, 80, 85; -170, 85, 170)} $)
#ceq($ = 1/((10)(5^2)) [5(270) + (4(80) + 2(85)) + (2(85) + 6(170))] = 12.12; quad n = 5, p = 3. $)
在显著性水平 $alpha = 0.05$ 下检验原假设。检验统计量 $w$ 的分布与表列临界值如下：
#ceq($ w = "tr"(Sigma_o^(-1) S) ~ chi_((n - 1) p)^2 = chi_12^2; quad chi_(12, 0.05)^2 = 21.03. $)
由于观测值 $12.12 < 21.03$，不拒绝 $H_o$。当 $n -> infinity$ 时，$-2 ln lambda$ 的渐近分布为 $chi_(p(p + 1)/2)^2 = chi_6^2$，其中 $lambda$ 是似然比准则统计量。由于 $chi_(6, 0.05)^2 = 12.59$ 且 $12.59 > 12.12$，当 $n -> infinity$ 时仍不拒绝 $H_o$。]

#heading(level: 3, outlined: true, bookmarked: true)[6.4.3　Wilks 广义方差概念下的检验]

广义方差的概念已在第 5 章解释。样本广义方差就是样本乘积和矩阵 $S$ 的行列式。当总体为 $p$ 元 Gaussian 时，第 5 章已经证明 $S$ 服从自由度为 $m = n - 1$ 的 Wishart 分布（$n$ 为样本容量），参数矩阵 $Sigma > O$ 为总体协方差矩阵。当总体为多元正态时，若干类型的假设检验都涉及样本广义方差。第一作者给出了此类检验的精确分布，见 Mathai (1972a,b) 以及 Mathai 与 Rathie (1971)。
