#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 2, outlined: true, bookmarked: true)[7.5 与 7.5a　涉及矩形矩阵变量随机变量的比值]

由于 1 型 beta、2 型 beta、F、Student-$t$ 与 Cauchy 等标量变量都与独立分布随机变量的比值有关，我们将探讨涉及矩形矩阵变量随机变量的比值。这些比值将给出上述标量变量比值在矩形矩阵变量情形下的对应物。设 $p times n_1$（$p <= n_1$）满秩矩阵 $X_1$ 与 $p times n_2$（$p <= n_2$）满秩矩阵 $X_2$ 是相互独立的实矩阵变量随机变量，具有 (7.2.5) 所指定的矩形矩阵变量 gamma 密度，即
#eqn("7.5.1", $ f_j (X_j) = |A_j|^(n_j/2) |B_j|^(p/2) (Gamma_p (n_j/2))/pi^(n_j p/2) (Gamma_p (gamma_j + n_j/2)) |A_j X_j B_j X'_j|^(gamma_j) e^(-"tr"(A_j X_j B_j X'_j)), quad j = 1, 2, $)
对 $A_j > O$，$B_j > O$，$Re (gamma_j + n_j/2) > (p - 1)/2$，$n_j >= p$，其中 $A_j$ 为 $p times p$，$B_j$ 为 $n_j times n_j$。由于两变量统计独立，$X_1$ 与 $X_2$ 的联合密度为 $f (X_1, X_2) = f_1 (X_1) f_2 (X_2)$。考虑比值
#eqn("7.5.1a", $ U_1 = (sum_(j=1)^2 A_j^(1/2) X_j B_j X'_j A_j^(1/2))^(-1/2) (A_1^(1/2) X_1 B_1 X'_1 A_1^(1/2)) (sum_(j=1)^2 A_j^(1/2) X_j B_j X'_j A_j^(1/2))^(-1/2) quad "(i)" $)
与
#eqn("7.5.1b", $ U_2 = (A_2^(1/2) X_2 B_2 X'_2 A_2^(1/2))^(-1/2) (A_1^(1/2) X_1 B_1 X'_1 A_1^(1/2)) (A_2^(1/2) X_2 B_2 X'_2 A_2^(1/2))^(-1/2). quad "(ii)" $)
下面推导 $U_1$ 与 $U_2$ 的密度。令 $V_j = A_j^(1/2) X_j B_j^(1/2)$，有 $d X_j = |A_j|^(-n_j/2) |B_j|^(-p/2) d V_j$。记 $V_1$ 与 $V_2$ 的联合密度为 $g (V_1, V_2)$，则 $f (X_1, X_2) d X_1 ∧ d X_2 = g (V_1, V_2) d V_1 ∧ d V_2$，故
#ceq($ g (V_1, V_2) d V_1 ∧ d V_2 = { product_(j=1)^2 (Gamma_p (n_j/2))/(pi^(n_j p/2) Gamma_p (gamma_j + n_j/2)) } |V_1 V'_1|^(gamma_1) |V_2 V'_2|^(gamma_2) e^(-"tr"(V_1 V'_1 + V_2 V'_2)) d V_1 ∧ d V_2. $)
令 $W_j = V_j V'_j$，$d V_j = pi^(n_j p/2)/(Gamma_p (n_j/2)) |W_j|^(n_j/2 - (p + 1)/2) d W_j$，则 $W_1$ 与 $W_2$ 的联合密度（记作 $h (W_1, W_2)$）为
#eqn("7.5.2", $ h (W_1, W_2) = { product_(j=1)^2 1/(Gamma_p (gamma_j + n_j/2)) } |W_1|^(gamma_1 + n_1/2 - (p + 1)/2) |W_2|^(gamma_2 + n_2/2 - (p + 1)/2) e^(-"tr"(W_1 + W_2)). $)
注意到 $U_1 = (W_1 + W_2)^(-1/2) W_1 (W_1 + W_2)^(-1/2)$，$U_2 = W_2^(-1/2) W_1 W_2^(-1/2)$。于是，根据独立分布的矩阵变量 gamma 变量与 1 型矩阵变量 beta 变量、2 型矩阵变量 beta 变量之间的关系，$U_1$ 与 $U_2$ 分别服从实矩阵变量 1 型 beta 与 2 型 beta 分布，两者参数均为 $(gamma_1 + n_1/2, gamma_2 + n_2/2)$，即
#ceq($ U_1 ~ "type-1 beta" (gamma_1 + n_1/2, gamma_2 + n_2/2) quad "and" quad U_2 ~ "type-2 beta" (gamma_1 + n_1/2, gamma_2 + n_2/2). $)
于是有如下结果：

#thm("7.5.1")[设 $X_1$ 为 $p times n_1$（$p <= n_1$）矩阵，$X_2$ 为 $p times n_2$（$p <= n_2$）矩阵，均为秩 $p$ 且相互独立的实矩形矩阵变量 gamma 随机变量，其密度由 (7.5.1) 指定。则按 (i) 与 (ii) 定义的 $U_1$ 与 $U_2$ 分别服从实矩阵变量 1 型 beta 与 2 型 beta 分布，两者参数均为 $(gamma_1 + n_1/2, gamma_2 + n_2/2)$。因此它们的密度（记作 $g_j (U_j)$，$j = 1, 2$）为：
#ceq($ g_1 (U_1) d U_1 = c |U_1|^(gamma_1 + n_1/2 - (p + 1)/2) |I - U_1|^(gamma_2 + n_2/2 - (p + 1)/2) d U_1, quad O < U_1 < I, quad (7.5.3) $)
且在别处为零，以及
#ceq($ g_2 (U_2) d U_2 = c |U_2|^(gamma_1 + n_1/2 - (p + 1)/2) |I + U_2|^(-(gamma_1 + gamma_2 + n_1/2 + n_2/2)) d U_2, quad U_2 > O, quad (7.5.4) $)
其中
#ceq($ c = (Gamma_p (gamma_1 + gamma_2 + n_1/2 + n_2/2))/(Gamma_p (gamma_1 + n_1/2) Gamma_p (gamma_2 + n_2/2)), quad Re (gamma_j + n_j/2) > (p - 1)/2, quad j = 1, 2. $)]

