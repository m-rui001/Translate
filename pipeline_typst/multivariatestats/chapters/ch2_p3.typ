#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 3, outlined: true, bookmarked: true)[2.3a　来自复 Gaussian 总体的简单随机样本]

来自任何总体的简单随机样本的定义与实情形相同。一组复标量随机变量 $tilde (x)_1, dots, tilde (x)_n$，若独立同分布于 $tilde(N)_1 (tilde(mu)_1, sigma_1^2)$，则称为来自该复 Gaussian 总体的简单随机样本。令 $tilde(X)$ 是以这些样本变量为分量的 $n times 1$ 向量，$overline(tilde (x)) = 1/n (tilde (x)_1 + dots.c + tilde (x)_n)$ 表示样本均值，$overline(tilde(X))' = (overline(tilde (x)), dots, overline(tilde (x)))$ 为样本均值组成的 $1 times n$ 向量。则 $tilde(X)$、$overline(tilde(X))$ 与样本乘积和 $tilde(s)$ 分别为
#ceq($ tilde(X) = mat(tilde (x)_1; dots.v; tilde (x)_n), quad overline(tilde(X)) = mat(overline(tilde (x)); dots.v; overline(tilde (x))), quad tilde(s) = (tilde(X) - overline(tilde(X)))^*(tilde(X) - overline(tilde(X))). $)
利用全 1 向量 $J' = (1, 1, dots, 1)$，这些量可化简为：$overline(tilde (x)) = 1/n J' tilde(X)$，$tilde(X) - overline(tilde(X)) = [I - 1/n J J'] tilde(X)$，$overline(tilde(X)) = 1/n J J' tilde(X)$，$tilde(s) = tilde(X)^* [I - 1/n J J'] tilde(X)$。考虑 Hermitian 型
#ceq($ tilde(X)^* [I - 1/n J J'] tilde(X) = sum_(j=1)^n (tilde (x)_j - overline(tilde (x)))^*(tilde (x)_j - overline(tilde (x))) = n tilde(s)^2, $)
其中 $tilde(s)^2$ 是复标量情形中容量为 $n$ 的简单随机样本的样本方差。

考虑线性型 $tilde(u)_1 = L_1^* tilde(X) = overline(a)_1 tilde (x)_1 + dots.c + overline(a)_n tilde (x)_n$ 与 $tilde(u)_2 = L_2^* tilde(X) = overline(b)_1 tilde (x)_1 + dots.c + overline(b)_n tilde (x)_n$，其中 $a_j, b_j$ 为实或复标量常数，$overline(a)_j, overline(b)_j$ 表示其复共轭。由于 $tilde (x)_j$ 是 iid $tilde(N)_1 (tilde(mu)_1, sigma_1^2)$，$j = 1, dots, n$，
#ceq($ EE[tilde(X)] = (tilde(mu)_1)[1, 1, dots, 1] = (tilde(mu)_1) J'. $)
记 $(dot)$ 表示实部，则 $tilde(u)_1$ 与 $tilde(u)_2$ 的 mgf 及联合 mgf 为
#ceq($ M_(tilde(u)_1) (tilde(t)_1) = EE[e^((tilde(t)_1 tilde(u)_1))] = EE[e^((tilde(t)_1 L_1^* tilde(X)))] = e^((tilde(mu)_1 tilde(t)_1^* L_1^* J)) EE[e^((tilde(t)_1 L_1^*(tilde(X) - EE(tilde(X)))))] = e^((tilde(mu)_1 tilde(t)_1^* L_1^* J)) e^(sigma_1^2/4 tilde(t)_1^* L_1^* L_1 tilde(t)_1), quad "(i)" $)
#ceq($ M_(tilde(u)_2) (tilde(t)_2) = e^((tilde(mu)_1 tilde(t)_2^* L_2^* J) + sigma_1^2/4 tilde(t)_2^* L_2^* L_2 tilde(t)_2), quad "(ii)" $)
#ceq($ M_(tilde(u)_1, tilde(u)_2) (tilde(t)_1, tilde(t)_2) = M_(tilde(u)_1)(tilde(t)_1) M_(tilde(u)_2)(tilde(t)_2) e^(sigma_1^2/2 tilde(t)_1^* L_1^* L_2 tilde(t)_2). quad "(iii)" $)
因此 $tilde(u)_1$ 与 $tilde(u)_2$ 独立分布，当且仅当指数部分为 1，即 $tilde(t)_1^* L_1^* L_2 tilde(t)_2 = 0$。因 $tilde(t)_1, tilde(t)_2$ 任意，这意味着 $L_1^* L_2 = 0 => L_2^* L_1 = 0$。于是有如下结果。

#thm("2.3a.1")[设 $tilde (x)_1, dots, tilde (x)_n$ 是来自单变量复 Gaussian 总体 $tilde(N)_1 (tilde(mu)_1, sigma_1^2)$ 的容量为 $n$ 的简单随机样本。考虑线性型 $tilde(u)_1 = L_1^* tilde(X)$ 与 $tilde(u)_2 = L_2^* tilde(X)$，其中 $L_1, L_2$ 与 $tilde(X)$ 是前述 $n times 1$ 向量，星号表示共轭转置。则 $tilde(u)_1$ 与 $tilde(u)_2$ 独立分布，当且仅当 $L_1^* L_2 = 0$。]

#exmp("2.3a.1")[设 $tilde (x)_j$，$j = 1, 2, 3, 4$，是 iid 单变量复正态 $tilde(N)_1 (tilde(mu)_1, sigma_1^2)$。考虑线性型
#ceq($ tilde(u)_1 = L_1^* tilde(X) = (1+i)tilde (x)_1 + 2i tilde (x)_2 - (1-i)tilde (x)_3 + 2 tilde (x)_4 $)
#ceq($ tilde(u)_2 = L_2^* tilde(X) = (1+i)tilde (x)_1 + (2+3i)tilde (x)_2 - (1-i)tilde (x)_3 - i tilde (x)_4 $)
#ceq($ tilde(u)_3 = L_3^* tilde(X) = -(1+i)tilde (x)_1 + i tilde (x)_2 + (1-i)tilde (x)_3 + tilde (x)_4 $)
验证这三个线性型是否两两独立。]

#sol[
  系数向量为
  #ceq($ L_1^* = [1+i, 2i, -1+i, 2] => L_1 = [1-i, -2i, -1-i, 2], $)
  #ceq($ L_2^* = [1+i, 2+3i, 1-i, -i] => L_2 = [1-i, 2-3i, 1+i, i], $)
  #ceq($ L_3^* = [-(1+i), i, 1-i, 1] => L_3 = [-(1-i), -i, 1+i, 1]. $)
  计算乘积得 $L_1^* L_2 = 6 + 6i != 0$，$L_1^* L_3 = 0$，$L_2^* L_3 = 3 - 3i != 0$。因此只有 $tilde(u)_1$ 与 $tilde(u)_3$ 独立分布。
]

