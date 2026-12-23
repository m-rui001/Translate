#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 2, outlined: true, bookmarked: true)[8.3a　奇异复情形]

实情形中所用的矩阵运算同样适用于复域。下列结果与定理 8.3.1 平行：

#thm("8.3a.1")[设 $p times p$ 矩阵 $A = A^* >= O$ 为秩 $r < p$ 的 Hermitian 半正定矩阵，其中 $A^*$ 表示 $A$ 的共轭转置。则 $A$ 可表示为 $A = A_1 A_1^*$，其中 $A_1$ 为 $p times r$（$r < p$）的秩 $r$ 矩阵，即 $A_1$ 的所有列线性无关。]

复情形中 Wishart 矩阵的推导也可由复 Gaussian 分布得到。前面各章已将 Wishart 密度作为矩阵变量 gamma 密度的特例在实域与复域中导出。设 $p times 1$ 复向量 $tilde(X)_j$（$j = 1, dots, n$）独立分布为 $p$ 元复 Gaussian 随机变量，均值向量为零，共同协方差矩阵为 Hermitian 正定，即 $tilde(X)_j ~^"iid" tilde(N)_p (O, Sigma)$，$Sigma = Sigma^* > O$，$j = 1, dots, n$。令 $p times n$ 矩阵 $tilde(X) = [tilde(X)_1, dots, tilde(X)_n]$ 为来自此复 Gaussian 总体的简单随机样本矩阵。则 $tilde(X)$ 的密度（记作 $tilde(f) (tilde(X))$）为
#eqn("8.3a.1", $ tilde(f) (tilde(X)) = (e^(-sum_(j=1)^n tilde(X)_j^* Sigma^(-1) tilde(X)_j))/(pi^(n p) |det(Sigma)|^n) = (e^(-"tr"(Sigma^(-1) tilde(X) tilde(X)^*)))/(pi^(n p) |det(Sigma)|^n), $)
对 $n >= p$。令 $p times p$ Hermitian 正定矩阵 $tilde(X) tilde(X)^* = tilde(W)$。对 $n >= p$，由定理 4.2a.3 有
#eqn("8.3a.2", $ d tilde(X) = pi^(n p)/(tilde(Gamma)_p (n)) |det(tilde(W))|^(n - p) d tilde(W) $)
其中 $d tilde(X) = d Y_1 ∧ d Y_2$，$tilde(X) = Y_1 + i Y_2$，$i = sqrt(-1)$，$Y_1, Y_2$ 为实 $p times n$ 矩阵。由 (8.3a.1) 与 (8.3a.2)，$tilde(W)$ 的密度（记作 $tilde(f)_1 (tilde(W))$）为
#eqn("8.3a.3", $ tilde(f)_1 (tilde(W)) = (|det(tilde(W))|^(n - p) e^(-"tr"(Sigma^(-1) tilde(W))))/(tilde(Gamma)_p (n) |det(Sigma)|^n), quad tilde(W) = tilde(W)^* > O, quad n >= p, $)
且在别处为零；这是自由度为 $n$、参数矩阵为 $Sigma > O$ 的复 Wishart 密度，记作 $tilde(W) ~ tilde(W)_p (n, Sigma)$，$Sigma > O$，$n >= p$。若 $tilde(X)_j ~ tilde(N)_p (tilde(mu), Sigma)$，$Sigma > O$，则令 $overline(tilde(X)) = 1/n (tilde(X)_1 + dots.c + tilde(X)_n)$，$overline(tilde(X))_m = (overline(tilde(X)), dots, overline(tilde(X)))$，
#eqn("8.3a.4", $ tilde(W) = (tilde(X) - overline(tilde(X))_m)(tilde(X) - overline(tilde(X))_m)^*, $)
有 $tilde(W) ~ tilde(W)_p (n - 1, Sigma)$，$n - 1 >= p$，$Sigma > O$；或者说 $tilde(W)$ 的自由度为 $n - 1$ 而非 $n$，通过减去样本均值消去了 $tilde(mu) != O$。本节余下部分讨论 $n < p$（即奇异情形）时 $tilde(X) tilde(X)^*$ 的分布。像实情形那样处理，有
#eqn("8.3a.5", $ det(I_p - tilde(X) tilde(X)^*) = det(I_r - tilde(X)^* tilde(X)) $)
其中 $tilde(X) tilde(X)^* >= O$ 为 $p times p$，而 $tilde(X)^* tilde(X)$ 为 $r times r$（$r < p$）且 $> O$。于是有如下结果：

