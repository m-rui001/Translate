#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 2, outlined: true, bookmarked: true)[2.2　实域中的二次型、卡方性与独立性]

设 $x_1, dots, x_p$ 是独立同分布且服从 $N_1 (0, 1)$ 的实标量随机变量，$X$ 是以 $x_1, dots, x_p$ 为分量的 $p times 1$ 向量，即 $X' = (x_1, dots, x_p)$。考虑实二次型 $u_1 = X' A X$，其中 $A = A'$ 为 $p times p$ 实常对称矩阵。则有如下结果。

#thm("2.2.1")[设二次型 $u_1 = X' A X$，$A = A'$，其中 $X$ 的分量为 iid $N_1 (0, 1)$。则 $u_1$ 服从自由度为 $r$（$r <= p$）的实卡方分布，当且仅当 $A$ 幂等（即 $A = A^2$）且 $A$ 的秩为 $r$。]

#proof[
  当 $A = A'$ 为实矩阵时，存在标准正交矩阵 $P$（$P P' = I$，$P' P = I$）使 $P' A P = "diag"(lambda_1, dots, lambda_p)$，其中 $lambda_j$ 为 $A$ 的特征值。考虑变换 $X = P Y$ 或 $Y = P' X$，则
  #ceq($ X' A X = Y' P' A P Y = lambda_1 y_1^2 + lambda_2 y_2^2 + dots.c + lambda_p y_p^2, quad "(i)" $)
  其中 $y_1, dots, y_p$ 是 $Y$ 的分量，$lambda_1, dots, lambda_p$ 是 $A$ 的特征值。定理 2.1.1 已证明独立实正态变量的所有线性函数仍为实正态，故所有 $y_j$ 服从正态分布。$Y$ 的期望为 $EE[Y] = EE[P' X] = P' EE(X) = P' O = O$，其协方差矩阵为
  #ceq($ "Cov"(Y) = EE[(Y - EE(Y))(Y - EE(Y))'] = EE[Y Y'] = P' "Cov"(X) P = P' I P = P' P = I, $)
  即 $y_j$ 是相互独立分布的实标准正态变量。因此 $y_j^2 ~ chi_1^2$，各 $y_j^2$ 相互独立。若 $A = A^2$ 且 $A$ 的秩为 $r$，则 $A$ 有 $r$ 个特征值等于 1，其余为零（幂等矩阵的特征值只能为 0 或 1，1 的个数等于秩）。于是 "(i)" 成为 $r$ 个独立自由度 1 实卡方变量之和，故服从自由度 $r$ 的实卡方分布，充分性得证。

  必要性：设 $X' A X ~ chi_r^2$，要证 $A = A^2$ 且秩为 $r$。全程假定 $A = A'$。若 $u_1 = X' A X$ 是自由度 $r$ 的实卡方，则其 mgf 为 $M_(u_1)(t) = (1 - 2 t)^(-r/2)$。由 "(i)"，因 $y_j$ 独立，$M_(y_j^2)(t) = (1 - 2 t)^(-1/2) => M_(lambda_j y_j^2)(t) = (1 - 2 lambda_j t)^(-1/2)$，故 "(i)" 右端的 mgf 为 $M_(u_1)(t) = product_(j=1)^p (1 - 2 lambda_j t)^(-1/2)$。于是
  #ceq($ (1 - 2 t)^(-r/2) = product_(j=1)^p (1 - 2 lambda_j t)^(-1/2), quad 1 - 2 t > 0, quad 1 - 2 lambda_j t > 0, j = 1, dots, p. quad "(ii)" $)
  对 "(ii)" 两边取自然对数，展开并比较 $(2 t)^n$ 的系数（$n = 1, 2, dots$），得
  #ceq($ r = sum_(j=1)^p lambda_j = sum_(j=1)^p lambda_j^2 = sum_(j=1)^p lambda_j^3 = dots.c quad "(iii)" $)
  "(iii)" 的唯一解是 $lambda_j$ 中有 $r$ 个为 1，其余为零。结合 $A = A'$，这保证 $A$ 是秩为 $r$ 的幂等矩阵。证毕。
]

注意矩阵的特征值为 0 与 1 并不必然意味着矩阵幂等，例如对角元素为 0 与 1 的三角矩阵；但加上对称性假设即可保证幂等。

#cor("2.2.1")[若简单随机样本或 iid 变量来自实 $N_1 (0, sigma^2)$ 分布，则定理 2.2.1 需修改为：$1/sigma^2 X' A X ~ chi_r^2$，$A = A'$，当且仅当 $A = A^2$ 且 $A$ 的秩为 $r$。]

上述结果与另一关于二次型独立性的结果在试验设计、方差分析、回归分析、模型构建与假设检验中很有用。独立性结果陈述如下。

#thm("2.2.2")[设 $x_1, dots, x_p$ 是来自实 $N_1 (0, 1)$ 总体的 iid 变量。考虑两个实二次型 $u_1 = X' A X$，$A = A'$ 与 $u_2 = X' B X$，$B = B'$，其中 $p times 1$ 向量 $X$ 的分量为 $x_1, dots, x_p$。则 $u_1$ 与 $u_2$ 独立分布，当且仅当 $A B = O$。]

