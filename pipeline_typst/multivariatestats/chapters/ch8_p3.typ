#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 2, outlined: true, bookmarked: true)[8.3　奇异实情形]

若 $p times p$ 实矩阵变量 gamma 分布（参数为 $(alpha, beta)$、$B > O$）是奇异半正定的，则其 $p times p$ 元密度不存在。当 $alpha = m/2$、$m >= p$、$B = 1/2 Sigma^(-1)$、$Sigma > O$ 时，gamma 密度称为自由度为 $m$、参数矩阵为 $Sigma > O$ 的 Wishart 密度。若 gamma 矩阵或 Wishart 矩阵的秩 $r < p$（此时它们半正定），所得分布称为奇异的。可以证明，此情形实际上有非奇异的 $r times r$ 元 gamma 或 Wishart 分布。为证明这一点，需要下面给出的矩阵理论结果。

设 $A = A' >= O$（非负定）为秩 $r < p$ 的 $p times p$ 实矩阵，初等矩阵 $E_1, E_2, dots, E_k$ 使得对 $A$ 作用后
#ceq($ E_k dots.c E_2 E_1 A E'_1 E'_2 dots.c E'_k = mat(I_r, O_1; O_2, O_3) $)
其中 $O_1, O_2, O_3$ 为零矩阵，$O_3$ 为 $(p - r) times (p - r)$ 阶。则
#ceq($ A = E_1^(-1) dots.c E_k^(-1) mat(I_r, O_1; O_2, O_3) E'_k^(-1) dots.c E'_1^(-1) = Q mat(I_r, O_1; O_2, O_3) Q', $)
其中 $Q$ 为初等矩阵之逆的乘积，故非奇异。令 $Q = mat(Q_11, Q_12; Q_21, Q_22)$，$Q_11$ 为 $r times r$，$Q_22$ 为 $(p - r) times (p - r)$，则
#ceq($ Q mat(I_r, O_1; O_2, O_3) = mat(Q_11, Q_12; Q_21, Q_22) mat(I_r, O; O, O) = mat(Q_11, O; Q_21, O). $)
注意
#ceq($ Q mat(I_r, O; O, O) Q' = mat(Q_11 Q_11', Q_11 Q_21'; Q_21 Q_11', Q_21 Q_21') = mat(Q_11; Q_21) [Q_11', Q_21'] = A_1 A'_1 $)
其中 $A_1 = mat(Q_11; Q_21)$ 为满秩 $p times r$ 矩阵（$r < p$），故 $A_1$ 的 $r$ 列全部线性无关。此结果也可由以下事实得出：当 $A >= O$ 时其特征值非负，且 $A$ 对称，故存在正交矩阵 $P$（$P P' = I$，$P' P = I$）使
#ceq($ A = P mat(D, O; O, O) P' = lambda_1 P_1 P'_1 + dots.c + lambda_r P_r P'_r + 0 P_(r+1) P'_(r+1) + dots.c + 0 P_p P'_p = P_((1)) D P'_((1)), $)
其中 $D = "diag"(lambda_1, dots, lambda_r)$，$P_((1)) = [P_1, dots, P_r]$，$P = [P_1, dots, P_r, dots, P_p]$，$P_1, dots, P_p$ 为正交矩阵 $P$ 的列，$lambda_1, dots, lambda_r, 0, dots, 0$ 为 $A$ 的特征值，$lambda_j > 0$（$j = 1, dots, r$），$P_((1))$ 含 $P$ 的前 $r$ 列。前 $r$ 个特征值必须为正，因为 $A$ 是秩 $r$ 的非负定矩阵。现在可写 $A = P_((1)) D P'_((1)) = A_1 A'_1$，其中 $A_1 = P_((1)) D^(1/2)$。注意到 $A_1$ 为 $p times r$ 且秩为 $r < p$。于是有如下结果：

#thm("8.3.1")[设 $A = A'$ 为实 $p times p$ 半正定矩阵 $A >= O$，秩 $r < p$。则 $A$ 可表示为 $A = A_1 A'_1$，其中 $A_1$ 为 $p times r$（$r < p$）的秩 $r$ 矩阵，或等价地，$p times r$ 矩阵 $A_1$ 的 $r$ 列全部线性无关。]

