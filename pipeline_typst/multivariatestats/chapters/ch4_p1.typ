#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 2, outlined: true, bookmarked: true)[4.1　引言]

本章依赖第 1 章的若干结果。将引入实矩阵变量 Gaussian 积分与复矩阵变量 Gaussian 积分，并由此在实域与复域中得到矩阵变量 Gaussian 密度，其特例即多元 Gaussian（正态）密度。

沿用第 1 章记号：标量变量（数学变量与随机变量）用小写字母，向量/矩阵变量用大写字母，复变量加波浪号。此外采用如下记号：除另作说明外，本章出现的矩阵均为 $p times p$ 实正定或 Hermitian 正定矩阵。$X > O$ 表示 $p times p$ 实对称矩阵 $X$ 正定；$tilde(X) > O$ 表示复域中 $p times p$ 矩阵 $tilde(X)$ Hermitian（即 $tilde(X) = tilde(X)^*$）且正定。$O < A < X < B$ 表示 $p times p$ 实正定矩阵满足 $A > O$、$B > O$、$X > O$、$X - A > O$、$B - X > O$。$integral_X f(X) d X$ 表示实值标量函数 $f(X)$ 在 $X$ 的整个定义域上积分，其中 $d X$ 表示 $X$ 中所有不同元素微分的楔积。若 $X = (x_(i j))$ 为实 $p times q$ 矩阵，$x_(i j)$ 为不同实标量变量，则 $d X = d x_11 ∧ d x_12 ∧ dots.c ∧ d x_(p q)$。若 $X = X'$ 为 $p times p$ 实对称矩阵，则 $d X = product_(i >= j) d x_(i j) = product_(i <= j) d x_(i j)$，只涉及 $p(p + 1)/2$ 个微分元素。取楔积时元素可按任意方便顺序排列，但计算完成前必须保持该顺序。若 $tilde(X) = X_1 + i X_2$，$X_1, X_2$ 为实 $p times q$ 矩阵，$i = sqrt(-1)$，则定义 $d tilde(X) = d X_1 ∧ d X_2$。$integral_(A < tilde(X) < B) f(tilde(X)) d tilde(X)$ 表示复矩阵自变量 $tilde(X)$ 的实值标量函数在满足 $A > O$、$tilde(X) > O$、$B > O$、$tilde(X) - A > O$、$B - tilde(X) > O$（均 Hermitian 正定）的所有 $p times p$ 矩阵 $tilde(X)$ 上积分，其中 $A, B$ 为常矩阵（不含 $tilde(X)$ 的元素）。实情形对应积分记作 $integral_(A < X < B) f(X) d X$。

#heading(level: 2, outlined: true, bookmarked: true)[4.2　实矩阵变量与多元 Gaussian 分布]

