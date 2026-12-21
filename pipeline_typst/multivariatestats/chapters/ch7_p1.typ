#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 2, outlined: true, bookmarked: true)[7.1　引言]

到目前为止，我们主要讨论的是涉及实正定矩阵或 Hermitian 正定矩阵的分布。在矩阵变量 Gaussian 情形中，我们已经考虑了矩形矩阵。本章将研究矩形矩阵变量 gamma 分布与 beta 分布，并在某种程度上考虑其他类型的分布。我们将从矩形矩阵变量实 gamma 分布开始，其一个版本曾在 Mathai (2005) 引入的路径模型（pathway model）背景下讨论过。记号保持如前所规定。小写字母 $x, y, z$ 表示实标量变量（数学变量或随机变量）；大写字母 $X, Y$ 表示矩阵变量（方阵或矩形矩阵）。在复域中，相应标量变量与矩阵变量上方加波浪号；例如写作 $tilde(x), tilde(y), tilde(X), tilde(Y)$。常矩阵用大写字母如 $A, B, C$ 表示。除强调常矩阵位于复域外，不对常矩阵使用波浪号。当 $X$ 为 $p times p$ 实正定矩阵时，$A < X < B$ 意味着常矩阵 $A$ 与 $B$ 正定，即 $A > O$，$B > O$，并且 $X > O$，$X - A > O$，$B - X > O$。实正定矩阵假定为对称矩阵。$p times p$ Hermitian 正定矩阵的相应记号是 $A < tilde(X) < B$。方阵 $A$ 的行列式记作 $|A|$ 或 $det(A)$；在复域中，$A$ 的行列式的绝对值或模记作 $|det(A)|$。除另作说明外，方阵的阶取为 $p times p$。若 $A$ 是实 $p times q$（$q >= p$）满秩 $p$ 矩形矩阵，则 $A A'$ 正定，撇号表示转置。当 $A$ 位于复域时，$A A^*$ 为 Hermitian 正定矩阵，其中 $A^*$ 表示 $A$ 的复共轭转置。注意所有复正定矩阵必为 Hermitian 矩阵。此外，$d X$ 表示矩阵 $X$ 中全部微分的楔积。若 $X = (x_(i j))$ 为实 $p times q$ 矩阵，则 $d X = ∧.c_(i=1)^p ∧.c_(j=1)^q d x_(i j)$。当 $X = (x_(i j))'$ 为 $p times p$ 实对称矩阵时，$d X = ∧.c_(i >= j) d x_(i j) = ∧.c_(i <= j) d x_(i j)$，即 $p(p+1)/2$ 个不同微分的楔积。对于复矩阵 $tilde(X) = X_1 + i X_2$，$i = sqrt(-1)$，其中 $X_1, X_2$ 为实矩阵，有 $d tilde(X) = d X_1 ∧ d X_2$。

#heading(level: 2, outlined: true, bookmarked: true)[7.2　矩形矩阵变量 Gamma 密度：实情形]

最常用的实 gamma 型分布在统计学中包括 gamma 分布、广义 gamma 分布与 Wishart 分布，在物理学中包括 Maxwell-Boltzmann 分布与 Rayleigh 分布。第一作者此前已引入 gamma、Maxwell-Boltzmann、Rayleigh 与 Wishart 密度的实域与复域矩阵变量类似物，其中矩阵为 $p times p$ 实正定矩阵或 Hermitian 正定矩阵。对于实标量情形的广义 gamma 密度，可以写出矩阵变量类似物，但由于需要作 $Y = X^delta$（$delta != plus.minus 1$）型变换，相关性质难以研究；此外，当 $X$ 为实正定矩阵或 Hermitian 正定矩阵时，雅可比行列式会产生不易处理的复杂形式；参见 Mathai (1997)，其中给出了 $delta = 2$ 且矩阵 $X$ 为实对称矩阵的示例。因此，对于 $delta = 1$，我们将在实域与复域中把 gamma、Wishart、Maxwell-Boltzmann 与 Rayleigh 密度推广到矩形矩阵变量情形。

Maxwell-Boltzmann 分布与 Rayleigh 分布与物理学中出现的许多问题有关。这些密度的多元类似物与矩形矩阵变量类似物，可能有助于把产生这些单变量分布的通常理论推广到多元与矩阵变量情形。可以证明，正如 Mathai (1999) 所解释的，此问题还与由欧氏 $n$ 维空间（$n >= p$）中 $p$ 个线性无关随机点所确定的平行多面体的体积有关。还将考虑所得随机行列式的结构分解，以及 gamma、Wishart、Maxwell-Boltzmann 与 Rayleigh 密度的路径推广。