#proof[
  设 $A B = O$。则 $A B = O = O' = (A B)' = B' A' = B A$。当 $A B = B A$ 时，存在同一标准正交矩阵 $P$ 把两个二次型化为标准形：
  #ceq($ u_1 = X' A X = lambda_1 y_1^2 + dots.c + lambda_p y_p^2, quad "(i)" $)
  #ceq($ u_2 = X' B X = nu_1 y_1^2 + dots.c + nu_p y_p^2, quad "(ii)" $)
  其中 $lambda_1, dots, lambda_p$ 是 $A$ 的特征值，$nu_1, dots, nu_p$ 是 $B$ 的特征值。由 $A B = O$，有
  #ceq($ P' A B P = P' A P P' B P = "diag"(lambda_1, dots, lambda_p) "diag"(nu_1, dots, nu_p) = O, quad "(iii)" $)
  即对所有 $j = 1, dots, p$ 有 $lambda_j nu_j = 0$。于是凡 $lambda_j != 0$ 时相应 $nu_j = 0$，反之亦然。因此 "(i)" 与 "(ii)" 中的 $lambda_j$ 与 $nu_j$ 彼此分离，独立成分被数学地分开，故 $u_1$ 与 $u_2$ 统计独立。

  逆命题：若 $u_1, u_2$ 独立，$A = A'$，$B = B'$，$x_j$ 为实 iid $N_1 (0, 1)$，则 $A B = O$。其证明需要更多矩阵性质，此处从略。注意文献中有若干不正确或不完整的“证明”；正确推导可参见 Mathai 与 Provost (1992)。

  当 $x_1, dots, x_p$ 为 iid $N_1 (0, sigma^2)$ 时，上述独立性结果仍成立，因为把二次型乘以 $1/sigma^2$ 不改变独立性。
]

#exmp("2.2.1")[构造两个 $3 times 3$ 矩阵 $A$ 与 $B$，使 $A = A'$，$B = B'$（均对称），$A = A^2$（幂等），$A B = O$（相互正交），且 $A$ 的秩为 2。然后：(1) 验证定理 2.2.1；(2) 验证定理 2.2.2。]

#sol[
  考虑矩阵
  #ceq($ A = mat(1/2, 0, -1/2; 0, 1, 0; -1/2, 0, 1/2), quad B = mat(1, 0, 1; 0, 0, 0; 1, 0, 1). $)
  $A, B$ 均对称，且 $A$ 的秩为 2（第一、二行线性无关，第三行是第一行的倍数），$A^2 = A$，$A B = O$。考虑二次型 $u = X' A X$ 与 $v = X' B X$：
  #ceq($ u = 1/2 x_1^2 + x_2^2 + 1/2 x_3^2 - x_1 x_3 = x_2^2 + [1/sqrt(2)(x_1 - x_3)]^2. $)
  设 $x_j ~ N_1 (0, 1)$ 独立。令 $y_1 = 1/sqrt(2)(x_1 - x_3)$，则 $EE[y_1] = 0$，$"Var"(y_1) = 1/2 [1 + 1] = 1$；$y_1$ 是正态变量的线性函数，故 $y_1 ~ N_1 (0, 1)$，从而 $y_1^2 ~ chi_1^2$；又 $x_2^2 ~ chi_1^2$。由于 $x_2$ 与 $y_1$ 独立，$u ~ chi_2^2$。这验证了定理 2.2.1。

  又 $v = x_1^2 + x_3^2 + 2 x_1 x_3 = (x_1 + x_3)^2$。令 $y_2 = 1/sqrt(2)(x_1 + x_3) ~ N_1 (0, 1)$。因 $v$ 不含 $x_2$，只需考察 $u, v$ 中含 $x_1, x_3$ 的部分，即 $y_1$ 与 $y_2$ 是否独立。两者均为正态变量的线性函数，故均正态；且 $"Cov"(y_1, y_2) = 1/2 "Cov"(x_1 - x_3, x_1 + x_3) = 1/2 ["Var"(x_1) - "Var"(x_3)] = 0$，所以 $y_1, y_2$ 不相关从而独立。因此 $u, v$ 独立，验证了定理 2.2.2。
]

#heading(level: 2, outlined: true, bookmarked: true)[2.2a　复域中的 Hermitian 型、卡方性与独立性]

设 $tilde (x)_1, tilde (x)_2, dots, tilde (x)_k$ 是复域中独立同分布的标准单变量 Gaussian 变量，$tilde(X)$ 是以 $tilde (x)_1, dots, tilde (x)_k$ 为分量的 $k times 1$ 向量。考虑 Hermitian 型 $tilde(X)^* A tilde(X)$，$A = A^*$（Hermitian），其中 $A$ 为 $k times k$ 常 Hermitian 矩阵。则存在酉矩阵 $Q$（$Q Q^* = I$，$Q^* Q = I$）使 $Q^* A Q = "diag"(lambda_1, dots, lambda_k)$。注意 $lambda_j$ 为实数（因 $A$ 为 Hermitian）。考虑变换 $tilde(X) = Q tilde(Y)$，则
#ceq($ tilde(X)^* A tilde(X) = lambda_1 |tilde(y)_1|^2 + dots.c + lambda_k |tilde(y)_k|^2, $)
其中 $tilde(y)_j$ 是复域中 iid 标准正态 $tilde(N)_1 (0, 1)$，$j = 1, dots, k$。于是 $tilde(y)_j^* tilde(y)_j = |tilde(y)_j|^2 ~ tilde(chi)_1^2$，即复域中自由度为 1 的卡方变量，等价于参数 $(alpha = 1, beta = 1)$ 的实 gamma 随机变量，且各 $|tilde(y)_j|^2$ 独立。因此可陈述与实情形平行证明的结果。

