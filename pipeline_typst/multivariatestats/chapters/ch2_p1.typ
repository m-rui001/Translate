#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 2, outlined: true, bookmarked: true)[2.1　引言]

假定读者已充分接触过概率论、数理统计、微积分与线性代数的基本概念。本章回顾单变量 Gaussian（正态）分布及相关分布的基本概念。先讨论单变量 Gaussian 密度。采用如下记号：实标量数学变量或随机变量用小写字母（如 $x, y, z$）表示，向量或矩阵变量的数学变量或随机变量用大写字母（如 $X, Y, Z, dots$）表示。统计学家通常同时使用 $X$ 与 $x$ 的双重记号，并称 $x$ 是 $X$ 的实现；由于 $x$ 可以变化，它在数学意义上是变量。把数学变量与随机变量同样看待将简化记号，并可能减少混淆。复变量加波浪号表示，如 $tilde (x), tilde(y), tilde(X), tilde(Y)$。常标量与常矩阵不加波浪号，除非强调该常矩阵在复域中；此时也对常数使用波浪号。常矩阵记为 $A, B, C, dots$。编号先标明章再标明节：例如式 (2.1.9) 是本章 2.1 节的第九个方程；子节内的局部编号用 $"(i)"$、$"(ii)"$ 等表示。

设 $x_1$ 是参数为 $mu_1$ 与 $sigma_1^2$ 的实单变量 Gaussian（正态）随机变量，记作 $x_1 ~ N_1 (mu_1, sigma_1^2)$，相应密度为
#ceq($ f(x_1) = 1/(sqrt(2 pi) sigma_1) e^(-1/(2 sigma_1^2) (x_1 - mu_1)^2), quad -infinity < x_1 < infinity, -infinity < mu_1 < infinity, sigma_1 > 0. $)
这里 $N_1 (dot)$ 的下标 1 表示单变量情形。附带说明，密度是 $x$ 的实值标量函数，满足对所有 $x$ 有 $f (x) >= 0$ 且 $integral f (x) d x = 1$。以 $t_1$ 为参数的该 Gaussian 随机变量的矩母函数（mgf）由如下期望给出（$EE[dot]$ 表示期望值）：
#eqn("2.1.1", $ EE[e^(t_1 x_1)] = integral_(-infinity)^infinity e^(t_1 x_1) f(x_1) d x_1 = e^(t_1 mu_1 + 1/2 t_1^2 sigma_1^2). $)

#heading(level: 3, outlined: true, bookmarked: true)[2.1a　复标量 Gaussian 变量]

令 $tilde (x) = x_1 + i x_2$，$i = sqrt(-1)$，$x_1, x_2$ 为实标量变量，且 $EE[x_1] = mu_1$，$EE[x_2] = mu_2$，$"Var"(x_1) = sigma_1^2$，$"Var"(x_2) = sigma_2^2$，$"Cov"(x_1, x_2) = sigma_(1 2)$。按定义，复随机变量 $tilde (x)$ 的方差定义为
#ceq($ "Var"(tilde (x)) = EE[(tilde (x) - EE(tilde (x)))(tilde (x) - EE(tilde (x)))^*] $)
其中 $*$ 一般表示共轭转置；本例中 $tilde (x)$ 为标量，故只表示共轭。由于 $tilde (x) - EE(tilde (x)) = (x_1 - mu_1) + i (x_2 - mu_2)$，其共轭为 $(x_1 - mu_1) - i (x_2 - mu_2)$，于是
#ceq($ "Var"(tilde (x)) = EE[(x_1 - mu_1)^2 + (x_2 - mu_2)^2] = sigma_1^2 + sigma_2^2 equiv sigma^2. quad "(i)" $)
注意标量情形中不出现 $"Cov"(x_1, x_2)$；向量/矩阵情形中会出现协方差，将在后面各章说明。复 Gaussian 密度为
#ceq($ f(tilde (x)) = 1/(pi sigma^2) e^(-1/sigma^2 (tilde (x) - tilde(mu))^*(tilde (x) - tilde(mu))), quad "(ii)" $)
其中 $tilde (x) = x_1 + i x_2$，$tilde(mu) = mu_1 + i mu_2$，$-infinity < x_j, mu_j < infinity$，$sigma^2 > 0$，$j = 1, 2$。记作 $tilde (x) ~ tilde(N)_1 (tilde(mu), sigma^2)$。可以证明 "(ii)" 中出现的两个参数就是 $tilde (x)$ 的均值与方差。下面说明 "(ii)" 的密度等价于一个实二元 Gaussian 密度，其 $sigma_1^2 = sigma_2^2 = sigma^2/2$ 且相关系数为零。在实二元正态密度中，指数部分为
#ceq($ -1/2 [x_1 - mu_1, x_2 - mu_2] Sigma^(-1) mat(x_1 - mu_1; x_2 - mu_2), quad Sigma = mat(sigma^2/2, 0; 0, sigma^2/2) $)
#ceq($ = -1/(2) 2/sigma^2 [(x_1 - mu_1)^2 + (x_2 - mu_2)^2] = -1/sigma^2 (tilde (x) - tilde(mu))^*(tilde (x) - tilde(mu)), $)
与复情形的指数一致。再考察实二元情形的常数部分：
#ceq($ (2 pi)^1 |Sigma|^(1/2) = (2 pi) (sigma^2/2) = pi sigma^2, $)
也与复 Gaussian 一致。因此复标量 Gaussian 等价于上述参数的实二元 Gaussian。

考虑复 Gaussian 标量情形的 mgf。令 $tilde(t) = t_1 + i t_2$，$i = sqrt(-1)$，$t_1, t_2$ 为实参数，则 $tilde(t)^* = overline(tilde(t)) = t_1 - i t_2$ 是 $tilde(t)$ 的共轭。于是 $tilde(t)^* tilde (x) = t_1 x_1 + t_2 x_2 + i(t_1 x_2 - t_2 x_1)$。注意 $t_1 x_1 + t_2 x_2$ 已包含必要数目的参数（即 2 个），因此为与实二元情形 mgf 定义一致，不应计入虚部；故应把 mgf 定义为 $EE[e^((tilde(t)^* tilde (x)))]$，其中 $(dot)$ 表示实部。相应地，
#ceq($ M_(tilde (x)) (tilde(t)) = EE[e^((tilde(t)^* tilde (x)))] = 1/(pi sigma^2) integral_(tilde (x)) e^((tilde(t)^* tilde (x)) - 1/sigma^2 (tilde (x) - tilde(mu))^*(tilde (x) - tilde(mu))) d tilde (x) $)
#ceq($ = (e^((tilde(t)^* tilde(mu))))/(pi sigma^2) integral_(tilde (x)) e^((tilde(t)^*(tilde (x) - tilde(mu))) - 1/sigma^2 (tilde (x) - tilde(mu))^*(tilde (x) - tilde(mu))) d tilde (x). $)
化简指数：
#ceq($ (tilde(t)^*(tilde (x) - tilde(mu))) - 1/sigma^2 (tilde (x) - tilde(mu))^*(tilde (x) - tilde(mu)) $)
#ceq($ = -{1/sigma^2 (x_1 - mu_1)^2 + 1/sigma^2 (x_2 - mu_2)^2 - t_1 (x_1 - mu_1) - t_2 (x_2 - mu_2)} $)
#ceq($ = sigma^2/4 (t_1^2 + t_2^2) - {(y_1 - (sigma t_1)/2)^2 + (y_2 - (sigma t_2)/2)^2} $)
其中 $y_1 = (x_1 - mu_1)/sigma$，$y_2 = (x_2 - mu_2)/sigma$，$d y_j = (1/sigma) d x_j$，$j = 1, 2$。而
#ceq($ 1/(sqrt(pi)) integral_(-infinity)^infinity e^(-(y_j - (sigma t_j)/2)^2) d y_j = 1, quad j = 1, 2. $)
因此
#eqn("2.1a.1", $ M_(tilde (x)) (tilde(t)) = e^((tilde(t)^* tilde(mu)) + sigma^2/4 tilde(t)^* tilde(t)) = e^(t_1 mu_1 + t_2 mu_2 + sigma^2/4 (t_1^2 + t_2^2)), $)
这正是等价实二元 Gaussian 分布的 mgf。