在当前核反应率理论中，反应粒子相对速度所假定的基本分布是 Maxwell-Boltzmann 分布。对于实标量正变量情形，该密度的一种形式为
#eqn("7.2.1", $ f_1 (x) = 4/(sqrt(pi) beta^(3/2)) x^2 e^(-beta x^2), quad 0 <= x < infinity, quad beta > 0, $)
且在别处 $f_1 (x) = 0$。Rayleigh 密度为
#eqn("7.2.2", $ f_2 (x) = x/alpha^2 e^(-x^2/(2 alpha^2)), quad 0 <= x < infinity, quad alpha > 0, $)
且在别处 $f_2 = 0$。三参数广义 gamma 密度具有形式
#eqn("7.2.3", $ f_3 (x) = (delta b^(alpha/delta))/(Gamma(alpha/delta)) x^(alpha - 1) e^(-b x^delta), quad x >= 0, quad b > 0, quad alpha > 0, quad delta > 0, $)
且在别处 $f_3 = 0$。注意到 (7.2.1) 与 (7.2.2) 是 (7.2.3) 的特例。基于 Maxwell-Boltzmann 速度密度的反应率概率积分的推导，可参阅 Mathai 与 Haubold (1988)。与 Maxwell-Boltzmann 分布相关的各种基本结果可见 Barnes 等 (1982)、Critchfield (1972)、Fowler (1984) 与 Pais (1986) 等。Mathai 与 Princy (2017) 已将 Maxwell-Boltzmann 密度与 Rayleigh 密度推广到实正定矩阵变量与实矩形矩阵变量情形。本节将纳入这些结果，同时给出 gamma 密度与 Wishart 密度在实域与复域矩形矩阵变量情形中的推广。gamma 密度与 Wishart 密度在实正定矩阵变量与复 Hermitian 正定矩阵变量情形中的推广已在第 5 章讨论。讨论中需要且将频繁使用的雅可比行列式已在第 1 章与第 4 章给出，更多细节见 Mathai (1997)。前文定义的实矩阵变量 gamma 函数 $Gamma_p (alpha)$ 与复矩阵变量 gamma 函数 $tilde(Gamma)_p (alpha)$ 也将在本章使用。

#heading(level: 3, outlined: true, bookmarked: true)[7.2.1　gamma 密度向实矩形矩阵变量情形的推广]