可将定理 2.3a.1 推广到线性型组。设 $tilde(U)_1 = A_1 tilde(X)$，$tilde(U)_2 = A_2 tilde(X)$，其中 $A_1$ 为 $m_1 times n$、$A_2$ 为 $m_2 times n$ 常矩阵（可在复域或不在复域），$m_1, m_2 <= n$。设 $tilde(T)_1, tilde(T)_2$ 分别为 $m_1 times 1$、$m_2 times 1$ 参数向量。与前面步骤类似，mgf 为
#ceq($ M_(tilde(U)_1)(tilde(T)_1) = e^((tilde(mu)_1 tilde(T)_1^* A_1 J) + sigma_1^2/4 tilde(T)_1^* A_1 A_1^* tilde(T)_1), quad "(iv)" $)
#ceq($ M_(tilde(U)_2)(tilde(T)_2) = e^((tilde(mu)_1 tilde(T)_2^* A_2 J) + sigma_1^2/4 tilde(T)_2^* A_2 A_2^* tilde(T)_2), quad "(v)" $)
#ceq($ M_(tilde(U)_1, tilde(U)_2)(tilde(T)_1, tilde(T)_2) = M_(tilde(U)_1)(tilde(T)_1) M_(tilde(U)_2)(tilde(T)_2) e^(sigma_1^2/2 tilde(T)_1^* A_1 A_2^* tilde(T)_2). quad "(vi)" $)
因此 $tilde(U)_1$ 与 $tilde(U)_2$ 独立，当且仅当 $A_1 A_2^* = O$ 或 $A_2 A_1^* = O$。于是有：

#thm("2.3a.2")[设 $tilde (x)_j$ 与 $tilde(X)$ 如定理 2.3a.1 所定义。设 $A_1$ 为 $m_1 times n$、$A_2$ 为 $m_2 times n$ 常矩阵，$m_1, m_2 <= n$。考虑一般线性型 $tilde(U)_1 = A_1 tilde(X)$ 与 $tilde(U)_2 = A_2 tilde(X)$。则 $tilde(U)_1$ 与 $tilde(U)_2$ 独立分布，当且仅当 $A_1 A_2^* = O$，等价地 $A_2 A_1^* = O$。]

#exmp("2.3a.2")[设 $tilde (x)_j$，$j = 1, 2, 3, 4$，是 iid 单变量复 Gaussian $tilde(N)_1 (tilde(mu)_1, sigma_1^2)$。考虑线性型组 $tilde(U)_1 = A_1 tilde(X)$，$tilde(U)_2 = A_2 tilde(X)$，$tilde(U)_3 = A_3 tilde(X)$，其中
#ceq($ A_1 = mat(2+3i, 2+3i, 2+3i, 2+3i; 1+i, -(1+i), -(1+i), 1+i), $)
#ceq($ A_2 = mat(2i, -2i, 2i, -2i; 1-i, 1-i, -1+i, -1+i; -(1+2i), 1+2i, -(1+2i), 1+2i), quad A_3 = mat(1+2i, 0, 1-2i, -2; -2, -1+i, -1+i, 2i). $)
验证 $tilde(U)_1, tilde(U)_2, tilde(U)_3$ 中哪些配对独立分布。]

#sol[
  计算乘积得 $A_1 A_2^* = O$，$A_1 A_3^* = O$，$A_2 A_3^* = O$？（按原书结论：仅 $tilde(U)_1$ 与 $tilde(U)_2$ 独立分布。）
]

作为定理 2.3a.2 的推论，复 Gaussian 情形中样本均值 $overline(tilde (x))$ 与样本乘积和 $tilde(s)$ 也独立分布，与实情形平行。取 $A_1 = 1/n J J'$，$A_2 = I - 1/n J J'$，则 $A_1 = A_1'$，$A_2 = A_2'$，$A_1 A_2 = O$，故
#eqn("2.3a.1", $ 1/sigma_1^2 n tilde(s)^2 = 1/sigma_1^2 sum_(j=1)^n (tilde (x)_j - overline(tilde (x)))^*(tilde (x)_j - overline(tilde (x))) ~ tilde(chi)_(n - 1)^2, $)
且 $1/sigma_1^2 tilde(X)^* A_1 tilde(X) ~ tilde(chi)_1^2$（当 $tilde(mu)_1 = 0$），二者独立。复情形中自由度为 $n - 1$ 的 Student-$t$ 也可用标准化样本均值与样本方差定义。

