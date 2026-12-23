#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 2, outlined: true, bookmarked: true)[5.7　矩阵变量随机变量的乘积与比的分布]

对标量情形，可自然解释随机或数学变量的乘积与比；对矩阵则需谨慎定义。设 $X_1, X_2$ 为相互独立的 $p times p$ 实对称正定矩阵变量，密度分别为 $f_1 (X_1), f_2 (X_2)$（实值标量函数）。由独立性，联合密度为 $f(X_1, X_2) = f_1 (X_1) f_2 (X_2)$。定义矩阵的对称乘积与对称比：
#ceq($ U_2 = X_2^(1/2) X_1 X_2^(1/2), quad U_1 = X_2^(1/2) X_1^(-1) X_2^(1/2), quad U_3 = X_1^(1/2) X_2^(-1) X_1^(1/2), $)
其中 $X_2^(1/2)$ 为正定平方根。先考虑乘积 $U_2$。固定 $X_2$，作变换 $U_2 = X_2^(1/2) X_1 X_2^(1/2)$，$d X_1 = |X_2|^(-(p+1)/2) d U_2$，于是 $U_2$ 的密度为
#eqn("5.7.1", $ f_(U_2)(U_2) = integral_(X_2 > O) |X_2|^(-(p+1)/2) f_1 (X_2^(-1/2) U_2 X_2^(-1/2)) f_2 (X_2) d X_2. $)
在 $X_1 > O$ 上积分，$f_1 (X_1) = c_1 |X_1|^(alpha - (p+1)/2) e^(-"tr"(B_1 X_1))$，$f_2 (X_2) = c_2 |X_2|^(beta - (p+1)/2) e^(-"tr"(B_2 X_2))$（矩阵变量 gamma 密度），则计算得：

#thm("5.7.1")[设 $X_1, X_2$ 独立，$X_j > O$ 具有矩阵变量 gamma 密度，参数 $(alpha_j, B_j > O)$，$j = 1, 2$。则对称乘积 $U_2 = X_2^(1/2) X_1 X_2^(1/2)$ 具有矩阵变量 gamma 密度，参数 $(alpha_1, B_1^(1/2) B_2 B_1^(1/2))$：
#eqn("5.7.2", $ f_(U_2)(U_2) = (|U_2|^(alpha_1 - (p+1)/2) e^(-"tr"((B_1^(1/2) B_2 B_1^(1/2)) U_2)))/(Gamma_p (alpha_1) |B_1^(1/2) B_2 B_1^(1/2)|^(-alpha_1)), quad U_2 > O. $)
]

类似地，对称比 $U_1 = X_2^(1/2) X_1^(-1) X_2^(1/2)$ 的密度为
#ceq($ f_(U_1)(U_1) = |U_1|^(-alpha_1 - (p+1)/2) |B_1^(1/2) B_2 B_1^(1/2)|^(alpha_2) integral_(X_2 > O) |X_2|^(alpha_1 + beta_2) e^(-"tr"(X_2 B_2) - "tr"(X_2 U_1^(-1) B_1)) d X_2 $)
其指数为 $1/2 [(alpha_2 + (p+1)/2) - (alpha_1 - (p+1)/2)] = -(alpha_1 - alpha_2)/2$，即 $2 * (alpha_2 - alpha_1)/2 = -(alpha_1 - alpha_2)$，故 $U_1$ 具有矩阵变量 2 型 beta 密度，参数 $(alpha_2, alpha_1 - p - 1; I)$ 等。对 $U_3$ 同理。

#note("5.7.1")[矩阵变量 beta 与 gamma 密度的乘积与比在各种变换下（如 $U = B^(1/2) X B^(1/2)$）具有封闭性，可用来构造检验统计量；详见原书 5.7 节的公式 (5.7.4)—(5.7.12)。]

#heading(level: 2, outlined: true, bookmarked: true)[5.8　Dirichlet 模型]

