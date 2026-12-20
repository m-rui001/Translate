#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 2, outlined: true, bookmarked: true)[5.4　若干一般结构的密度]

设 $x_j$ 为形状 $alpha_j$、尺度 1 的独立实标量 gamma 变量，令 $v_1 = x_1 dots.c x_p$，则
#eqn("5.4.1", $ EE[v_1^h] = product_(j=1)^p (Gamma(alpha_j + h))/(Gamma(alpha_j)), quad "Re"(alpha_j + h) > 0, "Re"(alpha_j) > 0. $)
设 $y_j$ 为参数 $(alpha_j, beta_j)$ 的独立实标量 1 型 beta 变量，$v_2 = y_1 dots.c y_p$，则
#eqn("5.4.2", $ EE[v_2^h] = product_(j=1)^p (Gamma(alpha_j + h))/(Gamma(alpha_j)) (Gamma(alpha_j + beta_j))/(Gamma(alpha_j + beta_j + h)). $)
设 $z_j$ 为参数 $(alpha_j, beta_j)$ 的独立实标量 2 型 beta 变量，$v_3 = z_1 dots.c z_p$，则
#eqn("5.4.3", $ EE[v_3^h] = product_(j=1)^p (Gamma(alpha_j + h))/(Gamma(alpha_j)) (Gamma(beta_j - h))/(Gamma(beta_j)). $)
由 Mellin 反演（令 $h = s - 1$）得相应密度 $g_1, g_2, g_3$，用 $G$ 函数表示为 (5.4.4)—(5.4.6)：
#ceq($ g_1 (v_1) = [product_(j=1)^p 1/Gamma(alpha_j)] G_(0,p)^(p,0) (v_1 | alpha_j - 1, j = 1, dots, p), quad 0 <= v_1 < infinity, $)
#ceq($ g_2 (v_2) = [product_(j=1)^p (Gamma(alpha_j + beta_j))/Gamma(alpha_j)] G_(p,p)^(p,0) (v_2 | mat(alpha_j + beta_j - 1; alpha_j - 1), j = 1, dots, p), quad 0 <= v_2 <= 1, $)
#ceq($ g_3 (v_3) = [product_(j=1)^p 1/(Gamma(alpha_j) Gamma(beta_j))] G_(p,p)^(p,p) (v_3 | mat(-beta_j; alpha_j - 1), j = 1, dots, p), quad 0 <= v_3 < infinity. $)

#heading(level: 3, outlined: true, bookmarked: true)[5.4.1　$G$ 函数]

$G$ 函数由如下 Mellin–Barnes 积分定义：
#ceq($ G(z) = G_(p,q)^(m,n) (z) = G_(p,q)^(m,n) (z | mat(a_1, dots, a_p; b_1, dots, b_q)) = (1)/(2 pi i) integral_L phi(s) z^(-s) d s, $)
#ceq($ phi(s) = ([product_(j=1)^m Gamma(b_j + s)] [product_(j=1)^n Gamma(1 - a_j - s)])/([product_(j=m+1)^q Gamma(1 - b_j - s)] [product_(j=n+1)^p Gamma(a_j + s)]), quad i = sqrt(-1), $)
其中 $a_j, b_j$ 可为复数。一般有三类围道 $L_1, L_2, L_3$：$L_1$ 为起止于 $-infinity$、包围 $Gamma(b_j + s)$（$j = 1, dots, m$）全部极点而不包围 $Gamma(1 - a_j - s)$ 极点的回路；一般 $L$ 将 $Gamma(b_j + s)$ 的极点与 $Gamma(1 - a_j - s)$ 的极点分隔在两侧；$L_2$ 为起止于 $+infinity$、包围 $Gamma(1 - a_j - s)$（$j = 1, dots, n$）全部极点的回路；$L_3$ 为直线 $c - i infinity$ 到 $c + i infinity$。存在性与收敛条件、级数形式及应用见 Mathai (1993)。$G$ 函数可在 MAPLE、Mathematica 中计算。

#heading(level: 3, outlined: true, bookmarked: true)[5.4.2　$G$ 函数的若干特例]

若干特例如下（$z != 0$，$|z| < 1$ 等条件下）：
#ceq($ G_(0,1)^(1,0) (z | a) = z^a e^(-z); quad G_(1,1)^(1,1) (z | mat(a; 0)) = Gamma(a)(1 - z)^(-a); quad G_(1,1)^(1,0) (z | mat(alpha + beta + 1; alpha)) = 1/(Gamma(beta + 1)) z^alpha (1 - z)^beta; $)
#ceq($ G_(1,1)^(1,0) (a z^(beta/alpha) | beta/alpha) = a^(beta/alpha) z^beta/(1 + a z^alpha); quad G_(2,2)^(1,2) (-z | mat(1 - a, 1/2 - a; 0, 1/2)) = (Gamma(2 a))/(2^(2 a)) [(1 + z)^(-2 a) + (1 - z)^(-2 a)]; $)
#ceq($ G_(0,2)^(1,0) (z^2/4 | mat("-"; 0, 1/2)) = (1/sqrt(pi)) z^(-1/2) sin(sqrt(z)), quad G_(1,1)^(1,1) (z | mat(0; 0)) = e^(-z), quad G_(2,2)^(1,2) (z | mat(1, 1; 0, 1)) = ln(1 + z). $)
进一步的恒等式还包括 $G_(1,2)^(1,1) (z | mat(a; b, c))$ 与 $G$ 函数相邻参数位移关系等；完整的特例及与超几何函数的关系见 Mathai (1993)。