类似推导将给出复域中相应矩阵变量随机变量 $tilde(U)_1$ 与 $tilde(U)_2$ 的密度：

#thm("7.5a.1")[设 $tilde(X)_1$ 为 $p times n_1$（$p <= n_1$）矩阵，$tilde(X)_2$ 为 $p times n_2$（$p <= n_2$）矩阵，均为满秩且相互独立的复矩形矩阵变量 gamma 随机变量，其密度为
#ceq($ tilde(f)_j (tilde(X)_j) d tilde(X)_j = |A_j|^(n_j) |B_j|^p (tilde(Gamma)_p (n_j))/pi^(n_j p) (tilde(Gamma)_p (gamma_j + n_j)) |det(A_j tilde(X)_j B_j tilde(X)_j^*)|^(gamma_j) e^(-"tr"(A_j tilde(X)_j B_j tilde(X)_j^*)) d tilde(X)_j, quad (7.5a.1) $)
其中 $A_j = A_j^* > O$，$B_j = B_j^* > O$，$A_j$ 为 $p times p$，$B_j$ 为 $n_j times n_j$，$p <= n_j$，$j = 1, 2$。按 (7.5a.2) 定义 $tilde(U)_1$ 与 $tilde(U)_2$ 后，$tilde(U)_1$ 与 $tilde(U)_2$ 的密度（记作 $tilde(g)_j (tilde(U)_j)$，$j = 1, 2$）分别为：
#ceq($ tilde(U)_1 = (sum_(j=1)^2 A_j^(1/2) tilde(X)_j B_j tilde(X)_j^* A_j^(1/2))^(-1/2) (A_1^(1/2) tilde(X)_1 B_1 tilde(X)_1^* A_1^(1/2)) (sum_(j=1)^2 A_j^(1/2) tilde(X)_j B_j tilde(X)_j^* A_j^(1/2))^(-1/2), $)
#ceq($ tilde(U)_2 = (A_2^(1/2) tilde(X)_2 B_2 tilde(X)_2^* A_2^(1/2))^(-1/2) (A_1^(1/2) tilde(X)_1 B_1 tilde(X)_1^* A_1^(1/2)) (A_2^(1/2) tilde(X)_2 B_2 tilde(X)_2^* A_2^(1/2))^(-1/2), quad (7.5a.2) $)
#ceq($ tilde(g)_1 (tilde(U)_1) d tilde(U)_1 = tilde(c) |det(tilde(U)_1)|^(gamma_1 + n_1 - p) |det(I - tilde(U)_1)|^(gamma_2 + n_2 - p) d tilde(U)_1, quad O < tilde(U)_1 < I, quad (7.5a.3) $)
以及
#ceq($ tilde(g)_2 (tilde(U)_2) d tilde(U)_2 = tilde(c) |det(tilde(U)_2)|^(gamma_1 + n_1 - p) |det(I + tilde(U)_2)|^(-(gamma_1 + gamma_2 + n_1 + n_2)) d tilde(U)_2, quad tilde(U)_2 > O, quad (7.5a.4) $)
其中
#ceq($ tilde(c) = (tilde(Gamma)_p (gamma_1 + gamma_2 + n_1 + n_2))/(tilde(Gamma)_p (gamma_1 + n_1) tilde(Gamma)_p (gamma_2 + n_2)), quad Re (gamma_j + n_j) > p - 1, quad j = 1, 2. $)]

(7.5.4) 与 (7.5a.4) 所指定的密度在实际应用中颇为有用。2 型 beta 分布与 F 分布、Student-$t_2$ 分布以及在总体为 Gaussian 时样本相关系数分布之间的联系，已在此前对对标量、向量变量与矩阵变量情形的讨论中指出。下面再指出一些关系。设 ${Y_1, dots, Y_n}$ 构成简单随机样本，其中 $Y_j ~^"iid" N_p (mu, Sigma)$，$Sigma > O$，$j = 1, dots, n$，样本矩阵记作 $Y = [Y_1, Y_2, dots, Y_n]$；令 $overline(Y) = 1/n [Y_1 + dots.c + Y_n]$，样本均值矩阵为 $overline(Y)_m = [overline(Y), dots, overline(Y)]$，样本（校正）乘积和矩阵为 $S = (Y - overline(Y)_m)(Y - overline(Y)_m)'$，它不受 $mu$ 影响。我们已经确定 $S$ 服从自由度为 $m = n - 1$ 的实 Wishart 分布；当 $mu$ 已知为零向量时，$Y Y'$ 是自由度为 $n$ 的实 Wishart 矩阵。现在考虑 $A^(1/2) Y_j ~^"iid" N_p (A^(1/2) mu, A^(1/2) Sigma A^(1/2))$；当 $mu = O$ 时，样本乘积和矩阵为 $A^(1/2) Y Y' A^(1/2)$，它可表成 (7.5.1) 中出现的矩阵乘积形式，其中 $B = I$。因此可把 $A^(1/2) X B X' A^(1/2)$（或等价地，(7.5.1) 行列式中的 $A X B X'$）看作样本量分别为 $n_1$ 与 $n_2$ 的加权样本乘积和矩阵。于是，把 (7.5.4) 中的 $U_2$ 替换为 $n_1/n_2 U_2$ 后，2 型 beta 密度对应于自由度为 $n_1$ 与 $n_2$ 的广义实矩形矩阵变量 F 密度，其中 $U_2$ 如 (ii) 所定义。此外，当 $gamma_1 = 0 = gamma_2$ 时，此密度对应于矩形矩阵变量 Student-$t$ 密度。7.5 与 7.5a 节的材料在文献中可能尚未出现。