#heading(level: 3, outlined: true, bookmarked: true)[2.3.1　实域中自由度为 $n$ 的非中心卡方]

设 $x_j ~ N_1 (mu_j, sigma_j^2)$，$j = 1, dots, n$，独立分布。则 $(x_j - mu_j)/sigma_j ~ N_1 (0, 1)$，且 $sum_(j=1)^n (x_j - mu_j)^2/sigma_j^2 ~ chi_n^2$。当至少有一个 $mu_j$ 非零时，$sum_(j=1)^n x_j^2/sigma_j^2$ 称为自由度为 $n$、非中心参数为 $lambda$ 的实非中心卡方，记作 $chi_n^2 (lambda)$，其中
#ceq($ lambda = 1/2 mu' Sigma^(-1) mu, quad mu = mat(mu_1; dots.v; mu_n), quad Sigma = mat(sigma_1^2, 0, dots.c, 0; 0, sigma_2^2, dots.c, 0; dots.v, dots.v, dots.down, dots.v; 0, 0, dots.c, sigma_n^2). $)
令 $u = sum_(j=1)^n x_j^2/sigma_j^2$。为导出 $u$ 的分布，先求其 mgf。以 $t$ 为 mgf 参数，
#ceq($ M_u (t) = EE[e^(t u)] = integral_(-infinity)^infinity dots integral_(-infinity)^infinity 1/((2 pi)^(n/2) |Sigma|^(1/2)) e^(t sum_(j=1)^n (x_j^2)/sigma_j^2 - 1/2 sum_(j=1)^n (x_j - mu_j)^2/sigma_j^2) d x_1 ∧ dots.c ∧ d x_n. $)
除去 $-1/2$ 后的指数可化简为
#ceq($ -2 t sum_(j=1)^n x_j^2/sigma_j^2 + sum_(j=1)^n (x_j - mu_j)^2/sigma_j^2 = (1 - 2 t) sum_(j=1)^n x_j^2/sigma_j^2 - 2 sum_(j=1)^n (mu_j x_j)/sigma_j^2 + sum_(j=1)^n (mu_j^2)/sigma_j^2. $)
令 $y_j = sqrt(1 - 2 t) x_j$，则 $(1 - 2 t)^(-n/2) d y_1 ∧ dots.c ∧ d y_n = d x_1 ∧ dots.c ∧ d x_n$，且上式化为
#ceq($ sum_(j=1)^n (y_j - (mu_j)/(sqrt(1 - 2 t)))^2/sigma_j^2 - sum_(j=1)^n (mu_j^2)/(sigma_j^2 (1 - 2 t)). $)
而
#ceq($ integral_(-infinity)^infinity dots integral_(-infinity)^infinity 1/((2 pi)^(n/2) |Sigma|^(1/2)) e^(-sum_(j=1)^n (y_j - mu_j/(sqrt(1 - 2 t)))^2/(2 sigma_j^2)) d y_1 ∧ dots.c ∧ d y_n = 1. $)
因此对 $lambda = 1/2 sum_(j=1)^n mu_j^2/sigma_j^2 = 1/2 mu' Sigma^(-1) mu$，
#eqn("2.3.5", $ M_u (t) = (e^(-lambda + lambda/(1 - 2 t)))/(1 - 2 t)^(n/2) = sum_(k=0)^infinity (lambda^k e^(-lambda))/(k!) (1 - 2 t)^(-(n/2 + k)). $)
然而 $(1 - 2 t)^(-(n/2 + k))$ 是参数 $(alpha = n/2 + k, beta = 2)$ 的实标量 gamma 的 mgf，即自由度为 $n + 2 k$ 的实卡方 $chi_(n + 2 k)^2$ 的 mgf。因此逐项反演得非中心卡方密度 $g_(u, lambda)(u)$：
#eqn("2.3.6", $ g_(u, lambda)(u) = sum_(k=0)^infinity (lambda^k e^(-lambda))/(k!) (u^(n/2 + k - 1) e^(-u/2))/(2^(n/2 + k) Gamma(n/2 + k)), $)
#eqn("2.3.7", $ = (u^(n/2 - 1) e^(-u/2))/(2^(n/2) Gamma(n/2)) sum_(k=0)^infinity (lambda^k e^(-lambda))/(k!) (u^k)/((n/2)_k), $)
其中 $(n/2)_k$ 是 Pochhammer 符号
#eqn("2.3.8", $ (a)_k = a(a + 1) dots.c (a + k - 1), quad a != 0, quad (a)_0 = 1, $)
一般地，只要 gamma 函数有定义，对 $k = 1, 2, dots$ 有 $Gamma(alpha + k) = Gamma(alpha)(alpha)_k$。因此在 $(1 - 2 t) > 0$ 时，(2.3.6) 可看作卡方密度的加权和，权重服从 Poisson 分布，即 Poisson 混合；而 (2.3.7) 可看作自由度 $n$ 的卡方密度附加一个 Bessel 级数。一般 Bessel 级数形如
#eqn("2.3.9", $ {}_0 F_1 (; b; x) = sum_(k=0)^infinity (x^k)/((b)_k k!), quad b != 0, -1, -2, dots, $)
它对所有 $x$ 收敛。