#thm("8.3a.2")[令 $tilde(T)_1 = tilde(X) tilde(X)^*$，$tilde(T)_2 = tilde(X)^* tilde(X)$。则 $tilde(T)_2$ 的特征值全为实正数，$tilde(T)_1$ 的非零特征值与 $tilde(T)_2$ 的相同，其余为零。]

下面定理 8.3.4 的复域对应物可用与实情形平行的步骤推导。

#thm("8.3a.3")[设 $p times 1$ 复向量 $tilde(X)_j ~^"iid" tilde(N)_p (tilde(mu), Sigma)$，$Sigma > O$，$j = 1, dots, r$。令 $tilde(X) = [tilde(X)_1, dots, tilde(X)_r]$ 为来自此复 $p$ 元 Gaussian 总体的简单随机样本矩阵。令 $tilde(T)_2 = tilde(X)^* Sigma^(-1) tilde(X)$，或当 $Sigma = I_p$ 时 $tilde(T)_2 = tilde(X)^* tilde(X)$。则 $tilde(T)_2$ 的密度（记作 $tilde(f)_u (tilde(T)_2)$）为
#eqn("8.3a.6", $ tilde(f)_u (tilde(T)_2) = 1/(tilde(Gamma)_r (p)) |det(tilde(T)_2)|^(p - r) e^(-"tr"(tilde(T)_2)), quad tilde(T)_2 > O, quad r <= p, $)
故 $tilde(T)_2 ~ tilde(W)_r (p, I)$，即 $tilde(T)_2$ 具有自由度为 $p$ 的复 Wishart 分布。若 $tilde(mu) != O$，令 $tilde(T)_2 = (tilde(X) - overline(tilde(X))_m)^* (tilde(X) - overline(tilde(X))_m)$，或当 $Sigma != I$ 时 $tilde(T)_2 = (tilde(X) - overline(tilde(X))_m)^* Sigma^(-1) (tilde(X) - overline(tilde(X))_m)$，其中 $overline(tilde(X))_m = (overline(tilde(X)), dots, overline(tilde(X)))$，$overline(tilde(X)) = 1/r (tilde(X)_1 + dots.c + tilde(X)_r)$。则 $tilde(T)_2 ~ tilde(W)_r (p - 1, I)$，$r <= p - 1$。]

#heading(level: 3, outlined: true, bookmarked: true)[8.3a.1　奇异 gamma 分布或奇异 Gaussian 分布：复情形]