#heading(level: 3, outlined: true, bookmarked: true)[7.5.1　多元 F、Student-$t$ 与 Cauchy 密度]

(7.5.4) 与 (7.5a.4) 中出现的密度针对 $p times p$ 正定矩阵 $U_2$ 与 $tilde(U)_2$，其微分元素为 $d U_2$ 与 $d tilde(U)_2$。像 $U_2$ 这样的正定矩阵可表为 $U_2 = T T'$，其中 $T$ 为 $p times n_1$（$p <= n_1$）的秩 $p$ 矩阵；可用 $d T$ 表示 $d U_2$。也可考虑格式 $U_2 = T C T'$，其中 $C > O$ 为 $n_1 times n_1$ 正定常矩阵。换言之，可从 (7.5.4) 得到 (7.4.1) 的格式，相应地由 (7.5a.4) 得到 (7.4a.1)。让我们重新考察 (7.4.1) 与 (7.4a.1) 中的表达式；对参数 $beta$ 与 $gamma$ 的特定值，它们可分别称为实域与复域中的矩形矩阵变量 F 密度与 Student-$t$ 密度。现在，在 (7.4.1) 中令 $p = 1$、$A = a > 0$，并插入位置参数向量 $mu$。所得密度为
#eqn("7.5.5", $ &h (X) d X \
    &= a^(gamma + q/2) |B|^(1/2) (Gamma (q/2) Gamma (gamma + q/2 + beta))/(pi^(q/2) Gamma (gamma + q/2) Gamma (beta)) [(X - mu) B (X - mu)']^gamma times [1 + a (X - mu) B (X - mu)']^(-(gamma + q/2 + beta)) d X $)
其中 $X$ 与 $mu$ 为 $1 times q$ 行向量；复域中相应的密度（记作 $tilde(h) (tilde(X))$）为
#eqn("7.5a.5", $ &tilde(h) (tilde(X)) d tilde(X) \
    &= |a|^(gamma + q) |det(B)| (Gamma (q) Gamma (gamma + q + beta))/(pi^q Gamma (gamma + q) Gamma (beta)) [(tilde(X) - tilde(mu)) B (tilde(X) - tilde(mu))^*]^gamma \
    &quad times [1 + a (tilde(X) - tilde(mu)) B (tilde(X) - tilde(mu))^*]^(-(gamma + q + beta)) d tilde(X). $)
对参数的特定值，(7.5.5) 与 (7.5a.5) 中出现的密度可分别称为实域与复域中的多元 F 密度与 Student-$t$ 密度。为建模某些类型的信号过程，Kondo 等 (2020) 使用了一种特殊形式的复多元 Student-$t$ 分布，其中 $gamma = 0$，$a = 2/nu$，$beta = nu/2$，其形式如下。

#heading(level: 4, outlined: true, bookmarked: true)[7.5a.1　自由度数为 $nu$ 的复多元 Student-$t$ 分布]
#eqn("7.5a.6", $ tilde(h)_1 (tilde(X)) d tilde(X) = (2^q Gamma (nu/2 + q))/((nu pi)^q Gamma (nu/2) |det(Sigma)|) [1 + 2/nu (tilde(X) - tilde(mu)) Sigma^(-1) (tilde(X) - tilde(mu))^*]^(-(nu/2 + q)) d tilde(X). $)
Kondo 等 (2020) 还提到了一种复多元 Cauchy 密度，它可在 (7.5a.6) 中令 $nu = 1$ 得到。我们以它的表示（记作 $tilde(h)_2 (tilde(X))$）结束本节：

#heading(level: 4, outlined: true, bookmarked: true)[7.5a.2　复多元 Cauchy 密度]
#eqn("7.5a.7", $ tilde(h)_2 (tilde(X)) d tilde(X) = (2^q Gamma (1/2 + q))/(pi^q Gamma (1/2) |det(Sigma)|) [1 + 2 (tilde(X) - tilde(mu)) Sigma^(-1) (tilde(X) - tilde(mu))^*]^(-(q + 1/2)) d tilde(X). $)

#heading(level: 2, outlined: true, bookmarked: true)[习题 7.5]

#numlist((
  [推导 (7.5a.3) 与 (7.5a.4) 中的复密度。],
  [通过对该密度的函数部分积分，推导 (7.5a.6) 中的归一化常数。],
  [通过对该密度的函数部分积分，推导 (7.5a.7) 中的归一化常数。],
  [由复 $q$ 元 Gaussian 密度推导 (7.5a.6) 中的密度。],
  [由复 $q$ 元 Gaussian 密度推导 (7.5a.7) 中的密度。],
))

#heading(level: 2, outlined: true, bookmarked: true)[7.6　矩形矩阵变量 Dirichlet 密度：实情形]

涉及一组实正定矩阵的实矩阵变量 1 型与 2 型 Dirichlet 模型，读者可参阅 5.8.6 与 5.8.7 节。相应的矩形矩阵变量情形将在本节考虑。设 $A_j > O$（$j = 1, dots, k$）为 $p times p$ 实正定常矩阵，$B_j$（$j = 1, dots, k$）为 $q_j times q_j$ 实正定常矩阵。设 $X_j$（$j = 1, dots, k$）为 $p times q_j$、$q_j >= p$、秩 $p$ 的实矩阵，其元素为不同实标量变量。考虑 $X_1, dots, X_k$ 的实值标量函数
#eqn("7.6.1", $ f_1 (X_1, dots, X_k) &= C_k |A_1 X_1 B_1 X'_1|^(gamma_1) dots.c |A_k X_k B_k X'_k|^(gamma_k) times |I - A_1^(1/2) X_1 B_1 X'_1 A_1^(1/2) - dots.c \
    &quad - A_k^(1/2) X_k B_k X'_k A_k^(1/2)|^(gamma_(k+1) - (p + 1)/2) $)