Dirichlet 模型在结构比、份额、浓度比、时间分配等问题中十分有用：若 $p$ 个变量之和为常数（或某个统计量），通常适用 Dirichlet 模型。实标量 1 型 Dirichlet 密度（参数 $alpha_1, dots, alpha_k; alpha_(k+1) > 0$）为
#eqn("5.8.1", $ f(x_1, dots, x_k) = ([product_(j=1)^k x_j^(alpha_j - 1)] [1 - x_1 - dots.c - x_k]^(alpha_(k+1) - 1))/("B"(alpha_1, dots, alpha_k; alpha_(k+1))), $)
$x_j >= 0$，$j = 1, dots, k$，$x_1 + dots.c + x_k <= 1$；其中规范化常数 $B(alpha_1, dots, alpha_k; alpha_(k+1)) = Gamma(alpha_1) dots.c Gamma(alpha_(k+1))/Gamma(alpha_1 + dots.c + alpha_(k+1))$。2 型为
#eqn("5.8.2", $ g(x_1, dots, x_k) = ([product_(j=1)^k x_j^(alpha_j - 1)] [1 + x_1 + dots.c + x_k]^(-alpha)) /("B"(alpha_1, dots, alpha_k; alpha_(k+1))), quad alpha = sum_(j=1)^(k+1) alpha_j, $)
$x_j >= 0$，$1 + x_1 + dots.c + x_k > 0$，$alpha = sum alpha_j$。

#heading(level: 3, outlined: true, bookmarked: true)[5.8.0　Dirichlet 密度的各种导出]

截断的独立 gamma 变量：设 $x_j$ 为参数 $alpha_j$ 的实标量 gamma 变量，$y_j$ 为参数 $alpha_(k+1)$ 的 gamma 变量，全部独立。则 $v = x_1 + dots.c + x_k + y$ 为参数 $sum alpha_j$ 的 gamma 变量，令 $u_j = x_j/v$，得 $u_1, dots, u_k$ 的 1 型 Dirichlet 密度。类似地，独立 1 型 beta 变量 $u_j$ 与 $v_j$ 的比 $y_j = u_j/v_j$ 的联合密度在 $sum alpha_j$ 与 2 型 Dirichlet 间转换。也可由 Dirichlet 积分导出：多维 Dirichlet 积分定义并计算为
#ceq($ integral_(sum x_j <= 1, x_j >= 0) x_1^(alpha_1 - 1) dots.c x_k^(alpha_k - 1)(1 - x_1 - dots.c - x_k)^(alpha_(k+1) - 1) d x_1 dots.c d x_k = (Gamma(alpha_1) dots.c Gamma(alpha_(k+1)))/(Gamma(alpha_1 + dots.c + alpha_(k+1))). $)

#heading(level: 3, outlined: true, bookmarked: true)[5.8.1　实标量 Dirichlet 模型的矩与性质]

对 1 型 Dirichlet 变量，
#eqn("5.8.3", $ EE[x_1^(h_1) dots.c x_k^(h_k)] = ([product_(j=1)^k Gamma(alpha_j + h_j)] [Gamma(alpha_(k+1))])/([product_(j=1)^k Gamma(alpha_j)] Gamma(alpha_(k+1) + h_1 + dots.c + h_k)), $)
仅需条件 $"Re"(alpha_(k+1) + h_1 + dots.c + h_k) > 0$。对 2 型，
#eqn("5.8.4", $ EE[x_1^(h_1) dots.c x_k^(h_k)] = ([product_(j=1)^k Gamma(alpha_j + h_j)] [Gamma(alpha_(k+1) - h_1 - dots.c - h_k)])/([product_(j=1)^k Gamma(alpha_j)] Gamma(alpha_(k+1))), $)
条件 $"Re"(alpha_(k+1) - h_1 - dots.c - h_k) > 0$。

#thm("5.8.1")[设 $x_1, dots, x_k$ 具有参数 $(alpha_1, dots, alpha_k; alpha_(k+1))$ 的实标量 1 型 Dirichlet 密度。则 $u = 1 - x_1 - dots.c - x_k$ 具有参数 $(alpha_(k+1), alpha_1 + dots.c + alpha_k)$ 的实标量 1 型 beta 分布，且 $1 - u = x_1 + dots.c + x_k$ 具有参数 $(alpha_1 + dots.c + alpha_k, alpha_(k+1))$ 的实标量 1 型 beta 分布。]

#thm("5.8.2")[设 $x_1, dots, x_k$ 具有参数 $(alpha_1, dots, alpha_k; alpha_(k+1))$ 的实标量 2 型 Dirichlet 密度。则 $v = (1 + x_1 + dots.c + x_k)^(-1)$ 具有参数 $(alpha_(k+1), alpha_1 + dots.c + alpha_k)$ 的实标量 1 型 beta 分布，且 $1 - v = (x_1 + dots.c + x_k)/(1 + x_1 + dots.c + x_k)$ 具有参数 $(alpha_1 + dots.c + alpha_k, alpha_(k+1))$ 的实标量 1 型 beta 分布。]

#heading(level: 3, outlined: true, bookmarked: true)[扩展 Dirichlet 模型]