考虑 $p times q$、$q >= p$ 的满秩 $p$ 实矩阵 $X$（因此其各行线性无关），以及实值标量函数 $f (X X')$，其关于 $X$ 的积分收敛，即
#ceq($ integral_X f (X X') d X < infinity. $)
令 $S = X X'$，则 $S$ 对称且实正定，这意味着对每个 $p times 1$ 非零向量 $Y$，对所有 $Y != O$ 有 $Y' S Y > 0$。于是 $S = (s_(i j))$ 只涉及 $p(p+1)/2$ 个微分元素，即 $d S = ∧.c_(i >= j=1)^p d s_(i j)$，而 $d X$ 包含 $p q$ 个微分元素 $d x_(i j)$。正如第 4 章所解释的，$d X$ 与 $d S$ 之间的联系可通过两三个矩阵变换构成的序列建立。

设 $X = (x_(i j))$ 为 $p times q$、$q >= p$ 的秩 $p$ 实矩阵，其中 $x_(i j)$ 为不同实标量变量。设 $A$ 为 $p times p$ 实正定常矩阵，$B$ 为 $q times q$ 实正定常矩阵，$A^(1/2)$ 与 $B^(1/2)$ 分别表示正定矩阵 $A$ 与 $B$ 的正定平方根。现在确定满足下列积分方程的 $c$ 值：
#ceq($ 1/c = integral_X |A X B X'|^gamma e^(-"tr"(A X B X')) d X. quad "(i)" $)
注意到 $"tr"(A X B X') = "tr"(A^(1/2) X B X' A^(1/2))$。令 $Y = A^(1/2) X B^(1/2)$，由定理 1.7.4 得 $d Y = |A|^(q/2) |B|^(p/2) d X$。因此
#ceq($ 1/c = |A|^(-q/2) |B|^(-p/2) integral_Y |Y Y'|^gamma e^(-"tr"(Y Y')) d Y. quad "(ii)" $)
令 $S = Y Y'$，注意 $S$ 为 $p times p$ 实正定矩阵；应用定理 4.2.3，有 $d Y = pi^(q p/2)/(Gamma_p (q/2)) |S|^((q - p + 1)/2) d S$，其中 $Gamma_p (dot.c)$ 为实矩阵变量 gamma 函数。于是
#eqn("7.2.4", $ 1/c = |A|^(-q/2) |B|^(-p/2) (pi^(q p/2))/(Gamma_p (q/2)) integral_(S > O) |S|^(gamma + q/2 - (p + 1)/2) e^(-"tr"(S)) d S, quad A > O, B > O, $)
其中积分是对 $Re (gamma + q/2) > (p - 1)/2$ 给出的实矩阵变量 gamma 积分 $Gamma_p (gamma + q/2)$，$Re(dot.c)$ 表示 $(dot.c)$ 的实部。因此
#ceq($ c = (|A|^(q/2) |B|^(p/2) Gamma_p (q/2))/(pi^(q p/2) Gamma_p (gamma + q/2)) quad "for" Re (gamma + q/2) > (p - 1)/2, quad A > O, quad B > O. $)
注：上式即 (7.2.4) 中的归一化常数。令
#eqn("7.2.5", $ f_4 (X) = c |A X B X'|^gamma e^(-"tr"(A X B X')) $)
对 $A > O$，$B > O$，$Re (gamma + q/2) > (p - 1)/2$，$X = (x_(i j))$，$-infinity < x_(i j) < infinity$，$i = 1, dots, p$，$j = 1, dots, q$，其中 $c$ 如 (7.2.4) 所给。则 $f_4 (X)$ 是一个统计密度，称为具有形状参数 $gamma$ 与尺度参数矩阵 $A > O$、$B > O$ 的矩形实矩阵变量 gamma 密度。尽管统计密度中的参数通常为实数，上述条件同样适用于一般复情形。

对于 $p = 1$，$q = 1$，$gamma = 1$，$A = 1$，$B = beta > 0$，有 $|A X B X'| = beta x^2$，且
#ceq($ (|A|^(q/2) |B|^(p/2) Gamma (q/2))/(pi^(q p/2) Gamma_p (gamma + q/2)) = (beta^(1/2) Gamma (1/2))/(pi^(1/2) Gamma (3/2)) = (2 sqrt(beta))/sqrt(pi), $)
因此对 $-infinity < x < infinity$，$c = 2/(sqrt(pi) beta^(3/2))$。注意当 $f (x)$ 的支撑限制在区间 $0 <= x < infinity$ 时，由于 $f (x)$ 是偶函数，归一化常数乘以 2。于是对此特殊情形，(7.2.5) 中的 $f_4 (X)$ 与 (7.2.1) 给出的实标量正变量 $x$ 的 Maxwell-Boltzmann 密度一致。相应地，当 $gamma = 1$ 时，$c$ 如 (7.2.4) 所给的 (7.2.5) 称为实矩形矩阵变量 Maxwell-Boltzmann 密度。注意到当 $gamma = 0$ 时，(7.2.5) 就是第 4 章考虑过的实矩形矩阵变量 Gaussian 密度。在 Rayleigh 情形，令 $p = 1$，$q = 1$，$A = 1$，$B = 1/(2 alpha^2)$，$gamma = 1/2$，则
#ceq($ |A X B X'|^gamma = (x^2/(2 alpha^2))^(1/2) = |x|/(sqrt(2) |alpha|) quad "and" quad c = 1/(sqrt(2) alpha), $)
由此得到
#ceq($ f_5 (x) = |x|/(2 alpha^2) e^(-x^2/(2 alpha^2)), quad -infinity < x < infinity quad "or" quad f_5 (x) = x/alpha^2 e^(-x^2/(2 alpha^2)), quad 0 <= x < infinity, $)
对 $alpha > 0$，且在别处 $f_5 = 0$，其中 $|x|$ 表示 $x$ 的绝对值。这正是 (7.2.2) 所给 Raleigh 密度的实标量正变量情形。因此，$c$ 如 (7.2.4) 所给且 $gamma = 1/2$ 时的 (7.2.5) 称为实矩形矩阵变量 Rayleigh 密度。

由 (7.2.5)（它是 $X = (x_(i j))$、$p times q$、$q >= p$、秩 $p$、$-infinity < x_(i j) < infinity$，$i = 1, dots, p$，$j = 1, dots, q$ 的密度），可得 $Y = A^(1/2) X B^(1/2)$ 的如下密度：
#eqn("7.2.6", $ f_6 (Y) d Y = (Gamma_p (q/2))/(pi^(q p/2) Gamma_p (gamma + q/2)) |Y Y'|^gamma e^(-"tr"(Y Y')) d Y $)
对 $gamma + q/2 > (p - 1)/2$，且在别处 $f_6 = 0$。我们将 (7.2.6) 称为实矩形矩阵变量 gamma 密度的标准形式。于是 $S = Y Y'$ 的密度为
#eqn("7.2.7", $ f_7 (S) d S = 1/(Gamma_p (gamma + q/2)) |S|^(gamma + q/2 - (p + 1)/2) e^(-"tr"(S)) d S $)
对 $S > O$，$gamma + q/2 > (p - 1)/2$，且在别处 $f_7 = 0$。

#exmp("7.2.1")[确定 $u = "tr"(A^(1/2) X B X' A^(1/2))$（即 (7.2.5) 所给密度的指数部分）的分布。]

#sol[我们来确定 $u$ 带参数 $t$ 的矩母函数（mgf）。即
#ceq($ M_u (t) = EE[e^(t u)] = EE[e^(t "tr"(A^(1/2) X B X' A^(1/2)))] = c integral_X |A^(1/2) X B X' A^(1/2)|^gamma e^(-(1 - t) "tr"(A^(1/2) X B X' A^(1/2))) d X, $)
其中 $c$ 如 (7.2.4) 所给。作如下变换：$Y = A^(1/2) X B^(1/2)$，$S = Y Y'$。于是除 $Gamma_p (gamma + q/2)$ 外的所有因子均相消，矩母函数化为
#ceq($ M_u (t) = 1/(Gamma_p (gamma + q/2)) integral_(S > O) |S|^(gamma + q/2 - (p + 1)/2) e^(-(1 - t) "tr"(S)) d S, $)
对 $1 - t > 0$。再作变换 $(1 - t) S = S_1$ 并对 $S_1$ 积分，得到矩母函数的如下表示：
#ceq($ M_u (t) = (1 - t)^(-p (gamma + q/2)), quad 1 - t > 0, $)
它恰好是参数为 $(alpha = p (gamma + q/2), beta = 1)$ 的实标量 gamma 随机变量的矩母函数；由矩母函数的唯一性，这就是 $u$ 的分布。]