#heading(level: 3, outlined: true, bookmarked: true)[5.4.3　$H$ 函数]

若一般结构为 $w_1 = x_1^(delta_1) dots.c x_p^(delta_p)$、$w_2 = y_1^(delta_1) dots.c y_p^(delta_p)$、$w_3 = z_1^(delta_1) dots.c z_p^(delta_p)$（$delta_j > 0$）、则密度用更一般的 $H$ 函数（Fox $H$ 函数）表示：
#eqn("5.4.10", $ H(z) = H_(p,q)^(m,n) (z) = H_(p,q)^(m,n) (z | mat((a_1, alpha_1), dots, (a_p, alpha_p); (b_1, beta_1), dots, (b_q, beta_q))) = 1/(2 pi i) integral_L psi(s) z^(-s) d s, $)
#ceq($ psi(s) = ([product_(j=1)^m Gamma(b_j + beta_j s)] [product_(j=1)^n Gamma(1 - a_j - alpha_j s)])/([product_(j=m+1)^q Gamma(1 - b_j - beta_j s)] [product_(j=n+1)^p Gamma(a_j + alpha_j s)]), $)
其中 $alpha_j, beta_j > 0$ 为实正数，$a_j, b_j$ 为复数。围道 $L_1, L_2, L_3$ 与 $G$ 函数情形类似。存在条件、性质与应用见 Mathai 等 (2010)。当 $alpha_j = 1 = beta_j$ 时 $H$ 函数化为 $G$ 函数（Meijer $G$ 函数）；$H$ 函数也称 Fox $H$ 函数。

例如，设 $x_1, x_2$ 为独立实 1 型 beta 变量（参数 $alpha_j, beta_j > 0$），$y_j = x_j^(delta_j)$，$delta_j > 0$，$u = y_1 y_2$。则 $EE[u^(s - 1)] = product_(j=1)^2 [Gamma(alpha_j + delta_j(s - 1))/Gamma(alpha_j)] [Gamma(alpha_j + beta_j)/Gamma(alpha_j + beta_j + delta_j(s - 1))]$，反演得
#ceq($ g(u) = C H_(2,2)^(2,0) (u | mat((alpha_1 + beta_1 - delta_1, delta_1), (alpha_2 + beta_2 - delta_2, delta_2); (alpha_1 - delta_1, delta_1), (alpha_2 - delta_2, delta_2))), quad C = product_(j=1)^2 (Gamma(alpha_j + beta_j))/(Gamma(alpha_j)). $)

#heading(level: 3, outlined: true, bookmarked: true)[5.4.4　$H$ 函数的若干特例]

#ceq($ H_(0,1)^(1,0) (x | (b, beta)) = beta^(-1) x^(b/beta) e^(-x^(1/beta)); quad H_(1,1)^(1,1) (z | mat((1 - nu, 1); (0, 1))) = Gamma(nu)(1 + z)^(-nu); $)
#ceq($ H_(0,2)^(1,0) (z^2/4 | mat("-"; (a + nu)/2, 1/2, (a - nu)/2, 1/2)) = (z/a)^nu J_nu (z); $)
其中 Bessel 函数 $J_nu (z) = sum_(k=0)^infinity ((-1)^k (z/2)^(nu + 2 k))/(k! Gamma(nu + k + 1)) = ((z/2)^nu)/(Gamma(nu + 1)) {}_0 F_1 (; 1 + nu; -z^2/4)$。还有 $H_(1,2)^(1,1) (z | mat((1 - gamma, 1); (0, 1), (1 - beta, alpha))) = Gamma(gamma) E_(alpha, beta)^gamma (z)$，其中广义 Mittag-Leffler 函数 $E_(alpha, beta)^gamma (z) = sum_(k=0)^infinity ((gamma)_k z^k)/(k! Gamma(beta + alpha k))$；$H_(0,2)^(2,0) (z | mat("-"; (0, 1), (nu/rho, 1/rho))) = rho K_rho^nu (z)$（Krätsel 函数）；$H_(1,1)^(1,0) (x | mat((alpha + 1/2, 1); (alpha, 1))) = pi^(-1/2) x^alpha (1 - x)^(-1/2)$；$H_(2,2)^(2,0) (z | mat((alpha + 1/3, 1), (alpha + 2/3, 1); (alpha, 1), (alpha, 1))) = z^alpha {}_2 F_1 (1/3, 2/3; 1; 1 - z)$。

#heading(level: 3, outlined: true, bookmarked: true)[习题 5.4]

#numlist((
  [证明 $z^gamma G_(0,1)^(1,0) (p z^alpha | beta/alpha) = p^(beta/alpha) z^(beta + gamma) e^(-p z^alpha)$。],
  [证明 $e^(-z) = G_(1,2)^(1,1) (z | mat(1/3; 0, 1/3))$ 等恒等式。],
  [证明 $z^(1/3)(1 - z)^(-1/6) = Gamma(1/6) G_(1,1)^(1,0) (z | 5/6)$。],
  [证明 $integral_0^infinity x^(a - 1)(1 - x)^(b - c)(1 + x - z x)^(-b) d x = (Gamma(a) Gamma(c - a))/Gamma(c) {}_2 F_1 (a, b; c; z)$，$|z| < 1$。],
  [证明 $H$ 函数相邻参数位移恒等式 $(a_1 - a_2) H_(p,q)^(m,n) = H_(p,q)^(m,n)(dots, a_2 - 1, dots)$ 等。],
))