对 Wishart 矩阵，定理 8.3.1 可解释如下：设 $p times 1$ 向量随机变量 $X_j$ 具有非奇异 Gaussian 分布，均值为零向量，协方差矩阵 $Sigma$ 正定。设 $X_j$（$j = 1, dots, n$）独立分布，即 $X_j ~^"iid" N_p (O, Sigma)$，$Sigma > O$，$j = 1, dots, n$。令 $p times n$ 样本矩阵为 $X = [X_1, dots, X_n]$，则 $X_1, dots, X_n$ 或 $X$ 的联合密度（记作 $f (X)$）为
#eqn("8.3.1", $ f (X) d X = 1/((2 pi)^(n p/2) |Sigma|^(n/2)) e^(-1/2 sum_(j=1)^n X'_j Sigma^(-1) X_j) d X = 1/((2 pi)^(n p/2) |Sigma|^(n/2)) e^(-1/2 "tr"(Sigma^(-1) X X')) d X. $)
令 $W = X X'$，若 $n >= p$，则 $p times p$ 矩阵 $W$ 正定；否则当 $n < p$ 时，$W$ 奇异。先考虑 $n >= p$ 情形，这也将给出先前作为实矩阵变量 gamma 密度特例得到的实 Wishart 密度的推导。注意到可应用定理 4.2.3 用 $d W$ 表示 $d X$，即
#ceq($ d X = pi^(n p/2)/(Gamma_p (n/2)) |W|^(n/2 - (p + 1)/2) d W. $)
因此，若 $W$ 的密度记作 $f_1 (W)$，则把 (8.3.1) 中的 $d X$ 用 $d W$ 表示即可得到 $f_1 (W)$，即
#eqn("8.3.2", $ f_1 (W) = 1/(2^(n p/2) Gamma_p (n/2) |Sigma|^(n/2)) |W|^(n/2 - (p + 1)/2) e^(-1/2 "tr"(Sigma^(-1) W)) $)
对 $n >= p$，$W > O$，$Sigma > O$，且在别处 $f_1 (W) = 0$。这是自由度为 $n$（$n >= p$）、参数矩阵为 $Sigma > O$ 的非奇异 Wishart 分布的密度，记作 $W ~ W_p (n, Sigma)$，$Sigma > O$，$n >= p$。此前已证明，当 $X_j ~^"iid" N_p (mu, Sigma)$（$j = 1, dots, n$），其中 $mu != O$ 为共同 $p times 1$ 均值向量，$Sigma$ 为正定协方差矩阵时，
#ceq($ W = (X - overline(X))(X - overline(X))' ~ W_p (n - 1, Sigma), quad Sigma > O quad "for" n - 1 >= p, $)
其中 $overline(X) = [overline(X), dots, overline(X)]$，$overline(X) = 1/n (X_1 + dots.c + X_n)$。于是有如下结果：

#thm("8.3.2")[设 $X_j ~^"iid" N_p (mu, Sigma)$，$Sigma > O$，$j = 1, dots, n$。令 $X = [X_1, dots, X_n]$，$W = X X'$。则当 $mu = O$ 时，$p times p$ 正定矩阵 $W ~ W_p (n, Sigma)$，$Sigma > O$，$n >= p$。若 $mu != O$，则 $W = (X - overline(X))(X - overline(X))' ~ W_p (n - 1, Sigma)$，$Sigma > O$，$n - 1 >= p$，其中 $overline(X) = [overline(X), dots, overline(X)]$，$overline(X) = 1/n (X_1 + dots.c + X_n)$。]