对 $A_j > O$，$B_j > O$，$A_j^(1/2) X_j B_j X'_j A_j^(1/2) > O$（$j = 1, dots, k$），$I - sum_(j=1)^k A_j^(1/2) X_j B_j X'_j A_j^(1/2) > O$，$Re (gamma_j + q_j/2) > (p - 1)/2$（$j = 1, dots, k$），且在别处 $f_1 = 0$，其中 $C_k$ 为归一化常数。该归一化常数可如下计算：令
#ceq($ Y_j = A_j^(1/2) X_j B_j^(1/2) => d Y_j = |A_j|^(q_j/2) |B_j|^(p/2) d X_j, quad j = 1, dots, k, quad "(i)" $)
则 $Y_1, dots, Y_k$ 的联合密度（记作 $f_2 (Y_1, dots, Y_k)$）为
#eqn("7.6.2", $ f_2 (Y_1, dots, Y_k) = { product_(j=1)^k |A_j|^(-q_j/2) |B_j|^(-p/2) } C_k |Y_1 Y'_1|^(gamma_1) dots.c |Y_k Y'_k|^(gamma_k) times |I - sum_(j=1)^k Y_j Y'_j|^(gamma_(k+1) - (p + 1)/2). $)
现在令
#ceq($ S_j = Y_j Y'_j => d Y_j = pi^(q_j p/2)/(Gamma_p (q_j/2)) |S_j|^(q_j/2 - (p + 1)/2) d S_j, quad j = 1, dots, k. quad "(ii)" $)
则 $S_1, dots, S_k$ 的联合密度如下，它是实矩阵变量 1 型 Dirichlet 密度：
#eqn("7.6.3", $ f_3 (S_1, dots, S_k) = C_k { product_(j=1)^k |A_j|^(-q_j/2) |B_j|^(-p/2) pi^(q_j p/2)/(Gamma_p (q_j/2)) } times { product_(j=1)^k |S_j|^(gamma_j + q_j/2 - (p + 1)/2) } |I - S_1 - dots.c - S_k|^(gamma_(k+1) - (p + 1)/2) $)
对 $S_j > O$，$Re (gamma_j + q_j/2) > (p - 1)/2$，$j = 1, dots, k$。接下来，利用 5.8.6 节定义的实矩阵变量 1 型 Dirichlet 积分对 $S_1, dots, S_k$ 积分，有
#ceq($ { product_(j=1)^k Gamma_p (gamma_j + q_j/2) } Gamma_p (gamma_(k+1))/(Gamma_p (sum_(j=1)^(k+1) gamma_j + sum_(j=1)^k q_j/2)), quad Re (gamma_j + q_j/2) > (p - 1)/2, quad j = 1, dots, k, quad "(iii)" $)
且 $Re (gamma_(k+1)) > (p - 1)/2$。于是由 (i)、(ii)、(iii) 得归一化常数
#eqn("7.6.4", $ C_k = { product_(j=1)^k |A_j|^(q_j/2) |B_j|^(p/2) (Gamma_p (q_j/2))/pi^(q_j p/2) 1/(Gamma_p (gamma_j + q_j/2)) } times (Gamma_p (gamma_1 + dots.c + gamma_(k+1) + q_1/2 + dots.c + q_k/2))/({ product_(j=1)^k Gamma_p (gamma_j + q_j/2) } Gamma_p (gamma_(k+1))) $)
对 $A_j > O$，$B_j > O$，$q_j >= p$，$Re (gamma_j + q_j/2) > (p - 1)/2$，$j = 1, dots, k$，且 $Re (gamma_(k+1)) > (p - 1)/2$。

#heading(level: 3, outlined: true, bookmarked: true)[7.6.1　若干性质：实矩形矩阵变量 1 型 Dirichlet 密度]

令 $U = sum_(j=1)^k A_j^(1/2) X_j B_j X'_j A_j^(1/2)$，那么 $U$ 与 $I - U$ 的分布是什么？在实标量情形，容易计算任意 $h$ 的矩 $EE[(1 - u)^h]$，从而自动确定 $1 - u$ 的分布，进而确定 $u$ 的分布。在矩阵变量情形，同样容易计算 $I - U$ 的行列式的 $h$ 阶矩 $EE[|I - U|^h]$ 及唯一确定的分布。然而行列式的分布唯一并不意味着相应矩阵的分布唯一。因此必须借助其他方法求 $U$ 与 $I - U$ 的分布。考虑如下变换：
#ceq($ V_j = A_j^(1/2) X_j B_j X'_j A_j^(1/2), quad j = 1, dots, k - 1, quad V_k = sum_(j=1)^k A_j^(1/2) X_j B_j X'_j A_j^(1/2) = U. $)
于是 $A_k^(1/2) X_k B_k X'_k A_k^(1/2) = U - V_1 - dots.c - V_(k-1)$，且 $I - sum_(j=1)^k A_j^(1/2) X_j B_j X'_j A_j^(1/2) = I - V_k = I - U$。注意到
#eqn("7.6.5", $ d X_1 ∧ dots.c ∧ d X_k = { product_(j=1)^k |A_j|^(-q_j/2) |B_j|^(-p/2) pi^(q_j p/2)/(Gamma_p (q_j/2)) } d V_1 ∧ dots.c ∧ d V_(k-1) ∧ d U, $)
则 $V_1, dots, V_(k-1), U$ 的联合密度（记作 $f_3 (V_1, dots, V_(k-1), U)$）为
#eqn("7.6.6", $ f_3 (V_1, dots, V_(k-1), U) &= (Gamma_p (sum_(j=1)^k (gamma_j + q_j/2) + gamma_(k+1)))/({ product_(j=1)^k Gamma_p (gamma_j + q_j/2) } Gamma_p (gamma_(k+1))) { product_(j=1)^(k-1) |V_j|^(gamma_j + q_j/2 - (p + 1)/2) } times |U - V_1 - dots.c \
    &quad - V_(k-1)|^(gamma_k + q_k/2 - (p + 1)/2) |I - U|^(gamma_(k+1) - (p + 1)/2), $)