#thm("2.2a.1")[设 $tilde (x)_1, dots, tilde (x)_k$ 是复域中 iid $tilde(N)_1 (0, 1)$ 变量。考虑 Hermitian 型 $u = tilde(X)^* A tilde(X)$，$A = A^*$，其中 $tilde(X)$ 为以 $tilde (x)_1, dots, tilde (x)_k$ 为分量的 $k times 1$ 向量。则 $u$ 服从复域中自由度为 $r$ 的卡方分布（或参数 $(alpha = r, beta = 1)$ 的实 gamma 分布），当且仅当 $A$ 的秩为 $r$ 且 $A = A^2$。]

#thm("2.2a.2")[设 $tilde (x)_j$ 与 $tilde(X)$ 如定理 2.2a.1。考虑两个 Hermitian 型 $u_1 = tilde(X)^* A tilde(X)$，$A = A^*$ 与 $u_2 = tilde(X)^* B tilde(X)$，$B = B^*$。则 $u_1$ 与 $u_2$ 独立分布，当且仅当 $A B = O$（零矩阵）。]

#exmp("2.2a.1")[构造两个 $3 times 3$ Hermitian 矩阵 $A$ 与 $B$（$A = A^*$，$B = B^*$），使 $A = A^2$（幂等）、秩为 2 且 $A B = O$。然后：(1) 验证定理 2.2a.1；(2) 验证定理 2.2a.2。]

#sol[
  考虑矩阵
  #ceq($ A = mat(1/2, 0, -(1+i)/sqrt(8); 0, 1, 0; -(1-i)/sqrt(8), 0, 1/2), quad B = mat(1/2, 0, (1+i)/sqrt(8); 0, 0, 0; (1-i)/sqrt(8), 0, 1/2). $)
  容易验证 $A = A^*$，$B = B^*$，$A = A^2$，$A B = O$；且 $A$ 第一行乘以 $-2(1-i)/sqrt(8)$ 得第三行，第一、二行线性无关，故 $A$ 的秩为 2。设 $tilde (x)_j ~ tilde(N)_1 (0, 1)$ 独立，$j = 1, 2, 3$。则 $tilde (x)_j^* tilde (x)_j ~ tilde(chi)_1^2$。考虑 Hermitian 型 $u = tilde(X)^* A tilde(X)$ 与 $v = tilde(X)^* B tilde(X)$，其中 $tilde(X)' = (tilde (x)_1, tilde (x)_2, tilde (x)_3)$。则
  #ceq($ u = 1/2 tilde (x)_1^* tilde (x)_1 - ((1+i))/sqrt(8) tilde (x)_1^* tilde (x)_3 - ((1-i))/sqrt(8) tilde (x)_3^* tilde (x)_1 + 1/2 tilde (x)_3^* tilde (x)_3 + tilde (x)_2^* tilde (x)_2 $)
  #ceq($ = tilde (x)_2^* tilde (x)_2 + 1/2 [tilde (x)_1^* tilde (x)_1 - (4(1+i))/sqrt(8) tilde (x)_1^* tilde (x)_3 + tilde (x)_3^* tilde (x)_3] = tilde(chi)_1^2 + [1/sqrt(2)(tilde(y)_1 - tilde (x)_3)]^* [1/sqrt(2)(tilde(y)_1 - tilde (x)_3)], quad "(i)" $)
  其中 $tilde(y)_1 = (2(1+i))/sqrt(8) tilde (x)_1$，满足 $EE[tilde(y)_1] = 0$，$"Var"(tilde(y)_1) = |2(1+i)/sqrt(8)|^2 "Var"(tilde (x)_1) = 1$，故 $tilde(y)_1 ~ tilde(N)_1 (0, 1)$。由于 $tilde(y)_1 - tilde (x)_3 ~ tilde(N)_1 (0, 2)$，第二项为 $tilde(chi)_1^2$。因此 $u = tilde(chi)_1^2 + tilde(chi)_1^2 = tilde(chi)_2^2$，且两个卡方独立（一个只含 $tilde (x)_2$，另一个含 $tilde (x)_1, tilde (x)_3$），这就验证了 (1)。

  再看 $v$：
  #ceq($ v = 1/2 tilde (x)_1^* tilde (x)_1 + ((1+i))/sqrt(8) tilde (x)_1^* tilde (x)_3 + ((1-i))/sqrt(8) tilde (x)_3^* tilde (x)_1 + 1/2 tilde (x)_3^* tilde (x)_3 $)
  可写成
  #ceq($ v = [(1+i)/2 tilde (x)_1 + i/sqrt(2) tilde (x)_3]^* [(1+i)/2 tilde (x)_1 + i/sqrt(2) tilde (x)_3] = tilde(chi)_1^2 $)
  即 $v$ 是复域中自由度为 1 的卡方变量。由于 $v$ 中不含 $tilde (x)_2$，只需比较 "(i)" 与 $v$ 中含 $tilde (x)_1, tilde (x)_3$ 的项，即 $tilde(y)_2 = ((1+i)/2) tilde (x)_1 + (i/sqrt(2)) tilde (x)_3$ 与 $tilde(y)_3 = ((1+i)/2) tilde (x)_1 - (i/sqrt(2)) tilde (x)_3$ 的协方差：
  #ceq($ "Cov"(tilde(y)_2, tilde(y)_3) = |(1+i)/2|^2 "Var"(tilde (x)_1) - |i/sqrt(2)|^2 "Var"(tilde (x)_3) = 1/2 - 1/2 = 0, $)
  故二者独立，从而 $u$ 与 $v$ 独立，验证了 (2)。
]