现在考虑 $n < p$ 情形。为避免与非奇异情形的 $n$ 混淆，把 $n$ 记作 $r < p$。令 $X$ 如前定义，$X$ 为 $p times r$ 实矩阵，$n = r < p$。令 $T_1 = X X'$，$T_2 = X' X$，其中 $X' X$ 为 $r times r$ 正定矩阵，因为 $X$ 与 $X'$ 都是秩 $r < p$ 的满秩矩阵。因此 $T_2 = X' X$ 的全部特征值为正；$T_1$ 的特征值或为正或等于零，因为 $T_1$ 为实半正定矩阵。设 $lambda$ 为 $T_2$ 的非零特征值，考虑如下行列式（记作 $delta$），利用 1.3 节给出的分块矩阵行列式性质以两种方式展开：
#eqn("8.3.3", $ delta &= abs(mat(sqrt(lambda) I_p, X; X', sqrt(lambda) I_r)) \
    &= |sqrt(lambda) I_p| |sqrt(lambda) I_r - X' (sqrt(lambda) I_p)^(-1) X| \
    &= (sqrt(lambda))^(p - r) |lambda I_r - X' X|; quad delta \
    &= 0 \
    &=> |lambda I_r - X' X| \
    &= 0, $)
这表明 $lambda$ 是 $X' X$ 的特征值。现在如下展开 $delta$：
#eqn("8.3.4", $ delta = |sqrt(lambda) I_r| |sqrt(lambda) I_p - X (sqrt(lambda) I_r)^(-1) X'| = (sqrt(lambda))^(-p + r) |lambda I_p - X X'|; quad delta = 0 => |lambda I_p - X X'| = 0, $)
因此 $T_2 = X' X$ 的全部 $r$ 个非零特征值也是 $T_1 = X X'$ 的特征值，$T_1$ 的其余特征值为零。此外还有 $|I_r - X' X| = |I_p - X X'|$。这些结果现表述为定理。

#thm("8.3.3")[设 $X$ 为满秩 $r < p$ 的 $p times r$ 矩阵。设实 $p times p$ 半正定矩阵 $T_1 = X X'$ 与 $r times r$ 实正定矩阵 $T_2 = X' X$。则：(a) $T_2$ 的 $r$ 个正特征值与 $T_1$ 的相同，$T_1$ 的其余特征值等于零；(b) $|I_r - X' X| = |I_p - X X'|$。]

