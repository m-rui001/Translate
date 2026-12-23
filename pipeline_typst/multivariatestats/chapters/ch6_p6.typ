#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 2, outlined: true, bookmarked: true)[6.10　线性回归模型或线性假设的检验]

设 $p times 1$ 实向量 $X_j$ 的期望值为 $mu$、协方差矩阵为 $Sigma > O$，$j = 1, dots, n$，且 $X_j$ 相互独立分布。将 $X_j, mu, Sigma$ 分块如下，其中 $x_(1 j)$、$mu_1$ 与 $sigma_11$ 为 $1 times 1$，$mu^((2))$ 与 $Sigma_21$ 为 $(p - 1) times 1$，$Sigma_12 = Sigma_21'$，$Sigma_22$ 为 $(p - 1) times (p - 1)$：
#ceq($ X_j = vec(x_(1 j), X_((2) j)), quad mu = vec(mu_1, mu^((2))), quad Sigma = mat(sigma_11, Sigma_12; Sigma_21, Sigma_22). quad "(i)" $)
若给定 $X_((2) j)$ 时 $x_(1 j)$ 的条件期望是 $X_((2) j)$ 的线性函数，则由于 $X_j$ iid 而省略下标 $j$，由 (3.3.5) 已建立
#eqn("6.10.1", $ EE[x_1 | X_((2))] = mu_1 + Sigma_12 Sigma_22^(-1) (X_((2)) - mu^((2))). $)
当回归为线性时，$x_1$ 关于 $X_((2))$ 的最佳线性预测将具有形式
#eqn("6.10.2", $ EE[x_1 | X_((2))] - EE(x_1) = beta' (X_((2)) - EE(X_((2)))), quad beta' = (beta_2, dots, beta_p). $)
然后，利用条件期望与条件方差的性质，第 3 章已证明 $beta' = Sigma_12 Sigma_22^(-1)$。假设 $X_((2))$ 非随机，或等价地预测函数是 $X_((2))$ 的预定值的函数，相当于检验 $Sigma_12 Sigma_22^(-1) = O$ 是否成立。注意到由于 $Sigma > O$ 有 $Sigma_22 > O$，故原假设归结为 $H_o : Sigma_12 = O$。若原总体 $X$ 为 $p$ 元实 Gaussian，则该假设等价于检验 $x_1$ 与 $X_((2))$ 的独立性。实际上，这在 6.8.2 节中已对 $k = 2$ 的情形讨论过，也相当于检验总体复相关 $rho_(1.(2 dots.c k)) = 0$ 是否成立。假设总体为 Gaussian，并令 $u = lambda^(2/n)$，其中 $lambda$ 为 $lambda$ 准则，则在原假设下 $u ~ "1 型 beta"((n - p)/2, (p - 1)/2)$；这在定理 6.8.1 中对 $p_1 = 1$ 与 $p_2 = p - 1$ 已建立。则 $v = u/(1 - u) ~ "2 型 beta"((n - p)/2, (p - 1)/2)$，即 $v ~ (n - p)/(p - 1) F_(n - p, p - 1)$，或 $((p - 1)/(n - p)) u/(1 - u) ~ F_(n - p, p - 1)$。因此，为检验 $H_o : beta = O$，
#eqn("6.10.3", $ "拒绝" H_o "，若" F_(n - p, p - 1) >= F_(n - p, p - 1, alpha), quad P r{F_(n - p, p - 1) >= F_(n - p, p - 1, alpha)} = alpha. $)
检验统计量 $u$ 具有形式
#ceq($ u = |S|/(s_11 |S_22|), quad S ~ W_p (n - 1, Sigma), Sigma > O, quad ((p - 1) u)/((n - p)(1 - u)) ~ F_(n - p, p - 1), $)
其中 $S$ 的子矩阵 $s_11$ 为 $1 times 1$，$S_22$ 为 $(p - 1) times (p - 1)$。注意到假设 $Sigma_12 = O$ 所约束的参数个数为 $p_1 p_2 = 1(p - 1) = p - 1$。因此当 $n -> infinity$ 时，$-2 ln lambda$ 的零分布为自由度 $p - 1$ 的实标量卡方。于是得如下结果。

#thm("6.10.1")[设 $p times 1$ 向量 $X_j$ 分为阶为 1 的子向量 $x_(1 j)$ 与阶为 $p - 1$ 的子向量 $X_((2) j)$。设 $x_(1 j)$ 关于 $X_((2) j)$ 的回归是 $X_((2) j)$ 的线性函数，即 $EE[x_(1 j) | X_((2) j)] - EE(x_(1 j)) = beta' (X_((2) j) - EE(X_((2) j)))$。考虑假设 $H_o : beta = O$。设 $X_j ~ N_p (mu, Sigma)$，$Sigma > O$，$j = 1, dots, n$，$X_j$ 相互独立分布，$lambda$ 为检验该假设的 $lambda$ 准则。则当 $n -> infinity$ 时，$-2 ln lambda -> chi_(p - 1)^2$。]