#note("2.1.1")[统计密度总是所涉及变量（无论标量、向量还是矩阵变量，无论实域还是复域）的实值标量函数。]

#heading(level: 3, outlined: true, bookmarked: true)[2.1.1　实域中 Gaussian 变量的线性函数]

若 $x_1, dots, x_k$ 是统计独立的实标量 Gaussian 变量，参数为 $(mu_j, sigma_j^2)$，$j = 1, dots, k$，$a_1, dots, a_k$ 为实标量常数，则线性函数 $u = a_1 x_1 + dots.c + a_k x_k$ 的 mgf 为
#ceq($ M_u (t) = EE[e^(t u)] = EE[e^(t a_1 x_1 + dots.c + t a_k x_k)] = M_(x_1) (a_1 t) dots.c M_(x_k) (a_k t) quad ("因" M_(a x) (t) = M_x (a t)) $)
#ceq($ = e^(t a_1 mu_1 + dots.c + t a_k mu_k + 1/2 t^2 (a_1^2 sigma_1^2 + dots.c + a_k^2 sigma_k^2)) = e^(t (sum_(j=1)^k a_j mu_j) + 1/2 t^2 (sum_(j=1)^k a_j^2 sigma_j^2)), $)
这是参数为 $(sum_(j=1)^k a_j mu_j, sum_(j=1)^k a_j^2 sigma_j^2)$ 的实正态随机变量的 mgf。因此有如下结果。

#thm("2.1.1")[设实标量随机变量 $x_j$ 服从实单变量正态（Gaussian）分布，即 $x_j ~ N_1 (mu_j, sigma_j^2)$，$j = 1, dots, k$，且 $x_1, dots, x_k$ 统计独立。则任何线性函数 $u = a_1 x_1 + dots.c + a_k x_k$（其中 $a_1, dots, a_k$ 为实常数）服从实正态分布，其均值为 $sum_(j=1)^k a_j mu_j$，方差为 $sum_(j=1)^k a_j^2 sigma_j^2$，即 $u ~ N_1 (sum_(j=1)^k a_j mu_j, sum_(j=1)^k a_j^2 sigma_j^2)$。]

向量/矩阵记号可将此结果表达得更方便。令
#ceq($ L = mat(a_1; dots.v; a_k), quad mu = mat(mu_1; dots.v; mu_k), quad X = mat(x_1; dots.v; x_k), quad Sigma = mat(sigma_1^2, 0, dots.c, 0; 0, sigma_2^2, dots.c, 0; dots.v, dots.v, dots.down, dots.v; 0, 0, dots.c, sigma_k^2). $)
用撇表示转置，则 $u = L' X = X' L$，$EE(u) = L' mu = mu' L$，且
#ceq($ "Var"(u) = EE[(u - EE(u))(u - EE(u))'] = L' EE[(X - EE(X))(X - EE(X))'] L = L' "Cov"(X) L = L' Sigma L, $)
此情形中 $Sigma$ 为对角矩阵 $"diag"(sigma_1^2, dots, sigma_k^2)$。若 $x_1, dots, x_k$ 是来自 $x_1$（即由 $x_1$ 的密度所指定的正态总体）的简单随机样本，等价地，若 $x_1, dots, x_k$ 是独立同分布（iid）且共同分布为 $x_1$ 的分布的随机变量，则 $EE(u) = mu_1 L' J = mu_1 J' L$，$"Var"(u) = sigma_1^2 L' L$，其中 $u$ 是定理 2.1.1 中定义的线性函数，$J' = (1, 1, dots, 1)$ 是全 1 向量。

#exmp("2.1.1")[设 $x_1 ~ N_1 (-1, 1)$ 与 $x_2 ~ N_1 (2, 2)$ 是独立分布的实正态变量。求线性函数 $u = 5 x_1 - 2 x_2 + 7$ 的密度。]

#sol[
  由于 $u$ 是独立实标量正态变量的线性函数，它服从实标量正态分布，参数为
  #ceq($ EE(u) = 5 EE(x_1) - 2 EE(x_2) + 7 = 5(-1) - 2(2) + 7 = -2, $)
  #ceq($ "Var"(u) = 25 "Var"(x_1) + 4 "Var"(x_2) + 0 = 25(1) + 4(2) = 33, $)
  协方差为零，因为 $x_1$ 与 $x_2$ 独立。因此 $u ~ N_1 (-2, 33)$。
]

#heading(level: 4, outlined: true, bookmarked: true)[2.1a.1　复域中的线性函数]

也可考察独立复 Gaussian 变量的线性函数的分布。设 $a$ 为常数，$tilde (x)$ 为复随机变量，$a$ 可为实数或复数。由复域方差定义，
#ceq($ "Var"(a tilde (x)) = EE[(a tilde (x) - EE(a tilde (x)))(a tilde (x) - EE(a tilde (x)))^*] = a EE[(tilde (x) - EE(tilde (x)))(tilde (x) - EE(tilde (x)))^*] a^* $)
#ceq($ = a "Var"(tilde (x)) a^* = a a^* "Var"(tilde (x)) = |a|^2 "Var"(tilde (x)) = |a|^2 sigma^2 $)
其中 $tilde (x)$ 的方差为 $sigma^2$，$|a|$ 表示 $a$ 的绝对值。又 $EE[a tilde (x)] = a EE[tilde (x)] = a tilde(mu)$。于是得到定理 2.1.1 的伴随结果。

#thm("2.1a.1")[设 $tilde (x)_1, dots, tilde (x)_k$ 是独立分布的标量复 Gaussian 变量，$tilde (x)_j ~ tilde(N)_1 (tilde(mu)_j, sigma_j^2)$，$j = 1, dots, k$。设 $a_1, dots, a_k$ 为实数或复数，$tilde(u) = a_1 tilde (x)_1 + dots.c + a_k tilde (x)_k$ 为线性函数。则 $tilde(u)$ 服从单变量复 Gaussian 分布：$tilde(u) ~ tilde(N)_1 (sum_(j=1)^k a_j tilde(mu)_j, sum_(j=1)^k |a_j|^2 "Var"(tilde (x)_j))$。]

#exmp("2.1a.1")[设 $tilde (x)_1, tilde (x)_2, tilde (x)_3$ 是独立分布的复 Gaussian 单变量随机变量，期望分别为 $tilde(mu)_1 = -1 + 2i$，$tilde(mu)_2 = i$，$tilde(mu)_3 = -1 - i$。令 $tilde (x)_j = x_(1 j) + i x_(2 j)$，$j = 1, 2, 3$，且 $["Var"(x_(1 j)), "Var"(x_(2 j))] = [(1, 1), (1, 2), (2, 3)]$。令 $a_1 = 1 + i$，$a_2 = 2 - 3i$，$a_3 = 2 + i$，$a_4 = 3 + 2i$。求线性函数 $tilde(u) = a_1 tilde (x)_1 + a_2 tilde (x)_2 + a_3 tilde (x)_3 + a_4$ 的密度。]

#sol[
  #ceq($ EE(tilde(u)) = (1 + i)(-1 + 2i) + (2 - 3i)"(i)" + (2 + i)(-1 - i) + (3 + 2i) $)
  #ceq($ = (-3 + i) + (3 + 2i) + (-1 - 3i) + (3 + 2i) = 2 + 2i. $)
  又 $"Var"(tilde(u)) = |a_1|^2 "Var"(tilde (x)_1) + |a_2|^2 "Var"(tilde (x)_2) + |a_3|^2 "Var"(tilde (x)_3)$，协方差为零。注意 $tilde (x)_1 = x_(1 1) + i x_(2 1)$，例如
  #ceq($ "Var"(tilde (x)_1) = EE[((x_(1 1) - EE(x_(1 1))) + i(x_(2 1) - EE(x_(2 1))))((x_(1 1) - EE(x_(1 1))) - i(x_(2 1) - EE(x_(2 1))))] $)
  #ceq($ = "Var"(x_(1 1)) + "Var"(x_(2 1)) = 1 + 1 = 2. $)
  类似地 $"Var"(tilde (x)_2) = 3$，$"Var"(tilde (x)_3) = 5$。又 $|a_1|^2 = 2$，$|a_2|^2 = 13$，$|a_3|^2 = 5$。故 $"Var"(tilde(u)) = 2(2) + 13(3) + 5(5) = 68$。因此 $tilde(u) ~ tilde(N)_1 (2 + 2i, 68)$。注意常数 $a_4$ 只影响均值；若 $tilde(u)$ 中没有 $a_4$，则其均值将是实数 $-1$。
]