为处理奇异情形，需要关于 $p$ 元实 Gaussian 分布与实 Wishart 分布之间联系的更多结果。设 $p times 1$ 向量 $X_j$ 具有 $p$ 元实 Gaussian 分布，均值为零向量，协方差矩阵正定，$X_j ~^"iid" N_p (O, Sigma)$，$Sigma > O$，$j = 1, dots, r$，$r < p$。令 $X = [X_1, dots, X_r]$ 为 $p times r$ 矩阵，此情形下它也是样本矩阵。我们要求 $r < p$ 时 $T_1 = X X'$ 的分布，其中 $T_1$ 对应于奇异 Wishart 矩阵。设 $T$ 为主对角元为正的 $r times r$ 下三角矩阵，$G$ 为 $r times p$（$r < p$）半正交矩阵，即 $G G' = I_r$，则有表示 $X' = T G$，故
#eqn("8.3.5", $ d X' = { product_(j=1)^r t_(j j)^(p - j) } d T h (G), quad p >= r, $)
其中 $h (G)$ 是与 $G$ 相关的微分元素。于是应用定理 4.2.2，有
#eqn("8.3.6", $ integral_(V_(r, p)) h (G) = 2^r pi^(p r/2)/(Gamma_r (p/2)), quad p >= r, $)
其中 $V_(r, p)$ 是 Stiefel 流形或 $r times p$（$r < p$）半正交矩阵空间。注意到 $X'$ 的密度（记作 $f_(X') (X')$）为
#ceq($ f_(X') (X') d X' = (e^(-1/2 sum_(j=1)^r X'_j Sigma^(-1) X_j))/((2 pi)^(p r/2) |Sigma|^(r/2)) d X' = (e^(-1/2 "tr"(X' Sigma^(-1) X)))/((2 pi)^(p r/2) |Sigma|^(r/2)) d X'. $)
令 $T_2 = X' Sigma^(-1) X$，或当 $Sigma = I$ 时简记 $T_2 = X' X$；注意令 $Y = Sigma^(-1/2) X => d Y = |Sigma|^(-r/2) d X$ 可消去 $Sigma$。现在利用定理 4.2.3 用 $d T_2$ 表示 $d X'$，得到如下结果：

#thm("8.3.4")[设 $X_j ~^"id" N_p (mu, Sigma)$，$Sigma > O$，$j = 1, dots, r$，$r < p$。令 $X = [X_1, dots, X_r]$，$overline(X) = 1/r (X_1 + dots.c + X_r)$，$overline(X)_m = (overline(X), dots, overline(X))$。令 $T_2 = X' Sigma^(-1) X$，或当 $Sigma = I$ 时 $T_2 = X' X$。当 $mu = O$ 时，$T_2$ 具有如下密度（记作 $f_t (T_2)$）：
#ceq($ f_t (T_2) = 1/(2^(p r/2) Gamma_r (p/2)) |T_2|^(p/2 - (r + 1)/2) e^(-1/2 "tr"(T_2)), quad T_2 > O, quad r <= p, quad (8.3.7) $)
且在别处为零。注意 $r times r$ 矩阵 $T_2 = X' X$（或当 $Sigma != I$ 时 $T_2 = X' Sigma^(-1) X$）具有自由度为 $p$、参数矩阵为 $I$ 的 Wishart 分布，即 $T_2 ~ W_r (p, I)$，$r <= p$。当 $mu != O$ 时，$T_2 = (X - overline(X))' Sigma^(-1) (X - overline(X))$ 具有自由度为 $p - 1$ 的 Wishart 分布，或等价地 $T_2 ~ W_r (p - 1, I)$，$r <= p - 1$。]

#heading(level: 3, outlined: true, bookmarked: true)[8.3.1　奇异 Wishart 与矩阵变量 gamma 分布：实情形]

现在考虑奇异矩阵变量 gamma 分布的情形。设 $p times 1$ 向量 $X_j$ 具有 $p$ 元实 Gaussian 分布，均值为零向量，协方差矩阵正定，$X_j ~^"iid" N_p (O, Sigma)$，$Sigma > O$，$j = 1, dots, r$，$r < p$。为方便，令 $Sigma = I_p$。令 $X = [X_1, dots, X_r]$ 为 $p times r$ 样本矩阵。则当 $r >= p$ 时，$X X'$ 服从自由度为 $r >= p$ 的 Wishart 矩阵分布，即 $X X' ~ W_p (r, I)$，$r >= p$。此结果对任意正定矩阵 $Sigma$ 仍成立，只需把 $I$ 替换为 $Sigma$。若 $r < p$（对应奇异情形），$X X'$ 的分布如何？此情形实矩阵 $X X' >= O$（半正定），$X$ 的密度（记作 $f_1 (X)$）为
#eqn("8.3.8", $ f_1 (X) d X = (e^(-1/2 "tr"(X X')))/((2 pi)^(r p/2)) d X. $)
设 $W_2$ 为具有 $n >= p$ 个自由度的 $p times p$ 非奇异 Wishart 矩阵，即 $W_2 ~ W_p (n, I)$。设 $X$ 与 $W_2$ 独立分布。则 $X$ 与 $W_2$ 的联合密度（记作 $f_2 (X, W_2)$）为
#ceq($ f_2 (X, W_2) = (e^(-1/2 "tr"(X X' + W_2)))/((2 pi)^(p r/2) 2^(n p/2) Gamma_p (n/2)) |W_2|^(n/2 - (p + 1)/2) $)
对 $W_2 > O$，$X X' >= O$，$n >= p$，$r < p$。令 $U = X X' + W_2 > O$，$U$ 与 $X$ 的联合密度记作 $f_3 (X, U)$，则
#ceq($ f_3 (X, U) = (e^(-1/2 "tr"(U)))/((2 pi)^(p r/2) 2^(n p/2) Gamma_p (n/2)) |U - X X'|^(n/2 - (p + 1)/2), quad n >= p, quad r < p, $)
其中
#ceq($ |U - X X'| = |U| |I - U^(-1/2) X X' U^(-1/2)|. $)
对固定的 $U$ 令 $V = U^(-1/2) X$，$d V = |U|^(r/2) d X$，则 $U$ 与 $V$ 的联合密度（记作 $f_4 (U, V)$）为
#eqn("8.3.9", $ f_4 (U, V) = |U|^(n/2 + r/2 - (p + 1)/2) (e^(-1/2 "tr"(U)))/((2 pi)^(p r/2) 2^(n p/2) Gamma_p (n/2)) |I - V V'|^(n/2 - (p + 1)/2). $)
注意到 $U$ 与 $V$ 独立分布。借助实矩阵变量 gamma 积分对 $U$ 积分，得到 $V$ 的密度（记作 $f_5 (V)$）为
#eqn("8.3.10", $ f_5 (V) = c |I - V V'|^(n/2 - (p + 1)/2) = c |I - V' V|^(n/2 - (p + 1)/2), $)
这里用到定理 8.3.3(b)，其中 $V$ 为 $p times r$（$r < p$），$c$ 为归一化常数。于是有如下结果：

#thm("8.3.5")[设 $X = [X_1, dots, X_r]$，$X_j ~^"iid" N_p (O, I)$，$j = 1, dots, r$，$r < p$。设 $p times p$ 实正定矩阵 $W_2$ 服从自由度为 $n$ 的 Wishart 分布，即 $W_2 ~ W_p (n, I)$。令 $U = X X' + W_2 > O$，$V = U^(-1/2) X$，其中 $V$ 为 $p times r$（$r < p$）满秩 $r$ 矩阵。注意到 $V V' >= O$（半正定）。则 $r times p$ 矩阵 $V'$ 与矩阵 $S = V' V$ 的密度（分别记作 $f_5 (V)$ 与 $f_6 (S)$）如下（$U$ 与 $V$ 独立分布）：
#eqn("8.3.11", $ f_5 (V) = (Gamma_r (p/2))/pi^(p r/2) (Gamma_r ((n + r)/2))/(Gamma_r (p/2) Gamma_r ((n - p + r)/2)) |I - V' V|^(n/2 - (p + 1)/2), $)
以及
#eqn("8.3.12", $ f_6 (S) = (Gamma_r ((n + r)/2))/(Gamma_r (p/2) Gamma_r ((n - p + r)/2)) |S|^(p/2 - (r + 1)/2) |I - S|^((n - p + r)/2 - (r + 1)/2), quad n >= p, quad r < p, quad S > O. $)]

#proof[由定理 8.3.3(b)，$|I_p - V V'| = |I_r - V' V|$。注意到 $V V'$ 为 $p times p$ 半正定，而 $V' V$ 为 $r times r$ 正定。还有 $n/2 - (p + 1)/2 = (n - p + r)/2 - (r + 1)/2$。令 $S = V' V$，应用定理 4.2.3 用 $d S$ 表示 $d V'$，则对 $r < p$，
#ceq($ d V' = pi^(r p/2)/(Gamma_r (p/2)) |S|^(p/2 - (r + 1)/2) d S. quad "(i)" $)
现在利用 1 型 beta 积分对 $S$ 积分，有
#ceq($ integral_(S > O) |S|^(p/2 - (r + 1)/2) |I - S|^((n - p + 1)/2 - (r + 1)/2) d S = (Gamma_r (p/2) Gamma_r ((n - p + r)/2))/(Gamma_r ((n + r)/2)) quad "(ii)" $)
对 $n >= p$，$r < p$。(8.3.11) 与 (8.3.12) 中的归一化常数由 (i) 与 (ii) 得出。证毕。]