设 $tilde(X) = [tilde(X)_1, dots, tilde(X)_r]$，其中 $p times 1$ 向量 $tilde(X)_1, dots, tilde(X)_r$ 独立分布为复 Gaussian 向量，均值为零向量，协方差矩阵为 $I$，即 $tilde(X)_j ~^"iid" tilde(N)_p (O, I)$，$j = 1, dots, r$，$r < p$。则 $tilde(X)$ 的密度（记作 $tilde(f)_1 (tilde(X))$）为
#eqn("8.3a.7", $ tilde(f)_1 (tilde(X)) = (e^(-"tr"(tilde(X) tilde(X)^*)))/(pi^(n p)). $)
令 $r < p$，从而 $tilde(X) tilde(X)^* >= O$（Hermitian 半正定）。设 $p times p$ Hermitian 正定矩阵 $tilde(W)_2$ 具有自由度为 $n >= p$、参数矩阵为 $I$ 的 Wishart 密度，即 $tilde(W)_2 ~ tilde(W)_p (n, I)$，$n >= p$。又设 $tilde(X)$ 与 $tilde(W)_2$ 独立分布。则 $tilde(X)$ 与 $tilde(W)_2$ 的联合密度（记作 $tilde(f)_2 (tilde(X), tilde(W)_2)$）为
#eqn("8.3a.8", $ tilde(f)_2 (tilde(X), tilde(W)_2) = (e^(-"tr"(tilde(X) tilde(X)^* + tilde(W)_2)) |det(tilde(W)_2)|^(n - p))/(pi^(n p) tilde(Gamma)_p (n)), quad n >= p, quad r < p, $)
其中 $tilde(X)$ 为 $p times r$，$r < p$。令 $p times p$ 矩阵 $tilde(U) = tilde(X) tilde(X)^* + tilde(W)_2 > O$，$tilde(U)$ 与 $tilde(X)$ 的联合密度（记作 $tilde(f)_3 (tilde(X), tilde(U))$）为
#ceq($ tilde(f)_3 (tilde(X), tilde(U)) = (e^(-"tr"(tilde(U)) |det(tilde(U) - tilde(X) tilde(X)^*)|^(n - p)))/(pi^(n p) tilde(Gamma)_p (n)), quad n >= p, quad r < p. $)
令 $tilde(U) = tilde(U)^* > O$，有
#ceq($ |det(tilde(U) - tilde(X) tilde(X)^*)| = |det(tilde(U))| |det(I - tilde(U)^(-1/2) tilde(X) tilde(X)^* tilde(U)^(-1/2))| = |det(tilde(U))| |det(I - tilde(V) tilde(V)^*)|, quad tilde(V) = tilde(U)^(-1/2) tilde(X), $)
其中 $tilde(V)$ 为秩 $r < p$ 的 $p times r$ 矩阵。由于对固定的 $tilde(U)$ 有 $d tilde(X) = |det(tilde(U))|^r d tilde(V)$，$tilde(U)$ 与 $tilde(V)$ 的联合密度为
#eqn("8.3a.9", $ tilde(f)_4 (tilde(U), tilde(V)) = (|det(tilde(U))|^(n + r - p) e^(-"tr"(tilde(U))))/(pi^(n p) tilde(Gamma)_p (n)) |det(I_p - tilde(V) tilde(V)^*)|^(n - p). $)
如前所述，
#ceq($ |det(I_p - tilde(V) tilde(V)^*)| = |det(I_r - tilde(V)^* tilde(V))| $)
其中 $tilde(V)^* tilde(V)$ 为 $r times r$ Hermitian 正定矩阵。由于 $tilde(f)_4 (tilde(U), tilde(V))$ 可分解，$tilde(U)$ 与 $tilde(V)$ 独立分布；借助复矩阵变量 gamma 积分对 $tilde(U)$ 积分后，$tilde(V)$ 的边缘密度（记作 $tilde(f)_5 (tilde(V))$）具有如下形式：
#eqn("8.3a.10", $ tilde(f)_5 (tilde(V)^*) d tilde(V) = tilde(c) |det(I - tilde(V) tilde(V)^*)|^(n - p) d tilde(V) = tilde(c) |det(I - tilde(V)^* tilde(V))|^(n - p) d tilde(V)^*, $)
其中 $tilde(c)$ 为归一化常数。现在像实情形那样处理，得到如下结果：