#heading(level: 4, outlined: true, bookmarked: true)[2.3.1.1　均值与方差：实中心与非中心卡方]

实 $chi_nu^2$ 的 mgf 为 $(1 - 2 t)^(-nu/2)$，$1 - 2 t > 0$。因此
#ceq($ EE[chi_nu^2] = d/(d t)(1 - 2 t)^(-nu/2)|_(t=0) = -nu/2 (-2)(1 - 2 t)^(-nu/2 - 1)|_(t=0) = nu, $)
#ceq($ EE[chi_nu^2]^2 = d^2/(d t^2)(1 - 2 t)^(-nu/2)|_(t=0) = -nu/2 (-2)(-nu/2 - 1)(-2) = nu(nu + 2), $)
即
#eqn("2.3.10", $ EE[chi_nu^2] = nu quad "与" quad "Var"(chi_nu^2) = nu(nu + 2) - nu^2 = 2 nu. $)
实非中心 $chi_nu^2 (lambda)$ 的均值与方差可由 mgf 或密度导出。利用密度，
#ceq($ EE[chi_nu^2 (lambda)] = sum_(k=0)^infinity (lambda^k e^(-lambda))/(k!) integral_0^infinity u (u^(nu/2 + k - 1) e^(-u/2))/(2^(nu/2 + k) Gamma(nu/2 + k)) d u, $)
积分部分等于 $2(nu/2 + k) = nu + 2 k$。余下的求和可看作 Poisson 分布中 $nu + 2 k$ 的期望，即条件期望的期望：$EE[u] = EE[EE(u | k)]$。因此
#ceq($ EE[chi_nu^2 (lambda)] = nu + 2 sum_(k=0)^infinity k (lambda^k e^(-lambda))/(k!) = nu + 2 EE[k] = nu + 2 lambda. $)
此外，
#ceq($ EE[chi_nu^2 (lambda)]^2 = sum_(k=0)^infinity (lambda^k e^(-lambda))/(k!) integral_0^infinity u^2 (u^(nu/2 + k - 1))/(2^(nu/2 + k) Gamma(nu/2 + k)) e^(-u/2) d u, $)
积分部分为 $(nu/2 + k + 1)(nu/2 + k) 2^2 = (nu + 2 k + 2)(nu + 2 k) = nu^2 + 2 nu k + 2 nu(k + 1) + 4 k(k + 1)$。由于 Poisson 分布 $EE[k] = lambda$，$EE[k^2] = lambda^2 + lambda$，故
#ceq($ EE[chi_nu^2 (lambda)]^2 = nu^2 + 2 nu + 4 nu lambda + 4(lambda^2 + 2 lambda). $)
于是
#ceq($ "Var"(chi_nu^2 (lambda)) = nu^2 + 2 nu + 4 nu lambda + 4(lambda^2 + 2 lambda) - (nu + 2 lambda)^2 = 2 nu + 8 lambda. $)
总结为
#eqn("2.3.11", $ EE[chi_nu^2 (lambda)] = nu + 2 lambda quad "与" quad "Var"(chi_nu^2 (lambda)) = 2 nu + 8 lambda. $)

#exmp("2.3.3")[设 $x_1 ~ N_1 (-1, 2)$，$x_2 ~ N_1 (1, 3)$，$x_3 ~ N_1 (-2, 2)$ 独立分布，$u = x_1^2/2 + x_2^2/3 + x_3^2/2$。给出 $u$ 的密度、$EE[u]$ 与 $"Var"(u)$ 的显式表达式。]

#sol[
  $u$ 服从非中心卡方分布，非中心参数为
  #ceq($ lambda = 1/2 ((mu_1^2)/sigma_1^2 + (mu_2^2)/sigma_2^2 + (mu_3^2)/sigma_3^2) = 1/2 ((1)^2/2 + (1)^2/3 + (-2)^2/2) = 1/2 (1/2 + 1/3 + 2) = 17/12, $)
  自由度 $n = 3 = nu$。因此 $u ~ chi_3^2 (lambda)$，$lambda = 17/12$。于是 $EE[u] = nu + 2 lambda = 3 + 2(17/12) = 3 + 17/6 = 35/6$，$"Var"(u) = 2 nu + 8 lambda = 6 + 8(17/12) = 6 + 34/3 = 52/3$。密度为
  #ceq($ g(u) = (u^(n/2 - 1) e^(-u/2))/(2^(n/2) Gamma(n/2)) sum_(k=0)^infinity (lambda^k e^(-lambda))/(k!) (u^k)/((n/2)_k) = (u e^(-u/2))/sqrt(2 pi) sum_(k=0)^infinity ((17/12)^k e^(-17/12))/(k!) (u^k)/((3/2)_k), quad 0 <= u < infinity, $)
  其他处为零。
]

#heading(level: 3, outlined: true, bookmarked: true)[2.3a.1　复域中自由度为 $n$ 的非中心卡方]