#exmp("6.10.1")[设总体为 $N_3 (mu, Sigma)$，$Sigma > O$，观测样本容量 $n = 5$：
#ceq($ X_1 = mat(1; 1; 1), quad X_2 = mat(1; 0; 1), quad X_3 = mat(-1; 1; 0), quad X_4 = mat(1; 1; 2), quad X_5 = mat(-1; -1; -2). $)
所得样本平均 $overline(X)$ 与偏差向量为
#ceq($ overline(X) = 1/5 mat(1; 2; 2), quad X_1 - overline(X) = mat(1; 1; 1) - 1/5 mat(1; 2; 2) = 1/5 mat(4; 3; 3), $)
#ceq($ X_2 - overline(X) = 1/5 mat(4; -2; 3), quad X_3 - overline(X) = 1/5 mat(-6; 3; -2), $)
#ceq($ X_4 - overline(X) = 1/5 mat(4; 3; 8), quad X_5 - overline(X) = 1/5 mat(-6; -7; -12). $)
令
#ceq($ X = [X_1, dots, X_5], quad overline(X) = [overline(X), dots, overline(X)], quad "且" S = (X - overline(X))(X - overline(X))', $)
#ceq($ X - overline(X) = 1/5 mat(4, 4, -6, 4, -6; 3, -2, 3, 3, -7; 3, 3, -2, 8, -12), $)
#ceq($ S = 1/5^2 mat(120, 40, 140; 40, 80, 105; 140, 105, 230) = mat(s_11, S_12; S_21, S_22), $)
#ceq($ s_11 = 120/25, quad S_12 = 1/25 [40, 140], quad S_22 = 1/25 mat(80, 105; 105, 230), quad S_22^(-1) = 25/7375 mat(230, -105; -105, 80), $)
#ceq($ S_12 S_22^(-1) S_21' = 1/(25^2 7375) mat(40, 140) mat(230, -105; -105, 80) vec(40, 140) = 760000/((25)(7375)), $)
因此检验统计量为
#ceq($ u = (s_11 - S_12 S_22^(-1) S_21')/s_11 = 1 - (S_12 S_22^(-1) S_21')/s_11 = 1 - r_(1.(2, 3))^2 = 1 - 760000/((120)(7375)) = 1 - 0.859 = 0.141 => $)
#ceq($ v = ((p - 1) u)/((n - p)(1 - u)) = 2/2 (0.141/0.859) = 0.164, quad v ~ F_(n - p, p - 1). $)
在显著性水平 $alpha = 0.05$ 下检验 $H_o$。此时可从 $F$ 表查得的临界值为 $F_(n - p, p - 1, alpha) = F_(2, 2, 0.05) = 19$。由于 $v$ 的观测值 $0.164 < 19$，不拒绝 $H_o$。]

#note("6.10.1")[注意到
#ceq($ u = 1 - r_(1.(2, 3))^2, quad r_(1.(2, 3))^2 = (S_12 S_22^(-1) S_21')/s_11, $)
其中 $r_(1.(2, 3))$ 是 $X_j ~ N_3 (mu, Sigma)$，$Sigma > O$ 的第一个分量与 $X_j$ 的另外两个分量之间的样本复相关。若总体协方差矩阵 $Sigma$ 也作类似分块，即
#ceq($ Sigma = mat(sigma_11, Sigma_12; Sigma_21, Sigma_22), quad sigma_11 "为" 1 times 1, Sigma_22 "为" (p - 1) times (p - 1), $)
则总体复相关系数为 $rho_(1.(2, 3))$，其中
#ceq($ rho_(1.(2, 3))^2 = (Sigma_12 Sigma_22^(-1) Sigma_21')/sigma_11. $)
于是若 $Sigma_12 = Sigma_21' = O$，则 $rho_(1.(2, 3)) = 0$，反之亦然，因为 $sigma_11 > 0$ 且 $Sigma_22 > O => Sigma_22^(-1) > O$。回归系数 $beta$ 等于 $Sigma_12 Sigma_22^(-1)$ 的转置，$Sigma_12 = O$ 也意味着回归系数 $beta = O$，反之亦然。相应地，回归系数向量 $beta = O$ 的假设等价于假设总体复相关 $rho_(1, (2, dots.c, p)) = 0$，这也意味着在多元正态情形下两个子向量独立分布的假设，或协方差矩阵 $Sigma_12 = O$，唯一的区别是回归系数的检验在条件空间中进行，而检验子向量的独立性或总体复相关是否等于零在整个空间中进行。本节中的数值例子也说明了 6.8.1 节中关于检验总体复相关系数是否等于零的主要结果。]

#heading(level: 3, outlined: true, bookmarked: true)[6.10.1　一个简单线性模型]