#exmp("7.2.2")[设 $U_1 = A^(1/2) X B X' A^(1/2)$，$U_2 = X B X'$，$U_3 = B^(1/2) X' A X B^(1/2)$，$U_4 = X' A X$。确定它们存在时的相应密度。]

#sol[考察密度 (7.2.5) 中的指数。利用迹的可交换性，可写作
#ceq($ "tr"(A^(1/2) X B X' A^(1/2)) = "tr"[A (X B X')] = "tr"(B^(1/2) X' A X B^(1/2)) = "tr"[B (X' A X)]. $)
注意到指数依赖于对称正定矩阵 $A^(1/2) X B X' A^(1/2)$，且密度的函数部分也涉及它的行列式。因此其结构是实矩阵变量 gamma 密度的结构；然而 (7.2.5) 给出的是 $X$ 的密度。因此必须从 $X$ 到达 $U_1$ 并导出 $U_1$ 的密度。考虑变换 $Y = A^(1/2) X B X' A^(1/2)$，它将 $X$ 变为 $Y$。再令 $S = Y Y' = U_1$，于是矩阵 $U_1$ 具有 (7.2.7) 所指定的实矩阵变量 gamma 分布，即 $U_1$ 是具有形状参数 $gamma + q/2$ 与尺度参数矩阵 $I$ 的实矩阵变量 gamma 变量。接着考虑 $U_2$。我们从 $X$ 的密度 (7.2.5) 求 $U_2$ 的密度。同上，忽略 $A$ 或取 $A = I$，(7.2.7) 将变为如下密度，记作 $f_(u 2) (U_2)$：
#ceq($ f_(u 2) (U_2) d U_2 = (|A|^(gamma + q/2))/(Gamma_p (gamma + q/2)) |U_2|^(gamma + q/2 - (p + 1)/2) e^(-"tr"(A U_2)) d U_2, $)
这表明 $U_2$ 是具有形状参数 $gamma + q/2$ 与尺度参数矩阵 $A$ 的实矩阵变量 gamma 变量。对于 $U_3$ 与 $U_4$，当 $q > p$ 时，因子 $X' B X$ 为半正定且行列式为零；因此在这一奇异情形下，$U_3$ 与 $U_4$ 的密度不存在。然而当 $q = p$ 时，$U_3$ 具有形状参数 $gamma + p/2$、尺度参数矩阵 $I$ 的实矩阵变量 gamma 分布，$U_4$ 具有形状参数 $gamma + p/2$、尺度参数矩阵 $B$ 的实矩阵变量 gamma 分布；因为 $q = p$ 时 $U_3$ 与 $U_4$ 均为 $q times q$ 正定矩阵。至此解毕。]