设复标量变量 $tilde (x)_j ~ tilde(N)_1 (tilde(mu)_j, sigma_j^2)$，$j = 1, dots, n$，独立分布。前面已证明 $sum_(j=1)^n ((tilde (x)_j - tilde(mu)_j)/sigma_j)^*((tilde (x)_j - tilde(mu)_j)/sigma_j) ~ tilde(chi)_n^2$。令 $tilde(u) = sum_(j=1)^n tilde (x)_j^* tilde (x)_j/sigma_j^2$，则称 $tilde(u)$ 在复域中服从自由度为 $n$、非中心参数为 $lambda$ 的非中心卡方分布（标量 $tilde (x)_j^*$ 只是共轭）。由于 $tilde(u)$ 为实数，可给其 mgf 配实参数 $t$。仿照实情形，
#eqn("2.3a.2", $ M_(tilde(u))(t) = EE[e^(t tilde(u))] = (1 - t)^(-n) e^(-lambda + lambda/(1 - t)), quad 1 - t > 0, quad lambda = sum_(j=1)^n (tilde(mu)_j^* tilde(mu)_j)/sigma_j^2 = tilde(mu)^* Sigma^(-1) tilde(mu) $)
#ceq($ = sum_(k=0)^infinity (lambda^k e^(-lambda))/(k!) (1 - t)^(-(n + k)). $)
注意 $(1 - t)^(-(n + k))$ 对应复域中自由度为 $n + k$ 的卡方密度，其密度部分为
#ceq($ f_1 (u) = 1/(Gamma(n + k)) u^(n + k - 1) e^(-u) = 1/(Gamma(n)(n)_k) u^(n - 1) u^k e^(-u). $)
因此复域中自由度为 $n$ 的非中心卡方 $tilde(u) = tilde(chi)_n^2 (lambda)$ 的密度为
#eqn("2.3a.3", $ f_(u, lambda)(u) = (u^(n - 1) e^(-u))/(Gamma(n)) sum_(k=0)^infinity (lambda^k e^(-lambda))/(k!) (u^k)/((n)_k), $)
它可仿照实域非中心卡方的 (2.3.5)—(2.3.9) 用多种方式表示。

#exmp("2.3a.3")[设 $tilde (x)_1 ~ tilde(N)_1 (1 + i, 2)$，$tilde (x)_2 ~ tilde(N)_1 (2 + i, 4)$，$tilde (x)_3 ~ tilde(N)_1 (1 - i, 2)$ 是独立分布的复 Gaussian 单变量随机变量，且
#ceq($ tilde(u) = (tilde (x)_1^* tilde (x)_1)/sigma_1^2 + (tilde (x)_2^* tilde (x)_2)/sigma_2^2 + (tilde (x)_3^* tilde (x)_3)/sigma_3^2 = (tilde (x)_1^* tilde (x)_1)/2 + (tilde (x)_2^* tilde (x)_2)/4 + (tilde (x)_3^* tilde (x)_3)/2 $)
计算 $EE[tilde(u)]$ 与 $"Var"(tilde(u))$，并给出密度显式表示。]

#sol[
  本例中 $tilde(u)$ 服从非中心卡方分布，自由度 $nu = n = 3$，非中心参数
  #ceq($ lambda = (tilde(mu)_1^* tilde(mu)_1)/sigma_1^2 + (tilde(mu)_2^* tilde(mu)_2)/sigma_2^2 + (tilde(mu)_3^* tilde(mu)_3)/sigma_3^2 = ((1)^2+(1)^2)/2 + ((2)^2+(1)^2)/4 + ((1)^2+(-1)^2)/2 = 1 + 5/4 + 1 = 13/4. $)
  密度为
  #ceq($ g_1 (tilde(u)) = sum_(k=0)^infinity (lambda^k e^(-lambda))/(k!) (u^(n + k - 1) e^(-u))/(Gamma(n + k)) = (u^2 e^(-u))/2 sum_(k=0)^infinity ((13/4)^k e^(-13/4))/(k!) (u^k)/((3)_k), quad "(i)" $)
  其他处为零。由直接积分得 $EE[u] = n + lambda = 3 + 13/4 = 25/4$，$"Var"(u) = n + 2 lambda = 3 + 26/4 = 19/2$。具体地，$EE[tilde(chi)_n^2 (lambda)] = n + lambda$，$"Var"(tilde(chi)_n^2 (lambda)) = n + 2 lambda$。
]

#heading(level: 3, outlined: true, bookmarked: true)[习题 2.3]