设 $x_1, dots, x_k$ 具有扩展 1 型 Dirichlet 密度
#eqn("5.8.6", $ f(x_1, dots, x_k) = (x_1^(alpha_1 - 1) dots.c x_k^(alpha_k - 1) [1 - (x_1/beta_1 + dots.c + x_k/beta_k)]^(alpha_(k+1) - 1))/([beta_1^(alpha_1) dots.c beta_k^(alpha_k)] B(alpha_1, dots, alpha_k; alpha_(k+1))), $)
$x_j >= 0$，$x_1/beta_1 + dots.c + x_k/beta_k <= 1$，$beta_j > 0$。令 $u_j = x_j/beta_j$，则 $u_1, dots, u_k$ 为标准 1 型 Dirichlet，故 $EE[x_1^(h_1) dots.c x_k^(h_k)] = beta_1^(h_1) dots.c beta_k^(h_k) EE[u_1^(h_1) dots.c u_k^(h_k)] = (product_(j=1)^k beta_j^(h_j)) ([product_(j=1)^k Gamma(alpha_j + h_j)] Gamma(alpha_(k+1)))/([product_(j=1)^k Gamma(alpha_j)] Gamma(alpha_(k+1) + h_1 + dots.c + h_k))$，条件是 $alpha_(k+1) + h_1 + dots.c + h_k > 0$。2 型扩展 Dirichlet 密度为
#eqn("5.8.9", $ g(x_1, dots, x_k) = (x_1^(alpha_1 - 1) dots.c x_k^(alpha_k - 1) (1 + x_1/beta_1 + dots.c + x_k/beta_k)^(-alpha) beta_1^(-alpha_1) dots.c beta_k^(-alpha_k))/(B(alpha_1, dots, alpha_k; alpha_(k+1))), $)
$x_j >= 0$，$beta_j > 0$，$alpha = alpha_1 + dots.c + alpha_(k+1)$。令 $v = (1 + x_1/beta_1 + dots.c + x_k/beta_k)^(-1)$，$u_j = (x_j/beta_j)/(1 + sum x_i/beta_i)$，得 1 型标准 Dirichlet 的变换。

#heading(level: 3, outlined: true, bookmarked: true)[5.8.2　一类 Dirichlet 分布的 $G$ 函数结构]

若 $x_j$ 表示一个 $k$ 维向量 $x$ 的临界组成部分，而 $x_1 + dots.c + x_k = 1$ 的总量被分解，则可用 1 型 Dirichlet；若总量不为常数而是随机变量，则用 2 型 Dirichlet。更一般地，设 $X_1, X_2$ 为独立实 $p times p$ 矩阵变量 gamma 变量（参数 $(alpha, B_1), (beta, B_2)$），定义 $U = X_1 + X_2$，则 $U$ 为参数 $(alpha + beta, B_1 + B_2)$ 的矩阵变量 gamma；$V = U^(-1/2) X_1 U^(-1/2)$ 与 $U$ 独立，$V$ 具有矩阵变量 1 型 beta 密度，参数 $(alpha, beta)$；则 $X_1 = U^(1/2) V U^(1/2)$，$X_2 = U^(1/2)(I - V) U^(1/2)$。这给出矩阵变量 beta 分布，实情形参数 $(alpha, beta)$ 的条件为 $alpha > (p - 1)/2, beta > (p - 1)/2$（实矩阵变量情形）。

#heading(level: 3, outlined: true, bookmarked: true)[5.8.3　实 Dirichlet 模型]

Re Dirichlet 模型 $f(x_1, dots, x_k) = C x_1^(alpha_1 - 1) dots.c x_k^(alpha_k - 1)(1 - x_1 - dots.c - x_k)^(gamma - 1)$，$x_j >= 0$，$sum x_j <= 1$，其中 $gamma > 0$。规范化常数为 $C = Gamma(alpha_1 + dots.c + alpha_k + gamma)/(Gamma(alpha_1) dots.c Gamma(alpha_k) Gamma(gamma))$。对 $k = 2$，令 $u = x_1/(x_1 + x_2)$，得 $u$ 与 $v = x_1 + x_2$ 独立：$u ~ "beta-1"(alpha_1, alpha_2)$，其密度为 $u^(alpha_1 - 1)(1 - u)^(alpha_2 - 1)/B(alpha_1, alpha_2)$；$v$ 的密度为 $v^(alpha_1 + alpha_2 - 1)(1 - v)^(gamma - 1)/B(alpha_1 + alpha_2, gamma)$。这称为实 Dirichlet 型的结构分解。

#heading(level: 3, outlined: true, bookmarked: true)[5.8.4　矩阵变量 Dirichlet 模型]