其中
#ceq($ |U - V_1 - dots.c - V_(k-1)| = |U| |I - U^(-1/2) V_1 U^(-1/2) - dots.c - U^(-1/2) V_(k-1) U^(-1/2)|. $)
令 $W_j = U^(-1/2) V_j U^(-1/2)$，$j = 1, dots, k - 1$，对固定的 $U$ 有
#ceq($ d V_1 ∧ dots.c ∧ d V_(k-1) = |U|^((k - 1)(p + 1)/2) d W_1 ∧ dots.c ∧ d W_(k-1). $)
现在 $W_1, dots, W_(k-1), U$ 的联合密度（记作 $f_4 (W_1, dots, W_(k-1), U)$）为
#eqn("7.6.7", $ f_4 (W_1, dots, W_(k-1), U) &= C'_k |U|^(sum_(j=1)^k (gamma_j + q_j/2) - (p + 1)/2) |I - U|^(gamma_(k+1) - (p + 1)/2) { product_(j=1)^(k-1) |W_j|^(gamma_j + q_j/2 - (p + 1)/2) } times |I - W_1 \
    &quad - dots.c - W_(k-1)|^(gamma_k + q_k/2 - (p + 1)/2) $)
其中 $C'_k$ 为归一化常数。然后利用 $(k - 1)$ 元 1 型 Dirichlet 积分对 $W_1, dots, W_(k-1)$ 积分，得到结果：
#ceq($ (product_(j=1)^k Gamma_p (gamma_j + q_j/2))/(Gamma_p (sum_(j=1)^k (gamma_j + q_j/2))) $)
对 $Re (gamma_j + q_j/2) > (p - 1)/2$，$j = 1, dots, k$。相应地，$U$ 的边缘密度为
#eqn("7.6.8", $ f_5 (U) = (Gamma_p (sum_(j=1)^k (gamma_j + q_j/2) + gamma_(k+1)))/(Gamma_p (sum_(j=1)^k (gamma_j + q_j/2)) Gamma_p (gamma_(k+1))) |U|^(sum_(j=1)^k (gamma_j + q_j/2) - (p + 1)/2) |I - U|^(gamma_(k+1) - (p + 1)/2) $)
对 $O < U < I$，$Re (gamma_j + q_j/2) > (p - 1)/2$（$j = 1, dots, k$），$Re (gamma_(k+1)) > (p - 1)/2$，且在别处 $f_5 = 0$。因此 $U$ 是具有参数 $(sum_(j=1)^k (gamma_j + q_j/2), gamma_(k+1))$ 的实矩阵变量 1 型 beta 变量，于是 $I - U$ 是具有参数 $(gamma_(k+1), sum_(j=1)^k (gamma_j + q_j/2))$ 的实矩阵变量 1 型 beta 变量。这些结果现表述为定理。

#thm("7.6.1")[考虑 (7.6.1) 给出的密度。令 $U = sum_(j=1)^k A_j^(1/2) X_j B_j X'_j A_j^(1/2)$。则 $U$ 服从实矩阵变量 1 型 beta 分布，其参数为 $(sum_(j=1)^k (gamma_j + q_j/2), gamma_(k+1))$；而 $I - U$ 服从参数为 $(gamma_(k+1), sum_(j=1)^k (gamma_j + q_j/2))$ 的实矩阵变量 1 型 beta 分布。]

矩阵 $I - U$ 的行列式的 $h$ 阶矩可由定理 7.6.1 或由 (7.6.1) 计算。利用 (7.6.8) 中出现的归一化常数，可得
#eqn("7.6.9", $ EE[|I - U|^h] = (Gamma_p (gamma_(k+1) + h))/(Gamma_p (gamma_(k+1))) (Gamma_p (sum_(j=1)^k (gamma_j + q_j/2) + gamma_(k+1)))/(Gamma_p (sum_(j=1)^k (gamma_j + q_j/2) + gamma_(k+1) + h)) $)
对 $Re (gamma_j + q_j/2) > (p - 1)/2$，$Re (gamma_(k+1)) > (p - 1)/2$。注意到 $U$ 的行列式的 $h$ 阶矩的表示不能由 (7.6.9) 推出。不过 $EE[|U|^h]$ 可由定理 7.6.1 直接计算：
#eqn("7.6.10", $ EE[|U|^h] = (Gamma_p (sum_(j=1)^k (gamma_j + q_j/2) + h))/(Gamma_p (sum_(j=1)^k (gamma_j + q_j/2))) (Gamma_p (sum_(j=1)^k (gamma_j + q_j/2) + gamma_(k+1)))/(Gamma_p (sum_(j=1)^k (gamma_j + q_j/2) + gamma_(k+1) + h)) $)
对 $Re (gamma_j + q_j/2) > (p - 1)/2$（$j = 1, dots, k$），$Re (gamma_(k+1)) > (p - 1)/2$。把 $Gamma_p (dot.c)$ 展开为 $Gamma (dot.c)$ 之积，得到如下结构表示：
#eqn("7.6.11", $ |I - U| = u_1 dots.c u_p, quad (7.6.11) $)
#eqn("7.6.12", $ |U| = v_1 dots.c v_p, quad (7.6.12) $)
其中 $u_1, dots, u_p$ 是参数为 $(gamma_(k+1) - (j - 1)/2, sum_(j=1)^k (gamma_j + q_j/2))$（$j = 1, dots, k$）的相互独立实标量 1 型 beta 随机变量，$v_1, dots, v_k$ 是参数为 $(sum_(j=1)^k (gamma_j + q_j/2) - (j - 1)/2, gamma_(k+1))$（$j = 1, dots, k$）的相互独立实标量 1 型 beta 随机变量。