设 $X = (x_(i j))$ 为 $p times q$ 矩阵，$x_(i j)$ 为不同实变量。对任何实矩阵 $X$（方阵或矩形），$"tr"(X X') = "tr"(X' X) = sum_(i=1)^p sum_(j=1)^q x_(i j)^2$，即 $X$ 全部元素的平方和；注意 $X X'$ 不必等于 $X' X$。复情形中 $"tr"(tilde(X) tilde(X)^*) = sum_(i=1)^p sum_(j=1)^q |tilde(x)_(i j)|^2$，其中若 $tilde(x)_(r s) = x_(r s 1) + i x_(r s 2)$，则 $|tilde(x)_(r s)|^2 = x_(r s 1)^2 + x_(r s 2)^2$。考虑实矩形 $p times q$ 矩阵 $X$ 上的积分：
#ceq($ I_1 = integral_X e^(-"tr"(X X')) d X = integral_X e^(-sum_(i=1)^p sum_(j=1)^q x_(i j)^2) d X = product_(i, j) integral_(-infinity)^infinity e^(-x_(i j)^2) d x_(i j) = (sqrt(pi))^(p q) = pi^(p q/2), quad "(i)" $)
#eqn("", $ I_2 = integral_X e^(-1/2 "tr"(X X')) d X = (2 pi)^(p q/2). quad "(ii)" $)
设 $A > O$ 为 $p times p$、$B > O$ 为 $q times q$ 常正定矩阵，可定义唯一正定平方根 $A^(1/2)$、$B^(1/2)$；下面只需表示 $A = A_1 A_1'$、$B = B_1 B_1'$，其中 $A_1, B_1$ 非奇异。对 $m times n$ 实矩阵 $X$，考虑
#ceq($ "tr"(A X B X') = "tr"(A^(1/2) A^(1/2) X B^(1/2) B^(1/2) X') = "tr"(A^(1/2) X B^(1/2) B^(1/2) X' A^(1/2)) = "tr"(Y Y'), quad Y = A^(1/2) X B^(1/2). quad "(iii)" $)
这里用了性质：只要 $P Q$ 与 $Q P$ 有定义，就有 $"tr"(P Q) = "tr"(Q P)$。又若 $Y = (y_(i j))$，则 $"tr"(Y Y') = sum_(i=1)^p sum_(j=1)^q y_(i j)^2$。当 $Y$ 为 $p times q$（$p <= q$）满秩 $p$ 时 $Y Y'$ 实正定。由结果 1.6.4，
#eqn("", $ Y = A^(1/2) X B^(1/2) => d Y = |A|^(q/2) |B|^(p/2) d X => d X = |A|^(-q/2) |B|^(-p/2) d Y. quad "(iv)" $)
令
#eqn("4.2.1", $ f_(p, q) (X) = (|A|^(q/2) |B|^(p/2))/((2 pi)^(p q/2)) e^(-1/2 "tr"(A X B X')), quad A > O, B > O, $)
其中 $X = (x_(i j))$，$-infinity < x_(i j) < infinity$。由 "(i)"—"(iv)" 可见 $f_(p, q)(X)$ 是实矩形 $p times q$ 矩阵 $X$ 上的统计密度，称为实矩阵变量 Gaussian 密度。指数中的因子 $1/2$ 是为使常见特例与文献中的实 $p$ 元 Gaussian 分布一致而引入的；从数学观点它并非必要。复情形密度指数中不出现因子 $1/2$，与文献中复情形特例一致。

#note("4.2.1")[若指数中省略因子 $1/2$，则分母中的 $2 pi$ 应换成 $pi$：
#eqn("4.2.2", $ f_(p, q) (X) = (|A|^(q/2) |B|^(p/2))/(pi^(p q/2)) e^(-"tr"(A X B X')), quad A > O, B > O. $)]
当 $p = 1$ 时 $X$ 为 $1 times q$，记 $X = (x_1, dots, x_q)$，$A$ 为 $1 times 1$ 标量；令 $A = 1$，$B = V^(-1)$（$V > O$，$q times q$），则
#eqn("4.2.3", $ f_(1, q)(X) = (1/(pi^(q/2))) e^(-1/2 X V^(-1) X') = 1/((2 pi)^(q/2) |V|^(1/2)) e^(-1/2 X V^(-1) X'), $)
即参数矩阵为 $V$ 的通常实非奇异 Gaussian 密度，$X' ~ N_q (O, V)$。引入位置参数向量 $mu = (mu_1, dots, mu_q)$（等价地把 $X$ 换成 $X - mu$）得
#eqn("4.2.4", $ f_(1, q)(X) = [(2 pi)^(q/2) |V|^(1/2)]^(-1) e^(-1/2 (X - mu) V^(-1)(X - mu)'), quad V > O. $)
当 $q = 1$ 时 $B = 1$，得实 $p$ 元 Gaussian 密度（$X$ 与 $mu$ 现为 $p times 1$ 列向量）：
#eqn("4.2.5", $ f_(p, 1)(X) = |A|^(1/2)/(2 pi)^(p/2) e^(-1/2 (X - mu)' A (X - mu)), quad A > O. $)

#exmp("4.2.1")[显式写出实矩阵变量 Gaussian 密度的指数与规范化常数，其中
#ceq($ X = mat(x_11, x_12, x_13; x_21, x_22, x_23), quad EE[X] = M = mat(1, 0, -1; -1, -2, 0), quad A = mat(1, 1; 1, 2), quad B = mat(1, 1, 1; 1, 2, 1; 1, 1, 3), $)
$x_(i j)$ 为实标量随机变量。]