#heading(level: 2, outlined: true, bookmarked: true)[5.5, 5.5a　Wishart 密度]

实 $p times p$ 矩阵变量 gamma 分布的特例称为 Wishart 分布，是多元统计分析中最重要的分布。在一般实 $p times p$ 矩阵变量 gamma 密度（参数 $(alpha, B > O)$）中取 $alpha = m/2$，$B = 1/2 Sigma^(-1)$（$Sigma > O$），所得密度称为自由度为 $m$、参数矩阵为 $Sigma > O$ 的 Wishart 密度：
#eqn("5.5.1", $ f_w (W) = (|W|^((m - p - 1)/2) e^(-1/2 "tr"(Sigma^(-1) W)))/(2^(m p/2) |Sigma|^(m/2) Gamma_p (m/2)), quad W > O, Sigma > O, $)
$m >= p$，其他处为零，记作 $W ~ W_p (m, Sigma)$。复情形密度为
#eqn("5.5a.1", $ tilde(f)_w (tilde(W)) = (|det(tilde(W))|^(m - p) e^(-"tr"(Sigma^(-1) tilde(W))))/(|det(Sigma)|^m Gamma_tilde_p (m)), quad tilde(W) > O, Sigma > O, m >= p, $)
其他处为零，记作 $tilde(W) ~ tilde(W)_p (m, Sigma)$。前述实矩阵变量 gamma 密度的性质在此均成立。

#heading(level: 3, outlined: true, bookmarked: true)[5.5.1　实矩阵变量 gamma 积分的显式计算]

当 $Sigma = I$，$W ~ W_p (m, I)$，可通过分块逐次提取 $x_(p p)$ 计算积分：$|X|^(alpha - (p+1)/2) = |X_11|^(alpha - (p+1)/2) [x_(p p) - X_21 X_11^(-1) X_12]^(alpha - (p+1)/2)$。令 $Y = x_(p p)^(-1/2) X_21 X_11^(-1/2)$，关于 $x_(p p)$ 积分得 $Gamma(alpha)$，关于 $Y$ 的 Stiefel 积分与 $u = Y Y'$ 积分给出 $pi^((p-1)/2) Gamma((p-1)/2) Gamma(alpha - (p-1)/2)/Gamma(alpha)$；逐次进行最终得 $pi^(p(p-1)/4) Gamma(alpha) Gamma(alpha - 1/2) dots.c Gamma(alpha - (p-1)/2) = Gamma_p (alpha)$。复情形平行：用 $tilde(X) = tilde(T) tilde(T)^*$ 或分块逐次提取实对角元，最终得 $pi^(p(p-1)/2) Gamma(alpha) Gamma(alpha - 1) dots.c Gamma(alpha - p + 1) = Gamma_tilde_p (alpha)$。

#heading(level: 3, outlined: true, bookmarked: true)[5.5.2　实情形 Wishart 矩阵的三角化]

设 $W ~ W_p (m, Sigma)$，先考虑 $Sigma = I$ 的密度 (5.5.4)。作变换 $W = T T'$，$T$ 为对角元正的下三角矩阵；因 $W > O$ 该变换一对一，雅可比为 $d W = 2^p {product_(j=1)^p t_(j j)^(p + 1 - j)} d T$。代入密度得
#ceq($ f(W) d W = 1/(2^(m p/2) Gamma_p (m/2)) 2^p {product_(j=1)^p t_(j j)^(m - j)} e^(-1/2 sum_j t_(j j)^2 - 1/2 sum_(i > j) t_(i j)^2) d T. $)
因此 $t_(j j)$（$j = 1, dots, p$）与 $t_(i j)$（$i > j$）相互独立；$t_(i j)$（$i > j$）为实标准正态变量；$t_(j j)^2$ 的密度形如 $c_j y_j^(m/2 - (j - 1)/2 - 1) e^(-y_j/2)$，即自由度 $m - (j - 1)$ 的实卡方，$j = 1, dots, p$。于是：

#thm("5.5.1")[设实 $p times p$ 正定矩阵 $W$ 具有 (5.5.4) 的实 Wishart 密度，$W = T T'$（$T$ 对角元正的下三角矩阵）。则非对角元 $t_(i j)$（$i > j$）相互独立且为实标准正态；对角元平方 $t_(j j)^2$（$j = 1, dots, p$）独立，服从自由度为 $m - (j - 1)$ 的实卡方；$t_(j j)^2$ 与 $t_(i j)$ 相互独立。]

#cor("5.5.1")[设 $W ~ W_p (m, sigma^2 I)$（$sigma^2 > 0$ 实标量），$W = T T'$。则 $t_(j j)$ 相互独立，$t_(i j)$（$i > j$）相互独立，且所有 $t_(j j), t_(i j)$ 相互独立；$t_(j j)^2/sigma^2 ~ chi_(m - (j - 1))^2$，$t_(i j) ~ N(0, sigma^2)$（$i > j$）。]

#heading(level: 3, outlined: true, bookmarked: true)[5.5a.2　复情形 Wishart 矩阵的三角化]

设复 Wishart 矩阵 $tilde(W) ~ tilde(W)_p (m, Sigma)$，$Sigma = I$ 时密度为 (5.5a.4)。作三角化 $tilde(W) = tilde(T) tilde(T)^*$，$tilde(T)$ 对角元 $t_(j j) > 0$ 实，得：