此时考虑 (8.2.8) 中行列式方程的奇异版本。设 $W_1$ 与 $W_2$ 为独立分布的 $p times p$ 实矩阵，其中 $W_1 = X X'$，$X = [X_1, dots, X_r]$，$X_j ~^"iid" N_p (O, I)$，$j = 1, dots, r$，$r < p$；正定矩阵 $W_2 ~ W_p (n, I)$，$n >= p$。方程
#ceq($ |W_1 - mu (W_1 + W_2)| &= O \
    &=> |X X' - mu (X X' + W_2)| \
    &= 0 \
    &=> |U^(-1/2) X X' U^(-1/2) - mu I_p| \
    &= 0, quad U \
    &= X X' + W_2 > O \
    &=> |V V' - mu I_p| \
    &= 0, $)
进而表明 $mu$ 是 $V V' >= O$ 的特征值，所有特征值或为正或为零。然而由 (8.3.3) 与 (8.3.4) 有
#ceq($ |V V' - mu I_p| = 0 => |V' V - mu I_r| = 0. $)
因此有如下结果：

#thm("8.3.6")[设 $X$ 为 $p times r$ 矩阵，其列独立同分布为 $N_p (O, I)$，$r < p$。设 $W_1 = X X' >= O$ 为 $p times p$ 半正定矩阵，$W_2 > O$ 为具有 $n$ 个自由度的 $p times p$ Wishart 分布矩阵，即 $W_2 ~ W_p (n, I)$，$n >= p$，并设 $W_1$ 与 $W_2$ 独立分布。则 $U = W_1 + W_2 > O$ 与 $V = U^(-1/2) X$ 独立分布。此外，
#ceq($ |W_1 - mu (W_1 + W_2)| = 0 => |V' V - mu I_r| = 0 $)
其中根 $mu_j > 0$（$j = 1, dots, r$）是 $V' V > O$ 的特征值，而 $V V'$ 的特征值为 $mu_j > 0$（$j = 1, dots, r$），其余 $p - r$ 个特征值等于零。]