#thm("8.3a.4")[设 $p times 1$ 复向量 $tilde(X)_j ~^"iid" tilde(N)_p (O, I)$，$j = 1, dots, r$，$tilde(X) = [tilde(X)_1, dots, tilde(X)_r]$ 为 $p times r$ 满秩样本矩阵，$r < p$。设 $tilde(W)_2$ 为 $p times p$ Hermitian 正定矩阵，具有自由度为 $n$、参数矩阵为 $I$ 的非奇异 Wishart 密度，即 $tilde(W)_2 ~ tilde(W)_p (n, I)$，$n >= p$，并设 $tilde(W)_2$ 与 $tilde(X)$ 独立分布。令 $tilde(U) = tilde(X) tilde(X)^* + tilde(W)_2$ 为 Hermitian 正定，$tilde(V) = tilde(U)^(-1/2) tilde(X)$，$tilde(S) = tilde(V)^* tilde(V)$。则 $tilde(U)$ 与 $tilde(V)$ 独立分布，$tilde(V)$ 与 $tilde(S)$ 的密度（分别记作 $tilde(f)_5 (tilde(V))$ 与 $tilde(f)_6 (tilde(S))$）为
#ceq($ tilde(f)_5 (tilde(V)) = (tilde(Gamma)_r (p))/pi^(p r) (tilde(Gamma)_r (n + r))/(tilde(Gamma)_r (p) tilde(Gamma)_r (n - p + r)) |det(I - tilde(V)^* tilde(V))|^(n - p), quad r < p, quad (8.3a.11) $)
以及
#ceq($ tilde(f)_6 (tilde(S)) = (tilde(Gamma)_r (n + r))/(tilde(Gamma)_r (p) tilde(Gamma)_r (n - p + r)) |det(tilde(S))|^(p - r) |det(I - tilde(S))|^(n - p), quad n >= p, quad r < p, quad (8.3a.12) $)
注意到 $n - p = (n + r - p) - r$。]

令 $tilde(W)_1 = tilde(X) tilde(X)^*$，其中 $p times r$ 矩阵 $tilde(X)$ 是前述来自标准复 Gaussian 总体的样本矩阵。设 $tilde(W)_2 ~ tilde(W)_p (n, I)$，且 $tilde(W)_1, tilde(W)_2$ 独立分布。令 $tilde(U) = tilde(X) tilde(X)^* + tilde(W)_2 > O$，考虑行列式方程
#ceq($ det(tilde(W)_1 - mu (tilde(W)_1 + tilde(W)_2)) = 0. quad "(i)" $)
则像实情形那样可得如下结果：

#thm("8.3a.5")[令 $tilde(W)_1, tilde(W)_2, tilde(V), tilde(U)$ 如前所定义。则
#ceq($ det(tilde(W)_1 - mu (tilde(W)_1 + tilde(W)_2)) = 0 => det(tilde(V)^* tilde(V) - mu I_r) = 0. quad "(ii)" $)
这证明了行列式方程 (i) 的根 $mu_j$ 与 $tilde(V)^* tilde(V)$ 的特征值一致；由于 $tilde(V)^* tilde(V) > O$，特征值为实正数。设特征值互不相同，故 $mu_1 > dots.c > mu_r > 0$。则与实情形类似的步骤将给出如下结果：]

#thm("8.3a.6")[设 $mu_1, dots, mu_r$ 为方程 $det(tilde(W)_1 - mu (tilde(W)_1 + tilde(W)_2)) = 0$ 的非零根，其中 $tilde(W)_1, tilde(W)_2$ 如前所定义。令 $mu_1 > dots.c > mu_r > 0$，$r < p$，$D = "diag"(mu_1, dots, mu_r)$。则特征值 $mu_1, dots, mu_r$ 的联合密度（记作 $tilde(f)_mu (mu_1, dots, mu_r)$，可由 (8.3a.12) 与 $d tilde(S)$、$d D$ 之间的关系得到）为
#eqn("8.3a.13", $ &tilde(f)_mu (mu_1, dots, mu_r) d D \
    &= (pi^(r(r - 1))/(tilde(Gamma)_r (r))) (tilde(Gamma)_r (n + r))/(tilde(Gamma)_r (p) tilde(Gamma)_r (n - p + r)) times { product_(j=1)^r mu_j^(p - r) } { product_(j=1)^r (1 - mu_j)^(n - p) } { product_(i < j) (mu_i - mu_j)^2 } d D. $)]