#thm("5.5a.1")[复 Wishart 密度 (5.5a.4) 下，三角化 $tilde(W) = tilde(T) tilde(T)^*$ 的对角元平方 $t_(j j)^2$ 独立，服从自由度为 $m - (j - 1)$ 的复域卡方（参数 $alpha = m - (j - 1), beta = 1$）；非对角元 $tilde(t)_(i j)$（$i > j$）相互独立，服从复标准正态；所有对角与非对角元素相互独立。]

#heading(level: 3, outlined: true, bookmarked: true)[5.5.3　来自 $p$ 元 Gaussian 总体的样本与 Wishart 密度]

设 $X_1, dots, X_n$ 为来自 $N_p (mu, Sigma)$（$Sigma > O$）的容量 $n$ 简单随机样本，样本乘积和矩阵 $S = (X - overline(X))(X - overline(X))' = Z_(n-1) Z_(n-1)'$（见 4.6 节）。由定理 4.6.1，$overline(X)$ 与 $S$ 独立；变换得 $S$ 的密度为

#thm("5.5.2")[设 $X_1, dots, X_n$ 为来自实 $N_p (mu, Sigma)$（$Sigma > O$）的容量 $n$ 简单随机样本，$S = sum_(j=1)^n (X_j - overline(X))(X_j - overline(X))'$。则 $S$ 服从自由度为 $m = n - 1$、参数矩阵为 $Sigma$ 的实 Wishart 分布：$S ~ W_p (n - 1, Sigma)$。]

#thm("5.5a.2")[设 $tilde(X)_j ~ tilde(N)_p (tilde(mu), Sigma)$（$Sigma > O$），$j = 1, dots, n$ 独立同分布，$tilde(S) = sum_(j=1)^n (tilde(X)_j - overline(tilde(X)))(tilde(X)_j - overline(tilde(X)))^*$。则 $tilde(S) ~ tilde(W)_p (n - 1, Sigma)$。]

#heading(level: 3, outlined: true, bookmarked: true)[5.5.4　Wishart 分布的若干性质：实情形]

#thm("5.5.3, 5.5a.3")[设 $S_j ~ W_p (m_j, Sigma)$（$Sigma > O$）相互独立，$j = 1, dots, k$。则 $sum_(j=1)^k S_j ~ W_p (sum_(j=1)^k m_j, Sigma)$。复情形 $tilde(S)_j ~ tilde(W)_p (m_j, Sigma)$ 独立时，$sum tilde(S)_j ~ tilde(W)_p (sum m_j, Sigma)$。]

#thm("5.5.4, 5.5a.4")[设 $S ~ W_p (m, Sigma)$，$U = A S A'$（$|A| != 0$）。则 $U ~ W_p (m, A Sigma A')$。复情形 $tilde(S) ~ tilde(W)_p (m, Sigma)$，$tilde(U) = A tilde(S) A^* ~ tilde(W)_p (m, A Sigma A^*)$（$A$ 可为实或复非奇异矩阵）。]

#thm("5.5.5, 5.5a.5")[设 $X_j ~ N_p (mu, Sigma)$（$Sigma > O$），$j = 1, dots, n$ 独立同分布，$S$ 为样本乘积和矩阵；$B$ 为 $q times p$（$q <= p$）满秩 $q$ 常矩阵。则 $B S B' ~ W_q (n - 1, B Sigma B')$。复情形 $B tilde(S) B^* ~ tilde(W)_q (n - 1, B Sigma B^*)$。]

#heading(level: 3, outlined: true, bookmarked: true)[5.5.5　广义方差]

Wilks 把 $|Sigma|$ 称为广义方差或散布平方（整体散布的度量）。第一作者指出以行列式为零判断无散布会违反基本条件（矩阵奇异时行列式为零但未必无散布），建议取 $Sigma$ 的范数（如 $max_(i, j) |sigma_(i j)|$ 或最大特征值）。样本广义方差为 $|S|$。对 $S ~ W_p (m, Sigma)$，$S$ 的 $h$ 阶行列式矩为
#eqn("5.5.13", $ EE[|S|^h] = 2^(m h) |Sigma|^h (Gamma_p (m/2 + h))/(Gamma_p (m/2)), quad "Re"(m/2 + h) > (p - 1)/2, $)
且
#eqn("5.5.14", $ EE[|(2 Sigma)^(-1) S|^h] = product_(j=1)^p EE[y_j^h], $)
其中 $y_j$ 为独立实标量 gamma 变量，参数 $(m/2 - (j - 1)/2, 1)$，$j = 1, dots, p$。复情形：
#eqn("5.5a.9", $ EE[|det((Sigma)^(-1) tilde(S))|^h] = [Gamma_tilde_p (m + h)]/[Gamma_tilde_p (m)] = product_(j=1)^p EE[tilde(y)_j^h], $)
其中 $tilde(y)_j$ 为独立实标量 gamma 变量，参数 $(m - (j - 1), 1)$。