令 $S = P D P'$，$D = "diag"(mu_1, dots, mu_r)$，$P P' = I_r$，$P' P = I_r$。则应用定理 8.2.2，在关于正交矩阵 $P$ 的微分元素积分后，
#ceq($ d S = pi^(r^2/2)/(Gamma_r (r/2)) { product_(i < j) (mu_i - mu_j) } d D. $)
代入定理 8.3.5 的 $f_6 (S)$，得到如下结果：

#thm("8.3.7")[设 $mu_1, dots, mu_r$ 为行列式方程 $|W_1 - mu (W_1 + W_2)| = 0$ 的非零根，其中 $W_1 = X X'$，$X = [X_1, dots, X_r]$，$X_j ~^"iid" N_p (O, I)$，$j = 1, dots, r < p$，$W_2 ~ W_p (n, I)$，$n >= p$，且 $W_1, W_2$ 独立分布。令 $mu_1 > mu_2 > dots.c > mu_r > 0$，$r < p$，则非零根 $mu_1, dots, mu_r$ 的联合密度（记作 $f_mu (mu_1, dots, mu_r)$）为
#eqn("8.3.13", $ f_mu (mu_1, dots, mu_r) = pi^(r^2/2)/(Gamma_r (r/2)) (Gamma_r ((n + r)/2))/(Gamma_r (p/2) Gamma_r ((n - p + r)/2)) times { product_(j=1)^r mu_j^(p/2 - (r + 1)/2) } { product_(j=1)^r (1 - mu_j)^((n - p + r)/2 - (r + 1)/2) } { product_(i < j) (mu_i - mu_j) }. $)]
由 (8.3.9) 容易看出 $U = X X' + W_2$ 与 $V = U^(-1/2) X$ 确为独立分布。

#heading(level: 3, outlined: true, bookmarked: true)[8.3.2　作为特征值问题的直接计算]