#heading(level: 3, outlined: true, bookmarked: true)[2.1.2　实域中的卡方分布]

设 $x_1$ 服从实标准正态分布 $x_1 ~ N_1 (0, 1)$，均值为零、方差为 1。则 $x_1^2$ 的密度是什么？设 $x_1$ 的分布函数为 $F_(x_1) (t) = P r{x_1 <= t}$，$y_1 = x_1^2$ 的分布函数为 $F_(y_1) (t) = P r{y_1 <= t}$。由于 $y_1 > 0$，$t$ 必须为正，于是
#ceq($ F_(y_1) (t) = P r{x_1^2 <= t} = P r{|x_1| <= sqrt(t)} = P r{-sqrt(t) <= x_1 <= sqrt(t)} $)
#ceq($ = P r{x_1 <= sqrt(t)} - P r{x_1 <= -sqrt(t)} = F_(x_1) (sqrt(t)) - F_(x_1) (-sqrt(t)). quad "(i)" $)
记 $y_1$ 的密度为 $g(y_1)$，则在 $y_1 = t$ 处的密度由 $F_(y_1) (t)$ 对 $t$ 求导得到。特别地，标准正态密度可由 $F_(x_1) (sqrt(t))$ 对 $t$ 求导得到。因此对 "(i)" 各项关于 $t$ 求导，得
#ceq($ g(t)|_(t = y_1) = d/(d t)[F_(x_1) (sqrt(t)) - F_(x_1)(-sqrt(t))]|_(t = y_1) $)
#ceq($ = 1/(2) y_1^(-1/2) e^(-1/2 y_1) = (1/(2^(1/2) Gamma(1/2))) y_1^(-1/2) e^(-1/2 y_1), quad 0 <= y_1 < infinity, quad Gamma(1/2) = sqrt(pi). quad "(ii)" $)
因此 $y_1 = x_1^2$ 的密度是参数 $alpha = 1/2$、$beta = 2$ 的实两参数 gamma 分布，即自由度为 1 的实卡方分布。参数为 $(alpha, beta)$ 的两参数实 gamma 密度为
#eqn("2.1.2", $ f_1 (y_1) = 1/(beta^alpha Gamma(alpha)) y_1^(alpha - 1) e^(-y_1/beta), quad 0 <= y_1 < infinity, alpha > 0, beta > 0, $)
其他地方 $f_1 (y_1) = 0$。取 $alpha = n/2$、$beta = 2$，得自由度为 $n$ 的实卡方密度。于是有如下结果。

#thm("2.1.2")[实标量标准正态随机变量的平方是自由度为 1 的实卡方变量。自由度为 $n$ 的实卡方密度由 (2.1.2) 给出，其中 $alpha = n/2$、$beta = 2$。]

自由度为 $m$ 的实标量卡方随机变量记作 $chi_m^2$。由 (2.1.2) 计算 mgf 可知，实标量 gamma 随机变量 $y$ 的 mgf 为 $M_y (t) = (1 - beta t)^(-alpha)$，$1 - beta t > 0$。因此自由度为 $m$ 的实卡方变量有 mgf $M_(chi_m^2) (t) = (1 - 2 t)^(-m/2)$，$1 - 2 t > 0$。条件 $1 - beta t > 0$ 是计算实 gamma 变量 mgf 的积分收敛所必需的。若 $y_j ~ chi_(m_j)^2$，$j = 1, dots, k$，且 $y_1, dots, y_k$ 独立分布，则和 $y = y_1 + dots.c + y_k ~ chi_(m_1 + dots.c + m_k)^2$，mgf 为 $(1 - 2 t)^(-(m_1 + dots.c + m_k)/2)$，$1 - 2 t > 0$。

#exmp("2.1.2")[设 $x_1 ~ N_1 (-1, 4)$、$x_2 ~ N_1 (2, 2)$ 独立分布。令 $u = x_1^2 + 2 x_2^2 + 2 x_1 - 8 x_2 + 5$。求 $u$ 的密度。]

#sol[
  #ceq($ u = x_1^2 + 2 x_2^2 + 2 x_1 - 8 x_2 + 5 = (x_1 + 1)^2 + 2(x_2 - 2)^2 - 4 = 4 ((x_1 + 1)^2/4 + (x_2 - 2)^2/2) - 4. $)
  由于 $x_1 ~ N_1 (-1, 4)$ 与 $x_2 ~ N_1 (2, 2)$ 独立，$(x_1 + 1)^2/4 ~ chi_1^2$ 与 $(x_2 - 2)^2/2 ~ chi_1^2$ 也独立，故其和为实 $chi_2^2$ 随机变量。于是 $u = 4 y - 4$，其中 $y = chi_2^2$。$y$ 的密度为
  #ceq($ f_y (y) = 1/2 e^(-y/2), quad 0 <= y < infinity, $)
  其他处为零。则 $z = 4 y$ 的密度为 $f_z (z) = 1/8 e^(-z/8)$，$0 <= z < infinity$，其他处为零。由于 $u = z - 4$，其密度为
  #ceq($ f_u (u) = 1/8 e^(-(u + 4)/8), quad -4 <= u < infinity, $)
  其他处为零。
]

#heading(level: 3, outlined: true, bookmarked: true)[2.1a.2　复域中的卡方分布]

考察标量标准复正态变量 $tilde(z)_1$ 的 $tilde(z)_1^* tilde(z)_1$ 的分布。$tilde(z)_1$ 的密度为
#ceq($ f_(tilde(z)_1) (tilde(z)_1) = 1/pi e^(-tilde(z)_1^* tilde(z)_1), quad tilde(z)_1 = z_11 + i z_12, -infinity < z_(1 j) < infinity, j = 1, 2. $)
令 $tilde(u)_1 = tilde(z)_1^* tilde(z)_1$。注意 $tilde(z)_1^* tilde(z)_1$ 为实数，因此可给 mgf 指定实参数 $t$。标量复情形中 $tilde(z)_1^* tilde(z)_1$ 对应于实情形中 $z^2$，其中 $z ~ N_1 (0, 1)$。于是 $tilde(u)_1$ 的 mgf 为
#ceq($ M_(tilde(u)_1) (t) = EE[e^((t tilde(u)_1))] = 1/pi integral_(tilde(z)_1) e^(-[(1 - t) tilde(z)_1^* tilde(z)_1]) d tilde(z)_1. $)
由于 $tilde(z)_1 = z_11 + i z_12$，$i = sqrt(-1)$，$z_11, z_12$ 为实数，有 $tilde(z)_1^* tilde(z)_1 = z_11^2 + z_12^2$。因此上述积分给出 $(1 - t)^(-1/2)(1 - t)^(-1/2) = (1 - t)^(-1)$，$1 - t > 0$，这是参数 $alpha = 1$、$beta = 1$ 的实标量 gamma 变量的 mgf。

设 $tilde(z)_j ~ tilde(N)_1 (tilde(mu)_j, sigma^2)$，$j = 1, dots, k$，为独立分布的标量复正态随机变量。令
#ceq($ tilde(u) = sum_(j=1)^k ((tilde(z)_j - tilde(mu)_j)/sigma_j)^* ((tilde(z)_j - tilde(mu)_j)/sigma_j) $)
则 $tilde(u)$ 服从参数 $alpha = k$、$beta = 1$ 的实标量 gamma 分布，其密度为
#eqn("2.1a.2", $ f_(tilde(u)) (u) = 1/(Gamma(k)) u^(k - 1) e^(-u), quad 0 <= u < infinity, k = 1, 2, dots., $)
$tilde(u)$ 称为复域中自由度为 $k$ 的标量卡方变量，记作 $tilde(u) ~ tilde(chi)_k^2$。于是有如下结果。