矩阵变量 Dirichlet 密度为
#eqn("5.8.10", $ f(x_1, dots, x_k) = C |x_1|^(alpha_1 - (p+1)/2) dots.c |x_k|^(alpha_k - (p+1)/2) |I - x_1 - dots.c - x_k|^(gamma - (p+1)/2), $)
$x_j = x_j' > O$，$j = 1, dots, k$，$I - x_1 - dots.c - x_k > O$；$C = Gamma_p (gamma + sum alpha_j)/[Gamma_p (gamma) product_(j=1)^k Gamma_p (alpha_j)]$。其矩为
#eqn("5.8.11", $ EE[|x_1|^(h_1) dots.c |x_k|^(h_k)] = (Gamma_p (gamma + sum alpha_j))/(Gamma_p (gamma + sum alpha_j + h_1 + dots.c + h_k)) product_(j=1)^k (Gamma_p (alpha_j + h_j))/(Gamma_p (alpha_j)). $)
类似复 Dirichlet 密度为 $tilde(f)(tilde(x)_1, dots, tilde(x)_k) = tilde(C) product_(j=1)^k |det(tilde(x)_j)|^(alpha_j - p) |I - sum tilde(x)_j|^(gamma - p)$，$tilde(x)_j > O$，$tilde(C) = Gamma_tilde_p (gamma + sum alpha_j)/[Gamma_tilde_p (gamma) product Gamma_tilde_p (alpha_j)]$。

#heading(level: 3, outlined: true, bookmarked: true)[5.8.5　Dirichlet 模型的一些应用]

Dirichlet 模型可用于：市场份额（$k$ 种产品份额之和为 1）、收入分配、多组分系统、随机单纯形上的均匀分布（$alpha_j = 1$）、串并联系统可靠性模型等。更一般的问题如给出模型和指定边缘分布的拟合、用极大似然或矩法估计参数等，原书列出了若干待研究问题。

#exmp("5.8.1")[若函数 $f(X_1, X_2)$ 的规范常数 $c$ 满足 $f(X_1, X_2) = c |X_1|^(alpha_1 - (p+1)/2) |X_2|^(alpha_2 - (p+1)/2) |X_1 + X_2|^(gamma - 1) e^(-"tr"(B_1 X_1 + B_2 X_2))$，$X_1, X_2 > O$，显式计算 $c$。]

#heading(level: 3, outlined: true, bookmarked: true)[5.8.6　伪 Dirichlet 模型]

伪 Dirichlet 模型定义于块对角矩阵，见原书 (5.8.15) 与 (5.8.16)，其规范化常数涉及矩阵变量 gamma 与 beta 函数的乘积。

#heading(level: 2, outlined: true, bookmarked: true)[5.8a　复域中的 Dirichlet 模型]

复 Dirichlet 模型与实情形完全平行：设 $tilde(x)_j = tilde(x)_j^* > O$ 为 $p times p$ Hermitian 正定矩阵，则
#eqn("5.8a.1", $ tilde(f)(tilde(x)_1, dots, tilde(x)_k) = C |det(tilde(x)_1)|^(alpha_1 - p) dots.c |det(tilde(x)_k)|^(alpha_k - p) |det(I - tilde(x)_1 - dots.c - tilde(x)_k)|^(gamma - p), $)
$tilde(x)_j > O$，$I - sum tilde(x)_j > O$。规范常数 $C = Gamma_tilde_p (gamma + sum alpha_j)/[Gamma_tilde_p (gamma) product_(j=1)^k Gamma_tilde_p (alpha_j)]$，其中 $Gamma_tilde_p (alpha) = pi^(p(p-1)/2) Gamma(alpha) Gamma(alpha - 1) dots.c Gamma(alpha - p + 1)$。其矩为
#ceq($ EE[|det(tilde(x)_1)|^(h_1) dots.c |det(tilde(x)_k)|^(h_k)] = (Gamma_tilde_p (gamma + sum alpha_j))/(Gamma_tilde_p (gamma + sum alpha_j + h_1 + dots.c + h_k)) product_(j=1)^k (Gamma_tilde_p (alpha_j + h_j))/(Gamma_tilde_p (alpha_j)). $)

#heading(level: 3, outlined: true, bookmarked: true)[5.8a.1　复域中的 2 型 Dirichlet 模型]