#heading(level: 3, outlined: true, bookmarked: true)[2.2.1　实域结果的推广]

设 $x_j ~ N_1 (mu_j, sigma_j^2)$，$j = 1, dots, k$，独立分布。则 $x_j/sigma_j ~ N_1 (mu_j/sigma_j, 1)$，$sigma_j > 0$。令
#ceq($ X = mat(x_1; dots.v; x_k), quad mu = mat(mu_1; dots.v; mu_k), quad Sigma = mat(sigma_1^2, 0, dots.c, 0; 0, sigma_2^2, dots.c, 0; dots.v, dots.v, dots.down, dots.v; 0, 0, dots.c, sigma_k^2), quad Sigma^(1/2) = mat(sigma_1, 0, dots.c, 0; 0, sigma_2, dots.c, 0; dots.v, dots.v, dots.down, dots.v; 0, 0, dots.c, sigma_k). $)
设 $Y = Sigma^(-1/2) X$，则 $EE[Y] = Sigma^(-1/2) mu$。若 $mu = O$，已证明 $Y' Y ~ chi_k^2$；若 $mu != O$，则 $Y' Y ~ chi_k^2 (lambda)$，$lambda = 1/2 mu' Sigma^(-1) mu$（非中心卡方将在 2.3.1 节简述）。若 $A = A'$ 为 $k times k$ 对称矩阵，则 $Y' A Y ~ chi_r^2$ 当且仅当 $A = A^2$ 且秩为 $r$。现在若 $mu != O$，则 $X' A X = Y' Sigma^(1/2) A Sigma^(1/2) Y ~ chi_k^2$ 当且仅当 $Sigma^(1/2) A Sigma^(1/2) = Sigma^(1/2) A Sigma A Sigma^(1/2) => A = A Sigma A$，且 $Sigma^(1/2) A Sigma^(1/2)$ 的秩为 $r$（或由于 $Sigma > O$，$A$ 的秩为 $r$）。于是有如下结果。

#thm("2.2.3")[设实标量 $x_j ~ N_1 (mu_j, sigma_j^2)$，$j = 1, dots, k$，独立分布。令
#ceq($ X = mat(x_1; dots.v; x_k), quad Y = mat(y_1; dots.v; y_k) = Sigma^(-1/2) X, quad EE(Y) = Sigma^(-1/2) mu, quad mu = mat(mu_1; dots.v; mu_k). $)
则对任何 $k times k$ 对称矩阵 $A = A'$，
#ceq($ X' A X = Y' Sigma^(1/2) A Sigma^(1/2) Y ~ cases(chi_r^2 & mu = O, chi_k^2 (lambda) & mu != O, quad lambda = 1/2 mu' Sigma^(-1/2) A Sigma^(-1/2) mu) $)
当且仅当 $A = A Sigma A$ 且 $A$ 的秩为 $r$。]

把变量平移不改变独立性。考虑两个二次型 $X' A X$ 与 $X' B X$，$A = A'$，$B = B'$。则 $X' A X = Y' Sigma^(1/2) A Sigma^(1/2) Y$，$X' B X = Y' Sigma^(1/2) B Sigma^(1/2) Y$，于是有如下结果。

#thm("2.2.4")[设 $x_j, X, Y, Sigma$ 如定理 2.2.3 所定义。则二次型 $X' A X = Y' Sigma^(1/2) A Sigma^(1/2) Y$ 与 $X' B X = Y' Sigma^(1/2) B Sigma^(1/2) Y$（$A = A'$，$B = B'$）独立分布，当且仅当 $A Sigma B = O$。]

设 $X, A, Sigma$ 如定理 2.2.3，$Z$ 是分量为 iid $N_1 (0, 1)$ 的标准正态向量，$P$ 是标准正交矩阵使 $P' Sigma^(1/2) A Sigma^(1/2) P = "diag"(lambda_1, dots, lambda_k)$。则一般二次型 $X' A X$ 可表示为
#ceq($ X' A X = (Z' Sigma^(1/2) + mu') A (Sigma^(1/2) Z + mu) = (Z + Sigma^(-1/2) mu)' P P' Sigma^(1/2) A Sigma^(1/2) P P' (Z + Sigma^(-1/2) mu) $)
其中 $lambda_1, dots, lambda_k$ 是 $Sigma^(1/2) A Sigma^(1/2)$ 的特征值。因此有如下分解：
#eqn("2.2.1", $ X' A X = lambda_1 (u_1 + b_1)^2 + dots.c + lambda_k (u_k + b_k)^2, $)
其中 $mat(b_1; dots.v; b_k) = P' Sigma^(-1/2) mu$，$mat(u_1; dots.v; u_k) = P' mat(z_1; dots.v; z_k)$，从而 $u_i$ 是 iid $N_1 (0, 1)$。因此 $X' A X$ 可表示为独立非中心卡方随机变量的线性组合，每个自由度 1，非中心参数分别为 $b_j^2/2$，$j = 1, dots, k$；当 $mu = O$ 时，$k$ 个卡方均为中心卡方。

#heading(level: 3, outlined: true, bookmarked: true)[2.2a.1　复域结果的推广]