#thm("5.5.6, 5.5a.6")[设 $S ~ W_p (m, Sigma)$（$Sigma > O$），$|S|$ 为广义方差。则 $|(2 Sigma)^(-1) S|$ 具有结构表示 $|(2 Sigma)^(-1) S| = product_(j=1)^p y_j$，其中 $y_j$ 独立，为参数 $(m/2 - (j - 1)/2, 1)$ 的实 gamma 变量；等价地 $EE[|Sigma^(-1) S|^h] = product_(j=1)^p EE[z_j^h]$，$z_j$ 为自由度 $m - (j - 1)$ 的独立实卡方。复情形 $tilde(S) ~ tilde(W)_p (m, Sigma)$ 下，$|det(Sigma^(-1) tilde(S))| = product_(j=1)^p tilde(y)_j$，$tilde(y)_j$ 独立，为参数 $(m - (j - 1), 1)$ 的实 gamma 或复域自由度 $m - (j - 1)$ 的卡方。]

#heading(level: 3, outlined: true, bookmarked: true)[5.5.6　逆 Wishart 分布]

若 $S ~ W_p (m, Sigma)$，则由定理 1.6.6，$d S = |U|^(-(p+1)) d U$（$U = S^(-1)$），复情形 $d tilde(S) = |det(tilde(U) tilde(U)^*)|^(-p) d tilde(U)$。于是：

#thm("5.5.7, 5.5a.7")[设 $S ~ W_p (m, Sigma)$，$U = S^(-1)$。则 $U$ 的密度为
#eqn("5.5.15", $ g(U) = (|U|^(-(m + p + 1)/2) e^(-1/2 "tr"(Sigma^(-1) U^(-1))))/(2^(m p/2) Gamma_p (m/2) |Sigma|^(m/2)), quad U > O, $)
其他处为零。复情形 $tilde(S) ~ tilde(W)_p (m, Sigma)$，$tilde(U) = tilde(S)^(-1)$ 的密度为
#eqn("5.5a.10", $ tilde(g)(tilde(U)) = (|det(tilde(U))|^(-m - p) e^(-"tr"(Sigma^(-1) tilde(U)^(-1))))/(Gamma_tilde_p (m) |det(Sigma)|^m), quad tilde(U) = tilde(U)^* > O. $)]

#heading(level: 3, outlined: true, bookmarked: true)[5.5.7　Wishart 矩阵的边缘分布]

设 $S ~ W_p (m, Sigma)$，把 $S, Sigma$ 分为 2×2 块（$S_11$ 为 $r times r$）。令 $T^* = "diag"(T_11^*, O)$，则 Laplace 变换为 $|I_r + 2 Sigma_11 T_11^*|^(-m/2)$，故 $S_11 ~ W_r (m, Sigma_11)$；同理 $S_22 ~ W_(p-r) (m, Sigma_22)$。于是：

#thm("5.5.8, 5.5a.8")[设 $S ~ W_p (m, Sigma)$，$Sigma > O$。若 $S, Sigma$ 如上 2×2 分块，则 $S_11 ~ W_r (m, Sigma_11)$，$S_22 ~ W_(p-r) (m, Sigma_22)$。复情形 $tilde(S)_11 ~ tilde(W)_r (m, Sigma_11)$，$tilde(S)_22 ~ tilde(W)_(p-r) (m, Sigma_22)$。]

#cor("5.5.2, 5.5a.2")[设 $S ~ W_p (m, Sigma)$。若分块中 $Sigma_12 = O$，则 $S_11$ 与 $S_22$ 独立，分别服从 $W_r (m, Sigma_11)$ 与 $W_(p-r) (m, Sigma_22)$。对 $k times k$ 分块，若 $Sigma_(i j) = O$（$i != j$），则各对角块 $S_(j j)$ 独立，服从 $W_(p_j) (m, Sigma_(j j))$（$p_1 + dots.c + p_k = p$）。复情形 $tilde(S)_(j j)$ 独立，服从 $tilde(W)_(p_j) (m, Sigma_(j j))$。]

进一步，令 $U_1 = S_11 - S_12 S_22^(-1) S_21$，$U_2 = S_22 - S_21 S_11^(-1) S_12$，则 $S_11, S_12, S_22$ 分解表明 $U_2$ 具有 Wishart 分布 $W_(p-r) (m - r, Sigma_22 - Sigma_21 Sigma_11^(-1) Sigma_12)$，$U_1$ 具有 Wishart 分布 $W_r (m - (p - r), Sigma_11 - Sigma_12 Sigma_22^(-1) Sigma_21)$，且 $U_2$、$S_11$、$S_11^(-1/2) S_12$ 相互独立；类似地 $U_1$、$S_22$、$S_22^(-1/2) S_21$ 相互独立。因此：

#thm("5.5.9, 5.5a.9")[设 $S ~ W_p (m, Sigma)$，$Sigma > O$，$m >= p$，按 2×2 分块且 $S_11$ 为 $r times r$。令 $U_1 = S_11 - S_12 S_22^(-1) S_21$，则
#eqn("5.5.17", $ U_1 ~ W_r (m - (p - r), Sigma_11 - Sigma_12 Sigma_22^(-1) Sigma_21). $)
复情形 $tilde(S) ~ tilde(W)_p (m, Sigma)$ 下，$tilde(U)_1 = tilde(S)_11 - tilde(S)_12 tilde(S)_22^(-1) tilde(S)_21$ 服从
#eqn("5.5a.11", $ tilde(U)_1 ~ tilde(W)_r (m - (p - r), Sigma_11 - Sigma_12 Sigma_22^(-1) Sigma_21). $)
对 $U_2$ 有类似密度。]