#heading(level: 3, outlined: true, bookmarked: true)[8.3a.2　复情形中的直接计算方法]

由于推导步骤与实情形类似，对应的定理在复情形直接陈述。设 $tilde(W)_1 = tilde(X) tilde(X)^*$ 为 $p times p$ 奇异 Wishart 矩阵，其中 $p times r$ 矩阵 $tilde(X) = [tilde(X)_1, dots, tilde(X)_r]$，$tilde(X)_j ~^"iid" tilde(N)_p (O, I)$，$j = 1, dots, r$，$r < p$。即 $tilde(X)$ 是来自此复 Gaussian 总体的简单随机样本矩阵。设 $tilde(W)_2 > O$ 具有自由度为 $n$、参数矩阵为 $I$ 的复 Wishart 分布，即 $tilde(W)_2 ~ tilde(W)_p (n, I)$，$n >= p$，并设 $tilde(W)_1, tilde(W)_2$ 独立分布。考虑初始方程
#eqn("8.3a.14", $ det(tilde(W)_1 - lambda tilde(W)_2) = 0 => det(tilde(W)_2^(-1/2) tilde(W)_1 tilde(W)_2^(-1/2) - lambda I) = 0, $)
其根为 $lambda_1, dots, lambda_r, 0, dots, 0$；以及附加方程 $det(tilde(W)_1 - mu (tilde(W)_1 + tilde(W)_2)) = 0$，其根记作 $mu_1, dots, mu_r, 0, dots, 0$。下面定理中的 $lambda_j$ 与 $mu_j$ 指这两组根。

#thm("8.3a.7")[设 $tilde(W)_1 = X X^*$，$X = [X_1, dots, X_r]$，$X_j ~^"iid" tilde(N)_p (O, I)$，$j = 1, dots, r$，$r < p$。设 $tilde(W)_2 ~ tilde(W)_p (n, I)$，$n >= p$，为自由度为 $n$、参数矩阵为 $I$ 的非奇异复 Wishart 矩阵。又设 $tilde(W)_1$ 与 $tilde(W)_2$ 独立分布。令 $tilde(V) = tilde(W)_2^(-1/2) tilde(X)$，$tilde(V) tilde(V)^* >= O$，$tilde(V)^* tilde(V) > O$，$tilde(S)_1 = tilde(V)^* tilde(V) > O$。则 $det(I_p + tilde(V) tilde(V)^*) = det(I_r + tilde(V)^* tilde(V)) = det(I_r + tilde(S)_1)$，且 $tilde(V)^*$ 与 $tilde(S)_1$ 的密度分别为
#ceq($ tilde(f)_10 (tilde(V)^*) d tilde(V)^* = (tilde(Gamma)_r (p))/pi^(p(p - 1)) (tilde(Gamma)_r (n + r))/(tilde(Gamma)_r (p) tilde(Gamma)_r (n + r - p)) |det(I + tilde(V)^* tilde(V))|^(-(n + r)) d tilde(V)^*, quad (8.3a.15) $)
以及
#ceq($ tilde(f)_11 (tilde(S)_1) = (tilde(Gamma)_r (n + r))/(tilde(Gamma)_r (p) tilde(Gamma)_r (n + r - p)) |det(tilde(S)_1)|^(p - r) |det(I + tilde(S)_1)|^(-(n + r)), quad (8.3a.16) $)
它是参数为 $(p, n - p + r)$ 的复矩阵变量 2 型 beta 分布。此外，半正定矩阵 $tilde(S)_2 = tilde(W)_2^(-1/2) tilde(X) tilde(X)^* tilde(W)_2^(-1/2)$ 几乎必然与 $tilde(S)_1$ 同分布，它服从参数为 $(p, n - p + r)$ 的非奇异复矩阵变量 2 型 beta 分布。]