#thm("2.1a.2")[设 $tilde(z)_j ~ tilde(N)_1 (tilde(mu)_j, sigma_j^2)$，$j = 1, dots, k$，独立分布，且
#ceq($ tilde(u) = sum_(j=1)^k ((tilde(z)_j - tilde(mu)_j)/sigma_j)^* ((tilde(z)_j - tilde(mu)_j)/sigma_j). $)
则称 $tilde(u)$ 为复域中自由度为 $k$ 的标量卡方变量，其密度 (2.1a.2) 是参数 $alpha = k$、$beta = 1$ 的实标量 gamma 随机变量的密度。]

#exmp("2.1a.2")[设 $tilde (x)_1 ~ tilde(N)_1 (i, 2)$、$tilde (x)_2 ~ tilde(N)_1 (1 - i, 1)$ 是独立分布的复 Gaussian 单变量随机变量。令 $tilde(u) = tilde (x)_1^* tilde (x)_1 + 2 tilde (x)_2^* tilde (x)_2 - 2 tilde (x)_2^* - 2 tilde (x)_2 + i(tilde (x)_1 + 2 tilde (x)_2^*) - i(tilde (x)_1^* + 2 tilde (x)_2) + 5$。求 $tilde(u)$ 的密度。]

#sol[
  结合 $tilde (x)_1$ 与 $tilde (x)_2$ 密度中的参数化简 $tilde(u)$。由 $tilde (x)_1$ 的密度，$(tilde (x)_1 - i)^*(tilde (x)_1 - i) ~ tilde(chi)_1^2$，其中
  #ceq($ (tilde (x)_1 - i)^*(tilde (x)_1 - i) = tilde (x)_1^* tilde (x)_1 + i tilde (x)_1 - i tilde (x)_1^* + 1. quad "(i)" $)
  从 $tilde(u)$ 中扣除 "(i)" 各项后，余下
  #ceq($ 2 tilde (x)_2^* tilde (x)_2 - 2 tilde (x)_2^* - 2 tilde (x)_2 + 2i tilde (x)_2^* - 2i tilde (x)_2 + 4 = 2[(tilde (x)_2 - 1)^*(tilde (x)_2 - 1) - i tilde (x)_2 + i tilde (x)_2^* + 1] = 2[(tilde (x)_2 - 1 + i)^*(tilde (x)_2 - 1 + i)]. $)
  因此
  #ceq($ tilde(u) = 2[((tilde (x)_1 - i)^*(tilde (x)_1 - i))/2 + (tilde (x)_2 - 1 + i)^*(tilde (x)_2 - 1 + i)] = 2[tilde(chi)_1^2 + tilde(chi)_1^2] = 2 tilde(chi)_2^2 $)
  其中 $tilde(chi)_2^2$ 是复域中 2 阶标量卡方变量，等价于参数 $(alpha = 2, beta = 1)$ 的实标量 gamma 变量。令 $y = tilde(chi)_2^2$，其密度为 $f_y (y) = y e^(-y)$，$0 <= y < infinity$，其他处为零。则 $u = 2 y$ 的密度为
  #ceq($ f_u (u) = u/2 e^(-u/2), quad 0 <= u < infinity, $)
  其他处为零，即参数 $(alpha = 2, beta = 2)$ 的实标量 gamma 密度。
]

#heading(level: 3, outlined: true, bookmarked: true)[2.1.3　实域中的 2 型 beta 分布与 $F$ 分布]

两个独立实标量卡方随机变量之比的分布是什么？设 $y_1 ~ chi_m^2$、$y_2 ~ chi_n^2$ 分别是自由度为 $m$ 和 $n$ 的实卡方随机变量，且独立。求 $u = y_1/y_2$ 的密度。令 $v = y_2$，考虑 $(y_1, y_2)$ 到 $(u, v)$ 的变换。注意
#ceq($ (partial u)/(partial y_1) = 1/v, quad (partial u)/(partial y_2) = -y_1/v^2, quad (partial v)/(partial y_1) = 0, quad (partial v)/(partial y_2) = 1, $)
故
#ceq($ d u ∧ d v = abs(mat(1/v, -y_1/v^2; 0, 1)) d y_1 ∧ d y_2 = 1/v d y_1 ∧ d y_2 => d y_1 ∧ d y_2 = v d u ∧ d v. $)
$y_1$ 与 $y_2$ 的联合密度为
#ceq($ f_(12) (y_1, y_2) = 1/(2^((m+n)/2) Gamma(m/2) Gamma(n/2)) y_1^(m/2 - 1) y_2^(n/2 - 1) e^(-(y_1 + y_2)/2), $)
$0 <= y_1, y_2 < infinity$，$m, n = 1, 2, dots$，其他处为零。记 $u, v$ 的联合密度为 $g_(12) (u, v)$，$u$ 的边缘密度为 $g_1 (u)$。则
#ceq($ g_(12) (u, v) = c v (u v)^(m/2 - 1) v^(n/2 - 1) e^(-1/2 (u v + v)), quad c = 1/(2^((m+n)/2) Gamma(m/2) Gamma(n/2)), $)
#ceq($ g_1 (u) = c u^(m/2 - 1) integral_0^infinity v^((m+n)/2 - 1) e^(-v(1+u)/2) d v = (Gamma((m+n)/2))/(Gamma(m/2) Gamma(n/2)) u^(m/2 - 1) (1 + u)^(-(m+n)/2) $)
#eqn("2.1.3", $ quad 0 <= u < infinity, m, n = 1, 2, dots, $)
其他处为零。注意 $g_1 (u)$ 是 2 型实标量 beta 密度。于是有如下结果。

#thm("2.1.3")[设实标量 $y_1 ~ chi_m^2$ 与 $y_2 ~ chi_n^2$ 独立分布，则比值 $u = y_1/y_2$ 是参数为 $m/2$ 与 $n/2$ 的 2 型实标量 beta 随机变量，$m, n = 1, 2, dots$，其密度由 (2.1.3) 给出。]

这一结果对一般实标量 gamma 随机变量 $x_1 > 0$、$x_2 > 0$（参数分别为 $(alpha_1, beta)$ 与 $(alpha_2, beta)$，$beta$ 为公共尺度参数，且独立）也成立；此时 $u = x_1/x_2$ 是参数为 $alpha_1$ 与 $alpha_2$ 的 2 型 beta 变量。

若把定理 2.1.3 中的 $u$ 换成 $F = F_(m,n) = (chi_m^2/m)/(chi_n^2/n) = n/m u$，则称 $F$ 为自由度为 $m$ 与 $n$ 的 $F$ 随机变量，其中自由度分别指分子与分母中独立卡方随机变量的自由度。记 $F$ 的密度为 $f_F (F)$。

#thm("2.1.4")[设 $F = F_(m,n) = (chi_m^2/m)/(chi_n^2/n)$，其中两个实标量卡方变量独立分布，则实标量 $F$ 密度为
#eqn("2.1.4", $ f_F (F) = (Gamma((m+n)/2))/(Gamma(m/2) Gamma(n/2)) (m/n)^(m/2) F^(m/2 - 1)/(1 + (m/n) F)^((m+n)/2), quad 0 <= F < infinity, $) 其中 $m, n = 1, 2, dots$，其他处 $f_F (F) = 0$。]