上述结论可表述为如下定理：

#thm("7.2.1")[设 $X = (x_(i j))$ 为具有 (7.2.5) 所指定密度的实满秩 $p times q$ 矩阵（$q >= p$）。设 $U_1, U_2, U_3, U_4$ 如例 7.2.2 所定义。则 $U_1$ 是尺度参数矩阵为 $I$、形状参数为 $gamma + q/2$ 的实矩阵变量 gamma 变量；$U_2$ 是形状参数为 $gamma + q/2$、尺度参数矩阵为 $A$ 的实矩阵变量 gamma 变量；当 $q > p$ 时，$U_3$ 与 $U_4$ 奇异且不存在密度；而当 $q = p$ 时，$U_3$ 具有形状参数 $gamma + p/2$、尺度参数矩阵 $I$ 的实矩阵变量 gamma 分布，$U_4$ 具有形状参数 $gamma + p/2$、尺度参数矩阵 $B$ 的实矩阵变量 gamma 分布。此外，
#ceq($ |I_p - A^(1/2) X B X' A^(1/2)| = |I_q - B^(1/2) X' A X B^(1/2)|. $)]

#proof[除最后一条外，所有结论均在解 7.2.2 中得到。因此只需考虑定理的最后部分。注意到当 $q > p$ 时，$|A^(1/2) X B X' A^(1/2)| > 0$，因为该矩阵正定；而 $|B^(1/2) X' A X B^(1/2)| = 0$，因为该矩阵半正定。等式的成立可通过下述分块矩阵的行列式有两种表示来验证（依据 1.3 节先前所述结果）：
#ceq($ abs(mat(I_p, A^(1/2) X B^(1/2); B^(1/2) X' A^(1/2), I_q)) = cases(
  |I_p| |I_q - (B^(1/2) X' A^(1/2)) I_p^(-1) (A^(1/2) X B^(1/2))| = |I_q - B^(1/2) X' A X B^(1/2)|,
  |I_q| |I_p - (A^(1/2) X B^(1/2)) I_q^(-1) (B^(1/2) X' A^(1/2))| = |I_p - A^(1/2) X B X' A^(1/2)|,
) . $)]

#heading(level: 3, outlined: true, bookmarked: true)[7.2.2　多元 gamma 密度与 Maxwell-Boltzmann 密度：实情形]

“多元”通常指一组实或复标量变量。与 (7.2.1) 对应的许多实标量变量情形或其多元类似物，可通过在 (7.2.5) 中取 $p = 1$、$A = b > 0$ 得到。注意此时 $X$ 为 $1 times q$，即 $X = (x_1, dots, x_q)$，且 $X B X'$ 是如下类型的正定二次型：
#ceq($ X B X' = (x_1, dots, x_q) B mat(x_1; dots.v; x_q). $)
于是 (7.2.5) 中的密度变为
#eqn("7.2.8", $ f_8 (X) d X = (b^(gamma + q/2) |B|^(1/2) Gamma (q/2))/(pi^(q/2) Gamma (gamma + q/2)) [X B X']^gamma e^(-b (X B X')) d X $)
其中 $X = (x_1, dots, x_q)$，$-infinity < x_j < infinity$，$j = 1, dots, q$，$B = B' > O$，$b > 0$，且在别处 $f_8 = 0$。于是 $Y = B^(1/2) X'$ 的密度为
#eqn("7.2.9", $ f_9 (Y) d Y = (b^(gamma + q/2) Gamma (q/2))/(pi^(q/2) Gamma (gamma + q/2)) (y_1^2 + dots.c + y_q^2)^gamma e^(-b (y_1^2 + dots.c + y_q^2)) d Y $)
其中 $Y' = (y_1, dots, y_q)$，$-infinity < y_j < infinity$，$j = 1, dots, q$，$b > 0$，$gamma + q/2 > 0$，且在别处 $f_9 = 0$。我们称 (7.2.8) 为多元 gamma 密度及多元 Maxwell-Boltzmann 密度，称 (7.2.9) 为标准多元 gamma 密度及标准多元 Maxwell-Boltzmann 密度。