复 2 型 Dirichlet 密度为
#ceq($ tilde(g)(tilde(x)_1, dots, tilde(x)_k) = (product_(j=1)^k |det(tilde(x)_j)|^(alpha_j - p) |det(I + tilde(x)_1 + dots.c + tilde(x)_k)|^(-(sum alpha_j + gamma)))/(Gamma_tilde_p (gamma) product_(j=1)^k Gamma_tilde_p (alpha_j)) times Gamma_tilde_p (sum alpha_j + gamma), $)
其中 $tilde(x)_j > O$；令 $tilde(v) = (I + tilde(x)_1 + dots.c + tilde(x)_k)^(-1)$，$tilde(u)_j = tilde(v)^(1/2) tilde(x)_j tilde(v)^(1/2)$，则 $tilde(u)_1, dots, tilde(u)_k, I - sum tilde(u)_j$ 具有复 Dirichlet 分布。

#heading(level: 3, outlined: true, bookmarked: true)[习题 5.7]

#numlist((
  [设 $X_1, X_2$ 为独立实 $p times p$ 正定矩阵变量，分别服从参数 $(alpha_1, B_1), (alpha_2, B_2)$ 的矩阵变量 gamma 分布。证明对称乘积 $U_2 = X_2^(1/2) X_1 X_2^(1/2)$ 的密度为 (5.7.2)。],
  [对复情形重做习题 5.7.1，求复矩阵变量 gamma 变量的对称乘积密度。],
  [设 $X_1, X_2$ 为独立实 $p times p$ 正定矩阵变量 gamma 分布参数 $(alpha_1, I)$ 与 $(alpha_2, I)$。求对称比 $U_1 = X_2^(1/2) X_1^(-1) X_2^(1/2)$ 的密度并识别其为矩阵变量 2 型 beta。],
  [设 $X_1, X_2$ 如习题 5.7.3，求 $U_3 = X_1^(1/2) X_2^(-1) X_1^(1/2)$ 的密度。],
  [证明：若 $S ~ W_p (m, Sigma)$，则 $B^(1/2) S B^(1/2) ~ W_p (m, B^(1/2) Sigma B^(1/2))$（$B > O$）。],
  [设 $X_j$ 为独立 Wishart 矩阵，讨论线性组合 $sum X_j$ 的分布。],
))

#heading(level: 3, outlined: true, bookmarked: true)[习题 5.8]

#numlist((
  [通过逐个变量积分导出 (5.8.2) 中的规范化常数。],
  [利用变换 (5.8.3) 导出实情形 1 型 Dirichlet 的规范化常数。],
  [利用 (5.8.6) 中的变换导出实情形 2 型 Dirichlet 的规范化常数。],
  [导出 (5.8.9) 与 (5.8.12) 中扩展 Dirichlet 模型的规范化常数。],
  [对模型 (5.8.12) 计算 $EE[x_1^(h_1) dots.c x_k^(h_k)]$ 并说明条件。],
  [导出 (5.8.18) 中规范化常数。],
  [将本题各题推广到复域，计算复 Dirichlet 模型的矩与规范化常数。],
  [设 $p times p$ 实矩阵变量 $X_1, X_2 > O$ 服从独立矩阵变量 gamma 分布；证明 $V = (X_1 + X_2)^(-1/2) X_1 (X_1 + X_2)^(-1/2)$ 与 $U = X_1 + X_2$ 独立，$V$ 为矩阵变量 1 型 beta，并说明复情形。],
))

#heading(level: 2, outlined: true, bookmarked: true)[参考文献]

#reflist[
  #refitem(1)[A. M. Mathai (1993): *A Handbook of Generalized Special Functions for Statistical and Physical Sciences*, Oxford University Press, Oxford.]
  #refitem(2)[A. M. Mathai (1999): *An Introduction to Geometrical Probability: Distributional Aspects with Applications*, Gordon and Breach, Amsterdam.]
  #refitem(3)[A. M. Mathai and H. J. Haubold (2008): *Special Functions for Applied Scientists*, Springer, New York.]
  #refitem(4)[A. M. Mathai, R. K. Saxena and H. J. Haubold (2010): *The H-Function: Theory and Applications*, Springer, New York.]
  #refitem(5)[A. M. Mathai and S. B. Provost (2006): *Quadratic Forms in Random Variables*, Dekker, New York.]
  #refitem(6)[A. M. Mathai, S. B. Provost and T. Hayakawa (1995): *Bilinear Forms and Zonal Polynomials*, Springer, New York.]
  #refitem(7)[R. J. Muirhead (1982): *Aspects of Multivariate Statistical Theory*, Wiley, New York.]
  #refitem(8)[T. W. Anderson (2003): *An Introduction to Multivariate Statistical Analysis*, 3rd ed., Wiley, Hoboken.]
]