考虑原行列式方程的奇异版本
#eqn("8.3.14", $ |W_1 - lambda W_2| = 0 => |W_2^(-1/2) W_1 W_2^(-1/2) - lambda I| = 0, $)
其中 $W_1$ 奇异，$W_2$ 非奇异，且 $W_1, W_2$ 独立分布。因此方程 $|W_1 - lambda W_2| = 0$ 的根 $lambda_j$ 与矩阵 $U = W_2^(-1/2) W_1 W_2^(-1/2)$ 的特征值一致。设 $W_2$ 为实非奇异矩阵变量 gamma 或 Wishart 分布矩阵。设 $W_1 = X X'$，$X = [X_1, dots, X_r]$，$X_j ~^"iid" N_p (O, Sigma)$，$Sigma > O$，$j = 1, dots, r$，$r < p$，或等价地，$p times r$（$r < p$）矩阵 $X$ 是来自此 $p$ 元实 Gaussian 总体的简单随机样本。不失一般性取 $Sigma = I$。此情形 $X$ 为满秩 $r < p$ 的 $p times r$ 矩阵。设 $W_2 ~ W_p (n, I)$，$n >= p$，即 $W_2$ 为自由度为 $n$、参数矩阵为 $I$ 的非奇异 Wishart 矩阵，且 $W_1 >= O$（半正定）。则 $X$ 与 $W_2$ 的联合密度（记作 $f_7 (X, W_2)$）为
#ceq($ f_7 (X, W_2) = (e^(-1/2 "tr"(X X')) |W_2|^(n/2 - (p + 1)/2) e^(-1/2 "tr"(W_2)))/((2 pi)^(n r/2) 2^(n p/2) Gamma_p (n/2)). quad "(i)" $)
考虑指数
#ceq($ -1/2 "tr"(X X' + W_2) = -1/2 "tr"[W_2 (I + W_2^(-1/2) X X' W_2^(-1/2))] = -1/2 "tr"(W_2 (I + V V')) $)
其中 $V = W_2^(-1/2) X => d X = |W_2|^(r/2) d V$（对固定的 $W_2$）。则 $W_2$ 与 $V$ 的联合密度（记作 $f_8 (V, W_2)$）为
#ceq($ f_8 (V, W_2) = (|W_2|^(n/2 + r/2 - (p + 1)/2) e^(-1/2 "tr"(W_2 (I + V V'))))/((2 pi)^(p r/2) 2^(n p/2) Gamma_p (n/2)). quad "(ii)" $)
注意到 $V V' = W_2^(-1/2) X X' W_2^(-1/2) = U$（(8.3.14) 中）。利用实矩阵变量 gamma 积分对 (ii) 中的 $W_2$ 积分，得到 $V$ 的边缘密度（记作 $f_9 (V)$）：
#ceq($ f_9 (V) d V = (Gamma_p ((n + r)/2))/(Gamma_p (n/2) pi^(p r/2)) |I + V V'|^(-(n + r)/2) d V quad "(iii)" $)
其中 $V V' >= O$（半正定）。注意到
#ceq($ |I_p + V V'| = |I_r + V' V|, quad V V' >= O, quad V' V > O quad "(positive definite)", $)
这由定理 8.3.3(b) 得出。后一结果也可像 (8.3.3) 与 (8.3.4) 那样用两种方式展开如下行列式来证明：
#ceq($ abs(mat(I_p, V; -V', I_r)) = |I_p| |I_r + V' V| = |I_r| |I_p + V V'| => |I_r + V' V| = |I_p + V V'|. $)
因此 $V'$ 的密度必须具有如下形式，其中 $c_1$ 为归一化常数：
#ceq($ f_10 (V') d V' = c_1 |I + V' V|^(-(n + r)/2) d V', quad n >= p, quad r < p. quad "(iv)" $)
应用定理 4.2.3，(iv) 可化为 $S_1 = V' V > O$ 的函数，$S_1$ 为 $r times r$ 矩阵。于是
#ceq($ d V' = pi^(p r/2)/(Gamma_r (p/2)) |S_1|^(p/2 - (r + 1)/2) d S_1. $)
把上式代入 $f_10 (V')$ 中的 $d V'$，然后对 $r times r$ 矩阵 $S_1 > O$ 积分，有
#ceq($ integral_(V') f_10 (V') d V' = c_1 (pi^(p r/2))/(Gamma_r (p/2)) (Gamma_r (p/2) Gamma_r ((n + r - p)/2))/(Gamma_r ((n + r)/2)) = 1. $)
相应地，$V'$ 的密度为
#eqn("8.3.15", $ f_10 (V') d V' = (Gamma_r (p/2))/pi^(p r/2) (Gamma_r ((n + r)/2))/(Gamma_r (p/2) Gamma_r ((n + r - p)/2)) |I + V' V|^(-(n + r)/2) d V'. $)
注意 $Gamma_r (p/2)$ 相消。然后在 (8.3.15) 中用 $d S_1$ 重新表示 $d V'$，得到 $S_1 = V' V$ 的密度
#eqn("8.3.16", $ f_11 (S_1) = (Gamma_r ((n + r)/2))/(Gamma_r (p/2) Gamma_r ((n + r - p)/2)) |S_1|^(p/2 - (r + 1)/2) |I + S_1|^(-(n + r)/2) $)
对 $S_1 = V' V > O$，$n >= p$，$r < p$，且在别处为零；它是参数为 $(p/2, (n + r - p)/2)$ 的实 $r times r$ 矩阵变量 2 型 beta 密度。于是有如下结果：

#thm("8.3.8")[设 $W_1 = X X'$，$X = [X_1, dots, X_r]$，$X_j ~^"iid" N_p (O, I)$，$j = 1, dots, r$，$r < p$，$W_2 ~ W_p (n, I)$，$n >= p$，且 $W_1, W_2$ 独立分布。令 $V = W_2^(-1/2) X$，$V V' >= O$，$S_1 = V' V > O$。则 $|I_p + V V'| = |I_r + V' V| = |I_r + S_1|$。$V'$ 的密度由 (8.3.15) 给出，$S_1$ 的密度由 (8.3.16) 给出，它是参数为 $(p/2, (n + r - p)/2)$ 的实矩阵变量 2 型 beta 密度。此外，半正定矩阵 $S_2 = W_2^(-1/2) X X' W_2^(-1/2)$ 几乎必然与 $S_1$ 同分布，它服从参数为 $(p/2, (n + r - p)/2)$ 的非奇异实矩阵变量 2 型 beta 分布。]

注意当 $X_j ~^"iid" N_p (O, Sigma)$、$Sigma > O$、$W_2 ~ W_p (n, Sigma)$、$Sigma > O$ 时此定理也成立，且 $S_2$ 的分布仍不含 $Sigma$。把 (8.3.16) 转换为 $S_1$ 的特征值（它们也是 (8.3.14) 中 $S_2 = W_2^(-1/2) X X' W_2^(-1/2)$ 的非零特征值）的表达式，假设特征值互不相同且 $lambda_1 > lambda_2 > dots.c > lambda_r > 0$，则有如下密度（记作 $f_12 (lambda_1, dots, lambda_r) d D$，$D = "diag"(lambda_1, dots, lambda_r)$）：
#eqn("8.3.17", $ &f_12 (lambda_1, dots, lambda_r) d D \
    &= (Gamma_r ((n + r)/2))/(Gamma_r (p/2) Gamma_r ((n + r - p)/2)) (pi^(r^2)/Gamma_r (r/2)) times { product_(j=1)^r lambda_j^(p/2 - (r + 1)/2) } { product_(j=1)^r (1 + lambda_j)^(-(n + r)/2) } { product_(i < j) (lambda_i - lambda_j) } d D. $)