设复标量变量 $tilde (x)_j ~ tilde(N)_1 (tilde(mu)_j, sigma_j^2)$，$j = 1, dots, k$，独立分布，$Sigma = "diag"(sigma_1^2, dots, sigma_k^2)$。令
#ceq($ tilde(X) = mat(tilde (x)_1; dots.v; tilde (x)_k), quad Sigma^(-1/2) tilde(X) = tilde(Y) = mat(tilde(y)_1; dots.v; tilde(y)_k), quad tilde(mu) = mat(tilde(mu)_1; dots.v; tilde(mu)_k), $)
其中 $Sigma^(1/2)$ 是 $Sigma$ 的 Hermitian 正定平方根。此时 $tilde(y)_j ~ tilde(N)_1 (tilde(mu)_j/sigma_j, 1)$，且 $tilde(y)_j$ 独立。于是对任何 Hermitian 型 $tilde(X)^* A tilde(X)$，$A = A^*$，有 $tilde(X)^* A tilde(X) = tilde(Y)^* Sigma^(1/2) A Sigma^(1/2) tilde(Y)$。若 $tilde(mu) = O$，由前面的卡方性结果有：

#thm("2.2a.3")[设 $tilde(X), Sigma, tilde(Y), tilde(mu)$ 如上定义。设 $u = tilde(X)^* A tilde(X)$，$A = A^*$ 为 Hermitian 型。则 $u ~ tilde(chi)_r^2$（复域中）当且仅当 $A$ 的秩为 $r$，$tilde(mu) = O$ 且 $A = A Sigma A$。〔复域中自由度为 $r$ 的卡方是参数 $(alpha = r, beta = 1)$ 的实 gamma。〕]

若 $tilde(mu) != O$，则得复域中的非中心卡方。同样可得 Hermitian 型独立性结果。

#thm("2.2a.4")[设 $tilde(X), tilde(Y), Sigma$ 如上。考虑 Hermitian 型 $u_1 = tilde(X)^* A tilde(X)$，$A = A^*$ 与 $u_2 = tilde(X)^* B tilde(X)$，$B = B^*$。则 $u_1$ 与 $u_2$ 独立分布，当且仅当 $A Sigma B = O$。]

定理 2.2a.3 与 2.2a.4 的证明与实情形平行，从略。

#heading(level: 3, outlined: true, bookmarked: true)[习题 2.2]

#numlist((
  [给出定理 2.2.2 第二部分的证明：已知 $X' A X$（$A = A'$）与 $X' B X$（$B = B'$）独立分布，其中 $p times 1$ 向量 $X$ 的分量相互独立且为实标准正态变量，证明 $A B = O$。],
  [设实标量 $x_j ~ N_1 (0, sigma^2)$，$sigma^2 > 0$，$j = 1, 2, dots, k$，独立分布。令 $X' = (x_1, dots, x_k)$。则 $x_1, dots, x_k$ 的联合密度为 $f(X) = 1/(sqrt(2 pi) sigma)^k e^(-1/(2 sigma^2) X' X)$，$-infinity < x_j < infinity$。考虑二次型 $u = X' A X$，$A = A'$。(1) 计算 $u$ 的 mgf；(2) 若 $A$ 的秩为 $r$ 且所有特征值都等于 $lambda > 0$，计算 $u$ 的密度；(3) 若 $m$ 个特征值为 $lambda > 0$，其余 $n$ 个为 $lambda < 0$，$m + n = r$，计算 $u$ 的密度。],
  [在习题 2.2.2 中，若 (1) $r_1$ 个特征值均为 $lambda_1$，$r_2$ 个特征值均为 $lambda_2$，$r_1 + r_2 = r$，计算 $u$ 的密度。考虑 $lambda_1 > 0, lambda_2 > 0$ 等各种情形。],
  [在习题 2.2.2 中，对特征值无任何限制的一般情形计算 $u$ 的密度。],
  [设 $x_j ~ N_1 (0, sigma^2)$，$j = 1, 2$ 独立分布，$X' = (x_1, x_2)$。令 $u = X' A X$，$A = A'$。计算 $u$ 的密度，若 $A$ 的特征值为 (1) 2 与 1；(2) 2 与 $-1$；(3) 构造一个实 $2 times 2$ 矩阵 $A = A'$，其特征值为 2 与 1。],
  [证明若 $A != A^*$ 或 $B != B^*$，实域或复域中的卡方性与独立性结果未必成立。],
  [构造一个 $2 times 2$ Hermitian 矩阵 $A = A^*$ 使 $A = A^2$，并验证定理 2.2a.3；再构造 $2 times 2$ Hermitian 矩阵 $A, B$ 使 $A B = O$，验证定理 2.2a.4。],
  [设 $tilde (x)_1, dots, tilde (x)_m$ 是来自复正态总体 $tilde(N)_1 (tilde(mu)_1, sigma_1^2)$ 的容量为 $m$ 的简单随机样本，$tilde(y)_1, dots, tilde(y)_n$ 是 iid $tilde(N)_1 (tilde(mu)_2, sigma_2^2)$，两复正态总体独立。令
  #ceq($ s_1^2 = sum_(j=1)^m (tilde (x)_j - overline(tilde (x)))^*(tilde (x)_j - overline(tilde (x)))/sigma_1^2, quad s_2^2 = sum_(j=1)^n (tilde(y)_j - overline(tilde(y)))^*(tilde(y)_j - overline(tilde(y)))/sigma_2^2, $)
  #ceq($ s_(1 1)^2 = 1/sigma_1^2 sum_(j=1)^m (tilde (x)_j - tilde(mu)_1)^*(tilde (x)_j - tilde(mu)_1), quad s_(2 1)^2 = 1/sigma_2^2 sum_(j=1)^n (tilde(y)_j - tilde(mu)_2)^*(tilde(y)_j - tilde(mu)_2). $)
  证明当 $sigma_1^2 = sigma_2^2$ 时，$(s_(1 1)^2/m)/(s_(2 1)^2/n) ~ tilde(F)_(m,n)$，$(s_1^2/(m - 1))/(s_2^2/(n - 1)) ~ tilde(F)_(m-1,n-1)$。],
  [在习题 2.2.8 中，证明当 $sigma_1^2 = sigma_2^2$ 时 $s (1 1)^2/s (2 1)^2$ 是参数为 $m, n$ 的 2 型 beta，$s_1^2/s_2^2$ 是参数为 $m - 1, n - 1$ 的 2 型 beta。],
  [在习题 2.2.8 中，若 $sigma_1^2 = sigma_2^2 = sigma^2$，证明
  #ceq($ 1/sigma^2 [sum_(j=1)^m (tilde (x)_j - overline(tilde (x)))^*(tilde (x)_j - overline(tilde (x))) + sum_(j=1)^n (tilde(y)_j - overline(tilde(y)))^*(tilde(y)_j - overline(tilde(y)))] ~ tilde(chi)_(m+n-2)^2. $)],
  [在习题 2.2.10 中，若把 $overline(tilde (x))$ 与 $overline(tilde(y))$ 分别换成 $tilde(mu)_1$ 与 $tilde(mu)_2$，证明卡方自由度为 $m + n$。],
  [推导 (2.2.1) 中一般二次型 $X' A X$ 的表示。],
))