#exmp("5.5.1")[设 $3 times 3$ 矩阵 $S ~ W_3 (5, Sigma)$，$Sigma = mat(2, -1, 0; -1, 3, 1; 0, 1, 3)$，按 $S_11$ 为 $2 times 2$ 分块，求 $Y_1 = S_22 - S_21 S_11^(-1) S_12$、$Y_2 = S_22$、$Y_3 = S_11$ 的分布。]

#sol[
  $Y_1$ 为标量 $y_1$，$B = Sigma_22 - Sigma_21 Sigma_11^(-1) Sigma_12 = 3 - 2/5 = 13/5$，$Y_1 ~ W_1 (5 - 2, 13/5)$，密度为 $y_1^(3/2 - 1) e^(-y_1/(2(13/5)))/(2^(3/2)(13/5)^(3/2) Gamma(3/2))$，$0 <= y_1 < infinity$。$Y_2 = S_22 ~ W_1 (5, 3)$，密度为 $y_2^(5/2 - 1) e^(-y_2/6)/(2^(5/2) 3^(5/2) Gamma(5/2))$，$0 <= y_2 < infinity$。$Y_3 = S_11 ~ W_2 (5, Sigma_11)$，密度为 $|S_11|^(5/2 - 3/2) e^(-1/2 "tr"(Sigma_11^(-1) S_11))/(2^5 Gamma_2 (5/2) |Sigma_11|^(5/2))$，$S_11 > O$；其中 $|Sigma_11| = 5$，$Sigma_11^(-1) = 1/5 mat(3, 1; 1, 2)$，并写出二次型。
]

#exmp("5.5a.1")[设 $3 times 3$ Hermitian 正定矩阵 $tilde(S)$ 具有自由度 $m = 5$、参数 $Sigma = mat(3, -i, 0; i, 2, i; 0, -i, 2)$ 的复 Wishart 密度，按 2×2 分块，求 $tilde(Y)_1, tilde(Y)_2, tilde(Y)_3$ 的密度。]

#sol[计算 $B = Sigma_22 - Sigma_21 Sigma_11^(-1) Sigma_12 = 2 - 2/5 = 8/5$，$B^(-1) = 5/8$，$Sigma_11^(-1) = 1/5 mat(2, -i; i, 3)$。则 $y_1 = tilde(Y)_1$ 的密度为 $y_1^2 e^{-(5/8) y_1}/((5/8)^3 Gamma(3))$，$0 <= y_1 < infinity$；$y_2 = tilde(Y)_2$ 的密度为 $y_2^4 e^{-y_2/2}/(2^5 Gamma(5))$，$0 <= y_2 < infinity$；$tilde(Y)_3 = tilde(S)_11$ 的密度为 $|det(tilde(S)_11)|^(5 - 2) e^(-"tr"(Sigma_11^(-1) tilde(S)_11))/(|det(Sigma_11)|^5 Gamma_tilde_2 (5))$。]

#heading(level: 3, outlined: true, bookmarked: true)[5.5.8　与几何概率问题的联系]

Wishart 矩阵表示 $S = Z_(n - 1) Z_(n - 1)'$ 中 $p$ 个线性无关的 $1 times (n - 1)$ 行向量按顺序构成凸包并确定 $(n - 1)$ 维欧氏空间中的 $p$ 平行多面体（$n - 1 >= p$）。其体积为 $v = |Z_(n - 1) Z_(n - 1)'|^(1/2) = |S|^(1/2)$，其中 $S ~ W_p (n - 1, Sigma)$，即体积为广义方差 $|S|$ 的正平方根。随机体积在 $p$ 个随机点均匀、1 型 beta、2 型 beta 与 gamma 分布时的分布见 Mathai (1999) 第 4 章。

#heading(level: 2, outlined: true, bookmarked: true)[5.6　样本相关系数的分布]

取 $p = 2$ 的 Wishart 密度 (5.5.10)，为方便令自由度参数 $n - 1 = m$。此时 $|S| = s_11 s_22 (1 - r^2)$，$r$ 为样本相关系数，
#eqn("5.6.1", $ f_2 (S) = f_2 (s_11, s_22, r) = ([s_11 s_22 (1 - r^2)]^((m - 3)/2) e^(-1/2 "tr"(Sigma^(-1) S)))/(2^m [sigma_11 sigma_22 (1 - rho^2)]^(m/2) Gamma_2 (m/2)), $)
其中 $rho$ 为总体相关系数，$|Sigma| = sigma_11 sigma_22 - sigma_12^2 = sigma_11 sigma_22 (1 - rho^2)$，$Gamma_2 (m/2) = pi^(1/2) Gamma(m/2) Gamma((m - 1)/2)$，$-1 < rho < 1$，$Sigma^(-1) = 1/(sigma_11 sigma_22(1 - rho^2)) mat(sigma_22, -sigma_12; -sigma_12, sigma_11)$。令 $x_1 = s_11/sigma_11$，$x_2 = s_22/sigma_22$，$d s_12 = sqrt(s_11 s_22) d r$，逐次积分后得 $r$ 的密度：
#eqn("5.6.3", $ f_r (r) = (2^(m - 2)(1 - rho^2)^(m/2))/(Gamma(m - 1) pi) (1 - r^2)^((m - 3)/2) sum_(k=0)^infinity ((2 r rho)^k)/(k!) Gamma((m + k)/2), quad -1 <= r <= 1, $)
$m = n - 1$。当 $rho = 0$ 时，
#eqn("5.6.4", $ f_r (r) = (2^(m - 2) Gamma^2 (m/2))/(Gamma(m - 1) pi) (1 - r^2)^((m - 1)/2 - 1) = (Gamma(m/2))/(sqrt(pi) Gamma((m - 1)/2)) (1 - r^2)^((m - 3)/2), quad -1 <= r <= 1, $)
$m = n - 1 >= 2$。利用倍乘公式可得此简化。