#heading(level: 3, outlined: true, bookmarked: true)[7.6.2　实矩阵变量 1 型 Dirichlet 密度的多元版本]

对 $p = 1$，考虑 $f_2 (Y_1, dots, Y_k)$ 中 $Y_1, dots, Y_k$ 的联合密度，记作 $f_6 (Y_1, dots, Y_k)$。于是
#eqn("7.6.13", $ f_6 (Y_1, dots, Y_k) &= { product_(j=1)^k Gamma (q_j/2)/pi^(q_j/2) } (Gamma (sum_(j=1)^k (gamma_j + q_j/2) + gamma_(k+1)))/({ product_(j=1)^k Gamma (gamma_j + q_j/2) } Gamma (gamma_(k+1))) { product_(j=1)^k |Y_j Y'_j|^(gamma_j) } times |I - Y_1 Y'_1 - dots.c \
    &quad - Y_k Y'_k|^(gamma_(k+1) - (p + 1)/2), $)
参数条件保持如前所述。注意到 $Y_j$ 具有形式 $Y_j = (y_(j 1), dots, y_(j q_j))$，故 $Y_j Y'_j = y_(j 1)^2 + dots.c + y_(j q_j)^2$。因此，由结构可见 (7.6.13) 中出现的密度具有有趣性质。例如，$Y_1, dots, Y_k$ 的所有子集也具有属于同一函数族的密度。相应地，$Y_1$ 的边缘密度为
#eqn("7.6.14", $ f_7 (Y_1) = (Gamma (q_1/2))/pi^(q_1/2) (Gamma (gamma_1 + q_1/2 + gamma_2))/(Gamma (gamma_1 + q_1/2) Gamma (gamma_2)) [y_11^2 + dots.c + y_(1 q_1)^2]^(gamma_1) times [1 - y_11^2 - dots.c - y_(1 q_1)^2]^(gamma_2 + gamma_1 + q_1/2 - (p + 1)/2) $)
对 $-infinity < y_(1 r) < infinity$，$r = 1, dots, q_1$，$0 < y_11^2 + dots.c + y_(1 q_1)^2 < 1$，$Re (gamma_1 + q_1/2) > 0$，$Re (gamma_2) > 0$，且在别处 $f_7 = 0$。如前所述，(7.6.14) 中的结构与涉及 1 型 beta 分布等向随机点的几何概率问题有关。因此 (7.6.13) 提示了把这类几何概率问题推广到以 1 型 Dirichlet 密度作为随机点潜在密度的可能性。这在几何概率文献中似乎尚未被讨论。

实矩形矩阵变量 1 型 Dirichlet 密度的复情形、矩形矩阵变量 2 型 Dirichlet 密度的实情形与复情形及其广义形式可类似处理，故不再进一步讨论；其中某些情形在本节习题中提出。

#note("7.6.1")[也可考虑 (7.6.1) 中出现模型的路径版本。把 (7.6.1) 的第二行替换为
#ceq($ |I - a (1 - alpha) (A_1^(1/2) X_1 B_1 X'_1 A_1^(1/2) + dots.c + A_k^(1/2) X_k B_k X'_k A_k^(1/2))|^(eta/(1 - alpha) - (p + 1)/2) $)
其中 $a > 0$，$alpha < 1$，$eta > 0$ 为实标量，并把 $gamma_(k+1)$ 替换为 $eta/(1 - alpha)$，所得模型记作 $f_8$，相应方程编号记为 (7.6.15)。注意到 (7.6.15) 属于广义 1 型 Dirichlet 模型族，新的归一化常数记作 $C_(k 1)$。对于 $alpha > 1$，写 $-a (1 - alpha) = a (alpha - 1) > 0$，且 $eta/(1 - alpha) = -eta/(alpha - 1)$。把 (7.6.1) 所得模型编号为 $f_9$，相关方程编号为 (7.6.16)。注意 (7.6.16) 实际上是广义 2 型 Dirichlet 模型，其归一化常数记作 $C_(k 2)$，有所不同。取极限 $alpha -> 1^-$（(7.6.15) 中）与 $alpha -> 1^+$（(7.6.16) 中），(7.6.15) 中的模型 $f_8$ 与 (7.6.16) 中的模型 $f_9$ 都收敛到模型 $f_10$，其方程编号为 (7.6.17)，其中对应于 (7.6.1) 第二行的第二行为
#ceq($ e^(-a eta "tr"(A_1^(1/2) X_1 B_1 X'_1 A_1^(1/2) + dots.c + A_k^(1/2) X_k B_k X'_k A_k^(1/2))), $)
此极限模型有自己的归一化常数，记作 $C_(k 3)$。还可证明，在上述极限过程中 $C_(k 1)$ 与 $C_(k 2)$ 都收敛到 $C_(k 3)$。现在注意到模型 $f_10$ 中的矩阵 $X_1, dots, X_k$ 是相互独立分布的实矩形矩阵变量 gamma 随机变量。这是一个未曾预料的结果，因为此情形下路径参数 $alpha$ 也控制着从相依到独立过渡的阶段。与 7.6、7.6.1、7.6.2 节所得类似的结果也可在复域中推导。]