#sol[
  $A = A'$、$B = B'$。$A$ 的顺序主子式 $|(1)| = 1 > 0$，$|A| = 1 > 0$，故 $A > O$；$B$ 的顺序主子式为 $1 > 0$，$abs(mat(1, 1; 1, 2)) = 1 > 0$，$|B| = 2 > 0$，故 $B > O$。规范化常数为 $|A|^(q/2) |B|^(p/2)/(2 pi)^(p q/2) = (1)^(3/2) (2)^(2/2)/(2 pi)^(6/2) = 1/(4 pi^3)$。令 $Y = X - M = mat(Y_1; Y_2)$，$Y_1 = (x_11 - 1, x_12, x_13 + 1)$，$Y_2 = (x_21 + 1, x_22 + 2, x_23)$。则
  #ceq($ "tr"[A Y B Y'] = Y_1 B Y_1' + 2 Y_1 B Y_2' + 2 Y_2 B Y_2' equiv Q, quad "(i)" $)
  其中 $Q$ 的具体展开为 $Q = Y_1 B Y_1' + 2 Y_1 B Y_2' + 2 Y_2 B Y_2'$，各二次型与双线性型按 $B$ 的元素展开。密度为 $f_(2, 3)(X) = 1/(4 pi^3) e^(-1/2 Q)$。
]

#heading(level: 2, outlined: true, bookmarked: true)[4.2a　矩阵变量 Gaussian 密度：复情形]

复域中矩阵变量 Gaussian 密度的密度为
#eqn("4.2a.2", $ tilde(f)_(p, q)(tilde(X)) = |det(A)|^(q/2) |det(B)|^(p/2)/pi^(p q) e^(-"tr"(A tilde(X) B tilde(X)^*)), quad A = A^* > O, B = B^* > O, $)
其中 $|det(dot)|$ 为行列式的绝对值。$p = 1$、$A = 1$ 时得通常复域多元 Gaussian 密度：
#eqn("4.2a.3", $ tilde(f)_(1, q)(tilde(X)) = |det(B)|/pi^q e^(-(tilde(X) - tilde(mu))' B (tilde(X) - tilde(mu))^*), quad tilde(X)' ~ tilde(N)_q (tilde(mu), B^(-1)), $)
$B > O$，$tilde(X), tilde(mu)$ 为 $1 times q$ 行向量。$q = 1$ 时得复 $p$ 元 Gaussian 密度
#eqn("4.2a.4", $ tilde(f)_(p, 1)(tilde(X)) = |det(A)|/pi^p e^(-(tilde(X) - mu)^* A (tilde(X) - mu)), quad tilde(X) ~ tilde(N)_p (mu, A^(-1)), $)
其中 $tilde(X)$ 与位置参数均为 $p times 1$ 向量。

#exmp("4.2a.1")[考虑 $2 times 3$ 复矩阵变量 Gaussian 密度，显式写出规范化常数与指数，其中 $A, B$ 如 $2 times 2$、$3 times 3$ Hermitian 正定矩阵（例如 $A = mat(3, 1+i; 1-i, 2)$，$B$ 的左上 $2 times 2$ 块为 $mat(4, 1+i; 1-i, 2)$ 等），$tilde(X) = (tilde(x)_(i j))$。]