#exmp("2.1.3")[设 $x_1$ 与 $x_2$ 是独立分布的实标量 gamma 随机变量，参数分别为 $(alpha_1, beta)$ 与 $(alpha_2, beta)$，$beta$ 为公共参数，密度如 (2.1.2) 所指定。令 $u_1 = x_1/(x_1 + x_2)$，$u_2 = x_1/x_2$，$u_3 = x_1 + x_2$。证明：(1) $u_3$ 具有 (2.1.2) 给出、参数为 $(alpha_1 + alpha_2, beta)$ 的实标量 gamma 密度；(2) $u_1$ 与 $u_3$ 以及 $u_2$ 与 $u_3$ 独立分布；(3) $u_2$ 是参数为 $(alpha_1, alpha_2)$ 的实标量 2 型 beta，其密度由 (2.1.3) 指定；(4) $u_1$ 具有如下实标量 1 型 beta 密度：
#eqn("2.1.5", $ f_1 (u_1) = (Gamma(alpha_1 + alpha_2))/(Gamma(alpha_1) Gamma(alpha_2)) u_1^(alpha_1 - 1) (1 - u_1)^(alpha_2 - 1), quad 0 <= u_1 <= 1, $) 其中 $"Re"(alpha_1) > 0$，$"Re"(alpha_2) > 0$，其他处为零。〔统计密度中的参数通常为实数；但由于积分对复参数也存在，这里的条件按复参数的实部给出，且必须为正。当参数为实数时，条件就是 $alpha_1 > 0$、$alpha_2 > 0$。〕]

#sol[
  由于 $x_1, x_2$ 独立，其联合密度为边缘密度之积：
  #ceq($ f_(12) (x_1, x_2) = c x_1^(alpha_1 - 1) x_2^(alpha_2 - 1) e^(-(x_1 + x_2)/beta), quad 0 <= x_j < infinity, j = 1, 2, quad "(i)" $)
  其中 $"Re"(alpha_j) > 0$，$"Re"(beta) > 0$，$c = 1/(beta^(alpha_1 + alpha_2) Gamma(alpha_1) Gamma(alpha_2))$。由于指数中出现和 $x_1 + x_2$ 且 $x_1, x_2$ 均为正，方便的变换是 $x_1 = r cos^2 theta$，$x_2 = r sin^2 theta$，$0 <= r < infinity$，$0 <= theta <= pi/2$。雅可比由 2.1.3 节开头或例 1.6.1 得 $d x_1 ∧ d x_2 = 2 r sin theta cos theta d r ∧ d theta$。由 "(i)" 与 "(ii)"，$r$ 与 $theta$ 的联合密度为
  #ceq($ f_(r,theta) (r, theta) = c (cos^2 theta)^(alpha_1 - 1) (sin^2 theta)^(alpha_2 - 1) 2 cos theta sin theta r^(alpha_1 + alpha_2 - 1) e^(-r/beta), quad "(iii)" $)
  其他地方为零。由于 $f_(r,theta)$ 是分别只涉及 $r$ 与 $theta$ 的正可积函数之积，$r$ 与 $theta$ 独立分布。因为 $u_3 = x_1 + x_2 = r$ 只依赖于 $r$，而 $u_1 = x_1/(x_1 + x_2) = cos^2 theta$、$u_2 = x_1/x_2 = cos^2 theta \/ sin^2 theta$ 只依赖于 $theta$，故 $u_1$ 与 $u_3$、$u_2$ 与 $u_3$ 独立分布。由 "(iii)" 乘以并除以 $Gamma(alpha_1 + alpha_2)$，得 $u_3$ 的密度
  #ceq($ f_1 (u_3) = 1/(beta^(alpha_1 + alpha_2) Gamma(alpha_1 + alpha_2)) u_3^(alpha_1 + alpha_2 - 1) e^(-u_3/beta), quad 0 <= u_3 < infinity, quad "(iv)" $)
  其他处为零，即参数为 $(alpha_1 + alpha_2, beta)$ 的实标量 gamma 密度。由 "(iii)"，$theta$ 的密度为
  #ceq($ f_2 (theta) = c' (cos^2 theta)^(alpha_1 - 1) (sin^2 theta)^(alpha_2 - 1), quad 0 <= theta <= pi/2, quad "(v)" $)
  对 $"Re"(alpha_j) > 0$，其他处为零。由此可求 $u_1 = cos^2 theta$ 的密度。$d u_1 = -2 cos theta sin theta d theta$；且 $theta -> 0$ 时 $u_1 -> 1$，$theta -> pi/2$ 时 $u_1 -> 0$，因此需要雅可比中的负号来得到自然顺序的积分限 $0 <= u_1 <= 1$。代入 "(v)" 得 (2.1.5)，即 $u_1$ 是参数为 $(alpha_1, alpha_2)$ 的实标量 1 型 beta 随机变量。现在注意
  #ceq($ u_2 = (cos^2 theta)/(sin^2 theta) = (cos^2 theta)/(1 - cos^2 theta) = u_1/(1 - u_1). quad "(vi)" $)
  由 $u_1$ 的密度 (2.1.5) 可求 $u_2$ 的密度。由于 $u_2 = u_1/(1 - u_1)$，有 $u_1 = u_2/(1 + u_2)$，$d u_1 = 1/(1 + u_2)^2 d u_2$；代入即得
  #eqn("2.1.6", $ f_3 (u_2) = (Gamma(alpha_1 + alpha_2))/(Gamma(alpha_1) Gamma(alpha_2)) u_2^(alpha_1 - 1) (1 + u_2)^(-(alpha_1 + alpha_2)), quad 0 <= u_2 < infinity, $)
  对 $"Re"(alpha_j) > 0$，其他处为零，这是参数为 $(alpha_1, alpha_2)$ 的实标量 2 型 beta 密度。与密度 (2.1.5)、(2.1.6) 相关的结果现陈述为定理。
]

#thm("2.1.5")[设 $x_1$ 与 $x_2$ 是独立分布的实标量 gamma 随机变量，参数分别为 $(alpha_1, beta)$ 与 $(alpha_2, beta)$，$beta$ 为公共尺度参数。〔若 $x_1 ~ chi_m^2$、$x_2 ~ chi_n^2$，则 $alpha_1 = m/2$，$alpha_2 = n/2$，$beta = 2$。〕则 $u_1 = x_1/(x_1 + x_2)$ 是参数为 $(alpha_1, alpha_2)$ 的实标量 1 型 beta，密度如 (2.1.5) 所指定；$u_2 = x_1/x_2$ 是参数为 $(alpha_1, alpha_2)$ 的实标量 2 型 beta，密度如 (2.1.6) 所指定。]

#heading(level: 3, outlined: true, bookmarked: true)[2.1a.3　复域中的 2 型 beta 分布与 $F$ 分布]

在复域中，若 $tilde(chi)_m^2$ 与 $tilde(chi)_n^2$ 独立分布，则其和为自由度为 $m + n$ 的卡方变量，即 $tilde(chi)_m^2 + tilde(chi)_n^2 = tilde(chi)_(m+n)^2$。由于复域中的卡方实际上都是实变量，两个自由度分别为 $m$ 与 $n$ 的独立复域卡方变量之比的密度，仍与 (2.1.3) 相同，只需把 $m/2$、$n/2$ 分别换成 $m$、$n$。因此令 $tilde(u) = tilde(chi)_m^2 \/ tilde(chi)_n^2$，其中两个复域卡方变量独立分布，则 $tilde(u)$ 的密度为
#eqn("2.1a.3", $ tilde(g)_1 (u) = (Gamma(m + n))/(Gamma(m) Gamma(n)) u^(m - 1) (1 + u)^(-(m + n)), quad 0 <= u < infinity, m, n = 1, 2, dots, $)
其他处为零。

#thm("2.1a.3")[设 $tilde(y)_1 ~ tilde(chi)_m^2$ 与 $tilde(y)_2 ~ tilde(chi)_n^2$ 在复域中独立分布，则 $tilde(u) = tilde(y)_1 \/ tilde(y)_2$ 是实 2 型 beta 变量，密度由 (2.1a.3) 给出。]

若复域中的 $F$ 随机变量定义为 $tilde(F)_(m,n) = (tilde(chi)_m^2/m)/(tilde(chi)_n^2/n)$，其中两个复域卡方变量独立分布，则 $tilde(F)$ 的密度是 (2.1.4) 中把 $m, n$ 分别换成 $2m, 2n$ 后的实 $F$ 密度。

#thm("2.1a.4")[设 $tilde(F) = tilde(F)_(m,n) = (tilde(chi)_m^2/m)/(tilde(chi)_n^2/n)$，其中两个复域卡方变量独立分布，则称 $tilde(F)$ 为复域中的 $F$ 随机变量，它具有参数为 $m, n$ 的实 $F$ 密度：
#eqn("2.1a.4", $ tilde(g)_2 (F) = (Gamma(m + n))/(Gamma(m) Gamma(n)) (m/n)^m F^(m - 1) (1 + (m/n) F)^(-(m + n)), quad 0 <= F < infinity, $) 其中 $m, n = 1, 2, dots$，其他处为零。]