#thm("8.3.9")[设 $W_2$ 与 $X$ 如 (8.3.14) 所定义。则 $S_2 = W_2^(-1/2) X X' W_2^(-1/2)$ 的非零特征值 $lambda_1, dots, lambda_r$（假定互不相同且 $lambda_1 > dots.c > lambda_r > 0$）的联合密度由 (8.3.17) 给出。]

在 (8.3.13) 中已得到行列式方程
#eqn("8.3.18", $ |X X' - mu (X X' + W_2)| &= 0 \
    &=> |X X' - lambda W_2| \
    &= 0, quad lambda \
    &= mu/(1 - mu), quad mu \
    &= lambda/(1 + lambda) \
    &=> |W_2^(-1/2) X X' W_2^(-1/2) - lambda I| \
    &= 0 $)
的非零根 $mu_1 > dots.c > mu_r$ 的联合密度。因此在 (8.3.13) 中作替换 $mu_j = lambda_j/(1 + lambda_j)$ 应得到 (8.3.17) 中出现的密度。这表述为如下定理。

#thm("8.3.10")[当 $mu_j = lambda_j/(1 + lambda_j)$ 或 $lambda_j = mu_j/(1 - mu_j)$ 时，(8.3.13) 与 (8.3.17) 分别指定的 $mu_j$ 与 $lambda_j$ 的分布一致。]