#heading(level: 3, outlined: true, bookmarked: true)[5.6.1　特殊情形 $rho = 0$]

如上，$rho = 0$ 时 $f_r (r) = Gamma(m/2)/(sqrt(pi) Gamma((m - 1)/2)) (1 - r^2)^((m - 3)/2)$，$-1 <= r <= 1$，$m = n - 1 >= 2$。

#heading(level: 3, outlined: true, bookmarked: true)[5.6.2　复相关系数与偏相关系数]

设 $X' = (x_1, X_((2))')$，$X_((2))' = (x_2, dots, x_p)$，协方差矩阵 $Sigma > O$ 相应分块为 $Sigma = mat(sigma_11, Sigma_12; Sigma_21, Sigma_22)$。$x_1$ 对 $X_((2))$ 的线性回归为 $x_1 = Sigma_12 Sigma_22^(-1) X_((2)) + epsilon$。复相关系数 $rho_(1.(2 dots p))$ 定义为 $x_1$ 与最佳线性预测子 $b' X_((2))$ 的相关系数；由 (5.6.11)
#eqn("5.6.11", $ rho_(1.(2 dots p))^2 = ("Cov"(x_1, b' X_((2))))^2/("Var"(x_1) "Var"(b' X_((2)))) = (Sigma_12 Sigma_22^(-1) Sigma_21)/sigma_11, $)
样本复相关系数为 $r_(1.(2 dots p))^2 = S_12 S_22^(-1) S_21/s_11$，其中 $S$ 相应分块。

#thm("5.6.2")[$x_1$ 与 $x_2, dots, x_p$ 之间的复相关 $rho_(1.(2 dots p))$ 也是 $x_1$ 与其最佳线性预测子（即 $x_1$ 对 $x_2, dots, x_p$ 的线性回归）之间的相关。]

注意上述性质未假定正态性，对任意二阶矩存在的总体成立。

#heading(level: 3, outlined: true, bookmarked: true)[5.6.3　$rho_(1.(2 dots p))$ 的不同推导]

由 $X$ 的正态性，给定 $X_((2))$ 时 $x_1$ 的条件期望为线性回归，$EE[x_1 | X_((2))] = mu_1 + Sigma_12 Sigma_22^(-1)(X_((2)) - mu_((2)))$；复相关系数的平方等于回归所解释的方差比例 $Sigma_12 Sigma_22^(-1) Sigma_21/sigma_11$。这也可由特征值问题（典型相关）导出。

#heading(level: 3, outlined: true, bookmarked: true)[5.6.4　样本复相关系数的分布性质]

由 (5.6.7) 及分块行列式，
#eqn("5.6.12", $ 1 - r_(1.(2 dots p))^2 = 1 - (s_11^(-1) S_12 S_22^(-1) S_21) = (s_11 - S_12 S_22^(-1) S_21)/(s_11) = (|S|)/(|S_22| s_11). $)
令 $u = 1 - r_(1.(2 dots p))^2 = |S|/(|S_22| s_11)$。对 $S ~ W_p (m, Sigma)$（$m = n - 1$，总体为 Gaussian），任意 $h$ 阶矩为
#ceq($ EE[u^h] = 1/(2^(m p/2) |Sigma|^(m/2) Gamma_p (m/2)) integral_(S > O) u^h |S|^((m - p - 1)/2) e^(-1/2 "tr"(Sigma^(-1) S)) d S. $)
利用 $s_11^(-h) = 1/(Gamma(h)) integral_0^infinity x^(h - 1) e^(-s_11 x) d x$ 与 $|S_22|^(-h) = 1/(Gamma_(p_2)(h)) integral_(X_2 > O) |X_2|^(h - (p_2+1)/2) e^(-"tr"(S_22 X_2)) d X_2$（$p_2 = p - 1$，$p_1 = 1$），把问题转化为带修正参数的矩阵变量 gamma 积分。在零假设 $H_0 : rho_(1.(2 dots p)) = 0$ 下，$Sigma_12 = O$，积分分解为 $x$ 部分与 $X_2$ 部分，计算得
#eqn("5.6.14", $ EE[u^h | H_0] = (Gamma(m/2))/(Gamma(m/2 - (p - 1)/2)) (Gamma(m/2 - (p - 1)/2 + h))/(Gamma(m/2 + h)), quad "Re"(h) > -(m/2) + (p - 1)/2, $)
这是参数 $(m/2 - (p - 1)/2, (p - 1)/2)$ 的实标量 1 型 beta 变量的 $h$ 阶矩。于是：

#thm("5.6.3")[当总体为 $p$ 元 Gaussian 分布（参数 $mu, Sigma > O$）且总体复相关系数 $rho_(1.(2 dots p)) = 0$ 时，样本复相关系数 $r_(1.(2 dots p))$ 满足 $u = 1 - r_(1.(2 dots p))^2 ~ "beta-1"(m/2 - (p - 1)/2, (p - 1)/2)$；从而 $v = u/(1 - u) = (1 - r_(1.(2 dots p))^2)/r_(1.(2 dots p))^2 ~ "beta-2"(m/2 - (p - 1)/2, (p - 1)/2)$，$w = (1 - u)/u = r_(1.(2 dots p))^2/(1 - r_(1.(2 dots p))^2) ~ "beta-2"((p - 1)/2, m/2 - (p - 1)/2)$，其密度为
#eqn("5.6.15", $ f_w (w) = (Gamma(m/2))/(Gamma(m/2 - (p - 1)/2) Gamma((p - 1)/2)) w^((p - 1)/2 - 1)(1 + w)^(-m/2), quad 0 <= w < infinity, $)
其他处为零。]