#sol[
  验证 $A = A^*$、$B = B^*$ 且顺序主子式全正，故 $A > O$、$B > O$。规范化常数为 $|det(A)|^(q/2) |det(B)|^(p/2)/pi^(p q)$。令 $tilde(Y) = tilde(X) - tilde(M)$，分块得 $"tr"[A tilde(Y) B tilde(Y)^*] = 3 tilde(Y)_1 B tilde(Y)_1^* + (1+i) tilde(Y)_1 B tilde(Y)_2^* + (1-i) tilde(Y)_2 B tilde(Y)_1^* + 2 tilde(Y)_2 B tilde(Y)_2^* equiv Q$，密度为 $tilde(f)_(2,3)(tilde(X)) = (|det(A)|^(3/2)|det(B)|)/pi^6 e^(-Q)$，其中 $Q$ 按上式与 $B$ 的元素展开。
]

#heading(level: 3, outlined: true, bookmarked: true)[4.2.1　实矩阵变量 Gaussian 密度的若干性质]

需要更多矩阵变换的雅可比（证明见 Mathai (1997)）。

#thm("4.2.1")[设 $X$ 为 $p times q$（$q >= p$）满秩 $p$ 实矩阵，其 $p q$ 个元素为不同实标量变量。若 $X = T U_1$，其中 $T$ 为对角元为正的 $p times p$ 实下三角矩阵，$U_1$ 为满足 $U_1 U_1' = I_p$ 的半标准正交矩阵，则
#eqn("4.2.6", $ d X = {product_(j=1)^p t_(j j)^(q - j)} d T h(U_1), $) 其中 $h(U_1)$ 为 $U_1$ 对应的微分元素。]

#thm("4.2.2")[对 (4.2.6) 中 $h(U_1)$ 在 Stiefel 流形 $V_(p, q)$（$p times q$ 半标准正交矩阵空间，$q >= p$）上的积分，以及 $q = p$ 时在全正交群 $O_p$ 上的积分分别为
#eqn("4.2.7", $ integral_(V_(p,q)) h(U_1) = (2^p pi^(p q/2))/(Gamma_p (q/2)), quad integral_(O_p) h(U_1) = (2^p pi^(p^2/2))/(Gamma_p (p/2)), $) 其中 $Gamma_p (alpha)$ 为实矩阵变量 gamma 函数：
#eqn("4.2.8", $ Gamma_p (alpha) = pi^(p(p-1)/4) Gamma(alpha) Gamma(alpha - 1/2) dots.c Gamma(alpha - (p - 1)/2), quad "Re"(alpha) > (p - 1)/2. $)]

#thm("4.2.3")[设 $X$ 为实 $p times q$（$q >= p$）满秩 $p$ 矩阵，$S = X X'$。则 $S > O$，在 Stiefel 流形上积分后有
#eqn("4.2.9", $ d X = (pi^(p q/2))/(Gamma_p (q/2)) |S|^((q - p - 1)/2) d S. $)]

#heading(level: 3, outlined: true, bookmarked: true)[4.2a.1　复矩阵变量 Gaussian 密度的若干性质]

#thm("4.2a.1")[设 $tilde(X)$ 为复域中 $p times q$（$q >= p$）满秩 $p$ 矩阵，$tilde(T)$ 为对角元 $tilde(t)_(j j) > 0$ 的 $p times p$ 复下三角矩阵，$tilde(U)_1$ 为满足 $tilde(U)_1 tilde(U)_1^* = I_p$ 的半酉矩阵。则
#eqn("4.2a.5", $ tilde(X) = tilde(T) tilde(U)_1 => d tilde(X) = {product_(j=1)^p tilde(t)_(j j)^(2(q - j) + 1)} d tilde(T) tilde(h)(tilde(U)_1). $)]

当积分出 $tilde(h)(tilde(U)_1)$ 时分三种情形：$q > p$；$q = p$ 且酉矩阵 $tilde(U)_1$ 的所有元素（包括对角元）为复数（记 $tilde(O)_p^((1))$）；$q = p$ 且对角元为实数（记 $tilde(O)_p^((2))$；Hermitian 矩阵的酉变换属于此类）。相应积分为：