类似地，由定理 2.1a.3 可得复域中的 1 型 beta 表示，现陈述为定理。

#thm("2.1a.5")[设 $tilde (x)_1 ~ tilde(chi)_m^2$ 与 $tilde (x)_2 ~ tilde(chi)_n^2$ 是复域中自由度分别为 $m$ 与 $n$ 的独立标量卡方变量。令 $tilde(u)_1 = tilde (x)_1/(tilde (x)_1 + tilde (x)_2)$（这是实变量，记作 $u_1$）。则 $tilde(u)_1$ 是复域中参数为 $m, n$ 的标量 1 型 beta 随机变量，其实标量密度为
#eqn("2.1a.5", $ tilde(f)_1 (tilde(u)_1) = (Gamma(m + n))/(Gamma(m) Gamma(n)) u_1^(m - 1) (1 - u_1)^(n - 1), quad 0 <= u_1 <= 1, $) 其中 $m, n = 1, 2, dots$，其他处为零。]

#heading(level: 3, outlined: true, bookmarked: true)[2.1.4　1 型与 2 型 beta 随机变量的幂变换]

对 1 型 beta 随机变量作幂变换 $u_1 = a y^delta$，$a > 0$，$delta > 0$，则 $d u_1 = a delta y^(delta - 1) d y$。为方便，令 (2.1.5) 中参数 $alpha_1 = alpha$，$alpha_2 = beta$。于是 (2.1.5) 的密度变为
#eqn("2.1.7", $ f_(11) (y) = (Gamma(alpha + beta))/(Gamma(alpha) Gamma(beta)) delta a^alpha y^(alpha delta - 1) (1 - a y^delta)^(beta - 1), quad 0 <= y <= (1/a)^(1/delta), $)
其中 $a > 0$，$delta > 0$，$"Re"(alpha) > 0$，$"Re"(beta) > 0$，其他处为零。可以把支集扩展到 $-a^(-1/delta) <= y <= a^(-1/delta)$，即用 $|y|$ 代替 $y$ 并把规范化常数乘以 $1/2$。这类幂变换模型在实用中有用。注意幂变换的效果：当 $y < 1$ 时，若 $delta > 1$ 则密度降低，若 $delta < 1$ 则升高；当 $y > 1$ 时，若 $delta > 1$ 则密度增大，若 $delta < 1$ 则减小。特别地，$alpha = 1$ 的情形在可靠性理论与应力—强度分析中非常有用。令 (2.1.7) 中 $alpha = 1$，所得密度记作 $f_(12) (y)$：
#eqn("2.1.8", $ f_(12) (y) = a delta beta y^(delta - 1) (1 - a y^delta)^(beta - 1), quad 0 <= y <= a^(-1/delta), $)
其中 $a > 0$，$delta > 0$，$"Re"(beta) > 0$，其他处为零。在 (2.1.8) 模型中，可靠性 $P r{y >= t}$ 容易确定，危险函数 $f_(12)(y=t) \/ P r{y >= t}$ 也容易得到：生存函数为
#ceq($ P r{y >= t} = (1 - a t^delta)^beta, quad a > 0, delta > 0, t > 0, beta > 0, quad "(i)" $)
危险函数为
#ceq($ (f_(12) (y = t))/(P r{y >= t}) = (a delta beta t^(delta - 1))/(1 - a t^delta). quad "(ii)" $)
注意自由参数 $a, delta, beta$ 使模型构建具有很大灵活性。若在 (2.1.7) 的实标量 1 型 beta 模型中取 $beta = 1$，密度就简化为 $alpha y^(alpha - 1)$，$0 <= y <= 1$，$alpha > 0$，这是简单的幂函数。统计文献中最流行的幂函数模型是 Weibull 模型，它是幂变换后的指数密度。考虑实标量指数密度
#ceq($ g (x) = theta e^(-theta x), quad theta > 0, x >= 0, quad "(iii)" $)
其他处为零，令 $x = y^delta$，$delta > 0$，则 "(iii)" 变为实标量 Weibull 密度
#ceq($ g_1 (y) = theta delta y^(delta - 1) e^(-theta y^delta), quad theta > 0, delta > 0, y >= 0, quad "(iv)" $)
其他处为零。

现在考虑 (2.1.6) 中实标量 2 型 beta 密度的幂变换。为方便令 $alpha_1 = alpha$，$alpha_2 = beta$。令 $y_2 = a y^delta$，$a > 0$，$delta > 0$，则 (2.1.6) 变为
#ceq($ f_(21) (y) = (Gamma(alpha + beta))/(Gamma(alpha) Gamma(beta)) a^alpha delta y^(alpha delta - 1) (1 + a y^delta)^(-(alpha + beta)), quad "(v)" $)
其中 $a > 0$，$delta > 0$，$"Re"(alpha) > 0$，$"Re"(beta) > 0$，其他处为零。与 1 型 beta 情形一样，最有趣的特殊情形是 $alpha = 1$。所得密度记作 $f_(22) (y)$：
#eqn("2.1.9", $ f_(22) (y) = a delta beta y^(delta - 1) (1 + a y^delta)^(-(beta + 1)), quad 0 <= y < infinity, $)
其中 $a > 0$，$delta > 0$，$"Re"(beta) > 0$，$alpha = 1$，其他处为零。此时可靠性与危险函数也容易确定：
#ceq($ "可靠性函数" = P r{y >= t} = (1 + a t^delta)^(-beta), quad "(vi)" $)
#ceq($ "危险函数" = (f_(22)(y = t))/(P r{y >= t}) = (a delta beta t^(delta - 1))/(1 + a t^delta). quad "(vii)" $)
同样，由于自由参数 $a, delta, beta$ 的存在，"(vi)" 与 "(vii)" 的形式在应用中非常灵活。

#heading(level: 3, outlined: true, bookmarked: true)[2.1.5　实标量 1 型与 2 型 beta 变量的指数化]

考虑 (2.1.5) 中实标量 1 型 beta 模型，为方便令 $alpha_1 = alpha$，$alpha_2 = beta$。令 $u_1 = a e^(-b y)$，所得密度记作 $f_(13) (y)$：
#eqn("2.1.10", $ f_(13) (y) = (Gamma(alpha + beta))/(Gamma(alpha) Gamma(beta)) a^alpha b e^(-b alpha y) (1 - a e^(-b y))^(beta - 1), quad y >= (ln a)/b, $)
其中 $a > 0$，$b > 0$，$"Re"(alpha) > 0$，$"Re"(beta) > 0$，其他处为零。在实际应用中，特殊情形 $alpha = 1$ 最有用。记相应密度为 $f_(14) (y)$：
#ceq($ f_(14) (y) = a b beta e^(-b y) (1 - a e^(-b y))^(beta - 1), quad y >= (ln a)/b, quad "(i)" $)
其中 $a > 0$，$b > 0$，$beta > 0$，其他处为零。此时
#ceq($ "可靠性函数" = P r{y >= t} = (1 - a e^(-b t))^beta, quad "(ii)" $)
#ceq($ "危险函数" = (f_(14)(y = t))/(P r{y >= t}) = (a b beta e^(-b t))/(1 - a e^(-b t)). quad "(iii)" $)

现在考虑实标量 2 型 beta 随机变量的指数化，其密度由 (2.1.6) 给出。为方便令参数 $alpha_1 = alpha$，$alpha_2 = beta$。在 (2.1.6) 中令 $u_2 = e^(-b y)$，得密度
#eqn("2.1.11", $ f_(21) (y) = (Gamma(alpha + beta))/(Gamma(alpha) Gamma(beta)) a^alpha b e^(-b alpha y) (1 + a e^(-b y))^(-(alpha + beta)), quad -infinity < y < infinity, $)
其中 $a > 0$，$b > 0$，$"Re"(alpha) > 0$，$"Re"(beta) > 0$，其他处为零。(2.1.11) 中的模型正是 Mathai 与 Provost (2006) 引入的广义 logistic 模型。在 (2.1.11) 中取特殊情形 $alpha = 1, beta = 1, a = 1, b = 1$，得
#ceq($ f_(22) (y) = e^(-y)/(1 + e^(-y))^2 = e^y/(1 + e^y)^2, quad -infinity < y < infinity. quad "(iv)" $)
这就是著名的 logistic 模型，在工业应用中广泛使用。