#heading(level: 2, outlined: true, bookmarked: true)[2.3　来自实总体的简单随机样本与抽样分布]

在实用中，一个重要结果是：当样本来自正态（Gaussian）总体时，样本均值与样本方差独立。设 $x_1, dots, x_n$ 是来自实 $N_1 (mu_1, sigma_1^2)$ 的容量为 $n$ 的简单随机样本，等价地，$x_1, dots, x_n$ 是 iid $N_1 (mu_1, sigma_1^2)$。前面已证明任何线性函数 $L' X = X' L$（$L = (a_1, dots, a_n)$，$X' = (x_1, dots, x_n)$）仍为正态分布（定理 2.1.1）。现在考虑两个线性型 $y_1 = L_1' X$，$y_2 = L_2' X$，其中 $L_1 = (a_1, dots, a_n)$，$L_2 = (b_1, dots, b_n)$，$a_1, dots, a_n, b_1, dots, b_n$ 为实标量常数。考察 $y_1$ 与 $y_2$ 独立所需的条件。由于 $x_1, dots, x_n$ 是 iid，可取 $n times 1$ 参数向量 $T$，$T' = (t_1, dots, t_n)$，$t_j$ 为标量参数，则联合 mgf 为
#ceq($ EE[e^(T' X)] = product_(j=1)^n M_(x_j)(t_j) = product_(j=1)^n e^(t_j mu_1 + 1/2 t_j^2 sigma_1^2) = e^(mu_1 T' J + 1/2 sigma_1^2 T' T) $)
#eqn("2.3.1", $ quad J' = (1, dots, 1). $)
由于 $x_1, dots, x_n$ 的每个线性函数都是单变量正态，有 $y_1 ~ N_1 (mu_1 L_1' J, sigma_1^2 L_1' L_1)$，故以 $t_1$ 为参数的 $y_1$ 的 mgf 为 $M_(y_1)(t_1) = e^(t_1 mu_1 L_1' J + (sigma_1^2 t_1^2)/2 L_1' L_1)$。考虑 $y_1$ 与 $y_2$ 以 $t_1, t_2$ 为参数的联合 mgf：
#ceq($ M_(y_1, y_2)(t_1, t_2) = EE[e^(t_1 y_1 + t_2 y_2)] = EE[e^((t_1 L_1 + t_2 L_2)' X)] $)
#ceq($ = e^(mu_1 (t_1 L_1 + t_2 L_2)' J + 1/2 sigma_1^2 (t_1 L_1 + t_2 L_2)'(t_1 L_1 + t_2 L_2)) $)
#ceq($ = e^(mu_1 (L_1 + L_2)' J + sigma_1^2/2 (t_1^2 L_1' L_1 + t_2^2 L_2' L_2 + 2 t_1 t_2 L_1' L_2)) = M_(y_1)(t_1) M_(y_2)(t_2) e^(sigma_1^2 t_1 t_2 L_1' L_2). $)
于是右端最后的因子必须为零，$y_1$ 与 $y_2$ 才独立；因 $t_1, t_2$ 任意，这当且仅当 $L_1' L_2 = L_2' L_1 = 0$。于是有如下结果。

#thm("2.3.1")[设 $x_1, dots, x_n$ 是 iid $N_1 (mu_1, sigma_1^2)$。令 $y_1 = L_1' X$，$y_2 = L_2' X$，其中 $X' = (x_1, dots, x_n)$，$L_1 = (a_1, dots, a_n)$，$L_2 = (b_1, dots, b_n)$，$a_j, b_j$ 为标量常数，$y_1 = L_1' X$，$y_2 = L_2' X$。则 $y_1$ 与 $y_2$ 独立分布，当且仅当 $L_1' L_2 = L_2' L_1 = 0$。]