#thm("4.2a.2")[设 $tilde(h)(tilde(U)_1)$ 如 (4.2a.5)。则在半酉矩阵 Stiefel 流形 $tilde(V)_(p, q)$（$q > p$）上的积分，以及 $q = p$ 时在酉群 $tilde(O)_p^((1))$、$tilde(O)_p^((2))$ 上的积分分别为
#eqn("4.2a.6", $ integral_(tilde(V)_(p,q)) tilde(h)(tilde(U)_1) = (2^p pi^(p q))/Gamma_tilde_p (q), quad integral_(tilde(O)_p^((1))) tilde(h)(tilde(U)_1) = (2^p pi^(p^2))/Gamma_tilde_p (p), quad integral_(tilde(O)_p^((2))) tilde(h)(tilde(U)_1) = (pi^(p(p-1)))/Gamma_tilde_p (p), $)
其中 $tilde(U)_1$ 唯一确定时省略因子 $2^p$；复矩阵变量 gamma 函数为
#eqn("4.2a.7", $ Gamma_tilde_p (alpha) = pi^(p(p-1)/2) Gamma(alpha) Gamma(alpha - 1) dots.c Gamma(alpha - p + 1), quad "Re"(alpha) > p - 1. $)]

#thm("4.2a.3")[设 $tilde(X)$ 为复域中 $p times q$（$q >= p$）满秩 $p$ 矩阵，$tilde(S) = tilde(X) tilde(X)^* > O$。在 Stiefel 流形上积分后有
#eqn("4.2a.8", $ d tilde(X) = (pi^(p q))/Gamma_tilde_p (q) |det(tilde(S))|^(q - p) d tilde(S). $)]

#heading(level: 3, outlined: true, bookmarked: true)[4.2.2　实域与复域的更多性质]

对带位置矩阵 $M, tilde(M)$ 的密度 (4.2.10)、(4.2a.9)，有

#thm("4.2.4, 4.2a.4")[对 (4.2.10)、(4.2a.9) 的密度，$EE(X) = M$，$EE(tilde(X)) = tilde(M)$。]

#thm("4.2.5, 4.2a.5")[对 (4.2.10)、(4.2a.9) 的密度，
#eqn("4.2.12", $ EE[(X - M) B (X - M)'] = q A^(-1), quad EE[(X - M)' A (X - M)] = p B^(-1), $) 以及
#eqn("4.2a.10", $ EE[(tilde(X) - tilde(M)) B (tilde(X) - tilde(M))^*] = q A^(-1), quad EE[(tilde(X) - tilde(M))^* A (tilde(X) - tilde(M))] = p B^(-1). $)]

#proof[
  先证实情形。令 $Y = A^(1/2)(X - M) B^(1/2)$，则 $A^(-1/2) Y = (X - M) B^(1/2)$，故
  #ceq($ EE[(X - M) B (X - M)'] = A^(-1/2)/((2 pi)^(p q/2)) integral_Y Y Y' e^(-1/2 "tr"(Y Y')) d Y A^(-1/2). $)
  $Y$ 为 $p times q$，$Y Y'$ 为 $p times p$。$Y Y'$ 的非对角元素是 $Y$ 不同行向量的点积，为 $Y$ 元素的线性函数；对角元素是各行元素平方和。指数含全部平方和，故 $Y Y'$ 非对角元素对应的收敛积分为零。每个对角元素为 $q$ 个元素平方和；例如第一个对角元素为 $y_11^2 + dots.c + y_1^2q$。令 $Y_1 = (y_11, dots, y_1q)$ 为 $Y$ 第一行，$s = Y_1 Y_1'$，由定理 4.2.3（$p = 1$），$d Y_1 = (pi^(q/2))/(Gamma(q/2)) s^(q/2 - 1) d s$。于是
  #ceq($ integral_(Y_1) Y_1 Y_1' e^(-1/2 Y_1 Y_1') d Y_1 = integral_0^infinity (pi^(q/2))/(Gamma(q/2)) s^q s^(q/2 - 1) e^(-s/2) d s = 2^(q/2 + 1) Gamma(q/2 + 1) = 2^(q/2) q Gamma(q/2). $)
  积分后 $Gamma(q/2)$ 抵消，$(2 pi)^(p q/2)$ 与留下的 $(2 pi)^((p-1)q/2)$ 相消得到 $q$；其余 $p - 1$ 组类似积分（各有 $q$ 个高斯积分，每行给 $(2 pi)^(q/2)$）也消去 $(2 pi)$ 因子，故每个对角位置只留 $q$，积分给出 $q I$。这证明了 (4.2.12) 第一式。又 $"tr"[A(X - M) B (X - M)'] = "tr"[B(X - M)' A(X - M)]$ 与上一情形同结构（$A, B$ 互换、$p, q$ 互换），故第二式成立。复情形类似。证毕。
]