#heading(level: 3, outlined: true, bookmarked: true)[2.1.6　实域中的 Student-$t$ 分布]

自由度为 $nu$ 的实 Student-$t$ 变量记作 $t_nu$，定义为 $t_nu = z \/ sqrt(chi_nu^2 / nu)$，其中 $z ~ N_1 (0, 1)$，$chi_nu^2$ 是自由度为 $nu$ 的实标量卡方变量，二者独立分布。由实 $F_(m,n)$ 随机变量的定义可得 $t_nu^2 = z^2 \/ (chi_nu^2/nu) = F_(1,nu)$，即自由度为 1 和 $nu$ 的 $F$ 随机变量。于是 $t_nu^2$ 的密度可由 $F_(1,nu)$ 的密度得到。在 (2.1.4) 的 $F$ 密度中令 $m = 1$，$n = nu$，得 $t^2 = w$ 的密度
#eqn("2.1.12", $ f_w (w) = (Gamma((nu + 1)/2))/(sqrt(pi) Gamma(nu/2)) (1/nu)^(1/2) w^(1/2 - 1)/(1 + w/nu)^((nu + 1)/2), quad 0 <= w < infinity, $)
其中 $w = t^2$，$nu = 1, 2, dots$，其他处为零。由于 $w = t^2$，对 $t > 0$ 有 $1/2 w^(-1/2) d w = d t$，故由 (2.1.12) 得 $t > 0$ 部分的 Student-$t$ 密度：
#eqn("2.1.13", $ f_(1 t) (t) = 2 (Gamma((nu + 1)/2))/(sqrt(pi nu) Gamma(nu/2)) (1 + t^2/nu)^(-(nu + 1)/2), quad 0 <= t < infinity, $)
其他处为零。由于 (2.1.13) 对称，将其延拓到 $(-infinity, infinity)$，得实 Student-$t$ 密度 $f_t (t)$，陈述如下。

#thm("2.1.6")[考虑实标量标准正态变量 $z$ 除以自由度为 $nu$ 的实卡方变量除以其自由度数 $nu$ 后的平方根，即 $t = z \/ sqrt(chi_nu^2 / nu)$，其中 $z$ 与 $chi_nu^2$ 独立分布；则 $t$ 称为实标量 Student-$t$ 变量，其密度为
#eqn("2.1.14", $ f_t (t) = (Gamma((nu + 1)/2))/(sqrt(pi nu) Gamma(nu/2)) (1 + t^2/nu)^(-(nu + 1)/2), quad -infinity < t < infinity, $) 其中 $nu = 1, 2, dots$。]

#heading(level: 3, outlined: true, bookmarked: true)[2.1a.4　复域中的 Student-$t$ 分布]

令 $tilde(z) ~ tilde(N)_1 (0, 1)$，$tilde(y) ~ tilde(chi)_nu^2$ 在复域中（等价地 $tilde(y)$ 服从参数 $(alpha = nu, beta = 1)$ 的实 gamma 分布），且二者独立。则复域中自由度为 $nu$ 的 Student-$t$ 变量定义为
#ceq($ tilde(t) = tilde(t)_nu = |tilde(z)|/sqrt(tilde(chi)_nu^2/nu), quad |tilde(z)| = (z_1^2 + z_2^2)^(1/2), quad tilde(z) = z_1 + i z_2, $)
其中 $z_1, z_2$ 为实数，$i = sqrt(-1)$。求 $tilde(t)_nu$ 的密度。$tilde(z)$ 与 $tilde(y)$ 的联合密度为
#ceq($ tilde(f)(tilde(z), tilde(y)) d tilde(y) ∧ d tilde(z) = 1/(pi Gamma(nu)) tilde(y)^(nu - 1) e^(-tilde(y) - |tilde(z)|^2) d tilde(y) ∧ d tilde(z). $)
令 $tilde(z) = z_1 + i z_2$，$z_1 = r cos theta$，$z_2 = r sin theta$，$0 <= r < infinity$，$0 <= theta <= 2 pi$。则 $d z_1 ∧ d z_2 = r d r ∧ d theta$；对 $theta$ 积分后，$r$ 与 $tilde(y)$ 的联合密度为
#ceq($ f_1 (r, y) d r ∧ d y = 2/(Gamma(nu)) y^(nu - 1) e^(-y - r^2) r d r ∧ d y. $)
令 $u = tilde(t)^2 = nu r^2/y$，$y = w$。则 $d u ∧ d w = 2 nu r / w d r ∧ d y$，故 $r d r ∧ d y = w/(2 nu) d u ∧ d w$。$u, w$ 的联合密度为
#ceq($ f_2 (u, w) = (w^(nu) e^(-w(1 + u/nu)))/(nu Gamma(nu)). $)
$u$ 的边缘密度为
#ceq($ g(u) = integral_0^infinity f_2 (u, w) d w = integral_0^infinity (w^nu)/(Gamma(nu + 1)) e^(-w(1 + u/nu)) d w = (1 + u/nu)^(-(nu + 1)), quad 0 <= u < infinity, $)
其中 $nu = 1, 2, dots$，$u = tilde(t)^2$，其他处为零。于是对 $t > 0$，由 $d u = 2 t d t$ 得
#eqn("2.1a.6", $ f_(1 t) (t) = 2 t (1 + t^2/nu)^(-(nu + 1)), quad 0 <= t < infinity, nu = 1, 2, dots. $)
将此密度延拓到实直线，得复情形 $tilde(t)$ 的密度：
#eqn("2.1a.7", $ tilde(f)_nu (t) = |t| (1 + t^2/nu)^(-(nu + 1)), quad -infinity < t < infinity, nu = 1, dots. $)
因此有如下结果。

#thm("2.1a.6")[设 $tilde(z) ~ tilde(N)_1 (0, 1)$，$tilde(y) ~ tilde(chi)_nu^2$ 为复域中标量卡方变量，且 $tilde(z)$ 与 $tilde(y)$ 在复域中独立分布。考虑实变量 $t = tilde(t)_nu = |tilde(z)|/sqrt(tilde(y)/nu)$。则称 $t$ 为复域中自由度为 $nu$ 的 Student-$t$ 变量，其密度由 (2.1a.7) 给出。]

#heading(level: 3, outlined: true, bookmarked: true)[2.1.7　实域中的 Cauchy 分布]

2.1.3 节已经考察了一种比值分布，即实 2 型 beta 分布，其特例包括实 $F$ 分布与实 $t^2$ 分布。现在考虑两个独立实标准正态变量之比。设 $z_1 ~ N_1 (0, 1)$、$z_2 ~ N_1 (0, 1)$ 独立，其联合密度为
#ceq($ f(z_1, z_2) = 1/(2 pi) e^(-1/2 (z_1^2 + z_2^2)), quad -infinity < z_j < infinity, j = 1, 2. $)
考虑象限 $z_1 > 0, z_2 > 0$ 及变换 $u = z_1/z_2$，$v = z_2$。则 $d z_1 ∧ d z_2 = v d u ∧ d v$（见 2.1.3 节）。注意 $u > 0$ 覆盖象限 $z_1 > 0, z_2 > 0$ 与 $z_1 < 0, z_2 < 0$。在象限 $u > 0, v > 0$ 中 $u$ 的密度部分为 $g(u, v) = v/(2 pi) e^(-1/2 v^2 (1 + u^2))$，其边缘密度为
#ceq($ g_1 (u) = 1/(2 pi) integral_0^infinity v e^(-1/2 v^2 (1 + u^2)) d v = 1/(2 pi (1 + u^2)). $)
另外两个象限 $z_1 > 0, z_2 < 0$ 与 $z_1 < 0, z_2 > 0$（对应 $u < 0$）给出相同形式。因此比值 $u = z_1/z_2$ 的密度（称为实 Cauchy 密度）由下一一定理给出。