#exmp("2.3.1")[设 $x_1, x_2, x_3, x_4$ 是来自实正态总体 $N_1 (mu = 1, sigma^2 = 2)$ 的容量为 4 的简单随机样本。考虑统计量：(1) $u_1, v_1, w_1$；(2) $u_2, v_2, w_2$。检验各组统计量中各种配对是否独立，其中
#ceq($ u_1 = overline(x) = 1/4 (x_1 + x_2 + x_3 + x_4), quad v_1 = 2 x_1 - 3 x_2 + x_3 + x_4, quad w_1 = x_1 - x_2 + x_3 - x_4; $)
#ceq($ u_2 = overline(x) = 1/4 (x_1 + x_2 + x_3 + x_4), quad v_2 = x_1 - x_2 + x_3 - x_4, quad w_2 = x_1 - x_2 - x_3 + x_4. $)]

#sol[
  令 $X' = (x_1, x_2, x_3, x_4)$，设 (1) 中系数向量为 $L_1, L_2, L_3$，(2) 中为 $M_1, M_2, M_3$。则
  #ceq($ L_1 = 1/4 mat(1; 1; 1; 1), quad L_2 = mat(2; -3; 1; 1), quad L_3 = mat(1; -1; 1; -1) => L_1' L_2 = 1/4, quad L_1' L_3 = 0, quad L_2' L_3 = -5. $)
  故 $u_1$ 与 $w_1$ 独立分布，其他配对不独立。对 (2)，
  #ceq($ M_1 = 1/4 mat(1; 1; 1; 1), quad M_2 = mat(1; -1; 1; -1), quad M_3 = mat(1; -1; -1; 1) => M_1' M_2 = 0, quad M_1' M_3 = 0, quad M_2' M_3 = 0. $)
  故所有配对独立分布，即 $u_2, v_2, w_2$ 相互独立分布。
]

可将定理 2.3.1 推广到线性函数组。设 $Y_1 = A X$，$Y_2 = B X$，其中 $A$ 为 $m_1 times n$ 常矩阵（$m_1 <= n$），$B$ 为 $m_2 times n$ 常矩阵（$m_2 <= n$），$X' = (x_1, dots, x_n)$，$x_j$ 为 iid $N_1 (mu_1, sigma_1^2)$。设参数向量 $T_1, T_2$ 分别为 $m_1 times 1$ 与 $m_2 times 1$。则 $EE[Y_1] = mu_1 A' J$（记 $J' = [1, dots, 1]$），且与单变量情形类似，
#ceq($ M_(Y_1)(T_1) = e^(mu_1 T_1' A' J + 1/2 T_1' A' A T_1), quad M_(Y_2)(T_2) = e^(mu_1 T_2' B' J + 1/2 T_2' B' B T_2), quad "(ii)", "(iii)" $)
#ceq($ M_(Y_1, Y_2)(T_1, T_2) = M_(Y_1)(T_1) M_(Y_2)(T_2) e^(T_1' A' B T_2). quad "(iv)" $)
因此 $Y_1$ 与 $Y_2$ 独立当且仅当 $A' B = O => B' A = O$（因 $T_1, T_2$ 任意参数向量，两个零矩阵阶数不同）。于是有：

#thm("2.3.2")[设 $Y_1 = A X$，$Y_2 = B X$，$X' = (x_1, dots, x_n)$，$x_j$ 为 iid $N_1 (mu_1, sigma_1^2)$，$A$ 为 $m_1 times n$、$B$ 为 $m_2 times n$ 常矩阵，$m_1, m_2 <= n$，则 $Y_1$ 与 $Y_2$ 独立分布，当且仅当 $A' B = O$ 或 $B' A = O$。]

#exmp("2.3.2")[设 $x_1, dots, x_4$ 是来自实标量正态总体 $N_1 (mu_1 = 0, sigma_1^2 = 4)$ 的容量为 4 的简单随机样本，$X' = (x_1, x_2, x_3, x_4)$。验证线性函数组 $U = A_1 X$，$V = A_2 X$，$W = A_3 X$ 是否两两独立，其中
#ceq($ A_1 = mat(1, 1, 1, 1; 1, -1, 1, -1), quad A_2 = mat(1, 2, 3, 4; 2, -1, 1, 3; 1, 2, -1, -2), quad A_3 = mat(1, -1, -1, 1; -1, -1, 1, 1). $)]

#sol[
  计算乘积得 $A_1' A_2 = O$，$A_1' A_3 = O$，$A_2' A_3 = O$？按原书结论，仅有 $U$ 与 $W$ 独立，其他配对不独立；计算乘积可验证相应零矩阵关系。
]