因有 $F$ 表，可把上述 2 型 beta 密度化为 $F$ 密度：令 $w = ((p - 1)/(m - p + 1)) F$，$F ~ F_(p - 1, m - p + 1)$，密度为
#eqn("5.6.16", $ f_F (F) = (Gamma(m/2))/(Gamma((p - 1)/2) Gamma(m/2 - (p - 1)/2)) ((p - 1)/(m - p + 1))^((p - 1)/2) F^((p - 1)/2 - 1) (1 + ((p - 1)/(m - p + 1)) F)^(-m/2), quad 0 <= F < infinity. $)
检验 $H_0 : rho_(1.(2 dots p)) = 0$ 时，计算 $F_(p - 1, m - p + 1) = ((m - p + 1)/(p - 1)) w$，$w = r_(1.(2 dots p))^2/(1 - r_(1.(2 dots p))^2)$，若观测值 $>= F_(p - 1, m - p + 1, alpha)$ 则在显著性水平 $alpha$ 拒绝 $H_0$。

#note("5.6.1")[以定理 5.6.3 为起点，利用实标量 1 型 beta、2 型 beta、$F$ 与 gamma 变量间的各种联系，可得样本复相关系数相关函数分布的许多结果。]

#heading(level: 3, outlined: true, bookmarked: true)[5.6.5　偏相关系数]

偏相关是消除其他变量线性回归影响后两变量残差之间的相关。设实向量 $X' = (x_1, x_2, X_((3))')$，$X_((3))' = (x_3, dots, x_p)$，协方差矩阵 $Sigma > O$ 分块为 $Sigma = mat(sigma_11, sigma_12, Sigma_13; sigma_21, sigma_22, Sigma_23; Sigma_31, Sigma_32, Sigma_33)$，其中 $X_((3))$ 为 $(p - 2) times 1$。令 $EE[X] = O$。$x_1$ 对 $X_((3))$ 的回归为 $Sigma_13 Sigma_33^(-1) X_((3))$，残差 $e_1 = x_1 - Sigma_13 Sigma_33^(-1) X_((3))$；$x_2$ 对 $X_((3))$ 的回归为 $Sigma_23 Sigma_33^(-1) X_((3))$，残差 $e_2 = x_2 - Sigma_23 Sigma_33^(-1) X_((3))$。计算得
#ceq($ "Var"(e_1) = sigma_11 - Sigma_13 Sigma_33^(-1) Sigma_31, quad "Var"(e_2) = sigma_22 - Sigma_23 Sigma_33^(-1) Sigma_32, quad "Cov"(e_1, e_2) = sigma_12 - Sigma_13 Sigma_33^(-1) Sigma_32. $)
$e_1$ 与 $e_2$ 的相关系数即偏相关系数 $rho_(12.(3 dots p))$：
#eqn("5.6.17", $ rho_(12.(3 dots p))^2 = ([sigma_12 - Sigma_13 Sigma_33^(-1) Sigma_32]^2)/([sigma_11 - Sigma_13 Sigma_33^(-1) Sigma_31][sigma_22 - Sigma_23 Sigma_33^(-1) Sigma_32]). $)
相应样本偏相关系数为
#eqn("5.6.18", $ r_(12.(3 dots p))^2 = ([s_12 - S_13 S_33^(-1) S_32]^2)/([s_11 - S_13 S_33^(-1) S_31][s_22 - S_23 S_33^(-1) S_32]), $)
其中样本乘积和矩阵按 $S = mat(s_11, s_12, S_13; s_21, s_22, S_23; S_31, S_32, S_33)$ 分块（$S_33$ 为 $(p - 2) times (p - 2)$）。上述推导未假定正态性，对任意二阶乘积矩存在的总体成立。

#heading(level: 3, outlined: true, bookmarked: true)[习题 5.6]

#numlist((
  [设 $p times p$ 实正定矩阵 $W ~ W_p (m, Sigma)$，$Sigma = I$，按 2×2 分块 $W = mat(W_11, W_12; W_21, W_22)$（$W_11$ 为 $r times r$，$r < p$）。依次对 (1) $W_11$；(2) $W_22$；(3) $W_12$ 积分，显式计算 $W$ 密度的规范化常数。],
  [对复情形重做习题 5.6.1。],
  [设 $p times p$ 实正定矩阵 $W$ 具有自由度 $m >= p$、参数 $Sigma > O$ 的实 Wishart 密度。作变换 $W = T T'$（$T$ 对角元正的下三角矩阵）。在 (1) $Sigma = "diag"(sigma_11, dots, sigma_(p p))$；(2) $Sigma > O$ 一般矩阵时，求 $t_(j j)$ 与 $t_(i j)$（$i > j$）的密度。],
  [对复情形重做习题 5.6.3（复情形 $T$ 的对角元为实正）。],
  [设 $S ~ W_p (m, Sigma)$（$Sigma > O$）。计算实情形 $S^(-1)$ 的密度，并对复情形重复。],
))