考虑如下形式的线性模型，其中实标量变量 $y$ 由预定实标量变量 $z_1, dots, z_q$ 的线性函数估计：
#ceq($ y_j = beta_o + beta_1 z_(1 j) + dots.c + beta_q z_(q j) + e_j, quad j = 1, dots, n, quad "(i)" $)
其中 $y_1, dots, y_n$ 是 $y$ 的 $n$ 个观测，$z_(i 1), z_(i 2), dots, z_(i n)$，$i = 1, dots, q$，是 $z_1, dots, z_q$ 的预定值，$beta_o, beta_1, dots, beta_q$ 是未知参数。随机分量 $e_j$，$j = 1, dots, n$，是来自所有未知因素的相应总和贡献。关于该模型有两种可能：$beta_o = 0$ 或 $beta_o != 0$。若 $beta_o = 0$，则在模型 (i) 中省略 $beta_o$，并令 $y_j = x_j$。若 $beta_o != 0$，则令 $x_j = y_j - overline(y)$（其中 $overline(y) = 1/n (y_1 + dots.c + y_n)$）来修改模型，从而变为
#ceq($ x_j = y_j - overline(y) = beta_1 (z_(1 j) - overline(z)_1) + dots.c + beta_q (z_(q j) - overline(z)_q) + epsilon_j, quad "(ii)" $)
其中 $epsilon_j$ 为某误差项，$overline(z)_i = 1/n (z_(i 1) + dots.c + z_(i n))$，$i = 1, dots, q$。若 $beta_o = 0$ 令 $Z_j = (z_(1 j), dots, z_(q j))'$，否则令 $Z_j = (z_(1 j) - overline(z)_1, dots, z_(q j) - overline(z)_q)'$，则 (ii) 可用向量/矩阵记号写为
#ceq($ epsilon_j = (x_j - beta_1 z_(1 j) - dots.c - beta_q z_(q j)) = (x_j - beta' Z_j), quad beta' = (beta_1, dots, beta_q), $)
#ceq($ sum_(j = 1)^n epsilon_j^2 = sum_(j = 1)^n (x_j - beta_1 z_(1 j) - dots.c - beta_q z_(q j))^2 = sum_(j = 1)^n (x_j - beta' Z_j)^2. $)
令
#ceq($ X = mat(x_1; dots.v; x_n), quad epsilon = mat(epsilon_1; dots.v; epsilon_n), quad Z = mat(z_11, dots.c, z_(1 n); z_21, dots.c, z_(2 n); dots.v, dots.down, dots.v; z_(q 1), dots.c, z_(q n)), quad "(iii)" $)
#ceq($ epsilon = (X - Z' beta) => sum_(j = 1)^n epsilon_j^2 = epsilon' epsilon = (X' - beta' Z)(X - Z' beta). quad "(iv)" $)
于是，最小二乘最小值可通过将 $epsilon' epsilon$ 关于 $beta$ 求导、令所得表达式等于零向量并求解来得到；这将产生唯一的临界点，对应最小值，因为最大值在 $+infinity$ 处取得：
#ceq($ partial/(partial beta) sum_(j = 1)^n epsilon_j^2 = O => sum_(j = 1)^n x_j Z_j - hat(beta)' sum_(j = 1)^n Z_j Z_j' = O => hat(beta)' = (sum_(j = 1)^n x_j Z_j')(sum_(j = 1)^n Z_j Z_j')^(-1); quad "(v)" $)
#ceq($ partial/(partial beta) (epsilon' epsilon) = O => hat(beta) = (Z Z')^(-1) Z X, quad "(vi)" $)
即
#eqn("6.10.4", $ hat(beta) = (sum_(j = 1)^n Z_j Z_j')^(-1) (sum_(j = 1)^n x_j Z_j). $)
由于 $z_(i j)$ 是预定量，可不失一般性地假设 $(Z Z')$ 非奇异，从而 $(Z Z')^(-1)$ 存在，因此最小二乘最小值（通常记为 $s^2$）可通过在 $epsilon' epsilon$ 中以 $hat(beta)$ 代入 $beta$ 得到。于是在 $beta = hat(beta)$ 处，
#ceq($ epsilon' epsilon |_(beta = hat(beta)) = X' X - X' Z' (Z Z')^(-1) Z X = X' [I - Z' (Z Z')^(-1) Z] X, $)
使得
#eqn("6.10.5", $ s^2 = epsilon' epsilon |_(beta = hat(beta)) = X' [I - Z' (Z Z')^(-1) Z] X, $)
其中 $I - Z' (Z Z')^(-1) Z$ 是幂等的，秩为 $(n - 1) - q$。注意到若 (i) 中 $beta_o = 0$ 而我们未消去 $beta_o$ 直接进行，则 $beta$ 的阶为 $(q + 1) times 1$，而 $I - Z' (Z Z')^(-1) Z$ 的秩为 $n - (q + 1) = n - 1 - q$；反之若 $beta_o != 0$ 且已从模型中消去 $beta_o$，则 $I - Z' (Z Z')^(-1) Z$ 的秩为 $(n - 1) - q$，保持不变，因为 $sum_(j = 1)^n (x_j - overline(x))^2 = X' [I - 1/n J J'] X$，$J' = (1, dots, 1)$，且 $I - 1/n J J'$ 的秩为 $n - 1$。

为检验关于 $beta$ 的假设，需要关于 $epsilon_j$ 的某些分布假设。设 $epsilon_j ~ N_1 (0, sigma^2)$，$sigma^2 > 0$，$j = 1, dots, n$，相互独立分布。则 $x_j ~ N_1 (beta' Z_j, sigma^2)$，$j = 1, dots, n$ 相互独立分布，但不同分布，因为均值依赖于 $j$。在 $epsilon_j$ 的正态性假设下，容易看出 $beta$ 与 $sigma^2$ 的最小二乘估计与极大似然估计一致。还可以观察到 $sigma^2$ 由 $s/n$ 估计，其中 $n$ 为样本容量。此简单线性回归情形中，参数空间为 ${(beta, sigma^2) | sigma^2 > 0}$。因此在正态性假设下，似然函数 $L$ 的最大值由
#ceq($ max L = (e^(-n/2) n^(n/2))/((2 pi)^(n/2) [s^2]^(n/2)) quad "(vi)" $)
给出。在假设 $H_o : beta = O$ 即 $beta_1 = 0 = dots.c = beta_q$ 下，最小二乘最小值（通常记为 $s_o^2$）为 $X' X$；假设正态性，$H_o$ 下似然函数的最大值如下：
#ceq($ max_(H_o) L = (e^(-n/2) n^(n/2))/((2 pi)^(n/2) [s_o^2]^(n/2)). quad "(vii)" $)
因此 $lambda$ 准则为
#ceq($ lambda = frac(max_(H_o) L, max L) = (s^2/s_o^2)^(n/2) => u = lambda^(2/n) = (s^2)/(s_o^2) = (X' [I - Z' (Z Z')^(-1) Z] X)/(X' X) $)
#eqn("6.10.6", $ = (X' [I - Z' (Z Z')^(-1) Z] X)/(X' [I - Z' (Z Z')^(-1) Z] X + X' Z' (Z Z')^(-1) Z X) = 1/(1 + u_1), $)
其中
#ceq($ u_1 = (X' Z' (Z Z')^(-1) Z X)/(X' [I - Z' (Z Z')^(-1) Z] X) = (s_o^2 - s^2)/(s^2), quad "(viii)" $)
矩阵 $Z' (Z Z')^(-1) Z$ 与 $I - Z' (Z Z')^(-1) Z$ 均为幂等的、相互正交的，秩分别为 $q$ 与 $(n - 1) - q$。我们可以将 $s_o^2 - s^2$ 解释为由假设引起的平方和，$s^2$ 解释为残差部分。在正态性假设下，由 3.4.1 节讨论的二次型独立性可知 $s_o^2 - s^2$ 与 $s^2$ 独立分布；此外，它们作为秩为 $q$ 与 $(n - 1) - q$ 的幂等矩阵的二次型的表示意味着 $(s_o^2 - s^2)/sigma^2 ~ chi_q^2$ 且 $s^2/sigma^2 ~ chi_((n - 1) - q)^2$。相应地，在原假设下，
#eqn("6.10.7", $ u_2 = ((s_o^2 - s^2)/q)/(s^2/((n - 1) - q)) ~ F_(q, n - 1 - q), $)
即自由度为 $q$ 与 $n - 1 - q$ 的 $F$ 统计量。因此，我们对 $lambda$ 的小值，或等价地对 $u_2$ 的大值或 $F_(q, n - 1 - q)$ 的大值拒绝 $H_o$。于是准则如下：
#eqn("6.10.8", $ "拒绝" H_o "，若" u_2 "的观测值" >= F_(q, n - 1 - q, alpha), quad P r{F_(q, n - 1 - q) >= F_(q, n - 1 - q, alpha)} = alpha. $)
关于实标量变量情形的详细讨论见 Mathai 与 Haubold (2017)。