#numlist((
  [设 $x_1, dots, x_n$ 是 iid 变量，共同密度为参数 $(alpha, beta)$ 的实 gamma 密度，或 mgf 为 $(1 - beta t)^(-alpha)$，$1 - beta t > 0$，$alpha > 0$，$beta > 0$。令 $u_1 = x_1 + dots.c + x_n$，$u_2 = 1/n (x_1 + dots.c + x_n)$，$u_3 = u_2 - alpha beta$，$u_4 = sqrt(n) u_3/(beta sqrt(alpha))$。计算 $u_1, u_2, u_3, u_4$ 的 mgf 及密度。证明它们对所有有限 $n$ 都是 gamma 密度（可以平移）。证明当 $n -> infinity$ 时 $u_4 -> N_1 (0, 1)$，即 $u_4$ 趋于实标准正态。],
  [设 $x_1, dots, x_n$ 是来自均值为 $mu$、方差 $sigma^2 < infinity$（$sigma > 0$）的实总体的容量为 $n$ 的简单随机样本。中心极限定理说，当 $n -> infinity$ 时 $sqrt(n)(overline(x) - mu)/sigma -> N_1 (0, 1)$，其中 $overline(x) = 1/n (x_1 + dots.c + x_n)$。对以下总体翻译这一结论：(1) 二项概率函数 $f_1  (x) = binom(n, x) p^x (1 - p)^(n - x)$，$x = 0, 1, dots, n$，$0 < p < 1$，其他处为零；(2) 负二项概率律 $f_2  (x) = binom(x - 1, k - 1) p^k (1 - p)^(x - k)$，$x = k, k + 1, dots$，$0 < p < 1$，其他处为零；(3) 几何概率律 $f_3  (x) = p (1 - p)^(x - 1)$，$x = 1, 2, dots$，$0 < p < 1$，其他处为零；(4) Poisson 概率律 $f_4  (x) = lambda^x/x! e^(-lambda)$，$x = 0, 1, dots$，$lambda > 0$，其他处为零。],
  [若总体为以下分布，重做习题 2.3.2：(1) $g_1  (x) = c_1 x^(gamma - 1) e^(-a x^delta)$，$x >= 0$，$delta > 0$，$a > 0$，$gamma > 0$，其他处为零；(2) 实 pathway 模型 $g_2  (x) = c_q x^gamma [1 - a(1 - q) x^delta]^(1/(1 - q))$，$a > 0$，$delta > 0$，$1 - a(1 - q) x^delta > 0$，$q < 1$、$q > 1$、$q -> 1$ 各情形，其他处为零。],
  [设 $x ~ N_1 (mu_1, sigma_1^2)$，$y ~ N_1 (mu_2, sigma_2^2)$ 为独立实 Gaussian，$x_1, dots, x_(n_1)$ 与 $y_1, dots, y_(n_2)$ 分别为来自 $x, y$ 的简单随机样本。令 $u_1 = sum_(j=1)^(n_1) (x_j - mu_1)^2$，$u_2 = sum_(j=1)^(n_2) (y_j - mu_2)^2$，$u_3 = 2 x_1 - 3 x_2 + y_1 - y_2 + 2 y_3$，$u_4 = (sum_(j=1)^(n_1) (x_j - mu_1)^2/sigma_1^2)/(sum_(j=1)^(n_2) (y_j - mu_2)^2/sigma_2^2)$，$u_5 = (sum_(j=1)^(n_1) (x_j - overline(x))^2/sigma_1^2)/(sum_(j=1)^(n_2) (y_j - overline(y))^2/sigma_2^2)$。计算 $u_1, u_2, u_3, u_4, u_5$ 的密度。],
  [在习题 2.3.4 中，若 $sigma_1^2 = sigma_2^2 = sigma^2$，计算 $u_3, u_4, u_5$ 的密度，以及 $u_6 = sum_(j=1)^(n_1) (x_j - overline(x))^2 + sum_(j=1)^(n_2) (y_j - overline(y))^2$ 在 (1) $n_1 != n_2$、(2) $n_1 = n_2$ 时的密度。],
  [对复情形非中心卡方（2.3a.2 后文讨论的 (2.3a.3)），计算均值与方差。],
  [复情形：从 mgf 出发推导非中心卡方密度，证明它与 (2.3a.3) 一致。],
  [给出复 Gaussian 情形线性型与线性型组独立性的详细证明。],
))

#heading(level: 2, outlined: true, bookmarked: true)[2.4　乘积与比值的分布及其与分数阶微积分的联系]

实标量随机变量的乘积与比值分布与许多主题有关，包括 Krätsel 积分与变换、核反应率理论中的反应率概率积分、逆 Gaussian 分布、分数阶微积分中的积分、Kobayashi 积分与 Bayes 结构。设 $x_1 > 0$、$x_2 > 0$ 是独立分布的实标量正随机变量，密度分别为 $f_1(x_1)$、$f_2(x_2)$。分别记乘积与比值为 $u_2 = x_1 x_2$、$u_1 = x_1/x_2$。先考虑乘积的密度。令 $u_2 = x_1 x_2$，$v = x_2$，则 $x_1 = u_2/v$，$x_2 = v$，$d x_1 ∧ d x_2 = 1/v d u_2 ∧ d v$。记 $u_2, v$ 的联合密度为 $g(u_2, v)$，$u_2$ 的边缘密度为 $g_2 (u_2)$，则
#eqn("2.4.1", $ g(u_2, v) = 1/v f_1(u_2/v) f_2"(v)", quad g_2 (u_2) = integral 1/v f_1(u_2/v) f_2"(v)" d v. $)
例如设 $f_1, f_2$ 为广义 gamma 密度
#ceq($ f_j (x_j) = (a_j^(gamma_j/delta_j))/(Gamma(gamma_j/delta_j)) x_j^(gamma_j - 1) e^(-a_j x_j^(delta_j)), quad a_j > 0, delta_j > 0, gamma_j > 0, x_j >= 0, j = 1, 2, $)
其他处为零。则
#eqn("2.4.2", $ g_2 (u_2) = c u_2^(gamma_1 - 1) integral_0^infinity v^(gamma_2 - gamma_1 - 1) e^(-a_2 v^delta_2 - a_1 (u_2/v)^delta_1) d v, quad c = product_(j=1)^2 (a_j^(gamma_j/delta_j))/(Gamma(gamma_j/delta_j)). $)
(2.4.2) 中的积分与若干主题有关。当 $delta_1 = delta_2 = 1$ 时，它是基本 Krätsel 积分与 Krätsel 变换（Mathai 与 Haubold (2020)）；当 $delta_2 = 1, delta_1 = 1/2$ 时，它是核反应率理论中的基本反应率概率积分（Mathai 与 Haubold (1988)）；当 $delta_1 = delta_2 = 1$ 时，(2.4.2) 的被积函数在适当 $gamma_2 - gamma_1 - 1$ 值下规范化后是逆 Gaussian 密度。还注意，若条件密度与边缘密度属于广义 gamma 族，(2.4.2) 与无条件密度的 Bayes 结构有关；当 $delta_2 = 1$ 时，积分是其余部分的 mgf（以 $a_2$ 为参数），即其余部分的 Laplace 变换。