#thm("2.1.7")[考虑独立分布的实标准正态变量 $z_1 ~ N_1 (0, 1)$ 与 $z_2 ~ N_1 (0, 1)$。则比值 $u = z_1/z_2$ 服从实 Cauchy 分布，其密度为
#eqn("2.1.15", $ g_u (u) = 1/(pi (1 + u^2)), quad -infinity < u < infinity. $) ]

借助 2 型 beta 积分，在区间 $(-infinity, 0)$ 与 $(0, infinity)$ 上分别积分可证 (2.1.15) 确为密度。由于 $g_u (u)$ 对称，$P r{u <= 0} = P r{u >= 0} = 1/2$，可能猜想 $u$ 的均值为零。然而
#ceq($ integral_0^infinity u/(1 + u^2) d u = 1/2 ln(1 + u^2)|_0^infinity -> infinity. $)
因此实 Cauchy 随机变量的均值 $EE(u)$ 不存在，从而更高阶矩也不存在。

#heading(level: 3, outlined: true, bookmarked: true)[习题 2.1]

#numlist((
  [考虑某人向板上掷飞镖击中板上一点。以靶点为原点建立直角坐标系。若 $(x, y)$ 是击中点，在以下假设下计算 $x$ 与 $y$ 的密度：(1) 水平与竖直方向无偏，即 $x, y$ 独立分布；(2) 联合密度是到原点距离 $sqrt(x^2 + y^2)$ 的函数，即若 $f_1 (x), f_2(y)$ 是 $x, y$ 的密度，则 $f_1 (x) f_2(y) = g(sqrt(x^2 + y^2))$，其中 $f_1, f_2, g$ 为未知函数。证明 $f_1$ 与 $f_2$ 是相同的实正态密度。],
  [将习题 2.1.1 推广到三维欧氏空间，即 $g(sqrt(x^2 + y^2 + z^2)) = f_1 (x) f_2(y) f_3(z)$。],
  [将习题 2.1.2 推广到 $k$ 维空间，$k >= 3$。],
  [设 $f (x)$ 为任意密度。Shannon 熵或不确定性度量 $S = -k integral f (x) ln f (x) d x$，其中 $k$ 为常数。在以下条件下优化 $S$：(a) $integral_(-infinity)^infinity f (x) d x = 1$；(b) (a) 加上 $integral_(-infinity)^infinity x f (x) d x =$ 给定值；(c) (b) 加上 $integral_(-infinity)^infinity x^2 f (x) d x =$ 给定值。证明在 (a) 下 $f$ 是均匀密度；在 (b) 下 $f$ 是指数密度；在 (c) 下 $f$ 是 Gaussian 密度。提示：用变分法。],
  [设测量误差 $epsilon$ 满足：(1) $epsilon = epsilon_1 + epsilon_2 + dots.c$，即无限多个无穷小贡献 $epsilon_j$ 之和，$epsilon_j$ 独立分布；(2) 对每个 $j$，$epsilon_j$ 只能取两个值：以概率 $1/2$ 取 $delta$，以概率 $1/2$ 取 $-delta$；(3) $"Var"(epsilon) = sigma^2 < infinity$。证明该误差密度是实 Gaussian 密度。提示：用 mgf。〔这是 Gauss 对正态律的推导，故正态密度也称为误差曲线或 Gaussian 密度。〕],
  [Mathai (2005) 的 pathway 模型在实正标量变量情形形如 $f_1  (x) = c_1 x^gamma [1 - a(1 - q) x^delta]^(1/(1 - q))$，$q < 1$，$0 <= x <= [a(1 - q)]^(-1/delta)$，$delta > 0$，$a > 0$，$gamma > -1$，其他处为零。证明该广义 1 型 beta 形式在 $q > 1$ 时变为广义 2 型 beta 形式 $f_2  (x) = c_2 x^gamma [1 + a(q - 1) x^delta]^(-1/(q - 1))$，$q > 1$，$x >= 0$，$delta > 0$，$a > 0$，其他处为零；且当 $q -> 1$ 时模型趋于广义 gamma 形式 $f_3  (x) = c_3 x^gamma e^(-a x^delta)$，$a > 0$，$delta > 0$，$x >= 0$，其他处为零。求规范化常数 $c_1, c_2, c_3$。所有模型均可由 $f_1$ 或 $f_2$ 取 pathway 参数 $q$ 得到。],
  [在习题 2.1.6 的 $f_3  (x)$ 广义 gamma 模型中作变换 $x = e^(-t)$，证明可得 $t$ 的极值密度。],
  [考虑 2 型 beta 模型 $f (x) = (Gamma(alpha + beta))/(Gamma(alpha) Gamma(beta)) x^(alpha - 1) (1 + x)^(-(alpha + beta))$，$x >= 0$，$"Re"(alpha), "Re"(beta) > 0$，其他处为零。作变换 $x = e^y$，证明 $y$ 服从广义 logistic 分布，其特例给出 logistic 密度。],
  [证明对 $0 <= x < infinity$，$beta > 0$，$f (x) = c[1 + e^(alpha + beta x)]^(-1)$ 是密度（称为 Fermi–Dirac 密度），并求规范化常数 $c$。],
  [设 $f (x) = c[e^(alpha + beta x) - 1]^(-1)$，$0 <= x < infinity$，$beta > 0$。证明 $f (x)$ 是密度（称为 Bose–Einstein 密度），并求规范化常数 $c$。],
  [计算不完全 gamma 积分 $gamma(alpha; b) = integral_0^b x^(alpha - 1) e^(-x) d x$，证明它可表示为合流超几何级数 ${}_1 F_1 (beta; delta; y) = sum_(k=0)^infinity ((beta)_k y^k)/((delta)_k k!)$，其中 $(alpha)_k = alpha(alpha + 1) dots.c (alpha + k - 1)$，$alpha != 0$，$(alpha)_0 = 1$ 为 Pochhammer 符号。若 $f (x) = c x^(alpha - 1) e^(-x)$，$0 <= x <= a$，$alpha > 0$，其他处为零为密度，求 $c$。],
  [计算不完全 beta 积分 $b(alpha; beta; b) = integral_0^b x^(alpha - 1)(1 - x)^(beta - 1) d x$，$alpha > 0$，$beta > 0$，$0 <= b <= 1$，证明它可表示为 Gauss 超几何级数 ${}_2 F_1 (a, b; c; z) = sum_(k=0)^infinity ((a)_k (b)_k z^k)/((c)_k k!)$，$|z| < 1$。],
  [对习题 2.1.6 的 pathway 模型，在 $gamma = 0$ 时，对 $q < 1$、$q > 1$、$q -> 1$ 三种情形计算可靠性函数 $P r{x >= t}$。],
  [Weibull 密度：在广义 gamma 密度 $f (x) = c x^(gamma - 1) e^(-a x^delta)$，$x >= 0$，$gamma > 0$，$a > 0$，$delta > 0$，其他处为零中，若 $delta = gamma$ 则 $f (x)$ 称为 Weibull 密度。对 Weibull 密度计算危险函数 $h(t) = f(t) \/ P r{x >= t}$。],
  [考虑 1 型 beta 密度 $f (x) = (Gamma(alpha + beta))/(Gamma(alpha) Gamma(beta)) x^(alpha - 1) (1 - x)^(beta - 1)$，$0 <= x <= 1$，$alpha > 0$，$beta > 0$，其他处为零。令 $alpha = 1$，作幂变换 $x = y^delta$，$delta > 0$，记所得模型为 $g(y)$。计算可靠性函数 $P r{y >= t}$ 与危险函数 $h(t) = g(t) \/ P r{y >= t}$。],
  [验证：若 $z$ 是实标准正态变量，则 $EE(e^(t z^2)) = (1 - 2 t)^(-1/2)$，$t < 1/2$，这是自由度为 1 的卡方随机变量的 mgf。由 mgf 的唯一性，此结果证明 $z^2 ~ chi_1^2$。],
))