如何证明 (7.2.9) 是统计密度？一种方法是将 $f_9 (Y) d Y$ 写成 $f_9 (S) d S$，应用第 4 章定理 4.2.3，并对 $p = 1$ 用 $d S$ 表示 $d Y$，从而得到结果。另一种方法是从 $f_9 (Y) d Y$ 中对变量 $y_1, dots, y_q$ 积分，这可通过如下一般极坐标变换实现。考虑变量 $y_1, dots, y_q$，$-infinity < y_j < infinity$，$j = 1, dots, q$，以及变换
#ceq($ y_1 = r sin theta_1, quad y_j = r cos theta_1 cos theta_2 dots.c cos theta_(j-1) sin theta_j, quad j = 2, 3, dots, q - 1, quad y_q = r cos theta_1 cos theta_2 dots.c cos theta_(q-1), $)
其中 $-pi/2 < theta_j <= pi/2$（$j = 1, dots, q - 2$），$-pi < theta_(q-1) <= pi$，该变换曾在 Mathai (1997) 中讨论。其雅可比行列式为
#eqn("7.2.10", $ d y_1 ∧ dots.c ∧ d y_q = r^(q - 1) { product_(j=1)^(q - 1) |cos theta_j|^(q - j - 1) } d r ∧ d theta_1 ∧ dots.c ∧ d theta_(q - 1). $)
在该变换下，$y_1^2 + dots.c + y_q^2 = r^2$。因此对 $r$ 积分，得
#eqn("7.2.11", $ integral_(r=0)^infinity (r^2)^gamma r^(q - 1) e^(-b r^2) d r = 1/2 b^(-(gamma + q/2)) Gamma (gamma + q/2), quad gamma + q/2 > 0. $)
注意 $theta_j$ 只出现在雅可比元素中。有一些公式给出关于每个微分元素的积分。我们将逐一积分各 $theta_j$。对 $theta_1$ 积分得
#ceq($ integral_(-pi/2)^(pi/2) (cos theta_1)^(q - 2) d theta_1 = 2 integral_0^(pi/2) (cos theta_1)^(q - 2) d theta_1 = 2 integral_0^1 z^(q - 2) (1 - z^2)^(-1/2) d z = (Gamma (1/2) Gamma ((q - 1)/2))/(Gamma (q/2)), quad q > 1. $)
对 $theta_2, theta_3, dots, theta_(q - 2)$ 的积分可类似地计算为
#ceq($ (Gamma (1/2) Gamma ((q - 2)/2))/(Gamma ((q - 1)/2)), quad (Gamma (1/2) Gamma ((q - 3)/2))/(Gamma ((q - 2)/2)), quad dots, quad (Gamma (1/2))/(Gamma (3/2)) $)
对 $q > p - 1$；最后一个积分 $integral_(-pi)^pi d theta_(q - 1)$ 给出 $2 pi$。乘积中若干 gamma 函数相消，剩下
#eqn("7.2.12", $ (2 pi [Gamma (1/2)]^(q - 2))/(Gamma (q/2)) = (2 pi^(q/2))/(Gamma (q/2)). $)
由 (7.2.11) 与 (7.2.12) 可知 (7.2.9) 确为密度，我们称其为标准实多元 gamma 密度或标准实 Maxwell-Boltzmann 密度。

#exmp("7.2.3")[若 $B = mat(3, -1, 0; -1, 2, 1; 0, 1, 1)$，$b = 2$，$gamma = 2$，写出 (7.2.8) 与 (7.2.9) 所指定的密度。]