#heading(level: 2, outlined: true, bookmarked: true)[习题 7.6]

#numlist((
  [在复域中构造与 (7.6.1) 所指定密度对应的矩形矩阵变量 1 型 Dirichlet 密度，并确定相应归一化常数。],
  [在复域中建立与定理 7.6.1 对应的定理。],
  [对复情形建立与 (7.6.11)、(7.6.12) 对应的结构表示。],
  [构造与 (7.6.1) 中密度对应的实矩形矩阵变量 2 型 Dirichlet 密度。],
  [构造与 (7.6.1) 中密度对应的复矩形矩阵变量 2 型 Dirichlet 密度。],
  [设 $p times q_j$ 矩阵 $X_j$ 联合具有实 2 型 Dirichlet 密度，参数矩阵 $A_j > O$、$B_j > O$ 如 (7.6.1)，其中 $A_j$ 为 $p times p$，$B_j$ 为 $q_j times q_j$，$X_j$ 为 $p times q_j$、$q_j >= p$（$j = 1, dots, k$）且满秩 $p$。证明 $U = [I + sum_(j=1)^k (A_j^(1/2) X_j B_j X'_j A_j^(1/2))]^(-1)$ 服从实矩阵变量 1 型 beta 分布，并指明其参数。此情形下 $sum_(j=1)^k (A_j^(1/2) X_j B_j X'_j A_j^(1/2))$ 的密度如何？],
  [对复域中相应的 2 型 Dirichlet 密度回答习题 7.6.6 中的问题，把 $X_j$ 替换为 $tilde(X)_j$，$X'_j$ 替换为 $tilde(X)_j^*$。],
  [对习题 7.6.4 中的实 2 型 Dirichlet 密度，对习题 7.6.6 所指定的 $U$ 确定 $EE[|U|^h]$。],
  [把 7.6 节所得全部结果推广到复域。],
  [在复域中推导与注 7.6.1 中实情形所得类似的结果，同时保持 $a, eta, alpha$ 为实数。],
))

#heading(level: 2, outlined: true, bookmarked: true)[7.7　实矩形 Dirichlet 模型的推广]

第一作者及其合作者已考虑实正定矩阵与 Hermitian 正定矩阵的 1 型与 2 型 Dirichlet 模型的若干类型推广。我们将把这些结果的某些推广到实域与复域的矩形矩阵变量情形。仍令 $X_j$ 为 $p times q_j$、$q_j >= p$、秩 $p$ 的矩阵，其元素为不同实标量变量，$j = 1, dots, k$。设实正定常矩阵 $A_j > O$、$B_j > O$，其中 $A_j$ 为 $p times p$，$B_j$ 为 $q_j times q_j$，$j = 1, dots, k$，如 7.6 节所定义。考虑实模型
#eqn("7.7.1", $ f_11 (X_1, dots, X_k) &= D_k |A_1^(1/2) X_1 B_1 X'_1 A_1^(1/2)|^(gamma_1) |I - A_1^(1/2) X_1 B_1 X'_1 A_1^(1/2)|^(beta_1) times |A_2^(1/2) X_2 B_2 X'_2 A_2^(1/2)|^(gamma_2) |I \
    &quad - sum_(j=1)^2 A_j^(1/2) X_j B_j X'_j A_j^(1/2)|^(beta_2) dots.c $)
#ceq($ times |A_k^(1/2) X_k B_k X'_k A_k^(1/2)|^(gamma_k) |I - sum_(j=1)^k A_j^(1/2) X_j B_j X'_j A_j^(1/2)|^(gamma_(k+1) + beta_k - (p + 1)/2) $)
对 $Re (gamma_j + q_j/2) > (p - 1)/2$（$j = 1, dots, k$），$Re (alpha_(k+1)) > (p - 1)/2$，以及其他稍后指定的条件，其中 $D_k$ 为归一化常数。为计算归一化常数，考虑如下变换：
#ceq($ Z_j = A_j^(1/2) X_j B_j^(1/2) => d X_j = |A_j|^(-q_j/2) |B_j|^(-p/2) d Z_j, quad j = 1, dots, k, quad "(i)" $)
于是模型 $f_11$ 变为 $f_12$，其中
#eqn("7.7.2", $ f_12 (Z_1, dots, Z_k) &= D_k { product_(j=1)^k |A_j|^(-q_j/2) |B_j|^(-p/2) } |Z_1 Z'_1|^(gamma_1) times |I - Z_1 Z'_1|^(beta_1) |Z_2 Z'_2|^(gamma_2) times |I - Z_1 Z'_1 \
    &quad - Z_2 Z'_2|^(beta_2) dots.c |Z_k Z'_k|^(gamma_k) |I - sum_(j=1)^k Z_j Z'_j|^(gamma_k + beta_k - (p + 1)/2). $)
现在令
#ceq($ Z_j Z'_j = S_j => d Z_j = pi^(q_j p/2)/(Gamma_p (q_j/2)) |S_j|^(q_j/2 - (p + 1)/2) d S_j, quad j = 1, dots, k, quad "(ii)" $)
模型变为
#eqn("7.7.3", $ f_13 (S_1, dots, S_k) &= { product_(j=1)^k |A_j|^(-q_j/2) |B_j|^(-p/2) pi^(q_j p/2)/(Gamma_p (q_j/2)) } |S_1|^(gamma_1 + q_1/2 - (p + 1)/2) times |I - S_1|^(beta_1) |S_2|^(gamma_2 + q_2/2 - (p + 1)/2) |I \
    &quad - S_1 - S_2|^(beta_2) dots.c times |S_k|^(gamma_k + q_k/2 - (p + 1)/2) |I - sum_(j=1)^k S_j|^(gamma_k + beta_k - (p + 1)/2). $)