#thm("8.3a.8")[设 $tilde(W)_2$ 与 $tilde(X)$ 如定理 8.3a.7 所定义。则 $tilde(S)_2 = tilde(W)_2^(-1/2) tilde(X) tilde(X)^* tilde(W)_2^(-1/2)$ 的非零特征值 $lambda_1, dots, lambda_r$（假定互不相同且 $lambda_1 > dots.c > lambda_r > 0$）的联合密度为
#eqn("8.3a.17", $ &tilde(f)_13 (lambda_1, dots, lambda_r) d D \
    &= (tilde(Gamma)_r (n + r))/(tilde(Gamma)_r (p) tilde(Gamma)_r (n - p + r)) (pi^(r(r - 1))/(tilde(Gamma)_r (r))) times { product_(j=1)^r lambda_j^(p - r) } { product_(j=1)^r (1 + lambda_j)^(-(n + r)) } { product_(i < j) (lambda_i - lambda_j)^2 } d D, $)
其中 $D = "diag"(lambda_1, dots, lambda_r)$。]

#thm("8.3a.9")[当 $mu_j = lambda_j/(1 + lambda_j)$ 或 $lambda_j = mu_j/(1 - mu_j)$ 时，(8.3a.13) 与 (8.3a.17) 分别定义的 $mu_j$ 与 $lambda_j$ 的分布一致。]

#heading(level: 2, outlined: true, bookmarked: true)[8.4　实域中单个 Wishart 矩阵或 Gamma 矩阵的情形]

若只考虑单个 $p times p$ gamma 矩阵 $W$，参数为 $(alpha, B)$，$B > O$，$Re (alpha) > (p - 1)/2$，其密度为
#eqn("8.4.1", $ f (W) = |B|^alpha/(Gamma_p (alpha)) |W|^(alpha - (p + 1)/2) e^(-"tr"(B W)), quad W > O, quad B > O, quad Re (alpha) > (p - 1)/2, $)
且在别处为零，则容易确定 $Z = B^(1/2) W$ 的密度为
#eqn("8.4.2", $ f_1 (Z) = 1/(Gamma_p (alpha)) |Z|^(alpha - (p + 1)/2) e^(-"tr"(Z)), quad Z > O, quad Re (alpha) > (p - 1)/2, $)
且在别处为零。当 $alpha = m/2$ 且 $B = 1/2 I$ 时，$Z$ 具有自由度为 $m >= p$、参数矩阵为 $I$ 的 Wishart 密度，其密度为
#eqn("8.4.3", $ f_2 (Z) = 1/(2^(m p/2) Gamma_p (m/2)) |Z|^(m/2 - (p + 1)/2) e^(-1/2 "tr"(Z)) $)
对 $m >= p$，且在别处为零。由于 $Z$ 对称，存在正交矩阵 $P$（$P P' = I$，$P' P = I$）使 $Z = P D P'$，$D = "diag"(lambda_1, dots, lambda_p)$，其中 $lambda_j > 0$（$j = 1, dots, lambda_p$）是 $Z$（正定）的特征值（假定互不相同）。考虑方程 $Z Q_j = lambda_j Q_j$，其中 $p times 1$ 向量 $Q_j$ 是对应于特征值 $lambda_j$ 的特征向量。由于特征值互不相同，特征向量相互正交。令 $Q_j$ 为归一化特征向量，$Q'_j Q_j = 1$（$j = 1, dots, p$），对所有 $i != j$ 有 $Q'_i Q_j = 0$。令 $Q = [Q_1, dots, Q_p]$，则此 $p times p$ 矩阵 $Q$ 满足
#ceq($ Z Q = Q D => Z = Q D Q' => Q = P, quad P = [P_1, dots, P_p], $)
其中 $P_1, dots, P_p$ 为 $p times p$ 矩阵 $P$ 的列。不过 $P$ 不必唯一，因为 $P'_j P_j = 1 => (-P_j)' (-P_j) = 1$。为使其唯一，要求向量 $P_1, dots, P_p$ 中每个向量的第一个非零元素为正。考虑变换 $Z = P D P'$，由定理 8.2.1，在关于整个正交群积分之前，
#eqn("8.4.4", $ d Z = { product_(i < j) (lambda_i - lambda_j) } d D h (P) $)
其中 $h (P)$ 是与唯一特征向量矩阵 $P$ 相关的微分元素，详见 Mathai (1997)。关于 $h (P)$ 的积分为
#eqn("8.4.5", $ integral_(O_p) h (P) = pi^(p^2/2)/(Gamma_p (p/2)), $)
其中 $O_p$ 为 $p times p$ 正交矩阵的完全正交群。注意到 $|Z| = product_(j=1)^p lambda_j$，$"tr"(Z) = lambda_1 + dots.c + lambda_p$，由 (8.4.3) 与 (8.4.4) 可得特征值 $lambda_1, dots, lambda_p$ 与特征向量矩阵 $P$ 的联合密度可表示为
#eqn("8.4.6", $ f_3 (D, P) d D ∧ d P = ([product_(j=1)^p lambda_j]^(m/2 - (p + 1)/2) e^(-1/2 sum_(j=1)^p lambda_j) [product_(i < j) (lambda_i - lambda_j)])/(2^(m p/2) Gamma_p (m/2)) d D h (P). $)
因此，$lambda_1, dots, lambda_p$ 的边缘密度可由对 $P$ 积分得到。记此边缘密度为 $f_4 (lambda_1, dots, lambda_p)$，有
#eqn("8.4.7", $ f_4 (lambda_1, dots, lambda_p) d D = pi^(p^2/2)/(Gamma_p (p/2)) ([product_(j=1)^p lambda_j]^(m/2 - (p + 1)/2) e^(-1/2 sum_(j=1)^p lambda_j))/(2^(m p/2) Gamma_p (m/2)) { product_(i < j) |lambda_i - lambda_j| } d D, $)
且在别处为零。$P$ 的密度则是联合密度的剩余部分。记作 $f_5 (P)$，有
#eqn("8.4.8", $ f_5 (P) d P = (Gamma_p (p/2))/pi^(p^2/2) h (P), quad P P' = I, $)
其中 $P = [P_1, dots, P_p]$，对 $j = 1, dots, p$，$P_j$ 的第一个非零元素为正，以使 $P$ 唯一。因此有如下结果：