#thm("4.2.6")[考虑 (4.2.1) 的密度 $f_(p, q)(X)$ 与变换 $Y = A^(1/2) X B^(1/2)$。若 $Y = (y_(i j))$，则各 $y_(i j)$ 相互独立，均服从实标准正态；每个 $y_(i j)^2$ 服从自由度 1 的实卡方（等价于参数 $alpha = 1/2$、$beta = 2$ 的实 gamma）。]

由 $y_(i j)^2$ 独立且为 gamma 变量可知：$sum_(j=1)^q y_(i j)^2$ 为参数 $alpha = q/2$、$beta = 2$ 的实 gamma；$"tr"(Y Y')$ 为参数 $alpha = p q/2$、$beta = 2$ 的实 gamma；$Y Y'$ 的每个对角元素服从自由度 $q$ 的实卡方，期望为 $2(q/2) = q$。这是 (4.2.12) 的另一证明途径。

#heading(level: 3, outlined: true, bookmarked: true)[4.2.3　若干特例]

对实 $p times q$ 矩阵变量 Gaussian 情形，密度指数为 $-1/2 "tr"(A X B X')$。作变换 $A^(1/2) X = Z => d Z = |A|^(q/2) d X$，则 $Z$ 具有 $p times q$ 矩阵变量 Gaussian 密度
#eqn("4.2.14", $ f_(p, q)(Z) = |B|^(p/2)/(2 pi)^(p q/2) e^(-1/2 "tr"(Z B Z')). $)
若有位置矩阵 $M$，把 $Z$ 换成 $Z - A^(1/2) M$ 即可。令 $Z_1, dots, Z_p$ 为 $Z$ 各行，则每个 $Z_j$ 服从均值零向量、协方差 $B^(-1)$ 的 $q$ 元多元正态（$j = 1, dots, p$）且相互独立。再作变换 $Y = Z B^(1/2)$，$d Z = |B|^(-p/2) d Y$，密度化为 $f_(p, q)(Y) = 1/(2 pi)^(p q/2) e^(-1/2 "tr"(Y Y'))$，各元素 $y_(i j)$ 为实单变量标准正态 $N_1 (0, 1)$ 且相互独立；每行 $Y_j$ 为 $q$ 元标准正态向量。令 $Z_j = Y_j B^(-1/2)$，则 $Z_j$ 的密度为
#eqn("4.2.16", $ f_(Z_j)(Z_j) = |B|^(1/2)/(2 pi)^(q/2) e^(-1/2 Z_j B Z_j'), quad B > O, $)
即协方差为 $B^(-1)$ 的 $q$ 元实多元正态，且 $Z_j$ 相互独立。于是：

#thm("4.2.7")[设 $Z_1, dots, Z_p$ 为 (4.2.14) 中 $p times q$ 矩阵 $Z$ 的 $p$ 行，则每个 $Z_j$ 服从协方差矩阵 $B^(-1)$ 的 $q$ 元实多元正态（$j = 1, dots, p$），且 $Z_1, dots, Z_p$ 相互独立分布。]

类似地，把指数改写为 $-1/2 "tr"(A X B X') = -1/2 "tr"(U' A U)$（$A^(1/2) X = Z$，$X B^(1/2) = U$）。作变换 $U = X B^(1/2)$，$d X = |B|^(-p/2) d U$，得
#eqn("4.2.17", $ f_(p, q)(U) = |A|^(q/2)/(2 pi)^(p q/2) e^(-1/2 "tr"(U' A U)). $)

#thm("4.2.8")[考虑 (4.2.17) 中 $p times q$ 实矩阵 $U$。令 $U_1, dots, U_q$ 为 $U$ 的各列，则 $U_1, dots, U_q$ 相互独立，每个 $U_j$ 服从 $p$ 元实多元正态，密度为
#eqn("4.2.18", $ f_(U_j)(U_j) = |A|^(1/2)/(2 pi)^(p/2) e^(-1/2 U_j' A U_j). $)]

复情形对应结果：

#thm("4.2a.6")[考虑 $p times q$ 复 Gaussian 矩阵 $tilde(X)$。令 $A^(1/2) tilde(X) = tilde(Z)$，$tilde(Z)_1, dots, tilde(Z)_p$ 为 $tilde(Z)$ 各行，则它们相互独立，每个 $tilde(Z)_j$ 具有 $q$ 元复多元正态密度
#eqn("4.2a.12", $ tilde(f)_(tilde(Z)_j)(tilde(Z)_j) = |det(B)|/pi^q e^(-tilde(Z)_j B tilde(Z)_j^*). $)]

#thm("4.2a.7")[设 $p times q$ 矩阵 $tilde(X)$ 具有复矩阵变量 Gaussian 分布，令 $tilde(U) = tilde(X) B^(1/2)$，$tilde(U)_1, dots, tilde(U)_q$ 为 $tilde(U)$ 各列，则它们相互独立，均为协方差矩阵 $A^(-1)$ 的 $p$ 元复多元正态，密度为
#eqn("4.2a.13", $ tilde(f)_(tilde(U)_j)(tilde(U)_j) = |det(A)|/pi^p e^(-tilde(U)_j A tilde(U)_j^*). $)]

#heading(level: 3, outlined: true, bookmarked: true)[习题 4.2]

#numlist((
  [证明 (4.2.12) 第二式及 (4.2a.10) 两式。],
  [先确定 $Y$ 中行平方和与列平方和的分布，再取期望，得到 (4.2.12)。],
  [先确定 $tilde(Y)$ 各行、列元素绝对值平方和的分布，再取期望，证明 (4.2a.10)。],
  [用一般极坐标变换证明 (4.2.12) 与 (4.2a.10)。],
  [先证明 $sum_(j=1)^q |tilde(y)_(i j)|^2$ 是 $2 q$ 元实 gamma 随机变量，再利用实 gamma 变量结果证明 (4.2a.10)。],
  [设实矩阵 $A > O$ 为 $2 times 2$，第一行为 $(1, 1)$；$B > O$ 为 $3 times 3$，第一行为 $(1, 1, -1)$。补全 $A, B$ 使 $A > O, B > O$。在 (1) $M = O$；(2) $M != O$（自选 $M$）时，写出相应 $2 times 3$ 实矩阵变量 Gaussian 密度。],
  [设复矩阵 $A > O$ 为 $2 times 2$，第一行为 $(1, 1 + i)$；$B > O$ 为 $3 times 3$，第一行为 $(1, 1 + i, -i)$。自选复数补全 $A = A^* > O$、$B = B^* > O$，并在 (1) $tilde(M) = O$；(2) $tilde(M) != O$ 时写出相应 $2 times 3$ 复矩阵变量 Gaussian 密度。],
  [计算 (4.2.16) 中的协方差矩阵 $EE(Z_j Z_j')$，证明它等于 $B^(-1)$。],
  [计算 (4.2.18) 中的协方差矩阵 $EE(U_j U_j')$，证明它等于 $A^(-1)$。],
  [对复情形 (4.2a.12) 与 (4.2a.13) 重做习题 4.2.8 与 4.2.9。],
))