定理 2.3.1 与 2.3.2 可用于证明若干样本统计量结果。例如设 $x_1, dots, x_n$ 是 iid $N_1 (mu_1, sigma_1^2)$，或来自实 $N_1 (mu_1, sigma_1^2)$ 的容量为 $n$ 的简单随机样本，$overline(x) = 1/n (x_1 + dots.c + x_n)$。考虑
#ceq($ X = mat(x_1; dots.v; x_n), quad mu = mat(mu_1; dots.v; mu_1), quad overline(X) = mat(overline(x); dots.v; overline(x)). $)
注意当 $x_j$ 为 iid $N_1 (mu_1, sigma_1^2)$ 时，$x_j - mu_1 ~ N_1 (0, sigma_1^2)$；又 $X - overline(X) = (X - mu) - (overline(X) - mu)$，故在所有涉及 $(X, overline(X))$ 的运算中可等价地视样本来自 $N_1 (0, sigma_1^2)$。又 $overline(x) = 1/n J' X$，$J' = (1, dots, 1)$。于是
#ceq($ X - overline(X) = mat(x_1 - 1/n J' X; dots.v; x_n - 1/n J' X) = (I - 1/n J J') X, quad "(i)" $)
令 $A = 1/n J J'$，则
#ceq($ A = A^2, quad I - A = (I - A)^2, quad A(I - A) = O. quad "(ii)" $)
又
#ceq($ (X - overline(X))'(X - overline(X)) = sum_(j=1)^n (x_j - overline(x))^2, quad s^2 = 1/n sum_(j=1)^n (x_j - overline(x))^2. quad "(iii)" $)
其中 $s^2$ 是样本方差，$1/n J' X = overline(x)$ 是样本均值。由定理 2.3.2，$Y_1 = (I - A) X$ 与 $Y_2 = A X$ 独立分布，这意味着 $X - overline(X)$ 与 $overline(X)$ 独立分布；而 $overline(X)$ 只含 $overline(x) = 1/n (x_1 + dots.c + x_n)$，故 $X - overline(X)$ 与 $overline(x)$ 独立分布。又利用：若 $w_1, w_2$ 是独立实标量随机变量，则 $(w_1, w_2^2)$、$(w_1^2, w_2)$、$(w_1^2, w_2^2)$ 独立分布（逆命题未必成立）；若 $w_1, w_2$ 为实向量或矩阵且独立分布，则 $(w_1, w_2' w_2)$ 型各对也独立（只要量有定义）。于是由 "(iii)"，$overline(x)$ 与 $(X - overline(X))'(X - overline(X)) = sum_(j=1)^n (x_j - overline(x))^2$ 独立分布。因此有如下结果。

#thm("2.3.3")[设 $x_1, dots, x_n$ 是 iid $N_1 (mu_1, sigma_1^2)$ 或来自单变量实正态总体 $N_1 (mu_1, sigma_1^2)$ 的容量为 $n$ 的简单随机样本。令 $overline(x) = 1/n (x_1 + dots.c + x_n)$ 为样本均值，$s^2 = 1/n sum_(j=1)^n (x_j - overline(x))^2$ 为样本方差。则 $overline(x)$ 与 $s^2$ 独立分布。]

该结果有几个推论。当 $x_1, dots, x_n$ 是 iid $N_1 (mu_1, sigma_1^2)$ 时，样本乘积和（也称修正样本乘积和，即减去 $overline(x)$）为
#ceq($ sum_(j=1)^n (x_j - overline(x))^2 = X' (I - A) X, quad A = 1/n mat(1, 1, dots.c, 1; 1, 1, dots.c, 1; dots.v, dots.v, dots.down, dots.v; 1, 1, dots.c, 1), $)
其中 $A$ 与 $I - A$ 都幂等。此时 $"tr"(A) = 1/n (1 + dots.c + 1) = 1$，$"tr"(I - A) = n - 1$，故 $A$ 与 $I - A$ 的秩分别为 1 与 $n - 1$。幂等矩阵的特征值为 0 或 1，1 的个数等于秩。前面已指出，涉及 $X$ 与 $overline(X)$ 时可等价假定样本来自 $N_1 (0, sigma_1^2)$。因此
#eqn("2.3.2", $ (n s^2)/sigma_1^2 = 1/sigma_1^2 sum_(j=1)^n (x_j - overline(x))^2 ~ chi_(n - 1)^2 $)
按定理 2.2.1，这是自由度为 $n - 1$（二次型幂等矩阵的秩）的实卡方。注意当样本来自实 $N_1 (mu_1, sigma_1^2)$ 时，$overline(x) ~ N_1 (mu_1, sigma_1^2/n)$，故 $z = sqrt(n)(overline(x) - mu_1)/sigma_1 ~ N_1 (0, 1)$ 是实标准正态；且 $(n - 1) s_1^2/sigma_1^2 ~ chi_(n - 1)^2$，其中 $s_1^2 = sum_(j=1)^n (x_j - overline(x))^2/(n - 1)$。回忆 $overline(x)$ 与 $s^2$ 独立，故比值
#ceq($ z/(s_1/sigma_1) ~ t_(n - 1) $)
服从自由度为 $n - 1$ 的实 Student-$t$ 分布。于是有如下结果。

#thm("2.3.4")[设 $x_1, dots, x_n$ 是 iid $N_1 (mu_1, sigma_1^2)$。令 $overline(x) = 1/n (x_1 + dots.c + x_n)$，$s_1^2 = sum_(j=1)^n (x_j - overline(x))^2/(n - 1)$。则
#eqn("2.3.3", $ (sqrt(n)(overline(x) - mu_1))/(s_1) ~ t_(n - 1), $) 其中 $t_(n - 1)$ 是自由度为 $n - 1$ 的实 Student-$t$。]

还应注意，当 $x_1, dots, x_n$ 是 iid $N_1 (mu_1, sigma_1^2)$ 时，
#ceq($ (sum_(j=1)^n (x_j - mu_1)^2)/sigma_1^2 ~ chi_n^2, quad (sum_(j=1)^n (x_j - overline(x))^2)/sigma_1^2 ~ chi_(n - 1)^2, quad (sqrt(n)(overline(x) - mu_1))^2/sigma_1^2 ~ chi_1^2, $)
由此得到分解
#eqn("2.3.4", $ 1/sigma_1^2 sum_(j=1)^n (x_j - mu_1)^2 = 1/sigma_1^2 sum_(j=1)^n (x_j - overline(x))^2 + (sqrt(n)(overline(x) - mu_1))^2/sigma_1^2 => chi_n^2 = chi_(n - 1)^2 + chi_1^2, $)
最后等式右端的两个卡方随机变量独立分布。