#thm("8.4.1")[设 $p times p$ 实正定矩阵 $Z$ 具有自由度为 $m >= p$、参数矩阵为 $I$ 的 Wishart 密度。设 $lambda_1, dots, lambda_p$ 为 $Z$ 的不同正特征值（按降序排列），$p times p$ 正交矩阵 $P$ 为对应于各 $lambda_j$ 的归一化特征向量矩阵。则 ${lambda_1, dots, lambda_p}$ 与 $P$ 独立分布，${lambda_1, dots, lambda_p}$ 与 $P$ 的密度分别由 (8.4.7) 与 (8.4.8) 给出。]

#heading(level: 2, outlined: true, bookmarked: true)[8.4a　单个 Wishart 矩阵或 Gamma 矩阵的情形：复域]

设 $tilde(W)$ 为 $p times p$ 复 gamma 分布矩阵，$tilde(W) = tilde(W)^* > O$，其密度为
#eqn("8.4a.1", $ tilde(f) (tilde(W)) = |det(tilde(B))|^alpha/(tilde(Gamma)_p (alpha)) |det(tilde(W))|^(alpha - p) e^(-"tr"(tilde(B) tilde(W))), quad tilde(W) > O, quad tilde(B) > O, quad Re (alpha) > p - 1. $)
令 $tilde(Z) = tilde(B)^(1/2) tilde(W)$，则 $tilde(Z)$ 的密度为
#eqn("8.4a.2", $ tilde(f)_1 (tilde(Z)) = 1/(tilde(Gamma)_p (alpha)) |det(tilde(Z))|^(alpha - p) e^(-"tr"(tilde(Z))), quad tilde(Z) > O, quad Re (alpha) > p - 1. $)
若 (8.4a.2) 中 $alpha = m$，$m = p, p + 1, dots$，则得到复域中自由度为 $m$ 的如下 Wishart 密度：
#eqn("8.4a.3", $ tilde(f)_2 (tilde(Z)) = 1/(tilde(Gamma)_p (m)) |det(tilde(Z))|^(m - p) e^(-"tr"(tilde(Z))). $)
考虑唯一酉矩阵 $tilde(P)$，$tilde(P) tilde(P)^* = I$，$tilde(P)^* tilde(P) = I$，使 $tilde(P)^* tilde(Z) tilde(P) = "diag"(lambda_1, dots, lambda_p)$，其中 $lambda_1, dots, lambda_p$ 为 $tilde(Z)$ 的特征值；由于 $tilde(Z)$ 为 Hermitian 正定，它们为实正数。设特征值互不相同且 $lambda_1 > lambda_2 > dots.c > lambda_p > 0$，注意到
#eqn("8.4a.4", $ d tilde(Z) = { product_(i < j) |lambda_i - lambda_j|^2 } d D tilde(h) (tilde(P)) $)
其中 $tilde(h) (tilde(P))$ 是与唯一酉矩阵 $tilde(P)$ 对应的微分元素。于是如 Mathai (1997) 所建立，
#eqn("8.4a.5", $ integral_(tilde(O)_p) tilde(h) (tilde(P)) = pi^(p(p - 1))/(tilde(Gamma)_p (p)), $)
其中 $tilde(O)_p$ 为完全酉群。因此，特征值 $lambda_1, dots, lambda_p$ 与其相关归一化特征向量的联合密度（记作 $tilde(f)_3 (D, tilde(P))$）为
#eqn("8.4a.6", $ tilde(f)_3 (D, tilde(P)) d D ∧ d tilde(P) = ([product_(j=1)^p lambda_j]^(m - p) e^(-sum_(j=1)^p lambda_j))/(tilde(Gamma)_p (m)) { product_(i < j) |lambda_i - lambda_j|^2 } d D tilde(h) (tilde(P)). $)
然后借助 (8.4a.5) 对 $tilde(P)$ 积分，特征值 $lambda_1 > dots.c > lambda_p > 0$ 的边缘密度（记作 $tilde(f)_4 (lambda_1, dots, lambda_p)$）为
#eqn("8.4a.7", $ tilde(f)_4 (lambda_1, dots, lambda_p) d D = (pi^(p(p - 1))/(tilde(Gamma)_p (p))) ([product_(j=1)^p lambda_j]^(m - p) e^(-sum_(j=1)^p lambda_j))/(tilde(Gamma)_p (m)) { product_(i < j) |lambda_i - lambda_j|^2 } d D. $)
因此，构成 $tilde(P)$ 的归一化特征向量的联合密度（记作 $tilde(f)_5 (tilde(P))$）为
#eqn("8.4a.8", $ tilde(f)_5 (tilde(P)) d tilde(P) = (tilde(Gamma)_p (p))/pi^(p(p - 1)) tilde(h) (tilde(P)). $)
这些结果概括为如下定理。

#thm("8.4a.1")[设 $tilde(Z)$ 具有 (8.4a.3) 中出现的密度。则 $tilde(Z)$ 的不同特征值 $lambda_1 > dots.c > lambda_p > 0$ 的联合密度如 (8.4a.7) 所给，构成酉矩阵 $tilde(P)$ 的相关归一化特征向量的联合密度如 (8.4a.8) 所指定。]

#heading(level: 2, outlined: true, bookmarked: true)[参考文献]

#reflist[
  #refitem(1)[T. W. Anderson (2003): *An Introduction to Multivariate Statistical Analysis*, 3rd Edition, Wiley Interscience, New York.]
  #refitem(2)[A. M. Mathai (1997): *Jacobians of Matrix Transformations and Functions of Matrix Argument*, World Scientific Publishing, New York.]
]