#heading(level: 3, outlined: true, bookmarked: true)[6.10.2　关于个别参数的假设]

将 $(dot)$ 的期望值记为 $EE[(dot)]$，由 (6.10.4) 得
#ceq($ EE[hat(beta)] = (Z Z')^(-1) Z EE(X) = (Z Z')^(-1) Z Z' beta = beta, quad EE[X] = Z' beta, $)
并且
#ceq($ "Cov"(hat(beta)) = (Z Z')^(-1) Z ["Cov"(X)] Z' (Z Z')^(-1) = (Z Z')^(-1) Z (sigma^2 I) Z' (Z Z')^(-1) = sigma^2 (Z Z')^(-1). $)
在关于 $x_j$ 的正态性假设下，$hat(beta) ~ N_q (beta, sigma^2 (Z Z')^(-1))$。设 $(Z Z')^(-1)$ 的第 $(r, r)$ 个对角元为 $b_(r r)$，则参数向量 $beta$ 第 $r$ 个分量的估计 $hat(beta)_r$ 分布为 $hat(beta)_r ~ N_1 (beta_r, sigma^2 b_(r r))$，从而
#eqn("6.10.9", $ (hat(beta)_r - beta_r)/(hat(sigma) sqrt(b_(r r))) ~ t_(n - 1 - q), $)
其中 $t_(n - 1 - q)$ 表示自由度为 $n - 1 - q$ 的 Student-$t$ 分布，$hat(sigma)^2 = s^2/(n - 1 - q)$ 是 $sigma^2$ 的无偏估计。将 $s^2$ 用 $epsilon' epsilon$ 表示，容易看出 $EE[s^2] = (n - 1 - q) sigma^2$，其中 $s^2$ 是整个参数空间中的最小二乘最小值。因此，可用 (6.10.9) 所指定的 Student-$t$ 统计量或其平方 $t_(n - 1 - q)^2$（它服从自由度为 1 与 $n - 1 - q$ 的 $F$ 分布，即 $t_(n - 1 - q)^2 ~ F_(1, n - 1 - q)$）检验关于 $beta_r$ 的假设并构造该参数的置信区间。

#exmp("6.10.2")[考虑如下形式的线性模型：
#ceq($ y_j = beta_o + beta_1 z_(1 j) + dots.c + beta_q z_(q j) + e_j, quad j = 1, dots, n, $)
其中 $z_(i j)$ 是变量 $z_i$ 的预定数值。取 $n = 5$，$q = 2$，使样本容量为 5，除去 $beta_o$ 后模型有两个参数。设 $y$ 的观测与 $z_i$ 的预定值如下：
#ceq($ 1 = beta_o + beta_1 (0) + beta_2 (1) + e_1, quad 2 = beta_o + beta_1 (1) + beta_2 (-1) + e_2, $)
#ceq($ 4 = beta_o + beta_1 (-1) + beta_2 (2) + e_3, quad 6 = beta_o + beta_1 (2) + beta_2 (-2) + e_4, quad 7 = beta_o + beta_1 (-2) + beta_2 (5) + e_5. $)
于是 $y$、$z_1$ 与 $z_2$ 的平均为
#ceq($ overline(y) = 1/5 [1 + 2 + 4 + 6 + 7] = 4, quad overline(z)_1 = 1/5 [0 + 1 + (-1) + 2 + (-2)] = 0, $)
#ceq($ overline(z)_2 = 1/5 [1 + (-1) + 2 + (-2) + 5] = 1, $)
用偏差表示，模型变为
#ceq($ x_j = y_j - overline(y) = beta_1 (z_(1 j) - overline(z)_1) + beta_2 (z_(2 j) - overline(z)_2) + epsilon_j, quad epsilon_j = e_j - overline(e). $)
即
#ceq($ mat(-3; -2; 0; 2; 3) = mat(0, 0; 1, -2; -1, 1; 2, -3; -2, 4) vec(beta_1, beta_2) + mat(1; 2; 3; 4; 5) => X = Z' beta + epsilon. $)
在最小化 $epsilon' epsilon = (X - Z' beta)'(X - Z' beta)$ 时，我们已确定 $beta$ 的最小二乘估计 $hat(beta)$、最小二乘最小值 $s^2$ 以及对应于 $beta$ 所致平方和的 $s_o^2 - s^2$ 可表达为
#ceq($ hat(beta) = (Z Z')^(-1) Z X, quad s_o^2 - s^2 = X' Z' (Z Z')^(-1) Z X, quad s^2 = X' [I - Z' (Z Z')^(-1) Z] X, $)
且
#ceq($ Z' (Z Z')^(-1) Z &= [Z' (Z Z')^(-1) Z]^2, quad I - Z' (Z Z')^(-1) Z \
    &= [I - Z' (Z Z')^(-1) Z]^2, quad [I - Z' (Z Z')^(-1) Z][Z' (Z Z')^(-1) Z] \
    &= O. $)