#sol[先计算 (7.2.8) 中的归一化常数。此情形 $|B| = 2$，
#ceq($ c_8 = (b^(gamma + q/2) |B|^(1/2) Gamma (q/2))/(pi^(q/2) Gamma (gamma + q/2)) = (2^(2 + 3/2) 2^(1/2) Gamma (3/2))/(pi^(3/2) Gamma (2 + 3/2)) = (2^4 dot sqrt(pi)/2)/(pi^(3/2) dot 15 sqrt(pi)/8) = 64/(15 pi^(3/2)). quad "(i)" $)
(7.2.9) 中的归一化常数记作 $c_9$，它等于 $c_8$ 去掉 $|B|^(1/2) = 2^(1/2)$，故
#ceq($ c_9 = 64/(15 pi^(3/2) sqrt(2)) = (32 sqrt(2))/(15 pi^(3/2)). quad "(ii)" $)
注意对 $X = [x_1, x_2, x_3]$，$X B X' = 3 x_1^2 + 2 x_2^2 + x_3^2 - 2 x_1 x_2 + 2 x_2 x_3$，且 $Y Y' = y_1^2 + y_2^2 + y_3^2$。因此密度 $f_8 (X)$ 与 $f_9 (Y)$ 如下（$c_8, c_9$ 见 (i)、(ii)）：
#ceq($ f_8 (X) = c_8 (3 x_1^2 + 2 x_2^2 + x_3^2 - 2 x_1 x_2 + 2 x_2 x_3)^2 e^(-2 [3 x_1^2 + 2 x_2^2 + x_3^2 - 2 x_1 x_2 + 2 x_2 x_3]) $)
对 $-infinity < x_j < infinity$，$j = 1, 2, 3$，以及
#ceq($ f_9 (Y) = c_9 (y_1^2 + y_2^2 + y_3^2)^2 e^(-2 [y_1^2 + y_2^2 + y_3^2]), quad -infinity < y_j < infinity, quad j = 1, 2, 3. $)
至此计算完毕。]

#heading(level: 3, outlined: true, bookmarked: true)[7.2.3　矩形矩阵变量 gamma 密度的若干性质]

对于密度由 (7.2.5) 指定的实矩形矩阵变量 gamma 分布与 Maxwell-Boltzmann 分布，行列式 $|A X B X'|$ 的任意 $h$ 阶矩是什么？此统计量可通过考察 (7.2.4) 中的归一化常数 $c$ 来求值，因为用于计算 $EE[|A X B X'|^h]$（$EE$ 表示期望）的被积函数正是 $X$ 的密度中将 $gamma$ 替换为 $gamma + h$ 后的形式。因此
#eqn("7.2.13", $ EE[|A X B X'|^h] = (Gamma_p (gamma + q/2 + h))/(Gamma_p (gamma + q/2)), quad Re (h) > -gamma - q/2 + (p - 1)/2. $)
在许多涉及实标量变量情形 $x$ 的 Maxwell-Boltzmann 密度的计算中，必须对 Maxwell-Boltzmann 密度积分 $x$ 的某个函数，例如 $nu (x)$；可参见 Mathai 与 Haubold (1988) 中与某反应率概率积分有关的方程 (4.1) 与 (4.2)。因此 (7.2.13) 中的表达式对应于幂函数关于 Maxwell-Boltzmann 密度的积分。

该任意 $h$ 阶矩表达式还揭示了一个有趣之点。展开矩阵变量 gamma 函数，有
#ceq($ (Gamma_p (gamma + q/2 + h))/(Gamma_p (gamma + q/2)) = product_(j=1)^p (Gamma (gamma + q/2 - (j - 1)/2 + h))/(Gamma (gamma + q/2 - (j - 1)/2)) = product_(j=1)^p EE[(t_j)^h], $)
其中 $t_j$ 是参数为 $(gamma + q/2 - (j - 1)/2, 1)$ 的实标量 gamma 随机变量，$j = 1, dots, p$，其密度为
#eqn("7.2.14", $ g_((j)) (t_j) = 1/(Gamma (gamma + q/2 - (j - 1)/2)) t_j^(gamma + q/2 - (j - 1)/2 - 1) e^(-t_j), quad t_j >= 0, quad gamma + q/2 - (j - 1)/2 > 0, $)
且在别处为零。因此在结构上
#eqn("7.2.15", $ |A X B X'| = t_1 t_2 dots.c t_p $)
其中 $t_1, dots, t_p$ 是相互独立的实标量 gamma 随机变量，$t_j$ 具有 (7.2.14) 对 $j = 1, dots, p$ 给出的 gamma 密度。