现设 $f_1, f_2$ 不同。设 $f_1 (x_1)$ 是参数为 $(gamma + 1, alpha)$ 的实 1 型 beta 密度，$"Re"(alpha) > 0$，$"Re"(gamma) > -1$：
#ceq($ f_1 (x_1) = (Gamma(gamma + 1 + alpha))/(Gamma(gamma + 1) Gamma(alpha)) x_1^gamma (1 - x_1)^(alpha - 1), quad 0 <= x_1 <= 1, $)
其他处为零。设 $f_2 (x_2) = f(x_2)$，其中 $f$ 为任意密度。则 $u_2$ 的密度为
#eqn("2.4.3", $ g_2 (u_2) = c (u_2^gamma)/(Gamma(alpha)) integral_(v >= u_2 > 0) v^(-gamma - alpha)(v - u_2)^(alpha - 1) f"(v)" d v, quad c = (Gamma(gamma + 1 + alpha))/(Gamma(gamma + 1)) $)
#eqn("2.4.4", $ = c K_(2, u_2, gamma)^(-alpha) f, $)
其中 $K_(2, u_2, gamma)^(-alpha) f$ 是实标量情形中 $alpha$ 阶、参数 $gamma$ 的第二类 Erdélyi–Kober 分数阶积分。因此若 $f$ 为任意密度，则 $K_(2, u_2, gamma)^(-alpha) f$ 是 $Gamma(gamma + 1)/(Gamma(gamma + 1 + alpha)) g_2 (u_2)$，即独立实标量正随机变量乘积密度（其中一个为实 1 型 beta、另一个为任意密度）的常数倍。当 $f_1, f_2$ 为密度时，$g_2 (u_2)$ 具有结构
#ceq($ g_2 (u_2) = integral 1/v f_1(u_2/v) f_2"(v)" d v. quad "(i)" $)
无论 $f_1, f_2$ 是否为密度，结构 "(i)" 都称为乘积的 Mellin 卷积，因为取 $g_2$ 的 Mellin 变换（Mellin 参数 $s$）时，
#eqn("2.4.5", $ M_(g_2)(s) = M_(f_1)(s) M_(f_2)(s), $)
其中 $M_(g_2)(s) = integral_0^infinity u_2^(s - 1) g_2 (u_2) d u_2$，$M_(f_1)(s) = integral_0^infinity x_1^(s - 1) f_1(x_1) d x_1$，$M_(f_2)(s) = integral_0^infinity x_2^(s - 1) f_2(x_2) d x_2$（只要 Mellin 变换存在）。(2.4.5) 是乘积的 Mellin 卷积性质。在统计意义下，当 $f_1, f_2$ 为密度且 $x_1, x_2$ 独立分布时，
#eqn("2.4.6", $ EE[u_2^(s - 1)] = EE[x_1^(s - 1)] EE[x_2^(s - 1)] $)
（只要期望存在）。取 $f_1$ 含因子 $(1 - x_1)^(alpha - 1)/Gamma(alpha)$（$0 <= x_1 <= 1$，$"Re"(alpha) > 0$），可证明 "(i)" 的结构产生文献中实标量变量情形各种第二类 $alpha$ 阶分数阶积分，例如 Riemann–Liouville 分数阶积分、Weyl 分数阶积分等。乘积与比值分布和分数阶积分的联系由 Mathai (2013, 2014, 2015) 在 *Linear Algebra and its Applications* 上的一系列论文建立。

现在考虑比值密度。仍设 $x_1 > 0, x_2 > 0$ 是独立实标量随机变量，密度为 $f_1, f_2$。令 $u_1 = x_1/x_2$，$v = x_2$，则 $d x_1 ∧ d x_2 = -(v/u_1^2) d u_1 ∧ d v$。若取 $x_1 = v$，则雅可比只是 $v$ 而不是 $-v/u_1^2$，最终结构不同；但第一种变换是建立与第一类分数阶积分联系所必需的。若 $f_1, f_2$ 为前面描述的广义 gamma 密度，且取 $x_1 = v$，则 $u_1$ 的边缘密度为
#ceq($ g_1 (u_1) = c integral v v^(gamma_1 - 1)(u_1 v)^(gamma_2 - 1) e^(-a_1 v^delta_1 - a_2 (u_1 v)^delta_2) d v = c u_1^(gamma_2 - 1) integral_0^infinity v^(gamma_1 + gamma_2 - 1) e^(-a_1 v^delta_1 - a_2 (u_1 v)^delta_2) d v, quad (2.4.7) $)
#eqn("2.4.8", $ = (c/delta) Gamma((gamma_1 + gamma_2)/delta) u_1^(gamma_2 - 1) (a_1 + a_2 u_1^delta)^(-(gamma_1 + gamma_2)/delta), quad delta_1 = delta_2 = delta. $)
另一方面，若取 $x_2 = v$，则雅可比为 $-v/u_1^2$，当 $f_1, f_2$ 为 gamma 密度时，$u_1$ 的密度为
#ceq($ g_1 (u_1) = c integral (v/u_1^2) (v/u_1)^(gamma_1 - 1) v^(gamma_2 - 1) e^(-a_1 (v/u_1)^delta_1 - a_2 v^delta_2) d v = c u_1^(-gamma_1 - 1) integral_0^infinity v^(gamma_1 + gamma_2 - 1) e^(-a_2 v^delta_2 - a_1 (v/u_1)^delta_1) d v. $)
这是前面讨论的乘积密度的表示之一，也与 Krätsel 积分、反应率概率积分有关。