计算这些量：
#ceq($ Z = mat(0, 1, -1, 2, -2; 0, -2, 1, -3, 4), quad Z Z' = mat(10, -17; -17, 30), $)
#ceq($ |Z Z'| = 11, quad "Cof"(Z Z') = mat(30, 17; 17, 10), quad (Z Z')^(-1) = 1/11 mat(30, 17; 17, 10), $)
#ceq($ (Z Z')^(-1) Z = 1/11 mat(30, 17; 17, 10) mat(0, 1, -1, 2, -2; 0, -2, 1, -3, 4) = 1/11 mat(0, -4, -13, 9, 8; 0, -3, -7, 4, 6); $)
#ceq($ hat(beta) = (Z Z')^(-1) Z X = 1/11 mat(0, -4, -13, 9, 8; 0, -3, -7, 4, 6) mat(-3; -2; 0; 2; 3) = 1/11 vec(50, 32) = vec(hat(beta)_1, hat(beta)_2); $)
#ceq($ Z' (Z Z')^(-1) Z = 1/11 mat(0, 0; 1, -2; -1, 1; 2, -3; -2, 4) mat(0, -4, -13, 9, 8; 0, -3, -7, 4, 6) = 1/11 mat(0, 0, 0, 0, 0; 0, 2, 1, 1, -4; 0, 1, 6, -5, -2; 0, 1, -5, 6, -2; 0, -4, -2, -2, 8). $)
于是
#ceq($ X' Z' (Z Z')^(-1) Z X = 1/11 mat(-3, -2, 0, 2, 3) mat(0, 0, 0, 0, 0; 0, 2, 1, 1, -4; 0, 1, 6, -5, -2; 0, 1, -5, 6, -2; 0, -4, -2, -2, 8) mat(-3; -2; 0; 2; 3) = 120/11, $)
#ceq($ X' X = 26, quad X' [I - Z' (Z Z')^(-1) Z] X = 26 - 120/11 = 166/11, quad "其中" n = 5, q = 2. $)
检验统计量 $u_1$ 与 $u_2$ 及其观测值如下：
#ceq($ u_1 = (X' Z' (Z Z')^(-1) Z X)/(X' [I - Z' (Z Z')^(-1) Z] X) = (s_o^2 - s^2)/(s^2) = (120/11)/(166/11) = 0.72; $)
#ceq($ u_2 = ((s_o^2 - s^2)/q)/(s^2/(n - 1 - q)) ~ F_(q, n - 1 - q) = (120/2)/(166/2) = 0.72. $)
设显著性水平为 $alpha = 0.05$，所需表列临界值为 $F_(q, n - 1 - q, alpha) = F_(2, 2, 0.05) = 19$。由于 $0.72 < 19$，不拒绝假设 $H_o : beta = O$。因此，我们不继续检验关于回归系数 $beta_1$ 与 $beta_2$ 的个别假设。关于一般线性模型的检验，例如可参考 Mathai (1971)。]

#heading(level: 2, outlined: true, bookmarked: true)[6.11　涉及两个或多个独立 Gaussian 总体的问题]

考虑 $k$ 个独立的 $p$ 元实正态总体 $X_j ~ N_p (mu^((j)), Sigma)$，$Sigma > O$，$j = 1, dots, k$，它们具有相同的非奇异协方差矩阵 $Sigma$ 但可能有不同的均值。我们考虑检验关于均值的线性函数的假设的问题。令 $b = a_1 mu^((1)) + dots.c + a_k mu^((k))$，其中 $a_1, dots, a_k$ 为实标量常数，原假设为 $H_o : b = b_o$（给定），其含义是 $a_j$ 与 $mu^((j))$（$j = 1, dots, k$）全部给定。还假设 $Sigma$ 已知。假设可从这 $k$ 个独立正态总体获得容量为 $n_1, dots, n_k$ 的简单随机样本，样本值为 $X_(j q)$，$q = 1, dots, n_j$，其中 $X_(j 1), dots, X_(j n_j)$ iid 如 $N_p (mu^((j)), Sigma)$，$Sigma > O$。将样本平均记为 $overline(X)_j = 1/n_j sum_(q = 1)^(n_j) X_(j q)$，$j = 1, dots, k$。考虑检验统计量 $U_k = a_1 overline(X)_1 + dots.c + a_k overline(X)_k$。由于各总体独立且 $U_k$ 是独立向量正态变量的线性函数，$U_k$ 服从正态分布，均值为 $b = a_1 mu^((1)) + dots.c + a_k mu^((k))$，协方差矩阵为 $n^(-1) Sigma$，其中 $1/n = (a_1^2/n_1 + dots.c + a_k^2/n_k)$，因此 $sqrt(n) Sigma^(-1/2) (U_k - b) ~ N_p (O, I)$。于是，在针对备择假设 $H_1 : b != b_o$ 检验假设 $H_o : b = b_o$（给定）时，按单总体情形的方法即可得到检验准则。因此，检验统计量为 $z = n (U_k - b_o)' Sigma^(-1) (U_k - b_o) ~ chi_p^2$，准则为对 $z$ 的大值拒绝原假设。相应地，准则为
#eqn("6.11.1", $ "拒绝" H_o : b = b_o "，若" n (U_k - b_o)' Sigma^(-1) (U_k - b_o) "的观测值" >= chi_(p, alpha)^2, quad P r{chi_p^2 >= chi_(p, alpha)^2} = alpha. $)
特别地，假设我们希望针对自然备择假设检验 $H_o : delta = mu^((1)) - mu^((2)) = delta_o$，例如常有的 $delta_o = 0$。此情形下，当 $delta_o = 0$ 时，原假设为均值向量相等，即 $mu^((1)) = mu^((2))$，检验统计量为 $z = n (overline(X)_1 - overline(X)_2)' Sigma^(-1) (overline(X)_1 - overline(X)_2) ~ chi_p^2$，其中 $1/n = 1/n_1 + 1/n_2$，检验准则为
#eqn("6.11.2", $ "拒绝" H_o : mu^((1)) - mu^((2)) = 0 "，若" z "的观测值" >= chi_(p, alpha)^2, quad P r{chi_p^2 >= chi_(p, alpha)^2} = alpha. $)
数值例子可参考例 6.2.3。还可以确定检验的功效，或在备择假设下拒绝 $H_o : delta = mu^((1)) - mu^((2)) = delta_o$ 的概率；此时 $z$ 的分布为自由度为 $p$、非中心参数为 $lambda = (n_1 n_2)/(n_1 + n_2) (delta - delta_o)' Sigma^(-1) (delta - delta_o)$，$delta = mu^((1)) - mu^((2))$ 的非中心卡方变量，其中 $n_1$ 与 $n_2$ 为样本容量。在原假设下，非中心参数 $lambda$ 等于零。功效为
#eqn("6.11.3", $ "Power" = P r{"拒绝" H_o | H_1} = P r{chi_p^2 (lambda) >= chi_(p, alpha)^2}. $)
当总体协方差矩阵相同且公共协方差矩阵未知时，也可按与单总体情形平行的步骤构造检验均值向量线性函数的统计量，所得准则基于 Hotelling 的 $T^2$ 统计量来检验 $H_o : mu^((1)) = mu^((2))$。