现在考虑变换 (5.8.20)，即
#eqn("7.7.4", $ S_1 = Y_1; quad S_2 = (I - Y_1)^(1/2) Y_2 (I - Y_1)^(1/2); quad S_j = (I - Y_1)^(1/2) dots.c (I - Y_(j-1))^(1/2) Y_j (I - Y_(j-1))^(1/2) dots.c (I - Y_1)^(1/2) $)
对 $j = 2, dots, k$。则 $Y_1, dots, Y_k$ 是相互独立分布的实矩阵变量 1 型 beta 随机变量，参数为 $(alpha_j = gamma_j + q_j/2, delta_j)$，$j = 1, dots, k$，其中
#eqn("7.7.4a", $ delta_j = gamma_(j+1) + q_(j+1)/2 + dots.c + gamma_(k+1) + q_(k+1)/2 + beta_j + dots.c + beta_k, quad j = 1, dots, k, quad q_(k+1) = 0. quad "(iii)" $)
归一化常数 $D_k$ 因而为
#eqn("7.7.5", $ D_k = { product_(j=1)^k |A_j|^(q_j/2) |B_j|^(p/2) (Gamma_p (q_j/2))/pi^(q_j p/2) } (Gamma_p (sum_(j=1)^k (delta_j + alpha_j)))/(product_(j=1)^k [Gamma_p (alpha_j) Gamma_p (delta_j)]) $)
对 $alpha_j > (p - 1)/2$，$delta_j > (p - 1)/2$，$j = 1, dots, k$，其中 $alpha_j, delta_j$ 如前所给。与 7.1—7.6 节所指出的性质平行的性质也可对 (7.7.1) 所指定的模型进行研究。按顺序取矩阵 $X_1, X_2, dots, X_k$ 的子集的边缘分布将属于同一密度族。1 型与 2 型 Dirichlet 模型还存在其他推广；对所有这类推广，都可把结果扩展到实域与复域的矩形矩阵变量情形。

#heading(level: 2, outlined: true, bookmarked: true)[习题 7.7]

#numlist((
  [对实 2 型 Dirichlet 情形，建立与 (7.7.4) 对应的变换。指明变换 (7.7.4) 及 2 型情形相应变换的雅可比。],
  [验证 (7.7.4) 之后 (iii) 中关于 $delta_j$ 的结果，并给出 2 型 Dirichlet 情形对应于 $delta_j$ 的表达式。],
  [从 (7.7.1) 中 $X_k$ 开始逐个积分矩阵，推导 $X_1, dots, X_r$（$r < k$）的联合边缘密度。],
  [在复域中建立与 (7.7.1) 对应的模型，并推导相应归一化常数。],
  [若可能，对联合具有 (7.7.1) 所给密度的 $X_j$（$j = 1, dots, k$），推导 $U = sum_(j=1)^k A_j^(1/2) X_j B_j X'_j A_j^(1/2)$ 的密度。],
))

#heading(level: 2, outlined: true, bookmarked: true)[参考文献]

#reflist[
  #refitem(1)[N. Balakrishnan and C. D. Lai (2009): *Continuous Bivariate Distributions*, Springer, New York.]
  #refitem(2)[C. A. Barnes, D. D. Clayton and D. N. Schramm (editors) (1982): *Essays in Nuclear Astrophysics*, Cambridge University Press, Cambridge.]
  #refitem(3)[C. L. Critchfield (1972): In *Cosmology, Fusion and Other Matters*, George Gamow Memorial Volume (ed: F. Reines), University of Colorado Press, Colorado, pp. 186–191.]
  #refitem(4)[W. A. Fowler (1984): Experimental and Theoretical Nuclear Astrophysics: The Quest for the Origin of the Elements, *Review of Modern Physics*, 56, 149–179.]
  #refitem(5)[T. Kondo, K. Fukushige, N. Takamune, D. Kitamura, H. Saruwatari, R. Ikeshita and T. Nakatani (2020): Convergence-guaranteed independent positive semidefinite tensor analysis based on Student's-t distribution, arXiv:2002.08582v1 [cs.SD] 20 Feb 2020.]
  #refitem(6)[A. W. Marshall and I. Olkin (1967): A multivariate exponential distribution, *Journal of the American Statistical Association*, 62, 30–44.]
  #refitem(7)[A. M. Mathai (1993): *A Handbook of Generalized Special Functions for Statistical and Physical Sciences*, Oxford University Press, Oxford.]
  #refitem(8)[A. M. Mathai (1997): *Jacobians of Matrix Transformations and Functions of Matrix Argument*, World Scientific Publishing, New York.]
  #refitem(9)[A. M. Mathai (1999): *An Introduction to Geometrical Probability, Distributional Aspects with Applications*, Gordon and Breach, Amsterdam.]
  #refitem(10)[A. M. Mathai (2005): A pathway to matrix-variate gamma and normal densities, *Linear Algebra and its Applications*, 396, 317–328.]
  #refitem(11)[A. M. Mathai and H. J. Haubold (1988): *Modern Problems in Nuclear and Neutrino Astrophysics*, Akademie-Verlag, Berlin.]
  #refitem(12)[A. M. Mathai and T. Princy (2017): Analogues of reliability analysis for matrix-variate cases, *Linear Algebra and its Applications*, 532 (2017), 287–311.]
  #refitem(13)[A. M. Mathai and S. B. Provost (2006): Some complex matrix-variate statistical distributions on rectangular matrices, *Linear Algebra and its Applications*, 410, 198–216.]
  #refitem(14)[A. M. Mathai, R. K. Saxena and H. J. Haubold (2010): *The H-function: Theory and Applications*, Springer, New York.]
  #refitem(15)[A. Pais (1986): *Inward Bound of Matter and Forces in the Physical World*, Oxford University Press, Oxford.]
]