现设 $x_1$ 具有参数 $(gamma, alpha)$ 的 1 型 beta 密度：
#ceq($ f_1 (x_1) = (Gamma(gamma + alpha))/(Gamma(gamma) Gamma(alpha)) x_1^(gamma - 1)(1 - x_1)^(alpha - 1), quad 0 <= x_1 <= 1, quad gamma > 0, alpha > 0, $)
其他处为零。设 $f_2 (x_2) = f(x_2)$，其中 $f$ 为任意密度。令 $u_1 = x_1/x_2$，$x_2 = v$，则
#eqn("2.4.9", $ g_1 (u_1) = (Gamma(gamma + alpha))/(Gamma(gamma) Gamma(alpha)) u_1^(-gamma - alpha) integral_(v <= u_1) v^gamma (u_1 - v)^(alpha - 1) f"(v)" d v, quad $)
#eqn("2.4.10", $ = (Gamma(gamma + alpha))/(Gamma(gamma)) K_(1, u_1, gamma)^(-alpha) f, quad "Re"(alpha) > 0, $)
其中 $K_(1, u_1, gamma)^(-alpha) f$ 是 $alpha$ 阶、参数 $gamma$ 的第一类 Erdélyi–Kober 分数阶积分。若 $f_1, f_2$ 为密度，则该第一类 Erdélyi–Kober 分数阶积分是比值密度 $g_1 (u_1)$ 的常数倍。统计上，
#eqn("2.4.11", $ u_1 = x_2/x_1 => EE[u_1^(s - 1)] = EE[x_2^(s - 1)] EE[x_1^(-s + 1)] = EE[x_2^(s - 1)] EE[x_1^((2 - s) - 1)] => M_(g_1)(s) = M_(f_1)(2 - s) M_(f_2)(s), $)
这是比值的 Mellin 卷积。无论 $f_1, f_2$ 是否为密度，(2.4.11) 都视为比值的 Mellin 卷积；但当 $f_1, f_2$ 不是密度时不能给统计解释。例如令 $f_1 (x_1) = x_1^(-alpha)(1 - x_1)^(alpha - 1)/Gamma(alpha)$，$f_2 (x_2) = x_2^alpha f(x_2)$，其中 $f(x_2)$ 为任意函数，则比值的 Mellin 卷积为
#eqn("2.4.12", $ g_1 (u_1) = integral_(v <= u_1) (u_1 - v)^(alpha - 1)/(Gamma(alpha)) f"(v)" d v, quad "Re"(alpha) > 0. $)
若 $v$ 有下界，这是 $alpha$ 阶第一类 Riemann–Liouville 分数阶积分；若 $v$ 无下界，则为 $alpha$ 阶第一类 Weyl 分数阶积分。分数阶微积分导论见 Mathai 与 Haubold (2018)。$u_1, u_2$ 的密度通过不同函数 $f_1, f_2$ 与不同领域的各种问题相联系。

在复域的 $p times p$ 矩阵情形中，将假定矩阵为 Hermitian 正定。注意 $p = 1$ 时 Hermitian 正定就是实正变量；因此标量复情形不讨论比值与乘积，因为密度必须是实值函数。

#heading(level: 3, outlined: true, bookmarked: true)[习题 2.4]

#numlist((
  [推导 (1) 实非中心 $F$（分子卡方非中心、分母卡方中心）的密度；(2) 实双非中心 $F$（两个卡方均非中心，非中心参数分别为 $lambda_1, lambda_2$）的密度。],
  [设 $x_1, x_2$ 是参数分别为 $(alpha_1, beta)$ 与 $(alpha_2, beta)$（同一 $beta$）的独立实 gamma 随机变量。令 $u_1 = x_1/(x_1 + x_2)$，$u_2 = x_1/x_2$，$u_3 = x_1 + x_2$。计算 $u_1, u_2, u_3$ 的密度。提示：用变换 $x_1 = r cos^2 theta$，$x_2 = r sin^2 theta$。],
  [承习题 2.4.2，令 $u = x_1 x_2$，推导 $u$ 的密度。],
  [设 $x_j$ 具有参数 $(alpha_j, beta_j)$ 的实 1 型 beta 密度，$j = 1, 2$ 且独立。令 $u_1 = x_1 x_2$，$u_2 = x_1/x_2$。推导 $u_1, u_2$ 的密度，并说明这些密度化为更简单已知密度的条件。],
  [计算 (1) 第二类 Weyl 分数阶 $alpha$ 阶积分，若任意函数为 $f"(v)" = e^(-v)$；(2) 第一类 Riemann–Liouville 分数阶 $alpha$ 阶积分，若下限为 0 且任意函数为 $f"(v)" = v^delta$。],
  [在习题 2.4.2 中证明 (1) $u_1$ 与 $u_3$ 独立分布；(2) $u_2$ 与 $u_3$ 独立分布。],
  [在习题 2.4.2 中证明对任意 $h$，$EE[(x_1/(x_1 + x_2))^h] = (EE[x_1^h])/(EE[(x_1 + x_2)^h])$，并说明各阶矩存在的条件。〔注意一般地，即使 $y_1, y_2$ 独立，也未必有 $EE[(y_1/y_2)^h] = (EE[y_1^h])/(EE[y_2^h])$。〕],
  [把习题 2.4.1 的结果推广到复域（取复域中的卡方变量）。],
  [把习题 2.4.2 的结果推广到复域（取复域中的卡方变量代替 gamma 变量）。],
))