#heading(level: 3, outlined: true, bookmarked: true)[6.11.1　相等但未知的协方差矩阵]

我们按 6.11 节相同的程序检验关于线性函数 $b = a_1 mu^((1)) + dots.c + a_k mu^((k))$ 的假设，其中 $a_1, dots, a_k$ 为已知实标量常数，$mu^((j))$，$j = 1, dots, k$ 为总体均值。我们希望检验假设 $H_o : b = b_o$（给定），其含义是全部均值 $mu^((j))$（$j = 1, dots, k$）与 $a_1, dots, a_k$ 均给定。设 $U_k = a_1 overline(X)_1 + dots.c + a_k overline(X)_k$ 如前所定义。则 $EE[U_k] = b$，$"Cov"(U_k) = (a_1^2/n_1 + dots.c + a_k^2/n_k) Sigma$，其中 $(a_1^2/n_1 + dots.c + a_k^2/n_k) equiv 1/n$（$n$ 为某符号）。公共协方差矩阵 $Sigma$ 的 MLE 为 $1/(n_1 + dots.c + n_k)(S_1 + dots.c + S_k)$，其中 $S_j$ 是第 $j$ 个 Gaussian 总体的样本乘积和矩阵。已经建立 $S = S_1 + dots.c + S_k$ 具有自由度为 $(n_1 - 1) + dots.c + (n_k - 1) = N - k$ 的 Wishart 分布，$N = n_1 + dots.c + n_k$，即
#eqn("6.11.4", $ S ~ W_p (N - k, Sigma), quad Sigma > O, quad N = n_1 + dots.c + n_k. $)
于是当 $Sigma$ 未知时，由与 6.3 节单总体情形平行的推导可得
#eqn("6.11.5", $ w equiv n (U_k - b)' S^(-1) (U_k - b) ~ "2 型 beta"(p/2, (N - k - p)/2), $)
或者说 $w$ 具有参数为 $(p/2, (N - k - p)/2)$ 的实标量 2 型 beta 分布。令 $w = p/(N - k - p) F$，则 $F$ 是自由度为 $p$ 与 $N - k - p$ 的 $F$ 统计量。

#thm("6.11.1")[设 $U_k, n, N, b, S$ 如上定义。则 $w = n (U_k - b)' S^(-1) (U_k - b)$ 具有参数为 $(p/2, (N - k - p)/2)$ 的实标量 2 型 beta 分布。令 $w = p/(N - k - p) F$，则 $F$ 是自由度为 $p$ 与 $N - k - p$ 的 $F$ 统计量。]

因此为检验假设 $H_o : b = b_o$（给定），准则如下：
#eqn("6.11.6", $ "拒绝" H_o "，若" F = (N - k - p)/p w "的观测值" >= F_(p, N - k - p, alpha), $)
#eqn("6.11.7", $ "其中" P r{F_(p, N - k - p) >= F_(p, N - k - p, alpha)} = alpha. $)
注意利用实标量 1 型与 2 型 beta 随机变量之间的联系，可以对该 $F$ 统计量得到若干性质。

此情形已在定理 6.3.4 中对 $k = 2$ 的情形涵盖。

#heading(level: 2, outlined: true, bookmarked: true)[6.12　独立 Gaussian 总体中协方差矩阵的相等性]

设 $X_j ~ N_p (mu^((j)), Sigma_j)$，$Sigma_j > O$，$j = 1, dots, k$，为相互独立分布的 $p$ 元实 Gaussian 总体。考虑来自这 $k$ 个总体、容量为 $n_1, dots, n_k$ 的简单随机样本，样本值记为 $X_(j q)$，$q = 1, dots, n_j$，iid 如 $X_(j 1)$，$j = 1, dots, k$。样本乘积和矩阵（分别记为 $S_1, dots, S_k$）独立分布为自由度 $n_j - 1$（$j = 1, dots, k$）的 Wishart 矩阵随机变量。全部样本值的联合密度于是为
#eqn("6.12.1", $ L = product_(j = 1)^k L_j, quad L_j = e^(-1/2 "tr"(Sigma_j^(-1) S_j) - n_j/2 (overline(X)_j - mu^((j)))' Sigma_j^(-1) (overline(X)_j - mu^((j))))/((2 pi)^(n_j p/2) |Sigma_j|^(n_j/2)), $)
其中 $mu^((j))$ 与 $Sigma_j$ 的 MLE 为 $hat(mu)^((j)) = overline(X)_j$ 与 $hat(Sigma)_j = 1/n_j S_j$。$L$ 在整个参数空间中的最大值为
#ceq($ max_Omega L = product_(j = 1)^k max L_j = ({product_(j = 1)^k n_j^(n_j p/2)} e^(-N p/2))/((2 pi)^(N p/2) {product_(j = 1)^k |S_j|^(n_j/2)}), quad N = n_1 + dots.c + n_k. quad "(i)" $)
我们来检验协方差矩阵相等的假设：
#ceq($ H_o : Sigma_1 = Sigma_2 = dots.c = Sigma_k = Sigma, $)
其中 $Sigma$ 未知。在此原假设下，$mu^((j))$ 的 MLE 为 $overline(X)_j$，公共 $Sigma$ 的 MLE 为 $1/N (S_1 + dots.c + S_k) = 1/N S$，$N = n_1 + dots.c + n_k$，$S = S_1 + dots.c + S_k$。于是 $H_o$ 下 $L$ 的最大值为
#ceq($ max_(H_o) L = (N^(N p/2) e^(-N p/2))/((2 pi)^(N p/2) |S|^(N/2)), quad "(ii)" $)
而 $lambda$ 准则如下：
#eqn("6.12.2", $ lambda = frac(N^(N p/2), |S|^(N p/2)) frac(product_(j = 1)^k |S_j|^(n_j/2), product_(j = 1)^k n_j^(n_j p/2)). $)
考虑对任意 $h$ 的 $lambda$ 的 $h$ 阶矩。令 $c = N^(N p/2) / product_(j = 1)^k n_j^(n_j p/2)$，
#eqn("6.12.3", $ lambda^h = c^h frac(product_(j = 1)^k |S_j|^(n_j h/2), |S|^(N h/2)) = c^h (product_(j = 1)^k |S_j|^(n_j h/2)) |S|^(-N h/2). $)
造成困难的因子 $|S|^(-N h/2)$ 将替换为等价积分。令 $Y > O$ 为实 $p times p$ 正定矩阵，我们有恒等式
#eqn("6.12.4", $ |S|^(-N h/2) = 1/(Gamma_p (N h/2)) integral_(Y > O) |Y|^(N h/2 - (p + 1)/2) e^(-"tr"(Y S)) d Y, quad "Re"(N h/2) > (p - 1)/2, S > O, $)
其中
#ceq($ "tr"(Y S) = "tr"(Y S_1) + dots.c + "tr"(Y S_k). quad "(iii)" $)
于是将 (6.12.4) 代入 (6.12.3) 后，$lambda^h$ 分解为涉及 $S_j$（$j = 1, dots, k$）的乘积；这使我们可以对 $S_j$ 的密度积分，这些密度是自由度为 $m_j = n_j - 1$ 的 Wishart 密度。注意到涉及 $S_j$ 的指数为 $-1/2 "tr"(Sigma_j^(-1) S_j) - "tr"(Y S_j) = -1/2 "tr"[S_j (Sigma_j^(-1) + 2 Y)]$，对 $S_j$ 的 Wishart 密度积分给出如下结果：
#ceq($ product_(j = 1)^k 1/(2^(m_j p/2) Gamma_p (m_j/2) |Sigma_j|^(m_j/2)) integral_(S_j > O) |S_j|^(m_j/2 + n_j h/2 - (p + 1)/2) e^(-1/2 "tr"[S_j (Sigma_j^(-1) + 2 Y)]) d S_j $)
#ceq($ = product_(j = 1)^k (2^(n_j h/2) Gamma_p (m_j/2 + n_j h/2) |Sigma_j^(-1) + 2 Y|^(-(m_j/2 + n_j h/2)))/(Gamma_p (m_j/2) |Sigma_j|^(m_j/2)) $)
#ceq($ = 2^(N p h/2) product_(j = 1)^k (|Sigma_j|^(n_j h/2) |I + 2 Sigma_j Y|^(-(m_j/2 + n_j h/2)) Gamma_p (m_j/2 + n_j h/2))/(Gamma_p (m_j/2)). quad "(iv)" $)
于是，将 (iv) 代入 $EE[lambda^h]$，我们有
#eqn("6.12.5", $ EE[lambda^h] = (c^h 2^(N p h/2))/(Gamma_p (N h/2)) integral_(Y > O) |Y|^(N h/2 - (p + 1)/2) product_(j = 1)^k {frac(|Sigma_j|^(n_j h/2) |I + 2 Sigma_j Y|^(-(m_j/2 + n_j h/2)) Gamma_p (m_j/2 + n_j h/2), Gamma_p (m_j/2))} d Y, $)
这是 $lambda$ 的非零 $h$ 阶矩。当 $Sigma_1 = dots.c = Sigma_k = Sigma$ 时得到 $h$ 阶零矩。在零情形下，
#ceq($ product_(j = 1)^k |I + 2 Y Sigma_j|^(-(m_j/2 + n_j h/2)) |Sigma_j|^(n_j h/2) frac(Gamma_p (m_j/2 + n_j h/2), Gamma_p (m_j/2)) = |Sigma|^(N h/2) |I + 2 Y Sigma|^(-((N - k)/2 + N h/2)) product_(j = 1)^k frac(Gamma_p (m_j/2 + n_j h/2), Gamma_p (m_j/2)). quad "(v)" $)
然后将 (v) 代入 (6.12.5) 并对 $Y$ 积分，得到
#eqn("6.12.6", $ EE[lambda^h | H_o] = c^h frac(Gamma_p ((N - k)/2), Gamma_p ((N - k)/2 + N h/2)) product_(j = 1)^k frac(Gamma_p ((n_j - 1)/2 + n_j h/2), Gamma_p ((n_j - 1)/2)). $)
注意到当 $h = 0$ 时，$EE[lambda^h | H_o] = 1$。对 $h = s - 1$（$s$ 为复参数），我们得到 $lambda$ 的密度（记为 $f(lambda)$）的 Mellin 变换，它可用 $H$ 函数表示如下：
#eqn("6.12.7", $ f(lambda) = 1/(c {product_(j = 1)^k Gamma_p ((n_j - 1)/2)}) Gamma_p ((N - k)/2) H_(1, k)^(k, 0) (lambda | mat((-k/2, N/2); (-1/2, n_j/2), j = 1, dots, k)), quad 0 < lambda < 1, $)
且在其余处为零，其中 $H$ 函数在 5.4.3 节定义，更多细节可见 Mathai 与 Saxena (1978) 以及 Mathai 等 (2010)。由于 gamma 中 $h/2$ 的系数，即 $n_1, dots, n_k$ 与 $N$，都是正整数，可用 gamma 函数的乘法公式展开所有 gamma，然后 $f(lambda)$ 也可用 $G$ 函数表示。由 (6.12.5) 可以注意到，为得到非零矩从而非零密度，必须对 (6.12.5) 中的 $Y$ 积分。对于一般 $k$ 这尚未完成。对 $k = 2$，可用 zonal 多项式得到 (6.12.5) 中积分的级数形式。相当复杂的推导从略。

#heading(level: 3, outlined: true, bookmarked: true)[6.12.1　渐近行为]

现在考察当 $n_j -> infinity$（$j = 1, dots, k$），$N = n_1 + dots.c + n_k$ 时 $-2 ln lambda$ 的渐近行为。展开 (6.12.6) 中涉及 $h$ 的 gamma 比中的实矩阵变量 gamma 函数，我们有
#ceq($ frac(product_(j = 1)^k Gamma_p (n_j/2 (1 + h) - 1/2), Gamma_p (N/2 (1 + h) - k/2)) -> frac(product_(j = 1)^k product_(i = 1)^p Gamma(n_j/2 (1 + h) - 1/2 - (i - 1)/2), product_(i = 1)^p Gamma(N/2 (1 + h) - k/2 - (i - 1)/2)), quad "(i)" $)
不计含 $pi$ 的因子。令当 $n_j -> infinity$（$j = 1, dots, k$）时 $n_j/2 (1 + h) -> infinity$，$j = 1, dots, k$，且 $N/2 (1 + h) -> infinity$，$N -> infinity$，现在用 Stirling 渐近公式表示 (i) 中所有 gamma 函数。对分子，我们有
#ceq($ product_(j = 1)^k product_(i = 1)^p Gamma(n_j/2 (1 + h) - 1/2 - (i - 1)/2) -> product_(j = 1)^k product_(i = 1)^p (2 pi)^(1/2) [n_j/2 (1 + h)]^(n_j/2 (1 + h) - 1/2 - (i - 1)/2 - 1/2) e^(-n_j/2 (1 + h)) $)
#ceq($ = product_(j = 1)^k (sqrt(2 pi))^p n_j^(n_j p/2 (1 + h) - p/2 - p(p + 1)/4) (1 + h)^(n_j p/2 (1 + h) - p/2 - p(p + 1)/4) e^(-n_j p/2 (1 + h)) $)
#ceq($ = (sqrt(2 pi))^(k p) product_(j = 1)^k n_j^(n_j p/2 (1 + h) - p/2 - p(p + 1)/4) e^(-N p/2 (1 + h)) times (1 + h)^(N p/2 (1 + h) - k p/2 - k p(p + 1)/4), quad "(ii)" $)
而 (i) 中的分母具有如下渐近表示：
#ceq($ product_(i = 1)^p Gamma(N/2 (1 + h) - k/2 - (i - 1)/2) -> product_(i = 1)^p (2 pi)^(1/2) [N/2]^(N/2 (1 + h) - k/2 - (i - 1)/2 - 1/2) e^(-N/2 (1 + h)) $)
#ceq($ = (sqrt(2 pi))^p N^(N p/2 (1 + h) - k p/2 - p(p + 1)/4) e^(-N p/2 (1 + h)) (1 + h)^(N p/2 (1 + h) - k p/2 - p(p + 1)/4)? $)
#ceq($ = (sqrt(2 pi))^p N^(N p/2 (1 + h) - k p/2 - p(p + 1)/4) e^(-N p/2 (1 + h)) times (1 + h)^(N p/2 (1 + h) p - k p/2 - p(p + 1)/4). quad "(iii)" $)
现在展开常数部分 $Gamma_p ((N - k)/2) / product_(j = 1)^k Gamma_p ((n_j - 1)/2)$ 中的 gamma，然后处理 $c^h$，可见含 $pi$、$n_j$ 与 $N$ 的因子都消去，剩下
#ceq($ (1 + h)^(-(k - 1) (p(p + 1))/4). $)
因此 $-2 ln lambda -> chi_((k - 1) p(p + 1)/2)^2$，于是有如下结果。

#thm("6.12.1")[考虑 (6.12.2) 中的 $lambda$ 准则或 (6.12.7) 中的零密度。当 $n_j -> infinity$，$j = 1, dots, k$ 时，$-2 ln lambda$ 的渐近零密度为自由度 $(k - 1) p(p + 1)/2$ 的实标量卡方。]

注意到原假设 $H_o : Sigma_1 = dots.c = Sigma_k = Sigma$（$Sigma$ 未知）所约束的参数个数为 $(k - 1)$ 乘以 $Sigma$ 中不同参数的个数 $p(p + 1)/2$，这与 $H_o$ 下渐近卡方分布的自由度一致。
